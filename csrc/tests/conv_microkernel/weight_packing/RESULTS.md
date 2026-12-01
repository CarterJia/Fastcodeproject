# Compact weight panel experiment

All kernel figures are median FLOPs/scaled cycle (RDTSC ticks * 3.2/2.1). Both stride values are shown as s1 / s2. No packing or layout conversion is included in kernel timing. All 6x16 kernels use NHWC activation input/output. See README for complete method.

## ece023 / GCC

| shape | ci/co | HxW | HWIO | compact only | compact + block32 | compact + block128 | 24x4 control |
|---:|---|---|---:|---:|---:|---:|---:|
| 0 | 3/16 | 3x49 | 16.29 / 15.90 | 16.28 / 15.93 | 11.40 / 12.08 | 10.31 / 12.35 | 21.49 / 13.56 |
| 1 | 16/16 | 320x320 | 22.92 / 22.32 | 23.15 / 22.89 | 19.63 / 19.57 | 19.92 / 19.62 | 18.43 / 10.97 |
| 2 | 32/64 | 160x160 | 19.77 / 19.34 | 20.09 / 20.97 | 20.48 / 19.90 | 20.38 / 20.04 | 17.92 / 10.24 |
| 3 | 64/64 | 80x80 | 21.28 / 21.06 | 21.33 / 21.03 | 20.35 / 20.42 | 22.23 / 22.56 | 18.95 / 11.12 |
| 4 | 128/128 | 40x80 | 18.76 / 18.37 | 21.24 / 21.15 | 20.22 / 19.92 | 22.78 / 22.61 | 18.59 / 10.98 |
| 5 | 512/16 | 5x55 | 21.57 / 21.36 | 21.79 / 21.58 | 19.45 / 19.23 | 22.37 / 22.05 | 19.73 / 13.00 |
| 6 | 512/64 | 3x49 | 9.70 / 8.99 | 20.53 / 19.83 | 18.41 / 18.18 | 21.09 / 20.37 | 21.35 / 13.90 |
| 8 | 512/16 | 3x49 | 20.57 / 21.29 | 20.41 / 20.41 | 16.38 / 19.03 | 21.15 / 22.02 | 21.16 / 12.81 |
| 9 | 512/32 | 3x49 | 20.38 / 20.92 | 21.39 / 20.68 | 14.91 / 18.23 | 21.58 / 18.41 | 18.43 / 10.66 |
| 10 | 512/128 | 3x49 | 8.99 / 9.28 | 19.68 / 19.74 | 18.54 / 17.68 | 19.94 / 19.53 | 20.09 / 13.52 |
| 11 | 256/64 | 3x49 | 20.09 / 18.01 | 20.13 / 21.39 | 20.13 / 19.11 | 22.52 / 21.84 | 21.62 / 13.92 |
| 12 | 128/64 | 3x49 | 19.83 / 19.46 | 20.77 / 19.53 | 19.02 / 18.60 | 21.88 / 22.33 | 21.02 / 12.81 |
| 13 | 64/64 | 3x49 | 19.95 / 20.58 | 20.85 / 19.91 | 19.24 / 20.12 | 21.56 / 21.92 | 20.69 / 12.53 |

## ece023 / Clang

| shape | ci/co | HxW | HWIO | compact only | compact + block32 | compact + block128 | 24x4 control |
|---:|---|---|---:|---:|---:|---:|---:|
| 0 | 3/16 | 3x49 | 17.78 / 17.56 | 16.27 / 17.67 | 9.79 / 11.76 | 11.57 / 11.62 | 22.34 / 10.12 |
| 1 | 16/16 | 320x320 | 20.43 / 19.87 | 20.01 / 21.20 | 16.53 / 16.76 | 16.53 / 16.73 | 19.08 / 8.68 |
| 2 | 32/64 | 160x160 | 19.48 / 19.60 | 20.14 / 21.07 | 17.14 / 17.23 | 17.35 / 17.52 | 18.76 / 8.47 |
| 3 | 64/64 | 80x80 | 19.86 / 19.84 | 20.03 / 20.42 | 17.16 / 17.01 | 18.64 / 18.86 | 19.31 / 8.64 |
| 4 | 128/128 | 40x80 | 15.47 / 15.28 | 19.72 / 19.34 | 17.10 / 16.42 | 18.25 / 18.48 | 18.74 / 8.55 |
| 5 | 512/16 | 5x55 | 19.96 / 19.25 | 19.46 / 19.77 | 15.62 / 16.45 | 18.25 / 18.59 | 19.28 / 9.45 |
| 6 | 512/64 | 3x49 | 9.45 / 8.95 | 19.10 / 18.02 | 16.28 / 16.00 | 17.55 / 17.90 | 21.13 / 10.64 |
| 8 | 512/16 | 3x49 | 19.97 / 19.34 | 19.63 / 20.09 | 16.71 / 16.43 | 18.32 / 18.46 | 21.32 / 10.37 |
| 9 | 512/32 | 3x49 | 18.06 / 16.87 | 19.68 / 19.43 | 16.65 / 16.39 | 18.32 / 18.26 | 21.25 / 10.60 |
| 10 | 512/128 | 3x49 | 9.13 / 9.10 | 18.75 / 18.57 | 15.90 / 15.96 | 17.32 / 17.70 | 21.15 / 10.56 |
| 11 | 256/64 | 3x49 | 18.90 / 18.25 | 20.00 / 20.33 | 17.12 / 16.56 | 18.38 / 18.47 | 21.18 / 10.62 |
| 12 | 128/64 | 3x49 | 18.39 / 18.41 | 19.69 / 19.95 | 17.21 / 16.97 | 18.30 / 18.72 | 21.42 / 10.50 |
| 13 | 64/64 | 3x49 | 19.62 / 19.35 | 19.91 / 20.05 | 16.72 / 16.99 | 18.14 / 18.08 | 21.17 / 10.33 |

