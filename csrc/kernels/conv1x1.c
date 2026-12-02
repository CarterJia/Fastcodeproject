#include "conv1x1.h"
#include "conv1x1_tile.h"
#include <math.h>
#ifdef _OPENMP
#include <omp.h>
#endif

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
static void conv1x1_channels(const float *input, float *output, const float *weight,
    const float *bias, int ci, int channels, size_t plane, bool activate) {
    size_t p = 0;
    if (channels == 4) {
        for (; p + 24 <= plane; p += 24)
            conv1x1_tile4x24(input + p, output + p, weight, bias, ci, plane);
    }
    for (int o = 0; o < channels; ++o)
        conv1x1_tail(input, output + (size_t)o * plane, weight + (size_t)o * ci,
                    bias ? bias[o] : 0.0f, ci, plane, p);
    if (activate)
        for (size_t i = 0; i < (size_t)channels * plane; ++i)
            output[i] = output[i] / (1.0f + expf(-output[i]));
}

void conv1x1_kernel_f32(const float *input, float *output, const float *weight,
    const float *bias, int ci, int co, size_t plane, bool activate) {
    /* Each worker completes convolution and SiLU in its own output planes. */
#ifdef _OPENMP
    const int groups = 1 + (co - 1) / 4;
    const int max_threads = omp_get_max_threads();
    /* Equal-cost channel groups: use the smallest team with the same longest
     * chunk. For example, both 32 and 40 workers need two rounds for 64 groups. */
    const int groups_per_thread = 1 + (groups - 1) / max_threads;
    const int threads = 1 + (groups - 1) / groups_per_thread;
    #pragma omp parallel for schedule(static) num_threads(threads) if(threads > 1 && (size_t)co * plane >= 4096)
#endif
    for (size_t o = 0; o < (size_t)co; o += 4) {
        int channels = co - (int)o;
        conv1x1_channels(input, output + o * plane, weight + o * ci,
                         bias ? bias + o : NULL, ci, channels < 4 ? channels : 4, plane, activate);
    }
}
