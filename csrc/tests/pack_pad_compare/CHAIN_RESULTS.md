# Inter-convolution packing overhead on ece018

> Current project machine: **ECE006** (`ece006.ece.local.cmu.edu`), Xeon E5-2640 v4 (Broadwell, AVX2/FMA; no AVX-512). Use ECE006 for new runs. ECE018 measurements, assembly audits, and artifact names below are historical and do not describe ECE006.

Two consecutive dense 3x3, stride-1, padding-1 convolutions, each C -> C, batch 1. The first input is prepacked in every mode. Current production microkernels are snapshotted in conv_snapshot.c; a test-only driver loops over the complete spatial map and uses the remainder microkernel. Production code is unchanged.

Mode 0: conv A + conv B, with B input prepacked outside timing (idealized no conversion-cost baseline). Mode 1: conv A + current fused pack_pad + conv B. Mode 2: conv A + SIMD pad + SIMD pack + conv B. Mode 3: pack_pad alone. Mode 4: conv B alone. A is deterministic; the prepacked B input in mode 0 matches its actual output.

All output writes are timed. Scratch/output buffers are allocated once, outside timing. No batch norm, SiLU, bias, stride-2 layers, parallelism, or whole-model execution is included. Padding is executed every timed invocation in modes 1/2.

Seven rounds, rotating mode order, five warmups per sample, adaptive repeats targeting >=30ms, CPU 2, GCC -O3 -mavx2 -mfma -mtune=skylake. Times below are medians. LFENCE/RDTSC/LFENCE ticks scaled by 3.2/2.1 are in the raw CSV; these are estimated cycles, not hardware core cycles.

| C,H,W | Baseline pair ms | Fused pair ms | Added ms | Pair overhead | Separate pair ms | Separate overhead | Pack alone ms | Conv alone ms | Pack/conv |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 16,320,320 | 14.7734 | 18.4765 | 3.7031 | 25.07% | 19.3732 | 31.14% | 3.5075 | 7.2240 | 48.55% |
| 32,160,160 | 13.1711 | 14.8161 | 1.6451 | 12.49% | 15.5385 | 17.97% | 1.4279 | 6.4262 | 22.22% |
| 64,80,80 | 14.8306 | 15.5374 | 0.7069 | 4.77% | 15.9444 | 7.51% | 0.5126 | 7.1166 | 7.20% |
| 128,40,40 | 14.3792 | 14.7001 | 0.3209 | 2.23% | 15.0293 | 4.52% | 0.2562 | 7.1299 | 3.59% |
| 256,20,20 | 14.7447 | 14.9163 | 0.1716 | 1.16% | 15.1517 | 2.76% | 0.1246 | 7.3775 | 1.69% |

The difference of pair medians includes cache interactions and measurement noise; it is not an isolated measurement of time inside pack_pad. Standalone packing/conv ratios use different cache conditions and are explanatory rather than exact pipeline percentages. Some rounds had timing outliers; sub-percent distinctions are not established by this run.

Validation: 32 full-map scalar convolution reference cases, including top/bottom boundaries, width 1, exact tiles, and remainders; passed ASan/UBSan. All five large shapes additionally verified that the three chain modes produce matching results. The preceding packer comparison validated 380 packing cases.

Reproduce with `make chain-check` and `make chain-run`. Raw results: chain_results.csv.
