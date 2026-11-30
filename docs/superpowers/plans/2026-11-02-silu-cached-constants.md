# SiLU cached constants implementation plan

> Execute inline using superpowers:executing-plans. User authorized implementation and push.

**Goal:** Benchmark fewer independent vectors against register-resident constants.
**Architecture:** Preserve vector40; add fixed-register vector32c3 and vector24c6 with the same arithmetic and fallback contract. Share each experimental operation schedule between assembly and portable semantic tests.
**Tech Stack:** C11, AVX2/FMA extended assembly, Python benchmark summaries.
**Spec:** Approved conversation: compare k=4 / 3 and 3 / 6 cached constants; preserve division, precision and exceptional handling.

## Global constraints
- No reciprocal approximation; retain 18 FLOPs/element and existing tolerances.
- No production-default change or performance claims before Broadwell measurement.
- Preserve nonoverlap, unaligned buffers, zero count, bounded reads/writes and scalar exceptional behavior.

## Review focus
- Exercise 24/32 boundaries, every exceptional lane, signed zero and guard pages.
- Check both assembly dialects and no YMM stack spills in experimental blocks.
- Verify six-mode summaries, backward compatibility and missing-mode rejection.
- ARM portable validation cannot establish real AVX execution or target performance.

### Task 1: Experimental kernels
- [ ] Extend numerical tests with both variants and 24/32 guard boundaries; observe missing-symbol failure.
- [ ] Add shared schedules, native fixed-register constant allocation and portable semantics; expose experimental entry points.
- [ ] Run portable ASan/UBSan, scalar checks and cross-compile x86 assembly in both dialects.

### Task 2: Benchmark and delivery
- [ ] Add six-mode summary coverage, then implement six-mode benchmark and backward-compatible summary.
- [ ] Document target commands and allocations; run Python tests and applicable project checks.
- [ ] Review diff, commit scoped files plus prior authorized LaTeX edits, push current branch and verify remote hash.
