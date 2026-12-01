#include "model.h"
#include "model_layout.h"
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

void yolo_model_destroy(YoloModel *model)
{
    if (model) free(model->parameters);
    free(model);
}
