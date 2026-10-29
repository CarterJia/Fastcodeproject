# Conv1x1 AVX2: explicit 5x16 and 6x16 candidates

Standalone pure FP32 Conv1x1 experiment for ECE006 (Broadwell, AVX2/FMA).
No bias, SiLU, or integration into the existing Conv/C2f implementation.
The benchmark independently compares input and weight packing, excluding preparation time.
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

The benchmark compares eight cases: Mr=5/6, Nr=16, four memory methods each.

| Method | Input for current tile | Weights | Output |
|---|---|---|---|
| baseline | Original channel stride | Original [Mr][Cin] | Original channel stride |
| prepacked | Original channel stride | Packed [Cin][Mr] | Original channel stride |
| input_packed | Compact [Cin][16] | Original [Mr][Cin] | Original channel stride |
| both_packed | Compact [Cin][16] | Packed [Cin][Mr] | Original channel stride |

**All packing is excluded from timing.** Each input/weight panel is prepared
once before reference checks, calibration, warmup and timed loops. Panels are
reused without modification. The timed path only calls the selected tile with
its selected input/weight buffers; allocation/copies/conversion are not timed.

Input packing copies `packed_x[ic*16+p] = x[ic*source_stride+p]`, p=0..15, with
two AVX vector loads/stores per channel in `conv1x1_pack_input_16`. It gathers
a 16-position spatial tile across Cin without transposing channels into SIMD
lanes. The compact-input consumers preserve the exact original FMA order,
accumulators and output stores, changing only input channel addressing to
stride 16. Original four tile functions are preserved. `_input_packed` expects
original weights; `_both_packed` expects packed weights. In these new helpers
only, `spatial` means OUTPUT channel stride; input stride is always 16.

The weight transformation remains `packed_w[ic*Mr+oc] = original_w[oc*Cin+ic]`.
Weights have separate Mr5/Mr6 panels. No K unrolling, output packing, channel-axis
SIMD, complete Conv integration or packing-inclusive timing is added.

Use these same-weight comparisons to isolate input-layout benefits:

- `input_packed` versus `baseline`: original weights held fixed.
- `both_packed` versus `prepacked`: packed weights held fixed.

Output addresses are identical for every method, which avoids attributing output
layout changes to input packing. Results include input addressing specialization
as well as memory layout effects; they alone do not distinguish cache conflicts,
TLB costs or instruction-count effects.

`bench` keeps compact stride 16, Cin=32/48/64/96/128/192/256/384, as a control.
Here the input copy has no logical layout benefit, since source is already
compact. Use `bench-real` for the actual NCHW layout comparison below. Useful
FLOPs/call are always `2*Mr*16*Cin`; only one full tile is computed. Included work
is initialization, input/weight loads and broadcasts, FMA, stores and call/harness
overhead. Compare with 32 FP32 FLOPs/core-cycle hardware FMA peak.

Before timing, `check --tiles` runs the existing 144 weight-layout cases and 120
input-panel tile positions. The latter cover Cin=1/3/7/32/128/384, source/output
strides 16/33/400, aligned and 4-byte-offset buffers, first and last valid spatial
tile positions, repeated changed inputs/weights, exact input packing maps, both
weight layouts, double reference, guard regions, immutable inputs/panels and
untouched output gaps. `bench-real` also checks every one of its eight exact
buffer paths against the original NCHW values and verifies output gaps outside
timing. `run.sh check` adds the original full-Conv suite. Target execution is
required; no local target compilation or tests were run for this change.

All eight cases share values, output allocation and a common repetition count
per shape, calibrated to 10 ms or capped at 1,048,576 calls. Seven trials rotate
case order with warmup before each sample. The timer remains pinned per-thread
Linux CPU_CYCLES, excluding kernel/hypervisor. Unavailable/multiplexed events
fail. No TSC or fixed frequency conversion. Warm buffers are not guaranteed to
fit in L1; small timer/harness costs remain.

Raw CSV fields `input_stride` and `output_stride` explicitly distinguish the two
addressing patterns. `spatial_stride` and `layout` describe the source/output
layout (nchw or compact), not the packed input. Layer/H/W/model_cout identify the
model workload. Summary metrics include median cycles/ns, FLOPs/core-cycle,
percent of 32, overall `speedup_vs_baseline` and **`input_packing_speedup`**:
this last column is baseline/input_packed cycles for input_packed, and
prepacked/both_packed cycles for both_packed (controls report 1). Greater than 1
means faster. Old schemas lacking the separate strides are rejected.

