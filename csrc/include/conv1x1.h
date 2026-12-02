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
#endif
