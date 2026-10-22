ROOT := ../../..
CC = cc
CFLAGS ?= -O3 -std=c11 -Wall -Wextra -Wpedantic
CPPFLAGS += -I$(ROOT)/csrc/include
LDLIBS += -lm
BUILD ?= $(ROOT)/build/conv-microkernel
ITERATIONS ?= 1000
.PHONY: all test bench FORCE
all: $(BUILD)/driver

$(BUILD)/driver: driver.c $(ROOT)/csrc/kernels/conv.c $(ROOT)/csrc/include/conv.h FORCE
	@mkdir -p $(BUILD)
	$(CC) $(CPPFLAGS) $(CFLAGS) driver.c $(LDFLAGS) $(LDLIBS) -o $@

test: all
	$(BUILD)/driver 0

bench: all
	$(BUILD)/driver $(ITERATIONS)