## Real YOLOv8 NCHW strides

```bash
bash csrc/tests/conv1x1_avx2/run.sh bench-real
```

The existing extractor supplies all 16 C2f cv1/cv2 identities (12 distinct shapes)
from the YOLOv8n CSV: actual Cin and H/W 160x160, 80x80, 40x40, 20x20. Values are
synthetic. Each sample computes the first 16 spatial positions of the first Mr
output channels. The original input occupies Cin*H*W floats and the packed
input occupies Cin*16 floats. All output methods use the same 6*H*W allocation
and output channel stride H*W. `model_cout` is metadata, not the number of
channels computed per call; do not multiply FLOPs by full H/W or model Cout.

This is a warm repeated single-tile test, not full Conv traversal, a cold-cache
experiment, real-image data, or a sweep over spatial offsets. Input packing
changes memory footprint/address distribution, while SIMD lanes remain spatial
positions. This diagnoses whether compact input helps the microkernel, not
whether whole-layer input packing is profitable after conversion cost.

Results retain checks/raw/summary/environment/build logs plus kernel and harness
disassembly. Inspect input stride 16 versus original stride H*W, output stores
unchanged, and spills before interpreting performance.

## Both-packed shape suite with compact terminal output

```bash
bash csrc/tests/conv1x1_avx2/run.sh bench-both
```

This mode benchmarks ONLY the four both-packed tile functions (5x16, 6x16, 10x8 and 4x24).
It extracts all stride-1 dense Conv1x1 shapes from the workload CSV, including
C2f, SPPF and detection-head calls, then groups identical full model dimensions.
The current file has 24 call identities and 19 distinct shapes, covering the
slide's shapes, including Cin80 and Cin512. Repeated layer names are joined with
`+` in the result label. Rows are ordered by descending H/W then Cin/Cout.
No handwritten shape list or model download is used.

Packing stays before calibration/warmup/timing. Input channel stride is Nr (16/16/8/24) and
output channel stride remains real H*W. Each sample is still ONE warm complete
Nr-position microkernel tile, not the entire model layer. Model Cout is metadata;
useful FLOPs are 2*Mr*Nr*Cin (Nr=16/16/8/24). Only the selected four functions are calibrated
and timed, with equal repetitions and alternating order. Boundary checks and
exact-buffer double reference checks run before timing.

All trials are saved to `raw.csv`; terminal output shows checks and one compact
`summary.csv` row per shape, with cycles, FLOPs/core-cycle and percent32 for
all four tile sizes side by side. No baseline speedup is reported because that
baseline is not timed in this mode. Benchmark errors are printed before exit;
stderr is also saved. Existing `bench`, `bench-real` and `check` modes remain.
This addition was source-reviewed only locally; run it on ECE006.

## Vanilla tile comparison: 5x16, 6x16, 10x8 and 4x24

```bash
bash csrc/tests/conv1x1_avx2/run.sh bench-vanilla
```

This mode measures only the original-layout microkernels on the same 19 distinct
YOLOv8n shapes. No input or weight packing is performed in the benchmark path.
Input and output channel spacing remain H*W. Every call computes one full tile;
this is not full-layer or PyTorch benchmarking. Input/weights and repetition
counts are shared, and four-case order rotates between trials.

The new `conv1x1_tile_10x8` keeps ten output accumulators, loads one input YMM per
Cin, broadcasts ten original-layout weights, performs ten FMAs and stores ten
YMMs at the end. It computes ten output channels x eight spatial positions.
Compared with 5x16 it trades five additional broadcasts for one fewer vector
input load at the same 80 scalar outputs and 160*Cin FLOPs. The 6x16 has 96
outputs and 192*Cin FLOPs. Compare FLOPs/core-cycle, not raw cycles alone across
different work sizes. No packing, K unrolling, bias or activation is introduced.

`conv1x1_tile_4x24` computes four output channels x 24 consecutive spatial
positions directly from NCHW input and original `[Cout][Cin]` weights. Convolution
stride is 1; the `spatial` argument is the channel memory pitch H*W. Each Cin
iteration loads three YMM inputs, broadcasts four weights and performs twelve
vector FMAs. Twelve accumulators + three inputs + one broadcast use all sixteen
YMM registers in the intended schedule. It has the same 96 outputs and 192*Cin
FLOPs as 6x16, with fewer broadcasts and one additional input load per Cin.
No packing, K unrolling or full-layer 4x24 driver is added.

