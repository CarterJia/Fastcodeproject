.intel_syntax noprefix
Lloop:
vmovups ymm11,YMMWORD PTR [rdx]
vmovups ymm10,YMMWORD PTR [rdx+0x20]
vbroadcastss ymm12,DWORD PTR [rax]
add    rdx,0x40
vfmadd231ps ymm9,ymm12,ymm11
vfmadd231ps ymm8,ymm12,ymm10
vbroadcastss ymm12,DWORD PTR [r15+rax*1]
vfmadd231ps ymm7,ymm12,ymm11
vfmadd231ps ymm6,ymm12,ymm10
vbroadcastss ymm12,DWORD PTR [r13+rax*1+0x0]
vfmadd231ps ymm5,ymm12,ymm11
vfmadd231ps ymm4,ymm12,ymm10
vbroadcastss ymm12,DWORD PTR [r11+rax*1]
vfmadd231ps ymm3,ymm12,ymm11
vfmadd231ps ymm2,ymm12,ymm10
vbroadcastss ymm12,DWORD PTR [r10+rax*1]
add    rax,0x4
vfmadd231ps ymm1,ymm12,ymm11
vfmadd231ps ymm0,ymm12,ymm10
cmp    r9,rax
jne Lloop
