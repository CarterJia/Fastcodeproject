# SiLU: degree-five exponential approximation + vector division

The implementation is in `../../kernels/silu.c`, using the existing
`silu_f32(input, output, count)` interface. Buffers are contiguous FP32,
nonoverlapping, may be unaligned, and need no padding. No allocation occurs
inside the kernel. `count == 0` allows null pointers.

- `silu_f32_scalar`: stable scalar baseline using `expf` and division.
- `silu_f32_vector8`: original AVX2/FMA eight-output loop, scalar otherwise.
- `silu_f32_staged40`: previous stage-by-stage intrinsics implementation.
- `silu_f32`: five-vector (40-output) interleaved microkernel, followed by
  vector8 and scalar tails. Uses fixed-register GCC/Clang extended assembly
  on AVX2/FMA targets; scalar fallback on other hosts.
  No version uses reciprocal approximation.

For finite values with `|x| <= 80`, set `z=-x`, compute
`n=round(z*log2(e))`, and use two explicit FMAs with split ln(2) to obtain
`r=z-n*ln(2)`. Approximate `exp(r)` with the degree-five Taylor polynomial
(coefficients `1/k!`, rounded to FP32), evaluated with five Horner FMAs.
Construct the normal FP32 value `2^n` with integer exponent bits, calculate
`d=FMA(2^n,P5(r),1)`, and finish with `_mm256_div_ps(x,d)`.
The real-arithmetic reduced interval is approximately `[-ln(2)/2,ln(2)/2]`.

Each incoming vector is range-checked before reduction. No output is stored
until all five checks pass. A block with an exceptional value falls back to vector8,
which uses the stable scalar path only for vectors containing NaN, infinity,
or any `|x| > 80`, before exponent-bit construction. This avoids overflow or invalid
integer conversions. The negative-infinity limit is signed negative zero;
positive infinity and NaN are preserved. This is a numerical approximation,
not a bitwise replacement for the baseline. Default round-to-nearest with
gradual underflow is assumed; floating-point exception flags are not an API
contract. Do not compile with `-ffast-math`.

## Validation

On the Broadwell target:

```sh
make -C csrc/tests/silu check
make -C csrc/tests/silu sanitize CC=clang
make -C csrc/tests/silu asm
```

On an ARM development host:

```sh
make -C csrc/tests/silu scalar-check CC=clang
make -C csrc/tests/silu portable-check CC=clang
```

The portable target runs the actual vector algorithm with a test-only scalar
intrinsic shim and ASan/UBSan. It checks algorithm and indexing, **not x86
hardware behavior or performance**. Tests compare against an independent
stable double-precision reference using `atol=2e-6`, `rtol=5e-6`, with a
dense sweep over `[-80,80]`, random FP32 bit patterns, exceptional values,
signed zeros, unaligned buffers, guard pages, and all vector remainders.
These tolerances are provisional kernel criteria, not measured whole-model
accuracy guarantees. Real AVX2 validation and target benchmarking are still
required; this directory currently reports no performance measurements.

Inspect generated assembly when documenting the instruction table. The
compiler may absorb negation into constants/FMA forms and reorder the integer
shift/add sequence. `VDIVPS` must remain present and `VRCPPS` absent.


## Five-vector schedule

The production 40-output path is defined directly in `../../kernels/silu.c`.
That file contains the constants, `SILU40_SCHEDULE`, the PREPARE/HORNER/FINISH
assembly macros, `silu_block40`, and the outer `silu_f32` loop. Native assembly
and the test-only portable intrinsics reference share the same schedule.
C macros organize code; extended assembly fixes the instruction order and
register assignment. A C macro alone does not constrain compiler scheduling.
No runtime fences are inserted; the processor can still execute out of order.

Each vector owns three YMM registers: input becomes remainder, exponent
becomes integer exponent bits and scale, and polynomial state becomes
denominator and output. `ymm0..4`, `ymm5..9`, and `ymm10..14` hold these
three roles, respectively; `ymm15` holds the sign mask during incoming
range checks and negation. Coefficients and other constants use read-only
replicated memory operands, avoiding long-lived constant registers.

