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
	sub	rsp, 296
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	mov	QWORD PTR [rsp-104], rsi
	mov	QWORD PTR [rsp+200], rdx
	mov	ecx, DWORD PTR [rbp+64]
	mov	eax, DWORD PTR [rbp+24]
	test	ecx, ecx
	jle	.L26
	mov	ebx, eax
	imul	ebx, r8d
	imul	eax, DWORD PTR [rbp+56]
	mov	r12d, DWORD PTR [rbp+32]
	mov	r14d, DWORD PTR [rbp+16]
	imul	r12d, ebx
	imul	r14d, eax
	mov	ebx, eax
	mov	eax, DWORD PTR [rbp+56]
	imul	r12d, DWORD PTR [rbp+56]
	imul	eax, r9d
	mov	rcx, rdi
	movsx	r12, r12d
	movsx	rdx, eax
	add	eax, DWORD PTR [rbp+56]
	movsx	rdi, eax
	movsx	r10, r14d
	add	eax, DWORD PTR [rbp+56]
	add	r10, r12
	movsx	r15, eax
	lea	r13, [r10+rdx]
	lea	r11, [r10+rdi]
	add	eax, DWORD PTR [rbp+56]
	add	r10, r15
	mov	QWORD PTR [rsp+264], r10
	movsx	r10, eax
	add	eax, DWORD PTR [rbp+56]
	movsx	rsi, eax
	add	eax, DWORD PTR [rbp+56]
	mov	QWORD PTR [rsp+280], r10
	movsx	r10, eax
	mov	QWORD PTR [rsp+232], r10
	mov	r10d, DWORD PTR [rbp+56]
	add	eax, DWORD PTR [rbp+56]
	imul	r10d, DWORD PTR [rbp+64]
	mov	QWORD PTR [rsp+248], r15
	add	r14d, ebx
	movsx	r15, r10d
	mov	QWORD PTR [rsp+184], r15
	movsx	r15, eax
	mov	QWORD PTR [rsp+176], r15
	add	eax, DWORD PTR [rbp+56]
	lea	r15d, [r10+r10]
	add	r10d, r15d
	cdqe
	mov	QWORD PTR [rsp+144], rax
	movsx	rax, r10d
	mov	QWORD PTR [rsp+216], rax
	movsx	rax, r14d
	add	rax, r12
	mov	QWORD PTR [rsp+272], rsi
	movsx	rsi, r15d
	mov	QWORD PTR [rsp+224], rsi
	lea	rsi, [rdx+rax]
	mov	QWORD PTR [rsp+112], rsi
	lea	rsi, [rdi+rax]
	mov	QWORD PTR [rsp+104], rsi
	mov	rsi, QWORD PTR [rsp+248]
	add	rax, rsi
	mov	QWORD PTR [rsp+96], rax
	lea	eax, [r10+r10]
	cdqe
	mov	QWORD PTR [rsp+208], rax
	lea	eax, [r14+rbx]
	cdqe
	lea	rbx, [rax+r12]
	lea	r14, [rdx+rbx]
	mov	QWORD PTR [rsp+88], r14
	lea	r14, [rdi+rbx]
	mov	QWORD PTR [rsp+80], r14
	mov	QWORD PTR [rsp-56], rbx
	mov	ebx, DWORD PTR [rbp+48]
	mov	r12, QWORD PTR [rsp+272]
	imul	ebx, DWORD PTR [rbp+40]
	lea	r14, [rcx+4]
	mov	QWORD PTR [rsp+288], r14
	mov	eax, ebx
	imul	eax, r8d
	mov	ebx, DWORD PTR [rbp+40]
	imul	eax, DWORD PTR [rbp+64]
	imul	ebx, DWORD PTR [rbp+16]
	movsx	r8, eax
	mov	eax, DWORD PTR [rbp+64]
	imul	eax, ebx
	cdqe
	add	rax, r8
	mov	QWORD PTR [rsp+168], rax
	mov	eax, DWORD PTR [rbp+64]
	mov	r8d, DWORD PTR [rbp+64]
	imul	eax, r9d
	mov	r9d, DWORD PTR [rbp+64]
	mov	DWORD PTR [rsp+152], eax
	add	eax, DWORD PTR [rbp+64]
	mov	ebx, eax
	add	ebx, DWORD PTR [rbp+64]
	mov	DWORD PTR [rsp+160], eax
	lea	eax, [r9-1]
	add	r8d, ebx
	shr	eax, 4
	mov	DWORD PTR [rsp-88], r8d
	add	r8d, DWORD PTR [rbp+64]
	inc	rax
	mov	r9, rax
	sal	r9, 6
	mov	QWORD PTR [rsp+192], r9
	lea	r9, [rcx+r13*4]
	mov	QWORD PTR [rsp+64], r9
	mov	r9d, DWORD PTR [rbp+56]
	mov	DWORD PTR [rsp-84], r8d
	lea	r10d, [r9-1]
	lea	r8, [r10+r13]
	lea	r13, [r14+r8*4]
	sub	r12, rdx
	mov	r8, QWORD PTR [rsp+280]
	mov	DWORD PTR [rsp-92], ebx
	mov	QWORD PTR [rsp+72], r13
	lea	rbx, [0+r12*4]
	mov	r13, rdi
	sub	r13, rdx
	mov	QWORD PTR [rsp-64], rbx
	mov	rbx, QWORD PTR [rsp+232]
	mov	r15, r13
	mov	r14, rsi
	mov	r13, r8
	sub	r14, rdx
	sub	r13, rdx
	sub	rbx, rdx
	mov	r12, QWORD PTR [rsp+184]
	mov	rdx, QWORD PTR [rsp+200]
	mov	r9, rsi
	lea	rsi, [rdx+r12*4]
	mov	QWORD PTR [rsp+136], rsi
	lea	rsi, [rcx+r11*4]
	lea	rdx, [r10+r11]
	movsx	rax, DWORD PTR [rbp+64]
	mov	QWORD PTR [rsp+48], rsi
	mov	QWORD PTR [rsp+240], r10
	mov	r11, QWORD PTR [rsp+288]
	mov	r12, QWORD PTR [rsp+176]
	lea	r11, [r11+rdx*4]
	mov	QWORD PTR [rsp+56], r11
	mov	r11, r9
	mov	r9, r8
	sub	r9, rdi
	sub	r12, rdi
	lea	r8, [0+r9*4]
	lea	rsi, [0+r12*4]
	mov	r9, QWORD PTR [rsp+272]
	mov	QWORD PTR [rsp-80], r8
	mov	r8, QWORD PTR [rsp+232]
	mov	rdx, QWORD PTR [rsp+200]
	mov	QWORD PTR [rsp-72], rsi
	mov	rsi, QWORD PTR [rsp+224]
	sub	r11, rdi
	sub	r9, rdi
	sub	r8, rdi
	mov	rdi, QWORD PTR [rsp+264]
	lea	rsi, [rdx+rsi*4]
	mov	QWORD PTR [rsp+128], rsi
	lea	rsi, [rcx+rdi*4]
	add	rdi, QWORD PTR [rsp+240]
	mov	r10, QWORD PTR [rsp+248]
	mov	rdx, rdi
	mov	r12, QWORD PTR [rsp+280]
	mov	rdi, QWORD PTR [rsp+288]
	sub	r12, r10
	mov	QWORD PTR [rsp+32], rsi
	lea	rsi, [rdi+rdx*4]
	mov	QWORD PTR [rsp+40], rsi
	lea	rsi, [0+r12*4]
	mov	r12, QWORD PTR [rsp+272]
	mov	QWORD PTR [rsp+256], rsi
	sub	r12, r10
	lea	rsi, [0+r12*4]
	mov	QWORD PTR [rsp+264], rsi
	mov	r10, QWORD PTR [rsp+232]
	mov	rsi, QWORD PTR [rsp+248]
	mov	r12, QWORD PTR [rsp+176]
	sub	r10, rsi
	sub	r12, rsi
	lea	r10, [0+r10*4]
	mov	QWORD PTR [rsp+272], r10
	lea	r10, [0+r12*4]
	mov	QWORD PTR [rsp+280], r10
	mov	r10, QWORD PTR [rsp+144]
	mov	rdx, QWORD PTR [rsp+200]
	mov	r12, QWORD PTR [rsp+216]
	sub	r10, rsi
	lea	rsi, [0+r10*4]
	lea	r10, [rdx+r12*4]
	mov	r12, QWORD PTR [rsp+112]
	mov	QWORD PTR [rsp+120], r10
	lea	r10, [rcx+r12*4]
	add	r12, QWORD PTR [rsp+240]
	mov	QWORD PTR [rsp+16], r10
	lea	r10, [rdi+r12*4]
	mov	QWORD PTR [rsp+24], r10
	mov	r12, QWORD PTR [rsp+184]
	mov	rdx, QWORD PTR [rsp+216]
	mov	rdi, QWORD PTR [rsp+200]
	add	rdx, r12
	lea	r10, [rdi+rdx*4]
	mov	rdx, QWORD PTR [rsp+104]
	mov	rdi, QWORD PTR [rsp+240]
	mov	QWORD PTR [rsp+112], r10
	add	rdi, rdx
	lea	r10, [rcx+rdx*4]
	mov	rdx, rdi
	mov	rdi, QWORD PTR [rsp+288]
	mov	QWORD PTR [rsp], r10
	lea	r10, [rdi+rdx*4]
	mov	rdi, QWORD PTR [rsp+216]
	mov	QWORD PTR [rsp+8], r10
	add	rdi, QWORD PTR [rsp+224]
	mov	rdx, rdi
	mov	rdi, QWORD PTR [rsp+200]
	sal	rbx, 2
	lea	r10, [rdi+rdx*4]
	mov	rdi, QWORD PTR [rsp+96]
	mov	QWORD PTR [rsp+104], r10
	lea	r10, [rcx+rdi*4]
	add	rdi, QWORD PTR [rsp+240]
	mov	rdx, rdi
	mov	rdi, QWORD PTR [rsp+288]
	mov	QWORD PTR [rsp-16], r10
	lea	r10, [rdi+rdx*4]
	mov	QWORD PTR [rsp-8], r10
	mov	rdx, QWORD PTR [rsp+200]
	mov	r10, QWORD PTR [rsp+208]
	sal	rax, 2
	lea	r10, [rdx+r10*4]
	mov	QWORD PTR [rsp+96], r10
	mov	r10, QWORD PTR [rsp+88]
	sal	r15, 2
	lea	rdx, [rcx+r10*4]
	add	r10, QWORD PTR [rsp+240]
	lea	r10, [rdi+r10*4]
	mov	rdi, QWORD PTR [rsp+200]
	sal	r14, 2
	sal	r13, 2
	sal	r11, 2
	sal	r9, 2
	sal	r8, 2
	add	r12, QWORD PTR [rsp+208]
	mov	QWORD PTR [rsp-32], rdx
	mov	QWORD PTR [rsp-24], r10
	mov	rdx, QWORD PTR [rsp+240]
	lea	r10, [rdi+r12*4]
	mov	r12, QWORD PTR [rsp+80]
	mov	rdi, QWORD PTR [rsp+288]
	add	rdx, r12
	mov	QWORD PTR [rsp+88], r10
	lea	r10, [rcx+r12*4]
	mov	QWORD PTR [rsp-48], r10
	lea	r10, [rdi+rdx*4]
	mov	QWORD PTR [rsp-40], r10
	mov	rdx, QWORD PTR [rsp+224]
	mov	rdi, QWORD PTR [rsp+200]
	add	rdx, QWORD PTR [rsp+208]
	lea	rdx, [rdi+rdx*4]
	mov	QWORD PTR [rsp+80], rdx
	mov	rdx, QWORD PTR [rsp+248]
	mov	rdi, QWORD PTR [rsp+168]
	add	rdx, QWORD PTR [rsp-56]
	lea	r10, [rcx+rdx*4]
	movsx	rdx, DWORD PTR [rsp+152]
	mov	r12, QWORD PTR [rsp-104]
	add	rdx, rdi
	lea	rdx, [r12+rdx*4]
	mov	QWORD PTR [rsp+144], rdx
	movsx	rdx, DWORD PTR [rsp+160]
	mov	QWORD PTR [rsp+288], 0
	add	rdx, rdi
	lea	rdx, [r12+rdx*4]
	mov	QWORD PTR [rsp+152], rdx
	movsx	rdx, DWORD PTR [rsp-92]
	mov	QWORD PTR [rsp+248], rbx
	add	rdx, rdi
	lea	rdx, [r12+rdx*4]
	mov	QWORD PTR [rsp+160], rdx
	movsx	rdx, DWORD PTR [rsp-88]
	mov	QWORD PTR [rsp-56], r10
	add	rdx, rdi
	lea	rdx, [r12+rdx*4]
	mov	QWORD PTR [rsp+168], rdx
	movsx	rdx, DWORD PTR [rsp-84]
	mov	r10, QWORD PTR [rsp-80]
	mov	rcx, rdx
	add	rdx, rdi
	lea	rdx, [r12+rdx*4]
	add	ecx, DWORD PTR [rbp+64]
	mov	QWORD PTR [rsp+176], rdx
	movsx	rdx, ecx
	add	rdx, rdi
	lea	rdi, [r12+rdx*4]
	mov	QWORD PTR [rsp+184], rdi
	mov	r12, QWORD PTR [rsp-64]
	mov	rdi, QWORD PTR [rsp-72]
	.p2align 4,,10
	.p2align 3
