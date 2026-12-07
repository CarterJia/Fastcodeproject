# Native YOLOv8n kernel integration plan

**Goal.** Validate the native pipeline on real checkpoint inputs, then integrate the tested Conv1×1 and SiLU paths and measure complete native forward passes.

- [x] Preserve the original 9200c69 pipeline as the reference build. Add a native benchmark that loads parameters and input before timing and exports predictions and intermediate features. Compare every feature and decoded output against the checkpoint-backed PyTorch model on three repository images.
- [x] Test packed Conv1×1 with bias and SiLU, including channel/spatial tails, short workspace, and 1/2/4 OpenMP threads. Integrate online packing into SPPF and keep its batch and workspace contracts. Validate and measure the SPPF-only integration.
- [x] Route activated C2f 1×1 calls through the shared vector SiLU path. Keep Detect’s prediction projections linear. Preserve existing Conv3×3 paths.
- [x] On ECE006 using huanchej, validate three real images at 1, 2 and 4 threads, with the same weights and preprocessed input. Measure native forward only, including online packing and synchronization. Compare original, SPPF-only and final integration, and save per-image correctness and timings.