## ece018 / GCC

| shape | ci/co | HxW | HWIO | compact only | compact + block32 | compact + block128 | 24x4 control |
|---:|---|---|---:|---:|---:|---:|---:|
| 0 | 3/16 | 3x49 | 18.34 / 17.79 | 18.02 / 17.98 | 12.86 / 13.42 | 12.86 / 13.23 | 26.51 / 15.06 |
| 1 | 16/16 | 320x320 | 26.19 / 25.28 | 25.97 / 26.13 | 22.95 / 22.48 | 22.95 / 22.98 | 21.86 / 12.77 |
| 2 | 32/64 | 160x160 | 23.47 / 22.70 | 26.18 / 25.62 | 23.36 / 22.48 | 23.44 / 22.92 | 22.03 / 12.29 |
| 3 | 64/64 | 80x80 | 23.77 / 24.16 | 24.34 / 23.81 | 22.74 / 23.24 | 25.77 / 25.24 | 21.93 / 12.64 |
| 4 | 128/128 | 40x80 | 21.38 / 21.61 | 24.32 / 24.01 | 23.16 / 22.41 | 26.02 / 25.70 | 21.12 / 11.85 |
| 5 | 512/16 | 5x55 | 24.54 / 24.25 | 24.67 / 24.33 | 21.98 / 21.64 | 24.55 / 24.67 | 22.59 / 14.66 |
| 6 | 512/64 | 3x49 | 9.44 / 9.19 | 23.08 / 22.36 | 20.99 / 20.00 | 23.13 / 23.02 | 24.29 / 15.45 |
| 8 | 512/16 | 3x49 | 24.56 / 24.22 | 24.37 / 23.88 | 22.56 / 21.88 | 25.91 / 24.76 | 24.67 / 15.86 |
| 9 | 512/32 | 3x49 | 24.44 / 23.03 | 24.52 / 23.66 | 21.46 / 21.37 | 25.08 / 24.77 | 24.66 / 15.75 |
| 10 | 512/128 | 3x49 | 9.92 / 9.94 | 22.16 / 22.16 | 20.97 / 20.63 | 22.55 / 22.29 | 24.59 / 15.68 |
| 11 | 256/64 | 3x49 | 23.01 / 23.19 | 24.46 / 24.14 | 23.05 / 21.94 | 25.23 / 25.10 | 23.99 / 15.83 |
| 12 | 128/64 | 3x49 | 23.92 / 23.40 | 18.86 / 23.65 | 23.24 / 23.24 | 25.94 / 25.95 | 24.57 / 15.64 |
| 13 | 64/64 | 3x49 | 24.33 / 23.52 | 24.48 / 23.15 | 23.04 / 23.29 | 25.79 / 25.62 | 24.91 / 15.79 |

## ece018 / Clang