.L13:
	mov	edx, DWORD PTR [rbp+56]
	test	edx, edx
	jle	.L15
	mov	rcx, QWORD PTR [rsp+200]
	vxorps	xmm0, xmm0, xmm0
	mov	QWORD PTR [rsp+240], rdi
	mov	rdx, QWORD PTR [rsp+64]
	mov	rbx, QWORD PTR [rsp+248]
	mov	rdi, QWORD PTR [rsp+72]
	add	rcx, QWORD PTR [rsp+288]
	vmovaps	ymm1, ymm0
	vmovaps	ymm2, ymm0
	vmovaps	ymm3, ymm0
	vmovaps	ymm4, ymm0
	vmovaps	ymm5, ymm0
	vmovaps	ymm6, ymm0
	vmovaps	ymm7, ymm0
	vmovaps	ymm8, ymm0
	vmovaps	ymm9, ymm0
	vmovaps	ymm10, ymm0
	vmovaps	ymm11, ymm0
	.p2align 4,,10
	.p2align 3
.L4:
	vmovups	ymm13, YMMWORD PTR [rcx]
	vmovups	ymm12, YMMWORD PTR [rcx+32]
	vbroadcastss	ymm14, DWORD PTR [rdx]
	add	rcx, rax
	vfmadd231ps	ymm11, ymm13, ymm14
	vfmadd231ps	ymm10, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r15+rdx]
	vfmadd231ps	ymm9, ymm13, ymm14
	vfmadd231ps	ymm8, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r14+rdx]
	vfmadd231ps	ymm7, ymm13, ymm14
	vfmadd231ps	ymm6, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r13+0+rdx]
	vfmadd231ps	ymm5, ymm13, ymm14
	vfmadd231ps	ymm4, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r12+rdx]
	vfmadd231ps	ymm3, ymm13, ymm14
	vfmadd231ps	ymm2, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [rbx+rdx]
	add	rdx, 4
	vfmadd231ps	ymm1, ymm13, ymm14
	vfmadd231ps	ymm0, ymm12, ymm14
	cmp	rdi, rdx
	jne	.L4
	mov	rcx, QWORD PTR [rsp+136]
	mov	rdi, QWORD PTR [rsp+240]
	mov	rdx, QWORD PTR [rsp+48]
	mov	rbx, QWORD PTR [rsp+56]
	add	rcx, QWORD PTR [rsp+288]
	.p2align 4,,10
	.p2align 3
.L5:
	vmovups	ymm13, YMMWORD PTR [rcx]
	vmovups	ymm12, YMMWORD PTR [rcx+32]
	vbroadcastss	ymm14, DWORD PTR [rdx]
	add	rcx, rax
	vfmadd231ps	ymm11, ymm13, ymm14
	vfmadd231ps	ymm10, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r11+rdx]
	vfmadd231ps	ymm9, ymm13, ymm14
	vfmadd231ps	ymm8, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r10+rdx]
	vfmadd231ps	ymm7, ymm13, ymm14
	vfmadd231ps	ymm6, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r9+rdx]
	vfmadd231ps	ymm5, ymm13, ymm14
	vfmadd231ps	ymm4, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r8+rdx]
	vfmadd231ps	ymm3, ymm13, ymm14
	vfmadd231ps	ymm2, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [rdi+rdx]
	add	rdx, 4
	vfmadd231ps	ymm1, ymm13, ymm14
	vfmadd231ps	ymm0, ymm12, ymm14
	cmp	rbx, rdx
	jne	.L5
	mov	rcx, QWORD PTR [rsp+128]
	mov	QWORD PTR [rsp+240], r12
	mov	QWORD PTR [rsp+232], r13
	mov	QWORD PTR [rsp+224], r14
	mov	QWORD PTR [rsp+216], r15
	mov	rdx, QWORD PTR [rsp+32]
	mov	rbx, QWORD PTR [rsp+40]
	mov	r12, QWORD PTR [rsp+280]
	mov	r13, QWORD PTR [rsp+272]
	mov	r14, QWORD PTR [rsp+264]
	mov	r15, QWORD PTR [rsp+256]
	add	rcx, QWORD PTR [rsp+288]
	.p2align 4,,10
	.p2align 3
.L6:
	vmovups	ymm13, YMMWORD PTR [rcx]
	vmovups	ymm12, YMMWORD PTR [rcx+32]
	vbroadcastss	ymm14, DWORD PTR [rdx]
	add	rcx, rax
	vfmadd231ps	ymm11, ymm13, ymm14
	vfmadd231ps	ymm10, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r15+rdx]
	vfmadd231ps	ymm9, ymm13, ymm14
	vfmadd231ps	ymm8, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r14+rdx]
	vfmadd231ps	ymm7, ymm13, ymm14
	vfmadd231ps	ymm6, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r13+0+rdx]
	vfmadd231ps	ymm5, ymm13, ymm14
	vfmadd231ps	ymm4, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r12+rdx]
	vfmadd231ps	ymm3, ymm13, ymm14
	vfmadd231ps	ymm2, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [rsi+rdx]
	add	rdx, 4
	vfmadd231ps	ymm1, ymm13, ymm14
	vfmadd231ps	ymm0, ymm12, ymm14
	cmp	rbx, rdx
	jne	.L6
	mov	rcx, QWORD PTR [rsp+120]
	mov	r12, QWORD PTR [rsp+240]
	mov	r13, QWORD PTR [rsp+232]
	mov	QWORD PTR [rsp+240], rdi
	mov	r14, QWORD PTR [rsp+224]
	mov	r15, QWORD PTR [rsp+216]
	mov	rdx, QWORD PTR [rsp+16]
	mov	rbx, QWORD PTR [rsp+248]
	mov	rdi, QWORD PTR [rsp+24]
	add	rcx, QWORD PTR [rsp+288]
	.p2align 4,,10
	.p2align 3
.L7:
	vmovups	ymm13, YMMWORD PTR [rcx]
	vmovups	ymm12, YMMWORD PTR [rcx+32]
	vbroadcastss	ymm14, DWORD PTR [rdx]
	add	rcx, rax
	vfmadd231ps	ymm11, ymm13, ymm14
	vfmadd231ps	ymm10, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r15+rdx]
	vfmadd231ps	ymm9, ymm13, ymm14
	vfmadd231ps	ymm8, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r14+rdx]
	vfmadd231ps	ymm7, ymm13, ymm14
	vfmadd231ps	ymm6, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r13+0+rdx]
	vfmadd231ps	ymm5, ymm13, ymm14
	vfmadd231ps	ymm4, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r12+rdx]
	vfmadd231ps	ymm3, ymm13, ymm14
	vfmadd231ps	ymm2, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [rbx+rdx]
	add	rdx, 4
	vfmadd231ps	ymm1, ymm13, ymm14
	vfmadd231ps	ymm0, ymm12, ymm14
	cmp	rdi, rdx
	jne	.L7
	mov	rcx, QWORD PTR [rsp+112]
	mov	rdi, QWORD PTR [rsp+240]
	mov	rdx, QWORD PTR [rsp]
	mov	rbx, QWORD PTR [rsp+8]
	add	rcx, QWORD PTR [rsp+288]
	.p2align 4,,10
	.p2align 3
.L8:
	vmovups	ymm13, YMMWORD PTR [rcx]
	vmovups	ymm12, YMMWORD PTR [rcx+32]
	vbroadcastss	ymm14, DWORD PTR [rdx]
	add	rcx, rax
	vfmadd231ps	ymm11, ymm13, ymm14
	vfmadd231ps	ymm10, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r11+rdx]
	vfmadd231ps	ymm9, ymm13, ymm14
	vfmadd231ps	ymm8, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r10+rdx]
	vfmadd231ps	ymm7, ymm13, ymm14
	vfmadd231ps	ymm6, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r9+rdx]
	vfmadd231ps	ymm5, ymm13, ymm14
	vfmadd231ps	ymm4, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r8+rdx]
	vfmadd231ps	ymm3, ymm13, ymm14
	vfmadd231ps	ymm2, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [rdi+rdx]
	add	rdx, 4
	vfmadd231ps	ymm1, ymm13, ymm14
	vfmadd231ps	ymm0, ymm12, ymm14
	cmp	rbx, rdx
	jne	.L8
	mov	rcx, QWORD PTR [rsp+104]
	mov	QWORD PTR [rsp+240], r12
	mov	QWORD PTR [rsp+232], r13
	mov	QWORD PTR [rsp+224], r14
	mov	QWORD PTR [rsp+216], r15
	mov	rdx, QWORD PTR [rsp-16]
	mov	rbx, QWORD PTR [rsp+280]
	mov	r12, QWORD PTR [rsp+272]
	mov	r13, QWORD PTR [rsp+264]
	mov	r14, QWORD PTR [rsp+256]
	mov	r15, QWORD PTR [rsp-8]
	add	rcx, QWORD PTR [rsp+288]
	.p2align 4,,10
	.p2align 3
.L9:
	vmovups	ymm13, YMMWORD PTR [rcx]
	vmovups	ymm12, YMMWORD PTR [rcx+32]
	vbroadcastss	ymm14, DWORD PTR [rdx]
	add	rcx, rax
	vfmadd231ps	ymm11, ymm13, ymm14
	vfmadd231ps	ymm10, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r14+rdx]
	vfmadd231ps	ymm9, ymm13, ymm14
	vfmadd231ps	ymm8, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r13+0+rdx]
	vfmadd231ps	ymm7, ymm13, ymm14
	vfmadd231ps	ymm6, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r12+rdx]
	vfmadd231ps	ymm5, ymm13, ymm14
	vfmadd231ps	ymm4, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [rbx+rdx]
	vfmadd231ps	ymm3, ymm13, ymm14
	vfmadd231ps	ymm2, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [rsi+rdx]
	add	rdx, 4
	vfmadd231ps	ymm1, ymm13, ymm14
	vfmadd231ps	ymm0, ymm12, ymm14
	cmp	r15, rdx
	jne	.L9
	mov	rcx, QWORD PTR [rsp+96]
	mov	r12, QWORD PTR [rsp+240]
	mov	r13, QWORD PTR [rsp+232]
	mov	QWORD PTR [rsp+240], rdi
	mov	r14, QWORD PTR [rsp+224]
	mov	r15, QWORD PTR [rsp+216]
	mov	rdx, QWORD PTR [rsp-32]
	mov	rbx, QWORD PTR [rsp+248]
	mov	rdi, QWORD PTR [rsp-24]
	add	rcx, QWORD PTR [rsp+288]
	.p2align 4,,10
	.p2align 3
.L10:
	vmovups	ymm13, YMMWORD PTR [rcx]
	vmovups	ymm12, YMMWORD PTR [rcx+32]
	vbroadcastss	ymm14, DWORD PTR [rdx]
	add	rcx, rax
	vfmadd231ps	ymm11, ymm13, ymm14
	vfmadd231ps	ymm10, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r15+rdx]
	vfmadd231ps	ymm9, ymm13, ymm14
	vfmadd231ps	ymm8, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r14+rdx]
	vfmadd231ps	ymm7, ymm13, ymm14
	vfmadd231ps	ymm6, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r13+0+rdx]
	vfmadd231ps	ymm5, ymm13, ymm14
	vfmadd231ps	ymm4, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r12+rdx]
	vfmadd231ps	ymm3, ymm13, ymm14
	vfmadd231ps	ymm2, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [rbx+rdx]
	add	rdx, 4
	vfmadd231ps	ymm1, ymm13, ymm14
	vfmadd231ps	ymm0, ymm12, ymm14
	cmp	rdi, rdx
	jne	.L10
	mov	rcx, QWORD PTR [rsp+88]
	mov	rdi, QWORD PTR [rsp+240]
	mov	rdx, QWORD PTR [rsp-48]
	mov	rbx, QWORD PTR [rsp-40]
	add	rcx, QWORD PTR [rsp+288]
	.p2align 4,,10
	.p2align 3
.L11:
	vmovups	ymm13, YMMWORD PTR [rcx]
	vmovups	ymm12, YMMWORD PTR [rcx+32]
	vbroadcastss	ymm14, DWORD PTR [rdx]
	add	rcx, rax
	vfmadd231ps	ymm11, ymm13, ymm14
	vfmadd231ps	ymm10, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r11+rdx]
	vfmadd231ps	ymm9, ymm13, ymm14
	vfmadd231ps	ymm8, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r10+rdx]
	vfmadd231ps	ymm7, ymm13, ymm14
	vfmadd231ps	ymm6, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r9+rdx]
	vfmadd231ps	ymm5, ymm13, ymm14
	vfmadd231ps	ymm4, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r8+rdx]
	vfmadd231ps	ymm3, ymm13, ymm14
	vfmadd231ps	ymm2, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [rdi+rdx]
	add	rdx, 4
	vfmadd231ps	ymm1, ymm13, ymm14
	vfmadd231ps	ymm0, ymm12, ymm14
	cmp	rbx, rdx
	jne	.L11
	xor	ebx, ebx
	mov	rcx, QWORD PTR [rsp+80]
	mov	QWORD PTR [rsp+240], r12
	mov	QWORD PTR [rsp+232], r13
	mov	QWORD PTR [rsp+224], r14
	mov	QWORD PTR [rsp+216], r15
	mov	QWORD PTR [rsp+208], rdi
	mov	rdx, QWORD PTR [rsp-56]
	mov	edi, ebx
	mov	r12, QWORD PTR [rsp+272]
	mov	rbx, QWORD PTR [rsp+280]
	mov	r13, QWORD PTR [rsp+264]
	mov	r14, QWORD PTR [rsp+256]
	mov	r15d, DWORD PTR [rbp+56]
	add	rcx, QWORD PTR [rsp+288]
	.p2align 4,,10
	.p2align 3
