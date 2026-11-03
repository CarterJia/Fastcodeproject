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
/* Five-vector microkernel: constants, exact schedule, and both backends.
 * Native test.c and bench.c compile this file directly; SILU_PORTABLE_TEST
 * selects only the ARM semantic reference below.
 */
/* Shared constants and operation order for native and portable SiLU40. */
struct silu40_constants { float c[10][8]; int bias[8]; };
_Static_assert(sizeof(float) == 4 && sizeof(int) == 4 &&
               offsetof(struct silu40_constants, bias) == 320,
               "SiLU assembly requires FP32 and 32-bit integers");
#define SILU40_REPEAT8(x) {x,x,x,x,x,x,x,x}
_Alignas(32) static const struct silu40_constants silu40_c = {
    {
        SILU40_REPEAT8(-0.0f),
        SILU40_REPEAT8(80.0f),
        SILU40_REPEAT8(1.4426950408889634f),
        SILU40_REPEAT8(0.693359375f),
        SILU40_REPEAT8(-0.00021219444005469058f),
        SILU40_REPEAT8(1.0f / 120.0f),
        SILU40_REPEAT8(1.0f / 24.0f),
        SILU40_REPEAT8(1.0f / 6.0f),
        SILU40_REPEAT8(0.5f),
        SILU40_REPEAT8(1.0f),
    }, SILU40_REPEAT8(127)
};
#undef SILU40_REPEAT8

/* PREPARE includes range checking, reduction and the first Horner update.
 * Each later HORNER advances that stream once. FINISH builds its scale,
 * denominator, quotient and store. All PREPAREs precede the first FINISH.
 */
#define SILU40_STARTUP \
    SILU40_PREPARE(0, 5, 10, 0) \
    SILU40_PREPARE(1, 6, 11, 32) \
    SILU40_HORNER(0, 10, 28) \
    SILU40_PREPARE(2, 7, 12, 64) \
    SILU40_HORNER(0, 10, 32) \
    SILU40_HORNER(1, 11, 28) \
    SILU40_PREPARE(3, 8, 13, 96) \
    SILU40_HORNER(0, 10, 36) \
    SILU40_HORNER(1, 11, 32) \
    SILU40_HORNER(2, 12, 28) \
    SILU40_PREPARE(4, 9, 14, 128)

#define SILU40_SCHEDULE \
    SILU40_STARTUP \
    SILU40_HORNER(0, 10, 36) \
    SILU40_FINISH(0, 5, 10, 0) \
    SILU40_HORNER(1, 11, 36) \
    SILU40_HORNER(2, 12, 32) \
    SILU40_HORNER(3, 13, 28) \
    SILU40_HORNER(1, 11, 36) \
    SILU40_FINISH(1, 6, 11, 32) \
    SILU40_HORNER(2, 12, 36) \
    SILU40_HORNER(3, 13, 32) \
    SILU40_HORNER(4, 14, 28) \
    SILU40_HORNER(2, 12, 36) \
    SILU40_FINISH(2, 7, 12, 64) \
    SILU40_HORNER(3, 13, 36) \
    SILU40_HORNER(4, 14, 32) \
    SILU40_HORNER(3, 13, 36) \
    SILU40_FINISH(3, 8, 13, 96) \
    SILU40_HORNER(4, 14, 36) \
    SILU40_HORNER(4, 14, 36) \
    SILU40_FINISH(4, 9, 14, 128)

/* A+B: advance vector 4 earlier; preserve each vector's arithmetic. */
#define SILU40_RESCHEDULED \
    SILU40_STARTUP \
    SILU40_HORNER(0, 10, 36) \
    SILU40_FINISH(0, 5, 10, 0) \
    SILU40_HORNER(1, 11, 36) \
    SILU40_HORNER(2, 12, 32) \
    SILU40_HORNER(3, 13, 28) \
    SILU40_HORNER(4, 14, 28) \
    SILU40_HORNER(1, 11, 36) \
    SILU40_FINISH(1, 6, 11, 32) \
    SILU40_HORNER(2, 12, 36) \
    SILU40_HORNER(3, 13, 32) \
    SILU40_HORNER(4, 14, 32) \
    SILU40_HORNER(2, 12, 36) \
    SILU40_HORNER(3, 13, 36) \
    SILU40_HORNER(4, 14, 36) \
    SILU40_FINISH(2, 7, 12, 64) \
    SILU40_HORNER(3, 13, 36) \
    SILU40_FINISH(3, 8, 13, 96) \
    SILU40_HORNER(4, 14, 36) \
    SILU40_FINISH(4, 9, 14, 128)

