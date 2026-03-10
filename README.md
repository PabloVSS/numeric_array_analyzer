# Numeric Array Memory Analyzer

Esse projeto foi inicialmente desenvolvido com base no livro *Modern C*, com o intuito de demonstrar como o C trabalha com a programação imperativa, isto é, você descreve o que o sistema precisa fazer passo a passo.
Contudo, como estou estudando arquitetura de sistemas e memória, resolvi aprofundar esse projeto para torná-lo mais consistente para o meu portfólio.

O programa vai inspecionar:

	-	O endereço da memória dos elementos do array;
	- 	O valor que foi definido;
	-	O quadrado desse número;
	-	O sinal na memoria;
	-	Campos da representação IEEE-754 (sinal, expoente e mantissa);
	- 	Offset da Memória;
	-	Dump bruto da memória
	

O objetivo é demonstrar como os valores númericos de alto nível são representados e organizados na memória do computador, conectando conceitos de programação em C e arquitetura de sistemas.

## A Estrtura do projeto ficou da Seguinte forma

```
floating-point-memory-lab
│
├── src
│   ├── analyzer.c
│   ├── ieee754.c
│   ├── memory_dump.c
│
├── include
│   ├── ieee754.h
│   ├── memory_dump.h
│
├── asm
│   └── analyzer.s
│
├── Makefile
│
└── README.md
```

Na pasta `src` estão os códigos principais do programa, incluindo o código central e os módulos responsáveis pelas análises.
Na pasta `include` estão os arquivos de cabeçalho.
Também foi criado um `Makefile` para facilitar a compilação do projeto.
Na pasta asm foi criado para armazenar os arquivos assembly gerados pelo compilador.
Isso facilita a organização do projeto e deixa explícito que existe uma análise de baixo nível do código.


### Código Analyzer

Esse é o código central, ele foi descrito da seguinte forma:


```C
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


```

Como eu disse, é um código mais simples, com o intuito de demonstrar como funciona um código em C de forma imperativa.
Porém acrescentei o IEEE754 e o memory dump para demonstrar como funciona esse processo na memória utilizando a linguagem C.

Esse código vai fazer as seguintes análises:

	-	Ele vai cácular o quadrado dos valores que estão no array;
	-	Ele vai identificar o endereço de memória que foi guardada a informação;
	-	Ele vai analisar os campos de representação do IEEE754 do ponto flutuante;
	-	E o Offset em relação ao endereço e a base de array.

### Saída do código

O código terá a seguinte saída:

Base address of array A: 0x7ffd9c738d40

```
Index: 0
Address: 0x7ffd9c738d40
Value: 9
Square: 81
Sign: 0
Exponent: 1026
mantissa: 562949953421312
Offset: 0 bytes

Index: 1
Address: 0x7ffd9c738d48
Value: 2.9
Square: 8.41
Sign: 0
Exponent: 1024
mantissa: 2026619832316723
Offset: 8 bytes

Index: 2
Address: 0x7ffd9c738d50
Value: 0
Square: 0
Sign: 0
Exponent: 0
mantissa: 0
Offset: 16 bytes

Index: 3
Address: 0x7ffd9c738d58
Value: 7e-05
Square: 4.9e-09
Sign: 0
Exponent: 1009
mantissa: 661488713268178
Offset: 24 bytes

Index: 4
Address: 0x7ffd9c738d60
Value: 3e+25
Square: 9e+50
Sign: 0
Exponent: 1107
mantissa: 2481319682245593
Offset: 32 bytes


Memory dump of array:
00 00 00 00 00 00 22 40 
33 33 33 33 33 33 07 40 
00 00 00 00 00 00 00 00 
d2 fb c6 d7 9e 59 12 3f 
d9 03 3c 42 bf d0 38 45 

```

## organização do Array na memória

Em C, arrays são armazenados em regiões contíguas de memória. Cada elemento ocupa um espaço fixo de bytes.

Nesse caso:

```sizeof(double) = 8 bytes```

Portanto o layout fica assim:

Índice 0 → base + 0
Índice 1 → base + 8
Índice 2 → base + 16
Índice 3 → base + 24
Índice 4 → base + 32

Isso corresponde extamente aos offset de saídas, como esta mostrando acima na parte de saída do código. Esse comportamento ocorre porque arrays em C são armazenados de forma contígua na memória.
Isso permite que o compilador acesse os elementos usando aritmética de ponteiros.

```C 
 A[i] == *(A + i)
 ```

### Representação IEEE754

Essa representação é a forma que os valores double são armazenados em C, seguindo o padrão IEEE754:

```| sinal (1 bit) | expoente (11 bits) | mantissa (52 bits) | ```

Como pode ser notado o sinal se for:

 1 - número é negativo
 0 - número positivo

Nesse exemplo acima os valores são positivos.

O Expoente controla a escala dos númericos

E a mantissa Representação a precisão dos números.

#### Calculo da IEEE754

O calculo que é relizado para mostrar o valor é:

```(-1)^sign × 1.mantissa × 2^(exponent - 1023)```

