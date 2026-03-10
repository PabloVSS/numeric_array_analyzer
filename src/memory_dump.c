#include <stdio.h>
#include <stddef.h>
#include "memory_dump.h"

void dump_memory(void* ptr, size_t size) {
	if (ptr == NULL) return;

	unsigned char* p = (unsigned char*)ptr;

	for (size_t i = 0; i < size; i++) {
		// Imprime o endereço no início de cada linha de 8 bytes
		if (i % 8 == 0) {
			printf("%p: ", (void*)(p + i));
		}

		printf("%02x ", p[i]);

		// Quebra de linha a cada 8 bytes
		if ((i + 1) % 8 == 0 || i == size - 1) {
			printf("\n");
		}
	}
}
