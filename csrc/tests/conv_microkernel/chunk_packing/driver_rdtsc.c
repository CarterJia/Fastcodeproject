#define _GNU_SOURCE
#include <string.h>
#include <x86intrin.h>
#define MAX_FREQ 3.2
#define BASE_FREQ 2.1
static inline unsigned long long read_tsc(void) {
    _mm_lfence();
    unsigned long long t=__rdtsc();
    _mm_lfence();
    return t;
}
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#include "conv.h"
#ifdef USE_AVX256
void conv2d_f32_avx256(float*,float*,float*,float*,int,int,int,int,int,int,int,int,int);
#define conv2d_f32 conv2d_f32_avx256
#endif

/* Requested legacy metric: estimated cycles = TSC ticks * 3.2 / 2.1.
 * These are frequency-scaled estimates, not hardware core-cycle counts. */
static double seconds(void) {
    struct timespec t;
    if (clock_gettime(CLOCK_MONOTONIC, &t)) { perror("clock_gettime"); exit(1); }
    return t.tv_sec + t.tv_nsec * 1e-9;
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
    int offset=atoi(getenv("GAP_OFFSET") ? getenv("GAP_OFFSET") : "0");
    if(offset<0 || offset>15) { fprintf(stderr,"GAP_OFFSET must be 0..15\n"); exit(1); }
    void *xb=NULL, *wb=NULL;
    if(posix_memalign(&xb,64,(nx+16)*sizeof(float)) || posix_memalign(&wb,64,nw*sizeof(float))) exit(1);
    float *x=(float*)xb+offset, *w=wb;
    float *storage=malloc((ny+2*guard)*sizeof(float));
    if (!x || !w || !storage) { fprintf(stderr,"allocation failed\n"); exit(1); }
    float *y=storage+guard;
    for (size_t i=0;i<nx;++i) x[i]=sample();
    for (size_t i=0;i<nw;++i) w[i]=sample()/sqrtf((float)(ci*k*k));
    /* Layout 0=original, 1=prior padded rows (hi unchanged),
     * 2=compact [ci][3][26], 3=[ci][3][24] plus separate two-column halo,
     * 4=compact-height [ci][3][32]. All packing excluded from timing.
     * Page-aligned main array gives each complete 128x3x24 chunk a
     * 4096-byte-aligned start. Halo is separate, after a rounded main extent. */
    extern int packed_layout;
    extern float *input_halo;
    float *packed=NULL, *run_x=x;
    int run_wi=wi, run_hi=hi;
    if(packed_layout) {
        if(k!=3) abort();
        run_wi=packed_layout==3 ? 24 : packed_layout==2 ? 26 : 32;
        run_hi=packed_layout==1 ? hi : 3;
        size_t main_bytes=(size_t)batches*ci*run_hi*run_wi*sizeof(float);
        size_t rounded=(main_bytes+4095)&~(size_t)4095;
        size_t halo_bytes=(size_t)batches*ci*3*2*sizeof(float);
        if(posix_memalign((void**)&packed,4096,rounded+halo_bytes+64)) exit(1);
        memset(packed,0,rounded+halo_bytes+64);
        input_halo=(float*)((char*)packed+rounded);
        for(int ic=0;ic<ci;++ic) for(int ky=0;ky<3;++ky) {
            const float *src=x+((size_t)ni*ci*hi+ic*hi+ky)*wi;
            memcpy(packed+((size_t)ni*ci*run_hi+ic*run_hi+ky)*run_wi,
                   src,(packed_layout==3 ? 24 : 26)*sizeof(float));
            if(packed_layout==3)
                memcpy(input_halo+((size_t)ni*ci*3+ic*3+ky)*2,src+24,2*sizeof(float));
        }
        run_x=packed;
    }
    printf("layout=%d original_wi=%d run_wi=%d run_hi=%d offset=%d\n",packed_layout,wi,run_wi,run_hi,offset);
    double max_error=0;
    int failed=0;
    /* Two calls with different initial contents check overwrite semantics.
     * NaNs expose missing writes; finite sentinels expose unwanted writes. */
    for (int pass=0;pass<2;++pass) {
        float sentinel=pass ? 12345.0f : NAN;
        for (size_t i=0;i<ny+2*guard;++i) storage[i]=sentinel;
        conv2d_f32(run_x,y,w,NULL,ni,run_wi,run_hi,wo,ho,ci,co,1,k);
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
        double times[7], cycle_counts[7];
        const double ops=2.0*co*24*ci*k*k;
        for (int i=0;i<iterations;++i) conv2d_f32(run_x,y,w,NULL,ni,run_wi,run_hi,wo,ho,ci,co,1,k);
        putchar('\n');
        for (int trial=0;trial<7;++trial) {
            double start=seconds();
            unsigned long long tick_start=read_tsc();
            for (int i=0;i<iterations;++i)
                conv2d_f32(run_x,y,w,NULL,ni,run_wi,run_hi,wo,ho,ci,co,1,k);
            unsigned long long ticks=read_tsc()-tick_start;
            double elapsed=seconds()-start;
            double actual=(double)ticks*MAX_FREQ/BASE_FREQ;
            times[trial]=elapsed/iterations;
            cycle_counts[trial]=(double)actual/iterations;
            printf("TRIAL %d ns=%.3f estimated_cycles=%.3f scaled_RDTSC_FLOPs/cycle=%.6f GFLOP/s=%.6f scaled_cycles_per_wall_ns=%.6f\n",
                   trial, times[trial]*1e9,cycle_counts[trial],ops/cycle_counts[trial],
                   ops/times[trial]/1e9,cycle_counts[trial]/times[trial]/1e9);
        }
        /* Sort both independently: summaries are medians of each metric. */
        for (int i=1;i<7;++i)
            for (int j=i;j>0;--j) {
                if (times[j]<times[j-1]) { double t=times[j]; times[j]=times[j-1]; times[j-1]=t; }
                if (cycle_counts[j]<cycle_counts[j-1]) { double t=cycle_counts[j]; cycle_counts[j]=cycle_counts[j-1]; cycle_counts[j-1]=t; }
            }
        printf("SUMMARY scaled_RDTSC_FLOPs/cycle=%.6f GFLOP/s=%.6f ns=%.3f",
               ops/cycle_counts[3],ops/times[3]/1e9,times[3]*1e9);
    }
    putchar('\n');
    free(packed); free(xb); free(wb); free(storage);
    return failed;
}

