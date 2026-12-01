
bench:     file format elf64-x86-64


Disassembly of section .init:

0000000000400820 <_init>:
  400820:	f3 0f 1e fa          	endbr64 
  400824:	48 83 ec 08          	sub    rsp,0x8
  400828:	48 8b 05 c1 d7 20 00 	mov    rax,QWORD PTR [rip+0x20d7c1]        # 60dff0 <__gmon_start__@Base>
  40082f:	48 85 c0             	test   rax,rax
  400832:	74 02                	je     400836 <_init+0x16>
  400834:	ff d0                	call   rax
  400836:	48 83 c4 08          	add    rsp,0x8
  40083a:	c3                   	ret    

Disassembly of section .plt:

0000000000400840 <.plt>:
  400840:	ff 35 c2 d7 20 00    	push   QWORD PTR [rip+0x20d7c2]        # 60e008 <_GLOBAL_OFFSET_TABLE_+0x8>
  400846:	ff 25 c4 d7 20 00    	jmp    QWORD PTR [rip+0x20d7c4]        # 60e010 <_GLOBAL_OFFSET_TABLE_+0x10>
  40084c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000000400850 <getenv@plt>:
  400850:	ff 25 c2 d7 20 00    	jmp    QWORD PTR [rip+0x20d7c2]        # 60e018 <getenv@GLIBC_2.2.5>
  400856:	68 00 00 00 00       	push   0x0
  40085b:	e9 e0 ff ff ff       	jmp    400840 <.plt>

0000000000400860 <free@plt>:
  400860:	ff 25 ba d7 20 00    	jmp    QWORD PTR [rip+0x20d7ba]        # 60e020 <free@GLIBC_2.2.5>
  400866:	68 01 00 00 00       	push   0x1
  40086b:	e9 d0 ff ff ff       	jmp    400840 <.plt>

0000000000400870 <puts@plt>:
  400870:	ff 25 b2 d7 20 00    	jmp    QWORD PTR [rip+0x20d7b2]        # 60e028 <puts@GLIBC_2.2.5>
  400876:	68 02 00 00 00       	push   0x2
  40087b:	e9 c0 ff ff ff       	jmp    400840 <.plt>

0000000000400880 <strtod@plt>:
  400880:	ff 25 aa d7 20 00    	jmp    QWORD PTR [rip+0x20d7aa]        # 60e030 <strtod@GLIBC_2.2.5>
  400886:	68 03 00 00 00       	push   0x3
  40088b:	e9 b0 ff ff ff       	jmp    400840 <.plt>

0000000000400890 <clock_gettime@plt>:
  400890:	ff 25 a2 d7 20 00    	jmp    QWORD PTR [rip+0x20d7a2]        # 60e038 <clock_gettime@GLIBC_2.17>
  400896:	68 04 00 00 00       	push   0x4
  40089b:	e9 a0 ff ff ff       	jmp    400840 <.plt>

00000000004008a0 <fclose@plt>:
  4008a0:	ff 25 9a d7 20 00    	jmp    QWORD PTR [rip+0x20d79a]        # 60e040 <fclose@GLIBC_2.2.5>
  4008a6:	68 05 00 00 00       	push   0x5
  4008ab:	e9 90 ff ff ff       	jmp    400840 <.plt>

00000000004008b0 <printf@plt>:
  4008b0:	ff 25 92 d7 20 00    	jmp    QWORD PTR [rip+0x20d792]        # 60e048 <printf@GLIBC_2.2.5>
  4008b6:	68 06 00 00 00       	push   0x6
  4008bb:	e9 80 ff ff ff       	jmp    400840 <.plt>

00000000004008c0 <fprintf@plt>:
  4008c0:	ff 25 8a d7 20 00    	jmp    QWORD PTR [rip+0x20d78a]        # 60e050 <fprintf@GLIBC_2.2.5>
  4008c6:	68 07 00 00 00       	push   0x7
  4008cb:	e9 70 ff ff ff       	jmp    400840 <.plt>

00000000004008d0 <strtol@plt>:
  4008d0:	ff 25 82 d7 20 00    	jmp    QWORD PTR [rip+0x20d782]        # 60e058 <strtol@GLIBC_2.2.5>
  4008d6:	68 08 00 00 00       	push   0x8
  4008db:	e9 60 ff ff ff       	jmp    400840 <.plt>

00000000004008e0 <malloc@plt>:
  4008e0:	ff 25 7a d7 20 00    	jmp    QWORD PTR [rip+0x20d77a]        # 60e060 <malloc@GLIBC_2.2.5>
  4008e6:	68 09 00 00 00       	push   0x9
  4008eb:	e9 50 ff ff ff       	jmp    400840 <.plt>

00000000004008f0 <fflush@plt>:
  4008f0:	ff 25 72 d7 20 00    	jmp    QWORD PTR [rip+0x20d772]        # 60e068 <fflush@GLIBC_2.2.5>
  4008f6:	68 0a 00 00 00       	push   0xa
  4008fb:	e9 40 ff ff ff       	jmp    400840 <.plt>

0000000000400900 <fopen@plt>:
  400900:	ff 25 6a d7 20 00    	jmp    QWORD PTR [rip+0x20d76a]        # 60e070 <fopen@GLIBC_2.2.5>
  400906:	68 0b 00 00 00       	push   0xb
  40090b:	e9 30 ff ff ff       	jmp    400840 <.plt>

0000000000400910 <exit@plt>:
  400910:	ff 25 62 d7 20 00    	jmp    QWORD PTR [rip+0x20d762]        # 60e078 <exit@GLIBC_2.2.5>
  400916:	68 0c 00 00 00       	push   0xc
  40091b:	e9 20 ff ff ff       	jmp    400840 <.plt>

0000000000400920 <fwrite@plt>:
  400920:	ff 25 5a d7 20 00    	jmp    QWORD PTR [rip+0x20d75a]        # 60e080 <fwrite@GLIBC_2.2.5>
  400926:	68 0d 00 00 00       	push   0xd
  40092b:	e9 10 ff ff ff       	jmp    400840 <.plt>

0000000000400930 <posix_memalign@plt>:
  400930:	ff 25 52 d7 20 00    	jmp    QWORD PTR [rip+0x20d752]        # 60e088 <posix_memalign@GLIBC_2.2.5>
  400936:	68 0e 00 00 00       	push   0xe
  40093b:	e9 00 ff ff ff       	jmp    400840 <.plt>

Disassembly of section .text:

0000000000400940 <main>:
  400940:	4c 8d 54 24 08       	lea    r10,[rsp+0x8]
  400945:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  400949:	41 ff 72 f8          	push   QWORD PTR [r10-0x8]
  40094d:	55                   	push   rbp
  40094e:	48 89 e5             	mov    rbp,rsp
  400951:	41 57                	push   r15
  400953:	41 56                	push   r14
  400955:	41 55                	push   r13
  400957:	41 54                	push   r12
  400959:	41 52                	push   r10
  40095b:	53                   	push   rbx
  40095c:	48 81 ec a0 02 00 00 	sub    rsp,0x2a0
  400963:	c5 fd 6f 05 b5 c1 00 	vmovdqa ymm0,YMMWORD PTR [rip+0xc1b5]        # 40cb20 <__dso_handle+0x198>
  40096a:	00 
  40096b:	89 bd 3c fd ff ff    	mov    DWORD PTR [rbp-0x2c4],edi
  400971:	c5 fd 7f 85 f0 fe ff 	vmovdqa YMMWORD PTR [rbp-0x110],ymm0
  400978:	ff 
  400979:	c5 fd 6f 05 bf c1 00 	vmovdqa ymm0,YMMWORD PTR [rip+0xc1bf]        # 40cb40 <__dso_handle+0x1b8>
  400980:	00 
  400981:	bf 9c c9 40 00       	mov    edi,0x40c99c
  400986:	c5 fd 7f 85 10 ff ff 	vmovdqa YMMWORD PTR [rbp-0xf0],ymm0
  40098d:	ff 
  40098e:	c5 fd 6f 05 ca c1 00 	vmovdqa ymm0,YMMWORD PTR [rip+0xc1ca]        # 40cb60 <__dso_handle+0x1d8>
  400995:	00 
  400996:	c5 fd 7f 85 30 ff ff 	vmovdqa YMMWORD PTR [rbp-0xd0],ymm0
  40099d:	ff 
  40099e:	c5 fd 6f 05 da c1 00 	vmovdqa ymm0,YMMWORD PTR [rip+0xc1da]        # 40cb80 <__dso_handle+0x1f8>
  4009a5:	00 
  4009a6:	c5 fd 7f 85 50 ff ff 	vmovdqa YMMWORD PTR [rbp-0xb0],ymm0
  4009ad:	ff 
  4009ae:	c5 fd 6f 05 ea c1 00 	vmovdqa ymm0,YMMWORD PTR [rip+0xc1ea]        # 40cba0 <__dso_handle+0x218>
  4009b5:	00 
  4009b6:	c5 fd 7f 85 70 ff ff 	vmovdqa YMMWORD PTR [rbp-0x90],ymm0
  4009bd:	ff 
  4009be:	c5 fd 6f 05 fa c1 00 	vmovdqa ymm0,YMMWORD PTR [rip+0xc1fa]        # 40cbc0 <__dso_handle+0x238>
  4009c5:	00 
  4009c6:	c5 fd 7f 45 90       	vmovdqa YMMWORD PTR [rbp-0x70],ymm0
  4009cb:	c5 fd 6f 05 0d c2 00 	vmovdqa ymm0,YMMWORD PTR [rip+0xc20d]        # 40cbe0 <__dso_handle+0x258>
  4009d2:	00 
  4009d3:	c5 fd 7f 45 b0       	vmovdqa YMMWORD PTR [rbp-0x50],ymm0
  4009d8:	c5 f8 77             	vzeroupper 
  4009db:	e8 70 fe ff ff       	call   400850 <getenv@plt>
  4009e0:	c7 85 7c fd ff ff 09 	mov    DWORD PTR [rbp-0x284],0x9
  4009e7:	00 00 00 
  4009ea:	48 85 c0             	test   rax,rax
  4009ed:	74 1f                	je     400a0e <main+0xce>
  4009ef:	bf 9c c9 40 00       	mov    edi,0x40c99c
  4009f4:	e8 57 fe ff ff       	call   400850 <getenv@plt>
  4009f9:	48 89 c7             	mov    rdi,rax
  4009fc:	ba 0a 00 00 00       	mov    edx,0xa
  400a01:	31 f6                	xor    esi,esi
  400a03:	e8 c8 fe ff ff       	call   4008d0 <strtol@plt>
  400a08:	89 85 7c fd ff ff    	mov    DWORD PTR [rbp-0x284],eax
  400a0e:	bf a3 c9 40 00       	mov    edi,0x40c9a3
  400a13:	e8 38 fe ff ff       	call   400850 <getenv@plt>
  400a18:	c5 fb 10 3d a8 c0 00 	vmovsd xmm7,QWORD PTR [rip+0xc0a8]        # 40cac8 <__dso_handle+0x140>
  400a1f:	00 
  400a20:	c5 fb 11 bd 90 fd ff 	vmovsd QWORD PTR [rbp-0x270],xmm7
  400a27:	ff 
  400a28:	48 85 c0             	test   rax,rax
  400a2b:	74 1c                	je     400a49 <main+0x109>
  400a2d:	bf a3 c9 40 00       	mov    edi,0x40c9a3
  400a32:	e8 19 fe ff ff       	call   400850 <getenv@plt>
  400a37:	48 89 c7             	mov    rdi,rax
  400a3a:	31 f6                	xor    esi,esi
  400a3c:	e8 3f fe ff ff       	call   400880 <strtod@plt>
  400a41:	c5 fb 11 85 90 fd ff 	vmovsd QWORD PTR [rbp-0x270],xmm0
  400a48:	ff 
  400a49:	bf d8 c9 40 00       	mov    edi,0x40c9d8
  400a4e:	e8 1d fe ff ff       	call   400870 <puts@plt>
  400a53:	83 bd 3c fd ff ff 01 	cmp    DWORD PTR [rbp-0x2c4],0x1
  400a5a:	48 c7 85 70 fd ff ff 	mov    QWORD PTR [rbp-0x290],0x0
  400a61:	00 00 00 00 
  400a65:	0f 84 94 0c 00 00    	je     4016ff <main+0xdbf>
  400a6b:	48 8d 85 f0 fe ff ff 	lea    rax,[rbp-0x110]
  400a72:	48 89 85 40 fd ff ff 	mov    QWORD PTR [rbp-0x2c0],rax
  400a79:	c7 85 9c fd ff ff 00 	mov    DWORD PTR [rbp-0x264],0x0
  400a80:	00 00 00 
  400a83:	c7 85 98 fd ff ff 00 	mov    DWORD PTR [rbp-0x268],0x0
  400a8a:	00 00 00 
  400a8d:	44 8b 38             	mov    r15d,DWORD PTR [rax]
  400a90:	8b 78 04             	mov    edi,DWORD PTR [rax+0x4]
  400a93:	48 63 48 08          	movsxd rcx,DWORD PTR [rax+0x8]
  400a97:	48 63 58 0c          	movsxd rbx,DWORD PTR [rax+0xc]
  400a9b:	49 63 c7             	movsxd rax,r15d
  400a9e:	49 89 c4             	mov    r12,rax
  400aa1:	4c 0f af e1          	imul   r12,rcx
  400aa5:	89 8d d0 fe ff ff    	mov    DWORD PTR [rbp-0x130],ecx
  400aab:	48 89 8d 60 fd ff ff 	mov    QWORD PTR [rbp-0x2a0],rcx
  400ab2:	48 63 cf             	movsxd rcx,edi
  400ab5:	48 89 85 58 fe ff ff 	mov    QWORD PTR [rbp-0x1a8],rax
  400abc:	48 0f af c1          	imul   rax,rcx
  400ac0:	4c 0f af e3          	imul   r12,rbx
  400ac4:	89 bd c0 fe ff ff    	mov    DWORD PTR [rbp-0x140],edi
  400aca:	4c 8d 34 c0          	lea    r14,[rax+rax*8]
  400ace:	48 89 85 80 fd ff ff 	mov    QWORD PTR [rbp-0x280],rax
  400ad5:	8d 04 7f             	lea    eax,[rdi+rdi*2]
  400ad8:	4d 8d 6c 24 01       	lea    r13,[r12+0x1]
  400add:	c1 e0 03             	shl    eax,0x3
  400ae0:	48 98                	cdqe   
  400ae2:	4c 89 ef             	mov    rdi,r13
  400ae5:	48 89 8d 58 fd ff ff 	mov    QWORD PTR [rbp-0x2a8],rcx
  400aec:	4c 89 b5 30 fd ff ff 	mov    QWORD PTR [rbp-0x2d0],r14
  400af3:	89 9d 78 fd ff ff    	mov    DWORD PTR [rbp-0x288],ebx
  400af9:	48 89 85 50 fd ff ff 	mov    QWORD PTR [rbp-0x2b0],rax
  400b00:	e8 db 15 00 00       	call   4020e0 <buf>
  400b05:	48 89 c7             	mov    rdi,rax
  400b08:	48 83 c7 04          	add    rdi,0x4
  400b0c:	48 89 bd 88 fd ff ff 	mov    QWORD PTR [rbp-0x278],rdi
  400b13:	4c 89 ef             	mov    rdi,r13
  400b16:	48 89 85 48 fd ff ff 	mov    QWORD PTR [rbp-0x2b8],rax
  400b1d:	e8 be 15 00 00       	call   4020e0 <buf>
  400b22:	48 89 c1             	mov    rcx,rax
  400b25:	48 83 c1 04          	add    rcx,0x4
  400b29:	4c 89 f7             	mov    rdi,r14
  400b2c:	48 89 8d 68 fd ff ff 	mov    QWORD PTR [rbp-0x298],rcx
  400b33:	48 89 85 c8 fe ff ff 	mov    QWORD PTR [rbp-0x138],rax
  400b3a:	e8 a1 15 00 00       	call   4020e0 <buf>
  400b3f:	4c 89 f7             	mov    rdi,r14
  400b42:	48 89 85 a8 fd ff ff 	mov    QWORD PTR [rbp-0x258],rax
  400b49:	e8 92 15 00 00       	call   4020e0 <buf>
  400b4e:	4c 89 f7             	mov    rdi,r14
  400b51:	48 89 85 d8 fd ff ff 	mov    QWORD PTR [rbp-0x228],rax
  400b58:	e8 83 15 00 00       	call   4020e0 <buf>
  400b5d:	4c 8b b5 50 fd ff ff 	mov    r14,QWORD PTR [rbp-0x2b0]
  400b64:	48 89 85 d0 fd ff ff 	mov    QWORD PTR [rbp-0x230],rax
  400b6b:	49 8d 7e 02          	lea    rdi,[r14+0x2]
  400b6f:	e8 6c 15 00 00       	call   4020e0 <buf>
  400b74:	48 89 85 a0 fd ff ff 	mov    QWORD PTR [rbp-0x260],rax
  400b7b:	4a 8d 3c f5 00 00 00 	lea    rdi,[r14*8+0x0]
  400b82:	00 
  400b83:	48 83 c0 04          	add    rax,0x4
  400b87:	48 89 85 b0 fe ff ff 	mov    QWORD PTR [rbp-0x150],rax
  400b8e:	e8 4d fd ff ff       	call   4008e0 <malloc@plt>
  400b93:	48 89 85 e0 fd ff ff 	mov    QWORD PTR [rbp-0x220],rax
  400b9a:	4d 85 e4             	test   r12,r12
  400b9d:	74 57                	je     400bf6 <main+0x2b6>
  400b9f:	48 8b bd 88 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x278]
  400ba6:	8b 05 f8 d4 20 00    	mov    eax,DWORD PTR [rip+0x20d4f8]        # 60e0a4 <rng>
  400bac:	c5 fa 10 0d 4c c0 00 	vmovss xmm1,DWORD PTR [rip+0xc04c]        # 40cc00 <__dso_handle+0x278>
  400bb3:	00 
  400bb4:	48 89 fa             	mov    rdx,rdi
  400bb7:	4a 8d 34 a7          	lea    rsi,[rdi+r12*4]
  400bbb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  400bc0:	69 c0 0d 66 19 00    	imul   eax,eax,0x19660d
  400bc6:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  400bca:	48 83 c2 04          	add    rdx,0x4
  400bce:	05 5f f3 6e 3c       	add    eax,0x3c6ef35f
  400bd3:	89 c1                	mov    ecx,eax
  400bd5:	c1 e9 10             	shr    ecx,0x10
  400bd8:	81 e9 00 80 00 00    	sub    ecx,0x8000
  400bde:	c5 fa 2a c1          	vcvtsi2ss xmm0,xmm0,ecx
  400be2:	c5 fa 59 c1          	vmulss xmm0,xmm0,xmm1
  400be6:	c5 fa 11 42 fc       	vmovss DWORD PTR [rdx-0x4],xmm0
  400beb:	48 39 d6             	cmp    rsi,rdx
  400bee:	75 d0                	jne    400bc0 <main+0x280>
  400bf0:	89 05 ae d4 20 00    	mov    DWORD PTR [rip+0x20d4ae],eax        # 60e0a4 <rng>
  400bf6:	48 83 bd 30 fd ff ff 	cmp    QWORD PTR [rbp-0x2d0],0x0
  400bfd:	00 
  400bfe:	74 66                	je     400c66 <main+0x326>
  400c00:	48 8b 8d 80 fd ff ff 	mov    rcx,QWORD PTR [rbp-0x280]
  400c07:	48 8b bd a8 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x258]
  400c0e:	48 8d 0c c9          	lea    rcx,[rcx+rcx*8]
  400c12:	8b 05 8c d4 20 00    	mov    eax,DWORD PTR [rip+0x20d48c]        # 60e0a4 <rng>
  400c18:	c5 fa 10 0d e0 bf 00 	vmovss xmm1,DWORD PTR [rip+0xbfe0]        # 40cc00 <__dso_handle+0x278>
  400c1f:	00 
  400c20:	48 89 fa             	mov    rdx,rdi
  400c23:	48 8d 34 8f          	lea    rsi,[rdi+rcx*4]
  400c27:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  400c2e:	00 00 
  400c30:	69 c0 0d 66 19 00    	imul   eax,eax,0x19660d
  400c36:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  400c3a:	48 83 c2 04          	add    rdx,0x4
  400c3e:	05 5f f3 6e 3c       	add    eax,0x3c6ef35f
  400c43:	89 c1                	mov    ecx,eax
  400c45:	c1 e9 10             	shr    ecx,0x10
  400c48:	81 e9 00 80 00 00    	sub    ecx,0x8000
  400c4e:	c5 fa 2a c1          	vcvtsi2ss xmm0,xmm0,ecx
  400c52:	c5 fa 59 c1          	vmulss xmm0,xmm0,xmm1
  400c56:	c5 fa 11 42 fc       	vmovss DWORD PTR [rdx-0x4],xmm0
  400c5b:	48 39 d6             	cmp    rsi,rdx
  400c5e:	75 d0                	jne    400c30 <main+0x2f0>
  400c60:	89 05 3e d4 20 00    	mov    DWORD PTR [rip+0x20d43e],eax        # 60e0a4 <rng>
  400c66:	45 85 ff             	test   r15d,r15d
  400c69:	0f 8e 1e 06 00 00    	jle    40128d <main+0x94d>
  400c6f:	44 8b 85 d0 fe ff ff 	mov    r8d,DWORD PTR [rbp-0x130]
  400c76:	45 85 c0             	test   r8d,r8d
  400c79:	0f 8e c4 04 00 00    	jle    401143 <main+0x803>
  400c7f:	8b bd 78 fd ff ff    	mov    edi,DWORD PTR [rbp-0x288]
  400c85:	85 ff                	test   edi,edi
  400c87:	0f 8e b6 04 00 00    	jle    401143 <main+0x803>
  400c8d:	48 8b 85 60 fd ff ff 	mov    rax,QWORD PTR [rbp-0x2a0]
  400c94:	4c 8b 9d 58 fe ff ff 	mov    r11,QWORD PTR [rbp-0x1a8]
  400c9b:	48 0f af c3          	imul   rax,rbx
  400c9f:	4a 8d 0c 9d 00 00 00 	lea    rcx,[r11*4+0x0]
  400ca6:	00 
  400ca7:	31 d2                	xor    edx,edx
  400ca9:	48 89 85 b8 fd ff ff 	mov    QWORD PTR [rbp-0x248],rax
  400cb0:	48 c1 e0 02          	shl    rax,0x2
  400cb4:	48 89 85 c0 fd ff ff 	mov    QWORD PTR [rbp-0x240],rax
  400cbb:	41 8d 47 ff          	lea    eax,[r15-0x1]
  400cbf:	48 89 85 c8 fd ff ff 	mov    QWORD PTR [rbp-0x238],rax
  400cc6:	4c 89 d8             	mov    rax,r11
  400cc9:	48 0f af c3          	imul   rax,rbx
  400ccd:	49 89 d1             	mov    r9,rdx
  400cd0:	8d 77 ff             	lea    esi,[rdi-0x1]
  400cd3:	48 c1 e0 02          	shl    rax,0x2
  400cd7:	48 89 85 98 fe ff ff 	mov    QWORD PTR [rbp-0x168],rax
  400cde:	48 8d 43 ff          	lea    rax,[rbx-0x1]
  400ce2:	48 0f af c1          	imul   rax,rcx
  400ce6:	48 85 c9             	test   rcx,rcx
  400ce9:	4d 89 de             	mov    r14,r11
  400cec:	4c 0f 49 c8          	cmovns r9,rax
  400cf0:	48 0f 48 d0          	cmovs  rdx,rax
  400cf4:	4c 89 8d 88 fe ff ff 	mov    QWORD PTR [rbp-0x178],r9
  400cfb:	4c 89 d8             	mov    rax,r11
  400cfe:	4c 8b 8d c8 fe ff ff 	mov    r9,QWORD PTR [rbp-0x138]
  400d05:	48 c1 e0 04          	shl    rax,0x4
  400d09:	4c 01 c8             	add    rax,r9
  400d0c:	48 89 85 68 fe ff ff 	mov    QWORD PTR [rbp-0x198],rax
  400d13:	89 f8                	mov    eax,edi
  400d15:	c1 e8 03             	shr    eax,0x3
  400d18:	48 89 95 90 fe ff ff 	mov    QWORD PTR [rbp-0x170],rdx
  400d1f:	48 c1 e0 05          	shl    rax,0x5
  400d23:	89 fa                	mov    edx,edi
  400d25:	48 89 85 60 fe ff ff 	mov    QWORD PTR [rbp-0x1a0],rax
  400d2c:	89 d0                	mov    eax,edx
  400d2e:	83 e2 f8             	and    edx,0xfffffff8
  400d31:	4b 8d 3c 5b          	lea    rdi,[r11+r11*2]
  400d35:	41 89 d3             	mov    r11d,edx
  400d38:	4c 89 9d 50 fe ff ff 	mov    QWORD PTR [rbp-0x1b0],r11
  400d3f:	44 8d 5a 01          	lea    r11d,[rdx+0x1]
  400d43:	44 89 9d 4c fe ff ff 	mov    DWORD PTR [rbp-0x1b4],r11d
  400d4a:	4c 89 9d 40 fe ff ff 	mov    QWORD PTR [rbp-0x1c0],r11
  400d51:	44 8d 5a 02          	lea    r11d,[rdx+0x2]
  400d55:	44 89 9d 48 fe ff ff 	mov    DWORD PTR [rbp-0x1b8],r11d
  400d5c:	4c 89 9d 30 fe ff ff 	mov    QWORD PTR [rbp-0x1d0],r11
  400d63:	44 8d 5a 03          	lea    r11d,[rdx+0x3]
  400d67:	44 89 9d 3c fe ff ff 	mov    DWORD PTR [rbp-0x1c4],r11d
  400d6e:	4c 89 9d 28 fe ff ff 	mov    QWORD PTR [rbp-0x1d8],r11
  400d75:	44 8d 5a 04          	lea    r11d,[rdx+0x4]
  400d79:	4c 8b a5 88 fd ff ff 	mov    r12,QWORD PTR [rbp-0x278]
  400d80:	4c 8d 14 9d 00 00 00 	lea    r10,[rbx*4+0x0]
  400d87:	00 
  400d88:	89 b5 74 fe ff ff    	mov    DWORD PTR [rbp-0x18c],esi
  400d8e:	89 95 70 fe ff ff    	mov    DWORD PTR [rbp-0x190],edx
  400d94:	44 89 9d 38 fe ff ff 	mov    DWORD PTR [rbp-0x1c8],r11d
  400d9b:	4c 89 9d 18 fe ff ff 	mov    QWORD PTR [rbp-0x1e8],r11
  400da2:	48 8d 34 b5 04 00 00 	lea    rsi,[rsi*4+0x4]
  400da9:	00 
  400daa:	44 8d 5a 05          	lea    r11d,[rdx+0x5]
  400dae:	83 c2 06             	add    edx,0x6
  400db1:	89 95 20 fe ff ff    	mov    DWORD PTR [rbp-0x1e0],edx
  400db7:	48 89 95 08 fe ff ff 	mov    QWORD PTR [rbp-0x1f8],rdx
  400dbe:	45 31 ed             	xor    r13d,r13d
  400dc1:	48 89 b5 b0 fd ff ff 	mov    QWORD PTR [rbp-0x250],rsi
  400dc8:	49 8d 52 fc          	lea    rdx,[r10-0x4]
  400dcc:	49 8d 71 fc          	lea    rsi,[r9-0x4]
  400dd0:	4c 89 a5 f8 fd ff ff 	mov    QWORD PTR [rbp-0x208],r12
  400dd7:	4c 89 95 a0 fe ff ff 	mov    QWORD PTR [rbp-0x160],r10
  400dde:	44 89 9d 24 fe ff ff 	mov    DWORD PTR [rbp-0x1dc],r11d
  400de5:	4c 89 9d 10 fe ff ff 	mov    QWORD PTR [rbp-0x1f0],r11
  400dec:	48 c7 85 00 fe ff ff 	mov    QWORD PTR [rbp-0x200],0x0
  400df3:	00 00 00 00 
  400df7:	48 89 95 80 fe ff ff 	mov    QWORD PTR [rbp-0x180],rdx
  400dfe:	48 89 b5 e8 fd ff ff 	mov    QWORD PTR [rbp-0x218],rsi
  400e05:	4c 89 ad 78 fe ff ff 	mov    QWORD PTR [rbp-0x188],r13
  400e0c:	48 89 9d a8 fe ff ff 	mov    QWORD PTR [rbp-0x158],rbx
  400e13:	44 89 bd 38 fd ff ff 	mov    DWORD PTR [rbp-0x2c8],r15d
  400e1a:	41 89 c5             	mov    r13d,eax
  400e1d:	4c 8b bd 68 fd ff ff 	mov    r15,QWORD PTR [rbp-0x298]
  400e24:	48 8b 85 78 fe ff ff 	mov    rax,QWORD PTR [rbp-0x188]
  400e2b:	49 c1 e6 05          	shl    r14,0x5
  400e2f:	48 c1 e7 02          	shl    rdi,0x2
  400e33:	48 ff c0             	inc    rax
  400e36:	48 89 85 f0 fd ff ff 	mov    QWORD PTR [rbp-0x210],rax
  400e3d:	4c 8d 0c 85 00 00 00 	lea    r9,[rax*4+0x0]
  400e44:	00 
  400e45:	4c 8b 85 f8 fd ff ff 	mov    r8,QWORD PTR [rbp-0x208]
  400e4c:	48 8b 85 b0 fd ff ff 	mov    rax,QWORD PTR [rbp-0x250]
  400e53:	c7 85 d8 fe ff ff 00 	mov    DWORD PTR [rbp-0x128],0x0
  400e5a:	00 00 00 
  400e5d:	4c 01 c0             	add    rax,r8
  400e60:	48 89 85 b8 fe ff ff 	mov    QWORD PTR [rbp-0x148],rax
  400e67:	4c 8b 9d 00 fe ff ff 	mov    r11,QWORD PTR [rbp-0x200]
  400e6e:	45 31 d2             	xor    r10d,r10d
  400e71:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  400e78:	48 8b 85 80 fe ff ff 	mov    rax,QWORD PTR [rbp-0x180]
  400e7f:	48 8b b5 c8 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x138]
  400e86:	4a 8d 14 00          	lea    rdx,[rax+r8*1]
  400e8a:	48 8b 85 90 fe ff ff 	mov    rax,QWORD PTR [rbp-0x170]
  400e91:	4c 01 c8             	add    rax,r9
  400e94:	48 01 f0             	add    rax,rsi
  400e97:	48 39 c2             	cmp    rdx,rax
  400e9a:	48 8b 85 88 fe ff ff 	mov    rax,QWORD PTR [rbp-0x178]
  400ea1:	0f 92 c2             	setb   dl
  400ea4:	4c 01 c8             	add    rax,r9
  400ea7:	48 01 f0             	add    rax,rsi
  400eaa:	49 39 c0             	cmp    r8,rax
  400ead:	0f 97 c0             	seta   al
  400eb0:	08 c2                	or     dl,al
  400eb2:	0f 84 48 02 00 00    	je     401100 <main+0x7c0>
  400eb8:	83 bd 74 fe ff ff 09 	cmp    DWORD PTR [rbp-0x18c],0x9
  400ebf:	0f 86 3b 02 00 00    	jbe    401100 <main+0x7c0>
  400ec5:	4a 8d 14 0e          	lea    rdx,[rsi+r9*1]
  400ec9:	48 8b 85 68 fe ff ff 	mov    rax,QWORD PTR [rbp-0x198]
  400ed0:	48 8b b5 60 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x1a0]
  400ed7:	4c 01 c8             	add    rax,r9
  400eda:	49 8d 1c 30          	lea    rbx,[r8+rsi*1]
  400ede:	4c 89 c6             	mov    rsi,r8
  400ee1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  400ee8:	c5 fc 10 06          	vmovups ymm0,YMMWORD PTR [rsi]
  400eec:	48 83 c6 20          	add    rsi,0x20
  400ef0:	c5 fa 11 02          	vmovss DWORD PTR [rdx],xmm0
  400ef4:	c4 e3 79 17 04 0a 01 	vextractps DWORD PTR [rdx+rcx*1],xmm0,0x1
  400efb:	c4 e3 79 17 04 4a 02 	vextractps DWORD PTR [rdx+rcx*2],xmm0,0x2
  400f02:	c4 e3 79 17 04 3a 03 	vextractps DWORD PTR [rdx+rdi*1],xmm0,0x3
  400f09:	c4 e3 7d 19 c0 01    	vextractf128 xmm0,ymm0,0x1
  400f0f:	c5 fa 11 00          	vmovss DWORD PTR [rax],xmm0
  400f13:	4c 01 f2             	add    rdx,r14
  400f16:	c4 e3 79 17 04 08 01 	vextractps DWORD PTR [rax+rcx*1],xmm0,0x1
  400f1d:	c4 e3 79 17 04 48 02 	vextractps DWORD PTR [rax+rcx*2],xmm0,0x2
  400f24:	c4 e3 79 17 04 38 03 	vextractps DWORD PTR [rax+rdi*1],xmm0,0x3
  400f2b:	4c 01 f0             	add    rax,r14
  400f2e:	48 39 f3             	cmp    rbx,rsi
  400f31:	75 b5                	jne    400ee8 <main+0x5a8>
  400f33:	44 3b ad 70 fe ff ff 	cmp    r13d,DWORD PTR [rbp-0x190]
  400f3a:	0f 84 3e 01 00 00    	je     40107e <main+0x73e>
  400f40:	48 8b b5 50 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x1b0]
  400f47:	48 8b 9d 78 fe ff ff 	mov    rbx,QWORD PTR [rbp-0x188]
  400f4e:	49 8d 04 33          	lea    rax,[r11+rsi*1]
  400f52:	c4 c1 7a 10 04 84    	vmovss xmm0,DWORD PTR [r12+rax*4]
  400f58:	49 8d 04 32          	lea    rax,[r10+rsi*1]
  400f5c:	48 8b b5 58 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x1a8]
  400f63:	48 0f af c6          	imul   rax,rsi
  400f67:	48 01 d8             	add    rax,rbx
  400f6a:	c4 c1 7a 11 04 87    	vmovss DWORD PTR [r15+rax*4],xmm0
  400f70:	44 39 ad 4c fe ff ff 	cmp    DWORD PTR [rbp-0x1b4],r13d
  400f77:	0f 8d 01 01 00 00    	jge    40107e <main+0x73e>
  400f7d:	48 8b 95 40 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x1c0]
  400f84:	4a 8d 04 1a          	lea    rax,[rdx+r11*1]
  400f88:	c4 c1 7a 10 04 84    	vmovss xmm0,DWORD PTR [r12+rax*4]
  400f8e:	4a 8d 04 12          	lea    rax,[rdx+r10*1]
  400f92:	48 0f af c6          	imul   rax,rsi
  400f96:	48 01 d8             	add    rax,rbx
  400f99:	c4 c1 7a 11 04 87    	vmovss DWORD PTR [r15+rax*4],xmm0
  400f9f:	44 3b ad 48 fe ff ff 	cmp    r13d,DWORD PTR [rbp-0x1b8]
  400fa6:	0f 8e d2 00 00 00    	jle    40107e <main+0x73e>
  400fac:	48 8b 95 30 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x1d0]
  400fb3:	49 8d 04 13          	lea    rax,[r11+rdx*1]
  400fb7:	c4 c1 7a 10 04 84    	vmovss xmm0,DWORD PTR [r12+rax*4]
  400fbd:	49 8d 04 12          	lea    rax,[r10+rdx*1]
  400fc1:	48 0f af c6          	imul   rax,rsi
  400fc5:	48 01 d8             	add    rax,rbx
  400fc8:	c4 c1 7a 11 04 87    	vmovss DWORD PTR [r15+rax*4],xmm0
  400fce:	44 3b ad 3c fe ff ff 	cmp    r13d,DWORD PTR [rbp-0x1c4]
  400fd5:	0f 8e a3 00 00 00    	jle    40107e <main+0x73e>
  400fdb:	48 8b 95 28 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x1d8]
  400fe2:	49 8d 04 13          	lea    rax,[r11+rdx*1]
  400fe6:	c4 c1 7a 10 04 84    	vmovss xmm0,DWORD PTR [r12+rax*4]
  400fec:	49 8d 04 12          	lea    rax,[r10+rdx*1]
  400ff0:	48 0f af c6          	imul   rax,rsi
  400ff4:	48 01 d8             	add    rax,rbx
  400ff7:	c4 c1 7a 11 04 87    	vmovss DWORD PTR [r15+rax*4],xmm0
  400ffd:	44 3b ad 38 fe ff ff 	cmp    r13d,DWORD PTR [rbp-0x1c8]
  401004:	7e 78                	jle    40107e <main+0x73e>
  401006:	48 8b 95 18 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x1e8]
  40100d:	49 8d 04 13          	lea    rax,[r11+rdx*1]
  401011:	c4 c1 7a 10 04 84    	vmovss xmm0,DWORD PTR [r12+rax*4]
  401017:	49 8d 04 12          	lea    rax,[r10+rdx*1]
  40101b:	48 0f af c6          	imul   rax,rsi
  40101f:	48 01 d8             	add    rax,rbx
  401022:	c4 c1 7a 11 04 87    	vmovss DWORD PTR [r15+rax*4],xmm0
  401028:	44 3b ad 24 fe ff ff 	cmp    r13d,DWORD PTR [rbp-0x1dc]
  40102f:	7e 4d                	jle    40107e <main+0x73e>
  401031:	48 8b 95 10 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x1f0]
  401038:	49 8d 04 13          	lea    rax,[r11+rdx*1]
  40103c:	c4 c1 7a 10 04 84    	vmovss xmm0,DWORD PTR [r12+rax*4]
  401042:	49 8d 04 12          	lea    rax,[r10+rdx*1]
  401046:	48 0f af c6          	imul   rax,rsi
  40104a:	48 01 d8             	add    rax,rbx
  40104d:	c4 c1 7a 11 04 87    	vmovss DWORD PTR [r15+rax*4],xmm0
  401053:	44 3b ad 20 fe ff ff 	cmp    r13d,DWORD PTR [rbp-0x1e0]
  40105a:	7e 22                	jle    40107e <main+0x73e>
  40105c:	48 8b 95 08 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x1f8]
  401063:	49 8d 04 13          	lea    rax,[r11+rdx*1]
  401067:	c4 c1 7a 10 04 84    	vmovss xmm0,DWORD PTR [r12+rax*4]
  40106d:	49 8d 04 12          	lea    rax,[r10+rdx*1]
  401071:	48 0f af c6          	imul   rax,rsi
  401075:	48 01 d8             	add    rax,rbx
  401078:	c4 c1 7a 11 04 87    	vmovss DWORD PTR [r15+rax*4],xmm0
  40107e:	ff 85 d8 fe ff ff    	inc    DWORD PTR [rbp-0x128]
  401084:	48 8b b5 a0 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x160]
  40108b:	4c 03 8d 98 fe ff ff 	add    r9,QWORD PTR [rbp-0x168]
  401092:	49 01 f0             	add    r8,rsi
  401095:	48 01 b5 b8 fe ff ff 	add    QWORD PTR [rbp-0x148],rsi
  40109c:	8b 85 d8 fe ff ff    	mov    eax,DWORD PTR [rbp-0x128]
  4010a2:	48 8b b5 a8 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x158]
  4010a9:	49 01 f3             	add    r11,rsi
  4010ac:	49 01 f2             	add    r10,rsi
  4010af:	39 85 d0 fe ff ff    	cmp    DWORD PTR [rbp-0x130],eax
  4010b5:	0f 85 bd fd ff ff    	jne    400e78 <main+0x538>
  4010bb:	48 8b b5 c0 fd ff ff 	mov    rsi,QWORD PTR [rbp-0x240]
  4010c2:	48 01 b5 f8 fd ff ff 	add    QWORD PTR [rbp-0x208],rsi
  4010c9:	48 8b b5 b8 fd ff ff 	mov    rsi,QWORD PTR [rbp-0x248]
  4010d0:	48 01 b5 00 fe ff ff 	add    QWORD PTR [rbp-0x200],rsi
  4010d7:	48 8b b5 78 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x188]
  4010de:	48 39 b5 c8 fd ff ff 	cmp    QWORD PTR [rbp-0x238],rsi
  4010e5:	74 4b                	je     401132 <main+0x7f2>
  4010e7:	48 8b 85 f0 fd ff ff 	mov    rax,QWORD PTR [rbp-0x210]
  4010ee:	48 89 85 78 fe ff ff 	mov    QWORD PTR [rbp-0x188],rax
  4010f5:	e9 39 fd ff ff       	jmp    400e33 <main+0x4f3>
  4010fa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  401100:	48 8b 85 e8 fd ff ff 	mov    rax,QWORD PTR [rbp-0x218]
  401107:	48 8b b5 b8 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x148]
  40110e:	4a 8d 14 08          	lea    rdx,[rax+r9*1]
  401112:	4c 89 c0             	mov    rax,r8
  401115:	0f 1f 00             	nop    DWORD PTR [rax]
  401118:	c5 fa 10 00          	vmovss xmm0,DWORD PTR [rax]
  40111c:	48 83 c0 04          	add    rax,0x4
  401120:	c5 fa 11 42 04       	vmovss DWORD PTR [rdx+0x4],xmm0
  401125:	48 01 ca             	add    rdx,rcx
  401128:	48 39 c6             	cmp    rsi,rax
  40112b:	75 eb                	jne    401118 <main+0x7d8>
  40112d:	e9 4c ff ff ff       	jmp    40107e <main+0x73e>
  401132:	44 8b bd 38 fd ff ff 	mov    r15d,DWORD PTR [rbp-0x2c8]
  401139:	48 8b 9d a8 fe ff ff 	mov    rbx,QWORD PTR [rbp-0x158]
  401140:	c5 f8 77             	vzeroupper 
  401143:	8b bd c0 fe ff ff    	mov    edi,DWORD PTR [rbp-0x140]
  401149:	85 ff                	test   edi,edi
  40114b:	0f 8e 3c 01 00 00    	jle    40128d <main+0x94d>
  401151:	48 8b 85 58 fe ff ff 	mov    rax,QWORD PTR [rbp-0x1a8]
  401158:	48 8b 8d a8 fd ff ff 	mov    rcx,QWORD PTR [rbp-0x258]
  40115f:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  401163:	48 c1 e0 02          	shl    rax,0x2
  401167:	48 89 85 b8 fe ff ff 	mov    QWORD PTR [rbp-0x148],rax
  40116e:	41 8d 47 ff          	lea    eax,[r15-0x1]
  401172:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  401176:	49 89 ce             	mov    r14,rcx
  401179:	48 8d 4c 81 24       	lea    rcx,[rcx+rax*4+0x24]
  40117e:	8b 85 c0 fe ff ff    	mov    eax,DWORD PTR [rbp-0x140]
  401184:	48 8b bd d8 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x228]
  40118b:	ff c8                	dec    eax
  40118d:	48 8d 44 87 04       	lea    rax,[rdi+rax*4+0x4]
  401192:	48 89 85 d8 fe ff ff 	mov    QWORD PTR [rbp-0x128],rax
  401199:	48 8b 85 58 fd ff ff 	mov    rax,QWORD PTR [rbp-0x2a8]
  4011a0:	48 89 fa             	mov    rdx,rdi
  4011a3:	4c 8d 2c 85 00 00 00 	lea    r13,[rax*4+0x0]
  4011aa:	00 
  4011ab:	48 8b 85 80 fd ff ff 	mov    rax,QWORD PTR [rbp-0x280]
  4011b2:	44 89 bd a8 fe ff ff 	mov    DWORD PTR [rbp-0x158],r15d
  4011b9:	4c 8d 0c 00          	lea    r9,[rax+rax*1]
  4011bd:	48 8d 34 c5 00 00 00 	lea    rsi,[rax*8+0x0]
  4011c4:	00 
  4011c5:	49 8d 3c 01          	lea    rdi,[r9+rax*1]
  4011c9:	4c 8d 04 85 00 00 00 	lea    r8,[rax*4+0x0]
  4011d0:	00 
  4011d1:	49 89 f2             	mov    r10,rsi
  4011d4:	48 89 9d a0 fe ff ff 	mov    QWORD PTR [rbp-0x160],rbx
  4011db:	4d 8d 24 00          	lea    r12,[r8+rax*1]
  4011df:	4c 8d 1c 3f          	lea    r11,[rdi+rdi*1]
  4011e3:	49 29 c2             	sub    r10,rax
  4011e6:	49 89 d7             	mov    r15,rdx
  4011e9:	48 89 c3             	mov    rbx,rax
  4011ec:	4c 89 fa             	mov    rdx,r15
  4011ef:	4c 89 f0             	mov    rax,r14
  4011f2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  4011f8:	c5 fa 10 00          	vmovss xmm0,DWORD PTR [rax]
  4011fc:	48 83 c0 24          	add    rax,0x24
  401200:	c5 fa 11 02          	vmovss DWORD PTR [rdx],xmm0
  401204:	c5 fa 10 40 e0       	vmovss xmm0,DWORD PTR [rax-0x20]
  401209:	c5 fa 11 04 9a       	vmovss DWORD PTR [rdx+rbx*4],xmm0
  40120e:	c5 fa 10 40 e4       	vmovss xmm0,DWORD PTR [rax-0x1c]
  401213:	c4 a1 7a 11 04 8a    	vmovss DWORD PTR [rdx+r9*4],xmm0
  401219:	c5 fa 10 40 e8       	vmovss xmm0,DWORD PTR [rax-0x18]
  40121e:	c5 fa 11 04 ba       	vmovss DWORD PTR [rdx+rdi*4],xmm0
  401223:	c5 fa 10 40 ec       	vmovss xmm0,DWORD PTR [rax-0x14]
  401228:	c4 a1 7a 11 04 82    	vmovss DWORD PTR [rdx+r8*4],xmm0
  40122e:	c5 fa 10 40 f0       	vmovss xmm0,DWORD PTR [rax-0x10]
  401233:	c4 a1 7a 11 04 a2    	vmovss DWORD PTR [rdx+r12*4],xmm0
  401239:	c5 fa 10 40 f4       	vmovss xmm0,DWORD PTR [rax-0xc]
  40123e:	c4 a1 7a 11 04 9a    	vmovss DWORD PTR [rdx+r11*4],xmm0
  401244:	c5 fa 10 40 f8       	vmovss xmm0,DWORD PTR [rax-0x8]
  401249:	c4 a1 7a 11 04 92    	vmovss DWORD PTR [rdx+r10*4],xmm0
  40124f:	c5 fa 10 40 fc       	vmovss xmm0,DWORD PTR [rax-0x4]
  401254:	c5 fa 11 04 b2       	vmovss DWORD PTR [rdx+rsi*4],xmm0
  401259:	4c 01 ea             	add    rdx,r13
  40125c:	48 39 c1             	cmp    rcx,rax
  40125f:	75 97                	jne    4011f8 <main+0x8b8>
  401261:	48 8b 85 b8 fe ff ff 	mov    rax,QWORD PTR [rbp-0x148]
  401268:	49 83 c7 04          	add    r15,0x4
  40126c:	49 01 c6             	add    r14,rax
  40126f:	48 01 c1             	add    rcx,rax
  401272:	4c 39 bd d8 fe ff ff 	cmp    QWORD PTR [rbp-0x128],r15
  401279:	0f 85 6d ff ff ff    	jne    4011ec <main+0x8ac>
  40127f:	44 8b bd a8 fe ff ff 	mov    r15d,DWORD PTR [rbp-0x158]
  401286:	48 8b 9d a0 fe ff ff 	mov    rbx,QWORD PTR [rbp-0x160]
  40128d:	48 8b b5 d0 fd ff ff 	mov    rsi,QWORD PTR [rbp-0x230]
  401294:	8b 8d c0 fe ff ff    	mov    ecx,DWORD PTR [rbp-0x140]
  40129a:	48 8b bd d8 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x228]
  4012a1:	44 89 fa             	mov    edx,r15d
  4012a4:	e8 b7 0d 00 00       	call   402060 <pack_weights>
  4012a9:	8b 35 71 b9 00 00    	mov    esi,DWORD PTR [rip+0xb971]        # 40cc20 <nvariants>
  4012af:	85 f6                	test   esi,esi
  4012b1:	0f 8e fd 04 00 00    	jle    4017b4 <main+0xe74>
  4012b7:	48 8b bd 50 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x2b0]
  4012be:	48 8b 85 a0 fd ff ff 	mov    rax,QWORD PTR [rbp-0x260]
  4012c5:	4c 8b a5 60 fd ff ff 	mov    r12,QWORD PTR [rbp-0x2a0]
  4012cc:	48 8d 44 b8 04       	lea    rax,[rax+rdi*4+0x4]
  4012d1:	48 89 85 a8 fe ff ff 	mov    QWORD PTR [rbp-0x158],rax
  4012d8:	8b 85 98 fd ff ff    	mov    eax,DWORD PTR [rbp-0x268]
  4012de:	48 8b bd a8 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x258]
  4012e5:	03 05 35 b9 00 00    	add    eax,DWORD PTR [rip+0xb935]        # 40cc20 <nvariants>
  4012eb:	89 85 74 fe ff ff    	mov    DWORD PTR [rbp-0x18c],eax
  4012f1:	48 8b 85 58 fe ff ff 	mov    rax,QWORD PTR [rbp-0x1a8]
  4012f8:	4c 0f af e3          	imul   r12,rbx
  4012fc:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  401300:	4c 8d 2c 85 00 00 00 	lea    r13,[rax*4+0x0]
  401307:	00 
  401308:	41 8d 47 ff          	lea    eax,[r15-0x1]
  40130c:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  401310:	48 8d 44 87 24       	lea    rax,[rdi+rax*4+0x24]
  401315:	48 89 85 68 fe ff ff 	mov    QWORD PTR [rbp-0x198],rax
  40131c:	48 8b 85 58 fd ff ff 	mov    rax,QWORD PTR [rbp-0x2a8]
  401323:	48 c7 85 98 fe ff ff 	mov    QWORD PTR [rbp-0x168],0x60e0c0
  40132a:	c0 e0 60 00 
  40132e:	48 c1 e0 02          	shl    rax,0x2
  401332:	48 89 85 90 fe ff ff 	mov    QWORD PTR [rbp-0x170],rax
  401339:	4c 89 ad b8 fe ff ff 	mov    QWORD PTR [rbp-0x148],r13
  401340:	4c 8b ad 48 fd ff ff 	mov    r13,QWORD PTR [rbp-0x2b8]
  401347:	49 c1 e4 02          	shl    r12,0x2
  40134b:	48 8b 85 98 fe ff ff 	mov    rax,QWORD PTR [rbp-0x168]
  401352:	8b 8d c0 fe ff ff    	mov    ecx,DWORD PTR [rbp-0x140]
  401358:	48 8b 38             	mov    rdi,QWORD PTR [rax]
  40135b:	44 8b 48 10          	mov    r9d,DWORD PTR [rax+0x10]
  40135f:	48 89 bd 88 fe ff ff 	mov    QWORD PTR [rbp-0x178],rdi
  401366:	48 8b 78 08          	mov    rdi,QWORD PTR [rax+0x8]
  40136a:	48 89 bd 80 fe ff ff 	mov    QWORD PTR [rbp-0x180],rdi
  401371:	8b 78 14             	mov    edi,DWORD PTR [rax+0x14]
  401374:	8b 40 18             	mov    eax,DWORD PTR [rax+0x18]
  401377:	89 bd a0 fe ff ff    	mov    DWORD PTR [rbp-0x160],edi
  40137d:	89 85 78 fe ff ff    	mov    DWORD PTR [rbp-0x188],eax
  401383:	85 c9                	test   ecx,ecx
  401385:	0f 8e 86 01 00 00    	jle    401511 <main+0xbd1>
  40138b:	48 8b 85 e0 fd ff ff 	mov    rax,QWORD PTR [rbp-0x220]
  401392:	48 8b b5 68 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x198]
  401399:	48 05 c0 00 00 00    	add    rax,0xc0
  40139f:	48 89 85 d8 fe ff ff 	mov    QWORD PTR [rbp-0x128],rax
  4013a6:	4c 8b 95 a8 fd ff ff 	mov    r10,QWORD PTR [rbp-0x258]
  4013ad:	45 31 f6             	xor    r14d,r14d
  4013b0:	45 31 db             	xor    r11d,r11d
  4013b3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  4013b8:	4d 63 c6             	movsxd r8,r14d
  4013bb:	48 8b 85 e0 fd ff ff 	mov    rax,QWORD PTR [rbp-0x220]
  4013c2:	49 c1 e0 03          	shl    r8,0x3
  4013c6:	4a 8d 0c 00          	lea    rcx,[rax+r8*1]
  4013ca:	31 ff                	xor    edi,edi
  4013cc:	4c 03 85 d8 fe ff ff 	add    r8,QWORD PTR [rbp-0x128]
  4013d3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  4013d8:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  4013dc:	45 85 ff             	test   r15d,r15d
  4013df:	0f 8e f7 00 00 00    	jle    4014dc <main+0xb9c>
  4013e5:	48 63 c7             	movsxd rax,edi
  4013e8:	49 8d 54 85 00       	lea    rdx,[r13+rax*4+0x0]
  4013ed:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  4013f1:	4c 89 d0             	mov    rax,r10
  4013f4:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  4013f8:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  4013fc:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
  401400:	c5 f2 5a 4a 04       	vcvtss2sd xmm1,xmm1,DWORD PTR [rdx+0x4]
  401405:	c5 ea 5a 10          	vcvtss2sd xmm2,xmm2,DWORD PTR [rax]
  401409:	c4 e2 f1 b9 c2       	vfmadd231sd xmm0,xmm1,xmm2
  40140e:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  401412:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
  401416:	c5 f2 5a 4a 08       	vcvtss2sd xmm1,xmm1,DWORD PTR [rdx+0x8]
  40141b:	c5 ea 5a 50 04       	vcvtss2sd xmm2,xmm2,DWORD PTR [rax+0x4]
  401420:	c4 e2 f1 b9 c2       	vfmadd231sd xmm0,xmm1,xmm2
  401425:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  401429:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
  40142d:	c5 ea 5a 50 08       	vcvtss2sd xmm2,xmm2,DWORD PTR [rax+0x8]
  401432:	c5 f2 5a 4a 0c       	vcvtss2sd xmm1,xmm1,DWORD PTR [rdx+0xc]
  401437:	c4 e2 f9 99 ca       	vfmadd132sd xmm1,xmm0,xmm2
  40143c:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401440:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
  401444:	c5 fa 5a 44 9a 04    	vcvtss2sd xmm0,xmm0,DWORD PTR [rdx+rbx*4+0x4]
  40144a:	c5 ea 5a 50 0c       	vcvtss2sd xmm2,xmm2,DWORD PTR [rax+0xc]
  40144f:	c4 e2 f9 b9 ca       	vfmadd231sd xmm1,xmm0,xmm2
  401454:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401458:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
  40145c:	c5 ea 5a 50 10       	vcvtss2sd xmm2,xmm2,DWORD PTR [rax+0x10]
  401461:	c5 fa 5a 44 9a 08    	vcvtss2sd xmm0,xmm0,DWORD PTR [rdx+rbx*4+0x8]
  401467:	c4 e2 f1 99 c2       	vfmadd132sd xmm0,xmm1,xmm2
  40146c:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  401470:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
  401474:	c5 f2 5a 4c 9a 0c    	vcvtss2sd xmm1,xmm1,DWORD PTR [rdx+rbx*4+0xc]
  40147a:	c5 ea 5a 50 14       	vcvtss2sd xmm2,xmm2,DWORD PTR [rax+0x14]
  40147f:	c4 e2 f1 b9 c2       	vfmadd231sd xmm0,xmm1,xmm2
  401484:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  401488:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
  40148c:	c5 ea 5a 50 18       	vcvtss2sd xmm2,xmm2,DWORD PTR [rax+0x18]
  401491:	c5 f2 5a 4c da 04    	vcvtss2sd xmm1,xmm1,DWORD PTR [rdx+rbx*8+0x4]
  401497:	c4 e2 f9 99 ca       	vfmadd132sd xmm1,xmm0,xmm2
  40149c:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  4014a0:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
  4014a4:	c5 fa 5a 44 da 08    	vcvtss2sd xmm0,xmm0,DWORD PTR [rdx+rbx*8+0x8]
  4014aa:	c5 ea 5a 50 1c       	vcvtss2sd xmm2,xmm2,DWORD PTR [rax+0x1c]
  4014af:	c4 e2 f9 b9 ca       	vfmadd231sd xmm1,xmm0,xmm2
  4014b4:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
  4014b8:	c5 ea 5a 50 20       	vcvtss2sd xmm2,xmm2,DWORD PTR [rax+0x20]
  4014bd:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  4014c1:	48 83 c0 24          	add    rax,0x24
  4014c5:	c5 fa 5a 44 da 0c    	vcvtss2sd xmm0,xmm0,DWORD PTR [rdx+rbx*8+0xc]
  4014cb:	4c 01 e2             	add    rdx,r12
  4014ce:	c4 e2 f1 99 c2       	vfmadd132sd xmm0,xmm1,xmm2
  4014d3:	48 39 f0             	cmp    rax,rsi
  4014d6:	0f 85 1c ff ff ff    	jne    4013f8 <main+0xab8>
  4014dc:	c5 fb 11 01          	vmovsd QWORD PTR [rcx],xmm0
  4014e0:	48 83 c1 08          	add    rcx,0x8
  4014e4:	44 01 cf             	add    edi,r9d
  4014e7:	49 39 c8             	cmp    r8,rcx
  4014ea:	0f 85 e8 fe ff ff    	jne    4013d8 <main+0xa98>
  4014f0:	48 8b 85 b8 fe ff ff 	mov    rax,QWORD PTR [rbp-0x148]
  4014f7:	41 ff c3             	inc    r11d
  4014fa:	41 83 c6 18          	add    r14d,0x18
  4014fe:	49 01 c2             	add    r10,rax
  401501:	48 01 c6             	add    rsi,rax
  401504:	44 39 9d c0 fe ff ff 	cmp    DWORD PTR [rbp-0x140],r11d
  40150b:	0f 85 a7 fe ff ff    	jne    4013b8 <main+0xa78>
  401511:	48 8b 85 a8 fe ff ff 	mov    rax,QWORD PTR [rbp-0x158]
  401518:	48 8b b5 d0 fd ff ff 	mov    rsi,QWORD PTR [rbp-0x230]
  40151f:	c7 00 00 e4 40 46    	mov    DWORD PTR [rax],0x4640e400
  401525:	48 8b 85 a0 fd ff ff 	mov    rax,QWORD PTR [rbp-0x260]
  40152c:	c7 00 00 e4 40 46    	mov    DWORD PTR [rax],0x4640e400
  401532:	8b 85 a0 fe ff ff    	mov    eax,DWORD PTR [rbp-0x160]
  401538:	83 f8 02             	cmp    eax,0x2
  40153b:	74 11                	je     40154e <main+0xc0e>
  40153d:	48 8b b5 a8 fd ff ff 	mov    rsi,QWORD PTR [rbp-0x258]
  401544:	85 c0                	test   eax,eax
  401546:	48 0f 45 b5 d8 fd ff 	cmovne rsi,QWORD PTR [rbp-0x228]
  40154d:	ff 
  40154e:	44 8b 9d 78 fe ff ff 	mov    r11d,DWORD PTR [rbp-0x188]
  401555:	48 8b bd 88 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x278]
  40155c:	45 85 db             	test   r11d,r11d
  40155f:	8b 85 78 fd ff ff    	mov    eax,DWORD PTR [rbp-0x288]
  401565:	48 0f 45 bd 68 fd ff 	cmovne rdi,QWORD PTR [rbp-0x298]
  40156c:	ff 
  40156d:	48 83 ec 08          	sub    rsp,0x8
  401571:	50                   	push   rax
  401572:	44 8b b5 c0 fe ff ff 	mov    r14d,DWORD PTR [rbp-0x140]
  401579:	48 8b 95 b0 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x150]
  401580:	48 8b 85 80 fe ff ff 	mov    rax,QWORD PTR [rbp-0x180]
  401587:	44 8b 8d d0 fe ff ff 	mov    r9d,DWORD PTR [rbp-0x130]
  40158e:	45 89 f0             	mov    r8d,r14d
  401591:	44 89 f9             	mov    ecx,r15d
  401594:	ff d0                	call   rax
  401596:	58                   	pop    rax
  401597:	5a                   	pop    rdx
  401598:	45 85 f6             	test   r14d,r14d
  40159b:	0f 8e b5 01 00 00    	jle    401756 <main+0xe16>
  4015a1:	c5 fb 10 3d 2f b5 00 	vmovsd xmm7,QWORD PTR [rip+0xb52f]        # 40cad8 <__dso_handle+0x150>
  4015a8:	00 
  4015a9:	c5 fb 10 35 2f b5 00 	vmovsd xmm6,QWORD PTR [rip+0xb52f]        # 40cae0 <__dso_handle+0x158>
  4015b0:	00 
  4015b1:	48 8b 95 e0 fd ff ff 	mov    rdx,QWORD PTR [rbp-0x220]
  4015b8:	c5 fa 7e 15 50 b6 00 	vmovq  xmm2,QWORD PTR [rip+0xb650]        # 40cc10 <__dso_handle+0x288>
  4015bf:	00 
  4015c0:	c5 fb 10 2d 08 b5 00 	vmovsd xmm5,QWORD PTR [rip+0xb508]        # 40cad0 <__dso_handle+0x148>
  4015c7:	00 
  4015c8:	48 8b b5 90 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x170]
  4015cf:	44 8b 9d a0 fe ff ff 	mov    r11d,DWORD PTR [rbp-0x160]
  4015d6:	45 8d 46 ff          	lea    r8d,[r14-0x1]
  4015da:	31 ff                	xor    edi,edi
  4015dc:	31 c9                	xor    ecx,ecx
  4015de:	c5 79 28 cf          	vmovapd xmm9,xmm7
  4015e2:	c5 79 28 c6          	vmovapd xmm8,xmm6
  4015e6:	41 89 ca             	mov    r10d,ecx
  4015e9:	45 85 db             	test   r11d,r11d
  4015ec:	0f 85 b0 00 00 00    	jne    4016a2 <main+0xd62>
  4015f2:	4c 8b 8d a0 fd ff ff 	mov    r9,QWORD PTR [rbp-0x260]
  4015f9:	89 f8                	mov    eax,edi
  4015fb:	4d 8d 34 81          	lea    r14,[r9+rax*4]
  4015ff:	31 c0                	xor    eax,eax
  401601:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401605:	c4 c1 7a 5a 44 86 04 	vcvtss2sd xmm0,xmm0,DWORD PTR [r14+rax*4+0x4]
  40160c:	c5 f9 28 d8          	vmovapd xmm3,xmm0
  401610:	c5 e1 54 da          	vandpd xmm3,xmm3,xmm2
  401614:	c5 f9 2e eb          	vucomisd xmm5,xmm3
  401618:	41 89 c1             	mov    r9d,eax
  40161b:	c5 fb 10 0c c2       	vmovsd xmm1,QWORD PTR [rdx+rax*8]
  401620:	72 40                	jb     401662 <main+0xd22>
  401622:	c5 f9 28 d9          	vmovapd xmm3,xmm1
  401626:	c5 e1 54 da          	vandpd xmm3,xmm3,xmm2
  40162a:	c4 c2 b9 99 d9       	vfmadd132sd xmm3,xmm8,xmm9
  40162f:	c5 fb 5c e1          	vsubsd xmm4,xmm0,xmm1
  401633:	c5 d9 54 e2          	vandpd xmm4,xmm4,xmm2
  401637:	c5 f9 2f e3          	vcomisd xmm4,xmm3
  40163b:	77 25                	ja     401662 <main+0xd22>
  40163d:	48 ff c0             	inc    rax
  401640:	48 83 f8 18          	cmp    rax,0x18
  401644:	75 bb                	jne    401601 <main+0xcc1>
  401646:	48 8d 41 01          	lea    rax,[rcx+0x1]
  40164a:	83 c7 18             	add    edi,0x18
  40164d:	48 81 c2 c0 00 00 00 	add    rdx,0xc0
  401654:	49 39 c8             	cmp    r8,rcx
  401657:	0f 84 f9 00 00 00    	je     401756 <main+0xe16>
  40165d:	48 89 c1             	mov    rcx,rax
  401660:	eb 84                	jmp    4015e6 <main+0xca6>
  401662:	8b 8d 9c fd ff ff    	mov    ecx,DWORD PTR [rbp-0x264]
  401668:	48 8b 95 88 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x178]
  40166f:	48 8b 3d aa cb 20 00 	mov    rdi,QWORD PTR [rip+0x20cbaa]        # 60e220 <stderr@@GLIBC_2.2.5>
  401676:	45 89 d0             	mov    r8d,r10d
  401679:	be 48 ca 40 00       	mov    esi,0x40ca48
  40167e:	b8 02 00 00 00       	mov    eax,0x2
  401683:	e8 38 f2 ff ff       	call   4008c0 <fprintf@plt>
  401688:	b8 01 00 00 00       	mov    eax,0x1
  40168d:	48 8d 65 d0          	lea    rsp,[rbp-0x30]
  401691:	5b                   	pop    rbx
  401692:	41 5a                	pop    r10
  401694:	41 5c                	pop    r12
  401696:	41 5d                	pop    r13
  401698:	41 5e                	pop    r14
  40169a:	41 5f                	pop    r15
  40169c:	5d                   	pop    rbp
  40169d:	49 8d 62 f8          	lea    rsp,[r10-0x8]
  4016a1:	c3                   	ret    
  4016a2:	48 8b 85 a0 fd ff ff 	mov    rax,QWORD PTR [rbp-0x260]
  4016a9:	4c 8d 34 88          	lea    r14,[rax+rcx*4]
  4016ad:	31 c0                	xor    eax,eax
  4016af:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  4016b3:	c4 c1 7a 5a 46 04    	vcvtss2sd xmm0,xmm0,DWORD PTR [r14+0x4]
  4016b9:	c5 f9 28 d8          	vmovapd xmm3,xmm0
  4016bd:	c5 e1 54 da          	vandpd xmm3,xmm3,xmm2
  4016c1:	c5 f9 2e eb          	vucomisd xmm5,xmm3
  4016c5:	41 89 c1             	mov    r9d,eax
  4016c8:	c5 fb 10 0c c2       	vmovsd xmm1,QWORD PTR [rdx+rax*8]
  4016cd:	72 93                	jb     401662 <main+0xd22>
  4016cf:	c5 f9 28 d9          	vmovapd xmm3,xmm1
  4016d3:	c5 e1 54 da          	vandpd xmm3,xmm3,xmm2
  4016d7:	c4 e2 c9 99 df       	vfmadd132sd xmm3,xmm6,xmm7
  4016dc:	c5 fb 5c e1          	vsubsd xmm4,xmm0,xmm1
  4016e0:	c5 d9 54 e2          	vandpd xmm4,xmm4,xmm2
  4016e4:	c5 f9 2f e3          	vcomisd xmm4,xmm3
  4016e8:	0f 87 74 ff ff ff    	ja     401662 <main+0xd22>
  4016ee:	48 ff c0             	inc    rax
  4016f1:	49 01 f6             	add    r14,rsi
  4016f4:	48 83 f8 18          	cmp    rax,0x18
  4016f8:	75 b5                	jne    4016af <main+0xd6f>
  4016fa:	e9 47 ff ff ff       	jmp    401646 <main+0xd06>
  4016ff:	bf ae c9 40 00       	mov    edi,0x40c9ae
  401704:	e8 47 f1 ff ff       	call   400850 <getenv@plt>
  401709:	bf 90 c9 40 00       	mov    edi,0x40c990
  40170e:	48 85 c0             	test   rax,rax
  401711:	74 0d                	je     401720 <main+0xde0>
  401713:	bf ae c9 40 00       	mov    edi,0x40c9ae
  401718:	e8 33 f1 ff ff       	call   400850 <getenv@plt>
  40171d:	48 89 c7             	mov    rdi,rax
  401720:	be b7 c9 40 00       	mov    esi,0x40c9b7
  401725:	e8 d6 f1 ff ff       	call   400900 <fopen@plt>
  40172a:	48 89 85 70 fd ff ff 	mov    QWORD PTR [rbp-0x290],rax
  401731:	48 85 c0             	test   rax,rax
  401734:	0f 84 31 f3 ff ff    	je     400a6b <main+0x12b>
  40173a:	48 89 c1             	mov    rcx,rax
  40173d:	ba 32 00 00 00       	mov    edx,0x32
  401742:	be 01 00 00 00       	mov    esi,0x1
  401747:	bf 10 ca 40 00       	mov    edi,0x40ca10
  40174c:	e8 cf f1 ff ff       	call   400920 <fwrite@plt>
  401751:	e9 15 f3 ff ff       	jmp    400a6b <main+0x12b>
  401756:	48 8b 85 a0 fd ff ff 	mov    rax,QWORD PTR [rbp-0x260]
  40175d:	c5 fa 10 00          	vmovss xmm0,DWORD PTR [rax]
  401761:	c5 f8 2e 05 9b b4 00 	vucomiss xmm0,DWORD PTR [rip+0xb49b]        # 40cc04 <__dso_handle+0x27c>
  401768:	00 
  401769:	0f 8a fc 00 00 00    	jp     40186b <main+0xf2b>
  40176f:	0f 85 f6 00 00 00    	jne    40186b <main+0xf2b>
  401775:	48 8b 85 a8 fe ff ff 	mov    rax,QWORD PTR [rbp-0x158]
  40177c:	c5 fa 10 00          	vmovss xmm0,DWORD PTR [rax]
  401780:	c5 f8 2e 05 7c b4 00 	vucomiss xmm0,DWORD PTR [rip+0xb47c]        # 40cc04 <__dso_handle+0x27c>
  401787:	00 
  401788:	0f 8a dd 00 00 00    	jp     40186b <main+0xf2b>
  40178e:	0f 85 d7 00 00 00    	jne    40186b <main+0xf2b>
  401794:	ff 85 98 fd ff ff    	inc    DWORD PTR [rbp-0x268]
  40179a:	48 83 85 98 fe ff ff 	add    QWORD PTR [rbp-0x168],0x20
  4017a1:	20 
  4017a2:	8b 85 98 fd ff ff    	mov    eax,DWORD PTR [rbp-0x268]
  4017a8:	3b 85 74 fe ff ff    	cmp    eax,DWORD PTR [rbp-0x18c]
  4017ae:	0f 85 97 fb ff ff    	jne    40134b <main+0xa0b>
  4017b4:	83 bd 3c fd ff ff 01 	cmp    DWORD PTR [rbp-0x2c4],0x1
  4017bb:	75 0d                	jne    4017ca <main+0xe8a>
  4017bd:	83 bd 9c fd ff ff 07 	cmp    DWORD PTR [rbp-0x264],0x7
  4017c4:	0f 85 b7 00 00 00    	jne    401881 <main+0xf41>
  4017ca:	48 8b bd 48 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x2b8]
  4017d1:	e8 8a f0 ff ff       	call   400860 <free@plt>
  4017d6:	48 8b bd c8 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x138]
  4017dd:	e8 7e f0 ff ff       	call   400860 <free@plt>
  4017e2:	48 8b bd a8 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x258]
  4017e9:	e8 72 f0 ff ff       	call   400860 <free@plt>
  4017ee:	48 8b bd d8 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x228]
  4017f5:	e8 66 f0 ff ff       	call   400860 <free@plt>
  4017fa:	48 8b bd d0 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x230]
  401801:	e8 5a f0 ff ff       	call   400860 <free@plt>
  401806:	48 8b bd a0 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x260]
  40180d:	e8 4e f0 ff ff       	call   400860 <free@plt>
  401812:	48 8b bd e0 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x220]
  401819:	e8 42 f0 ff ff       	call   400860 <free@plt>
  40181e:	ff 85 9c fd ff ff    	inc    DWORD PTR [rbp-0x264]
  401824:	48 83 85 40 fd ff ff 	add    QWORD PTR [rbp-0x2c0],0x10
  40182b:	10 
  40182c:	8b 85 9c fd ff ff    	mov    eax,DWORD PTR [rbp-0x264]
  401832:	83 f8 0e             	cmp    eax,0xe
  401835:	75 3e                	jne    401875 <main+0xf35>
  401837:	48 8b 85 70 fd ff ff 	mov    rax,QWORD PTR [rbp-0x290]
  40183e:	48 85 c0             	test   rax,rax
  401841:	74 08                	je     40184b <main+0xf0b>
  401843:	48 89 c7             	mov    rdi,rax
  401846:	e8 55 f0 ff ff       	call   4008a0 <fclose@plt>
  40184b:	8b 95 98 fd ff ff    	mov    edx,DWORD PTR [rbp-0x268]
  401851:	48 8b 3d c8 c9 20 00 	mov    rdi,QWORD PTR [rip+0x20c9c8]        # 60e220 <stderr@@GLIBC_2.2.5>
  401858:	be 98 ca 40 00       	mov    esi,0x40ca98
  40185d:	31 c0                	xor    eax,eax
  40185f:	e8 5c f0 ff ff       	call   4008c0 <fprintf@plt>
  401864:	31 c0                	xor    eax,eax
  401866:	e9 22 fe ff ff       	jmp    40168d <main+0xd4d>
  40186b:	b8 02 00 00 00       	mov    eax,0x2
  401870:	e9 18 fe ff ff       	jmp    40168d <main+0xd4d>
  401875:	48 8b 85 40 fd ff ff 	mov    rax,QWORD PTR [rbp-0x2c0]
  40187c:	e9 0c f2 ff ff       	jmp    400a8d <main+0x14d>
  401881:	c7 85 98 fe ff ff 00 	mov    DWORD PTR [rbp-0x168],0x0
  401888:	00 00 00 
  40188b:	44 8b a5 78 fd ff ff 	mov    r12d,DWORD PTR [rbp-0x288]
  401892:	8b 85 98 fe ff ff    	mov    eax,DWORD PTR [rbp-0x168]
  401898:	8b bd 7c fd ff ff    	mov    edi,DWORD PTR [rbp-0x284]
  40189e:	39 f8                	cmp    eax,edi
  4018a0:	0f 8d 07 04 00 00    	jge    401cad <main+0x136d>
  4018a6:	8d 04 40             	lea    eax,[rax+rax*2]
  4018a9:	89 85 88 fe ff ff    	mov    DWORD PTR [rbp-0x178],eax
  4018af:	c7 85 90 fe ff ff 00 	mov    DWORD PTR [rbp-0x170],0x0
  4018b6:	00 00 00 
  4018b9:	45 89 fd             	mov    r13d,r15d
  4018bc:	8b 85 90 fe ff ff    	mov    eax,DWORD PTR [rbp-0x170]
  4018c2:	39 05 58 b3 00 00    	cmp    DWORD PTR [rip+0xb358],eax        # 40cc20 <nvariants>
  4018c8:	0f 8e d1 03 00 00    	jle    401c9f <main+0x135f>
  4018ce:	8b 85 90 fe ff ff    	mov    eax,DWORD PTR [rbp-0x170]
  4018d4:	48 8b bd 88 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x278]
  4018db:	03 85 88 fe ff ff    	add    eax,DWORD PTR [rbp-0x178]
  4018e1:	99                   	cdq    
  4018e2:	f7 3d 38 b3 00 00    	idiv   DWORD PTR [rip+0xb338]        # 40cc20 <nvariants>
  4018e8:	48 63 c2             	movsxd rax,edx
  4018eb:	48 c1 e0 05          	shl    rax,0x5
  4018ef:	48 8d 90 c0 e0 60 00 	lea    rdx,[rax+0x60e0c0]
  4018f6:	48 8b 80 c0 e0 60 00 	mov    rax,QWORD PTR [rax+0x60e0c0]
  4018fd:	83 7a 18 00          	cmp    DWORD PTR [rdx+0x18],0x0
  401901:	48 89 85 80 fe ff ff 	mov    QWORD PTR [rbp-0x180],rax
  401908:	8b 42 10             	mov    eax,DWORD PTR [rdx+0x10]
  40190b:	48 0f 45 bd 68 fd ff 	cmovne rdi,QWORD PTR [rbp-0x298]
  401912:	ff 
  401913:	89 85 78 fe ff ff    	mov    DWORD PTR [rbp-0x188],eax
  401919:	8b 42 14             	mov    eax,DWORD PTR [rdx+0x14]
  40191c:	4c 8b 72 08          	mov    r14,QWORD PTR [rdx+0x8]
  401920:	48 89 bd d8 fe ff ff 	mov    QWORD PTR [rbp-0x128],rdi
  401927:	83 f8 02             	cmp    eax,0x2
  40192a:	0f 84 45 03 00 00    	je     401c75 <main+0x1335>
  401930:	48 8b 9d a8 fd ff ff 	mov    rbx,QWORD PTR [rbp-0x258]
  401937:	85 c0                	test   eax,eax
  401939:	48 0f 45 9d d8 fd ff 	cmovne rbx,QWORD PTR [rbp-0x228]
  401940:	ff 
  401941:	41 bf 64 00 00 00    	mov    r15d,0x64
  401947:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  40194e:	00 00 
  401950:	48 83 ec 08          	sub    rsp,0x8
  401954:	41 54                	push   r12
  401956:	44 8b 8d d0 fe ff ff 	mov    r9d,DWORD PTR [rbp-0x130]
  40195d:	44 8b 85 c0 fe ff ff 	mov    r8d,DWORD PTR [rbp-0x140]
  401964:	48 8b 95 b0 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x150]
  40196b:	48 8b bd d8 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x128]
  401972:	44 89 e9             	mov    ecx,r13d
  401975:	48 89 de             	mov    rsi,rbx
  401978:	41 ff d6             	call   r14
  40197b:	41 59                	pop    r9
  40197d:	41 5a                	pop    r10
  40197f:	41 ff cf             	dec    r15d
  401982:	75 cc                	jne    401950 <main+0x1010>
  401984:	b8 01 00 00 00       	mov    eax,0x1
  401989:	48 89 9d b8 fe ff ff 	mov    QWORD PTR [rbp-0x148],rbx
  401990:	89 c3                	mov    ebx,eax
  401992:	48 8d b5 e0 fe ff ff 	lea    rsi,[rbp-0x120]
  401999:	bf 01 00 00 00       	mov    edi,0x1
  40199e:	e8 ed ee ff ff       	call   400890 <clock_gettime@plt>
  4019a3:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  4019a7:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  4019ab:	c4 e1 f3 2a 8d e8 fe 	vcvtsi2sd xmm1,xmm1,QWORD PTR [rbp-0x118]
  4019b2:	ff ff 
  4019b4:	c4 e1 fb 2a 85 e0 fe 	vcvtsi2sd xmm0,xmm0,QWORD PTR [rbp-0x120]
  4019bb:	ff ff 
  4019bd:	45 31 ff             	xor    r15d,r15d
  4019c0:	44 89 f8             	mov    eax,r15d
  4019c3:	4d 89 f7             	mov    r15,r14
  4019c6:	c4 e2 f9 99 0d 19 b1 	vfmadd132sd xmm1,xmm0,QWORD PTR [rip+0xb119]        # 40cae8 <__dso_handle+0x160>
  4019cd:	00 00 
  4019cf:	41 89 c6             	mov    r14d,eax
  4019d2:	c5 fb 11 8d a8 fe ff 	vmovsd QWORD PTR [rbp-0x158],xmm1
  4019d9:	ff 
  4019da:	eb 07                	jmp    4019e3 <main+0x10a3>
  4019dc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  4019e0:	45 89 d6             	mov    r14d,r10d
  4019e3:	48 83 ec 08          	sub    rsp,0x8
  4019e7:	41 54                	push   r12
  4019e9:	44 8b 85 c0 fe ff ff 	mov    r8d,DWORD PTR [rbp-0x140]
  4019f0:	48 8b bd d8 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x128]
  4019f7:	44 8b 8d d0 fe ff ff 	mov    r9d,DWORD PTR [rbp-0x130]
  4019fe:	48 8b 95 b0 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x150]
  401a05:	48 8b b5 b8 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x148]
  401a0c:	44 89 e9             	mov    ecx,r13d
  401a0f:	41 ff d7             	call   r15
  401a12:	5f                   	pop    rdi
  401a13:	45 8d 56 01          	lea    r10d,[r14+0x1]
  401a17:	41 58                	pop    r8
  401a19:	44 39 d3             	cmp    ebx,r10d
  401a1c:	75 c2                	jne    4019e0 <main+0x10a0>
  401a1e:	44 89 f0             	mov    eax,r14d
  401a21:	48 8d b5 e0 fe ff ff 	lea    rsi,[rbp-0x120]
  401a28:	bf 01 00 00 00       	mov    edi,0x1
  401a2d:	44 89 95 a0 fe ff ff 	mov    DWORD PTR [rbp-0x160],r10d
  401a34:	4d 89 fe             	mov    r14,r15
  401a37:	41 89 c7             	mov    r15d,eax
  401a3a:	e8 51 ee ff ff       	call   400890 <clock_gettime@plt>
  401a3f:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401a43:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  401a47:	c4 e1 fb 2a 85 e8 fe 	vcvtsi2sd xmm0,xmm0,QWORD PTR [rbp-0x118]
  401a4e:	ff ff 
  401a50:	c4 e1 f3 2a 8d e0 fe 	vcvtsi2sd xmm1,xmm1,QWORD PTR [rbp-0x120]
  401a57:	ff ff 
  401a59:	c5 fb 10 b5 90 fd ff 	vmovsd xmm6,QWORD PTR [rbp-0x270]
  401a60:	ff 
  401a61:	c4 e2 f1 99 05 7e b0 	vfmadd132sd xmm0,xmm1,QWORD PTR [rip+0xb07e]        # 40cae8 <__dso_handle+0x160>
  401a68:	00 00 
  401a6a:	c5 fb 5c 85 a8 fe ff 	vsubsd xmm0,xmm0,QWORD PTR [rbp-0x158]
  401a71:	ff 
  401a72:	c5 f9 2f f0          	vcomisd xmm6,xmm0
  401a76:	0f 87 f2 01 00 00    	ja     401c6e <main+0x132e>
  401a7c:	44 8b 95 a0 fe ff ff 	mov    r10d,DWORD PTR [rbp-0x160]
  401a83:	48 8d b5 e0 fe ff ff 	lea    rsi,[rbp-0x120]
  401a8a:	bf 01 00 00 00       	mov    edi,0x1
  401a8f:	48 8b 9d b8 fe ff ff 	mov    rbx,QWORD PTR [rbp-0x148]
  401a96:	44 89 95 74 fe ff ff 	mov    DWORD PTR [rbp-0x18c],r10d
  401a9d:	e8 ee ed ff ff       	call   400890 <clock_gettime@plt>
  401aa2:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  401aa6:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401aaa:	c4 e1 f3 2a 8d e8 fe 	vcvtsi2sd xmm1,xmm1,QWORD PTR [rbp-0x118]
  401ab1:	ff ff 
  401ab3:	c4 e1 fb 2a 85 e0 fe 	vcvtsi2sd xmm0,xmm0,QWORD PTR [rbp-0x120]
  401aba:	ff ff 
  401abc:	c4 e2 f9 99 0d 23 b0 	vfmadd132sd xmm1,xmm0,QWORD PTR [rip+0xb023]        # 40cae8 <__dso_handle+0x160>
  401ac3:	00 00 
  401ac5:	c5 fb 11 8d a8 fe ff 	vmovsd QWORD PTR [rbp-0x158],xmm1
  401acc:	ff 
  401acd:	0f ae e8             	lfence 
  401ad0:	0f 31                	rdtsc  
  401ad2:	48 c1 e2 20          	shl    rdx,0x20
  401ad6:	48 09 d0             	or     rax,rdx
  401ad9:	48 89 85 a0 fe ff ff 	mov    QWORD PTR [rbp-0x160],rax
  401ae0:	31 c0                	xor    eax,eax
  401ae2:	0f ae e8             	lfence 
  401ae5:	48 89 9d b8 fe ff ff 	mov    QWORD PTR [rbp-0x148],rbx
  401aec:	89 c3                	mov    ebx,eax
  401aee:	eb 02                	jmp    401af2 <main+0x11b2>
  401af0:	89 d3                	mov    ebx,edx
  401af2:	48 83 ec 08          	sub    rsp,0x8
  401af6:	41 54                	push   r12
  401af8:	48 8b 95 b0 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x150]
  401aff:	48 8b b5 b8 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x148]
  401b06:	44 8b 8d d0 fe ff ff 	mov    r9d,DWORD PTR [rbp-0x130]
  401b0d:	44 8b 85 c0 fe ff ff 	mov    r8d,DWORD PTR [rbp-0x140]
  401b14:	48 8b bd d8 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x128]
  401b1b:	44 89 e9             	mov    ecx,r13d
  401b1e:	41 ff d6             	call   r14
  401b21:	59                   	pop    rcx
  401b22:	8d 53 01             	lea    edx,[rbx+0x1]
  401b25:	5e                   	pop    rsi
  401b26:	41 39 df             	cmp    r15d,ebx
  401b29:	75 c5                	jne    401af0 <main+0x11b0>
  401b2b:	44 8b 95 74 fe ff ff 	mov    r10d,DWORD PTR [rbp-0x18c]
  401b32:	44 89 95 d8 fe ff ff 	mov    DWORD PTR [rbp-0x128],r10d
  401b39:	0f ae e8             	lfence 
  401b3c:	0f 31                	rdtsc  
  401b3e:	0f ae e8             	lfence 
  401b41:	bf 01 00 00 00       	mov    edi,0x1
  401b46:	48 89 c3             	mov    rbx,rax
  401b49:	48 c1 e2 20          	shl    rdx,0x20
  401b4d:	48 8d b5 e0 fe ff ff 	lea    rsi,[rbp-0x120]
  401b54:	48 09 d3             	or     rbx,rdx
  401b57:	e8 34 ed ff ff       	call   400890 <clock_gettime@plt>
  401b5c:	c5 d9 57 e4          	vxorpd xmm4,xmm4,xmm4
  401b60:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401b64:	c4 e1 fb 2a 85 e0 fe 	vcvtsi2sd xmm0,xmm0,QWORD PTR [rbp-0x120]
  401b6b:	ff ff 
  401b6d:	c4 e1 db 2a a5 e8 fe 	vcvtsi2sd xmm4,xmm4,QWORD PTR [rbp-0x118]
  401b74:	ff ff 
  401b76:	c5 d1 57 ed          	vxorpd xmm5,xmm5,xmm5
  401b7a:	48 8b 85 a0 fd ff ff 	mov    rax,QWORD PTR [rbp-0x260]
  401b81:	c5 d3 2a ad c0 fe ff 	vcvtsi2sd xmm5,xmm5,DWORD PTR [rbp-0x140]
  401b88:	ff 
  401b89:	c4 e2 f9 99 25 56 af 	vfmadd132sd xmm4,xmm0,QWORD PTR [rip+0xaf56]        # 40cae8 <__dso_handle+0x160>
  401b90:	00 00 
  401b92:	c5 fa 10 40 04       	vmovss xmm0,DWORD PTR [rax+0x4]
  401b97:	44 8b 95 d8 fe ff ff 	mov    r10d,DWORD PTR [rbp-0x128]
  401b9e:	c5 fa 11 05 86 c6 20 	vmovss DWORD PTR [rip+0x20c686],xmm0        # 60e22c <sink>
  401ba5:	00 
  401ba6:	c5 d3 59 2d 42 af 00 	vmulsd xmm5,xmm5,QWORD PTR [rip+0xaf42]        # 40caf0 <__dso_handle+0x168>
  401bad:	00 
  401bae:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401bb2:	c4 c1 7b 2a c5       	vcvtsi2sd xmm0,xmm0,r13d
  401bb7:	c5 db 5c a5 a8 fe ff 	vsubsd xmm4,xmm4,QWORD PTR [rbp-0x158]
  401bbe:	ff 
  401bbf:	c5 fb 10 35 39 af 00 	vmovsd xmm6,QWORD PTR [rip+0xaf39]        # 40cb00 <__dso_handle+0x178>
  401bc6:	00 
  401bc7:	c5 d3 59 e8          	vmulsd xmm5,xmm5,xmm0
  401bcb:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401bcf:	c4 c1 7b 2a c2       	vcvtsi2sd xmm0,xmm0,r10d
  401bd4:	c5 d3 59 2d 1c af 00 	vmulsd xmm5,xmm5,QWORD PTR [rip+0xaf1c]        # 40caf8 <__dso_handle+0x170>
  401bdb:	00 
  401bdc:	c5 fb 59 d5          	vmulsd xmm2,xmm0,xmm5
  401be0:	c5 eb 5e d4          	vdivsd xmm2,xmm2,xmm4
  401be4:	c5 eb 5e d6          	vdivsd xmm2,xmm2,xmm6
  401be8:	48 2b 9d a0 fe ff ff 	sub    rbx,QWORD PTR [rbp-0x160]
  401bef:	0f 88 8c 00 00 00    	js     401c81 <main+0x1341>
  401bf5:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  401bf9:	c4 e1 e3 2a db       	vcvtsi2sd xmm3,xmm3,rbx
  401bfe:	c5 e3 59 1d 02 af 00 	vmulsd xmm3,xmm3,QWORD PTR [rip+0xaf02]        # 40cb08 <__dso_handle+0x180>
  401c05:	00 
  401c06:	c5 db 59 e6          	vmulsd xmm4,xmm4,xmm6
  401c0a:	50                   	push   rax
  401c0b:	8b 85 98 fe ff ff    	mov    eax,DWORD PTR [rbp-0x168]
  401c11:	44 8b 85 d0 fe ff ff 	mov    r8d,DWORD PTR [rbp-0x130]
  401c18:	50                   	push   rax
  401c19:	8b 85 78 fe ff ff    	mov    eax,DWORD PTR [rbp-0x188]
  401c1f:	8b 8d c0 fe ff ff    	mov    ecx,DWORD PTR [rbp-0x140]
  401c25:	50                   	push   rax
  401c26:	8b b5 9c fd ff ff    	mov    esi,DWORD PTR [rbp-0x264]
  401c2c:	45 89 e1             	mov    r9d,r12d
  401c2f:	ff b5 80 fe ff ff    	push   QWORD PTR [rbp-0x180]
  401c35:	44 89 ea             	mov    edx,r13d
  401c38:	bf 70 ca 40 00       	mov    edi,0x40ca70
  401c3d:	b8 03 00 00 00       	mov    eax,0x3
  401c42:	c5 e3 5e c8          	vdivsd xmm1,xmm3,xmm0
  401c46:	c5 db 5e c0          	vdivsd xmm0,xmm4,xmm0
  401c4a:	c5 d3 5e c9          	vdivsd xmm1,xmm5,xmm1
  401c4e:	e8 5d ec ff ff       	call   4008b0 <printf@plt>
  401c53:	48 8b 3d a6 c5 20 00 	mov    rdi,QWORD PTR [rip+0x20c5a6]        # 60e200 <stdout@@GLIBC_2.2.5>
  401c5a:	48 83 c4 20          	add    rsp,0x20
  401c5e:	e8 8d ec ff ff       	call   4008f0 <fflush@plt>
  401c63:	ff 85 90 fe ff ff    	inc    DWORD PTR [rbp-0x170]
  401c69:	e9 4e fc ff ff       	jmp    4018bc <main+0xf7c>
  401c6e:	01 db                	add    ebx,ebx
  401c70:	e9 1d fd ff ff       	jmp    401992 <main+0x1052>
  401c75:	48 8b 9d d0 fd ff ff 	mov    rbx,QWORD PTR [rbp-0x230]
  401c7c:	e9 c0 fc ff ff       	jmp    401941 <main+0x1001>
  401c81:	48 89 d8             	mov    rax,rbx
  401c84:	48 d1 e8             	shr    rax,1
  401c87:	83 e3 01             	and    ebx,0x1
  401c8a:	48 09 d8             	or     rax,rbx
  401c8d:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  401c91:	c4 e1 e3 2a d8       	vcvtsi2sd xmm3,xmm3,rax
  401c96:	c5 e3 58 db          	vaddsd xmm3,xmm3,xmm3
  401c9a:	e9 5f ff ff ff       	jmp    401bfe <main+0x12be>
  401c9f:	45 89 ef             	mov    r15d,r13d
  401ca2:	ff 85 98 fe ff ff    	inc    DWORD PTR [rbp-0x168]
  401ca8:	e9 e5 fb ff ff       	jmp    401892 <main+0xf52>
  401cad:	48 6b 85 80 fd ff ff 	imul   rax,QWORD PTR [rbp-0x280],0x24
  401cb4:	24 
  401cb5:	48 8b bd d0 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x230]
  401cbc:	45 31 ed             	xor    r13d,r13d
  401cbf:	48 8d 44 07 fc       	lea    rax,[rdi+rax*1-0x4]
  401cc4:	48 89 85 d0 fe ff ff 	mov    QWORD PTR [rbp-0x130],rax
  401ccb:	44 89 ad d8 fe ff ff 	mov    DWORD PTR [rbp-0x128],r13d
  401cd2:	8b 9d c0 fe ff ff    	mov    ebx,DWORD PTR [rbp-0x140]
  401cd8:	8b bd 7c fd ff ff    	mov    edi,DWORD PTR [rbp-0x284]
  401cde:	39 bd d8 fe ff ff    	cmp    DWORD PTR [rbp-0x128],edi
  401ce4:	0f 8d e0 fa ff ff    	jge    4017ca <main+0xe8a>
  401cea:	4c 8b a5 d8 fd ff ff 	mov    r12,QWORD PTR [rbp-0x228]
  401cf1:	4c 8b ad d0 fd ff ff 	mov    r13,QWORD PTR [rbp-0x230]
  401cf8:	41 bb 64 00 00 00    	mov    r11d,0x64
  401cfe:	89 d9                	mov    ecx,ebx
  401d00:	44 89 fa             	mov    edx,r15d
  401d03:	4c 89 ee             	mov    rsi,r13
  401d06:	4c 89 e7             	mov    rdi,r12
  401d09:	e8 52 03 00 00       	call   402060 <pack_weights>
  401d0e:	41 ff cb             	dec    r11d
  401d11:	75 eb                	jne    401cfe <main+0x13be>
  401d13:	41 be 01 00 00 00    	mov    r14d,0x1
  401d19:	48 8d b5 e0 fe ff ff 	lea    rsi,[rbp-0x120]
  401d20:	bf 01 00 00 00       	mov    edi,0x1
  401d25:	e8 66 eb ff ff       	call   400890 <clock_gettime@plt>
  401d2a:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  401d2e:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401d32:	c4 e1 f3 2a 8d e8 fe 	vcvtsi2sd xmm1,xmm1,QWORD PTR [rbp-0x118]
  401d39:	ff ff 
  401d3b:	c4 e1 fb 2a 85 e0 fe 	vcvtsi2sd xmm0,xmm0,QWORD PTR [rbp-0x120]
  401d42:	ff ff 
  401d44:	45 31 ed             	xor    r13d,r13d
  401d47:	45 89 eb             	mov    r11d,r13d
  401d4a:	4c 8b ad d0 fd ff ff 	mov    r13,QWORD PTR [rbp-0x230]
  401d51:	c4 e2 f9 99 0d 8e ad 	vfmadd132sd xmm1,xmm0,QWORD PTR [rip+0xad8e]        # 40cae8 <__dso_handle+0x160>
  401d58:	00 00 
  401d5a:	c5 fb 11 8d c0 fe ff 	vmovsd QWORD PTR [rbp-0x140],xmm1
  401d61:	ff 
  401d62:	eb 03                	jmp    401d67 <main+0x1427>
  401d64:	45 89 e3             	mov    r11d,r12d
  401d67:	48 8b bd d8 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x228]
  401d6e:	89 d9                	mov    ecx,ebx
  401d70:	44 89 fa             	mov    edx,r15d
  401d73:	4c 89 ee             	mov    rsi,r13
  401d76:	e8 e5 02 00 00       	call   402060 <pack_weights>
  401d7b:	45 8d 63 01          	lea    r12d,[r11+0x1]
  401d7f:	45 39 e6             	cmp    r14d,r12d
  401d82:	75 e0                	jne    401d64 <main+0x1424>
  401d84:	48 8d b5 e0 fe ff ff 	lea    rsi,[rbp-0x120]
  401d8b:	bf 01 00 00 00       	mov    edi,0x1
  401d90:	45 89 dd             	mov    r13d,r11d
  401d93:	e8 f8 ea ff ff       	call   400890 <clock_gettime@plt>
  401d98:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401d9c:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  401da0:	c4 e1 fb 2a 85 e8 fe 	vcvtsi2sd xmm0,xmm0,QWORD PTR [rbp-0x118]
  401da7:	ff ff 
  401da9:	c4 e1 f3 2a 8d e0 fe 	vcvtsi2sd xmm1,xmm1,QWORD PTR [rbp-0x120]
  401db0:	ff ff 
  401db2:	c5 fb 10 bd 90 fd ff 	vmovsd xmm7,QWORD PTR [rbp-0x270]
  401db9:	ff 
  401dba:	c4 e2 f1 99 05 25 ad 	vfmadd132sd xmm0,xmm1,QWORD PTR [rip+0xad25]        # 40cae8 <__dso_handle+0x160>
  401dc1:	00 00 
  401dc3:	c5 fb 5c 85 c0 fe ff 	vsubsd xmm0,xmm0,QWORD PTR [rbp-0x140]
  401dca:	ff 
  401dcb:	c5 f9 2f f8          	vcomisd xmm7,xmm0
  401dcf:	0f 87 75 01 00 00    	ja     401f4a <main+0x160a>
  401dd5:	44 89 e8             	mov    eax,r13d
  401dd8:	48 8d b5 e0 fe ff ff 	lea    rsi,[rbp-0x120]
  401ddf:	bf 01 00 00 00       	mov    edi,0x1
  401de4:	45 89 e5             	mov    r13d,r12d
  401de7:	41 89 c4             	mov    r12d,eax
  401dea:	e8 a1 ea ff ff       	call   400890 <clock_gettime@plt>
  401def:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  401df3:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401df7:	c4 e1 f3 2a 8d e8 fe 	vcvtsi2sd xmm1,xmm1,QWORD PTR [rbp-0x118]
  401dfe:	ff ff 
  401e00:	c4 e1 fb 2a 85 e0 fe 	vcvtsi2sd xmm0,xmm0,QWORD PTR [rbp-0x120]
  401e07:	ff ff 
  401e09:	c4 e2 f9 99 0d d6 ac 	vfmadd132sd xmm1,xmm0,QWORD PTR [rip+0xacd6]        # 40cae8 <__dso_handle+0x160>
  401e10:	00 00 
  401e12:	c5 fb 11 8d c0 fe ff 	vmovsd QWORD PTR [rbp-0x140],xmm1
  401e19:	ff 
  401e1a:	0f ae e8             	lfence 
  401e1d:	0f 31                	rdtsc  
  401e1f:	0f ae e8             	lfence 
  401e22:	45 31 db             	xor    r11d,r11d
  401e25:	49 89 c6             	mov    r14,rax
  401e28:	48 c1 e2 20          	shl    rdx,0x20
  401e2c:	49 09 d6             	or     r14,rdx
  401e2f:	eb 03                	jmp    401e34 <main+0x14f4>
  401e31:	41 89 c3             	mov    r11d,eax
  401e34:	48 8b b5 d0 fd ff ff 	mov    rsi,QWORD PTR [rbp-0x230]
  401e3b:	48 8b bd d8 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x228]
  401e42:	89 d9                	mov    ecx,ebx
  401e44:	44 89 fa             	mov    edx,r15d
  401e47:	e8 14 02 00 00       	call   402060 <pack_weights>
  401e4c:	41 8d 43 01          	lea    eax,[r11+0x1]
  401e50:	45 39 dc             	cmp    r12d,r11d
  401e53:	75 dc                	jne    401e31 <main+0x14f1>
  401e55:	0f ae e8             	lfence 
  401e58:	0f 31                	rdtsc  
  401e5a:	0f ae e8             	lfence 
  401e5d:	bf 01 00 00 00       	mov    edi,0x1
  401e62:	49 89 c4             	mov    r12,rax
  401e65:	48 c1 e2 20          	shl    rdx,0x20
  401e69:	48 8d b5 e0 fe ff ff 	lea    rsi,[rbp-0x120]
  401e70:	49 09 d4             	or     r12,rdx
  401e73:	e8 18 ea ff ff       	call   400890 <clock_gettime@plt>
  401e78:	c5 d9 57 e4          	vxorpd xmm4,xmm4,xmm4
  401e7c:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401e80:	c4 e1 fb 2a 85 e0 fe 	vcvtsi2sd xmm0,xmm0,QWORD PTR [rbp-0x120]
  401e87:	ff ff 
  401e89:	c4 e1 db 2a a5 e8 fe 	vcvtsi2sd xmm4,xmm4,QWORD PTR [rbp-0x118]
  401e90:	ff ff 
  401e92:	48 8b 85 d0 fe ff ff 	mov    rax,QWORD PTR [rbp-0x130]
  401e99:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  401e9d:	c4 c1 73 2a cd       	vcvtsi2sd xmm1,xmm1,r13d
  401ea2:	c4 e2 f9 99 25 3d ac 	vfmadd132sd xmm4,xmm0,QWORD PTR [rip+0xac3d]        # 40cae8 <__dso_handle+0x160>
  401ea9:	00 00 
  401eab:	c5 fa 10 00          	vmovss xmm0,DWORD PTR [rax]
  401eaf:	c5 fb 10 2d 49 ac 00 	vmovsd xmm5,QWORD PTR [rip+0xac49]        # 40cb00 <__dso_handle+0x178>
  401eb6:	00 
  401eb7:	c5 fa 11 05 6d c3 20 	vmovss DWORD PTR [rip+0x20c36d],xmm0        # 60e22c <sink>
  401ebe:	00 
  401ebf:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401ec3:	c4 e1 fb 2a 85 30 fd 	vcvtsi2sd xmm0,xmm0,QWORD PTR [rbp-0x2d0]
  401eca:	ff ff 
  401ecc:	c5 db 5c a5 c0 fe ff 	vsubsd xmm4,xmm4,QWORD PTR [rbp-0x140]
  401ed3:	ff 
  401ed4:	c5 fb 58 c0          	vaddsd xmm0,xmm0,xmm0
  401ed8:	c5 fb 59 15 30 ac 00 	vmulsd xmm2,xmm0,QWORD PTR [rip+0xac30]        # 40cb10 <__dso_handle+0x188>
  401edf:	00 
  401ee0:	c5 eb 59 d1          	vmulsd xmm2,xmm2,xmm1
  401ee4:	c5 eb 5e d4          	vdivsd xmm2,xmm2,xmm4
  401ee8:	c5 eb 5e d5          	vdivsd xmm2,xmm2,xmm5
  401eec:	4d 29 f4             	sub    r12,r14
  401eef:	78 61                	js     401f52 <main+0x1612>
  401ef1:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401ef5:	c4 c1 fb 2a c4       	vcvtsi2sd xmm0,xmm0,r12
  401efa:	c5 fb 59 1d 06 ac 00 	vmulsd xmm3,xmm0,QWORD PTR [rip+0xac06]        # 40cb08 <__dso_handle+0x180>
  401f01:	00 
  401f02:	c5 db 59 c5          	vmulsd xmm0,xmm4,xmm5
  401f06:	44 8b b5 d8 fe ff ff 	mov    r14d,DWORD PTR [rbp-0x128]
  401f0d:	8b 95 9c fd ff ff    	mov    edx,DWORD PTR [rbp-0x264]
  401f13:	48 8b bd 70 fd ff ff 	mov    rdi,QWORD PTR [rbp-0x290]
  401f1a:	45 89 f1             	mov    r9d,r14d
  401f1d:	41 89 d8             	mov    r8d,ebx
  401f20:	44 89 f9             	mov    ecx,r15d
  401f23:	be b9 c9 40 00       	mov    esi,0x40c9b9
  401f28:	b8 03 00 00 00       	mov    eax,0x3
  401f2d:	c5 fb 5e c1          	vdivsd xmm0,xmm0,xmm1
  401f31:	c5 e3 5e c9          	vdivsd xmm1,xmm3,xmm1
  401f35:	e8 86 e9 ff ff       	call   4008c0 <fprintf@plt>
  401f3a:	44 89 f0             	mov    eax,r14d
  401f3d:	ff c0                	inc    eax
  401f3f:	89 85 d8 fe ff ff    	mov    DWORD PTR [rbp-0x128],eax
  401f45:	e9 8e fd ff ff       	jmp    401cd8 <main+0x1398>
  401f4a:	45 01 f6             	add    r14d,r14d
  401f4d:	e9 c7 fd ff ff       	jmp    401d19 <main+0x13d9>
  401f52:	4c 89 e0             	mov    rax,r12
  401f55:	48 d1 e8             	shr    rax,1
  401f58:	41 83 e4 01          	and    r12d,0x1
  401f5c:	4c 09 e0             	or     rax,r12
  401f5f:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401f63:	c4 e1 fb 2a c0       	vcvtsi2sd xmm0,xmm0,rax
  401f68:	c5 fb 58 c0          	vaddsd xmm0,xmm0,xmm0
  401f6c:	eb 8c                	jmp    401efa <main+0x15ba>

0000000000401f6e <.annobin_elf_init.c.hot>:
  401f6e:	66 90                	xchg   ax,ax

0000000000401f70 <_start>:
  401f70:	f3 0f 1e fa          	endbr64 
  401f74:	31 ed                	xor    ebp,ebp
  401f76:	49 89 d1             	mov    r9,rdx
  401f79:	5e                   	pop    rsi
  401f7a:	48 89 e2             	mov    rdx,rsp
  401f7d:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
  401f81:	50                   	push   rax
  401f82:	54                   	push   rsp
  401f83:	49 c7 c0 50 c9 40 00 	mov    r8,0x40c950
  401f8a:	48 c7 c1 e0 c8 40 00 	mov    rcx,0x40c8e0
  401f91:	48 c7 c7 40 09 40 00 	mov    rdi,0x400940
  401f98:	ff 15 4a c0 20 00    	call   QWORD PTR [rip+0x20c04a]        # 60dfe8 <__libc_start_main@GLIBC_2.2.5>
  401f9e:	f4                   	hlt    

0000000000401f9f <.annobin_init.c>:
  401f9f:	90                   	nop

0000000000401fa0 <_dl_relocate_static_pie>:
  401fa0:	f3 0f 1e fa          	endbr64 
  401fa4:	c3                   	ret    

0000000000401fa5 <.annobin__dl_relocate_static_pie.end>:
  401fa5:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  401fac:	00 00 00 
  401faf:	90                   	nop

0000000000401fb0 <deregister_tm_clones>:
  401fb0:	48 8d 3d 49 c2 20 00 	lea    rdi,[rip+0x20c249]        # 60e200 <stdout@@GLIBC_2.2.5>
  401fb7:	48 8d 05 42 c2 20 00 	lea    rax,[rip+0x20c242]        # 60e200 <stdout@@GLIBC_2.2.5>
  401fbe:	48 39 f8             	cmp    rax,rdi
  401fc1:	74 15                	je     401fd8 <deregister_tm_clones+0x28>
  401fc3:	48 8b 05 16 c0 20 00 	mov    rax,QWORD PTR [rip+0x20c016]        # 60dfe0 <_ITM_deregisterTMCloneTable@Base>
  401fca:	48 85 c0             	test   rax,rax
  401fcd:	74 09                	je     401fd8 <deregister_tm_clones+0x28>
  401fcf:	ff e0                	jmp    rax
  401fd1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  401fd8:	c3                   	ret    
  401fd9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000401fe0 <register_tm_clones>:
  401fe0:	48 8d 3d 19 c2 20 00 	lea    rdi,[rip+0x20c219]        # 60e200 <stdout@@GLIBC_2.2.5>
  401fe7:	48 8d 35 12 c2 20 00 	lea    rsi,[rip+0x20c212]        # 60e200 <stdout@@GLIBC_2.2.5>
  401fee:	48 29 fe             	sub    rsi,rdi
  401ff1:	48 c1 fe 03          	sar    rsi,0x3
  401ff5:	48 89 f0             	mov    rax,rsi
  401ff8:	48 c1 e8 3f          	shr    rax,0x3f
  401ffc:	48 01 c6             	add    rsi,rax
  401fff:	48 d1 fe             	sar    rsi,1
  402002:	74 14                	je     402018 <register_tm_clones+0x38>
  402004:	48 8b 05 ed bf 20 00 	mov    rax,QWORD PTR [rip+0x20bfed]        # 60dff8 <_ITM_registerTMCloneTable@Base>
  40200b:	48 85 c0             	test   rax,rax
  40200e:	74 08                	je     402018 <register_tm_clones+0x38>
  402010:	ff e0                	jmp    rax
  402012:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  402018:	c3                   	ret    
  402019:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000402020 <__do_global_dtors_aux>:
  402020:	f3 0f 1e fa          	endbr64 
  402024:	80 3d fd c1 20 00 00 	cmp    BYTE PTR [rip+0x20c1fd],0x0        # 60e228 <completed.7303>
  40202b:	75 13                	jne    402040 <__do_global_dtors_aux+0x20>
  40202d:	55                   	push   rbp
  40202e:	48 89 e5             	mov    rbp,rsp
  402031:	e8 7a ff ff ff       	call   401fb0 <deregister_tm_clones>
  402036:	c6 05 eb c1 20 00 01 	mov    BYTE PTR [rip+0x20c1eb],0x1        # 60e228 <completed.7303>
  40203d:	5d                   	pop    rbp
  40203e:	c3                   	ret    
  40203f:	90                   	nop
  402040:	c3                   	ret    
  402041:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  402048:	00 00 00 00 
  40204c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000000402050 <frame_dummy>:
  402050:	f3 0f 1e fa          	endbr64 
  402054:	eb 8a                	jmp    401fe0 <register_tm_clones>
  402056:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  40205d:	00 00 00 

0000000000402060 <pack_weights>:
  402060:	85 c9                	test   ecx,ecx
  402062:	7e 7a                	jle    4020de <pack_weights+0x7e>
  402064:	8d 04 d2             	lea    eax,[rdx+rdx*8]
  402067:	48 63 d2             	movsxd rdx,edx
  40206a:	85 c0                	test   eax,eax
  40206c:	7e 70                	jle    4020de <pack_weights+0x7e>
  40206e:	44 8d 40 ff          	lea    r8d,[rax-0x1]
  402072:	4c 89 c0             	mov    rax,r8
  402075:	48 c1 e0 06          	shl    rax,0x6
  402079:	48 8d 74 06 40       	lea    rsi,[rsi+rax*1+0x40]
  40207e:	8d 41 ff             	lea    eax,[rcx-0x1]
  402081:	c1 e8 04             	shr    eax,0x4
  402084:	4c 8d 0c d2          	lea    r9,[rdx+rdx*8]
  402088:	48 c1 e0 06          	shl    rax,0x6
  40208c:	48 63 c9             	movsxd rcx,ecx
  40208f:	49 f7 d0             	not    r8
  402092:	49 c1 e1 06          	shl    r9,0x6
  402096:	4c 8d 54 07 40       	lea    r10,[rdi+rax*1+0x40]
  40209b:	48 c1 e1 02          	shl    rcx,0x2
  40209f:	49 c1 e0 06          	shl    r8,0x6
  4020a3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  4020a8:	49 8d 04 30          	lea    rax,[r8+rsi*1]
  4020ac:	48 89 fa             	mov    rdx,rdi
  4020af:	90                   	nop
  4020b0:	c5 fc 10 02          	vmovups ymm0,YMMWORD PTR [rdx]
  4020b4:	48 83 c0 40          	add    rax,0x40
  4020b8:	c5 fc 11 40 c0       	vmovups YMMWORD PTR [rax-0x40],ymm0
  4020bd:	c5 fc 10 4a 20       	vmovups ymm1,YMMWORD PTR [rdx+0x20]
  4020c2:	48 01 ca             	add    rdx,rcx
  4020c5:	c5 fc 11 48 e0       	vmovups YMMWORD PTR [rax-0x20],ymm1
  4020ca:	48 39 c6             	cmp    rsi,rax
  4020cd:	75 e1                	jne    4020b0 <pack_weights+0x50>
  4020cf:	48 83 c7 40          	add    rdi,0x40
  4020d3:	4c 01 ce             	add    rsi,r9
  4020d6:	4c 39 d7             	cmp    rdi,r10
  4020d9:	75 cd                	jne    4020a8 <pack_weights+0x48>
  4020db:	c5 f8 77             	vzeroupper 
  4020de:	c3                   	ret    
  4020df:	90                   	nop

00000000004020e0 <buf>:
  4020e0:	48 83 ec 18          	sub    rsp,0x18
  4020e4:	48 8d 14 bd 00 00 00 	lea    rdx,[rdi*4+0x0]
  4020eb:	00 
  4020ec:	be 40 00 00 00       	mov    esi,0x40
  4020f1:	48 8d 7c 24 08       	lea    rdi,[rsp+0x8]
  4020f6:	e8 35 e8 ff ff       	call   400930 <posix_memalign@plt>
  4020fb:	85 c0                	test   eax,eax
  4020fd:	74 11                	je     402110 <buf+0x30>
  4020ff:	bf 02 00 00 00       	mov    edi,0x2
  402104:	e8 07 e8 ff ff       	call   400910 <exit@plt>
  402109:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  402110:	48 8b 44 24 08       	mov    rax,QWORD PTR [rsp+0x8]
  402115:	48 83 c4 18          	add    rsp,0x18
  402119:	c3                   	ret    
  40211a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000402120 <spatial_s1>:
  402120:	55                   	push   rbp
  402121:	48 89 e5             	mov    rbp,rsp
  402124:	41 57                	push   r15
  402126:	41 56                	push   r14
  402128:	41 55                	push   r13
  40212a:	41 54                	push   r12
  40212c:	53                   	push   rbx
  40212d:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  402131:	48 89 7c 24 d8       	mov    QWORD PTR [rsp-0x28],rdi
  402136:	89 4c 24 f4          	mov    DWORD PTR [rsp-0xc],ecx
  40213a:	45 85 c0             	test   r8d,r8d
  40213d:	0f 8e ea 04 00 00    	jle    40262d <spatial_s1+0x50d>
  402143:	48 63 c1             	movsxd rax,ecx
  402146:	4c 8d 3c c0          	lea    r15,[rax+rax*8]
  40214a:	8d 41 ff             	lea    eax,[rcx-0x1]
  40214d:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  402151:	48 8d 5c 86 24       	lea    rbx,[rsi+rax*4+0x24]
  402156:	41 8d 40 ff          	lea    eax,[r8-0x1]
  40215a:	c1 e8 02             	shr    eax,0x2
  40215d:	48 8d 04 40          	lea    rax,[rax+rax*2]
  402161:	48 c1 e0 07          	shl    rax,0x7
  402165:	48 8d 84 02 80 01 00 	lea    rax,[rdx+rax*1+0x180]
  40216c:	00 
  40216d:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  402172:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  402176:	4d 63 c9             	movsxd r9,r9d
  402179:	48 c1 e0 02          	shl    rax,0x2
  40217d:	48 8d 0c 07          	lea    rcx,[rdi+rax*1]
  402181:	4d 89 ca             	mov    r10,r9
  402184:	4c 0f af d0          	imul   r10,rax
  402188:	48 01 c8             	add    rax,rcx
  40218b:	48 89 4c 24 e0       	mov    QWORD PTR [rsp-0x20],rcx
  402190:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  402195:	4d 89 fe             	mov    r14,r15
  402198:	4e 8d 2c fe          	lea    r13,[rsi+r15*8]
  40219c:	49 89 d3             	mov    r11,rdx
  40219f:	49 c1 e6 04          	shl    r14,0x4
  4021a3:	49 89 f4             	mov    r12,rsi
  4021a6:	49 c1 e7 02          	shl    r15,0x2
  4021aa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  4021b0:	8b 44 24 f4          	mov    eax,DWORD PTR [rsp-0xc]
  4021b4:	85 c0                	test   eax,eax
  4021b6:	0f 8e 80 04 00 00    	jle    40263c <spatial_s1+0x51c>
  4021bc:	c4 41 20 57 db       	vxorps xmm11,xmm11,xmm11
  4021c1:	4c 8b 4c 24 d8       	mov    r9,QWORD PTR [rsp-0x28]
  4021c6:	48 8b 74 24 e8       	mov    rsi,QWORD PTR [rsp-0x18]
  4021cb:	48 8b 4c 24 e0       	mov    rcx,QWORD PTR [rsp-0x20]
  4021d0:	4f 8d 04 27          	lea    r8,[r15+r12*1]
  4021d4:	4b 8d 3c 2f          	lea    rdi,[r15+r13*1]
  4021d8:	4c 89 ea             	mov    rdx,r13
  4021db:	4c 89 e0             	mov    rax,r12
  4021de:	c4 41 7c 28 c3       	vmovaps ymm8,ymm11
  4021e3:	c5 7c 29 df          	vmovaps ymm7,ymm11
  4021e7:	c4 41 7c 28 d3       	vmovaps ymm10,ymm11
  4021ec:	c5 7c 29 de          	vmovaps ymm6,ymm11
  4021f0:	c5 7c 29 dd          	vmovaps ymm5,ymm11
  4021f4:	c4 41 7c 28 cb       	vmovaps ymm9,ymm11
  4021f9:	c5 7c 29 dc          	vmovaps ymm4,ymm11
  4021fd:	c5 7c 29 db          	vmovaps ymm3,ymm11
  402201:	c5 7c 29 da          	vmovaps ymm2,ymm11
  402205:	c5 7c 29 d9          	vmovaps ymm1,ymm11
  402209:	c5 7c 29 d8          	vmovaps ymm0,ymm11
  40220d:	0f 1f 00             	nop    DWORD PTR [rax]
  402210:	c4 41 7c 10 21       	vmovups ymm12,YMMWORD PTR [r9]
  402215:	c4 41 7c 10 71 20    	vmovups ymm14,YMMWORD PTR [r9+0x20]
  40221b:	c4 41 7c 10 79 40    	vmovups ymm15,YMMWORD PTR [r9+0x40]
  402221:	c4 62 7d 18 28       	vbroadcastss ymm13,DWORD PTR [rax]
  402226:	48 83 c0 24          	add    rax,0x24
  40222a:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  40222f:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  402234:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  402239:	c4 42 7d 18 28       	vbroadcastss ymm13,DWORD PTR [r8]
  40223e:	48 83 c2 24          	add    rdx,0x24
  402242:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  402247:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  40224c:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  402251:	c4 62 7d 18 6a dc    	vbroadcastss ymm13,DWORD PTR [rdx-0x24]
  402257:	49 83 c0 24          	add    r8,0x24
  40225b:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  402260:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  402265:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  40226a:	c4 62 7d 18 2f       	vbroadcastss ymm13,DWORD PTR [rdi]
  40226f:	48 83 c7 24          	add    rdi,0x24
  402273:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  402278:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  40227d:	c4 41 7c 10 61 04    	vmovups ymm12,YMMWORD PTR [r9+0x4]
  402283:	c4 41 7c 10 71 24    	vmovups ymm14,YMMWORD PTR [r9+0x24]
  402289:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  40228e:	c4 41 7c 10 79 44    	vmovups ymm15,YMMWORD PTR [r9+0x44]
  402294:	c4 62 7d 18 68 e0    	vbroadcastss ymm13,DWORD PTR [rax-0x20]
  40229a:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  40229f:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  4022a4:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  4022a9:	c4 42 7d 18 68 e0    	vbroadcastss ymm13,DWORD PTR [r8-0x20]
  4022af:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  4022b4:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  4022b9:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  4022be:	c4 62 7d 18 6a e0    	vbroadcastss ymm13,DWORD PTR [rdx-0x20]
  4022c4:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  4022c9:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  4022ce:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  4022d3:	c4 62 7d 18 6f e0    	vbroadcastss ymm13,DWORD PTR [rdi-0x20]
  4022d9:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  4022de:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  4022e3:	c4 41 7c 10 61 08    	vmovups ymm12,YMMWORD PTR [r9+0x8]
  4022e9:	c4 41 7c 10 71 28    	vmovups ymm14,YMMWORD PTR [r9+0x28]
  4022ef:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  4022f4:	c4 41 7c 10 79 48    	vmovups ymm15,YMMWORD PTR [r9+0x48]
  4022fa:	c4 62 7d 18 68 e4    	vbroadcastss ymm13,DWORD PTR [rax-0x1c]
  402300:	4d 01 d1             	add    r9,r10
  402303:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  402308:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  40230d:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  402312:	c4 42 7d 18 68 e4    	vbroadcastss ymm13,DWORD PTR [r8-0x1c]
  402318:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  40231d:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  402322:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  402327:	c4 62 7d 18 6a e4    	vbroadcastss ymm13,DWORD PTR [rdx-0x1c]
  40232d:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  402332:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  402337:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  40233c:	c4 62 7d 18 6f e4    	vbroadcastss ymm13,DWORD PTR [rdi-0x1c]
  402342:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  402347:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  40234c:	c5 7c 10 21          	vmovups ymm12,YMMWORD PTR [rcx]
  402350:	c5 7c 10 71 20       	vmovups ymm14,YMMWORD PTR [rcx+0x20]
  402355:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  40235a:	c5 7c 10 79 40       	vmovups ymm15,YMMWORD PTR [rcx+0x40]
  40235f:	c4 62 7d 18 68 e8    	vbroadcastss ymm13,DWORD PTR [rax-0x18]
  402365:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  40236a:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  40236f:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  402374:	c4 42 7d 18 68 e8    	vbroadcastss ymm13,DWORD PTR [r8-0x18]
  40237a:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  40237f:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  402384:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  402389:	c4 62 7d 18 6a e8    	vbroadcastss ymm13,DWORD PTR [rdx-0x18]
  40238f:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  402394:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  402399:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  40239e:	c4 62 7d 18 6f e8    	vbroadcastss ymm13,DWORD PTR [rdi-0x18]
  4023a4:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  4023a9:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  4023ae:	c5 7c 10 61 04       	vmovups ymm12,YMMWORD PTR [rcx+0x4]
  4023b3:	c5 7c 10 71 24       	vmovups ymm14,YMMWORD PTR [rcx+0x24]
  4023b8:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  4023bd:	c5 7c 10 79 44       	vmovups ymm15,YMMWORD PTR [rcx+0x44]
  4023c2:	c4 62 7d 18 68 ec    	vbroadcastss ymm13,DWORD PTR [rax-0x14]
  4023c8:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  4023cd:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  4023d2:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  4023d7:	c4 42 7d 18 68 ec    	vbroadcastss ymm13,DWORD PTR [r8-0x14]
  4023dd:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  4023e2:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  4023e7:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  4023ec:	c4 62 7d 18 6a ec    	vbroadcastss ymm13,DWORD PTR [rdx-0x14]
  4023f2:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  4023f7:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  4023fc:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  402401:	c4 62 7d 18 6f ec    	vbroadcastss ymm13,DWORD PTR [rdi-0x14]
  402407:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  40240c:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  402411:	c5 7c 10 61 08       	vmovups ymm12,YMMWORD PTR [rcx+0x8]
  402416:	c5 7c 10 71 28       	vmovups ymm14,YMMWORD PTR [rcx+0x28]
  40241b:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  402420:	c5 7c 10 79 48       	vmovups ymm15,YMMWORD PTR [rcx+0x48]
  402425:	c4 62 7d 18 68 f0    	vbroadcastss ymm13,DWORD PTR [rax-0x10]
  40242b:	4c 01 d1             	add    rcx,r10
  40242e:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  402433:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  402438:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  40243d:	c4 42 7d 18 68 f0    	vbroadcastss ymm13,DWORD PTR [r8-0x10]
  402443:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  402448:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  40244d:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  402452:	c4 62 7d 18 6a f0    	vbroadcastss ymm13,DWORD PTR [rdx-0x10]
  402458:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  40245d:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  402462:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  402467:	c4 62 7d 18 6f f0    	vbroadcastss ymm13,DWORD PTR [rdi-0x10]
  40246d:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  402472:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  402477:	c5 7c 10 26          	vmovups ymm12,YMMWORD PTR [rsi]
  40247b:	c5 7c 10 76 20       	vmovups ymm14,YMMWORD PTR [rsi+0x20]
  402480:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  402485:	c5 7c 10 7e 40       	vmovups ymm15,YMMWORD PTR [rsi+0x40]
  40248a:	c4 62 7d 18 68 f4    	vbroadcastss ymm13,DWORD PTR [rax-0xc]
  402490:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  402495:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  40249a:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  40249f:	c4 42 7d 18 68 f4    	vbroadcastss ymm13,DWORD PTR [r8-0xc]
  4024a5:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  4024aa:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  4024af:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  4024b4:	c4 62 7d 18 6a f4    	vbroadcastss ymm13,DWORD PTR [rdx-0xc]
  4024ba:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  4024bf:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  4024c4:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  4024c9:	c4 62 7d 18 6f f4    	vbroadcastss ymm13,DWORD PTR [rdi-0xc]
  4024cf:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  4024d4:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  4024d9:	c5 7c 10 66 04       	vmovups ymm12,YMMWORD PTR [rsi+0x4]
  4024de:	c5 7c 10 76 24       	vmovups ymm14,YMMWORD PTR [rsi+0x24]
  4024e3:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  4024e8:	c5 7c 10 7e 44       	vmovups ymm15,YMMWORD PTR [rsi+0x44]
  4024ed:	c4 62 7d 18 68 f8    	vbroadcastss ymm13,DWORD PTR [rax-0x8]
  4024f3:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  4024f8:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  4024fd:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  402502:	c4 42 7d 18 68 f8    	vbroadcastss ymm13,DWORD PTR [r8-0x8]
  402508:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  40250d:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  402512:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  402517:	c4 62 7d 18 6a f8    	vbroadcastss ymm13,DWORD PTR [rdx-0x8]
  40251d:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  402522:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  402527:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  40252c:	c4 62 7d 18 6f f8    	vbroadcastss ymm13,DWORD PTR [rdi-0x8]
  402532:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  402537:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  40253c:	c5 7c 10 66 08       	vmovups ymm12,YMMWORD PTR [rsi+0x8]
  402541:	c5 7c 10 76 28       	vmovups ymm14,YMMWORD PTR [rsi+0x28]
  402546:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  40254b:	c5 7c 10 7e 48       	vmovups ymm15,YMMWORD PTR [rsi+0x48]
  402550:	c4 62 7d 18 68 fc    	vbroadcastss ymm13,DWORD PTR [rax-0x4]
  402556:	4c 01 d6             	add    rsi,r10
  402559:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  40255e:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  402563:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  402568:	c4 42 7d 18 68 fc    	vbroadcastss ymm13,DWORD PTR [r8-0x4]
  40256e:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  402573:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  402578:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  40257d:	c4 62 7d 18 6a fc    	vbroadcastss ymm13,DWORD PTR [rdx-0x4]
  402583:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  402588:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  40258d:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  402592:	c4 62 7d 18 6f fc    	vbroadcastss ymm13,DWORD PTR [rdi-0x4]
  402598:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  40259d:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  4025a2:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  4025a7:	48 39 c3             	cmp    rbx,rax
  4025aa:	0f 85 60 fc ff ff    	jne    402210 <spatial_s1+0xf0>
  4025b0:	c4 c1 7c 11 03       	vmovups YMMWORD PTR [r11],ymm0
  4025b5:	c4 c1 7c 11 4b 20    	vmovups YMMWORD PTR [r11+0x20],ymm1
  4025bb:	c4 c1 7c 11 53 40    	vmovups YMMWORD PTR [r11+0x40],ymm2
  4025c1:	c4 c1 7c 11 5b 60    	vmovups YMMWORD PTR [r11+0x60],ymm3
  4025c7:	c4 c1 7c 11 a3 80 00 	vmovups YMMWORD PTR [r11+0x80],ymm4
  4025ce:	00 00 
  4025d0:	c4 41 7c 11 8b a0 00 	vmovups YMMWORD PTR [r11+0xa0],ymm9
  4025d7:	00 00 
  4025d9:	c4 c1 7c 11 ab c0 00 	vmovups YMMWORD PTR [r11+0xc0],ymm5
  4025e0:	00 00 
  4025e2:	c4 c1 7c 11 b3 e0 00 	vmovups YMMWORD PTR [r11+0xe0],ymm6
  4025e9:	00 00 
  4025eb:	c4 41 7c 11 93 00 01 	vmovups YMMWORD PTR [r11+0x100],ymm10
  4025f2:	00 00 
  4025f4:	c4 c1 7c 11 bb 20 01 	vmovups YMMWORD PTR [r11+0x120],ymm7
  4025fb:	00 00 
  4025fd:	c4 41 7c 11 83 40 01 	vmovups YMMWORD PTR [r11+0x140],ymm8
  402604:	00 00 
  402606:	c4 41 7c 11 9b 60 01 	vmovups YMMWORD PTR [r11+0x160],ymm11
  40260d:	00 00 
  40260f:	49 81 c3 80 01 00 00 	add    r11,0x180
  402616:	4d 01 f4             	add    r12,r14
  402619:	4d 01 f5             	add    r13,r14
  40261c:	4c 01 f3             	add    rbx,r14
  40261f:	4c 39 5c 24 f8       	cmp    QWORD PTR [rsp-0x8],r11
  402624:	0f 85 86 fb ff ff    	jne    4021b0 <spatial_s1+0x90>
  40262a:	c5 f8 77             	vzeroupper 
  40262d:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  402631:	5b                   	pop    rbx
  402632:	41 5c                	pop    r12
  402634:	41 5d                	pop    r13
  402636:	41 5e                	pop    r14
  402638:	41 5f                	pop    r15
  40263a:	5d                   	pop    rbp
  40263b:	c3                   	ret    
  40263c:	c4 41 20 57 db       	vxorps xmm11,xmm11,xmm11
  402641:	c4 41 7c 28 c3       	vmovaps ymm8,ymm11
  402646:	c5 7c 29 df          	vmovaps ymm7,ymm11
  40264a:	c4 41 7c 28 d3       	vmovaps ymm10,ymm11
  40264f:	c5 7c 29 de          	vmovaps ymm6,ymm11
  402653:	c5 7c 29 dd          	vmovaps ymm5,ymm11
  402657:	c4 41 7c 28 cb       	vmovaps ymm9,ymm11
  40265c:	c5 7c 29 dc          	vmovaps ymm4,ymm11
  402660:	c5 7c 29 db          	vmovaps ymm3,ymm11
  402664:	c5 7c 29 da          	vmovaps ymm2,ymm11
  402668:	c5 7c 29 d9          	vmovaps ymm1,ymm11
  40266c:	c5 7c 29 d8          	vmovaps ymm0,ymm11
  402670:	e9 3b ff ff ff       	jmp    4025b0 <spatial_s1+0x490>
  402675:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40267c:	00 00 00 00 

0000000000402680 <hwio_s1>:
  402680:	55                   	push   rbp
  402681:	48 89 e5             	mov    rbp,rsp
  402684:	41 57                	push   r15
  402686:	41 56                	push   r14
  402688:	41 55                	push   r13
  40268a:	41 54                	push   r12
  40268c:	53                   	push   rbx
  40268d:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  402691:	48 81 ec 08 02 00 00 	sub    rsp,0x208
  402698:	48 89 bc 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],rdi
  40269f:	00 
  4026a0:	45 85 c0             	test   r8d,r8d
  4026a3:	0f 8e ac 0e 00 00    	jle    403555 <hwio_s1+0xed5>
  4026a9:	48 89 d0             	mov    rax,rdx
  4026ac:	48 89 94 24 58 01 00 	mov    QWORD PTR [rsp+0x158],rdx
  4026b3:	00 
  4026b4:	49 63 d0             	movsxd rdx,r8d
  4026b7:	4c 8d 24 95 00 00 00 	lea    r12,[rdx*4+0x0]
  4026be:	00 
  4026bf:	4c 01 e0             	add    rax,r12
  4026c2:	48 89 84 24 50 01 00 	mov    QWORD PTR [rsp+0x150],rax
  4026c9:	00 
  4026ca:	4c 01 e0             	add    rax,r12
  4026cd:	48 89 84 24 48 01 00 	mov    QWORD PTR [rsp+0x148],rax
  4026d4:	00 
  4026d5:	4c 01 e0             	add    rax,r12
  4026d8:	48 89 84 24 40 01 00 	mov    QWORD PTR [rsp+0x140],rax
  4026df:	00 
  4026e0:	4c 01 e0             	add    rax,r12
  4026e3:	4c 63 e9             	movsxd r13,ecx
  4026e6:	48 89 84 24 38 01 00 	mov    QWORD PTR [rsp+0x138],rax
  4026ed:	00 
  4026ee:	4c 01 e0             	add    rax,r12
  4026f1:	4a 8d 1c ed 00 00 00 	lea    rbx,[r13*8+0x0]
  4026f8:	00 
  4026f9:	48 89 84 24 30 01 00 	mov    QWORD PTR [rsp+0x130],rax
  402700:	00 
  402701:	48 89 d0             	mov    rax,rdx
  402704:	48 0f af c3          	imul   rax,rbx
  402708:	4b 8d 7c 2d 00       	lea    rdi,[r13+r13*1+0x0]
  40270d:	4e 8d 0c 2f          	lea    r9,[rdi+r13*1]
  402711:	48 8d 04 86          	lea    rax,[rsi+rax*4]
  402715:	48 89 84 24 08 01 00 	mov    QWORD PTR [rsp+0x108],rax
  40271c:	00 
  40271d:	48 89 d0             	mov    rax,rdx
  402720:	49 0f af c5          	imul   rax,r13
  402724:	4f 8d 3c 09          	lea    r15,[r9+r9*1]
  402728:	89 8c 24 7c 01 00 00 	mov    DWORD PTR [rsp+0x17c],ecx
  40272f:	48 6b c0 1c          	imul   rax,rax,0x1c
  402733:	4a 8d 0c ad 00 00 00 	lea    rcx,[r13*4+0x0]
  40273a:	00 
  40273b:	4c 89 bc 24 e0 00 00 	mov    QWORD PTR [rsp+0xe0],r15
  402742:	00 
  402743:	48 01 f0             	add    rax,rsi
  402746:	48 89 84 24 10 01 00 	mov    QWORD PTR [rsp+0x110],rax
  40274d:	00 
  40274e:	4c 89 f8             	mov    rax,r15
  402751:	48 0f af c2          	imul   rax,rdx
  402755:	4e 8d 34 29          	lea    r14,[rcx+r13*1]
  402759:	48 89 8c 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],rcx
  402760:	00 
  402761:	4c 8d 3c 86          	lea    r15,[rsi+rax*4]
  402765:	4c 89 bc 24 20 01 00 	mov    QWORD PTR [rsp+0x120],r15
  40276c:	00 
  40276d:	49 89 d7             	mov    r15,rdx
  402770:	4d 0f af fe          	imul   r15,r14
  402774:	48 0f af ca          	imul   rcx,rdx
  402778:	4c 63 55 10          	movsxd r10,DWORD PTR [rbp+0x10]
  40277c:	4e 8d 3c be          	lea    r15,[rsi+r15*4]
  402780:	4c 89 bc 24 00 01 00 	mov    QWORD PTR [rsp+0x100],r15
  402787:	00 
  402788:	4c 8d 3c 8e          	lea    r15,[rsi+rcx*4]
  40278c:	4c 89 bc 24 f8 00 00 	mov    QWORD PTR [rsp+0xf8],r15
  402793:	00 
  402794:	49 89 d7             	mov    r15,rdx
  402797:	48 0f af d7          	imul   rdx,rdi
  40279b:	4d 0f af f9          	imul   r15,r9
  40279f:	41 8d 40 ff          	lea    eax,[r8-0x1]
  4027a3:	c1 e8 04             	shr    eax,0x4
  4027a6:	4f 8d 1c 12          	lea    r11,[r10+r10*1]
  4027aa:	48 8d 14 96          	lea    rdx,[rsi+rdx*4]
  4027ae:	48 c1 e0 06          	shl    rax,0x6
  4027b2:	4e 8d 3c be          	lea    r15,[rsi+r15*4]
  4027b6:	48 89 94 24 18 01 00 	mov    QWORD PTR [rsp+0x118],rdx
  4027bd:	00 
  4027be:	48 89 b4 24 68 01 00 	mov    QWORD PTR [rsp+0x168],rsi
  4027c5:	00 
  4027c6:	48 8d 14 0e          	lea    rdx,[rsi+rcx*1]
  4027ca:	48 8d 74 06 40       	lea    rsi,[rsi+rax*1+0x40]
  4027cf:	49 8d 43 03          	lea    rax,[r11+0x3]
  4027d3:	48 89 74 24 a0       	mov    QWORD PTR [rsp-0x60],rsi
  4027d8:	48 89 c6             	mov    rsi,rax
  4027db:	49 8d 43 02          	lea    rax,[r11+0x2]
  4027df:	48 89 94 24 e8 00 00 	mov    QWORD PTR [rsp+0xe8],rdx
  4027e6:	00 
  4027e7:	48 89 c2             	mov    rdx,rax
  4027ea:	49 8d 43 04          	lea    rax,[r11+0x4]
  4027ee:	4c 89 bc 24 f0 00 00 	mov    QWORD PTR [rsp+0xf0],r15
  4027f5:	00 
  4027f6:	49 89 c7             	mov    r15,rax
  4027f9:	49 0f af f5          	imul   rsi,r13
  4027fd:	4d 0f af fd          	imul   r15,r13
  402801:	49 0f af d5          	imul   rdx,r13
  402805:	48 89 74 24 a8       	mov    QWORD PTR [rsp-0x58],rsi
  40280a:	4c 89 7c 24 b0       	mov    QWORD PTR [rsp-0x50],r15
  40280f:	4c 8d 3c 3e          	lea    r15,[rsi+rdi*1]
  402813:	4c 89 f9             	mov    rcx,r15
  402816:	48 2b 8c 24 c8 00 00 	sub    rcx,QWORD PTR [rsp+0xc8]
  40281d:	00 
  40281e:	4a 8d 34 cd 00 00 00 	lea    rsi,[r9*8+0x0]
  402825:	00 
  402826:	8b 84 24 7c 01 00 00 	mov    eax,DWORD PTR [rsp+0x17c]
  40282d:	48 89 b4 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],rsi
  402834:	00 
  402835:	48 89 ce             	mov    rsi,rcx
  402838:	48 8b 8c 24 c0 00 00 	mov    rcx,QWORD PTR [rsp+0xc0]
  40283f:	00 
  402840:	ff c8                	dec    eax
  402842:	48 89 54 24 18       	mov    QWORD PTR [rsp+0x18],rdx
  402847:	48 8d 51 04          	lea    rdx,[rcx+0x4]
  40284b:	48 89 c1             	mov    rcx,rax
  40284e:	48 89 f0             	mov    rax,rsi
  402851:	48 01 c8             	add    rax,rcx
  402854:	48 8d 04 82          	lea    rax,[rdx+rax*4]
  402858:	48 89 44 24 c0       	mov    QWORD PTR [rsp-0x40],rax
  40285d:	48 89 f0             	mov    rax,rsi
  402860:	4c 29 e8             	sub    rax,r13
  402863:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
  40286a:	00 
  40286b:	48 8d 04 08          	lea    rax,[rax+rcx*1]
  40286f:	48 89 b4 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],rsi
  402876:	00 
  402877:	48 8d 34 82          	lea    rsi,[rdx+rax*4]
  40287b:	49 8d 42 03          	lea    rax,[r10+0x3]
  40287f:	49 0f af c5          	imul   rax,r13
  402883:	4c 89 7c 24 b8       	mov    QWORD PTR [rsp-0x48],r15
  402888:	48 89 74 24 c8       	mov    QWORD PTR [rsp-0x38],rsi
  40288d:	48 89 44 24 d0       	mov    QWORD PTR [rsp-0x30],rax
  402892:	4c 29 e8             	sub    rax,r13
  402895:	48 8d 34 38          	lea    rsi,[rax+rdi*1]
  402899:	48 89 74 24 e0       	mov    QWORD PTR [rsp-0x20],rsi
  40289e:	4c 01 ee             	add    rsi,r13
  4028a1:	48 89 74 24 20       	mov    QWORD PTR [rsp+0x20],rsi
  4028a6:	4c 29 ce             	sub    rsi,r9
  4028a9:	48 89 44 24 d8       	mov    QWORD PTR [rsp-0x28],rax
  4028ae:	48 8d 04 0e          	lea    rax,[rsi+rcx*1]
  4028b2:	48 8d 04 82          	lea    rax,[rdx+rax*4]
  4028b6:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  4028bb:	48 89 f0             	mov    rax,rsi
  4028be:	4c 29 e8             	sub    rax,r13
  4028c1:	48 89 84 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],rax
  4028c8:	00 
  4028c9:	48 01 c8             	add    rax,rcx
  4028cc:	48 8d 04 82          	lea    rax,[rdx+rax*4]
  4028d0:	48 89 44 24 f0       	mov    QWORD PTR [rsp-0x10],rax
  4028d5:	48 8b 84 24 d0 00 00 	mov    rax,QWORD PTR [rsp+0xd0]
  4028dc:	00 
  4028dd:	4c 29 e8             	sub    rax,r13
  4028e0:	48 89 84 24 90 00 00 	mov    QWORD PTR [rsp+0x90],rax
  4028e7:	00 
  4028e8:	48 01 c8             	add    rax,rcx
  4028eb:	48 8d 04 82          	lea    rax,[rdx+rax*4]
  4028ef:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  4028f4:	48 8d 04 39          	lea    rax,[rcx+rdi*1]
  4028f8:	48 8d 3c 82          	lea    rdi,[rdx+rax*4]
  4028fc:	4a 8d 04 29          	lea    rax,[rcx+r13*1]
  402900:	48 89 3c 24          	mov    QWORD PTR [rsp],rdi
  402904:	48 8d 3c 82          	lea    rdi,[rdx+rax*4]
  402908:	43 8d 04 40          	lea    eax,[r8+r8*2]
  40290c:	01 c0                	add    eax,eax
  40290e:	48 89 7c 24 08       	mov    QWORD PTR [rsp+0x8],rdi
  402913:	48 98                	cdqe   
  402915:	48 8d 3c 8a          	lea    rdi,[rdx+rcx*4]
  402919:	48 89 7c 24 10       	mov    QWORD PTR [rsp+0x10],rdi
  40291e:	48 8d 3c 85 00 00 00 	lea    rdi,[rax*4+0x0]
  402925:	00 
  402926:	48 8b 84 24 c0 00 00 	mov    rax,QWORD PTR [rsp+0xc0]
  40292d:	00 
  40292e:	4c 8b 84 24 c8 00 00 	mov    r8,QWORD PTR [rsp+0xc8]
  402935:	00 
  402936:	48 89 bc 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],rdi
  40293d:	00 
  40293e:	48 89 c7             	mov    rdi,rax
  402941:	4c 01 c7             	add    rdi,r8
  402944:	48 89 bc 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rdi
  40294b:	00 
  40294c:	48 89 df             	mov    rdi,rbx
  40294f:	4a 8d 14 95 00 00 00 	lea    rdx,[r10*4+0x0]
  402956:	00 
  402957:	48 01 c7             	add    rdi,rax
  40295a:	48 89 bc 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rdi
  402961:	00 
  402962:	48 89 d7             	mov    rdi,rdx
  402965:	49 0f af fd          	imul   rdi,r13
  402969:	48 89 c3             	mov    rbx,rax
  40296c:	48 8b 8c 24 a8 00 00 	mov    rcx,QWORD PTR [rsp+0xa8]
  402973:	00 
  402974:	48 01 c7             	add    rdi,rax
  402977:	48 8d 42 04          	lea    rax,[rdx+0x4]
  40297b:	49 0f af c5          	imul   rax,r13
  40297f:	48 89 bc 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rdi
  402986:	00 
  402987:	48 8b bc 24 d0 00 00 	mov    rdi,QWORD PTR [rsp+0xd0]
  40298e:	00 
  40298f:	48 01 d8             	add    rax,rbx
  402992:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  402997:	48 8d 42 08          	lea    rax,[rdx+0x8]
  40299b:	49 0f af c5          	imul   rax,r13
  40299f:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
  4029a4:	4d 0f af d5          	imul   r10,r13
  4029a8:	48 01 d8             	add    rax,rbx
  4029ab:	48 89 44 24 68       	mov    QWORD PTR [rsp+0x68],rax
  4029b0:	49 8d 43 06          	lea    rax,[r11+0x6]
  4029b4:	49 0f af c5          	imul   rax,r13
  4029b8:	4c 01 f7             	add    rdi,r14
  4029bb:	48 89 bc 24 28 01 00 	mov    QWORD PTR [rsp+0x128],rdi
  4029c2:	00 
  4029c3:	48 89 44 24 58       	mov    QWORD PTR [rsp+0x58],rax
  4029c8:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  4029cf:	00 
  4029d0:	4c 01 ef             	add    rdi,r13
  4029d3:	48 01 c8             	add    rax,rcx
  4029d6:	48 89 44 24 48       	mov    QWORD PTR [rsp+0x48],rax
  4029db:	48 8d 04 93          	lea    rax,[rbx+rdx*4]
  4029df:	48 89 44 24 40       	mov    QWORD PTR [rsp+0x40],rax
  4029e4:	4c 89 c8             	mov    rax,r9
  4029e7:	48 89 7c 24 70       	mov    QWORD PTR [rsp+0x70],rdi
  4029ec:	48 2b 44 24 20       	sub    rax,QWORD PTR [rsp+0x20]
  4029f1:	4a 8d 3c d3          	lea    rdi,[rbx+r10*8]
  4029f5:	48 89 7c 24 60       	mov    QWORD PTR [rsp+0x60],rdi
  4029fa:	4c 01 e8             	add    rax,r13
  4029fd:	48 8d 3c 8b          	lea    rdi,[rbx+rcx*4]
  402a01:	48 89 7c 24 50       	mov    QWORD PTR [rsp+0x50],rdi
  402a06:	48 89 44 24 98       	mov    QWORD PTR [rsp-0x68],rax
  402a0b:	48 01 f0             	add    rax,rsi
  402a0e:	4d 29 f8             	sub    r8,r15
  402a11:	48 c1 e0 02          	shl    rax,0x2
  402a15:	48 89 44 24 38       	mov    QWORD PTR [rsp+0x38],rax
  402a1a:	4b 8d 04 28          	lea    rax,[r8+r13*1]
  402a1e:	48 01 c8             	add    rax,rcx
  402a21:	48 c1 e0 02          	shl    rax,0x2
  402a25:	4c 89 44 24 30       	mov    QWORD PTR [rsp+0x30],r8
  402a2a:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
  402a2f:	4d 89 ef             	mov    r15,r13
  402a32:	48 8b 44 24 10       	mov    rax,QWORD PTR [rsp+0x10]
  402a37:	31 f6                	xor    esi,esi
  402a39:	48 89 84 24 b8 01 00 	mov    QWORD PTR [rsp+0x1b8],rax
  402a40:	00 
  402a41:	48 8b 44 24 08       	mov    rax,QWORD PTR [rsp+0x8]
  402a46:	31 c9                	xor    ecx,ecx
  402a48:	48 89 84 24 b0 01 00 	mov    QWORD PTR [rsp+0x1b0],rax
  402a4f:	00 
  402a50:	48 8b 04 24          	mov    rax,QWORD PTR [rsp]
  402a54:	48 89 84 24 a8 01 00 	mov    QWORD PTR [rsp+0x1a8],rax
  402a5b:	00 
  402a5c:	48 8b 44 24 f8       	mov    rax,QWORD PTR [rsp-0x8]
  402a61:	48 89 84 24 a0 01 00 	mov    QWORD PTR [rsp+0x1a0],rax
  402a68:	00 
  402a69:	48 8b 44 24 f0       	mov    rax,QWORD PTR [rsp-0x10]
  402a6e:	48 89 84 24 98 01 00 	mov    QWORD PTR [rsp+0x198],rax
  402a75:	00 
  402a76:	48 8b 44 24 e8       	mov    rax,QWORD PTR [rsp-0x18]
  402a7b:	48 89 84 24 90 01 00 	mov    QWORD PTR [rsp+0x190],rax
  402a82:	00 
  402a83:	48 8b 44 24 20       	mov    rax,QWORD PTR [rsp+0x20]
  402a88:	48 89 84 24 f8 01 00 	mov    QWORD PTR [rsp+0x1f8],rax
  402a8f:	00 
  402a90:	48 8b 44 24 e0       	mov    rax,QWORD PTR [rsp-0x20]
  402a95:	48 89 84 24 f0 01 00 	mov    QWORD PTR [rsp+0x1f0],rax
  402a9c:	00 
  402a9d:	48 8b 44 24 d8       	mov    rax,QWORD PTR [rsp-0x28]
  402aa2:	48 89 84 24 e8 01 00 	mov    QWORD PTR [rsp+0x1e8],rax
  402aa9:	00 
  402aaa:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  402aaf:	48 89 84 24 e0 01 00 	mov    QWORD PTR [rsp+0x1e0],rax
  402ab6:	00 
  402ab7:	48 8b 44 24 c8       	mov    rax,QWORD PTR [rsp-0x38]
  402abc:	48 89 84 24 88 01 00 	mov    QWORD PTR [rsp+0x188],rax
  402ac3:	00 
  402ac4:	48 8b 44 24 c0       	mov    rax,QWORD PTR [rsp-0x40]
  402ac9:	48 89 84 24 80 01 00 	mov    QWORD PTR [rsp+0x180],rax
  402ad0:	00 
  402ad1:	48 8b 44 24 b8       	mov    rax,QWORD PTR [rsp-0x48]
  402ad6:	48 89 84 24 d8 01 00 	mov    QWORD PTR [rsp+0x1d8],rax
  402add:	00 
  402ade:	48 8b 44 24 b0       	mov    rax,QWORD PTR [rsp-0x50]
  402ae3:	48 89 84 24 d0 01 00 	mov    QWORD PTR [rsp+0x1d0],rax
  402aea:	00 
  402aeb:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
  402af0:	48 89 84 24 c8 01 00 	mov    QWORD PTR [rsp+0x1c8],rax
  402af7:	00 
  402af8:	48 8b 44 24 a8       	mov    rax,QWORD PTR [rsp-0x58]
  402afd:	48 89 84 24 c0 01 00 	mov    QWORD PTR [rsp+0x1c0],rax
  402b04:	00 
  402b05:	48 c7 84 24 00 02 00 	mov    QWORD PTR [rsp+0x200],0x0
  402b0c:	00 00 00 00 00 
  402b11:	48 8b 44 24 98       	mov    rax,QWORD PTR [rsp-0x68]
  402b16:	c7 84 24 78 01 00 00 	mov    DWORD PTR [rsp+0x178],0x4
  402b1d:	04 00 00 00 
  402b21:	48 03 84 24 28 01 00 	add    rax,QWORD PTR [rsp+0x128]
  402b28:	00 
  402b29:	48 c1 e0 02          	shl    rax,0x2
  402b2d:	48 89 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],rax
  402b34:	00 
  402b35:	8b 84 24 7c 01 00 00 	mov    eax,DWORD PTR [rsp+0x17c]
  402b3c:	85 c0                	test   eax,eax
  402b3e:	0f 8e 20 0a 00 00    	jle    403564 <hwio_s1+0xee4>
  402b44:	4e 8d 14 79          	lea    r10,[rcx+r15*2]
  402b48:	4f 8d 0c 3a          	lea    r9,[r10+r15*1]
  402b4c:	4f 8d 04 39          	lea    r8,[r9+r15*1]
  402b50:	4b 8d 14 38          	lea    rdx,[r8+r15*1]
  402b54:	48 89 94 24 70 01 00 	mov    QWORD PTR [rsp+0x170],rdx
  402b5b:	00 
  402b5c:	48 8b 84 24 c0 00 00 	mov    rax,QWORD PTR [rsp+0xc0]
  402b63:	00 
  402b64:	48 29 ca             	sub    rdx,rcx
  402b67:	4d 89 d6             	mov    r14,r10
  402b6a:	4d 89 cd             	mov    r13,r9
  402b6d:	4c 89 c3             	mov    rbx,r8
  402b70:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  402b74:	49 89 d3             	mov    r11,rdx
  402b77:	49 29 ce             	sub    r14,rcx
  402b7a:	49 29 cd             	sub    r13,rcx
  402b7d:	48 29 cb             	sub    rbx,rcx
  402b80:	48 89 b4 24 60 01 00 	mov    QWORD PTR [rsp+0x160],rsi
  402b87:	00 
  402b88:	48 8b 94 24 68 01 00 	mov    rdx,QWORD PTR [rsp+0x168]
  402b8f:	00 
  402b90:	48 8b b4 24 b8 01 00 	mov    rsi,QWORD PTR [rsp+0x1b8]
  402b97:	00 
  402b98:	48 03 84 24 00 02 00 	add    rax,QWORD PTR [rsp+0x200]
  402b9f:	00 
  402ba0:	4a 8d 3c bd 00 00 00 	lea    rdi,[r15*4+0x0]
  402ba7:	00 
  402ba8:	49 c1 e6 02          	shl    r14,0x2
  402bac:	49 c1 e5 02          	shl    r13,0x2
  402bb0:	48 c1 e3 02          	shl    rbx,0x2
  402bb4:	49 c1 e3 02          	shl    r11,0x2
  402bb8:	c5 fc 28 c8          	vmovaps ymm1,ymm0
  402bbc:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  402bc0:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  402bc4:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  402bc8:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  402bcc:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  402bd0:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  402bd4:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  402bd8:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  402bdc:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  402be0:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  402be4:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  402be8:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  402bec:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  402bf1:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  402bf6:	4c 01 e2             	add    rdx,r12
  402bf9:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  402bfe:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  402c03:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  402c09:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  402c0e:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  402c13:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  402c19:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  402c1e:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  402c23:	c4 42 7d 18 74 05 00 	vbroadcastss ymm14,DWORD PTR [r13+rax*1+0x0]
  402c2a:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  402c2f:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  402c34:	c4 62 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [rbx+rax*1]
  402c3a:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  402c3f:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  402c44:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  402c4a:	48 83 c0 04          	add    rax,0x4
  402c4e:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  402c53:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  402c58:	48 39 c6             	cmp    rsi,rax
  402c5b:	75 8b                	jne    402be8 <hwio_s1+0x568>
  402c5d:	48 8b bc 24 70 01 00 	mov    rdi,QWORD PTR [rsp+0x170]
  402c64:	00 
  402c65:	48 8b 84 24 00 02 00 	mov    rax,QWORD PTR [rsp+0x200]
  402c6c:	00 
  402c6d:	4a 8d 1c 3f          	lea    rbx,[rdi+r15*1]
  402c71:	49 29 ca             	sub    r10,rcx
  402c74:	49 29 c9             	sub    r9,rcx
  402c77:	49 29 c8             	sub    r8,rcx
  402c7a:	48 29 cf             	sub    rdi,rcx
  402c7d:	48 8b b4 24 60 01 00 	mov    rsi,QWORD PTR [rsp+0x160]
  402c84:	00 
  402c85:	48 8b 94 24 e8 00 00 	mov    rdx,QWORD PTR [rsp+0xe8]
  402c8c:	00 
  402c8d:	4c 8b ac 24 b0 01 00 	mov    r13,QWORD PTR [rsp+0x1b0]
  402c94:	00 
  402c95:	48 03 84 24 a0 00 00 	add    rax,QWORD PTR [rsp+0xa0]
  402c9c:	00 
  402c9d:	4e 8d 1c bd 00 00 00 	lea    r11,[r15*4+0x0]
  402ca4:	00 
  402ca5:	49 c1 e2 02          	shl    r10,0x2
  402ca9:	49 c1 e1 02          	shl    r9,0x2
  402cad:	49 c1 e0 02          	shl    r8,0x2
  402cb1:	48 c1 e7 02          	shl    rdi,0x2
  402cb5:	0f 1f 00             	nop    DWORD PTR [rax]
  402cb8:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  402cbc:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  402cc1:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  402cc6:	4c 01 e2             	add    rdx,r12
  402cc9:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  402cce:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  402cd3:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  402cd9:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  402cde:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  402ce3:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  402ce9:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  402cee:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  402cf3:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  402cf9:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  402cfe:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  402d03:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  402d09:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  402d0e:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  402d13:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  402d19:	48 83 c0 04          	add    rax,0x4
  402d1d:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  402d22:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  402d27:	49 39 c5             	cmp    r13,rax
  402d2a:	75 8c                	jne    402cb8 <hwio_s1+0x638>
  402d2c:	48 8b bc 24 c8 00 00 	mov    rdi,QWORD PTR [rsp+0xc8]
  402d33:	00 
  402d34:	49 89 d8             	mov    r8,rbx
  402d37:	49 29 f8             	sub    r8,rdi
  402d3a:	4d 01 f8             	add    r8,r15
  402d3d:	4f 8d 14 07          	lea    r10,[r15+r8*1]
  402d41:	4f 8d 0c 17          	lea    r9,[r15+r10*1]
  402d45:	48 29 df             	sub    rdi,rbx
  402d48:	4b 8d 14 0f          	lea    rdx,[r15+r9*1]
  402d4c:	4c 8d 1c 17          	lea    r11,[rdi+rdx*1]
  402d50:	4c 01 fa             	add    rdx,r15
  402d53:	48 01 fa             	add    rdx,rdi
  402d56:	48 8b 84 24 00 02 00 	mov    rax,QWORD PTR [rsp+0x200]
  402d5d:	00 
  402d5e:	49 01 f8             	add    r8,rdi
  402d61:	49 01 fa             	add    r10,rdi
  402d64:	49 01 f9             	add    r9,rdi
  402d67:	48 8b 9c 24 a8 01 00 	mov    rbx,QWORD PTR [rsp+0x1a8]
  402d6e:	00 
  402d6f:	48 8d 3c 95 00 00 00 	lea    rdi,[rdx*4+0x0]
  402d76:	00 
  402d77:	48 8b 94 24 18 01 00 	mov    rdx,QWORD PTR [rsp+0x118]
  402d7e:	00 
  402d7f:	48 03 84 24 98 00 00 	add    rax,QWORD PTR [rsp+0x98]
  402d86:	00 
  402d87:	49 c1 e0 02          	shl    r8,0x2
  402d8b:	49 c1 e2 02          	shl    r10,0x2
  402d8f:	49 c1 e1 02          	shl    r9,0x2
  402d93:	49 c1 e3 02          	shl    r11,0x2
  402d97:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  402d9e:	00 00 
  402da0:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  402da4:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  402da9:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  402dae:	4c 01 e2             	add    rdx,r12
  402db1:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  402db6:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  402dbb:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  402dc1:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  402dc6:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  402dcb:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  402dd1:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  402dd6:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  402ddb:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  402de1:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  402de6:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  402deb:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  402df1:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  402df6:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  402dfb:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  402e01:	48 83 c0 04          	add    rax,0x4
  402e05:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  402e0a:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  402e0f:	48 39 c3             	cmp    rbx,rax
  402e12:	75 8c                	jne    402da0 <hwio_s1+0x720>
  402e14:	48 8b 84 24 90 00 00 	mov    rax,QWORD PTR [rsp+0x90]
  402e1b:	00 
  402e1c:	4c 8b 94 24 e8 01 00 	mov    r10,QWORD PTR [rsp+0x1e8]
  402e23:	00 
  402e24:	48 8d 14 01          	lea    rdx,[rcx+rax*1]
  402e28:	48 8b 84 24 d0 00 00 	mov    rax,QWORD PTR [rsp+0xd0]
  402e2f:	00 
  402e30:	4c 8b 8c 24 e0 01 00 	mov    r9,QWORD PTR [rsp+0x1e0]
  402e37:	00 
  402e38:	4c 8b 84 24 f0 01 00 	mov    r8,QWORD PTR [rsp+0x1f0]
  402e3f:	00 
  402e40:	48 8b bc 24 f8 01 00 	mov    rdi,QWORD PTR [rsp+0x1f8]
  402e47:	00 
  402e48:	4c 8d 1c 01          	lea    r11,[rcx+rax*1]
  402e4c:	48 8b 84 24 00 02 00 	mov    rax,QWORD PTR [rsp+0x200]
  402e53:	00 
  402e54:	49 29 d2             	sub    r10,rdx
  402e57:	49 29 d1             	sub    r9,rdx
  402e5a:	49 29 d0             	sub    r8,rdx
  402e5d:	48 29 d7             	sub    rdi,rdx
  402e60:	48 8b 9c 24 a0 01 00 	mov    rbx,QWORD PTR [rsp+0x1a0]
  402e67:	00 
  402e68:	48 8b 94 24 f0 00 00 	mov    rdx,QWORD PTR [rsp+0xf0]
  402e6f:	00 
  402e70:	4c 8b 6c 24 38       	mov    r13,QWORD PTR [rsp+0x38]
  402e75:	48 03 84 24 88 00 00 	add    rax,QWORD PTR [rsp+0x88]
  402e7c:	00 
  402e7d:	49 c1 e2 02          	shl    r10,0x2
  402e81:	49 c1 e1 02          	shl    r9,0x2
  402e85:	49 c1 e0 02          	shl    r8,0x2
  402e89:	48 c1 e7 02          	shl    rdi,0x2
  402e8d:	0f 1f 00             	nop    DWORD PTR [rax]
  402e90:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  402e94:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  402e99:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  402e9e:	4c 01 e2             	add    rdx,r12
  402ea1:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  402ea6:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  402eab:	c4 42 7d 18 74 05 00 	vbroadcastss ymm14,DWORD PTR [r13+rax*1+0x0]
  402eb2:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  402eb7:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  402ebc:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  402ec2:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  402ec7:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  402ecc:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  402ed2:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  402ed7:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  402edc:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  402ee2:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  402ee7:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  402eec:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  402ef2:	48 83 c0 04          	add    rax,0x4
  402ef6:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  402efb:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  402f00:	48 39 c3             	cmp    rbx,rax
  402f03:	75 8b                	jne    402e90 <hwio_s1+0x810>
  402f05:	48 8b 84 24 28 01 00 	mov    rax,QWORD PTR [rsp+0x128]
  402f0c:	00 
  402f0d:	4c 8b 8c 24 e8 01 00 	mov    r9,QWORD PTR [rsp+0x1e8]
  402f14:	00 
  402f15:	4c 8b 84 24 e0 01 00 	mov    r8,QWORD PTR [rsp+0x1e0]
  402f1c:	00 
  402f1d:	48 8b bc 24 f0 01 00 	mov    rdi,QWORD PTR [rsp+0x1f0]
  402f24:	00 
  402f25:	4c 8b 94 24 f8 01 00 	mov    r10,QWORD PTR [rsp+0x1f8]
  402f2c:	00 
  402f2d:	48 8d 1c 08          	lea    rbx,[rax+rcx*1]
  402f31:	48 8b 84 24 00 02 00 	mov    rax,QWORD PTR [rsp+0x200]
  402f38:	00 
  402f39:	4d 29 d9             	sub    r9,r11
  402f3c:	4d 29 d8             	sub    r8,r11
  402f3f:	4c 29 df             	sub    rdi,r11
  402f42:	4d 29 da             	sub    r10,r11
  402f45:	48 8b 94 24 f8 00 00 	mov    rdx,QWORD PTR [rsp+0xf8]
  402f4c:	00 
  402f4d:	4c 8b 9c 24 98 01 00 	mov    r11,QWORD PTR [rsp+0x198]
  402f54:	00 
  402f55:	4c 8b ac 24 b0 00 00 	mov    r13,QWORD PTR [rsp+0xb0]
  402f5c:	00 
  402f5d:	48 03 44 24 78       	add    rax,QWORD PTR [rsp+0x78]
  402f62:	49 c1 e1 02          	shl    r9,0x2
  402f66:	49 c1 e0 02          	shl    r8,0x2
  402f6a:	48 c1 e7 02          	shl    rdi,0x2
  402f6e:	49 c1 e2 02          	shl    r10,0x2
  402f72:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  402f78:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  402f7c:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  402f81:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  402f86:	4c 01 e2             	add    rdx,r12
  402f89:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  402f8e:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  402f93:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  402f99:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  402f9e:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  402fa3:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  402fa9:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  402fae:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  402fb3:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  402fb9:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  402fbe:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  402fc3:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  402fc9:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  402fce:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  402fd3:	c4 42 7d 18 74 05 00 	vbroadcastss ymm14,DWORD PTR [r13+rax*1+0x0]
  402fda:	48 83 c0 04          	add    rax,0x4
  402fde:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  402fe3:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  402fe8:	49 39 c3             	cmp    r11,rax
  402feb:	75 8b                	jne    402f78 <hwio_s1+0x8f8>
  402fed:	48 8b 94 24 e8 01 00 	mov    rdx,QWORD PTR [rsp+0x1e8]
  402ff4:	00 
  402ff5:	4c 8b 9c 24 e0 01 00 	mov    r11,QWORD PTR [rsp+0x1e0]
  402ffc:	00 
  402ffd:	48 29 d3             	sub    rbx,rdx
  403000:	49 89 d8             	mov    r8,rbx
  403003:	48 8b 5c 24 70       	mov    rbx,QWORD PTR [rsp+0x70]
  403008:	4c 8b 94 24 f0 01 00 	mov    r10,QWORD PTR [rsp+0x1f0]
  40300f:	00 
  403010:	4c 8b 8c 24 f8 01 00 	mov    r9,QWORD PTR [rsp+0x1f8]
  403017:	00 
  403018:	48 8d 3c 19          	lea    rdi,[rcx+rbx*1]
  40301c:	48 8b 84 24 00 02 00 	mov    rax,QWORD PTR [rsp+0x200]
  403023:	00 
  403024:	49 29 d3             	sub    r11,rdx
  403027:	49 29 d2             	sub    r10,rdx
  40302a:	49 29 d1             	sub    r9,rdx
  40302d:	48 29 d7             	sub    rdi,rdx
  403030:	48 8b 9c 24 90 01 00 	mov    rbx,QWORD PTR [rsp+0x190]
  403037:	00 
  403038:	48 8b 94 24 00 01 00 	mov    rdx,QWORD PTR [rsp+0x100]
  40303f:	00 
  403040:	48 03 44 24 68       	add    rax,QWORD PTR [rsp+0x68]
  403045:	49 c1 e3 02          	shl    r11,0x2
  403049:	49 c1 e2 02          	shl    r10,0x2
  40304d:	49 c1 e1 02          	shl    r9,0x2
  403051:	49 c1 e0 02          	shl    r8,0x2
  403055:	48 c1 e7 02          	shl    rdi,0x2
  403059:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  403060:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  403064:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  403069:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  40306e:	4c 01 e2             	add    rdx,r12
  403071:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  403076:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  40307b:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  403081:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  403086:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  40308b:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  403091:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  403096:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  40309b:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  4030a1:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  4030a6:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  4030ab:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  4030b1:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  4030b6:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  4030bb:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  4030c1:	48 83 c0 04          	add    rax,0x4
  4030c5:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  4030ca:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  4030cf:	48 39 c3             	cmp    rbx,rax
  4030d2:	75 8c                	jne    403060 <hwio_s1+0x9e0>
  4030d4:	48 8b 84 24 80 00 00 	mov    rax,QWORD PTR [rsp+0x80]
  4030db:	00 
  4030dc:	4c 8b 9c 24 c8 01 00 	mov    r11,QWORD PTR [rsp+0x1c8]
  4030e3:	00 
  4030e4:	48 8d 14 01          	lea    rdx,[rcx+rax*1]
  4030e8:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  4030ef:	00 
  4030f0:	4c 8b 94 24 c0 01 00 	mov    r10,QWORD PTR [rsp+0x1c0]
  4030f7:	00 
  4030f8:	4c 8b 8c 24 d0 01 00 	mov    r9,QWORD PTR [rsp+0x1d0]
  4030ff:	00 
  403100:	4c 8b 84 24 d8 01 00 	mov    r8,QWORD PTR [rsp+0x1d8]
  403107:	00 
  403108:	48 8d 3c 01          	lea    rdi,[rcx+rax*1]
  40310c:	48 8b 84 24 00 02 00 	mov    rax,QWORD PTR [rsp+0x200]
  403113:	00 
  403114:	49 29 d3             	sub    r11,rdx
  403117:	49 29 d2             	sub    r10,rdx
  40311a:	49 29 d1             	sub    r9,rdx
  40311d:	49 29 d0             	sub    r8,rdx
  403120:	48 8b 9c 24 88 01 00 	mov    rbx,QWORD PTR [rsp+0x188]
  403127:	00 
  403128:	48 8b 94 24 20 01 00 	mov    rdx,QWORD PTR [rsp+0x120]
  40312f:	00 
  403130:	4c 8b 6c 24 28       	mov    r13,QWORD PTR [rsp+0x28]
  403135:	48 03 44 24 60       	add    rax,QWORD PTR [rsp+0x60]
  40313a:	49 c1 e3 02          	shl    r11,0x2
  40313e:	49 c1 e2 02          	shl    r10,0x2
  403142:	49 c1 e1 02          	shl    r9,0x2
  403146:	49 c1 e0 02          	shl    r8,0x2
  40314a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  403150:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  403154:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  403159:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  40315e:	4c 01 e2             	add    rdx,r12
  403161:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  403166:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  40316b:	c4 42 7d 18 74 05 00 	vbroadcastss ymm14,DWORD PTR [r13+rax*1+0x0]
  403172:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  403177:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  40317c:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  403182:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  403187:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  40318c:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  403192:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  403197:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  40319c:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  4031a2:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  4031a7:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  4031ac:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  4031b2:	48 83 c0 04          	add    rax,0x4
  4031b6:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  4031bb:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  4031c0:	48 39 c3             	cmp    rbx,rax
  4031c3:	75 8b                	jne    403150 <hwio_s1+0xad0>
  4031c5:	4c 8b 9c 24 c8 01 00 	mov    r11,QWORD PTR [rsp+0x1c8]
  4031cc:	00 
  4031cd:	4c 8b 94 24 c0 01 00 	mov    r10,QWORD PTR [rsp+0x1c0]
  4031d4:	00 
  4031d5:	4c 8b 8c 24 d0 01 00 	mov    r9,QWORD PTR [rsp+0x1d0]
  4031dc:	00 
  4031dd:	4c 8b 84 24 d8 01 00 	mov    r8,QWORD PTR [rsp+0x1d8]
  4031e4:	00 
  4031e5:	48 8b 5c 24 58       	mov    rbx,QWORD PTR [rsp+0x58]
  4031ea:	49 29 fb             	sub    r11,rdi
  4031ed:	49 29 fa             	sub    r10,rdi
  4031f0:	49 29 f9             	sub    r9,rdi
  4031f3:	49 29 f8             	sub    r8,rdi
  4031f6:	48 8b 7c 24 30       	mov    rdi,QWORD PTR [rsp+0x30]
  4031fb:	48 8b 84 24 00 02 00 	mov    rax,QWORD PTR [rsp+0x200]
  403202:	00 
  403203:	48 01 df             	add    rdi,rbx
  403206:	4c 8d 2c 19          	lea    r13,[rcx+rbx*1]
  40320a:	48 8b 94 24 10 01 00 	mov    rdx,QWORD PTR [rsp+0x110]
  403211:	00 
  403212:	48 8b 9c 24 80 01 00 	mov    rbx,QWORD PTR [rsp+0x180]
  403219:	00 
  40321a:	48 03 44 24 50       	add    rax,QWORD PTR [rsp+0x50]
  40321f:	49 c1 e3 02          	shl    r11,0x2
  403223:	49 c1 e2 02          	shl    r10,0x2
  403227:	49 c1 e1 02          	shl    r9,0x2
  40322b:	49 c1 e0 02          	shl    r8,0x2
  40322f:	48 c1 e7 02          	shl    rdi,0x2
  403233:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  403238:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  40323c:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  403241:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  403246:	4c 01 e2             	add    rdx,r12
  403249:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  40324e:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  403253:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  403259:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  40325e:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  403263:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  403269:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  40326e:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  403273:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  403279:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  40327e:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  403283:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  403289:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  40328e:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  403293:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  403299:	48 83 c0 04          	add    rax,0x4
  40329d:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  4032a2:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  4032a7:	48 39 c3             	cmp    rbx,rax
  4032aa:	75 8c                	jne    403238 <hwio_s1+0xbb8>
  4032ac:	48 8b 54 24 48       	mov    rdx,QWORD PTR [rsp+0x48]
  4032b1:	48 8b bc 24 c8 01 00 	mov    rdi,QWORD PTR [rsp+0x1c8]
  4032b8:	00 
  4032b9:	48 8b 9c 24 c0 01 00 	mov    rbx,QWORD PTR [rsp+0x1c0]
  4032c0:	00 
  4032c1:	4c 8b 9c 24 d0 01 00 	mov    r11,QWORD PTR [rsp+0x1d0]
  4032c8:	00 
  4032c9:	4c 8b 94 24 d8 01 00 	mov    r10,QWORD PTR [rsp+0x1d8]
  4032d0:	00 
  4032d1:	4d 89 e9             	mov    r9,r13
  4032d4:	4c 8d 04 11          	lea    r8,[rcx+rdx*1]
  4032d8:	48 8b 84 24 00 02 00 	mov    rax,QWORD PTR [rsp+0x200]
  4032df:	00 
  4032e0:	48 29 fb             	sub    rbx,rdi
  4032e3:	49 29 fb             	sub    r11,rdi
  4032e6:	49 29 fa             	sub    r10,rdi
  4032e9:	49 29 f9             	sub    r9,rdi
  4032ec:	49 29 f8             	sub    r8,rdi
  4032ef:	48 8b 94 24 08 01 00 	mov    rdx,QWORD PTR [rsp+0x108]
  4032f6:	00 
  4032f7:	44 8b ac 24 7c 01 00 	mov    r13d,DWORD PTR [rsp+0x17c]
  4032fe:	00 
  4032ff:	48 03 44 24 40       	add    rax,QWORD PTR [rsp+0x40]
  403304:	48 c1 e3 02          	shl    rbx,0x2
  403308:	49 c1 e3 02          	shl    r11,0x2
  40330c:	49 c1 e2 02          	shl    r10,0x2
  403310:	49 c1 e1 02          	shl    r9,0x2
  403314:	49 c1 e0 02          	shl    r8,0x2
  403318:	31 ff                	xor    edi,edi
  40331a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  403320:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  403324:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  403329:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  40332e:	ff c7                	inc    edi
  403330:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  403335:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  40333a:	c4 62 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [rbx+rax*1]
  403340:	4c 01 e2             	add    rdx,r12
  403343:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  403348:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  40334d:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  403353:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  403358:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  40335d:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  403363:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  403368:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  40336d:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  403373:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  403378:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  40337d:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  403383:	48 83 c0 04          	add    rax,0x4
  403387:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  40338c:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  403391:	41 39 fd             	cmp    r13d,edi
  403394:	7f 8a                	jg     403320 <hwio_s1+0xca0>
  403396:	48 8b 84 24 58 01 00 	mov    rax,QWORD PTR [rsp+0x158]
  40339d:	00 
  40339e:	48 8b 9c 24 b8 00 00 	mov    rbx,QWORD PTR [rsp+0xb8]
  4033a5:	00 
  4033a6:	c5 7c 11 1c 30       	vmovups YMMWORD PTR [rax+rsi*1],ymm11
  4033ab:	c5 7c 11 54 30 20    	vmovups YMMWORD PTR [rax+rsi*1+0x20],ymm10
  4033b1:	48 8b 84 24 50 01 00 	mov    rax,QWORD PTR [rsp+0x150]
  4033b8:	00 
  4033b9:	48 01 9c 24 80 01 00 	add    QWORD PTR [rsp+0x180],rbx
  4033c0:	00 
  4033c1:	c5 7c 11 0c 30       	vmovups YMMWORD PTR [rax+rsi*1],ymm9
  4033c6:	c5 7c 11 44 30 20    	vmovups YMMWORD PTR [rax+rsi*1+0x20],ymm8
  4033cc:	48 8b 84 24 48 01 00 	mov    rax,QWORD PTR [rsp+0x148]
  4033d3:	00 
  4033d4:	48 01 9c 24 88 01 00 	add    QWORD PTR [rsp+0x188],rbx
  4033db:	00 
  4033dc:	c5 fc 11 3c 30       	vmovups YMMWORD PTR [rax+rsi*1],ymm7
  4033e1:	c5 fc 11 74 30 20    	vmovups YMMWORD PTR [rax+rsi*1+0x20],ymm6
  4033e7:	48 8b 84 24 40 01 00 	mov    rax,QWORD PTR [rsp+0x140]
  4033ee:	00 
  4033ef:	c5 fc 11 2c 30       	vmovups YMMWORD PTR [rax+rsi*1],ymm5
  4033f4:	c5 fc 11 64 30 20    	vmovups YMMWORD PTR [rax+rsi*1+0x20],ymm4
  4033fa:	48 8b 84 24 38 01 00 	mov    rax,QWORD PTR [rsp+0x138]
  403401:	00 
  403402:	c5 fc 11 1c 30       	vmovups YMMWORD PTR [rax+rsi*1],ymm3
  403407:	c5 fc 11 54 30 20    	vmovups YMMWORD PTR [rax+rsi*1+0x20],ymm2
  40340d:	48 8b 84 24 30 01 00 	mov    rax,QWORD PTR [rsp+0x130]
  403414:	00 
  403415:	c5 fc 11 0c 30       	vmovups YMMWORD PTR [rax+rsi*1],ymm1
  40341a:	c5 fc 11 44 30 20    	vmovups YMMWORD PTR [rax+rsi*1+0x20],ymm0
  403420:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  403427:	00 
  403428:	48 01 84 24 c0 01 00 	add    QWORD PTR [rsp+0x1c0],rax
  40342f:	00 
  403430:	48 01 84 24 c8 01 00 	add    QWORD PTR [rsp+0x1c8],rax
  403437:	00 
  403438:	48 01 84 24 d0 01 00 	add    QWORD PTR [rsp+0x1d0],rax
  40343f:	00 
  403440:	48 01 84 24 d8 01 00 	add    QWORD PTR [rsp+0x1d8],rax
  403447:	00 
  403448:	48 01 c1             	add    rcx,rax
  40344b:	48 01 84 24 e0 01 00 	add    QWORD PTR [rsp+0x1e0],rax
  403452:	00 
  403453:	48 01 84 24 e8 01 00 	add    QWORD PTR [rsp+0x1e8],rax
  40345a:	00 
  40345b:	48 01 84 24 f0 01 00 	add    QWORD PTR [rsp+0x1f0],rax
  403462:	00 
  403463:	48 01 84 24 f8 01 00 	add    QWORD PTR [rsp+0x1f8],rax
  40346a:	00 
  40346b:	48 01 9c 24 90 01 00 	add    QWORD PTR [rsp+0x190],rbx
  403472:	00 
  403473:	48 01 9c 24 98 01 00 	add    QWORD PTR [rsp+0x198],rbx
  40347a:	00 
  40347b:	48 01 9c 24 a0 01 00 	add    QWORD PTR [rsp+0x1a0],rbx
  403482:	00 
  403483:	48 01 9c 24 a8 01 00 	add    QWORD PTR [rsp+0x1a8],rbx
  40348a:	00 
  40348b:	48 01 9c 24 b0 01 00 	add    QWORD PTR [rsp+0x1b0],rbx
  403492:	00 
  403493:	48 01 9c 24 b8 01 00 	add    QWORD PTR [rsp+0x1b8],rbx
  40349a:	00 
  40349b:	48 01 9c 24 00 02 00 	add    QWORD PTR [rsp+0x200],rbx
  4034a2:	00 
  4034a3:	48 03 b4 24 d8 00 00 	add    rsi,QWORD PTR [rsp+0xd8]
  4034aa:	00 
  4034ab:	ff 8c 24 78 01 00 00 	dec    DWORD PTR [rsp+0x178]
  4034b2:	0f 85 7d f6 ff ff    	jne    402b35 <hwio_s1+0x4b5>
  4034b8:	48 83 84 24 68 01 00 	add    QWORD PTR [rsp+0x168],0x40
  4034bf:	00 40 
  4034c1:	48 83 84 24 58 01 00 	add    QWORD PTR [rsp+0x158],0x40
  4034c8:	00 40 
  4034ca:	48 83 84 24 50 01 00 	add    QWORD PTR [rsp+0x150],0x40
  4034d1:	00 40 
  4034d3:	48 83 84 24 48 01 00 	add    QWORD PTR [rsp+0x148],0x40
  4034da:	00 40 
  4034dc:	48 8b 84 24 68 01 00 	mov    rax,QWORD PTR [rsp+0x168]
  4034e3:	00 
  4034e4:	48 83 84 24 40 01 00 	add    QWORD PTR [rsp+0x140],0x40
  4034eb:	00 40 
  4034ed:	48 83 84 24 38 01 00 	add    QWORD PTR [rsp+0x138],0x40
  4034f4:	00 40 
  4034f6:	48 83 84 24 30 01 00 	add    QWORD PTR [rsp+0x130],0x40
  4034fd:	00 40 
  4034ff:	48 83 84 24 08 01 00 	add    QWORD PTR [rsp+0x108],0x40
  403506:	00 40 
  403508:	48 83 84 24 10 01 00 	add    QWORD PTR [rsp+0x110],0x40
  40350f:	00 40 
  403511:	48 83 84 24 20 01 00 	add    QWORD PTR [rsp+0x120],0x40
  403518:	00 40 
  40351a:	48 83 84 24 00 01 00 	add    QWORD PTR [rsp+0x100],0x40
  403521:	00 40 
  403523:	48 83 84 24 f8 00 00 	add    QWORD PTR [rsp+0xf8],0x40
  40352a:	00 40 
  40352c:	48 83 84 24 f0 00 00 	add    QWORD PTR [rsp+0xf0],0x40
  403533:	00 40 
  403535:	48 83 84 24 18 01 00 	add    QWORD PTR [rsp+0x118],0x40
  40353c:	00 40 
  40353e:	48 83 84 24 e8 00 00 	add    QWORD PTR [rsp+0xe8],0x40
  403545:	00 40 
  403547:	48 3b 44 24 a0       	cmp    rax,QWORD PTR [rsp-0x60]
  40354c:	0f 85 e0 f4 ff ff    	jne    402a32 <hwio_s1+0x3b2>
  403552:	c5 f8 77             	vzeroupper 
  403555:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  403559:	5b                   	pop    rbx
  40355a:	41 5c                	pop    r12
  40355c:	41 5d                	pop    r13
  40355e:	41 5e                	pop    r14
  403560:	41 5f                	pop    r15
  403562:	5d                   	pop    rbp
  403563:	c3                   	ret    
  403564:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  403568:	c5 fc 28 c8          	vmovaps ymm1,ymm0
  40356c:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  403570:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  403574:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  403578:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  40357c:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  403580:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  403584:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  403588:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  40358c:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  403590:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  403594:	e9 fd fd ff ff       	jmp    403396 <hwio_s1+0xd16>
  403599:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

00000000004035a0 <hwio_s2>:
  4035a0:	55                   	push   rbp
  4035a1:	48 89 e5             	mov    rbp,rsp
  4035a4:	41 57                	push   r15
  4035a6:	41 56                	push   r14
  4035a8:	41 55                	push   r13
  4035aa:	41 54                	push   r12
  4035ac:	53                   	push   rbx
  4035ad:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  4035b1:	48 81 ec 28 02 00 00 	sub    rsp,0x228
  4035b8:	48 89 7c 24 18       	mov    QWORD PTR [rsp+0x18],rdi
  4035bd:	45 85 c0             	test   r8d,r8d
  4035c0:	0f 8e d6 0e 00 00    	jle    40449c <hwio_s2+0xefc>
  4035c6:	4c 63 f9             	movsxd r15,ecx
  4035c9:	89 8c 24 bc 01 00 00 	mov    DWORD PTR [rsp+0x1bc],ecx
  4035d0:	49 63 c8             	movsxd rcx,r8d
  4035d3:	4c 8d 24 8d 00 00 00 	lea    r12,[rcx*4+0x0]
  4035da:	00 
  4035db:	48 89 d3             	mov    rbx,rdx
  4035de:	4c 01 e3             	add    rbx,r12
  4035e1:	48 89 9c 24 88 01 00 	mov    QWORD PTR [rsp+0x188],rbx
  4035e8:	00 
  4035e9:	4c 01 e3             	add    rbx,r12
  4035ec:	48 89 9c 24 78 01 00 	mov    QWORD PTR [rsp+0x178],rbx
  4035f3:	00 
  4035f4:	4c 01 e3             	add    rbx,r12
  4035f7:	48 89 9c 24 70 01 00 	mov    QWORD PTR [rsp+0x170],rbx
  4035fe:	00 
  4035ff:	4c 89 f8             	mov    rax,r15
  403602:	4c 01 e3             	add    rbx,r12
  403605:	48 0f af c1          	imul   rax,rcx
  403609:	48 89 9c 24 68 01 00 	mov    QWORD PTR [rsp+0x168],rbx
  403610:	00 
  403611:	4c 01 e3             	add    rbx,r12
  403614:	4e 8d 14 fd 00 00 00 	lea    r10,[r15*8+0x0]
  40361b:	00 
  40361c:	48 89 9c 24 60 01 00 	mov    QWORD PTR [rsp+0x160],rbx
  403623:	00 
  403624:	48 89 cb             	mov    rbx,rcx
  403627:	49 0f af da          	imul   rbx,r10
  40362b:	48 89 94 24 80 01 00 	mov    QWORD PTR [rsp+0x180],rdx
  403632:	00 
  403633:	48 6b d0 1c          	imul   rdx,rax,0x1c
  403637:	48 8d 1c 9e          	lea    rbx,[rsi+rbx*4]
  40363b:	48 89 9c 24 50 01 00 	mov    QWORD PTR [rsp+0x150],rbx
  403642:	00 
  403643:	48 8d 1c 16          	lea    rbx,[rsi+rdx*1]
  403647:	48 8d 14 40          	lea    rdx,[rax+rax*2]
  40364b:	48 89 9c 24 48 01 00 	mov    QWORD PTR [rsp+0x148],rbx
  403652:	00 
  403653:	48 8d 04 80          	lea    rax,[rax+rax*4]
  403657:	48 8d 1c d6          	lea    rbx,[rsi+rdx*8]
  40365b:	48 89 9c 24 38 01 00 	mov    QWORD PTR [rsp+0x138],rbx
  403662:	00 
  403663:	48 8d 1c 86          	lea    rbx,[rsi+rax*4]
  403667:	4e 8d 1c bd 00 00 00 	lea    r11,[r15*4+0x0]
  40366e:	00 
  40366f:	48 89 9c 24 58 01 00 	mov    QWORD PTR [rsp+0x158],rbx
  403676:	00 
  403677:	48 89 cb             	mov    rbx,rcx
  40367a:	49 0f af db          	imul   rbx,r11
  40367e:	41 8d 40 ff          	lea    eax,[r8-0x1]
  403682:	4c 63 4d 10          	movsxd r9,DWORD PTR [rbp+0x10]
  403686:	c1 e8 04             	shr    eax,0x4
  403689:	4f 8d 2c 3f          	lea    r13,[r15+r15*1]
  40368d:	48 8d 14 96          	lea    rdx,[rsi+rdx*4]
  403691:	48 c1 e0 06          	shl    rax,0x6
  403695:	4c 89 9c 24 20 02 00 	mov    QWORD PTR [rsp+0x220],r11
  40369c:	00 
  40369d:	4c 8d 1c 9e          	lea    r11,[rsi+rbx*4]
  4036a1:	48 01 f3             	add    rbx,rsi
  4036a4:	49 89 fe             	mov    r14,rdi
  4036a7:	48 89 94 24 40 01 00 	mov    QWORD PTR [rsp+0x140],rdx
  4036ae:	00 
  4036af:	4b 8d 3c 09          	lea    rdi,[r9+r9*1]
  4036b3:	4b 8d 54 3d 00       	lea    rdx,[r13+r15*1+0x0]
  4036b8:	48 89 9c 24 20 01 00 	mov    QWORD PTR [rsp+0x120],rbx
  4036bf:	00 
  4036c0:	48 8d 5c 06 40       	lea    rbx,[rsi+rax*1+0x40]
  4036c5:	48 89 5c 24 98       	mov    QWORD PTR [rsp-0x68],rbx
  4036ca:	48 8d 47 04          	lea    rax,[rdi+0x4]
  4036ce:	48 8d 1c 95 00 00 00 	lea    rbx,[rdx*4+0x0]
  4036d5:	00 
  4036d6:	48 89 9c 24 00 01 00 	mov    QWORD PTR [rsp+0x100],rbx
  4036dd:	00 
  4036de:	48 89 c3             	mov    rbx,rax
  4036e1:	49 0f af df          	imul   rbx,r15
  4036e5:	49 0f af cd          	imul   rcx,r13
  4036e9:	48 8d 47 02          	lea    rax,[rdi+0x2]
  4036ed:	48 89 5c 24 a8       	mov    QWORD PTR [rsp-0x58],rbx
  4036f2:	48 8d 0c 8e          	lea    rcx,[rsi+rcx*4]
  4036f6:	48 89 c3             	mov    rbx,rax
  4036f9:	48 8d 47 06          	lea    rax,[rdi+0x6]
  4036fd:	48 89 8c 24 28 01 00 	mov    QWORD PTR [rsp+0x128],rcx
  403704:	00 
  403705:	48 89 c1             	mov    rcx,rax
  403708:	49 0f af cf          	imul   rcx,r15
  40370c:	49 0f af df          	imul   rbx,r15
  403710:	8b 84 24 bc 01 00 00 	mov    eax,DWORD PTR [rsp+0x1bc]
  403717:	48 89 4c 24 b0       	mov    QWORD PTR [rsp-0x50],rcx
  40371c:	8d 48 ff             	lea    ecx,[rax-0x1]
  40371f:	48 8d 47 01          	lea    rax,[rdi+0x1]
  403723:	48 89 5c 24 f8       	mov    QWORD PTR [rsp-0x8],rbx
  403728:	48 89 c3             	mov    rbx,rax
  40372b:	49 0f af df          	imul   rbx,r15
  40372f:	48 89 b4 24 a0 01 00 	mov    QWORD PTR [rsp+0x1a0],rsi
  403736:	00 
  403737:	49 8d 76 04          	lea    rsi,[r14+0x4]
  40373b:	48 8d 04 0b          	lea    rax,[rbx+rcx*1]
  40373f:	48 8d 04 86          	lea    rax,[rsi+rax*4]
  403743:	48 89 44 24 b8       	mov    QWORD PTR [rsp-0x48],rax
  403748:	48 89 d8             	mov    rax,rbx
  40374b:	4c 29 f8             	sub    rax,r15
  40374e:	48 c1 e2 04          	shl    rdx,0x4
  403752:	48 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rax
  403759:	00 
  40375a:	48 01 c8             	add    rax,rcx
  40375d:	48 89 94 24 f8 00 00 	mov    QWORD PTR [rsp+0xf8],rdx
  403764:	00 
  403765:	48 8d 14 86          	lea    rdx,[rsi+rax*4]
  403769:	49 8d 41 02          	lea    rax,[r9+0x2]
  40376d:	49 0f af c7          	imul   rax,r15
  403771:	48 89 9c 24 b0 01 00 	mov    QWORD PTR [rsp+0x1b0],rbx
  403778:	00 
  403779:	4c 89 9c 24 30 01 00 	mov    QWORD PTR [rsp+0x130],r11
  403780:	00 
  403781:	48 89 c3             	mov    rbx,rax
  403784:	48 89 54 24 c0       	mov    QWORD PTR [rsp-0x40],rdx
  403789:	48 8d 04 08          	lea    rax,[rax+rcx*1]
  40378d:	4c 89 fa             	mov    rdx,r15
  403790:	49 89 db             	mov    r11,rbx
  403793:	49 29 d3             	sub    r11,rdx
  403796:	4c 89 bc 24 00 02 00 	mov    QWORD PTR [rsp+0x200],r15
  40379d:	00 
  40379e:	4c 8d 3c 86          	lea    r15,[rsi+rax*4]
  4037a2:	4c 89 7c 24 c8       	mov    QWORD PTR [rsp-0x38],r15
  4037a7:	49 89 d7             	mov    r15,rdx
  4037aa:	49 8d 14 0b          	lea    rdx,[r11+rcx*1]
  4037ae:	48 8d 14 96          	lea    rdx,[rsi+rdx*4]
  4037b2:	48 89 54 24 d0       	mov    QWORD PTR [rsp-0x30],rdx
  4037b7:	4c 89 da             	mov    rdx,r11
  4037ba:	4c 29 fa             	sub    rdx,r15
  4037bd:	48 8d 04 0a          	lea    rax,[rdx+rcx*1]
  4037c1:	4c 8d 1c 86          	lea    r11,[rsi+rax*4]
  4037c5:	4a 8d 04 29          	lea    rax,[rcx+r13*1]
  4037c9:	4c 89 5c 24 d8       	mov    QWORD PTR [rsp-0x28],r11
  4037ce:	4c 8d 1c 86          	lea    r11,[rsi+rax*4]
  4037d2:	4c 89 f8             	mov    rax,r15
  4037d5:	48 01 c8             	add    rax,rcx
  4037d8:	4c 89 5c 24 e0       	mov    QWORD PTR [rsp-0x20],r11
  4037dd:	4c 8d 1c 86          	lea    r11,[rsi+rax*4]
  4037e1:	43 8d 04 40          	lea    eax,[r8+r8*2]
  4037e5:	01 c0                	add    eax,eax
  4037e7:	48 8d 0c 8e          	lea    rcx,[rsi+rcx*4]
  4037eb:	4c 89 5c 24 e8       	mov    QWORD PTR [rsp-0x18],r11
  4037f0:	48 98                	cdqe   
  4037f2:	4c 8b 9c 24 20 02 00 	mov    r11,QWORD PTR [rsp+0x220]
  4037f9:	00 
  4037fa:	48 89 4c 24 f0       	mov    QWORD PTR [rsp-0x10],rcx
  4037ff:	48 8d 0c 85 00 00 00 	lea    rcx,[rax*4+0x0]
  403806:	00 
  403807:	48 89 8c 24 08 01 00 	mov    QWORD PTR [rsp+0x108],rcx
  40380e:	00 
  40380f:	4b 8d 0c 1e          	lea    rcx,[r14+r11*1]
  403813:	4c 89 f8             	mov    rax,r15
  403816:	48 89 8c 24 f0 00 00 	mov    QWORD PTR [rsp+0xf0],rcx
  40381d:	00 
  40381e:	4f 8d 3c 3a          	lea    r15,[r10+r15*1]
  403822:	4a 8d 0c 2a          	lea    rcx,[rdx+r13*1]
  403826:	4d 01 f2             	add    r10,r14
  403829:	4a 8d 14 8d 00 00 00 	lea    rdx,[r9*4+0x0]
  403830:	00 
  403831:	4c 89 94 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],r10
  403838:	00 
  403839:	4a 8d 34 29          	lea    rsi,[rcx+r13*1]
  40383d:	49 89 c2             	mov    r10,rax
  403840:	48 0f af c2          	imul   rax,rdx
  403844:	48 89 b4 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rsi
  40384b:	00 
  40384c:	4c 01 ee             	add    rsi,r13
  40384f:	48 89 b4 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rsi
  403856:	00 
  403857:	4c 01 ee             	add    rsi,r13
  40385a:	4e 8d 04 2e          	lea    r8,[rsi+r13*1]
  40385e:	48 89 b4 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],rsi
  403865:	00 
  403866:	48 89 c6             	mov    rsi,rax
  403869:	4c 01 f6             	add    rsi,r14
  40386c:	48 89 b4 24 90 00 00 	mov    QWORD PTR [rsp+0x90],rsi
  403873:	00 
  403874:	4c 89 c6             	mov    rsi,r8
  403877:	4c 29 fe             	sub    rsi,r15
  40387a:	4a 8d 34 2e          	lea    rsi,[rsi+r13*1]
  40387e:	4e 8d 1c 2e          	lea    r11,[rsi+r13*1]
  403882:	4c 89 5c 24 70       	mov    QWORD PTR [rsp+0x70],r11
  403887:	4d 01 eb             	add    r11,r13
  40388a:	4c 89 5c 24 78       	mov    QWORD PTR [rsp+0x78],r11
  40388f:	4d 01 eb             	add    r11,r13
  403892:	4b 8d 04 2b          	lea    rax,[r11+r13*1]
  403896:	48 89 84 24 10 01 00 	mov    QWORD PTR [rsp+0x110],rax
  40389d:	00 
  40389e:	48 8d 42 04          	lea    rax,[rdx+0x4]
  4038a2:	49 0f af c2          	imul   rax,r10
  4038a6:	4c 89 9c 24 80 00 00 	mov    QWORD PTR [rsp+0x80],r11
  4038ad:	00 
  4038ae:	4d 0f af ca          	imul   r9,r10
  4038b2:	49 89 c3             	mov    r11,rax
  4038b5:	48 8b 84 24 10 01 00 	mov    rax,QWORD PTR [rsp+0x110]
  4038bc:	00 
  4038bd:	4d 01 f3             	add    r11,r14
  4038c0:	4c 29 f8             	sub    rax,r15
  4038c3:	4c 89 5c 24 68       	mov    QWORD PTR [rsp+0x68],r11
  4038c8:	4e 8d 1c 28          	lea    r11,[rax+r13*1]
  4038cc:	48 8d 42 08          	lea    rax,[rdx+0x8]
  4038d0:	49 0f af c2          	imul   rax,r10
  4038d4:	4c 89 5c 24 a0       	mov    QWORD PTR [rsp-0x60],r11
  4038d9:	4d 01 eb             	add    r11,r13
  4038dc:	48 89 c2             	mov    rdx,rax
  4038df:	4c 01 f2             	add    rdx,r14
  4038e2:	48 8d 47 08          	lea    rax,[rdi+0x8]
  4038e6:	48 89 54 24 40       	mov    QWORD PTR [rsp+0x40],rdx
  4038eb:	48 89 c2             	mov    rdx,rax
  4038ee:	49 0f af d2          	imul   rdx,r10
  4038f2:	48 8d 47 0a          	lea    rax,[rdi+0xa]
  4038f6:	4c 89 5c 24 58       	mov    QWORD PTR [rsp+0x58],r11
  4038fb:	48 89 54 24 30       	mov    QWORD PTR [rsp+0x30],rdx
  403900:	48 89 c2             	mov    rdx,rax
  403903:	49 0f af d2          	imul   rdx,r10
  403907:	48 8b 84 24 b0 01 00 	mov    rax,QWORD PTR [rsp+0x1b0]
  40390e:	00 
  40390f:	4d 01 eb             	add    r11,r13
  403912:	48 89 54 24 38       	mov    QWORD PTR [rsp+0x38],rdx
  403917:	4b 8d 14 ce          	lea    rdx,[r14+r9*8]
  40391b:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
  403920:	4a 8d 14 68          	lea    rdx,[rax+r13*2]
  403924:	48 89 94 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],rdx
  40392b:	00 
  40392c:	4c 01 ea             	add    rdx,r13
  40392f:	4c 89 5c 24 48       	mov    QWORD PTR [rsp+0x48],r11
  403934:	48 89 94 24 e0 00 00 	mov    QWORD PTR [rsp+0xe0],rdx
  40393b:	00 
  40393c:	4d 01 eb             	add    r11,r13
  40393f:	4c 01 ea             	add    rdx,r13
  403942:	4c 89 5c 24 50       	mov    QWORD PTR [rsp+0x50],r11
  403947:	48 89 94 24 e8 00 00 	mov    QWORD PTR [rsp+0xe8],rdx
  40394e:	00 
  40394f:	4d 01 eb             	add    r11,r13
  403952:	4c 01 ea             	add    rdx,r13
  403955:	4c 89 bc 24 a8 01 00 	mov    QWORD PTR [rsp+0x1a8],r15
  40395c:	00 
  40395d:	4c 89 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],r8
  403964:	00 
  403965:	4c 89 5c 24 60       	mov    QWORD PTR [rsp+0x60],r11
  40396a:	48 89 54 24 20       	mov    QWORD PTR [rsp+0x20],rdx
  40396f:	48 8b 84 24 20 02 00 	mov    rax,QWORD PTR [rsp+0x220]
  403976:	00 
  403977:	4c 01 d0             	add    rax,r10
  40397a:	48 01 c0             	add    rax,rax
  40397d:	48 29 c2             	sub    rdx,rax
  403980:	48 8d 47 0c          	lea    rax,[rdi+0xc]
  403984:	48 8b 7c 24 f8       	mov    rdi,QWORD PTR [rsp-0x8]
  403989:	49 8d 14 96          	lea    rdx,[r14+rdx*4]
  40398d:	49 8d 3c be          	lea    rdi,[r14+rdi*4]
  403991:	48 89 94 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],rdx
  403998:	00 
  403999:	48 89 c2             	mov    rdx,rax
  40399c:	49 0f af d2          	imul   rdx,r10
  4039a0:	48 89 bc 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],rdi
  4039a7:	00 
  4039a8:	4c 89 d7             	mov    rdi,r10
  4039ab:	49 29 da             	sub    r10,rbx
  4039ae:	4c 89 d3             	mov    rbx,r10
  4039b1:	48 01 fb             	add    rbx,rdi
  4039b4:	48 8d 04 0b          	lea    rax,[rbx+rcx*1]
  4039b8:	48 8d 3c 85 00 00 00 	lea    rdi,[rax*4+0x0]
  4039bf:	00 
  4039c0:	48 89 7c 24 08       	mov    QWORD PTR [rsp+0x8],rdi
  4039c5:	4c 89 ff             	mov    rdi,r15
  4039c8:	48 2b bc 24 10 01 00 	sub    rdi,QWORD PTR [rsp+0x110]
  4039cf:	00 
  4039d0:	4d 29 c7             	sub    r15,r8
  4039d3:	48 89 94 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],rdx
  4039da:	00 
  4039db:	4c 89 3c 24          	mov    QWORD PTR [rsp],r15
  4039df:	48 89 bc 24 18 01 00 	mov    QWORD PTR [rsp+0x118],rdi
  4039e6:	00 
  4039e7:	49 8d 04 37          	lea    rax,[r15+rsi*1]
  4039eb:	48 89 5c 24 10       	mov    QWORD PTR [rsp+0x10],rbx
  4039f0:	48 8d 1c 85 00 00 00 	lea    rbx,[rax*4+0x0]
  4039f7:	00 
  4039f8:	48 8b 44 24 f0       	mov    rax,QWORD PTR [rsp-0x10]
  4039fd:	48 c7 84 24 20 02 00 	mov    QWORD PTR [rsp+0x220],0x0
  403a04:	00 00 00 00 00 
  403a09:	48 89 84 24 f8 01 00 	mov    QWORD PTR [rsp+0x1f8],rax
  403a10:	00 
  403a11:	48 8b 44 24 e8       	mov    rax,QWORD PTR [rsp-0x18]
  403a16:	c7 84 24 b8 01 00 00 	mov    DWORD PTR [rsp+0x1b8],0x4
  403a1d:	04 00 00 00 
  403a21:	48 89 84 24 f0 01 00 	mov    QWORD PTR [rsp+0x1f0],rax
  403a28:	00 
  403a29:	48 8b 44 24 e0       	mov    rax,QWORD PTR [rsp-0x20]
  403a2e:	31 c9                	xor    ecx,ecx
  403a30:	48 89 84 24 e8 01 00 	mov    QWORD PTR [rsp+0x1e8],rax
  403a37:	00 
  403a38:	48 8b 44 24 d8       	mov    rax,QWORD PTR [rsp-0x28]
  403a3d:	45 31 d2             	xor    r10d,r10d
  403a40:	48 89 84 24 e0 01 00 	mov    QWORD PTR [rsp+0x1e0],rax
  403a47:	00 
  403a48:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  403a4d:	48 89 84 24 d8 01 00 	mov    QWORD PTR [rsp+0x1d8],rax
  403a54:	00 
  403a55:	48 8b 44 24 c8       	mov    rax,QWORD PTR [rsp-0x38]
  403a5a:	48 89 84 24 d0 01 00 	mov    QWORD PTR [rsp+0x1d0],rax
  403a61:	00 
  403a62:	48 8b 44 24 c0       	mov    rax,QWORD PTR [rsp-0x40]
  403a67:	48 89 84 24 c8 01 00 	mov    QWORD PTR [rsp+0x1c8],rax
  403a6e:	00 
  403a6f:	48 8b 44 24 b8       	mov    rax,QWORD PTR [rsp-0x48]
  403a74:	48 89 84 24 c0 01 00 	mov    QWORD PTR [rsp+0x1c0],rax
  403a7b:	00 
  403a7c:	48 8b 44 24 b0       	mov    rax,QWORD PTR [rsp-0x50]
  403a81:	48 89 84 24 18 02 00 	mov    QWORD PTR [rsp+0x218],rax
  403a88:	00 
  403a89:	48 8b 44 24 f8       	mov    rax,QWORD PTR [rsp-0x8]
  403a8e:	48 89 84 24 10 02 00 	mov    QWORD PTR [rsp+0x210],rax
  403a95:	00 
  403a96:	48 8b 44 24 a8       	mov    rax,QWORD PTR [rsp-0x58]
  403a9b:	48 89 84 24 08 02 00 	mov    QWORD PTR [rsp+0x208],rax
  403aa2:	00 
  403aa3:	48 8b 84 24 18 01 00 	mov    rax,QWORD PTR [rsp+0x118]
  403aaa:	00 
  403aab:	48 03 44 24 a0       	add    rax,QWORD PTR [rsp-0x60]
  403ab0:	48 8d 3c 85 00 00 00 	lea    rdi,[rax*4+0x0]
  403ab7:	00 
  403ab8:	8b 84 24 bc 01 00 00 	mov    eax,DWORD PTR [rsp+0x1bc]
  403abf:	85 c0                	test   eax,eax
  403ac1:	0f 8e e4 09 00 00    	jle    4044ab <hwio_s2+0xf0b>
  403ac7:	48 8b 94 24 20 02 00 	mov    rdx,QWORD PTR [rsp+0x220]
  403ace:	00 
  403acf:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
  403ad4:	4e 8d 0c 6a          	lea    r9,[rdx+r13*2]
  403ad8:	4f 8d 04 29          	lea    r8,[r9+r13*1]
  403adc:	4b 8d 34 28          	lea    rsi,[r8+r13*1]
  403ae0:	4e 8d 1c 2e          	lea    r11,[rsi+r13*1]
  403ae4:	4c 8b bc 24 00 02 00 	mov    r15,QWORD PTR [rsp+0x200]
  403aeb:	00 
  403aec:	4d 89 de             	mov    r14,r11
  403aef:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  403af3:	49 29 d1             	sub    r9,rdx
  403af6:	49 29 d0             	sub    r8,rdx
  403af9:	48 29 d6             	sub    rsi,rdx
  403afc:	49 29 d6             	sub    r14,rdx
  403aff:	48 89 8c 24 98 01 00 	mov    QWORD PTR [rsp+0x198],rcx
  403b06:	00 
  403b07:	48 8b 94 24 a0 01 00 	mov    rdx,QWORD PTR [rsp+0x1a0]
  403b0e:	00 
  403b0f:	48 8b 8c 24 f8 01 00 	mov    rcx,QWORD PTR [rsp+0x1f8]
  403b16:	00 
  403b17:	4c 01 d0             	add    rax,r10
  403b1a:	49 c1 e7 03          	shl    r15,0x3
  403b1e:	49 c1 e1 02          	shl    r9,0x2
  403b22:	49 c1 e0 02          	shl    r8,0x2
  403b26:	48 c1 e6 02          	shl    rsi,0x2
  403b2a:	49 c1 e6 02          	shl    r14,0x2
  403b2e:	c5 fc 28 c8          	vmovaps ymm1,ymm0
  403b32:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  403b36:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  403b3a:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  403b3e:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  403b42:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  403b46:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  403b4a:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  403b4e:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  403b52:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  403b56:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  403b5a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  403b60:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  403b64:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  403b69:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  403b6e:	4c 01 e2             	add    rdx,r12
  403b71:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  403b76:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  403b7b:	c4 42 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [r15+rax*1]
  403b81:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  403b86:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  403b8b:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  403b91:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  403b96:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  403b9b:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  403ba1:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  403ba6:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  403bab:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  403bb1:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  403bb6:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  403bbb:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  403bc1:	48 83 c0 04          	add    rax,0x4
  403bc5:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  403bca:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  403bcf:	48 39 c1             	cmp    rcx,rax
  403bd2:	75 8c                	jne    403b60 <hwio_s2+0x5c0>
  403bd4:	48 8b 94 24 a8 01 00 	mov    rdx,QWORD PTR [rsp+0x1a8]
  403bdb:	00 
  403bdc:	4d 89 d8             	mov    r8,r11
  403bdf:	49 29 d0             	sub    r8,rdx
  403be2:	4d 01 e8             	add    r8,r13
  403be5:	4f 8d 34 28          	lea    r14,[r8+r13*1]
  403be9:	4f 8d 0c 2e          	lea    r9,[r14+r13*1]
  403bed:	4b 8d 34 29          	lea    rsi,[r9+r13*1]
  403bf1:	4c 29 da             	sub    rdx,r11
  403bf4:	4e 8d 3c 2e          	lea    r15,[rsi+r13*1]
  403bf8:	49 01 d1             	add    r9,rdx
  403bfb:	48 01 d6             	add    rsi,rdx
  403bfe:	49 01 d0             	add    r8,rdx
  403c01:	49 01 d6             	add    r14,rdx
  403c04:	48 8b 84 24 f0 00 00 	mov    rax,QWORD PTR [rsp+0xf0]
  403c0b:	00 
  403c0c:	4c 01 fa             	add    rdx,r15
  403c0f:	4e 8d 1c 8d 00 00 00 	lea    r11,[r9*4+0x0]
  403c16:	00 
  403c17:	48 8b 8c 24 f0 01 00 	mov    rcx,QWORD PTR [rsp+0x1f0]
  403c1e:	00 
  403c1f:	4c 8d 0c b5 00 00 00 	lea    r9,[rsi*4+0x0]
  403c26:	00 
  403c27:	48 8d 34 95 00 00 00 	lea    rsi,[rdx*4+0x0]
  403c2e:	00 
  403c2f:	48 8b 94 24 20 01 00 	mov    rdx,QWORD PTR [rsp+0x120]
  403c36:	00 
  403c37:	4c 01 d0             	add    rax,r10
  403c3a:	49 c1 e0 02          	shl    r8,0x2
  403c3e:	49 c1 e6 02          	shl    r14,0x2
  403c42:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  403c48:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  403c4c:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  403c51:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  403c56:	4c 01 e2             	add    rdx,r12
  403c59:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  403c5e:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  403c63:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  403c69:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  403c6e:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  403c73:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  403c79:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  403c7e:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  403c83:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  403c89:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  403c8e:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  403c93:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  403c99:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  403c9e:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  403ca3:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  403ca9:	48 83 c0 04          	add    rax,0x4
  403cad:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  403cb2:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  403cb7:	48 39 c1             	cmp    rcx,rax
  403cba:	75 8c                	jne    403c48 <hwio_s2+0x6a8>
  403cbc:	48 8b b4 24 a8 01 00 	mov    rsi,QWORD PTR [rsp+0x1a8]
  403cc3:	00 
  403cc4:	4d 89 f8             	mov    r8,r15
  403cc7:	49 29 f0             	sub    r8,rsi
  403cca:	4d 01 e8             	add    r8,r13
  403ccd:	4f 8d 5c 05 00       	lea    r11,[r13+r8*1+0x0]
  403cd2:	4f 8d 4c 1d 00       	lea    r9,[r13+r11*1+0x0]
  403cd7:	4c 29 fe             	sub    rsi,r15
  403cda:	4b 8d 54 0d 00       	lea    rdx,[r13+r9*1+0x0]
  403cdf:	4c 8d 34 16          	lea    r14,[rsi+rdx*1]
  403ce3:	4c 01 ea             	add    rdx,r13
  403ce6:	48 01 f2             	add    rdx,rsi
  403ce9:	48 8b 84 24 c8 00 00 	mov    rax,QWORD PTR [rsp+0xc8]
  403cf0:	00 
  403cf1:	49 01 f0             	add    r8,rsi
  403cf4:	49 01 f3             	add    r11,rsi
  403cf7:	49 01 f1             	add    r9,rsi
  403cfa:	48 8b 8c 24 98 01 00 	mov    rcx,QWORD PTR [rsp+0x198]
  403d01:	00 
  403d02:	48 8d 34 95 00 00 00 	lea    rsi,[rdx*4+0x0]
  403d09:	00 
  403d0a:	4c 8b bc 24 e8 01 00 	mov    r15,QWORD PTR [rsp+0x1e8]
  403d11:	00 
  403d12:	48 8b 94 24 28 01 00 	mov    rdx,QWORD PTR [rsp+0x128]
  403d19:	00 
  403d1a:	4c 01 d0             	add    rax,r10
  403d1d:	49 c1 e0 02          	shl    r8,0x2
  403d21:	49 c1 e3 02          	shl    r11,0x2
  403d25:	49 c1 e1 02          	shl    r9,0x2
  403d29:	49 c1 e6 02          	shl    r14,0x2
  403d2d:	0f 1f 00             	nop    DWORD PTR [rax]
  403d30:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  403d34:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  403d39:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  403d3e:	4c 01 e2             	add    rdx,r12
  403d41:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  403d46:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  403d4b:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  403d51:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  403d56:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  403d5b:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  403d61:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  403d66:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  403d6b:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  403d71:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  403d76:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  403d7b:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  403d81:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  403d86:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  403d8b:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  403d91:	48 83 c0 04          	add    rax,0x4
  403d95:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  403d9a:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  403d9f:	49 39 c7             	cmp    r15,rax
  403da2:	75 8c                	jne    403d30 <hwio_s2+0x790>
  403da4:	48 8b 74 24 10       	mov    rsi,QWORD PTR [rsp+0x10]
  403da9:	4c 8b 9c 24 98 00 00 	mov    r11,QWORD PTR [rsp+0x98]
  403db0:	00 
  403db1:	4c 8b 8c 24 a0 00 00 	mov    r9,QWORD PTR [rsp+0xa0]
  403db8:	00 
  403db9:	4c 8b 84 24 a8 00 00 	mov    r8,QWORD PTR [rsp+0xa8]
  403dc0:	00 
  403dc1:	48 8b 84 24 90 00 00 	mov    rax,QWORD PTR [rsp+0x90]
  403dc8:	00 
  403dc9:	49 01 f3             	add    r11,rsi
  403dcc:	49 01 f1             	add    r9,rsi
  403dcf:	49 01 f0             	add    r8,rsi
  403dd2:	48 8b 94 24 40 01 00 	mov    rdx,QWORD PTR [rsp+0x140]
  403dd9:	00 
  403dda:	48 03 b4 24 b0 00 00 	add    rsi,QWORD PTR [rsp+0xb0]
  403de1:	00 
  403de2:	4c 8b b4 24 e0 01 00 	mov    r14,QWORD PTR [rsp+0x1e0]
  403de9:	00 
  403dea:	4c 8b 7c 24 08       	mov    r15,QWORD PTR [rsp+0x8]
  403def:	4c 01 d0             	add    rax,r10
  403df2:	49 c1 e3 02          	shl    r11,0x2
  403df6:	49 c1 e1 02          	shl    r9,0x2
  403dfa:	49 c1 e0 02          	shl    r8,0x2
  403dfe:	48 c1 e6 02          	shl    rsi,0x2
  403e02:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  403e08:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  403e0c:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  403e11:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  403e16:	4c 01 e2             	add    rdx,r12
  403e19:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  403e1e:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  403e23:	c4 42 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [r15+rax*1]
  403e29:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  403e2e:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  403e33:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  403e39:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  403e3e:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  403e43:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  403e49:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  403e4e:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  403e53:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  403e59:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  403e5e:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  403e63:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  403e69:	48 83 c0 04          	add    rax,0x4
  403e6d:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  403e72:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  403e77:	49 39 c6             	cmp    r14,rax
  403e7a:	75 8c                	jne    403e08 <hwio_s2+0x868>
  403e7c:	48 8b 34 24          	mov    rsi,QWORD PTR [rsp]
  403e80:	4c 8b 5c 24 70       	mov    r11,QWORD PTR [rsp+0x70]
  403e85:	4c 8b 4c 24 78       	mov    r9,QWORD PTR [rsp+0x78]
  403e8a:	4c 8b 84 24 80 00 00 	mov    r8,QWORD PTR [rsp+0x80]
  403e91:	00 
  403e92:	48 8b 44 24 68       	mov    rax,QWORD PTR [rsp+0x68]
  403e97:	49 01 f3             	add    r11,rsi
  403e9a:	49 01 f1             	add    r9,rsi
  403e9d:	49 01 f0             	add    r8,rsi
  403ea0:	48 8b 94 24 30 01 00 	mov    rdx,QWORD PTR [rsp+0x130]
  403ea7:	00 
  403ea8:	48 03 b4 24 10 01 00 	add    rsi,QWORD PTR [rsp+0x110]
  403eaf:	00 
  403eb0:	4c 8b b4 24 d8 01 00 	mov    r14,QWORD PTR [rsp+0x1d8]
  403eb7:	00 
  403eb8:	4c 01 d0             	add    rax,r10
  403ebb:	49 c1 e3 02          	shl    r11,0x2
  403ebf:	49 c1 e1 02          	shl    r9,0x2
  403ec3:	49 c1 e0 02          	shl    r8,0x2
  403ec7:	48 c1 e6 02          	shl    rsi,0x2
  403ecb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  403ed0:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  403ed4:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  403ed9:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  403ede:	4c 01 e2             	add    rdx,r12
  403ee1:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  403ee6:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  403eeb:	c4 62 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [rbx+rax*1]
  403ef1:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  403ef6:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  403efb:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  403f01:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  403f06:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  403f0b:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  403f11:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  403f16:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  403f1b:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  403f21:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  403f26:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  403f2b:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  403f31:	48 83 c0 04          	add    rax,0x4
  403f35:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  403f3a:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  403f3f:	49 39 c6             	cmp    r14,rax
  403f42:	75 8c                	jne    403ed0 <hwio_s2+0x930>
  403f44:	48 8b b4 24 18 01 00 	mov    rsi,QWORD PTR [rsp+0x118]
  403f4b:	00 
  403f4c:	4c 8b 5c 24 58       	mov    r11,QWORD PTR [rsp+0x58]
  403f51:	4c 8b 4c 24 48       	mov    r9,QWORD PTR [rsp+0x48]
  403f56:	4c 8b 44 24 50       	mov    r8,QWORD PTR [rsp+0x50]
  403f5b:	48 8b 44 24 40       	mov    rax,QWORD PTR [rsp+0x40]
  403f60:	49 01 f3             	add    r11,rsi
  403f63:	49 01 f1             	add    r9,rsi
  403f66:	49 01 f0             	add    r8,rsi
  403f69:	48 8b 94 24 58 01 00 	mov    rdx,QWORD PTR [rsp+0x158]
  403f70:	00 
  403f71:	48 03 74 24 60       	add    rsi,QWORD PTR [rsp+0x60]
  403f76:	4c 8b b4 24 d0 01 00 	mov    r14,QWORD PTR [rsp+0x1d0]
  403f7d:	00 
  403f7e:	4c 01 d0             	add    rax,r10
  403f81:	49 c1 e3 02          	shl    r11,0x2
  403f85:	49 c1 e1 02          	shl    r9,0x2
  403f89:	49 c1 e0 02          	shl    r8,0x2
  403f8d:	48 c1 e6 02          	shl    rsi,0x2
  403f91:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  403f98:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  403f9c:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  403fa1:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  403fa6:	4c 01 e2             	add    rdx,r12
  403fa9:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  403fae:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  403fb3:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  403fb9:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  403fbe:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  403fc3:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  403fc9:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  403fce:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  403fd3:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  403fd9:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  403fde:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  403fe3:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  403fe9:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  403fee:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  403ff3:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  403ff9:	48 83 c0 04          	add    rax,0x4
  403ffd:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  404002:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  404007:	49 39 c6             	cmp    r14,rax
  40400a:	75 8c                	jne    403f98 <hwio_s2+0x9f8>
  40400c:	48 8b 84 24 20 02 00 	mov    rax,QWORD PTR [rsp+0x220]
  404013:	00 
  404014:	4c 8b 7c 24 30       	mov    r15,QWORD PTR [rsp+0x30]
  404019:	48 8b 94 24 88 00 00 	mov    rdx,QWORD PTR [rsp+0x88]
  404020:	00 
  404021:	48 89 c6             	mov    rsi,rax
  404024:	4c 8b b4 24 10 02 00 	mov    r14,QWORD PTR [rsp+0x210]
  40402b:	00 
  40402c:	4c 8b 9c 24 08 02 00 	mov    r11,QWORD PTR [rsp+0x208]
  404033:	00 
  404034:	4c 8b 8c 24 18 02 00 	mov    r9,QWORD PTR [rsp+0x218]
  40403b:	00 
  40403c:	48 01 c2             	add    rdx,rax
  40403f:	4c 01 fe             	add    rsi,r15
  404042:	49 29 d6             	sub    r14,rdx
  404045:	49 29 d3             	sub    r11,rdx
  404048:	49 29 d1             	sub    r9,rdx
  40404b:	48 89 b4 24 98 01 00 	mov    QWORD PTR [rsp+0x198],rsi
  404052:	00 
  404053:	48 8b 94 24 00 02 00 	mov    rdx,QWORD PTR [rsp+0x200]
  40405a:	00 
  40405b:	48 8b 74 24 38       	mov    rsi,QWORD PTR [rsp+0x38]
  404060:	48 2b 94 24 b0 01 00 	sub    rdx,QWORD PTR [rsp+0x1b0]
  404067:	00 
  404068:	48 01 f0             	add    rax,rsi
  40406b:	4e 8d 04 3a          	lea    r8,[rdx+r15*1]
  40406f:	48 89 84 24 90 01 00 	mov    QWORD PTR [rsp+0x190],rax
  404076:	00 
  404077:	48 01 f2             	add    rdx,rsi
  40407a:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
  40407f:	48 8d 34 95 00 00 00 	lea    rsi,[rdx*4+0x0]
  404086:	00 
  404087:	4c 8b bc 24 c8 01 00 	mov    r15,QWORD PTR [rsp+0x1c8]
  40408e:	00 
  40408f:	48 8b 94 24 38 01 00 	mov    rdx,QWORD PTR [rsp+0x138]
  404096:	00 
  404097:	4c 01 d0             	add    rax,r10
  40409a:	49 c1 e6 02          	shl    r14,0x2
  40409e:	49 c1 e3 02          	shl    r11,0x2
  4040a2:	49 c1 e1 02          	shl    r9,0x2
  4040a6:	49 c1 e0 02          	shl    r8,0x2
  4040aa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  4040b0:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  4040b4:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  4040b9:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  4040be:	4c 01 e2             	add    rdx,r12
  4040c1:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  4040c6:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  4040cb:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  4040d1:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  4040d6:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  4040db:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  4040e1:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  4040e6:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  4040eb:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  4040f1:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  4040f6:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  4040fb:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  404101:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  404106:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  40410b:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  404111:	48 83 c0 04          	add    rax,0x4
  404115:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  40411a:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  40411f:	49 39 c7             	cmp    r15,rax
  404122:	75 8c                	jne    4040b0 <hwio_s2+0xb10>
  404124:	48 8b b4 24 00 02 00 	mov    rsi,QWORD PTR [rsp+0x200]
  40412b:	00 
  40412c:	48 8b 94 24 b0 01 00 	mov    rdx,QWORD PTR [rsp+0x1b0]
  404133:	00 
  404134:	4c 8d 34 f5 00 00 00 	lea    r14,[rsi*8+0x0]
  40413b:	00 
  40413c:	4c 8b 9c 24 d8 00 00 	mov    r11,QWORD PTR [rsp+0xd8]
  404143:	00 
  404144:	4c 8b 8c 24 e0 00 00 	mov    r9,QWORD PTR [rsp+0xe0]
  40414b:	00 
  40414c:	4c 8b 84 24 e8 00 00 	mov    r8,QWORD PTR [rsp+0xe8]
  404153:	00 
  404154:	48 8b 74 24 20       	mov    rsi,QWORD PTR [rsp+0x20]
  404159:	48 8b 84 24 d0 00 00 	mov    rax,QWORD PTR [rsp+0xd0]
  404160:	00 
  404161:	49 29 d3             	sub    r11,rdx
  404164:	49 29 d1             	sub    r9,rdx
  404167:	49 29 d0             	sub    r8,rdx
  40416a:	48 29 d6             	sub    rsi,rdx
  40416d:	4c 8b bc 24 c0 01 00 	mov    r15,QWORD PTR [rsp+0x1c0]
  404174:	00 
  404175:	48 8b 94 24 48 01 00 	mov    rdx,QWORD PTR [rsp+0x148]
  40417c:	00 
  40417d:	4c 01 d0             	add    rax,r10
  404180:	49 c1 e3 02          	shl    r11,0x2
  404184:	49 c1 e1 02          	shl    r9,0x2
  404188:	49 c1 e0 02          	shl    r8,0x2
  40418c:	48 c1 e6 02          	shl    rsi,0x2
  404190:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  404194:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  404199:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  40419e:	4c 01 e2             	add    rdx,r12
  4041a1:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  4041a6:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  4041ab:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  4041b1:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  4041b6:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  4041bb:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  4041c1:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  4041c6:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  4041cb:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  4041d1:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  4041d6:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  4041db:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  4041e1:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  4041e6:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  4041eb:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  4041f1:	48 83 c0 04          	add    rax,0x4
  4041f5:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  4041fa:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  4041ff:	49 39 c7             	cmp    r15,rax
  404202:	75 8c                	jne    404190 <hwio_s2+0xbf0>
  404204:	4c 8b 84 24 c0 00 00 	mov    r8,QWORD PTR [rsp+0xc0]
  40420b:	00 
  40420c:	48 8b b4 24 10 02 00 	mov    rsi,QWORD PTR [rsp+0x210]
  404213:	00 
  404214:	4c 8b 9c 24 98 01 00 	mov    r11,QWORD PTR [rsp+0x198]
  40421b:	00 
  40421c:	4c 8b bc 24 08 02 00 	mov    r15,QWORD PTR [rsp+0x208]
  404223:	00 
  404224:	4c 8b b4 24 18 02 00 	mov    r14,QWORD PTR [rsp+0x218]
  40422b:	00 
  40422c:	4c 8b 8c 24 90 01 00 	mov    r9,QWORD PTR [rsp+0x190]
  404233:	00 
  404234:	48 8b 84 24 b8 00 00 	mov    rax,QWORD PTR [rsp+0xb8]
  40423b:	00 
  40423c:	4c 03 84 24 20 02 00 	add    r8,QWORD PTR [rsp+0x220]
  404243:	00 
  404244:	49 29 f7             	sub    r15,rsi
  404247:	49 29 f6             	sub    r14,rsi
  40424a:	49 29 f3             	sub    r11,rsi
  40424d:	49 29 f1             	sub    r9,rsi
  404250:	49 29 f0             	sub    r8,rsi
  404253:	48 89 8c 24 98 01 00 	mov    QWORD PTR [rsp+0x198],rcx
  40425a:	00 
  40425b:	48 8b 94 24 50 01 00 	mov    rdx,QWORD PTR [rsp+0x150]
  404262:	00 
  404263:	8b 8c 24 bc 01 00 00 	mov    ecx,DWORD PTR [rsp+0x1bc]
  40426a:	4c 01 d0             	add    rax,r10
  40426d:	49 c1 e7 02          	shl    r15,0x2
  404271:	49 c1 e6 02          	shl    r14,0x2
  404275:	49 c1 e3 02          	shl    r11,0x2
  404279:	49 c1 e1 02          	shl    r9,0x2
  40427d:	49 c1 e0 02          	shl    r8,0x2
  404281:	31 f6                	xor    esi,esi
  404283:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  404288:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  40428c:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  404291:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  404296:	ff c6                	inc    esi
  404298:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  40429d:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  4042a2:	c4 42 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [r15+rax*1]
  4042a8:	4c 01 e2             	add    rdx,r12
  4042ab:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  4042b0:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  4042b5:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  4042bb:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  4042c0:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  4042c5:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  4042cb:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  4042d0:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  4042d5:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  4042db:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  4042e0:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  4042e5:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  4042eb:	48 83 c0 04          	add    rax,0x4
  4042ef:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  4042f4:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  4042f9:	39 f1                	cmp    ecx,esi
  4042fb:	7f 8b                	jg     404288 <hwio_s2+0xce8>
  4042fd:	48 8b 8c 24 98 01 00 	mov    rcx,QWORD PTR [rsp+0x198]
  404304:	00 
  404305:	48 8b 84 24 80 01 00 	mov    rax,QWORD PTR [rsp+0x180]
  40430c:	00 
  40430d:	48 8b b4 24 00 01 00 	mov    rsi,QWORD PTR [rsp+0x100]
  404314:	00 
  404315:	c5 7c 11 1c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm11
  40431a:	c5 7c 11 54 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm10
  404320:	48 8b 84 24 88 01 00 	mov    rax,QWORD PTR [rsp+0x188]
  404327:	00 
  404328:	48 01 b4 24 08 02 00 	add    QWORD PTR [rsp+0x208],rsi
  40432f:	00 
  404330:	c5 7c 11 0c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm9
  404335:	c5 7c 11 44 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm8
  40433b:	48 8b 84 24 78 01 00 	mov    rax,QWORD PTR [rsp+0x178]
  404342:	00 
  404343:	48 01 b4 24 10 02 00 	add    QWORD PTR [rsp+0x210],rsi
  40434a:	00 
  40434b:	c5 fc 11 3c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm7
  404350:	c5 fc 11 74 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm6
  404356:	48 8b 84 24 70 01 00 	mov    rax,QWORD PTR [rsp+0x170]
  40435d:	00 
  40435e:	48 01 b4 24 18 02 00 	add    QWORD PTR [rsp+0x218],rsi
  404365:	00 
  404366:	c5 fc 11 2c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm5
  40436b:	c5 fc 11 64 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm4
  404371:	48 8b 84 24 68 01 00 	mov    rax,QWORD PTR [rsp+0x168]
  404378:	00 
  404379:	c5 fc 11 1c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm3
  40437e:	c5 fc 11 54 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm2
  404384:	48 8b 84 24 60 01 00 	mov    rax,QWORD PTR [rsp+0x160]
  40438b:	00 
  40438c:	c5 fc 11 0c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm1
  404391:	c5 fc 11 44 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm0
  404397:	48 8b 84 24 f8 00 00 	mov    rax,QWORD PTR [rsp+0xf8]
  40439e:	00 
  40439f:	48 01 84 24 c0 01 00 	add    QWORD PTR [rsp+0x1c0],rax
  4043a6:	00 
  4043a7:	48 01 84 24 c8 01 00 	add    QWORD PTR [rsp+0x1c8],rax
  4043ae:	00 
  4043af:	48 01 84 24 d0 01 00 	add    QWORD PTR [rsp+0x1d0],rax
  4043b6:	00 
  4043b7:	49 01 c2             	add    r10,rax
  4043ba:	48 01 84 24 d8 01 00 	add    QWORD PTR [rsp+0x1d8],rax
  4043c1:	00 
  4043c2:	48 01 84 24 e0 01 00 	add    QWORD PTR [rsp+0x1e0],rax
  4043c9:	00 
  4043ca:	48 01 84 24 e8 01 00 	add    QWORD PTR [rsp+0x1e8],rax
  4043d1:	00 
  4043d2:	48 01 84 24 f0 01 00 	add    QWORD PTR [rsp+0x1f0],rax
  4043d9:	00 
  4043da:	48 01 b4 24 20 02 00 	add    QWORD PTR [rsp+0x220],rsi
  4043e1:	00 
  4043e2:	48 01 84 24 f8 01 00 	add    QWORD PTR [rsp+0x1f8],rax
  4043e9:	00 
  4043ea:	48 03 8c 24 08 01 00 	add    rcx,QWORD PTR [rsp+0x108]
  4043f1:	00 
  4043f2:	ff 8c 24 b8 01 00 00 	dec    DWORD PTR [rsp+0x1b8]
  4043f9:	0f 85 b9 f6 ff ff    	jne    403ab8 <hwio_s2+0x518>
  4043ff:	48 83 84 24 a0 01 00 	add    QWORD PTR [rsp+0x1a0],0x40
  404406:	00 40 
  404408:	48 83 84 24 80 01 00 	add    QWORD PTR [rsp+0x180],0x40
  40440f:	00 40 
  404411:	48 83 84 24 88 01 00 	add    QWORD PTR [rsp+0x188],0x40
  404418:	00 40 
  40441a:	48 83 84 24 78 01 00 	add    QWORD PTR [rsp+0x178],0x40
  404421:	00 40 
  404423:	48 8b 84 24 a0 01 00 	mov    rax,QWORD PTR [rsp+0x1a0]
  40442a:	00 
  40442b:	48 83 84 24 70 01 00 	add    QWORD PTR [rsp+0x170],0x40
  404432:	00 40 
  404434:	48 83 84 24 68 01 00 	add    QWORD PTR [rsp+0x168],0x40
  40443b:	00 40 
  40443d:	48 83 84 24 60 01 00 	add    QWORD PTR [rsp+0x160],0x40
  404444:	00 40 
  404446:	48 83 84 24 50 01 00 	add    QWORD PTR [rsp+0x150],0x40
  40444d:	00 40 
  40444f:	48 83 84 24 48 01 00 	add    QWORD PTR [rsp+0x148],0x40
  404456:	00 40 
  404458:	48 83 84 24 38 01 00 	add    QWORD PTR [rsp+0x138],0x40
  40445f:	00 40 
  404461:	48 83 84 24 58 01 00 	add    QWORD PTR [rsp+0x158],0x40
  404468:	00 40 
  40446a:	48 83 84 24 30 01 00 	add    QWORD PTR [rsp+0x130],0x40
  404471:	00 40 
  404473:	48 83 84 24 40 01 00 	add    QWORD PTR [rsp+0x140],0x40
  40447a:	00 40 
  40447c:	48 83 84 24 28 01 00 	add    QWORD PTR [rsp+0x128],0x40
  404483:	00 40 
  404485:	48 83 84 24 20 01 00 	add    QWORD PTR [rsp+0x120],0x40
  40448c:	00 40 
  40448e:	48 3b 44 24 98       	cmp    rax,QWORD PTR [rsp-0x68]
  404493:	0f 85 5f f5 ff ff    	jne    4039f8 <hwio_s2+0x458>
  404499:	c5 f8 77             	vzeroupper 
  40449c:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  4044a0:	5b                   	pop    rbx
  4044a1:	41 5c                	pop    r12
  4044a3:	41 5d                	pop    r13
  4044a5:	41 5e                	pop    r14
  4044a7:	41 5f                	pop    r15
  4044a9:	5d                   	pop    rbp
  4044aa:	c3                   	ret    
  4044ab:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  4044af:	c5 fc 28 c8          	vmovaps ymm1,ymm0
  4044b3:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  4044b7:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  4044bb:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  4044bf:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  4044c3:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  4044c7:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  4044cb:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  4044cf:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  4044d3:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  4044d7:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  4044db:	e9 25 fe ff ff       	jmp    404305 <hwio_s2+0xd65>

00000000004044e0 <compact_s1>:
  4044e0:	55                   	push   rbp
  4044e1:	48 89 e5             	mov    rbp,rsp
  4044e4:	41 57                	push   r15
  4044e6:	41 56                	push   r14
  4044e8:	41 55                	push   r13
  4044ea:	41 54                	push   r12
  4044ec:	53                   	push   rbx
  4044ed:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  4044f1:	48 81 ec 08 02 00 00 	sub    rsp,0x208
  4044f8:	48 89 7c 24 48       	mov    QWORD PTR [rsp+0x48],rdi
  4044fd:	89 8c 24 84 01 00 00 	mov    DWORD PTR [rsp+0x184],ecx
  404504:	45 85 c0             	test   r8d,r8d
  404507:	0f 8e 60 0e 00 00    	jle    40536d <compact_s1+0xe8d>
  40450d:	4c 63 e9             	movsxd r13,ecx
  404510:	49 89 fc             	mov    r12,rdi
  404513:	4b 8d 7c 2d 00       	lea    rdi,[r13+r13*1+0x0]
  404518:	4e 8d 14 2f          	lea    r10,[rdi+r13*1]
  40451c:	49 89 d6             	mov    r14,rdx
  40451f:	4b 8d 04 12          	lea    rax,[r10+r10*1]
  404523:	48 89 94 24 58 01 00 	mov    QWORD PTR [rsp+0x158],rdx
  40452a:	00 
  40452b:	49 63 d0             	movsxd rdx,r8d
  40452e:	48 89 84 24 e8 00 00 	mov    QWORD PTR [rsp+0xe8],rax
  404535:	00 
  404536:	48 8d 04 95 00 00 00 	lea    rax,[rdx*4+0x0]
  40453d:	00 
  40453e:	49 8d 1c 06          	lea    rbx,[r14+rax*1]
  404542:	48 89 9c 24 78 01 00 	mov    QWORD PTR [rsp+0x178],rbx
  404549:	00 
  40454a:	48 01 c3             	add    rbx,rax
  40454d:	48 89 9c 24 50 01 00 	mov    QWORD PTR [rsp+0x150],rbx
  404554:	00 
  404555:	48 01 c3             	add    rbx,rax
  404558:	48 89 9c 24 48 01 00 	mov    QWORD PTR [rsp+0x148],rbx
  40455f:	00 
  404560:	48 01 c3             	add    rbx,rax
  404563:	48 01 d8             	add    rax,rbx
  404566:	48 89 84 24 60 01 00 	mov    QWORD PTR [rsp+0x160],rax
  40456d:	00 
  40456e:	4a 8d 04 ed 00 00 00 	lea    rax,[r13*8+0x0]
  404575:	00 
  404576:	48 89 84 24 00 02 00 	mov    QWORD PTR [rsp+0x200],rax
  40457d:	00 
  40457e:	4c 01 e8             	add    rax,r13
  404581:	48 c1 e0 06          	shl    rax,0x6
  404585:	48 89 44 24 a0       	mov    QWORD PTR [rsp-0x60],rax
  40458a:	4c 89 e8             	mov    rax,r13
  40458d:	49 89 f3             	mov    r11,rsi
  404590:	48 c1 e0 09          	shl    rax,0x9
  404594:	4c 01 d8             	add    rax,r11
  404597:	48 89 9c 24 40 01 00 	mov    QWORD PTR [rsp+0x140],rbx
  40459e:	00 
  40459f:	48 89 84 24 28 01 00 	mov    QWORD PTR [rsp+0x128],rax
  4045a6:	00 
  4045a7:	48 89 c3             	mov    rbx,rax
  4045aa:	4c 89 e8             	mov    rax,r13
  4045ad:	48 f7 d8             	neg    rax
  4045b0:	48 c1 e0 06          	shl    rax,0x6
  4045b4:	48 01 c3             	add    rbx,rax
  4045b7:	48 89 9c 24 20 01 00 	mov    QWORD PTR [rsp+0x120],rbx
  4045be:	00 
  4045bf:	48 01 c3             	add    rbx,rax
  4045c2:	48 89 9c 24 10 01 00 	mov    QWORD PTR [rsp+0x110],rbx
  4045c9:	00 
  4045ca:	48 01 c3             	add    rbx,rax
  4045cd:	48 89 9c 24 08 01 00 	mov    QWORD PTR [rsp+0x108],rbx
  4045d4:	00 
  4045d5:	48 01 c3             	add    rbx,rax
  4045d8:	48 89 9c 24 00 01 00 	mov    QWORD PTR [rsp+0x100],rbx
  4045df:	00 
  4045e0:	48 01 c3             	add    rbx,rax
  4045e3:	48 89 9c 24 f8 00 00 	mov    QWORD PTR [rsp+0xf8],rbx
  4045ea:	00 
  4045eb:	48 01 c3             	add    rbx,rax
  4045ee:	48 01 d8             	add    rax,rbx
  4045f1:	48 89 84 24 18 01 00 	mov    QWORD PTR [rsp+0x118],rax
  4045f8:	00 
  4045f9:	41 8d 40 ff          	lea    eax,[r8-0x1]
  4045fd:	48 63 75 10          	movsxd rsi,DWORD PTR [rbp+0x10]
  404601:	c1 e8 04             	shr    eax,0x4
  404604:	48 c1 e0 04          	shl    rax,0x4
  404608:	4c 8d 0c 36          	lea    r9,[rsi+rsi*1]
  40460c:	48 01 d0             	add    rax,rdx
  40460f:	48 89 9c 24 f0 00 00 	mov    QWORD PTR [rsp+0xf0],rbx
  404616:	00 
  404617:	49 8d 5c 86 40       	lea    rbx,[r14+rax*4+0x40]
  40461c:	49 8d 41 03          	lea    rax,[r9+0x3]
  404620:	49 0f af c5          	imul   rax,r13
  404624:	41 89 cf             	mov    r15d,ecx
  404627:	48 89 5c 24 a8       	mov    QWORD PTR [rsp-0x58],rbx
  40462c:	48 89 c2             	mov    rdx,rax
  40462f:	48 89 44 24 b0       	mov    QWORD PTR [rsp-0x50],rax
  404634:	49 8d 41 02          	lea    rax,[r9+0x2]
  404638:	49 0f af c5          	imul   rax,r13
  40463c:	4c 8d 34 3a          	lea    r14,[rdx+rdi*1]
  404640:	4a 8d 0c ad 00 00 00 	lea    rcx,[r13*4+0x0]
  404647:	00 
  404648:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
  40464d:	49 8d 41 04          	lea    rax,[r9+0x4]
  404651:	48 89 c3             	mov    rbx,rax
  404654:	41 8d 47 ff          	lea    eax,[r15-0x1]
  404658:	4d 89 f7             	mov    r15,r14
  40465b:	49 29 cf             	sub    r15,rcx
  40465e:	49 8d 54 24 04       	lea    rdx,[r12+0x4]
  404663:	48 89 8c 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],rcx
  40466a:	00 
  40466b:	48 89 c1             	mov    rcx,rax
  40466e:	49 8d 04 07          	lea    rax,[r15+rax*1]
  404672:	4c 89 9c 24 30 01 00 	mov    QWORD PTR [rsp+0x130],r11
  404679:	00 
  40467a:	4c 8d 1c 82          	lea    r11,[rdx+rax*4]
  40467e:	4c 89 f8             	mov    rax,r15
  404681:	4c 29 e8             	sub    rax,r13
  404684:	48 89 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rax
  40468b:	00 
  40468c:	48 01 c8             	add    rax,rcx
  40468f:	4c 89 5c 24 c8       	mov    QWORD PTR [rsp-0x38],r11
  404694:	4c 8d 1c 82          	lea    r11,[rdx+rax*4]
  404698:	48 8d 46 03          	lea    rax,[rsi+0x3]
  40469c:	49 0f af c5          	imul   rax,r13
  4046a0:	49 0f af dd          	imul   rbx,r13
  4046a4:	4c 89 5c 24 d0       	mov    QWORD PTR [rsp-0x30],r11
  4046a9:	48 89 44 24 d8       	mov    QWORD PTR [rsp-0x28],rax
  4046ae:	4c 29 e8             	sub    rax,r13
  4046b1:	4c 8d 1c 38          	lea    r11,[rax+rdi*1]
  4046b5:	48 89 5c 24 b8       	mov    QWORD PTR [rsp-0x48],rbx
  4046ba:	48 89 44 24 e0       	mov    QWORD PTR [rsp-0x20],rax
  4046bf:	4a 8d 1c d5 00 00 00 	lea    rbx,[r10*8+0x0]
  4046c6:	00 
  4046c7:	4b 8d 04 2b          	lea    rax,[r11+r13*1]
  4046cb:	48 89 9c 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],rbx
  4046d2:	00 
  4046d3:	4c 89 bc 24 90 00 00 	mov    QWORD PTR [rsp+0x90],r15
  4046da:	00 
  4046db:	4c 89 74 24 c0       	mov    QWORD PTR [rsp-0x40],r14
  4046e0:	4c 89 5c 24 e8       	mov    QWORD PTR [rsp-0x18],r11
  4046e5:	49 89 c3             	mov    r11,rax
  4046e8:	4d 29 d3             	sub    r11,r10
  4046eb:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
  4046f0:	49 8d 04 0b          	lea    rax,[r11+rcx*1]
  4046f4:	48 8d 1c 82          	lea    rbx,[rdx+rax*4]
  4046f8:	4c 89 d8             	mov    rax,r11
  4046fb:	4c 29 e8             	sub    rax,r13
  4046fe:	48 89 84 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],rax
  404705:	00 
  404706:	48 01 c8             	add    rax,rcx
  404709:	48 89 5c 24 f0       	mov    QWORD PTR [rsp-0x10],rbx
  40470e:	48 8d 1c 82          	lea    rbx,[rdx+rax*4]
  404712:	48 8b 84 24 d8 00 00 	mov    rax,QWORD PTR [rsp+0xd8]
  404719:	00 
  40471a:	48 89 5c 24 f8       	mov    QWORD PTR [rsp-0x8],rbx
  40471f:	4c 29 e8             	sub    rax,r13
  404722:	48 89 84 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],rax
  404729:	00 
  40472a:	48 01 c8             	add    rax,rcx
  40472d:	48 8d 1c 82          	lea    rbx,[rdx+rax*4]
  404731:	48 8d 04 39          	lea    rax,[rcx+rdi*1]
  404735:	48 89 1c 24          	mov    QWORD PTR [rsp],rbx
  404739:	48 8d 1c 82          	lea    rbx,[rdx+rax*4]
  40473d:	4a 8d 04 29          	lea    rax,[rcx+r13*1]
  404741:	48 89 5c 24 08       	mov    QWORD PTR [rsp+0x8],rbx
  404746:	48 8d 1c 82          	lea    rbx,[rdx+rax*4]
  40474a:	43 8d 04 40          	lea    eax,[r8+r8*2]
  40474e:	01 c0                	add    eax,eax
  404750:	48 8d 14 8a          	lea    rdx,[rdx+rcx*4]
  404754:	48 89 5c 24 10       	mov    QWORD PTR [rsp+0x10],rbx
  404759:	48 98                	cdqe   
  40475b:	48 8b 9c 24 00 02 00 	mov    rbx,QWORD PTR [rsp+0x200]
  404762:	00 
  404763:	48 89 54 24 18       	mov    QWORD PTR [rsp+0x18],rdx
  404768:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
  40476f:	00 
  404770:	4c 89 e0             	mov    rax,r12
  404773:	48 01 c3             	add    rbx,rax
  404776:	48 89 94 24 e0 00 00 	mov    QWORD PTR [rsp+0xe0],rdx
  40477d:	00 
  40477e:	48 8d 14 b5 00 00 00 	lea    rdx,[rsi*4+0x0]
  404785:	00 
  404786:	48 89 9c 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],rbx
  40478d:	00 
  40478e:	48 89 d3             	mov    rbx,rdx
  404791:	49 0f af dd          	imul   rbx,r13
  404795:	48 8b 8c 24 c0 00 00 	mov    rcx,QWORD PTR [rsp+0xc0]
  40479c:	00 
  40479d:	4c 2b 54 24 28       	sub    r10,QWORD PTR [rsp+0x28]
  4047a2:	49 01 cc             	add    r12,rcx
  4047a5:	48 01 c3             	add    rbx,rax
  4047a8:	4c 89 a4 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],r12
  4047af:	00 
  4047b0:	48 89 9c 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rbx
  4047b7:	00 
  4047b8:	49 89 c4             	mov    r12,rax
  4047bb:	48 89 cb             	mov    rbx,rcx
  4047be:	4a 8d 04 29          	lea    rax,[rcx+r13*1]
  4047c2:	48 8b 8c 24 d8 00 00 	mov    rcx,QWORD PTR [rsp+0xd8]
  4047c9:	00 
  4047ca:	4c 29 f3             	sub    rbx,r14
  4047cd:	48 01 c1             	add    rcx,rax
  4047d0:	48 8d 42 04          	lea    rax,[rdx+0x4]
  4047d4:	49 0f af c5          	imul   rax,r13
  4047d8:	48 89 8c 24 38 01 00 	mov    QWORD PTR [rsp+0x138],rcx
  4047df:	00 
  4047e0:	4c 01 e9             	add    rcx,r13
  4047e3:	49 89 c0             	mov    r8,rax
  4047e6:	48 8d 42 08          	lea    rax,[rdx+0x8]
  4047ea:	49 0f af c5          	imul   rax,r13
  4047ee:	48 89 8c 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rcx
  4047f5:	00 
  4047f6:	4d 01 e0             	add    r8,r12
  4047f9:	48 89 c1             	mov    rcx,rax
  4047fc:	4c 01 e1             	add    rcx,r12
  4047ff:	48 89 4c 24 78       	mov    QWORD PTR [rsp+0x78],rcx
  404804:	48 89 f1             	mov    rcx,rsi
  404807:	49 0f af cd          	imul   rcx,r13
  40480b:	49 8d 41 06          	lea    rax,[r9+0x6]
  40480f:	48 8b 74 24 20       	mov    rsi,QWORD PTR [rsp+0x20]
  404814:	49 8d 0c cc          	lea    rcx,[r12+rcx*8]
  404818:	48 89 4c 24 70       	mov    QWORD PTR [rsp+0x70],rcx
  40481d:	48 89 c1             	mov    rcx,rax
  404820:	49 0f af cd          	imul   rcx,r13
  404824:	4c 89 d0             	mov    rax,r10
  404827:	4c 01 e8             	add    rax,r13
  40482a:	48 89 44 24 98       	mov    QWORD PTR [rsp-0x68],rax
  40482f:	4c 01 d8             	add    rax,r11
  404832:	48 89 4c 24 68       	mov    QWORD PTR [rsp+0x68],rcx
  404837:	48 c1 e0 02          	shl    rax,0x2
  40483b:	4b 8d 0c bc          	lea    rcx,[r12+r15*4]
  40483f:	48 89 4c 24 60       	mov    QWORD PTR [rsp+0x60],rcx
  404844:	48 89 44 24 40       	mov    QWORD PTR [rsp+0x40],rax
  404849:	4c 89 f9             	mov    rcx,r15
  40484c:	4a 8d 04 2b          	lea    rax,[rbx+r13*1]
  404850:	48 01 c8             	add    rax,rcx
  404853:	4c 03 bc 24 e8 00 00 	add    r15,QWORD PTR [rsp+0xe8]
  40485a:	00 
  40485b:	49 8d 34 b4          	lea    rsi,[r12+rsi*4]
  40485f:	4c 8d 24 85 00 00 00 	lea    r12,[rax*4+0x0]
  404866:	00 
  404867:	4c 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],r8
  40486e:	00 
  40486f:	4c 89 7c 24 58       	mov    QWORD PTR [rsp+0x58],r15
  404874:	48 89 74 24 50       	mov    QWORD PTR [rsp+0x50],rsi
  404879:	48 89 5c 24 38       	mov    QWORD PTR [rsp+0x38],rbx
  40487e:	4c 89 64 24 30       	mov    QWORD PTR [rsp+0x30],r12
  404883:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
  404888:	31 f6                	xor    esi,esi
  40488a:	48 89 84 24 c0 01 00 	mov    QWORD PTR [rsp+0x1c0],rax
  404891:	00 
  404892:	48 8b 44 24 10       	mov    rax,QWORD PTR [rsp+0x10]
  404897:	45 31 ff             	xor    r15d,r15d
  40489a:	48 89 84 24 b8 01 00 	mov    QWORD PTR [rsp+0x1b8],rax
  4048a1:	00 
  4048a2:	48 8b 44 24 08       	mov    rax,QWORD PTR [rsp+0x8]
  4048a7:	31 c9                	xor    ecx,ecx
  4048a9:	48 89 84 24 b0 01 00 	mov    QWORD PTR [rsp+0x1b0],rax
  4048b0:	00 
  4048b1:	48 8b 04 24          	mov    rax,QWORD PTR [rsp]
  4048b5:	48 89 84 24 a8 01 00 	mov    QWORD PTR [rsp+0x1a8],rax
  4048bc:	00 
  4048bd:	48 8b 44 24 f8       	mov    rax,QWORD PTR [rsp-0x8]
  4048c2:	48 89 84 24 a0 01 00 	mov    QWORD PTR [rsp+0x1a0],rax
  4048c9:	00 
  4048ca:	48 8b 44 24 f0       	mov    rax,QWORD PTR [rsp-0x10]
  4048cf:	48 89 84 24 98 01 00 	mov    QWORD PTR [rsp+0x198],rax
  4048d6:	00 
  4048d7:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
  4048dc:	48 89 84 24 00 02 00 	mov    QWORD PTR [rsp+0x200],rax
  4048e3:	00 
  4048e4:	48 8b 44 24 e8       	mov    rax,QWORD PTR [rsp-0x18]
  4048e9:	48 89 84 24 f8 01 00 	mov    QWORD PTR [rsp+0x1f8],rax
  4048f0:	00 
  4048f1:	48 8b 44 24 e0       	mov    rax,QWORD PTR [rsp-0x20]
  4048f6:	48 89 84 24 f0 01 00 	mov    QWORD PTR [rsp+0x1f0],rax
  4048fd:	00 
  4048fe:	48 8b 44 24 d8       	mov    rax,QWORD PTR [rsp-0x28]
  404903:	48 89 84 24 e8 01 00 	mov    QWORD PTR [rsp+0x1e8],rax
  40490a:	00 
  40490b:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  404910:	48 89 84 24 90 01 00 	mov    QWORD PTR [rsp+0x190],rax
  404917:	00 
  404918:	48 8b 44 24 c8       	mov    rax,QWORD PTR [rsp-0x38]
  40491d:	48 89 84 24 88 01 00 	mov    QWORD PTR [rsp+0x188],rax
  404924:	00 
  404925:	48 8b 44 24 c0       	mov    rax,QWORD PTR [rsp-0x40]
  40492a:	48 89 84 24 e0 01 00 	mov    QWORD PTR [rsp+0x1e0],rax
  404931:	00 
  404932:	48 8b 44 24 b8       	mov    rax,QWORD PTR [rsp-0x48]
  404937:	48 89 84 24 d8 01 00 	mov    QWORD PTR [rsp+0x1d8],rax
  40493e:	00 
  40493f:	48 8b 44 24 20       	mov    rax,QWORD PTR [rsp+0x20]
  404944:	48 89 84 24 d0 01 00 	mov    QWORD PTR [rsp+0x1d0],rax
  40494b:	00 
  40494c:	48 8b 44 24 b0       	mov    rax,QWORD PTR [rsp-0x50]
  404951:	48 89 84 24 c8 01 00 	mov    QWORD PTR [rsp+0x1c8],rax
  404958:	00 
  404959:	c7 84 24 80 01 00 00 	mov    DWORD PTR [rsp+0x180],0x4
  404960:	04 00 00 00 
  404964:	48 8b 44 24 98       	mov    rax,QWORD PTR [rsp-0x68]
  404969:	48 03 84 24 38 01 00 	add    rax,QWORD PTR [rsp+0x138]
  404970:	00 
  404971:	48 c1 e0 02          	shl    rax,0x2
  404975:	48 89 84 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],rax
  40497c:	00 
  40497d:	8b 84 24 84 01 00 00 	mov    eax,DWORD PTR [rsp+0x184]
  404984:	85 c0                	test   eax,eax
  404986:	0f 8e f0 09 00 00    	jle    40537c <compact_s1+0xe9c>
  40498c:	4e 8d 14 69          	lea    r10,[rcx+r13*2]
  404990:	4f 8d 4c 15 00       	lea    r9,[r13+r10*1+0x0]
  404995:	4f 8d 44 0d 00       	lea    r8,[r13+r9*1+0x0]
  40499a:	4b 8d 54 05 00       	lea    rdx,[r13+r8*1+0x0]
  40499f:	48 89 94 24 70 01 00 	mov    QWORD PTR [rsp+0x170],rdx
  4049a6:	00 
  4049a7:	48 8b 44 24 48       	mov    rax,QWORD PTR [rsp+0x48]
  4049ac:	48 29 ca             	sub    rdx,rcx
  4049af:	4d 89 d6             	mov    r14,r10
  4049b2:	4d 89 cc             	mov    r12,r9
  4049b5:	4c 89 c3             	mov    rbx,r8
  4049b8:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  4049bc:	49 89 d3             	mov    r11,rdx
  4049bf:	49 29 ce             	sub    r14,rcx
  4049c2:	49 29 cc             	sub    r12,rcx
  4049c5:	48 29 cb             	sub    rbx,rcx
  4049c8:	48 89 b4 24 68 01 00 	mov    QWORD PTR [rsp+0x168],rsi
  4049cf:	00 
  4049d0:	48 8b 94 24 30 01 00 	mov    rdx,QWORD PTR [rsp+0x130]
  4049d7:	00 
  4049d8:	48 8b b4 24 c0 01 00 	mov    rsi,QWORD PTR [rsp+0x1c0]
  4049df:	00 
  4049e0:	4c 01 f8             	add    rax,r15
  4049e3:	4a 8d 3c ad 00 00 00 	lea    rdi,[r13*4+0x0]
  4049ea:	00 
  4049eb:	49 c1 e6 02          	shl    r14,0x2
  4049ef:	49 c1 e4 02          	shl    r12,0x2
  4049f3:	48 c1 e3 02          	shl    rbx,0x2
  4049f7:	49 c1 e3 02          	shl    r11,0x2
  4049fb:	c5 fc 28 c8          	vmovaps ymm1,ymm0
  4049ff:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  404a03:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  404a07:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  404a0b:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  404a0f:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  404a13:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  404a17:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  404a1b:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  404a1f:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  404a23:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  404a27:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  404a2e:	00 00 
  404a30:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  404a34:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  404a39:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  404a3e:	48 83 c2 40          	add    rdx,0x40
  404a42:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  404a47:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  404a4c:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  404a52:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  404a57:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  404a5c:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  404a62:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  404a67:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  404a6c:	c4 42 7d 18 34 04    	vbroadcastss ymm14,DWORD PTR [r12+rax*1]
  404a72:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  404a77:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  404a7c:	c4 62 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [rbx+rax*1]
  404a82:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  404a87:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  404a8c:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  404a92:	48 83 c0 04          	add    rax,0x4
  404a96:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  404a9b:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  404aa0:	48 39 c6             	cmp    rsi,rax
  404aa3:	75 8b                	jne    404a30 <compact_s1+0x550>
  404aa5:	48 8b bc 24 70 01 00 	mov    rdi,QWORD PTR [rsp+0x170]
  404aac:	00 
  404aad:	48 8b 84 24 b0 00 00 	mov    rax,QWORD PTR [rsp+0xb0]
  404ab4:	00 
  404ab5:	49 8d 5c 3d 00       	lea    rbx,[r13+rdi*1+0x0]
  404aba:	49 29 ca             	sub    r10,rcx
  404abd:	49 29 c9             	sub    r9,rcx
  404ac0:	49 29 c8             	sub    r8,rcx
  404ac3:	48 29 cf             	sub    rdi,rcx
  404ac6:	48 8b b4 24 68 01 00 	mov    rsi,QWORD PTR [rsp+0x168]
  404acd:	00 
  404ace:	48 8b 94 24 18 01 00 	mov    rdx,QWORD PTR [rsp+0x118]
  404ad5:	00 
  404ad6:	4c 8b a4 24 b8 01 00 	mov    r12,QWORD PTR [rsp+0x1b8]
  404add:	00 
  404ade:	4c 01 f8             	add    rax,r15
  404ae1:	4e 8d 1c ad 00 00 00 	lea    r11,[r13*4+0x0]
  404ae8:	00 
  404ae9:	49 c1 e2 02          	shl    r10,0x2
  404aed:	49 c1 e1 02          	shl    r9,0x2
  404af1:	49 c1 e0 02          	shl    r8,0x2
  404af5:	48 c1 e7 02          	shl    rdi,0x2
  404af9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  404b00:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  404b04:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  404b09:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  404b0e:	48 83 c2 40          	add    rdx,0x40
  404b12:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  404b17:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  404b1c:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  404b22:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  404b27:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  404b2c:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  404b32:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  404b37:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  404b3c:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  404b42:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  404b47:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  404b4c:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  404b52:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  404b57:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  404b5c:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  404b62:	48 83 c0 04          	add    rax,0x4
  404b66:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  404b6b:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  404b70:	49 39 c4             	cmp    r12,rax
  404b73:	75 8b                	jne    404b00 <compact_s1+0x620>
  404b75:	48 8b bc 24 c0 00 00 	mov    rdi,QWORD PTR [rsp+0xc0]
  404b7c:	00 
  404b7d:	49 89 d8             	mov    r8,rbx
  404b80:	49 29 f8             	sub    r8,rdi
  404b83:	4d 01 e8             	add    r8,r13
  404b86:	4f 8d 54 05 00       	lea    r10,[r13+r8*1+0x0]
  404b8b:	4f 8d 4c 15 00       	lea    r9,[r13+r10*1+0x0]
  404b90:	48 29 df             	sub    rdi,rbx
  404b93:	4b 8d 54 0d 00       	lea    rdx,[r13+r9*1+0x0]
  404b98:	4c 8d 1c 17          	lea    r11,[rdi+rdx*1]
  404b9c:	4c 01 ea             	add    rdx,r13
  404b9f:	48 01 fa             	add    rdx,rdi
  404ba2:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  404ba9:	00 
  404baa:	49 01 f8             	add    r8,rdi
  404bad:	49 01 fa             	add    r10,rdi
  404bb0:	49 01 f9             	add    r9,rdi
  404bb3:	48 8b 9c 24 b0 01 00 	mov    rbx,QWORD PTR [rsp+0x1b0]
  404bba:	00 
  404bbb:	48 8d 3c 95 00 00 00 	lea    rdi,[rdx*4+0x0]
  404bc2:	00 
  404bc3:	48 8b 94 24 f0 00 00 	mov    rdx,QWORD PTR [rsp+0xf0]
  404bca:	00 
  404bcb:	4c 01 f8             	add    rax,r15
  404bce:	49 c1 e0 02          	shl    r8,0x2
  404bd2:	49 c1 e2 02          	shl    r10,0x2
  404bd6:	49 c1 e1 02          	shl    r9,0x2
  404bda:	49 c1 e3 02          	shl    r11,0x2
  404bde:	66 90                	xchg   ax,ax
  404be0:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  404be4:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  404be9:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  404bee:	48 83 c2 40          	add    rdx,0x40
  404bf2:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  404bf7:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  404bfc:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  404c02:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  404c07:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  404c0c:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  404c12:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  404c17:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  404c1c:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  404c22:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  404c27:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  404c2c:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  404c32:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  404c37:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  404c3c:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  404c42:	48 83 c0 04          	add    rax,0x4
  404c46:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  404c4b:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  404c50:	48 39 c3             	cmp    rbx,rax
  404c53:	75 8b                	jne    404be0 <compact_s1+0x700>
  404c55:	48 8b 84 24 b8 00 00 	mov    rax,QWORD PTR [rsp+0xb8]
  404c5c:	00 
  404c5d:	4c 8b 94 24 f0 01 00 	mov    r10,QWORD PTR [rsp+0x1f0]
  404c64:	00 
  404c65:	48 8d 14 01          	lea    rdx,[rcx+rax*1]
  404c69:	48 8b 84 24 d8 00 00 	mov    rax,QWORD PTR [rsp+0xd8]
  404c70:	00 
  404c71:	4c 8b 8c 24 e8 01 00 	mov    r9,QWORD PTR [rsp+0x1e8]
  404c78:	00 
  404c79:	4c 8b 84 24 f8 01 00 	mov    r8,QWORD PTR [rsp+0x1f8]
  404c80:	00 
  404c81:	48 8b bc 24 00 02 00 	mov    rdi,QWORD PTR [rsp+0x200]
  404c88:	00 
  404c89:	4c 8d 1c 01          	lea    r11,[rcx+rax*1]
  404c8d:	48 8b 84 24 98 00 00 	mov    rax,QWORD PTR [rsp+0x98]
  404c94:	00 
  404c95:	49 29 d2             	sub    r10,rdx
  404c98:	49 29 d1             	sub    r9,rdx
  404c9b:	49 29 d0             	sub    r8,rdx
  404c9e:	48 29 d7             	sub    rdi,rdx
  404ca1:	48 8b 9c 24 a8 01 00 	mov    rbx,QWORD PTR [rsp+0x1a8]
  404ca8:	00 
  404ca9:	48 8b 94 24 f8 00 00 	mov    rdx,QWORD PTR [rsp+0xf8]
  404cb0:	00 
  404cb1:	4c 8b 64 24 40       	mov    r12,QWORD PTR [rsp+0x40]
  404cb6:	4c 01 f8             	add    rax,r15
  404cb9:	49 c1 e2 02          	shl    r10,0x2
  404cbd:	49 c1 e1 02          	shl    r9,0x2
  404cc1:	49 c1 e0 02          	shl    r8,0x2
  404cc5:	48 c1 e7 02          	shl    rdi,0x2
  404cc9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  404cd0:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  404cd4:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  404cd9:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  404cde:	48 83 c2 40          	add    rdx,0x40
  404ce2:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  404ce7:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  404cec:	c4 42 7d 18 34 04    	vbroadcastss ymm14,DWORD PTR [r12+rax*1]
  404cf2:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  404cf7:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  404cfc:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  404d02:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  404d07:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  404d0c:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  404d12:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  404d17:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  404d1c:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  404d22:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  404d27:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  404d2c:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  404d32:	48 83 c0 04          	add    rax,0x4
  404d36:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  404d3b:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  404d40:	48 39 c3             	cmp    rbx,rax
  404d43:	75 8b                	jne    404cd0 <compact_s1+0x7f0>
  404d45:	48 8b 84 24 38 01 00 	mov    rax,QWORD PTR [rsp+0x138]
  404d4c:	00 
  404d4d:	4c 8b 8c 24 f0 01 00 	mov    r9,QWORD PTR [rsp+0x1f0]
  404d54:	00 
  404d55:	4c 8b 84 24 e8 01 00 	mov    r8,QWORD PTR [rsp+0x1e8]
  404d5c:	00 
  404d5d:	48 8b bc 24 f8 01 00 	mov    rdi,QWORD PTR [rsp+0x1f8]
  404d64:	00 
  404d65:	4c 8b 94 24 00 02 00 	mov    r10,QWORD PTR [rsp+0x200]
  404d6c:	00 
  404d6d:	48 8d 1c 01          	lea    rbx,[rcx+rax*1]
  404d71:	48 8b 84 24 88 00 00 	mov    rax,QWORD PTR [rsp+0x88]
  404d78:	00 
  404d79:	4d 29 d9             	sub    r9,r11
  404d7c:	4d 29 d8             	sub    r8,r11
  404d7f:	4c 29 df             	sub    rdi,r11
  404d82:	4d 29 da             	sub    r10,r11
  404d85:	48 8b 94 24 00 01 00 	mov    rdx,QWORD PTR [rsp+0x100]
  404d8c:	00 
  404d8d:	4c 8b 9c 24 a0 01 00 	mov    r11,QWORD PTR [rsp+0x1a0]
  404d94:	00 
  404d95:	4c 8b a4 24 c8 00 00 	mov    r12,QWORD PTR [rsp+0xc8]
  404d9c:	00 
  404d9d:	4c 01 f8             	add    rax,r15
  404da0:	49 c1 e1 02          	shl    r9,0x2
  404da4:	49 c1 e0 02          	shl    r8,0x2
  404da8:	48 c1 e7 02          	shl    rdi,0x2
  404dac:	49 c1 e2 02          	shl    r10,0x2
  404db0:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  404db4:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  404db9:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  404dbe:	48 83 c2 40          	add    rdx,0x40
  404dc2:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  404dc7:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  404dcc:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  404dd2:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  404dd7:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  404ddc:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  404de2:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  404de7:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  404dec:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  404df2:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  404df7:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  404dfc:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  404e02:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  404e07:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  404e0c:	c4 42 7d 18 34 04    	vbroadcastss ymm14,DWORD PTR [r12+rax*1]
  404e12:	48 83 c0 04          	add    rax,0x4
  404e16:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  404e1b:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  404e20:	49 39 c3             	cmp    r11,rax
  404e23:	75 8b                	jne    404db0 <compact_s1+0x8d0>
  404e25:	48 8b 94 24 f0 01 00 	mov    rdx,QWORD PTR [rsp+0x1f0]
  404e2c:	00 
  404e2d:	4c 8b 9c 24 e8 01 00 	mov    r11,QWORD PTR [rsp+0x1e8]
  404e34:	00 
  404e35:	48 29 d3             	sub    rbx,rdx
  404e38:	49 89 d8             	mov    r8,rbx
  404e3b:	48 8b 9c 24 80 00 00 	mov    rbx,QWORD PTR [rsp+0x80]
  404e42:	00 
  404e43:	4c 8b 94 24 f8 01 00 	mov    r10,QWORD PTR [rsp+0x1f8]
  404e4a:	00 
  404e4b:	4c 8b 8c 24 00 02 00 	mov    r9,QWORD PTR [rsp+0x200]
  404e52:	00 
  404e53:	48 8d 3c 19          	lea    rdi,[rcx+rbx*1]
  404e57:	48 8b 44 24 78       	mov    rax,QWORD PTR [rsp+0x78]
  404e5c:	49 29 d3             	sub    r11,rdx
  404e5f:	49 29 d2             	sub    r10,rdx
  404e62:	49 29 d1             	sub    r9,rdx
  404e65:	48 29 d7             	sub    rdi,rdx
  404e68:	48 8b 9c 24 98 01 00 	mov    rbx,QWORD PTR [rsp+0x198]
  404e6f:	00 
  404e70:	48 8b 94 24 08 01 00 	mov    rdx,QWORD PTR [rsp+0x108]
  404e77:	00 
  404e78:	4c 01 f8             	add    rax,r15
  404e7b:	49 c1 e3 02          	shl    r11,0x2
  404e7f:	49 c1 e2 02          	shl    r10,0x2
  404e83:	49 c1 e1 02          	shl    r9,0x2
  404e87:	49 c1 e0 02          	shl    r8,0x2
  404e8b:	48 c1 e7 02          	shl    rdi,0x2
  404e8f:	90                   	nop
  404e90:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  404e94:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  404e99:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  404e9e:	48 83 c2 40          	add    rdx,0x40
  404ea2:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  404ea7:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  404eac:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  404eb2:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  404eb7:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  404ebc:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  404ec2:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  404ec7:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  404ecc:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  404ed2:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  404ed7:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  404edc:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  404ee2:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  404ee7:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  404eec:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  404ef2:	48 83 c0 04          	add    rax,0x4
  404ef6:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  404efb:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  404f00:	48 39 c3             	cmp    rbx,rax
  404f03:	75 8b                	jne    404e90 <compact_s1+0x9b0>
  404f05:	48 8b 84 24 a0 00 00 	mov    rax,QWORD PTR [rsp+0xa0]
  404f0c:	00 
  404f0d:	4c 8b 9c 24 d0 01 00 	mov    r11,QWORD PTR [rsp+0x1d0]
  404f14:	00 
  404f15:	48 8d 14 01          	lea    rdx,[rcx+rax*1]
  404f19:	48 8b 84 24 90 00 00 	mov    rax,QWORD PTR [rsp+0x90]
  404f20:	00 
  404f21:	4c 8b 94 24 c8 01 00 	mov    r10,QWORD PTR [rsp+0x1c8]
  404f28:	00 
  404f29:	4c 8b 8c 24 d8 01 00 	mov    r9,QWORD PTR [rsp+0x1d8]
  404f30:	00 
  404f31:	4c 8b 84 24 e0 01 00 	mov    r8,QWORD PTR [rsp+0x1e0]
  404f38:	00 
  404f39:	48 8d 3c 01          	lea    rdi,[rcx+rax*1]
  404f3d:	48 8b 44 24 70       	mov    rax,QWORD PTR [rsp+0x70]
  404f42:	49 29 d3             	sub    r11,rdx
  404f45:	49 29 d2             	sub    r10,rdx
  404f48:	49 29 d1             	sub    r9,rdx
  404f4b:	49 29 d0             	sub    r8,rdx
  404f4e:	48 8b 9c 24 90 01 00 	mov    rbx,QWORD PTR [rsp+0x190]
  404f55:	00 
  404f56:	48 8b 94 24 10 01 00 	mov    rdx,QWORD PTR [rsp+0x110]
  404f5d:	00 
  404f5e:	4c 8b 64 24 30       	mov    r12,QWORD PTR [rsp+0x30]
  404f63:	4c 01 f8             	add    rax,r15
  404f66:	49 c1 e3 02          	shl    r11,0x2
  404f6a:	49 c1 e2 02          	shl    r10,0x2
  404f6e:	49 c1 e1 02          	shl    r9,0x2
  404f72:	49 c1 e0 02          	shl    r8,0x2
  404f76:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  404f7d:	00 00 00 
  404f80:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  404f84:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  404f89:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  404f8e:	48 83 c2 40          	add    rdx,0x40
  404f92:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  404f97:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  404f9c:	c4 42 7d 18 34 04    	vbroadcastss ymm14,DWORD PTR [r12+rax*1]
  404fa2:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  404fa7:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  404fac:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  404fb2:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  404fb7:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  404fbc:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  404fc2:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  404fc7:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  404fcc:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  404fd2:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  404fd7:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  404fdc:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  404fe2:	48 83 c0 04          	add    rax,0x4
  404fe6:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  404feb:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  404ff0:	48 39 c3             	cmp    rbx,rax
  404ff3:	75 8b                	jne    404f80 <compact_s1+0xaa0>
  404ff5:	4c 8b 9c 24 d0 01 00 	mov    r11,QWORD PTR [rsp+0x1d0]
  404ffc:	00 
  404ffd:	4c 8b 94 24 c8 01 00 	mov    r10,QWORD PTR [rsp+0x1c8]
  405004:	00 
  405005:	4c 8b 8c 24 d8 01 00 	mov    r9,QWORD PTR [rsp+0x1d8]
  40500c:	00 
  40500d:	4c 8b 84 24 e0 01 00 	mov    r8,QWORD PTR [rsp+0x1e0]
  405014:	00 
  405015:	48 8b 5c 24 68       	mov    rbx,QWORD PTR [rsp+0x68]
  40501a:	49 29 fb             	sub    r11,rdi
  40501d:	49 29 fa             	sub    r10,rdi
  405020:	49 29 f9             	sub    r9,rdi
  405023:	49 29 f8             	sub    r8,rdi
  405026:	48 8b 7c 24 38       	mov    rdi,QWORD PTR [rsp+0x38]
  40502b:	48 8b 44 24 60       	mov    rax,QWORD PTR [rsp+0x60]
  405030:	48 01 df             	add    rdi,rbx
  405033:	4c 8d 24 19          	lea    r12,[rcx+rbx*1]
  405037:	48 8b 94 24 20 01 00 	mov    rdx,QWORD PTR [rsp+0x120]
  40503e:	00 
  40503f:	48 8b 9c 24 88 01 00 	mov    rbx,QWORD PTR [rsp+0x188]
  405046:	00 
  405047:	4c 01 f8             	add    rax,r15
  40504a:	49 c1 e3 02          	shl    r11,0x2
  40504e:	49 c1 e2 02          	shl    r10,0x2
  405052:	49 c1 e1 02          	shl    r9,0x2
  405056:	49 c1 e0 02          	shl    r8,0x2
  40505a:	48 c1 e7 02          	shl    rdi,0x2
  40505e:	66 90                	xchg   ax,ax
  405060:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  405064:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  405069:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  40506e:	48 83 c2 40          	add    rdx,0x40
  405072:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  405077:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  40507c:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  405082:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  405087:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  40508c:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  405092:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  405097:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  40509c:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  4050a2:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  4050a7:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  4050ac:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  4050b2:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  4050b7:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  4050bc:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  4050c2:	48 83 c0 04          	add    rax,0x4
  4050c6:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  4050cb:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  4050d0:	48 39 c3             	cmp    rbx,rax
  4050d3:	75 8b                	jne    405060 <compact_s1+0xb80>
  4050d5:	48 8b 54 24 58       	mov    rdx,QWORD PTR [rsp+0x58]
  4050da:	48 8b bc 24 d0 01 00 	mov    rdi,QWORD PTR [rsp+0x1d0]
  4050e1:	00 
  4050e2:	48 8b 9c 24 c8 01 00 	mov    rbx,QWORD PTR [rsp+0x1c8]
  4050e9:	00 
  4050ea:	4c 8b 9c 24 d8 01 00 	mov    r11,QWORD PTR [rsp+0x1d8]
  4050f1:	00 
  4050f2:	4c 8b 94 24 e0 01 00 	mov    r10,QWORD PTR [rsp+0x1e0]
  4050f9:	00 
  4050fa:	4d 89 e1             	mov    r9,r12
  4050fd:	4c 8d 04 11          	lea    r8,[rcx+rdx*1]
  405101:	48 8b 44 24 50       	mov    rax,QWORD PTR [rsp+0x50]
  405106:	48 29 fb             	sub    rbx,rdi
  405109:	49 29 fb             	sub    r11,rdi
  40510c:	49 29 fa             	sub    r10,rdi
  40510f:	49 29 f9             	sub    r9,rdi
  405112:	49 29 f8             	sub    r8,rdi
  405115:	48 8b 94 24 28 01 00 	mov    rdx,QWORD PTR [rsp+0x128]
  40511c:	00 
  40511d:	44 8b a4 24 84 01 00 	mov    r12d,DWORD PTR [rsp+0x184]
  405124:	00 
  405125:	4c 01 f8             	add    rax,r15
  405128:	48 c1 e3 02          	shl    rbx,0x2
  40512c:	49 c1 e3 02          	shl    r11,0x2
  405130:	49 c1 e2 02          	shl    r10,0x2
  405134:	49 c1 e1 02          	shl    r9,0x2
  405138:	49 c1 e0 02          	shl    r8,0x2
  40513c:	31 ff                	xor    edi,edi
  40513e:	66 90                	xchg   ax,ax
  405140:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  405144:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  405149:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  40514e:	ff c7                	inc    edi
  405150:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  405155:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  40515a:	c4 62 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [rbx+rax*1]
  405160:	48 83 c2 40          	add    rdx,0x40
  405164:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  405169:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  40516e:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  405174:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  405179:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  40517e:	c4 42 7d 18 34 02    	vbroadcastss ymm14,DWORD PTR [r10+rax*1]
  405184:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  405189:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  40518e:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  405194:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  405199:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  40519e:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  4051a4:	48 83 c0 04          	add    rax,0x4
  4051a8:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  4051ad:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  4051b2:	41 39 fc             	cmp    r12d,edi
  4051b5:	7f 89                	jg     405140 <compact_s1+0xc60>
  4051b7:	48 8b 84 24 58 01 00 	mov    rax,QWORD PTR [rsp+0x158]
  4051be:	00 
  4051bf:	48 8b 9c 24 d0 00 00 	mov    rbx,QWORD PTR [rsp+0xd0]
  4051c6:	00 
  4051c7:	c5 7c 11 1c 30       	vmovups YMMWORD PTR [rax+rsi*1],ymm11
  4051cc:	c5 7c 11 54 30 20    	vmovups YMMWORD PTR [rax+rsi*1+0x20],ymm10
  4051d2:	48 8b 84 24 78 01 00 	mov    rax,QWORD PTR [rsp+0x178]
  4051d9:	00 
  4051da:	48 01 9c 24 88 01 00 	add    QWORD PTR [rsp+0x188],rbx
  4051e1:	00 
  4051e2:	c5 7c 11 0c 30       	vmovups YMMWORD PTR [rax+rsi*1],ymm9
  4051e7:	c5 7c 11 44 30 20    	vmovups YMMWORD PTR [rax+rsi*1+0x20],ymm8
  4051ed:	48 8b 84 24 50 01 00 	mov    rax,QWORD PTR [rsp+0x150]
  4051f4:	00 
  4051f5:	48 01 9c 24 90 01 00 	add    QWORD PTR [rsp+0x190],rbx
  4051fc:	00 
  4051fd:	c5 fc 11 3c 30       	vmovups YMMWORD PTR [rax+rsi*1],ymm7
  405202:	c5 fc 11 74 30 20    	vmovups YMMWORD PTR [rax+rsi*1+0x20],ymm6
  405208:	48 8b 84 24 48 01 00 	mov    rax,QWORD PTR [rsp+0x148]
  40520f:	00 
  405210:	49 01 df             	add    r15,rbx
  405213:	c5 fc 11 2c 30       	vmovups YMMWORD PTR [rax+rsi*1],ymm5
  405218:	c5 fc 11 64 30 20    	vmovups YMMWORD PTR [rax+rsi*1+0x20],ymm4
  40521e:	48 8b 84 24 40 01 00 	mov    rax,QWORD PTR [rsp+0x140]
  405225:	00 
  405226:	c5 fc 11 1c 30       	vmovups YMMWORD PTR [rax+rsi*1],ymm3
  40522b:	c5 fc 11 54 30 20    	vmovups YMMWORD PTR [rax+rsi*1+0x20],ymm2
  405231:	48 8b 84 24 60 01 00 	mov    rax,QWORD PTR [rsp+0x160]
  405238:	00 
  405239:	c5 fc 11 0c 30       	vmovups YMMWORD PTR [rax+rsi*1],ymm1
  40523e:	c5 fc 11 44 30 20    	vmovups YMMWORD PTR [rax+rsi*1+0x20],ymm0
  405244:	48 8b 84 24 e8 00 00 	mov    rax,QWORD PTR [rsp+0xe8]
  40524b:	00 
  40524c:	48 01 84 24 c8 01 00 	add    QWORD PTR [rsp+0x1c8],rax
  405253:	00 
  405254:	48 01 84 24 d0 01 00 	add    QWORD PTR [rsp+0x1d0],rax
  40525b:	00 
  40525c:	48 01 84 24 d8 01 00 	add    QWORD PTR [rsp+0x1d8],rax
  405263:	00 
  405264:	48 01 84 24 e0 01 00 	add    QWORD PTR [rsp+0x1e0],rax
  40526b:	00 
  40526c:	48 01 c1             	add    rcx,rax
  40526f:	48 01 84 24 e8 01 00 	add    QWORD PTR [rsp+0x1e8],rax
  405276:	00 
  405277:	48 01 84 24 f0 01 00 	add    QWORD PTR [rsp+0x1f0],rax
  40527e:	00 
  40527f:	48 01 84 24 f8 01 00 	add    QWORD PTR [rsp+0x1f8],rax
  405286:	00 
  405287:	48 01 84 24 00 02 00 	add    QWORD PTR [rsp+0x200],rax
  40528e:	00 
  40528f:	48 01 9c 24 98 01 00 	add    QWORD PTR [rsp+0x198],rbx
  405296:	00 
  405297:	48 01 9c 24 a0 01 00 	add    QWORD PTR [rsp+0x1a0],rbx
  40529e:	00 
  40529f:	48 01 9c 24 a8 01 00 	add    QWORD PTR [rsp+0x1a8],rbx
  4052a6:	00 
  4052a7:	48 01 9c 24 b0 01 00 	add    QWORD PTR [rsp+0x1b0],rbx
  4052ae:	00 
  4052af:	48 01 9c 24 b8 01 00 	add    QWORD PTR [rsp+0x1b8],rbx
  4052b6:	00 
  4052b7:	48 01 9c 24 c0 01 00 	add    QWORD PTR [rsp+0x1c0],rbx
  4052be:	00 
  4052bf:	48 03 b4 24 e0 00 00 	add    rsi,QWORD PTR [rsp+0xe0]
  4052c6:	00 
  4052c7:	ff 8c 24 80 01 00 00 	dec    DWORD PTR [rsp+0x180]
  4052ce:	0f 85 a9 f6 ff ff    	jne    40497d <compact_s1+0x49d>
  4052d4:	48 83 84 24 78 01 00 	add    QWORD PTR [rsp+0x178],0x40
  4052db:	00 40 
  4052dd:	48 8b 44 24 a0       	mov    rax,QWORD PTR [rsp-0x60]
  4052e2:	48 83 84 24 58 01 00 	add    QWORD PTR [rsp+0x158],0x40
  4052e9:	00 40 
  4052eb:	48 83 84 24 50 01 00 	add    QWORD PTR [rsp+0x150],0x40
  4052f2:	00 40 
  4052f4:	48 8b 8c 24 78 01 00 	mov    rcx,QWORD PTR [rsp+0x178]
  4052fb:	00 
  4052fc:	48 83 84 24 48 01 00 	add    QWORD PTR [rsp+0x148],0x40
  405303:	00 40 
  405305:	48 83 84 24 40 01 00 	add    QWORD PTR [rsp+0x140],0x40
  40530c:	00 40 
  40530e:	48 83 84 24 60 01 00 	add    QWORD PTR [rsp+0x160],0x40
  405315:	00 40 
  405317:	48 01 84 24 28 01 00 	add    QWORD PTR [rsp+0x128],rax
  40531e:	00 
  40531f:	48 01 84 24 20 01 00 	add    QWORD PTR [rsp+0x120],rax
  405326:	00 
  405327:	48 01 84 24 10 01 00 	add    QWORD PTR [rsp+0x110],rax
  40532e:	00 
  40532f:	48 01 84 24 08 01 00 	add    QWORD PTR [rsp+0x108],rax
  405336:	00 
  405337:	48 01 84 24 00 01 00 	add    QWORD PTR [rsp+0x100],rax
  40533e:	00 
  40533f:	48 01 84 24 f8 00 00 	add    QWORD PTR [rsp+0xf8],rax
  405346:	00 
  405347:	48 01 84 24 f0 00 00 	add    QWORD PTR [rsp+0xf0],rax
  40534e:	00 
  40534f:	48 01 84 24 18 01 00 	add    QWORD PTR [rsp+0x118],rax
  405356:	00 
  405357:	48 01 84 24 30 01 00 	add    QWORD PTR [rsp+0x130],rax
  40535e:	00 
  40535f:	48 3b 4c 24 a8       	cmp    rcx,QWORD PTR [rsp-0x58]
  405364:	0f 85 19 f5 ff ff    	jne    404883 <compact_s1+0x3a3>
  40536a:	c5 f8 77             	vzeroupper 
  40536d:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  405371:	5b                   	pop    rbx
  405372:	41 5c                	pop    r12
  405374:	41 5d                	pop    r13
  405376:	41 5e                	pop    r14
  405378:	41 5f                	pop    r15
  40537a:	5d                   	pop    rbp
  40537b:	c3                   	ret    
  40537c:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  405380:	c5 fc 28 c8          	vmovaps ymm1,ymm0
  405384:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  405388:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  40538c:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  405390:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  405394:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  405398:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  40539c:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  4053a0:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  4053a4:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  4053a8:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  4053ac:	e9 06 fe ff ff       	jmp    4051b7 <compact_s1+0xcd7>
  4053b1:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  4053b8:	00 00 00 00 
  4053bc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

00000000004053c0 <compact_s2>:
  4053c0:	55                   	push   rbp
  4053c1:	48 89 e5             	mov    rbp,rsp
  4053c4:	41 57                	push   r15
  4053c6:	41 56                	push   r14
  4053c8:	41 55                	push   r13
  4053ca:	41 54                	push   r12
  4053cc:	53                   	push   rbx
  4053cd:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  4053d1:	48 81 ec 28 02 00 00 	sub    rsp,0x228
  4053d8:	48 89 7c 24 18       	mov    QWORD PTR [rsp+0x18],rdi
  4053dd:	89 8c 24 bc 01 00 00 	mov    DWORD PTR [rsp+0x1bc],ecx
  4053e4:	45 85 c0             	test   r8d,r8d
  4053e7:	0f 8e 74 0e 00 00    	jle    406261 <compact_s2+0xea1>
  4053ed:	49 89 d6             	mov    r14,rdx
  4053f0:	48 89 94 24 70 01 00 	mov    QWORD PTR [rsp+0x170],rdx
  4053f7:	00 
  4053f8:	49 63 d0             	movsxd rdx,r8d
  4053fb:	48 8d 04 95 00 00 00 	lea    rax,[rdx*4+0x0]
  405402:	00 
  405403:	4d 8d 3c 06          	lea    r15,[r14+rax*1]
  405407:	4c 89 bc 24 b0 01 00 	mov    QWORD PTR [rsp+0x1b0],r15
  40540e:	00 
  40540f:	49 01 c7             	add    r15,rax
  405412:	48 63 d9             	movsxd rbx,ecx
  405415:	4c 89 bc 24 68 01 00 	mov    QWORD PTR [rsp+0x168],r15
  40541c:	00 
  40541d:	49 01 c7             	add    r15,rax
  405420:	4c 8d 1c dd 00 00 00 	lea    r11,[rbx*8+0x0]
  405427:	00 
  405428:	4c 89 bc 24 88 01 00 	mov    QWORD PTR [rsp+0x188],r15
  40542f:	00 
  405430:	49 01 c7             	add    r15,rax
  405433:	4c 01 f8             	add    rax,r15
  405436:	4c 89 bc 24 80 01 00 	mov    QWORD PTR [rsp+0x180],r15
  40543d:	00 
  40543e:	4d 8d 3c 1b          	lea    r15,[r11+rbx*1]
  405442:	48 89 84 24 78 01 00 	mov    QWORD PTR [rsp+0x178],rax
  405449:	00 
  40544a:	4c 89 f8             	mov    rax,r15
  40544d:	48 c1 e0 06          	shl    rax,0x6
  405451:	48 89 44 24 98       	mov    QWORD PTR [rsp-0x68],rax
  405456:	48 89 d8             	mov    rax,rbx
  405459:	48 c1 e0 09          	shl    rax,0x9
  40545d:	4c 8d 24 06          	lea    r12,[rsi+rax*1]
  405461:	48 89 d8             	mov    rax,rbx
  405464:	48 f7 d8             	neg    rax
  405467:	48 c1 e0 06          	shl    rax,0x6
  40546b:	4c 89 a4 24 60 01 00 	mov    QWORD PTR [rsp+0x160],r12
  405472:	00 
  405473:	49 01 c4             	add    r12,rax
  405476:	4c 89 a4 24 58 01 00 	mov    QWORD PTR [rsp+0x158],r12
  40547d:	00 
  40547e:	49 01 c4             	add    r12,rax
  405481:	4c 89 a4 24 50 01 00 	mov    QWORD PTR [rsp+0x150],r12
  405488:	00 
  405489:	49 01 c4             	add    r12,rax
  40548c:	4c 89 a4 24 48 01 00 	mov    QWORD PTR [rsp+0x148],r12
  405493:	00 
  405494:	49 01 c4             	add    r12,rax
  405497:	4c 89 a4 24 40 01 00 	mov    QWORD PTR [rsp+0x140],r12
  40549e:	00 
  40549f:	49 01 c4             	add    r12,rax
  4054a2:	4c 89 a4 24 38 01 00 	mov    QWORD PTR [rsp+0x138],r12
  4054a9:	00 
  4054aa:	49 01 c4             	add    r12,rax
  4054ad:	4c 01 e0             	add    rax,r12
  4054b0:	48 89 84 24 28 01 00 	mov    QWORD PTR [rsp+0x128],rax
  4054b7:	00 
  4054b8:	41 8d 40 ff          	lea    eax,[r8-0x1]
  4054bc:	c1 e8 04             	shr    eax,0x4
  4054bf:	48 c1 e0 04          	shl    rax,0x4
  4054c3:	4c 8d 2c 1b          	lea    r13,[rbx+rbx*1]
  4054c7:	4c 63 4d 10          	movsxd r9,DWORD PTR [rbp+0x10]
  4054cb:	48 01 d0             	add    rax,rdx
  4054ce:	49 8d 44 86 40       	lea    rax,[r14+rax*4+0x40]
  4054d3:	49 8d 54 1d 00       	lea    rdx,[r13+rbx*1+0x0]
  4054d8:	49 89 fa             	mov    r10,rdi
  4054db:	48 89 44 24 a0       	mov    QWORD PTR [rsp-0x60],rax
  4054e0:	4b 8d 3c 09          	lea    rdi,[r9+r9*1]
  4054e4:	48 8d 04 95 00 00 00 	lea    rax,[rdx*4+0x0]
  4054eb:	00 
  4054ec:	48 89 84 24 00 01 00 	mov    QWORD PTR [rsp+0x100],rax
  4054f3:	00 
  4054f4:	48 8d 47 04          	lea    rax,[rdi+0x4]
  4054f8:	48 0f af c3          	imul   rax,rbx
  4054fc:	4c 89 a4 24 30 01 00 	mov    QWORD PTR [rsp+0x130],r12
  405503:	00 
  405504:	ff c9                	dec    ecx
  405506:	48 89 44 24 b0       	mov    QWORD PTR [rsp-0x50],rax
  40550b:	48 8d 47 02          	lea    rax,[rdi+0x2]
  40550f:	48 0f af c3          	imul   rax,rbx
  405513:	48 c1 e2 04          	shl    rdx,0x4
  405517:	48 89 b4 24 20 01 00 	mov    QWORD PTR [rsp+0x120],rsi
  40551e:	00 
  40551f:	48 89 04 24          	mov    QWORD PTR [rsp],rax
  405523:	48 8d 47 06          	lea    rax,[rdi+0x6]
  405527:	48 0f af c3          	imul   rax,rbx
  40552b:	49 8d 72 04          	lea    rsi,[r10+0x4]
  40552f:	48 89 94 24 f8 00 00 	mov    QWORD PTR [rsp+0xf8],rdx
  405536:	00 
  405537:	48 89 44 24 b8       	mov    QWORD PTR [rsp-0x48],rax
  40553c:	48 8d 47 01          	lea    rax,[rdi+0x1]
  405540:	49 89 c4             	mov    r12,rax
  405543:	4c 0f af e3          	imul   r12,rbx
  405547:	4d 89 d6             	mov    r14,r10
  40554a:	48 89 9c 24 00 02 00 	mov    QWORD PTR [rsp+0x200],rbx
  405551:	00 
  405552:	49 8d 04 0c          	lea    rax,[r12+rcx*1]
  405556:	48 8d 14 86          	lea    rdx,[rsi+rax*4]
  40555a:	4c 89 e0             	mov    rax,r12
  40555d:	48 29 d8             	sub    rax,rbx
  405560:	48 89 44 24 68       	mov    QWORD PTR [rsp+0x68],rax
  405565:	48 01 c8             	add    rax,rcx
  405568:	48 89 54 24 c0       	mov    QWORD PTR [rsp-0x40],rdx
  40556d:	48 8d 14 86          	lea    rdx,[rsi+rax*4]
  405571:	49 8d 41 02          	lea    rax,[r9+0x2]
  405575:	49 89 c2             	mov    r10,rax
  405578:	4c 0f af d3          	imul   r10,rbx
  40557c:	48 89 54 24 c8       	mov    QWORD PTR [rsp-0x38],rdx
  405581:	4c 89 bc 24 a0 01 00 	mov    QWORD PTR [rsp+0x1a0],r15
  405588:	00 
  405589:	49 8d 04 0a          	lea    rax,[r10+rcx*1]
  40558d:	48 8d 14 86          	lea    rdx,[rsi+rax*4]
  405591:	4c 89 d0             	mov    rax,r10
  405594:	48 29 d8             	sub    rax,rbx
  405597:	48 89 54 24 d0       	mov    QWORD PTR [rsp-0x30],rdx
  40559c:	48 8d 14 08          	lea    rdx,[rax+rcx*1]
  4055a0:	48 8d 14 96          	lea    rdx,[rsi+rdx*4]
  4055a4:	48 89 54 24 d8       	mov    QWORD PTR [rsp-0x28],rdx
  4055a9:	48 89 c2             	mov    rdx,rax
  4055ac:	48 29 da             	sub    rdx,rbx
  4055af:	48 8d 04 0a          	lea    rax,[rdx+rcx*1]
  4055b3:	48 8d 04 86          	lea    rax,[rsi+rax*4]
  4055b7:	48 89 44 24 e0       	mov    QWORD PTR [rsp-0x20],rax
  4055bc:	4a 8d 04 29          	lea    rax,[rcx+r13*1]
  4055c0:	48 8d 04 86          	lea    rax,[rsi+rax*4]
  4055c4:	4c 89 a4 24 a8 01 00 	mov    QWORD PTR [rsp+0x1a8],r12
  4055cb:	00 
  4055cc:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  4055d1:	48 8d 04 19          	lea    rax,[rcx+rbx*1]
  4055d5:	48 8d 04 86          	lea    rax,[rsi+rax*4]
  4055d9:	48 89 44 24 f0       	mov    QWORD PTR [rsp-0x10],rax
  4055de:	43 8d 04 40          	lea    eax,[r8+r8*2]
  4055e2:	01 c0                	add    eax,eax
  4055e4:	48 8d 0c 8e          	lea    rcx,[rsi+rcx*4]
  4055e8:	48 98                	cdqe   
  4055ea:	48 89 4c 24 f8       	mov    QWORD PTR [rsp-0x8],rcx
  4055ef:	48 8d 0c 85 00 00 00 	lea    rcx,[rax*4+0x0]
  4055f6:	00 
  4055f7:	48 89 8c 24 10 01 00 	mov    QWORD PTR [rsp+0x110],rcx
  4055fe:	00 
  4055ff:	48 8d 0c 9d 00 00 00 	lea    rcx,[rbx*4+0x0]
  405606:	00 
  405607:	49 8d 34 0e          	lea    rsi,[r14+rcx*1]
  40560b:	48 89 b4 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],rsi
  405612:	00 
  405613:	4a 8d 34 2a          	lea    rsi,[rdx+r13*1]
  405617:	4a 8d 14 2e          	lea    rdx,[rsi+r13*1]
  40561b:	48 89 94 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rdx
  405622:	00 
  405623:	4c 01 ea             	add    rdx,r13
  405626:	4d 01 f3             	add    r11,r14
  405629:	48 89 94 24 90 00 00 	mov    QWORD PTR [rsp+0x90],rdx
  405630:	00 
  405631:	4c 01 ea             	add    rdx,r13
  405634:	4c 89 9c 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],r11
  40563b:	00 
  40563c:	48 89 94 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rdx
  405643:	00 
  405644:	4e 8d 1c 2a          	lea    r11,[rdx+r13*1]
  405648:	48 89 d8             	mov    rax,rbx
  40564b:	4a 8d 14 8d 00 00 00 	lea    rdx,[r9*4+0x0]
  405652:	00 
  405653:	48 0f af c2          	imul   rax,rdx
  405657:	4c 0f af cb          	imul   r9,rbx
  40565b:	4c 89 9c 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],r11
  405662:	00 
  405663:	4c 01 f0             	add    rax,r14
  405666:	48 89 84 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],rax
  40566d:	00 
  40566e:	4c 89 d8             	mov    rax,r11
  405671:	4c 29 f8             	sub    rax,r15
  405674:	4e 8d 04 28          	lea    r8,[rax+r13*1]
  405678:	4b 8d 04 28          	lea    rax,[r8+r13*1]
  40567c:	48 89 44 24 70       	mov    QWORD PTR [rsp+0x70],rax
  405681:	4c 01 e8             	add    rax,r13
  405684:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  405689:	4c 01 e8             	add    rax,r13
  40568c:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
  405693:	00 
  405694:	4c 01 e8             	add    rax,r13
  405697:	48 89 84 24 08 01 00 	mov    QWORD PTR [rsp+0x108],rax
  40569e:	00 
  40569f:	48 8d 42 04          	lea    rax,[rdx+0x4]
  4056a3:	48 0f af c3          	imul   rax,rbx
  4056a7:	4c 01 f0             	add    rax,r14
  4056aa:	48 89 44 24 60       	mov    QWORD PTR [rsp+0x60],rax
  4056af:	48 8b 84 24 08 01 00 	mov    rax,QWORD PTR [rsp+0x108]
  4056b6:	00 
  4056b7:	4c 29 f8             	sub    rax,r15
  4056ba:	4c 01 e8             	add    rax,r13
  4056bd:	48 89 44 24 a8       	mov    QWORD PTR [rsp-0x58],rax
  4056c2:	4c 01 e8             	add    rax,r13
  4056c5:	48 89 44 24 40       	mov    QWORD PTR [rsp+0x40],rax
  4056ca:	4c 01 e8             	add    rax,r13
  4056cd:	48 89 44 24 48       	mov    QWORD PTR [rsp+0x48],rax
  4056d2:	4c 01 e8             	add    rax,r13
  4056d5:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
  4056da:	4c 01 e8             	add    rax,r13
  4056dd:	48 89 44 24 58       	mov    QWORD PTR [rsp+0x58],rax
  4056e2:	48 8d 42 08          	lea    rax,[rdx+0x8]
  4056e6:	48 0f af c3          	imul   rax,rbx
  4056ea:	48 89 c2             	mov    rdx,rax
  4056ed:	4c 01 f2             	add    rdx,r14
  4056f0:	48 8d 47 08          	lea    rax,[rdi+0x8]
  4056f4:	48 89 54 24 38       	mov    QWORD PTR [rsp+0x38],rdx
  4056f9:	48 89 c2             	mov    rdx,rax
  4056fc:	48 0f af d3          	imul   rdx,rbx
  405700:	48 8d 47 0a          	lea    rax,[rdi+0xa]
  405704:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
  405709:	48 89 c2             	mov    rdx,rax
  40570c:	48 0f af d3          	imul   rdx,rbx
  405710:	48 8d 04 19          	lea    rax,[rcx+rbx*1]
  405714:	48 01 c0             	add    rax,rax
  405717:	48 89 54 24 30       	mov    QWORD PTR [rsp+0x30],rdx
  40571c:	4b 8d 14 ce          	lea    rdx,[r14+r9*8]
  405720:	48 89 54 24 20       	mov    QWORD PTR [rsp+0x20],rdx
  405725:	4b 8d 14 6c          	lea    rdx,[r12+r13*2]
  405729:	48 89 94 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],rdx
  405730:	00 
  405731:	4c 01 ea             	add    rdx,r13
  405734:	48 89 94 24 e0 00 00 	mov    QWORD PTR [rsp+0xe0],rdx
  40573b:	00 
  40573c:	4c 01 ea             	add    rdx,r13
  40573f:	48 89 94 24 e8 00 00 	mov    QWORD PTR [rsp+0xe8],rdx
  405746:	00 
  405747:	4c 01 ea             	add    rdx,r13
  40574a:	48 89 94 24 f0 00 00 	mov    QWORD PTR [rsp+0xf0],rdx
  405751:	00 
  405752:	48 29 c2             	sub    rdx,rax
  405755:	49 8d 0c 96          	lea    rcx,[r14+rdx*4]
  405759:	48 8d 47 0c          	lea    rax,[rdi+0xc]
  40575d:	48 89 8c 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],rcx
  405764:	00 
  405765:	48 89 c1             	mov    rcx,rax
  405768:	48 0f af cb          	imul   rcx,rbx
  40576c:	48 8b 3c 24          	mov    rdi,QWORD PTR [rsp]
  405770:	49 8d 3c be          	lea    rdi,[r14+rdi*4]
  405774:	48 89 8c 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],rcx
  40577b:	00 
  40577c:	48 89 bc 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],rdi
  405783:	00 
  405784:	48 89 df             	mov    rdi,rbx
  405787:	4c 29 d3             	sub    rbx,r10
  40578a:	48 89 d9             	mov    rcx,rbx
  40578d:	48 01 f9             	add    rcx,rdi
  405790:	48 8d 04 31          	lea    rax,[rcx+rsi*1]
  405794:	4c 89 ff             	mov    rdi,r15
  405797:	4d 29 df             	sub    r15,r11
  40579a:	4c 8d 24 85 00 00 00 	lea    r12,[rax*4+0x0]
  4057a1:	00 
  4057a2:	4c 89 7c 24 08       	mov    QWORD PTR [rsp+0x8],r15
  4057a7:	4b 8d 04 07          	lea    rax,[r15+r8*1]
  4057ab:	49 89 ff             	mov    r15,rdi
  4057ae:	4c 2b bc 24 08 01 00 	sub    r15,QWORD PTR [rsp+0x108]
  4057b5:	00 
  4057b6:	48 89 4c 24 10       	mov    QWORD PTR [rsp+0x10],rcx
  4057bb:	4c 89 bc 24 18 01 00 	mov    QWORD PTR [rsp+0x118],r15
  4057c2:	00 
  4057c3:	48 8d 1c 85 00 00 00 	lea    rbx,[rax*4+0x0]
  4057ca:	00 
  4057cb:	48 8b 44 24 f8       	mov    rax,QWORD PTR [rsp-0x8]
  4057d0:	48 c7 84 24 20 02 00 	mov    QWORD PTR [rsp+0x220],0x0
  4057d7:	00 00 00 00 00 
  4057dc:	48 89 84 24 f8 01 00 	mov    QWORD PTR [rsp+0x1f8],rax
  4057e3:	00 
  4057e4:	48 8b 44 24 f0       	mov    rax,QWORD PTR [rsp-0x10]
  4057e9:	c7 84 24 b8 01 00 00 	mov    DWORD PTR [rsp+0x1b8],0x4
  4057f0:	04 00 00 00 
  4057f4:	48 89 84 24 f0 01 00 	mov    QWORD PTR [rsp+0x1f0],rax
  4057fb:	00 
  4057fc:	48 8b 44 24 e8       	mov    rax,QWORD PTR [rsp-0x18]
  405801:	31 c9                	xor    ecx,ecx
  405803:	48 89 84 24 e8 01 00 	mov    QWORD PTR [rsp+0x1e8],rax
  40580a:	00 
  40580b:	48 8b 44 24 e0       	mov    rax,QWORD PTR [rsp-0x20]
  405810:	45 31 d2             	xor    r10d,r10d
  405813:	48 89 84 24 e0 01 00 	mov    QWORD PTR [rsp+0x1e0],rax
  40581a:	00 
  40581b:	48 8b 44 24 d8       	mov    rax,QWORD PTR [rsp-0x28]
  405820:	48 89 84 24 d8 01 00 	mov    QWORD PTR [rsp+0x1d8],rax
  405827:	00 
  405828:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  40582d:	48 89 84 24 d0 01 00 	mov    QWORD PTR [rsp+0x1d0],rax
  405834:	00 
  405835:	48 8b 44 24 c8       	mov    rax,QWORD PTR [rsp-0x38]
  40583a:	48 89 84 24 c8 01 00 	mov    QWORD PTR [rsp+0x1c8],rax
  405841:	00 
  405842:	48 8b 44 24 c0       	mov    rax,QWORD PTR [rsp-0x40]
  405847:	48 89 84 24 c0 01 00 	mov    QWORD PTR [rsp+0x1c0],rax
  40584e:	00 
  40584f:	48 8b 44 24 b8       	mov    rax,QWORD PTR [rsp-0x48]
  405854:	48 89 84 24 18 02 00 	mov    QWORD PTR [rsp+0x218],rax
  40585b:	00 
  40585c:	48 8b 04 24          	mov    rax,QWORD PTR [rsp]
  405860:	48 89 84 24 10 02 00 	mov    QWORD PTR [rsp+0x210],rax
  405867:	00 
  405868:	48 8b 44 24 b0       	mov    rax,QWORD PTR [rsp-0x50]
  40586d:	48 89 84 24 08 02 00 	mov    QWORD PTR [rsp+0x208],rax
  405874:	00 
  405875:	48 8b 84 24 18 01 00 	mov    rax,QWORD PTR [rsp+0x118]
  40587c:	00 
  40587d:	48 03 44 24 a8       	add    rax,QWORD PTR [rsp-0x58]
  405882:	48 8d 3c 85 00 00 00 	lea    rdi,[rax*4+0x0]
  405889:	00 
  40588a:	8b 84 24 bc 01 00 00 	mov    eax,DWORD PTR [rsp+0x1bc]
  405891:	85 c0                	test   eax,eax
  405893:	0f 8e d7 09 00 00    	jle    406270 <compact_s2+0xeb0>
  405899:	48 8b 94 24 20 02 00 	mov    rdx,QWORD PTR [rsp+0x220]
  4058a0:	00 
  4058a1:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
  4058a6:	4e 8d 0c 6a          	lea    r9,[rdx+r13*2]
  4058aa:	4f 8d 04 29          	lea    r8,[r9+r13*1]
  4058ae:	4b 8d 34 28          	lea    rsi,[r8+r13*1]
  4058b2:	4e 8d 1c 2e          	lea    r11,[rsi+r13*1]
  4058b6:	4c 8b bc 24 00 02 00 	mov    r15,QWORD PTR [rsp+0x200]
  4058bd:	00 
  4058be:	4d 89 de             	mov    r14,r11
  4058c1:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  4058c5:	49 29 d1             	sub    r9,rdx
  4058c8:	49 29 d0             	sub    r8,rdx
  4058cb:	48 29 d6             	sub    rsi,rdx
  4058ce:	49 29 d6             	sub    r14,rdx
  4058d1:	48 89 8c 24 98 01 00 	mov    QWORD PTR [rsp+0x198],rcx
  4058d8:	00 
  4058d9:	48 8b 94 24 20 01 00 	mov    rdx,QWORD PTR [rsp+0x120]
  4058e0:	00 
  4058e1:	48 8b 8c 24 f8 01 00 	mov    rcx,QWORD PTR [rsp+0x1f8]
  4058e8:	00 
  4058e9:	4c 01 d0             	add    rax,r10
  4058ec:	49 c1 e7 03          	shl    r15,0x3
  4058f0:	49 c1 e1 02          	shl    r9,0x2
  4058f4:	49 c1 e0 02          	shl    r8,0x2
  4058f8:	48 c1 e6 02          	shl    rsi,0x2
  4058fc:	49 c1 e6 02          	shl    r14,0x2
  405900:	c5 fc 28 c8          	vmovaps ymm1,ymm0
  405904:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  405908:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  40590c:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  405910:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  405914:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  405918:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  40591c:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  405920:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  405924:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  405928:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  40592c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  405930:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  405934:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  405939:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  40593e:	48 83 c2 40          	add    rdx,0x40
  405942:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  405947:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  40594c:	c4 42 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [r15+rax*1]
  405952:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  405957:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  40595c:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  405962:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  405967:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  40596c:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  405972:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  405977:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  40597c:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  405982:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  405987:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  40598c:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  405992:	48 83 c0 04          	add    rax,0x4
  405996:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  40599b:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  4059a0:	48 39 c1             	cmp    rcx,rax
  4059a3:	75 8b                	jne    405930 <compact_s2+0x570>
  4059a5:	48 8b 94 24 a0 01 00 	mov    rdx,QWORD PTR [rsp+0x1a0]
  4059ac:	00 
  4059ad:	4d 89 d8             	mov    r8,r11
  4059b0:	49 29 d0             	sub    r8,rdx
  4059b3:	4d 01 e8             	add    r8,r13
  4059b6:	4f 8d 34 28          	lea    r14,[r8+r13*1]
  4059ba:	4f 8d 0c 2e          	lea    r9,[r14+r13*1]
  4059be:	4b 8d 34 29          	lea    rsi,[r9+r13*1]
  4059c2:	4c 29 da             	sub    rdx,r11
  4059c5:	4e 8d 3c 2e          	lea    r15,[rsi+r13*1]
  4059c9:	49 01 d1             	add    r9,rdx
  4059cc:	48 01 d6             	add    rsi,rdx
  4059cf:	49 01 d0             	add    r8,rdx
  4059d2:	49 01 d6             	add    r14,rdx
  4059d5:	48 8b 84 24 d0 00 00 	mov    rax,QWORD PTR [rsp+0xd0]
  4059dc:	00 
  4059dd:	4c 01 fa             	add    rdx,r15
  4059e0:	4e 8d 1c 8d 00 00 00 	lea    r11,[r9*4+0x0]
  4059e7:	00 
  4059e8:	48 8b 8c 24 f0 01 00 	mov    rcx,QWORD PTR [rsp+0x1f0]
  4059ef:	00 
  4059f0:	4c 8d 0c b5 00 00 00 	lea    r9,[rsi*4+0x0]
  4059f7:	00 
  4059f8:	48 8d 34 95 00 00 00 	lea    rsi,[rdx*4+0x0]
  4059ff:	00 
  405a00:	48 8b 94 24 28 01 00 	mov    rdx,QWORD PTR [rsp+0x128]
  405a07:	00 
  405a08:	4c 01 d0             	add    rax,r10
  405a0b:	49 c1 e0 02          	shl    r8,0x2
  405a0f:	49 c1 e6 02          	shl    r14,0x2
  405a13:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  405a18:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  405a1c:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  405a21:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  405a26:	48 83 c2 40          	add    rdx,0x40
  405a2a:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  405a2f:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  405a34:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  405a3a:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  405a3f:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  405a44:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  405a4a:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  405a4f:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  405a54:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  405a5a:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  405a5f:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  405a64:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  405a6a:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  405a6f:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  405a74:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  405a7a:	48 83 c0 04          	add    rax,0x4
  405a7e:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  405a83:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  405a88:	48 39 c1             	cmp    rcx,rax
  405a8b:	75 8b                	jne    405a18 <compact_s2+0x658>
  405a8d:	48 8b b4 24 a0 01 00 	mov    rsi,QWORD PTR [rsp+0x1a0]
  405a94:	00 
  405a95:	4d 89 f8             	mov    r8,r15
  405a98:	49 29 f0             	sub    r8,rsi
  405a9b:	4d 01 e8             	add    r8,r13
  405a9e:	4f 8d 5c 05 00       	lea    r11,[r13+r8*1+0x0]
  405aa3:	4f 8d 4c 1d 00       	lea    r9,[r13+r11*1+0x0]
  405aa8:	4c 29 fe             	sub    rsi,r15
  405aab:	4b 8d 54 0d 00       	lea    rdx,[r13+r9*1+0x0]
  405ab0:	4c 8d 34 16          	lea    r14,[rsi+rdx*1]
  405ab4:	4c 01 ea             	add    rdx,r13
  405ab7:	48 01 f2             	add    rdx,rsi
  405aba:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  405ac1:	00 
  405ac2:	49 01 f0             	add    r8,rsi
  405ac5:	49 01 f3             	add    r11,rsi
  405ac8:	49 01 f1             	add    r9,rsi
  405acb:	48 8b 8c 24 98 01 00 	mov    rcx,QWORD PTR [rsp+0x198]
  405ad2:	00 
  405ad3:	48 8d 34 95 00 00 00 	lea    rsi,[rdx*4+0x0]
  405ada:	00 
  405adb:	4c 8b bc 24 e8 01 00 	mov    r15,QWORD PTR [rsp+0x1e8]
  405ae2:	00 
  405ae3:	48 8b 94 24 30 01 00 	mov    rdx,QWORD PTR [rsp+0x130]
  405aea:	00 
  405aeb:	4c 01 d0             	add    rax,r10
  405aee:	49 c1 e0 02          	shl    r8,0x2
  405af2:	49 c1 e3 02          	shl    r11,0x2
  405af6:	49 c1 e1 02          	shl    r9,0x2
  405afa:	49 c1 e6 02          	shl    r14,0x2
  405afe:	66 90                	xchg   ax,ax
  405b00:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  405b04:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  405b09:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  405b0e:	48 83 c2 40          	add    rdx,0x40
  405b12:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  405b17:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  405b1c:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  405b22:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  405b27:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  405b2c:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  405b32:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  405b37:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  405b3c:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  405b42:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  405b47:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  405b4c:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  405b52:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  405b57:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  405b5c:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  405b62:	48 83 c0 04          	add    rax,0x4
  405b66:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  405b6b:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  405b70:	49 39 c7             	cmp    r15,rax
  405b73:	75 8b                	jne    405b00 <compact_s2+0x740>
  405b75:	48 8b 74 24 10       	mov    rsi,QWORD PTR [rsp+0x10]
  405b7a:	4c 8b 9c 24 88 00 00 	mov    r11,QWORD PTR [rsp+0x88]
  405b81:	00 
  405b82:	4c 8b 8c 24 90 00 00 	mov    r9,QWORD PTR [rsp+0x90]
  405b89:	00 
  405b8a:	4c 8b 84 24 98 00 00 	mov    r8,QWORD PTR [rsp+0x98]
  405b91:	00 
  405b92:	48 8b 84 24 b8 00 00 	mov    rax,QWORD PTR [rsp+0xb8]
  405b99:	00 
  405b9a:	49 01 f3             	add    r11,rsi
  405b9d:	49 01 f1             	add    r9,rsi
  405ba0:	49 01 f0             	add    r8,rsi
  405ba3:	48 8b 94 24 38 01 00 	mov    rdx,QWORD PTR [rsp+0x138]
  405baa:	00 
  405bab:	48 03 b4 24 a0 00 00 	add    rsi,QWORD PTR [rsp+0xa0]
  405bb2:	00 
  405bb3:	4c 8b b4 24 e0 01 00 	mov    r14,QWORD PTR [rsp+0x1e0]
  405bba:	00 
  405bbb:	4c 01 d0             	add    rax,r10
  405bbe:	49 c1 e3 02          	shl    r11,0x2
  405bc2:	49 c1 e1 02          	shl    r9,0x2
  405bc6:	49 c1 e0 02          	shl    r8,0x2
  405bca:	48 c1 e6 02          	shl    rsi,0x2
  405bce:	66 90                	xchg   ax,ax
  405bd0:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  405bd4:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  405bd9:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  405bde:	48 83 c2 40          	add    rdx,0x40
  405be2:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  405be7:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  405bec:	c4 42 7d 18 34 04    	vbroadcastss ymm14,DWORD PTR [r12+rax*1]
  405bf2:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  405bf7:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  405bfc:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  405c02:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  405c07:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  405c0c:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  405c12:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  405c17:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  405c1c:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  405c22:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  405c27:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  405c2c:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  405c32:	48 83 c0 04          	add    rax,0x4
  405c36:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  405c3b:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  405c40:	49 39 c6             	cmp    r14,rax
  405c43:	75 8b                	jne    405bd0 <compact_s2+0x810>
  405c45:	48 8b 74 24 08       	mov    rsi,QWORD PTR [rsp+0x8]
  405c4a:	4c 8b 5c 24 70       	mov    r11,QWORD PTR [rsp+0x70]
  405c4f:	4c 8b 4c 24 78       	mov    r9,QWORD PTR [rsp+0x78]
  405c54:	4c 8b 84 24 80 00 00 	mov    r8,QWORD PTR [rsp+0x80]
  405c5b:	00 
  405c5c:	48 8b 44 24 60       	mov    rax,QWORD PTR [rsp+0x60]
  405c61:	49 01 f3             	add    r11,rsi
  405c64:	49 01 f1             	add    r9,rsi
  405c67:	49 01 f0             	add    r8,rsi
  405c6a:	48 8b 94 24 40 01 00 	mov    rdx,QWORD PTR [rsp+0x140]
  405c71:	00 
  405c72:	48 03 b4 24 08 01 00 	add    rsi,QWORD PTR [rsp+0x108]
  405c79:	00 
  405c7a:	4c 8b b4 24 d8 01 00 	mov    r14,QWORD PTR [rsp+0x1d8]
  405c81:	00 
  405c82:	4c 01 d0             	add    rax,r10
  405c85:	49 c1 e3 02          	shl    r11,0x2
  405c89:	49 c1 e1 02          	shl    r9,0x2
  405c8d:	49 c1 e0 02          	shl    r8,0x2
  405c91:	48 c1 e6 02          	shl    rsi,0x2
  405c95:	0f 1f 00             	nop    DWORD PTR [rax]
  405c98:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  405c9c:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  405ca1:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  405ca6:	48 83 c2 40          	add    rdx,0x40
  405caa:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  405caf:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  405cb4:	c4 62 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [rbx+rax*1]
  405cba:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  405cbf:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  405cc4:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  405cca:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  405ccf:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  405cd4:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  405cda:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  405cdf:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  405ce4:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  405cea:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  405cef:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  405cf4:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  405cfa:	48 83 c0 04          	add    rax,0x4
  405cfe:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  405d03:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  405d08:	49 39 c6             	cmp    r14,rax
  405d0b:	75 8b                	jne    405c98 <compact_s2+0x8d8>
  405d0d:	48 8b b4 24 18 01 00 	mov    rsi,QWORD PTR [rsp+0x118]
  405d14:	00 
  405d15:	4c 8b 5c 24 40       	mov    r11,QWORD PTR [rsp+0x40]
  405d1a:	4c 8b 4c 24 48       	mov    r9,QWORD PTR [rsp+0x48]
  405d1f:	4c 8b 44 24 50       	mov    r8,QWORD PTR [rsp+0x50]
  405d24:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
  405d29:	49 01 f3             	add    r11,rsi
  405d2c:	49 01 f1             	add    r9,rsi
  405d2f:	49 01 f0             	add    r8,rsi
  405d32:	48 8b 94 24 48 01 00 	mov    rdx,QWORD PTR [rsp+0x148]
  405d39:	00 
  405d3a:	48 03 74 24 58       	add    rsi,QWORD PTR [rsp+0x58]
  405d3f:	4c 8b b4 24 d0 01 00 	mov    r14,QWORD PTR [rsp+0x1d0]
  405d46:	00 
  405d47:	4c 01 d0             	add    rax,r10
  405d4a:	49 c1 e3 02          	shl    r11,0x2
  405d4e:	49 c1 e1 02          	shl    r9,0x2
  405d52:	49 c1 e0 02          	shl    r8,0x2
  405d56:	48 c1 e6 02          	shl    rsi,0x2
  405d5a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  405d60:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  405d64:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  405d69:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  405d6e:	48 83 c2 40          	add    rdx,0x40
  405d72:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  405d77:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  405d7c:	c4 62 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [rdi+rax*1]
  405d82:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  405d87:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  405d8c:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  405d92:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  405d97:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  405d9c:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  405da2:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  405da7:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  405dac:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  405db2:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  405db7:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  405dbc:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  405dc2:	48 83 c0 04          	add    rax,0x4
  405dc6:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  405dcb:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  405dd0:	49 39 c6             	cmp    r14,rax
  405dd3:	75 8b                	jne    405d60 <compact_s2+0x9a0>
  405dd5:	48 8b 84 24 20 02 00 	mov    rax,QWORD PTR [rsp+0x220]
  405ddc:	00 
  405ddd:	4c 8b 7c 24 28       	mov    r15,QWORD PTR [rsp+0x28]
  405de2:	48 8b 54 24 68       	mov    rdx,QWORD PTR [rsp+0x68]
  405de7:	48 89 c6             	mov    rsi,rax
  405dea:	4c 8b b4 24 10 02 00 	mov    r14,QWORD PTR [rsp+0x210]
  405df1:	00 
  405df2:	4c 8b 9c 24 08 02 00 	mov    r11,QWORD PTR [rsp+0x208]
  405df9:	00 
  405dfa:	4c 8b 8c 24 18 02 00 	mov    r9,QWORD PTR [rsp+0x218]
  405e01:	00 
  405e02:	48 01 c2             	add    rdx,rax
  405e05:	4c 01 fe             	add    rsi,r15
  405e08:	49 29 d6             	sub    r14,rdx
  405e0b:	49 29 d3             	sub    r11,rdx
  405e0e:	49 29 d1             	sub    r9,rdx
  405e11:	48 89 b4 24 98 01 00 	mov    QWORD PTR [rsp+0x198],rsi
  405e18:	00 
  405e19:	48 8b 94 24 00 02 00 	mov    rdx,QWORD PTR [rsp+0x200]
  405e20:	00 
  405e21:	48 8b 74 24 30       	mov    rsi,QWORD PTR [rsp+0x30]
  405e26:	48 2b 94 24 a8 01 00 	sub    rdx,QWORD PTR [rsp+0x1a8]
  405e2d:	00 
  405e2e:	48 01 f0             	add    rax,rsi
  405e31:	4e 8d 04 3a          	lea    r8,[rdx+r15*1]
  405e35:	48 89 84 24 90 01 00 	mov    QWORD PTR [rsp+0x190],rax
  405e3c:	00 
  405e3d:	48 01 f2             	add    rdx,rsi
  405e40:	48 8b 44 24 20       	mov    rax,QWORD PTR [rsp+0x20]
  405e45:	48 8d 34 95 00 00 00 	lea    rsi,[rdx*4+0x0]
  405e4c:	00 
  405e4d:	4c 8b bc 24 c8 01 00 	mov    r15,QWORD PTR [rsp+0x1c8]
  405e54:	00 
  405e55:	48 8b 94 24 50 01 00 	mov    rdx,QWORD PTR [rsp+0x150]
  405e5c:	00 
  405e5d:	4c 01 d0             	add    rax,r10
  405e60:	49 c1 e6 02          	shl    r14,0x2
  405e64:	49 c1 e3 02          	shl    r11,0x2
  405e68:	49 c1 e1 02          	shl    r9,0x2
  405e6c:	49 c1 e0 02          	shl    r8,0x2
  405e70:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  405e74:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  405e79:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  405e7e:	48 83 c2 40          	add    rdx,0x40
  405e82:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  405e87:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  405e8c:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  405e92:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  405e97:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  405e9c:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  405ea2:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  405ea7:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  405eac:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  405eb2:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  405eb7:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  405ebc:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  405ec2:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  405ec7:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  405ecc:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  405ed2:	48 83 c0 04          	add    rax,0x4
  405ed6:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  405edb:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  405ee0:	49 39 c7             	cmp    r15,rax
  405ee3:	75 8b                	jne    405e70 <compact_s2+0xab0>
  405ee5:	48 8b b4 24 00 02 00 	mov    rsi,QWORD PTR [rsp+0x200]
  405eec:	00 
  405eed:	48 8b 94 24 a8 01 00 	mov    rdx,QWORD PTR [rsp+0x1a8]
  405ef4:	00 
  405ef5:	4c 8d 34 f5 00 00 00 	lea    r14,[rsi*8+0x0]
  405efc:	00 
  405efd:	4c 8b 9c 24 d8 00 00 	mov    r11,QWORD PTR [rsp+0xd8]
  405f04:	00 
  405f05:	4c 8b 8c 24 e0 00 00 	mov    r9,QWORD PTR [rsp+0xe0]
  405f0c:	00 
  405f0d:	4c 8b 84 24 e8 00 00 	mov    r8,QWORD PTR [rsp+0xe8]
  405f14:	00 
  405f15:	48 8b b4 24 f0 00 00 	mov    rsi,QWORD PTR [rsp+0xf0]
  405f1c:	00 
  405f1d:	48 8b 84 24 c8 00 00 	mov    rax,QWORD PTR [rsp+0xc8]
  405f24:	00 
  405f25:	49 29 d3             	sub    r11,rdx
  405f28:	49 29 d1             	sub    r9,rdx
  405f2b:	49 29 d0             	sub    r8,rdx
  405f2e:	48 29 d6             	sub    rsi,rdx
  405f31:	4c 8b bc 24 c0 01 00 	mov    r15,QWORD PTR [rsp+0x1c0]
  405f38:	00 
  405f39:	48 8b 94 24 58 01 00 	mov    rdx,QWORD PTR [rsp+0x158]
  405f40:	00 
  405f41:	4c 01 d0             	add    rax,r10
  405f44:	49 c1 e3 02          	shl    r11,0x2
  405f48:	49 c1 e1 02          	shl    r9,0x2
  405f4c:	49 c1 e0 02          	shl    r8,0x2
  405f50:	48 c1 e6 02          	shl    rsi,0x2
  405f54:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  405f58:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  405f5c:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  405f61:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  405f66:	48 83 c2 40          	add    rdx,0x40
  405f6a:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  405f6f:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  405f74:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  405f7a:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  405f7f:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  405f84:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  405f8a:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  405f8f:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  405f94:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  405f9a:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  405f9f:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  405fa4:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  405faa:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  405faf:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  405fb4:	c4 62 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [rsi+rax*1]
  405fba:	48 83 c0 04          	add    rax,0x4
  405fbe:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  405fc3:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  405fc8:	49 39 c7             	cmp    r15,rax
  405fcb:	75 8b                	jne    405f58 <compact_s2+0xb98>
  405fcd:	4c 8b 84 24 c0 00 00 	mov    r8,QWORD PTR [rsp+0xc0]
  405fd4:	00 
  405fd5:	48 8b b4 24 10 02 00 	mov    rsi,QWORD PTR [rsp+0x210]
  405fdc:	00 
  405fdd:	4c 8b 9c 24 98 01 00 	mov    r11,QWORD PTR [rsp+0x198]
  405fe4:	00 
  405fe5:	4c 8b bc 24 08 02 00 	mov    r15,QWORD PTR [rsp+0x208]
  405fec:	00 
  405fed:	4c 8b b4 24 18 02 00 	mov    r14,QWORD PTR [rsp+0x218]
  405ff4:	00 
  405ff5:	4c 8b 8c 24 90 01 00 	mov    r9,QWORD PTR [rsp+0x190]
  405ffc:	00 
  405ffd:	48 8b 84 24 b0 00 00 	mov    rax,QWORD PTR [rsp+0xb0]
  406004:	00 
  406005:	4c 03 84 24 20 02 00 	add    r8,QWORD PTR [rsp+0x220]
  40600c:	00 
  40600d:	49 29 f7             	sub    r15,rsi
  406010:	49 29 f6             	sub    r14,rsi
  406013:	49 29 f3             	sub    r11,rsi
  406016:	49 29 f1             	sub    r9,rsi
  406019:	49 29 f0             	sub    r8,rsi
  40601c:	48 89 8c 24 98 01 00 	mov    QWORD PTR [rsp+0x198],rcx
  406023:	00 
  406024:	48 8b 94 24 60 01 00 	mov    rdx,QWORD PTR [rsp+0x160]
  40602b:	00 
  40602c:	8b 8c 24 bc 01 00 00 	mov    ecx,DWORD PTR [rsp+0x1bc]
  406033:	4c 01 d0             	add    rax,r10
  406036:	49 c1 e7 02          	shl    r15,0x2
  40603a:	49 c1 e6 02          	shl    r14,0x2
  40603e:	49 c1 e3 02          	shl    r11,0x2
  406042:	49 c1 e1 02          	shl    r9,0x2
  406046:	49 c1 e0 02          	shl    r8,0x2
  40604a:	31 f6                	xor    esi,esi
  40604c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  406050:	c5 7c 10 2a          	vmovups ymm13,YMMWORD PTR [rdx]
  406054:	c5 7c 10 62 20       	vmovups ymm12,YMMWORD PTR [rdx+0x20]
  406059:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  40605e:	ff c6                	inc    esi
  406060:	c4 42 0d b8 dd       	vfmadd231ps ymm11,ymm14,ymm13
  406065:	c4 42 0d b8 d4       	vfmadd231ps ymm10,ymm14,ymm12
  40606a:	c4 42 7d 18 34 07    	vbroadcastss ymm14,DWORD PTR [r15+rax*1]
  406070:	48 83 c2 40          	add    rdx,0x40
  406074:	c4 42 0d b8 cd       	vfmadd231ps ymm9,ymm14,ymm13
  406079:	c4 42 0d b8 c4       	vfmadd231ps ymm8,ymm14,ymm12
  40607e:	c4 42 7d 18 34 06    	vbroadcastss ymm14,DWORD PTR [r14+rax*1]
  406084:	c4 c2 0d b8 fd       	vfmadd231ps ymm7,ymm14,ymm13
  406089:	c4 c2 0d b8 f4       	vfmadd231ps ymm6,ymm14,ymm12
  40608e:	c4 42 7d 18 34 03    	vbroadcastss ymm14,DWORD PTR [r11+rax*1]
  406094:	c4 c2 0d b8 ed       	vfmadd231ps ymm5,ymm14,ymm13
  406099:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  40609e:	c4 42 7d 18 34 01    	vbroadcastss ymm14,DWORD PTR [r9+rax*1]
  4060a4:	c4 c2 0d b8 dd       	vfmadd231ps ymm3,ymm14,ymm13
  4060a9:	c4 c2 0d b8 d4       	vfmadd231ps ymm2,ymm14,ymm12
  4060ae:	c4 42 7d 18 34 00    	vbroadcastss ymm14,DWORD PTR [r8+rax*1]
  4060b4:	48 83 c0 04          	add    rax,0x4
  4060b8:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  4060bd:	c4 c2 0d b8 c4       	vfmadd231ps ymm0,ymm14,ymm12
  4060c2:	39 f1                	cmp    ecx,esi
  4060c4:	7f 8a                	jg     406050 <compact_s2+0xc90>
  4060c6:	48 8b 8c 24 98 01 00 	mov    rcx,QWORD PTR [rsp+0x198]
  4060cd:	00 
  4060ce:	48 8b 84 24 70 01 00 	mov    rax,QWORD PTR [rsp+0x170]
  4060d5:	00 
  4060d6:	48 8b b4 24 00 01 00 	mov    rsi,QWORD PTR [rsp+0x100]
  4060dd:	00 
  4060de:	c5 7c 11 1c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm11
  4060e3:	c5 7c 11 54 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm10
  4060e9:	48 8b 84 24 b0 01 00 	mov    rax,QWORD PTR [rsp+0x1b0]
  4060f0:	00 
  4060f1:	48 01 b4 24 08 02 00 	add    QWORD PTR [rsp+0x208],rsi
  4060f8:	00 
  4060f9:	c5 7c 11 0c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm9
  4060fe:	c5 7c 11 44 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm8
  406104:	48 8b 84 24 68 01 00 	mov    rax,QWORD PTR [rsp+0x168]
  40610b:	00 
  40610c:	48 01 b4 24 10 02 00 	add    QWORD PTR [rsp+0x210],rsi
  406113:	00 
  406114:	c5 fc 11 3c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm7
  406119:	c5 fc 11 74 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm6
  40611f:	48 8b 84 24 88 01 00 	mov    rax,QWORD PTR [rsp+0x188]
  406126:	00 
  406127:	48 01 b4 24 18 02 00 	add    QWORD PTR [rsp+0x218],rsi
  40612e:	00 
  40612f:	c5 fc 11 2c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm5
  406134:	c5 fc 11 64 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm4
  40613a:	48 8b 84 24 80 01 00 	mov    rax,QWORD PTR [rsp+0x180]
  406141:	00 
  406142:	c5 fc 11 1c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm3
  406147:	c5 fc 11 54 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm2
  40614d:	48 8b 84 24 78 01 00 	mov    rax,QWORD PTR [rsp+0x178]
  406154:	00 
  406155:	c5 fc 11 0c 08       	vmovups YMMWORD PTR [rax+rcx*1],ymm1
  40615a:	c5 fc 11 44 08 20    	vmovups YMMWORD PTR [rax+rcx*1+0x20],ymm0
  406160:	48 8b 84 24 f8 00 00 	mov    rax,QWORD PTR [rsp+0xf8]
  406167:	00 
  406168:	48 01 84 24 c0 01 00 	add    QWORD PTR [rsp+0x1c0],rax
  40616f:	00 
  406170:	48 01 84 24 c8 01 00 	add    QWORD PTR [rsp+0x1c8],rax
  406177:	00 
  406178:	48 01 84 24 d0 01 00 	add    QWORD PTR [rsp+0x1d0],rax
  40617f:	00 
  406180:	49 01 c2             	add    r10,rax
  406183:	48 01 84 24 d8 01 00 	add    QWORD PTR [rsp+0x1d8],rax
  40618a:	00 
  40618b:	48 01 84 24 e0 01 00 	add    QWORD PTR [rsp+0x1e0],rax
  406192:	00 
  406193:	48 01 84 24 e8 01 00 	add    QWORD PTR [rsp+0x1e8],rax
  40619a:	00 
  40619b:	48 01 84 24 f0 01 00 	add    QWORD PTR [rsp+0x1f0],rax
  4061a2:	00 
  4061a3:	48 01 b4 24 20 02 00 	add    QWORD PTR [rsp+0x220],rsi
  4061aa:	00 
  4061ab:	48 01 84 24 f8 01 00 	add    QWORD PTR [rsp+0x1f8],rax
  4061b2:	00 
  4061b3:	48 03 8c 24 10 01 00 	add    rcx,QWORD PTR [rsp+0x110]
  4061ba:	00 
  4061bb:	ff 8c 24 b8 01 00 00 	dec    DWORD PTR [rsp+0x1b8]
  4061c2:	0f 85 c2 f6 ff ff    	jne    40588a <compact_s2+0x4ca>
  4061c8:	48 83 84 24 b0 01 00 	add    QWORD PTR [rsp+0x1b0],0x40
  4061cf:	00 40 
  4061d1:	48 8b 44 24 98       	mov    rax,QWORD PTR [rsp-0x68]
  4061d6:	48 83 84 24 70 01 00 	add    QWORD PTR [rsp+0x170],0x40
  4061dd:	00 40 
  4061df:	48 83 84 24 68 01 00 	add    QWORD PTR [rsp+0x168],0x40
  4061e6:	00 40 
  4061e8:	48 8b bc 24 b0 01 00 	mov    rdi,QWORD PTR [rsp+0x1b0]
  4061ef:	00 
  4061f0:	48 83 84 24 88 01 00 	add    QWORD PTR [rsp+0x188],0x40
  4061f7:	00 40 
  4061f9:	48 83 84 24 80 01 00 	add    QWORD PTR [rsp+0x180],0x40
  406200:	00 40 
  406202:	48 83 84 24 78 01 00 	add    QWORD PTR [rsp+0x178],0x40
  406209:	00 40 
  40620b:	48 01 84 24 60 01 00 	add    QWORD PTR [rsp+0x160],rax
  406212:	00 
  406213:	48 01 84 24 58 01 00 	add    QWORD PTR [rsp+0x158],rax
  40621a:	00 
  40621b:	48 01 84 24 50 01 00 	add    QWORD PTR [rsp+0x150],rax
  406222:	00 
  406223:	48 01 84 24 48 01 00 	add    QWORD PTR [rsp+0x148],rax
  40622a:	00 
  40622b:	48 01 84 24 40 01 00 	add    QWORD PTR [rsp+0x140],rax
  406232:	00 
  406233:	48 01 84 24 38 01 00 	add    QWORD PTR [rsp+0x138],rax
  40623a:	00 
  40623b:	48 01 84 24 30 01 00 	add    QWORD PTR [rsp+0x130],rax
  406242:	00 
  406243:	48 01 84 24 28 01 00 	add    QWORD PTR [rsp+0x128],rax
  40624a:	00 
  40624b:	48 01 84 24 20 01 00 	add    QWORD PTR [rsp+0x120],rax
  406252:	00 
  406253:	48 39 7c 24 a0       	cmp    QWORD PTR [rsp-0x60],rdi
  406258:	0f 85 6d f5 ff ff    	jne    4057cb <compact_s2+0x40b>
  40625e:	c5 f8 77             	vzeroupper 
  406261:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  406265:	5b                   	pop    rbx
  406266:	41 5c                	pop    r12
  406268:	41 5d                	pop    r13
  40626a:	41 5e                	pop    r14
  40626c:	41 5f                	pop    r15
  40626e:	5d                   	pop    rbp
  40626f:	c3                   	ret    
  406270:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  406274:	c5 fc 28 c8          	vmovaps ymm1,ymm0
  406278:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  40627c:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  406280:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  406284:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  406288:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  40628c:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  406290:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  406294:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  406298:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  40629c:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  4062a0:	e9 29 fe ff ff       	jmp    4060ce <compact_s2+0xd0e>
  4062a5:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  4062ac:	00 00 00 00 

00000000004062b0 <compact_b32_s1>:
  4062b0:	55                   	push   rbp
  4062b1:	48 89 e5             	mov    rbp,rsp
  4062b4:	41 57                	push   r15
  4062b6:	41 56                	push   r14
  4062b8:	41 55                	push   r13
  4062ba:	41 54                	push   r12
  4062bc:	53                   	push   rbx
  4062bd:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  4062c1:	48 81 ec e8 00 00 00 	sub    rsp,0xe8
  4062c8:	48 89 7c 24 70       	mov    QWORD PTR [rsp+0x70],rdi
  4062cd:	48 89 74 24 68       	mov    QWORD PTR [rsp+0x68],rsi
  4062d2:	89 8c 24 c4 00 00 00 	mov    DWORD PTR [rsp+0xc4],ecx
  4062d9:	45 85 c0             	test   r8d,r8d
  4062dc:	0f 8e dd 16 00 00    	jle    4079bf <compact_b32_s1+0x170f>
  4062e2:	48 63 d9             	movsxd rbx,ecx
  4062e5:	48 8d 04 9d 00 00 00 	lea    rax,[rbx*4+0x0]
  4062ec:	00 
  4062ed:	4d 63 e0             	movsxd r12,r8d
  4062f0:	49 89 fa             	mov    r10,rdi
  4062f3:	48 89 44 24 18       	mov    QWORD PTR [rsp+0x18],rax
  4062f8:	48 89 c7             	mov    rdi,rax
  4062fb:	48 01 d8             	add    rax,rbx
  4062fe:	4e 8d 34 a2          	lea    r14,[rdx+r12*4]
  406302:	48 89 44 24 30       	mov    QWORD PTR [rsp+0x30],rax
  406307:	48 8d 04 db          	lea    rax,[rbx+rbx*8]
  40630b:	4c 89 b4 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],r14
  406312:	00 
  406313:	49 89 c6             	mov    r14,rax
  406316:	41 8d 40 ff          	lea    eax,[r8-0x1]
  40631a:	c1 e8 04             	shr    eax,0x4
  40631d:	48 c1 e0 06          	shl    rax,0x6
  406321:	48 89 94 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],rdx
  406328:	00 
  406329:	48 8d 54 02 40       	lea    rdx,[rdx+rax*1+0x40]
  40632e:	43 8d 04 40          	lea    eax,[r8+r8*2]
  406332:	01 c0                	add    eax,eax
  406334:	4d 89 d1             	mov    r9,r10
  406337:	49 01 f9             	add    r9,rdi
  40633a:	49 89 f8             	mov    r8,rdi
  40633d:	48 98                	cdqe   
  40633f:	48 89 df             	mov    rdi,rbx
  406342:	48 c1 e7 06          	shl    rdi,0x6
  406346:	48 89 54 24 98       	mov    QWORD PTR [rsp-0x68],rdx
  40634b:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
  406352:	00 
  406353:	4c 8d 2c 1b          	lea    r13,[rbx+rbx*1]
  406357:	49 89 f7             	mov    r15,rsi
  40635a:	48 89 94 24 e0 00 00 	mov    QWORD PTR [rsp+0xe0],rdx
  406361:	00 
  406362:	48 89 fa             	mov    rdx,rdi
  406365:	4d 8d 5c 1d 00       	lea    r11,[r13+rbx*1+0x0]
  40636a:	4c 01 fa             	add    rdx,r15
  40636d:	4c 89 ff             	mov    rdi,r15
  406370:	4b 8d 34 1b          	lea    rsi,[r11+r11*1]
  406374:	4e 8d 3c dd 00 00 00 	lea    r15,[r11*8+0x0]
  40637b:	00 
  40637c:	4c 89 5c 24 08       	mov    QWORD PTR [rsp+0x8],r11
  406381:	48 89 54 24 c0       	mov    QWORD PTR [rsp-0x40],rdx
  406386:	4c 89 da             	mov    rdx,r11
  406389:	49 89 db             	mov    r11,rbx
  40638c:	49 c1 e3 07          	shl    r11,0x7
  406390:	48 63 4d 10          	movsxd rcx,DWORD PTR [rbp+0x10]
  406394:	49 01 fb             	add    r11,rdi
  406397:	4c 89 5c 24 c8       	mov    QWORD PTR [rsp-0x38],r11
  40639c:	49 89 db             	mov    r11,rbx
  40639f:	4c 0f af d9          	imul   r11,rcx
  4063a3:	48 89 d0             	mov    rax,rdx
  4063a6:	48 c1 e0 06          	shl    rax,0x6
  4063aa:	4c 89 5c 24 b8       	mov    QWORD PTR [rsp-0x48],r11
  4063af:	49 89 c3             	mov    r11,rax
  4063b2:	48 8d 41 01          	lea    rax,[rcx+0x1]
  4063b6:	48 0f af c3          	imul   rax,rbx
  4063ba:	49 01 fb             	add    r11,rdi
  4063bd:	4c 89 5c 24 d0       	mov    QWORD PTR [rsp-0x30],r11
  4063c2:	48 89 44 24 48       	mov    QWORD PTR [rsp+0x48],rax
  4063c7:	48 29 d8             	sub    rax,rbx
  4063ca:	4c 01 e8             	add    rax,r13
  4063cd:	49 89 c3             	mov    r11,rax
  4063d0:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
  4063d5:	48 8d 41 02          	lea    rax,[rcx+0x2]
  4063d9:	48 89 b4 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],rsi
  4063e0:	00 
  4063e1:	48 8d 34 09          	lea    rsi,[rcx+rcx*1]
  4063e5:	48 89 c1             	mov    rcx,rax
  4063e8:	48 8b 44 24 30       	mov    rax,QWORD PTR [rsp+0x30]
  4063ed:	48 0f af cb          	imul   rcx,rbx
  4063f1:	48 c1 e0 06          	shl    rax,0x6
  4063f5:	48 01 f8             	add    rax,rdi
  4063f8:	48 89 44 24 e0       	mov    QWORD PTR [rsp-0x20],rax
  4063fd:	4c 89 d8             	mov    rax,r11
  406400:	48 29 d8             	sub    rax,rbx
  406403:	4c 01 e8             	add    rax,r13
  406406:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
  40640b:	48 89 d0             	mov    rax,rdx
  40640e:	48 c1 e0 07          	shl    rax,0x7
  406412:	48 01 f8             	add    rax,rdi
  406415:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  40641a:	48 8d 46 01          	lea    rax,[rsi+0x1]
  40641e:	48 0f af c3          	imul   rax,rbx
  406422:	4c 89 4c 24 a0       	mov    QWORD PTR [rsp-0x60],r9
  406427:	4d 01 c1             	add    r9,r8
  40642a:	48 89 44 24 40       	mov    QWORD PTR [rsp+0x40],rax
  40642f:	48 69 c3 c0 01 00 00 	imul   rax,rbx,0x1c0
  406436:	49 c1 e6 06          	shl    r14,0x6
  40643a:	4c 89 0c 24          	mov    QWORD PTR [rsp],r9
  40643e:	48 01 f8             	add    rax,rdi
  406441:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  406446:	48 8d 46 02          	lea    rax,[rsi+0x2]
  40644a:	48 0f af c3          	imul   rax,rbx
  40644e:	48 89 4c 24 b0       	mov    QWORD PTR [rsp-0x50],rcx
  406453:	49 89 d9             	mov    r9,rbx
  406456:	48 89 d9             	mov    rcx,rbx
  406459:	48 0f af ce          	imul   rcx,rsi
  40645d:	4c 89 74 24 90       	mov    QWORD PTR [rsp-0x70],r14
  406462:	49 c1 e1 08          	shl    r9,0x8
  406466:	4d 89 e6             	mov    r14,r12
  406469:	48 89 44 24 38       	mov    QWORD PTR [rsp+0x38],rax
  40646e:	48 89 d8             	mov    rax,rbx
  406471:	49 01 f9             	add    r9,rdi
  406474:	49 c1 e6 04          	shl    r14,0x4
  406478:	48 c1 e0 09          	shl    rax,0x9
  40647c:	48 01 f8             	add    rax,rdi
  40647f:	48 89 44 24 f0       	mov    QWORD PTR [rsp-0x10],rax
  406484:	48 8d 04 0b          	lea    rax,[rbx+rcx*1]
  406488:	4c 01 e8             	add    rax,r13
  40648b:	48 89 44 24 10       	mov    QWORD PTR [rsp+0x10],rax
  406490:	49 8d 42 04          	lea    rax,[r10+0x4]
  406494:	4c 89 ac 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],r13
  40649b:	00 
  40649c:	4c 89 bc 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],r15
  4064a3:	00 
  4064a4:	4c 89 4c 24 d8       	mov    QWORD PTR [rsp-0x28],r9
  4064a9:	48 89 4c 24 a8       	mov    QWORD PTR [rsp-0x58],rcx
  4064ae:	48 c7 84 24 90 00 00 	mov    QWORD PTR [rsp+0x90],0x0
  4064b5:	00 00 00 00 00 
  4064ba:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  4064c1:	00 
  4064c2:	4d 89 e5             	mov    r13,r12
  4064c5:	49 89 df             	mov    r15,rbx
  4064c8:	4d 89 c4             	mov    r12,r8
  4064cb:	8b 84 24 c4 00 00 00 	mov    eax,DWORD PTR [rsp+0xc4]
  4064d2:	c7 84 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],0x0
  4064d9:	00 00 00 00 
  4064dd:	85 c0                	test   eax,eax
  4064df:	0f 8e a5 14 00 00    	jle    40798a <compact_b32_s1+0x16da>
  4064e5:	4c 89 bc 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],r15
  4064ec:	00 
  4064ed:	8b 84 24 88 00 00 00 	mov    eax,DWORD PTR [rsp+0x88]
  4064f4:	8d 58 20             	lea    ebx,[rax+0x20]
  4064f7:	8b 84 24 c4 00 00 00 	mov    eax,DWORD PTR [rsp+0xc4]
  4064fe:	89 9c 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],ebx
  406505:	39 d8                	cmp    eax,ebx
  406507:	0f 4e d8             	cmovle ebx,eax
  40650a:	48 8b 44 24 08       	mov    rax,QWORD PTR [rsp+0x8]
  40650f:	c7 84 24 c0 00 00 00 	mov    DWORD PTR [rsp+0xc0],0x4
  406516:	04 00 00 00 
  40651a:	48 89 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],rax
  406521:	00 
  406522:	4c 8b 84 24 a0 00 00 	mov    r8,QWORD PTR [rsp+0xa0]
  406529:	00 
  40652a:	48 8b bc 24 a8 00 00 	mov    rdi,QWORD PTR [rsp+0xa8]
  406531:	00 
  406532:	45 31 ff             	xor    r15d,r15d
  406535:	8b 84 24 88 00 00 00 	mov    eax,DWORD PTR [rsp+0x88]
  40653c:	85 c0                	test   eax,eax
  40653e:	0f 84 8a 14 00 00    	je     4079ce <compact_b32_s1+0x171e>
  406544:	c5 7c 10 37          	vmovups ymm14,YMMWORD PTR [rdi]
  406548:	c5 7c 10 6f 20       	vmovups ymm13,YMMWORD PTR [rdi+0x20]
  40654d:	c4 41 7c 10 20       	vmovups ymm12,YMMWORD PTR [r8]
  406552:	c4 41 7c 10 58 20    	vmovups ymm11,YMMWORD PTR [r8+0x20]
  406558:	c4 21 7c 10 14 ef    	vmovups ymm10,YMMWORD PTR [rdi+r13*8]
  40655e:	c4 21 7c 10 4c ef 20 	vmovups ymm9,YMMWORD PTR [rdi+r13*8+0x20]
  406565:	c4 01 7c 10 04 e8    	vmovups ymm8,YMMWORD PTR [r8+r13*8]
  40656b:	c4 81 7c 10 7c e8 20 	vmovups ymm7,YMMWORD PTR [r8+r13*8+0x20]
  406572:	c4 a1 7c 10 34 37    	vmovups ymm6,YMMWORD PTR [rdi+r14*1]
  406578:	c4 a1 7c 10 6c 37 20 	vmovups ymm5,YMMWORD PTR [rdi+r14*1+0x20]
  40657f:	c4 81 7c 10 24 30    	vmovups ymm4,YMMWORD PTR [r8+r14*1]
  406585:	c4 81 7c 10 5c 30 20 	vmovups ymm3,YMMWORD PTR [r8+r14*1+0x20]
  40658c:	89 c1                	mov    ecx,eax
  40658e:	39 c3                	cmp    ebx,eax
  406590:	0f 8e db 00 00 00    	jle    406671 <compact_b32_s1+0x3c1>
  406596:	4c 8b 94 24 b0 00 00 	mov    r10,QWORD PTR [rsp+0xb0]
  40659d:	00 
  40659e:	4c 8b 9c 24 b8 00 00 	mov    r11,QWORD PTR [rsp+0xb8]
  4065a5:	00 
  4065a6:	4c 89 d6             	mov    rsi,r10
  4065a9:	48 63 c1             	movsxd rax,ecx
  4065ac:	4c 8b 4c 24 70       	mov    r9,QWORD PTR [rsp+0x70]
  4065b1:	4c 01 de             	add    rsi,r11
  4065b4:	48 89 c2             	mov    rdx,rax
  4065b7:	4c 01 f8             	add    rax,r15
  4065ba:	48 c1 e2 06          	shl    rdx,0x6
  4065be:	49 8d 04 81          	lea    rax,[r9+rax*4]
  4065c2:	49 89 f1             	mov    r9,rsi
  4065c5:	48 03 b4 24 b8 00 00 	add    rsi,QWORD PTR [rsp+0xb8]
  4065cc:	00 
  4065cd:	48 03 94 24 90 00 00 	add    rdx,QWORD PTR [rsp+0x90]
  4065d4:	00 
  4065d5:	4d 29 fa             	sub    r10,r15
  4065d8:	4d 29 f9             	sub    r9,r15
  4065db:	4c 29 fe             	sub    rsi,r15
  4065de:	48 03 54 24 68       	add    rdx,QWORD PTR [rsp+0x68]
  4065e3:	49 c1 e3 03          	shl    r11,0x3
  4065e7:	49 c1 e2 02          	shl    r10,0x2
  4065eb:	49 c1 e1 02          	shl    r9,0x2
  4065ef:	48 c1 e6 02          	shl    rsi,0x2
  4065f3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  4065f8:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  4065fc:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  406601:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  406606:	ff c1                	inc    ecx
  406608:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  40660d:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  406612:	c4 a2 7d 18 14 20    	vbroadcastss ymm2,DWORD PTR [rax+r12*1]
  406618:	48 83 c2 40          	add    rdx,0x40
  40661c:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  406621:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  406626:	c4 a2 7d 18 14 18    	vbroadcastss ymm2,DWORD PTR [rax+r11*1]
  40662c:	48 83 c0 04          	add    rax,0x4
  406630:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  406635:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  40663a:	c4 a2 7d 18 54 10 fc 	vbroadcastss ymm2,DWORD PTR [rax+r10*1-0x4]
  406641:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  406646:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  40664b:	c4 a2 7d 18 54 08 fc 	vbroadcastss ymm2,DWORD PTR [rax+r9*1-0x4]
  406652:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  406657:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  40665c:	c4 e2 7d 18 54 30 fc 	vbroadcastss ymm2,DWORD PTR [rax+rsi*1-0x4]
  406663:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  406668:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  40666d:	39 cb                	cmp    ebx,ecx
  40666f:	7f 87                	jg     4065f8 <compact_b32_s1+0x348>
  406671:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  406678:	00 
  406679:	c5 7c 11 37          	vmovups YMMWORD PTR [rdi],ymm14
  40667d:	c5 7c 11 6f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm13
  406682:	c4 41 7c 11 20       	vmovups YMMWORD PTR [r8],ymm12
  406687:	c4 41 7c 11 58 20    	vmovups YMMWORD PTR [r8+0x20],ymm11
  40668d:	c4 21 7c 11 14 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm10
  406693:	c4 21 7c 11 4c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm9
  40669a:	c4 01 7c 11 04 e8    	vmovups YMMWORD PTR [r8+r13*8],ymm8
  4066a0:	c4 81 7c 11 7c e8 20 	vmovups YMMWORD PTR [r8+r13*8+0x20],ymm7
  4066a7:	c4 a1 7c 11 34 37    	vmovups YMMWORD PTR [rdi+r14*1],ymm6
  4066ad:	c4 a1 7c 11 6c 37 20 	vmovups YMMWORD PTR [rdi+r14*1+0x20],ymm5
  4066b4:	48 01 c7             	add    rdi,rax
  4066b7:	c4 81 7c 11 24 30    	vmovups YMMWORD PTR [r8+r14*1],ymm4
  4066bd:	c4 81 7c 11 5c 30 20 	vmovups YMMWORD PTR [r8+r14*1+0x20],ymm3
  4066c4:	49 01 c0             	add    r8,rax
  4066c7:	48 8b 84 24 d8 00 00 	mov    rax,QWORD PTR [rsp+0xd8]
  4066ce:	00 
  4066cf:	49 01 c7             	add    r15,rax
  4066d2:	48 01 84 24 b0 00 00 	add    QWORD PTR [rsp+0xb0],rax
  4066d9:	00 
  4066da:	ff 8c 24 c0 00 00 00 	dec    DWORD PTR [rsp+0xc0]
  4066e1:	0f 85 4e fe ff ff    	jne    406535 <compact_b32_s1+0x285>
  4066e7:	8b 84 24 80 00 00 00 	mov    eax,DWORD PTR [rsp+0x80]
  4066ee:	89 84 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],eax
  4066f5:	39 84 24 c4 00 00 00 	cmp    DWORD PTR [rsp+0xc4],eax
  4066fc:	0f 8f f2 fd ff ff    	jg     4064f4 <compact_b32_s1+0x244>
  406702:	48 8b 44 24 c0       	mov    rax,QWORD PTR [rsp-0x40]
  406707:	4c 8b bc 24 b8 00 00 	mov    r15,QWORD PTR [rsp+0xb8]
  40670e:	00 
  40670f:	48 03 84 24 90 00 00 	add    rax,QWORD PTR [rsp+0x90]
  406716:	00 
  406717:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  40671c:	48 8b 44 24 a0       	mov    rax,QWORD PTR [rsp-0x60]
  406721:	4c 89 7c 24 60       	mov    QWORD PTR [rsp+0x60],r15
  406726:	48 89 44 24 58       	mov    QWORD PTR [rsp+0x58],rax
  40672b:	4c 89 bc 24 80 00 00 	mov    QWORD PTR [rsp+0x80],r15
  406732:	00 
  406733:	8b 84 24 c0 00 00 00 	mov    eax,DWORD PTR [rsp+0xc0]
  40673a:	8b bc 24 c4 00 00 00 	mov    edi,DWORD PTR [rsp+0xc4]
  406741:	8d 58 20             	lea    ebx,[rax+0x20]
  406744:	39 df                	cmp    edi,ebx
  406746:	89 5c 24 54          	mov    DWORD PTR [rsp+0x54],ebx
  40674a:	0f 4e df             	cmovle ebx,edi
  40674d:	f7 d0                	not    eax
  40674f:	01 d8                	add    eax,ebx
  406751:	89 9c 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],ebx
  406758:	48 8b 9c 24 98 00 00 	mov    rbx,QWORD PTR [rsp+0x98]
  40675f:	00 
  406760:	48 03 44 24 60       	add    rax,QWORD PTR [rsp+0x60]
  406765:	4c 8d 14 83          	lea    r10,[rbx+rax*4]
  406769:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
  40676e:	c7 84 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],0x4
  406775:	04 00 00 00 
  406779:	48 89 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],rax
  406780:	00 
  406781:	4c 8b 7c 24 18       	mov    r15,QWORD PTR [rsp+0x18]
  406786:	48 8b 9c 24 80 00 00 	mov    rbx,QWORD PTR [rsp+0x80]
  40678d:	00 
  40678e:	48 8b bc 24 a0 00 00 	mov    rdi,QWORD PTR [rsp+0xa0]
  406795:	00 
  406796:	48 8b b4 24 a8 00 00 	mov    rsi,QWORD PTR [rsp+0xa8]
  40679d:	00 
  40679e:	8b 8c 24 88 00 00 00 	mov    ecx,DWORD PTR [rsp+0x88]
  4067a5:	c5 7c 10 36          	vmovups ymm14,YMMWORD PTR [rsi]
  4067a9:	c5 7c 10 6e 20       	vmovups ymm13,YMMWORD PTR [rsi+0x20]
  4067ae:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  4067b2:	c5 7c 10 5f 20       	vmovups ymm11,YMMWORD PTR [rdi+0x20]
  4067b7:	c4 21 7c 10 14 ee    	vmovups ymm10,YMMWORD PTR [rsi+r13*8]
  4067bd:	c4 21 7c 10 4c ee 20 	vmovups ymm9,YMMWORD PTR [rsi+r13*8+0x20]
  4067c4:	c4 21 7c 10 04 ef    	vmovups ymm8,YMMWORD PTR [rdi+r13*8]
  4067ca:	c4 a1 7c 10 7c ef 20 	vmovups ymm7,YMMWORD PTR [rdi+r13*8+0x20]
  4067d1:	c4 a1 7c 10 34 36    	vmovups ymm6,YMMWORD PTR [rsi+r14*1]
  4067d7:	c4 a1 7c 10 6c 36 20 	vmovups ymm5,YMMWORD PTR [rsi+r14*1+0x20]
  4067de:	c4 a1 7c 10 24 37    	vmovups ymm4,YMMWORD PTR [rdi+r14*1]
  4067e4:	c4 a1 7c 10 5c 37 20 	vmovups ymm3,YMMWORD PTR [rdi+r14*1+0x20]
  4067eb:	39 8c 24 c0 00 00 00 	cmp    DWORD PTR [rsp+0xc0],ecx
  4067f2:	0f 8d c2 00 00 00    	jge    4068ba <compact_b32_s1+0x60a>
  4067f8:	48 8b 8c 24 80 00 00 	mov    rcx,QWORD PTR [rsp+0x80]
  4067ff:	00 
  406800:	4d 89 f9             	mov    r9,r15
  406803:	49 8d 04 0f          	lea    rax,[r15+rcx*1]
  406807:	49 89 c0             	mov    r8,rax
  40680a:	48 01 c8             	add    rax,rcx
  40680d:	48 29 d8             	sub    rax,rbx
  406810:	4c 8d 1c cd 00 00 00 	lea    r11,[rcx*8+0x0]
  406817:	00 
  406818:	49 29 d9             	sub    r9,rbx
  40681b:	49 29 d8             	sub    r8,rbx
  40681e:	48 8d 0c 85 00 00 00 	lea    rcx,[rax*4+0x0]
  406825:	00 
  406826:	48 8b 54 24 78       	mov    rdx,QWORD PTR [rsp+0x78]
  40682b:	48 8b 84 24 b0 00 00 	mov    rax,QWORD PTR [rsp+0xb0]
  406832:	00 
  406833:	49 c1 e1 02          	shl    r9,0x2
  406837:	49 c1 e0 02          	shl    r8,0x2
  40683b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  406840:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  406844:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  406849:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40684e:	48 83 c0 04          	add    rax,0x4
  406852:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  406857:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40685c:	c4 a2 7d 18 54 20 fc 	vbroadcastss ymm2,DWORD PTR [rax+r12*1-0x4]
  406863:	48 83 c2 40          	add    rdx,0x40
  406867:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  40686c:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  406871:	c4 a2 7d 18 54 18 fc 	vbroadcastss ymm2,DWORD PTR [rax+r11*1-0x4]
  406878:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  40687d:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  406882:	c4 a2 7d 18 54 08 fc 	vbroadcastss ymm2,DWORD PTR [rax+r9*1-0x4]
  406889:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  40688e:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  406893:	c4 a2 7d 18 54 00 fc 	vbroadcastss ymm2,DWORD PTR [rax+r8*1-0x4]
  40689a:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  40689f:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  4068a4:	c4 e2 7d 18 54 08 fc 	vbroadcastss ymm2,DWORD PTR [rax+rcx*1-0x4]
  4068ab:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  4068b0:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  4068b5:	4c 39 d0             	cmp    rax,r10
  4068b8:	75 86                	jne    406840 <compact_b32_s1+0x590>
  4068ba:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  4068c1:	00 
  4068c2:	c5 7c 11 36          	vmovups YMMWORD PTR [rsi],ymm14
  4068c6:	c5 7c 11 6e 20       	vmovups YMMWORD PTR [rsi+0x20],ymm13
  4068cb:	48 8b 8c 24 d0 00 00 	mov    rcx,QWORD PTR [rsp+0xd0]
  4068d2:	00 
  4068d3:	c5 7c 11 27          	vmovups YMMWORD PTR [rdi],ymm12
  4068d7:	c5 7c 11 5f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm11
  4068dc:	c4 21 7c 11 14 ee    	vmovups YMMWORD PTR [rsi+r13*8],ymm10
  4068e2:	c4 21 7c 11 4c ee 20 	vmovups YMMWORD PTR [rsi+r13*8+0x20],ymm9
  4068e9:	c4 21 7c 11 04 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm8
  4068ef:	c4 a1 7c 11 7c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm7
  4068f6:	c4 a1 7c 11 34 36    	vmovups YMMWORD PTR [rsi+r14*1],ymm6
  4068fc:	c4 a1 7c 11 6c 36 20 	vmovups YMMWORD PTR [rsi+r14*1+0x20],ymm5
  406903:	48 01 c6             	add    rsi,rax
  406906:	c4 a1 7c 11 24 37    	vmovups YMMWORD PTR [rdi+r14*1],ymm4
  40690c:	c4 a1 7c 11 5c 37 20 	vmovups YMMWORD PTR [rdi+r14*1+0x20],ymm3
  406913:	48 01 c7             	add    rdi,rax
  406916:	48 8b 84 24 d8 00 00 	mov    rax,QWORD PTR [rsp+0xd8]
  40691d:	00 
  40691e:	48 01 8c 24 b0 00 00 	add    QWORD PTR [rsp+0xb0],rcx
  406925:	00 
  406926:	48 01 c3             	add    rbx,rax
  406929:	49 01 c7             	add    r15,rax
  40692c:	49 01 ca             	add    r10,rcx
  40692f:	ff 8c 24 b8 00 00 00 	dec    DWORD PTR [rsp+0xb8]
  406936:	0f 85 62 fe ff ff    	jne    40679e <compact_b32_s1+0x4ee>
  40693c:	8b 44 24 54          	mov    eax,DWORD PTR [rsp+0x54]
  406940:	48 83 44 24 60 20    	add    QWORD PTR [rsp+0x60],0x20
  406946:	48 83 6c 24 58 80    	sub    QWORD PTR [rsp+0x58],0xffffffffffffff80
  40694c:	48 81 44 24 78 00 08 	add    QWORD PTR [rsp+0x78],0x800
  406953:	00 00 
  406955:	89 84 24 c0 00 00 00 	mov    DWORD PTR [rsp+0xc0],eax
  40695c:	39 84 24 c4 00 00 00 	cmp    DWORD PTR [rsp+0xc4],eax
  406963:	0f 8f ca fd ff ff    	jg     406733 <compact_b32_s1+0x483>
  406969:	48 8b 44 24 c8       	mov    rax,QWORD PTR [rsp-0x38]
  40696e:	4c 8b bc 24 80 00 00 	mov    r15,QWORD PTR [rsp+0x80]
  406975:	00 
  406976:	48 03 84 24 90 00 00 	add    rax,QWORD PTR [rsp+0x90]
  40697d:	00 
  40697e:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
  406985:	00 
  406986:	48 8b 04 24          	mov    rax,QWORD PTR [rsp]
  40698a:	4c 89 7c 24 78       	mov    QWORD PTR [rsp+0x78],r15
  40698f:	48 89 44 24 60       	mov    QWORD PTR [rsp+0x60],rax
  406994:	48 8b 84 24 c8 00 00 	mov    rax,QWORD PTR [rsp+0xc8]
  40699b:	00 
  40699c:	48 89 44 24 58       	mov    QWORD PTR [rsp+0x58],rax
  4069a1:	8b 84 24 b8 00 00 00 	mov    eax,DWORD PTR [rsp+0xb8]
  4069a8:	8b bc 24 c4 00 00 00 	mov    edi,DWORD PTR [rsp+0xc4]
  4069af:	8d 58 20             	lea    ebx,[rax+0x20]
  4069b2:	39 df                	cmp    edi,ebx
  4069b4:	89 5c 24 54          	mov    DWORD PTR [rsp+0x54],ebx
  4069b8:	0f 4e df             	cmovle ebx,edi
  4069bb:	f7 d0                	not    eax
  4069bd:	01 d8                	add    eax,ebx
  4069bf:	89 9c 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],ebx
  4069c6:	48 8b 9c 24 98 00 00 	mov    rbx,QWORD PTR [rsp+0x98]
  4069cd:	00 
  4069ce:	48 03 44 24 58       	add    rax,QWORD PTR [rsp+0x58]
  4069d3:	4c 8d 14 83          	lea    r10,[rbx+rax*4]
  4069d7:	48 8b 44 24 60       	mov    rax,QWORD PTR [rsp+0x60]
  4069dc:	c7 84 24 c0 00 00 00 	mov    DWORD PTR [rsp+0xc0],0x4
  4069e3:	04 00 00 00 
  4069e7:	48 89 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],rax
  4069ee:	00 
  4069ef:	4c 8b 7c 24 30       	mov    r15,QWORD PTR [rsp+0x30]
  4069f4:	48 8b 9c 24 c8 00 00 	mov    rbx,QWORD PTR [rsp+0xc8]
  4069fb:	00 
  4069fc:	48 8b bc 24 a0 00 00 	mov    rdi,QWORD PTR [rsp+0xa0]
  406a03:	00 
  406a04:	48 8b b4 24 a8 00 00 	mov    rsi,QWORD PTR [rsp+0xa8]
  406a0b:	00 
  406a0c:	8b 8c 24 88 00 00 00 	mov    ecx,DWORD PTR [rsp+0x88]
  406a13:	c5 7c 10 36          	vmovups ymm14,YMMWORD PTR [rsi]
  406a17:	c5 7c 10 6e 20       	vmovups ymm13,YMMWORD PTR [rsi+0x20]
  406a1c:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  406a20:	c5 7c 10 5f 20       	vmovups ymm11,YMMWORD PTR [rdi+0x20]
  406a25:	c4 21 7c 10 14 ee    	vmovups ymm10,YMMWORD PTR [rsi+r13*8]
  406a2b:	c4 21 7c 10 4c ee 20 	vmovups ymm9,YMMWORD PTR [rsi+r13*8+0x20]
  406a32:	c4 21 7c 10 04 ef    	vmovups ymm8,YMMWORD PTR [rdi+r13*8]
  406a38:	c4 a1 7c 10 7c ef 20 	vmovups ymm7,YMMWORD PTR [rdi+r13*8+0x20]
  406a3f:	c4 a1 7c 10 34 36    	vmovups ymm6,YMMWORD PTR [rsi+r14*1]
  406a45:	c4 a1 7c 10 6c 36 20 	vmovups ymm5,YMMWORD PTR [rsi+r14*1+0x20]
  406a4c:	c4 a1 7c 10 24 37    	vmovups ymm4,YMMWORD PTR [rdi+r14*1]
  406a52:	c4 a1 7c 10 5c 37 20 	vmovups ymm3,YMMWORD PTR [rdi+r14*1+0x20]
  406a59:	39 8c 24 b8 00 00 00 	cmp    DWORD PTR [rsp+0xb8],ecx
  406a60:	0f 8d bf 00 00 00    	jge    406b25 <compact_b32_s1+0x875>
  406a66:	48 8b 4c 24 78       	mov    rcx,QWORD PTR [rsp+0x78]
  406a6b:	4d 89 f9             	mov    r9,r15
  406a6e:	49 8d 04 0f          	lea    rax,[r15+rcx*1]
  406a72:	49 89 c0             	mov    r8,rax
  406a75:	48 01 c8             	add    rax,rcx
  406a78:	48 29 d8             	sub    rax,rbx
  406a7b:	4c 8d 1c cd 00 00 00 	lea    r11,[rcx*8+0x0]
  406a82:	00 
  406a83:	49 29 d9             	sub    r9,rbx
  406a86:	49 29 d8             	sub    r8,rbx
  406a89:	48 8d 0c 85 00 00 00 	lea    rcx,[rax*4+0x0]
  406a90:	00 
  406a91:	48 8b 94 24 80 00 00 	mov    rdx,QWORD PTR [rsp+0x80]
  406a98:	00 
  406a99:	48 8b 84 24 b0 00 00 	mov    rax,QWORD PTR [rsp+0xb0]
  406aa0:	00 
  406aa1:	49 c1 e1 02          	shl    r9,0x2
  406aa5:	49 c1 e0 02          	shl    r8,0x2
  406aa9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  406ab0:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  406ab4:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  406ab9:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  406abe:	48 83 c2 40          	add    rdx,0x40
  406ac2:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  406ac7:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  406acc:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  406ad2:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  406ad7:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  406adc:	c4 c2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [r11+rax*1]
  406ae2:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  406ae7:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  406aec:	c4 c2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [r9+rax*1]
  406af2:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  406af7:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  406afc:	c4 c2 7d 18 14 00    	vbroadcastss ymm2,DWORD PTR [r8+rax*1]
  406b02:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  406b07:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  406b0c:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  406b12:	48 83 c0 04          	add    rax,0x4
  406b16:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  406b1b:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  406b20:	49 39 c2             	cmp    r10,rax
  406b23:	75 8b                	jne    406ab0 <compact_b32_s1+0x800>
  406b25:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  406b2c:	00 
  406b2d:	c5 7c 11 36          	vmovups YMMWORD PTR [rsi],ymm14
  406b31:	c5 7c 11 6e 20       	vmovups YMMWORD PTR [rsi+0x20],ymm13
  406b36:	48 8b 8c 24 d0 00 00 	mov    rcx,QWORD PTR [rsp+0xd0]
  406b3d:	00 
  406b3e:	c5 7c 11 27          	vmovups YMMWORD PTR [rdi],ymm12
  406b42:	c5 7c 11 5f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm11
  406b47:	c4 21 7c 11 14 ee    	vmovups YMMWORD PTR [rsi+r13*8],ymm10
  406b4d:	c4 21 7c 11 4c ee 20 	vmovups YMMWORD PTR [rsi+r13*8+0x20],ymm9
  406b54:	c4 21 7c 11 04 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm8
  406b5a:	c4 a1 7c 11 7c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm7
  406b61:	c4 a1 7c 11 34 36    	vmovups YMMWORD PTR [rsi+r14*1],ymm6
  406b67:	c4 a1 7c 11 6c 36 20 	vmovups YMMWORD PTR [rsi+r14*1+0x20],ymm5
  406b6e:	48 01 c6             	add    rsi,rax
  406b71:	c4 a1 7c 11 24 37    	vmovups YMMWORD PTR [rdi+r14*1],ymm4
  406b77:	c4 a1 7c 11 5c 37 20 	vmovups YMMWORD PTR [rdi+r14*1+0x20],ymm3
  406b7e:	48 01 c7             	add    rdi,rax
  406b81:	48 8b 84 24 d8 00 00 	mov    rax,QWORD PTR [rsp+0xd8]
  406b88:	00 
  406b89:	48 01 8c 24 b0 00 00 	add    QWORD PTR [rsp+0xb0],rcx
  406b90:	00 
  406b91:	48 01 c3             	add    rbx,rax
  406b94:	49 01 c7             	add    r15,rax
  406b97:	49 01 ca             	add    r10,rcx
  406b9a:	ff 8c 24 c0 00 00 00 	dec    DWORD PTR [rsp+0xc0]
  406ba1:	0f 85 65 fe ff ff    	jne    406a0c <compact_b32_s1+0x75c>
  406ba7:	8b 44 24 54          	mov    eax,DWORD PTR [rsp+0x54]
  406bab:	48 83 44 24 58 20    	add    QWORD PTR [rsp+0x58],0x20
  406bb1:	48 83 6c 24 60 80    	sub    QWORD PTR [rsp+0x60],0xffffffffffffff80
  406bb7:	48 81 84 24 80 00 00 	add    QWORD PTR [rsp+0x80],0x800
  406bbe:	00 00 08 00 00 
  406bc3:	89 84 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],eax
  406bca:	39 84 24 c4 00 00 00 	cmp    DWORD PTR [rsp+0xc4],eax
  406bd1:	0f 8f ca fd ff ff    	jg     4069a1 <compact_b32_s1+0x6f1>
  406bd7:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  406bdc:	4c 8b 7c 24 78       	mov    r15,QWORD PTR [rsp+0x78]
  406be1:	48 03 84 24 90 00 00 	add    rax,QWORD PTR [rsp+0x90]
  406be8:	00 
  406be9:	48 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rax
  406bf0:	00 
  406bf1:	48 8b 44 24 b8       	mov    rax,QWORD PTR [rsp-0x48]
  406bf6:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  406bfb:	8b 84 24 c0 00 00 00 	mov    eax,DWORD PTR [rsp+0xc0]
  406c02:	8b bc 24 c4 00 00 00 	mov    edi,DWORD PTR [rsp+0xc4]
  406c09:	8d 58 20             	lea    ebx,[rax+0x20]
  406c0c:	39 df                	cmp    edi,ebx
  406c0e:	89 5c 24 60          	mov    DWORD PTR [rsp+0x60],ebx
  406c12:	0f 4e df             	cmovle ebx,edi
  406c15:	f7 d0                	not    eax
  406c17:	01 d8                	add    eax,ebx
  406c19:	89 9c 24 b0 00 00 00 	mov    DWORD PTR [rsp+0xb0],ebx
  406c20:	48 8b 5c 24 78       	mov    rbx,QWORD PTR [rsp+0x78]
  406c25:	c7 84 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],0x4
  406c2c:	04 00 00 00 
  406c30:	48 8d 14 03          	lea    rdx,[rbx+rax*1]
  406c34:	48 f7 d0             	not    rax
  406c37:	48 8b 9c 24 98 00 00 	mov    rbx,QWORD PTR [rsp+0x98]
  406c3e:	00 
  406c3f:	48 c1 e0 02          	shl    rax,0x2
  406c43:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
  406c4a:	00 
  406c4b:	4c 8d 14 93          	lea    r10,[rbx+rdx*4]
  406c4f:	4c 8b 84 24 a0 00 00 	mov    r8,QWORD PTR [rsp+0xa0]
  406c56:	00 
  406c57:	48 8b 5c 24 48       	mov    rbx,QWORD PTR [rsp+0x48]
  406c5c:	48 8b bc 24 a8 00 00 	mov    rdi,QWORD PTR [rsp+0xa8]
  406c63:	00 
  406c64:	8b b4 24 b0 00 00 00 	mov    esi,DWORD PTR [rsp+0xb0]
  406c6b:	c5 7c 10 37          	vmovups ymm14,YMMWORD PTR [rdi]
  406c6f:	c5 7c 10 6f 20       	vmovups ymm13,YMMWORD PTR [rdi+0x20]
  406c74:	c4 41 7c 10 20       	vmovups ymm12,YMMWORD PTR [r8]
  406c79:	c4 41 7c 10 58 20    	vmovups ymm11,YMMWORD PTR [r8+0x20]
  406c7f:	c4 21 7c 10 14 ef    	vmovups ymm10,YMMWORD PTR [rdi+r13*8]
  406c85:	c4 21 7c 10 4c ef 20 	vmovups ymm9,YMMWORD PTR [rdi+r13*8+0x20]
  406c8c:	c4 01 7c 10 04 e8    	vmovups ymm8,YMMWORD PTR [r8+r13*8]
  406c92:	c4 81 7c 10 7c e8 20 	vmovups ymm7,YMMWORD PTR [r8+r13*8+0x20]
  406c99:	c4 a1 7c 10 34 37    	vmovups ymm6,YMMWORD PTR [rdi+r14*1]
  406c9f:	c4 a1 7c 10 6c 37 20 	vmovups ymm5,YMMWORD PTR [rdi+r14*1+0x20]
  406ca6:	c4 81 7c 10 24 30    	vmovups ymm4,YMMWORD PTR [r8+r14*1]
  406cac:	c4 81 7c 10 5c 30 20 	vmovups ymm3,YMMWORD PTR [r8+r14*1+0x20]
  406cb3:	39 b4 24 c0 00 00 00 	cmp    DWORD PTR [rsp+0xc0],esi
  406cba:	0f 8d c5 00 00 00    	jge    406d85 <compact_b32_s1+0xad5>
  406cc0:	48 89 de             	mov    rsi,rbx
  406cc3:	4c 29 fe             	sub    rsi,r15
  406cc6:	48 03 b4 24 c8 00 00 	add    rsi,QWORD PTR [rsp+0xc8]
  406ccd:	00 
  406cce:	4d 8d 0c 37          	lea    r9,[r15+rsi*1]
  406cd2:	4c 89 fa             	mov    rdx,r15
  406cd5:	48 29 da             	sub    rdx,rbx
  406cd8:	4b 8d 0c 0f          	lea    rcx,[r15+r9*1]
  406cdc:	4c 8d 1c 0a          	lea    r11,[rdx+rcx*1]
  406ce0:	48 8b 84 24 80 00 00 	mov    rax,QWORD PTR [rsp+0x80]
  406ce7:	00 
  406ce8:	4c 01 f9             	add    rcx,r15
  406ceb:	48 01 d6             	add    rsi,rdx
  406cee:	49 01 d1             	add    r9,rdx
  406cf1:	48 01 d1             	add    rcx,rdx
  406cf4:	48 8b 94 24 88 00 00 	mov    rdx,QWORD PTR [rsp+0x88]
  406cfb:	00 
  406cfc:	4c 01 d0             	add    rax,r10
  406cff:	48 c1 e6 02          	shl    rsi,0x2
  406d03:	49 c1 e1 02          	shl    r9,0x2
  406d07:	49 c1 e3 02          	shl    r11,0x2
  406d0b:	48 c1 e1 02          	shl    rcx,0x2
  406d0f:	90                   	nop
  406d10:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  406d14:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  406d19:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  406d1e:	48 83 c2 40          	add    rdx,0x40
  406d22:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  406d27:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  406d2c:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  406d32:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  406d37:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  406d3c:	c4 e2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [rsi+rax*1]
  406d42:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  406d47:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  406d4c:	c4 c2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [r9+rax*1]
  406d52:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  406d57:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  406d5c:	c4 c2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [r11+rax*1]
  406d62:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  406d67:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  406d6c:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  406d72:	48 83 c0 04          	add    rax,0x4
  406d76:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  406d7b:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  406d80:	49 39 c2             	cmp    r10,rax
  406d83:	75 8b                	jne    406d10 <compact_b32_s1+0xa60>
  406d85:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  406d8c:	00 
  406d8d:	c5 7c 11 37          	vmovups YMMWORD PTR [rdi],ymm14
  406d91:	c5 7c 11 6f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm13
  406d96:	48 03 9c 24 d8 00 00 	add    rbx,QWORD PTR [rsp+0xd8]
  406d9d:	00 
  406d9e:	c4 41 7c 11 20       	vmovups YMMWORD PTR [r8],ymm12
  406da3:	c4 41 7c 11 58 20    	vmovups YMMWORD PTR [r8+0x20],ymm11
  406da9:	4c 03 94 24 d0 00 00 	add    r10,QWORD PTR [rsp+0xd0]
  406db0:	00 
  406db1:	c4 21 7c 11 14 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm10
  406db7:	c4 21 7c 11 4c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm9
  406dbe:	c4 01 7c 11 04 e8    	vmovups YMMWORD PTR [r8+r13*8],ymm8
  406dc4:	c4 81 7c 11 7c e8 20 	vmovups YMMWORD PTR [r8+r13*8+0x20],ymm7
  406dcb:	c4 a1 7c 11 34 37    	vmovups YMMWORD PTR [rdi+r14*1],ymm6
  406dd1:	c4 a1 7c 11 6c 37 20 	vmovups YMMWORD PTR [rdi+r14*1+0x20],ymm5
  406dd8:	c4 81 7c 11 24 30    	vmovups YMMWORD PTR [r8+r14*1],ymm4
  406dde:	c4 81 7c 11 5c 30 20 	vmovups YMMWORD PTR [r8+r14*1+0x20],ymm3
  406de5:	48 01 c7             	add    rdi,rax
  406de8:	49 01 c0             	add    r8,rax
  406deb:	ff 8c 24 b8 00 00 00 	dec    DWORD PTR [rsp+0xb8]
  406df2:	0f 85 6c fe ff ff    	jne    406c64 <compact_b32_s1+0x9b4>
  406df8:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
  406dfc:	48 83 44 24 78 20    	add    QWORD PTR [rsp+0x78],0x20
  406e02:	48 81 84 24 88 00 00 	add    QWORD PTR [rsp+0x88],0x800
  406e09:	00 00 08 00 00 
  406e0e:	89 84 24 c0 00 00 00 	mov    DWORD PTR [rsp+0xc0],eax
  406e15:	39 84 24 c4 00 00 00 	cmp    DWORD PTR [rsp+0xc4],eax
  406e1c:	0f 8f d9 fd ff ff    	jg     406bfb <compact_b32_s1+0x94b>
  406e22:	48 8b 44 24 d8       	mov    rax,QWORD PTR [rsp-0x28]
  406e27:	48 03 84 24 90 00 00 	add    rax,QWORD PTR [rsp+0x90]
  406e2e:	00 
  406e2f:	48 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rax
  406e36:	00 
  406e37:	48 8b 44 24 48       	mov    rax,QWORD PTR [rsp+0x48]
  406e3c:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  406e41:	8b 84 24 b8 00 00 00 	mov    eax,DWORD PTR [rsp+0xb8]
  406e48:	8b bc 24 c4 00 00 00 	mov    edi,DWORD PTR [rsp+0xc4]
  406e4f:	8d 58 20             	lea    ebx,[rax+0x20]
  406e52:	39 df                	cmp    edi,ebx
  406e54:	89 5c 24 60          	mov    DWORD PTR [rsp+0x60],ebx
  406e58:	0f 4e df             	cmovle ebx,edi
  406e5b:	f7 d0                	not    eax
  406e5d:	01 d8                	add    eax,ebx
  406e5f:	89 9c 24 c0 00 00 00 	mov    DWORD PTR [rsp+0xc0],ebx
  406e66:	48 8b 5c 24 78       	mov    rbx,QWORD PTR [rsp+0x78]
  406e6b:	c7 84 24 b0 00 00 00 	mov    DWORD PTR [rsp+0xb0],0x4
  406e72:	04 00 00 00 
  406e76:	48 8d 14 03          	lea    rdx,[rbx+rax*1]
  406e7a:	48 f7 d0             	not    rax
  406e7d:	48 8b 9c 24 98 00 00 	mov    rbx,QWORD PTR [rsp+0x98]
  406e84:	00 
  406e85:	48 c1 e0 02          	shl    rax,0x2
  406e89:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
  406e90:	00 
  406e91:	4c 8d 14 93          	lea    r10,[rbx+rdx*4]
  406e95:	4c 8b 84 24 a0 00 00 	mov    r8,QWORD PTR [rsp+0xa0]
  406e9c:	00 
  406e9d:	48 8b 5c 24 28       	mov    rbx,QWORD PTR [rsp+0x28]
  406ea2:	48 8b bc 24 a8 00 00 	mov    rdi,QWORD PTR [rsp+0xa8]
  406ea9:	00 
  406eaa:	8b b4 24 c0 00 00 00 	mov    esi,DWORD PTR [rsp+0xc0]
  406eb1:	c5 7c 10 37          	vmovups ymm14,YMMWORD PTR [rdi]
  406eb5:	c5 7c 10 6f 20       	vmovups ymm13,YMMWORD PTR [rdi+0x20]
  406eba:	c4 41 7c 10 20       	vmovups ymm12,YMMWORD PTR [r8]
  406ebf:	c4 41 7c 10 58 20    	vmovups ymm11,YMMWORD PTR [r8+0x20]
  406ec5:	c4 21 7c 10 14 ef    	vmovups ymm10,YMMWORD PTR [rdi+r13*8]
  406ecb:	c4 21 7c 10 4c ef 20 	vmovups ymm9,YMMWORD PTR [rdi+r13*8+0x20]
  406ed2:	c4 01 7c 10 04 e8    	vmovups ymm8,YMMWORD PTR [r8+r13*8]
  406ed8:	c4 81 7c 10 7c e8 20 	vmovups ymm7,YMMWORD PTR [r8+r13*8+0x20]
  406edf:	c4 a1 7c 10 34 37    	vmovups ymm6,YMMWORD PTR [rdi+r14*1]
  406ee5:	c4 a1 7c 10 6c 37 20 	vmovups ymm5,YMMWORD PTR [rdi+r14*1+0x20]
  406eec:	c4 81 7c 10 24 30    	vmovups ymm4,YMMWORD PTR [r8+r14*1]
  406ef2:	c4 81 7c 10 5c 30 20 	vmovups ymm3,YMMWORD PTR [r8+r14*1+0x20]
  406ef9:	39 b4 24 b8 00 00 00 	cmp    DWORD PTR [rsp+0xb8],esi
  406f00:	0f 8d c7 00 00 00    	jge    406fcd <compact_b32_s1+0xd1d>
  406f06:	48 89 de             	mov    rsi,rbx
  406f09:	4c 29 fe             	sub    rsi,r15
  406f0c:	48 03 b4 24 c8 00 00 	add    rsi,QWORD PTR [rsp+0xc8]
  406f13:	00 
  406f14:	4d 8d 0c 37          	lea    r9,[r15+rsi*1]
  406f18:	4c 89 fa             	mov    rdx,r15
  406f1b:	48 29 da             	sub    rdx,rbx
  406f1e:	4b 8d 0c 0f          	lea    rcx,[r15+r9*1]
  406f22:	4c 8d 1c 0a          	lea    r11,[rdx+rcx*1]
  406f26:	48 8b 84 24 80 00 00 	mov    rax,QWORD PTR [rsp+0x80]
  406f2d:	00 
  406f2e:	4c 01 f9             	add    rcx,r15
  406f31:	48 01 d6             	add    rsi,rdx
  406f34:	49 01 d1             	add    r9,rdx
  406f37:	48 01 d1             	add    rcx,rdx
  406f3a:	48 8b 94 24 88 00 00 	mov    rdx,QWORD PTR [rsp+0x88]
  406f41:	00 
  406f42:	4c 01 d0             	add    rax,r10
  406f45:	48 c1 e6 02          	shl    rsi,0x2
  406f49:	49 c1 e1 02          	shl    r9,0x2
  406f4d:	49 c1 e3 02          	shl    r11,0x2
  406f51:	48 c1 e1 02          	shl    rcx,0x2
  406f55:	0f 1f 00             	nop    DWORD PTR [rax]
  406f58:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  406f5c:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  406f61:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  406f66:	48 83 c2 40          	add    rdx,0x40
  406f6a:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  406f6f:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  406f74:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  406f7a:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  406f7f:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  406f84:	c4 e2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [rsi+rax*1]
  406f8a:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  406f8f:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  406f94:	c4 c2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [r9+rax*1]
  406f9a:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  406f9f:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  406fa4:	c4 c2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [r11+rax*1]
  406faa:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  406faf:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  406fb4:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  406fba:	48 83 c0 04          	add    rax,0x4
  406fbe:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  406fc3:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  406fc8:	49 39 c2             	cmp    r10,rax
  406fcb:	75 8b                	jne    406f58 <compact_b32_s1+0xca8>
  406fcd:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  406fd4:	00 
  406fd5:	c5 7c 11 37          	vmovups YMMWORD PTR [rdi],ymm14
  406fd9:	c5 7c 11 6f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm13
  406fde:	48 03 9c 24 d8 00 00 	add    rbx,QWORD PTR [rsp+0xd8]
  406fe5:	00 
  406fe6:	c4 41 7c 11 20       	vmovups YMMWORD PTR [r8],ymm12
  406feb:	c4 41 7c 11 58 20    	vmovups YMMWORD PTR [r8+0x20],ymm11
  406ff1:	4c 03 94 24 d0 00 00 	add    r10,QWORD PTR [rsp+0xd0]
  406ff8:	00 
  406ff9:	c4 21 7c 11 14 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm10
  406fff:	c4 21 7c 11 4c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm9
  407006:	c4 01 7c 11 04 e8    	vmovups YMMWORD PTR [r8+r13*8],ymm8
  40700c:	c4 81 7c 11 7c e8 20 	vmovups YMMWORD PTR [r8+r13*8+0x20],ymm7
  407013:	c4 a1 7c 11 34 37    	vmovups YMMWORD PTR [rdi+r14*1],ymm6
  407019:	c4 a1 7c 11 6c 37 20 	vmovups YMMWORD PTR [rdi+r14*1+0x20],ymm5
  407020:	c4 81 7c 11 24 30    	vmovups YMMWORD PTR [r8+r14*1],ymm4
  407026:	c4 81 7c 11 5c 30 20 	vmovups YMMWORD PTR [r8+r14*1+0x20],ymm3
  40702d:	48 01 c7             	add    rdi,rax
  407030:	49 01 c0             	add    r8,rax
  407033:	ff 8c 24 b0 00 00 00 	dec    DWORD PTR [rsp+0xb0]
  40703a:	0f 85 6a fe ff ff    	jne    406eaa <compact_b32_s1+0xbfa>
  407040:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
  407044:	48 83 44 24 78 20    	add    QWORD PTR [rsp+0x78],0x20
  40704a:	48 81 84 24 88 00 00 	add    QWORD PTR [rsp+0x88],0x800
  407051:	00 00 08 00 00 
  407056:	89 84 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],eax
  40705d:	39 84 24 c4 00 00 00 	cmp    DWORD PTR [rsp+0xc4],eax
  407064:	0f 8f d7 fd ff ff    	jg     406e41 <compact_b32_s1+0xb91>
  40706a:	48 8b 44 24 e0       	mov    rax,QWORD PTR [rsp-0x20]
  40706f:	48 03 84 24 90 00 00 	add    rax,QWORD PTR [rsp+0x90]
  407076:	00 
  407077:	48 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rax
  40707e:	00 
  40707f:	48 8b 44 24 b0       	mov    rax,QWORD PTR [rsp-0x50]
  407084:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  407089:	8b 84 24 b0 00 00 00 	mov    eax,DWORD PTR [rsp+0xb0]
  407090:	8b bc 24 c4 00 00 00 	mov    edi,DWORD PTR [rsp+0xc4]
  407097:	8d 58 20             	lea    ebx,[rax+0x20]
  40709a:	39 df                	cmp    edi,ebx
  40709c:	89 5c 24 60          	mov    DWORD PTR [rsp+0x60],ebx
  4070a0:	0f 4e df             	cmovle ebx,edi
  4070a3:	f7 d0                	not    eax
  4070a5:	01 d8                	add    eax,ebx
  4070a7:	89 9c 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],ebx
  4070ae:	48 8b 5c 24 78       	mov    rbx,QWORD PTR [rsp+0x78]
  4070b3:	c7 84 24 c0 00 00 00 	mov    DWORD PTR [rsp+0xc0],0x4
  4070ba:	04 00 00 00 
  4070be:	48 8d 14 03          	lea    rdx,[rbx+rax*1]
  4070c2:	48 f7 d0             	not    rax
  4070c5:	48 8b 9c 24 98 00 00 	mov    rbx,QWORD PTR [rsp+0x98]
  4070cc:	00 
  4070cd:	48 c1 e0 02          	shl    rax,0x2
  4070d1:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
  4070d8:	00 
  4070d9:	4c 8d 14 93          	lea    r10,[rbx+rdx*4]
  4070dd:	4c 8b 84 24 a0 00 00 	mov    r8,QWORD PTR [rsp+0xa0]
  4070e4:	00 
  4070e5:	48 8b 5c 24 20       	mov    rbx,QWORD PTR [rsp+0x20]
  4070ea:	48 8b bc 24 a8 00 00 	mov    rdi,QWORD PTR [rsp+0xa8]
  4070f1:	00 
  4070f2:	8b b4 24 b8 00 00 00 	mov    esi,DWORD PTR [rsp+0xb8]
  4070f9:	c5 7c 10 37          	vmovups ymm14,YMMWORD PTR [rdi]
  4070fd:	c5 7c 10 6f 20       	vmovups ymm13,YMMWORD PTR [rdi+0x20]
  407102:	c4 41 7c 10 20       	vmovups ymm12,YMMWORD PTR [r8]
  407107:	c4 41 7c 10 58 20    	vmovups ymm11,YMMWORD PTR [r8+0x20]
  40710d:	c4 21 7c 10 14 ef    	vmovups ymm10,YMMWORD PTR [rdi+r13*8]
  407113:	c4 21 7c 10 4c ef 20 	vmovups ymm9,YMMWORD PTR [rdi+r13*8+0x20]
  40711a:	c4 01 7c 10 04 e8    	vmovups ymm8,YMMWORD PTR [r8+r13*8]
  407120:	c4 81 7c 10 7c e8 20 	vmovups ymm7,YMMWORD PTR [r8+r13*8+0x20]
  407127:	c4 a1 7c 10 34 37    	vmovups ymm6,YMMWORD PTR [rdi+r14*1]
  40712d:	c4 a1 7c 10 6c 37 20 	vmovups ymm5,YMMWORD PTR [rdi+r14*1+0x20]
  407134:	c4 81 7c 10 24 30    	vmovups ymm4,YMMWORD PTR [r8+r14*1]
  40713a:	c4 81 7c 10 5c 30 20 	vmovups ymm3,YMMWORD PTR [r8+r14*1+0x20]
  407141:	39 b4 24 b0 00 00 00 	cmp    DWORD PTR [rsp+0xb0],esi
  407148:	0f 8d c7 00 00 00    	jge    407215 <compact_b32_s1+0xf65>
  40714e:	48 89 de             	mov    rsi,rbx
  407151:	4c 29 fe             	sub    rsi,r15
  407154:	48 03 b4 24 c8 00 00 	add    rsi,QWORD PTR [rsp+0xc8]
  40715b:	00 
  40715c:	4d 8d 0c 37          	lea    r9,[r15+rsi*1]
  407160:	4c 89 fa             	mov    rdx,r15
  407163:	48 29 da             	sub    rdx,rbx
  407166:	4b 8d 0c 0f          	lea    rcx,[r15+r9*1]
  40716a:	4c 8d 1c 0a          	lea    r11,[rdx+rcx*1]
  40716e:	48 8b 84 24 80 00 00 	mov    rax,QWORD PTR [rsp+0x80]
  407175:	00 
  407176:	4c 01 f9             	add    rcx,r15
  407179:	48 01 d6             	add    rsi,rdx
  40717c:	49 01 d1             	add    r9,rdx
  40717f:	48 01 d1             	add    rcx,rdx
  407182:	48 8b 94 24 88 00 00 	mov    rdx,QWORD PTR [rsp+0x88]
  407189:	00 
  40718a:	4c 01 d0             	add    rax,r10
  40718d:	48 c1 e6 02          	shl    rsi,0x2
  407191:	49 c1 e1 02          	shl    r9,0x2
  407195:	49 c1 e3 02          	shl    r11,0x2
  407199:	48 c1 e1 02          	shl    rcx,0x2
  40719d:	0f 1f 00             	nop    DWORD PTR [rax]
  4071a0:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  4071a4:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  4071a9:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  4071ae:	48 83 c2 40          	add    rdx,0x40
  4071b2:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  4071b7:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  4071bc:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  4071c2:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  4071c7:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  4071cc:	c4 e2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [rsi+rax*1]
  4071d2:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  4071d7:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  4071dc:	c4 c2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [r9+rax*1]
  4071e2:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  4071e7:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  4071ec:	c4 c2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [r11+rax*1]
  4071f2:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  4071f7:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  4071fc:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  407202:	48 83 c0 04          	add    rax,0x4
  407206:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  40720b:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  407210:	49 39 c2             	cmp    r10,rax
  407213:	75 8b                	jne    4071a0 <compact_b32_s1+0xef0>
  407215:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  40721c:	00 
  40721d:	c5 7c 11 37          	vmovups YMMWORD PTR [rdi],ymm14
  407221:	c5 7c 11 6f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm13
  407226:	48 03 9c 24 d8 00 00 	add    rbx,QWORD PTR [rsp+0xd8]
  40722d:	00 
  40722e:	c4 41 7c 11 20       	vmovups YMMWORD PTR [r8],ymm12
  407233:	c4 41 7c 11 58 20    	vmovups YMMWORD PTR [r8+0x20],ymm11
  407239:	4c 03 94 24 d0 00 00 	add    r10,QWORD PTR [rsp+0xd0]
  407240:	00 
  407241:	c4 21 7c 11 14 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm10
  407247:	c4 21 7c 11 4c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm9
  40724e:	c4 01 7c 11 04 e8    	vmovups YMMWORD PTR [r8+r13*8],ymm8
  407254:	c4 81 7c 11 7c e8 20 	vmovups YMMWORD PTR [r8+r13*8+0x20],ymm7
  40725b:	c4 a1 7c 11 34 37    	vmovups YMMWORD PTR [rdi+r14*1],ymm6
  407261:	c4 a1 7c 11 6c 37 20 	vmovups YMMWORD PTR [rdi+r14*1+0x20],ymm5
  407268:	c4 81 7c 11 24 30    	vmovups YMMWORD PTR [r8+r14*1],ymm4
  40726e:	c4 81 7c 11 5c 30 20 	vmovups YMMWORD PTR [r8+r14*1+0x20],ymm3
  407275:	48 01 c7             	add    rdi,rax
  407278:	49 01 c0             	add    r8,rax
  40727b:	ff 8c 24 c0 00 00 00 	dec    DWORD PTR [rsp+0xc0]
  407282:	0f 85 6a fe ff ff    	jne    4070f2 <compact_b32_s1+0xe42>
  407288:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
  40728c:	48 83 44 24 78 20    	add    QWORD PTR [rsp+0x78],0x20
  407292:	48 81 84 24 88 00 00 	add    QWORD PTR [rsp+0x88],0x800
  407299:	00 00 08 00 00 
  40729e:	89 84 24 b0 00 00 00 	mov    DWORD PTR [rsp+0xb0],eax
  4072a5:	39 84 24 c4 00 00 00 	cmp    DWORD PTR [rsp+0xc4],eax
  4072ac:	0f 8f d7 fd ff ff    	jg     407089 <compact_b32_s1+0xdd9>
  4072b2:	48 8b 44 24 e8       	mov    rax,QWORD PTR [rsp-0x18]
  4072b7:	48 03 84 24 90 00 00 	add    rax,QWORD PTR [rsp+0x90]
  4072be:	00 
  4072bf:	48 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rax
  4072c6:	00 
  4072c7:	48 8b 44 24 a8       	mov    rax,QWORD PTR [rsp-0x58]
  4072cc:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  4072d1:	8b 84 24 c0 00 00 00 	mov    eax,DWORD PTR [rsp+0xc0]
  4072d8:	8b bc 24 c4 00 00 00 	mov    edi,DWORD PTR [rsp+0xc4]
  4072df:	8d 58 20             	lea    ebx,[rax+0x20]
  4072e2:	39 df                	cmp    edi,ebx
  4072e4:	89 5c 24 60          	mov    DWORD PTR [rsp+0x60],ebx
  4072e8:	0f 4e df             	cmovle ebx,edi
  4072eb:	f7 d0                	not    eax
  4072ed:	01 d8                	add    eax,ebx
  4072ef:	89 9c 24 b0 00 00 00 	mov    DWORD PTR [rsp+0xb0],ebx
  4072f6:	48 8b 5c 24 78       	mov    rbx,QWORD PTR [rsp+0x78]
  4072fb:	c7 84 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],0x4
  407302:	04 00 00 00 
  407306:	48 8d 14 03          	lea    rdx,[rbx+rax*1]
  40730a:	48 f7 d0             	not    rax
  40730d:	48 8b 9c 24 98 00 00 	mov    rbx,QWORD PTR [rsp+0x98]
  407314:	00 
  407315:	48 c1 e0 02          	shl    rax,0x2
  407319:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
  407320:	00 
  407321:	4c 8d 14 93          	lea    r10,[rbx+rdx*4]
  407325:	4c 8b 84 24 a0 00 00 	mov    r8,QWORD PTR [rsp+0xa0]
  40732c:	00 
  40732d:	48 8b 5c 24 40       	mov    rbx,QWORD PTR [rsp+0x40]
  407332:	48 8b bc 24 a8 00 00 	mov    rdi,QWORD PTR [rsp+0xa8]
  407339:	00 
  40733a:	8b b4 24 b0 00 00 00 	mov    esi,DWORD PTR [rsp+0xb0]
  407341:	c5 7c 10 37          	vmovups ymm14,YMMWORD PTR [rdi]
  407345:	c5 7c 10 6f 20       	vmovups ymm13,YMMWORD PTR [rdi+0x20]
  40734a:	c4 41 7c 10 20       	vmovups ymm12,YMMWORD PTR [r8]
  40734f:	c4 41 7c 10 58 20    	vmovups ymm11,YMMWORD PTR [r8+0x20]
  407355:	c4 21 7c 10 14 ef    	vmovups ymm10,YMMWORD PTR [rdi+r13*8]
  40735b:	c4 21 7c 10 4c ef 20 	vmovups ymm9,YMMWORD PTR [rdi+r13*8+0x20]
  407362:	c4 01 7c 10 04 e8    	vmovups ymm8,YMMWORD PTR [r8+r13*8]
  407368:	c4 81 7c 10 7c e8 20 	vmovups ymm7,YMMWORD PTR [r8+r13*8+0x20]
  40736f:	c4 a1 7c 10 34 37    	vmovups ymm6,YMMWORD PTR [rdi+r14*1]
  407375:	c4 a1 7c 10 6c 37 20 	vmovups ymm5,YMMWORD PTR [rdi+r14*1+0x20]
  40737c:	c4 81 7c 10 24 30    	vmovups ymm4,YMMWORD PTR [r8+r14*1]
  407382:	c4 81 7c 10 5c 30 20 	vmovups ymm3,YMMWORD PTR [r8+r14*1+0x20]
  407389:	39 b4 24 c0 00 00 00 	cmp    DWORD PTR [rsp+0xc0],esi
  407390:	0f 8d c7 00 00 00    	jge    40745d <compact_b32_s1+0x11ad>
  407396:	48 89 de             	mov    rsi,rbx
  407399:	4c 29 fe             	sub    rsi,r15
  40739c:	48 03 b4 24 c8 00 00 	add    rsi,QWORD PTR [rsp+0xc8]
  4073a3:	00 
  4073a4:	4d 8d 0c 37          	lea    r9,[r15+rsi*1]
  4073a8:	4c 89 fa             	mov    rdx,r15
  4073ab:	48 29 da             	sub    rdx,rbx
  4073ae:	4b 8d 0c 0f          	lea    rcx,[r15+r9*1]
  4073b2:	4c 8d 1c 0a          	lea    r11,[rdx+rcx*1]
  4073b6:	48 8b 84 24 80 00 00 	mov    rax,QWORD PTR [rsp+0x80]
  4073bd:	00 
  4073be:	4c 01 f9             	add    rcx,r15
  4073c1:	48 01 d6             	add    rsi,rdx
  4073c4:	49 01 d1             	add    r9,rdx
  4073c7:	48 01 d1             	add    rcx,rdx
  4073ca:	48 8b 94 24 88 00 00 	mov    rdx,QWORD PTR [rsp+0x88]
  4073d1:	00 
  4073d2:	4c 01 d0             	add    rax,r10
  4073d5:	48 c1 e6 02          	shl    rsi,0x2
  4073d9:	49 c1 e1 02          	shl    r9,0x2
  4073dd:	49 c1 e3 02          	shl    r11,0x2
  4073e1:	48 c1 e1 02          	shl    rcx,0x2
  4073e5:	0f 1f 00             	nop    DWORD PTR [rax]
  4073e8:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  4073ec:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  4073f1:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  4073f6:	48 83 c2 40          	add    rdx,0x40
  4073fa:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  4073ff:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  407404:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  40740a:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  40740f:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  407414:	c4 e2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [rsi+rax*1]
  40741a:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  40741f:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  407424:	c4 c2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [r9+rax*1]
  40742a:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  40742f:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  407434:	c4 c2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [r11+rax*1]
  40743a:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  40743f:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  407444:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  40744a:	48 83 c0 04          	add    rax,0x4
  40744e:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  407453:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  407458:	49 39 c2             	cmp    r10,rax
  40745b:	75 8b                	jne    4073e8 <compact_b32_s1+0x1138>
  40745d:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  407464:	00 
  407465:	c5 7c 11 37          	vmovups YMMWORD PTR [rdi],ymm14
  407469:	c5 7c 11 6f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm13
  40746e:	48 03 9c 24 d8 00 00 	add    rbx,QWORD PTR [rsp+0xd8]
  407475:	00 
  407476:	c4 41 7c 11 20       	vmovups YMMWORD PTR [r8],ymm12
  40747b:	c4 41 7c 11 58 20    	vmovups YMMWORD PTR [r8+0x20],ymm11
  407481:	4c 03 94 24 d0 00 00 	add    r10,QWORD PTR [rsp+0xd0]
  407488:	00 
  407489:	c4 21 7c 11 14 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm10
  40748f:	c4 21 7c 11 4c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm9
  407496:	c4 01 7c 11 04 e8    	vmovups YMMWORD PTR [r8+r13*8],ymm8
  40749c:	c4 81 7c 11 7c e8 20 	vmovups YMMWORD PTR [r8+r13*8+0x20],ymm7
  4074a3:	c4 a1 7c 11 34 37    	vmovups YMMWORD PTR [rdi+r14*1],ymm6
  4074a9:	c4 a1 7c 11 6c 37 20 	vmovups YMMWORD PTR [rdi+r14*1+0x20],ymm5
  4074b0:	c4 81 7c 11 24 30    	vmovups YMMWORD PTR [r8+r14*1],ymm4
  4074b6:	c4 81 7c 11 5c 30 20 	vmovups YMMWORD PTR [r8+r14*1+0x20],ymm3
  4074bd:	48 01 c7             	add    rdi,rax
  4074c0:	49 01 c0             	add    r8,rax
  4074c3:	ff 8c 24 b8 00 00 00 	dec    DWORD PTR [rsp+0xb8]
  4074ca:	0f 85 6a fe ff ff    	jne    40733a <compact_b32_s1+0x108a>
  4074d0:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
  4074d4:	48 83 44 24 78 20    	add    QWORD PTR [rsp+0x78],0x20
  4074da:	48 81 84 24 88 00 00 	add    QWORD PTR [rsp+0x88],0x800
  4074e1:	00 00 08 00 00 
  4074e6:	89 84 24 c0 00 00 00 	mov    DWORD PTR [rsp+0xc0],eax
  4074ed:	39 84 24 c4 00 00 00 	cmp    DWORD PTR [rsp+0xc4],eax
  4074f4:	0f 8f d7 fd ff ff    	jg     4072d1 <compact_b32_s1+0x1021>
  4074fa:	48 8b 44 24 f8       	mov    rax,QWORD PTR [rsp-0x8]
  4074ff:	48 03 84 24 90 00 00 	add    rax,QWORD PTR [rsp+0x90]
  407506:	00 
  407507:	48 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rax
  40750e:	00 
  40750f:	48 8b 44 24 40       	mov    rax,QWORD PTR [rsp+0x40]
  407514:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  407519:	8b 84 24 b8 00 00 00 	mov    eax,DWORD PTR [rsp+0xb8]
  407520:	8b bc 24 c4 00 00 00 	mov    edi,DWORD PTR [rsp+0xc4]
  407527:	8d 58 20             	lea    ebx,[rax+0x20]
  40752a:	39 df                	cmp    edi,ebx
  40752c:	89 5c 24 60          	mov    DWORD PTR [rsp+0x60],ebx
  407530:	0f 4e df             	cmovle ebx,edi
  407533:	f7 d0                	not    eax
  407535:	01 d8                	add    eax,ebx
  407537:	89 9c 24 b0 00 00 00 	mov    DWORD PTR [rsp+0xb0],ebx
  40753e:	48 8b 5c 24 78       	mov    rbx,QWORD PTR [rsp+0x78]
  407543:	c7 84 24 c0 00 00 00 	mov    DWORD PTR [rsp+0xc0],0x4
  40754a:	04 00 00 00 
  40754e:	48 8d 14 03          	lea    rdx,[rbx+rax*1]
  407552:	48 f7 d0             	not    rax
  407555:	48 8b 9c 24 98 00 00 	mov    rbx,QWORD PTR [rsp+0x98]
  40755c:	00 
  40755d:	48 c1 e0 02          	shl    rax,0x2
  407561:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
  407568:	00 
  407569:	4c 8d 14 93          	lea    r10,[rbx+rdx*4]
  40756d:	4c 8b 84 24 a0 00 00 	mov    r8,QWORD PTR [rsp+0xa0]
  407574:	00 
  407575:	48 8b 5c 24 38       	mov    rbx,QWORD PTR [rsp+0x38]
  40757a:	48 8b bc 24 a8 00 00 	mov    rdi,QWORD PTR [rsp+0xa8]
  407581:	00 
  407582:	8b 8c 24 b0 00 00 00 	mov    ecx,DWORD PTR [rsp+0xb0]
  407589:	c5 7c 10 37          	vmovups ymm14,YMMWORD PTR [rdi]
  40758d:	c5 7c 10 6f 20       	vmovups ymm13,YMMWORD PTR [rdi+0x20]
  407592:	c4 41 7c 10 20       	vmovups ymm12,YMMWORD PTR [r8]
  407597:	c4 41 7c 10 58 20    	vmovups ymm11,YMMWORD PTR [r8+0x20]
  40759d:	c4 21 7c 10 14 ef    	vmovups ymm10,YMMWORD PTR [rdi+r13*8]
  4075a3:	c4 21 7c 10 4c ef 20 	vmovups ymm9,YMMWORD PTR [rdi+r13*8+0x20]
  4075aa:	c4 01 7c 10 04 e8    	vmovups ymm8,YMMWORD PTR [r8+r13*8]
  4075b0:	c4 81 7c 10 7c e8 20 	vmovups ymm7,YMMWORD PTR [r8+r13*8+0x20]
  4075b7:	c4 a1 7c 10 34 37    	vmovups ymm6,YMMWORD PTR [rdi+r14*1]
  4075bd:	c4 a1 7c 10 6c 37 20 	vmovups ymm5,YMMWORD PTR [rdi+r14*1+0x20]
  4075c4:	c4 81 7c 10 24 30    	vmovups ymm4,YMMWORD PTR [r8+r14*1]
  4075ca:	c4 81 7c 10 5c 30 20 	vmovups ymm3,YMMWORD PTR [r8+r14*1+0x20]
  4075d1:	39 8c 24 b8 00 00 00 	cmp    DWORD PTR [rsp+0xb8],ecx
  4075d8:	0f 8d c7 00 00 00    	jge    4076a5 <compact_b32_s1+0x13f5>
  4075de:	48 89 de             	mov    rsi,rbx
  4075e1:	4c 29 fe             	sub    rsi,r15
  4075e4:	48 03 b4 24 c8 00 00 	add    rsi,QWORD PTR [rsp+0xc8]
  4075eb:	00 
  4075ec:	4d 8d 0c 37          	lea    r9,[r15+rsi*1]
  4075f0:	4c 89 fa             	mov    rdx,r15
  4075f3:	48 29 da             	sub    rdx,rbx
  4075f6:	4b 8d 0c 0f          	lea    rcx,[r15+r9*1]
  4075fa:	4c 8d 1c 0a          	lea    r11,[rdx+rcx*1]
  4075fe:	48 8b 84 24 80 00 00 	mov    rax,QWORD PTR [rsp+0x80]
  407605:	00 
  407606:	4c 01 f9             	add    rcx,r15
  407609:	48 01 d6             	add    rsi,rdx
  40760c:	49 01 d1             	add    r9,rdx
  40760f:	48 01 d1             	add    rcx,rdx
  407612:	48 8b 94 24 88 00 00 	mov    rdx,QWORD PTR [rsp+0x88]
  407619:	00 
  40761a:	4c 01 d0             	add    rax,r10
  40761d:	48 c1 e6 02          	shl    rsi,0x2
  407621:	49 c1 e1 02          	shl    r9,0x2
  407625:	49 c1 e3 02          	shl    r11,0x2
  407629:	48 c1 e1 02          	shl    rcx,0x2
  40762d:	0f 1f 00             	nop    DWORD PTR [rax]
  407630:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  407634:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  407639:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40763e:	48 83 c2 40          	add    rdx,0x40
  407642:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  407647:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40764c:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  407652:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  407657:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  40765c:	c4 e2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [rsi+rax*1]
  407662:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  407667:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  40766c:	c4 c2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [r9+rax*1]
  407672:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  407677:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  40767c:	c4 c2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [r11+rax*1]
  407682:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  407687:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  40768c:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  407692:	48 83 c0 04          	add    rax,0x4
  407696:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  40769b:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  4076a0:	49 39 c2             	cmp    r10,rax
  4076a3:	75 8b                	jne    407630 <compact_b32_s1+0x1380>
  4076a5:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  4076ac:	00 
  4076ad:	c5 7c 11 37          	vmovups YMMWORD PTR [rdi],ymm14
  4076b1:	c5 7c 11 6f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm13
  4076b6:	48 03 9c 24 d8 00 00 	add    rbx,QWORD PTR [rsp+0xd8]
  4076bd:	00 
  4076be:	c4 41 7c 11 20       	vmovups YMMWORD PTR [r8],ymm12
  4076c3:	c4 41 7c 11 58 20    	vmovups YMMWORD PTR [r8+0x20],ymm11
  4076c9:	4c 03 94 24 d0 00 00 	add    r10,QWORD PTR [rsp+0xd0]
  4076d0:	00 
  4076d1:	c4 21 7c 11 14 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm10
  4076d7:	c4 21 7c 11 4c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm9
  4076de:	c4 01 7c 11 04 e8    	vmovups YMMWORD PTR [r8+r13*8],ymm8
  4076e4:	c4 81 7c 11 7c e8 20 	vmovups YMMWORD PTR [r8+r13*8+0x20],ymm7
  4076eb:	c4 a1 7c 11 34 37    	vmovups YMMWORD PTR [rdi+r14*1],ymm6
  4076f1:	c4 a1 7c 11 6c 37 20 	vmovups YMMWORD PTR [rdi+r14*1+0x20],ymm5
  4076f8:	c4 81 7c 11 24 30    	vmovups YMMWORD PTR [r8+r14*1],ymm4
  4076fe:	c4 81 7c 11 5c 30 20 	vmovups YMMWORD PTR [r8+r14*1+0x20],ymm3
  407705:	48 01 c7             	add    rdi,rax
  407708:	49 01 c0             	add    r8,rax
  40770b:	ff 8c 24 c0 00 00 00 	dec    DWORD PTR [rsp+0xc0]
  407712:	0f 85 6a fe ff ff    	jne    407582 <compact_b32_s1+0x12d2>
  407718:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
  40771c:	48 83 44 24 78 20    	add    QWORD PTR [rsp+0x78],0x20
  407722:	48 81 84 24 88 00 00 	add    QWORD PTR [rsp+0x88],0x800
  407729:	00 00 08 00 00 
  40772e:	89 84 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],eax
  407735:	39 84 24 c4 00 00 00 	cmp    DWORD PTR [rsp+0xc4],eax
  40773c:	0f 8f d7 fd ff ff    	jg     407519 <compact_b32_s1+0x1269>
  407742:	48 8b 44 24 f0       	mov    rax,QWORD PTR [rsp-0x10]
  407747:	48 03 84 24 90 00 00 	add    rax,QWORD PTR [rsp+0x90]
  40774e:	00 
  40774f:	48 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rax
  407756:	00 
  407757:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
  40775c:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  407761:	8b 84 24 c0 00 00 00 	mov    eax,DWORD PTR [rsp+0xc0]
  407768:	8b bc 24 c4 00 00 00 	mov    edi,DWORD PTR [rsp+0xc4]
  40776f:	8d 58 20             	lea    ebx,[rax+0x20]
  407772:	39 df                	cmp    edi,ebx
  407774:	89 5c 24 60          	mov    DWORD PTR [rsp+0x60],ebx
  407778:	0f 4e df             	cmovle ebx,edi
  40777b:	f7 d0                	not    eax
  40777d:	01 d8                	add    eax,ebx
  40777f:	89 9c 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],ebx
  407786:	48 8b 5c 24 78       	mov    rbx,QWORD PTR [rsp+0x78]
  40778b:	c7 84 24 b0 00 00 00 	mov    DWORD PTR [rsp+0xb0],0x4
  407792:	04 00 00 00 
  407796:	48 8d 14 03          	lea    rdx,[rbx+rax*1]
  40779a:	48 f7 d0             	not    rax
  40779d:	48 8b 9c 24 98 00 00 	mov    rbx,QWORD PTR [rsp+0x98]
  4077a4:	00 
  4077a5:	48 c1 e0 02          	shl    rax,0x2
  4077a9:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
  4077b0:	00 
  4077b1:	4c 8d 14 93          	lea    r10,[rbx+rdx*4]
  4077b5:	4c 8b 84 24 a0 00 00 	mov    r8,QWORD PTR [rsp+0xa0]
  4077bc:	00 
  4077bd:	48 8b 5c 24 10       	mov    rbx,QWORD PTR [rsp+0x10]
  4077c2:	48 8b bc 24 a8 00 00 	mov    rdi,QWORD PTR [rsp+0xa8]
  4077c9:	00 
  4077ca:	8b b4 24 b8 00 00 00 	mov    esi,DWORD PTR [rsp+0xb8]
  4077d1:	c5 7c 10 37          	vmovups ymm14,YMMWORD PTR [rdi]
  4077d5:	c5 7c 10 6f 20       	vmovups ymm13,YMMWORD PTR [rdi+0x20]
  4077da:	c4 41 7c 10 20       	vmovups ymm12,YMMWORD PTR [r8]
  4077df:	c4 41 7c 10 58 20    	vmovups ymm11,YMMWORD PTR [r8+0x20]
  4077e5:	c4 21 7c 10 14 ef    	vmovups ymm10,YMMWORD PTR [rdi+r13*8]
  4077eb:	c4 21 7c 10 4c ef 20 	vmovups ymm9,YMMWORD PTR [rdi+r13*8+0x20]
  4077f2:	c4 01 7c 10 04 e8    	vmovups ymm8,YMMWORD PTR [r8+r13*8]
  4077f8:	c4 81 7c 10 7c e8 20 	vmovups ymm7,YMMWORD PTR [r8+r13*8+0x20]
  4077ff:	c4 a1 7c 10 34 37    	vmovups ymm6,YMMWORD PTR [rdi+r14*1]
  407805:	c4 a1 7c 10 6c 37 20 	vmovups ymm5,YMMWORD PTR [rdi+r14*1+0x20]
  40780c:	c4 81 7c 10 24 30    	vmovups ymm4,YMMWORD PTR [r8+r14*1]
  407812:	c4 81 7c 10 5c 30 20 	vmovups ymm3,YMMWORD PTR [r8+r14*1+0x20]
  407819:	39 b4 24 c0 00 00 00 	cmp    DWORD PTR [rsp+0xc0],esi
  407820:	0f 8d c7 00 00 00    	jge    4078ed <compact_b32_s1+0x163d>
  407826:	48 89 de             	mov    rsi,rbx
  407829:	4c 29 fe             	sub    rsi,r15
  40782c:	48 03 b4 24 c8 00 00 	add    rsi,QWORD PTR [rsp+0xc8]
  407833:	00 
  407834:	4d 8d 0c 37          	lea    r9,[r15+rsi*1]
  407838:	4c 89 fa             	mov    rdx,r15
  40783b:	48 29 da             	sub    rdx,rbx
  40783e:	4b 8d 0c 0f          	lea    rcx,[r15+r9*1]
  407842:	4c 8d 1c 0a          	lea    r11,[rdx+rcx*1]
  407846:	48 8b 84 24 80 00 00 	mov    rax,QWORD PTR [rsp+0x80]
  40784d:	00 
  40784e:	4c 01 f9             	add    rcx,r15
  407851:	48 01 d6             	add    rsi,rdx
  407854:	49 01 d1             	add    r9,rdx
  407857:	48 01 d1             	add    rcx,rdx
  40785a:	48 8b 94 24 88 00 00 	mov    rdx,QWORD PTR [rsp+0x88]
  407861:	00 
  407862:	4c 01 d0             	add    rax,r10
  407865:	48 c1 e6 02          	shl    rsi,0x2
  407869:	49 c1 e1 02          	shl    r9,0x2
  40786d:	49 c1 e3 02          	shl    r11,0x2
  407871:	48 c1 e1 02          	shl    rcx,0x2
  407875:	0f 1f 00             	nop    DWORD PTR [rax]
  407878:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  40787c:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  407881:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  407886:	48 83 c2 40          	add    rdx,0x40
  40788a:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  40788f:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  407894:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  40789a:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  40789f:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  4078a4:	c4 e2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [rsi+rax*1]
  4078aa:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  4078af:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  4078b4:	c4 c2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [r9+rax*1]
  4078ba:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  4078bf:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  4078c4:	c4 c2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [r11+rax*1]
  4078ca:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  4078cf:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  4078d4:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  4078da:	48 83 c0 04          	add    rax,0x4
  4078de:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  4078e3:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  4078e8:	49 39 c2             	cmp    r10,rax
  4078eb:	75 8b                	jne    407878 <compact_b32_s1+0x15c8>
  4078ed:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  4078f4:	00 
  4078f5:	c5 7c 11 37          	vmovups YMMWORD PTR [rdi],ymm14
  4078f9:	c5 7c 11 6f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm13
  4078fe:	48 03 9c 24 d8 00 00 	add    rbx,QWORD PTR [rsp+0xd8]
  407905:	00 
  407906:	c4 41 7c 11 20       	vmovups YMMWORD PTR [r8],ymm12
  40790b:	c4 41 7c 11 58 20    	vmovups YMMWORD PTR [r8+0x20],ymm11
  407911:	4c 03 94 24 d0 00 00 	add    r10,QWORD PTR [rsp+0xd0]
  407918:	00 
  407919:	c4 21 7c 11 14 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm10
  40791f:	c4 21 7c 11 4c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm9
  407926:	c4 01 7c 11 04 e8    	vmovups YMMWORD PTR [r8+r13*8],ymm8
  40792c:	c4 81 7c 11 7c e8 20 	vmovups YMMWORD PTR [r8+r13*8+0x20],ymm7
  407933:	c4 a1 7c 11 34 37    	vmovups YMMWORD PTR [rdi+r14*1],ymm6
  407939:	c4 a1 7c 11 6c 37 20 	vmovups YMMWORD PTR [rdi+r14*1+0x20],ymm5
  407940:	c4 81 7c 11 24 30    	vmovups YMMWORD PTR [r8+r14*1],ymm4
  407946:	c4 81 7c 11 5c 30 20 	vmovups YMMWORD PTR [r8+r14*1+0x20],ymm3
  40794d:	48 01 c7             	add    rdi,rax
  407950:	49 01 c0             	add    r8,rax
  407953:	ff 8c 24 b0 00 00 00 	dec    DWORD PTR [rsp+0xb0]
  40795a:	0f 85 6a fe ff ff    	jne    4077ca <compact_b32_s1+0x151a>
  407960:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
  407964:	48 83 44 24 78 20    	add    QWORD PTR [rsp+0x78],0x20
  40796a:	48 81 84 24 88 00 00 	add    QWORD PTR [rsp+0x88],0x800
  407971:	00 00 08 00 00 
  407976:	89 84 24 c0 00 00 00 	mov    DWORD PTR [rsp+0xc0],eax
  40797d:	39 84 24 c4 00 00 00 	cmp    DWORD PTR [rsp+0xc4],eax
  407984:	0f 8f d7 fd ff ff    	jg     407761 <compact_b32_s1+0x14b1>
  40798a:	48 83 84 24 a8 00 00 	add    QWORD PTR [rsp+0xa8],0x40
  407991:	00 40 
  407993:	48 8b 7c 24 90       	mov    rdi,QWORD PTR [rsp-0x70]
  407998:	48 83 84 24 a0 00 00 	add    QWORD PTR [rsp+0xa0],0x40
  40799f:	00 40 
  4079a1:	48 01 bc 24 90 00 00 	add    QWORD PTR [rsp+0x90],rdi
  4079a8:	00 
  4079a9:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  4079b0:	00 
  4079b1:	48 3b 44 24 98       	cmp    rax,QWORD PTR [rsp-0x68]
  4079b6:	0f 85 0f eb ff ff    	jne    4064cb <compact_b32_s1+0x21b>
  4079bc:	c5 f8 77             	vzeroupper 
  4079bf:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  4079c3:	5b                   	pop    rbx
  4079c4:	41 5c                	pop    r12
  4079c6:	41 5d                	pop    r13
  4079c8:	41 5e                	pop    r14
  4079ca:	41 5f                	pop    r15
  4079cc:	5d                   	pop    rbp
  4079cd:	c3                   	ret    
  4079ce:	c5 e0 57 db          	vxorps xmm3,xmm3,xmm3
  4079d2:	31 c9                	xor    ecx,ecx
  4079d4:	c5 fc 28 e3          	vmovaps ymm4,ymm3
  4079d8:	c5 fc 28 eb          	vmovaps ymm5,ymm3
  4079dc:	c5 fc 28 f3          	vmovaps ymm6,ymm3
  4079e0:	c5 fc 28 fb          	vmovaps ymm7,ymm3
  4079e4:	c5 7c 28 c3          	vmovaps ymm8,ymm3
  4079e8:	c5 7c 28 cb          	vmovaps ymm9,ymm3
  4079ec:	c5 7c 28 d3          	vmovaps ymm10,ymm3
  4079f0:	c5 7c 28 db          	vmovaps ymm11,ymm3
  4079f4:	c5 7c 28 e3          	vmovaps ymm12,ymm3
  4079f8:	c5 7c 28 eb          	vmovaps ymm13,ymm3
  4079fc:	c5 7c 28 f3          	vmovaps ymm14,ymm3
  407a00:	e9 91 eb ff ff       	jmp    406596 <compact_b32_s1+0x2e6>
  407a05:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  407a0c:	00 00 00 00 

0000000000407a10 <compact_b32_s2>:
  407a10:	55                   	push   rbp
  407a11:	48 89 e5             	mov    rbp,rsp
  407a14:	41 57                	push   r15
  407a16:	41 56                	push   r14
  407a18:	41 55                	push   r13
  407a1a:	41 54                	push   r12
  407a1c:	53                   	push   rbx
  407a1d:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  407a21:	48 81 ec 08 01 00 00 	sub    rsp,0x108
  407a28:	48 89 bc 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rdi
  407a2f:	00 
  407a30:	48 89 b4 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rsi
  407a37:	00 
  407a38:	89 8c 24 e4 00 00 00 	mov    DWORD PTR [rsp+0xe4],ecx
  407a3f:	45 85 c0             	test   r8d,r8d
  407a42:	0f 8e 2d 17 00 00    	jle    409175 <compact_b32_s2+0x1765>
  407a48:	48 63 d9             	movsxd rbx,ecx
  407a4b:	4d 63 e0             	movsxd r12,r8d
  407a4e:	4a 8d 04 a2          	lea    rax,[rdx+r12*4]
  407a52:	49 89 d7             	mov    r15,rdx
  407a55:	48 89 94 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],rdx
  407a5c:	00 
  407a5d:	48 8d 14 dd 00 00 00 	lea    rdx,[rbx*8+0x0]
  407a64:	00 
  407a65:	48 89 84 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],rax
  407a6c:	00 
  407a6d:	48 8d 04 1a          	lea    rax,[rdx+rbx*1]
  407a71:	48 c1 e0 06          	shl    rax,0x6
  407a75:	48 89 44 24 a0       	mov    QWORD PTR [rsp-0x60],rax
  407a7a:	41 8d 40 ff          	lea    eax,[r8-0x1]
  407a7e:	c1 e8 04             	shr    eax,0x4
  407a81:	48 c1 e0 06          	shl    rax,0x6
  407a85:	49 8d 44 07 40       	lea    rax,[r15+rax*1+0x40]
  407a8a:	48 89 44 24 f0       	mov    QWORD PTR [rsp-0x10],rax
  407a8f:	43 8d 04 40          	lea    eax,[r8+r8*2]
  407a93:	4c 8d 1c 1b          	lea    r11,[rbx+rbx*1]
  407a97:	01 c0                	add    eax,eax
  407a99:	49 89 fa             	mov    r10,rdi
  407a9c:	48 98                	cdqe   
  407a9e:	4c 89 df             	mov    rdi,r11
  407aa1:	48 01 df             	add    rdi,rbx
  407aa4:	48 c1 e0 02          	shl    rax,0x2
  407aa8:	48 89 84 24 00 01 00 	mov    QWORD PTR [rsp+0x100],rax
  407aaf:	00 
  407ab0:	48 8d 04 bd 00 00 00 	lea    rax,[rdi*4+0x0]
  407ab7:	00 
  407ab8:	48 89 84 24 f8 00 00 	mov    QWORD PTR [rsp+0xf8],rax
  407abf:	00 
  407ac0:	48 89 d8             	mov    rax,rbx
  407ac3:	49 89 f6             	mov    r14,rsi
  407ac6:	48 c1 e0 06          	shl    rax,0x6
  407aca:	4c 01 f0             	add    rax,r14
  407acd:	48 89 44 24 c8       	mov    QWORD PTR [rsp-0x38],rax
  407ad2:	48 89 f8             	mov    rax,rdi
  407ad5:	48 c1 e0 04          	shl    rax,0x4
  407ad9:	48 89 84 24 f0 00 00 	mov    QWORD PTR [rsp+0xf0],rax
  407ae0:	00 
  407ae1:	48 89 d8             	mov    rax,rbx
  407ae4:	48 c1 e0 07          	shl    rax,0x7
  407ae8:	48 63 4d 10          	movsxd rcx,DWORD PTR [rbp+0x10]
  407aec:	4c 01 f0             	add    rax,r14
  407aef:	48 89 44 24 a8       	mov    QWORD PTR [rsp-0x58],rax
  407af4:	48 89 d8             	mov    rax,rbx
  407af7:	48 0f af c1          	imul   rax,rcx
  407afb:	4c 8d 0c 9d 00 00 00 	lea    r9,[rbx*4+0x0]
  407b02:	00 
  407b03:	4d 01 ca             	add    r10,r9
  407b06:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
  407b0b:	48 89 f8             	mov    rax,rdi
  407b0e:	48 c1 e0 06          	shl    rax,0x6
  407b12:	4c 01 f0             	add    rax,r14
  407b15:	48 89 44 24 e0       	mov    QWORD PTR [rsp-0x20],rax
  407b1a:	48 8d 41 02          	lea    rax,[rcx+0x2]
  407b1e:	48 0f af c3          	imul   rax,rbx
  407b22:	4c 89 54 24 18       	mov    QWORD PTR [rsp+0x18],r10
  407b27:	4d 01 ca             	add    r10,r9
  407b2a:	4c 89 54 24 10       	mov    QWORD PTR [rsp+0x10],r10
  407b2f:	48 89 44 24 60       	mov    QWORD PTR [rsp+0x60],rax
  407b34:	49 89 c2             	mov    r10,rax
  407b37:	48 89 d8             	mov    rax,rbx
  407b3a:	48 f7 d8             	neg    rax
  407b3d:	4c 8d 04 00          	lea    r8,[rax+rax*1]
  407b41:	48 8d 41 01          	lea    rax,[rcx+0x1]
  407b45:	48 0f af c3          	imul   rax,rbx
  407b49:	48 8d 34 09          	lea    rsi,[rcx+rcx*1]
  407b4d:	4c 89 9c 24 90 00 00 	mov    QWORD PTR [rsp+0x90],r11
  407b54:	00 
  407b55:	48 89 04 24          	mov    QWORD PTR [rsp],rax
  407b59:	48 89 d8             	mov    rax,rbx
  407b5c:	48 c1 e0 08          	shl    rax,0x8
  407b60:	4c 01 f0             	add    rax,r14
  407b63:	48 89 44 24 b0       	mov    QWORD PTR [rsp-0x50],rax
  407b68:	4c 89 d0             	mov    rax,r10
  407b6b:	4c 29 d8             	sub    rax,r11
  407b6e:	48 01 f8             	add    rax,rdi
  407b71:	4c 89 d9             	mov    rcx,r11
  407b74:	48 89 44 24 48       	mov    QWORD PTR [rsp+0x48],rax
  407b79:	49 89 c3             	mov    r11,rax
  407b7c:	4c 89 c8             	mov    rax,r9
  407b7f:	48 01 d8             	add    rax,rbx
  407b82:	48 c1 e0 06          	shl    rax,0x6
  407b86:	4c 01 f0             	add    rax,r14
  407b89:	48 89 44 24 c0       	mov    QWORD PTR [rsp-0x40],rax
  407b8e:	4c 89 d8             	mov    rax,r11
  407b91:	48 29 c8             	sub    rax,rcx
  407b94:	48 01 f8             	add    rax,rdi
  407b97:	49 89 fb             	mov    r11,rdi
  407b9a:	48 89 44 24 40       	mov    QWORD PTR [rsp+0x40],rax
  407b9f:	4c 89 d8             	mov    rax,r11
  407ba2:	48 c1 e0 07          	shl    rax,0x7
  407ba6:	4c 01 f0             	add    rax,r14
  407ba9:	48 89 7c 24 28       	mov    QWORD PTR [rsp+0x28],rdi
  407bae:	4d 89 e7             	mov    r15,r12
  407bb1:	48 89 df             	mov    rdi,rbx
  407bb4:	48 89 44 24 d8       	mov    QWORD PTR [rsp-0x28],rax
  407bb9:	48 8d 46 02          	lea    rax,[rsi+0x2]
  407bbd:	48 89 5c 24 58       	mov    QWORD PTR [rsp+0x58],rbx
  407bc2:	49 c1 e7 04          	shl    r15,0x4
  407bc6:	48 0f af de          	imul   rbx,rsi
  407bca:	48 0f af c7          	imul   rax,rdi
  407bce:	4c 89 8c 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],r9
  407bd5:	00 
  407bd6:	48 89 5c 24 d0       	mov    QWORD PTR [rsp-0x30],rbx
  407bdb:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
  407be0:	48 8d 46 01          	lea    rax,[rsi+0x1]
  407be4:	48 0f af c7          	imul   rax,rdi
  407be8:	4c 01 db             	add    rbx,r11
  407beb:	48 89 5c 24 38       	mov    QWORD PTR [rsp+0x38],rbx
  407bf0:	48 89 44 24 b8       	mov    QWORD PTR [rsp-0x48],rax
  407bf5:	48 69 c7 c0 01 00 00 	imul   rax,rdi,0x1c0
  407bfc:	48 89 fb             	mov    rbx,rdi
  407bff:	48 c1 e3 04          	shl    rbx,0x4
  407c03:	4c 01 f0             	add    rax,r14
  407c06:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  407c0b:	48 89 f8             	mov    rax,rdi
  407c0e:	48 c1 e0 09          	shl    rax,0x9
  407c12:	4c 01 f0             	add    rax,r14
  407c15:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  407c1a:	48 8d 46 04          	lea    rax,[rsi+0x4]
  407c1e:	48 0f af c7          	imul   rax,rdi
  407c22:	4c 89 84 24 e8 00 00 	mov    QWORD PTR [rsp+0xe8],r8
  407c29:	00 
  407c2a:	4d 89 e5             	mov    r13,r12
  407c2d:	48 89 44 24 30       	mov    QWORD PTR [rsp+0x30],rax
  407c32:	48 89 c8             	mov    rax,rcx
  407c35:	48 c7 84 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],0x0
  407c3c:	00 00 00 00 00 
  407c41:	48 89 5c 24 20       	mov    QWORD PTR [rsp+0x20],rbx
  407c46:	4c 29 c0             	sub    rax,r8
  407c49:	4c 8d 34 85 00 00 00 	lea    r14,[rax*4+0x0]
  407c50:	00 
  407c51:	49 89 d4             	mov    r12,rdx
  407c54:	8b 84 24 e4 00 00 00 	mov    eax,DWORD PTR [rsp+0xe4]
  407c5b:	c7 84 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],0x0
  407c62:	00 00 00 00 
  407c66:	85 c0                	test   eax,eax
  407c68:	0f 8e d2 14 00 00    	jle    409140 <compact_b32_s2+0x1730>
  407c6e:	4c 89 b4 24 98 00 00 	mov    QWORD PTR [rsp+0x98],r14
  407c75:	00 
  407c76:	4c 89 a4 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],r12
  407c7d:	00 
  407c7e:	8b 84 24 b8 00 00 00 	mov    eax,DWORD PTR [rsp+0xb8]
  407c85:	4c 8b 64 24 20       	mov    r12,QWORD PTR [rsp+0x20]
  407c8a:	8d 58 20             	lea    ebx,[rax+0x20]
  407c8d:	8b 84 24 e4 00 00 00 	mov    eax,DWORD PTR [rsp+0xe4]
  407c94:	89 9c 24 b0 00 00 00 	mov    DWORD PTR [rsp+0xb0],ebx
  407c9b:	39 d8                	cmp    eax,ebx
  407c9d:	0f 4e d8             	cmovle ebx,eax
  407ca0:	48 8b 84 24 90 00 00 	mov    rax,QWORD PTR [rsp+0x90]
  407ca7:	00 
  407ca8:	c7 84 24 e0 00 00 00 	mov    DWORD PTR [rsp+0xe0],0x4
  407caf:	04 00 00 00 
  407cb3:	48 89 84 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],rax
  407cba:	00 
  407cbb:	4c 8b 84 24 c0 00 00 	mov    r8,QWORD PTR [rsp+0xc0]
  407cc2:	00 
  407cc3:	48 8b bc 24 c8 00 00 	mov    rdi,QWORD PTR [rsp+0xc8]
  407cca:	00 
  407ccb:	45 31 f6             	xor    r14d,r14d
  407cce:	8b 84 24 b8 00 00 00 	mov    eax,DWORD PTR [rsp+0xb8]
  407cd5:	85 c0                	test   eax,eax
  407cd7:	0f 84 a7 14 00 00    	je     409184 <compact_b32_s2+0x1774>
  407cdd:	c5 7c 10 37          	vmovups ymm14,YMMWORD PTR [rdi]
  407ce1:	c5 7c 10 6f 20       	vmovups ymm13,YMMWORD PTR [rdi+0x20]
  407ce6:	c4 41 7c 10 20       	vmovups ymm12,YMMWORD PTR [r8]
  407ceb:	c4 41 7c 10 58 20    	vmovups ymm11,YMMWORD PTR [r8+0x20]
  407cf1:	c4 21 7c 10 14 ef    	vmovups ymm10,YMMWORD PTR [rdi+r13*8]
  407cf7:	c4 21 7c 10 4c ef 20 	vmovups ymm9,YMMWORD PTR [rdi+r13*8+0x20]
  407cfe:	c4 01 7c 10 04 e8    	vmovups ymm8,YMMWORD PTR [r8+r13*8]
  407d04:	c4 81 7c 10 7c e8 20 	vmovups ymm7,YMMWORD PTR [r8+r13*8+0x20]
  407d0b:	c4 a1 7c 10 34 3f    	vmovups ymm6,YMMWORD PTR [rdi+r15*1]
  407d11:	c4 a1 7c 10 6c 3f 20 	vmovups ymm5,YMMWORD PTR [rdi+r15*1+0x20]
  407d18:	c4 81 7c 10 24 38    	vmovups ymm4,YMMWORD PTR [r8+r15*1]
  407d1e:	c4 81 7c 10 5c 38 20 	vmovups ymm3,YMMWORD PTR [r8+r15*1+0x20]
  407d25:	89 c1                	mov    ecx,eax
  407d27:	39 c3                	cmp    ebx,eax
  407d29:	0f 8e e7 00 00 00    	jle    407e16 <compact_b32_s2+0x406>
  407d2f:	4c 8b 9c 24 d0 00 00 	mov    r11,QWORD PTR [rsp+0xd0]
  407d36:	00 
  407d37:	48 8b b4 24 d8 00 00 	mov    rsi,QWORD PTR [rsp+0xd8]
  407d3e:	00 
  407d3f:	48 63 c1             	movsxd rax,ecx
  407d42:	4c 8b 94 24 88 00 00 	mov    r10,QWORD PTR [rsp+0x88]
  407d49:	00 
  407d4a:	4c 01 de             	add    rsi,r11
  407d4d:	48 89 c2             	mov    rdx,rax
  407d50:	4d 29 f3             	sub    r11,r14
  407d53:	4c 01 f0             	add    rax,r14
  407d56:	49 89 f1             	mov    r9,rsi
  407d59:	48 c1 e2 06          	shl    rdx,0x6
  407d5d:	49 8d 04 82          	lea    rax,[r10+rax*4]
  407d61:	48 03 b4 24 d8 00 00 	add    rsi,QWORD PTR [rsp+0xd8]
  407d68:	00 
  407d69:	4d 89 da             	mov    r10,r11
  407d6c:	4c 8b 9c 24 d8 00 00 	mov    r11,QWORD PTR [rsp+0xd8]
  407d73:	00 
  407d74:	48 03 94 24 a8 00 00 	add    rdx,QWORD PTR [rsp+0xa8]
  407d7b:	00 
  407d7c:	4d 29 f1             	sub    r9,r14
  407d7f:	4c 29 f6             	sub    rsi,r14
  407d82:	48 03 94 24 80 00 00 	add    rdx,QWORD PTR [rsp+0x80]
  407d89:	00 
  407d8a:	49 c1 e2 02          	shl    r10,0x2
  407d8e:	49 c1 e1 02          	shl    r9,0x2
  407d92:	49 c1 e3 03          	shl    r11,0x3
  407d96:	48 c1 e6 02          	shl    rsi,0x2
  407d9a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  407da0:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  407da4:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  407da9:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  407dae:	ff c1                	inc    ecx
  407db0:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  407db5:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  407dba:	c4 c2 7d 18 14 02    	vbroadcastss ymm2,DWORD PTR [r10+rax*1]
  407dc0:	48 83 c2 40          	add    rdx,0x40
  407dc4:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  407dc9:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  407dce:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  407dd4:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  407dd9:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  407dde:	c4 c2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [r9+rax*1]
  407de4:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  407de9:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  407dee:	c4 a2 7d 18 14 18    	vbroadcastss ymm2,DWORD PTR [rax+r11*1]
  407df4:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  407df9:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  407dfe:	c4 e2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [rsi+rax*1]
  407e04:	48 83 c0 04          	add    rax,0x4
  407e08:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  407e0d:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  407e12:	39 cb                	cmp    ebx,ecx
  407e14:	7f 8a                	jg     407da0 <compact_b32_s2+0x390>
  407e16:	48 8b 84 24 00 01 00 	mov    rax,QWORD PTR [rsp+0x100]
  407e1d:	00 
  407e1e:	48 8b 8c 24 f8 00 00 	mov    rcx,QWORD PTR [rsp+0xf8]
  407e25:	00 
  407e26:	c5 7c 11 37          	vmovups YMMWORD PTR [rdi],ymm14
  407e2a:	c5 7c 11 6f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm13
  407e2f:	48 01 8c 24 d0 00 00 	add    QWORD PTR [rsp+0xd0],rcx
  407e36:	00 
  407e37:	c4 41 7c 11 20       	vmovups YMMWORD PTR [r8],ymm12
  407e3c:	c4 41 7c 11 58 20    	vmovups YMMWORD PTR [r8+0x20],ymm11
  407e42:	49 01 ce             	add    r14,rcx
  407e45:	c4 21 7c 11 14 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm10
  407e4b:	c4 21 7c 11 4c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm9
  407e52:	c4 01 7c 11 04 e8    	vmovups YMMWORD PTR [r8+r13*8],ymm8
  407e58:	c4 81 7c 11 7c e8 20 	vmovups YMMWORD PTR [r8+r13*8+0x20],ymm7
  407e5f:	c4 a1 7c 11 34 3f    	vmovups YMMWORD PTR [rdi+r15*1],ymm6
  407e65:	c4 a1 7c 11 6c 3f 20 	vmovups YMMWORD PTR [rdi+r15*1+0x20],ymm5
  407e6c:	c4 81 7c 11 24 38    	vmovups YMMWORD PTR [r8+r15*1],ymm4
  407e72:	c4 81 7c 11 5c 38 20 	vmovups YMMWORD PTR [r8+r15*1+0x20],ymm3
  407e79:	48 01 c7             	add    rdi,rax
  407e7c:	49 01 c0             	add    r8,rax
  407e7f:	ff 8c 24 e0 00 00 00 	dec    DWORD PTR [rsp+0xe0]
  407e86:	0f 85 42 fe ff ff    	jne    407cce <compact_b32_s2+0x2be>
  407e8c:	8b 84 24 b0 00 00 00 	mov    eax,DWORD PTR [rsp+0xb0]
  407e93:	89 84 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],eax
  407e9a:	39 84 24 e4 00 00 00 	cmp    DWORD PTR [rsp+0xe4],eax
  407ea1:	0f 8f e3 fd ff ff    	jg     407c8a <compact_b32_s2+0x27a>
  407ea7:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  407eae:	00 
  407eaf:	4c 8b b4 24 98 00 00 	mov    r14,QWORD PTR [rsp+0x98]
  407eb6:	00 
  407eb7:	48 03 44 24 c8       	add    rax,QWORD PTR [rsp-0x38]
  407ebc:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  407ec3:	00 
  407ec4:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
  407ec9:	4c 8b a4 24 a0 00 00 	mov    r12,QWORD PTR [rsp+0xa0]
  407ed0:	00 
  407ed1:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  407ed6:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
  407edb:	4c 89 64 24 98       	mov    QWORD PTR [rsp-0x68],r12
  407ee0:	48 89 44 24 70       	mov    QWORD PTR [rsp+0x70],rax
  407ee5:	48 8b 84 24 88 00 00 	mov    rax,QWORD PTR [rsp+0x88]
  407eec:	00 
  407eed:	4c 89 74 24 90       	mov    QWORD PTR [rsp-0x70],r14
  407ef2:	48 83 c0 04          	add    rax,0x4
  407ef6:	48 89 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],rax
  407efd:	00 
  407efe:	48 8b 5c 24 20       	mov    rbx,QWORD PTR [rsp+0x20]
  407f03:	8b 84 24 e0 00 00 00 	mov    eax,DWORD PTR [rsp+0xe0]
  407f0a:	8b b4 24 e4 00 00 00 	mov    esi,DWORD PTR [rsp+0xe4]
  407f11:	8d 78 20             	lea    edi,[rax+0x20]
  407f14:	39 fe                	cmp    esi,edi
  407f16:	89 7c 24 6c          	mov    DWORD PTR [rsp+0x6c],edi
  407f1a:	0f 4e fe             	cmovle edi,esi
  407f1d:	f7 d0                	not    eax
  407f1f:	01 f8                	add    eax,edi
  407f21:	89 bc 24 a0 00 00 00 	mov    DWORD PTR [rsp+0xa0],edi
  407f28:	48 8b bc 24 b0 00 00 	mov    rdi,QWORD PTR [rsp+0xb0]
  407f2f:	00 
  407f30:	48 03 44 24 70       	add    rax,QWORD PTR [rsp+0x70]
  407f35:	4c 8d 14 87          	lea    r10,[rdi+rax*4]
  407f39:	48 8b 44 24 78       	mov    rax,QWORD PTR [rsp+0x78]
  407f3e:	c7 84 24 d0 00 00 00 	mov    DWORD PTR [rsp+0xd0],0x4
  407f45:	04 00 00 00 
  407f49:	48 89 84 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],rax
  407f50:	00 
  407f51:	4c 8b 64 24 58       	mov    r12,QWORD PTR [rsp+0x58]
  407f56:	4c 8b 74 24 28       	mov    r14,QWORD PTR [rsp+0x28]
  407f5b:	48 8b bc 24 c0 00 00 	mov    rdi,QWORD PTR [rsp+0xc0]
  407f62:	00 
  407f63:	48 8b b4 24 c8 00 00 	mov    rsi,QWORD PTR [rsp+0xc8]
  407f6a:	00 
  407f6b:	8b 8c 24 a0 00 00 00 	mov    ecx,DWORD PTR [rsp+0xa0]
  407f72:	c5 7c 10 36          	vmovups ymm14,YMMWORD PTR [rsi]
  407f76:	c5 7c 10 6e 20       	vmovups ymm13,YMMWORD PTR [rsi+0x20]
  407f7b:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  407f7f:	c5 7c 10 5f 20       	vmovups ymm11,YMMWORD PTR [rdi+0x20]
  407f84:	c4 21 7c 10 14 ee    	vmovups ymm10,YMMWORD PTR [rsi+r13*8]
  407f8a:	c4 21 7c 10 4c ee 20 	vmovups ymm9,YMMWORD PTR [rsi+r13*8+0x20]
  407f91:	c4 21 7c 10 04 ef    	vmovups ymm8,YMMWORD PTR [rdi+r13*8]
  407f97:	c4 a1 7c 10 7c ef 20 	vmovups ymm7,YMMWORD PTR [rdi+r13*8+0x20]
  407f9e:	c4 a1 7c 10 34 3e    	vmovups ymm6,YMMWORD PTR [rsi+r15*1]
  407fa4:	c4 a1 7c 10 6c 3e 20 	vmovups ymm5,YMMWORD PTR [rsi+r15*1+0x20]
  407fab:	c4 a1 7c 10 24 3f    	vmovups ymm4,YMMWORD PTR [rdi+r15*1]
  407fb1:	c4 a1 7c 10 5c 3f 20 	vmovups ymm3,YMMWORD PTR [rdi+r15*1+0x20]
  407fb8:	39 8c 24 e0 00 00 00 	cmp    DWORD PTR [rsp+0xe0],ecx
  407fbf:	0f 8d c0 00 00 00    	jge    408085 <compact_b32_s2+0x675>
  407fc5:	48 8b 8c 24 d8 00 00 	mov    rcx,QWORD PTR [rsp+0xd8]
  407fcc:	00 
  407fcd:	4d 89 f1             	mov    r9,r14
  407fd0:	49 8d 04 0e          	lea    rax,[r14+rcx*1]
  407fd4:	49 89 c0             	mov    r8,rax
  407fd7:	48 01 c8             	add    rax,rcx
  407fda:	4c 29 e0             	sub    rax,r12
  407fdd:	4d 29 e1             	sub    r9,r12
  407fe0:	4d 29 e0             	sub    r8,r12
  407fe3:	4c 8d 1c cd 00 00 00 	lea    r11,[rcx*8+0x0]
  407fea:	00 
  407feb:	48 8b 94 24 98 00 00 	mov    rdx,QWORD PTR [rsp+0x98]
  407ff2:	00 
  407ff3:	48 8d 0c 85 00 00 00 	lea    rcx,[rax*4+0x0]
  407ffa:	00 
  407ffb:	48 8b 84 24 b8 00 00 	mov    rax,QWORD PTR [rsp+0xb8]
  408002:	00 
  408003:	49 c1 e1 02          	shl    r9,0x2
  408007:	49 c1 e0 02          	shl    r8,0x2
  40800b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  408010:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  408014:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  408019:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40801e:	48 83 c2 40          	add    rdx,0x40
  408022:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  408027:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40802c:	c4 c2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [r9+rax*1]
  408032:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  408037:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  40803c:	c4 e2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [rbx+rax*1]
  408042:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  408047:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  40804c:	c4 c2 7d 18 14 00    	vbroadcastss ymm2,DWORD PTR [r8+rax*1]
  408052:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  408057:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  40805c:	c4 c2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [r11+rax*1]
  408062:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  408067:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  40806c:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  408072:	48 83 c0 04          	add    rax,0x4
  408076:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  40807b:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  408080:	4c 39 d0             	cmp    rax,r10
  408083:	75 8b                	jne    408010 <compact_b32_s2+0x600>
  408085:	48 8b 84 24 00 01 00 	mov    rax,QWORD PTR [rsp+0x100]
  40808c:	00 
  40808d:	c5 7c 11 36          	vmovups YMMWORD PTR [rsi],ymm14
  408091:	c5 7c 11 6e 20       	vmovups YMMWORD PTR [rsi+0x20],ymm13
  408096:	48 8b 8c 24 f0 00 00 	mov    rcx,QWORD PTR [rsp+0xf0]
  40809d:	00 
  40809e:	c5 7c 11 27          	vmovups YMMWORD PTR [rdi],ymm12
  4080a2:	c5 7c 11 5f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm11
  4080a7:	c4 21 7c 11 14 ee    	vmovups YMMWORD PTR [rsi+r13*8],ymm10
  4080ad:	c4 21 7c 11 4c ee 20 	vmovups YMMWORD PTR [rsi+r13*8+0x20],ymm9
  4080b4:	c4 21 7c 11 04 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm8
  4080ba:	c4 a1 7c 11 7c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm7
  4080c1:	c4 a1 7c 11 34 3e    	vmovups YMMWORD PTR [rsi+r15*1],ymm6
  4080c7:	c4 a1 7c 11 6c 3e 20 	vmovups YMMWORD PTR [rsi+r15*1+0x20],ymm5
  4080ce:	48 01 c6             	add    rsi,rax
  4080d1:	c4 a1 7c 11 24 3f    	vmovups YMMWORD PTR [rdi+r15*1],ymm4
  4080d7:	c4 a1 7c 11 5c 3f 20 	vmovups YMMWORD PTR [rdi+r15*1+0x20],ymm3
  4080de:	48 01 c7             	add    rdi,rax
  4080e1:	48 8b 84 24 f8 00 00 	mov    rax,QWORD PTR [rsp+0xf8]
  4080e8:	00 
  4080e9:	48 01 8c 24 b8 00 00 	add    QWORD PTR [rsp+0xb8],rcx
  4080f0:	00 
  4080f1:	49 01 c6             	add    r14,rax
  4080f4:	49 01 c4             	add    r12,rax
  4080f7:	49 01 ca             	add    r10,rcx
  4080fa:	ff 8c 24 d0 00 00 00 	dec    DWORD PTR [rsp+0xd0]
  408101:	0f 85 64 fe ff ff    	jne    407f6b <compact_b32_s2+0x55b>
  408107:	8b 44 24 6c          	mov    eax,DWORD PTR [rsp+0x6c]
  40810b:	48 83 44 24 70 20    	add    QWORD PTR [rsp+0x70],0x20
  408111:	48 83 6c 24 78 80    	sub    QWORD PTR [rsp+0x78],0xffffffffffffff80
  408117:	48 81 84 24 98 00 00 	add    QWORD PTR [rsp+0x98],0x800
  40811e:	00 00 08 00 00 
  408123:	89 84 24 e0 00 00 00 	mov    DWORD PTR [rsp+0xe0],eax
  40812a:	39 84 24 e4 00 00 00 	cmp    DWORD PTR [rsp+0xe4],eax
  408131:	0f 8f cc fd ff ff    	jg     407f03 <compact_b32_s2+0x4f3>
  408137:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  40813e:	00 
  40813f:	48 8b 5c 24 20       	mov    rbx,QWORD PTR [rsp+0x20]
  408144:	48 03 44 24 a8       	add    rax,QWORD PTR [rsp-0x58]
  408149:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  408150:	00 
  408151:	48 8b 44 24 10       	mov    rax,QWORD PTR [rsp+0x10]
  408156:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  40815b:	48 8b 84 24 90 00 00 	mov    rax,QWORD PTR [rsp+0x90]
  408162:	00 
  408163:	48 89 44 24 70       	mov    QWORD PTR [rsp+0x70],rax
  408168:	8b 84 24 d0 00 00 00 	mov    eax,DWORD PTR [rsp+0xd0]
  40816f:	8b bc 24 e4 00 00 00 	mov    edi,DWORD PTR [rsp+0xe4]
  408176:	8d 70 20             	lea    esi,[rax+0x20]
  408179:	39 f7                	cmp    edi,esi
  40817b:	89 74 24 6c          	mov    DWORD PTR [rsp+0x6c],esi
  40817f:	0f 4e f7             	cmovle esi,edi
  408182:	f7 d0                	not    eax
  408184:	01 f0                	add    eax,esi
  408186:	48 8b bc 24 b0 00 00 	mov    rdi,QWORD PTR [rsp+0xb0]
  40818d:	00 
  40818e:	48 03 44 24 70       	add    rax,QWORD PTR [rsp+0x70]
  408193:	4c 8d 14 87          	lea    r10,[rdi+rax*4]
  408197:	48 8b 44 24 78       	mov    rax,QWORD PTR [rsp+0x78]
  40819c:	c7 84 24 e0 00 00 00 	mov    DWORD PTR [rsp+0xe0],0x4
  4081a3:	04 00 00 00 
  4081a7:	48 89 84 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],rax
  4081ae:	00 
  4081af:	89 b4 24 a0 00 00 00 	mov    DWORD PTR [rsp+0xa0],esi
  4081b6:	4c 8b a4 24 90 00 00 	mov    r12,QWORD PTR [rsp+0x90]
  4081bd:	00 
  4081be:	4c 8b b4 24 d8 00 00 	mov    r14,QWORD PTR [rsp+0xd8]
  4081c5:	00 
  4081c6:	48 8b bc 24 c0 00 00 	mov    rdi,QWORD PTR [rsp+0xc0]
  4081cd:	00 
  4081ce:	48 8b b4 24 c8 00 00 	mov    rsi,QWORD PTR [rsp+0xc8]
  4081d5:	00 
  4081d6:	8b 8c 24 a0 00 00 00 	mov    ecx,DWORD PTR [rsp+0xa0]
  4081dd:	c5 7c 10 36          	vmovups ymm14,YMMWORD PTR [rsi]
  4081e1:	c5 7c 10 6e 20       	vmovups ymm13,YMMWORD PTR [rsi+0x20]
  4081e6:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  4081ea:	c5 7c 10 5f 20       	vmovups ymm11,YMMWORD PTR [rdi+0x20]
  4081ef:	c4 21 7c 10 14 ee    	vmovups ymm10,YMMWORD PTR [rsi+r13*8]
  4081f5:	c4 21 7c 10 4c ee 20 	vmovups ymm9,YMMWORD PTR [rsi+r13*8+0x20]
  4081fc:	c4 21 7c 10 04 ef    	vmovups ymm8,YMMWORD PTR [rdi+r13*8]
  408202:	c4 a1 7c 10 7c ef 20 	vmovups ymm7,YMMWORD PTR [rdi+r13*8+0x20]
  408209:	c4 a1 7c 10 34 3e    	vmovups ymm6,YMMWORD PTR [rsi+r15*1]
  40820f:	c4 a1 7c 10 6c 3e 20 	vmovups ymm5,YMMWORD PTR [rsi+r15*1+0x20]
  408216:	c4 a1 7c 10 24 3f    	vmovups ymm4,YMMWORD PTR [rdi+r15*1]
  40821c:	c4 a1 7c 10 5c 3f 20 	vmovups ymm3,YMMWORD PTR [rdi+r15*1+0x20]
  408223:	39 8c 24 d0 00 00 00 	cmp    DWORD PTR [rsp+0xd0],ecx
  40822a:	0f 8d c5 00 00 00    	jge    4082f5 <compact_b32_s2+0x8e5>
  408230:	48 8b 8c 24 d8 00 00 	mov    rcx,QWORD PTR [rsp+0xd8]
  408237:	00 
  408238:	4d 89 f1             	mov    r9,r14
  40823b:	49 8d 04 0e          	lea    rax,[r14+rcx*1]
  40823f:	49 89 c0             	mov    r8,rax
  408242:	48 01 c8             	add    rax,rcx
  408245:	4c 29 e0             	sub    rax,r12
  408248:	4d 29 e1             	sub    r9,r12
  40824b:	4d 29 e0             	sub    r8,r12
  40824e:	4c 8d 1c cd 00 00 00 	lea    r11,[rcx*8+0x0]
  408255:	00 
  408256:	48 8b 94 24 98 00 00 	mov    rdx,QWORD PTR [rsp+0x98]
  40825d:	00 
  40825e:	48 8d 0c 85 00 00 00 	lea    rcx,[rax*4+0x0]
  408265:	00 
  408266:	48 8b 84 24 b8 00 00 	mov    rax,QWORD PTR [rsp+0xb8]
  40826d:	00 
  40826e:	49 c1 e1 02          	shl    r9,0x2
  408272:	49 c1 e0 02          	shl    r8,0x2
  408276:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  40827d:	00 00 00 
  408280:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  408284:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  408289:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40828e:	48 83 c2 40          	add    rdx,0x40
  408292:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  408297:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40829c:	c4 c2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [r9+rax*1]
  4082a2:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  4082a7:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  4082ac:	c4 e2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [rbx+rax*1]
  4082b2:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  4082b7:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  4082bc:	c4 c2 7d 18 14 00    	vbroadcastss ymm2,DWORD PTR [r8+rax*1]
  4082c2:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  4082c7:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  4082cc:	c4 c2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [r11+rax*1]
  4082d2:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  4082d7:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  4082dc:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  4082e2:	48 83 c0 04          	add    rax,0x4
  4082e6:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  4082eb:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  4082f0:	49 39 c2             	cmp    r10,rax
  4082f3:	75 8b                	jne    408280 <compact_b32_s2+0x870>
  4082f5:	48 8b 84 24 00 01 00 	mov    rax,QWORD PTR [rsp+0x100]
  4082fc:	00 
  4082fd:	c5 7c 11 36          	vmovups YMMWORD PTR [rsi],ymm14
  408301:	c5 7c 11 6e 20       	vmovups YMMWORD PTR [rsi+0x20],ymm13
  408306:	48 8b 8c 24 f0 00 00 	mov    rcx,QWORD PTR [rsp+0xf0]
  40830d:	00 
  40830e:	c5 7c 11 27          	vmovups YMMWORD PTR [rdi],ymm12
  408312:	c5 7c 11 5f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm11
  408317:	c4 21 7c 11 14 ee    	vmovups YMMWORD PTR [rsi+r13*8],ymm10
  40831d:	c4 21 7c 11 4c ee 20 	vmovups YMMWORD PTR [rsi+r13*8+0x20],ymm9
  408324:	c4 21 7c 11 04 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm8
  40832a:	c4 a1 7c 11 7c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm7
  408331:	c4 a1 7c 11 34 3e    	vmovups YMMWORD PTR [rsi+r15*1],ymm6
  408337:	c4 a1 7c 11 6c 3e 20 	vmovups YMMWORD PTR [rsi+r15*1+0x20],ymm5
  40833e:	48 01 c6             	add    rsi,rax
  408341:	c4 a1 7c 11 24 3f    	vmovups YMMWORD PTR [rdi+r15*1],ymm4
  408347:	c4 a1 7c 11 5c 3f 20 	vmovups YMMWORD PTR [rdi+r15*1+0x20],ymm3
  40834e:	48 01 c7             	add    rdi,rax
  408351:	48 8b 84 24 f8 00 00 	mov    rax,QWORD PTR [rsp+0xf8]
  408358:	00 
  408359:	48 01 8c 24 b8 00 00 	add    QWORD PTR [rsp+0xb8],rcx
  408360:	00 
  408361:	49 01 c6             	add    r14,rax
  408364:	49 01 c4             	add    r12,rax
  408367:	49 01 ca             	add    r10,rcx
  40836a:	ff 8c 24 e0 00 00 00 	dec    DWORD PTR [rsp+0xe0]
  408371:	0f 85 5f fe ff ff    	jne    4081d6 <compact_b32_s2+0x7c6>
  408377:	8b 44 24 6c          	mov    eax,DWORD PTR [rsp+0x6c]
  40837b:	48 83 44 24 70 20    	add    QWORD PTR [rsp+0x70],0x20
  408381:	48 83 6c 24 78 80    	sub    QWORD PTR [rsp+0x78],0xffffffffffffff80
  408387:	48 81 84 24 98 00 00 	add    QWORD PTR [rsp+0x98],0x800
  40838e:	00 00 08 00 00 
  408393:	89 84 24 d0 00 00 00 	mov    DWORD PTR [rsp+0xd0],eax
  40839a:	39 84 24 e4 00 00 00 	cmp    DWORD PTR [rsp+0xe4],eax
  4083a1:	0f 8f c1 fd ff ff    	jg     408168 <compact_b32_s2+0x758>
  4083a7:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  4083ae:	00 
  4083af:	4c 8b 64 24 98       	mov    r12,QWORD PTR [rsp-0x68]
  4083b4:	48 03 44 24 e0       	add    rax,QWORD PTR [rsp-0x20]
  4083b9:	48 89 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rax
  4083c0:	00 
  4083c1:	48 8b 44 24 08       	mov    rax,QWORD PTR [rsp+0x8]
  4083c6:	4c 8b 74 24 90       	mov    r14,QWORD PTR [rsp-0x70]
  4083cb:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  4083d0:	48 8b 9c 24 90 00 00 	mov    rbx,QWORD PTR [rsp+0x90]
  4083d7:	00 
  4083d8:	8b 84 24 e0 00 00 00 	mov    eax,DWORD PTR [rsp+0xe0]
  4083df:	8b b4 24 e4 00 00 00 	mov    esi,DWORD PTR [rsp+0xe4]
  4083e6:	8d 78 20             	lea    edi,[rax+0x20]
  4083e9:	39 fe                	cmp    esi,edi
  4083eb:	89 7c 24 70          	mov    DWORD PTR [rsp+0x70],edi
  4083ef:	0f 4e fe             	cmovle edi,esi
  4083f2:	f7 d0                	not    eax
  4083f4:	01 f8                	add    eax,edi
  4083f6:	89 bc 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],edi
  4083fd:	48 8b 7c 24 78       	mov    rdi,QWORD PTR [rsp+0x78]
  408402:	48 8b b4 24 b0 00 00 	mov    rsi,QWORD PTR [rsp+0xb0]
  408409:	00 
  40840a:	48 8d 14 07          	lea    rdx,[rdi+rax*1]
  40840e:	48 f7 d0             	not    rax
  408411:	48 c1 e0 02          	shl    rax,0x2
  408415:	c7 84 24 d0 00 00 00 	mov    DWORD PTR [rsp+0xd0],0x4
  40841c:	04 00 00 00 
  408420:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  408427:	00 
  408428:	4c 8d 0c 96          	lea    r9,[rsi+rdx*4]
  40842c:	4c 8b 5c 24 60       	mov    r11,QWORD PTR [rsp+0x60]
  408431:	48 8b bc 24 c0 00 00 	mov    rdi,QWORD PTR [rsp+0xc0]
  408438:	00 
  408439:	48 8b b4 24 c8 00 00 	mov    rsi,QWORD PTR [rsp+0xc8]
  408440:	00 
  408441:	8b 8c 24 b8 00 00 00 	mov    ecx,DWORD PTR [rsp+0xb8]
  408448:	c5 7c 10 36          	vmovups ymm14,YMMWORD PTR [rsi]
  40844c:	c5 7c 10 6e 20       	vmovups ymm13,YMMWORD PTR [rsi+0x20]
  408451:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  408455:	c5 7c 10 5f 20       	vmovups ymm11,YMMWORD PTR [rdi+0x20]
  40845a:	c4 21 7c 10 14 ee    	vmovups ymm10,YMMWORD PTR [rsi+r13*8]
  408460:	c4 21 7c 10 4c ee 20 	vmovups ymm9,YMMWORD PTR [rsi+r13*8+0x20]
  408467:	c4 21 7c 10 04 ef    	vmovups ymm8,YMMWORD PTR [rdi+r13*8]
  40846d:	c4 a1 7c 10 7c ef 20 	vmovups ymm7,YMMWORD PTR [rdi+r13*8+0x20]
  408474:	c4 a1 7c 10 34 3e    	vmovups ymm6,YMMWORD PTR [rsi+r15*1]
  40847a:	c4 a1 7c 10 6c 3e 20 	vmovups ymm5,YMMWORD PTR [rsi+r15*1+0x20]
  408481:	c4 a1 7c 10 24 3f    	vmovups ymm4,YMMWORD PTR [rdi+r15*1]
  408487:	c4 a1 7c 10 5c 3f 20 	vmovups ymm3,YMMWORD PTR [rdi+r15*1+0x20]
  40848e:	39 8c 24 e0 00 00 00 	cmp    DWORD PTR [rsp+0xe0],ecx
  408495:	0f 8d c2 00 00 00    	jge    40855d <compact_b32_s2+0xb4d>
  40849b:	48 8b 84 24 e8 00 00 	mov    rax,QWORD PTR [rsp+0xe8]
  4084a2:	00 
  4084a3:	4d 8d 04 5b          	lea    r8,[r11+rbx*2]
  4084a7:	4a 8d 14 03          	lea    rdx,[rbx+r8*1]
  4084ab:	4a 8d 0c 18          	lea    rcx,[rax+r11*1]
  4084af:	49 89 d2             	mov    r10,rdx
  4084b2:	48 01 da             	add    rdx,rbx
  4084b5:	48 29 ca             	sub    rdx,rcx
  4084b8:	48 8b 84 24 98 00 00 	mov    rax,QWORD PTR [rsp+0x98]
  4084bf:	00 
  4084c0:	49 29 c8             	sub    r8,rcx
  4084c3:	49 29 ca             	sub    r10,rcx
  4084c6:	48 8d 0c 95 00 00 00 	lea    rcx,[rdx*4+0x0]
  4084cd:	00 
  4084ce:	48 8b 94 24 a0 00 00 	mov    rdx,QWORD PTR [rsp+0xa0]
  4084d5:	00 
  4084d6:	4c 01 c8             	add    rax,r9
  4084d9:	49 c1 e0 02          	shl    r8,0x2
  4084dd:	49 c1 e2 02          	shl    r10,0x2
  4084e1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  4084e8:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  4084ec:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  4084f1:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  4084f6:	48 83 c2 40          	add    rdx,0x40
  4084fa:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  4084ff:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  408504:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  40850a:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  40850f:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  408514:	c4 c2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [r14+rax*1]
  40851a:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  40851f:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  408524:	c4 c2 7d 18 14 00    	vbroadcastss ymm2,DWORD PTR [r8+rax*1]
  40852a:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  40852f:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  408534:	c4 c2 7d 18 14 02    	vbroadcastss ymm2,DWORD PTR [r10+rax*1]
  40853a:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  40853f:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  408544:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  40854a:	48 83 c0 04          	add    rax,0x4
  40854e:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  408553:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  408558:	49 39 c1             	cmp    r9,rax
  40855b:	75 8b                	jne    4084e8 <compact_b32_s2+0xad8>
  40855d:	48 8b 84 24 00 01 00 	mov    rax,QWORD PTR [rsp+0x100]
  408564:	00 
  408565:	c5 7c 11 36          	vmovups YMMWORD PTR [rsi],ymm14
  408569:	c5 7c 11 6e 20       	vmovups YMMWORD PTR [rsi+0x20],ymm13
  40856e:	4c 03 9c 24 f8 00 00 	add    r11,QWORD PTR [rsp+0xf8]
  408575:	00 
  408576:	c5 7c 11 27          	vmovups YMMWORD PTR [rdi],ymm12
  40857a:	c5 7c 11 5f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm11
  40857f:	4c 03 8c 24 f0 00 00 	add    r9,QWORD PTR [rsp+0xf0]
  408586:	00 
  408587:	c4 21 7c 11 14 ee    	vmovups YMMWORD PTR [rsi+r13*8],ymm10
  40858d:	c4 21 7c 11 4c ee 20 	vmovups YMMWORD PTR [rsi+r13*8+0x20],ymm9
  408594:	c4 21 7c 11 04 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm8
  40859a:	c4 a1 7c 11 7c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm7
  4085a1:	c4 a1 7c 11 34 3e    	vmovups YMMWORD PTR [rsi+r15*1],ymm6
  4085a7:	c4 a1 7c 11 6c 3e 20 	vmovups YMMWORD PTR [rsi+r15*1+0x20],ymm5
  4085ae:	c4 a1 7c 11 24 3f    	vmovups YMMWORD PTR [rdi+r15*1],ymm4
  4085b4:	c4 a1 7c 11 5c 3f 20 	vmovups YMMWORD PTR [rdi+r15*1+0x20],ymm3
  4085bb:	48 01 c6             	add    rsi,rax
  4085be:	48 01 c7             	add    rdi,rax
  4085c1:	ff 8c 24 d0 00 00 00 	dec    DWORD PTR [rsp+0xd0]
  4085c8:	0f 85 73 fe ff ff    	jne    408441 <compact_b32_s2+0xa31>
  4085ce:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
  4085d2:	48 83 44 24 78 20    	add    QWORD PTR [rsp+0x78],0x20
  4085d8:	48 81 84 24 a0 00 00 	add    QWORD PTR [rsp+0xa0],0x800
  4085df:	00 00 08 00 00 
  4085e4:	89 84 24 e0 00 00 00 	mov    DWORD PTR [rsp+0xe0],eax
  4085eb:	39 84 24 e4 00 00 00 	cmp    DWORD PTR [rsp+0xe4],eax
  4085f2:	0f 8f e0 fd ff ff    	jg     4083d8 <compact_b32_s2+0x9c8>
  4085f8:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  4085ff:	00 
  408600:	48 8b 9c 24 90 00 00 	mov    rbx,QWORD PTR [rsp+0x90]
  408607:	00 
  408608:	48 03 44 24 b0       	add    rax,QWORD PTR [rsp-0x50]
  40860d:	48 89 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rax
  408614:	00 
  408615:	48 8b 04 24          	mov    rax,QWORD PTR [rsp]
  408619:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  40861e:	8b 84 24 d0 00 00 00 	mov    eax,DWORD PTR [rsp+0xd0]
  408625:	8b bc 24 e4 00 00 00 	mov    edi,DWORD PTR [rsp+0xe4]
  40862c:	8d 70 20             	lea    esi,[rax+0x20]
  40862f:	39 f7                	cmp    edi,esi
  408631:	89 74 24 70          	mov    DWORD PTR [rsp+0x70],esi
  408635:	0f 4e f7             	cmovle esi,edi
  408638:	f7 d0                	not    eax
  40863a:	01 f0                	add    eax,esi
  40863c:	89 b4 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],esi
  408643:	48 8b 74 24 78       	mov    rsi,QWORD PTR [rsp+0x78]
  408648:	48 8b bc 24 b0 00 00 	mov    rdi,QWORD PTR [rsp+0xb0]
  40864f:	00 
  408650:	48 8d 14 06          	lea    rdx,[rsi+rax*1]
  408654:	48 f7 d0             	not    rax
  408657:	48 c1 e0 02          	shl    rax,0x2
  40865b:	c7 84 24 e0 00 00 00 	mov    DWORD PTR [rsp+0xe0],0x4
  408662:	04 00 00 00 
  408666:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  40866d:	00 
  40866e:	4c 8d 0c 97          	lea    r9,[rdi+rdx*4]
  408672:	4c 8b 5c 24 48       	mov    r11,QWORD PTR [rsp+0x48]
  408677:	48 8b bc 24 c0 00 00 	mov    rdi,QWORD PTR [rsp+0xc0]
  40867e:	00 
  40867f:	48 8b b4 24 c8 00 00 	mov    rsi,QWORD PTR [rsp+0xc8]
  408686:	00 
  408687:	8b 8c 24 b8 00 00 00 	mov    ecx,DWORD PTR [rsp+0xb8]
  40868e:	c5 7c 10 36          	vmovups ymm14,YMMWORD PTR [rsi]
  408692:	c5 7c 10 6e 20       	vmovups ymm13,YMMWORD PTR [rsi+0x20]
  408697:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  40869b:	c5 7c 10 5f 20       	vmovups ymm11,YMMWORD PTR [rdi+0x20]
  4086a0:	c4 21 7c 10 14 ee    	vmovups ymm10,YMMWORD PTR [rsi+r13*8]
  4086a6:	c4 21 7c 10 4c ee 20 	vmovups ymm9,YMMWORD PTR [rsi+r13*8+0x20]
  4086ad:	c4 21 7c 10 04 ef    	vmovups ymm8,YMMWORD PTR [rdi+r13*8]
  4086b3:	c4 a1 7c 10 7c ef 20 	vmovups ymm7,YMMWORD PTR [rdi+r13*8+0x20]
  4086ba:	c4 a1 7c 10 34 3e    	vmovups ymm6,YMMWORD PTR [rsi+r15*1]
  4086c0:	c4 a1 7c 10 6c 3e 20 	vmovups ymm5,YMMWORD PTR [rsi+r15*1+0x20]
  4086c7:	c4 a1 7c 10 24 3f    	vmovups ymm4,YMMWORD PTR [rdi+r15*1]
  4086cd:	c4 a1 7c 10 5c 3f 20 	vmovups ymm3,YMMWORD PTR [rdi+r15*1+0x20]
  4086d4:	39 8c 24 d0 00 00 00 	cmp    DWORD PTR [rsp+0xd0],ecx
  4086db:	0f 8d c4 00 00 00    	jge    4087a5 <compact_b32_s2+0xd95>
  4086e1:	48 8b 84 24 e8 00 00 	mov    rax,QWORD PTR [rsp+0xe8]
  4086e8:	00 
  4086e9:	4d 8d 04 5b          	lea    r8,[r11+rbx*2]
  4086ed:	4a 8d 14 03          	lea    rdx,[rbx+r8*1]
  4086f1:	4a 8d 0c 18          	lea    rcx,[rax+r11*1]
  4086f5:	49 89 d2             	mov    r10,rdx
  4086f8:	48 01 da             	add    rdx,rbx
  4086fb:	48 29 ca             	sub    rdx,rcx
  4086fe:	48 8b 84 24 98 00 00 	mov    rax,QWORD PTR [rsp+0x98]
  408705:	00 
  408706:	49 29 c8             	sub    r8,rcx
  408709:	49 29 ca             	sub    r10,rcx
  40870c:	48 8d 0c 95 00 00 00 	lea    rcx,[rdx*4+0x0]
  408713:	00 
  408714:	48 8b 94 24 a0 00 00 	mov    rdx,QWORD PTR [rsp+0xa0]
  40871b:	00 
  40871c:	4c 01 c8             	add    rax,r9
  40871f:	49 c1 e0 02          	shl    r8,0x2
  408723:	49 c1 e2 02          	shl    r10,0x2
  408727:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  40872e:	00 00 
  408730:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  408734:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  408739:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40873e:	48 83 c2 40          	add    rdx,0x40
  408742:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  408747:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40874c:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  408752:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  408757:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  40875c:	c4 c2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [r14+rax*1]
  408762:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  408767:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  40876c:	c4 c2 7d 18 14 00    	vbroadcastss ymm2,DWORD PTR [r8+rax*1]
  408772:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  408777:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  40877c:	c4 c2 7d 18 14 02    	vbroadcastss ymm2,DWORD PTR [r10+rax*1]
  408782:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  408787:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  40878c:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  408792:	48 83 c0 04          	add    rax,0x4
  408796:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  40879b:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  4087a0:	49 39 c1             	cmp    r9,rax
  4087a3:	75 8b                	jne    408730 <compact_b32_s2+0xd20>
  4087a5:	48 8b 84 24 00 01 00 	mov    rax,QWORD PTR [rsp+0x100]
  4087ac:	00 
  4087ad:	c5 7c 11 36          	vmovups YMMWORD PTR [rsi],ymm14
  4087b1:	c5 7c 11 6e 20       	vmovups YMMWORD PTR [rsi+0x20],ymm13
  4087b6:	4c 03 9c 24 f8 00 00 	add    r11,QWORD PTR [rsp+0xf8]
  4087bd:	00 
  4087be:	c5 7c 11 27          	vmovups YMMWORD PTR [rdi],ymm12
  4087c2:	c5 7c 11 5f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm11
  4087c7:	4c 03 8c 24 f0 00 00 	add    r9,QWORD PTR [rsp+0xf0]
  4087ce:	00 
  4087cf:	c4 21 7c 11 14 ee    	vmovups YMMWORD PTR [rsi+r13*8],ymm10
  4087d5:	c4 21 7c 11 4c ee 20 	vmovups YMMWORD PTR [rsi+r13*8+0x20],ymm9
  4087dc:	c4 21 7c 11 04 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm8
  4087e2:	c4 a1 7c 11 7c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm7
  4087e9:	c4 a1 7c 11 34 3e    	vmovups YMMWORD PTR [rsi+r15*1],ymm6
  4087ef:	c4 a1 7c 11 6c 3e 20 	vmovups YMMWORD PTR [rsi+r15*1+0x20],ymm5
  4087f6:	c4 a1 7c 11 24 3f    	vmovups YMMWORD PTR [rdi+r15*1],ymm4
  4087fc:	c4 a1 7c 11 5c 3f 20 	vmovups YMMWORD PTR [rdi+r15*1+0x20],ymm3
  408803:	48 01 c6             	add    rsi,rax
  408806:	48 01 c7             	add    rdi,rax
  408809:	ff 8c 24 e0 00 00 00 	dec    DWORD PTR [rsp+0xe0]
  408810:	0f 85 71 fe ff ff    	jne    408687 <compact_b32_s2+0xc77>
  408816:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
  40881a:	48 83 44 24 78 20    	add    QWORD PTR [rsp+0x78],0x20
  408820:	48 81 84 24 a0 00 00 	add    QWORD PTR [rsp+0xa0],0x800
  408827:	00 00 08 00 00 
  40882c:	89 84 24 d0 00 00 00 	mov    DWORD PTR [rsp+0xd0],eax
  408833:	39 84 24 e4 00 00 00 	cmp    DWORD PTR [rsp+0xe4],eax
  40883a:	0f 8f de fd ff ff    	jg     40861e <compact_b32_s2+0xc0e>
  408840:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  408847:	00 
  408848:	48 8b 9c 24 90 00 00 	mov    rbx,QWORD PTR [rsp+0x90]
  40884f:	00 
  408850:	48 03 44 24 c0       	add    rax,QWORD PTR [rsp-0x40]
  408855:	48 89 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rax
  40885c:	00 
  40885d:	48 8b 44 24 60       	mov    rax,QWORD PTR [rsp+0x60]
  408862:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  408867:	8b 84 24 e0 00 00 00 	mov    eax,DWORD PTR [rsp+0xe0]
  40886e:	8b b4 24 e4 00 00 00 	mov    esi,DWORD PTR [rsp+0xe4]
  408875:	8d 78 20             	lea    edi,[rax+0x20]
  408878:	39 fe                	cmp    esi,edi
  40887a:	89 7c 24 70          	mov    DWORD PTR [rsp+0x70],edi
  40887e:	0f 4e fe             	cmovle edi,esi
  408881:	f7 d0                	not    eax
  408883:	48 8b 4c 24 78       	mov    rcx,QWORD PTR [rsp+0x78]
  408888:	01 f8                	add    eax,edi
  40888a:	48 8d 14 01          	lea    rdx,[rcx+rax*1]
  40888e:	48 f7 d0             	not    rax
  408891:	89 bc 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],edi
  408898:	48 c1 e0 02          	shl    rax,0x2
  40889c:	48 8b bc 24 b0 00 00 	mov    rdi,QWORD PTR [rsp+0xb0]
  4088a3:	00 
  4088a4:	c7 84 24 d0 00 00 00 	mov    DWORD PTR [rsp+0xd0],0x4
  4088ab:	04 00 00 00 
  4088af:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  4088b6:	00 
  4088b7:	4c 8d 0c 97          	lea    r9,[rdi+rdx*4]
  4088bb:	4c 8b 5c 24 40       	mov    r11,QWORD PTR [rsp+0x40]
  4088c0:	48 8b bc 24 c0 00 00 	mov    rdi,QWORD PTR [rsp+0xc0]
  4088c7:	00 
  4088c8:	48 8b b4 24 c8 00 00 	mov    rsi,QWORD PTR [rsp+0xc8]
  4088cf:	00 
  4088d0:	8b 8c 24 b8 00 00 00 	mov    ecx,DWORD PTR [rsp+0xb8]
  4088d7:	c5 7c 10 36          	vmovups ymm14,YMMWORD PTR [rsi]
  4088db:	c5 7c 10 6e 20       	vmovups ymm13,YMMWORD PTR [rsi+0x20]
  4088e0:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  4088e4:	c5 7c 10 5f 20       	vmovups ymm11,YMMWORD PTR [rdi+0x20]
  4088e9:	c4 21 7c 10 14 ee    	vmovups ymm10,YMMWORD PTR [rsi+r13*8]
  4088ef:	c4 21 7c 10 4c ee 20 	vmovups ymm9,YMMWORD PTR [rsi+r13*8+0x20]
  4088f6:	c4 21 7c 10 04 ef    	vmovups ymm8,YMMWORD PTR [rdi+r13*8]
  4088fc:	c4 a1 7c 10 7c ef 20 	vmovups ymm7,YMMWORD PTR [rdi+r13*8+0x20]
  408903:	c4 a1 7c 10 34 3e    	vmovups ymm6,YMMWORD PTR [rsi+r15*1]
  408909:	c4 a1 7c 10 6c 3e 20 	vmovups ymm5,YMMWORD PTR [rsi+r15*1+0x20]
  408910:	c4 a1 7c 10 24 3f    	vmovups ymm4,YMMWORD PTR [rdi+r15*1]
  408916:	c4 a1 7c 10 5c 3f 20 	vmovups ymm3,YMMWORD PTR [rdi+r15*1+0x20]
  40891d:	39 8c 24 e0 00 00 00 	cmp    DWORD PTR [rsp+0xe0],ecx
  408924:	0f 8d bb 00 00 00    	jge    4089e5 <compact_b32_s2+0xfd5>
  40892a:	48 8b 84 24 e8 00 00 	mov    rax,QWORD PTR [rsp+0xe8]
  408931:	00 
  408932:	4d 8d 04 5b          	lea    r8,[r11+rbx*2]
  408936:	4a 8d 14 03          	lea    rdx,[rbx+r8*1]
  40893a:	4a 8d 0c 18          	lea    rcx,[rax+r11*1]
  40893e:	49 89 d2             	mov    r10,rdx
  408941:	48 01 da             	add    rdx,rbx
  408944:	48 29 ca             	sub    rdx,rcx
  408947:	48 8b 84 24 98 00 00 	mov    rax,QWORD PTR [rsp+0x98]
  40894e:	00 
  40894f:	49 29 c8             	sub    r8,rcx
  408952:	49 29 ca             	sub    r10,rcx
  408955:	48 8d 0c 95 00 00 00 	lea    rcx,[rdx*4+0x0]
  40895c:	00 
  40895d:	48 8b 94 24 a0 00 00 	mov    rdx,QWORD PTR [rsp+0xa0]
  408964:	00 
  408965:	4c 01 c8             	add    rax,r9
  408968:	49 c1 e0 02          	shl    r8,0x2
  40896c:	49 c1 e2 02          	shl    r10,0x2
  408970:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  408974:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  408979:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40897e:	48 83 c2 40          	add    rdx,0x40
  408982:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  408987:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40898c:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  408992:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  408997:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  40899c:	c4 c2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [r14+rax*1]
  4089a2:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  4089a7:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  4089ac:	c4 c2 7d 18 14 00    	vbroadcastss ymm2,DWORD PTR [r8+rax*1]
  4089b2:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  4089b7:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  4089bc:	c4 c2 7d 18 14 02    	vbroadcastss ymm2,DWORD PTR [r10+rax*1]
  4089c2:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  4089c7:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  4089cc:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  4089d2:	48 83 c0 04          	add    rax,0x4
  4089d6:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  4089db:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  4089e0:	49 39 c1             	cmp    r9,rax
  4089e3:	75 8b                	jne    408970 <compact_b32_s2+0xf60>
  4089e5:	48 8b 84 24 00 01 00 	mov    rax,QWORD PTR [rsp+0x100]
  4089ec:	00 
  4089ed:	c5 7c 11 36          	vmovups YMMWORD PTR [rsi],ymm14
  4089f1:	c5 7c 11 6e 20       	vmovups YMMWORD PTR [rsi+0x20],ymm13
  4089f6:	4c 03 9c 24 f8 00 00 	add    r11,QWORD PTR [rsp+0xf8]
  4089fd:	00 
  4089fe:	c5 7c 11 27          	vmovups YMMWORD PTR [rdi],ymm12
  408a02:	c5 7c 11 5f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm11
  408a07:	4c 03 8c 24 f0 00 00 	add    r9,QWORD PTR [rsp+0xf0]
  408a0e:	00 
  408a0f:	c4 21 7c 11 14 ee    	vmovups YMMWORD PTR [rsi+r13*8],ymm10
  408a15:	c4 21 7c 11 4c ee 20 	vmovups YMMWORD PTR [rsi+r13*8+0x20],ymm9
  408a1c:	c4 21 7c 11 04 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm8
  408a22:	c4 a1 7c 11 7c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm7
  408a29:	c4 a1 7c 11 34 3e    	vmovups YMMWORD PTR [rsi+r15*1],ymm6
  408a2f:	c4 a1 7c 11 6c 3e 20 	vmovups YMMWORD PTR [rsi+r15*1+0x20],ymm5
  408a36:	c4 a1 7c 11 24 3f    	vmovups YMMWORD PTR [rdi+r15*1],ymm4
  408a3c:	c4 a1 7c 11 5c 3f 20 	vmovups YMMWORD PTR [rdi+r15*1+0x20],ymm3
  408a43:	48 01 c6             	add    rsi,rax
  408a46:	48 01 c7             	add    rdi,rax
  408a49:	ff 8c 24 d0 00 00 00 	dec    DWORD PTR [rsp+0xd0]
  408a50:	0f 85 7a fe ff ff    	jne    4088d0 <compact_b32_s2+0xec0>
  408a56:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
  408a5a:	48 83 44 24 78 20    	add    QWORD PTR [rsp+0x78],0x20
  408a60:	48 81 84 24 a0 00 00 	add    QWORD PTR [rsp+0xa0],0x800
  408a67:	00 00 08 00 00 
  408a6c:	89 84 24 e0 00 00 00 	mov    DWORD PTR [rsp+0xe0],eax
  408a73:	39 84 24 e4 00 00 00 	cmp    DWORD PTR [rsp+0xe4],eax
  408a7a:	0f 8f e7 fd ff ff    	jg     408867 <compact_b32_s2+0xe57>
  408a80:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  408a87:	00 
  408a88:	48 8b 9c 24 90 00 00 	mov    rbx,QWORD PTR [rsp+0x90]
  408a8f:	00 
  408a90:	48 03 44 24 d8       	add    rax,QWORD PTR [rsp-0x28]
  408a95:	48 89 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rax
  408a9c:	00 
  408a9d:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  408aa2:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  408aa7:	8b 84 24 d0 00 00 00 	mov    eax,DWORD PTR [rsp+0xd0]
  408aae:	8b bc 24 e4 00 00 00 	mov    edi,DWORD PTR [rsp+0xe4]
  408ab5:	8d 70 20             	lea    esi,[rax+0x20]
  408ab8:	39 f7                	cmp    edi,esi
  408aba:	89 74 24 70          	mov    DWORD PTR [rsp+0x70],esi
  408abe:	0f 4e f7             	cmovle esi,edi
  408ac1:	f7 d0                	not    eax
  408ac3:	48 8b 4c 24 78       	mov    rcx,QWORD PTR [rsp+0x78]
  408ac8:	01 f0                	add    eax,esi
  408aca:	48 8d 14 01          	lea    rdx,[rcx+rax*1]
  408ace:	48 f7 d0             	not    rax
  408ad1:	48 8b bc 24 b0 00 00 	mov    rdi,QWORD PTR [rsp+0xb0]
  408ad8:	00 
  408ad9:	48 c1 e0 02          	shl    rax,0x2
  408add:	c7 84 24 e0 00 00 00 	mov    DWORD PTR [rsp+0xe0],0x4
  408ae4:	04 00 00 00 
  408ae8:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  408aef:	00 
  408af0:	89 b4 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],esi
  408af7:	4c 8d 0c 97          	lea    r9,[rdi+rdx*4]
  408afb:	4c 8b 5c 24 50       	mov    r11,QWORD PTR [rsp+0x50]
  408b00:	48 8b bc 24 c0 00 00 	mov    rdi,QWORD PTR [rsp+0xc0]
  408b07:	00 
  408b08:	48 8b b4 24 c8 00 00 	mov    rsi,QWORD PTR [rsp+0xc8]
  408b0f:	00 
  408b10:	8b 8c 24 b8 00 00 00 	mov    ecx,DWORD PTR [rsp+0xb8]
  408b17:	c5 7c 10 36          	vmovups ymm14,YMMWORD PTR [rsi]
  408b1b:	c5 7c 10 6e 20       	vmovups ymm13,YMMWORD PTR [rsi+0x20]
  408b20:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  408b24:	c5 7c 10 5f 20       	vmovups ymm11,YMMWORD PTR [rdi+0x20]
  408b29:	c4 21 7c 10 14 ee    	vmovups ymm10,YMMWORD PTR [rsi+r13*8]
  408b2f:	c4 21 7c 10 4c ee 20 	vmovups ymm9,YMMWORD PTR [rsi+r13*8+0x20]
  408b36:	c4 21 7c 10 04 ef    	vmovups ymm8,YMMWORD PTR [rdi+r13*8]
  408b3c:	c4 a1 7c 10 7c ef 20 	vmovups ymm7,YMMWORD PTR [rdi+r13*8+0x20]
  408b43:	c4 a1 7c 10 34 3e    	vmovups ymm6,YMMWORD PTR [rsi+r15*1]
  408b49:	c4 a1 7c 10 6c 3e 20 	vmovups ymm5,YMMWORD PTR [rsi+r15*1+0x20]
  408b50:	c4 a1 7c 10 24 3f    	vmovups ymm4,YMMWORD PTR [rdi+r15*1]
  408b56:	c4 a1 7c 10 5c 3f 20 	vmovups ymm3,YMMWORD PTR [rdi+r15*1+0x20]
  408b5d:	39 8c 24 d0 00 00 00 	cmp    DWORD PTR [rsp+0xd0],ecx
  408b64:	0f 8d bb 00 00 00    	jge    408c25 <compact_b32_s2+0x1215>
  408b6a:	48 8b 84 24 e8 00 00 	mov    rax,QWORD PTR [rsp+0xe8]
  408b71:	00 
  408b72:	4d 8d 04 5b          	lea    r8,[r11+rbx*2]
  408b76:	4a 8d 14 03          	lea    rdx,[rbx+r8*1]
  408b7a:	4a 8d 0c 18          	lea    rcx,[rax+r11*1]
  408b7e:	49 89 d2             	mov    r10,rdx
  408b81:	48 01 da             	add    rdx,rbx
  408b84:	48 29 ca             	sub    rdx,rcx
  408b87:	48 8b 84 24 98 00 00 	mov    rax,QWORD PTR [rsp+0x98]
  408b8e:	00 
  408b8f:	49 29 c8             	sub    r8,rcx
  408b92:	49 29 ca             	sub    r10,rcx
  408b95:	48 8d 0c 95 00 00 00 	lea    rcx,[rdx*4+0x0]
  408b9c:	00 
  408b9d:	48 8b 94 24 a0 00 00 	mov    rdx,QWORD PTR [rsp+0xa0]
  408ba4:	00 
  408ba5:	4c 01 c8             	add    rax,r9
  408ba8:	49 c1 e0 02          	shl    r8,0x2
  408bac:	49 c1 e2 02          	shl    r10,0x2
  408bb0:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  408bb4:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  408bb9:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  408bbe:	48 83 c2 40          	add    rdx,0x40
  408bc2:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  408bc7:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  408bcc:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  408bd2:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  408bd7:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  408bdc:	c4 c2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [r14+rax*1]
  408be2:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  408be7:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  408bec:	c4 c2 7d 18 14 00    	vbroadcastss ymm2,DWORD PTR [r8+rax*1]
  408bf2:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  408bf7:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  408bfc:	c4 c2 7d 18 14 02    	vbroadcastss ymm2,DWORD PTR [r10+rax*1]
  408c02:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  408c07:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  408c0c:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  408c12:	48 83 c0 04          	add    rax,0x4
  408c16:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  408c1b:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  408c20:	49 39 c1             	cmp    r9,rax
  408c23:	75 8b                	jne    408bb0 <compact_b32_s2+0x11a0>
  408c25:	48 8b 84 24 00 01 00 	mov    rax,QWORD PTR [rsp+0x100]
  408c2c:	00 
  408c2d:	c5 7c 11 36          	vmovups YMMWORD PTR [rsi],ymm14
  408c31:	c5 7c 11 6e 20       	vmovups YMMWORD PTR [rsi+0x20],ymm13
  408c36:	4c 03 9c 24 f8 00 00 	add    r11,QWORD PTR [rsp+0xf8]
  408c3d:	00 
  408c3e:	c5 7c 11 27          	vmovups YMMWORD PTR [rdi],ymm12
  408c42:	c5 7c 11 5f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm11
  408c47:	4c 03 8c 24 f0 00 00 	add    r9,QWORD PTR [rsp+0xf0]
  408c4e:	00 
  408c4f:	c4 21 7c 11 14 ee    	vmovups YMMWORD PTR [rsi+r13*8],ymm10
  408c55:	c4 21 7c 11 4c ee 20 	vmovups YMMWORD PTR [rsi+r13*8+0x20],ymm9
  408c5c:	c4 21 7c 11 04 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm8
  408c62:	c4 a1 7c 11 7c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm7
  408c69:	c4 a1 7c 11 34 3e    	vmovups YMMWORD PTR [rsi+r15*1],ymm6
  408c6f:	c4 a1 7c 11 6c 3e 20 	vmovups YMMWORD PTR [rsi+r15*1+0x20],ymm5
  408c76:	c4 a1 7c 11 24 3f    	vmovups YMMWORD PTR [rdi+r15*1],ymm4
  408c7c:	c4 a1 7c 11 5c 3f 20 	vmovups YMMWORD PTR [rdi+r15*1+0x20],ymm3
  408c83:	48 01 c6             	add    rsi,rax
  408c86:	48 01 c7             	add    rdi,rax
  408c89:	ff 8c 24 e0 00 00 00 	dec    DWORD PTR [rsp+0xe0]
  408c90:	0f 85 7a fe ff ff    	jne    408b10 <compact_b32_s2+0x1100>
  408c96:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
  408c9a:	48 83 44 24 78 20    	add    QWORD PTR [rsp+0x78],0x20
  408ca0:	48 81 84 24 a0 00 00 	add    QWORD PTR [rsp+0xa0],0x800
  408ca7:	00 00 08 00 00 
  408cac:	89 84 24 d0 00 00 00 	mov    DWORD PTR [rsp+0xd0],eax
  408cb3:	39 84 24 e4 00 00 00 	cmp    DWORD PTR [rsp+0xe4],eax
  408cba:	0f 8f e7 fd ff ff    	jg     408aa7 <compact_b32_s2+0x1097>
  408cc0:	48 8b 44 24 f8       	mov    rax,QWORD PTR [rsp-0x8]
  408cc5:	48 8b 9c 24 90 00 00 	mov    rbx,QWORD PTR [rsp+0x90]
  408ccc:	00 
  408ccd:	48 03 84 24 a8 00 00 	add    rax,QWORD PTR [rsp+0xa8]
  408cd4:	00 
  408cd5:	48 89 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rax
  408cdc:	00 
  408cdd:	48 8b 44 24 b8       	mov    rax,QWORD PTR [rsp-0x48]
  408ce2:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  408ce7:	8b 84 24 e0 00 00 00 	mov    eax,DWORD PTR [rsp+0xe0]
  408cee:	8b b4 24 e4 00 00 00 	mov    esi,DWORD PTR [rsp+0xe4]
  408cf5:	8d 78 20             	lea    edi,[rax+0x20]
  408cf8:	39 fe                	cmp    esi,edi
  408cfa:	89 7c 24 70          	mov    DWORD PTR [rsp+0x70],edi
  408cfe:	0f 4e fe             	cmovle edi,esi
  408d01:	f7 d0                	not    eax
  408d03:	48 8b 4c 24 78       	mov    rcx,QWORD PTR [rsp+0x78]
  408d08:	01 f8                	add    eax,edi
  408d0a:	48 8d 14 01          	lea    rdx,[rcx+rax*1]
  408d0e:	48 f7 d0             	not    rax
  408d11:	89 bc 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],edi
  408d18:	48 c1 e0 02          	shl    rax,0x2
  408d1c:	48 8b bc 24 b0 00 00 	mov    rdi,QWORD PTR [rsp+0xb0]
  408d23:	00 
  408d24:	c7 84 24 d0 00 00 00 	mov    DWORD PTR [rsp+0xd0],0x4
  408d2b:	04 00 00 00 
  408d2f:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  408d36:	00 
  408d37:	4c 8d 0c 97          	lea    r9,[rdi+rdx*4]
  408d3b:	4c 8b 5c 24 38       	mov    r11,QWORD PTR [rsp+0x38]
  408d40:	48 8b bc 24 c0 00 00 	mov    rdi,QWORD PTR [rsp+0xc0]
  408d47:	00 
  408d48:	48 8b b4 24 c8 00 00 	mov    rsi,QWORD PTR [rsp+0xc8]
  408d4f:	00 
  408d50:	8b 8c 24 b8 00 00 00 	mov    ecx,DWORD PTR [rsp+0xb8]
  408d57:	c5 7c 10 36          	vmovups ymm14,YMMWORD PTR [rsi]
  408d5b:	c5 7c 10 6e 20       	vmovups ymm13,YMMWORD PTR [rsi+0x20]
  408d60:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  408d64:	c5 7c 10 5f 20       	vmovups ymm11,YMMWORD PTR [rdi+0x20]
  408d69:	c4 21 7c 10 14 ee    	vmovups ymm10,YMMWORD PTR [rsi+r13*8]
  408d6f:	c4 21 7c 10 4c ee 20 	vmovups ymm9,YMMWORD PTR [rsi+r13*8+0x20]
  408d76:	c4 21 7c 10 04 ef    	vmovups ymm8,YMMWORD PTR [rdi+r13*8]
  408d7c:	c4 a1 7c 10 7c ef 20 	vmovups ymm7,YMMWORD PTR [rdi+r13*8+0x20]
  408d83:	c4 a1 7c 10 34 3e    	vmovups ymm6,YMMWORD PTR [rsi+r15*1]
  408d89:	c4 a1 7c 10 6c 3e 20 	vmovups ymm5,YMMWORD PTR [rsi+r15*1+0x20]
  408d90:	c4 a1 7c 10 24 3f    	vmovups ymm4,YMMWORD PTR [rdi+r15*1]
  408d96:	c4 a1 7c 10 5c 3f 20 	vmovups ymm3,YMMWORD PTR [rdi+r15*1+0x20]
  408d9d:	39 8c 24 e0 00 00 00 	cmp    DWORD PTR [rsp+0xe0],ecx
  408da4:	0f 8d bb 00 00 00    	jge    408e65 <compact_b32_s2+0x1455>
  408daa:	48 8b 84 24 e8 00 00 	mov    rax,QWORD PTR [rsp+0xe8]
  408db1:	00 
  408db2:	4d 8d 04 5b          	lea    r8,[r11+rbx*2]
  408db6:	4a 8d 14 03          	lea    rdx,[rbx+r8*1]
  408dba:	4a 8d 0c 18          	lea    rcx,[rax+r11*1]
  408dbe:	49 89 d2             	mov    r10,rdx
  408dc1:	48 01 da             	add    rdx,rbx
  408dc4:	48 29 ca             	sub    rdx,rcx
  408dc7:	48 8b 84 24 98 00 00 	mov    rax,QWORD PTR [rsp+0x98]
  408dce:	00 
  408dcf:	49 29 c8             	sub    r8,rcx
  408dd2:	49 29 ca             	sub    r10,rcx
  408dd5:	48 8d 0c 95 00 00 00 	lea    rcx,[rdx*4+0x0]
  408ddc:	00 
  408ddd:	48 8b 94 24 a0 00 00 	mov    rdx,QWORD PTR [rsp+0xa0]
  408de4:	00 
  408de5:	4c 01 c8             	add    rax,r9
  408de8:	49 c1 e0 02          	shl    r8,0x2
  408dec:	49 c1 e2 02          	shl    r10,0x2
  408df0:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  408df4:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  408df9:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  408dfe:	48 83 c2 40          	add    rdx,0x40
  408e02:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  408e07:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  408e0c:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  408e12:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  408e17:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  408e1c:	c4 c2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [r14+rax*1]
  408e22:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  408e27:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  408e2c:	c4 c2 7d 18 14 00    	vbroadcastss ymm2,DWORD PTR [r8+rax*1]
  408e32:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  408e37:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  408e3c:	c4 c2 7d 18 14 02    	vbroadcastss ymm2,DWORD PTR [r10+rax*1]
  408e42:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  408e47:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  408e4c:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  408e52:	48 83 c0 04          	add    rax,0x4
  408e56:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  408e5b:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  408e60:	49 39 c1             	cmp    r9,rax
  408e63:	75 8b                	jne    408df0 <compact_b32_s2+0x13e0>
  408e65:	48 8b 84 24 00 01 00 	mov    rax,QWORD PTR [rsp+0x100]
  408e6c:	00 
  408e6d:	c5 7c 11 36          	vmovups YMMWORD PTR [rsi],ymm14
  408e71:	c5 7c 11 6e 20       	vmovups YMMWORD PTR [rsi+0x20],ymm13
  408e76:	4c 03 9c 24 f8 00 00 	add    r11,QWORD PTR [rsp+0xf8]
  408e7d:	00 
  408e7e:	c5 7c 11 27          	vmovups YMMWORD PTR [rdi],ymm12
  408e82:	c5 7c 11 5f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm11
  408e87:	4c 03 8c 24 f0 00 00 	add    r9,QWORD PTR [rsp+0xf0]
  408e8e:	00 
  408e8f:	c4 21 7c 11 14 ee    	vmovups YMMWORD PTR [rsi+r13*8],ymm10
  408e95:	c4 21 7c 11 4c ee 20 	vmovups YMMWORD PTR [rsi+r13*8+0x20],ymm9
  408e9c:	c4 21 7c 11 04 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm8
  408ea2:	c4 a1 7c 11 7c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm7
  408ea9:	c4 a1 7c 11 34 3e    	vmovups YMMWORD PTR [rsi+r15*1],ymm6
  408eaf:	c4 a1 7c 11 6c 3e 20 	vmovups YMMWORD PTR [rsi+r15*1+0x20],ymm5
  408eb6:	c4 a1 7c 11 24 3f    	vmovups YMMWORD PTR [rdi+r15*1],ymm4
  408ebc:	c4 a1 7c 11 5c 3f 20 	vmovups YMMWORD PTR [rdi+r15*1+0x20],ymm3
  408ec3:	48 01 c6             	add    rsi,rax
  408ec6:	48 01 c7             	add    rdi,rax
  408ec9:	ff 8c 24 d0 00 00 00 	dec    DWORD PTR [rsp+0xd0]
  408ed0:	0f 85 7a fe ff ff    	jne    408d50 <compact_b32_s2+0x1340>
  408ed6:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
  408eda:	48 83 44 24 78 20    	add    QWORD PTR [rsp+0x78],0x20
  408ee0:	48 81 84 24 a0 00 00 	add    QWORD PTR [rsp+0xa0],0x800
  408ee7:	00 00 08 00 00 
  408eec:	89 84 24 e0 00 00 00 	mov    DWORD PTR [rsp+0xe0],eax
  408ef3:	39 84 24 e4 00 00 00 	cmp    DWORD PTR [rsp+0xe4],eax
  408efa:	0f 8f e7 fd ff ff    	jg     408ce7 <compact_b32_s2+0x12d7>
  408f00:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  408f07:	00 
  408f08:	48 8b 9c 24 90 00 00 	mov    rbx,QWORD PTR [rsp+0x90]
  408f0f:	00 
  408f10:	48 03 44 24 e8       	add    rax,QWORD PTR [rsp-0x18]
  408f15:	48 89 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rax
  408f1c:	00 
  408f1d:	48 8b 44 24 50       	mov    rax,QWORD PTR [rsp+0x50]
  408f22:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  408f27:	8b 84 24 d0 00 00 00 	mov    eax,DWORD PTR [rsp+0xd0]
  408f2e:	8b bc 24 e4 00 00 00 	mov    edi,DWORD PTR [rsp+0xe4]
  408f35:	8d 70 20             	lea    esi,[rax+0x20]
  408f38:	39 f7                	cmp    edi,esi
  408f3a:	89 74 24 70          	mov    DWORD PTR [rsp+0x70],esi
  408f3e:	0f 4e f7             	cmovle esi,edi
  408f41:	f7 d0                	not    eax
  408f43:	48 8b 4c 24 78       	mov    rcx,QWORD PTR [rsp+0x78]
  408f48:	01 f0                	add    eax,esi
  408f4a:	48 8d 14 01          	lea    rdx,[rcx+rax*1]
  408f4e:	48 f7 d0             	not    rax
  408f51:	48 8b bc 24 b0 00 00 	mov    rdi,QWORD PTR [rsp+0xb0]
  408f58:	00 
  408f59:	48 c1 e0 02          	shl    rax,0x2
  408f5d:	c7 84 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],0x4
  408f64:	04 00 00 00 
  408f68:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  408f6f:	00 
  408f70:	89 b4 24 e0 00 00 00 	mov    DWORD PTR [rsp+0xe0],esi
  408f77:	4c 8d 0c 97          	lea    r9,[rdi+rdx*4]
  408f7b:	4c 8b 5c 24 30       	mov    r11,QWORD PTR [rsp+0x30]
  408f80:	48 8b bc 24 c0 00 00 	mov    rdi,QWORD PTR [rsp+0xc0]
  408f87:	00 
  408f88:	48 8b b4 24 c8 00 00 	mov    rsi,QWORD PTR [rsp+0xc8]
  408f8f:	00 
  408f90:	8b 8c 24 e0 00 00 00 	mov    ecx,DWORD PTR [rsp+0xe0]
  408f97:	c5 7c 10 36          	vmovups ymm14,YMMWORD PTR [rsi]
  408f9b:	c5 7c 10 6e 20       	vmovups ymm13,YMMWORD PTR [rsi+0x20]
  408fa0:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  408fa4:	c5 7c 10 5f 20       	vmovups ymm11,YMMWORD PTR [rdi+0x20]
  408fa9:	c4 21 7c 10 14 ee    	vmovups ymm10,YMMWORD PTR [rsi+r13*8]
  408faf:	c4 21 7c 10 4c ee 20 	vmovups ymm9,YMMWORD PTR [rsi+r13*8+0x20]
  408fb6:	c4 21 7c 10 04 ef    	vmovups ymm8,YMMWORD PTR [rdi+r13*8]
  408fbc:	c4 a1 7c 10 7c ef 20 	vmovups ymm7,YMMWORD PTR [rdi+r13*8+0x20]
  408fc3:	c4 a1 7c 10 34 3e    	vmovups ymm6,YMMWORD PTR [rsi+r15*1]
  408fc9:	c4 a1 7c 10 6c 3e 20 	vmovups ymm5,YMMWORD PTR [rsi+r15*1+0x20]
  408fd0:	c4 a1 7c 10 24 3f    	vmovups ymm4,YMMWORD PTR [rdi+r15*1]
  408fd6:	c4 a1 7c 10 5c 3f 20 	vmovups ymm3,YMMWORD PTR [rdi+r15*1+0x20]
  408fdd:	39 8c 24 d0 00 00 00 	cmp    DWORD PTR [rsp+0xd0],ecx
  408fe4:	0f 8d bb 00 00 00    	jge    4090a5 <compact_b32_s2+0x1695>
  408fea:	48 8b 84 24 e8 00 00 	mov    rax,QWORD PTR [rsp+0xe8]
  408ff1:	00 
  408ff2:	4d 8d 04 5b          	lea    r8,[r11+rbx*2]
  408ff6:	4a 8d 14 03          	lea    rdx,[rbx+r8*1]
  408ffa:	4a 8d 0c 18          	lea    rcx,[rax+r11*1]
  408ffe:	49 89 d2             	mov    r10,rdx
  409001:	48 01 da             	add    rdx,rbx
  409004:	48 29 ca             	sub    rdx,rcx
  409007:	48 8b 84 24 98 00 00 	mov    rax,QWORD PTR [rsp+0x98]
  40900e:	00 
  40900f:	49 29 c8             	sub    r8,rcx
  409012:	49 29 ca             	sub    r10,rcx
  409015:	48 8d 0c 95 00 00 00 	lea    rcx,[rdx*4+0x0]
  40901c:	00 
  40901d:	48 8b 94 24 a0 00 00 	mov    rdx,QWORD PTR [rsp+0xa0]
  409024:	00 
  409025:	4c 01 c8             	add    rax,r9
  409028:	49 c1 e0 02          	shl    r8,0x2
  40902c:	49 c1 e2 02          	shl    r10,0x2
  409030:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  409034:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  409039:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40903e:	48 83 c2 40          	add    rdx,0x40
  409042:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  409047:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40904c:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  409052:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  409057:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  40905c:	c4 c2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [r14+rax*1]
  409062:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  409067:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  40906c:	c4 c2 7d 18 14 00    	vbroadcastss ymm2,DWORD PTR [r8+rax*1]
  409072:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  409077:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  40907c:	c4 c2 7d 18 14 02    	vbroadcastss ymm2,DWORD PTR [r10+rax*1]
  409082:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  409087:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  40908c:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  409092:	48 83 c0 04          	add    rax,0x4
  409096:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  40909b:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  4090a0:	49 39 c1             	cmp    r9,rax
  4090a3:	75 8b                	jne    409030 <compact_b32_s2+0x1620>
  4090a5:	48 8b 84 24 00 01 00 	mov    rax,QWORD PTR [rsp+0x100]
  4090ac:	00 
  4090ad:	c5 7c 11 36          	vmovups YMMWORD PTR [rsi],ymm14
  4090b1:	c5 7c 11 6e 20       	vmovups YMMWORD PTR [rsi+0x20],ymm13
  4090b6:	4c 03 9c 24 f8 00 00 	add    r11,QWORD PTR [rsp+0xf8]
  4090bd:	00 
  4090be:	c5 7c 11 27          	vmovups YMMWORD PTR [rdi],ymm12
  4090c2:	c5 7c 11 5f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm11
  4090c7:	4c 03 8c 24 f0 00 00 	add    r9,QWORD PTR [rsp+0xf0]
  4090ce:	00 
  4090cf:	c4 21 7c 11 14 ee    	vmovups YMMWORD PTR [rsi+r13*8],ymm10
  4090d5:	c4 21 7c 11 4c ee 20 	vmovups YMMWORD PTR [rsi+r13*8+0x20],ymm9
  4090dc:	c4 21 7c 11 04 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm8
  4090e2:	c4 a1 7c 11 7c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm7
  4090e9:	c4 a1 7c 11 34 3e    	vmovups YMMWORD PTR [rsi+r15*1],ymm6
  4090ef:	c4 a1 7c 11 6c 3e 20 	vmovups YMMWORD PTR [rsi+r15*1+0x20],ymm5
  4090f6:	c4 a1 7c 11 24 3f    	vmovups YMMWORD PTR [rdi+r15*1],ymm4
  4090fc:	c4 a1 7c 11 5c 3f 20 	vmovups YMMWORD PTR [rdi+r15*1+0x20],ymm3
  409103:	48 01 c6             	add    rsi,rax
  409106:	48 01 c7             	add    rdi,rax
  409109:	ff 8c 24 b8 00 00 00 	dec    DWORD PTR [rsp+0xb8]
  409110:	0f 85 7a fe ff ff    	jne    408f90 <compact_b32_s2+0x1580>
  409116:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
  40911a:	48 83 44 24 78 20    	add    QWORD PTR [rsp+0x78],0x20
  409120:	48 81 84 24 a0 00 00 	add    QWORD PTR [rsp+0xa0],0x800
  409127:	00 00 08 00 00 
  40912c:	89 84 24 d0 00 00 00 	mov    DWORD PTR [rsp+0xd0],eax
  409133:	39 84 24 e4 00 00 00 	cmp    DWORD PTR [rsp+0xe4],eax
  40913a:	0f 8f e7 fd ff ff    	jg     408f27 <compact_b32_s2+0x1517>
  409140:	48 83 84 24 c8 00 00 	add    QWORD PTR [rsp+0xc8],0x40
  409147:	00 40 
  409149:	48 8b 74 24 a0       	mov    rsi,QWORD PTR [rsp-0x60]
  40914e:	48 83 84 24 c0 00 00 	add    QWORD PTR [rsp+0xc0],0x40
  409155:	00 40 
  409157:	48 01 b4 24 a8 00 00 	add    QWORD PTR [rsp+0xa8],rsi
  40915e:	00 
  40915f:	48 8b 84 24 c8 00 00 	mov    rax,QWORD PTR [rsp+0xc8]
  409166:	00 
  409167:	48 3b 44 24 f0       	cmp    rax,QWORD PTR [rsp-0x10]
  40916c:	0f 85 e2 ea ff ff    	jne    407c54 <compact_b32_s2+0x244>
  409172:	c5 f8 77             	vzeroupper 
  409175:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  409179:	5b                   	pop    rbx
  40917a:	41 5c                	pop    r12
  40917c:	41 5d                	pop    r13
  40917e:	41 5e                	pop    r14
  409180:	41 5f                	pop    r15
  409182:	5d                   	pop    rbp
  409183:	c3                   	ret    
  409184:	c5 e0 57 db          	vxorps xmm3,xmm3,xmm3
  409188:	31 c9                	xor    ecx,ecx
  40918a:	c5 fc 28 e3          	vmovaps ymm4,ymm3
  40918e:	c5 fc 28 eb          	vmovaps ymm5,ymm3
  409192:	c5 fc 28 f3          	vmovaps ymm6,ymm3
  409196:	c5 fc 28 fb          	vmovaps ymm7,ymm3
  40919a:	c5 7c 28 c3          	vmovaps ymm8,ymm3
  40919e:	c5 7c 28 cb          	vmovaps ymm9,ymm3
  4091a2:	c5 7c 28 d3          	vmovaps ymm10,ymm3
  4091a6:	c5 7c 28 db          	vmovaps ymm11,ymm3
  4091aa:	c5 7c 28 e3          	vmovaps ymm12,ymm3
  4091ae:	c5 7c 28 eb          	vmovaps ymm13,ymm3
  4091b2:	c5 7c 28 f3          	vmovaps ymm14,ymm3
  4091b6:	e9 74 eb ff ff       	jmp    407d2f <compact_b32_s2+0x31f>
  4091bb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]

00000000004091c0 <compact_b128_s1>:
  4091c0:	55                   	push   rbp
  4091c1:	48 89 e5             	mov    rbp,rsp
  4091c4:	41 57                	push   r15
  4091c6:	41 56                	push   r14
  4091c8:	41 55                	push   r13
  4091ca:	41 54                	push   r12
  4091cc:	53                   	push   rbx
  4091cd:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  4091d1:	48 81 ec e8 00 00 00 	sub    rsp,0xe8
  4091d8:	48 89 7c 24 70       	mov    QWORD PTR [rsp+0x70],rdi
  4091dd:	48 89 74 24 68       	mov    QWORD PTR [rsp+0x68],rsi
  4091e2:	89 8c 24 c4 00 00 00 	mov    DWORD PTR [rsp+0xc4],ecx
  4091e9:	45 85 c0             	test   r8d,r8d
  4091ec:	0f 8e 15 17 00 00    	jle    40a907 <compact_b128_s1+0x1747>
  4091f2:	48 63 d9             	movsxd rbx,ecx
  4091f5:	48 8d 04 9d 00 00 00 	lea    rax,[rbx*4+0x0]
  4091fc:	00 
  4091fd:	4d 63 e0             	movsxd r12,r8d
  409200:	49 89 fa             	mov    r10,rdi
  409203:	48 89 44 24 18       	mov    QWORD PTR [rsp+0x18],rax
  409208:	48 89 c7             	mov    rdi,rax
  40920b:	48 01 d8             	add    rax,rbx
  40920e:	4e 8d 34 a2          	lea    r14,[rdx+r12*4]
  409212:	48 89 44 24 30       	mov    QWORD PTR [rsp+0x30],rax
  409217:	48 8d 04 db          	lea    rax,[rbx+rbx*8]
  40921b:	4c 89 b4 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],r14
  409222:	00 
  409223:	49 89 c6             	mov    r14,rax
  409226:	41 8d 40 ff          	lea    eax,[r8-0x1]
  40922a:	c1 e8 04             	shr    eax,0x4
  40922d:	48 c1 e0 06          	shl    rax,0x6
  409231:	48 89 94 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],rdx
  409238:	00 
  409239:	48 8d 54 02 40       	lea    rdx,[rdx+rax*1+0x40]
  40923e:	43 8d 04 40          	lea    eax,[r8+r8*2]
  409242:	01 c0                	add    eax,eax
  409244:	4d 89 d1             	mov    r9,r10
  409247:	49 01 f9             	add    r9,rdi
  40924a:	49 89 f8             	mov    r8,rdi
  40924d:	48 98                	cdqe   
  40924f:	48 89 df             	mov    rdi,rbx
  409252:	48 c1 e7 06          	shl    rdi,0x6
  409256:	48 89 54 24 98       	mov    QWORD PTR [rsp-0x68],rdx
  40925b:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
  409262:	00 
  409263:	4c 8d 2c 1b          	lea    r13,[rbx+rbx*1]
  409267:	49 89 f7             	mov    r15,rsi
  40926a:	48 89 94 24 e0 00 00 	mov    QWORD PTR [rsp+0xe0],rdx
  409271:	00 
  409272:	48 89 fa             	mov    rdx,rdi
  409275:	4d 8d 5c 1d 00       	lea    r11,[r13+rbx*1+0x0]
  40927a:	4c 01 fa             	add    rdx,r15
  40927d:	4c 89 ff             	mov    rdi,r15
  409280:	4b 8d 34 1b          	lea    rsi,[r11+r11*1]
  409284:	4e 8d 3c dd 00 00 00 	lea    r15,[r11*8+0x0]
  40928b:	00 
  40928c:	4c 89 5c 24 08       	mov    QWORD PTR [rsp+0x8],r11
  409291:	48 89 54 24 c0       	mov    QWORD PTR [rsp-0x40],rdx
  409296:	4c 89 da             	mov    rdx,r11
  409299:	49 89 db             	mov    r11,rbx
  40929c:	49 c1 e3 07          	shl    r11,0x7
  4092a0:	48 63 4d 10          	movsxd rcx,DWORD PTR [rbp+0x10]
  4092a4:	49 01 fb             	add    r11,rdi
  4092a7:	4c 89 5c 24 c8       	mov    QWORD PTR [rsp-0x38],r11
  4092ac:	49 89 db             	mov    r11,rbx
  4092af:	4c 0f af d9          	imul   r11,rcx
  4092b3:	48 89 d0             	mov    rax,rdx
  4092b6:	48 c1 e0 06          	shl    rax,0x6
  4092ba:	4c 89 5c 24 b8       	mov    QWORD PTR [rsp-0x48],r11
  4092bf:	49 89 c3             	mov    r11,rax
  4092c2:	48 8d 41 01          	lea    rax,[rcx+0x1]
  4092c6:	48 0f af c3          	imul   rax,rbx
  4092ca:	49 01 fb             	add    r11,rdi
  4092cd:	4c 89 5c 24 d0       	mov    QWORD PTR [rsp-0x30],r11
  4092d2:	48 89 44 24 48       	mov    QWORD PTR [rsp+0x48],rax
  4092d7:	48 29 d8             	sub    rax,rbx
  4092da:	4c 01 e8             	add    rax,r13
  4092dd:	49 89 c3             	mov    r11,rax
  4092e0:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
  4092e5:	48 8d 41 02          	lea    rax,[rcx+0x2]
  4092e9:	48 89 b4 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],rsi
  4092f0:	00 
  4092f1:	48 8d 34 09          	lea    rsi,[rcx+rcx*1]
  4092f5:	48 89 c1             	mov    rcx,rax
  4092f8:	48 8b 44 24 30       	mov    rax,QWORD PTR [rsp+0x30]
  4092fd:	48 0f af cb          	imul   rcx,rbx
  409301:	48 c1 e0 06          	shl    rax,0x6
  409305:	48 01 f8             	add    rax,rdi
  409308:	48 89 44 24 e0       	mov    QWORD PTR [rsp-0x20],rax
  40930d:	4c 89 d8             	mov    rax,r11
  409310:	48 29 d8             	sub    rax,rbx
  409313:	4c 01 e8             	add    rax,r13
  409316:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
  40931b:	48 89 d0             	mov    rax,rdx
  40931e:	48 c1 e0 07          	shl    rax,0x7
  409322:	48 01 f8             	add    rax,rdi
  409325:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  40932a:	48 8d 46 01          	lea    rax,[rsi+0x1]
  40932e:	48 0f af c3          	imul   rax,rbx
  409332:	4c 89 4c 24 a0       	mov    QWORD PTR [rsp-0x60],r9
  409337:	4d 01 c1             	add    r9,r8
  40933a:	48 89 44 24 40       	mov    QWORD PTR [rsp+0x40],rax
  40933f:	48 69 c3 c0 01 00 00 	imul   rax,rbx,0x1c0
  409346:	49 c1 e6 06          	shl    r14,0x6
  40934a:	4c 89 0c 24          	mov    QWORD PTR [rsp],r9
  40934e:	48 01 f8             	add    rax,rdi
  409351:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  409356:	48 8d 46 02          	lea    rax,[rsi+0x2]
  40935a:	48 0f af c3          	imul   rax,rbx
  40935e:	48 89 4c 24 b0       	mov    QWORD PTR [rsp-0x50],rcx
  409363:	49 89 d9             	mov    r9,rbx
  409366:	48 89 d9             	mov    rcx,rbx
  409369:	48 0f af ce          	imul   rcx,rsi
  40936d:	4c 89 74 24 90       	mov    QWORD PTR [rsp-0x70],r14
  409372:	49 c1 e1 08          	shl    r9,0x8
  409376:	4d 89 e6             	mov    r14,r12
  409379:	48 89 44 24 38       	mov    QWORD PTR [rsp+0x38],rax
  40937e:	48 89 d8             	mov    rax,rbx
  409381:	49 01 f9             	add    r9,rdi
  409384:	49 c1 e6 04          	shl    r14,0x4
  409388:	48 c1 e0 09          	shl    rax,0x9
  40938c:	48 01 f8             	add    rax,rdi
  40938f:	48 89 44 24 f0       	mov    QWORD PTR [rsp-0x10],rax
  409394:	48 8d 04 0b          	lea    rax,[rbx+rcx*1]
  409398:	4c 01 e8             	add    rax,r13
  40939b:	48 89 44 24 10       	mov    QWORD PTR [rsp+0x10],rax
  4093a0:	49 8d 42 04          	lea    rax,[r10+0x4]
  4093a4:	4c 89 ac 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],r13
  4093ab:	00 
  4093ac:	4c 89 bc 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],r15
  4093b3:	00 
  4093b4:	4c 89 4c 24 d8       	mov    QWORD PTR [rsp-0x28],r9
  4093b9:	48 89 4c 24 a8       	mov    QWORD PTR [rsp-0x58],rcx
  4093be:	48 c7 84 24 90 00 00 	mov    QWORD PTR [rsp+0x90],0x0
  4093c5:	00 00 00 00 00 
  4093ca:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  4093d1:	00 
  4093d2:	4d 89 e5             	mov    r13,r12
  4093d5:	49 89 df             	mov    r15,rbx
  4093d8:	4d 89 c4             	mov    r12,r8
  4093db:	8b 84 24 c4 00 00 00 	mov    eax,DWORD PTR [rsp+0xc4]
  4093e2:	c7 84 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],0x0
  4093e9:	00 00 00 00 
  4093ed:	85 c0                	test   eax,eax
  4093ef:	0f 8e dd 14 00 00    	jle    40a8d2 <compact_b128_s1+0x1712>
  4093f5:	4c 89 bc 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],r15
  4093fc:	00 
  4093fd:	8b 84 24 88 00 00 00 	mov    eax,DWORD PTR [rsp+0x88]
  409404:	8d 98 80 00 00 00    	lea    ebx,[rax+0x80]
  40940a:	8b 84 24 c4 00 00 00 	mov    eax,DWORD PTR [rsp+0xc4]
  409411:	89 9c 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],ebx
  409418:	39 d8                	cmp    eax,ebx
  40941a:	0f 4e d8             	cmovle ebx,eax
  40941d:	48 8b 44 24 08       	mov    rax,QWORD PTR [rsp+0x8]
  409422:	c7 84 24 c0 00 00 00 	mov    DWORD PTR [rsp+0xc0],0x4
  409429:	04 00 00 00 
  40942d:	48 89 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],rax
  409434:	00 
  409435:	4c 8b 84 24 a0 00 00 	mov    r8,QWORD PTR [rsp+0xa0]
  40943c:	00 
  40943d:	48 8b bc 24 a8 00 00 	mov    rdi,QWORD PTR [rsp+0xa8]
  409444:	00 
  409445:	45 31 ff             	xor    r15d,r15d
  409448:	8b 84 24 88 00 00 00 	mov    eax,DWORD PTR [rsp+0x88]
  40944f:	85 c0                	test   eax,eax
  409451:	0f 84 bf 14 00 00    	je     40a916 <compact_b128_s1+0x1756>
  409457:	c5 7c 10 37          	vmovups ymm14,YMMWORD PTR [rdi]
  40945b:	c5 7c 10 6f 20       	vmovups ymm13,YMMWORD PTR [rdi+0x20]
  409460:	c4 41 7c 10 20       	vmovups ymm12,YMMWORD PTR [r8]
  409465:	c4 41 7c 10 58 20    	vmovups ymm11,YMMWORD PTR [r8+0x20]
  40946b:	c4 21 7c 10 14 ef    	vmovups ymm10,YMMWORD PTR [rdi+r13*8]
  409471:	c4 21 7c 10 4c ef 20 	vmovups ymm9,YMMWORD PTR [rdi+r13*8+0x20]
  409478:	c4 01 7c 10 04 e8    	vmovups ymm8,YMMWORD PTR [r8+r13*8]
  40947e:	c4 81 7c 10 7c e8 20 	vmovups ymm7,YMMWORD PTR [r8+r13*8+0x20]
  409485:	c4 a1 7c 10 34 37    	vmovups ymm6,YMMWORD PTR [rdi+r14*1]
  40948b:	c4 a1 7c 10 6c 37 20 	vmovups ymm5,YMMWORD PTR [rdi+r14*1+0x20]
  409492:	c4 81 7c 10 24 30    	vmovups ymm4,YMMWORD PTR [r8+r14*1]
  409498:	c4 81 7c 10 5c 30 20 	vmovups ymm3,YMMWORD PTR [r8+r14*1+0x20]
  40949f:	89 c1                	mov    ecx,eax
  4094a1:	39 c3                	cmp    ebx,eax
  4094a3:	0f 8e e0 00 00 00    	jle    409589 <compact_b128_s1+0x3c9>
  4094a9:	4c 8b 94 24 b0 00 00 	mov    r10,QWORD PTR [rsp+0xb0]
  4094b0:	00 
  4094b1:	4c 8b 9c 24 b8 00 00 	mov    r11,QWORD PTR [rsp+0xb8]
  4094b8:	00 
  4094b9:	4c 89 d6             	mov    rsi,r10
  4094bc:	48 63 c1             	movsxd rax,ecx
  4094bf:	4c 8b 4c 24 70       	mov    r9,QWORD PTR [rsp+0x70]
  4094c4:	4c 01 de             	add    rsi,r11
  4094c7:	48 89 c2             	mov    rdx,rax
  4094ca:	4c 01 f8             	add    rax,r15
  4094cd:	48 c1 e2 06          	shl    rdx,0x6
  4094d1:	49 8d 04 81          	lea    rax,[r9+rax*4]
  4094d5:	49 89 f1             	mov    r9,rsi
  4094d8:	48 03 b4 24 b8 00 00 	add    rsi,QWORD PTR [rsp+0xb8]
  4094df:	00 
  4094e0:	48 03 94 24 90 00 00 	add    rdx,QWORD PTR [rsp+0x90]
  4094e7:	00 
  4094e8:	4d 29 fa             	sub    r10,r15
  4094eb:	4d 29 f9             	sub    r9,r15
  4094ee:	4c 29 fe             	sub    rsi,r15
  4094f1:	48 03 54 24 68       	add    rdx,QWORD PTR [rsp+0x68]
  4094f6:	49 c1 e3 03          	shl    r11,0x3
  4094fa:	49 c1 e2 02          	shl    r10,0x2
  4094fe:	49 c1 e1 02          	shl    r9,0x2
  409502:	48 c1 e6 02          	shl    rsi,0x2
  409506:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  40950d:	00 00 00 
  409510:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  409514:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  409519:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40951e:	ff c1                	inc    ecx
  409520:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  409525:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40952a:	c4 a2 7d 18 14 20    	vbroadcastss ymm2,DWORD PTR [rax+r12*1]
  409530:	48 83 c2 40          	add    rdx,0x40
  409534:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  409539:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  40953e:	c4 a2 7d 18 14 18    	vbroadcastss ymm2,DWORD PTR [rax+r11*1]
  409544:	48 83 c0 04          	add    rax,0x4
  409548:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  40954d:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  409552:	c4 a2 7d 18 54 10 fc 	vbroadcastss ymm2,DWORD PTR [rax+r10*1-0x4]
  409559:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  40955e:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  409563:	c4 a2 7d 18 54 08 fc 	vbroadcastss ymm2,DWORD PTR [rax+r9*1-0x4]
  40956a:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  40956f:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  409574:	c4 e2 7d 18 54 30 fc 	vbroadcastss ymm2,DWORD PTR [rax+rsi*1-0x4]
  40957b:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  409580:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  409585:	39 cb                	cmp    ebx,ecx
  409587:	7f 87                	jg     409510 <compact_b128_s1+0x350>
  409589:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  409590:	00 
  409591:	c5 7c 11 37          	vmovups YMMWORD PTR [rdi],ymm14
  409595:	c5 7c 11 6f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm13
  40959a:	c4 41 7c 11 20       	vmovups YMMWORD PTR [r8],ymm12
  40959f:	c4 41 7c 11 58 20    	vmovups YMMWORD PTR [r8+0x20],ymm11
  4095a5:	c4 21 7c 11 14 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm10
  4095ab:	c4 21 7c 11 4c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm9
  4095b2:	c4 01 7c 11 04 e8    	vmovups YMMWORD PTR [r8+r13*8],ymm8
  4095b8:	c4 81 7c 11 7c e8 20 	vmovups YMMWORD PTR [r8+r13*8+0x20],ymm7
  4095bf:	c4 a1 7c 11 34 37    	vmovups YMMWORD PTR [rdi+r14*1],ymm6
  4095c5:	c4 a1 7c 11 6c 37 20 	vmovups YMMWORD PTR [rdi+r14*1+0x20],ymm5
  4095cc:	48 01 c7             	add    rdi,rax
  4095cf:	c4 81 7c 11 24 30    	vmovups YMMWORD PTR [r8+r14*1],ymm4
  4095d5:	c4 81 7c 11 5c 30 20 	vmovups YMMWORD PTR [r8+r14*1+0x20],ymm3
  4095dc:	49 01 c0             	add    r8,rax
  4095df:	48 8b 84 24 d8 00 00 	mov    rax,QWORD PTR [rsp+0xd8]
  4095e6:	00 
  4095e7:	49 01 c7             	add    r15,rax
  4095ea:	48 01 84 24 b0 00 00 	add    QWORD PTR [rsp+0xb0],rax
  4095f1:	00 
  4095f2:	ff 8c 24 c0 00 00 00 	dec    DWORD PTR [rsp+0xc0]
  4095f9:	0f 85 49 fe ff ff    	jne    409448 <compact_b128_s1+0x288>
  4095ff:	8b 84 24 80 00 00 00 	mov    eax,DWORD PTR [rsp+0x80]
  409606:	89 84 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],eax
  40960d:	39 84 24 c4 00 00 00 	cmp    DWORD PTR [rsp+0xc4],eax
  409614:	0f 8f ea fd ff ff    	jg     409404 <compact_b128_s1+0x244>
  40961a:	48 8b 44 24 c0       	mov    rax,QWORD PTR [rsp-0x40]
  40961f:	4c 8b bc 24 b8 00 00 	mov    r15,QWORD PTR [rsp+0xb8]
  409626:	00 
  409627:	48 03 84 24 90 00 00 	add    rax,QWORD PTR [rsp+0x90]
  40962e:	00 
  40962f:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  409634:	48 8b 44 24 a0       	mov    rax,QWORD PTR [rsp-0x60]
  409639:	4c 89 7c 24 60       	mov    QWORD PTR [rsp+0x60],r15
  40963e:	48 89 44 24 58       	mov    QWORD PTR [rsp+0x58],rax
  409643:	4c 89 bc 24 80 00 00 	mov    QWORD PTR [rsp+0x80],r15
  40964a:	00 
  40964b:	8b 84 24 c0 00 00 00 	mov    eax,DWORD PTR [rsp+0xc0]
  409652:	8b bc 24 c4 00 00 00 	mov    edi,DWORD PTR [rsp+0xc4]
  409659:	8d 98 80 00 00 00    	lea    ebx,[rax+0x80]
  40965f:	39 df                	cmp    edi,ebx
  409661:	89 5c 24 54          	mov    DWORD PTR [rsp+0x54],ebx
  409665:	0f 4e df             	cmovle ebx,edi
  409668:	f7 d0                	not    eax
  40966a:	01 d8                	add    eax,ebx
  40966c:	89 9c 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],ebx
  409673:	48 8b 9c 24 98 00 00 	mov    rbx,QWORD PTR [rsp+0x98]
  40967a:	00 
  40967b:	48 03 44 24 60       	add    rax,QWORD PTR [rsp+0x60]
  409680:	4c 8d 14 83          	lea    r10,[rbx+rax*4]
  409684:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
  409689:	c7 84 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],0x4
  409690:	04 00 00 00 
  409694:	48 89 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],rax
  40969b:	00 
  40969c:	4c 8b 7c 24 18       	mov    r15,QWORD PTR [rsp+0x18]
  4096a1:	48 8b 9c 24 80 00 00 	mov    rbx,QWORD PTR [rsp+0x80]
  4096a8:	00 
  4096a9:	48 8b bc 24 a0 00 00 	mov    rdi,QWORD PTR [rsp+0xa0]
  4096b0:	00 
  4096b1:	48 8b b4 24 a8 00 00 	mov    rsi,QWORD PTR [rsp+0xa8]
  4096b8:	00 
  4096b9:	8b 8c 24 88 00 00 00 	mov    ecx,DWORD PTR [rsp+0x88]
  4096c0:	c5 7c 10 36          	vmovups ymm14,YMMWORD PTR [rsi]
  4096c4:	c5 7c 10 6e 20       	vmovups ymm13,YMMWORD PTR [rsi+0x20]
  4096c9:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  4096cd:	c5 7c 10 5f 20       	vmovups ymm11,YMMWORD PTR [rdi+0x20]
  4096d2:	c4 21 7c 10 14 ee    	vmovups ymm10,YMMWORD PTR [rsi+r13*8]
  4096d8:	c4 21 7c 10 4c ee 20 	vmovups ymm9,YMMWORD PTR [rsi+r13*8+0x20]
  4096df:	c4 21 7c 10 04 ef    	vmovups ymm8,YMMWORD PTR [rdi+r13*8]
  4096e5:	c4 a1 7c 10 7c ef 20 	vmovups ymm7,YMMWORD PTR [rdi+r13*8+0x20]
  4096ec:	c4 a1 7c 10 34 36    	vmovups ymm6,YMMWORD PTR [rsi+r14*1]
  4096f2:	c4 a1 7c 10 6c 36 20 	vmovups ymm5,YMMWORD PTR [rsi+r14*1+0x20]
  4096f9:	c4 a1 7c 10 24 37    	vmovups ymm4,YMMWORD PTR [rdi+r14*1]
  4096ff:	c4 a1 7c 10 5c 37 20 	vmovups ymm3,YMMWORD PTR [rdi+r14*1+0x20]
  409706:	39 8c 24 c0 00 00 00 	cmp    DWORD PTR [rsp+0xc0],ecx
  40970d:	0f 8d c7 00 00 00    	jge    4097da <compact_b128_s1+0x61a>
  409713:	48 8b 8c 24 80 00 00 	mov    rcx,QWORD PTR [rsp+0x80]
  40971a:	00 
  40971b:	4d 89 f9             	mov    r9,r15
  40971e:	49 8d 04 0f          	lea    rax,[r15+rcx*1]
  409722:	49 89 c0             	mov    r8,rax
  409725:	48 01 c8             	add    rax,rcx
  409728:	48 29 d8             	sub    rax,rbx
  40972b:	4c 8d 1c cd 00 00 00 	lea    r11,[rcx*8+0x0]
  409732:	00 
  409733:	49 29 d9             	sub    r9,rbx
  409736:	49 29 d8             	sub    r8,rbx
  409739:	48 8d 0c 85 00 00 00 	lea    rcx,[rax*4+0x0]
  409740:	00 
  409741:	48 8b 54 24 78       	mov    rdx,QWORD PTR [rsp+0x78]
  409746:	48 8b 84 24 b0 00 00 	mov    rax,QWORD PTR [rsp+0xb0]
  40974d:	00 
  40974e:	49 c1 e1 02          	shl    r9,0x2
  409752:	49 c1 e0 02          	shl    r8,0x2
  409756:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  40975d:	00 00 00 
  409760:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  409764:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  409769:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40976e:	48 83 c0 04          	add    rax,0x4
  409772:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  409777:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40977c:	c4 a2 7d 18 54 20 fc 	vbroadcastss ymm2,DWORD PTR [rax+r12*1-0x4]
  409783:	48 83 c2 40          	add    rdx,0x40
  409787:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  40978c:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  409791:	c4 a2 7d 18 54 18 fc 	vbroadcastss ymm2,DWORD PTR [rax+r11*1-0x4]
  409798:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  40979d:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  4097a2:	c4 a2 7d 18 54 08 fc 	vbroadcastss ymm2,DWORD PTR [rax+r9*1-0x4]
  4097a9:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  4097ae:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  4097b3:	c4 a2 7d 18 54 00 fc 	vbroadcastss ymm2,DWORD PTR [rax+r8*1-0x4]
  4097ba:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  4097bf:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  4097c4:	c4 e2 7d 18 54 08 fc 	vbroadcastss ymm2,DWORD PTR [rax+rcx*1-0x4]
  4097cb:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  4097d0:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  4097d5:	4c 39 d0             	cmp    rax,r10
  4097d8:	75 86                	jne    409760 <compact_b128_s1+0x5a0>
  4097da:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  4097e1:	00 
  4097e2:	c5 7c 11 36          	vmovups YMMWORD PTR [rsi],ymm14
  4097e6:	c5 7c 11 6e 20       	vmovups YMMWORD PTR [rsi+0x20],ymm13
  4097eb:	48 8b 8c 24 d0 00 00 	mov    rcx,QWORD PTR [rsp+0xd0]
  4097f2:	00 
  4097f3:	c5 7c 11 27          	vmovups YMMWORD PTR [rdi],ymm12
  4097f7:	c5 7c 11 5f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm11
  4097fc:	c4 21 7c 11 14 ee    	vmovups YMMWORD PTR [rsi+r13*8],ymm10
  409802:	c4 21 7c 11 4c ee 20 	vmovups YMMWORD PTR [rsi+r13*8+0x20],ymm9
  409809:	c4 21 7c 11 04 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm8
  40980f:	c4 a1 7c 11 7c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm7
  409816:	c4 a1 7c 11 34 36    	vmovups YMMWORD PTR [rsi+r14*1],ymm6
  40981c:	c4 a1 7c 11 6c 36 20 	vmovups YMMWORD PTR [rsi+r14*1+0x20],ymm5
  409823:	48 01 c6             	add    rsi,rax
  409826:	c4 a1 7c 11 24 37    	vmovups YMMWORD PTR [rdi+r14*1],ymm4
  40982c:	c4 a1 7c 11 5c 37 20 	vmovups YMMWORD PTR [rdi+r14*1+0x20],ymm3
  409833:	48 01 c7             	add    rdi,rax
  409836:	48 8b 84 24 d8 00 00 	mov    rax,QWORD PTR [rsp+0xd8]
  40983d:	00 
  40983e:	48 01 8c 24 b0 00 00 	add    QWORD PTR [rsp+0xb0],rcx
  409845:	00 
  409846:	48 01 c3             	add    rbx,rax
  409849:	49 01 c7             	add    r15,rax
  40984c:	49 01 ca             	add    r10,rcx
  40984f:	ff 8c 24 b8 00 00 00 	dec    DWORD PTR [rsp+0xb8]
  409856:	0f 85 5d fe ff ff    	jne    4096b9 <compact_b128_s1+0x4f9>
  40985c:	8b 44 24 54          	mov    eax,DWORD PTR [rsp+0x54]
  409860:	48 83 6c 24 60 80    	sub    QWORD PTR [rsp+0x60],0xffffffffffffff80
  409866:	48 81 44 24 58 00 02 	add    QWORD PTR [rsp+0x58],0x200
  40986d:	00 00 
  40986f:	48 81 44 24 78 00 20 	add    QWORD PTR [rsp+0x78],0x2000
  409876:	00 00 
  409878:	89 84 24 c0 00 00 00 	mov    DWORD PTR [rsp+0xc0],eax
  40987f:	39 84 24 c4 00 00 00 	cmp    DWORD PTR [rsp+0xc4],eax
  409886:	0f 8f bf fd ff ff    	jg     40964b <compact_b128_s1+0x48b>
  40988c:	48 8b 44 24 c8       	mov    rax,QWORD PTR [rsp-0x38]
  409891:	4c 8b bc 24 80 00 00 	mov    r15,QWORD PTR [rsp+0x80]
  409898:	00 
  409899:	48 03 84 24 90 00 00 	add    rax,QWORD PTR [rsp+0x90]
  4098a0:	00 
  4098a1:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
  4098a8:	00 
  4098a9:	48 8b 04 24          	mov    rax,QWORD PTR [rsp]
  4098ad:	4c 89 7c 24 78       	mov    QWORD PTR [rsp+0x78],r15
  4098b2:	48 89 44 24 60       	mov    QWORD PTR [rsp+0x60],rax
  4098b7:	48 8b 84 24 c8 00 00 	mov    rax,QWORD PTR [rsp+0xc8]
  4098be:	00 
  4098bf:	48 89 44 24 58       	mov    QWORD PTR [rsp+0x58],rax
  4098c4:	8b 84 24 b8 00 00 00 	mov    eax,DWORD PTR [rsp+0xb8]
  4098cb:	8b bc 24 c4 00 00 00 	mov    edi,DWORD PTR [rsp+0xc4]
  4098d2:	8d 98 80 00 00 00    	lea    ebx,[rax+0x80]
  4098d8:	39 df                	cmp    edi,ebx
  4098da:	89 5c 24 54          	mov    DWORD PTR [rsp+0x54],ebx
  4098de:	0f 4e df             	cmovle ebx,edi
  4098e1:	f7 d0                	not    eax
  4098e3:	01 d8                	add    eax,ebx
  4098e5:	89 9c 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],ebx
  4098ec:	48 8b 9c 24 98 00 00 	mov    rbx,QWORD PTR [rsp+0x98]
  4098f3:	00 
  4098f4:	48 03 44 24 58       	add    rax,QWORD PTR [rsp+0x58]
  4098f9:	4c 8d 14 83          	lea    r10,[rbx+rax*4]
  4098fd:	48 8b 44 24 60       	mov    rax,QWORD PTR [rsp+0x60]
  409902:	c7 84 24 c0 00 00 00 	mov    DWORD PTR [rsp+0xc0],0x4
  409909:	04 00 00 00 
  40990d:	48 89 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],rax
  409914:	00 
  409915:	4c 8b 7c 24 30       	mov    r15,QWORD PTR [rsp+0x30]
  40991a:	48 8b 9c 24 c8 00 00 	mov    rbx,QWORD PTR [rsp+0xc8]
  409921:	00 
  409922:	48 8b bc 24 a0 00 00 	mov    rdi,QWORD PTR [rsp+0xa0]
  409929:	00 
  40992a:	48 8b b4 24 a8 00 00 	mov    rsi,QWORD PTR [rsp+0xa8]
  409931:	00 
  409932:	8b 8c 24 88 00 00 00 	mov    ecx,DWORD PTR [rsp+0x88]
  409939:	c5 7c 10 36          	vmovups ymm14,YMMWORD PTR [rsi]
  40993d:	c5 7c 10 6e 20       	vmovups ymm13,YMMWORD PTR [rsi+0x20]
  409942:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  409946:	c5 7c 10 5f 20       	vmovups ymm11,YMMWORD PTR [rdi+0x20]
  40994b:	c4 21 7c 10 14 ee    	vmovups ymm10,YMMWORD PTR [rsi+r13*8]
  409951:	c4 21 7c 10 4c ee 20 	vmovups ymm9,YMMWORD PTR [rsi+r13*8+0x20]
  409958:	c4 21 7c 10 04 ef    	vmovups ymm8,YMMWORD PTR [rdi+r13*8]
  40995e:	c4 a1 7c 10 7c ef 20 	vmovups ymm7,YMMWORD PTR [rdi+r13*8+0x20]
  409965:	c4 a1 7c 10 34 36    	vmovups ymm6,YMMWORD PTR [rsi+r14*1]
  40996b:	c4 a1 7c 10 6c 36 20 	vmovups ymm5,YMMWORD PTR [rsi+r14*1+0x20]
  409972:	c4 a1 7c 10 24 37    	vmovups ymm4,YMMWORD PTR [rdi+r14*1]
  409978:	c4 a1 7c 10 5c 37 20 	vmovups ymm3,YMMWORD PTR [rdi+r14*1+0x20]
  40997f:	39 8c 24 b8 00 00 00 	cmp    DWORD PTR [rsp+0xb8],ecx
  409986:	0f 8d b9 00 00 00    	jge    409a45 <compact_b128_s1+0x885>
  40998c:	48 8b 4c 24 78       	mov    rcx,QWORD PTR [rsp+0x78]
  409991:	4d 89 f9             	mov    r9,r15
  409994:	49 8d 04 0f          	lea    rax,[r15+rcx*1]
  409998:	49 89 c0             	mov    r8,rax
  40999b:	48 01 c8             	add    rax,rcx
  40999e:	48 29 d8             	sub    rax,rbx
  4099a1:	4c 8d 1c cd 00 00 00 	lea    r11,[rcx*8+0x0]
  4099a8:	00 
  4099a9:	49 29 d9             	sub    r9,rbx
  4099ac:	49 29 d8             	sub    r8,rbx
  4099af:	48 8d 0c 85 00 00 00 	lea    rcx,[rax*4+0x0]
  4099b6:	00 
  4099b7:	48 8b 94 24 80 00 00 	mov    rdx,QWORD PTR [rsp+0x80]
  4099be:	00 
  4099bf:	48 8b 84 24 b0 00 00 	mov    rax,QWORD PTR [rsp+0xb0]
  4099c6:	00 
  4099c7:	49 c1 e1 02          	shl    r9,0x2
  4099cb:	49 c1 e0 02          	shl    r8,0x2
  4099cf:	90                   	nop
  4099d0:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  4099d4:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  4099d9:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  4099de:	48 83 c2 40          	add    rdx,0x40
  4099e2:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  4099e7:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  4099ec:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  4099f2:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  4099f7:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  4099fc:	c4 c2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [r11+rax*1]
  409a02:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  409a07:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  409a0c:	c4 c2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [r9+rax*1]
  409a12:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  409a17:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  409a1c:	c4 c2 7d 18 14 00    	vbroadcastss ymm2,DWORD PTR [r8+rax*1]
  409a22:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  409a27:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  409a2c:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  409a32:	48 83 c0 04          	add    rax,0x4
  409a36:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  409a3b:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  409a40:	49 39 c2             	cmp    r10,rax
  409a43:	75 8b                	jne    4099d0 <compact_b128_s1+0x810>
  409a45:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  409a4c:	00 
  409a4d:	c5 7c 11 36          	vmovups YMMWORD PTR [rsi],ymm14
  409a51:	c5 7c 11 6e 20       	vmovups YMMWORD PTR [rsi+0x20],ymm13
  409a56:	48 8b 8c 24 d0 00 00 	mov    rcx,QWORD PTR [rsp+0xd0]
  409a5d:	00 
  409a5e:	c5 7c 11 27          	vmovups YMMWORD PTR [rdi],ymm12
  409a62:	c5 7c 11 5f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm11
  409a67:	c4 21 7c 11 14 ee    	vmovups YMMWORD PTR [rsi+r13*8],ymm10
  409a6d:	c4 21 7c 11 4c ee 20 	vmovups YMMWORD PTR [rsi+r13*8+0x20],ymm9
  409a74:	c4 21 7c 11 04 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm8
  409a7a:	c4 a1 7c 11 7c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm7
  409a81:	c4 a1 7c 11 34 36    	vmovups YMMWORD PTR [rsi+r14*1],ymm6
  409a87:	c4 a1 7c 11 6c 36 20 	vmovups YMMWORD PTR [rsi+r14*1+0x20],ymm5
  409a8e:	48 01 c6             	add    rsi,rax
  409a91:	c4 a1 7c 11 24 37    	vmovups YMMWORD PTR [rdi+r14*1],ymm4
  409a97:	c4 a1 7c 11 5c 37 20 	vmovups YMMWORD PTR [rdi+r14*1+0x20],ymm3
  409a9e:	48 01 c7             	add    rdi,rax
  409aa1:	48 8b 84 24 d8 00 00 	mov    rax,QWORD PTR [rsp+0xd8]
  409aa8:	00 
  409aa9:	48 01 8c 24 b0 00 00 	add    QWORD PTR [rsp+0xb0],rcx
  409ab0:	00 
  409ab1:	48 01 c3             	add    rbx,rax
  409ab4:	49 01 c7             	add    r15,rax
  409ab7:	49 01 ca             	add    r10,rcx
  409aba:	ff 8c 24 c0 00 00 00 	dec    DWORD PTR [rsp+0xc0]
  409ac1:	0f 85 6b fe ff ff    	jne    409932 <compact_b128_s1+0x772>
  409ac7:	8b 44 24 54          	mov    eax,DWORD PTR [rsp+0x54]
  409acb:	48 83 6c 24 58 80    	sub    QWORD PTR [rsp+0x58],0xffffffffffffff80
  409ad1:	48 81 44 24 60 00 02 	add    QWORD PTR [rsp+0x60],0x200
  409ad8:	00 00 
  409ada:	48 81 84 24 80 00 00 	add    QWORD PTR [rsp+0x80],0x2000
  409ae1:	00 00 20 00 00 
  409ae6:	89 84 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],eax
  409aed:	39 84 24 c4 00 00 00 	cmp    DWORD PTR [rsp+0xc4],eax
  409af4:	0f 8f ca fd ff ff    	jg     4098c4 <compact_b128_s1+0x704>
  409afa:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  409aff:	4c 8b 7c 24 78       	mov    r15,QWORD PTR [rsp+0x78]
  409b04:	48 03 84 24 90 00 00 	add    rax,QWORD PTR [rsp+0x90]
  409b0b:	00 
  409b0c:	48 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rax
  409b13:	00 
  409b14:	48 8b 44 24 b8       	mov    rax,QWORD PTR [rsp-0x48]
  409b19:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  409b1e:	8b 84 24 c0 00 00 00 	mov    eax,DWORD PTR [rsp+0xc0]
  409b25:	8b bc 24 c4 00 00 00 	mov    edi,DWORD PTR [rsp+0xc4]
  409b2c:	8d 98 80 00 00 00    	lea    ebx,[rax+0x80]
  409b32:	39 df                	cmp    edi,ebx
  409b34:	89 5c 24 60          	mov    DWORD PTR [rsp+0x60],ebx
  409b38:	0f 4e df             	cmovle ebx,edi
  409b3b:	f7 d0                	not    eax
  409b3d:	01 d8                	add    eax,ebx
  409b3f:	89 9c 24 b0 00 00 00 	mov    DWORD PTR [rsp+0xb0],ebx
  409b46:	48 8b 5c 24 78       	mov    rbx,QWORD PTR [rsp+0x78]
  409b4b:	c7 84 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],0x4
  409b52:	04 00 00 00 
  409b56:	48 8d 14 03          	lea    rdx,[rbx+rax*1]
  409b5a:	48 f7 d0             	not    rax
  409b5d:	48 8b 9c 24 98 00 00 	mov    rbx,QWORD PTR [rsp+0x98]
  409b64:	00 
  409b65:	48 c1 e0 02          	shl    rax,0x2
  409b69:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
  409b70:	00 
  409b71:	4c 8d 14 93          	lea    r10,[rbx+rdx*4]
  409b75:	4c 8b 84 24 a0 00 00 	mov    r8,QWORD PTR [rsp+0xa0]
  409b7c:	00 
  409b7d:	48 8b 5c 24 48       	mov    rbx,QWORD PTR [rsp+0x48]
  409b82:	48 8b bc 24 a8 00 00 	mov    rdi,QWORD PTR [rsp+0xa8]
  409b89:	00 
  409b8a:	8b b4 24 b0 00 00 00 	mov    esi,DWORD PTR [rsp+0xb0]
  409b91:	c5 7c 10 37          	vmovups ymm14,YMMWORD PTR [rdi]
  409b95:	c5 7c 10 6f 20       	vmovups ymm13,YMMWORD PTR [rdi+0x20]
  409b9a:	c4 41 7c 10 20       	vmovups ymm12,YMMWORD PTR [r8]
  409b9f:	c4 41 7c 10 58 20    	vmovups ymm11,YMMWORD PTR [r8+0x20]
  409ba5:	c4 21 7c 10 14 ef    	vmovups ymm10,YMMWORD PTR [rdi+r13*8]
  409bab:	c4 21 7c 10 4c ef 20 	vmovups ymm9,YMMWORD PTR [rdi+r13*8+0x20]
  409bb2:	c4 01 7c 10 04 e8    	vmovups ymm8,YMMWORD PTR [r8+r13*8]
  409bb8:	c4 81 7c 10 7c e8 20 	vmovups ymm7,YMMWORD PTR [r8+r13*8+0x20]
  409bbf:	c4 a1 7c 10 34 37    	vmovups ymm6,YMMWORD PTR [rdi+r14*1]
  409bc5:	c4 a1 7c 10 6c 37 20 	vmovups ymm5,YMMWORD PTR [rdi+r14*1+0x20]
  409bcc:	c4 81 7c 10 24 30    	vmovups ymm4,YMMWORD PTR [r8+r14*1]
  409bd2:	c4 81 7c 10 5c 30 20 	vmovups ymm3,YMMWORD PTR [r8+r14*1+0x20]
  409bd9:	39 b4 24 c0 00 00 00 	cmp    DWORD PTR [rsp+0xc0],esi
  409be0:	0f 8d c7 00 00 00    	jge    409cad <compact_b128_s1+0xaed>
  409be6:	48 89 de             	mov    rsi,rbx
  409be9:	4c 29 fe             	sub    rsi,r15
  409bec:	48 03 b4 24 c8 00 00 	add    rsi,QWORD PTR [rsp+0xc8]
  409bf3:	00 
  409bf4:	4d 8d 0c 37          	lea    r9,[r15+rsi*1]
  409bf8:	4c 89 fa             	mov    rdx,r15
  409bfb:	48 29 da             	sub    rdx,rbx
  409bfe:	4b 8d 0c 0f          	lea    rcx,[r15+r9*1]
  409c02:	4c 8d 1c 0a          	lea    r11,[rdx+rcx*1]
  409c06:	48 8b 84 24 80 00 00 	mov    rax,QWORD PTR [rsp+0x80]
  409c0d:	00 
  409c0e:	4c 01 f9             	add    rcx,r15
  409c11:	48 01 d6             	add    rsi,rdx
  409c14:	49 01 d1             	add    r9,rdx
  409c17:	48 01 d1             	add    rcx,rdx
  409c1a:	48 8b 94 24 88 00 00 	mov    rdx,QWORD PTR [rsp+0x88]
  409c21:	00 
  409c22:	4c 01 d0             	add    rax,r10
  409c25:	48 c1 e6 02          	shl    rsi,0x2
  409c29:	49 c1 e1 02          	shl    r9,0x2
  409c2d:	49 c1 e3 02          	shl    r11,0x2
  409c31:	48 c1 e1 02          	shl    rcx,0x2
  409c35:	0f 1f 00             	nop    DWORD PTR [rax]
  409c38:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  409c3c:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  409c41:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  409c46:	48 83 c2 40          	add    rdx,0x40
  409c4a:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  409c4f:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  409c54:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  409c5a:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  409c5f:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  409c64:	c4 e2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [rsi+rax*1]
  409c6a:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  409c6f:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  409c74:	c4 c2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [r9+rax*1]
  409c7a:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  409c7f:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  409c84:	c4 c2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [r11+rax*1]
  409c8a:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  409c8f:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  409c94:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  409c9a:	48 83 c0 04          	add    rax,0x4
  409c9e:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  409ca3:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  409ca8:	49 39 c2             	cmp    r10,rax
  409cab:	75 8b                	jne    409c38 <compact_b128_s1+0xa78>
  409cad:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  409cb4:	00 
  409cb5:	c5 7c 11 37          	vmovups YMMWORD PTR [rdi],ymm14
  409cb9:	c5 7c 11 6f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm13
  409cbe:	48 03 9c 24 d8 00 00 	add    rbx,QWORD PTR [rsp+0xd8]
  409cc5:	00 
  409cc6:	c4 41 7c 11 20       	vmovups YMMWORD PTR [r8],ymm12
  409ccb:	c4 41 7c 11 58 20    	vmovups YMMWORD PTR [r8+0x20],ymm11
  409cd1:	4c 03 94 24 d0 00 00 	add    r10,QWORD PTR [rsp+0xd0]
  409cd8:	00 
  409cd9:	c4 21 7c 11 14 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm10
  409cdf:	c4 21 7c 11 4c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm9
  409ce6:	c4 01 7c 11 04 e8    	vmovups YMMWORD PTR [r8+r13*8],ymm8
  409cec:	c4 81 7c 11 7c e8 20 	vmovups YMMWORD PTR [r8+r13*8+0x20],ymm7
  409cf3:	c4 a1 7c 11 34 37    	vmovups YMMWORD PTR [rdi+r14*1],ymm6
  409cf9:	c4 a1 7c 11 6c 37 20 	vmovups YMMWORD PTR [rdi+r14*1+0x20],ymm5
  409d00:	c4 81 7c 11 24 30    	vmovups YMMWORD PTR [r8+r14*1],ymm4
  409d06:	c4 81 7c 11 5c 30 20 	vmovups YMMWORD PTR [r8+r14*1+0x20],ymm3
  409d0d:	48 01 c7             	add    rdi,rax
  409d10:	49 01 c0             	add    r8,rax
  409d13:	ff 8c 24 b8 00 00 00 	dec    DWORD PTR [rsp+0xb8]
  409d1a:	0f 85 6a fe ff ff    	jne    409b8a <compact_b128_s1+0x9ca>
  409d20:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
  409d24:	48 83 6c 24 78 80    	sub    QWORD PTR [rsp+0x78],0xffffffffffffff80
  409d2a:	48 81 84 24 88 00 00 	add    QWORD PTR [rsp+0x88],0x2000
  409d31:	00 00 20 00 00 
  409d36:	89 84 24 c0 00 00 00 	mov    DWORD PTR [rsp+0xc0],eax
  409d3d:	39 84 24 c4 00 00 00 	cmp    DWORD PTR [rsp+0xc4],eax
  409d44:	0f 8f d4 fd ff ff    	jg     409b1e <compact_b128_s1+0x95e>
  409d4a:	48 8b 44 24 d8       	mov    rax,QWORD PTR [rsp-0x28]
  409d4f:	48 03 84 24 90 00 00 	add    rax,QWORD PTR [rsp+0x90]
  409d56:	00 
  409d57:	48 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rax
  409d5e:	00 
  409d5f:	48 8b 44 24 48       	mov    rax,QWORD PTR [rsp+0x48]
  409d64:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  409d69:	8b 84 24 b8 00 00 00 	mov    eax,DWORD PTR [rsp+0xb8]
  409d70:	8b bc 24 c4 00 00 00 	mov    edi,DWORD PTR [rsp+0xc4]
  409d77:	8d 98 80 00 00 00    	lea    ebx,[rax+0x80]
  409d7d:	39 df                	cmp    edi,ebx
  409d7f:	89 5c 24 60          	mov    DWORD PTR [rsp+0x60],ebx
  409d83:	0f 4e df             	cmovle ebx,edi
  409d86:	f7 d0                	not    eax
  409d88:	01 d8                	add    eax,ebx
  409d8a:	89 9c 24 c0 00 00 00 	mov    DWORD PTR [rsp+0xc0],ebx
  409d91:	48 8b 5c 24 78       	mov    rbx,QWORD PTR [rsp+0x78]
  409d96:	c7 84 24 b0 00 00 00 	mov    DWORD PTR [rsp+0xb0],0x4
  409d9d:	04 00 00 00 
  409da1:	48 8d 14 03          	lea    rdx,[rbx+rax*1]
  409da5:	48 f7 d0             	not    rax
  409da8:	48 8b 9c 24 98 00 00 	mov    rbx,QWORD PTR [rsp+0x98]
  409daf:	00 
  409db0:	48 c1 e0 02          	shl    rax,0x2
  409db4:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
  409dbb:	00 
  409dbc:	4c 8d 14 93          	lea    r10,[rbx+rdx*4]
  409dc0:	4c 8b 84 24 a0 00 00 	mov    r8,QWORD PTR [rsp+0xa0]
  409dc7:	00 
  409dc8:	48 8b 5c 24 28       	mov    rbx,QWORD PTR [rsp+0x28]
  409dcd:	48 8b bc 24 a8 00 00 	mov    rdi,QWORD PTR [rsp+0xa8]
  409dd4:	00 
  409dd5:	8b b4 24 c0 00 00 00 	mov    esi,DWORD PTR [rsp+0xc0]
  409ddc:	c5 7c 10 37          	vmovups ymm14,YMMWORD PTR [rdi]
  409de0:	c5 7c 10 6f 20       	vmovups ymm13,YMMWORD PTR [rdi+0x20]
  409de5:	c4 41 7c 10 20       	vmovups ymm12,YMMWORD PTR [r8]
  409dea:	c4 41 7c 10 58 20    	vmovups ymm11,YMMWORD PTR [r8+0x20]
  409df0:	c4 21 7c 10 14 ef    	vmovups ymm10,YMMWORD PTR [rdi+r13*8]
  409df6:	c4 21 7c 10 4c ef 20 	vmovups ymm9,YMMWORD PTR [rdi+r13*8+0x20]
  409dfd:	c4 01 7c 10 04 e8    	vmovups ymm8,YMMWORD PTR [r8+r13*8]
  409e03:	c4 81 7c 10 7c e8 20 	vmovups ymm7,YMMWORD PTR [r8+r13*8+0x20]
  409e0a:	c4 a1 7c 10 34 37    	vmovups ymm6,YMMWORD PTR [rdi+r14*1]
  409e10:	c4 a1 7c 10 6c 37 20 	vmovups ymm5,YMMWORD PTR [rdi+r14*1+0x20]
  409e17:	c4 81 7c 10 24 30    	vmovups ymm4,YMMWORD PTR [r8+r14*1]
  409e1d:	c4 81 7c 10 5c 30 20 	vmovups ymm3,YMMWORD PTR [r8+r14*1+0x20]
  409e24:	39 b4 24 b8 00 00 00 	cmp    DWORD PTR [rsp+0xb8],esi
  409e2b:	0f 8d c4 00 00 00    	jge    409ef5 <compact_b128_s1+0xd35>
  409e31:	48 89 de             	mov    rsi,rbx
  409e34:	4c 29 fe             	sub    rsi,r15
  409e37:	48 03 b4 24 c8 00 00 	add    rsi,QWORD PTR [rsp+0xc8]
  409e3e:	00 
  409e3f:	4d 8d 0c 37          	lea    r9,[r15+rsi*1]
  409e43:	4c 89 fa             	mov    rdx,r15
  409e46:	48 29 da             	sub    rdx,rbx
  409e49:	4b 8d 0c 0f          	lea    rcx,[r15+r9*1]
  409e4d:	4c 8d 1c 0a          	lea    r11,[rdx+rcx*1]
  409e51:	48 8b 84 24 80 00 00 	mov    rax,QWORD PTR [rsp+0x80]
  409e58:	00 
  409e59:	4c 01 f9             	add    rcx,r15
  409e5c:	48 01 d6             	add    rsi,rdx
  409e5f:	49 01 d1             	add    r9,rdx
  409e62:	48 01 d1             	add    rcx,rdx
  409e65:	48 8b 94 24 88 00 00 	mov    rdx,QWORD PTR [rsp+0x88]
  409e6c:	00 
  409e6d:	4c 01 d0             	add    rax,r10
  409e70:	48 c1 e6 02          	shl    rsi,0x2
  409e74:	49 c1 e1 02          	shl    r9,0x2
  409e78:	49 c1 e3 02          	shl    r11,0x2
  409e7c:	48 c1 e1 02          	shl    rcx,0x2
  409e80:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  409e84:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  409e89:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  409e8e:	48 83 c2 40          	add    rdx,0x40
  409e92:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  409e97:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  409e9c:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  409ea2:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  409ea7:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  409eac:	c4 e2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [rsi+rax*1]
  409eb2:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  409eb7:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  409ebc:	c4 c2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [r9+rax*1]
  409ec2:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  409ec7:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  409ecc:	c4 c2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [r11+rax*1]
  409ed2:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  409ed7:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  409edc:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  409ee2:	48 83 c0 04          	add    rax,0x4
  409ee6:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  409eeb:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  409ef0:	49 39 c2             	cmp    r10,rax
  409ef3:	75 8b                	jne    409e80 <compact_b128_s1+0xcc0>
  409ef5:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  409efc:	00 
  409efd:	c5 7c 11 37          	vmovups YMMWORD PTR [rdi],ymm14
  409f01:	c5 7c 11 6f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm13
  409f06:	48 03 9c 24 d8 00 00 	add    rbx,QWORD PTR [rsp+0xd8]
  409f0d:	00 
  409f0e:	c4 41 7c 11 20       	vmovups YMMWORD PTR [r8],ymm12
  409f13:	c4 41 7c 11 58 20    	vmovups YMMWORD PTR [r8+0x20],ymm11
  409f19:	4c 03 94 24 d0 00 00 	add    r10,QWORD PTR [rsp+0xd0]
  409f20:	00 
  409f21:	c4 21 7c 11 14 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm10
  409f27:	c4 21 7c 11 4c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm9
  409f2e:	c4 01 7c 11 04 e8    	vmovups YMMWORD PTR [r8+r13*8],ymm8
  409f34:	c4 81 7c 11 7c e8 20 	vmovups YMMWORD PTR [r8+r13*8+0x20],ymm7
  409f3b:	c4 a1 7c 11 34 37    	vmovups YMMWORD PTR [rdi+r14*1],ymm6
  409f41:	c4 a1 7c 11 6c 37 20 	vmovups YMMWORD PTR [rdi+r14*1+0x20],ymm5
  409f48:	c4 81 7c 11 24 30    	vmovups YMMWORD PTR [r8+r14*1],ymm4
  409f4e:	c4 81 7c 11 5c 30 20 	vmovups YMMWORD PTR [r8+r14*1+0x20],ymm3
  409f55:	48 01 c7             	add    rdi,rax
  409f58:	49 01 c0             	add    r8,rax
  409f5b:	ff 8c 24 b0 00 00 00 	dec    DWORD PTR [rsp+0xb0]
  409f62:	0f 85 6d fe ff ff    	jne    409dd5 <compact_b128_s1+0xc15>
  409f68:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
  409f6c:	48 83 6c 24 78 80    	sub    QWORD PTR [rsp+0x78],0xffffffffffffff80
  409f72:	48 81 84 24 88 00 00 	add    QWORD PTR [rsp+0x88],0x2000
  409f79:	00 00 20 00 00 
  409f7e:	89 84 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],eax
  409f85:	39 84 24 c4 00 00 00 	cmp    DWORD PTR [rsp+0xc4],eax
  409f8c:	0f 8f d7 fd ff ff    	jg     409d69 <compact_b128_s1+0xba9>
  409f92:	48 8b 44 24 e0       	mov    rax,QWORD PTR [rsp-0x20]
  409f97:	48 03 84 24 90 00 00 	add    rax,QWORD PTR [rsp+0x90]
  409f9e:	00 
  409f9f:	48 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rax
  409fa6:	00 
  409fa7:	48 8b 44 24 b0       	mov    rax,QWORD PTR [rsp-0x50]
  409fac:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  409fb1:	8b 84 24 b0 00 00 00 	mov    eax,DWORD PTR [rsp+0xb0]
  409fb8:	8b bc 24 c4 00 00 00 	mov    edi,DWORD PTR [rsp+0xc4]
  409fbf:	8d 98 80 00 00 00    	lea    ebx,[rax+0x80]
  409fc5:	39 df                	cmp    edi,ebx
  409fc7:	89 5c 24 60          	mov    DWORD PTR [rsp+0x60],ebx
  409fcb:	0f 4e df             	cmovle ebx,edi
  409fce:	f7 d0                	not    eax
  409fd0:	01 d8                	add    eax,ebx
  409fd2:	89 9c 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],ebx
  409fd9:	48 8b 5c 24 78       	mov    rbx,QWORD PTR [rsp+0x78]
  409fde:	c7 84 24 c0 00 00 00 	mov    DWORD PTR [rsp+0xc0],0x4
  409fe5:	04 00 00 00 
  409fe9:	48 8d 14 03          	lea    rdx,[rbx+rax*1]
  409fed:	48 f7 d0             	not    rax
  409ff0:	48 8b 9c 24 98 00 00 	mov    rbx,QWORD PTR [rsp+0x98]
  409ff7:	00 
  409ff8:	48 c1 e0 02          	shl    rax,0x2
  409ffc:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
  40a003:	00 
  40a004:	4c 8d 14 93          	lea    r10,[rbx+rdx*4]
  40a008:	4c 8b 84 24 a0 00 00 	mov    r8,QWORD PTR [rsp+0xa0]
  40a00f:	00 
  40a010:	48 8b 5c 24 20       	mov    rbx,QWORD PTR [rsp+0x20]
  40a015:	48 8b bc 24 a8 00 00 	mov    rdi,QWORD PTR [rsp+0xa8]
  40a01c:	00 
  40a01d:	8b b4 24 b8 00 00 00 	mov    esi,DWORD PTR [rsp+0xb8]
  40a024:	c5 7c 10 37          	vmovups ymm14,YMMWORD PTR [rdi]
  40a028:	c5 7c 10 6f 20       	vmovups ymm13,YMMWORD PTR [rdi+0x20]
  40a02d:	c4 41 7c 10 20       	vmovups ymm12,YMMWORD PTR [r8]
  40a032:	c4 41 7c 10 58 20    	vmovups ymm11,YMMWORD PTR [r8+0x20]
  40a038:	c4 21 7c 10 14 ef    	vmovups ymm10,YMMWORD PTR [rdi+r13*8]
  40a03e:	c4 21 7c 10 4c ef 20 	vmovups ymm9,YMMWORD PTR [rdi+r13*8+0x20]
  40a045:	c4 01 7c 10 04 e8    	vmovups ymm8,YMMWORD PTR [r8+r13*8]
  40a04b:	c4 81 7c 10 7c e8 20 	vmovups ymm7,YMMWORD PTR [r8+r13*8+0x20]
  40a052:	c4 a1 7c 10 34 37    	vmovups ymm6,YMMWORD PTR [rdi+r14*1]
  40a058:	c4 a1 7c 10 6c 37 20 	vmovups ymm5,YMMWORD PTR [rdi+r14*1+0x20]
  40a05f:	c4 81 7c 10 24 30    	vmovups ymm4,YMMWORD PTR [r8+r14*1]
  40a065:	c4 81 7c 10 5c 30 20 	vmovups ymm3,YMMWORD PTR [r8+r14*1+0x20]
  40a06c:	39 b4 24 b0 00 00 00 	cmp    DWORD PTR [rsp+0xb0],esi
  40a073:	0f 8d cc 00 00 00    	jge    40a145 <compact_b128_s1+0xf85>
  40a079:	48 89 de             	mov    rsi,rbx
  40a07c:	4c 29 fe             	sub    rsi,r15
  40a07f:	48 03 b4 24 c8 00 00 	add    rsi,QWORD PTR [rsp+0xc8]
  40a086:	00 
  40a087:	4d 8d 0c 37          	lea    r9,[r15+rsi*1]
  40a08b:	4c 89 fa             	mov    rdx,r15
  40a08e:	48 29 da             	sub    rdx,rbx
  40a091:	4b 8d 0c 0f          	lea    rcx,[r15+r9*1]
  40a095:	4c 8d 1c 0a          	lea    r11,[rdx+rcx*1]
  40a099:	48 8b 84 24 80 00 00 	mov    rax,QWORD PTR [rsp+0x80]
  40a0a0:	00 
  40a0a1:	4c 01 f9             	add    rcx,r15
  40a0a4:	48 01 d6             	add    rsi,rdx
  40a0a7:	49 01 d1             	add    r9,rdx
  40a0aa:	48 01 d1             	add    rcx,rdx
  40a0ad:	48 8b 94 24 88 00 00 	mov    rdx,QWORD PTR [rsp+0x88]
  40a0b4:	00 
  40a0b5:	4c 01 d0             	add    rax,r10
  40a0b8:	48 c1 e6 02          	shl    rsi,0x2
  40a0bc:	49 c1 e1 02          	shl    r9,0x2
  40a0c0:	49 c1 e3 02          	shl    r11,0x2
  40a0c4:	48 c1 e1 02          	shl    rcx,0x2
  40a0c8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  40a0cf:	00 
  40a0d0:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  40a0d4:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  40a0d9:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40a0de:	48 83 c2 40          	add    rdx,0x40
  40a0e2:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  40a0e7:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40a0ec:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  40a0f2:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  40a0f7:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  40a0fc:	c4 e2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [rsi+rax*1]
  40a102:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  40a107:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  40a10c:	c4 c2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [r9+rax*1]
  40a112:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  40a117:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  40a11c:	c4 c2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [r11+rax*1]
  40a122:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  40a127:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  40a12c:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  40a132:	48 83 c0 04          	add    rax,0x4
  40a136:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  40a13b:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  40a140:	49 39 c2             	cmp    r10,rax
  40a143:	75 8b                	jne    40a0d0 <compact_b128_s1+0xf10>
  40a145:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  40a14c:	00 
  40a14d:	c5 7c 11 37          	vmovups YMMWORD PTR [rdi],ymm14
  40a151:	c5 7c 11 6f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm13
  40a156:	48 03 9c 24 d8 00 00 	add    rbx,QWORD PTR [rsp+0xd8]
  40a15d:	00 
  40a15e:	c4 41 7c 11 20       	vmovups YMMWORD PTR [r8],ymm12
  40a163:	c4 41 7c 11 58 20    	vmovups YMMWORD PTR [r8+0x20],ymm11
  40a169:	4c 03 94 24 d0 00 00 	add    r10,QWORD PTR [rsp+0xd0]
  40a170:	00 
  40a171:	c4 21 7c 11 14 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm10
  40a177:	c4 21 7c 11 4c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm9
  40a17e:	c4 01 7c 11 04 e8    	vmovups YMMWORD PTR [r8+r13*8],ymm8
  40a184:	c4 81 7c 11 7c e8 20 	vmovups YMMWORD PTR [r8+r13*8+0x20],ymm7
  40a18b:	c4 a1 7c 11 34 37    	vmovups YMMWORD PTR [rdi+r14*1],ymm6
  40a191:	c4 a1 7c 11 6c 37 20 	vmovups YMMWORD PTR [rdi+r14*1+0x20],ymm5
  40a198:	c4 81 7c 11 24 30    	vmovups YMMWORD PTR [r8+r14*1],ymm4
  40a19e:	c4 81 7c 11 5c 30 20 	vmovups YMMWORD PTR [r8+r14*1+0x20],ymm3
  40a1a5:	48 01 c7             	add    rdi,rax
  40a1a8:	49 01 c0             	add    r8,rax
  40a1ab:	ff 8c 24 c0 00 00 00 	dec    DWORD PTR [rsp+0xc0]
  40a1b2:	0f 85 65 fe ff ff    	jne    40a01d <compact_b128_s1+0xe5d>
  40a1b8:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
  40a1bc:	48 83 6c 24 78 80    	sub    QWORD PTR [rsp+0x78],0xffffffffffffff80
  40a1c2:	48 81 84 24 88 00 00 	add    QWORD PTR [rsp+0x88],0x2000
  40a1c9:	00 00 20 00 00 
  40a1ce:	89 84 24 b0 00 00 00 	mov    DWORD PTR [rsp+0xb0],eax
  40a1d5:	39 84 24 c4 00 00 00 	cmp    DWORD PTR [rsp+0xc4],eax
  40a1dc:	0f 8f cf fd ff ff    	jg     409fb1 <compact_b128_s1+0xdf1>
  40a1e2:	48 8b 44 24 e8       	mov    rax,QWORD PTR [rsp-0x18]
  40a1e7:	48 03 84 24 90 00 00 	add    rax,QWORD PTR [rsp+0x90]
  40a1ee:	00 
  40a1ef:	48 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rax
  40a1f6:	00 
  40a1f7:	48 8b 44 24 a8       	mov    rax,QWORD PTR [rsp-0x58]
  40a1fc:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  40a201:	8b 84 24 c0 00 00 00 	mov    eax,DWORD PTR [rsp+0xc0]
  40a208:	8b bc 24 c4 00 00 00 	mov    edi,DWORD PTR [rsp+0xc4]
  40a20f:	8d 98 80 00 00 00    	lea    ebx,[rax+0x80]
  40a215:	39 df                	cmp    edi,ebx
  40a217:	89 5c 24 60          	mov    DWORD PTR [rsp+0x60],ebx
  40a21b:	0f 4e df             	cmovle ebx,edi
  40a21e:	f7 d0                	not    eax
  40a220:	01 d8                	add    eax,ebx
  40a222:	89 9c 24 b0 00 00 00 	mov    DWORD PTR [rsp+0xb0],ebx
  40a229:	48 8b 5c 24 78       	mov    rbx,QWORD PTR [rsp+0x78]
  40a22e:	c7 84 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],0x4
  40a235:	04 00 00 00 
  40a239:	48 8d 14 03          	lea    rdx,[rbx+rax*1]
  40a23d:	48 f7 d0             	not    rax
  40a240:	48 8b 9c 24 98 00 00 	mov    rbx,QWORD PTR [rsp+0x98]
  40a247:	00 
  40a248:	48 c1 e0 02          	shl    rax,0x2
  40a24c:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
  40a253:	00 
  40a254:	4c 8d 14 93          	lea    r10,[rbx+rdx*4]
  40a258:	4c 8b 84 24 a0 00 00 	mov    r8,QWORD PTR [rsp+0xa0]
  40a25f:	00 
  40a260:	48 8b 5c 24 40       	mov    rbx,QWORD PTR [rsp+0x40]
  40a265:	48 8b bc 24 a8 00 00 	mov    rdi,QWORD PTR [rsp+0xa8]
  40a26c:	00 
  40a26d:	8b b4 24 b0 00 00 00 	mov    esi,DWORD PTR [rsp+0xb0]
  40a274:	c5 7c 10 37          	vmovups ymm14,YMMWORD PTR [rdi]
  40a278:	c5 7c 10 6f 20       	vmovups ymm13,YMMWORD PTR [rdi+0x20]
  40a27d:	c4 41 7c 10 20       	vmovups ymm12,YMMWORD PTR [r8]
  40a282:	c4 41 7c 10 58 20    	vmovups ymm11,YMMWORD PTR [r8+0x20]
  40a288:	c4 21 7c 10 14 ef    	vmovups ymm10,YMMWORD PTR [rdi+r13*8]
  40a28e:	c4 21 7c 10 4c ef 20 	vmovups ymm9,YMMWORD PTR [rdi+r13*8+0x20]
  40a295:	c4 01 7c 10 04 e8    	vmovups ymm8,YMMWORD PTR [r8+r13*8]
  40a29b:	c4 81 7c 10 7c e8 20 	vmovups ymm7,YMMWORD PTR [r8+r13*8+0x20]
  40a2a2:	c4 a1 7c 10 34 37    	vmovups ymm6,YMMWORD PTR [rdi+r14*1]
  40a2a8:	c4 a1 7c 10 6c 37 20 	vmovups ymm5,YMMWORD PTR [rdi+r14*1+0x20]
  40a2af:	c4 81 7c 10 24 30    	vmovups ymm4,YMMWORD PTR [r8+r14*1]
  40a2b5:	c4 81 7c 10 5c 30 20 	vmovups ymm3,YMMWORD PTR [r8+r14*1+0x20]
  40a2bc:	39 b4 24 c0 00 00 00 	cmp    DWORD PTR [rsp+0xc0],esi
  40a2c3:	0f 8d cc 00 00 00    	jge    40a395 <compact_b128_s1+0x11d5>
  40a2c9:	48 89 de             	mov    rsi,rbx
  40a2cc:	4c 29 fe             	sub    rsi,r15
  40a2cf:	48 03 b4 24 c8 00 00 	add    rsi,QWORD PTR [rsp+0xc8]
  40a2d6:	00 
  40a2d7:	4d 8d 0c 37          	lea    r9,[r15+rsi*1]
  40a2db:	4c 89 fa             	mov    rdx,r15
  40a2de:	48 29 da             	sub    rdx,rbx
  40a2e1:	4b 8d 0c 0f          	lea    rcx,[r15+r9*1]
  40a2e5:	4c 8d 1c 0a          	lea    r11,[rdx+rcx*1]
  40a2e9:	48 8b 84 24 80 00 00 	mov    rax,QWORD PTR [rsp+0x80]
  40a2f0:	00 
  40a2f1:	4c 01 f9             	add    rcx,r15
  40a2f4:	48 01 d6             	add    rsi,rdx
  40a2f7:	49 01 d1             	add    r9,rdx
  40a2fa:	48 01 d1             	add    rcx,rdx
  40a2fd:	48 8b 94 24 88 00 00 	mov    rdx,QWORD PTR [rsp+0x88]
  40a304:	00 
  40a305:	4c 01 d0             	add    rax,r10
  40a308:	48 c1 e6 02          	shl    rsi,0x2
  40a30c:	49 c1 e1 02          	shl    r9,0x2
  40a310:	49 c1 e3 02          	shl    r11,0x2
  40a314:	48 c1 e1 02          	shl    rcx,0x2
  40a318:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  40a31f:	00 
  40a320:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  40a324:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  40a329:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40a32e:	48 83 c2 40          	add    rdx,0x40
  40a332:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  40a337:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40a33c:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  40a342:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  40a347:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  40a34c:	c4 e2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [rsi+rax*1]
  40a352:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  40a357:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  40a35c:	c4 c2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [r9+rax*1]
  40a362:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  40a367:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  40a36c:	c4 c2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [r11+rax*1]
  40a372:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  40a377:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  40a37c:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  40a382:	48 83 c0 04          	add    rax,0x4
  40a386:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  40a38b:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  40a390:	49 39 c2             	cmp    r10,rax
  40a393:	75 8b                	jne    40a320 <compact_b128_s1+0x1160>
  40a395:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  40a39c:	00 
  40a39d:	c5 7c 11 37          	vmovups YMMWORD PTR [rdi],ymm14
  40a3a1:	c5 7c 11 6f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm13
  40a3a6:	48 03 9c 24 d8 00 00 	add    rbx,QWORD PTR [rsp+0xd8]
  40a3ad:	00 
  40a3ae:	c4 41 7c 11 20       	vmovups YMMWORD PTR [r8],ymm12
  40a3b3:	c4 41 7c 11 58 20    	vmovups YMMWORD PTR [r8+0x20],ymm11
  40a3b9:	4c 03 94 24 d0 00 00 	add    r10,QWORD PTR [rsp+0xd0]
  40a3c0:	00 
  40a3c1:	c4 21 7c 11 14 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm10
  40a3c7:	c4 21 7c 11 4c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm9
  40a3ce:	c4 01 7c 11 04 e8    	vmovups YMMWORD PTR [r8+r13*8],ymm8
  40a3d4:	c4 81 7c 11 7c e8 20 	vmovups YMMWORD PTR [r8+r13*8+0x20],ymm7
  40a3db:	c4 a1 7c 11 34 37    	vmovups YMMWORD PTR [rdi+r14*1],ymm6
  40a3e1:	c4 a1 7c 11 6c 37 20 	vmovups YMMWORD PTR [rdi+r14*1+0x20],ymm5
  40a3e8:	c4 81 7c 11 24 30    	vmovups YMMWORD PTR [r8+r14*1],ymm4
  40a3ee:	c4 81 7c 11 5c 30 20 	vmovups YMMWORD PTR [r8+r14*1+0x20],ymm3
  40a3f5:	48 01 c7             	add    rdi,rax
  40a3f8:	49 01 c0             	add    r8,rax
  40a3fb:	ff 8c 24 b8 00 00 00 	dec    DWORD PTR [rsp+0xb8]
  40a402:	0f 85 65 fe ff ff    	jne    40a26d <compact_b128_s1+0x10ad>
  40a408:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
  40a40c:	48 83 6c 24 78 80    	sub    QWORD PTR [rsp+0x78],0xffffffffffffff80
  40a412:	48 81 84 24 88 00 00 	add    QWORD PTR [rsp+0x88],0x2000
  40a419:	00 00 20 00 00 
  40a41e:	89 84 24 c0 00 00 00 	mov    DWORD PTR [rsp+0xc0],eax
  40a425:	39 84 24 c4 00 00 00 	cmp    DWORD PTR [rsp+0xc4],eax
  40a42c:	0f 8f cf fd ff ff    	jg     40a201 <compact_b128_s1+0x1041>
  40a432:	48 8b 44 24 f8       	mov    rax,QWORD PTR [rsp-0x8]
  40a437:	48 03 84 24 90 00 00 	add    rax,QWORD PTR [rsp+0x90]
  40a43e:	00 
  40a43f:	48 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rax
  40a446:	00 
  40a447:	48 8b 44 24 40       	mov    rax,QWORD PTR [rsp+0x40]
  40a44c:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  40a451:	8b 84 24 b8 00 00 00 	mov    eax,DWORD PTR [rsp+0xb8]
  40a458:	8b bc 24 c4 00 00 00 	mov    edi,DWORD PTR [rsp+0xc4]
  40a45f:	8d 98 80 00 00 00    	lea    ebx,[rax+0x80]
  40a465:	39 df                	cmp    edi,ebx
  40a467:	89 5c 24 60          	mov    DWORD PTR [rsp+0x60],ebx
  40a46b:	0f 4e df             	cmovle ebx,edi
  40a46e:	f7 d0                	not    eax
  40a470:	01 d8                	add    eax,ebx
  40a472:	89 9c 24 b0 00 00 00 	mov    DWORD PTR [rsp+0xb0],ebx
  40a479:	48 8b 5c 24 78       	mov    rbx,QWORD PTR [rsp+0x78]
  40a47e:	c7 84 24 c0 00 00 00 	mov    DWORD PTR [rsp+0xc0],0x4
  40a485:	04 00 00 00 
  40a489:	48 8d 14 03          	lea    rdx,[rbx+rax*1]
  40a48d:	48 f7 d0             	not    rax
  40a490:	48 8b 9c 24 98 00 00 	mov    rbx,QWORD PTR [rsp+0x98]
  40a497:	00 
  40a498:	48 c1 e0 02          	shl    rax,0x2
  40a49c:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
  40a4a3:	00 
  40a4a4:	4c 8d 14 93          	lea    r10,[rbx+rdx*4]
  40a4a8:	4c 8b 84 24 a0 00 00 	mov    r8,QWORD PTR [rsp+0xa0]
  40a4af:	00 
  40a4b0:	48 8b 5c 24 38       	mov    rbx,QWORD PTR [rsp+0x38]
  40a4b5:	48 8b bc 24 a8 00 00 	mov    rdi,QWORD PTR [rsp+0xa8]
  40a4bc:	00 
  40a4bd:	8b 8c 24 b0 00 00 00 	mov    ecx,DWORD PTR [rsp+0xb0]
  40a4c4:	c5 7c 10 37          	vmovups ymm14,YMMWORD PTR [rdi]
  40a4c8:	c5 7c 10 6f 20       	vmovups ymm13,YMMWORD PTR [rdi+0x20]
  40a4cd:	c4 41 7c 10 20       	vmovups ymm12,YMMWORD PTR [r8]
  40a4d2:	c4 41 7c 10 58 20    	vmovups ymm11,YMMWORD PTR [r8+0x20]
  40a4d8:	c4 21 7c 10 14 ef    	vmovups ymm10,YMMWORD PTR [rdi+r13*8]
  40a4de:	c4 21 7c 10 4c ef 20 	vmovups ymm9,YMMWORD PTR [rdi+r13*8+0x20]
  40a4e5:	c4 01 7c 10 04 e8    	vmovups ymm8,YMMWORD PTR [r8+r13*8]
  40a4eb:	c4 81 7c 10 7c e8 20 	vmovups ymm7,YMMWORD PTR [r8+r13*8+0x20]
  40a4f2:	c4 a1 7c 10 34 37    	vmovups ymm6,YMMWORD PTR [rdi+r14*1]
  40a4f8:	c4 a1 7c 10 6c 37 20 	vmovups ymm5,YMMWORD PTR [rdi+r14*1+0x20]
  40a4ff:	c4 81 7c 10 24 30    	vmovups ymm4,YMMWORD PTR [r8+r14*1]
  40a505:	c4 81 7c 10 5c 30 20 	vmovups ymm3,YMMWORD PTR [r8+r14*1+0x20]
  40a50c:	39 8c 24 b8 00 00 00 	cmp    DWORD PTR [rsp+0xb8],ecx
  40a513:	0f 8d cc 00 00 00    	jge    40a5e5 <compact_b128_s1+0x1425>
  40a519:	48 89 de             	mov    rsi,rbx
  40a51c:	4c 29 fe             	sub    rsi,r15
  40a51f:	48 03 b4 24 c8 00 00 	add    rsi,QWORD PTR [rsp+0xc8]
  40a526:	00 
  40a527:	4d 8d 0c 37          	lea    r9,[r15+rsi*1]
  40a52b:	4c 89 fa             	mov    rdx,r15
  40a52e:	48 29 da             	sub    rdx,rbx
  40a531:	4b 8d 0c 0f          	lea    rcx,[r15+r9*1]
  40a535:	4c 8d 1c 0a          	lea    r11,[rdx+rcx*1]
  40a539:	48 8b 84 24 80 00 00 	mov    rax,QWORD PTR [rsp+0x80]
  40a540:	00 
  40a541:	4c 01 f9             	add    rcx,r15
  40a544:	48 01 d6             	add    rsi,rdx
  40a547:	49 01 d1             	add    r9,rdx
  40a54a:	48 01 d1             	add    rcx,rdx
  40a54d:	48 8b 94 24 88 00 00 	mov    rdx,QWORD PTR [rsp+0x88]
  40a554:	00 
  40a555:	4c 01 d0             	add    rax,r10
  40a558:	48 c1 e6 02          	shl    rsi,0x2
  40a55c:	49 c1 e1 02          	shl    r9,0x2
  40a560:	49 c1 e3 02          	shl    r11,0x2
  40a564:	48 c1 e1 02          	shl    rcx,0x2
  40a568:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  40a56f:	00 
  40a570:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  40a574:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  40a579:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40a57e:	48 83 c2 40          	add    rdx,0x40
  40a582:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  40a587:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40a58c:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  40a592:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  40a597:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  40a59c:	c4 e2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [rsi+rax*1]
  40a5a2:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  40a5a7:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  40a5ac:	c4 c2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [r9+rax*1]
  40a5b2:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  40a5b7:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  40a5bc:	c4 c2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [r11+rax*1]
  40a5c2:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  40a5c7:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  40a5cc:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  40a5d2:	48 83 c0 04          	add    rax,0x4
  40a5d6:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  40a5db:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  40a5e0:	49 39 c2             	cmp    r10,rax
  40a5e3:	75 8b                	jne    40a570 <compact_b128_s1+0x13b0>
  40a5e5:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  40a5ec:	00 
  40a5ed:	c5 7c 11 37          	vmovups YMMWORD PTR [rdi],ymm14
  40a5f1:	c5 7c 11 6f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm13
  40a5f6:	48 03 9c 24 d8 00 00 	add    rbx,QWORD PTR [rsp+0xd8]
  40a5fd:	00 
  40a5fe:	c4 41 7c 11 20       	vmovups YMMWORD PTR [r8],ymm12
  40a603:	c4 41 7c 11 58 20    	vmovups YMMWORD PTR [r8+0x20],ymm11
  40a609:	4c 03 94 24 d0 00 00 	add    r10,QWORD PTR [rsp+0xd0]
  40a610:	00 
  40a611:	c4 21 7c 11 14 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm10
  40a617:	c4 21 7c 11 4c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm9
  40a61e:	c4 01 7c 11 04 e8    	vmovups YMMWORD PTR [r8+r13*8],ymm8
  40a624:	c4 81 7c 11 7c e8 20 	vmovups YMMWORD PTR [r8+r13*8+0x20],ymm7
  40a62b:	c4 a1 7c 11 34 37    	vmovups YMMWORD PTR [rdi+r14*1],ymm6
  40a631:	c4 a1 7c 11 6c 37 20 	vmovups YMMWORD PTR [rdi+r14*1+0x20],ymm5
  40a638:	c4 81 7c 11 24 30    	vmovups YMMWORD PTR [r8+r14*1],ymm4
  40a63e:	c4 81 7c 11 5c 30 20 	vmovups YMMWORD PTR [r8+r14*1+0x20],ymm3
  40a645:	48 01 c7             	add    rdi,rax
  40a648:	49 01 c0             	add    r8,rax
  40a64b:	ff 8c 24 c0 00 00 00 	dec    DWORD PTR [rsp+0xc0]
  40a652:	0f 85 65 fe ff ff    	jne    40a4bd <compact_b128_s1+0x12fd>
  40a658:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
  40a65c:	48 83 6c 24 78 80    	sub    QWORD PTR [rsp+0x78],0xffffffffffffff80
  40a662:	48 81 84 24 88 00 00 	add    QWORD PTR [rsp+0x88],0x2000
  40a669:	00 00 20 00 00 
  40a66e:	89 84 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],eax
  40a675:	39 84 24 c4 00 00 00 	cmp    DWORD PTR [rsp+0xc4],eax
  40a67c:	0f 8f cf fd ff ff    	jg     40a451 <compact_b128_s1+0x1291>
  40a682:	48 8b 44 24 f0       	mov    rax,QWORD PTR [rsp-0x10]
  40a687:	48 03 84 24 90 00 00 	add    rax,QWORD PTR [rsp+0x90]
  40a68e:	00 
  40a68f:	48 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rax
  40a696:	00 
  40a697:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
  40a69c:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  40a6a1:	8b 84 24 c0 00 00 00 	mov    eax,DWORD PTR [rsp+0xc0]
  40a6a8:	8b bc 24 c4 00 00 00 	mov    edi,DWORD PTR [rsp+0xc4]
  40a6af:	8d 98 80 00 00 00    	lea    ebx,[rax+0x80]
  40a6b5:	39 df                	cmp    edi,ebx
  40a6b7:	89 5c 24 60          	mov    DWORD PTR [rsp+0x60],ebx
  40a6bb:	0f 4e df             	cmovle ebx,edi
  40a6be:	f7 d0                	not    eax
  40a6c0:	01 d8                	add    eax,ebx
  40a6c2:	89 9c 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],ebx
  40a6c9:	48 8b 5c 24 78       	mov    rbx,QWORD PTR [rsp+0x78]
  40a6ce:	c7 84 24 b0 00 00 00 	mov    DWORD PTR [rsp+0xb0],0x4
  40a6d5:	04 00 00 00 
  40a6d9:	48 8d 14 03          	lea    rdx,[rbx+rax*1]
  40a6dd:	48 f7 d0             	not    rax
  40a6e0:	48 8b 9c 24 98 00 00 	mov    rbx,QWORD PTR [rsp+0x98]
  40a6e7:	00 
  40a6e8:	48 c1 e0 02          	shl    rax,0x2
  40a6ec:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
  40a6f3:	00 
  40a6f4:	4c 8d 14 93          	lea    r10,[rbx+rdx*4]
  40a6f8:	4c 8b 84 24 a0 00 00 	mov    r8,QWORD PTR [rsp+0xa0]
  40a6ff:	00 
  40a700:	48 8b 5c 24 10       	mov    rbx,QWORD PTR [rsp+0x10]
  40a705:	48 8b bc 24 a8 00 00 	mov    rdi,QWORD PTR [rsp+0xa8]
  40a70c:	00 
  40a70d:	8b b4 24 b8 00 00 00 	mov    esi,DWORD PTR [rsp+0xb8]
  40a714:	c5 7c 10 37          	vmovups ymm14,YMMWORD PTR [rdi]
  40a718:	c5 7c 10 6f 20       	vmovups ymm13,YMMWORD PTR [rdi+0x20]
  40a71d:	c4 41 7c 10 20       	vmovups ymm12,YMMWORD PTR [r8]
  40a722:	c4 41 7c 10 58 20    	vmovups ymm11,YMMWORD PTR [r8+0x20]
  40a728:	c4 21 7c 10 14 ef    	vmovups ymm10,YMMWORD PTR [rdi+r13*8]
  40a72e:	c4 21 7c 10 4c ef 20 	vmovups ymm9,YMMWORD PTR [rdi+r13*8+0x20]
  40a735:	c4 01 7c 10 04 e8    	vmovups ymm8,YMMWORD PTR [r8+r13*8]
  40a73b:	c4 81 7c 10 7c e8 20 	vmovups ymm7,YMMWORD PTR [r8+r13*8+0x20]
  40a742:	c4 a1 7c 10 34 37    	vmovups ymm6,YMMWORD PTR [rdi+r14*1]
  40a748:	c4 a1 7c 10 6c 37 20 	vmovups ymm5,YMMWORD PTR [rdi+r14*1+0x20]
  40a74f:	c4 81 7c 10 24 30    	vmovups ymm4,YMMWORD PTR [r8+r14*1]
  40a755:	c4 81 7c 10 5c 30 20 	vmovups ymm3,YMMWORD PTR [r8+r14*1+0x20]
  40a75c:	39 b4 24 c0 00 00 00 	cmp    DWORD PTR [rsp+0xc0],esi
  40a763:	0f 8d cc 00 00 00    	jge    40a835 <compact_b128_s1+0x1675>
  40a769:	48 89 de             	mov    rsi,rbx
  40a76c:	4c 29 fe             	sub    rsi,r15
  40a76f:	48 03 b4 24 c8 00 00 	add    rsi,QWORD PTR [rsp+0xc8]
  40a776:	00 
  40a777:	4d 8d 0c 37          	lea    r9,[r15+rsi*1]
  40a77b:	4c 89 fa             	mov    rdx,r15
  40a77e:	48 29 da             	sub    rdx,rbx
  40a781:	4b 8d 0c 0f          	lea    rcx,[r15+r9*1]
  40a785:	4c 8d 1c 0a          	lea    r11,[rdx+rcx*1]
  40a789:	48 8b 84 24 80 00 00 	mov    rax,QWORD PTR [rsp+0x80]
  40a790:	00 
  40a791:	4c 01 f9             	add    rcx,r15
  40a794:	48 01 d6             	add    rsi,rdx
  40a797:	49 01 d1             	add    r9,rdx
  40a79a:	48 01 d1             	add    rcx,rdx
  40a79d:	48 8b 94 24 88 00 00 	mov    rdx,QWORD PTR [rsp+0x88]
  40a7a4:	00 
  40a7a5:	4c 01 d0             	add    rax,r10
  40a7a8:	48 c1 e6 02          	shl    rsi,0x2
  40a7ac:	49 c1 e1 02          	shl    r9,0x2
  40a7b0:	49 c1 e3 02          	shl    r11,0x2
  40a7b4:	48 c1 e1 02          	shl    rcx,0x2
  40a7b8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  40a7bf:	00 
  40a7c0:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  40a7c4:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  40a7c9:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40a7ce:	48 83 c2 40          	add    rdx,0x40
  40a7d2:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  40a7d7:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40a7dc:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  40a7e2:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  40a7e7:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  40a7ec:	c4 e2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [rsi+rax*1]
  40a7f2:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  40a7f7:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  40a7fc:	c4 c2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [r9+rax*1]
  40a802:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  40a807:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  40a80c:	c4 c2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [r11+rax*1]
  40a812:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  40a817:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  40a81c:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  40a822:	48 83 c0 04          	add    rax,0x4
  40a826:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  40a82b:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  40a830:	49 39 c2             	cmp    r10,rax
  40a833:	75 8b                	jne    40a7c0 <compact_b128_s1+0x1600>
  40a835:	48 8b 84 24 e0 00 00 	mov    rax,QWORD PTR [rsp+0xe0]
  40a83c:	00 
  40a83d:	c5 7c 11 37          	vmovups YMMWORD PTR [rdi],ymm14
  40a841:	c5 7c 11 6f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm13
  40a846:	48 03 9c 24 d8 00 00 	add    rbx,QWORD PTR [rsp+0xd8]
  40a84d:	00 
  40a84e:	c4 41 7c 11 20       	vmovups YMMWORD PTR [r8],ymm12
  40a853:	c4 41 7c 11 58 20    	vmovups YMMWORD PTR [r8+0x20],ymm11
  40a859:	4c 03 94 24 d0 00 00 	add    r10,QWORD PTR [rsp+0xd0]
  40a860:	00 
  40a861:	c4 21 7c 11 14 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm10
  40a867:	c4 21 7c 11 4c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm9
  40a86e:	c4 01 7c 11 04 e8    	vmovups YMMWORD PTR [r8+r13*8],ymm8
  40a874:	c4 81 7c 11 7c e8 20 	vmovups YMMWORD PTR [r8+r13*8+0x20],ymm7
  40a87b:	c4 a1 7c 11 34 37    	vmovups YMMWORD PTR [rdi+r14*1],ymm6
  40a881:	c4 a1 7c 11 6c 37 20 	vmovups YMMWORD PTR [rdi+r14*1+0x20],ymm5
  40a888:	c4 81 7c 11 24 30    	vmovups YMMWORD PTR [r8+r14*1],ymm4
  40a88e:	c4 81 7c 11 5c 30 20 	vmovups YMMWORD PTR [r8+r14*1+0x20],ymm3
  40a895:	48 01 c7             	add    rdi,rax
  40a898:	49 01 c0             	add    r8,rax
  40a89b:	ff 8c 24 b0 00 00 00 	dec    DWORD PTR [rsp+0xb0]
  40a8a2:	0f 85 65 fe ff ff    	jne    40a70d <compact_b128_s1+0x154d>
  40a8a8:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
  40a8ac:	48 83 6c 24 78 80    	sub    QWORD PTR [rsp+0x78],0xffffffffffffff80
  40a8b2:	48 81 84 24 88 00 00 	add    QWORD PTR [rsp+0x88],0x2000
  40a8b9:	00 00 20 00 00 
  40a8be:	89 84 24 c0 00 00 00 	mov    DWORD PTR [rsp+0xc0],eax
  40a8c5:	39 84 24 c4 00 00 00 	cmp    DWORD PTR [rsp+0xc4],eax
  40a8cc:	0f 8f cf fd ff ff    	jg     40a6a1 <compact_b128_s1+0x14e1>
  40a8d2:	48 83 84 24 a8 00 00 	add    QWORD PTR [rsp+0xa8],0x40
  40a8d9:	00 40 
  40a8db:	48 8b 7c 24 90       	mov    rdi,QWORD PTR [rsp-0x70]
  40a8e0:	48 83 84 24 a0 00 00 	add    QWORD PTR [rsp+0xa0],0x40
  40a8e7:	00 40 
  40a8e9:	48 01 bc 24 90 00 00 	add    QWORD PTR [rsp+0x90],rdi
  40a8f0:	00 
  40a8f1:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  40a8f8:	00 
  40a8f9:	48 3b 44 24 98       	cmp    rax,QWORD PTR [rsp-0x68]
  40a8fe:	0f 85 d7 ea ff ff    	jne    4093db <compact_b128_s1+0x21b>
  40a904:	c5 f8 77             	vzeroupper 
  40a907:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  40a90b:	5b                   	pop    rbx
  40a90c:	41 5c                	pop    r12
  40a90e:	41 5d                	pop    r13
  40a910:	41 5e                	pop    r14
  40a912:	41 5f                	pop    r15
  40a914:	5d                   	pop    rbp
  40a915:	c3                   	ret    
  40a916:	c5 e0 57 db          	vxorps xmm3,xmm3,xmm3
  40a91a:	31 c9                	xor    ecx,ecx
  40a91c:	c5 fc 28 e3          	vmovaps ymm4,ymm3
  40a920:	c5 fc 28 eb          	vmovaps ymm5,ymm3
  40a924:	c5 fc 28 f3          	vmovaps ymm6,ymm3
  40a928:	c5 fc 28 fb          	vmovaps ymm7,ymm3
  40a92c:	c5 7c 28 c3          	vmovaps ymm8,ymm3
  40a930:	c5 7c 28 cb          	vmovaps ymm9,ymm3
  40a934:	c5 7c 28 d3          	vmovaps ymm10,ymm3
  40a938:	c5 7c 28 db          	vmovaps ymm11,ymm3
  40a93c:	c5 7c 28 e3          	vmovaps ymm12,ymm3
  40a940:	c5 7c 28 eb          	vmovaps ymm13,ymm3
  40a944:	c5 7c 28 f3          	vmovaps ymm14,ymm3
  40a948:	e9 5c eb ff ff       	jmp    4094a9 <compact_b128_s1+0x2e9>
  40a94d:	0f 1f 00             	nop    DWORD PTR [rax]

000000000040a950 <compact_b128_s2>:
  40a950:	55                   	push   rbp
  40a951:	48 89 e5             	mov    rbp,rsp
  40a954:	41 57                	push   r15
  40a956:	41 56                	push   r14
  40a958:	41 55                	push   r13
  40a95a:	41 54                	push   r12
  40a95c:	53                   	push   rbx
  40a95d:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  40a961:	48 81 ec 08 01 00 00 	sub    rsp,0x108
  40a968:	48 89 bc 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rdi
  40a96f:	00 
  40a970:	48 89 b4 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rsi
  40a977:	00 
  40a978:	89 8c 24 e4 00 00 00 	mov    DWORD PTR [rsp+0xe4],ecx
  40a97f:	45 85 c0             	test   r8d,r8d
  40a982:	0f 8e 55 17 00 00    	jle    40c0dd <compact_b128_s2+0x178d>
  40a988:	48 63 d9             	movsxd rbx,ecx
  40a98b:	4d 63 e0             	movsxd r12,r8d
  40a98e:	4a 8d 04 a2          	lea    rax,[rdx+r12*4]
  40a992:	49 89 d7             	mov    r15,rdx
  40a995:	48 89 94 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],rdx
  40a99c:	00 
  40a99d:	48 8d 14 dd 00 00 00 	lea    rdx,[rbx*8+0x0]
  40a9a4:	00 
  40a9a5:	48 89 84 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],rax
  40a9ac:	00 
  40a9ad:	48 8d 04 1a          	lea    rax,[rdx+rbx*1]
  40a9b1:	48 c1 e0 06          	shl    rax,0x6
  40a9b5:	48 89 44 24 a0       	mov    QWORD PTR [rsp-0x60],rax
  40a9ba:	41 8d 40 ff          	lea    eax,[r8-0x1]
  40a9be:	c1 e8 04             	shr    eax,0x4
  40a9c1:	48 c1 e0 06          	shl    rax,0x6
  40a9c5:	49 8d 44 07 40       	lea    rax,[r15+rax*1+0x40]
  40a9ca:	48 89 44 24 f0       	mov    QWORD PTR [rsp-0x10],rax
  40a9cf:	43 8d 04 40          	lea    eax,[r8+r8*2]
  40a9d3:	4c 8d 1c 1b          	lea    r11,[rbx+rbx*1]
  40a9d7:	01 c0                	add    eax,eax
  40a9d9:	49 89 fa             	mov    r10,rdi
  40a9dc:	48 98                	cdqe   
  40a9de:	4c 89 df             	mov    rdi,r11
  40a9e1:	48 01 df             	add    rdi,rbx
  40a9e4:	48 c1 e0 02          	shl    rax,0x2
  40a9e8:	48 89 84 24 00 01 00 	mov    QWORD PTR [rsp+0x100],rax
  40a9ef:	00 
  40a9f0:	48 8d 04 bd 00 00 00 	lea    rax,[rdi*4+0x0]
  40a9f7:	00 
  40a9f8:	48 89 84 24 f8 00 00 	mov    QWORD PTR [rsp+0xf8],rax
  40a9ff:	00 
  40aa00:	48 89 d8             	mov    rax,rbx
  40aa03:	49 89 f6             	mov    r14,rsi
  40aa06:	48 c1 e0 06          	shl    rax,0x6
  40aa0a:	4c 01 f0             	add    rax,r14
  40aa0d:	48 89 44 24 c8       	mov    QWORD PTR [rsp-0x38],rax
  40aa12:	48 89 f8             	mov    rax,rdi
  40aa15:	48 c1 e0 04          	shl    rax,0x4
  40aa19:	48 89 84 24 f0 00 00 	mov    QWORD PTR [rsp+0xf0],rax
  40aa20:	00 
  40aa21:	48 89 d8             	mov    rax,rbx
  40aa24:	48 c1 e0 07          	shl    rax,0x7
  40aa28:	48 63 4d 10          	movsxd rcx,DWORD PTR [rbp+0x10]
  40aa2c:	4c 01 f0             	add    rax,r14
  40aa2f:	48 89 44 24 a8       	mov    QWORD PTR [rsp-0x58],rax
  40aa34:	48 89 d8             	mov    rax,rbx
  40aa37:	48 0f af c1          	imul   rax,rcx
  40aa3b:	4c 8d 0c 9d 00 00 00 	lea    r9,[rbx*4+0x0]
  40aa42:	00 
  40aa43:	4d 01 ca             	add    r10,r9
  40aa46:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
  40aa4b:	48 89 f8             	mov    rax,rdi
  40aa4e:	48 c1 e0 06          	shl    rax,0x6
  40aa52:	4c 01 f0             	add    rax,r14
  40aa55:	48 89 44 24 e0       	mov    QWORD PTR [rsp-0x20],rax
  40aa5a:	48 8d 41 02          	lea    rax,[rcx+0x2]
  40aa5e:	48 0f af c3          	imul   rax,rbx
  40aa62:	4c 89 54 24 18       	mov    QWORD PTR [rsp+0x18],r10
  40aa67:	4d 01 ca             	add    r10,r9
  40aa6a:	4c 89 54 24 10       	mov    QWORD PTR [rsp+0x10],r10
  40aa6f:	48 89 44 24 60       	mov    QWORD PTR [rsp+0x60],rax
  40aa74:	49 89 c2             	mov    r10,rax
  40aa77:	48 89 d8             	mov    rax,rbx
  40aa7a:	48 f7 d8             	neg    rax
  40aa7d:	4c 8d 04 00          	lea    r8,[rax+rax*1]
  40aa81:	48 8d 41 01          	lea    rax,[rcx+0x1]
  40aa85:	48 0f af c3          	imul   rax,rbx
  40aa89:	48 8d 34 09          	lea    rsi,[rcx+rcx*1]
  40aa8d:	4c 89 9c 24 90 00 00 	mov    QWORD PTR [rsp+0x90],r11
  40aa94:	00 
  40aa95:	48 89 04 24          	mov    QWORD PTR [rsp],rax
  40aa99:	48 89 d8             	mov    rax,rbx
  40aa9c:	48 c1 e0 08          	shl    rax,0x8
  40aaa0:	4c 01 f0             	add    rax,r14
  40aaa3:	48 89 44 24 b0       	mov    QWORD PTR [rsp-0x50],rax
  40aaa8:	4c 89 d0             	mov    rax,r10
  40aaab:	4c 29 d8             	sub    rax,r11
  40aaae:	48 01 f8             	add    rax,rdi
  40aab1:	4c 89 d9             	mov    rcx,r11
  40aab4:	48 89 44 24 48       	mov    QWORD PTR [rsp+0x48],rax
  40aab9:	49 89 c3             	mov    r11,rax
  40aabc:	4c 89 c8             	mov    rax,r9
  40aabf:	48 01 d8             	add    rax,rbx
  40aac2:	48 c1 e0 06          	shl    rax,0x6
  40aac6:	4c 01 f0             	add    rax,r14
  40aac9:	48 89 44 24 c0       	mov    QWORD PTR [rsp-0x40],rax
  40aace:	4c 89 d8             	mov    rax,r11
  40aad1:	48 29 c8             	sub    rax,rcx
  40aad4:	48 01 f8             	add    rax,rdi
  40aad7:	49 89 fb             	mov    r11,rdi
  40aada:	48 89 44 24 40       	mov    QWORD PTR [rsp+0x40],rax
  40aadf:	4c 89 d8             	mov    rax,r11
  40aae2:	48 c1 e0 07          	shl    rax,0x7
  40aae6:	4c 01 f0             	add    rax,r14
  40aae9:	48 89 7c 24 28       	mov    QWORD PTR [rsp+0x28],rdi
  40aaee:	4d 89 e7             	mov    r15,r12
  40aaf1:	48 89 df             	mov    rdi,rbx
  40aaf4:	48 89 44 24 d8       	mov    QWORD PTR [rsp-0x28],rax
  40aaf9:	48 8d 46 02          	lea    rax,[rsi+0x2]
  40aafd:	48 89 5c 24 58       	mov    QWORD PTR [rsp+0x58],rbx
  40ab02:	49 c1 e7 04          	shl    r15,0x4
  40ab06:	48 0f af de          	imul   rbx,rsi
  40ab0a:	48 0f af c7          	imul   rax,rdi
  40ab0e:	4c 89 8c 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],r9
  40ab15:	00 
  40ab16:	48 89 5c 24 d0       	mov    QWORD PTR [rsp-0x30],rbx
  40ab1b:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
  40ab20:	48 8d 46 01          	lea    rax,[rsi+0x1]
  40ab24:	48 0f af c7          	imul   rax,rdi
  40ab28:	4c 01 db             	add    rbx,r11
  40ab2b:	48 89 5c 24 38       	mov    QWORD PTR [rsp+0x38],rbx
  40ab30:	48 89 44 24 b8       	mov    QWORD PTR [rsp-0x48],rax
  40ab35:	48 69 c7 c0 01 00 00 	imul   rax,rdi,0x1c0
  40ab3c:	48 89 fb             	mov    rbx,rdi
  40ab3f:	48 c1 e3 04          	shl    rbx,0x4
  40ab43:	4c 01 f0             	add    rax,r14
  40ab46:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  40ab4b:	48 89 f8             	mov    rax,rdi
  40ab4e:	48 c1 e0 09          	shl    rax,0x9
  40ab52:	4c 01 f0             	add    rax,r14
  40ab55:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  40ab5a:	48 8d 46 04          	lea    rax,[rsi+0x4]
  40ab5e:	48 0f af c7          	imul   rax,rdi
  40ab62:	4c 89 84 24 e8 00 00 	mov    QWORD PTR [rsp+0xe8],r8
  40ab69:	00 
  40ab6a:	4d 89 e5             	mov    r13,r12
  40ab6d:	48 89 44 24 30       	mov    QWORD PTR [rsp+0x30],rax
  40ab72:	48 89 c8             	mov    rax,rcx
  40ab75:	48 c7 84 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],0x0
  40ab7c:	00 00 00 00 00 
  40ab81:	48 89 5c 24 20       	mov    QWORD PTR [rsp+0x20],rbx
  40ab86:	4c 29 c0             	sub    rax,r8
  40ab89:	4c 8d 34 85 00 00 00 	lea    r14,[rax*4+0x0]
  40ab90:	00 
  40ab91:	49 89 d4             	mov    r12,rdx
  40ab94:	8b 84 24 e4 00 00 00 	mov    eax,DWORD PTR [rsp+0xe4]
  40ab9b:	c7 84 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],0x0
  40aba2:	00 00 00 00 
  40aba6:	85 c0                	test   eax,eax
  40aba8:	0f 8e fa 14 00 00    	jle    40c0a8 <compact_b128_s2+0x1758>
  40abae:	4c 89 b4 24 98 00 00 	mov    QWORD PTR [rsp+0x98],r14
  40abb5:	00 
  40abb6:	4c 89 a4 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],r12
  40abbd:	00 
  40abbe:	8b 84 24 b8 00 00 00 	mov    eax,DWORD PTR [rsp+0xb8]
  40abc5:	4c 8b 64 24 20       	mov    r12,QWORD PTR [rsp+0x20]
  40abca:	8d 98 80 00 00 00    	lea    ebx,[rax+0x80]
  40abd0:	8b 84 24 e4 00 00 00 	mov    eax,DWORD PTR [rsp+0xe4]
  40abd7:	89 9c 24 b0 00 00 00 	mov    DWORD PTR [rsp+0xb0],ebx
  40abde:	39 d8                	cmp    eax,ebx
  40abe0:	0f 4e d8             	cmovle ebx,eax
  40abe3:	48 8b 84 24 90 00 00 	mov    rax,QWORD PTR [rsp+0x90]
  40abea:	00 
  40abeb:	c7 84 24 e0 00 00 00 	mov    DWORD PTR [rsp+0xe0],0x4
  40abf2:	04 00 00 00 
  40abf6:	48 89 84 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],rax
  40abfd:	00 
  40abfe:	4c 8b 84 24 c0 00 00 	mov    r8,QWORD PTR [rsp+0xc0]
  40ac05:	00 
  40ac06:	48 8b bc 24 c8 00 00 	mov    rdi,QWORD PTR [rsp+0xc8]
  40ac0d:	00 
  40ac0e:	45 31 f6             	xor    r14d,r14d
  40ac11:	8b 84 24 b8 00 00 00 	mov    eax,DWORD PTR [rsp+0xb8]
  40ac18:	85 c0                	test   eax,eax
  40ac1a:	0f 84 cc 14 00 00    	je     40c0ec <compact_b128_s2+0x179c>
  40ac20:	c5 7c 10 37          	vmovups ymm14,YMMWORD PTR [rdi]
  40ac24:	c5 7c 10 6f 20       	vmovups ymm13,YMMWORD PTR [rdi+0x20]
  40ac29:	c4 41 7c 10 20       	vmovups ymm12,YMMWORD PTR [r8]
  40ac2e:	c4 41 7c 10 58 20    	vmovups ymm11,YMMWORD PTR [r8+0x20]
  40ac34:	c4 21 7c 10 14 ef    	vmovups ymm10,YMMWORD PTR [rdi+r13*8]
  40ac3a:	c4 21 7c 10 4c ef 20 	vmovups ymm9,YMMWORD PTR [rdi+r13*8+0x20]
  40ac41:	c4 01 7c 10 04 e8    	vmovups ymm8,YMMWORD PTR [r8+r13*8]
  40ac47:	c4 81 7c 10 7c e8 20 	vmovups ymm7,YMMWORD PTR [r8+r13*8+0x20]
  40ac4e:	c4 a1 7c 10 34 3f    	vmovups ymm6,YMMWORD PTR [rdi+r15*1]
  40ac54:	c4 a1 7c 10 6c 3f 20 	vmovups ymm5,YMMWORD PTR [rdi+r15*1+0x20]
  40ac5b:	c4 81 7c 10 24 38    	vmovups ymm4,YMMWORD PTR [r8+r15*1]
  40ac61:	c4 81 7c 10 5c 38 20 	vmovups ymm3,YMMWORD PTR [r8+r15*1+0x20]
  40ac68:	89 c1                	mov    ecx,eax
  40ac6a:	39 c3                	cmp    ebx,eax
  40ac6c:	0f 8e e4 00 00 00    	jle    40ad56 <compact_b128_s2+0x406>
  40ac72:	4c 8b 9c 24 d0 00 00 	mov    r11,QWORD PTR [rsp+0xd0]
  40ac79:	00 
  40ac7a:	48 8b b4 24 d8 00 00 	mov    rsi,QWORD PTR [rsp+0xd8]
  40ac81:	00 
  40ac82:	48 63 c1             	movsxd rax,ecx
  40ac85:	4c 8b 94 24 88 00 00 	mov    r10,QWORD PTR [rsp+0x88]
  40ac8c:	00 
  40ac8d:	4c 01 de             	add    rsi,r11
  40ac90:	48 89 c2             	mov    rdx,rax
  40ac93:	4d 29 f3             	sub    r11,r14
  40ac96:	4c 01 f0             	add    rax,r14
  40ac99:	49 89 f1             	mov    r9,rsi
  40ac9c:	48 c1 e2 06          	shl    rdx,0x6
  40aca0:	49 8d 04 82          	lea    rax,[r10+rax*4]
  40aca4:	48 03 b4 24 d8 00 00 	add    rsi,QWORD PTR [rsp+0xd8]
  40acab:	00 
  40acac:	4d 89 da             	mov    r10,r11
  40acaf:	4c 8b 9c 24 d8 00 00 	mov    r11,QWORD PTR [rsp+0xd8]
  40acb6:	00 
  40acb7:	48 03 94 24 a8 00 00 	add    rdx,QWORD PTR [rsp+0xa8]
  40acbe:	00 
  40acbf:	4d 29 f1             	sub    r9,r14
  40acc2:	4c 29 f6             	sub    rsi,r14
  40acc5:	48 03 94 24 80 00 00 	add    rdx,QWORD PTR [rsp+0x80]
  40accc:	00 
  40accd:	49 c1 e2 02          	shl    r10,0x2
  40acd1:	49 c1 e1 02          	shl    r9,0x2
  40acd5:	49 c1 e3 03          	shl    r11,0x3
  40acd9:	48 c1 e6 02          	shl    rsi,0x2
  40acdd:	0f 1f 00             	nop    DWORD PTR [rax]
  40ace0:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  40ace4:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  40ace9:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40acee:	ff c1                	inc    ecx
  40acf0:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  40acf5:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40acfa:	c4 c2 7d 18 14 02    	vbroadcastss ymm2,DWORD PTR [r10+rax*1]
  40ad00:	48 83 c2 40          	add    rdx,0x40
  40ad04:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  40ad09:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  40ad0e:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  40ad14:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  40ad19:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  40ad1e:	c4 c2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [r9+rax*1]
  40ad24:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  40ad29:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  40ad2e:	c4 a2 7d 18 14 18    	vbroadcastss ymm2,DWORD PTR [rax+r11*1]
  40ad34:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  40ad39:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  40ad3e:	c4 e2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [rsi+rax*1]
  40ad44:	48 83 c0 04          	add    rax,0x4
  40ad48:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  40ad4d:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  40ad52:	39 cb                	cmp    ebx,ecx
  40ad54:	7f 8a                	jg     40ace0 <compact_b128_s2+0x390>
  40ad56:	48 8b 84 24 00 01 00 	mov    rax,QWORD PTR [rsp+0x100]
  40ad5d:	00 
  40ad5e:	48 8b 8c 24 f8 00 00 	mov    rcx,QWORD PTR [rsp+0xf8]
  40ad65:	00 
  40ad66:	c5 7c 11 37          	vmovups YMMWORD PTR [rdi],ymm14
  40ad6a:	c5 7c 11 6f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm13
  40ad6f:	48 01 8c 24 d0 00 00 	add    QWORD PTR [rsp+0xd0],rcx
  40ad76:	00 
  40ad77:	c4 41 7c 11 20       	vmovups YMMWORD PTR [r8],ymm12
  40ad7c:	c4 41 7c 11 58 20    	vmovups YMMWORD PTR [r8+0x20],ymm11
  40ad82:	49 01 ce             	add    r14,rcx
  40ad85:	c4 21 7c 11 14 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm10
  40ad8b:	c4 21 7c 11 4c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm9
  40ad92:	c4 01 7c 11 04 e8    	vmovups YMMWORD PTR [r8+r13*8],ymm8
  40ad98:	c4 81 7c 11 7c e8 20 	vmovups YMMWORD PTR [r8+r13*8+0x20],ymm7
  40ad9f:	c4 a1 7c 11 34 3f    	vmovups YMMWORD PTR [rdi+r15*1],ymm6
  40ada5:	c4 a1 7c 11 6c 3f 20 	vmovups YMMWORD PTR [rdi+r15*1+0x20],ymm5
  40adac:	c4 81 7c 11 24 38    	vmovups YMMWORD PTR [r8+r15*1],ymm4
  40adb2:	c4 81 7c 11 5c 38 20 	vmovups YMMWORD PTR [r8+r15*1+0x20],ymm3
  40adb9:	48 01 c7             	add    rdi,rax
  40adbc:	49 01 c0             	add    r8,rax
  40adbf:	ff 8c 24 e0 00 00 00 	dec    DWORD PTR [rsp+0xe0]
  40adc6:	0f 85 45 fe ff ff    	jne    40ac11 <compact_b128_s2+0x2c1>
  40adcc:	8b 84 24 b0 00 00 00 	mov    eax,DWORD PTR [rsp+0xb0]
  40add3:	89 84 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],eax
  40adda:	39 84 24 e4 00 00 00 	cmp    DWORD PTR [rsp+0xe4],eax
  40ade1:	0f 8f e3 fd ff ff    	jg     40abca <compact_b128_s2+0x27a>
  40ade7:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  40adee:	00 
  40adef:	4c 8b b4 24 98 00 00 	mov    r14,QWORD PTR [rsp+0x98]
  40adf6:	00 
  40adf7:	48 03 44 24 c8       	add    rax,QWORD PTR [rsp-0x38]
  40adfc:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  40ae03:	00 
  40ae04:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
  40ae09:	4c 8b a4 24 a0 00 00 	mov    r12,QWORD PTR [rsp+0xa0]
  40ae10:	00 
  40ae11:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  40ae16:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
  40ae1b:	4c 89 64 24 98       	mov    QWORD PTR [rsp-0x68],r12
  40ae20:	48 89 44 24 70       	mov    QWORD PTR [rsp+0x70],rax
  40ae25:	48 8b 84 24 88 00 00 	mov    rax,QWORD PTR [rsp+0x88]
  40ae2c:	00 
  40ae2d:	4c 89 74 24 90       	mov    QWORD PTR [rsp-0x70],r14
  40ae32:	48 83 c0 04          	add    rax,0x4
  40ae36:	48 89 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],rax
  40ae3d:	00 
  40ae3e:	48 8b 5c 24 20       	mov    rbx,QWORD PTR [rsp+0x20]
  40ae43:	8b 84 24 e0 00 00 00 	mov    eax,DWORD PTR [rsp+0xe0]
  40ae4a:	8b b4 24 e4 00 00 00 	mov    esi,DWORD PTR [rsp+0xe4]
  40ae51:	8d b8 80 00 00 00    	lea    edi,[rax+0x80]
  40ae57:	39 fe                	cmp    esi,edi
  40ae59:	89 7c 24 6c          	mov    DWORD PTR [rsp+0x6c],edi
  40ae5d:	0f 4e fe             	cmovle edi,esi
  40ae60:	f7 d0                	not    eax
  40ae62:	01 f8                	add    eax,edi
  40ae64:	89 bc 24 a0 00 00 00 	mov    DWORD PTR [rsp+0xa0],edi
  40ae6b:	48 8b bc 24 b0 00 00 	mov    rdi,QWORD PTR [rsp+0xb0]
  40ae72:	00 
  40ae73:	48 03 44 24 70       	add    rax,QWORD PTR [rsp+0x70]
  40ae78:	4c 8d 14 87          	lea    r10,[rdi+rax*4]
  40ae7c:	48 8b 44 24 78       	mov    rax,QWORD PTR [rsp+0x78]
  40ae81:	c7 84 24 d0 00 00 00 	mov    DWORD PTR [rsp+0xd0],0x4
  40ae88:	04 00 00 00 
  40ae8c:	48 89 84 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],rax
  40ae93:	00 
  40ae94:	4c 8b 64 24 58       	mov    r12,QWORD PTR [rsp+0x58]
  40ae99:	4c 8b 74 24 28       	mov    r14,QWORD PTR [rsp+0x28]
  40ae9e:	48 8b bc 24 c0 00 00 	mov    rdi,QWORD PTR [rsp+0xc0]
  40aea5:	00 
  40aea6:	48 8b b4 24 c8 00 00 	mov    rsi,QWORD PTR [rsp+0xc8]
  40aead:	00 
  40aeae:	8b 8c 24 a0 00 00 00 	mov    ecx,DWORD PTR [rsp+0xa0]
  40aeb5:	c5 7c 10 36          	vmovups ymm14,YMMWORD PTR [rsi]
  40aeb9:	c5 7c 10 6e 20       	vmovups ymm13,YMMWORD PTR [rsi+0x20]
  40aebe:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  40aec2:	c5 7c 10 5f 20       	vmovups ymm11,YMMWORD PTR [rdi+0x20]
  40aec7:	c4 21 7c 10 14 ee    	vmovups ymm10,YMMWORD PTR [rsi+r13*8]
  40aecd:	c4 21 7c 10 4c ee 20 	vmovups ymm9,YMMWORD PTR [rsi+r13*8+0x20]
  40aed4:	c4 21 7c 10 04 ef    	vmovups ymm8,YMMWORD PTR [rdi+r13*8]
  40aeda:	c4 a1 7c 10 7c ef 20 	vmovups ymm7,YMMWORD PTR [rdi+r13*8+0x20]
  40aee1:	c4 a1 7c 10 34 3e    	vmovups ymm6,YMMWORD PTR [rsi+r15*1]
  40aee7:	c4 a1 7c 10 6c 3e 20 	vmovups ymm5,YMMWORD PTR [rsi+r15*1+0x20]
  40aeee:	c4 a1 7c 10 24 3f    	vmovups ymm4,YMMWORD PTR [rdi+r15*1]
  40aef4:	c4 a1 7c 10 5c 3f 20 	vmovups ymm3,YMMWORD PTR [rdi+r15*1+0x20]
  40aefb:	39 8c 24 e0 00 00 00 	cmp    DWORD PTR [rsp+0xe0],ecx
  40af02:	0f 8d bd 00 00 00    	jge    40afc5 <compact_b128_s2+0x675>
  40af08:	48 8b 8c 24 d8 00 00 	mov    rcx,QWORD PTR [rsp+0xd8]
  40af0f:	00 
  40af10:	4d 89 f1             	mov    r9,r14
  40af13:	49 8d 04 0e          	lea    rax,[r14+rcx*1]
  40af17:	49 89 c0             	mov    r8,rax
  40af1a:	48 01 c8             	add    rax,rcx
  40af1d:	4c 29 e0             	sub    rax,r12
  40af20:	4d 29 e1             	sub    r9,r12
  40af23:	4d 29 e0             	sub    r8,r12
  40af26:	4c 8d 1c cd 00 00 00 	lea    r11,[rcx*8+0x0]
  40af2d:	00 
  40af2e:	48 8b 94 24 98 00 00 	mov    rdx,QWORD PTR [rsp+0x98]
  40af35:	00 
  40af36:	48 8d 0c 85 00 00 00 	lea    rcx,[rax*4+0x0]
  40af3d:	00 
  40af3e:	48 8b 84 24 b8 00 00 	mov    rax,QWORD PTR [rsp+0xb8]
  40af45:	00 
  40af46:	49 c1 e1 02          	shl    r9,0x2
  40af4a:	49 c1 e0 02          	shl    r8,0x2
  40af4e:	66 90                	xchg   ax,ax
  40af50:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  40af54:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  40af59:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40af5e:	48 83 c2 40          	add    rdx,0x40
  40af62:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  40af67:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40af6c:	c4 c2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [r9+rax*1]
  40af72:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  40af77:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  40af7c:	c4 e2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [rbx+rax*1]
  40af82:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  40af87:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  40af8c:	c4 c2 7d 18 14 00    	vbroadcastss ymm2,DWORD PTR [r8+rax*1]
  40af92:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  40af97:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  40af9c:	c4 c2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [r11+rax*1]
  40afa2:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  40afa7:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  40afac:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  40afb2:	48 83 c0 04          	add    rax,0x4
  40afb6:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  40afbb:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  40afc0:	4c 39 d0             	cmp    rax,r10
  40afc3:	75 8b                	jne    40af50 <compact_b128_s2+0x600>
  40afc5:	48 8b 84 24 00 01 00 	mov    rax,QWORD PTR [rsp+0x100]
  40afcc:	00 
  40afcd:	c5 7c 11 36          	vmovups YMMWORD PTR [rsi],ymm14
  40afd1:	c5 7c 11 6e 20       	vmovups YMMWORD PTR [rsi+0x20],ymm13
  40afd6:	48 8b 8c 24 f0 00 00 	mov    rcx,QWORD PTR [rsp+0xf0]
  40afdd:	00 
  40afde:	c5 7c 11 27          	vmovups YMMWORD PTR [rdi],ymm12
  40afe2:	c5 7c 11 5f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm11
  40afe7:	c4 21 7c 11 14 ee    	vmovups YMMWORD PTR [rsi+r13*8],ymm10
  40afed:	c4 21 7c 11 4c ee 20 	vmovups YMMWORD PTR [rsi+r13*8+0x20],ymm9
  40aff4:	c4 21 7c 11 04 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm8
  40affa:	c4 a1 7c 11 7c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm7
  40b001:	c4 a1 7c 11 34 3e    	vmovups YMMWORD PTR [rsi+r15*1],ymm6
  40b007:	c4 a1 7c 11 6c 3e 20 	vmovups YMMWORD PTR [rsi+r15*1+0x20],ymm5
  40b00e:	48 01 c6             	add    rsi,rax
  40b011:	c4 a1 7c 11 24 3f    	vmovups YMMWORD PTR [rdi+r15*1],ymm4
  40b017:	c4 a1 7c 11 5c 3f 20 	vmovups YMMWORD PTR [rdi+r15*1+0x20],ymm3
  40b01e:	48 01 c7             	add    rdi,rax
  40b021:	48 8b 84 24 f8 00 00 	mov    rax,QWORD PTR [rsp+0xf8]
  40b028:	00 
  40b029:	48 01 8c 24 b8 00 00 	add    QWORD PTR [rsp+0xb8],rcx
  40b030:	00 
  40b031:	49 01 c6             	add    r14,rax
  40b034:	49 01 c4             	add    r12,rax
  40b037:	49 01 ca             	add    r10,rcx
  40b03a:	ff 8c 24 d0 00 00 00 	dec    DWORD PTR [rsp+0xd0]
  40b041:	0f 85 67 fe ff ff    	jne    40aeae <compact_b128_s2+0x55e>
  40b047:	8b 44 24 6c          	mov    eax,DWORD PTR [rsp+0x6c]
  40b04b:	48 83 6c 24 70 80    	sub    QWORD PTR [rsp+0x70],0xffffffffffffff80
  40b051:	48 81 44 24 78 00 02 	add    QWORD PTR [rsp+0x78],0x200
  40b058:	00 00 
  40b05a:	48 81 84 24 98 00 00 	add    QWORD PTR [rsp+0x98],0x2000
  40b061:	00 00 20 00 00 
  40b066:	89 84 24 e0 00 00 00 	mov    DWORD PTR [rsp+0xe0],eax
  40b06d:	39 84 24 e4 00 00 00 	cmp    DWORD PTR [rsp+0xe4],eax
  40b074:	0f 8f c9 fd ff ff    	jg     40ae43 <compact_b128_s2+0x4f3>
  40b07a:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  40b081:	00 
  40b082:	48 8b 5c 24 20       	mov    rbx,QWORD PTR [rsp+0x20]
  40b087:	48 03 44 24 a8       	add    rax,QWORD PTR [rsp-0x58]
  40b08c:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  40b093:	00 
  40b094:	48 8b 44 24 10       	mov    rax,QWORD PTR [rsp+0x10]
  40b099:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  40b09e:	48 8b 84 24 90 00 00 	mov    rax,QWORD PTR [rsp+0x90]
  40b0a5:	00 
  40b0a6:	48 89 44 24 70       	mov    QWORD PTR [rsp+0x70],rax
  40b0ab:	8b 84 24 d0 00 00 00 	mov    eax,DWORD PTR [rsp+0xd0]
  40b0b2:	8b bc 24 e4 00 00 00 	mov    edi,DWORD PTR [rsp+0xe4]
  40b0b9:	8d b0 80 00 00 00    	lea    esi,[rax+0x80]
  40b0bf:	39 f7                	cmp    edi,esi
  40b0c1:	89 74 24 6c          	mov    DWORD PTR [rsp+0x6c],esi
  40b0c5:	0f 4e f7             	cmovle esi,edi
  40b0c8:	f7 d0                	not    eax
  40b0ca:	01 f0                	add    eax,esi
  40b0cc:	48 8b bc 24 b0 00 00 	mov    rdi,QWORD PTR [rsp+0xb0]
  40b0d3:	00 
  40b0d4:	48 03 44 24 70       	add    rax,QWORD PTR [rsp+0x70]
  40b0d9:	4c 8d 14 87          	lea    r10,[rdi+rax*4]
  40b0dd:	48 8b 44 24 78       	mov    rax,QWORD PTR [rsp+0x78]
  40b0e2:	c7 84 24 e0 00 00 00 	mov    DWORD PTR [rsp+0xe0],0x4
  40b0e9:	04 00 00 00 
  40b0ed:	48 89 84 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],rax
  40b0f4:	00 
  40b0f5:	89 b4 24 a0 00 00 00 	mov    DWORD PTR [rsp+0xa0],esi
  40b0fc:	4c 8b a4 24 90 00 00 	mov    r12,QWORD PTR [rsp+0x90]
  40b103:	00 
  40b104:	4c 8b b4 24 d8 00 00 	mov    r14,QWORD PTR [rsp+0xd8]
  40b10b:	00 
  40b10c:	48 8b bc 24 c0 00 00 	mov    rdi,QWORD PTR [rsp+0xc0]
  40b113:	00 
  40b114:	48 8b b4 24 c8 00 00 	mov    rsi,QWORD PTR [rsp+0xc8]
  40b11b:	00 
  40b11c:	8b 8c 24 a0 00 00 00 	mov    ecx,DWORD PTR [rsp+0xa0]
  40b123:	c5 7c 10 36          	vmovups ymm14,YMMWORD PTR [rsi]
  40b127:	c5 7c 10 6e 20       	vmovups ymm13,YMMWORD PTR [rsi+0x20]
  40b12c:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  40b130:	c5 7c 10 5f 20       	vmovups ymm11,YMMWORD PTR [rdi+0x20]
  40b135:	c4 21 7c 10 14 ee    	vmovups ymm10,YMMWORD PTR [rsi+r13*8]
  40b13b:	c4 21 7c 10 4c ee 20 	vmovups ymm9,YMMWORD PTR [rsi+r13*8+0x20]
  40b142:	c4 21 7c 10 04 ef    	vmovups ymm8,YMMWORD PTR [rdi+r13*8]
  40b148:	c4 a1 7c 10 7c ef 20 	vmovups ymm7,YMMWORD PTR [rdi+r13*8+0x20]
  40b14f:	c4 a1 7c 10 34 3e    	vmovups ymm6,YMMWORD PTR [rsi+r15*1]
  40b155:	c4 a1 7c 10 6c 3e 20 	vmovups ymm5,YMMWORD PTR [rsi+r15*1+0x20]
  40b15c:	c4 a1 7c 10 24 3f    	vmovups ymm4,YMMWORD PTR [rdi+r15*1]
  40b162:	c4 a1 7c 10 5c 3f 20 	vmovups ymm3,YMMWORD PTR [rdi+r15*1+0x20]
  40b169:	39 8c 24 d0 00 00 00 	cmp    DWORD PTR [rsp+0xd0],ecx
  40b170:	0f 8d bf 00 00 00    	jge    40b235 <compact_b128_s2+0x8e5>
  40b176:	48 8b 8c 24 d8 00 00 	mov    rcx,QWORD PTR [rsp+0xd8]
  40b17d:	00 
  40b17e:	4d 89 f1             	mov    r9,r14
  40b181:	49 8d 04 0e          	lea    rax,[r14+rcx*1]
  40b185:	49 89 c0             	mov    r8,rax
  40b188:	48 01 c8             	add    rax,rcx
  40b18b:	4c 29 e0             	sub    rax,r12
  40b18e:	4d 29 e1             	sub    r9,r12
  40b191:	4d 29 e0             	sub    r8,r12
  40b194:	4c 8d 1c cd 00 00 00 	lea    r11,[rcx*8+0x0]
  40b19b:	00 
  40b19c:	48 8b 94 24 98 00 00 	mov    rdx,QWORD PTR [rsp+0x98]
  40b1a3:	00 
  40b1a4:	48 8d 0c 85 00 00 00 	lea    rcx,[rax*4+0x0]
  40b1ab:	00 
  40b1ac:	48 8b 84 24 b8 00 00 	mov    rax,QWORD PTR [rsp+0xb8]
  40b1b3:	00 
  40b1b4:	49 c1 e1 02          	shl    r9,0x2
  40b1b8:	49 c1 e0 02          	shl    r8,0x2
  40b1bc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  40b1c0:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  40b1c4:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  40b1c9:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40b1ce:	48 83 c2 40          	add    rdx,0x40
  40b1d2:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  40b1d7:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40b1dc:	c4 c2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [r9+rax*1]
  40b1e2:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  40b1e7:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  40b1ec:	c4 e2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [rbx+rax*1]
  40b1f2:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  40b1f7:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  40b1fc:	c4 c2 7d 18 14 00    	vbroadcastss ymm2,DWORD PTR [r8+rax*1]
  40b202:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  40b207:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  40b20c:	c4 c2 7d 18 14 03    	vbroadcastss ymm2,DWORD PTR [r11+rax*1]
  40b212:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  40b217:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  40b21c:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  40b222:	48 83 c0 04          	add    rax,0x4
  40b226:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  40b22b:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  40b230:	49 39 c2             	cmp    r10,rax
  40b233:	75 8b                	jne    40b1c0 <compact_b128_s2+0x870>
  40b235:	48 8b 84 24 00 01 00 	mov    rax,QWORD PTR [rsp+0x100]
  40b23c:	00 
  40b23d:	c5 7c 11 36          	vmovups YMMWORD PTR [rsi],ymm14
  40b241:	c5 7c 11 6e 20       	vmovups YMMWORD PTR [rsi+0x20],ymm13
  40b246:	48 8b 8c 24 f0 00 00 	mov    rcx,QWORD PTR [rsp+0xf0]
  40b24d:	00 
  40b24e:	c5 7c 11 27          	vmovups YMMWORD PTR [rdi],ymm12
  40b252:	c5 7c 11 5f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm11
  40b257:	c4 21 7c 11 14 ee    	vmovups YMMWORD PTR [rsi+r13*8],ymm10
  40b25d:	c4 21 7c 11 4c ee 20 	vmovups YMMWORD PTR [rsi+r13*8+0x20],ymm9
  40b264:	c4 21 7c 11 04 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm8
  40b26a:	c4 a1 7c 11 7c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm7
  40b271:	c4 a1 7c 11 34 3e    	vmovups YMMWORD PTR [rsi+r15*1],ymm6
  40b277:	c4 a1 7c 11 6c 3e 20 	vmovups YMMWORD PTR [rsi+r15*1+0x20],ymm5
  40b27e:	48 01 c6             	add    rsi,rax
  40b281:	c4 a1 7c 11 24 3f    	vmovups YMMWORD PTR [rdi+r15*1],ymm4
  40b287:	c4 a1 7c 11 5c 3f 20 	vmovups YMMWORD PTR [rdi+r15*1+0x20],ymm3
  40b28e:	48 01 c7             	add    rdi,rax
  40b291:	48 8b 84 24 f8 00 00 	mov    rax,QWORD PTR [rsp+0xf8]
  40b298:	00 
  40b299:	48 01 8c 24 b8 00 00 	add    QWORD PTR [rsp+0xb8],rcx
  40b2a0:	00 
  40b2a1:	49 01 c6             	add    r14,rax
  40b2a4:	49 01 c4             	add    r12,rax
  40b2a7:	49 01 ca             	add    r10,rcx
  40b2aa:	ff 8c 24 e0 00 00 00 	dec    DWORD PTR [rsp+0xe0]
  40b2b1:	0f 85 65 fe ff ff    	jne    40b11c <compact_b128_s2+0x7cc>
  40b2b7:	8b 44 24 6c          	mov    eax,DWORD PTR [rsp+0x6c]
  40b2bb:	48 83 6c 24 70 80    	sub    QWORD PTR [rsp+0x70],0xffffffffffffff80
  40b2c1:	48 81 44 24 78 00 02 	add    QWORD PTR [rsp+0x78],0x200
  40b2c8:	00 00 
  40b2ca:	48 81 84 24 98 00 00 	add    QWORD PTR [rsp+0x98],0x2000
  40b2d1:	00 00 20 00 00 
  40b2d6:	89 84 24 d0 00 00 00 	mov    DWORD PTR [rsp+0xd0],eax
  40b2dd:	39 84 24 e4 00 00 00 	cmp    DWORD PTR [rsp+0xe4],eax
  40b2e4:	0f 8f c1 fd ff ff    	jg     40b0ab <compact_b128_s2+0x75b>
  40b2ea:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  40b2f1:	00 
  40b2f2:	4c 8b 64 24 98       	mov    r12,QWORD PTR [rsp-0x68]
  40b2f7:	48 03 44 24 e0       	add    rax,QWORD PTR [rsp-0x20]
  40b2fc:	48 89 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rax
  40b303:	00 
  40b304:	48 8b 44 24 08       	mov    rax,QWORD PTR [rsp+0x8]
  40b309:	4c 8b 74 24 90       	mov    r14,QWORD PTR [rsp-0x70]
  40b30e:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  40b313:	48 8b 9c 24 90 00 00 	mov    rbx,QWORD PTR [rsp+0x90]
  40b31a:	00 
  40b31b:	8b 84 24 e0 00 00 00 	mov    eax,DWORD PTR [rsp+0xe0]
  40b322:	8b b4 24 e4 00 00 00 	mov    esi,DWORD PTR [rsp+0xe4]
  40b329:	8d b8 80 00 00 00    	lea    edi,[rax+0x80]
  40b32f:	39 fe                	cmp    esi,edi
  40b331:	89 7c 24 70          	mov    DWORD PTR [rsp+0x70],edi
  40b335:	0f 4e fe             	cmovle edi,esi
  40b338:	f7 d0                	not    eax
  40b33a:	01 f8                	add    eax,edi
  40b33c:	89 bc 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],edi
  40b343:	48 8b 7c 24 78       	mov    rdi,QWORD PTR [rsp+0x78]
  40b348:	48 8b b4 24 b0 00 00 	mov    rsi,QWORD PTR [rsp+0xb0]
  40b34f:	00 
  40b350:	48 8d 14 07          	lea    rdx,[rdi+rax*1]
  40b354:	48 f7 d0             	not    rax
  40b357:	48 c1 e0 02          	shl    rax,0x2
  40b35b:	c7 84 24 d0 00 00 00 	mov    DWORD PTR [rsp+0xd0],0x4
  40b362:	04 00 00 00 
  40b366:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  40b36d:	00 
  40b36e:	4c 8d 0c 96          	lea    r9,[rsi+rdx*4]
  40b372:	4c 8b 5c 24 60       	mov    r11,QWORD PTR [rsp+0x60]
  40b377:	48 8b bc 24 c0 00 00 	mov    rdi,QWORD PTR [rsp+0xc0]
  40b37e:	00 
  40b37f:	48 8b b4 24 c8 00 00 	mov    rsi,QWORD PTR [rsp+0xc8]
  40b386:	00 
  40b387:	8b 8c 24 b8 00 00 00 	mov    ecx,DWORD PTR [rsp+0xb8]
  40b38e:	c5 7c 10 36          	vmovups ymm14,YMMWORD PTR [rsi]
  40b392:	c5 7c 10 6e 20       	vmovups ymm13,YMMWORD PTR [rsi+0x20]
  40b397:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  40b39b:	c5 7c 10 5f 20       	vmovups ymm11,YMMWORD PTR [rdi+0x20]
  40b3a0:	c4 21 7c 10 14 ee    	vmovups ymm10,YMMWORD PTR [rsi+r13*8]
  40b3a6:	c4 21 7c 10 4c ee 20 	vmovups ymm9,YMMWORD PTR [rsi+r13*8+0x20]
  40b3ad:	c4 21 7c 10 04 ef    	vmovups ymm8,YMMWORD PTR [rdi+r13*8]
  40b3b3:	c4 a1 7c 10 7c ef 20 	vmovups ymm7,YMMWORD PTR [rdi+r13*8+0x20]
  40b3ba:	c4 a1 7c 10 34 3e    	vmovups ymm6,YMMWORD PTR [rsi+r15*1]
  40b3c0:	c4 a1 7c 10 6c 3e 20 	vmovups ymm5,YMMWORD PTR [rsi+r15*1+0x20]
  40b3c7:	c4 a1 7c 10 24 3f    	vmovups ymm4,YMMWORD PTR [rdi+r15*1]
  40b3cd:	c4 a1 7c 10 5c 3f 20 	vmovups ymm3,YMMWORD PTR [rdi+r15*1+0x20]
  40b3d4:	39 8c 24 e0 00 00 00 	cmp    DWORD PTR [rsp+0xe0],ecx
  40b3db:	0f 8d c4 00 00 00    	jge    40b4a5 <compact_b128_s2+0xb55>
  40b3e1:	48 8b 84 24 e8 00 00 	mov    rax,QWORD PTR [rsp+0xe8]
  40b3e8:	00 
  40b3e9:	4d 8d 04 5b          	lea    r8,[r11+rbx*2]
  40b3ed:	4a 8d 14 03          	lea    rdx,[rbx+r8*1]
  40b3f1:	4a 8d 0c 18          	lea    rcx,[rax+r11*1]
  40b3f5:	49 89 d2             	mov    r10,rdx
  40b3f8:	48 01 da             	add    rdx,rbx
  40b3fb:	48 29 ca             	sub    rdx,rcx
  40b3fe:	48 8b 84 24 98 00 00 	mov    rax,QWORD PTR [rsp+0x98]
  40b405:	00 
  40b406:	49 29 c8             	sub    r8,rcx
  40b409:	49 29 ca             	sub    r10,rcx
  40b40c:	48 8d 0c 95 00 00 00 	lea    rcx,[rdx*4+0x0]
  40b413:	00 
  40b414:	48 8b 94 24 a0 00 00 	mov    rdx,QWORD PTR [rsp+0xa0]
  40b41b:	00 
  40b41c:	4c 01 c8             	add    rax,r9
  40b41f:	49 c1 e0 02          	shl    r8,0x2
  40b423:	49 c1 e2 02          	shl    r10,0x2
  40b427:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  40b42e:	00 00 
  40b430:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  40b434:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  40b439:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40b43e:	48 83 c2 40          	add    rdx,0x40
  40b442:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  40b447:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40b44c:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  40b452:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  40b457:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  40b45c:	c4 c2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [r14+rax*1]
  40b462:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  40b467:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  40b46c:	c4 c2 7d 18 14 00    	vbroadcastss ymm2,DWORD PTR [r8+rax*1]
  40b472:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  40b477:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  40b47c:	c4 c2 7d 18 14 02    	vbroadcastss ymm2,DWORD PTR [r10+rax*1]
  40b482:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  40b487:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  40b48c:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  40b492:	48 83 c0 04          	add    rax,0x4
  40b496:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  40b49b:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  40b4a0:	49 39 c1             	cmp    r9,rax
  40b4a3:	75 8b                	jne    40b430 <compact_b128_s2+0xae0>
  40b4a5:	48 8b 84 24 00 01 00 	mov    rax,QWORD PTR [rsp+0x100]
  40b4ac:	00 
  40b4ad:	c5 7c 11 36          	vmovups YMMWORD PTR [rsi],ymm14
  40b4b1:	c5 7c 11 6e 20       	vmovups YMMWORD PTR [rsi+0x20],ymm13
  40b4b6:	4c 03 9c 24 f8 00 00 	add    r11,QWORD PTR [rsp+0xf8]
  40b4bd:	00 
  40b4be:	c5 7c 11 27          	vmovups YMMWORD PTR [rdi],ymm12
  40b4c2:	c5 7c 11 5f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm11
  40b4c7:	4c 03 8c 24 f0 00 00 	add    r9,QWORD PTR [rsp+0xf0]
  40b4ce:	00 
  40b4cf:	c4 21 7c 11 14 ee    	vmovups YMMWORD PTR [rsi+r13*8],ymm10
  40b4d5:	c4 21 7c 11 4c ee 20 	vmovups YMMWORD PTR [rsi+r13*8+0x20],ymm9
  40b4dc:	c4 21 7c 11 04 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm8
  40b4e2:	c4 a1 7c 11 7c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm7
  40b4e9:	c4 a1 7c 11 34 3e    	vmovups YMMWORD PTR [rsi+r15*1],ymm6
  40b4ef:	c4 a1 7c 11 6c 3e 20 	vmovups YMMWORD PTR [rsi+r15*1+0x20],ymm5
  40b4f6:	c4 a1 7c 11 24 3f    	vmovups YMMWORD PTR [rdi+r15*1],ymm4
  40b4fc:	c4 a1 7c 11 5c 3f 20 	vmovups YMMWORD PTR [rdi+r15*1+0x20],ymm3
  40b503:	48 01 c6             	add    rsi,rax
  40b506:	48 01 c7             	add    rdi,rax
  40b509:	ff 8c 24 d0 00 00 00 	dec    DWORD PTR [rsp+0xd0]
  40b510:	0f 85 71 fe ff ff    	jne    40b387 <compact_b128_s2+0xa37>
  40b516:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
  40b51a:	48 83 6c 24 78 80    	sub    QWORD PTR [rsp+0x78],0xffffffffffffff80
  40b520:	48 81 84 24 a0 00 00 	add    QWORD PTR [rsp+0xa0],0x2000
  40b527:	00 00 20 00 00 
  40b52c:	89 84 24 e0 00 00 00 	mov    DWORD PTR [rsp+0xe0],eax
  40b533:	39 84 24 e4 00 00 00 	cmp    DWORD PTR [rsp+0xe4],eax
  40b53a:	0f 8f db fd ff ff    	jg     40b31b <compact_b128_s2+0x9cb>
  40b540:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  40b547:	00 
  40b548:	48 8b 9c 24 90 00 00 	mov    rbx,QWORD PTR [rsp+0x90]
  40b54f:	00 
  40b550:	48 03 44 24 b0       	add    rax,QWORD PTR [rsp-0x50]
  40b555:	48 89 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rax
  40b55c:	00 
  40b55d:	48 8b 04 24          	mov    rax,QWORD PTR [rsp]
  40b561:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  40b566:	8b 84 24 d0 00 00 00 	mov    eax,DWORD PTR [rsp+0xd0]
  40b56d:	8b bc 24 e4 00 00 00 	mov    edi,DWORD PTR [rsp+0xe4]
  40b574:	8d b0 80 00 00 00    	lea    esi,[rax+0x80]
  40b57a:	39 f7                	cmp    edi,esi
  40b57c:	89 74 24 70          	mov    DWORD PTR [rsp+0x70],esi
  40b580:	0f 4e f7             	cmovle esi,edi
  40b583:	f7 d0                	not    eax
  40b585:	01 f0                	add    eax,esi
  40b587:	89 b4 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],esi
  40b58e:	48 8b 74 24 78       	mov    rsi,QWORD PTR [rsp+0x78]
  40b593:	48 8b bc 24 b0 00 00 	mov    rdi,QWORD PTR [rsp+0xb0]
  40b59a:	00 
  40b59b:	48 8d 14 06          	lea    rdx,[rsi+rax*1]
  40b59f:	48 f7 d0             	not    rax
  40b5a2:	48 c1 e0 02          	shl    rax,0x2
  40b5a6:	c7 84 24 e0 00 00 00 	mov    DWORD PTR [rsp+0xe0],0x4
  40b5ad:	04 00 00 00 
  40b5b1:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  40b5b8:	00 
  40b5b9:	4c 8d 0c 97          	lea    r9,[rdi+rdx*4]
  40b5bd:	4c 8b 5c 24 48       	mov    r11,QWORD PTR [rsp+0x48]
  40b5c2:	48 8b bc 24 c0 00 00 	mov    rdi,QWORD PTR [rsp+0xc0]
  40b5c9:	00 
  40b5ca:	48 8b b4 24 c8 00 00 	mov    rsi,QWORD PTR [rsp+0xc8]
  40b5d1:	00 
  40b5d2:	8b 8c 24 b8 00 00 00 	mov    ecx,DWORD PTR [rsp+0xb8]
  40b5d9:	c5 7c 10 36          	vmovups ymm14,YMMWORD PTR [rsi]
  40b5dd:	c5 7c 10 6e 20       	vmovups ymm13,YMMWORD PTR [rsi+0x20]
  40b5e2:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  40b5e6:	c5 7c 10 5f 20       	vmovups ymm11,YMMWORD PTR [rdi+0x20]
  40b5eb:	c4 21 7c 10 14 ee    	vmovups ymm10,YMMWORD PTR [rsi+r13*8]
  40b5f1:	c4 21 7c 10 4c ee 20 	vmovups ymm9,YMMWORD PTR [rsi+r13*8+0x20]
  40b5f8:	c4 21 7c 10 04 ef    	vmovups ymm8,YMMWORD PTR [rdi+r13*8]
  40b5fe:	c4 a1 7c 10 7c ef 20 	vmovups ymm7,YMMWORD PTR [rdi+r13*8+0x20]
  40b605:	c4 a1 7c 10 34 3e    	vmovups ymm6,YMMWORD PTR [rsi+r15*1]
  40b60b:	c4 a1 7c 10 6c 3e 20 	vmovups ymm5,YMMWORD PTR [rsi+r15*1+0x20]
  40b612:	c4 a1 7c 10 24 3f    	vmovups ymm4,YMMWORD PTR [rdi+r15*1]
  40b618:	c4 a1 7c 10 5c 3f 20 	vmovups ymm3,YMMWORD PTR [rdi+r15*1+0x20]
  40b61f:	39 8c 24 d0 00 00 00 	cmp    DWORD PTR [rsp+0xd0],ecx
  40b626:	0f 8d c1 00 00 00    	jge    40b6ed <compact_b128_s2+0xd9d>
  40b62c:	48 8b 84 24 e8 00 00 	mov    rax,QWORD PTR [rsp+0xe8]
  40b633:	00 
  40b634:	4d 8d 04 5b          	lea    r8,[r11+rbx*2]
  40b638:	4a 8d 14 03          	lea    rdx,[rbx+r8*1]
  40b63c:	4a 8d 0c 18          	lea    rcx,[rax+r11*1]
  40b640:	49 89 d2             	mov    r10,rdx
  40b643:	48 01 da             	add    rdx,rbx
  40b646:	48 29 ca             	sub    rdx,rcx
  40b649:	48 8b 84 24 98 00 00 	mov    rax,QWORD PTR [rsp+0x98]
  40b650:	00 
  40b651:	49 29 c8             	sub    r8,rcx
  40b654:	49 29 ca             	sub    r10,rcx
  40b657:	48 8d 0c 95 00 00 00 	lea    rcx,[rdx*4+0x0]
  40b65e:	00 
  40b65f:	48 8b 94 24 a0 00 00 	mov    rdx,QWORD PTR [rsp+0xa0]
  40b666:	00 
  40b667:	4c 01 c8             	add    rax,r9
  40b66a:	49 c1 e0 02          	shl    r8,0x2
  40b66e:	49 c1 e2 02          	shl    r10,0x2
  40b672:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  40b678:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  40b67c:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  40b681:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40b686:	48 83 c2 40          	add    rdx,0x40
  40b68a:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  40b68f:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40b694:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  40b69a:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  40b69f:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  40b6a4:	c4 c2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [r14+rax*1]
  40b6aa:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  40b6af:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  40b6b4:	c4 c2 7d 18 14 00    	vbroadcastss ymm2,DWORD PTR [r8+rax*1]
  40b6ba:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  40b6bf:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  40b6c4:	c4 c2 7d 18 14 02    	vbroadcastss ymm2,DWORD PTR [r10+rax*1]
  40b6ca:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  40b6cf:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  40b6d4:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  40b6da:	48 83 c0 04          	add    rax,0x4
  40b6de:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  40b6e3:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  40b6e8:	49 39 c1             	cmp    r9,rax
  40b6eb:	75 8b                	jne    40b678 <compact_b128_s2+0xd28>
  40b6ed:	48 8b 84 24 00 01 00 	mov    rax,QWORD PTR [rsp+0x100]
  40b6f4:	00 
  40b6f5:	c5 7c 11 36          	vmovups YMMWORD PTR [rsi],ymm14
  40b6f9:	c5 7c 11 6e 20       	vmovups YMMWORD PTR [rsi+0x20],ymm13
  40b6fe:	4c 03 9c 24 f8 00 00 	add    r11,QWORD PTR [rsp+0xf8]
  40b705:	00 
  40b706:	c5 7c 11 27          	vmovups YMMWORD PTR [rdi],ymm12
  40b70a:	c5 7c 11 5f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm11
  40b70f:	4c 03 8c 24 f0 00 00 	add    r9,QWORD PTR [rsp+0xf0]
  40b716:	00 
  40b717:	c4 21 7c 11 14 ee    	vmovups YMMWORD PTR [rsi+r13*8],ymm10
  40b71d:	c4 21 7c 11 4c ee 20 	vmovups YMMWORD PTR [rsi+r13*8+0x20],ymm9
  40b724:	c4 21 7c 11 04 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm8
  40b72a:	c4 a1 7c 11 7c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm7
  40b731:	c4 a1 7c 11 34 3e    	vmovups YMMWORD PTR [rsi+r15*1],ymm6
  40b737:	c4 a1 7c 11 6c 3e 20 	vmovups YMMWORD PTR [rsi+r15*1+0x20],ymm5
  40b73e:	c4 a1 7c 11 24 3f    	vmovups YMMWORD PTR [rdi+r15*1],ymm4
  40b744:	c4 a1 7c 11 5c 3f 20 	vmovups YMMWORD PTR [rdi+r15*1+0x20],ymm3
  40b74b:	48 01 c6             	add    rsi,rax
  40b74e:	48 01 c7             	add    rdi,rax
  40b751:	ff 8c 24 e0 00 00 00 	dec    DWORD PTR [rsp+0xe0]
  40b758:	0f 85 74 fe ff ff    	jne    40b5d2 <compact_b128_s2+0xc82>
  40b75e:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
  40b762:	48 83 6c 24 78 80    	sub    QWORD PTR [rsp+0x78],0xffffffffffffff80
  40b768:	48 81 84 24 a0 00 00 	add    QWORD PTR [rsp+0xa0],0x2000
  40b76f:	00 00 20 00 00 
  40b774:	89 84 24 d0 00 00 00 	mov    DWORD PTR [rsp+0xd0],eax
  40b77b:	39 84 24 e4 00 00 00 	cmp    DWORD PTR [rsp+0xe4],eax
  40b782:	0f 8f de fd ff ff    	jg     40b566 <compact_b128_s2+0xc16>
  40b788:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  40b78f:	00 
  40b790:	48 8b 9c 24 90 00 00 	mov    rbx,QWORD PTR [rsp+0x90]
  40b797:	00 
  40b798:	48 03 44 24 c0       	add    rax,QWORD PTR [rsp-0x40]
  40b79d:	48 89 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rax
  40b7a4:	00 
  40b7a5:	48 8b 44 24 60       	mov    rax,QWORD PTR [rsp+0x60]
  40b7aa:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  40b7af:	8b 84 24 e0 00 00 00 	mov    eax,DWORD PTR [rsp+0xe0]
  40b7b6:	8b b4 24 e4 00 00 00 	mov    esi,DWORD PTR [rsp+0xe4]
  40b7bd:	8d b8 80 00 00 00    	lea    edi,[rax+0x80]
  40b7c3:	39 fe                	cmp    esi,edi
  40b7c5:	89 7c 24 70          	mov    DWORD PTR [rsp+0x70],edi
  40b7c9:	0f 4e fe             	cmovle edi,esi
  40b7cc:	f7 d0                	not    eax
  40b7ce:	48 8b 4c 24 78       	mov    rcx,QWORD PTR [rsp+0x78]
  40b7d3:	01 f8                	add    eax,edi
  40b7d5:	48 8d 14 01          	lea    rdx,[rcx+rax*1]
  40b7d9:	48 f7 d0             	not    rax
  40b7dc:	89 bc 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],edi
  40b7e3:	48 c1 e0 02          	shl    rax,0x2
  40b7e7:	48 8b bc 24 b0 00 00 	mov    rdi,QWORD PTR [rsp+0xb0]
  40b7ee:	00 
  40b7ef:	c7 84 24 d0 00 00 00 	mov    DWORD PTR [rsp+0xd0],0x4
  40b7f6:	04 00 00 00 
  40b7fa:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  40b801:	00 
  40b802:	4c 8d 0c 97          	lea    r9,[rdi+rdx*4]
  40b806:	4c 8b 5c 24 40       	mov    r11,QWORD PTR [rsp+0x40]
  40b80b:	48 8b bc 24 c0 00 00 	mov    rdi,QWORD PTR [rsp+0xc0]
  40b812:	00 
  40b813:	48 8b b4 24 c8 00 00 	mov    rsi,QWORD PTR [rsp+0xc8]
  40b81a:	00 
  40b81b:	8b 8c 24 b8 00 00 00 	mov    ecx,DWORD PTR [rsp+0xb8]
  40b822:	c5 7c 10 36          	vmovups ymm14,YMMWORD PTR [rsi]
  40b826:	c5 7c 10 6e 20       	vmovups ymm13,YMMWORD PTR [rsi+0x20]
  40b82b:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  40b82f:	c5 7c 10 5f 20       	vmovups ymm11,YMMWORD PTR [rdi+0x20]
  40b834:	c4 21 7c 10 14 ee    	vmovups ymm10,YMMWORD PTR [rsi+r13*8]
  40b83a:	c4 21 7c 10 4c ee 20 	vmovups ymm9,YMMWORD PTR [rsi+r13*8+0x20]
  40b841:	c4 21 7c 10 04 ef    	vmovups ymm8,YMMWORD PTR [rdi+r13*8]
  40b847:	c4 a1 7c 10 7c ef 20 	vmovups ymm7,YMMWORD PTR [rdi+r13*8+0x20]
  40b84e:	c4 a1 7c 10 34 3e    	vmovups ymm6,YMMWORD PTR [rsi+r15*1]
  40b854:	c4 a1 7c 10 6c 3e 20 	vmovups ymm5,YMMWORD PTR [rsi+r15*1+0x20]
  40b85b:	c4 a1 7c 10 24 3f    	vmovups ymm4,YMMWORD PTR [rdi+r15*1]
  40b861:	c4 a1 7c 10 5c 3f 20 	vmovups ymm3,YMMWORD PTR [rdi+r15*1+0x20]
  40b868:	39 8c 24 e0 00 00 00 	cmp    DWORD PTR [rsp+0xe0],ecx
  40b86f:	0f 8d c0 00 00 00    	jge    40b935 <compact_b128_s2+0xfe5>
  40b875:	48 8b 84 24 e8 00 00 	mov    rax,QWORD PTR [rsp+0xe8]
  40b87c:	00 
  40b87d:	4d 8d 04 5b          	lea    r8,[r11+rbx*2]
  40b881:	4a 8d 14 03          	lea    rdx,[rbx+r8*1]
  40b885:	4a 8d 0c 18          	lea    rcx,[rax+r11*1]
  40b889:	49 89 d2             	mov    r10,rdx
  40b88c:	48 01 da             	add    rdx,rbx
  40b88f:	48 29 ca             	sub    rdx,rcx
  40b892:	48 8b 84 24 98 00 00 	mov    rax,QWORD PTR [rsp+0x98]
  40b899:	00 
  40b89a:	49 29 c8             	sub    r8,rcx
  40b89d:	49 29 ca             	sub    r10,rcx
  40b8a0:	48 8d 0c 95 00 00 00 	lea    rcx,[rdx*4+0x0]
  40b8a7:	00 
  40b8a8:	48 8b 94 24 a0 00 00 	mov    rdx,QWORD PTR [rsp+0xa0]
  40b8af:	00 
  40b8b0:	4c 01 c8             	add    rax,r9
  40b8b3:	49 c1 e0 02          	shl    r8,0x2
  40b8b7:	49 c1 e2 02          	shl    r10,0x2
  40b8bb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  40b8c0:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  40b8c4:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  40b8c9:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40b8ce:	48 83 c2 40          	add    rdx,0x40
  40b8d2:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  40b8d7:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40b8dc:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  40b8e2:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  40b8e7:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  40b8ec:	c4 c2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [r14+rax*1]
  40b8f2:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  40b8f7:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  40b8fc:	c4 c2 7d 18 14 00    	vbroadcastss ymm2,DWORD PTR [r8+rax*1]
  40b902:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  40b907:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  40b90c:	c4 c2 7d 18 14 02    	vbroadcastss ymm2,DWORD PTR [r10+rax*1]
  40b912:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  40b917:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  40b91c:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  40b922:	48 83 c0 04          	add    rax,0x4
  40b926:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  40b92b:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  40b930:	49 39 c1             	cmp    r9,rax
  40b933:	75 8b                	jne    40b8c0 <compact_b128_s2+0xf70>
  40b935:	48 8b 84 24 00 01 00 	mov    rax,QWORD PTR [rsp+0x100]
  40b93c:	00 
  40b93d:	c5 7c 11 36          	vmovups YMMWORD PTR [rsi],ymm14
  40b941:	c5 7c 11 6e 20       	vmovups YMMWORD PTR [rsi+0x20],ymm13
  40b946:	4c 03 9c 24 f8 00 00 	add    r11,QWORD PTR [rsp+0xf8]
  40b94d:	00 
  40b94e:	c5 7c 11 27          	vmovups YMMWORD PTR [rdi],ymm12
  40b952:	c5 7c 11 5f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm11
  40b957:	4c 03 8c 24 f0 00 00 	add    r9,QWORD PTR [rsp+0xf0]
  40b95e:	00 
  40b95f:	c4 21 7c 11 14 ee    	vmovups YMMWORD PTR [rsi+r13*8],ymm10
  40b965:	c4 21 7c 11 4c ee 20 	vmovups YMMWORD PTR [rsi+r13*8+0x20],ymm9
  40b96c:	c4 21 7c 11 04 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm8
  40b972:	c4 a1 7c 11 7c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm7
  40b979:	c4 a1 7c 11 34 3e    	vmovups YMMWORD PTR [rsi+r15*1],ymm6
  40b97f:	c4 a1 7c 11 6c 3e 20 	vmovups YMMWORD PTR [rsi+r15*1+0x20],ymm5
  40b986:	c4 a1 7c 11 24 3f    	vmovups YMMWORD PTR [rdi+r15*1],ymm4
  40b98c:	c4 a1 7c 11 5c 3f 20 	vmovups YMMWORD PTR [rdi+r15*1+0x20],ymm3
  40b993:	48 01 c6             	add    rsi,rax
  40b996:	48 01 c7             	add    rdi,rax
  40b999:	ff 8c 24 d0 00 00 00 	dec    DWORD PTR [rsp+0xd0]
  40b9a0:	0f 85 75 fe ff ff    	jne    40b81b <compact_b128_s2+0xecb>
  40b9a6:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
  40b9aa:	48 83 6c 24 78 80    	sub    QWORD PTR [rsp+0x78],0xffffffffffffff80
  40b9b0:	48 81 84 24 a0 00 00 	add    QWORD PTR [rsp+0xa0],0x2000
  40b9b7:	00 00 20 00 00 
  40b9bc:	89 84 24 e0 00 00 00 	mov    DWORD PTR [rsp+0xe0],eax
  40b9c3:	39 84 24 e4 00 00 00 	cmp    DWORD PTR [rsp+0xe4],eax
  40b9ca:	0f 8f df fd ff ff    	jg     40b7af <compact_b128_s2+0xe5f>
  40b9d0:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  40b9d7:	00 
  40b9d8:	48 8b 9c 24 90 00 00 	mov    rbx,QWORD PTR [rsp+0x90]
  40b9df:	00 
  40b9e0:	48 03 44 24 d8       	add    rax,QWORD PTR [rsp-0x28]
  40b9e5:	48 89 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rax
  40b9ec:	00 
  40b9ed:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  40b9f2:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  40b9f7:	8b 84 24 d0 00 00 00 	mov    eax,DWORD PTR [rsp+0xd0]
  40b9fe:	8b bc 24 e4 00 00 00 	mov    edi,DWORD PTR [rsp+0xe4]
  40ba05:	8d b0 80 00 00 00    	lea    esi,[rax+0x80]
  40ba0b:	39 f7                	cmp    edi,esi
  40ba0d:	89 74 24 70          	mov    DWORD PTR [rsp+0x70],esi
  40ba11:	0f 4e f7             	cmovle esi,edi
  40ba14:	f7 d0                	not    eax
  40ba16:	48 8b 4c 24 78       	mov    rcx,QWORD PTR [rsp+0x78]
  40ba1b:	01 f0                	add    eax,esi
  40ba1d:	48 8d 14 01          	lea    rdx,[rcx+rax*1]
  40ba21:	48 f7 d0             	not    rax
  40ba24:	48 8b bc 24 b0 00 00 	mov    rdi,QWORD PTR [rsp+0xb0]
  40ba2b:	00 
  40ba2c:	48 c1 e0 02          	shl    rax,0x2
  40ba30:	c7 84 24 e0 00 00 00 	mov    DWORD PTR [rsp+0xe0],0x4
  40ba37:	04 00 00 00 
  40ba3b:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  40ba42:	00 
  40ba43:	89 b4 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],esi
  40ba4a:	4c 8d 0c 97          	lea    r9,[rdi+rdx*4]
  40ba4e:	4c 8b 5c 24 50       	mov    r11,QWORD PTR [rsp+0x50]
  40ba53:	48 8b bc 24 c0 00 00 	mov    rdi,QWORD PTR [rsp+0xc0]
  40ba5a:	00 
  40ba5b:	48 8b b4 24 c8 00 00 	mov    rsi,QWORD PTR [rsp+0xc8]
  40ba62:	00 
  40ba63:	8b 8c 24 b8 00 00 00 	mov    ecx,DWORD PTR [rsp+0xb8]
  40ba6a:	c5 7c 10 36          	vmovups ymm14,YMMWORD PTR [rsi]
  40ba6e:	c5 7c 10 6e 20       	vmovups ymm13,YMMWORD PTR [rsi+0x20]
  40ba73:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  40ba77:	c5 7c 10 5f 20       	vmovups ymm11,YMMWORD PTR [rdi+0x20]
  40ba7c:	c4 21 7c 10 14 ee    	vmovups ymm10,YMMWORD PTR [rsi+r13*8]
  40ba82:	c4 21 7c 10 4c ee 20 	vmovups ymm9,YMMWORD PTR [rsi+r13*8+0x20]
  40ba89:	c4 21 7c 10 04 ef    	vmovups ymm8,YMMWORD PTR [rdi+r13*8]
  40ba8f:	c4 a1 7c 10 7c ef 20 	vmovups ymm7,YMMWORD PTR [rdi+r13*8+0x20]
  40ba96:	c4 a1 7c 10 34 3e    	vmovups ymm6,YMMWORD PTR [rsi+r15*1]
  40ba9c:	c4 a1 7c 10 6c 3e 20 	vmovups ymm5,YMMWORD PTR [rsi+r15*1+0x20]
  40baa3:	c4 a1 7c 10 24 3f    	vmovups ymm4,YMMWORD PTR [rdi+r15*1]
  40baa9:	c4 a1 7c 10 5c 3f 20 	vmovups ymm3,YMMWORD PTR [rdi+r15*1+0x20]
  40bab0:	39 8c 24 d0 00 00 00 	cmp    DWORD PTR [rsp+0xd0],ecx
  40bab7:	0f 8d c0 00 00 00    	jge    40bb7d <compact_b128_s2+0x122d>
  40babd:	48 8b 84 24 e8 00 00 	mov    rax,QWORD PTR [rsp+0xe8]
  40bac4:	00 
  40bac5:	4d 8d 04 5b          	lea    r8,[r11+rbx*2]
  40bac9:	4a 8d 14 03          	lea    rdx,[rbx+r8*1]
  40bacd:	4a 8d 0c 18          	lea    rcx,[rax+r11*1]
  40bad1:	49 89 d2             	mov    r10,rdx
  40bad4:	48 01 da             	add    rdx,rbx
  40bad7:	48 29 ca             	sub    rdx,rcx
  40bada:	48 8b 84 24 98 00 00 	mov    rax,QWORD PTR [rsp+0x98]
  40bae1:	00 
  40bae2:	49 29 c8             	sub    r8,rcx
  40bae5:	49 29 ca             	sub    r10,rcx
  40bae8:	48 8d 0c 95 00 00 00 	lea    rcx,[rdx*4+0x0]
  40baef:	00 
  40baf0:	48 8b 94 24 a0 00 00 	mov    rdx,QWORD PTR [rsp+0xa0]
  40baf7:	00 
  40baf8:	4c 01 c8             	add    rax,r9
  40bafb:	49 c1 e0 02          	shl    r8,0x2
  40baff:	49 c1 e2 02          	shl    r10,0x2
  40bb03:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  40bb08:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  40bb0c:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  40bb11:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40bb16:	48 83 c2 40          	add    rdx,0x40
  40bb1a:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  40bb1f:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40bb24:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  40bb2a:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  40bb2f:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  40bb34:	c4 c2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [r14+rax*1]
  40bb3a:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  40bb3f:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  40bb44:	c4 c2 7d 18 14 00    	vbroadcastss ymm2,DWORD PTR [r8+rax*1]
  40bb4a:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  40bb4f:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  40bb54:	c4 c2 7d 18 14 02    	vbroadcastss ymm2,DWORD PTR [r10+rax*1]
  40bb5a:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  40bb5f:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  40bb64:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  40bb6a:	48 83 c0 04          	add    rax,0x4
  40bb6e:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  40bb73:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  40bb78:	49 39 c1             	cmp    r9,rax
  40bb7b:	75 8b                	jne    40bb08 <compact_b128_s2+0x11b8>
  40bb7d:	48 8b 84 24 00 01 00 	mov    rax,QWORD PTR [rsp+0x100]
  40bb84:	00 
  40bb85:	c5 7c 11 36          	vmovups YMMWORD PTR [rsi],ymm14
  40bb89:	c5 7c 11 6e 20       	vmovups YMMWORD PTR [rsi+0x20],ymm13
  40bb8e:	4c 03 9c 24 f8 00 00 	add    r11,QWORD PTR [rsp+0xf8]
  40bb95:	00 
  40bb96:	c5 7c 11 27          	vmovups YMMWORD PTR [rdi],ymm12
  40bb9a:	c5 7c 11 5f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm11
  40bb9f:	4c 03 8c 24 f0 00 00 	add    r9,QWORD PTR [rsp+0xf0]
  40bba6:	00 
  40bba7:	c4 21 7c 11 14 ee    	vmovups YMMWORD PTR [rsi+r13*8],ymm10
  40bbad:	c4 21 7c 11 4c ee 20 	vmovups YMMWORD PTR [rsi+r13*8+0x20],ymm9
  40bbb4:	c4 21 7c 11 04 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm8
  40bbba:	c4 a1 7c 11 7c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm7
  40bbc1:	c4 a1 7c 11 34 3e    	vmovups YMMWORD PTR [rsi+r15*1],ymm6
  40bbc7:	c4 a1 7c 11 6c 3e 20 	vmovups YMMWORD PTR [rsi+r15*1+0x20],ymm5
  40bbce:	c4 a1 7c 11 24 3f    	vmovups YMMWORD PTR [rdi+r15*1],ymm4
  40bbd4:	c4 a1 7c 11 5c 3f 20 	vmovups YMMWORD PTR [rdi+r15*1+0x20],ymm3
  40bbdb:	48 01 c6             	add    rsi,rax
  40bbde:	48 01 c7             	add    rdi,rax
  40bbe1:	ff 8c 24 e0 00 00 00 	dec    DWORD PTR [rsp+0xe0]
  40bbe8:	0f 85 75 fe ff ff    	jne    40ba63 <compact_b128_s2+0x1113>
  40bbee:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
  40bbf2:	48 83 6c 24 78 80    	sub    QWORD PTR [rsp+0x78],0xffffffffffffff80
  40bbf8:	48 81 84 24 a0 00 00 	add    QWORD PTR [rsp+0xa0],0x2000
  40bbff:	00 00 20 00 00 
  40bc04:	89 84 24 d0 00 00 00 	mov    DWORD PTR [rsp+0xd0],eax
  40bc0b:	39 84 24 e4 00 00 00 	cmp    DWORD PTR [rsp+0xe4],eax
  40bc12:	0f 8f df fd ff ff    	jg     40b9f7 <compact_b128_s2+0x10a7>
  40bc18:	48 8b 44 24 f8       	mov    rax,QWORD PTR [rsp-0x8]
  40bc1d:	48 8b 9c 24 90 00 00 	mov    rbx,QWORD PTR [rsp+0x90]
  40bc24:	00 
  40bc25:	48 03 84 24 a8 00 00 	add    rax,QWORD PTR [rsp+0xa8]
  40bc2c:	00 
  40bc2d:	48 89 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rax
  40bc34:	00 
  40bc35:	48 8b 44 24 b8       	mov    rax,QWORD PTR [rsp-0x48]
  40bc3a:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  40bc3f:	8b 84 24 e0 00 00 00 	mov    eax,DWORD PTR [rsp+0xe0]
  40bc46:	8b b4 24 e4 00 00 00 	mov    esi,DWORD PTR [rsp+0xe4]
  40bc4d:	8d b8 80 00 00 00    	lea    edi,[rax+0x80]
  40bc53:	39 fe                	cmp    esi,edi
  40bc55:	89 7c 24 70          	mov    DWORD PTR [rsp+0x70],edi
  40bc59:	0f 4e fe             	cmovle edi,esi
  40bc5c:	f7 d0                	not    eax
  40bc5e:	48 8b 4c 24 78       	mov    rcx,QWORD PTR [rsp+0x78]
  40bc63:	01 f8                	add    eax,edi
  40bc65:	48 8d 14 01          	lea    rdx,[rcx+rax*1]
  40bc69:	48 f7 d0             	not    rax
  40bc6c:	89 bc 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],edi
  40bc73:	48 c1 e0 02          	shl    rax,0x2
  40bc77:	48 8b bc 24 b0 00 00 	mov    rdi,QWORD PTR [rsp+0xb0]
  40bc7e:	00 
  40bc7f:	c7 84 24 d0 00 00 00 	mov    DWORD PTR [rsp+0xd0],0x4
  40bc86:	04 00 00 00 
  40bc8a:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  40bc91:	00 
  40bc92:	4c 8d 0c 97          	lea    r9,[rdi+rdx*4]
  40bc96:	4c 8b 5c 24 38       	mov    r11,QWORD PTR [rsp+0x38]
  40bc9b:	48 8b bc 24 c0 00 00 	mov    rdi,QWORD PTR [rsp+0xc0]
  40bca2:	00 
  40bca3:	48 8b b4 24 c8 00 00 	mov    rsi,QWORD PTR [rsp+0xc8]
  40bcaa:	00 
  40bcab:	8b 8c 24 b8 00 00 00 	mov    ecx,DWORD PTR [rsp+0xb8]
  40bcb2:	c5 7c 10 36          	vmovups ymm14,YMMWORD PTR [rsi]
  40bcb6:	c5 7c 10 6e 20       	vmovups ymm13,YMMWORD PTR [rsi+0x20]
  40bcbb:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  40bcbf:	c5 7c 10 5f 20       	vmovups ymm11,YMMWORD PTR [rdi+0x20]
  40bcc4:	c4 21 7c 10 14 ee    	vmovups ymm10,YMMWORD PTR [rsi+r13*8]
  40bcca:	c4 21 7c 10 4c ee 20 	vmovups ymm9,YMMWORD PTR [rsi+r13*8+0x20]
  40bcd1:	c4 21 7c 10 04 ef    	vmovups ymm8,YMMWORD PTR [rdi+r13*8]
  40bcd7:	c4 a1 7c 10 7c ef 20 	vmovups ymm7,YMMWORD PTR [rdi+r13*8+0x20]
  40bcde:	c4 a1 7c 10 34 3e    	vmovups ymm6,YMMWORD PTR [rsi+r15*1]
  40bce4:	c4 a1 7c 10 6c 3e 20 	vmovups ymm5,YMMWORD PTR [rsi+r15*1+0x20]
  40bceb:	c4 a1 7c 10 24 3f    	vmovups ymm4,YMMWORD PTR [rdi+r15*1]
  40bcf1:	c4 a1 7c 10 5c 3f 20 	vmovups ymm3,YMMWORD PTR [rdi+r15*1+0x20]
  40bcf8:	39 8c 24 e0 00 00 00 	cmp    DWORD PTR [rsp+0xe0],ecx
  40bcff:	0f 8d c0 00 00 00    	jge    40bdc5 <compact_b128_s2+0x1475>
  40bd05:	48 8b 84 24 e8 00 00 	mov    rax,QWORD PTR [rsp+0xe8]
  40bd0c:	00 
  40bd0d:	4d 8d 04 5b          	lea    r8,[r11+rbx*2]
  40bd11:	4a 8d 14 03          	lea    rdx,[rbx+r8*1]
  40bd15:	4a 8d 0c 18          	lea    rcx,[rax+r11*1]
  40bd19:	49 89 d2             	mov    r10,rdx
  40bd1c:	48 01 da             	add    rdx,rbx
  40bd1f:	48 29 ca             	sub    rdx,rcx
  40bd22:	48 8b 84 24 98 00 00 	mov    rax,QWORD PTR [rsp+0x98]
  40bd29:	00 
  40bd2a:	49 29 c8             	sub    r8,rcx
  40bd2d:	49 29 ca             	sub    r10,rcx
  40bd30:	48 8d 0c 95 00 00 00 	lea    rcx,[rdx*4+0x0]
  40bd37:	00 
  40bd38:	48 8b 94 24 a0 00 00 	mov    rdx,QWORD PTR [rsp+0xa0]
  40bd3f:	00 
  40bd40:	4c 01 c8             	add    rax,r9
  40bd43:	49 c1 e0 02          	shl    r8,0x2
  40bd47:	49 c1 e2 02          	shl    r10,0x2
  40bd4b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  40bd50:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  40bd54:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  40bd59:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40bd5e:	48 83 c2 40          	add    rdx,0x40
  40bd62:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  40bd67:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40bd6c:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  40bd72:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  40bd77:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  40bd7c:	c4 c2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [r14+rax*1]
  40bd82:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  40bd87:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  40bd8c:	c4 c2 7d 18 14 00    	vbroadcastss ymm2,DWORD PTR [r8+rax*1]
  40bd92:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  40bd97:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  40bd9c:	c4 c2 7d 18 14 02    	vbroadcastss ymm2,DWORD PTR [r10+rax*1]
  40bda2:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  40bda7:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  40bdac:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  40bdb2:	48 83 c0 04          	add    rax,0x4
  40bdb6:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  40bdbb:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  40bdc0:	49 39 c1             	cmp    r9,rax
  40bdc3:	75 8b                	jne    40bd50 <compact_b128_s2+0x1400>
  40bdc5:	48 8b 84 24 00 01 00 	mov    rax,QWORD PTR [rsp+0x100]
  40bdcc:	00 
  40bdcd:	c5 7c 11 36          	vmovups YMMWORD PTR [rsi],ymm14
  40bdd1:	c5 7c 11 6e 20       	vmovups YMMWORD PTR [rsi+0x20],ymm13
  40bdd6:	4c 03 9c 24 f8 00 00 	add    r11,QWORD PTR [rsp+0xf8]
  40bddd:	00 
  40bdde:	c5 7c 11 27          	vmovups YMMWORD PTR [rdi],ymm12
  40bde2:	c5 7c 11 5f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm11
  40bde7:	4c 03 8c 24 f0 00 00 	add    r9,QWORD PTR [rsp+0xf0]
  40bdee:	00 
  40bdef:	c4 21 7c 11 14 ee    	vmovups YMMWORD PTR [rsi+r13*8],ymm10
  40bdf5:	c4 21 7c 11 4c ee 20 	vmovups YMMWORD PTR [rsi+r13*8+0x20],ymm9
  40bdfc:	c4 21 7c 11 04 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm8
  40be02:	c4 a1 7c 11 7c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm7
  40be09:	c4 a1 7c 11 34 3e    	vmovups YMMWORD PTR [rsi+r15*1],ymm6
  40be0f:	c4 a1 7c 11 6c 3e 20 	vmovups YMMWORD PTR [rsi+r15*1+0x20],ymm5
  40be16:	c4 a1 7c 11 24 3f    	vmovups YMMWORD PTR [rdi+r15*1],ymm4
  40be1c:	c4 a1 7c 11 5c 3f 20 	vmovups YMMWORD PTR [rdi+r15*1+0x20],ymm3
  40be23:	48 01 c6             	add    rsi,rax
  40be26:	48 01 c7             	add    rdi,rax
  40be29:	ff 8c 24 d0 00 00 00 	dec    DWORD PTR [rsp+0xd0]
  40be30:	0f 85 75 fe ff ff    	jne    40bcab <compact_b128_s2+0x135b>
  40be36:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
  40be3a:	48 83 6c 24 78 80    	sub    QWORD PTR [rsp+0x78],0xffffffffffffff80
  40be40:	48 81 84 24 a0 00 00 	add    QWORD PTR [rsp+0xa0],0x2000
  40be47:	00 00 20 00 00 
  40be4c:	89 84 24 e0 00 00 00 	mov    DWORD PTR [rsp+0xe0],eax
  40be53:	39 84 24 e4 00 00 00 	cmp    DWORD PTR [rsp+0xe4],eax
  40be5a:	0f 8f df fd ff ff    	jg     40bc3f <compact_b128_s2+0x12ef>
  40be60:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
  40be67:	00 
  40be68:	48 8b 9c 24 90 00 00 	mov    rbx,QWORD PTR [rsp+0x90]
  40be6f:	00 
  40be70:	48 03 44 24 e8       	add    rax,QWORD PTR [rsp-0x18]
  40be75:	48 89 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rax
  40be7c:	00 
  40be7d:	48 8b 44 24 50       	mov    rax,QWORD PTR [rsp+0x50]
  40be82:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
  40be87:	8b 84 24 d0 00 00 00 	mov    eax,DWORD PTR [rsp+0xd0]
  40be8e:	8b bc 24 e4 00 00 00 	mov    edi,DWORD PTR [rsp+0xe4]
  40be95:	8d b0 80 00 00 00    	lea    esi,[rax+0x80]
  40be9b:	39 f7                	cmp    edi,esi
  40be9d:	89 74 24 70          	mov    DWORD PTR [rsp+0x70],esi
  40bea1:	0f 4e f7             	cmovle esi,edi
  40bea4:	f7 d0                	not    eax
  40bea6:	48 8b 4c 24 78       	mov    rcx,QWORD PTR [rsp+0x78]
  40beab:	01 f0                	add    eax,esi
  40bead:	48 8d 14 01          	lea    rdx,[rcx+rax*1]
  40beb1:	48 f7 d0             	not    rax
  40beb4:	48 8b bc 24 b0 00 00 	mov    rdi,QWORD PTR [rsp+0xb0]
  40bebb:	00 
  40bebc:	48 c1 e0 02          	shl    rax,0x2
  40bec0:	c7 84 24 b8 00 00 00 	mov    DWORD PTR [rsp+0xb8],0x4
  40bec7:	04 00 00 00 
  40becb:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
  40bed2:	00 
  40bed3:	89 b4 24 e0 00 00 00 	mov    DWORD PTR [rsp+0xe0],esi
  40beda:	4c 8d 0c 97          	lea    r9,[rdi+rdx*4]
  40bede:	4c 8b 5c 24 30       	mov    r11,QWORD PTR [rsp+0x30]
  40bee3:	48 8b bc 24 c0 00 00 	mov    rdi,QWORD PTR [rsp+0xc0]
  40beea:	00 
  40beeb:	48 8b b4 24 c8 00 00 	mov    rsi,QWORD PTR [rsp+0xc8]
  40bef2:	00 
  40bef3:	8b 8c 24 e0 00 00 00 	mov    ecx,DWORD PTR [rsp+0xe0]
  40befa:	c5 7c 10 36          	vmovups ymm14,YMMWORD PTR [rsi]
  40befe:	c5 7c 10 6e 20       	vmovups ymm13,YMMWORD PTR [rsi+0x20]
  40bf03:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  40bf07:	c5 7c 10 5f 20       	vmovups ymm11,YMMWORD PTR [rdi+0x20]
  40bf0c:	c4 21 7c 10 14 ee    	vmovups ymm10,YMMWORD PTR [rsi+r13*8]
  40bf12:	c4 21 7c 10 4c ee 20 	vmovups ymm9,YMMWORD PTR [rsi+r13*8+0x20]
  40bf19:	c4 21 7c 10 04 ef    	vmovups ymm8,YMMWORD PTR [rdi+r13*8]
  40bf1f:	c4 a1 7c 10 7c ef 20 	vmovups ymm7,YMMWORD PTR [rdi+r13*8+0x20]
  40bf26:	c4 a1 7c 10 34 3e    	vmovups ymm6,YMMWORD PTR [rsi+r15*1]
  40bf2c:	c4 a1 7c 10 6c 3e 20 	vmovups ymm5,YMMWORD PTR [rsi+r15*1+0x20]
  40bf33:	c4 a1 7c 10 24 3f    	vmovups ymm4,YMMWORD PTR [rdi+r15*1]
  40bf39:	c4 a1 7c 10 5c 3f 20 	vmovups ymm3,YMMWORD PTR [rdi+r15*1+0x20]
  40bf40:	39 8c 24 d0 00 00 00 	cmp    DWORD PTR [rsp+0xd0],ecx
  40bf47:	0f 8d c0 00 00 00    	jge    40c00d <compact_b128_s2+0x16bd>
  40bf4d:	48 8b 84 24 e8 00 00 	mov    rax,QWORD PTR [rsp+0xe8]
  40bf54:	00 
  40bf55:	4d 8d 04 5b          	lea    r8,[r11+rbx*2]
  40bf59:	4a 8d 14 03          	lea    rdx,[rbx+r8*1]
  40bf5d:	4a 8d 0c 18          	lea    rcx,[rax+r11*1]
  40bf61:	49 89 d2             	mov    r10,rdx
  40bf64:	48 01 da             	add    rdx,rbx
  40bf67:	48 29 ca             	sub    rdx,rcx
  40bf6a:	48 8b 84 24 98 00 00 	mov    rax,QWORD PTR [rsp+0x98]
  40bf71:	00 
  40bf72:	49 29 c8             	sub    r8,rcx
  40bf75:	49 29 ca             	sub    r10,rcx
  40bf78:	48 8d 0c 95 00 00 00 	lea    rcx,[rdx*4+0x0]
  40bf7f:	00 
  40bf80:	48 8b 94 24 a0 00 00 	mov    rdx,QWORD PTR [rsp+0xa0]
  40bf87:	00 
  40bf88:	4c 01 c8             	add    rax,r9
  40bf8b:	49 c1 e0 02          	shl    r8,0x2
  40bf8f:	49 c1 e2 02          	shl    r10,0x2
  40bf93:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  40bf98:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  40bf9c:	c5 fc 10 42 20       	vmovups ymm0,YMMWORD PTR [rdx+0x20]
  40bfa1:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  40bfa6:	48 83 c2 40          	add    rdx,0x40
  40bfaa:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  40bfaf:	c4 62 6d b8 e8       	vfmadd231ps ymm13,ymm2,ymm0
  40bfb4:	c4 c2 7d 18 14 04    	vbroadcastss ymm2,DWORD PTR [r12+rax*1]
  40bfba:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  40bfbf:	c4 62 6d b8 d8       	vfmadd231ps ymm11,ymm2,ymm0
  40bfc4:	c4 c2 7d 18 14 06    	vbroadcastss ymm2,DWORD PTR [r14+rax*1]
  40bfca:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  40bfcf:	c4 62 6d b8 c8       	vfmadd231ps ymm9,ymm2,ymm0
  40bfd4:	c4 c2 7d 18 14 00    	vbroadcastss ymm2,DWORD PTR [r8+rax*1]
  40bfda:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  40bfdf:	c4 e2 6d b8 f8       	vfmadd231ps ymm7,ymm2,ymm0
  40bfe4:	c4 c2 7d 18 14 02    	vbroadcastss ymm2,DWORD PTR [r10+rax*1]
  40bfea:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  40bfef:	c4 e2 6d b8 e8       	vfmadd231ps ymm5,ymm2,ymm0
  40bff4:	c4 e2 7d 18 14 01    	vbroadcastss ymm2,DWORD PTR [rcx+rax*1]
  40bffa:	48 83 c0 04          	add    rax,0x4
  40bffe:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  40c003:	c4 e2 6d b8 d8       	vfmadd231ps ymm3,ymm2,ymm0
  40c008:	49 39 c1             	cmp    r9,rax
  40c00b:	75 8b                	jne    40bf98 <compact_b128_s2+0x1648>
  40c00d:	48 8b 84 24 00 01 00 	mov    rax,QWORD PTR [rsp+0x100]
  40c014:	00 
  40c015:	c5 7c 11 36          	vmovups YMMWORD PTR [rsi],ymm14
  40c019:	c5 7c 11 6e 20       	vmovups YMMWORD PTR [rsi+0x20],ymm13
  40c01e:	4c 03 9c 24 f8 00 00 	add    r11,QWORD PTR [rsp+0xf8]
  40c025:	00 
  40c026:	c5 7c 11 27          	vmovups YMMWORD PTR [rdi],ymm12
  40c02a:	c5 7c 11 5f 20       	vmovups YMMWORD PTR [rdi+0x20],ymm11
  40c02f:	4c 03 8c 24 f0 00 00 	add    r9,QWORD PTR [rsp+0xf0]
  40c036:	00 
  40c037:	c4 21 7c 11 14 ee    	vmovups YMMWORD PTR [rsi+r13*8],ymm10
  40c03d:	c4 21 7c 11 4c ee 20 	vmovups YMMWORD PTR [rsi+r13*8+0x20],ymm9
  40c044:	c4 21 7c 11 04 ef    	vmovups YMMWORD PTR [rdi+r13*8],ymm8
  40c04a:	c4 a1 7c 11 7c ef 20 	vmovups YMMWORD PTR [rdi+r13*8+0x20],ymm7
  40c051:	c4 a1 7c 11 34 3e    	vmovups YMMWORD PTR [rsi+r15*1],ymm6
  40c057:	c4 a1 7c 11 6c 3e 20 	vmovups YMMWORD PTR [rsi+r15*1+0x20],ymm5
  40c05e:	c4 a1 7c 11 24 3f    	vmovups YMMWORD PTR [rdi+r15*1],ymm4
  40c064:	c4 a1 7c 11 5c 3f 20 	vmovups YMMWORD PTR [rdi+r15*1+0x20],ymm3
  40c06b:	48 01 c6             	add    rsi,rax
  40c06e:	48 01 c7             	add    rdi,rax
  40c071:	ff 8c 24 b8 00 00 00 	dec    DWORD PTR [rsp+0xb8]
  40c078:	0f 85 75 fe ff ff    	jne    40bef3 <compact_b128_s2+0x15a3>
  40c07e:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
  40c082:	48 83 6c 24 78 80    	sub    QWORD PTR [rsp+0x78],0xffffffffffffff80
  40c088:	48 81 84 24 a0 00 00 	add    QWORD PTR [rsp+0xa0],0x2000
  40c08f:	00 00 20 00 00 
  40c094:	89 84 24 d0 00 00 00 	mov    DWORD PTR [rsp+0xd0],eax
  40c09b:	39 84 24 e4 00 00 00 	cmp    DWORD PTR [rsp+0xe4],eax
  40c0a2:	0f 8f df fd ff ff    	jg     40be87 <compact_b128_s2+0x1537>
  40c0a8:	48 83 84 24 c8 00 00 	add    QWORD PTR [rsp+0xc8],0x40
  40c0af:	00 40 
  40c0b1:	48 8b 74 24 a0       	mov    rsi,QWORD PTR [rsp-0x60]
  40c0b6:	48 83 84 24 c0 00 00 	add    QWORD PTR [rsp+0xc0],0x40
  40c0bd:	00 40 
  40c0bf:	48 01 b4 24 a8 00 00 	add    QWORD PTR [rsp+0xa8],rsi
  40c0c6:	00 
  40c0c7:	48 8b 84 24 c8 00 00 	mov    rax,QWORD PTR [rsp+0xc8]
  40c0ce:	00 
  40c0cf:	48 3b 44 24 f0       	cmp    rax,QWORD PTR [rsp-0x10]
  40c0d4:	0f 85 ba ea ff ff    	jne    40ab94 <compact_b128_s2+0x244>
  40c0da:	c5 f8 77             	vzeroupper 
  40c0dd:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  40c0e1:	5b                   	pop    rbx
  40c0e2:	41 5c                	pop    r12
  40c0e4:	41 5d                	pop    r13
  40c0e6:	41 5e                	pop    r14
  40c0e8:	41 5f                	pop    r15
  40c0ea:	5d                   	pop    rbp
  40c0eb:	c3                   	ret    
  40c0ec:	c5 e0 57 db          	vxorps xmm3,xmm3,xmm3
  40c0f0:	31 c9                	xor    ecx,ecx
  40c0f2:	c5 fc 28 e3          	vmovaps ymm4,ymm3
  40c0f6:	c5 fc 28 eb          	vmovaps ymm5,ymm3
  40c0fa:	c5 fc 28 f3          	vmovaps ymm6,ymm3
  40c0fe:	c5 fc 28 fb          	vmovaps ymm7,ymm3
  40c102:	c5 7c 28 c3          	vmovaps ymm8,ymm3
  40c106:	c5 7c 28 cb          	vmovaps ymm9,ymm3
  40c10a:	c5 7c 28 d3          	vmovaps ymm10,ymm3
  40c10e:	c5 7c 28 db          	vmovaps ymm11,ymm3
  40c112:	c5 7c 28 e3          	vmovaps ymm12,ymm3
  40c116:	c5 7c 28 eb          	vmovaps ymm13,ymm3
  40c11a:	c5 7c 28 f3          	vmovaps ymm14,ymm3
  40c11e:	e9 4f eb ff ff       	jmp    40ac72 <compact_b128_s2+0x322>
  40c123:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40c12a:	00 00 00 00 
  40c12e:	66 90                	xchg   ax,ax

000000000040c130 <spatial_s2>:
  40c130:	55                   	push   rbp
  40c131:	48 89 e5             	mov    rbp,rsp
  40c134:	41 57                	push   r15
  40c136:	41 56                	push   r14
  40c138:	41 55                	push   r13
  40c13a:	41 54                	push   r12
  40c13c:	53                   	push   rbx
  40c13d:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  40c141:	48 83 ec 28          	sub    rsp,0x28
  40c145:	48 89 7c 24 a0       	mov    QWORD PTR [rsp-0x60],rdi
  40c14a:	89 4c 24 bc          	mov    DWORD PTR [rsp-0x44],ecx
  40c14e:	45 85 c0             	test   r8d,r8d
  40c151:	0f 8e 31 07 00 00    	jle    40c888 <spatial_s2+0x758>
  40c157:	48 63 c1             	movsxd rax,ecx
  40c15a:	4c 8d 3c c0          	lea    r15,[rax+rax*8]
  40c15e:	8d 41 ff             	lea    eax,[rcx-0x1]
  40c161:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  40c165:	48 8d 5c 86 24       	lea    rbx,[rsi+rax*4+0x24]
  40c16a:	41 8d 40 ff          	lea    eax,[r8-0x1]
  40c16e:	c1 e8 02             	shr    eax,0x2
  40c171:	48 8d 04 40          	lea    rax,[rax+rax*2]
  40c175:	48 c1 e0 07          	shl    rax,0x7
  40c179:	48 8d 84 02 80 01 00 	lea    rax,[rdx+rax*1+0x180]
  40c180:	00 
  40c181:	48 89 44 24 c0       	mov    QWORD PTR [rsp-0x40],rax
  40c186:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  40c18a:	4d 63 c9             	movsxd r9,r9d
  40c18d:	48 c1 e0 02          	shl    rax,0x2
  40c191:	48 01 c7             	add    rdi,rax
  40c194:	4d 89 ca             	mov    r10,r9
  40c197:	4c 0f af d0          	imul   r10,rax
  40c19b:	48 01 f8             	add    rax,rdi
  40c19e:	48 89 7c 24 a8       	mov    QWORD PTR [rsp-0x58],rdi
  40c1a3:	48 89 44 24 b0       	mov    QWORD PTR [rsp-0x50],rax
  40c1a8:	4d 89 fe             	mov    r14,r15
  40c1ab:	4e 8d 2c fe          	lea    r13,[rsi+r15*8]
  40c1af:	49 89 d3             	mov    r11,rdx
  40c1b2:	49 c1 e6 04          	shl    r14,0x4
  40c1b6:	49 89 f4             	mov    r12,rsi
  40c1b9:	49 c1 e7 02          	shl    r15,0x2
  40c1bd:	0f 1f 00             	nop    DWORD PTR [rax]
  40c1c0:	8b 44 24 bc          	mov    eax,DWORD PTR [rsp-0x44]
  40c1c4:	85 c0                	test   eax,eax
  40c1c6:	0f 8e cb 06 00 00    	jle    40c897 <spatial_s2+0x767>
  40c1cc:	c4 41 08 57 f6       	vxorps xmm14,xmm14,xmm14
  40c1d1:	48 8b 4c 24 a0       	mov    rcx,QWORD PTR [rsp-0x60]
  40c1d6:	48 8b 54 24 b0       	mov    rdx,QWORD PTR [rsp-0x50]
  40c1db:	48 8b 44 24 a8       	mov    rax,QWORD PTR [rsp-0x58]
  40c1e0:	4f 8d 0c 27          	lea    r9,[r15+r12*1]
  40c1e4:	4f 8d 04 2f          	lea    r8,[r15+r13*1]
  40c1e8:	4c 89 ef             	mov    rdi,r13
  40c1eb:	4c 89 e6             	mov    rsi,r12
  40c1ee:	c5 7c 29 f1          	vmovaps ymm1,ymm14
  40c1f2:	c5 7c 29 74 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm14
  40c1f8:	c4 41 7c 28 de       	vmovaps ymm11,ymm14
  40c1fd:	c5 7c 29 f0          	vmovaps ymm0,ymm14
  40c201:	c4 41 7c 28 d6       	vmovaps ymm10,ymm14
  40c206:	c5 7c 29 f2          	vmovaps ymm2,ymm14
  40c20a:	c5 7c 29 f3          	vmovaps ymm3,ymm14
  40c20e:	c5 7c 29 f4          	vmovaps ymm4,ymm14
  40c212:	c5 7c 29 f5          	vmovaps ymm5,ymm14
  40c216:	c5 7c 29 f6          	vmovaps ymm6,ymm14
  40c21a:	c4 41 7c 28 ee       	vmovaps ymm13,ymm14
  40c21f:	90                   	nop
  40c220:	c5 fc 10 39          	vmovups ymm7,YMMWORD PTR [rcx]
  40c224:	c5 7c 10 a1 80 00 00 	vmovups ymm12,YMMWORD PTR [rcx+0x80]
  40c22b:	00 
  40c22c:	c5 44 c6 49 20 88    	vshufps ymm9,ymm7,YMMWORD PTR [rcx+0x20],0x88
  40c232:	c5 fc 10 79 40       	vmovups ymm7,YMMWORD PTR [rcx+0x40]
  40c237:	c4 43 fd 01 c9 d8    	vpermpd ymm9,ymm9,0xd8
  40c23d:	c5 44 c6 41 60 88    	vshufps ymm8,ymm7,YMMWORD PTR [rcx+0x60],0x88
  40c243:	c5 fd 6f 3d 55 0a 00 	vmovdqa ymm7,YMMWORD PTR [rip+0xa55]        # 40cca0 <nvariants+0x80>
  40c24a:	00 
  40c24b:	c4 43 fd 01 c0 d8    	vpermpd ymm8,ymm8,0xd8
  40c251:	c4 e2 45 2c b9 a0 00 	vmaskmovps ymm7,ymm7,YMMWORD PTR [rcx+0xa0]
  40c258:	00 00 
  40c25a:	c5 9c c6 ff 88       	vshufps ymm7,ymm12,ymm7,0x88
  40c25f:	c4 62 7d 18 26       	vbroadcastss ymm12,DWORD PTR [rsi]
  40c264:	c4 e3 fd 01 ff d8    	vpermpd ymm7,ymm7,0xd8
  40c26a:	c4 c2 1d b8 e1       	vfmadd231ps ymm4,ymm12,ymm9
  40c26f:	c4 c2 1d b8 d8       	vfmadd231ps ymm3,ymm12,ymm8
  40c274:	c4 62 1d b8 ef       	vfmadd231ps ymm13,ymm12,ymm7
  40c279:	c4 42 7d 18 21       	vbroadcastss ymm12,DWORD PTR [r9]
  40c27e:	c4 62 7d 18 3f       	vbroadcastss ymm15,DWORD PTR [rdi]
  40c283:	c4 c2 1d b8 d1       	vfmadd231ps ymm2,ymm12,ymm9
  40c288:	c4 c2 1d b8 c8       	vfmadd231ps ymm1,ymm12,ymm8
  40c28d:	c4 62 2d 98 e7       	vfmadd132ps ymm12,ymm10,ymm7
  40c292:	c4 42 7d 18 10       	vbroadcastss ymm10,DWORD PTR [r8]
  40c297:	c4 c2 05 b8 c1       	vfmadd231ps ymm0,ymm15,ymm9
  40c29c:	c4 c2 2d b8 f0       	vfmadd231ps ymm6,ymm10,ymm8
  40c2a1:	c4 c2 05 b8 e8       	vfmadd231ps ymm5,ymm15,ymm8
  40c2a6:	c4 62 2d a8 4c 24 08 	vfmadd213ps ymm9,ymm10,YMMWORD PTR [rsp+0x8]
  40c2ad:	c4 62 25 98 ff       	vfmadd132ps ymm15,ymm11,ymm7
  40c2b2:	c4 c2 0d 98 fa       	vfmadd132ps ymm7,ymm14,ymm10
  40c2b7:	c5 7d 6f 15 e1 09 00 	vmovdqa ymm10,YMMWORD PTR [rip+0x9e1]        # 40cca0 <nvariants+0x80>
  40c2be:	00 
  40c2bf:	c5 7c 10 59 04       	vmovups ymm11,YMMWORD PTR [rcx+0x4]
  40c2c4:	c4 62 2d 2c b1 a4 00 	vmaskmovps ymm14,ymm10,YMMWORD PTR [rcx+0xa4]
  40c2cb:	00 00 
  40c2cd:	c5 7c 10 91 84 00 00 	vmovups ymm10,YMMWORD PTR [rcx+0x84]
  40c2d4:	00 
  40c2d5:	c5 7c 10 41 44       	vmovups ymm8,YMMWORD PTR [rcx+0x44]
  40c2da:	c4 41 2c c6 f6 88    	vshufps ymm14,ymm10,ymm14,0x88
  40c2e0:	c4 43 fd 01 d6 d8    	vpermpd ymm10,ymm14,0xd8
  40c2e6:	c4 62 7d 18 76 04    	vbroadcastss ymm14,DWORD PTR [rsi+0x4]
  40c2ec:	c5 24 c6 59 24 88    	vshufps ymm11,ymm11,YMMWORD PTR [rcx+0x24],0x88
  40c2f2:	c5 3c c6 41 64 88    	vshufps ymm8,ymm8,YMMWORD PTR [rcx+0x64],0x88
  40c2f8:	c4 43 fd 01 db d8    	vpermpd ymm11,ymm11,0xd8
  40c2fe:	c4 43 fd 01 c0 d8    	vpermpd ymm8,ymm8,0xd8
  40c304:	c4 c2 0d b8 e3       	vfmadd231ps ymm4,ymm14,ymm11
  40c309:	c4 c2 0d b8 d8       	vfmadd231ps ymm3,ymm14,ymm8
  40c30e:	c4 42 0d b8 ea       	vfmadd231ps ymm13,ymm14,ymm10
  40c313:	c4 42 7d 18 71 04    	vbroadcastss ymm14,DWORD PTR [r9+0x4]
  40c319:	48 83 c6 24          	add    rsi,0x24
  40c31d:	c4 c2 0d b8 d3       	vfmadd231ps ymm2,ymm14,ymm11
  40c322:	c4 c2 0d b8 c8       	vfmadd231ps ymm1,ymm14,ymm8
  40c327:	c4 42 0d b8 e2       	vfmadd231ps ymm12,ymm14,ymm10
  40c32c:	c4 62 7d 18 77 04    	vbroadcastss ymm14,DWORD PTR [rdi+0x4]
  40c332:	49 83 c1 24          	add    r9,0x24
  40c336:	c4 42 0d b8 fa       	vfmadd231ps ymm15,ymm14,ymm10
  40c33b:	c4 c2 0d b8 c3       	vfmadd231ps ymm0,ymm14,ymm11
  40c340:	c4 c2 0d b8 e8       	vfmadd231ps ymm5,ymm14,ymm8
  40c345:	c4 42 7d 18 70 04    	vbroadcastss ymm14,DWORD PTR [r8+0x4]
  40c34b:	48 83 c7 24          	add    rdi,0x24
  40c34f:	c4 42 0d b8 cb       	vfmadd231ps ymm9,ymm14,ymm11
  40c354:	c5 7d 6f 1d 44 09 00 	vmovdqa ymm11,YMMWORD PTR [rip+0x944]        # 40cca0 <nvariants+0x80>
  40c35b:	00 
  40c35c:	c4 42 4d 98 c6       	vfmadd132ps ymm8,ymm6,ymm14
  40c361:	c5 fc 10 71 08       	vmovups ymm6,YMMWORD PTR [rcx+0x8]
  40c366:	c4 42 45 98 f2       	vfmadd132ps ymm14,ymm7,ymm10
  40c36b:	c4 62 25 2c 91 a8 00 	vmaskmovps ymm10,ymm11,YMMWORD PTR [rcx+0xa8]
  40c372:	00 00 
  40c374:	c5 7c 10 99 88 00 00 	vmovups ymm11,YMMWORD PTR [rcx+0x88]
  40c37b:	00 
  40c37c:	c5 cc c6 79 28 88    	vshufps ymm7,ymm6,YMMWORD PTR [rcx+0x28],0x88
  40c382:	c5 fc 10 71 48       	vmovups ymm6,YMMWORD PTR [rcx+0x48]
  40c387:	c4 41 24 c6 d2 88    	vshufps ymm10,ymm11,ymm10,0x88
  40c38d:	c4 62 7d 18 5e e4    	vbroadcastss ymm11,DWORD PTR [rsi-0x1c]
  40c393:	c4 43 fd 01 d2 d8    	vpermpd ymm10,ymm10,0xd8
  40c399:	c4 e3 fd 01 ff d8    	vpermpd ymm7,ymm7,0xd8
  40c39f:	c5 cc c6 71 68 88    	vshufps ymm6,ymm6,YMMWORD PTR [rcx+0x68],0x88
  40c3a5:	c4 e3 fd 01 f6 d8    	vpermpd ymm6,ymm6,0xd8
  40c3ab:	c4 42 25 b8 ea       	vfmadd231ps ymm13,ymm11,ymm10
  40c3b0:	c4 e2 25 b8 e7       	vfmadd231ps ymm4,ymm11,ymm7
  40c3b5:	c4 e2 25 b8 de       	vfmadd231ps ymm3,ymm11,ymm6
  40c3ba:	c4 42 7d 18 59 e4    	vbroadcastss ymm11,DWORD PTR [r9-0x1c]
  40c3c0:	4c 01 d1             	add    rcx,r10
  40c3c3:	c4 42 25 b8 e2       	vfmadd231ps ymm12,ymm11,ymm10
  40c3c8:	c4 e2 25 b8 d7       	vfmadd231ps ymm2,ymm11,ymm7
  40c3cd:	c4 e2 25 b8 ce       	vfmadd231ps ymm1,ymm11,ymm6
  40c3d2:	c4 62 7d 18 5f e4    	vbroadcastss ymm11,DWORD PTR [rdi-0x1c]
  40c3d8:	49 83 c0 24          	add    r8,0x24
  40c3dc:	c4 e2 25 b8 c7       	vfmadd231ps ymm0,ymm11,ymm7
  40c3e1:	c4 e2 25 b8 ee       	vfmadd231ps ymm5,ymm11,ymm6
  40c3e6:	c4 42 05 98 da       	vfmadd132ps ymm11,ymm15,ymm10
  40c3eb:	c4 42 7d 18 78 e4    	vbroadcastss ymm15,DWORD PTR [r8-0x1c]
  40c3f1:	c4 c2 3d 98 f7       	vfmadd132ps ymm6,ymm8,ymm15
  40c3f6:	c4 c2 35 98 ff       	vfmadd132ps ymm7,ymm9,ymm15
  40c3fb:	c4 42 0d 98 fa       	vfmadd132ps ymm15,ymm14,ymm10
  40c400:	c5 7d 6f 15 98 08 00 	vmovdqa ymm10,YMMWORD PTR [rip+0x898]        # 40cca0 <nvariants+0x80>
  40c407:	00 
  40c408:	c5 7c 10 00          	vmovups ymm8,YMMWORD PTR [rax]
  40c40c:	c4 62 2d 2c b0 a0 00 	vmaskmovps ymm14,ymm10,YMMWORD PTR [rax+0xa0]
  40c413:	00 00 
  40c415:	c5 7c 10 90 80 00 00 	vmovups ymm10,YMMWORD PTR [rax+0x80]
  40c41c:	00 
  40c41d:	c5 3c c6 48 20 88    	vshufps ymm9,ymm8,YMMWORD PTR [rax+0x20],0x88
  40c423:	c5 7c 10 40 40       	vmovups ymm8,YMMWORD PTR [rax+0x40]
  40c428:	c4 41 2c c6 f6 88    	vshufps ymm14,ymm10,ymm14,0x88
  40c42e:	c4 62 7d 18 56 e8    	vbroadcastss ymm10,DWORD PTR [rsi-0x18]
  40c434:	c4 43 fd 01 c9 d8    	vpermpd ymm9,ymm9,0xd8
  40c43a:	c4 43 fd 01 f6 d8    	vpermpd ymm14,ymm14,0xd8
  40c440:	c5 3c c6 40 60 88    	vshufps ymm8,ymm8,YMMWORD PTR [rax+0x60],0x88
  40c446:	c4 43 fd 01 c0 d8    	vpermpd ymm8,ymm8,0xd8
  40c44c:	c4 c2 2d b8 e1       	vfmadd231ps ymm4,ymm10,ymm9
  40c451:	c4 c2 2d b8 d8       	vfmadd231ps ymm3,ymm10,ymm8
  40c456:	c4 42 15 98 d6       	vfmadd132ps ymm10,ymm13,ymm14
  40c45b:	c4 42 7d 18 69 e8    	vbroadcastss ymm13,DWORD PTR [r9-0x18]
  40c461:	c4 c2 15 b8 d1       	vfmadd231ps ymm2,ymm13,ymm9
  40c466:	c4 c2 15 b8 c8       	vfmadd231ps ymm1,ymm13,ymm8
  40c46b:	c4 42 1d 98 ee       	vfmadd132ps ymm13,ymm12,ymm14
  40c470:	c4 62 7d 18 67 e8    	vbroadcastss ymm12,DWORD PTR [rdi-0x18]
  40c476:	c4 c2 1d b8 c1       	vfmadd231ps ymm0,ymm12,ymm9
  40c47b:	c4 c2 1d b8 e8       	vfmadd231ps ymm5,ymm12,ymm8
  40c480:	c4 42 1d b8 de       	vfmadd231ps ymm11,ymm12,ymm14
  40c485:	c4 42 7d 18 60 e8    	vbroadcastss ymm12,DWORD PTR [r8-0x18]
  40c48b:	c4 42 4d 98 c4       	vfmadd132ps ymm8,ymm6,ymm12
  40c490:	c4 c2 1d b8 f9       	vfmadd231ps ymm7,ymm12,ymm9
  40c495:	c4 42 05 98 e6       	vfmadd132ps ymm12,ymm15,ymm14
  40c49a:	c5 7d 6f 3d fe 07 00 	vmovdqa ymm15,YMMWORD PTR [rip+0x7fe]        # 40cca0 <nvariants+0x80>
  40c4a1:	00 
  40c4a2:	c5 fc 10 70 04       	vmovups ymm6,YMMWORD PTR [rax+0x4]
  40c4a7:	c4 62 05 2c b0 a4 00 	vmaskmovps ymm14,ymm15,YMMWORD PTR [rax+0xa4]
  40c4ae:	00 00 
  40c4b0:	c5 7c 10 b8 84 00 00 	vmovups ymm15,YMMWORD PTR [rax+0x84]
  40c4b7:	00 
  40c4b8:	c5 4c c6 48 24 88    	vshufps ymm9,ymm6,YMMWORD PTR [rax+0x24],0x88
  40c4be:	c5 fc 10 70 44       	vmovups ymm6,YMMWORD PTR [rax+0x44]
  40c4c3:	c4 41 04 c6 f6 88    	vshufps ymm14,ymm15,ymm14,0x88
  40c4c9:	c4 62 7d 18 7e ec    	vbroadcastss ymm15,DWORD PTR [rsi-0x14]
  40c4cf:	c4 43 fd 01 c9 d8    	vpermpd ymm9,ymm9,0xd8
  40c4d5:	c4 43 fd 01 f6 d8    	vpermpd ymm14,ymm14,0xd8
  40c4db:	c5 cc c6 70 64 88    	vshufps ymm6,ymm6,YMMWORD PTR [rax+0x64],0x88
  40c4e1:	c4 e3 fd 01 f6 d8    	vpermpd ymm6,ymm6,0xd8
  40c4e7:	c4 c2 05 b8 e1       	vfmadd231ps ymm4,ymm15,ymm9
  40c4ec:	c4 e2 05 b8 de       	vfmadd231ps ymm3,ymm15,ymm6
  40c4f1:	c4 42 2d 98 fe       	vfmadd132ps ymm15,ymm10,ymm14
  40c4f6:	c4 42 7d 18 51 ec    	vbroadcastss ymm10,DWORD PTR [r9-0x14]
  40c4fc:	c4 c2 2d b8 d1       	vfmadd231ps ymm2,ymm10,ymm9
  40c501:	c4 e2 2d b8 ce       	vfmadd231ps ymm1,ymm10,ymm6
  40c506:	c4 42 15 98 d6       	vfmadd132ps ymm10,ymm13,ymm14
  40c50b:	c4 62 7d 18 6f ec    	vbroadcastss ymm13,DWORD PTR [rdi-0x14]
  40c511:	c4 c2 15 b8 c1       	vfmadd231ps ymm0,ymm13,ymm9
  40c516:	c4 e2 15 b8 ee       	vfmadd231ps ymm5,ymm13,ymm6
  40c51b:	c4 42 15 b8 de       	vfmadd231ps ymm11,ymm13,ymm14
  40c520:	c4 42 7d 18 68 ec    	vbroadcastss ymm13,DWORD PTR [r8-0x14]
  40c526:	c4 c2 3d 98 f5       	vfmadd132ps ymm6,ymm8,ymm13
  40c52b:	c4 c2 15 b8 f9       	vfmadd231ps ymm7,ymm13,ymm9
  40c530:	c4 42 1d 98 ee       	vfmadd132ps ymm13,ymm12,ymm14
  40c535:	c5 7c 10 60 08       	vmovups ymm12,YMMWORD PTR [rax+0x8]
  40c53a:	c5 1c c6 48 28 88    	vshufps ymm9,ymm12,YMMWORD PTR [rax+0x28],0x88
  40c540:	c5 7c 10 60 48       	vmovups ymm12,YMMWORD PTR [rax+0x48]
  40c545:	c4 43 fd 01 c9 d8    	vpermpd ymm9,ymm9,0xd8
  40c54b:	c5 1c c6 40 68 88    	vshufps ymm8,ymm12,YMMWORD PTR [rax+0x68],0x88
  40c551:	c5 7d 6f 25 47 07 00 	vmovdqa ymm12,YMMWORD PTR [rip+0x747]        # 40cca0 <nvariants+0x80>
  40c558:	00 
  40c559:	c4 43 fd 01 c0 d8    	vpermpd ymm8,ymm8,0xd8
  40c55f:	c4 62 1d 2c b0 a8 00 	vmaskmovps ymm14,ymm12,YMMWORD PTR [rax+0xa8]
  40c566:	00 00 
  40c568:	c5 7c 10 a0 88 00 00 	vmovups ymm12,YMMWORD PTR [rax+0x88]
  40c56f:	00 
  40c570:	4c 01 d0             	add    rax,r10
  40c573:	c4 41 1c c6 f6 88    	vshufps ymm14,ymm12,ymm14,0x88
  40c579:	c4 62 7d 18 66 f0    	vbroadcastss ymm12,DWORD PTR [rsi-0x10]
  40c57f:	c4 43 fd 01 f6 d8    	vpermpd ymm14,ymm14,0xd8
  40c585:	c4 c2 1d b8 e1       	vfmadd231ps ymm4,ymm12,ymm9
  40c58a:	c4 c2 1d b8 d8       	vfmadd231ps ymm3,ymm12,ymm8
  40c58f:	c4 42 05 98 e6       	vfmadd132ps ymm12,ymm15,ymm14
  40c594:	c4 42 7d 18 79 f0    	vbroadcastss ymm15,DWORD PTR [r9-0x10]
  40c59a:	c4 c2 05 b8 d1       	vfmadd231ps ymm2,ymm15,ymm9
  40c59f:	c4 c2 05 b8 c8       	vfmadd231ps ymm1,ymm15,ymm8
  40c5a4:	c4 42 2d 98 fe       	vfmadd132ps ymm15,ymm10,ymm14
  40c5a9:	c4 62 7d 18 57 f0    	vbroadcastss ymm10,DWORD PTR [rdi-0x10]
  40c5af:	c4 c2 2d b8 c1       	vfmadd231ps ymm0,ymm10,ymm9
  40c5b4:	c4 c2 2d b8 e8       	vfmadd231ps ymm5,ymm10,ymm8
  40c5b9:	c4 42 2d b8 de       	vfmadd231ps ymm11,ymm10,ymm14
  40c5be:	c4 42 7d 18 50 f0    	vbroadcastss ymm10,DWORD PTR [r8-0x10]
  40c5c4:	c4 c2 2d b8 f9       	vfmadd231ps ymm7,ymm10,ymm9
  40c5c9:	c4 42 4d 98 c2       	vfmadd132ps ymm8,ymm6,ymm10
  40c5ce:	c4 42 15 98 d6       	vfmadd132ps ymm10,ymm13,ymm14
  40c5d3:	c5 7c 10 6a 40       	vmovups ymm13,YMMWORD PTR [rdx+0x40]
  40c5d8:	c5 fc 10 32          	vmovups ymm6,YMMWORD PTR [rdx]
  40c5dc:	c5 14 c6 4a 60 88    	vshufps ymm9,ymm13,YMMWORD PTR [rdx+0x60],0x88
  40c5e2:	c5 7d 6f 2d b6 06 00 	vmovdqa ymm13,YMMWORD PTR [rip+0x6b6]        # 40cca0 <nvariants+0x80>
  40c5e9:	00 
  40c5ea:	c4 43 fd 01 c9 d8    	vpermpd ymm9,ymm9,0xd8
  40c5f0:	c4 62 15 2c b2 a0 00 	vmaskmovps ymm14,ymm13,YMMWORD PTR [rdx+0xa0]
  40c5f7:	00 00 
  40c5f9:	c5 7c 10 aa 80 00 00 	vmovups ymm13,YMMWORD PTR [rdx+0x80]
  40c600:	00 
  40c601:	c5 cc c6 72 20 88    	vshufps ymm6,ymm6,YMMWORD PTR [rdx+0x20],0x88
  40c607:	c4 41 14 c6 f6 88    	vshufps ymm14,ymm13,ymm14,0x88
  40c60d:	c4 62 7d 18 6e f4    	vbroadcastss ymm13,DWORD PTR [rsi-0xc]
  40c613:	c4 e3 fd 01 f6 d8    	vpermpd ymm6,ymm6,0xd8
  40c619:	c4 43 fd 01 f6 d8    	vpermpd ymm14,ymm14,0xd8
  40c61f:	c4 e2 15 b8 e6       	vfmadd231ps ymm4,ymm13,ymm6
  40c624:	c4 c2 15 b8 d9       	vfmadd231ps ymm3,ymm13,ymm9
  40c629:	c4 42 1d 98 ee       	vfmadd132ps ymm13,ymm12,ymm14
  40c62e:	c4 42 7d 18 61 f4    	vbroadcastss ymm12,DWORD PTR [r9-0xc]
  40c634:	c4 e2 1d b8 d6       	vfmadd231ps ymm2,ymm12,ymm6
  40c639:	c4 c2 1d b8 c9       	vfmadd231ps ymm1,ymm12,ymm9
  40c63e:	c4 42 05 98 e6       	vfmadd132ps ymm12,ymm15,ymm14
  40c643:	c4 62 7d 18 7f f4    	vbroadcastss ymm15,DWORD PTR [rdi-0xc]
  40c649:	c4 e2 05 b8 c6       	vfmadd231ps ymm0,ymm15,ymm6
  40c64e:	c4 c2 05 b8 e9       	vfmadd231ps ymm5,ymm15,ymm9
  40c653:	c4 42 05 b8 de       	vfmadd231ps ymm11,ymm15,ymm14
  40c658:	c4 42 7d 18 78 f4    	vbroadcastss ymm15,DWORD PTR [r8-0xc]
  40c65e:	c4 c2 45 98 f7       	vfmadd132ps ymm6,ymm7,ymm15
  40c663:	c5 7c 29 cf          	vmovaps ymm7,ymm9
  40c667:	c4 c2 3d 98 ff       	vfmadd132ps ymm7,ymm8,ymm15
  40c66c:	c4 42 2d 98 f7       	vfmadd132ps ymm14,ymm10,ymm15
  40c671:	c5 7c 10 7a 04       	vmovups ymm15,YMMWORD PTR [rdx+0x4]
  40c676:	c5 fc 29 74 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm6
  40c67c:	c5 04 c6 4a 24 88    	vshufps ymm9,ymm15,YMMWORD PTR [rdx+0x24],0x88
  40c682:	c5 7c 10 7a 44       	vmovups ymm15,YMMWORD PTR [rdx+0x44]
  40c687:	c5 fc 29 7c 24 e8    	vmovaps YMMWORD PTR [rsp-0x18],ymm7
  40c68d:	c5 84 c6 72 64 88    	vshufps ymm6,ymm15,YMMWORD PTR [rdx+0x64],0x88
  40c693:	c5 7d 6f 3d 05 06 00 	vmovdqa ymm15,YMMWORD PTR [rip+0x605]        # 40cca0 <nvariants+0x80>
  40c69a:	00 
  40c69b:	c4 62 7d 18 46 f8    	vbroadcastss ymm8,DWORD PTR [rsi-0x8]
  40c6a1:	c4 e2 05 2c ba a4 00 	vmaskmovps ymm7,ymm15,YMMWORD PTR [rdx+0xa4]
  40c6a8:	00 00 
  40c6aa:	c5 7c 10 ba 84 00 00 	vmovups ymm15,YMMWORD PTR [rdx+0x84]
  40c6b1:	00 
  40c6b2:	c4 43 fd 01 c9 d8    	vpermpd ymm9,ymm9,0xd8
  40c6b8:	c5 84 c6 ff 88       	vshufps ymm7,ymm15,ymm7,0x88
  40c6bd:	c4 62 7d 18 7f f8    	vbroadcastss ymm15,DWORD PTR [rdi-0x8]
  40c6c3:	c4 e3 fd 01 f6 d8    	vpermpd ymm6,ymm6,0xd8
  40c6c9:	c4 e3 fd 01 ff d8    	vpermpd ymm7,ymm7,0xd8
  40c6cf:	c4 42 7d 18 51 f8    	vbroadcastss ymm10,DWORD PTR [r9-0x8]
  40c6d5:	c4 c2 3d b8 e1       	vfmadd231ps ymm4,ymm8,ymm9
  40c6da:	c4 e2 3d b8 de       	vfmadd231ps ymm3,ymm8,ymm6
  40c6df:	c4 62 3d b8 ef       	vfmadd231ps ymm13,ymm8,ymm7
  40c6e4:	c4 c2 05 b8 c1       	vfmadd231ps ymm0,ymm15,ymm9
  40c6e9:	c4 e2 05 b8 ee       	vfmadd231ps ymm5,ymm15,ymm6
  40c6ee:	c4 62 05 b8 df       	vfmadd231ps ymm11,ymm15,ymm7
  40c6f3:	c5 7c 28 44 24 08    	vmovaps ymm8,YMMWORD PTR [rsp+0x8]
  40c6f9:	c4 42 7d 18 78 f8    	vbroadcastss ymm15,DWORD PTR [r8-0x8]
  40c6ff:	c4 c2 2d b8 d1       	vfmadd231ps ymm2,ymm10,ymm9
  40c704:	c4 42 05 b8 c1       	vfmadd231ps ymm8,ymm15,ymm9
  40c709:	c5 7c 28 ce          	vmovaps ymm9,ymm6
  40c70d:	c4 62 05 a8 4c 24 e8 	vfmadd213ps ymm9,ymm15,YMMWORD PTR [rsp-0x18]
  40c714:	c4 62 0d 98 ff       	vfmadd132ps ymm15,ymm14,ymm7
  40c719:	c4 62 2d b8 e7       	vfmadd231ps ymm12,ymm10,ymm7
  40c71e:	c5 fc 10 7a 08       	vmovups ymm7,YMMWORD PTR [rdx+0x8]
  40c723:	c4 e2 2d b8 ce       	vfmadd231ps ymm1,ymm10,ymm6
  40c728:	c5 7c 29 4c 24 e8    	vmovaps YMMWORD PTR [rsp-0x18],ymm9
  40c72e:	c5 7c 29 7c 24 c8    	vmovaps YMMWORD PTR [rsp-0x38],ymm15
  40c734:	c5 44 c6 4a 28 88    	vshufps ymm9,ymm7,YMMWORD PTR [rdx+0x28],0x88
  40c73a:	c5 fc 10 7a 48       	vmovups ymm7,YMMWORD PTR [rdx+0x48]
  40c73f:	c5 7c 10 92 88 00 00 	vmovups ymm10,YMMWORD PTR [rdx+0x88]
  40c746:	00 
  40c747:	c5 c4 c6 72 68 88    	vshufps ymm6,ymm7,YMMWORD PTR [rdx+0x68],0x88
  40c74d:	c5 fd 6f 3d 4b 05 00 	vmovdqa ymm7,YMMWORD PTR [rip+0x54b]        # 40cca0 <nvariants+0x80>
  40c754:	00 
  40c755:	c4 43 fd 01 c9 d8    	vpermpd ymm9,ymm9,0xd8
  40c75b:	c4 e2 45 2c ba a8 00 	vmaskmovps ymm7,ymm7,YMMWORD PTR [rdx+0xa8]
  40c762:	00 00 
  40c764:	c5 ac c6 ff 88       	vshufps ymm7,ymm10,ymm7,0x88
  40c769:	c4 62 7d 18 56 fc    	vbroadcastss ymm10,DWORD PTR [rsi-0x4]
  40c76f:	c4 e3 fd 01 f6 d8    	vpermpd ymm6,ymm6,0xd8
  40c775:	c4 e3 fd 01 ff d8    	vpermpd ymm7,ymm7,0xd8
  40c77b:	c4 e2 2d b8 de       	vfmadd231ps ymm3,ymm10,ymm6
  40c780:	c4 c2 2d b8 e1       	vfmadd231ps ymm4,ymm10,ymm9
  40c785:	c4 62 2d b8 ef       	vfmadd231ps ymm13,ymm10,ymm7
  40c78a:	c4 42 7d 18 51 fc    	vbroadcastss ymm10,DWORD PTR [r9-0x4]
  40c790:	c4 42 7d 18 70 fc    	vbroadcastss ymm14,DWORD PTR [r8-0x4]
  40c796:	c4 e2 2d b8 ce       	vfmadd231ps ymm1,ymm10,ymm6
  40c79b:	c4 c2 2d b8 d1       	vfmadd231ps ymm2,ymm10,ymm9
  40c7a0:	c4 62 1d 98 d7       	vfmadd132ps ymm10,ymm12,ymm7
  40c7a5:	c4 41 7c 28 e1       	vmovaps ymm12,ymm9
  40c7aa:	c4 42 3d 98 e6       	vfmadd132ps ymm12,ymm8,ymm14
  40c7af:	c4 62 7d 18 7f fc    	vbroadcastss ymm15,DWORD PTR [rdi-0x4]
  40c7b5:	4c 01 d2             	add    rdx,r10
  40c7b8:	c4 e2 05 b8 ee       	vfmadd231ps ymm5,ymm15,ymm6
  40c7bd:	c4 c2 05 b8 c1       	vfmadd231ps ymm0,ymm15,ymm9
  40c7c2:	c4 e2 0d a8 74 24 e8 	vfmadd213ps ymm6,ymm14,YMMWORD PTR [rsp-0x18]
  40c7c9:	c4 62 05 b8 df       	vfmadd231ps ymm11,ymm15,ymm7
  40c7ce:	c5 7c 29 64 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm12
  40c7d4:	c4 62 45 a8 74 24 c8 	vfmadd213ps ymm14,ymm7,YMMWORD PTR [rsp-0x38]
  40c7db:	48 39 f3             	cmp    rbx,rsi
  40c7de:	0f 85 3c fa ff ff    	jne    40c220 <spatial_s2+0xf0>
  40c7e4:	c5 fc 28 fe          	vmovaps ymm7,ymm6
  40c7e8:	c5 fc 28 f5          	vmovaps ymm6,ymm5
  40c7ec:	c4 41 7c 28 e5       	vmovaps ymm12,ymm13
  40c7f1:	c5 fc 28 ec          	vmovaps ymm5,ymm4
  40c7f5:	c5 fc 28 e3          	vmovaps ymm4,ymm3
  40c7f9:	c5 fc 28 da          	vmovaps ymm3,ymm2
  40c7fd:	c5 fc 28 d1          	vmovaps ymm2,ymm1
  40c801:	c5 fc 28 ce          	vmovaps ymm1,ymm6
  40c805:	c4 c1 7c 11 83 c0 00 	vmovups YMMWORD PTR [r11+0xc0],ymm0
  40c80c:	00 00 
  40c80e:	c5 fc 28 44 24 08    	vmovaps ymm0,YMMWORD PTR [rsp+0x8]
  40c814:	c4 c1 7c 11 2b       	vmovups YMMWORD PTR [r11],ymm5
  40c819:	c4 c1 7c 11 63 20    	vmovups YMMWORD PTR [r11+0x20],ymm4
  40c81f:	c4 41 7c 11 63 40    	vmovups YMMWORD PTR [r11+0x40],ymm12
  40c825:	c4 c1 7c 11 5b 60    	vmovups YMMWORD PTR [r11+0x60],ymm3
  40c82b:	c4 c1 7c 11 93 80 00 	vmovups YMMWORD PTR [r11+0x80],ymm2
  40c832:	00 00 
  40c834:	c4 41 7c 11 93 a0 00 	vmovups YMMWORD PTR [r11+0xa0],ymm10
  40c83b:	00 00 
  40c83d:	c4 c1 7c 11 8b e0 00 	vmovups YMMWORD PTR [r11+0xe0],ymm1
  40c844:	00 00 
  40c846:	c4 41 7c 11 9b 00 01 	vmovups YMMWORD PTR [r11+0x100],ymm11
  40c84d:	00 00 
  40c84f:	c4 c1 7c 11 83 20 01 	vmovups YMMWORD PTR [r11+0x120],ymm0
  40c856:	00 00 
  40c858:	c4 c1 7c 11 bb 40 01 	vmovups YMMWORD PTR [r11+0x140],ymm7
  40c85f:	00 00 
  40c861:	c4 41 7c 11 b3 60 01 	vmovups YMMWORD PTR [r11+0x160],ymm14
  40c868:	00 00 
  40c86a:	49 81 c3 80 01 00 00 	add    r11,0x180
  40c871:	4d 01 f4             	add    r12,r14
  40c874:	4d 01 f5             	add    r13,r14
  40c877:	4c 01 f3             	add    rbx,r14
  40c87a:	4c 39 5c 24 c0       	cmp    QWORD PTR [rsp-0x40],r11
  40c87f:	0f 85 3b f9 ff ff    	jne    40c1c0 <spatial_s2+0x90>
  40c885:	c5 f8 77             	vzeroupper 
  40c888:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  40c88c:	5b                   	pop    rbx
  40c88d:	41 5c                	pop    r12
  40c88f:	41 5d                	pop    r13
  40c891:	41 5e                	pop    r14
  40c893:	41 5f                	pop    r15
  40c895:	5d                   	pop    rbp
  40c896:	c3                   	ret    
  40c897:	c4 41 08 57 f6       	vxorps xmm14,xmm14,xmm14
  40c89c:	c5 7c 29 f7          	vmovaps ymm7,ymm14
  40c8a0:	c5 7c 29 f2          	vmovaps ymm2,ymm14
  40c8a4:	c5 7c 29 74 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm14
  40c8aa:	c4 41 7c 28 de       	vmovaps ymm11,ymm14
  40c8af:	c5 7c 29 f1          	vmovaps ymm1,ymm14
  40c8b3:	c5 7c 29 f0          	vmovaps ymm0,ymm14
  40c8b7:	c4 41 7c 28 d6       	vmovaps ymm10,ymm14
  40c8bc:	c5 7c 29 f3          	vmovaps ymm3,ymm14
  40c8c0:	c4 41 7c 28 e6       	vmovaps ymm12,ymm14
  40c8c5:	c5 7c 29 f4          	vmovaps ymm4,ymm14
  40c8c9:	c5 7c 29 f5          	vmovaps ymm5,ymm14
  40c8cd:	e9 33 ff ff ff       	jmp    40c805 <spatial_s2+0x6d5>
  40c8d2:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  40c8d9:	00 00 00 
  40c8dc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

000000000040c8e0 <__libc_csu_init>:
  40c8e0:	f3 0f 1e fa          	endbr64 
  40c8e4:	41 57                	push   r15
  40c8e6:	49 89 d7             	mov    r15,rdx
  40c8e9:	41 56                	push   r14
  40c8eb:	49 89 f6             	mov    r14,rsi
  40c8ee:	41 55                	push   r13
  40c8f0:	41 89 fd             	mov    r13d,edi
  40c8f3:	41 54                	push   r12
  40c8f5:	4c 8d 25 f4 14 20 00 	lea    r12,[rip+0x2014f4]        # 60ddf0 <__frame_dummy_init_array_entry>
  40c8fc:	55                   	push   rbp
  40c8fd:	48 8d 2d f4 14 20 00 	lea    rbp,[rip+0x2014f4]        # 60ddf8 <__init_array_end>
  40c904:	53                   	push   rbx
  40c905:	4c 29 e5             	sub    rbp,r12
  40c908:	48 83 ec 08          	sub    rsp,0x8
  40c90c:	e8 0f 3f ff ff       	call   400820 <_init>
  40c911:	48 c1 fd 03          	sar    rbp,0x3
  40c915:	74 1f                	je     40c936 <__libc_csu_init+0x56>
  40c917:	31 db                	xor    ebx,ebx
  40c919:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  40c920:	4c 89 fa             	mov    rdx,r15
  40c923:	4c 89 f6             	mov    rsi,r14
  40c926:	44 89 ef             	mov    edi,r13d
  40c929:	41 ff 14 dc          	call   QWORD PTR [r12+rbx*8]
  40c92d:	48 83 c3 01          	add    rbx,0x1
  40c931:	48 39 dd             	cmp    rbp,rbx
  40c934:	75 ea                	jne    40c920 <__libc_csu_init+0x40>
  40c936:	48 83 c4 08          	add    rsp,0x8
  40c93a:	5b                   	pop    rbx
  40c93b:	5d                   	pop    rbp
  40c93c:	41 5c                	pop    r12
  40c93e:	41 5d                	pop    r13
  40c940:	41 5e                	pop    r14
  40c942:	41 5f                	pop    r15
  40c944:	c3                   	ret    

000000000040c945 <.annobin___libc_csu_fini.start>:
  40c945:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40c94c:	00 00 00 00 

000000000040c950 <__libc_csu_fini>:
  40c950:	f3 0f 1e fa          	endbr64 
  40c954:	c3                   	ret    

Disassembly of section .fini:

000000000040c958 <_fini>:
  40c958:	f3 0f 1e fa          	endbr64 
  40c95c:	48 83 ec 08          	sub    rsp,0x8
  40c960:	48 83 c4 08          	add    rsp,0x8
  40c964:	c3                   	ret    
