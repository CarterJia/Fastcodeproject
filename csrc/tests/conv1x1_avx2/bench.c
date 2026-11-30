#define _GNU_SOURCE
#include "kernels.h"
#include <errno.h>
#include <inttypes.h>
#include <linux/perf_event.h>
#include <math.h>
#include <sched.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/syscall.h>
#include <time.h>
#include <unistd.h>

typedef void (*tile_fn)(const float *, const float *, float *, size_t, size_t);
struct variant { int mr; const char *method, *scope; tile_fn tile; int packed_input; int nr; };
static const struct variant variants[] = {
    {5,"baseline","microkernel_packing_excluded",conv1x1_tile_5x16,0,16},
    {5,"prepacked","microkernel_packing_excluded",conv1x1_tile_5x16_packed,0,16},
    {6,"baseline","microkernel_packing_excluded",conv1x1_tile_6x16,0,16},
    {6,"prepacked","microkernel_packing_excluded",conv1x1_tile_6x16_packed,0,16},
    {5,"input_packed","microkernel_packing_excluded",conv1x1_tile_5x16_input_packed,1,16},
    {5,"both_packed","microkernel_packing_excluded",conv1x1_tile_5x16_both_packed,1,16},
    {6,"input_packed","microkernel_packing_excluded",conv1x1_tile_6x16_input_packed,1,16},
    {6,"both_packed","microkernel_packing_excluded",conv1x1_tile_6x16_both_packed,1,16},
    {10,"baseline","microkernel_packing_excluded",conv1x1_tile_10x8,0,8},
    {10,"input_packed","microkernel_packing_excluded",conv1x1_tile_10x8_input_packed,1,8},
    {10,"both_packed","microkernel_packing_excluded",conv1x1_tile_10x8_both_packed,1,8},
    {4,"baseline","microkernel_packing_excluded",conv1x1_tile_4x24,0,24},
    {4,"both_packed","microkernel_packing_excluded",conv1x1_tile_4x24_both_packed,1,24}
};
struct shape {
    size_t ci, spatial;
    char name[64];
    size_t h, width, model_cout;
    const char *layout;
};
struct counter { uint64_t cycles,enabled,running; };
static volatile float sink;
static uint32_t seed = 0x19ab342u;

