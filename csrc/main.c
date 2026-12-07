#include "io.h"
#include "model.h"
#include <stdio.h>
#include <string.h>
#include <sys/stat.h>

static int same_file(const char *a, const char *b)
{
    struct stat first, second;
    return stat(a, &first) == 0 && stat(b, &second) == 0 &&
           first.st_dev == second.st_dev && first.st_ino == second.st_ino;
}

int main(int argc, char **argv)
{
    int nhwc = argc == 5 && strcmp(argv[1], "--forward-nhwc") == 0;
    int native = argc == 5 && strcmp(argv[1], "--forward-native-nhwc") == 0;
    int strict_io = argc == 5 && strcmp(argv[1], "--forward-native-nhwc-io") == 0;
    int forward = nhwc || native || strict_io || (argc == 5 && strcmp(argv[1], "--forward") == 0);
    if (!forward && !(argc == 4 && strcmp(argv[1], "--setup") == 0)) {
        int help = argc == 2 && strcmp(argv[1], "--help") == 0;
        fprintf(help ? stdout : stderr, "Usage: %s --forward WEIGHTS.f32 INPUT.f32 PREDICTIONS.f32\n"
                                        "       %s --forward-nhwc WEIGHTS.f32 INPUT.f32 PREDICTIONS.f32\n"
                                        "       %s --forward-native-nhwc WEIGHTS.f32 INPUT.f32 PREDICTIONS.f32\n"
                                        "       %s --forward-native-nhwc-io WEIGHTS.f32 INPUT_NHWC.f32 PREDICTIONS.f32\n"
                                        "       %s --setup WEIGHTS.f32 INPUT.f32\n", argv[0], argv[0], argv[0], argv[0], argv[0]);
        return help ? 0 : 1;
    }
    if (forward && (same_file(argv[2], argv[4]) || same_file(argv[3], argv[4]))) {
        fputs("Choose an output file distinct from the weights and input.\n", stderr);
        return 1;
    }
    YoloModel *model = yolo_model_create();
    if (!model) {
        fputs("Unable to allocate YOLOv8n model\n", stderr);
        return 1;
    }
    Tensor input = model->input;
    int ok = read_f32_file(argv[2], model->parameters, model->parameter_count) == 0 &&
             read_f32_file(argv[3], input.data, input.n * input.c * input.h * input.w) == 0;
    if (ok && forward) {
        ok = (!nhwc || yolo_model_prepare_nhwc(model) == 0) &&
             (!native || yolo_model_prepare_native_nhwc(model) == 0) &&
             (!strict_io || yolo_model_prepare_native_nhwc_io(model) == 0) &&
             yolo_model_forward(model) == 0;
        if (ok)
            ok = write_f32_file(argv[4], model->predictions.data,
                                model->predictions.c * model->predictions.w) == 0;
        else
            fputs("YOLOv8n forward pass failed\n", stderr);
    } else if (ok) {
        printf("Model ready: %zu parameters, input %zux%zux%zux%zu, %d convolutions\n",
               model->parameter_count, input.n, input.c, input.h, input.w, YOLO_CONVOLUTIONS);
    }
    yolo_model_destroy(model);
    return ok ? 0 : 1;
}
