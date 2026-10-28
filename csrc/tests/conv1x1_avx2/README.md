# Conv1x1 AVX2: explicit 5x16 and 6x16 candidates

Standalone pure FP32 Conv1x1 experiment for ECE006 (Broadwell, AVX2/FMA).
No bias, SiLU, packing, or integration into the existing Conv/C2f implementation.
`artifacts/conv1by1.md` remains a local, Git-ignored design record.

## First step: target correctness and assembly

On ECE006, from the repository root:

```bash
git fetch origin
git switch dev-from-main
git pull --ff-only
bash csrc/tests/conv1x1_avx2/run.sh check
```

Requirements: Linux x86-64, GCC with AVX2/FMA, make, Python **3.6+**, taskset,
objdump; no pip packages or model download. Default CPU is the first CPU permitted
by process affinity. Override with `CPU=0 bash .../run.sh check`. Keep its SMT
sibling idle as far as possible; affinity does not reserve a core.

The runner rebuilds on the target, extracts all 16 C2f internal Conv1x1 calls from
`computation reference/YOLOv8n-CONV-WORKLOADS.csv`, saves compiler assembly and
Intel-syntax disassembly, and checks both variants. Results live under the ignored
`build/conv1x1_avx2/results/<timestamp>-<pid>/`. It prints the directory path.

Please inspect `checks.txt`, `environment.txt`, and the two tile functions in
`kernels.s`/`kernels.disassembly.txt` before interpreting timing. Look for actual
FMA/load/broadcast instructions, register allocation, loop form and spills.
Counts from the source are a design intention, not an assertion about GCC output.
The runner does not automatically claim that the tiles are spill-free.

Default compilation explicitly targets Broadwell with `-march=broadwell
-mtune=broadwell`. It also uses `-mno-avx256-split-unaligned-load` and
`-mno-avx256-split-unaligned-store` to keep the intended 32-byte memory operations.
The initial target build without these settings split each 256-bit input into
two 128-bit loads plus `vinsertf128`, and split each output store into two pieces.
That was correct but did not match our resource model. Recheck the new assembly;
do not infer its instruction stream just from the intrinsic spelling. These flags
do not require aligned input pointers and do not change the kernel's contract.
See [GCC x86 options](https://gcc.gnu.org/onlinedocs/gcc-7.3.0/gcc/x86-Options.html).

### Correctness coverage

- Independent scalar mathematical reference, using double accumulation and
  FP32 input/weights. Every output must be finite and satisfy
  `abs(got-ref) <= 1e-4 + 1e-4*abs(ref)`; bitwise identity is not required.
- 99 combinations of channel boundaries 1/4/5/6/7/10/11/12/13/15/18 and spatial
  boundaries 1/7/8/15/16/17/31/32/33, with varied Cin and batch 1/2.
- Additional rectangular, zero-input and known all-ones cases, plus the actual
  16 layer calls (12 distinct shapes) when invoked through the runner.
- Both aligned and deliberately 4-byte-offset buffers; sentinel prefix/suffix
  guards; input/weight immutability checks; two calls with different prior output
  contents. Null/nonpositive/overflowing dimensions must be rejected before writing.
- Small guards detect writes, not every out-of-bounds read. An optional sanitizer
  run is available on the target:

```bash
make -C csrc/tests/conv1x1_avx2 sanitize
```

`make ... check` alone runs the synthetic boundary cases without the workload TSV.
No correctness or performance test is claimed to have run on ECE006 until you run it.

## Implementation and API

`kernels.c` contains two visible, `noinline` tile functions, using explicit named
accumulators. Each takes pointers to spatial position p of the first input/output
channel, weight filter oc, Cin and the channel stride S=H*W. Full-tile preconditions
are documented in `kernels.h`. Each tile reduces all Cin before storing:

| Tile | Output accumulators | Current input vectors | Reused weight vector | Outputs |
|---|---|---|---|---|
| 5x16 | 10 YMM | 2 YMM | 1 YMM | 80 FP32 |
| 6x16 | 12 YMM | 2 YMM | 1 YMM | 96 FP32 |

Only these intrinsics are needed:

- `_mm256_setzero_ps()`
- `_mm256_loadu_ps()`
- `_mm256_broadcast_ss()`
- `_mm256_fmadd_ps()`
- `_mm256_storeu_ps()`

There are no compute macros or inline assembly in the kernels. The source reuses
one weight variable, but compiler scheduling/register allocation may change its
actual live range. The `noinline` choice keeps both tile bodies inspectable and
makes tile-call costs part of full-layer timing. The common outer driver may be
specialized by GCC; inspect it as well if comparing the resource model.

Public functions `conv1x1_5x16` and `conv1x1_6x16` take
`(input, weights, output, batch, Cin, Cout, H, W)` and return 0 on success, 1 for
invalid pointers/dimensions or overflowing float-buffer sizes. Caller must provide
valid, sufficiently sized, nonoverlapping buffers with finite, normal-scale data.
No allocation occurs in these functions. Input/output layout is contiguous NCHW;
weights are contiguous `[Cout,Cin,1,1]`. Every output is overwritten.

Each complete output-channel group processes spatial blocks of 16. Its final
spatial remainder uses a scalar `fmaf` reduction. Remaining output channels use
the same scalar path over all positions. The default flags disable automatic
vectorization (explicit intrinsics still operate on vectors) and implicit FP
contraction; explicit vector FMA and scalar `fmaf` remain enabled. This makes the
initial tail policy easier to identify, but tail optimization is not yet selected.

## Later step: full-layer performance

After correctness and assembly review, run:

```bash
bash csrc/tests/conv1x1_avx2/run.sh bench
# Optional CPU/trial overrides:
CPU=0 TRIALS=11 bash csrc/tests/conv1x1_avx2/run.sh bench
```

This repeats target correctness before timing. It reports the actual 16 layer
identities (even where dimensions repeat), with synthetic values. Both variants
use the same input/weights and repetitions per shape. Repetitions are calibrated
by wall time to at least 10 ms or capped at 4096; raw repetitions are retained.
Trials alternate variant order, with warmup before every sample.

Timing uses a pinned per-thread Linux CPU_CYCLES event, excluding kernel/hypervisor
execution. Samples with unavailable/multiplexed counters are rejected. No TSC,
maximum-turbo assumption or MAX_FREQ/BASE_FREQ scaling is used. If perf access is
denied, stop and inspect the error; do not invent a cycles conversion.

Per-call cost includes accumulator initialization, all Cin reductions, final
stores, scalar tails, outer loops, validation and calls. Batch allocation, random
input generation, correctness checks, calibration and warmup are outside the
measured samples. A little counter/timer/harness overhead remains; monotonic wall
time also includes the enable/disable syscalls. Repeated calls are a warm-workload
experiment, not a guarantee that the entire layer fits in L1.

`raw.csv` preserves every sample and `summary.csv` provides medians per layer and
variant. Primary metrics are core cycles/call, ns/call, useful FLOPs/core-cycle,
and percentage of 32 FP32 FLOPs/core-cycle. Numerator is exactly
`2*batch*Cout*Cin*H*W`; load/control work is paid in elapsed cycles, not added FLOPs.
`scalar_output_fraction` identifies the fraction of outputs handled by tails.
Full-layer performance cannot be equated to a steady-state full-tile prediction.
This first experiment does not report isolated tile throughput or end-to-end C2f.
