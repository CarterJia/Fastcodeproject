ROOT := ../../../..
BUILD := $(ROOT)/build/avx2-chunk-packing
CC = gcc
CFLAGS = -O3 -std=c11 -mavx2 -mfma -mtune=skylake -DUSE_AVX256
all: $(BUILD)/bench
$(BUILD)/bench: driver.c conv_chunk.c
	mkdir -p $(BUILD)
	$(CC) $(CFLAGS) -I.. -I$(ROOT)/csrc/include $^ -lm -o $@
bench: all
	$(BUILD)/bench 1000


.PHONY: all bench test sweep
test: all
	PACK_LAYOUT=3 BLOCK_CI=128 TEST_K=3 TEST_CO=16 GAP_CI=33 $(BUILD)/bench 0
sweep: all
	python3 run.py

$(BUILD)/bench_rdtsc: driver_rdtsc.c conv_chunk.c
	mkdir -p $(BUILD)
	$(CC) $(CFLAGS) -I.. -I$(ROOT)/csrc/include $^ -lm -o $@
.PHONY: bench-rdtsc
bench-rdtsc: $(BUILD)/bench_rdtsc
	PACK_LAYOUT=4 BLOCK_CI=0 TEST_K=3 TEST_CO=16 GAP_CI=512 taskset -c 2 $(BUILD)/bench_rdtsc 1000