.L12:
	vmovups	ymm13, YMMWORD PTR [rcx]
	vmovups	ymm12, YMMWORD PTR [rcx+32]
	vbroadcastss	ymm14, DWORD PTR [rdx]
	inc	edi
	vfmadd231ps	ymm11, ymm13, ymm14
	vfmadd231ps	ymm10, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r14+rdx]
	add	rcx, rax
	vfmadd231ps	ymm9, ymm13, ymm14
	vfmadd231ps	ymm8, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r13+0+rdx]
	vfmadd231ps	ymm7, ymm13, ymm14
	vfmadd231ps	ymm6, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r12+rdx]
	vfmadd231ps	ymm5, ymm13, ymm14
	vfmadd231ps	ymm4, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [rbx+rdx]
	vfmadd231ps	ymm3, ymm13, ymm14
	vfmadd231ps	ymm2, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [rsi+rdx]
	add	rdx, 4
	vfmadd231ps	ymm1, ymm13, ymm14
	vfmadd231ps	ymm0, ymm12, ymm14
	cmp	r15d, edi
	jg	.L12
	mov	r12, QWORD PTR [rsp+240]
	mov	r13, QWORD PTR [rsp+232]
	mov	r14, QWORD PTR [rsp+224]
	mov	r15, QWORD PTR [rsp+216]
	mov	rdi, QWORD PTR [rsp+208]
.L3:
	mov	rbx, QWORD PTR [rsp+288]
	mov	rcx, QWORD PTR [rsp+144]
	vmovups	YMMWORD PTR [rcx+rbx], ymm11
	vmovups	YMMWORD PTR [rcx+32+rbx], ymm10
	mov	rcx, QWORD PTR [rsp+152]
	vmovups	YMMWORD PTR [rcx+rbx], ymm9
	vmovups	YMMWORD PTR [rcx+32+rbx], ymm8
	mov	rcx, QWORD PTR [rsp+160]
	vmovups	YMMWORD PTR [rcx+rbx], ymm7
	vmovups	YMMWORD PTR [rcx+32+rbx], ymm6
	mov	rcx, QWORD PTR [rsp+168]
	vmovups	YMMWORD PTR [rcx+rbx], ymm5
	vmovups	YMMWORD PTR [rcx+32+rbx], ymm4
	mov	rcx, QWORD PTR [rsp+176]
	vmovups	YMMWORD PTR [rcx+rbx], ymm3
	vmovups	YMMWORD PTR [rcx+32+rbx], ymm2
	mov	rcx, QWORD PTR [rsp+184]
	vmovups	YMMWORD PTR [rcx+rbx], ymm1
	vmovups	YMMWORD PTR [rcx+32+rbx], ymm0
	add	rbx, 64
	mov	QWORD PTR [rsp+288], rbx
	cmp	QWORD PTR [rsp+192], rbx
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
	vmovaps	ymm10, ymm0
	vmovaps	ymm11, ymm0
	jmp	.L3
	.cfi_endproc
.LFE5162:
	.size	conv2d_f32s1, .-conv2d_f32s1
	.p2align 4,,15
	.globl	tile_k1
	.type	tile_k1, @function
tile_k1:
.LFB5163:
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
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	mov	r10d, DWORD PTR [rbp+48]
	test	r10d, r10d
	jg	.L40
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
	mov	eax, DWORD PTR [rbp+32]
	mov	r12d, DWORD PTR [rbp+64]
	imul	eax, DWORD PTR [rbp+24]
	imul	r12d, r12d
	mov	ebx, DWORD PTR [rbp+40]
	mov	ecx, eax
	imul	ecx, r8d
	imul	ebx, r12d
	lea	r13d, [rax+rax]
	imul	ecx, DWORD PTR [rbp+48]
	movsx	r13, r13d
	imul	r8d, r9d
	movsx	rcx, ecx
	lea	r10, [rsi+rcx*4]
	add	rcx, r13
	lea	rcx, [rsi+rcx*4]
	lea	esi, [rbx+rbx]
	mov	DWORD PTR [rsp-20], esi
	mov	esi, DWORD PTR [rbp+16]
	imul	r8d, DWORD PTR [rbp+16]
	imul	esi, r9d
	lea	r11d, [0+rax*4]
	imul	r8d, DWORD PTR [rbp+40]
	movsx	rsi, esi
	sal	rsi, 2
	mov	QWORD PTR [rsp-16], rsi
	movsx	rsi, r8d
	lea	rdi, [rdi+rsi*4]
	movsx	r12, r12d
	movsx	r11, r11d
	mov	QWORD PTR [rsp-32], rdi
	lea	rdi, [0+r12*4]
	mov	QWORD PTR [rsp-8], rdi
	sal	r11, 2
	lea	r15d, [0+rbx*4]
	mov	r8d, ebx
	xor	edi, edi
	cdqe
.L31:
	mov	esi, DWORD PTR [rbp+40]
	test	esi, esi
	jg	.L32
	vxorps	xmm11, xmm11, xmm11
	vmovaps	ymm10, ymm11
	vmovaps	ymm9, ymm11
	vmovaps	ymm8, ymm11
	vmovaps	ymm7, ymm11
	vmovaps	ymm6, ymm11
	vmovaps	ymm5, ymm11
	vmovaps	ymm4, ymm11
	vmovaps	ymm3, ymm11
	vmovaps	ymm2, ymm11
	vmovaps	ymm1, ymm11
	vmovaps	ymm0, ymm11
.L33:
	add	edi, 4
	vmovups	YMMWORD PTR [r10], ymm0
	add	r8d, r15d
	vmovups	YMMWORD PTR [r10+rax*4], ymm1
	vmovups	YMMWORD PTR [rcx], ymm2
	vmovups	YMMWORD PTR [rcx+rax*4], ymm3
	vmovups	YMMWORD PTR [r10+32], ymm4
	vmovups	YMMWORD PTR [r10+32+rax*4], ymm5
	vmovups	YMMWORD PTR [rcx+32], ymm6
	vmovups	YMMWORD PTR [rcx+32+rax*4], ymm7
	vmovups	YMMWORD PTR [r10+64], ymm8
	vmovups	YMMWORD PTR [r10+64+rax*4], ymm9
	vmovups	YMMWORD PTR [rcx+64], ymm10
	add	r10, r11
	vmovups	YMMWORD PTR [rcx+64+rax*4], ymm11
	add	rcx, r11
	cmp	DWORD PTR [rbp+48], edi
	jg	.L31
	vzeroupper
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
.L32:
	.cfi_restore_state
	mov	esi, r8d
	sub	esi, ebx
	movsx	r12, esi
	add	esi, DWORD PTR [rsp-20]
	movsx	r14, esi
	add	esi, ebx
	sub	r14, r12
	movsx	r13, r8d
	movsx	rsi, esi
	mov	QWORD PTR [rsp-48], rax
	vxorps	xmm11, xmm11, xmm11
	sub	r13, r12
	sal	r14, 2
	sub	rsi, r12
	lea	r9, [rdx+r12*4]
	mov	r12, QWORD PTR [rsp-32]
	mov	QWORD PTR [rsp-40], r14
	sal	r13, 2
	sal	rsi, 2
	xor	r14d, r14d
	vmovaps	ymm10, ymm11
	vmovaps	ymm9, ymm11
	vmovaps	ymm8, ymm11
	vmovaps	ymm7, ymm11
	vmovaps	ymm6, ymm11
	vmovaps	ymm5, ymm11
	vmovaps	ymm4, ymm11
	vmovaps	ymm3, ymm11
	vmovaps	ymm2, ymm11
	vmovaps	ymm1, ymm11
	vmovaps	ymm0, ymm11
.L34:
	vmovups	ymm14, YMMWORD PTR [r12]
	vmovups	ymm13, YMMWORD PTR [r12+32]
	vmovups	ymm12, YMMWORD PTR [r12+64]
	vbroadcastss	ymm15, DWORD PTR [r9]
	mov	rax, QWORD PTR [rsp-40]
	vfmadd231ps	ymm0, ymm14, ymm15
	vfmadd231ps	ymm4, ymm13, ymm15
	vfmadd231ps	ymm8, ymm12, ymm15
	vbroadcastss	ymm15, DWORD PTR [r13+0+r9]
	inc	r14d
	vfmadd231ps	ymm1, ymm14, ymm15
	vfmadd231ps	ymm5, ymm13, ymm15
	vfmadd231ps	ymm9, ymm12, ymm15
	vbroadcastss	ymm15, DWORD PTR [rax+r9]
	add	r12, QWORD PTR [rsp-16]
	vfmadd231ps	ymm2, ymm14, ymm15
	vfmadd231ps	ymm6, ymm13, ymm15
	vfmadd231ps	ymm10, ymm12, ymm15
	vbroadcastss	ymm15, DWORD PTR [rsi+r9]
	add	r9, QWORD PTR [rsp-8]
	vfmadd231ps	ymm3, ymm14, ymm15
	vfmadd231ps	ymm7, ymm13, ymm15
	vfmadd231ps	ymm11, ymm12, ymm15
	cmp	DWORD PTR [rbp+40], r14d
	jne	.L34
	mov	rax, QWORD PTR [rsp-48]
	jmp	.L33
	.cfi_endproc
.LFE5163:
	.size	tile_k1, .-tile_k1
	.p2align 4,,15
	.globl	tile_k3_remainder
	.type	tile_k3_remainder, @function
tile_k3_remainder:
.LFB5164:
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
	sub	rsp, 136
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	mov	QWORD PTR [rsp+40], rsi
	mov	QWORD PTR [rsp+80], rdx
	mov	r11d, DWORD PTR [rbp+72]
	mov	r10d, DWORD PTR [rbp+16]
	mov	esi, DWORD PTR [rbp+64]
	test	r11d, r11d
	je	.L56
	vpbroadcastd	ymm0, DWORD PTR [rbp+72]
	mov	ecx, DWORD PTR [rbp+48]
	vpcmpgtd	ymm4, ymm0, YMMWORD PTR .LC0[rip]
	vmovdqa	YMMWORD PTR [rsp-56], ymm4
	vpcmpgtd	ymm4, ymm0, YMMWORD PTR .LC1[rip]
	vmovdqa	YMMWORD PTR [rsp-88], ymm4
	vpcmpgtd	ymm4, ymm0, YMMWORD PTR .LC2[rip]
	vmovdqa	YMMWORD PTR [rsp-120], ymm4
	test	ecx, ecx
	jle	.L55
	mov	eax, r9d
	imul	eax, r8d
	mov	ebx, DWORD PTR [rbp+24]
	mov	ecx, esi
	imul	eax, r10d
	imul	ecx, esi
	mov	r11d, DWORD PTR [rbp+40]
	imul	eax, DWORD PTR [rbp+40]
	imul	r11d, ecx
	mov	DWORD PTR [rsp+60], 0
	movsx	rdx, eax
	lea	eax, [rsi+rsi]
	cdqe
	mov	QWORD PTR [rsp+88], rax
	mov	eax, DWORD PTR [rbp+32]
	mov	DWORD PTR [rsp+32], r11d
	imul	ebx, eax
	mov	eax, r8d
	mov	DWORD PTR [rsp+104], 0
	imul	eax, ebx
	mov	DWORD PTR [rsp+56], ebx
	mov	DWORD PTR [rsp+68], ebx
	imul	eax, DWORD PTR [rbp+48]
	cdqe
	lea	r14, [rax+8]
	mov	QWORD PTR [rsp], rax
	add	rax, 16
	mov	QWORD PTR [rsp-16], rax
	lea	eax, [0+rbx*4]
	mov	DWORD PTR [rsp+36], eax
	lea	eax, [0+r11*4]
	mov	DWORD PTR [rsp+48], eax
	lea	eax, [r11+r11]
	mov	DWORD PTR [rsp+64], eax
	mov	eax, r10d
	imul	eax, r9d
	mov	QWORD PTR [rsp-8], r14
	cdqe
	sal	rax, 2
	mov	QWORD PTR [rsp+96], rax
	lea	rax, [rdi+rdx*4]
	mov	QWORD PTR [rsp+8], rax
	movsx	rax, ecx
	lea	r8, [0+rax*4]
	movsx	rax, r9d
	add	rax, rdx
	lea	rax, [rdi+rax*4]
	mov	QWORD PTR [rsp+16], rax
	lea	eax, [r9+r9]
	cdqe
	add	rax, rdx
	lea	rax, [rdi+rax*4]
	mov	QWORD PTR [rsp+24], rax
	lea	eax, [rbx+rbx]
	mov	DWORD PTR [rsp+52], eax
	movsx	rax, esi
	mov	QWORD PTR [rsp+72], rax
	.p2align 4,,10
	.p2align 3
.L43:
	mov	eax, DWORD PTR [rbp+40]
	test	eax, eax
	jle	.L58
	mov	eax, DWORD PTR [rsp+32]
	movsx	rsi, DWORD PTR [rsp+60]
	mov	r10, QWORD PTR [rsp+72]
	mov	ecx, eax
	mov	r9, QWORD PTR [rsp+80]
	add	ecx, esi
	movsx	rdx, DWORD PTR [rsp+64]
	lea	rdi, [r10+rsi]
	movsx	rcx, ecx
	lea	rbx, [r9+rdi*4]
	lea	rdi, [r10+rcx]
	lea	r11, [r9+rdi*4]
	lea	rdi, [r10+rdx]
	add	eax, edx
	lea	r10, [r9+rdi*4]
	mov	rdi, QWORD PTR [rsp+72]
	cdqe
	add	rdi, rax
	lea	r15, [r9+rsi*4]
	lea	r14, [r9+rcx*4]
	lea	r13, [r9+rdx*4]
	lea	r12, [r9+rax*4]
	lea	r9, [r9+rdi*4]
	mov	rdi, QWORD PTR [rsp+80]
	add	rsi, QWORD PTR [rsp+88]
	lea	rdi, [rdi+rsi*4]
	mov	rsi, QWORD PTR [rsp+80]
	add	rax, QWORD PTR [rsp+88]
	add	rcx, QWORD PTR [rsp+88]
	add	rdx, QWORD PTR [rsp+88]
	lea	rcx, [rsi+rcx*4]
	lea	rdx, [rsi+rdx*4]
	lea	rsi, [rsi+rax*4]
	mov	DWORD PTR [rsp+108], 0
	mov	QWORD PTR [rsp+112], rsi
	vxorps	xmm12, xmm12, xmm12
	mov	QWORD PTR [rsp+120], rcx
	mov	QWORD PTR [rsp+128], rdx
	mov	rcx, QWORD PTR [rsp+24]
	mov	rdx, QWORD PTR [rsp+16]
	mov	rax, QWORD PTR [rsp+8]
	vmovaps	ymm15, ymm12
	vmovaps	ymm11, ymm12
	vmovaps	ymm8, ymm12
	vmovaps	ymm9, ymm12
	vmovaps	ymm2, ymm12
	vmovaps	ymm3, ymm12
	vmovaps	ymm4, ymm12
	vmovaps	ymm10, ymm12
	vmovaps	ymm0, ymm12
	vmovaps	ymm1, ymm12
	vmovaps	ymm5, ymm12
	.p2align 4,,10
	.p2align 3
