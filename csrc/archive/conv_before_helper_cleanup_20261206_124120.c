#include "conv.h"

#include <immintrin.h>
#include <limits.h>
#include <stddef.h>
#include <string.h>


/*
 * conv2d_f32 parameters (all tensor elements are FP32 / C float):
 *   x      Input tensor [n, ci, hi, wi], contiguous NCHW.
 *   weight Filter weights [co, ci, kh, kw], contiguous OIHW.
 *          There are co filters; each spans all ci input channels and
 *          contains ci * kh * kw weights.
 *   bias   One value per output channel [co]; NULL means no bias.
 *   y      Caller-allocated output [n, co, ho, wo], contiguous NCHW.
 *   N      Batch size (number of images).
 *   ni     image index within the batch
 *   ci     Number of input channels.
 *   hi, wi Input height (y dimension) and width (x dimension).
 *   co     Number of output channels, equal to the number of filters.
 *   kh, kw Filter height and width; independent of channel counts.
 *   sh, sw Vertical and horizontal stride.
 *   ph, pw Zero padding on each top/bottom and left/right side.
 *
 * Output dimensions: ho = (hi + 2*ph - kh)/sh + 1,
 *                    wo = (wi + 2*pw - kw)/sw + 1 (integer division).
 * Width is contiguous in NCHW; weights use output/input channel, row, column.
 * Dense convolution only (groups=1, dilation=1). Inputs and output must
 * not overlap. Computes convolution + bias only, with no SiLU or residual.
 * Returns 0 on success, nonzero on failure.
 *
 * First YOLO convolution: ci=3, co=16, kh=kw=3, sh=sw=2, ph=pw=1.
 * Thus 16 filters, each with 3*3*3=27 weights; other layers differ.
 */

// k fixed at 3
void conv2d_f32s1 (
    float *x, float *y, float *w, float *b, int in, int iw, int ih, int wi, int hi, int wo, int ho, int ci, int co, int s, int k
) {
    // stride 1, no bias
    #pragma GCC unroll 1
    for (int ico = 0; ico < co; ico+=16) { // ci
        // init 6 * 2 vectors of y to 0. each group of 2 is 16 output channels for one pixel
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

        __m256 y50 = _mm256_setzero_ps();
        __m256 y51 = _mm256_setzero_ps();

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

                    // 6 pixels of x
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

                    // x(0, 5)
                    __m256 x5 = _mm256_broadcast_ss(x + 
                                                    in * (hi * wi * ci) + 
                                                    ((ih+0) + ikh) * (wi * ci) +
                                                    ((iw+5) + ikw) * ci + 
                                                    ici);
                    y50 = _mm256_fmadd_ps(w0, x5, y50);
                    y51 = _mm256_fmadd_ps(w1, x5, y51);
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

        _mm256_storeu_ps(y + in * (ho * wo * co) + ((ih+0) * (wo * co)) + ((iw+5) * (co)) + ico + 0, y50);
        _mm256_storeu_ps(y + in * (ho * wo * co) + ((ih+0) * (wo * co)) + ((iw+5) * (co)) + ico + 8, y51);
    }
}

