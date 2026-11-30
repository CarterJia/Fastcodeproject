#ifndef CONV1X1_LAYER_EXPERIMENT_H
#define CONV1X1_LAYER_EXPERIMENT_H
#include <stddef.h>
#include <stdint.h>
/* Experimental batch=1 FP32 NCHW Conv1x1, no bias/activation.
 * mr is 4/5/6/10 (Nr=24/16/16/8); kc=0 means full Cin. Positive dimensions, finite inputs,
 * nonoverlapping adequately sized buffers required. No allocations inside.
 * pw needs ceil(cout/mr)*cin*mr floats, scratch needs min(kc,cin)*Nr
 * floats (cin*Nr when kc=0). Output needs cout*spatial floats.
 * pack: weights[oc][ic] -> pw[oc/mr][ic][oc%mr], zero padded oc tail.
 * forward: packs input inside every invocation; accumulate chunk partial sums.
 * Mr4/10 support full Cin only (kc=0 or kc>=cin); smaller KC is rejected.
 * Returns 1 for invalid arguments or size overflow, 0 on success. */
int conv1x1_layer_pack(const float *w, float *pw, size_t cin, size_t cout, int mr);
int conv1x1_layer_packed(const float *x, const float *pw, float *y, float *scratch,
                         size_t cin, size_t cout, size_t spatial, int mr, size_t kc);
/* Input-only variant: original weights[cout][cin], no weight transformation.
 * KC=0/full Cin only. Scratch needs cin*Nr floats (Mr4/5/6/10 -> Nr24/16/16/8). Input packing is inside
 * every invocation. Uses input-packed Mr x Nr kernels for full tiles;
 * channel tails use a 1xNr AVX2 reduction, spatial tails a bounded temp tile. */
int conv1x1_layer_input_packed(const float *x, const float *w, float *y, float *scratch,
                              size_t cin, size_t cout, size_t spatial, int mr);
/* Separate diagnostic full-Cin traversal, timers in thread CPU nanoseconds.
 * stats[6]: weight/input/compute/total/empty timer-pair ns, spatial tile count.
 * Same buffer sizes as packed KC=0; raw intervals include timer overhead.
 * Diagnostic Mr5/6 use the existing both-packed tile entry points, whereas the
 * ordinary layer uses chunk5/6. This is not an additive exact decomposition. */
int conv1x1_layer_profile(const float *x, const float *w, float *pw, float *y,
                         float *scratch, size_t cin, size_t cout, size_t spatial,
                         int mr, uint64_t *stats);
/* Weight-only full-Cin operator. Original NCHW input; no input copying or
 * scratch allocation. pw uses the same padded layout as conv1x1_layer_pack.
 * Scalar reductions handle spatial/output-channel tails; output overwritten. */
int conv1x1_layer_weight_packed(const float *x, const float *pw, float *y,
                               size_t cin, size_t cout, size_t spatial, int mr);
/* Pack whole input before computation, every invocation. Buffer layout:
 * [ceil(spatial/Nr)][cin][Nr], last panel zero padded. No allocation; original
 * weights and same compute/tails as streaming input-only. Returns 1 on error. */
int conv1x1_layer_input_full_packed(const float *x, const float *w, float *y,
                                   float *packed, size_t cin, size_t cout,
                                   size_t spatial, int mr);
/* Same full packed-input layout. Prepare separately, then reuse unchanged
 * input panels across compute calls; compute never reads original input. */
int conv1x1_layer_pack_input_full(const float *x, float *packed,
                                 size_t cin, size_t spatial, int mr);
int conv1x1_layer_compute_input_full(const float *packed, const float *w, float *y,
                                    size_t cin, size_t cout, size_t spatial, int mr);
/* Full-image both-packed path. px=[ceil(spatial/Nr)][cin][Nr],
 * pw=[ceil(cout/Mr)][cin][Mr]. Both are zero padded in their final panels.
 * compute reads prepared panels only; both_full completes weight packing and
 * ALL input packing before any compute. Caller preallocates all buffers. */
int conv1x1_layer_compute_both_full(const float *px, const float *pw, float *y,
                                   size_t cin, size_t cout, size_t spatial, int mr);
int conv1x1_layer_both_full(const float *x, const float *w, float *px,
                           float *pw, float *y, size_t cin, size_t cout,
                           size_t spatial, int mr);
#endif
