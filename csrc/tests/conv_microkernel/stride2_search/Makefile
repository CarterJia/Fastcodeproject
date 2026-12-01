CC = gcc
CFLAGS = -O3 -mavx2 -mfma -mtune=skylake
bench: bench.c kernels.c kernels.h fixed.S
	$(CC) $(CFLAGS) bench.c kernels.c fixed.S -lm -o $@
.PHONY: generate check run sanitize
generate:
	python3 generate.py
check: bench
	./bench check
run: bench
	taskset -c 2 ./bench
sanitize:
	clang -O1 -g -mavx2 -mfma -fsanitize=address,undefined bench.c kernels.c fixed.S -lm -o sanitize
	./sanitize check

.PHONY: standalone-check
standalone-check: bench.c direct_stride2.c direct_stride2.h direct_adapter.c kernels.h
	$(CC) $(CFLAGS) bench.c direct_stride2.c direct_adapter.c -lm -o standalone_check
	./standalone_check check
