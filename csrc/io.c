#include "io.h"
#include <stdio.h>

int read_f32_file(const char *path, float *data, size_t count)
{
    FILE *file = fopen(path, "rb");
    if (!file) {
        perror(path);
        return -1;
    }
    int valid = fread(data, sizeof(*data), count, file) == count &&
                fgetc(file) == EOF && !ferror(file);
    if (fclose(file) != 0) valid = 0;
    if (!valid) fprintf(stderr, "%s: expected exactly %zu FP32 values\n", path, count);
    return valid ? 0 : -1;
}
