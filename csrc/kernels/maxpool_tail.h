#ifndef FASTCODE_MAXPOOL_TAIL_H
#define FASTCODE_MAXPOOL_TAIL_H

#include "maxpool_kernel.h"

// Only active lanes access memory; inactive lanes never contribute to outputs.
static inline __attribute__((always_inline, target("avx2")))
__m256i maxpool_lane_mask(int count) {
    return _mm256_cmpgt_epi32(_mm256_set1_epi32(count),
                             _mm256_setr_epi32(0, 1, 2, 3, 4, 5, 6, 7));
}

// Interior remainder: every active lane has all five input columns available.
static inline __attribute__((always_inline, target("avx2")))
void maxpool_horizontal_tail(const float *input, float *output, int count) {
    __m256i mask = maxpool_lane_mask(count);
    __m256 left = _mm256_max_ps(_mm256_maskload_ps(input - 2, mask),
                                _mm256_maskload_ps(input - 1, mask));
    __m256 right = _mm256_max_ps(_mm256_maskload_ps(input, mask),
                                 _mm256_maskload_ps(input + 1, mask));
    __m256 result = _mm256_max_ps(_mm256_max_ps(left, right),
                                  _mm256_maskload_ps(input + 2, mask));
    _mm256_maskstore_ps(output, mask, result);
}

// Widths 1..3: explicit padding makes the ordinary packed horizontal kernel safe.
static inline __attribute__((always_inline, target("avx2")))
void maxpool_horizontal_narrow(const float *input, float *output, int width) {
    float padded[12];
    for (int i = 0; i < 12; ++i) {
        padded[i] = -INFINITY;
    }
    for (int i = 0; i < width; ++i) {
        padded[i + 2] = input[i];
    }
    _mm256_maskstore_ps(output, maxpool_lane_mask(width),
                        maxpool_horizontal8(padded + 2));
}

static inline __attribute__((always_inline, target("avx2")))
void maxpool_vertical_tail(const float *input, float *output, int width, int count) {
    __m256i mask = maxpool_lane_mask(count);
    __m256 top = _mm256_max_ps(_mm256_maskload_ps(input, mask),
                               _mm256_maskload_ps(input + width, mask));
    __m256 bottom = _mm256_max_ps(_mm256_maskload_ps(input + 2 * width, mask),
                                  _mm256_maskload_ps(input + 3 * width, mask));
    __m256 result = _mm256_max_ps(_mm256_max_ps(top, bottom),
                                  _mm256_maskload_ps(input + 4 * width, mask));
    _mm256_maskstore_ps(output, mask, result);
}

#endif
