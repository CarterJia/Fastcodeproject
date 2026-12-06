	.file	"conv.c"
	.intel_syntax noprefix
	.text
	.p2align 4,,15
	.globl	conv2d_f32s1
	.type	conv2d_f32s1, @function
conv2d_f32s1:
.LFB5162:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r15
	push	r14
	push	r13
	push	r12
	push	rbx
	and	rsp, -32
	sub	rsp, 232
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	mov	QWORD PTR [rsp-112], rsi
	mov	QWORD PTR [rsp+184], rdx
	mov	ecx, DWORD PTR [rbp+64]
	mov	eax, DWORD PTR [rbp+24]
	test	ecx, ecx
	jle	.L26
	mov	ebx, eax
	imul	ebx, r8d
	imul	eax, DWORD PTR [rbp+56]
	mov	r13d, DWORD PTR [rbp+16]
	imul	ebx, DWORD PTR [rbp+32]
	mov	r11d, eax
	imul	r13d, eax
	mov	eax, DWORD PTR [rbp+56]
	imul	ebx, DWORD PTR [rbp+56]
	imul	eax, r9d
	mov	r14d, DWORD PTR [rbp+56]
	mov	rcx, rdi
	movsx	rdx, eax
	add	eax, DWORD PTR [rbp+56]
	movsx	rdi, eax
	movsx	rbx, ebx
	add	eax, DWORD PTR [rbp+56]
	movsx	rsi, r13d
	add	rsi, rbx
	movsx	r15, eax
	imul	r14d, DWORD PTR [rbp+64]
	add	eax, DWORD PTR [rbp+56]
	lea	r12, [rsi+rdx]
	lea	r10, [rsi+rdi]
	mov	QWORD PTR [rsp+192], r15
	add	rsi, r15
	movsx	r15, eax
	add	eax, DWORD PTR [rbp+56]
	mov	QWORD PTR [rsp+208], r15
	movsx	r15, eax
	mov	QWORD PTR [rsp+216], r15
	add	eax, DWORD PTR [rbp+56]
	movsx	r15, r14d
	mov	QWORD PTR [rsp+224], rsi
	mov	QWORD PTR [rsp+168], r15
	mov	rsi, r15
	movsx	r15, eax
	mov	QWORD PTR [rsp+200], r15
	add	eax, DWORD PTR [rbp+56]
	lea	r15d, [rsi+rsi]
	add	esi, r15d
	cdqe
	add	r13d, r11d
	mov	QWORD PTR [rsp+136], rax
	movsx	rax, esi
	mov	QWORD PTR [rsp+112], rax
	movsx	rax, r13d
	add	rax, rbx
	movsx	r14, r15d
	mov	QWORD PTR [rsp+160], r14
	lea	r14, [rdx+rax]
	mov	QWORD PTR [rsp+104], r14
	lea	r14, [rdi+rax]
	mov	QWORD PTR [rsp+96], r14
	mov	r14, QWORD PTR [rsp+192]
	lea	r15, [rcx+4]
	add	rax, r14
	mov	QWORD PTR [rsp+88], rax
	lea	eax, [rsi+rsi]
	cdqe
	mov	QWORD PTR [rsp+80], rax
	lea	eax, [r11+r13]
	cdqe
	lea	r11, [rax+rbx]
	lea	rbx, [rdx+r11]
	mov	QWORD PTR [rsp+72], rbx
	mov	QWORD PTR [rsp-64], r11
	lea	rbx, [rdi+r11]
	mov	r11d, DWORD PTR [rbp+40]
	mov	QWORD PTR [rsp-48], rbx
	imul	r11d, DWORD PTR [rbp+48]
	mov	rbx, r14
	mov	eax, r11d
	imul	eax, r8d
	imul	eax, DWORD PTR [rbp+64]
	mov	r8d, DWORD PTR [rbp+40]
	imul	r9d, DWORD PTR [rbp+64]
	imul	r8d, DWORD PTR [rbp+16]
	movsx	rsi, eax
	mov	eax, DWORD PTR [rbp+64]
	mov	r11d, DWORD PTR [rbp+64]
	imul	eax, r8d
	mov	r8d, DWORD PTR [rbp+64]
	mov	DWORD PTR [rsp+144], r9d
	cdqe
	add	rax, rsi
	mov	QWORD PTR [rsp+152], rax
	mov	eax, r9d
	add	eax, DWORD PTR [rbp+64]
	add	r11d, eax
	add	r8d, r11d
	mov	DWORD PTR [rsp-84], r8d
	mov	r8d, DWORD PTR [rbp+64]
	mov	DWORD PTR [rsp-76], eax
	lea	eax, [r8-1]
	shr	eax, 4
	inc	rax
	mov	r8, rax
	sal	r8, 6
	mov	QWORD PTR [rsp+176], r8
	lea	r8, [rcx+r12*4]
	movsx	rax, DWORD PTR [rbp+64]
	mov	QWORD PTR [rsp+56], r8
	mov	r8d, DWORD PTR [rbp+56]
	sal	rax, 2
	dec	r8d
	mov	r9, QWORD PTR [rsp+208]
	mov	DWORD PTR [rsp-80], r11d
	mov	r11, r8
	add	r8, r12
	lea	r8, [r15+r8*4]
	mov	QWORD PTR [rsp+64], r8
	mov	r13, r9
	mov	r8, rdi
	sub	r8, rdx
	sub	r13, rdx
	mov	rsi, r15
	mov	r15, r8
	lea	r8, [0+r13*4]
	mov	r13, QWORD PTR [rsp+216]
	mov	QWORD PTR [rsp-72], r8
	mov	r8, r13
	sub	r8, rdx
	lea	r8, [0+r8*4]
	sub	r14, rdx
	mov	QWORD PTR [rsp+216], r8
	mov	rdx, QWORD PTR [rsp+184]
	mov	r8, QWORD PTR [rsp+168]
	mov	r12, rsi
	lea	r8, [rdx+r8*4]
	lea	rdx, [r11+r10]
	lea	rsi, [rsi+rdx*4]
	mov	QWORD PTR [rsp+128], r8
	mov	QWORD PTR [rsp+48], rsi
	lea	r8, [rcx+r10*4]
	mov	rsi, rbx
	mov	r10, r9
	sub	rbx, rdi
	sub	r10, rdi
	mov	QWORD PTR [rsp+40], r8
	mov	r8, r11
	lea	r11, [0+rbx*4]
	mov	QWORD PTR [rsp-104], r11
	mov	r11, r10
	mov	r10, r13
	mov	rbx, r13
	sub	r10, rdi
	mov	r13, QWORD PTR [rsp+200]
	sal	r10, 2
	mov	QWORD PTR [rsp-96], r10
	mov	r10, r13
	sub	r10, rdi
	mov	rdx, QWORD PTR [rsp+184]
	mov	rdi, QWORD PTR [rsp+160]
	mov	r9, r10
	mov	r10, QWORD PTR [rsp+224]
	lea	rdi, [rdx+rdi*4]
	mov	QWORD PTR [rsp+120], rdi
	lea	rdi, [rcx+r10*4]
	add	r10, r8
	mov	QWORD PTR [rsp+24], rdi
	lea	rdi, [r12+r10*4]
	mov	QWORD PTR [rsp+32], rdi
	mov	rdi, QWORD PTR [rsp+208]
	mov	r10, r13
	sub	rdi, rsi
	mov	QWORD PTR [rsp+224], r8
	sub	r10, rsi
	mov	r8, rdi
	mov	rdi, rbx
	mov	rbx, QWORD PTR [rsp+136]
	lea	r13, [0+r10*4]
	mov	rdx, QWORD PTR [rsp+184]
	mov	r10, QWORD PTR [rsp+112]
	sub	rbx, rsi
	sub	rdi, rsi
	lea	rsi, [0+rbx*4]
	lea	rbx, [rdx+r10*4]
	mov	rdx, QWORD PTR [rsp+104]
	mov	QWORD PTR [rsp+208], r13
	mov	r13, rdx
	add	r13, QWORD PTR [rsp+224]
	mov	QWORD PTR [rsp+112], rbx
	lea	rbx, [rcx+rdx*4]
	mov	QWORD PTR [rsp+200], r12
	mov	QWORD PTR [rsp+8], rbx
	lea	rbx, [r12+r13*4]
	mov	r12, QWORD PTR [rsp+168]
	mov	r13, QWORD PTR [rsp+96]
	add	r12, r10
	mov	rdx, r12
	mov	r12, QWORD PTR [rsp+184]
	mov	QWORD PTR [rsp+16], rbx
	lea	rbx, [r12+rdx*4]
	mov	QWORD PTR [rsp+104], rbx
	mov	r12, QWORD PTR [rsp+200]
	lea	rbx, [rcx+r13*4]
	mov	rdx, r10
	mov	r10, QWORD PTR [rsp+160]
	add	r13, QWORD PTR [rsp+224]
	mov	QWORD PTR [rsp-8], rbx
	mov	rbx, QWORD PTR [rsp+184]
	add	rdx, r10
	lea	r13, [r12+r13*4]
	mov	QWORD PTR [rsp], r13
	mov	r12, QWORD PTR [rsp+224]
	lea	r13, [rbx+rdx*4]
	mov	rdx, QWORD PTR [rsp+88]
	mov	QWORD PTR [rsp+96], r13
	add	r12, rdx
	lea	r13, [rcx+rdx*4]
	mov	rdx, r12
	mov	r12, QWORD PTR [rsp+200]
	mov	QWORD PTR [rsp-24], r13
	lea	r13, [r12+rdx*4]
	mov	QWORD PTR [rsp-16], r13
	mov	r13, QWORD PTR [rsp+80]
	mov	rdx, QWORD PTR [rsp+72]
	lea	rbx, [rbx+r13*4]
	mov	QWORD PTR [rsp+88], rbx
	lea	rbx, [rcx+rdx*4]
	mov	QWORD PTR [rsp-40], rbx
	mov	rbx, QWORD PTR [rsp+224]
	add	r10, r13
	add	rbx, rdx
	lea	rbx, [r12+rbx*4]
	mov	r12, QWORD PTR [rsp+168]
	mov	QWORD PTR [rsp-32], rbx
	add	r12, r13
	mov	rdx, r12
	mov	r12, QWORD PTR [rsp+184]
	sal	r15, 2
	lea	rbx, [r12+rdx*4]
	mov	QWORD PTR [rsp+80], rbx
	mov	rbx, QWORD PTR [rsp-48]
	mov	r12, QWORD PTR [rsp+200]
	lea	rdx, [rcx+rbx*4]
	mov	QWORD PTR [rsp-56], rdx
	mov	rdx, QWORD PTR [rsp+224]
	sal	r14, 2
	add	rdx, rbx
	lea	rbx, [r12+rdx*4]
	mov	r12, QWORD PTR [rsp+184]
	mov	rdx, QWORD PTR [rsp+192]
	mov	QWORD PTR [rsp-48], rbx
	sal	r11, 2
	lea	rbx, [r12+r10*4]
	sal	r9, 2
	sal	r8, 2
	sal	rdi, 2
	add	rdx, QWORD PTR [rsp-64]
	mov	r12, QWORD PTR [rsp+152]
	mov	QWORD PTR [rsp+72], rbx
	lea	rbx, [rcx+rdx*4]
	movsx	rdx, DWORD PTR [rsp+144]
	mov	r10, QWORD PTR [rsp-112]
	add	rdx, r12
	mov	QWORD PTR [rsp-64], rbx
	lea	rbx, [r10+rdx*4]
	movsx	rdx, DWORD PTR [rsp-76]
	mov	QWORD PTR [rsp+136], rbx
	add	rdx, r12
	lea	rbx, [r10+rdx*4]
	movsx	rdx, DWORD PTR [rsp-80]
	mov	QWORD PTR [rsp+144], rbx
	add	rdx, r12
	lea	rbx, [r10+rdx*4]
	movsx	rdx, DWORD PTR [rsp-84]
	mov	QWORD PTR [rsp+152], rbx
	mov	rcx, rdx
	add	ecx, DWORD PTR [rbp+64]
	add	rdx, r12
	lea	rbx, [r10+rdx*4]
	movsx	rdx, ecx
	add	rdx, r12
	mov	QWORD PTR [rsp+160], rbx
	lea	rbx, [r10+rdx*4]
	mov	QWORD PTR [rsp+168], rbx
	mov	QWORD PTR [rsp+224], 0
	mov	r13, QWORD PTR [rsp-72]
	mov	r10, QWORD PTR [rsp-96]
	mov	rbx, QWORD PTR [rsp-104]
	.p2align 4,,10
	.p2align 3
