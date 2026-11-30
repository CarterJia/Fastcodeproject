#include "conv1x1.h"
#include "conv1x1_tile.h"
#include <math.h>

/* Vector/scalar remainder covers spatial and output-channel edges exactly. */
static inline __attribute__((always_inline, target("avx2,fma")))
void conv1x1_tail(const float *input, float *output, const float *weight,
                 float bias, int ci, size_t plane, size_t start) {
    size_t p = start;
    for (; p + 8 <= plane; p += 8) {
        __m256 sum = _mm256_set1_ps(bias);
        for (int c = 0; c < ci; ++c)
            sum = _mm256_fmadd_ps(_mm256_loadu_ps(input + (size_t)c * plane + p),
                                  _mm256_set1_ps(weight[c]), sum);
        _mm256_storeu_ps(output + p, sum);
    }
    for (; p < plane; ++p) {
        float sum = bias;
        for (int c = 0; c < ci; ++c)
            sum = fmaf(input[(size_t)c * plane + p], weight[c], sum);
        output[p] = sum;
    }
}

__attribute__((target("avx2,fma")))
void conv1x1_silu_kernel_f32(const float *input, float *output,
    const float *weight, const float *bias, int ci, int co, size_t plane) {
    int o = 0;
    for (; o <= co - 4; o += 4) {
        size_t p = 0;
        for (; p + 24 <= plane; p += 24)
            conv1x1_tile4x24(input + p, output + (size_t)o * plane + p,
                            weight + (size_t)o * ci, bias ? bias + o : NULL, ci, plane);
        for (int j = 0; j < 4; ++j)
            conv1x1_tail(input, output + (size_t)(o + j) * plane,
                weight + (size_t)(o + j) * ci, bias ? bias[o + j] : 0.0f, ci, plane, p);
    }
    for (; o < co; ++o)
        conv1x1_tail(input, output + (size_t)o * plane, weight + (size_t)o * ci,
                    bias ? bias[o] : 0.0f, ci, plane, 0);
    for (size_t i = 0; i < (size_t)co * plane; ++i)
        output[i] = output[i] / (1.0f + expf(-output[i]));
}
