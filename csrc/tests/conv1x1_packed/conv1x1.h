#ifndef CONV1X1_PACKED_H
#define CONV1X1_PACKED_H
#include <stddef.h>

/* Positive dimensions; dense FP32, stride=1, padding=0, no bias/activation.
 * X/Y: contiguous NCHW. W: [Cout][Cin]. Buffers must not overlap.
 * Allocation and packing are deliberately separate from compute. */
typedef struct { int n, ci, co, h, w; } conv1x1_shape;
size_t conv1x1_packed_count(conv1x1_shape s);
void conv1x1_pack(const float *restrict x, float *restrict packed,
                  conv1x1_shape s);
void conv1x1_compute(const float *restrict packed, const float *restrict weight,
                     float *restrict y, conv1x1_shape s);
void conv1x1_scalar(const float *restrict x, const float *restrict weight,
                    float *restrict y, conv1x1_shape s);
#endif
