# Broadwell exp and SiLU Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [x]`) syntax for tracking.

**Goal:** Deliver an independent, reproducible AVX2 exp experiment and composed SiLU kernel, with u1/u2/u4/u5 comparisons and target-side verification commands.

**Architecture:** Share the range-reduction constants and degree-5 Horner algorithm. Separate fast tile functions from range-checking wrappers, reference/model code, correctness tests, and benchmark orchestration so the actual hot assembly can be inspected. Portable scalar modeling and x86 cross-compilation provide local evidence; target runtime evidence remains explicitly pending.

**Tech Stack:** C11, AVX2/FMA, GCC 8.5 on Linux Broadwell, Make/Bash/Python 3 standard library. Local Apple Clang for portable checks and x86-64 assembly generation.

**Spec:** `docs/superpowers/specs/2026-10-28-exp-silu-avx2-design.md`

## Global Constraints

- Work on `dev-from-main` in the existing checkout, as explicitly requested by the user.
- Add only `csrc/tests/exp_silu_avx2/`, its independent build outputs under `build/exp_silu_avx2/`, and design/plan documentation. Do not change Conv/C2f or the root build.
- FP32, contiguous, nonoverlapping caller-owned buffers; zero count allows null; arbitrary alignment and lengths.
- Fast exp range [-80,80], relative error <=1e-5; SiLU error <=1e-5 + 1e-5*abs(reference). No fast-math.
- Range guards precede conversions. One out-of-range/nonfinite lane sends that 8-lane vector to scalar fallback.
- Benchmark default round-to-nearest with FTZ/DAZ off; report MXCSR and refuse accuracy certification otherwise.
- No target runtime/performance claim from ARM scalar modeling or cross-compiled assembly.

## Review Focus

- Half-integer range reduction and fast-range nextafter boundaries: test neighboring representable floats against independent double references.
- Nonfinite and huge finite inputs mixed with ordinary lanes: verify expf fallback and explicit SiLU +/-Inf/NaN/signed-zero behavior.
- Short/misaligned arrays and u5 tails: test 0..81, large lengths, output guards and input immutability.
- Timer denial or unscheduled perf events: wall-time fallback must be labeled, cycles must never be synthesized or multiplex-scaled.
- Source register counting versus compiler output: export tile assembly; identify possible vector stack accesses for manual fast-path inspection, never assert no spills automatically.

## Task 1: Numerical model, references and correctness harness

**Files:** create `csrc/tests/exp_silu_avx2/{kernels.h,math_core.h,scalar.c,model.c,test.c,Makefile}`.

**Interfaces:** `typedef void (*kernel_fn)(const float *, float *, size_t);` baseline and model exp/SiLU entries; native entries `exp_avx2_u1/u2/u4/u5` and `silu_avx2_u1/u2/u4/u5` use the same signature. `math_core.h` owns coefficients and safe scalar fallbacks; test references are independent double expressions.

- [x] Write numerical/array contract tests first, including the three numerical/buffer review-focus classes above and reports of worst errors.
- [x] Compile against temporary identity-function stubs in the ignored build directory; run and observe failure on exp(0), demonstrating the numerical assertions fail on a wrong kernel.
- [x] Implement shared constants, FP32/fmaf scalar approximation, expf/SiLU fallback and portable model entries. Models are labeled scalar and cannot be mistaken for SIMD measurements.
- [x] Run `make -C csrc/tests/exp_silu_avx2 model-check`; expected all modeled variants satisfy the full harness. Run portable sanitizers where available.
- [x] Commit the task's files and record local-only validation in the ledger.

## Task 2: AVX2 tiles and composed SiLU wrappers

**Files:** create `tiles.c`, `tiles.h`, `kernels.c`; extend `Makefile` and native selection in `test.c`.

**Interfaces:** Eight inspectable noinline tile functions `exp_tile_uN`/`silu_tile_uN` (N=1,2,4,5), each consumes exactly 8*N finite values in [-80,80]. Public `exp_avx2_uN`/`silu_avx2_uN` do range checks, whole-vector fallback and scalar tails. No separate exp output buffer for SiLU.

