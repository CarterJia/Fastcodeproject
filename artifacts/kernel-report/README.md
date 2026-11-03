# Combined kernel report

`combined.tex` is the single LaTeX source for both kernels. `combined.pdf`
is the verified two-page preview: Conv1x1 on page 1, SiLU on page 2.
This is a standalone report with 9 pt body text, two columns and 0.65-inch
margins. It is also possible to copy the two kernel sections into an existing
report; the preamble lists required packages. Figures are relative to
`figures/`. Table 5 groups SiLU register roles and sits beside the SiLU plot.

Compile twice from this directory:

```sh
pdflatex -interaction=nonstopmode -halt-on-error combined.tex
pdflatex -interaction=nonstopmode -halt-on-error combined.tex
```

`combined-overleaf.zip` contains this single source, preview, figures,
plotting script, and input summaries. Upload/extract it into Overleaf and
set `combined.tex` as the main document.

The text covers kernel dependencies, architecture/instruction resources,
peak derivations, output counts, register allocation/reuse, implementation,
layout rationale, and scalar versus optimized performance as fractions of
peak. It emphasizes the register/implementation design. Speedup and wall-time
results are omitted because they are not grading criteria.

## Data provenance and scope

All plots use the paired reported scalar and optimized summary data.
No raw measurements were reconstructed, and no cycles were inferred from
wall time. Points are seven-batch medians, whiskers are reported min/max.

- Conv1x1: `20261102T040324387004Z-yolo` (19 unique shapes) and
  `20261102T040729905475Z-reduction` (Cin=32..512), transcribed from the
  user's ece006 summaries. Input packing is excluded. Useful FLOPs are
  2*N*Cin*Cout*H*W. Scalar: 0.515--0.858 FLOPs/core-cycle (1.6--2.7% of 32);
  optimized: 23.60--29.43 (73.8--92.0%, mean 84.7%). Reduction maximum:
  29.85 at Cin=256 (93.3%).
- SiLU: `20261103T000855578435Z`, user-supplied ece006 summary after
  default-A promotion in `ef1bf05`. Scalar: 0.610--0.611 equivalent
  FLOPs/core-cycle (about 4.2% of 14.4); default: 9.058--9.682 (62.9--67.2%).
  Common algorithmic count: 18 FLOPs per element. The theoretical reference
  14.4 is division-based and does not establish an attainable complete-kernel
  peak. Plot legend uses the requested wording "Theoretical peak (14.4)".

Both experiments use FP32, one software thread on ece006/Broadwell,
warmed buffers and actual Linux perf core cycles. They measure complete
kernel calls, not full YOLO inference. SiLU is not an isolated fixed-block
L1 benchmark. Source algorithms and grouped register roles were reviewed
against the kernel implementations. The Conv1x1 register table is a live-value
budget; physical allocation is left to the compiler.

The copied input summaries are under `data/`. Reproduce the figure assets:

```sh
python3 plot_report.py
```

Requires Matplotlib. Original detailed report fragments and original plots
remain elsewhere in `artifacts/`; they are not needed to compile this source.
