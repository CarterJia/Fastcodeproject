#include "kernels.h"
#include "tiles.h"
#include "math_core.h"
#include <immintrin.h>

static inline int fast_vectors(const float *x, size_t n) {
    const __m256 low = _mm256_set1_ps(-80.0f), high = _mm256_set1_ps(80.0f);
    for (size_t i = 0; i < n; i += 8) {
        __m256 v = _mm256_loadu_ps(x+i);
        __m256 valid = _mm256_and_ps(_mm256_cmp_ps(v, low, _CMP_GE_OQ),
                                    _mm256_cmp_ps(v, high, _CMP_LE_OQ));
        if (_mm256_movemask_ps(valid) != 255) return 0;
    }
    return 1;
}

/* A mixed large tile falls back to individual 8-lane decisions. This keeps
 * ordinary vectors fast even if one neighboring vector has a special lane. */
#define DEFINE_WRAPPER(NAME, U, TILE, TILE1, FALLBACK) \
void NAME(const float *input, float *output, size_t count) { \
    size_t i = 0; \
    for (; count-i >= 8*(U); i += 8*(U)) { \
        if (fast_vectors(input+i, 8*(U))) { \
            TILE(input+i, output+i); \
        } else { \
            for (size_t j = 0; j < 8*(U); j += 8) { \
                if (fast_vectors(input+i+j, 8)) TILE1(input+i+j, output+i+j); \
                else for (size_t lane = 0; lane < 8; ++lane) \
                    output[i+j+lane] = FALLBACK(input[i+j+lane]); \
            } \
        } \
    } \
    for (; count-i >= 8; i += 8) { \
        if (fast_vectors(input+i, 8)) TILE1(input+i, output+i); \
        else for (size_t lane = 0; lane < 8; ++lane) \
            output[i+lane] = FALLBACK(input[i+lane]); \
    } \
    for (; i < count; ++i) output[i] = FALLBACK(input[i]); \
}
#define DEFINE_VARIANT(U) \
    DEFINE_WRAPPER(exp_avx2_u##U, U, exp_tile_u##U, exp_tile_u1, expf) \
    DEFINE_WRAPPER(silu_avx2_u##U, U, silu_tile_u##U, silu_tile_u1, silu_scalar_fallback)
DEFINE_VARIANT(1)
DEFINE_VARIANT(2)
DEFINE_VARIANT(4)
DEFINE_VARIANT(5)
