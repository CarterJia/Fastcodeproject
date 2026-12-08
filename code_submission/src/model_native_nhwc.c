#include "model_layout.h"
#include "conv1x1.h"
#include "conv.h"
#include "conv3x3_nhwc.h"
#include "kernels.h"
#include "maxpool.h"

#include <stdlib.h>
#include <string.h>

static size_t padded_size(Tensor feature)
{
    return (feature.h + 2) * (feature.w + 2) * feature.c;
}

static size_t max_size(size_t a, size_t b)
{
    return a > b ? a : b;
}

int yolo_model_prepare_native_nhwc(YoloModel *model)
{
    if (!model || yolo_model_prepare_nhwc(model)) return -1;
    if (!model->native_memory) {
        size_t weights = 0;
        for (int i = 0; i < YOLO_CONVOLUTIONS; ++i) {
            const YoloConv *conv = &model->conv[i];
            if (conv->kernel == 3)
                weights += (size_t)conv->cin * conv->cout * 9;
        }
        size_t padding = padded_size(model->input);
        size_t scratch = model->input.h * model->input.w * model->input.c;
        for (int i = 0; i < YOLO_FEATURES; ++i) {
            Tensor feature = model->features[i];
            size_t pixels = feature.h * feature.w;
            padding = max_size(padding, padded_size(feature));
            YoloStage stage = yolo_graph[i];
            if (stage.op == C2F)
                scratch = max_size(scratch, (size_t)(2 * stage.repeats + 5) *
                                            (stage.arg / 2) * pixels);
            if (stage.op == SPPF) {
                const YoloConv *cv1 = &model->conv[model->first_conv[i]];
                scratch = max_size(scratch, (size_t)9 * cv1->cout * pixels);
            }
        }
        for (int scale = 0; scale < YOLO_SCALES; ++scale) {
            Tensor feature = model->features[yolo_scales[scale]];
            Tensor projected = feature;
            projected.c = YOLO_CLASSES;
            padding = max_size(padding, padded_size(projected));
            scratch = max_size(scratch, 2 * projected.c * projected.h * projected.w);
        }
        model->native_memory = aligned_alloc(64, (((weights + padding + scratch) * sizeof(float) + 63) / 64) * 64);
        if (!model->native_memory) return -1;
        model->native_padding = model->native_memory + weights;
        model->native_scratch = model->native_padding + padding;
    }
    float *packed = model->native_memory;
    for (int i = 0; i < YOLO_CONVOLUTIONS; ++i) {
        YoloConv *conv = &model->conv[i];
        if (conv->kernel == 3) {
            conv->nhwc_weight = packed;
            conv3x3_pack_weights_nhwc_f32(packed, conv->weight, conv->cin, conv->cout);
            packed += (size_t)conv->cin * conv->cout * 9;
        }
    }
    model->native_nhwc = true;
    return 0;
}

int yolo_model_prepare_native_nhwc_io(YoloModel *model)
{
    if (yolo_model_prepare_native_nhwc(model)) return -1;
    model->native_nhwc_io = true;
    return 0;
}

static void conv3(const float *x, float *y, const YoloConv *conv, int h, int w,
                  int stride, float *pad)
{
    const size_t channels = (size_t)conv->cin;
    const size_t row = (w + 2) * channels;
    memset(pad, 0, row * sizeof(float));
    memset(pad + (h + 1) * row, 0, row * sizeof(float));
    #pragma omp parallel for schedule(static)
    for (int i = 0; i < h; ++i) {
        float *dst = pad + (i + 1) * row;
        memset(dst, 0, channels * sizeof(float));
        memcpy(dst + channels, x + i * w * channels, w * channels * sizeof(float));
        memset(dst + (w + 1) * channels, 0, channels * sizeof(float));
    }
    conv3x3_nhwc_silu_f32(pad, y, conv->nhwc_weight, conv->bias, h, w,
                          conv->cin, conv->cout, stride);
}

static void conv1(const float *x, float *y, const YoloConv *conv,
                  size_t pixels, bool activate)
{
    conv1x1_nhwc_f32(x, y, conv->nhwc_weight, conv->bias, conv->cin,
                     conv->cout, pixels, activate);
}

/* Compact branch buffers let their convolutions use the existing NHWC kernels.
 * Gather each pixel's channels in model order for the final projection. */
static void gather_branches(const float *branches, float *merged, size_t pixels,
                            int width, int count)
{
    const size_t branch_size = pixels * width;
    #pragma omp parallel for schedule(static)
    for (size_t p = 0; p < pixels; ++p)
        for (int i = 0; i < count; ++i)
            memcpy(merged + (p * count + i) * width,
                   branches + i * branch_size + p * width, width * sizeof(float));
}

static void c2f(const Tensor *input, Tensor *output, C2fConfig cfg,
                const YoloConv *weights, float *scratch, float *pad)
{
    const int h = (int)input->h, w = (int)input->w, hidden = cfg.hidden;
    const size_t pixels = input->h * input->w, branch = pixels * hidden;
    float *temp = scratch + (cfg.blocks + 2) * branch;
    float *merged = temp + branch;
    conv1(input->data, merged, weights, pixels, true);
    #pragma omp parallel for schedule(static)
    for (size_t p = 0; p < pixels; ++p) {
        memcpy(scratch + p * hidden, merged + p * 2 * hidden, hidden * sizeof(float));
        memcpy(scratch + branch + p * hidden, merged + (p * 2 + 1) * hidden,
               hidden * sizeof(float));
    }
    for (int i = 0; i < cfg.blocks; ++i) {
        float *previous = scratch + (i + 1) * branch;
        float *next = previous + branch;
        conv3(previous, temp, weights + 1 + 2 * i, h, w, 1, pad);
        conv3(temp, next, weights + 2 + 2 * i, h, w, 1, pad);
        if (cfg.shortcut) {
            #pragma omp parallel for schedule(static) if(branch >= 4096)
            for (size_t j = 0; j < branch; ++j)
                next[j] += previous[j];
        }
    }
    gather_branches(scratch, merged, pixels, hidden, cfg.blocks + 2);
    conv1(merged, output->data, weights + 1 + 2 * cfg.blocks, pixels, true);
}