static void die(const char *message) { fprintf(stderr,"ERROR: %s\n",message); exit(1); }
static uint64_t now_ns(void) {
    struct timespec t;
    if (clock_gettime(CLOCK_MONOTONIC,&t)) { perror("clock_gettime"); exit(1); }
    return (uint64_t)t.tv_sec*UINT64_C(1000000000)+(uint64_t)t.tv_nsec;
}
static size_t product(size_t a, size_t b) {
    if (!b || a > (SIZE_MAX/sizeof(float))/b) die("buffer dimensions overflow");
    return a*b;
}
static float *allocate(size_t count) {
    void *p = NULL;
    if (!count || count > SIZE_MAX/sizeof(float) || posix_memalign(&p,64,count*sizeof(float)))
        die("allocation failed");
    return p;
}
static float value(void) {
    seed ^= seed<<13; seed ^= seed>>17; seed ^= seed<<5;
    return ((int)(seed%2001)-1000)/997.0f;
}
static struct counter read_cycles(int fd) {
    struct counter c;
    if (read(fd,&c,sizeof(c)) != sizeof(c)) { perror("read cycles"); exit(1); }
    return c;
}
static void event(int fd, unsigned long op) {
    if (ioctl(fd,op,0)<0) { perror("perf ioctl"); exit(1); }
}
static int open_cycles(void) {
    struct perf_event_attr attr;
    memset(&attr,0,sizeof(attr));
    attr.size=sizeof(attr); attr.type=PERF_TYPE_HARDWARE;
    attr.config=PERF_COUNT_HW_CPU_CYCLES;
    attr.disabled=1; attr.pinned=1; attr.exclude_kernel=1; attr.exclude_hv=1;
    attr.read_format=PERF_FORMAT_TOTAL_TIME_ENABLED|PERF_FORMAT_TOTAL_TIME_RUNNING;
    int fd=(int)syscall(__NR_perf_event_open,&attr,0,-1,-1,0);
    if (fd<0) { perror("perf_event_open CPU_CYCLES"); die("no timing results; core cycles required (no TSC conversion)"); }
    return fd;
}
static void call(const struct variant *v, const struct shape *s,
                 const float *x, const float *kernel_weights, float *y) {
    /* No packing here: select the appropriate buffer before timing. */
    v->tile(x,kernel_weights,y,s->ci,s->spatial);
}
/* Outside timing: check exactly the buffers and tile entry points being measured. */
static void check_tile(const struct variant *v, const struct shape *s,
                       const float *x, const float *kernel_input, const float *w, const float *kernel_weights, float *y) {
    int mr=v->mr;
    for (int repeat=0;repeat<2;++repeat) {
        for (size_t i=0;i<(size_t)mr*s->spatial;++i) y[i]=repeat ? -123.0f : 123.0f;
        call(v,s,kernel_input,kernel_weights,y);
        for (int oc=0;oc<mr;++oc) {
            for (size_t p=0;p<(size_t)v->nr;++p) {
                double ref=0;
                for (size_t ic=0;ic<s->ci;++ic)
                    ref+=(double)x[ic*s->spatial+p]*w[(size_t)oc*s->ci+ic];
                float got=y[(size_t)oc*s->spatial+p];
                if (!isfinite(got) || fabs((double)got-ref)>1e-4+1e-4*fabs(ref))
                    die("microkernel correctness check failed");
            }
            for (size_t p=(size_t)v->nr;p<s->spatial;++p)
                if (y[(size_t)oc*s->spatial+p] != (repeat ? -123.0f : 123.0f))
                    die("tile wrote outside its spatial tile");
        }
    }
}
static unsigned calibrate(const struct variant *v, const struct shape *s,
                          const float *x, const float *w, float *y) {
    unsigned reps=1;
    for (;;) {
        uint64_t begin=now_ns();
        for (unsigned i=0;i<reps;++i) call(v,s,x,w,y);
        uint64_t elapsed=now_ns()-begin;
        sink=y[0];
        if (elapsed>=UINT64_C(10000000) || reps==1048576) return reps;
        reps*=2;
    }
}
static void measure(int fd, const struct variant *v, const struct shape *s,
                    const float *x, const float *w, float *y,
                    unsigned reps, unsigned trial) {
    call(v,s,x,w,y); call(v,s,x,w,y);
    struct counter before=read_cycles(fd);
    event(fd,PERF_EVENT_IOC_RESET);
    uint64_t t0=now_ns();
    event(fd,PERF_EVENT_IOC_ENABLE);
    for (unsigned i=0;i<reps;++i) call(v,s,x,w,y);
    event(fd,PERF_EVENT_IOC_DISABLE);
    uint64_t elapsed=now_ns()-t0;
    struct counter after=read_cycles(fd);
    sink=y[0];
    uint64_t enabled=after.enabled-before.enabled, running=after.running-before.running;
    if (!after.cycles || !running || enabled!=running)
        die("counter sample rejected: event unscheduled/multiplexed");
    double cycles=(double)after.cycles/reps;
    double ns=(double)elapsed/reps;
    double flops=2.0*v->mr*v->nr*s->ci;
    printf("%s,%s,%zu,%zu,%zu,%dx%d,%s,%s,%u,%zu,%d,%d,%zu,%zu,%zu,%u,%.0f,%.3f,%.3f,%.6f,%.3f,%" PRIu64 ",%" PRIu64 "\n",
           s->name,s->layout,s->h,s->width,s->model_cout,v->mr,v->nr,v->method,v->scope,trial,s->ci,v->mr,v->nr,s->spatial,v->packed_input ? (size_t)v->nr : s->spatial,s->spatial,reps,flops,cycles,ns,
           flops/cycles,100.0*flops/cycles/32.0,enabled,running);
    fflush(stdout);
}

/* Compute one full spatial tile, retaining the real NCHW channel stride
 * when requested. Full input/output buffers are allocated outside timing. */