A new vector immediately performs its first Horner update; older vectors
advance between incoming range reductions. Each polynomial completes its
own scale construction/division/store promptly, while remaining chains
continue. The original input is reloaded once for division. This differs
from preparing every vector before polynomial evaluation. The former
staged version remains unchanged except for out-of-line vector8 fallback
and is separately benchmarked. Do not infer a speedup from register fit.

The native assembly has no vector stack accesses. It builds with both
AT&T (normal compilation) and Intel (`make asm`) dialects. ARM portable
checks validate the shared arithmetic/schedule, not machine execution.
Guard-page tests check buffer ends because ASan does not instrument inline
assembly; run the native test on ece006 before trusting performance results.

## YOLOv8n main evaluation

Run from the repository root on ece006:

```sh
python3 csrc/tests/silu/run_yolo.py --cpu 2
```

This rebuilds the target binaries, runs correctness checks, generates GCC
assembly, measures all four modes, and prints the summary. Results are saved
under a timestamped `artifacts/silu-yolo/` directory:

- `raw.csv`: all measured batches, with actual perf core cycles.
- `summary.md`: per-size throughput and speedups, plus call-weighted times.
- `shapes.csv`: 13 distinct NCHW shapes and their SiLU site names/frequencies.
- `cases.json` and `counts.txt`: ten deduplicated element counts and mapping.
- `metadata.json`, `build.log`, `benchmark.log`, `silu.s`: provenance and logs.

The source is `computation reference/YOLOv8n-CONV-WORKLOADS.csv`, for the
project's batch-one, 640x640 YOLOv8n workload. Only epilogues containing an
explicit `SiLU` token are selected, including convolutions followed by
residual addition. Final prediction convolutions with bias only are excluded.
There are 57 SiLU sites, 13 unique shapes, and ten unique contiguous lengths:
25,600; 32,000; 51,200; 102,400; 128,000; 204,800; 409,600; 512,000;
819,200; 1,638,400. Equal element counts are measured once because the kernel
uses only flat contiguous arrays. All these counts are divisible by 40.

The generator preserves every shape and call frequency. The optional
call-weighted summary is the sum of isolated per-size median times weighted
by occurrence, not a measured model execution time or end-to-end speedup.
Inputs remain deterministic synthetic FP32 values in [-10,10], shared across
modes; these are model-derived sizes, not captured model activations.

To inspect/generate cases on any host without timing:

```sh
python3 csrc/tests/silu/run_yolo.py --prepare-only --output artifacts/silu-yolo-cases
python3 csrc/tests/silu/test_yolo.py
```

For manual target execution after preparing cases:

```sh
make -C csrc/tests/silu all check CC=gcc
./build/silu/bench 2 7 30 artifacts/silu-yolo-cases/counts.txt > artifacts/silu-yolo-raw.csv
python3 csrc/tests/silu/summarize.py artifacts/silu-yolo-raw.csv artifacts/silu-yolo-cases/cases.json
```

## Supplementary element-count sweep


From the repository root:

```sh
make -C csrc/tests/silu all check CC=gcc
mkdir -p artifacts
./build/silu/bench 2 7 30 > artifacts/silu-interleaved-benchmark.csv
python3 csrc/tests/silu/summarize.py artifacts/silu-interleaved-benchmark.csv > artifacts/silu-interleaved-summary.md
cat artifacts/silu-interleaved-summary.md
make -C csrc/tests/silu asm CC=gcc
```

The benchmark takes `CPU TRIALS MIN_MS [COUNTS.txt]`; without a count
file it runs the supplementary sweep. CPU 2 is
pinned; use `-1` to select the first allowed CPU if 2 is unavailable.
It compares scalar, vector8, the previous staged40, and the new vector40
interleaved implementation on identical deterministic
FP32 data in `[-10,10]`. Sizes range from 39 to 4,194,304 elements,
including single tiles, tails, cache-sized arrays, and larger arrays.
All four modes are validated against a double-precision reference before
measurement. `./build/silu/bench --verify-only` runs these checks without timing.

