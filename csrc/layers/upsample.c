#include "upsample.h"

#include <string.h>

void upsample2x_f32(const Tensor *input, Tensor *output)
{
    for (size_t c = 0; c < input->n * input->c; ++c) {
        for (size_t y = 0; y < input->h; ++y) {
            const float *src = input->data + (c * input->h + y) * input->w;
            float *dst = output->data + (c * output->h + 2 * y) * output->w;
            for (size_t x = 0; x < input->w; ++x)
                dst[2*x] = dst[2*x + 1] = src[x];
            memcpy(dst + output->w, dst, output->w * sizeof(float));
        }
    }
}