`check --tiles` adds 588 4x24 tile positions, with fourteen Cin values through
512, channel pitches 24/25/33/400, aligned and 4-byte-offset buffers, first/last
valid positions, random/zero/ones inputs, overwrite checks, independent double
reference, guards and input/weight immutability. Local Clang x86-64 cross-compilation
succeeded; its 4x24 loop has no YMM spills. Local execution skips because AVX2/FMA
is unavailable. ECE006 GCC assembly, numerical checks and timing still require
running the command above on that target.

The harness records Nr per case, checks only the computed 8, 16 or 24 positions and
verifies untouched output gaps. `check --tiles` additionally tests 252 10x8 tile
positions over fourteen Cin values through 512, strides 8/9/16/33/400, aligned and
4-byte-offset buffers, first/last valid tiles, random/zero/all-ones inputs, two
output initializations, double reference, guards and input immutability. Existing
kernel functions and other benchmark mode selections remain unchanged.

Raw samples go to the result directory; terminal summary gives each shape one
row with cycles, FLOPs/core-cycle and percent32 for all four vanilla tiles.
Inspect the new function in `kernels.disassembly.txt` for loads, broadcasts,
FMAs and spills. Target execution is still required.

## Input-only packing: three microkernels

```bash
bash csrc/tests/conv1x1_avx2/run.sh bench-input
```

Compare only `input_packed` 5x16, 6x16 and 10x8 on the 19 YOLOv8n shapes.
Weights remain original `[Mr][Cin]`; no weight packing is performed by this
benchmark mode. All three keep real NCHW output channel stride H*W. Input
preparation is once before checking/calibration/warmup/timing, excluded from the
reported times. The selected kernels alone are calibrated and timed, with
identical source values and equal repetition counts.

5x16 and 6x16 use compact `[Cin][16]` input; 10x8 uses `[Cin][8]`, prepared with
`conv1x1_pack_input_8`. The new `conv1x1_tile_10x8_input_packed` changes only the
input stride from H*W to 8, preserving original weight addressing, FMA order and
output stores. It adds no channel-axis transpose, weight packing or K unroll.
The existing 252 10x8 guarded positions now check both original and input-packed
paths, exact panel mapping and panel immutability. The real-shape harness also
checks its exact buffers against original source values before timing.

Each call still computes one full tile, not a layer. Work is 160*Cin FLOPs for
5x16/10x8 and 192*Cin for 6x16. Input strides are explicitly 16/16/8 in raw CSV,
with output H*W unchanged. Terminal output is one row per shape with cycles,
FLOPs/core-cycle and percent32 for all three; raw trials remain saved. No new
runtime result is claimed until target execution; no local compile/tests run.

### Both-packed four-tile comparison

`bench-both` now compares 5x16, 6x16, 10x8 and 4x24 on the same 19 real model
shapes. The 10x8 input panel is `[Cin][8]` and its weight panel is `[Cin][10]`,
with `packed_w[ic*10+oc] = original_w[oc*Cin+ic]`. Output stays NCHW with
channel stride H*W. All panels are prepared before checks, calibration, warmup
and timing. No packing/allocation is timed. Each call computes one tile;
compare FLOPs/cycle because 6x16/4x24 compute 96 outputs and 5x16/10x8 compute 80.
The 4x24 input panel is `[Cin][24]`; weights are `[Cin][4]` with
`packed_w[ic*4+oc] = original_w[oc*Cin+ic]`. Its twelve accumulators and FMA
order match vanilla 4x24, with compact input and weight addressing. The benchmark
repeatedly computes the tile at p=0, with input packing and weight packing both
excluded from the timer. The source input/output channel pitch remains H*W;
convolution stride remains 1. This does not measure a complete layer.

The 10x8 guarded reference checks cover all three layouts and exact panel maps.
The 588 4x24 positions now check vanilla and both-packed against independent double
references, exact input/weight maps, guards, unchanged output gaps, overwritten
outputs and source/panel immutability. Local x86-64 Clang cross-compilation and six
Python reporting tests pass; Clang's both-packed loop has no YMM spills. Local
AVX2 execution is unavailable; target GCC assembly/correctness/timing remain to be checked.
Target-machine compilation and runtime validation remain required.

## Complete Conv1x1 operator versus PyTorch (single thread)

