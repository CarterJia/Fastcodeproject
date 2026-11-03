# Combined project report in the supplied framework

`combined.tex` preserves the supplied `acmsmall,nonacm` acmart framework,
project title/subtitle, author information, existing shared sections,
teammates' Conv3x3 text, and unfinished TODOs/placeholders. Added preamble support consists of the figure search path and the
`algorithm` package, which supplies ruled algorithm boxes and fixed placement. Our material is marked by
`BEGIN CARTER` / `END CARTER` and appears in this order:

- 4.1 Conv3x3, Stride 1 (supplied draft)
- 4.2 Conv3x3, Stride 2 (supplied placeholder)
- 4.3 Conv1x1 (filled)
- 4.4 SiLU (filled)
- Shared Memory Layout Across Kernels (supplied placeholder)

Both added kernels use the framework's five subsubsection headings.
There are no standalone article settings, custom margins, custom body
fonts, two-column page boxes, or manual page breaks. Final pagination
follows the supplied class and its float placement; the preview includes
the existing teammates' draft, not just our kernels. Table 5 is the compact
SiLU register table alongside the SiLU throughput plot. Baseline and
optimized peak fractions are reported; speedup discussion is omitted.

Compile twice from this directory:

```sh
pdflatex -interaction=nonstopmode -halt-on-error combined.tex
pdflatex -interaction=nonstopmode -halt-on-error combined.tex
```

`combined.pdf` previews the full supplied framework with the insertion.
`combined-overleaf.zip` includes the single combined source, figures,
preview and supporting data. Upload/extract into Overleaf and select
`combined.tex` as the main document. Other authors' TODOs and empty email
placeholder remain for the team to finish.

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

## Conv1x1 placement and implementation detail

The Conv1x1 register table uses `[H]` and precedes a ruled
`algorithm` environment, also `[H]`, containing the complete microkernel
pseudocode. The algorithm float is indivisible, so its lines cannot split
across pages. The author preamble includes `\usepackage{algorithm}` in
addition to the existing `algorithmic` package. Algorithm numbering follows
the enclosing report automatically. Implementation and packing/cache-layout
explanations were expanded; performance prose is two sentences plus the plot.
Only the Conv1x1 content and the necessary package import changed in this edit;
SiLU and the teammates' supplied content were preserved.
