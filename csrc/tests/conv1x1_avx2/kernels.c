#include "kernels.h"
#include <immintrin.h>
#include <math.h>
#include <stdint.h>

/* Fixed tiles are deliberately visible in target assembly. All output-channel
 * operations below are explicit; only the Cin reduction remains a loop. */

/* Vanilla 4 output channels x 24 spatial positions; original NCHW/OIHW. */
__attribute__((noinline))
void conv1x1_tile_4x24(const float *restrict x, const float *restrict weights,
                       float *restrict y, size_t cin, size_t spatial) {
    __m256 acc0A = _mm256_setzero_ps();
    __m256 acc0B = _mm256_setzero_ps();
    __m256 acc0C = _mm256_setzero_ps();
    __m256 acc1A = _mm256_setzero_ps();
    __m256 acc1B = _mm256_setzero_ps();
    __m256 acc1C = _mm256_setzero_ps();
    __m256 acc2A = _mm256_setzero_ps();
    __m256 acc2B = _mm256_setzero_ps();
    __m256 acc2C = _mm256_setzero_ps();
    __m256 acc3A = _mm256_setzero_ps();
    __m256 acc3B = _mm256_setzero_ps();
    __m256 acc3C = _mm256_setzero_ps();
    const float *w0 = weights + 0 * cin;
    const float *w1 = weights + 1 * cin;
    const float *w2 = weights + 2 * cin;
    const float *w3 = weights + 3 * cin;
    for (size_t ic = 0; ic < cin; ++ic) {
        __m256 xA = _mm256_loadu_ps(x + ic * spatial + 0);
        __m256 xB = _mm256_loadu_ps(x + ic * spatial + 8);
        __m256 xC = _mm256_loadu_ps(x + ic * spatial + 16);
        __m256 w;
        w = _mm256_broadcast_ss(w0 + ic);
        acc0A = _mm256_fmadd_ps(xA, w, acc0A);
        acc0B = _mm256_fmadd_ps(xB, w, acc0B);
        acc0C = _mm256_fmadd_ps(xC, w, acc0C);
        w = _mm256_broadcast_ss(w1 + ic);
        acc1A = _mm256_fmadd_ps(xA, w, acc1A);
        acc1B = _mm256_fmadd_ps(xB, w, acc1B);
        acc1C = _mm256_fmadd_ps(xC, w, acc1C);
        w = _mm256_broadcast_ss(w2 + ic);
        acc2A = _mm256_fmadd_ps(xA, w, acc2A);
        acc2B = _mm256_fmadd_ps(xB, w, acc2B);
        acc2C = _mm256_fmadd_ps(xC, w, acc2C);
        w = _mm256_broadcast_ss(w3 + ic);
        acc3A = _mm256_fmadd_ps(xA, w, acc3A);
        acc3B = _mm256_fmadd_ps(xB, w, acc3B);
        acc3C = _mm256_fmadd_ps(xC, w, acc3C);
    }
    _mm256_storeu_ps(y + 0 * spatial + 0, acc0A);
    _mm256_storeu_ps(y + 0 * spatial + 8, acc0B);
    _mm256_storeu_ps(y + 0 * spatial + 16, acc0C);
    _mm256_storeu_ps(y + 1 * spatial + 0, acc1A);
    _mm256_storeu_ps(y + 1 * spatial + 8, acc1B);
    _mm256_storeu_ps(y + 1 * spatial + 16, acc1C);
    _mm256_storeu_ps(y + 2 * spatial + 0, acc2A);
    _mm256_storeu_ps(y + 2 * spatial + 8, acc2B);
    _mm256_storeu_ps(y + 2 * spatial + 16, acc2C);
    _mm256_storeu_ps(y + 3 * spatial + 0, acc3A);
    _mm256_storeu_ps(y + 3 * spatial + 8, acc3B);
    _mm256_storeu_ps(y + 3 * spatial + 16, acc3C);
}

/* Tile panels: packed_x[ic][p], packed_w[ic][oc]. Packing is not timed. */
__attribute__((noinline))
void conv1x1_pack_input_24(const float *restrict x, float *restrict packed,
                         size_t cin, size_t source_stride) {
    for (size_t ic = 0; ic < cin; ++ic) {
        __m256 a = _mm256_loadu_ps(x + ic * source_stride);
        __m256 b = _mm256_loadu_ps(x + ic * source_stride + 8);
        __m256 c = _mm256_loadu_ps(x + ic * source_stride + 16);
        _mm256_storeu_ps(packed + ic * 24, a);
        _mm256_storeu_ps(packed + ic * 24 + 8, b);
        _mm256_storeu_ps(packed + ic * 24 + 16, c);
    }
}

__attribute__((noinline))
void conv1x1_pack_weights_4(const float *restrict weights, float *restrict packed,
                          size_t cin) {
    for (size_t ic = 0; ic < cin; ++ic)
        for (size_t oc = 0; oc < 4; ++oc)
            packed[ic * 4 + oc] = weights[oc * cin + ic];
}

/* Compact [cin][24] input, [cin][4] weights; NCHW output pitch. */
__attribute__((noinline))
void conv1x1_tile_4x24_both_packed(const float *restrict x, const float *restrict weights,
                       float *restrict y, size_t cin, size_t spatial) {
    __m256 acc0A = _mm256_setzero_ps();
    __m256 acc0B = _mm256_setzero_ps();
    __m256 acc0C = _mm256_setzero_ps();
    __m256 acc1A = _mm256_setzero_ps();
    __m256 acc1B = _mm256_setzero_ps();
    __m256 acc1C = _mm256_setzero_ps();
    __m256 acc2A = _mm256_setzero_ps();
    __m256 acc2B = _mm256_setzero_ps();
    __m256 acc2C = _mm256_setzero_ps();
    __m256 acc3A = _mm256_setzero_ps();
    __m256 acc3B = _mm256_setzero_ps();
    __m256 acc3C = _mm256_setzero_ps();
    for (size_t ic = 0; ic < cin; ++ic) {
        __m256 xA = _mm256_loadu_ps(x + ic * 24 + 0);
        __m256 xB = _mm256_loadu_ps(x + ic * 24 + 8);
        __m256 xC = _mm256_loadu_ps(x + ic * 24 + 16);
        __m256 w;
        w = _mm256_broadcast_ss(weights + ic * 4 + 0);
        acc0A = _mm256_fmadd_ps(xA, w, acc0A);
        acc0B = _mm256_fmadd_ps(xB, w, acc0B);
        acc0C = _mm256_fmadd_ps(xC, w, acc0C);
        w = _mm256_broadcast_ss(weights + ic * 4 + 1);
        acc1A = _mm256_fmadd_ps(xA, w, acc1A);
        acc1B = _mm256_fmadd_ps(xB, w, acc1B);
        acc1C = _mm256_fmadd_ps(xC, w, acc1C);
        w = _mm256_broadcast_ss(weights + ic * 4 + 2);
        acc2A = _mm256_fmadd_ps(xA, w, acc2A);
        acc2B = _mm256_fmadd_ps(xB, w, acc2B);
        acc2C = _mm256_fmadd_ps(xC, w, acc2C);
        w = _mm256_broadcast_ss(weights + ic * 4 + 3);
        acc3A = _mm256_fmadd_ps(xA, w, acc3A);
        acc3B = _mm256_fmadd_ps(xB, w, acc3B);
        acc3C = _mm256_fmadd_ps(xC, w, acc3C);
    }
    _mm256_storeu_ps(y + 0 * spatial + 0, acc0A);
    _mm256_storeu_ps(y + 0 * spatial + 8, acc0B);
    _mm256_storeu_ps(y + 0 * spatial + 16, acc0C);
    _mm256_storeu_ps(y + 1 * spatial + 0, acc1A);
    _mm256_storeu_ps(y + 1 * spatial + 8, acc1B);
    _mm256_storeu_ps(y + 1 * spatial + 16, acc1C);
    _mm256_storeu_ps(y + 2 * spatial + 0, acc2A);
    _mm256_storeu_ps(y + 2 * spatial + 8, acc2B);
    _mm256_storeu_ps(y + 2 * spatial + 16, acc2C);
    _mm256_storeu_ps(y + 3 * spatial + 0, acc3A);
    _mm256_storeu_ps(y + 3 * spatial + 8, acc3B);
    _mm256_storeu_ps(y + 3 * spatial + 16, acc3C);
}

