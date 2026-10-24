#include "conv_block.h"
#include "conv.h"
#include "kernels.h"

/* Chris: Compose conv2d_f32 from conv.h with SiLU; use exported BN-folded weights. Preserve the existing convolution ABI.
 * TODO: Implement after agreeing on the contract in conv_block.h.
 */
