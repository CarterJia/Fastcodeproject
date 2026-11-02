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

#if defined(__GNUC__) || defined(__clang__)
__attribute__((noinline))
#endif
void silu_f32_vector8(const float *input, float *output, size_t count)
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

#ifdef SILU_VECTOR
static inline void silu_reduce(__m256 x, __m256 *r, __m256 *scale)
{
    __m256 z = _mm256_xor_ps(x, _mm256_set1_ps(-0.0f));
    __m256 n = _mm256_round_ps(
        _mm256_mul_ps(z, _mm256_set1_ps(1.4426950408889634f)),
        _MM_FROUND_TO_NEAREST_INT | _MM_FROUND_NO_EXC);
    *r = _mm256_fnmadd_ps(n, _mm256_set1_ps(0.693359375f), z);
    *r = _mm256_fnmadd_ps(n, _mm256_set1_ps(-0.00021219444005469058f), *r);
    __m256i bits = _mm256_slli_epi32(
        _mm256_add_epi32(_mm256_cvttps_epi32(n), _mm256_set1_epi32(127)), 23);
    *scale = _mm256_castsi256_ps(bits);
}

#if defined(__GNUC__) || defined(__clang__)
__attribute__((noinline))
#endif
static void silu_block40_staged(const float *input, float *output)
{
    /* Validate before exponent conversion; exceptional vectors use vector8. */
    for (size_t j = 0; j < 40; j += 8) {
        __m256 x = _mm256_loadu_ps(input + j);
        __m256 ax = _mm256_andnot_ps(_mm256_set1_ps(-0.0f), x);
        if (_mm256_movemask_ps(_mm256_cmp_ps(ax, _mm256_set1_ps(80.0f), _CMP_NLE_UQ))) {
            silu_f32_vector8(input, output, 40);
            return;
        }
    }
    __m256 r0, r1, r2, r3, r4, s0, s1, s2, s3, s4;
    silu_reduce(_mm256_loadu_ps(input + 0), &r0, &s0);
    silu_reduce(_mm256_loadu_ps(input + 8), &r1, &s1);
    silu_reduce(_mm256_loadu_ps(input + 16), &r2, &s2);
    silu_reduce(_mm256_loadu_ps(input + 24), &r3, &s3);
    silu_reduce(_mm256_loadu_ps(input + 32), &r4, &s4);
    __m256 c = _mm256_set1_ps(1.0f / 120.0f);
    __m256 p0 = c, p1 = c, p2 = c, p3 = c, p4 = c;
    c = _mm256_set1_ps(1.0f / 24.0f);
    p0 = _mm256_fmadd_ps(p0, r0, c);
    p1 = _mm256_fmadd_ps(p1, r1, c);
    p2 = _mm256_fmadd_ps(p2, r2, c);
    p3 = _mm256_fmadd_ps(p3, r3, c);
    p4 = _mm256_fmadd_ps(p4, r4, c);
    c = _mm256_set1_ps(1.0f / 6.0f);
    p0 = _mm256_fmadd_ps(p0, r0, c);
    p1 = _mm256_fmadd_ps(p1, r1, c);
    p2 = _mm256_fmadd_ps(p2, r2, c);
    p3 = _mm256_fmadd_ps(p3, r3, c);
    p4 = _mm256_fmadd_ps(p4, r4, c);
    c = _mm256_set1_ps(0.5f);
    p0 = _mm256_fmadd_ps(p0, r0, c);
    p1 = _mm256_fmadd_ps(p1, r1, c);
    p2 = _mm256_fmadd_ps(p2, r2, c);
    p3 = _mm256_fmadd_ps(p3, r3, c);
    p4 = _mm256_fmadd_ps(p4, r4, c);
    c = _mm256_set1_ps(1.0f);
    p0 = _mm256_fmadd_ps(p0, r0, c);
    p1 = _mm256_fmadd_ps(p1, r1, c);
    p2 = _mm256_fmadd_ps(p2, r2, c);
    p3 = _mm256_fmadd_ps(p3, r3, c);
    p4 = _mm256_fmadd_ps(p4, r4, c);
    c = _mm256_set1_ps(1.0f);
    p0 = _mm256_fmadd_ps(p0, r0, c);
    p1 = _mm256_fmadd_ps(p1, r1, c);
    p2 = _mm256_fmadd_ps(p2, r2, c);
    p3 = _mm256_fmadd_ps(p3, r3, c);
    p4 = _mm256_fmadd_ps(p4, r4, c);
    p0 = _mm256_fmadd_ps(s0, p0, c);
    p1 = _mm256_fmadd_ps(s1, p1, c);
    p2 = _mm256_fmadd_ps(s2, p2, c);
    p3 = _mm256_fmadd_ps(s3, p3, c);
    p4 = _mm256_fmadd_ps(s4, p4, c);

#if !defined(SILU_PORTABLE_TEST) && (defined(__GNUC__) || defined(__clang__))
    /* Force input reloads so original x values need not remain live. */
    __asm__ volatile("" ::: "memory");
#endif
    p0 = _mm256_div_ps(_mm256_loadu_ps(input + 0), p0);
    p1 = _mm256_div_ps(_mm256_loadu_ps(input + 8), p1);
    p2 = _mm256_div_ps(_mm256_loadu_ps(input + 16), p2);
    p3 = _mm256_div_ps(_mm256_loadu_ps(input + 24), p3);
    p4 = _mm256_div_ps(_mm256_loadu_ps(input + 32), p4);
    _mm256_storeu_ps(output + 0, p0);
    _mm256_storeu_ps(output + 8, p1);
    _mm256_storeu_ps(output + 16, p2);
    _mm256_storeu_ps(output + 24, p3);
    _mm256_storeu_ps(output + 32, p4);
}
#endif

