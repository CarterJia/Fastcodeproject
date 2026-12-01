.intel_syntax noprefix
Lloop:
vmovups ymm13,YMMWORD PTR [rdx]
vmovups ymm12,YMMWORD PTR [rdx+0x20]
vbroadcastss ymm14,DWORD PTR [rax]
add    rdx,0x40
vfmadd231ps ymm11,ymm14,ymm13
vfmadd231ps ymm10,ymm14,ymm12
vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
vfmadd231ps ymm9,ymm14,ymm13
vfmadd231ps ymm8,ymm14,ymm12
vbroadcastss ymm14,DWORD PTR [r14+rax*1]
vfmadd231ps ymm7,ymm14,ymm13
vfmadd231ps ymm6,ymm14,ymm12
vbroadcastss ymm14,DWORD PTR [r12+rax*1]
vfmadd231ps ymm5,ymm14,ymm13
vfmadd231ps ymm4,ymm14,ymm12
vbroadcastss ymm14,DWORD PTR [rbx+rax*1]
vfmadd231ps ymm3,ymm14,ymm13
vfmadd231ps ymm2,ymm14,ymm12
vbroadcastss ymm14,DWORD PTR [r11+rax*1]
add    rax,0x4
vfmadd231ps ymm1,ymm14,ymm13
vfmadd231ps ymm0,ymm14,ymm12
cmp    rsi,rax
jne Lloop
