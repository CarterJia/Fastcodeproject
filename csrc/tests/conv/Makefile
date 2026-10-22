ROOT := ../../..
PYTHON ?= $(ROOT)/.venv/bin/python
CC = cc
CFLAGS ?= -O3 -std=c11 -Wall -Wextra -Wpedantic
CPPFLAGS += -I$(ROOT)/csrc/include
LDLIBS += -lm
BUILD ?= $(ROOT)/build/conv
DATA ?= $(ROOT)/artifacts/conv/small
SUITE ?= small
ITERATIONS ?= 10
WARMUP ?= 2
.PHONY: all generate test bench FORCE
all: $(BUILD)/driver

# Rebuild this small executable on each make, including after flag changes.
$(BUILD)/driver: driver.c $(ROOT)/csrc/kernels/conv.c $(ROOT)/csrc/include/conv.h FORCE
	@mkdir -p $(BUILD)
	$(CC) $(CPPFLAGS) $(CFLAGS) driver.c $(ROOT)/csrc/kernels/conv.c $(LDFLAGS) $(LDLIBS) -o $@

generate:
	$(PYTHON) generate.py --suite $(SUITE) --output $(DATA)

test: all
	$(BUILD)/driver $(DATA)/manifest.txt 0 0

bench: all
	$(BUILD)/driver $(DATA)/manifest.txt $(ITERATIONS) $(WARMUP)