#ifdef SILU_PORTABLE_TEST

/* Test-only semantic reference for the exact shared operation schedule.
 * The real x86 path below uses fixed-register extended assembly.
 */
#define SILU40_LOAD_MASK reg[15] = _mm256_set1_ps(silu40_c.c[0][0]);
#define SILU40_PREPARE_MASK SILU40_LOAD_MASK
#define SILU40_PREPARE(R, N, P, O) do { \
    __m256 x = _mm256_loadu_ps(input + (O) / 4); \
    SILU40_PREPARE_MASK \
    __m256 ax = _mm256_andnot_ps(reg[15], x); \
    if (_mm256_movemask_ps(_mm256_cmp_ps(ax, _mm256_set1_ps(80.0f), _CMP_NLE_UQ))) { \
        silu_f32_vector8(input, output, 40); return; \
    } \
    __m256 z = _mm256_xor_ps(x, reg[15]); \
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
#define SILU40_DEFINE_BLOCK(NAME, INIT, SCHEDULE) \
static void NAME(const float *input, float *output) { \
    __m256 reg[16]; INIT SCHEDULE \
}
SILU40_DEFINE_BLOCK(silu_block40, , SILU40_SCHEDULE)
#undef SILU40_PREPARE_MASK
#define SILU40_PREPARE_MASK
SILU40_DEFINE_BLOCK(silu_block40_mask, SILU40_LOAD_MASK, SILU40_SCHEDULE)
SILU40_DEFINE_BLOCK(silu_block40_sched, SILU40_LOAD_MASK, SILU40_RESCHEDULED)
#undef SILU40_DEFINE_BLOCK
#undef SILU40_LOAD_MASK
#undef SILU40_PREPARE_MASK
#undef SILU40_PREPARE
#undef SILU40_HORNER
#undef SILU40_FINISH

#else
/* Five-vector SiLU schedule. Private to silu.c; GCC/Clang AVX2+FMA only.
 * Each stream owns r=ymm[j], n=ymm[5+j], p=ymm[10+j]. ymm15 is scratch.
 * Macros organize the instruction sequence; inline assembly controls it.
 */


#define SILU40_LOAD_MASK \
    "{vmovups 0(%[constants]), %%ymm15|vmovups ymm15, YMMWORD PTR [%[constants]+0]}\n\t"
#define SILU40_PREPARE_MASK SILU40_LOAD_MASK
#define SILU40_PREPARE(R, N, P, O) \
    "{vmovups " #O "(%[input]), %%ymm" #R "|vmovups ymm" #R ", YMMWORD PTR [%[input]+" #O "]}\n\t" \
    SILU40_PREPARE_MASK \
    "{vxorps %%ymm15, %%ymm" #R ", %%ymm" #R "|vxorps ymm" #R ", ymm" #R ", ymm15}\n\t" \
    "{vandnps %%ymm" #R ", %%ymm15, %%ymm" #N "|vandnps ymm" #N ", ymm15, ymm" #R "}\n\t" \
    "{vcmpps $22, 32(%[constants]), %%ymm" #N ", %%ymm" #N "|vcmpps ymm" #N ", ymm" #N ", YMMWORD PTR [%[constants]+32], 22}\n\t" \
    "{vtestps %%ymm" #N ", %%ymm" #N "|vtestps ymm" #N ", ymm" #N "}\n\t" \
    "{jne 1f|jne 1f}\n\t" \
    "{vmulps 64(%[constants]), %%ymm" #R ", %%ymm" #N "|vmulps ymm" #N ", ymm" #R ", YMMWORD PTR [%[constants]+64]}\n\t" \
    "{vroundps $8, %%ymm" #N ", %%ymm" #N "|vroundps ymm" #N ", ymm" #N ", 8}\n\t" \
    "{vfnmadd231ps 96(%[constants]), %%ymm" #N ", %%ymm" #R "|vfnmadd231ps ymm" #R ", ymm" #N ", YMMWORD PTR [%[constants]+96]}\n\t" \
    "{vfnmadd231ps 128(%[constants]), %%ymm" #N ", %%ymm" #R "|vfnmadd231ps ymm" #R ", ymm" #N ", YMMWORD PTR [%[constants]+128]}\n\t" \
    "{vmovups 160(%[constants]), %%ymm" #P "|vmovups ymm" #P ", YMMWORD PTR [%[constants]+160]}\n\t" \
    "{vfmadd213ps 192(%[constants]), %%ymm" #R ", %%ymm" #P "|vfmadd213ps ymm" #P ", ymm" #R ", YMMWORD PTR [%[constants]+192]}\n\t"

