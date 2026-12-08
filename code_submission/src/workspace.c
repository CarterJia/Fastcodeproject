#include "c2f.h"
#include "sppf.h"
#include "maxpool.h"
#include "conv1x1.h"
#include <limits.h>
#include <stdint.h>
enum { TILE_WIDTH = 24 };
// Workspace sizing helpers retained from the original allocation code.
size_t c2f_workspace_floats(const C2fConfig *config, int h, int w)
{
    if (!config || config->cin <= 0 || config->cout <= 0 ||
        config->hidden <= 0 || config->blocks < 0 ||
        config->blocks > INT_MAX - 3 || h <= 0 || w <= 0 ||
        h > INT_MAX - 2 || w > INT_MAX - 2 ||
        (config->shortcut != 0 && config->shortcut != 1)) return 0;
    if (config->hidden > INT_MAX / (config->blocks + 3)) return 0;
    const size_t channels = (size_t)(config->blocks + 3) * (size_t)config->hidden;
    const size_t max_floats = SIZE_MAX / sizeof(float);
    if ((size_t)h > max_floats / (size_t)w) return 0;
    const size_t plane = (size_t)h * (size_t)w;
    if (channels > max_floats / plane) return 0;
    return channels * plane;
}
size_t sppf_workspace_floats(const SppfConfig *config, int h, int w) {
    if (!config || config->cin < 2 || config->cout < 1 || h < 1 || w < 1)
        return 0;
    const int hidden = config->cin / 2;
    if (hidden > INT_MAX / 4) return 0;
    const size_t pool = maxpool5x5_workspace_floats(1, hidden, h, w);
    if (!pool) return 0;
    const size_t limit = SIZE_MAX / sizeof(float);
    const size_t plane = (size_t)h * w;
    if ((size_t)hidden > (limit - pool) / 4 / plane ||
        (size_t)config->cin > limit / plane ||
        (size_t)config->cout > limit / plane ||
        (size_t)hidden > limit / (size_t)config->cin ||
        (size_t)config->cout > limit / ((size_t)4 * hidden)) return 0;
    const size_t branches_and_pool = (size_t)4 * hidden * plane + pool;
    const size_t packed = conv1x1_pack_floats(4 * hidden, plane);
    if (!packed || packed > limit - branches_and_pool) return 0;
    return branches_and_pool + packed;
}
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
size_t conv1x1_pack_floats(int ci, size_t plane)
{
    if (ci < 1 || !plane)
        return 0;
    const size_t panels = 1 + (plane - 1) / TILE_WIDTH;
    const size_t limit = SIZE_MAX / sizeof(float);
    if (panels > limit / TILE_WIDTH / (size_t)ci)
        return 0;
    return panels * TILE_WIDTH * (size_t)ci;
}