| shape | ci/co | HxW | HWIO | compact only | compact + block32 | compact + block128 | 24x4 control |
|---:|---|---|---:|---:|---:|---:|---:|
| 0 | 3/16 | 3x49 | 17.26 / 18.10 | 17.61 / 19.51 | 11.80 / 12.71 | 11.58 / 12.32 | 22.87 / 10.37 |
| 1 | 16/16 | 320x320 | 23.24 / 23.36 | 22.10 / 24.28 | 19.21 / 18.85 | 19.29 / 19.10 | 22.05 / 9.77 |
| 2 | 32/64 | 160x160 | 18.08 / 19.47 | 21.37 / 20.33 | 17.70 / 17.86 | 19.04 / 18.89 | 21.67 / 9.27 |
| 3 | 64/64 | 80x80 | 21.96 / 19.20 | 20.35 / 19.97 | 17.55 / 16.21 | 19.75 / 20.12 | 15.74 / 8.68 |
| 4 | 128/128 | 40x80 | 20.90 / 21.12 | 19.18 / 19.11 | 15.85 / 16.38 | 16.50 / 17.93 | 19.49 / 8.49 |
| 5 | 512/16 | 5x55 | 19.94 / 19.38 | 19.80 / 20.11 | 16.82 / 16.55 | 17.85 / 18.59 | 19.30 / 9.33 |
| 6 | 512/64 | 3x49 | 8.88 / 8.46 | 18.22 / 18.18 | 15.29 / 15.24 | 17.07 / 17.22 | 20.79 / 9.05 |
| 8 | 512/16 | 3x49 | 17.76 / 18.75 | 19.67 / 19.59 | 15.52 / 15.71 | 16.63 / 17.59 | 19.12 / 8.93 |
| 9 | 512/32 | 3x49 | 19.11 / 17.19 | 20.24 / 21.79 | 16.71 / 17.49 | 17.76 / 18.17 | 21.52 / 9.51 |
| 10 | 512/128 | 3x49 | 8.99 / 8.97 | 18.37 / 18.07 | 16.02 / 14.95 | 17.32 / 17.09 | 21.18 / 9.41 |
| 11 | 256/64 | 3x49 | 19.49 / 20.43 | 20.97 / 22.54 | 18.04 / 16.57 | 20.06 / 18.30 | 23.92 / 9.90 |
| 12 | 128/64 | 3x49 | 20.37 / 21.71 | 22.21 / 21.73 | 19.37 / 18.31 | 20.71 / 20.79 | 23.23 / 10.19 |
| 13 | 64/64 | 3x49 | 21.81 / 21.32 | 21.70 / 22.12 | 18.29 / 18.32 | 20.38 / 19.77 | 23.76 / 10.04 |

## Weight packing cost (ece023 / GCC)

HWIO to compact panels, warm buffers, SIMD loads/stores, allocation excluded. The full layer weight tensor is packed once per sample. Break-even is packing time divided by the saved time per 24-position panel, rounded up; each stride is compared separately. It is an amortization estimate, not a measured full-layer latency. For co=16 the layouts are identical and this copy can be skipped.

| shape | weight KiB | packing us | scaled cycles | read+write GB/s | compact-only break-even panels s1 / s2 |
|---:|---:|---:|---:|---:|---:|
| 0 | 1.7 | 0.025 | 78.4 | 140.74 | skip copy / skip copy |
| 1 | 9.0 | 0.107 | 341.0 | 172.57 | skip copy / skip copy |
| 2 | 72.0 | 2.052 | 6551.1 | 71.85 | 9 / 2 |
| 3 | 144.0 | 3.976 | 12691.1 | 74.18 | 67 / no gain |
| 4 | 576.0 | 33.464 | 106822.2 | 35.25 | 3 / 3 |
| 5 | 288.0 | 8.948 | 28564.8 | 65.91 | skip copy / skip copy |
| 6 | 1152.0 | 110.742 | 353507.9 | 21.30 | 1 / 1 |
| 8 | 288.0 | 7.984 | 25484.5 | 73.88 | skip copy / skip copy |
| 9 | 576.0 | 37.666 | 120234.5 | 31.32 | 8 / no gain |
| 10 | 2304.0 | 221.967 | 708557.6 | 21.26 | 1 / 1 |
| 11 | 576.0 | 36.364 | 116080.7 | 32.44 | 171 / 2 |
| 12 | 288.0 | 7.856 | 25076.5 | 75.08 | 4 / 40 |
| 13 | 144.0 | 4.007 | 12790.5 | 73.60 | 4 / no gain |

## Validation and interpretation limits

- GCC, Clang, and ASan/UBSan passed 140 scalar-reference/unaligned/output-sentinel cases each. Includes ci=17 to cover reduction-block tails.
- GCC disassembly has no vector stack references in any of the eight 6x16 variants. Thus a change in accumulator spilling is not the explanation for the GCC packed/unpacked difference.
- Compact-only changes weight addressing while retaining the same loop nesting and arithmetic order. Blocking additionally changes when partial outputs are loaded/stored; these operations are timed.
- co=16 already has compact HWIO weights: differences there cannot demonstrate a packing-layout benefit and may reflect generated addressing instructions, cache placement, or measurement variation.
- Shared-host timing and the requested fixed TSC scaling do not isolate actual core frequency. Use within-run comparisons; these are warm interior panels, not a full-network benchmark.
- Packing costs assume HWIO source weights, not OIHW source weights; an OIHW-to-panel packer may have a different cost. Fixed inference weights can be prepared once and reused.
- Raw sample CSVs, machine metadata, GCC assembly, generated kernels, and medians are preserved in this directory. Earlier layout_compare results and production conv.c were not modified.
