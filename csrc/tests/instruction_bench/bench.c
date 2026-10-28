#define _GNU_SOURCE
#include <errno.h>
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#if defined(__linux__)
#include <linux/perf_event.h>
#include <sched.h>
#include <sys/ioctl.h>
#include <sys/syscall.h>
#include <unistd.h>
#endif

#define NODES 31
#define UNROLL 64
#define R2(x) x x
#define R4(x) R2(x) R2(x)
#define R8(x) R4(x) R4(x)
#define R16(x) R8(x) R8(x)
#define R32(x) R16(x) R16(x)
#define R64(x) R32(x) R32(x)

struct node { uint64_t word[8]; };
struct fixture {
    struct node pointers[NODES];
    uint32_t offsets[NODES][16];
    float one;
} __attribute__((aligned(64)));
static volatile uint64_t sink;

static void setup(struct fixture *f) {
    memset(f, 0, sizeof(*f));
    for (unsigned i = 0; i < NODES; ++i) {
        unsigned next = (i + 13) % NODES;
        for (unsigned j = 0; j < 8; ++j)
            f->pointers[i].word[j] = (uintptr_t)&f->pointers[next];
        for (unsigned j = 0; j < 16; ++j)
            f->offsets[i][j] = next * 64;
    }
    f->one = 1.0f;
}

#if defined(__x86_64__)
#define NOINLINE __attribute__((noinline))
#define LOOP_END "decq %[blocks]\n\tjnz 1b\n\t"

/* A reference chain, not something to subtract blindly from the vector chains. */
NOINLINE uint64_t scalar_pointer(struct fixture *f, uint64_t blocks) {
    uintptr_t p = (uintptr_t)f->pointers;
    __asm__ volatile("1:\n\t" R64("movq (%[ptr]), %[ptr]\n\t") LOOP_END
        : [ptr] "+&r"(p), [blocks] "+&r"(blocks) : : "cc", "memory");
    return p;
}

/* Low 64 bits of the loaded YMM supply the next load address. */
NOINLINE uint64_t ymm_low_pointer(struct fixture *f, uint64_t blocks) {
    uintptr_t p = (uintptr_t)f->pointers;
    __asm__ volatile("1:\n\t"
        R64("vmovups (%[ptr]), %%ymm0\n\tvmovq %%xmm0, %[ptr]\n\t") LOOP_END
        : [ptr] "+&r"(p), [blocks] "+&r"(blocks)
        : : "ymm0", "cc", "memory");
    return p;
}

/* Force the dependency through the upper 128-bit half, with explicit overhead. */
NOINLINE uint64_t ymm_high_pointer(struct fixture *f, uint64_t blocks) {
    uintptr_t p = (uintptr_t)f->pointers;
    __asm__ volatile("1:\n\t"
        R64("vmovups (%[ptr]), %%ymm0\n\t"
            "vextractf128 $1, %%ymm0, %%xmm1\n\tvmovq %%xmm1, %[ptr]\n\t") LOOP_END
        : [ptr] "+&r"(p), [blocks] "+&r"(blocks)
        : : "ymm0", "ymm1", "cc", "memory");
    return p;
}

/* 32-bit offsets fit in the scalar memory operand of VBROADCASTSS. */
NOINLINE uint64_t broadcast_offset(struct fixture *f, uint64_t blocks) {
    uintptr_t index = 0;
    const void *base = f->offsets;
    __asm__ volatile("1:\n\t"
        R64("vbroadcastss (%[base],%[index]), %%ymm0\n\t"
            "vmovd %%xmm0, %k[index]\n\t") LOOP_END
        : [index] "+&r"(index), [blocks] "+&r"(blocks)
        : [base] "r"(base) : "ymm0", "cc", "memory");
    return index;
}

/* 64 independent 32-byte loads, all within four already-touched cache lines. */
NOINLINE uint64_t independent_loads(struct fixture *f, uint64_t blocks) {
    const void *base = f->pointers;
    uint64_t result;
    __asm__ volatile("1:\n\t"
        R16("vmovups 0(%[base]), %%ymm0\n\t"
            "vmovups 64(%[base]), %%ymm1\n\t"
            "vmovups 128(%[base]), %%ymm2\n\t"
            "vmovups 192(%[base]), %%ymm3\n\t") LOOP_END
        "vmovq %%xmm3, %[result]\n\t"
        : [blocks] "+&r"(blocks), [result] "=r"(result)
        : [base] "r"(base) : "ymm0", "ymm1", "ymm2", "ymm3", "cc", "memory");
    return result;
}

NOINLINE uint64_t fma_dependency(struct fixture *f, uint64_t blocks) {
    float result;
    __asm__ volatile("vxorps %%ymm0, %%ymm0, %%ymm0\n\t"
        "vbroadcastss %[one], %%ymm1\n\t1:\n\t"
        R64("vfmadd231ps %%ymm1, %%ymm1, %%ymm0\n\t") LOOP_END
        "vmovss %%xmm0, %[result]\n\t"
        : [blocks] "+&r"(blocks), [result] "=m"(result)
        : [one] "m"(f->one) : "ymm0", "ymm1", "cc", "memory");
    return (uint64_t)result;
}