.L44:
	vmovups	ymm13, YMMWORD PTR [rax]
	vmovups	ymm7, YMMWORD PTR [rax+32]
	vmovups	ymm6, YMMWORD PTR [rax+64]
	vbroadcastss	ymm14, DWORD PTR [r15]
	vfmadd231ps	ymm8, ymm6, ymm14
	vfmadd231ps	ymm5, ymm13, ymm14
	vfmadd231ps	ymm4, ymm7, ymm14
	vbroadcastss	ymm14, DWORD PTR [r14]
	vfmadd231ps	ymm1, ymm13, ymm14
	vfmadd231ps	ymm3, ymm7, ymm14
	vfmadd132ps	ymm14, ymm11, ymm6
	vbroadcastss	ymm11, DWORD PTR [r13+0]
	vfmadd231ps	ymm0, ymm13, ymm11
	vfmadd231ps	ymm2, ymm7, ymm11
	vfmadd231ps	ymm15, ymm6, ymm11
	vbroadcastss	ymm11, DWORD PTR [r12]
	vfmadd231ps	ymm9, ymm7, ymm11
	vfmadd231ps	ymm10, ymm13, ymm11
	vmovups	ymm7, YMMWORD PTR [rax+36]
	vmovups	ymm13, YMMWORD PTR [rax+4]
	vfmadd132ps	ymm11, ymm12, ymm6
	vmovups	ymm12, YMMWORD PTR [rax+68]
	vbroadcastss	ymm6, DWORD PTR [r15+4]
	vfmadd231ps	ymm5, ymm13, ymm6
	vfmadd231ps	ymm4, ymm7, ymm6
	vfmadd132ps	ymm6, ymm8, ymm12
	vbroadcastss	ymm8, DWORD PTR [r14+4]
	vfmadd231ps	ymm1, ymm13, ymm8
	vfmadd231ps	ymm3, ymm7, ymm8
	vfmadd132ps	ymm8, ymm14, ymm12
	vbroadcastss	ymm14, DWORD PTR [r13+4]
	vfmadd231ps	ymm0, ymm13, ymm14
	vfmadd231ps	ymm2, ymm7, ymm14
	vfmadd231ps	ymm15, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r12+4]
	vfmadd132ps	ymm7, ymm9, ymm14
	vfmadd231ps	ymm10, ymm13, ymm14
	vmovups	ymm9, YMMWORD PTR [rax+40]
	vmovups	ymm13, YMMWORD PTR [rax+8]
	vfmadd132ps	ymm14, ymm11, ymm12
	vmovups	ymm12, YMMWORD PTR [rax+72]
	vbroadcastss	ymm11, DWORD PTR [r15+8]
	add	r15, r8
	vfmadd231ps	ymm5, ymm13, ymm11
	vfmadd231ps	ymm4, ymm9, ymm11
	vfmadd132ps	ymm11, ymm6, ymm12
	vbroadcastss	ymm6, DWORD PTR [r14+8]
	add	r14, r8
	vfmadd231ps	ymm1, ymm13, ymm6
	vfmadd231ps	ymm3, ymm9, ymm6
	vfmadd132ps	ymm6, ymm8, ymm12
	vbroadcastss	ymm8, DWORD PTR [r13+8]
	add	r13, r8
	vfmadd231ps	ymm0, ymm13, ymm8
	vfmadd231ps	ymm2, ymm9, ymm8
	vfmadd231ps	ymm15, ymm12, ymm8
	vbroadcastss	ymm8, DWORD PTR [r12+8]
	add	r12, r8
	vfmadd132ps	ymm9, ymm7, ymm8
	vfmadd231ps	ymm10, ymm13, ymm8
	vmovups	ymm7, YMMWORD PTR [rdx+32]
	vmovups	ymm13, YMMWORD PTR [rdx]
	vfmadd132ps	ymm8, ymm14, ymm12
	vmovups	ymm12, YMMWORD PTR [rdx+64]
	vbroadcastss	ymm14, DWORD PTR [rbx]
	vfmadd231ps	ymm5, ymm13, ymm14
	vfmadd231ps	ymm4, ymm7, ymm14
	vfmadd132ps	ymm14, ymm11, ymm12
	vbroadcastss	ymm11, DWORD PTR [r11]
	vfmadd231ps	ymm1, ymm13, ymm11
	vfmadd231ps	ymm3, ymm7, ymm11
	vfmadd132ps	ymm11, ymm6, ymm12
	vbroadcastss	ymm6, DWORD PTR [r10]
	vfmadd231ps	ymm0, ymm13, ymm6
	vfmadd231ps	ymm2, ymm7, ymm6
	vfmadd231ps	ymm15, ymm12, ymm6
	vbroadcastss	ymm6, DWORD PTR [r9]
	vfmadd132ps	ymm7, ymm9, ymm6
	vfmadd231ps	ymm10, ymm13, ymm6
	vmovups	ymm9, YMMWORD PTR [rdx+36]
	vmovups	ymm13, YMMWORD PTR [rdx+4]
	vfmadd132ps	ymm6, ymm8, ymm12
	vmovups	ymm12, YMMWORD PTR [rdx+68]
	vbroadcastss	ymm8, DWORD PTR [rbx+4]
	vfmadd231ps	ymm5, ymm13, ymm8
	vfmadd231ps	ymm4, ymm9, ymm8
	vfmadd132ps	ymm8, ymm14, ymm12
	vbroadcastss	ymm14, DWORD PTR [r11+4]
	mov	rsi, QWORD PTR [rsp+120]
	vfmadd231ps	ymm1, ymm13, ymm14
	vfmadd231ps	ymm3, ymm9, ymm14
	vfmadd132ps	ymm14, ymm11, ymm12
	vbroadcastss	ymm11, DWORD PTR [r10+4]
	vfmadd231ps	ymm0, ymm13, ymm11
	vfmadd231ps	ymm2, ymm9, ymm11
	vfmadd231ps	ymm15, ymm12, ymm11
	vbroadcastss	ymm11, DWORD PTR [r9+4]
	vfmadd132ps	ymm9, ymm7, ymm11
	vfmadd231ps	ymm10, ymm13, ymm11
	vmovups	ymm7, YMMWORD PTR [rdx+40]
	vmovups	ymm13, YMMWORD PTR [rdx+8]
	vfmadd132ps	ymm11, ymm6, ymm12
	vmovups	ymm12, YMMWORD PTR [rdx+72]
	vbroadcastss	ymm6, DWORD PTR [rbx+8]
	add	rbx, r8
	vfmadd231ps	ymm5, ymm13, ymm6
	vfmadd231ps	ymm4, ymm7, ymm6
	vfmadd132ps	ymm6, ymm8, ymm12
	vbroadcastss	ymm8, DWORD PTR [r11+8]
	add	r11, r8
	vfmadd231ps	ymm1, ymm13, ymm8
	vfmadd231ps	ymm3, ymm7, ymm8
	vfmadd132ps	ymm8, ymm14, ymm12
	vbroadcastss	ymm14, DWORD PTR [r10+8]
	add	r10, r8
	vfmadd231ps	ymm0, ymm13, ymm14
	vfmadd231ps	ymm2, ymm7, ymm14
	vfmadd231ps	ymm15, ymm12, ymm14
	vbroadcastss	ymm14, DWORD PTR [r9+8]
	add	r9, r8
	vfmadd132ps	ymm7, ymm9, ymm14
	vfmadd231ps	ymm10, ymm13, ymm14
	vbroadcastss	ymm9, DWORD PTR [rdi]
	vmovups	ymm13, YMMWORD PTR [rcx+64]
	vfmadd132ps	ymm14, ymm11, ymm12
	vmovups	ymm12, YMMWORD PTR [rcx]
	vmovups	ymm11, YMMWORD PTR [rcx+32]
	vfmadd231ps	ymm5, ymm12, ymm9
	vfmadd231ps	ymm4, ymm11, ymm9
	vfmadd132ps	ymm9, ymm6, ymm13
	vbroadcastss	ymm6, DWORD PTR [rsi]
	mov	rsi, QWORD PTR [rsp+128]
	vfmadd231ps	ymm8, ymm13, ymm6
	vfmadd231ps	ymm1, ymm12, ymm6
	vfmadd231ps	ymm3, ymm11, ymm6
	vbroadcastss	ymm6, DWORD PTR [rsi]
	mov	rsi, QWORD PTR [rsp+112]
	vfmadd231ps	ymm0, ymm12, ymm6
	vfmadd231ps	ymm2, ymm11, ymm6
	vfmadd231ps	ymm15, ymm13, ymm6
	vbroadcastss	ymm6, DWORD PTR [rsi]
	mov	rsi, QWORD PTR [rsp+120]
	vfmadd132ps	ymm11, ymm7, ymm6
	vfmadd231ps	ymm10, ymm12, ymm6
	vmovups	ymm7, YMMWORD PTR [rcx+36]
	vmovups	ymm12, YMMWORD PTR [rcx+68]
	vfmadd231ps	ymm14, ymm13, ymm6
	vbroadcastss	ymm6, DWORD PTR [rdi+4]
	vfmadd231ps	ymm5, ymm6, YMMWORD PTR [rcx+4]
	vfmadd231ps	ymm4, ymm7, ymm6
	vfmadd132ps	ymm6, ymm9, ymm12
	vmovaps	ymm13, ymm6
	vbroadcastss	ymm6, DWORD PTR [rsi+4]
	mov	rsi, QWORD PTR [rsp+128]
	vfmadd231ps	ymm1, ymm6, YMMWORD PTR [rcx+4]
	vfmadd231ps	ymm3, ymm7, ymm6
	vfmadd132ps	ymm6, ymm8, ymm12
	vmovaps	ymm9, ymm6
	vbroadcastss	ymm6, DWORD PTR [rsi+4]
	mov	rsi, QWORD PTR [rsp+112]
	vfmadd231ps	ymm0, ymm6, YMMWORD PTR [rcx+4]
	vfmadd231ps	ymm2, ymm7, ymm6
	vfmadd231ps	ymm15, ymm12, ymm6
	vbroadcastss	ymm6, DWORD PTR [rsi+4]
	vfmadd231ps	ymm10, ymm6, YMMWORD PTR [rcx+4]
	mov	rsi, QWORD PTR [rsp+120]
	vfmadd132ps	ymm7, ymm11, ymm6
	vbroadcastss	ymm11, DWORD PTR [rsi+8]
	mov	rsi, QWORD PTR [rsp+128]
	vfmadd231ps	ymm14, ymm12, ymm6
	vbroadcastss	ymm6, DWORD PTR [rsi+8]
	vmovups	ymm12, YMMWORD PTR [rcx+72]
	mov	rsi, QWORD PTR [rsp+112]
	vfmadd231ps	ymm0, ymm6, YMMWORD PTR [rcx+8]
	vfmadd231ps	ymm2, ymm6, YMMWORD PTR [rcx+40]
	vfmadd231ps	ymm15, ymm12, ymm6
	vbroadcastss	ymm6, DWORD PTR [rsi+8]
	vbroadcastss	ymm8, DWORD PTR [rdi+8]
	inc	DWORD PTR [rsp+108]
	vfmadd231ps	ymm7, ymm6, YMMWORD PTR [rcx+40]
	mov	rsi, QWORD PTR [rsp+96]
	vfmadd231ps	ymm5, ymm8, YMMWORD PTR [rcx+8]
	vfmadd231ps	ymm4, ymm8, YMMWORD PTR [rcx+40]
	vfmadd231ps	ymm1, ymm11, YMMWORD PTR [rcx+8]
	vfmadd231ps	ymm3, ymm11, YMMWORD PTR [rcx+40]
	vfmadd231ps	ymm10, ymm6, YMMWORD PTR [rcx+8]
	add	rax, rsi
	add	rdx, rsi
	add	rcx, rsi
	mov	esi, DWORD PTR [rsp+108]
	vfmadd132ps	ymm11, ymm9, ymm12
	vfmadd132ps	ymm8, ymm13, ymm12
	vmovaps	ymm9, ymm7
	vfmadd132ps	ymm12, ymm14, ymm6
	add	rdi, r8
	add	QWORD PTR [rsp+120], r8
	add	QWORD PTR [rsp+128], r8
	add	QWORD PTR [rsp+112], r8
	cmp	DWORD PTR [rbp+40], esi
	jne	.L44
