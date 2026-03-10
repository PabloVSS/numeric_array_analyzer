#include <stdint.h>
#include <string.h>
#include <stdio.h>
#include <inttypes.h> // Para PRIu64

void analyze_double(double value) {
	uint64_t bits;
	memcpy(&bits, &value, sizeof(bits));

	uint64_t sign     = (bits >> 63) & 1;
	uint64_t exponent = (bits >> 52) & 0x7FF;
	uint64_t mantissa = bits & 0xFFFFFFFFFFFFF;

	printf("Valor: %f\n", value);
	printf("Sign:     %" PRIu64 "\n", sign);
	printf("Exponent: %" PRIu64 " (Bias: %" PRId64 ")\n", exponent, (int64_t)exponent - 1023);
	printf("Mantissa: 0x%013" PRIx64 "\n", mantissa);
	printf("--- \n");
}
