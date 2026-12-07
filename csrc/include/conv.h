#ifndef FASTCODE_CONV_H
#define FASTCODE_CONV_H

/* Legacy NCHW tile API used by the fallback path and older benchmarks. */
#include "conv_nchw.h"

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

#endif