.L49:
	mov	edx, DWORD PTR [rbp+72]
	test	edx, edx
	jle	.L45
	mov	ecx, DWORD PTR [rsp+68]
	mov	esi, DWORD PTR [rsp+56]
	mov	eax, ecx
	mov	rbx, QWORD PTR [rsp]
	sub	eax, esi
	mov	rdi, QWORD PTR [rsp+40]
	vmovdqa	ymm7, YMMWORD PTR [rsp-56]
	movsx	rdx, eax
	add	rdx, rbx
	vmaskmovps	YMMWORD PTR [rdi+rdx*4], ymm7, ymm5
	movsx	rdx, ecx
	add	rdx, rbx
	vmaskmovps	YMMWORD PTR [rdi+rdx*4], ymm7, ymm1
	add	eax, DWORD PTR [rsp+52]
	movsx	rdx, eax
	add	eax, esi
	cdqe
	add	rdx, rbx
	add	rax, rbx
	vmaskmovps	YMMWORD PTR [rdi+rdx*4], ymm7, ymm0
	vmaskmovps	YMMWORD PTR [rdi+rax*4], ymm7, ymm10
.L45:
	cmp	DWORD PTR [rbp+72], 8
	jle	.L46
	mov	ecx, DWORD PTR [rsp+68]
	mov	esi, DWORD PTR [rsp+56]
	mov	eax, ecx
	mov	rdi, QWORD PTR [rsp-8]
	sub	eax, esi
	mov	rbx, QWORD PTR [rsp+40]
	vmovdqa	ymm0, YMMWORD PTR [rsp-88]
	movsx	rdx, eax
	add	rdx, rdi
	vmaskmovps	YMMWORD PTR [rbx+rdx*4], ymm0, ymm4
	movsx	rdx, ecx
	add	rdx, rdi
	vmaskmovps	YMMWORD PTR [rbx+rdx*4], ymm0, ymm3
	add	eax, DWORD PTR [rsp+52]
	movsx	rdx, eax
	add	eax, esi
	cdqe
	add	rdx, rdi
	add	rax, rdi
	vmaskmovps	YMMWORD PTR [rbx+rdx*4], ymm0, ymm2
	vmaskmovps	YMMWORD PTR [rbx+rax*4], ymm0, ymm9
.L46:
	cmp	DWORD PTR [rbp+72], 16
	jle	.L47
	mov	ecx, DWORD PTR [rsp+68]
	mov	esi, DWORD PTR [rsp+56]
	mov	eax, ecx
	mov	rdi, QWORD PTR [rsp-16]
	sub	eax, esi
	mov	rbx, QWORD PTR [rsp+40]
	vmovdqa	ymm2, YMMWORD PTR [rsp-120]
	movsx	rdx, eax
	add	rdx, rdi
	vmaskmovps	YMMWORD PTR [rbx+rdx*4], ymm2, ymm8
	movsx	rdx, ecx
	add	rdx, rdi
	vmaskmovps	YMMWORD PTR [rbx+rdx*4], ymm2, ymm11
	add	eax, DWORD PTR [rsp+52]
	movsx	rdx, eax
	add	eax, esi
	cdqe
	add	rdx, rdi
	add	rax, rdi
	vmaskmovps	YMMWORD PTR [rbx+rdx*4], ymm2, ymm15
	vmaskmovps	YMMWORD PTR [rbx+rax*4], ymm2, ymm12
.L47:
	add	DWORD PTR [rsp+104], 4
	mov	edi, DWORD PTR [rsp+36]
	add	DWORD PTR [rsp+68], edi
	mov	eax, DWORD PTR [rsp+104]
	mov	edi, DWORD PTR [rsp+48]
	add	DWORD PTR [rsp+60], edi
	add	DWORD PTR [rsp+64], edi
	cmp	DWORD PTR [rbp+48], eax
	jg	.L43
.L55:
	vzeroupper
.L56:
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
.L58:
	.cfi_restore_state
	vxorps	xmm12, xmm12, xmm12
	vmovaps	ymm15, ymm12
	vmovaps	ymm11, ymm12
	vmovaps	ymm8, ymm12
	vmovaps	ymm9, ymm12
	vmovaps	ymm2, ymm12
	vmovaps	ymm3, ymm12
	vmovaps	ymm4, ymm12
	vmovaps	ymm10, ymm12
	vmovaps	ymm0, ymm12
	vmovaps	ymm1, ymm12
	vmovaps	ymm5, ymm12
	jmp	.L49
	.cfi_endproc
.LFE5164:
	.size	tile_k3_remainder, .-tile_k3_remainder
	.p2align 4,,15
	.globl	pack_pad
	.type	pack_pad, @function
pack_pad:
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
	sub	rsp, 40
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	mov	QWORD PTR [rsp+8], rsi
	mov	DWORD PTR [rsp+24], edx
	mov	DWORD PTR [rsp+28], r8d
	test	ecx, ecx
	jle	.L114
	test	r8d, r8d
	jle	.L114
	movsx	rbx, r8d
	mov	rax, rbx
	neg	rax
	sal	rax, 2
	mov	QWORD PTR [rsp-88], rax
	lea	rax, [0+rbx*4]
	mov	r14, rax
	mov	QWORD PTR [rsp-120], rax
	movsx	rax, DWORD PTR [rsp+24]
	mov	rdx, rbx
	mov	r11, rax
	mov	QWORD PTR [rsp-104], rax
	lea	rax, [rax+rax*2]
	lea	esi, [r11-1]
	sal	rax, 7
	mov	r13, rsi
	mov	QWORD PTR [rsp+16], rax
	lea	rax, [0+rsi*4]
	sub	r13, rax
	lea	r9, [rsi+rsi*2]
	sal	r13, 7
	mov	QWORD PTR [rsp-80], rbx
	sal	r9, 7
	lea	rbx, [rdi+384]
	mov	rax, r14
	lea	r15d, [rcx-1]
	movsx	r8, ecx
	mov	QWORD PTR [rsp-96], rbx
	add	r9, rbx
	vmovdqa	ymm15, YMMWORD PTR .LC0[rip]
	lea	rbx, [r13-384]
	mov	QWORD PTR [rsp-112], rsi
	imul	r8, r14
	mov	DWORD PTR [rsp-24], r15d
	mov	QWORD PTR [rsp-40], r13
	mov	QWORD PTR [rsp+32], rbx
	mov	r10d, edx
	xor	esi, esi
	xor	r14d, r14d
	xor	r12d, r12d
	vxorps	xmm0, xmm0, xmm0
	mov	r15d, edx
	mov	r13, rax
	mov	ebx, r11d
	.p2align 4,,10
	.p2align 3
.L88:
	test	ebx, ebx
	jle	.L74
	test	esi, esi
	lea	edx, [rsi-1]
	cmove	edx, r12d
	mov	r11d, r15d
	sub	r11d, edx
	lea	eax, [r11-8]
	vmovd	xmm12, eax
	lea	eax, [r11-16]
	vmovd	xmm11, eax
	lea	eax, [r11-24]
	vmovd	xmm10, eax
	xor	eax, eax
	test	esi, esi
	setne	al
	vmovdqa	xmm9, XMMWORD PTR .LC3[rip]
	neg	eax
	vpinsrd	xmm9, xmm9, eax, 1
	vmovd	xmm13, r11d
	mov	rax, QWORD PTR [rsp+32]
	mov	rdi, QWORD PTR [rsp+8]
	vpbroadcastd	ymm13, xmm13
	vpbroadcastd	ymm12, xmm12
	vpbroadcastd	ymm11, xmm11
	vpbroadcastd	ymm10, xmm10
	movsx	rdx, edx
	vpcmpgtd	ymm13, ymm13, ymm15
	vpcmpgtd	ymm12, ymm12, ymm15
	vpcmpgtd	ymm11, ymm11, ymm15
	vpcmpgtd	ymm10, ymm10, ymm15
	vmovdqa	xmm9, xmm9
	add	rax, r9
	lea	rdx, [rdi+rdx*4]
	jmp	.L71
	.p2align 4,,10
	.p2align 3
.L63:
	lea	rdi, [rdx+r13]
	cmp	r10d, 24
	jg	.L67
	test	r11d, r11d
	jle	.L95
	vmaskmovps	ymm14, ymm13, YMMWORD PTR [rdx]
	test	rdi, rdi
	je	.L66
	vmaskmovps	ymm4, ymm13, YMMWORD PTR [rdi]
	cmp	r11d, 8
	jle	.L117
	vmaskmovps	ymm7, ymm12, YMMWORD PTR [rdx+32]
	vmaskmovps	ymm5, ymm12, YMMWORD PTR [rdi+32]
	cmp	r11d, 16
	jle	.L118
	vmaskmovps	ymm6, ymm11, YMMWORD PTR [rdx+64]
	vmaskmovps	ymm3, ymm11, YMMWORD PTR [rdi+64]
	cmp	r11d, 24
	jle	.L119
	vmaskmovps	ymm2, ymm10, YMMWORD PTR [rdx+96]
	vmaskmovps	ymm1, ymm10, YMMWORD PTR [rdi+96]
.L65:
	test	esi, esi
	je	.L120
.L69:
	vmovups	YMMWORD PTR [rax], ymm0
	vmovups	YMMWORD PTR [rax+32], ymm0
	vmovups	YMMWORD PTR [rax+64], ymm0
	vmovups	YMMWORD PTR [rax+96], ymm0
	vmovups	YMMWORD PTR [rax+128], ymm14
	vmovups	YMMWORD PTR [rax+160], ymm7
	vmovups	YMMWORD PTR [rax+192], ymm6
	vmovups	YMMWORD PTR [rax+224], ymm2
	vmovups	YMMWORD PTR [rax+256], ymm4
	vmovups	YMMWORD PTR [rax+288], ymm5
	vmovups	YMMWORD PTR [rax+320], ymm3
	vmovups	YMMWORD PTR [rax+352], ymm1
	add	rax, 384
	add	rdx, r8
	cmp	rax, r9
	je	.L74
.L71:
	cmp	ecx, 1
	jne	.L63
	cmp	r10d, 24
	jle	.L121
	vxorps	xmm1, xmm1, xmm1
	vmovups	ymm14, YMMWORD PTR [rdx]
	vmovups	ymm7, YMMWORD PTR [rdx+32]
	vmovups	ymm6, YMMWORD PTR [rdx+64]
	vmaskmovps	ymm2, ymm9, YMMWORD PTR [rdx+96]
	vmovaps	ymm3, ymm1
	vmovaps	ymm5, ymm1
	vmovaps	ymm4, ymm1
	test	esi, esi
	jne	.L69
	.p2align 4,,10
	.p2align 3
.L120:
	vpxor	xmm8, xmm8, xmm8
	mov	DWORD PTR [rax], 0x00000000
	vmovups	YMMWORD PTR [rax+4], ymm0
	vmovups	YMMWORD PTR [rax+36], ymm0
	vmovups	YMMWORD PTR [rax+68], ymm0
	mov	DWORD PTR [rax+100], 0x00000000
	vmovups	XMMWORD PTR [rax+104], xmm8
	mov	QWORD PTR [rax+120], 0
	mov	DWORD PTR [rax+128], 0x00000000
	vmovups	YMMWORD PTR [rax+132], ymm14
	vmovups	YMMWORD PTR [rax+164], ymm7
	vmovups	YMMWORD PTR [rax+196], ymm6
	vmovss	DWORD PTR [rax+228], xmm2
	vmovups	XMMWORD PTR [rax+232], xmm8
	mov	QWORD PTR [rax+248], 0
	mov	DWORD PTR [rax+256], 0x00000000
	vmovups	YMMWORD PTR [rax+260], ymm4
	vmovups	YMMWORD PTR [rax+292], ymm5
	vmovups	YMMWORD PTR [rax+324], ymm3
	vmovss	DWORD PTR [rax+356], xmm1
	vmovups	XMMWORD PTR [rax+360], xmm8
	mov	QWORD PTR [rax+376], 0
	add	rax, 384
	add	rdx, r8
	cmp	rax, r9
	jne	.L71
	.p2align 4,,10
	.p2align 3
.L74:
	add	esi, 24
	inc	r14
	add	r9, QWORD PTR [rsp+16]
	sub	r10d, 24
	cmp	r15d, esi
	jg	.L88
	mov	r15d, DWORD PTR [rsp-24]
	mov	QWORD PTR [rsp-32], r14
	mov	r13, QWORD PTR [rsp-40]
	cmp	ecx, 1
	je	.L113
	mov	rax, QWORD PTR [rsp-80]
	mov	QWORD PTR [rsp-40], 0
	lea	rbx, [0+rax*8]
	mov	QWORD PTR [rsp-48], rax
	mov	rax, QWORD PTR [rsp-88]
	mov	QWORD PTR [rsp-72], rbx
	mov	QWORD PTR [rsp-64], rax
	lea	rax, [r13-384]
	mov	QWORD PTR [rsp-56], rax
	mov	r12d, 2
	mov	ebx, 1
	.p2align 4,,10
	.p2align 3
.L86:
	mov	rax, QWORD PTR [rsp-32]
	mov	r13, QWORD PTR [rsp-64]
	imul	rax, QWORD PTR [rsp-104]
	xor	r9d, r9d
	xor	r14d, r14d
	add	rax, QWORD PTR [rsp-112]
	lea	r10, [rax+rax*2]
	mov	eax, DWORD PTR [rsp+28]
	sal	r10, 7
	mov	DWORD PTR [rsp+32], eax
	add	r10, QWORD PTR [rsp-96]
	add	r13, QWORD PTR [rsp-72]
	.p2align 4,,10
	.p2align 3
