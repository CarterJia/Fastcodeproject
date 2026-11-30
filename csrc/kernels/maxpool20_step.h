#ifndef FASTCODE_MAXPOOL20_STEP_H
#define FASTCODE_MAXPOOL20_STEP_H

#include "maxpool20_horizontal.h"

// Each horizontal producer stores eight adjacent values. Read those same chunks
// before joining half-vectors, avoiding a load that spans two pending stores.
static inline __attribute__((always_inline, target("avx2")))
__m256 maxpool20_row(const float *input, int row) {
    if (row % 2 == 0) {
        return _mm256_loadu_ps(input + 20 * row);
    }
    const float *first = input + 20 * row - 4;
    return _mm256_permute2f128_ps(_mm256_loadu_ps(first),
                                 _mm256_loadu_ps(first + 8), 0x21);
}

// Five independent vectors cover two complete rows, without inactive lanes.
static inline __attribute__((always_inline, target("avx2")))
void maxpool20_vertical40(const float *input, float *output) {
    __m256 maximum[5];
    #pragma GCC unroll 5
    for (int vector = 0; vector < 5; ++vector) {
        maximum[vector] = maxpool20_row(input + 8 * vector, 0);
    }
    #pragma GCC unroll 4
    for (int row = 1; row < 5; ++row) {
        #pragma GCC unroll 5
        for (int vector = 0; vector < 5; ++vector) {
            maximum[vector] = _mm256_max_ps(maximum[vector],
                                           maxpool20_row(input + 8 * vector, row));
        }
    }
    #pragma GCC unroll 5
    for (int vector = 0; vector < 5; ++vector) {
        _mm256_storeu_ps(output + 8 * vector, maximum[vector]);
    }
}

// Advance by two input/output rows. Earlier horizontal rows already occupy
// scratch[0..79]; the new two rows complete both five-row output windows.
static inline __attribute__((always_inline, target("avx2")))
void maxpool20_step(const float *input, float *output, float *scratch) {
    maxpool20_horizontal40(input, scratch + 80);
    maxpool20_vertical40(scratch, output);
}

#endif
