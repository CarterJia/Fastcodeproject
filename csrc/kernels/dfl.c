#include "kernels.h"

#include "model.h"
#include <math.h>

void dfl_f32(const float *logits, float *distances, size_t plane)
{
    for (int side = 0; side < 4; ++side) {
        const float *bins = logits + side * YOLO_BOX_BINS * plane;
        for (size_t p = 0; p < plane; ++p) {
            float max = bins[p];
            for (int k = 1; k < YOLO_BOX_BINS; ++k)
                max = fmaxf(max, bins[k * plane + p]);
            float sum = 0.0f, weighted = 0.0f;
            for (int k = 0; k < YOLO_BOX_BINS; ++k) {
                float probability = expf(bins[k * plane + p] - max);
                sum += probability;
                weighted += k * probability;
            }
            distances[side * plane + p] = weighted / sum;
        }
    }
}
