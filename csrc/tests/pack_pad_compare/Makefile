CC = gcc
CFLAGS = -O3 -mavx2 -mfma -mtune=skylake

bench: bench.c pack_pad_snapshot.c
	$(CC) $(CFLAGS) $^ -o $@

.PHONY: check run sanitize
check: bench
	./bench check
run: bench
	taskset -c 2 ./bench
sanitize: bench.c pack_pad_snapshot.c
	clang -O1 -g -mavx2 -mfma -fsanitize=address,undefined $^ -o sanitize
	./sanitize check

chain: chain.c bench.c conv_snapshot.c pack_pad_snapshot.c
	$(CC) $(CFLAGS) chain.c conv_snapshot.c pack_pad_snapshot.c -lm -o $@

.PHONY: chain-check chain-run
chain-check: chain
	./chain check
chain-run: chain
	taskset -c 2 ./chain
