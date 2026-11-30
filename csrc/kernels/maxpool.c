#include "kernels.h"
#include "maxpool_kernel.h"
#include "maxpool_tail.h"
#include "maxpool20.h"

#include <math.h>

__attribute__((target("avx2")))
void maxpool5x5_kernel_f32(
    const float *input,
    float *output,
    int channels,
    int height,
    int width,
    float *scratch
) {
    if (height == 20 && width == 20) {
        maxpool20_kernel(input, output, channels, scratch);
        return;
    }
    size_t plane_size = (size_t)height * width;

    // Padding contributes no finite maximum. The halo survives every channel.
    for (int column = 0; column < 2 * width; ++column) {
        scratch[column] = -INFINITY;
        scratch[(size_t)(height + 2) * width + column] = -INFINITY;
    }

    for (int channel = 0; channel < channels; ++channel) {
        const float *input_plane = input + (size_t)channel * plane_size;
        float *output_plane = output + (size_t)channel * plane_size;

        // Pass 1: five-column maxima for every input row.
        for (int row = 0; row < height; ++row) {
            const float *input_row = input_plane + (size_t)row * width;
            float *horizontal_row = scratch + (size_t)(row + 2) * width;

            if (width < 4) {
                maxpool_horizontal_narrow(input_row, horizontal_row, width);
                continue;
            }

            maxpool_horizontal_edges(input_row, horizontal_row, width);

            int column = 2;
            for (; column <= width - 10; column += 8) {
                __m256 maximum = maxpool_horizontal8(input_row + column);
                _mm256_storeu_ps(horizontal_row + column, maximum);
            }
            if (column < width - 2) {
                maxpool_horizontal_tail(input_row + column, horizontal_row + column,
                                        width - 2 - column);
            }
        }

        // Pass 2: combine five rows of horizontal maxima.
        // Flat traversal is safe: each lane reads its next row at +width.
        size_t offset = 0;
        for (; offset + 32 <= plane_size; offset += 32) {
            maxpool_vertical32(scratch + offset, output_plane + offset, width);
        }
        for (; offset + 8 <= plane_size; offset += 8) {
            __m256 maximum = maxpool_vertical8(scratch + offset, width);
            _mm256_storeu_ps(output_plane + offset, maximum);
        }
        for (; offset + 4 <= plane_size; offset += 4) {
            __m128 maximum = maxpool_vertical4(scratch + offset, width);
            _mm_storeu_ps(output_plane + offset, maximum);
        }
        if (offset < plane_size) {
            maxpool_vertical_tail(scratch + offset, output_plane + offset, width,
                                  (int)(plane_size - offset));
        }
    }
}
