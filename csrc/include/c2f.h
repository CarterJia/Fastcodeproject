#ifndef FASTCODE_C2F_H
#define FASTCODE_C2F_H

#include "tensor.h"

/* Independent scalar reference, with no dependency on the optimized Conv API.
 * FP32 contiguous NCHW activations and OIHW weights; groups=stride=dilation=1.
 * All convolutions use BN-folded weights/bias followed by SiLU.
 */
typedef struct {
    int cin, cout, hidden, blocks, shortcut;
} C2fConfig;

typedef struct {
    const float *weight;
    const float *bias; /* NULL means zero bias. */
} C2fConvWeights;

typedef struct {
    C2fConvWeights cv1, cv2; /* Each [hidden, hidden, 3, 3]. */
} C2fBottleneckWeights;

typedef struct {
    C2fConvWeights cv1; /* [2*hidden, cin, 1, 1]. */
    C2fConvWeights cv2; /* [cout, (2+blocks)*hidden, 1, 1]. */
    const C2fBottleneckWeights *bottlenecks; /* blocks entries. */
} C2fWeights;

/* Workspace is reused across batch elements; returns float count, not bytes.
 * Returns 0 for invalid/overflowing dimensions. YOLOv8n uses hidden=cout/2.
 */
size_t c2f_workspace_floats(const C2fConfig *config, int h, int w);

typedef void C2fConvSilu(const float *input, float *output, int ci, int co,
                         int h, int w, int k, C2fConvWeights weights);
typedef void C2fConvSiluWithContext(const float *input, float *output, int ci, int co,
                                    int h, int w, int k, C2fConvWeights weights,
                                    void *context);
/* Common split, bottleneck, residual and concatenation sequence. */
int c2f_forward(const float *input, float *output, int batch, int h, int w,
                const C2fConfig *config, const C2fWeights *weights,
                float *scratch, size_t scratch_floats, C2fConvSilu *convolve);
int c2f_forward_with_context(const float *input, float *output, int batch, int h, int w,
                             const C2fConfig *config, const C2fWeights *weights,
                             float *scratch, size_t scratch_floats,
                             C2fConvSiluWithContext *convolve, void *context);

/* Output: [batch, cout, h, w]. Caller owns all buffers; input, output,
 * weights and scratch must not overlap. No allocation or I/O occurs here.
 * Return 0 on success, 1 on invalid arguments. The caller is responsible for
 * providing correctly sized input/output/weight buffers and finite values.
 */
int c2f_forward_scalar(const float *input, float *output,
                       int batch, int h, int w,
                       const C2fConfig *config, const C2fWeights *weights,
                       float *scratch, size_t scratch_floats);

#endif
