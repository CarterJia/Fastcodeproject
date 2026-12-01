# Direct-NCHW stride-2 SIMD search

No external packing, no even/odd input layout, no input copies. All kernels
read ordinary NCHW FP32 and OIHW weights and produce ordinary channel-major
outputs for one interior horizontal microtile, 3x3, no bias/activation.
The caller must provide the complete input patch; edge padding and spatial
output remainders are not implemented by these microkernels. Output-channel
counts must be divisible by each variant's channel tile (4,8,16).

91 candidate/control configurations were generated across successive
experiments. All final source is reproduced by generate.py. Production
conv.c and previous experiments are unchanged.

Standalone recommended intrinsic kernels are in direct_stride2.c/.h:
stride2_direct and stride2_direct_block16. These are verbatim extractions
apart from names, retaining explicit FMA ordering and AVX-512VL masked
broadcasts. `make standalone-check` validates this standalone extraction.

Approaches tested:
- Two AVX2 loads, shuffle and lane permutation for each tap.
- Keep the shuffle's lane order in accumulators; reorder only final output.
- Reuse even and odd selections across the three horizontal filter taps.
- AVX2 gather.
- AVX-512VL two-source 256-bit permutations.
- 512-bit loads with permutation or register compress, extracting 256-bit
  halves; these still use 256-bit FMAs.
- 4/8/16 output-channel tiles and 1/2/3/4/5 spatial vectors.
- Compiler-managed intrinsics and explicit FMA ordering with inline asm.
- Masked scalar broadcasts and immediate final lane permutations.
- A fixed-register .S implementation and a matched stride-1 .S control.
- Input-channel blocking (8,16,32,64,128), timing partial-sum loads/stores.

AVX-512VL variants can use all 32 YMM registers while retaining 256-bit
FMAs. They require AVX-512F/VL/DQ-capable hardware (the Silver 4208 hosts),
not an arbitrary AVX2-only CPU. The benchmark executable contains all
variants and validation invokes them, so do not run it on AVX2-only hosts.

Most shortlisted kernels compute 24 spatial positions across groups of
8 output channels: 24 YMM accumulators. The original-style stride-1 control
uses groups of 4 output channels and 12 accumulators. Wider tile variants
are skipped if their input patch does not fit the original input row.

Build/run on Linux: `make check`, `make sanitize`, `make run`.
`VARIANTS=0,12,68,80,89,90 ROUNDS=9 TARGET_SEC=.02 taskset -c 2 ./bench`
restricts the timed shortlist. `SHAPES=1,4,6` restricts shapes. All variants
are still validated before timing. Metadata is in kernels.c's variants[].

Validation: 546 minimum-width scalar-reference cases (91 variants x
ci=3/17 x three alignments), output sentinels, and protected pages directly
after the input allocation for one alignment. Guard pages check even
assembly reads, which ASan cannot instrument. ASan/UBSan additionally
check the C/intrinsic code. Every timed shape is reference-checked.

Timed shapes (ci,co,hi,wi): (3,16,3,49), (32,64,80,80),
(128,64,40,80), (512,16,5,55), (512,64,3,49),
(16,16,320,320), (64,64,80,80). These are microtile workloads with actual
NCHW strides, not full layers or an inference trace. Same input layout,
output count and FLOP accounting are used for matched stride-1/2 controls.
Stride 2 naturally touches a wider input region (49 versus 26 columns for
24 outputs). Physical pitches are never changed to favor stride 2.

Measurement: single thread pinned to CPU 2, warm reusable inputs/weights,
100 warmups per sample and adaptive repetition batches. FLOPs per call =
2*tile*co*ci*9. Scaled cycles = LFENCE/RDTSC/LFENCE ticks * 3.2/2.1,
as requested; these are not measured hardware core cycles. CLOCK_MONOTONIC
also reports ns and GFLOP/s. Nine >=20ms rounds for the eight-host shortlist,
rotating candidate order, GCC and Clang builds. Compiler order alternates
by host. Shared machines can vary during runs; use medians and comparisons
on the same host/build, not ratios of unrelated peaks.

first.csv through fifth.csv, clang.csv, fixed.csv and blocked.csv are the
successive ece018 exploration runs. Variant numbering is append-only until
the blocked variants: in fixed.csv only, ids 74/75 are fixed_s1/fixed_s2;
in final/blocked metadata these are ids 89/90. Always use the CSV name field.
survey.py stages binaries in unique remote /tmp directories on ece017--024
and stores raw CSV/logs/CPU metadata in survey_results/ locally.
The winning kernels were independently rechecked on ece021/ece023 with
11 >=50ms rounds; recheck.py and recheck_summary.json preserve those runs.
