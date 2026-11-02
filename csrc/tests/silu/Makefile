CC = cc
BUILD ?= ../../../build/silu
ARCH ?= -march=broadwell -mtune=broadwell
CFLAGS ?= -O3 -std=c11 -Wall -Wextra -Wpedantic
# Keep the scalar baseline scalar; explicit intrinsics still generate SIMD.
SCALAR_FLAGS ?= -fno-tree-vectorize -ffp-contract=off
CPPFLAGS += -I../../include
LDLIBS += -lm
SOURCE := ../../kernels/silu.c
HEADER := ../../include/kernels.h
PRIVATE_HEADERS := ../../kernels/silu_cached.h ../../kernels/silu_cached_schedule.h ../../kernels/silu40_avx2.h ../../kernels/silu40_schedule.h

.PHONY: all check scalar-check portable-check sanitize asm
all: $(BUILD)/test $(BUILD)/bench
$(BUILD):
	mkdir -p $@
$(BUILD)/test: test.c $(SOURCE) $(HEADER) $(PRIVATE_HEADERS) portable_test/immintrin.h | $(BUILD)
	$(CC) $(CPPFLAGS) $(CFLAGS) $(SCALAR_FLAGS) $(ARCH) test.c $(SOURCE) $(LDFLAGS) $(LDLIBS) -o $@
$(BUILD)/bench: bench.c $(SOURCE) $(HEADER) $(PRIVATE_HEADERS) ../conv1x1_packed/timing.h | $(BUILD)
	$(CC) $(CPPFLAGS) $(CFLAGS) $(SCALAR_FLAGS) $(ARCH) bench.c $(SOURCE) $(LDFLAGS) $(LDLIBS) -o $@
check: $(BUILD)/test
	$(BUILD)/test
scalar-check:
	$(MAKE) check BUILD=$(BUILD)-scalar ARCH=
portable-check:
	$(MAKE) check BUILD=$(BUILD)-portable ARCH= CPPFLAGS='-I../../include -Iportable_test -DSILU_PORTABLE_TEST' CFLAGS='-O1 -g -std=c11 -Wall -Wextra -Wpedantic -fsanitize=address,undefined' LDFLAGS='-fsanitize=address,undefined'
sanitize:
	$(MAKE) check BUILD=$(BUILD)-sanitize CFLAGS='-O1 -g -std=c11 -Wall -Wextra -Wpedantic -fsanitize=address,undefined' LDFLAGS='-fsanitize=address,undefined'
asm: | $(BUILD)
	$(CC) $(CPPFLAGS) $(CFLAGS) $(SCALAR_FLAGS) $(ARCH) -S -masm=intel $(SOURCE) -o $(BUILD)/silu.s