.L13:
	mov	edx, DWORD PTR [rbp+56]
	test	edx, edx
	jle	.L15
	mov	rcx, QWORD PTR [rsp+184]
	vxorps	xmm0, xmm0, xmm0
	mov	QWORD PTR [rsp+200], r9
	mov	rdx, QWORD PTR [rsp+56]
	mov	r12, QWORD PTR [rsp+216]
	mov	r9, QWORD PTR [rsp+64]
	add	rcx, QWORD PTR [rsp+224]
	vmovaps	ymm1, ymm0
	vmovaps	ymm2, ymm0
	vmovaps	ymm3, ymm0
	vmovaps	ymm4, ymm0
	vmovaps	ymm5, ymm0
	vmovaps	ymm6, ymm0
	vmovaps	ymm7, ymm0
	vmovaps	ymm8, ymm0
	vmovaps	ymm9, ymm0
	.p2align 4,,10
	.p2align 3
.L4:
	vmovups	ymm11, YMMWORD PTR [rcx]
	vmovups	ymm10, YMMWORD PTR [rcx+32]
	vbroadcastss	ymm12, DWORD PTR [rdx]
	add	rcx, rax
	vfmadd231ps	ymm9, ymm11, ymm12
	vfmadd231ps	ymm8, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r15+rdx]
	vfmadd231ps	ymm7, ymm11, ymm12
	vfmadd231ps	ymm6, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r14+rdx]
	vfmadd231ps	ymm5, ymm11, ymm12
	vfmadd231ps	ymm4, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r13+0+rdx]
	vfmadd231ps	ymm3, ymm11, ymm12
	vfmadd231ps	ymm2, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r12+rdx]
	add	rdx, 4
	vfmadd231ps	ymm1, ymm11, ymm12
	vfmadd231ps	ymm0, ymm10, ymm12
	cmp	r9, rdx
	jne	.L4
	mov	rcx, QWORD PTR [rsp+128]
	mov	r9, QWORD PTR [rsp+200]
	mov	rdx, QWORD PTR [rsp+40]
	mov	r12, QWORD PTR [rsp+48]
	add	rcx, QWORD PTR [rsp+224]
	.p2align 4,,10
	.p2align 3
.L5:
	vmovups	ymm11, YMMWORD PTR [rcx]
	vmovups	ymm10, YMMWORD PTR [rcx+32]
	vbroadcastss	ymm12, DWORD PTR [rdx]
	add	rcx, rax
	vfmadd231ps	ymm9, ymm11, ymm12
	vfmadd231ps	ymm8, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [rbx+rdx]
	vfmadd231ps	ymm7, ymm11, ymm12
	vfmadd231ps	ymm6, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r11+rdx]
	vfmadd231ps	ymm5, ymm11, ymm12
	vfmadd231ps	ymm4, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r10+rdx]
	vfmadd231ps	ymm3, ymm11, ymm12
	vfmadd231ps	ymm2, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r9+rdx]
	add	rdx, 4
	vfmadd231ps	ymm1, ymm11, ymm12
	vfmadd231ps	ymm0, ymm10, ymm12
	cmp	r12, rdx
	jne	.L5
	mov	rcx, QWORD PTR [rsp+120]
	mov	QWORD PTR [rsp+200], r13
	mov	rdx, QWORD PTR [rsp+24]
	mov	r12, QWORD PTR [rsp+32]
	mov	r13, QWORD PTR [rsp+208]
	add	rcx, QWORD PTR [rsp+224]
	.p2align 4,,10
	.p2align 3
.L6:
	vmovups	ymm11, YMMWORD PTR [rcx]
	vmovups	ymm10, YMMWORD PTR [rcx+32]
	vbroadcastss	ymm12, DWORD PTR [rdx]
	add	rcx, rax
	vfmadd231ps	ymm9, ymm11, ymm12
	vfmadd231ps	ymm8, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r8+rdx]
	vfmadd231ps	ymm7, ymm11, ymm12
	vfmadd231ps	ymm6, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [rdi+rdx]
	vfmadd231ps	ymm5, ymm11, ymm12
	vfmadd231ps	ymm4, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r13+0+rdx]
	vfmadd231ps	ymm3, ymm11, ymm12
	vfmadd231ps	ymm2, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [rsi+rdx]
	add	rdx, 4
	vfmadd231ps	ymm1, ymm11, ymm12
	vfmadd231ps	ymm0, ymm10, ymm12
	cmp	r12, rdx
	jne	.L6
	mov	rcx, QWORD PTR [rsp+112]
	mov	r13, QWORD PTR [rsp+200]
	mov	rdx, QWORD PTR [rsp+8]
	mov	QWORD PTR [rsp+200], r9
	mov	r12, QWORD PTR [rsp+216]
	mov	r9, QWORD PTR [rsp+16]
	add	rcx, QWORD PTR [rsp+224]
	.p2align 4,,10
	.p2align 3
.L7:
	vmovups	ymm11, YMMWORD PTR [rcx]
	vmovups	ymm10, YMMWORD PTR [rcx+32]
	vbroadcastss	ymm12, DWORD PTR [rdx]
	add	rcx, rax
	vfmadd231ps	ymm9, ymm11, ymm12
	vfmadd231ps	ymm8, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r15+rdx]
	vfmadd231ps	ymm7, ymm11, ymm12
	vfmadd231ps	ymm6, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r14+rdx]
	vfmadd231ps	ymm5, ymm11, ymm12
	vfmadd231ps	ymm4, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r13+0+rdx]
	vfmadd231ps	ymm3, ymm11, ymm12
	vfmadd231ps	ymm2, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r12+rdx]
	add	rdx, 4
	vfmadd231ps	ymm1, ymm11, ymm12
	vfmadd231ps	ymm0, ymm10, ymm12
	cmp	r9, rdx
	jne	.L7
	mov	rcx, QWORD PTR [rsp+104]
	mov	r9, QWORD PTR [rsp+200]
	mov	rdx, QWORD PTR [rsp-8]
	mov	r12, QWORD PTR [rsp]
	add	rcx, QWORD PTR [rsp+224]
	.p2align 4,,10
	.p2align 3
.L8:
	vmovups	ymm11, YMMWORD PTR [rcx]
	vmovups	ymm10, YMMWORD PTR [rcx+32]
	vbroadcastss	ymm12, DWORD PTR [rdx]
	add	rcx, rax
	vfmadd231ps	ymm9, ymm11, ymm12
	vfmadd231ps	ymm8, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [rbx+rdx]
	vfmadd231ps	ymm7, ymm11, ymm12
	vfmadd231ps	ymm6, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r11+rdx]
	vfmadd231ps	ymm5, ymm11, ymm12
	vfmadd231ps	ymm4, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r10+rdx]
	vfmadd231ps	ymm3, ymm11, ymm12
	vfmadd231ps	ymm2, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r9+rdx]
	add	rdx, 4
	vfmadd231ps	ymm1, ymm11, ymm12
	vfmadd231ps	ymm0, ymm10, ymm12
	cmp	r12, rdx
	jne	.L8
	mov	rcx, QWORD PTR [rsp+96]
	mov	QWORD PTR [rsp+200], r13
	mov	rdx, QWORD PTR [rsp-24]
	mov	r12, QWORD PTR [rsp+208]
	mov	r13, QWORD PTR [rsp-16]
	add	rcx, QWORD PTR [rsp+224]
	.p2align 4,,10
	.p2align 3
.L9:
	vmovups	ymm11, YMMWORD PTR [rcx]
	vmovups	ymm10, YMMWORD PTR [rcx+32]
	vbroadcastss	ymm12, DWORD PTR [rdx]
	add	rcx, rax
	vfmadd231ps	ymm9, ymm11, ymm12
	vfmadd231ps	ymm8, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r8+rdx]
	vfmadd231ps	ymm7, ymm11, ymm12
	vfmadd231ps	ymm6, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [rdi+rdx]
	vfmadd231ps	ymm5, ymm11, ymm12
	vfmadd231ps	ymm4, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r12+rdx]
	vfmadd231ps	ymm3, ymm11, ymm12
	vfmadd231ps	ymm2, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [rsi+rdx]
	add	rdx, 4
	vfmadd231ps	ymm1, ymm11, ymm12
	vfmadd231ps	ymm0, ymm10, ymm12
	cmp	r13, rdx
	jne	.L9
	mov	rcx, QWORD PTR [rsp+88]
	mov	r13, QWORD PTR [rsp+200]
	mov	rdx, QWORD PTR [rsp-40]
	mov	QWORD PTR [rsp+200], r9
	mov	r12, QWORD PTR [rsp+216]
	mov	r9, QWORD PTR [rsp-32]
	add	rcx, QWORD PTR [rsp+224]
	.p2align 4,,10
	.p2align 3
.L10:
	vmovups	ymm11, YMMWORD PTR [rcx]
	vmovups	ymm10, YMMWORD PTR [rcx+32]
	vbroadcastss	ymm12, DWORD PTR [rdx]
	add	rcx, rax
	vfmadd231ps	ymm9, ymm11, ymm12
	vfmadd231ps	ymm8, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r15+rdx]
	vfmadd231ps	ymm7, ymm11, ymm12
	vfmadd231ps	ymm6, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r14+rdx]
	vfmadd231ps	ymm5, ymm11, ymm12
	vfmadd231ps	ymm4, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r13+0+rdx]
	vfmadd231ps	ymm3, ymm11, ymm12
	vfmadd231ps	ymm2, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r12+rdx]
	add	rdx, 4
	vfmadd231ps	ymm1, ymm11, ymm12
	vfmadd231ps	ymm0, ymm10, ymm12
	cmp	r9, rdx
	jne	.L10
	mov	rcx, QWORD PTR [rsp+80]
	mov	r9, QWORD PTR [rsp+200]
	mov	rdx, QWORD PTR [rsp-56]
	mov	r12, QWORD PTR [rsp-48]
	add	rcx, QWORD PTR [rsp+224]
	.p2align 4,,10
	.p2align 3
