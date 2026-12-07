#ifndef FASTCODE_TENSOR_H
#define FASTCODE_TENSOR_H

#include <stddef.h>

/* Contiguous FP32 storage in NCHW order. Ownership is managed by the caller. */
typedef struct {
    float *data;
    size_t n, c, h, w;
} Tensor;

/* TODO: Define allocation and release APIs before implementing tensor.c. */
/* Transpose disjoint single-image feature buffers. Pixels is H*W. */
void nchw_to_nhwc_f32(const float *source, float *output, size_t pixels, int channels);
void nhwc_to_nchw_f32(const float *source, float *output, size_t pixels, int channels);

#endif
