#define _GNU_SOURCE
#include <errno.h>
#include <linux/perf_event.h>
#include <stdint.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/syscall.h>
#include <unistd.h>

/* Read format: cycles, total_time_enabled, total_time_running. No scaling. */
int conv1x1_cycles_open(void) {
    struct perf_event_attr attr;
    memset(&attr, 0, sizeof(attr));
    attr.size = sizeof(attr);
    attr.type = PERF_TYPE_HARDWARE;
    attr.config = PERF_COUNT_HW_CPU_CYCLES;
    attr.disabled = 1;
    attr.pinned = 1;
    attr.exclude_kernel = 1;
    attr.exclude_hv = 1;
    attr.read_format = PERF_FORMAT_TOTAL_TIME_ENABLED | PERF_FORMAT_TOTAL_TIME_RUNNING;
    return (int)syscall(__NR_perf_event_open, &attr, 0, -1, -1, 0);
}

static int snapshot(int fd, uint64_t *values) {
    ssize_t count = read(fd, values, 3 * sizeof(*values));
    if (count == (ssize_t)(3 * sizeof(*values))) return 0;
    if (count >= 0) errno = EIO;
    return -1;
}

int conv1x1_cycles_begin(int fd, uint64_t *before) {
    /* RESET does not reset the cumulative enabled/running times. */
    if (snapshot(fd, before) || ioctl(fd, PERF_EVENT_IOC_RESET, 0)) return -1;
    return ioctl(fd, PERF_EVENT_IOC_ENABLE, 0);
}

int conv1x1_cycles_end(int fd, uint64_t *after) {
    if (ioctl(fd, PERF_EVENT_IOC_DISABLE, 0)) return -1;
    return snapshot(fd, after);
}
