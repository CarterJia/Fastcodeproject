/* Private experimental kernels. Keep vector40 as the production default. */
#ifndef FASTCODE_SILU_CACHED_H
#define FASTCODE_SILU_CACHED_H
/* Uses the private silu40_c constants defined earlier in silu.c. */
#include "silu_cached_schedule.h"

#ifdef SILU_PORTABLE_TEST
/* The same operation order, using the test-only intrinsic shim on ARM. */
#define SC_LOAD_INPUT(R, O) reg[R] = _mm256_loadu_ps(input + (O)/4);
#define SC_LOAD_CONST(R, C) reg[R] = _mm256_loadu_ps(silu40_c.c[C]);
#define SC_COPY(P, C) reg[P] = reg[C];
#define SC_NEG(R) reg[R] = _mm256_xor_ps(reg[R], reg[15]);
#define SC_CHECK(R, N) do { \
    reg[N] = _mm256_andnot_ps(reg[15], reg[R]); \
    if (_mm256_movemask_ps(_mm256_cmp_ps(reg[N], \
            _mm256_set1_ps(80.0f), _CMP_NLE_UQ))) { \
        silu_f32_vector8(input, output, width); return; \
    } \
} while (0);
#define SC_MUL_REG(R, N, C) reg[N] = _mm256_mul_ps(reg[R], reg[C]);
#define SC_MUL_MEM(R, N, C) reg[N] = _mm256_mul_ps(reg[R], _mm256_loadu_ps(silu40_c.c[C]));
#define SC_ROUND(N) reg[N] = _mm256_round_ps(reg[N], _MM_FROUND_TO_NEAREST_INT | _MM_FROUND_NO_EXC);
#define SC_REDUCE(R, N, C) reg[R] = _mm256_fnmadd_ps(reg[N], _mm256_loadu_ps(silu40_c.c[C]), reg[R]);
#define SC_FMA_REG(P, R, C) reg[P] = _mm256_fmadd_ps(reg[P], reg[R], reg[C]);
#define SC_FMA_MEM(P, R, C) reg[P] = _mm256_fmadd_ps(reg[P], reg[R], _mm256_loadu_ps(silu40_c.c[C]));
#define SC_SCALE(N) reg[N] = _mm256_castsi256_ps(_mm256_slli_epi32( \
    _mm256_add_epi32(_mm256_cvttps_epi32(reg[N]), _mm256_set1_epi32(127)), 23));
#define SC_DIV(P, R, O) SC_LOAD_INPUT(R, O) reg[P] = _mm256_div_ps(reg[R], reg[P]);
#define SC_STORE(P, O) _mm256_storeu_ps(output + (O)/4, reg[P]);
#define SC_BLOCK(NAME, WIDTH, SCHEDULE) \
static void NAME(const float *input, float *output) { \
    const size_t width = WIDTH; __m256 reg[16]; SCHEDULE \
}
#else
/* Both AT&T and Intel dialects; cached registers are explicit operands. */
#define SC_LOAD_INPUT(R, O) \
    "{vmovups " #O "(%[input]), %%ymm" #R "|vmovups ymm" #R ", YMMWORD PTR [%[input]+" #O "]}\n\t"
#define SC_LOAD_CONST(R, C) \
    "{vmovups (" #C "*32)(%[constants]), %%ymm" #R "|vmovups ymm" #R ", YMMWORD PTR [%[constants]+" #C "*32]}\n\t"
#define SC_COPY(P, C) \
    "{vmovaps %%ymm" #C ", %%ymm" #P "|vmovaps ymm" #P ", ymm" #C "}\n\t"
#define SC_NEG(R) \
    "{vxorps %%ymm15, %%ymm" #R ", %%ymm" #R "|vxorps ymm" #R ", ymm" #R ", ymm15}\n\t"
#define SC_CHECK(R, N) \
    "{vandnps %%ymm" #R ", %%ymm15, %%ymm" #N "|vandnps ymm" #N ", ymm15, ymm" #R "}\n\t" \
    "{vcmpps $22, 32(%[constants]), %%ymm" #N ", %%ymm" #N "|vcmpps ymm" #N ", ymm" #N ", YMMWORD PTR [%[constants]+32], 22}\n\t" \
    "{vtestps %%ymm" #N ", %%ymm" #N "|vtestps ymm" #N ", ymm" #N "}\n\t" \
    "jne 1f\n\t"
