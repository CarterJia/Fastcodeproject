#ifndef FASTCODE_MODEL_LAYOUT_H
#define FASTCODE_MODEL_LAYOUT_H
#include "model.h"

/* Fixed YOLOv8n graph in module order. Sets shapes before storage is bound. */
int yolo_model_layout(YoloModel *model);
#endif
