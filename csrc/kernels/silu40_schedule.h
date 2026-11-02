/* Shared constants and operation order for native and portable SiLU40. */
#ifndef FASTCODE_SILU40_SCHEDULE_H
#define FASTCODE_SILU40_SCHEDULE_H
struct silu40_constants { float c[10][8]; int bias[8]; };
_Static_assert(sizeof(float) == 4 && sizeof(int) == 4 &&
               offsetof(struct silu40_constants, bias) == 320,
               "SiLU assembly requires FP32 and 32-bit integers");
#define SILU40_REPEAT8(x) {x,x,x,x,x,x,x,x}
_Alignas(32) static const struct silu40_constants silu40_c = {
    {
        SILU40_REPEAT8(-0.0f),
        SILU40_REPEAT8(80.0f),
        SILU40_REPEAT8(1.4426950408889634f),
        SILU40_REPEAT8(0.693359375f),
        SILU40_REPEAT8(-0.00021219444005469058f),
        SILU40_REPEAT8(1.0f / 120.0f),
        SILU40_REPEAT8(1.0f / 24.0f),
        SILU40_REPEAT8(1.0f / 6.0f),
        SILU40_REPEAT8(0.5f),
        SILU40_REPEAT8(1.0f),
    }, SILU40_REPEAT8(127)
};
#undef SILU40_REPEAT8

/* PREPARE includes range checking, reduction and the first Horner update.
 * Each later HORNER advances that stream once. FINISH builds its scale,
 * denominator, quotient and store. All PREPAREs precede the first FINISH.
 */
#define SILU40_SCHEDULE \
    SILU40_PREPARE(0, 5, 10, 0) \
    SILU40_PREPARE(1, 6, 11, 32) \
    SILU40_HORNER(0, 10, 28) \
    SILU40_PREPARE(2, 7, 12, 64) \
    SILU40_HORNER(0, 10, 32) \
    SILU40_HORNER(1, 11, 28) \
    SILU40_PREPARE(3, 8, 13, 96) \
    SILU40_HORNER(0, 10, 36) \
    SILU40_HORNER(1, 11, 32) \
    SILU40_HORNER(2, 12, 28) \
    SILU40_PREPARE(4, 9, 14, 128) \
    SILU40_HORNER(0, 10, 36) \
    SILU40_FINISH(0, 5, 10, 0) \
    SILU40_HORNER(1, 11, 36) \
    SILU40_HORNER(2, 12, 32) \
    SILU40_HORNER(3, 13, 28) \
    SILU40_HORNER(1, 11, 36) \
    SILU40_FINISH(1, 6, 11, 32) \
    SILU40_HORNER(2, 12, 36) \
    SILU40_HORNER(3, 13, 32) \
    SILU40_HORNER(4, 14, 28) \
    SILU40_HORNER(2, 12, 36) \
    SILU40_FINISH(2, 7, 12, 64) \
    SILU40_HORNER(3, 13, 36) \
    SILU40_HORNER(4, 14, 32) \
    SILU40_HORNER(3, 13, 36) \
    SILU40_FINISH(3, 8, 13, 96) \
    SILU40_HORNER(4, 14, 36) \
    SILU40_HORNER(4, 14, 36) \
    SILU40_FINISH(4, 9, 14, 128)
#endif
