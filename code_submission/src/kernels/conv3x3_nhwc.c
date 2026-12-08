#include "conv3x3_nhwc.h"
#include "conv.h"
#include "kernels.h"
#include <immintrin.h>

void conv3x3_pack_weights_nhwc_f32(float *packed, const float *weights, int ci, int co)
{
    for (int group = 0; group < co / 16; ++group)
        for (int tap = 0; tap < 9; ++tap)
            for (int k = 0; k < ci; ++k)
                for (int lane = 0; lane < 16; ++lane)
                    packed[(((size_t)group * 9 + tap) * ci + k) * 16 + lane] =
                        weights[((size_t)(16 * group + lane) * ci + k) * 9 + tap];
}

/* The 5x16 drivers compute convolution only.
 * The folded BN bias and SiLU remain separate passes after convolution.
 */
void conv3x3_nhwc_silu_f32(const float *padded, float *output,
                          const float *weights, const float *bias,
                          int h, int w, int ci, int co, int stride)
{
    const int oh = (h + stride - 1) / stride;
    const int ow = (w + stride - 1) / stride;
    if (stride == 1)
        conv2d_f32s1_packed_driver((float *)padded, output, (float *)weights,
                                 NULL, 1, w+2, h+2, ow, oh, ci, co);
    else
        conv2d_f32s2_packed_driver((float *)padded, output, (float *)weights,
                                 NULL, 1, w+2, h+2, ow, oh, ci, co);
    // Apply bias and SiLU independently across output rows.
    #pragma omp parallel for schedule(static)
    for (int row = 0; row < oh; row++) {
        float *y = output + (size_t)row * ow * co;
        if (bias)
            for (int p = 0; p < ow; p++)
                for (int c = 0; c < co; c+=8) {
                    float *dst = y + (size_t)p * co + c;
                    _mm256_storeu_ps(dst, _mm256_add_ps(_mm256_loadu_ps(dst),
                                                      _mm256_loadu_ps(bias+c)));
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
