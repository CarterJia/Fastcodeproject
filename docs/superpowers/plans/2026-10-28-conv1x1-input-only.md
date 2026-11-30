# Complete Conv1x1 input-only packing comparison

**Goal:** Compare input packing only against existing both-packed full operators
and PyTorch at the 16 C2f Conv1x1 call identities. User requested one comparison
suite, with the established commit/push workflow for target execution.

**Design:** Fix KC=0, use original unmodified weights[Cout][Cin], pack input to
[Cin][16] once per spatial tile inside every invocation, reuse across all Cout.
Call existing 5x16/6x16 input-only microkernels for full groups. Handle remaining
output channels with a direct 1x16 AVX2/FMA reduction and spatial tails with
zero-padded input and bounded temporary output. Do not allocate or pack weights.
Keep both-packed implementation unchanged, disclose its different padded tail
policy. Measure useful 2*N*Cin*Cout*H*W FLOPs and existing hardware core cycles.

- [x] Add target-side double-reference, guard, immutability, overwrite and exact
  input-map checks before the implementation; check each real shape before timing.
- [x] Add full-operator API and Python input-only runner without weight buffers.
- [x] Add bench-layer-input selecting all C2f calls, KC0, Mr5/6, PyTorch,
  input_only, weight_once and weight_each_call on identical tensors.
- [x] Verify Python/shell syntax, reporting tests, workload selection, source
  review and diff; commit/push. Native compilation/correctness/performance remain
  target-side validation, since the local machine is ARM64 macOS.

Local verification: reporting tests 4/4 pass, all benchmark Python files parse,
shell syntax and diff whitespace checks pass. Clang x86_64 `-fsyntax-only`
checks layer.c/kernels.c with AVX2/FMA and warnings-as-errors successfully; no
native kernel executed. Independent read-only review found no blocking issues.
Existing workload extraction is unchanged. The new native reference/guard checks
run on ECE before publishing performance; their runtime result is still pending.
