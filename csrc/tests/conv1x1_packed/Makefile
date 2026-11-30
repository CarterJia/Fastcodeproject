CC = gcc
BUILD ?= ../../../build/conv1x1-packed
CFLAGS ?= -O3 -std=c11 -Wall -Wextra -Wpedantic
ARCH ?= -march=broadwell -mtune=broadwell
LDFLAGS ?=
LDLIBS = -lm

.PHONY: all check sanitize portable-check asm
all: $(BUILD)/test $(BUILD)/bench

$(BUILD):
	mkdir -p $@

$(BUILD)/conv1x1.o: conv1x1.c conv1x1.h | $(BUILD)
	$(CC) $(CFLAGS) $(ARCH) -c $< -o $@

$(BUILD)/baseline.o: baseline.c conv1x1.h | $(BUILD)
	$(CC) $(CFLAGS) $(ARCH) -fno-tree-vectorize -ffp-contract=off -c $< -o $@

$(BUILD)/test: test.c conv1x1.h $(BUILD)/conv1x1.o $(BUILD)/baseline.o
	$(CC) $(CFLAGS) $(ARCH) test.c $(BUILD)/conv1x1.o $(BUILD)/baseline.o $(LDFLAGS) $(LDLIBS) -o $@

$(BUILD)/bench: bench.c timing.h conv1x1.h $(BUILD)/conv1x1.o $(BUILD)/baseline.o
	$(CC) $(CFLAGS) $(ARCH) bench.c $(BUILD)/conv1x1.o $(BUILD)/baseline.o $(LDFLAGS) $(LDLIBS) -o $@

check: $(BUILD)/test
	$(BUILD)/test

sanitize:
	$(MAKE) check BUILD=$(BUILD)-sanitize CC=clang CFLAGS='-O1 -g -std=c11 -Wall -Wextra -Wpedantic -fsanitize=address,undefined -fno-omit-frame-pointer' LDFLAGS='-fsanitize=address,undefined'

# Indexing/numerical validation on an ARM development host; never timing.
portable-check:
	$(MAKE) check BUILD=$(BUILD)-portable CC=clang ARCH= CFLAGS='-O1 -g -std=c11 -Wall -Wextra -Wpedantic -Iportable_test -fsanitize=address,undefined -fno-omit-frame-pointer' LDFLAGS='-fsanitize=address,undefined'

asm: | $(BUILD)
	$(CC) $(CFLAGS) $(ARCH) -S -masm=intel conv1x1.c -o $(BUILD)/conv1x1.s
