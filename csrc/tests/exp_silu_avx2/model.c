#include "kernels.h"
/* Portable numerical model only: these aliases DO NOT exercise SIMD,
 * unrolling, native guards, register allocation, or instruction scheduling. */
#define MODEL(U) \
    void exp_avx2_u##U(const float *x, float *y, size_t n) { exp_poly_scalar(x,y,n); } \
    void silu_avx2_u##U(const float *x, float *y, size_t n) { silu_poly_scalar(x,y,n); }
MODEL(1) MODEL(2) MODEL(4) MODEL(5)
#undef MODEL