void silu_f32_staged40(const float *input, float *output, size_t count)
{
    size_t i = 0;
#ifdef SILU_VECTOR
    for (; count - i >= 40; i += 40)
        silu_block40_staged(input + i, output + i);
#endif
    silu_f32_vector8(input ? input + i : input, output ? output + i : output, count - i);
}

#ifdef SILU_VECTOR
#ifdef SILU_PORTABLE_TEST
#include "silu40_schedule.h"

/* Test-only semantic reference for the exact shared operation schedule.
 * The real x86 path below uses fixed-register extended assembly.
 */
static void silu_block40(const float *input, float *output)
{
    __m256 reg[16];
#define SILU40_PREPARE(R, N, P, O) do { \
    __m256 x = _mm256_loadu_ps(input + (O) / 4); \
    __m256 ax = _mm256_andnot_ps(_mm256_set1_ps(-0.0f), x); \
    if (_mm256_movemask_ps(_mm256_cmp_ps(ax, _mm256_set1_ps(80.0f), _CMP_NLE_UQ))) { \
        silu_f32_vector8(input, output, 40); return; \
    } \
    __m256 z = _mm256_xor_ps(x, _mm256_set1_ps(silu40_c.c[0][0])); \
    reg[N] = _mm256_round_ps(_mm256_mul_ps(z, _mm256_set1_ps(silu40_c.c[2][0])), \
                            _MM_FROUND_TO_NEAREST_INT | _MM_FROUND_NO_EXC); \
    reg[R] = _mm256_fnmadd_ps(reg[N], _mm256_set1_ps(silu40_c.c[3][0]), z); \
    reg[R] = _mm256_fnmadd_ps(reg[N], _mm256_set1_ps(silu40_c.c[4][0]), reg[R]); \
    reg[P] = _mm256_fmadd_ps(_mm256_set1_ps(silu40_c.c[5][0]), reg[R], \
                             _mm256_set1_ps(silu40_c.c[6][0])); \
} while (0);
#define SILU40_HORNER(R, P, C) \
    reg[P] = _mm256_fmadd_ps(reg[P], reg[R], _mm256_set1_ps(silu40_c.c[(C)/4][0]));
#define SILU40_FINISH(R, N, P, O) do { \
    __m256i bits = _mm256_slli_epi32(_mm256_add_epi32( \
        _mm256_cvttps_epi32(reg[N]), _mm256_set1_epi32(silu40_c.bias[0])), 23); \
    reg[P] = _mm256_fmadd_ps(_mm256_castsi256_ps(bits), reg[P], _mm256_set1_ps(1.0f)); \
    reg[P] = _mm256_div_ps(_mm256_loadu_ps(input + (O) / 4), reg[P]); \
    _mm256_storeu_ps(output + (O) / 4, reg[P]); \
} while (0);
    SILU40_SCHEDULE
#undef SILU40_PREPARE
#undef SILU40_HORNER
#undef SILU40_FINISH
}

#else
#include "silu40_avx2.h"
#endif

#endif


void silu_f32(const float *input, float *output, size_t count)
{
    size_t i = 0;
#ifdef SILU_VECTOR
    for (; count - i >= 40; i += 40)
        silu_block40(input + i, output + i);
#endif
    silu_f32_vector8(input ? input + i : input, output ? output + i : output, count - i);
}

/* Experimental entry points; the default silu_f32 remains vector40. */
#ifdef SILU_VECTOR
#include "silu_cached.h"
#endif

void silu_f32_vector32c3(const float *input, float *output, size_t count)
{
    size_t i = 0;
#ifdef SILU_VECTOR
    for (; count - i >= 32; i += 32)
        silu_block32c3(input + i, output + i);
#endif
    silu_f32_vector8(input ? input + i : input, output ? output + i : output, count - i);
}

void silu_f32_vector24c6(const float *input, float *output, size_t count)
{
    size_t i = 0;
#ifdef SILU_VECTOR
    for (; count - i >= 24; i += 24)
        silu_block24c6(input + i, output + i);
#endif
    silu_f32_vector8(input ? input + i : input, output ? output + i : output, count - i);
}
