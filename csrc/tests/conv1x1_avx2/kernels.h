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
#endif
