#include "tiles.h"
#include "math_core.h"
#include <immintrin.h>
#include <stdatomic.h>

/* Expand explicit named vectors. Stage-major order exposes independent chains.
 * Inspect assembly: source naming is not a guarantee of physical allocation. */
#define EACH_1(M) M(0)
#define EACH_2(M) EACH_1(M) M(1)
#define EACH_4(M) EACH_2(M) M(2) M(3)
#define EACH_5(M) EACH_4(M) M(4)
#define LOAD_R(I) __m256 r##I = _mm256_loadu_ps(input + 8*(I)); \
    if (do_silu) r##I = _mm256_xor_ps(r##I, c);
#define REDUCE_N(I) __m256 n##I = _mm256_round_ps(_mm256_mul_ps(r##I, c), \
    _MM_FROUND_TO_NEAREST_INT | _MM_FROUND_NO_EXC);
#define REDUCE_R(I) r##I = _mm256_fnmadd_ps(n##I, c, r##I);
#define MAKE_SCALE(I) __m256 s##I = _mm256_castsi256_ps(_mm256_slli_epi32( \
    _mm256_add_epi32(_mm256_cvttps_epi32(n##I), _mm256_castps_si256(c)), 23));
#define INIT_P(I) __m256 p##I = c;
#define HORNER(I) p##I = _mm256_fmadd_ps(p##I, r##I, c);
#define DENOM(I) p##I = _mm256_fmadd_ps(s##I, p##I, c);
#define STORE_EXP(I) _mm256_storeu_ps(output + 8*(I), _mm256_mul_ps(s##I, p##I));
#define STORE_SILU(I) _mm256_storeu_ps(output + 8*(I), \
    _mm256_div_ps(_mm256_loadu_ps(input + 8*(I)), p##I));

#define DEFINE_TILE(NAME, EACH, SILU) \
__attribute__((noinline)) void NAME(const float *input, float *output) { \
    const int do_silu = SILU; \
    __m256 c = _mm256_set1_ps(-0.0f); \
    EACH(LOAD_R) \
    c = _mm256_set1_ps(EXP_LOG2E); EACH(REDUCE_N) \
    c = _mm256_set1_ps(EXP_LN2_HI); EACH(REDUCE_R) \
    c = _mm256_set1_ps(EXP_LN2_LO); EACH(REDUCE_R) \
    c = _mm256_castsi256_ps(_mm256_set1_epi32(127)); EACH(MAKE_SCALE) \
    c = _mm256_set1_ps(EXP_C5); EACH(INIT_P) \
    c = _mm256_set1_ps(EXP_C4); EACH(HORNER) \
    c = _mm256_set1_ps(EXP_C3); EACH(HORNER) \
    c = _mm256_set1_ps(EXP_C2); EACH(HORNER) \
    c = _mm256_set1_ps(EXP_C1); EACH(HORNER) \
    c = _mm256_set1_ps(EXP_C0); EACH(HORNER) \
    if (do_silu) { \
        EACH(DENOM) \
        /* Compiler fence only: emit no CPU fence. Force re-reading x instead \
         * of preserving the original inputs through the polynomial stage. */ \
        atomic_signal_fence(memory_order_acq_rel); \
        EACH(STORE_SILU) \
    } else { EACH(STORE_EXP) } \
}

DEFINE_TILE(exp_tile_u1, EACH_1, 0)
DEFINE_TILE(exp_tile_u2, EACH_2, 0)
DEFINE_TILE(exp_tile_u4, EACH_4, 0)
DEFINE_TILE(exp_tile_u5, EACH_5, 0)
DEFINE_TILE(silu_tile_u1, EACH_1, 1)
DEFINE_TILE(silu_tile_u2, EACH_2, 1)
DEFINE_TILE(silu_tile_u4, EACH_4, 1)
DEFINE_TILE(silu_tile_u5, EACH_5, 1)
