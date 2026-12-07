#include "sppf.h"
#include "conv1x1.h"
#include "kernels.h"
#include "maxpool.h"

#include <limits.h>
#include <stdint.h>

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

static void packed_projection(const float *input, float *output, const float *weight,
                              const float *bias, int ci, int co, size_t pixels,
                              void *context)
{
    conv1x1_packed_silu_f32(input, output, weight, bias, ci, co, pixels, context);
}

int sppf_forward_with_context(const float *input, float *output, int batch, int h, int w,
                              const SppfConfig *config, const SppfWeights *weights,
                              float *scratch, size_t scratch_floats,
                              SppfProjection *project, void *context)
{
    const size_t required = sppf_workspace_floats(config, h, w);
    if (!required || batch < 1 || !input || !output || !weights || !scratch ||
        !weights->cv1_weight || !weights->cv2_weight || scratch_floats < required)
        return -1;
    const size_t plane = (size_t)h * w;
    const size_t limit = SIZE_MAX / sizeof(float) / plane;
    if ((size_t)batch > limit / (size_t)config->cin ||
        (size_t)batch > limit / (size_t)config->cout) return -1;
    const int hidden = config->cin / 2;
    const size_t branch = (size_t)hidden * plane;
    float *pool_scratch = scratch + 4 * branch;
    if (!project) {
        project = packed_projection;
        context = pool_scratch + maxpool5x5_workspace_floats(1, hidden, h, w);
    }
    for (int n = 0; n < batch; ++n) {
        project(input + (size_t)n * config->cin * plane, scratch,
            weights->cv1_weight, weights->cv1_bias, config->cin, hidden, plane, context);
        for (int stage = 0; stage < 3; ++stage)
            maxpool5x5_kernel_f32(scratch + (size_t)stage * branch,
                scratch + (size_t)(stage + 1) * branch, hidden, h, w, pool_scratch);
        /* The four branches already have exact channel-concat order. */
        project(scratch, output + (size_t)n * config->cout * plane,
            weights->cv2_weight, weights->cv2_bias, 4 * hidden, config->cout, plane, context);
    }
    return 0;
}

int sppf_forward_f32(const float *input, float *output, int batch, int h, int w,
                     const SppfConfig *config, const SppfWeights *weights,
                     float *scratch, size_t scratch_floats)
{
    return sppf_forward_with_context(input, output, batch, h, w, config, weights,
                                     scratch, scratch_floats, NULL, NULL);
}
