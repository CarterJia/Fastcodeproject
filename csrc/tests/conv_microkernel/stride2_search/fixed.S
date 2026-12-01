.intel_syntax noprefix
.text
.p2align 6
.globl fixed_s1
.type fixed_s1, @function
fixed_s1:
mov eax,DWORD PTR [rsp+8]
push r12
push r14
push r15
mov r12,rdi
mov r15d,ecx
movsxd r11,eax
shl r11,2
imul r9,r11
sub r9,r11
sub r9,r11
sub r9,r11
imul r10,rcx,36
mov eax,128
kmovw k1,eax
vmovdqa32 ymm31,YMMWORD PTR [rip+.Lshift]
.Louter_fixed_s1:
vxorps ymm0,ymm0,ymm0
vxorps ymm1,ymm1,ymm1
vxorps ymm2,ymm2,ymm2
vxorps ymm3,ymm3,ymm3
vxorps ymm4,ymm4,ymm4
vxorps ymm5,ymm5,ymm5
vxorps ymm6,ymm6,ymm6
vxorps ymm7,ymm7,ymm7
vxorps ymm8,ymm8,ymm8
vxorps ymm9,ymm9,ymm9
vxorps ymm10,ymm10,ymm10
vxorps ymm11,ymm11,ymm11
vxorps ymm12,ymm12,ymm12
vxorps ymm13,ymm13,ymm13
vxorps ymm14,ymm14,ymm14
vxorps ymm15,ymm15,ymm15
vxorps ymm16,ymm16,ymm16
vxorps ymm17,ymm17,ymm17
vxorps ymm18,ymm18,ymm18
vxorps ymm19,ymm19,ymm19
vxorps ymm20,ymm20,ymm20
vxorps ymm21,ymm21,ymm21
vxorps ymm22,ymm22,ymm22
vxorps ymm23,ymm23,ymm23
mov rdi,r12
mov ecx,r15d
.p2align 5
.Lci_fixed_s1:
mov r14d,3
.p2align 5
.Lrow_fixed_s1:
vmovups ymm24,YMMWORD PTR [rdi+0]
vmovups ymm25,YMMWORD PTR [rdi+32]
vmovups ymm26,YMMWORD PTR [rdi+64]
lea rax,[rsi+0]
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm0,ymm24,ymm30
vfmadd231ps ymm1,ymm25,ymm30
vfmadd231ps ymm2,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm3,ymm24,ymm30
vfmadd231ps ymm4,ymm25,ymm30
vfmadd231ps ymm5,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm6,ymm24,ymm30
vfmadd231ps ymm7,ymm25,ymm30
vfmadd231ps ymm8,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm9,ymm24,ymm30
vfmadd231ps ymm10,ymm25,ymm30
vfmadd231ps ymm11,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm12,ymm24,ymm30
vfmadd231ps ymm13,ymm25,ymm30
vfmadd231ps ymm14,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm15,ymm24,ymm30
vfmadd231ps ymm16,ymm25,ymm30
vfmadd231ps ymm17,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm18,ymm24,ymm30
vfmadd231ps ymm19,ymm25,ymm30
vfmadd231ps ymm20,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm21,ymm24,ymm30
vfmadd231ps ymm22,ymm25,ymm30
vfmadd231ps ymm23,ymm26,ymm30
vmovups ymm24,YMMWORD PTR [rdi+4]
vmovups ymm25,YMMWORD PTR [rdi+36]
vmovups ymm26,YMMWORD PTR [rdi+68]
lea rax,[rsi+4]
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm0,ymm24,ymm30
vfmadd231ps ymm1,ymm25,ymm30
vfmadd231ps ymm2,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm3,ymm24,ymm30
vfmadd231ps ymm4,ymm25,ymm30
vfmadd231ps ymm5,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm6,ymm24,ymm30
vfmadd231ps ymm7,ymm25,ymm30
vfmadd231ps ymm8,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm9,ymm24,ymm30
vfmadd231ps ymm10,ymm25,ymm30
vfmadd231ps ymm11,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm12,ymm24,ymm30
vfmadd231ps ymm13,ymm25,ymm30
vfmadd231ps ymm14,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm15,ymm24,ymm30
vfmadd231ps ymm16,ymm25,ymm30
vfmadd231ps ymm17,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm18,ymm24,ymm30
vfmadd231ps ymm19,ymm25,ymm30
vfmadd231ps ymm20,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm21,ymm24,ymm30
vfmadd231ps ymm22,ymm25,ymm30
vfmadd231ps ymm23,ymm26,ymm30
vmovups ymm24,YMMWORD PTR [rdi+8]
vmovups ymm25,YMMWORD PTR [rdi+40]
vmovups ymm26,YMMWORD PTR [rdi+72]
lea rax,[rsi+8]
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm0,ymm24,ymm30
vfmadd231ps ymm1,ymm25,ymm30
vfmadd231ps ymm2,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm3,ymm24,ymm30
vfmadd231ps ymm4,ymm25,ymm30
vfmadd231ps ymm5,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm6,ymm24,ymm30
vfmadd231ps ymm7,ymm25,ymm30
vfmadd231ps ymm8,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm9,ymm24,ymm30
vfmadd231ps ymm10,ymm25,ymm30
vfmadd231ps ymm11,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm12,ymm24,ymm30
vfmadd231ps ymm13,ymm25,ymm30
vfmadd231ps ymm14,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm15,ymm24,ymm30
vfmadd231ps ymm16,ymm25,ymm30
vfmadd231ps ymm17,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm18,ymm24,ymm30
vfmadd231ps ymm19,ymm25,ymm30
vfmadd231ps ymm20,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm21,ymm24,ymm30
vfmadd231ps ymm22,ymm25,ymm30
vfmadd231ps ymm23,ymm26,ymm30
add rdi,r11
add rsi,12
dec r14d
jnz .Lrow_fixed_s1
add rdi,r9
dec ecx
jnz .Lci_fixed_s1
vmovups YMMWORD PTR [rdx+0],ymm0
vmovups YMMWORD PTR [rdx+32],ymm1
vmovups YMMWORD PTR [rdx+64],ymm2
vmovups YMMWORD PTR [rdx+96],ymm3
vmovups YMMWORD PTR [rdx+128],ymm4
vmovups YMMWORD PTR [rdx+160],ymm5
vmovups YMMWORD PTR [rdx+192],ymm6
vmovups YMMWORD PTR [rdx+224],ymm7
vmovups YMMWORD PTR [rdx+256],ymm8
vmovups YMMWORD PTR [rdx+288],ymm9
vmovups YMMWORD PTR [rdx+320],ymm10
vmovups YMMWORD PTR [rdx+352],ymm11
vmovups YMMWORD PTR [rdx+384],ymm12
vmovups YMMWORD PTR [rdx+416],ymm13
vmovups YMMWORD PTR [rdx+448],ymm14
vmovups YMMWORD PTR [rdx+480],ymm15
vmovups YMMWORD PTR [rdx+512],ymm16
vmovups YMMWORD PTR [rdx+544],ymm17
vmovups YMMWORD PTR [rdx+576],ymm18
vmovups YMMWORD PTR [rdx+608],ymm19
vmovups YMMWORD PTR [rdx+640],ymm20
vmovups YMMWORD PTR [rdx+672],ymm21
vmovups YMMWORD PTR [rdx+704],ymm22
vmovups YMMWORD PTR [rdx+736],ymm23
add rdx,768
lea rax,[r10*8]
sub rax,r10
add rsi,rax
sub r8d,8
jnz .Louter_fixed_s1
vzeroupper
pop r15
pop r14
pop r12
ret
.size fixed_s1, .-fixed_s1
.p2align 6
.globl fixed_s2
.type fixed_s2, @function
fixed_s2:
mov eax,DWORD PTR [rsp+8]
push r12
push r14
push r15
mov r12,rdi
mov r15d,ecx
movsxd r11,eax
shl r11,2
imul r9,r11
sub r9,r11
sub r9,r11
sub r9,r11
imul r10,rcx,36
mov eax,128
kmovw k1,eax
vmovdqa32 ymm31,YMMWORD PTR [rip+.Lshift]
.Louter_fixed_s2:
vxorps ymm0,ymm0,ymm0
vxorps ymm1,ymm1,ymm1
vxorps ymm2,ymm2,ymm2
vxorps ymm3,ymm3,ymm3
vxorps ymm4,ymm4,ymm4
vxorps ymm5,ymm5,ymm5
vxorps ymm6,ymm6,ymm6
vxorps ymm7,ymm7,ymm7
vxorps ymm8,ymm8,ymm8
vxorps ymm9,ymm9,ymm9
vxorps ymm10,ymm10,ymm10
vxorps ymm11,ymm11,ymm11
vxorps ymm12,ymm12,ymm12
vxorps ymm13,ymm13,ymm13
vxorps ymm14,ymm14,ymm14
vxorps ymm15,ymm15,ymm15
vxorps ymm16,ymm16,ymm16
vxorps ymm17,ymm17,ymm17
vxorps ymm18,ymm18,ymm18
vxorps ymm19,ymm19,ymm19
vxorps ymm20,ymm20,ymm20
vxorps ymm21,ymm21,ymm21
vxorps ymm22,ymm22,ymm22
vxorps ymm23,ymm23,ymm23
mov rdi,r12
mov ecx,r15d
.p2align 5
.Lci_fixed_s2:
mov r14d,3
.p2align 5
.Lrow_fixed_s2:
vmovups ymm24,YMMWORD PTR [rdi+0]
vmovups ymm27,YMMWORD PTR [rdi+32]
vshufps ymm30,ymm24,ymm27,0x88
vshufps ymm27,ymm24,ymm27,0xdd
vmovaps ymm24,ymm30
vmovups ymm25,YMMWORD PTR [rdi+64]
vmovups ymm28,YMMWORD PTR [rdi+96]
vshufps ymm30,ymm25,ymm28,0x88
vshufps ymm28,ymm25,ymm28,0xdd
vmovaps ymm25,ymm30
vmovups ymm26,YMMWORD PTR [rdi+128]
vmovups ymm29,YMMWORD PTR [rdi+160]
vshufps ymm30,ymm26,ymm29,0x88
vshufps ymm29,ymm26,ymm29,0xdd
vmovaps ymm26,ymm30
lea rax,[rsi+0]
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm0,ymm24,ymm30
vfmadd231ps ymm1,ymm25,ymm30
vfmadd231ps ymm2,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm3,ymm24,ymm30
vfmadd231ps ymm4,ymm25,ymm30
vfmadd231ps ymm5,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm6,ymm24,ymm30
vfmadd231ps ymm7,ymm25,ymm30
vfmadd231ps ymm8,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm9,ymm24,ymm30
vfmadd231ps ymm10,ymm25,ymm30
vfmadd231ps ymm11,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm12,ymm24,ymm30
vfmadd231ps ymm13,ymm25,ymm30
vfmadd231ps ymm14,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm15,ymm24,ymm30
vfmadd231ps ymm16,ymm25,ymm30
vfmadd231ps ymm17,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm18,ymm24,ymm30
vfmadd231ps ymm19,ymm25,ymm30
vfmadd231ps ymm20,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm21,ymm24,ymm30
vfmadd231ps ymm22,ymm25,ymm30
vfmadd231ps ymm23,ymm26,ymm30
lea rax,[rsi+4]
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm0,ymm27,ymm30
vfmadd231ps ymm1,ymm28,ymm30
vfmadd231ps ymm2,ymm29,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm3,ymm27,ymm30
vfmadd231ps ymm4,ymm28,ymm30
vfmadd231ps ymm5,ymm29,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm6,ymm27,ymm30
vfmadd231ps ymm7,ymm28,ymm30
vfmadd231ps ymm8,ymm29,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm9,ymm27,ymm30
vfmadd231ps ymm10,ymm28,ymm30
vfmadd231ps ymm11,ymm29,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm12,ymm27,ymm30
vfmadd231ps ymm13,ymm28,ymm30
vfmadd231ps ymm14,ymm29,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm15,ymm27,ymm30
vfmadd231ps ymm16,ymm28,ymm30
vfmadd231ps ymm17,ymm29,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm18,ymm27,ymm30
vfmadd231ps ymm19,ymm28,ymm30
vfmadd231ps ymm20,ymm29,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm21,ymm27,ymm30
vfmadd231ps ymm22,ymm28,ymm30
vfmadd231ps ymm23,ymm29,ymm30
vpermps ymm24,ymm31,ymm24
vbroadcastss ymm24{k1},DWORD PTR [rdi+64]
vpermps ymm25,ymm31,ymm25
vbroadcastss ymm25{k1},DWORD PTR [rdi+128]
vpermps ymm26,ymm31,ymm26
vbroadcastss ymm26{k1},DWORD PTR [rdi+192]
lea rax,[rsi+8]
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm0,ymm24,ymm30
vfmadd231ps ymm1,ymm25,ymm30
vfmadd231ps ymm2,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm3,ymm24,ymm30
vfmadd231ps ymm4,ymm25,ymm30
vfmadd231ps ymm5,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm6,ymm24,ymm30
vfmadd231ps ymm7,ymm25,ymm30
vfmadd231ps ymm8,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm9,ymm24,ymm30
vfmadd231ps ymm10,ymm25,ymm30
vfmadd231ps ymm11,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm12,ymm24,ymm30
vfmadd231ps ymm13,ymm25,ymm30
vfmadd231ps ymm14,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm15,ymm24,ymm30
vfmadd231ps ymm16,ymm25,ymm30
vfmadd231ps ymm17,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm18,ymm24,ymm30
vfmadd231ps ymm19,ymm25,ymm30
vfmadd231ps ymm20,ymm26,ymm30
add rax,r10
vbroadcastss ymm30,DWORD PTR [rax]
vfmadd231ps ymm21,ymm24,ymm30
vfmadd231ps ymm22,ymm25,ymm30
vfmadd231ps ymm23,ymm26,ymm30
add rdi,r11
add rsi,12
dec r14d
jnz .Lrow_fixed_s2
add rdi,r9
dec ecx
jnz .Lci_fixed_s2
vpermpd ymm0,ymm0,0xd8
vmovups YMMWORD PTR [rdx+0],ymm0
vpermpd ymm1,ymm1,0xd8
vmovups YMMWORD PTR [rdx+32],ymm1
vpermpd ymm2,ymm2,0xd8
vmovups YMMWORD PTR [rdx+64],ymm2
vpermpd ymm3,ymm3,0xd8
vmovups YMMWORD PTR [rdx+96],ymm3
vpermpd ymm4,ymm4,0xd8
vmovups YMMWORD PTR [rdx+128],ymm4
vpermpd ymm5,ymm5,0xd8
vmovups YMMWORD PTR [rdx+160],ymm5
vpermpd ymm6,ymm6,0xd8
vmovups YMMWORD PTR [rdx+192],ymm6
vpermpd ymm7,ymm7,0xd8
vmovups YMMWORD PTR [rdx+224],ymm7
vpermpd ymm8,ymm8,0xd8
vmovups YMMWORD PTR [rdx+256],ymm8
vpermpd ymm9,ymm9,0xd8
vmovups YMMWORD PTR [rdx+288],ymm9
vpermpd ymm10,ymm10,0xd8
vmovups YMMWORD PTR [rdx+320],ymm10
vpermpd ymm11,ymm11,0xd8
vmovups YMMWORD PTR [rdx+352],ymm11
vpermpd ymm12,ymm12,0xd8
vmovups YMMWORD PTR [rdx+384],ymm12
vpermpd ymm13,ymm13,0xd8
vmovups YMMWORD PTR [rdx+416],ymm13
vpermpd ymm14,ymm14,0xd8
vmovups YMMWORD PTR [rdx+448],ymm14
vpermpd ymm15,ymm15,0xd8
vmovups YMMWORD PTR [rdx+480],ymm15
vpermpd ymm16,ymm16,0xd8
vmovups YMMWORD PTR [rdx+512],ymm16
vpermpd ymm17,ymm17,0xd8
vmovups YMMWORD PTR [rdx+544],ymm17
vpermpd ymm18,ymm18,0xd8
vmovups YMMWORD PTR [rdx+576],ymm18
vpermpd ymm19,ymm19,0xd8
vmovups YMMWORD PTR [rdx+608],ymm19
vpermpd ymm20,ymm20,0xd8
vmovups YMMWORD PTR [rdx+640],ymm20
vpermpd ymm21,ymm21,0xd8
vmovups YMMWORD PTR [rdx+672],ymm21
vpermpd ymm22,ymm22,0xd8
vmovups YMMWORD PTR [rdx+704],ymm22
vpermpd ymm23,ymm23,0xd8
vmovups YMMWORD PTR [rdx+736],ymm23
add rdx,768
lea rax,[r10*8]
sub rax,r10
add rsi,rax
sub r8d,8
jnz .Louter_fixed_s2
vzeroupper
pop r15
pop r14
pop r12
ret
.size fixed_s2, .-fixed_s2
.section .rodata
.p2align 5
.Lshift:
.long 1,4,3,6,5,2,7,0
.section .note.GNU-stack,"",@progbits
