#include "timing.h"

/* Open before importing the backends so their worker threads inherit the event. */
int open_counter(void) {
    struct perf_event_attr attr = {
        .type = PERF_TYPE_HARDWARE,
        .size = sizeof(attr),
        .config = PERF_COUNT_HW_CPU_CYCLES,
        .disabled = 1, .inherit = 1, .exclude_kernel = 1, .exclude_hv = 1,
        .read_format = PERF_FORMAT_TOTAL_TIME_ENABLED | PERF_FORMAT_TOTAL_TIME_RUNNING
    };
    int fd = syscall(__NR_perf_event_open, &attr, 0, -1, -1, PERF_FLAG_FD_CLOEXEC);
    if (fd < 0) timing_error("open inherited CPU_CYCLES");
    return fd;
}
void start_counter(int fd) { begin_core_cycles(fd); }
uint64_t stop_counter(int fd) { return end_core_cycles(fd); }
uint64_t read_ticks(void) {
    unsigned aux;
    return timestamp(&aux);
}
