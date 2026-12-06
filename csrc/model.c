#include "model.h"
#include "model_layout.h"
#include "conv1x1.h"
#include "conv3x3_nhwc.h"
#include <stdlib.h>

static size_t tensor_count(Tensor tensor)
{
    return tensor.n * tensor.c * tensor.h * tensor.w;
}

YoloModel *yolo_model_create(void)
{
    YoloModel *model = calloc(1, sizeof(*model));
    if (!model) return NULL;
    if (!yolo_model_layout(model)) {
        free(model);
        return NULL;
    }

    size_t floats = model->parameter_count + model->scratch_count +
                    tensor_count(model->input) + tensor_count(model->predictions);
    for (int i = 0; i < YOLO_FEATURES; ++i)
        floats += tensor_count(model->features[i]);
    /* Start the fixed graph's naturally aligned weight and feature planes
     * on a cache-line boundary for the AVX2 kernels. */
    const size_t bytes = floats * sizeof(float);
    model->parameters = aligned_alloc(64, (bytes + 63) / 64 * 64);
    if (!model->parameters) {
        free(model);
        return NULL;
    }

    float *cursor = model->parameters;
    for (int i = 0; i < YOLO_CONVOLUTIONS; ++i) {
        YoloConv *conv = &model->conv[i];
        conv->weight = cursor;
        cursor += (size_t)conv->cout * conv->cin * conv->kernel * conv->kernel;
        conv->bias = cursor;
        cursor += conv->cout;
    }
    model->input.data = cursor;
    cursor += tensor_count(model->input);
    for (int i = 0; i < YOLO_FEATURES; ++i) {
        model->features[i].data = cursor;
        cursor += tensor_count(model->features[i]);
    }
    model->predictions.data = cursor;
    model->scratch = cursor + tensor_count(model->predictions);
    return model;
}

int yolo_model_prepare_nhwc_detect(YoloModel *model)
{
    if (!model) return -1;
    YoloConv *head = model->conv + model->first_conv[YOLO_FEATURES];
    size_t weights = 0, workspace = 0;
    for (int scale = 0; scale < YOLO_SCALES; ++scale) {
        const Tensor *feature = &model->features[yolo_scales[scale]];
        for (int branch = 0; branch < 2; ++branch) {
            const YoloConv *pair = head + 6 * scale + 3 * branch + 1;
            weights += (size_t)pair[0].cin * pair[0].cout * 9;
            weights += (size_t)pair[1].cin * pair[1].cout;
            size_t required = (feature->h + 2) * (feature->w + 2) * pair[0].cin;
            size_t projection = feature->h * feature->w * pair[1].cout;
            if (projection > required) required = projection;
            if (required > workspace) workspace = required;
        }
    }
    if (!model->nhwc_detect_memory) {
        model->nhwc_detect_memory = malloc((weights + workspace) * sizeof(float));
        if (!model->nhwc_detect_memory) return -1;
    }
    float *packed = model->nhwc_detect_memory;
    for (int scale = 0; scale < YOLO_SCALES; ++scale)
        for (int branch = 0; branch < 2; ++branch) {
            YoloConv *pair = head + 6 * scale + 3 * branch + 1;
            pair[0].nhwc_weight = packed;
            conv3x3_pack_weights_nhwc_f32(packed, pair[0].weight, pair[0].cin, pair[0].cout);
            packed += (size_t)pair[0].cin * pair[0].cout * 9;
            pair[1].nhwc_weight = packed;
            conv1x1_pack_weights_nhwc_f32(packed, pair[1].weight, pair[1].cin, pair[1].cout);
            packed += (size_t)pair[1].cin * pair[1].cout;
        }
    model->nhwc_detect_workspace = packed;
    return 0;
}

void yolo_model_destroy(YoloModel *model)
{
    if (!model) return;
    free(model->nhwc_detect_memory);
    free(model->parameters);
    free(model);
}
