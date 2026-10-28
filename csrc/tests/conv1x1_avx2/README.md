# Conv1x1 AVX2: explicit 5x16 and 6x16 candidates

Standalone pure FP32 Conv1x1 experiment for ECE006 (Broadwell, AVX2/FMA).
No bias, SiLU, or integration into the existing Conv/C2f implementation.
The benchmark compares original and prepacked weights, excluding packing time.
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

The benchmark compares four complete-tile cases, Mr=5/6 and Nr=16:

| Method | Weight layout | Timed operation |
|---|---|---|
| baseline | Original [Mr][Cin] | Original microkernel |
| prepacked | Packed [Cin][Mr] | Packed-weight microkernel |

**Packing is excluded from all reported microkernel times.** For every Cin, the
runner's benchmark allocates two separate buffers and calls
`conv1x1_pack_weights_5/6` once, before correctness checks, calibration, warmup and
measurement. All later repetitions reuse the corresponding immutable packed
buffer. The timed call path contains no pack operation and no allocation.
This follows the HW3 microkernel timing convention. It measures kernel efficiency,
not the complete Conv operation's packing-inclusive performance.

The exact transformation is `packed[ic*Mr+oc] = original[oc*Cin+ic]`.
`conv1x1_tile_5x16_packed/6x16_packed` broadcast weights from fixed offsets and
advance the packed pointer by Mr floats per Cin step. Input loads, FMA order,
accumulators and final stores match the baseline. The packers are scalar copies;
their speed does not contribute to these microkernel timing results. No K
unrolling, input packing or change to the original full-Conv API is introduced.

In `bench` mode, Cin sweeps 32, 48, 64, 96, 128, 192, 256 and 384. Input is
compact `[Cin][16]`, output `[Mr][16]`, both with channel stride 16 floats.
In `bench-real`, the channel stride is the selected model layer's actual H*W.
Both methods compute the
same outputs from identical original input/weight values. Useful FLOPs/call are
`2*Mr*16*Cin` (160*Cin or 192*Cin). Included work is initialization, input and
weight loads/broadcasts, FMA reduction, final stores and function-call/harness
overhead. Conv outer loops and tails are excluded. The reference peak remains
32 FP32 FLOPs/core-cycle. Warm repeated buffers are not an all-L1 guarantee.

Before timing, `check --tiles` exercises 144 tile configurations: Mr=5/6, twelve
Cin values, strides 16/17/33, and aligned/4-byte-offset buffers. It verifies exact
packing indices, baseline/packed outputs against double reference, guards, stride
gaps, input/weight immutability, fresh packing after changed weights, and output
overwrite. The benchmark also checks all four exact buffers before timing.
`run.sh check` runs both these tests and the original full-Conv correctness suite.
No target correctness pass is claimed until execution on ECE006.

All four cases use a common repetition count per Cin (calibrated to 10 ms or
capped at 1,048,576 calls). Seven trials rotate measurement order, with warmup
before every sample. Timing uses a pinned per-thread Linux CPU_CYCLES event,
excluding kernel/hypervisor execution. Unavailable/multiplexed samples fail. No
TSC conversion or fixed frequency scaling is used. Wall time includes timer and
enable/disable syscall overhead; small user-space harness overhead also remains.

Raw rows include layer identity, layout, H/W and model Cout, and explicitly label `scope=microkernel_packing_excluded` and method
`baseline` or `prepacked`. The summary reports median kernel cycles, ns,
FLOPs/core-cycle, percent of 32 and `speedup_vs_baseline` (baseline median cycles
/ this method's median cycles). Greater than 1 means faster. Previous CSV schemas and packing-inclusive or full-Conv scopes are rejected,
so they cannot be silently mixed with this experiment. Compare baseline/prepacked from the same run.

Results include `checks.txt`, `raw.csv`, `summary.csv`, environment/build logs,
`kernels.s`, `kernels.disassembly.txt`, and `bench.disassembly.txt`. Inspect both
tile bodies and the harness to confirm no packing in the timed loop, no unexpected
spills and the intended 256-bit memory operations. No local compilation/tests
were run for this change; validate on ECE006.

## Real YOLOv8 NCHW strides: original versus prepacked weights

```bash
bash csrc/tests/conv1x1_avx2/run.sh bench-real
```

The existing workload extractor supplies all 16 C2f cv1/cv2 identities from the
repo's YOLOv8n CSV (12 distinct shapes): actual Cin and H/W of 160x160, 80x80,
40x40 and 20x20. Values remain synthetic. Original and prepacked weight kernels
share exactly the same input values and physical NCHW layout. Only weights are
packed. There is no input packing or layout conversion in this mode.

Each measured invocation computes only the first spatial tile p=0..15 of the
first Mr output channels. `spatial=H*W` is passed to both input and output:
input buffers have Cin*H*W floats and output buffers have 6*H*W floats (enough
for either tile). Original/packed weights cover only those first 5/6 filters.
`model_cout` records the source layer, not the number of channels computed per
call. Useful FLOPs stay 2*Mr*16*Cin; multiplying by full H/W or model Cout would
miscount the measured work.

Checks compare all 96/80 computed values with a double reference and ensure
unused spatial positions between output channels retain their sentinels. These
checks and all allocations/initialization/packing remain outside timing. For each
layer all four cases use the same repetition count; variant order rotates.
The summary keeps layer identities separate even when shapes repeat.

This is a **warm repeated single-tile test with real channel spacing**. It is
not a full Conv traversal, cold-cache experiment, real-image benchmark or a sweep
of different spatial positions. It can expose the cost of real spacing while
preserving the microkernel timing scope. `run.sh bench` remains available for
the compact stride-16 control; compare original/prepacked from the same run.
