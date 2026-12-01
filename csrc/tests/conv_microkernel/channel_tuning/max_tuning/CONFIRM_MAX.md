# Maximum confirmation on ece023

Maxima, not medians. CPU 3 (other socket), 11 rounds of >=20 ms timed batches and 100 warmups. NHWC activations/output and compact weights; packing excluded. Scaled cycles = serialized RDTSC ticks * 3.2/2.1. Actual cycles and frequency are hardware-counter supplements from the same winning sample.

| shape | stride | kernel | max scaled FLOPs/cycle | actual FLOPs/cycle | GHz |
|---|---|---|---|---|---|
| 3x3 ci16/co16 | 1 | t6_k3_s1_u1 | 26.39700 | 28.54879 | 2.97398 |
| 3x3 ci16/co16 | 2 | t6_k3_s2_u1 | 26.37452 | 28.20355 | 3.00000 |
| 3x3 ci64/co64 | 1 | t6_k3_s1_taploop4 | 27.35778 | 29.24719 | 3.00003 |
| 3x3 ci64/co64 | 2 | t6_k3_s2_taploop6 | 27.21972 | 29.10090 | 3.00002 |
| 3x3 ci512/co64 | 1 | t6_k3_s1_taploop4 | 26.47234 | 28.32478 | 2.99988 |
| 3x3 ci512/co64 | 2 | t6_k3_s2_taploop_ordered4 | 25.59986 | 27.39208 | 2.99989 |
| 1x1 ci128/co16 | 1 | t6_k1_s1_taploop16 | 28.95183 | 30.95082 | 2.99998 |
| 1x1 ci128/co16 | 2 | t6_k1_s2_taploop_ordered8 | 28.55880 | 30.53335 | 2.99998 |

All 672 reference cases plus ASan/UBSan checks passed for the sweep. Production conv.c unchanged.

The 1x1 unroll-16 kernel reached 30.939 actual FLOPs/cycle on CPU 2 and 30.951 on CPU 3. The selected 6x16 kernels have zero vector stack references. GCC emitted 878 assembly lines for 1x1 unroll16 versus 240 for ordered2. Both 3x3 taploop4 and taploop6 have 392 lines; a different pragma is not evidence of a distinct faster instruction schedule.

At 3.0 GHz, perfect 32 actual FLOPs/cycle corresponds to 30 under the fixed 3.2 GHz RDTSC scaling. Therefore the 1x1 result is approximately 96.7% of the frequency-adjusted ceiling. The remaining gap includes loop/address work, initialization/stores, and memory access; these experiments do not uniquely attribute stall cycles. The larger 3x3 reduction still has more cache traffic.

Previous ece023_recheck reported medians. Its maximum scaled results for strides 1/2 were: ci16/co16 25.99873/25.88166; ci64/co64 26.71301/26.52076; ci512/co64 25.68624/24.89306; 1x1 ci128/co16 27.77254/27.48557.