O programa extrai esse campos diretamente da memória usando operações de manipulação de bits.

### Dump de memoria

```
Memory dump of array:

00 00 00 00 00 00 22 40 
33 33 33 33 33 33 07 40 
00 00 00 00 00 00 00 00 
d2 fb c6 d7 9e 59 12 3f 
d9 03 3c 42 bf d0 38 45
```

Esses são os bytes armazenados na memória.

Cada grupo de 8 bytes representa um valor double.

Dessa forma observamos como os números são realmente armazenados na memória.

## Análise do Arquivos convertido de C para Assembly

### Estrutura Inicial 

``` Assembly
.file	"analyzer.c"
	.text
	.section	.rodata
```
Nessa seção inicial:

.file mostra qual o arquivo fonte

.text define a seção de código executável

.rodata armazena dados somente leitura (strings)

Exemplos:

``` Assembly
.LC4:
	.string	"Base address of array A: %p\n\n"
```
Essas são as strings utilizadas pelo printf.

### Função Principal

A função main aparece no código como:

``` Assembly
.globl	main
	.type	main, @function
main:
```

Isso indica ao linker que *main* é uma função global executavel.

### Stack Frame

Analise das linhas iniciais no main:
``` Assembly
pushq   %rbp            
movq    %rsp, %rbp      
subq    $64, %rsp       
movq    %fs:40, %rax     
movq    %rax, -8(%rbp)  
```

-	*pushq %rbp* salva o endereço da base da pilha anterior
-	*movq %rsp, %rbp* O topo atual da pilha se torna a nova base(frame pointer)
-	*subq $64, %rsp* reserva o 64 bytes na pilha para suas varáveis locais
-	*movq %fs:40, %rax pega um valor de segurança (stack canary) contra ataques
-	*movq %rax, -8(%rbp) Salva esse stack canary na pilha

O array double A[5] ocupa:

```5 × 8 bytes = 40 bytes```

O restante do espaço é usado para variáveis auxiliares e proteção de stack.

#### Inicialização do Array(Zerar e Carregar)

Como o array[2] esta vazio, o compilador preenche com zero todos os array por segurança:

``` Assembly
pxor    %xmm0, %xmm0        
movaps  %xmm0, -48(%rbp)    
movaps  %xmm0, -32(%rbp)   
movq    %xmm0, -16(%rbp)
```

-	*pxor  %xmm0, xmm0*  aqui zera o registrador de ponto flutuante
-	*movaps %xmm0, -48(%rbp)* copia os 16 bits de zero para a pilha (A[0] e A[1])
-	*movaps %xmm0, -32(%rbp)* copia mais 16 bits de zero para as pilhas (A[2] e A[3])
-	*movq %xmm0, -16(%rbp)* copia 8 bits de zero(A[4])

Depois ele move os valores e foi definido assim:

``` Assembly
movsd   .LC0(%rip), %xmm0   
movsd   %xmm0, -48(%rbp)   
```

-	*movsd .LC0(%rip), %xmm0* Carrega o valor 9.0(está no rotulo .LCO)
-	*movsd .%xmm0, -48(%rbp)* Salva em A[0]

E esse processo é repetido até preencher todos os arrays gerados.

### Aritmetica

No caso, do número aritmético, no Assembly não é utilizados os números normais que conhecemos, para isso é utilizado os número em Decimal Inteiro de 32 bits.
Por isso, os números aparecem da seguinte forma:

``` Assembly
.LC0:
	.long	0 
	.long	1075970048
	.align 8
``` 
-	*.long	0 * é a parte baixa(0 - 31 bits)
-	*.long 1075970048 * é a parte alta(32- 63 bits)

Os números acima estão em Decimal inteiro de 32 bits. 
Convertendo 1075970048 em hexadecimal terá 0x40220000,juntando com a parte baixa (0x00000000), temos 0x4022000000000000.

### Finalização

``` Assembly
movq    -8(%rbp), %rdx      
subq    %fs:40, %rdx        
je      .L5                 
call    __stack_chk_fail    
.L5:
    leave                   
    ret
``` 
-	*movq -8(%rbp), %rdx* Pega o canary stack que foi salvo anteriormente
-	*subq %fs:40, %rdx Compra com o valor original
-	*je .L5*  Se forem iguais, tudo ok
-	*call __stack_chl_fail* Se mudou algo, da erro na pilha
-	*leave* Desfaz a pilha
-	*ret* Retorna a função main                   
## Installation

## Compilação

Para compilar o projeto basta executar:


```bash
make
```

Isso irá gerar o executável: *analyzer*

Para executar: *./analyzer*


## Conceitos explorados no projeto

Esse projeto explora alguns conceitos importantes de programação de baixo nível:

- organização de arrays na memória
- aritmética de ponteiros em C
- representação de ponto flutuante IEEE754
- manipulação de bits
- inspeção de memória
- dump de memória

## Referências

- Modern C — Jens Gustedt
- Computer Systems: A Programmer's Perspective — Bryant & O'Hallaron
- IEEE Standard for Floating-Point Arithmetic (IEEE 754)