__attribute__((noinline))
void conv1x1_tile_5x16(const float *restrict x, const float *restrict weights,
                       float *restrict y, size_t cin, size_t spatial) {
    __m256 acc0A = _mm256_setzero_ps();
    __m256 acc0B = _mm256_setzero_ps();
    __m256 acc1A = _mm256_setzero_ps();
    __m256 acc1B = _mm256_setzero_ps();
    __m256 acc2A = _mm256_setzero_ps();
    __m256 acc2B = _mm256_setzero_ps();
    __m256 acc3A = _mm256_setzero_ps();
    __m256 acc3B = _mm256_setzero_ps();
    __m256 acc4A = _mm256_setzero_ps();
    __m256 acc4B = _mm256_setzero_ps();
    const float *w0 = weights + 0 * cin;
    const float *w1 = weights + 1 * cin;
    const float *w2 = weights + 2 * cin;
    const float *w3 = weights + 3 * cin;
    const float *w4 = weights + 4 * cin;
    for (size_t ic = 0; ic < cin; ++ic) {
        __m256 xA = _mm256_loadu_ps(x + ic * spatial);
        __m256 xB = _mm256_loadu_ps(x + ic * spatial + 8);
        __m256 w;
        w = _mm256_broadcast_ss(w0 + ic);
        acc0A = _mm256_fmadd_ps(xA, w, acc0A);
        acc0B = _mm256_fmadd_ps(xB, w, acc0B);
        w = _mm256_broadcast_ss(w1 + ic);
        acc1A = _mm256_fmadd_ps(xA, w, acc1A);
        acc1B = _mm256_fmadd_ps(xB, w, acc1B);
        w = _mm256_broadcast_ss(w2 + ic);
        acc2A = _mm256_fmadd_ps(xA, w, acc2A);
        acc2B = _mm256_fmadd_ps(xB, w, acc2B);
        w = _mm256_broadcast_ss(w3 + ic);
        acc3A = _mm256_fmadd_ps(xA, w, acc3A);
        acc3B = _mm256_fmadd_ps(xB, w, acc3B);
        w = _mm256_broadcast_ss(w4 + ic);
        acc4A = _mm256_fmadd_ps(xA, w, acc4A);
        acc4B = _mm256_fmadd_ps(xB, w, acc4B);
    }
    _mm256_storeu_ps(y + 0 * spatial, acc0A);
    _mm256_storeu_ps(y + 0 * spatial + 8, acc0B);
    _mm256_storeu_ps(y + 1 * spatial, acc1A);
    _mm256_storeu_ps(y + 1 * spatial + 8, acc1B);
    _mm256_storeu_ps(y + 2 * spatial, acc2A);
    _mm256_storeu_ps(y + 2 * spatial + 8, acc2B);
    _mm256_storeu_ps(y + 3 * spatial, acc3A);
    _mm256_storeu_ps(y + 3 * spatial + 8, acc3B);
    _mm256_storeu_ps(y + 4 * spatial, acc4A);
    _mm256_storeu_ps(y + 4 * spatial + 8, acc4B);
}

__attribute__((noinline))
void conv1x1_tile_6x16(const float *restrict x, const float *restrict weights,
                       float *restrict y, size_t cin, size_t spatial) {
    __m256 acc0A = _mm256_setzero_ps();
    __m256 acc0B = _mm256_setzero_ps();
    __m256 acc1A = _mm256_setzero_ps();
    __m256 acc1B = _mm256_setzero_ps();
    __m256 acc2A = _mm256_setzero_ps();
    __m256 acc2B = _mm256_setzero_ps();
    __m256 acc3A = _mm256_setzero_ps();
    __m256 acc3B = _mm256_setzero_ps();
    __m256 acc4A = _mm256_setzero_ps();
    __m256 acc4B = _mm256_setzero_ps();
    __m256 acc5A = _mm256_setzero_ps();
    __m256 acc5B = _mm256_setzero_ps();
    const float *w0 = weights + 0 * cin;
    const float *w1 = weights + 1 * cin;
    const float *w2 = weights + 2 * cin;
    const float *w3 = weights + 3 * cin;
    const float *w4 = weights + 4 * cin;
    const float *w5 = weights + 5 * cin;
    for (size_t ic = 0; ic < cin; ++ic) {
        __m256 xA = _mm256_loadu_ps(x + ic * spatial);
        __m256 xB = _mm256_loadu_ps(x + ic * spatial + 8);
        __m256 w;
        w = _mm256_broadcast_ss(w0 + ic);
        acc0A = _mm256_fmadd_ps(xA, w, acc0A);
        acc0B = _mm256_fmadd_ps(xB, w, acc0B);
        w = _mm256_broadcast_ss(w1 + ic);
        acc1A = _mm256_fmadd_ps(xA, w, acc1A);
        acc1B = _mm256_fmadd_ps(xB, w, acc1B);
        w = _mm256_broadcast_ss(w2 + ic);
        acc2A = _mm256_fmadd_ps(xA, w, acc2A);
        acc2B = _mm256_fmadd_ps(xB, w, acc2B);
        w = _mm256_broadcast_ss(w3 + ic);
        acc3A = _mm256_fmadd_ps(xA, w, acc3A);
        acc3B = _mm256_fmadd_ps(xB, w, acc3B);
        w = _mm256_broadcast_ss(w4 + ic);
        acc4A = _mm256_fmadd_ps(xA, w, acc4A);
        acc4B = _mm256_fmadd_ps(xB, w, acc4B);
        w = _mm256_broadcast_ss(w5 + ic);
        acc5A = _mm256_fmadd_ps(xA, w, acc5A);
        acc5B = _mm256_fmadd_ps(xB, w, acc5B);
    }
    _mm256_storeu_ps(y + 0 * spatial, acc0A);
    _mm256_storeu_ps(y + 0 * spatial + 8, acc0B);
    _mm256_storeu_ps(y + 1 * spatial, acc1A);
    _mm256_storeu_ps(y + 1 * spatial + 8, acc1B);
    _mm256_storeu_ps(y + 2 * spatial, acc2A);
    _mm256_storeu_ps(y + 2 * spatial + 8, acc2B);
    _mm256_storeu_ps(y + 3 * spatial, acc3A);
    _mm256_storeu_ps(y + 3 * spatial + 8, acc3B);
    _mm256_storeu_ps(y + 4 * spatial, acc4A);
    _mm256_storeu_ps(y + 4 * spatial + 8, acc4B);
    _mm256_storeu_ps(y + 5 * spatial, acc5A);
    _mm256_storeu_ps(y + 5 * spatial + 8, acc5B);
}

