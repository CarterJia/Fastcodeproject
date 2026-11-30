/* Test-only scalar semantics for ARM development. Never benchmark this shim.
 * Does not model x86 exceptions, rounding modes, FTZ/DAZ, or performance. */
#ifndef SILU_TEST_INTRINSICS_H
#define SILU_TEST_INTRINSICS_H
#include <math.h>
#include <stdint.h>
#include <string.h>
typedef struct { float lane[8]; } __m256;
typedef struct { int32_t lane[8]; } __m256i;
#define _MM_FROUND_TO_NEAREST_INT 0
#define _MM_FROUND_NO_EXC 8
#define _CMP_NLE_UQ 22
static inline __m256 _mm256_set1_ps(float f) {
    __m256 r; for(int i=0;i<8;++i) r.lane[i]=f; return r;
}
static inline __m256i _mm256_set1_epi32(int32_t n) {
    __m256i r; for(int i=0;i<8;++i) r.lane[i]=n; return r;
}
static inline __m256 _mm256_loadu_ps(const float *p) {
    __m256 r; memcpy(&r,p,sizeof r); return r;
}
static inline void _mm256_storeu_ps(float *p,__m256 a) { memcpy(p,&a,sizeof a); }
static inline __m256 _mm256_xor_ps(__m256 a,__m256 b) {
    uint32_t u[8],v[8]; __m256 r; memcpy(u,&a,sizeof u); memcpy(v,&b,sizeof v);
    for(int i=0;i<8;++i) u[i]^=v[i]; memcpy(&r,u,sizeof r); return r;
}
static inline __m256 _mm256_andnot_ps(__m256 a,__m256 b) {
    uint32_t u[8],v[8]; __m256 r; memcpy(u,&a,sizeof u); memcpy(v,&b,sizeof v);
    for(int i=0;i<8;++i) u[i]=~u[i]&v[i]; memcpy(&r,u,sizeof r); return r;
}
static inline __m256 _mm256_mul_ps(__m256 a,__m256 b) {
    __m256 r; for(int i=0;i<8;++i) r.lane[i]=a.lane[i]*b.lane[i]; return r;
}
static inline __m256 _mm256_div_ps(__m256 a,__m256 b) {
    __m256 r; for(int i=0;i<8;++i) r.lane[i]=a.lane[i]/b.lane[i]; return r;
}
static inline __m256 _mm256_fmadd_ps(__m256 a,__m256 b,__m256 c) {
    __m256 r; for(int i=0;i<8;++i) r.lane[i]=fmaf(a.lane[i],b.lane[i],c.lane[i]); return r;
}
static inline __m256 _mm256_fnmadd_ps(__m256 a,__m256 b,__m256 c) {
    __m256 r; for(int i=0;i<8;++i) r.lane[i]=fmaf(-a.lane[i],b.lane[i],c.lane[i]); return r;
}
static inline __m256 _mm256_round_ps(__m256 a,int mode) {
    (void)mode; __m256 r; for(int i=0;i<8;++i) r.lane[i]=nearbyintf(a.lane[i]); return r;
}
static inline __m256i _mm256_cvttps_epi32(__m256 a) {
    __m256i r; for(int i=0;i<8;++i) r.lane[i]=(int32_t)a.lane[i]; return r;
}
static inline __m256i _mm256_add_epi32(__m256i a,__m256i b) {
    __m256i r; for(int i=0;i<8;++i) r.lane[i]=a.lane[i]+b.lane[i]; return r;
}
static inline __m256i _mm256_slli_epi32(__m256i a,int n) {
    __m256i r; for(int i=0;i<8;++i) r.lane[i]=(int32_t)((uint32_t)a.lane[i]<<n); return r;
}
static inline __m256 _mm256_castsi256_ps(__m256i a) {
    __m256 r; memcpy(&r,&a,sizeof r); return r;
}
static inline __m256 _mm256_cmp_ps(__m256 a,__m256 b,int predicate) {
    (void)predicate; uint32_t u[8]; __m256 r;
    for(int i=0;i<8;++i) u[i]=!(a.lane[i]<=b.lane[i])?UINT32_MAX:0;
    memcpy(&r,u,sizeof r); return r;
}
static inline int _mm256_movemask_ps(__m256 a) {
    uint32_t u[8]; int r=0; memcpy(u,&a,sizeof u);
    for(int i=0;i<8;++i) r|=(int)(u[i]>>31)<<i; return r;
}
#endif
