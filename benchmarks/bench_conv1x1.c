#define _POSIX_C_SOURCE 200809L
#include "conv1x1.h"

#include <omp.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

enum { WARMUP = 4, TRIALS = 15, CALLS = 16 };

typedef struct {
    int side, cin, cout;
    bool silu;
} Shape;

static double now_ms(void)
{
    struct timespec t;
    if (clock_gettime(CLOCK_MONOTONIC, &t)) {
        perror("clock_gettime");
        exit(EXIT_FAILURE);
    }
    return 1000.0 * t.tv_sec + t.tv_nsec / 1e6;
}

static int compare_samples(const void *lhs, const void *rhs)
{
    const double a = *(const double *)lhs, b = *(const double *)rhs;
    return (a > b) - (a < b);
}

static int measure(Shape shape)
{
    const int ci = shape.cin, co = shape.cout;
    const size_t pixels = (size_t)shape.side * shape.side;
    const size_t x_count = pixels * ci, y_count = pixels * co;
    const size_t w_count = (size_t)ci * co;
    float *storage = malloc((x_count + y_count + 2 * w_count + co) * sizeof(float));
    if (!storage) {
        fputs("Unable to allocate Conv1x1 benchmark buffers.\n", stderr);
        return 1;
    }
    float *input = storage, *output = input + x_count, *weight = output + y_count;
    float *packed = weight + w_count, *bias = packed + w_count;
    for (size_t i = 0; i < x_count; ++i)
        input[i] = ((int)(i % 31) - 15) / 17.0f;
    for (size_t i = 0; i < w_count; ++i)
        weight[i] = ((int)(i % 29) - 14) / 47.0f;
    for (int c = 0; c < co; ++c)
        bias[c] = (c % 13 - 6) / 17.0f;
    conv1x1_pack_weights_nhwc_f32(packed, weight, ci, co);
    for (int i = 0; i < WARMUP; ++i)
        conv1x1_nhwc_f32(input, output, packed, bias, ci, co, pixels, shape.silu);

    double samples[TRIALS];
    for (int trial = 0; trial < TRIALS; ++trial) {
        const double start = now_ms();
        for (int call = 0; call < CALLS; ++call)
            conv1x1_nhwc_f32(input, output, packed, bias, ci, co, pixels, shape.silu);
        samples[trial] = (now_ms() - start) / CALLS;
    }
    qsort(samples, TRIALS, sizeof(samples[0]), compare_samples);
    printf("%d,%d,%d,%d,%d,%d,%.6f\n", shape.side, shape.side, ci, co,
           (int)shape.silu, omp_get_max_threads(), samples[TRIALS / 2]);
    free(storage);
    return 0;
}

int main(void)
{
    /* YOLOv8n modules 4.cv1, 8.cv1, and the final Detect class projection at 20x20. */
    const Shape shapes[] = {{80, 64, 64, true}, {20, 256, 256, true}, {20, 80, 80, false}};
    puts("height,width,cin,cout,silu,omp_max_threads,median_ms");
    for (size_t i = 0; i < sizeof(shapes) / sizeof(shapes[0]); ++i)
        if (measure(shapes[i]))
            return EXIT_FAILURE;
    return EXIT_SUCCESS;
}
