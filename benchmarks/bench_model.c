#define _POSIX_C_SOURCE 200809L
#include "io.h"
#include "model.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

static size_t tensor_count(Tensor tensor)
{
    return tensor.n * tensor.c * tensor.h * tensor.w;
}

static double milliseconds(struct timespec before, struct timespec after)
{
    return (after.tv_sec - before.tv_sec) * 1000.0 +
           (after.tv_nsec - before.tv_nsec) / 1e6;
}

static int write_tensor(const char *directory, const char *name, Tensor tensor)
{
    char path[4096];
    int length = snprintf(path, sizeof(path), "%s/%s", directory, name);
    return length < 0 || (size_t)length >= sizeof(path) ||
           write_f32_file(path, tensor.data, tensor_count(tensor));
}

int main(int argc, char **argv)
{
    int nhwc = argc == 6 && strcmp(argv[5], "--nhwc") == 0;
    int detect = argc == 6 && strcmp(argv[5], "--nhwc-detect") == 0;
    int native = argc == 6 && strcmp(argv[5], "--native-nhwc") == 0;
    if (argc != 5 && !nhwc && !detect && !native) {
        fprintf(stderr, "Usage: %s WEIGHTS.f32 INPUT.f32 OUTPUT_DIRECTORY TRIALS [--nhwc|--nhwc-detect|--native-nhwc]\n", argv[0]);
        return 1;
    }
    char *end;
    long trials = strtol(argv[4], &end, 10);
    if (*end || trials < 1 || trials > 10000) {
        fputs("TRIALS must be between 1 and 10000\n", stderr);
        return 1;
    }

    YoloModel *model = yolo_model_create();
    if (!model)
        return 1;
    int failed = read_f32_file(argv[1], model->parameters, model->parameter_count) ||
                 read_f32_file(argv[2], model->input.data, tensor_count(model->input));
    if (!failed && nhwc)
        failed = yolo_model_prepare_nhwc(model);
    if (!failed && detect)
        failed = yolo_model_prepare_nhwc_detect(model);
    if (!failed && native)
        failed = yolo_model_prepare_native_nhwc(model);
    for (int i = 0; i < 3 && !failed; ++i)
        failed = yolo_model_forward(model);
    for (long i = 0; i < trials && !failed; ++i) {
        struct timespec before, after;
        failed = clock_gettime(CLOCK_MONOTONIC, &before) ||
                 yolo_model_forward(model) ||
                 clock_gettime(CLOCK_MONOTONIC, &after);
        if (!failed)
            printf("%.6f\n", milliseconds(before, after));
    }
    if (!failed)
        failed = write_tensor(argv[3], "predictions.f32", model->predictions);
    float *feature_dump = NULL;
    if (native && !failed) {
        size_t capacity = 0;
        for (size_t i = 0; i < YOLO_FEATURES; ++i) {
            size_t count = tensor_count(model->features[i]);
            if (count > capacity) capacity = count;
        }
        feature_dump = malloc(capacity * sizeof(float));
        failed = feature_dump == NULL;
    }
    for (size_t i = 0; i < YOLO_FEATURES && !failed; ++i) {
        char name[32];
        snprintf(name, sizeof(name), "feature-%02zu.f32", i);
        Tensor feature = model->features[i];
        if (native) {
            nhwc_to_nchw_f32(feature.data, feature_dump, feature.h * feature.w, (int)feature.c);
            feature.data = feature_dump;
        }
        failed = write_tensor(argv[3], name, feature);
    }
    free(feature_dump);
    yolo_model_destroy(model);
    return failed ? 1 : 0;
}