.L11:
	vmovups	ymm11, YMMWORD PTR [rcx]
	vmovups	ymm10, YMMWORD PTR [rcx+32]
	vbroadcastss	ymm12, DWORD PTR [rdx]
	add	rcx, rax
	vfmadd231ps	ymm9, ymm11, ymm12
	vfmadd231ps	ymm8, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [rbx+rdx]
	vfmadd231ps	ymm7, ymm11, ymm12
	vfmadd231ps	ymm6, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r11+rdx]
	vfmadd231ps	ymm5, ymm11, ymm12
	vfmadd231ps	ymm4, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r10+rdx]
	vfmadd231ps	ymm3, ymm11, ymm12
	vfmadd231ps	ymm2, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r9+rdx]
	add	rdx, 4
	vfmadd231ps	ymm1, ymm11, ymm12
	vfmadd231ps	ymm0, ymm10, ymm12
	cmp	r12, rdx
	jne	.L11
	mov	rcx, QWORD PTR [rsp+72]
	mov	QWORD PTR [rsp+200], r13
	mov	QWORD PTR [rsp+192], r14
	mov	rdx, QWORD PTR [rsp-64]
	mov	r13, QWORD PTR [rsp+208]
	mov	r14d, DWORD PTR [rbp+56]
	add	rcx, QWORD PTR [rsp+224]
	xor	r12d, r12d
	.p2align 4,,10
	.p2align 3
.L12:
	vmovups	ymm11, YMMWORD PTR [rcx]
	vmovups	ymm10, YMMWORD PTR [rcx+32]
	vbroadcastss	ymm12, DWORD PTR [rdx]
	inc	r12d
	vfmadd231ps	ymm9, ymm11, ymm12
	vfmadd231ps	ymm8, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r8+rdx]
	add	rcx, rax
	vfmadd231ps	ymm7, ymm11, ymm12
	vfmadd231ps	ymm6, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [rdi+rdx]
	vfmadd231ps	ymm5, ymm11, ymm12
	vfmadd231ps	ymm4, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [r13+0+rdx]
	vfmadd231ps	ymm3, ymm11, ymm12
	vfmadd231ps	ymm2, ymm10, ymm12
	vbroadcastss	ymm12, DWORD PTR [rsi+rdx]
	add	rdx, 4
	vfmadd231ps	ymm1, ymm11, ymm12
	vfmadd231ps	ymm0, ymm10, ymm12
	cmp	r14d, r12d
	jg	.L12
	mov	r13, QWORD PTR [rsp+200]
	mov	r14, QWORD PTR [rsp+192]
.L3:
	mov	rcx, QWORD PTR [rsp+224]
	mov	rdx, QWORD PTR [rsp+136]
	vmovups	YMMWORD PTR [rdx+rcx], ymm9
	vmovups	YMMWORD PTR [rdx+32+rcx], ymm8
	mov	rdx, QWORD PTR [rsp+144]
	vmovups	YMMWORD PTR [rdx+rcx], ymm7
	vmovups	YMMWORD PTR [rdx+32+rcx], ymm6
	mov	rdx, QWORD PTR [rsp+152]
	vmovups	YMMWORD PTR [rdx+rcx], ymm5
	vmovups	YMMWORD PTR [rdx+32+rcx], ymm4
	mov	rdx, QWORD PTR [rsp+160]
	vmovups	YMMWORD PTR [rdx+rcx], ymm3
	vmovups	YMMWORD PTR [rdx+32+rcx], ymm2
	mov	rdx, QWORD PTR [rsp+168]
	vmovups	YMMWORD PTR [rdx+rcx], ymm1
	vmovups	YMMWORD PTR [rdx+32+rcx], ymm0
	add	rcx, 64
	mov	QWORD PTR [rsp+224], rcx
	cmp	QWORD PTR [rsp+176], rcx
	jne	.L13
	vzeroupper
.L26:
	lea	rsp, [rbp-40]
	pop	rbx
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	pop	rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L15:
	.cfi_restore_state
	vxorps	xmm0, xmm0, xmm0
	vmovaps	ymm1, ymm0
	vmovaps	ymm2, ymm0
	vmovaps	ymm3, ymm0
	vmovaps	ymm4, ymm0
	vmovaps	ymm5, ymm0
	vmovaps	ymm6, ymm0
	vmovaps	ymm7, ymm0
	vmovaps	ymm8, ymm0
	vmovaps	ymm9, ymm0
	jmp	.L3
	.cfi_endproc
.LFE5162:
	.size	conv2d_f32s1, .-conv2d_f32s1
	.p2align 4,,15
	.globl	conv2d_f32s1_packed
	.type	conv2d_f32s1_packed, @function
conv2d_f32s1_packed:
.LFB5164:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movsx	r8, r8d
	movsx	r9, r9d
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r15
	push	r14
	push	r13
	push	r12
	push	rbx
	and	rsp, -32
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	mov	QWORD PTR [rsp-32], rdx
	movsx	rax, DWORD PTR [rbp+48]
	movsx	rdx, DWORD PTR [rbp+32]
	imul	rax, r8
	imul	rdx, r8
	movsx	rcx, DWORD PTR [rbp+16]
	movsx	r8, DWORD PTR [rbp+40]
	movsx	r11, DWORD PTR [rbp+24]
	add	rdx, rcx
	add	rax, rcx
	imul	rax, r8
	imul	rdx, r11
	movsx	r10, DWORD PTR [rbp+56]
	movsx	rcx, DWORD PTR [rbp+64]
	add	rdx, r9
	lea	r8, [r10+r10*2]
	add	r9, rax
	mov	eax, DWORD PTR [rbp+64]
	lea	rbx, [0+r8*4]
	mov	QWORD PTR [rsp-8], rbx
	test	eax, eax
	jle	.L45
	sal	rcx, 2
	imul	r9, rcx
	lea	rax, [0+r10*4]
	imul	rdx, rax
	lea	rbx, [rsi+r9]
	mov	rsi, r10
	sal	rsi, 6
	mov	QWORD PTR [rsp-64], rsi
	mov	esi, DWORD PTR [rbp+56]
	lea	r15, [rbx+rcx]
	lea	r12, [r15+rcx]
	sub	esi, 8
	add	rdi, rdx
	shr	esi, 3
	lea	r13, [r12+rcx]
	mov	edx, esi
	mov	QWORD PTR [rsp-40], rdi
	lea	edi, [8+rsi*8]
	lea	rsi, [r13+0+rcx]
	imul	r11, rax
	mov	QWORD PTR [rsp-72], rsi
	mov	esi, DWORD PTR [rbp+56]
	inc	rdx
	sal	r8, 6
	mov	DWORD PTR [rsp-52], edi
	sal	rdx, 9
	lea	edi, [rsi-1]
	mov	QWORD PTR [rsp-80], r8
	mov	QWORD PTR [rsp-48], r11
	mov	QWORD PTR [rsp-88], rdx
	mov	DWORD PTR [rsp-56], edi
	mov	QWORD PTR [rsp-96], r10
	xor	ecx, ecx
	.p2align 4,,10
	.p2align 3
.L38:
	mov	edx, ecx
	sar	edx, 4
	movsx	rdx, edx
	imul	rdx, QWORD PTR [rsp-96]
	mov	rsi, QWORD PTR [rsp-32]
	mov	DWORD PTR [rsp-20], 3
	lea	rdx, [rdx+rdx*8]
	vxorps	xmm7, xmm7, xmm7
	sal	rdx, 6
	mov	r10, QWORD PTR [rsp-40]
	lea	r11, [rsi+rdx]
	vmovaps	ymm8, ymm7
	vmovaps	ymm9, ymm7
	vmovaps	ymm0, ymm7
	vmovaps	ymm1, ymm7
	vmovaps	ymm2, ymm7
	vmovaps	ymm3, ymm7
	vmovaps	ymm4, ymm7
	vmovaps	ymm5, ymm7
	vmovaps	ymm6, ymm7
.L31:
	mov	DWORD PTR [rsp-24], 3
	mov	r8, r10
	mov	rdi, r11
.L36:
	cmp	DWORD PTR [rbp+56], 7
	jle	.L40
	mov	rsi, QWORD PTR [rsp-88]
	mov	rdx, rdi
	lea	r9, [rsi+rdi]
	mov	rsi, r8
	.p2align 4,,10
	.p2align 3
.L33:
	mov	r14, QWORD PTR [rsp-8]
#APP
# 202 "../../kernels/conv.c" 1
	vmovups ymm10, YMMWORD PTR [rdx+0]
	vmovups ymm11, YMMWORD PTR [rdx+32]
	vbroadcastss ymm12, DWORD PTR [rsi+0]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax+0]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax*2+0]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+r14+0]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax*4+0]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rdx+64]
	vmovups ymm11, YMMWORD PTR [rdx+96]
	vbroadcastss ymm12, DWORD PTR [rsi+4]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax+4]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax*2+4]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+r14+4]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax*4+4]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rdx+128]
	vmovups ymm11, YMMWORD PTR [rdx+160]
	vbroadcastss ymm12, DWORD PTR [rsi+8]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax+8]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax*2+8]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+r14+8]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax*4+8]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rdx+192]
	vmovups ymm11, YMMWORD PTR [rdx+224]
	vbroadcastss ymm12, DWORD PTR [rsi+12]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax+12]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax*2+12]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+r14+12]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax*4+12]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rdx+256]
	vmovups ymm11, YMMWORD PTR [rdx+288]
	vbroadcastss ymm12, DWORD PTR [rsi+16]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax+16]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax*2+16]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+r14+16]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax*4+16]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rdx+320]
	vmovups ymm11, YMMWORD PTR [rdx+352]
	vbroadcastss ymm12, DWORD PTR [rsi+20]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax+20]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax*2+20]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+r14+20]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax*4+20]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rdx+384]
	vmovups ymm11, YMMWORD PTR [rdx+416]
	vbroadcastss ymm12, DWORD PTR [rsi+24]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax+24]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax*2+24]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+r14+24]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax*4+24]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rdx+448]
	vmovups ymm11, YMMWORD PTR [rdx+480]
	vbroadcastss ymm12, DWORD PTR [rsi+28]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax+28]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax*2+28]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+r14+28]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax*4+28]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	
# 0 "" 2
#NO_APP
	add	rdx, 512
	add	rsi, 32
	cmp	rdx, r9
	jne	.L33
	mov	r9d, DWORD PTR [rsp-52]
.L32:
	cmp	DWORD PTR [rbp+56], r9d
	jle	.L34
	movsx	r14, r9d
	mov	rdx, r14
	sal	rdx, 6
	lea	rsi, [rdx+rdi]
	mov	QWORD PTR [rsp-16], rsi
	mov	edx, DWORD PTR [rsp-56]
	lea	rsi, [r8+r14*4]
	sub	edx, r9d
	add	r14, rdx
	mov	rdx, QWORD PTR [rsp-16]
	lea	r9, [r8+4+r14*4]
	.p2align 4,,10
	.p2align 3
.L35:
	mov	r14, QWORD PTR [rsp-8]
#APP
# 407 "../../kernels/conv.c" 1
	vmovups ymm10, YMMWORD PTR [rdx+0]
	vmovups ymm11, YMMWORD PTR [rdx+32]
	vbroadcastss ymm12, DWORD PTR [rsi+0]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax+0]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax*2+0]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+r14+0]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rsi+rax*4+0]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	
# 0 "" 2
#NO_APP
	add	rsi, 4
	add	rdx, 64
	cmp	r9, rsi
	jne	.L35
