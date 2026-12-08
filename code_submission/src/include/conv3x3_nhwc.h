#ifndef FASTCODE_CONV3X3_NHWC_H
#define FASTCODE_CONV3X3_NHWC_H

/* OIHW -> [co/16,3,3,ci,16], using 9*ci*co floats. co must be a multiple of 16. */
void conv3x3_pack_weights_nhwc_f32(float *packed, const float *weights, int ci, int co);

/* Input is NHWC [h+2,w+2,ci] with a zero halo. Output is NHWC [ceil(h/stride),ceil(w/stride),co].
 * Requires stride 1 or 2, output width >= 5, co divisible by 16, and separate input/output buffers. */
void conv3x3_nhwc_silu_f32(const float *padded, float *output,
                                  const float *weights, const float *bias,
                                  int h, int w, int ci, int co, int stride);
void conv3x3_stride1_nhwc_silu_f32(const float *padded, float *output,
                                  const float *weights, const float *bias,
                                  int h, int w, int ci, int co);
#endif
