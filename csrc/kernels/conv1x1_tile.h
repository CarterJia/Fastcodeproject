#ifndef FASTCODE_CONV1X1_TILE_H
#define FASTCODE_CONV1X1_TILE_H
#include <immintrin.h>
#include <stddef.h>

/* Complete-plane extension of tests/conv_microkernel/conv_avx256.c's 4x24
 * register tile: 12 independent FMA accumulators, three inputs, one weight.
 * Spatial positions may cross row boundaries because the kernel is 1x1.
 */
static inline __attribute__((always_inline, target("avx2,fma")))
void conv1x1_tile4x24(const float *input, float *output, const float *weight,
                    const float *bias, int ci, size_t input_pitch, size_t output_pitch) {
    __m256 a[4][3];
    #pragma GCC unroll 4
    for (int o = 0; o < 4; ++o) {
        const __m256 b = _mm256_set1_ps(bias ? bias[o] : 0.0f);
        #pragma GCC unroll 3
        for (int j = 0; j < 3; ++j) a[o][j] = b;
    }
    for (int c = 0; c < ci; ++c) {
        const float *x = input + (size_t)c * input_pitch;
        const __m256 x0 = _mm256_loadu_ps(x);
        const __m256 x1 = _mm256_loadu_ps(x + 8);
        const __m256 x2 = _mm256_loadu_ps(x + 16);
        #pragma GCC unroll 4
        for (int o = 0; o < 4; ++o) {
            const __m256 b = _mm256_broadcast_ss(weight + (size_t)o * ci + c);
            a[o][0] = _mm256_fmadd_ps(x0, b, a[o][0]);
            a[o][1] = _mm256_fmadd_ps(x1, b, a[o][1]);
            a[o][2] = _mm256_fmadd_ps(x2, b, a[o][2]);
        }
    }
    #pragma GCC unroll 4
    for (int o = 0; o < 4; ++o) {
        #pragma GCC unroll 3
        for (int j = 0; j < 3; ++j)
            _mm256_storeu_ps(output + (size_t)o * output_pitch + 8 * j, a[o][j]);
    }
}
#endif