.L34:
	add	rdi, QWORD PTR [rsp-64]
	add	r8, rax
	dec	DWORD PTR [rsp-24]
	jne	.L36
	add	r11, QWORD PTR [rsp-80]
	add	r10, QWORD PTR [rsp-48]
	dec	DWORD PTR [rsp-20]
	jne	.L31
	mov	rdi, QWORD PTR [rsp-72]
	vmovups	YMMWORD PTR [rbx+rcx*4], ymm6
	vmovups	YMMWORD PTR [rbx+32+rcx*4], ymm5
	vmovups	YMMWORD PTR [r15+rcx*4], ymm4
	vmovups	YMMWORD PTR [r15+32+rcx*4], ymm3
	vmovups	YMMWORD PTR [r12+rcx*4], ymm2
	vmovups	YMMWORD PTR [r12+32+rcx*4], ymm1
	vmovups	YMMWORD PTR [r13+0+rcx*4], ymm0
	vmovups	YMMWORD PTR [r13+32+rcx*4], ymm9
	vmovups	YMMWORD PTR [rdi+rcx*4], ymm8
	vmovups	YMMWORD PTR [rdi+32+rcx*4], ymm7
	add	rcx, 16
	cmp	DWORD PTR [rbp+64], ecx
	jg	.L38
	vzeroupper
.L45:
	lea	rsp, [rbp-40]
	pop	rbx
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	pop	rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L40:
	.cfi_restore_state
	xor	r9d, r9d
	jmp	.L32
	.cfi_endproc
.LFE5164:
	.size	conv2d_f32s1_packed, .-conv2d_f32s1_packed
	.p2align 4,,15
	.globl	conv2d_f32s1_packed_driver
	.type	conv2d_f32s1_packed_driver, @function
conv2d_f32s1_packed_driver:
.LFB5165:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r15
	push	r14
	push	r13
	push	r12
	push	rbx
	and	rsp, -32
	sub	rsp, 264
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	mov	QWORD PTR [rsp+16], rdi
	mov	QWORD PTR [rsp+8], rsi
	mov	QWORD PTR [rsp+72], rdx
	mov	DWORD PTR [rsp-108], r8d
	test	r8d, r8d
	jle	.L97
	movsx	rbx, DWORD PTR [rbp+40]
	mov	r11, rdi
	mov	r10, rsi
	lea	rdi, [rbx+rbx*2]
	movsx	rsi, DWORD PTR [rbp+48]
	mov	r8d, DWORD PTR [rbp+32]
	lea	rax, [0+rdi*4]
	mov	QWORD PTR [rsp+80], rbx
	lea	r15, [0+rbx*4]
	mov	QWORD PTR [rsp+256], rax
	lea	r12, [0+rsi*4]
	test	r8d, r8d
	jle	.L97
	movsx	rcx, DWORD PTR [rbp+16]
	mov	rax, r15
	imul	rax, rcx
	movsx	r14, r9d
	mov	rdx, r15
	imul	rax, r14
	add	rsi, r12
	imul	rcx, r14
	mov	QWORD PTR [rsp-80], rax
	mov	eax, DWORD PTR [rbp+24]
	mov	QWORD PTR [rsp-24], r14
	sub	eax, 5
	cdqe
	imul	rdx, rax
	imul	rax, r12
	imul	r14, r15
	add	rdx, r11
	movsx	r11, DWORD PTR [rbp+24]
	add	rax, r10
	mov	r8, r11
	mov	QWORD PTR [rsp-56], rax
	lea	rax, [0+rsi*4]
	imul	r8, r12
	mov	QWORD PTR [rsp+40], rax
	lea	rax, [r15+rbx]
	sal	rax, 2
	mov	QWORD PTR [rsp-48], rdx
	movsx	rdx, DWORD PTR [rbp+32]
	mov	QWORD PTR [rsp+32], rax
	mov	eax, DWORD PTR [rbp+40]
	mov	QWORD PTR [rsp-16], r8
	imul	r8, rdx
	imul	rdx, r11
	sub	eax, 8
	shr	eax, 3
	mov	QWORD PTR [rsp-104], rdx
	mov	edx, eax
	lea	eax, [8+rax*8]
	mov	DWORD PTR [rsp+232], eax
	mov	eax, DWORD PTR [rbp+40]
	sal	rdi, 6
	sal	rbx, 6
	sal	rdx, 9
	dec	eax
	mov	QWORD PTR [rsp-32], r11
	mov	QWORD PTR [rsp-88], r8
	mov	QWORD PTR [rsp-96], rcx
	mov	QWORD PTR [rsp+224], r14
	mov	QWORD PTR [rsp+208], rdi
	mov	QWORD PTR [rsp+216], rbx
	mov	QWORD PTR [rsp+24], rdx
	mov	QWORD PTR [rsp-72], 0
	mov	QWORD PTR [rsp-64], 0
	mov	DWORD PTR [rsp+48], 0
	mov	DWORD PTR [rsp+204], eax
	mov	QWORD PTR [rsp-40], r12
	.p2align 4,,10
	.p2align 3
.L50:
	mov	rax, QWORD PTR [rsp-72]
	mov	DWORD PTR [rsp+52], 0
	mov	QWORD PTR [rsp+56], rax
	mov	rax, QWORD PTR [rsp-64]
	mov	rbx, r15
	mov	QWORD PTR [rsp+64], rax
	mov	rax, QWORD PTR [rsp-56]
	mov	QWORD PTR [rsp-8], rax
	mov	rax, QWORD PTR [rsp-48]
	mov	QWORD PTR [rsp], rax
	.p2align 4,,10
	.p2align 3
.L64:
	xor	r12d, r12d
	cmp	DWORD PTR [rbp+24], 4
	jle	.L75
	mov	r10, rbx
	mov	rbx, QWORD PTR [rsp-40]
	mov	r9d, r12d
	.p2align 4,,10
	.p2align 3
.L62:
	mov	ecx, DWORD PTR [rbp+24]
	mov	edx, 1717986919
	sub	ecx, r9d
	mov	eax, ecx
	imul	edx
	mov	eax, ecx
	sar	eax, 31
	sar	edx
	sub	edx, eax
	lea	eax, [rdx+rdx*4]
	cmp	eax, 20
	mov	edx, 20
	cmovle	edx, eax
	mov	esi, DWORD PTR [rbp+48]
	mov	rax, QWORD PTR [rsp+64]
	mov	DWORD PTR [rsp+236], edx
	movsx	rdx, r9d
	add	rax, rdx
	add	rdx, QWORD PTR [rsp+56]
	test	esi, esi
	jle	.L51
	cmp	ecx, 4
	jle	.L51
	imul	rax, r10
	imul	rdx, rbx
	mov	DWORD PTR [rsp+160], r9d
	add	rax, QWORD PTR [rsp+16]
	mov	QWORD PTR [rsp+104], rax
	mov	rax, QWORD PTR [rsp+24]
	add	rdx, QWORD PTR [rsp+8]
	add	rax, 512
	mov	QWORD PTR [rsp+96], rdx
	mov	QWORD PTR [rsp+88], rax
	xor	r12d, r12d
	mov	r14d, 32
	xor	r13d, r13d
	mov	r8d, r12d
	.p2align 4,,10
	.p2align 3
.L53:
	lea	rax, [rbx+r13]
	lea	rdi, [rbx+r14]
	mov	QWORD PTR [rsp+136], rax
	add	rax, rbx
	lea	rsi, [rdi+rbx]
	mov	QWORD PTR [rsp+128], rax
	add	rax, rbx
	lea	rcx, [rsi+rbx]
	mov	QWORD PTR [rsp+120], rax
	add	rax, rbx
	mov	QWORD PTR [rsp+112], rax
	lea	rax, [rcx+rbx]
	mov	QWORD PTR [rsp+168], rax
	mov	rax, QWORD PTR [rsp+96]
	mov	QWORD PTR [rsp+192], rdi
	lea	r9, [r13+0+rax]
	mov	eax, r8d
	sar	eax, 4
	cdqe
	imul	rax, QWORD PTR [rsp+80]
	mov	QWORD PTR [rsp+184], rsi
	mov	QWORD PTR [rsp+176], rcx
	lea	rax, [rax+rax*8]
	sal	rax, 6
	add	rax, QWORD PTR [rsp+72]
	mov	QWORD PTR [rsp+152], rax
	mov	rax, QWORD PTR [rsp+104]
	xor	r12d, r12d
	mov	QWORD PTR [rsp+240], rax
	.p2align 4,,10
	.p2align 3
.L61:
	mov	rax, QWORD PTR [rsp+240]
	mov	DWORD PTR [rsp+200], 3
	mov	QWORD PTR [rsp+248], rax
	vxorps	xmm7, xmm7, xmm7
	mov	r11, QWORD PTR [rsp+152]
	vmovaps	ymm8, ymm7
	vmovaps	ymm9, ymm7
	vmovaps	ymm0, ymm7
	vmovaps	ymm1, ymm7
	vmovaps	ymm2, ymm7
	vmovaps	ymm3, ymm7
	vmovaps	ymm4, ymm7
	vmovaps	ymm5, ymm7
	vmovaps	ymm6, ymm7
.L54:
	mov	DWORD PTR [rsp+164], 3
	mov	rsi, QWORD PTR [rsp+248]
	mov	rcx, r11
.L59:
	cmp	DWORD PTR [rbp+40], 7
	jle	.L76
	mov	rax, QWORD PTR [rsp+88]
	mov	rdx, rsi
	lea	rdi, [rax+rcx]
	mov	rax, rcx
	.p2align 4,,10
	.p2align 3
.L56:
	mov	r15, QWORD PTR [rsp+256]
#APP
# 202 "../../kernels/conv.c" 1
	vmovups ymm10, YMMWORD PTR [rax+0]
	vmovups ymm11, YMMWORD PTR [rax+32]
	vbroadcastss ymm12, DWORD PTR [rdx+0]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10+0]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10*2+0]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15+0]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10*4+0]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+64]
	vmovups ymm11, YMMWORD PTR [rax+96]
	vbroadcastss ymm12, DWORD PTR [rdx+4]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10+4]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10*2+4]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15+4]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10*4+4]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+128]
	vmovups ymm11, YMMWORD PTR [rax+160]
	vbroadcastss ymm12, DWORD PTR [rdx+8]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10+8]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10*2+8]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15+8]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10*4+8]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+192]
	vmovups ymm11, YMMWORD PTR [rax+224]
	vbroadcastss ymm12, DWORD PTR [rdx+12]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10+12]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10*2+12]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15+12]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10*4+12]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+256]
	vmovups ymm11, YMMWORD PTR [rax+288]
	vbroadcastss ymm12, DWORD PTR [rdx+16]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10+16]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10*2+16]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15+16]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10*4+16]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+320]
	vmovups ymm11, YMMWORD PTR [rax+352]
	vbroadcastss ymm12, DWORD PTR [rdx+20]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10+20]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10*2+20]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15+20]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10*4+20]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+384]
	vmovups ymm11, YMMWORD PTR [rax+416]
	vbroadcastss ymm12, DWORD PTR [rdx+24]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10+24]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10*2+24]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15+24]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10*4+24]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+448]
	vmovups ymm11, YMMWORD PTR [rax+480]
	vbroadcastss ymm12, DWORD PTR [rdx+28]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10+28]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10*2+28]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15+28]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10*4+28]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	
# 0 "" 2
#NO_APP
	add	rax, 512
	add	rdx, 32
	cmp	rdi, rax
	jne	.L56
	mov	edi, DWORD PTR [rsp+232]
.L55:
	cmp	DWORD PTR [rbp+40], edi
	jle	.L57
	movsx	r15, edi
	mov	rax, r15
	sal	rax, 6
	add	rax, rcx
	mov	QWORD PTR [rsp+144], rax
	mov	eax, DWORD PTR [rsp+204]
	lea	rdx, [rsi+r15*4]
	sub	eax, edi
	add	r15, rax
	mov	rax, QWORD PTR [rsp+144]
	lea	rdi, [rsi+4+r15*4]
	.p2align 4,,10
	.p2align 3
