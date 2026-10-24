#ifndef FASTCODE_CONV_H
#define FASTCODE_CONV_H
/* Experimental FP32 microkernel API: contiguous NCHW input/output, OIHW weights.
 * ni is a ZERO-BASED BATCH INDEX, not the number of images. x/y are full batch
 * bases. Computes row 0, columns [0,48), for every output channel of image ni.
 * Requires s=1, no padding, positive dimensions, co divisible by 8, wo>=48,
 * ho=hi-k+1, wo=wi-k+1. b is unused: this kernel computes without bias.
 * Buffers must not overlap. Other outputs are untouched. Requires AVX-512F.
 * This experimental signature replaces the former full-convolution ABI;
 * existing full-model callers must be adapted before using this kernel.
 */
void conv2d_f32(float *x, float *y, float *w, float *b,
                int ni, int wi, int hi, int wo, int ho,
                int ci, int co, int s, int k);
#endif
