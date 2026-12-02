#ifndef FASTCODE_DETECT_H
#define FASTCODE_DETECT_H

#include "model.h"

/* Append one scale's box/score columns to the preallocated prediction tensor. */
void detect_scale_f32(const Tensor *input, const YoloConv *weights, int stride,
                      Tensor *predictions, size_t offset, float *scratch);

#endif
