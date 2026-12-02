#ifndef FASTCODE_IO_H
#define FASTCODE_IO_H

#include <stddef.h>

/* Raw little-endian FP32 on ECE006. Reads exactly count values.
 * Returns zero on success. Discard the destination on any read error. */
int read_f32_file(const char *path, float *data, size_t count);
/* Publish a complete file by renaming a temporary in the destination directory. */
int write_f32_file(const char *path, const float *data, size_t count);

#endif