.L58:
	mov	r15, QWORD PTR [rsp+256]
#APP
# 407 "../../kernels/conv.c" 1
	vmovups ymm10, YMMWORD PTR [rax+0]
	vmovups ymm11, YMMWORD PTR [rax+32]
	vbroadcastss ymm12, DWORD PTR [rdx+0]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10+0]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10*2+0]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15+0]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r10*4+0]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	
# 0 "" 2
#NO_APP
	add	rdx, 4
	add	rax, 64
	cmp	rdi, rdx
	jne	.L58
.L57:
	add	rcx, QWORD PTR [rsp+216]
	add	rsi, r10
	dec	DWORD PTR [rsp+164]
	jne	.L59
	mov	rdi, QWORD PTR [rsp+224]
	add	r11, QWORD PTR [rsp+208]
	add	QWORD PTR [rsp+248], rdi
	dec	DWORD PTR [rsp+200]
	jne	.L54
	mov	rax, r9
	mov	rsi, QWORD PTR [rsp+136]
	sub	rax, r13
	vmovups	YMMWORD PTR [r9], ymm6
	mov	rdi, QWORD PTR [rsp+192]
	vmovups	YMMWORD PTR [rax+r14], ymm5
	vmovups	YMMWORD PTR [rax+rsi], ymm4
	mov	rsi, QWORD PTR [rsp+128]
	vmovups	YMMWORD PTR [rax+rdi], ymm3
	vmovups	YMMWORD PTR [rax+rsi], ymm2
	mov	rdi, QWORD PTR [rsp+184]
	mov	rsi, QWORD PTR [rsp+120]
	vmovups	YMMWORD PTR [rax+rdi], ymm1
	mov	rdx, QWORD PTR [rsp+176]
	vmovups	YMMWORD PTR [rax+rsi], ymm0
	mov	rdi, QWORD PTR [rsp+112]
	mov	rsi, QWORD PTR [rsp+168]
	mov	rcx, QWORD PTR [rsp+32]
	add	r12d, 5
	vmovups	YMMWORD PTR [rax+rdx], ymm9
	add	r9, QWORD PTR [rsp+40]
	vmovups	YMMWORD PTR [rax+rdi], ymm8
	add	QWORD PTR [rsp+240], rcx
	vmovups	YMMWORD PTR [rax+rsi], ymm7
	cmp	DWORD PTR [rsp+236], r12d
	jg	.L61
	add	r8d, 16
	add	r13, 64
	add	r14, 64
	cmp	DWORD PTR [rbp+48], r8d
	jg	.L53
	mov	r9d, DWORD PTR [rsp+160]
.L51:
	add	r9d, DWORD PTR [rsp+236]
	lea	eax, [r9+4]
	cmp	eax, DWORD PTR [rbp+24]
	jl	.L62
	mov	r12d, r9d
	mov	rbx, r10
.L75:
	cmp	DWORD PTR [rbp+24], r12d
	jg	.L63
.L66:
	inc	DWORD PTR [rsp+52]
	mov	rdx, QWORD PTR [rsp+224]
	mov	rsi, QWORD PTR [rsp-16]
	add	QWORD PTR [rsp], rdx
	add	QWORD PTR [rsp-8], rsi
	mov	rdx, QWORD PTR [rsp-24]
	mov	rsi, QWORD PTR [rsp-32]
	mov	eax, DWORD PTR [rsp+52]
	add	QWORD PTR [rsp+64], rdx
	add	QWORD PTR [rsp+56], rsi
	cmp	DWORD PTR [rbp+32], eax
	jne	.L64
	inc	DWORD PTR [rsp+48]
	mov	rcx, QWORD PTR [rsp-80]
	mov	rdx, QWORD PTR [rsp-88]
	mov	rdi, QWORD PTR [rsp-96]
	mov	rsi, QWORD PTR [rsp-104]
	mov	eax, DWORD PTR [rsp+48]
	mov	r15, rbx
	add	QWORD PTR [rsp-48], rcx
	add	QWORD PTR [rsp-56], rdx
	add	QWORD PTR [rsp-64], rdi
	add	QWORD PTR [rsp-72], rsi
	cmp	DWORD PTR [rsp-108], eax
	jne	.L50
	vzeroupper
.L97:
	lea	rsp, [rbp-40]
	pop	rbx
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	pop	rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L76:
	.cfi_restore_state
	xor	edi, edi
	jmp	.L55
	.p2align 4,,10
	.p2align 3
.L63:
	mov	eax, DWORD PTR [rbp+48]
	test	eax, eax
	jle	.L66
	mov	rax, QWORD PTR [rsp-40]
	mov	r15, QWORD PTR [rsp-8]
	mov	r13, rax
	add	r13, r15
	lea	r10, [rax+r13]
	lea	r9, [rax+r10]
	lea	r11, [rax+r9]
	mov	rax, QWORD PTR [rsp+24]
	xor	r8d, r8d
	add	rax, 512
	mov	QWORD PTR [rsp+184], rax
	.p2align 4,,10
	.p2align 3
.L74:
	mov	eax, r8d
	sar	eax, 4
	cdqe
	imul	rax, QWORD PTR [rsp+80]
	mov	DWORD PTR [rsp+236], 3
	mov	DWORD PTR [rsp+192], r8d
	lea	rax, [rax+rax*8]
	sal	rax, 6
	add	rax, QWORD PTR [rsp+72]
	mov	QWORD PTR [rsp+248], rax
	vxorps	xmm7, xmm7, xmm7
	mov	r14, QWORD PTR [rsp]
	vmovaps	ymm8, ymm7
	vmovaps	ymm9, ymm7
	vmovaps	ymm0, ymm7
	vmovaps	ymm1, ymm7
	vmovaps	ymm2, ymm7
	vmovaps	ymm3, ymm7
	vmovaps	ymm4, ymm7
	vmovaps	ymm5, ymm7
	vmovaps	ymm6, ymm7
	.p2align 4,,10
	.p2align 3
.L67:
	mov	rcx, QWORD PTR [rsp+248]
	mov	rsi, r14
	mov	r8d, 3
.L72:
	cmp	DWORD PTR [rbp+40], 7
	jle	.L77
	mov	rax, QWORD PTR [rsp+184]
	mov	rdx, rsi
	lea	rdi, [rax+rcx]
	mov	rax, rcx
	.p2align 4,,10
	.p2align 3
.L69:
	mov	r12, QWORD PTR [rsp+256]
#APP
# 202 "../../kernels/conv.c" 1
	vmovups ymm10, YMMWORD PTR [rax+0]
	vmovups ymm11, YMMWORD PTR [rax+32]
	vbroadcastss ymm12, DWORD PTR [rdx+0]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx+0]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx*2+0]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12+0]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx*4+0]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+64]
	vmovups ymm11, YMMWORD PTR [rax+96]
	vbroadcastss ymm12, DWORD PTR [rdx+4]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx+4]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx*2+4]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12+4]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx*4+4]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+128]
	vmovups ymm11, YMMWORD PTR [rax+160]
	vbroadcastss ymm12, DWORD PTR [rdx+8]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx+8]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx*2+8]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12+8]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx*4+8]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+192]
	vmovups ymm11, YMMWORD PTR [rax+224]
	vbroadcastss ymm12, DWORD PTR [rdx+12]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx+12]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx*2+12]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12+12]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx*4+12]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+256]
	vmovups ymm11, YMMWORD PTR [rax+288]
	vbroadcastss ymm12, DWORD PTR [rdx+16]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx+16]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx*2+16]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12+16]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx*4+16]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+320]
	vmovups ymm11, YMMWORD PTR [rax+352]
	vbroadcastss ymm12, DWORD PTR [rdx+20]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx+20]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx*2+20]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12+20]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx*4+20]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+384]
	vmovups ymm11, YMMWORD PTR [rax+416]
	vbroadcastss ymm12, DWORD PTR [rdx+24]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx+24]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx*2+24]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12+24]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx*4+24]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+448]
	vmovups ymm11, YMMWORD PTR [rax+480]
	vbroadcastss ymm12, DWORD PTR [rdx+28]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx+28]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx*2+28]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12+28]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx*4+28]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	
# 0 "" 2
#NO_APP
	add	rax, 512
	add	rdx, 32
	cmp	rdi, rax
	jne	.L69
	mov	edi, DWORD PTR [rsp+232]
.L68:
	cmp	DWORD PTR [rbp+40], edi
	jle	.L70
	movsx	r12, edi
	mov	rax, r12
	sal	rax, 6
	add	rax, rcx
	mov	QWORD PTR [rsp+240], rax
	mov	eax, DWORD PTR [rsp+204]
	lea	rdx, [rsi+r12*4]
	sub	eax, edi
	add	r12, rax
	mov	rax, QWORD PTR [rsp+240]
	lea	rdi, [rsi+4+r12*4]
	.p2align 4,,10
	.p2align 3
.L71:
	mov	r12, QWORD PTR [rsp+256]
#APP
# 407 "../../kernels/conv.c" 1
	vmovups ymm10, YMMWORD PTR [rax+0]
	vmovups ymm11, YMMWORD PTR [rax+32]
	vbroadcastss ymm12, DWORD PTR [rdx+0]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx+0]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx*2+0]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12+0]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rbx*4+0]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	
# 0 "" 2
#NO_APP
	add	rdx, 4
	add	rax, 64
	cmp	rdi, rdx
	jne	.L71
.L70:
	add	rcx, QWORD PTR [rsp+216]
	add	rsi, rbx
	dec	r8d
	jne	.L72
	mov	rsi, QWORD PTR [rsp+208]
	add	r14, QWORD PTR [rsp+224]
	add	QWORD PTR [rsp+248], rsi
	dec	DWORD PTR [rsp+236]
	jne	.L67
	mov	r8d, DWORD PTR [rsp+192]
	vmovups	YMMWORD PTR [r15], ymm6
	add	r8d, 16
	vmovups	YMMWORD PTR [r15+32], ymm5
	add	r13, 64
	vmovups	YMMWORD PTR [r13-64], ymm4
	vmovups	YMMWORD PTR [r13-32], ymm3
	add	r15, 64
	vmovups	YMMWORD PTR [r10], ymm2
	vmovups	YMMWORD PTR [r10+32], ymm1
	add	r9, 64
	vmovups	YMMWORD PTR [r9-64], ymm0
	vmovups	YMMWORD PTR [r9-32], ymm9
	add	r10, 64
	vmovups	YMMWORD PTR [r11], ymm8
	vmovups	YMMWORD PTR [r11+32], ymm7
	add	r11, 64
	cmp	DWORD PTR [rbp+48], r8d
	jg	.L74
	jmp	.L66
	.p2align 4,,10
	.p2align 3
.L77:
	xor	edi, edi
	jmp	.L68
	.cfi_endproc
.LFE5165:
	.size	conv2d_f32s1_packed_driver, .-conv2d_f32s1_packed_driver
	.p2align 4,,15
	.globl	conv2d_f32s2_packed_driver
	.type	conv2d_f32s2_packed_driver, @function
