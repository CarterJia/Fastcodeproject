# Conv1x1 AVX2: explicit 5x16 and 6x16 candidates

Standalone pure FP32 Conv1x1 experiment for ECE006 (Broadwell, AVX2/FMA).
No bias, SiLU, or integration into the existing Conv/C2f implementation.
Includes a tile-local weight packing comparison; the original Conv API stays unpacked.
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

Each call computes one complete tile: Mr=5 or 6, Nr=16, K=Cin.
Cin sweeps 32, 48, 64, 96, 128, 192, 256 and 384. Input is a compact
`[Cin][16]` array (channel stride 16 floats), original weights `[Mr][Cin]`, output
`[Mr][16]`. Input/output layout and FMA order are identical between methods.
This is a compact tile experiment, not a full NCHW layer's channel stride.

Four cases are reported: 5x16/6x16, each with `baseline` and `pack_each_call`:

| Method | Timed operation on EVERY repetition | Raw scope |
|---|---|---|
| baseline | Original-weight tile | microkernel |
| pack_each_call | Repack original weights into scratch, then packed-weight tile | packing_plus_microkernel |

The complete weight packing operation is **inside** timing on every packed
repetition. Scratch is allocated once outside timing; prepacked values are never
reused in place of packing. Each packed panel serves exactly one tile invocation.
The test intentionally does not assume reuse over multiple spatial tiles.

The layout transformation is `packed[ic*Mr+oc] = weights[oc*Cin+ic]`. Two visible
`noinline` helpers (`conv1x1_pack_weights_5/6`) perform scalar copies under the
existing no-auto-vectorization flags. Two new tile helpers
(`conv1x1_tile_5x16_packed/6x16_packed`) broadcast weights at fixed offsets from
one pointer, then advance it by Mr floats. They keep the same accumulators,
input loads, FMA order and final stores as the baseline. No input packing, K
unrolling, permutes, SIMD packing optimization or packed-weight reuse is added.
External helper calls in a separate object with no LTO prevent packing from
being hoisted out of the timed repetition loop. Inspect the target disassembly.

Both cases include initialization, input loads, broadcasts, all Cin FMA steps,
final stores and call/harness overhead. The packed case also includes original
weight reads, scratch stores, and subsequent scratch reads during computation.
No Conv outer loops or scalar tails are timed. Useful FLOPs/call remain exactly
`2*Mr*16*Cin`: 160*Cin for 5x16 and 192*Cin for 6x16. Packing adds elapsed cycles,
not useful FLOPs. Compare with the hardware FMA peak of 32 FP32 FLOPs/core-cycle.

Before timing, `check --tiles` checks 144 tile configurations across both Mr,
12 Cin values, strides 16/17/33, and aligned/4-byte-offset buffers. It checks
packing indices exactly, both tile outputs against a double reference, guard
regions, untouched stride gaps, and input/weight immutability. Each case changes
weights and repacks before a second call with different old output contents.
The benchmark also checks its own exact buffers and all four timed paths outside
timing. `run.sh check` still runs the broader original Conv correctness suite,
plus these new tile checks. No target pass is claimed until execution on ECE006.

All four cases share input/original weights/output/scratch allocations and a
common repetition count per Cin. Calibration runs the complete respective path,
targeting 10 ms or a cap of 1,048,576 calls. Seven trials rotate the four cases
through the measurement order, with warmup before every sample. Buffers are warm;
packing increases working-set size, so L1 residency is not guaranteed.

Timing uses a pinned per-thread Linux CPU_CYCLES event, excluding kernel/hypervisor
execution. Samples with unavailable/multiplexed counters are rejected. No TSC or
frequency scaling is used. Allocation, reference checks, calibration and warmup
are outside timing. A little counter/timer/harness overhead remains; wall time
also includes enable/disable syscalls.

`raw.csv` preserves method and scope on every row. `summary.csv` groups by Cin,
tile and method, reporting median total core cycles/call, median ns/call, useful
FLOPs/core-cycle, percent of 32, and `speedup_vs_baseline`. Speedup is the same
Mr/Cin baseline median cycles divided by this method's median total cycles:
**greater than 1 means faster; less than 1 means slower**. Compare cases from the
same run; the harness now dispatches four paths, so do not assume historical
baseline cycle counts are identical. Conclusions apply to this scalar packer,
one-use panel, and warm compact-tile setup, not every possible packing design.
Historical `full_conv` and earlier two-case CSV schemas are intentionally rejected
by the new summarizer. Kernel bodies, pack helpers and the timing harness are
saved in the result disassembly for inspection. No local compilation or execution
was performed for this change; run on ECE006.
