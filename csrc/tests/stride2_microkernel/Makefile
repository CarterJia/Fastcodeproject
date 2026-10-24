CC = gcc
CFLAGS = -O3 -mavx2 -mfma -mtune=skylake
bench: bench.c kernels.c
	$(CC) $(CFLAGS) $^ -lm -o $@
.PHONY: check run sanitize
check: bench
	./bench check
run: bench
	taskset -c 2 ./bench
sanitize: bench.c kernels.c
	clang -O1 -g -mavx2 -mfma -fsanitize=address,undefined $^ -lm -o sanitize
	./sanitize check
