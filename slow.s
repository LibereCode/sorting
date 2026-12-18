	.file	"main.c"
	.text
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC0:
	.base64	"G1syS/OwkpMgYnl0ZVswLGxlbi8yLGxlbi0xXSA9PSAlZCwlZCwlZAobW0ENAA=="
	.text
	.p2align 4
	.globl	bubble_sort
	.type	bubble_sort, @function
bubble_sort:
.LFB23:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	cmpl	$1, %esi
	jle	.L2
	movq	%r13, -16(%rbp)
	movq	%rbx, -32(%rbp)
	.cfi_offset 13, -32
	.cfi_offset 3, -48
	movq	%rdi, %rbx
	movl	%esi, %edi
	sarl	%esi
	movq	%r12, -24(%rbp)
	.cfi_offset 12, -40
	leaq	-4(%rbx,%rdi,4), %r12
	movq	%r14, -8(%rbp)
	.cfi_offset 14, -24
	leaq	(%rbx,%rsi,4), %r14
	.p2align 4
	.p2align 3
.L3:
	movl	$1, %eax
	movl	$1, %r13d
	.p2align 6
	.p2align 4
	.p2align 3
.L5:
	movl	-4(%rbx,%rax,4), %ecx
	movl	(%rbx,%rax,4), %edx
	cmpl	%edx, %ecx
	jle	.L4
	movd	%edx, %xmm0
	movd	%ecx, %xmm1
	movl	%eax, %r13d
	punpckldq	%xmm1, %xmm0
	movq	%xmm0, -4(%rbx,%rax,4)
.L4:
	addq	$1, %rax
	cmpq	%rax, %rdi
	jne	.L5
	movl	(%r14), %ecx
	movl	(%rbx), %edx
	xorl	%eax, %eax
	leaq	.LC0(%rip), %rsi
	movl	(%r12), %r8d
	movl	$2, %edi
	call	__printf_chk@PLT
	cmpl	$1, %r13d
	je	.L11
	movl	%r13d, %edi
	jmp	.L3
	.p2align 4,,10
	.p2align 3
.L11:
	movq	-32(%rbp), %rbx
	.cfi_restore 3
	movq	-24(%rbp), %r12
	.cfi_restore 12
	movq	-16(%rbp), %r13
	.cfi_restore 13
	movq	-8(%rbp), %r14
	.cfi_restore 14
.L2:
	movq	stdout@GOTPCREL(%rip), %rax
	movl	$10, %edi
	movq	(%rax), %rsi
	leave
	.cfi_def_cfa 7, 8
	jmp	putc@PLT
	.cfi_endproc
.LFE23:
	.size	bubble_sort, .-bubble_sort
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC6:
	.string	"Sorted %d items in %.2f ms\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB24:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	leaq	-131072(%rsp), %r11
.LPSRL0:
	subq	$4096, %rsp
	orb	$0, (%rsp)
	cmpq	%r11, %rsp
	jne	.LPSRL0
	subq	$48, %rsp
	pcmpeqd	%xmm3, %xmm3
	movl	$4, %ecx
	movdqa	.LC1(%rip), %xmm0
	movd	%ecx, %xmm2
	psrld	$17, %xmm3
	pshufd	$0, %xmm2, %xmm2
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	leaq	-131088(%rbp), %rax
	leaq	-16(%rbp), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L14:
	movdqa	%xmm3, %xmm1
	addq	$16, %rax
	psubd	%xmm0, %xmm1
	paddd	%xmm2, %xmm0
	movaps	%xmm1, -16(%rax)
	cmpq	%rax, %rdx
	jne	.L14
	leaq	-131120(%rbp), %rsi
	movl	$1, %edi
	call	clock_gettime@PLT
	movl	$32768, %esi
	leaq	-131088(%rbp), %rdi
	call	bubble_sort@PLT
	leaq	-131104(%rbp), %rsi
	movl	$1, %edi
	call	clock_gettime@PLT
	movq	-131104(%rbp), %rax
	pxor	%xmm0, %xmm0
	subq	-131120(%rbp), %rax
	cvtsi2sdq	%rax, %xmm0
	pxor	%xmm1, %xmm1
	movq	-131096(%rbp), %rax
	subq	-131112(%rbp), %rax
	cvtsi2sdq	%rax, %xmm1
	mulsd	.LC4(%rip), %xmm0
	divsd	.LC5(%rip), %xmm1
	movl	$32768, %edx
	leaq	.LC6(%rip), %rsi
	movl	$2, %edi
	movl	$1, %eax
	addsd	%xmm1, %xmm0
	call	__printf_chk@PLT
	movq	-8(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L18
	leave
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	xorl	%eax, %eax
	ret
.L18:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE24:
	.size	main, .-main
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC1:
	.long	0
	.long	1
	.long	2
	.long	3
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC4:
	.long	0
	.long	1083129856
	.align 8
.LC5:
	.long	0
	.long	1093567616
	.ident	"GCC: (GNU) 16.2.0"
	.section	.note.GNU-stack,"",@progbits
