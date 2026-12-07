#include "conv_block.h"
#include "conv_nchw.h"
#include "kernels.h"
#include <string.h>

enum { TILE = 24 };

/* Copy one horizontal filter tap, including the zero halo at either end. */
static void pack_row(float *dst, const float *row, int w, int left, int stride, int n)
{
    if (!row) {
        memset(dst, 0, n * sizeof(float));
        return;
    }
    int first = left < 0;  /* The leftmost tap starts at -1. */
    int end = (w - left + stride - 1) / stride;
    if (end > n) end = n;
    if (first) dst[0] = 0;
    if (stride == 1 && end > first)
        memcpy(dst + first, row + (left + first), (end - first) * sizeof(float));
    else
        for (int j = first; j < end; ++j) dst[j] = row[left + j * stride];
    memset(dst + end, 0, (n - end) * sizeof(float));
}

void conv3x3_silu_f32(const float *input, float *output, const float *weights,
                      const float *bias, int ci, int co, int h, int w, int stride)
{
    const int oh = (h + stride - 1) / stride, ow = (w + stride - 1) / stride;
    const int row_size = stride == 1 ? TILE + 2 : TILE;
    /* At stride one, adjacent outputs share a 26-value row. At stride two,
     * pack each of the three horizontal taps as 24 contiguous lanes. The
     * latter is a 1x1 dot product over 9*ci taps in original OIHW order. */
    const int taps = stride == 1 ? 1 : 3;
    #pragma omp parallel for schedule(static)
    for (int y = 0; y < oh; ++y) {
        float packed[ci * 3 * taps * row_size], result[co * TILE];
        for (int x = 0; x < ow; x += TILE) {
            float *dst = packed;
            for (int c = 0; c < ci; ++c) {
                for (int ky = 0; ky < 3; ++ky) {
                    int iy = y * stride + ky - 1;
                    const float *row = (iy >= 0 && iy < h) ? input + ((size_t)c * h + iy) * w : NULL;
                    for (int kx = 0; kx < taps; ++kx, dst += row_size)
                        pack_row(dst, row, w, x * stride + kx - 1, stride, row_size);
                }
            }
            /* The tile ABI takes mutable weights but only reads them. */
            int k = stride == 1 ? 3 : 1;
            conv2d_f32(packed, result, (float *)weights, NULL, 0, row_size,
                       k, TILE, 1, k == 3 ? ci : ci * 9, co, 1, k);
            if (bias)
                for (int c = 0; c < co; ++c)
                    for (int j = 0; j < TILE; ++j) result[c * TILE + j] += bias[c];
            silu_f32(result, result, (size_t)co * TILE);
            int valid = ow - x < TILE ? ow - x : TILE;
            for (int c = 0; c < co; ++c)
                memcpy(output + ((size_t)c * oh + y) * ow + x, result + c * TILE,
                       valid * sizeof(float));
        }
    }
}