conv2d_f32s2_packed_driver:
.LFB5166:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r15
	push	r14
	push	r13
	push	r12
	push	rbx
	and	rsp, -32
	sub	rsp, 296
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	mov	QWORD PTR [rsp+24], rdi
	mov	QWORD PTR [rsp+16], rsi
	mov	QWORD PTR [rsp+80], rdx
	mov	DWORD PTR [rsp-48], r8d
	test	r8d, r8d
	jle	.L148
	movsx	rax, DWORD PTR [rbp+16]
	movsx	r8, r9d
	imul	rax, r8
	movsx	rbx, DWORD PTR [rbp+40]
	mov	r10, rsi
	movsx	rcx, DWORD PTR [rbp+48]
	lea	rsi, [rbx+rbx*2]
	mov	r11d, DWORD PTR [rbp+32]
	mov	rdx, rax
	mov	QWORD PTR [rsp-80], rax
	lea	r9, [0+rbx*8]
	lea	rax, [0+rsi*8]
	mov	QWORD PTR [rsp-8], r8
	mov	QWORD PTR [rsp+88], rbx
	mov	QWORD PTR [rsp+288], r9
	mov	QWORD PTR [rsp+280], rax
	lea	r15, [0+rcx*4]
	test	r11d, r11d
	jle	.L148
	lea	r11, [0+rbx*4]
	mov	rax, r11
	imul	rax, rdx
	mov	rdx, r9
	add	rcx, r15
	mov	QWORD PTR [rsp-88], rax
	mov	eax, DWORD PTR [rbp+24]
	sal	rsi, 6
	sub	eax, 5
	cdqe
	imul	rdx, rax
	imul	rax, r15
	mov	QWORD PTR [rsp+256], r11
	add	rdx, rdi
	add	rax, r10
	movsx	rdi, DWORD PTR [rbp+24]
	mov	QWORD PTR [rsp-64], rax
	lea	rax, [0+rcx*4]
	mov	r14, rdi
	mov	QWORD PTR [rsp+56], rax
	mov	rax, r11
	imul	r14, r15
	add	rax, rbx
	sal	rax, 3
	mov	QWORD PTR [rsp-56], rdx
	movsx	rdx, DWORD PTR [rbp+32]
	mov	QWORD PTR [rsp+48], rax
	mov	eax, DWORD PTR [rbp+40]
	mov	QWORD PTR [rsp-16], r14
	imul	r14, rdx
	imul	rdx, rdi
	sub	eax, 8
	shr	eax, 3
	mov	QWORD PTR [rsp-32], rdi
	mov	QWORD PTR [rsp-104], rdx
	mov	rdi, r8
	mov	edx, eax
	lea	eax, [8+rax*8]
	imul	r8, r9
	imul	rdi, r11
	mov	DWORD PTR [rsp+236], eax
	mov	eax, DWORD PTR [rbp+40]
	sal	rbx, 6
	sal	rdx, 9
	dec	eax
	mov	QWORD PTR [rsp-96], r14
	mov	QWORD PTR [rsp-24], r8
	mov	QWORD PTR [rsp+224], rsi
	mov	QWORD PTR [rsp+248], rdi
	mov	QWORD PTR [rsp+240], rbx
	mov	QWORD PTR [rsp+32], rdx
	mov	QWORD PTR [rsp+40], 0
	mov	QWORD PTR [rsp-72], 0
	mov	DWORD PTR [rsp-44], 0
	mov	DWORD PTR [rsp+232], eax
	mov	QWORD PTR [rsp-40], r15
	.p2align 4,,10
	.p2align 3
.L102:
	mov	rax, QWORD PTR [rsp-72]
	mov	QWORD PTR [rsp+72], 0
	mov	QWORD PTR [rsp+64], rax
	mov	rax, QWORD PTR [rsp-64]
	mov	DWORD PTR [rsp+96], 0
	mov	QWORD PTR [rsp], rax
	mov	rax, QWORD PTR [rsp-56]
	mov	QWORD PTR [rsp+8], rax
	.p2align 4,,10
	.p2align 3
.L116:
	xor	r12d, r12d
	cmp	DWORD PTR [rbp+24], 4
	jle	.L127
	mov	r10, QWORD PTR [rsp-40]
	mov	r9d, r12d
	.p2align 4,,10
	.p2align 3
.L114:
	mov	ecx, DWORD PTR [rbp+24]
	mov	edx, 1717986919
	sub	ecx, r9d
	mov	eax, ecx
	imul	edx
	mov	eax, ecx
	sar	eax, 31
	sar	edx
	sub	edx, eax
	lea	eax, [rdx+rdx*4]
	cmp	eax, 20
	mov	edx, 20
	cmovle	edx, eax
	mov	rax, QWORD PTR [rsp+72]
	mov	DWORD PTR [rsp+264], edx
	mov	rdi, QWORD PTR [rsp+40]
	movsx	rdx, r9d
	mov	esi, DWORD PTR [rbp+48]
	add	rax, rdx
	lea	rax, [rdi+rax*2]
	add	rdx, QWORD PTR [rsp+64]
	test	esi, esi
	jle	.L103
	cmp	ecx, 4
	jle	.L103
	imul	rax, QWORD PTR [rsp+256]
	imul	rdx, r10
	xor	ebx, ebx
	add	rax, QWORD PTR [rsp+24]
	mov	QWORD PTR [rsp+120], rax
	mov	rax, QWORD PTR [rsp+32]
	add	rdx, QWORD PTR [rsp+16]
	add	rax, 512
	mov	QWORD PTR [rsp+112], rdx
	mov	QWORD PTR [rsp+104], rax
	mov	DWORD PTR [rsp+100], r9d
	mov	r13d, 32
	xor	r12d, r12d
	mov	r9d, ebx
	.p2align 4,,10
	.p2align 3
.L105:
	lea	rax, [r10+r12]
	lea	rsi, [r10+r13]
	mov	QWORD PTR [rsp+160], rax
	add	rax, r10
	lea	rcx, [rsi+r10]
	mov	QWORD PTR [rsp+152], rax
	add	rax, r10
	lea	rbx, [rcx+r10]
	mov	QWORD PTR [rsp+144], rax
	add	rax, r10
	mov	QWORD PTR [rsp+136], rax
	lea	rax, [rbx+r10]
	mov	QWORD PTR [rsp+192], rax
	mov	rax, QWORD PTR [rsp+112]
	mov	QWORD PTR [rsp+216], rsi
	lea	rdi, [r12+rax]
	mov	eax, r9d
	sar	eax, 4
	cdqe
	imul	rax, QWORD PTR [rsp+88]
	mov	QWORD PTR [rsp+208], rcx
	mov	QWORD PTR [rsp+200], rbx
	lea	rax, [rax+rax*8]
	sal	rax, 6
	add	rax, QWORD PTR [rsp+80]
	mov	QWORD PTR [rsp+176], rax
	mov	rax, QWORD PTR [rsp+120]
	xor	r14d, r14d
	mov	QWORD PTR [rsp+272], rax
	.p2align 4,,10
	.p2align 3
.L113:
	mov	DWORD PTR [rsp+188], 3
	vxorps	xmm7, xmm7, xmm7
	mov	r11, QWORD PTR [rsp+272]
	mov	rbx, QWORD PTR [rsp+176]
	vmovaps	ymm8, ymm7
	vmovaps	ymm9, ymm7
	vmovaps	ymm0, ymm7
	vmovaps	ymm1, ymm7
	vmovaps	ymm2, ymm7
	vmovaps	ymm3, ymm7
	vmovaps	ymm4, ymm7
	vmovaps	ymm5, ymm7
	vmovaps	ymm6, ymm7
.L106:
	mov	DWORD PTR [rsp+184], 3
	mov	rsi, r11
	mov	rcx, rbx
.L111:
	cmp	DWORD PTR [rbp+40], 7
	jle	.L128
	mov	rax, QWORD PTR [rsp+104]
	mov	QWORD PTR [rsp+168], rcx
	lea	r8, [rax+rcx]
	mov	rdx, rsi
	mov	rax, rcx
	.p2align 4,,10
	.p2align 3
.L108:
	mov	r15, QWORD PTR [rsp+288]
	mov	rcx, QWORD PTR [rsp+280]
#APP
# 202 "../../kernels/conv.c" 1
	vmovups ymm10, YMMWORD PTR [rax+0]
	vmovups ymm11, YMMWORD PTR [rax+32]
	vbroadcastss ymm12, DWORD PTR [rdx+0]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15+0]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15*2+0]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rcx+0]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15*4+0]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+64]
	vmovups ymm11, YMMWORD PTR [rax+96]
	vbroadcastss ymm12, DWORD PTR [rdx+4]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15+4]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15*2+4]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rcx+4]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15*4+4]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+128]
	vmovups ymm11, YMMWORD PTR [rax+160]
	vbroadcastss ymm12, DWORD PTR [rdx+8]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15+8]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15*2+8]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rcx+8]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15*4+8]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+192]
	vmovups ymm11, YMMWORD PTR [rax+224]
	vbroadcastss ymm12, DWORD PTR [rdx+12]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15+12]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15*2+12]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rcx+12]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15*4+12]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+256]
	vmovups ymm11, YMMWORD PTR [rax+288]
	vbroadcastss ymm12, DWORD PTR [rdx+16]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15+16]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15*2+16]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rcx+16]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15*4+16]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+320]
	vmovups ymm11, YMMWORD PTR [rax+352]
	vbroadcastss ymm12, DWORD PTR [rdx+20]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15+20]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15*2+20]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rcx+20]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15*4+20]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+384]
	vmovups ymm11, YMMWORD PTR [rax+416]
	vbroadcastss ymm12, DWORD PTR [rdx+24]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15+24]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15*2+24]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rcx+24]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15*4+24]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+448]
	vmovups ymm11, YMMWORD PTR [rax+480]
	vbroadcastss ymm12, DWORD PTR [rdx+28]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15+28]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15*2+28]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rcx+28]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15*4+28]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	
# 0 "" 2
#NO_APP
	add	rax, 512
	add	rdx, 32
	cmp	r8, rax
	jne	.L108
	mov	rcx, QWORD PTR [rsp+168]
	mov	r8d, DWORD PTR [rsp+236]
.L107:
	cmp	DWORD PTR [rbp+40], r8d
	jle	.L109
	movsx	r15, r8d
	mov	rax, r15
	sal	rax, 6
	add	rax, rcx
	mov	QWORD PTR [rsp+168], rax
	mov	eax, DWORD PTR [rsp+232]
	mov	QWORD PTR [rsp+128], rcx
	sub	eax, r8d
	lea	rdx, [rsi+r15*4]
	add	r15, rax
	mov	rax, QWORD PTR [rsp+168]
	lea	r8, [rsi+4+r15*4]
	.p2align 4,,10
	.p2align 3
.L110:
	mov	r15, QWORD PTR [rsp+288]
	mov	rcx, QWORD PTR [rsp+280]
#APP
# 407 "../../kernels/conv.c" 1
	vmovups ymm10, YMMWORD PTR [rax+0]
	vmovups ymm11, YMMWORD PTR [rax+32]
	vbroadcastss ymm12, DWORD PTR [rdx+0]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15+0]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15*2+0]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rcx+0]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r15*4+0]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	
# 0 "" 2
#NO_APP
	add	rdx, 4
	add	rax, 64
	cmp	r8, rdx
	jne	.L110
	mov	rcx, QWORD PTR [rsp+128]