/* Tile-local column-major weights: packed[ic * Mr + oc]. */
__attribute__((noinline))
void conv1x1_tile_5x16_packed(const float *restrict x, const float *restrict weights,
                       float *restrict y, size_t cin, size_t spatial) {
    __m256 acc0A = _mm256_setzero_ps();
    __m256 acc0B = _mm256_setzero_ps();
    __m256 acc1A = _mm256_setzero_ps();
    __m256 acc1B = _mm256_setzero_ps();
    __m256 acc2A = _mm256_setzero_ps();
    __m256 acc2B = _mm256_setzero_ps();
    __m256 acc3A = _mm256_setzero_ps();
    __m256 acc3B = _mm256_setzero_ps();
    __m256 acc4A = _mm256_setzero_ps();
    __m256 acc4B = _mm256_setzero_ps();
    const float *wp = weights;
    for (size_t ic = 0; ic < cin; ++ic, wp += 5) {
        __m256 xA = _mm256_loadu_ps(x + ic * spatial);
        __m256 xB = _mm256_loadu_ps(x + ic * spatial + 8);
        __m256 w;
        w = _mm256_broadcast_ss(wp + 0);
        acc0A = _mm256_fmadd_ps(xA, w, acc0A);
        acc0B = _mm256_fmadd_ps(xB, w, acc0B);
        w = _mm256_broadcast_ss(wp + 1);
        acc1A = _mm256_fmadd_ps(xA, w, acc1A);
        acc1B = _mm256_fmadd_ps(xB, w, acc1B);
        w = _mm256_broadcast_ss(wp + 2);
        acc2A = _mm256_fmadd_ps(xA, w, acc2A);
        acc2B = _mm256_fmadd_ps(xB, w, acc2B);
        w = _mm256_broadcast_ss(wp + 3);
        acc3A = _mm256_fmadd_ps(xA, w, acc3A);
        acc3B = _mm256_fmadd_ps(xB, w, acc3B);
        w = _mm256_broadcast_ss(wp + 4);
        acc4A = _mm256_fmadd_ps(xA, w, acc4A);
        acc4B = _mm256_fmadd_ps(xB, w, acc4B);
    }
    _mm256_storeu_ps(y + 0 * spatial, acc0A);
    _mm256_storeu_ps(y + 0 * spatial + 8, acc0B);
    _mm256_storeu_ps(y + 1 * spatial, acc1A);
    _mm256_storeu_ps(y + 1 * spatial + 8, acc1B);
    _mm256_storeu_ps(y + 2 * spatial, acc2A);
    _mm256_storeu_ps(y + 2 * spatial + 8, acc2B);
    _mm256_storeu_ps(y + 3 * spatial, acc3A);
    _mm256_storeu_ps(y + 3 * spatial + 8, acc3B);
    _mm256_storeu_ps(y + 4 * spatial, acc4A);
    _mm256_storeu_ps(y + 4 * spatial + 8, acc4B);
}


__attribute__((noinline))
void conv1x1_pack_weights_5(const float *restrict weights,
                             float *restrict packed, size_t cin) {
    for (size_t ic = 0; ic < cin; ++ic) {
        packed[ic * 5 + 0] = weights[0 * cin + ic];
        packed[ic * 5 + 1] = weights[1 * cin + ic];
        packed[ic * 5 + 2] = weights[2 * cin + ic];
        packed[ic * 5 + 3] = weights[3 * cin + ic];
        packed[ic * 5 + 4] = weights[4 * cin + ic];
    }
}

__attribute__((noinline))
void conv1x1_tile_6x16_packed(const float *restrict x, const float *restrict weights,
                       float *restrict y, size_t cin, size_t spatial) {
    __m256 acc0A = _mm256_setzero_ps();
    __m256 acc0B = _mm256_setzero_ps();
    __m256 acc1A = _mm256_setzero_ps();
    __m256 acc1B = _mm256_setzero_ps();
    __m256 acc2A = _mm256_setzero_ps();
    __m256 acc2B = _mm256_setzero_ps();
    __m256 acc3A = _mm256_setzero_ps();
    __m256 acc3B = _mm256_setzero_ps();
    __m256 acc4A = _mm256_setzero_ps();
    __m256 acc4B = _mm256_setzero_ps();
    __m256 acc5A = _mm256_setzero_ps();
    __m256 acc5B = _mm256_setzero_ps();
    const float *wp = weights;
    for (size_t ic = 0; ic < cin; ++ic, wp += 6) {
        __m256 xA = _mm256_loadu_ps(x + ic * spatial);
        __m256 xB = _mm256_loadu_ps(x + ic * spatial + 8);
        __m256 w;
        w = _mm256_broadcast_ss(wp + 0);
        acc0A = _mm256_fmadd_ps(xA, w, acc0A);
        acc0B = _mm256_fmadd_ps(xB, w, acc0B);
        w = _mm256_broadcast_ss(wp + 1);
        acc1A = _mm256_fmadd_ps(xA, w, acc1A);
        acc1B = _mm256_fmadd_ps(xB, w, acc1B);
        w = _mm256_broadcast_ss(wp + 2);
        acc2A = _mm256_fmadd_ps(xA, w, acc2A);
        acc2B = _mm256_fmadd_ps(xB, w, acc2B);
        w = _mm256_broadcast_ss(wp + 3);
        acc3A = _mm256_fmadd_ps(xA, w, acc3A);
        acc3B = _mm256_fmadd_ps(xB, w, acc3B);
        w = _mm256_broadcast_ss(wp + 4);
        acc4A = _mm256_fmadd_ps(xA, w, acc4A);
        acc4B = _mm256_fmadd_ps(xB, w, acc4B);
        w = _mm256_broadcast_ss(wp + 5);
        acc5A = _mm256_fmadd_ps(xA, w, acc5A);
        acc5B = _mm256_fmadd_ps(xB, w, acc5B);
    }
    _mm256_storeu_ps(y + 0 * spatial, acc0A);
    _mm256_storeu_ps(y + 0 * spatial + 8, acc0B);
    _mm256_storeu_ps(y + 1 * spatial, acc1A);
    _mm256_storeu_ps(y + 1 * spatial + 8, acc1B);
    _mm256_storeu_ps(y + 2 * spatial, acc2A);
    _mm256_storeu_ps(y + 2 * spatial + 8, acc2B);
    _mm256_storeu_ps(y + 3 * spatial, acc3A);
    _mm256_storeu_ps(y + 3 * spatial + 8, acc3B);
    _mm256_storeu_ps(y + 4 * spatial, acc4A);
    _mm256_storeu_ps(y + 4 * spatial + 8, acc4B);
    _mm256_storeu_ps(y + 5 * spatial, acc5A);
    _mm256_storeu_ps(y + 5 * spatial + 8, acc5B);
}


__attribute__((noinline))
void conv1x1_pack_weights_6(const float *restrict weights,
                             float *restrict packed, size_t cin) {
    for (size_t ic = 0; ic < cin; ++ic) {
        packed[ic * 6 + 0] = weights[0 * cin + ic];
        packed[ic * 6 + 1] = weights[1 * cin + ic];
        packed[ic * 6 + 2] = weights[2 * cin + ic];
        packed[ic * 6 + 3] = weights[3 * cin + ic];
        packed[ic * 6 + 4] = weights[4 * cin + ic];
        packed[ic * 6 + 5] = weights[5 * cin + ic];
    }
}

