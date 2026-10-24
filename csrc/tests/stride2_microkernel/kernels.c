#include <immintrin.h>
static inline __m256 load_even(const float *p) {
    __m256 a=_mm256_loadu_ps(p), b=_mm256_loadu_ps(p+8);
    __m256 v=_mm256_shuffle_ps(a,b,_MM_SHUFFLE(2,0,2,0));
    return _mm256_permutevar8x32_ps(v,_mm256_setr_epi32(0,1,4,5,2,3,6,7));
}
#include <immintrin.h>
#include <stddef.h>
void stride1 (
    float *x, float *y, float *w, float *b, int ni, int wi, int hi, int wo, int ho, int ci, int co, int s, int unused_k
) {
    const int k=3; // no bias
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
#include <immintrin.h>
#include <stddef.h>
void stride2_packed (
    float *x, float *y, float *w, float *b, int ni, int wi, int hi, int wo, int ho, int ci, int co, int s, int unused_k
) {
    const int k=3; // no bias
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
                    __m256 x0 = _mm256_loadu_ps(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + (jk == 1 ? 32 : jk / 2) + 0 * 8);
                    __m256 x1 = _mm256_loadu_ps(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + (jk == 1 ? 32 : jk / 2) + 1 * 8);
                    __m256 x2 = _mm256_loadu_ps(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + (jk == 1 ? 32 : jk / 2) + 2 * 8);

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
#include <immintrin.h>
#include <stddef.h>
void stride2_direct (
    float *x, float *y, float *w, float *b, int ni, int wi, int hi, int wo, int ho, int ci, int co, int s, int unused_k
) {
    const int k=3; // no bias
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
                    __m256 x0 = load_even(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + jk + 0 * 16);
                    __m256 x1 = load_even(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + jk + 1 * 16);
                    __m256 x2 = load_even(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + jk + 2 * 16);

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
