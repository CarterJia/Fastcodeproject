ROOT := ../../..
.DEFAULT_GOAL := all
BUILD := $(ROOT)/build/exp_silu_avx2
CC = gcc
MODEL_CC = cc
COMMON := -O3 -std=c11 -Wall -Wextra -Werror -ffp-contract=off -fno-lto
MODEL_FLAGS := $(COMMON) -fno-vectorize -fno-slp-vectorize -DFASTCODE_MODEL
CFLAGS ?= $(COMMON) -march=broadwell -mtune=broadwell -mavx2 -mfma -fno-tree-vectorize -fno-tree-slp-vectorize -mno-avx256-split-unaligned-load -mno-avx256-split-unaligned-store
LDLIBS := -lm
NATIVE_OBJECTS := $(BUILD)/scalar.o $(BUILD)/kernels.o $(BUILD)/tiles.o
CLANG ?= clang
CROSS_FLAGS := $(COMMON) -target x86_64-apple-macos14 -march=broadwell -mtune=broadwell -mavx2 -mfma -fno-vectorize -fno-slp-vectorize

.PHONY: model-check model-sanitize
$(BUILD):
	mkdir -p $@
$(BUILD)/check-model: test.c scalar.c model.c kernels.h math_core.h Makefile | $(BUILD)
	$(MODEL_CC) $(MODEL_FLAGS) test.c scalar.c model.c $(LDLIBS) -o $@
model-check: $(BUILD)/check-model
	$(BUILD)/check-model
model-sanitize: | $(BUILD)
	$(MODEL_CC) $(MODEL_FLAGS) -O1 -g -fsanitize=address,undefined -fno-omit-frame-pointer test.c scalar.c model.c $(LDLIBS) -o $(BUILD)/check-model-sanitize
	$(BUILD)/check-model-sanitize

.PHONY: all check sanitize assembly cross-assembly
all: $(BUILD)/check $(BUILD)/bench
$(BUILD)/%.o: %.c kernels.h math_core.h tiles.h Makefile | $(BUILD)
	$(CC) $(CFLAGS) -c $< -o $@
$(BUILD)/check: test.c $(NATIVE_OBJECTS) Makefile
	$(CC) $(CFLAGS) test.c $(NATIVE_OBJECTS) $(LDLIBS) -o $@
$(BUILD)/bench: bench.c $(NATIVE_OBJECTS) Makefile
	$(CC) $(CFLAGS) bench.c $(NATIVE_OBJECTS) $(LDLIBS) -o $@
check: $(BUILD)/check
	$(BUILD)/check
sanitize: | $(BUILD)
	$(CC) $(CFLAGS) -O1 -g -fsanitize=address,undefined -fno-omit-frame-pointer test.c scalar.c kernels.c tiles.c $(LDLIBS) -o $(BUILD)/check-sanitize
	$(BUILD)/check-sanitize
assembly: | $(BUILD)
	$(CC) $(CFLAGS) -S -masm=intel tiles.c -o $(BUILD)/tiles.s
	$(CC) $(CFLAGS) -S -masm=intel kernels.c -o $(BUILD)/kernels.s
cross-assembly: | $(BUILD)
	$(CLANG) $(CROSS_FLAGS) -S -masm=intel tiles.c -o $(BUILD)/tiles-cross.s
	$(CLANG) $(CROSS_FLAGS) -S -masm=intel kernels.c -o $(BUILD)/kernels-cross.s
	$(CLANG) $(CROSS_FLAGS) -fsyntax-only test.c scalar.c bench.c