This experiment computes all output channels and spatial positions of one
Conv1x1 call, using repeated microkernel calls. It does NOT execute an entire
C2f block, activation or model. The default cases are `6.cv1` (128 -> 128,
40x40) and `12.cv1` (384 -> 128, 40x40), taken from the model CSV.

On ECE006, use Python 3.11 with CPU PyTorch. Example setup (one time):

```bash
/usr/bin/python3.11 -m venv "$HOME/venvs/conv1x1"
"$HOME/venvs/conv1x1/bin/python" -m pip install torch --index-url https://download.pytorch.org/whl/cpu
```

Run from repository root:

```bash
PYTHON="$HOME/venvs/conv1x1/bin/python" bash csrc/tests/conv1x1_avx2/run.sh bench-layer
```

If Torch is already installed elsewhere, set `PYTHON` to that interpreter.
The runner checks Torch availability before compiling. It pins the process to
one allowed CPU and requests one intra-op/inter-op thread, records Torch build
configuration/backend flags in `torch_environment.json`, and runs both methods
in inference mode. PyTorch baseline is `torch.nn.functional.conv2d`, FP32,
contiguous NCHW, batch1, kernel1x1, stride1, padding0, groups1, no bias or SiLU.
It uses the installed backend's normal algorithm selection, not torch.compile.

`layer.c` is an experimental full-operator driver with explicit 5x16/6x16
AVX2/FMA chunk kernels. Loop order is spatial tile -> Cin chunk -> output-channel
tile. Each input chunk is copied from NCHW into `[chunkCin][16]` once and reused
across output-channel tiles. Weights are `[ocBlock][Cin][Mr]`, with zero padding
for the final output-channel group. All output/spatial tails are computed via
bounded temporary tiles. Each call overwrites the full NCHW output.

Sweep `Mr=5,6` and `KC=0,128,256`; KC=0 reduces all Cin in one chunk. Subsequent
chunks load partial sums from output, accumulate, and write them back. KC128/256
reduce the active micro-panel footprint but increase partial-sum traffic;
performance improvement is a hypothesis to measure, not guaranteed. The full
weight array can still exceed L1, and L1 associativity/other live data matter.

Timing boundaries:

- `pytorch`: complete F.conv2d call, including its internal preparation and returned output allocation.
- `weight_once`: C operator with input packing on EVERY invocation; weights packed once outside timing.
- `weight_each_call`: same operator, including weight packing on EVERY invocation.
- C scratch, packed-weight storage and output are allocated outside timing; C performs no allocation per call. This allocation difference is explicitly reported.
- Python call and ctypes dispatch overhead are included. Packing is never silently excluded from the per-call input path.

Both methods consume identical tensors and are compared against a double-precision
matrix product before timing. Additional guarded cases test KC boundaries,
channel/spatial tails, overwrite semantics, exact weight mapping and input
immutability. A mismatch aborts before publishing timing for that shape.
`torch.utils.benchmark.Timer` handles warmup/calibration; default five trials
rotate method order and each measurement runs at least 0.1 seconds. Change
`TRIALS` (>=3), `MIN_RUN_TIME` or `CPU` via environment variables.

`layer_summary.csv` reports milliseconds, useful GFLOP/s and speedup versus
PyTorch (>1 means faster), using `2*Cin*Cout*H*W`. `layer_raw.csv` retains all
trial medians, within-measurement IQR and repetitions. Wall-clock timings are
NOT converted to core cycles or percent32 using an assumed clock frequency.
For all 19 shapes, invoke `bench_layer.py` directly with the library,
workloads.tsv and result directory printed by the runner, plus `--all-shapes`.
Existing microkernel benchmark modes remain unchanged. Target compilation and
runtime verification are required; no local compilation/tests were run.

PyTorch timer reference: https://docs.pytorch.org/docs/stable/benchmark_utils.html

## All C2f Conv1x1 calls: FLOPs/core-cycle versus PyTorch

```bash
# Reuse the existing environment; install only CPU Torch if absent.
"$HOME/.venvs/fastcode-bench/bin/python" -m pip install --no-cache-dir torch --index-url https://download.pytorch.org/whl/cpu
PYTHON="$HOME/.venvs/fastcode-bench/bin/python" bash csrc/tests/conv1x1_avx2/run.sh bench-layer-c2f
```

