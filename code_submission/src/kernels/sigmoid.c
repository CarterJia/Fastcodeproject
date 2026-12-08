#include "kernels.h"

#include <math.h>

void sigmoid_f32(const float *input, float *output, size_t count)
{
    for (size_t i = 0; i < count; ++i) {
        float z = expf(-fabsf(input[i]));
        output[i] = (input[i] < 0.0f ? z : 1.0f) / (1.0f + z);
    }
}
