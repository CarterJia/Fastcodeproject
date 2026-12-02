#include "detect.h"
#include "conv_block.h"
#include "conv1x1.h"
#include "kernels.h"

/* Each branch has two 3x3 Conv+SiLU blocks and one linear 1x1 projection. */
static void head_branch(const Tensor *input, const YoloConv *w, float *a, float *b)
{
    int h = (int)input->h, width = (int)input->w;
    conv3x3_silu_f32(input->data, a, w[0].weight, w[0].bias, w[0].cin, w[0].cout, h, width, 1);
    conv3x3_silu_f32(a, b, w[1].weight, w[1].bias, w[1].cin, w[1].cout, h, width, 1);
    conv1x1_kernel_f32(b, a, w[2].weight, w[2].bias, w[2].cin, w[2].cout, input->h * input->w, false);
}

void detect_scale_f32(const Tensor *input, const YoloConv *weights, int stride,
                      Tensor *predictions, size_t offset, float *scratch)
{
    size_t plane = input->h * input->w, total = predictions->w;
    float *other = scratch + YOLO_CLASSES * plane;
    float *output = predictions->data + offset;
    head_branch(input, weights, scratch, other);
    dfl_f32(scratch, other, plane);
    box_decode_f32(other, output, total, (int)input->h, (int)input->w, stride);
    head_branch(input, weights + 3, scratch, other);
    for (int c = 0; c < YOLO_CLASSES; ++c)
        sigmoid_f32(scratch + c * plane, output + (4 + c) * total, plane);
}
