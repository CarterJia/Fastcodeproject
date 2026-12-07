#include "conv1x1.h"
#include "conv1x1_tile.h"
#include "kernels.h"

#include <math.h>
#include <stdint.h>
#include <string.h>
#ifdef _OPENMP
#include <omp.h>
#endif

enum { TILE_WIDTH = 24, TILE_CHANNELS = 4 };

size_t conv1x1_pack_floats(int ci, size_t plane)
{
    if (ci < 1 || !plane)
        return 0;
    const size_t panels = 1 + (plane - 1) / TILE_WIDTH;
    const size_t limit = SIZE_MAX / sizeof(float);
    if (panels > limit / TILE_WIDTH / (size_t)ci)
        return 0;
    return panels * TILE_WIDTH * (size_t)ci;
}

/* Vector/scalar remainder reads exactly the live positions in each channel. */
static inline __attribute__((always_inline, target("avx2,fma")))
void conv1x1_tail(const float *input, float *output, const float *weight,
                 float bias, int ci, size_t pitch, size_t count)
{
    size_t p = 0;
    for (; p + 8 <= count; p += 8) {
        __m256 sum = _mm256_set1_ps(bias);
        for (int c = 0; c < ci; ++c)
            sum = _mm256_fmadd_ps(_mm256_loadu_ps(input + (size_t)c * pitch + p),
                                  _mm256_set1_ps(weight[c]), sum);
        _mm256_storeu_ps(output + p, sum);
    }
    for (; p < count; ++p) {
        float sum = bias;
        for (int c = 0; c < ci; ++c)
            sum = fmaf(input[(size_t)c * pitch + p], weight[c], sum);
        output[p] = sum;
    }
}

__attribute__((target("avx2,fma")))
static void conv1x1_channels(const float *input, float *output, const float *weight,
                            const float *bias, int ci, int channels, size_t plane,
                            bool packed, bool activate)
{
    const size_t pitch = packed ? TILE_WIDTH : plane;
    const size_t step = packed ? (size_t)ci * TILE_WIDTH : TILE_WIDTH;
    const float *panel = input;
    size_t p = 0;
    if (channels == TILE_CHANNELS) {
        for (; p + TILE_WIDTH <= plane; p += TILE_WIDTH, panel += step)
            conv1x1_tile4x24(panel, output + p, weight, bias, ci, pitch, plane);
    }

    /* NCHW channel tails can traverse the remaining plane without a panel boundary. */
    size_t count = plane - p;
    while (count) {
        const size_t width = packed && count > TILE_WIDTH ? TILE_WIDTH : count;
        for (int o = 0; o < channels; ++o)
            conv1x1_tail(panel, output + (size_t)o * plane + p, weight + (size_t)o * ci,
                         bias ? bias[o] : 0.0f, ci, pitch, width);
        p += width;
        count -= width;
        if (count)
            panel += step;
    }
    if (activate)
        silu_f32(output, output, (size_t)channels * plane);
}

static void conv1x1_run(const float *input, float *output, const float *weight,
                       const float *bias, int ci, int co, size_t plane,
                       bool packed, bool activate)
{
#ifdef _OPENMP
    const int groups = 1 + (co - 1) / TILE_CHANNELS;
    const int max_threads = omp_get_max_threads();
    const int groups_per_thread = 1 + (groups - 1) / max_threads;
    const int threads = 1 + (groups - 1) / groups_per_thread;
    #pragma omp parallel for schedule(static) num_threads(threads) if(threads > 1 && (size_t)co * plane >= 4096)
#endif
    for (size_t o = 0; o < (size_t)co; o += TILE_CHANNELS) {
        const int remaining = co - (int)o;
        const int channels = remaining < TILE_CHANNELS ? remaining : TILE_CHANNELS;
        conv1x1_channels(input, output + o * plane, weight + o * ci,
                         bias ? bias + o : NULL, ci, channels, plane, packed, activate);
    }
}

void conv1x1_kernel_f32(const float *input, float *output, const float *weight,
                       const float *bias, int ci, int co, size_t plane, bool activate)
{
    conv1x1_run(input, output, weight, bias, ci, co, plane, false, activate);
}

void conv1x1_packed_kernel_f32(const float *input, float *output, const float *weight,
                            const float *bias, int ci, int co, size_t plane, float *packed, bool activate)
{
    float *panel = packed;
    for (size_t p = 0; p < plane; p += TILE_WIDTH) {
        const size_t width = plane - p < TILE_WIDTH ? plane - p : TILE_WIDTH;
        for (int c = 0; c < ci; ++c, panel += TILE_WIDTH) {
            memcpy(panel, input + (size_t)c * plane + p, width * sizeof(float));
            if (width < TILE_WIDTH)
                memset(panel + width, 0, (TILE_WIDTH - width) * sizeof(float));
        }
    }
    conv1x1_run(packed, output, weight, bias, ci, co, plane, true, activate);
}

void conv1x1_packed_silu_f32(const float *input, float *output, const float *weight,
                            const float *bias, int ci, int co, size_t plane, float *packed)
{
    conv1x1_packed_kernel_f32(input, output, weight, bias, ci, co, plane, packed, true);
}
