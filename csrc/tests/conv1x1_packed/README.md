# Prepacked AVX2/FMA Conv1×1: 4 output channels × 24 spatial positions

Target: **ece006, Xeon E5-2640 v4 / Broadwell, one software thread**.
This standalone experiment leaves the production convolution and teammates'
kernels unchanged. No measured performance is checked into this directory.

## Run on ece006

From the repository root after pulling branch `updates_works`:

```sh
git pull --ff-only origin updates_works
cd csrc/tests/conv1x1_packed
make check
# Python >= 3.6; install matplotlib in your Python environment for plotting.
python3 -m pip install --user matplotlib
python3 run.py --cpu 2
```

Pick a CPU allowed by your process's affinity. The runner pins the benchmark
to that logical CPU; check `lscpu -e=CPU,SOCKET,CORE` and keep its SMT sibling
idle where possible. `--cpu -1` chooses the first allowed CPU.

The default suite uses the **19 unique ordinary 1×1 configurations** in the
project's YOLOv8n workload table (24 layers, deduplicated by tensor shape).
It uses seeded synthetic FP32 data, shared between both implementations,
not captured YOLO activations or trained checkpoint weights. Each full-map
case is checked before timing. Seven trials alternate mode order, with
warmup and automatically calibrated repetitions targeting 30 ms/sample.

An additional full-tile experiment isolates the reduction-length behavior,
using Cout=4, H=1, W=24 and Cin=32..512 in steps of 32:

```sh
python3 run.py --suite reduction --cpu 2
```

Each run saves an independent timestamped directory under ignored
`artifacts/conv1x1-performance/`, containing:

- `performance.png` / `performance.svg`: useful FLOPs/core-cycle, medians and
  observed min–max spread, plus the **32 FLOPs/core-cycle** reference line.
- `raw.csv`: all trials, repetitions, actual CPU, core cycles, TSC ticks,
  nanoseconds, useful/executed FLOPs, useful/executed FLOPs/core-cycle, GFLOP/s.
- `summary.csv` / `summary.json`: medians, peak fractions, wall-time speedup.
- `cases.json` / `cases.txt`: exact dimensions and corresponding model layers.
- `metadata.json`: CPU/topology, compiler flags, source hashes, seed,
  counter semantics, git revision, benchmark command, and cache conditions.
- `build.log`, `benchmark.log`, `conv1x1.s`: checks, diagnostics, target assembly.

The gray line is an explicitly scalar C baseline with NCHW input, compiled
with vectorization and FP contraction disabled. It is **not** the existing
PyTorch baseline and does not include bias, BN, SiLU, or fusion. The blue line
is the packed AVX2 full-map computation. Both compute the same pure Conv1×1.

## Exactly what is timed

1. Allocate X, weights, packed input, and Y.
2. Pack the **entire input once** and validate outputs; no timer is running.
3. Warm and calibrate using prepared buffers, with no repacking.
4. Start hardware counters / intrinsic timestamps.
5. Repeatedly call compute on the **already packed** input (or scalar on X).
6. Stop counters / timestamps; then check counter validity and log the sample.

No allocation, packing, correctness reference, or printing occurs inside the
compute loop. The full-map wrapper, output initialization, tails, stores, and
function/loop overhead **are** included. These are warm-buffer compute-only
measurements, not end-to-end convolution/inference latency. Packing is
deliberately excluded as requested; this run does not establish its net
end-to-end benefit. Small fixed timer/counter overhead is amortized across
calibrated batches; no guessed overhead subtraction is applied.

`timing.h` uses **LFENCE/RDTSCP/LFENCE intrinsics** for serialized TSC snapshots
and migration checks. For comparison to 32 FLOPs/core-cycle, it separately
counts **PERF_COUNT_HW_CPU_CYCLES**, per thread, excluding kernel/hypervisor.
It rejects zero/multiplexed counters and does not convert TSC ticks using a
fixed base/turbo frequency. Perf start/stop brackets include fixed boundary
bookkeeping outside the TSC interval; batching amortizes this overhead.

If `perf_event_open` is denied, the benchmark exits with an explanation.
It will **not** silently label FLOPs/TSC-tick as FLOPs/core-cycle. Enable
user-accessible hardware performance events through the machine's normal
administrative configuration before making the 32-cycle comparison.

If matplotlib is missing, measured CSV and summaries are retained; install it
and plot later:

```sh
python3 plot.py /path/to/artifacts/conv1x1-performance/RUN
```

## Layout and implementation

Whole-input packing converts logical `[N][Cin][H][W]` to
`[N][ceil(HW/24)][Cin][24]`, **not NHWC**. For each batch/panel, groups of
four output filters reuse the same panel. Each kernel retains 12 YMM
accumulators across the full Cin reduction, loads 3 input vectors per
channel, and broadcasts 4 scalar weights, performing 12 vector FMAs.
Weights remain `[Cout][Cin]` (OIHW with singleton kernel dimensions).
Outputs are written directly to NCHW after the complete reduction.

Spatial tails use zero-padded input panels and a 96-float output scratch tile
followed by valid-element copies. Channel tails use a one-output-channel,
24-position vector path. These costs are timed. The **useful** FLOP count is
`2*N*Cin*Cout*H*W`; padded spatial lanes perform additional FMAs, recorded
separately in `executed_flops`. The 32 line is an ideal FMA arithmetic ceiling,
not a claim that this wrapper sustains that rate.

All dimensions must be positive and all allocation-size products must fit
`size_t`; caller-owned buffers must be nonoverlapping and large enough.
No 32-byte alignment is required by the public compute interface.

## Verification and assembly

```sh
make check                   # real AVX2 on ece006
make sanitize                # real AVX2 + Clang ASan/UBSan on ece006
make asm                     # build/conv1x1-packed/conv1x1.s
python3 -m unittest discover -s . -p 'test_tools.py' -v
```

The Python tools use Python 3.6-compatible subprocess APIs and plotting
interfaces supported by Matplotlib 3.3.x (the Python 3.6-compatible series).
The regression suite checks real subprocess capture and chart rendering
with the older public interfaces enforced.

`test.c` checks 75 cases against an independent double-precision scalar
formula, plus packing indices/zero fill, batches, channel/spatial tails,
overwrite behavior, guards, and scalar-baseline results. Tolerance is
`1e-4 + 1e-4*abs(reference)`; nonfinite outputs fail.

On an ARM development Mac, `make portable-check` substitutes a test-only
eight-lane semantic implementation of the used intrinsics and runs the same
kernel source under ASan/UBSan. It validates indexing/numerics, **not actual
AVX execution or performance**. Do not use this target for benchmarks.
The real kernel can also be cross-compiled to x86-64 for assembly inspection.
The target compiler's assembly is saved by the actual runner; inspect it for
vector spills before claiming a spill-free implementation.
