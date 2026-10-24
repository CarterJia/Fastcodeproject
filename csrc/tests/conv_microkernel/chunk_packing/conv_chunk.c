/* Experimental channel blocking; original NCHW/OIHW layouts, no packing. */
/* Experimental stride-1, no-bias tile: first row, 24 columns, co multiple of 4.
 * Compile-time filter bounds; dispatcher cost included in benchmarks.
 * k=1 loops have one iteration and are eliminated by the compiler. */
#include <immintrin.h>
#include <stdlib.h>
static __attribute__((noinline)) void tile_k3 (
    float *x, float *y, float *w, float *b, int ni, int wi, int hi, int wo, int ho, int ci, int co, int s, int unused_k
) {
    const int k=3; // explicitly specialized benchmark variant
    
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
        for (int ik = 0; ik < k; ik++) {
                #pragma GCC unroll 3
        for (int jk = 0; jk < k; jk++) {

                    // 3 vectors of a
                    // TODO: X needs packing s.t. 16 contiguous elements can be loaded?
                    // maybe dim should be x last, e.g. (ci, hi, wi)
                    // then index based on ((ici * (hi * wi)) + ((ik) * hi + wi + 0/1/2 * 16))
                    // TODO: what to do with N?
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
        _mm256_storeu_ps(y + ni * (co * ho * wo) + ((ico + 0) * (wo * ho)) + 0 * 8, y00); // what to do with N?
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


static __attribute__((noinline)) void tile_k1 (
    float *x, float *y, float *w, float *b, int ni, int wi, int hi, int wo, int ho, int ci, int co, int s, int unused_k
) {
    const int k=1; // explicitly specialized benchmark variant
    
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
        for (int ik = 0; ik < k; ik++) {
                #pragma GCC unroll 3
        for (int jk = 0; jk < k; jk++) {

                    // 3 vectors of a
                    // TODO: X needs packing s.t. 16 contiguous elements can be loaded?
                    // maybe dim should be x last, e.g. (ci, hi, wi)
                    // then index based on ((ici * (hi * wi)) + ((ik) * hi + wi + 0/1/2 * 16))
                    // TODO: what to do with N?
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
        _mm256_storeu_ps(y + ni * (co * ho * wo) + ((ico + 0) * (wo * ho)) + 0 * 8, y00); // what to do with N?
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



void baseline(float *x,float *y,float *w,float *b,int ni,int wi,int hi,int wo,int ho,int ci,int co,int s,int k) {
    if(k==3) tile_k3(x,y,w,b,ni,wi,hi,wo,ho,ci,co,s,k);
    else if(k==1) tile_k1(x,y,w,b,ni,wi,hi,wo,ho,ci,co,s,k);
    else abort();
}
/* Experimental stride-1, no-bias tile: first row, 24 columns, co multiple of 4.
 * Compile-time filter bounds; dispatcher cost included in benchmarks.
 * k=1 loops have one iteration and are eliminated by the compiler. */
#include <immintrin.h>
#include <stdlib.h>
static __attribute__((noinline)) void block_k3 (
    float *x, float *y, float *w, float *b, int ni, int wi, int hi, int wo, int ho, int ci, int co, int s, int unused_k, int begin, int end, int oc
) {
    const int k=3; // explicitly specialized benchmark variant
    
    #pragma GCC unroll 1
        for (int ico = oc; ico < oc+4; ico+=4) {
        // init 3 * 4 vectors of y to zero
        __m256 y00 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+0)*(wo*ho) + 0*8) : _mm256_setzero_ps();
        __m256 y01 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+1)*(wo*ho) + 0*8) : _mm256_setzero_ps();
        __m256 y02 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+2)*(wo*ho) + 0*8) : _mm256_setzero_ps();
        __m256 y03 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+3)*(wo*ho) + 0*8) : _mm256_setzero_ps();

        __m256 y10 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+0)*(wo*ho) + 1*8) : _mm256_setzero_ps();
        __m256 y11 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+1)*(wo*ho) + 1*8) : _mm256_setzero_ps();
        __m256 y12 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+2)*(wo*ho) + 1*8) : _mm256_setzero_ps();
        __m256 y13 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+3)*(wo*ho) + 1*8) : _mm256_setzero_ps();

        __m256 y20 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+0)*(wo*ho) + 2*8) : _mm256_setzero_ps();
        __m256 y21 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+1)*(wo*ho) + 2*8) : _mm256_setzero_ps();
        __m256 y22 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+2)*(wo*ho) + 2*8) : _mm256_setzero_ps();
        __m256 y23 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+3)*(wo*ho) + 2*8) : _mm256_setzero_ps();

        #pragma GCC unroll 1
        for (int ici = begin; ici < end; ici++) {
            #pragma GCC unroll 3
        for (int ik = 0; ik < k; ik++) {
                #pragma GCC unroll 3
        for (int jk = 0; jk < k; jk++) {

                    // 3 vectors of a
                    // TODO: X needs packing s.t. 16 contiguous elements can be loaded?
                    // maybe dim should be x last, e.g. (ci, hi, wi)
                    // then index based on ((ici * (hi * wi)) + ((ik) * hi + wi + 0/1/2 * 16))
                    // TODO: what to do with N?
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
        _mm256_storeu_ps(y + ni * (co * ho * wo) + ((ico + 0) * (wo * ho)) + 0 * 8, y00); // what to do with N?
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


static __attribute__((noinline)) void block_k1 (
    float *x, float *y, float *w, float *b, int ni, int wi, int hi, int wo, int ho, int ci, int co, int s, int unused_k, int begin, int end, int oc
) {
    const int k=1; // explicitly specialized benchmark variant
    
    #pragma GCC unroll 1
        for (int ico = oc; ico < oc+4; ico+=4) {
        // init 3 * 4 vectors of y to zero
        __m256 y00 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+0)*(wo*ho) + 0*8) : _mm256_setzero_ps();
        __m256 y01 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+1)*(wo*ho) + 0*8) : _mm256_setzero_ps();
        __m256 y02 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+2)*(wo*ho) + 0*8) : _mm256_setzero_ps();
        __m256 y03 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+3)*(wo*ho) + 0*8) : _mm256_setzero_ps();

        __m256 y10 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+0)*(wo*ho) + 1*8) : _mm256_setzero_ps();
        __m256 y11 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+1)*(wo*ho) + 1*8) : _mm256_setzero_ps();
        __m256 y12 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+2)*(wo*ho) + 1*8) : _mm256_setzero_ps();
        __m256 y13 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+3)*(wo*ho) + 1*8) : _mm256_setzero_ps();

        __m256 y20 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+0)*(wo*ho) + 2*8) : _mm256_setzero_ps();
        __m256 y21 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+1)*(wo*ho) + 2*8) : _mm256_setzero_ps();
        __m256 y22 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+2)*(wo*ho) + 2*8) : _mm256_setzero_ps();
        __m256 y23 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+3)*(wo*ho) + 2*8) : _mm256_setzero_ps();

        #pragma GCC unroll 1
        for (int ici = begin; ici < end; ici++) {
            #pragma GCC unroll 3
        for (int ik = 0; ik < k; ik++) {
                #pragma GCC unroll 3
        for (int jk = 0; jk < k; jk++) {

                    // 3 vectors of a
                    // TODO: X needs packing s.t. 16 contiguous elements can be loaded?
                    // maybe dim should be x last, e.g. (ci, hi, wi)
                    // then index based on ((ici * (hi * wi)) + ((ik) * hi + wi + 0/1/2 * 16))
                    // TODO: what to do with N?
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
        _mm256_storeu_ps(y + ni * (co * ho * wo) + ((ico + 0) * (wo * ho)) + 0 * 8, y00); // what to do with N?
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




int block_channels=0;
void regular_dispatch(float *x,float *y,float *w,float *b,int ni,int wi,int hi,int wo,int ho,int ci,int co,int s,int k) {
 if(!block_channels) { baseline(x,y,w,b,ni,wi,hi,wo,ho,ci,co,s,k); return; }
 for(int begin=0;begin<ci;begin+=block_channels) {
  int end=begin+block_channels; if(end>ci) end=ci;
  for(int oc=0;oc<co;oc+=4) {
   if(k==3) block_k3(x,y,w,b,ni,wi,hi,wo,ho,ci,co,s,k,begin,end,oc);
   else if(k==1) block_k1(x,y,w,b,ni,wi,hi,wo,ho,ci,co,s,k,begin,end,oc);
   else abort();
  }
 }
}

int packed_layout=0;
float *input_halo=NULL;
static __attribute__((noinline)) void chunk_k3 (
    float *x, float *y, float *w, float *b, int ni, int wi, int hi, int wo, int ho, int ci, int co, int s, int unused_k, int begin, int end, int oc
) {
    const int k=3; // explicitly specialized benchmark variant
    
    #pragma GCC unroll 1
        for (int ico = oc; ico < oc+4; ico+=4) {
        // init 3 * 4 vectors of y to zero
        __m256 y00 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+0)*(wo*ho) + 0*8) : _mm256_setzero_ps();
        __m256 y01 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+1)*(wo*ho) + 0*8) : _mm256_setzero_ps();
        __m256 y02 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+2)*(wo*ho) + 0*8) : _mm256_setzero_ps();
        __m256 y03 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+3)*(wo*ho) + 0*8) : _mm256_setzero_ps();

        __m256 y10 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+0)*(wo*ho) + 1*8) : _mm256_setzero_ps();
        __m256 y11 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+1)*(wo*ho) + 1*8) : _mm256_setzero_ps();
        __m256 y12 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+2)*(wo*ho) + 1*8) : _mm256_setzero_ps();
        __m256 y13 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+3)*(wo*ho) + 1*8) : _mm256_setzero_ps();

        __m256 y20 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+0)*(wo*ho) + 2*8) : _mm256_setzero_ps();
        __m256 y21 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+1)*(wo*ho) + 2*8) : _mm256_setzero_ps();
        __m256 y22 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+2)*(wo*ho) + 2*8) : _mm256_setzero_ps();
        __m256 y23 = begin ? _mm256_loadu_ps(y + ni*(co*ho*wo) + (ico+3)*(wo*ho) + 2*8) : _mm256_setzero_ps();

        #pragma GCC unroll 1
        for (int ici = begin; ici < end; ici++) {
            #pragma GCC unroll 3
        for (int ik = 0; ik < k; ik++) {
                #pragma GCC unroll 3
        for (int jk = 0; jk < k; jk++) {

                    // 3 vectors of a
                    // TODO: X needs packing s.t. 16 contiguous elements can be loaded?
                    // maybe dim should be x last, e.g. (ci, hi, wi)
                    // then index based on ((ici * (hi * wi)) + ((ik) * hi + wi + 0/1/2 * 16))
                    // TODO: what to do with N?
                    __m256 x0 = _mm256_loadu_ps(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + jk + 0 * 8);
                    __m256 x1 = _mm256_loadu_ps(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + jk + 1 * 8);
                    __m256 x2 = _mm256_loadu_ps(x + ni * (ci * hi * wi) + (ici * (hi * wi)) + ik * wi + jk + 2 * 8);
                    const float *edge = input_halo + ((ni*ci + ici)*3 + ik)*2;
                    if(jk==1) x2 = _mm256_blend_ps(x2, _mm256_broadcast_ss(edge), 0x80);
                    if(jk==2) {
                        __m128i pair = _mm_loadl_epi64((const __m128i*)edge);
                        __m256 pair8 = _mm256_castsi256_ps(_mm256_broadcastq_epi64(pair));
                        x2 = _mm256_blend_ps(x2, pair8, 0xc0);
                    }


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
        _mm256_storeu_ps(y + ni * (co * ho * wo) + ((ico + 0) * (wo * ho)) + 0 * 8, y00); // what to do with N?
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



void conv2d_f32_avx256(float *x,float *y,float *w,float *b,int ni,int wi,int hi,int wo,int ho,int ci,int co,int stride,int k) {
 if(packed_layout!=3) { regular_dispatch(x,y,w,b,ni,wi,hi,wo,ho,ci,co,stride,k); return; }
 if(k!=3 || wi!=24 || hi!=3) abort();
 int step=block_channels ? block_channels : ci;
 for(int begin=0;begin<ci;begin+=step) {
  int end=begin+step; if(end>ci) end=ci;
  for(int oc=0;oc<co;oc+=4)
   chunk_k3(x,y,w,b,ni,wi,hi,wo,ho,ci,co,stride,k,begin,end,oc);
 }
}
