CC = gcc
# Corrigido de -o2 para -O2
CFLAGS = -Wall -Wextra -O2
INCLUDES = -Iinclude

SRC = src/analyzer.c src/ieee754.c src/memory_dump.c

all:
	$(CC) $(CFLAGS) $(INCLUDES) $(SRC) -o analyzer

clean:
	rm -f analyzer