.L109:
	add	rcx, QWORD PTR [rsp+240]
	add	rsi, QWORD PTR [rsp+256]
	dec	DWORD PTR [rsp+184]
	jne	.L111
	add	rbx, QWORD PTR [rsp+224]
	add	r11, QWORD PTR [rsp+248]
	dec	DWORD PTR [rsp+188]
	jne	.L106
	mov	rax, rdi
	mov	rsi, QWORD PTR [rsp+160]
	sub	rax, r12
	vmovups	YMMWORD PTR [rdi], ymm6
	vmovups	YMMWORD PTR [rax+r13], ymm5
	vmovups	YMMWORD PTR [rax+rsi], ymm4
	mov	rsi, QWORD PTR [rsp+216]
	mov	rdx, QWORD PTR [rsp+208]
	vmovups	YMMWORD PTR [rax+rsi], ymm3
	mov	rbx, QWORD PTR [rsp+144]
	mov	rsi, QWORD PTR [rsp+152]
	mov	rcx, QWORD PTR [rsp+136]
	vmovups	YMMWORD PTR [rax+rsi], ymm2
	vmovups	YMMWORD PTR [rax+rdx], ymm1
	mov	rsi, QWORD PTR [rsp+200]
	vmovups	YMMWORD PTR [rax+rbx], ymm0
	mov	rdx, QWORD PTR [rsp+192]
	mov	rbx, QWORD PTR [rsp+48]
	add	r14d, 5
	vmovups	YMMWORD PTR [rax+rsi], ymm9
	add	rdi, QWORD PTR [rsp+56]
	vmovups	YMMWORD PTR [rax+rcx], ymm8
	add	QWORD PTR [rsp+272], rbx
	vmovups	YMMWORD PTR [rax+rdx], ymm7
	cmp	DWORD PTR [rsp+264], r14d
	jg	.L113
	add	r9d, 16
	add	r12, 64
	add	r13, 64
	cmp	DWORD PTR [rbp+48], r9d
	jg	.L105
	mov	r9d, DWORD PTR [rsp+100]
.L103:
	add	r9d, DWORD PTR [rsp+264]
	lea	eax, [r9+4]
	cmp	eax, DWORD PTR [rbp+24]
	jl	.L114
	mov	r12d, r9d
.L127:
	cmp	DWORD PTR [rbp+24], r12d
	jg	.L115
.L118:
	inc	DWORD PTR [rsp+96]
	mov	rdx, QWORD PTR [rsp-24]
	mov	rdi, QWORD PTR [rsp-16]
	add	QWORD PTR [rsp+8], rdx
	mov	rsi, QWORD PTR [rsp-8]
	mov	rdx, QWORD PTR [rsp-32]
	mov	eax, DWORD PTR [rsp+96]
	add	QWORD PTR [rsp], rdi
	add	QWORD PTR [rsp+72], rsi
	add	QWORD PTR [rsp+64], rdx
	cmp	DWORD PTR [rbp+32], eax
	jne	.L116
	inc	DWORD PTR [rsp-44]
	mov	rdi, QWORD PTR [rsp-88]
	mov	rbx, QWORD PTR [rsp-104]
	add	QWORD PTR [rsp-56], rdi
	mov	rsi, QWORD PTR [rsp-80]
	mov	rdi, QWORD PTR [rsp-96]
	mov	eax, DWORD PTR [rsp-44]
	add	QWORD PTR [rsp-64], rdi
	add	QWORD PTR [rsp-72], rbx
	add	QWORD PTR [rsp+40], rsi
	cmp	DWORD PTR [rsp-48], eax
	jne	.L102
	vzeroupper
.L148:
	lea	rsp, [rbp-40]
	pop	rbx
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	pop	rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L128:
	.cfi_restore_state
	xor	r8d, r8d
	jmp	.L107
	.p2align 4,,10
	.p2align 3
.L115:
	mov	eax, DWORD PTR [rbp+48]
	test	eax, eax
	jle	.L118
	mov	rax, QWORD PTR [rsp-40]
	mov	r15, QWORD PTR [rsp]
	mov	r14, rax
	add	r14, r15
	lea	r10, [rax+r14]
	lea	r9, [rax+r10]
	lea	r11, [rax+r9]
	mov	rax, QWORD PTR [rsp+32]
	xor	r13d, r13d
	add	rax, 512
	mov	QWORD PTR [rsp+200], rax
	mov	ebx, r13d
	.p2align 4,,10
	.p2align 3
.L126:
	mov	eax, ebx
	sar	eax, 4
	cdqe
	imul	rax, QWORD PTR [rsp+88]
	mov	DWORD PTR [rsp+216], 3
	mov	QWORD PTR [rsp+208], r9
	lea	r8, [rax+rax*8]
	vxorps	xmm7, xmm7, xmm7
	sal	r8, 6
	mov	r13, QWORD PTR [rsp+8]
	add	r8, QWORD PTR [rsp+80]
	vmovaps	ymm8, ymm7
	vmovaps	ymm9, ymm7
	vmovaps	ymm0, ymm7
	vmovaps	ymm1, ymm7
	vmovaps	ymm2, ymm7
	vmovaps	ymm3, ymm7
	vmovaps	ymm4, ymm7
	vmovaps	ymm5, ymm7
	vmovaps	ymm6, ymm7
	.p2align 4,,10
	.p2align 3
.L119:
	mov	rsi, r13
	mov	rcx, r8
	mov	r9d, 3
.L124:
	cmp	DWORD PTR [rbp+40], 7
	jle	.L129
	mov	rax, QWORD PTR [rsp+200]
	mov	QWORD PTR [rsp+272], rcx
	lea	rdi, [rax+rcx]
	mov	rdx, rsi
	mov	rax, rcx
	.p2align 4,,10
	.p2align 3
.L121:
	mov	r12, QWORD PTR [rsp+288]
	mov	rcx, QWORD PTR [rsp+280]
#APP
# 202 "../../kernels/conv.c" 1
	vmovups ymm10, YMMWORD PTR [rax+0]
	vmovups ymm11, YMMWORD PTR [rax+32]
	vbroadcastss ymm12, DWORD PTR [rdx+0]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12+0]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12*2+0]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rcx+0]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12*4+0]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+64]
	vmovups ymm11, YMMWORD PTR [rax+96]
	vbroadcastss ymm12, DWORD PTR [rdx+4]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12+4]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12*2+4]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rcx+4]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12*4+4]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+128]
	vmovups ymm11, YMMWORD PTR [rax+160]
	vbroadcastss ymm12, DWORD PTR [rdx+8]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12+8]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12*2+8]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rcx+8]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12*4+8]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+192]
	vmovups ymm11, YMMWORD PTR [rax+224]
	vbroadcastss ymm12, DWORD PTR [rdx+12]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12+12]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12*2+12]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rcx+12]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12*4+12]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+256]
	vmovups ymm11, YMMWORD PTR [rax+288]
	vbroadcastss ymm12, DWORD PTR [rdx+16]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12+16]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12*2+16]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rcx+16]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12*4+16]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+320]
	vmovups ymm11, YMMWORD PTR [rax+352]
	vbroadcastss ymm12, DWORD PTR [rdx+20]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12+20]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12*2+20]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rcx+20]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12*4+20]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+384]
	vmovups ymm11, YMMWORD PTR [rax+416]
	vbroadcastss ymm12, DWORD PTR [rdx+24]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12+24]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12*2+24]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rcx+24]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12*4+24]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	vmovups ymm10, YMMWORD PTR [rax+448]
	vmovups ymm11, YMMWORD PTR [rax+480]
	vbroadcastss ymm12, DWORD PTR [rdx+28]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12+28]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12*2+28]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rcx+28]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12*4+28]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	
# 0 "" 2
#NO_APP
	add	rax, 512
	add	rdx, 32
	cmp	rdi, rax
	jne	.L121
	mov	rcx, QWORD PTR [rsp+272]
	mov	edi, DWORD PTR [rsp+236]
.L120:
	cmp	DWORD PTR [rbp+40], edi
	jle	.L122
	movsx	r12, edi
	mov	rax, r12
	sal	rax, 6
	add	rax, rcx
	mov	QWORD PTR [rsp+272], rax
	mov	eax, DWORD PTR [rsp+232]
	mov	QWORD PTR [rsp+264], rcx
	sub	eax, edi
	lea	rdx, [rsi+r12*4]
	add	r12, rax
	mov	rax, QWORD PTR [rsp+272]
	lea	rdi, [rsi+4+r12*4]
	.p2align 4,,10
	.p2align 3
.L123:
	mov	r12, QWORD PTR [rsp+288]
	mov	rcx, QWORD PTR [rsp+280]
#APP
# 407 "../../kernels/conv.c" 1
	vmovups ymm10, YMMWORD PTR [rax+0]
	vmovups ymm11, YMMWORD PTR [rax+32]
	vbroadcastss ymm12, DWORD PTR [rdx+0]
	vfmadd231ps ymm6, ymm10, ymm12
	vfmadd231ps ymm5, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12+0]
	vfmadd231ps ymm4, ymm10, ymm12
	vfmadd231ps ymm3, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12*2+0]
	vfmadd231ps ymm2, ymm10, ymm12
	vfmadd231ps ymm1, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+rcx+0]
	vfmadd231ps ymm0, ymm10, ymm12
	vfmadd231ps ymm9, ymm11, ymm12
	vbroadcastss ymm12, DWORD PTR [rdx+r12*4+0]
	vfmadd231ps ymm8, ymm10, ymm12
	vfmadd231ps ymm7, ymm11, ymm12
	
# 0 "" 2
#NO_APP
	add	rdx, 4
	add	rax, 64
	cmp	rdi, rdx
	jne	.L123
	mov	rcx, QWORD PTR [rsp+264]
.L122:
	add	rcx, QWORD PTR [rsp+240]
	add	rsi, QWORD PTR [rsp+256]
	dec	r9d
	jne	.L124
	add	r8, QWORD PTR [rsp+224]
	add	r13, QWORD PTR [rsp+248]
	dec	DWORD PTR [rsp+216]
	jne	.L119
	mov	r9, QWORD PTR [rsp+208]
	add	ebx, 16
	vmovups	YMMWORD PTR [r15], ymm6
	vmovups	YMMWORD PTR [r15+32], ymm5
	add	r14, 64
	vmovups	YMMWORD PTR [r14-64], ymm4
	vmovups	YMMWORD PTR [r14-32], ymm3
	add	r15, 64
	vmovups	YMMWORD PTR [r10], ymm2
	vmovups	YMMWORD PTR [r10+32], ymm1
	add	r9, 64
	vmovups	YMMWORD PTR [r9-64], ymm0
	vmovups	YMMWORD PTR [r9-32], ymm9
	add	r10, 64
	vmovups	YMMWORD PTR [r11], ymm8
	vmovups	YMMWORD PTR [r11+32], ymm7
	add	r11, 64
	cmp	DWORD PTR [rbp+48], ebx
	jg	.L126
	jmp	.L118
	.p2align 4,,10
	.p2align 3
.L129:
	xor	edi, edi
	jmp	.L120
	.cfi_endproc
.LFE5166:
	.size	conv2d_f32s2_packed_driver, .-conv2d_f32s2_packed_driver
	.p2align 4,,15
	.globl	pack_weights
	.type	pack_weights, @function
pack_weights:
.LFB5167:
	.cfi_startproc
	test	ecx, ecx
	jle	.L164
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	lea	eax, [rcx-1]
	shr	eax, 4
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r15
	sal	rax, 6
	lea	rax, [rsi+64+rax]
	push	r14
	xor	r9d, r9d
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	lea	r15, [rdi+64]
	push	r13
	.cfi_offset 13, -40
	mov	r13d, edx
	mov	edx, ecx
	push	r12
	imul	edx, r13d
	lea	r14d, [r13-1]
	push	rbx
	movsx	rcx, ecx
	sal	r14, 4
	and	rsp, -32
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	mov	QWORD PTR [rsp-32], rax
	lea	eax, [rdx+rdx*2]
	cdqe
	sal	rax, 2
	mov	QWORD PTR [rsp-8], rsi
	mov	QWORD PTR [rsp-24], rax
	movsx	rdx, edx
	lea	rbx, [0+rdx*4]
	mov	r12, rdi
	lea	r8, [0+rcx*4]
	lea	rdx, [r14+16]
	.p2align 4,,10
	.p2align 3
