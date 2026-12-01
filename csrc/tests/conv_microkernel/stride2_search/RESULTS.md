# Direct-NCHW stride-2 results, 2026-10-26

91 candidate/control configurations were explored. The final shortlist was tested on all eight Xeon Silver 4208 hosts ece017--024, with GCC and Clang. No input packing, row-layout conversion, or input copies are performed. See README.md for full methodology.

Best survey median: 25.75266 FLOPs/scaled cycle (82.20752 GFLOP/s), ece023/GCC, ci=32, co=64, input 80x80, 24 output positions, asm_all_swizzle_mask_imm_o8_v3_b16. Independent longer recheck: 25.56903 (81.62162 GFLOP/s). Same recheck stride-1 block16 control: 28.643, so stride 2 retains 89.3% of its throughput (12.0% more time).

Recommended intrinsic implementation: direct_stride2.c, stride2_direct_block16, plus stride2_direct for no reduction blocking. The latter can be preferable on some shapes. Core tile: 24 spatial positions x 8 output channels, 24 YMM accumulators. AVX-512VL provides access to 32 YMM registers and masked scalar broadcasts; arithmetic remains 256-bit. Cheap AVX shuffles produce even/odd sequences, accumulation keeps that lane order, and final stores restore ordinary order. No specialized input layout is assumed.

The fixed-register assembly variant in fixed.S wins the ci=512,co=64,hi=3,wi=49 recheck. It uses the same 24x8 tile and has no vector stack spills. Its matched stride-1 assembly control is also available.

## Longer independent recheck on ece023 (11 >=50ms rounds)

| Ci,Co,H,W | Original-style stride 1 | Best rechecked stride 1 | Best rechecked stride 2 | S2 / best S1 throughput | S2 variant |
|---|---:|---:|---:|---:|---|
| 32,64,80,80 | 25.896 | 28.643 | 25.569 | 89.3% | asm_all_swizzle_mask_imm_o8_v3_b16 |
| 512,64,3,49 | 24.224 | 26.730 | 25.121 | 94.0% | fixed_s2 |
| 64,64,80,80 | 24.786 | 28.391 | 25.392 | 89.4% | asm_all_swizzle_mask_imm_o8_v3_b16 |

All table throughputs are FLOPs per scaled RDTSC cycle: ticks * 3.2/2.1, NOT hardware core cycles. Same-host/build baselines are used. The original-style control uses 24x4 accumulators; the optimized controls can use 24x8 and reduction blocking. The best direct stride-2 version approaches or beats the original-style stride-1 control for these cases, but does NOT eliminate the gap versus similarly optimized stride-1 code.

## Best stride-2 median per host from the survey

| Host | Compiler | Shape index | Variant | FPC | GFLOP/s |
|---|---|---:|---|---:|---:|
| ece017 | gcc | 4 | asm_all_swizzle_mask_o8_v3 | 19.178 | 61.219 |
| ece018 | clang | 4 | asm_swizzle_o8_v3 | 23.181 | 74.000 |
| ece019 | gcc | 1 | asm_all_swizzle_mask_imm_o8_v3_b16 | 17.191 | 54.877 |
| ece020 | gcc | 2 | asm_all_swizzle_mask_imm_o8_v3_b16 | 20.911 | 66.750 |
| ece021 | gcc | 1 | asm_all_swizzle_mask_imm_o8_v3_b16 | 25.629 | 81.814 |
| ece022 | gcc | 6 | asm_all_swizzle_mask_imm_o8_v3_b16 | 20.511 | 65.476 |
| ece023 | gcc | 1 | asm_all_swizzle_mask_imm_o8_v3_b16 | 25.753 | 82.208 |
| ece024 | gcc | 1 | asm_all_swizzle_mask_imm_o8_v3_b16 | 24.186 | 77.206 |

Shared-host performance varied considerably. In particular ece021 slowed during the final recheck; ece023 retained approximately the same winning throughput. These are observed medians, not claims that a host is inherently faster.

## Findings

- Gathering, 512-bit loads plus splitting, and register compression did not win the initial sweeps. Their exact relative costs are in first.csv/second.csv; no claim is made that frequency alone explains the differences.
- Keeping the shuffle lane order until output stores removes repeated lane permutations from the reduction.
- Register pressure matters: some intrinsic reuse variants spilled. Explicit FMA ordering, masked broadcasts, and immediate output permutation improved allocation. The final intrinsic helper can still spill a small number of vectors; the fixed-register assembly version removes this uncertainty, but was not uniformly faster.
- Reusing even/odd data and blocking ci=16 often helps the larger-stride NCHW workloads. All partial-sum movement is included in those timings.
- Full convolutions, borders, remainders, bias/BN/SiLU, and network scheduling are outside this microtile experiment. The caller provides a valid 3x49 patch and output channels divisible by 8 for the recommended kernel.

Validation: 546 minimum-width, unaligned, scalar-reference/output-guard cases passed in GCC and Clang; ASan/UBSan passed for C/intrinsic code, with protected input guard pages also covering assembly reads. Each timed shape is reference-checked. The standalone extracted direct_stride2.c passed its additional 12 reference/guard-page cases. Production conv.c is unchanged.

Reproduce: make check; make sanitize; make standalone-check. Full raw cross-host data and independent rechecks are in survey_results/. Exploration CSV files remain alongside the source.
