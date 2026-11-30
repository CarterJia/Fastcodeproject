#define _GNU_SOURCE
#include "conv1x1.h"
#include "timing.h"
#include <cpuid.h>
#include <errno.h>
#include <math.h>
#include <sched.h>

typedef void (*compute_fn)(const float*,const float*,float*,conv1x1_shape);
static uint32_t state=645;
static volatile float observed;
static int has_avx2_fma(void) {
    unsigned a,b,c,d;
    if (!__get_cpuid(1,&a,&b,&c,&d)) return 0;
    if ((c & (bit_AVX|bit_OSXSAVE|bit_FMA)) != (bit_AVX|bit_OSXSAVE|bit_FMA)) return 0;
    if ((_xgetbv(0)&6)!=6) return 0; /* OS saves both XMM and YMM state. */
    if (!__get_cpuid_count(7,0,&a,&b,&c,&d)) return 0;
    return (b & bit_AVX2)!=0;
}
static float sample(void) {
    state=state*1664525u+1013904223u;
    return ((int)(state>>16)-32768)/32768.0f;
}
static float *allocate(size_t n) {
    void *p=NULL;
    if (posix_memalign(&p,64,n*sizeof(float))) {
        fprintf(stderr,"allocation failed for %zu floats\n",n); exit(1);
    }
    return p;
}
static long number(const char *arg,long low,long high) {
    char *end;
    errno=0;
    long n=strtol(arg,&end,10);
    if (errno || !*arg || *end || n<low || n>high) {
        fprintf(stderr,"invalid integer: %s\n",arg); exit(1);
    }
    return n;
}
static int pin_cpu(int requested) {
    cpu_set_t allowed, chosen;
    if (sched_getaffinity(0,sizeof(allowed),&allowed)) timing_error("get affinity");
    int cpu=requested;
    if (cpu<0) for (int i=0;i<CPU_SETSIZE;++i) if (CPU_ISSET(i,&allowed)) { cpu=i; break; }
    if (cpu<0 || cpu>=CPU_SETSIZE || !CPU_ISSET(cpu,&allowed)) {
        fprintf(stderr,"requested CPU is outside this process's allowed affinity\n"); exit(1);
    }
    CPU_ZERO(&chosen); CPU_SET(cpu,&chosen);
    if (sched_setaffinity(0,sizeof(chosen),&chosen)) timing_error("set affinity");
    return cpu;
}
static void repeat(compute_fn fn,const float *input,const float *weight,float *y,
                   conv1x1_shape s,int count) {
    for (int i=0;i<count;++i) fn(input,weight,y,s);
    /* No LTO, separate kernel TU, observable output after every timed batch. */
}
static int calibrate(compute_fn fn,const float *input,const float *weight,float *y,
                      conv1x1_shape s,double min_seconds) {
    int count=1;
    for (;;) {
        double t=wall_seconds();
        repeat(fn,input,weight,y,s,count);
        double elapsed=wall_seconds()-t;
        if (elapsed>=min_seconds || count>=1000000) return count;
        int factor=elapsed>0 ? (int)fmin(10.0,fmax(2.0,min_seconds/elapsed*1.1)) : 10;
        count=count>1000000/factor ? 1000000 : count*factor;
    }
}
static void measure(const char *id,const char *mode,compute_fn fn,
                     const float *input,const float *weight,float *y,
                     conv1x1_shape s,int reps,int trial,int cpu,int fd) {
    const double useful=2.0*s.n*s.ci*s.co*s.h*s.w;
    const size_t panels=((size_t)s.h*s.w+23)/24;
    const double executed=fn==conv1x1_compute ? 2.0*s.n*s.ci*s.co*panels*24 : useful;
    unsigned aux0,aux1;
    begin_core_cycles(fd);
    double wall0=wall_seconds();
    uint64_t t0=timestamp(&aux0);
    /* TIMED REGION: prepared input + weights -> full output map.
     * NO allocation, NO pack, NO reference check, NO logging. */
    repeat(fn,input,weight,y,s,reps);
    uint64_t ticks=timestamp(&aux1)-t0;
    double seconds=wall_seconds()-wall0;
    uint64_t cycles=end_core_cycles(fd);
    observed=y[0]+y[(size_t)s.n*s.co*s.h*s.w-1];
    if (aux0!=aux1 || seconds<=0 || !ticks) {
        fprintf(stderr,"Rejected migrated or invalid timing sample\n"); exit(1);
    }
    printf("%s,%s,%d,%d,%d,%d,%d,%d,%d,%d,%.0f,%.0f,%.9g,%.9g,%.9g,%.9g,%.9g,%.9g\n",
           id,mode,s.n,s.ci,s.co,s.h,s.w,trial,reps,cpu,useful,executed,
           (double)cycles/reps,(double)ticks/reps,seconds*1e9/reps,
           useful*reps/cycles,executed*reps/cycles,useful*reps/seconds/1e9);
    fflush(stdout);
}
static void run_case(const char *id,conv1x1_shape s,int trials,double min_seconds,int cpu,int fd) {
    size_t nx=(size_t)s.n*s.ci*s.h*s.w, ny=(size_t)s.n*s.co*s.h*s.w;
    float *x=allocate(nx), *p=allocate(conv1x1_packed_count(s));
    float *w=allocate((size_t)s.ci*s.co), *y=allocate(ny), *ref=allocate(ny);
    for (size_t i=0;i<nx;++i) x[i]=sample();
    for (size_t i=0;i<(size_t)s.ci*s.co;++i) w[i]=sample()/sqrtf((float)s.ci);
    /* Whole-input packing occurs ONCE, outside warmup/calibration/timing. */
    conv1x1_pack(x,p,s);
    conv1x1_scalar(x,w,ref,s);
    for (size_t i=0;i<ny;++i) y[i]=NAN;
    conv1x1_compute(p,w,y,s);
    for (size_t i=0;i<ny;++i) if (!isfinite(y[i]) || fabsf(y[i]-ref[i])>1e-4f+1e-4f*fabsf(ref[i])) {
        fprintf(stderr,"Validation failed %s index=%zu got=%g ref=%g\n",id,i,y[i],ref[i]); exit(1);
    }
    repeat(conv1x1_compute,p,w,y,s,3);
    repeat(conv1x1_scalar,x,w,y,s,3);
    int packed_reps=calibrate(conv1x1_compute,p,w,y,s,min_seconds);
    int scalar_reps=calibrate(conv1x1_scalar,x,w,y,s,min_seconds);
    fprintf(stderr,"%s: validated [%d,%d,%d,%d,%d]; packed reps=%d scalar reps=%d\n",
            id,s.n,s.ci,s.co,s.h,s.w,packed_reps,scalar_reps);
    /* Alternate order each trial. Rewarm each mode immediately before timing. */
    for (int t=0;t<trials;++t) for (int j=0;j<2;++j) {
        int packed=(t+j)%2==0;
        compute_fn fn=packed ? conv1x1_compute : conv1x1_scalar;
        const float *input=packed ? p : x;
        repeat(fn,input,w,y,s,2);
        measure(id,packed ? "packed_avx2" : "scalar_c",fn,input,w,y,s,
                packed ? packed_reps : scalar_reps,t,cpu,fd);
    }
    free(x); free(p); free(w); free(y); free(ref);
}
int main(int argc,char **argv) {
    if (argc!=5) {
        fprintf(stderr,"usage: %s CASES.txt TRIALS MIN_MS CPU(-1=first allowed)\n",argv[0]); return 1;
    }
    if (!has_avx2_fma()) {
        fprintf(stderr,"AVX2 + FMA required\n"); return 1;
    }
    int trials=(int)number(argv[2],1,100), cpu=pin_cpu((int)number(argv[4],-1,CPU_SETSIZE-1));
    double min_seconds=number(argv[3],1,10000)/1000.0;
    int fd=open_core_cycles();
    FILE *f=fopen(argv[1],"r");
    if (!f) timing_error("open cases");
    printf("case,mode,n,ci,co,h,w,trial,repetitions,cpu,useful_flops,executed_flops,core_cycles,tsc_ticks,ns,flops_per_core_cycle,executed_flops_per_core_cycle,gflops\n");
    char id[80]; conv1x1_shape s;
    int fields,cases=0;
    while ((fields=fscanf(f,"%79s %d %d %d %d %d",id,&s.n,&s.ci,&s.co,&s.h,&s.w))==6) {
        if (s.n<1 || s.ci<1 || s.co<1 || s.h<1 || s.w<1 ||
            s.n>16 || s.ci>4096 || s.co>4096 || s.h>4096 || s.w>4096) {
            fprintf(stderr,"unsupported dimensions for %s\n",id); return 1;
        }
        run_case(id,s,trials,min_seconds,cpu,fd); ++cases;
    }
    fclose(f); close(fd);
    if (fields!=EOF || !cases) { fprintf(stderr,"invalid/empty case file\n"); return 1; }
    fprintf(stderr,"Completed %d shapes; compute-only, packing excluded.\n",cases);
    return 0;
}
