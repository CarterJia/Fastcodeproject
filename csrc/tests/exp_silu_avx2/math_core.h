#ifndef FASTCODE_EXP_SILU_MATH_CORE_H
#define FASTCODE_EXP_SILU_MATH_CORE_H
#include <math.h>
#include <stdint.h>
#include <string.h>

#define EXP_LOG2E 0x1.715476p+0f
#define EXP_LN2_HI 0x1.62e4p-1f
#define EXP_LN2_LO 0x1.7f7d1cp-20f
#define EXP_C5 0x1.111112p-7f
#define EXP_C4 0x1.555556p-5f
#define EXP_C3 0x1.555556p-3f
#define EXP_C2 0.5f
#define EXP_C1 1.0f
#define EXP_C0 1.0f

static inline int fast_scalar_range(float x) { return x >= -80.0f && x <= 80.0f; }
static inline float silu_scalar_fallback(float x) {
    if (isnan(x)) return x;
    if (isinf(x)) return x > 0 ? x : -0.0f;
    double v = x;
    if (v >= 0) return (float)(v / (1.0 + exp(-v)));
    double e = exp(v);
    return (float)(v * e / (1.0 + e));
}
static inline void exp_scalar_parts(float z, float *scale, float *poly) {
    /* Public guards restrict z to [-80,80] before this conversion. */
    float nf = nearbyintf(z * EXP_LOG2E);
    float r = fmaf(-nf, EXP_LN2_HI, z);
    r = fmaf(-nf, EXP_LN2_LO, r);
    uint32_t bits = (uint32_t)((int32_t)nf + 127) << 23;
    memcpy(scale, &bits, sizeof(bits));
    float p = fmaf(EXP_C5, r, EXP_C4);
    p = fmaf(p, r, EXP_C3);
    p = fmaf(p, r, EXP_C2);
    p = fmaf(p, r, EXP_C1);
    *poly = fmaf(p, r, EXP_C0);
}
static inline float exp_scalar_approx(float z) {
    if (!fast_scalar_range(z)) return expf(z);
    float scale, p;
    exp_scalar_parts(z, &scale, &p);
    return scale * p;
}
static inline float silu_scalar_approx(float x) {
    if (!fast_scalar_range(x)) return silu_scalar_fallback(x);
    float scale, p;
    exp_scalar_parts(-x, &scale, &p);
    return x / fmaf(scale, p, 1.0f);
}
#endif
