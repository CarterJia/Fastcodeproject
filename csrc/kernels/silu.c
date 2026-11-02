#include "kernels.h"
#include <math.h>

#if (defined(__AVX2__) && defined(__FMA__)) || defined(SILU_PORTABLE_TEST)
#include <immintrin.h>
#define SILU_VECTOR 1
#endif

/* Stable scalar reference, including signed zero and infinite inputs. */
static float silu_scalar_value(float x)
{
    if (isnan(x)) return x;
    if (isinf(x)) return x > 0.0f ? x : -0.0f;
    float e = expf(-fabsf(x));
    return x >= 0.0f ? x / (1.0f + e) : x * e / (1.0f + e);
}

#if defined(__GNUC__) || defined(__clang__)
__attribute__((noinline))
#endif
void silu_f32_scalar(const float *input, float *output, size_t count)
{
    for (size_t i = 0; i < count; ++i)
        output[i] = silu_scalar_value(input[i]);
}

#ifdef SILU_VECTOR
#if defined(__GNUC__) || defined(__clang__)
__attribute__((cold, noinline))
#endif
static void silu_exceptional_vector(const float *input, float *output)
{
    silu_f32_scalar(input, output, 8);
}

/* Valid for |x| <= 80: the constructed 2^n is a normal FP32 number.
 * exp(z) ~= 2^n P5(r), z=-x, r=z-n*ln(2), with split ln(2).
 */
static inline __m256 silu_vector(__m256 x)
{
    const __m256 sign = _mm256_set1_ps(-0.0f);
    __m256 z = _mm256_xor_ps(x, sign);
    __m256 nf = _mm256_round_ps(
        _mm256_mul_ps(z, _mm256_set1_ps(1.4426950408889634f)),
        _MM_FROUND_TO_NEAREST_INT | _MM_FROUND_NO_EXC);
    __m256 r = _mm256_fnmadd_ps(nf, _mm256_set1_ps(0.693359375f), z);
    r = _mm256_fnmadd_ps(nf, _mm256_set1_ps(-0.00021219444005469058f), r);

    __m256 p = _mm256_set1_ps(1.0f / 120.0f);
    p = _mm256_fmadd_ps(p, r, _mm256_set1_ps(1.0f / 24.0f));
    p = _mm256_fmadd_ps(p, r, _mm256_set1_ps(1.0f / 6.0f));
    p = _mm256_fmadd_ps(p, r, _mm256_set1_ps(0.5f));
    p = _mm256_fmadd_ps(p, r, _mm256_set1_ps(1.0f));
    p = _mm256_fmadd_ps(p, r, _mm256_set1_ps(1.0f));

    __m256i ni = _mm256_cvttps_epi32(nf);
    __m256i bits = _mm256_slli_epi32(
        _mm256_add_epi32(ni, _mm256_set1_epi32(127)), 23);
    __m256 scale = _mm256_castsi256_ps(bits);
    __m256 d = _mm256_fmadd_ps(scale, p, _mm256_set1_ps(1.0f));
    return _mm256_div_ps(x, d);
}
#endif

void silu_f32(const float *input, float *output, size_t count)
{
    size_t i = 0;
#ifdef SILU_VECTOR
    for (; count - i >= 8; i += 8) {
        __m256 x = _mm256_loadu_ps(input + i);
        __m256 ax = _mm256_andnot_ps(_mm256_set1_ps(-0.0f), x);
        /* Handle exceptional/extreme vectors before integer conversion. */
        __m256 outside = _mm256_cmp_ps(ax, _mm256_set1_ps(80.0f), _CMP_NLE_UQ);
        if (_mm256_movemask_ps(outside)) {
            silu_exceptional_vector(input + i, output + i);
        } else {
            _mm256_storeu_ps(output + i, silu_vector(x));
        }
    }
#endif
    silu_f32_scalar(input ? input + i : input, output ? output + i : output, count - i);
}
