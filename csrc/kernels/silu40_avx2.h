/* Five-vector SiLU schedule. Private to silu.c; GCC/Clang AVX2+FMA only.
 * Each stream owns r=ymm[j], n=ymm[5+j], p=ymm[10+j]. ymm15 is scratch.
 * Macros organize the instruction sequence; inline assembly controls it.
 */
#ifndef FASTCODE_SILU40_AVX2_H
#define FASTCODE_SILU40_AVX2_H

#include "silu40_schedule.h"

#define SILU40_PREPARE(R, N, P, O) \
    "{vmovups " #O "(%[input]), %%ymm" #R "|vmovups ymm" #R ", YMMWORD PTR [%[input]+" #O "]}\n\t" \
    "{vmovups 0(%[constants]), %%ymm15|vmovups ymm15, YMMWORD PTR [%[constants]+0]}\n\t" \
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
__attribute__((noinline))
static void silu_block40(const float *input, float *output)
{
    int exceptional;
    __asm__ volatile(
        "{xorl %k[bad], %k[bad]|xor %k[bad], %k[bad]}\n\t"
        SILU40_SCHEDULE
        "jmp 2f\n\t"
        "1: {movl $1, %k[bad]|mov %k[bad], 1}\n\t"
        "2:\n\t"
        : [bad] "=&r" (exceptional)
        : [input] "r" (input), [output] "r" (output),
          [constants] "r" (&silu40_c)
        : "cc", "memory", "ymm0", "ymm1", "ymm2", "ymm3",
          "ymm4", "ymm5", "ymm6", "ymm7", "ymm8", "ymm9",
          "ymm10", "ymm11", "ymm12", "ymm13", "ymm14", "ymm15");
    /* All five range checks precede the first output store. */
    if (exceptional) silu_f32_vector8(input, output, 40);
}

#pragma GCC diagnostic pop

#undef SILU40_PREPARE
#undef SILU40_HORNER
#undef SILU40_FINISH
#endif