- [x] First run the cross-compilation target before tile files exist; expected missing implementation failure, while numerical behavior is covered by Task 1's existing harness.
- [x] Implement explicit named r/n/scale/p vectors via small stage macros, not runtime-sized vector arrays. Interleave by stage, share coefficients, initialize all p from c5 before loading c4. Use normal unsigned SIMD shifts and bit casts.
- [x] For SiLU release original x before Horner; use a compiler memory fence before reload to discourage keeping x alive across Horner. Record any resulting copies/spills as assembly evidence, not source promises.
- [x] Implement guarded wrappers and u1/scalar tails. Use zero-count early return; select fallback before unsafe range reduction.
- [x] Run local x86-64 Apple Clang `cross-assembly` compilation with warnings as errors. Run `model-check` to preserve numerical evidence; true native `check`/`sanitize` remain ECE006 commands.
- [x] Commit the task and ledger the limit that x86 SIMD tests have not executed locally.

## Task 3: Benchmark, reproducible runner and analysis documentation

**Files:** create `bench.c`, `run.sh`, `summarize.py`, `test_tools.py`, `README.md`, `ANALYSIS.md`; extend `Makefile`.

**Interfaces:** runner modes `env|check|sanitize|bench`; benchmark CLI `bench [--require-cycles] [--quick]`; CSV rows include function/variant/count/trial/repetitions/wall_ns/core_cycles/enabled_ns/running_ns/checksum. Summary reports medians in ns/element, optional cycles/element and outputs/cycle from actual counters only.

- [x] Write tests for CSV summaries (known medians, missing cycles, invalid counters/schema) and runner non-x86 refusal; run failing tests before implementing tools.
- [x] Implement single-CPU requirement, runtime ISA check, FP environment reporting and perf pinned user core-cycle counting. Perf failure degrades visibly to wall-only unless require-cycles; reject unscheduled/partially scheduled counts. No TSC or fixed GHz conversion.
- [x] Validate all variants before timing. Warm up, calibrate repetitions, collect trials for 256/1024/16384/262144/4194304 elements, avoid overwritten inputs, use output checksums and aligned allocated buffers. Scalar baseline auto-vectorization remains disabled.
- [x] Runner saves environment, compiler flags/build log, tests, assembly/disassembly, benchmark raw and summary CSVs. Expose counter status/reasons and MXCSR; range-check overhead stays inside public-wrapper timing.
- [x] Document exp DAG, stage liveness, actual intrinsic list, ideal core-only port table, scalar-vs-SIMD proof limits, cross-iteration renaming, ECE006 commands and pending measurements.
- [x] Run `python3 -m unittest discover -s csrc/tests/exp_silu_avx2 -p 'test_tools.py'`, `bash -n .../run.sh`, `make ... model-check model-sanitize cross-assembly`, native benchmark syntax cross-compilation where supported, and `git diff --check`. Expected local checks pass; native target runtime remains unclaimed.
- [x] Commit and request one whole-change independent code review; address important findings with a regression test and rerun local checks.

## Execution and acceptance

The user authorized continuing the proposed design and its implementation; use native inline execution without another permission round for the same work. All three tasks share the numerical/header contract and must run sequentially. Keep target validation pending until the user supplies ECE006 output. Do not merge, push, or claim production integration.

## Execution record (2026-10-28)

- Implemented directly on dev-from-main per user instruction. No push/merge performed.
- Task 1: 99c4377, scalar numerical model, references and correctness harness.
- Task 2: c9d8331, shared AVX2 exp tiles and SiLU composition, u1/u2/u4/u5.
- Task 3: 8684ffe, benchmark, runner, reporting tests and analysis.
- Independent whole-change review: no Critical/Important/Minor findings.
- Local validation: 8,146,416 scalar-model checks, ASan/UBSan, eight Python tooling tests, bash syntax and Apple Clang x86 cross-compilation.
- Native GCC 8.5 build, SIMD execution/sanitizers, Linux perf and target timings are pending ECE006 execution; no target result is claimed.
