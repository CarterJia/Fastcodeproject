#ifndef FASTCODE_CONV_NCHW_H
#define FASTCODE_CONV_NCHW_H
/* AVX2/FMA tile: computes 24 adjacent outputs for each group of four channels.
 * k is 1 or 3. The caller supplies valid contiguous input for each load and
 * handles padding/stride. Weights are OIHW; the tile excludes bias and SiLU.
 * ni selects a batch element. wi*hi and wo*ho are the channel strides.
 */
typedef void ConvTile(float *x, float *y, float *w, float *b,
                      int ni, int wi, int hi, int wo, int ho,
                      int ci, int co, int s, int k);
ConvTile conv2d_f32, tile_k1, tile_k3;
#endif
