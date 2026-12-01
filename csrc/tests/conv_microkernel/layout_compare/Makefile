CC = gcc
CFLAGS = -O3 -mavx2 -mfma -mtune=skylake -Wall -Wextra
bench: bench.c kernels.c kernels.h
	$(CC) $(CFLAGS) bench.c kernels.c -lm -o $@
check: bench
	./bench check
run: bench
	taskset -c 2 ./bench
sanitize:
	clang -O1 -g -mavx2 -mfma -fsanitize=address,undefined bench.c kernels.c -lm -o sanitize
	./sanitize check
generate:
	python3 generate.py
.PHONY: check run sanitize generate
