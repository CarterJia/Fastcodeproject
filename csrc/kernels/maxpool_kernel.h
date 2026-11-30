#ifndef FASTCODE_MAXPOOL_KERNEL_H
#define FASTCODE_MAXPOOL_KERNEL_H

#include <immintrin.h>
#include <math.h>

// Compute the first two and last two outputs of a row. Width must be at least 4.
// Pack the two left and two right windows into independent SIMD lanes.
static inline __attribute__((always_inline, target("avx2")))
void maxpool_horizontal_edges(const float *input, float *output, int width) {
    __m128 a = _mm_setr_ps(input[0], input[0], input[width - 4], input[width - 3]);
    __m128 b = _mm_setr_ps(input[1], input[1], input[width - 3], input[width - 2]);
    __m128 c = _mm_setr_ps(input[2], input[2], input[width - 2], input[width - 1]);
    __m128 d = _mm_setr_ps(-INFINITY, input[3], input[width - 1], -INFINITY);
    __m128 result = _mm_max_ps(_mm_max_ps(a, b), _mm_max_ps(c, d));
    _mm_storel_pi((__m64 *)output, result);
    _mm_storeh_pi((__m64 *)(output + width - 2), result);
}

// Eight adjacent horizontal outputs. Input points to the center of lane 0.
static inline __attribute__((always_inline, target("avx2")))
__m256 maxpool_horizontal8(const float *input) {
    __m256 left = _mm256_loadu_ps(input - 2);
    __m256 right = _mm256_loadu_ps(input);

    left = _mm256_max_ps(left, _mm256_loadu_ps(input - 1));
    right = _mm256_max_ps(right, _mm256_loadu_ps(input + 1));
    left = _mm256_max_ps(left, right);
    return _mm256_max_ps(left, _mm256_loadu_ps(input + 2));
}

// Four independent eight-lane reductions. Keep pair maxima independent until
// the merge step, then reuse those registers for the final row and output.
static inline __attribute__((always_inline, target("avx2")))
void maxpool_vertical32(const float *input, float *output, int width) {
    const float *row0 = input;
    const float *row1 = input + width;
    const float *row2 = input + 2 * width;
    const float *row3 = input + 3 * width;
    const float *row4 = input + 4 * width;

    __m256 top0 = _mm256_max_ps(_mm256_loadu_ps(row0), _mm256_loadu_ps(row1));
    __m256 top8 = _mm256_max_ps(_mm256_loadu_ps(row0 + 8), _mm256_loadu_ps(row1 + 8));
    __m256 top16 = _mm256_max_ps(_mm256_loadu_ps(row0 + 16), _mm256_loadu_ps(row1 + 16));
    __m256 top24 = _mm256_max_ps(_mm256_loadu_ps(row0 + 24), _mm256_loadu_ps(row1 + 24));

    __m256 bottom0 = _mm256_max_ps(_mm256_loadu_ps(row2), _mm256_loadu_ps(row3));
    __m256 bottom8 = _mm256_max_ps(_mm256_loadu_ps(row2 + 8), _mm256_loadu_ps(row3 + 8));
    __m256 bottom16 = _mm256_max_ps(_mm256_loadu_ps(row2 + 16), _mm256_loadu_ps(row3 + 16));
    __m256 bottom24 = _mm256_max_ps(_mm256_loadu_ps(row2 + 24), _mm256_loadu_ps(row3 + 24));

    top0 = _mm256_max_ps(top0, bottom0);
    top8 = _mm256_max_ps(top8, bottom8);
    top16 = _mm256_max_ps(top16, bottom16);
    top24 = _mm256_max_ps(top24, bottom24);

    top0 = _mm256_max_ps(top0, _mm256_loadu_ps(row4));
    top8 = _mm256_max_ps(top8, _mm256_loadu_ps(row4 + 8));
    top16 = _mm256_max_ps(top16, _mm256_loadu_ps(row4 + 16));
    top24 = _mm256_max_ps(top24, _mm256_loadu_ps(row4 + 24));

    _mm256_storeu_ps(output, top0);
    _mm256_storeu_ps(output + 8, top8);
    _mm256_storeu_ps(output + 16, top16);
    _mm256_storeu_ps(output + 24, top24);
}

// Remaining complete vectors after the 32-output loop.
static inline __attribute__((always_inline, target("avx2")))
__m256 maxpool_vertical8(const float *input, int width) {
    __m256 top = _mm256_loadu_ps(input);
    __m256 bottom = _mm256_loadu_ps(input + 2 * width);
    top = _mm256_max_ps(top, _mm256_loadu_ps(input + width));
    bottom = _mm256_max_ps(bottom, _mm256_loadu_ps(input + 3 * width));
    top = _mm256_max_ps(top, bottom);
    return _mm256_max_ps(top, _mm256_loadu_ps(input + 4 * width));
}

static inline __attribute__((always_inline, target("avx2")))
__m128 maxpool_vertical4(const float *input, int width) {
    __m128 top = _mm_loadu_ps(input);
    __m128 bottom = _mm_loadu_ps(input + 2 * width);
    top = _mm_max_ps(top, _mm_loadu_ps(input + width));
    bottom = _mm_max_ps(bottom, _mm_loadu_ps(input + 3 * width));
    top = _mm_max_ps(top, bottom);
    return _mm_max_ps(top, _mm_loadu_ps(input + 4 * width));
}

#endif