#define SILU40_HORNER(R, P, C) \
    "{vfmadd213ps (" #C "*8)(%[constants]), %%ymm" #R ", %%ymm" #P "|vfmadd213ps ymm" #P ", ymm" #R ", YMMWORD PTR [%[constants]+" #C "*8]}\n\t"

#define SILU40_FINISH(R, N, P, O) \
    "{vcvttps2dq %%ymm" #N ", %%ymm" #N "|vcvttps2dq ymm" #N ", ymm" #N "}\n\t" \
    "{vpaddd 320(%[constants]), %%ymm" #N ", %%ymm" #N "|vpaddd ymm" #N ", ymm" #N ", YMMWORD PTR [%[constants]+320]}\n\t" \
    "{vpslld $23, %%ymm" #N ", %%ymm" #N "|vpslld ymm" #N ", ymm" #N ", 23}\n\t" \
    "{vfmadd213ps 288(%[constants]), %%ymm" #N ", %%ymm" #P "|vfmadd213ps ymm" #P ", ymm" #N ", YMMWORD PTR [%[constants]+288]}\n\t" \
    "{vmovups " #O "(%[input]), %%ymm" #R "|vmovups ymm" #R ", YMMWORD PTR [%[input]+" #O "]}\n\t" \
    "{vdivps %%ymm" #P ", %%ymm" #R ", %%ymm" #P "|vdivps ymm" #P ", ymm" #R ", ymm" #P "}\n\t" \
    "{vmovups %%ymm" #P ", " #O "(%[output])|vmovups YMMWORD PTR [%[output]+" #O "], ymm" #P "}\n\t"

/* Keep the whole register schedule in one extended-asm statement. */
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Woverlength-strings"
#define SILU40_DEFINE_BLOCK(NAME, INIT, SCHEDULE) \
__attribute__((noinline)) \
static void NAME(const float *input, float *output) \
{ \
    int exceptional; \
    __asm__ volatile( \
        "{xorl %k[bad], %k[bad]|xor %k[bad], %k[bad]}\n\t" \
        INIT \
        SCHEDULE \
        "jmp 2f\n\t" \
        "1: {movl $1, %k[bad]|mov %k[bad], 1}\n\t" \
        "2:\n\t" \
        : [bad] "=&r" (exceptional) \
        : [input] "r" (input), [output] "r" (output), \
          [constants] "r" (&silu40_c) \
        : "cc", "memory", "ymm0", "ymm1", "ymm2", "ymm3", \
          "ymm4", "ymm5", "ymm6", "ymm7", "ymm8", "ymm9", \
          "ymm10", "ymm11", "ymm12", "ymm13", "ymm14", "ymm15"); \
    /* All five range checks precede the first output store. */ \
    if (exceptional) silu_f32_vector8(input, output, 40); \
}
SILU40_DEFINE_BLOCK(silu_block40, "", SILU40_SCHEDULE)
#undef SILU40_PREPARE_MASK
#define SILU40_PREPARE_MASK ""
SILU40_DEFINE_BLOCK(silu_block40_mask, SILU40_LOAD_MASK, SILU40_SCHEDULE)
SILU40_DEFINE_BLOCK(silu_block40_sched, SILU40_LOAD_MASK, SILU40_RESCHEDULED)
#undef SILU40_DEFINE_BLOCK
#undef SILU40_LOAD_MASK
#undef SILU40_PREPARE_MASK

#pragma GCC diagnostic pop

#undef SILU40_PREPARE
#undef SILU40_HORNER
#undef SILU40_FINISH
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

/* Five-vector experiment: one sign-mask load per block. */
void silu_f32_mask40(const float *input, float *output, size_t count)
{
    size_t i = 0;
#ifdef SILU_VECTOR
    for (; count - i >= 40; i += 40)
        silu_block40_mask(input + i, output + i);
#endif
    silu_f32_vector8(input ? input + i : input, output ? output + i : output, count - i);
}

/* Five-vector experiment: one mask load and revised Horner interleaving. */
void silu_f32_sched40(const float *input, float *output, size_t count)
{
    size_t i = 0;
#ifdef SILU_VECTOR
    for (; count - i >= 40; i += 40)
        silu_block40_sched(input + i, output + i);
#endif
    silu_f32_vector8(input ? input + i : input, output ? output + i : output, count - i);
}
