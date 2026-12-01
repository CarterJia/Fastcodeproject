
bench:     file format elf64-x86-64


Disassembly of section .init:

0000000000400778 <_init>:
  400778:	f3 0f 1e fa          	endbr64 
  40077c:	48 83 ec 08          	sub    rsp,0x8
  400780:	48 8b 05 69 78 20 00 	mov    rax,QWORD PTR [rip+0x207869]        # 607ff0 <__gmon_start__@Base>
  400787:	48 85 c0             	test   rax,rax
  40078a:	74 02                	je     40078e <_init+0x16>
  40078c:	ff d0                	call   rax
  40078e:	48 83 c4 08          	add    rsp,0x8
  400792:	c3                   	ret    

Disassembly of section .plt:

00000000004007a0 <.plt>:
  4007a0:	ff 35 62 78 20 00    	push   QWORD PTR [rip+0x207862]        # 608008 <_GLOBAL_OFFSET_TABLE_+0x8>
  4007a6:	ff 25 64 78 20 00    	jmp    QWORD PTR [rip+0x207864]        # 608010 <_GLOBAL_OFFSET_TABLE_+0x10>
  4007ac:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

00000000004007b0 <getenv@plt>:
  4007b0:	ff 25 62 78 20 00    	jmp    QWORD PTR [rip+0x207862]        # 608018 <getenv@GLIBC_2.2.5>
  4007b6:	68 00 00 00 00       	push   0x0
  4007bb:	e9 e0 ff ff ff       	jmp    4007a0 <.plt>

00000000004007c0 <free@plt>:
  4007c0:	ff 25 5a 78 20 00    	jmp    QWORD PTR [rip+0x20785a]        # 608020 <free@GLIBC_2.2.5>
  4007c6:	68 01 00 00 00       	push   0x1
  4007cb:	e9 d0 ff ff ff       	jmp    4007a0 <.plt>

00000000004007d0 <puts@plt>:
  4007d0:	ff 25 52 78 20 00    	jmp    QWORD PTR [rip+0x207852]        # 608028 <puts@GLIBC_2.2.5>
  4007d6:	68 02 00 00 00       	push   0x2
  4007db:	e9 c0 ff ff ff       	jmp    4007a0 <.plt>

00000000004007e0 <strtod@plt>:
  4007e0:	ff 25 4a 78 20 00    	jmp    QWORD PTR [rip+0x20784a]        # 608030 <strtod@GLIBC_2.2.5>
  4007e6:	68 03 00 00 00       	push   0x3
  4007eb:	e9 b0 ff ff ff       	jmp    4007a0 <.plt>

00000000004007f0 <clock_gettime@plt>:
  4007f0:	ff 25 42 78 20 00    	jmp    QWORD PTR [rip+0x207842]        # 608038 <clock_gettime@GLIBC_2.17>
  4007f6:	68 04 00 00 00       	push   0x4
  4007fb:	e9 a0 ff ff ff       	jmp    4007a0 <.plt>

0000000000400800 <printf@plt>:
  400800:	ff 25 3a 78 20 00    	jmp    QWORD PTR [rip+0x20783a]        # 608040 <printf@GLIBC_2.2.5>
  400806:	68 05 00 00 00       	push   0x5
  40080b:	e9 90 ff ff ff       	jmp    4007a0 <.plt>

0000000000400810 <fprintf@plt>:
  400810:	ff 25 32 78 20 00    	jmp    QWORD PTR [rip+0x207832]        # 608048 <fprintf@GLIBC_2.2.5>
  400816:	68 06 00 00 00       	push   0x6
  40081b:	e9 80 ff ff ff       	jmp    4007a0 <.plt>

0000000000400820 <strtol@plt>:
  400820:	ff 25 2a 78 20 00    	jmp    QWORD PTR [rip+0x20782a]        # 608050 <strtol@GLIBC_2.2.5>
  400826:	68 07 00 00 00       	push   0x7
  40082b:	e9 70 ff ff ff       	jmp    4007a0 <.plt>

0000000000400830 <malloc@plt>:
  400830:	ff 25 22 78 20 00    	jmp    QWORD PTR [rip+0x207822]        # 608058 <malloc@GLIBC_2.2.5>
  400836:	68 08 00 00 00       	push   0x8
  40083b:	e9 60 ff ff ff       	jmp    4007a0 <.plt>

0000000000400840 <fflush@plt>:
  400840:	ff 25 1a 78 20 00    	jmp    QWORD PTR [rip+0x20781a]        # 608060 <fflush@GLIBC_2.2.5>
  400846:	68 09 00 00 00       	push   0x9
  40084b:	e9 50 ff ff ff       	jmp    4007a0 <.plt>

0000000000400850 <exit@plt>:
  400850:	ff 25 12 78 20 00    	jmp    QWORD PTR [rip+0x207812]        # 608068 <exit@GLIBC_2.2.5>
  400856:	68 0a 00 00 00       	push   0xa
  40085b:	e9 40 ff ff ff       	jmp    4007a0 <.plt>

0000000000400860 <posix_memalign@plt>:
  400860:	ff 25 0a 78 20 00    	jmp    QWORD PTR [rip+0x20780a]        # 608070 <posix_memalign@GLIBC_2.2.5>
  400866:	68 0b 00 00 00       	push   0xb
  40086b:	e9 30 ff ff ff       	jmp    4007a0 <.plt>

Disassembly of section .text:

0000000000400870 <main>:
  400870:	4c 8d 54 24 08       	lea    r10,[rsp+0x8]
  400875:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  400879:	41 ff 72 f8          	push   QWORD PTR [r10-0x8]
  40087d:	55                   	push   rbp
  40087e:	48 89 e5             	mov    rbp,rsp
  400881:	41 57                	push   r15
  400883:	41 56                	push   r14
  400885:	41 55                	push   r13
  400887:	41 54                	push   r12
  400889:	41 52                	push   r10
  40088b:	53                   	push   rbx
  40088c:	48 81 ec 20 02 00 00 	sub    rsp,0x220
  400893:	c5 fd 6f 05 25 70 00 	vmovdqa ymm0,YMMWORD PTR [rip+0x7025]        # 4078c0 <__dso_handle+0x138>
  40089a:	00 
  40089b:	89 bd b4 fd ff ff    	mov    DWORD PTR [rbp-0x24c],edi
  4008a1:	c5 fd 7f 85 50 ff ff 	vmovdqa YMMWORD PTR [rbp-0xb0],ymm0
  4008a8:	ff 
  4008a9:	c5 fd 6f 05 2f 70 00 	vmovdqa ymm0,YMMWORD PTR [rip+0x702f]        # 4078e0 <__dso_handle+0x158>
  4008b0:	00 
  4008b1:	bf 90 77 40 00       	mov    edi,0x407790
  4008b6:	c5 fd 7f 85 70 ff ff 	vmovdqa YMMWORD PTR [rbp-0x90],ymm0
  4008bd:	ff 
  4008be:	c5 fd 6f 05 3a 70 00 	vmovdqa ymm0,YMMWORD PTR [rip+0x703a]        # 407900 <__dso_handle+0x178>
  4008c5:	00 
  4008c6:	c5 fd 7f 45 90       	vmovdqa YMMWORD PTR [rbp-0x70],ymm0
  4008cb:	c5 fd 6f 05 4d 70 00 	vmovdqa ymm0,YMMWORD PTR [rip+0x704d]        # 407920 <__dso_handle+0x198>
  4008d2:	00 
  4008d3:	c5 fd 7f 45 b0       	vmovdqa YMMWORD PTR [rbp-0x50],ymm0
  4008d8:	c5 f8 77             	vzeroupper 
  4008db:	e8 d0 fe ff ff       	call   4007b0 <getenv@plt>
  4008e0:	c7 85 f0 fd ff ff 09 	mov    DWORD PTR [rbp-0x210],0x9
  4008e7:	00 00 00 
  4008ea:	48 85 c0             	test   rax,rax
  4008ed:	74 1f                	je     40090e <main+0x9e>
  4008ef:	bf 90 77 40 00       	mov    edi,0x407790
  4008f4:	e8 b7 fe ff ff       	call   4007b0 <getenv@plt>
  4008f9:	48 89 c7             	mov    rdi,rax
  4008fc:	ba 0a 00 00 00       	mov    edx,0xa
  400901:	31 f6                	xor    esi,esi
  400903:	e8 18 ff ff ff       	call   400820 <strtol@plt>
  400908:	89 85 f0 fd ff ff    	mov    DWORD PTR [rbp-0x210],eax
  40090e:	bf 97 77 40 00       	mov    edi,0x407797
  400913:	e8 98 fe ff ff       	call   4007b0 <getenv@plt>
  400918:	c5 fb 10 35 40 6f 00 	vmovsd xmm6,QWORD PTR [rip+0x6f40]        # 407860 <__dso_handle+0xd8>
  40091f:	00 
  400920:	c5 fb 11 b5 08 fe ff 	vmovsd QWORD PTR [rbp-0x1f8],xmm6
  400927:	ff 
  400928:	48 85 c0             	test   rax,rax
  40092b:	74 1c                	je     400949 <main+0xd9>
  40092d:	bf 97 77 40 00       	mov    edi,0x407797
  400932:	e8 79 fe ff ff       	call   4007b0 <getenv@plt>
  400937:	48 89 c7             	mov    rdi,rax
  40093a:	31 f6                	xor    esi,esi
  40093c:	e8 9f fe ff ff       	call   4007e0 <strtod@plt>
  400941:	c5 fb 11 85 08 fe ff 	vmovsd QWORD PTR [rbp-0x1f8],xmm0
  400948:	ff 
  400949:	bf a8 77 40 00       	mov    edi,0x4077a8
  40094e:	e8 7d fe ff ff       	call   4007d0 <puts@plt>
  400953:	48 8d 85 50 ff ff ff 	lea    rax,[rbp-0xb0]
  40095a:	48 89 85 b8 fd ff ff 	mov    QWORD PTR [rbp-0x248],rax
  400961:	c7 85 14 fe ff ff 00 	mov    DWORD PTR [rbp-0x1ec],0x0
  400968:	00 00 00 
  40096b:	c7 85 10 fe ff ff 00 	mov    DWORD PTR [rbp-0x1f0],0x0
  400972:	00 00 00 
  400975:	48 8b 85 b8 fd ff ff 	mov    rax,QWORD PTR [rbp-0x248]
  40097c:	44 8b 38             	mov    r15d,DWORD PTR [rax]
  40097f:	8b 78 04             	mov    edi,DWORD PTR [rax+0x4]
  400982:	48 63 48 08          	movsxd rcx,DWORD PTR [rax+0x8]
  400986:	48 63 58 0c          	movsxd rbx,DWORD PTR [rax+0xc]
  40098a:	49 63 c7             	movsxd rax,r15d
  40098d:	49 89 c5             	mov    r13,rax
  400990:	4c 0f af e9          	imul   r13,rcx
  400994:	89 8d 34 ff ff ff    	mov    DWORD PTR [rbp-0xcc],ecx
  40099a:	48 89 8d e0 fd ff ff 	mov    QWORD PTR [rbp-0x220],rcx
  4009a1:	48 63 cf             	movsxd rcx,edi
  4009a4:	48 89 85 c0 fe ff ff 	mov    QWORD PTR [rbp-0x140],rax
  4009ab:	48 0f af c1          	imul   rax,rcx
  4009af:	4c 0f af eb          	imul   r13,rbx
  4009b3:	89 bd 30 ff ff ff    	mov    DWORD PTR [rbp-0xd0],edi
  4009b9:	4c 8d 24 c0          	lea    r12,[rax+rax*8]
  4009bd:	48 89 85 d0 fd ff ff 	mov    QWORD PTR [rbp-0x230],rax
  4009c4:	8d 04 7f             	lea    eax,[rdi+rdi*2]
  4009c7:	c1 e0 03             	shl    eax,0x3
  4009ca:	4c 63 f0             	movsxd r14,eax
  4009cd:	4c 89 b5 c8 fd ff ff 	mov    QWORD PTR [rbp-0x238],r14
  4009d4:	4d 8d 75 01          	lea    r14,[r13+0x1]
  4009d8:	4c 89 f7             	mov    rdi,r14
  4009db:	48 89 8d d8 fd ff ff 	mov    QWORD PTR [rbp-0x228],rcx
  4009e2:	89 9d f4 fd ff ff    	mov    DWORD PTR [rbp-0x20c],ebx
  4009e8:	e8 d3 11 00 00       	call   401bc0 <buf>
  4009ed:	48 89 85 c0 fd ff ff 	mov    QWORD PTR [rbp-0x240],rax
  4009f4:	4c 89 f7             	mov    rdi,r14
  4009f7:	48 83 c0 04          	add    rax,0x4
  4009fb:	48 89 85 00 fe ff ff 	mov    QWORD PTR [rbp-0x200],rax
  400a02:	e8 b9 11 00 00       	call   401bc0 <buf>
  400a07:	48 89 c7             	mov    rdi,rax
  400a0a:	48 83 c7 04          	add    rdi,0x4
  400a0e:	48 89 bd e8 fd ff ff 	mov    QWORD PTR [rbp-0x218],rdi
  400a15:	4c 89 e7             	mov    rdi,r12
  400a18:	48 89 85 28 ff ff ff 	mov    QWORD PTR [rbp-0xd8],rax
  400a1f:	e8 9c 11 00 00       	call   401bc0 <buf>
  400a24:	4c 89 e7             	mov    rdi,r12
  400a27:	48 89 85 20 fe ff ff 	mov    QWORD PTR [rbp-0x1e0],rax
  400a2e:	e8 8d 11 00 00       	call   401bc0 <buf>
  400a33:	4c 8b b5 c8 fd ff ff 	mov    r14,QWORD PTR [rbp-0x238]
  400a3a:	48 89 85 f8 fd ff ff 	mov    QWORD PTR [rbp-0x208],rax
  400a41:	49 8d 7e 02          	lea    rdi,[r14+0x2]
  400a45:	e8 76 11 00 00       	call   401bc0 <buf>
  400a4a:	48 89 c7             	mov    rdi,rax
  400a4d:	48 83 c7 04          	add    rdi,0x4
  400a51:	48 89 bd 18 ff ff ff 	mov    QWORD PTR [rbp-0xe8],rdi
  400a58:	4a 8d 3c f5 00 00 00 	lea    rdi,[r14*8+0x0]
  400a5f:	00 
  400a60:	48 89 85 18 fe ff ff 	mov    QWORD PTR [rbp-0x1e8],rax
  400a67:	e8 c4 fd ff ff       	call   400830 <malloc@plt>
  400a6c:	4d 85 ed             	test   r13,r13
  400a6f:	48 89 85 48 fe ff ff 	mov    QWORD PTR [rbp-0x1b8],rax
  400a76:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  400a7a:	74 5a                	je     400ad6 <main+0x266>
  400a7c:	48 8b 85 00 fe ff ff 	mov    rax,QWORD PTR [rbp-0x200]
  400a83:	8b 15 fb 75 20 00    	mov    edx,DWORD PTR [rip+0x2075fb]        # 608084 <rng>
  400a89:	c5 fa 10 0d af 6e 00 	vmovss xmm1,DWORD PTR [rip+0x6eaf]        # 407940 <__dso_handle+0x1b8>
  400a90:	00 
  400a91:	48 89 c1             	mov    rcx,rax
  400a94:	4a 8d 34 a8          	lea    rsi,[rax+r13*4]
  400a98:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  400a9f:	00 
  400aa0:	69 d2 0d 66 19 00    	imul   edx,edx,0x19660d
  400aa6:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  400aaa:	48 83 c1 04          	add    rcx,0x4
  400aae:	81 c2 5f f3 6e 3c    	add    edx,0x3c6ef35f
  400ab4:	89 d0                	mov    eax,edx
  400ab6:	c1 e8 10             	shr    eax,0x10
  400ab9:	2d 00 80 00 00       	sub    eax,0x8000
  400abe:	c5 fa 2a c0          	vcvtsi2ss xmm0,xmm0,eax
  400ac2:	c5 fa 59 c1          	vmulss xmm0,xmm0,xmm1
  400ac6:	c5 fa 11 41 fc       	vmovss DWORD PTR [rcx-0x4],xmm0
  400acb:	48 39 ce             	cmp    rsi,rcx
  400ace:	75 d0                	jne    400aa0 <main+0x230>
  400ad0:	89 15 ae 75 20 00    	mov    DWORD PTR [rip+0x2075ae],edx        # 608084 <rng>
  400ad6:	4d 85 e4             	test   r12,r12
  400ad9:	74 63                	je     400b3e <main+0x2ce>
  400adb:	48 8b 85 d0 fd ff ff 	mov    rax,QWORD PTR [rbp-0x230]
  400ae2:	48 8b bd 20 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x1e0]
  400ae9:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  400aed:	8b 15 91 75 20 00    	mov    edx,DWORD PTR [rip+0x207591]        # 608084 <rng>
  400af3:	c5 fa 10 0d 45 6e 00 	vmovss xmm1,DWORD PTR [rip+0x6e45]        # 407940 <__dso_handle+0x1b8>
  400afa:	00 
  400afb:	48 89 f9             	mov    rcx,rdi
  400afe:	48 8d 34 87          	lea    rsi,[rdi+rax*4]
  400b02:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  400b08:	69 d2 0d 66 19 00    	imul   edx,edx,0x19660d
  400b0e:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  400b12:	48 83 c1 04          	add    rcx,0x4
  400b16:	81 c2 5f f3 6e 3c    	add    edx,0x3c6ef35f
  400b1c:	89 d0                	mov    eax,edx
  400b1e:	c1 e8 10             	shr    eax,0x10
  400b21:	2d 00 80 00 00       	sub    eax,0x8000
  400b26:	c5 fa 2a c0          	vcvtsi2ss xmm0,xmm0,eax
  400b2a:	c5 fa 59 c1          	vmulss xmm0,xmm0,xmm1
  400b2e:	c5 fa 11 41 fc       	vmovss DWORD PTR [rcx-0x4],xmm0
  400b33:	48 39 ce             	cmp    rsi,rcx
  400b36:	75 d0                	jne    400b08 <main+0x298>
  400b38:	89 15 46 75 20 00    	mov    DWORD PTR [rip+0x207546],edx        # 608084 <rng>
  400b3e:	45 85 ff             	test   r15d,r15d
  400b41:	0f 8e 16 06 00 00    	jle    40115d <main+0x8ed>
  400b47:	44 8b 85 34 ff ff ff 	mov    r8d,DWORD PTR [rbp-0xcc]
  400b4e:	45 85 c0             	test   r8d,r8d
  400b51:	0f 8e bc 04 00 00    	jle    401013 <main+0x7a3>
  400b57:	8b bd f4 fd ff ff    	mov    edi,DWORD PTR [rbp-0x20c]
  400b5d:	85 ff                	test   edi,edi
  400b5f:	0f 8e ae 04 00 00    	jle    401013 <main+0x7a3>
  400b65:	48 8b 85 e0 fd ff ff 	mov    rax,QWORD PTR [rbp-0x220]
  400b6c:	4c 8b 9d c0 fe ff ff 	mov    r11,QWORD PTR [rbp-0x140]
  400b73:	48 0f af c3          	imul   rax,rbx
  400b77:	4a 8d 0c 9d 00 00 00 	lea    rcx,[r11*4+0x0]
  400b7e:	00 
  400b7f:	31 d2                	xor    edx,edx
  400b81:	48 89 85 30 fe ff ff 	mov    QWORD PTR [rbp-0x1d0],rax
  400b88:	48 c1 e0 02          	shl    rax,0x2
  400b8c:	48 89 85 38 fe ff ff 	mov    QWORD PTR [rbp-0x1c8],rax
  400b93:	41 8d 47 ff          	lea    eax,[r15-0x1]
  400b97:	48 89 85 40 fe ff ff 	mov    QWORD PTR [rbp-0x1c0],rax
  400b9e:	4c 89 d8             	mov    rax,r11
  400ba1:	48 0f af c3          	imul   rax,rbx
  400ba5:	49 89 d1             	mov    r9,rdx
  400ba8:	8d 77 ff             	lea    esi,[rdi-0x1]
  400bab:	48 c1 e0 02          	shl    rax,0x2
  400baf:	48 89 85 00 ff ff ff 	mov    QWORD PTR [rbp-0x100],rax
  400bb6:	48 8d 43 ff          	lea    rax,[rbx-0x1]
  400bba:	48 0f af c1          	imul   rax,rcx
  400bbe:	48 85 c9             	test   rcx,rcx
  400bc1:	4d 89 de             	mov    r14,r11
  400bc4:	4c 0f 49 c8          	cmovns r9,rax
  400bc8:	48 0f 48 d0          	cmovs  rdx,rax
  400bcc:	4c 89 8d f0 fe ff ff 	mov    QWORD PTR [rbp-0x110],r9
  400bd3:	4c 89 d8             	mov    rax,r11
  400bd6:	4c 8b 8d 28 ff ff ff 	mov    r9,QWORD PTR [rbp-0xd8]
  400bdd:	48 c1 e0 04          	shl    rax,0x4
  400be1:	4c 01 c8             	add    rax,r9
  400be4:	48 89 85 d0 fe ff ff 	mov    QWORD PTR [rbp-0x130],rax
  400beb:	89 f8                	mov    eax,edi
  400bed:	c1 e8 03             	shr    eax,0x3
  400bf0:	48 89 95 f8 fe ff ff 	mov    QWORD PTR [rbp-0x108],rdx
  400bf7:	48 c1 e0 05          	shl    rax,0x5
  400bfb:	89 fa                	mov    edx,edi
  400bfd:	48 89 85 c8 fe ff ff 	mov    QWORD PTR [rbp-0x138],rax
  400c04:	89 d0                	mov    eax,edx
  400c06:	83 e2 f8             	and    edx,0xfffffff8
  400c09:	49 6b fb 0c          	imul   rdi,r11,0xc
  400c0d:	41 89 d3             	mov    r11d,edx
  400c10:	4c 89 9d b0 fe ff ff 	mov    QWORD PTR [rbp-0x150],r11
  400c17:	44 8d 5a 01          	lea    r11d,[rdx+0x1]
  400c1b:	44 89 9d bc fe ff ff 	mov    DWORD PTR [rbp-0x144],r11d
  400c22:	4c 89 9d a8 fe ff ff 	mov    QWORD PTR [rbp-0x158],r11
  400c29:	44 8d 5a 02          	lea    r11d,[rdx+0x2]
  400c2d:	44 89 9d b8 fe ff ff 	mov    DWORD PTR [rbp-0x148],r11d
  400c34:	4c 89 9d 98 fe ff ff 	mov    QWORD PTR [rbp-0x168],r11
  400c3b:	44 8d 5a 03          	lea    r11d,[rdx+0x3]
  400c3f:	44 89 9d a4 fe ff ff 	mov    DWORD PTR [rbp-0x15c],r11d
  400c46:	4c 89 9d 90 fe ff ff 	mov    QWORD PTR [rbp-0x170],r11
  400c4d:	44 8d 5a 04          	lea    r11d,[rdx+0x4]
  400c51:	4c 8b a5 00 fe ff ff 	mov    r12,QWORD PTR [rbp-0x200]
  400c58:	4c 8d 14 9d 00 00 00 	lea    r10,[rbx*4+0x0]
  400c5f:	00 
  400c60:	89 b5 dc fe ff ff    	mov    DWORD PTR [rbp-0x124],esi
  400c66:	89 95 d8 fe ff ff    	mov    DWORD PTR [rbp-0x128],edx
  400c6c:	44 89 9d a0 fe ff ff 	mov    DWORD PTR [rbp-0x160],r11d
  400c73:	4c 89 9d 80 fe ff ff 	mov    QWORD PTR [rbp-0x180],r11
  400c7a:	48 8d 34 b5 04 00 00 	lea    rsi,[rsi*4+0x4]
  400c81:	00 
  400c82:	44 8d 5a 05          	lea    r11d,[rdx+0x5]
  400c86:	83 c2 06             	add    edx,0x6
  400c89:	89 95 88 fe ff ff    	mov    DWORD PTR [rbp-0x178],edx
  400c8f:	48 89 95 70 fe ff ff 	mov    QWORD PTR [rbp-0x190],rdx
  400c96:	45 31 ed             	xor    r13d,r13d
  400c99:	48 89 b5 28 fe ff ff 	mov    QWORD PTR [rbp-0x1d8],rsi
  400ca0:	49 8d 52 fc          	lea    rdx,[r10-0x4]
  400ca4:	49 8d 71 fc          	lea    rsi,[r9-0x4]
  400ca8:	4c 89 a5 60 fe ff ff 	mov    QWORD PTR [rbp-0x1a0],r12
  400caf:	4c 89 95 08 ff ff ff 	mov    QWORD PTR [rbp-0xf8],r10
  400cb6:	44 89 9d 8c fe ff ff 	mov    DWORD PTR [rbp-0x174],r11d
  400cbd:	4c 89 9d 78 fe ff ff 	mov    QWORD PTR [rbp-0x188],r11
  400cc4:	48 c7 85 68 fe ff ff 	mov    QWORD PTR [rbp-0x198],0x0
  400ccb:	00 00 00 00 
  400ccf:	48 89 95 e8 fe ff ff 	mov    QWORD PTR [rbp-0x118],rdx
  400cd6:	48 89 b5 50 fe ff ff 	mov    QWORD PTR [rbp-0x1b0],rsi
  400cdd:	4c 89 ad e0 fe ff ff 	mov    QWORD PTR [rbp-0x120],r13
  400ce4:	48 89 9d 10 ff ff ff 	mov    QWORD PTR [rbp-0xf0],rbx
  400ceb:	44 89 bd b0 fd ff ff 	mov    DWORD PTR [rbp-0x250],r15d
  400cf2:	41 89 c5             	mov    r13d,eax
  400cf5:	4c 8b bd e8 fd ff ff 	mov    r15,QWORD PTR [rbp-0x218]
  400cfc:	48 8b 85 e0 fe ff ff 	mov    rax,QWORD PTR [rbp-0x120]
  400d03:	49 c1 e6 05          	shl    r14,0x5
  400d07:	48 ff c0             	inc    rax
  400d0a:	48 89 85 58 fe ff ff 	mov    QWORD PTR [rbp-0x1a8],rax
  400d11:	4c 8d 0c 85 00 00 00 	lea    r9,[rax*4+0x0]
  400d18:	00 
  400d19:	4c 8b 85 60 fe ff ff 	mov    r8,QWORD PTR [rbp-0x1a0]
  400d20:	48 8b 85 28 fe ff ff 	mov    rax,QWORD PTR [rbp-0x1d8]
  400d27:	c7 85 38 ff ff ff 00 	mov    DWORD PTR [rbp-0xc8],0x0
  400d2e:	00 00 00 
  400d31:	4c 01 c0             	add    rax,r8
  400d34:	48 89 85 20 ff ff ff 	mov    QWORD PTR [rbp-0xe0],rax
  400d3b:	4c 8b 9d 68 fe ff ff 	mov    r11,QWORD PTR [rbp-0x198]
  400d42:	45 31 d2             	xor    r10d,r10d
  400d45:	0f 1f 00             	nop    DWORD PTR [rax]
  400d48:	48 8b 85 e8 fe ff ff 	mov    rax,QWORD PTR [rbp-0x118]
  400d4f:	48 8b b5 28 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xd8]
  400d56:	4a 8d 14 00          	lea    rdx,[rax+r8*1]
  400d5a:	48 8b 85 f8 fe ff ff 	mov    rax,QWORD PTR [rbp-0x108]
  400d61:	4c 01 c8             	add    rax,r9
  400d64:	48 01 f0             	add    rax,rsi
  400d67:	48 39 c2             	cmp    rdx,rax
  400d6a:	48 8b 85 f0 fe ff ff 	mov    rax,QWORD PTR [rbp-0x110]
  400d71:	0f 92 c2             	setb   dl
  400d74:	4c 01 c8             	add    rax,r9
  400d77:	48 01 f0             	add    rax,rsi
  400d7a:	49 39 c0             	cmp    r8,rax
  400d7d:	0f 97 c0             	seta   al
  400d80:	08 c2                	or     dl,al
  400d82:	0f 84 48 02 00 00    	je     400fd0 <main+0x760>
  400d88:	83 bd dc fe ff ff 09 	cmp    DWORD PTR [rbp-0x124],0x9
  400d8f:	0f 86 3b 02 00 00    	jbe    400fd0 <main+0x760>
  400d95:	4a 8d 14 0e          	lea    rdx,[rsi+r9*1]
  400d99:	48 8b 85 d0 fe ff ff 	mov    rax,QWORD PTR [rbp-0x130]
  400da0:	48 8b b5 c8 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x138]
  400da7:	4c 01 c8             	add    rax,r9
  400daa:	49 8d 1c 30          	lea    rbx,[r8+rsi*1]
  400dae:	4c 89 c6             	mov    rsi,r8
  400db1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  400db8:	c5 fc 10 06          	vmovups ymm0,YMMWORD PTR [rsi]
  400dbc:	48 83 c6 20          	add    rsi,0x20
  400dc0:	c5 fa 11 02          	vmovss DWORD PTR [rdx],xmm0
  400dc4:	c4 e3 79 17 04 0a 01 	vextractps DWORD PTR [rdx+rcx*1],xmm0,0x1
  400dcb:	c4 e3 79 17 04 4a 02 	vextractps DWORD PTR [rdx+rcx*2],xmm0,0x2
  400dd2:	c4 e3 79 17 04 3a 03 	vextractps DWORD PTR [rdx+rdi*1],xmm0,0x3
  400dd9:	c4 e3 7d 19 c0 01    	vextractf128 xmm0,ymm0,0x1
  400ddf:	c5 fa 11 00          	vmovss DWORD PTR [rax],xmm0
  400de3:	4c 01 f2             	add    rdx,r14
  400de6:	c4 e3 79 17 04 08 01 	vextractps DWORD PTR [rax+rcx*1],xmm0,0x1
  400ded:	c4 e3 79 17 04 48 02 	vextractps DWORD PTR [rax+rcx*2],xmm0,0x2
  400df4:	c4 e3 79 17 04 38 03 	vextractps DWORD PTR [rax+rdi*1],xmm0,0x3
  400dfb:	4c 01 f0             	add    rax,r14
  400dfe:	48 39 f3             	cmp    rbx,rsi
  400e01:	75 b5                	jne    400db8 <main+0x548>
  400e03:	44 3b ad d8 fe ff ff 	cmp    r13d,DWORD PTR [rbp-0x128]
  400e0a:	0f 84 3e 01 00 00    	je     400f4e <main+0x6de>
  400e10:	48 8b b5 b0 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x150]
  400e17:	48 8b 9d e0 fe ff ff 	mov    rbx,QWORD PTR [rbp-0x120]
  400e1e:	4a 8d 04 1e          	lea    rax,[rsi+r11*1]
  400e22:	c4 c1 7a 10 04 84    	vmovss xmm0,DWORD PTR [r12+rax*4]
  400e28:	49 8d 04 32          	lea    rax,[r10+rsi*1]
  400e2c:	48 8b b5 c0 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x140]
  400e33:	48 0f af c6          	imul   rax,rsi
  400e37:	48 01 d8             	add    rax,rbx
  400e3a:	c4 c1 7a 11 04 87    	vmovss DWORD PTR [r15+rax*4],xmm0
  400e40:	44 3b ad bc fe ff ff 	cmp    r13d,DWORD PTR [rbp-0x144]
  400e47:	0f 8e 01 01 00 00    	jle    400f4e <main+0x6de>
  400e4d:	48 8b 95 a8 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x158]
  400e54:	49 8d 04 13          	lea    rax,[r11+rdx*1]
  400e58:	c4 c1 7a 10 04 84    	vmovss xmm0,DWORD PTR [r12+rax*4]
  400e5e:	49 8d 04 12          	lea    rax,[r10+rdx*1]
  400e62:	48 0f af c6          	imul   rax,rsi
  400e66:	48 01 d8             	add    rax,rbx
  400e69:	c4 c1 7a 11 04 87    	vmovss DWORD PTR [r15+rax*4],xmm0
  400e6f:	44 3b ad b8 fe ff ff 	cmp    r13d,DWORD PTR [rbp-0x148]
  400e76:	0f 8e d2 00 00 00    	jle    400f4e <main+0x6de>
  400e7c:	48 8b 95 98 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x168]
  400e83:	49 8d 04 13          	lea    rax,[r11+rdx*1]
  400e87:	c4 c1 7a 10 04 84    	vmovss xmm0,DWORD PTR [r12+rax*4]
  400e8d:	49 8d 04 12          	lea    rax,[r10+rdx*1]
  400e91:	48 0f af c6          	imul   rax,rsi
  400e95:	48 01 d8             	add    rax,rbx
  400e98:	c4 c1 7a 11 04 87    	vmovss DWORD PTR [r15+rax*4],xmm0
  400e9e:	44 3b ad a4 fe ff ff 	cmp    r13d,DWORD PTR [rbp-0x15c]
  400ea5:	0f 8e a3 00 00 00    	jle    400f4e <main+0x6de>
  400eab:	48 8b 95 90 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x170]
  400eb2:	49 8d 04 13          	lea    rax,[r11+rdx*1]
  400eb6:	c4 c1 7a 10 04 84    	vmovss xmm0,DWORD PTR [r12+rax*4]
  400ebc:	49 8d 04 12          	lea    rax,[r10+rdx*1]
  400ec0:	48 0f af c6          	imul   rax,rsi
  400ec4:	48 01 d8             	add    rax,rbx
  400ec7:	c4 c1 7a 11 04 87    	vmovss DWORD PTR [r15+rax*4],xmm0
  400ecd:	44 3b ad a0 fe ff ff 	cmp    r13d,DWORD PTR [rbp-0x160]
  400ed4:	7e 78                	jle    400f4e <main+0x6de>
  400ed6:	48 8b 95 80 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x180]
  400edd:	49 8d 04 13          	lea    rax,[r11+rdx*1]
  400ee1:	c4 c1 7a 10 04 84    	vmovss xmm0,DWORD PTR [r12+rax*4]
  400ee7:	49 8d 04 12          	lea    rax,[r10+rdx*1]
  400eeb:	48 0f af c6          	imul   rax,rsi
  400eef:	48 01 d8             	add    rax,rbx
  400ef2:	c4 c1 7a 11 04 87    	vmovss DWORD PTR [r15+rax*4],xmm0
  400ef8:	44 3b ad 8c fe ff ff 	cmp    r13d,DWORD PTR [rbp-0x174]
  400eff:	7e 4d                	jle    400f4e <main+0x6de>
  400f01:	48 8b 95 78 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x188]
  400f08:	49 8d 04 13          	lea    rax,[r11+rdx*1]
  400f0c:	c4 c1 7a 10 04 84    	vmovss xmm0,DWORD PTR [r12+rax*4]
  400f12:	49 8d 04 12          	lea    rax,[r10+rdx*1]
  400f16:	48 0f af c6          	imul   rax,rsi
  400f1a:	48 01 d8             	add    rax,rbx
  400f1d:	c4 c1 7a 11 04 87    	vmovss DWORD PTR [r15+rax*4],xmm0
  400f23:	44 3b ad 88 fe ff ff 	cmp    r13d,DWORD PTR [rbp-0x178]
  400f2a:	7e 22                	jle    400f4e <main+0x6de>
  400f2c:	48 8b 95 70 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x190]
  400f33:	49 8d 04 13          	lea    rax,[r11+rdx*1]
  400f37:	c4 c1 7a 10 04 84    	vmovss xmm0,DWORD PTR [r12+rax*4]
  400f3d:	49 8d 04 12          	lea    rax,[r10+rdx*1]
  400f41:	48 0f af c6          	imul   rax,rsi
  400f45:	48 01 d8             	add    rax,rbx
  400f48:	c4 c1 7a 11 04 87    	vmovss DWORD PTR [r15+rax*4],xmm0
  400f4e:	ff 85 38 ff ff ff    	inc    DWORD PTR [rbp-0xc8]
  400f54:	48 8b b5 08 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xf8]
  400f5b:	4c 03 8d 00 ff ff ff 	add    r9,QWORD PTR [rbp-0x100]
  400f62:	49 01 f0             	add    r8,rsi
  400f65:	48 01 b5 20 ff ff ff 	add    QWORD PTR [rbp-0xe0],rsi
  400f6c:	8b 85 38 ff ff ff    	mov    eax,DWORD PTR [rbp-0xc8]
  400f72:	48 8b b5 10 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xf0]
  400f79:	49 01 f3             	add    r11,rsi
  400f7c:	49 01 f2             	add    r10,rsi
  400f7f:	39 85 34 ff ff ff    	cmp    DWORD PTR [rbp-0xcc],eax
  400f85:	0f 85 bd fd ff ff    	jne    400d48 <main+0x4d8>
  400f8b:	48 8b b5 38 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x1c8]
  400f92:	48 01 b5 60 fe ff ff 	add    QWORD PTR [rbp-0x1a0],rsi
  400f99:	48 8b b5 30 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x1d0]
  400fa0:	48 01 b5 68 fe ff ff 	add    QWORD PTR [rbp-0x198],rsi
  400fa7:	48 8b b5 e0 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x120]
  400fae:	48 39 b5 40 fe ff ff 	cmp    QWORD PTR [rbp-0x1c0],rsi
  400fb5:	74 4b                	je     401002 <main+0x792>
  400fb7:	48 8b 85 58 fe ff ff 	mov    rax,QWORD PTR [rbp-0x1a8]
  400fbe:	48 89 85 e0 fe ff ff 	mov    QWORD PTR [rbp-0x120],rax
  400fc5:	e9 3d fd ff ff       	jmp    400d07 <main+0x497>
  400fca:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  400fd0:	48 8b 85 50 fe ff ff 	mov    rax,QWORD PTR [rbp-0x1b0]
  400fd7:	48 8b b5 20 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xe0]
  400fde:	4a 8d 14 08          	lea    rdx,[rax+r9*1]
  400fe2:	4c 89 c0             	mov    rax,r8
  400fe5:	0f 1f 00             	nop    DWORD PTR [rax]
  400fe8:	c5 fa 10 00          	vmovss xmm0,DWORD PTR [rax]
  400fec:	48 83 c0 04          	add    rax,0x4
  400ff0:	c5 fa 11 42 04       	vmovss DWORD PTR [rdx+0x4],xmm0
  400ff5:	48 01 ca             	add    rdx,rcx
  400ff8:	48 39 c6             	cmp    rsi,rax
  400ffb:	75 eb                	jne    400fe8 <main+0x778>
  400ffd:	e9 4c ff ff ff       	jmp    400f4e <main+0x6de>
  401002:	44 8b bd b0 fd ff ff 	mov    r15d,DWORD PTR [rbp-0x250]
  401009:	48 8b 9d 10 ff ff ff 	mov    rbx,QWORD PTR [rbp-0xf0]
  401010:	c5 f8 77             	vzeroupper 
  401013:	8b bd 30 ff ff ff    	mov    edi,DWORD PTR [rbp-0xd0]
  401019:	85 ff                	test   edi,edi
  40101b:	0f 8e 3c 01 00 00    	jle    40115d <main+0x8ed>
  401021:	48 8b 85 c0 fe ff ff 	mov    rax,QWORD PTR [rbp-0x140]
  401028:	48 8b 8d 20 fe ff ff 	mov    rcx,QWORD PTR [rbp-0x1e0]
  40102f:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  401033:	48 c1 e0 02          	shl    rax,0x2
  401037:	48 89 85 20 ff ff ff 	mov    QWORD PTR [rbp-0xe0],rax
  40103e:	41 8d 47 ff          	lea    eax,[r15-0x1]
  401042:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  401046:	49 89 ce             	mov    r14,rcx
  401049:	48 8d 4c 81 24       	lea    rcx,[rcx+rax*4+0x24]
  40104e:	8b 85 30 ff ff ff    	mov    eax,DWORD PTR [rbp-0xd0]
  401054:	48 8b bd f8 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x208]
  40105b:	ff c8                	dec    eax
  40105d:	48 8d 44 87 04       	lea    rax,[rdi+rax*4+0x4]
  401062:	48 89 85 38 ff ff ff 	mov    QWORD PTR [rbp-0xc8],rax
  401069:	48 8b 85 d8 fd ff ff 	mov    rax,QWORD PTR [rbp-0x228]
  401070:	48 89 fa             	mov    rdx,rdi
  401073:	4c 8d 2c 85 00 00 00 	lea    r13,[rax*4+0x0]
  40107a:	00 
  40107b:	48 8b 85 d0 fd ff ff 	mov    rax,QWORD PTR [rbp-0x230]
  401082:	44 89 bd 10 ff ff ff 	mov    DWORD PTR [rbp-0xf0],r15d
  401089:	4c 8d 0c 00          	lea    r9,[rax+rax*1]
  40108d:	48 8d 34 c5 00 00 00 	lea    rsi,[rax*8+0x0]
  401094:	00 
  401095:	49 8d 3c 01          	lea    rdi,[r9+rax*1]
  401099:	4c 8d 04 85 00 00 00 	lea    r8,[rax*4+0x0]
  4010a0:	00 
  4010a1:	49 89 f2             	mov    r10,rsi
  4010a4:	48 89 9d 08 ff ff ff 	mov    QWORD PTR [rbp-0xf8],rbx
  4010ab:	4d 8d 24 00          	lea    r12,[r8+rax*1]
  4010af:	4c 8d 1c 3f          	lea    r11,[rdi+rdi*1]
  4010b3:	49 29 c2             	sub    r10,rax
  4010b6:	49 89 d7             	mov    r15,rdx
  4010b9:	48 89 c3             	mov    rbx,rax
  4010bc:	4c 89 fa             	mov    rdx,r15
  4010bf:	4c 89 f0             	mov    rax,r14
  4010c2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  4010c8:	c5 fa 10 00          	vmovss xmm0,DWORD PTR [rax]
  4010cc:	48 83 c0 24          	add    rax,0x24
  4010d0:	c5 fa 11 02          	vmovss DWORD PTR [rdx],xmm0
  4010d4:	c5 fa 10 40 e0       	vmovss xmm0,DWORD PTR [rax-0x20]
  4010d9:	c5 fa 11 04 9a       	vmovss DWORD PTR [rdx+rbx*4],xmm0
  4010de:	c5 fa 10 40 e4       	vmovss xmm0,DWORD PTR [rax-0x1c]
  4010e3:	c4 a1 7a 11 04 8a    	vmovss DWORD PTR [rdx+r9*4],xmm0
  4010e9:	c5 fa 10 40 e8       	vmovss xmm0,DWORD PTR [rax-0x18]
  4010ee:	c5 fa 11 04 ba       	vmovss DWORD PTR [rdx+rdi*4],xmm0
  4010f3:	c5 fa 10 40 ec       	vmovss xmm0,DWORD PTR [rax-0x14]
  4010f8:	c4 a1 7a 11 04 82    	vmovss DWORD PTR [rdx+r8*4],xmm0
  4010fe:	c5 fa 10 40 f0       	vmovss xmm0,DWORD PTR [rax-0x10]
  401103:	c4 a1 7a 11 04 a2    	vmovss DWORD PTR [rdx+r12*4],xmm0
  401109:	c5 fa 10 40 f4       	vmovss xmm0,DWORD PTR [rax-0xc]
  40110e:	c4 a1 7a 11 04 9a    	vmovss DWORD PTR [rdx+r11*4],xmm0
  401114:	c5 fa 10 40 f8       	vmovss xmm0,DWORD PTR [rax-0x8]
  401119:	c4 a1 7a 11 04 92    	vmovss DWORD PTR [rdx+r10*4],xmm0
  40111f:	c5 fa 10 40 fc       	vmovss xmm0,DWORD PTR [rax-0x4]
  401124:	c5 fa 11 04 b2       	vmovss DWORD PTR [rdx+rsi*4],xmm0
  401129:	4c 01 ea             	add    rdx,r13
  40112c:	48 39 c1             	cmp    rcx,rax
  40112f:	75 97                	jne    4010c8 <main+0x858>
  401131:	48 8b 85 20 ff ff ff 	mov    rax,QWORD PTR [rbp-0xe0]
  401138:	49 83 c7 04          	add    r15,0x4
  40113c:	49 01 c6             	add    r14,rax
  40113f:	48 01 c1             	add    rcx,rax
  401142:	4c 39 bd 38 ff ff ff 	cmp    QWORD PTR [rbp-0xc8],r15
  401149:	0f 85 6d ff ff ff    	jne    4010bc <main+0x84c>
  40114f:	44 8b bd 10 ff ff ff 	mov    r15d,DWORD PTR [rbp-0xf0]
  401156:	48 8b 9d 08 ff ff ff 	mov    rbx,QWORD PTR [rbp-0xf8]
  40115d:	8b 35 fd 67 00 00    	mov    esi,DWORD PTR [rip+0x67fd]        # 407960 <nvariants>
  401163:	85 f6                	test   esi,esi
  401165:	0f 8e a6 04 00 00    	jle    401611 <main+0xda1>
  40116b:	48 8b bd c8 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x238]
  401172:	48 8b 85 18 fe ff ff 	mov    rax,QWORD PTR [rbp-0x1e8]
  401179:	4c 8b a5 e0 fd ff ff 	mov    r12,QWORD PTR [rbp-0x220]
  401180:	48 8d 44 b8 04       	lea    rax,[rax+rdi*4+0x4]
  401185:	48 89 85 10 ff ff ff 	mov    QWORD PTR [rbp-0xf0],rax
  40118c:	8b 85 10 fe ff ff    	mov    eax,DWORD PTR [rbp-0x1f0]
  401192:	48 8b bd 20 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x1e0]
  401199:	03 05 c1 67 00 00    	add    eax,DWORD PTR [rip+0x67c1]        # 407960 <nvariants>
  40119f:	89 85 dc fe ff ff    	mov    DWORD PTR [rbp-0x124],eax
  4011a5:	48 8b 85 c0 fe ff ff 	mov    rax,QWORD PTR [rbp-0x140]
  4011ac:	4c 0f af e3          	imul   r12,rbx
  4011b0:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  4011b4:	4c 8d 2c 85 00 00 00 	lea    r13,[rax*4+0x0]
  4011bb:	00 
  4011bc:	41 8d 47 ff          	lea    eax,[r15-0x1]
  4011c0:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  4011c4:	48 8d 44 87 24       	lea    rax,[rdi+rax*4+0x24]
  4011c9:	48 89 85 d0 fe ff ff 	mov    QWORD PTR [rbp-0x130],rax
  4011d0:	48 8b 85 d8 fd ff ff 	mov    rax,QWORD PTR [rbp-0x228]
  4011d7:	48 c7 85 00 ff ff ff 	mov    QWORD PTR [rbp-0x100],0x6080a0
  4011de:	a0 80 60 00 
  4011e2:	48 c1 e0 02          	shl    rax,0x2
  4011e6:	48 89 85 f8 fe ff ff 	mov    QWORD PTR [rbp-0x108],rax
  4011ed:	4c 89 ad 20 ff ff ff 	mov    QWORD PTR [rbp-0xe0],r13
  4011f4:	4c 8b ad c0 fd ff ff 	mov    r13,QWORD PTR [rbp-0x240]
  4011fb:	49 c1 e4 02          	shl    r12,0x2
  4011ff:	48 8b 85 00 ff ff ff 	mov    rax,QWORD PTR [rbp-0x100]
  401206:	8b 8d 30 ff ff ff    	mov    ecx,DWORD PTR [rbp-0xd0]
  40120c:	48 8b 38             	mov    rdi,QWORD PTR [rax]
  40120f:	44 8b 48 10          	mov    r9d,DWORD PTR [rax+0x10]
  401213:	48 89 bd e0 fe ff ff 	mov    QWORD PTR [rbp-0x120],rdi
  40121a:	48 8b 78 08          	mov    rdi,QWORD PTR [rax+0x8]
  40121e:	48 89 bd f0 fe ff ff 	mov    QWORD PTR [rbp-0x110],rdi
  401225:	8b 78 14             	mov    edi,DWORD PTR [rax+0x14]
  401228:	8b 40 18             	mov    eax,DWORD PTR [rax+0x18]
  40122b:	89 bd 08 ff ff ff    	mov    DWORD PTR [rbp-0xf8],edi
  401231:	89 85 e8 fe ff ff    	mov    DWORD PTR [rbp-0x118],eax
  401237:	85 c9                	test   ecx,ecx
  401239:	0f 8e 8a 01 00 00    	jle    4013c9 <main+0xb59>
  40123f:	48 8b 85 48 fe ff ff 	mov    rax,QWORD PTR [rbp-0x1b8]
  401246:	48 8b b5 d0 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x130]
  40124d:	48 05 c0 00 00 00    	add    rax,0xc0
  401253:	48 89 85 38 ff ff ff 	mov    QWORD PTR [rbp-0xc8],rax
  40125a:	4c 8b 95 20 fe ff ff 	mov    r10,QWORD PTR [rbp-0x1e0]
  401261:	45 31 f6             	xor    r14d,r14d
  401264:	45 31 db             	xor    r11d,r11d
  401267:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  40126e:	00 00 
  401270:	4d 63 c6             	movsxd r8,r14d
  401273:	48 8b 85 48 fe ff ff 	mov    rax,QWORD PTR [rbp-0x1b8]
  40127a:	49 c1 e0 03          	shl    r8,0x3
  40127e:	4a 8d 0c 00          	lea    rcx,[rax+r8*1]
  401282:	31 ff                	xor    edi,edi
  401284:	4c 03 85 38 ff ff ff 	add    r8,QWORD PTR [rbp-0xc8]
  40128b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  401290:	c5 f9 28 c3          	vmovapd xmm0,xmm3
  401294:	45 85 ff             	test   r15d,r15d
  401297:	0f 8e f7 00 00 00    	jle    401394 <main+0xb24>
  40129d:	48 63 c7             	movsxd rax,edi
  4012a0:	49 8d 54 85 00       	lea    rdx,[r13+rax*4+0x0]
  4012a5:	c5 f9 28 c3          	vmovapd xmm0,xmm3
  4012a9:	4c 89 d0             	mov    rax,r10
  4012ac:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  4012b0:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  4012b4:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
  4012b8:	c5 f2 5a 4a 04       	vcvtss2sd xmm1,xmm1,DWORD PTR [rdx+0x4]
  4012bd:	c5 ea 5a 10          	vcvtss2sd xmm2,xmm2,DWORD PTR [rax]
  4012c1:	c4 e2 f1 b9 c2       	vfmadd231sd xmm0,xmm1,xmm2
  4012c6:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  4012ca:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
  4012ce:	c5 f2 5a 4a 08       	vcvtss2sd xmm1,xmm1,DWORD PTR [rdx+0x8]
  4012d3:	c5 ea 5a 50 04       	vcvtss2sd xmm2,xmm2,DWORD PTR [rax+0x4]
  4012d8:	c4 e2 f1 b9 c2       	vfmadd231sd xmm0,xmm1,xmm2
  4012dd:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  4012e1:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
  4012e5:	c5 ea 5a 50 08       	vcvtss2sd xmm2,xmm2,DWORD PTR [rax+0x8]
  4012ea:	c5 f2 5a 4a 0c       	vcvtss2sd xmm1,xmm1,DWORD PTR [rdx+0xc]
  4012ef:	c4 e2 f9 99 ca       	vfmadd132sd xmm1,xmm0,xmm2
  4012f4:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  4012f8:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
  4012fc:	c5 fa 5a 44 9a 04    	vcvtss2sd xmm0,xmm0,DWORD PTR [rdx+rbx*4+0x4]
  401302:	c5 ea 5a 50 0c       	vcvtss2sd xmm2,xmm2,DWORD PTR [rax+0xc]
  401307:	c4 e2 f9 b9 ca       	vfmadd231sd xmm1,xmm0,xmm2
  40130c:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401310:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
  401314:	c5 ea 5a 50 10       	vcvtss2sd xmm2,xmm2,DWORD PTR [rax+0x10]
  401319:	c5 fa 5a 44 9a 08    	vcvtss2sd xmm0,xmm0,DWORD PTR [rdx+rbx*4+0x8]
  40131f:	c4 e2 f1 99 c2       	vfmadd132sd xmm0,xmm1,xmm2
  401324:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  401328:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
  40132c:	c5 f2 5a 4c 9a 0c    	vcvtss2sd xmm1,xmm1,DWORD PTR [rdx+rbx*4+0xc]
  401332:	c5 ea 5a 50 14       	vcvtss2sd xmm2,xmm2,DWORD PTR [rax+0x14]
  401337:	c4 e2 f1 b9 c2       	vfmadd231sd xmm0,xmm1,xmm2
  40133c:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  401340:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
  401344:	c5 ea 5a 50 18       	vcvtss2sd xmm2,xmm2,DWORD PTR [rax+0x18]
  401349:	c5 f2 5a 4c da 04    	vcvtss2sd xmm1,xmm1,DWORD PTR [rdx+rbx*8+0x4]
  40134f:	c4 e2 f9 99 ca       	vfmadd132sd xmm1,xmm0,xmm2
  401354:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401358:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
  40135c:	c5 fa 5a 44 da 08    	vcvtss2sd xmm0,xmm0,DWORD PTR [rdx+rbx*8+0x8]
  401362:	c5 ea 5a 50 1c       	vcvtss2sd xmm2,xmm2,DWORD PTR [rax+0x1c]
  401367:	c4 e2 f9 b9 ca       	vfmadd231sd xmm1,xmm0,xmm2
  40136c:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
  401370:	c5 ea 5a 50 20       	vcvtss2sd xmm2,xmm2,DWORD PTR [rax+0x20]
  401375:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401379:	48 83 c0 24          	add    rax,0x24
  40137d:	c5 fa 5a 44 da 0c    	vcvtss2sd xmm0,xmm0,DWORD PTR [rdx+rbx*8+0xc]
  401383:	4c 01 e2             	add    rdx,r12
  401386:	c4 e2 f1 99 c2       	vfmadd132sd xmm0,xmm1,xmm2
  40138b:	48 39 c6             	cmp    rsi,rax
  40138e:	0f 85 1c ff ff ff    	jne    4012b0 <main+0xa40>
  401394:	c5 fb 11 01          	vmovsd QWORD PTR [rcx],xmm0
  401398:	48 83 c1 08          	add    rcx,0x8
  40139c:	44 01 cf             	add    edi,r9d
  40139f:	49 39 c8             	cmp    r8,rcx
  4013a2:	0f 85 e8 fe ff ff    	jne    401290 <main+0xa20>
  4013a8:	48 8b 85 20 ff ff ff 	mov    rax,QWORD PTR [rbp-0xe0]
  4013af:	41 ff c3             	inc    r11d
  4013b2:	41 83 c6 18          	add    r14d,0x18
  4013b6:	49 01 c2             	add    r10,rax
  4013b9:	48 01 c6             	add    rsi,rax
  4013bc:	44 39 9d 30 ff ff ff 	cmp    DWORD PTR [rbp-0xd0],r11d
  4013c3:	0f 85 a7 fe ff ff    	jne    401270 <main+0xa00>
  4013c9:	44 8b 9d 08 ff ff ff 	mov    r11d,DWORD PTR [rbp-0xf8]
  4013d0:	48 8b 85 10 ff ff ff 	mov    rax,QWORD PTR [rbp-0xf0]
  4013d7:	44 8b b5 e8 fe ff ff 	mov    r14d,DWORD PTR [rbp-0x118]
  4013de:	48 8b b5 20 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x1e0]
  4013e5:	45 85 db             	test   r11d,r11d
  4013e8:	48 8b bd 00 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x200]
  4013ef:	c7 00 00 e4 40 46    	mov    DWORD PTR [rax],0x4640e400
  4013f5:	8b 8d f4 fd ff ff    	mov    ecx,DWORD PTR [rbp-0x20c]
  4013fb:	48 8b 85 18 fe ff ff 	mov    rax,QWORD PTR [rbp-0x1e8]
  401402:	48 0f 45 b5 f8 fd ff 	cmovne rsi,QWORD PTR [rbp-0x208]
  401409:	ff 
  40140a:	45 85 f6             	test   r14d,r14d
  40140d:	48 0f 45 bd e8 fd ff 	cmovne rdi,QWORD PTR [rbp-0x218]
  401414:	ff 
  401415:	48 83 ec 08          	sub    rsp,0x8
  401419:	c7 00 00 e4 40 46    	mov    DWORD PTR [rax],0x4640e400
  40141f:	44 8b b5 30 ff ff ff 	mov    r14d,DWORD PTR [rbp-0xd0]
  401426:	51                   	push   rcx
  401427:	48 8b 95 18 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xe8]
  40142e:	44 8b 8d 34 ff ff ff 	mov    r9d,DWORD PTR [rbp-0xcc]
  401435:	4c 8b 95 f0 fe ff ff 	mov    r10,QWORD PTR [rbp-0x110]
  40143c:	45 89 f0             	mov    r8d,r14d
  40143f:	44 89 f9             	mov    ecx,r15d
  401442:	41 ff d2             	call   r10
  401445:	58                   	pop    rax
  401446:	45 85 f6             	test   r14d,r14d
  401449:	5a                   	pop    rdx
  40144a:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  40144e:	0f 8e 5f 01 00 00    	jle    4015b3 <main+0xd43>
  401454:	c5 7b 10 05 14 64 00 	vmovsd xmm8,QWORD PTR [rip+0x6414]        # 407870 <__dso_handle+0xe8>
  40145b:	00 
  40145c:	c5 fb 10 3d 14 64 00 	vmovsd xmm7,QWORD PTR [rip+0x6414]        # 407878 <__dso_handle+0xf0>
  401463:	00 
  401464:	48 8b 95 48 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x1b8]
  40146b:	c5 fa 7e 15 dd 64 00 	vmovq  xmm2,QWORD PTR [rip+0x64dd]        # 407950 <__dso_handle+0x1c8>
  401472:	00 
  401473:	c5 fb 10 35 ed 63 00 	vmovsd xmm6,QWORD PTR [rip+0x63ed]        # 407868 <__dso_handle+0xe0>
  40147a:	00 
  40147b:	48 8b b5 f8 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x108]
  401482:	44 8b 9d 08 ff ff ff 	mov    r11d,DWORD PTR [rbp-0xf8]
  401489:	45 8d 46 ff          	lea    r8d,[r14-0x1]
  40148d:	31 ff                	xor    edi,edi
  40148f:	31 c9                	xor    ecx,ecx
  401491:	c4 41 79 28 d0       	vmovapd xmm10,xmm8
  401496:	c5 79 28 cf          	vmovapd xmm9,xmm7
  40149a:	41 89 ca             	mov    r10d,ecx
  40149d:	45 85 db             	test   r11d,r11d
  4014a0:	0f 85 b0 00 00 00    	jne    401556 <main+0xce6>
  4014a6:	4c 8b 8d 18 fe ff ff 	mov    r9,QWORD PTR [rbp-0x1e8]
  4014ad:	89 f8                	mov    eax,edi
  4014af:	4d 8d 34 81          	lea    r14,[r9+rax*4]
  4014b3:	31 c0                	xor    eax,eax
  4014b5:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  4014b9:	c4 c1 7a 5a 44 86 04 	vcvtss2sd xmm0,xmm0,DWORD PTR [r14+rax*4+0x4]
  4014c0:	c5 f9 28 e0          	vmovapd xmm4,xmm0
  4014c4:	c5 d9 54 e2          	vandpd xmm4,xmm4,xmm2
  4014c8:	c5 f9 2e f4          	vucomisd xmm6,xmm4
  4014cc:	41 89 c1             	mov    r9d,eax
  4014cf:	c5 fb 10 0c c2       	vmovsd xmm1,QWORD PTR [rdx+rax*8]
  4014d4:	72 40                	jb     401516 <main+0xca6>
  4014d6:	c5 f9 28 e1          	vmovapd xmm4,xmm1
  4014da:	c5 d9 54 e2          	vandpd xmm4,xmm4,xmm2
  4014de:	c4 c2 b1 99 e2       	vfmadd132sd xmm4,xmm9,xmm10
  4014e3:	c5 fb 5c e9          	vsubsd xmm5,xmm0,xmm1
  4014e7:	c5 d1 54 ea          	vandpd xmm5,xmm5,xmm2
  4014eb:	c5 f9 2f ec          	vcomisd xmm5,xmm4
  4014ef:	77 25                	ja     401516 <main+0xca6>
  4014f1:	48 ff c0             	inc    rax
  4014f4:	48 83 f8 18          	cmp    rax,0x18
  4014f8:	75 bb                	jne    4014b5 <main+0xc45>
  4014fa:	48 8d 41 01          	lea    rax,[rcx+0x1]
  4014fe:	83 c7 18             	add    edi,0x18
  401501:	48 81 c2 c0 00 00 00 	add    rdx,0xc0
  401508:	4c 39 c1             	cmp    rcx,r8
  40150b:	0f 84 a2 00 00 00    	je     4015b3 <main+0xd43>
  401511:	48 89 c1             	mov    rcx,rax
  401514:	eb 84                	jmp    40149a <main+0xc2a>
  401516:	8b 8d 14 fe ff ff    	mov    ecx,DWORD PTR [rbp-0x1ec]
  40151c:	48 8b 95 e0 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x120]
  401523:	48 8b 3d 96 6c 20 00 	mov    rdi,QWORD PTR [rip+0x206c96]        # 6081c0 <stderr@@GLIBC_2.2.5>
  40152a:	45 89 d0             	mov    r8d,r10d
  40152d:	be e0 77 40 00       	mov    esi,0x4077e0
  401532:	b8 02 00 00 00       	mov    eax,0x2
  401537:	e8 d4 f2 ff ff       	call   400810 <fprintf@plt>
  40153c:	b8 01 00 00 00       	mov    eax,0x1
  401541:	48 8d 65 d0          	lea    rsp,[rbp-0x30]
  401545:	5b                   	pop    rbx
  401546:	41 5a                	pop    r10
  401548:	41 5c                	pop    r12
  40154a:	41 5d                	pop    r13
  40154c:	41 5e                	pop    r14
  40154e:	41 5f                	pop    r15
  401550:	5d                   	pop    rbp
  401551:	49 8d 62 f8          	lea    rsp,[r10-0x8]
  401555:	c3                   	ret    
  401556:	48 8b 85 18 fe ff ff 	mov    rax,QWORD PTR [rbp-0x1e8]
  40155d:	4c 8d 34 88          	lea    r14,[rax+rcx*4]
  401561:	31 c0                	xor    eax,eax
  401563:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401567:	c4 c1 7a 5a 46 04    	vcvtss2sd xmm0,xmm0,DWORD PTR [r14+0x4]
  40156d:	c5 f9 28 e0          	vmovapd xmm4,xmm0
  401571:	c5 d9 54 e2          	vandpd xmm4,xmm4,xmm2
  401575:	c5 f9 2e f4          	vucomisd xmm6,xmm4
  401579:	41 89 c1             	mov    r9d,eax
  40157c:	c5 fb 10 0c c2       	vmovsd xmm1,QWORD PTR [rdx+rax*8]
  401581:	72 93                	jb     401516 <main+0xca6>
  401583:	c5 f9 28 e1          	vmovapd xmm4,xmm1
  401587:	c5 d9 54 e2          	vandpd xmm4,xmm4,xmm2
  40158b:	c4 c2 c1 99 e0       	vfmadd132sd xmm4,xmm7,xmm8
  401590:	c5 fb 5c e9          	vsubsd xmm5,xmm0,xmm1
  401594:	c5 d1 54 ea          	vandpd xmm5,xmm5,xmm2
  401598:	c5 f9 2f ec          	vcomisd xmm5,xmm4
  40159c:	0f 87 74 ff ff ff    	ja     401516 <main+0xca6>
  4015a2:	48 ff c0             	inc    rax
  4015a5:	49 01 f6             	add    r14,rsi
  4015a8:	48 83 f8 18          	cmp    rax,0x18
  4015ac:	75 b5                	jne    401563 <main+0xcf3>
  4015ae:	e9 47 ff ff ff       	jmp    4014fa <main+0xc8a>
  4015b3:	48 8b 85 18 fe ff ff 	mov    rax,QWORD PTR [rbp-0x1e8]
  4015ba:	c5 fa 10 00          	vmovss xmm0,DWORD PTR [rax]
  4015be:	c5 f8 2e 05 7e 63 00 	vucomiss xmm0,DWORD PTR [rip+0x637e]        # 407944 <__dso_handle+0x1bc>
  4015c5:	00 
  4015c6:	0f 8a e0 00 00 00    	jp     4016ac <main+0xe3c>
  4015cc:	0f 85 da 00 00 00    	jne    4016ac <main+0xe3c>
  4015d2:	48 8b 85 10 ff ff ff 	mov    rax,QWORD PTR [rbp-0xf0]
  4015d9:	c5 fa 10 00          	vmovss xmm0,DWORD PTR [rax]
  4015dd:	c5 f8 2e 05 5f 63 00 	vucomiss xmm0,DWORD PTR [rip+0x635f]        # 407944 <__dso_handle+0x1bc>
  4015e4:	00 
  4015e5:	0f 8a c1 00 00 00    	jp     4016ac <main+0xe3c>
  4015eb:	0f 85 bb 00 00 00    	jne    4016ac <main+0xe3c>
  4015f1:	ff 85 10 fe ff ff    	inc    DWORD PTR [rbp-0x1f0]
  4015f7:	48 83 85 00 ff ff ff 	add    QWORD PTR [rbp-0x100],0x20
  4015fe:	20 
  4015ff:	8b 85 10 fe ff ff    	mov    eax,DWORD PTR [rbp-0x1f0]
  401605:	3b 85 dc fe ff ff    	cmp    eax,DWORD PTR [rbp-0x124]
  40160b:	0f 85 ee fb ff ff    	jne    4011ff <main+0x98f>
  401611:	83 bd b4 fd ff ff 01 	cmp    DWORD PTR [rbp-0x24c],0x1
  401618:	75 0d                	jne    401627 <main+0xdb7>
  40161a:	83 bd 14 fe ff ff 07 	cmp    DWORD PTR [rbp-0x1ec],0x7
  401621:	0f 85 8f 00 00 00    	jne    4016b6 <main+0xe46>
  401627:	48 8b bd c0 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x240]
  40162e:	e8 8d f1 ff ff       	call   4007c0 <free@plt>
  401633:	48 8b bd 28 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xd8]
  40163a:	e8 81 f1 ff ff       	call   4007c0 <free@plt>
  40163f:	48 8b bd 20 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x1e0]
  401646:	e8 75 f1 ff ff       	call   4007c0 <free@plt>
  40164b:	48 8b bd f8 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x208]
  401652:	e8 69 f1 ff ff       	call   4007c0 <free@plt>
  401657:	48 8b bd 18 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x1e8]
  40165e:	e8 5d f1 ff ff       	call   4007c0 <free@plt>
  401663:	48 8b bd 48 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x1b8]
  40166a:	e8 51 f1 ff ff       	call   4007c0 <free@plt>
  40166f:	ff 85 14 fe ff ff    	inc    DWORD PTR [rbp-0x1ec]
  401675:	48 83 85 b8 fd ff ff 	add    QWORD PTR [rbp-0x248],0x10
  40167c:	10 
  40167d:	8b 85 14 fe ff ff    	mov    eax,DWORD PTR [rbp-0x1ec]
  401683:	83 f8 08             	cmp    eax,0x8
  401686:	0f 85 e9 f2 ff ff    	jne    400975 <main+0x105>
  40168c:	8b 95 10 fe ff ff    	mov    edx,DWORD PTR [rbp-0x1f0]
  401692:	48 8b 3d 27 6b 20 00 	mov    rdi,QWORD PTR [rip+0x206b27]        # 6081c0 <stderr@@GLIBC_2.2.5>
  401699:	be 30 78 40 00       	mov    esi,0x407830
  40169e:	31 c0                	xor    eax,eax
  4016a0:	e8 6b f1 ff ff       	call   400810 <fprintf@plt>
  4016a5:	31 c0                	xor    eax,eax
  4016a7:	e9 95 fe ff ff       	jmp    401541 <main+0xcd1>
  4016ac:	b8 02 00 00 00       	mov    eax,0x2
  4016b1:	e9 8b fe ff ff       	jmp    401541 <main+0xcd1>
  4016b6:	c7 85 00 ff ff ff 00 	mov    DWORD PTR [rbp-0x100],0x0
  4016bd:	00 00 00 
  4016c0:	44 8b a5 f4 fd ff ff 	mov    r12d,DWORD PTR [rbp-0x20c]
  4016c7:	8b 85 00 ff ff ff    	mov    eax,DWORD PTR [rbp-0x100]
  4016cd:	8b bd f0 fd ff ff    	mov    edi,DWORD PTR [rbp-0x210]
  4016d3:	39 f8                	cmp    eax,edi
  4016d5:	0f 8d 4c ff ff ff    	jge    401627 <main+0xdb7>
  4016db:	8d 04 40             	lea    eax,[rax+rax*2]
  4016de:	89 85 f0 fe ff ff    	mov    DWORD PTR [rbp-0x110],eax
  4016e4:	c7 85 f8 fe ff ff 00 	mov    DWORD PTR [rbp-0x108],0x0
  4016eb:	00 00 00 
  4016ee:	45 89 fd             	mov    r13d,r15d
  4016f1:	8b 85 f8 fe ff ff    	mov    eax,DWORD PTR [rbp-0x108]
  4016f7:	39 05 63 62 00 00    	cmp    DWORD PTR [rip+0x6263],eax        # 407960 <nvariants>
  4016fd:	0f 8e b8 03 00 00    	jle    401abb <main+0x124b>
  401703:	8b 85 f8 fe ff ff    	mov    eax,DWORD PTR [rbp-0x108]
  401709:	48 8b 9d 00 fe ff ff 	mov    rbx,QWORD PTR [rbp-0x200]
  401710:	03 85 f0 fe ff ff    	add    eax,DWORD PTR [rbp-0x110]
  401716:	99                   	cdq    
  401717:	f7 3d 43 62 00 00    	idiv   DWORD PTR [rip+0x6243]        # 407960 <nvariants>
  40171d:	41 bf 64 00 00 00    	mov    r15d,0x64
  401723:	48 63 c2             	movsxd rax,edx
  401726:	48 c1 e0 05          	shl    rax,0x5
  40172a:	48 8d 90 a0 80 60 00 	lea    rdx,[rax+0x6080a0]
  401731:	48 8b 80 a0 80 60 00 	mov    rax,QWORD PTR [rax+0x6080a0]
  401738:	83 7a 18 00          	cmp    DWORD PTR [rdx+0x18],0x0
  40173c:	48 89 85 e8 fe ff ff 	mov    QWORD PTR [rbp-0x118],rax
  401743:	8b 42 10             	mov    eax,DWORD PTR [rdx+0x10]
  401746:	48 0f 45 9d e8 fd ff 	cmovne rbx,QWORD PTR [rbp-0x218]
  40174d:	ff 
  40174e:	89 85 e0 fe ff ff    	mov    DWORD PTR [rbp-0x120],eax
  401754:	48 8b 85 20 fe ff ff 	mov    rax,QWORD PTR [rbp-0x1e0]
  40175b:	83 7a 14 00          	cmp    DWORD PTR [rdx+0x14],0x0
  40175f:	48 0f 45 85 f8 fd ff 	cmovne rax,QWORD PTR [rbp-0x208]
  401766:	ff 
  401767:	4c 8b 72 08          	mov    r14,QWORD PTR [rdx+0x8]
  40176b:	48 89 85 38 ff ff ff 	mov    QWORD PTR [rbp-0xc8],rax
  401772:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  401778:	48 83 ec 08          	sub    rsp,0x8
  40177c:	41 54                	push   r12
  40177e:	44 8b 8d 34 ff ff ff 	mov    r9d,DWORD PTR [rbp-0xcc]
  401785:	44 8b 85 30 ff ff ff 	mov    r8d,DWORD PTR [rbp-0xd0]
  40178c:	48 8b 95 18 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xe8]
  401793:	48 8b b5 38 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xc8]
  40179a:	44 89 e9             	mov    ecx,r13d
  40179d:	48 89 df             	mov    rdi,rbx
  4017a0:	41 ff d6             	call   r14
  4017a3:	41 59                	pop    r9
  4017a5:	41 5a                	pop    r10
  4017a7:	41 ff cf             	dec    r15d
  4017aa:	75 cc                	jne    401778 <main+0xf08>
  4017ac:	b8 01 00 00 00       	mov    eax,0x1
  4017b1:	48 89 9d 20 ff ff ff 	mov    QWORD PTR [rbp-0xe0],rbx
  4017b8:	89 c3                	mov    ebx,eax
  4017ba:	48 8d b5 40 ff ff ff 	lea    rsi,[rbp-0xc0]
  4017c1:	bf 01 00 00 00       	mov    edi,0x1
  4017c6:	e8 25 f0 ff ff       	call   4007f0 <clock_gettime@plt>
  4017cb:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  4017cf:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  4017d3:	c4 e1 f3 2a 8d 48 ff 	vcvtsi2sd xmm1,xmm1,QWORD PTR [rbp-0xb8]
  4017da:	ff ff 
  4017dc:	c4 e1 fb 2a 85 40 ff 	vcvtsi2sd xmm0,xmm0,QWORD PTR [rbp-0xc0]
  4017e3:	ff ff 
  4017e5:	45 31 ff             	xor    r15d,r15d
  4017e8:	44 89 f8             	mov    eax,r15d
  4017eb:	4d 89 f7             	mov    r15,r14
  4017ee:	c4 e2 f9 99 0d 89 60 	vfmadd132sd xmm1,xmm0,QWORD PTR [rip+0x6089]        # 407880 <__dso_handle+0xf8>
  4017f5:	00 00 
  4017f7:	41 89 c6             	mov    r14d,eax
  4017fa:	c5 fb 11 8d 10 ff ff 	vmovsd QWORD PTR [rbp-0xf0],xmm1
  401801:	ff 
  401802:	eb 07                	jmp    40180b <main+0xf9b>
  401804:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  401808:	45 89 d6             	mov    r14d,r10d
  40180b:	48 83 ec 08          	sub    rsp,0x8
  40180f:	41 54                	push   r12
  401811:	44 8b 85 30 ff ff ff 	mov    r8d,DWORD PTR [rbp-0xd0]
  401818:	48 8b bd 20 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xe0]
  40181f:	44 8b 8d 34 ff ff ff 	mov    r9d,DWORD PTR [rbp-0xcc]
  401826:	48 8b 95 18 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xe8]
  40182d:	48 8b b5 38 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xc8]
  401834:	44 89 e9             	mov    ecx,r13d
  401837:	41 ff d7             	call   r15
  40183a:	5f                   	pop    rdi
  40183b:	45 8d 56 01          	lea    r10d,[r14+0x1]
  40183f:	41 58                	pop    r8
  401841:	44 39 d3             	cmp    ebx,r10d
  401844:	75 c2                	jne    401808 <main+0xf98>
  401846:	44 89 f0             	mov    eax,r14d
  401849:	48 8d b5 40 ff ff ff 	lea    rsi,[rbp-0xc0]
  401850:	bf 01 00 00 00       	mov    edi,0x1
  401855:	44 89 95 08 ff ff ff 	mov    DWORD PTR [rbp-0xf8],r10d
  40185c:	4d 89 fe             	mov    r14,r15
  40185f:	41 89 c7             	mov    r15d,eax
  401862:	e8 89 ef ff ff       	call   4007f0 <clock_gettime@plt>
  401867:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  40186b:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  40186f:	c4 e1 fb 2a 85 48 ff 	vcvtsi2sd xmm0,xmm0,QWORD PTR [rbp-0xb8]
  401876:	ff ff 
  401878:	c4 e1 f3 2a 8d 40 ff 	vcvtsi2sd xmm1,xmm1,QWORD PTR [rbp-0xc0]
  40187f:	ff ff 
  401881:	c5 fb 10 bd 08 fe ff 	vmovsd xmm7,QWORD PTR [rbp-0x1f8]
  401888:	ff 
  401889:	c4 e2 f1 99 05 ee 5f 	vfmadd132sd xmm0,xmm1,QWORD PTR [rip+0x5fee]        # 407880 <__dso_handle+0xf8>
  401890:	00 00 
  401892:	c5 fb 5c 85 10 ff ff 	vsubsd xmm0,xmm0,QWORD PTR [rbp-0xf0]
  401899:	ff 
  40189a:	c5 f9 2f f8          	vcomisd xmm7,xmm0
  40189e:	0f 87 f2 01 00 00    	ja     401a96 <main+0x1226>
  4018a4:	44 8b 95 08 ff ff ff 	mov    r10d,DWORD PTR [rbp-0xf8]
  4018ab:	48 8d b5 40 ff ff ff 	lea    rsi,[rbp-0xc0]
  4018b2:	bf 01 00 00 00       	mov    edi,0x1
  4018b7:	44 89 95 dc fe ff ff 	mov    DWORD PTR [rbp-0x124],r10d
  4018be:	48 8b 9d 20 ff ff ff 	mov    rbx,QWORD PTR [rbp-0xe0]
  4018c5:	e8 26 ef ff ff       	call   4007f0 <clock_gettime@plt>
  4018ca:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  4018ce:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  4018d2:	c4 e1 f3 2a 8d 48 ff 	vcvtsi2sd xmm1,xmm1,QWORD PTR [rbp-0xb8]
  4018d9:	ff ff 
  4018db:	c4 e1 fb 2a 85 40 ff 	vcvtsi2sd xmm0,xmm0,QWORD PTR [rbp-0xc0]
  4018e2:	ff ff 
  4018e4:	c4 e2 f9 99 0d 93 5f 	vfmadd132sd xmm1,xmm0,QWORD PTR [rip+0x5f93]        # 407880 <__dso_handle+0xf8>
  4018eb:	00 00 
  4018ed:	c5 fb 11 8d 10 ff ff 	vmovsd QWORD PTR [rbp-0xf0],xmm1
  4018f4:	ff 
  4018f5:	0f ae e8             	lfence 
  4018f8:	0f 31                	rdtsc  
  4018fa:	48 c1 e2 20          	shl    rdx,0x20
  4018fe:	48 09 d0             	or     rax,rdx
  401901:	48 89 85 08 ff ff ff 	mov    QWORD PTR [rbp-0xf8],rax
  401908:	31 c0                	xor    eax,eax
  40190a:	0f ae e8             	lfence 
  40190d:	48 89 9d 20 ff ff ff 	mov    QWORD PTR [rbp-0xe0],rbx
  401914:	89 c3                	mov    ebx,eax
  401916:	eb 02                	jmp    40191a <main+0x10aa>
  401918:	89 d3                	mov    ebx,edx
  40191a:	48 83 ec 08          	sub    rsp,0x8
  40191e:	41 54                	push   r12
  401920:	48 8b 95 18 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xe8]
  401927:	48 8b b5 38 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xc8]
  40192e:	44 8b 8d 34 ff ff ff 	mov    r9d,DWORD PTR [rbp-0xcc]
  401935:	44 8b 85 30 ff ff ff 	mov    r8d,DWORD PTR [rbp-0xd0]
  40193c:	48 8b bd 20 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xe0]
  401943:	44 89 e9             	mov    ecx,r13d
  401946:	41 ff d6             	call   r14
  401949:	59                   	pop    rcx
  40194a:	8d 53 01             	lea    edx,[rbx+0x1]
  40194d:	5e                   	pop    rsi
  40194e:	41 39 df             	cmp    r15d,ebx
  401951:	75 c5                	jne    401918 <main+0x10a8>
  401953:	44 8b 95 dc fe ff ff 	mov    r10d,DWORD PTR [rbp-0x124]
  40195a:	44 89 95 38 ff ff ff 	mov    DWORD PTR [rbp-0xc8],r10d
  401961:	0f ae e8             	lfence 
  401964:	0f 31                	rdtsc  
  401966:	0f ae e8             	lfence 
  401969:	bf 01 00 00 00       	mov    edi,0x1
  40196e:	48 89 c3             	mov    rbx,rax
  401971:	48 c1 e2 20          	shl    rdx,0x20
  401975:	48 8d b5 40 ff ff ff 	lea    rsi,[rbp-0xc0]
  40197c:	48 09 d3             	or     rbx,rdx
  40197f:	e8 6c ee ff ff       	call   4007f0 <clock_gettime@plt>
  401984:	c5 d1 57 ed          	vxorpd xmm5,xmm5,xmm5
  401988:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  40198c:	c4 e1 fb 2a 85 40 ff 	vcvtsi2sd xmm0,xmm0,QWORD PTR [rbp-0xc0]
  401993:	ff ff 
  401995:	c4 e1 d3 2a ad 48 ff 	vcvtsi2sd xmm5,xmm5,QWORD PTR [rbp-0xb8]
  40199c:	ff ff 
  40199e:	c5 c9 57 f6          	vxorpd xmm6,xmm6,xmm6
  4019a2:	48 8b 85 18 fe ff ff 	mov    rax,QWORD PTR [rbp-0x1e8]
  4019a9:	c5 cb 2a b5 30 ff ff 	vcvtsi2sd xmm6,xmm6,DWORD PTR [rbp-0xd0]
  4019b0:	ff 
  4019b1:	c4 e2 f9 99 2d c6 5e 	vfmadd132sd xmm5,xmm0,QWORD PTR [rip+0x5ec6]        # 407880 <__dso_handle+0xf8>
  4019b8:	00 00 
  4019ba:	c5 fa 10 40 04       	vmovss xmm0,DWORD PTR [rax+0x4]
  4019bf:	44 8b 95 38 ff ff ff 	mov    r10d,DWORD PTR [rbp-0xc8]
  4019c6:	c5 fa 11 05 fe 67 20 	vmovss DWORD PTR [rip+0x2067fe],xmm0        # 6081cc <sink>
  4019cd:	00 
  4019ce:	c5 cb 59 35 b2 5e 00 	vmulsd xmm6,xmm6,QWORD PTR [rip+0x5eb2]        # 407888 <__dso_handle+0x100>
  4019d5:	00 
  4019d6:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  4019da:	c4 c1 7b 2a c5       	vcvtsi2sd xmm0,xmm0,r13d
  4019df:	c5 d3 5c ad 10 ff ff 	vsubsd xmm5,xmm5,QWORD PTR [rbp-0xf0]
  4019e6:	ff 
  4019e7:	c5 fb 10 3d a9 5e 00 	vmovsd xmm7,QWORD PTR [rip+0x5ea9]        # 407898 <__dso_handle+0x110>
  4019ee:	00 
  4019ef:	c5 cb 59 f0          	vmulsd xmm6,xmm6,xmm0
  4019f3:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  4019f7:	c4 c1 7b 2a c2       	vcvtsi2sd xmm0,xmm0,r10d
  4019fc:	c5 cb 59 35 8c 5e 00 	vmulsd xmm6,xmm6,QWORD PTR [rip+0x5e8c]        # 407890 <__dso_handle+0x108>
  401a03:	00 
  401a04:	c5 fb 59 d6          	vmulsd xmm2,xmm0,xmm6
  401a08:	c5 eb 5e d5          	vdivsd xmm2,xmm2,xmm5
  401a0c:	c5 eb 5e d7          	vdivsd xmm2,xmm2,xmm7
  401a10:	48 2b 9d 08 ff ff ff 	sub    rbx,QWORD PTR [rbp-0xf8]
  401a17:	0f 88 80 00 00 00    	js     401a9d <main+0x122d>
  401a1d:	c5 d9 57 e4          	vxorpd xmm4,xmm4,xmm4
  401a21:	c4 e1 db 2a e3       	vcvtsi2sd xmm4,xmm4,rbx
  401a26:	c5 db 59 25 72 5e 00 	vmulsd xmm4,xmm4,QWORD PTR [rip+0x5e72]        # 4078a0 <__dso_handle+0x118>
  401a2d:	00 
  401a2e:	c5 d3 59 ef          	vmulsd xmm5,xmm5,xmm7
  401a32:	50                   	push   rax
  401a33:	8b 85 00 ff ff ff    	mov    eax,DWORD PTR [rbp-0x100]
  401a39:	44 8b 85 34 ff ff ff 	mov    r8d,DWORD PTR [rbp-0xcc]
  401a40:	50                   	push   rax
  401a41:	8b 85 e0 fe ff ff    	mov    eax,DWORD PTR [rbp-0x120]
  401a47:	8b 8d 30 ff ff ff    	mov    ecx,DWORD PTR [rbp-0xd0]
  401a4d:	50                   	push   rax
  401a4e:	8b b5 14 fe ff ff    	mov    esi,DWORD PTR [rbp-0x1ec]
  401a54:	45 89 e1             	mov    r9d,r12d
  401a57:	ff b5 e8 fe ff ff    	push   QWORD PTR [rbp-0x118]
  401a5d:	44 89 ea             	mov    edx,r13d
  401a60:	bf 08 78 40 00       	mov    edi,0x407808
  401a65:	b8 03 00 00 00       	mov    eax,0x3
  401a6a:	c5 db 5e c8          	vdivsd xmm1,xmm4,xmm0
  401a6e:	c5 d3 5e c0          	vdivsd xmm0,xmm5,xmm0
  401a72:	c5 cb 5e c9          	vdivsd xmm1,xmm6,xmm1
  401a76:	e8 85 ed ff ff       	call   400800 <printf@plt>
  401a7b:	48 8b 3d 1e 67 20 00 	mov    rdi,QWORD PTR [rip+0x20671e]        # 6081a0 <stdout@@GLIBC_2.2.5>
  401a82:	48 83 c4 20          	add    rsp,0x20
  401a86:	e8 b5 ed ff ff       	call   400840 <fflush@plt>
  401a8b:	ff 85 f8 fe ff ff    	inc    DWORD PTR [rbp-0x108]
  401a91:	e9 5b fc ff ff       	jmp    4016f1 <main+0xe81>
  401a96:	01 db                	add    ebx,ebx
  401a98:	e9 1d fd ff ff       	jmp    4017ba <main+0xf4a>
  401a9d:	48 89 d8             	mov    rax,rbx
  401aa0:	48 d1 e8             	shr    rax,1
  401aa3:	83 e3 01             	and    ebx,0x1
  401aa6:	48 09 d8             	or     rax,rbx
  401aa9:	c5 d9 57 e4          	vxorpd xmm4,xmm4,xmm4
  401aad:	c4 e1 db 2a e0       	vcvtsi2sd xmm4,xmm4,rax
  401ab2:	c5 db 58 e4          	vaddsd xmm4,xmm4,xmm4
  401ab6:	e9 6b ff ff ff       	jmp    401a26 <main+0x11b6>
  401abb:	45 89 ef             	mov    r15d,r13d
  401abe:	ff 85 00 ff ff ff    	inc    DWORD PTR [rbp-0x100]
  401ac4:	e9 fe fb ff ff       	jmp    4016c7 <main+0xe57>

0000000000401ac9 <.annobin_elf_init.c.hot>:
  401ac9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000401ad0 <_start>:
  401ad0:	f3 0f 1e fa          	endbr64 
  401ad4:	31 ed                	xor    ebp,ebp
  401ad6:	49 89 d1             	mov    r9,rdx
  401ad9:	5e                   	pop    rsi
  401ada:	48 89 e2             	mov    rdx,rsp
  401add:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
  401ae1:	50                   	push   rax
  401ae2:	54                   	push   rsp
  401ae3:	49 c7 c0 50 77 40 00 	mov    r8,0x407750
  401aea:	48 c7 c1 e0 76 40 00 	mov    rcx,0x4076e0
  401af1:	48 c7 c7 70 08 40 00 	mov    rdi,0x400870
  401af8:	ff 15 ea 64 20 00    	call   QWORD PTR [rip+0x2064ea]        # 607fe8 <__libc_start_main@GLIBC_2.2.5>
  401afe:	f4                   	hlt    

0000000000401aff <.annobin_init.c>:
  401aff:	90                   	nop

0000000000401b00 <_dl_relocate_static_pie>:
  401b00:	f3 0f 1e fa          	endbr64 
  401b04:	c3                   	ret    

0000000000401b05 <.annobin__dl_relocate_static_pie.end>:
  401b05:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  401b0c:	00 00 00 
  401b0f:	90                   	nop

0000000000401b10 <deregister_tm_clones>:
  401b10:	48 8d 3d 89 66 20 00 	lea    rdi,[rip+0x206689]        # 6081a0 <stdout@@GLIBC_2.2.5>
  401b17:	48 8d 05 82 66 20 00 	lea    rax,[rip+0x206682]        # 6081a0 <stdout@@GLIBC_2.2.5>
  401b1e:	48 39 f8             	cmp    rax,rdi
  401b21:	74 15                	je     401b38 <deregister_tm_clones+0x28>
  401b23:	48 8b 05 b6 64 20 00 	mov    rax,QWORD PTR [rip+0x2064b6]        # 607fe0 <_ITM_deregisterTMCloneTable@Base>
  401b2a:	48 85 c0             	test   rax,rax
  401b2d:	74 09                	je     401b38 <deregister_tm_clones+0x28>
  401b2f:	ff e0                	jmp    rax
  401b31:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  401b38:	c3                   	ret    
  401b39:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000401b40 <register_tm_clones>:
  401b40:	48 8d 3d 59 66 20 00 	lea    rdi,[rip+0x206659]        # 6081a0 <stdout@@GLIBC_2.2.5>
  401b47:	48 8d 35 52 66 20 00 	lea    rsi,[rip+0x206652]        # 6081a0 <stdout@@GLIBC_2.2.5>
  401b4e:	48 29 fe             	sub    rsi,rdi
  401b51:	48 c1 fe 03          	sar    rsi,0x3
  401b55:	48 89 f0             	mov    rax,rsi
  401b58:	48 c1 e8 3f          	shr    rax,0x3f
  401b5c:	48 01 c6             	add    rsi,rax
  401b5f:	48 d1 fe             	sar    rsi,1
  401b62:	74 14                	je     401b78 <register_tm_clones+0x38>
  401b64:	48 8b 05 8d 64 20 00 	mov    rax,QWORD PTR [rip+0x20648d]        # 607ff8 <_ITM_registerTMCloneTable@Base>
  401b6b:	48 85 c0             	test   rax,rax
  401b6e:	74 08                	je     401b78 <register_tm_clones+0x38>
  401b70:	ff e0                	jmp    rax
  401b72:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  401b78:	c3                   	ret    
  401b79:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000401b80 <__do_global_dtors_aux>:
  401b80:	f3 0f 1e fa          	endbr64 
  401b84:	80 3d 3d 66 20 00 00 	cmp    BYTE PTR [rip+0x20663d],0x0        # 6081c8 <completed.7303>
  401b8b:	75 13                	jne    401ba0 <__do_global_dtors_aux+0x20>
  401b8d:	55                   	push   rbp
  401b8e:	48 89 e5             	mov    rbp,rsp
  401b91:	e8 7a ff ff ff       	call   401b10 <deregister_tm_clones>
  401b96:	c6 05 2b 66 20 00 01 	mov    BYTE PTR [rip+0x20662b],0x1        # 6081c8 <completed.7303>
  401b9d:	5d                   	pop    rbp
  401b9e:	c3                   	ret    
  401b9f:	90                   	nop
  401ba0:	c3                   	ret    
  401ba1:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  401ba8:	00 00 00 00 
  401bac:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000000401bb0 <frame_dummy>:
  401bb0:	f3 0f 1e fa          	endbr64 
  401bb4:	eb 8a                	jmp    401b40 <register_tm_clones>
  401bb6:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  401bbd:	00 00 00 

0000000000401bc0 <buf>:
  401bc0:	48 83 ec 18          	sub    rsp,0x18
  401bc4:	48 8d 14 bd 00 00 00 	lea    rdx,[rdi*4+0x0]
  401bcb:	00 
  401bcc:	be 40 00 00 00       	mov    esi,0x40
  401bd1:	48 8d 7c 24 08       	lea    rdi,[rsp+0x8]
  401bd6:	e8 85 ec ff ff       	call   400860 <posix_memalign@plt>
  401bdb:	85 c0                	test   eax,eax
  401bdd:	74 11                	je     401bf0 <buf+0x30>
  401bdf:	bf 02 00 00 00       	mov    edi,0x2
  401be4:	e8 67 ec ff ff       	call   400850 <exit@plt>
  401be9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  401bf0:	48 8b 44 24 08       	mov    rax,QWORD PTR [rsp+0x8]
  401bf5:	48 83 c4 18          	add    rsp,0x18
  401bf9:	c3                   	ret    
  401bfa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000401c00 <spatial_s1>:
  401c00:	55                   	push   rbp
  401c01:	48 89 e5             	mov    rbp,rsp
  401c04:	41 57                	push   r15
  401c06:	41 56                	push   r14
  401c08:	41 55                	push   r13
  401c0a:	41 54                	push   r12
  401c0c:	53                   	push   rbx
  401c0d:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  401c11:	48 89 7c 24 d8       	mov    QWORD PTR [rsp-0x28],rdi
  401c16:	89 4c 24 f4          	mov    DWORD PTR [rsp-0xc],ecx
  401c1a:	45 85 c0             	test   r8d,r8d
  401c1d:	0f 8e ea 04 00 00    	jle    40210d <spatial_s1+0x50d>
  401c23:	48 63 c1             	movsxd rax,ecx
  401c26:	4c 8d 3c c0          	lea    r15,[rax+rax*8]
  401c2a:	8d 41 ff             	lea    eax,[rcx-0x1]
  401c2d:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  401c31:	48 8d 5c 86 24       	lea    rbx,[rsi+rax*4+0x24]
  401c36:	41 8d 40 ff          	lea    eax,[r8-0x1]
  401c3a:	c1 e8 02             	shr    eax,0x2
  401c3d:	48 8d 04 40          	lea    rax,[rax+rax*2]
  401c41:	48 c1 e0 07          	shl    rax,0x7
  401c45:	48 8d 84 02 80 01 00 	lea    rax,[rdx+rax*1+0x180]
  401c4c:	00 
  401c4d:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  401c52:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  401c56:	4d 63 c9             	movsxd r9,r9d
  401c59:	48 c1 e0 02          	shl    rax,0x2
  401c5d:	48 8d 0c 07          	lea    rcx,[rdi+rax*1]
  401c61:	4d 89 ca             	mov    r10,r9
  401c64:	4c 0f af d0          	imul   r10,rax
  401c68:	48 01 c8             	add    rax,rcx
  401c6b:	48 89 4c 24 e0       	mov    QWORD PTR [rsp-0x20],rcx
  401c70:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  401c75:	4d 89 fe             	mov    r14,r15
  401c78:	4e 8d 2c fe          	lea    r13,[rsi+r15*8]
  401c7c:	49 89 d3             	mov    r11,rdx
  401c7f:	49 c1 e6 04          	shl    r14,0x4
  401c83:	49 89 f4             	mov    r12,rsi
  401c86:	49 c1 e7 02          	shl    r15,0x2
  401c8a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  401c90:	8b 44 24 f4          	mov    eax,DWORD PTR [rsp-0xc]
  401c94:	85 c0                	test   eax,eax
  401c96:	0f 8e 80 04 00 00    	jle    40211c <spatial_s1+0x51c>
  401c9c:	c4 41 20 57 db       	vxorps xmm11,xmm11,xmm11
  401ca1:	4c 8b 4c 24 d8       	mov    r9,QWORD PTR [rsp-0x28]
  401ca6:	48 8b 74 24 e8       	mov    rsi,QWORD PTR [rsp-0x18]
  401cab:	48 8b 4c 24 e0       	mov    rcx,QWORD PTR [rsp-0x20]
  401cb0:	4f 8d 04 27          	lea    r8,[r15+r12*1]
  401cb4:	4b 8d 3c 2f          	lea    rdi,[r15+r13*1]
  401cb8:	4c 89 ea             	mov    rdx,r13
  401cbb:	4c 89 e0             	mov    rax,r12
  401cbe:	c4 41 7c 28 c3       	vmovaps ymm8,ymm11
  401cc3:	c5 7c 29 df          	vmovaps ymm7,ymm11
  401cc7:	c4 41 7c 28 d3       	vmovaps ymm10,ymm11
  401ccc:	c5 7c 29 de          	vmovaps ymm6,ymm11
  401cd0:	c5 7c 29 dd          	vmovaps ymm5,ymm11
  401cd4:	c4 41 7c 28 cb       	vmovaps ymm9,ymm11
  401cd9:	c5 7c 29 dc          	vmovaps ymm4,ymm11
  401cdd:	c5 7c 29 db          	vmovaps ymm3,ymm11
  401ce1:	c5 7c 29 da          	vmovaps ymm2,ymm11
  401ce5:	c5 7c 29 d9          	vmovaps ymm1,ymm11
  401ce9:	c5 7c 29 d8          	vmovaps ymm0,ymm11
  401ced:	0f 1f 00             	nop    DWORD PTR [rax]
  401cf0:	c4 41 7c 10 21       	vmovups ymm12,YMMWORD PTR [r9]
  401cf5:	c4 41 7c 10 71 20    	vmovups ymm14,YMMWORD PTR [r9+0x20]
  401cfb:	c4 41 7c 10 79 40    	vmovups ymm15,YMMWORD PTR [r9+0x40]
  401d01:	c4 62 7d 18 28       	vbroadcastss ymm13,DWORD PTR [rax]
  401d06:	48 83 c0 24          	add    rax,0x24
  401d0a:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  401d0f:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  401d14:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  401d19:	c4 42 7d 18 28       	vbroadcastss ymm13,DWORD PTR [r8]
  401d1e:	48 83 c2 24          	add    rdx,0x24
  401d22:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  401d27:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  401d2c:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  401d31:	c4 62 7d 18 6a dc    	vbroadcastss ymm13,DWORD PTR [rdx-0x24]
  401d37:	49 83 c0 24          	add    r8,0x24
  401d3b:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  401d40:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  401d45:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  401d4a:	c4 62 7d 18 2f       	vbroadcastss ymm13,DWORD PTR [rdi]
  401d4f:	48 83 c7 24          	add    rdi,0x24
  401d53:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  401d58:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  401d5d:	c4 41 7c 10 61 04    	vmovups ymm12,YMMWORD PTR [r9+0x4]
  401d63:	c4 41 7c 10 71 24    	vmovups ymm14,YMMWORD PTR [r9+0x24]
  401d69:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  401d6e:	c4 41 7c 10 79 44    	vmovups ymm15,YMMWORD PTR [r9+0x44]
  401d74:	c4 62 7d 18 68 e0    	vbroadcastss ymm13,DWORD PTR [rax-0x20]
  401d7a:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  401d7f:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  401d84:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  401d89:	c4 42 7d 18 68 e0    	vbroadcastss ymm13,DWORD PTR [r8-0x20]
  401d8f:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  401d94:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  401d99:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  401d9e:	c4 62 7d 18 6a e0    	vbroadcastss ymm13,DWORD PTR [rdx-0x20]
  401da4:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  401da9:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  401dae:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  401db3:	c4 62 7d 18 6f e0    	vbroadcastss ymm13,DWORD PTR [rdi-0x20]
  401db9:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  401dbe:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  401dc3:	c4 41 7c 10 61 08    	vmovups ymm12,YMMWORD PTR [r9+0x8]
  401dc9:	c4 41 7c 10 71 28    	vmovups ymm14,YMMWORD PTR [r9+0x28]
  401dcf:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  401dd4:	c4 41 7c 10 79 48    	vmovups ymm15,YMMWORD PTR [r9+0x48]
  401dda:	c4 62 7d 18 68 e4    	vbroadcastss ymm13,DWORD PTR [rax-0x1c]
  401de0:	4d 01 d1             	add    r9,r10
  401de3:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  401de8:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  401ded:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  401df2:	c4 42 7d 18 68 e4    	vbroadcastss ymm13,DWORD PTR [r8-0x1c]
  401df8:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  401dfd:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  401e02:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  401e07:	c4 62 7d 18 6a e4    	vbroadcastss ymm13,DWORD PTR [rdx-0x1c]
  401e0d:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  401e12:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  401e17:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  401e1c:	c4 62 7d 18 6f e4    	vbroadcastss ymm13,DWORD PTR [rdi-0x1c]
  401e22:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  401e27:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  401e2c:	c5 7c 10 21          	vmovups ymm12,YMMWORD PTR [rcx]
  401e30:	c5 7c 10 71 20       	vmovups ymm14,YMMWORD PTR [rcx+0x20]
  401e35:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  401e3a:	c5 7c 10 79 40       	vmovups ymm15,YMMWORD PTR [rcx+0x40]
  401e3f:	c4 62 7d 18 68 e8    	vbroadcastss ymm13,DWORD PTR [rax-0x18]
  401e45:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  401e4a:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  401e4f:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  401e54:	c4 42 7d 18 68 e8    	vbroadcastss ymm13,DWORD PTR [r8-0x18]
  401e5a:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  401e5f:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  401e64:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  401e69:	c4 62 7d 18 6a e8    	vbroadcastss ymm13,DWORD PTR [rdx-0x18]
  401e6f:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  401e74:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  401e79:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  401e7e:	c4 62 7d 18 6f e8    	vbroadcastss ymm13,DWORD PTR [rdi-0x18]
  401e84:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  401e89:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  401e8e:	c5 7c 10 61 04       	vmovups ymm12,YMMWORD PTR [rcx+0x4]
  401e93:	c5 7c 10 71 24       	vmovups ymm14,YMMWORD PTR [rcx+0x24]
  401e98:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  401e9d:	c5 7c 10 79 44       	vmovups ymm15,YMMWORD PTR [rcx+0x44]
  401ea2:	c4 62 7d 18 68 ec    	vbroadcastss ymm13,DWORD PTR [rax-0x14]
  401ea8:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  401ead:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  401eb2:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  401eb7:	c4 42 7d 18 68 ec    	vbroadcastss ymm13,DWORD PTR [r8-0x14]
  401ebd:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  401ec2:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  401ec7:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  401ecc:	c4 62 7d 18 6a ec    	vbroadcastss ymm13,DWORD PTR [rdx-0x14]
  401ed2:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  401ed7:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  401edc:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  401ee1:	c4 62 7d 18 6f ec    	vbroadcastss ymm13,DWORD PTR [rdi-0x14]
  401ee7:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  401eec:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  401ef1:	c5 7c 10 61 08       	vmovups ymm12,YMMWORD PTR [rcx+0x8]
  401ef6:	c5 7c 10 71 28       	vmovups ymm14,YMMWORD PTR [rcx+0x28]
  401efb:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  401f00:	c5 7c 10 79 48       	vmovups ymm15,YMMWORD PTR [rcx+0x48]
  401f05:	c4 62 7d 18 68 f0    	vbroadcastss ymm13,DWORD PTR [rax-0x10]
  401f0b:	4c 01 d1             	add    rcx,r10
  401f0e:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  401f13:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  401f18:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  401f1d:	c4 42 7d 18 68 f0    	vbroadcastss ymm13,DWORD PTR [r8-0x10]
  401f23:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  401f28:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  401f2d:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  401f32:	c4 62 7d 18 6a f0    	vbroadcastss ymm13,DWORD PTR [rdx-0x10]
  401f38:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  401f3d:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  401f42:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  401f47:	c4 62 7d 18 6f f0    	vbroadcastss ymm13,DWORD PTR [rdi-0x10]
  401f4d:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  401f52:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  401f57:	c5 7c 10 26          	vmovups ymm12,YMMWORD PTR [rsi]
  401f5b:	c5 7c 10 76 20       	vmovups ymm14,YMMWORD PTR [rsi+0x20]
  401f60:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  401f65:	c5 7c 10 7e 40       	vmovups ymm15,YMMWORD PTR [rsi+0x40]
  401f6a:	c4 62 7d 18 68 f4    	vbroadcastss ymm13,DWORD PTR [rax-0xc]
  401f70:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  401f75:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  401f7a:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  401f7f:	c4 42 7d 18 68 f4    	vbroadcastss ymm13,DWORD PTR [r8-0xc]
  401f85:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  401f8a:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  401f8f:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  401f94:	c4 62 7d 18 6a f4    	vbroadcastss ymm13,DWORD PTR [rdx-0xc]
  401f9a:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  401f9f:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  401fa4:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  401fa9:	c4 62 7d 18 6f f4    	vbroadcastss ymm13,DWORD PTR [rdi-0xc]
  401faf:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  401fb4:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  401fb9:	c5 7c 10 66 04       	vmovups ymm12,YMMWORD PTR [rsi+0x4]
  401fbe:	c5 7c 10 76 24       	vmovups ymm14,YMMWORD PTR [rsi+0x24]
  401fc3:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  401fc8:	c5 7c 10 7e 44       	vmovups ymm15,YMMWORD PTR [rsi+0x44]
  401fcd:	c4 62 7d 18 68 f8    	vbroadcastss ymm13,DWORD PTR [rax-0x8]
  401fd3:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  401fd8:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  401fdd:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  401fe2:	c4 42 7d 18 68 f8    	vbroadcastss ymm13,DWORD PTR [r8-0x8]
  401fe8:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  401fed:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  401ff2:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  401ff7:	c4 62 7d 18 6a f8    	vbroadcastss ymm13,DWORD PTR [rdx-0x8]
  401ffd:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  402002:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  402007:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  40200c:	c4 62 7d 18 6f f8    	vbroadcastss ymm13,DWORD PTR [rdi-0x8]
  402012:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  402017:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  40201c:	c5 7c 10 66 08       	vmovups ymm12,YMMWORD PTR [rsi+0x8]
  402021:	c5 7c 10 76 28       	vmovups ymm14,YMMWORD PTR [rsi+0x28]
  402026:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  40202b:	c5 7c 10 7e 48       	vmovups ymm15,YMMWORD PTR [rsi+0x48]
  402030:	c4 62 7d 18 68 fc    	vbroadcastss ymm13,DWORD PTR [rax-0x4]
  402036:	4c 01 d6             	add    rsi,r10
  402039:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  40203e:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  402043:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  402048:	c4 42 7d 18 68 fc    	vbroadcastss ymm13,DWORD PTR [r8-0x4]
  40204e:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  402053:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  402058:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  40205d:	c4 62 7d 18 6a fc    	vbroadcastss ymm13,DWORD PTR [rdx-0x4]
  402063:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  402068:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  40206d:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  402072:	c4 62 7d 18 6f fc    	vbroadcastss ymm13,DWORD PTR [rdi-0x4]
  402078:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  40207d:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  402082:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  402087:	48 39 c3             	cmp    rbx,rax
  40208a:	0f 85 60 fc ff ff    	jne    401cf0 <spatial_s1+0xf0>
  402090:	c4 c1 7c 11 03       	vmovups YMMWORD PTR [r11],ymm0
  402095:	c4 c1 7c 11 4b 20    	vmovups YMMWORD PTR [r11+0x20],ymm1
  40209b:	c4 c1 7c 11 53 40    	vmovups YMMWORD PTR [r11+0x40],ymm2
  4020a1:	c4 c1 7c 11 5b 60    	vmovups YMMWORD PTR [r11+0x60],ymm3
  4020a7:	c4 c1 7c 11 a3 80 00 	vmovups YMMWORD PTR [r11+0x80],ymm4
  4020ae:	00 00 
  4020b0:	c4 41 7c 11 8b a0 00 	vmovups YMMWORD PTR [r11+0xa0],ymm9
  4020b7:	00 00 
  4020b9:	c4 c1 7c 11 ab c0 00 	vmovups YMMWORD PTR [r11+0xc0],ymm5
  4020c0:	00 00 
  4020c2:	c4 c1 7c 11 b3 e0 00 	vmovups YMMWORD PTR [r11+0xe0],ymm6
  4020c9:	00 00 
  4020cb:	c4 41 7c 11 93 00 01 	vmovups YMMWORD PTR [r11+0x100],ymm10
  4020d2:	00 00 
  4020d4:	c4 c1 7c 11 bb 20 01 	vmovups YMMWORD PTR [r11+0x120],ymm7
  4020db:	00 00 
  4020dd:	c4 41 7c 11 83 40 01 	vmovups YMMWORD PTR [r11+0x140],ymm8
  4020e4:	00 00 
  4020e6:	c4 41 7c 11 9b 60 01 	vmovups YMMWORD PTR [r11+0x160],ymm11
  4020ed:	00 00 
  4020ef:	49 81 c3 80 01 00 00 	add    r11,0x180
  4020f6:	4d 01 f4             	add    r12,r14
  4020f9:	4d 01 f5             	add    r13,r14
  4020fc:	4c 01 f3             	add    rbx,r14
  4020ff:	4c 39 5c 24 f8       	cmp    QWORD PTR [rsp-0x8],r11
  402104:	0f 85 86 fb ff ff    	jne    401c90 <spatial_s1+0x90>
  40210a:	c5 f8 77             	vzeroupper 
  40210d:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  402111:	5b                   	pop    rbx
  402112:	41 5c                	pop    r12
  402114:	41 5d                	pop    r13
  402116:	41 5e                	pop    r14
  402118:	41 5f                	pop    r15
  40211a:	5d                   	pop    rbp
  40211b:	c3                   	ret    
  40211c:	c4 41 20 57 db       	vxorps xmm11,xmm11,xmm11
  402121:	c4 41 7c 28 c3       	vmovaps ymm8,ymm11
  402126:	c5 7c 29 df          	vmovaps ymm7,ymm11
  40212a:	c4 41 7c 28 d3       	vmovaps ymm10,ymm11
  40212f:	c5 7c 29 de          	vmovaps ymm6,ymm11
  402133:	c5 7c 29 dd          	vmovaps ymm5,ymm11
  402137:	c4 41 7c 28 cb       	vmovaps ymm9,ymm11
  40213c:	c5 7c 29 dc          	vmovaps ymm4,ymm11
  402140:	c5 7c 29 db          	vmovaps ymm3,ymm11
  402144:	c5 7c 29 da          	vmovaps ymm2,ymm11
  402148:	c5 7c 29 d9          	vmovaps ymm1,ymm11
  40214c:	c5 7c 29 d8          	vmovaps ymm0,ymm11
  402150:	e9 3b ff ff ff       	jmp    402090 <spatial_s1+0x490>
  402155:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40215c:	00 00 00 00 

0000000000402160 <channel_nchw_s1>:
  402160:	55                   	push   rbp
  402161:	48 63 c1             	movsxd rax,ecx
  402164:	48 89 e5             	mov    rbp,rsp
  402167:	41 57                	push   r15
  402169:	41 56                	push   r14
  40216b:	41 55                	push   r13
  40216d:	41 54                	push   r12
  40216f:	53                   	push   rbx
  402170:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  402174:	48 81 ec 88 01 00 00 	sub    rsp,0x188
  40217b:	48 89 7c 24 b8       	mov    QWORD PTR [rsp-0x48],rdi
  402180:	89 84 24 a4 00 00 00 	mov    DWORD PTR [rsp+0xa4],eax
  402187:	44 89 8c 24 68 01 00 	mov    DWORD PTR [rsp+0x168],r9d
  40218e:	00 
  40218f:	45 85 c0             	test   r8d,r8d
  402192:	0f 8e 42 09 00 00    	jle    402ada <channel_nchw_s1+0x97a>
  402198:	4d 63 f8             	movsxd r15,r8d
  40219b:	49 0f af c7          	imul   rax,r15
  40219f:	48 89 f7             	mov    rdi,rsi
  4021a2:	49 89 d1             	mov    r9,rdx
  4021a5:	48 8d 0c 85 00 00 00 	lea    rcx,[rax*4+0x0]
  4021ac:	00 
  4021ad:	48 89 54 24 c0       	mov    QWORD PTR [rsp-0x40],rdx
  4021b2:	48 8d 14 40          	lea    rdx,[rax+rax*2]
  4021b6:	4c 8d 14 d7          	lea    r10,[rdi+rdx*8]
  4021ba:	4c 8d 34 0e          	lea    r14,[rsi+rcx*1]
  4021be:	4c 8d 2c c6          	lea    r13,[rsi+rax*8]
  4021c2:	4c 8d 24 96          	lea    r12,[rsi+rdx*4]
  4021c6:	48 01 c1             	add    rcx,rax
  4021c9:	48 6b d0 1c          	imul   rdx,rax,0x1c
  4021cd:	48 89 c6             	mov    rsi,rax
  4021d0:	48 c1 e0 05          	shl    rax,0x5
  4021d4:	4c 8d 1c 8f          	lea    r11,[rdi+rcx*4]
  4021d8:	48 8d 0c 07          	lea    rcx,[rdi+rax*1]
  4021dc:	41 8d 40 ff          	lea    eax,[r8-0x1]
  4021e0:	c1 e8 04             	shr    eax,0x4
  4021e3:	48 c1 e0 06          	shl    rax,0x6
  4021e7:	49 8d 44 01 40       	lea    rax,[r9+rax*1+0x40]
  4021ec:	48 89 44 24 a0       	mov    QWORD PTR [rsp-0x60],rax
  4021f1:	43 8d 04 40          	lea    eax,[r8+r8*2]
  4021f5:	01 c0                	add    eax,eax
  4021f7:	48 98                	cdqe   
  4021f9:	48 c1 e0 02          	shl    rax,0x2
  4021fd:	48 89 44 24 d0       	mov    QWORD PTR [rsp-0x30],rax
  402202:	4a 8d 04 bd 00 00 00 	lea    rax,[r15*4+0x0]
  402209:	00 
  40220a:	4c 8b 44 24 b8       	mov    r8,QWORD PTR [rsp-0x48]
  40220f:	48 89 04 24          	mov    QWORD PTR [rsp],rax
  402213:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  402217:	48 c1 e6 04          	shl    rsi,0x4
  40221b:	48 8d 1c 37          	lea    rbx,[rdi+rsi*1]
  40221f:	48 8d 34 17          	lea    rsi,[rdi+rdx*1]
  402223:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
  40222a:	00 
  40222b:	49 8d 04 c0          	lea    rax,[r8+rax*8]
  40222f:	48 89 44 24 b0       	mov    QWORD PTR [rsp-0x50],rax
  402234:	48 63 84 24 68 01 00 	movsxd rax,DWORD PTR [rsp+0x168]
  40223b:	00 
  40223c:	4c 89 7c 24 e0       	mov    QWORD PTR [rsp-0x20],r15
  402241:	48 0f af c2          	imul   rax,rdx
  402245:	49 c1 e7 04          	shl    r15,0x4
  402249:	4c 89 7c 24 d8       	mov    QWORD PTR [rsp-0x28],r15
  40224e:	4d 8d 0c 10          	lea    r9,[r8+rdx*1]
  402252:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  402257:	49 8d 40 60          	lea    rax,[r8+0x60]
  40225b:	4c 89 4c 24 a8       	mov    QWORD PTR [rsp-0x58],r9
  402260:	48 89 44 24 c8       	mov    QWORD PTR [rsp-0x38],rax
  402265:	49 89 f0             	mov    r8,rsi
  402268:	4d 89 d1             	mov    r9,r10
  40226b:	48 89 fe             	mov    rsi,rdi
  40226e:	4d 89 da             	mov    r10,r11
  402271:	48 89 cf             	mov    rdi,rcx
  402274:	4c 89 e0             	mov    rax,r12
  402277:	4c 89 ea             	mov    rdx,r13
  40227a:	4c 89 f1             	mov    rcx,r14
  40227d:	49 89 db             	mov    r11,rbx
  402280:	4c 8b 74 24 c0       	mov    r14,QWORD PTR [rsp-0x40]
  402285:	48 8b 1c 24          	mov    rbx,QWORD PTR [rsp]
  402289:	4c 8b 6c 24 b0       	mov    r13,QWORD PTR [rsp-0x50]
  40228e:	4c 01 f3             	add    rbx,r14
  402291:	48 89 5c 24 f0       	mov    QWORD PTR [rsp-0x10],rbx
  402296:	48 8b 5c 24 a8       	mov    rbx,QWORD PTR [rsp-0x58]
  40229b:	4c 89 74 24 e8       	mov    QWORD PTR [rsp-0x18],r14
  4022a0:	48 89 9c 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],rbx
  4022a7:	00 
  4022a8:	48 8b 5c 24 b8       	mov    rbx,QWORD PTR [rsp-0x48]
  4022ad:	4d 89 ce             	mov    r14,r9
  4022b0:	4d 89 d4             	mov    r12,r10
  4022b3:	49 89 d9             	mov    r9,rbx
  4022b6:	49 89 fa             	mov    r10,rdi
  4022b9:	4c 89 f3             	mov    rbx,r14
  4022bc:	4c 89 ef             	mov    rdi,r13
  4022bf:	4d 89 dd             	mov    r13,r11
  4022c2:	4d 89 c3             	mov    r11,r8
  4022c5:	44 8b 84 24 a4 00 00 	mov    r8d,DWORD PTR [rsp+0xa4]
  4022cc:	00 
  4022cd:	45 85 c0             	test   r8d,r8d
  4022d0:	0f 8e 13 08 00 00    	jle    402ae9 <channel_nchw_s1+0x989>
  4022d6:	4d 8d 41 04          	lea    r8,[r9+0x4]
  4022da:	4c 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],r8
  4022e1:	00 
  4022e2:	4d 8d 41 08          	lea    r8,[r9+0x8]
  4022e6:	4c 89 44 24 68       	mov    QWORD PTR [rsp+0x68],r8
  4022eb:	4d 8d 41 0c          	lea    r8,[r9+0xc]
  4022ef:	4c 89 44 24 50       	mov    QWORD PTR [rsp+0x50],r8
  4022f4:	4d 8d 41 10          	lea    r8,[r9+0x10]
  4022f8:	4c 89 44 24 38       	mov    QWORD PTR [rsp+0x38],r8
  4022fd:	4d 8d 41 14          	lea    r8,[r9+0x14]
  402301:	4c 89 44 24 28       	mov    QWORD PTR [rsp+0x28],r8
  402306:	4d 8d 41 18          	lea    r8,[r9+0x18]
  40230a:	4c 89 84 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],r8
  402311:	00 
  402312:	4d 8d 41 1c          	lea    r8,[r9+0x1c]
  402316:	4c 89 44 24 10       	mov    QWORD PTR [rsp+0x10],r8
  40231b:	4c 8b 84 24 c0 00 00 	mov    r8,QWORD PTR [rsp+0xc0]
  402322:	00 
  402323:	48 89 7c 24 08       	mov    QWORD PTR [rsp+0x8],rdi
  402328:	49 83 c0 04          	add    r8,0x4
  40232c:	4c 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],r8
  402333:	00 
  402334:	4c 8b 84 24 c0 00 00 	mov    r8,QWORD PTR [rsp+0xc0]
  40233b:	00 
  40233c:	c5 d8 57 e4          	vxorps xmm4,xmm4,xmm4
  402340:	49 83 c0 08          	add    r8,0x8
  402344:	4c 89 44 24 70       	mov    QWORD PTR [rsp+0x70],r8
  402349:	4c 8b 84 24 c0 00 00 	mov    r8,QWORD PTR [rsp+0xc0]
  402350:	00 
  402351:	45 31 ff             	xor    r15d,r15d
  402354:	49 83 c0 0c          	add    r8,0xc
  402358:	4c 89 44 24 58       	mov    QWORD PTR [rsp+0x58],r8
  40235d:	4c 8b 84 24 c0 00 00 	mov    r8,QWORD PTR [rsp+0xc0]
  402364:	00 
  402365:	45 31 f6             	xor    r14d,r14d
  402368:	49 83 c0 10          	add    r8,0x10
  40236c:	4c 89 44 24 40       	mov    QWORD PTR [rsp+0x40],r8
  402371:	4c 8b 84 24 c0 00 00 	mov    r8,QWORD PTR [rsp+0xc0]
  402378:	00 
  402379:	c5 fc 29 a4 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm4
  402380:	00 00 
  402382:	49 83 c0 14          	add    r8,0x14
  402386:	4c 89 44 24 30       	mov    QWORD PTR [rsp+0x30],r8
  40238b:	4c 8b 84 24 c0 00 00 	mov    r8,QWORD PTR [rsp+0xc0]
  402392:	00 
  402393:	c5 7c 28 dc          	vmovaps ymm11,ymm4
  402397:	49 83 c0 18          	add    r8,0x18
  40239b:	4c 89 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],r8
  4023a2:	00 
  4023a3:	4c 8b 84 24 c0 00 00 	mov    r8,QWORD PTR [rsp+0xc0]
  4023aa:	00 
  4023ab:	c5 7c 28 ec          	vmovaps ymm13,ymm4
  4023af:	49 83 c0 1c          	add    r8,0x1c
  4023b3:	4c 89 44 24 18       	mov    QWORD PTR [rsp+0x18],r8
  4023b8:	4c 8d 47 04          	lea    r8,[rdi+0x4]
  4023bc:	4c 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],r8
  4023c3:	00 
  4023c4:	4c 8d 47 08          	lea    r8,[rdi+0x8]
  4023c8:	4c 89 84 24 90 00 00 	mov    QWORD PTR [rsp+0x90],r8
  4023cf:	00 
  4023d0:	4c 8d 47 0c          	lea    r8,[rdi+0xc]
  4023d4:	4c 89 44 24 78       	mov    QWORD PTR [rsp+0x78],r8
  4023d9:	4c 8d 47 10          	lea    r8,[rdi+0x10]
  4023dd:	4c 89 44 24 60       	mov    QWORD PTR [rsp+0x60],r8
  4023e2:	4c 8d 47 14          	lea    r8,[rdi+0x14]
  4023e6:	4c 89 44 24 48       	mov    QWORD PTR [rsp+0x48],r8
  4023eb:	4c 8d 47 18          	lea    r8,[rdi+0x18]
  4023ef:	4c 89 84 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],r8
  4023f6:	00 
  4023f7:	4c 8d 47 1c          	lea    r8,[rdi+0x1c]
  4023fb:	4c 89 44 24 20       	mov    QWORD PTR [rsp+0x20],r8
  402400:	c5 fc 28 c4          	vmovaps ymm0,ymm4
  402404:	c5 7c 28 f4          	vmovaps ymm14,ymm4
  402408:	c5 fc 28 cc          	vmovaps ymm1,ymm4
  40240c:	c5 fc 28 ec          	vmovaps ymm5,ymm4
  402410:	c5 fc 28 d4          	vmovaps ymm2,ymm4
  402414:	c5 7c 28 fc          	vmovaps ymm15,ymm4
  402418:	c5 fc 28 dc          	vmovaps ymm3,ymm4
  40241c:	c5 7c 28 e4          	vmovaps ymm12,ymm4
  402420:	45 31 c0             	xor    r8d,r8d
  402423:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  402428:	c4 02 7d 18 14 39    	vbroadcastss ymm10,DWORD PTR [r9+r15*1]
  40242e:	c4 a1 7c 10 3c 06    	vmovups ymm7,YMMWORD PTR [rsi+r8*1]
  402434:	c4 a1 7c 10 74 06 20 	vmovups ymm6,YMMWORD PTR [rsi+r8*1+0x20]
  40243b:	c4 e2 2d b8 e7       	vfmadd231ps ymm4,ymm10,ymm7
  402440:	48 8b bc 24 80 00 00 	mov    rdi,QWORD PTR [rsp+0x80]
  402447:	00 
  402448:	c4 62 1d 98 d6       	vfmadd132ps ymm10,ymm12,ymm6
  40244d:	c4 22 7d 18 24 3f    	vbroadcastss ymm12,DWORD PTR [rdi+r15*1]
  402453:	48 8b 7c 24 68       	mov    rdi,QWORD PTR [rsp+0x68]
  402458:	c5 7c 28 c4          	vmovaps ymm8,ymm4
  40245c:	c4 a2 7d 18 24 3f    	vbroadcastss ymm4,DWORD PTR [rdi+r15*1]
  402462:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
  402467:	c4 e2 5d b8 d7       	vfmadd231ps ymm2,ymm4,ymm7
  40246c:	c4 62 1d b8 fe       	vfmadd231ps ymm15,ymm12,ymm6
  402471:	c4 e2 5d b8 ee       	vfmadd231ps ymm5,ymm4,ymm6
  402476:	c4 e2 1d b8 df       	vfmadd231ps ymm3,ymm12,ymm7
  40247b:	41 ff c6             	inc    r14d
  40247e:	c5 fc 29 94 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm2
  402485:	00 00 
  402487:	c4 a2 7d 18 14 3f    	vbroadcastss ymm2,DWORD PTR [rdi+r15*1]
  40248d:	48 8b 7c 24 38       	mov    rdi,QWORD PTR [rsp+0x38]
  402492:	c4 e2 6d b8 cf       	vfmadd231ps ymm1,ymm2,ymm7
  402497:	c4 62 6d b8 f6       	vfmadd231ps ymm14,ymm2,ymm6
  40249c:	c5 fc 29 8c 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm1
  4024a3:	00 00 
  4024a5:	c4 a2 7d 18 0c 3f    	vbroadcastss ymm1,DWORD PTR [rdi+r15*1]
  4024ab:	48 8b 7c 24 28       	mov    rdi,QWORD PTR [rsp+0x28]
  4024b0:	c4 e2 75 b8 c7       	vfmadd231ps ymm0,ymm1,ymm7
  4024b5:	c4 41 7c 28 ce       	vmovaps ymm9,ymm14
  4024ba:	c4 41 7c 28 f5       	vmovaps ymm14,ymm13
  4024bf:	c4 62 75 b8 f6       	vfmadd231ps ymm14,ymm1,ymm6
  4024c4:	c5 7c 28 ac 24 28 01 	vmovaps ymm13,YMMWORD PTR [rsp+0x128]
  4024cb:	00 00 
  4024cd:	c5 fc 29 84 24 08 01 	vmovaps YMMWORD PTR [rsp+0x108],ymm0
  4024d4:	00 00 
  4024d6:	c4 a2 7d 18 04 3f    	vbroadcastss ymm0,DWORD PTR [rdi+r15*1]
  4024dc:	48 8b bc 24 a8 00 00 	mov    rdi,QWORD PTR [rsp+0xa8]
  4024e3:	00 
  4024e4:	c4 e2 7d a8 b4 24 68 	vfmadd213ps ymm6,ymm0,YMMWORD PTR [rsp+0x168]
  4024eb:	01 00 00 
  4024ee:	c4 e2 25 98 f8       	vfmadd132ps ymm7,ymm11,ymm0
  4024f3:	c4 41 7c 28 d8       	vmovaps ymm11,ymm8
  4024f8:	c5 fc 29 b4 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm6
  4024ff:	00 00 
  402501:	c4 a1 7c 10 74 01 20 	vmovups ymm6,YMMWORD PTR [rcx+r8*1+0x20]
  402508:	c5 fc 29 bc 24 e8 00 	vmovaps YMMWORD PTR [rsp+0xe8],ymm7
  40250f:	00 00 
  402511:	c4 a1 7c 10 3c 01    	vmovups ymm7,YMMWORD PTR [rcx+r8*1]
  402517:	c4 62 75 b8 ce       	vfmadd231ps ymm9,ymm1,ymm6
  40251c:	c4 e2 6d b8 ee       	vfmadd231ps ymm5,ymm2,ymm6
  402521:	c4 62 1d b8 df       	vfmadd231ps ymm11,ymm12,ymm7
  402526:	c4 62 2d 98 e6       	vfmadd132ps ymm12,ymm10,ymm6
  40252b:	c4 62 7d b8 f6       	vfmadd231ps ymm14,ymm0,ymm6
  402530:	c5 7c 29 8c 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm9
  402537:	00 00 
  402539:	c5 7c 28 8c 24 08 01 	vmovaps ymm9,YMMWORD PTR [rsp+0x108]
  402540:	00 00 
  402542:	c5 7c 28 d3          	vmovaps ymm10,ymm3
  402546:	c5 7c 29 a4 24 c8 00 	vmovaps YMMWORD PTR [rsp+0xc8],ymm12
  40254d:	00 00 
  40254f:	c5 7c 28 a4 24 48 01 	vmovaps ymm12,YMMWORD PTR [rsp+0x148]
  402556:	00 00 
  402558:	c5 fc 29 ac 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm5
  40255f:	00 00 
  402561:	c4 a2 7d 18 2c 3f    	vbroadcastss ymm5,DWORD PTR [rdi+r15*1]
  402567:	c4 62 7d b8 cf       	vfmadd231ps ymm9,ymm0,ymm7
  40256c:	c4 62 5d b8 fe       	vfmadd231ps ymm15,ymm4,ymm6
  402571:	c4 62 5d b8 d7       	vfmadd231ps ymm10,ymm4,ymm7
  402576:	c4 a1 7c 10 1c 02    	vmovups ymm3,YMMWORD PTR [rdx+r8*1]
  40257c:	c4 62 6d b8 e7       	vfmadd231ps ymm12,ymm2,ymm7
  402581:	c4 62 75 b8 ef       	vfmadd231ps ymm13,ymm1,ymm7
  402586:	c4 e2 55 a8 b4 24 68 	vfmadd213ps ymm6,ymm5,YMMWORD PTR [rsp+0x168]
  40258d:	01 00 00 
  402590:	c4 e2 55 a8 bc 24 e8 	vfmadd213ps ymm7,ymm5,YMMWORD PTR [rsp+0xe8]
  402597:	00 00 00 
  40259a:	c4 21 7c 10 44 02 20 	vmovups ymm8,YMMWORD PTR [rdx+r8*1+0x20]
  4025a1:	48 8b 7c 24 10       	mov    rdi,QWORD PTR [rsp+0x10]
  4025a6:	c4 62 5d b8 db       	vfmadd231ps ymm11,ymm4,ymm3
  4025ab:	c4 e2 3d a8 a4 24 c8 	vfmadd213ps ymm4,ymm8,YMMWORD PTR [rsp+0xc8]
  4025b2:	00 00 00 
  4025b5:	c4 62 55 b8 cb       	vfmadd231ps ymm9,ymm5,ymm3
  4025ba:	c4 42 55 b8 f0       	vfmadd231ps ymm14,ymm5,ymm8
  4025bf:	c4 a2 7d 18 2c 3f    	vbroadcastss ymm5,DWORD PTR [rdi+r15*1]
  4025c5:	48 8b bc 24 c0 00 00 	mov    rdi,QWORD PTR [rsp+0xc0]
  4025cc:	00 
  4025cd:	c4 62 6d b8 d3       	vfmadd231ps ymm10,ymm2,ymm3
  4025d2:	c4 c2 05 98 d0       	vfmadd132ps ymm2,ymm15,ymm8
  4025d7:	c4 c2 55 b8 f0       	vfmadd231ps ymm6,ymm5,ymm8
  4025dc:	c4 22 7d 18 3c 3f    	vbroadcastss ymm15,DWORD PTR [rdi+r15*1]
  4025e2:	c4 62 75 b8 e3       	vfmadd231ps ymm12,ymm1,ymm3
  4025e7:	c4 62 7d b8 eb       	vfmadd231ps ymm13,ymm0,ymm3
  4025ec:	48 8b bc 24 88 00 00 	mov    rdi,QWORD PTR [rsp+0x88]
  4025f3:	00 
  4025f4:	c4 e2 45 98 dd       	vfmadd132ps ymm3,ymm7,ymm5
  4025f9:	c4 a1 7c 10 3c 00    	vmovups ymm7,YMMWORD PTR [rax+r8*1]
  4025ff:	c4 a1 7c 10 6c 00 20 	vmovups ymm5,YMMWORD PTR [rax+r8*1+0x20]
  402606:	c4 62 05 b8 df       	vfmadd231ps ymm11,ymm15,ymm7
  40260b:	c4 62 5d 98 fd       	vfmadd132ps ymm15,ymm4,ymm5
  402610:	c4 a2 7d 18 24 3f    	vbroadcastss ymm4,DWORD PTR [rdi+r15*1]
  402616:	c4 e2 3d a8 8c 24 48 	vfmadd213ps ymm1,ymm8,YMMWORD PTR [rsp+0x148]
  40261d:	01 00 00 
  402620:	c4 e2 5d b8 d5       	vfmadd231ps ymm2,ymm4,ymm5
  402625:	48 8b 7c 24 70       	mov    rdi,QWORD PTR [rsp+0x70]
  40262a:	c4 e2 3d a8 84 24 28 	vfmadd213ps ymm0,ymm8,YMMWORD PTR [rsp+0x128]
  402631:	01 00 00 
  402634:	c4 41 7c 28 c2       	vmovaps ymm8,ymm10
  402639:	c4 62 5d b8 c7       	vfmadd231ps ymm8,ymm4,ymm7
  40263e:	c5 fc 29 94 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm2
  402645:	00 00 
  402647:	c4 22 7d 18 14 3f    	vbroadcastss ymm10,DWORD PTR [rdi+r15*1]
  40264d:	48 8b 7c 24 58       	mov    rdi,QWORD PTR [rsp+0x58]
  402652:	c4 e2 2d b8 cd       	vfmadd231ps ymm1,ymm10,ymm5
  402657:	c4 62 2d b8 e7       	vfmadd231ps ymm12,ymm10,ymm7
  40265c:	c5 fc 29 8c 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm1
  402663:	00 00 
  402665:	c4 a2 7d 18 14 3f    	vbroadcastss ymm2,DWORD PTR [rdi+r15*1]
  40266b:	48 8b 7c 24 40       	mov    rdi,QWORD PTR [rsp+0x40]
  402670:	c4 e2 6d b8 c5       	vfmadd231ps ymm0,ymm2,ymm5
  402675:	c4 62 6d b8 ef       	vfmadd231ps ymm13,ymm2,ymm7
  40267a:	c5 fc 29 84 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm0
  402681:	00 00 
  402683:	c4 a2 7d 18 0c 3f    	vbroadcastss ymm1,DWORD PTR [rdi+r15*1]
  402689:	48 8b 7c 24 30       	mov    rdi,QWORD PTR [rsp+0x30]
  40268e:	c4 62 75 b8 cf       	vfmadd231ps ymm9,ymm1,ymm7
  402693:	c4 a2 7d 18 04 3f    	vbroadcastss ymm0,DWORD PTR [rdi+r15*1]
  402699:	c4 62 75 b8 f5       	vfmadd231ps ymm14,ymm1,ymm5
  40269e:	c4 e2 65 98 f8       	vfmadd132ps ymm7,ymm3,ymm0
  4026a3:	c4 81 7c 10 5c 05 00 	vmovups ymm3,YMMWORD PTR [r13+r8*1+0x0]
  4026aa:	c4 e2 4d 98 e8       	vfmadd132ps ymm5,ymm6,ymm0
  4026af:	c4 62 5d b8 db       	vfmadd231ps ymm11,ymm4,ymm3
  4026b4:	c4 81 7c 10 74 05 20 	vmovups ymm6,YMMWORD PTR [r13+r8*1+0x20]
  4026bb:	c4 62 7d b8 cb       	vfmadd231ps ymm9,ymm0,ymm3
  4026c0:	c4 e2 05 98 e6       	vfmadd132ps ymm4,ymm15,ymm6
  4026c5:	c4 41 7c 28 f8       	vmovaps ymm15,ymm8
  4026ca:	c5 7c 29 9c 24 08 01 	vmovaps YMMWORD PTR [rsp+0x108],ymm11
  4026d1:	00 00 
  4026d3:	c5 7c 28 9c 24 68 01 	vmovaps ymm11,YMMWORD PTR [rsp+0x168]
  4026da:	00 00 
  4026dc:	c5 7c 28 84 24 28 01 	vmovaps ymm8,YMMWORD PTR [rsp+0x128]
  4026e3:	00 00 
  4026e5:	c4 62 2d b8 de       	vfmadd231ps ymm11,ymm10,ymm6
  4026ea:	c5 fc 29 a4 24 e8 00 	vmovaps YMMWORD PTR [rsp+0xe8],ymm4
  4026f1:	00 00 
  4026f3:	c5 fc 28 a4 24 48 01 	vmovaps ymm4,YMMWORD PTR [rsp+0x148]
  4026fa:	00 00 
  4026fc:	c4 62 75 b8 c6       	vfmadd231ps ymm8,ymm1,ymm6
  402701:	c4 e2 6d b8 e6       	vfmadd231ps ymm4,ymm2,ymm6
  402706:	c5 7c 29 9c 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm11
  40270d:	00 00 
  40270f:	c4 41 7c 28 d9       	vmovaps ymm11,ymm9
  402714:	c4 41 7c 28 ce       	vmovaps ymm9,ymm14
  402719:	c4 62 7d b8 ce       	vfmadd231ps ymm9,ymm0,ymm6
  40271e:	c5 fc 29 a4 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm4
  402725:	00 00 
  402727:	c5 7c 29 84 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm8
  40272e:	00 00 
  402730:	48 8b bc 24 b0 00 00 	mov    rdi,QWORD PTR [rsp+0xb0]
  402737:	00 
  402738:	c4 62 6d b8 e3       	vfmadd231ps ymm12,ymm2,ymm3
  40273d:	c4 41 7c 28 c1       	vmovaps ymm8,ymm9
  402742:	c4 22 7d 18 0c 3f    	vbroadcastss ymm9,DWORD PTR [rdi+r15*1]
  402748:	c4 62 2d b8 fb       	vfmadd231ps ymm15,ymm10,ymm3
  40274d:	c4 62 75 b8 eb       	vfmadd231ps ymm13,ymm1,ymm3
  402752:	c4 c2 55 98 f1       	vfmadd132ps ymm6,ymm5,ymm9
  402757:	c4 c2 45 98 d9       	vfmadd132ps ymm3,ymm7,ymm9
  40275c:	c4 81 7c 10 6c 04 20 	vmovups ymm5,YMMWORD PTR [r12+r8*1+0x20]
  402763:	c4 81 7c 10 3c 04    	vmovups ymm7,YMMWORD PTR [r12+r8*1]
  402769:	c5 fc 28 a4 24 08 01 	vmovaps ymm4,YMMWORD PTR [rsp+0x108]
  402770:	00 00 
  402772:	48 8b 7c 24 18       	mov    rdi,QWORD PTR [rsp+0x18]
  402777:	c4 e2 2d b8 e7       	vfmadd231ps ymm4,ymm10,ymm7
  40277c:	c4 62 55 a8 94 24 e8 	vfmadd213ps ymm10,ymm5,YMMWORD PTR [rsp+0xe8]
  402783:	00 00 00 
  402786:	c4 62 35 b8 df       	vfmadd231ps ymm11,ymm9,ymm7
  40278b:	c4 41 7c 28 f4       	vmovaps ymm14,ymm12
  402790:	c4 62 3d 98 cd       	vfmadd132ps ymm9,ymm8,ymm5
  402795:	c5 7c 28 a4 24 48 01 	vmovaps ymm12,YMMWORD PTR [rsp+0x148]
  40279c:	00 00 
  40279e:	c4 22 7d 18 04 3f    	vbroadcastss ymm8,DWORD PTR [rdi+r15*1]
  4027a4:	48 8b 7c 24 08       	mov    rdi,QWORD PTR [rsp+0x8]
  4027a9:	c4 e2 3d b8 f5       	vfmadd231ps ymm6,ymm8,ymm5
  4027ae:	c4 62 6d b8 ff       	vfmadd231ps ymm15,ymm2,ymm7
  4027b3:	c4 62 75 b8 f7       	vfmadd231ps ymm14,ymm1,ymm7
  4027b8:	c4 62 75 b8 e5       	vfmadd231ps ymm12,ymm1,ymm5
  4027bd:	c4 62 7d b8 ef       	vfmadd231ps ymm13,ymm0,ymm7
  4027c2:	c4 a2 7d 18 0c 3f    	vbroadcastss ymm1,DWORD PTR [rdi+r15*1]
  4027c8:	c4 c2 65 98 f8       	vfmadd132ps ymm7,ymm3,ymm8
  4027cd:	c4 21 7c 10 44 03 20 	vmovups ymm8,YMMWORD PTR [rbx+r8*1+0x20]
  4027d4:	c4 a1 7c 10 1c 03    	vmovups ymm3,YMMWORD PTR [rbx+r8*1]
  4027da:	c4 e2 55 a8 94 24 68 	vfmadd213ps ymm2,ymm5,YMMWORD PTR [rsp+0x168]
  4027e1:	01 00 00 
  4027e4:	c4 e2 75 b8 e3       	vfmadd231ps ymm4,ymm1,ymm3
  4027e9:	c4 c2 2d 98 c8       	vfmadd132ps ymm1,ymm10,ymm8
  4027ee:	48 8b bc 24 98 00 00 	mov    rdi,QWORD PTR [rsp+0x98]
  4027f5:	00 
  4027f6:	c4 e2 55 a8 84 24 28 	vfmadd213ps ymm0,ymm5,YMMWORD PTR [rsp+0x128]
  4027fd:	01 00 00 
  402800:	c5 fc 29 8c 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm1
  402807:	00 00 
  402809:	c4 22 7d 18 14 3f    	vbroadcastss ymm10,DWORD PTR [rdi+r15*1]
  40280f:	48 8b bc 24 90 00 00 	mov    rdi,QWORD PTR [rsp+0x90]
  402816:	00 
  402817:	c4 c2 2d b8 d0       	vfmadd231ps ymm2,ymm10,ymm8
  40281c:	c4 62 2d b8 fb       	vfmadd231ps ymm15,ymm10,ymm3
  402821:	c5 fc 29 94 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm2
  402828:	00 00 
  40282a:	c4 a2 7d 18 0c 3f    	vbroadcastss ymm1,DWORD PTR [rdi+r15*1]
  402830:	48 8b 7c 24 78       	mov    rdi,QWORD PTR [rsp+0x78]
  402835:	c4 62 75 b8 f3       	vfmadd231ps ymm14,ymm1,ymm3
  40283a:	c4 a2 7d 18 14 3f    	vbroadcastss ymm2,DWORD PTR [rdi+r15*1]
  402840:	48 8b 7c 24 60       	mov    rdi,QWORD PTR [rsp+0x60]
  402845:	c4 c2 6d b8 c0       	vfmadd231ps ymm0,ymm2,ymm8
  40284a:	c4 62 6d b8 eb       	vfmadd231ps ymm13,ymm2,ymm3
  40284f:	c4 42 75 b8 e0       	vfmadd231ps ymm12,ymm1,ymm8
  402854:	c5 fc 29 84 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm0
  40285b:	00 00 
  40285d:	c4 a2 7d 18 2c 3f    	vbroadcastss ymm5,DWORD PTR [rdi+r15*1]
  402863:	48 8b 7c 24 48       	mov    rdi,QWORD PTR [rsp+0x48]
  402868:	c4 62 55 b8 db       	vfmadd231ps ymm11,ymm5,ymm3
  40286d:	c4 a2 7d 18 04 3f    	vbroadcastss ymm0,DWORD PTR [rdi+r15*1]
  402873:	c4 42 55 b8 c8       	vfmadd231ps ymm9,ymm5,ymm8
  402878:	c4 e2 45 98 d8       	vfmadd132ps ymm3,ymm7,ymm0
  40287d:	c5 7c 29 c7          	vmovaps ymm7,ymm8
  402881:	c4 e2 4d 98 f8       	vfmadd132ps ymm7,ymm6,ymm0
  402886:	c4 81 7c 10 74 03 20 	vmovups ymm6,YMMWORD PTR [r11+r8*1+0x20]
  40288d:	c4 62 6d b8 e6       	vfmadd231ps ymm12,ymm2,ymm6
  402892:	c4 62 7d b8 ce       	vfmadd231ps ymm9,ymm0,ymm6
  402897:	c5 fc 29 bc 24 08 01 	vmovaps YMMWORD PTR [rsp+0x108],ymm7
  40289e:	00 00 
  4028a0:	c4 81 7c 10 3c 03    	vmovups ymm7,YMMWORD PTR [r11+r8*1]
  4028a6:	c4 e2 2d b8 e7       	vfmadd231ps ymm4,ymm10,ymm7
  4028ab:	c4 62 4d a8 94 24 68 	vfmadd213ps ymm10,ymm6,YMMWORD PTR [rsp+0x168]
  4028b2:	01 00 00 
  4028b5:	c4 62 75 b8 ff       	vfmadd231ps ymm15,ymm1,ymm7
  4028ba:	c4 62 55 b8 ef       	vfmadd231ps ymm13,ymm5,ymm7
  4028bf:	c4 62 7d b8 df       	vfmadd231ps ymm11,ymm0,ymm7
  4028c4:	c4 62 6d b8 f7       	vfmadd231ps ymm14,ymm2,ymm7
  4028c9:	c5 7c 29 94 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm10
  4028d0:	00 00 
  4028d2:	c5 7c 29 a4 24 e8 00 	vmovaps YMMWORD PTR [rsp+0xe8],ymm12
  4028d9:	00 00 
  4028db:	c5 7c 28 94 24 48 01 	vmovaps ymm10,YMMWORD PTR [rsp+0x148]
  4028e2:	00 00 
  4028e4:	c5 7c 28 a4 24 28 01 	vmovaps ymm12,YMMWORD PTR [rsp+0x128]
  4028eb:	00 00 
  4028ed:	c4 62 75 b8 d6       	vfmadd231ps ymm10,ymm1,ymm6
  4028f2:	c4 62 55 b8 e6       	vfmadd231ps ymm12,ymm5,ymm6
  4028f7:	48 8b bc 24 b8 00 00 	mov    rdi,QWORD PTR [rsp+0xb8]
  4028fe:	00 
  4028ff:	c5 7c 29 8c 24 c8 00 	vmovaps YMMWORD PTR [rsp+0xc8],ymm9
  402906:	00 00 
  402908:	c4 01 7c 10 4c 02 20 	vmovups ymm9,YMMWORD PTR [r10+r8*1+0x20]
  40290f:	c5 7c 29 94 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm10
  402916:	00 00 
  402918:	c5 7c 29 a4 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm12
  40291f:	00 00 
  402921:	c4 22 7d 18 04 3f    	vbroadcastss ymm8,DWORD PTR [rdi+r15*1]
  402927:	c4 41 7c 28 d3       	vmovaps ymm10,ymm11
  40292c:	c4 c2 65 98 f8       	vfmadd132ps ymm7,ymm3,ymm8
  402931:	c5 fc 28 9c 24 68 01 	vmovaps ymm3,YMMWORD PTR [rsp+0x168]
  402938:	00 00 
  40293a:	c4 01 7c 10 1c 02    	vmovups ymm11,YMMWORD PTR [r10+r8*1]
  402940:	c4 c2 75 b8 d9       	vfmadd231ps ymm3,ymm1,ymm9
  402945:	c4 e2 3d a8 b4 24 08 	vfmadd213ps ymm6,ymm8,YMMWORD PTR [rsp+0x108]
  40294c:	01 00 00 
  40294f:	c4 c2 75 b8 e3       	vfmadd231ps ymm4,ymm1,ymm11
  402954:	48 8b 7c 24 20       	mov    rdi,QWORD PTR [rsp+0x20]
  402959:	c5 7c 29 e9          	vmovaps ymm1,ymm13
  40295d:	c5 7c 28 e3          	vmovaps ymm12,ymm3
  402961:	c5 7c 29 fb          	vmovaps ymm3,ymm15
  402965:	c5 7c 28 bc 24 48 01 	vmovaps ymm15,YMMWORD PTR [rsp+0x148]
  40296c:	00 00 
  40296e:	c4 c2 6d b8 db       	vfmadd231ps ymm3,ymm2,ymm11
  402973:	c4 42 6d b8 f9       	vfmadd231ps ymm15,ymm2,ymm9
  402978:	c5 7c 29 f2          	vmovaps ymm2,ymm14
  40297c:	c5 7c 28 b4 24 28 01 	vmovaps ymm14,YMMWORD PTR [rsp+0x128]
  402983:	00 00 
  402985:	c5 7c 28 ac 24 c8 00 	vmovaps ymm13,YMMWORD PTR [rsp+0xc8]
  40298c:	00 00 
  40298e:	c4 c2 7d b8 cb       	vfmadd231ps ymm1,ymm0,ymm11
  402993:	c4 42 7d b8 f1       	vfmadd231ps ymm14,ymm0,ymm9
  402998:	c5 7c 29 d0          	vmovaps ymm0,ymm10
  40299c:	c4 c2 3d b8 c3       	vfmadd231ps ymm0,ymm8,ymm11
  4029a1:	c4 42 3d b8 e9       	vfmadd231ps ymm13,ymm8,ymm9
  4029a6:	c4 22 7d 18 04 3f    	vbroadcastss ymm8,DWORD PTR [rdi+r15*1]
  4029ac:	c4 c2 55 b8 d3       	vfmadd231ps ymm2,ymm5,ymm11
  4029b1:	c4 42 45 98 d8       	vfmadd132ps ymm11,ymm7,ymm8
  4029b6:	c4 42 4d 98 c1       	vfmadd132ps ymm8,ymm6,ymm9
  4029bb:	c4 e2 35 a8 ac 24 e8 	vfmadd213ps ymm5,ymm9,YMMWORD PTR [rsp+0xe8]
  4029c2:	00 00 00 
  4029c5:	4c 03 7c 24 f8       	add    r15,QWORD PTR [rsp-0x8]
  4029ca:	4c 03 04 24          	add    r8,QWORD PTR [rsp]
  4029ce:	c5 7c 29 84 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm8
  4029d5:	00 00 
  4029d7:	44 39 b4 24 a4 00 00 	cmp    DWORD PTR [rsp+0xa4],r14d
  4029de:	00 
  4029df:	0f 85 43 fa ff ff    	jne    402428 <channel_nchw_s1+0x2c8>
  4029e5:	c5 7c 29 de          	vmovaps ymm6,ymm11
  4029e9:	48 8b 7c 24 e8       	mov    rdi,QWORD PTR [rsp-0x18]
  4029ee:	4c 8b 74 24 f0       	mov    r14,QWORD PTR [rsp-0x10]
  4029f3:	4c 8b 4c 24 e0       	mov    r9,QWORD PTR [rsp-0x20]
  4029f8:	c5 fc 11 27          	vmovups YMMWORD PTR [rdi],ymm4
  4029fc:	c5 7c 11 67 20       	vmovups YMMWORD PTR [rdi+0x20],ymm12
  402a01:	c5 fc 28 a4 24 68 01 	vmovaps ymm4,YMMWORD PTR [rsp+0x168]
  402a08:	00 00 
  402a0a:	c4 c1 7c 11 1e       	vmovups YMMWORD PTR [r14],ymm3
  402a0f:	c4 41 7c 11 7e 20    	vmovups YMMWORD PTR [r14+0x20],ymm15
  402a15:	c4 a1 7c 11 14 cf    	vmovups YMMWORD PTR [rdi+r9*8],ymm2
  402a1b:	c4 a1 7c 11 6c cf 20 	vmovups YMMWORD PTR [rdi+r9*8+0x20],ymm5
  402a22:	c4 81 7c 11 0c ce    	vmovups YMMWORD PTR [r14+r9*8],ymm1
  402a28:	c4 01 7c 11 74 ce 20 	vmovups YMMWORD PTR [r14+r9*8+0x20],ymm14
  402a2f:	4c 8b 4c 24 d8       	mov    r9,QWORD PTR [rsp-0x28]
  402a34:	c4 a1 7c 11 04 0f    	vmovups YMMWORD PTR [rdi+r9*1],ymm0
  402a3a:	c4 21 7c 11 6c 0f 20 	vmovups YMMWORD PTR [rdi+r9*1+0x20],ymm13
  402a41:	c4 81 7c 11 34 0e    	vmovups YMMWORD PTR [r14+r9*1],ymm6
  402a47:	c4 81 7c 11 64 0e 20 	vmovups YMMWORD PTR [r14+r9*1+0x20],ymm4
  402a4e:	4c 8b 4c 24 d0       	mov    r9,QWORD PTR [rsp-0x30]
  402a53:	4c 01 cf             	add    rdi,r9
  402a56:	4d 01 ce             	add    r14,r9
  402a59:	48 89 7c 24 e8       	mov    QWORD PTR [rsp-0x18],rdi
  402a5e:	4c 8b 8c 24 a8 00 00 	mov    r9,QWORD PTR [rsp+0xa8]
  402a65:	00 
  402a66:	48 8b bc 24 b0 00 00 	mov    rdi,QWORD PTR [rsp+0xb0]
  402a6d:	00 
  402a6e:	4c 89 74 24 f0       	mov    QWORD PTR [rsp-0x10],r14
  402a73:	48 89 bc 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],rdi
  402a7a:	00 
  402a7b:	48 8b bc 24 b8 00 00 	mov    rdi,QWORD PTR [rsp+0xb8]
  402a82:	00 
  402a83:	4c 39 4c 24 c8       	cmp    QWORD PTR [rsp-0x38],r9
  402a88:	0f 85 37 f8 ff ff    	jne    4022c5 <channel_nchw_s1+0x165>
  402a8e:	48 83 44 24 c0 40    	add    QWORD PTR [rsp-0x40],0x40
  402a94:	49 89 d9             	mov    r9,rbx
  402a97:	4c 89 d7             	mov    rdi,r10
  402a9a:	4d 89 d8             	mov    r8,r11
  402a9d:	48 8b 5c 24 c0       	mov    rbx,QWORD PTR [rsp-0x40]
  402aa2:	4d 89 e2             	mov    r10,r12
  402aa5:	4d 89 eb             	mov    r11,r13
  402aa8:	48 83 c6 40          	add    rsi,0x40
  402aac:	48 83 c1 40          	add    rcx,0x40
  402ab0:	48 83 c2 40          	add    rdx,0x40
  402ab4:	48 83 c0 40          	add    rax,0x40
  402ab8:	49 83 c3 40          	add    r11,0x40
  402abc:	49 83 c2 40          	add    r10,0x40
  402ac0:	49 83 c1 40          	add    r9,0x40
  402ac4:	49 83 c0 40          	add    r8,0x40
  402ac8:	48 83 c7 40          	add    rdi,0x40
  402acc:	48 3b 5c 24 a0       	cmp    rbx,QWORD PTR [rsp-0x60]
  402ad1:	0f 85 a9 f7 ff ff    	jne    402280 <channel_nchw_s1+0x120>
  402ad7:	c5 f8 77             	vzeroupper 
  402ada:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  402ade:	5b                   	pop    rbx
  402adf:	41 5c                	pop    r12
  402ae1:	41 5d                	pop    r13
  402ae3:	41 5e                	pop    r14
  402ae5:	41 5f                	pop    r15
  402ae7:	5d                   	pop    rbp
  402ae8:	c3                   	ret    
  402ae9:	4d 8d 71 18          	lea    r14,[r9+0x18]
  402aed:	4c 89 b4 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],r14
  402af4:	00 
  402af5:	4c 8b b4 24 c0 00 00 	mov    r14,QWORD PTR [rsp+0xc0]
  402afc:	00 
  402afd:	c5 d8 57 e4          	vxorps xmm4,xmm4,xmm4
  402b01:	49 83 c6 18          	add    r14,0x18
  402b05:	48 83 c7 18          	add    rdi,0x18
  402b09:	c5 fc 29 a4 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm4
  402b10:	00 00 
  402b12:	c5 fc 28 f4          	vmovaps ymm6,ymm4
  402b16:	c5 7c 28 ec          	vmovaps ymm13,ymm4
  402b1a:	c5 fc 28 c4          	vmovaps ymm0,ymm4
  402b1e:	c5 7c 28 f4          	vmovaps ymm14,ymm4
  402b22:	c5 fc 28 cc          	vmovaps ymm1,ymm4
  402b26:	c5 fc 28 ec          	vmovaps ymm5,ymm4
  402b2a:	c5 fc 28 d4          	vmovaps ymm2,ymm4
  402b2e:	c5 7c 28 fc          	vmovaps ymm15,ymm4
  402b32:	c5 fc 28 dc          	vmovaps ymm3,ymm4
  402b36:	c5 7c 28 e4          	vmovaps ymm12,ymm4
  402b3a:	4c 89 b4 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],r14
  402b41:	00 
  402b42:	48 89 bc 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],rdi
  402b49:	00 
  402b4a:	e9 9a fe ff ff       	jmp    4029e9 <channel_nchw_s1+0x889>
  402b4f:	90                   	nop

0000000000402b50 <channel_nchw_s2>:
  402b50:	55                   	push   rbp
  402b51:	48 63 c1             	movsxd rax,ecx
  402b54:	48 89 e5             	mov    rbp,rsp
  402b57:	41 57                	push   r15
  402b59:	41 56                	push   r14
  402b5b:	41 55                	push   r13
  402b5d:	41 54                	push   r12
  402b5f:	53                   	push   rbx
  402b60:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  402b64:	48 81 ec a8 00 00 00 	sub    rsp,0xa8
  402b6b:	48 89 7c 24 90       	mov    QWORD PTR [rsp-0x70],rdi
  402b70:	89 44 24 60          	mov    DWORD PTR [rsp+0x60],eax
  402b74:	45 85 c0             	test   r8d,r8d
  402b77:	0f 8e 07 08 00 00    	jle    403384 <channel_nchw_s2+0x834>
  402b7d:	49 89 fb             	mov    r11,rdi
  402b80:	49 63 f8             	movsxd rdi,r8d
  402b83:	48 0f af c7          	imul   rax,rdi
  402b87:	49 89 d2             	mov    r10,rdx
  402b8a:	48 89 54 24 d0       	mov    QWORD PTR [rsp-0x30],rdx
  402b8f:	48 8d 14 fd 00 00 00 	lea    rdx,[rdi*8+0x0]
  402b96:	00 
  402b97:	49 8d 1c 12          	lea    rbx,[r10+rdx*1]
  402b9b:	48 01 da             	add    rdx,rbx
  402b9e:	48 8d 0c 85 00 00 00 	lea    rcx,[rax*4+0x0]
  402ba5:	00 
  402ba6:	48 89 54 24 c8       	mov    QWORD PTR [rsp-0x38],rdx
  402bab:	48 8d 14 0e          	lea    rdx,[rsi+rcx*1]
  402baf:	48 89 54 24 18       	mov    QWORD PTR [rsp+0x18],rdx
  402bb4:	48 8d 14 c6          	lea    rdx,[rsi+rax*8]
  402bb8:	48 89 5c 24 c0       	mov    QWORD PTR [rsp-0x40],rbx
  402bbd:	48 89 54 24 20       	mov    QWORD PTR [rsp+0x20],rdx
  402bc2:	48 89 f3             	mov    rbx,rsi
  402bc5:	48 8d 14 40          	lea    rdx,[rax+rax*2]
  402bc9:	48 89 74 24 10       	mov    QWORD PTR [rsp+0x10],rsi
  402bce:	48 8d 34 96          	lea    rsi,[rsi+rdx*4]
  402bd2:	48 8d 14 d3          	lea    rdx,[rbx+rdx*8]
  402bd6:	48 01 c1             	add    rcx,rax
  402bd9:	48 89 74 24 28       	mov    QWORD PTR [rsp+0x28],rsi
  402bde:	48 89 54 24 40       	mov    QWORD PTR [rsp+0x40],rdx
  402be3:	48 89 c6             	mov    rsi,rax
  402be6:	48 6b d0 1c          	imul   rdx,rax,0x1c
  402bea:	48 c1 e0 05          	shl    rax,0x5
  402bee:	48 01 d8             	add    rax,rbx
  402bf1:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
  402bf6:	41 8d 40 ff          	lea    eax,[r8-0x1]
  402bfa:	c1 e8 04             	shr    eax,0x4
  402bfd:	48 c1 e0 06          	shl    rax,0x6
  402c01:	49 8d 44 02 40       	lea    rax,[r10+rax*1+0x40]
  402c06:	48 89 44 24 a8       	mov    QWORD PTR [rsp-0x58],rax
  402c0b:	43 8d 04 40          	lea    eax,[r8+r8*2]
  402c0f:	01 c0                	add    eax,eax
  402c11:	48 98                	cdqe   
  402c13:	48 c1 e0 02          	shl    rax,0x2
  402c17:	48 89 44 24 b8       	mov    QWORD PTR [rsp-0x48],rax
  402c1c:	48 8d 04 bd 00 00 00 	lea    rax,[rdi*4+0x0]
  402c23:	00 
  402c24:	48 89 44 24 58       	mov    QWORD PTR [rsp+0x58],rax
  402c29:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  402c2d:	48 01 da             	add    rdx,rbx
  402c30:	48 c1 e0 02          	shl    rax,0x2
  402c34:	48 c1 e6 04          	shl    rsi,0x4
  402c38:	48 01 de             	add    rsi,rbx
  402c3b:	48 8d 0c 8b          	lea    rcx,[rbx+rcx*4]
  402c3f:	48 89 54 24 48       	mov    QWORD PTR [rsp+0x48],rdx
  402c44:	49 8d 1c 03          	lea    rbx,[r11+rax*1]
  402c48:	49 63 d1             	movsxd rdx,r9d
  402c4b:	48 89 5c 24 98       	mov    QWORD PTR [rsp-0x68],rbx
  402c50:	48 0f af d0          	imul   rdx,rax
  402c54:	48 01 c3             	add    rbx,rax
  402c57:	49 8d 83 c0 00 00 00 	lea    rax,[r11+0xc0]
  402c5e:	48 89 74 24 30       	mov    QWORD PTR [rsp+0x30],rsi
  402c63:	48 89 4c 24 38       	mov    QWORD PTR [rsp+0x38],rcx
  402c68:	48 89 5c 24 a0       	mov    QWORD PTR [rsp-0x60],rbx
  402c6d:	48 89 44 24 b0       	mov    QWORD PTR [rsp-0x50],rax
  402c72:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
  402c77:	48 8b 5c 24 d0       	mov    rbx,QWORD PTR [rsp-0x30]
  402c7c:	48 c7 04 24 00 00 00 	mov    QWORD PTR [rsp],0x0
  402c83:	00 
  402c84:	48 01 c3             	add    rbx,rax
  402c87:	48 89 5c 24 e8       	mov    QWORD PTR [rsp-0x18],rbx
  402c8c:	48 8b 5c 24 c0       	mov    rbx,QWORD PTR [rsp-0x40]
  402c91:	48 01 c3             	add    rbx,rax
  402c94:	48 03 44 24 c8       	add    rax,QWORD PTR [rsp-0x38]
  402c99:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  402c9e:	48 8b 44 24 90       	mov    rax,QWORD PTR [rsp-0x70]
  402ca3:	48 89 5c 24 f0       	mov    QWORD PTR [rsp-0x10],rbx
  402ca8:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
  402cad:	48 8b 44 24 a0       	mov    rax,QWORD PTR [rsp-0x60]
  402cb2:	48 89 44 24 e0       	mov    QWORD PTR [rsp-0x20],rax
  402cb7:	48 8b 44 24 98       	mov    rax,QWORD PTR [rsp-0x68]
  402cbc:	48 89 44 24 d8       	mov    QWORD PTR [rsp-0x28],rax
  402cc1:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
  402cc5:	85 c0                	test   eax,eax
  402cc7:	0f 8e c6 06 00 00    	jle    403393 <channel_nchw_s2+0x843>
  402ccd:	48 8b 4c 24 08       	mov    rcx,QWORD PTR [rsp+0x8]
  402cd2:	48 8b 74 24 d8       	mov    rsi,QWORD PTR [rsp-0x28]
  402cd7:	48 8d 41 10          	lea    rax,[rcx+0x10]
  402cdb:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
  402ce2:	00 
  402ce3:	48 8d 41 18          	lea    rax,[rcx+0x18]
  402ce7:	48 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rax
  402cee:	00 
  402cef:	48 8d 41 20          	lea    rax,[rcx+0x20]
  402cf3:	48 89 84 24 90 00 00 	mov    QWORD PTR [rsp+0x90],rax
  402cfa:	00 
  402cfb:	48 8d 41 28          	lea    rax,[rcx+0x28]
  402cff:	48 8b 7c 24 e0       	mov    rdi,QWORD PTR [rsp-0x20]
  402d04:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  402d0b:	00 
  402d0c:	c7 44 24 64 00 00 00 	mov    DWORD PTR [rsp+0x64],0x0
  402d13:	00 
  402d14:	48 8d 46 08          	lea    rax,[rsi+0x8]
  402d18:	48 89 74 24 78       	mov    QWORD PTR [rsp+0x78],rsi
  402d1d:	48 89 4c 24 70       	mov    QWORD PTR [rsp+0x70],rcx
  402d22:	c5 e8 57 d2          	vxorps xmm2,xmm2,xmm2
  402d26:	48 89 44 24 68       	mov    QWORD PTR [rsp+0x68],rax
  402d2b:	48 8d 46 10          	lea    rax,[rsi+0x10]
  402d2f:	48 89 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rax
  402d36:	00 
  402d37:	4c 8d 79 08          	lea    r15,[rcx+0x8]
  402d3b:	4c 8d 76 18          	lea    r14,[rsi+0x18]
  402d3f:	4c 8d 6e 20          	lea    r13,[rsi+0x20]
  402d43:	4c 8d 66 28          	lea    r12,[rsi+0x28]
  402d47:	48 8d 5f 08          	lea    rbx,[rdi+0x8]
  402d4b:	4c 8d 5f 10          	lea    r11,[rdi+0x10]
  402d4f:	4c 8d 57 18          	lea    r10,[rdi+0x18]
  402d53:	4c 8d 4f 20          	lea    r9,[rdi+0x20]
  402d57:	4c 8d 47 28          	lea    r8,[rdi+0x28]
  402d5b:	31 c0                	xor    eax,eax
  402d5d:	c5 fc 28 da          	vmovaps ymm3,ymm2
  402d61:	c5 7c 28 da          	vmovaps ymm11,ymm2
  402d65:	c5 fc 28 fa          	vmovaps ymm7,ymm2
  402d69:	c5 7c 28 d2          	vmovaps ymm10,ymm2
  402d6d:	c5 fc 28 f2          	vmovaps ymm6,ymm2
  402d71:	c5 7c 28 ca          	vmovaps ymm9,ymm2
  402d75:	c5 fc 28 ea          	vmovaps ymm5,ymm2
  402d79:	c5 7c 28 c2          	vmovaps ymm8,ymm2
  402d7d:	c5 fc 28 e2          	vmovaps ymm4,ymm2
  402d81:	c5 fc 28 ca          	vmovaps ymm1,ymm2
  402d85:	c5 fc 28 c2          	vmovaps ymm0,ymm2
  402d89:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  402d90:	48 8b 74 24 10       	mov    rsi,QWORD PTR [rsp+0x10]
  402d95:	48 8b 4c 24 70       	mov    rcx,QWORD PTR [rsp+0x70]
  402d9a:	c5 7c 10 2c 06       	vmovups ymm13,YMMWORD PTR [rsi+rax*1]
  402d9f:	c5 7c 10 64 06 20    	vmovups ymm12,YMMWORD PTR [rsi+rax*1+0x20]
  402da5:	c4 62 7d 18 31       	vbroadcastss ymm14,DWORD PTR [rcx]
  402daa:	48 8b 8c 24 80 00 00 	mov    rcx,QWORD PTR [rsp+0x80]
  402db1:	00 
  402db2:	c4 c2 0d b8 c5       	vfmadd231ps ymm0,ymm14,ymm13
  402db7:	c4 c2 0d b8 cc       	vfmadd231ps ymm1,ymm14,ymm12
  402dbc:	c4 42 7d 18 37       	vbroadcastss ymm14,DWORD PTR [r15]
  402dc1:	48 8b 74 24 18       	mov    rsi,QWORD PTR [rsp+0x18]
  402dc6:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  402dcb:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  402dd0:	c4 62 7d 18 31       	vbroadcastss ymm14,DWORD PTR [rcx]
  402dd5:	48 8b 8c 24 88 00 00 	mov    rcx,QWORD PTR [rsp+0x88]
  402ddc:	00 
  402ddd:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  402de2:	c4 42 0d b8 cc       	vfmadd231ps ymm9,ymm14,ymm12
  402de7:	c4 62 7d 18 31       	vbroadcastss ymm14,DWORD PTR [rcx]
  402dec:	48 8b 8c 24 90 00 00 	mov    rcx,QWORD PTR [rsp+0x90]
  402df3:	00 
  402df4:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  402df9:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  402dfe:	c4 62 7d 18 31       	vbroadcastss ymm14,DWORD PTR [rcx]
  402e03:	48 8b 8c 24 98 00 00 	mov    rcx,QWORD PTR [rsp+0x98]
  402e0a:	00 
  402e0b:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  402e10:	c4 42 0d b8 dc       	vfmadd231ps ymm11,ymm14,ymm12
  402e15:	c4 62 7d 18 31       	vbroadcastss ymm14,DWORD PTR [rcx]
  402e1a:	48 8b 4c 24 70       	mov    rcx,QWORD PTR [rsp+0x70]
  402e1f:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  402e24:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  402e29:	c5 7c 10 6c 06 20    	vmovups ymm13,YMMWORD PTR [rsi+rax*1+0x20]
  402e2f:	c5 7c 10 24 06       	vmovups ymm12,YMMWORD PTR [rsi+rax*1]
  402e34:	c4 62 7d 18 71 04    	vbroadcastss ymm14,DWORD PTR [rcx+0x4]
  402e3a:	48 8b 8c 24 80 00 00 	mov    rcx,QWORD PTR [rsp+0x80]
  402e41:	00 
  402e42:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  402e47:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  402e4c:	c4 42 7d 18 77 04    	vbroadcastss ymm14,DWORD PTR [r15+0x4]
  402e52:	48 8b 74 24 20       	mov    rsi,QWORD PTR [rsp+0x20]
  402e57:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  402e5c:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  402e61:	c4 62 7d 18 71 04    	vbroadcastss ymm14,DWORD PTR [rcx+0x4]
  402e67:	48 8b 8c 24 88 00 00 	mov    rcx,QWORD PTR [rsp+0x88]
  402e6e:	00 
  402e6f:	c4 c2 0d b8 ec       	vfmadd231ps ymm5,ymm14,ymm12
  402e74:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  402e79:	c4 62 7d 18 71 04    	vbroadcastss ymm14,DWORD PTR [rcx+0x4]
  402e7f:	48 8b 8c 24 90 00 00 	mov    rcx,QWORD PTR [rsp+0x90]
  402e86:	00 
  402e87:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  402e8c:	c4 42 0d b8 d5       	vfmadd231ps ymm10,ymm14,ymm13
  402e91:	c4 62 7d 18 71 04    	vbroadcastss ymm14,DWORD PTR [rcx+0x4]
  402e97:	48 8b 8c 24 98 00 00 	mov    rcx,QWORD PTR [rsp+0x98]
  402e9e:	00 
  402e9f:	c4 c2 0d b8 fc       	vfmadd231ps ymm7,ymm14,ymm12
  402ea4:	c4 62 7d 18 79 04    	vbroadcastss ymm15,DWORD PTR [rcx+0x4]
  402eaa:	48 8b 4c 24 70       	mov    rcx,QWORD PTR [rsp+0x70]
  402eaf:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  402eb4:	c4 c2 05 b8 dc       	vfmadd231ps ymm3,ymm15,ymm12
  402eb9:	c5 7c 10 34 06       	vmovups ymm14,YMMWORD PTR [rsi+rax*1]
  402ebe:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  402ec3:	c5 7c 10 7c 06 20    	vmovups ymm15,YMMWORD PTR [rsi+rax*1+0x20]
  402ec9:	c4 62 7d 18 61 08    	vbroadcastss ymm12,DWORD PTR [rcx+0x8]
  402ecf:	48 8b 8c 24 80 00 00 	mov    rcx,QWORD PTR [rsp+0x80]
  402ed6:	00 
  402ed7:	c4 c2 1d b8 c6       	vfmadd231ps ymm0,ymm12,ymm14
  402edc:	c4 c2 1d b8 cf       	vfmadd231ps ymm1,ymm12,ymm15
  402ee1:	c4 42 7d 18 67 08    	vbroadcastss ymm12,DWORD PTR [r15+0x8]
  402ee7:	48 8b 74 24 28       	mov    rsi,QWORD PTR [rsp+0x28]
  402eec:	c4 c2 1d b8 e6       	vfmadd231ps ymm4,ymm12,ymm14
  402ef1:	c4 42 1d b8 c7       	vfmadd231ps ymm8,ymm12,ymm15
  402ef6:	c4 62 7d 18 61 08    	vbroadcastss ymm12,DWORD PTR [rcx+0x8]
  402efc:	48 8b 8c 24 88 00 00 	mov    rcx,QWORD PTR [rsp+0x88]
  402f03:	00 
  402f04:	c4 c2 1d b8 ee       	vfmadd231ps ymm5,ymm12,ymm14
  402f09:	c4 42 1d b8 cf       	vfmadd231ps ymm9,ymm12,ymm15
  402f0e:	c4 62 7d 18 61 08    	vbroadcastss ymm12,DWORD PTR [rcx+0x8]
  402f14:	48 8b 8c 24 90 00 00 	mov    rcx,QWORD PTR [rsp+0x90]
  402f1b:	00 
  402f1c:	c4 c2 1d b8 f6       	vfmadd231ps ymm6,ymm12,ymm14
  402f21:	c4 42 1d b8 d7       	vfmadd231ps ymm10,ymm12,ymm15
  402f26:	c4 62 7d 18 61 08    	vbroadcastss ymm12,DWORD PTR [rcx+0x8]
  402f2c:	48 8b 8c 24 98 00 00 	mov    rcx,QWORD PTR [rsp+0x98]
  402f33:	00 
  402f34:	c4 c2 1d b8 fe       	vfmadd231ps ymm7,ymm12,ymm14
  402f39:	c4 42 1d b8 df       	vfmadd231ps ymm11,ymm12,ymm15
  402f3e:	c4 62 7d 18 61 08    	vbroadcastss ymm12,DWORD PTR [rcx+0x8]
  402f44:	48 8b 4c 24 78       	mov    rcx,QWORD PTR [rsp+0x78]
  402f49:	c5 7c 10 2c 06       	vmovups ymm13,YMMWORD PTR [rsi+rax*1]
  402f4e:	c4 c2 1d b8 de       	vfmadd231ps ymm3,ymm12,ymm14
  402f53:	c4 c2 1d b8 d7       	vfmadd231ps ymm2,ymm12,ymm15
  402f58:	c4 62 7d 18 31       	vbroadcastss ymm14,DWORD PTR [rcx]
  402f5d:	c5 7c 10 64 06 20    	vmovups ymm12,YMMWORD PTR [rsi+rax*1+0x20]
  402f63:	48 8b 4c 24 68       	mov    rcx,QWORD PTR [rsp+0x68]
  402f68:	c4 c2 0d b8 c5       	vfmadd231ps ymm0,ymm14,ymm13
  402f6d:	c4 c2 0d b8 cc       	vfmadd231ps ymm1,ymm14,ymm12
  402f72:	48 8b b4 24 a0 00 00 	mov    rsi,QWORD PTR [rsp+0xa0]
  402f79:	00 
  402f7a:	c4 62 7d 18 31       	vbroadcastss ymm14,DWORD PTR [rcx]
  402f7f:	49 01 d7             	add    r15,rdx
  402f82:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  402f87:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  402f8c:	c4 62 7d 18 36       	vbroadcastss ymm14,DWORD PTR [rsi]
  402f91:	48 8b 74 24 30       	mov    rsi,QWORD PTR [rsp+0x30]
  402f96:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  402f9b:	c4 42 0d b8 cc       	vfmadd231ps ymm9,ymm14,ymm12
  402fa0:	c4 42 7d 18 36       	vbroadcastss ymm14,DWORD PTR [r14]
  402fa5:	c5 7c 10 3c 06       	vmovups ymm15,YMMWORD PTR [rsi+rax*1]
  402faa:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  402faf:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  402fb4:	c4 42 7d 18 75 00    	vbroadcastss ymm14,DWORD PTR [r13+0x0]
  402fba:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  402fbf:	c4 42 0d b8 dc       	vfmadd231ps ymm11,ymm14,ymm12
  402fc4:	c4 42 7d 18 34 24    	vbroadcastss ymm14,DWORD PTR [r12]
  402fca:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  402fcf:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  402fd4:	c5 7c 10 74 06 20    	vmovups ymm14,YMMWORD PTR [rsi+rax*1+0x20]
  402fda:	48 8b 74 24 78       	mov    rsi,QWORD PTR [rsp+0x78]
  402fdf:	c4 62 7d 18 66 04    	vbroadcastss ymm12,DWORD PTR [rsi+0x4]
  402fe5:	48 8b b4 24 a0 00 00 	mov    rsi,QWORD PTR [rsp+0xa0]
  402fec:	00 
  402fed:	c4 c2 1d b8 c7       	vfmadd231ps ymm0,ymm12,ymm15
  402ff2:	c4 c2 1d b8 ce       	vfmadd231ps ymm1,ymm12,ymm14
  402ff7:	c4 62 7d 18 61 04    	vbroadcastss ymm12,DWORD PTR [rcx+0x4]
  402ffd:	c4 c2 1d b8 e7       	vfmadd231ps ymm4,ymm12,ymm15
  403002:	c4 42 1d b8 c6       	vfmadd231ps ymm8,ymm12,ymm14
  403007:	c4 62 7d 18 66 04    	vbroadcastss ymm12,DWORD PTR [rsi+0x4]
  40300d:	c4 c2 1d b8 ef       	vfmadd231ps ymm5,ymm12,ymm15
  403012:	c4 42 1d b8 ce       	vfmadd231ps ymm9,ymm12,ymm14
  403017:	c4 42 7d 18 66 04    	vbroadcastss ymm12,DWORD PTR [r14+0x4]
  40301d:	c4 c2 1d b8 f7       	vfmadd231ps ymm6,ymm12,ymm15
  403022:	c4 42 1d b8 d6       	vfmadd231ps ymm10,ymm12,ymm14
  403027:	c4 42 7d 18 65 04    	vbroadcastss ymm12,DWORD PTR [r13+0x4]
  40302d:	c4 c2 1d b8 ff       	vfmadd231ps ymm7,ymm12,ymm15
  403032:	c4 42 1d b8 de       	vfmadd231ps ymm11,ymm12,ymm14
  403037:	c4 42 7d 18 64 24 04 	vbroadcastss ymm12,DWORD PTR [r12+0x4]
  40303e:	48 8b 74 24 38       	mov    rsi,QWORD PTR [rsp+0x38]
  403043:	c4 c2 1d b8 df       	vfmadd231ps ymm3,ymm12,ymm15
  403048:	c5 7c 10 6c 06 20    	vmovups ymm13,YMMWORD PTR [rsi+rax*1+0x20]
  40304e:	c4 c2 1d b8 d6       	vfmadd231ps ymm2,ymm12,ymm14
  403053:	c5 7c 10 24 06       	vmovups ymm12,YMMWORD PTR [rsi+rax*1]
  403058:	48 8b 74 24 78       	mov    rsi,QWORD PTR [rsp+0x78]
  40305d:	c4 42 7d 18 38       	vbroadcastss ymm15,DWORD PTR [r8]
  403062:	c4 62 7d 18 76 08    	vbroadcastss ymm14,DWORD PTR [rsi+0x8]
  403068:	48 8b 74 24 40       	mov    rsi,QWORD PTR [rsp+0x40]
  40306d:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  403072:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  403077:	c4 62 7d 18 71 08    	vbroadcastss ymm14,DWORD PTR [rcx+0x8]
  40307d:	48 8b 8c 24 a0 00 00 	mov    rcx,QWORD PTR [rsp+0xa0]
  403084:	00 
  403085:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  40308a:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  40308f:	c4 62 7d 18 71 08    	vbroadcastss ymm14,DWORD PTR [rcx+0x8]
  403095:	48 01 d1             	add    rcx,rdx
  403098:	c4 c2 0d b8 ec       	vfmadd231ps ymm5,ymm14,ymm12
  40309d:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  4030a2:	c4 42 7d 18 76 08    	vbroadcastss ymm14,DWORD PTR [r14+0x8]
  4030a8:	49 01 d6             	add    r14,rdx
  4030ab:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  4030b0:	c4 42 0d b8 d5       	vfmadd231ps ymm10,ymm14,ymm13
  4030b5:	c4 42 7d 18 75 08    	vbroadcastss ymm14,DWORD PTR [r13+0x8]
  4030bb:	49 01 d5             	add    r13,rdx
  4030be:	c4 c2 0d b8 fc       	vfmadd231ps ymm7,ymm14,ymm12
  4030c3:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  4030c8:	c4 42 7d 18 74 24 08 	vbroadcastss ymm14,DWORD PTR [r12+0x8]
  4030cf:	49 01 d4             	add    r12,rdx
  4030d2:	c4 c2 0d b8 dc       	vfmadd231ps ymm3,ymm14,ymm12
  4030d7:	c4 c2 0d b8 d5       	vfmadd231ps ymm2,ymm14,ymm13
  4030dc:	c4 62 7d 18 27       	vbroadcastss ymm12,DWORD PTR [rdi]
  4030e1:	c5 7c 10 34 06       	vmovups ymm14,YMMWORD PTR [rsi+rax*1]
  4030e6:	c5 7c 10 6c 06 20    	vmovups ymm13,YMMWORD PTR [rsi+rax*1+0x20]
  4030ec:	c4 c2 1d b8 c6       	vfmadd231ps ymm0,ymm12,ymm14
  4030f1:	c4 c2 1d b8 cd       	vfmadd231ps ymm1,ymm12,ymm13
  4030f6:	c4 62 7d 18 23       	vbroadcastss ymm12,DWORD PTR [rbx]
  4030fb:	48 8b 74 24 48       	mov    rsi,QWORD PTR [rsp+0x48]
  403100:	c4 c2 1d b8 e6       	vfmadd231ps ymm4,ymm12,ymm14
  403105:	c4 42 1d b8 c5       	vfmadd231ps ymm8,ymm12,ymm13
  40310a:	c4 42 7d 18 23       	vbroadcastss ymm12,DWORD PTR [r11]
  40310f:	c4 c2 1d b8 ee       	vfmadd231ps ymm5,ymm12,ymm14
  403114:	c4 42 1d b8 cd       	vfmadd231ps ymm9,ymm12,ymm13
  403119:	c4 42 7d 18 22       	vbroadcastss ymm12,DWORD PTR [r10]
  40311e:	c4 c2 1d b8 f6       	vfmadd231ps ymm6,ymm12,ymm14
  403123:	c4 42 1d b8 d5       	vfmadd231ps ymm10,ymm12,ymm13
  403128:	c4 42 7d 18 21       	vbroadcastss ymm12,DWORD PTR [r9]
  40312d:	c4 c2 1d b8 fe       	vfmadd231ps ymm7,ymm12,ymm14
  403132:	c4 42 1d b8 dd       	vfmadd231ps ymm11,ymm12,ymm13
  403137:	c4 41 7c 28 e6       	vmovaps ymm12,ymm14
  40313c:	c4 42 65 98 e7       	vfmadd132ps ymm12,ymm3,ymm15
  403141:	c4 62 7d 18 77 04    	vbroadcastss ymm14,DWORD PTR [rdi+0x4]
  403147:	c5 fc 10 1c 06       	vmovups ymm3,YMMWORD PTR [rsi+rax*1]
  40314c:	c4 42 6d 98 ef       	vfmadd132ps ymm13,ymm2,ymm15
  403151:	c5 fc 10 54 06 20    	vmovups ymm2,YMMWORD PTR [rsi+rax*1+0x20]
  403157:	c4 e2 0d b8 c3       	vfmadd231ps ymm0,ymm14,ymm3
  40315c:	c4 e2 0d b8 ca       	vfmadd231ps ymm1,ymm14,ymm2
  403161:	c4 62 7d 18 73 04    	vbroadcastss ymm14,DWORD PTR [rbx+0x4]
  403167:	c4 42 7d 18 78 04    	vbroadcastss ymm15,DWORD PTR [r8+0x4]
  40316d:	c4 e2 0d b8 e3       	vfmadd231ps ymm4,ymm14,ymm3
  403172:	c4 62 0d b8 c2       	vfmadd231ps ymm8,ymm14,ymm2
  403177:	c4 42 7d 18 73 04    	vbroadcastss ymm14,DWORD PTR [r11+0x4]
  40317d:	48 8b 74 24 50       	mov    rsi,QWORD PTR [rsp+0x50]
  403182:	c4 e2 0d b8 eb       	vfmadd231ps ymm5,ymm14,ymm3
  403187:	c4 62 0d b8 ca       	vfmadd231ps ymm9,ymm14,ymm2
  40318c:	c4 42 7d 18 72 04    	vbroadcastss ymm14,DWORD PTR [r10+0x4]
  403192:	c4 62 05 b8 ea       	vfmadd231ps ymm13,ymm15,ymm2
  403197:	c4 e2 0d b8 f3       	vfmadd231ps ymm6,ymm14,ymm3
  40319c:	c4 62 0d b8 d2       	vfmadd231ps ymm10,ymm14,ymm2
  4031a1:	c4 42 7d 18 71 04    	vbroadcastss ymm14,DWORD PTR [r9+0x4]
  4031a7:	c4 e2 0d b8 fb       	vfmadd231ps ymm7,ymm14,ymm3
  4031ac:	c4 c2 1d 98 df       	vfmadd132ps ymm3,ymm12,ymm15
  4031b1:	c4 62 0d b8 da       	vfmadd231ps ymm11,ymm14,ymm2
  4031b6:	c5 7c 28 f3          	vmovaps ymm14,ymm3
  4031ba:	c5 fc 10 1c 06       	vmovups ymm3,YMMWORD PTR [rsi+rax*1]
  4031bf:	c5 fc 10 54 06 20    	vmovups ymm2,YMMWORD PTR [rsi+rax*1+0x20]
  4031c5:	c4 62 7d 18 67 08    	vbroadcastss ymm12,DWORD PTR [rdi+0x8]
  4031cb:	48 03 44 24 58       	add    rax,QWORD PTR [rsp+0x58]
  4031d0:	c4 e2 1d b8 c3       	vfmadd231ps ymm0,ymm12,ymm3
  4031d5:	c4 e2 1d b8 ca       	vfmadd231ps ymm1,ymm12,ymm2
  4031da:	c4 62 7d 18 63 08    	vbroadcastss ymm12,DWORD PTR [rbx+0x8]
  4031e0:	48 01 d7             	add    rdi,rdx
  4031e3:	c4 e2 1d b8 e3       	vfmadd231ps ymm4,ymm12,ymm3
  4031e8:	c4 62 1d b8 c2       	vfmadd231ps ymm8,ymm12,ymm2
  4031ed:	c4 42 7d 18 63 08    	vbroadcastss ymm12,DWORD PTR [r11+0x8]
  4031f3:	48 01 d3             	add    rbx,rdx
  4031f6:	c4 e2 1d b8 eb       	vfmadd231ps ymm5,ymm12,ymm3
  4031fb:	c4 62 1d b8 ca       	vfmadd231ps ymm9,ymm12,ymm2
  403200:	c4 42 7d 18 62 08    	vbroadcastss ymm12,DWORD PTR [r10+0x8]
  403206:	49 01 d3             	add    r11,rdx
  403209:	c4 e2 1d b8 f3       	vfmadd231ps ymm6,ymm12,ymm3
  40320e:	c4 62 1d b8 d2       	vfmadd231ps ymm10,ymm12,ymm2
  403213:	c4 42 7d 18 61 08    	vbroadcastss ymm12,DWORD PTR [r9+0x8]
  403219:	49 01 d2             	add    r10,rdx
  40321c:	c4 e2 1d b8 fb       	vfmadd231ps ymm7,ymm12,ymm3
  403221:	c4 62 1d b8 da       	vfmadd231ps ymm11,ymm12,ymm2
  403226:	c4 42 7d 18 60 08    	vbroadcastss ymm12,DWORD PTR [r8+0x8]
  40322c:	ff 44 24 64          	inc    DWORD PTR [rsp+0x64]
  403230:	c4 c2 0d 98 dc       	vfmadd132ps ymm3,ymm14,ymm12
  403235:	c4 c2 15 98 d4       	vfmadd132ps ymm2,ymm13,ymm12
  40323a:	48 01 54 24 70       	add    QWORD PTR [rsp+0x70],rdx
  40323f:	8b 74 24 64          	mov    esi,DWORD PTR [rsp+0x64]
  403243:	48 01 94 24 80 00 00 	add    QWORD PTR [rsp+0x80],rdx
  40324a:	00 
  40324b:	48 01 94 24 88 00 00 	add    QWORD PTR [rsp+0x88],rdx
  403252:	00 
  403253:	48 01 94 24 90 00 00 	add    QWORD PTR [rsp+0x90],rdx
  40325a:	00 
  40325b:	48 01 94 24 98 00 00 	add    QWORD PTR [rsp+0x98],rdx
  403262:	00 
  403263:	48 01 54 24 78       	add    QWORD PTR [rsp+0x78],rdx
  403268:	48 01 54 24 68       	add    QWORD PTR [rsp+0x68],rdx
  40326d:	48 89 8c 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rcx
  403274:	00 
  403275:	49 01 d1             	add    r9,rdx
  403278:	49 01 d0             	add    r8,rdx
  40327b:	39 74 24 60          	cmp    DWORD PTR [rsp+0x60],esi
  40327f:	0f 85 0b fb ff ff    	jne    402d90 <channel_nchw_s2+0x240>
  403285:	48 8b 04 24          	mov    rax,QWORD PTR [rsp]
  403289:	48 8b 5c 24 d0       	mov    rbx,QWORD PTR [rsp-0x30]
  40328e:	48 8b 7c 24 c0       	mov    rdi,QWORD PTR [rsp-0x40]
  403293:	c5 fc 11 04 03       	vmovups YMMWORD PTR [rbx+rax*1],ymm0
  403298:	c5 fc 11 4c 03 20    	vmovups YMMWORD PTR [rbx+rax*1+0x20],ymm1
  40329e:	48 8b 5c 24 e8       	mov    rbx,QWORD PTR [rsp-0x18]
  4032a3:	48 83 44 24 08 30    	add    QWORD PTR [rsp+0x8],0x30
  4032a9:	c5 fc 11 23          	vmovups YMMWORD PTR [rbx],ymm4
  4032ad:	c5 7c 11 43 20       	vmovups YMMWORD PTR [rbx+0x20],ymm8
  4032b2:	48 8b 74 24 b8       	mov    rsi,QWORD PTR [rsp-0x48]
  4032b7:	c5 fc 11 2c 07       	vmovups YMMWORD PTR [rdi+rax*1],ymm5
  4032bc:	c5 7c 11 4c 07 20    	vmovups YMMWORD PTR [rdi+rax*1+0x20],ymm9
  4032c2:	48 8b 4c 24 c8       	mov    rcx,QWORD PTR [rsp-0x38]
  4032c7:	48 8b 7c 24 f0       	mov    rdi,QWORD PTR [rsp-0x10]
  4032cc:	48 01 f3             	add    rbx,rsi
  4032cf:	c5 fc 11 37          	vmovups YMMWORD PTR [rdi],ymm6
  4032d3:	c5 7c 11 57 20       	vmovups YMMWORD PTR [rdi+0x20],ymm10
  4032d8:	c5 fc 11 3c 01       	vmovups YMMWORD PTR [rcx+rax*1],ymm7
  4032dd:	c5 7c 11 5c 01 20    	vmovups YMMWORD PTR [rcx+rax*1+0x20],ymm11
  4032e3:	48 01 f7             	add    rdi,rsi
  4032e6:	48 8b 4c 24 f8       	mov    rcx,QWORD PTR [rsp-0x8]
  4032eb:	48 89 7c 24 f0       	mov    QWORD PTR [rsp-0x10],rdi
  4032f0:	48 8b 7c 24 08       	mov    rdi,QWORD PTR [rsp+0x8]
  4032f5:	c5 fc 11 19          	vmovups YMMWORD PTR [rcx],ymm3
  4032f9:	c5 fc 11 51 20       	vmovups YMMWORD PTR [rcx+0x20],ymm2
  4032fe:	48 01 f0             	add    rax,rsi
  403301:	48 01 f1             	add    rcx,rsi
  403304:	48 89 5c 24 e8       	mov    QWORD PTR [rsp-0x18],rbx
  403309:	48 89 4c 24 f8       	mov    QWORD PTR [rsp-0x8],rcx
  40330e:	48 83 44 24 d8 30    	add    QWORD PTR [rsp-0x28],0x30
  403314:	48 83 44 24 e0 30    	add    QWORD PTR [rsp-0x20],0x30
  40331a:	48 89 04 24          	mov    QWORD PTR [rsp],rax
  40331e:	48 39 7c 24 b0       	cmp    QWORD PTR [rsp-0x50],rdi
  403323:	0f 85 98 f9 ff ff    	jne    402cc1 <channel_nchw_s2+0x171>
  403329:	48 83 44 24 d0 40    	add    QWORD PTR [rsp-0x30],0x40
  40332f:	48 83 44 24 c0 40    	add    QWORD PTR [rsp-0x40],0x40
  403335:	48 83 44 24 c8 40    	add    QWORD PTR [rsp-0x38],0x40
  40333b:	48 83 44 24 10 40    	add    QWORD PTR [rsp+0x10],0x40
  403341:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  403346:	48 83 44 24 18 40    	add    QWORD PTR [rsp+0x18],0x40
  40334c:	48 83 44 24 20 40    	add    QWORD PTR [rsp+0x20],0x40
  403352:	48 83 44 24 28 40    	add    QWORD PTR [rsp+0x28],0x40
  403358:	48 83 44 24 30 40    	add    QWORD PTR [rsp+0x30],0x40
  40335e:	48 83 44 24 38 40    	add    QWORD PTR [rsp+0x38],0x40
  403364:	48 83 44 24 40 40    	add    QWORD PTR [rsp+0x40],0x40
  40336a:	48 83 44 24 48 40    	add    QWORD PTR [rsp+0x48],0x40
  403370:	48 83 44 24 50 40    	add    QWORD PTR [rsp+0x50],0x40
  403376:	48 39 44 24 a8       	cmp    QWORD PTR [rsp-0x58],rax
  40337b:	0f 85 f1 f8 ff ff    	jne    402c72 <channel_nchw_s2+0x122>
  403381:	c5 f8 77             	vzeroupper 
  403384:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  403388:	5b                   	pop    rbx
  403389:	41 5c                	pop    r12
  40338b:	41 5d                	pop    r13
  40338d:	41 5e                	pop    r14
  40338f:	41 5f                	pop    r15
  403391:	5d                   	pop    rbp
  403392:	c3                   	ret    
  403393:	c5 e8 57 d2          	vxorps xmm2,xmm2,xmm2
  403397:	c5 fc 28 da          	vmovaps ymm3,ymm2
  40339b:	c5 7c 28 da          	vmovaps ymm11,ymm2
  40339f:	c5 fc 28 fa          	vmovaps ymm7,ymm2
  4033a3:	c5 7c 28 d2          	vmovaps ymm10,ymm2
  4033a7:	c5 fc 28 f2          	vmovaps ymm6,ymm2
  4033ab:	c5 7c 28 ca          	vmovaps ymm9,ymm2
  4033af:	c5 fc 28 ea          	vmovaps ymm5,ymm2
  4033b3:	c5 7c 28 c2          	vmovaps ymm8,ymm2
  4033b7:	c5 fc 28 e2          	vmovaps ymm4,ymm2
  4033bb:	c5 fc 28 ca          	vmovaps ymm1,ymm2
  4033bf:	c5 fc 28 c2          	vmovaps ymm0,ymm2
  4033c3:	e9 bd fe ff ff       	jmp    403285 <channel_nchw_s2+0x735>
  4033c8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  4033cf:	00 

00000000004033d0 <channel_nhwc_s1>:
  4033d0:	55                   	push   rbp
  4033d1:	48 89 e5             	mov    rbp,rsp
  4033d4:	41 57                	push   r15
  4033d6:	41 56                	push   r14
  4033d8:	41 55                	push   r13
  4033da:	41 54                	push   r12
  4033dc:	53                   	push   rbx
  4033dd:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  4033e1:	48 81 ec 48 02 00 00 	sub    rsp,0x248
  4033e8:	48 89 7c 24 60       	mov    QWORD PTR [rsp+0x60],rdi
  4033ed:	45 85 c0             	test   r8d,r8d
  4033f0:	0f 8e 67 0c 00 00    	jle    40405d <channel_nhwc_s1+0xc8d>
  4033f6:	48 63 f9             	movsxd rdi,ecx
  4033f9:	44 89 c0             	mov    eax,r8d
  4033fc:	4c 8d 0c fd 00 00 00 	lea    r9,[rdi*8+0x0]
  403403:	00 
  403404:	4c 89 8c 24 08 02 00 	mov    QWORD PTR [rsp+0x208],r9
  40340b:	00 
  40340c:	4c 63 c8             	movsxd r9,eax
  40340f:	4e 8d 14 8d 00 00 00 	lea    r10,[r9*4+0x0]
  403416:	00 
  403417:	89 84 24 a8 01 00 00 	mov    DWORD PTR [rsp+0x1a8],eax
  40341e:	48 89 d0             	mov    rax,rdx
  403421:	4c 8d 3c bd 00 00 00 	lea    r15,[rdi*4+0x0]
  403428:	00 
  403429:	4c 01 d0             	add    rax,r10
  40342c:	49 89 f6             	mov    r14,rsi
  40342f:	48 89 84 24 90 00 00 	mov    QWORD PTR [rsp+0x90],rax
  403436:	00 
  403437:	4c 89 fe             	mov    rsi,r15
  40343a:	4c 01 d0             	add    rax,r10
  40343d:	4d 89 cc             	mov    r12,r9
  403440:	4c 0f af e7          	imul   r12,rdi
  403444:	49 0f af f1          	imul   rsi,r9
  403448:	4c 63 5d 10          	movsxd r11,DWORD PTR [rbp+0x10]
  40344c:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  403453:	00 
  403454:	4c 01 d0             	add    rax,r10
  403457:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  40345c:	4c 01 d0             	add    rax,r10
  40345f:	48 8d 1c 3f          	lea    rbx,[rdi+rdi*1]
  403463:	4f 8d 04 1b          	lea    r8,[r11+r11*1]
  403467:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
  40346e:	00 
  40346f:	4c 01 d0             	add    rax,r10
  403472:	89 4c 24 70          	mov    DWORD PTR [rsp+0x70],ecx
  403476:	4c 89 84 24 28 02 00 	mov    QWORD PTR [rsp+0x228],r8
  40347d:	00 
  40347e:	48 89 f1             	mov    rcx,rsi
  403481:	48 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rax
  403488:	00 
  403489:	4d 8d 04 36          	lea    r8,[r14+rsi*1]
  40348d:	4c 89 e0             	mov    rax,r12
  403490:	48 89 de             	mov    rsi,rbx
  403493:	49 0f af d9          	imul   rbx,r9
  403497:	48 6b c0 1c          	imul   rax,rax,0x1c
  40349b:	4c 89 94 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],r10
  4034a2:	00 
  4034a3:	4d 8d 14 9e          	lea    r10,[r14+rbx*4]
  4034a7:	49 8d 1c 8e          	lea    rbx,[r14+rcx*4]
  4034ab:	4b 8d 0c a4          	lea    rcx,[r12+r12*4]
  4034af:	4c 89 bc 24 c8 01 00 	mov    QWORD PTR [rsp+0x1c8],r15
  4034b6:	00 
  4034b7:	48 89 94 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],rdx
  4034be:	00 
  4034bf:	4d 8d 3c 06          	lea    r15,[r14+rax*1]
  4034c3:	4b 8d 14 64          	lea    rdx,[r12+r12*2]
  4034c7:	8b 84 24 a8 01 00 00 	mov    eax,DWORD PTR [rsp+0x1a8]
  4034ce:	4d 8d 24 8e          	lea    r12,[r14+rcx*4]
  4034d2:	48 8b 8c 24 08 02 00 	mov    rcx,QWORD PTR [rsp+0x208]
  4034d9:	00 
  4034da:	ff c8                	dec    eax
  4034dc:	49 0f af c9          	imul   rcx,r9
  4034e0:	4c 89 9c 24 e8 01 00 	mov    QWORD PTR [rsp+0x1e8],r11
  4034e7:	00 
  4034e8:	c1 e8 04             	shr    eax,0x4
  4034eb:	4d 8d 1c 96          	lea    r11,[r14+rdx*4]
  4034ef:	4d 8d 2c d6          	lea    r13,[r14+rdx*8]
  4034f3:	48 8b 94 24 b0 00 00 	mov    rdx,QWORD PTR [rsp+0xb0]
  4034fa:	00 
  4034fb:	48 c1 e0 06          	shl    rax,0x6
  4034ff:	4d 8d 0c 8e          	lea    r9,[r14+rcx*4]
  403503:	48 8d 4c 02 40       	lea    rcx,[rdx+rax*1+0x40]
  403508:	48 89 4c 24 a0       	mov    QWORD PTR [rsp-0x60],rcx
  40350d:	48 8b 94 24 c8 01 00 	mov    rdx,QWORD PTR [rsp+0x1c8]
  403514:	00 
  403515:	48 8b 4c 24 60       	mov    rcx,QWORD PTR [rsp+0x60]
  40351a:	48 8d 04 3e          	lea    rax,[rsi+rdi*1]
  40351e:	48 01 ca             	add    rdx,rcx
  403521:	48 89 54 24 a8       	mov    QWORD PTR [rsp-0x58],rdx
  403526:	48 8d 14 fd 00 00 00 	lea    rdx,[rdi*8+0x0]
  40352d:	00 
  40352e:	48 01 ca             	add    rdx,rcx
  403531:	48 89 54 24 b0       	mov    QWORD PTR [rsp-0x50],rdx
  403536:	48 8d 14 81          	lea    rdx,[rcx+rax*4]
  40353a:	48 89 54 24 b8       	mov    QWORD PTR [rsp-0x48],rdx
  40353f:	48 89 fa             	mov    rdx,rdi
  403542:	48 c1 e2 04          	shl    rdx,0x4
  403546:	48 01 ca             	add    rdx,rcx
  403549:	48 89 54 24 c0       	mov    QWORD PTR [rsp-0x40],rdx
  40354e:	48 8b 94 24 c8 01 00 	mov    rdx,QWORD PTR [rsp+0x1c8]
  403555:	00 
  403556:	48 89 b4 24 08 02 00 	mov    QWORD PTR [rsp+0x208],rsi
  40355d:	00 
  40355e:	48 8d 34 c5 00 00 00 	lea    rsi,[rax*8+0x0]
  403565:	00 
  403566:	48 8d 04 3a          	lea    rax,[rdx+rdi*1]
  40356a:	48 8d 14 81          	lea    rdx,[rcx+rax*4]
  40356e:	48 6b c7 1c          	imul   rax,rdi,0x1c
  403572:	48 89 54 24 c8       	mov    QWORD PTR [rsp-0x38],rdx
  403577:	48 8d 14 31          	lea    rdx,[rcx+rsi*1]
  40357b:	48 89 54 24 d0       	mov    QWORD PTR [rsp-0x30],rdx
  403580:	48 89 c2             	mov    rdx,rax
  403583:	48 01 ca             	add    rdx,rcx
  403586:	48 89 54 24 d8       	mov    QWORD PTR [rsp-0x28],rdx
  40358b:	48 8b 94 24 e8 01 00 	mov    rdx,QWORD PTR [rsp+0x1e8]
  403592:	00 
  403593:	48 89 f8             	mov    rax,rdi
  403596:	48 c1 e2 02          	shl    rdx,0x2
  40359a:	48 0f af c2          	imul   rax,rdx
  40359e:	48 01 c8             	add    rax,rcx
  4035a1:	48 89 44 24 e0       	mov    QWORD PTR [rsp-0x20],rax
  4035a6:	48 8d 42 04          	lea    rax,[rdx+0x4]
  4035aa:	48 0f af c7          	imul   rax,rdi
  4035ae:	48 01 c8             	add    rax,rcx
  4035b1:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  4035b6:	48 8d 42 08          	lea    rax,[rdx+0x8]
  4035ba:	48 0f af c7          	imul   rax,rdi
  4035be:	48 01 c8             	add    rax,rcx
  4035c1:	48 89 44 24 f0       	mov    QWORD PTR [rsp-0x10],rax
  4035c6:	48 8d 42 0c          	lea    rax,[rdx+0xc]
  4035ca:	48 0f af c7          	imul   rax,rdi
  4035ce:	48 01 c8             	add    rax,rcx
  4035d1:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  4035d6:	48 8d 42 10          	lea    rax,[rdx+0x10]
  4035da:	48 0f af c7          	imul   rax,rdi
  4035de:	48 01 c8             	add    rax,rcx
  4035e1:	48 89 04 24          	mov    QWORD PTR [rsp],rax
  4035e5:	48 8d 42 14          	lea    rax,[rdx+0x14]
  4035e9:	48 0f af c7          	imul   rax,rdi
  4035ed:	48 01 c8             	add    rax,rcx
  4035f0:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
  4035f5:	48 8d 42 18          	lea    rax,[rdx+0x18]
  4035f9:	48 0f af c7          	imul   rax,rdi
  4035fd:	48 01 c8             	add    rax,rcx
  403600:	48 89 44 24 10       	mov    QWORD PTR [rsp+0x10],rax
  403605:	48 8d 42 1c          	lea    rax,[rdx+0x1c]
  403609:	48 0f af c7          	imul   rax,rdi
  40360d:	48 89 c2             	mov    rdx,rax
  403610:	48 01 ca             	add    rdx,rcx
  403613:	48 89 54 24 18       	mov    QWORD PTR [rsp+0x18],rdx
  403618:	48 8b 94 24 e8 01 00 	mov    rdx,QWORD PTR [rsp+0x1e8]
  40361f:	00 
  403620:	48 0f af d7          	imul   rdx,rdi
  403624:	48 8d 14 d1          	lea    rdx,[rcx+rdx*8]
  403628:	48 89 54 24 20       	mov    QWORD PTR [rsp+0x20],rdx
  40362d:	48 8b 94 24 28 02 00 	mov    rdx,QWORD PTR [rsp+0x228]
  403634:	00 
  403635:	48 8d 42 01          	lea    rax,[rdx+0x1]
  403639:	48 89 c2             	mov    rdx,rax
  40363c:	48 0f af d7          	imul   rdx,rdi
  403640:	48 8d 04 91          	lea    rax,[rcx+rdx*4]
  403644:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
  403649:	48 8b 84 24 28 02 00 	mov    rax,QWORD PTR [rsp+0x228]
  403650:	00 
  403651:	48 03 94 24 08 02 00 	add    rdx,QWORD PTR [rsp+0x208]
  403658:	00 
  403659:	48 83 c0 02          	add    rax,0x2
  40365d:	48 0f af c7          	imul   rax,rdi
  403661:	48 8d 04 81          	lea    rax,[rcx+rax*4]
  403665:	48 89 44 24 30       	mov    QWORD PTR [rsp+0x30],rax
  40366a:	48 8d 04 91          	lea    rax,[rcx+rdx*4]
  40366e:	48 89 44 24 38       	mov    QWORD PTR [rsp+0x38],rax
  403673:	48 8b 84 24 28 02 00 	mov    rax,QWORD PTR [rsp+0x228]
  40367a:	00 
  40367b:	48 03 94 24 08 02 00 	add    rdx,QWORD PTR [rsp+0x208]
  403682:	00 
  403683:	48 83 c0 04          	add    rax,0x4
  403687:	48 0f af c7          	imul   rax,rdi
  40368b:	48 8d 04 81          	lea    rax,[rcx+rax*4]
  40368f:	48 89 44 24 40       	mov    QWORD PTR [rsp+0x40],rax
  403694:	48 8d 04 91          	lea    rax,[rcx+rdx*4]
  403698:	48 89 44 24 48       	mov    QWORD PTR [rsp+0x48],rax
  40369d:	48 8b 84 24 28 02 00 	mov    rax,QWORD PTR [rsp+0x228]
  4036a4:	00 
  4036a5:	48 83 c0 06          	add    rax,0x6
  4036a9:	48 0f af c7          	imul   rax,rdi
  4036ad:	48 8d 3c 81          	lea    rdi,[rcx+rax*4]
  4036b1:	48 8b 84 24 08 02 00 	mov    rax,QWORD PTR [rsp+0x208]
  4036b8:	00 
  4036b9:	48 89 7c 24 50       	mov    QWORD PTR [rsp+0x50],rdi
  4036be:	48 01 d0             	add    rax,rdx
  4036c1:	48 8d 3c 81          	lea    rdi,[rcx+rax*4]
  4036c5:	8b 84 24 a8 01 00 00 	mov    eax,DWORD PTR [rsp+0x1a8]
  4036cc:	48 89 7c 24 58       	mov    QWORD PTR [rsp+0x58],rdi
  4036d1:	8d 04 40             	lea    eax,[rax+rax*2]
  4036d4:	01 c0                	add    eax,eax
  4036d6:	48 98                	cdqe   
  4036d8:	48 8d 3c 85 00 00 00 	lea    rdi,[rax*4+0x0]
  4036df:	00 
  4036e0:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
  4036e4:	48 89 7c 24 68       	mov    QWORD PTR [rsp+0x68],rdi
  4036e9:	ff c8                	dec    eax
  4036eb:	48 8d 04 85 04 00 00 	lea    rax,[rax*4+0x4]
  4036f2:	00 
  4036f3:	48 89 84 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],rax
  4036fa:	00 
  4036fb:	48 8b 44 24 50       	mov    rax,QWORD PTR [rsp+0x50]
  403700:	48 8b 7c 24 58       	mov    rdi,QWORD PTR [rsp+0x58]
  403705:	48 89 84 24 80 01 00 	mov    QWORD PTR [rsp+0x180],rax
  40370c:	00 
  40370d:	48 8b 44 24 48       	mov    rax,QWORD PTR [rsp+0x48]
  403712:	31 c9                	xor    ecx,ecx
  403714:	48 89 84 24 78 01 00 	mov    QWORD PTR [rsp+0x178],rax
  40371b:	00 
  40371c:	48 8b 44 24 40       	mov    rax,QWORD PTR [rsp+0x40]
  403721:	48 89 84 24 70 01 00 	mov    QWORD PTR [rsp+0x170],rax
  403728:	00 
  403729:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
  40372e:	48 89 84 24 68 01 00 	mov    QWORD PTR [rsp+0x168],rax
  403735:	00 
  403736:	48 8b 44 24 30       	mov    rax,QWORD PTR [rsp+0x30]
  40373b:	48 89 84 24 60 01 00 	mov    QWORD PTR [rsp+0x160],rax
  403742:	00 
  403743:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
  403748:	48 89 84 24 58 01 00 	mov    QWORD PTR [rsp+0x158],rax
  40374f:	00 
  403750:	48 8b 44 24 20       	mov    rax,QWORD PTR [rsp+0x20]
  403755:	48 89 84 24 50 01 00 	mov    QWORD PTR [rsp+0x150],rax
  40375c:	00 
  40375d:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
  403762:	48 89 84 24 48 01 00 	mov    QWORD PTR [rsp+0x148],rax
  403769:	00 
  40376a:	48 8b 44 24 10       	mov    rax,QWORD PTR [rsp+0x10]
  40376f:	48 89 84 24 40 01 00 	mov    QWORD PTR [rsp+0x140],rax
  403776:	00 
  403777:	48 8b 44 24 08       	mov    rax,QWORD PTR [rsp+0x8]
  40377c:	48 89 84 24 38 01 00 	mov    QWORD PTR [rsp+0x138],rax
  403783:	00 
  403784:	48 8b 04 24          	mov    rax,QWORD PTR [rsp]
  403788:	48 89 84 24 30 01 00 	mov    QWORD PTR [rsp+0x130],rax
  40378f:	00 
  403790:	48 8b 44 24 f8       	mov    rax,QWORD PTR [rsp-0x8]
  403795:	48 89 84 24 28 01 00 	mov    QWORD PTR [rsp+0x128],rax
  40379c:	00 
  40379d:	48 8b 44 24 f0       	mov    rax,QWORD PTR [rsp-0x10]
  4037a2:	48 89 84 24 20 01 00 	mov    QWORD PTR [rsp+0x120],rax
  4037a9:	00 
  4037aa:	48 8b 44 24 e8       	mov    rax,QWORD PTR [rsp-0x18]
  4037af:	48 89 84 24 18 01 00 	mov    QWORD PTR [rsp+0x118],rax
  4037b6:	00 
  4037b7:	48 8b 44 24 e0       	mov    rax,QWORD PTR [rsp-0x20]
  4037bc:	48 89 84 24 10 01 00 	mov    QWORD PTR [rsp+0x110],rax
  4037c3:	00 
  4037c4:	48 8b 44 24 d8       	mov    rax,QWORD PTR [rsp-0x28]
  4037c9:	48 89 84 24 08 01 00 	mov    QWORD PTR [rsp+0x108],rax
  4037d0:	00 
  4037d1:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  4037d6:	c7 44 24 74 04 00 00 	mov    DWORD PTR [rsp+0x74],0x4
  4037dd:	00 
  4037de:	48 89 84 24 00 01 00 	mov    QWORD PTR [rsp+0x100],rax
  4037e5:	00 
  4037e6:	48 8b 44 24 c8       	mov    rax,QWORD PTR [rsp-0x38]
  4037eb:	48 89 84 24 f8 00 00 	mov    QWORD PTR [rsp+0xf8],rax
  4037f2:	00 
  4037f3:	48 8b 44 24 c0       	mov    rax,QWORD PTR [rsp-0x40]
  4037f8:	48 89 84 24 f0 00 00 	mov    QWORD PTR [rsp+0xf0],rax
  4037ff:	00 
  403800:	48 8b 44 24 b8       	mov    rax,QWORD PTR [rsp-0x48]
  403805:	48 89 84 24 e8 00 00 	mov    QWORD PTR [rsp+0xe8],rax
  40380c:	00 
  40380d:	48 8b 44 24 b0       	mov    rax,QWORD PTR [rsp-0x50]
  403812:	48 89 84 24 e0 00 00 	mov    QWORD PTR [rsp+0xe0],rax
  403819:	00 
  40381a:	48 8b 44 24 a8       	mov    rax,QWORD PTR [rsp-0x58]
  40381f:	48 89 84 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],rax
  403826:	00 
  403827:	48 8b 44 24 60       	mov    rax,QWORD PTR [rsp+0x60]
  40382c:	48 89 84 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],rax
  403833:	00 
  403834:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
  403838:	85 c0                	test   eax,eax
  40383a:	0f 8e 2c 08 00 00    	jle    40406c <channel_nhwc_s1+0xc9c>
  403840:	48 89 8c 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],rcx
  403847:	00 
  403848:	48 8b 8c 24 c0 00 00 	mov    rcx,QWORD PTR [rsp+0xc0]
  40384f:	00 
  403850:	c5 d8 57 e4          	vxorps xmm4,xmm4,xmm4
  403854:	48 89 8c 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],rcx
  40385b:	00 
  40385c:	48 89 b4 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rsi
  403863:	00 
  403864:	48 8b b4 24 b8 00 00 	mov    rsi,QWORD PTR [rsp+0xb8]
  40386b:	00 
  40386c:	31 d2                	xor    edx,edx
  40386e:	31 c0                	xor    eax,eax
  403870:	c5 fc 29 a4 24 08 02 	vmovaps YMMWORD PTR [rsp+0x208],ymm4
  403877:	00 00 
  403879:	c5 fc 29 a4 24 28 02 	vmovaps YMMWORD PTR [rsp+0x228],ymm4
  403880:	00 00 
  403882:	c5 7c 28 ec          	vmovaps ymm13,ymm4
  403886:	c5 fc 28 c4          	vmovaps ymm0,ymm4
  40388a:	c5 7c 28 f4          	vmovaps ymm14,ymm4
  40388e:	c5 fc 28 cc          	vmovaps ymm1,ymm4
  403892:	c5 fc 28 ec          	vmovaps ymm5,ymm4
  403896:	c5 fc 28 d4          	vmovaps ymm2,ymm4
  40389a:	c5 7c 28 fc          	vmovaps ymm15,ymm4
  40389e:	c5 fc 28 dc          	vmovaps ymm3,ymm4
  4038a2:	c5 7c 28 e4          	vmovaps ymm12,ymm4
  4038a6:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  4038ad:	00 00 00 
  4038b0:	c4 62 7d 18 04 06    	vbroadcastss ymm8,DWORD PTR [rsi+rax*1]
  4038b6:	c4 c1 7c 10 3c 16    	vmovups ymm7,YMMWORD PTR [r14+rdx*1]
  4038bc:	c4 c1 7c 10 74 16 20 	vmovups ymm6,YMMWORD PTR [r14+rdx*1+0x20]
  4038c3:	c4 e2 3d b8 e7       	vfmadd231ps ymm4,ymm8,ymm7
  4038c8:	48 8b 8c 24 d8 00 00 	mov    rcx,QWORD PTR [rsp+0xd8]
  4038cf:	00 
  4038d0:	c4 41 7c 28 d0       	vmovaps ymm10,ymm8
  4038d5:	c4 62 1d 98 d6       	vfmadd132ps ymm10,ymm12,ymm6
  4038da:	c4 62 7d 18 24 01    	vbroadcastss ymm12,DWORD PTR [rcx+rax*1]
  4038e0:	48 8b 8c 24 e0 00 00 	mov    rcx,QWORD PTR [rsp+0xe0]
  4038e7:	00 
  4038e8:	c5 7c 28 dc          	vmovaps ymm11,ymm4
  4038ec:	c4 e2 7d 18 24 01    	vbroadcastss ymm4,DWORD PTR [rcx+rax*1]
  4038f2:	48 8b 8c 24 e8 00 00 	mov    rcx,QWORD PTR [rsp+0xe8]
  4038f9:	00 
  4038fa:	c4 e2 5d b8 d7       	vfmadd231ps ymm2,ymm4,ymm7
  4038ff:	c4 62 1d b8 fe       	vfmadd231ps ymm15,ymm12,ymm6
  403904:	c4 e2 5d b8 ee       	vfmadd231ps ymm5,ymm4,ymm6
  403909:	c4 e2 1d b8 df       	vfmadd231ps ymm3,ymm12,ymm7
  40390e:	c5 fc 29 94 24 e8 01 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm2
  403915:	00 00 
  403917:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  40391d:	48 8b 8c 24 f0 00 00 	mov    rcx,QWORD PTR [rsp+0xf0]
  403924:	00 
  403925:	c4 e2 6d b8 cf       	vfmadd231ps ymm1,ymm2,ymm7
  40392a:	c4 62 6d b8 f6       	vfmadd231ps ymm14,ymm2,ymm6
  40392f:	c5 7c 28 c1          	vmovaps ymm8,ymm1
  403933:	c4 e2 7d 18 0c 01    	vbroadcastss ymm1,DWORD PTR [rcx+rax*1]
  403939:	48 8b 8c 24 f8 00 00 	mov    rcx,QWORD PTR [rsp+0xf8]
  403940:	00 
  403941:	c4 e2 75 b8 c7       	vfmadd231ps ymm0,ymm1,ymm7
  403946:	c4 62 75 b8 ee       	vfmadd231ps ymm13,ymm1,ymm6
  40394b:	c4 41 7c 28 ce       	vmovaps ymm9,ymm14
  403950:	c5 fc 29 84 24 c8 01 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm0
  403957:	00 00 
  403959:	c4 e2 7d 18 04 01    	vbroadcastss ymm0,DWORD PTR [rcx+rax*1]
  40395f:	c4 41 7c 28 f5       	vmovaps ymm14,ymm13
  403964:	c4 e2 7d a8 b4 24 08 	vfmadd213ps ymm6,ymm0,YMMWORD PTR [rsp+0x208]
  40396b:	02 00 00 
  40396e:	c4 e2 7d a8 bc 24 28 	vfmadd213ps ymm7,ymm0,YMMWORD PTR [rsp+0x228]
  403975:	02 00 00 
  403978:	c4 41 7c 28 ec       	vmovaps ymm13,ymm12
  40397d:	48 8b 8c 24 00 01 00 	mov    rcx,QWORD PTR [rsp+0x100]
  403984:	00 
  403985:	c5 fc 29 b4 24 08 02 	vmovaps YMMWORD PTR [rsp+0x208],ymm6
  40398c:	00 00 
  40398e:	c4 c1 7c 10 74 10 20 	vmovups ymm6,YMMWORD PTR [r8+rdx*1+0x20]
  403995:	c5 fc 29 bc 24 28 02 	vmovaps YMMWORD PTR [rsp+0x228],ymm7
  40399c:	00 00 
  40399e:	c4 62 75 b8 ce       	vfmadd231ps ymm9,ymm1,ymm6
  4039a3:	c4 c1 7c 10 3c 10    	vmovups ymm7,YMMWORD PTR [r8+rdx*1]
  4039a9:	c4 62 2d 98 ee       	vfmadd132ps ymm13,ymm10,ymm6
  4039ae:	c4 e2 6d b8 ee       	vfmadd231ps ymm5,ymm2,ymm6
  4039b3:	c4 62 75 b8 c7       	vfmadd231ps ymm8,ymm1,ymm7
  4039b8:	c4 62 1d b8 df       	vfmadd231ps ymm11,ymm12,ymm7
  4039bd:	c5 7c 29 8c 24 88 01 	vmovaps YMMWORD PTR [rsp+0x188],ymm9
  4039c4:	00 00 
  4039c6:	c5 7c 28 8c 24 c8 01 	vmovaps ymm9,YMMWORD PTR [rsp+0x1c8]
  4039cd:	00 00 
  4039cf:	c5 7c 29 ac 24 a8 01 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm13
  4039d6:	00 00 
  4039d8:	c5 7c 28 a4 24 e8 01 	vmovaps ymm12,YMMWORD PTR [rsp+0x1e8]
  4039df:	00 00 
  4039e1:	c5 fc 29 ac 24 e8 01 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm5
  4039e8:	00 00 
  4039ea:	c4 e2 7d 18 2c 01    	vbroadcastss ymm5,DWORD PTR [rcx+rax*1]
  4039f0:	c4 62 7d b8 cf       	vfmadd231ps ymm9,ymm0,ymm7
  4039f5:	c4 62 7d b8 f6       	vfmadd231ps ymm14,ymm0,ymm6
  4039fa:	c5 7c 28 d3          	vmovaps ymm10,ymm3
  4039fe:	c4 62 5d b8 fe       	vfmadd231ps ymm15,ymm4,ymm6
  403a03:	c4 c1 7c 10 1c 12    	vmovups ymm3,YMMWORD PTR [r10+rdx*1]
  403a09:	c4 62 5d b8 d7       	vfmadd231ps ymm10,ymm4,ymm7
  403a0e:	c4 41 7c 28 e8       	vmovaps ymm13,ymm8
  403a13:	c4 41 7c 10 44 12 20 	vmovups ymm8,YMMWORD PTR [r10+rdx*1+0x20]
  403a1a:	c4 62 6d b8 e7       	vfmadd231ps ymm12,ymm2,ymm7
  403a1f:	c4 e2 55 a8 b4 24 08 	vfmadd213ps ymm6,ymm5,YMMWORD PTR [rsp+0x208]
  403a26:	02 00 00 
  403a29:	c4 e2 55 a8 bc 24 28 	vfmadd213ps ymm7,ymm5,YMMWORD PTR [rsp+0x228]
  403a30:	02 00 00 
  403a33:	c4 62 5d b8 db       	vfmadd231ps ymm11,ymm4,ymm3
  403a38:	c4 e2 3d a8 a4 24 a8 	vfmadd213ps ymm4,ymm8,YMMWORD PTR [rsp+0x1a8]
  403a3f:	01 00 00 
  403a42:	48 8b 8c 24 08 01 00 	mov    rcx,QWORD PTR [rsp+0x108]
  403a49:	00 
  403a4a:	c4 62 55 b8 cb       	vfmadd231ps ymm9,ymm5,ymm3
  403a4f:	c4 42 55 b8 f0       	vfmadd231ps ymm14,ymm5,ymm8
  403a54:	c4 e2 7d 18 2c 01    	vbroadcastss ymm5,DWORD PTR [rcx+rax*1]
  403a5a:	48 8b 8c 24 10 01 00 	mov    rcx,QWORD PTR [rsp+0x110]
  403a61:	00 
  403a62:	c4 62 6d b8 d3       	vfmadd231ps ymm10,ymm2,ymm3
  403a67:	c4 c2 05 98 d0       	vfmadd132ps ymm2,ymm15,ymm8
  403a6c:	c4 c2 55 b8 f0       	vfmadd231ps ymm6,ymm5,ymm8
  403a71:	c4 62 7d 18 3c 01    	vbroadcastss ymm15,DWORD PTR [rcx+rax*1]
  403a77:	c4 62 75 b8 e3       	vfmadd231ps ymm12,ymm1,ymm3
  403a7c:	c4 62 7d b8 eb       	vfmadd231ps ymm13,ymm0,ymm3
  403a81:	48 8b 8c 24 18 01 00 	mov    rcx,QWORD PTR [rsp+0x118]
  403a88:	00 
  403a89:	c4 e2 45 98 dd       	vfmadd132ps ymm3,ymm7,ymm5
  403a8e:	c4 c1 7c 10 3c 13    	vmovups ymm7,YMMWORD PTR [r11+rdx*1]
  403a94:	c4 c1 7c 10 6c 13 20 	vmovups ymm5,YMMWORD PTR [r11+rdx*1+0x20]
  403a9b:	c4 62 05 b8 df       	vfmadd231ps ymm11,ymm15,ymm7
  403aa0:	c4 62 5d 98 fd       	vfmadd132ps ymm15,ymm4,ymm5
  403aa5:	c4 e2 7d 18 24 01    	vbroadcastss ymm4,DWORD PTR [rcx+rax*1]
  403aab:	c4 e2 3d a8 8c 24 e8 	vfmadd213ps ymm1,ymm8,YMMWORD PTR [rsp+0x1e8]
  403ab2:	01 00 00 
  403ab5:	c4 e2 5d b8 d5       	vfmadd231ps ymm2,ymm4,ymm5
  403aba:	c4 62 5d b8 d7       	vfmadd231ps ymm10,ymm4,ymm7
  403abf:	48 8b 8c 24 20 01 00 	mov    rcx,QWORD PTR [rsp+0x120]
  403ac6:	00 
  403ac7:	c4 e2 3d a8 84 24 88 	vfmadd213ps ymm0,ymm8,YMMWORD PTR [rsp+0x188]
  403ace:	01 00 00 
  403ad1:	c5 fc 29 94 24 28 02 	vmovaps YMMWORD PTR [rsp+0x228],ymm2
  403ad8:	00 00 
  403ada:	c4 41 7c 28 c2       	vmovaps ymm8,ymm10
  403adf:	c4 62 7d 18 14 01    	vbroadcastss ymm10,DWORD PTR [rcx+rax*1]
  403ae5:	48 8b 8c 24 28 01 00 	mov    rcx,QWORD PTR [rsp+0x128]
  403aec:	00 
  403aed:	c4 e2 2d b8 cd       	vfmadd231ps ymm1,ymm10,ymm5
  403af2:	c4 62 2d b8 e7       	vfmadd231ps ymm12,ymm10,ymm7
  403af7:	c5 fc 29 8c 24 08 02 	vmovaps YMMWORD PTR [rsp+0x208],ymm1
  403afe:	00 00 
  403b00:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  403b06:	48 8b 8c 24 30 01 00 	mov    rcx,QWORD PTR [rsp+0x130]
  403b0d:	00 
  403b0e:	c4 e2 6d b8 c5       	vfmadd231ps ymm0,ymm2,ymm5
  403b13:	c4 62 6d b8 ef       	vfmadd231ps ymm13,ymm2,ymm7
  403b18:	c5 fc 29 84 24 e8 01 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm0
  403b1f:	00 00 
  403b21:	c4 e2 7d 18 0c 01    	vbroadcastss ymm1,DWORD PTR [rcx+rax*1]
  403b27:	48 8b 8c 24 38 01 00 	mov    rcx,QWORD PTR [rsp+0x138]
  403b2e:	00 
  403b2f:	c4 62 75 b8 cf       	vfmadd231ps ymm9,ymm1,ymm7
  403b34:	c4 e2 7d 18 04 01    	vbroadcastss ymm0,DWORD PTR [rcx+rax*1]
  403b3a:	c4 62 75 b8 f5       	vfmadd231ps ymm14,ymm1,ymm5
  403b3f:	c4 e2 65 98 f8       	vfmadd132ps ymm7,ymm3,ymm0
  403b44:	c5 fc 10 1c 13       	vmovups ymm3,YMMWORD PTR [rbx+rdx*1]
  403b49:	c4 e2 4d 98 e8       	vfmadd132ps ymm5,ymm6,ymm0
  403b4e:	c4 62 5d b8 db       	vfmadd231ps ymm11,ymm4,ymm3
  403b53:	c5 fc 10 74 13 20    	vmovups ymm6,YMMWORD PTR [rbx+rdx*1+0x20]
  403b59:	c4 62 7d b8 cb       	vfmadd231ps ymm9,ymm0,ymm3
  403b5e:	c4 e2 05 98 e6       	vfmadd132ps ymm4,ymm15,ymm6
  403b63:	c4 41 7c 28 f8       	vmovaps ymm15,ymm8
  403b68:	c5 7c 29 9c 24 c8 01 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm11
  403b6f:	00 00 
  403b71:	c5 7c 28 9c 24 28 02 	vmovaps ymm11,YMMWORD PTR [rsp+0x228]
  403b78:	00 00 
  403b7a:	c5 7c 28 84 24 e8 01 	vmovaps ymm8,YMMWORD PTR [rsp+0x1e8]
  403b81:	00 00 
  403b83:	c4 62 2d b8 de       	vfmadd231ps ymm11,ymm10,ymm6
  403b88:	c5 fc 29 a4 24 a8 01 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm4
  403b8f:	00 00 
  403b91:	c5 fc 28 a4 24 08 02 	vmovaps ymm4,YMMWORD PTR [rsp+0x208]
  403b98:	00 00 
  403b9a:	c4 62 75 b8 c6       	vfmadd231ps ymm8,ymm1,ymm6
  403b9f:	c4 e2 6d b8 e6       	vfmadd231ps ymm4,ymm2,ymm6
  403ba4:	c5 7c 29 9c 24 28 02 	vmovaps YMMWORD PTR [rsp+0x228],ymm11
  403bab:	00 00 
  403bad:	c4 41 7c 28 d9       	vmovaps ymm11,ymm9
  403bb2:	c4 41 7c 28 ce       	vmovaps ymm9,ymm14
  403bb7:	c4 62 7d b8 ce       	vfmadd231ps ymm9,ymm0,ymm6
  403bbc:	c5 fc 29 a4 24 08 02 	vmovaps YMMWORD PTR [rsp+0x208],ymm4
  403bc3:	00 00 
  403bc5:	c5 7c 29 84 24 e8 01 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm8
  403bcc:	00 00 
  403bce:	48 8b 8c 24 40 01 00 	mov    rcx,QWORD PTR [rsp+0x140]
  403bd5:	00 
  403bd6:	c4 62 6d b8 e3       	vfmadd231ps ymm12,ymm2,ymm3
  403bdb:	c4 41 7c 28 c1       	vmovaps ymm8,ymm9
  403be0:	c4 62 7d 18 0c 01    	vbroadcastss ymm9,DWORD PTR [rcx+rax*1]
  403be6:	c4 62 2d b8 fb       	vfmadd231ps ymm15,ymm10,ymm3
  403beb:	c4 62 75 b8 eb       	vfmadd231ps ymm13,ymm1,ymm3
  403bf0:	c4 c2 55 98 f1       	vfmadd132ps ymm6,ymm5,ymm9
  403bf5:	c4 c2 45 98 d9       	vfmadd132ps ymm3,ymm7,ymm9
  403bfa:	c4 c1 7c 10 6c 14 20 	vmovups ymm5,YMMWORD PTR [r12+rdx*1+0x20]
  403c01:	c4 c1 7c 10 3c 14    	vmovups ymm7,YMMWORD PTR [r12+rdx*1]
  403c07:	c5 fc 28 a4 24 c8 01 	vmovaps ymm4,YMMWORD PTR [rsp+0x1c8]
  403c0e:	00 00 
  403c10:	48 8b 8c 24 48 01 00 	mov    rcx,QWORD PTR [rsp+0x148]
  403c17:	00 
  403c18:	c4 e2 2d b8 e7       	vfmadd231ps ymm4,ymm10,ymm7
  403c1d:	c4 62 55 a8 94 24 a8 	vfmadd213ps ymm10,ymm5,YMMWORD PTR [rsp+0x1a8]
  403c24:	01 00 00 
  403c27:	c4 62 35 b8 df       	vfmadd231ps ymm11,ymm9,ymm7
  403c2c:	c4 41 7c 28 f4       	vmovaps ymm14,ymm12
  403c31:	c4 62 3d 98 cd       	vfmadd132ps ymm9,ymm8,ymm5
  403c36:	c5 7c 28 a4 24 08 02 	vmovaps ymm12,YMMWORD PTR [rsp+0x208]
  403c3d:	00 00 
  403c3f:	c4 62 7d 18 04 01    	vbroadcastss ymm8,DWORD PTR [rcx+rax*1]
  403c45:	48 8b 8c 24 50 01 00 	mov    rcx,QWORD PTR [rsp+0x150]
  403c4c:	00 
  403c4d:	c4 e2 3d b8 f5       	vfmadd231ps ymm6,ymm8,ymm5
  403c52:	c4 62 6d b8 ff       	vfmadd231ps ymm15,ymm2,ymm7
  403c57:	c4 62 75 b8 f7       	vfmadd231ps ymm14,ymm1,ymm7
  403c5c:	c4 62 75 b8 e5       	vfmadd231ps ymm12,ymm1,ymm5
  403c61:	c4 62 7d b8 ef       	vfmadd231ps ymm13,ymm0,ymm7
  403c66:	c4 e2 7d 18 0c 01    	vbroadcastss ymm1,DWORD PTR [rcx+rax*1]
  403c6c:	c4 c2 65 98 f8       	vfmadd132ps ymm7,ymm3,ymm8
  403c71:	c4 41 7c 10 44 15 20 	vmovups ymm8,YMMWORD PTR [r13+rdx*1+0x20]
  403c78:	c4 c1 7c 10 5c 15 00 	vmovups ymm3,YMMWORD PTR [r13+rdx*1+0x0]
  403c7f:	c4 e2 55 a8 94 24 28 	vfmadd213ps ymm2,ymm5,YMMWORD PTR [rsp+0x228]
  403c86:	02 00 00 
  403c89:	c4 e2 75 b8 e3       	vfmadd231ps ymm4,ymm1,ymm3
  403c8e:	c4 c2 2d 98 c8       	vfmadd132ps ymm1,ymm10,ymm8
  403c93:	48 8b 8c 24 58 01 00 	mov    rcx,QWORD PTR [rsp+0x158]
  403c9a:	00 
  403c9b:	c4 e2 55 a8 84 24 e8 	vfmadd213ps ymm0,ymm5,YMMWORD PTR [rsp+0x1e8]
  403ca2:	01 00 00 
  403ca5:	c5 fc 29 8c 24 28 02 	vmovaps YMMWORD PTR [rsp+0x228],ymm1
  403cac:	00 00 
  403cae:	c4 62 7d 18 14 01    	vbroadcastss ymm10,DWORD PTR [rcx+rax*1]
  403cb4:	48 8b 8c 24 60 01 00 	mov    rcx,QWORD PTR [rsp+0x160]
  403cbb:	00 
  403cbc:	c4 c2 2d b8 d0       	vfmadd231ps ymm2,ymm10,ymm8
  403cc1:	c4 62 2d b8 fb       	vfmadd231ps ymm15,ymm10,ymm3
  403cc6:	c5 fc 29 94 24 08 02 	vmovaps YMMWORD PTR [rsp+0x208],ymm2
  403ccd:	00 00 
  403ccf:	c4 e2 7d 18 0c 01    	vbroadcastss ymm1,DWORD PTR [rcx+rax*1]
  403cd5:	48 8b 8c 24 68 01 00 	mov    rcx,QWORD PTR [rsp+0x168]
  403cdc:	00 
  403cdd:	c4 62 75 b8 f3       	vfmadd231ps ymm14,ymm1,ymm3
  403ce2:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  403ce8:	48 8b 8c 24 70 01 00 	mov    rcx,QWORD PTR [rsp+0x170]
  403cef:	00 
  403cf0:	c4 c2 6d b8 c0       	vfmadd231ps ymm0,ymm2,ymm8
  403cf5:	c4 62 6d b8 eb       	vfmadd231ps ymm13,ymm2,ymm3
  403cfa:	c4 42 75 b8 e0       	vfmadd231ps ymm12,ymm1,ymm8
  403cff:	c5 fc 29 84 24 e8 01 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm0
  403d06:	00 00 
  403d08:	c4 e2 7d 18 2c 01    	vbroadcastss ymm5,DWORD PTR [rcx+rax*1]
  403d0e:	48 8b 8c 24 78 01 00 	mov    rcx,QWORD PTR [rsp+0x178]
  403d15:	00 
  403d16:	c4 62 55 b8 db       	vfmadd231ps ymm11,ymm5,ymm3
  403d1b:	c4 e2 7d 18 04 01    	vbroadcastss ymm0,DWORD PTR [rcx+rax*1]
  403d21:	c4 42 55 b8 c8       	vfmadd231ps ymm9,ymm5,ymm8
  403d26:	c4 e2 45 98 d8       	vfmadd132ps ymm3,ymm7,ymm0
  403d2b:	c5 7c 29 c7          	vmovaps ymm7,ymm8
  403d2f:	c4 e2 4d 98 f8       	vfmadd132ps ymm7,ymm6,ymm0
  403d34:	c4 c1 7c 10 74 17 20 	vmovups ymm6,YMMWORD PTR [r15+rdx*1+0x20]
  403d3b:	c4 62 6d b8 e6       	vfmadd231ps ymm12,ymm2,ymm6
  403d40:	c4 62 7d b8 ce       	vfmadd231ps ymm9,ymm0,ymm6
  403d45:	c5 fc 29 bc 24 c8 01 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm7
  403d4c:	00 00 
  403d4e:	c4 c1 7c 10 3c 17    	vmovups ymm7,YMMWORD PTR [r15+rdx*1]
  403d54:	c4 e2 2d b8 e7       	vfmadd231ps ymm4,ymm10,ymm7
  403d59:	c4 62 4d a8 94 24 28 	vfmadd213ps ymm10,ymm6,YMMWORD PTR [rsp+0x228]
  403d60:	02 00 00 
  403d63:	c4 62 75 b8 ff       	vfmadd231ps ymm15,ymm1,ymm7
  403d68:	c4 62 55 b8 ef       	vfmadd231ps ymm13,ymm5,ymm7
  403d6d:	c4 62 6d b8 f7       	vfmadd231ps ymm14,ymm2,ymm7
  403d72:	c4 62 7d b8 df       	vfmadd231ps ymm11,ymm0,ymm7
  403d77:	c5 7c 29 94 24 28 02 	vmovaps YMMWORD PTR [rsp+0x228],ymm10
  403d7e:	00 00 
  403d80:	c5 7c 29 a4 24 a8 01 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm12
  403d87:	00 00 
  403d89:	c5 7c 28 94 24 08 02 	vmovaps ymm10,YMMWORD PTR [rsp+0x208]
  403d90:	00 00 
  403d92:	c5 7c 28 a4 24 e8 01 	vmovaps ymm12,YMMWORD PTR [rsp+0x1e8]
  403d99:	00 00 
  403d9b:	c4 62 75 b8 d6       	vfmadd231ps ymm10,ymm1,ymm6
  403da0:	c4 62 55 b8 e6       	vfmadd231ps ymm12,ymm5,ymm6
  403da5:	48 8b 8c 24 80 01 00 	mov    rcx,QWORD PTR [rsp+0x180]
  403dac:	00 
  403dad:	c5 7c 29 8c 24 88 01 	vmovaps YMMWORD PTR [rsp+0x188],ymm9
  403db4:	00 00 
  403db6:	c4 41 7c 10 4c 11 20 	vmovups ymm9,YMMWORD PTR [r9+rdx*1+0x20]
  403dbd:	c5 7c 29 94 24 08 02 	vmovaps YMMWORD PTR [rsp+0x208],ymm10
  403dc4:	00 00 
  403dc6:	c5 7c 29 a4 24 e8 01 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm12
  403dcd:	00 00 
  403dcf:	c4 62 7d 18 04 01    	vbroadcastss ymm8,DWORD PTR [rcx+rax*1]
  403dd5:	c4 41 7c 10 14 11    	vmovups ymm10,YMMWORD PTR [r9+rdx*1]
  403ddb:	c4 c2 65 98 f8       	vfmadd132ps ymm7,ymm3,ymm8
  403de0:	c5 fc 28 9c 24 28 02 	vmovaps ymm3,YMMWORD PTR [rsp+0x228]
  403de7:	00 00 
  403de9:	c4 e2 3d a8 b4 24 c8 	vfmadd213ps ymm6,ymm8,YMMWORD PTR [rsp+0x1c8]
  403df0:	01 00 00 
  403df3:	c4 c2 75 b8 d9       	vfmadd231ps ymm3,ymm1,ymm9
  403df8:	c4 c2 75 b8 e2       	vfmadd231ps ymm4,ymm1,ymm10
  403dfd:	c5 7c 29 e9          	vmovaps ymm1,ymm13
  403e01:	c5 7c 28 ac 24 88 01 	vmovaps ymm13,YMMWORD PTR [rsp+0x188]
  403e08:	00 00 
  403e0a:	c4 c2 7d b8 ca       	vfmadd231ps ymm1,ymm0,ymm10
  403e0f:	c5 7c 28 e3          	vmovaps ymm12,ymm3
  403e13:	c5 7c 29 fb          	vmovaps ymm3,ymm15
  403e17:	c5 7c 28 bc 24 08 02 	vmovaps ymm15,YMMWORD PTR [rsp+0x208]
  403e1e:	00 00 
  403e20:	c4 c2 6d b8 da       	vfmadd231ps ymm3,ymm2,ymm10
  403e25:	c4 42 6d b8 f9       	vfmadd231ps ymm15,ymm2,ymm9
  403e2a:	c5 7c 29 f2          	vmovaps ymm2,ymm14
  403e2e:	c5 7c 28 b4 24 e8 01 	vmovaps ymm14,YMMWORD PTR [rsp+0x1e8]
  403e35:	00 00 
  403e37:	c4 42 3d b8 e9       	vfmadd231ps ymm13,ymm8,ymm9
  403e3c:	c4 42 7d b8 f1       	vfmadd231ps ymm14,ymm0,ymm9
  403e41:	c5 7c 29 d8          	vmovaps ymm0,ymm11
  403e45:	c4 c2 3d b8 c2       	vfmadd231ps ymm0,ymm8,ymm10
  403e4a:	c4 62 7d 18 04 07    	vbroadcastss ymm8,DWORD PTR [rdi+rax*1]
  403e50:	c4 c2 55 b8 d2       	vfmadd231ps ymm2,ymm5,ymm10
  403e55:	c4 42 45 98 d0       	vfmadd132ps ymm10,ymm7,ymm8
  403e5a:	c4 42 4d 98 c1       	vfmadd132ps ymm8,ymm6,ymm9
  403e5f:	48 83 c0 04          	add    rax,0x4
  403e63:	c4 e2 35 a8 ac 24 a8 	vfmadd213ps ymm5,ymm9,YMMWORD PTR [rsp+0x1a8]
  403e6a:	01 00 00 
  403e6d:	48 03 94 24 d0 00 00 	add    rdx,QWORD PTR [rsp+0xd0]
  403e74:	00 
  403e75:	c5 7c 29 94 24 28 02 	vmovaps YMMWORD PTR [rsp+0x228],ymm10
  403e7c:	00 00 
  403e7e:	c5 7c 29 84 24 08 02 	vmovaps YMMWORD PTR [rsp+0x208],ymm8
  403e85:	00 00 
  403e87:	48 39 84 24 c8 00 00 	cmp    QWORD PTR [rsp+0xc8],rax
  403e8e:	00 
  403e8f:	0f 85 1b fa ff ff    	jne    4038b0 <channel_nhwc_s1+0x4e0>
  403e95:	48 8b 8c 24 a8 00 00 	mov    rcx,QWORD PTR [rsp+0xa8]
  403e9c:	00 
  403e9d:	48 8b b4 24 a0 00 00 	mov    rsi,QWORD PTR [rsp+0xa0]
  403ea4:	00 
  403ea5:	48 8b 84 24 b0 00 00 	mov    rax,QWORD PTR [rsp+0xb0]
  403eac:	00 
  403ead:	48 01 b4 24 b8 00 00 	add    QWORD PTR [rsp+0xb8],rsi
  403eb4:	00 
  403eb5:	c5 fc 11 24 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm4
  403eba:	c5 7c 11 64 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm12
  403ec0:	48 8b 84 24 90 00 00 	mov    rax,QWORD PTR [rsp+0x90]
  403ec7:	00 
  403ec8:	c5 fc 28 a4 24 28 02 	vmovaps ymm4,YMMWORD PTR [rsp+0x228]
  403ecf:	00 00 
  403ed1:	c5 fc 11 1c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm3
  403ed6:	c5 7c 11 7c 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm15
  403edc:	48 8b 84 24 98 00 00 	mov    rax,QWORD PTR [rsp+0x98]
  403ee3:	00 
  403ee4:	48 01 b4 24 c0 00 00 	add    QWORD PTR [rsp+0xc0],rsi
  403eeb:	00 
  403eec:	c5 fc 11 14 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm2
  403ef1:	c5 fc 11 6c 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm5
  403ef7:	48 8b 44 24 78       	mov    rax,QWORD PTR [rsp+0x78]
  403efc:	48 01 b4 24 e0 00 00 	add    QWORD PTR [rsp+0xe0],rsi
  403f03:	00 
  403f04:	c5 fc 11 0c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm1
  403f09:	c5 7c 11 74 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm14
  403f0f:	48 8b 84 24 80 00 00 	mov    rax,QWORD PTR [rsp+0x80]
  403f16:	00 
  403f17:	48 01 b4 24 e8 00 00 	add    QWORD PTR [rsp+0xe8],rsi
  403f1e:	00 
  403f1f:	c5 fc 11 04 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm0
  403f24:	c5 7c 11 6c 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm13
  403f2a:	48 8b 84 24 88 00 00 	mov    rax,QWORD PTR [rsp+0x88]
  403f31:	00 
  403f32:	48 01 b4 24 f0 00 00 	add    QWORD PTR [rsp+0xf0],rsi
  403f39:	00 
  403f3a:	c5 fc 11 24 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm4
  403f3f:	c5 fc 28 a4 24 08 02 	vmovaps ymm4,YMMWORD PTR [rsp+0x208]
  403f46:	00 00 
  403f48:	48 01 b4 24 f8 00 00 	add    QWORD PTR [rsp+0xf8],rsi
  403f4f:	00 
  403f50:	c5 fc 11 64 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm4
  403f56:	48 01 f7             	add    rdi,rsi
  403f59:	48 01 b4 24 00 01 00 	add    QWORD PTR [rsp+0x100],rsi
  403f60:	00 
  403f61:	48 01 b4 24 08 01 00 	add    QWORD PTR [rsp+0x108],rsi
  403f68:	00 
  403f69:	48 01 b4 24 10 01 00 	add    QWORD PTR [rsp+0x110],rsi
  403f70:	00 
  403f71:	48 01 b4 24 18 01 00 	add    QWORD PTR [rsp+0x118],rsi
  403f78:	00 
  403f79:	48 01 b4 24 20 01 00 	add    QWORD PTR [rsp+0x120],rsi
  403f80:	00 
  403f81:	48 01 b4 24 28 01 00 	add    QWORD PTR [rsp+0x128],rsi
  403f88:	00 
  403f89:	48 01 b4 24 30 01 00 	add    QWORD PTR [rsp+0x130],rsi
  403f90:	00 
  403f91:	48 01 b4 24 38 01 00 	add    QWORD PTR [rsp+0x138],rsi
  403f98:	00 
  403f99:	48 01 b4 24 40 01 00 	add    QWORD PTR [rsp+0x140],rsi
  403fa0:	00 
  403fa1:	48 01 b4 24 48 01 00 	add    QWORD PTR [rsp+0x148],rsi
  403fa8:	00 
  403fa9:	48 01 b4 24 50 01 00 	add    QWORD PTR [rsp+0x150],rsi
  403fb0:	00 
  403fb1:	48 01 b4 24 58 01 00 	add    QWORD PTR [rsp+0x158],rsi
  403fb8:	00 
  403fb9:	48 01 b4 24 60 01 00 	add    QWORD PTR [rsp+0x160],rsi
  403fc0:	00 
  403fc1:	48 01 b4 24 68 01 00 	add    QWORD PTR [rsp+0x168],rsi
  403fc8:	00 
  403fc9:	48 01 b4 24 70 01 00 	add    QWORD PTR [rsp+0x170],rsi
  403fd0:	00 
  403fd1:	48 01 b4 24 78 01 00 	add    QWORD PTR [rsp+0x178],rsi
  403fd8:	00 
  403fd9:	48 01 b4 24 80 01 00 	add    QWORD PTR [rsp+0x180],rsi
  403fe0:	00 
  403fe1:	48 03 4c 24 68       	add    rcx,QWORD PTR [rsp+0x68]
  403fe6:	ff 4c 24 74          	dec    DWORD PTR [rsp+0x74]
  403fea:	0f 85 44 f8 ff ff    	jne    403834 <channel_nhwc_s1+0x464>
  403ff0:	48 83 84 24 b0 00 00 	add    QWORD PTR [rsp+0xb0],0x40
  403ff7:	00 40 
  403ff9:	48 83 84 24 90 00 00 	add    QWORD PTR [rsp+0x90],0x40
  404000:	00 40 
  404002:	48 83 84 24 98 00 00 	add    QWORD PTR [rsp+0x98],0x40
  404009:	00 40 
  40400b:	48 83 44 24 78 40    	add    QWORD PTR [rsp+0x78],0x40
  404011:	48 8b 84 24 b0 00 00 	mov    rax,QWORD PTR [rsp+0xb0]
  404018:	00 
  404019:	48 83 84 24 80 00 00 	add    QWORD PTR [rsp+0x80],0x40
  404020:	00 40 
  404022:	48 83 84 24 88 00 00 	add    QWORD PTR [rsp+0x88],0x40
  404029:	00 40 
  40402b:	49 83 c6 40          	add    r14,0x40
  40402f:	49 83 c0 40          	add    r8,0x40
  404033:	49 83 c2 40          	add    r10,0x40
  404037:	49 83 c3 40          	add    r11,0x40
  40403b:	48 83 c3 40          	add    rbx,0x40
  40403f:	49 83 c4 40          	add    r12,0x40
  404043:	49 83 c5 40          	add    r13,0x40
  404047:	49 83 c7 40          	add    r15,0x40
  40404b:	49 83 c1 40          	add    r9,0x40
  40404f:	48 3b 44 24 a0       	cmp    rax,QWORD PTR [rsp-0x60]
  404054:	0f 85 a1 f6 ff ff    	jne    4036fb <channel_nhwc_s1+0x32b>
  40405a:	c5 f8 77             	vzeroupper 
  40405d:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  404061:	5b                   	pop    rbx
  404062:	41 5c                	pop    r12
  404064:	41 5d                	pop    r13
  404066:	41 5e                	pop    r14
  404068:	41 5f                	pop    r15
  40406a:	5d                   	pop    rbp
  40406b:	c3                   	ret    
  40406c:	c5 d8 57 e4          	vxorps xmm4,xmm4,xmm4
  404070:	c5 fc 29 a4 24 08 02 	vmovaps YMMWORD PTR [rsp+0x208],ymm4
  404077:	00 00 
  404079:	c5 fc 29 a4 24 28 02 	vmovaps YMMWORD PTR [rsp+0x228],ymm4
  404080:	00 00 
  404082:	c5 7c 28 ec          	vmovaps ymm13,ymm4
  404086:	c5 fc 28 c4          	vmovaps ymm0,ymm4
  40408a:	c5 7c 28 f4          	vmovaps ymm14,ymm4
  40408e:	c5 fc 28 cc          	vmovaps ymm1,ymm4
  404092:	c5 fc 28 ec          	vmovaps ymm5,ymm4
  404096:	c5 fc 28 d4          	vmovaps ymm2,ymm4
  40409a:	c5 7c 28 fc          	vmovaps ymm15,ymm4
  40409e:	c5 fc 28 dc          	vmovaps ymm3,ymm4
  4040a2:	c5 7c 28 e4          	vmovaps ymm12,ymm4
  4040a6:	e9 fa fd ff ff       	jmp    403ea5 <channel_nhwc_s1+0xad5>
  4040ab:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]

00000000004040b0 <channel_nhwc_s2>:
  4040b0:	55                   	push   rbp
  4040b1:	48 89 e5             	mov    rbp,rsp
  4040b4:	41 57                	push   r15
  4040b6:	41 56                	push   r14
  4040b8:	41 55                	push   r13
  4040ba:	41 54                	push   r12
  4040bc:	53                   	push   rbx
  4040bd:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  4040c1:	48 81 ec 88 03 00 00 	sub    rsp,0x388
  4040c8:	48 89 bc 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],rdi
  4040cf:	00 
  4040d0:	45 85 c0             	test   r8d,r8d
  4040d3:	0f 8e a4 0f 00 00    	jle    40507d <channel_nhwc_s2+0xfcd>
  4040d9:	89 8c 24 d8 00 00 00 	mov    DWORD PTR [rsp+0xd8],ecx
  4040e0:	48 63 c9             	movsxd rcx,ecx
  4040e3:	44 89 c3             	mov    ebx,r8d
  4040e6:	4c 8d 34 8d 00 00 00 	lea    r14,[rcx*4+0x0]
  4040ed:	00 
  4040ee:	49 89 f5             	mov    r13,rsi
  4040f1:	4c 63 d3             	movsxd r10,ebx
  4040f4:	4c 89 f6             	mov    rsi,r14
  4040f7:	49 0f af f2          	imul   rsi,r10
  4040fb:	4d 89 d4             	mov    r12,r10
  4040fe:	4c 0f af e1          	imul   r12,rcx
  404102:	49 89 d0             	mov    r8,rdx
  404105:	4c 8d 1c cd 00 00 00 	lea    r11,[rcx*8+0x0]
  40410c:	00 
  40410d:	4c 89 9c 24 68 03 00 	mov    QWORD PTR [rsp+0x368],r11
  404114:	00 
  404115:	89 9c 24 28 03 00 00 	mov    DWORD PTR [rsp+0x328],ebx
  40411c:	4e 8d 1c 95 00 00 00 	lea    r11,[r10*4+0x0]
  404123:	00 
  404124:	4c 89 c3             	mov    rbx,r8
  404127:	4c 01 db             	add    rbx,r11
  40412a:	49 8d 44 35 00       	lea    rax,[r13+rsi*1+0x0]
  40412f:	48 89 9c 24 00 01 00 	mov    QWORD PTR [rsp+0x100],rbx
  404136:	00 
  404137:	48 89 84 24 08 03 00 	mov    QWORD PTR [rsp+0x308],rax
  40413e:	00 
  40413f:	4c 01 db             	add    rbx,r11
  404142:	4c 89 e0             	mov    rax,r12
  404145:	4c 63 7d 10          	movsxd r15,DWORD PTR [rbp+0x10]
  404149:	48 89 94 24 08 01 00 	mov    QWORD PTR [rsp+0x108],rdx
  404150:	00 
  404151:	48 89 9c 24 f8 00 00 	mov    QWORD PTR [rsp+0xf8],rbx
  404158:	00 
  404159:	4b 8d 14 64          	lea    rdx,[r12+r12*2]
  40415d:	4c 01 db             	add    rbx,r11
  404160:	4d 8d 64 b5 00       	lea    r12,[r13+rsi*4+0x0]
  404165:	48 8d 34 80          	lea    rsi,[rax+rax*4]
  404169:	48 6b c0 1c          	imul   rax,rax,0x1c
  40416d:	48 89 9c 24 f0 00 00 	mov    QWORD PTR [rsp+0xf0],rbx
  404174:	00 
  404175:	4c 01 db             	add    rbx,r11
  404178:	4b 8d 3c 3f          	lea    rdi,[r15+r15*1]
  40417c:	4c 8d 0c 09          	lea    r9,[rcx+rcx*1]
  404180:	4c 89 bc 24 e8 02 00 	mov    QWORD PTR [rsp+0x2e8],r15
  404187:	00 
  404188:	4c 89 9c 24 38 01 00 	mov    QWORD PTR [rsp+0x138],r11
  40418f:	00 
  404190:	48 89 9c 24 e8 00 00 	mov    QWORD PTR [rsp+0xe8],rbx
  404197:	00 
  404198:	4d 8d 7c d5 00       	lea    r15,[r13+rdx*8+0x0]
  40419d:	4c 01 db             	add    rbx,r11
  4041a0:	4d 8d 5c 95 00       	lea    r11,[r13+rdx*4+0x0]
  4041a5:	8b 94 24 28 03 00 00 	mov    edx,DWORD PTR [rsp+0x328]
  4041ac:	4c 01 e8             	add    rax,r13
  4041af:	48 89 9c 24 e0 00 00 	mov    QWORD PTR [rsp+0xe0],rbx
  4041b6:	00 
  4041b7:	4c 89 cb             	mov    rbx,r9
  4041ba:	49 0f af da          	imul   rbx,r10
  4041be:	48 89 84 24 a8 02 00 	mov    QWORD PTR [rsp+0x2a8],rax
  4041c5:	00 
  4041c6:	8d 42 ff             	lea    eax,[rdx-0x1]
  4041c9:	c1 e8 04             	shr    eax,0x4
  4041cc:	4c 89 8c 24 48 03 00 	mov    QWORD PTR [rsp+0x348],r9
  4041d3:	00 
  4041d4:	48 c1 e0 06          	shl    rax,0x6
  4041d8:	4c 89 b4 24 c8 02 00 	mov    QWORD PTR [rsp+0x2c8],r14
  4041df:	00 
  4041e0:	4d 8d 4c 9d 00       	lea    r9,[r13+rbx*4+0x0]
  4041e5:	4c 8b b4 24 68 03 00 	mov    r14,QWORD PTR [rsp+0x368]
  4041ec:	00 
  4041ed:	49 8d 5c b5 00       	lea    rbx,[r13+rsi*4+0x0]
  4041f2:	49 8d 74 00 40       	lea    rsi,[r8+rax*1+0x40]
  4041f7:	48 8b 84 24 c8 00 00 	mov    rax,QWORD PTR [rsp+0xc8]
  4041fe:	00 
  4041ff:	4c 8b 84 24 48 03 00 	mov    r8,QWORD PTR [rsp+0x348]
  404206:	00 
  404207:	4c 01 f0             	add    rax,r14
  40420a:	4d 0f af d6          	imul   r10,r14
  40420e:	48 89 44 24 b0       	mov    QWORD PTR [rsp-0x50],rax
  404213:	4c 8b b4 24 c8 00 00 	mov    r14,QWORD PTR [rsp+0xc8]
  40421a:	00 
  40421b:	48 89 c8             	mov    rax,rcx
  40421e:	49 8d 14 08          	lea    rdx,[r8+rcx*1]
  404222:	48 c1 e0 04          	shl    rax,0x4
  404226:	49 89 c0             	mov    r8,rax
  404229:	49 8d 04 d6          	lea    rax,[r14+rdx*8]
  40422d:	48 89 44 24 c0       	mov    QWORD PTR [rsp-0x40],rax
  404232:	48 89 c8             	mov    rax,rcx
  404235:	4d 01 f0             	add    r8,r14
  404238:	48 c1 e0 05          	shl    rax,0x5
  40423c:	4c 89 44 24 b8       	mov    QWORD PTR [rsp-0x48],r8
  404241:	49 89 c0             	mov    r8,rax
  404244:	4d 01 f0             	add    r8,r14
  404247:	4c 8b b4 24 c8 02 00 	mov    r14,QWORD PTR [rsp+0x2c8]
  40424e:	00 
  40424f:	4c 89 44 24 c8       	mov    QWORD PTR [rsp-0x38],r8
  404254:	4c 8b 84 24 c8 00 00 	mov    r8,QWORD PTR [rsp+0xc8]
  40425b:	00 
  40425c:	49 8d 04 0e          	lea    rax,[r14+rcx*1]
  404260:	4d 8d 04 c0          	lea    r8,[r8+rax*8]
  404264:	4c 89 44 24 d0       	mov    QWORD PTR [rsp-0x30],r8
  404269:	4c 8b 84 24 c8 00 00 	mov    r8,QWORD PTR [rsp+0xc8]
  404270:	00 
  404271:	48 89 74 24 90       	mov    QWORD PTR [rsp-0x70],rsi
  404276:	4d 01 c6             	add    r14,r8
  404279:	49 8d 04 80          	lea    rax,[r8+rax*4]
  40427d:	4c 89 74 24 d8       	mov    QWORD PTR [rsp-0x28],r14
  404282:	4d 8d 34 90          	lea    r14,[r8+rdx*4]
  404286:	4c 89 74 24 e0       	mov    QWORD PTR [rsp-0x20],r14
  40428b:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  404290:	48 6b c1 1c          	imul   rax,rcx,0x1c
  404294:	4c 8b b4 24 68 03 00 	mov    r14,QWORD PTR [rsp+0x368]
  40429b:	00 
  40429c:	48 89 d6             	mov    rsi,rdx
  40429f:	4c 01 c0             	add    rax,r8
  4042a2:	48 89 44 24 f0       	mov    QWORD PTR [rsp-0x10],rax
  4042a7:	49 8d 04 0e          	lea    rax,[r14+rcx*1]
  4042ab:	49 8d 04 80          	lea    rax,[r8+rax*4]
  4042af:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  4042b4:	48 6b c1 2c          	imul   rax,rcx,0x2c
  4042b8:	4c 8b b4 24 e8 02 00 	mov    r14,QWORD PTR [rsp+0x2e8]
  4042bf:	00 
  4042c0:	48 c1 e6 04          	shl    rsi,0x4
  4042c4:	4c 01 c0             	add    rax,r8
  4042c7:	48 89 04 24          	mov    QWORD PTR [rsp],rax
  4042cb:	49 8d 04 30          	lea    rax,[r8+rsi*1]
  4042cf:	4a 8d 14 b5 00 00 00 	lea    rdx,[r14*4+0x0]
  4042d6:	00 
  4042d7:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
  4042dc:	48 89 c8             	mov    rax,rcx
  4042df:	48 0f af c2          	imul   rax,rdx
  4042e3:	4f 8d 54 95 00       	lea    r10,[r13+r10*4+0x0]
  4042e8:	4c 01 c0             	add    rax,r8
  4042eb:	48 89 44 24 10       	mov    QWORD PTR [rsp+0x10],rax
  4042f0:	48 8d 42 08          	lea    rax,[rdx+0x8]
  4042f4:	48 0f af c1          	imul   rax,rcx
  4042f8:	4c 01 c0             	add    rax,r8
  4042fb:	48 89 44 24 18       	mov    QWORD PTR [rsp+0x18],rax
  404300:	48 8d 42 10          	lea    rax,[rdx+0x10]
  404304:	48 0f af c1          	imul   rax,rcx
  404308:	4c 01 c0             	add    rax,r8
  40430b:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
  404310:	48 8d 42 18          	lea    rax,[rdx+0x18]
  404314:	48 0f af c1          	imul   rax,rcx
  404318:	4c 01 c0             	add    rax,r8
  40431b:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
  404320:	48 8d 42 20          	lea    rax,[rdx+0x20]
  404324:	48 0f af c1          	imul   rax,rcx
  404328:	4c 01 c0             	add    rax,r8
  40432b:	48 89 44 24 30       	mov    QWORD PTR [rsp+0x30],rax
  404330:	48 8d 42 28          	lea    rax,[rdx+0x28]
  404334:	48 0f af c1          	imul   rax,rcx
  404338:	4c 01 c0             	add    rax,r8
  40433b:	48 89 44 24 38       	mov    QWORD PTR [rsp+0x38],rax
  404340:	48 8d 42 04          	lea    rax,[rdx+0x4]
  404344:	48 0f af c1          	imul   rax,rcx
  404348:	4c 01 c0             	add    rax,r8
  40434b:	48 89 44 24 40       	mov    QWORD PTR [rsp+0x40],rax
  404350:	48 8d 42 0c          	lea    rax,[rdx+0xc]
  404354:	48 0f af c1          	imul   rax,rcx
  404358:	4c 01 c0             	add    rax,r8
  40435b:	48 89 44 24 48       	mov    QWORD PTR [rsp+0x48],rax
  404360:	48 8d 42 14          	lea    rax,[rdx+0x14]
  404364:	48 0f af c1          	imul   rax,rcx
  404368:	4c 01 c0             	add    rax,r8
  40436b:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
  404370:	48 8d 42 1c          	lea    rax,[rdx+0x1c]
  404374:	48 0f af c1          	imul   rax,rcx
  404378:	4c 01 c0             	add    rax,r8
  40437b:	48 89 44 24 58       	mov    QWORD PTR [rsp+0x58],rax
  404380:	48 8d 42 24          	lea    rax,[rdx+0x24]
  404384:	48 0f af c1          	imul   rax,rcx
  404388:	4c 01 c0             	add    rax,r8
  40438b:	48 89 44 24 60       	mov    QWORD PTR [rsp+0x60],rax
  404390:	48 8d 42 2c          	lea    rax,[rdx+0x2c]
  404394:	48 0f af c1          	imul   rax,rcx
  404398:	4c 01 c0             	add    rax,r8
  40439b:	48 89 44 24 68       	mov    QWORD PTR [rsp+0x68],rax
  4043a0:	48 8d 42 30          	lea    rax,[rdx+0x30]
  4043a4:	48 0f af c1          	imul   rax,rcx
  4043a8:	4c 89 c2             	mov    rdx,r8
  4043ab:	4c 01 c0             	add    rax,r8
  4043ae:	48 89 44 24 70       	mov    QWORD PTR [rsp+0x70],rax
  4043b3:	4c 89 f0             	mov    rax,r14
  4043b6:	48 0f af c1          	imul   rax,rcx
  4043ba:	49 8d 04 c0          	lea    rax,[r8+rax*8]
  4043be:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  4043c3:	48 8d 47 02          	lea    rax,[rdi+0x2]
  4043c7:	48 0f af c1          	imul   rax,rcx
  4043cb:	49 8d 04 80          	lea    rax,[r8+rax*4]
  4043cf:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
  4043d6:	00 
  4043d7:	48 8d 47 04          	lea    rax,[rdi+0x4]
  4043db:	48 0f af c1          	imul   rax,rcx
  4043df:	49 8d 04 80          	lea    rax,[r8+rax*4]
  4043e3:	48 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rax
  4043ea:	00 
  4043eb:	48 8d 47 06          	lea    rax,[rdi+0x6]
  4043ef:	48 0f af c1          	imul   rax,rcx
  4043f3:	49 8d 04 80          	lea    rax,[r8+rax*4]
  4043f7:	48 89 84 24 90 00 00 	mov    QWORD PTR [rsp+0x90],rax
  4043fe:	00 
  4043ff:	48 8d 47 08          	lea    rax,[rdi+0x8]
  404403:	48 0f af c1          	imul   rax,rcx
  404407:	49 8d 04 80          	lea    rax,[r8+rax*4]
  40440b:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  404412:	00 
  404413:	48 8d 47 0a          	lea    rax,[rdi+0xa]
  404417:	48 0f af c1          	imul   rax,rcx
  40441b:	49 8d 04 80          	lea    rax,[r8+rax*4]
  40441f:	48 89 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rax
  404426:	00 
  404427:	48 8d 47 01          	lea    rax,[rdi+0x1]
  40442b:	48 0f af c1          	imul   rax,rcx
  40442f:	4d 8d 34 80          	lea    r14,[r8+rax*4]
  404433:	4c 8b 84 24 48 03 00 	mov    r8,QWORD PTR [rsp+0x348]
  40443a:	00 
  40443b:	4c 89 b4 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],r14
  404442:	00 
  404443:	4c 01 c0             	add    rax,r8
  404446:	4c 8d 34 82          	lea    r14,[rdx+rax*4]
  40444a:	4c 01 c0             	add    rax,r8
  40444d:	4c 89 b4 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],r14
  404454:	00 
  404455:	4c 8d 34 82          	lea    r14,[rdx+rax*4]
  404459:	4c 01 c0             	add    rax,r8
  40445c:	4c 89 b4 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],r14
  404463:	00 
  404464:	4c 8d 34 82          	lea    r14,[rdx+rax*4]
  404468:	4c 01 c0             	add    rax,r8
  40446b:	4c 89 b4 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],r14
  404472:	00 
  404473:	4c 8d 34 82          	lea    r14,[rdx+rax*4]
  404477:	4c 01 c0             	add    rax,r8
  40447a:	48 8d 04 82          	lea    rax,[rdx+rax*4]
  40447e:	48 89 44 24 a0       	mov    QWORD PTR [rsp-0x60],rax
  404483:	48 8d 47 0c          	lea    rax,[rdi+0xc]
  404487:	48 0f af c1          	imul   rax,rcx
  40448b:	4c 89 74 24 98       	mov    QWORD PTR [rsp-0x68],r14
  404490:	48 8d 04 82          	lea    rax,[rdx+rax*4]
  404494:	48 89 44 24 a8       	mov    QWORD PTR [rsp-0x58],rax
  404499:	8b 94 24 28 03 00 00 	mov    edx,DWORD PTR [rsp+0x328]
  4044a0:	8b 8c 24 d8 00 00 00 	mov    ecx,DWORD PTR [rsp+0xd8]
  4044a7:	8d 04 52             	lea    eax,[rdx+rdx*2]
  4044aa:	01 c0                	add    eax,eax
  4044ac:	48 98                	cdqe   
  4044ae:	48 c1 e0 02          	shl    rax,0x2
  4044b2:	48 89 84 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],rax
  4044b9:	00 
  4044ba:	8d 41 ff             	lea    eax,[rcx-0x1]
  4044bd:	48 8d 04 85 04 00 00 	lea    rax,[rax*4+0x4]
  4044c4:	00 
  4044c5:	48 89 84 24 30 01 00 	mov    QWORD PTR [rsp+0x130],rax
  4044cc:	00 
  4044cd:	4c 8b 84 24 08 03 00 	mov    r8,QWORD PTR [rsp+0x308]
  4044d4:	00 
  4044d5:	4c 8b b4 24 a8 02 00 	mov    r14,QWORD PTR [rsp+0x2a8]
  4044dc:	00 
  4044dd:	48 8b 44 24 a0       	mov    rax,QWORD PTR [rsp-0x60]
  4044e2:	48 8b 7c 24 a8       	mov    rdi,QWORD PTR [rsp-0x58]
  4044e7:	48 89 84 24 28 01 00 	mov    QWORD PTR [rsp+0x128],rax
  4044ee:	00 
  4044ef:	48 8b 44 24 98       	mov    rax,QWORD PTR [rsp-0x68]
  4044f4:	31 c9                	xor    ecx,ecx
  4044f6:	48 89 84 24 20 01 00 	mov    QWORD PTR [rsp+0x120],rax
  4044fd:	00 
  4044fe:	48 8b 84 24 c0 00 00 	mov    rax,QWORD PTR [rsp+0xc0]
  404505:	00 
  404506:	48 89 84 24 60 02 00 	mov    QWORD PTR [rsp+0x260],rax
  40450d:	00 
  40450e:	48 8b 84 24 b8 00 00 	mov    rax,QWORD PTR [rsp+0xb8]
  404515:	00 
  404516:	48 89 84 24 58 02 00 	mov    QWORD PTR [rsp+0x258],rax
  40451d:	00 
  40451e:	48 8b 84 24 b0 00 00 	mov    rax,QWORD PTR [rsp+0xb0]
  404525:	00 
  404526:	48 89 84 24 50 02 00 	mov    QWORD PTR [rsp+0x250],rax
  40452d:	00 
  40452e:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  404535:	00 
  404536:	48 89 84 24 48 02 00 	mov    QWORD PTR [rsp+0x248],rax
  40453d:	00 
  40453e:	48 8b 84 24 a0 00 00 	mov    rax,QWORD PTR [rsp+0xa0]
  404545:	00 
  404546:	48 89 84 24 40 02 00 	mov    QWORD PTR [rsp+0x240],rax
  40454d:	00 
  40454e:	48 8b 84 24 98 00 00 	mov    rax,QWORD PTR [rsp+0x98]
  404555:	00 
  404556:	48 89 84 24 38 02 00 	mov    QWORD PTR [rsp+0x238],rax
  40455d:	00 
  40455e:	48 8b 84 24 90 00 00 	mov    rax,QWORD PTR [rsp+0x90]
  404565:	00 
  404566:	48 89 84 24 30 02 00 	mov    QWORD PTR [rsp+0x230],rax
  40456d:	00 
  40456e:	48 8b 84 24 88 00 00 	mov    rax,QWORD PTR [rsp+0x88]
  404575:	00 
  404576:	48 89 84 24 28 02 00 	mov    QWORD PTR [rsp+0x228],rax
  40457d:	00 
  40457e:	48 8b 84 24 80 00 00 	mov    rax,QWORD PTR [rsp+0x80]
  404585:	00 
  404586:	48 89 84 24 20 02 00 	mov    QWORD PTR [rsp+0x220],rax
  40458d:	00 
  40458e:	48 8b 44 24 78       	mov    rax,QWORD PTR [rsp+0x78]
  404593:	48 89 84 24 18 02 00 	mov    QWORD PTR [rsp+0x218],rax
  40459a:	00 
  40459b:	48 8b 44 24 70       	mov    rax,QWORD PTR [rsp+0x70]
  4045a0:	48 89 84 24 10 02 00 	mov    QWORD PTR [rsp+0x210],rax
  4045a7:	00 
  4045a8:	48 8b 44 24 68       	mov    rax,QWORD PTR [rsp+0x68]
  4045ad:	48 89 84 24 08 02 00 	mov    QWORD PTR [rsp+0x208],rax
  4045b4:	00 
  4045b5:	48 8b 44 24 60       	mov    rax,QWORD PTR [rsp+0x60]
  4045ba:	48 89 84 24 00 02 00 	mov    QWORD PTR [rsp+0x200],rax
  4045c1:	00 
  4045c2:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
  4045c7:	48 89 84 24 f8 01 00 	mov    QWORD PTR [rsp+0x1f8],rax
  4045ce:	00 
  4045cf:	48 8b 44 24 50       	mov    rax,QWORD PTR [rsp+0x50]
  4045d4:	48 89 84 24 f0 01 00 	mov    QWORD PTR [rsp+0x1f0],rax
  4045db:	00 
  4045dc:	48 8b 44 24 48       	mov    rax,QWORD PTR [rsp+0x48]
  4045e1:	48 89 84 24 e8 01 00 	mov    QWORD PTR [rsp+0x1e8],rax
  4045e8:	00 
  4045e9:	48 8b 44 24 40       	mov    rax,QWORD PTR [rsp+0x40]
  4045ee:	48 89 84 24 e0 01 00 	mov    QWORD PTR [rsp+0x1e0],rax
  4045f5:	00 
  4045f6:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
  4045fb:	48 89 84 24 d8 01 00 	mov    QWORD PTR [rsp+0x1d8],rax
  404602:	00 
  404603:	48 8b 44 24 30       	mov    rax,QWORD PTR [rsp+0x30]
  404608:	48 89 84 24 d0 01 00 	mov    QWORD PTR [rsp+0x1d0],rax
  40460f:	00 
  404610:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
  404615:	48 89 84 24 c8 01 00 	mov    QWORD PTR [rsp+0x1c8],rax
  40461c:	00 
  40461d:	48 8b 44 24 20       	mov    rax,QWORD PTR [rsp+0x20]
  404622:	48 89 84 24 c0 01 00 	mov    QWORD PTR [rsp+0x1c0],rax
  404629:	00 
  40462a:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
  40462f:	48 89 84 24 b8 01 00 	mov    QWORD PTR [rsp+0x1b8],rax
  404636:	00 
  404637:	48 8b 44 24 10       	mov    rax,QWORD PTR [rsp+0x10]
  40463c:	48 89 84 24 b0 01 00 	mov    QWORD PTR [rsp+0x1b0],rax
  404643:	00 
  404644:	48 8b 44 24 08       	mov    rax,QWORD PTR [rsp+0x8]
  404649:	48 89 84 24 a8 01 00 	mov    QWORD PTR [rsp+0x1a8],rax
  404650:	00 
  404651:	48 8b 04 24          	mov    rax,QWORD PTR [rsp]
  404655:	48 89 84 24 a0 01 00 	mov    QWORD PTR [rsp+0x1a0],rax
  40465c:	00 
  40465d:	48 8b 44 24 f8       	mov    rax,QWORD PTR [rsp-0x8]
  404662:	48 89 84 24 98 01 00 	mov    QWORD PTR [rsp+0x198],rax
  404669:	00 
  40466a:	48 8b 44 24 f0       	mov    rax,QWORD PTR [rsp-0x10]
  40466f:	48 89 84 24 90 01 00 	mov    QWORD PTR [rsp+0x190],rax
  404676:	00 
  404677:	48 8b 44 24 e8       	mov    rax,QWORD PTR [rsp-0x18]
  40467c:	48 89 84 24 88 01 00 	mov    QWORD PTR [rsp+0x188],rax
  404683:	00 
  404684:	48 8b 44 24 e0       	mov    rax,QWORD PTR [rsp-0x20]
  404689:	48 89 84 24 80 01 00 	mov    QWORD PTR [rsp+0x180],rax
  404690:	00 
  404691:	48 8b 44 24 d8       	mov    rax,QWORD PTR [rsp-0x28]
  404696:	48 89 84 24 78 01 00 	mov    QWORD PTR [rsp+0x178],rax
  40469d:	00 
  40469e:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  4046a3:	c7 84 24 dc 00 00 00 	mov    DWORD PTR [rsp+0xdc],0x4
  4046aa:	04 00 00 00 
  4046ae:	48 89 84 24 70 01 00 	mov    QWORD PTR [rsp+0x170],rax
  4046b5:	00 
  4046b6:	48 8b 44 24 c8       	mov    rax,QWORD PTR [rsp-0x38]
  4046bb:	48 89 84 24 68 01 00 	mov    QWORD PTR [rsp+0x168],rax
  4046c2:	00 
  4046c3:	48 8b 44 24 c0       	mov    rax,QWORD PTR [rsp-0x40]
  4046c8:	48 89 84 24 60 01 00 	mov    QWORD PTR [rsp+0x160],rax
  4046cf:	00 
  4046d0:	48 8b 44 24 b8       	mov    rax,QWORD PTR [rsp-0x48]
  4046d5:	48 89 84 24 58 01 00 	mov    QWORD PTR [rsp+0x158],rax
  4046dc:	00 
  4046dd:	48 8b 44 24 b0       	mov    rax,QWORD PTR [rsp-0x50]
  4046e2:	48 89 84 24 50 01 00 	mov    QWORD PTR [rsp+0x150],rax
  4046e9:	00 
  4046ea:	48 8b 84 24 c8 00 00 	mov    rax,QWORD PTR [rsp+0xc8]
  4046f1:	00 
  4046f2:	48 89 84 24 48 01 00 	mov    QWORD PTR [rsp+0x148],rax
  4046f9:	00 
  4046fa:	8b 84 24 d8 00 00 00 	mov    eax,DWORD PTR [rsp+0xd8]
  404701:	85 c0                	test   eax,eax
  404703:	0f 8e 83 09 00 00    	jle    40508c <channel_nhwc_s2+0xfdc>
  404709:	48 89 8c 24 18 01 00 	mov    QWORD PTR [rsp+0x118],rcx
  404710:	00 
  404711:	48 8b 8c 24 28 01 00 	mov    rcx,QWORD PTR [rsp+0x128]
  404718:	00 
  404719:	c4 41 28 57 d2       	vxorps xmm10,xmm10,xmm10
  40471e:	48 89 8c 24 40 01 00 	mov    QWORD PTR [rsp+0x140],rcx
  404725:	00 
  404726:	48 89 b4 24 10 01 00 	mov    QWORD PTR [rsp+0x110],rsi
  40472d:	00 
  40472e:	48 8b b4 24 20 01 00 	mov    rsi,QWORD PTR [rsp+0x120]
  404735:	00 
  404736:	31 d2                	xor    edx,edx
  404738:	31 c0                	xor    eax,eax
  40473a:	c4 41 7c 28 f2       	vmovaps ymm14,ymm10
  40473f:	c5 7c 29 d7          	vmovaps ymm7,ymm10
  404743:	c5 7c 29 d0          	vmovaps ymm0,ymm10
  404747:	c4 41 7c 28 c2       	vmovaps ymm8,ymm10
  40474c:	c5 7c 29 d1          	vmovaps ymm1,ymm10
  404750:	c5 7c 29 d5          	vmovaps ymm5,ymm10
  404754:	c5 7c 29 d2          	vmovaps ymm2,ymm10
  404758:	c4 41 7c 28 fa       	vmovaps ymm15,ymm10
  40475d:	c5 7c 29 d3          	vmovaps ymm3,ymm10
  404761:	c5 7c 29 d6          	vmovaps ymm6,ymm10
  404765:	c5 7c 29 d4          	vmovaps ymm4,ymm10
  404769:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  404770:	48 8b 8c 24 48 01 00 	mov    rcx,QWORD PTR [rsp+0x148]
  404777:	00 
  404778:	c4 41 7c 10 4c 15 00 	vmovups ymm9,YMMWORD PTR [r13+rdx*1+0x0]
  40477f:	c4 62 7d 18 2c 01    	vbroadcastss ymm13,DWORD PTR [rcx+rax*1]
  404785:	48 8b 8c 24 50 01 00 	mov    rcx,QWORD PTR [rsp+0x150]
  40478c:	00 
  40478d:	c4 c2 15 b8 e1       	vfmadd231ps ymm4,ymm13,ymm9
  404792:	c4 41 7c 10 64 15 20 	vmovups ymm12,YMMWORD PTR [r13+rdx*1+0x20]
  404799:	c4 c2 15 b8 f4       	vfmadd231ps ymm6,ymm13,ymm12
  40479e:	c5 7c 28 dc          	vmovaps ymm11,ymm4
  4047a2:	c4 e2 7d 18 24 01    	vbroadcastss ymm4,DWORD PTR [rcx+rax*1]
  4047a8:	48 8b 8c 24 58 01 00 	mov    rcx,QWORD PTR [rsp+0x158]
  4047af:	00 
  4047b0:	c4 42 5d b8 fc       	vfmadd231ps ymm15,ymm4,ymm12
  4047b5:	c4 c2 5d b8 d9       	vfmadd231ps ymm3,ymm4,ymm9
  4047ba:	c5 7c 29 bc 24 68 03 	vmovaps YMMWORD PTR [rsp+0x368],ymm15
  4047c1:	00 00 
  4047c3:	c4 62 7d 18 3c 01    	vbroadcastss ymm15,DWORD PTR [rcx+rax*1]
  4047c9:	48 8b 8c 24 60 01 00 	mov    rcx,QWORD PTR [rsp+0x160]
  4047d0:	00 
  4047d1:	c4 c2 05 b8 d1       	vfmadd231ps ymm2,ymm15,ymm9
  4047d6:	c4 c2 05 b8 ec       	vfmadd231ps ymm5,ymm15,ymm12
  4047db:	c5 fc 29 94 24 48 03 	vmovaps YMMWORD PTR [rsp+0x348],ymm2
  4047e2:	00 00 
  4047e4:	c5 fc 29 ac 24 28 03 	vmovaps YMMWORD PTR [rsp+0x328],ymm5
  4047eb:	00 00 
  4047ed:	c4 62 7d 18 2c 01    	vbroadcastss ymm13,DWORD PTR [rcx+rax*1]
  4047f3:	48 8b 8c 24 68 01 00 	mov    rcx,QWORD PTR [rsp+0x168]
  4047fa:	00 
  4047fb:	c4 42 15 b8 c4       	vfmadd231ps ymm8,ymm13,ymm12
  404800:	c4 c2 15 b8 c9       	vfmadd231ps ymm1,ymm13,ymm9
  404805:	c5 7c 29 84 24 08 03 	vmovaps YMMWORD PTR [rsp+0x308],ymm8
  40480c:	00 00 
  40480e:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  404814:	c5 fc 28 e9          	vmovaps ymm5,ymm1
  404818:	c5 fc 28 cf          	vmovaps ymm1,ymm7
  40481c:	c4 c2 6d b8 cc       	vfmadd231ps ymm1,ymm2,ymm12
  404821:	48 8b 8c 24 70 01 00 	mov    rcx,QWORD PTR [rsp+0x170]
  404828:	00 
  404829:	c4 c2 6d b8 c1       	vfmadd231ps ymm0,ymm2,ymm9
  40482e:	c5 fc 29 8c 24 e8 02 	vmovaps YMMWORD PTR [rsp+0x2e8],ymm1
  404835:	00 00 
  404837:	c4 e2 7d 18 0c 01    	vbroadcastss ymm1,DWORD PTR [rcx+rax*1]
  40483d:	48 8b 8c 24 78 01 00 	mov    rcx,QWORD PTR [rsp+0x178]
  404844:	00 
  404845:	c4 62 0d 98 c9       	vfmadd132ps ymm9,ymm14,ymm1
  40484a:	c4 62 2d 98 e1       	vfmadd132ps ymm12,ymm10,ymm1
  40484f:	c4 41 7c 10 54 10 20 	vmovups ymm10,YMMWORD PTR [r8+rdx*1+0x20]
  404856:	c5 7c 28 b4 24 48 03 	vmovaps ymm14,YMMWORD PTR [rsp+0x348]
  40485d:	00 00 
  40485f:	c5 7c 29 8c 24 c8 02 	vmovaps YMMWORD PTR [rsp+0x2c8],ymm9
  404866:	00 00 
  404868:	c5 7c 29 a4 24 a8 02 	vmovaps YMMWORD PTR [rsp+0x2a8],ymm12
  40486f:	00 00 
  404871:	c4 e2 7d 18 3c 01    	vbroadcastss ymm7,DWORD PTR [rcx+rax*1]
  404877:	48 8b 8c 24 80 01 00 	mov    rcx,QWORD PTR [rsp+0x180]
  40487e:	00 
  40487f:	c5 7c 28 c7          	vmovaps ymm8,ymm7
  404883:	c4 42 4d 98 c2       	vfmadd132ps ymm8,ymm6,ymm10
  404888:	c4 41 7c 10 0c 10    	vmovups ymm9,YMMWORD PTR [r8+rdx*1]
  40488e:	c4 42 45 b8 d9       	vfmadd231ps ymm11,ymm7,ymm9
  404893:	c5 7c 29 84 24 88 02 	vmovaps YMMWORD PTR [rsp+0x288],ymm8
  40489a:	00 00 
  40489c:	c4 e2 7d 18 34 01    	vbroadcastss ymm6,DWORD PTR [rcx+rax*1]
  4048a2:	48 8b 8c 24 88 01 00 	mov    rcx,QWORD PTR [rsp+0x188]
  4048a9:	00 
  4048aa:	c4 c2 4d b8 d9       	vfmadd231ps ymm3,ymm6,ymm9
  4048af:	c4 e2 2d a8 b4 24 68 	vfmadd213ps ymm6,ymm10,YMMWORD PTR [rsp+0x368]
  4048b6:	03 00 00 
  4048b9:	c5 7c 28 e3          	vmovaps ymm12,ymm3
  4048bd:	c4 e2 7d 18 1c 01    	vbroadcastss ymm3,DWORD PTR [rcx+rax*1]
  4048c3:	c4 42 65 b8 f1       	vfmadd231ps ymm14,ymm3,ymm9
  4048c8:	c4 e2 2d a8 9c 24 28 	vfmadd213ps ymm3,ymm10,YMMWORD PTR [rsp+0x328]
  4048cf:	03 00 00 
  4048d2:	48 8b 8c 24 90 01 00 	mov    rcx,QWORD PTR [rsp+0x190]
  4048d9:	00 
  4048da:	c5 fc 29 9c 24 68 03 	vmovaps YMMWORD PTR [rsp+0x368],ymm3
  4048e1:	00 00 
  4048e3:	c4 62 7d 18 04 01    	vbroadcastss ymm8,DWORD PTR [rcx+rax*1]
  4048e9:	48 8b 8c 24 98 01 00 	mov    rcx,QWORD PTR [rsp+0x198]
  4048f0:	00 
  4048f1:	c4 c2 3d b8 e9       	vfmadd231ps ymm5,ymm8,ymm9
  4048f6:	c4 62 2d a8 84 24 08 	vfmadd213ps ymm8,ymm10,YMMWORD PTR [rsp+0x308]
  4048fd:	03 00 00 
  404900:	c5 fc 29 ac 24 48 03 	vmovaps YMMWORD PTR [rsp+0x348],ymm5
  404907:	00 00 
  404909:	c4 e2 7d 18 3c 01    	vbroadcastss ymm7,DWORD PTR [rcx+rax*1]
  40490f:	48 8b 8c 24 a0 01 00 	mov    rcx,QWORD PTR [rsp+0x1a0]
  404916:	00 
  404917:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  40491b:	c4 e2 7d 18 1c 01    	vbroadcastss ymm3,DWORD PTR [rcx+rax*1]
  404921:	c4 c1 7c 10 04 11    	vmovups ymm0,YMMWORD PTR [r9+rdx*1]
  404927:	c4 c2 45 b8 e9       	vfmadd231ps ymm5,ymm7,ymm9
  40492c:	c4 62 65 a8 8c 24 c8 	vfmadd213ps ymm9,ymm3,YMMWORD PTR [rsp+0x2c8]
  404933:	02 00 00 
  404936:	c4 e2 2d a8 bc 24 e8 	vfmadd213ps ymm7,ymm10,YMMWORD PTR [rsp+0x2e8]
  40493d:	02 00 00 
  404940:	c4 62 65 a8 94 24 a8 	vfmadd213ps ymm10,ymm3,YMMWORD PTR [rsp+0x2a8]
  404947:	02 00 00 
  40494a:	c4 c1 7c 10 5c 11 20 	vmovups ymm3,YMMWORD PTR [r9+rdx*1+0x20]
  404951:	c4 62 05 b8 e0       	vfmadd231ps ymm12,ymm15,ymm0
  404956:	c4 e2 05 b8 f3       	vfmadd231ps ymm6,ymm15,ymm3
  40495b:	c4 41 7c 28 fe       	vmovaps ymm15,ymm14
  404960:	c5 7c 28 b4 24 68 03 	vmovaps ymm14,YMMWORD PTR [rsp+0x368]
  404967:	00 00 
  404969:	c4 62 15 b8 f8       	vfmadd231ps ymm15,ymm13,ymm0
  40496e:	c4 62 15 b8 f3       	vfmadd231ps ymm14,ymm13,ymm3
  404973:	48 8b 8c 24 a8 01 00 	mov    rcx,QWORD PTR [rsp+0x1a8]
  40497a:	00 
  40497b:	c5 7c 28 ac 24 48 03 	vmovaps ymm13,YMMWORD PTR [rsp+0x348]
  404982:	00 00 
  404984:	c4 62 5d b8 d8       	vfmadd231ps ymm11,ymm4,ymm0
  404989:	c4 e2 65 a8 a4 24 88 	vfmadd213ps ymm4,ymm3,YMMWORD PTR [rsp+0x288]
  404990:	02 00 00 
  404993:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  404998:	c4 62 6d b8 c3       	vfmadd231ps ymm8,ymm2,ymm3
  40499d:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  4049a3:	48 8b 8c 24 b0 01 00 	mov    rcx,QWORD PTR [rsp+0x1b0]
  4049aa:	00 
  4049ab:	c4 62 6d b8 d3       	vfmadd231ps ymm10,ymm2,ymm3
  4049b0:	c4 e2 75 b8 e8       	vfmadd231ps ymm5,ymm1,ymm0
  4049b5:	c4 e2 75 b8 fb       	vfmadd231ps ymm7,ymm1,ymm3
  4049ba:	c4 e2 35 98 c2       	vfmadd132ps ymm0,ymm9,ymm2
  4049bf:	c4 c1 7c 10 0c 13    	vmovups ymm1,YMMWORD PTR [r11+rdx*1]
  4049c5:	c4 c1 7c 10 54 13 20 	vmovups ymm2,YMMWORD PTR [r11+rdx*1+0x20]
  4049cc:	c4 e2 7d 18 1c 01    	vbroadcastss ymm3,DWORD PTR [rcx+rax*1]
  4049d2:	48 8b 8c 24 b8 01 00 	mov    rcx,QWORD PTR [rsp+0x1b8]
  4049d9:	00 
  4049da:	c4 e2 65 b8 e2       	vfmadd231ps ymm4,ymm3,ymm2
  4049df:	c4 62 65 b8 d9       	vfmadd231ps ymm11,ymm3,ymm1
  4049e4:	c4 e2 7d 18 1c 01    	vbroadcastss ymm3,DWORD PTR [rcx+rax*1]
  4049ea:	48 8b 8c 24 c0 01 00 	mov    rcx,QWORD PTR [rsp+0x1c0]
  4049f1:	00 
  4049f2:	c4 e2 65 b8 f2       	vfmadd231ps ymm6,ymm3,ymm2
  4049f7:	c4 62 65 b8 e1       	vfmadd231ps ymm12,ymm3,ymm1
  4049fc:	c5 7c 28 ce          	vmovaps ymm9,ymm6
  404a00:	c4 e2 7d 18 34 01    	vbroadcastss ymm6,DWORD PTR [rcx+rax*1]
  404a06:	48 8b 8c 24 c8 01 00 	mov    rcx,QWORD PTR [rsp+0x1c8]
  404a0d:	00 
  404a0e:	c4 62 6d b8 f6       	vfmadd231ps ymm14,ymm2,ymm6
  404a13:	c5 fc 29 b4 24 68 03 	vmovaps YMMWORD PTR [rsp+0x368],ymm6
  404a1a:	00 00 
  404a1c:	c4 62 75 b8 fe       	vfmadd231ps ymm15,ymm1,ymm6
  404a21:	c5 7c 29 b4 24 48 03 	vmovaps YMMWORD PTR [rsp+0x348],ymm14
  404a28:	00 00 
  404a2a:	c4 62 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [rcx+rax*1]
  404a30:	c4 62 0d b8 c2       	vfmadd231ps ymm8,ymm14,ymm2
  404a35:	c4 62 0d b8 e9       	vfmadd231ps ymm13,ymm14,ymm1
  404a3a:	c5 7c 29 84 24 28 03 	vmovaps YMMWORD PTR [rsp+0x328],ymm8
  404a41:	00 00 
  404a43:	48 8b 8c 24 d0 01 00 	mov    rcx,QWORD PTR [rsp+0x1d0]
  404a4a:	00 
  404a4b:	c4 62 7d 18 04 01    	vbroadcastss ymm8,DWORD PTR [rcx+rax*1]
  404a51:	48 8b 8c 24 d8 01 00 	mov    rcx,QWORD PTR [rsp+0x1d8]
  404a58:	00 
  404a59:	c4 e2 3d b8 fa       	vfmadd231ps ymm7,ymm8,ymm2
  404a5e:	c4 e2 3d b8 e9       	vfmadd231ps ymm5,ymm8,ymm1
  404a63:	c5 fc 29 bc 24 08 03 	vmovaps YMMWORD PTR [rsp+0x308],ymm7
  404a6a:	00 00 
  404a6c:	c4 e2 7d 18 34 01    	vbroadcastss ymm6,DWORD PTR [rcx+rax*1]
  404a72:	48 8b 8c 24 e0 01 00 	mov    rcx,QWORD PTR [rsp+0x1e0]
  404a79:	00 
  404a7a:	c4 e2 7d 98 ce       	vfmadd132ps ymm1,ymm0,ymm6
  404a7f:	c4 e2 2d 98 d6       	vfmadd132ps ymm2,ymm10,ymm6
  404a84:	c4 c1 7c 10 04 14    	vmovups ymm0,YMMWORD PTR [r12+rdx*1]
  404a8a:	c4 41 7c 10 54 14 20 	vmovups ymm10,YMMWORD PTR [r12+rdx*1+0x20]
  404a91:	c5 fc 29 8c 24 e8 02 	vmovaps YMMWORD PTR [rsp+0x2e8],ymm1
  404a98:	00 00 
  404a9a:	c5 fc 29 94 24 c8 02 	vmovaps YMMWORD PTR [rsp+0x2c8],ymm2
  404aa1:	00 00 
  404aa3:	c4 e2 7d 18 0c 01    	vbroadcastss ymm1,DWORD PTR [rcx+rax*1]
  404aa9:	48 8b 8c 24 e8 01 00 	mov    rcx,QWORD PTR [rsp+0x1e8]
  404ab0:	00 
  404ab1:	c4 62 75 b8 d8       	vfmadd231ps ymm11,ymm1,ymm0
  404ab6:	c4 c2 5d 98 ca       	vfmadd132ps ymm1,ymm4,ymm10
  404abb:	c5 fc 29 8c 24 a8 02 	vmovaps YMMWORD PTR [rsp+0x2a8],ymm1
  404ac2:	00 00 
  404ac4:	c4 e2 7d 18 3c 01    	vbroadcastss ymm7,DWORD PTR [rcx+rax*1]
  404aca:	48 8b 8c 24 f0 01 00 	mov    rcx,QWORD PTR [rsp+0x1f0]
  404ad1:	00 
  404ad2:	c4 62 45 b8 e0       	vfmadd231ps ymm12,ymm7,ymm0
  404ad7:	c4 e2 7d 18 0c 01    	vbroadcastss ymm1,DWORD PTR [rcx+rax*1]
  404add:	48 8b 8c 24 f8 01 00 	mov    rcx,QWORD PTR [rsp+0x1f8]
  404ae4:	00 
  404ae5:	c4 62 75 b8 f8       	vfmadd231ps ymm15,ymm1,ymm0
  404aea:	c4 e2 2d a8 8c 24 48 	vfmadd213ps ymm1,ymm10,YMMWORD PTR [rsp+0x348]
  404af1:	03 00 00 
  404af4:	c4 c2 35 98 fa       	vfmadd132ps ymm7,ymm9,ymm10
  404af9:	c5 7c 10 0c 13       	vmovups ymm9,YMMWORD PTR [rbx+rdx*1]
  404afe:	c4 62 35 b8 a4 24 68 	vfmadd231ps ymm12,ymm9,YMMWORD PTR [rsp+0x368]
  404b05:	03 00 00 
  404b08:	c5 fc 29 8c 24 48 03 	vmovaps YMMWORD PTR [rsp+0x348],ymm1
  404b0f:	00 00 
  404b11:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  404b17:	48 8b 8c 24 00 02 00 	mov    rcx,QWORD PTR [rsp+0x200]
  404b1e:	00 
  404b1f:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  404b24:	c4 e2 7d 18 0c 01    	vbroadcastss ymm1,DWORD PTR [rcx+rax*1]
  404b2a:	48 8b 8c 24 08 02 00 	mov    rcx,QWORD PTR [rsp+0x208]
  404b31:	00 
  404b32:	c4 e2 75 b8 e8       	vfmadd231ps ymm5,ymm1,ymm0
  404b37:	c4 e2 2d a8 8c 24 08 	vfmadd213ps ymm1,ymm10,YMMWORD PTR [rsp+0x308]
  404b3e:	03 00 00 
  404b41:	c4 e2 7d 18 24 01    	vbroadcastss ymm4,DWORD PTR [rcx+rax*1]
  404b47:	c4 e2 2d a8 94 24 28 	vfmadd213ps ymm2,ymm10,YMMWORD PTR [rsp+0x328]
  404b4e:	03 00 00 
  404b51:	c4 e2 5d a8 84 24 e8 	vfmadd213ps ymm0,ymm4,YMMWORD PTR [rsp+0x2e8]
  404b58:	02 00 00 
  404b5b:	c4 62 5d a8 94 24 c8 	vfmadd213ps ymm10,ymm4,YMMWORD PTR [rsp+0x2c8]
  404b62:	02 00 00 
  404b65:	c5 fc 10 64 13 20    	vmovups ymm4,YMMWORD PTR [rbx+rdx*1+0x20]
  404b6b:	c4 c2 4d b8 e9       	vfmadd231ps ymm5,ymm6,ymm9
  404b70:	c4 e2 75 98 f4       	vfmadd132ps ymm6,ymm1,ymm4
  404b75:	c4 42 65 b8 d9       	vfmadd231ps ymm11,ymm3,ymm9
  404b7a:	c4 e2 5d a8 9c 24 a8 	vfmadd213ps ymm3,ymm4,YMMWORD PTR [rsp+0x2a8]
  404b81:	02 00 00 
  404b84:	c4 e2 5d b8 bc 24 68 	vfmadd231ps ymm7,ymm4,YMMWORD PTR [rsp+0x368]
  404b8b:	03 00 00 
  404b8e:	48 8b 8c 24 10 02 00 	mov    rcx,QWORD PTR [rsp+0x210]
  404b95:	00 
  404b96:	c4 42 3d b8 e9       	vfmadd231ps ymm13,ymm8,ymm9
  404b9b:	c4 e2 3d b8 d4       	vfmadd231ps ymm2,ymm8,ymm4
  404ba0:	c5 7c 28 c6          	vmovaps ymm8,ymm6
  404ba4:	c4 e2 7d 18 34 01    	vbroadcastss ymm6,DWORD PTR [rcx+rax*1]
  404baa:	48 8b 8c 24 18 02 00 	mov    rcx,QWORD PTR [rsp+0x218]
  404bb1:	00 
  404bb2:	c4 42 0d b8 f9       	vfmadd231ps ymm15,ymm14,ymm9
  404bb7:	c4 62 5d a8 b4 24 48 	vfmadd213ps ymm14,ymm4,YMMWORD PTR [rsp+0x348]
  404bbe:	03 00 00 
  404bc1:	c4 62 7d 98 ce       	vfmadd132ps ymm9,ymm0,ymm6
  404bc6:	c4 e2 2d 98 e6       	vfmadd132ps ymm4,ymm10,ymm6
  404bcb:	c4 c1 7c 10 04 17    	vmovups ymm0,YMMWORD PTR [r15+rdx*1]
  404bd1:	c4 e2 7d 18 34 01    	vbroadcastss ymm6,DWORD PTR [rcx+rax*1]
  404bd7:	c4 41 7c 10 54 17 20 	vmovups ymm10,YMMWORD PTR [r15+rdx*1+0x20]
  404bde:	c4 62 4d b8 d8       	vfmadd231ps ymm11,ymm6,ymm0
  404be3:	c4 c2 65 98 f2       	vfmadd132ps ymm6,ymm3,ymm10
  404be8:	48 8b 8c 24 20 02 00 	mov    rcx,QWORD PTR [rsp+0x220]
  404bef:	00 
  404bf0:	c5 7c 29 e3          	vmovaps ymm3,ymm12
  404bf4:	c5 fc 29 b4 24 68 03 	vmovaps YMMWORD PTR [rsp+0x368],ymm6
  404bfb:	00 00 
  404bfd:	c4 e2 7d 18 34 01    	vbroadcastss ymm6,DWORD PTR [rcx+rax*1]
  404c03:	48 8b 8c 24 28 02 00 	mov    rcx,QWORD PTR [rsp+0x228]
  404c0a:	00 
  404c0b:	c4 c2 4d b8 fa       	vfmadd231ps ymm7,ymm6,ymm10
  404c10:	c4 e2 4d b8 d8       	vfmadd231ps ymm3,ymm6,ymm0
  404c15:	c5 fc 29 bc 24 48 03 	vmovaps YMMWORD PTR [rsp+0x348],ymm7
  404c1c:	00 00 
  404c1e:	c4 e2 7d 18 0c 01    	vbroadcastss ymm1,DWORD PTR [rcx+rax*1]
  404c24:	48 8b 8c 24 30 02 00 	mov    rcx,QWORD PTR [rsp+0x230]
  404c2b:	00 
  404c2c:	c4 42 75 b8 f2       	vfmadd231ps ymm14,ymm1,ymm10
  404c31:	c4 62 75 b8 f8       	vfmadd231ps ymm15,ymm1,ymm0
  404c36:	c5 7c 29 b4 24 28 03 	vmovaps YMMWORD PTR [rsp+0x328],ymm14
  404c3d:	00 00 
  404c3f:	c4 62 7d 18 24 01    	vbroadcastss ymm12,DWORD PTR [rcx+rax*1]
  404c45:	48 8b 8c 24 38 02 00 	mov    rcx,QWORD PTR [rsp+0x238]
  404c4c:	00 
  404c4d:	c4 c2 1d b8 d2       	vfmadd231ps ymm2,ymm12,ymm10
  404c52:	c4 62 1d b8 e8       	vfmadd231ps ymm13,ymm12,ymm0
  404c57:	c5 fc 29 94 24 08 03 	vmovaps YMMWORD PTR [rsp+0x308],ymm2
  404c5e:	00 00 
  404c60:	c4 62 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [rcx+rax*1]
  404c66:	48 8b 8c 24 40 02 00 	mov    rcx,QWORD PTR [rsp+0x240]
  404c6d:	00 
  404c6e:	c4 e2 0d b8 e8       	vfmadd231ps ymm5,ymm14,ymm0
  404c73:	c5 fc 29 ac 24 e8 02 	vmovaps YMMWORD PTR [rsp+0x2e8],ymm5
  404c7a:	00 00 
  404c7c:	c5 7c 29 c5          	vmovaps ymm5,ymm8
  404c80:	c4 c2 0d b8 ea       	vfmadd231ps ymm5,ymm14,ymm10
  404c85:	c5 fc 29 ac 24 c8 02 	vmovaps YMMWORD PTR [rsp+0x2c8],ymm5
  404c8c:	00 00 
  404c8e:	c4 e2 7d 18 3c 01    	vbroadcastss ymm7,DWORD PTR [rcx+rax*1]
  404c94:	48 8b 8c 24 48 02 00 	mov    rcx,QWORD PTR [rsp+0x248]
  404c9b:	00 
  404c9c:	c4 e2 35 98 c7       	vfmadd132ps ymm0,ymm9,ymm7
  404ca1:	c4 41 7c 28 ca       	vmovaps ymm9,ymm10
  404ca6:	c4 62 5d 98 cf       	vfmadd132ps ymm9,ymm4,ymm7
  404cab:	c4 c1 7c 10 64 16 20 	vmovups ymm4,YMMWORD PTR [r14+rdx*1+0x20]
  404cb2:	c5 fc 29 84 24 a8 02 	vmovaps YMMWORD PTR [rsp+0x2a8],ymm0
  404cb9:	00 00 
  404cbb:	c5 7c 29 8c 24 88 02 	vmovaps YMMWORD PTR [rsp+0x288],ymm9
  404cc2:	00 00 
  404cc4:	c4 e2 7d 18 04 01    	vbroadcastss ymm0,DWORD PTR [rcx+rax*1]
  404cca:	c4 41 7c 10 0c 16    	vmovups ymm9,YMMWORD PTR [r14+rdx*1]
  404cd0:	c4 42 7d b8 d9       	vfmadd231ps ymm11,ymm0,ymm9
  404cd5:	c4 e2 5d a8 84 24 68 	vfmadd213ps ymm0,ymm4,YMMWORD PTR [rsp+0x368]
  404cdc:	03 00 00 
  404cdf:	c5 7c 29 9c 24 68 02 	vmovaps YMMWORD PTR [rsp+0x268],ymm11
  404ce6:	00 00 
  404ce8:	c5 fc 29 84 24 68 03 	vmovaps YMMWORD PTR [rsp+0x368],ymm0
  404cef:	00 00 
  404cf1:	48 8b 8c 24 50 02 00 	mov    rcx,QWORD PTR [rsp+0x250]
  404cf8:	00 
  404cf9:	c4 41 7c 10 1c 12    	vmovups ymm11,YMMWORD PTR [r10+rdx*1]
  404cff:	c4 e2 7d 18 04 01    	vbroadcastss ymm0,DWORD PTR [rcx+rax*1]
  404d05:	48 8b 8c 24 58 02 00 	mov    rcx,QWORD PTR [rsp+0x258]
  404d0c:	00 
  404d0d:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  404d11:	c4 e2 5d a8 94 24 48 	vfmadd213ps ymm2,ymm4,YMMWORD PTR [rsp+0x348]
  404d18:	03 00 00 
  404d1b:	c4 c2 7d b8 d9       	vfmadd231ps ymm3,ymm0,ymm9
  404d20:	c5 fc 28 84 24 e8 02 	vmovaps ymm0,YMMWORD PTR [rsp+0x2e8]
  404d27:	00 00 
  404d29:	c5 fc 29 94 24 48 03 	vmovaps YMMWORD PTR [rsp+0x348],ymm2
  404d30:	00 00 
  404d32:	c4 e2 7d 18 2c 01    	vbroadcastss ymm5,DWORD PTR [rcx+rax*1]
  404d38:	48 8b 8c 24 60 02 00 	mov    rcx,QWORD PTR [rsp+0x260]
  404d3f:	00 
  404d40:	c5 7c 29 fa          	vmovaps ymm2,ymm15
  404d44:	c4 62 7d 18 04 01    	vbroadcastss ymm8,DWORD PTR [rcx+rax*1]
  404d4a:	48 8b 8c 24 40 01 00 	mov    rcx,QWORD PTR [rsp+0x140]
  404d51:	00 
  404d52:	c4 42 3d b8 e9       	vfmadd231ps ymm13,ymm8,ymm9
  404d57:	c4 c2 55 b8 d1       	vfmadd231ps ymm2,ymm5,ymm9
  404d5c:	c4 e2 5d a8 ac 24 28 	vfmadd213ps ymm5,ymm4,YMMWORD PTR [rsp+0x328]
  404d63:	03 00 00 
  404d66:	c4 62 5d a8 84 24 08 	vfmadd213ps ymm8,ymm4,YMMWORD PTR [rsp+0x308]
  404d6d:	03 00 00 
  404d70:	c5 7c 28 bc 24 48 03 	vmovaps ymm15,YMMWORD PTR [rsp+0x348]
  404d77:	00 00 
  404d79:	c5 7c 29 ac 24 28 03 	vmovaps YMMWORD PTR [rsp+0x328],ymm13
  404d80:	00 00 
  404d82:	c4 62 7d 18 2c 06    	vbroadcastss ymm13,DWORD PTR [rsi+rax*1]
  404d88:	c4 62 7d 18 14 01    	vbroadcastss ymm10,DWORD PTR [rcx+rax*1]
  404d8e:	c4 c2 15 b8 c1       	vfmadd231ps ymm0,ymm13,ymm9
  404d93:	c4 62 2d a8 8c 24 a8 	vfmadd213ps ymm9,ymm10,YMMWORD PTR [rsp+0x2a8]
  404d9a:	02 00 00 
  404d9d:	c4 62 5d a8 94 24 88 	vfmadd213ps ymm10,ymm4,YMMWORD PTR [rsp+0x288]
  404da4:	02 00 00 
  404da7:	c4 62 5d a8 ac 24 c8 	vfmadd213ps ymm13,ymm4,YMMWORD PTR [rsp+0x2c8]
  404dae:	02 00 00 
  404db1:	c4 c2 75 b8 db       	vfmadd231ps ymm3,ymm1,ymm11
  404db6:	c4 c2 45 b8 c3       	vfmadd231ps ymm0,ymm7,ymm11
  404dbb:	c5 fc 28 a4 24 68 02 	vmovaps ymm4,YMMWORD PTR [rsp+0x268]
  404dc2:	00 00 
  404dc4:	c5 7c 29 94 24 08 03 	vmovaps YMMWORD PTR [rsp+0x308],ymm10
  404dcb:	00 00 
  404dcd:	c4 41 7c 10 54 12 20 	vmovups ymm10,YMMWORD PTR [r10+rdx*1+0x20]
  404dd4:	c4 c2 4d b8 e3       	vfmadd231ps ymm4,ymm6,ymm11
  404dd9:	c4 42 75 b8 fa       	vfmadd231ps ymm15,ymm1,ymm10
  404dde:	c4 c2 15 98 fa       	vfmadd132ps ymm7,ymm13,ymm10
  404de3:	c5 fc 28 8c 24 28 03 	vmovaps ymm1,YMMWORD PTR [rsp+0x328]
  404dea:	00 00 
  404dec:	c4 62 7d 18 2c 07    	vbroadcastss ymm13,DWORD PTR [rdi+rax*1]
  404df2:	c4 c2 0d b8 cb       	vfmadd231ps ymm1,ymm14,ymm11
  404df7:	c4 c2 1d b8 d3       	vfmadd231ps ymm2,ymm12,ymm11
  404dfc:	c4 42 35 98 dd       	vfmadd132ps ymm11,ymm9,ymm13
  404e01:	48 83 c0 04          	add    rax,0x4
  404e05:	c4 42 0d b8 c2       	vfmadd231ps ymm8,ymm14,ymm10
  404e0a:	c4 e2 2d a8 b4 24 68 	vfmadd213ps ymm6,ymm10,YMMWORD PTR [rsp+0x368]
  404e11:	03 00 00 
  404e14:	c4 c2 1d b8 ea       	vfmadd231ps ymm5,ymm12,ymm10
  404e19:	c4 41 7c 28 f3       	vmovaps ymm14,ymm11
  404e1e:	c4 62 15 a8 94 24 08 	vfmadd213ps ymm10,ymm13,YMMWORD PTR [rsp+0x308]
  404e25:	03 00 00 
  404e28:	48 03 94 24 38 01 00 	add    rdx,QWORD PTR [rsp+0x138]
  404e2f:	00 
  404e30:	48 39 84 24 30 01 00 	cmp    QWORD PTR [rsp+0x130],rax
  404e37:	00 
  404e38:	0f 85 32 f9 ff ff    	jne    404770 <channel_nhwc_s2+0x6c0>
  404e3e:	48 8b 8c 24 18 01 00 	mov    rcx,QWORD PTR [rsp+0x118]
  404e45:	00 
  404e46:	48 8b b4 24 10 01 00 	mov    rsi,QWORD PTR [rsp+0x110]
  404e4d:	00 
  404e4e:	c4 41 7c 28 e2       	vmovaps ymm12,ymm10
  404e53:	48 8b 84 24 08 01 00 	mov    rax,QWORD PTR [rsp+0x108]
  404e5a:	00 
  404e5b:	48 01 b4 24 48 01 00 	add    QWORD PTR [rsp+0x148],rsi
  404e62:	00 
  404e63:	c5 fc 11 24 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm4
  404e68:	c5 fc 11 74 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm6
  404e6e:	48 8b 84 24 00 01 00 	mov    rax,QWORD PTR [rsp+0x100]
  404e75:	00 
  404e76:	48 01 b4 24 50 01 00 	add    QWORD PTR [rsp+0x150],rsi
  404e7d:	00 
  404e7e:	c5 fc 11 1c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm3
  404e83:	c5 7c 11 7c 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm15
  404e89:	48 8b 84 24 f8 00 00 	mov    rax,QWORD PTR [rsp+0xf8]
  404e90:	00 
  404e91:	48 01 b4 24 58 01 00 	add    QWORD PTR [rsp+0x158],rsi
  404e98:	00 
  404e99:	c5 fc 11 14 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm2
  404e9e:	c5 fc 11 6c 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm5
  404ea4:	48 8b 84 24 f0 00 00 	mov    rax,QWORD PTR [rsp+0xf0]
  404eab:	00 
  404eac:	48 01 b4 24 60 01 00 	add    QWORD PTR [rsp+0x160],rsi
  404eb3:	00 
  404eb4:	c5 fc 11 0c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm1
  404eb9:	c5 7c 11 44 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm8
  404ebf:	48 8b 84 24 e8 00 00 	mov    rax,QWORD PTR [rsp+0xe8]
  404ec6:	00 
  404ec7:	48 01 b4 24 68 01 00 	add    QWORD PTR [rsp+0x168],rsi
  404ece:	00 
  404ecf:	c5 fc 11 04 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm0
  404ed4:	c5 fc 11 7c 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm7
  404eda:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  404ee1:	00 
  404ee2:	48 01 b4 24 70 01 00 	add    QWORD PTR [rsp+0x170],rsi
  404ee9:	00 
  404eea:	c5 7c 11 34 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm14
  404eef:	c5 7c 11 64 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm12
  404ef5:	48 01 b4 24 78 01 00 	add    QWORD PTR [rsp+0x178],rsi
  404efc:	00 
  404efd:	48 01 b4 24 80 01 00 	add    QWORD PTR [rsp+0x180],rsi
  404f04:	00 
  404f05:	48 01 b4 24 88 01 00 	add    QWORD PTR [rsp+0x188],rsi
  404f0c:	00 
  404f0d:	48 01 b4 24 90 01 00 	add    QWORD PTR [rsp+0x190],rsi
  404f14:	00 
  404f15:	48 01 b4 24 98 01 00 	add    QWORD PTR [rsp+0x198],rsi
  404f1c:	00 
  404f1d:	48 01 b4 24 a0 01 00 	add    QWORD PTR [rsp+0x1a0],rsi
  404f24:	00 
  404f25:	48 01 b4 24 a8 01 00 	add    QWORD PTR [rsp+0x1a8],rsi
  404f2c:	00 
  404f2d:	48 01 b4 24 b0 01 00 	add    QWORD PTR [rsp+0x1b0],rsi
  404f34:	00 
  404f35:	48 01 b4 24 b8 01 00 	add    QWORD PTR [rsp+0x1b8],rsi
  404f3c:	00 
  404f3d:	48 01 b4 24 c0 01 00 	add    QWORD PTR [rsp+0x1c0],rsi
  404f44:	00 
  404f45:	48 01 b4 24 c8 01 00 	add    QWORD PTR [rsp+0x1c8],rsi
  404f4c:	00 
  404f4d:	48 01 b4 24 d0 01 00 	add    QWORD PTR [rsp+0x1d0],rsi
  404f54:	00 
  404f55:	48 01 b4 24 d8 01 00 	add    QWORD PTR [rsp+0x1d8],rsi
  404f5c:	00 
  404f5d:	48 01 b4 24 e0 01 00 	add    QWORD PTR [rsp+0x1e0],rsi
  404f64:	00 
  404f65:	48 01 b4 24 e8 01 00 	add    QWORD PTR [rsp+0x1e8],rsi
  404f6c:	00 
  404f6d:	48 01 b4 24 f0 01 00 	add    QWORD PTR [rsp+0x1f0],rsi
  404f74:	00 
  404f75:	48 01 b4 24 f8 01 00 	add    QWORD PTR [rsp+0x1f8],rsi
  404f7c:	00 
  404f7d:	48 01 b4 24 00 02 00 	add    QWORD PTR [rsp+0x200],rsi
  404f84:	00 
  404f85:	48 01 b4 24 08 02 00 	add    QWORD PTR [rsp+0x208],rsi
  404f8c:	00 
  404f8d:	48 01 b4 24 10 02 00 	add    QWORD PTR [rsp+0x210],rsi
  404f94:	00 
  404f95:	48 01 b4 24 18 02 00 	add    QWORD PTR [rsp+0x218],rsi
  404f9c:	00 
  404f9d:	48 01 b4 24 20 02 00 	add    QWORD PTR [rsp+0x220],rsi
  404fa4:	00 
  404fa5:	48 01 b4 24 28 02 00 	add    QWORD PTR [rsp+0x228],rsi
  404fac:	00 
  404fad:	48 01 b4 24 30 02 00 	add    QWORD PTR [rsp+0x230],rsi
  404fb4:	00 
  404fb5:	48 01 b4 24 38 02 00 	add    QWORD PTR [rsp+0x238],rsi
  404fbc:	00 
  404fbd:	48 01 b4 24 40 02 00 	add    QWORD PTR [rsp+0x240],rsi
  404fc4:	00 
  404fc5:	48 01 b4 24 48 02 00 	add    QWORD PTR [rsp+0x248],rsi
  404fcc:	00 
  404fcd:	48 01 b4 24 50 02 00 	add    QWORD PTR [rsp+0x250],rsi
  404fd4:	00 
  404fd5:	48 01 b4 24 58 02 00 	add    QWORD PTR [rsp+0x258],rsi
  404fdc:	00 
  404fdd:	48 01 b4 24 60 02 00 	add    QWORD PTR [rsp+0x260],rsi
  404fe4:	00 
  404fe5:	48 01 b4 24 20 01 00 	add    QWORD PTR [rsp+0x120],rsi
  404fec:	00 
  404fed:	48 01 b4 24 28 01 00 	add    QWORD PTR [rsp+0x128],rsi
  404ff4:	00 
  404ff5:	48 01 f7             	add    rdi,rsi
  404ff8:	48 03 8c 24 d0 00 00 	add    rcx,QWORD PTR [rsp+0xd0]
  404fff:	00 
  405000:	ff 8c 24 dc 00 00 00 	dec    DWORD PTR [rsp+0xdc]
  405007:	0f 85 ed f6 ff ff    	jne    4046fa <channel_nhwc_s2+0x64a>
  40500d:	48 83 84 24 08 01 00 	add    QWORD PTR [rsp+0x108],0x40
  405014:	00 40 
  405016:	48 83 84 24 00 01 00 	add    QWORD PTR [rsp+0x100],0x40
  40501d:	00 40 
  40501f:	48 83 84 24 f8 00 00 	add    QWORD PTR [rsp+0xf8],0x40
  405026:	00 40 
  405028:	48 83 84 24 f0 00 00 	add    QWORD PTR [rsp+0xf0],0x40
  40502f:	00 40 
  405031:	48 8b 84 24 08 01 00 	mov    rax,QWORD PTR [rsp+0x108]
  405038:	00 
  405039:	48 83 84 24 e8 00 00 	add    QWORD PTR [rsp+0xe8],0x40
  405040:	00 40 
  405042:	48 83 84 24 e0 00 00 	add    QWORD PTR [rsp+0xe0],0x40
  405049:	00 40 
  40504b:	49 83 c5 40          	add    r13,0x40
  40504f:	49 83 c0 40          	add    r8,0x40
  405053:	49 83 c1 40          	add    r9,0x40
  405057:	49 83 c3 40          	add    r11,0x40
  40505b:	49 83 c4 40          	add    r12,0x40
  40505f:	48 83 c3 40          	add    rbx,0x40
  405063:	49 83 c7 40          	add    r15,0x40
  405067:	49 83 c6 40          	add    r14,0x40
  40506b:	49 83 c2 40          	add    r10,0x40
  40506f:	48 3b 44 24 90       	cmp    rax,QWORD PTR [rsp-0x70]
  405074:	0f 85 63 f4 ff ff    	jne    4044dd <channel_nhwc_s2+0x42d>
  40507a:	c5 f8 77             	vzeroupper 
  40507d:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  405081:	5b                   	pop    rbx
  405082:	41 5c                	pop    r12
  405084:	41 5d                	pop    r13
  405086:	41 5e                	pop    r14
  405088:	41 5f                	pop    r15
  40508a:	5d                   	pop    rbp
  40508b:	c3                   	ret    
  40508c:	c5 d0 57 ed          	vxorps xmm5,xmm5,xmm5
  405090:	c5 7c 28 e5          	vmovaps ymm12,ymm5
  405094:	c5 7c 28 f5          	vmovaps ymm14,ymm5
  405098:	c5 fc 28 fd          	vmovaps ymm7,ymm5
  40509c:	c5 fc 28 c5          	vmovaps ymm0,ymm5
  4050a0:	c5 7c 28 c5          	vmovaps ymm8,ymm5
  4050a4:	c5 fc 28 cd          	vmovaps ymm1,ymm5
  4050a8:	c5 fc 28 d5          	vmovaps ymm2,ymm5
  4050ac:	c5 7c 28 fd          	vmovaps ymm15,ymm5
  4050b0:	c5 fc 28 dd          	vmovaps ymm3,ymm5
  4050b4:	c5 fc 28 f5          	vmovaps ymm6,ymm5
  4050b8:	c5 fc 28 e5          	vmovaps ymm4,ymm5
  4050bc:	e9 92 fd ff ff       	jmp    404e53 <channel_nhwc_s2+0xda3>
  4050c1:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  4050c8:	00 00 00 00 
  4050cc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

00000000004050d0 <channel_nhwc_ci_inner_s1>:
  4050d0:	55                   	push   rbp
  4050d1:	48 89 e5             	mov    rbp,rsp
  4050d4:	41 57                	push   r15
  4050d6:	41 56                	push   r14
  4050d8:	41 55                	push   r13
  4050da:	41 54                	push   r12
  4050dc:	53                   	push   rbx
  4050dd:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  4050e1:	48 81 ec 08 02 00 00 	sub    rsp,0x208
  4050e8:	48 89 bc 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],rdi
  4050ef:	00 
  4050f0:	45 85 c0             	test   r8d,r8d
  4050f3:	0f 8e ac 0e 00 00    	jle    405fa5 <channel_nhwc_ci_inner_s1+0xed5>
  4050f9:	48 89 d0             	mov    rax,rdx
  4050fc:	48 89 94 24 58 01 00 	mov    QWORD PTR [rsp+0x158],rdx
  405103:	00 
  405104:	49 63 d0             	movsxd rdx,r8d
  405107:	4c 8d 24 95 00 00 00 	lea    r12,[rdx*4+0x0]
  40510e:	00 
  40510f:	4c 01 e0             	add    rax,r12
  405112:	48 89 84 24 50 01 00 	mov    QWORD PTR [rsp+0x150],rax
  405119:	00 
  40511a:	4c 01 e0             	add    rax,r12
  40511d:	48 89 84 24 48 01 00 	mov    QWORD PTR [rsp+0x148],rax
  405124:	00 
  405125:	4c 01 e0             	add    rax,r12
  405128:	48 89 84 24 40 01 00 	mov    QWORD PTR [rsp+0x140],rax
  40512f:	00 
  405130:	4c 01 e0             	add    rax,r12
  405133:	4c 63 e9             	movsxd r13,ecx
  405136:	48 89 84 24 38 01 00 	mov    QWORD PTR [rsp+0x138],rax
  40513d:	00 
  40513e:	4c 01 e0             	add    rax,r12
  405141:	4a 8d 1c ed 00 00 00 	lea    rbx,[r13*8+0x0]
  405148:	00 
  405149:	48 89 84 24 30 01 00 	mov    QWORD PTR [rsp+0x130],rax
  405150:	00 
  405151:	48 89 d0             	mov    rax,rdx
  405154:	48 0f af c3          	imul   rax,rbx
  405158:	4b 8d 7c 2d 00       	lea    rdi,[r13+r13*1+0x0]
  40515d:	4e 8d 0c 2f          	lea    r9,[rdi+r13*1]
  405161:	48 8d 04 86          	lea    rax,[rsi+rax*4]
  405165:	48 89 84 24 08 01 00 	mov    QWORD PTR [rsp+0x108],rax
  40516c:	00 
  40516d:	48 89 d0             	mov    rax,rdx
  405170:	49 0f af c5          	imul   rax,r13
  405174:	4f 8d 3c 09          	lea    r15,[r9+r9*1]
  405178:	89 8c 24 7c 01 00 00 	mov    DWORD PTR [rsp+0x17c],ecx
  40517f:	48 6b c0 1c          	imul   rax,rax,0x1c
  405183:	4a 8d 0c ad 00 00 00 	lea    rcx,[r13*4+0x0]
  40518a:	00 
  40518b:	4c 89 bc 24 e0 00 00 	mov    QWORD PTR [rsp+0xe0],r15
  405192:	00 
  405193:	48 01 f0             	add    rax,rsi
  405196:	48 89 84 24 10 01 00 	mov    QWORD PTR [rsp+0x110],rax
  40519d:	00 
  40519e:	4c 89 f8             	mov    rax,r15
  4051a1:	48 0f af c2          	imul   rax,rdx
  4051a5:	4e 8d 34 29          	lea    r14,[rcx+r13*1]
  4051a9:	48 89 8c 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],rcx
  4051b0:	00 
  4051b1:	4c 8d 3c 86          	lea    r15,[rsi+rax*4]
  4051b5:	4c 89 bc 24 20 01 00 	mov    QWORD PTR [rsp+0x120],r15
  4051bc:	00 
  4051bd:	49 89 d7             	mov    r15,rdx
  4051c0:	4d 0f af fe          	imul   r15,r14
  4051c4:	48 0f af ca          	imul   rcx,rdx
  4051c8:	4c 63 55 10          	movsxd r10,DWORD PTR [rbp+0x10]
  4051cc:	4e 8d 3c be          	lea    r15,[rsi+r15*4]
  4051d0:	4c 89 bc 24 00 01 00 	mov    QWORD PTR [rsp+0x100],r15
  4051d7:	00 
  4051d8:	4c 8d 3c 8e          	lea    r15,[rsi+rcx*4]
  4051dc:	4c 89 bc 24 f8 00 00 	mov    QWORD PTR [rsp+0xf8],r15
  4051e3:	00 
  4051e4:	49 89 d7             	mov    r15,rdx
  4051e7:	48 0f af d7          	imul   rdx,rdi
  4051eb:	4d 0f af f9          	imul   r15,r9
  4051ef:	41 8d 40 ff          	lea    eax,[r8-0x1]
  4051f3:	c1 e8 04             	shr    eax,0x4
  4051f6:	4f 8d 1c 12          	lea    r11,[r10+r10*1]
  4051fa:	48 8d 14 96          	lea    rdx,[rsi+rdx*4]
  4051fe:	48 c1 e0 06          	shl    rax,0x6
  405202:	4e 8d 3c be          	lea    r15,[rsi+r15*4]
  405206:	48 89 94 24 18 01 00 	mov    QWORD PTR [rsp+0x118],rdx
  40520d:	00 
  40520e:	48 89 b4 24 68 01 00 	mov    QWORD PTR [rsp+0x168],rsi
  405215:	00 
  405216:	48 8d 14 0e          	lea    rdx,[rsi+rcx*1]
  40521a:	48 8d 74 06 40       	lea    rsi,[rsi+rax*1+0x40]
  40521f:	49 8d 43 03          	lea    rax,[r11+0x3]
  405223:	48 89 74 24 a0       	mov    QWORD PTR [rsp-0x60],rsi
  405228:	48 89 c6             	mov    rsi,rax
  40522b:	49 8d 43 02          	lea    rax,[r11+0x2]
  40522f:	48 89 94 24 e8 00 00 	mov    QWORD PTR [rsp+0xe8],rdx
  405236:	00 
  405237:	48 89 c2             	mov    rdx,rax
  40523a:	49 8d 43 04          	lea    rax,[r11+0x4]
  40523e:	4c 89 bc 24 f0 00 00 	mov    QWORD PTR [rsp+0xf0],r15
  405245:	00 
  405246:	49 89 c7             	mov    r15,rax
  405249:	49 0f af f5          	imul   rsi,r13
  40524d:	4d 0f af fd          	imul   r15,r13
  405251:	49 0f af d5          	imul   rdx,r13
  405255:	48 89 74 24 a8       	mov    QWORD PTR [rsp-0x58],rsi
  40525a:	4c 89 7c 24 b0       	mov    QWORD PTR [rsp-0x50],r15
  40525f:	4c 8d 3c 3e          	lea    r15,[rsi+rdi*1]
  405263:	4c 89 f9             	mov    rcx,r15
  405266:	48 2b 8c 24 c8 00 00 	sub    rcx,QWORD PTR [rsp+0xc8]
  40526d:	00 
  40526e:	4a 8d 34 cd 00 00 00 	lea    rsi,[r9*8+0x0]
  405275:	00 
  405276:	8b 84 24 7c 01 00 00 	mov    eax,DWORD PTR [rsp+0x17c]
  40527d:	48 89 b4 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],rsi
  405284:	00 
  405285:	48 89 ce             	mov    rsi,rcx
  405288:	48 8b 8c 24 c0 00 00 	mov    rcx,QWORD PTR [rsp+0xc0]
  40528f:	00 
  405290:	ff c8                	dec    eax
  405292:	48 89 54 24 18       	mov    QWORD PTR [rsp+0x18],rdx
  405297:	48 8d 51 04          	lea    rdx,[rcx+0x4]
  40529b:	48 89 c1             	mov    rcx,rax
  40529e:	48 89 f0             	mov    rax,rsi
  4052a1:	48 01 c8             	add    rax,rcx
  4052a4:	48 8d 04 82          	lea    rax,[rdx+rax*4]
  4052a8:	48 89 44 24 c0       	mov    QWORD PTR [rsp-0x40],rax
  4052ad:	48 89 f0             	mov    rax,rsi
  4052b0:	4c 29 e8             	sub    rax,r13
  4052b3:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
  4052ba:	00 
  4052bb:	48 8d 04 08          	lea    rax,[rax+rcx*1]
  4052bf:	48 89 b4 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],rsi
  4052c6:	00 
  4052c7:	48 8d 34 82          	lea    rsi,[rdx+rax*4]
  4052cb:	49 8d 42 03          	lea    rax,[r10+0x3]
  4052cf:	49 0f af c5          	imul   rax,r13
  4052d3:	4c 89 7c 24 b8       	mov    QWORD PTR [rsp-0x48],r15
  4052d8:	48 89 74 24 c8       	mov    QWORD PTR [rsp-0x38],rsi
  4052dd:	48 89 44 24 d0       	mov    QWORD PTR [rsp-0x30],rax
  4052e2:	4c 29 e8             	sub    rax,r13
  4052e5:	48 8d 34 38          	lea    rsi,[rax+rdi*1]
  4052e9:	48 89 74 24 e0       	mov    QWORD PTR [rsp-0x20],rsi
  4052ee:	4c 01 ee             	add    rsi,r13
  4052f1:	48 89 74 24 20       	mov    QWORD PTR [rsp+0x20],rsi
  4052f6:	4c 29 ce             	sub    rsi,r9
  4052f9:	48 89 44 24 d8       	mov    QWORD PTR [rsp-0x28],rax
  4052fe:	48 8d 04 0e          	lea    rax,[rsi+rcx*1]
  405302:	48 8d 04 82          	lea    rax,[rdx+rax*4]
  405306:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  40530b:	48 89 f0             	mov    rax,rsi
  40530e:	4c 29 e8             	sub    rax,r13
  405311:	48 89 84 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],rax
  405318:	00 
  405319:	48 01 c8             	add    rax,rcx
  40531c:	48 8d 04 82          	lea    rax,[rdx+rax*4]
  405320:	48 89 44 24 f0       	mov    QWORD PTR [rsp-0x10],rax
  405325:	48 8b 84 24 d0 00 00 	mov    rax,QWORD PTR [rsp+0xd0]
  40532c:	00 
  40532d:	4c 29 e8             	sub    rax,r13
  405330:	48 89 84 24 90 00 00 	mov    QWORD PTR [rsp+0x90],rax
  405337:	00 
  405338:	48 01 c8             	add    rax,rcx
  40533b:	48 8d 04 82          	lea    rax,[rdx+rax*4]
  40533f:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  405344:	48 8d 04 39          	lea    rax,[rcx+rdi*1]
  405348:	48 8d 3c 82          	lea    rdi,[rdx+rax*4]
  40534c:	4a 8d 04 29          	lea    rax,[rcx+r13*1]
  405350:	48 89 3c 24          	mov    QWORD PTR [rsp],rdi
  405354:	48 8d 3c 82          	lea    rdi,[rdx+rax*4]
  405358:	43 8d 04 40          	lea    eax,[r8+r8*2]
  40535c:	01 c0                	add    eax,eax
  40535e:	48 89 7c 24 08       	mov    QWORD PTR [rsp+0x8],rdi
  405363:	48 98                	cdqe   
  405365:	48 8d 3c 8a          	lea    rdi,[rdx+rcx*4]
  405369:	48 89 7c 24 10       	mov    QWORD PTR [rsp+0x10],rdi
  40536e:	48 8d 3c 85 00 00 00 	lea    rdi,[rax*4+0x0]
  405375:	00 
  405376:	48 8b 84 24 c0 00 00 	mov    rax,QWORD PTR [rsp+0xc0]
  40537d:	00 
  40537e:	4c 8b 84 24 c8 00 00 	mov    r8,QWORD PTR [rsp+0xc8]
  405385:	00 
  405386:	48 89 bc 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],rdi
  40538d:	00 
  40538e:	48 89 c7             	mov    rdi,rax
  405391:	4c 01 c7             	add    rdi,r8
  405394:	48 89 bc 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rdi
  40539b:	00 
  40539c:	48 89 df             	mov    rdi,rbx
  40539f:	4a 8d 14 95 00 00 00 	lea    rdx,[r10*4+0x0]
  4053a6:	00 
  4053a7:	48 01 c7             	add    rdi,rax
  4053aa:	48 89 bc 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rdi
  4053b1:	00 
  4053b2:	48 89 d7             	mov    rdi,rdx
  4053b5:	49 0f af fd          	imul   rdi,r13
  4053b9:	48 89 c3             	mov    rbx,rax
  4053bc:	48 8b 8c 24 a8 00 00 	mov    rcx,QWORD PTR [rsp+0xa8]
  4053c3:	00 
  4053c4:	48 01 c7             	add    rdi,rax
  4053c7:	48 8d 42 04          	lea    rax,[rdx+0x4]
  4053cb:	49 0f af c5          	imul   rax,r13
  4053cf:	48 89 bc 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rdi
  4053d6:	00 
  4053d7:	48 8b bc 24 d0 00 00 	mov    rdi,QWORD PTR [rsp+0xd0]
  4053de:	00 
  4053df:	48 01 d8             	add    rax,rbx
  4053e2:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  4053e7:	48 8d 42 08          	lea    rax,[rdx+0x8]
  4053eb:	49 0f af c5          	imul   rax,r13
  4053ef:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
  4053f4:	4d 0f af d5          	imul   r10,r13
  4053f8:	48 01 d8             	add    rax,rbx
  4053fb:	48 89 44 24 68       	mov    QWORD PTR [rsp+0x68],rax
  405400:	49 8d 43 06          	lea    rax,[r11+0x6]
  405404:	49 0f af c5          	imul   rax,r13
  405408:	4c 01 f7             	add    rdi,r14
  40540b:	48 89 bc 24 28 01 00 	mov    QWORD PTR [rsp+0x128],rdi
  405412:	00 
  405413:	48 89 44 24 58       	mov    QWORD PTR [rsp+0x58],rax
  405418:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  40541f:	00 
  405420:	4c 01 ef             	add    rdi,r13
  405423:	48 01 c8             	add    rax,rcx
  405426:	48 89 44 24 48       	mov    QWORD PTR [rsp+0x48],rax
  40542b:	48 8d 04 93          	lea    rax,[rbx+rdx*4]
  40542f:	48 89 44 24 40       	mov    QWORD PTR [rsp+0x40],rax
  405434:	4c 89 c8             	mov    rax,r9
  405437:	48 89 7c 24 70       	mov    QWORD PTR [rsp+0x70],rdi
  40543c:	48 2b 44 24 20       	sub    rax,QWORD PTR [rsp+0x20]
  405441:	4a 8d 3c d3          	lea    rdi,[rbx+r10*8]
  405445:	48 89 7c 24 60       	mov    QWORD PTR [rsp+0x60],rdi
  40544a:	4c 01 e8             	add    rax,r13
  40544d:	48 8d 3c 8b          	lea    rdi,[rbx+rcx*4]
  405451:	48 89 7c 24 50       	mov    QWORD PTR [rsp+0x50],rdi
  405456:	48 89 44 24 98       	mov    QWORD PTR [rsp-0x68],rax
  40545b:	48 01 f0             	add    rax,rsi
  40545e:	4d 29 f8             	sub    r8,r15
  405461:	48 c1 e0 02          	shl    rax,0x2
  405465:	48 89 44 24 38       	mov    QWORD PTR [rsp+0x38],rax
  40546a:	4b 8d 04 28          	lea    rax,[r8+r13*1]
  40546e:	48 01 c8             	add    rax,rcx
  405471:	48 c1 e0 02          	shl    rax,0x2
  405475:	4c 89 44 24 30       	mov    QWORD PTR [rsp+0x30],r8
  40547a:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
  40547f:	4d 89 ef             	mov    r15,r13
  405482:	48 8b 44 24 10       	mov    rax,QWORD PTR [rsp+0x10]
  405487:	31 f6                	xor    esi,esi
  405489:	48 89 84 24 b8 01 00 	mov    QWORD PTR [rsp+0x1b8],rax
  405490:	00 
  405491:	48 8b 44 24 08       	mov    rax,QWORD PTR [rsp+0x8]
  405496:	31 c9                	xor    ecx,ecx
  405498:	48 89 84 24 b0 01 00 	mov    QWORD PTR [rsp+0x1b0],rax
  40549f:	00 
  4054a0:	48 8b 04 24          	mov    rax,QWORD PTR [rsp]
  4054a4:	48 89 84 24 a8 01 00 	mov    QWORD PTR [rsp+0x1a8],rax
  4054ab:	00 
  4054ac:	48 8b 44 24 f8       	mov    rax,QWORD PTR [rsp-0x8]
  4054b1:	48 89 84 24 a0 01 00 	mov    QWORD PTR [rsp+0x1a0],rax
  4054b8:	00 
  4054b9:	48 8b 44 24 f0       	mov    rax,QWORD PTR [rsp-0x10]
  4054be:	48 89 84 24 98 01 00 	mov    QWORD PTR [rsp+0x198],rax
  4054c5:	00 
  4054c6:	48 8b 44 24 e8       	mov    rax,QWORD PTR [rsp-0x18]
  4054cb:	48 89 84 24 90 01 00 	mov    QWORD PTR [rsp+0x190],rax
  4054d2:	00 
  4054d3:	48 8b 44 24 20       	mov    rax,QWORD PTR [rsp+0x20]
  4054d8:	48 89 84 24 f8 01 00 	mov    QWORD PTR [rsp+0x1f8],rax
  4054df:	00 
  4054e0:	48 8b 44 24 e0       	mov    rax,QWORD PTR [rsp-0x20]
  4054e5:	48 89 84 24 f0 01 00 	mov    QWORD PTR [rsp+0x1f0],rax
  4054ec:	00 
  4054ed:	48 8b 44 24 d8       	mov    rax,QWORD PTR [rsp-0x28]
  4054f2:	48 89 84 24 e8 01 00 	mov    QWORD PTR [rsp+0x1e8],rax
  4054f9:	00 
  4054fa:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  4054ff:	48 89 84 24 e0 01 00 	mov    QWORD PTR [rsp+0x1e0],rax
  405506:	00 
  405507:	48 8b 44 24 c8       	mov    rax,QWORD PTR [rsp-0x38]
  40550c:	48 89 84 24 88 01 00 	mov    QWORD PTR [rsp+0x188],rax
  405513:	00 
  405514:	48 8b 44 24 c0       	mov    rax,QWORD PTR [rsp-0x40]
  405519:	48 89 84 24 80 01 00 	mov    QWORD PTR [rsp+0x180],rax
  405520:	00 
  405521:	48 8b 44 24 b8       	mov    rax,QWORD PTR [rsp-0x48]
  405526:	48 89 84 24 d8 01 00 	mov    QWORD PTR [rsp+0x1d8],rax
  40552d:	00 
  40552e:	48 8b 44 24 b0       	mov    rax,QWORD PTR [rsp-0x50]
  405533:	48 89 84 24 d0 01 00 	mov    QWORD PTR [rsp+0x1d0],rax
  40553a:	00 
  40553b:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
  405540:	48 89 84 24 c8 01 00 	mov    QWORD PTR [rsp+0x1c8],rax
  405547:	00 
  405548:	48 8b 44 24 a8       	mov    rax,QWORD PTR [rsp-0x58]
  40554d:	48 89 84 24 c0 01 00 	mov    QWORD PTR [rsp+0x1c0],rax
  405554:	00 
  405555:	48 c7 84 24 00 02 00 	mov    QWORD PTR [rsp+0x200],0x0
  40555c:	00 00 00 00 00 
  405561:	48 8b 44 24 98       	mov    rax,QWORD PTR [rsp-0x68]
  405566:	c7 84 24 78 01 00 00 	mov    DWORD PTR [rsp+0x178],0x4
  40556d:	04 00 00 00 
  405571:	48 03 84 24 28 01 00 	add    rax,QWORD PTR [rsp+0x128]
  405578:	00 
  405579:	48 c1 e0 02          	shl    rax,0x2
  40557d:	48 89 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],rax
  405584:	00 
  405585:	8b 84 24 7c 01 00 00 	mov    eax,DWORD PTR [rsp+0x17c]
  40558c:	85 c0                	test   eax,eax
  40558e:	0f 8e 20 0a 00 00    	jle    405fb4 <channel_nhwc_ci_inner_s1+0xee4>
  405594:	4e 8d 14 79          	lea    r10,[rcx+r15*2]
  405598:	4f 8d 0c 3a          	lea    r9,[r10+r15*1]
  40559c:	4f 8d 04 39          	lea    r8,[r9+r15*1]
  4055a0:	4b 8d 14 38          	lea    rdx,[r8+r15*1]
  4055a4:	48 89 94 24 70 01 00 	mov    QWORD PTR [rsp+0x170],rdx
  4055ab:	00 
  4055ac:	48 8b 84 24 c0 00 00 	mov    rax,QWORD PTR [rsp+0xc0]
  4055b3:	00 
  4055b4:	48 29 ca             	sub    rdx,rcx
  4055b7:	4d 89 d6             	mov    r14,r10
  4055ba:	4d 89 cd             	mov    r13,r9
  4055bd:	4c 89 c3             	mov    rbx,r8
  4055c0:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  4055c4:	49 89 d3             	mov    r11,rdx
  4055c7:	49 29 ce             	sub    r14,rcx
  4055ca:	49 29 cd             	sub    r13,rcx
  4055cd:	48 29 cb             	sub    rbx,rcx
  4055d0:	48 89 b4 24 60 01 00 	mov    QWORD PTR [rsp+0x160],rsi
  4055d7:	00 
  4055d8:	48 8b 94 24 68 01 00 	mov    rdx,QWORD PTR [rsp+0x168]
  4055df:	00 
  4055e0:	48 8b b4 24 b8 01 00 	mov    rsi,QWORD PTR [rsp+0x1b8]
  4055e7:	00 
  4055e8:	48 03 84 24 00 02 00 	add    rax,QWORD PTR [rsp+0x200]
  4055ef:	00 
  4055f0:	4a 8d 3c bd 00 00 00 	lea    rdi,[r15*4+0x0]
  4055f7:	00 
  4055f8:	49 c1 e6 02          	shl    r14,0x2
  4055fc:	49 c1 e5 02          	shl    r13,0x2
  405600:	48 c1 e3 02          	shl    rbx,0x2
  405604:	49 c1 e3 02          	shl    r11,0x2
  405608:	c5 fc 28 c8          	vmovaps ymm1,ymm0
  40560c:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  405610:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  405614:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  405618:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  40561c:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  405620:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  405624:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  405628:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  40562c:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  405630:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  405634:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  405638:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  40563c:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  405641:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  405646:	4c 01 e2             	add    rdx,r12
  405649:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  40564e:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  405653:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  405659:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  40565e:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  405663:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  405669:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  40566e:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  405673:	c4 42 7d 18 74 05 00 	vbroadcastss ymm14,DWORD PTR [r13+rax*1+0x0]
  40567a:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  40567f:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  405684:	c4 62 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [rbx+rax*1]
  40568a:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  40568f:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  405694:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  40569a:	48 83 c0 04          	add    rax,0x4
  40569e:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  4056a3:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  4056a8:	48 39 c6             	cmp    rsi,rax
  4056ab:	75 8b                	jne    405638 <channel_nhwc_ci_inner_s1+0x568>
  4056ad:	48 8b bc 24 70 01 00 	mov    rdi,QWORD PTR [rsp+0x170]
  4056b4:	00 
  4056b5:	48 8b 84 24 00 02 00 	mov    rax,QWORD PTR [rsp+0x200]
  4056bc:	00 
  4056bd:	4a 8d 1c 3f          	lea    rbx,[rdi+r15*1]
  4056c1:	49 29 ca             	sub    r10,rcx
  4056c4:	49 29 c9             	sub    r9,rcx
  4056c7:	49 29 c8             	sub    r8,rcx
  4056ca:	48 29 cf             	sub    rdi,rcx
  4056cd:	48 8b b4 24 60 01 00 	mov    rsi,QWORD PTR [rsp+0x160]
  4056d4:	00 
  4056d5:	48 8b 94 24 e8 00 00 	mov    rdx,QWORD PTR [rsp+0xe8]
  4056dc:	00 
  4056dd:	4c 8b ac 24 b0 01 00 	mov    r13,QWORD PTR [rsp+0x1b0]
  4056e4:	00 
  4056e5:	48 03 84 24 a0 00 00 	add    rax,QWORD PTR [rsp+0xa0]
  4056ec:	00 
  4056ed:	4e 8d 1c bd 00 00 00 	lea    r11,[r15*4+0x0]
  4056f4:	00 
  4056f5:	49 c1 e2 02          	shl    r10,0x2
  4056f9:	49 c1 e1 02          	shl    r9,0x2
  4056fd:	49 c1 e0 02          	shl    r8,0x2
  405701:	48 c1 e7 02          	shl    rdi,0x2
  405705:	0f 1f 00             	nop    DWORD PTR [rax]
  405708:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  40570c:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  405711:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  405716:	4c 01 e2             	add    rdx,r12
  405719:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  40571e:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  405723:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  405729:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  40572e:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  405733:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  405739:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  40573e:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  405743:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  405749:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  40574e:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  405753:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  405759:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  40575e:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  405763:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  405769:	48 83 c0 04          	add    rax,0x4
  40576d:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  405772:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  405777:	49 39 c5             	cmp    r13,rax
  40577a:	75 8c                	jne    405708 <channel_nhwc_ci_inner_s1+0x638>
  40577c:	48 8b bc 24 c8 00 00 	mov    rdi,QWORD PTR [rsp+0xc8]
  405783:	00 
  405784:	49 89 d8             	mov    r8,rbx
  405787:	49 29 f8             	sub    r8,rdi
  40578a:	4d 01 f8             	add    r8,r15
  40578d:	4f 8d 14 07          	lea    r10,[r15+r8*1]
  405791:	4f 8d 0c 17          	lea    r9,[r15+r10*1]
  405795:	48 29 df             	sub    rdi,rbx
  405798:	4b 8d 14 0f          	lea    rdx,[r15+r9*1]
  40579c:	4c 8d 1c 17          	lea    r11,[rdi+rdx*1]
  4057a0:	4c 01 fa             	add    rdx,r15
  4057a3:	48 01 fa             	add    rdx,rdi
  4057a6:	48 8b 84 24 00 02 00 	mov    rax,QWORD PTR [rsp+0x200]
  4057ad:	00 
  4057ae:	49 01 f8             	add    r8,rdi
  4057b1:	49 01 fa             	add    r10,rdi
  4057b4:	49 01 f9             	add    r9,rdi
  4057b7:	48 8b 9c 24 a8 01 00 	mov    rbx,QWORD PTR [rsp+0x1a8]
  4057be:	00 
  4057bf:	48 8d 3c 95 00 00 00 	lea    rdi,[rdx*4+0x0]
  4057c6:	00 
  4057c7:	48 8b 94 24 18 01 00 	mov    rdx,QWORD PTR [rsp+0x118]
  4057ce:	00 
  4057cf:	48 03 84 24 98 00 00 	add    rax,QWORD PTR [rsp+0x98]
  4057d6:	00 
  4057d7:	49 c1 e0 02          	shl    r8,0x2
  4057db:	49 c1 e2 02          	shl    r10,0x2
  4057df:	49 c1 e1 02          	shl    r9,0x2
  4057e3:	49 c1 e3 02          	shl    r11,0x2
  4057e7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  4057ee:	00 00 
  4057f0:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  4057f4:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  4057f9:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  4057fe:	4c 01 e2             	add    rdx,r12
  405801:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  405806:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  40580b:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  405811:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  405816:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  40581b:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  405821:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  405826:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  40582b:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  405831:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  405836:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  40583b:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  405841:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  405846:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  40584b:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  405851:	48 83 c0 04          	add    rax,0x4
  405855:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  40585a:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  40585f:	48 39 c3             	cmp    rbx,rax
  405862:	75 8c                	jne    4057f0 <channel_nhwc_ci_inner_s1+0x720>
  405864:	48 8b 84 24 90 00 00 	mov    rax,QWORD PTR [rsp+0x90]
  40586b:	00 
  40586c:	4c 8b 94 24 e8 01 00 	mov    r10,QWORD PTR [rsp+0x1e8]
  405873:	00 
  405874:	48 8d 14 01          	lea    rdx,[rcx+rax*1]
  405878:	48 8b 84 24 d0 00 00 	mov    rax,QWORD PTR [rsp+0xd0]
  40587f:	00 
  405880:	4c 8b 8c 24 e0 01 00 	mov    r9,QWORD PTR [rsp+0x1e0]
  405887:	00 
  405888:	4c 8b 84 24 f0 01 00 	mov    r8,QWORD PTR [rsp+0x1f0]
  40588f:	00 
  405890:	48 8b bc 24 f8 01 00 	mov    rdi,QWORD PTR [rsp+0x1f8]
  405897:	00 
  405898:	4c 8d 1c 01          	lea    r11,[rcx+rax*1]
  40589c:	48 8b 84 24 00 02 00 	mov    rax,QWORD PTR [rsp+0x200]
  4058a3:	00 
  4058a4:	49 29 d2             	sub    r10,rdx
  4058a7:	49 29 d1             	sub    r9,rdx
  4058aa:	49 29 d0             	sub    r8,rdx
  4058ad:	48 29 d7             	sub    rdi,rdx
  4058b0:	48 8b 9c 24 a0 01 00 	mov    rbx,QWORD PTR [rsp+0x1a0]
  4058b7:	00 
  4058b8:	48 8b 94 24 f0 00 00 	mov    rdx,QWORD PTR [rsp+0xf0]
  4058bf:	00 
  4058c0:	4c 8b 6c 24 38       	mov    r13,QWORD PTR [rsp+0x38]
  4058c5:	48 03 84 24 88 00 00 	add    rax,QWORD PTR [rsp+0x88]
  4058cc:	00 
  4058cd:	49 c1 e2 02          	shl    r10,0x2
  4058d1:	49 c1 e1 02          	shl    r9,0x2
  4058d5:	49 c1 e0 02          	shl    r8,0x2
  4058d9:	48 c1 e7 02          	shl    rdi,0x2
  4058dd:	0f 1f 00             	nop    DWORD PTR [rax]
  4058e0:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  4058e4:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  4058e9:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  4058ee:	4c 01 e2             	add    rdx,r12
  4058f1:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  4058f6:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  4058fb:	c4 42 7d 18 74 05 00 	vbroadcastss ymm14,DWORD PTR [r13+rax*1+0x0]
  405902:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  405907:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  40590c:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  405912:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  405917:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  40591c:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  405922:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  405927:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  40592c:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  405932:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  405937:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  40593c:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  405942:	48 83 c0 04          	add    rax,0x4
  405946:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  40594b:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  405950:	48 39 c3             	cmp    rbx,rax
  405953:	75 8b                	jne    4058e0 <channel_nhwc_ci_inner_s1+0x810>
  405955:	48 8b 84 24 28 01 00 	mov    rax,QWORD PTR [rsp+0x128]
  40595c:	00 
  40595d:	4c 8b 8c 24 e8 01 00 	mov    r9,QWORD PTR [rsp+0x1e8]
  405964:	00 
  405965:	4c 8b 84 24 e0 01 00 	mov    r8,QWORD PTR [rsp+0x1e0]
  40596c:	00 
  40596d:	48 8b bc 24 f0 01 00 	mov    rdi,QWORD PTR [rsp+0x1f0]
  405974:	00 
  405975:	4c 8b 94 24 f8 01 00 	mov    r10,QWORD PTR [rsp+0x1f8]
  40597c:	00 
  40597d:	48 8d 1c 08          	lea    rbx,[rax+rcx*1]
  405981:	48 8b 84 24 00 02 00 	mov    rax,QWORD PTR [rsp+0x200]
  405988:	00 
  405989:	4d 29 d9             	sub    r9,r11
  40598c:	4d 29 d8             	sub    r8,r11
  40598f:	4c 29 df             	sub    rdi,r11
  405992:	4d 29 da             	sub    r10,r11
  405995:	48 8b 94 24 f8 00 00 	mov    rdx,QWORD PTR [rsp+0xf8]
  40599c:	00 
  40599d:	4c 8b 9c 24 98 01 00 	mov    r11,QWORD PTR [rsp+0x198]
  4059a4:	00 
  4059a5:	4c 8b ac 24 b0 00 00 	mov    r13,QWORD PTR [rsp+0xb0]
  4059ac:	00 
  4059ad:	48 03 44 24 78       	add    rax,QWORD PTR [rsp+0x78]
  4059b2:	49 c1 e1 02          	shl    r9,0x2
  4059b6:	49 c1 e0 02          	shl    r8,0x2
  4059ba:	48 c1 e7 02          	shl    rdi,0x2
  4059be:	49 c1 e2 02          	shl    r10,0x2
  4059c2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  4059c8:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  4059cc:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  4059d1:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  4059d6:	4c 01 e2             	add    rdx,r12
  4059d9:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  4059de:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  4059e3:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  4059e9:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  4059ee:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  4059f3:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  4059f9:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  4059fe:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  405a03:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  405a09:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  405a0e:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  405a13:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  405a19:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  405a1e:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  405a23:	c4 42 7d 18 74 05 00 	vbroadcastss ymm14,DWORD PTR [r13+rax*1+0x0]
  405a2a:	48 83 c0 04          	add    rax,0x4
  405a2e:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  405a33:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  405a38:	49 39 c3             	cmp    r11,rax
  405a3b:	75 8b                	jne    4059c8 <channel_nhwc_ci_inner_s1+0x8f8>
  405a3d:	48 8b 94 24 e8 01 00 	mov    rdx,QWORD PTR [rsp+0x1e8]
  405a44:	00 
  405a45:	4c 8b 9c 24 e0 01 00 	mov    r11,QWORD PTR [rsp+0x1e0]
  405a4c:	00 
  405a4d:	48 29 d3             	sub    rbx,rdx
  405a50:	49 89 d8             	mov    r8,rbx
  405a53:	48 8b 5c 24 70       	mov    rbx,QWORD PTR [rsp+0x70]
  405a58:	4c 8b 94 24 f0 01 00 	mov    r10,QWORD PTR [rsp+0x1f0]
  405a5f:	00 
  405a60:	4c 8b 8c 24 f8 01 00 	mov    r9,QWORD PTR [rsp+0x1f8]
  405a67:	00 
  405a68:	48 8d 3c 19          	lea    rdi,[rcx+rbx*1]
  405a6c:	48 8b 84 24 00 02 00 	mov    rax,QWORD PTR [rsp+0x200]
  405a73:	00 
  405a74:	49 29 d3             	sub    r11,rdx
  405a77:	49 29 d2             	sub    r10,rdx
  405a7a:	49 29 d1             	sub    r9,rdx
  405a7d:	48 29 d7             	sub    rdi,rdx
  405a80:	48 8b 9c 24 90 01 00 	mov    rbx,QWORD PTR [rsp+0x190]
  405a87:	00 
  405a88:	48 8b 94 24 00 01 00 	mov    rdx,QWORD PTR [rsp+0x100]
  405a8f:	00 
  405a90:	48 03 44 24 68       	add    rax,QWORD PTR [rsp+0x68]
  405a95:	49 c1 e3 02          	shl    r11,0x2
  405a99:	49 c1 e2 02          	shl    r10,0x2
  405a9d:	49 c1 e1 02          	shl    r9,0x2
  405aa1:	49 c1 e0 02          	shl    r8,0x2
  405aa5:	48 c1 e7 02          	shl    rdi,0x2
  405aa9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  405ab0:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  405ab4:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  405ab9:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  405abe:	4c 01 e2             	add    rdx,r12
  405ac1:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  405ac6:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  405acb:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  405ad1:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  405ad6:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  405adb:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  405ae1:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  405ae6:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  405aeb:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  405af1:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  405af6:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  405afb:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  405b01:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  405b06:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  405b0b:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  405b11:	48 83 c0 04          	add    rax,0x4
  405b15:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  405b1a:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  405b1f:	48 39 c3             	cmp    rbx,rax
  405b22:	75 8c                	jne    405ab0 <channel_nhwc_ci_inner_s1+0x9e0>
  405b24:	48 8b 84 24 80 00 00 	mov    rax,QWORD PTR [rsp+0x80]
  405b2b:	00 
  405b2c:	4c 8b 9c 24 c8 01 00 	mov    r11,QWORD PTR [rsp+0x1c8]
  405b33:	00 
  405b34:	48 8d 14 01          	lea    rdx,[rcx+rax*1]
  405b38:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  405b3f:	00 
  405b40:	4c 8b 94 24 c0 01 00 	mov    r10,QWORD PTR [rsp+0x1c0]
  405b47:	00 
  405b48:	4c 8b 8c 24 d0 01 00 	mov    r9,QWORD PTR [rsp+0x1d0]
  405b4f:	00 
  405b50:	4c 8b 84 24 d8 01 00 	mov    r8,QWORD PTR [rsp+0x1d8]
  405b57:	00 
  405b58:	48 8d 3c 01          	lea    rdi,[rcx+rax*1]
  405b5c:	48 8b 84 24 00 02 00 	mov    rax,QWORD PTR [rsp+0x200]
  405b63:	00 
  405b64:	49 29 d3             	sub    r11,rdx
  405b67:	49 29 d2             	sub    r10,rdx
  405b6a:	49 29 d1             	sub    r9,rdx
  405b6d:	49 29 d0             	sub    r8,rdx
  405b70:	48 8b 9c 24 88 01 00 	mov    rbx,QWORD PTR [rsp+0x188]
  405b77:	00 
  405b78:	48 8b 94 24 20 01 00 	mov    rdx,QWORD PTR [rsp+0x120]
  405b7f:	00 
  405b80:	4c 8b 6c 24 28       	mov    r13,QWORD PTR [rsp+0x28]
  405b85:	48 03 44 24 60       	add    rax,QWORD PTR [rsp+0x60]
  405b8a:	49 c1 e3 02          	shl    r11,0x2
  405b8e:	49 c1 e2 02          	shl    r10,0x2
  405b92:	49 c1 e1 02          	shl    r9,0x2
  405b96:	49 c1 e0 02          	shl    r8,0x2
  405b9a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  405ba0:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  405ba4:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  405ba9:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  405bae:	4c 01 e2             	add    rdx,r12
  405bb1:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  405bb6:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  405bbb:	c4 42 7d 18 74 05 00 	vbroadcastss ymm14,DWORD PTR [r13+rax*1+0x0]
  405bc2:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  405bc7:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  405bcc:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  405bd2:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  405bd7:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  405bdc:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  405be2:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  405be7:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  405bec:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  405bf2:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  405bf7:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  405bfc:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  405c02:	48 83 c0 04          	add    rax,0x4
  405c06:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  405c0b:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  405c10:	48 39 c3             	cmp    rbx,rax
  405c13:	75 8b                	jne    405ba0 <channel_nhwc_ci_inner_s1+0xad0>
  405c15:	4c 8b 9c 24 c8 01 00 	mov    r11,QWORD PTR [rsp+0x1c8]
  405c1c:	00 
  405c1d:	4c 8b 94 24 c0 01 00 	mov    r10,QWORD PTR [rsp+0x1c0]
  405c24:	00 
  405c25:	4c 8b 8c 24 d0 01 00 	mov    r9,QWORD PTR [rsp+0x1d0]
  405c2c:	00 
  405c2d:	4c 8b 84 24 d8 01 00 	mov    r8,QWORD PTR [rsp+0x1d8]
  405c34:	00 
  405c35:	48 8b 5c 24 58       	mov    rbx,QWORD PTR [rsp+0x58]
  405c3a:	49 29 fb             	sub    r11,rdi
  405c3d:	49 29 fa             	sub    r10,rdi
  405c40:	49 29 f9             	sub    r9,rdi
  405c43:	49 29 f8             	sub    r8,rdi
  405c46:	48 8b 7c 24 30       	mov    rdi,QWORD PTR [rsp+0x30]
  405c4b:	48 8b 84 24 00 02 00 	mov    rax,QWORD PTR [rsp+0x200]
  405c52:	00 
  405c53:	48 01 df             	add    rdi,rbx
  405c56:	4c 8d 2c 19          	lea    r13,[rcx+rbx*1]
  405c5a:	48 8b 94 24 10 01 00 	mov    rdx,QWORD PTR [rsp+0x110]
  405c61:	00 
  405c62:	48 8b 9c 24 80 01 00 	mov    rbx,QWORD PTR [rsp+0x180]
  405c69:	00 
  405c6a:	48 03 44 24 50       	add    rax,QWORD PTR [rsp+0x50]
  405c6f:	49 c1 e3 02          	shl    r11,0x2
  405c73:	49 c1 e2 02          	shl    r10,0x2
  405c77:	49 c1 e1 02          	shl    r9,0x2
  405c7b:	49 c1 e0 02          	shl    r8,0x2
  405c7f:	48 c1 e7 02          	shl    rdi,0x2
  405c83:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  405c88:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  405c8c:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  405c91:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  405c96:	4c 01 e2             	add    rdx,r12
  405c99:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  405c9e:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  405ca3:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  405ca9:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  405cae:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  405cb3:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  405cb9:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  405cbe:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  405cc3:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  405cc9:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  405cce:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  405cd3:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  405cd9:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  405cde:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  405ce3:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  405ce9:	48 83 c0 04          	add    rax,0x4
  405ced:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  405cf2:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  405cf7:	48 39 c3             	cmp    rbx,rax
  405cfa:	75 8c                	jne    405c88 <channel_nhwc_ci_inner_s1+0xbb8>
  405cfc:	48 8b 54 24 48       	mov    rdx,QWORD PTR [rsp+0x48]
  405d01:	48 8b bc 24 c8 01 00 	mov    rdi,QWORD PTR [rsp+0x1c8]
  405d08:	00 
  405d09:	48 8b 9c 24 c0 01 00 	mov    rbx,QWORD PTR [rsp+0x1c0]
  405d10:	00 
  405d11:	4c 8b 9c 24 d0 01 00 	mov    r11,QWORD PTR [rsp+0x1d0]
  405d18:	00 
  405d19:	4c 8b 94 24 d8 01 00 	mov    r10,QWORD PTR [rsp+0x1d8]
  405d20:	00 
  405d21:	4d 89 e9             	mov    r9,r13
  405d24:	4c 8d 04 11          	lea    r8,[rcx+rdx*1]
  405d28:	48 8b 84 24 00 02 00 	mov    rax,QWORD PTR [rsp+0x200]
  405d2f:	00 
  405d30:	48 29 fb             	sub    rbx,rdi
  405d33:	49 29 fb             	sub    r11,rdi
  405d36:	49 29 fa             	sub    r10,rdi
  405d39:	49 29 f9             	sub    r9,rdi
  405d3c:	49 29 f8             	sub    r8,rdi
  405d3f:	48 8b 94 24 08 01 00 	mov    rdx,QWORD PTR [rsp+0x108]
  405d46:	00 
  405d47:	44 8b ac 24 7c 01 00 	mov    r13d,DWORD PTR [rsp+0x17c]
  405d4e:	00 
  405d4f:	48 03 44 24 40       	add    rax,QWORD PTR [rsp+0x40]
  405d54:	48 c1 e3 02          	shl    rbx,0x2
  405d58:	49 c1 e3 02          	shl    r11,0x2
  405d5c:	49 c1 e2 02          	shl    r10,0x2
  405d60:	49 c1 e1 02          	shl    r9,0x2
  405d64:	49 c1 e0 02          	shl    r8,0x2
  405d68:	31 ff                	xor    edi,edi
  405d6a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  405d70:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  405d74:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  405d79:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  405d7e:	ff c7                	inc    edi
  405d80:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  405d85:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  405d8a:	c4 62 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [rbx+rax*1]
  405d90:	4c 01 e2             	add    rdx,r12
  405d93:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  405d98:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  405d9d:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  405da3:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  405da8:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  405dad:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  405db3:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  405db8:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  405dbd:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  405dc3:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  405dc8:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  405dcd:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  405dd3:	48 83 c0 04          	add    rax,0x4
  405dd7:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  405ddc:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  405de1:	41 39 fd             	cmp    r13d,edi
  405de4:	7f 8a                	jg     405d70 <channel_nhwc_ci_inner_s1+0xca0>
  405de6:	48 8b 84 24 58 01 00 	mov    rax,QWORD PTR [rsp+0x158]
  405ded:	00 
  405dee:	48 8b 9c 24 b8 00 00 	mov    rbx,QWORD PTR [rsp+0xb8]
  405df5:	00 
  405df6:	c5 7c 11 1c 30       	vmovups YMMWORD PTR [rax+rsi*1],ymm11
  405dfb:	c5 7c 11 54 30 20    	vmovups YMMWORD PTR [rax+rsi*1+0x20],ymm10
  405e01:	48 8b 84 24 50 01 00 	mov    rax,QWORD PTR [rsp+0x150]
  405e08:	00 
  405e09:	48 01 9c 24 80 01 00 	add    QWORD PTR [rsp+0x180],rbx
  405e10:	00 
  405e11:	c5 7c 11 0c 30       	vmovups YMMWORD PTR [rax+rsi*1],ymm9
  405e16:	c5 7c 11 44 30 20    	vmovups YMMWORD PTR [rax+rsi*1+0x20],ymm8
  405e1c:	48 8b 84 24 48 01 00 	mov    rax,QWORD PTR [rsp+0x148]
  405e23:	00 
  405e24:	48 01 9c 24 88 01 00 	add    QWORD PTR [rsp+0x188],rbx
  405e2b:	00 
  405e2c:	c5 fc 11 3c 30       	vmovups YMMWORD PTR [rax+rsi*1],ymm7
  405e31:	c5 fc 11 74 30 20    	vmovups YMMWORD PTR [rax+rsi*1+0x20],ymm6
  405e37:	48 8b 84 24 40 01 00 	mov    rax,QWORD PTR [rsp+0x140]
  405e3e:	00 
  405e3f:	c5 fc 11 2c 30       	vmovups YMMWORD PTR [rax+rsi*1],ymm5
  405e44:	c5 fc 11 64 30 20    	vmovups YMMWORD PTR [rax+rsi*1+0x20],ymm4
  405e4a:	48 8b 84 24 38 01 00 	mov    rax,QWORD PTR [rsp+0x138]
  405e51:	00 
  405e52:	c5 fc 11 1c 30       	vmovups YMMWORD PTR [rax+rsi*1],ymm3
  405e57:	c5 fc 11 54 30 20    	vmovups YMMWORD PTR [rax+rsi*1+0x20],ymm2
  405e5d:	48 8b 84 24 30 01 00 	mov    rax,QWORD PTR [rsp+0x130]
  405e64:	00 
  405e65:	c5 fc 11 0c 30       	vmovups YMMWORD PTR [rax+rsi*1],ymm1
  405e6a:	c5 fc 11 44 30 20    	vmovups YMMWORD PTR [rax+rsi*1+0x20],ymm0
  405e70:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  405e77:	00 
  405e78:	48 01 84 24 c0 01 00 	add    QWORD PTR [rsp+0x1c0],rax
  405e7f:	00 
  405e80:	48 01 84 24 c8 01 00 	add    QWORD PTR [rsp+0x1c8],rax
  405e87:	00 
  405e88:	48 01 84 24 d0 01 00 	add    QWORD PTR [rsp+0x1d0],rax
  405e8f:	00 
  405e90:	48 01 84 24 d8 01 00 	add    QWORD PTR [rsp+0x1d8],rax
  405e97:	00 
  405e98:	48 01 c1             	add    rcx,rax
  405e9b:	48 01 84 24 e0 01 00 	add    QWORD PTR [rsp+0x1e0],rax
  405ea2:	00 
  405ea3:	48 01 84 24 e8 01 00 	add    QWORD PTR [rsp+0x1e8],rax
  405eaa:	00 
  405eab:	48 01 84 24 f0 01 00 	add    QWORD PTR [rsp+0x1f0],rax
  405eb2:	00 
  405eb3:	48 01 84 24 f8 01 00 	add    QWORD PTR [rsp+0x1f8],rax
  405eba:	00 
  405ebb:	48 01 9c 24 90 01 00 	add    QWORD PTR [rsp+0x190],rbx
  405ec2:	00 
  405ec3:	48 01 9c 24 98 01 00 	add    QWORD PTR [rsp+0x198],rbx
  405eca:	00 
  405ecb:	48 01 9c 24 a0 01 00 	add    QWORD PTR [rsp+0x1a0],rbx
  405ed2:	00 
  405ed3:	48 01 9c 24 a8 01 00 	add    QWORD PTR [rsp+0x1a8],rbx
  405eda:	00 
  405edb:	48 01 9c 24 b0 01 00 	add    QWORD PTR [rsp+0x1b0],rbx
  405ee2:	00 
  405ee3:	48 01 9c 24 b8 01 00 	add    QWORD PTR [rsp+0x1b8],rbx
  405eea:	00 
  405eeb:	48 01 9c 24 00 02 00 	add    QWORD PTR [rsp+0x200],rbx
  405ef2:	00 
  405ef3:	48 03 b4 24 d8 00 00 	add    rsi,QWORD PTR [rsp+0xd8]
  405efa:	00 
  405efb:	ff 8c 24 78 01 00 00 	dec    DWORD PTR [rsp+0x178]
  405f02:	0f 85 7d f6 ff ff    	jne    405585 <channel_nhwc_ci_inner_s1+0x4b5>
  405f08:	48 83 84 24 68 01 00 	add    QWORD PTR [rsp+0x168],0x40
  405f0f:	00 40 
  405f11:	48 83 84 24 58 01 00 	add    QWORD PTR [rsp+0x158],0x40
  405f18:	00 40 
  405f1a:	48 83 84 24 50 01 00 	add    QWORD PTR [rsp+0x150],0x40
  405f21:	00 40 
  405f23:	48 83 84 24 48 01 00 	add    QWORD PTR [rsp+0x148],0x40
  405f2a:	00 40 
  405f2c:	48 8b 84 24 68 01 00 	mov    rax,QWORD PTR [rsp+0x168]
  405f33:	00 
  405f34:	48 83 84 24 40 01 00 	add    QWORD PTR [rsp+0x140],0x40
  405f3b:	00 40 
  405f3d:	48 83 84 24 38 01 00 	add    QWORD PTR [rsp+0x138],0x40
  405f44:	00 40 
  405f46:	48 83 84 24 30 01 00 	add    QWORD PTR [rsp+0x130],0x40
  405f4d:	00 40 
  405f4f:	48 83 84 24 08 01 00 	add    QWORD PTR [rsp+0x108],0x40
  405f56:	00 40 
  405f58:	48 83 84 24 10 01 00 	add    QWORD PTR [rsp+0x110],0x40
  405f5f:	00 40 
  405f61:	48 83 84 24 20 01 00 	add    QWORD PTR [rsp+0x120],0x40
  405f68:	00 40 
  405f6a:	48 83 84 24 00 01 00 	add    QWORD PTR [rsp+0x100],0x40
  405f71:	00 40 
  405f73:	48 83 84 24 f8 00 00 	add    QWORD PTR [rsp+0xf8],0x40
  405f7a:	00 40 
  405f7c:	48 83 84 24 f0 00 00 	add    QWORD PTR [rsp+0xf0],0x40
  405f83:	00 40 
  405f85:	48 83 84 24 18 01 00 	add    QWORD PTR [rsp+0x118],0x40
  405f8c:	00 40 
  405f8e:	48 83 84 24 e8 00 00 	add    QWORD PTR [rsp+0xe8],0x40
  405f95:	00 40 
  405f97:	48 3b 44 24 a0       	cmp    rax,QWORD PTR [rsp-0x60]
  405f9c:	0f 85 e0 f4 ff ff    	jne    405482 <channel_nhwc_ci_inner_s1+0x3b2>
  405fa2:	c5 f8 77             	vzeroupper 
  405fa5:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  405fa9:	5b                   	pop    rbx
  405faa:	41 5c                	pop    r12
  405fac:	41 5d                	pop    r13
  405fae:	41 5e                	pop    r14
  405fb0:	41 5f                	pop    r15
  405fb2:	5d                   	pop    rbp
  405fb3:	c3                   	ret    
  405fb4:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  405fb8:	c5 fc 28 c8          	vmovaps ymm1,ymm0
  405fbc:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  405fc0:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  405fc4:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  405fc8:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  405fcc:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  405fd0:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  405fd4:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  405fd8:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  405fdc:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  405fe0:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  405fe4:	e9 fd fd ff ff       	jmp    405de6 <channel_nhwc_ci_inner_s1+0xd16>
  405fe9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000405ff0 <channel_nhwc_ci_inner_s2>:
  405ff0:	55                   	push   rbp
  405ff1:	48 89 e5             	mov    rbp,rsp
  405ff4:	41 57                	push   r15
  405ff6:	41 56                	push   r14
  405ff8:	41 55                	push   r13
  405ffa:	41 54                	push   r12
  405ffc:	53                   	push   rbx
  405ffd:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  406001:	48 81 ec 28 02 00 00 	sub    rsp,0x228
  406008:	48 89 7c 24 18       	mov    QWORD PTR [rsp+0x18],rdi
  40600d:	45 85 c0             	test   r8d,r8d
  406010:	0f 8e d6 0e 00 00    	jle    406eec <channel_nhwc_ci_inner_s2+0xefc>
  406016:	4c 63 f9             	movsxd r15,ecx
  406019:	89 8c 24 bc 01 00 00 	mov    DWORD PTR [rsp+0x1bc],ecx
  406020:	49 63 c8             	movsxd rcx,r8d
  406023:	4c 8d 24 8d 00 00 00 	lea    r12,[rcx*4+0x0]
  40602a:	00 
  40602b:	48 89 d3             	mov    rbx,rdx
  40602e:	4c 01 e3             	add    rbx,r12
  406031:	48 89 9c 24 88 01 00 	mov    QWORD PTR [rsp+0x188],rbx
  406038:	00 
  406039:	4c 01 e3             	add    rbx,r12
  40603c:	48 89 9c 24 78 01 00 	mov    QWORD PTR [rsp+0x178],rbx
  406043:	00 
  406044:	4c 01 e3             	add    rbx,r12
  406047:	48 89 9c 24 70 01 00 	mov    QWORD PTR [rsp+0x170],rbx
  40604e:	00 
  40604f:	4c 89 f8             	mov    rax,r15
  406052:	4c 01 e3             	add    rbx,r12
  406055:	48 0f af c1          	imul   rax,rcx
  406059:	48 89 9c 24 68 01 00 	mov    QWORD PTR [rsp+0x168],rbx
  406060:	00 
  406061:	4c 01 e3             	add    rbx,r12
  406064:	4e 8d 14 fd 00 00 00 	lea    r10,[r15*8+0x0]
  40606b:	00 
  40606c:	48 89 9c 24 60 01 00 	mov    QWORD PTR [rsp+0x160],rbx
  406073:	00 
  406074:	48 89 cb             	mov    rbx,rcx
  406077:	49 0f af da          	imul   rbx,r10
  40607b:	48 89 94 24 80 01 00 	mov    QWORD PTR [rsp+0x180],rdx
  406082:	00 
  406083:	48 6b d0 1c          	imul   rdx,rax,0x1c
  406087:	48 8d 1c 9e          	lea    rbx,[rsi+rbx*4]
  40608b:	48 89 9c 24 50 01 00 	mov    QWORD PTR [rsp+0x150],rbx
  406092:	00 
  406093:	48 8d 1c 16          	lea    rbx,[rsi+rdx*1]
  406097:	48 8d 14 40          	lea    rdx,[rax+rax*2]
  40609b:	48 89 9c 24 48 01 00 	mov    QWORD PTR [rsp+0x148],rbx
  4060a2:	00 
  4060a3:	48 8d 04 80          	lea    rax,[rax+rax*4]
  4060a7:	48 8d 1c d6          	lea    rbx,[rsi+rdx*8]
  4060ab:	48 89 9c 24 38 01 00 	mov    QWORD PTR [rsp+0x138],rbx
  4060b2:	00 
  4060b3:	48 8d 1c 86          	lea    rbx,[rsi+rax*4]
  4060b7:	4e 8d 1c bd 00 00 00 	lea    r11,[r15*4+0x0]
  4060be:	00 
  4060bf:	48 89 9c 24 58 01 00 	mov    QWORD PTR [rsp+0x158],rbx
  4060c6:	00 
  4060c7:	48 89 cb             	mov    rbx,rcx
  4060ca:	49 0f af db          	imul   rbx,r11
  4060ce:	41 8d 40 ff          	lea    eax,[r8-0x1]
  4060d2:	4c 63 4d 10          	movsxd r9,DWORD PTR [rbp+0x10]
  4060d6:	c1 e8 04             	shr    eax,0x4
  4060d9:	4f 8d 2c 3f          	lea    r13,[r15+r15*1]
  4060dd:	48 8d 14 96          	lea    rdx,[rsi+rdx*4]
  4060e1:	48 c1 e0 06          	shl    rax,0x6
  4060e5:	4c 89 9c 24 20 02 00 	mov    QWORD PTR [rsp+0x220],r11
  4060ec:	00 
  4060ed:	4c 8d 1c 9e          	lea    r11,[rsi+rbx*4]
  4060f1:	48 01 f3             	add    rbx,rsi
  4060f4:	49 89 fe             	mov    r14,rdi
  4060f7:	48 89 94 24 40 01 00 	mov    QWORD PTR [rsp+0x140],rdx
  4060fe:	00 
  4060ff:	4b 8d 3c 09          	lea    rdi,[r9+r9*1]
  406103:	4b 8d 54 3d 00       	lea    rdx,[r13+r15*1+0x0]
  406108:	48 89 9c 24 20 01 00 	mov    QWORD PTR [rsp+0x120],rbx
  40610f:	00 
  406110:	48 8d 5c 06 40       	lea    rbx,[rsi+rax*1+0x40]
  406115:	48 89 5c 24 98       	mov    QWORD PTR [rsp-0x68],rbx
  40611a:	48 8d 47 04          	lea    rax,[rdi+0x4]
  40611e:	48 8d 1c 95 00 00 00 	lea    rbx,[rdx*4+0x0]
  406125:	00 
  406126:	48 89 9c 24 00 01 00 	mov    QWORD PTR [rsp+0x100],rbx
  40612d:	00 
  40612e:	48 89 c3             	mov    rbx,rax
  406131:	49 0f af df          	imul   rbx,r15
  406135:	49 0f af cd          	imul   rcx,r13
  406139:	48 8d 47 02          	lea    rax,[rdi+0x2]
  40613d:	48 89 5c 24 a8       	mov    QWORD PTR [rsp-0x58],rbx
  406142:	48 8d 0c 8e          	lea    rcx,[rsi+rcx*4]
  406146:	48 89 c3             	mov    rbx,rax
  406149:	48 8d 47 06          	lea    rax,[rdi+0x6]
  40614d:	48 89 8c 24 28 01 00 	mov    QWORD PTR [rsp+0x128],rcx
  406154:	00 
  406155:	48 89 c1             	mov    rcx,rax
  406158:	49 0f af cf          	imul   rcx,r15
  40615c:	49 0f af df          	imul   rbx,r15
  406160:	8b 84 24 bc 01 00 00 	mov    eax,DWORD PTR [rsp+0x1bc]
  406167:	48 89 4c 24 b0       	mov    QWORD PTR [rsp-0x50],rcx
  40616c:	8d 48 ff             	lea    ecx,[rax-0x1]
  40616f:	48 8d 47 01          	lea    rax,[rdi+0x1]
  406173:	48 89 5c 24 f8       	mov    QWORD PTR [rsp-0x8],rbx
  406178:	48 89 c3             	mov    rbx,rax
  40617b:	49 0f af df          	imul   rbx,r15
  40617f:	48 89 b4 24 a0 01 00 	mov    QWORD PTR [rsp+0x1a0],rsi
  406186:	00 
  406187:	49 8d 76 04          	lea    rsi,[r14+0x4]
  40618b:	48 8d 04 0b          	lea    rax,[rbx+rcx*1]
  40618f:	48 8d 04 86          	lea    rax,[rsi+rax*4]
  406193:	48 89 44 24 b8       	mov    QWORD PTR [rsp-0x48],rax
  406198:	48 89 d8             	mov    rax,rbx
  40619b:	4c 29 f8             	sub    rax,r15
  40619e:	48 c1 e2 04          	shl    rdx,0x4
  4061a2:	48 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rax
  4061a9:	00 
  4061aa:	48 01 c8             	add    rax,rcx
  4061ad:	48 89 94 24 f8 00 00 	mov    QWORD PTR [rsp+0xf8],rdx
  4061b4:	00 
  4061b5:	48 8d 14 86          	lea    rdx,[rsi+rax*4]
  4061b9:	49 8d 41 02          	lea    rax,[r9+0x2]
  4061bd:	49 0f af c7          	imul   rax,r15
  4061c1:	48 89 9c 24 b0 01 00 	mov    QWORD PTR [rsp+0x1b0],rbx
  4061c8:	00 
  4061c9:	4c 89 9c 24 30 01 00 	mov    QWORD PTR [rsp+0x130],r11
  4061d0:	00 
  4061d1:	48 89 c3             	mov    rbx,rax
  4061d4:	48 89 54 24 c0       	mov    QWORD PTR [rsp-0x40],rdx
  4061d9:	48 8d 04 08          	lea    rax,[rax+rcx*1]
  4061dd:	4c 89 fa             	mov    rdx,r15
  4061e0:	49 89 db             	mov    r11,rbx
  4061e3:	49 29 d3             	sub    r11,rdx
  4061e6:	4c 89 bc 24 00 02 00 	mov    QWORD PTR [rsp+0x200],r15
  4061ed:	00 
  4061ee:	4c 8d 3c 86          	lea    r15,[rsi+rax*4]
  4061f2:	4c 89 7c 24 c8       	mov    QWORD PTR [rsp-0x38],r15
  4061f7:	49 89 d7             	mov    r15,rdx
  4061fa:	49 8d 14 0b          	lea    rdx,[r11+rcx*1]
  4061fe:	48 8d 14 96          	lea    rdx,[rsi+rdx*4]
  406202:	48 89 54 24 d0       	mov    QWORD PTR [rsp-0x30],rdx
  406207:	4c 89 da             	mov    rdx,r11
  40620a:	4c 29 fa             	sub    rdx,r15
  40620d:	48 8d 04 0a          	lea    rax,[rdx+rcx*1]
  406211:	4c 8d 1c 86          	lea    r11,[rsi+rax*4]
  406215:	4a 8d 04 29          	lea    rax,[rcx+r13*1]
  406219:	4c 89 5c 24 d8       	mov    QWORD PTR [rsp-0x28],r11
  40621e:	4c 8d 1c 86          	lea    r11,[rsi+rax*4]
  406222:	4c 89 f8             	mov    rax,r15
  406225:	48 01 c8             	add    rax,rcx
  406228:	4c 89 5c 24 e0       	mov    QWORD PTR [rsp-0x20],r11
  40622d:	4c 8d 1c 86          	lea    r11,[rsi+rax*4]
  406231:	43 8d 04 40          	lea    eax,[r8+r8*2]
  406235:	01 c0                	add    eax,eax
  406237:	48 8d 0c 8e          	lea    rcx,[rsi+rcx*4]
  40623b:	4c 89 5c 24 e8       	mov    QWORD PTR [rsp-0x18],r11
  406240:	48 98                	cdqe   
  406242:	4c 8b 9c 24 20 02 00 	mov    r11,QWORD PTR [rsp+0x220]
  406249:	00 
  40624a:	48 89 4c 24 f0       	mov    QWORD PTR [rsp-0x10],rcx
  40624f:	48 8d 0c 85 00 00 00 	lea    rcx,[rax*4+0x0]
  406256:	00 
  406257:	48 89 8c 24 08 01 00 	mov    QWORD PTR [rsp+0x108],rcx
  40625e:	00 
  40625f:	4b 8d 0c 1e          	lea    rcx,[r14+r11*1]
  406263:	4c 89 f8             	mov    rax,r15
  406266:	48 89 8c 24 f0 00 00 	mov    QWORD PTR [rsp+0xf0],rcx
  40626d:	00 
  40626e:	4f 8d 3c 3a          	lea    r15,[r10+r15*1]
  406272:	4a 8d 0c 2a          	lea    rcx,[rdx+r13*1]
  406276:	4d 01 f2             	add    r10,r14
  406279:	4a 8d 14 8d 00 00 00 	lea    rdx,[r9*4+0x0]
  406280:	00 
  406281:	4c 89 94 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],r10
  406288:	00 
  406289:	4a 8d 34 29          	lea    rsi,[rcx+r13*1]
  40628d:	49 89 c2             	mov    r10,rax
  406290:	48 0f af c2          	imul   rax,rdx
  406294:	48 89 b4 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rsi
  40629b:	00 
  40629c:	4c 01 ee             	add    rsi,r13
  40629f:	48 89 b4 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rsi
  4062a6:	00 
  4062a7:	4c 01 ee             	add    rsi,r13
  4062aa:	4e 8d 04 2e          	lea    r8,[rsi+r13*1]
  4062ae:	48 89 b4 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],rsi
  4062b5:	00 
  4062b6:	48 89 c6             	mov    rsi,rax
  4062b9:	4c 01 f6             	add    rsi,r14
  4062bc:	48 89 b4 24 90 00 00 	mov    QWORD PTR [rsp+0x90],rsi
  4062c3:	00 
  4062c4:	4c 89 c6             	mov    rsi,r8
  4062c7:	4c 29 fe             	sub    rsi,r15
  4062ca:	4a 8d 34 2e          	lea    rsi,[rsi+r13*1]
  4062ce:	4e 8d 1c 2e          	lea    r11,[rsi+r13*1]
  4062d2:	4c 89 5c 24 70       	mov    QWORD PTR [rsp+0x70],r11
  4062d7:	4d 01 eb             	add    r11,r13
  4062da:	4c 89 5c 24 78       	mov    QWORD PTR [rsp+0x78],r11
  4062df:	4d 01 eb             	add    r11,r13
  4062e2:	4b 8d 04 2b          	lea    rax,[r11+r13*1]
  4062e6:	48 89 84 24 10 01 00 	mov    QWORD PTR [rsp+0x110],rax
  4062ed:	00 
  4062ee:	48 8d 42 04          	lea    rax,[rdx+0x4]
  4062f2:	49 0f af c2          	imul   rax,r10
  4062f6:	4c 89 9c 24 80 00 00 	mov    QWORD PTR [rsp+0x80],r11
  4062fd:	00 
  4062fe:	4d 0f af ca          	imul   r9,r10
  406302:	49 89 c3             	mov    r11,rax
  406305:	48 8b 84 24 10 01 00 	mov    rax,QWORD PTR [rsp+0x110]
  40630c:	00 
  40630d:	4d 01 f3             	add    r11,r14
  406310:	4c 29 f8             	sub    rax,r15
  406313:	4c 89 5c 24 68       	mov    QWORD PTR [rsp+0x68],r11
  406318:	4e 8d 1c 28          	lea    r11,[rax+r13*1]
  40631c:	48 8d 42 08          	lea    rax,[rdx+0x8]
  406320:	49 0f af c2          	imul   rax,r10
  406324:	4c 89 5c 24 a0       	mov    QWORD PTR [rsp-0x60],r11
  406329:	4d 01 eb             	add    r11,r13
  40632c:	48 89 c2             	mov    rdx,rax
  40632f:	4c 01 f2             	add    rdx,r14
  406332:	48 8d 47 08          	lea    rax,[rdi+0x8]
  406336:	48 89 54 24 40       	mov    QWORD PTR [rsp+0x40],rdx
  40633b:	48 89 c2             	mov    rdx,rax
  40633e:	49 0f af d2          	imul   rdx,r10
  406342:	48 8d 47 0a          	lea    rax,[rdi+0xa]
  406346:	4c 89 5c 24 58       	mov    QWORD PTR [rsp+0x58],r11
  40634b:	48 89 54 24 30       	mov    QWORD PTR [rsp+0x30],rdx
  406350:	48 89 c2             	mov    rdx,rax
  406353:	49 0f af d2          	imul   rdx,r10
  406357:	48 8b 84 24 b0 01 00 	mov    rax,QWORD PTR [rsp+0x1b0]
  40635e:	00 
  40635f:	4d 01 eb             	add    r11,r13
  406362:	48 89 54 24 38       	mov    QWORD PTR [rsp+0x38],rdx
  406367:	4b 8d 14 ce          	lea    rdx,[r14+r9*8]
  40636b:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
  406370:	4a 8d 14 68          	lea    rdx,[rax+r13*2]
  406374:	48 89 94 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],rdx
  40637b:	00 
  40637c:	4c 01 ea             	add    rdx,r13
  40637f:	4c 89 5c 24 48       	mov    QWORD PTR [rsp+0x48],r11
  406384:	48 89 94 24 e0 00 00 	mov    QWORD PTR [rsp+0xe0],rdx
  40638b:	00 
  40638c:	4d 01 eb             	add    r11,r13
  40638f:	4c 01 ea             	add    rdx,r13
  406392:	4c 89 5c 24 50       	mov    QWORD PTR [rsp+0x50],r11
  406397:	48 89 94 24 e8 00 00 	mov    QWORD PTR [rsp+0xe8],rdx
  40639e:	00 
  40639f:	4d 01 eb             	add    r11,r13
  4063a2:	4c 01 ea             	add    rdx,r13
  4063a5:	4c 89 bc 24 a8 01 00 	mov    QWORD PTR [rsp+0x1a8],r15
  4063ac:	00 
  4063ad:	4c 89 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],r8
  4063b4:	00 
  4063b5:	4c 89 5c 24 60       	mov    QWORD PTR [rsp+0x60],r11
  4063ba:	48 89 54 24 20       	mov    QWORD PTR [rsp+0x20],rdx
  4063bf:	48 8b 84 24 20 02 00 	mov    rax,QWORD PTR [rsp+0x220]
  4063c6:	00 
  4063c7:	4c 01 d0             	add    rax,r10
  4063ca:	48 01 c0             	add    rax,rax
  4063cd:	48 29 c2             	sub    rdx,rax
  4063d0:	48 8d 47 0c          	lea    rax,[rdi+0xc]
  4063d4:	48 8b 7c 24 f8       	mov    rdi,QWORD PTR [rsp-0x8]
  4063d9:	49 8d 14 96          	lea    rdx,[r14+rdx*4]
  4063dd:	49 8d 3c be          	lea    rdi,[r14+rdi*4]
  4063e1:	48 89 94 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],rdx
  4063e8:	00 
  4063e9:	48 89 c2             	mov    rdx,rax
  4063ec:	49 0f af d2          	imul   rdx,r10
  4063f0:	48 89 bc 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],rdi
  4063f7:	00 
  4063f8:	4c 89 d7             	mov    rdi,r10
  4063fb:	49 29 da             	sub    r10,rbx
  4063fe:	4c 89 d3             	mov    rbx,r10
  406401:	48 01 fb             	add    rbx,rdi
  406404:	48 8d 04 0b          	lea    rax,[rbx+rcx*1]
  406408:	48 8d 3c 85 00 00 00 	lea    rdi,[rax*4+0x0]
  40640f:	00 
  406410:	48 89 7c 24 08       	mov    QWORD PTR [rsp+0x8],rdi
  406415:	4c 89 ff             	mov    rdi,r15
  406418:	48 2b bc 24 10 01 00 	sub    rdi,QWORD PTR [rsp+0x110]
  40641f:	00 
  406420:	4d 29 c7             	sub    r15,r8
  406423:	48 89 94 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],rdx
  40642a:	00 
  40642b:	4c 89 3c 24          	mov    QWORD PTR [rsp],r15
  40642f:	48 89 bc 24 18 01 00 	mov    QWORD PTR [rsp+0x118],rdi
  406436:	00 
  406437:	49 8d 04 37          	lea    rax,[r15+rsi*1]
  40643b:	48 89 5c 24 10       	mov    QWORD PTR [rsp+0x10],rbx
  406440:	48 8d 1c 85 00 00 00 	lea    rbx,[rax*4+0x0]
  406447:	00 
  406448:	48 8b 44 24 f0       	mov    rax,QWORD PTR [rsp-0x10]
  40644d:	48 c7 84 24 20 02 00 	mov    QWORD PTR [rsp+0x220],0x0
  406454:	00 00 00 00 00 
  406459:	48 89 84 24 f8 01 00 	mov    QWORD PTR [rsp+0x1f8],rax
  406460:	00 
  406461:	48 8b 44 24 e8       	mov    rax,QWORD PTR [rsp-0x18]
  406466:	c7 84 24 b8 01 00 00 	mov    DWORD PTR [rsp+0x1b8],0x4
  40646d:	04 00 00 00 
  406471:	48 89 84 24 f0 01 00 	mov    QWORD PTR [rsp+0x1f0],rax
  406478:	00 
  406479:	48 8b 44 24 e0       	mov    rax,QWORD PTR [rsp-0x20]
  40647e:	31 c9                	xor    ecx,ecx
  406480:	48 89 84 24 e8 01 00 	mov    QWORD PTR [rsp+0x1e8],rax
  406487:	00 
  406488:	48 8b 44 24 d8       	mov    rax,QWORD PTR [rsp-0x28]
  40648d:	45 31 d2             	xor    r10d,r10d
  406490:	48 89 84 24 e0 01 00 	mov    QWORD PTR [rsp+0x1e0],rax
  406497:	00 
  406498:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  40649d:	48 89 84 24 d8 01 00 	mov    QWORD PTR [rsp+0x1d8],rax
  4064a4:	00 
  4064a5:	48 8b 44 24 c8       	mov    rax,QWORD PTR [rsp-0x38]
  4064aa:	48 89 84 24 d0 01 00 	mov    QWORD PTR [rsp+0x1d0],rax
  4064b1:	00 
  4064b2:	48 8b 44 24 c0       	mov    rax,QWORD PTR [rsp-0x40]
  4064b7:	48 89 84 24 c8 01 00 	mov    QWORD PTR [rsp+0x1c8],rax
  4064be:	00 
  4064bf:	48 8b 44 24 b8       	mov    rax,QWORD PTR [rsp-0x48]
  4064c4:	48 89 84 24 c0 01 00 	mov    QWORD PTR [rsp+0x1c0],rax
  4064cb:	00 
  4064cc:	48 8b 44 24 b0       	mov    rax,QWORD PTR [rsp-0x50]
  4064d1:	48 89 84 24 18 02 00 	mov    QWORD PTR [rsp+0x218],rax
  4064d8:	00 
  4064d9:	48 8b 44 24 f8       	mov    rax,QWORD PTR [rsp-0x8]
  4064de:	48 89 84 24 10 02 00 	mov    QWORD PTR [rsp+0x210],rax
  4064e5:	00 
  4064e6:	48 8b 44 24 a8       	mov    rax,QWORD PTR [rsp-0x58]
  4064eb:	48 89 84 24 08 02 00 	mov    QWORD PTR [rsp+0x208],rax
  4064f2:	00 
  4064f3:	48 8b 84 24 18 01 00 	mov    rax,QWORD PTR [rsp+0x118]
  4064fa:	00 
  4064fb:	48 03 44 24 a0       	add    rax,QWORD PTR [rsp-0x60]
  406500:	48 8d 3c 85 00 00 00 	lea    rdi,[rax*4+0x0]
  406507:	00 
  406508:	8b 84 24 bc 01 00 00 	mov    eax,DWORD PTR [rsp+0x1bc]
  40650f:	85 c0                	test   eax,eax
  406511:	0f 8e e4 09 00 00    	jle    406efb <channel_nhwc_ci_inner_s2+0xf0b>
  406517:	48 8b 94 24 20 02 00 	mov    rdx,QWORD PTR [rsp+0x220]
  40651e:	00 
  40651f:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
  406524:	4e 8d 0c 6a          	lea    r9,[rdx+r13*2]
  406528:	4f 8d 04 29          	lea    r8,[r9+r13*1]
  40652c:	4b 8d 34 28          	lea    rsi,[r8+r13*1]
  406530:	4e 8d 1c 2e          	lea    r11,[rsi+r13*1]
  406534:	4c 8b bc 24 00 02 00 	mov    r15,QWORD PTR [rsp+0x200]
  40653b:	00 
  40653c:	4d 89 de             	mov    r14,r11
  40653f:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  406543:	49 29 d1             	sub    r9,rdx
  406546:	49 29 d0             	sub    r8,rdx
  406549:	48 29 d6             	sub    rsi,rdx
  40654c:	49 29 d6             	sub    r14,rdx
  40654f:	48 89 8c 24 98 01 00 	mov    QWORD PTR [rsp+0x198],rcx
  406556:	00 
  406557:	48 8b 94 24 a0 01 00 	mov    rdx,QWORD PTR [rsp+0x1a0]
  40655e:	00 
  40655f:	48 8b 8c 24 f8 01 00 	mov    rcx,QWORD PTR [rsp+0x1f8]
  406566:	00 
  406567:	4c 01 d0             	add    rax,r10
  40656a:	49 c1 e7 03          	shl    r15,0x3
  40656e:	49 c1 e1 02          	shl    r9,0x2
  406572:	49 c1 e0 02          	shl    r8,0x2
  406576:	48 c1 e6 02          	shl    rsi,0x2
  40657a:	49 c1 e6 02          	shl    r14,0x2
  40657e:	c5 fc 28 c8          	vmovaps ymm1,ymm0
  406582:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  406586:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  40658a:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  40658e:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  406592:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  406596:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  40659a:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  40659e:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  4065a2:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  4065a6:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  4065aa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  4065b0:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  4065b4:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  4065b9:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  4065be:	4c 01 e2             	add    rdx,r12
  4065c1:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  4065c6:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  4065cb:	c4 42 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [r15+rax*1]
  4065d1:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  4065d6:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  4065db:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  4065e1:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  4065e6:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  4065eb:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  4065f1:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  4065f6:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  4065fb:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  406601:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  406606:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  40660b:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  406611:	48 83 c0 04          	add    rax,0x4
  406615:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  40661a:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  40661f:	48 39 c1             	cmp    rcx,rax
  406622:	75 8c                	jne    4065b0 <channel_nhwc_ci_inner_s2+0x5c0>
  406624:	48 8b 94 24 a8 01 00 	mov    rdx,QWORD PTR [rsp+0x1a8]
  40662b:	00 
  40662c:	4d 89 d8             	mov    r8,r11
  40662f:	49 29 d0             	sub    r8,rdx
  406632:	4d 01 e8             	add    r8,r13
  406635:	4f 8d 34 28          	lea    r14,[r8+r13*1]
  406639:	4f 8d 0c 2e          	lea    r9,[r14+r13*1]
  40663d:	4b 8d 34 29          	lea    rsi,[r9+r13*1]
  406641:	4c 29 da             	sub    rdx,r11
  406644:	4e 8d 3c 2e          	lea    r15,[rsi+r13*1]
  406648:	49 01 d1             	add    r9,rdx
  40664b:	48 01 d6             	add    rsi,rdx
  40664e:	49 01 d0             	add    r8,rdx
  406651:	49 01 d6             	add    r14,rdx
  406654:	48 8b 84 24 f0 00 00 	mov    rax,QWORD PTR [rsp+0xf0]
  40665b:	00 
  40665c:	4c 01 fa             	add    rdx,r15
  40665f:	4e 8d 1c 8d 00 00 00 	lea    r11,[r9*4+0x0]
  406666:	00 
  406667:	48 8b 8c 24 f0 01 00 	mov    rcx,QWORD PTR [rsp+0x1f0]
  40666e:	00 
  40666f:	4c 8d 0c b5 00 00 00 	lea    r9,[rsi*4+0x0]
  406676:	00 
  406677:	48 8d 34 95 00 00 00 	lea    rsi,[rdx*4+0x0]
  40667e:	00 
  40667f:	48 8b 94 24 20 01 00 	mov    rdx,QWORD PTR [rsp+0x120]
  406686:	00 
  406687:	4c 01 d0             	add    rax,r10
  40668a:	49 c1 e0 02          	shl    r8,0x2
  40668e:	49 c1 e6 02          	shl    r14,0x2
  406692:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  406698:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  40669c:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  4066a1:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  4066a6:	4c 01 e2             	add    rdx,r12
  4066a9:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  4066ae:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  4066b3:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  4066b9:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  4066be:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  4066c3:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  4066c9:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  4066ce:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  4066d3:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  4066d9:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  4066de:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  4066e3:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  4066e9:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  4066ee:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  4066f3:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  4066f9:	48 83 c0 04          	add    rax,0x4
  4066fd:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  406702:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  406707:	48 39 c1             	cmp    rcx,rax
  40670a:	75 8c                	jne    406698 <channel_nhwc_ci_inner_s2+0x6a8>
  40670c:	48 8b b4 24 a8 01 00 	mov    rsi,QWORD PTR [rsp+0x1a8]
  406713:	00 
  406714:	4d 89 f8             	mov    r8,r15
  406717:	49 29 f0             	sub    r8,rsi
  40671a:	4d 01 e8             	add    r8,r13
  40671d:	4f 8d 5c 05 00       	lea    r11,[r13+r8*1+0x0]
  406722:	4f 8d 4c 1d 00       	lea    r9,[r13+r11*1+0x0]
  406727:	4c 29 fe             	sub    rsi,r15
  40672a:	4b 8d 54 0d 00       	lea    rdx,[r13+r9*1+0x0]
  40672f:	4c 8d 34 16          	lea    r14,[rsi+rdx*1]
  406733:	4c 01 ea             	add    rdx,r13
  406736:	48 01 f2             	add    rdx,rsi
  406739:	48 8b 84 24 c8 00 00 	mov    rax,QWORD PTR [rsp+0xc8]
  406740:	00 
  406741:	49 01 f0             	add    r8,rsi
  406744:	49 01 f3             	add    r11,rsi
  406747:	49 01 f1             	add    r9,rsi
  40674a:	48 8b 8c 24 98 01 00 	mov    rcx,QWORD PTR [rsp+0x198]
  406751:	00 
  406752:	48 8d 34 95 00 00 00 	lea    rsi,[rdx*4+0x0]
  406759:	00 
  40675a:	4c 8b bc 24 e8 01 00 	mov    r15,QWORD PTR [rsp+0x1e8]
  406761:	00 
  406762:	48 8b 94 24 28 01 00 	mov    rdx,QWORD PTR [rsp+0x128]
  406769:	00 
  40676a:	4c 01 d0             	add    rax,r10
  40676d:	49 c1 e0 02          	shl    r8,0x2
  406771:	49 c1 e3 02          	shl    r11,0x2
  406775:	49 c1 e1 02          	shl    r9,0x2
  406779:	49 c1 e6 02          	shl    r14,0x2
  40677d:	0f 1f 00             	nop    DWORD PTR [rax]
  406780:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  406784:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  406789:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  40678e:	4c 01 e2             	add    rdx,r12
  406791:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  406796:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  40679b:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  4067a1:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  4067a6:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  4067ab:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  4067b1:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  4067b6:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  4067bb:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  4067c1:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  4067c6:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  4067cb:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  4067d1:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  4067d6:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  4067db:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  4067e1:	48 83 c0 04          	add    rax,0x4
  4067e5:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  4067ea:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  4067ef:	49 39 c7             	cmp    r15,rax
  4067f2:	75 8c                	jne    406780 <channel_nhwc_ci_inner_s2+0x790>
  4067f4:	48 8b 74 24 10       	mov    rsi,QWORD PTR [rsp+0x10]
  4067f9:	4c 8b 9c 24 98 00 00 	mov    r11,QWORD PTR [rsp+0x98]
  406800:	00 
  406801:	4c 8b 8c 24 a0 00 00 	mov    r9,QWORD PTR [rsp+0xa0]
  406808:	00 
  406809:	4c 8b 84 24 a8 00 00 	mov    r8,QWORD PTR [rsp+0xa8]
  406810:	00 
  406811:	48 8b 84 24 90 00 00 	mov    rax,QWORD PTR [rsp+0x90]
  406818:	00 
  406819:	49 01 f3             	add    r11,rsi
  40681c:	49 01 f1             	add    r9,rsi
  40681f:	49 01 f0             	add    r8,rsi
  406822:	48 8b 94 24 40 01 00 	mov    rdx,QWORD PTR [rsp+0x140]
  406829:	00 
  40682a:	48 03 b4 24 b0 00 00 	add    rsi,QWORD PTR [rsp+0xb0]
  406831:	00 
  406832:	4c 8b b4 24 e0 01 00 	mov    r14,QWORD PTR [rsp+0x1e0]
  406839:	00 
  40683a:	4c 8b 7c 24 08       	mov    r15,QWORD PTR [rsp+0x8]
  40683f:	4c 01 d0             	add    rax,r10
  406842:	49 c1 e3 02          	shl    r11,0x2
  406846:	49 c1 e1 02          	shl    r9,0x2
  40684a:	49 c1 e0 02          	shl    r8,0x2
  40684e:	48 c1 e6 02          	shl    rsi,0x2
  406852:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  406858:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  40685c:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  406861:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  406866:	4c 01 e2             	add    rdx,r12
  406869:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  40686e:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  406873:	c4 42 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [r15+rax*1]
  406879:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  40687e:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  406883:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  406889:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  40688e:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  406893:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  406899:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  40689e:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  4068a3:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  4068a9:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  4068ae:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  4068b3:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  4068b9:	48 83 c0 04          	add    rax,0x4
  4068bd:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  4068c2:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  4068c7:	49 39 c6             	cmp    r14,rax
  4068ca:	75 8c                	jne    406858 <channel_nhwc_ci_inner_s2+0x868>
  4068cc:	48 8b 34 24          	mov    rsi,QWORD PTR [rsp]
  4068d0:	4c 8b 5c 24 70       	mov    r11,QWORD PTR [rsp+0x70]
  4068d5:	4c 8b 4c 24 78       	mov    r9,QWORD PTR [rsp+0x78]
  4068da:	4c 8b 84 24 80 00 00 	mov    r8,QWORD PTR [rsp+0x80]
  4068e1:	00 
  4068e2:	48 8b 44 24 68       	mov    rax,QWORD PTR [rsp+0x68]
  4068e7:	49 01 f3             	add    r11,rsi
  4068ea:	49 01 f1             	add    r9,rsi
  4068ed:	49 01 f0             	add    r8,rsi
  4068f0:	48 8b 94 24 30 01 00 	mov    rdx,QWORD PTR [rsp+0x130]
  4068f7:	00 
  4068f8:	48 03 b4 24 10 01 00 	add    rsi,QWORD PTR [rsp+0x110]
  4068ff:	00 
  406900:	4c 8b b4 24 d8 01 00 	mov    r14,QWORD PTR [rsp+0x1d8]
  406907:	00 
  406908:	4c 01 d0             	add    rax,r10
  40690b:	49 c1 e3 02          	shl    r11,0x2
  40690f:	49 c1 e1 02          	shl    r9,0x2
  406913:	49 c1 e0 02          	shl    r8,0x2
  406917:	48 c1 e6 02          	shl    rsi,0x2
  40691b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  406920:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  406924:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  406929:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  40692e:	4c 01 e2             	add    rdx,r12
  406931:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  406936:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  40693b:	c4 62 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [rbx+rax*1]
  406941:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  406946:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  40694b:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  406951:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  406956:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  40695b:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  406961:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  406966:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  40696b:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  406971:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  406976:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  40697b:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  406981:	48 83 c0 04          	add    rax,0x4
  406985:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  40698a:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  40698f:	49 39 c6             	cmp    r14,rax
  406992:	75 8c                	jne    406920 <channel_nhwc_ci_inner_s2+0x930>
  406994:	48 8b b4 24 18 01 00 	mov    rsi,QWORD PTR [rsp+0x118]
  40699b:	00 
  40699c:	4c 8b 5c 24 58       	mov    r11,QWORD PTR [rsp+0x58]
  4069a1:	4c 8b 4c 24 48       	mov    r9,QWORD PTR [rsp+0x48]
  4069a6:	4c 8b 44 24 50       	mov    r8,QWORD PTR [rsp+0x50]
  4069ab:	48 8b 44 24 40       	mov    rax,QWORD PTR [rsp+0x40]
  4069b0:	49 01 f3             	add    r11,rsi
  4069b3:	49 01 f1             	add    r9,rsi
  4069b6:	49 01 f0             	add    r8,rsi
  4069b9:	48 8b 94 24 58 01 00 	mov    rdx,QWORD PTR [rsp+0x158]
  4069c0:	00 
  4069c1:	48 03 74 24 60       	add    rsi,QWORD PTR [rsp+0x60]
  4069c6:	4c 8b b4 24 d0 01 00 	mov    r14,QWORD PTR [rsp+0x1d0]
  4069cd:	00 
  4069ce:	4c 01 d0             	add    rax,r10
  4069d1:	49 c1 e3 02          	shl    r11,0x2
  4069d5:	49 c1 e1 02          	shl    r9,0x2
  4069d9:	49 c1 e0 02          	shl    r8,0x2
  4069dd:	48 c1 e6 02          	shl    rsi,0x2
  4069e1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  4069e8:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  4069ec:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  4069f1:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  4069f6:	4c 01 e2             	add    rdx,r12
  4069f9:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  4069fe:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  406a03:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  406a09:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  406a0e:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  406a13:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  406a19:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  406a1e:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  406a23:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  406a29:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  406a2e:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  406a33:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  406a39:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  406a3e:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  406a43:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  406a49:	48 83 c0 04          	add    rax,0x4
  406a4d:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  406a52:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  406a57:	49 39 c6             	cmp    r14,rax
  406a5a:	75 8c                	jne    4069e8 <channel_nhwc_ci_inner_s2+0x9f8>
  406a5c:	48 8b 84 24 20 02 00 	mov    rax,QWORD PTR [rsp+0x220]
  406a63:	00 
  406a64:	4c 8b 7c 24 30       	mov    r15,QWORD PTR [rsp+0x30]
  406a69:	48 8b 94 24 88 00 00 	mov    rdx,QWORD PTR [rsp+0x88]
  406a70:	00 
  406a71:	48 89 c6             	mov    rsi,rax
  406a74:	4c 8b b4 24 10 02 00 	mov    r14,QWORD PTR [rsp+0x210]
  406a7b:	00 
  406a7c:	4c 8b 9c 24 08 02 00 	mov    r11,QWORD PTR [rsp+0x208]
  406a83:	00 
  406a84:	4c 8b 8c 24 18 02 00 	mov    r9,QWORD PTR [rsp+0x218]
  406a8b:	00 
  406a8c:	48 01 c2             	add    rdx,rax
  406a8f:	4c 01 fe             	add    rsi,r15
  406a92:	49 29 d6             	sub    r14,rdx
  406a95:	49 29 d3             	sub    r11,rdx
  406a98:	49 29 d1             	sub    r9,rdx
  406a9b:	48 89 b4 24 98 01 00 	mov    QWORD PTR [rsp+0x198],rsi
  406aa2:	00 
  406aa3:	48 8b 94 24 00 02 00 	mov    rdx,QWORD PTR [rsp+0x200]
  406aaa:	00 
  406aab:	48 8b 74 24 38       	mov    rsi,QWORD PTR [rsp+0x38]
  406ab0:	48 2b 94 24 b0 01 00 	sub    rdx,QWORD PTR [rsp+0x1b0]
  406ab7:	00 
  406ab8:	48 01 f0             	add    rax,rsi
  406abb:	4e 8d 04 3a          	lea    r8,[rdx+r15*1]
  406abf:	48 89 84 24 90 01 00 	mov    QWORD PTR [rsp+0x190],rax
  406ac6:	00 
  406ac7:	48 01 f2             	add    rdx,rsi
  406aca:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
  406acf:	48 8d 34 95 00 00 00 	lea    rsi,[rdx*4+0x0]
  406ad6:	00 
  406ad7:	4c 8b bc 24 c8 01 00 	mov    r15,QWORD PTR [rsp+0x1c8]
  406ade:	00 
  406adf:	48 8b 94 24 38 01 00 	mov    rdx,QWORD PTR [rsp+0x138]
  406ae6:	00 
  406ae7:	4c 01 d0             	add    rax,r10
  406aea:	49 c1 e6 02          	shl    r14,0x2
  406aee:	49 c1 e3 02          	shl    r11,0x2
  406af2:	49 c1 e1 02          	shl    r9,0x2
  406af6:	49 c1 e0 02          	shl    r8,0x2
  406afa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  406b00:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  406b04:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  406b09:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  406b0e:	4c 01 e2             	add    rdx,r12
  406b11:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  406b16:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  406b1b:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  406b21:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  406b26:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  406b2b:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  406b31:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  406b36:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  406b3b:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  406b41:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  406b46:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  406b4b:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  406b51:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  406b56:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  406b5b:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  406b61:	48 83 c0 04          	add    rax,0x4
  406b65:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  406b6a:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  406b6f:	49 39 c7             	cmp    r15,rax
  406b72:	75 8c                	jne    406b00 <channel_nhwc_ci_inner_s2+0xb10>
  406b74:	48 8b b4 24 00 02 00 	mov    rsi,QWORD PTR [rsp+0x200]
  406b7b:	00 
  406b7c:	48 8b 94 24 b0 01 00 	mov    rdx,QWORD PTR [rsp+0x1b0]
  406b83:	00 
  406b84:	4c 8d 34 f5 00 00 00 	lea    r14,[rsi*8+0x0]
  406b8b:	00 
  406b8c:	4c 8b 9c 24 d8 00 00 	mov    r11,QWORD PTR [rsp+0xd8]
  406b93:	00 
  406b94:	4c 8b 8c 24 e0 00 00 	mov    r9,QWORD PTR [rsp+0xe0]
  406b9b:	00 
  406b9c:	4c 8b 84 24 e8 00 00 	mov    r8,QWORD PTR [rsp+0xe8]
  406ba3:	00 
  406ba4:	48 8b 74 24 20       	mov    rsi,QWORD PTR [rsp+0x20]
  406ba9:	48 8b 84 24 d0 00 00 	mov    rax,QWORD PTR [rsp+0xd0]
  406bb0:	00 
  406bb1:	49 29 d3             	sub    r11,rdx
  406bb4:	49 29 d1             	sub    r9,rdx
  406bb7:	49 29 d0             	sub    r8,rdx
  406bba:	48 29 d6             	sub    rsi,rdx
  406bbd:	4c 8b bc 24 c0 01 00 	mov    r15,QWORD PTR [rsp+0x1c0]
  406bc4:	00 
  406bc5:	48 8b 94 24 48 01 00 	mov    rdx,QWORD PTR [rsp+0x148]
  406bcc:	00 
  406bcd:	4c 01 d0             	add    rax,r10
  406bd0:	49 c1 e3 02          	shl    r11,0x2
  406bd4:	49 c1 e1 02          	shl    r9,0x2
  406bd8:	49 c1 e0 02          	shl    r8,0x2
  406bdc:	48 c1 e6 02          	shl    rsi,0x2
  406be0:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  406be4:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  406be9:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  406bee:	4c 01 e2             	add    rdx,r12
  406bf1:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  406bf6:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  406bfb:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  406c01:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  406c06:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  406c0b:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  406c11:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  406c16:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  406c1b:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  406c21:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  406c26:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  406c2b:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  406c31:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  406c36:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  406c3b:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  406c41:	48 83 c0 04          	add    rax,0x4
  406c45:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  406c4a:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  406c4f:	49 39 c7             	cmp    r15,rax
  406c52:	75 8c                	jne    406be0 <channel_nhwc_ci_inner_s2+0xbf0>
  406c54:	4c 8b 84 24 c0 00 00 	mov    r8,QWORD PTR [rsp+0xc0]
  406c5b:	00 
  406c5c:	48 8b b4 24 10 02 00 	mov    rsi,QWORD PTR [rsp+0x210]
  406c63:	00 
  406c64:	4c 8b 9c 24 98 01 00 	mov    r11,QWORD PTR [rsp+0x198]
  406c6b:	00 
  406c6c:	4c 8b bc 24 08 02 00 	mov    r15,QWORD PTR [rsp+0x208]
  406c73:	00 
  406c74:	4c 8b b4 24 18 02 00 	mov    r14,QWORD PTR [rsp+0x218]
  406c7b:	00 
  406c7c:	4c 8b 8c 24 90 01 00 	mov    r9,QWORD PTR [rsp+0x190]
  406c83:	00 
  406c84:	48 8b 84 24 b8 00 00 	mov    rax,QWORD PTR [rsp+0xb8]
  406c8b:	00 
  406c8c:	4c 03 84 24 20 02 00 	add    r8,QWORD PTR [rsp+0x220]
  406c93:	00 
  406c94:	49 29 f7             	sub    r15,rsi
  406c97:	49 29 f6             	sub    r14,rsi
  406c9a:	49 29 f3             	sub    r11,rsi
  406c9d:	49 29 f1             	sub    r9,rsi
  406ca0:	49 29 f0             	sub    r8,rsi
  406ca3:	48 89 8c 24 98 01 00 	mov    QWORD PTR [rsp+0x198],rcx
  406caa:	00 
  406cab:	48 8b 94 24 50 01 00 	mov    rdx,QWORD PTR [rsp+0x150]
  406cb2:	00 
  406cb3:	8b 8c 24 bc 01 00 00 	mov    ecx,DWORD PTR [rsp+0x1bc]
  406cba:	4c 01 d0             	add    rax,r10
  406cbd:	49 c1 e7 02          	shl    r15,0x2
  406cc1:	49 c1 e6 02          	shl    r14,0x2
  406cc5:	49 c1 e3 02          	shl    r11,0x2
  406cc9:	49 c1 e1 02          	shl    r9,0x2
  406ccd:	49 c1 e0 02          	shl    r8,0x2
  406cd1:	31 f6                	xor    esi,esi
  406cd3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  406cd8:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  406cdc:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  406ce1:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  406ce6:	ff c6                	inc    esi
  406ce8:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  406ced:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  406cf2:	c4 42 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [r15+rax*1]
  406cf8:	4c 01 e2             	add    rdx,r12
  406cfb:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  406d00:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  406d05:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  406d0b:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  406d10:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  406d15:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  406d1b:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  406d20:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  406d25:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  406d2b:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  406d30:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  406d35:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  406d3b:	48 83 c0 04          	add    rax,0x4
  406d3f:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  406d44:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  406d49:	39 f1                	cmp    ecx,esi
  406d4b:	7f 8b                	jg     406cd8 <channel_nhwc_ci_inner_s2+0xce8>
  406d4d:	48 8b 8c 24 98 01 00 	mov    rcx,QWORD PTR [rsp+0x198]
  406d54:	00 
  406d55:	48 8b 84 24 80 01 00 	mov    rax,QWORD PTR [rsp+0x180]
  406d5c:	00 
  406d5d:	48 8b b4 24 00 01 00 	mov    rsi,QWORD PTR [rsp+0x100]
  406d64:	00 
  406d65:	c5 7c 11 1c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm11
  406d6a:	c5 7c 11 54 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm10
  406d70:	48 8b 84 24 88 01 00 	mov    rax,QWORD PTR [rsp+0x188]
  406d77:	00 
  406d78:	48 01 b4 24 08 02 00 	add    QWORD PTR [rsp+0x208],rsi
  406d7f:	00 
  406d80:	c5 7c 11 0c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm9
  406d85:	c5 7c 11 44 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm8
  406d8b:	48 8b 84 24 78 01 00 	mov    rax,QWORD PTR [rsp+0x178]
  406d92:	00 
  406d93:	48 01 b4 24 10 02 00 	add    QWORD PTR [rsp+0x210],rsi
  406d9a:	00 
  406d9b:	c5 fc 11 3c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm7
  406da0:	c5 fc 11 74 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm6
  406da6:	48 8b 84 24 70 01 00 	mov    rax,QWORD PTR [rsp+0x170]
  406dad:	00 
  406dae:	48 01 b4 24 18 02 00 	add    QWORD PTR [rsp+0x218],rsi
  406db5:	00 
  406db6:	c5 fc 11 2c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm5
  406dbb:	c5 fc 11 64 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm4
  406dc1:	48 8b 84 24 68 01 00 	mov    rax,QWORD PTR [rsp+0x168]
  406dc8:	00 
  406dc9:	c5 fc 11 1c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm3
  406dce:	c5 fc 11 54 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm2
  406dd4:	48 8b 84 24 60 01 00 	mov    rax,QWORD PTR [rsp+0x160]
  406ddb:	00 
  406ddc:	c5 fc 11 0c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm1
  406de1:	c5 fc 11 44 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm0
  406de7:	48 8b 84 24 f8 00 00 	mov    rax,QWORD PTR [rsp+0xf8]
  406dee:	00 
  406def:	48 01 84 24 c0 01 00 	add    QWORD PTR [rsp+0x1c0],rax
  406df6:	00 
  406df7:	48 01 84 24 c8 01 00 	add    QWORD PTR [rsp+0x1c8],rax
  406dfe:	00 
  406dff:	48 01 84 24 d0 01 00 	add    QWORD PTR [rsp+0x1d0],rax
  406e06:	00 
  406e07:	49 01 c2             	add    r10,rax
  406e0a:	48 01 84 24 d8 01 00 	add    QWORD PTR [rsp+0x1d8],rax
  406e11:	00 
  406e12:	48 01 84 24 e0 01 00 	add    QWORD PTR [rsp+0x1e0],rax
  406e19:	00 
  406e1a:	48 01 84 24 e8 01 00 	add    QWORD PTR [rsp+0x1e8],rax
  406e21:	00 
  406e22:	48 01 84 24 f0 01 00 	add    QWORD PTR [rsp+0x1f0],rax
  406e29:	00 
  406e2a:	48 01 b4 24 20 02 00 	add    QWORD PTR [rsp+0x220],rsi
  406e31:	00 
  406e32:	48 01 84 24 f8 01 00 	add    QWORD PTR [rsp+0x1f8],rax
  406e39:	00 
  406e3a:	48 03 8c 24 08 01 00 	add    rcx,QWORD PTR [rsp+0x108]
  406e41:	00 
  406e42:	ff 8c 24 b8 01 00 00 	dec    DWORD PTR [rsp+0x1b8]
  406e49:	0f 85 b9 f6 ff ff    	jne    406508 <channel_nhwc_ci_inner_s2+0x518>
  406e4f:	48 83 84 24 a0 01 00 	add    QWORD PTR [rsp+0x1a0],0x40
  406e56:	00 40 
  406e58:	48 83 84 24 80 01 00 	add    QWORD PTR [rsp+0x180],0x40
  406e5f:	00 40 
  406e61:	48 83 84 24 88 01 00 	add    QWORD PTR [rsp+0x188],0x40
  406e68:	00 40 
  406e6a:	48 83 84 24 78 01 00 	add    QWORD PTR [rsp+0x178],0x40
  406e71:	00 40 
  406e73:	48 8b 84 24 a0 01 00 	mov    rax,QWORD PTR [rsp+0x1a0]
  406e7a:	00 
  406e7b:	48 83 84 24 70 01 00 	add    QWORD PTR [rsp+0x170],0x40
  406e82:	00 40 
  406e84:	48 83 84 24 68 01 00 	add    QWORD PTR [rsp+0x168],0x40
  406e8b:	00 40 
  406e8d:	48 83 84 24 60 01 00 	add    QWORD PTR [rsp+0x160],0x40
  406e94:	00 40 
  406e96:	48 83 84 24 50 01 00 	add    QWORD PTR [rsp+0x150],0x40
  406e9d:	00 40 
  406e9f:	48 83 84 24 48 01 00 	add    QWORD PTR [rsp+0x148],0x40
  406ea6:	00 40 
  406ea8:	48 83 84 24 38 01 00 	add    QWORD PTR [rsp+0x138],0x40
  406eaf:	00 40 
  406eb1:	48 83 84 24 58 01 00 	add    QWORD PTR [rsp+0x158],0x40
  406eb8:	00 40 
  406eba:	48 83 84 24 30 01 00 	add    QWORD PTR [rsp+0x130],0x40
  406ec1:	00 40 
  406ec3:	48 83 84 24 40 01 00 	add    QWORD PTR [rsp+0x140],0x40
  406eca:	00 40 
  406ecc:	48 83 84 24 28 01 00 	add    QWORD PTR [rsp+0x128],0x40
  406ed3:	00 40 
  406ed5:	48 83 84 24 20 01 00 	add    QWORD PTR [rsp+0x120],0x40
  406edc:	00 40 
  406ede:	48 3b 44 24 98       	cmp    rax,QWORD PTR [rsp-0x68]
  406ee3:	0f 85 5f f5 ff ff    	jne    406448 <channel_nhwc_ci_inner_s2+0x458>
  406ee9:	c5 f8 77             	vzeroupper 
  406eec:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  406ef0:	5b                   	pop    rbx
  406ef1:	41 5c                	pop    r12
  406ef3:	41 5d                	pop    r13
  406ef5:	41 5e                	pop    r14
  406ef7:	41 5f                	pop    r15
  406ef9:	5d                   	pop    rbp
  406efa:	c3                   	ret    
  406efb:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  406eff:	c5 fc 28 c8          	vmovaps ymm1,ymm0
  406f03:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  406f07:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  406f0b:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  406f0f:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  406f13:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  406f17:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  406f1b:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  406f1f:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  406f23:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  406f27:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  406f2b:	e9 25 fe ff ff       	jmp    406d55 <channel_nhwc_ci_inner_s2+0xd65>

0000000000406f30 <spatial_s2>:
  406f30:	55                   	push   rbp
  406f31:	48 89 e5             	mov    rbp,rsp
  406f34:	41 57                	push   r15
  406f36:	41 56                	push   r14
  406f38:	41 55                	push   r13
  406f3a:	41 54                	push   r12
  406f3c:	53                   	push   rbx
  406f3d:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  406f41:	48 83 ec 28          	sub    rsp,0x28
  406f45:	48 89 7c 24 a0       	mov    QWORD PTR [rsp-0x60],rdi
  406f4a:	89 4c 24 bc          	mov    DWORD PTR [rsp-0x44],ecx
  406f4e:	45 85 c0             	test   r8d,r8d
  406f51:	0f 8e 31 07 00 00    	jle    407688 <spatial_s2+0x758>
  406f57:	48 63 c1             	movsxd rax,ecx
  406f5a:	4c 8d 3c c0          	lea    r15,[rax+rax*8]
  406f5e:	8d 41 ff             	lea    eax,[rcx-0x1]
  406f61:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  406f65:	48 8d 5c 86 24       	lea    rbx,[rsi+rax*4+0x24]
  406f6a:	41 8d 40 ff          	lea    eax,[r8-0x1]
  406f6e:	c1 e8 02             	shr    eax,0x2
  406f71:	48 8d 04 40          	lea    rax,[rax+rax*2]
  406f75:	48 c1 e0 07          	shl    rax,0x7
  406f79:	48 8d 84 02 80 01 00 	lea    rax,[rdx+rax*1+0x180]
  406f80:	00 
  406f81:	48 89 44 24 c0       	mov    QWORD PTR [rsp-0x40],rax
  406f86:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  406f8a:	4d 63 c9             	movsxd r9,r9d
  406f8d:	48 c1 e0 02          	shl    rax,0x2
  406f91:	48 01 c7             	add    rdi,rax
  406f94:	4d 89 ca             	mov    r10,r9
  406f97:	4c 0f af d0          	imul   r10,rax
  406f9b:	48 01 f8             	add    rax,rdi
  406f9e:	48 89 7c 24 a8       	mov    QWORD PTR [rsp-0x58],rdi
  406fa3:	48 89 44 24 b0       	mov    QWORD PTR [rsp-0x50],rax
  406fa8:	4d 89 fe             	mov    r14,r15
  406fab:	4e 8d 2c fe          	lea    r13,[rsi+r15*8]
  406faf:	49 89 d3             	mov    r11,rdx
  406fb2:	49 c1 e6 04          	shl    r14,0x4
  406fb6:	49 89 f4             	mov    r12,rsi
  406fb9:	49 c1 e7 02          	shl    r15,0x2
  406fbd:	0f 1f 00             	nop    DWORD PTR [rax]
  406fc0:	8b 44 24 bc          	mov    eax,DWORD PTR [rsp-0x44]
  406fc4:	85 c0                	test   eax,eax
  406fc6:	0f 8e cb 06 00 00    	jle    407697 <spatial_s2+0x767>
  406fcc:	c4 41 08 57 f6       	vxorps xmm14,xmm14,xmm14
  406fd1:	48 8b 4c 24 a0       	mov    rcx,QWORD PTR [rsp-0x60]
  406fd6:	48 8b 54 24 b0       	mov    rdx,QWORD PTR [rsp-0x50]
  406fdb:	48 8b 44 24 a8       	mov    rax,QWORD PTR [rsp-0x58]
  406fe0:	4f 8d 0c 27          	lea    r9,[r15+r12*1]
  406fe4:	4f 8d 04 2f          	lea    r8,[r15+r13*1]
  406fe8:	4c 89 ef             	mov    rdi,r13
  406feb:	4c 89 e6             	mov    rsi,r12
  406fee:	c5 7c 29 f1          	vmovaps ymm1,ymm14
  406ff2:	c5 7c 29 74 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm14
  406ff8:	c4 41 7c 28 de       	vmovaps ymm11,ymm14
  406ffd:	c5 7c 29 f0          	vmovaps ymm0,ymm14
  407001:	c4 41 7c 28 d6       	vmovaps ymm10,ymm14
  407006:	c5 7c 29 f2          	vmovaps ymm2,ymm14
  40700a:	c5 7c 29 f3          	vmovaps ymm3,ymm14
  40700e:	c5 7c 29 f4          	vmovaps ymm4,ymm14
  407012:	c5 7c 29 f5          	vmovaps ymm5,ymm14
  407016:	c5 7c 29 f6          	vmovaps ymm6,ymm14
  40701a:	c4 41 7c 28 ee       	vmovaps ymm13,ymm14
  40701f:	90                   	nop
  407020:	c5 fc 10 39          	vmovups ymm7,YMMWORD PTR [rcx]
  407024:	c5 7c 10 a1 80 00 00 	vmovups ymm12,YMMWORD PTR [rcx+0x80]
  40702b:	00 
  40702c:	c5 44 c6 49 20 88    	vshufps ymm9,ymm7,YMMWORD PTR [rcx+0x20],0x88
  407032:	c5 fc 10 79 40       	vmovups ymm7,YMMWORD PTR [rcx+0x40]
  407037:	c4 43 fd 01 c9 d8    	vpermpd ymm9,ymm9,0xd8
  40703d:	c5 44 c6 41 60 88    	vshufps ymm8,ymm7,YMMWORD PTR [rcx+0x60],0x88
  407043:	c5 fd 6f 3d b5 09 00 	vmovdqa ymm7,YMMWORD PTR [rip+0x9b5]        # 407a00 <nvariants+0xa0>
  40704a:	00 
  40704b:	c4 43 fd 01 c0 d8    	vpermpd ymm8,ymm8,0xd8
  407051:	c4 e2 45 2c b9 a0 00 	vmaskmovps ymm7,ymm7,YMMWORD PTR [rcx+0xa0]
  407058:	00 00 
  40705a:	c5 9c c6 ff 88       	vshufps ymm7,ymm12,ymm7,0x88
  40705f:	c4 62 7d 18 26       	vbroadcastss ymm12,DWORD PTR [rsi]
  407064:	c4 e3 fd 01 ff d8    	vpermpd ymm7,ymm7,0xd8
  40706a:	c4 c2 1d b8 e1       	vfmadd231ps ymm4,ymm12,ymm9
  40706f:	c4 c2 1d b8 d8       	vfmadd231ps ymm3,ymm12,ymm8
  407074:	c4 62 1d b8 ef       	vfmadd231ps ymm13,ymm12,ymm7
  407079:	c4 42 7d 18 21       	vbroadcastss ymm12,DWORD PTR [r9]
  40707e:	c4 62 7d 18 3f       	vbroadcastss ymm15,DWORD PTR [rdi]
  407083:	c4 c2 1d b8 d1       	vfmadd231ps ymm2,ymm12,ymm9
  407088:	c4 c2 1d b8 c8       	vfmadd231ps ymm1,ymm12,ymm8
  40708d:	c4 62 2d 98 e7       	vfmadd132ps ymm12,ymm10,ymm7
  407092:	c4 42 7d 18 10       	vbroadcastss ymm10,DWORD PTR [r8]
  407097:	c4 c2 05 b8 c1       	vfmadd231ps ymm0,ymm15,ymm9
  40709c:	c4 c2 2d b8 f0       	vfmadd231ps ymm6,ymm10,ymm8
  4070a1:	c4 c2 05 b8 e8       	vfmadd231ps ymm5,ymm15,ymm8
  4070a6:	c4 62 2d a8 4c 24 08 	vfmadd213ps ymm9,ymm10,YMMWORD PTR [rsp+0x8]
  4070ad:	c4 62 25 98 ff       	vfmadd132ps ymm15,ymm11,ymm7
  4070b2:	c4 c2 0d 98 fa       	vfmadd132ps ymm7,ymm14,ymm10
  4070b7:	c5 7d 6f 15 41 09 00 	vmovdqa ymm10,YMMWORD PTR [rip+0x941]        # 407a00 <nvariants+0xa0>
  4070be:	00 
  4070bf:	c5 7c 10 59 04       	vmovups ymm11,YMMWORD PTR [rcx+0x4]
  4070c4:	c4 62 2d 2c b1 a4 00 	vmaskmovps ymm14,ymm10,YMMWORD PTR [rcx+0xa4]
  4070cb:	00 00 
  4070cd:	c5 7c 10 91 84 00 00 	vmovups ymm10,YMMWORD PTR [rcx+0x84]
  4070d4:	00 
  4070d5:	c5 7c 10 41 44       	vmovups ymm8,YMMWORD PTR [rcx+0x44]
  4070da:	c4 41 2c c6 f6 88    	vshufps ymm14,ymm10,ymm14,0x88
  4070e0:	c4 43 fd 01 d6 d8    	vpermpd ymm10,ymm14,0xd8
  4070e6:	c4 62 7d 18 76 04    	vbroadcastss ymm14,DWORD PTR [rsi+0x4]
  4070ec:	c5 24 c6 59 24 88    	vshufps ymm11,ymm11,YMMWORD PTR [rcx+0x24],0x88
  4070f2:	c5 3c c6 41 64 88    	vshufps ymm8,ymm8,YMMWORD PTR [rcx+0x64],0x88
  4070f8:	c4 43 fd 01 db d8    	vpermpd ymm11,ymm11,0xd8
  4070fe:	c4 43 fd 01 c0 d8    	vpermpd ymm8,ymm8,0xd8
  407104:	c4 c2 0d b8 e3       	vfmadd231ps ymm4,ymm14,ymm11
  407109:	c4 c2 0d b8 d8       	vfmadd231ps ymm3,ymm14,ymm8
  40710e:	c4 42 0d b8 ea       	vfmadd231ps ymm13,ymm14,ymm10
  407113:	c4 42 7d 18 71 04    	vbroadcastss ymm14,DWORD PTR [r9+0x4]
  407119:	48 83 c6 24          	add    rsi,0x24
  40711d:	c4 c2 0d b8 d3       	vfmadd231ps ymm2,ymm14,ymm11
  407122:	c4 c2 0d b8 c8       	vfmadd231ps ymm1,ymm14,ymm8
  407127:	c4 42 0d b8 e2       	vfmadd231ps ymm12,ymm14,ymm10
  40712c:	c4 62 7d 18 77 04    	vbroadcastss ymm14,DWORD PTR [rdi+0x4]
  407132:	49 83 c1 24          	add    r9,0x24
  407136:	c4 42 0d b8 fa       	vfmadd231ps ymm15,ymm14,ymm10
  40713b:	c4 c2 0d b8 c3       	vfmadd231ps ymm0,ymm14,ymm11
  407140:	c4 c2 0d b8 e8       	vfmadd231ps ymm5,ymm14,ymm8
  407145:	c4 42 7d 18 70 04    	vbroadcastss ymm14,DWORD PTR [r8+0x4]
  40714b:	48 83 c7 24          	add    rdi,0x24
  40714f:	c4 42 0d b8 cb       	vfmadd231ps ymm9,ymm14,ymm11
  407154:	c5 7d 6f 1d a4 08 00 	vmovdqa ymm11,YMMWORD PTR [rip+0x8a4]        # 407a00 <nvariants+0xa0>
  40715b:	00 
  40715c:	c4 42 4d 98 c6       	vfmadd132ps ymm8,ymm6,ymm14
  407161:	c5 fc 10 71 08       	vmovups ymm6,YMMWORD PTR [rcx+0x8]
  407166:	c4 42 45 98 f2       	vfmadd132ps ymm14,ymm7,ymm10
  40716b:	c4 62 25 2c 91 a8 00 	vmaskmovps ymm10,ymm11,YMMWORD PTR [rcx+0xa8]
  407172:	00 00 
  407174:	c5 7c 10 99 88 00 00 	vmovups ymm11,YMMWORD PTR [rcx+0x88]
  40717b:	00 
  40717c:	c5 cc c6 79 28 88    	vshufps ymm7,ymm6,YMMWORD PTR [rcx+0x28],0x88
  407182:	c5 fc 10 71 48       	vmovups ymm6,YMMWORD PTR [rcx+0x48]
  407187:	c4 41 24 c6 d2 88    	vshufps ymm10,ymm11,ymm10,0x88
  40718d:	c4 62 7d 18 5e e4    	vbroadcastss ymm11,DWORD PTR [rsi-0x1c]
  407193:	c4 43 fd 01 d2 d8    	vpermpd ymm10,ymm10,0xd8
  407199:	c4 e3 fd 01 ff d8    	vpermpd ymm7,ymm7,0xd8
  40719f:	c5 cc c6 71 68 88    	vshufps ymm6,ymm6,YMMWORD PTR [rcx+0x68],0x88
  4071a5:	c4 e3 fd 01 f6 d8    	vpermpd ymm6,ymm6,0xd8
  4071ab:	c4 42 25 b8 ea       	vfmadd231ps ymm13,ymm11,ymm10
  4071b0:	c4 e2 25 b8 e7       	vfmadd231ps ymm4,ymm11,ymm7
  4071b5:	c4 e2 25 b8 de       	vfmadd231ps ymm3,ymm11,ymm6
  4071ba:	c4 42 7d 18 59 e4    	vbroadcastss ymm11,DWORD PTR [r9-0x1c]
  4071c0:	4c 01 d1             	add    rcx,r10
  4071c3:	c4 42 25 b8 e2       	vfmadd231ps ymm12,ymm11,ymm10
  4071c8:	c4 e2 25 b8 d7       	vfmadd231ps ymm2,ymm11,ymm7
  4071cd:	c4 e2 25 b8 ce       	vfmadd231ps ymm1,ymm11,ymm6
  4071d2:	c4 62 7d 18 5f e4    	vbroadcastss ymm11,DWORD PTR [rdi-0x1c]
  4071d8:	49 83 c0 24          	add    r8,0x24
  4071dc:	c4 e2 25 b8 c7       	vfmadd231ps ymm0,ymm11,ymm7
  4071e1:	c4 e2 25 b8 ee       	vfmadd231ps ymm5,ymm11,ymm6
  4071e6:	c4 42 05 98 da       	vfmadd132ps ymm11,ymm15,ymm10
  4071eb:	c4 42 7d 18 78 e4    	vbroadcastss ymm15,DWORD PTR [r8-0x1c]
  4071f1:	c4 c2 3d 98 f7       	vfmadd132ps ymm6,ymm8,ymm15
  4071f6:	c4 c2 35 98 ff       	vfmadd132ps ymm7,ymm9,ymm15
  4071fb:	c4 42 0d 98 fa       	vfmadd132ps ymm15,ymm14,ymm10
  407200:	c5 7d 6f 15 f8 07 00 	vmovdqa ymm10,YMMWORD PTR [rip+0x7f8]        # 407a00 <nvariants+0xa0>
  407207:	00 
  407208:	c5 7c 10 00          	vmovups ymm8,YMMWORD PTR [rax]
  40720c:	c4 62 2d 2c b0 a0 00 	vmaskmovps ymm14,ymm10,YMMWORD PTR [rax+0xa0]
  407213:	00 00 
  407215:	c5 7c 10 90 80 00 00 	vmovups ymm10,YMMWORD PTR [rax+0x80]
  40721c:	00 
  40721d:	c5 3c c6 48 20 88    	vshufps ymm9,ymm8,YMMWORD PTR [rax+0x20],0x88
  407223:	c5 7c 10 40 40       	vmovups ymm8,YMMWORD PTR [rax+0x40]
  407228:	c4 41 2c c6 f6 88    	vshufps ymm14,ymm10,ymm14,0x88
  40722e:	c4 62 7d 18 56 e8    	vbroadcastss ymm10,DWORD PTR [rsi-0x18]
  407234:	c4 43 fd 01 c9 d8    	vpermpd ymm9,ymm9,0xd8
  40723a:	c4 43 fd 01 f6 d8    	vpermpd ymm14,ymm14,0xd8
  407240:	c5 3c c6 40 60 88    	vshufps ymm8,ymm8,YMMWORD PTR [rax+0x60],0x88
  407246:	c4 43 fd 01 c0 d8    	vpermpd ymm8,ymm8,0xd8
  40724c:	c4 c2 2d b8 e1       	vfmadd231ps ymm4,ymm10,ymm9
  407251:	c4 c2 2d b8 d8       	vfmadd231ps ymm3,ymm10,ymm8
  407256:	c4 42 15 98 d6       	vfmadd132ps ymm10,ymm13,ymm14
  40725b:	c4 42 7d 18 69 e8    	vbroadcastss ymm13,DWORD PTR [r9-0x18]
  407261:	c4 c2 15 b8 d1       	vfmadd231ps ymm2,ymm13,ymm9
  407266:	c4 c2 15 b8 c8       	vfmadd231ps ymm1,ymm13,ymm8
  40726b:	c4 42 1d 98 ee       	vfmadd132ps ymm13,ymm12,ymm14
  407270:	c4 62 7d 18 67 e8    	vbroadcastss ymm12,DWORD PTR [rdi-0x18]
  407276:	c4 c2 1d b8 c1       	vfmadd231ps ymm0,ymm12,ymm9
  40727b:	c4 c2 1d b8 e8       	vfmadd231ps ymm5,ymm12,ymm8
  407280:	c4 42 1d b8 de       	vfmadd231ps ymm11,ymm12,ymm14
  407285:	c4 42 7d 18 60 e8    	vbroadcastss ymm12,DWORD PTR [r8-0x18]
  40728b:	c4 42 4d 98 c4       	vfmadd132ps ymm8,ymm6,ymm12
  407290:	c4 c2 1d b8 f9       	vfmadd231ps ymm7,ymm12,ymm9
  407295:	c4 42 05 98 e6       	vfmadd132ps ymm12,ymm15,ymm14
  40729a:	c5 7d 6f 3d 5e 07 00 	vmovdqa ymm15,YMMWORD PTR [rip+0x75e]        # 407a00 <nvariants+0xa0>
  4072a1:	00 
  4072a2:	c5 fc 10 70 04       	vmovups ymm6,YMMWORD PTR [rax+0x4]
  4072a7:	c4 62 05 2c b0 a4 00 	vmaskmovps ymm14,ymm15,YMMWORD PTR [rax+0xa4]
  4072ae:	00 00 
  4072b0:	c5 7c 10 b8 84 00 00 	vmovups ymm15,YMMWORD PTR [rax+0x84]
  4072b7:	00 
  4072b8:	c5 4c c6 48 24 88    	vshufps ymm9,ymm6,YMMWORD PTR [rax+0x24],0x88
  4072be:	c5 fc 10 70 44       	vmovups ymm6,YMMWORD PTR [rax+0x44]
  4072c3:	c4 41 04 c6 f6 88    	vshufps ymm14,ymm15,ymm14,0x88
  4072c9:	c4 62 7d 18 7e ec    	vbroadcastss ymm15,DWORD PTR [rsi-0x14]
  4072cf:	c4 43 fd 01 c9 d8    	vpermpd ymm9,ymm9,0xd8
  4072d5:	c4 43 fd 01 f6 d8    	vpermpd ymm14,ymm14,0xd8
  4072db:	c5 cc c6 70 64 88    	vshufps ymm6,ymm6,YMMWORD PTR [rax+0x64],0x88
  4072e1:	c4 e3 fd 01 f6 d8    	vpermpd ymm6,ymm6,0xd8
  4072e7:	c4 c2 05 b8 e1       	vfmadd231ps ymm4,ymm15,ymm9
  4072ec:	c4 e2 05 b8 de       	vfmadd231ps ymm3,ymm15,ymm6
  4072f1:	c4 42 2d 98 fe       	vfmadd132ps ymm15,ymm10,ymm14
  4072f6:	c4 42 7d 18 51 ec    	vbroadcastss ymm10,DWORD PTR [r9-0x14]
  4072fc:	c4 c2 2d b8 d1       	vfmadd231ps ymm2,ymm10,ymm9
  407301:	c4 e2 2d b8 ce       	vfmadd231ps ymm1,ymm10,ymm6
  407306:	c4 42 15 98 d6       	vfmadd132ps ymm10,ymm13,ymm14
  40730b:	c4 62 7d 18 6f ec    	vbroadcastss ymm13,DWORD PTR [rdi-0x14]
  407311:	c4 c2 15 b8 c1       	vfmadd231ps ymm0,ymm13,ymm9
  407316:	c4 e2 15 b8 ee       	vfmadd231ps ymm5,ymm13,ymm6
  40731b:	c4 42 15 b8 de       	vfmadd231ps ymm11,ymm13,ymm14
  407320:	c4 42 7d 18 68 ec    	vbroadcastss ymm13,DWORD PTR [r8-0x14]
  407326:	c4 c2 3d 98 f5       	vfmadd132ps ymm6,ymm8,ymm13
  40732b:	c4 c2 15 b8 f9       	vfmadd231ps ymm7,ymm13,ymm9
  407330:	c4 42 1d 98 ee       	vfmadd132ps ymm13,ymm12,ymm14
  407335:	c5 7c 10 60 08       	vmovups ymm12,YMMWORD PTR [rax+0x8]
  40733a:	c5 1c c6 48 28 88    	vshufps ymm9,ymm12,YMMWORD PTR [rax+0x28],0x88
  407340:	c5 7c 10 60 48       	vmovups ymm12,YMMWORD PTR [rax+0x48]
  407345:	c4 43 fd 01 c9 d8    	vpermpd ymm9,ymm9,0xd8
  40734b:	c5 1c c6 40 68 88    	vshufps ymm8,ymm12,YMMWORD PTR [rax+0x68],0x88
  407351:	c5 7d 6f 25 a7 06 00 	vmovdqa ymm12,YMMWORD PTR [rip+0x6a7]        # 407a00 <nvariants+0xa0>
  407358:	00 
  407359:	c4 43 fd 01 c0 d8    	vpermpd ymm8,ymm8,0xd8
  40735f:	c4 62 1d 2c b0 a8 00 	vmaskmovps ymm14,ymm12,YMMWORD PTR [rax+0xa8]
  407366:	00 00 
  407368:	c5 7c 10 a0 88 00 00 	vmovups ymm12,YMMWORD PTR [rax+0x88]
  40736f:	00 
  407370:	4c 01 d0             	add    rax,r10
  407373:	c4 41 1c c6 f6 88    	vshufps ymm14,ymm12,ymm14,0x88
  407379:	c4 62 7d 18 66 f0    	vbroadcastss ymm12,DWORD PTR [rsi-0x10]
  40737f:	c4 43 fd 01 f6 d8    	vpermpd ymm14,ymm14,0xd8
  407385:	c4 c2 1d b8 e1       	vfmadd231ps ymm4,ymm12,ymm9
  40738a:	c4 c2 1d b8 d8       	vfmadd231ps ymm3,ymm12,ymm8
  40738f:	c4 42 05 98 e6       	vfmadd132ps ymm12,ymm15,ymm14
  407394:	c4 42 7d 18 79 f0    	vbroadcastss ymm15,DWORD PTR [r9-0x10]
  40739a:	c4 c2 05 b8 d1       	vfmadd231ps ymm2,ymm15,ymm9
  40739f:	c4 c2 05 b8 c8       	vfmadd231ps ymm1,ymm15,ymm8
  4073a4:	c4 42 2d 98 fe       	vfmadd132ps ymm15,ymm10,ymm14
  4073a9:	c4 62 7d 18 57 f0    	vbroadcastss ymm10,DWORD PTR [rdi-0x10]
  4073af:	c4 c2 2d b8 c1       	vfmadd231ps ymm0,ymm10,ymm9
  4073b4:	c4 c2 2d b8 e8       	vfmadd231ps ymm5,ymm10,ymm8
  4073b9:	c4 42 2d b8 de       	vfmadd231ps ymm11,ymm10,ymm14
  4073be:	c4 42 7d 18 50 f0    	vbroadcastss ymm10,DWORD PTR [r8-0x10]
  4073c4:	c4 c2 2d b8 f9       	vfmadd231ps ymm7,ymm10,ymm9
  4073c9:	c4 42 4d 98 c2       	vfmadd132ps ymm8,ymm6,ymm10
  4073ce:	c4 42 15 98 d6       	vfmadd132ps ymm10,ymm13,ymm14
  4073d3:	c5 7c 10 6a 40       	vmovups ymm13,YMMWORD PTR [rdx+0x40]
  4073d8:	c5 fc 10 32          	vmovups ymm6,YMMWORD PTR [rdx]
  4073dc:	c5 14 c6 4a 60 88    	vshufps ymm9,ymm13,YMMWORD PTR [rdx+0x60],0x88
  4073e2:	c5 7d 6f 2d 16 06 00 	vmovdqa ymm13,YMMWORD PTR [rip+0x616]        # 407a00 <nvariants+0xa0>
  4073e9:	00 
  4073ea:	c4 43 fd 01 c9 d8    	vpermpd ymm9,ymm9,0xd8
  4073f0:	c4 62 15 2c b2 a0 00 	vmaskmovps ymm14,ymm13,YMMWORD PTR [rdx+0xa0]
  4073f7:	00 00 
  4073f9:	c5 7c 10 aa 80 00 00 	vmovups ymm13,YMMWORD PTR [rdx+0x80]
  407400:	00 
  407401:	c5 cc c6 72 20 88    	vshufps ymm6,ymm6,YMMWORD PTR [rdx+0x20],0x88
  407407:	c4 41 14 c6 f6 88    	vshufps ymm14,ymm13,ymm14,0x88
  40740d:	c4 62 7d 18 6e f4    	vbroadcastss ymm13,DWORD PTR [rsi-0xc]
  407413:	c4 e3 fd 01 f6 d8    	vpermpd ymm6,ymm6,0xd8
  407419:	c4 43 fd 01 f6 d8    	vpermpd ymm14,ymm14,0xd8
  40741f:	c4 e2 15 b8 e6       	vfmadd231ps ymm4,ymm13,ymm6
  407424:	c4 c2 15 b8 d9       	vfmadd231ps ymm3,ymm13,ymm9
  407429:	c4 42 1d 98 ee       	vfmadd132ps ymm13,ymm12,ymm14
  40742e:	c4 42 7d 18 61 f4    	vbroadcastss ymm12,DWORD PTR [r9-0xc]
  407434:	c4 e2 1d b8 d6       	vfmadd231ps ymm2,ymm12,ymm6
  407439:	c4 c2 1d b8 c9       	vfmadd231ps ymm1,ymm12,ymm9
  40743e:	c4 42 05 98 e6       	vfmadd132ps ymm12,ymm15,ymm14
  407443:	c4 62 7d 18 7f f4    	vbroadcastss ymm15,DWORD PTR [rdi-0xc]
  407449:	c4 e2 05 b8 c6       	vfmadd231ps ymm0,ymm15,ymm6
  40744e:	c4 c2 05 b8 e9       	vfmadd231ps ymm5,ymm15,ymm9
  407453:	c4 42 05 b8 de       	vfmadd231ps ymm11,ymm15,ymm14
  407458:	c4 42 7d 18 78 f4    	vbroadcastss ymm15,DWORD PTR [r8-0xc]
  40745e:	c4 c2 45 98 f7       	vfmadd132ps ymm6,ymm7,ymm15
  407463:	c5 7c 29 cf          	vmovaps ymm7,ymm9
  407467:	c4 c2 3d 98 ff       	vfmadd132ps ymm7,ymm8,ymm15
  40746c:	c4 42 2d 98 f7       	vfmadd132ps ymm14,ymm10,ymm15
  407471:	c5 7c 10 7a 04       	vmovups ymm15,YMMWORD PTR [rdx+0x4]
  407476:	c5 fc 29 74 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm6
  40747c:	c5 04 c6 4a 24 88    	vshufps ymm9,ymm15,YMMWORD PTR [rdx+0x24],0x88
  407482:	c5 7c 10 7a 44       	vmovups ymm15,YMMWORD PTR [rdx+0x44]
  407487:	c5 fc 29 7c 24 e8    	vmovaps YMMWORD PTR [rsp-0x18],ymm7
  40748d:	c5 84 c6 72 64 88    	vshufps ymm6,ymm15,YMMWORD PTR [rdx+0x64],0x88
  407493:	c5 7d 6f 3d 65 05 00 	vmovdqa ymm15,YMMWORD PTR [rip+0x565]        # 407a00 <nvariants+0xa0>
  40749a:	00 
  40749b:	c4 62 7d 18 46 f8    	vbroadcastss ymm8,DWORD PTR [rsi-0x8]
  4074a1:	c4 e2 05 2c ba a4 00 	vmaskmovps ymm7,ymm15,YMMWORD PTR [rdx+0xa4]
  4074a8:	00 00 
  4074aa:	c5 7c 10 ba 84 00 00 	vmovups ymm15,YMMWORD PTR [rdx+0x84]
  4074b1:	00 
  4074b2:	c4 43 fd 01 c9 d8    	vpermpd ymm9,ymm9,0xd8
  4074b8:	c5 84 c6 ff 88       	vshufps ymm7,ymm15,ymm7,0x88
  4074bd:	c4 62 7d 18 7f f8    	vbroadcastss ymm15,DWORD PTR [rdi-0x8]
  4074c3:	c4 e3 fd 01 f6 d8    	vpermpd ymm6,ymm6,0xd8
  4074c9:	c4 e3 fd 01 ff d8    	vpermpd ymm7,ymm7,0xd8
  4074cf:	c4 42 7d 18 51 f8    	vbroadcastss ymm10,DWORD PTR [r9-0x8]
  4074d5:	c4 c2 3d b8 e1       	vfmadd231ps ymm4,ymm8,ymm9
  4074da:	c4 e2 3d b8 de       	vfmadd231ps ymm3,ymm8,ymm6
  4074df:	c4 62 3d b8 ef       	vfmadd231ps ymm13,ymm8,ymm7
  4074e4:	c4 c2 05 b8 c1       	vfmadd231ps ymm0,ymm15,ymm9
  4074e9:	c4 e2 05 b8 ee       	vfmadd231ps ymm5,ymm15,ymm6
  4074ee:	c4 62 05 b8 df       	vfmadd231ps ymm11,ymm15,ymm7
  4074f3:	c5 7c 28 44 24 08    	vmovaps ymm8,YMMWORD PTR [rsp+0x8]
  4074f9:	c4 42 7d 18 78 f8    	vbroadcastss ymm15,DWORD PTR [r8-0x8]
  4074ff:	c4 c2 2d b8 d1       	vfmadd231ps ymm2,ymm10,ymm9
  407504:	c4 42 05 b8 c1       	vfmadd231ps ymm8,ymm15,ymm9
  407509:	c5 7c 28 ce          	vmovaps ymm9,ymm6
  40750d:	c4 62 05 a8 4c 24 e8 	vfmadd213ps ymm9,ymm15,YMMWORD PTR [rsp-0x18]
  407514:	c4 62 0d 98 ff       	vfmadd132ps ymm15,ymm14,ymm7
  407519:	c4 62 2d b8 e7       	vfmadd231ps ymm12,ymm10,ymm7
  40751e:	c5 fc 10 7a 08       	vmovups ymm7,YMMWORD PTR [rdx+0x8]
  407523:	c4 e2 2d b8 ce       	vfmadd231ps ymm1,ymm10,ymm6
  407528:	c5 7c 29 4c 24 e8    	vmovaps YMMWORD PTR [rsp-0x18],ymm9
  40752e:	c5 7c 29 7c 24 c8    	vmovaps YMMWORD PTR [rsp-0x38],ymm15
  407534:	c5 44 c6 4a 28 88    	vshufps ymm9,ymm7,YMMWORD PTR [rdx+0x28],0x88
  40753a:	c5 fc 10 7a 48       	vmovups ymm7,YMMWORD PTR [rdx+0x48]
  40753f:	c5 7c 10 92 88 00 00 	vmovups ymm10,YMMWORD PTR [rdx+0x88]
  407546:	00 
  407547:	c5 c4 c6 72 68 88    	vshufps ymm6,ymm7,YMMWORD PTR [rdx+0x68],0x88
  40754d:	c5 fd 6f 3d ab 04 00 	vmovdqa ymm7,YMMWORD PTR [rip+0x4ab]        # 407a00 <nvariants+0xa0>
  407554:	00 
  407555:	c4 43 fd 01 c9 d8    	vpermpd ymm9,ymm9,0xd8
  40755b:	c4 e2 45 2c ba a8 00 	vmaskmovps ymm7,ymm7,YMMWORD PTR [rdx+0xa8]
  407562:	00 00 
  407564:	c5 ac c6 ff 88       	vshufps ymm7,ymm10,ymm7,0x88
  407569:	c4 62 7d 18 56 fc    	vbroadcastss ymm10,DWORD PTR [rsi-0x4]
  40756f:	c4 e3 fd 01 f6 d8    	vpermpd ymm6,ymm6,0xd8
  407575:	c4 e3 fd 01 ff d8    	vpermpd ymm7,ymm7,0xd8
  40757b:	c4 e2 2d b8 de       	vfmadd231ps ymm3,ymm10,ymm6
  407580:	c4 c2 2d b8 e1       	vfmadd231ps ymm4,ymm10,ymm9
  407585:	c4 62 2d b8 ef       	vfmadd231ps ymm13,ymm10,ymm7
  40758a:	c4 42 7d 18 51 fc    	vbroadcastss ymm10,DWORD PTR [r9-0x4]
  407590:	c4 42 7d 18 70 fc    	vbroadcastss ymm14,DWORD PTR [r8-0x4]
  407596:	c4 e2 2d b8 ce       	vfmadd231ps ymm1,ymm10,ymm6
  40759b:	c4 c2 2d b8 d1       	vfmadd231ps ymm2,ymm10,ymm9
  4075a0:	c4 62 1d 98 d7       	vfmadd132ps ymm10,ymm12,ymm7
  4075a5:	c4 41 7c 28 e1       	vmovaps ymm12,ymm9
  4075aa:	c4 42 3d 98 e6       	vfmadd132ps ymm12,ymm8,ymm14
  4075af:	c4 62 7d 18 7f fc    	vbroadcastss ymm15,DWORD PTR [rdi-0x4]
  4075b5:	4c 01 d2             	add    rdx,r10
  4075b8:	c4 e2 05 b8 ee       	vfmadd231ps ymm5,ymm15,ymm6
  4075bd:	c4 c2 05 b8 c1       	vfmadd231ps ymm0,ymm15,ymm9
  4075c2:	c4 e2 0d a8 74 24 e8 	vfmadd213ps ymm6,ymm14,YMMWORD PTR [rsp-0x18]
  4075c9:	c4 62 05 b8 df       	vfmadd231ps ymm11,ymm15,ymm7
  4075ce:	c5 7c 29 64 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm12
  4075d4:	c4 62 45 a8 74 24 c8 	vfmadd213ps ymm14,ymm7,YMMWORD PTR [rsp-0x38]
  4075db:	48 39 f3             	cmp    rbx,rsi
  4075de:	0f 85 3c fa ff ff    	jne    407020 <spatial_s2+0xf0>
  4075e4:	c5 fc 28 fe          	vmovaps ymm7,ymm6
  4075e8:	c5 fc 28 f5          	vmovaps ymm6,ymm5
  4075ec:	c4 41 7c 28 e5       	vmovaps ymm12,ymm13
  4075f1:	c5 fc 28 ec          	vmovaps ymm5,ymm4
  4075f5:	c5 fc 28 e3          	vmovaps ymm4,ymm3
  4075f9:	c5 fc 28 da          	vmovaps ymm3,ymm2
  4075fd:	c5 fc 28 d1          	vmovaps ymm2,ymm1
  407601:	c5 fc 28 ce          	vmovaps ymm1,ymm6
  407605:	c4 c1 7c 11 83 c0 00 	vmovups YMMWORD PTR [r11+0xc0],ymm0
  40760c:	00 00 
  40760e:	c5 fc 28 44 24 08    	vmovaps ymm0,YMMWORD PTR [rsp+0x8]
  407614:	c4 c1 7c 11 2b       	vmovups YMMWORD PTR [r11],ymm5
  407619:	c4 c1 7c 11 63 20    	vmovups YMMWORD PTR [r11+0x20],ymm4
  40761f:	c4 41 7c 11 63 40    	vmovups YMMWORD PTR [r11+0x40],ymm12
  407625:	c4 c1 7c 11 5b 60    	vmovups YMMWORD PTR [r11+0x60],ymm3
  40762b:	c4 c1 7c 11 93 80 00 	vmovups YMMWORD PTR [r11+0x80],ymm2
  407632:	00 00 
  407634:	c4 41 7c 11 93 a0 00 	vmovups YMMWORD PTR [r11+0xa0],ymm10
  40763b:	00 00 
  40763d:	c4 c1 7c 11 8b e0 00 	vmovups YMMWORD PTR [r11+0xe0],ymm1
  407644:	00 00 
  407646:	c4 41 7c 11 9b 00 01 	vmovups YMMWORD PTR [r11+0x100],ymm11
  40764d:	00 00 
  40764f:	c4 c1 7c 11 83 20 01 	vmovups YMMWORD PTR [r11+0x120],ymm0
  407656:	00 00 
  407658:	c4 c1 7c 11 bb 40 01 	vmovups YMMWORD PTR [r11+0x140],ymm7
  40765f:	00 00 
  407661:	c4 41 7c 11 b3 60 01 	vmovups YMMWORD PTR [r11+0x160],ymm14
  407668:	00 00 
  40766a:	49 81 c3 80 01 00 00 	add    r11,0x180
  407671:	4d 01 f4             	add    r12,r14
  407674:	4d 01 f5             	add    r13,r14
  407677:	4c 01 f3             	add    rbx,r14
  40767a:	4c 39 5c 24 c0       	cmp    QWORD PTR [rsp-0x40],r11
  40767f:	0f 85 3b f9 ff ff    	jne    406fc0 <spatial_s2+0x90>
  407685:	c5 f8 77             	vzeroupper 
  407688:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  40768c:	5b                   	pop    rbx
  40768d:	41 5c                	pop    r12
  40768f:	41 5d                	pop    r13
  407691:	41 5e                	pop    r14
  407693:	41 5f                	pop    r15
  407695:	5d                   	pop    rbp
  407696:	c3                   	ret    
  407697:	c4 41 08 57 f6       	vxorps xmm14,xmm14,xmm14
  40769c:	c5 7c 29 f7          	vmovaps ymm7,ymm14
  4076a0:	c5 7c 29 f2          	vmovaps ymm2,ymm14
  4076a4:	c5 7c 29 74 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm14
  4076aa:	c4 41 7c 28 de       	vmovaps ymm11,ymm14
  4076af:	c5 7c 29 f1          	vmovaps ymm1,ymm14
  4076b3:	c5 7c 29 f0          	vmovaps ymm0,ymm14
  4076b7:	c4 41 7c 28 d6       	vmovaps ymm10,ymm14
  4076bc:	c5 7c 29 f3          	vmovaps ymm3,ymm14
  4076c0:	c4 41 7c 28 e6       	vmovaps ymm12,ymm14
  4076c5:	c5 7c 29 f4          	vmovaps ymm4,ymm14
  4076c9:	c5 7c 29 f5          	vmovaps ymm5,ymm14
  4076cd:	e9 33 ff ff ff       	jmp    407605 <spatial_s2+0x6d5>
  4076d2:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  4076d9:	00 00 00 
  4076dc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

00000000004076e0 <__libc_csu_init>:
  4076e0:	f3 0f 1e fa          	endbr64 
  4076e4:	41 57                	push   r15
  4076e6:	49 89 d7             	mov    r15,rdx
  4076e9:	41 56                	push   r14
  4076eb:	49 89 f6             	mov    r14,rsi
  4076ee:	41 55                	push   r13
  4076f0:	41 89 fd             	mov    r13d,edi
  4076f3:	41 54                	push   r12
  4076f5:	4c 8d 25 f4 06 20 00 	lea    r12,[rip+0x2006f4]        # 607df0 <__frame_dummy_init_array_entry>
  4076fc:	55                   	push   rbp
  4076fd:	48 8d 2d f4 06 20 00 	lea    rbp,[rip+0x2006f4]        # 607df8 <__init_array_end>
  407704:	53                   	push   rbx
  407705:	4c 29 e5             	sub    rbp,r12
  407708:	48 83 ec 08          	sub    rsp,0x8
  40770c:	e8 67 90 ff ff       	call   400778 <_init>
  407711:	48 c1 fd 03          	sar    rbp,0x3
  407715:	74 1f                	je     407736 <__libc_csu_init+0x56>
  407717:	31 db                	xor    ebx,ebx
  407719:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  407720:	4c 89 fa             	mov    rdx,r15
  407723:	4c 89 f6             	mov    rsi,r14
  407726:	44 89 ef             	mov    edi,r13d
  407729:	41 ff 14 dc          	call   QWORD PTR [r12+rbx*8]
  40772d:	48 83 c3 01          	add    rbx,0x1
  407731:	48 39 dd             	cmp    rbp,rbx
  407734:	75 ea                	jne    407720 <__libc_csu_init+0x40>
  407736:	48 83 c4 08          	add    rsp,0x8
  40773a:	5b                   	pop    rbx
  40773b:	5d                   	pop    rbp
  40773c:	41 5c                	pop    r12
  40773e:	41 5d                	pop    r13
  407740:	41 5e                	pop    r14
  407742:	41 5f                	pop    r15
  407744:	c3                   	ret    

0000000000407745 <.annobin___libc_csu_fini.start>:
  407745:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40774c:	00 00 00 00 

0000000000407750 <__libc_csu_fini>:
  407750:	f3 0f 1e fa          	endbr64 
  407754:	c3                   	ret    

Disassembly of section .fini:

0000000000407758 <_fini>:
  407758:	f3 0f 1e fa          	endbr64 
  40775c:	48 83 ec 08          	sub    rsp,0x8
  407760:	48 83 c4 08          	add    rsp,0x8
  407764:	c3                   	ret    
