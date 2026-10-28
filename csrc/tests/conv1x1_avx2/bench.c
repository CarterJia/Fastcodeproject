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

struct shape { char name[64]; int n,ci,co,h,w; };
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
static void call(conv1x1_fn fn, const struct shape *s, const float *x, const float *w, float *y) {
    if (fn(x,w,y,s->n,s->ci,s->co,s->h,s->w)) die("kernel rejected shape");
}
static unsigned calibrate(conv1x1_fn fn, const struct shape *s,
                          const float *x, const float *w, float *y) {
    unsigned reps=1;
    for (;;) {
        uint64_t begin=now_ns();
        for (unsigned i=0;i<reps;++i) call(fn,s,x,w,y);
        uint64_t elapsed=now_ns()-begin;
        sink=y[0];
        if (elapsed>=UINT64_C(10000000) || reps==4096) return reps;
        reps*=2;
    }
}
static void measure(int fd, conv1x1_fn fn, int mr, const struct shape *s,
                    const float *x, const float *w, float *y, unsigned reps, unsigned trial) {
    call(fn,s,x,w,y); call(fn,s,x,w,y);
    struct counter before=read_cycles(fd);
    event(fd,PERF_EVENT_IOC_RESET);
    uint64_t t0=now_ns();
    event(fd,PERF_EVENT_IOC_ENABLE);
    for (unsigned i=0;i<reps;++i) call(fn,s,x,w,y);
    event(fd,PERF_EVENT_IOC_DISABLE);
    uint64_t elapsed=now_ns()-t0;
    struct counter after=read_cycles(fd);
    sink=y[0];
    uint64_t enabled=after.enabled-before.enabled, running=after.running-before.running;
    if (!after.cycles || !running || enabled!=running)
        die("counter sample rejected: event unscheduled/multiplexed");
    double cycles=(double)after.cycles/reps;
    double ns=(double)elapsed/reps;
    double flops=2.0*s->n*s->ci*s->co*s->h*s->w;
    size_t spatial=(size_t)s->h*s->w;
    double vector_outputs=(double)(s->co/mr*mr)*(spatial/16*16);
    double scalar_fraction=1.0-vector_outputs/((double)s->co*spatial);
    printf("%s,%dx16,full_conv,%u,%d,%d,%d,%d,%d,%u,%.0f,%.3f,%.3f,%.6f,%.3f,%.6f,%" PRIu64 ",%" PRIu64 "\n",
           s->name,mr,trial,s->n,s->ci,s->co,s->h,s->w,reps,flops,cycles,ns,
           flops/cycles,100.0*flops/cycles/32.0,scalar_fraction,enabled,running);
    fflush(stdout);
}

int main(int argc, char **argv) {
    if (argc<2 || argc>3) { fprintf(stderr,"Usage: %s workloads.tsv [trials=7]\n",argv[0]); return 2; }
    unsigned trials=7;
    if (argc==3) {
        char *end;
        errno=0;
        unsigned long t=strtoul(argv[2],&end,10);
        if (errno || !argv[2][0] || argv[2][0]=='-' || *end || !t || t>31) {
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
    FILE *file=fopen(argv[1],"r");
    if (!file) { perror(argv[1]); return 1; }
    int fd=open_cycles(), rc;
    unsigned count=0;
    struct shape s;
    printf("# scope=full_conv; zero/init+Cin reduction+stores+all tails+outer loops+calls; no bias/SiLU/packing\n");
    printf("# timer=PERF_USER_CPU_CYCLES; warm repeated calls, not an all-L1 guarantee; cpu=%d\n",sched_getcpu());
    puts("layer,variant,scope,trial,batch,cin,cout,h,w,repetitions,useful_flops,core_cycles_per_call,ns_per_call,flops_per_core_cycle,percent_of_32,scalar_output_fraction,enabled_ns,running_ns");
    while ((rc=fscanf(file,"%63s %d %d %d %d %d",s.name,&s.n,&s.ci,&s.co,&s.h,&s.w))==6) {
        if (s.n<1 || s.ci<1 || s.co<1 || s.h<1 || s.w<1) die("nonpositive workload dimension");
        size_t spatial=product((size_t)s.h,(size_t)s.w);
        size_t nx=product(product((size_t)s.n,(size_t)s.ci),spatial);
        size_t nw=product((size_t)s.ci,(size_t)s.co);
        size_t ny=product(product((size_t)s.n,(size_t)s.co),spatial);
        float *x=allocate(nx), *weights=allocate(nw), *y=allocate(ny);
        for (size_t i=0;i<nx;++i) x[i]=value();
        for (size_t i=0;i<nw;++i) weights[i]=value()/sqrtf((float)s.ci);
        for (size_t i=0;i<ny;++i) y[i]=0;
        unsigned a=calibrate(conv1x1_5x16,&s,x,weights,y);
        unsigned b=calibrate(conv1x1_6x16,&s,x,weights,y);
        unsigned reps=a>b?a:b;
        for (unsigned trial=0;trial<trials;++trial) {
            if (!(trial%2)) {
                measure(fd,conv1x1_5x16,5,&s,x,weights,y,reps,trial);
                measure(fd,conv1x1_6x16,6,&s,x,weights,y,reps,trial);
            } else {
                measure(fd,conv1x1_6x16,6,&s,x,weights,y,reps,trial);
                measure(fd,conv1x1_5x16,5,&s,x,weights,y,reps,trial);
            }
        }
        free(x); free(weights); free(y); ++count;
    }
    if (rc!=EOF || ferror(file)) die("malformed workload file");
    fclose(file); close(fd);
    if (!count) die("empty workload file");
    return 0;
}
