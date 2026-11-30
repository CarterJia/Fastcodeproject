#ifndef SPPF_TEST_REFERENCE_H
#define SPPF_TEST_REFERENCE_H
#include "sppf.h"
#include <math.h>
#include <stdlib.h>

/* Independent direct spatial pool and double-accumulating scalar convolution. */
static void reference_conv(const float *x, float *y, const float *weight,
                           const float *bias, int ci, int co, int plane) {
    for (int o = 0; o < co; ++o) for (int p = 0; p < plane; ++p) {
        double sum = bias ? bias[o] : 0.0;
        for (int c = 0; c < ci; ++c)
            sum += (double)x[c * plane + p] * weight[o * ci + c];
        y[o * plane + p] = (float)(sum / (1.0 + exp(-sum)));
    }
}
static void reference_pool(const float *x, float *y, int channels, int h, int w) {
    for (int c = 0; c < channels; ++c)
        for (int r = 0; r < h; ++r) for (int p = 0; p < w; ++p) {
            float best = -INFINITY;
            for (int dr = -2; dr <= 2; ++dr) for (int dc = -2; dc <= 2; ++dc) {
                const int rr = r + dr, cc = p + dc;
                if (rr >= 0 && rr < h && cc >= 0 && cc < w)
                    best = fmaxf(best, x[(c * h + rr) * w + cc]);
            }
            y[(c * h + r) * w + p] = best;
        }
}
static void reference_sppf(const float *x, float *y, int n, int h, int w,
                           const SppfConfig *cfg, const SppfWeights *weights) {
    const int hidden = cfg->cin / 2, plane = h * w, branch = hidden * plane;
    float *a = malloc((size_t)4 * branch * sizeof(float));
    if (!a) abort();
    for (int b = 0; b < n; ++b) {
        reference_conv(x + (size_t)b * cfg->cin * plane, a, weights->cv1_weight,
                        weights->cv1_bias, cfg->cin, hidden, plane);
        for (int s = 0; s < 3; ++s)
            reference_pool(a + s * branch, a + (s + 1) * branch, hidden, h, w);
        reference_conv(a, y + (size_t)b * cfg->cout * plane, weights->cv2_weight,
                        weights->cv2_bias, 4 * hidden, cfg->cout, plane);
    }
    free(a);
}
#endif
