# Native YOLOv8n packing policy experiment

- [x] Collect direct/online timings for all 24 actual Conv1×1 call sites from a real checkpoint image. Use the shipped C kernels, preserve activation on feature layers and preserve linear outputs in Detect.
- [x] Compare SPPF-only, selective C2f (384→256 at 20×20), and all C2f candidates. Leave Detect direct based on its four-thread measurements. Use a single additional caller-owned buffer when a candidate needs it.
- [x] On ECE006, rotate candidate order across the three images and 1/2/4 cores. Include all input packing and synchronization. Compare predictions with the already validated native pipeline, re-run PyTorch agreement for the chosen path if it changes, and retain a simpler policy when gains are within measured variation.

The chosen policy retains both SPPF packing calls and adds packing only at
`8.cv2`, `21.cv1` and `21.cv2`. Across three checkpoint images, median four-thread
latency was 82.797 ms versus 84.327 ms for SPPF-only packing in the candidate
comparison. The final-source repeat measured 84.269 ms versus 84.527 ms.
Packing every C2f projection reached 87.822 ms and increased peak scratch from
1,638,400 to 2,867,584 floats. The selected policy keeps peak scratch at
1,638,400 floats. All candidate predictions matched the validated native output
exactly. The final source passed the three-image PyTorch comparison at 1, 2 and
4 threads.

To reproduce per-site measurements, build the library on ECE006:

```sh
gcc -O2 -std=c11 -march=broadwell -fopenmp -shared -fPIC -Icsrc/include \
    csrc/kernels/conv1x1.c csrc/kernels/silu.c -lm -o build/libpacking.so
OMP_NUM_THREADS=4 OMP_DYNAMIC=FALSE OMP_PLACES=cores OMP_PROC_BIND=close \
    OMP_WAIT_POLICY=PASSIVE taskset -c 2,4,6,8 \
    python3 tools/bench_packing.py build/libpacking.so build/packing-sites.csv \
    test_data/1.jpg --threads 4
```
