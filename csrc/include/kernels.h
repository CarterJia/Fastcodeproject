#ifndef FASTCODE_KERNELS_H
#define FASTCODE_KERNELS_H

#include <stddef.h>

/* Proposed shared contracts: FP32, contiguous buffers, caller-owned output.
 * Input and output buffers must not overlap. No allocation or timing inside
 * kernels. Convolution (see conv.h), max pooling, and SiLU are implemented.
 */

/* Chris: the existing convolution ABI is declared in conv.h.
 * Layers reuse conv2d_f32; do not duplicate its declaration here.
 */

/* Ray: unchecked AVX2 5x5 stride-1 max pool, negative-infinity padding.
 * Use the checked layer API in maxpool.h to validate dimensions and workspace.
 * Input/output: disjoint contiguous [channels,h,w], finite FP32 values.
 * Dimensions must be positive, h <= INT_MAX-4, (h+4)*w <= INT_MAX, and
 * channels*(h+4)*w <= SIZE_MAX/sizeof(float). Scratch is disjoint from both
 * tensors and contains at least (h+4)*w floats. No validation or allocation.
 */
void maxpool5x5_kernel_f32(const float *input, float *output, int channels,
                           int h, int w, float *scratch);

/* Shared elementwise operations; count is the number of float elements.
 * SiLU supports Conv blocks, residual addition supports Carter's C2f,
 * and sigmoid supports Detect (owner TBD).
 */
/* SiLU: compile with AVX2+FMA for vector polynomial exp + VDIVPS;
 * otherwise uses the portable scalar baseline. No approximate reciprocal.
 */
void silu_f32(const float *input, float *output, size_t count);
/* Stable scalar reference retained for validation and benchmarking. */
void silu_f32_scalar(const float *input, float *output, size_t count);
void sigmoid_f32(const float *input, float *output, size_t count);
void residual_add_f32(const float *a, const float *b,
                      float *output, size_t count);
/* Detect (owner TBD): decode DFL distances into input-pixel coordinates.
 * distances: [4, count], channel order l, t, r, b, in grid units.
 * anchor_x, anchor_y: [count], grid coordinates including the 0.5 offset.
 * strides: [count], input pixels per grid step (8, 16, or 32).
 * output: [4, count], channel order cx, cy, w, h.
 * Candidate order is P3, P4, P5, with row-major positions within each scale.
 * Confirm this boundary with the Detect owner before implementing DFL and decode.
 */
void box_decode_f32(const float *distances,
                    const float *anchor_x, const float *anchor_y,
                    const float *strides, float *output, size_t count);
#endif
