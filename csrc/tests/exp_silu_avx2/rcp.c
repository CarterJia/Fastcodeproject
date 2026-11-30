#include "rcp.h"
#include "math_core.h"
#include <immintrin.h>
#include <stdatomic.h>

/* Stage-major order exposes U independent chains. Compiler allocation is checked
 * in emitted assembly; the 3U+1 budget is not a promise of fixed YMM numbers. */
#define EACH_1(M) M(0)
#define EACH_4(M) EACH_1(M) M(1) M(2) M(3)
#define EACH_5(M) EACH_4(M) M(4)
#define LOAD_Z(I) __m256 r##I = _mm256_xor_ps(_mm256_loadu_ps(input+8*(I)),c);
/* n occupies the future polynomial slot, preserving z for range reduction. */
#define MAKE_N(I) __m256 n##I = _mm256_round_ps(_mm256_mul_ps(r##I,c), \
    _MM_FROUND_TO_NEAREST_INT | _MM_FROUND_NO_EXC);
#define REDUCE(I) r##I = _mm256_fnmadd_ps(n##I,c,r##I);
#define SCALE(I) __m256 s##I = _mm256_castsi256_ps(_mm256_slli_epi32( \
    _mm256_add_epi32(_mm256_cvttps_epi32(n##I),_mm256_castps_si256(c)),23));
#define INIT_P(I) __m256 p##I = c;
#define HORNER(I) p##I = _mm256_fmadd_ps(p##I,r##I,c);
#define DENOM(I) p##I = _mm256_fmadd_ps(s##I,p##I,c);
#define RECIP(I) p##I = _mm256_rcp_ps(p##I);
#define STORE(I) _mm256_storeu_ps(output+8*(I), \
    _mm256_mul_ps(_mm256_loadu_ps(input+8*(I)),p##I));

#define TILE(U, EACH) \
__attribute__((noinline)) void silu_rcp_tile_u##U(const float *input,float *output) { \
    __m256 c=_mm256_set1_ps(-0.0f); EACH(LOAD_Z) \
    c=_mm256_set1_ps(EXP_LOG2E); EACH(MAKE_N) \
    c=_mm256_set1_ps(EXP_LN2_HI); EACH(REDUCE) \
    c=_mm256_set1_ps(EXP_LN2_LO); EACH(REDUCE) \
    c=_mm256_castsi256_ps(_mm256_set1_epi32(127)); EACH(SCALE) \
    c=_mm256_set1_ps(EXP_C5); EACH(INIT_P) \
    c=_mm256_set1_ps(EXP_C4); EACH(HORNER) \
    c=_mm256_set1_ps(EXP_C3); EACH(HORNER) \
    c=_mm256_set1_ps(EXP_C2); EACH(HORNER) \
    c=_mm256_set1_ps(EXP_C1); EACH(HORNER) \
    c=_mm256_set1_ps(EXP_C0); EACH(HORNER) \
    EACH(DENOM) EACH(RECIP) \
    /* No CPU fence: discourage keeping all original x vectors live. */ \
    atomic_signal_fence(memory_order_acq_rel); EACH(STORE) \
}
TILE(1,EACH_1)
TILE(4,EACH_4)
TILE(5,EACH_5)

static inline int eligible(const float *x,size_t n) {
    const __m256 lo=_mm256_set1_ps(-80),hi=_mm256_set1_ps(80);
    for (size_t i=0;i<n;i+=8) {
        __m256 v=_mm256_loadu_ps(x+i);
        __m256 mask=_mm256_and_ps(_mm256_cmp_ps(v,lo,_CMP_GE_OQ),
                                  _mm256_cmp_ps(v,hi,_CMP_LE_OQ));
        if (_mm256_movemask_ps(mask)!=255) return 0;
    }
    return 1;
}
#define ENTRIES(U) \
void silu_rcp_fast_u##U(const float *x,float *y,size_t n) { \
    size_t i=0; \
    for (;n-i>=8*(U);i+=8*(U)) silu_rcp_tile_u##U(x+i,y+i); \
    for (;n-i>=8;i+=8) silu_rcp_tile_u1(x+i,y+i); \
    for (;i<n;++i) y[i]=silu_scalar_fallback(x[i]); \
} \
void silu_rcp_u##U(const float *x,float *y,size_t n) { \
    size_t i=0; \
    for (;n-i>=8*(U);i+=8*(U)) { \
        if (eligible(x+i,8*(U))) silu_rcp_tile_u##U(x+i,y+i); \
        else for (size_t j=0;j<8*(U);j+=8) { \
            if (eligible(x+i+j,8)) silu_rcp_tile_u1(x+i+j,y+i+j); \
            else for (size_t k=0;k<8;++k) y[i+j+k]=silu_scalar_fallback(x[i+j+k]); \
        } \
    } \
    for (;n-i>=8;i+=8) { \
        if (eligible(x+i,8)) silu_rcp_tile_u1(x+i,y+i); \
        else for (size_t k=0;k<8;++k) y[i+k]=silu_scalar_fallback(x[i+k]); \
    } \
    for (;i<n;++i) y[i]=silu_scalar_fallback(x[i]); \
}
ENTRIES(1)
ENTRIES(4)
ENTRIES(5)
