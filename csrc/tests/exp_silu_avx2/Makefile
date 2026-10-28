ROOT := ../../..
BUILD := $(ROOT)/build/exp_silu_avx2
CC = gcc
MODEL_CC = cc
COMMON := -O3 -std=c11 -Wall -Wextra -Werror -ffp-contract=off -fno-lto
MODEL_FLAGS := $(COMMON) -fno-vectorize -fno-slp-vectorize -DFASTCODE_MODEL
CFLAGS ?= $(COMMON) -march=broadwell -mtune=broadwell -mavx2 -mfma -fno-tree-vectorize -fno-tree-slp-vectorize -mno-avx256-split-unaligned-load -mno-avx256-split-unaligned-store
LDLIBS := -lm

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
