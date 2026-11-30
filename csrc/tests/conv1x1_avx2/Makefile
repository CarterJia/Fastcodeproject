ROOT := ../../..
BUILD := $(ROOT)/build/conv1x1_avx2
CC = gcc
CFLAGS ?= -O3 -std=c11 -Wall -Wextra -Werror -march=broadwell -mtune=broadwell -mavx2 -mfma -mno-avx256-split-unaligned-load -mno-avx256-split-unaligned-store -ffp-contract=off -fno-tree-vectorize -fno-tree-slp-vectorize -fno-lto
LDLIBS := -lm

.PHONY: all assembly check sanitize
all: $(BUILD)/check $(BUILD)/bench
$(BUILD):
	mkdir -p $@
$(BUILD)/kernels.o: kernels.c kernels.h Makefile | $(BUILD)
	$(CC) $(CFLAGS) -c kernels.c -o $@
$(BUILD)/check: test.c kernels.h Makefile $(BUILD)/kernels.o
	$(CC) $(CFLAGS) test.c $(BUILD)/kernels.o $(LDLIBS) -o $@
$(BUILD)/bench: bench.c kernels.h Makefile $(BUILD)/kernels.o
	$(CC) $(CFLAGS) bench.c $(BUILD)/kernels.o $(LDLIBS) -o $@
assembly: | $(BUILD)
	$(CC) $(CFLAGS) -S -masm=intel kernels.c -o $(BUILD)/kernels.s
check: $(BUILD)/check
	$(BUILD)/check
sanitize: | $(BUILD)
	$(CC) $(CFLAGS) -O1 -g -fsanitize=address,undefined -fno-omit-frame-pointer test.c kernels.c $(LDLIBS) -o $(BUILD)/check-sanitize
	$(BUILD)/check-sanitize

.PHONY: layer-library
layer-library: $(BUILD)/libconv1x1_layer.so
$(BUILD)/libconv1x1_layer.so: layer.c layer_profile.c layer.h kernels.c kernels.h cycle_counter.c Makefile | $(BUILD)
	$(CC) $(CFLAGS) -fPIC -shared layer.c layer_profile.c kernels.c cycle_counter.c $(LDLIBS) -o $@