/* Input-panel consumers keep output in NCHW. The spatial argument is the
 * output channel stride; packed input always has channel stride 16 floats. */
__attribute__((noinline))
void conv1x1_tile_5x16_input_packed(const float *restrict x, const float *restrict weights,
                       float *restrict y, size_t cin, size_t spatial) {
    __m256 acc0A = _mm256_setzero_ps();
    __m256 acc0B = _mm256_setzero_ps();
    __m256 acc1A = _mm256_setzero_ps();
    __m256 acc1B = _mm256_setzero_ps();
    __m256 acc2A = _mm256_setzero_ps();
    __m256 acc2B = _mm256_setzero_ps();
    __m256 acc3A = _mm256_setzero_ps();
    __m256 acc3B = _mm256_setzero_ps();
    __m256 acc4A = _mm256_setzero_ps();
    __m256 acc4B = _mm256_setzero_ps();
    const float *w0 = weights + 0 * cin;
    const float *w1 = weights + 1 * cin;
    const float *w2 = weights + 2 * cin;
    const float *w3 = weights + 3 * cin;
    const float *w4 = weights + 4 * cin;
    for (size_t ic = 0; ic < cin; ++ic) {
        __m256 xA = _mm256_loadu_ps(x + ic * 16);
        __m256 xB = _mm256_loadu_ps(x + ic * 16 + 8);
        __m256 w;
        w = _mm256_broadcast_ss(w0 + ic);
        acc0A = _mm256_fmadd_ps(xA, w, acc0A);
        acc0B = _mm256_fmadd_ps(xB, w, acc0B);
        w = _mm256_broadcast_ss(w1 + ic);
        acc1A = _mm256_fmadd_ps(xA, w, acc1A);
        acc1B = _mm256_fmadd_ps(xB, w, acc1B);
        w = _mm256_broadcast_ss(w2 + ic);
        acc2A = _mm256_fmadd_ps(xA, w, acc2A);
        acc2B = _mm256_fmadd_ps(xB, w, acc2B);
        w = _mm256_broadcast_ss(w3 + ic);
        acc3A = _mm256_fmadd_ps(xA, w, acc3A);
        acc3B = _mm256_fmadd_ps(xB, w, acc3B);
        w = _mm256_broadcast_ss(w4 + ic);
        acc4A = _mm256_fmadd_ps(xA, w, acc4A);
        acc4B = _mm256_fmadd_ps(xB, w, acc4B);
    }
    _mm256_storeu_ps(y + 0 * spatial, acc0A);
    _mm256_storeu_ps(y + 0 * spatial + 8, acc0B);
    _mm256_storeu_ps(y + 1 * spatial, acc1A);
    _mm256_storeu_ps(y + 1 * spatial + 8, acc1B);
    _mm256_storeu_ps(y + 2 * spatial, acc2A);
    _mm256_storeu_ps(y + 2 * spatial + 8, acc2B);
    _mm256_storeu_ps(y + 3 * spatial, acc3A);
    _mm256_storeu_ps(y + 3 * spatial + 8, acc3B);
    _mm256_storeu_ps(y + 4 * spatial, acc4A);
    _mm256_storeu_ps(y + 4 * spatial + 8, acc4B);
}

__attribute__((noinline))
void conv1x1_tile_5x16_both_packed(const float *restrict x, const float *restrict weights,
                       float *restrict y, size_t cin, size_t spatial) {
    __m256 acc0A = _mm256_setzero_ps();
    __m256 acc0B = _mm256_setzero_ps();
    __m256 acc1A = _mm256_setzero_ps();
    __m256 acc1B = _mm256_setzero_ps();
    __m256 acc2A = _mm256_setzero_ps();
    __m256 acc2B = _mm256_setzero_ps();
    __m256 acc3A = _mm256_setzero_ps();
    __m256 acc3B = _mm256_setzero_ps();
    __m256 acc4A = _mm256_setzero_ps();
    __m256 acc4B = _mm256_setzero_ps();
    const float *wp = weights;
    for (size_t ic = 0; ic < cin; ++ic, wp += 5) {
        __m256 xA = _mm256_loadu_ps(x + ic * 16);
        __m256 xB = _mm256_loadu_ps(x + ic * 16 + 8);
        __m256 w;
        w = _mm256_broadcast_ss(wp + 0);
        acc0A = _mm256_fmadd_ps(xA, w, acc0A);
        acc0B = _mm256_fmadd_ps(xB, w, acc0B);
        w = _mm256_broadcast_ss(wp + 1);
        acc1A = _mm256_fmadd_ps(xA, w, acc1A);
        acc1B = _mm256_fmadd_ps(xB, w, acc1B);
        w = _mm256_broadcast_ss(wp + 2);
        acc2A = _mm256_fmadd_ps(xA, w, acc2A);
        acc2B = _mm256_fmadd_ps(xB, w, acc2B);
        w = _mm256_broadcast_ss(wp + 3);
        acc3A = _mm256_fmadd_ps(xA, w, acc3A);
        acc3B = _mm256_fmadd_ps(xB, w, acc3B);
        w = _mm256_broadcast_ss(wp + 4);
        acc4A = _mm256_fmadd_ps(xA, w, acc4A);
        acc4B = _mm256_fmadd_ps(xB, w, acc4B);
    }
    _mm256_storeu_ps(y + 0 * spatial, acc0A);
    _mm256_storeu_ps(y + 0 * spatial + 8, acc0B);
    _mm256_storeu_ps(y + 1 * spatial, acc1A);
    _mm256_storeu_ps(y + 1 * spatial + 8, acc1B);
    _mm256_storeu_ps(y + 2 * spatial, acc2A);
    _mm256_storeu_ps(y + 2 * spatial + 8, acc2B);
    _mm256_storeu_ps(y + 3 * spatial, acc3A);
    _mm256_storeu_ps(y + 3 * spatial + 8, acc3B);
    _mm256_storeu_ps(y + 4 * spatial, acc4A);
    _mm256_storeu_ps(y + 4 * spatial + 8, acc4B);
}

