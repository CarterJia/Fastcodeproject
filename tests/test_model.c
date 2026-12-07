#include "model.h"
#include <math.h>
#include <stdbool.h>
#include <stdio.h>
#include <string.h>

/* Constant final logits give independently computable boxes and class scores
 * at every grid location. All fixtures are local to this test executable. */
static int check_model(bool native, bool strict_io)
{
    YoloModel *m = yolo_model_create();
    if (!m) return 1;
    memset(m->parameters, 0, m->parameter_count * sizeof(float));
    memset(m->input.data, 0, 3 * YOLO_INPUT_SIDE * YOLO_INPUT_SIDE * sizeof(float));
    YoloConv *head = m->conv + m->first_conv[YOLO_FEATURES];
    for (int scale = 0; scale < 3; ++scale) {
        for (int side = 0; side < 4; ++side)
            head[6*scale + 2].bias[side * YOLO_BOX_BINS + scale + side] = logf(17.0f);
        for (int c = 0; c < YOLO_CLASSES; ++c)
            head[6*scale + 5].bias[c] = (float)(c % 7 - 3 + scale);
    }
    int prepared = strict_io ? yolo_model_prepare_native_nhwc_io(m) :
                   native ? yolo_model_prepare_native_nhwc(m) : yolo_model_prepare_nhwc(m);
    if (prepared != 0 || yolo_model_forward(m) != 0) {
        yolo_model_destroy(m);
        return 1;
    }
    int packed_1x1 = 0, packed_3x3 = 0;
    for (int i = 0; i < YOLO_CONVOLUTIONS; ++i) {
        if (!m->conv[i].nhwc_weight) continue;
        if (m->conv[i].kernel == 1) ++packed_1x1;
        if (m->conv[i].kernel == 3) ++packed_3x3;
    }
    int ok = packed_1x1 == 24 && packed_3x3 == (native ? 39 : 6) &&
             m->native_nhwc == native;
    const Tensor p = m->predictions;
    const size_t pixels = strict_io ? p.c : 1, channels = strict_io ? 1 : p.w;
    size_t index = 0;
    for (int scale = 0; scale < 3; ++scale) {
        int stride = 8 << scale, width = YOLO_INPUT_SIDE / stride;
        /* Uniform bins 0..15 sum to 120. The chosen bin has 16 extra units
         * of mass, for a total mass of 32. Right/bottom are one unit farther. */
        float left = (120 + 16*scale) / 32.0f;
        for (int y = 0; y < width; ++y) {
            for (int x = 0; x < width; ++x, ++index) {
                float box[] = {(x + 1.0f)*stride, (y + 1.0f)*stride,
                               (2*left + 1)*stride, (2*left + 2)*stride};
                for (int j = 0; j < 4; ++j)
                    if (!(fabsf(p.data[j * channels + index * pixels] - box[j]) < 2e-4f)) ok = 0;
                for (int c = 0; c < YOLO_CLASSES; ++c) {
                    float score = 1.0f / (1.0f + expf(-(c % 7 - 3 + scale)));
                    if (!(fabsf(p.data[(4 + c) * channels + index * pixels] - score) < 1e-6f)) ok = 0;
                }
            }
        }
    }
    ok = ok && index == p.w;
    yolo_model_destroy(m);
    puts(ok ? "PASS: native forward, 8400 decoded boxes and 80 scores per box"
            : "FAIL: native forward output");
    return ok ? 0 : 1;
}

int main(void)
{
    return check_model(false, false) || check_model(true, false) || check_model(true, true);
}