// k fixed at 1
void tile_k1 (
    float *x, float *y, float *w, float *b, int ni, int wi, int hi, int wo, int ho, int ci, int co, int s, int k
) {
    // stride 1, no bias
    #pragma GCC unroll 1
    for (int ico = 0; ico < co; ico+=4) {
        // init 3 * 4 vectors of y to zero
        __m256 y00 = _mm256_setzero_ps();
        __m256 y01 = _mm256_setzero_ps();
        __m256 y02 = _mm256_setzero_ps();
        __m256 y03 = _mm256_setzero_ps();

        __m256 y10 = _mm256_setzero_ps();
        __m256 y11 = _mm256_setzero_ps();
        __m256 y12 = _mm256_setzero_ps();
        __m256 y13 = _mm256_setzero_ps();

        __m256 y20 = _mm256_setzero_ps();
        __m256 y21 = _mm256_setzero_ps();
        __m256 y22 = _mm256_setzero_ps();
        __m256 y23 = _mm256_setzero_ps();
        #pragma GCC unroll 1
        for (int ici = 0; ici < ci; ici++) {
            #pragma GCC unroll 1
            for (int ik = 0; ik < 1; ik++) {
                #pragma GCC unroll 1
                for (int jk = 0; jk < 1; jk++) {

                    // 3 vectors of a
                    __m256 x0 = _mm256_loadu_ps(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + jk + 0 * 8);
                    __m256 x1 = _mm256_loadu_ps(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + jk + 1 * 8);
                    __m256 x2 = _mm256_loadu_ps(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + jk + 2 * 8);

                    // 4 channels of w
                    __m256 w0 = _mm256_broadcast_ss(w + ((ico + 0) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk));
                    y00 = _mm256_fmadd_ps(x0, w0, y00);
                    y10 = _mm256_fmadd_ps(x1, w0, y10);
                    y20 = _mm256_fmadd_ps(x2, w0, y20);
                    __m256 w1 = _mm256_broadcast_ss(w + ((ico + 1) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk));
                    y01 = _mm256_fmadd_ps(x0, w1, y01);
                    y11 = _mm256_fmadd_ps(x1, w1, y11);
                    y21 = _mm256_fmadd_ps(x2, w1, y21);

                    // FMA
                    __m256 w2 = _mm256_broadcast_ss(w + ((ico + 2) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk));
                    y02 = _mm256_fmadd_ps(x0, w2, y02);
                    y12 = _mm256_fmadd_ps(x1, w2, y12);
                    y22 = _mm256_fmadd_ps(x2, w2, y22);
                    __m256 w3 = _mm256_broadcast_ss(w + ((ico + 3) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk));
                    y03 = _mm256_fmadd_ps(x0, w3, y03);
                    y13 = _mm256_fmadd_ps(x1, w3, y13);
                    y23 = _mm256_fmadd_ps(x2, w3, y23);
                }
            }
        }
        // store
        _mm256_storeu_ps(y + ni * (co * ho * wo) + ((ico + 0) * (wo * ho)) + 0 * 8, y00);
        _mm256_storeu_ps(y + ni * (co * ho * wo) + ((ico + 1) * (wo * ho)) + 0 * 8, y01);
        _mm256_storeu_ps(y + ni * (co * ho * wo) + ((ico + 2) * (wo * ho)) + 0 * 8, y02);
        _mm256_storeu_ps(y + ni * (co * ho * wo) + ((ico + 3) * (wo * ho)) + 0 * 8, y03);

        _mm256_storeu_ps(y + ni * (co * ho * wo) + ((ico + 0) * (wo * ho)) + 1 * 8, y10);
        _mm256_storeu_ps(y + ni * (co * ho * wo) + ((ico + 1) * (wo * ho)) + 1 * 8, y11);
        _mm256_storeu_ps(y + ni * (co * ho * wo) + ((ico + 2) * (wo * ho)) + 1 * 8, y12);
        _mm256_storeu_ps(y + ni * (co * ho * wo) + ((ico + 3) * (wo * ho)) + 1 * 8, y13);

        _mm256_storeu_ps(y + ni * (co * ho * wo) + ((ico + 0) * (wo * ho)) + 2 * 8, y20);
        _mm256_storeu_ps(y + ni * (co * ho * wo) + ((ico + 1) * (wo * ho)) + 2 * 8, y21);
        _mm256_storeu_ps(y + ni * (co * ho * wo) + ((ico + 2) * (wo * ho)) + 2 * 8, y22);
        _mm256_storeu_ps(y + ni * (co * ho * wo) + ((ico + 3) * (wo * ho)) + 2 * 8, y23);
    }
}

