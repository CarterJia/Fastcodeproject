# Stride-2 results on ece018

> Current project machine: **ECE006** (`ece006.ece.local.cmu.edu`), Xeon E5-2640 v4 (Broadwell, AVX2/FMA; no AVX-512). Use ECE006 for new runs. ECE018 measurements, assembly audits, and artifact names below are historical and do not describe ECE006.

Median of seven rounds, warm inputs, CPU 2. Packing excluded. FPC means FLOPs per scaled RDTSC cycle (ticks * 3.2/2.1).

| ci | co | Stride 1 FPC | Stride 2 even/odd FPC | Stride 2 direct FPC | Even/odd GFLOP/s | Direct GFLOP/s |
|---:|---:|---:|---:|---:|---:|---:|
| 3 | 4 | 23.32 | 23.28 | 15.20 | 74.32 | 48.54 |
| 3 | 16 | 26.01 | 26.32 | 15.56 | 84.02 | 49.67 |
| 3 | 64 | 27.09 | 27.02 | 16.41 | 86.26 | 52.39 |
| 16 | 4 | 28.14 | 28.45 | 16.73 | 90.82 | 53.40 |
| 16 | 16 | 28.99 | 28.72 | 16.97 | 91.67 | 54.19 |
| 16 | 64 | 29.09 | 29.13 | 17.01 | 92.99 | 54.31 |
| 32 | 4 | 28.81 | 28.46 | 17.05 | 90.85 | 54.42 |
| 32 | 16 | 29.24 | 28.74 | 17.00 | 91.75 | 54.27 |
| 32 | 64 | 29.28 | 28.85 | 17.08 | 92.10 | 54.51 |
| 64 | 4 | 28.89 | 27.69 | 16.70 | 88.40 | 53.30 |
| 64 | 16 | 28.69 | 28.07 | 16.66 | 89.59 | 53.18 |
| 64 | 64 | 28.79 | 27.95 | 16.67 | 89.23 | 53.21 |
| 128 | 4 | 28.73 | 27.72 | 16.76 | 88.49 | 53.51 |
| 128 | 16 | 28.86 | 28.15 | 16.75 | 89.85 | 53.47 |
| 128 | 64 | 28.86 | 27.99 | 16.63 | 89.36 | 53.08 |
| 256 | 4 | 29.00 | 28.23 | 16.98 | 90.12 | 54.21 |
| 256 | 16 | 28.93 | 28.28 | 16.87 | 90.26 | 53.85 |
| 256 | 64 | 29.23 | 28.05 | 16.79 | 89.55 | 53.60 |
| 512 | 4 | 28.87 | 27.29 | 16.34 | 87.11 | 52.15 |
| 512 | 16 | 29.20 | 28.30 | 16.93 | 90.35 | 54.05 |
| 512 | 64 | 28.96 | 27.53 | 16.80 | 87.87 | 53.64 |

All 63 scalar-reference cases passed in GCC and under Clang ASan/UBSan. These compare full microtiles and exclude packing, edge handling, and whole-layer traversal. See README.md for methodology and layout details.
