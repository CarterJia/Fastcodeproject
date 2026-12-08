#include "conv.h"

#include <immintrin.h>
#include <limits.h>
#include <stddef.h>
#include <string.h>


/*
 * conv2d_f32s1 parameters (all tensor elements are FP32 / C float):
 *   x      Spatially padded input [N, hi, wi, ci], contiguous NHWC.
 *   y      Caller-allocated output [N, ho, wo, co], contiguous NHWC.
 *   w      Filter weights [3, 3, ci, co], contiguous HWIO (not packed).
 *          There are co filters, each containing 3 * 3 * ci weights.
 *   b      Unused; this kernel computes without bias.
 *   in     Zero-based image index within the batch; x/y are batch bases.
 *   iw, ih Starting output column/row. For stride 1 with a one-pixel input
 *          border, these also index the receptive field's top-left corner
 *          in the padded input (no additional +1 in the kernel).
 *   wi, hi Physical padded input width/height, including the zero border.
 *   wo, ho Output width/height. With pad 1: wo = wi - 2, ho = hi - 2.
 *   ci     Number of input channels.
 *   co     Number of output channels; must be a positive multiple of 16.
 *   s, k   Unused compatibility arguments; computation is fixed to s=1, k=3.
 *
 * One call writes five horizontal output pixels, across all co channels,
 * using 5 * 16 register tiles (ten AVX2 accumulators). It completes the full
 * 3 * 3 * ci reduction before storing. The caller supplies the zero border
 * and schedules calls: ih must be a valid output row, iw through iw+4 must
 * be valid output columns, and input rows ih..ih+2 / columns iw..iw+6 must
 * be readable. There are no bounds checks or remainder handling here.
 * Dense convolution only (groups=1, dilation=1), requiring AVX2 and FMA.
 * Input, weights, and output must not overlap. No bias, BN, SiLU, or residual
 * is applied. This function returns void; it does not validate arguments.
 */

