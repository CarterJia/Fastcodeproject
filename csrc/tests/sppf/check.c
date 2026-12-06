#include "sppf.h"
#include "conv1x1.h"
#include "kernels.h"
#include "reference.h"
#include <limits.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>

static uint32_t rng = 42;
static float random_float(void) {
    rng = rng * 1664525u + 1013904223u;
    return ((float)(rng >> 8) / 16777216.0f - 0.5f) * 0.5f;
}
static float *allocate(size_t count) {
    float *p = malloc(count * sizeof(float));
    if (!p) abort();
    return p;
}
static void one_case(int n, int ci, int co, int h, int w, int bias, int offset) {
    const SppfConfig cfg = {ci, co};
    const int hidden = ci / 2;
    const size_t nx = (size_t)n * ci * h * w, ny = (size_t)n * co * h * w;
    const size_t nw1 = (size_t)hidden * ci, nw2 = (size_t)co * 4 * hidden;
    const size_t ns = sppf_workspace_floats(&cfg, h, w);
    float *xb = allocate(nx + offset), *yb = allocate(ny + offset);
    float *sb = allocate(ns + offset), *ref = allocate(ny);
    float *w1 = allocate(nw1), *w2 = allocate(nw2);
    float *b1 = allocate(hidden), *b2 = allocate(co);
    float *x = xb + offset, *y = yb + offset, *scratch = sb + offset;
    for (size_t i = 0; i < nx; ++i) x[i] = random_float();
    for (size_t i = 0; i < nw1; ++i) w1[i] = random_float();
    for (size_t i = 0; i < nw2; ++i) w2[i] = random_float();
    for (int i = 0; i < hidden; ++i) b1[i] = random_float();
    for (int i = 0; i < co; ++i) b2[i] = random_float();
    SppfWeights weights = {w1, bias ? b1 : NULL, w2, bias ? b2 : NULL};
    reference_sppf(x, ref, n, h, w, &cfg, &weights);
    for (int repeat = 0; repeat < 2; ++repeat) {
        for (size_t i = 0; i < ns; ++i) scratch[i] = NAN;
        if (sppf_forward_f32(x, y, n, h, w, &cfg, &weights, scratch, ns)) abort();
        for (size_t i = 0; i < ny; ++i)
            if (!isfinite(y[i]) || fabsf(y[i] - ref[i]) > 2e-5f + 2e-5f * fabsf(ref[i])) {
                fprintf(stderr, "Mismatch n=%d ci=%d co=%d h=%d w=%d at %zu: %g vs %g\n",
                        n, ci, co, h, w, i, y[i], ref[i]);
                exit(1);
            }
    }
    /* Invalid requests must leave both output and workspace untouched. */
    for (size_t i = 0; i < ny; ++i) y[i] = 123.0f;
    for (size_t i = 0; i < ns; ++i) scratch[i] = 123.0f;
    if (sppf_forward_f32(x,y,n,h,w,&cfg,&weights,scratch,ns-1) != -1 ||
        sppf_forward_f32(NULL,y,n,h,w,&cfg,&weights,scratch,ns) != -1 ||
        sppf_forward_f32(x,y,0,h,w,&cfg,&weights,scratch,ns) != -1 ||
        sppf_forward_f32(x,y,n,h,w,NULL,&weights,scratch,ns) != -1 ||
        sppf_forward_f32(x,y,n,h,w,&cfg,NULL,scratch,ns) != -1) abort();
    for (size_t i = 0; i < ny; ++i) if (y[i] != 123.0f) abort();
    for (size_t i = 0; i < ns; ++i) if (scratch[i] != 123.0f) abort();
    free(xb); free(yb); free(sb); free(ref); free(w1); free(w2); free(b1); free(b2);
}
static void check_conv1x1_activation(void) {
    enum { channels = 8, plane = 41 };
    float input[plane] = {0}, weight[channels] = {0};
    const float bias[channels] = {-0.34f, -1.03f, 0.33f, 1.04f, -0.325f, 2.4f, -2.43f, 4.45f};
    float expected[channels * plane], output[channels * plane];
    for (int c = 0; c < channels; ++c)
        for (int p = 0; p < plane; ++p)
            expected[c * plane + p] = bias[c];
    float packed[48];
    if (conv1x1_pack_floats(1, plane) != sizeof(packed) / sizeof(*packed)) abort();
    conv1x1_packed_kernel_f32(input, output, weight, bias, 1, channels, plane, packed, false);
    if (memcmp(output, expected, sizeof(output))) abort();
    conv1x1_kernel_f32(input, output, weight, bias, 1, channels, plane, false);
    if (memcmp(output, expected, sizeof(output))) abort();
    for (int c = 0; c < channels; c += 4)
        silu_f32(expected + c * plane, expected + c * plane, 4 * plane);
    conv1x1_kernel_f32(input, output, weight, bias, 1, channels, plane, true);
    if (memcmp(output, expected, sizeof(output))) abort();
    conv1x1_packed_kernel_f32(input, output, weight, bias, 1, channels, plane, packed, true);
    if (memcmp(output, expected, sizeof(output))) {
        fputs("Conv1x1 activation does not match shared vector SiLU\n", stderr);
        exit(1);
    }
}
int main(void) {
    check_conv1x1_activation();
    int cases = 0;
    const int shapes[][2] = {{1,1},{1,3},{3,1},{2,7},{3,8},{1,23},{1,24},
                             {1,25},{7,11},{20,20},{21,19}};
    for (int c = 2; c <= 11; ++c) for (size_t s = 0; s < sizeof(shapes)/sizeof(*shapes); ++s)
        for (int b = 0; b < 2; ++b) {
            one_case(1 + b, c, c + 1, shapes[s][0], shapes[s][1], b, b);
            ++cases;
        }
    SppfConfig invalid[] = {{0,1},{1,1},{2,0},{INT_MAX,INT_MAX}};
    for (size_t i=0; i<sizeof(invalid)/sizeof(*invalid); ++i)
        if (sppf_workspace_floats(&invalid[i],20,20)) abort();
    SppfConfig cfg = {256,256};
    if (sppf_workspace_floats(&cfg,INT_MAX,INT_MAX) ||
        sppf_workspace_floats(&cfg,0,20) || sppf_workspace_floats(NULL,20,20)) abort();
    if (sppf_workspace_floats(&cfg,20,20) != 414176) abort();
    printf("PASS %d scalar-reference cases, repeated calls, tails, batches, bias and invalid arguments\n",cases);
    return 0;
}
