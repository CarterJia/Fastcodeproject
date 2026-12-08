# Layer-by-layer PyTorch reference

`model.py` shows the 23 YOLOv8n blocks, channel sizes, strides and skip connections explicitly. `forward()` runs them in order. Conv, C2f, SPPF, Concat and Detect use Ultralytics' PyTorch implementations; their internal operations are not reimplemented here.

This is a readable reference for the network implemented in C. It is not called by `make`, `yolo_native` or the optional image interface. No comparison runs automatically.

## Optional standalone run

Tested with Python 3.11, torch 2.14.1+cpu, ultralytics 8.4.174 and NumPy 2.4.6. These dependencies are only needed to run this reference.

From the submission root:

```sh
python reference/run.py --output pytorch_predictions.f32 --threads 4
```

`run.py` constructs the explicit model, folds BN, and loads the bundled `data/weights.f32` using the convolution order in `conv_workloads.csv`. No checkpoint download is needed. It reads `data/sample_nhwc.f32` and writes little-endian FP32 [8400,84], the same candidate-major layout as the C-only executable: xywh followed by 80 class probabilities.

This covers the network forward, including DFL and box decoding. It does not perform image preprocessing, class selection, NMS or drawing. PyTorch tensors have NCHW logical dimensions and channels-last storage. The reference retains intermediate block outputs for readability; it is not a reproduction of the original Ultralytics dispatcher's memory lifetime or benchmark timing.

The earlier timing/comparison runner has been replaced by this model and small runner. The C executable still reports its own timing. Numerical validation uses box tolerances atol=0.002, rtol=1e-5 and score tolerances atol=0.0002, rtol=0.0002.