.L85:
	mov	eax, DWORD PTR [rsp+24]
	test	eax, eax
	jle	.L76
	test	r9d, r9d
	mov	edi, 0
	lea	eax, [r9-1]
	cmove	eax, edi
	mov	r11d, DWORD PTR [rsp+28]
	movsx	rdx, eax
	sub	r11d, eax
	lea	eax, [r11-8]
	vmovd	xmm14, eax
	lea	eax, [r11-16]
	vmovd	xmm13, eax
	lea	eax, [r11-24]
	vmovd	xmm0, eax
	xor	eax, eax
	test	r9d, r9d
	setne	al
	vpbroadcastd	ymm0, xmm0
	vmovdqa	xmm12, XMMWORD PTR .LC3[rip]
	neg	eax
	vpcmpgtd	ymm7, ymm0, YMMWORD PTR .LC0[rip]
	mov	rdi, QWORD PTR [rsp-40]
	vpinsrd	xmm12, xmm12, eax, 1
	mov	rsi, QWORD PTR [rsp+8]
	vmovd	xmm15, r11d
	mov	rax, QWORD PTR [rsp-56]
	lea	rdi, [rdi+rdx*4]
	vpbroadcastd	ymm15, xmm15
	vpbroadcastd	ymm14, xmm14
	vpbroadcastd	ymm13, xmm13
	add	rdx, QWORD PTR [rsp-48]
	vpcmpgtd	ymm15, ymm15, YMMWORD PTR .LC0[rip]
	vpcmpgtd	ymm14, ymm14, YMMWORD PTR .LC0[rip]
	vpcmpgtd	ymm13, ymm13, YMMWORD PTR .LC0[rip]
	vmovdqa	YMMWORD PTR [rsp-24], ymm7
	vmovdqa	xmm12, xmm12
	add	rax, r10
	add	rdi, rsi
	lea	rdx, [rsi+rdx*4]
	jmp	.L84
	.p2align 4,,10
	.p2align 3
.L78:
	cmp	DWORD PTR [rsp+32], 24
	jg	.L81
	test	r11d, r11d
	jle	.L102
	vmaskmovps	ymm9, ymm15, YMMWORD PTR [rdi]
	vmaskmovps	ymm8, ymm15, YMMWORD PTR [rdx]
	vmaskmovps	ymm5, ymm15, YMMWORD PTR [rsi]
	cmp	r11d, 8
	jle	.L103
	vmaskmovps	ymm11, ymm14, YMMWORD PTR [rdi+32]
	vmaskmovps	ymm10, ymm14, YMMWORD PTR [rdx+32]
	vmaskmovps	ymm4, ymm14, YMMWORD PTR [rsi+32]
	cmp	r11d, 16
	jle	.L104
	vmaskmovps	ymm7, ymm13, YMMWORD PTR [rdi+64]
	vmaskmovps	ymm6, ymm13, YMMWORD PTR [rdx+64]
	vmaskmovps	ymm3, ymm13, YMMWORD PTR [rsi+64]
	cmp	r11d, 24
	jle	.L105
	vmovdqa	ymm0, YMMWORD PTR [rsp-24]
	vmaskmovps	ymm2, ymm0, YMMWORD PTR [rdi+96]
	vmaskmovps	ymm1, ymm0, YMMWORD PTR [rdx+96]
	vmaskmovps	ymm0, ymm0, YMMWORD PTR [rsi+96]
	.p2align 4,,10
	.p2align 3
.L80:
	test	r9d, r9d
	je	.L122
.L82:
	vmovups	YMMWORD PTR [rax], ymm9
	vmovups	YMMWORD PTR [rax+32], ymm11
	vmovups	YMMWORD PTR [rax+64], ymm7
	vmovups	YMMWORD PTR [rax+96], ymm2
	vmovups	YMMWORD PTR [rax+128], ymm8
	vmovups	YMMWORD PTR [rax+160], ymm10
	vmovups	YMMWORD PTR [rax+192], ymm6
	vmovups	YMMWORD PTR [rax+224], ymm1
	vmovups	YMMWORD PTR [rax+256], ymm5
	vmovups	YMMWORD PTR [rax+288], ymm4
	vmovups	YMMWORD PTR [rax+320], ymm3
	vmovups	YMMWORD PTR [rax+352], ymm0
.L83:
	add	rax, 384
	add	rdi, r8
	add	rdx, r8
	cmp	rax, r10
	je	.L76
.L84:
	lea	rsi, [r13+0+rdx]
	cmp	ecx, r12d
	cmovle	rsi, r14
	cmp	r15d, ebx
	jne	.L78
	cmp	DWORD PTR [rsp+32], 24
	jg	.L79
	test	r11d, r11d
	jle	.L102
	vmaskmovps	ymm9, ymm15, YMMWORD PTR [rdi]
	vmaskmovps	ymm8, ymm15, YMMWORD PTR [rdx]
	cmp	r11d, 8
	jle	.L99
	vmaskmovps	ymm11, ymm14, YMMWORD PTR [rdi+32]
	vmaskmovps	ymm10, ymm14, YMMWORD PTR [rdx+32]
	cmp	r11d, 16
	jle	.L100
	vmaskmovps	ymm7, ymm13, YMMWORD PTR [rdi+64]
	vmaskmovps	ymm6, ymm13, YMMWORD PTR [rdx+64]
	cmp	r11d, 24
	jle	.L101
	vmovdqa	ymm4, YMMWORD PTR [rsp-24]
	vxorps	xmm0, xmm0, xmm0
	vmaskmovps	ymm2, ymm4, YMMWORD PTR [rdi+96]
	vmaskmovps	ymm1, ymm4, YMMWORD PTR [rdx+96]
	vmovaps	ymm3, ymm0
	vmovaps	ymm4, ymm0
	vmovaps	ymm5, ymm0
	test	r9d, r9d
	jne	.L82
	.p2align 4,,10
	.p2align 3
.L122:
	vmovss	DWORD PTR [rax+100], xmm2
	vpxor	xmm2, xmm2, xmm2
	mov	DWORD PTR [rax], 0x00000000
	vmovups	YMMWORD PTR [rax+4], ymm9
	vmovups	YMMWORD PTR [rax+36], ymm11
	vmovups	YMMWORD PTR [rax+68], ymm7
	vmovups	XMMWORD PTR [rax+104], xmm2
	mov	QWORD PTR [rax+120], 0
	mov	DWORD PTR [rax+128], 0x00000000
	vmovups	YMMWORD PTR [rax+132], ymm8
	vmovups	YMMWORD PTR [rax+164], ymm10
	vmovups	YMMWORD PTR [rax+196], ymm6
	vmovss	DWORD PTR [rax+228], xmm1
	vmovups	XMMWORD PTR [rax+232], xmm2
	mov	QWORD PTR [rax+248], 0
	mov	DWORD PTR [rax+256], 0x00000000
	vmovups	YMMWORD PTR [rax+260], ymm5
	vmovups	YMMWORD PTR [rax+292], ymm4
	vmovups	YMMWORD PTR [rax+324], ymm3
	vmovss	DWORD PTR [rax+356], xmm0
	vmovups	XMMWORD PTR [rax+360], xmm2
	mov	QWORD PTR [rax+376], 0
	jmp	.L83
	.p2align 4,,10
	.p2align 3
.L67:
	vmovups	ymm14, YMMWORD PTR [rdx]
	vmovups	ymm7, YMMWORD PTR [rdx+32]
	vmovups	ymm6, YMMWORD PTR [rdx+64]
	vmaskmovps	ymm2, ymm9, YMMWORD PTR [rdx+96]
	test	rdi, rdi
	je	.L96
	vmovups	ymm4, YMMWORD PTR [rdi]
	vmovups	ymm5, YMMWORD PTR [rdi+32]
	vmovups	ymm3, YMMWORD PTR [rdi+64]
	vmaskmovps	ymm1, ymm9, YMMWORD PTR [rdi+96]
	jmp	.L65
	.p2align 4,,10
	.p2align 3
.L81:
	vmovups	ymm9, YMMWORD PTR [rdi]
	vmovups	ymm11, YMMWORD PTR [rdi+32]
	vmovups	ymm7, YMMWORD PTR [rdi+64]
	vmaskmovps	ymm2, ymm12, YMMWORD PTR [rdi+96]
	vmovups	ymm8, YMMWORD PTR [rdx]
	vmovups	ymm10, YMMWORD PTR [rdx+32]
	vmovups	ymm6, YMMWORD PTR [rdx+64]
	vmaskmovps	ymm1, ymm12, YMMWORD PTR [rdx+96]
	vmovups	ymm5, YMMWORD PTR [rsi]
	vmovups	ymm4, YMMWORD PTR [rsi+32]
	vmovups	ymm3, YMMWORD PTR [rsi+64]
	vmaskmovps	ymm0, ymm12, YMMWORD PTR [rsi+96]
	jmp	.L80
	.p2align 4,,10
	.p2align 3
.L102:
	vxorps	xmm0, xmm0, xmm0
	vmovaps	ymm3, ymm0
	vmovaps	ymm4, ymm0
	vmovaps	ymm5, ymm0
	vmovaps	ymm1, ymm0
	vmovaps	ymm6, ymm0
	vmovaps	ymm10, ymm0
	vmovaps	ymm8, ymm0
	vmovaps	ymm2, ymm0
	vmovaps	ymm7, ymm0
	vmovaps	ymm11, ymm0
	vmovaps	ymm9, ymm0
	jmp	.L80
	.p2align 4,,10
	.p2align 3
.L76:
	add	r9d, 24
	inc	QWORD PTR [rsp-32]
	add	r10, QWORD PTR [rsp+16]
	sub	DWORD PTR [rsp+32], 24
	cmp	DWORD PTR [rsp+28], r9d
	jg	.L85
	mov	rdi, QWORD PTR [rsp-88]
	inc	ebx
	add	QWORD PTR [rsp-64], rdi
	mov	rdi, QWORD PTR [rsp-120]
	inc	r12d
	add	QWORD PTR [rsp-72], rdi
	add	QWORD PTR [rsp-40], rdi
	mov	rdi, QWORD PTR [rsp-80]
	add	QWORD PTR [rsp-48], rdi
	cmp	ecx, ebx
	jne	.L86
.L113:
	vzeroupper
.L114:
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
.L79:
	.cfi_restore_state
	vxorps	xmm0, xmm0, xmm0
	vmovups	ymm9, YMMWORD PTR [rdi]
	vmovups	ymm11, YMMWORD PTR [rdi+32]
	vmovups	ymm7, YMMWORD PTR [rdi+64]
	vmaskmovps	ymm2, ymm12, YMMWORD PTR [rdi+96]
	vmovups	ymm8, YMMWORD PTR [rdx]
	vmovups	ymm10, YMMWORD PTR [rdx+32]
	vmovups	ymm6, YMMWORD PTR [rdx+64]
	vmaskmovps	ymm1, ymm12, YMMWORD PTR [rdx+96]
	vmovaps	ymm3, ymm0
	vmovaps	ymm4, ymm0
	vmovaps	ymm5, ymm0
	jmp	.L80
	.p2align 4,,10
	.p2align 3
.L95:
	vxorps	xmm1, xmm1, xmm1
	vmovaps	ymm3, ymm1
	vmovaps	ymm5, ymm1
	vmovaps	ymm4, ymm1
	vmovaps	ymm2, ymm1
	vmovaps	ymm6, ymm1
	vmovaps	ymm7, ymm1
	vmovaps	ymm14, ymm1
	jmp	.L65
	.p2align 4,,10
	.p2align 3
.L121:
	test	r11d, r11d
	jle	.L95
	vmaskmovps	ymm14, ymm13, YMMWORD PTR [rdx]
.L66:
	cmp	r11d, 8
	jle	.L123
	vmaskmovps	ymm7, ymm12, YMMWORD PTR [rdx+32]
	cmp	r11d, 16
	jle	.L124
	vmaskmovps	ymm6, ymm11, YMMWORD PTR [rdx+64]
	cmp	r11d, 24
	jle	.L125
	vxorps	xmm1, xmm1, xmm1
	vmaskmovps	ymm2, ymm10, YMMWORD PTR [rdx+96]
	vmovaps	ymm3, ymm1
	vmovaps	ymm5, ymm1
	vmovaps	ymm4, ymm1
	jmp	.L65
	.p2align 4,,10
	.p2align 3
.L103:
	vxorps	xmm0, xmm0, xmm0
	vmovaps	ymm3, ymm0
	vmovaps	ymm4, ymm0
.L116:
	vmovaps	ymm1, ymm0
	vmovaps	ymm6, ymm0
	vmovaps	ymm10, ymm0
	vmovaps	ymm2, ymm0
	vmovaps	ymm7, ymm0
	vmovaps	ymm11, ymm0
	jmp	.L80
	.p2align 4,,10
	.p2align 3
.L117:
	vxorps	xmm1, xmm1, xmm1
	vmovaps	ymm3, ymm1
	vmovaps	ymm5, ymm1
	vmovaps	ymm2, ymm1
	vmovaps	ymm6, ymm1
	vmovaps	ymm7, ymm1
	jmp	.L65
.L99:
	vxorps	xmm0, xmm0, xmm0
	vmovaps	ymm3, ymm0
	vmovaps	ymm4, ymm0
	vmovaps	ymm5, ymm0
	jmp	.L116
.L123:
	vxorps	xmm1, xmm1, xmm1
	vmovaps	ymm3, ymm1
	vmovaps	ymm5, ymm1
	vmovaps	ymm4, ymm1
	vmovaps	ymm2, ymm1
	vmovaps	ymm6, ymm1
	vmovaps	ymm7, ymm1
	jmp	.L65
.L118:
	vxorps	xmm1, xmm1, xmm1
	vmovaps	ymm3, ymm1
	vmovaps	ymm2, ymm1
	vmovaps	ymm6, ymm1
	jmp	.L65
.L125:
	vxorps	xmm1, xmm1, xmm1
	vmovaps	ymm3, ymm1
	vmovaps	ymm5, ymm1
	vmovaps	ymm4, ymm1
	vmovaps	ymm2, ymm1
	jmp	.L65
.L124:
	vxorps	xmm1, xmm1, xmm1
	vmovaps	ymm3, ymm1
	vmovaps	ymm5, ymm1
	vmovaps	ymm4, ymm1
	vmovaps	ymm2, ymm1
	vmovaps	ymm6, ymm1
	jmp	.L65
