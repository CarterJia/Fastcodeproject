#include "conv1x1.h"
#include "kernels.h"

#include <immintrin.h>
#include <omp.h>

enum { PIXELS = 6, CHANNELS = 16 };

void conv1x1_pack_weights_nhwc_f32(float *packed, const float *weights, int ci, int co)
{
    for (int c = 0; c < co; c += CHANNELS) {
        const int width = co - c < CHANNELS ? co - c : CHANNELS;
        for (int k = 0; k < ci; ++k)
            for (int lane = 0; lane < width; ++lane)
                packed[(size_t)c * ci + (size_t)k * width + lane] =
                    weights[(size_t)(c + lane) * ci + k];
    }
}

static inline void tile6x16(const float *x, float *y, const float *weights,
                           const float *bias, int ci, int co)
{
    __m256 lo[PIXELS], hi[PIXELS];
    const __m256 bias_lo = bias ? _mm256_loadu_ps(bias) : _mm256_setzero_ps();
    const __m256 bias_hi = bias ? _mm256_loadu_ps(bias + 8) : _mm256_setzero_ps();
    #pragma GCC unroll 6
    for (int p = 0; p < PIXELS; ++p) {
        lo[p] = bias_lo;
        hi[p] = bias_hi;
    }
    #pragma GCC unroll 4
    for (int k = 0; k < ci; ++k) {
        const __m256 wlo = _mm256_loadu_ps(weights + (size_t)k * CHANNELS);
        const __m256 whi = _mm256_loadu_ps(weights + (size_t)k * CHANNELS + 8);
        #pragma GCC unroll 6
        for (int p = 0; p < PIXELS; ++p) {
            const __m256 xp = _mm256_set1_ps(x[(size_t)p * ci + k]);
            lo[p] = _mm256_fmadd_ps(xp, wlo, lo[p]);
            hi[p] = _mm256_fmadd_ps(xp, whi, hi[p]);
        }
    }
    #pragma GCC unroll 6
    for (int p = 0; p < PIXELS; ++p) {
        _mm256_storeu_ps(y + (size_t)p * co, lo[p]);
        _mm256_storeu_ps(y + (size_t)p * co + 8, hi[p]);
    }
}

static void channel_tail(const float *x, float *y, const float *weights,
                         const float *bias, int ci, int co, int c, int count)
{
    const int width = co - c;
    const float *panel = weights + (size_t)c * ci;
    for (int p = 0; p < count; ++p)
        for (int lane = 0; lane < width; ++lane) {
            float acc = bias ? bias[c + lane] : 0.f;
            for (int k = 0; k < ci; ++k)
                acc += x[(size_t)p * ci + k] * panel[(size_t)k * width + lane];
            y[(size_t)p * co + c + lane] = acc;
        }
}

static void edge_pixels(const float *x, float *y, const float *weights,
                        const float *bias, int ci, int co, int count)
{
    for (int p = 0; p < count; ++p) {
        const float *src = x + (size_t)p * ci;
        float *dst = y + (size_t)p * co;
        int c = 0;
        for (; c + CHANNELS <= co; c += CHANNELS) {
            const float *panel = weights + (size_t)c * ci;
            __m256 lo = bias ? _mm256_loadu_ps(bias + c) : _mm256_setzero_ps();
            __m256 hi = bias ? _mm256_loadu_ps(bias + c + 8) : _mm256_setzero_ps();
            for (int k = 0; k < ci; ++k) {
                const __m256 value = _mm256_set1_ps(src[k]);
                lo = _mm256_fmadd_ps(value, _mm256_loadu_ps(panel + (size_t)k * CHANNELS), lo);
                hi = _mm256_fmadd_ps(value, _mm256_loadu_ps(panel + (size_t)k * CHANNELS + 8), hi);
            }
            _mm256_storeu_ps(dst + c, lo);
            _mm256_storeu_ps(dst + c + 8, hi);
        }
        if (c < co)
            channel_tail(src, dst, weights, bias, ci, co, c, 1);
    }
}

void conv1x1_nhwc_f32(const float *input, float *output, const float *packed,
                      const float *bias, int ci, int co, size_t pixels, bool activate)
{
    const size_t tiles = pixels / PIXELS;
    #pragma omp parallel if(tiles > 1 && pixels * (size_t)co >= 4096)
    {
        const size_t thread = (size_t)omp_get_thread_num();
        const size_t threads = (size_t)omp_get_num_threads();
        const size_t group = tiles / threads, extra = tiles % threads;
        const size_t begin = thread * group + (thread < extra ? thread : extra);
        const size_t end = begin + group + (thread < extra);
        for (size_t tile = begin; tile < end; ++tile) {
            const float *x = input + tile * PIXELS * ci;
            float *y = output + tile * PIXELS * co;
            int c = 0;
            for (; c + CHANNELS <= co; c += CHANNELS)
                tile6x16(x, y + c, packed + (size_t)c * ci, bias ? bias + c : NULL, ci, co);
            if (c < co)
                channel_tail(x, y, packed, bias, ci, co, c, PIXELS);
        }
        size_t stop = end * PIXELS;
        if (thread + 1 == threads && stop < pixels) {
            edge_pixels(input + stop * ci, output + stop * co, packed, bias,
                        ci, co, (int)(pixels - stop));
            stop = pixels;
        }
        if (activate && stop > begin * PIXELS) {
            float *dst = output + begin * PIXELS * co;
            silu_f32(dst, dst, (stop - begin * PIXELS) * co);
        }
    }
}
