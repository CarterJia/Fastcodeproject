#include "kernels.h"
#include "math_core.h"
void exp_libm(const float *x, float *y, size_t n) {
    for (size_t i = 0; i < n; ++i) y[i] = expf(x[i]);
}
void silu_libm(const float *x, float *y, size_t n) {
    for (size_t i = 0; i < n; ++i) y[i] = silu_scalar_fallback(x[i]);
}
void exp_poly_scalar(const float *x, float *y, size_t n) {
    for (size_t i = 0; i < n; ++i) y[i] = exp_scalar_approx(x[i]);
}
void silu_poly_scalar(const float *x, float *y, size_t n) {
    for (size_t i = 0; i < n; ++i) y[i] = silu_scalar_approx(x[i]);
}