.L101:
	vxorps	xmm0, xmm0, xmm0
	vmovaps	ymm3, ymm0
	vmovaps	ymm4, ymm0
	vmovaps	ymm5, ymm0
	vmovaps	ymm1, ymm0
	vmovaps	ymm2, ymm0
	jmp	.L80
.L100:
	vxorps	xmm0, xmm0, xmm0
	vmovaps	ymm3, ymm0
	vmovaps	ymm4, ymm0
	vmovaps	ymm5, ymm0
	vmovaps	ymm1, ymm0
	vmovaps	ymm6, ymm0
	vmovaps	ymm2, ymm0
	vmovaps	ymm7, ymm0
	jmp	.L80
.L105:
	vxorps	xmm0, xmm0, xmm0
	vmovaps	ymm1, ymm0
	vmovaps	ymm2, ymm0
	jmp	.L80
.L104:
	vxorps	xmm0, xmm0, xmm0
	vmovaps	ymm3, ymm0
	vmovaps	ymm1, ymm0
	vmovaps	ymm6, ymm0
	vmovaps	ymm2, ymm0
	vmovaps	ymm7, ymm0
	jmp	.L80
.L96:
	vxorps	xmm1, xmm1, xmm1
	vmovaps	ymm3, ymm1
	vmovaps	ymm5, ymm1
	vmovaps	ymm4, ymm1
	jmp	.L65
.L119:
	vxorps	xmm1, xmm1, xmm1
	vmovaps	ymm2, ymm1
	jmp	.L65
	.cfi_endproc
.LFE5165:
	.size	pack_pad, .-pack_pad
	.p2align 4,,15
	.globl	pack_pad_s2
	.type	pack_pad_s2, @function
pack_pad_s2:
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
	sub	rsp, 40
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	mov	QWORD PTR [rsp+8], rsi
	mov	DWORD PTR [rsp+24], edx
	mov	DWORD PTR [rsp+28], r8d
	test	ecx, ecx
	jle	.L181
	test	r8d, r8d
	jle	.L181
	movsx	rbx, r8d
	mov	rax, rbx
	neg	rax
	sal	rax, 2
	mov	QWORD PTR [rsp-88], rax
	lea	rax, [0+rbx*4]
	mov	r14, rax
	mov	QWORD PTR [rsp-120], rax
	movsx	rax, DWORD PTR [rsp+24]
	mov	rdx, rbx
	mov	r11, rax
	mov	QWORD PTR [rsp-104], rax
	lea	rax, [rax+rax*2]
	lea	esi, [r11-1]
	sal	rax, 7
	mov	r13, rsi
	mov	QWORD PTR [rsp+16], rax
	lea	rax, [0+rsi*4]
	sub	r13, rax
	lea	r9, [rsi+rsi*2]
	sal	r13, 7
	mov	QWORD PTR [rsp-80], rbx
	sal	r9, 7
	lea	rbx, [rdi+384]
	mov	rax, r14
	lea	r15d, [rcx-1]
	movsx	r8, ecx
	mov	QWORD PTR [rsp-96], rbx
	add	r9, rbx
	vmovdqa	ymm15, YMMWORD PTR .LC0[rip]
	lea	rbx, [r13-384]
	mov	QWORD PTR [rsp-112], rsi
	imul	r8, r14
	mov	DWORD PTR [rsp-24], r15d
	mov	QWORD PTR [rsp-40], r13
	mov	QWORD PTR [rsp+32], rbx
	mov	r10d, edx
	xor	esi, esi
	xor	r14d, r14d
	xor	r12d, r12d
	vxorps	xmm0, xmm0, xmm0
	mov	r15d, edx
	mov	r13, rax
	mov	ebx, r11d
	.p2align 4,,10
	.p2align 3
.L155:
	test	ebx, ebx
	jle	.L141
	test	esi, esi
	lea	edx, [rsi-1]
	cmove	edx, r12d
	mov	r11d, r15d
	sub	r11d, edx
	lea	eax, [r11-8]
	vmovd	xmm12, eax
	lea	eax, [r11-16]
	vmovd	xmm11, eax
	lea	eax, [r11-24]
	vmovd	xmm10, eax
	xor	eax, eax
	test	esi, esi
	setne	al
	vmovdqa	xmm9, XMMWORD PTR .LC3[rip]
	neg	eax
	vpinsrd	xmm9, xmm9, eax, 1
	vmovd	xmm13, r11d
	mov	rax, QWORD PTR [rsp+32]
	mov	rdi, QWORD PTR [rsp+8]
	vpbroadcastd	ymm13, xmm13
	vpbroadcastd	ymm12, xmm12
	vpbroadcastd	ymm11, xmm11
	vpbroadcastd	ymm10, xmm10
	movsx	rdx, edx
	vpcmpgtd	ymm13, ymm13, ymm15
	vpcmpgtd	ymm12, ymm12, ymm15
	vpcmpgtd	ymm11, ymm11, ymm15
	vpcmpgtd	ymm10, ymm10, ymm15
	vmovdqa	xmm9, xmm9
	add	rax, r9
	lea	rdx, [rdi+rdx*4]
	jmp	.L138
	.p2align 4,,10
	.p2align 3
.L130:
	lea	rdi, [rdx+r13]
	cmp	r10d, 24
	jg	.L134
	test	r11d, r11d
	jle	.L162
	vmaskmovps	ymm14, ymm13, YMMWORD PTR [rdx]
	test	rdi, rdi
	je	.L133
	vmaskmovps	ymm4, ymm13, YMMWORD PTR [rdi]
	cmp	r11d, 8
	jle	.L184
	vmaskmovps	ymm7, ymm12, YMMWORD PTR [rdx+32]
	vmaskmovps	ymm5, ymm12, YMMWORD PTR [rdi+32]
	cmp	r11d, 16
	jle	.L185
	vmaskmovps	ymm6, ymm11, YMMWORD PTR [rdx+64]
	vmaskmovps	ymm3, ymm11, YMMWORD PTR [rdi+64]
	cmp	r11d, 24
	jle	.L186
	vmaskmovps	ymm2, ymm10, YMMWORD PTR [rdx+96]
	vmaskmovps	ymm1, ymm10, YMMWORD PTR [rdi+96]
.L132:
	test	esi, esi
	je	.L187
.L136:
	vmovups	YMMWORD PTR [rax], ymm0
	vmovups	YMMWORD PTR [rax+32], ymm0
	vmovups	YMMWORD PTR [rax+64], ymm0
	vmovups	YMMWORD PTR [rax+96], ymm0
	vmovups	YMMWORD PTR [rax+128], ymm14
	vmovups	YMMWORD PTR [rax+160], ymm7
	vmovups	YMMWORD PTR [rax+192], ymm6
	vmovups	YMMWORD PTR [rax+224], ymm2
	vmovups	YMMWORD PTR [rax+256], ymm4
	vmovups	YMMWORD PTR [rax+288], ymm5
	vmovups	YMMWORD PTR [rax+320], ymm3
	vmovups	YMMWORD PTR [rax+352], ymm1
	add	rax, 384
	add	rdx, r8
	cmp	rax, r9
	je	.L141
.L138:
	cmp	ecx, 1
	jne	.L130
	cmp	r10d, 24
	jle	.L188
	vxorps	xmm1, xmm1, xmm1
	vmovups	ymm14, YMMWORD PTR [rdx]
	vmovups	ymm7, YMMWORD PTR [rdx+32]
	vmovups	ymm6, YMMWORD PTR [rdx+64]
	vmaskmovps	ymm2, ymm9, YMMWORD PTR [rdx+96]
	vmovaps	ymm3, ymm1
	vmovaps	ymm5, ymm1
	vmovaps	ymm4, ymm1
	test	esi, esi
	jne	.L136
	.p2align 4,,10
	.p2align 3
.L187:
	vpxor	xmm8, xmm8, xmm8
	mov	DWORD PTR [rax], 0x00000000
	vmovups	YMMWORD PTR [rax+4], ymm0
	vmovups	YMMWORD PTR [rax+36], ymm0
	vmovups	YMMWORD PTR [rax+68], ymm0
	mov	DWORD PTR [rax+100], 0x00000000
	vmovups	XMMWORD PTR [rax+104], xmm8
	mov	QWORD PTR [rax+120], 0
	mov	DWORD PTR [rax+128], 0x00000000
	vmovups	YMMWORD PTR [rax+132], ymm14
	vmovups	YMMWORD PTR [rax+164], ymm7
	vmovups	YMMWORD PTR [rax+196], ymm6
	vmovss	DWORD PTR [rax+228], xmm2
	vmovups	XMMWORD PTR [rax+232], xmm8
	mov	QWORD PTR [rax+248], 0
	mov	DWORD PTR [rax+256], 0x00000000
	vmovups	YMMWORD PTR [rax+260], ymm4
	vmovups	YMMWORD PTR [rax+292], ymm5
	vmovups	YMMWORD PTR [rax+324], ymm3
	vmovss	DWORD PTR [rax+356], xmm1
	vmovups	XMMWORD PTR [rax+360], xmm8
	mov	QWORD PTR [rax+376], 0
	add	rax, 384
	add	rdx, r8
	cmp	rax, r9
	jne	.L138
	.p2align 4,,10
	.p2align 3
.L141:
	add	esi, 24
	inc	r14
	add	r9, QWORD PTR [rsp+16]
	sub	r10d, 24
	cmp	r15d, esi
	jg	.L155
	mov	r15d, DWORD PTR [rsp-24]
	mov	QWORD PTR [rsp-32], r14
	mov	r13, QWORD PTR [rsp-40]
	cmp	ecx, 1
	je	.L180
	mov	rax, QWORD PTR [rsp-80]
	mov	QWORD PTR [rsp-40], 0
	lea	rbx, [0+rax*8]
	mov	QWORD PTR [rsp-48], rax
	mov	rax, QWORD PTR [rsp-88]
	mov	QWORD PTR [rsp-72], rbx
	mov	QWORD PTR [rsp-64], rax
	lea	rax, [r13-384]
	mov	QWORD PTR [rsp-56], rax
	mov	r12d, 2
	mov	ebx, 1
	.p2align 4,,10
	.p2align 3
.L153:
	mov	rax, QWORD PTR [rsp-32]
	mov	r13, QWORD PTR [rsp-64]
	imul	rax, QWORD PTR [rsp-104]
	xor	r9d, r9d
	xor	r14d, r14d
	add	rax, QWORD PTR [rsp-112]
	lea	r10, [rax+rax*2]
	mov	eax, DWORD PTR [rsp+28]
	sal	r10, 7
	mov	DWORD PTR [rsp+32], eax
	add	r10, QWORD PTR [rsp-96]
	add	r13, QWORD PTR [rsp-72]
	.p2align 4,,10
	.p2align 3
.L152:
	mov	eax, DWORD PTR [rsp+24]
	test	eax, eax
	jle	.L143
	test	r9d, r9d
	mov	edi, 0
	lea	eax, [r9-1]
	cmove	eax, edi
	mov	r11d, DWORD PTR [rsp+28]
	movsx	rdx, eax
	sub	r11d, eax
	lea	eax, [r11-8]
	vmovd	xmm14, eax
	lea	eax, [r11-16]
	vmovd	xmm13, eax
	lea	eax, [r11-24]
	vmovd	xmm0, eax
	xor	eax, eax
	test	r9d, r9d
	setne	al
	vpbroadcastd	ymm0, xmm0
	vmovdqa	xmm12, XMMWORD PTR .LC3[rip]
	neg	eax
	vpcmpgtd	ymm7, ymm0, YMMWORD PTR .LC0[rip]
	mov	rdi, QWORD PTR [rsp-40]
	vpinsrd	xmm12, xmm12, eax, 1
	mov	rsi, QWORD PTR [rsp+8]
	vmovd	xmm15, r11d
	mov	rax, QWORD PTR [rsp-56]
	lea	rdi, [rdi+rdx*4]
	vpbroadcastd	ymm15, xmm15
	vpbroadcastd	ymm14, xmm14
	vpbroadcastd	ymm13, xmm13
	add	rdx, QWORD PTR [rsp-48]
	vpcmpgtd	ymm15, ymm15, YMMWORD PTR .LC0[rip]
	vpcmpgtd	ymm14, ymm14, YMMWORD PTR .LC0[rip]
	vpcmpgtd	ymm13, ymm13, YMMWORD PTR .LC0[rip]
	vmovdqa	YMMWORD PTR [rsp-24], ymm7
	vmovdqa	xmm12, xmm12
	add	rax, r10
	add	rdi, rsi
	lea	rdx, [rsi+rdx*4]
	jmp	.L151
	.p2align 4,,10
	.p2align 3
.L145:
	cmp	DWORD PTR [rsp+32], 24
	jg	.L148
	test	r11d, r11d
	jle	.L169
	vmaskmovps	ymm9, ymm15, YMMWORD PTR [rdi]
	vmaskmovps	ymm8, ymm15, YMMWORD PTR [rdx]
	vmaskmovps	ymm5, ymm15, YMMWORD PTR [rsi]
	cmp	r11d, 8
	jle	.L170
	vmaskmovps	ymm11, ymm14, YMMWORD PTR [rdi+32]
	vmaskmovps	ymm10, ymm14, YMMWORD PTR [rdx+32]
	vmaskmovps	ymm4, ymm14, YMMWORD PTR [rsi+32]
	cmp	r11d, 16
	jle	.L171
	vmaskmovps	ymm7, ymm13, YMMWORD PTR [rdi+64]
	vmaskmovps	ymm6, ymm13, YMMWORD PTR [rdx+64]
	vmaskmovps	ymm3, ymm13, YMMWORD PTR [rsi+64]
	cmp	r11d, 24
	jle	.L172
	vmovdqa	ymm0, YMMWORD PTR [rsp-24]
	vmaskmovps	ymm2, ymm0, YMMWORD PTR [rdi+96]
	vmaskmovps	ymm1, ymm0, YMMWORD PTR [rdx+96]
	vmaskmovps	ymm0, ymm0, YMMWORD PTR [rsi+96]
	.p2align 4,,10
	.p2align 3
