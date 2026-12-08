#define _POSIX_C_SOURCE 200809L
#include "model.h"
#include "io.h"
#include <x86intrin.h>
#include <omp.h>
#include <stdint.h>
#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>
extern int yolo_model_forward_native_nhwc(YoloModel *model);
int main(int argc,char **argv) {
    if(argc!=6) {fprintf(stderr,"Usage: %s WEIGHTS INPUT_NHWC OUTPUT ITERATIONS THREADS\n",argv[0]);return 1;}
    int iterations=atoi(argv[4]),threads=atoi(argv[5]);
    if(iterations<1||threads<1) return 1;
    omp_set_dynamic(0);omp_set_num_threads(threads);
    YoloModel *m=yolo_model_create();if(!m)return 1;
    int ok=read_f32_file(argv[1],m->parameters,m->parameter_count)==0 && read_f32_file(argv[2],m->input.data,640*640*3)==0 && yolo_model_prepare_native_nhwc_io(m)==0;
    if(!ok){fputs("Invalid inputs or model preparation failed\n",stderr);yolo_model_destroy(m);return 1;}
    for(int i=0;i<3;i++)yolo_model_forward_native_nhwc(m);
    uint64_t best=UINT64_MAX;double best_ms=1e99;
    for(int i=0;i<iterations;i++) {
        struct timespec a,b;unsigned aux;
        clock_gettime(CLOCK_MONOTONIC,&a);_mm_lfence();uint64_t start=__rdtsc();
        int status=yolo_model_forward_native_nhwc(m);
        uint64_t ticks=__rdtscp(&aux)-start;_mm_lfence();clock_gettime(CLOCK_MONOTONIC,&b);
        if(status){yolo_model_destroy(m);return 1;}
        double ms=(b.tv_sec-a.tv_sec)*1000.0+(b.tv_nsec-a.tv_nsec)*1e-6;
        if(ticks<best)best=ticks;if(ms<best_ms)best_ms=ms;
        printf("trial=%d rdtsc_ticks=%" PRIu64 " scaled_cycles=%.0f ms=%.6f\n",i+1,ticks,ticks*(3.4/2.4),ms);
    }
    printf("BEST threads=%d rdtsc_ticks=%" PRIu64 " cycles=%.0f ms=%.6f (ece006 scale=3.4/2.4)\n",threads,best,best*(3.4/2.4),best_ms);
    ok=write_f32_file(argv[3],m->predictions.data,8400*84)==0;
    yolo_model_destroy(m);return ok?0:1;
}