__attribute__((noinline))
void conv1x1_tile_6x16_input_packed(const float *restrict x, const float *restrict weights,
                       float *restrict y, size_t cin, size_t spatial) {
    __m256 acc0A = _mm256_setzero_ps();
    __m256 acc0B = _mm256_setzero_ps();
    __m256 acc1A = _mm256_setzero_ps();
    __m256 acc1B = _mm256_setzero_ps();
    __m256 acc2A = _mm256_setzero_ps();
    __m256 acc2B = _mm256_setzero_ps();
    __m256 acc3A = _mm256_setzero_ps();
    __m256 acc3B = _mm256_setzero_ps();
    __m256 acc4A = _mm256_setzero_ps();
    __m256 acc4B = _mm256_setzero_ps();
    __m256 acc5A = _mm256_setzero_ps();
    __m256 acc5B = _mm256_setzero_ps();
    const float *w0 = weights + 0 * cin;
    const float *w1 = weights + 1 * cin;
    const float *w2 = weights + 2 * cin;
    const float *w3 = weights + 3 * cin;
    const float *w4 = weights + 4 * cin;
    const float *w5 = weights + 5 * cin;
    for (size_t ic = 0; ic < cin; ++ic) {
        __m256 xA = _mm256_loadu_ps(x + ic * 16);
        __m256 xB = _mm256_loadu_ps(x + ic * 16 + 8);
        __m256 w;
        w = _mm256_broadcast_ss(w0 + ic);
        acc0A = _mm256_fmadd_ps(xA, w, acc0A);
        acc0B = _mm256_fmadd_ps(xB, w, acc0B);
        w = _mm256_broadcast_ss(w1 + ic);
        acc1A = _mm256_fmadd_ps(xA, w, acc1A);
        acc1B = _mm256_fmadd_ps(xB, w, acc1B);
        w = _mm256_broadcast_ss(w2 + ic);
        acc2A = _mm256_fmadd_ps(xA, w, acc2A);
        acc2B = _mm256_fmadd_ps(xB, w, acc2B);
        w = _mm256_broadcast_ss(w3 + ic);
        acc3A = _mm256_fmadd_ps(xA, w, acc3A);
        acc3B = _mm256_fmadd_ps(xB, w, acc3B);
        w = _mm256_broadcast_ss(w4 + ic);
        acc4A = _mm256_fmadd_ps(xA, w, acc4A);
        acc4B = _mm256_fmadd_ps(xB, w, acc4B);
        w = _mm256_broadcast_ss(w5 + ic);
        acc5A = _mm256_fmadd_ps(xA, w, acc5A);
        acc5B = _mm256_fmadd_ps(xB, w, acc5B);
    }
    _mm256_storeu_ps(y + 0 * spatial, acc0A);
    _mm256_storeu_ps(y + 0 * spatial + 8, acc0B);
    _mm256_storeu_ps(y + 1 * spatial, acc1A);
    _mm256_storeu_ps(y + 1 * spatial + 8, acc1B);
    _mm256_storeu_ps(y + 2 * spatial, acc2A);
    _mm256_storeu_ps(y + 2 * spatial + 8, acc2B);
    _mm256_storeu_ps(y + 3 * spatial, acc3A);
    _mm256_storeu_ps(y + 3 * spatial + 8, acc3B);
    _mm256_storeu_ps(y + 4 * spatial, acc4A);
    _mm256_storeu_ps(y + 4 * spatial + 8, acc4B);
    _mm256_storeu_ps(y + 5 * spatial, acc5A);
    _mm256_storeu_ps(y + 5 * spatial + 8, acc5B);
}

__attribute__((noinline))
void conv1x1_tile_6x16_both_packed(const float *restrict x, const float *restrict weights,
                       float *restrict y, size_t cin, size_t spatial) {
    __m256 acc0A = _mm256_setzero_ps();
    __m256 acc0B = _mm256_setzero_ps();
    __m256 acc1A = _mm256_setzero_ps();
    __m256 acc1B = _mm256_setzero_ps();
    __m256 acc2A = _mm256_setzero_ps();
    __m256 acc2B = _mm256_setzero_ps();
    __m256 acc3A = _mm256_setzero_ps();
    __m256 acc3B = _mm256_setzero_ps();
    __m256 acc4A = _mm256_setzero_ps();
    __m256 acc4B = _mm256_setzero_ps();
    __m256 acc5A = _mm256_setzero_ps();
    __m256 acc5B = _mm256_setzero_ps();
    const float *wp = weights;
    for (size_t ic = 0; ic < cin; ++ic, wp += 6) {
        __m256 xA = _mm256_loadu_ps(x + ic * 16);
        __m256 xB = _mm256_loadu_ps(x + ic * 16 + 8);
        __m256 w;
        w = _mm256_broadcast_ss(wp + 0);
        acc0A = _mm256_fmadd_ps(xA, w, acc0A);
        acc0B = _mm256_fmadd_ps(xB, w, acc0B);
        w = _mm256_broadcast_ss(wp + 1);
        acc1A = _mm256_fmadd_ps(xA, w, acc1A);
        acc1B = _mm256_fmadd_ps(xB, w, acc1B);
        w = _mm256_broadcast_ss(wp + 2);
        acc2A = _mm256_fmadd_ps(xA, w, acc2A);
        acc2B = _mm256_fmadd_ps(xB, w, acc2B);
        w = _mm256_broadcast_ss(wp + 3);
        acc3A = _mm256_fmadd_ps(xA, w, acc3A);
        acc3B = _mm256_fmadd_ps(xB, w, acc3B);
        w = _mm256_broadcast_ss(wp + 4);
        acc4A = _mm256_fmadd_ps(xA, w, acc4A);
        acc4B = _mm256_fmadd_ps(xB, w, acc4B);
        w = _mm256_broadcast_ss(wp + 5);
        acc5A = _mm256_fmadd_ps(xA, w, acc5A);
        acc5B = _mm256_fmadd_ps(xB, w, acc5B);
    }
    _mm256_storeu_ps(y + 0 * spatial, acc0A);
    _mm256_storeu_ps(y + 0 * spatial + 8, acc0B);
    _mm256_storeu_ps(y + 1 * spatial, acc1A);
    _mm256_storeu_ps(y + 1 * spatial + 8, acc1B);
    _mm256_storeu_ps(y + 2 * spatial, acc2A);
    _mm256_storeu_ps(y + 2 * spatial + 8, acc2B);
    _mm256_storeu_ps(y + 3 * spatial, acc3A);
    _mm256_storeu_ps(y + 3 * spatial + 8, acc3B);
    _mm256_storeu_ps(y + 4 * spatial, acc4A);
    _mm256_storeu_ps(y + 4 * spatial + 8, acc4B);
    _mm256_storeu_ps(y + 5 * spatial, acc5A);
    _mm256_storeu_ps(y + 5 * spatial + 8, acc5B);
}

/* Copy one spatial tile, not the whole image. Input may point at p>0,
 * provided all 16 positions remain within each source channel. */
__attribute__((noinline))
void conv1x1_pack_input_16(const float *restrict x, float *restrict packed,
                          size_t cin, size_t source_stride) {
    for (size_t ic = 0; ic < cin; ++ic) {
        __m256 a = _mm256_loadu_ps(x + ic * source_stride);
        __m256 b = _mm256_loadu_ps(x + ic * source_stride + 8);
        _mm256_storeu_ps(packed + ic * 16, a);
        _mm256_storeu_ps(packed + ic * 16 + 8, b);
    }
}

