# Maximum-throughput scheduling sweep on ece023

Maxima of warmed timed batches, not medians. Each row uses the sample with highest scaled RDTSC FLOPs/cycle; actual-cycle throughput and GHz come from that same sample. Scaled cycles = TSC ticks * 3.2/2.1. NHWC input/output, compact weights, packing excluded; 30 output positions per call. CPU 2. Nine rounds, each batch >=10 ms, 100 warmups. All 672 reference cases and ASan/UBSan passed.

| k | ci | co | stride | tile | variant | max scaled FLOPs/cycle | actual FLOPs/cycle | GHz |
|---|---|---|---|---|---|---|---|---|
| 3 | 16 | 16 | 1 | 5x16 | t5_k3_s1_u1 | 23.09874 | 28.24315 | 2.62987 |
| 3 | 16 | 16 | 1 | 6x16 | t6_k3_s1_u1 | 23.73413 | 28.60400 | 2.66421 |
| 3 | 16 | 16 | 2 | 5x16 | t5_k3_s2_taploop_ordered2 | 22.85276 | 26.74643 | 2.74955 |
| 3 | 16 | 16 | 2 | 6x16 | t6_k3_s2_ordered2 | 23.17224 | 27.62812 | 2.69658 |
| 3 | 64 | 64 | 1 | 5x16 | t5_k3_s1_taploop4 | 24.11568 | 28.71298 | 2.70079 |
| 3 | 64 | 64 | 1 | 6x16 | t6_k3_s1_taploop6 | 24.86990 | 29.28905 | 2.73103 |
| 3 | 64 | 64 | 2 | 5x16 | t5_k3_s2_taploop6 | 23.91969 | 28.44641 | 2.70369 |
| 3 | 64 | 64 | 2 | 6x16 | t6_k3_s2_taploop_ordered4 | 24.12408 | 28.97372 | 2.67319 |
| 3 | 512 | 64 | 1 | 5x16 | t5_k3_s1_taploop6 | 25.51486 | 27.29779 | 2.99991 |
| 3 | 512 | 64 | 1 | 6x16 | t6_k3_s1_taploop4 | 26.10789 | 28.31483 | 2.96540 |
| 3 | 512 | 64 | 2 | 5x16 | t5_k3_s2_taploop4 | 24.21312 | 25.90555 | 2.99993 |
| 3 | 512 | 64 | 2 | 6x16 | t6_k3_s2_taploop_ordered8 | 25.00844 | 26.75720 | 2.99991 |
| 1 | 128 | 16 | 1 | 5x16 | t5_k1_s1_taploop_ordered8 | 28.75943 | 30.74151 | 3.00002 |
| 1 | 128 | 16 | 1 | 6x16 | t6_k1_s1_taploop16 | 28.94716 | 30.93920 | 3.00001 |
| 1 | 128 | 16 | 2 | 5x16 | t5_k1_s2_ordered2 | 28.22665 | 30.15079 | 2.99999 |
| 1 | 128 | 16 | 2 | 6x16 | t6_k1_s2_taploop_ordered8 | 28.52940 | 30.50349 | 3.00003 |
