#ifndef CONV1X1_AVX2_EXPERIMENT_H
#define CONV1X1_AVX2_EXPERIMENT_H
#include <stddef.h>

/* Pure FP32 Conv1x1: NCHW activations, OIHW weights, stride/groups/dilation=1,
 * padding=0. No bias, SiLU or packing. Requires x86-64 AVX2/FMA.
 * Caller supplies finite data and adequately sized, nonoverlapping buffers.
 * Returns 0 on success, 1 for null pointers, nonpositive/overflowing dimensions.
 * Output is overwritten, not accumulated into caller's existing values. */
typedef int (*conv1x1_fn)(const float *, const float *, float *,
                         int, int, int, int, int);
int conv1x1_5x16(const float *x, const float *w, float *y,
                 int batch, int cin, int cout, int h, int width);
int conv1x1_6x16(const float *x, const float *w, float *y,
                 int batch, int cin, int cout, int h, int width);

/* Vanilla full tile: original NCHW input/output, weights [4][cin].
 * cin>0, spatial>=24; x/y start at a position with 24 valid floats remaining
 * in each channel. No packing, allocation, validation or tail handling.
 * spatial is the channel memory pitch H*W; convolution stride remains 1. */
void conv1x1_tile_4x24(const float *x, const float *w, float *y,
                     size_t cin, size_t spatial);

/* 4x24 panels: input packed[ic*24+p]=x[ic*source_stride+p] (p<24),
 * weights packed[ic*4+oc]=weights[oc*cin+ic] (oc<4).
 * cin>0, source_stride>=24, adequate nonoverlapping buffers are required.
 * Source may start at any valid 24-position tile. No allocation or validation.
 * Consumer uses spatial ONLY for output channel pitch; input pitch is 24. */
void conv1x1_pack_input_24(const float *x, float *packed, size_t cin, size_t source_stride);
void conv1x1_pack_weights_4(const float *weights, float *packed, size_t cin);
void conv1x1_tile_4x24_both_packed(const float *x, const float *weights, float *y,
                                 size_t cin, size_t spatial);

/* Full-tile helpers exposed for assembly inspection. No validation/tail handling.
 * x/y point at spatial p of the first input/output channel; w at filter oc.
 * x/y channel stride is spatial floats. cin>0 and spatial>=16 are preconditions. */
void conv1x1_tile_5x16(const float *x, const float *w, float *y,
                     size_t cin, size_t spatial);
void conv1x1_tile_6x16(const float *x, const float *w, float *y,
                     size_t cin, size_t spatial);
/* Packed helpers share the full-tile preconditions above. Each pack helper
 * reads exactly Mr*cin floats in [Mr][cin] order and writes Mr*cin floats in
 * [cin][Mr] order. Source and scratch must not overlap; caller allocates scratch.
 * Packed tiles read this scratch layout. Helpers do not allocate or validate. */
void conv1x1_pack_weights_5(const float *weights, float *packed, size_t cin);
void conv1x1_pack_weights_6(const float *weights, float *packed, size_t cin);
void conv1x1_tile_5x16_packed(const float *x, const float *packed, float *y,
                            size_t cin, size_t spatial);
void conv1x1_tile_6x16_packed(const float *x, const float *packed, float *y,
                            size_t cin, size_t spatial);
/* Pack one input tile as packed[ic*16+p] = x[ic*source_stride+p], p=0..15.
 * cin>0, source_stride>=16; source/destination adequately sized, nonoverlapping.
 * Input may point into a channel if its next 16 floats are valid. No validation. */
void conv1x1_pack_input_16(const float *x, float *packed, size_t cin, size_t source_stride);
/* Compact-input tile consumers: x is [cin][16], spatial is OUTPUT stride only.
 * _input_packed expects original [Mr][cin] weights;
 * _both_packed expects packed [cin][Mr] weights. Same full-tile preconditions. */
void conv1x1_tile_5x16_input_packed(const float *x, const float *w, float *y,
                                  size_t cin, size_t spatial);
void conv1x1_tile_6x16_input_packed(const float *x, const float *w, float *y,
                                  size_t cin, size_t spatial);
void conv1x1_tile_5x16_both_packed(const float *x, const float *w, float *y,
                                 size_t cin, size_t spatial);
void conv1x1_tile_6x16_both_packed(const float *x, const float *w, float *y,
                                 size_t cin, size_t spatial);
/* Vanilla 10x8: original [10][cin] weights, no packing. Input/output channel
 * stride spatial>=8; cin>0; adequately sized nonoverlapping finite buffers.
 * Computes exactly ten channels x eight positions and overwrites output. */
void conv1x1_tile_10x8(const float *x, const float *weights, float *y,
                      size_t cin, size_t spatial);
/* Same contracts as the compact16 helpers, but packed input is [cin][8]
 * and source_stride>=8 (output spatial>=8).
 * _10x8_input_packed uses original [10][cin] weights and spatial OUTPUT stride. */
void conv1x1_pack_input_8(const float *x, float *packed, size_t cin, size_t source_stride);
void conv1x1_tile_10x8_input_packed(const float *x, const float *weights, float *y,
                                   size_t cin, size_t spatial);
/* Ten-filter weight panel [cin][10]; same nonoverlap/buffer contracts as above.
 * Both-packed input is [cin][8]; spatial is the OUTPUT channel stride (>=8). */
void conv1x1_pack_weights_10(const float *weights, float *packed, size_t cin);
void conv1x1_tile_10x8_both_packed(const float *x, const float *weights, float *y,
                                 size_t cin, size_t spatial);
/* Weight-only full tiles: original x/y channel pitch spatial, weights [cin][Mr].
 * cin>0, spatial>=Nr; pointers start at a valid full tile. No tail handling. */
void conv1x1_tile_4x24_packed(const float *x, const float *w, float *y,
                            size_t cin, size_t spatial);
void conv1x1_tile_10x8_packed(const float *x, const float *w, float *y,
                            size_t cin, size_t spatial);
/* Input-only 4x24: x=[cin][24], original w=[4][cin]; spatial is OUTPUT pitch.
 * cin>0, spatial>=24, adequate nonoverlapping full-tile buffers required. */
void conv1x1_tile_4x24_input_packed(const float *x, const float *w, float *y,
                                  size_t cin, size_t spatial);
#endif
