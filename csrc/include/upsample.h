#ifndef FASTCODE_UPSAMPLE_H
#define FASTCODE_UPSAMPLE_H

#include "tensor.h"

/* Double both spatial dimensions, preserving NCHW channel order. */
void upsample2x_f32(const Tensor *input, Tensor *output);

#endif
