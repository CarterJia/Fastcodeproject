#ifndef FASTCODE_CONV1X1_H
#define FASTCODE_CONV1X1_H
#include <stddef.h>
#include <stdbool.h>

/* Complete single-image 1x1, stride-1 convolution + optional bias and SiLU.
 * Unchecked AVX2/FMA kernel: ci/co/plane positive, correctly sized disjoint
 * buffers, finite FP32 inputs/weights and representable arithmetic required.
 * Input [ci,plane], output [co,plane], weights [co,ci]; bias [co] or NULL.
 * No allocation or packing. Layer callers validate dimensions and overflow.
 */
void conv1x1_kernel_f32(const float *input, float *output, const float *weight,
    const float *bias, int ci, int co, size_t plane, bool activate);

/* Required floats for all [ceil(plane/24)][ci][24] input panels, or zero on overflow. */
size_t conv1x1_pack_floats(int ci, size_t plane);

/* Same convolution contract. Rebuilds the input panels in caller-owned,
 * disjoint storage, then shares them read-only across the output-channel workers.
 * The result includes optional bias and SiLU. */
void conv1x1_packed_kernel_f32(const float *input, float *output, const float *weight,
    const float *bias, int ci, int co, size_t plane, float *packed, bool activate);
void conv1x1_packed_silu_f32(const float *input, float *output, const float *weight,
    const float *bias, int ci, int co, size_t plane, float *packed);
/* Native NHWC [pixels,ci] -> [pixels,co]. Pack OIHW 1x1 weights once into
 * ci*co floats, with each 16-channel group (including a short tail) arranged
 * [ci,group_width]. Forward requires positive shapes and disjoint buffers.
 * Threads own contiguous output-pixel ranges, with optional bias and SiLU. */
void conv1x1_pack_weights_nhwc_f32(float *packed, const float *weights, int ci, int co);
void conv1x1_nhwc_f32(const float *input, float *output, const float *packed,
                      const float *bias, int ci, int co, size_t pixels, bool activate);
#endif