// k fixed at 3
void tile_k3_remainder (
    float *x, float *y, float *w, float *b, int ni, int wi, int hi, int wo, int ho, int ci, int co, int s, int k, int r
) {

    // r is the number of valid spatial outputs (0..24), not channels.
    // Inputs must still support all 24 lanes: three rows of >=26 floats.
    // As in the full tile, co must be a multiple of 4 and k must be 3.
    if (r == 0) return;
    __m256i count = _mm256_set1_epi32(r);
    __m256i mask0 = _mm256_cmpgt_epi32(count,
        _mm256_setr_epi32(0, 1, 2, 3, 4, 5, 6, 7));
    __m256i mask1 = _mm256_cmpgt_epi32(count,
        _mm256_setr_epi32(8, 9, 10, 11, 12, 13, 14, 15));
    __m256i mask2 = _mm256_cmpgt_epi32(count,
        _mm256_setr_epi32(16, 17, 18, 19, 20, 21, 22, 23));
    // stride 1, no bias
    #pragma GCC unroll 1
    for (int ico = 0; ico < co; ico+=4) {
        // init 3 * 4 vectors of y to zero
        __m256 y00 = _mm256_setzero_ps();
        __m256 y01 = _mm256_setzero_ps();
        __m256 y02 = _mm256_setzero_ps();
        __m256 y03 = _mm256_setzero_ps();

        __m256 y10 = _mm256_setzero_ps();
        __m256 y11 = _mm256_setzero_ps();
        __m256 y12 = _mm256_setzero_ps();
        __m256 y13 = _mm256_setzero_ps();

        __m256 y20 = _mm256_setzero_ps();
        __m256 y21 = _mm256_setzero_ps();
        __m256 y22 = _mm256_setzero_ps();
        __m256 y23 = _mm256_setzero_ps();
        #pragma GCC unroll 1
        for (int ici = 0; ici < ci; ici++) {
            #pragma GCC unroll 3
            for (int ik = 0; ik < 3; ik++) {
                #pragma GCC unroll 3
                for (int jk = 0; jk < 3; jk++) {

                    // 3 vectors of a
                    __m256 x0 = _mm256_loadu_ps(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + jk + 0 * 8);
                    __m256 x1 = _mm256_loadu_ps(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + jk + 1 * 8);
                    __m256 x2 = _mm256_loadu_ps(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + jk + 2 * 8);

                    // 4 channels of w
                    __m256 w0 = _mm256_broadcast_ss(w + ((ico + 0) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk));
                    y00 = _mm256_fmadd_ps(x0, w0, y00);
                    y10 = _mm256_fmadd_ps(x1, w0, y10);
                    y20 = _mm256_fmadd_ps(x2, w0, y20);
                    __m256 w1 = _mm256_broadcast_ss(w + ((ico + 1) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk));
                    y01 = _mm256_fmadd_ps(x0, w1, y01);
                    y11 = _mm256_fmadd_ps(x1, w1, y11);
                    y21 = _mm256_fmadd_ps(x2, w1, y21);

                    // FMA
                    __m256 w2 = _mm256_broadcast_ss(w + ((ico + 2) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk));
                    y02 = _mm256_fmadd_ps(x0, w2, y02);
                    y12 = _mm256_fmadd_ps(x1, w2, y12);
                    y22 = _mm256_fmadd_ps(x2, w2, y22);
                    __m256 w3 = _mm256_broadcast_ss(w + ((ico + 3) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk));
                    y03 = _mm256_fmadd_ps(x0, w3, y03);
                    y13 = _mm256_fmadd_ps(x1, w3, y13);
                    y23 = _mm256_fmadd_ps(x2, w3, y23);
                }
            }
        }
        // Store only valid lanes, skip empty vectors before forming pointers.
        if (r > 0) {
            _mm256_maskstore_ps(y + ni * (co * ho * wo) + ((ico + 0) * (wo * ho)) + 0 * 8, mask0, y00);
            _mm256_maskstore_ps(y + ni * (co * ho * wo) + ((ico + 1) * (wo * ho)) + 0 * 8, mask0, y01);
            _mm256_maskstore_ps(y + ni * (co * ho * wo) + ((ico + 2) * (wo * ho)) + 0 * 8, mask0, y02);
            _mm256_maskstore_ps(y + ni * (co * ho * wo) + ((ico + 3) * (wo * ho)) + 0 * 8, mask0, y03);
        }
        if (r > 8) {
            _mm256_maskstore_ps(y + ni * (co * ho * wo) + ((ico + 0) * (wo * ho)) + 1 * 8, mask1, y10);
            _mm256_maskstore_ps(y + ni * (co * ho * wo) + ((ico + 1) * (wo * ho)) + 1 * 8, mask1, y11);
            _mm256_maskstore_ps(y + ni * (co * ho * wo) + ((ico + 2) * (wo * ho)) + 1 * 8, mask1, y12);
            _mm256_maskstore_ps(y + ni * (co * ho * wo) + ((ico + 3) * (wo * ho)) + 1 * 8, mask1, y13);
        }
        if (r > 16) {
            _mm256_maskstore_ps(y + ni * (co * ho * wo) + ((ico + 0) * (wo * ho)) + 2 * 8, mask2, y20);
            _mm256_maskstore_ps(y + ni * (co * ho * wo) + ((ico + 1) * (wo * ho)) + 2 * 8, mask2, y21);
            _mm256_maskstore_ps(y + ni * (co * ho * wo) + ((ico + 2) * (wo * ho)) + 2 * 8, mask2, y22);
            _mm256_maskstore_ps(y + ni * (co * ho * wo) + ((ico + 3) * (wo * ho)) + 2 * 8, mask2, y23);
        }
    }
}

