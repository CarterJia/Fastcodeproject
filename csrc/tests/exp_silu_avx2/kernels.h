#ifndef FASTCODE_EXP_SILU_KERNELS_H
#define FASTCODE_EXP_SILU_KERNELS_H
#include <stddef.h>

/* Nonoverlapping caller-owned arrays. count=0 permits null pointers. */
typedef void (*kernel_fn)(const float *, float *, size_t);
void exp_libm(const float *, float *, size_t);
void silu_libm(const float *, float *, size_t);
void exp_poly_scalar(const float *, float *, size_t);
void silu_poly_scalar(const float *, float *, size_t);
#define DECLARE_VARIANT(U) \
    void exp_avx2_u##U(const float *, float *, size_t); \
    void silu_avx2_u##U(const float *, float *, size_t);
DECLARE_VARIANT(1)
DECLARE_VARIANT(2)
DECLARE_VARIANT(4)
DECLARE_VARIANT(5)
#undef DECLARE_VARIANT
#endif
