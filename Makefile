CC = python3 tools/compiler.py
BIN_DIR = bin

SRCS := $(shell find . -type f -name '*.py' \
	-not -path './$(BIN_DIR)/*' \
	-not -path './tools/*' \
	-not -path './.git/*' \
	! -name 'start.py')

BINS := $(patsubst ./%.py,$(BIN_DIR)/%.epp,$(SRCS))

.PHONY: all clean

all: $(BINS)

$(BIN_DIR)/%.epp: %.py
	@mkdir -p $(dir $@)
	$(CC) $< -o $@

clean:
	rm -rf $(BIN_DIR)/*
