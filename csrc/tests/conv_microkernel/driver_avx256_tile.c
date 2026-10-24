#include "cycle_counter.h"
#define _POSIX_C_SOURCE 200809L
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

#include "conv.h"
#ifdef USE_AVX256
void conv2d_f32_avx256(float*,float*,float*,float*,int,int,int,int,int,int,int,int,int);
#define conv2d_f32 conv2d_f32_avx256
#endif

/* Match the lab driver: estimate core cycles from TSC ticks at max turbo.
 * Actual AVX frequency may differ; these are not measured core cycles. */
#define MAX_FREQ 3.2
#define BASE_FREQ 2.1
static inline unsigned long long rdtsc(void)
{
    unsigned hi, lo;
    __asm__ __volatile__("rdtsc" : "=a"(lo), "=d"(hi));
    return ((unsigned long long)hi << 32) | lo;
}

static uint32_t rng = 645;
static float sample(void)
{
    rng = rng * 1664525u + 1013904223u;
    return ((int)(rng >> 16) - 32768) / 32768.0f;
}

/* Each call computes one 24-position by 4-channel tile. */
static int run_case(int k, int ci, int co, int ni, int wo, int iterations)
{
    const int batches=3, ho=3, hi=ho+k-1, wi=wo+k-1;
    const size_t nx=(size_t)batches*ci*hi*wi, nw=(size_t)co*ci*k*k;
    const size_t ny=(size_t)batches*co*ho*wo, guard=32;
    float *x=malloc(nx*sizeof(float)), *w=malloc(nw*sizeof(float));
    float *storage=malloc((ny+2*guard)*sizeof(float));
    if (!x || !w || !storage) { fprintf(stderr,"allocation failed\n"); exit(1); }
    float *y=storage+guard;
    for (size_t i=0;i<nx;++i) x[i]=sample();
    for (size_t i=0;i<nw;++i) w[i]=sample()/sqrtf((float)(ci*k*k));
    double max_error=0;
    int failed=0;
    /* Two calls with different initial contents check overwrite semantics.
     * NaNs expose missing writes; finite sentinels expose unwanted writes. */
    for (int pass=0;pass<2;++pass) {
        float sentinel=pass ? 12345.0f : NAN;
        for (size_t i=0;i<ny+2*guard;++i) storage[i]=sentinel;
        conv2d_f32(x,y,w,NULL,ni,wi,hi,wo,ho,ci,co,1,k);
        for (int batch=0;batch<batches;++batch)
            for (int c=0;c<co;++c)
                for (int yy=0;yy<ho;++yy)
                    for (int xx=0;xx<wo;++xx) {
                        float got=y[((size_t)batch*co*ho+c*ho+yy)*wo+xx];
                        if (batch!=ni || yy!=0 || xx>=24) {
                            if (pass ? got!=sentinel : !isnan(got)) failed=1;
                            continue;
                        }
                        double ref=0;
                        for (int ic=0;ic<ci;++ic)
                            for (int ky=0;ky<k;++ky)
                                for (int kx=0;kx<k;++kx)
                                    ref+=(double)x[((size_t)batch*ci*hi+ic*hi+yy+ky)*wi+xx+kx]
                                        *w[((size_t)c*ci+ic)*k*k+ky*k+kx];
                        double error=fabs((double)got-ref);
                        if (!isfinite(got) || error>1e-4+1e-4*fabs(ref)) {
                            if (!failed) fprintf(stderr,"mismatch batch=%d c=%d y=%d x=%d got=%g ref=%.12g\n",batch,c,yy,xx,got,ref);
                            failed=1;
                        }
                        if (error>max_error) max_error=error;
                    }
        for (size_t i=0;i<guard;++i)
            if (pass ? (storage[i]!=sentinel || storage[guard+ny+i]!=sentinel)
                     : (!isnan(storage[i]) || !isnan(storage[guard+ny+i]))) failed=1;
    }
    printf("%s tile=24x4 co=%d ci=%d k=%d reduction=%d ni=%d wo=%d max_error=%.3g",
           failed ? "FAIL" : "PASS",co,ci,k,ci*k*k,ni,wo,max_error);
    if (!failed && iterations) {
        double times[7];
        for (int i=0;i<iterations;++i) conv2d_f32(x,y,w,NULL,ni,wi,hi,wo,ho,ci,co,1,k);
        for (int trial=0;trial<7;++trial) {
            start_cycles();
            unsigned long long start=rdtsc();
            for (int i=0;i<iterations;++i)
                conv2d_f32(x,y,w,NULL,ni,wi,hi,wo,ho,ci,co,1,k);
            times[trial]=(double)(rdtsc()-start)/iterations;
            uint64_t actual=stop_cycles();
            double ops=2.0*co*24*ci*k*k*iterations;
            printf("\nMEASURE conv trial=%d estimated=%.4f actual=%.4f GHz=%.4f\n",trial,ops/(times[trial]*iterations*MAX_FREQ/BASE_FREQ),ops/actual,actual/(times[trial]*iterations)*BASE_FREQ);
        }
        for (int i=1;i<7;++i)
            for (int j=i;j>0 && times[j]<times[j-1];--j) {
                double t=times[j]; times[j]=times[j-1]; times[j-1]=t;
            }
        double flops=2.0*co*24*ci*k*k;
        double estimated_cycles=times[3]*MAX_FREQ/BASE_FREQ;
        printf(" est_cycles=%.3f FLOPs/cycle=%.6f FLOPs/s=%.6e",
               estimated_cycles,flops/estimated_cycles,flops*BASE_FREQ*1e9/times[3]);
    }
    putchar('\n');
    free(x); free(w); free(storage);
    return failed;
}

int main(int argc, char **argv)
{
    long iterations=1000;
    if (argc>2) { fprintf(stderr,"usage: %s [iterations; 0=correctness only]\n",argv[0]); return 1; }
    if (argc==2) {
        char *end;
        iterations=strtol(argv[1],&end,10);
        if (!*argv[1] || *end || iterations<0 || iterations>10000000) {
            fprintf(stderr,"invalid iteration count\n"); return 1;
        }
    }
#ifdef USE_AVX256
    if (!__builtin_cpu_supports("avx2") || !__builtin_cpu_supports("fma")) {
        fprintf(stderr,"AVX2 and FMA required\n"); return 2;
    }
#else
    if (!__builtin_cpu_supports("avx512f")) {
        fprintf(stderr,"AVX-512F required\n"); return 2;
    }
#endif
    printf("iterations=%ld per trial; warmup=%ld; trials=7\n",iterations,iterations);
    /* One tile with a large, 4608-term reduction. */
    int failed=run_case(3,512,4,1,53,(int)iterations);
    printf("%d/1 microkernel cases passed\n", !failed);
    return failed ? 1 : 0;
}
