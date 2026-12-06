CC = gcc
SAN_CC ?= clang
BUILD ?= ../../../build/sppf
CPPFLAGS += -I../../include
CFLAGS ?= -O3 -std=c11 -Wall -Wextra -Wpedantic -march=broadwell -mtune=broadwell
SOURCES = ../../layers/sppf.c ../../layers/maxpool.c ../../kernels/maxpool.c ../../kernels/conv1x1.c ../../kernels/silu.c
HEADERS = $(wildcard ../../include/*.h ../../kernels/*.h)
LDLIBS = -lm

.PHONY: all check sanitize
all: $(BUILD)/libsppf.so $(BUILD)/check
$(BUILD):
	mkdir -p $@
$(BUILD)/libsppf.so: $(SOURCES) $(HEADERS) | $(BUILD)
	$(CC) $(CPPFLAGS) $(CFLAGS) -fopenmp -shared -fPIC $(SOURCES) $(LDLIBS) -o $@
$(BUILD)/check: check.c reference.h $(SOURCES) $(HEADERS) | $(BUILD)
	$(CC) $(CPPFLAGS) $(CFLAGS) -fopenmp check.c $(SOURCES) $(LDLIBS) -o $@
check: $(BUILD)/check
	$(BUILD)/check
sanitize: | $(BUILD)
	$(SAN_CC) $(CPPFLAGS) -O1 -g -std=c11 -Wall -Wextra -march=broadwell -fsanitize=address,undefined -fno-omit-frame-pointer check.c $(SOURCES) $(LDLIBS) -o $(BUILD)/sanitize
	$(BUILD)/sanitize