This mode extracts all 16 C2f cv1/cv2 identities (12 distinct dimensions), preserving
repeated layer identities. It compares complete FP32 NCHW Conv1x1 operators,
not an entire C2f block and not isolated microkernel tiles. Existing full-layer
5x16/6x16 implementations run with KC=0/128/256. The standalone 10x8 tile is
not part of the existing full-layer driver. All methods use identical input/weights,
single-thread affinity, no bias/activation and correctness checks before timing.

Input packing is included in every C invocation. `weight_once` prepares weights
outside timing, appropriate for reused inference weights; `weight_each_call`
also packs weights each invocation. C buffers are preallocated while F.conv2d
allocates its returned output. Both include Python dispatch and the C path also
includes ctypes dispatch. Useful FLOPs are `2*N*Cin*Cout*H*W` (FMA counts as two),
excluding padded-channel arithmetic and packing operations from useful work.

In addition to wall-time/GFLOP/s, each trial measures a separate repeated-call
batch, calibrated to approximately 10 ms using the wall-time result. A pinned,
per-thread Linux hardware `CPU_CYCLES` event counts user core cycles including
packing and Python/ctypes/loop overhead; kernel/hypervisor cycles are excluded.
Timer/control overhead is not subtracted. Enabled/running times are differenced
because perf RESET resets the count but not these cumulative times. Unavailable,
unscheduled or multiplexed counters fail; no TSC/assumed-GHz conversion or scaling
is used. A perf permission error needs a host configuration change by whoever
administers the machine; it cannot be resolved by installing a Python package.

`layer_summary.csv` adds `median_core_cycles`, `flops_per_core_cycle` and
`cycle_speedup_vs_torch` (PyTorch cycles / C cycles; >1 means C uses fewer cycles).
The original `speedup_vs_torch` remains a wall-time comparison. Raw CSV retains
cycles, cycle repetition counts, enabled/running times and per-trial FLOPs/cycle.
Cycle batches and wall-time batches are separate; do not combine their numbers
to infer CPU frequency. Environment metadata and logs are saved with results.
Default five trials rotate measurement order; override CPU/TRIALS/MIN_RUN_TIME
as for bench-layer. Avoid competing work on the selected core and its SMT sibling.

Local verification covers Python reporting tests, syntax and workload selection.
Linux compilation, hardware counter availability and target performance require
execution on ECE006. Reporting tests (no Torch or perf needed):

```bash
python3 -m unittest discover -s csrc/tests/conv1x1_avx2 -p test_cycle_counter.py
```

## Complete C2f Conv1x1 with input packing only

```bash
PYTHON="$HOME/.venvs/fastcode-bench/bin/python" bash csrc/tests/conv1x1_avx2/run.sh bench-layer-input
```

This mode compares `input_only`, both-packed `weight_once` and
`weight_each_call`, and PyTorch on the same 16 C2f call identities. It fixes
KC=0 (full Cin) for all C cases and tests Mr=5/6. Input packing is included
every invocation for every C method. Output/scratch allocation is outside timing;
wall-time and hardware core-cycle measurement match bench-layer-c2f.

`input_only` keeps the original `[Cout][Cin]` weight tensor: no weight packing,
copying or packed-weight allocation, even during setup. For each spatial tile it
packs `[Cin][16]` input once and reuses it across Cout. Full output-channel groups
call the existing `conv1x1_tile_5x16_input_packed` or
`conv1x1_tile_6x16_input_packed`; original weight rows are separated by Cin.
Remaining output channels use a 1x16 AVX2/FMA reduction without reading missing
weight rows. Spatial tails zero-pad input and use bounded temporary output.

The both-packed implementation keeps its existing padded-channel tail policy;
input-only uses single-channel tails, so whole-layer differences include tail
handling as well as weight layout. Useful FLOPs exclude padding in both cases.
Before timing, new target checks cover original-weight and scratch/output guards,
exact input packing, channel/spatial tails, overwrite semantics, input/weight
immutability and independent double references. Each real shape is checked too.

The summary has seven rows per layer: one PyTorch and two variants of each
C method. Compare `input_only` and `weight_once` at the same Mr/KC to assess
the complete implementations. Existing modes and KC sweeps remain available.
Local source/reporting checks do not establish target correctness or speed;
run this command on the AVX2 Linux target for native validation and measurements.


## All 19 complete Conv1x1 shapes, four tiles, both packing costs included

```bash
git pull --ff-only
PYTHON="$HOME/.venvs/fastcode-bench/bin/python" bash csrc/tests/conv1x1_avx2/run.sh bench-layer-all
```

