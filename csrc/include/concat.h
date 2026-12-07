#ifndef FASTCODE_CONCAT_H
#define FASTCODE_CONCAT_H

#include "tensor.h"

/* Join equally sized NCHW feature maps along the channel dimension. */
void concat_channels_f32(const Tensor *first, const Tensor *second, Tensor *output);

#endif
