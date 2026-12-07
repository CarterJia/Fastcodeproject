#include "kernels.h"

#include "model.h"
#include <math.h>

static float dfl_distance(const float *bins, size_t stride)
{
    float max = bins[0];
    for (int k = 1; k < YOLO_BOX_BINS; ++k)
        max = fmaxf(max, bins[k * stride]);
    float sum = 0.0f, weighted = 0.0f;
    for (int k = 0; k < YOLO_BOX_BINS; ++k) {
        float probability = expf(bins[k * stride] - max);
        sum += probability;
        weighted += k * probability;
    }
    return weighted / sum;
}

void dfl_f32(const float *logits, float *distances, size_t plane)
{
    for (int side = 0; side < 4; ++side) {
        const float *bins = logits + side * YOLO_BOX_BINS * plane;
        for (size_t p = 0; p < plane; ++p)
            distances[side * plane + p] = dfl_distance(bins + p, plane);
    }
}

void dfl_nhwc_f32(const float *logits, float *distances, size_t plane)
{
    #pragma omp parallel for schedule(static)
    for (size_t p = 0; p < plane; ++p) {
        const float *bins = logits + p * 4 * YOLO_BOX_BINS;
        for (int side = 0; side < 4; ++side)
            distances[side * plane + p] = dfl_distance(bins + side * YOLO_BOX_BINS, 1);
    }
}
