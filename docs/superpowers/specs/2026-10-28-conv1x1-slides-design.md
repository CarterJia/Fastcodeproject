# Conv1×1 microkernel slides — design specification

## Purpose and scope

Turn the slide discussion into an English technical presentation, with Chinese
speaker notes, explaining instruction requirements, port/latency analysis,
accumulator requirements, tile selection, register use, computation, memory
layout and measured results. This is a new deck, not an edit to an existing file.

User decisions: derive the kernel size from port and dependency analysis; do not
reverse-engineer a justification from an already selected tile. Use diagrams
for FMA latency hiding, register allocation, load/broadcast/FMA and packing.
Final full-layer results use BOTH input and weight packing, completed up front.
Show included/excluded packing separately and compare with PyTorch. Include the
single-tile both-packed experiment. The 4×24 line figure has only included,
excluded and theoretical peak, without PyTorch. Keep the grouped bar comparison.

Builder decisions: 14 slides total, including one cover; 16:9 canvas; navy text,
teal emphasis, pale background matching supplied screenshots. English main text,
Chinese notes. Editable text, tables and mechanism diagrams; existing scientific
plots may be embedded images, with SVG/PDF originals delivered alongside them.

## Technical guardrails

- CPU slide explicitly says Broadwell ANALYTICAL MODEL. Compile flags are not
  proof of the actual ECE006 microarchitecture. Actual CPU model is unconfirmed.
- FP32 AVX2: 8 lanes; FMA=16 FLOPs; two FMA issue slots imply arithmetic ceiling
  32 FLOPs/core-cycle. This is not a complete-operator throughput guarantee.
- Broadwell register FMA latency=5 cycles. To target 2 FMA/cycle, need at least
  10 independent accumulator chains, conditional on operands/front-end supply.
- Load and memory broadcast share p2/p3. State latency-path/test assumptions;
  do not call the L1 latency a universal constant or assign independent capacity.
- Include instruction types before tile counts. No invented assembly or MCA
  measurements. Integer/address/control operations need assembly verification.
- M=output channels; Q=spatial vectors; tile=M×8Q, accumulators=MQ. Register
  budget MQ+Q+1<=16 applies to retained-input/single-broadcast scheduling only.
- Candidate counts: 10×8=10+1+1=12; 5×16=10+2+1=13;
  6×16=12+2+1=15; 4×24=12+3+1=16 YMM registers.
- Sustaining 2 FMA/cycle also requires shared-load supply: M+Q<=MQ in the
  simplified two-load-port model. Accumulator count alone is insufficient.
- 10×8 has 10 FMAs and 11 load/broadcast operations per Cin step: FMA bound
  5 cycles, load bound 5.5 cycles, ideal resource ceiling about 160/5.5=29.09
  FLOPs/cycle. Keep it as a register-feasible comparison candidate, not a
  candidate predicted to reach the 32 arithmetic ceiling under this model.
- Candidates are not exhaustive and the constraints do not uniquely select 4×24.
- FMA pipeline diagram is an IDEAL issue/dependency illustration, not measured
  cycle scheduling and not a claim of explicit software pipelining in our code.
- Register numbers in diagrams are a logical assignment, not verified ECE GCC
  physical allocation. Source uses named intrinsics; compiler may remap them.
- Single tile: Mr channels × Nr positions at p=0, full Cin reduction. Cout/HW
  are workload metadata/pitch, not the work completed per call. Packing excluded.
- Full both-packed: weight [ceil(Cout/Mr)][Cin][Mr], input
  [ceil(HW/Nr)][Cin][Nr]; both tails zero padded. Full output traversal, no bias.
  Included: pack ALL weights, pack ALL input, then compute each invocation.
  Excluded: prepare BOTH once before timing, then compute repeatedly.
- Full both-packed channel/spatial tails use bounded temporary output tiles,
  copying valid results back. Do not describe the input-only vector-channel-tail
  implementation as the both-packed policy.
- Hardware user core cycles are measured by Linux perf; no scaled RDTSC in the
  current Conv1x1 experiment. C allocations excluded; PyTorch output allocation
  included. Prepared C versus full F.conv2d is a difference in timing scope.
- Actual development explored candidates before completing port analysis. Deck
  presents a design rationale, not a fabricated chronological experiment history.

## Slide-by-slide storyboard

