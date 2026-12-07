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
 * otherwise uses the portable scalar baseline. Exact in-place use is supported.
 */
void silu_f32(const float *input, float *output, size_t count);
/* Stable scalar reference retained for validation and benchmarking. */
void silu_f32_scalar(const float *input, float *output, size_t count);
void sigmoid_f32(const float *input, float *output, size_t count);
void residual_add_f32(const float *a, const float *b,
                      float *output, size_t count);
/* Head tensors are channel-major. Logits [4,16,plane] reduce to l,t,r,b
 * distances [4,plane]. Decode writes cx,cy,w,h to this scale's portion of
 * the combined output, using output_stride between its four channels. */
void dfl_f32(const float *logits, float *distances, size_t plane);
/* NHWC logits [plane,4,16] reduce to distances [plane,4]. */
void dfl_nhwc_f32(const float *logits, float *distances, size_t plane);
void box_decode_f32(const float *distances, float *output, size_t output_stride,
                    int height, int width, int stride);
/* Decode contiguous per-pixel distances into the selected output strides. */
void box_decode_nhwc_f32(const float *distances, float *output, size_t pixel_stride,
                         size_t channel_stride, int height, int width, int stride);
#endif
