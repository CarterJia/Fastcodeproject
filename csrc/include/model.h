#ifndef FASTCODE_MODEL_H
#define FASTCODE_MODEL_H

#include "tensor.h"
#include <stdbool.h>

enum { YOLO_INPUT_SIDE = 640, YOLO_FEATURES = 22, YOLO_CONVOLUTIONS = 63,
       YOLO_CLASSES = 80, YOLO_BOX_BINS = 16 };

typedef struct {
    int cin, cout, kernel;
    float *weight, *bias;
    float *nhwc_weight;
} YoloConv;

/* Single-image YOLOv8n. All pointers are views owned by this model.
 * parameters stores each convolution's OIHW weights followed by its bias.
 * first_conv[i] indexes the first convolution of module i (22 is Detect).
 * predictions uses [1, 4 + classes, 1, candidates] in contiguous storage. */
typedef struct {
    Tensor input, features[YOLO_FEATURES], predictions;
    size_t first_conv[YOLO_FEATURES + 1];
    YoloConv conv[YOLO_CONVOLUTIONS];
    float *parameters, *scratch;
    size_t parameter_count, scratch_count;
    float *nhwc_memory, *nhwc_workspace;
    float *native_memory, *native_padding, *native_scratch;
    bool native_nhwc, native_nhwc_io;
} YoloModel;

/* Allocate once. Fill parameters and input.data before using the model. */
YoloModel *yolo_model_create(void);
/* Enable the NHWC Detect tail. Call after loading or changing parameters.
 * Packs weights and allocates reusable workspace. 0 on success. */
int yolo_model_prepare_nhwc_detect(YoloModel *model);
/* Use the NHWC 6x16 kernel at every Conv1x1, including the Detect tail.
 * Call after loading or updating OIHW parameters. Returns 0 on success. */
int yolo_model_prepare_nhwc(YoloModel *model);
/* Pack all kernels and enable an NHWC feature graph. Input remains NCHW.
 * After forward, features[i].data uses NHWC while predictions keep their
 * public layout. As with other modes, prepare again after changing weights. */
int yolo_model_prepare_native_nhwc(YoloModel *model);
/* Strict NHWC storage: input.data is [1,640,640,3], and predictions.data
 * is [8400,84]. Tensor dimensions still describe the logical axes. */
int yolo_model_prepare_native_nhwc_io(YoloModel *model);
/* Run one image through Detect and write decoded xywh boxes and class scores
 * into predictions. Reuse the model for sequential images. Returns 0 on success. */
int yolo_model_forward(YoloModel *model);
void yolo_model_destroy(YoloModel *model);

#endif
