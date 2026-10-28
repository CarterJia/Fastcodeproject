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

## Full-tile microkernel benchmark

```bash
bash csrc/tests/conv1x1_avx2/run.sh bench
# Optional CPU/trial overrides:
CPU=0 TRIALS=11 bash csrc/tests/conv1x1_avx2/run.sh bench
```

`bench` directly calls `conv1x1_tile_5x16` and `conv1x1_tile_6x16`.
Each call computes exactly one full tile: Mr=5 or 6, Nr=16, K=Cin.
Cin sweeps 32, 48, 64, 96, 128, 192, 256 and 384. Input is a compact
`[Cin][16]` array (channel stride 16 floats), weights `[Mr][Cin]`, output
`[Mr][16]`. Buffers are populated outside timing; no packing operation is timed.
This measures a compact tile, not the original full NCHW layer's channel stride.
Repeated buffers are warm, but larger Cin working sets need not fit entirely in L1.

Measured work includes accumulator initialization, input loads, memory weight
broadcasts, all Cin FMA steps, final stores and function-call/harness overhead.
It excludes Conv outer loops and scalar tails. Useful FLOPs/call are exactly
`2*Mr*16*Cin`: 160*Cin for 5x16 and 192*Cin for 6x16.
The comparison denominator is 32 FP32 FLOPs/core-cycle, the hardware FMA peak.
Loads, broadcasts and control instructions consume measured cycles, not FLOPs.

`bench` checks only the exact compact tile buffers against double accumulation,
twice with different initial output values, outside timing. The broader correctness suite remains available via `run.sh check`.
Both variants share
input/weights and repetitions for each Cin. Repetitions are calibrated to at least
10 ms or capped at 1,048,576. Seven trials alternate variant order by default,
with warmup before every sample.

Timing uses a pinned per-thread Linux CPU_CYCLES event, excluding kernel/hypervisor
execution. Samples with unavailable/multiplexed counters are rejected. No TSC or
frequency scaling is used. Allocation, reference checks, calibration and warmup
are outside timing. A little counter/timer/harness overhead remains; wall time
also includes enable/disable syscalls.

`raw.csv` and `summary.csv` explicitly label the scope `microkernel` (raw) and group
by Cin and variant. Metrics are cycles/call, ns/call, FLOPs/core-cycle and percent
of 32. Historical results labelled `full_conv` measured the full layer and must
not be interpreted as isolated microkernel throughput. The summary script rejects
that old scope. No local target compilation or execution was performed for this
benchmark correction; validate on ECE006.