static void run_shape(int fd, struct shape s, unsigned trials, int use_nchw, int suite) {
    size_t physical=product(s.h,s.width);
    if (physical<((suite==1 || suite==2) ? 24u : 16u)) die("spatial extent must contain a full tile");
    s.layout=use_nchw ? "nchw" : "compact";
    s.spatial=use_nchw ? physical : 16;
    size_t max_mr=suite ? 10 : 6;
    size_t nx=product(s.ci,s.spatial), nw=product(s.ci,max_mr), ny=product(max_mr,s.spatial);
    float *x=allocate(nx), *weights=allocate(nw), *y=allocate(ny);
    for (size_t i=0;i<nx;++i) x[i]=value();
    for (size_t i=0;i<nw;++i) weights[i]=value()/sqrtf((float)s.ci);
    float *packed4=NULL, *packed_input24=NULL;
    float *packed5=NULL, *packed6=NULL, *packed10=NULL, *packed_input=NULL, *packed_input8=NULL;
    if (suite<2) {
        packed5=allocate(product(s.ci,5)); packed6=allocate(product(s.ci,6));
        conv1x1_pack_weights_5(weights,packed5,s.ci);
        conv1x1_pack_weights_6(weights,packed6,s.ci);
    }
    if (suite==1) {
        packed10=allocate(product(s.ci,10));
        conv1x1_pack_weights_10(weights,packed10,s.ci);
        packed4=allocate(product(s.ci,4));
        packed_input24=allocate(product(s.ci,24));
        conv1x1_pack_weights_4(weights,packed4,s.ci);
        conv1x1_pack_input_24(x,packed_input24,s.ci,s.spatial);
        for (size_t ic=0;ic<s.ci;++ic)
            for (size_t p=0;p<24;++p)
                if (packed_input24[ic*24+p] != x[ic*s.spatial+p])
                    die("24-position input packing index mismatch");
    }
    if (suite!=2) {
        packed_input=allocate(product(s.ci,16));
        conv1x1_pack_input_16(x,packed_input,s.ci,s.spatial);
        for (size_t ic=0;ic<s.ci;++ic)
            for (size_t p=0;p<16;++p)
                if (packed_input[ic*16+p] != x[ic*s.spatial+p])
                    die("input packing index mismatch");
    }
    if (suite==1 || suite==3) {
        packed_input8=allocate(product(s.ci,8));
        conv1x1_pack_input_8(x,packed_input8,s.ci,s.spatial);
        for (size_t ic=0;ic<s.ci;++ic)
            for (size_t p=0;p<8;++p)
                if (packed_input8[ic*8+p] != x[ic*s.spatial+p])
                    die("8-position input packing index mismatch");
    }
    const float *case_weights[]={weights,packed5,weights,packed6,weights,packed5,weights,packed6,weights,weights,packed10,weights,packed4};
    const float *case_inputs[]={x,x,x,x,packed_input,packed_input,packed_input,packed_input,x,packed_input8,packed_input8,x,packed_input24};
    const unsigned both_indices[]={5,7,10,12}, vanilla_indices[]={0,2,8,11}, input_indices[]={4,6,9};
    const unsigned *selection=suite==3 ? input_indices : suite==2 ? vanilla_indices : suite==1 ? both_indices : NULL;
    unsigned cases=(suite==1 || suite==2) ? 4 : suite ? 3 : 8;
    unsigned reps=1;
    for (unsigned i=0;i<cases;++i) {
        unsigned v=selection ? selection[i] : i;
        check_tile(&variants[v],&s,x,case_inputs[v],weights,case_weights[v],y);
        unsigned required=calibrate(&variants[v],&s,case_inputs[v],case_weights[v],y);
        if (required>reps) reps=required;
    }
    printf("# tile checks PASS: layer=%s Cin=%zu H=%zu W=%zu stride=%zu cases=%u; reference, overwrite and output stride gaps\n",
           s.name,s.ci,s.h,s.width,s.spatial,cases);
    for (unsigned trial=0;trial<trials;++trial) {
        for (unsigned i=0;i<cases;++i) {
            unsigned entry=(trial+i)%cases;
            unsigned v=selection ? selection[entry] : entry;
            measure(fd,&variants[v],&s,case_inputs[v],case_weights[v],y,reps,trial);
        }
    }
    free(packed4); free(packed_input24);
    free(x); free(weights); free(y); free(packed5); free(packed6); free(packed10); free(packed_input); free(packed_input8);
}

