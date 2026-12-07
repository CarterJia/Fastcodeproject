#include "kernels.h"

static inline void decode_box(const float *distances, size_t distance_stride,
                               float *output, size_t output_stride,
                               int x, int y, int stride)
{
    const float x1 = (x + 0.5f) - distances[0];
    const float y1 = (y + 0.5f) - distances[distance_stride];
    const float x2 = (x + 0.5f) + distances[2 * distance_stride];
    const float y2 = (y + 0.5f) + distances[3 * distance_stride];
    output[0] = (x1 + x2) * 0.5f * stride;
    output[output_stride] = (y1 + y2) * 0.5f * stride;
    output[2 * output_stride] = (x2 - x1) * stride;
    output[3 * output_stride] = (y2 - y1) * stride;
}

void box_decode_f32(const float *distances, float *output, size_t output_stride,
                    int height, int width, int stride)
{
    const size_t plane = (size_t)height * width;
    for (int y = 0; y < height; ++y)
        for (int x = 0; x < width; ++x) {
            const size_t p = (size_t)y * width + x;
            decode_box(distances + p, plane, output + p, output_stride, x, y, stride);
        }
}

void box_decode_nhwc_f32(const float *distances, float *output, size_t pixel_stride,
                         size_t channel_stride, int height, int width, int stride)
{
    for (int y = 0; y < height; ++y)
        for (int x = 0; x < width; ++x) {
            const size_t p = (size_t)y * width + x;
            decode_box(distances + p * 4, 1, output + p * pixel_stride,
                       channel_stride, x, y, stride);
        }
}