Each mode is warmed and independently calibrated to at least 30 ms per batch;
seven trials rotate mode order. Allocation and validation are excluded.
Kernel calls, range checks, reloads, initialization, stores, and tails are
included. Linux perf measures user-mode actual core cycles. RDTSCP ticks
are recorded separately and are **not** treated as core cycles. Missing
perf permissions, multiplexed counters, and CPU migration are errors.
No speedup is claimed until real target results exist.

The primary metric is elements/core-cycle. CSV also records equivalent
FLOPs/core-cycle using the common vector-algorithm count of 18 FLOPs per
element. It is not a retired-FLOP count for scalar expf or scalar tails.
The summary gives median wall-time speedups against scalar, vector8, and staged40,
and throughput relative to the 14.4 FLOPs/core-cycle division bound.
Do not interpret that bound as a guaranteed target throughput.

Build in a fresh directory after changing compiler/flags, e.g.
`make -C csrc/tests/silu all check CC=clang BUILD=../../../build/silu-clang`.


Use a new results filename as above: previously reported vector40 results
belong to the staged implementation. They must not be presented as measured
performance of this interleaved assembly version. The summary script also
accepts older three-mode CSV files for historical comparisons.

## Register-cached constant experiment (six-mode benchmark)

The default `silu_f32` / `vector40` is unchanged. Two experimental entry
points compare parallel computation streams with cached constants:

| Mode / entry point | Vectors / outputs | State registers | Cached constant registers | Sign |
|---|---:|---|---|---|
| `vector40` / `silu_f32` | 5 / 40 | 15 | 0 (memory coefficients) | ymm15 |
| `vector32c3` / `silu_f32_vector32c3` | 4 / 32 | ymm0..11 | ymm12=1/6, ymm13=1/2, ymm14=1 | ymm15 |
| `vector24c6` / `silu_f32_vector24c6` | 3 / 24 | ymm0..8 | ymm9=log2(e), ymm10=1/120, ymm11=1/24, ymm12=1/6, ymm13=1/2, ymm14=1 | ymm15 |

For k streams, state registers are remainder ymm0..k-1, exponent/scale
ymmk..2k-1, and polynomial/denominator/output ymm2k..3k-1. All selected
constants and the sign mask load once **per microkernel block**, not once
per full activation tensor. Repeated coefficient uses then read registers.
Both candidates keep out-of-line block calls, exact vector division,
input reloads, polynomial coefficients, reduction and numerical tolerance.
All block range checks precede output stores; exceptional blocks and tails
use vector8. There is no change to the production entry point.

The experiment measures the combined tradeoff of block width, available
independent streams, constant loads and the width-dependent interleaved
schedule. Smaller blocks also make more block calls per element. It does
not isolate constant caching alone. No target performance improvement is
claimed before measurement.

On ece006, from the repository root:

```sh
git pull --ff-only
python3 csrc/tests/silu/run_yolo.py --cpu 2
```

This now measures scalar, vector8, staged40, vector40, vector32c3 and
vector24c6 on identical inputs with seven warmed batches by default. The
summary prints each mode's median ns, equivalent FLOPs/core-cycle and
speedup over vector40; a value above 1 means faster than vector40. The
call-weighted table compares the total isolated-call estimates. Historical
three/four-mode CSV files remain accepted.

Optional native memory checks and generic boundary-size measurements:

```sh
make -C csrc/tests/silu sanitize CC=clang
make -C csrc/tests/silu all asm
./build/silu/bench 2 7 30
```

Experimental code is in `../../kernels/silu_cached.h`. Native assembly and
portable tests expand the same generated operation schedules. Regenerate
with `python3 csrc/tests/silu/generate_cached_schedule.py` after editing the
generator; commit both generator and generated header. Test cases cover
24/32/40 boundaries, guard pages, unaligned inputs, all exceptional lanes,
dense finite inputs, random FP32 patterns and all tails.

Local ARM verification: the six-mode portable ASan/UBSan and scalar checks,
Python workload/summary tests, and x86-64 Clang assembly in both AT&T and
Intel dialects passed. This does not execute real AVX2 instructions or
establish Broadwell performance. The top-level `make test` cannot build on
this ARM host because the existing convolution code includes x86 intrinsics;
SiLU-specific portable validation is available as described above.