Uses the existing 19 distinct YOLOv8n dense stride-1 Conv1x1 shapes, including
C2f/SPPF/head and Cin80/512. It compares complete 5x16, 6x16, 10x8 and 4x24
operators against single-thread FP32 PyTorch F.conv2d. All C cases fix KC=0/full
Cin. Every call traverses all output channels and all H*W positions, including
both channel and spatial tails. Mr4/10 use the existing both-packed microkernels;
Mr5/6 retain the existing full-layer implementation. Mr4/10 reject partial KC.

Only `weight_each_call` is measured for the C methods in this mode: original
weights are packed on every invocation, followed by input packing and all tile
computations. Both packing costs are included in wall-time and user core-cycle
batches. Each spatial input panel is packed once and reused across all Cout.
C output/packed-weight/scratch allocations are preallocated outside timing;
PyTorch allocates its returned output. Python/ctypes dispatch is included.
There is no bias, activation, entire C2f block or network timing.

The output's `mr` values 5/6/10/4 identify tiles 5x16/6x16/10x8/4x24; PyTorch
uses mr=0. Every shape yields five summary rows, with median milliseconds,
GFLOP/s, useful FLOPs/core-cycle, and wall/cycle speedup versus PyTorch. Useful
work is 2*Cin*Cout*H*W, excluding padded operations. Files are `layer_raw.csv`,
`layer_summary.csv`, `layer.log`, and environment/build logs in the printed result
directory. Defaults are five trials, minimum 0.1s/sample; CPU/TRIALS/MIN_RUN_TIME
can be overridden. Hardware counters must be available without multiplexing.

Before timing, guarded small checks exercise channel tails, spatial boundaries
8/24, overwrite semantics, exact input/weight maps and independent double
references; every model shape is checked against a double matrix product too.
Local C x86 cross-compilation, Python syntax, six reporting tests and 19-shape
extraction pass. Complete AVX2 numerical/performance verification requires this
command on ECE006 with the existing CPU Torch environment.


## Packing/compute diagnostics and scheduling variability

```bash
git pull --ff-only
PYTHON="$HOME/.venvs/fastcode-bench/bin/python" TRIALS=7 bash csrc/tests/conv1x1_avx2/run.sh bench-layer-profile
```

Use `CPU=<idle allowed logical CPU>` to pin to an idle core; keep its SMT sibling
idle too. The runner records affinity, siblings and machine details but does not
reserve a core or prove it is idle. Existing CPU Torch environment is sufficient;
NumPy is not used by this benchmark.

This repeats the ordinary 19-shape/four-tile/PyTorch comparison, including input
and weight packing every C call. The ordinary operator has no stage timers.
Raw core-cycle batches additionally record paired wall time and thread CPU time
per call. `batch_cpu_pct` is 100*thread CPU elapsed/wall elapsed in that same batch,
including counter-control overhead. A low fraction indicates time not executing
on this thread (such as descheduling); it does not identify a competing process,
SMT contention or frequency changes. The raw thread CPU clock includes kernel
time; the perf cycle counter retains user-only cycles. Do not derive GHz from
separately measured medians. Tiny clock-window differences may give slightly
more than 100%; values are retained without clamping.

Terminal summary adds `wall_range_pct`, `cycles_range_pct` (100*(max-min)/median
across trial samples), and `batch_cpu_pct`. `layer_stability.csv` retains min/max
and the paired batch times/fraction for each method; ordinary `layer_raw.csv`
retains per-trial IQR, repetitions and paired timing fields.

Separate diagnostic calls print `# PROFILE` lines and write
`layer_profile_raw.csv`/`layer_profile_summary.csv`. They time weight packing,
input packing summed over all spatial panels, and compute plus output/tail
handling summed over those panels. The input panel is reused across Cout, with
the same original H*W spacing; no entire prepacked image is substituted.
Every profiled result and the guarded boundary cases must match the independent
double reference before publishing the shape's component samples.

Component intervals use CLOCK_THREAD_CPUTIME_ID (CPU nanoseconds, including
kernel time and excluding descheduled time). Timer-pair overhead is calibrated
with 101 empty pairs, reported with an estimated total interval overhead; no
subtraction is applied. Timers perturb execution, especially for small tiles.
Mr5/6 diagnostics call the existing both-packed microkernels while their ordinary
operator uses chunk5/6. These component times are diagnostic estimates, not an
exact additive decomposition or replacement for the ordinary operator timing.
`instrumented_total` and the component sum need not match the uninstrumented
operator or each other. Profiling takes place after ordinary timing for a shape.