int main(int argc, char **argv)
{
    extern int packed_layout;
    packed_layout=atoi(getenv("PACK_LAYOUT") ? getenv("PACK_LAYOUT") : "3");
    if(packed_layout<0 || packed_layout>4) return 1;
    extern int block_channels;
    block_channels=atoi(getenv("BLOCK_CI") ? getenv("BLOCK_CI") : "0");
    if(block_channels<0) return 1;
    printf("BLOCK_CI=%d (0=original)\n",block_channels);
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
    printf("Timing: serialized RDTSC, estimated_cycles=ticks*3.2/2.1\n");
    printf("iterations=%ld per trial; warmup=%ld; trials=7\n",iterations,iterations);
    /* One tile with a large, 4608-term reduction. */
    int ci=atoi(getenv("GAP_CI") ? getenv("GAP_CI") : "512");
    int wo=atoi(getenv("GAP_WO") ? getenv("GAP_WO") : "53");
    if(ci<1 || ci>4096 || wo<24 || wo>512) return 1;
    int failed=run_case(atoi(getenv("TEST_K") ? getenv("TEST_K") : "3"),ci,atoi(getenv("TEST_CO") ? getenv("TEST_CO") : "4"),atoi(getenv("TEST_NI") ? getenv("TEST_NI") : "1"),wo,(int)iterations);
    printf("%d/1 microkernel cases passed\n", !failed);
    return failed ? 1 : 0;
}
