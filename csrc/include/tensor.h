#ifndef FASTCODE_TENSOR_H
#define FASTCODE_TENSOR_H

#include <stddef.h>

/* Contiguous FP32 storage in NCHW order. Ownership is managed by the caller. */
typedef struct {
    float *data;
    size_t n, c, h, w;
} Tensor;

/* TODO: Define allocation and release APIs before implementing tensor.c. */
#endif
