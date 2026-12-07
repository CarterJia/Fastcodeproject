#include "tensor.h"

/* TODO: Implement the interfaces agreed upon in tensor.h. */

void nhwc_to_nchw_f32(const float *source, float *output, size_t pixels, int channels)
{
    #pragma omp parallel for schedule(static)
    for (size_t block = 0; block < pixels; block += 32) {
        const size_t end = block + 32 < pixels ? block + 32 : pixels;
        for (int c = 0; c < channels; ++c)
            for (size_t p = block; p < end; ++p)
                output[(size_t)c * pixels + p] = source[p * channels + c];
    }
}

void nchw_to_nhwc_f32(const float *source, float *output, size_t pixels, int channels)
{
    #pragma omp parallel for schedule(static)
    for (size_t block = 0; block < pixels; block += 32) {
        const size_t end = block + 32 < pixels ? block + 32 : pixels;
        for (int c = 0; c < channels; ++c)
            for (size_t p = block; p < end; ++p)
                output[p * channels + c] = source[(size_t)c * pixels + p];
    }
}
