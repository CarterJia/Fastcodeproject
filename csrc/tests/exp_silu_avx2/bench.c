#define _GNU_SOURCE
#define _POSIX_C_SOURCE 200809L
#include "kernels.h"
#include "rcp.h"
#include <errno.h>
#include <fenv.h>
#include <float.h>
#include <immintrin.h>
#include <inttypes.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <unistd.h>
#ifdef __linux__
#include <linux/perf_event.h>
#include <sched.h>
#include <sys/ioctl.h>
#include <sys/syscall.h>
#endif

struct variant { const char *function, *name; kernel_fn fn; int silu; };
static const struct variant variants[] = {
    {"exp","libm",exp_libm,0}, {"exp","poly_scalar",exp_poly_scalar,0},
    {"exp","u1",exp_avx2_u1,0}, {"exp","u2",exp_avx2_u2,0},
    {"exp","u4",exp_avx2_u4,0}, {"exp","u5",exp_avx2_u5,0},
    {"silu","libm",silu_libm,1}, {"silu","poly_scalar",silu_poly_scalar,1},
    {"silu","u1",silu_avx2_u1,1}, {"silu","u2",silu_avx2_u2,1},
    {"silu","u4",silu_avx2_u4,1}, {"silu","u5",silu_avx2_u5,1},
    {"silu","rcp_u1",silu_rcp_u1,1}, {"silu","rcp_u4",silu_rcp_u4,1},
    {"silu","rcp_u5",silu_rcp_u5,1},
    {"silu","rcp_fast_u1",silu_rcp_fast_u1,1},
    {"silu","rcp_fast_u4",silu_rcp_fast_u4,1},
    {"silu","rcp_fast_u5",silu_rcp_fast_u5,1}
};
static int raw_rcp(const struct variant *v) { return !strncmp(v->name,"rcp_",4); }
struct sample {
    double wall, checksum;
    uint64_t cycles, enabled, running;
    int valid_cycles;
};
static int cycles_fd = -1, require_cycles;
static volatile double sink;

static void die(const char *message) { fprintf(stderr,"ERROR: %s\n",message); exit(1); }
static double now_ns(void) {
    struct timespec t;
    if (clock_gettime(CLOCK_MONOTONIC, &t)) die("clock_gettime");
    return (double)t.tv_sec*1e9 + t.tv_nsec;
}
static double checksum(const float *y, size_t n) {
    double sum = 0;
    for (size_t i = 0; i < n; ++i) sum += y[i];
    sink = sum;
    return sum;
}
static void lose_counter(const char *reason) {
    fprintf(stderr,"counter unavailable (%s); wall-time only from this point\n",reason);
    if (cycles_fd >= 0) close(cycles_fd);
    cycles_fd = -1;
    if (require_cycles) die("--require-cycles cannot be satisfied");
}
static void open_counter(void) {
#ifdef __linux__
    struct perf_event_attr attr;
    memset(&attr, 0, sizeof(attr));
    attr.size = sizeof(attr);
    attr.type = PERF_TYPE_HARDWARE;
    attr.config = PERF_COUNT_HW_CPU_CYCLES;
    attr.disabled = 1; attr.pinned = 1;
    attr.exclude_kernel = 1; attr.exclude_hv = 1;
    attr.read_format = PERF_FORMAT_TOTAL_TIME_ENABLED | PERF_FORMAT_TOTAL_TIME_RUNNING;
    cycles_fd = (int)syscall(__NR_perf_event_open, &attr, 0, -1, -1, 0);
    if (cycles_fd < 0) lose_counter(strerror(errno));
    else fputs("counter=pinned per-thread user CPU_CYCLES; no scaling\n",stderr);
#else
    lose_counter("Linux perf_event_open required");
#endif
}
static int begin_counter(uint64_t before[3]) {
#ifdef __linux__
    if (cycles_fd < 0) return 0;
    /* RESET resets the value, not cumulative enabled/running times. */
    if (read(cycles_fd, before, 3*sizeof(uint64_t)) != (ssize_t)(3*sizeof(uint64_t)) ||
        ioctl(cycles_fd, PERF_EVENT_IOC_RESET, 0) ||
        ioctl(cycles_fd, PERF_EVENT_IOC_ENABLE, 0)) {
        lose_counter("read/reset/enable failed"); return 0;
    }
    return 1;
#else
    (void)before; return 0;
#endif
}
static int end_counter(const uint64_t before[3], struct sample *s) {
#ifdef __linux__
    uint64_t after[3];
    if (ioctl(cycles_fd, PERF_EVENT_IOC_DISABLE, 0) ||
        read(cycles_fd, after, sizeof(after)) != (ssize_t)sizeof(after)) {
        lose_counter("disable/read failed"); return 0;
    }
    if (after[1] < before[1] || after[2] < before[2]) {
        lose_counter("nonmonotonic counter times"); return 0;
    }
    s->cycles = after[0];
    s->enabled = after[1]-before[1]; s->running = after[2]-before[2];
    if (!s->cycles || !s->enabled || s->running != s->enabled) {
        lose_counter("unscheduled or partially scheduled event"); return 0;
    }
    return 1;
#else
    (void)before; (void)s; return 0;
#endif
}
static void validate(const struct variant *v, const float *x, float *y, size_t n) {
    v->fn(x,y,n);
    double max_abs=0, max_norm=0;
    size_t strict_failures=0;
    for (size_t i = 0; i < n; ++i) {
        double ref = v->silu ? (double)x[i]/(1.0+exp(-(double)x[i])) : exp((double)x[i]);
        double tol = v->silu ? 1e-5+(raw_rcp(v)?5e-4:1e-5)*fabs(ref) : 1e-5*ref;
        if (!isfinite(y[i]) || fabs((double)y[i]-ref) > tol)
            die("benchmark correctness validation failed");
        if (raw_rcp(v)) {
            double err=fabs((double)y[i]-ref);
            if (err>max_abs) max_abs=err;
            if (err/tol>max_norm) max_norm=err/tol;
            if (err>1e-5+1e-5*fabs(ref)) ++strict_failures;
        }
    }
    if (raw_rcp(v)) fprintf(stderr,"accuracy %s n=%zu max_abs=%.9g max_raw_norm=%.9g original_strict_failures=%zu\n",
                           v->name,n,max_abs,max_norm,strict_failures);
}
static size_t calibrate(kernel_fn fn, const float *x, float *y, size_t n) {
    size_t reps = 1;
    while (1) {
        double start = now_ns();
        for (size_t r = 0; r < reps; ++r) fn(x,y,n);
        double duration = now_ns()-start;
        checksum(y,n);
        if (duration >= 3e6 || reps >= (1u<<22)) return reps;
        reps *= 2;
    }
}
static struct sample measure(kernel_fn fn, const float *x, float *y, size_t n, size_t reps) {
    struct sample s = {0};
    uint64_t before[3] = {0};
    int counting = begin_counter(before);
    double start = now_ns();
    for (size_t r = 0; r < reps; ++r) fn(x,y,n);
    s.wall = now_ns()-start;
    if (counting) s.valid_cycles = end_counter(before,&s);
    s.checksum = checksum(y,n);
    if (!isfinite(s.wall) || s.wall <= 0 || !isfinite(s.checksum)) die("invalid measurement");
    return s;
}

