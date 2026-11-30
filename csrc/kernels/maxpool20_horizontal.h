#ifndef FASTCODE_MAXPOOL20_HORIZONTAL_H
#define FASTCODE_MAXPOOL20_HORIZONTAL_H
#include <immintrin.h>

// Five independent accumulators; consecutive updates to one are five MAXs apart.
// Keep GCC from shortening that separation while folding memory operands.
static inline __attribute__((always_inline, target("avx2")))
void maxpool20_horizontal40(const float *s,float *d) {
    __m256 c0=_mm256_loadu_ps(s),c2=_mm256_loadu_ps(s+16),c4=_mm256_loadu_ps(s+32);
    __m256i l2=_mm256_setr_epi32(0,0,0,1,2,3,4,5),l1=_mm256_setr_epi32(0,0,1,2,3,4,5,6);
    __m256i r1=_mm256_setr_epi32(1,2,3,4,5,6,7,7),r2=_mm256_setr_epi32(2,3,4,5,6,7,7,7);
    __m256 a0,a1,a2,a3,a4,t0,t1;
    __asm__ volatile(
        "{vpermps %[c0], %[l2], %[a0]|vpermps %[a0], %[l2], %[c0]}\n\t"
        "{vmovups 24(%[s]), %[a1]|vmovups %[a1], 24[%[s]]}\n\t"
        "{vmovups 56(%[s]), %[a2]|vmovups %[a2], 56[%[s]]}\n\t"
        "{vblendps $48, %[c2], %[a2], %[a2]|vblendps %[a2], %[a2], %[c2], 48}\n\t"
        "{vmovups 88(%[s]), %[a3]|vmovups %[a3], 88[%[s]]}\n\t"
        "{vmovups 120(%[s]), %[a4]|vmovups %[a4], 120[%[s]]}\n\t"
        "{vpermps %[c0], %[l1], %[t0]|vpermps %[t0], %[l1], %[c0]}\n\t"
        "{vmovups 60(%[s]), %[t1]|vmovups %[t1], 60[%[s]]}\n\t"
        "{vblendps $16, %[c2], %[t1], %[t1]|vblendps %[t1], %[t1], %[c2], 16}\n\t"
        "{vmaxps %[t0], %[a0], %[a0]|vmaxps %[a0], %[a0], %[t0]}\n\t"
        "{vmaxps 28(%[s]), %[a1], %[a1]|vmaxps %[a1], %[a1], 28[%[s]]}\n\t"
        "{vmaxps %[t1], %[a2], %[a2]|vmaxps %[a2], %[a2], %[t1]}\n\t"
        "{vmaxps 92(%[s]), %[a3], %[a3]|vmaxps %[a3], %[a3], 92[%[s]]}\n\t"
        "{vmaxps 124(%[s]), %[a4], %[a4]|vmaxps %[a4], %[a4], 124[%[s]]}\n\t"
        "{vmaxps %[c0], %[a0], %[a0]|vmaxps %[a0], %[a0], %[c0]}\n\t"
        "{vmaxps 32(%[s]), %[a1], %[a1]|vmaxps %[a1], %[a1], 32[%[s]]}\n\t"
        "{vmaxps %[c2], %[a2], %[a2]|vmaxps %[a2], %[a2], %[c2]}\n\t"
        "{vmaxps 96(%[s]), %[a3], %[a3]|vmaxps %[a3], %[a3], 96[%[s]]}\n\t"
        "{vmaxps %[c4], %[a4], %[a4]|vmaxps %[a4], %[a4], %[c4]}\n\t"
        "{vpermps %[c4], %[r1], %[t0]|vpermps %[t0], %[r1], %[c4]}\n\t"
        "{vmovups 68(%[s]), %[t1]|vmovups %[t1], 68[%[s]]}\n\t"
        "{vblendps $8, %[c2], %[t1], %[t1]|vblendps %[t1], %[t1], %[c2], 8}\n\t"
        "{vmaxps 4(%[s]), %[a0], %[a0]|vmaxps %[a0], %[a0], 4[%[s]]}\n\t"
        "{vmaxps 36(%[s]), %[a1], %[a1]|vmaxps %[a1], %[a1], 36[%[s]]}\n\t"
        "{vmaxps %[t1], %[a2], %[a2]|vmaxps %[a2], %[a2], %[t1]}\n\t"
        "{vmaxps 100(%[s]), %[a3], %[a3]|vmaxps %[a3], %[a3], 100[%[s]]}\n\t"
        "{vmaxps %[t0], %[a4], %[a4]|vmaxps %[a4], %[a4], %[t0]}\n\t"
        "{vpermps %[c4], %[r2], %[t0]|vpermps %[t0], %[r2], %[c4]}\n\t"
        "{vmovups 72(%[s]), %[t1]|vmovups %[t1], 72[%[s]]}\n\t"
        "{vblendps $12, %[c2], %[t1], %[t1]|vblendps %[t1], %[t1], %[c2], 12}\n\t"
        "{vmaxps 8(%[s]), %[a0], %[a0]|vmaxps %[a0], %[a0], 8[%[s]]}\n\t"
        "{vmaxps 40(%[s]), %[a1], %[a1]|vmaxps %[a1], %[a1], 40[%[s]]}\n\t"
        "{vmaxps %[t1], %[a2], %[a2]|vmaxps %[a2], %[a2], %[t1]}\n\t"
        "{vmaxps 104(%[s]), %[a3], %[a3]|vmaxps %[a3], %[a3], 104[%[s]]}\n\t"
        "{vmaxps %[t0], %[a4], %[a4]|vmaxps %[a4], %[a4], %[t0]}\n\t"
        "{vmovups %[a0], 0(%[d])|vmovups 0[%[d]], %[a0]}\n\t" "{vmovups %[a1], 32(%[d])|vmovups 32[%[d]], %[a1]}\n\t"
        "{vmovups %[a2], 64(%[d])|vmovups 64[%[d]], %[a2]}\n\t" "{vmovups %[a3], 96(%[d])|vmovups 96[%[d]], %[a3]}\n\t"
        "{vmovups %[a4], 128(%[d])|vmovups 128[%[d]], %[a4]}\n\t"
        : [a0] "=&x"(a0),[a1] "=&x"(a1),[a2] "=&x"(a2),[a3] "=&x"(a3),
          [a4] "=&x"(a4),[t0] "=&x"(t0),[t1] "=&x"(t1)
        : [s] "r"(s),[d] "r"(d),[c0] "x"(c0),[c2] "x"(c2),[c4] "x"(c4),
          [l2] "x"(l2),[l1] "x"(l1),[r1] "x"(r1),[r2] "x"(r2)
        : "memory");
}
#endif