int main(int argc, char **argv) {
    if (argc>4 || (argc==4 && strcmp(argv[3],"both") && strcmp(argv[3],"vanilla") && strcmp(argv[3],"input"))) {
        fprintf(stderr,"Usage: %s [trials=7] [workloads.tsv [both|vanilla|input]]\n",argv[0]); return 2;
    }
    int suite=argc==4 ? (!strcmp(argv[3],"input") ? 3 : !strcmp(argv[3],"vanilla") ? 2 : 1) : 0;
    unsigned trials=7;
    if (argc>=2) {
        char *end;
        errno=0;
        unsigned long t=strtoul(argv[1],&end,10);
        if (errno || !argv[1][0] || argv[1][0]=='-' || *end || !t || t>31) {
            fprintf(stderr,"trials must be 1..31\n"); return 2;
        }
        trials=(unsigned)t;
    }
    __builtin_cpu_init();
    if (!__builtin_cpu_supports("avx2") || !__builtin_cpu_supports("fma")) {
        fprintf(stderr,"SKIP: requires AVX2/FMA\n"); return 77;
    }
    cpu_set_t allowed;
    if (sched_getaffinity(0,sizeof(allowed),&allowed)) { perror("getaffinity"); return 1; }
    if (CPU_COUNT(&allowed)!=1) die("pin to one logical CPU using taskset or run.sh");
    int fd=open_cycles();
    const size_t channels[]={32,48,64,96,128,192,256,384};
    printf("# scope=microkernel_packing_excluded; baseline=none; prepacked=weights only; input_packed=input only; both_packed=input+weights\n");
    printf("# suite=%s; one full tile/call; Nr is 24 for 4x24, 8 for 10x8 and 16 for 5x16/6x16\n",suite==3 ? "input-only packing" : suite==2 ? "vanilla (no packing)" : suite==1 ? "both-packed" : "all packing methods");
    printf("# all cases include zero/init+loads+broadcasts+FMA+stores+call/harness overhead; no outer Conv loops or tails\n");
    printf("# source/output stride=16 or H*W; packed input stride=Nr; IDENTICAL input values; all packing/allocation EXCLUDED\n");
    printf("# timer=PERF_USER_CPU_CYCLES; warm repeated buffers, not an all-L1 guarantee; cpu=%d\n",sched_getcpu());
    puts("layer,layout,h,w,model_cout,variant,method,scope,trial,cin,mr,nr,spatial_stride,input_stride,output_stride,repetitions,useful_flops,core_cycles_per_call,ns_per_call,flops_per_core_cycle,percent_of_32,enabled_ns,running_ns");
    if (argc>=3) {
        FILE *file=fopen(argv[2],"r");
        if (!file) { perror(argv[2]); return 1; }
        struct shape s={0};
        int n,ci,co,h,width,rc;
        unsigned count=0;
        while ((rc=fscanf(file,"%63s %d %d %d %d %d",s.name,&n,&ci,&co,&h,&width))==6) {
            if (n!=1 || ci<1 || co<(suite ? 10 : 6) || h<1 || width<1)
                die("unsupported model workload");
            s.ci=(size_t)ci; s.h=(size_t)h; s.width=(size_t)width; s.model_cout=(size_t)co;
            run_shape(fd,s,trials,1,suite);
            ++count;
        }
        if (rc!=EOF || ferror(file) || !count) die("malformed or empty model workloads");
        fclose(file);
    } else {
        for (size_t c=0;c<sizeof(channels)/sizeof(channels[0]);++c) {
            struct shape s={channels[c],16,"synthetic",1,16,0,"compact"};
            run_shape(fd,s,trials,0,0);
        }
    }
    close(fd);
    return 0;
}
