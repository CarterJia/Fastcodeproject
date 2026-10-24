# Fused pack/pad versus separate SIMD pad and pack

Run `make check`, `make sanitize`, or `make run` on an AVX2 Linux machine.
Production conv.c is unchanged. pack_pad_snapshot.c is the function extracted
from the remote conv.c when this comparison was created.

Both paths produce exactly [h][ceil(w/24)][ci][3][32], for one CHW image,
3x3 stride 1, padding 1. All unused output lanes are zero.

The separate implementation first copies input into a zero-bordered CHW
buffer using AVX2. Its physical row pitch includes extra zeros to permit four
safe full-vector loads at the final patch. The pack stage uses AVX2 loads,
bitwise lane masks, and stores. All scratch-buffer initialization required
on each invocation is included in padding time. Allocation is excluded from
both paths, and buffers are reused. No convolution is timed.

CSV modes: 0=current fused pack_pad, 1=pad+pack together, 2=pad only,
3=pack only using an already padded input. Compare modes 0 and 1 for the
end-to-end result; separately timed stages need not sum to mode 1 because
their cache conditions differ.

Seven rounds rotate mode order. Each measurement has 20 warmup calls and
adaptive iteration counts targeting at least 30 ms per sample. CPU affinity
is core 2. Report medians across rounds. CLOCK_MONOTONIC supplies elapsed
time; LFENCE/RDTSC/LFENCE supplies ticks, scaled by 3.2/2.1 to match the
previous benchmarks. These are estimated cycles, not hardware core cycles.
Packing has no arithmetic FLOPs, so FLOPs/cycle is not applicable.

380 small cases compare both methods against a scalar reference, including
heights 1 and 2, narrow widths, and 24-wide tile boundaries. Each benchmark
shape is also reference-checked before timing. Shapes are representative
feature-map sizes; this is not a measured whole-model execution trace.