/* Vanilla original-weight tile: ten output channels, eight spatial positions. */
__attribute__((noinline))
void conv1x1_tile_10x8(const float *restrict x, const float *restrict weights,
                      float *restrict y, size_t cin, size_t spatial) {
    __m256 acc0 = _mm256_setzero_ps();
    __m256 acc1 = _mm256_setzero_ps();
    __m256 acc2 = _mm256_setzero_ps();
    __m256 acc3 = _mm256_setzero_ps();
    __m256 acc4 = _mm256_setzero_ps();
    __m256 acc5 = _mm256_setzero_ps();
    __m256 acc6 = _mm256_setzero_ps();
    __m256 acc7 = _mm256_setzero_ps();
    __m256 acc8 = _mm256_setzero_ps();
    __m256 acc9 = _mm256_setzero_ps();
    const float *w0 = weights + 0 * cin;
    const float *w1 = weights + 1 * cin;
    const float *w2 = weights + 2 * cin;
    const float *w3 = weights + 3 * cin;
    const float *w4 = weights + 4 * cin;
    const float *w5 = weights + 5 * cin;
    const float *w6 = weights + 6 * cin;
    const float *w7 = weights + 7 * cin;
    const float *w8 = weights + 8 * cin;
    const float *w9 = weights + 9 * cin;
    for (size_t ic = 0; ic < cin; ++ic) {
        __m256 input = _mm256_loadu_ps(x + ic * spatial);
        __m256 w;
        w = _mm256_broadcast_ss(w0 + ic);
        acc0 = _mm256_fmadd_ps(input, w, acc0);
        w = _mm256_broadcast_ss(w1 + ic);
        acc1 = _mm256_fmadd_ps(input, w, acc1);
        w = _mm256_broadcast_ss(w2 + ic);
        acc2 = _mm256_fmadd_ps(input, w, acc2);
        w = _mm256_broadcast_ss(w3 + ic);
        acc3 = _mm256_fmadd_ps(input, w, acc3);
        w = _mm256_broadcast_ss(w4 + ic);
        acc4 = _mm256_fmadd_ps(input, w, acc4);
        w = _mm256_broadcast_ss(w5 + ic);
        acc5 = _mm256_fmadd_ps(input, w, acc5);
        w = _mm256_broadcast_ss(w6 + ic);
        acc6 = _mm256_fmadd_ps(input, w, acc6);
        w = _mm256_broadcast_ss(w7 + ic);
        acc7 = _mm256_fmadd_ps(input, w, acc7);
        w = _mm256_broadcast_ss(w8 + ic);
        acc8 = _mm256_fmadd_ps(input, w, acc8);
        w = _mm256_broadcast_ss(w9 + ic);
        acc9 = _mm256_fmadd_ps(input, w, acc9);
    }
    _mm256_storeu_ps(y + 0 * spatial, acc0);
    _mm256_storeu_ps(y + 1 * spatial, acc1);
    _mm256_storeu_ps(y + 2 * spatial, acc2);
    _mm256_storeu_ps(y + 3 * spatial, acc3);
    _mm256_storeu_ps(y + 4 * spatial, acc4);
    _mm256_storeu_ps(y + 5 * spatial, acc5);
    _mm256_storeu_ps(y + 6 * spatial, acc6);
    _mm256_storeu_ps(y + 7 * spatial, acc7);
    _mm256_storeu_ps(y + 8 * spatial, acc8);
    _mm256_storeu_ps(y + 9 * spatial, acc9);
}

/* Compact-input-only 10x8: original weights, unchanged output stride. */
__attribute__((noinline))
void conv1x1_tile_10x8_input_packed(const float *restrict x, const float *restrict weights,
                      float *restrict y, size_t cin, size_t spatial) {
    __m256 acc0 = _mm256_setzero_ps();
    __m256 acc1 = _mm256_setzero_ps();
    __m256 acc2 = _mm256_setzero_ps();
    __m256 acc3 = _mm256_setzero_ps();
    __m256 acc4 = _mm256_setzero_ps();
    __m256 acc5 = _mm256_setzero_ps();
    __m256 acc6 = _mm256_setzero_ps();
    __m256 acc7 = _mm256_setzero_ps();
    __m256 acc8 = _mm256_setzero_ps();
    __m256 acc9 = _mm256_setzero_ps();
    const float *w0 = weights + 0 * cin;
    const float *w1 = weights + 1 * cin;
    const float *w2 = weights + 2 * cin;
    const float *w3 = weights + 3 * cin;
    const float *w4 = weights + 4 * cin;
    const float *w5 = weights + 5 * cin;
    const float *w6 = weights + 6 * cin;
    const float *w7 = weights + 7 * cin;
    const float *w8 = weights + 8 * cin;
    const float *w9 = weights + 9 * cin;
    for (size_t ic = 0; ic < cin; ++ic) {
        __m256 input = _mm256_loadu_ps(x + ic * 8);
        __m256 w;
        w = _mm256_broadcast_ss(w0 + ic);
        acc0 = _mm256_fmadd_ps(input, w, acc0);
        w = _mm256_broadcast_ss(w1 + ic);
        acc1 = _mm256_fmadd_ps(input, w, acc1);
        w = _mm256_broadcast_ss(w2 + ic);
        acc2 = _mm256_fmadd_ps(input, w, acc2);
        w = _mm256_broadcast_ss(w3 + ic);
        acc3 = _mm256_fmadd_ps(input, w, acc3);
        w = _mm256_broadcast_ss(w4 + ic);
        acc4 = _mm256_fmadd_ps(input, w, acc4);
        w = _mm256_broadcast_ss(w5 + ic);
        acc5 = _mm256_fmadd_ps(input, w, acc5);
        w = _mm256_broadcast_ss(w6 + ic);
        acc6 = _mm256_fmadd_ps(input, w, acc6);
        w = _mm256_broadcast_ss(w7 + ic);
        acc7 = _mm256_fmadd_ps(input, w, acc7);
        w = _mm256_broadcast_ss(w8 + ic);
        acc8 = _mm256_fmadd_ps(input, w, acc8);
        w = _mm256_broadcast_ss(w9 + ic);
        acc9 = _mm256_fmadd_ps(input, w, acc9);
    }
    _mm256_storeu_ps(y + 0 * spatial, acc0);
    _mm256_storeu_ps(y + 1 * spatial, acc1);
    _mm256_storeu_ps(y + 2 * spatial, acc2);
    _mm256_storeu_ps(y + 3 * spatial, acc3);
    _mm256_storeu_ps(y + 4 * spatial, acc4);
    _mm256_storeu_ps(y + 5 * spatial, acc5);
    _mm256_storeu_ps(y + 6 * spatial, acc6);
    _mm256_storeu_ps(y + 7 * spatial, acc7);
    _mm256_storeu_ps(y + 8 * spatial, acc8);
    _mm256_storeu_ps(y + 9 * spatial, acc9);
}


/* packed[ic][oc] = weights[oc][ic], for ten output channels. */
__attribute__((noinline))
void conv1x1_pack_weights_10(const float *restrict weights, float *restrict packed,
                            size_t cin) {
    for (size_t ic = 0; ic < cin; ++ic)
        for (size_t oc = 0; oc < 10; ++oc)
            packed[ic * 10 + oc] = weights[oc * cin + ic];
}

