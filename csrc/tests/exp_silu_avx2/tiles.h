#ifndef FASTCODE_EXP_SILU_TILES_H
#define FASTCODE_EXP_SILU_TILES_H
/* Fast-only, count fixed at 8*U. All lanes must be finite in [-80,80].
 * Caller guarantees AVX2/FMA and nonoverlapping valid arrays. */
#define DECLARE_TILE(U) \
    void exp_tile_u##U(const float *, float *); \
    void silu_tile_u##U(const float *, float *);
DECLARE_TILE(1) DECLARE_TILE(2) DECLARE_TILE(4) DECLARE_TILE(5)
#undef DECLARE_TILE
#endif
