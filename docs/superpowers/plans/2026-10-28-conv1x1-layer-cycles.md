# C2f Conv1x1 core-cycle comparison

**Goal:** Measure complete packed Conv1x1 operators versus single-thread CPU PyTorch at the 16 C2f cv1/cv2 call identities, with useful FLOPs/core-cycle.

**Architecture:** Extend the existing layer benchmark without changing the kernel. A Linux C perf helper exposes pinned per-thread user CPU_CYCLES to Python. Measure repeated complete calls after warmup; reject unavailable or multiplexed counters. Existing wall-time results remain separate. Useful work is 2*N*Cin*Cout*H*W, including tails but excluding padded work. Input packing is timed on every call; weight packing once/per-call stay separate.

**Constraints:** Target runtime is Linux x86-64 AVX2/FMA. No assumed frequency or TSC conversion. C buffers are preallocated; PyTorch allocates returned output. Python/ctypes overhead is included. Keep old modes and default two-shape wall-time comparison working. Local Python checks may validate reporting; target compilation/performance must be reported as pending until run there.

- [x] Add regression tests for cumulative perf time deltas, unscheduled/multiplexed samples, invalid counts and per-call normalization.
- [x] Add C cycle helper plus Python lifecycle/measurement wrapper; use the existing build's Linux perf headers.
- [x] Add optional --core-cycles and --c2f selection, per-trial cycles/FLOPs and cycle speedups to layer CSVs.
- [x] Add bench-layer-c2f runner mode, recording environment and running existing correctness checks before timing.
- [x] Verify Python logic, shell syntax, workload selection and diff; document remote setup/run and restrictions. No target speedup claim without target results.

Verification: four stdlib reporting tests pass; all benchmark Python files parse;
`bash -n run.sh` and `git diff --check` pass. Workload extraction verifies exactly
16 C2f identities and 12 distinct dimensions. Independent read-only review found
no blocking issue. Native Linux compilation, PMU behavior and performance remain
pending execution by the user on ECE; no target result is claimed here.
