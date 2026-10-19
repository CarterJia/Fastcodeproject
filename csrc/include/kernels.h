#ifndef FASTCODE_KERNELS_H
#define FASTCODE_KERNELS_H

#include <stddef.h>

/* Proposed shared contracts: FP32, contiguous buffers, caller-owned output.
 * Input and output buffers must not overlap. No allocation or timing inside
 * kernels. Implementations are intentionally absent in this skeleton.
 */

/* Person 1: dense NCHW convolution, groups=1, dilation=1, OIHW weights.
 * TODO: Agree on convolution shape and parameter structs before implementation.
 */

/* Person 2: maxpool, DFL, nearest upsample, and concatenation.
 * TODO: Agree on shape, axis, and DFL output layout contracts.
 */

/* Person 3: elementwise operations; count is the number of float elements. */
void silu_f32(const float *input, float *output, size_t count);
void sigmoid_f32(const float *input, float *output, size_t count);
void residual_add_f32(const float *a, const float *b,
                      float *output, size_t count);

/* Person 3: decode DFL distances into input-pixel coordinates.
 * distances: [4, count], channel order l, t, r, b, in grid units.
 * anchor_x, anchor_y: [count], grid coordinates including the 0.5 offset.
 * strides: [count], input pixels per grid step (8, 16, or 32).
 * output: [4, count], channel order cx, cy, w, h.
 * Candidate order is P3, P4, P5, with row-major positions within each scale.
 * Confirm this boundary with Person 2 before implementing DFL and decode.
 */
void box_decode_f32(const float *distances,
                    const float *anchor_x, const float *anchor_y,
                    const float *strides, float *output, size_t count);

#endif
