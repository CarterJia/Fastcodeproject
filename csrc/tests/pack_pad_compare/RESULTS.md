# Results on ece018

> Current project machine: **ECE006** (`ece006.ece.local.cmu.edu`), Xeon E5-2640 v4 (Broadwell, AVX2/FMA; no AVX-512). Use ECE006 for new runs. ECE018 measurements, assembly audits, and artifact names below are historical and do not describe ECE006.

Median of seven warmed rounds; AVX2, GCC -O3, CPU 2. Times include all work per call but exclude allocations. Scaled cycles = serialized RDTSC ticks * 3.2/2.1. Production conv.c unchanged.

| ci x h x w | Fused us | Separate total us | Pad only us | Pack only us | Separate / fused | Fused scaled cycles | Separate scaled cycles |
|---|---:|---:|---:|---:|---:|---:|---:|
| 3 x 640 x 640 | 2196.47 | 2961.24 | 502.30 | 2186.18 | 1.348 | 7011538 | 9452771 |
| 16 x 320 x 320 | 3430.33 | 4188.67 | 864.95 | 3012.83 | 1.221 | 10950143 | 13370608 |
| 32 x 160 x 160 | 1415.58 | 1958.31 | 361.82 | 1425.04 | 1.383 | 4518802 | 6251299 |
| 64 x 80 x 80 | 561.29 | 824.48 | 201.31 | 551.38 | 1.469 | 1791729 | 2631889 |
| 128 x 40 x 40 | 256.38 | 374.23 | 122.68 | 257.25 | 1.460 | 818416 | 1194629 |
| 256 x 20 x 20 | 124.91 | 213.97 | 88.76 | 132.73 | 1.713 | 398752 | 683049 |
| 512 x 20 x 20 | 271.56 | 444.48 | 179.12 | 267.08 | 1.637 | 866862 | 1418865 |

Both implementations passed 380 scalar-reference cases with GCC and Clang ASan/UBSan. All seven timed shapes were also checked against the reference. Separately timed stages have different cache conditions and need not sum to the combined timing. These results apply to these implementations and stride-1 packing; they do not establish that every possible separate implementation is slower.