Local verification: nine reporting tests, Python/shell syntax and x86-64 C
cross-compilation. AVX2 execution, clock availability, guards and real-shape
correctness/performance must still be verified on ECE006.


## Complete weight-only Conv1x1: four tiles versus PyTorch

```bash
git pull --ff-only
PYTHON="$HOME/.venvs/fastcode-bench/bin/python" bash csrc/tests/conv1x1_avx2/run.sh bench-layer-weight
```

This mode uses the same 19 distinct model shapes and compares complete 5x16,
6x16, 10x8 and 4x24 operators with single-thread FP32 PyTorch F.conv2d.
Input stays in original NCHW layout for every operation, including tails. There
is no input packing/copy, no input scratch allocation and no stage timing.
Weights use `[output_group][Cin][Mr]` with zero-padded last output group.
Each timed C invocation packs weights again and computes all Cout and H*W;
`weight_only_each_call` names these rows. KC=0/full Cin, no bias/activation,
convolution stride=1. The loop order remains spatial tile -> output group.
Full tiles call the weight-packed microkernels; spatial/output-channel tails
use bounded scalar fmaf reductions reading original NCHW input and packed weights.
Consequently whole-layer differences include tail efficiency as well as tile size.

C packed-weight/output buffers are preallocated; PyTorch includes returned output
allocation. Python/ctypes dispatch and per-call weight packing are included.
Summary reports total ms, GFLOP/s, hardware user core cycles, useful FLOPs/cycle
and wall/cycle speedup versus PyTorch. Useful work is 2*Cin*Cout*H*W. No component
profile calls or PROFILE lines run in this mode. CPU/TRIALS/MIN_RUN_TIME overrides
and existing result directory files remain available.

Before timing, weight-only guarded tests cover all four tiles, exact padded
weight maps, spatial/channel boundaries, output overwrite and source immutability,
using independent double references. Every real shape is also checked. Local
x86 cross-compilation/linking, nine reporting tests and Python/shell syntax pass;
target AVX2 numerical and performance checks must run on ECE006.


## Complete input-only Conv1x1: four tiles versus PyTorch

```bash
git pull --ff-only
PYTHON="$HOME/.venvs/fastcode-bench/bin/python" bash csrc/tests/conv1x1_avx2/run.sh bench-layer-input-all
```

Uses the same 19 distinct model shapes, comparing complete 5x16, 6x16, 10x8 and
4x24 input-only operators with single-thread FP32 PyTorch F.conv2d. Original
weights stay `[Cout][Cin]`; no weight packing/copy or packed-weight allocation is
performed in setup or timed calls. Each invocation includes input packing and
all Cout/H*W computation, with KC=0/full Cin, stride=1, no bias/activation.
The input panel `[Cin][Nr]` is packed once per spatial tile and reused across
all output-channel groups. Output/input-scratch allocation is outside timing;
Python/ctypes overhead and PyTorch returned-output allocation remain included.
No stage profiling runs. CPU/TRIALS/MIN_RUN_TIME overrides remain available.

Rows named `input_only` identify C methods; Mr5/6/10/4 map to Nr16/16/8/24.
Spatial tails zero-pad the input panel and use bounded temporary output.
Output-channel tails use a single-channel 1xNr AVX2/FMA reduction directly from
original weights. This differs from the scalar channel tails in the weight-only
experiment, so complete-operator comparisons include different tail policies.
The existing `bench-layer-input` mode still compares Mr5/6 input-only and
both-packed methods for the C2f call identities.

Before timing, guarded checks for all four tiles cover channel/spatial boundaries,
output overwrite, exact final input-panel maps, input/weight immutability and
independent double references. Every real shape is checked too. Local x86 C
cross-compilation/linking, Python/shell syntax and nine reporting tests pass;
AVX2 numerical correctness/performance must run on ECE006. Summary columns and
result files match the other complete-operator modes; there are five rows per
shape (PyTorch plus four tiles) and no PROFILE lines.

## Whole-input packing versus streaming input packing

```bash
git pull --ff-only
PYTHON="$HOME/.venvs/fastcode-bench/bin/python" bash csrc/tests/conv1x1_avx2/run.sh bench-layer-pack-full
```

For the same 19 shapes and all four tiles, compare `input_only` (pack one panel,
compute that panel) with `input_full_pack` (pack all panels before computing any)
and PyTorch. Both C paths include all input packing on EVERY measured call;
weights remain original, with no weight packing. Allocations are outside timing.
There are nine summary rows per shape; no component timing is performed.

