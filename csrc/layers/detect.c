#include "detect.h"
#include "conv_block.h"
#include "conv1x1.h"
#include "conv3x3_nhwc.h"
#include "kernels.h"

#include <string.h>

static void pack_padded_input(const float *x, float *padded, int h, int w, int ci)
{
    const size_t row = (size_t)(w + 2) * ci;
    memset(padded, 0, row * sizeof(float));
    memset(padded + (h + 1) * row, 0, row * sizeof(float));
    #pragma omp parallel for schedule(static)
    for (int y = 0; y < h; ++y) {
        float *dst = padded + (y + 1) * row;
        memset(dst, 0, ci * sizeof(float));
        for (int block = 0; block < w; block += 32) {
            const int end = block + 32 < w ? block + 32 : w;
            for (int c = 0; c < ci; ++c) {
                const float *src = x + ((size_t)c * h + y) * w;
                for (int p = block; p < end; ++p)
                    dst[(size_t)(p + 1) * ci + c] = src[p];
            }
        }
        memset(dst + (size_t)(w + 1) * ci, 0, ci * sizeof(float));
    }
}

static void unpack_projection(const float *source, float *output, size_t pixels, int co)
{
    #pragma omp parallel for schedule(static)
    for (size_t block = 0; block < pixels; block += 32) {
        const size_t end = block + 32 < pixels ? block + 32 : pixels;
        for (int c = 0; c < co; ++c)
            for (size_t p = block; p < end; ++p)
                output[(size_t)c * pixels + p] = source[p * co + c];
    }
}

/* Each branch has two 3x3 Conv+SiLU blocks and one linear 1x1 projection. */
static void head_branch(const Tensor *input, const YoloConv *w, float *a, float *b,
                        float *workspace)
{
    int h = (int)input->h, width = (int)input->w;
    size_t pixels = input->h * input->w;
    conv3x3_silu_f32(input->data, a, w[0].weight, w[0].bias, w[0].cin, w[0].cout, h, width, 1);
    if (workspace) {
        pack_padded_input(a, workspace, h, width, w[1].cin);
        conv3x3_stride1_nhwc_silu_f32(workspace, b, w[1].nhwc_weight, w[1].bias,
                                      h, width, w[1].cin, w[1].cout);
        /* The padded input is dead. Reuse its workspace for the projection. */
        conv1x1_nhwc_f32(b, workspace, w[2].nhwc_weight, w[2].bias,
                         w[2].cin, w[2].cout, pixels, false);
        unpack_projection(workspace, a, pixels, w[2].cout);
    } else {
        conv3x3_silu_f32(a, b, w[1].weight, w[1].bias, w[1].cin, w[1].cout, h, width, 1);
        conv1x1_kernel_f32(b, a, w[2].weight, w[2].bias, w[2].cin, w[2].cout, pixels, false);
    }
}

void detect_scale_with_workspace_f32(const Tensor *input, const YoloConv *weights, int stride,
                                     Tensor *predictions, size_t offset, float *scratch,
                                     float *nhwc_workspace)
{
    size_t plane = input->h * input->w, total = predictions->w;
    float *other = scratch + YOLO_CLASSES * plane;
    float *output = predictions->data + offset;
    head_branch(input, weights, scratch, other, nhwc_workspace);
    dfl_f32(scratch, other, plane);
    box_decode_f32(other, output, total, (int)input->h, (int)input->w, stride);
    head_branch(input, weights + 3, scratch, other, nhwc_workspace);
    for (int c = 0; c < YOLO_CLASSES; ++c)
        sigmoid_f32(scratch + c * plane, output + (4 + c) * total, plane);
}

void detect_scale_f32(const Tensor *input, const YoloConv *weights, int stride,
                      Tensor *predictions, size_t offset, float *scratch)
{
    detect_scale_with_workspace_f32(input, weights, stride, predictions, offset, scratch, NULL);
}
