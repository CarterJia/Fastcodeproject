#ifndef FASTCODE_MODEL_PACKING_H
#define FASTCODE_MODEL_PACKING_H

#include <stdbool.h>
#include "c2f.h"
#include "conv1x1.h"

/* Candidate selected by the packing benchmark. */
static inline bool yolo_c2f_should_pack(int ci, int co, size_t plane)
{
    return plane == 400 && ci == 384 && co == 256;
}

static inline size_t yolo_c2f_pack_floats(const C2fConfig *config, size_t plane)
{
    int first_ci = config->cin;
    int last_ci = (2 + config->blocks) * config->hidden;
    size_t first = yolo_c2f_should_pack(first_ci, 2 * config->hidden, plane)
        ? conv1x1_pack_floats(first_ci, plane) : 0;
    size_t last = yolo_c2f_should_pack(last_ci, config->cout, plane)
        ? conv1x1_pack_floats(last_ci, plane) : 0;
    return first > last ? first : last;
}

#endif
