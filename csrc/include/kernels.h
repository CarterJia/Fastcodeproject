#ifndef FASTCODE_KERNELS_H
#define FASTCODE_KERNELS_H

#include <stddef.h>

/* Proposed shared contracts: FP32, contiguous buffers, caller-owned output.
 * Input and output buffers must not overlap. No allocation or timing inside
 * kernels. Convolution (see conv.h) and SiLU are implemented; other
 * declarations remain proposed contracts.
 */

/* Chris: the existing convolution ABI is declared in conv.h.
 * Layers reuse conv2d_f32; do not duplicate its declaration here.
 */

/* Ray: maxpool for SPPF. Detect owner TBD: DFL.
 * TODO: Agree on maxpool shape and DFL output layout contracts.
 * Upsample and concat now belong to layers/ and have separate headers.
 */

/* Shared elementwise operations; count is the number of float elements.
 * SiLU supports Conv blocks, residual addition supports Carter's C2f,
 * and sigmoid supports Detect (owner TBD).
 */
/* SiLU: compile with AVX2+FMA for vector polynomial exp + VDIVPS;
 * otherwise uses the portable scalar baseline. No approximate reciprocal.
 */
void silu_f32(const float *input, float *output, size_t count);
/* Original one-vector implementation retained for controlled benchmarks. */
void silu_f32_vector8(const float *input, float *output, size_t count);
/* Previous stage-by-stage 40-output schedule, for controlled benchmarks. */
void silu_f32_staged40(const float *input, float *output, size_t count);
/* Experimental 4/3-vector schedules with 3/6 register-cached constants. */
void silu_f32_vector32c3(const float *input, float *output, size_t count);
void silu_f32_vector24c6(const float *input, float *output, size_t count);
/* Five-vector A and A+B experiments; default silu_f32 is unchanged. */
void silu_f32_mask40(const float *input, float *output, size_t count);
void silu_f32_sched40(const float *input, float *output, size_t count);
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
