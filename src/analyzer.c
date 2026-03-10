#include <stdio.h>
#include <stdlib.h>

#include "memory_dump.h"
#include "ieee754.h"

int main(void)
{
	double A[5] = {
	[0] = 9.0,
	[1] = 2.9,
	[4] = 3.E+25,
	[3] = .00007,

};

	printf("Base address of array A: %p\n\n", (void*)A);
	
	for (size_t i = 0; i <5; i++)
	{
		
		printf("Index: %zu\n", i);
		printf("Address: %p\n", (void*)&A[i]);

		printf("Value: %g\n", A[i]);
		printf("Square: %g\n", A[i]*A[i]);
		
		analyze_double(A[i]);

		printf("Offset: %ld bytes\n",(char*)&A[i] - (char*)A);

		printf("\n");
	}	

	printf("\nMemory dump of array:\n");
	
	dump_memory(A, sizeof(A));

	return EXIT_SUCCESS;


}

	
