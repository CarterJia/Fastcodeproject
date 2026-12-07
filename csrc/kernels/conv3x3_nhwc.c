#include "conv3x3_nhwc.h"
#include "kernels.h"

#include <immintrin.h>

/* Packed AVX2 5x16 panel from main (8feef2d), for stride-one and stride-two rows. */
static void packed_panel(const float *xpanel, float *ypanel, const float *w,
                         int wi, int ci, int co, int stride, int positions)
{
    const size_t d = (size_t)ci * stride * sizeof(float);
    const size_t d3 = 3 * d;
    #pragma GCC unroll 1
    for (int ico = 0; ico < co; ico+=16) { // ci
        for (int ip = 0; ip < positions; ip+=5) { // output pixels
            const float *xbase = xpanel + (size_t)ip * stride * ci;
            float *ybase = ypanel + (size_t)ip * co;
            // init 5 * 2 vectors of y to 0. each group of 2 is 16 output channels for one pixel
            __m256 y00 = _mm256_setzero_ps();
            __m256 y01 = _mm256_setzero_ps();

            __m256 y10 = _mm256_setzero_ps();
            __m256 y11 = _mm256_setzero_ps();

            __m256 y20 = _mm256_setzero_ps();
            __m256 y21 = _mm256_setzero_ps();

            __m256 y30 = _mm256_setzero_ps();
            __m256 y31 = _mm256_setzero_ps();

            __m256 y40 = _mm256_setzero_ps();
            __m256 y41 = _mm256_setzero_ps();

            #pragma GCC unroll 1
            for (int ikh = 0; ikh < 3; ikh++) { // kernel height
                #pragma GCC unroll 1
                for (int ikw = 0; ikw < 3; ikw++) { // kernel width
                    const float *xp = xbase + ((size_t)ikh * wi + ikw) * ci;
                    const float *wp = w + (size_t)(ico / 16) * 9 * ci * 16
                                        + (size_t)(ikh * 3 + ikw) * ci * 16;
                    int ici = 0;
                    // Eight input channels per iteration; offsets inside the ASM are bytes.
                    #pragma GCC unroll 1
                    for (; ici + 8 <= ci; ici += 8) { // ci
                        __asm__ __volatile__ (
                            // 2 vectors of w
                            "vmovups {0(%[w]), %%ymm10|ymm10, YMMWORD PTR [%[w]+0]}\n\t"
                            "vmovups {32(%[w]), %%ymm11|ymm11, YMMWORD PTR [%[w]+32]}\n\t"
                            // 5 pixels of x
                            // x(0, 0)
                            "vbroadcastss {0(%[x]), %%ymm12|ymm12, DWORD PTR [%[x]+0]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y00]|%[y00], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y01]|%[y01], ymm11, ymm12}\n\t"
                            // x(0, 1)
                            "vbroadcastss {0(%[x],%[d]), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]+0]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y10]|%[y10], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y11]|%[y11], ymm11, ymm12}\n\t"
                            // x(0, 2)
                            "vbroadcastss {0(%[x],%[d],2), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]*2+0]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y20]|%[y20], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y21]|%[y21], ymm11, ymm12}\n\t"
                            // x(0, 3)
                            "vbroadcastss {0(%[x],%[d3]), %%ymm12|ymm12, DWORD PTR [%[x]+%[d3]+0]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y30]|%[y30], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y31]|%[y31], ymm11, ymm12}\n\t"
                            // x(0, 4)
                            "vbroadcastss {0(%[x],%[d],4), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]*4+0]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y40]|%[y40], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y41]|%[y41], ymm11, ymm12}\n\t"
                            // 2 vectors of w
                            "vmovups {64(%[w]), %%ymm10|ymm10, YMMWORD PTR [%[w]+64]}\n\t"
                            "vmovups {96(%[w]), %%ymm11|ymm11, YMMWORD PTR [%[w]+96]}\n\t"
                            // 5 pixels of x
                            // x(0, 0)
                            "vbroadcastss {4(%[x]), %%ymm12|ymm12, DWORD PTR [%[x]+4]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y00]|%[y00], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y01]|%[y01], ymm11, ymm12}\n\t"
                            // x(0, 1)
                            "vbroadcastss {4(%[x],%[d]), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]+4]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y10]|%[y10], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y11]|%[y11], ymm11, ymm12}\n\t"
                            // x(0, 2)
                            "vbroadcastss {4(%[x],%[d],2), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]*2+4]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y20]|%[y20], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y21]|%[y21], ymm11, ymm12}\n\t"
                            // x(0, 3)
                            "vbroadcastss {4(%[x],%[d3]), %%ymm12|ymm12, DWORD PTR [%[x]+%[d3]+4]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y30]|%[y30], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y31]|%[y31], ymm11, ymm12}\n\t"
                            // x(0, 4)
                            "vbroadcastss {4(%[x],%[d],4), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]*4+4]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y40]|%[y40], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y41]|%[y41], ymm11, ymm12}\n\t"
                            // 2 vectors of w
                            "vmovups {128(%[w]), %%ymm10|ymm10, YMMWORD PTR [%[w]+128]}\n\t"
                            "vmovups {160(%[w]), %%ymm11|ymm11, YMMWORD PTR [%[w]+160]}\n\t"
                            // 5 pixels of x
                            // x(0, 0)
                            "vbroadcastss {8(%[x]), %%ymm12|ymm12, DWORD PTR [%[x]+8]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y00]|%[y00], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y01]|%[y01], ymm11, ymm12}\n\t"
                            // x(0, 1)
                            "vbroadcastss {8(%[x],%[d]), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]+8]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y10]|%[y10], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y11]|%[y11], ymm11, ymm12}\n\t"
                            // x(0, 2)
                            "vbroadcastss {8(%[x],%[d],2), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]*2+8]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y20]|%[y20], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y21]|%[y21], ymm11, ymm12}\n\t"
                            // x(0, 3)
                            "vbroadcastss {8(%[x],%[d3]), %%ymm12|ymm12, DWORD PTR [%[x]+%[d3]+8]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y30]|%[y30], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y31]|%[y31], ymm11, ymm12}\n\t"
                            // x(0, 4)
                            "vbroadcastss {8(%[x],%[d],4), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]*4+8]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y40]|%[y40], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y41]|%[y41], ymm11, ymm12}\n\t"
                            // 2 vectors of w
                            "vmovups {192(%[w]), %%ymm10|ymm10, YMMWORD PTR [%[w]+192]}\n\t"
                            "vmovups {224(%[w]), %%ymm11|ymm11, YMMWORD PTR [%[w]+224]}\n\t"
                            // 5 pixels of x
                            // x(0, 0)
                            "vbroadcastss {12(%[x]), %%ymm12|ymm12, DWORD PTR [%[x]+12]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y00]|%[y00], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y01]|%[y01], ymm11, ymm12}\n\t"
                            // x(0, 1)
                            "vbroadcastss {12(%[x],%[d]), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]+12]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y10]|%[y10], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y11]|%[y11], ymm11, ymm12}\n\t"
                            // x(0, 2)
                            "vbroadcastss {12(%[x],%[d],2), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]*2+12]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y20]|%[y20], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y21]|%[y21], ymm11, ymm12}\n\t"
                            // x(0, 3)
                            "vbroadcastss {12(%[x],%[d3]), %%ymm12|ymm12, DWORD PTR [%[x]+%[d3]+12]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y30]|%[y30], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y31]|%[y31], ymm11, ymm12}\n\t"
                            // x(0, 4)
                            "vbroadcastss {12(%[x],%[d],4), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]*4+12]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y40]|%[y40], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y41]|%[y41], ymm11, ymm12}\n\t"
                            // 2 vectors of w
                            "vmovups {256(%[w]), %%ymm10|ymm10, YMMWORD PTR [%[w]+256]}\n\t"
                            "vmovups {288(%[w]), %%ymm11|ymm11, YMMWORD PTR [%[w]+288]}\n\t"
                            // 5 pixels of x
                            // x(0, 0)
                            "vbroadcastss {16(%[x]), %%ymm12|ymm12, DWORD PTR [%[x]+16]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y00]|%[y00], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y01]|%[y01], ymm11, ymm12}\n\t"
                            // x(0, 1)
                            "vbroadcastss {16(%[x],%[d]), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]+16]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y10]|%[y10], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y11]|%[y11], ymm11, ymm12}\n\t"
                            // x(0, 2)
                            "vbroadcastss {16(%[x],%[d],2), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]*2+16]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y20]|%[y20], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y21]|%[y21], ymm11, ymm12}\n\t"
                            // x(0, 3)
                            "vbroadcastss {16(%[x],%[d3]), %%ymm12|ymm12, DWORD PTR [%[x]+%[d3]+16]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y30]|%[y30], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y31]|%[y31], ymm11, ymm12}\n\t"
                            // x(0, 4)
                            "vbroadcastss {16(%[x],%[d],4), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]*4+16]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y40]|%[y40], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y41]|%[y41], ymm11, ymm12}\n\t"
                            // 2 vectors of w
                            "vmovups {320(%[w]), %%ymm10|ymm10, YMMWORD PTR [%[w]+320]}\n\t"
                            "vmovups {352(%[w]), %%ymm11|ymm11, YMMWORD PTR [%[w]+352]}\n\t"
                            // 5 pixels of x
                            // x(0, 0)
                            "vbroadcastss {20(%[x]), %%ymm12|ymm12, DWORD PTR [%[x]+20]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y00]|%[y00], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y01]|%[y01], ymm11, ymm12}\n\t"
                            // x(0, 1)
                            "vbroadcastss {20(%[x],%[d]), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]+20]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y10]|%[y10], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y11]|%[y11], ymm11, ymm12}\n\t"
                            // x(0, 2)
                            "vbroadcastss {20(%[x],%[d],2), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]*2+20]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y20]|%[y20], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y21]|%[y21], ymm11, ymm12}\n\t"
                            // x(0, 3)
                            "vbroadcastss {20(%[x],%[d3]), %%ymm12|ymm12, DWORD PTR [%[x]+%[d3]+20]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y30]|%[y30], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y31]|%[y31], ymm11, ymm12}\n\t"
                            // x(0, 4)
                            "vbroadcastss {20(%[x],%[d],4), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]*4+20]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y40]|%[y40], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y41]|%[y41], ymm11, ymm12}\n\t"
                            // 2 vectors of w
                            "vmovups {384(%[w]), %%ymm10|ymm10, YMMWORD PTR [%[w]+384]}\n\t"
                            "vmovups {416(%[w]), %%ymm11|ymm11, YMMWORD PTR [%[w]+416]}\n\t"
                            // 5 pixels of x
                            // x(0, 0)
                            "vbroadcastss {24(%[x]), %%ymm12|ymm12, DWORD PTR [%[x]+24]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y00]|%[y00], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y01]|%[y01], ymm11, ymm12}\n\t"
                            // x(0, 1)
                            "vbroadcastss {24(%[x],%[d]), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]+24]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y10]|%[y10], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y11]|%[y11], ymm11, ymm12}\n\t"
                            // x(0, 2)
                            "vbroadcastss {24(%[x],%[d],2), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]*2+24]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y20]|%[y20], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y21]|%[y21], ymm11, ymm12}\n\t"
                            // x(0, 3)
                            "vbroadcastss {24(%[x],%[d3]), %%ymm12|ymm12, DWORD PTR [%[x]+%[d3]+24]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y30]|%[y30], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y31]|%[y31], ymm11, ymm12}\n\t"
                            // x(0, 4)
                            "vbroadcastss {24(%[x],%[d],4), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]*4+24]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y40]|%[y40], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y41]|%[y41], ymm11, ymm12}\n\t"
                            // 2 vectors of w
                            "vmovups {448(%[w]), %%ymm10|ymm10, YMMWORD PTR [%[w]+448]}\n\t"
                            "vmovups {480(%[w]), %%ymm11|ymm11, YMMWORD PTR [%[w]+480]}\n\t"
                            // 5 pixels of x
                            // x(0, 0)
                            "vbroadcastss {28(%[x]), %%ymm12|ymm12, DWORD PTR [%[x]+28]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y00]|%[y00], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y01]|%[y01], ymm11, ymm12}\n\t"
                            // x(0, 1)
                            "vbroadcastss {28(%[x],%[d]), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]+28]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y10]|%[y10], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y11]|%[y11], ymm11, ymm12}\n\t"
                            // x(0, 2)
                            "vbroadcastss {28(%[x],%[d],2), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]*2+28]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y20]|%[y20], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y21]|%[y21], ymm11, ymm12}\n\t"
                            // x(0, 3)
                            "vbroadcastss {28(%[x],%[d3]), %%ymm12|ymm12, DWORD PTR [%[x]+%[d3]+28]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y30]|%[y30], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y31]|%[y31], ymm11, ymm12}\n\t"
                            // x(0, 4)
                            "vbroadcastss {28(%[x],%[d],4), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]*4+28]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y40]|%[y40], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y41]|%[y41], ymm11, ymm12}\n\t"
                            : [y00] "+x"(y00), [y01] "+x"(y01),
                              [y10] "+x"(y10), [y11] "+x"(y11),
                              [y20] "+x"(y20), [y21] "+x"(y21),
                              [y30] "+x"(y30), [y31] "+x"(y31),
                              [y40] "+x"(y40), [y41] "+x"(y41)
                            : [w] "r"(wp + (size_t)ici * 16), [x] "r"(xp + ici),
                              [d] "r"(d), [d3] "r"(d3)
                            : "ymm10", "ymm11", "ymm12", "memory"
                        );
                    }
                    #pragma GCC unroll 1
                    for (; ici < ci; ici++) { // ci
                        __asm__ __volatile__ (
                            // 2 vectors of w
                            "vmovups {0(%[w]), %%ymm10|ymm10, YMMWORD PTR [%[w]+0]}\n\t"
                            "vmovups {32(%[w]), %%ymm11|ymm11, YMMWORD PTR [%[w]+32]}\n\t"
                            // 5 pixels of x
                            // x(0, 0)
                            "vbroadcastss {0(%[x]), %%ymm12|ymm12, DWORD PTR [%[x]+0]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y00]|%[y00], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y01]|%[y01], ymm11, ymm12}\n\t"
                            // x(0, 1)
                            "vbroadcastss {0(%[x],%[d]), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]+0]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y10]|%[y10], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y11]|%[y11], ymm11, ymm12}\n\t"
                            // x(0, 2)
                            "vbroadcastss {0(%[x],%[d],2), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]*2+0]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y20]|%[y20], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y21]|%[y21], ymm11, ymm12}\n\t"
                            // x(0, 3)
                            "vbroadcastss {0(%[x],%[d3]), %%ymm12|ymm12, DWORD PTR [%[x]+%[d3]+0]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y30]|%[y30], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y31]|%[y31], ymm11, ymm12}\n\t"
                            // x(0, 4)
                            "vbroadcastss {0(%[x],%[d],4), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]*4+0]}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm10, %[y40]|%[y40], ymm10, ymm12}\n\t"
                            "vfmadd231ps {%%ymm12, %%ymm11, %[y41]|%[y41], ymm11, ymm12}\n\t"
                            : [y00] "+x"(y00), [y01] "+x"(y01),
                              [y10] "+x"(y10), [y11] "+x"(y11),
                              [y20] "+x"(y20), [y21] "+x"(y21),
                              [y30] "+x"(y30), [y31] "+x"(y31),
                              [y40] "+x"(y40), [y41] "+x"(y41)
                            : [w] "r"(wp + (size_t)ici * 16), [x] "r"(xp + ici),
                              [d] "r"(d), [d3] "r"(d3)
                            : "ymm10", "ymm11", "ymm12", "memory"
                        );
                    }
                }
            }
            // store
            _mm256_storeu_ps(ybase + (size_t)0 * co + ico + 0, y00);
            _mm256_storeu_ps(ybase + (size_t)0 * co + ico + 8, y01);

            _mm256_storeu_ps(ybase + (size_t)1 * co + ico + 0, y10);
            _mm256_storeu_ps(ybase + (size_t)1 * co + ico + 8, y11);

            _mm256_storeu_ps(ybase + (size_t)2 * co + ico + 0, y20);
            _mm256_storeu_ps(ybase + (size_t)2 * co + ico + 8, y21);

            _mm256_storeu_ps(ybase + (size_t)3 * co + ico + 0, y30);
            _mm256_storeu_ps(ybase + (size_t)3 * co + ico + 8, y31);

            _mm256_storeu_ps(ybase + (size_t)4 * co + ico + 0, y40);
            _mm256_storeu_ps(ybase + (size_t)4 * co + ico + 8, y41);

        }
    }
}

