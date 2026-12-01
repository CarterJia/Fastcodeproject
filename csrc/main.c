#include "io.h"
#include "model.h"
#include <stdio.h>
#include <string.h>

int main(int argc, char **argv)
{
    if (argc != 4 || strcmp(argv[1], "--setup") != 0) {
        int help = argc == 2 && strcmp(argv[1], "--help") == 0;
        fprintf(help ? stdout : stderr, "Usage: %s --setup WEIGHTS.f32 INPUT.f32\n", argv[0]);
        return help ? 0 : 1;
    }
    YoloModel *model = yolo_model_create();
    if (!model) {
        fputs("Unable to allocate YOLOv8n model\n", stderr);
        return 1;
    }
    Tensor input = model->input;
    int ok = read_f32_file(argv[2], model->parameters, model->parameter_count) == 0 &&
             read_f32_file(argv[3], input.data, input.n * input.c * input.h * input.w) == 0;
    if (ok)
        printf("Model ready: %zu parameters, input %zux%zux%zux%zu, %d convolutions\n",
               model->parameter_count, input.n, input.c, input.h, input.w, YOLO_CONVOLUTIONS);
    yolo_model_destroy(model);
    return ok ? 0 : 1;
}
