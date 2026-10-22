# Isolated convolution microkernel tests

On the Linux AVX-512 project machine:

```sh
cd csrc/tests/conv_microkernel
make test
make bench                      # 1000 calls per timing batch, seven batches
make bench ITERATIONS=10000
```

This directly calls the actual private `tile_4x96_s1` and `tile_4x96_s2`
functions in `csrc/kernels/conv.c`. Each call computes four output channels
by 96 spatial positions, including its entire input-channel/filter reduction.
It does not call `conv2d_f32` or schedule the complete convolution.
The driver includes conv.c to access its static helpers; no production API
change or duplicate microkernel implementation is required.

The 48 deterministic cases cover strides 1/2, square filters 1/3, input
channels 3/16, bias present/absent, and top/interior/bottom output rows.
Output channel and horizontal offsets are nonzero. All horizontal loads
are interior, as required by these helpers. A scalar double-precision
reference checks every tile output with tolerance `1e-4 + 1e-4*abs(ref)`.
NaN sentinels check that the rest of the output and allocation guards remain
untouched. The masked 4-by-16 helper and full-convolution scheduling remain
covered by the existing `../conv` suites, not by this test.

No Python or generated fixture files are needed. The executable lives in
`build/conv-microkernel/driver`; existing convolution tests, fixtures, and
`build/conv/driver` are untouched. `make` only builds; test and bench rebuild.

Timing follows correctness checks and warmup. Each timing batch repeats the
same tile, reporting median/minimum time per call across seven batches.
This includes bias initialization, loads, full reduction, stores, and call/
dispatch overhead, but excludes reference checking and allocation. GFLOP/s
counts two operations per MAC, excluding skipped vertical padding rows.
These are warm-buffer timings, not full-convolution or cache-blocking results.

For memory and undefined-behavior checks (not performance):

```sh
make test CC=clang BUILD=../../../build/conv-microkernel-sanitize CFLAGS='-O1 -g -std=c11 -Wall -Wextra -fsanitize=address,undefined -fno-omit-frame-pointer'
```

The usual CC, CPPFLAGS, CFLAGS, LDFLAGS, LDLIBS, and BUILD overrides work.
