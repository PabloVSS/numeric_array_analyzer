	.file	"analyzer.c"
	.text
	.section	.rodata
.LC4:
	.string	"Base address of array A: %p\n\n"
.LC5:
	.string	"Index: %zu\n"
.LC6:
	.string	"Address: %p\n"
.LC7:
	.string	"Value: %g\n"
.LC8:
	.string	"Square: %g\n"
.LC9:
	.string	"Offset: %ld bytes\n"
.LC10:
	.string	"\nMemory dump of array:"
	.text
	.globl	main
	.type	main, @function
main:
.LFB6:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$64, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	pxor	%xmm0, %xmm0
	movaps	%xmm0, -48(%rbp)
	movaps	%xmm0, -32(%rbp)
	movq	%xmm0, -16(%rbp)
	movsd	.LC0(%rip), %xmm0
	movsd	%xmm0, -48(%rbp)
	movsd	.LC1(%rip), %xmm0
	movsd	%xmm0, -40(%rbp)
	movsd	.LC2(%rip), %xmm0
	movsd	%xmm0, -24(%rbp)
	movsd	.LC3(%rip), %xmm0
	movsd	%xmm0, -16(%rbp)
	leaq	-48(%rbp), %rax
	leaq	.LC4(%rip), %rdx
	movq	%rax, %rsi
	movq	%rdx, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	$0, -56(%rbp)
	jmp	.L2
.L3:
	movq	-56(%rbp), %rax
	leaq	.LC5(%rip), %rdx
	movq	%rax, %rsi
	movq	%rdx, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-48(%rbp), %rax
	movq	-56(%rbp), %rdx
	salq	$3, %rdx
	addq	%rax, %rdx
	leaq	.LC6(%rip), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-56(%rbp), %rax
	movq	-48(%rbp,%rax,8), %rax
	leaq	.LC7(%rip), %rdx
	movq	%rax, %xmm0
	movq	%rdx, %rdi
	movl	$1, %eax
	call	printf@PLT
	movq	-56(%rbp), %rax
	movsd	-48(%rbp,%rax,8), %xmm1
	movq	-56(%rbp), %rax
	movsd	-48(%rbp,%rax,8), %xmm0
	mulsd	%xmm0, %xmm1
	movq	%xmm1, %rax
	leaq	.LC8(%rip), %rdx
	movq	%rax, %xmm0
	movq	%rdx, %rdi
	movl	$1, %eax
	call	printf@PLT
	movq	-56(%rbp), %rax
	movq	-48(%rbp,%rax,8), %rax
	movq	%rax, %xmm0
	call	analyze_double@PLT
	leaq	-48(%rbp), %rax
	movq	-56(%rbp), %rdx
	salq	$3, %rdx
	addq	%rax, %rdx
	leaq	-48(%rbp), %rax
	subq	%rax, %rdx
	leaq	.LC9(%rip), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$10, %edi
	call	putchar@PLT
	addq	$1, -56(%rbp)
.L2:
	cmpq	$4, -56(%rbp)
	jbe	.L3
	leaq	.LC10(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	leaq	-48(%rbp), %rax
	movl	$40, %esi
	movq	%rax, %rdi
	call	dump_memory@PLT
	movl	$0, %eax
	movq	-8(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L5
	call	__stack_chk_fail@PLT
.L5:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.section	.rodata
	.align 8
.LC0:
	.long	0
	.long	1075970048
	.align 8
.LC1:
	.long	858993459
	.long	1074213683
	.align 8
.LC2:
	.long	-674825262
	.long	1058167198
	.align 8
.LC3:
	.long	1111229401
	.long	1161351359
	.ident	"GCC: (GNU) 15.2.1 20260209"
	.section	.note.GNU-stack,"",@progbits
