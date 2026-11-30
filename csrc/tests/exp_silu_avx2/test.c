#define _POSIX_C_SOURCE 200112L
#include "kernels.h"
#include <float.h>
#include <fenv.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#ifndef FASTCODE_MODEL
#include <immintrin.h>
#endif

static size_t failures, checked;
static double max_rel, max_abs, max_norm;
static float rel_x, abs_x, norm_x;
static uint32_t rng = 0x62145u;
static uint32_t random_bits(void) {
    rng ^= rng << 13; rng ^= rng >> 17; rng ^= rng << 5;
    return rng;
}
static void fail(const char *name, const char *why, float x, float y) {
    if (failures++ < 8)
        fprintf(stderr, "FAIL %s: %s x=%a got=%a\n", name, why, (double)x, (double)y);
}
static double reference_silu(float x) {
    if (isnan(x)) return NAN;
    if (isinf(x)) return x > 0 ? INFINITY : -0.0;
    double v = x;
    if (v >= 0) return v / (1.0 + exp(-v));
    double e = exp(v);
    return v * e / (1.0 + e);
}
static void value_check(const char *name, int silu, float x, float y) {
    double ref = silu ? reference_silu(x) : exp((double)x);
    float rounded = (float)ref;
    ++checked;
    if (isnan(ref)) {
        if (!isnan(y)) fail(name, "expected NaN", x, y);
        return;
    }
    if (isinf(rounded)) {
        if (!isinf(y) || signbit(y) != signbit(rounded))
            fail(name, "expected signed infinity", x, y);
        return;
    }
    if (!isfinite(y)) { fail(name, "unexpected nonfinite output", x, y); return; }
    if (rounded == 0.0f && (y != 0.0f || !!signbit(y) != !!signbit(rounded))) {
        fail(name, "expected signed zero", x, y); return;
    }
    double error = fabs((double)y - ref);
    if (silu) {
        double norm = error / (1e-5 + 1e-5 * fabs(ref));
        if (error > max_abs) { max_abs = error; abs_x = x; }
        if (norm > max_norm) { max_norm = norm; norm_x = x; }
        if (norm > 1.0) fail(name, "SiLU tolerance", x, y);
    } else {
        /* One smallest subnormal permits unavoidable FP32 underflow rounding. */
        double tolerance = 1e-5 * ref + (double)nextafterf(0.0f, 1.0f);
        if (x >= -80 && x <= 80) {
            double rel = error / ref;
            if (rel > max_rel) { max_rel = rel; rel_x = x; }
            tolerance = 1e-5 * ref;
        }
        if (error > tolerance) fail(name, "exp tolerance", x, y);
    }
}
static void run_case(const char *name, kernel_fn fn, int silu,
                     const float *values, size_t n, size_t offset) {
    size_t prefix = 16 + offset, total = prefix + n + 16;
    float *a = NULL, *b = NULL;
    if (posix_memalign((void **)&a, 32, total * sizeof(float)) ||
        posix_memalign((void **)&b, 32, total * sizeof(float))) abort();
    float *snapshot = malloc(total * sizeof(float));
    if (!snapshot) abort();
    for (size_t i = 0; i < total; ++i) a[i] = -9876.5f;
    memcpy(a + prefix, values, n * sizeof(float));
    memcpy(snapshot, a, total * sizeof(float));
    for (int repeat = 0; repeat < 2; ++repeat) {
        float sentinel = repeat ? 12345.5f : -12345.5f;
        for (size_t i = 0; i < total; ++i) b[i] = sentinel;
        fn(a + prefix, b + prefix, n);
        for (size_t i = 0; i < n; ++i)
            value_check(name, silu, a[prefix+i], b[prefix+i]);
        for (size_t i = 0; i < total; ++i)
            if ((i < prefix || i >= prefix+n) && b[i] != sentinel)
                fail(name, "output guard overwritten", 0, b[i]);
        if (memcmp(a, snapshot, total * sizeof(float)))
            fail(name, "input modified", 0, 0);
    }
    free(snapshot); free(a); free(b);
}
static void test_kernel(const char *name, kernel_fn fn, int silu) {
    rng = 0x62145u; /* Every variant sees exactly the same random workload. */
    max_rel = max_abs = max_norm = 0;
    rel_x = abs_x = norm_x = 0;
    size_t before = failures;
    fn(NULL, NULL, 0);
    float small[96];
    for (size_t i = 0; i < 96; ++i) small[i] = -80.0f + (float)i * (160.0f/95.0f);
    small[0] = 0; small[1] = -0.0f;
    for (size_t n = 0; n <= 81; ++n)
        for (size_t offset = 0; offset <= 1; ++offset)
            run_case(name, fn, silu, small, n, offset);

    float special[] = {0, -0.0f, 1, -1, 80, -80, INFINITY, -INFINITY, NAN,
        FLT_MAX, -FLT_MAX, FLT_MIN, -FLT_MIN, 100, -100, 1000, -1000,
        nextafterf(80, INFINITY), nextafterf(80, 0),
        nextafterf(-80, -INFINITY), nextafterf(-80, 0),
        nextafterf(0, 1), nextafterf(0, -1), 88.72f, -103.97f};
    /* Place each exceptional value in every possible lane of a full u5 tile. */
    for (size_t k = 0; k < sizeof(special)/sizeof(*special); ++k)
        for (size_t lane = 0; lane < 8; ++lane) {
            for (size_t j = 0; j < 40; ++j) small[j] = (float)j/4 - 5;
            small[16+lane] = special[k];
            run_case(name, fn, silu, small, 40, lane & 1);
        }

    float boundaries[2048]; size_t nb = 0;
    double ln2 = log(2.0);
    for (int k = -116; k <= 115; ++k) {
        float z = (float)((k + 0.5) * ln2);
        if (fabsf(z) > 80) continue;
        boundaries[nb++] = nextafterf(z, -INFINITY);
        boundaries[nb++] = z;
        boundaries[nb++] = nextafterf(z, INFINITY);
    }
    run_case(name, fn, silu, boundaries, nb, 1);

    size_t n = 160003;
    float *dense = malloc(n * sizeof(float));
    if (!dense) abort();
    for (size_t i = 0; i < n; ++i) dense[i] = (float)(-80.0 + 160.0*i/(n-1));
    run_case(name, fn, silu, dense, n, 0);
    for (size_t i = 0; i < n; ++i)
        dense[i] = (float)((double)random_bits()/UINT32_MAX*200.0 - 100.0);
    run_case(name, fn, silu, dense, n, 1);
    for (size_t i = 0; i < 4096; ++i) {
        uint32_t bits = random_bits(); memcpy(dense+i, &bits, sizeof(bits));
    }
    run_case(name, fn, silu, dense, 4096, 1);
    free(dense);
    printf("%s %s max_exp_rel=%.9g@%a max_silu_abs=%.9g@%a max_silu_norm=%.9g@%a\n",
        failures == before ? "PASS" : "FAIL", name,
        max_rel, (double)rel_x, max_abs, (double)abs_x, max_norm, (double)norm_x);
}
int main(void) {
    if (fegetround() != FE_TONEAREST) {
        fputs("Accuracy certification requires round-to-nearest.\n", stderr); return 2;
    }
#ifndef FASTCODE_MODEL
    __builtin_cpu_init();
    if (!__builtin_cpu_supports("avx2") || !__builtin_cpu_supports("fma")) {
        fputs("SKIP: AVX2/FMA required.\n", stderr); return 77;
    }
    unsigned csr = _mm_getcsr();
    printf("backend=AVX2 MXCSR=0x%x\n", csr);
    if (csr & ((1u<<15) | (1u<<6) | (3u<<13))) {
        fputs("Accuracy certification requires FTZ/DAZ off and nearest rounding.\n", stderr);
        return 2;
    }
#else
    puts("backend=portable scalar model; NOT an AVX2 runtime test");
#endif
    test_kernel("exp_libm", exp_libm, 0);
    test_kernel("exp_poly_scalar", exp_poly_scalar, 0);
    test_kernel("silu_libm", silu_libm, 1);
    test_kernel("silu_poly_scalar", silu_poly_scalar, 1);
#define TEST_VARIANT(U) \
    test_kernel("exp_u" #U, exp_avx2_u##U, 0); \
    test_kernel("silu_u" #U, silu_avx2_u##U, 1);
    TEST_VARIANT(1) TEST_VARIANT(2) TEST_VARIANT(4) TEST_VARIANT(5)
#undef TEST_VARIANT
    printf("checked=%zu failures=%zu\n", checked, failures);
    return failures ? 1 : 0;
}