// k fixed at 3
void conv2d_f32s1 (
    float *x, float *y, float *w, float *b, int in, int iw, int ih, int wi, int hi, int wo, int ho, int ci, int co, int s, int k
) {
    // stride 1, no bias
    #pragma GCC unroll 1
    for (int ico = 0; ico < co; ico+=16) { // ci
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

        #pragma GCC unroll 3
        for (int ikh = 0; ikh < 3; ikh++) { // kernel height
            #pragma GCC unroll 3
            for (int ikw = 0; ikw < 3; ikw++) { // kernel width
                #pragma GCC unroll 1
                for (int ici = 0; ici < ci; ici++) { // ci

                    // 2 vectors of w
                    __m256 w0 = _mm256_loadu_ps(w + 
                                                    ikh * (3 * ci * co) +   // kernel height index
                                                    ikw * (ci * co) +       // kernel width index
                                                    ici * co +              // input channel index
                                                    ico +                   // output channel index
                                                    0);
                    __m256 w1 = _mm256_loadu_ps(w + 
                                                    ikh * (3 * ci * co) + 
                                                    ikw * (ci * co) + 
                                                    ici * co + 
                                                    ico + 
                                                    8);

                    // 5 pixels of x
                    // x(0, 0)
                    __m256 x0 = _mm256_broadcast_ss(x + 
                                                    in * (hi * wi * ci) +               // batch index
                                                    ((ih+0) + ikh) * (wi * ci) +    // input height index
                                                    ((iw+0) + ikw) * ci +           // input width index
                                                    ici);                               // input channel index
                    y00 = _mm256_fmadd_ps(w0, x0, y00);
                    y01 = _mm256_fmadd_ps(w1, x0, y01);

                    // x(0, 1)
                    __m256 x1 = _mm256_broadcast_ss(x + 
                                                    in * (hi * wi * ci) + 
                                                    ((ih+0) + ikh) * (wi * ci) +
                                                    ((iw+1) + ikw) * ci + 
                                                    ici);
                    y10 = _mm256_fmadd_ps(w0, x1, y10);
                    y11 = _mm256_fmadd_ps(w1, x1, y11);

                    // x(0, 2)
                    __m256 x2 = _mm256_broadcast_ss(x + 
                                                    in * (hi * wi * ci) + 
                                                    ((ih+0) + ikh) * (wi * ci) +
                                                    ((iw+2) + ikw) * ci + 
                                                    ici);
                    y20 = _mm256_fmadd_ps(w0, x2, y20);
                    y21 = _mm256_fmadd_ps(w1, x2, y21);

                    // x(0, 3)
                    __m256 x3 = _mm256_broadcast_ss(x + 
                                                    in * (hi * wi * ci) + 
                                                    ((ih+0) + ikh) * (wi * ci) +
                                                    ((iw+3) + ikw) * ci + 
                                                    ici);
                    y30 = _mm256_fmadd_ps(w0, x3, y30);
                    y31 = _mm256_fmadd_ps(w1, x3, y31);

                    // x(0, 4)
                    __m256 x4 = _mm256_broadcast_ss(x + 
                                                    in * (hi * wi * ci) + 
                                                    ((ih+0) + ikh) * (wi * ci) +
                                                    ((iw+4) + ikw) * ci + 
                                                    ici);
                    y40 = _mm256_fmadd_ps(w0, x4, y40);
                    y41 = _mm256_fmadd_ps(w1, x4, y41);

                }
            }
        }
        // store
        _mm256_storeu_ps(y + in * (ho * wo * co) + ((ih+0) * (wo * co)) + ((iw+0) * (co)) + ico + 0, y00);
        _mm256_storeu_ps(y + in * (ho * wo * co) + ((ih+0) * (wo * co)) + ((iw+0) * (co)) + ico + 8, y01);

        _mm256_storeu_ps(y + in * (ho * wo * co) + ((ih+0) * (wo * co)) + ((iw+1) * (co)) + ico + 0, y10);
        _mm256_storeu_ps(y + in * (ho * wo * co) + ((ih+0) * (wo * co)) + ((iw+1) * (co)) + ico + 8, y11);

        _mm256_storeu_ps(y + in * (ho * wo * co) + ((ih+0) * (wo * co)) + ((iw+2) * (co)) + ico + 0, y20);
        _mm256_storeu_ps(y + in * (ho * wo * co) + ((ih+0) * (wo * co)) + ((iw+2) * (co)) + ico + 8, y21);

        _mm256_storeu_ps(y + in * (ho * wo * co) + ((ih+0) * (wo * co)) + ((iw+3) * (co)) + ico + 0, y30);
        _mm256_storeu_ps(y + in * (ho * wo * co) + ((ih+0) * (wo * co)) + ((iw+3) * (co)) + ico + 8, y31);

        _mm256_storeu_ps(y + in * (ho * wo * co) + ((ih+0) * (wo * co)) + ((iw+4) * (co)) + ico + 0, y40);
        _mm256_storeu_ps(y + in * (ho * wo * co) + ((ih+0) * (wo * co)) + ((iw+4) * (co)) + ico + 8, y41);

    }
}


// Assembly-string helpers: expand inside one ASM block; no runtime calls.
#define CONV_LOAD_W(offset, reg) \
    "vmovups {" #offset "(%[w]), %%" #reg "|" #reg ", YMMWORD PTR [%[w]+" #offset "]}\n\t"
#define CONV_FMA(weight, output) \
    "vfmadd231ps {%%ymm12, %%" #weight ", %[" #output "]|%[" #output "], " #weight ", ymm12}\n\t"
#define CONV_BROADCAST_0(offset) \
    "vbroadcastss {" #offset "(%[x]), %%ymm12|ymm12, DWORD PTR [%[x]+" #offset "]}\n\t"
#define CONV_BROADCAST_1(offset) \
    "vbroadcastss {" #offset "(%[x],%[d]), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]+" #offset "]}\n\t"
#define CONV_BROADCAST_2(offset) \
    "vbroadcastss {" #offset "(%[x],%[d],2), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]*2+" #offset "]}\n\t"
#define CONV_BROADCAST_3(offset) \
    "vbroadcastss {" #offset "(%[x],%[d3]), %%ymm12|ymm12, DWORD PTR [%[x]+%[d3]+" #offset "]}\n\t"
#define CONV_BROADCAST_4(offset) \
    "vbroadcastss {" #offset "(%[x],%[d],4), %%ymm12|ymm12, DWORD PTR [%[x]+%[d]*4+" #offset "]}\n\t"