static void sppf(const Tensor *input, Tensor *output, const YoloConv *weights,
                 float *scratch)
{
    const int h = (int)input->h, w = (int)input->w, hidden = weights[0].cout;
    const size_t pixels = input->h * input->w, branch = pixels * hidden;
    float *pool = scratch + 4 * branch;
    float *merged = pool + branch;
    conv1(input->data, scratch, weights, pixels, true);
    for (int i = 0; i < 3; ++i)
        maxpool5x5_nhwc_kernel_f32(scratch + i * branch, scratch + (i + 1) * branch,
                                  h, w, hidden, pool);
    gather_branches(scratch, merged, pixels, hidden, 4);
    conv1(merged, output->data, weights + 1, pixels, true);
}

static void concat(const Tensor *a, const Tensor *b, Tensor *out)
{
    const size_t pixels = a->h * a->w;
    #pragma omp parallel for schedule(static)
    for (size_t p = 0; p < pixels; ++p) {
        float *dest = out->data + p * out->c;
        memcpy(dest, a->data + p * a->c, a->c * sizeof(float));
        memcpy(dest + a->c, b->data + p * b->c, b->c * sizeof(float));
    }
}

static void upsample(const Tensor *input, Tensor *output)
{
    const size_t c = input->c;
    #pragma omp parallel for schedule(static)
    for (size_t y = 0; y < input->h; ++y) {
        float *row = output->data + 2 * y * output->w * c;
        for (size_t x = 0; x < input->w; ++x) {
            const float *pixel = input->data + (y * input->w + x) * c;
            memcpy(row + 2 * x * c, pixel, c * sizeof(float));
            memcpy(row + (2 * x + 1) * c, pixel, c * sizeof(float));
        }
        memcpy(row + output->w * c, row, output->w * c * sizeof(float));
    }
}

static void head_branch(const Tensor *input, const YoloConv *weights,
                        float *a, float *b, float *pad)
{
    const int h = (int)input->h, w = (int)input->w;
    conv3(input->data, a, weights, h, w, 1, pad);
    conv3(a, b, weights + 1, h, w, 1, pad);
    conv1(b, a, weights + 2, input->h * input->w, false);
}

static void detect_scale(const Tensor *input, const YoloConv *weights, Tensor *predictions,
                         size_t offset, float *scratch, float *pad, bool nhwc_io)
{
    const size_t pixels = input->h * input->w;
    const size_t pixel_stride = nhwc_io ? predictions->c : 1;
    const size_t channel_stride = nhwc_io ? 1 : predictions->w;
    float *b = scratch + pixels * YOLO_CLASSES;
    float *out = predictions->data + offset * pixel_stride;
    head_branch(input, weights, scratch, b, pad);
    dfl_nhwc_f32(scratch, b, pixels);
    box_decode_nhwc_f32(b, out, pixel_stride, channel_stride, (int)input->h,
                        (int)input->w, YOLO_INPUT_SIDE / (int)input->w);
    head_branch(input, weights + 3, scratch, b, pad);
    /* Write class probabilities directly into the public prediction layout. */
    #pragma omp parallel for schedule(static)
    for (size_t p = 0; p < pixels; ++p) {
        const float *logits = scratch + p * YOLO_CLASSES;
        float *scores_out = out + p * pixel_stride + 4 * channel_stride;
        if (nhwc_io) {
            sigmoid_f32(logits, scores_out, YOLO_CLASSES);
        } else {
            float scores[YOLO_CLASSES];
            sigmoid_f32(logits, scores, YOLO_CLASSES);
            for (int c = 0; c < YOLO_CLASSES; ++c)
                scores_out[c * channel_stride] = scores[c];
        }
    }
}

int yolo_model_forward_native_nhwc(YoloModel *model)
{
    float *scratch = model->native_scratch, *pad = model->native_padding;
    Tensor image = model->input;
    if (!model->native_nhwc_io) {
        image.data = scratch;
        nchw_to_nhwc_f32(model->input.data, image.data, image.h * image.w, (int)image.c);
    }
    const Tensor *input = &image;
    for (int i = 0; i < YOLO_FEATURES; ++i) {
        YoloStage stage = yolo_graph[i];
        Tensor *output = &model->features[i];
        const YoloConv *weights = model->conv + model->first_conv[i];
        switch (stage.op) {
        case CONV:
            conv3(input->data, output->data, weights, (int)input->h, (int)input->w, 2, pad);
            break;
        case C2F:
            c2f(input, output, yolo_c2f_config(i, (int)input->c), weights, scratch, pad);
            break;
        case SPPF:
            sppf(input, output, weights, scratch);
            break;
        case UPSAMPLE:
            upsample(input, output);
            break;
        case CONCAT:
            concat(input, &model->features[stage.arg], output);
            break;
        }
        input = output;
    }
    const YoloConv *head = model->conv + model->first_conv[YOLO_FEATURES];
    size_t offset = 0;
    for (int i = 0; i < YOLO_SCALES; ++i) {
        const Tensor *feature = &model->features[yolo_scales[i]];
        detect_scale(feature, head + 6 * i, &model->predictions, offset, scratch, pad,
                     model->native_nhwc_io);
        offset += feature->h * feature->w;
    }
    return 0;
}