Full input layout is `[ceil(HW/Nr)][Cin][Nr]`, with a zero-padded last panel.
The full buffer is rebuilt on every invocation, never reused prepacked across
calls. Both paths share the same computation helper, spatial-panel -> output-group
loop order, full-Cin reduction and vector output-channel tails. Each valid input
value is copied once in BOTH paths; the experiment changes packing schedule and
buffer lifetime/footprint, not total useful copy volume. The runner prints both
buffer sizes for each tile/shape. Full storage is `ceil(HW/Nr)*Cin*Nr*4` bytes,
versus streaming `Cin*Nr*4` bytes. Source input remains immutable.

Expected tradeoff: completing packing first may help phase separation but keeps
an entire input-sized buffer and loses immediate producer/consumer cache reuse.
No speedup is assumed. Compare ordinary total wall/core-cycle results, with the
usual scheduling-noise caveat. Guarded checks cover exact full panel mapping,
zero padding, overwrite, channel/spatial tails and independent double references;
every actual shape is checked too. Local compilation, nine reporting tests and
Python/shell syntax pass; numerical and performance validation require ECE006.

## Prepared input: compute-only versus packing-inclusive versus PyTorch

```bash
git pull --ff-only
PYTHON="$HOME/.venvs/fastcode-bench/bin/python" bash csrc/tests/conv1x1_avx2/run.sh bench-layer-prepacked
```

All 19 shapes and four tiles, nine rows per shape:

- `input_prepacked_compute`: pack complete input once before calibration/warmup/
  timing; each measured invocation only computes the full output from prepared
  panels and original weights. Input packing is excluded.
- `input_full_pack`: prepare full input and compute all output every measured
  invocation; input packing is included.
- `pytorch`: complete F.conv2d from original input and weights.

The two C cases use the same panel layout and same compute entry point, including
all spatial/output-channel tails. Both traverse the complete Cout/HW so work
matches PyTorch; this is not a single-tile test. Weights remain original, with no
weight packing. Allocations are outside C timing; PyTorch includes its returned
output allocation. No stage timers. Use compute-only rows to assess performance
with data already prepared; they do not represent end-to-end Conv1x1 latency.
Do not interpret separately timed medians as an exact additive packing breakdown.

Guarded checks compare repeated prepared-panel computations against independent
double references, assert panel/source immutability and output guards/overwrite,
and validate every real shape before timing. Local C cross-compilation/linking,
Python/shell syntax and nine reporting tests pass; ECE numerical/performance
execution remains required. Results retain total ms and hardware FLOPs/core-cycle.

## BOTH input and weights packed up front: included/excluded

```bash
git pull --ff-only
PYTHON="$HOME/.venvs/fastcode-bench/bin/python" bash csrc/tests/conv1x1_avx2/run.sh bench-layer-both-full
```

This is BOTH packing, unlike the previous input-only prepared-panel benchmark.
`both_full_included` performs complete weight packing, then complete input
packing, then all output computation EVERY call. `both_prepacked_compute`
prepares both once outside timing and only measures computation. No interleaved
packing/compute, no stage timers. Four tiles (5x16/6x16/10x8/4x24), all 19 shapes,
full Cin/Cout/HW traversal and identical compute entry point in both scopes.
PyTorch measures complete F.conv2d. C allocations are excluded; its buffers are
preallocated. Weight layout is [output_group][Cin][Mr], input layout is
[spatial_panel][Cin][Nr]; zero-padded tails use bounded temporary output tiles.
Guarded double-reference checks validate maps/immutability/overwrite/tails and
all real shapes before timing. Source input and weights remain unchanged.
Local cross-compilation/linking, nine reporting tests and script syntax pass;
AVX2 execution remains target-only.

After obtaining actual results, on a machine with matplotlib:

```bash
python3 csrc/tests/conv1x1_avx2/plot_both_full.py PATH/TO/layer_summary.csv artifacts/conv1x1_figures/both
```

This produces a 4x24 line comparison with PyTorch/32-peak and an all-four-tiles
bar chart in included/excluded panels. Both use FLOPs/core-cycle; the bar chart
keeps all 19 shapes, grouped by H/W. Export formats are PNG/SVG/PDF. The plotter
rejects input-only or incomplete data, so those cannot be mislabeled BOTH.
