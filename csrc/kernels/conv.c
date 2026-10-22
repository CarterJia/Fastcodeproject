/* Scalar correctness baseline. Replace these loops with your optimized kernel. */
#include "conv.h"
int conv2d_f32(const float *x, const float *weight, const float *bias,
               float *y, int64_t n, int64_t ci, int64_t hi, int64_t wi,
               int64_t co, int64_t kh, int64_t kw,
               int64_t sh, int64_t sw, int64_t ph, int64_t pw) {
    int64_t ho = (hi+2*ph-kh)/sh+1, wo = (wi+2*pw-kw)/sw+1;
    for (int64_t b=0; b<n; ++b)
    for (int64_t o=0; o<co; ++o)
    for (int64_t h=0; h<ho; ++h)
    for (int64_t w=0; w<wo; ++w) {
        float acc = bias ? bias[o] : 0.0f;
        for (int64_t c=0; c<ci; ++c)
        for (int64_t u=0; u<kh; ++u)
        for (int64_t v=0; v<kw; ++v) {
            int64_t ih=h*sh+u-ph, iw=w*sw+v-pw;
            if (ih>=0 && ih<hi && iw>=0 && iw<wi)
                acc += x[((b*ci+c)*hi+ih)*wi+iw] * weight[((o*ci+c)*kh+u)*kw+v];
        }
        y[((b*co+o)*ho+h)*wo+w] = acc;
    }
    return 0;
}

