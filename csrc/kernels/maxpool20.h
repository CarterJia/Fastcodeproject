#ifndef FASTCODE_MAXPOOL20_H
#define FASTCODE_MAXPOOL20_H

#include "maxpool20_step.h"
#include <math.h>
#include <stddef.h>

// SPPF's 20x20 NCHW maps: no packing, no masked/scalar MAXs, every YMM lane
// contributes to an output. Alignment is not required for correctness; 64-byte
// aligned caller allocations avoid split accesses and give the measured rate.
static inline __attribute__((always_inline, target("avx2")))
void maxpool20_kernel(const float *input, float *output, int channels, float *scratch) {
    for (int offset = 0; offset < 40; offset += 8) {
        _mm256_storeu_ps(scratch + offset, _mm256_set1_ps(-INFINITY));
        _mm256_storeu_ps(scratch + 440 + offset, _mm256_set1_ps(-INFINITY));
    }
    for (int channel = 0; channel < channels; ++channel) {
        const float *source = input + (size_t)channel * 400;
        float *destination = output + (size_t)channel * 400;
        maxpool20_horizontal40(source, scratch + 40);
        maxpool20_horizontal40(source + 40, scratch + 80);
        maxpool20_vertical40(scratch, destination);
        for (int row = 4; row < 20; row += 2) {
            maxpool20_step(source + row * 20, destination + (row - 2) * 20,
                           scratch + (row - 2) * 20);
        }
        maxpool20_vertical40(scratch + 360, destination + 360);
    }
}

#endif
