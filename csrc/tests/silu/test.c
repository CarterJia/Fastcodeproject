#define _GNU_SOURCE
#include "kernels.h"
#include <float.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#if defined(__unix__) || defined(__APPLE__)
#include <sys/mman.h>
#include <unistd.h>
#endif

typedef void (*kernel_fn)(const float *, float *, size_t);
static double max_abs, max_rel;
static size_t checked;

/* Independent double-precision reference, stable over all finite FP32. */
static double reference(float x) {
    if (isnan(x)) return NAN;
    if (isinf(x)) return x > 0 ? INFINITY : -0.0;
    double e = exp(-fabs((double)x));
    return x >= 0 ? (double)x / (1.0 + e) : (double)x * e / (1.0 + e);
}

/* Inline assembly is not instrumented by ASan: guard pages independently
 * catch out-of-bounds vector reads/stores on the real target path. */
static void check_guard_pages(kernel_fn fn) {
#if defined(__unix__) || defined(__APPLE__)
    long page_size = sysconf(_SC_PAGESIZE);
    if (page_size < 1024) exit(2);
    size_t page = (size_t)page_size;
    char *in = mmap(NULL, 2*page, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0);
    char *out = mmap(NULL, 2*page, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0);
    if (in == MAP_FAILED || out == MAP_FAILED ||
        mprotect(in+page, page, PROT_NONE) || mprotect(out+page, page, PROT_NONE)) {
        perror("guard pages"); exit(2);
    }
    const size_t counts[] = {23,24,25,31,32,33,39,40,41,47,48,49,63,64,65,71,72,73,79,80,81,95,96,97,119,120,121};
    for (size_t c=0;c<sizeof(counts)/sizeof(counts[0]);++c) {
        size_t n=counts[c];
        float *x=(float *)(in+page)-n, *y=(float *)(out+page)-n;
        for (size_t i=0;i<n;++i) {x[i]=0.5f*((int)(i%17)-8);y[i]=NAN;}
        fn(x,y,n);
        for (size_t i=0;i<n;++i) {
            double want=reference(x[i]);
            if (!isfinite(y[i]) || fabs(y[i]-want)>2e-6+5e-6*fabs(want)) {
                fprintf(stderr,"Guard-page numerical failure at count=%zu index=%zu\n",n,i);exit(1);
            }
        }
    }
    munmap(in,2*page);munmap(out,2*page);
#else
    (void)fn;
#endif
}

static void check(kernel_fn fn, const float *source, size_t n) {
    float *input_storage = malloc((n + 1) * sizeof(float));
    if (!input_storage) exit(2);
    float *x = input_storage + 1;
    memcpy(x, source, n * sizeof(float)); /* ASan catches input overreads. */
    float *storage = malloc((n + 2) * sizeof(float));
    if (!storage) exit(2);
    float *y = storage + 1; /* Deliberately unaligned output. */
    storage[0] = storage[n+1] = 12345.0f;
    for (size_t i=0; i<n; ++i) y[i] = NAN;
    fn(x, y, n);
    if (storage[0] != 12345.0f || storage[n+1] != 12345.0f) {
        fprintf(stderr, "Output boundary overwritten\n"); exit(1);
    }
    for (size_t i=0; i<n; ++i) {
        double want = reference(x[i]), got = y[i];
        if (isnan(want)) { if (isnan(got)) continue; }
        else if (isinf(want)) { if (got == want) continue; }
        else {
            double err = fabs(got-want);
            if (err > max_abs) max_abs = err;
            if (fabs(want)>1e-30 && err/fabs(want)>max_rel) max_rel=err/fabs(want);
            if (isfinite(got) && err <= 2e-6 + 5e-6*fabs(want)) {
                if (want == 0.0 && signbit((float)want) != signbit(y[i])) {
                    fprintf(stderr, "Signed zero mismatch for x=%g\n", x[i]); exit(1);
                }
                ++checked; continue;
            }
        }
        fprintf(stderr, "Mismatch at %zu: x=%.9g got=%.9g reference=%.17g\n", i, x[i], got, want);
        exit(1);
    }
    /* Scheduling/load changes must preserve each non-NaN result bitwise. */
    if (fn == silu_f32_mask40 || fn == silu_f32_sched40) {
        float *baseline = malloc((n ? n : 1) * sizeof(float));
        if (!baseline) exit(2);
        silu_f32(x, baseline, n);
        for (size_t i=0; i<n; ++i) {
            if (!isnan(y[i]) && memcmp(y+i, baseline+i, sizeof(float))) {
                fprintf(stderr, "Bitwise difference from vector40 at %zu, count=%zu\n", i, n);
                exit(1);
            }
        }
        free(baseline);
    }
    free(storage);
    free(input_storage);
}

int main(void) {
    kernel_fn kernels[] = {silu_f32_scalar, silu_f32_vector8, silu_f32_staged40, silu_f32, silu_f32_vector32c3, silu_f32_vector24c6, silu_f32_mask40, silu_f32_sched40};
    const char *names[] = {"scalar", "vector8", "staged40", "vector40", "vector32c3", "vector24c6", "vector40_mask", "vector40_sched"};
    float edge[] = {NAN, INFINITY, -INFINITY, FLT_MAX, -FLT_MAX,
        0.0f, -0.0f, FLT_MIN, -FLT_MIN, 0x1p-149f, -0x1p-149f,
        -1000, -104, -90, -80.001f, -80, 80, 80.001f, 90, 1000};
    const size_t n=200001;
    float *base=malloc((n+1)*sizeof(float));
    if (!base) return 2;
    float *x=base+1; /* Deliberately unaligned input. */
    for (size_t k=0; k<sizeof(kernels)/sizeof(kernels[0]); ++k) {
        max_abs=max_rel=0; checked=0;
        kernels[k](NULL,NULL,0);
        check_guard_pages(kernels[k]);
        check(kernels[k], edge, sizeof(edge)/sizeof(edge[0]));
        /* Exercise signed zeros and range boundaries on the vector fast path. */
        float fast_edge[] = {0.0f, -0.0f, 80, -80, FLT_MIN, -FLT_MIN,
            0x1p-149f, -0x1p-149f, 1, -1, 0.3465736f, -0.3465736f,
            79.999f, -79.999f, 2, -2};
        check(kernels[k], fast_edge, sizeof(fast_edge)/sizeof(fast_edge[0]));
        for (size_t i=0;i<n;++i) x[i]=-80.0f+160.0f*(float)i/(float)(n-1);
        check(kernels[k],x,n);
        for (size_t count=0;count<130;++count) check(kernels[k],x,count);
        /* Mixed signs and exceptional values in every lane, including tails. */
        float block[80];
        for (size_t i=0;i<80;++i) block[i]=(float)i*2.0f-79.0f;
        check(kernels[k],block,80);
        for (size_t lane=0;lane<80;++lane) {
            float saved=block[lane];
            for (size_t j=0;j<sizeof(edge)/sizeof(edge[0]);++j) {
                block[lane]=edge[j];
                check(kernels[k],block,80);
            }
            block[lane]=saved;
        }
        /* Positive and negative normal/subnormal/exceptional bit patterns. */
        uint32_t state=123456789;
        for (size_t i=0;i<n;++i) {
            state=1664525u*state+1013904223u;
            union { uint32_t u; float f; } bits={.u=state};
            x[i]=bits.f;
        }
        check(kernels[k],x,n);
        printf("%s: %zu finite checks, max_abs=%.9g max_rel=%.9g PASS\n", names[k],checked,max_abs,max_rel);
    }
    free(base);
    return 0;
}
