#include <immintrin.h>
#include <stddef.h>
void tile_k3 (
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
