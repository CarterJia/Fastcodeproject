#define _POSIX_C_SOURCE 200809L
#include "io.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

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

int write_f32_file(const char *path, const float *data, size_t count)
{
    char temporary[strlen(path) + sizeof(".XXXXXX")];
    snprintf(temporary, sizeof(temporary), "%s.XXXXXX", path);
    int fd = mkstemp(temporary);
    if (fd < 0) {
        perror(path);
        return -1;
    }
    FILE *file = fdopen(fd, "wb");
    if (file) {
        int complete = fwrite(data, sizeof(*data), count, file) == count;
        if (fclose(file) != 0) complete = 0;
        if (complete && rename(temporary, path) == 0) return 0;
    } else {
        close(fd);
    }
    perror(path);
    unlink(temporary);
    return -1;
}