int main(int argc, char **argv) {
    int quick = 0, rcp_only = 0;
    for (int i = 1; i < argc; ++i) {
        if (!strcmp(argv[i],"--require-cycles")) require_cycles = 1;
        else if (!strcmp(argv[i],"--quick")) quick = 1;
        else if (!strcmp(argv[i],"--rcp")) rcp_only = 1;
        else die("usage: bench [--require-cycles] [--quick] [--rcp]");
    }
    __builtin_cpu_init();
    if (!__builtin_cpu_supports("avx2") || !__builtin_cpu_supports("fma")) {
        fputs("SKIP: AVX2/FMA required\n",stderr); return 77;
    }
    unsigned csr = _mm_getcsr();
    if (fegetround() != FE_TONEAREST || csr & ((1u<<15)|(1u<<6)|(3u<<13)))
        die("requires round-to-nearest and FTZ/DAZ off");
#ifdef __linux__
    cpu_set_t allowed;
    if (sched_getaffinity(0,sizeof(allowed),&allowed) || CPU_COUNT(&allowed) != 1)
        die("pin to one CPU with taskset or run.sh");
    fprintf(stderr,"cpu=%d MXCSR=0x%x trials=%d compiler=%s\n",sched_getcpu(),csr,quick?3:7,__VERSION__);
#else
    fputs("SKIP: native benchmark requires Linux x86-64\n",stderr); return 77;
#endif
    fputs("public-wrapper timing includes checks, tile calls, reloads, tails; input=[-8,8]; warmed repeated buffers\n",stderr);
    fputs("rcp_fast entries omit range guards, but include span loops, noinline tile calls, reloads, tails and stores; NOT instruction-only timing\n"
          "raw-RCP experimental tolerance=1e-5+5e-4*abs(ref); original strict tolerance failures reported separately\n",stderr);
    open_counter();
    puts("function,variant,count,trial,repetitions,wall_ns,core_cycles,enabled_ns,running_ns,checksum");
    const size_t sizes[] = {240,256,1024,4000,16384,262144,4194304};
    for (size_t k = 0; k < sizeof(sizes)/sizeof(*sizes); ++k) {
        size_t n = sizes[k];
        if (quick && n != 256 && n != 16384 && n != 262144) continue;
        float *x = NULL, *y = NULL;
        if (posix_memalign((void **)&x,64,n*sizeof(float)) ||
            posix_memalign((void **)&y,64,n*sizeof(float))) die("allocation failed");
        uint32_t seed = 0x62145u;
        for (size_t i = 0; i < n; ++i) {
            seed ^= seed<<13; seed ^= seed>>17; seed ^= seed<<5;
            x[i] = (float)((double)seed/UINT32_MAX*16.0-8.0); y[i] = 0;
        }
        /* Validate every variant before collecting any timings at this size. */
        for (size_t v = 0; v < sizeof(variants)/sizeof(*variants); ++v)
            if (!rcp_only || raw_rcp(&variants[v])) validate(&variants[v],x,y,n);
        for (size_t v = 0; v < sizeof(variants)/sizeof(*variants); ++v) {
            const struct variant *variant = &variants[v];
            if (rcp_only && !raw_rcp(variant)) continue;
            for (int warm = 0; warm < 3; ++warm) variant->fn(x,y,n);
            size_t reps = calibrate(variant->fn,x,y,n);
            int trials = quick ? 3 : 7, all_counters = cycles_fd >= 0;
            struct sample samples[7];
            for (int t = 0; t < trials; ++t) {
                samples[t] = measure(variant->fn,x,y,n,reps);
                all_counters &= samples[t].valid_cycles;
            }
            for (int t = 0; t < trials; ++t) {
                struct sample *s = &samples[t];
                printf("%s,%s,%zu,%d,%zu,%.17g,",variant->function,variant->name,n,t,reps,s->wall);
                if (all_counters) printf("%" PRIu64 ",%" PRIu64 ",%" PRIu64 ",",s->cycles,s->enabled,s->running);
                else fputs(",,,",stdout);
                printf("%.17g\n",s->checksum);
            }
        }
        free(x); free(y);
    }
    if (cycles_fd >= 0) close(cycles_fd);
    return 0;
}
