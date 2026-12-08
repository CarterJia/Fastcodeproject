#ifndef FASTCODE_MODEL_LAYOUT_H
#define FASTCODE_MODEL_LAYOUT_H
#include "model.h"
#include "c2f.h"

enum Operation { CONV, C2F, SPPF, UPSAMPLE, CONCAT };
/* arg is the learned block's output width in channels, or CONCAT's source index. */
typedef struct { enum Operation op; int arg, repeats; } YoloStage;
extern const YoloStage yolo_graph[];
C2fConfig yolo_c2f_config(int stage_index, int input_channels);
enum { YOLO_SCALES = 3 };
extern const int yolo_scales[YOLO_SCALES];

/* Fixed YOLOv8n graph in module order. Sets shapes before storage is bound. */
int yolo_model_layout(YoloModel *model);
int yolo_model_forward_native_nhwc(YoloModel *model);
#endif