## Where the five-vector implementation and tests connect

Read `../../kernels/silu.c` in this order:

1. `silu40_c`: replicated FP32 constants.
2. `SILU40_SCHEDULE`: explicit five-stream interleaving.
3. Native `SILU40_PREPARE`, `SILU40_HORNER`, `SILU40_FINISH` macros and
   `silu_block40`: the AVX2/FMA implementation (`#else` of SILU_PORTABLE_TEST).
4. `silu_f32`: the complete-array loop and tail handling.

The standalone `silu40_avx2.h` and `silu40_schedule.h` were removed; the
five-vector implementation is now visible in this C translation unit.
The Makefile's `SOURCE := ../../kernels/silu.c` compiles that exact source
with `test.c` for correctness and with `bench.c` for performance. The
benchmark mode `vector40` calls `silu_f32`, which calls `silu_block40`.
Changing `silu.c` rebuilds both executables. The YOLO runner forces a rebuild
and runs correctness checks before timing. On ARM, `portable-check` uses
the semantic backend in the same C file, not native assembly performance.

## Five-vector mask and scheduling experiment (eight modes)

Both new implementations are in `../../kernels/silu.c`. The production
`silu_f32` / `vector40` remains the original baseline.

| Benchmark mode | Entry point | Change |
|---|---|---|
| `vector40` | `silu_f32` | Original schedule; sign mask loaded five times per block |
| `vector40_mask` | `silu_f32_mask40` | A: load sign mask once per block; original schedule |
| `vector40_sched` | `silu_f32_sched40` | A+B: one mask load plus earlier advancement of vector 4 |

`SILU40_STARTUP` holds the common startup. `SILU40_SCHEDULE` holds the original
continuation, while `SILU40_RESCHEDULED` holds the approved alternative.
PREPARE, HORNER and FINISH instruction bodies are shared. A block-definition
macro emits the baseline with per-vector mask loads and both experimental
blocks with one initial mask load. Both native assembly and the portable
semantic backend expand the same schedules.

The alternative advances vector 4's H2/H3/H4 earlier, placing H4 before
FINISH(2) and H5 after FINISH(3). Per-vector arithmetic and coefficients,
all sixteen register roles, division, exceptional fallback, input reloads,
block calls and tail handling are unchanged. This is a scheduling hypothesis,
not a guaranteed reduction in hardware stall cycles. No cross-block pipeline
or removal of call/ret/vzeroupper is included in this experiment.

Run on ece006 from the repository root:

```sh
git pull --ff-only origin updates_works
python3 csrc/tests/silu/run_yolo.py --cpu 2
```

The runner now validates and measures eight implementations. Compare
`vector40_mask` with `vector40` for A, then `vector40_sched` with
`vector40_mask` for the additional scheduling change. Focus on equivalent
FLOPs/core-cycle and its seven-batch range. Old three/four/six-mode CSVs
remain accepted by the summarizer. Each new pair must be complete if present.
This continues to measure full activation-array calls, not a separate
fixed-block L1 benchmark.

Correctness tests additionally require each non-NaN output from A and A+B
to match the original vector40 output bitwise across finite sweeps, random
FP32 inputs, exceptional values, signed zeros and tails. Existing double
reference and guard-page tests cover both new implementations as well.
ARM ASan/UBSan semantics and scalar checks passed locally. x86-64 Clang
compiled both assembly dialects; inspection confirmed 5/1/1 sign loads,
unchanged baseline vector instructions, identical A versus A+B vector
instruction multisets, 5 divisions per block and no YMM spills. Native GCC
execution and Broadwell performance still require the target run.

To inspect the target assembly after that run:

```sh
sed -n '/^silu_block40_mask:/,/^[[:space:]]*\.size[[:space:]]*silu_block40_mask/p' build/silu/silu.s
sed -n '/^silu_block40_sched:/,/^[[:space:]]*\.size[[:space:]]*silu_block40_sched/p' build/silu/silu.s
```