| # | English title | Main visual and content | Evidence / notes |
|---|---|---|---|
| 1 | Designing an AVX2 Conv1×1 microkernel | Minimal cover; instruction/chain → tile → layout → measurements | Scope: pure FP32 Conv1×1 |
| 2 | One output value is a reduction over Cin | Parallel input/weight loads merge with prior acc into FMA; recurrence; final store. Then one YMM=8 spatial outputs | y[oc,p]=sum_ic w[oc,ic]x[ic,p] |
| 3 | Instructions and execution resources | Port/instruction/issue-capacity/latency table, no counts and no selected tile | Broadwell model, cited uops.info pages |
| 4 | Independent chains keep both FMA pipelines busy | Ideal 10-chain timeline: two issue slots/cycle, same chain reused after 5 cycles; derive N>=5×2 and 32=2×8×2 | Separate instruction latency from issue throughput; no hand-written software pipeline claim |
| 5 | Accumulator and register constraints define candidate tiles | Unknown M,Q first; MQ>=10, M+Q<=MQ for FMA-rate supply, MQ+Q+1<=16; candidate register table | Counts corrected; distinguish register-feasible from FMA-rate-sustainable candidates |
| 6 | 6×16 and 4×24 trade input reuse for weight reuse | Compare 12 FMAs, 2/3 input loads, 6/4 broadcasts; 8/7 load operations; 88/112 bytes; 15/16 registers | Both simplified FMA resource bounds=6 cycles; cannot prove one universally wins |
| 7 | A logical register map for 4×24 | Acc[4][3] mapped to YMM0–11; X0/X1/X2 to 12–14; broadcast W to 15 | Conceptual map, compiler allocation unverified |
| 8 | Each Cin step updates twelve output vectors | Three loaded input vectors; broadcast one original/packed scalar weight for an output row; three FMAs; repeat four output channels; store after full Cin | Highlight 4×24=96 outputs; no horizontal SIMD reduction |
| 9 | Pack the entire input into spatial panels | Three input channel planes; selected Nr positions; full buffer [spatial_panel][Cin][Nr]; next panel; zero padding | Actual both-full implementation, not interleaved streaming |
| 10 | Pack weights, then reuse both prepared operands | Original [Cout][Cin] → output-group panels [Cin][Mr]; top-level execution sequence; included/excluded timing brackets | All packing up front, repeated calls/allocations clearly scoped |
| 11 | A hot single tile approaches the arithmetic ceiling | Four-tile grouped bar chart, all 19 shapes by HW, 32 line; partial-work diagram inset | Peak 31.430, 98.22%; no full PyTorch comparison on partial work |
| 12 | Full Conv1×1 with both packing costs included | Top row of grouped bar results enlarged into readable panels; four tiles+PyTorch+32 | Latest both-full results, actual cycles |
| 13 | Prepared operands expose full-traversal compute performance | Excluded grouped bars, same scales/order/colors as slide12 | Excludes BOTH packing; PyTorch remains full op; avoid overstating sub-percent gains |
| 14 | The packing cost of 4×24 across workloads | Existing 4×24 both-included/excluded/peak line plot in four HW panels | Final requested line chart, no PyTorch series; summarize measured tradeoff |

## Sources and existing assets

- `artifacts/microkernel_port_analysis_notes.md`: analysis methodology and caveats.
- `csrc/tests/conv1x1_avx2/kernels.c`: actual compute/packing operations.
- `csrc/tests/conv1x1_avx2/layer.c`: full packing and compute ordering/tails.
- `csrc/tests/conv1x1_avx2/bench_layer.py`, `cycle_counter.c/.py`: timing scopes.
- `artifacts/conv1x1_figures/microkernel/both_packed_tile.csv` and plot exports.
- `artifacts/conv1x1_figures/both/throughput_source.csv`, `layer_summary.csv`.
- `artifacts/conv1x1_figures/both/both_full_all_tiles_bars.*`.
- `artifacts/conv1x1_figures/both/both_full_4x24_lines.*`.
- https://uops.info/html-instr/VFMADD231PS_YMM_YMM_YMM.html#BDW
- https://uops.info/html-instr/VMOVUPS_YMM_M256.html#BDW
- https://uops.info/html-instr/VBROADCASTSS_YMM_M32.html#BDW
- https://uops.info/html-instr/VMOVUPS_M256_YMM.html#BDW

## Output and review criteria

Final target: new `.pptx`, PDF/slide previews if supported, editable diagrams,
plus the design specification and reusable PNG/SVG figures. Render and inspect
every slide: no clipped labels, readable tables, correct arrows/data/units,
same tile naming, clear analytical-model versus empirical-result labels.

Presentation runtime limitation found locally: @oai/artifact-tool and the
load_workspace_dependencies tool are unavailable. The presentation skill does
not authorize substituting python-pptx. Resolve an available supported authoring
route before claiming a PPTX was generated. A storyboard is not a PPTX.
