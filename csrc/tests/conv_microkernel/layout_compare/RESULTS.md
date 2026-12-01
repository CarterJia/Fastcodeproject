# No-packing tile/layout comparison

Both kernels compute 24 spatial positions times co output channels. 6x16 uses four spatial tiles; 24x4 uses co/4 channel tiles. See README.md for contracts and timing. No production code changed.

All values below are medians of 9 rounds, warmed, >=20ms per timed batch, CPU 2. Metric: FLOPs / (RDTSC ticks * 3.2/2.1), not actual core-cycle counts. Conversions and allocation are excluded. Both kernels use AVX2/FMA only.

## Main comparison: native layouts

24x4: NCHW/OIHW/NCHW, ci/r/k reduction. 6x16: NHWC/HWIO/NHWC, r/k/ci reduction. Both use twelve explicit accumulators, pragma-unrolled 3x3 taps, and no patch packing or cache blocking.

### ece023 / GCC 8.5

| ci | co | H x W | 24x4 s1 | 24x4 s2 | 6x16 s1 | 6x16 s2 |
|---:|---:|:---|---:|---:|---:|---:|
| 3 | 16 | 3x49 | 25.97 | 15.07 | 17.87 | 18.09 |
| 16 | 16 | 320x320 | 22.03 | 12.91 | 26.56 | 26.34 |
| 32 | 64 | 160x160 | 22.13 | 12.82 | 23.29 | 23.10 |
| 64 | 64 | 80x80 | 22.42 | 12.91 | 23.43 | 23.80 |
| 128 | 128 | 40x80 | 21.92 | 12.87 | 21.57 | 21.45 |
| 512 | 16 | 5x55 | 22.25 | 14.76 | 24.46 | 24.55 |
| 512 | 64 | 3x49 | 23.40 | 15.86 | 9.49 | 9.07 |

### ece023 / Clang

| ci | co | H x W | 24x4 s1 | 24x4 s2 | 6x16 s1 | 6x16 s2 |
|---:|---:|:---|---:|---:|---:|---:|
| 3 | 16 | 3x49 | 25.52 | 10.86 | 20.46 | 20.64 |
| 16 | 16 | 320x320 | 22.00 | 9.49 | 24.15 | 24.03 |
| 32 | 64 | 160x160 | 22.26 | 9.84 | 23.14 | 23.05 |
| 64 | 64 | 80x80 | 22.25 | 9.67 | 23.36 | 23.22 |
| 128 | 128 | 40x80 | 20.97 | 9.30 | 20.25 | 19.90 |
| 512 | 16 | 5x55 | 22.09 | 10.44 | 23.50 | 22.84 |
| 512 | 64 | 3x49 | 23.91 | 10.79 | 9.43 | 8.96 |

### ece018 / GCC 8.5

| ci | co | H x W | 24x4 s1 | 24x4 s2 | 6x16 s1 | 6x16 s2 |
|---:|---:|:---|---:|---:|---:|---:|
| 3 | 16 | 3x49 | 22.54 | 13.27 | 15.36 | 15.78 |
| 16 | 16 | 320x320 | 18.48 | 10.61 | 22.53 | 22.04 |
| 32 | 64 | 160x160 | 19.06 | 11.02 | 19.98 | 19.15 |
| 64 | 64 | 80x80 | 17.61 | 10.14 | 19.55 | 19.70 |
| 128 | 128 | 40x80 | 18.24 | 10.61 | 18.47 | 17.44 |
| 512 | 16 | 5x55 | 18.56 | 12.08 | 20.93 | 19.29 |
| 512 | 64 | 3x49 | 19.39 | 13.03 | 8.37 | 8.09 |

### ece018 / Clang

| ci | co | H x W | 24x4 s1 | 24x4 s2 | 6x16 s1 | 6x16 s2 |
|---:|---:|:---|---:|---:|---:|---:|
| 3 | 16 | 3x49 | 21.43 | 8.96 | 17.29 | 17.50 |
| 16 | 16 | 320x320 | 18.19 | 7.45 | 20.36 | 20.55 |
| 32 | 64 | 160x160 | 18.84 | 8.37 | 19.62 | 19.72 |
| 64 | 64 | 80x80 | 18.95 | 8.25 | 18.67 | 19.30 |
| 128 | 128 | 40x80 | 17.72 | 7.80 | 16.98 | 16.78 |
| 512 | 16 | 5x55 | 18.43 | 8.91 | 20.18 | 18.88 |
| 512 | 64 | 3x49 | 20.23 | 9.26 | 8.74 | 8.28 |

## Loop-order and input-layout controls (ece023 / GCC)

All 6x16 variants below use HWIO weights and NHWC output. NCHW and NHWC original-order variants retain ci/r/k reduction; the final variant uses r/k/ci.

| ci/co | NCHW input s1/s2 | NHWC original order s1/s2 | NHWC ci-inner s1/s2 |
|---|---:|---:|---:|
| 3/16 | 18.71 / 19.80 | 17.31 / 13.95 | 17.87 / 18.09 |
| 16/16 | 19.79 / 19.39 | 21.63 / 17.43 | 26.56 / 26.34 |
| 32/64 | 18.12 / 18.23 | 20.26 / 16.13 | 23.29 / 23.10 |
| 64/64 | 17.51 / 18.57 | 20.39 / 16.39 | 23.43 / 23.80 |
| 128/128 | 16.11 / 14.68 | 17.81 / 14.60 | 21.57 / 21.45 |
| 512/16 | 17.85 / 17.12 | 15.91 / 11.28 | 24.46 / 24.55 |
| 512/64 | 7.31 / 7.41 | 7.30 / 6.80 | 9.49 / 9.07 |

## Findings and limits

- NHWC/HWIO with ci innermost largely removes the stride-2 penalty. On ece023/GCC the first six shapes retain about 99-102% of stride-1 throughput; the largest-weight shape retains about 96%. Small reversals are measurement/cache variation, not a universal stride-2 advantage.
- Peak shown: 26.56 (s1) and 26.34 (s2) for ci=co=16. This is a warm interior-panel benchmark, not full-layer performance.
- The 512-input/64-output-channel shape performs poorly for 6x16 under both compilers and both hosts. HWIO is not equivalent to compact per-output-block weight panels: a selected 16-channel slice is separated by the full co stride. The full weight tensor is 1.125 MiB, with 288 KiB selected per 16-channel block, revisited for each spatial tile. Cache/weight-reuse effects are plausible causes; this experiment does not isolate them with hardware counters. Global dimension order alone does not guarantee optimal cache behavior.
- GCC assembly has no vector stack references in the ci-inner 6x16 variants or s1 24x4. Several original-order 6x16 variants spill. The direct s2 spatial variant has vector stack references and shuffle overhead. Thus results characterize these matching intrinsic implementations, not the best possible implementation of each shape.
- This 24x4 stride-2 baseline is the straightforward load/shuffle adaptation. It is not the previous optimized 24x8 kernel using 32 YMM registers via AVX-512VL.
- Standard HWIO/NHWC arrays are supplied before timing. If the actual pipeline remains NCHW/OIHW, conversion costs must be added. No padding, tails, bias, activation, or full-network memory traffic is measured.

## Validation

GCC and Clang each passed all 64 reference/unaligned/output-sentinel cases; Clang ASan/UBSan also passed. Every timed input shape is scalar-reference checked. Raw CSVs preserve all 2016 timed samples (7 shapes x 8 variants x 9 rounds x 2 hosts x 2 compilers). summary.json contains per-configuration medians. bench.asm is GCC disassembly.