static int supported(void) {
    __builtin_cpu_init();
    return __builtin_cpu_supports("avx2") && __builtin_cpu_supports("fma");
}
static inline uint64_t ticks_begin(void) {
    uint32_t lo, hi;
    __asm__ volatile("lfence\n\trdtsc\n\tlfence" : "=a"(lo), "=d"(hi) : : "memory");
    return ((uint64_t)hi << 32) | lo;
}
static inline uint64_t ticks_end(void) {
    uint32_t lo, hi, aux;
    __asm__ volatile("rdtscp\n\tlfence" : "=a"(lo), "=d"(hi), "=c"(aux) : : "memory");
    return ((uint64_t)hi << 32) | lo;
}

typedef uint64_t (*kernel)(struct fixture *, uint64_t);
static const struct { const char *name; kernel fn; } cases[] = {
    {"scalar_pointer_chain", scalar_pointer},
    {"ymm_load_low_pointer_chain", ymm_low_pointer},
    {"ymm_load_high_pointer_chain", ymm_high_pointer},
    {"memory_broadcast_offset_chain", broadcast_offset},
    {"independent_ymm_loads", independent_loads},
    {"fp32_fma_dependency", fma_dependency},
};

static int self_test(struct fixture *f) {
    for (uint64_t blocks = 1; blocks <= 3; ++blocks) {
        unsigned next = (unsigned)(blocks * UNROLL * 13 % NODES);
        uintptr_t want = (uintptr_t)&f->pointers[next];
        if (scalar_pointer(f, blocks) != want || ymm_low_pointer(f, blocks) != want ||
            ymm_high_pointer(f, blocks) != want || broadcast_offset(f, blocks) != next * 64 ||
            independent_loads(f, blocks) != f->pointers[3].word[0] ||
            fma_dependency(f, blocks) != blocks * UNROLL) {
            fprintf(stderr, "self-test failed at blocks=%" PRIu64 "\n", blocks);
            return 1;
        }
    }
    puts("self-test passed: ring traversal, upper/lower halves, broadcast offsets, loads, FP32 FMA");
    return 0;
}
#endif

static uint64_t number(const char *s, uint64_t maximum) {
    char *end;
    if (!s[0] || s[0] == '-') goto bad;
    errno = 0;
    unsigned long long v = strtoull(s, &end, 10);
    if (errno || *end || !v || v > maximum) goto bad;
    return v;
bad:
    fprintf(stderr, "Invalid positive integer (maximum %" PRIu64 "): %s\n", maximum, s);
    exit(2);
}

#if defined(__linux__) && defined(__x86_64__)
struct counter { uint64_t value, enabled, running; };
static struct counter read_counter(int fd) {
    struct counter c;
    if (read(fd, &c, sizeof(c)) != sizeof(c)) { perror("read cycles"); exit(1); }
    return c;
}
static void event_ioctl(int fd, unsigned long op) {
    if (ioctl(fd, op, 0) < 0) { perror("perf ioctl"); exit(1); }
}
static int open_cycles(void) {
    struct perf_event_attr a;
    memset(&a, 0, sizeof(a));
    a.size = sizeof(a);
    a.type = PERF_TYPE_HARDWARE;
    a.config = PERF_COUNT_HW_CPU_CYCLES;
    a.disabled = 1;
    a.pinned = 1;
    a.exclude_kernel = 1;
    a.exclude_hv = 1;
    a.read_format = PERF_FORMAT_TOTAL_TIME_ENABLED | PERF_FORMAT_TOTAL_TIME_RUNNING;
    return (int)syscall(__NR_perf_event_open, &a, 0, -1, -1, 0);
}
static int bind_cpu(int requested) {
    cpu_set_t allowed, chosen;
    if (sched_getaffinity(0, sizeof(allowed), &allowed)) { perror("getaffinity"); exit(1); }
    int cpu = requested;
    if (cpu < 0) {
        for (cpu = 0; cpu < CPU_SETSIZE && !CPU_ISSET(cpu, &allowed); ++cpu) {}
    }
    if (cpu >= CPU_SETSIZE || !CPU_ISSET(cpu, &allowed)) {
        fprintf(stderr, "CPU is outside this process's allowed affinity\n"); exit(2);
    }
    CPU_ZERO(&chosen); CPU_SET(cpu, &chosen);
    if (sched_setaffinity(0, sizeof(chosen), &chosen)) { perror("setaffinity"); exit(1); }
    return cpu;
}
static uint64_t wall_ns(void) {
    struct timespec ts;
    if (clock_gettime(CLOCK_MONOTONIC, &ts)) { perror("clock_gettime"); exit(1); }
    return (uint64_t)ts.tv_sec * 1000000000 + ts.tv_nsec;
}
#endif

