#include <immintrin.h>
void conv2d_f32 (
    float *x, float *y, float *w, float *b, int ni, int wi, int hi, int wo, int ho, int ci, int co, int s, int unused_k
) {
    const int k=3;
    // stride 1, no bias
    
    for (int ico = 0; ico < co; ico+=8) {
        // init 8 * 3 vectors of y to zero
        __m512 y00 = _mm512_setzero_ps();
        __m512 y01 = _mm512_setzero_ps();
        __m512 y02 = _mm512_setzero_ps();
        __m512 y03 = _mm512_setzero_ps();
        __m512 y04 = _mm512_setzero_ps();
        __m512 y05 = _mm512_setzero_ps();
        __m512 y06 = _mm512_setzero_ps();
        __m512 y07 = _mm512_setzero_ps();

        __m512 y10 = _mm512_setzero_ps();
        __m512 y11 = _mm512_setzero_ps();
        __m512 y12 = _mm512_setzero_ps();
        __m512 y13 = _mm512_setzero_ps();
        __m512 y14 = _mm512_setzero_ps();
        __m512 y15 = _mm512_setzero_ps();
        __m512 y16 = _mm512_setzero_ps();
        __m512 y17 = _mm512_setzero_ps();

        __m512 y20 = _mm512_setzero_ps();
        __m512 y21 = _mm512_setzero_ps();
        __m512 y22 = _mm512_setzero_ps();
        __m512 y23 = _mm512_setzero_ps();
        __m512 y24 = _mm512_setzero_ps();
        __m512 y25 = _mm512_setzero_ps();
        __m512 y26 = _mm512_setzero_ps();
        __m512 y27 = _mm512_setzero_ps();
        for (int ici = 0; ici < ci; ici++) {
            #pragma GCC unroll 3
            for (int ik = 0; ik < k; ik++) {
                #pragma GCC unroll 3
                for (int jk = 0; jk < k; jk++) {

                    // 3 vectors of a
                    // TODO: X needs packing s.t. 16 contiguous elements can be loaded?
                    // maybe dim should be x last, e.g. (ci, hi, wi)
                    // then index based on ((ici * (hi * wi)) + ((ik) * hi + wi + 0/1/2 * 16))
                    // TODO: what to do with N?
                    __m512 x0 = _mm512_loadu_ps(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + jk + 0 * 16);
                    __m512 x1 = _mm512_loadu_ps(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + jk + 1 * 16);
                    __m512 x2 = _mm512_loadu_ps(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + jk + 2 * 16);

                    // 8 channels of w
                    __m512 w0 = _mm512_broadcastss_ps(_mm_load_ss(w + ((ico + 0) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk)));
                    y00 = _mm512_fmadd_ps(x0, w0, y00);
                    y10 = _mm512_fmadd_ps(x1, w0, y10);
                    y20 = _mm512_fmadd_ps(x2, w0, y20);
                    __m512 w1 = _mm512_broadcastss_ps(_mm_load_ss(w + ((ico + 1) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk)));
                    y01 = _mm512_fmadd_ps(x0, w1, y01);
                    y11 = _mm512_fmadd_ps(x1, w1, y11);
                    y21 = _mm512_fmadd_ps(x2, w1, y21);

                    // FMA
                    __m512 w2 = _mm512_broadcastss_ps(_mm_load_ss(w + ((ico + 2) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk)));
                    y02 = _mm512_fmadd_ps(x0, w2, y02);
                    y12 = _mm512_fmadd_ps(x1, w2, y12);
                    y22 = _mm512_fmadd_ps(x2, w2, y22);
                    __m512 w3 = _mm512_broadcastss_ps(_mm_load_ss(w + ((ico + 3) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk)));
                    y03 = _mm512_fmadd_ps(x0, w3, y03);
                    y13 = _mm512_fmadd_ps(x1, w3, y13);
                    y23 = _mm512_fmadd_ps(x2, w3, y23);

                    __m512 w4 = _mm512_broadcastss_ps(_mm_load_ss(w + ((ico + 4) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk)));
                    y04 = _mm512_fmadd_ps(x0, w4, y04);
                    y14 = _mm512_fmadd_ps(x1, w4, y14);
                    y24 = _mm512_fmadd_ps(x2, w4, y24);
                    __m512 w5 = _mm512_broadcastss_ps(_mm_load_ss(w + ((ico + 5) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk)));
                    y05 = _mm512_fmadd_ps(x0, w5, y05);
                    y15 = _mm512_fmadd_ps(x1, w5, y15);
                    y25 = _mm512_fmadd_ps(x2, w5, y25);

                    __m512 w6 = _mm512_broadcastss_ps(_mm_load_ss(w + ((ico + 6) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk)));
                    y06 = _mm512_fmadd_ps(x0, w6, y06);
                    y16 = _mm512_fmadd_ps(x1, w6, y16);
                    y26 = _mm512_fmadd_ps(x2, w6, y26);
                    __m512 w7 = _mm512_broadcastss_ps(_mm_load_ss(w + ((ico + 7) * (ci * k * k)) + (ici * (k * k)) +(ik * k) + (jk)));
                    y07 = _mm512_fmadd_ps(x0, w7, y07);
                    y17 = _mm512_fmadd_ps(x1, w7, y17);
                    y27 = _mm512_fmadd_ps(x2, w7, y27);
                }
            }
        }
        // store
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 0) * (wo * ho)) + 0 * 16, y00); // what to do with N?
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 1) * (wo * ho)) + 0 * 16, y01);
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 2) * (wo * ho)) + 0 * 16, y02);
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 3) * (wo * ho)) + 0 * 16, y03);
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 4) * (wo * ho)) + 0 * 16, y04);
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 5) * (wo * ho)) + 0 * 16, y05);
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 6) * (wo * ho)) + 0 * 16, y06);
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 7) * (wo * ho)) + 0 * 16, y07);

        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 0) * (wo * ho)) + 1 * 16, y10);
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 1) * (wo * ho)) + 1 * 16, y11);
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 2) * (wo * ho)) + 1 * 16, y12);
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 3) * (wo * ho)) + 1 * 16, y13);
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 4) * (wo * ho)) + 1 * 16, y14);
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 5) * (wo * ho)) + 1 * 16, y15);
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 6) * (wo * ho)) + 1 * 16, y16);
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 7) * (wo * ho)) + 1 * 16, y17);

        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 0) * (wo * ho)) + 2 * 16, y20);
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 1) * (wo * ho)) + 2 * 16, y21);
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 2) * (wo * ho)) + 2 * 16, y22);
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 3) * (wo * ho)) + 2 * 16, y23);
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 4) * (wo * ho)) + 2 * 16, y24);
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 5) * (wo * ho)) + 2 * 16, y25);
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 6) * (wo * ho)) + 2 * 16, y26);
        _mm512_storeu_ps(y + ni * (co * ho * wo) + ((ico + 7) * (wo * ho)) + 2 * 16, y27);
    }
}

