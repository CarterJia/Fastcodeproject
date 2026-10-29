# Broadwell AVX2 exp -> SiLU experiment

Target: ECE006, Xeon E5-2640 v4, one pinned logical CPU, AVX2/FMA, GCC 8.5.
This standalone experiment does not modify production Conv/C2f or `silu_f32`.
First optimize the common exponential calculation; then compose SiLU directly as
`x / (1 + exp(-x))`, with no intermediate exponential tensor.

## New: raw-RCP SiLU candidate (2026-10-29)

See [RAW_RCP.md](RAW_RCP.md) for the u1/u4/u5 implementation, explicitly separate
experimental error tolerance, guarded/unchecked timing and measured `% of 19`.
Original DIV variants and their numerical contract below are unchanged.

```bash
QUICK=1 REQUIRE_CYCLES=1 bash csrc/tests/exp_silu_avx2/run.sh rcp
```

Read the printed result directory's `rcp-performance.csv`: `flops_per_core_cycle`
and `percent_of_19` use actual perf core cycles only. Raw-RCP execution and target
performance are pending ECE006; local cross-assembly is not a runtime result.

## Run on ECE006

From the repository root, on **dev-from-main containing these commits**:

```bash
bash csrc/tests/exp_silu_avx2/run.sh env
bash csrc/tests/exp_silu_avx2/run.sh check
bash csrc/tests/exp_silu_avx2/run.sh sanitize
QUICK=1 bash csrc/tests/exp_silu_avx2/run.sh bench
bash csrc/tests/exp_silu_avx2/run.sh bench
```

The runner picks the first CPU permitted by process affinity. Set `CPU=2` (or
another permitted CPU) explicitly if desired. Inspect `environment.txt` for its
SMT sibling; keep that sibling idle where possible. Affinity does not reserve a core.
Set `CC=gcc` to choose a compiler. No pip or model download is required.
Python 3.6+, make, GCC, taskset and objdump are needed; perf command is optional
because the C benchmark uses `perf_event_open` directly.

Results go to `build/exp_silu_avx2/results/<timestamp>-<pid>/`:

- `environment.txt`, `build.txt`: machine, compiler, affinity, flags and build evidence.
- `checks.txt`: actual native error maxima and pass/fail.
- `tiles.s`, `tiles.disassembly.txt`: eight inspectable fast-only tile bodies.
- `kernels.s`, `kernels.disassembly.txt`: public checks, tails and fallback wrappers.
- `raw.csv`, `summary.csv`, `bench.stderr.txt`: timings, medians and timer/MXCSR status.
- `sanitize.txt`: available in sanitize mode only.

Please send `checks.txt`, `summary.csv`, `bench.stderr.txt`, `environment.txt`,
and the two u5 tile bodies from `tiles.s`. If a command fails, send its output
and the printed result directory instead of treating it as a skipped success.
On benchmark failure, inspect `bench.stderr.txt` in that directory.

## Numerical contract

`kernels.h` exposes exp and SiLU scalar-libm, scalar-polynomial, u1, u2, u4 and
u5 entries. Arrays are FP32, contiguous, caller-owned and nonoverlapping.
Unaligned pointers are supported. Zero count performs no access and permits null;
nonzero count requires valid arrays. No allocation/timing happens inside kernels.

The fast path uses degree-5 Taylor coefficients rounded to FP32, five Horner
FMAs, split-ln2 reduction, and exponent-bit recovery. For finite inputs in
[-80,80], exp relative error must be <=1e-5. SiLU must satisfy
`abs(got-reference) <= 1e-5 + 1e-5*abs(reference)`.
Default round-to-nearest with FTZ/DAZ off is required for accuracy certification;
native drivers read MXCSR and refuse certification otherwise, without changing it.

Range checks happen before float-to-int conversion. If any lane is outside the
fast range or nonfinite, that **8-lane vector** uses scalar fallback; neighboring
ordinary vectors still use fast u1 tiles. Large-tile guards can therefore add
extra work on mixed inputs. Fewer than 8 remaining elements use scalar fallback.
SiLU fallback evaluates stable double expressions for finite inputs. Its special
values are +Inf -> +Inf, -Inf -> -0, NaN -> NaN, and signed zero preserved.
This -Inf convention is a stated mathematical-limit choice, not a claim of exact
framework behavior. exp fallback uses expf, including its value-level underflow,
overflow and nonfinite handling. No errno, exception-flag or NaN-payload promise.

