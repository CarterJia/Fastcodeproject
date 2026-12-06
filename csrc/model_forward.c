#include "model_layout.h"
#include "blocks.h"
#include "model_packing.h"

static C2fConvWeights conv_weights(const YoloConv *conv)
{
    return (C2fConvWeights){conv->weight, conv->bias};
}

static void c2f_convolution(const float *x, float *y, int ci, int co, int h, int w,
                            int k, C2fConvWeights params, void *context)
{
    const size_t plane = (size_t)h * w;
    if (k == 1 && context && yolo_c2f_should_pack(ci, co, plane))
        conv1x1_packed_kernel_f32(x, y, params.weight, params.bias, ci, co,
                                  plane, context, true);
    else if (k == 1)
        conv1x1_kernel_f32(x, y, params.weight, params.bias, ci, co, plane, true);
    else
        conv3x3_silu_f32(x, y, params.weight, params.bias, ci, co, h, w, 1);
}

static int run_c2f(const Tensor *input, Tensor *output, C2fConfig cfg,
                   const YoloConv *conv, float *scratch, size_t scratch_count)
{
    C2fBottleneckWeights blocks[cfg.blocks];
    for (int j = 0; j < cfg.blocks; ++j) {
        blocks[j].cv1 = conv_weights(conv + 1 + 2*j);
        blocks[j].cv2 = conv_weights(conv + 2 + 2*j);
    }
    C2fWeights weights = {conv_weights(conv), conv_weights(conv + 1 + 2*cfg.blocks), blocks};
    const size_t required = c2f_workspace_floats(&cfg, (int)input->h, (int)input->w);
    const size_t packed = yolo_c2f_pack_floats(&cfg, input->h * input->w);
    if (!required || required > scratch_count || packed > scratch_count - required)
        return 1;
    return c2f_forward_with_context(input->data, output->data, 1, (int)input->h, (int)input->w,
                       &cfg, &weights, scratch, required, c2f_convolution,
                       packed ? scratch + required : NULL);
}

int yolo_model_forward(YoloModel *model)
{
    if (!model) return -1;
    const Tensor *input = &model->input;
    for (int i = 0; i < YOLO_FEATURES; ++i) {
        Tensor *output = &model->features[i];
        YoloStage stage = yolo_graph[i];
        const YoloConv *conv = model->conv + model->first_conv[i];
        switch (stage.op) {
        case CONV:
            conv3x3_silu_f32(input->data, output->data, conv->weight, conv->bias,
                             conv->cin, conv->cout, (int)input->h, (int)input->w, 2);
            break;
        case C2F:
            if (run_c2f(input, output, yolo_c2f_config(i, (int)input->c), conv,
                        model->scratch, model->scratch_count))
                return -1;
            break;
        case SPPF: {
            SppfConfig cfg = {(int)input->c, (int)output->c};
            SppfWeights weights = {conv[0].weight, conv[0].bias, conv[1].weight, conv[1].bias};
            if (sppf_forward_f32(input->data, output->data, 1, (int)input->h, (int)input->w,
                                 &cfg, &weights, model->scratch, model->scratch_count))
                return -1;
            break;
        }
        case UPSAMPLE:
            upsample2x_f32(input, output);
            break;
        case CONCAT:
            concat_channels_f32(input, &model->features[stage.arg], output);
            break;
        }
        input = output;
    }
    const YoloConv *head = model->conv + model->first_conv[YOLO_FEATURES];
    size_t offset = 0;
    for (int i = 0; i < YOLO_SCALES; ++i) {
        const Tensor *scale = &model->features[yolo_scales[i]];
        detect_scale_with_workspace_f32(scale, head + 6*i, YOLO_INPUT_SIDE / (int)scale->w,
                                        &model->predictions, offset, model->scratch,
                                        model->nhwc_detect_workspace);
        offset += scale->h * scale->w;
    }
    return 0;
}
