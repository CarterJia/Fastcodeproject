#define _GNU_SOURCE
#include <linux/perf_event.h>
#include <sys/syscall.h>
#include <sys/ioctl.h>
#include <unistd.h>
#include <string.h>
#include <stdint.h>
#include <stdlib.h>
#include <stdio.h>
static int fd=-1;
static void start_cycles(void) {
 if(fd<0) { struct perf_event_attr a; memset(&a,0,sizeof(a)); a.size=sizeof(a); a.type=PERF_TYPE_HARDWARE; a.config=PERF_COUNT_HW_CPU_CYCLES; a.read_format=PERF_FORMAT_TOTAL_TIME_ENABLED|PERF_FORMAT_TOTAL_TIME_RUNNING; a.disabled=1; a.exclude_kernel=1; a.exclude_hv=1; fd=syscall(__NR_perf_event_open,&a,0,-1,-1,0); if(fd<0){perror("perf_event_open");exit(1);} }
 if(ioctl(fd,PERF_EVENT_IOC_RESET,0)<0 || ioctl(fd,PERF_EVENT_IOC_ENABLE,0)<0) {perror("enable cycles");exit(1);}
}
static uint64_t stop_cycles(void) {
 struct { uint64_t cycles, enabled, running; } v;
 if(ioctl(fd,PERF_EVENT_IOC_DISABLE,0)<0 || read(fd,&v,sizeof(v))!=sizeof(v)) {perror("read cycles");exit(1);}
 if(v.running!=v.enabled) {fprintf(stderr,"Cycle counter multiplexed; measurement rejected\n");exit(1);}
 return v.cycles;
}
