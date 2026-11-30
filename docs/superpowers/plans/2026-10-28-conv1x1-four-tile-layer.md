# Complete Conv1x1 four-tile comparison

Goal: test all 19 existing model shapes with complete NCHW Conv1x1 operators,
including input and weight packing in every measured call.

- [x] Extend the existing guarded double-reference checks to Mr4/10, spatial
  boundaries 8/24 and both output tails; verify final input panels exactly.
- [x] Extend layer pack/forward to 4x24 and 10x8, reusing the existing both-packed
  microkernels. Reduce full Cin; reuse each input panel across all output groups;
  zero-pad spatial/weight tails and copy bounded output tiles.
- [x] Add bench-layer-all over the existing 19 distinct shapes and all four tiles,
  KC=0, weight_each_call only, plus PyTorch; report wall time and hardware cycles.
- [x] Verify Python syntax/reporting tests, C cross-compilation, shell syntax and
  diff; commit/push and hand off the exact target command.

Target validation: guarded small cases and every full shape must match a double
matrix-product reference before any corresponding timing. Local ARM execution
cannot establish AVX2 correctness/performance. Keep existing modes available.
