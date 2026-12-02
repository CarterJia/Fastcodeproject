#include "kernels.h"

void box_decode_f32(const float *distances, float *output, size_t output_stride,
                    int height, int width, int stride)
{
    size_t plane = (size_t)height * width;
    for (int y = 0; y < height; ++y) {
        for (int x = 0; x < width; ++x) {
            size_t p = (size_t)y * width + x;
            float x1 = (x + 0.5f) - distances[p];
            float y1 = (y + 0.5f) - distances[plane + p];
            float x2 = (x + 0.5f) + distances[2 * plane + p];
            float y2 = (y + 0.5f) + distances[3 * plane + p];
            output[p] = (x1 + x2) * 0.5f * stride;
            output[output_stride + p] = (y1 + y2) * 0.5f * stride;
            output[2 * output_stride + p] = (x2 - x1) * stride;
            output[3 * output_stride + p] = (y2 - y1) * stride;
        }
    }
}
