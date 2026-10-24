ROOT := ../../../..
CC = gcc
CFLAGS ?= -O3 -std=c11 -mavx2 -mfma -mtune=skylake
BUILD := $(ROOT)/build/avx2-specialized
ITERATIONS ?= 10000
.PHONY: all test bench
all: $(BUILD)/specialized
$(BUILD)/specialized: driver.c conv_specialized.c ../cycle_counter.h
	@mkdir -p $(BUILD)
	$(CC) $(CFLAGS) -DUSE_AVX256 -I$(ROOT)/csrc/include -I.. driver.c conv_specialized.c -lm -o $@
test: all
	TEST_K=1 GAP_PACK=1 $(BUILD)/specialized 0
	TEST_K=3 GAP_PACK=1 $(BUILD)/specialized 0
bench: all
	TEST_K=1 GAP_PACK=1 $(BUILD)/specialized $(ITERATIONS)
	TEST_K=3 GAP_PACK=1 $(BUILD)/specialized $(ITERATIONS)
