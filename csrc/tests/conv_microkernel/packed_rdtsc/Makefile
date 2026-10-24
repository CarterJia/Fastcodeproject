ROOT := ../../../..
BUILD := $(ROOT)/build/packed-rdtsc
CC = gcc
FLAGS = -O3 -std=c11 -mfma -mtune=skylake -I.. -I$(ROOT)/csrc/include
.PHONY: all test bench
all: $(BUILD)/avx2 $(BUILD)/avx512 $(BUILD)/avx512_k3
$(BUILD):
	mkdir -p $@
$(BUILD)/avx2: driver.c ../specialized/conv_specialized.c | $(BUILD)
	$(CC) $(FLAGS) -mavx2 -DUSE_AVX256 -DTILE=24 $^ -lm -o $@
$(BUILD)/avx512: driver.c conv_avx512.c | $(BUILD)
	$(CC) $(FLAGS) -mavx512f -DTILE=48 $^ -lm -o $@
$(BUILD)/avx512_k3: driver.c conv_avx512_k3.c | $(BUILD)
	$(CC) $(FLAGS) -mavx512f -DTILE=48 $^ -lm -o $@
test: all
	PACK_PITCH=26 $(BUILD)/avx2 0
	PACK_PITCH=50 $(BUILD)/avx512 0
	PACK_PITCH=64 $(BUILD)/avx512_k3 0
bench: all
	python3 run.py