/* Compact input [cin][8], compact weights [cin][10], NCHW output. */
__attribute__((noinline))
void conv1x1_tile_10x8_both_packed(const float *restrict x, const float *restrict weights,
                      float *restrict y, size_t cin, size_t spatial) {
    __m256 acc0 = _mm256_setzero_ps();
    __m256 acc1 = _mm256_setzero_ps();
    __m256 acc2 = _mm256_setzero_ps();
    __m256 acc3 = _mm256_setzero_ps();
    __m256 acc4 = _mm256_setzero_ps();
    __m256 acc5 = _mm256_setzero_ps();
    __m256 acc6 = _mm256_setzero_ps();
    __m256 acc7 = _mm256_setzero_ps();
    __m256 acc8 = _mm256_setzero_ps();
    __m256 acc9 = _mm256_setzero_ps();
    const float *wp = weights;
    for (size_t ic = 0; ic < cin; ++ic, wp += 10) {
        __m256 input = _mm256_loadu_ps(x + ic * 8);
        __m256 w;
        w = _mm256_broadcast_ss(wp + 0);
        acc0 = _mm256_fmadd_ps(input, w, acc0);
        w = _mm256_broadcast_ss(wp + 1);
        acc1 = _mm256_fmadd_ps(input, w, acc1);
        w = _mm256_broadcast_ss(wp + 2);
        acc2 = _mm256_fmadd_ps(input, w, acc2);
        w = _mm256_broadcast_ss(wp + 3);
        acc3 = _mm256_fmadd_ps(input, w, acc3);
        w = _mm256_broadcast_ss(wp + 4);
        acc4 = _mm256_fmadd_ps(input, w, acc4);
        w = _mm256_broadcast_ss(wp + 5);
        acc5 = _mm256_fmadd_ps(input, w, acc5);
        w = _mm256_broadcast_ss(wp + 6);
        acc6 = _mm256_fmadd_ps(input, w, acc6);
        w = _mm256_broadcast_ss(wp + 7);
        acc7 = _mm256_fmadd_ps(input, w, acc7);
        w = _mm256_broadcast_ss(wp + 8);
        acc8 = _mm256_fmadd_ps(input, w, acc8);
        w = _mm256_broadcast_ss(wp + 9);
        acc9 = _mm256_fmadd_ps(input, w, acc9);
    }
    _mm256_storeu_ps(y + 0 * spatial, acc0);
    _mm256_storeu_ps(y + 1 * spatial, acc1);
    _mm256_storeu_ps(y + 2 * spatial, acc2);
    _mm256_storeu_ps(y + 3 * spatial, acc3);
    _mm256_storeu_ps(y + 4 * spatial, acc4);
    _mm256_storeu_ps(y + 5 * spatial, acc5);
    _mm256_storeu_ps(y + 6 * spatial, acc6);
    _mm256_storeu_ps(y + 7 * spatial, acc7);
    _mm256_storeu_ps(y + 8 * spatial, acc8);
    _mm256_storeu_ps(y + 9 * spatial, acc9);
}


__attribute__((noinline))
void conv1x1_pack_input_8(const float *restrict x, float *restrict packed,
                         size_t cin, size_t source_stride) {
    for (size_t ic = 0; ic < cin; ++ic) {
        __m256 input = _mm256_loadu_ps(x + ic * source_stride);
        _mm256_storeu_ps(packed + ic * 8, input);
    }
}

/* Check float-buffer index/byte products before forming pointers. This API
 * cannot validate the sizes of caller allocations or detect buffer overlap. */
static int dimensions(int batch, int cin, int cout, int h, int w, size_t *spatial) {
    if (batch<=0 || cin<=0 || cout<=0 || h<=0 || w<=0) return 1;
    const size_t limit = SIZE_MAX / sizeof(float);
    if ((size_t)h > limit/(size_t)w) return 1;
    size_t s = (size_t)h*(size_t)w;
    if ((size_t)cin > limit/(size_t)cout || s > limit/(size_t)cin ||
        s > limit/(size_t)cout) return 1;
    if ((size_t)batch > limit/((size_t)cin*s) ||
        (size_t)batch > limit/((size_t)cout*s)) return 1;
    *spatial = s;
    return 0;
}

/* Identical scalar tail path for both variants. Explicit fmaf matches the
 * vector reduction's per-step operation; the independent test uses double. */
static void scalar_tail(const float *restrict x, const float *restrict weights,
                        float *restrict y, size_t cin, size_t spatial,
                        int oc_begin, int oc_end, size_t p_begin, size_t p_end) {
    for (int oc = oc_begin; oc < oc_end; ++oc)
        for (size_t p = p_begin; p < p_end; ++p) {
            float acc = 0.0f;
            for (size_t ic = 0; ic < cin; ++ic)
                acc = fmaf(x[ic*spatial+p], weights[(size_t)oc*cin+ic], acc);
            y[(size_t)oc*spatial+p] = acc;
        }
}

typedef void (*tile_fn)(const float *, const float *, float *, size_t, size_t);
static int forward(const float *restrict x, const float *restrict weights,
                   float *restrict y, int batch, int cin, int cout, int h, int w,
                   int mr, tile_fn tile) {
    size_t s;
    if (!x || !weights || !y || dimensions(batch,cin,cout,h,w,&s)) return 1;
    for (int b = 0; b < batch; ++b) {
        const float *xb = x + (size_t)b*(size_t)cin*s;
        float *yb = y + (size_t)b*(size_t)cout*s;
        int oc = 0;
        for (; oc <= cout-mr; oc += mr) {
            size_t p = 0;
            for (; s-p >= 16; p += 16)
                tile(xb+p, weights+(size_t)oc*cin, yb+(size_t)oc*s+p, (size_t)cin, s);
            scalar_tail(xb,weights,yb,(size_t)cin,s,oc,oc+mr,p,s);
        }
        scalar_tail(xb,weights,yb,(size_t)cin,s,oc,cout,0,s);
    }
    return 0;
}

int conv1x1_5x16(const float *x, const float *weights, float *y,
                 int batch, int cin, int cout, int h, int w) {
    return forward(x,weights,y,batch,cin,cout,h,w,5,conv1x1_tile_5x16);
}
int conv1x1_6x16(const float *x, const float *weights, float *y,
                 int batch, int cin, int cout, int h, int w) {
    return forward(x,weights,y,batch,cin,cout,h,w,6,conv1x1_tile_6x16);
}

/* Original NCHW input/output pitch, packed weights only. */
__attribute__((noinline))
void conv1x1_tile_4x24_packed(const float *restrict x, const float *restrict weights,
                       float *restrict y, size_t cin, size_t spatial) {
    __m256 acc0A = _mm256_setzero_ps();
    __m256 acc0B = _mm256_setzero_ps();
    __m256 acc0C = _mm256_setzero_ps();
    __m256 acc1A = _mm256_setzero_ps();
    __m256 acc1B = _mm256_setzero_ps();
    __m256 acc1C = _mm256_setzero_ps();
    __m256 acc2A = _mm256_setzero_ps();
    __m256 acc2B = _mm256_setzero_ps();
    __m256 acc2C = _mm256_setzero_ps();
    __m256 acc3A = _mm256_setzero_ps();
    __m256 acc3B = _mm256_setzero_ps();
    __m256 acc3C = _mm256_setzero_ps();
    for (size_t ic = 0; ic < cin; ++ic) {
        __m256 xA = _mm256_loadu_ps(x + ic * spatial + 0);
        __m256 xB = _mm256_loadu_ps(x + ic * spatial + 8);
        __m256 xC = _mm256_loadu_ps(x + ic * spatial + 16);
        __m256 w;
        w = _mm256_broadcast_ss(weights + ic * 4 + 0);
        acc0A = _mm256_fmadd_ps(xA, w, acc0A);
        acc0B = _mm256_fmadd_ps(xB, w, acc0B);
        acc0C = _mm256_fmadd_ps(xC, w, acc0C);
        w = _mm256_broadcast_ss(weights + ic * 4 + 1);
        acc1A = _mm256_fmadd_ps(xA, w, acc1A);
        acc1B = _mm256_fmadd_ps(xB, w, acc1B);
        acc1C = _mm256_fmadd_ps(xC, w, acc1C);
        w = _mm256_broadcast_ss(weights + ic * 4 + 2);
        acc2A = _mm256_fmadd_ps(xA, w, acc2A);
        acc2B = _mm256_fmadd_ps(xB, w, acc2B);
        acc2C = _mm256_fmadd_ps(xC, w, acc2C);
        w = _mm256_broadcast_ss(weights + ic * 4 + 3);
        acc3A = _mm256_fmadd_ps(xA, w, acc3A);
        acc3B = _mm256_fmadd_ps(xB, w, acc3B);
        acc3C = _mm256_fmadd_ps(xC, w, acc3C);
    }
    _mm256_storeu_ps(y + 0 * spatial + 0, acc0A);
    _mm256_storeu_ps(y + 0 * spatial + 8, acc0B);
    _mm256_storeu_ps(y + 0 * spatial + 16, acc0C);
    _mm256_storeu_ps(y + 1 * spatial + 0, acc1A);
    _mm256_storeu_ps(y + 1 * spatial + 8, acc1B);
    _mm256_storeu_ps(y + 1 * spatial + 16, acc1C);
    _mm256_storeu_ps(y + 2 * spatial + 0, acc2A);
    _mm256_storeu_ps(y + 2 * spatial + 8, acc2B);
    _mm256_storeu_ps(y + 2 * spatial + 16, acc2C);
    _mm256_storeu_ps(y + 3 * spatial + 0, acc3A);
    _mm256_storeu_ps(y + 3 * spatial + 8, acc3B);
    _mm256_storeu_ps(y + 3 * spatial + 16, acc3C);
}

