ROOT := ../../..
BUILD := $(ROOT)/build/instruction_bench
CC = cc
CFLAGS ?= -O3 -std=c11 -Wall -Wextra -Werror -mavx2 -mfma -fno-lto

.PHONY: all assembly check
all: $(BUILD)/bench
$(BUILD):
	mkdir -p $@
$(BUILD)/bench: bench.c | $(BUILD)
	$(CC) $(CFLAGS) $< -o $@
assembly: | $(BUILD)
	$(CC) $(CFLAGS) -S -masm=att bench.c -o $(BUILD)/bench.s
check:
	python3 check.py
