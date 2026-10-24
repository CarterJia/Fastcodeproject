ROOT := ../../..
PYTHON ?= $(ROOT)/.venv/bin/python

.PHONY: test test-yolo
test:
	$(PYTHON) test_reference.py

test-yolo:
	$(PYTHON) test_reference.py --yolo
