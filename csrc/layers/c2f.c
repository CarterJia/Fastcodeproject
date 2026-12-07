#include "c2f.h"

#include <limits.h>
#include <math.h>
#include <stdint.h>

/* Readable correctness baseline. Deliberately no SIMD, packing, tiling,
 * parallelism or dependency on Chris's conv2d_f32 implementation.
 */

static float silu_scalar(float x)
{
    return x / (1.0f + expf(-x));
}

/* One image: [ci,H,W] -> [co,H,W]. k is 1 or 3; stride=1,
 * padding=k/2. This is cross-correlation, matching torch.nn.Conv2d.
 * Each call computes convolution + optional bias + SiLU.
 */
static void conv_silu_scalar(const float *x, float *y, int ci, int co,
                             int h, int w, int k, C2fConvWeights params)
{
    const size_t plane = (size_t)h * (size_t)w;
    const int padding = k / 2;
    for (int oc = 0; oc < co; ++oc) {
        for (int oy = 0; oy < h; ++oy) {
            for (int ox = 0; ox < w; ++ox) {
                float sum = params.bias ? params.bias[oc] : 0.0f;
                for (int ic = 0; ic < ci; ++ic) {
                    for (int ky = 0; ky < k; ++ky) {
                        const int iy = oy + ky - padding;
                        if (iy < 0 || iy >= h) continue;
                        for (int kx = 0; kx < k; ++kx) {
                            const int ix = ox + kx - padding;
                            if (ix < 0 || ix >= w) continue;
                            const size_t xi = (size_t)ic * plane
                                            + (size_t)iy * (size_t)w + (size_t)ix;
                            const size_t wi = (((size_t)oc * (size_t)ci
                                            + (size_t)ic) * (size_t)k
                                            + (size_t)ky) * (size_t)k + (size_t)kx;
                            sum += x[xi] * params.weight[wi];
                        }
                    }
                }
                y[(size_t)oc * plane + (size_t)oy * (size_t)w + (size_t)ox]
                    = silu_scalar(sum);
            }
        }
    }
}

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

int c2f_forward_with_context(const float *input, float *output, int batch, int h, int w,
                             const C2fConfig *config, const C2fWeights *weights,
                             float *scratch, size_t scratch_floats,
                             C2fConvSiluWithContext *convolve, void *context)
{
    const size_t needed = c2f_workspace_floats(config, h, w);
    if (!needed || !input || !output || !weights || !scratch || !convolve || batch <= 0 ||
        scratch_floats < needed || !weights->cv1.weight || !weights->cv2.weight ||
        (config->blocks > 0 && !weights->bottlenecks)) return 1;
    for (int i = 0; i < config->blocks; ++i) {
        if (!weights->bottlenecks[i].cv1.weight ||
            !weights->bottlenecks[i].cv2.weight) return 1;
    }
    const size_t plane = (size_t)h * (size_t)w;
    const size_t max_floats = SIZE_MAX / sizeof(float);
    if ((size_t)batch > max_floats / plane) return 1;
    const size_t batch_plane = (size_t)batch * plane;
    if ((size_t)config->cin > max_floats / batch_plane ||
        (size_t)config->cout > max_floats / batch_plane) return 1;
    const int c = config->hidden;
    const int concat_channels = (2 + config->blocks) * c;
    /* Check weight index products as well as activation index products. */
    if ((size_t)(2 * c) > max_floats / (size_t)config->cin ||
        (size_t)concat_channels > max_floats / (size_t)config->cout ||
        (size_t)c > max_floats / 9 / (size_t)c) return 1;
    const size_t branch_size = (size_t)c * plane;
    float *branches = scratch;
    float *temporary = branches + (size_t)concat_channels * plane;

    for (int b = 0; b < batch; ++b) {
        const float *x = input + (size_t)b * (size_t)config->cin * plane;
        float *y = output + (size_t)b * (size_t)config->cout * plane;

        /* 1. cv1 creates [A, B0]. Splitting channels is just pointer offsets. */
        convolve(x, branches, config->cin, 2 * c, h, w, 1, weights->cv1, context);

        /* 2. Sequential Bottlenecks: Bi -> Bi+1, preserving every branch. */
        for (int i = 0; i < config->blocks; ++i) {
            const float *previous = branches + (size_t)(i + 1) * branch_size;
            float *next = branches + (size_t)(i + 2) * branch_size;
            convolve(previous, temporary, c, c, h, w, 3, weights->bottlenecks[i].cv1, context);
            convolve(temporary, next, c, c, h, w, 3, weights->bottlenecks[i].cv2, context);
            if (config->shortcut) {
                /* Residual addition is AFTER the second SiLU. */
                for (size_t j = 0; j < branch_size; ++j)
                    next[j] += previous[j];
            }
        }

        /* 3. [A,B0,...,Bn] already occupy consecutive channel blocks.
         * This is the exact concat order, with no additional copy required.
         * 4. Final 1x1 convolution + SiLU produces Cout channels.
         */
        convolve(branches, y, concat_channels, config->cout, h, w, 1, weights->cv2, context);
    }
    return 0;
}

static void convolve_without_context(const float *input, float *output, int ci, int co,
                                     int h, int w, int k, C2fConvWeights weights, void *context)
{
    C2fConvSilu *convolve = *(C2fConvSilu **)context;
    convolve(input, output, ci, co, h, w, k, weights);
}

int c2f_forward(const float *input, float *output, int batch, int h, int w,
                const C2fConfig *config, const C2fWeights *weights,
                float *scratch, size_t scratch_floats, C2fConvSilu *convolve)
{
    if (!convolve) return 1;
    return c2f_forward_with_context(input, output, batch, h, w, config, weights,
                                    scratch, scratch_floats, convolve_without_context,
                                    &convolve);
}

int c2f_forward_scalar(const float *input, float *output, int batch, int h, int w,
                       const C2fConfig *config, const C2fWeights *weights,
                       float *scratch, size_t scratch_floats)
{
    return c2f_forward(input, output, batch, h, w, config, weights,
                       scratch, scratch_floats, conv_silu_scalar);
}