#define SC_MUL_REG(R, N, C) \
    "{vmulps %%ymm" #C ", %%ymm" #R ", %%ymm" #N "|vmulps ymm" #N ", ymm" #R ", ymm" #C "}\n\t"
#define SC_MUL_MEM(R, N, C) \
    "{vmulps (" #C "*32)(%[constants]), %%ymm" #R ", %%ymm" #N "|vmulps ymm" #N ", ymm" #R ", YMMWORD PTR [%[constants]+" #C "*32]}\n\t"
#define SC_ROUND(N) \
    "{vroundps $8, %%ymm" #N ", %%ymm" #N "|vroundps ymm" #N ", ymm" #N ", 8}\n\t"
#define SC_REDUCE(R, N, C) \
    "{vfnmadd231ps (" #C "*32)(%[constants]), %%ymm" #N ", %%ymm" #R "|vfnmadd231ps ymm" #R ", ymm" #N ", YMMWORD PTR [%[constants]+" #C "*32]}\n\t"
#define SC_FMA_REG(P, R, C) \
    "{vfmadd213ps %%ymm" #C ", %%ymm" #R ", %%ymm" #P "|vfmadd213ps ymm" #P ", ymm" #R ", ymm" #C "}\n\t"
#define SC_FMA_MEM(P, R, C) \
    "{vfmadd213ps (" #C "*32)(%[constants]), %%ymm" #R ", %%ymm" #P "|vfmadd213ps ymm" #P ", ymm" #R ", YMMWORD PTR [%[constants]+" #C "*32]}\n\t"
#define SC_SCALE(N) \
    "{vcvttps2dq %%ymm" #N ", %%ymm" #N "|vcvttps2dq ymm" #N ", ymm" #N "}\n\t" \
    "{vpaddd 320(%[constants]), %%ymm" #N ", %%ymm" #N "|vpaddd ymm" #N ", ymm" #N ", YMMWORD PTR [%[constants]+320]}\n\t" \
    "{vpslld $23, %%ymm" #N ", %%ymm" #N "|vpslld ymm" #N ", ymm" #N ", 23}\n\t"
#define SC_DIV(P, R, O) SC_LOAD_INPUT(R, O) \
    "{vdivps %%ymm" #P ", %%ymm" #R ", %%ymm" #P "|vdivps ymm" #P ", ymm" #R ", ymm" #P "}\n\t"
#define SC_STORE(P, O) \
    "{vmovups %%ymm" #P ", " #O "(%[output])|vmovups YMMWORD PTR [%[output]+" #O "], ymm" #P "}\n\t"
#define SC_BLOCK(NAME, WIDTH, SCHEDULE) \
__attribute__((noinline)) \
static void NAME(const float *input, float *output) { \
    int exceptional; \
    __asm__ volatile( \
        "{xorl %k[bad], %k[bad]|xor %k[bad], %k[bad]}\n\t" \
        SCHEDULE \
        "jmp 2f\n\t1: {movl $1, %k[bad]|mov %k[bad], 1}\n\t2:\n\t" \
        : [bad] "=&r" (exceptional) \
        : [input] "r" (input), [output] "r" (output), [constants] "r" (&silu40_c) \
        : "cc", "memory", "ymm0", "ymm1", "ymm2", "ymm3", "ymm4", "ymm5", \
          "ymm6", "ymm7", "ymm8", "ymm9", "ymm10", "ymm11", "ymm12", \
          "ymm13", "ymm14", "ymm15"); \
    if (exceptional) silu_f32_vector8(input, output, WIDTH); \
}
#endif

#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Woverlength-strings"
SC_BLOCK(silu_block32c3, 32, SILU_32C3_SCHEDULE)
SC_BLOCK(silu_block24c6, 24, SILU_24C6_SCHEDULE)
#pragma GCC diagnostic pop

#undef SC_BLOCK
#undef SC_LOAD_INPUT
#undef SC_LOAD_CONST
#undef SC_COPY
#undef SC_NEG
#undef SC_CHECK
#undef SC_MUL_REG
#undef SC_MUL_MEM
#undef SC_ROUND
#undef SC_REDUCE
#undef SC_FMA_REG
#undef SC_FMA_MEM
#undef SC_SCALE
#undef SC_DIV
#undef SC_STORE
#endif