.L152:
	mov	DWORD PTR [rsp-12], 3
	mov	r11, QWORD PTR [rsp-8]
.L159:
	mov	r10, r11
	mov	edi, 3
.L158:
	test	r13d, r13d
	jle	.L156
	lea	rcx, [r9+r14]
	lea	rsi, [r15+rcx*4]
	lea	rax, [r12+r9*4]
	mov	rcx, r10
	.p2align 4,,10
	.p2align 3
.L153:
	vmovups	ymm0, YMMWORD PTR [rcx+32]
	vmovups	ymm1, YMMWORD PTR [rcx]
	add	rax, 64
	vmovups	YMMWORD PTR [rax-64], ymm1
	vmovups	YMMWORD PTR [rax-32], ymm0
	add	rcx, r8
	cmp	rax, rsi
	jne	.L153
	add	r9, rdx
.L156:
	add	r10, rbx
	dec	edi
	jne	.L158
	add	r11, QWORD PTR [rsp-24]
	dec	DWORD PTR [rsp-12]
	jne	.L159
	add	QWORD PTR [rsp-8], 64
	mov	rax, QWORD PTR [rsp-8]
	cmp	rax, QWORD PTR [rsp-32]
	jne	.L152
	vzeroupper
	lea	rsp, [rbp-40]
	pop	rbx
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
.L164:
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	.cfi_restore 13
	.cfi_restore 14
	.cfi_restore 15
	ret
	.cfi_endproc
.LFE5167:
	.size	pack_weights, .-pack_weights
	.p2align 4,,15
	.globl	pad_input
	.type	pad_input, @function
pad_input:
.LFB5168:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movsx	r9, r9d
	movsx	rax, ecx
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r15
	push	r14
	push	r13
	push	r12
	push	rbx
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	mov	rbx, r9
	imul	rbx, rax
	and	rsp, -32
	sub	rsp, 288
	lea	r14, [rbx+rax*2]
	mov	QWORD PTR [rsp+216], r14
	test	edx, edx
	jle	.L190
	mov	DWORD PTR [rsp+200], edx
	movsx	rdx, r8d
	lea	rcx, [rdx+2]
	imul	rcx, r14
	mov	DWORD PTR [rsp+236], r8d
	mov	r10, rsi
	mov	r8, rcx
	mov	QWORD PTR [rsp+112], rcx
	lea	rcx, [0+r14*4]
	mov	QWORD PTR [rsp+240], rcx
	lea	rcx, [rdx+1]
	imul	rcx, r14
	mov	rsi, r14
	lea	r9, [rbx-8]
	sal	rcx, 2
	and	r9, -8
	mov	QWORD PTR [rsp+120], rcx
	lea	r14, [0+rax*4]
	lea	rcx, [rax+rbx]
	add	rax, rsi
	sal	rcx, 2
	imul	rdx, rbx
	add	r9, 8
	mov	QWORD PTR [rsp+176], rax
	cmp	rbx, 7
	mov	eax, 0
	cmovbe	r9, rax
	lea	rax, [rbx-1]
	sub	rax, r9
	mov	QWORD PTR [rsp+224], rcx
	lea	rcx, [0+r8*4]
	cmp	rax, 6
	mov	QWORD PTR [rsp+104], rcx
	lea	rax, [0+r9*4]
	lea	rcx, [r9+1]
	mov	QWORD PTR [rsp+160], rcx
	lea	rcx, [rax+4]
	mov	QWORD PTR [rsp+152], rcx
	lea	rcx, [r9+2]
	mov	QWORD PTR [rsp+144], rcx
	lea	rcx, [rax+8]
	mov	QWORD PTR [rsp+136], rcx
	lea	rcx, [r9+3]
	mov	QWORD PTR [rsp+128], rcx
	lea	rcx, [rax+12]
	mov	QWORD PTR [rsp+88], rcx
	lea	rcx, [r9+4]
	mov	QWORD PTR [rsp+80], rcx
	lea	rcx, [rax+16]
	mov	QWORD PTR [rsp+72], rcx
	lea	rcx, [r9+5]
	mov	QWORD PTR [rsp+64], rcx
	lea	rcx, [rax+20]
	mov	QWORD PTR [rsp+56], rcx
	lea	rcx, [r9+6]
	seta	BYTE PTR [rsp+235]
	mov	QWORD PTR [rsp+168], rax
	mov	QWORD PTR [rsp+48], rcx
	lea	rcx, [rax+24]
	add	rax, 28
	mov	QWORD PTR [rsp+40], rcx
	mov	QWORD PTR [rsp+24], rax
	lea	rcx, [r9+7]
	lea	rax, [r9+8]
	mov	QWORD PTR [rsp+248], rdi
	mov	QWORD PTR [rsp+192], rdi
	mov	QWORD PTR [rsp+96], rdx
	mov	QWORD PTR [rsp+32], rcx
	mov	QWORD PTR [rsp+184], 0
	mov	DWORD PTR [rsp+204], 0
	mov	QWORD PTR [rsp+208], rax
	.p2align 4,,10
	.p2align 3
.L170:
	mov	r13, QWORD PTR [rsp+240]
	mov	r15, QWORD PTR [rsp+192]
	xor	esi, esi
	mov	rdx, r13
	mov	rdi, r15
	mov	QWORD PTR [rsp+272], r10
	mov	QWORD PTR [rsp+280], r9
	call	memset
	mov	rdi, QWORD PTR [rsp+120]
	xor	esi, esi
	add	rdi, r15
	mov	rdx, r13
	call	memset
	mov	eax, DWORD PTR [rsp+236]
	mov	r9, QWORD PTR [rsp+280]
	test	eax, eax
	mov	r10, QWORD PTR [rsp+272]
	jle	.L176
	mov	r13, QWORD PTR [rsp+240]
	mov	rcx, QWORD PTR [rsp+176]
	mov	r15, QWORD PTR [rsp+184]
	add	r13, QWORD PTR [rsp+192]
	xor	r8d, r8d
	.p2align 4,,10
	.p2align 3
.L175:
	xor	esi, esi
	mov	rdx, r14
	mov	rdi, r13
	mov	QWORD PTR [rsp+256], rcx
	mov	QWORD PTR [rsp+264], r9
	mov	DWORD PTR [rsp+272], r8d
	lea	r12, [r10+r15*4]
	mov	QWORD PTR [rsp+280], r10
	call	memset
	mov	rax, QWORD PTR [rsp+224]
	xor	esi, esi
	lea	rdi, [rax+r13]
	mov	rdx, r14
	call	memset
	cmp	rbx, 7
	lea	rax, [r14+r13]
	mov	r10, QWORD PTR [rsp+280]
	mov	r8d, DWORD PTR [rsp+272]
	mov	r9, QWORD PTR [rsp+264]
	mov	rcx, QWORD PTR [rsp+256]
	jbe	.L172
	mov	edx, 8
	.p2align 4,,10
	.p2align 3
.L173:
	vmovups	ymm1, YMMWORD PTR [r12-32+rdx*4]
	vmovups	YMMWORD PTR [rax-32+rdx*4], ymm1
	add	rdx, 8
	cmp	rdx, rbx
	jbe	.L173
.L172:
	cmp	rbx, r9
	jbe	.L178
	mov	r11, QWORD PTR [rsp+208]
	lea	rdx, [r9+r15]
	mov	rdi, QWORD PTR [rsp+248]
	lea	rsi, [r10+rdx*4]
	lea	rdx, [r9+rcx]
	lea	rdx, [rdi+rdx*4]
	lea	rdi, [r15+r11]
	lea	rdi, [r10+rdi*4]
	cmp	rdx, rdi
	lea	rdi, [rcx+r11]
	mov	r11, QWORD PTR [rsp+248]
	setnb	BYTE PTR [rsp+280]
	lea	rdi, [r11+rdi*4]
	cmp	rsi, rdi
	movzx	r11d, BYTE PTR [rsp+280]
	setnb	dil
	or	r11b, dil
	je	.L177
	cmp	BYTE PTR [rsp+235], 0
	je	.L177
	vmovups	ymm2, YMMWORD PTR [rsi]
	vmovups	YMMWORD PTR [rdx], ymm2
.L178:
	inc	r8d
	add	r13, QWORD PTR [rsp+240]
	add	r15, rbx
	add	rcx, QWORD PTR [rsp+216]
	cmp	DWORD PTR [rsp+236], r8d
	je	.L192
	vzeroupper
	jmp	.L175
	.p2align 4,,10
	.p2align 3
.L177:
	mov	rsi, QWORD PTR [rsp+168]
	vmovss	xmm0, DWORD PTR [r12+rsi]
	vmovss	DWORD PTR [rax+rsi], xmm0
	cmp	rbx, QWORD PTR [rsp+160]
	jbe	.L178
	mov	rsi, QWORD PTR [rsp+152]
	vmovss	xmm0, DWORD PTR [r12+rsi]
	vmovss	DWORD PTR [rax+rsi], xmm0
	cmp	rbx, QWORD PTR [rsp+144]
	jbe	.L178
	mov	rsi, QWORD PTR [rsp+136]
	vmovss	xmm0, DWORD PTR [r12+rsi]
	vmovss	DWORD PTR [rax+rsi], xmm0
	cmp	rbx, QWORD PTR [rsp+128]
	jbe	.L178
	mov	rsi, QWORD PTR [rsp+88]
	vmovss	xmm0, DWORD PTR [r12+rsi]
	vmovss	DWORD PTR [rax+rsi], xmm0
	cmp	rbx, QWORD PTR [rsp+80]
	jbe	.L178
	mov	rsi, QWORD PTR [rsp+72]
	vmovss	xmm0, DWORD PTR [r12+rsi]
	vmovss	DWORD PTR [rax+rsi], xmm0
	cmp	rbx, QWORD PTR [rsp+64]
	jbe	.L178
	mov	rsi, QWORD PTR [rsp+56]
	vmovss	xmm0, DWORD PTR [r12+rsi]
	vmovss	DWORD PTR [rax+rsi], xmm0
	cmp	rbx, QWORD PTR [rsp+48]
	jbe	.L178
	mov	rsi, QWORD PTR [rsp+40]
	vmovss	xmm0, DWORD PTR [r12+rsi]
	vmovss	DWORD PTR [rax+rsi], xmm0
	cmp	rbx, QWORD PTR [rsp+32]
	jbe	.L178
	mov	rsi, QWORD PTR [rsp+24]
	vmovss	xmm0, DWORD PTR [r12+rsi]
	vmovss	DWORD PTR [rax+rsi], xmm0
	jmp	.L178
	.p2align 4,,10
	.p2align 3
.L192:
	vzeroupper
.L176:
	mov	rcx, QWORD PTR [rsp+104]
	inc	DWORD PTR [rsp+204]
	add	QWORD PTR [rsp+192], rcx
	mov	rcx, QWORD PTR [rsp+96]
	mov	eax, DWORD PTR [rsp+204]
	add	QWORD PTR [rsp+184], rcx
	mov	rcx, QWORD PTR [rsp+112]
	add	QWORD PTR [rsp+176], rcx
	cmp	DWORD PTR [rsp+200], eax
	jne	.L170
.L190:
	lea	rsp, [rbp-40]
	pop	rbx
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5168:
	.size	pad_input, .-pad_input
	.ident	"GCC: (GNU) 8.5.0 20210514 (Red Hat 8.5.0-28)"
	.section	.note.GNU-stack,"",@progbits
