#ifndef FASTCODE_CONV_BLOCK_H
#define FASTCODE_CONV_BLOCK_H

/* Single-image NCHW, 3x3 OIHW, pad one, stride one or two. YOLOv8n output
 * channels are multiples of four. Computes convolution, bias and SiLU. */
void conv3x3_silu_f32(const float *input, float *output, const float *weights,
                      const float *bias, int ci, int co, int h, int w, int stride);

#endif
