CC = gcc
CFLAGS = -O3 -std=c11 -mavx2 -mfma -mtune=broadwell -fopenmp -ffunction-sections -fdata-sections
CPPFLAGS = -Isrc/include -Isrc
SOURCES = $(wildcard src/*.c) $(wildcard src/kernels/*.c)
OBJECTS = $(patsubst src/%.c,build/%.o,$(SOURCES))
.PHONY: all clean
all: yolo_native yolov8
yolo_native: $(OBJECTS)
	$(CC) $^ -Wl,--gc-sections -fopenmp -lm -o $@
yolov8: run.py
	cp $< $@
	chmod +x $@
build/%.o: src/%.c
	@mkdir -p $(dir $@)
	$(CC) $(CPPFLAGS) $(CFLAGS) -MMD -MP -c $< -o $@
clean:
	rm -rf build yolov8 yolo_native
-include $(OBJECTS:.o=.d)
