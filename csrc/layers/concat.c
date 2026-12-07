#include "concat.h"

#include <string.h>

void concat_channels_f32(const Tensor *first, const Tensor *second, Tensor *output)
{
    size_t a = first->c * first->h * first->w;
    size_t b = second->c * second->h * second->w;
    for (size_t n = 0; n < first->n; ++n) {
        float *dst = output->data + n * (a + b);
        memcpy(dst, first->data + n * a, a * sizeof(float));
        memcpy(dst + a, second->data + n * b, b * sizeof(float));
    }
}
