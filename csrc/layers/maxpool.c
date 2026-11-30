#include "maxpool.h"
#include "kernels.h"

#include <limits.h>
#include <stdint.h>

// Reuse one channel's horizontal results, with two halo rows on each side.
size_t maxpool5x5_workspace_floats(int n, int c, int height, int width) {
    if (n <= 0 || c <= 0 || height <= 0 || width <= 0) {
        return 0;
    }
    if (height > INT_MAX - 4 || n > INT_MAX / c) {
        return 0;
    }

    size_t rows = (size_t)height + 4;
    if (rows > (size_t)INT_MAX / width) {
        return 0;
    }

    size_t workspace = rows * width;
    if ((size_t)n * c > SIZE_MAX / sizeof(float) / workspace) {
        return 0;
    }
    return workspace;
}

int maxpool5x5_f32(
    const float *input,
    float *output,
    int n,
    int c,
    int height,
    int width,
    float *scratch,
    size_t scratch_count
) {
    size_t required = maxpool5x5_workspace_floats(n, c, height, width);
    if (!required || !input || !output || !scratch || scratch_count < required) {
        return -1;
    }

    maxpool5x5_kernel_f32(input, output, n * c, height, width, scratch);
    return 0;
}
