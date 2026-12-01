# Weight panels for 6x16 convolution

Isolated follow-up to `../layout_compare`. Production conv.c and earlier experiments are unchanged.

All 6x16 variants use ordinary NHWC input/output, twelve AVX2 accumulator registers, two weight vectors and successive scalar pixel broadcasts. The reduction order is ky/kx/ci. No activation packing occurs. All variants compute the same 24 spatial positions by co output channels, for 3x3 interior convolution, stride 1 or 2.

- `hwio`: ordinary `[ky][kx][ci][co]` weights.
- `compact`: `[co/16][ky][kx][ci][16]` weight panels. Only weight addressing changes; loop nesting remains the same.
- `compact_b32`, `compact_b128`: identical packed weights, but each filter tap is processed in blocks of 32/128 input channels across the four spatial tiles before advancing. Partial output loads/stores are included in kernel timing. This distinguishes packing alone from packing plus improved temporal reuse.
- `spatial`: previous unpacked 24x4 NCHW/OIHW control, unchanged.

Co must be divisible by 16. Spatial tails, boundary padding, bias and activation are outside scope. Buffers are unaligned by one float for activation/output, while weights are 64-byte aligned. Packing does not increase weight storage; source and destination are separate allocations in this harness.

`pack_weights` copies HWIO to compact panels using two AVX2 loads and stores per 16 weights. When co=16, both layouts are identical and production code could skip the copy. Measured packing costs intentionally still include the copy for this control. These costs do not include OIHW-to-HWIO conversion. With fixed inference weights, packing can be performed once, not once per convolution invocation.

The first seven shapes match the previous experiment. Additional shapes hold H=3,W=49 and ci=512 while varying co=16/32/64/128, and hold co=64 while varying ci=64/128/256/512. A ci=17 correctness-only case checks reduction-block tails.

Run `make check`, `make sanitize`, then `ROUNDS=7 TARGET_SEC=.01 taskset -c 2 ./bench > results.csv`. `packing.csv` records separate packing measurements. `PACK_CSV` overrides its filename. `run.py` stages binaries on ece018/ece023 and runs GCC and Clang; samples are warmed, >=10ms adaptive batches, seven rounds, rotating kernel order. FLOPs/scaled cycle uses RDTSC ticks * 3.2/2.1, not actual core cycles. Packing is measured in time/scaled cycles/nominal read+write bandwidth, not FLOPs.

Scalar double reference and ASan/UBSan cover all 140 variant/shape combinations. All timed shapes are reference checked. Kernel timing excludes layout conversion, allocation and packing. Packing timing uses warm reusable buffers and excludes allocation; it is not a cold-start measurement. These are repeated interior-panel measurements, not complete layer or network latency.
