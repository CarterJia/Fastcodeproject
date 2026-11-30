#ifndef CONV1X1_TIMING_H
#define CONV1X1_TIMING_H
#ifndef __linux__
#error "Hardware benchmark requires Linux x86-64; use portable-check on ARM."
#endif
#include <immintrin.h>
#include <x86intrin.h>
#include <linux/perf_event.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/syscall.h>
#include <time.h>
#include <unistd.h>

typedef struct { uint64_t cycles, enabled, running; } cycle_read;
static void timing_error(const char *what) { perror(what); exit(1); }

/* Intrinsics, not an un-serialized RDTSC or a fixed GHz multiplier.
 * RDTSCP provides the core ID to reject migration; LFENCE prevents younger
 * instructions moving across the timestamp. TSC ticks are NOT core cycles. */
static inline uint64_t timestamp(unsigned *aux) {
    _mm_lfence();
    uint64_t t=__rdtscp(aux);
    _mm_lfence();
    return t;
}
static double wall_seconds(void) {
    struct timespec ts;
    if (clock_gettime(CLOCK_MONOTONIC_RAW,&ts)) timing_error("clock_gettime");
    return (double)ts.tv_sec+ts.tv_nsec*1e-9;
}
static int open_core_cycles(void) {
    struct perf_event_attr attr;
    memset(&attr,0,sizeof(attr));
    attr.type=PERF_TYPE_HARDWARE;
    attr.size=sizeof(attr);
    attr.config=PERF_COUNT_HW_CPU_CYCLES;
    attr.disabled=1;
    attr.exclude_kernel=1;
    attr.exclude_hv=1;
    attr.read_format=PERF_FORMAT_TOTAL_TIME_ENABLED|PERF_FORMAT_TOTAL_TIME_RUNNING;
    int fd=(int)syscall(__NR_perf_event_open,&attr,0,-1,-1,0);
    if (fd<0) {
        perror("perf_event_open(CPU_CYCLES)");
        fprintf(stderr,"Cannot measure FLOPs/core-cycle. Enable user perf counters on ece006; no TSC-to-core-cycle guess will be used.\n");
        exit(1);
    }
    return fd;
}
static void begin_core_cycles(int fd) {
    if (ioctl(fd,PERF_EVENT_IOC_RESET,0) || ioctl(fd,PERF_EVENT_IOC_ENABLE,0))
        timing_error("enable CPU_CYCLES");
}
static uint64_t end_core_cycles(int fd) {
    cycle_read r;
    if (ioctl(fd,PERF_EVENT_IOC_DISABLE,0)) timing_error("disable CPU_CYCLES");
    if (read(fd,&r,sizeof(r))!=(ssize_t)sizeof(r)) timing_error("read CPU_CYCLES");
    if (!r.cycles || !r.running || r.enabled!=r.running) {
        fprintf(stderr,"Rejected zero or multiplexed CPU_CYCLES counter (enabled=%llu running=%llu).\n",
                (unsigned long long)r.enabled,(unsigned long long)r.running);
        exit(1);
    }
    return r.cycles;
}
#endif
