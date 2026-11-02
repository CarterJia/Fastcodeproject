/* Test-only semantic substitute for ARM hosts, NEVER used for benchmarks.
 * Compile the real kernel with -Iportable_test to check its indexing and
 * numerical algorithm. This does not validate x86 hardware behavior. */
#ifndef CONV1X1_PORTABLE_INTRINSICS_H
#define CONV1X1_PORTABLE_INTRINSICS_H
#include <math.h>
#include <string.h>
typedef struct { float lane[8]; } __m256;
static inline __m256 _mm256_setzero_ps(void) {
    __m256 r={{0}}; return r;
}
static inline __m256 _mm256_loadu_ps(const float *p) {
    __m256 r; memcpy(r.lane,p,sizeof(r.lane)); return r;
}
static inline void _mm256_storeu_ps(float *p, __m256 a) {
    memcpy(p,a.lane,sizeof(a.lane));
}
static inline __m256 _mm256_broadcast_ss(const float *p) {
    __m256 r; for (int i=0;i<8;++i) r.lane[i]=*p; return r;
}
static inline __m256 _mm256_fmadd_ps(__m256 a,__m256 b,__m256 c) {
    __m256 r; for (int i=0;i<8;++i) r.lane[i]=fmaf(a.lane[i],b.lane[i],c.lane[i]); return r;
}
#endif
