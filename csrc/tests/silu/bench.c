#define _GNU_SOURCE
#include "kernels.h"
#include <errno.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

#if defined(__linux__) && defined(__x86_64__) && defined(__AVX2__) && defined(__FMA__)
#include "../conv1x1_packed/timing.h"
#include <sched.h>
#define HARDWARE_TIMING 1
#endif

typedef void (*kernel_fn)(const float *, float *, size_t);
static kernel_fn kernels[] = {silu_f32_scalar, silu_f32_vector8, silu_f32_staged40, silu_f32};
enum { MODE_COUNT = sizeof(kernels)/sizeof(kernels[0]) };
#ifdef HARDWARE_TIMING
static const char *names[] = {"scalar", "vector8", "staged40", "vector40"};
#endif
static const size_t sizes[] = {39,40,41,79,80,81,160,320,1280,4096,
    16384,65536,262144,1048576,4194304};
static volatile float observed;

static float *allocate(size_t n) {
    float *p = malloc(n * sizeof(float));
    if (!p) { perror("malloc"); exit(1); }
    return p;
}
static void fill(float *x, size_t n) {
    uint32_t state=645;
    for (size_t i=0;i<n;++i) {
        state=state*1664525u+1013904223u;
        x[i]=20.0f*(float)(state>>8)/16777215.0f-10.0f;
    }
}
static void validate(kernel_fn fn,const float *x,float *y,size_t n) {
    for (size_t i=0;i<n;++i) y[i]=NAN;
    fn(x,y,n);
    for (size_t i=0;i<n;++i) {
        double e=exp(-fabs((double)x[i]));
        double ref=x[i]>=0 ? x[i]/(1.0+e) : x[i]*e/(1.0+e);
        if (!isfinite(y[i]) || fabs(y[i]-ref)>2e-6+5e-6*fabs(ref)) {
            fprintf(stderr,"Validation failed: n=%zu index=%zu got=%g reference=%.17g\n",n,i,y[i],ref);
            exit(1);
        }
    }
}

#ifdef HARDWARE_TIMING
static long number(const char *arg,long low,long high) {
    char *end; errno=0; long n=strtol(arg,&end,10);
    if (errno || !*arg || *end || n<low || n>high) {
        fprintf(stderr,"Invalid integer: %s\n",arg); exit(1);
    }
    return n;
}
static int pin_cpu(int requested) {
    cpu_set_t allowed, chosen;
    if (sched_getaffinity(0,sizeof allowed,&allowed)) timing_error("get affinity");
    int cpu=requested;
    if (cpu<0) for (int i=0;i<CPU_SETSIZE;++i) if (CPU_ISSET(i,&allowed)) {cpu=i;break;}
    if (cpu<0 || cpu>=CPU_SETSIZE || !CPU_ISSET(cpu,&allowed)) {
        fprintf(stderr,"Requested CPU is not in allowed affinity\n");exit(1);
    }
    CPU_ZERO(&chosen);CPU_SET(cpu,&chosen);
    if (sched_setaffinity(0,sizeof chosen,&chosen)) timing_error("set affinity");
    return cpu;
}
static void repeat(kernel_fn fn,const float *x,float *y,size_t n,int reps) {
    for (int i=0;i<reps;++i) fn(x,y,n);
}
static int calibrate(kernel_fn fn,const float *x,float *y,size_t n,double target) {
    int reps=1;
    for (;;) {
        double start=wall_seconds();repeat(fn,x,y,n,reps);
        double elapsed=wall_seconds()-start;
        if (elapsed>=target) return reps;
        if (reps>=10000000) {
            fprintf(stderr,"Could not reach minimum batch duration\n");exit(1);
        }
        int factor=elapsed>0 ? (int)fmin(10.0,fmax(2.0,1.1*target/elapsed)) : 10;
        reps=reps>10000000/factor ? 10000000 : reps*factor;
    }
}
static void measure(int mode,const float *x,float *y,size_t n,int reps,int trial,int cpu,int fd) {
    unsigned aux0,aux1;
    begin_core_cycles(fd);
    double start=wall_seconds();uint64_t t0=timestamp(&aux0);
    repeat(kernels[mode],x,y,n,reps);
    uint64_t ticks=timestamp(&aux1)-t0;
    double seconds=wall_seconds()-start;
    uint64_t cycles=end_core_cycles(fd);
    observed=y[0]+y[n-1];
    if (aux0!=aux1 || seconds<=0 || !ticks) {
        fprintf(stderr,"Rejected migrated/invalid sample\n");exit(1);
    }
    double elements=(double)n*reps;
    printf("%zu,%s,%d,%d,%d,%.9g,%.9g,%.9g,%.9g,%.9g,%.9g\n",n,names[mode],trial,reps,cpu,
        (double)cycles/reps,(double)ticks/reps,seconds*1e9/reps,
        elements/cycles,18.0*elements/cycles,elements/seconds/1e9);
    fflush(stdout);
}
#endif

int main(int argc,char **argv) {
    int verify_only=argc==2 && !strcmp(argv[1],"--verify-only");
#ifdef HARDWARE_TIMING
    if (!__builtin_cpu_supports("avx2") || !__builtin_cpu_supports("fma")) {
        fprintf(stderr,"AVX2/FMA hardware support required\n");return 1;
    }
    int trials=7,cpu=-1,fd=-1;double target=0.030;
    if (!verify_only) {
        if (argc!=4) {fprintf(stderr,"Usage: %s CPU(-1=first allowed) TRIALS MIN_MS | --verify-only\n",argv[0]);return 1;}
        cpu=pin_cpu((int)number(argv[1],-1,CPU_SETSIZE-1));
        trials=(int)number(argv[2],1,100);target=number(argv[3],1,10000)/1000.0;
        fd=open_core_cycles();
        puts("count,mode,trial,repetitions,cpu,core_cycles,tsc_ticks,ns,elements_per_core_cycle,equivalent_flops_per_core_cycle,g_elements_per_second");
    }
#else
    if (!verify_only) {
        fprintf(stderr,"Timing requires Linux x86-64 compiled with AVX2/FMA. Use --verify-only for portable validation.\n");return 1;
    }
#endif
    for (size_t c=0;c<sizeof sizes/sizeof sizes[0];++c) {
        size_t n=sizes[c];float *x=allocate(n),*y=allocate(n);fill(x,n);
        for (int m=0;m<MODE_COUNT;++m) validate(kernels[m],x,y,n);
        fprintf(stderr,"Validated %zu elements across all four implementations\n",n);
#ifdef HARDWARE_TIMING
        if (!verify_only) {
            int reps[MODE_COUNT];
            for (int m=0;m<MODE_COUNT;++m) {
                repeat(kernels[m],x,y,n,3);
                reps[m]=calibrate(kernels[m],x,y,n,target);
            }
            for (int trial=0;trial<trials;++trial) for (int j=0;j<MODE_COUNT;++j) {
                int m=(trial+j)%MODE_COUNT;repeat(kernels[m],x,y,n,2);
                measure(m,x,y,n,reps[m],trial,cpu,fd);
            }
        }
#endif
        free(x);free(y);
    }
#ifdef HARDWARE_TIMING
    if (fd>=0) close(fd);
#endif
    (void)observed;
    return 0;
}