.L147:
	test	r9d, r9d
	je	.L189
.L149:
	vmovups	YMMWORD PTR [rax], ymm9
	vmovups	YMMWORD PTR [rax+32], ymm11
	vmovups	YMMWORD PTR [rax+64], ymm7
	vmovups	YMMWORD PTR [rax+96], ymm2
	vmovups	YMMWORD PTR [rax+128], ymm8
	vmovups	YMMWORD PTR [rax+160], ymm10
	vmovups	YMMWORD PTR [rax+192], ymm6
	vmovups	YMMWORD PTR [rax+224], ymm1
	vmovups	YMMWORD PTR [rax+256], ymm5
	vmovups	YMMWORD PTR [rax+288], ymm4
	vmovups	YMMWORD PTR [rax+320], ymm3
	vmovups	YMMWORD PTR [rax+352], ymm0
.L150:
	add	rax, 384
	add	rdi, r8
	add	rdx, r8
	cmp	rax, r10
	je	.L143
.L151:
	lea	rsi, [r13+0+rdx]
	cmp	ecx, r12d
	cmovle	rsi, r14
	cmp	r15d, ebx
	jne	.L145
	cmp	DWORD PTR [rsp+32], 24
	jg	.L146
	test	r11d, r11d
	jle	.L169
	vmaskmovps	ymm9, ymm15, YMMWORD PTR [rdi]
	vmaskmovps	ymm8, ymm15, YMMWORD PTR [rdx]
	cmp	r11d, 8
	jle	.L166
	vmaskmovps	ymm11, ymm14, YMMWORD PTR [rdi+32]
	vmaskmovps	ymm10, ymm14, YMMWORD PTR [rdx+32]
	cmp	r11d, 16
	jle	.L167
	vmaskmovps	ymm7, ymm13, YMMWORD PTR [rdi+64]
	vmaskmovps	ymm6, ymm13, YMMWORD PTR [rdx+64]
	cmp	r11d, 24
	jle	.L168
	vmovdqa	ymm4, YMMWORD PTR [rsp-24]
	vxorps	xmm0, xmm0, xmm0
	vmaskmovps	ymm2, ymm4, YMMWORD PTR [rdi+96]
	vmaskmovps	ymm1, ymm4, YMMWORD PTR [rdx+96]
	vmovaps	ymm3, ymm0
	vmovaps	ymm4, ymm0
	vmovaps	ymm5, ymm0
	test	r9d, r9d
	jne	.L149
	.p2align 4,,10
	.p2align 3
.L189:
	vmovss	DWORD PTR [rax+100], xmm2
	vpxor	xmm2, xmm2, xmm2
	mov	DWORD PTR [rax], 0x00000000
	vmovups	YMMWORD PTR [rax+4], ymm9
	vmovups	YMMWORD PTR [rax+36], ymm11
	vmovups	YMMWORD PTR [rax+68], ymm7
	vmovups	XMMWORD PTR [rax+104], xmm2
	mov	QWORD PTR [rax+120], 0
	mov	DWORD PTR [rax+128], 0x00000000
	vmovups	YMMWORD PTR [rax+132], ymm8
	vmovups	YMMWORD PTR [rax+164], ymm10
	vmovups	YMMWORD PTR [rax+196], ymm6
	vmovss	DWORD PTR [rax+228], xmm1
	vmovups	XMMWORD PTR [rax+232], xmm2
	mov	QWORD PTR [rax+248], 0
	mov	DWORD PTR [rax+256], 0x00000000
	vmovups	YMMWORD PTR [rax+260], ymm5
	vmovups	YMMWORD PTR [rax+292], ymm4
	vmovups	YMMWORD PTR [rax+324], ymm3
	vmovss	DWORD PTR [rax+356], xmm0
	vmovups	XMMWORD PTR [rax+360], xmm2
	mov	QWORD PTR [rax+376], 0
	jmp	.L150
	.p2align 4,,10
	.p2align 3
.L134:
	vmovups	ymm14, YMMWORD PTR [rdx]
	vmovups	ymm7, YMMWORD PTR [rdx+32]
	vmovups	ymm6, YMMWORD PTR [rdx+64]
	vmaskmovps	ymm2, ymm9, YMMWORD PTR [rdx+96]
	test	rdi, rdi
	je	.L163
	vmovups	ymm4, YMMWORD PTR [rdi]
	vmovups	ymm5, YMMWORD PTR [rdi+32]
	vmovups	ymm3, YMMWORD PTR [rdi+64]
	vmaskmovps	ymm1, ymm9, YMMWORD PTR [rdi+96]
	jmp	.L132
	.p2align 4,,10
	.p2align 3
.L148:
	vmovups	ymm9, YMMWORD PTR [rdi]
	vmovups	ymm11, YMMWORD PTR [rdi+32]
	vmovups	ymm7, YMMWORD PTR [rdi+64]
	vmaskmovps	ymm2, ymm12, YMMWORD PTR [rdi+96]
	vmovups	ymm8, YMMWORD PTR [rdx]
	vmovups	ymm10, YMMWORD PTR [rdx+32]
	vmovups	ymm6, YMMWORD PTR [rdx+64]
	vmaskmovps	ymm1, ymm12, YMMWORD PTR [rdx+96]
	vmovups	ymm5, YMMWORD PTR [rsi]
	vmovups	ymm4, YMMWORD PTR [rsi+32]
	vmovups	ymm3, YMMWORD PTR [rsi+64]
	vmaskmovps	ymm0, ymm12, YMMWORD PTR [rsi+96]
	jmp	.L147
	.p2align 4,,10
	.p2align 3
.L169:
	vxorps	xmm0, xmm0, xmm0
	vmovaps	ymm3, ymm0
	vmovaps	ymm4, ymm0
	vmovaps	ymm5, ymm0
	vmovaps	ymm1, ymm0
	vmovaps	ymm6, ymm0
	vmovaps	ymm10, ymm0
	vmovaps	ymm8, ymm0
	vmovaps	ymm2, ymm0
	vmovaps	ymm7, ymm0
	vmovaps	ymm11, ymm0
	vmovaps	ymm9, ymm0
	jmp	.L147
	.p2align 4,,10
	.p2align 3
.L143:
	add	r9d, 24
	inc	QWORD PTR [rsp-32]
	add	r10, QWORD PTR [rsp+16]
	sub	DWORD PTR [rsp+32], 24
	cmp	DWORD PTR [rsp+28], r9d
	jg	.L152
	mov	rdi, QWORD PTR [rsp-88]
	inc	ebx
	add	QWORD PTR [rsp-64], rdi
	mov	rdi, QWORD PTR [rsp-120]
	inc	r12d
	add	QWORD PTR [rsp-72], rdi
	add	QWORD PTR [rsp-40], rdi
	mov	rdi, QWORD PTR [rsp-80]
	add	QWORD PTR [rsp-48], rdi
	cmp	ecx, ebx
	jne	.L153
.L180:
	vzeroupper
.L181:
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
.L146:
	.cfi_restore_state
	vxorps	xmm0, xmm0, xmm0
	vmovups	ymm9, YMMWORD PTR [rdi]
	vmovups	ymm11, YMMWORD PTR [rdi+32]
	vmovups	ymm7, YMMWORD PTR [rdi+64]
	vmaskmovps	ymm2, ymm12, YMMWORD PTR [rdi+96]
	vmovups	ymm8, YMMWORD PTR [rdx]
	vmovups	ymm10, YMMWORD PTR [rdx+32]
	vmovups	ymm6, YMMWORD PTR [rdx+64]
	vmaskmovps	ymm1, ymm12, YMMWORD PTR [rdx+96]
	vmovaps	ymm3, ymm0
	vmovaps	ymm4, ymm0
	vmovaps	ymm5, ymm0
	jmp	.L147
	.p2align 4,,10
	.p2align 3
.L162:
	vxorps	xmm1, xmm1, xmm1
	vmovaps	ymm3, ymm1
	vmovaps	ymm5, ymm1
	vmovaps	ymm4, ymm1
	vmovaps	ymm2, ymm1
	vmovaps	ymm6, ymm1
	vmovaps	ymm7, ymm1
	vmovaps	ymm14, ymm1
	jmp	.L132
	.p2align 4,,10
	.p2align 3
.L188:
	test	r11d, r11d
	jle	.L162
	vmaskmovps	ymm14, ymm13, YMMWORD PTR [rdx]
.L133:
	cmp	r11d, 8
	jle	.L190
	vmaskmovps	ymm7, ymm12, YMMWORD PTR [rdx+32]
	cmp	r11d, 16
	jle	.L191
	vmaskmovps	ymm6, ymm11, YMMWORD PTR [rdx+64]
	cmp	r11d, 24
	jle	.L192
	vxorps	xmm1, xmm1, xmm1
	vmaskmovps	ymm2, ymm10, YMMWORD PTR [rdx+96]
	vmovaps	ymm3, ymm1
	vmovaps	ymm5, ymm1
	vmovaps	ymm4, ymm1
	jmp	.L132
	.p2align 4,,10
	.p2align 3
.L170:
	vxorps	xmm0, xmm0, xmm0
	vmovaps	ymm3, ymm0
	vmovaps	ymm4, ymm0
.L183:
	vmovaps	ymm1, ymm0
	vmovaps	ymm6, ymm0
	vmovaps	ymm10, ymm0
	vmovaps	ymm2, ymm0
	vmovaps	ymm7, ymm0
	vmovaps	ymm11, ymm0
	jmp	.L147
	.p2align 4,,10
	.p2align 3
.L184:
	vxorps	xmm1, xmm1, xmm1
	vmovaps	ymm3, ymm1
	vmovaps	ymm5, ymm1
	vmovaps	ymm2, ymm1
	vmovaps	ymm6, ymm1
	vmovaps	ymm7, ymm1
	jmp	.L132
.L166:
	vxorps	xmm0, xmm0, xmm0
	vmovaps	ymm3, ymm0
	vmovaps	ymm4, ymm0
	vmovaps	ymm5, ymm0
	jmp	.L183
.L190:
	vxorps	xmm1, xmm1, xmm1
	vmovaps	ymm3, ymm1
	vmovaps	ymm5, ymm1
	vmovaps	ymm4, ymm1
	vmovaps	ymm2, ymm1
	vmovaps	ymm6, ymm1
	vmovaps	ymm7, ymm1
	jmp	.L132
.L185:
	vxorps	xmm1, xmm1, xmm1
	vmovaps	ymm3, ymm1
	vmovaps	ymm2, ymm1
	vmovaps	ymm6, ymm1
	jmp	.L132
.L192:
	vxorps	xmm1, xmm1, xmm1
	vmovaps	ymm3, ymm1
	vmovaps	ymm5, ymm1
	vmovaps	ymm4, ymm1
	vmovaps	ymm2, ymm1
	jmp	.L132
.L191:
	vxorps	xmm1, xmm1, xmm1
	vmovaps	ymm3, ymm1
	vmovaps	ymm5, ymm1
	vmovaps	ymm4, ymm1
	vmovaps	ymm2, ymm1
	vmovaps	ymm6, ymm1
	jmp	.L132
.L168:
	vxorps	xmm0, xmm0, xmm0
	vmovaps	ymm3, ymm0
	vmovaps	ymm4, ymm0
	vmovaps	ymm5, ymm0
	vmovaps	ymm1, ymm0
	vmovaps	ymm2, ymm0
	jmp	.L147
.L167:
	vxorps	xmm0, xmm0, xmm0
	vmovaps	ymm3, ymm0
	vmovaps	ymm4, ymm0
	vmovaps	ymm5, ymm0
	vmovaps	ymm1, ymm0
	vmovaps	ymm6, ymm0
	vmovaps	ymm2, ymm0
	vmovaps	ymm7, ymm0
	jmp	.L147
.L172:
	vxorps	xmm0, xmm0, xmm0
	vmovaps	ymm1, ymm0
	vmovaps	ymm2, ymm0
	jmp	.L147
.L171:
	vxorps	xmm0, xmm0, xmm0
	vmovaps	ymm3, ymm0
	vmovaps	ymm1, ymm0
	vmovaps	ymm6, ymm0
	vmovaps	ymm2, ymm0
	vmovaps	ymm7, ymm0
	jmp	.L147
.L163:
	vxorps	xmm1, xmm1, xmm1
	vmovaps	ymm3, ymm1
	vmovaps	ymm5, ymm1
	vmovaps	ymm4, ymm1
	jmp	.L132
.L186:
	vxorps	xmm1, xmm1, xmm1
	vmovaps	ymm2, ymm1
	jmp	.L132
	.cfi_endproc
.LFE5166:
	.size	pack_pad_s2, .-pack_pad_s2
	.section	.rodata.cst32,"aM",@progbits,32
	.align 32
.LC0:
	.long	0
	.long	1
	.long	2
	.long	3
	.long	4
	.long	5
	.long	6
	.long	7
	.align 32
.LC1:
	.long	8
	.long	9
	.long	10
	.long	11
	.long	12
	.long	13
	.long	14
	.long	15
	.align 32
.LC2:
	.long	16
	.long	17
	.long	18
	.long	19
	.long	20
	.long	21
	.long	22
	.long	23
	.align 32
.LC3:
	.long	-1
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.ident	"GCC: (GNU) 8.5.0 20210514 (Red Hat 8.5.0-28)"
	.section	.note.GNU-stack,"",@progbits
