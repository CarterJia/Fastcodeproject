# Direct 24x4 versus 6x16 convolution tiles

Isolated experiment; production `csrc/kernels/conv.c` is unchanged.

Both kernels compute the same 24 spatial positions by all output channels, for one interior output row, 3x3 convolution, FP32, no bias/activation. Both use twelve explicit AVX2 accumulators, intrinsics, and pragma-unrolled filter taps, matching the production tile style. Compilation enables AVX2/FMA only (16 architectural vector registers). There is no input patch packing, blocking, or tensor conversion inside the timed region.

- `spatial_s1/s2`: 24x4 tiles, NCHW input/output, OIHW weights; ci/r/k reduction order. Stride 2 uses ordinary loads, shuffle and lane permutation. The last vector uses a masked load to avoid reading beyond the 49-column patch.
- `channel_nchw_s1/s2`: 6x16 tiles, NCHW input, ordinary HWIO weights and NHWC output; ci/r/k order.
- `channel_nhwc_s1/s2`: same explicit tile, ordinary NHWC input, HWIO weights, NHWC output; ci/r/k order.
- `channel_nhwc_ci_inner_s1/s2`: same as above but r/k/ci order, matching contiguous channels in NHWC/HWIO. The changed FP32 accumulation order is checked against a double reference.

All layouts are unblocked, unpadded tensors. The harness creates equivalent copies before timing; the benchmark assumes the pipeline already provides the corresponding layout. HWIO is a global weight layout, not a per-microtile packed panel. Conversion costs are excluded, so results are not an end-to-end NCHW pipeline speedup.

The channel variants use output-channel blocks outermost and four spatial tiles within each block. Co must be divisible by 16. No spatial tails or convolution boundary padding are included. The input must contain at least 3 valid rows and 26/49 columns for stride 1/2. Input/output pointers are deliberately unaligned by one float.

## Reproduce on Linux

```
make check
make sanitize
ROUNDS=9 TARGET_SEC=.02 taskset -c 2 ./bench > results.csv
```

`generate.py` generates readable explicit-accumulator `kernels.c`; Python is not needed to build checked-in sources. `run.py` orchestrates GCC/Clang runs on ece018/ece023 using local SSH credentials. It stages binaries in private temporary directories because AFS access is unavailable on some hosts.

Each timed shape is checked against double-accumulated scalar NCHW convolution for both strides and every variant. A ci=17 case also checks nonuniform reduction lengths. There are 64 checks, including output sentinels and deliberately unaligned buffers. ASan/UBSan checks input bounds and other C accesses.

Per sample: 100 warmup calls, adaptive batches to >=20ms, 9 rounds with rotating variant order. Report median. FLOPs = 2*24*co*ci*9 per call; each variant computes identical amounts of useful work. Scaled cycles = serialized RDTSC ticks * (3.2/2.1), as requested. These are not actual measured core cycles. Wall-clock GFLOP/s is also saved. Repeated microtiles are warm-cache workloads, although large active footprints may exceed L1.

Raw samples are in `<host>_<binary>.csv`; `summary.json` contains per-shape medians. Machine metadata, validation logs, and GCC disassembly are retained. Results on shared machines may vary with load/frequency.
