#include "model_layout.h"
#include "sppf.h"
#include "model_packing.h"

const YoloStage yolo_graph[] = {
    {CONV,16,0}, {CONV,32,0}, {C2F,32,1}, {CONV,64,0}, {C2F,64,2},
    {CONV,128,0}, {C2F,128,2}, {CONV,256,0}, {C2F,256,1}, {SPPF,256,0},
    {UPSAMPLE,0,0}, {CONCAT,6,0}, {C2F,128,1}, {UPSAMPLE,0,0}, {CONCAT,4,0},
    {C2F,64,1}, {CONV,64,0}, {CONCAT,12,0}, {C2F,128,1}, {CONV,128,0},
    {CONCAT,9,0}, {C2F,256,1}
};
_Static_assert(sizeof(yolo_graph) / sizeof(*yolo_graph) == YOLO_FEATURES, "feature graph size");
const int yolo_scales[YOLO_SCALES] = {15, 18, 21};

C2fConfig yolo_c2f_config(int stage_index, int input_channels)
{
    YoloStage stage = yolo_graph[stage_index];
    return (C2fConfig){input_channels, stage.arg, stage.arg / 2, stage.repeats, stage_index < 9};
}

static void convolution(YoloModel *model, size_t *count, int ci, int co, int k)
{
    if (*count < YOLO_CONVOLUTIONS)
        model->conv[*count] = (YoloConv){.cin = ci, .cout = co, .kernel = k};
    ++*count;
    model->parameter_count += (size_t)co * (ci * k * k + 1);
}

int yolo_model_layout(YoloModel *model)
{
    int ci = 3, side = YOLO_INPUT_SIDE;
    size_t count = 0;
    model->input = (Tensor){NULL, 1, ci, side, side};
    for (int i = 0; i < YOLO_FEATURES; ++i) {
        YoloStage stage = yolo_graph[i];
        int co = stage.arg, hidden = co / 2, repeats = stage.repeats;
        size_t scratch = 0;
        model->first_conv[i] = count;
        switch (stage.op) {
        case CONV:
            convolution(model, &count, ci, co, 3);
            side /= 2;
            break;
        case C2F: {
            C2fConfig cfg = yolo_c2f_config(i, ci);
            scratch = c2f_workspace_floats(&cfg, side, side) +
                      yolo_c2f_pack_floats(&cfg, (size_t)side * side);
            convolution(model, &count, ci, 2 * hidden, 1);
            for (int j = 0; j < repeats; ++j) {
                convolution(model, &count, hidden, hidden, 3);
                convolution(model, &count, hidden, hidden, 3);
            }
            convolution(model, &count, (2 + repeats) * hidden, co, 1);
            break;
        }
        case SPPF: {
            SppfConfig cfg = {ci, co};
            scratch = sppf_workspace_floats(&cfg, side, side);
            convolution(model, &count, ci, ci / 2, 1);
            convolution(model, &count, 4 * (ci / 2), co, 1);
            break;
        }
        case UPSAMPLE:
            co = ci;
            side *= 2;
            break;
        case CONCAT:
            co = ci + (int)model->features[stage.arg].c;
            break;
        }
        if (scratch > model->scratch_count) model->scratch_count = scratch;
        model->features[i] = (Tensor){NULL, 1, co, side, side};
        ci = co;
    }

    model->first_conv[YOLO_FEATURES] = count;
    size_t candidates = 0;
    for (int scale = 0; scale < YOLO_SCALES; ++scale) {
        Tensor feature = model->features[yolo_scales[scale]];
        const size_t plane = feature.h * feature.w;
        const int widths[] = {4 * YOLO_BOX_BINS, YOLO_CLASSES};
        /* Compute one head branch at a time with two feature buffers. */
        const size_t scratch = 2 * YOLO_CLASSES * plane;
        if (scratch > model->scratch_count) model->scratch_count = scratch;
        candidates += plane;
        for (int branch = 0; branch < 2; ++branch) {
            int width = widths[branch];
            convolution(model, &count, (int)feature.c, width, 3);
            convolution(model, &count, width, width, 3);
            convolution(model, &count, width, width, 1);
        }
    }
    model->predictions = (Tensor){NULL, 1, 4 + YOLO_CLASSES, 1, candidates};
    return count == YOLO_CONVOLUTIONS;
}