int main(int argc, char **argv) {
    uint64_t blocks = 25000, trials = 11;
    int self = 0, tsc_only = 0, cpu = -1;
    for (int i = 1; i < argc; ++i) {
        if (!strcmp(argv[i], "--self-test")) self = 1;
        else if (!strcmp(argv[i], "--tsc-only")) tsc_only = 1;
        else if (!strcmp(argv[i], "--blocks") && i + 1 < argc) blocks = number(argv[++i], 1000000);
        else if (!strcmp(argv[i], "--trials") && i + 1 < argc) trials = number(argv[++i], 101);
        else if (!strcmp(argv[i], "--cpu") && i + 1 < argc) {
            /* Permit CPU zero, with strict parsing. */
            const char *s = argv[++i];
            cpu = !strcmp(s, "0") ? 0 : (int)number(s, 65535);
        } else {
            fprintf(stderr, "Usage: %s [--self-test] [--blocks 1..1000000] [--trials 1..101] [--cpu N] [--tsc-only]\n", argv[0]);
            return 2;
        }
    }
#if !defined(__x86_64__)
    (void)blocks; (void)trials; (void)self; (void)tsc_only; (void)cpu;
    (void)setup; (void)sink;
    fprintf(stderr, "SKIP: requires x86-64 AVX2/FMA; no target measurements taken\n");
    return 77;
#else
    if (!supported()) { fprintf(stderr, "SKIP: CPU lacks AVX2/FMA\n"); return 77; }
    static struct fixture f;
    if (self) { setup(&f); return self_test(&f); }
#if !defined(__linux__)
    (void)blocks; (void)trials; (void)tsc_only; (void)cpu;
    (void)ticks_begin; (void)ticks_end; (void)cases; (void)sink;
    fprintf(stderr, "SKIP: measurements require Linux x86-64; use --self-test for host validation\n");
    return 77;
#else
    cpu = bind_cpu(cpu);
    setup(&f); /* First-touch after affinity. */
    if (self_test(&f)) return 1;
    int fd = tsc_only ? -1 : open_cycles();
    if (!tsc_only && fd < 0) {
        perror("perf_event_open CPU_CYCLES");
        fprintf(stderr, "No measurements taken. Use --tsc-only for explicitly labelled TSC ticks (not core cycles).\n");
        return 1;
    }
    printf("# cpu=%d blocks=%" PRIu64 " trials=%" PRIu64 " steps_per_block=%d pointer_ring_bytes=%zu offsets_ring_bytes=%zu\n",
           cpu, blocks, trials, UNROLL, sizeof(f.pointers), sizeof(f.offsets));
    printf("# timer=%s; chains include all named extraction/transfer operations; no load-only latency inferred\n",
           tsc_only ? "TSC_ONLY_NOT_CORE_CYCLES" : "PERF_USER_CPU_CYCLES");
    puts("case,trial,steps,core_cycles,core_cycles_per_step,steps_per_core_cycle,tsc_ticks,tsc_ticks_per_step,wall_ns,enabled_ns,running_ns");
    for (uint64_t trial = 0; trial < trials; ++trial) {
        /* Rotate order to reduce systematic frequency/order bias. */
        for (size_t j = 0; j < sizeof(cases)/sizeof(cases[0]); ++j) {
            size_t k = (j + trial) % (sizeof(cases)/sizeof(cases[0]));
            sink = cases[k].fn(&f, blocks); /* Warmup with the same instruction mix. */
            struct counter before = {0}, after = {0};
            if (fd >= 0) {
                before = read_counter(fd);
                event_ioctl(fd, PERF_EVENT_IOC_RESET);
            }
            uint64_t ns0 = wall_ns();
            if (fd >= 0) event_ioctl(fd, PERF_EVENT_IOC_ENABLE);
            uint64_t t0 = ticks_begin();
            uint64_t value = cases[k].fn(&f, blocks);
            uint64_t t1 = ticks_end();
            if (fd >= 0) event_ioctl(fd, PERF_EVENT_IOC_DISABLE);
            uint64_t ns1 = wall_ns();
            sink = value;
            if (fd >= 0) after = read_counter(fd);
            uint64_t enabled = after.enabled-before.enabled, running = after.running-before.running;
            if (fd >= 0 && (!after.value || !running || enabled != running)) {
                fprintf(stderr, "Rejected counter sample: unscheduled/multiplexed event\n"); close(fd); return 1;
            }
            uint64_t steps = blocks * UNROLL;
            printf("%s,%" PRIu64 ",%" PRIu64 ",", cases[k].name, trial, steps);
            if (fd >= 0) printf("%" PRIu64 ",%.9f,%.9f,", after.value,
                                (double)after.value/steps, (double)steps/after.value);
            else printf("NA,NA,NA,");
            printf("%" PRIu64 ",%.9f,%" PRIu64 ",%" PRIu64 ",%" PRIu64 "\n",
                   t1-t0, (double)(t1-t0)/steps, ns1-ns0, enabled, running);
        }
    }
    if (fd >= 0) close(fd);
    return 0;
#endif
#endif
}
