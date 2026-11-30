# Conv1x1 stage diagnostic implementation

Goal: retain the ordinary packing-inclusive operator benchmark, add separate
thread CPU stage estimates and expose trial variability/scheduling delays.

- [x] Test and implement pure sample spread and paired CPU/wall reporting helpers.
- [x] Add separate full-Cin profiling traversal with existing packed tiles,
  original input-panel reuse, bounded tails, empty timer-pair calibration, no
  subtraction and no timers in the ordinary operator.
- [x] Extend double-reference/guard checks to diagnostic traversal; write raw and
  summary component CSVs and stability CSV, plus terminal component lines.
- [x] Add bench-layer-profile over existing 19 shapes, four tiles and PyTorch.
- [x] Verify reporting tests, Python/shell syntax, C cross-compilation and diff.
- [ ] Commit/push and supply the ECE command; target numerical/performance checks
  remain pending, since local AVX2 execution is unavailable.

Interpretation limits: thread CPU clock includes kernel time; cycles exclude it.
Profiling perturbs the loop, and Mr5/6 diagnostic tile entry points differ from
ordinary chunk5/6. Component sums cannot be subtracted from or treated as an
exact decomposition of separately timed ordinary operator medians.
