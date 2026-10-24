ROOT := ../../..
CC = cc
CFLAGS ?= -O3 -std=c11 -Wall -Wextra -Wpedantic
CPPFLAGS += -I$(ROOT)/csrc/include
LDLIBS += -lm
BUILD ?= .
ITERATIONS ?= 1000
.PHONY: all test bench clean FORCE
all: $(BUILD)/driver $(BUILD)/driver_avx256 $(BUILD)/driver_avx256_tile

$(BUILD)/driver: driver.c $(ROOT)/csrc/kernels/conv.c $(ROOT)/csrc/include/conv.h FORCE
	@mkdir -p $(BUILD)
	$(CC) $(CPPFLAGS) $(CFLAGS) -mavx512f driver.c $(ROOT)/csrc/kernels/conv.c $(LDFLAGS) $(LDLIBS) -o $@

test: all
	$(BUILD)/driver 0
	$(BUILD)/driver_avx256 0
	$(BUILD)/driver_avx256_tile 0

bench: all
	$(BUILD)/driver $(ITERATIONS)

clean:
	$(RM) "$(BUILD)/driver" "$(BUILD)/driver_avx256" "$(BUILD)/driver_avx256_tile"

$(BUILD)/driver_avx256: driver.c conv_avx256.c $(ROOT)/csrc/include/conv.h FORCE
	@mkdir -p $(BUILD)
	$(CC) $(CPPFLAGS) $(CFLAGS) -mavx2 -mfma -mtune=skylake -DUSE_AVX256 driver.c conv_avx256.c $(LDFLAGS) $(LDLIBS) -o $@

$(BUILD)/driver_avx256_tile: driver_avx256_tile.c conv_avx256_tile.c cycle_counter.h FORCE
	@mkdir -p $(BUILD)
	$(CC) $(CPPFLAGS) $(CFLAGS) -mavx2 -mfma -mtune=skylake -DUSE_AVX256 driver_avx256_tile.c conv_avx256_tile.c $(LDFLAGS) $(LDLIBS) -o $@
