CC = gcc
CPPFLAGS += -I../../include
CFLAGS ?= -O3 -std=c11 -mavx2 -mfma -mtune=skylake -Wall -Wextra
LDLIBS += -lm
KERNEL := ../../kernels/conv.c

.PHONY: all clean
all: driver conv.s

driver: driver.c $(KERNEL) ../../include/conv.h
	$(CC) $(CPPFLAGS) $(CFLAGS) driver.c $(KERNEL) $(LDFLAGS) $(LDLIBS) -o $@

conv.s: $(KERNEL) ../../include/conv.h
	$(CC) $(CPPFLAGS) $(CFLAGS) -S -masm=intel $(KERNEL) -o $@

clean:
	rm -f driver conv.s
