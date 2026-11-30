CC = gcc
SAN_CC ?= clang
CFLAGS ?= -O3 -std=c11 -mtune=broadwell -Wall -Wextra -Wpedantic
BUILD ?= ../../../build/maxpool
CPPFLAGS += -I../../include
SOURCES = ../../layers/maxpool.c ../../kernels/maxpool.c
HEADERS = ../../include/maxpool.h ../../include/kernels.h $(wildcard ../../kernels/maxpool*.h)

.PHONY: all check sanitize check-real
all: $(BUILD)/check $(BUILD)/production_check
$(BUILD):
	mkdir -p $@
$(BUILD)/check: check.c $(SOURCES) $(HEADERS) | $(BUILD)
	$(CC) $(CPPFLAGS) $(CFLAGS) check.c $(SOURCES) -lm -o $@
$(BUILD)/production_check: production_check.c $(SOURCES) $(HEADERS) | $(BUILD)
	$(CC) $(CPPFLAGS) $(CFLAGS) production_check.c $(SOURCES) -lm -o $@
check: $(BUILD)/check
	$(BUILD)/check
sanitize: | $(BUILD)
	$(SAN_CC) $(CPPFLAGS) -O1 -g -std=c11 -Wall -Wextra -fsanitize=address,undefined -fno-omit-frame-pointer check.c $(SOURCES) -lm -o $(BUILD)/sanitize
	$(BUILD)/sanitize
check-real: $(BUILD)/production_check
	$(BUILD)/production_check $(BUILD)/inputs.bin
