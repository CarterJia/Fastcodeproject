#ifndef FASTCODE_DETECT_H
#define FASTCODE_DETECT_H

#include "model.h"

/* Append one scale's box/score columns to the preallocated prediction tensor. */
void detect_scale_f32(const Tensor *input, const YoloConv *weights, int stride,
                      Tensor *predictions, size_t offset, float *scratch);

/* Packed Detect tail, selected when nhwc_workspace is supplied. */
void detect_scale_with_workspace_f32(const Tensor *input, const YoloConv *weights, int stride,
                                     Tensor *predictions, size_t offset, float *scratch,
                                     float *nhwc_workspace);
#endif
