CC = cc
PYTHON ?= python3
SILU_CPU ?= 2
CPPFLAGS += -Icsrc/include
CFLAGS ?= -O2 -std=c11 -Wall -Wextra -Wpedantic
LDLIBS += -lm -fopenmp

BUILD := build
CORE_SOURCES := $(filter-out csrc/main.c,$(wildcard csrc/*.c)) $(wildcard csrc/layers/*.c) $(wildcard csrc/kernels/*.c)
CORE_OBJECTS := $(patsubst %.c,$(BUILD)/%.o,$(CORE_SOURCES))
TEST_NAMES := person1 person2 person3 blocks model nhwc
TEST_BINS := $(addprefix $(BUILD)/tests/test_,$(TEST_NAMES))
BENCH_BINS := $(addprefix $(BUILD)/benchmarks/bench_,conv1x1 model)

.SECONDARY:

.PHONY: all test test-conv1x1 test-silu benchmarks bench-conv1x1 bench-silu
all: $(BUILD)/yolov8n

$(BUILD)/csrc/kernels/conv.o $(BUILD)/csrc/kernels/conv_nchw.o: override CFLAGS += -mavx2 -mfma
$(BUILD)/csrc/kernels/conv1x1.o: override CFLAGS += -fopenmp
$(BUILD)/csrc/layers/conv_block.o: override CFLAGS += -fopenmp
$(BUILD)/csrc/tensor.o $(BUILD)/csrc/layers/detect.o $(BUILD)/csrc/model_native_nhwc.o \
$(BUILD)/csrc/kernels/maxpool_nhwc.o $(BUILD)/csrc/kernels/dfl.o: override CFLAGS += -fopenmp
$(BUILD)/csrc/kernels/conv1x1_nhwc.o $(BUILD)/csrc/kernels/conv3x3_nhwc.o: override CFLAGS += -mavx2 -mfma -fopenmp
$(BUILD)/csrc/kernels/silu.o: override CFLAGS += -mavx2 -mfma

$(BUILD)/yolov8n: $(BUILD)/csrc/main.o $(CORE_OBJECTS)
	$(CC) $(LDFLAGS) $^ $(LDLIBS) -o $@

$(BUILD)/tests/test_%: $(BUILD)/tests/test_%.o $(CORE_OBJECTS)
	$(CC) $(LDFLAGS) $^ $(LDLIBS) -o $@

$(BUILD)/benchmarks/bench_%: $(BUILD)/benchmarks/bench_%.o $(CORE_OBJECTS)
	$(CC) $(LDFLAGS) $^ $(LDLIBS) -o $@

$(BUILD)/%.o: %.c
	@mkdir -p $(dir $@)
	$(CC) $(CPPFLAGS) $(CFLAGS) -MMD -MP -c $< -o $@

test: $(TEST_BINS)
	@passed=0; skipped=0; failed=0; \
	for test_bin in $(TEST_BINS); do \
	  "$$test_bin"; result=$$?; \
	  case $$result in \
	    0) passed=$$((passed + 1)) ;; \
	    77) skipped=$$((skipped + 1)) ;; \
	    *) failed=$$((failed + 1)) ;; \
	  esac; \
	done; \
	echo "Tests: $$passed passed, $$skipped skipped, $$failed failed"; \
	test $$failed -eq 0

test-conv1x1: $(BUILD)/tests/test_nhwc
	$<

test-silu:
	$(MAKE) -C csrc/tests/silu BUILD="$(abspath $(BUILD))/silu" check

bench-conv1x1: $(BUILD)/benchmarks/bench_conv1x1
	OMP_DYNAMIC=FALSE OMP_NUM_THREADS=$${OMP_NUM_THREADS:-1} $<

bench-silu:
	$(PYTHON) csrc/tests/silu/run_yolo.py --cpu "$(SILU_CPU)" --cc "$(CC)"

# Build the native Conv1x1 and full-model benchmark entry points.
benchmarks: $(BENCH_BINS)

-include $(CORE_OBJECTS:.o=.d) $(BUILD)/csrc/main.d
-include $(TEST_BINS:=.d) $(BENCH_BINS:=.d)
