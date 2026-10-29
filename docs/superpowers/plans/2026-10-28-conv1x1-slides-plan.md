# Conv1×1 slide production plan

Goal: produce the 14-slide presentation defined in
`docs/superpowers/specs/2026-10-28-conv1x1-slides-design.md`.

- [x] Consolidate all user slide decisions and corrections into the specification.
- [x] Independent builder review: add shared-load constraint and flag 10×8 as potentially load-throughput limited.
- [ ] Obtain user review of the concrete storyboard before slide authoring.
- [ ] Resolve a supported PPTX authoring runtime; artifact-tool currently missing.
- [ ] Draw output dependency chain, ideal FMA pipeline and theoretical peak.
- [ ] Build editable port/candidate tables and compare 6×16/4×24 resource tradeoffs.
- [ ] Draw logical register map and per-Cin load/broadcast/FMA execution diagram.
- [ ] Draw full input/weight packing layouts and included/excluded timing brackets.
- [ ] Reformat actual result charts for slide-size readability; retain all 19 shapes.
- [ ] Add English slide text, Chinese speaker notes and source citations.
- [ ] Render/review every slide; fix overflow and check numerical/technical claims.
- [ ] Deliver verified PPTX and graphics; explicitly report unresolved limitations.

Do not infer ECE CPU identity from compiler flags; do not claim measured port
scheduling, software pipelining or ECE register allocation without evidence.
