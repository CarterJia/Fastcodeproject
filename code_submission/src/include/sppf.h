#ifndef FASTCODE_SPPF_H
#define FASTCODE_SPPF_H

#include <stddef.h>

typedef struct {
    int cin, cout; /* Hidden channels are cin / 2. cin must be at least 2. */
} SppfConfig;

typedef struct {
    const float *cv1_weight; /* [cin/2, cin], BN folded. */
    const float *cv1_bias;   /* [cin/2], or NULL for zero bias. */
    const float *cv2_weight; /* [cout, 4*(cin/2)], BN folded. */
    const float *cv2_bias;   /* [cout], or NULL for zero bias. */
} SppfWeights;

/* YOLOv8 SPPF: 1x1 Conv+SiLU, three sequential 5x5 stride-1 pools with
 * negative-infinity padding, ordered channel concat, then 1x1 Conv+SiLU.
 * No shortcut. AVX2 and FMA required. FP32 contiguous NCHW input/output,
 * OIHW weights. H/W are preserved. No allocation, I/O or global state.
 * Workspace holds four branches, pooling scratch and packed input panels. It is
 * reused across batch elements. Returns a float count, or 0 if invalid.
 */
size_t sppf_workspace_floats(const SppfConfig *config, int h, int w);

/* Caller owns correctly sized, mutually disjoint input/output/weights/scratch.
 * Bias pointers may be NULL. Inputs/weights must be finite; arithmetic must
 * remain representable in FP32. Alignment is optional (64 bytes recommended).
 * Returns 0 on success, -1 on invalid dimensions/pointers/workspace size,
 * without modifying buffers for invalid arguments. Does not check overlap.
 */
int sppf_forward_f32(const float *input, float *output, int batch, int h, int w,
                     const SppfConfig *config, const SppfWeights *weights,
                     float *scratch, size_t scratch_floats);

/* Optional projection callback for callers that supply their own Conv1x1. */
typedef void SppfProjection(const float *input, float *output, const float *weight,
                            const float *bias, int cin, int cout, size_t pixels,
                            void *context);
int sppf_forward_with_context(const float *input, float *output, int batch, int h, int w,
                              const SppfConfig *config, const SppfWeights *weights,
                              float *scratch, size_t scratch_floats,
                              SppfProjection *project, void *context);

#endif