/* Packed-weight panel helper; same 5 * 16 tile, supporting stride 1 or 2.
 * w must already be packed as [co/16][3][3][ci][16], with the last
 * dimension contiguous. The caller packs fixed weights once and reuses them.
 * x/y remain padded NHWC / NHWC. The panel helper reuses each weight group
 * across positions/5 tiles; positions must be a positive multiple of five.
 * Batch/tile bases, pixel offsets and filter-tap bases are hoisted out of
 * the input-channel loop. Eight input channels are explicitly unrolled in
 * inline ASM, with a one-channel cleanup. All other requirements are unchanged.
 */
// k fixed at 3
static void conv2d_f32_packed_panel (
    float *x, float *y, float *w, float *b, int in, int iw, int ih, int wi, int hi, int wo, int ho, int ci, int co, int s, int k, int positions
) {
    // stride s, no bias
    const float *xpanel = x + (size_t)in * hi * wi * ci
                          + ((size_t)ih * s * wi + (size_t)iw * s) * ci;
    float *ypanel = y + (size_t)in * ho * wo * co
                    + ((size_t)ih * wo + iw) * co;
    const size_t d = (size_t)ci * s * sizeof(float);
    const size_t d3 = 3 * d;
    #pragma GCC unroll 1
    for (int ico = 0; ico < co; ico+=16) { // ci
        for (int ip = 0; ip < positions; ip+=5) { // output pixels
            const float *xbase = xpanel + (size_t)ip * s * ci;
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
                            CONV_LOAD_W(0, ymm10)
                            CONV_LOAD_W(32, ymm11)
                            // 5 pixels of x
                            // x(0, 0)
                            CONV_BROADCAST_0(0)
                            CONV_FMA(ymm10, y00)
                            CONV_FMA(ymm11, y01)
                            // x(0, 1)
                            CONV_BROADCAST_1(0)
                            CONV_FMA(ymm10, y10)
                            CONV_FMA(ymm11, y11)
                            // x(0, 2)
                            CONV_BROADCAST_2(0)
                            CONV_FMA(ymm10, y20)
                            CONV_FMA(ymm11, y21)
                            // x(0, 3)
                            CONV_BROADCAST_3(0)
                            CONV_FMA(ymm10, y30)
                            CONV_FMA(ymm11, y31)
                            // x(0, 4)
                            CONV_BROADCAST_4(0)
                            CONV_FMA(ymm10, y40)
                            CONV_FMA(ymm11, y41)
                            // 2 vectors of w
                            CONV_LOAD_W(64, ymm10)
                            CONV_LOAD_W(96, ymm11)
                            // 5 pixels of x
                            // x(0, 0)
                            CONV_BROADCAST_0(4)
                            CONV_FMA(ymm10, y00)
                            CONV_FMA(ymm11, y01)
                            // x(0, 1)
                            CONV_BROADCAST_1(4)
                            CONV_FMA(ymm10, y10)
                            CONV_FMA(ymm11, y11)
                            // x(0, 2)
                            CONV_BROADCAST_2(4)
                            CONV_FMA(ymm10, y20)
                            CONV_FMA(ymm11, y21)
                            // x(0, 3)
                            CONV_BROADCAST_3(4)
                            CONV_FMA(ymm10, y30)
                            CONV_FMA(ymm11, y31)
                            // x(0, 4)
                            CONV_BROADCAST_4(4)
                            CONV_FMA(ymm10, y40)
                            CONV_FMA(ymm11, y41)
                            // 2 vectors of w
                            CONV_LOAD_W(128, ymm10)
                            CONV_LOAD_W(160, ymm11)
                            // 5 pixels of x
                            // x(0, 0)
                            CONV_BROADCAST_0(8)
                            CONV_FMA(ymm10, y00)
                            CONV_FMA(ymm11, y01)
                            // x(0, 1)
                            CONV_BROADCAST_1(8)
                            CONV_FMA(ymm10, y10)
                            CONV_FMA(ymm11, y11)
                            // x(0, 2)
                            CONV_BROADCAST_2(8)
                            CONV_FMA(ymm10, y20)
                            CONV_FMA(ymm11, y21)
                            // x(0, 3)
                            CONV_BROADCAST_3(8)
                            CONV_FMA(ymm10, y30)
                            CONV_FMA(ymm11, y31)
                            // x(0, 4)
                            CONV_BROADCAST_4(8)
                            CONV_FMA(ymm10, y40)
                            CONV_FMA(ymm11, y41)
                            // 2 vectors of w
                            CONV_LOAD_W(192, ymm10)
                            CONV_LOAD_W(224, ymm11)
                            // 5 pixels of x
                            // x(0, 0)
                            CONV_BROADCAST_0(12)
                            CONV_FMA(ymm10, y00)
                            CONV_FMA(ymm11, y01)
                            // x(0, 1)
                            CONV_BROADCAST_1(12)
                            CONV_FMA(ymm10, y10)
                            CONV_FMA(ymm11, y11)
                            // x(0, 2)
                            CONV_BROADCAST_2(12)
                            CONV_FMA(ymm10, y20)
                            CONV_FMA(ymm11, y21)
                            // x(0, 3)
                            CONV_BROADCAST_3(12)
                            CONV_FMA(ymm10, y30)
                            CONV_FMA(ymm11, y31)
                            // x(0, 4)
                            CONV_BROADCAST_4(12)
                            CONV_FMA(ymm10, y40)
                            CONV_FMA(ymm11, y41)
                            // 2 vectors of w
                            CONV_LOAD_W(256, ymm10)
                            CONV_LOAD_W(288, ymm11)
                            // 5 pixels of x
                            // x(0, 0)
                            CONV_BROADCAST_0(16)
                            CONV_FMA(ymm10, y00)
                            CONV_FMA(ymm11, y01)
                            // x(0, 1)
                            CONV_BROADCAST_1(16)
                            CONV_FMA(ymm10, y10)
                            CONV_FMA(ymm11, y11)
                            // x(0, 2)
                            CONV_BROADCAST_2(16)
                            CONV_FMA(ymm10, y20)
                            CONV_FMA(ymm11, y21)
                            // x(0, 3)
                            CONV_BROADCAST_3(16)
                            CONV_FMA(ymm10, y30)
                            CONV_FMA(ymm11, y31)
                            // x(0, 4)
                            CONV_BROADCAST_4(16)
                            CONV_FMA(ymm10, y40)
                            CONV_FMA(ymm11, y41)
                            // 2 vectors of w
                            CONV_LOAD_W(320, ymm10)
                            CONV_LOAD_W(352, ymm11)
                            // 5 pixels of x
                            // x(0, 0)
                            CONV_BROADCAST_0(20)
                            CONV_FMA(ymm10, y00)
                            CONV_FMA(ymm11, y01)
                            // x(0, 1)
                            CONV_BROADCAST_1(20)
                            CONV_FMA(ymm10, y10)
                            CONV_FMA(ymm11, y11)
                            // x(0, 2)
                            CONV_BROADCAST_2(20)
                            CONV_FMA(ymm10, y20)
                            CONV_FMA(ymm11, y21)
                            // x(0, 3)
                            CONV_BROADCAST_3(20)
                            CONV_FMA(ymm10, y30)
                            CONV_FMA(ymm11, y31)
                            // x(0, 4)
                            CONV_BROADCAST_4(20)
                            CONV_FMA(ymm10, y40)
                            CONV_FMA(ymm11, y41)
                            // 2 vectors of w
                            CONV_LOAD_W(384, ymm10)
                            CONV_LOAD_W(416, ymm11)
                            // 5 pixels of x
                            // x(0, 0)
                            CONV_BROADCAST_0(24)
                            CONV_FMA(ymm10, y00)
                            CONV_FMA(ymm11, y01)
                            // x(0, 1)
                            CONV_BROADCAST_1(24)
                            CONV_FMA(ymm10, y10)
                            CONV_FMA(ymm11, y11)
                            // x(0, 2)
                            CONV_BROADCAST_2(24)
                            CONV_FMA(ymm10, y20)
                            CONV_FMA(ymm11, y21)
                            // x(0, 3)
                            CONV_BROADCAST_3(24)
                            CONV_FMA(ymm10, y30)
                            CONV_FMA(ymm11, y31)
                            // x(0, 4)
                            CONV_BROADCAST_4(24)
                            CONV_FMA(ymm10, y40)
                            CONV_FMA(ymm11, y41)
                            // 2 vectors of w
                            CONV_LOAD_W(448, ymm10)
                            CONV_LOAD_W(480, ymm11)
                            // 5 pixels of x
                            // x(0, 0)
                            CONV_BROADCAST_0(28)
                            CONV_FMA(ymm10, y00)
                            CONV_FMA(ymm11, y01)
                            // x(0, 1)
                            CONV_BROADCAST_1(28)
                            CONV_FMA(ymm10, y10)
                            CONV_FMA(ymm11, y11)
                            // x(0, 2)
                            CONV_BROADCAST_2(28)
                            CONV_FMA(ymm10, y20)
                            CONV_FMA(ymm11, y21)
                            // x(0, 3)
                            CONV_BROADCAST_3(28)
                            CONV_FMA(ymm10, y30)
                            CONV_FMA(ymm11, y31)
                            // x(0, 4)
                            CONV_BROADCAST_4(28)
                            CONV_FMA(ymm10, y40)
                            CONV_FMA(ymm11, y41)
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
                            CONV_LOAD_W(0, ymm10)
                            CONV_LOAD_W(32, ymm11)
                            // 5 pixels of x
                            // x(0, 0)
                            CONV_BROADCAST_0(0)
                            CONV_FMA(ymm10, y00)
                            CONV_FMA(ymm11, y01)
                            // x(0, 1)
                            CONV_BROADCAST_1(0)
                            CONV_FMA(ymm10, y10)
                            CONV_FMA(ymm11, y11)
                            // x(0, 2)
                            CONV_BROADCAST_2(0)
                            CONV_FMA(ymm10, y20)
                            CONV_FMA(ymm11, y21)
                            // x(0, 3)
                            CONV_BROADCAST_3(0)
                            CONV_FMA(ymm10, y30)
                            CONV_FMA(ymm11, y31)
                            // x(0, 4)
                            CONV_BROADCAST_4(0)
                            CONV_FMA(ymm10, y40)
                            CONV_FMA(ymm11, y41)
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

// one 5 * 16 tile across all output channels, as before
void conv2d_f32s1_packed (
    float *x, float *y, float *w, float *b, int in, int iw, int ih, int wi, int hi, int wo, int ho, int ci, int co, int s, int k
) {
    conv2d_f32_packed_panel(x, y, w, b, in, iw, ih, wi, hi, wo, ho, ci, co, 1, 3, 5);
}

/* Full 3x3 stride-1 convolution using packed weights.
 * n is the number of images, rather than a batch index.
 * x is already spatially padded NHWC [n, hi, wi, ci]; y is NHWC [n, ho, wo, co].
 * w is already packed [co/16][3][3][ci][16]. b is unused.
 * Requires wo >= 5, hi >= ho+2, wi >= wo+2, positive dimensions, co%16 == 0.
 * Buffers must not overlap. No allocation, padding, packing, bias or activation.
 * Each panel has up to 20 output pixels. Compute its four five-pixel tiles
 * for one output-channel group before moving to the next group.
 * A final overlapping five-pixel tile handles row widths not divisible by five.
 */
void conv2d_f32s1_packed_driver (
    float *x, float *y, float *w, float *b, int n, int wi, int hi, int wo, int ho, int ci, int co
) {
    for (int in = 0; in < n; in++) { // batch
        #pragma omp parallel for schedule(static)
        for (int ih = 0; ih < ho; ih++) { // output height
            int iw = 0;
            for (; iw + 5 <= wo;) { // output width
                int positions = ((wo - iw) / 5) * 5;
                if (positions > 20) positions = 20;

                conv2d_f32_packed_panel(x, y, w, b, in, iw, ih, wi, hi, wo, ho, ci, co, 1, 3, positions);
                iw += positions;
            }
            if (iw < wo) { // remaining output pixels
                conv2d_f32_packed_panel(x, y, w, b, in, wo-5, ih, wi, hi, wo, ho, ci, co, 1, 3, 5);
            }
        }
    }
}

/* Full 3x3 stride-2 convolution using packed weights.
 * n is the number of images, rather than a batch index.
 * x is already spatially padded NHWC [n, hi, wi, ci]; y is NHWC [n, ho, wo, co].
 * For pad 1 on an original H by W image: hi=H+2, wi=W+2,
 * ho=(H+1)/2 and wo=(W+1)/2, using integer division.
 * w is already packed [co/16][3][3][ci][16]. b is unused.
 * Requires wo >= 5, hi >= 2*ho+1, wi >= 2*wo+1, positive dimensions, co%16 == 0.
 * Buffers must not overlap. No allocation, padding, packing, bias or activation.
 * Each panel has up to 20 output pixels. Compute its four five-pixel tiles
 * for one output-channel group before moving to the next group.
 * A final overlapping five-pixel tile handles row widths not divisible by five.
 */
void conv2d_f32s2_packed_driver (
    float *x, float *y, float *w, float *b, int n, int wi, int hi, int wo, int ho, int ci, int co
) {
    for (int in = 0; in < n; in++) { // batch
        #pragma omp parallel for schedule(static)
        for (int ih = 0; ih < ho; ih++) { // output height
            int iw = 0;
            for (; iw + 5 <= wo;) { // output width
                int positions = ((wo - iw) / 5) * 5;
                if (positions > 20) positions = 20;

                conv2d_f32_packed_panel(x, y, w, b, in, iw, ih, wi, hi, wo, ho, ci, co, 2, 3, positions);
                iw += positions;
            }
            if (iw < wo) { // remaining output pixels
                conv2d_f32_packed_panel(x, y, w, b, in, wo-5, ih, wi, hi, wo, ho, ci, co, 2, 3, 5);
            }
        }
    }
}

/* Pack 3x3 HWIO weights [3][3][ci][co] into [co/16][3][3][ci][16].
 * Call once when loading fixed weights, then reuse pack_w with either driver.
 * pack_w is caller-allocated: (size_t)9 * ci * co floats, same size as w.
 * Requires positive ci/co, co divisible by 16, and non-overlapping buffers.
 * No alignment or zero initialization is needed; every destination is written.
 * This expects HWIO source weights, not PyTorch's native OIHW layout.
 */
void pack_weights(float* pack_w, const float* w, int ci, int co)
{
    size_t count = 0;
    for (int ico = 0; ico < co; ico+=16) { // output channels
        for (int ikh = 0; ikh < 3; ikh++) { // kernel height
            for (int ikw = 0; ikw < 3; ikw++) { // kernel width
                for (int ici = 0; ici < ci; ici++) { // input channels
                    const float *src = w + (size_t)ikh * (3 * ci * co)
                                         + (size_t)ikw * (ci * co)
                                         + (size_t)ici * co + ico;
                    float *dst = pack_w + count;

                    __m256 w0 = _mm256_loadu_ps(src + 0);
                    __m256 w1 = _mm256_loadu_ps(src + 8);

                    _mm256_storeu_ps(dst + 0, w0);
                    _mm256_storeu_ps(dst + 8, w1);
                    count += 16;
                }
            }
        }
    }
}

/* Add a one-pixel zero border to NHWC input for either 3x3 stride driver.
 * x is [n][hi][wi][ci], where hi/wi are the ORIGINAL, unpadded dimensions.
 * pad_x is caller-allocated: (size_t)n * (hi+2) * (wi+2) * ci floats.
 * Requires positive dimensions and non-overlapping buffers. No alignment or
 * prior zero initialization is needed. Reuse the buffer, but call again for
 * each new input tensor. Only borders are zeroed; the interior is copied.
 */
void pad_input(float* pad_x, const float* x, int n, int ci, int hi, int wi)
{
    size_t row = (size_t)wi * ci;
    size_t pad_row = ((size_t)wi + 2) * ci;
    for (int in = 0; in < n; in++) { // batch
        const float *src_image = x + (size_t)in * hi * row;
        float *dst_image = pad_x + (size_t)in * ((size_t)hi + 2) * pad_row;

        // first and last rows
        memset(dst_image, 0, pad_row * sizeof(float));
        memset(dst_image + ((size_t)hi + 1) * pad_row, 0, pad_row * sizeof(float));

        for (int ih = 0; ih < hi; ih++) { // input height
            const float *src = src_image + (size_t)ih * row;
            float *dst = dst_image + ((size_t)ih + 1) * pad_row;

            // first and last pixels, across all input channels
            memset(dst, 0, (size_t)ci * sizeof(float));
            memset(dst + ci + row, 0, (size_t)ci * sizeof(float));
            dst += ci;

            size_t i = 0;
            for (; i + 8 <= row; i+=8) {
                __m256 x0 = _mm256_loadu_ps(src + i);
                _mm256_storeu_ps(dst + i, x0);
            }
            for (; i < row; i++) { // remaining elements
                dst[i] = src[i];
            }
        }
    }
}