/* Original NCHW input/output pitch, packed weights only. */
__attribute__((noinline))
void conv1x1_tile_10x8_packed(const float *restrict x, const float *restrict weights,
                      float *restrict y, size_t cin, size_t spatial) {
    __m256 acc0 = _mm256_setzero_ps();
    __m256 acc1 = _mm256_setzero_ps();
    __m256 acc2 = _mm256_setzero_ps();
    __m256 acc3 = _mm256_setzero_ps();
    __m256 acc4 = _mm256_setzero_ps();
    __m256 acc5 = _mm256_setzero_ps();
    __m256 acc6 = _mm256_setzero_ps();
    __m256 acc7 = _mm256_setzero_ps();
    __m256 acc8 = _mm256_setzero_ps();
    __m256 acc9 = _mm256_setzero_ps();
    const float *wp = weights;
    for (size_t ic = 0; ic < cin; ++ic, wp += 10) {
        __m256 input = _mm256_loadu_ps(x + ic * spatial);
        __m256 w;
        w = _mm256_broadcast_ss(wp + 0);
        acc0 = _mm256_fmadd_ps(input, w, acc0);
        w = _mm256_broadcast_ss(wp + 1);
        acc1 = _mm256_fmadd_ps(input, w, acc1);
        w = _mm256_broadcast_ss(wp + 2);
        acc2 = _mm256_fmadd_ps(input, w, acc2);
        w = _mm256_broadcast_ss(wp + 3);
        acc3 = _mm256_fmadd_ps(input, w, acc3);
        w = _mm256_broadcast_ss(wp + 4);
        acc4 = _mm256_fmadd_ps(input, w, acc4);
        w = _mm256_broadcast_ss(wp + 5);
        acc5 = _mm256_fmadd_ps(input, w, acc5);
        w = _mm256_broadcast_ss(wp + 6);
        acc6 = _mm256_fmadd_ps(input, w, acc6);
        w = _mm256_broadcast_ss(wp + 7);
        acc7 = _mm256_fmadd_ps(input, w, acc7);
        w = _mm256_broadcast_ss(wp + 8);
        acc8 = _mm256_fmadd_ps(input, w, acc8);
        w = _mm256_broadcast_ss(wp + 9);
        acc9 = _mm256_fmadd_ps(input, w, acc9);
    }
    _mm256_storeu_ps(y + 0 * spatial, acc0);
    _mm256_storeu_ps(y + 1 * spatial, acc1);
    _mm256_storeu_ps(y + 2 * spatial, acc2);
    _mm256_storeu_ps(y + 3 * spatial, acc3);
    _mm256_storeu_ps(y + 4 * spatial, acc4);
    _mm256_storeu_ps(y + 5 * spatial, acc5);
    _mm256_storeu_ps(y + 6 * spatial, acc6);
    _mm256_storeu_ps(y + 7 * spatial, acc7);
    _mm256_storeu_ps(y + 8 * spatial, acc8);
    _mm256_storeu_ps(y + 9 * spatial, acc9);
}

/* Compact input [cin][24], original weights [4][cin], NCHW output pitch. */
__attribute__((noinline))
void conv1x1_tile_4x24_input_packed(const float *restrict x, const float *restrict weights,
                       float *restrict y, size_t cin, size_t spatial) {
    __m256 acc0A = _mm256_setzero_ps();
    __m256 acc0B = _mm256_setzero_ps();
    __m256 acc0C = _mm256_setzero_ps();
    __m256 acc1A = _mm256_setzero_ps();
    __m256 acc1B = _mm256_setzero_ps();
    __m256 acc1C = _mm256_setzero_ps();
    __m256 acc2A = _mm256_setzero_ps();
    __m256 acc2B = _mm256_setzero_ps();
    __m256 acc2C = _mm256_setzero_ps();
    __m256 acc3A = _mm256_setzero_ps();
    __m256 acc3B = _mm256_setzero_ps();
    __m256 acc3C = _mm256_setzero_ps();
    const float *w0 = weights + 0 * cin;
    const float *w1 = weights + 1 * cin;
    const float *w2 = weights + 2 * cin;
    const float *w3 = weights + 3 * cin;
    for (size_t ic = 0; ic < cin; ++ic) {
        __m256 xA = _mm256_loadu_ps(x + ic * 24 + 0);
        __m256 xB = _mm256_loadu_ps(x + ic * 24 + 8);
        __m256 xC = _mm256_loadu_ps(x + ic * 24 + 16);
        __m256 w;
        w = _mm256_broadcast_ss(w0 + ic);
        acc0A = _mm256_fmadd_ps(xA, w, acc0A);
        acc0B = _mm256_fmadd_ps(xB, w, acc0B);
        acc0C = _mm256_fmadd_ps(xC, w, acc0C);
        w = _mm256_broadcast_ss(w1 + ic);
        acc1A = _mm256_fmadd_ps(xA, w, acc1A);
        acc1B = _mm256_fmadd_ps(xB, w, acc1B);
        acc1C = _mm256_fmadd_ps(xC, w, acc1C);
        w = _mm256_broadcast_ss(w2 + ic);
        acc2A = _mm256_fmadd_ps(xA, w, acc2A);
        acc2B = _mm256_fmadd_ps(xB, w, acc2B);
        acc2C = _mm256_fmadd_ps(xC, w, acc2C);
        w = _mm256_broadcast_ss(w3 + ic);
        acc3A = _mm256_fmadd_ps(xA, w, acc3A);
        acc3B = _mm256_fmadd_ps(xB, w, acc3B);
        acc3C = _mm256_fmadd_ps(xC, w, acc3C);
    }
    _mm256_storeu_ps(y + 0 * spatial + 0, acc0A);
    _mm256_storeu_ps(y + 0 * spatial + 8, acc0B);
    _mm256_storeu_ps(y + 0 * spatial + 16, acc0C);
    _mm256_storeu_ps(y + 1 * spatial + 0, acc1A);
    _mm256_storeu_ps(y + 1 * spatial + 8, acc1B);
    _mm256_storeu_ps(y + 1 * spatial + 16, acc1C);
    _mm256_storeu_ps(y + 2 * spatial + 0, acc2A);
    _mm256_storeu_ps(y + 2 * spatial + 8, acc2B);
    _mm256_storeu_ps(y + 2 * spatial + 16, acc2C);
    _mm256_storeu_ps(y + 3 * spatial + 0, acc3A);
    _mm256_storeu_ps(y + 3 * spatial + 8, acc3B);
    _mm256_storeu_ps(y + 3 * spatial + 16, acc3C);
}
