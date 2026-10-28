# Broadwell instruction microbenchmarks

Standalone experiment for ECE006 (Xeon E5-2640 v4), Linux x86-64, AVX2/FMA.
It does not modify Conv kernels. Uses HW1-style inline-assembly macros, with 64
steps unrolled inside each loop; `blocks * 64` is the number of steps per sample.
The loop decrement/branch and one-time function setup/finish remain in the timing.

## Run on ECE006

From the repository root, after fetching/switching to `dev-from-main`:

```bash
git pull --ff-only
bash csrc/tests/instruction_bench/run.sh
```

Requirements: GCC (AVX2-capable), make, Python 3.6+, binutils/objdump. No pip packages.
Default: 25,000 blocks (1,600,000 steps), 11 trials, one warmup before each sample.
Order rotates between trials. The process pins itself to the first allowed logical
CPU before first-touching/warming the test data. To choose another allowed CPU:

```bash
bash csrc/tests/instruction_bench/run.sh --cpu 0 --blocks 50000 --trials 21
```

Results are under `build/instruction_bench/results/<timestamp>-<pid>/`:
`environment.txt`, build/check logs, compiler assembly and disassembly, `raw.csv`,
`summary.csv`. The entire build directory is already Git-ignored. Send the checks,
summary, raw rows and environment when interpreting results. Ensure the selected
CPU's SMT sibling is idle as far as the shared machine allows; CPU affinity does
not prevent other processes from competing. Use `lscpu -e=CPU,CORE,SOCKET,NODE` and
`/sys/devices/system/cpu/cpuN/topology/thread_siblings_list` to identify the sibling.

## What is actually measured

| Case | One dependent step / workload | Interpretation |
|---|---|---|
| `scalar_pointer_chain` | `movq (ptr), ptr` | Integer pointer-chasing reference |
| `ymm_load_low_pointer_chain` | `vmovups (ptr), ymm0; vmovq xmm0, ptr` | YMM load through its low 64 bits **plus transfer** |
| `ymm_load_high_pointer_chain` | `vmovups (ptr), ymm0; vextractf128 $1, ymm0, xmm1; vmovq xmm1, ptr` | Load through upper half **plus extract and transfer** |
| `memory_broadcast_offset_chain` | `vbroadcastss (base,index), ymm0; vmovd xmm0, index32` | Memory broadcast **plus transfer**, result addresses next node |
| `independent_ymm_loads` | 64 independent `vmovups` loads from four cache lines | L1-hot load-throughput workload, not latency |
| `fp32_fma_dependency` | `vfmadd231ps ymm1, ymm1, ymm0`, same accumulator | FP32 YMM FMA dependency-latency control |

The 31-node rings use 64-byte nodes, a stride-13 cycle visiting every node, and
1,984 bytes per ring. Pointers are duplicated in all 64-bit words so low/high
variants traverse the same ring. The broadcast ring contains 32-bit byte offsets
repeated in all lanes. Data are warmed, aligned and do not cross cache lines;
this tests the favorable alignment case of **VMOVUPS**, not every possible
unaligned access. Broadcast bit patterns represent offsets, not numerical FP32
computation. All hot working sets fit well within the 32 KiB L1D; this is a
controlled L1-hot experiment, not a direct cache-hit counter measurement.

### Do not call a composite chain's cost "pure load latency"

Independent repeated loads to the same destination do not create a true dependency.
The pointer chains deliberately feed a loaded result into the next address.
Vector-to-GPR transfer and upper-half extraction are extra dependent operations.
Low-half and high-half consumers can also expose different timing behavior.

**Report their complete cycles/step.** Do not blindly subtract the scalar chain,
Agner's per-instruction numbers, or the upper/low difference to claim an exact
load-to-FMA latency. These experiments constrain the model and validate controls;
they do not independently isolate load→FMA timing. If that remains necessary,
design a consumer-specific experiment based on these results.
No standalone store-latency test is claimed here.

## Timing and units

Default measurement uses a pinned per-thread Linux `PERF_COUNT_HW_CPU_CYCLES`,
excluding kernel/hypervisor execution. Counter samples are rejected if unscheduled
or multiplexed. Reported core cycles include a small amount of user-space timer,
function-call and loop overhead; use long chains and compare two block counts to
check its influence. Raw enabled/running times are retained.

`LFENCE; RDTSC; LFENCE` / `RDTSCP; LFENCE` bracket the workload independently.
TSC ticks and monotonic wall time are also recorded; wall time includes timing
syscall overhead. **TSC ticks are not core cycles**, and no MAX_FREQ/BASE_FREQ
conversion is made. Interruptions, scheduling, AVX frequency transitions and other
users may still affect observations. Compare min/median/max and repeat the run.
The pinned event also detects unavailable hardware-counter scheduling.

If `perf_event_open` is denied, the default stops without producing measurements.
An explicitly labelled diagnostic fallback is available:

```bash
bash csrc/tests/instruction_bench/run.sh --tsc-only
```

This writes `NA` for all core-cycle metrics. It cannot confirm a 5- or 6-core-cycle
latency without additional frequency/counter information. Do not change system
perf permissions or assume maximum turbo frequency just to manufacture a number.

## Verification

```bash
make -C csrc/tests/instruction_bench check
```

The check runs semantic self-tests (ring traversal for 1/2/3 blocks, upper/lower
halves, broadcast offsets, load results and FMA arithmetic), rejects malformed
arguments, and audits compiler assembly for exactly 64 target instructions and
all 64 extraction/transfer instructions where applicable. It checks YMM load
width and rejects stack accesses within the unrolled loops. Inspect the saved
objdump as well; counts alone do not prove a correct dependency graph.

A non-AVX2/FMA host skips semantic execution. Actual measurements are restricted
to Linux x86-64; macOS/Rosetta may be used only for cross-build/assembly/CLI checks.
Target self-test, target counter access and target timing remain required.
