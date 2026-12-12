CC     := gcc
CFLAGS := -std=c17 -D_DEFAULT_SOURCE -g -O0 \
          -Wall -Wextra -Wpedantic -Werror \
          -Wshadow -Wconversion \
          -Wstrict-prototypes -Wmissing-prototypes \
          -fsanitize=address,undefined \
          -fno-sanitize-recover=all -fno-omit-frame-pointer

SRC := $(wildcard *.c)

.PHONY: run clean

run: cella
	./cella

cella: $(SRC) $(wildcard *.h) Makefile
	$(CC) $(CFLAGS) $(SRC) -o $@

clean:
	rm -f cella