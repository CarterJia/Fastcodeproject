#ifndef FASTCODE_SILU_RCP_H
#define FASTCODE_SILU_RCP_H
#include "kernels.h"
/* Experimental raw-RCP numerical contract, distinct from the original DIV path.
 * All arrays are FP32, nonoverlapping, unaligned pointers supported, n=0 permits
 * null. Guarded entries handle arbitrary input values and tails. Fast entries
 * require EVERY input finite in [-80,80]; only their short scalar tails use libm.
 * Native validation gate: abs(error) <= 1e-5 + 5e-4*abs(reference).
 * Original 1e-5 + 1e-5*abs(reference) failures are reported separately. */
#define DECLARE_RCP(U) \
    void silu_rcp_u##U(const float *, float *, size_t); \
    void silu_rcp_fast_u##U(const float *, float *, size_t); \
    void silu_rcp_tile_u##U(const float *, float *);
DECLARE_RCP(1)
DECLARE_RCP(4)
DECLARE_RCP(5)
#undef DECLARE_RCP
#endif