The test checks 0..81 lengths, u5/vector boundaries, misalignment, guards, immutable
inputs and repeated calls, dense/random inputs, reduction boundaries and adjacent
floats, fast-range boundaries, huge values and mixed special lanes. Ordinary
allocation guards detect writes; sanitizers complement them but neither claim
exhaustive proof for every representable float or every possible overread.

## Read the performance data

Compare `u1/u2/u4/u5` for the same algorithm and inputs. `poly_scalar` uses the same
approximation without SIMD; `libm` is a separate library-math baseline. Compiler
auto-vectorization and implicit contraction are disabled, explicit FMAs remain.
The SiLU library baseline uses stable double expressions, so do not describe its
ratio as a pure SIMD speedup over an otherwise identical computation.

Timing covers the **public wrappers**: range checks, function/tile calls, reloads,
tails, and stores are included. exp-only and SiLU-only are measured separately;
results are not Conv fusion or full-model measurements. Tile assembly can be
analyzed separately but is not a compute-only timing result.

Inputs are deterministic in [-8,8], all fast-path eligible; exceptional-path costs
are not represented by the main benchmark. Every variant is numerically checked
before timing at each size. Each sample repeats the original input, never feeds
an activation's previous output back in. Buffers are warmed and reused; 256
elements fit easily in L1, while large arrays do not. Working set is at least
`8*count` bytes for input/output, before write-allocate traffic and constants.
At 4,194,304 elements this is 32 MiB, exceeding the documented 25 MiB socket LLC.

After warmup, calibration chooses repetitions for >=3 ms unless the explicit
repetition cap is reached. Default is seven trials; QUICK=1 uses three trials and
256/16384/262144 elements only. Medians are reported; fixed variant order and
nonexclusive core use can introduce drift, so inspect repeated target runs.
Output checksums are outside the timed region, and kernels are compiled separately
with LTO disabled. Allocation, input preparation and correctness checks are excluded.

When permitted, pinned per-thread user CPU_CYCLES are collected with perf enabled
and running times. Partial/unscheduled events are rejected, not scaled. If perf is
unavailable, the benchmark explicitly reports wall-only and leaves cycle fields
blank. If a counter fails partway through one group, all cycle fields for that
group are discarded. `REQUIRE_CYCLES=1 .../run.sh bench` fails instead of degrading.
Cycle windows include the wall-clock reads around the repeated calls; this small
overhead is amortized by calibration, not subtracted using an assumed constant.

Never convert wall time or TSC ticks using 2.4/3.4 GHz and call it measured core
cycles. `0.8 outputs/core-cycle` is a **divider-only upper bound**, not a measured
result, not a guaranteed u5 speed, and not a ceiling for exp-only.

## Local checks on the ARM Mac

```bash
make -C csrc/tests/exp_silu_avx2 model-check model-sanitize cross-assembly
python3 -m unittest discover -s csrc/tests/exp_silu_avx2 -p test_tools.py
bash -n csrc/tests/exp_silu_avx2/run.sh
```

`model-check` and `model-sanitize` use local Clang (`MODEL_CC=cc` by default).
Every uN name in that executable is an alias of the scalar polynomial model.
They validate the scalar numerical model and buffer contract only: **not native
SIMD guards, vector tails, uN unrolling, or SIMD instructions**.
`cross-assembly` uses Apple Clang and the macOS SDK to emit Broadwell x86-64
assembly; it does not run it or compile Linux-only perf branches.

Local evidence as of 2026-10-28: 8,146,416 scalar-model value checks with zero
failures, ASan/UBSan clean; exp worst relative error about 3.305e-6. Apple Clang's
u5 exp/SiLU assembly used all 16 YMM names and showed no vector stack accesses;
SiLU had five VDIVPS instructions. **GCC 8.5 compilation, native correctness,
sanitizers, register allocation and performance on ECE006 are still pending.**

See [ANALYSIS.md](ANALYSIS.md) for the dependency graph and port/liveness model.
