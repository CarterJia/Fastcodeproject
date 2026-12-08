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

/* Current AVX2 3x3 stride-1 APIs; see conv.c for full buffer requirements.
 * Both tile methods write five pixels across all output channels.
 * First method uses HWIO weights; packed methods use [co/16][3][3][ci][16].
 * All use spatially padded NHWC input and NHWC output; b is unused. */
void conv2d_f32s1(float *x, float *y, float *w, float *b,
    int in, int iw, int ih, int wi, int hi, int wo, int ho, int ci, int co, int s, int k);
void conv2d_f32s1_packed(float *x, float *y, float *w, float *b,
    int in, int iw, int ih, int wi, int hi, int wo, int ho, int ci, int co, int s, int k);
/* Full batch; n is a count. Requires wo >= 5, co%16 == 0. */
void conv2d_f32s1_packed_driver(float *x, float *y, float *w, float *b,
    int n, int wi, int hi, int wo, int ho, int ci, int co);

/* Stride-2 full batch, same packed weights and padded NHWC layout.
 * Requires wo >= 5, hi >= 2*ho+1, wi >= 2*wo+1, co%16 == 0. */
void conv2d_f32s2_packed_driver(float *x, float *y, float *w, float *b,
    int n, int wi, int hi, int wo, int ho, int ci, int co);

/* HWIO -> [co/16][3][3][ci][16]; caller provides 9*ci*co floats.
 * ci/co positive, co divisible by 16, source and destination must not overlap. */
void pack_weights(float* pack_w, const float* w, int ci, int co);

/* NHWC -> NHWC with a one-pixel zero border. hi/wi are unpadded.
 * Caller provides n*(hi+2)*(wi+2)*ci floats; buffers must not overlap. */
void pad_input(float* pad_x, const float* x, int n, int ci, int hi, int wi);

typedef void ConvTile(float *x, float *y, float *w, float *b,
    int ni, int wi, int hi, int wo, int ho, int ci, int co, int s, int k);
ConvTile tile_k1, tile_k3;
#endif