void conv3x3_pack_weights_nhwc_f32(float *packed, const float *weights, int ci, int co)
{
    for (int group = 0; group < co / 16; ++group)
        for (int tap = 0; tap < 9; ++tap)
            for (int k = 0; k < ci; ++k)
                for (int lane = 0; lane < 16; ++lane)
                    packed[(((size_t)group * 9 + tap) * ci + k) * 16 + lane] =
                        weights[((size_t)(16 * group + lane) * ci + k) * 9 + tap];
}

void conv3x3_nhwc_silu_f32(const float *padded, float *output,
                                  const float *weights, const float *bias,
                                  int h, int w, int ci, int co, int stride)
{
    const int wi = w + 2;
    const int oh = (h + stride - 1) / stride;
    const int ow = (w + stride - 1) / stride;
    #pragma omp parallel for schedule(static)
    for (int row = 0; row < oh; ++row) {
        const float *x = padded + (size_t)row * stride * wi * ci;
        float *y = output + (size_t)row * ow * co;
        int col = 0;
        while (col + 5 <= ow) {
            int positions = ((ow - col) / 5) * 5;
            if (positions > 20) positions = 20;
            packed_panel(x + (size_t)col * stride * ci, y + (size_t)col * co, weights,
                         wi, ci, co, stride, positions);
            col += positions;
        }
        if (col < ow)
            packed_panel(x + (size_t)(ow - 5) * stride * ci, y + (size_t)(ow - 5) * co,
                         weights, wi, ci, co, stride, 5);
        if (bias)
            for (int p = 0; p < ow; ++p)
                for (int c = 0; c < co; c += 8) {
                    float *dst = y + (size_t)p * co + c;
                    const __m256 v = _mm256_add_ps(_mm256_loadu_ps(dst), _mm256_loadu_ps(bias + c));
                    _mm256_storeu_ps(dst, v);
                }
        silu_f32(y, y, (size_t)ow * co);
    }
}

void conv3x3_stride1_nhwc_silu_f32(const float *padded, float *output,
                                  const float *weights, const float *bias,
                                  int h, int w, int ci, int co)
{
    conv3x3_nhwc_silu_f32(padded, output, weights, bias, h, w, ci, co, 1);
}
