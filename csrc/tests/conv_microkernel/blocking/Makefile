ROOT := ../../../..
BUILD := $(ROOT)/build/avx2-blocking
CC = gcc
CFLAGS = -O3 -std=c11 -mavx2 -mfma -mtune=skylake -DUSE_AVX256
all: $(BUILD)/bench
$(BUILD)/bench: driver.c conv_blocked.c
	mkdir -p $(BUILD)
	$(CC) $(CFLAGS) -I.. -I$(ROOT)/csrc/include $^ -lm -o $@
bench: all
	$(BUILD)/bench 1000


.PHONY: all bench test sweep
test: all
	BLOCK_CI=32 TEST_K=3 TEST_CO=16 GAP_CI=33 $(BUILD)/bench 0
	BLOCK_CI=32 TEST_K=1 TEST_CO=16 GAP_CI=33 $(BUILD)/bench 0
sweep: all
	python3 run.py