void pack_pad(float* pack_x, float* x, int ci, int hi, int wi)
{   
    size_t count = 0;
    for (int i = 0; i < hi; i++) {
        for (int j = 0; j < wi; j+=24) {
            for (int k = 0; k < ci; k++) {
                __m256 r0c0 = _mm256_setzero_ps();
                __m256 r0c1 = _mm256_setzero_ps();
                __m256 r0c2 = _mm256_setzero_ps();
                __m256 r0c3 = _mm256_setzero_ps();

                __m256 r1c0 = _mm256_setzero_ps();
                __m256 r1c1 = _mm256_setzero_ps();
                __m256 r1c2 = _mm256_setzero_ps();
                __m256 r1c3 = _mm256_setzero_ps();

                __m256 r2c0 = _mm256_setzero_ps();
                __m256 r2c1 = _mm256_setzero_ps();
                __m256 r2c2 = _mm256_setzero_ps();
                __m256 r2c3 = _mm256_setzero_ps();
                
                int src_col = (j == 0) ? 0 : j - 1;
                float *src0 = i > 0 ? x + ((size_t)k * hi + i - 1) * wi + src_col : NULL;
                float *src1 = x + ((size_t)k * hi + i) * wi + src_col;
                float *src2 = i + 1 < hi ? x + ((size_t)k * hi + i + 1) * wi + src_col : NULL;
                __m256i tail = _mm256_setr_epi32(-1, j == 0 ? 0 : -1, 0, 0, 0, 0, 0, 0);

                float *dst0 = pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 0 * 32;
                float *dst1 = pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 1 * 32;
                float *dst2 = pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 2 * 32;

                if (i == 0) {
                    if (wi - j <= 24) {
                        int n = wi - src_col;
                        __m256i lanes = _mm256_setr_epi32(0, 1, 2, 3, 4, 5, 6, 7);

                        if (n > 0) {
                            r0c0 = _mm256_setzero_ps();
                            r1c0 = _mm256_maskload_ps(src1, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                            if (src2 != NULL) r2c0 = _mm256_maskload_ps(src2, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                        }
                        if (n > 8) {
                            r0c1 = _mm256_setzero_ps();
                            r1c1 = _mm256_maskload_ps(src1 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                            if (src2 != NULL) r2c1 = _mm256_maskload_ps(src2 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                        }
                        if (n > 16) {
                            r0c2 = _mm256_setzero_ps();
                            r1c2 = _mm256_maskload_ps(src1 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                            if (src2 != NULL) r2c2 = _mm256_maskload_ps(src2 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                        }
                        if (n > 24) {
                            r0c3 = _mm256_setzero_ps();
                            r1c3 = _mm256_maskload_ps(src1 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                            if (src2 != NULL) r2c3 = _mm256_maskload_ps(src2 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                        }
                    } else {
                        r0c0 = _mm256_setzero_ps();
                        r0c1 = _mm256_setzero_ps();
                        r0c2 = _mm256_setzero_ps();
                        r0c3 = _mm256_setzero_ps();

                        r1c0 = _mm256_loadu_ps(src1 + 0);
                        r1c1 = _mm256_loadu_ps(src1 + 8);
                        r1c2 = _mm256_loadu_ps(src1 + 16);
                        r1c3 = _mm256_maskload_ps(src1 + 24, tail);

                        if (src2 != NULL) r2c0 = _mm256_loadu_ps(src2 + 0);
                        if (src2 != NULL) r2c1 = _mm256_loadu_ps(src2 + 8);
                        if (src2 != NULL) r2c2 = _mm256_loadu_ps(src2 + 16);
                        if (src2 != NULL) r2c3 = _mm256_maskload_ps(src2 + 24, tail);
                    }
                }
                else if (i == hi - 1) {
                    if (wi - j <= 24) {
                        int n = wi - src_col;
                        __m256i lanes = _mm256_setr_epi32(0, 1, 2, 3, 4, 5, 6, 7);

                        if (n > 0) {
                            r0c0 = _mm256_maskload_ps(src0, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                            r1c0 = _mm256_maskload_ps(src1, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                            r2c0 = _mm256_setzero_ps();
                        }
                        if (n > 8) {
                            r0c1 = _mm256_maskload_ps(src0 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                            r1c1 = _mm256_maskload_ps(src1 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                            r2c1 = _mm256_setzero_ps();
                        }
                        if (n > 16) {
                            r0c2 = _mm256_maskload_ps(src0 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                            r1c2 = _mm256_maskload_ps(src1 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                            r2c2 = _mm256_setzero_ps();
                        }
                        if (n > 24) {
                            r0c3 = _mm256_maskload_ps(src0 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                            r1c3 = _mm256_maskload_ps(src1 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                            r2c3 = _mm256_setzero_ps();
                        }
                    } else {
                        r0c0 = _mm256_loadu_ps(src0 + 0);
                        r0c1 = _mm256_loadu_ps(src0 + 8);
                        r0c2 = _mm256_loadu_ps(src0 + 16);
                        r0c3 = _mm256_maskload_ps(src0 + 24, tail);

                        r1c0 = _mm256_loadu_ps(src1 + 0);
                        r1c1 = _mm256_loadu_ps(src1 + 8);
                        r1c2 = _mm256_loadu_ps(src1 + 16);
                        r1c3 = _mm256_maskload_ps(src1 + 24, tail);

                        r2c0 = _mm256_setzero_ps();
                        r2c1 = _mm256_setzero_ps();
                        r2c2 = _mm256_setzero_ps();
                        r2c3 = _mm256_setzero_ps();
                    }
                } else {
                    if (wi - j <= 24) {
                        int n = wi - src_col;
                        __m256i lanes = _mm256_setr_epi32(0, 1, 2, 3, 4, 5, 6, 7);

                        if (n > 0) {
                            r0c0 = _mm256_maskload_ps(src0, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                            r1c0 = _mm256_maskload_ps(src1, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                            r2c0 = _mm256_maskload_ps(src2, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                        }
                        if (n > 8) {
                            r0c1 = _mm256_maskload_ps(src0 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                            r1c1 = _mm256_maskload_ps(src1 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                            r2c1 = _mm256_maskload_ps(src2 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                        }
                        if (n > 16) {
                            r0c2 = _mm256_maskload_ps(src0 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                            r1c2 = _mm256_maskload_ps(src1 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                            r2c2 = _mm256_maskload_ps(src2 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                        }
                        if (n > 24) {
                            r0c3 = _mm256_maskload_ps(src0 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                            r1c3 = _mm256_maskload_ps(src1 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                            r2c3 = _mm256_maskload_ps(src2 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                        }
                    } else {
                        r0c0 = _mm256_loadu_ps(src0 + 0);
                        r0c1 = _mm256_loadu_ps(src0 + 8);
                        r0c2 = _mm256_loadu_ps(src0 + 16);
                        r0c3 = _mm256_maskload_ps(src0 + 24, tail);

                        r1c0 = _mm256_loadu_ps(src1 + 0);
                        r1c1 = _mm256_loadu_ps(src1 + 8);
                        r1c2 = _mm256_loadu_ps(src1 + 16);
                        r1c3 = _mm256_maskload_ps(src1 + 24, tail);

                        r2c0 = _mm256_loadu_ps(src2 + 0);
                        r2c1 = _mm256_loadu_ps(src2 + 8);
                        r2c2 = _mm256_loadu_ps(src2 + 16);
                        r2c3 = _mm256_maskload_ps(src2 + 24, tail);
                    }
                }

                if (j == 0) {
                    dst0[0] = 0.0f;
                    _mm256_storeu_ps(dst0 + 1, r0c0);
                    _mm256_storeu_ps(dst0 + 9, r0c1);
                    _mm256_storeu_ps(dst0 + 17, r0c2);
                    dst0[25] = _mm_cvtss_f32(_mm256_castps256_ps128(r0c3));
                    memset(dst0 + 26, 0, 6 * sizeof(float));

                    dst1[0] = 0.0f;
                    _mm256_storeu_ps(dst1 + 1, r1c0);
                    _mm256_storeu_ps(dst1 + 9, r1c1);
                    _mm256_storeu_ps(dst1 + 17, r1c2);
                    dst1[25] = _mm_cvtss_f32(_mm256_castps256_ps128(r1c3));
                    memset(dst1 + 26, 0, 6 * sizeof(float));

                    dst2[0] = 0.0f;
                    _mm256_storeu_ps(dst2 + 1, r2c0);
                    _mm256_storeu_ps(dst2 + 9, r2c1);
                    _mm256_storeu_ps(dst2 + 17, r2c2);
                    dst2[25] = _mm_cvtss_f32(_mm256_castps256_ps128(r2c3));
                    memset(dst2 + 26, 0, 6 * sizeof(float));

                } else {
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 0 * 32 + 0, r0c0);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 0 * 32 + 8, r0c1);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 0 * 32 + 16, r0c2);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 0 * 32 + 24, r0c3);

                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 1 * 32 + 0, r1c0);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 1 * 32 + 8, r1c1);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 1 * 32 + 16, r1c2);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 1 * 32 + 24, r1c3);

                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 2 * 32 + 0, r2c0);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 2 * 32 + 8, r2c1);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 2 * 32 + 16, r2c2);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 2 * 32 + 24, r2c3);
                }
            }
            count++;
        }
    }
}


// same as pack_pad, except: load 2 vectors, and permute to form 1 resulting vector
void pack_pad_s2(float* pack_x, float* x, int ci, int hi, int wi)
{   
    size_t count = 0;
    for (int i = 0; i < hi; i++) {
        for (int j = 0; j < wi; j+=24) {
            for (int k = 0; k < ci; k++) {
                
                __m256 r0c0 = _mm256_setzero_ps();
                __m256 r0c1 = _mm256_setzero_ps();
                __m256 r0c2 = _mm256_setzero_ps();
                __m256 r0c3 = _mm256_setzero_ps();

                __m256 r1c0 = _mm256_setzero_ps();
                __m256 r1c1 = _mm256_setzero_ps();
                __m256 r1c2 = _mm256_setzero_ps();
                __m256 r1c3 = _mm256_setzero_ps();

                __m256 r2c0 = _mm256_setzero_ps();
                __m256 r2c1 = _mm256_setzero_ps();
                __m256 r2c2 = _mm256_setzero_ps();
                __m256 r2c3 = _mm256_setzero_ps();
                
                int src_col = (j == 0) ? 0 : j - 1;
                float *src0 = i > 0 ? x + ((size_t)k * hi + i - 1) * wi + src_col : NULL;
                float *src1 = x + ((size_t)k * hi + i) * wi + src_col;
                float *src2 = i + 1 < hi ? x + ((size_t)k * hi + i + 1) * wi + src_col : NULL;
                __m256i tail = _mm256_setr_epi32(-1, j == 0 ? 0 : -1, 0, 0, 0, 0, 0, 0);

                float *dst0 = pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 0 * 32;
                float *dst1 = pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 1 * 32;
                float *dst2 = pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 2 * 32;

                if (i == 0) {
                    if (wi - j <= 24) {
                        int n = wi - src_col;
                        __m256i lanes = _mm256_setr_epi32(0, 1, 2, 3, 4, 5, 6, 7);

                        if (n > 0) {
                            r0c0 = _mm256_setzero_ps();
                            r1c0 = _mm256_maskload_ps(src1, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                            if (src2 != NULL) r2c0 = _mm256_maskload_ps(src2, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                        }
                        if (n > 8) {
                            r0c1 = _mm256_setzero_ps();
                            r1c1 = _mm256_maskload_ps(src1 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                            if (src2 != NULL) r2c1 = _mm256_maskload_ps(src2 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                        }
                        if (n > 16) {
                            r0c2 = _mm256_setzero_ps();
                            r1c2 = _mm256_maskload_ps(src1 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                            if (src2 != NULL) r2c2 = _mm256_maskload_ps(src2 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                        }
                        if (n > 24) {
                            r0c3 = _mm256_setzero_ps();
                            r1c3 = _mm256_maskload_ps(src1 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                            if (src2 != NULL) r2c3 = _mm256_maskload_ps(src2 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                        }
                    } else {
                        r0c0 = _mm256_setzero_ps();
                        r0c1 = _mm256_setzero_ps();
                        r0c2 = _mm256_setzero_ps();
                        r0c3 = _mm256_setzero_ps();

                        r1c0 = _mm256_loadu_ps(src1 + 0);
                        r1c1 = _mm256_loadu_ps(src1 + 8);
                        r1c2 = _mm256_loadu_ps(src1 + 16);
                        r1c3 = _mm256_maskload_ps(src1 + 24, tail);

                        if (src2 != NULL) r2c0 = _mm256_loadu_ps(src2 + 0);
                        if (src2 != NULL) r2c1 = _mm256_loadu_ps(src2 + 8);
                        if (src2 != NULL) r2c2 = _mm256_loadu_ps(src2 + 16);
                        if (src2 != NULL) r2c3 = _mm256_maskload_ps(src2 + 24, tail);
                    }
                }
                else if (i == hi - 1) {
                    if (wi - j <= 24) {
                        int n = wi - src_col;
                        __m256i lanes = _mm256_setr_epi32(0, 1, 2, 3, 4, 5, 6, 7);

                        if (n > 0) {
                            r0c0 = _mm256_maskload_ps(src0, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                            r1c0 = _mm256_maskload_ps(src1, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                            r2c0 = _mm256_setzero_ps();
                        }
                        if (n > 8) {
                            r0c1 = _mm256_maskload_ps(src0 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                            r1c1 = _mm256_maskload_ps(src1 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                            r2c1 = _mm256_setzero_ps();
                        }
                        if (n > 16) {
                            r0c2 = _mm256_maskload_ps(src0 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                            r1c2 = _mm256_maskload_ps(src1 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                            r2c2 = _mm256_setzero_ps();
                        }
                        if (n > 24) {
                            r0c3 = _mm256_maskload_ps(src0 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                            r1c3 = _mm256_maskload_ps(src1 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                            r2c3 = _mm256_setzero_ps();
                        }
                    } else {
                        r0c0 = _mm256_loadu_ps(src0 + 0);
                        r0c1 = _mm256_loadu_ps(src0 + 8);
                        r0c2 = _mm256_loadu_ps(src0 + 16);
                        r0c3 = _mm256_maskload_ps(src0 + 24, tail);

                        r1c0 = _mm256_loadu_ps(src1 + 0);
                        r1c1 = _mm256_loadu_ps(src1 + 8);
                        r1c2 = _mm256_loadu_ps(src1 + 16);
                        r1c3 = _mm256_maskload_ps(src1 + 24, tail);

                        r2c0 = _mm256_setzero_ps();
                        r2c1 = _mm256_setzero_ps();
                        r2c2 = _mm256_setzero_ps();
                        r2c3 = _mm256_setzero_ps();
                    }
                } else {
                    if (wi - j <= 24) {
                        int n = wi - src_col;
                        __m256i lanes = _mm256_setr_epi32(0, 1, 2, 3, 4, 5, 6, 7);

                        if (n > 0) {
                            r0c0 = _mm256_maskload_ps(src0, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                            r1c0 = _mm256_maskload_ps(src1, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                            r2c0 = _mm256_maskload_ps(src2, _mm256_cmpgt_epi32(_mm256_set1_epi32(n), lanes));
                        }
                        if (n > 8) {
                            r0c1 = _mm256_maskload_ps(src0 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                            r1c1 = _mm256_maskload_ps(src1 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                            r2c1 = _mm256_maskload_ps(src2 + 8, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 8), lanes));
                        }
                        if (n > 16) {
                            r0c2 = _mm256_maskload_ps(src0 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                            r1c2 = _mm256_maskload_ps(src1 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                            r2c2 = _mm256_maskload_ps(src2 + 16, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 16), lanes));
                        }
                        if (n > 24) {
                            r0c3 = _mm256_maskload_ps(src0 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                            r1c3 = _mm256_maskload_ps(src1 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                            r2c3 = _mm256_maskload_ps(src2 + 24, _mm256_cmpgt_epi32(_mm256_set1_epi32(n - 24), lanes));
                        }
                    } else {
                        r0c0 = _mm256_loadu_ps(src0 + 0);
                        r0c1 = _mm256_loadu_ps(src0 + 8);
                        r0c2 = _mm256_loadu_ps(src0 + 16);
                        r0c3 = _mm256_maskload_ps(src0 + 24, tail);

                        r1c0 = _mm256_loadu_ps(src1 + 0);
                        r1c1 = _mm256_loadu_ps(src1 + 8);
                        r1c2 = _mm256_loadu_ps(src1 + 16);
                        r1c3 = _mm256_maskload_ps(src1 + 24, tail);

                        r2c0 = _mm256_loadu_ps(src2 + 0);
                        r2c1 = _mm256_loadu_ps(src2 + 8);
                        r2c2 = _mm256_loadu_ps(src2 + 16);
                        r2c3 = _mm256_maskload_ps(src2 + 24, tail);
                    }
                }

                if (j == 0) {
                    dst0[0] = 0.0f;
                    _mm256_storeu_ps(dst0 + 1, r0c0);
                    _mm256_storeu_ps(dst0 + 9, r0c1);
                    _mm256_storeu_ps(dst0 + 17, r0c2);
                    dst0[25] = _mm_cvtss_f32(_mm256_castps256_ps128(r0c3));
                    memset(dst0 + 26, 0, 6 * sizeof(float));

                    dst1[0] = 0.0f;
                    _mm256_storeu_ps(dst1 + 1, r1c0);
                    _mm256_storeu_ps(dst1 + 9, r1c1);
                    _mm256_storeu_ps(dst1 + 17, r1c2);
                    dst1[25] = _mm_cvtss_f32(_mm256_castps256_ps128(r1c3));
                    memset(dst1 + 26, 0, 6 * sizeof(float));

                    dst2[0] = 0.0f;
                    _mm256_storeu_ps(dst2 + 1, r2c0);
                    _mm256_storeu_ps(dst2 + 9, r2c1);
                    _mm256_storeu_ps(dst2 + 17, r2c2);
                    dst2[25] = _mm_cvtss_f32(_mm256_castps256_ps128(r2c3));
                    memset(dst2 + 26, 0, 6 * sizeof(float));

                } else {
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 0 * 32 + 0, r0c0);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 0 * 32 + 8, r0c1);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 0 * 32 + 16, r0c2);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 0 * 32 + 24, r0c3);

                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 1 * 32 + 0, r1c0);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 1 * 32 + 8, r1c1);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 1 * 32 + 16, r1c2);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 1 * 32 + 24, r1c3);

                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 2 * 32 + 0, r2c0);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 2 * 32 + 8, r2c1);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 2 * 32 + 16, r2c2);
                    _mm256_storeu_ps(pack_x + count * ((size_t)ci * 3 * 32) + (size_t)k * (3 * 32) + 2 * 32 + 24, r2c3);
                }
            }
            count++;
        }
    }
}

// void conv2d_f32 (
//     float *x, float *y, float *w, float *b, int ni, int wi, int hi, int wo, int ho, int ci, int co, int s, int k
// ) {
//     // stride 1, no bias
    
//     for (int ico = 0; ico < co; ico+=8) {
//         // init 8 * 3 vectors of y to zero
//         __m512 y00 = _mm512_setzero_ps();
//         __m512 y01 = _mm512_setzero_ps();
//         __m512 y02 = _mm512_setzero_ps();
//         __m512 y03 = _mm512_setzero_ps();
//         __m512 y04 = _mm512_setzero_ps();
//         __m512 y05 = _mm512_setzero_ps();
//         __m512 y06 = _mm512_setzero_ps();
//         __m512 y07 = _mm512_setzero_ps();

//         __m512 y10 = _mm512_setzero_ps();
//         __m512 y11 = _mm512_setzero_ps();
//         __m512 y12 = _mm512_setzero_ps();
//         __m512 y13 = _mm512_setzero_ps();
//         __m512 y14 = _mm512_setzero_ps();
//         __m512 y15 = _mm512_setzero_ps();
//         __m512 y16 = _mm512_setzero_ps();
//         __m512 y17 = _mm512_setzero_ps();

//         __m512 y20 = _mm512_setzero_ps();
//         __m512 y21 = _mm512_setzero_ps();
//         __m512 y22 = _mm512_setzero_ps();
//         __m512 y23 = _mm512_setzero_ps();
//         __m512 y24 = _mm512_setzero_ps();
//         __m512 y25 = _mm512_setzero_ps();
//         __m512 y26 = _mm512_setzero_ps();
//         __m512 y27 = _mm512_setzero_ps();
//         for (int ici = 0; ici < ci; ici++) {
//             for (int ik = 0; ik < k; ik++) {
//                 for (int jk = 0; jk < k; jk++) {

//                     // 3 vectors of a
//                     // TODO: X needs packing s.t. 16 contiguous elements can be loaded?
//                     // maybe dim should be x last, e.g. (ci, hi, wi)
//                     // then index based on ((ici * (hi * wi)) + ((ik) * hi + wi + 0/1/2 * 16))
//                     // TODO: what to do with N?
//                     __m512 x0 = _mm512_loadu_ps(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + jk + 0 * 16);
//                     __m512 x1 = _mm512_loadu_ps(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + jk + 1 * 16);
//                     __m512 x2 = _mm512_loadu_ps(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + jk + 2 * 16);

//                     // 8 channels of w
//                     __m512 w0 = _mm512_broadcastss_ps(_mm_load_ss(w + ((ico + 0) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk)));
//                     y00 = _mm512_fmadd_ps(x0, w0, y00);
//                     y10 = _mm512_fmadd_ps(x1, w0, y10);
//                     y20 = _mm512_fmadd_ps(x2, w0, y20);
//                     __m512 w1 = _mm512_broadcastss_ps(_mm_load_ss(w + ((ico + 1) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk)));
//                     y01 = _mm512_fmadd_ps(x0, w1, y01);
//                     y11 = _mm512_fmadd_ps(x1, w1, y11);
//                     y21 = _mm512_fmadd_ps(x2, w1, y21);

//                     // FMA
//                     __m512 w2 = _mm512_broadcastss_ps(_mm_load_ss(w + ((ico + 2) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk)));
//                     y02 = _mm512_fmadd_ps(x0, w2, y02);
//                     y12 = _mm512_fmadd_ps(x1, w2, y12);
//                     y22 = _mm512_fmadd_ps(x2, w2, y22);
//                     __m512 w3 = _mm512_broadcastss_ps(_mm_load_ss(w + ((ico + 3) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk)));
//                     y03 = _mm512_fmadd_ps(x0, w3, y03);
//                     y13 = _mm512_fmadd_ps(x1, w3, y13);
//                     y23 = _mm512_fmadd_ps(x2, w3, y23);

//                     __m512 w4 = _mm512_broadcastss_ps(_mm_load_ss(w + ((ico + 4) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk)));
//                     y04 = _mm512_fmadd_ps(x0, w4, y04);
//                     y14 = _mm512_fmadd_ps(x1, w4, y14);
//                     y24 = _mm512_fmadd_ps(x2, w4, y24);
//                     __m512 w5 = _mm512_broadcastss_ps(_mm_load_ss(w + ((ico + 5) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk)));
//                     y05 = _mm512_fmadd_ps(x0, w5, y05);
//                     y15 = _mm512_fmadd_ps(x1, w5, y15);
//                     y25 = _mm512_fmadd_ps(x2, w5, y25);

//                     __m512 w6 = _mm512_broadcastss_ps(_mm_load_ss(w + ((ico + 6) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk)));
//                     y06 = _mm512_fmadd_ps(x0, w6, y06);
//                     y16 = _mm512_fmadd_ps(x1, w6, y16);
//                     y26 = _mm512_fmadd_ps(x2, w6, y26);
//                     __m512 w7 = _mm512_broadcastss_ps(_mm_load_ss(w + ((ico + 7) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk)));
//                     y07 = _mm512_fmadd_ps(x0, w7, y07);
//                     y17 = _mm512_fmadd_ps(x1, w7, y17);
//                     y27 = _mm512_fmadd_ps(x2, w7, y27);
//                 }
//             }
//         }
//         // store
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 0) * (wo * ho)) + 0 * 16, y00); // what to do with N?
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 1) * (wo * ho)) + 0 * 16, y01);
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 2) * (wo * ho)) + 0 * 16, y02);
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 3) * (wo * ho)) + 0 * 16, y03);
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 4) * (wo * ho)) + 0 * 16, y04);
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 5) * (wo * ho)) + 0 * 16, y05);
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 6) * (wo * ho)) + 0 * 16, y06);
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 7) * (wo * ho)) + 0 * 16, y07);

//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 0) * (wo * ho)) + 1 * 16, y10);
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 1) * (wo * ho)) + 1 * 16, y11);
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 2) * (wo * ho)) + 1 * 16, y12);
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 3) * (wo * ho)) + 1 * 16, y13);
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 4) * (wo * ho)) + 1 * 16, y14);
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 5) * (wo * ho)) + 1 * 16, y15);
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 6) * (wo * ho)) + 1 * 16, y16);
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 7) * (wo * ho)) + 1 * 16, y17);

//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 0) * (wo * ho)) + 2 * 16, y20);
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 1) * (wo * ho)) + 2 * 16, y21);
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 2) * (wo * ho)) + 2 * 16, y22);
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 3) * (wo * ho)) + 2 * 16, y23);
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 4) * (wo * ho)) + 2 * 16, y24);
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 5) * (wo * ho)) + 2 * 16, y25);
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 6) * (wo * ho)) + 2 * 16, y26);
//         _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 7) * (wo * ho)) + 2 * 16, y27);
//     }
// }

