#ifndef FASTCODE_MAXPOOL_H
#define FASTCODE_MAXPOOL_H

#include <stddef.h>

/* Ray: 5x5 stride-1 max pool with negative-infinity padding, AVX2 required.
 * Input/output: contiguous [n,c,h,w], finite FP32 values. Shape is preserved.
 * 20x20 maps use a fused full-lane AVX2 schedule. Prefer 64-byte-aligned caller
 * allocations for throughput; unaligned buffers remain valid. No packing.
 * Caller owns disjoint input, output and scratch buffers. No allocations.
 * Workspace query returns float count for one channel's horizontal maxima and
 * halo rows, reused across all batches/channels; 0 means invalid dimensions.
 * Forward returns 0 on success, -1 for invalid arguments/insufficient workspace
 * without writing buffers. NaN and signed-zero bit-pattern behavior is unspecified.
 */
size_t maxpool5x5_workspace_floats(int n, int c, int h, int w);
int maxpool5x5_f32(const float *input, float *output, int n, int c, int h, int w,
                  float *scratch, size_t scratch_count);

/* Single image NHWC maxpool, caller provides h*w*c floats of workspace. */
void maxpool5x5_nhwc_kernel_f32(const float *input, float *output, int h, int w, int c,
                               float *scratch);

#endif
