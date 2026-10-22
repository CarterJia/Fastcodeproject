#ifndef FASTCODE_PYTHON_CONV_ABI_H
#define FASTCODE_PYTHON_CONV_ABI_H
#include <stdint.h>
/* ABI v1: CPU FP32 contiguous NCHW input/output, OIHW weights.
 * Caller allocates output. Buffers do not overlap. Bias may be NULL.
 * Dense convolution only: groups=1, dilation=1, symmetric zero padding.
 * Output H/W = (input + 2*padding - kernel)/stride + 1.
 * Return 0 on success, nonzero on failure. No allocation or activation.
 * All dimensions are positive; padding is nonnegative.
 */
int conv2d_f32(const float *input, const float *weight, const float *bias,
               float *output, int64_t n, int64_t cin, int64_t hin, int64_t win,
               int64_t cout, int64_t kh, int64_t kw,
               int64_t sh, int64_t sw, int64_t ph, int64_t pw);
#endif
