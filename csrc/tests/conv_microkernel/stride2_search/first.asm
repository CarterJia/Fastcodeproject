
/afs/ece/usr/czhou5/Private/18645/project/Fastcodeproject/csrc/tests/conv_microkernel/stride2_search/bench:     file format elf64-x86-64


Disassembly of section .init:

0000000000400740 <_init>:
  400740:	f3 0f 1e fa          	endbr64 
  400744:	48 83 ec 08          	sub    rsp,0x8
  400748:	48 8b 05 a1 28 21 00 	mov    rax,QWORD PTR [rip+0x2128a1]        # 612ff0 <__gmon_start__@Base>
  40074f:	48 85 c0             	test   rax,rax
  400752:	74 02                	je     400756 <_init+0x16>
  400754:	ff d0                	call   rax
  400756:	48 83 c4 08          	add    rsp,0x8
  40075a:	c3                   	ret    

Disassembly of section .plt:

0000000000400760 <.plt>:
  400760:	ff 35 a2 28 21 00    	push   QWORD PTR [rip+0x2128a2]        # 613008 <_GLOBAL_OFFSET_TABLE_+0x8>
  400766:	ff 25 a4 28 21 00    	jmp    QWORD PTR [rip+0x2128a4]        # 613010 <_GLOBAL_OFFSET_TABLE_+0x10>
  40076c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000000400770 <getenv@plt>:
  400770:	ff 25 a2 28 21 00    	jmp    QWORD PTR [rip+0x2128a2]        # 613018 <getenv@GLIBC_2.2.5>
  400776:	68 00 00 00 00       	push   0x0
  40077b:	e9 e0 ff ff ff       	jmp    400760 <.plt>

0000000000400780 <free@plt>:
  400780:	ff 25 9a 28 21 00    	jmp    QWORD PTR [rip+0x21289a]        # 613020 <free@GLIBC_2.2.5>
  400786:	68 01 00 00 00       	push   0x1
  40078b:	e9 d0 ff ff ff       	jmp    400760 <.plt>

0000000000400790 <puts@plt>:
  400790:	ff 25 92 28 21 00    	jmp    QWORD PTR [rip+0x212892]        # 613028 <puts@GLIBC_2.2.5>
  400796:	68 02 00 00 00       	push   0x2
  40079b:	e9 c0 ff ff ff       	jmp    400760 <.plt>

00000000004007a0 <strtod@plt>:
  4007a0:	ff 25 8a 28 21 00    	jmp    QWORD PTR [rip+0x21288a]        # 613030 <strtod@GLIBC_2.2.5>
  4007a6:	68 03 00 00 00       	push   0x3
  4007ab:	e9 b0 ff ff ff       	jmp    400760 <.plt>

00000000004007b0 <clock_gettime@plt>:
  4007b0:	ff 25 82 28 21 00    	jmp    QWORD PTR [rip+0x212882]        # 613038 <clock_gettime@GLIBC_2.17>
  4007b6:	68 04 00 00 00       	push   0x4
  4007bb:	e9 a0 ff ff ff       	jmp    400760 <.plt>

00000000004007c0 <printf@plt>:
  4007c0:	ff 25 7a 28 21 00    	jmp    QWORD PTR [rip+0x21287a]        # 613040 <printf@GLIBC_2.2.5>
  4007c6:	68 05 00 00 00       	push   0x5
  4007cb:	e9 90 ff ff ff       	jmp    400760 <.plt>

00000000004007d0 <fprintf@plt>:
  4007d0:	ff 25 72 28 21 00    	jmp    QWORD PTR [rip+0x212872]        # 613048 <fprintf@GLIBC_2.2.5>
  4007d6:	68 06 00 00 00       	push   0x6
  4007db:	e9 80 ff ff ff       	jmp    400760 <.plt>

00000000004007e0 <strtol@plt>:
  4007e0:	ff 25 6a 28 21 00    	jmp    QWORD PTR [rip+0x21286a]        # 613050 <strtol@GLIBC_2.2.5>
  4007e6:	68 07 00 00 00       	push   0x7
  4007eb:	e9 70 ff ff ff       	jmp    400760 <.plt>

00000000004007f0 <fflush@plt>:
  4007f0:	ff 25 62 28 21 00    	jmp    QWORD PTR [rip+0x212862]        # 613058 <fflush@GLIBC_2.2.5>
  4007f6:	68 08 00 00 00       	push   0x8
  4007fb:	e9 60 ff ff ff       	jmp    400760 <.plt>

0000000000400800 <exit@plt>:
  400800:	ff 25 5a 28 21 00    	jmp    QWORD PTR [rip+0x21285a]        # 613060 <exit@GLIBC_2.2.5>
  400806:	68 09 00 00 00       	push   0x9
  40080b:	e9 50 ff ff ff       	jmp    400760 <.plt>

0000000000400810 <posix_memalign@plt>:
  400810:	ff 25 52 28 21 00    	jmp    QWORD PTR [rip+0x212852]        # 613068 <posix_memalign@GLIBC_2.2.5>
  400816:	68 0a 00 00 00       	push   0xa
  40081b:	e9 40 ff ff ff       	jmp    400760 <.plt>

Disassembly of section .text:

0000000000400820 <main>:
  400820:	4c 8d 54 24 08       	lea    r10,[rsp+0x8]
  400825:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  400829:	41 ff 72 f8          	push   QWORD PTR [r10-0x8]
  40082d:	55                   	push   rbp
  40082e:	48 89 e5             	mov    rbp,rsp
  400831:	41 57                	push   r15
  400833:	41 56                	push   r14
  400835:	41 55                	push   r13
  400837:	41 54                	push   r12
  400839:	41 52                	push   r10
  40083b:	53                   	push   rbx
  40083c:	48 81 ec 60 01 00 00 	sub    rsp,0x160
  400843:	44 8b 15 b6 0e 01 00 	mov    r10d,DWORD PTR [rip+0x10eb6]        # 411700 <nvariants>
  40084a:	89 bd b8 fe ff ff    	mov    DWORD PTR [rbp-0x148],edi
  400850:	45 85 d2             	test   r10d,r10d
  400853:	0f 8e 79 14 00 00    	jle    401cd2 <main+0x14b2>
  400859:	8b 05 a1 0e 01 00    	mov    eax,DWORD PTR [rip+0x10ea1]        # 411700 <nvariants>
  40085f:	48 c7 85 d0 fe ff ff 	mov    QWORD PTR [rbp-0x130],0x411720
  400866:	20 17 41 00 
  40086a:	ff c8                	dec    eax
  40086c:	48 c1 e0 05          	shl    rax,0x5
  400870:	48 05 40 17 41 00    	add    rax,0x411740
  400876:	48 89 85 70 fe ff ff 	mov    QWORD PTR [rbp-0x190],rax
  40087d:	c7 85 bc fe ff ff 00 	mov    DWORD PTR [rbp-0x144],0x0
  400884:	00 00 00 
  400887:	c7 85 78 fe ff ff 00 	mov    DWORD PTR [rbp-0x188],0x0
  40088e:	00 00 00 
  400891:	83 bd 78 fe ff ff 01 	cmp    DWORD PTR [rbp-0x188],0x1
  400898:	19 ff                	sbb    edi,edi
  40089a:	83 e7 f2             	and    edi,0xfffffff2
  40089d:	83 c7 11             	add    edi,0x11
  4008a0:	48 63 c7             	movsxd rax,edi
  4008a3:	48 89 85 a8 fe ff ff 	mov    QWORD PTR [rbp-0x158],rax
  4008aa:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  4008ae:	48 89 c6             	mov    rsi,rax
  4008b1:	48 c1 e6 04          	shl    rsi,0x4
  4008b5:	48 89 b5 98 fe ff ff 	mov    QWORD PTR [rbp-0x168],rsi
  4008bc:	48 89 c6             	mov    rsi,rax
  4008bf:	48 c1 e0 02          	shl    rax,0x2
  4008c3:	48 89 85 88 fe ff ff 	mov    QWORD PTR [rbp-0x178],rax
  4008ca:	8d 47 ff             	lea    eax,[rdi-0x1]
  4008cd:	48 c1 e6 06          	shl    rsi,0x6
  4008d1:	48 8d 44 c0 09       	lea    rax,[rax+rax*8+0x9]
  4008d6:	89 bd a0 fe ff ff    	mov    DWORD PTR [rbp-0x160],edi
  4008dc:	48 89 b5 90 fe ff ff 	mov    QWORD PTR [rbp-0x170],rsi
  4008e3:	48 c7 85 08 ff ff ff 	mov    QWORD PTR [rbp-0xf8],0x0
  4008ea:	00 00 00 00 
  4008ee:	48 89 85 80 fe ff ff 	mov    QWORD PTR [rbp-0x180],rax
  4008f5:	48 8b 85 d0 fe ff ff 	mov    rax,QWORD PTR [rbp-0x130]
  4008fc:	41 be 07 00 00 00    	mov    r14d,0x7
  400902:	48 8b 38             	mov    rdi,QWORD PTR [rax]
  400905:	8b 70 18             	mov    esi,DWORD PTR [rax+0x18]
  400908:	48 89 bd b0 fe ff ff 	mov    QWORD PTR [rbp-0x150],rdi
  40090f:	48 8b 78 08          	mov    rdi,QWORD PTR [rax+0x8]
  400913:	89 b5 e0 fe ff ff    	mov    DWORD PTR [rbp-0x120],esi
  400919:	48 89 bd f8 fe ff ff 	mov    QWORD PTR [rbp-0x108],rdi
  400920:	8b 78 14             	mov    edi,DWORD PTR [rax+0x14]
  400923:	8d 47 ff             	lea    eax,[rdi-0x1]
  400926:	89 85 c0 fe ff ff    	mov    DWORD PTR [rbp-0x140],eax
  40092c:	0f af c6             	imul   eax,esi
  40092f:	48 8b b5 08 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xf8]
  400936:	89 bd f0 fe ff ff    	mov    DWORD PTR [rbp-0x110],edi
  40093c:	83 c0 03             	add    eax,0x3
  40093f:	48 63 d8             	movsxd rbx,eax
  400942:	89 85 e8 fe ff ff    	mov    DWORD PTR [rbp-0x118],eax
  400948:	48 8b 85 a8 fe ff ff 	mov    rax,QWORD PTR [rbp-0x158]
  40094f:	48 83 fe 02          	cmp    rsi,0x2
  400953:	4c 0f 45 f6          	cmovne r14,rsi
  400957:	48 0f af c3          	imul   rax,rbx
  40095b:	48 8d 34 40          	lea    rsi,[rax+rax*2]
  40095f:	4a 8d 14 36          	lea    rdx,[rsi+r14*1]
  400963:	48 63 c7             	movsxd rax,edi
  400966:	49 89 c5             	mov    r13,rax
  400969:	48 89 b5 c8 fe ff ff 	mov    QWORD PTR [rbp-0x138],rsi
  400970:	48 c1 e2 02          	shl    rdx,0x2
  400974:	be 40 00 00 00       	mov    esi,0x40
  400979:	48 8d bd 38 ff ff ff 	lea    rdi,[rbp-0xc8]
  400980:	49 c1 e5 04          	shl    r13,0x4
  400984:	48 89 85 d8 fe ff ff 	mov    QWORD PTR [rbp-0x128],rax
  40098b:	e8 80 fe ff ff       	call   400810 <posix_memalign@plt>
  400990:	85 c0                	test   eax,eax
  400992:	74 0c                	je     4009a0 <main+0x180>
  400994:	bf 02 00 00 00       	mov    edi,0x2
  400999:	e8 62 fe ff ff       	call   400800 <exit@plt>
  40099e:	66 90                	xchg   ax,ax
  4009a0:	48 8b 85 38 ff ff ff 	mov    rax,QWORD PTR [rbp-0xc8]
  4009a7:	48 8b 95 90 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x170]
  4009ae:	be 40 00 00 00       	mov    esi,0x40
  4009b3:	48 8d bd 30 ff ff ff 	lea    rdi,[rbp-0xd0]
  4009ba:	48 89 85 00 ff ff ff 	mov    QWORD PTR [rbp-0x100],rax
  4009c1:	e8 4a fe ff ff       	call   400810 <posix_memalign@plt>
  4009c6:	85 c0                	test   eax,eax
  4009c8:	75 ca                	jne    400994 <main+0x174>
  4009ca:	48 8b bd 30 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xd0]
  4009d1:	4d 8d 7d 10          	lea    r15,[r13+0x10]
  4009d5:	4a 8d 0c bd 00 00 00 	lea    rcx,[r15*4+0x0]
  4009dc:	00 
  4009dd:	48 89 bd 10 ff ff ff 	mov    QWORD PTR [rbp-0xf0],rdi
  4009e4:	48 89 ca             	mov    rdx,rcx
  4009e7:	be 40 00 00 00       	mov    esi,0x40
  4009ec:	48 8d bd 28 ff ff ff 	lea    rdi,[rbp-0xd8]
  4009f3:	48 89 8d 18 ff ff ff 	mov    QWORD PTR [rbp-0xe8],rcx
  4009fa:	e8 11 fe ff ff       	call   400810 <posix_memalign@plt>
  4009ff:	85 c0                	test   eax,eax
  400a01:	75 91                	jne    400994 <main+0x174>
  400a03:	48 8b 8d 18 ff ff ff 	mov    rcx,QWORD PTR [rbp-0xe8]
  400a0a:	be 40 00 00 00       	mov    esi,0x40
  400a0f:	48 8d 51 c0          	lea    rdx,[rcx-0x40]
  400a13:	48 8d bd 20 ff ff ff 	lea    rdi,[rbp-0xe0]
  400a1a:	4c 8b a5 28 ff ff ff 	mov    r12,QWORD PTR [rbp-0xd8]
  400a21:	e8 ea fd ff ff       	call   400810 <posix_memalign@plt>
  400a26:	85 c0                	test   eax,eax
  400a28:	0f 85 66 ff ff ff    	jne    400994 <main+0x174>
  400a2e:	48 8b 85 00 ff ff ff 	mov    rax,QWORD PTR [rbp-0x100]
  400a35:	48 83 bd c8 fe ff ff 	cmp    QWORD PTR [rbp-0x138],0x0
  400a3c:	00 
  400a3d:	4a 8d 04 b0          	lea    rax,[rax+r14*4]
  400a41:	48 89 85 18 ff ff ff 	mov    QWORD PTR [rbp-0xe8],rax
  400a48:	4c 8b b5 20 ff ff ff 	mov    r14,QWORD PTR [rbp-0xe0]
  400a4f:	8b 05 1f 26 21 00    	mov    eax,DWORD PTR [rip+0x21261f]        # 613074 <rng>
  400a55:	c5 fa 10 0d d3 0b 01 	vmovss xmm1,DWORD PTR [rip+0x10bd3]        # 411630 <__dso_handle+0x128>
  400a5c:	00 
  400a5d:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
  400a61:	74 4d                	je     400ab0 <main+0x290>
  400a63:	48 8b bd 18 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xe8]
  400a6a:	48 8b b5 c8 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x138]
  400a71:	c5 fa 10 0d b7 0b 01 	vmovss xmm1,DWORD PTR [rip+0x10bb7]        # 411630 <__dso_handle+0x128>
  400a78:	00 
  400a79:	48 89 f9             	mov    rcx,rdi
  400a7c:	48 8d 34 b7          	lea    rsi,[rdi+rsi*4]
  400a80:	69 c0 0d 66 19 00    	imul   eax,eax,0x19660d
  400a86:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  400a8a:	48 83 c1 04          	add    rcx,0x4
  400a8e:	05 5f f3 6e 3c       	add    eax,0x3c6ef35f
  400a93:	89 c2                	mov    edx,eax
  400a95:	c1 ea 10             	shr    edx,0x10
  400a98:	81 ea 00 80 00 00    	sub    edx,0x8000
  400a9e:	c5 fa 2a c2          	vcvtsi2ss xmm0,xmm0,edx
  400aa2:	c5 fa 59 c1          	vmulss xmm0,xmm0,xmm1
  400aa6:	c5 fa 11 41 fc       	vmovss DWORD PTR [rcx-0x4],xmm0
  400aab:	48 39 ce             	cmp    rsi,rcx
  400aae:	75 d0                	jne    400a80 <main+0x260>
  400ab0:	48 8b b5 10 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xf0]
  400ab7:	48 8b bd 98 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x168]
  400abe:	31 d2                	xor    edx,edx
  400ac0:	69 c0 0d 66 19 00    	imul   eax,eax,0x19660d
  400ac6:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  400aca:	05 5f f3 6e 3c       	add    eax,0x3c6ef35f
  400acf:	89 c1                	mov    ecx,eax
  400ad1:	c1 e9 10             	shr    ecx,0x10
  400ad4:	81 e9 00 80 00 00    	sub    ecx,0x8000
  400ada:	c5 fa 2a c1          	vcvtsi2ss xmm0,xmm0,ecx
  400ade:	c5 fa 59 c1          	vmulss xmm0,xmm0,xmm1
  400ae2:	c5 fa 11 04 96       	vmovss DWORD PTR [rsi+rdx*4],xmm0
  400ae7:	48 ff c2             	inc    rdx
  400aea:	48 39 d7             	cmp    rdi,rdx
  400aed:	77 d1                	ja     400ac0 <main+0x2a0>
  400aef:	89 05 7f 25 21 00    	mov    DWORD PTR [rip+0x21257f],eax        # 613074 <rng>
  400af5:	4b 8d 14 bc          	lea    rdx,[r12+r15*4]
  400af9:	4c 89 e0             	mov    rax,r12
  400afc:	4d 85 ff             	test   r15,r15
  400aff:	74 20                	je     400b21 <main+0x301>
  400b01:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  400b08:	c5 fc 28 35 30 0b 01 	vmovaps ymm6,YMMWORD PTR [rip+0x10b30]        # 411640 <__dso_handle+0x138>
  400b0f:	00 
  400b10:	48 83 c0 20          	add    rax,0x20
  400b14:	c5 fc 29 70 e0       	vmovaps YMMWORD PTR [rax-0x20],ymm6
  400b19:	48 39 c2             	cmp    rdx,rax
  400b1c:	75 ea                	jne    400b08 <main+0x2e8>
  400b1e:	c5 f8 77             	vzeroupper 
  400b21:	44 8b 8d f0 fe ff ff 	mov    r9d,DWORD PTR [rbp-0x110]
  400b28:	45 85 c9             	test   r9d,r9d
  400b2b:	0f 8e b4 01 00 00    	jle    400ce5 <main+0x4c5>
  400b31:	8b 85 c0 fe ff ff    	mov    eax,DWORD PTR [rbp-0x140]
  400b37:	48 8b bd d8 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x128]
  400b3e:	48 ff c0             	inc    rax
  400b41:	4d 8d 0c 86          	lea    r9,[r14+rax*4]
  400b45:	48 8b b5 10 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xf0]
  400b4c:	4c 63 9d e0 fe ff ff 	movsxd r11,DWORD PTR [rbp-0x120]
  400b53:	48 8b 8d 80 fe ff ff 	mov    rcx,QWORD PTR [rbp-0x180]
  400b5a:	48 f7 d8             	neg    rax
  400b5d:	48 c1 e7 02          	shl    rdi,0x2
  400b61:	4c 8d 04 5b          	lea    r8,[rbx+rbx*2]
  400b65:	48 c1 e0 02          	shl    rax,0x2
  400b69:	4c 89 a5 d8 fe ff ff 	mov    QWORD PTR [rbp-0x128],r12
  400b70:	4c 8b a5 88 fe ff ff 	mov    r12,QWORD PTR [rbp-0x178]
  400b77:	49 89 f2             	mov    r10,rsi
  400b7a:	4c 89 ad f0 fe ff ff 	mov    QWORD PTR [rbp-0x110],r13
  400b81:	4c 89 b5 e0 fe ff ff 	mov    QWORD PTR [rbp-0x120],r14
  400b88:	48 8d 34 8e          	lea    rsi,[rsi+rcx*4]
  400b8c:	49 c1 e3 02          	shl    r11,0x2
  400b90:	49 c1 e0 02          	shl    r8,0x2
  400b94:	41 bf 10 00 00 00    	mov    r15d,0x10
  400b9a:	49 89 fd             	mov    r13,rdi
  400b9d:	49 89 c6             	mov    r14,rax
  400ba0:	48 8b bd 18 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xe8]
  400ba7:	4b 8d 0c 0e          	lea    rcx,[r14+r9*1]
  400bab:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  400bb0:	4c 89 d0             	mov    rax,r10
  400bb3:	48 89 fa             	mov    rdx,rdi
  400bb6:	c5 f9 28 c2          	vmovapd xmm0,xmm2
  400bba:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  400bc0:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  400bc4:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  400bc8:	c5 f2 5a 0a          	vcvtss2sd xmm1,xmm1,DWORD PTR [rdx]
  400bcc:	c5 e2 5a 18          	vcvtss2sd xmm3,xmm3,DWORD PTR [rax]
  400bd0:	c4 e2 f1 b9 c3       	vfmadd231sd xmm0,xmm1,xmm3
  400bd5:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  400bd9:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  400bdd:	c5 f2 5a 4a 04       	vcvtss2sd xmm1,xmm1,DWORD PTR [rdx+0x4]
  400be2:	c5 e2 5a 58 04       	vcvtss2sd xmm3,xmm3,DWORD PTR [rax+0x4]
  400be7:	c4 e2 f1 b9 c3       	vfmadd231sd xmm0,xmm1,xmm3
  400bec:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  400bf0:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  400bf4:	c5 e2 5a 58 08       	vcvtss2sd xmm3,xmm3,DWORD PTR [rax+0x8]
  400bf9:	c5 f2 5a 4a 08       	vcvtss2sd xmm1,xmm1,DWORD PTR [rdx+0x8]
  400bfe:	c4 e2 f9 99 cb       	vfmadd132sd xmm1,xmm0,xmm3
  400c03:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  400c07:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  400c0b:	c5 fa 5a 04 9a       	vcvtss2sd xmm0,xmm0,DWORD PTR [rdx+rbx*4]
  400c10:	c5 e2 5a 58 0c       	vcvtss2sd xmm3,xmm3,DWORD PTR [rax+0xc]
  400c15:	c4 e2 f9 b9 cb       	vfmadd231sd xmm1,xmm0,xmm3
  400c1a:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  400c1e:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  400c22:	c5 e2 5a 58 10       	vcvtss2sd xmm3,xmm3,DWORD PTR [rax+0x10]
  400c27:	c5 fa 5a 44 9a 04    	vcvtss2sd xmm0,xmm0,DWORD PTR [rdx+rbx*4+0x4]
  400c2d:	c4 e2 f1 99 c3       	vfmadd132sd xmm0,xmm1,xmm3
  400c32:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  400c36:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  400c3a:	c5 f2 5a 4c 9a 08    	vcvtss2sd xmm1,xmm1,DWORD PTR [rdx+rbx*4+0x8]
  400c40:	c5 e2 5a 58 14       	vcvtss2sd xmm3,xmm3,DWORD PTR [rax+0x14]
  400c45:	c4 e2 f1 b9 c3       	vfmadd231sd xmm0,xmm1,xmm3
  400c4a:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  400c4e:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  400c52:	c5 e2 5a 58 18       	vcvtss2sd xmm3,xmm3,DWORD PTR [rax+0x18]
  400c57:	c5 f2 5a 0c da       	vcvtss2sd xmm1,xmm1,DWORD PTR [rdx+rbx*8]
  400c5c:	c4 e2 f9 99 cb       	vfmadd132sd xmm1,xmm0,xmm3
  400c61:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  400c65:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  400c69:	c5 fa 5a 44 da 04    	vcvtss2sd xmm0,xmm0,DWORD PTR [rdx+rbx*8+0x4]
  400c6f:	c5 e2 5a 58 1c       	vcvtss2sd xmm3,xmm3,DWORD PTR [rax+0x1c]
  400c74:	c4 e2 f9 b9 cb       	vfmadd231sd xmm1,xmm0,xmm3
  400c79:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  400c7d:	c5 e2 5a 58 20       	vcvtss2sd xmm3,xmm3,DWORD PTR [rax+0x20]
  400c82:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  400c86:	48 83 c0 24          	add    rax,0x24
  400c8a:	c5 fa 5a 44 da 08    	vcvtss2sd xmm0,xmm0,DWORD PTR [rdx+rbx*8+0x8]
  400c90:	4c 01 c2             	add    rdx,r8
  400c93:	c4 e2 f1 99 c3       	vfmadd132sd xmm0,xmm1,xmm3
  400c98:	48 39 c6             	cmp    rsi,rax
  400c9b:	0f 85 1f ff ff ff    	jne    400bc0 <main+0x3a0>
  400ca1:	c5 c0 57 ff          	vxorps xmm7,xmm7,xmm7
  400ca5:	c5 c3 5a f8          	vcvtsd2ss xmm7,xmm7,xmm0
  400ca9:	48 83 c1 04          	add    rcx,0x4
  400cad:	c5 fa 11 79 fc       	vmovss DWORD PTR [rcx-0x4],xmm7
  400cb2:	4c 01 df             	add    rdi,r11
  400cb5:	49 39 c9             	cmp    r9,rcx
  400cb8:	0f 85 f2 fe ff ff    	jne    400bb0 <main+0x390>
  400cbe:	4d 01 e9             	add    r9,r13
  400cc1:	4d 01 e2             	add    r10,r12
  400cc4:	4c 01 e6             	add    rsi,r12
  400cc7:	41 ff cf             	dec    r15d
  400cca:	0f 85 d0 fe ff ff    	jne    400ba0 <main+0x380>
  400cd0:	4c 8b ad f0 fe ff ff 	mov    r13,QWORD PTR [rbp-0x110]
  400cd7:	4c 8b b5 e0 fe ff ff 	mov    r14,QWORD PTR [rbp-0x120]
  400cde:	4c 8b a5 d8 fe ff ff 	mov    r12,QWORD PTR [rbp-0x128]
  400ce5:	8b 85 e8 fe ff ff    	mov    eax,DWORD PTR [rbp-0x118]
  400ceb:	48 83 ec 08          	sub    rsp,0x8
  400cef:	50                   	push   rax
  400cf0:	48 8b bd 18 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xe8]
  400cf7:	8b 8d a0 fe ff ff    	mov    ecx,DWORD PTR [rbp-0x160]
  400cfd:	48 8b b5 10 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xf0]
  400d04:	48 8b 85 f8 fe ff ff 	mov    rax,QWORD PTR [rbp-0x108]
  400d0b:	41 b8 10 00 00 00    	mov    r8d,0x10
  400d11:	49 8d 54 24 20       	lea    rdx,[r12+0x20]
  400d16:	41 b9 03 00 00 00    	mov    r9d,0x3
  400d1c:	ff d0                	call   rax
  400d1e:	5f                   	pop    rdi
  400d1f:	41 58                	pop    r8
  400d21:	4d 85 ed             	test   r13,r13
  400d24:	0f 84 c0 00 00 00    	je     400dea <main+0x5ca>
  400d2a:	c4 c1 7a 10 64 24 20 	vmovss xmm4,DWORD PTR [r12+0x20]
  400d31:	c5 fa 10 1d 87 09 01 	vmovss xmm3,DWORD PTR [rip+0x10987]        # 4116c0 <__dso_handle+0x1b8>
  400d38:	00 
  400d39:	c5 f8 28 cc          	vmovaps xmm1,xmm4
  400d3d:	c5 fa 10 2d ef 08 01 	vmovss xmm5,DWORD PTR [rip+0x108ef]        # 411634 <__dso_handle+0x12c>
  400d44:	00 
  400d45:	c5 f0 54 cb          	vandps xmm1,xmm1,xmm3
  400d49:	c5 f8 2e e9          	vucomiss xmm5,xmm1
  400d4d:	c4 c1 7a 10 06       	vmovss xmm0,DWORD PTR [r14]
  400d52:	0f 82 0d 03 00 00    	jb     401065 <main+0x845>
  400d58:	c5 f8 28 c8          	vmovaps xmm1,xmm0
  400d5c:	c5 fb 10 35 9c 08 01 	vmovsd xmm6,QWORD PTR [rip+0x1089c]        # 411600 <__dso_handle+0xf8>
  400d63:	00 
  400d64:	c5 fb 10 3d 9c 08 01 	vmovsd xmm7,QWORD PTR [rip+0x1089c]        # 411608 <__dso_handle+0x100>
  400d6b:	00 
  400d6c:	c5 f0 54 cb          	vandps xmm1,xmm1,xmm3
  400d70:	c5 f2 5a c9          	vcvtss2sd xmm1,xmm1,xmm1
  400d74:	c4 e2 c1 99 ce       	vfmadd132sd xmm1,xmm7,xmm6
  400d79:	c5 da 5c c0          	vsubss xmm0,xmm4,xmm0
  400d7d:	c5 f8 54 c3          	vandps xmm0,xmm0,xmm3
  400d81:	c5 fa 5a c0          	vcvtss2sd xmm0,xmm0,xmm0
  400d85:	c5 f9 2f c1          	vcomisd xmm0,xmm1
  400d89:	0f 87 d6 02 00 00    	ja     401065 <main+0x845>
  400d8f:	31 c9                	xor    ecx,ecx
  400d91:	eb 4f                	jmp    400de2 <main+0x5c2>
  400d93:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  400d98:	c4 c1 7a 10 64 8c 20 	vmovss xmm4,DWORD PTR [r12+rcx*4+0x20]
  400d9f:	48 8d 04 8d 00 00 00 	lea    rax,[rcx*4+0x0]
  400da6:	00 
  400da7:	c5 f8 28 cc          	vmovaps xmm1,xmm4
  400dab:	c5 f0 54 cb          	vandps xmm1,xmm1,xmm3
  400daf:	c5 f8 2e e9          	vucomiss xmm5,xmm1
  400db3:	c4 c1 7a 10 04 8e    	vmovss xmm0,DWORD PTR [r14+rcx*4]
  400db9:	0f 82 aa 02 00 00    	jb     401069 <main+0x849>
  400dbf:	c5 da 5c c8          	vsubss xmm1,xmm4,xmm0
  400dc3:	c5 f8 54 c3          	vandps xmm0,xmm0,xmm3
  400dc7:	c5 fa 5a c0          	vcvtss2sd xmm0,xmm0,xmm0
  400dcb:	c4 e2 c1 99 c6       	vfmadd132sd xmm0,xmm7,xmm6
  400dd0:	c5 f0 54 cb          	vandps xmm1,xmm1,xmm3
  400dd4:	c5 f2 5a c9          	vcvtss2sd xmm1,xmm1,xmm1
  400dd8:	c5 f9 2f c8          	vcomisd xmm1,xmm0
  400ddc:	0f 87 87 02 00 00    	ja     401069 <main+0x849>
  400de2:	48 ff c1             	inc    rcx
  400de5:	49 39 cd             	cmp    r13,rcx
  400de8:	75 ae                	jne    400d98 <main+0x578>
  400dea:	c4 c1 7a 10 04 24    	vmovss xmm0,DWORD PTR [r12]
  400df0:	c5 f8 2e 05 40 08 01 	vucomiss xmm0,DWORD PTR [rip+0x10840]        # 411638 <__dso_handle+0x130>
  400df7:	00 
  400df8:	0f 8a a4 02 00 00    	jp     4010a2 <main+0x882>
  400dfe:	0f 85 9e 02 00 00    	jne    4010a2 <main+0x882>
  400e04:	49 83 c5 08          	add    r13,0x8
  400e08:	c4 81 7a 10 04 ac    	vmovss xmm0,DWORD PTR [r12+r13*4]
  400e0e:	4a 8d 04 ad 00 00 00 	lea    rax,[r13*4+0x0]
  400e15:	00 
  400e16:	c5 f8 2e 05 1a 08 01 	vucomiss xmm0,DWORD PTR [rip+0x1081a]        # 411638 <__dso_handle+0x130>
  400e1d:	00 
  400e1e:	0f 8a 7e 02 00 00    	jp     4010a2 <main+0x882>
  400e24:	0f 85 78 02 00 00    	jne    4010a2 <main+0x882>
  400e2a:	c4 c1 7a 10 44 24 04 	vmovss xmm0,DWORD PTR [r12+0x4]
  400e31:	c5 f8 2e 05 ff 07 01 	vucomiss xmm0,DWORD PTR [rip+0x107ff]        # 411638 <__dso_handle+0x130>
  400e38:	00 
  400e39:	0f 8a 63 02 00 00    	jp     4010a2 <main+0x882>
  400e3f:	0f 85 5d 02 00 00    	jne    4010a2 <main+0x882>
  400e45:	c4 c1 7a 10 44 04 04 	vmovss xmm0,DWORD PTR [r12+rax*1+0x4]
  400e4c:	c5 f8 2e 05 e4 07 01 	vucomiss xmm0,DWORD PTR [rip+0x107e4]        # 411638 <__dso_handle+0x130>
  400e53:	00 
  400e54:	0f 8a 48 02 00 00    	jp     4010a2 <main+0x882>
  400e5a:	0f 85 42 02 00 00    	jne    4010a2 <main+0x882>
  400e60:	c4 c1 7a 10 44 24 08 	vmovss xmm0,DWORD PTR [r12+0x8]
  400e67:	c5 f8 2e 05 c9 07 01 	vucomiss xmm0,DWORD PTR [rip+0x107c9]        # 411638 <__dso_handle+0x130>
  400e6e:	00 
  400e6f:	0f 8a 2d 02 00 00    	jp     4010a2 <main+0x882>
  400e75:	0f 85 27 02 00 00    	jne    4010a2 <main+0x882>
  400e7b:	c4 c1 7a 10 44 04 08 	vmovss xmm0,DWORD PTR [r12+rax*1+0x8]
  400e82:	c5 f8 2e 05 ae 07 01 	vucomiss xmm0,DWORD PTR [rip+0x107ae]        # 411638 <__dso_handle+0x130>
  400e89:	00 
  400e8a:	0f 8a 12 02 00 00    	jp     4010a2 <main+0x882>
  400e90:	0f 85 0c 02 00 00    	jne    4010a2 <main+0x882>
  400e96:	c4 c1 7a 10 44 24 0c 	vmovss xmm0,DWORD PTR [r12+0xc]
  400e9d:	c5 f8 2e 05 93 07 01 	vucomiss xmm0,DWORD PTR [rip+0x10793]        # 411638 <__dso_handle+0x130>
  400ea4:	00 
  400ea5:	0f 8a f7 01 00 00    	jp     4010a2 <main+0x882>
  400eab:	0f 85 f1 01 00 00    	jne    4010a2 <main+0x882>
  400eb1:	c4 c1 7a 10 44 04 0c 	vmovss xmm0,DWORD PTR [r12+rax*1+0xc]
  400eb8:	c5 f8 2e 05 78 07 01 	vucomiss xmm0,DWORD PTR [rip+0x10778]        # 411638 <__dso_handle+0x130>
  400ebf:	00 
  400ec0:	0f 8a dc 01 00 00    	jp     4010a2 <main+0x882>
  400ec6:	0f 85 d6 01 00 00    	jne    4010a2 <main+0x882>
  400ecc:	c4 c1 7a 10 44 24 10 	vmovss xmm0,DWORD PTR [r12+0x10]
  400ed3:	c5 f8 2e 05 5d 07 01 	vucomiss xmm0,DWORD PTR [rip+0x1075d]        # 411638 <__dso_handle+0x130>
  400eda:	00 
  400edb:	0f 8a c1 01 00 00    	jp     4010a2 <main+0x882>
  400ee1:	0f 85 bb 01 00 00    	jne    4010a2 <main+0x882>
  400ee7:	c4 c1 7a 10 44 04 10 	vmovss xmm0,DWORD PTR [r12+rax*1+0x10]
  400eee:	c5 f8 2e 05 42 07 01 	vucomiss xmm0,DWORD PTR [rip+0x10742]        # 411638 <__dso_handle+0x130>
  400ef5:	00 
  400ef6:	0f 8a a6 01 00 00    	jp     4010a2 <main+0x882>
  400efc:	0f 85 a0 01 00 00    	jne    4010a2 <main+0x882>
  400f02:	c4 c1 7a 10 44 24 14 	vmovss xmm0,DWORD PTR [r12+0x14]
  400f09:	c5 f8 2e 05 27 07 01 	vucomiss xmm0,DWORD PTR [rip+0x10727]        # 411638 <__dso_handle+0x130>
  400f10:	00 
  400f11:	0f 8a 8b 01 00 00    	jp     4010a2 <main+0x882>
  400f17:	0f 85 85 01 00 00    	jne    4010a2 <main+0x882>
  400f1d:	c4 c1 7a 10 44 04 14 	vmovss xmm0,DWORD PTR [r12+rax*1+0x14]
  400f24:	c5 f8 2e 05 0c 07 01 	vucomiss xmm0,DWORD PTR [rip+0x1070c]        # 411638 <__dso_handle+0x130>
  400f2b:	00 
  400f2c:	0f 8a 70 01 00 00    	jp     4010a2 <main+0x882>
  400f32:	0f 85 6a 01 00 00    	jne    4010a2 <main+0x882>
  400f38:	c4 c1 7a 10 44 24 18 	vmovss xmm0,DWORD PTR [r12+0x18]
  400f3f:	c5 f8 2e 05 f1 06 01 	vucomiss xmm0,DWORD PTR [rip+0x106f1]        # 411638 <__dso_handle+0x130>
  400f46:	00 
  400f47:	0f 8a 55 01 00 00    	jp     4010a2 <main+0x882>
  400f4d:	0f 85 4f 01 00 00    	jne    4010a2 <main+0x882>
  400f53:	c4 c1 7a 10 44 04 18 	vmovss xmm0,DWORD PTR [r12+rax*1+0x18]
  400f5a:	c5 f8 2e 05 d6 06 01 	vucomiss xmm0,DWORD PTR [rip+0x106d6]        # 411638 <__dso_handle+0x130>
  400f61:	00 
  400f62:	0f 8a 3a 01 00 00    	jp     4010a2 <main+0x882>
  400f68:	0f 85 34 01 00 00    	jne    4010a2 <main+0x882>
  400f6e:	c4 c1 7a 10 44 24 1c 	vmovss xmm0,DWORD PTR [r12+0x1c]
  400f75:	c5 f8 2e 05 bb 06 01 	vucomiss xmm0,DWORD PTR [rip+0x106bb]        # 411638 <__dso_handle+0x130>
  400f7c:	00 
  400f7d:	0f 8a 1f 01 00 00    	jp     4010a2 <main+0x882>
  400f83:	0f 85 19 01 00 00    	jne    4010a2 <main+0x882>
  400f89:	c4 c1 7a 10 44 04 1c 	vmovss xmm0,DWORD PTR [r12+rax*1+0x1c]
  400f90:	c5 f8 2e 05 a0 06 01 	vucomiss xmm0,DWORD PTR [rip+0x106a0]        # 411638 <__dso_handle+0x130>
  400f97:	00 
  400f98:	0f 8a 04 01 00 00    	jp     4010a2 <main+0x882>
  400f9e:	0f 85 fe 00 00 00    	jne    4010a2 <main+0x882>
  400fa4:	48 8b bd 00 ff ff ff 	mov    rdi,QWORD PTR [rbp-0x100]
  400fab:	e8 d0 f7 ff ff       	call   400780 <free@plt>
  400fb0:	48 8b bd 10 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xf0]
  400fb7:	e8 c4 f7 ff ff       	call   400780 <free@plt>
  400fbc:	4c 89 e7             	mov    rdi,r12
  400fbf:	e8 bc f7 ff ff       	call   400780 <free@plt>
  400fc4:	4c 89 f7             	mov    rdi,r14
  400fc7:	e8 b4 f7 ff ff       	call   400780 <free@plt>
  400fcc:	48 8b 85 08 ff ff ff 	mov    rax,QWORD PTR [rbp-0xf8]
  400fd3:	8b bd bc fe ff ff    	mov    edi,DWORD PTR [rbp-0x144]
  400fd9:	8d 54 07 01          	lea    edx,[rdi+rax*1+0x1]
  400fdd:	48 ff c0             	inc    rax
  400fe0:	48 89 85 08 ff ff ff 	mov    QWORD PTR [rbp-0xf8],rax
  400fe7:	48 83 f8 03          	cmp    rax,0x3
  400feb:	0f 85 04 f9 ff ff    	jne    4008f5 <main+0xd5>
  400ff1:	83 bd 78 fe ff ff 01 	cmp    DWORD PTR [rbp-0x188],0x1
  400ff8:	75 56                	jne    401050 <main+0x830>
  400ffa:	48 83 85 d0 fe ff ff 	add    QWORD PTR [rbp-0x130],0x20
  401001:	20 
  401002:	89 95 bc fe ff ff    	mov    DWORD PTR [rbp-0x144],edx
  401008:	48 8b 85 d0 fe ff ff 	mov    rax,QWORD PTR [rbp-0x130]
  40100f:	48 39 85 70 fe ff ff 	cmp    QWORD PTR [rbp-0x190],rax
  401016:	0f 85 6b f8 ff ff    	jne    400887 <main+0x67>
  40101c:	48 8b 3d 7d 20 21 00 	mov    rdi,QWORD PTR [rip+0x21207d]        # 6130a0 <stderr@@GLIBC_2.2.5>
  401023:	31 c0                	xor    eax,eax
  401025:	be 50 15 41 00       	mov    esi,0x411550
  40102a:	e8 a1 f7 ff ff       	call   4007d0 <fprintf@plt>
  40102f:	83 bd b8 fe ff ff 01 	cmp    DWORD PTR [rbp-0x148],0x1
  401036:	7e 74                	jle    4010ac <main+0x88c>
  401038:	48 8d 65 d0          	lea    rsp,[rbp-0x30]
  40103c:	5b                   	pop    rbx
  40103d:	41 5a                	pop    r10
  40103f:	41 5c                	pop    r12
  401041:	41 5d                	pop    r13
  401043:	41 5e                	pop    r14
  401045:	41 5f                	pop    r15
  401047:	31 c0                	xor    eax,eax
  401049:	5d                   	pop    rbp
  40104a:	49 8d 62 f8          	lea    rsp,[r10-0x8]
  40104e:	c3                   	ret    
  40104f:	90                   	nop
  401050:	89 95 bc fe ff ff    	mov    DWORD PTR [rbp-0x144],edx
  401056:	c7 85 78 fe ff ff 01 	mov    DWORD PTR [rbp-0x188],0x1
  40105d:	00 00 00 
  401060:	e9 2c f8 ff ff       	jmp    400891 <main+0x71>
  401065:	31 c0                	xor    eax,eax
  401067:	31 c9                	xor    ecx,ecx
  401069:	48 8b 95 b0 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x150]
  401070:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401074:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  401078:	c5 fa 5a c4          	vcvtss2sd xmm0,xmm0,xmm4
  40107c:	c4 c1 72 5a 0c 06    	vcvtss2sd xmm1,xmm1,DWORD PTR [r14+rax*1]
  401082:	48 8b 3d 17 20 21 00 	mov    rdi,QWORD PTR [rip+0x212017]        # 6130a0 <stderr@@GLIBC_2.2.5>
  401089:	be 10 15 41 00       	mov    esi,0x411510
  40108e:	b8 02 00 00 00       	mov    eax,0x2
  401093:	e8 38 f7 ff ff       	call   4007d0 <fprintf@plt>
  401098:	bf 01 00 00 00       	mov    edi,0x1
  40109d:	e8 5e f7 ff ff       	call   400800 <exit@plt>
  4010a2:	bf 03 00 00 00       	mov    edi,0x3
  4010a7:	e8 54 f7 ff ff       	call   400800 <exit@plt>
  4010ac:	c5 fd 6f 05 ac 05 01 	vmovdqa ymm0,YMMWORD PTR [rip+0x105ac]        # 411660 <__dso_handle+0x158>
  4010b3:	00 
  4010b4:	48 b8 40 00 00 00 40 	movabs rax,0x4000000040
  4010bb:	00 00 00 
  4010be:	c5 fd 7f 85 50 ff ff 	vmovdqa YMMWORD PTR [rbp-0xb0],ymm0
  4010c5:	ff 
  4010c6:	c5 fd 6f 05 b2 05 01 	vmovdqa ymm0,YMMWORD PTR [rip+0x105b2]        # 411680 <__dso_handle+0x178>
  4010cd:	00 
  4010ce:	48 89 45 b0          	mov    QWORD PTR [rbp-0x50],rax
  4010d2:	c5 fd 7f 85 70 ff ff 	vmovdqa YMMWORD PTR [rbp-0x90],ymm0
  4010d9:	ff 
  4010da:	c5 fd 6f 05 be 05 01 	vmovdqa ymm0,YMMWORD PTR [rip+0x105be]        # 4116a0 <__dso_handle+0x198>
  4010e1:	00 
  4010e2:	48 b8 50 00 00 00 50 	movabs rax,0x5000000050
  4010e9:	00 00 00 
  4010ec:	bf 2b 15 41 00       	mov    edi,0x41152b
  4010f1:	c5 fd 7f 45 90       	vmovdqa YMMWORD PTR [rbp-0x70],ymm0
  4010f6:	48 89 45 b8          	mov    QWORD PTR [rbp-0x48],rax
  4010fa:	c5 f8 77             	vzeroupper 
  4010fd:	e8 6e f6 ff ff       	call   400770 <getenv@plt>
  401102:	c7 85 bc fe ff ff 05 	mov    DWORD PTR [rbp-0x144],0x5
  401109:	00 00 00 
  40110c:	48 85 c0             	test   rax,rax
  40110f:	74 1f                	je     401130 <main+0x910>
  401111:	bf 2b 15 41 00       	mov    edi,0x41152b
  401116:	e8 55 f6 ff ff       	call   400770 <getenv@plt>
  40111b:	48 89 c7             	mov    rdi,rax
  40111e:	ba 0a 00 00 00       	mov    edx,0xa
  401123:	31 f6                	xor    esi,esi
  401125:	e8 b6 f6 ff ff       	call   4007e0 <strtol@plt>
  40112a:	89 85 bc fe ff ff    	mov    DWORD PTR [rbp-0x144],eax
  401130:	bf 32 15 41 00       	mov    edi,0x411532
  401135:	e8 36 f6 ff ff       	call   400770 <getenv@plt>
  40113a:	c5 fb 10 35 b6 04 01 	vmovsd xmm6,QWORD PTR [rip+0x104b6]        # 4115f8 <__dso_handle+0xf0>
  401141:	00 
  401142:	c5 fb 11 b5 e8 fe ff 	vmovsd QWORD PTR [rbp-0x118],xmm6
  401149:	ff 
  40114a:	48 85 c0             	test   rax,rax
  40114d:	74 1c                	je     40116b <main+0x94b>
  40114f:	bf 32 15 41 00       	mov    edi,0x411532
  401154:	e8 17 f6 ff ff       	call   400770 <getenv@plt>
  401159:	48 89 c7             	mov    rdi,rax
  40115c:	31 f6                	xor    esi,esi
  40115e:	e8 3d f6 ff ff       	call   4007a0 <strtod@plt>
  401163:	c5 fb 11 85 e8 fe ff 	vmovsd QWORD PTR [rbp-0x118],xmm0
  40116a:	ff 
  40116b:	bf 88 15 41 00       	mov    edi,0x411588
  401170:	e8 1b f6 ff ff       	call   400790 <puts@plt>
  401175:	6b 05 84 05 01 00 07 	imul   eax,DWORD PTR [rip+0x10584],0x7        # 411700 <nvariants>
  40117c:	48 c7 85 d0 fe ff ff 	mov    QWORD PTR [rbp-0x130],0x0
  401183:	00 00 00 00 
  401187:	89 85 98 fe ff ff    	mov    DWORD PTR [rbp-0x168],eax
  40118d:	eb 18                	jmp    4011a7 <main+0x987>
  40118f:	48 ff 85 d0 fe ff ff 	inc    QWORD PTR [rbp-0x130]
  401196:	48 8b 85 d0 fe ff ff 	mov    rax,QWORD PTR [rbp-0x130]
  40119d:	48 83 f8 07          	cmp    rax,0x7
  4011a1:	0f 84 91 fe ff ff    	je     401038 <main+0x818>
  4011a7:	8b 85 d0 fe ff ff    	mov    eax,DWORD PTR [rbp-0x130]
  4011ad:	bf 3d 15 41 00       	mov    edi,0x41153d
  4011b2:	89 85 80 fe ff ff    	mov    DWORD PTR [rbp-0x180],eax
  4011b8:	e8 b3 f5 ff ff       	call   400770 <getenv@plt>
  4011bd:	48 89 c3             	mov    rbx,rax
  4011c0:	48 85 c0             	test   rax,rax
  4011c3:	74 3e                	je     401203 <main+0x9e3>
  4011c5:	80 38 00             	cmp    BYTE PTR [rax],0x0
  4011c8:	74 c5                	je     40118f <main+0x96f>
  4011ca:	ba 0a 00 00 00       	mov    edx,0xa
  4011cf:	48 8d b5 40 ff ff ff 	lea    rsi,[rbp-0xc0]
  4011d6:	48 89 df             	mov    rdi,rbx
  4011d9:	e8 02 f6 ff ff       	call   4007e0 <strtol@plt>
  4011de:	48 8b 95 40 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xc0]
  4011e5:	48 39 da             	cmp    rdx,rbx
  4011e8:	74 a5                	je     40118f <main+0x96f>
  4011ea:	3b 85 d0 fe ff ff    	cmp    eax,DWORD PTR [rbp-0x130]
  4011f0:	74 11                	je     401203 <main+0x9e3>
  4011f2:	80 3a 00             	cmp    BYTE PTR [rdx],0x0
  4011f5:	74 98                	je     40118f <main+0x96f>
  4011f7:	80 7a 01 00          	cmp    BYTE PTR [rdx+0x1],0x0
  4011fb:	48 8d 5a 01          	lea    rbx,[rdx+0x1]
  4011ff:	75 c9                	jne    4011ca <main+0x9aa>
  401201:	eb 8c                	jmp    40118f <main+0x96f>
  401203:	48 8b 85 d0 fe ff ff 	mov    rax,QWORD PTR [rbp-0x130]
  40120a:	48 c1 e0 04          	shl    rax,0x4
  40120e:	4c 63 8c 05 50 ff ff 	movsxd r9,DWORD PTR [rbp+rax*1-0xb0]
  401215:	ff 
  401216:	4c 63 84 05 58 ff ff 	movsxd r8,DWORD PTR [rbp+rax*1-0xa8]
  40121d:	ff 
  40121e:	4d 89 cf             	mov    r15,r9
  401221:	4d 0f af f8          	imul   r15,r8
  401225:	4c 63 94 05 5c ff ff 	movsxd r10,DWORD PTR [rbp+rax*1-0xa4]
  40122c:	ff 
  40122d:	4c 63 a4 05 54 ff ff 	movsxd r12,DWORD PTR [rbp+rax*1-0xac]
  401234:	ff 
  401235:	4c 89 f9             	mov    rcx,r15
  401238:	49 0f af ca          	imul   rcx,r10
  40123c:	44 89 a5 18 ff ff ff 	mov    DWORD PTR [rbp-0xe8],r12d
  401243:	4d 0f af e1          	imul   r12,r9
  401247:	48 89 cf             	mov    rdi,rcx
  40124a:	4d 89 ce             	mov    r14,r9
  40124d:	4b 8d 1c e4          	lea    rbx,[r12+r12*8]
  401251:	44 89 85 00 ff ff ff 	mov    DWORD PTR [rbp-0x100],r8d
  401258:	4d 89 d5             	mov    r13,r10
  40125b:	4c 89 85 c8 fe ff ff 	mov    QWORD PTR [rbp-0x138],r8
  401262:	4c 89 95 d8 fe ff ff 	mov    QWORD PTR [rbp-0x128],r10
  401269:	4c 89 8d e0 fe ff ff 	mov    QWORD PTR [rbp-0x120],r9
  401270:	48 89 8d f0 fe ff ff 	mov    QWORD PTR [rbp-0x110],rcx
  401277:	e8 64 0b 00 00       	call   401de0 <buf>
  40127c:	48 89 df             	mov    rdi,rbx
  40127f:	49 89 c7             	mov    r15,rax
  401282:	e8 59 0b 00 00       	call   401de0 <buf>
  401287:	6b 95 18 ff ff ff 18 	imul   edx,DWORD PTR [rbp-0xe8],0x18
  40128e:	48 89 85 10 ff ff ff 	mov    QWORD PTR [rbp-0xf0],rax
  401295:	48 63 d2             	movsxd rdx,edx
  401298:	48 89 d7             	mov    rdi,rdx
  40129b:	48 89 95 f8 fe ff ff 	mov    QWORD PTR [rbp-0x108],rdx
  4012a2:	e8 39 0b 00 00       	call   401de0 <buf>
  4012a7:	48 8b 95 f8 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x108]
  4012ae:	48 89 85 08 ff ff ff 	mov    QWORD PTR [rbp-0xf8],rax
  4012b5:	48 89 d7             	mov    rdi,rdx
  4012b8:	e8 23 0b 00 00       	call   401de0 <buf>
  4012bd:	48 8b 8d f0 fe ff ff 	mov    rcx,QWORD PTR [rbp-0x110]
  4012c4:	48 89 85 a8 fe ff ff 	mov    QWORD PTR [rbp-0x158],rax
  4012cb:	48 85 c9             	test   rcx,rcx
  4012ce:	4c 8b 8d e0 fe ff ff 	mov    r9,QWORD PTR [rbp-0x120]
  4012d5:	4c 8b 95 d8 fe ff ff 	mov    r10,QWORD PTR [rbp-0x128]
  4012dc:	4c 8b 85 c8 fe ff ff 	mov    r8,QWORD PTR [rbp-0x138]
  4012e3:	74 4b                	je     401330 <main+0xb10>
  4012e5:	8b 05 89 1d 21 00    	mov    eax,DWORD PTR [rip+0x211d89]        # 613074 <rng>
  4012eb:	c5 fa 10 0d 3d 03 01 	vmovss xmm1,DWORD PTR [rip+0x1033d]        # 411630 <__dso_handle+0x128>
  4012f2:	00 
  4012f3:	4c 89 fa             	mov    rdx,r15
  4012f6:	49 8d 34 8f          	lea    rsi,[r15+rcx*4]
  4012fa:	69 c0 0d 66 19 00    	imul   eax,eax,0x19660d
  401300:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  401304:	48 83 c2 04          	add    rdx,0x4
  401308:	05 5f f3 6e 3c       	add    eax,0x3c6ef35f
  40130d:	89 c1                	mov    ecx,eax
  40130f:	c1 e9 10             	shr    ecx,0x10
  401312:	81 e9 00 80 00 00    	sub    ecx,0x8000
  401318:	c5 fa 2a c1          	vcvtsi2ss xmm0,xmm0,ecx
  40131c:	c5 fa 59 c1          	vmulss xmm0,xmm0,xmm1
  401320:	c5 fa 11 42 fc       	vmovss DWORD PTR [rdx-0x4],xmm0
  401325:	48 39 d6             	cmp    rsi,rdx
  401328:	75 d0                	jne    4012fa <main+0xada>
  40132a:	89 05 44 1d 21 00    	mov    DWORD PTR [rip+0x211d44],eax        # 613074 <rng>
  401330:	48 85 db             	test   rbx,rbx
  401333:	74 55                	je     40138a <main+0xb6a>
  401335:	49 6b d4 24          	imul   rdx,r12,0x24
  401339:	48 8b bd 10 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xf0]
  401340:	8b 05 2e 1d 21 00    	mov    eax,DWORD PTR [rip+0x211d2e]        # 613074 <rng>
  401346:	c5 fa 10 0d e2 02 01 	vmovss xmm1,DWORD PTR [rip+0x102e2]        # 411630 <__dso_handle+0x128>
  40134d:	00 
  40134e:	48 89 f9             	mov    rcx,rdi
  401351:	48 01 fa             	add    rdx,rdi
  401354:	69 c0 0d 66 19 00    	imul   eax,eax,0x19660d
  40135a:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  40135e:	48 83 c1 04          	add    rcx,0x4
  401362:	05 5f f3 6e 3c       	add    eax,0x3c6ef35f
  401367:	89 c6                	mov    esi,eax
  401369:	c1 ee 10             	shr    esi,0x10
  40136c:	81 ee 00 80 00 00    	sub    esi,0x8000
  401372:	c5 fa 2a c6          	vcvtsi2ss xmm0,xmm0,esi
  401376:	c5 fa 59 c1          	vmulss xmm0,xmm0,xmm1
  40137a:	c5 fa 11 41 fc       	vmovss DWORD PTR [rcx-0x4],xmm0
  40137f:	48 39 ca             	cmp    rdx,rcx
  401382:	75 d0                	jne    401354 <main+0xb34>
  401384:	89 05 ea 1c 21 00    	mov    DWORD PTR [rip+0x211cea],eax        # 613074 <rng>
  40138a:	83 3d 6f 03 01 00 00 	cmp    DWORD PTR [rip+0x1036f],0x0        # 411700 <nvariants>
  401391:	0f 8e 0a 04 00 00    	jle    4017a1 <main+0xf81>
  401397:	8b 05 63 03 01 00    	mov    eax,DWORD PTR [rip+0x10363]        # 411700 <nvariants>
  40139d:	48 c7 85 f8 fe ff ff 	mov    QWORD PTR [rbp-0x108],0x0
  4013a4:	00 00 00 00 
  4013a8:	ff c8                	dec    eax
  4013aa:	48 89 85 b0 fe ff ff 	mov    QWORD PTR [rbp-0x150],rax
  4013b1:	49 6b c1 24          	imul   rax,r9,0x24
  4013b5:	44 89 ad d8 fe ff ff 	mov    DWORD PTR [rbp-0x128],r13d
  4013bc:	4c 8b ad a8 fe ff ff 	mov    r13,QWORD PTR [rbp-0x158]
  4013c3:	48 89 85 90 fe ff ff 	mov    QWORD PTR [rbp-0x170],rax
  4013ca:	41 8d 46 ff          	lea    eax,[r14-0x1]
  4013ce:	48 ff c0             	inc    rax
  4013d1:	48 6b c0 24          	imul   rax,rax,0x24
  4013d5:	4c 89 d3             	mov    rbx,r10
  4013d8:	48 03 85 10 ff ff ff 	add    rax,QWORD PTR [rbp-0xf0]
  4013df:	48 89 85 a0 fe ff ff 	mov    QWORD PTR [rbp-0x160],rax
  4013e6:	4c 89 c0             	mov    rax,r8
  4013e9:	49 0f af c2          	imul   rax,r10
  4013ed:	4c 8d 24 85 00 00 00 	lea    r12,[rax*4+0x0]
  4013f4:	00 
  4013f5:	bf 44 15 41 00       	mov    edi,0x411544
  4013fa:	e8 71 f3 ff ff       	call   400770 <getenv@plt>
  4013ff:	48 89 c1             	mov    rcx,rax
  401402:	48 85 c0             	test   rax,rax
  401405:	74 75                	je     40147c <main+0xc5c>
  401407:	80 38 00             	cmp    BYTE PTR [rax],0x0
  40140a:	74 48                	je     401454 <main+0xc34>
  40140c:	48 89 9d f0 fe ff ff 	mov    QWORD PTR [rbp-0x110],rbx
  401413:	48 89 cb             	mov    rbx,rcx
  401416:	ba 0a 00 00 00       	mov    edx,0xa
  40141b:	48 8d b5 40 ff ff ff 	lea    rsi,[rbp-0xc0]
  401422:	48 89 df             	mov    rdi,rbx
  401425:	e8 b6 f3 ff ff       	call   4007e0 <strtol@plt>
  40142a:	48 8b 95 40 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xc0]
  401431:	48 39 da             	cmp    rdx,rbx
  401434:	74 17                	je     40144d <main+0xc2d>
  401436:	3b 85 f8 fe ff ff    	cmp    eax,DWORD PTR [rbp-0x108]
  40143c:	74 37                	je     401475 <main+0xc55>
  40143e:	80 3a 00             	cmp    BYTE PTR [rdx],0x0
  401441:	74 0a                	je     40144d <main+0xc2d>
  401443:	80 7a 01 00          	cmp    BYTE PTR [rdx+0x1],0x0
  401447:	48 8d 5a 01          	lea    rbx,[rdx+0x1]
  40144b:	75 c9                	jne    401416 <main+0xbf6>
  40144d:	48 8b 9d f0 fe ff ff 	mov    rbx,QWORD PTR [rbp-0x110]
  401454:	48 8b bd f8 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x108]
  40145b:	48 8d 47 01          	lea    rax,[rdi+0x1]
  40145f:	48 39 bd b0 fe ff ff 	cmp    QWORD PTR [rbp-0x150],rdi
  401466:	0f 84 b2 03 00 00    	je     40181e <main+0xffe>
  40146c:	48 89 85 f8 fe ff ff 	mov    QWORD PTR [rbp-0x108],rax
  401473:	eb 80                	jmp    4013f5 <main+0xbd5>
  401475:	48 8b 9d f0 fe ff ff 	mov    rbx,QWORD PTR [rbp-0x110]
  40147c:	48 8b 85 f8 fe ff ff 	mov    rax,QWORD PTR [rbp-0x108]
  401483:	8b b5 18 ff ff ff    	mov    esi,DWORD PTR [rbp-0xe8]
  401489:	48 c1 e0 05          	shl    rax,0x5
  40148d:	48 8b b8 20 17 41 00 	mov    rdi,QWORD PTR [rax+0x411720]
  401494:	4c 8b 90 28 17 41 00 	mov    r10,QWORD PTR [rax+0x411728]
  40149b:	48 89 bd c0 fe ff ff 	mov    QWORD PTR [rbp-0x140],rdi
  4014a2:	8b b8 34 17 41 00    	mov    edi,DWORD PTR [rax+0x411734]
  4014a8:	44 8b 88 38 17 41 00 	mov    r9d,DWORD PTR [rax+0x411738]
  4014af:	89 bd f0 fe ff ff    	mov    DWORD PTR [rbp-0x110],edi
  4014b5:	85 f6                	test   esi,esi
  4014b7:	0f 8e 15 03 00 00    	jle    4017d2 <main+0xfb2>
  4014bd:	89 f8                	mov    eax,edi
  4014bf:	85 ff                	test   edi,edi
  4014c1:	0f 8e 0b 03 00 00    	jle    4017d2 <main+0xfb2>
  4014c7:	49 8d 7d 04          	lea    rdi,[r13+0x4]
  4014cb:	ff c8                	dec    eax
  4014cd:	c7 85 c8 fe ff ff 00 	mov    DWORD PTR [rbp-0x138],0x0
  4014d4:	00 00 00 
  4014d7:	c7 85 e0 fe ff ff 00 	mov    DWORD PTR [rbp-0x120],0x0
  4014de:	00 00 00 
  4014e1:	48 89 bd 78 fe ff ff 	mov    QWORD PTR [rbp-0x188],rdi
  4014e8:	48 89 85 88 fe ff ff 	mov    QWORD PTR [rbp-0x178],rax
  4014ef:	48 8b 8d a0 fe ff ff 	mov    rcx,QWORD PTR [rbp-0x160]
  4014f6:	4c 8b 85 10 ff ff ff 	mov    r8,QWORD PTR [rbp-0xf0]
  4014fd:	c5 e9 57 d2          	vxorpd xmm2,xmm2,xmm2
  401501:	48 63 85 c8 fe ff ff 	movsxd rax,DWORD PTR [rbp-0x138]
  401508:	48 8b bd 78 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x188]
  40150f:	49 8d 74 85 00       	lea    rsi,[r13+rax*4+0x0]
  401514:	48 03 85 88 fe ff ff 	add    rax,QWORD PTR [rbp-0x178]
  40151b:	4c 8d 1c 87          	lea    r11,[rdi+rax*4]
  40151f:	31 ff                	xor    edi,edi
  401521:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  401528:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  40152c:	45 85 f6             	test   r14d,r14d
  40152f:	0f 8e f8 00 00 00    	jle    40162d <main+0xe0d>
  401535:	48 63 c7             	movsxd rax,edi
  401538:	49 8d 14 87          	lea    rdx,[r15+rax*4]
  40153c:	c5 f9 28 c2          	vmovapd xmm0,xmm2
  401540:	4c 89 c0             	mov    rax,r8
  401543:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  401548:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  40154c:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  401550:	c5 f2 5a 0a          	vcvtss2sd xmm1,xmm1,DWORD PTR [rdx]
  401554:	c5 e2 5a 18          	vcvtss2sd xmm3,xmm3,DWORD PTR [rax]
  401558:	c4 e2 f1 b9 c3       	vfmadd231sd xmm0,xmm1,xmm3
  40155d:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  401561:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  401565:	c5 f2 5a 4a 04       	vcvtss2sd xmm1,xmm1,DWORD PTR [rdx+0x4]
  40156a:	c5 e2 5a 58 04       	vcvtss2sd xmm3,xmm3,DWORD PTR [rax+0x4]
  40156f:	c4 e2 f1 b9 c3       	vfmadd231sd xmm0,xmm1,xmm3
  401574:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  401578:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  40157c:	c5 e2 5a 58 08       	vcvtss2sd xmm3,xmm3,DWORD PTR [rax+0x8]
  401581:	c5 f2 5a 4a 08       	vcvtss2sd xmm1,xmm1,DWORD PTR [rdx+0x8]
  401586:	c4 e2 f9 99 cb       	vfmadd132sd xmm1,xmm0,xmm3
  40158b:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  40158f:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  401593:	c5 fa 5a 04 9a       	vcvtss2sd xmm0,xmm0,DWORD PTR [rdx+rbx*4]
  401598:	c5 e2 5a 58 0c       	vcvtss2sd xmm3,xmm3,DWORD PTR [rax+0xc]
  40159d:	c4 e2 f9 b9 cb       	vfmadd231sd xmm1,xmm0,xmm3
  4015a2:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  4015a6:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  4015aa:	c5 e2 5a 58 10       	vcvtss2sd xmm3,xmm3,DWORD PTR [rax+0x10]
  4015af:	c5 fa 5a 44 9a 04    	vcvtss2sd xmm0,xmm0,DWORD PTR [rdx+rbx*4+0x4]
  4015b5:	c4 e2 f1 99 c3       	vfmadd132sd xmm0,xmm1,xmm3
  4015ba:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  4015be:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  4015c2:	c5 f2 5a 4c 9a 08    	vcvtss2sd xmm1,xmm1,DWORD PTR [rdx+rbx*4+0x8]
  4015c8:	c5 e2 5a 58 14       	vcvtss2sd xmm3,xmm3,DWORD PTR [rax+0x14]
  4015cd:	c4 e2 f1 b9 c3       	vfmadd231sd xmm0,xmm1,xmm3
  4015d2:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  4015d6:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  4015da:	c5 e2 5a 58 18       	vcvtss2sd xmm3,xmm3,DWORD PTR [rax+0x18]
  4015df:	c5 f2 5a 0c da       	vcvtss2sd xmm1,xmm1,DWORD PTR [rdx+rbx*8]
  4015e4:	c4 e2 f9 99 cb       	vfmadd132sd xmm1,xmm0,xmm3
  4015e9:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  4015ed:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  4015f1:	c5 fa 5a 44 da 04    	vcvtss2sd xmm0,xmm0,DWORD PTR [rdx+rbx*8+0x4]
  4015f7:	c5 e2 5a 58 1c       	vcvtss2sd xmm3,xmm3,DWORD PTR [rax+0x1c]
  4015fc:	c4 e2 f9 b9 cb       	vfmadd231sd xmm1,xmm0,xmm3
  401601:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  401605:	c5 e2 5a 58 20       	vcvtss2sd xmm3,xmm3,DWORD PTR [rax+0x20]
  40160a:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  40160e:	48 83 c0 24          	add    rax,0x24
  401612:	c5 fa 5a 44 da 08    	vcvtss2sd xmm0,xmm0,DWORD PTR [rdx+rbx*8+0x8]
  401618:	4c 01 e2             	add    rdx,r12
  40161b:	c4 e2 f1 99 c3       	vfmadd132sd xmm0,xmm1,xmm3
  401620:	48 39 c1             	cmp    rcx,rax
  401623:	0f 85 1f ff ff ff    	jne    401548 <main+0xd28>
  401629:	c5 fb 5a c0          	vcvtsd2ss xmm0,xmm0,xmm0
  40162d:	c5 fa 11 06          	vmovss DWORD PTR [rsi],xmm0
  401631:	48 83 c6 04          	add    rsi,0x4
  401635:	44 01 cf             	add    edi,r9d
  401638:	49 39 f3             	cmp    r11,rsi
  40163b:	0f 85 e7 fe ff ff    	jne    401528 <main+0xd08>
  401641:	ff 85 e0 fe ff ff    	inc    DWORD PTR [rbp-0x120]
  401647:	48 8b bd 90 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x170]
  40164e:	8b b5 f0 fe ff ff    	mov    esi,DWORD PTR [rbp-0x110]
  401654:	49 01 f8             	add    r8,rdi
  401657:	8b 85 e0 fe ff ff    	mov    eax,DWORD PTR [rbp-0x120]
  40165d:	01 b5 c8 fe ff ff    	add    DWORD PTR [rbp-0x138],esi
  401663:	48 01 f9             	add    rcx,rdi
  401666:	39 85 18 ff ff ff    	cmp    DWORD PTR [rbp-0xe8],eax
  40166c:	0f 85 8f fe ff ff    	jne    401501 <main+0xce1>
  401672:	8b 85 d8 fe ff ff    	mov    eax,DWORD PTR [rbp-0x128]
  401678:	48 83 ec 08          	sub    rsp,0x8
  40167c:	50                   	push   rax
  40167d:	48 8b 95 08 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xf8]
  401684:	44 8b 8d 00 ff ff ff 	mov    r9d,DWORD PTR [rbp-0x100]
  40168b:	44 8b 85 18 ff ff ff 	mov    r8d,DWORD PTR [rbp-0xe8]
  401692:	48 8b b5 10 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xf0]
  401699:	44 89 f1             	mov    ecx,r14d
  40169c:	4c 89 ff             	mov    rdi,r15
  40169f:	41 ff d2             	call   r10
  4016a2:	8b 85 f0 fe ff ff    	mov    eax,DWORD PTR [rbp-0x110]
  4016a8:	5a                   	pop    rdx
  4016a9:	0f af 85 18 ff ff ff 	imul   eax,DWORD PTR [rbp-0xe8]
  4016b0:	59                   	pop    rcx
  4016b1:	48 98                	cdqe   
  4016b3:	48 8b b5 08 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xf8]
  4016ba:	c5 fa 10 2d 72 ff 00 	vmovss xmm5,DWORD PTR [rip+0xff72]        # 411634 <__dso_handle+0x12c>
  4016c1:	00 
  4016c2:	c5 fa 10 16          	vmovss xmm2,DWORD PTR [rsi]
  4016c6:	c4 c1 7a 10 45 00    	vmovss xmm0,DWORD PTR [r13+0x0]
  4016cc:	c5 f8 28 ca          	vmovaps xmm1,xmm2
  4016d0:	c5 f0 54 0d e8 ff 00 	vandps xmm1,xmm1,XMMWORD PTR [rip+0xffe8]        # 4116c0 <__dso_handle+0x1b8>
  4016d7:	00 
  4016d8:	c5 f8 2e e9          	vucomiss xmm5,xmm1
  4016dc:	0f 82 f7 05 00 00    	jb     401cd9 <main+0x14b9>
  4016e2:	c5 ea 5c c8          	vsubss xmm1,xmm2,xmm0
  4016e6:	c5 fb 10 1d 12 ff 00 	vmovsd xmm3,QWORD PTR [rip+0xff12]        # 411600 <__dso_handle+0xf8>
  4016ed:	00 
  4016ee:	c5 f8 54 05 ca ff 00 	vandps xmm0,xmm0,XMMWORD PTR [rip+0xffca]        # 4116c0 <__dso_handle+0x1b8>
  4016f5:	00 
  4016f6:	c5 fb 10 25 0a ff 00 	vmovsd xmm4,QWORD PTR [rip+0xff0a]        # 411608 <__dso_handle+0x100>
  4016fd:	00 
  4016fe:	c5 fa 5a c0          	vcvtss2sd xmm0,xmm0,xmm0
  401702:	c4 e2 d9 99 c3       	vfmadd132sd xmm0,xmm4,xmm3
  401707:	c5 f0 54 0d b1 ff 00 	vandps xmm1,xmm1,XMMWORD PTR [rip+0xffb1]        # 4116c0 <__dso_handle+0x1b8>
  40170e:	00 
  40170f:	c5 f2 5a c9          	vcvtss2sd xmm1,xmm1,xmm1
  401713:	c5 f9 2f c8          	vcomisd xmm1,xmm0
  401717:	0f 87 bc 05 00 00    	ja     401cd9 <main+0x14b9>
  40171d:	31 c9                	xor    ecx,ecx
  40171f:	eb 27                	jmp    401748 <main+0xf28>
  401721:	c5 ea 5c c8          	vsubss xmm1,xmm2,xmm0
  401725:	c5 f8 54 05 93 ff 00 	vandps xmm0,xmm0,XMMWORD PTR [rip+0xff93]        # 4116c0 <__dso_handle+0x1b8>
  40172c:	00 
  40172d:	c5 fa 5a c0          	vcvtss2sd xmm0,xmm0,xmm0
  401731:	c4 e2 d9 99 c3       	vfmadd132sd xmm0,xmm4,xmm3
  401736:	c5 f0 54 0d 82 ff 00 	vandps xmm1,xmm1,XMMWORD PTR [rip+0xff82]        # 4116c0 <__dso_handle+0x1b8>
  40173d:	00 
  40173e:	c5 f2 5a c9          	vcvtss2sd xmm1,xmm1,xmm1
  401742:	c5 f9 2f c8          	vcomisd xmm1,xmm0
  401746:	77 32                	ja     40177a <main+0xf5a>
  401748:	48 ff c1             	inc    rcx
  40174b:	48 39 c1             	cmp    rcx,rax
  40174e:	0f 84 00 fd ff ff    	je     401454 <main+0xc34>
  401754:	c5 fa 10 14 8e       	vmovss xmm2,DWORD PTR [rsi+rcx*4]
  401759:	48 8d 14 8d 00 00 00 	lea    rdx,[rcx*4+0x0]
  401760:	00 
  401761:	c5 f8 28 ca          	vmovaps xmm1,xmm2
  401765:	c5 f0 54 0d 53 ff 00 	vandps xmm1,xmm1,XMMWORD PTR [rip+0xff53]        # 4116c0 <__dso_handle+0x1b8>
  40176c:	00 
  40176d:	c4 c1 7a 10 44 8d 00 	vmovss xmm0,DWORD PTR [r13+rcx*4+0x0]
  401774:	c5 f8 2e e9          	vucomiss xmm5,xmm1
  401778:	73 a7                	jae    401721 <main+0xf01>
  40177a:	48 8b 85 a8 fe ff ff 	mov    rax,QWORD PTR [rbp-0x158]
  401781:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401785:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  401789:	c5 f2 5a 0c 10       	vcvtss2sd xmm1,xmm1,DWORD PTR [rax+rdx*1]
  40178e:	c5 fa 5a c2          	vcvtss2sd xmm0,xmm0,xmm2
  401792:	48 8b 95 c0 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x140]
  401799:	e9 e4 f8 ff ff       	jmp    401082 <main+0x862>
  40179e:	4d 89 f7             	mov    r15,r14
  4017a1:	4c 89 ff             	mov    rdi,r15
  4017a4:	e8 d7 ef ff ff       	call   400780 <free@plt>
  4017a9:	48 8b bd 10 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xf0]
  4017b0:	e8 cb ef ff ff       	call   400780 <free@plt>
  4017b5:	48 8b bd 08 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xf8]
  4017bc:	e8 bf ef ff ff       	call   400780 <free@plt>
  4017c1:	48 8b bd a8 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x158]
  4017c8:	e8 b3 ef ff ff       	call   400780 <free@plt>
  4017cd:	e9 bd f9 ff ff       	jmp    40118f <main+0x96f>
  4017d2:	50                   	push   rax
  4017d3:	8b 85 d8 fe ff ff    	mov    eax,DWORD PTR [rbp-0x128]
  4017d9:	48 8b 95 08 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xf8]
  4017e0:	50                   	push   rax
  4017e1:	44 8b 8d 00 ff ff ff 	mov    r9d,DWORD PTR [rbp-0x100]
  4017e8:	44 8b 85 18 ff ff ff 	mov    r8d,DWORD PTR [rbp-0xe8]
  4017ef:	48 8b b5 10 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xf0]
  4017f6:	44 89 f1             	mov    ecx,r14d
  4017f9:	4c 89 ff             	mov    rdi,r15
  4017fc:	41 ff d2             	call   r10
  4017ff:	8b 85 f0 fe ff ff    	mov    eax,DWORD PTR [rbp-0x110]
  401805:	5a                   	pop    rdx
  401806:	0f af 85 18 ff ff ff 	imul   eax,DWORD PTR [rbp-0xe8]
  40180d:	59                   	pop    rcx
  40180e:	48 98                	cdqe   
  401810:	48 85 c0             	test   rax,rax
  401813:	0f 85 9a fe ff ff    	jne    4016b3 <main+0xe93>
  401819:	e9 36 fc ff ff       	jmp    401454 <main+0xc34>
  40181e:	8b 85 98 fe ff ff    	mov    eax,DWORD PTR [rbp-0x168]
  401824:	83 bd bc fe ff ff 00 	cmp    DWORD PTR [rbp-0x144],0x0
  40182b:	44 8b ad d8 fe ff ff 	mov    r13d,DWORD PTR [rbp-0x128]
  401832:	89 85 b0 fe ff ff    	mov    DWORD PTR [rbp-0x150],eax
  401838:	c7 85 c8 fe ff ff 00 	mov    DWORD PTR [rbp-0x138],0x0
  40183f:	00 00 00 
  401842:	0f 8e 59 ff ff ff    	jle    4017a1 <main+0xf81>
  401848:	4c 89 f8             	mov    rax,r15
  40184b:	8b bd c8 fe ff ff    	mov    edi,DWORD PTR [rbp-0x138]
  401851:	45 89 f7             	mov    r15d,r14d
  401854:	49 89 c6             	mov    r14,rax
  401857:	8d 04 bf             	lea    eax,[rdi+rdi*4]
  40185a:	8d 04 47             	lea    eax,[rdi+rax*2]
  40185d:	89 85 d8 fe ff ff    	mov    DWORD PTR [rbp-0x128],eax
  401863:	eb 1c                	jmp    401881 <main+0x1061>
  401865:	0f 1f 00             	nop    DWORD PTR [rax]
  401868:	83 85 d8 fe ff ff 07 	add    DWORD PTR [rbp-0x128],0x7
  40186f:	8b 85 d8 fe ff ff    	mov    eax,DWORD PTR [rbp-0x128]
  401875:	39 85 b0 fe ff ff    	cmp    DWORD PTR [rbp-0x150],eax
  40187b:	0f 84 2b 04 00 00    	je     401cac <main+0x148c>
  401881:	8b 85 d8 fe ff ff    	mov    eax,DWORD PTR [rbp-0x128]
  401887:	bf 44 15 41 00       	mov    edi,0x411544
  40188c:	99                   	cdq    
  40188d:	f7 3d 6d fe 00 00    	idiv   DWORD PTR [rip+0xfe6d]        # 411700 <nvariants>
  401893:	89 95 c0 fe ff ff    	mov    DWORD PTR [rbp-0x140],edx
  401899:	e8 d2 ee ff ff       	call   400770 <getenv@plt>
  40189e:	48 89 c3             	mov    rbx,rax
  4018a1:	48 85 c0             	test   rax,rax
  4018a4:	74 4b                	je     4018f1 <main+0x10d1>
  4018a6:	80 38 00             	cmp    BYTE PTR [rax],0x0
  4018a9:	44 8b a5 c0 fe ff ff 	mov    r12d,DWORD PTR [rbp-0x140]
  4018b0:	74 b6                	je     401868 <main+0x1048>
  4018b2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  4018b8:	ba 0a 00 00 00       	mov    edx,0xa
  4018bd:	48 8d b5 40 ff ff ff 	lea    rsi,[rbp-0xc0]
  4018c4:	48 89 df             	mov    rdi,rbx
  4018c7:	e8 14 ef ff ff       	call   4007e0 <strtol@plt>
  4018cc:	48 8b 95 40 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xc0]
  4018d3:	48 39 da             	cmp    rdx,rbx
  4018d6:	74 90                	je     401868 <main+0x1048>
  4018d8:	41 39 c4             	cmp    r12d,eax
  4018db:	74 14                	je     4018f1 <main+0x10d1>
  4018dd:	80 3a 00             	cmp    BYTE PTR [rdx],0x0
  4018e0:	74 86                	je     401868 <main+0x1048>
  4018e2:	80 7a 01 00          	cmp    BYTE PTR [rdx+0x1],0x0
  4018e6:	48 8d 5a 01          	lea    rbx,[rdx+0x1]
  4018ea:	75 cc                	jne    4018b8 <main+0x1098>
  4018ec:	e9 77 ff ff ff       	jmp    401868 <main+0x1048>
  4018f1:	48 63 85 c0 fe ff ff 	movsxd rax,DWORD PTR [rbp-0x140]
  4018f8:	41 bc 64 00 00 00    	mov    r12d,0x64
  4018fe:	48 c1 e0 05          	shl    rax,0x5
  401902:	48 8d 90 20 17 41 00 	lea    rdx,[rax+0x411720]
  401909:	48 8b 80 20 17 41 00 	mov    rax,QWORD PTR [rax+0x411720]
  401910:	48 8b 5a 08          	mov    rbx,QWORD PTR [rdx+0x8]
  401914:	48 89 85 90 fe ff ff 	mov    QWORD PTR [rbp-0x170],rax
  40191b:	8b 42 14             	mov    eax,DWORD PTR [rdx+0x14]
  40191e:	89 85 a0 fe ff ff    	mov    DWORD PTR [rbp-0x160],eax
  401924:	8b 42 18             	mov    eax,DWORD PTR [rdx+0x18]
  401927:	89 85 88 fe ff ff    	mov    DWORD PTR [rbp-0x178],eax
  40192d:	0f 1f 00             	nop    DWORD PTR [rax]
  401930:	48 83 ec 08          	sub    rsp,0x8
  401934:	41 55                	push   r13
  401936:	44 8b 8d 00 ff ff ff 	mov    r9d,DWORD PTR [rbp-0x100]
  40193d:	44 8b 85 18 ff ff ff 	mov    r8d,DWORD PTR [rbp-0xe8]
  401944:	48 8b 95 08 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xf8]
  40194b:	48 8b b5 10 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xf0]
  401952:	44 89 f9             	mov    ecx,r15d
  401955:	4c 89 f7             	mov    rdi,r14
  401958:	ff d3                	call   rbx
  40195a:	41 5a                	pop    r10
  40195c:	41 5b                	pop    r11
  40195e:	41 ff cc             	dec    r12d
  401961:	75 cd                	jne    401930 <main+0x1110>
  401963:	b8 01 00 00 00       	mov    eax,0x1
  401968:	4c 89 b5 f8 fe ff ff 	mov    QWORD PTR [rbp-0x108],r14
  40196f:	41 89 c6             	mov    r14d,eax
  401972:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  401978:	48 8d b5 40 ff ff ff 	lea    rsi,[rbp-0xc0]
  40197f:	bf 01 00 00 00       	mov    edi,0x1
  401984:	e8 27 ee ff ff       	call   4007b0 <clock_gettime@plt>
  401989:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  40198d:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401991:	c4 e1 f3 2a 8d 48 ff 	vcvtsi2sd xmm1,xmm1,QWORD PTR [rbp-0xb8]
  401998:	ff ff 
  40199a:	c4 e1 fb 2a 85 40 ff 	vcvtsi2sd xmm0,xmm0,QWORD PTR [rbp-0xc0]
  4019a1:	ff ff 
  4019a3:	45 31 e4             	xor    r12d,r12d
  4019a6:	44 89 e0             	mov    eax,r12d
  4019a9:	49 89 dc             	mov    r12,rbx
  4019ac:	c4 e2 f9 99 0d 5b fc 	vfmadd132sd xmm1,xmm0,QWORD PTR [rip+0xfc5b]        # 411610 <__dso_handle+0x108>
  4019b3:	00 00 
  4019b5:	89 c3                	mov    ebx,eax
  4019b7:	c5 fb 11 8d f0 fe ff 	vmovsd QWORD PTR [rbp-0x110],xmm1
  4019be:	ff 
  4019bf:	eb 0a                	jmp    4019cb <main+0x11ab>
  4019c1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  4019c8:	44 89 d3             	mov    ebx,r10d
  4019cb:	48 83 ec 08          	sub    rsp,0x8
  4019cf:	41 55                	push   r13
  4019d1:	44 8b 8d 00 ff ff ff 	mov    r9d,DWORD PTR [rbp-0x100]
  4019d8:	44 8b 85 18 ff ff ff 	mov    r8d,DWORD PTR [rbp-0xe8]
  4019df:	48 8b 95 08 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xf8]
  4019e6:	48 8b b5 10 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xf0]
  4019ed:	48 8b bd f8 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x108]
  4019f4:	44 89 f9             	mov    ecx,r15d
  4019f7:	41 ff d4             	call   r12
  4019fa:	41 58                	pop    r8
  4019fc:	44 8d 53 01          	lea    r10d,[rbx+0x1]
  401a00:	41 59                	pop    r9
  401a02:	45 39 d6             	cmp    r14d,r10d
  401a05:	75 c1                	jne    4019c8 <main+0x11a8>
  401a07:	89 d8                	mov    eax,ebx
  401a09:	48 8d b5 40 ff ff ff 	lea    rsi,[rbp-0xc0]
  401a10:	bf 01 00 00 00       	mov    edi,0x1
  401a15:	44 89 95 e0 fe ff ff 	mov    DWORD PTR [rbp-0x120],r10d
  401a1c:	4c 89 e3             	mov    rbx,r12
  401a1f:	41 89 c4             	mov    r12d,eax
  401a22:	e8 89 ed ff ff       	call   4007b0 <clock_gettime@plt>
  401a27:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401a2b:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  401a2f:	c4 e1 fb 2a 85 48 ff 	vcvtsi2sd xmm0,xmm0,QWORD PTR [rbp-0xb8]
  401a36:	ff ff 
  401a38:	c4 e1 f3 2a 8d 40 ff 	vcvtsi2sd xmm1,xmm1,QWORD PTR [rbp-0xc0]
  401a3f:	ff ff 
  401a41:	c5 fb 10 ad e8 fe ff 	vmovsd xmm5,QWORD PTR [rbp-0x118]
  401a48:	ff 
  401a49:	c4 e2 f1 99 05 be fb 	vfmadd132sd xmm0,xmm1,QWORD PTR [rip+0xfbbe]        # 411610 <__dso_handle+0x108>
  401a50:	00 00 
  401a52:	c5 fb 5c 85 f0 fe ff 	vsubsd xmm0,xmm0,QWORD PTR [rbp-0x110]
  401a59:	ff 
  401a5a:	c5 f9 2f e8          	vcomisd xmm5,xmm0
  401a5e:	0f 87 22 02 00 00    	ja     401c86 <main+0x1466>
  401a64:	44 8b 95 e0 fe ff ff 	mov    r10d,DWORD PTR [rbp-0x120]
  401a6b:	48 8d b5 40 ff ff ff 	lea    rsi,[rbp-0xc0]
  401a72:	bf 01 00 00 00       	mov    edi,0x1
  401a77:	4c 8b b5 f8 fe ff ff 	mov    r14,QWORD PTR [rbp-0x108]
  401a7e:	44 89 95 f8 fe ff ff 	mov    DWORD PTR [rbp-0x108],r10d
  401a85:	e8 26 ed ff ff       	call   4007b0 <clock_gettime@plt>
  401a8a:	c5 f1 57 c9          	vxorpd xmm1,xmm1,xmm1
  401a8e:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401a92:	c4 e1 f3 2a 8d 48 ff 	vcvtsi2sd xmm1,xmm1,QWORD PTR [rbp-0xb8]
  401a99:	ff ff 
  401a9b:	c4 e1 fb 2a 85 40 ff 	vcvtsi2sd xmm0,xmm0,QWORD PTR [rbp-0xc0]
  401aa2:	ff ff 
  401aa4:	c4 e2 f9 99 0d 63 fb 	vfmadd132sd xmm1,xmm0,QWORD PTR [rip+0xfb63]        # 411610 <__dso_handle+0x108>
  401aab:	00 00 
  401aad:	c5 fb 11 8d f0 fe ff 	vmovsd QWORD PTR [rbp-0x110],xmm1
  401ab4:	ff 
  401ab5:	0f ae e8             	lfence 
  401ab8:	0f 31                	rdtsc  
  401aba:	48 c1 e2 20          	shl    rdx,0x20
  401abe:	48 09 d0             	or     rax,rdx
  401ac1:	48 89 85 e0 fe ff ff 	mov    QWORD PTR [rbp-0x120],rax
  401ac8:	31 c0                	xor    eax,eax
  401aca:	0f ae e8             	lfence 
  401acd:	44 8b 95 f8 fe ff ff 	mov    r10d,DWORD PTR [rbp-0x108]
  401ad4:	44 89 a5 f8 fe ff ff 	mov    DWORD PTR [rbp-0x108],r12d
  401adb:	44 89 95 78 fe ff ff 	mov    DWORD PTR [rbp-0x188],r10d
  401ae2:	41 89 c4             	mov    r12d,eax
  401ae5:	eb 0c                	jmp    401af3 <main+0x12d3>
  401ae7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  401aee:	00 00 
  401af0:	41 89 d4             	mov    r12d,edx
  401af3:	48 83 ec 08          	sub    rsp,0x8
  401af7:	41 55                	push   r13
  401af9:	48 8b 95 08 ff ff ff 	mov    rdx,QWORD PTR [rbp-0xf8]
  401b00:	48 8b b5 10 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xf0]
  401b07:	44 8b 8d 00 ff ff ff 	mov    r9d,DWORD PTR [rbp-0x100]
  401b0e:	44 8b 85 18 ff ff ff 	mov    r8d,DWORD PTR [rbp-0xe8]
  401b15:	4c 89 f7             	mov    rdi,r14
  401b18:	44 89 f9             	mov    ecx,r15d
  401b1b:	ff d3                	call   rbx
  401b1d:	5e                   	pop    rsi
  401b1e:	41 8d 54 24 01       	lea    edx,[r12+0x1]
  401b23:	5f                   	pop    rdi
  401b24:	44 39 a5 f8 fe ff ff 	cmp    DWORD PTR [rbp-0x108],r12d
  401b2b:	75 c3                	jne    401af0 <main+0x12d0>
  401b2d:	44 8b 95 78 fe ff ff 	mov    r10d,DWORD PTR [rbp-0x188]
  401b34:	44 89 95 f8 fe ff ff 	mov    DWORD PTR [rbp-0x108],r10d
  401b3b:	0f ae e8             	lfence 
  401b3e:	0f 31                	rdtsc  
  401b40:	0f ae e8             	lfence 
  401b43:	bf 01 00 00 00       	mov    edi,0x1
  401b48:	48 89 c3             	mov    rbx,rax
  401b4b:	48 c1 e2 20          	shl    rdx,0x20
  401b4f:	48 8d b5 40 ff ff ff 	lea    rsi,[rbp-0xc0]
  401b56:	48 09 d3             	or     rbx,rdx
  401b59:	e8 52 ec ff ff       	call   4007b0 <clock_gettime@plt>
  401b5e:	c5 d1 57 ed          	vxorpd xmm5,xmm5,xmm5
  401b62:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401b66:	c4 e1 fb 2a 85 40 ff 	vcvtsi2sd xmm0,xmm0,QWORD PTR [rbp-0xc0]
  401b6d:	ff ff 
  401b6f:	c4 e1 d3 2a ad 48 ff 	vcvtsi2sd xmm5,xmm5,QWORD PTR [rbp-0xb8]
  401b76:	ff ff 
  401b78:	48 8b 85 08 ff ff ff 	mov    rax,QWORD PTR [rbp-0xf8]
  401b7f:	c5 d9 57 e4          	vxorpd xmm4,xmm4,xmm4
  401b83:	c5 db 2a a5 18 ff ff 	vcvtsi2sd xmm4,xmm4,DWORD PTR [rbp-0xe8]
  401b8a:	ff 
  401b8b:	c4 e2 f9 99 2d 7c fa 	vfmadd132sd xmm5,xmm0,QWORD PTR [rip+0xfa7c]        # 411610 <__dso_handle+0x108>
  401b92:	00 00 
  401b94:	c5 fa 10 00          	vmovss xmm0,DWORD PTR [rax]
  401b98:	44 8b 95 f8 fe ff ff 	mov    r10d,DWORD PTR [rbp-0x108]
  401b9f:	c5 fa 11 05 05 15 21 	vmovss DWORD PTR [rip+0x211505],xmm0        # 6130ac <sink>
  401ba6:	00 
  401ba7:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401bab:	c5 fb 2a 85 a0 fe ff 	vcvtsi2sd xmm0,xmm0,DWORD PTR [rbp-0x160]
  401bb2:	ff 
  401bb3:	c5 d3 5c ad f0 fe ff 	vsubsd xmm5,xmm5,QWORD PTR [rbp-0x110]
  401bba:	ff 
  401bbb:	c5 fb 10 35 5d fa 00 	vmovsd xmm6,QWORD PTR [rip+0xfa5d]        # 411620 <__dso_handle+0x118>
  401bc2:	00 
  401bc3:	c5 fb 58 c0          	vaddsd xmm0,xmm0,xmm0
  401bc7:	c5 fb 59 e4          	vmulsd xmm4,xmm0,xmm4
  401bcb:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401bcf:	c4 c1 7b 2a c7       	vcvtsi2sd xmm0,xmm0,r15d
  401bd4:	c5 db 59 e0          	vmulsd xmm4,xmm4,xmm0
  401bd8:	c5 f9 57 c0          	vxorpd xmm0,xmm0,xmm0
  401bdc:	c4 c1 7b 2a c2       	vcvtsi2sd xmm0,xmm0,r10d
  401be1:	c5 db 59 25 2f fa 00 	vmulsd xmm4,xmm4,QWORD PTR [rip+0xfa2f]        # 411618 <__dso_handle+0x110>
  401be8:	00 
  401be9:	c5 fb 59 d4          	vmulsd xmm2,xmm0,xmm4
  401bed:	c5 eb 5e d5          	vdivsd xmm2,xmm2,xmm5
  401bf1:	c5 eb 5e d6          	vdivsd xmm2,xmm2,xmm6
  401bf5:	48 2b 9d e0 fe ff ff 	sub    rbx,QWORD PTR [rbp-0x120]
  401bfc:	0f 88 8c 00 00 00    	js     401c8e <main+0x146e>
  401c02:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  401c06:	c4 e1 e3 2a db       	vcvtsi2sd xmm3,xmm3,rbx
  401c0b:	c5 e3 59 1d 15 fa 00 	vmulsd xmm3,xmm3,QWORD PTR [rip+0xfa15]        # 411628 <__dso_handle+0x120>
  401c12:	00 
  401c13:	c5 d3 59 ee          	vmulsd xmm5,xmm5,xmm6
  401c17:	8b 85 c8 fe ff ff    	mov    eax,DWORD PTR [rbp-0x138]
  401c1d:	48 83 ec 08          	sub    rsp,0x8
  401c21:	50                   	push   rax
  401c22:	8b 85 88 fe ff ff    	mov    eax,DWORD PTR [rbp-0x178]
  401c28:	44 8b 85 00 ff ff ff 	mov    r8d,DWORD PTR [rbp-0x100]
  401c2f:	50                   	push   rax
  401c30:	8b 85 a0 fe ff ff    	mov    eax,DWORD PTR [rbp-0x160]
  401c36:	8b 8d 18 ff ff ff    	mov    ecx,DWORD PTR [rbp-0xe8]
  401c3c:	50                   	push   rax
  401c3d:	8b 85 c0 fe ff ff    	mov    eax,DWORD PTR [rbp-0x140]
  401c43:	8b b5 80 fe ff ff    	mov    esi,DWORD PTR [rbp-0x180]
  401c49:	ff b5 90 fe ff ff    	push   QWORD PTR [rbp-0x170]
  401c4f:	45 89 e9             	mov    r9d,r13d
  401c52:	c5 e3 5e c8          	vdivsd xmm1,xmm3,xmm0
  401c56:	50                   	push   rax
  401c57:	44 89 fa             	mov    edx,r15d
  401c5a:	bf c8 15 41 00       	mov    edi,0x4115c8
  401c5f:	b8 03 00 00 00       	mov    eax,0x3
  401c64:	c5 d3 5e c0          	vdivsd xmm0,xmm5,xmm0
  401c68:	c5 db 5e c9          	vdivsd xmm1,xmm4,xmm1
  401c6c:	e8 4f eb ff ff       	call   4007c0 <printf@plt>
  401c71:	48 8b 3d 08 14 21 00 	mov    rdi,QWORD PTR [rip+0x211408]        # 613080 <stdout@@GLIBC_2.2.5>
  401c78:	48 83 c4 30          	add    rsp,0x30
  401c7c:	e8 6f eb ff ff       	call   4007f0 <fflush@plt>
  401c81:	e9 e2 fb ff ff       	jmp    401868 <main+0x1048>
  401c86:	45 01 f6             	add    r14d,r14d
  401c89:	e9 ea fc ff ff       	jmp    401978 <main+0x1158>
  401c8e:	48 89 d8             	mov    rax,rbx
  401c91:	48 d1 e8             	shr    rax,1
  401c94:	83 e3 01             	and    ebx,0x1
  401c97:	48 09 d8             	or     rax,rbx
  401c9a:	c5 e1 57 db          	vxorpd xmm3,xmm3,xmm3
  401c9e:	c4 e1 e3 2a d8       	vcvtsi2sd xmm3,xmm3,rax
  401ca3:	c5 e3 58 db          	vaddsd xmm3,xmm3,xmm3
  401ca7:	e9 5f ff ff ff       	jmp    401c0b <main+0x13eb>
  401cac:	ff 85 c8 fe ff ff    	inc    DWORD PTR [rbp-0x138]
  401cb2:	83 85 b0 fe ff ff 0b 	add    DWORD PTR [rbp-0x150],0xb
  401cb9:	8b 85 c8 fe ff ff    	mov    eax,DWORD PTR [rbp-0x138]
  401cbf:	39 85 bc fe ff ff    	cmp    DWORD PTR [rbp-0x144],eax
  401cc5:	0f 84 d3 fa ff ff    	je     40179e <main+0xf7e>
  401ccb:	89 c7                	mov    edi,eax
  401ccd:	e9 85 fb ff ff       	jmp    401857 <main+0x1037>
  401cd2:	31 d2                	xor    edx,edx
  401cd4:	e9 43 f3 ff ff       	jmp    40101c <main+0x7fc>
  401cd9:	31 d2                	xor    edx,edx
  401cdb:	31 c9                	xor    ecx,ecx
  401cdd:	e9 98 fa ff ff       	jmp    40177a <main+0xf5a>

0000000000401ce2 <.annobin_elf_init.c.hot>:
  401ce2:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  401ce9:	00 00 00 
  401cec:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000000401cf0 <_start>:
  401cf0:	f3 0f 1e fa          	endbr64 
  401cf4:	31 ed                	xor    ebp,ebp
  401cf6:	49 89 d1             	mov    r9,rdx
  401cf9:	5e                   	pop    rsi
  401cfa:	48 89 e2             	mov    rdx,rsp
  401cfd:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
  401d01:	50                   	push   rax
  401d02:	54                   	push   rsp
  401d03:	49 c7 c0 b0 14 41 00 	mov    r8,0x4114b0
  401d0a:	48 c7 c1 40 14 41 00 	mov    rcx,0x411440
  401d11:	48 c7 c7 20 08 40 00 	mov    rdi,0x400820
  401d18:	ff 15 ca 12 21 00    	call   QWORD PTR [rip+0x2112ca]        # 612fe8 <__libc_start_main@GLIBC_2.2.5>
  401d1e:	f4                   	hlt    

0000000000401d1f <.annobin_init.c>:
  401d1f:	90                   	nop

0000000000401d20 <_dl_relocate_static_pie>:
  401d20:	f3 0f 1e fa          	endbr64 
  401d24:	c3                   	ret    

0000000000401d25 <.annobin__dl_relocate_static_pie.end>:
  401d25:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  401d2c:	00 00 00 
  401d2f:	90                   	nop

0000000000401d30 <deregister_tm_clones>:
  401d30:	48 8d 3d 41 13 21 00 	lea    rdi,[rip+0x211341]        # 613078 <__TMC_END__>
  401d37:	48 8d 05 3a 13 21 00 	lea    rax,[rip+0x21133a]        # 613078 <__TMC_END__>
  401d3e:	48 39 f8             	cmp    rax,rdi
  401d41:	74 15                	je     401d58 <deregister_tm_clones+0x28>
  401d43:	48 8b 05 96 12 21 00 	mov    rax,QWORD PTR [rip+0x211296]        # 612fe0 <_ITM_deregisterTMCloneTable@Base>
  401d4a:	48 85 c0             	test   rax,rax
  401d4d:	74 09                	je     401d58 <deregister_tm_clones+0x28>
  401d4f:	ff e0                	jmp    rax
  401d51:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  401d58:	c3                   	ret    
  401d59:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000401d60 <register_tm_clones>:
  401d60:	48 8d 3d 11 13 21 00 	lea    rdi,[rip+0x211311]        # 613078 <__TMC_END__>
  401d67:	48 8d 35 0a 13 21 00 	lea    rsi,[rip+0x21130a]        # 613078 <__TMC_END__>
  401d6e:	48 29 fe             	sub    rsi,rdi
  401d71:	48 c1 fe 03          	sar    rsi,0x3
  401d75:	48 89 f0             	mov    rax,rsi
  401d78:	48 c1 e8 3f          	shr    rax,0x3f
  401d7c:	48 01 c6             	add    rsi,rax
  401d7f:	48 d1 fe             	sar    rsi,1
  401d82:	74 14                	je     401d98 <register_tm_clones+0x38>
  401d84:	48 8b 05 6d 12 21 00 	mov    rax,QWORD PTR [rip+0x21126d]        # 612ff8 <_ITM_registerTMCloneTable@Base>
  401d8b:	48 85 c0             	test   rax,rax
  401d8e:	74 08                	je     401d98 <register_tm_clones+0x38>
  401d90:	ff e0                	jmp    rax
  401d92:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  401d98:	c3                   	ret    
  401d99:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000401da0 <__do_global_dtors_aux>:
  401da0:	f3 0f 1e fa          	endbr64 
  401da4:	80 3d fd 12 21 00 00 	cmp    BYTE PTR [rip+0x2112fd],0x0        # 6130a8 <completed.7303>
  401dab:	75 13                	jne    401dc0 <__do_global_dtors_aux+0x20>
  401dad:	55                   	push   rbp
  401dae:	48 89 e5             	mov    rbp,rsp
  401db1:	e8 7a ff ff ff       	call   401d30 <deregister_tm_clones>
  401db6:	c6 05 eb 12 21 00 01 	mov    BYTE PTR [rip+0x2112eb],0x1        # 6130a8 <completed.7303>
  401dbd:	5d                   	pop    rbp
  401dbe:	c3                   	ret    
  401dbf:	90                   	nop
  401dc0:	c3                   	ret    
  401dc1:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  401dc8:	00 00 00 00 
  401dcc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000000401dd0 <frame_dummy>:
  401dd0:	f3 0f 1e fa          	endbr64 
  401dd4:	eb 8a                	jmp    401d60 <register_tm_clones>
  401dd6:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  401ddd:	00 00 00 

0000000000401de0 <buf>:
  401de0:	48 83 ec 18          	sub    rsp,0x18
  401de4:	48 8d 14 bd 00 00 00 	lea    rdx,[rdi*4+0x0]
  401deb:	00 
  401dec:	be 40 00 00 00       	mov    esi,0x40
  401df1:	48 8d 7c 24 08       	lea    rdi,[rsp+0x8]
  401df6:	e8 15 ea ff ff       	call   400810 <posix_memalign@plt>
  401dfb:	85 c0                	test   eax,eax
  401dfd:	74 11                	je     401e10 <buf+0x30>
  401dff:	bf 02 00 00 00       	mov    edi,0x2
  401e04:	e8 f7 e9 ff ff       	call   400800 <exit@plt>
  401e09:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  401e10:	48 8b 44 24 08       	mov    rax,QWORD PTR [rsp+0x8]
  401e15:	48 83 c4 18          	add    rsp,0x18
  401e19:	c3                   	ret    
  401e1a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000401e20 <s1_o4_v3>:
  401e20:	55                   	push   rbp
  401e21:	48 89 e5             	mov    rbp,rsp
  401e24:	41 57                	push   r15
  401e26:	41 56                	push   r14
  401e28:	41 55                	push   r13
  401e2a:	41 54                	push   r12
  401e2c:	53                   	push   rbx
  401e2d:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  401e31:	48 89 7c 24 d8       	mov    QWORD PTR [rsp-0x28],rdi
  401e36:	89 4c 24 f4          	mov    DWORD PTR [rsp-0xc],ecx
  401e3a:	45 85 c0             	test   r8d,r8d
  401e3d:	0f 8e e7 04 00 00    	jle    40232a <s1_o4_v3+0x50a>
  401e43:	48 63 c1             	movsxd rax,ecx
  401e46:	4c 8d 3c c0          	lea    r15,[rax+rax*8]
  401e4a:	8d 40 ff             	lea    eax,[rax-0x1]
  401e4d:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  401e51:	4e 8d 2c fe          	lea    r13,[rsi+r15*8]
  401e55:	49 89 f4             	mov    r12,rsi
  401e58:	48 8d 74 86 24       	lea    rsi,[rsi+rax*4+0x24]
  401e5d:	41 8d 40 ff          	lea    eax,[r8-0x1]
  401e61:	c1 e8 02             	shr    eax,0x2
  401e64:	48 8d 04 40          	lea    rax,[rax+rax*2]
  401e68:	48 89 d3             	mov    rbx,rdx
  401e6b:	48 c1 e0 07          	shl    rax,0x7
  401e6f:	48 8d 84 03 80 01 00 	lea    rax,[rbx+rax*1+0x180]
  401e76:	00 
  401e77:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  401e7c:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  401e80:	49 63 d1             	movsxd rdx,r9d
  401e83:	48 c1 e0 02          	shl    rax,0x2
  401e87:	48 01 c7             	add    rdi,rax
  401e8a:	48 0f af d0          	imul   rdx,rax
  401e8e:	48 01 f8             	add    rax,rdi
  401e91:	48 89 7c 24 e0       	mov    QWORD PTR [rsp-0x20],rdi
  401e96:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  401e9b:	4d 89 fe             	mov    r14,r15
  401e9e:	49 c1 e6 04          	shl    r14,0x4
  401ea2:	49 c1 e7 02          	shl    r15,0x2
  401ea6:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  401ead:	00 00 00 
  401eb0:	8b 44 24 f4          	mov    eax,DWORD PTR [rsp-0xc]
  401eb4:	85 c0                	test   eax,eax
  401eb6:	0f 8e 7d 04 00 00    	jle    402339 <s1_o4_v3+0x519>
  401ebc:	c4 41 20 57 db       	vxorps xmm11,xmm11,xmm11
  401ec1:	4c 8b 5c 24 d8       	mov    r11,QWORD PTR [rsp-0x28]
  401ec6:	4c 8b 44 24 e8       	mov    r8,QWORD PTR [rsp-0x18]
  401ecb:	48 8b 7c 24 e0       	mov    rdi,QWORD PTR [rsp-0x20]
  401ed0:	4f 8d 14 27          	lea    r10,[r15+r12*1]
  401ed4:	4f 8d 0c 2f          	lea    r9,[r15+r13*1]
  401ed8:	4c 89 e9             	mov    rcx,r13
  401edb:	4c 89 e0             	mov    rax,r12
  401ede:	c4 41 7c 28 c3       	vmovaps ymm8,ymm11
  401ee3:	c5 7c 29 df          	vmovaps ymm7,ymm11
  401ee7:	c4 41 7c 28 d3       	vmovaps ymm10,ymm11
  401eec:	c5 7c 29 de          	vmovaps ymm6,ymm11
  401ef0:	c5 7c 29 dd          	vmovaps ymm5,ymm11
  401ef4:	c4 41 7c 28 cb       	vmovaps ymm9,ymm11
  401ef9:	c5 7c 29 dc          	vmovaps ymm4,ymm11
  401efd:	c5 7c 29 db          	vmovaps ymm3,ymm11
  401f01:	c5 7c 29 da          	vmovaps ymm2,ymm11
  401f05:	c5 7c 29 d9          	vmovaps ymm1,ymm11
  401f09:	c5 7c 29 d8          	vmovaps ymm0,ymm11
  401f0d:	0f 1f 00             	nop    DWORD PTR [rax]
  401f10:	c4 41 7c 10 23       	vmovups ymm12,YMMWORD PTR [r11]
  401f15:	c4 41 7c 10 73 20    	vmovups ymm14,YMMWORD PTR [r11+0x20]
  401f1b:	c4 41 7c 10 7b 40    	vmovups ymm15,YMMWORD PTR [r11+0x40]
  401f21:	c4 62 7d 18 28       	vbroadcastss ymm13,DWORD PTR [rax]
  401f26:	48 83 c0 24          	add    rax,0x24
  401f2a:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  401f2f:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  401f34:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  401f39:	c4 42 7d 18 2a       	vbroadcastss ymm13,DWORD PTR [r10]
  401f3e:	48 83 c1 24          	add    rcx,0x24
  401f42:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  401f47:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  401f4c:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  401f51:	c4 62 7d 18 69 dc    	vbroadcastss ymm13,DWORD PTR [rcx-0x24]
  401f57:	49 83 c2 24          	add    r10,0x24
  401f5b:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  401f60:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  401f65:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  401f6a:	c4 42 7d 18 29       	vbroadcastss ymm13,DWORD PTR [r9]
  401f6f:	49 83 c1 24          	add    r9,0x24
  401f73:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  401f78:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  401f7d:	c4 41 7c 10 63 04    	vmovups ymm12,YMMWORD PTR [r11+0x4]
  401f83:	c4 41 7c 10 73 24    	vmovups ymm14,YMMWORD PTR [r11+0x24]
  401f89:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  401f8e:	c4 41 7c 10 7b 44    	vmovups ymm15,YMMWORD PTR [r11+0x44]
  401f94:	c4 62 7d 18 68 e0    	vbroadcastss ymm13,DWORD PTR [rax-0x20]
  401f9a:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  401f9f:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  401fa4:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  401fa9:	c4 42 7d 18 6a e0    	vbroadcastss ymm13,DWORD PTR [r10-0x20]
  401faf:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  401fb4:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  401fb9:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  401fbe:	c4 62 7d 18 69 e0    	vbroadcastss ymm13,DWORD PTR [rcx-0x20]
  401fc4:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  401fc9:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  401fce:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  401fd3:	c4 42 7d 18 69 e0    	vbroadcastss ymm13,DWORD PTR [r9-0x20]
  401fd9:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  401fde:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  401fe3:	c4 41 7c 10 63 08    	vmovups ymm12,YMMWORD PTR [r11+0x8]
  401fe9:	c4 41 7c 10 73 28    	vmovups ymm14,YMMWORD PTR [r11+0x28]
  401fef:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  401ff4:	c4 41 7c 10 7b 48    	vmovups ymm15,YMMWORD PTR [r11+0x48]
  401ffa:	c4 62 7d 18 68 e4    	vbroadcastss ymm13,DWORD PTR [rax-0x1c]
  402000:	49 01 d3             	add    r11,rdx
  402003:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  402008:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  40200d:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  402012:	c4 42 7d 18 6a e4    	vbroadcastss ymm13,DWORD PTR [r10-0x1c]
  402018:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  40201d:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  402022:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  402027:	c4 62 7d 18 69 e4    	vbroadcastss ymm13,DWORD PTR [rcx-0x1c]
  40202d:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  402032:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  402037:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  40203c:	c4 42 7d 18 69 e4    	vbroadcastss ymm13,DWORD PTR [r9-0x1c]
  402042:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  402047:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  40204c:	c5 7c 10 27          	vmovups ymm12,YMMWORD PTR [rdi]
  402050:	c5 7c 10 77 20       	vmovups ymm14,YMMWORD PTR [rdi+0x20]
  402055:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  40205a:	c5 7c 10 7f 40       	vmovups ymm15,YMMWORD PTR [rdi+0x40]
  40205f:	c4 62 7d 18 68 e8    	vbroadcastss ymm13,DWORD PTR [rax-0x18]
  402065:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  40206a:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  40206f:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  402074:	c4 42 7d 18 6a e8    	vbroadcastss ymm13,DWORD PTR [r10-0x18]
  40207a:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  40207f:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  402084:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  402089:	c4 62 7d 18 69 e8    	vbroadcastss ymm13,DWORD PTR [rcx-0x18]
  40208f:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  402094:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  402099:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  40209e:	c4 42 7d 18 69 e8    	vbroadcastss ymm13,DWORD PTR [r9-0x18]
  4020a4:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  4020a9:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  4020ae:	c5 7c 10 67 04       	vmovups ymm12,YMMWORD PTR [rdi+0x4]
  4020b3:	c5 7c 10 77 24       	vmovups ymm14,YMMWORD PTR [rdi+0x24]
  4020b8:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  4020bd:	c5 7c 10 7f 44       	vmovups ymm15,YMMWORD PTR [rdi+0x44]
  4020c2:	c4 62 7d 18 68 ec    	vbroadcastss ymm13,DWORD PTR [rax-0x14]
  4020c8:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  4020cd:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  4020d2:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  4020d7:	c4 42 7d 18 6a ec    	vbroadcastss ymm13,DWORD PTR [r10-0x14]
  4020dd:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  4020e2:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  4020e7:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  4020ec:	c4 62 7d 18 69 ec    	vbroadcastss ymm13,DWORD PTR [rcx-0x14]
  4020f2:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  4020f7:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  4020fc:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  402101:	c4 42 7d 18 69 ec    	vbroadcastss ymm13,DWORD PTR [r9-0x14]
  402107:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  40210c:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  402111:	c5 7c 10 67 08       	vmovups ymm12,YMMWORD PTR [rdi+0x8]
  402116:	c5 7c 10 77 28       	vmovups ymm14,YMMWORD PTR [rdi+0x28]
  40211b:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  402120:	c5 7c 10 7f 48       	vmovups ymm15,YMMWORD PTR [rdi+0x48]
  402125:	c4 62 7d 18 68 f0    	vbroadcastss ymm13,DWORD PTR [rax-0x10]
  40212b:	48 01 d7             	add    rdi,rdx
  40212e:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  402133:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  402138:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  40213d:	c4 42 7d 18 6a f0    	vbroadcastss ymm13,DWORD PTR [r10-0x10]
  402143:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  402148:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  40214d:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  402152:	c4 62 7d 18 69 f0    	vbroadcastss ymm13,DWORD PTR [rcx-0x10]
  402158:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  40215d:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  402162:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  402167:	c4 42 7d 18 69 f0    	vbroadcastss ymm13,DWORD PTR [r9-0x10]
  40216d:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  402172:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  402177:	c4 41 7c 10 20       	vmovups ymm12,YMMWORD PTR [r8]
  40217c:	c4 41 7c 10 70 20    	vmovups ymm14,YMMWORD PTR [r8+0x20]
  402182:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  402187:	c4 41 7c 10 78 40    	vmovups ymm15,YMMWORD PTR [r8+0x40]
  40218d:	c4 62 7d 18 68 f4    	vbroadcastss ymm13,DWORD PTR [rax-0xc]
  402193:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  402198:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  40219d:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  4021a2:	c4 42 7d 18 6a f4    	vbroadcastss ymm13,DWORD PTR [r10-0xc]
  4021a8:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  4021ad:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  4021b2:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  4021b7:	c4 62 7d 18 69 f4    	vbroadcastss ymm13,DWORD PTR [rcx-0xc]
  4021bd:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  4021c2:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  4021c7:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  4021cc:	c4 42 7d 18 69 f4    	vbroadcastss ymm13,DWORD PTR [r9-0xc]
  4021d2:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  4021d7:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  4021dc:	c4 41 7c 10 60 04    	vmovups ymm12,YMMWORD PTR [r8+0x4]
  4021e2:	c4 41 7c 10 70 24    	vmovups ymm14,YMMWORD PTR [r8+0x24]
  4021e8:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  4021ed:	c4 41 7c 10 78 44    	vmovups ymm15,YMMWORD PTR [r8+0x44]
  4021f3:	c4 62 7d 18 68 f8    	vbroadcastss ymm13,DWORD PTR [rax-0x8]
  4021f9:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  4021fe:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  402203:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  402208:	c4 42 7d 18 6a f8    	vbroadcastss ymm13,DWORD PTR [r10-0x8]
  40220e:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  402213:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  402218:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  40221d:	c4 62 7d 18 69 f8    	vbroadcastss ymm13,DWORD PTR [rcx-0x8]
  402223:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  402228:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  40222d:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  402232:	c4 42 7d 18 69 f8    	vbroadcastss ymm13,DWORD PTR [r9-0x8]
  402238:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  40223d:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  402242:	c4 41 7c 10 60 08    	vmovups ymm12,YMMWORD PTR [r8+0x8]
  402248:	c4 41 7c 10 70 28    	vmovups ymm14,YMMWORD PTR [r8+0x28]
  40224e:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  402253:	c4 41 7c 10 78 48    	vmovups ymm15,YMMWORD PTR [r8+0x48]
  402259:	c4 62 7d 18 68 fc    	vbroadcastss ymm13,DWORD PTR [rax-0x4]
  40225f:	49 01 d0             	add    r8,rdx
  402262:	c4 c2 1d b8 c5       	vfmadd231ps ymm0,ymm12,ymm13
  402267:	c4 c2 0d b8 cd       	vfmadd231ps ymm1,ymm14,ymm13
  40226c:	c4 c2 05 b8 d5       	vfmadd231ps ymm2,ymm15,ymm13
  402271:	c4 42 7d 18 6a fc    	vbroadcastss ymm13,DWORD PTR [r10-0x4]
  402277:	c4 c2 1d b8 dd       	vfmadd231ps ymm3,ymm12,ymm13
  40227c:	c4 c2 0d b8 e5       	vfmadd231ps ymm4,ymm14,ymm13
  402281:	c4 42 05 b8 cd       	vfmadd231ps ymm9,ymm15,ymm13
  402286:	c4 62 7d 18 69 fc    	vbroadcastss ymm13,DWORD PTR [rcx-0x4]
  40228c:	c4 c2 1d b8 ed       	vfmadd231ps ymm5,ymm12,ymm13
  402291:	c4 c2 0d b8 f5       	vfmadd231ps ymm6,ymm14,ymm13
  402296:	c4 42 05 b8 d5       	vfmadd231ps ymm10,ymm15,ymm13
  40229b:	c4 42 7d 18 69 fc    	vbroadcastss ymm13,DWORD PTR [r9-0x4]
  4022a1:	c4 c2 1d b8 fd       	vfmadd231ps ymm7,ymm12,ymm13
  4022a6:	c4 42 0d b8 c5       	vfmadd231ps ymm8,ymm14,ymm13
  4022ab:	c4 42 05 b8 dd       	vfmadd231ps ymm11,ymm15,ymm13
  4022b0:	48 39 c6             	cmp    rsi,rax
  4022b3:	0f 85 57 fc ff ff    	jne    401f10 <s1_o4_v3+0xf0>
  4022b9:	c5 fc 11 03          	vmovups YMMWORD PTR [rbx],ymm0
  4022bd:	c5 fc 11 4b 20       	vmovups YMMWORD PTR [rbx+0x20],ymm1
  4022c2:	c5 fc 11 53 40       	vmovups YMMWORD PTR [rbx+0x40],ymm2
  4022c7:	c5 fc 11 5b 60       	vmovups YMMWORD PTR [rbx+0x60],ymm3
  4022cc:	c5 fc 11 a3 80 00 00 	vmovups YMMWORD PTR [rbx+0x80],ymm4
  4022d3:	00 
  4022d4:	c5 7c 11 8b a0 00 00 	vmovups YMMWORD PTR [rbx+0xa0],ymm9
  4022db:	00 
  4022dc:	c5 fc 11 ab c0 00 00 	vmovups YMMWORD PTR [rbx+0xc0],ymm5
  4022e3:	00 
  4022e4:	c5 fc 11 b3 e0 00 00 	vmovups YMMWORD PTR [rbx+0xe0],ymm6
  4022eb:	00 
  4022ec:	c5 7c 11 93 00 01 00 	vmovups YMMWORD PTR [rbx+0x100],ymm10
  4022f3:	00 
  4022f4:	c5 fc 11 bb 20 01 00 	vmovups YMMWORD PTR [rbx+0x120],ymm7
  4022fb:	00 
  4022fc:	c5 7c 11 83 40 01 00 	vmovups YMMWORD PTR [rbx+0x140],ymm8
  402303:	00 
  402304:	c5 7c 11 9b 60 01 00 	vmovups YMMWORD PTR [rbx+0x160],ymm11
  40230b:	00 
  40230c:	48 81 c3 80 01 00 00 	add    rbx,0x180
  402313:	4d 01 f4             	add    r12,r14
  402316:	4d 01 f5             	add    r13,r14
  402319:	4c 01 f6             	add    rsi,r14
  40231c:	48 39 5c 24 f8       	cmp    QWORD PTR [rsp-0x8],rbx
  402321:	0f 85 89 fb ff ff    	jne    401eb0 <s1_o4_v3+0x90>
  402327:	c5 f8 77             	vzeroupper 
  40232a:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  40232e:	5b                   	pop    rbx
  40232f:	41 5c                	pop    r12
  402331:	41 5d                	pop    r13
  402333:	41 5e                	pop    r14
  402335:	41 5f                	pop    r15
  402337:	5d                   	pop    rbp
  402338:	c3                   	ret    
  402339:	c4 41 20 57 db       	vxorps xmm11,xmm11,xmm11
  40233e:	c4 41 7c 28 c3       	vmovaps ymm8,ymm11
  402343:	c5 7c 29 df          	vmovaps ymm7,ymm11
  402347:	c4 41 7c 28 d3       	vmovaps ymm10,ymm11
  40234c:	c5 7c 29 de          	vmovaps ymm6,ymm11
  402350:	c5 7c 29 dd          	vmovaps ymm5,ymm11
  402354:	c4 41 7c 28 cb       	vmovaps ymm9,ymm11
  402359:	c5 7c 29 dc          	vmovaps ymm4,ymm11
  40235d:	c5 7c 29 db          	vmovaps ymm3,ymm11
  402361:	c5 7c 29 da          	vmovaps ymm2,ymm11
  402365:	c5 7c 29 d9          	vmovaps ymm1,ymm11
  402369:	c5 7c 29 d8          	vmovaps ymm0,ymm11
  40236d:	e9 47 ff ff ff       	jmp    4022b9 <s1_o4_v3+0x499>
  402372:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  402379:	00 00 00 00 
  40237d:	0f 1f 00             	nop    DWORD PTR [rax]

0000000000402380 <s1_o8_v3>:
  402380:	55                   	push   rbp
  402381:	48 89 e5             	mov    rbp,rsp
  402384:	41 57                	push   r15
  402386:	41 56                	push   r14
  402388:	41 55                	push   r13
  40238a:	41 54                	push   r12
  40238c:	53                   	push   rbx
  40238d:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  402391:	48 89 7c 24 b8       	mov    QWORD PTR [rsp-0x48],rdi
  402396:	89 4c 24 dc          	mov    DWORD PTR [rsp-0x24],ecx
  40239a:	45 85 c0             	test   r8d,r8d
  40239d:	0f 8e 25 0a 00 00    	jle    402dc8 <s1_o8_v3+0xa48>
  4023a3:	48 63 c1             	movsxd rax,ecx
  4023a6:	49 89 d5             	mov    r13,rdx
  4023a9:	48 8d 14 c0          	lea    rdx,[rax+rax*8]
  4023ad:	48 6b c0 6c          	imul   rax,rax,0x6c
  4023b1:	48 89 d3             	mov    rbx,rdx
  4023b4:	48 c1 e3 05          	shl    rbx,0x5
  4023b8:	48 89 5c 24 d0       	mov    QWORD PTR [rsp-0x30],rbx
  4023bd:	48 89 74 24 e8       	mov    QWORD PTR [rsp-0x18],rsi
  4023c2:	48 89 f3             	mov    rbx,rsi
  4023c5:	48 8d 34 06          	lea    rsi,[rsi+rax*1]
  4023c9:	48 01 f0             	add    rax,rsi
  4023cc:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  4023d1:	8d 41 ff             	lea    eax,[rcx-0x1]
  4023d4:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  4023d8:	4c 8d 7c 83 24       	lea    r15,[rbx+rax*4+0x24]
  4023dd:	41 8d 40 ff          	lea    eax,[r8-0x1]
  4023e1:	c1 e8 03             	shr    eax,0x3
  4023e4:	48 8d 04 40          	lea    rax,[rax+rax*2]
  4023e8:	48 c1 e0 08          	shl    rax,0x8
  4023ec:	49 8d 84 05 00 03 00 	lea    rax,[r13+rax*1+0x300]
  4023f3:	00 
  4023f4:	48 89 44 24 e0       	mov    QWORD PTR [rsp-0x20],rax
  4023f9:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  4023fd:	48 8d 0c 95 00 00 00 	lea    rcx,[rdx*4+0x0]
  402404:	00 
  402405:	48 c1 e0 02          	shl    rax,0x2
  402409:	48 8d 14 07          	lea    rdx,[rdi+rax*1]
  40240d:	4d 63 f1             	movsxd r14,r9d
  402410:	4c 0f af f0          	imul   r14,rax
  402414:	48 01 d0             	add    rax,rdx
  402417:	48 89 74 24 f0       	mov    QWORD PTR [rsp-0x10],rsi
  40241c:	48 89 4c 24 b0       	mov    QWORD PTR [rsp-0x50],rcx
  402421:	48 89 54 24 c0       	mov    QWORD PTR [rsp-0x40],rdx
  402426:	48 89 44 24 c8       	mov    QWORD PTR [rsp-0x38],rax
  40242b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  402430:	8b 44 24 dc          	mov    eax,DWORD PTR [rsp-0x24]
  402434:	85 c0                	test   eax,eax
  402436:	0f 8e 9b 09 00 00    	jle    402dd7 <s1_o8_v3+0xa57>
  40243c:	48 8b 7c 24 b0       	mov    rdi,QWORD PTR [rsp-0x50]
  402441:	48 8b 44 24 e8       	mov    rax,QWORD PTR [rsp-0x18]
  402446:	48 8b 74 24 f0       	mov    rsi,QWORD PTR [rsp-0x10]
  40244b:	48 89 f9             	mov    rcx,rdi
  40244e:	48 89 fa             	mov    rdx,rdi
  402451:	48 01 c1             	add    rcx,rax
  402454:	48 01 f2             	add    rdx,rsi
  402457:	49 89 fa             	mov    r10,rdi
  40245a:	48 8d 1c 39          	lea    rbx,[rcx+rdi*1]
  40245e:	4c 8d 1c 3a          	lea    r11,[rdx+rdi*1]
  402462:	48 8b 7c 24 f8       	mov    rdi,QWORD PTR [rsp-0x8]
  402467:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  40246b:	4c 8b 64 24 b8       	mov    r12,QWORD PTR [rsp-0x48]
  402470:	4c 8b 4c 24 c8       	mov    r9,QWORD PTR [rsp-0x38]
  402475:	4c 8b 44 24 c0       	mov    r8,QWORD PTR [rsp-0x40]
  40247a:	49 01 fa             	add    r10,rdi
  40247d:	c5 fc 28 c8          	vmovaps ymm1,ymm0
  402481:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  402485:	62 61 7c 28 28 c8    	vmovaps ymm25,ymm0
  40248b:	62 61 7c 28 28 d0    	vmovaps ymm26,ymm0
  402491:	62 e1 7c 28 28 c8    	vmovaps ymm17,ymm0
  402497:	62 e1 7c 28 28 f8    	vmovaps ymm23,ymm0
  40249d:	62 e1 7c 28 28 c0    	vmovaps ymm16,ymm0
  4024a3:	c5 7c 28 f8          	vmovaps ymm15,ymm0
  4024a7:	62 e1 7c 28 28 f0    	vmovaps ymm22,ymm0
  4024ad:	c5 7c 28 f0          	vmovaps ymm14,ymm0
  4024b1:	c5 7c 28 e8          	vmovaps ymm13,ymm0
  4024b5:	62 e1 7c 28 28 e8    	vmovaps ymm21,ymm0
  4024bb:	c5 7c 28 e0          	vmovaps ymm12,ymm0
  4024bf:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  4024c3:	62 e1 7c 28 28 e0    	vmovaps ymm20,ymm0
  4024c9:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  4024cd:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  4024d1:	62 e1 7c 28 28 d8    	vmovaps ymm19,ymm0
  4024d7:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  4024db:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  4024df:	62 e1 7c 28 28 d0    	vmovaps ymm18,ymm0
  4024e5:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  4024e9:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  4024ed:	0f 1f 00             	nop    DWORD PTR [rax]
  4024f0:	62 41 7c 28 10 1c 24 	vmovups ymm27,YMMWORD PTR [r12]
  4024f7:	62 41 7c 28 10 44 24 	vmovups ymm24,YMMWORD PTR [r12+0x20]
  4024fe:	01 
  4024ff:	62 41 7c 28 10 64 24 	vmovups ymm28,YMMWORD PTR [r12+0x40]
  402506:	02 
  402507:	c5 fc 28 f4          	vmovaps ymm6,ymm4
  40250b:	c4 e2 7d 18 21       	vbroadcastss ymm4,DWORD PTR [rcx]
  402510:	c5 fc 28 eb          	vmovaps ymm5,ymm3
  402514:	c5 fc 28 df          	vmovaps ymm3,ymm7
  402518:	62 f2 25 20 b8 dc    	vfmadd231ps ymm3,ymm27,ymm4
  40251e:	62 72 3d 20 b8 c4    	vfmadd231ps ymm8,ymm24,ymm4
  402524:	62 e2 1d 20 b8 dc    	vfmadd231ps ymm19,ymm28,ymm4
  40252a:	c4 e2 7d 18 23       	vbroadcastss ymm4,DWORD PTR [rbx]
  40252f:	c4 e2 7d 18 3f       	vbroadcastss ymm7,DWORD PTR [rdi]
  402534:	62 72 25 20 b8 cc    	vfmadd231ps ymm9,ymm27,ymm4
  40253a:	62 72 3d 20 b8 d4    	vfmadd231ps ymm10,ymm24,ymm4
  402540:	62 e2 1d 20 b8 e4    	vfmadd231ps ymm20,ymm28,ymm4
  402546:	c4 e2 7d 18 26       	vbroadcastss ymm4,DWORD PTR [rsi]
  40254b:	62 62 3d 20 b8 d7    	vfmadd231ps ymm26,ymm24,ymm7
  402551:	62 72 25 20 b8 dc    	vfmadd231ps ymm11,ymm27,ymm4
  402557:	62 72 3d 20 b8 e4    	vfmadd231ps ymm12,ymm24,ymm4
  40255d:	62 e2 1d 20 b8 ec    	vfmadd231ps ymm21,ymm28,ymm4
  402563:	c4 e2 7d 18 22       	vbroadcastss ymm4,DWORD PTR [rdx]
  402568:	62 62 7d 28 18 28    	vbroadcastss ymm29,DWORD PTR [rax]
  40256e:	62 72 25 20 b8 ec    	vfmadd231ps ymm13,ymm27,ymm4
  402574:	62 72 3d 20 b8 f4    	vfmadd231ps ymm14,ymm24,ymm4
  40257a:	62 e2 1d 20 b8 f4    	vfmadd231ps ymm22,ymm28,ymm4
  402580:	c4 c2 7d 18 23       	vbroadcastss ymm4,DWORD PTR [r11]
  402585:	62 92 25 20 b8 ed    	vfmadd231ps ymm5,ymm27,ymm29
  40258b:	62 92 3d 20 b8 f5    	vfmadd231ps ymm6,ymm24,ymm29
  402591:	62 82 1d 20 b8 d5    	vfmadd231ps ymm18,ymm28,ymm29
  402597:	62 72 25 20 b8 fc    	vfmadd231ps ymm15,ymm27,ymm4
  40259d:	62 e2 3d 20 b8 c4    	vfmadd231ps ymm16,ymm24,ymm4
  4025a3:	62 e2 1d 20 b8 fc    	vfmadd231ps ymm23,ymm28,ymm4
  4025a9:	62 91 7c 28 28 e2    	vmovaps ymm4,ymm26
  4025af:	62 42 7d 28 18 12    	vbroadcastss ymm26,DWORD PTR [r10]
  4025b5:	62 e2 25 20 b8 cf    	vfmadd231ps ymm17,ymm27,ymm7
  4025bb:	62 62 1d 20 b8 cf    	vfmadd231ps ymm25,ymm28,ymm7
  4025c1:	62 92 25 20 b8 d2    	vfmadd231ps ymm2,ymm27,ymm26
  4025c7:	c4 c1 7c 10 7c 24 24 	vmovups ymm7,YMMWORD PTR [r12+0x24]
  4025ce:	62 41 7c 28 10 9c 24 	vmovups ymm27,YMMWORD PTR [r12+0x4]
  4025d5:	04 00 00 00 
  4025d9:	62 92 3d 20 b8 ca    	vfmadd231ps ymm1,ymm24,ymm26
  4025df:	62 92 1d 20 b8 c2    	vfmadd231ps ymm0,ymm28,ymm26
  4025e5:	62 62 7d 28 18 40 01 	vbroadcastss ymm24,DWORD PTR [rax+0x4]
  4025ec:	62 41 7c 28 10 94 24 	vmovups ymm26,YMMWORD PTR [r12+0x44]
  4025f3:	44 00 00 00 
  4025f7:	62 92 25 20 b8 e8    	vfmadd231ps ymm5,ymm27,ymm24
  4025fd:	62 92 45 28 b8 f0    	vfmadd231ps ymm6,ymm7,ymm24
  402603:	62 82 2d 20 b8 d0    	vfmadd231ps ymm18,ymm26,ymm24
  402609:	62 62 7d 28 18 41 01 	vbroadcastss ymm24,DWORD PTR [rcx+0x4]
  402610:	62 42 7d 28 18 62 01 	vbroadcastss ymm28,DWORD PTR [r10+0x4]
  402617:	62 92 25 20 b8 d8    	vfmadd231ps ymm3,ymm27,ymm24
  40261d:	62 12 45 28 b8 c0    	vfmadd231ps ymm8,ymm7,ymm24
  402623:	62 82 2d 20 b8 d8    	vfmadd231ps ymm19,ymm26,ymm24
  402629:	62 62 7d 28 18 43 01 	vbroadcastss ymm24,DWORD PTR [rbx+0x4]
  402630:	62 41 7c 28 10 b4 24 	vmovups ymm30,YMMWORD PTR [r12+0x8]
  402637:	08 00 00 00 
  40263b:	62 12 25 20 b8 c8    	vfmadd231ps ymm9,ymm27,ymm24
  402641:	62 12 45 28 b8 d0    	vfmadd231ps ymm10,ymm7,ymm24
  402647:	62 82 2d 20 b8 e0    	vfmadd231ps ymm20,ymm26,ymm24
  40264d:	62 62 7d 28 18 46 01 	vbroadcastss ymm24,DWORD PTR [rsi+0x4]
  402654:	62 41 7c 28 10 bc 24 	vmovups ymm31,YMMWORD PTR [r12+0x48]
  40265b:	48 00 00 00 
  40265f:	62 12 25 20 b8 d8    	vfmadd231ps ymm11,ymm27,ymm24
  402665:	62 12 45 28 b8 e0    	vfmadd231ps ymm12,ymm7,ymm24
  40266b:	62 82 2d 20 b8 e8    	vfmadd231ps ymm21,ymm26,ymm24
  402671:	62 62 7d 28 18 42 01 	vbroadcastss ymm24,DWORD PTR [rdx+0x4]
  402678:	62 41 7c 28 10 ac 24 	vmovups ymm29,YMMWORD PTR [r12+0x28]
  40267f:	28 00 00 00 
  402683:	62 12 25 20 b8 e8    	vfmadd231ps ymm13,ymm27,ymm24
  402689:	62 12 45 28 b8 f0    	vfmadd231ps ymm14,ymm7,ymm24
  40268f:	62 82 2d 20 b8 f0    	vfmadd231ps ymm22,ymm26,ymm24
  402695:	62 42 7d 28 18 43 01 	vbroadcastss ymm24,DWORD PTR [r11+0x4]
  40269c:	62 92 45 28 b8 cc    	vfmadd231ps ymm1,ymm7,ymm28
  4026a2:	62 12 25 20 b8 f8    	vfmadd231ps ymm15,ymm27,ymm24
  4026a8:	62 82 45 28 b8 c0    	vfmadd231ps ymm16,ymm7,ymm24
  4026ae:	62 82 2d 20 b8 f8    	vfmadd231ps ymm23,ymm26,ymm24
  4026b4:	62 62 7d 28 18 47 01 	vbroadcastss ymm24,DWORD PTR [rdi+0x4]
  4026bb:	62 92 2d 20 b8 c4    	vfmadd231ps ymm0,ymm26,ymm28
  4026c1:	62 92 45 28 b8 e0    	vfmadd231ps ymm4,ymm7,ymm24
  4026c7:	c4 e2 7d 18 78 08    	vbroadcastss ymm7,DWORD PTR [rax+0x8]
  4026cd:	62 92 25 20 b8 d4    	vfmadd231ps ymm2,ymm27,ymm28
  4026d3:	62 f2 0d 20 b8 ef    	vfmadd231ps ymm5,ymm30,ymm7
  4026d9:	62 f2 15 20 b8 f7    	vfmadd231ps ymm6,ymm29,ymm7
  4026df:	62 e2 05 20 b8 d7    	vfmadd231ps ymm18,ymm31,ymm7
  4026e5:	c4 e2 7d 18 79 08    	vbroadcastss ymm7,DWORD PTR [rcx+0x8]
  4026eb:	62 02 2d 20 b8 c8    	vfmadd231ps ymm25,ymm26,ymm24
  4026f1:	62 f2 0d 20 b8 df    	vfmadd231ps ymm3,ymm30,ymm7
  4026f7:	62 72 15 20 b8 c7    	vfmadd231ps ymm8,ymm29,ymm7
  4026fd:	62 e2 05 20 b8 df    	vfmadd231ps ymm19,ymm31,ymm7
  402703:	c4 e2 7d 18 7b 08    	vbroadcastss ymm7,DWORD PTR [rbx+0x8]
  402709:	62 82 25 20 b8 c8    	vfmadd231ps ymm17,ymm27,ymm24
  40270f:	62 72 0d 20 b8 cf    	vfmadd231ps ymm9,ymm30,ymm7
  402715:	62 72 15 20 b8 d7    	vfmadd231ps ymm10,ymm29,ymm7
  40271b:	62 e2 05 20 b8 e7    	vfmadd231ps ymm20,ymm31,ymm7
  402721:	c4 e2 7d 18 7e 08    	vbroadcastss ymm7,DWORD PTR [rsi+0x8]
  402727:	48 83 c0 24          	add    rax,0x24
  40272b:	62 72 0d 20 b8 df    	vfmadd231ps ymm11,ymm30,ymm7
  402731:	62 72 15 20 b8 e7    	vfmadd231ps ymm12,ymm29,ymm7
  402737:	62 e2 05 20 b8 ef    	vfmadd231ps ymm21,ymm31,ymm7
  40273d:	c4 e2 7d 18 7a 08    	vbroadcastss ymm7,DWORD PTR [rdx+0x8]
  402743:	4d 01 f4             	add    r12,r14
  402746:	62 72 0d 20 b8 ef    	vfmadd231ps ymm13,ymm30,ymm7
  40274c:	62 72 15 20 b8 f7    	vfmadd231ps ymm14,ymm29,ymm7
  402752:	62 e2 05 20 b8 f7    	vfmadd231ps ymm22,ymm31,ymm7
  402758:	c4 c2 7d 18 7b 08    	vbroadcastss ymm7,DWORD PTR [r11+0x8]
  40275e:	48 83 c1 24          	add    rcx,0x24
  402762:	62 72 0d 20 b8 ff    	vfmadd231ps ymm15,ymm30,ymm7
  402768:	62 e2 15 20 b8 c7    	vfmadd231ps ymm16,ymm29,ymm7
  40276e:	62 e2 05 20 b8 ff    	vfmadd231ps ymm23,ymm31,ymm7
  402774:	c4 e2 7d 18 7f 08    	vbroadcastss ymm7,DWORD PTR [rdi+0x8]
  40277a:	62 42 7d 28 18 52 02 	vbroadcastss ymm26,DWORD PTR [r10+0x8]
  402781:	62 f2 15 20 b8 e7    	vfmadd231ps ymm4,ymm29,ymm7
  402787:	62 41 7c 28 10 40 02 	vmovups ymm24,YMMWORD PTR [r8+0x40]
  40278e:	62 62 7d 28 18 58 fa 	vbroadcastss ymm27,DWORD PTR [rax-0x18]
  402795:	62 92 0d 20 b8 d2    	vfmadd231ps ymm2,ymm30,ymm26
  40279b:	62 02 75 28 98 ea    	vfmadd132ps ymm29,ymm1,ymm26
  4027a1:	c4 c1 7c 10 08       	vmovups ymm1,YMMWORD PTR [r8]
  4027a6:	62 02 7d 28 98 d7    	vfmadd132ps ymm26,ymm0,ymm31
  4027ac:	c4 c1 7c 10 40 20    	vmovups ymm0,YMMWORD PTR [r8+0x20]
  4027b2:	62 92 75 28 b8 eb    	vfmadd231ps ymm5,ymm1,ymm27
  4027b8:	62 92 7d 28 b8 f3    	vfmadd231ps ymm6,ymm0,ymm27
  4027be:	62 82 3d 20 b8 d3    	vfmadd231ps ymm18,ymm24,ymm27
  4027c4:	62 62 7d 28 18 59 fa 	vbroadcastss ymm27,DWORD PTR [rcx-0x18]
  4027cb:	62 e2 0d 20 b8 cf    	vfmadd231ps ymm17,ymm30,ymm7
  4027d1:	62 92 75 28 b8 db    	vfmadd231ps ymm3,ymm1,ymm27
  4027d7:	62 12 7d 28 b8 c3    	vfmadd231ps ymm8,ymm0,ymm27
  4027dd:	62 82 3d 20 b8 db    	vfmadd231ps ymm19,ymm24,ymm27
  4027e3:	62 62 7d 28 18 5b 03 	vbroadcastss ymm27,DWORD PTR [rbx+0xc]
  4027ea:	62 62 05 20 b8 cf    	vfmadd231ps ymm25,ymm31,ymm7
  4027f0:	62 12 75 28 b8 cb    	vfmadd231ps ymm9,ymm1,ymm27
  4027f6:	62 12 7d 28 b8 d3    	vfmadd231ps ymm10,ymm0,ymm27
  4027fc:	62 82 3d 20 b8 e3    	vfmadd231ps ymm20,ymm24,ymm27
  402802:	62 62 7d 28 18 5e 03 	vbroadcastss ymm27,DWORD PTR [rsi+0xc]
  402809:	62 42 7d 28 18 7a 03 	vbroadcastss ymm31,DWORD PTR [r10+0xc]
  402810:	62 12 75 28 b8 db    	vfmadd231ps ymm11,ymm1,ymm27
  402816:	62 12 7d 28 b8 e3    	vfmadd231ps ymm12,ymm0,ymm27
  40281c:	62 82 3d 20 b8 eb    	vfmadd231ps ymm21,ymm24,ymm27
  402822:	62 62 7d 28 18 5a 03 	vbroadcastss ymm27,DWORD PTR [rdx+0xc]
  402829:	62 61 7c 28 28 f1    	vmovaps ymm30,ymm1
  40282f:	62 12 75 28 b8 eb    	vfmadd231ps ymm13,ymm1,ymm27
  402835:	62 12 7d 28 b8 f3    	vfmadd231ps ymm14,ymm0,ymm27
  40283b:	62 82 3d 20 b8 f3    	vfmadd231ps ymm22,ymm24,ymm27
  402841:	62 42 7d 28 18 5b 03 	vbroadcastss ymm27,DWORD PTR [r11+0xc]
  402848:	62 91 7c 28 28 fd    	vmovaps ymm7,ymm29
  40284e:	62 12 75 28 b8 fb    	vfmadd231ps ymm15,ymm1,ymm27
  402854:	62 82 7d 28 b8 c3    	vfmadd231ps ymm16,ymm0,ymm27
  40285a:	62 82 3d 20 b8 fb    	vfmadd231ps ymm23,ymm24,ymm27
  402860:	62 62 7d 28 18 5f 03 	vbroadcastss ymm27,DWORD PTR [rdi+0xc]
  402867:	62 02 6d 28 98 f7    	vfmadd132ps ymm30,ymm2,ymm31
  40286d:	62 82 75 28 b8 cb    	vfmadd231ps ymm17,ymm1,ymm27
  402873:	c4 c1 7c 10 50 44    	vmovups ymm2,YMMWORD PTR [r8+0x44]
  402879:	c4 c1 7c 10 48 04    	vmovups ymm1,YMMWORD PTR [r8+0x4]
  40287f:	62 92 7d 28 b8 e3    	vfmadd231ps ymm4,ymm0,ymm27
  402885:	62 02 3d 20 b8 cb    	vfmadd231ps ymm25,ymm24,ymm27
  40288b:	62 92 7d 28 b8 ff    	vfmadd231ps ymm7,ymm0,ymm31
  402891:	c4 c1 7c 10 40 24    	vmovups ymm0,YMMWORD PTR [r8+0x24]
  402897:	62 02 2d 20 98 f8    	vfmadd132ps ymm31,ymm26,ymm24
  40289d:	62 62 7d 28 18 40 fb 	vbroadcastss ymm24,DWORD PTR [rax-0x14]
  4028a4:	62 62 7d 28 18 50 fc 	vbroadcastss ymm26,DWORD PTR [rax-0x10]
  4028ab:	62 92 75 28 b8 e8    	vfmadd231ps ymm5,ymm1,ymm24
  4028b1:	62 92 7d 28 b8 f0    	vfmadd231ps ymm6,ymm0,ymm24
  4028b7:	62 82 6d 28 b8 d0    	vfmadd231ps ymm18,ymm2,ymm24
  4028bd:	62 62 7d 28 18 41 fb 	vbroadcastss ymm24,DWORD PTR [rcx-0x14]
  4028c4:	48 83 c3 24          	add    rbx,0x24
  4028c8:	62 92 75 28 b8 d8    	vfmadd231ps ymm3,ymm1,ymm24
  4028ce:	62 12 7d 28 b8 c0    	vfmadd231ps ymm8,ymm0,ymm24
  4028d4:	62 82 6d 28 b8 d8    	vfmadd231ps ymm19,ymm2,ymm24
  4028da:	62 62 7d 28 18 43 fb 	vbroadcastss ymm24,DWORD PTR [rbx-0x14]
  4028e1:	48 83 c6 24          	add    rsi,0x24
  4028e5:	62 12 75 28 b8 c8    	vfmadd231ps ymm9,ymm1,ymm24
  4028eb:	62 12 7d 28 b8 d0    	vfmadd231ps ymm10,ymm0,ymm24
  4028f1:	62 82 6d 28 b8 e0    	vfmadd231ps ymm20,ymm2,ymm24
  4028f7:	62 62 7d 28 18 46 fb 	vbroadcastss ymm24,DWORD PTR [rsi-0x14]
  4028fe:	62 61 7c 28 28 e3    	vmovaps ymm28,ymm3
  402904:	62 12 75 28 b8 d8    	vfmadd231ps ymm11,ymm1,ymm24
  40290a:	62 12 7d 28 b8 e0    	vfmadd231ps ymm12,ymm0,ymm24
  402910:	62 82 6d 28 b8 e8    	vfmadd231ps ymm21,ymm2,ymm24
  402916:	62 62 7d 28 18 42 04 	vbroadcastss ymm24,DWORD PTR [rdx+0x10]
  40291d:	c4 e2 7d 18 5b f0    	vbroadcastss ymm3,DWORD PTR [rbx-0x10]
  402923:	62 12 75 28 b8 e8    	vfmadd231ps ymm13,ymm1,ymm24
  402929:	62 12 7d 28 b8 f0    	vfmadd231ps ymm14,ymm0,ymm24
  40292f:	62 82 6d 28 b8 f0    	vfmadd231ps ymm22,ymm2,ymm24
  402935:	62 42 7d 28 18 43 04 	vbroadcastss ymm24,DWORD PTR [r11+0x10]
  40293c:	48 83 c2 24          	add    rdx,0x24
  402940:	62 12 75 28 b8 f8    	vfmadd231ps ymm15,ymm1,ymm24
  402946:	62 82 7d 28 b8 c0    	vfmadd231ps ymm16,ymm0,ymm24
  40294c:	62 82 6d 28 b8 f8    	vfmadd231ps ymm23,ymm2,ymm24
  402952:	62 62 7d 28 18 47 04 	vbroadcastss ymm24,DWORD PTR [rdi+0x10]
  402959:	49 83 c3 24          	add    r11,0x24
  40295d:	62 82 75 28 b8 c8    	vfmadd231ps ymm17,ymm1,ymm24
  402963:	62 92 7d 28 b8 e0    	vfmadd231ps ymm4,ymm0,ymm24
  402969:	62 02 6d 28 b8 c8    	vfmadd231ps ymm25,ymm2,ymm24
  40296f:	62 42 7d 28 18 42 04 	vbroadcastss ymm24,DWORD PTR [r10+0x10]
  402976:	48 83 c7 24          	add    rdi,0x24
  40297a:	62 02 75 28 b8 f0    	vfmadd231ps ymm30,ymm1,ymm24
  402980:	62 92 7d 28 b8 f8    	vfmadd231ps ymm7,ymm0,ymm24
  402986:	c4 c1 7c 10 48 08    	vmovups ymm1,YMMWORD PTR [r8+0x8]
  40298c:	c4 c1 7c 10 40 28    	vmovups ymm0,YMMWORD PTR [r8+0x28]
  402992:	62 62 05 20 98 c2    	vfmadd132ps ymm24,ymm31,ymm2
  402998:	c4 c1 7c 10 50 48    	vmovups ymm2,YMMWORD PTR [r8+0x48]
  40299e:	c4 62 75 b8 cb       	vfmadd231ps ymm9,ymm1,ymm3
  4029a3:	c4 62 7d b8 d3       	vfmadd231ps ymm10,ymm0,ymm3
  4029a8:	62 e2 6d 28 b8 e3    	vfmadd231ps ymm20,ymm2,ymm3
  4029ae:	c4 e2 7d 18 5e f0    	vbroadcastss ymm3,DWORD PTR [rsi-0x10]
  4029b4:	62 92 75 28 b8 ea    	vfmadd231ps ymm5,ymm1,ymm26
  4029ba:	c4 62 75 b8 db       	vfmadd231ps ymm11,ymm1,ymm3
  4029bf:	c4 62 7d b8 e3       	vfmadd231ps ymm12,ymm0,ymm3
  4029c4:	62 e2 6d 28 b8 eb    	vfmadd231ps ymm21,ymm2,ymm3
  4029ca:	c4 e2 7d 18 5a f0    	vbroadcastss ymm3,DWORD PTR [rdx-0x10]
  4029d0:	62 92 7d 28 b8 f2    	vfmadd231ps ymm6,ymm0,ymm26
  4029d6:	c4 62 75 b8 eb       	vfmadd231ps ymm13,ymm1,ymm3
  4029db:	c4 62 7d b8 f3       	vfmadd231ps ymm14,ymm0,ymm3
  4029e0:	62 e2 6d 28 b8 f3    	vfmadd231ps ymm22,ymm2,ymm3
  4029e6:	c4 c2 7d 18 5b f0    	vbroadcastss ymm3,DWORD PTR [r11-0x10]
  4029ec:	62 82 6d 28 b8 d2    	vfmadd231ps ymm18,ymm2,ymm26
  4029f2:	c4 62 75 b8 fb       	vfmadd231ps ymm15,ymm1,ymm3
  4029f7:	62 62 7d 28 18 51 fc 	vbroadcastss ymm26,DWORD PTR [rcx-0x10]
  4029fe:	62 e2 7d 28 b8 c3    	vfmadd231ps ymm16,ymm0,ymm3
  402a04:	62 e2 6d 28 b8 fb    	vfmadd231ps ymm23,ymm2,ymm3
  402a0a:	c4 e2 7d 18 5f f0    	vbroadcastss ymm3,DWORD PTR [rdi-0x10]
  402a10:	62 42 7d 28 18 7a 05 	vbroadcastss ymm31,DWORD PTR [r10+0x14]
  402a17:	c4 e2 7d b8 e3       	vfmadd231ps ymm4,ymm0,ymm3
  402a1c:	62 02 75 28 b8 e2    	vfmadd231ps ymm28,ymm1,ymm26
  402a22:	62 12 7d 28 b8 c2    	vfmadd231ps ymm8,ymm0,ymm26
  402a28:	62 82 6d 28 b8 da    	vfmadd231ps ymm19,ymm2,ymm26
  402a2e:	62 92 45 28 98 c7    	vfmadd132ps ymm0,ymm7,ymm31
  402a34:	62 e2 75 28 b8 cb    	vfmadd231ps ymm17,ymm1,ymm3
  402a3a:	c4 e2 7d 18 78 f4    	vbroadcastss ymm7,DWORD PTR [rax-0xc]
  402a40:	62 61 7c 28 28 dc    	vmovaps ymm27,ymm4
  402a46:	62 62 6d 28 b8 cb    	vfmadd231ps ymm25,ymm2,ymm3
  402a4c:	c4 c1 7c 10 21       	vmovups ymm4,YMMWORD PTR [r9]
  402a51:	c4 c1 7c 10 59 20    	vmovups ymm3,YMMWORD PTR [r9+0x20]
  402a57:	62 02 6d 28 b8 c7    	vfmadd231ps ymm24,ymm2,ymm31
  402a5d:	c4 c1 7c 10 51 40    	vmovups ymm2,YMMWORD PTR [r9+0x40]
  402a63:	c4 e2 5d b8 ef       	vfmadd231ps ymm5,ymm4,ymm7
  402a68:	c4 e2 65 b8 f7       	vfmadd231ps ymm6,ymm3,ymm7
  402a6d:	62 e2 6d 28 b8 d7    	vfmadd231ps ymm18,ymm2,ymm7
  402a73:	c4 e2 7d 18 79 f4    	vbroadcastss ymm7,DWORD PTR [rcx-0xc]
  402a79:	62 92 0d 20 98 cf    	vfmadd132ps ymm1,ymm30,ymm31
  402a7f:	62 62 5d 28 b8 e7    	vfmadd231ps ymm28,ymm4,ymm7
  402a85:	c4 62 65 b8 c7       	vfmadd231ps ymm8,ymm3,ymm7
  402a8a:	62 e2 6d 28 b8 df    	vfmadd231ps ymm19,ymm2,ymm7
  402a90:	c4 e2 7d 18 7b f4    	vbroadcastss ymm7,DWORD PTR [rbx-0xc]
  402a96:	62 42 7d 28 18 7a 06 	vbroadcastss ymm31,DWORD PTR [r10+0x18]
  402a9d:	c4 62 5d b8 cf       	vfmadd231ps ymm9,ymm4,ymm7
  402aa2:	c4 62 65 b8 d7       	vfmadd231ps ymm10,ymm3,ymm7
  402aa7:	62 e2 6d 28 b8 e7    	vfmadd231ps ymm20,ymm2,ymm7
  402aad:	c4 e2 7d 18 7e f4    	vbroadcastss ymm7,DWORD PTR [rsi-0xc]
  402ab3:	62 01 7c 28 28 d3    	vmovaps ymm26,ymm27
  402ab9:	c4 62 5d b8 df       	vfmadd231ps ymm11,ymm4,ymm7
  402abe:	c4 62 65 b8 e7       	vfmadd231ps ymm12,ymm3,ymm7
  402ac3:	62 e2 6d 28 b8 ef    	vfmadd231ps ymm21,ymm2,ymm7
  402ac9:	c4 e2 7d 18 7a f4    	vbroadcastss ymm7,DWORD PTR [rdx-0xc]
  402acf:	62 61 7c 28 28 f4    	vmovaps ymm30,ymm4
  402ad5:	c4 62 5d b8 ef       	vfmadd231ps ymm13,ymm4,ymm7
  402ada:	c4 62 65 b8 f7       	vfmadd231ps ymm14,ymm3,ymm7
  402adf:	62 e2 6d 28 b8 f7    	vfmadd231ps ymm22,ymm2,ymm7
  402ae5:	c4 c2 7d 18 7b f4    	vbroadcastss ymm7,DWORD PTR [r11-0xc]
  402aeb:	62 02 75 28 98 f7    	vfmadd132ps ymm30,ymm1,ymm31
  402af1:	c4 62 5d b8 ff       	vfmadd231ps ymm15,ymm4,ymm7
  402af6:	62 e2 65 28 b8 c7    	vfmadd231ps ymm16,ymm3,ymm7
  402afc:	62 e2 6d 28 b8 ff    	vfmadd231ps ymm23,ymm2,ymm7
  402b02:	c4 e2 7d 18 7f f4    	vbroadcastss ymm7,DWORD PTR [rdi-0xc]
  402b08:	c4 c1 7c 10 49 24    	vmovups ymm1,YMMWORD PTR [r9+0x24]
  402b0e:	62 62 65 28 b8 d7    	vfmadd231ps ymm26,ymm3,ymm7
  402b14:	62 92 7d 28 98 df    	vfmadd132ps ymm3,ymm0,ymm31
  402b1a:	62 e2 5d 28 b8 cf    	vfmadd231ps ymm17,ymm4,ymm7
  402b20:	c4 c1 7c 10 41 44    	vmovups ymm0,YMMWORD PTR [r9+0x44]
  402b26:	62 62 6d 28 b8 cf    	vfmadd231ps ymm25,ymm2,ymm7
  402b2c:	62 02 6d 28 b8 c7    	vfmadd231ps ymm24,ymm2,ymm31
  402b32:	c5 fc 28 fb          	vmovaps ymm7,ymm3
  402b36:	c4 c1 7c 10 51 04    	vmovups ymm2,YMMWORD PTR [r9+0x4]
  402b3c:	c4 e2 7d 18 58 f8    	vbroadcastss ymm3,DWORD PTR [rax-0x8]
  402b42:	62 61 7c 28 28 d9    	vmovaps ymm27,ymm1
  402b48:	c4 e2 6d b8 eb       	vfmadd231ps ymm5,ymm2,ymm3
  402b4d:	c4 e2 75 b8 f3       	vfmadd231ps ymm6,ymm1,ymm3
  402b52:	62 e2 7d 28 b8 d3    	vfmadd231ps ymm18,ymm0,ymm3
  402b58:	c4 e2 7d 18 59 f8    	vbroadcastss ymm3,DWORD PTR [rcx-0x8]
  402b5e:	49 83 c2 24          	add    r10,0x24
  402b62:	62 62 6d 28 b8 e3    	vfmadd231ps ymm28,ymm2,ymm3
  402b68:	c4 62 75 b8 c3       	vfmadd231ps ymm8,ymm1,ymm3
  402b6d:	62 e2 7d 28 b8 db    	vfmadd231ps ymm19,ymm0,ymm3
  402b73:	c4 e2 7d 18 5b f8    	vbroadcastss ymm3,DWORD PTR [rbx-0x8]
  402b79:	4d 01 f0             	add    r8,r14
  402b7c:	c4 62 6d b8 cb       	vfmadd231ps ymm9,ymm2,ymm3
  402b81:	c4 62 75 b8 d3       	vfmadd231ps ymm10,ymm1,ymm3
  402b86:	62 e2 7d 28 b8 e3    	vfmadd231ps ymm20,ymm0,ymm3
  402b8c:	c4 e2 7d 18 5e f8    	vbroadcastss ymm3,DWORD PTR [rsi-0x8]
  402b92:	c4 62 6d b8 db       	vfmadd231ps ymm11,ymm2,ymm3
  402b97:	c4 62 75 b8 e3       	vfmadd231ps ymm12,ymm1,ymm3
  402b9c:	62 e2 7d 28 b8 eb    	vfmadd231ps ymm21,ymm0,ymm3
  402ba2:	c4 e2 7d 18 5a f8    	vbroadcastss ymm3,DWORD PTR [rdx-0x8]
  402ba8:	c4 62 6d b8 eb       	vfmadd231ps ymm13,ymm2,ymm3
  402bad:	c4 62 75 b8 f3       	vfmadd231ps ymm14,ymm1,ymm3
  402bb2:	62 e2 7d 28 b8 f3    	vfmadd231ps ymm22,ymm0,ymm3
  402bb8:	c4 c2 7d 18 5b f8    	vbroadcastss ymm3,DWORD PTR [r11-0x8]
  402bbe:	c4 62 6d b8 fb       	vfmadd231ps ymm15,ymm2,ymm3
  402bc3:	62 e2 75 28 b8 c3    	vfmadd231ps ymm16,ymm1,ymm3
  402bc9:	62 e2 7d 28 b8 fb    	vfmadd231ps ymm23,ymm0,ymm3
  402bcf:	c4 e2 7d 18 5f f8    	vbroadcastss ymm3,DWORD PTR [rdi-0x8]
  402bd5:	62 e2 6d 28 b8 cb    	vfmadd231ps ymm17,ymm2,ymm3
  402bdb:	62 62 75 28 b8 d3    	vfmadd231ps ymm26,ymm1,ymm3
  402be1:	62 62 7d 28 b8 cb    	vfmadd231ps ymm25,ymm0,ymm3
  402be7:	c4 c2 7d 18 5a f8    	vbroadcastss ymm3,DWORD PTR [r10-0x8]
  402bed:	c4 c1 7c 10 49 28    	vmovups ymm1,YMMWORD PTR [r9+0x28]
  402bf3:	62 62 6d 28 b8 f3    	vfmadd231ps ymm30,ymm2,ymm3
  402bf9:	62 62 45 28 98 db    	vfmadd132ps ymm27,ymm7,ymm3
  402bff:	c4 c1 7c 10 51 08    	vmovups ymm2,YMMWORD PTR [r9+0x8]
  402c05:	c4 e2 7d 18 78 fc    	vbroadcastss ymm7,DWORD PTR [rax-0x4]
  402c0b:	62 62 7d 28 b8 c3    	vfmadd231ps ymm24,ymm0,ymm3
  402c11:	c4 e2 6d b8 ef       	vfmadd231ps ymm5,ymm2,ymm7
  402c16:	c4 c1 7c 10 41 48    	vmovups ymm0,YMMWORD PTR [r9+0x48]
  402c1c:	c4 e2 75 b8 f7       	vfmadd231ps ymm6,ymm1,ymm7
  402c21:	62 e2 7d 28 b8 d7    	vfmadd231ps ymm18,ymm0,ymm7
  402c27:	4d 01 f1             	add    r9,r14
  402c2a:	c5 fc 28 dd          	vmovaps ymm3,ymm5
  402c2e:	c4 e2 7d 18 69 fc    	vbroadcastss ymm5,DWORD PTR [rcx-0x4]
  402c34:	c5 fc 28 e6          	vmovaps ymm4,ymm6
  402c38:	62 62 6d 28 b8 e5    	vfmadd231ps ymm28,ymm2,ymm5
  402c3e:	c4 62 75 b8 c5       	vfmadd231ps ymm8,ymm1,ymm5
  402c43:	62 e2 7d 28 b8 dd    	vfmadd231ps ymm19,ymm0,ymm5
  402c49:	c4 e2 7d 18 6b fc    	vbroadcastss ymm5,DWORD PTR [rbx-0x4]
  402c4f:	c4 62 6d b8 cd       	vfmadd231ps ymm9,ymm2,ymm5
  402c54:	c4 62 75 b8 d5       	vfmadd231ps ymm10,ymm1,ymm5
  402c59:	62 e2 7d 28 b8 e5    	vfmadd231ps ymm20,ymm0,ymm5
  402c5f:	c4 e2 7d 18 6e fc    	vbroadcastss ymm5,DWORD PTR [rsi-0x4]
  402c65:	62 91 7c 28 28 fc    	vmovaps ymm7,ymm28
  402c6b:	c4 62 6d b8 dd       	vfmadd231ps ymm11,ymm2,ymm5
  402c70:	c4 62 75 b8 e5       	vfmadd231ps ymm12,ymm1,ymm5
  402c75:	62 e2 7d 28 b8 ed    	vfmadd231ps ymm21,ymm0,ymm5
  402c7b:	c4 e2 7d 18 6a fc    	vbroadcastss ymm5,DWORD PTR [rdx-0x4]
  402c81:	c4 62 6d b8 ed       	vfmadd231ps ymm13,ymm2,ymm5
  402c86:	c4 62 75 b8 f5       	vfmadd231ps ymm14,ymm1,ymm5
  402c8b:	62 e2 7d 28 b8 f5    	vfmadd231ps ymm22,ymm0,ymm5
  402c91:	c4 c2 7d 18 6b fc    	vbroadcastss ymm5,DWORD PTR [r11-0x4]
  402c97:	c4 62 6d b8 fd       	vfmadd231ps ymm15,ymm2,ymm5
  402c9c:	62 e2 75 28 b8 c5    	vfmadd231ps ymm16,ymm1,ymm5
  402ca2:	62 e2 7d 28 b8 fd    	vfmadd231ps ymm23,ymm0,ymm5
  402ca8:	c4 e2 7d 18 6f fc    	vbroadcastss ymm5,DWORD PTR [rdi-0x4]
  402cae:	62 e2 6d 28 b8 cd    	vfmadd231ps ymm17,ymm2,ymm5
  402cb4:	62 62 75 28 b8 d5    	vfmadd231ps ymm26,ymm1,ymm5
  402cba:	62 62 7d 28 b8 cd    	vfmadd231ps ymm25,ymm0,ymm5
  402cc0:	c4 c2 7d 18 6a fc    	vbroadcastss ymm5,DWORD PTR [r10-0x4]
  402cc6:	62 f2 0d 20 98 d5    	vfmadd132ps ymm2,ymm30,ymm5
  402ccc:	62 f2 25 20 98 cd    	vfmadd132ps ymm1,ymm27,ymm5
  402cd2:	62 f2 3d 20 98 c5    	vfmadd132ps ymm0,ymm24,ymm5
  402cd8:	49 39 c7             	cmp    r15,rax
  402cdb:	0f 85 0f f8 ff ff    	jne    4024f0 <s1_o8_v3+0x170>
  402ce1:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  402ce6:	c4 c1 7c 11 5d 00    	vmovups YMMWORD PTR [r13+0x0],ymm3
  402cec:	c4 c1 7c 11 65 20    	vmovups YMMWORD PTR [r13+0x20],ymm4
  402cf2:	62 c1 7c 28 11 55 02 	vmovups YMMWORD PTR [r13+0x40],ymm18
  402cf9:	c4 c1 7c 11 7d 60    	vmovups YMMWORD PTR [r13+0x60],ymm7
  402cff:	c4 41 7c 11 85 80 00 	vmovups YMMWORD PTR [r13+0x80],ymm8
  402d06:	00 00 
  402d08:	62 c1 7c 28 11 5d 05 	vmovups YMMWORD PTR [r13+0xa0],ymm19
  402d0f:	c4 41 7c 11 8d c0 00 	vmovups YMMWORD PTR [r13+0xc0],ymm9
  402d16:	00 00 
  402d18:	c4 41 7c 11 95 e0 00 	vmovups YMMWORD PTR [r13+0xe0],ymm10
  402d1f:	00 00 
  402d21:	62 c1 7c 28 11 65 08 	vmovups YMMWORD PTR [r13+0x100],ymm20
  402d28:	c4 41 7c 11 9d 20 01 	vmovups YMMWORD PTR [r13+0x120],ymm11
  402d2f:	00 00 
  402d31:	c4 41 7c 11 a5 40 01 	vmovups YMMWORD PTR [r13+0x140],ymm12
  402d38:	00 00 
  402d3a:	62 c1 7c 28 11 6d 0b 	vmovups YMMWORD PTR [r13+0x160],ymm21
  402d41:	c4 41 7c 11 ad 80 01 	vmovups YMMWORD PTR [r13+0x180],ymm13
  402d48:	00 00 
  402d4a:	c4 41 7c 11 b5 a0 01 	vmovups YMMWORD PTR [r13+0x1a0],ymm14
  402d51:	00 00 
  402d53:	62 c1 7c 28 11 75 0e 	vmovups YMMWORD PTR [r13+0x1c0],ymm22
  402d5a:	c4 41 7c 11 bd e0 01 	vmovups YMMWORD PTR [r13+0x1e0],ymm15
  402d61:	00 00 
  402d63:	62 c1 7c 28 11 45 10 	vmovups YMMWORD PTR [r13+0x200],ymm16
  402d6a:	62 c1 7c 28 11 7d 11 	vmovups YMMWORD PTR [r13+0x220],ymm23
  402d71:	62 c1 7c 28 11 4d 12 	vmovups YMMWORD PTR [r13+0x240],ymm17
  402d78:	62 41 7c 28 11 55 13 	vmovups YMMWORD PTR [r13+0x260],ymm26
  402d7f:	62 41 7c 28 11 4d 14 	vmovups YMMWORD PTR [r13+0x280],ymm25
  402d86:	c4 c1 7c 11 95 a0 02 	vmovups YMMWORD PTR [r13+0x2a0],ymm2
  402d8d:	00 00 
  402d8f:	c4 c1 7c 11 8d c0 02 	vmovups YMMWORD PTR [r13+0x2c0],ymm1
  402d96:	00 00 
  402d98:	c4 c1 7c 11 85 e0 02 	vmovups YMMWORD PTR [r13+0x2e0],ymm0
  402d9f:	00 00 
  402da1:	49 81 c5 00 03 00 00 	add    r13,0x300
  402da8:	48 01 44 24 e8       	add    QWORD PTR [rsp-0x18],rax
  402dad:	48 01 44 24 f0       	add    QWORD PTR [rsp-0x10],rax
  402db2:	48 01 44 24 f8       	add    QWORD PTR [rsp-0x8],rax
  402db7:	49 01 c7             	add    r15,rax
  402dba:	4c 39 6c 24 e0       	cmp    QWORD PTR [rsp-0x20],r13
  402dbf:	0f 85 6b f6 ff ff    	jne    402430 <s1_o8_v3+0xb0>
  402dc5:	c5 f8 77             	vzeroupper 
  402dc8:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  402dcc:	5b                   	pop    rbx
  402dcd:	41 5c                	pop    r12
  402dcf:	41 5d                	pop    r13
  402dd1:	41 5e                	pop    r14
  402dd3:	41 5f                	pop    r15
  402dd5:	5d                   	pop    rbp
  402dd6:	c3                   	ret    
  402dd7:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  402ddb:	c5 fc 28 c8          	vmovaps ymm1,ymm0
  402ddf:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  402de3:	62 61 7c 28 28 c8    	vmovaps ymm25,ymm0
  402de9:	62 61 7c 28 28 d0    	vmovaps ymm26,ymm0
  402def:	62 e1 7c 28 28 c8    	vmovaps ymm17,ymm0
  402df5:	62 e1 7c 28 28 f8    	vmovaps ymm23,ymm0
  402dfb:	62 e1 7c 28 28 c0    	vmovaps ymm16,ymm0
  402e01:	c5 7c 28 f8          	vmovaps ymm15,ymm0
  402e05:	62 e1 7c 28 28 f0    	vmovaps ymm22,ymm0
  402e0b:	c5 7c 28 f0          	vmovaps ymm14,ymm0
  402e0f:	c5 7c 28 e8          	vmovaps ymm13,ymm0
  402e13:	62 e1 7c 28 28 e8    	vmovaps ymm21,ymm0
  402e19:	c5 7c 28 e0          	vmovaps ymm12,ymm0
  402e1d:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  402e21:	62 e1 7c 28 28 e0    	vmovaps ymm20,ymm0
  402e27:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  402e2b:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  402e2f:	62 e1 7c 28 28 d8    	vmovaps ymm19,ymm0
  402e35:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  402e39:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  402e3d:	62 e1 7c 28 28 d0    	vmovaps ymm18,ymm0
  402e43:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  402e47:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  402e4b:	e9 91 fe ff ff       	jmp    402ce1 <s1_o8_v3+0x961>

0000000000402e50 <s1_o16_v1>:
  402e50:	55                   	push   rbp
  402e51:	48 89 e5             	mov    rbp,rsp
  402e54:	41 57                	push   r15
  402e56:	41 56                	push   r14
  402e58:	41 55                	push   r13
  402e5a:	41 54                	push   r12
  402e5c:	53                   	push   rbx
  402e5d:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  402e61:	48 83 ec 08          	sub    rsp,0x8
  402e65:	48 89 7c 24 d0       	mov    QWORD PTR [rsp-0x30],rdi
  402e6a:	89 4c 24 a4          	mov    DWORD PTR [rsp-0x5c],ecx
  402e6e:	45 85 c0             	test   r8d,r8d
  402e71:	0f 8e 84 09 00 00    	jle    4037fb <s1_o16_v1+0x9ab>
  402e77:	89 cb                	mov    ebx,ecx
  402e79:	48 63 c3             	movsxd rax,ebx
  402e7c:	48 89 d1             	mov    rcx,rdx
  402e7f:	48 89 54 24 b8       	mov    QWORD PTR [rsp-0x48],rdx
  402e84:	48 8d 14 c0          	lea    rdx,[rax+rax*8]
  402e88:	48 89 d0             	mov    rax,rdx
  402e8b:	48 c1 e0 06          	shl    rax,0x6
  402e8f:	48 89 44 24 98       	mov    QWORD PTR [rsp-0x68],rax
  402e94:	8d 43 ff             	lea    eax,[rbx-0x1]
  402e97:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  402e9b:	48 8d 44 86 24       	lea    rax,[rsi+rax*4+0x24]
  402ea0:	48 89 44 24 c8       	mov    QWORD PTR [rsp-0x38],rax
  402ea5:	41 8d 40 ff          	lea    eax,[r8-0x1]
  402ea9:	c1 e8 04             	shr    eax,0x4
  402eac:	48 c1 e0 09          	shl    rax,0x9
  402eb0:	48 8d 84 01 00 02 00 	lea    rax,[rcx+rax*1+0x200]
  402eb7:	00 
  402eb8:	48 89 44 24 a8       	mov    QWORD PTR [rsp-0x58],rax
  402ebd:	48 8d 04 95 00 00 00 	lea    rax,[rdx*4+0x0]
  402ec4:	00 
  402ec5:	48 89 44 24 90       	mov    QWORD PTR [rsp-0x70],rax
  402eca:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  402ece:	4d 63 c9             	movsxd r9,r9d
  402ed1:	48 c1 e0 02          	shl    rax,0x2
  402ed5:	4c 0f af c8          	imul   r9,rax
  402ed9:	48 89 74 24 b0       	mov    QWORD PTR [rsp-0x50],rsi
  402ede:	48 8d 34 07          	lea    rsi,[rdi+rax*1]
  402ee2:	48 01 f0             	add    rax,rsi
  402ee5:	4c 89 4c 24 c0       	mov    QWORD PTR [rsp-0x40],r9
  402eea:	48 89 74 24 d8       	mov    QWORD PTR [rsp-0x28],rsi
  402eef:	48 89 44 24 e0       	mov    QWORD PTR [rsp-0x20],rax
  402ef4:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  402efb:	00 00 00 00 
  402eff:	90                   	nop
  402f00:	8b 44 24 a4          	mov    eax,DWORD PTR [rsp-0x5c]
  402f04:	85 c0                	test   eax,eax
  402f06:	0f 8e fe 08 00 00    	jle    40380a <s1_o16_v1+0x9ba>
  402f0c:	4c 8b 74 24 90       	mov    r14,QWORD PTR [rsp-0x70]
  402f11:	48 8b 44 24 b0       	mov    rax,QWORD PTR [rsp-0x50]
  402f16:	4d 89 f5             	mov    r13,r14
  402f19:	49 01 c5             	add    r13,rax
  402f1c:	4f 8d 64 35 00       	lea    r12,[r13+r14*1+0x0]
  402f21:	4b 8d 1c 34          	lea    rbx,[r12+r14*1]
  402f25:	4e 8d 1c 33          	lea    r11,[rbx+r14*1]
  402f29:	4f 8d 14 33          	lea    r10,[r11+r14*1]
  402f2d:	4f 8d 0c 32          	lea    r9,[r10+r14*1]
  402f31:	4f 8d 04 31          	lea    r8,[r9+r14*1]
  402f35:	4b 8d 3c 30          	lea    rdi,[r8+r14*1]
  402f39:	48 89 7c 24 f0       	mov    QWORD PTR [rsp-0x10],rdi
  402f3e:	4c 01 f7             	add    rdi,r14
  402f41:	49 89 ff             	mov    r15,rdi
  402f44:	4d 01 f7             	add    r15,r14
  402f47:	48 89 7c 24 f8       	mov    QWORD PTR [rsp-0x8],rdi
  402f4c:	4b 8d 3c 37          	lea    rdi,[r15+r14*1]
  402f50:	4a 8d 34 37          	lea    rsi,[rdi+r14*1]
  402f54:	4a 8d 0c 36          	lea    rcx,[rsi+r14*1]
  402f58:	4a 8d 14 31          	lea    rdx,[rcx+r14*1]
  402f5c:	48 89 54 24 e8       	mov    QWORD PTR [rsp-0x18],rdx
  402f61:	c5 f0 57 c9          	vxorps xmm1,xmm1,xmm1
  402f65:	49 01 d6             	add    r14,rdx
  402f68:	4c 89 34 24          	mov    QWORD PTR [rsp],r14
  402f6c:	c5 fc 28 f9          	vmovaps ymm7,ymm1
  402f70:	45 31 f6             	xor    r14d,r14d
  402f73:	c5 7c 28 c1          	vmovaps ymm8,ymm1
  402f77:	c5 7c 28 c9          	vmovaps ymm9,ymm1
  402f7b:	c5 7c 28 d1          	vmovaps ymm10,ymm1
  402f7f:	c5 7c 28 d9          	vmovaps ymm11,ymm1
  402f83:	c5 7c 28 e1          	vmovaps ymm12,ymm1
  402f87:	c5 7c 28 e9          	vmovaps ymm13,ymm1
  402f8b:	c5 fc 28 f1          	vmovaps ymm6,ymm1
  402f8f:	c5 7c 28 f1          	vmovaps ymm14,ymm1
  402f93:	c5 7c 28 f9          	vmovaps ymm15,ymm1
  402f97:	62 e1 7c 28 28 c1    	vmovaps ymm16,ymm1
  402f9d:	62 e1 7c 28 28 c9    	vmovaps ymm17,ymm1
  402fa3:	c5 fc 28 e9          	vmovaps ymm5,ymm1
  402fa7:	c5 fc 28 e1          	vmovaps ymm4,ymm1
  402fab:	c5 fc 28 d9          	vmovaps ymm3,ymm1
  402faf:	90                   	nop
  402fb0:	48 8b 54 24 d0       	mov    rdx,QWORD PTR [rsp-0x30]
  402fb5:	c4 e2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [rax]
  402fba:	c4 a1 7c 10 04 32    	vmovups ymm0,YMMWORD PTR [rdx+r14*1]
  402fc0:	48 8b 54 24 f0       	mov    rdx,QWORD PTR [rsp-0x10]
  402fc5:	c4 e2 7d b8 da       	vfmadd231ps ymm3,ymm0,ymm2
  402fca:	c4 c2 7d 18 55 00    	vbroadcastss ymm2,DWORD PTR [r13+0x0]
  402fd0:	48 83 c0 24          	add    rax,0x24
  402fd4:	c4 e2 7d b8 e2       	vfmadd231ps ymm4,ymm0,ymm2
  402fd9:	c4 c2 7d 18 14 24    	vbroadcastss ymm2,DWORD PTR [r12]
  402fdf:	49 83 c5 24          	add    r13,0x24
  402fe3:	c4 e2 7d b8 ea       	vfmadd231ps ymm5,ymm0,ymm2
  402fe8:	c4 e2 7d 18 13       	vbroadcastss ymm2,DWORD PTR [rbx]
  402fed:	49 83 c4 24          	add    r12,0x24
  402ff1:	62 e2 7d 28 b8 ca    	vfmadd231ps ymm17,ymm0,ymm2
  402ff7:	c4 c2 7d 18 13       	vbroadcastss ymm2,DWORD PTR [r11]
  402ffc:	48 83 c3 24          	add    rbx,0x24
  403000:	62 e2 7d 28 b8 c2    	vfmadd231ps ymm16,ymm0,ymm2
  403006:	c4 c2 7d 18 12       	vbroadcastss ymm2,DWORD PTR [r10]
  40300b:	49 83 c3 24          	add    r11,0x24
  40300f:	c4 62 7d b8 fa       	vfmadd231ps ymm15,ymm0,ymm2
  403014:	c4 c2 7d 18 11       	vbroadcastss ymm2,DWORD PTR [r9]
  403019:	49 83 c2 24          	add    r10,0x24
  40301d:	c4 62 7d b8 f2       	vfmadd231ps ymm14,ymm0,ymm2
  403022:	c4 c2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [r8]
  403027:	49 83 c1 24          	add    r9,0x24
  40302b:	c4 e2 7d b8 f2       	vfmadd231ps ymm6,ymm0,ymm2
  403030:	c4 e2 7d 18 12       	vbroadcastss ymm2,DWORD PTR [rdx]
  403035:	48 8b 54 24 f8       	mov    rdx,QWORD PTR [rsp-0x8]
  40303a:	c4 62 7d b8 ea       	vfmadd231ps ymm13,ymm0,ymm2
  40303f:	c4 e2 7d 18 12       	vbroadcastss ymm2,DWORD PTR [rdx]
  403044:	48 8b 54 24 e8       	mov    rdx,QWORD PTR [rsp-0x18]
  403049:	c4 62 7d b8 e2       	vfmadd231ps ymm12,ymm0,ymm2
  40304e:	c4 c2 7d 18 17       	vbroadcastss ymm2,DWORD PTR [r15]
  403053:	49 83 c0 24          	add    r8,0x24
  403057:	c4 62 7d b8 da       	vfmadd231ps ymm11,ymm0,ymm2
  40305c:	c4 e2 7d 18 17       	vbroadcastss ymm2,DWORD PTR [rdi]
  403061:	49 83 c7 24          	add    r15,0x24
  403065:	c4 62 7d b8 d2       	vfmadd231ps ymm10,ymm0,ymm2
  40306a:	c4 e2 7d 18 16       	vbroadcastss ymm2,DWORD PTR [rsi]
  40306f:	48 83 c7 24          	add    rdi,0x24
  403073:	c4 62 7d b8 ca       	vfmadd231ps ymm9,ymm0,ymm2
  403078:	c4 e2 7d 18 11       	vbroadcastss ymm2,DWORD PTR [rcx]
  40307d:	48 83 c6 24          	add    rsi,0x24
  403081:	c4 62 7d b8 c2       	vfmadd231ps ymm8,ymm0,ymm2
  403086:	c4 e2 7d 18 12       	vbroadcastss ymm2,DWORD PTR [rdx]
  40308b:	48 8b 14 24          	mov    rdx,QWORD PTR [rsp]
  40308f:	c4 e2 45 98 d0       	vfmadd132ps ymm2,ymm7,ymm0
  403094:	c4 e2 7d 18 3a       	vbroadcastss ymm7,DWORD PTR [rdx]
  403099:	48 8b 54 24 d0       	mov    rdx,QWORD PTR [rsp-0x30]
  40309e:	c4 e2 75 98 c7       	vfmadd132ps ymm0,ymm1,ymm7
  4030a3:	c4 a1 7c 10 4c 32 04 	vmovups ymm1,YMMWORD PTR [rdx+r14*1+0x4]
  4030aa:	c4 e2 7d 18 78 e0    	vbroadcastss ymm7,DWORD PTR [rax-0x20]
  4030b0:	48 83 c1 24          	add    rcx,0x24
  4030b4:	c4 e2 75 b8 df       	vfmadd231ps ymm3,ymm1,ymm7
  4030b9:	c4 c2 7d 18 7d e0    	vbroadcastss ymm7,DWORD PTR [r13-0x20]
  4030bf:	c4 e2 75 b8 e7       	vfmadd231ps ymm4,ymm1,ymm7
  4030c4:	c4 c2 7d 18 7c 24 e0 	vbroadcastss ymm7,DWORD PTR [r12-0x20]
  4030cb:	c4 e2 75 b8 ef       	vfmadd231ps ymm5,ymm1,ymm7
  4030d0:	c4 e2 7d 18 7b e0    	vbroadcastss ymm7,DWORD PTR [rbx-0x20]
  4030d6:	62 e2 75 28 b8 cf    	vfmadd231ps ymm17,ymm1,ymm7
  4030dc:	c4 c2 7d 18 7b e0    	vbroadcastss ymm7,DWORD PTR [r11-0x20]
  4030e2:	62 e2 75 28 b8 c7    	vfmadd231ps ymm16,ymm1,ymm7
  4030e8:	c4 c2 7d 18 7a e0    	vbroadcastss ymm7,DWORD PTR [r10-0x20]
  4030ee:	c4 62 75 b8 ff       	vfmadd231ps ymm15,ymm1,ymm7
  4030f3:	c4 c2 7d 18 79 e0    	vbroadcastss ymm7,DWORD PTR [r9-0x20]
  4030f9:	c4 62 75 b8 f7       	vfmadd231ps ymm14,ymm1,ymm7
  4030fe:	c4 c2 7d 18 78 e0    	vbroadcastss ymm7,DWORD PTR [r8-0x20]
  403104:	48 8b 54 24 f0       	mov    rdx,QWORD PTR [rsp-0x10]
  403109:	c4 e2 75 b8 f7       	vfmadd231ps ymm6,ymm1,ymm7
  40310e:	c4 e2 7d 18 7a 04    	vbroadcastss ymm7,DWORD PTR [rdx+0x4]
  403114:	48 8b 54 24 f8       	mov    rdx,QWORD PTR [rsp-0x8]
  403119:	c4 62 75 b8 ef       	vfmadd231ps ymm13,ymm1,ymm7
  40311e:	c4 e2 7d 18 7a 04    	vbroadcastss ymm7,DWORD PTR [rdx+0x4]
  403124:	48 8b 54 24 e8       	mov    rdx,QWORD PTR [rsp-0x18]
  403129:	c4 62 75 b8 e7       	vfmadd231ps ymm12,ymm1,ymm7
  40312e:	c4 c2 7d 18 7f e0    	vbroadcastss ymm7,DWORD PTR [r15-0x20]
  403134:	c4 62 75 b8 df       	vfmadd231ps ymm11,ymm1,ymm7
  403139:	c4 e2 7d 18 7f e0    	vbroadcastss ymm7,DWORD PTR [rdi-0x20]
  40313f:	c4 62 75 b8 d7       	vfmadd231ps ymm10,ymm1,ymm7
  403144:	c4 e2 7d 18 7e e0    	vbroadcastss ymm7,DWORD PTR [rsi-0x20]
  40314a:	c4 62 75 b8 cf       	vfmadd231ps ymm9,ymm1,ymm7
  40314f:	c4 e2 7d 18 79 e0    	vbroadcastss ymm7,DWORD PTR [rcx-0x20]
  403155:	c4 62 75 b8 c7       	vfmadd231ps ymm8,ymm1,ymm7
  40315a:	c4 e2 7d 18 7a 04    	vbroadcastss ymm7,DWORD PTR [rdx+0x4]
  403160:	48 8b 14 24          	mov    rdx,QWORD PTR [rsp]
  403164:	c4 e2 75 b8 d7       	vfmadd231ps ymm2,ymm1,ymm7
  403169:	c4 e2 7d 18 7a 04    	vbroadcastss ymm7,DWORD PTR [rdx+0x4]
  40316f:	48 8b 54 24 d0       	mov    rdx,QWORD PTR [rsp-0x30]
  403174:	c4 e2 75 b8 c7       	vfmadd231ps ymm0,ymm1,ymm7
  403179:	c4 a1 7c 10 4c 32 08 	vmovups ymm1,YMMWORD PTR [rdx+r14*1+0x8]
  403180:	c4 e2 7d 18 78 e4    	vbroadcastss ymm7,DWORD PTR [rax-0x1c]
  403186:	48 8b 54 24 f0       	mov    rdx,QWORD PTR [rsp-0x10]
  40318b:	c4 e2 75 b8 df       	vfmadd231ps ymm3,ymm1,ymm7
  403190:	c4 c2 7d 18 7d e4    	vbroadcastss ymm7,DWORD PTR [r13-0x1c]
  403196:	c4 e2 75 b8 e7       	vfmadd231ps ymm4,ymm1,ymm7
  40319b:	c4 c2 7d 18 7c 24 e4 	vbroadcastss ymm7,DWORD PTR [r12-0x1c]
  4031a2:	c4 e2 75 b8 ef       	vfmadd231ps ymm5,ymm1,ymm7
  4031a7:	c4 e2 7d 18 7b e4    	vbroadcastss ymm7,DWORD PTR [rbx-0x1c]
  4031ad:	62 e2 75 28 b8 cf    	vfmadd231ps ymm17,ymm1,ymm7
  4031b3:	c4 c2 7d 18 7b e4    	vbroadcastss ymm7,DWORD PTR [r11-0x1c]
  4031b9:	62 e2 75 28 b8 c7    	vfmadd231ps ymm16,ymm1,ymm7
  4031bf:	c4 c2 7d 18 7a e4    	vbroadcastss ymm7,DWORD PTR [r10-0x1c]
  4031c5:	c4 62 75 b8 ff       	vfmadd231ps ymm15,ymm1,ymm7
  4031ca:	c4 c2 7d 18 79 e4    	vbroadcastss ymm7,DWORD PTR [r9-0x1c]
  4031d0:	c4 62 75 b8 f7       	vfmadd231ps ymm14,ymm1,ymm7
  4031d5:	c4 c2 7d 18 78 e4    	vbroadcastss ymm7,DWORD PTR [r8-0x1c]
  4031db:	c4 e2 75 b8 f7       	vfmadd231ps ymm6,ymm1,ymm7
  4031e0:	c4 e2 7d 18 7a 08    	vbroadcastss ymm7,DWORD PTR [rdx+0x8]
  4031e6:	48 8b 54 24 f8       	mov    rdx,QWORD PTR [rsp-0x8]
  4031eb:	c4 62 75 b8 ef       	vfmadd231ps ymm13,ymm1,ymm7
  4031f0:	c4 e2 7d 18 7a 08    	vbroadcastss ymm7,DWORD PTR [rdx+0x8]
  4031f6:	48 8b 54 24 e8       	mov    rdx,QWORD PTR [rsp-0x18]
  4031fb:	c4 62 75 b8 e7       	vfmadd231ps ymm12,ymm1,ymm7
  403200:	c4 c2 7d 18 7f e4    	vbroadcastss ymm7,DWORD PTR [r15-0x1c]
  403206:	c4 62 75 b8 df       	vfmadd231ps ymm11,ymm1,ymm7
  40320b:	c4 e2 7d 18 7f e4    	vbroadcastss ymm7,DWORD PTR [rdi-0x1c]
  403211:	c4 62 75 b8 d7       	vfmadd231ps ymm10,ymm1,ymm7
  403216:	c4 e2 7d 18 7e e4    	vbroadcastss ymm7,DWORD PTR [rsi-0x1c]
  40321c:	c4 62 75 b8 cf       	vfmadd231ps ymm9,ymm1,ymm7
  403221:	c4 e2 7d 18 79 e4    	vbroadcastss ymm7,DWORD PTR [rcx-0x1c]
  403227:	c4 e2 3d 98 f9       	vfmadd132ps ymm7,ymm8,ymm1
  40322c:	c4 62 7d 18 42 08    	vbroadcastss ymm8,DWORD PTR [rdx+0x8]
  403232:	48 8b 14 24          	mov    rdx,QWORD PTR [rsp]
  403236:	c4 c2 75 b8 d0       	vfmadd231ps ymm2,ymm1,ymm8
  40323b:	c4 62 7d 18 42 08    	vbroadcastss ymm8,DWORD PTR [rdx+0x8]
  403241:	48 8b 54 24 d8       	mov    rdx,QWORD PTR [rsp-0x28]
  403246:	c4 c2 75 b8 c0       	vfmadd231ps ymm0,ymm1,ymm8
  40324b:	c4 a1 7c 10 0c 32    	vmovups ymm1,YMMWORD PTR [rdx+r14*1]
  403251:	c4 62 7d 18 40 e8    	vbroadcastss ymm8,DWORD PTR [rax-0x18]
  403257:	48 8b 54 24 f0       	mov    rdx,QWORD PTR [rsp-0x10]
  40325c:	c4 c2 75 b8 d8       	vfmadd231ps ymm3,ymm1,ymm8
  403261:	c4 42 7d 18 45 e8    	vbroadcastss ymm8,DWORD PTR [r13-0x18]
  403267:	c4 c2 75 b8 e0       	vfmadd231ps ymm4,ymm1,ymm8
  40326c:	c4 42 7d 18 44 24 e8 	vbroadcastss ymm8,DWORD PTR [r12-0x18]
  403273:	c4 c2 75 b8 e8       	vfmadd231ps ymm5,ymm1,ymm8
  403278:	c4 62 7d 18 43 e8    	vbroadcastss ymm8,DWORD PTR [rbx-0x18]
  40327e:	62 c2 75 28 b8 c8    	vfmadd231ps ymm17,ymm1,ymm8
  403284:	c4 42 7d 18 43 e8    	vbroadcastss ymm8,DWORD PTR [r11-0x18]
  40328a:	62 c2 75 28 b8 c0    	vfmadd231ps ymm16,ymm1,ymm8
  403290:	c4 42 7d 18 42 e8    	vbroadcastss ymm8,DWORD PTR [r10-0x18]
  403296:	c4 42 75 b8 f8       	vfmadd231ps ymm15,ymm1,ymm8
  40329b:	c4 42 7d 18 41 e8    	vbroadcastss ymm8,DWORD PTR [r9-0x18]
  4032a1:	c4 42 75 b8 f0       	vfmadd231ps ymm14,ymm1,ymm8
  4032a6:	c4 42 7d 18 40 e8    	vbroadcastss ymm8,DWORD PTR [r8-0x18]
  4032ac:	c4 c2 75 b8 f0       	vfmadd231ps ymm6,ymm1,ymm8
  4032b1:	c4 62 7d 18 42 0c    	vbroadcastss ymm8,DWORD PTR [rdx+0xc]
  4032b7:	48 8b 54 24 f8       	mov    rdx,QWORD PTR [rsp-0x8]
  4032bc:	c4 42 75 b8 e8       	vfmadd231ps ymm13,ymm1,ymm8
  4032c1:	c4 62 7d 18 42 0c    	vbroadcastss ymm8,DWORD PTR [rdx+0xc]
  4032c7:	48 8b 54 24 e8       	mov    rdx,QWORD PTR [rsp-0x18]
  4032cc:	c4 42 75 b8 e0       	vfmadd231ps ymm12,ymm1,ymm8
  4032d1:	c4 42 7d 18 47 e8    	vbroadcastss ymm8,DWORD PTR [r15-0x18]
  4032d7:	c4 42 75 b8 d8       	vfmadd231ps ymm11,ymm1,ymm8
  4032dc:	c4 62 7d 18 47 e8    	vbroadcastss ymm8,DWORD PTR [rdi-0x18]
  4032e2:	c4 42 75 b8 d0       	vfmadd231ps ymm10,ymm1,ymm8
  4032e7:	c4 62 7d 18 46 e8    	vbroadcastss ymm8,DWORD PTR [rsi-0x18]
  4032ed:	c4 42 75 b8 c8       	vfmadd231ps ymm9,ymm1,ymm8
  4032f2:	c4 62 7d 18 41 e8    	vbroadcastss ymm8,DWORD PTR [rcx-0x18]
  4032f8:	c4 c2 75 b8 f8       	vfmadd231ps ymm7,ymm1,ymm8
  4032fd:	c4 62 7d 18 42 0c    	vbroadcastss ymm8,DWORD PTR [rdx+0xc]
  403303:	48 8b 14 24          	mov    rdx,QWORD PTR [rsp]
  403307:	c4 c2 75 b8 d0       	vfmadd231ps ymm2,ymm1,ymm8
  40330c:	c4 62 7d 18 42 0c    	vbroadcastss ymm8,DWORD PTR [rdx+0xc]
  403312:	48 8b 54 24 d8       	mov    rdx,QWORD PTR [rsp-0x28]
  403317:	c4 c2 75 b8 c0       	vfmadd231ps ymm0,ymm1,ymm8
  40331c:	c4 a1 7c 10 4c 32 04 	vmovups ymm1,YMMWORD PTR [rdx+r14*1+0x4]
  403323:	c4 62 7d 18 40 ec    	vbroadcastss ymm8,DWORD PTR [rax-0x14]
  403329:	c4 c2 75 b8 d8       	vfmadd231ps ymm3,ymm1,ymm8
  40332e:	c4 42 7d 18 45 ec    	vbroadcastss ymm8,DWORD PTR [r13-0x14]
  403334:	c4 c2 75 b8 e0       	vfmadd231ps ymm4,ymm1,ymm8
  403339:	c4 42 7d 18 44 24 ec 	vbroadcastss ymm8,DWORD PTR [r12-0x14]
  403340:	c4 c2 75 b8 e8       	vfmadd231ps ymm5,ymm1,ymm8
  403345:	c4 62 7d 18 43 ec    	vbroadcastss ymm8,DWORD PTR [rbx-0x14]
  40334b:	62 c2 75 28 b8 c8    	vfmadd231ps ymm17,ymm1,ymm8
  403351:	c4 42 7d 18 43 ec    	vbroadcastss ymm8,DWORD PTR [r11-0x14]
  403357:	62 c2 75 28 b8 c0    	vfmadd231ps ymm16,ymm1,ymm8
  40335d:	c4 42 7d 18 42 ec    	vbroadcastss ymm8,DWORD PTR [r10-0x14]
  403363:	c4 42 75 b8 f8       	vfmadd231ps ymm15,ymm1,ymm8
  403368:	c4 42 7d 18 41 ec    	vbroadcastss ymm8,DWORD PTR [r9-0x14]
  40336e:	48 8b 54 24 f0       	mov    rdx,QWORD PTR [rsp-0x10]
  403373:	c4 42 75 b8 f0       	vfmadd231ps ymm14,ymm1,ymm8
  403378:	c4 42 7d 18 40 ec    	vbroadcastss ymm8,DWORD PTR [r8-0x14]
  40337e:	c4 c2 75 b8 f0       	vfmadd231ps ymm6,ymm1,ymm8
  403383:	c4 62 7d 18 42 10    	vbroadcastss ymm8,DWORD PTR [rdx+0x10]
  403389:	48 8b 54 24 f8       	mov    rdx,QWORD PTR [rsp-0x8]
  40338e:	c4 42 75 b8 e8       	vfmadd231ps ymm13,ymm1,ymm8
  403393:	c4 62 7d 18 42 10    	vbroadcastss ymm8,DWORD PTR [rdx+0x10]
  403399:	48 8b 54 24 e8       	mov    rdx,QWORD PTR [rsp-0x18]
  40339e:	c4 42 75 b8 e0       	vfmadd231ps ymm12,ymm1,ymm8
  4033a3:	c4 42 7d 18 47 ec    	vbroadcastss ymm8,DWORD PTR [r15-0x14]
  4033a9:	c4 42 75 b8 d8       	vfmadd231ps ymm11,ymm1,ymm8
  4033ae:	c4 62 7d 18 47 ec    	vbroadcastss ymm8,DWORD PTR [rdi-0x14]
  4033b4:	c4 42 75 b8 d0       	vfmadd231ps ymm10,ymm1,ymm8
  4033b9:	c4 62 7d 18 46 ec    	vbroadcastss ymm8,DWORD PTR [rsi-0x14]
  4033bf:	c4 42 75 b8 c8       	vfmadd231ps ymm9,ymm1,ymm8
  4033c4:	c4 62 7d 18 41 ec    	vbroadcastss ymm8,DWORD PTR [rcx-0x14]
  4033ca:	c4 62 45 98 c1       	vfmadd132ps ymm8,ymm7,ymm1
  4033cf:	c4 e2 7d 18 7a 10    	vbroadcastss ymm7,DWORD PTR [rdx+0x10]
  4033d5:	48 8b 14 24          	mov    rdx,QWORD PTR [rsp]
  4033d9:	c4 e2 75 b8 d7       	vfmadd231ps ymm2,ymm1,ymm7
  4033de:	c4 e2 7d 18 7a 10    	vbroadcastss ymm7,DWORD PTR [rdx+0x10]
  4033e4:	48 8b 54 24 d8       	mov    rdx,QWORD PTR [rsp-0x28]
  4033e9:	c4 e2 75 b8 c7       	vfmadd231ps ymm0,ymm1,ymm7
  4033ee:	c4 a1 7c 10 4c 32 08 	vmovups ymm1,YMMWORD PTR [rdx+r14*1+0x8]
  4033f5:	c4 e2 7d 18 78 f0    	vbroadcastss ymm7,DWORD PTR [rax-0x10]
  4033fb:	48 8b 54 24 f0       	mov    rdx,QWORD PTR [rsp-0x10]
  403400:	c4 e2 75 b8 df       	vfmadd231ps ymm3,ymm1,ymm7
  403405:	c4 c2 7d 18 7d f0    	vbroadcastss ymm7,DWORD PTR [r13-0x10]
  40340b:	c4 e2 75 b8 e7       	vfmadd231ps ymm4,ymm1,ymm7
  403410:	c4 c2 7d 18 7c 24 f0 	vbroadcastss ymm7,DWORD PTR [r12-0x10]
  403417:	c4 e2 75 b8 ef       	vfmadd231ps ymm5,ymm1,ymm7
  40341c:	c4 e2 7d 18 7b f0    	vbroadcastss ymm7,DWORD PTR [rbx-0x10]
  403422:	62 e2 75 28 b8 cf    	vfmadd231ps ymm17,ymm1,ymm7
  403428:	c4 c2 7d 18 7b f0    	vbroadcastss ymm7,DWORD PTR [r11-0x10]
  40342e:	62 e2 75 28 b8 c7    	vfmadd231ps ymm16,ymm1,ymm7
  403434:	c4 c2 7d 18 7a f0    	vbroadcastss ymm7,DWORD PTR [r10-0x10]
  40343a:	c4 62 75 b8 ff       	vfmadd231ps ymm15,ymm1,ymm7
  40343f:	c4 c2 7d 18 79 f0    	vbroadcastss ymm7,DWORD PTR [r9-0x10]
  403445:	c4 62 75 b8 f7       	vfmadd231ps ymm14,ymm1,ymm7
  40344a:	c4 c2 7d 18 78 f0    	vbroadcastss ymm7,DWORD PTR [r8-0x10]
  403450:	c4 e2 75 b8 f7       	vfmadd231ps ymm6,ymm1,ymm7
  403455:	c4 e2 7d 18 7a 14    	vbroadcastss ymm7,DWORD PTR [rdx+0x14]
  40345b:	48 8b 54 24 f8       	mov    rdx,QWORD PTR [rsp-0x8]
  403460:	c4 62 75 b8 ef       	vfmadd231ps ymm13,ymm1,ymm7
  403465:	c4 e2 7d 18 7a 14    	vbroadcastss ymm7,DWORD PTR [rdx+0x14]
  40346b:	c4 62 75 b8 e7       	vfmadd231ps ymm12,ymm1,ymm7
  403470:	c4 c2 7d 18 7f f0    	vbroadcastss ymm7,DWORD PTR [r15-0x10]
  403476:	c4 62 75 b8 df       	vfmadd231ps ymm11,ymm1,ymm7
  40347b:	c4 e2 7d 18 7f f0    	vbroadcastss ymm7,DWORD PTR [rdi-0x10]
  403481:	c4 62 75 b8 d7       	vfmadd231ps ymm10,ymm1,ymm7
  403486:	c4 e2 7d 18 7e f0    	vbroadcastss ymm7,DWORD PTR [rsi-0x10]
  40348c:	c4 62 75 b8 cf       	vfmadd231ps ymm9,ymm1,ymm7
  403491:	c4 e2 7d 18 79 f0    	vbroadcastss ymm7,DWORD PTR [rcx-0x10]
  403497:	48 8b 54 24 e8       	mov    rdx,QWORD PTR [rsp-0x18]
  40349c:	c4 62 75 b8 c7       	vfmadd231ps ymm8,ymm1,ymm7
  4034a1:	c4 e2 7d 18 7a 14    	vbroadcastss ymm7,DWORD PTR [rdx+0x14]
  4034a7:	48 8b 14 24          	mov    rdx,QWORD PTR [rsp]
  4034ab:	c4 e2 75 b8 d7       	vfmadd231ps ymm2,ymm1,ymm7
  4034b0:	c4 e2 7d 18 7a 14    	vbroadcastss ymm7,DWORD PTR [rdx+0x14]
  4034b6:	48 8b 54 24 e0       	mov    rdx,QWORD PTR [rsp-0x20]
  4034bb:	c4 e2 75 b8 c7       	vfmadd231ps ymm0,ymm1,ymm7
  4034c0:	c4 a1 7c 10 0c 32    	vmovups ymm1,YMMWORD PTR [rdx+r14*1]
  4034c6:	c4 e2 7d 18 78 f4    	vbroadcastss ymm7,DWORD PTR [rax-0xc]
  4034cc:	48 8b 54 24 f0       	mov    rdx,QWORD PTR [rsp-0x10]
  4034d1:	c4 e2 75 b8 df       	vfmadd231ps ymm3,ymm1,ymm7
  4034d6:	c4 c2 7d 18 7d f4    	vbroadcastss ymm7,DWORD PTR [r13-0xc]
  4034dc:	c4 e2 75 b8 e7       	vfmadd231ps ymm4,ymm1,ymm7
  4034e1:	c4 c2 7d 18 7c 24 f4 	vbroadcastss ymm7,DWORD PTR [r12-0xc]
  4034e8:	c4 e2 75 b8 ef       	vfmadd231ps ymm5,ymm1,ymm7
  4034ed:	c4 e2 7d 18 7b f4    	vbroadcastss ymm7,DWORD PTR [rbx-0xc]
  4034f3:	62 e2 75 28 b8 cf    	vfmadd231ps ymm17,ymm1,ymm7
  4034f9:	c4 c2 7d 18 7b f4    	vbroadcastss ymm7,DWORD PTR [r11-0xc]
  4034ff:	62 e2 75 28 b8 c7    	vfmadd231ps ymm16,ymm1,ymm7
  403505:	c4 c2 7d 18 7a f4    	vbroadcastss ymm7,DWORD PTR [r10-0xc]
  40350b:	c4 62 75 b8 ff       	vfmadd231ps ymm15,ymm1,ymm7
  403510:	c4 c2 7d 18 79 f4    	vbroadcastss ymm7,DWORD PTR [r9-0xc]
  403516:	c4 62 75 b8 f7       	vfmadd231ps ymm14,ymm1,ymm7
  40351b:	c4 c2 7d 18 78 f4    	vbroadcastss ymm7,DWORD PTR [r8-0xc]
  403521:	c4 e2 75 b8 f7       	vfmadd231ps ymm6,ymm1,ymm7
  403526:	c4 e2 7d 18 7a 18    	vbroadcastss ymm7,DWORD PTR [rdx+0x18]
  40352c:	48 8b 54 24 f8       	mov    rdx,QWORD PTR [rsp-0x8]
  403531:	c4 62 75 b8 ef       	vfmadd231ps ymm13,ymm1,ymm7
  403536:	c4 e2 7d 18 7a 18    	vbroadcastss ymm7,DWORD PTR [rdx+0x18]
  40353c:	48 8b 54 24 e8       	mov    rdx,QWORD PTR [rsp-0x18]
  403541:	c4 62 75 b8 e7       	vfmadd231ps ymm12,ymm1,ymm7
  403546:	c4 c2 7d 18 7f f4    	vbroadcastss ymm7,DWORD PTR [r15-0xc]
  40354c:	c4 62 75 b8 df       	vfmadd231ps ymm11,ymm1,ymm7
  403551:	c4 e2 7d 18 7f f4    	vbroadcastss ymm7,DWORD PTR [rdi-0xc]
  403557:	c4 62 75 b8 d7       	vfmadd231ps ymm10,ymm1,ymm7
  40355c:	c4 e2 7d 18 7e f4    	vbroadcastss ymm7,DWORD PTR [rsi-0xc]
  403562:	c4 62 75 b8 cf       	vfmadd231ps ymm9,ymm1,ymm7
  403567:	c4 e2 7d 18 79 f4    	vbroadcastss ymm7,DWORD PTR [rcx-0xc]
  40356d:	c4 62 75 b8 c7       	vfmadd231ps ymm8,ymm1,ymm7
  403572:	c4 e2 7d 18 7a 18    	vbroadcastss ymm7,DWORD PTR [rdx+0x18]
  403578:	48 8b 14 24          	mov    rdx,QWORD PTR [rsp]
  40357c:	c4 e2 75 b8 d7       	vfmadd231ps ymm2,ymm1,ymm7
  403581:	c4 e2 7d 18 7a 18    	vbroadcastss ymm7,DWORD PTR [rdx+0x18]
  403587:	48 8b 54 24 e0       	mov    rdx,QWORD PTR [rsp-0x20]
  40358c:	c4 e2 75 b8 c7       	vfmadd231ps ymm0,ymm1,ymm7
  403591:	c4 a1 7c 10 4c 32 04 	vmovups ymm1,YMMWORD PTR [rdx+r14*1+0x4]
  403598:	c4 e2 7d 18 78 f8    	vbroadcastss ymm7,DWORD PTR [rax-0x8]
  40359e:	c4 e2 75 b8 df       	vfmadd231ps ymm3,ymm1,ymm7
  4035a3:	c4 c2 7d 18 7d f8    	vbroadcastss ymm7,DWORD PTR [r13-0x8]
  4035a9:	c4 e2 75 b8 e7       	vfmadd231ps ymm4,ymm1,ymm7
  4035ae:	c4 c2 7d 18 7c 24 f8 	vbroadcastss ymm7,DWORD PTR [r12-0x8]
  4035b5:	c4 e2 75 b8 ef       	vfmadd231ps ymm5,ymm1,ymm7
  4035ba:	c4 e2 7d 18 7b f8    	vbroadcastss ymm7,DWORD PTR [rbx-0x8]
  4035c0:	62 e2 75 28 b8 cf    	vfmadd231ps ymm17,ymm1,ymm7
  4035c6:	c4 c2 7d 18 7b f8    	vbroadcastss ymm7,DWORD PTR [r11-0x8]
  4035cc:	48 8b 54 24 f0       	mov    rdx,QWORD PTR [rsp-0x10]
  4035d1:	62 e2 75 28 b8 c7    	vfmadd231ps ymm16,ymm1,ymm7
  4035d7:	c4 c2 7d 18 7a f8    	vbroadcastss ymm7,DWORD PTR [r10-0x8]
  4035dd:	c4 62 75 b8 ff       	vfmadd231ps ymm15,ymm1,ymm7
  4035e2:	c4 c2 7d 18 79 f8    	vbroadcastss ymm7,DWORD PTR [r9-0x8]
  4035e8:	c4 62 75 b8 f7       	vfmadd231ps ymm14,ymm1,ymm7
  4035ed:	c4 c2 7d 18 78 f8    	vbroadcastss ymm7,DWORD PTR [r8-0x8]
  4035f3:	c4 e2 75 b8 f7       	vfmadd231ps ymm6,ymm1,ymm7
  4035f8:	c4 e2 7d 18 7a 1c    	vbroadcastss ymm7,DWORD PTR [rdx+0x1c]
  4035fe:	48 8b 54 24 f8       	mov    rdx,QWORD PTR [rsp-0x8]
  403603:	c4 62 75 b8 ef       	vfmadd231ps ymm13,ymm1,ymm7
  403608:	c4 e2 7d 18 7a 1c    	vbroadcastss ymm7,DWORD PTR [rdx+0x1c]
  40360e:	48 8b 54 24 e8       	mov    rdx,QWORD PTR [rsp-0x18]
  403613:	c4 62 75 b8 e7       	vfmadd231ps ymm12,ymm1,ymm7
  403618:	c4 c2 7d 18 7f f8    	vbroadcastss ymm7,DWORD PTR [r15-0x8]
  40361e:	c4 62 75 b8 df       	vfmadd231ps ymm11,ymm1,ymm7
  403623:	c4 e2 7d 18 7f f8    	vbroadcastss ymm7,DWORD PTR [rdi-0x8]
  403629:	c4 62 75 b8 d7       	vfmadd231ps ymm10,ymm1,ymm7
  40362e:	c4 e2 7d 18 7e f8    	vbroadcastss ymm7,DWORD PTR [rsi-0x8]
  403634:	c4 62 75 b8 cf       	vfmadd231ps ymm9,ymm1,ymm7
  403639:	c4 e2 7d 18 79 f8    	vbroadcastss ymm7,DWORD PTR [rcx-0x8]
  40363f:	c4 62 75 b8 c7       	vfmadd231ps ymm8,ymm1,ymm7
  403644:	c4 e2 7d 18 7a 1c    	vbroadcastss ymm7,DWORD PTR [rdx+0x1c]
  40364a:	48 8b 14 24          	mov    rdx,QWORD PTR [rsp]
  40364e:	c4 e2 6d 98 f9       	vfmadd132ps ymm7,ymm2,ymm1
  403653:	c4 e2 7d 18 52 1c    	vbroadcastss ymm2,DWORD PTR [rdx+0x1c]
  403659:	48 8b 54 24 e0       	mov    rdx,QWORD PTR [rsp-0x20]
  40365e:	c4 e2 75 b8 c2       	vfmadd231ps ymm0,ymm1,ymm2
  403663:	c4 a1 7c 10 54 32 08 	vmovups ymm2,YMMWORD PTR [rdx+r14*1+0x8]
  40366a:	c4 e2 7d 18 48 fc    	vbroadcastss ymm1,DWORD PTR [rax-0x4]
  403670:	48 8b 54 24 f0       	mov    rdx,QWORD PTR [rsp-0x10]
  403675:	c4 e2 6d b8 d9       	vfmadd231ps ymm3,ymm2,ymm1
  40367a:	c4 c2 7d 18 4d fc    	vbroadcastss ymm1,DWORD PTR [r13-0x4]
  403680:	c4 e2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm1
  403685:	c4 c2 7d 18 4c 24 fc 	vbroadcastss ymm1,DWORD PTR [r12-0x4]
  40368c:	c4 e2 6d b8 e9       	vfmadd231ps ymm5,ymm2,ymm1
  403691:	c4 e2 7d 18 4b fc    	vbroadcastss ymm1,DWORD PTR [rbx-0x4]
  403697:	62 e2 6d 28 b8 c9    	vfmadd231ps ymm17,ymm2,ymm1
  40369d:	c4 c2 7d 18 4b fc    	vbroadcastss ymm1,DWORD PTR [r11-0x4]
  4036a3:	62 e2 6d 28 b8 c1    	vfmadd231ps ymm16,ymm2,ymm1
  4036a9:	c4 c2 7d 18 4a fc    	vbroadcastss ymm1,DWORD PTR [r10-0x4]
  4036af:	c4 62 6d b8 f9       	vfmadd231ps ymm15,ymm2,ymm1
  4036b4:	c4 c2 7d 18 49 fc    	vbroadcastss ymm1,DWORD PTR [r9-0x4]
  4036ba:	c4 62 6d b8 f1       	vfmadd231ps ymm14,ymm2,ymm1
  4036bf:	c4 c2 7d 18 48 fc    	vbroadcastss ymm1,DWORD PTR [r8-0x4]
  4036c5:	c4 e2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm1
  4036ca:	c4 e2 7d 18 4a 20    	vbroadcastss ymm1,DWORD PTR [rdx+0x20]
  4036d0:	48 8b 54 24 f8       	mov    rdx,QWORD PTR [rsp-0x8]
  4036d5:	c4 62 6d b8 e9       	vfmadd231ps ymm13,ymm2,ymm1
  4036da:	c4 e2 7d 18 4a 20    	vbroadcastss ymm1,DWORD PTR [rdx+0x20]
  4036e0:	c4 62 6d b8 e1       	vfmadd231ps ymm12,ymm2,ymm1
  4036e5:	c4 c2 7d 18 4f fc    	vbroadcastss ymm1,DWORD PTR [r15-0x4]
  4036eb:	c4 62 6d b8 d9       	vfmadd231ps ymm11,ymm2,ymm1
  4036f0:	c4 e2 7d 18 4f fc    	vbroadcastss ymm1,DWORD PTR [rdi-0x4]
  4036f6:	c4 62 6d b8 d1       	vfmadd231ps ymm10,ymm2,ymm1
  4036fb:	c4 e2 7d 18 4e fc    	vbroadcastss ymm1,DWORD PTR [rsi-0x4]
  403701:	48 8b 54 24 e8       	mov    rdx,QWORD PTR [rsp-0x18]
  403706:	c4 62 6d b8 c9       	vfmadd231ps ymm9,ymm2,ymm1
  40370b:	c4 e2 7d 18 49 fc    	vbroadcastss ymm1,DWORD PTR [rcx-0x4]
  403711:	4c 03 74 24 c0       	add    r14,QWORD PTR [rsp-0x40]
  403716:	c4 62 6d b8 c1       	vfmadd231ps ymm8,ymm2,ymm1
  40371b:	c4 e2 7d 18 4a 20    	vbroadcastss ymm1,DWORD PTR [rdx+0x20]
  403721:	48 8b 14 24          	mov    rdx,QWORD PTR [rsp]
  403725:	c4 e2 6d b8 f9       	vfmadd231ps ymm7,ymm2,ymm1
  40372a:	c4 e2 7d 18 4a 20    	vbroadcastss ymm1,DWORD PTR [rdx+0x20]
  403730:	48 83 c2 24          	add    rdx,0x24
  403734:	c4 e2 7d 98 ca       	vfmadd132ps ymm1,ymm0,ymm2
  403739:	48 83 44 24 f0 24    	add    QWORD PTR [rsp-0x10],0x24
  40373f:	48 83 44 24 f8 24    	add    QWORD PTR [rsp-0x8],0x24
  403745:	48 83 44 24 e8 24    	add    QWORD PTR [rsp-0x18],0x24
  40374b:	48 89 14 24          	mov    QWORD PTR [rsp],rdx
  40374f:	48 39 44 24 c8       	cmp    QWORD PTR [rsp-0x38],rax
  403754:	0f 85 56 f8 ff ff    	jne    402fb0 <s1_o16_v1+0x160>
  40375a:	48 8b 44 24 b8       	mov    rax,QWORD PTR [rsp-0x48]
  40375f:	48 8b 74 24 98       	mov    rsi,QWORD PTR [rsp-0x68]
  403764:	c5 fc 11 18          	vmovups YMMWORD PTR [rax],ymm3
  403768:	c5 fc 11 60 20       	vmovups YMMWORD PTR [rax+0x20],ymm4
  40376d:	c5 fc 11 68 40       	vmovups YMMWORD PTR [rax+0x40],ymm5
  403772:	62 e1 7c 28 11 48 03 	vmovups YMMWORD PTR [rax+0x60],ymm17
  403779:	62 e1 7c 28 11 40 04 	vmovups YMMWORD PTR [rax+0x80],ymm16
  403780:	c5 7c 11 b8 a0 00 00 	vmovups YMMWORD PTR [rax+0xa0],ymm15
  403787:	00 
  403788:	c5 7c 11 b0 c0 00 00 	vmovups YMMWORD PTR [rax+0xc0],ymm14
  40378f:	00 
  403790:	c5 fc 11 b0 e0 00 00 	vmovups YMMWORD PTR [rax+0xe0],ymm6
  403797:	00 
  403798:	c5 7c 11 a8 00 01 00 	vmovups YMMWORD PTR [rax+0x100],ymm13
  40379f:	00 
  4037a0:	c5 7c 11 a0 20 01 00 	vmovups YMMWORD PTR [rax+0x120],ymm12
  4037a7:	00 
  4037a8:	c5 7c 11 98 40 01 00 	vmovups YMMWORD PTR [rax+0x140],ymm11
  4037af:	00 
  4037b0:	c5 7c 11 90 60 01 00 	vmovups YMMWORD PTR [rax+0x160],ymm10
  4037b7:	00 
  4037b8:	c5 7c 11 88 80 01 00 	vmovups YMMWORD PTR [rax+0x180],ymm9
  4037bf:	00 
  4037c0:	c5 7c 11 80 a0 01 00 	vmovups YMMWORD PTR [rax+0x1a0],ymm8
  4037c7:	00 
  4037c8:	c5 fc 11 b8 c0 01 00 	vmovups YMMWORD PTR [rax+0x1c0],ymm7
  4037cf:	00 
  4037d0:	c5 fc 11 88 e0 01 00 	vmovups YMMWORD PTR [rax+0x1e0],ymm1
  4037d7:	00 
  4037d8:	48 05 00 02 00 00    	add    rax,0x200
  4037de:	48 89 44 24 b8       	mov    QWORD PTR [rsp-0x48],rax
  4037e3:	48 01 74 24 b0       	add    QWORD PTR [rsp-0x50],rsi
  4037e8:	48 01 74 24 c8       	add    QWORD PTR [rsp-0x38],rsi
  4037ed:	48 39 44 24 a8       	cmp    QWORD PTR [rsp-0x58],rax
  4037f2:	0f 85 08 f7 ff ff    	jne    402f00 <s1_o16_v1+0xb0>
  4037f8:	c5 f8 77             	vzeroupper 
  4037fb:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  4037ff:	5b                   	pop    rbx
  403800:	41 5c                	pop    r12
  403802:	41 5d                	pop    r13
  403804:	41 5e                	pop    r14
  403806:	41 5f                	pop    r15
  403808:	5d                   	pop    rbp
  403809:	c3                   	ret    
  40380a:	c5 f0 57 c9          	vxorps xmm1,xmm1,xmm1
  40380e:	c5 fc 28 f9          	vmovaps ymm7,ymm1
  403812:	c5 7c 28 c1          	vmovaps ymm8,ymm1
  403816:	c5 7c 28 c9          	vmovaps ymm9,ymm1
  40381a:	c5 7c 28 d1          	vmovaps ymm10,ymm1
  40381e:	c5 7c 28 d9          	vmovaps ymm11,ymm1
  403822:	c5 7c 28 e1          	vmovaps ymm12,ymm1
  403826:	c5 7c 28 e9          	vmovaps ymm13,ymm1
  40382a:	c5 fc 28 f1          	vmovaps ymm6,ymm1
  40382e:	c5 7c 28 f1          	vmovaps ymm14,ymm1
  403832:	c5 7c 28 f9          	vmovaps ymm15,ymm1
  403836:	62 e1 7c 28 28 c1    	vmovaps ymm16,ymm1
  40383c:	62 e1 7c 28 28 c9    	vmovaps ymm17,ymm1
  403842:	c5 fc 28 e9          	vmovaps ymm5,ymm1
  403846:	c5 fc 28 e1          	vmovaps ymm4,ymm1
  40384a:	c5 fc 28 d9          	vmovaps ymm3,ymm1
  40384e:	e9 07 ff ff ff       	jmp    40375a <s1_o16_v1+0x90a>
  403853:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40385a:	00 00 00 00 
  40385e:	66 90                	xchg   ax,ax

0000000000403860 <select_o4_v3>:
  403860:	55                   	push   rbp
  403861:	48 89 e5             	mov    rbp,rsp
  403864:	41 57                	push   r15
  403866:	41 56                	push   r14
  403868:	41 55                	push   r13
  40386a:	41 54                	push   r12
  40386c:	53                   	push   rbx
  40386d:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  403871:	48 83 ec 48          	sub    rsp,0x48
  403875:	48 89 7c 24 a0       	mov    QWORD PTR [rsp-0x60],rdi
  40387a:	89 4c 24 bc          	mov    DWORD PTR [rsp-0x44],ecx
  40387e:	8b 5d 10             	mov    ebx,DWORD PTR [rbp+0x10]
  403881:	45 85 c0             	test   r8d,r8d
  403884:	0f 8e ab 07 00 00    	jle    404035 <select_o4_v3+0x7d5>
  40388a:	89 c8                	mov    eax,ecx
  40388c:	48 98                	cdqe   
  40388e:	49 89 fa             	mov    r10,rdi
  403891:	48 8d 3c c0          	lea    rdi,[rax+rax*8]
  403895:	8d 40 ff             	lea    eax,[rax-0x1]
  403898:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  40389c:	49 89 f5             	mov    r13,rsi
  40389f:	48 8d 74 86 24       	lea    rsi,[rsi+rax*4+0x24]
  4038a4:	41 8d 40 ff          	lea    eax,[r8-0x1]
  4038a8:	c1 e8 02             	shr    eax,0x2
  4038ab:	48 8d 04 40          	lea    rax,[rax+rax*2]
  4038af:	49 89 d4             	mov    r12,rdx
  4038b2:	48 c1 e0 07          	shl    rax,0x7
  4038b6:	48 63 cb             	movsxd rcx,ebx
  4038b9:	49 8d 84 04 80 01 00 	lea    rax,[r12+rax*1+0x180]
  4038c0:	00 
  4038c1:	48 89 44 24 c0       	mov    QWORD PTR [rsp-0x40],rax
  4038c6:	49 63 d1             	movsxd rdx,r9d
  4038c9:	48 8d 04 8d 00 00 00 	lea    rax,[rcx*4+0x0]
  4038d0:	00 
  4038d1:	49 89 ff             	mov    r15,rdi
  4038d4:	4d 8d 74 fd 00       	lea    r14,[r13+rdi*8+0x0]
  4038d9:	48 0f af d0          	imul   rdx,rax
  4038dd:	48 c1 e7 02          	shl    rdi,0x2
  4038e1:	49 8d 0c ca          	lea    rcx,[r10+rcx*8]
  4038e5:	4c 01 d0             	add    rax,r10
  4038e8:	48 89 7c 24 98       	mov    QWORD PTR [rsp-0x68],rdi
  4038ed:	48 89 4c 24 a8       	mov    QWORD PTR [rsp-0x58],rcx
  4038f2:	48 89 44 24 b0       	mov    QWORD PTR [rsp-0x50],rax
  4038f7:	c5 7d 6f 1d a1 e2 00 	vmovdqa ymm11,YMMWORD PTR [rip+0xe2a1]        # 411ba0 <variants+0x480>
  4038fe:	00 
  4038ff:	49 c1 e7 04          	shl    r15,0x4
  403903:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  403908:	8b 44 24 bc          	mov    eax,DWORD PTR [rsp-0x44]
  40390c:	85 c0                	test   eax,eax
  40390e:	0f 8e 52 06 00 00    	jle    403f66 <select_o4_v3+0x706>
  403914:	48 8b 44 24 98       	mov    rax,QWORD PTR [rsp-0x68]
  403919:	c5 c0 57 ff          	vxorps xmm7,xmm7,xmm7
  40391d:	4e 8d 1c 28          	lea    r11,[rax+r13*1]
  403921:	4e 8d 14 30          	lea    r10,[rax+r14*1]
  403925:	48 8b 7c 24 a0       	mov    rdi,QWORD PTR [rsp-0x60]
  40392a:	48 8b 4c 24 b0       	mov    rcx,QWORD PTR [rsp-0x50]
  40392f:	48 8b 44 24 a8       	mov    rax,QWORD PTR [rsp-0x58]
  403934:	4d 89 f1             	mov    r9,r14
  403937:	4d 89 e8             	mov    r8,r13
  40393a:	c5 7c 28 f7          	vmovaps ymm14,ymm7
  40393e:	c5 fc 28 e7          	vmovaps ymm4,ymm7
  403942:	c5 fc 29 7c 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm7
  403948:	c5 fc 28 ef          	vmovaps ymm5,ymm7
  40394c:	c5 fc 28 c7          	vmovaps ymm0,ymm7
  403950:	c5 fc 28 cf          	vmovaps ymm1,ymm7
  403954:	c5 fc 28 f7          	vmovaps ymm6,ymm7
  403958:	c5 fc 29 7c 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm7
  40395e:	c5 fc 28 d7          	vmovaps ymm2,ymm7
  403962:	c5 fc 28 df          	vmovaps ymm3,ymm7
  403966:	c5 7c 28 ff          	vmovaps ymm15,ymm7
  40396a:	e9 3f 04 00 00       	jmp    403dae <select_o4_v3+0x54e>
  40396f:	90                   	nop
  403970:	c5 fc 10 87 a8 00 00 	vmovups ymm0,YMMWORD PTR [rdi+0xa8]
  403977:	00 
  403978:	c5 c4 c6 f8 88       	vshufps ymm7,ymm7,ymm0,0x88
  40397d:	c4 c2 7d 18 40 08    	vbroadcastss ymm0,DWORD PTR [r8+0x8]
  403983:	c4 e2 25 16 ff       	vpermps ymm7,ymm11,ymm7
  403988:	c4 42 7d 18 52 08    	vbroadcastss ymm10,DWORD PTR [r10+0x8]
  40398e:	c4 42 7d 18 69 08    	vbroadcastss ymm13,DWORD PTR [r9+0x8]
  403994:	c4 e2 35 b8 f0       	vfmadd231ps ymm6,ymm9,ymm0
  403999:	c4 e2 3d b8 e0       	vfmadd231ps ymm4,ymm8,ymm0
  40399e:	c4 62 45 b8 f8       	vfmadd231ps ymm15,ymm7,ymm0
  4039a3:	c4 c2 7d 18 43 08    	vbroadcastss ymm0,DWORD PTR [r11+0x8]
  4039a9:	c4 c2 35 b8 cd       	vfmadd231ps ymm1,ymm9,ymm13
  4039ae:	c4 e2 35 b8 d8       	vfmadd231ps ymm3,ymm9,ymm0
  4039b3:	c4 e2 3d b8 d0       	vfmadd231ps ymm2,ymm8,ymm0
  4039b8:	c4 42 3d b8 f5       	vfmadd231ps ymm14,ymm8,ymm13
  4039bd:	c4 e2 45 a8 44 24 28 	vfmadd213ps ymm0,ymm7,YMMWORD PTR [rsp+0x28]
  4039c4:	c4 62 55 98 ef       	vfmadd132ps ymm13,ymm5,ymm7
  4039c9:	c4 e2 2d a8 7c 24 e8 	vfmadd213ps ymm7,ymm10,YMMWORD PTR [rsp-0x18]
  4039d0:	c4 62 2d a8 44 24 08 	vfmadd213ps ymm8,ymm10,YMMWORD PTR [rsp+0x8]
  4039d7:	c4 42 1d 98 ca       	vfmadd132ps ymm9,ymm12,ymm10
  4039dc:	c5 7c 10 51 40       	vmovups ymm10,YMMWORD PTR [rcx+0x40]
  4039e1:	c5 fc 10 29          	vmovups ymm5,YMMWORD PTR [rcx]
  4039e5:	c5 fc 29 7c 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm7
  4039eb:	c5 ac c6 79 60 88    	vshufps ymm7,ymm10,YMMWORD PTR [rcx+0x60],0x88
  4039f1:	c5 7c 10 91 80 00 00 	vmovups ymm10,YMMWORD PTR [rcx+0x80]
  4039f8:	00 
  4039f9:	c4 42 7d 18 60 0c    	vbroadcastss ymm12,DWORD PTR [r8+0xc]
  4039ff:	c4 e2 25 16 ff       	vpermps ymm7,ymm11,ymm7
  403a04:	c5 d4 c6 69 20 88    	vshufps ymm5,ymm5,YMMWORD PTR [rcx+0x20],0x88
  403a0a:	c5 2c c6 91 a0 00 00 	vshufps ymm10,ymm10,YMMWORD PTR [rcx+0xa0],0x88
  403a11:	00 88 
  403a13:	c4 e2 25 16 ed       	vpermps ymm5,ymm11,ymm5
  403a18:	c4 42 25 16 d2       	vpermps ymm10,ymm11,ymm10
  403a1d:	c4 c2 55 b8 f4       	vfmadd231ps ymm6,ymm5,ymm12
  403a22:	c4 c2 45 b8 e4       	vfmadd231ps ymm4,ymm7,ymm12
  403a27:	c4 42 2d b8 fc       	vfmadd231ps ymm15,ymm10,ymm12
  403a2c:	c4 42 7d 18 63 0c    	vbroadcastss ymm12,DWORD PTR [r11+0xc]
  403a32:	c4 c2 2d b8 c4       	vfmadd231ps ymm0,ymm10,ymm12
  403a37:	c4 c2 55 b8 dc       	vfmadd231ps ymm3,ymm5,ymm12
  403a3c:	c4 c2 45 b8 d4       	vfmadd231ps ymm2,ymm7,ymm12
  403a41:	c4 42 7d 18 61 0c    	vbroadcastss ymm12,DWORD PTR [r9+0xc]
  403a47:	c4 c2 55 b8 cc       	vfmadd231ps ymm1,ymm5,ymm12
  403a4c:	c4 42 45 b8 f4       	vfmadd231ps ymm14,ymm7,ymm12
  403a51:	c4 42 15 98 e2       	vfmadd132ps ymm12,ymm13,ymm10
  403a56:	c4 42 7d 18 6a 0c    	vbroadcastss ymm13,DWORD PTR [r10+0xc]
  403a5c:	c4 62 15 a8 54 24 28 	vfmadd213ps ymm10,ymm13,YMMWORD PTR [rsp+0x28]
  403a63:	c4 42 45 b8 c5       	vfmadd231ps ymm8,ymm7,ymm13
  403a68:	c5 fc 10 79 04       	vmovups ymm7,YMMWORD PTR [rcx+0x4]
  403a6d:	c4 42 55 b8 cd       	vfmadd231ps ymm9,ymm5,ymm13
  403a72:	c5 c4 c6 69 24 88    	vshufps ymm5,ymm7,YMMWORD PTR [rcx+0x24],0x88
  403a78:	c5 7c 29 54 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm10
  403a7e:	c5 fc 10 79 44       	vmovups ymm7,YMMWORD PTR [rcx+0x44]
  403a83:	c5 7c 10 a9 84 00 00 	vmovups ymm13,YMMWORD PTR [rcx+0x84]
  403a8a:	00 
  403a8b:	c4 42 7d 18 50 10    	vbroadcastss ymm10,DWORD PTR [r8+0x10]
  403a91:	c4 e2 25 16 ed       	vpermps ymm5,ymm11,ymm5
  403a96:	c5 c4 c6 79 64 88    	vshufps ymm7,ymm7,YMMWORD PTR [rcx+0x64],0x88
  403a9c:	c5 14 c6 a9 a4 00 00 	vshufps ymm13,ymm13,YMMWORD PTR [rcx+0xa4],0x88
  403aa3:	00 88 
  403aa5:	c4 e2 25 16 ff       	vpermps ymm7,ymm11,ymm7
  403aaa:	c4 42 25 16 ed       	vpermps ymm13,ymm11,ymm13
  403aaf:	c4 c2 55 b8 f2       	vfmadd231ps ymm6,ymm5,ymm10
  403ab4:	c4 c2 45 b8 e2       	vfmadd231ps ymm4,ymm7,ymm10
  403ab9:	c4 42 15 b8 fa       	vfmadd231ps ymm15,ymm13,ymm10
  403abe:	c4 42 7d 18 53 10    	vbroadcastss ymm10,DWORD PTR [r11+0x10]
  403ac4:	c4 c2 55 b8 da       	vfmadd231ps ymm3,ymm5,ymm10
  403ac9:	c4 c2 45 b8 d2       	vfmadd231ps ymm2,ymm7,ymm10
  403ace:	c4 42 7d 98 d5       	vfmadd132ps ymm10,ymm0,ymm13
  403ad3:	c4 c2 7d 18 41 10    	vbroadcastss ymm0,DWORD PTR [r9+0x10]
  403ad9:	c4 e2 55 b8 c8       	vfmadd231ps ymm1,ymm5,ymm0
  403ade:	c4 62 45 b8 f0       	vfmadd231ps ymm14,ymm7,ymm0
  403ae3:	c4 62 15 b8 e0       	vfmadd231ps ymm12,ymm13,ymm0
  403ae8:	c4 c2 7d 18 42 10    	vbroadcastss ymm0,DWORD PTR [r10+0x10]
  403aee:	c4 e2 35 98 e8       	vfmadd132ps ymm5,ymm9,ymm0
  403af3:	c4 62 7d a8 6c 24 08 	vfmadd213ps ymm13,ymm0,YMMWORD PTR [rsp+0x8]
  403afa:	c4 e2 3d 98 f8       	vfmadd132ps ymm7,ymm8,ymm0
  403aff:	c5 fc 29 6c 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm5
  403b05:	c5 7c 29 6c 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm13
  403b0b:	c5 fc 10 69 08       	vmovups ymm5,YMMWORD PTR [rcx+0x8]
  403b10:	c5 7c 10 a9 88 00 00 	vmovups ymm13,YMMWORD PTR [rcx+0x88]
  403b17:	00 
  403b18:	c5 54 c6 49 28 88    	vshufps ymm9,ymm5,YMMWORD PTR [rcx+0x28],0x88
  403b1e:	c5 fc 10 69 48       	vmovups ymm5,YMMWORD PTR [rcx+0x48]
  403b23:	c4 42 25 16 c9       	vpermps ymm9,ymm11,ymm9
  403b28:	c5 54 c6 41 68 88    	vshufps ymm8,ymm5,YMMWORD PTR [rcx+0x68],0x88
  403b2e:	c4 42 25 16 c0       	vpermps ymm8,ymm11,ymm8
  403b33:	83 fb 31             	cmp    ebx,0x31
  403b36:	0f 84 14 04 00 00    	je     403f50 <select_o4_v3+0x6f0>
  403b3c:	c5 fc 10 81 a8 00 00 	vmovups ymm0,YMMWORD PTR [rcx+0xa8]
  403b43:	00 
  403b44:	c5 14 c6 e8 88       	vshufps ymm13,ymm13,ymm0,0x88
  403b49:	c4 c2 7d 18 40 14    	vbroadcastss ymm0,DWORD PTR [r8+0x14]
  403b4f:	c4 42 25 16 ed       	vpermps ymm13,ymm11,ymm13
  403b54:	c4 e2 35 b8 f0       	vfmadd231ps ymm6,ymm9,ymm0
  403b59:	c4 e2 3d b8 e0       	vfmadd231ps ymm4,ymm8,ymm0
  403b5e:	c4 62 15 b8 f8       	vfmadd231ps ymm15,ymm13,ymm0
  403b63:	c4 c2 7d 18 43 14    	vbroadcastss ymm0,DWORD PTR [r11+0x14]
  403b69:	c4 c2 7d 18 6a 14    	vbroadcastss ymm5,DWORD PTR [r10+0x14]
  403b6f:	c4 e2 35 b8 d8       	vfmadd231ps ymm3,ymm9,ymm0
  403b74:	c4 e2 3d b8 d0       	vfmadd231ps ymm2,ymm8,ymm0
  403b79:	c4 62 15 b8 d0       	vfmadd231ps ymm10,ymm13,ymm0
  403b7e:	c4 c2 7d 18 41 14    	vbroadcastss ymm0,DWORD PTR [r9+0x14]
  403b84:	c4 62 15 b8 e0       	vfmadd231ps ymm12,ymm13,ymm0
  403b89:	c4 62 55 a8 6c 24 08 	vfmadd213ps ymm13,ymm5,YMMWORD PTR [rsp+0x8]
  403b90:	c4 e2 35 b8 c8       	vfmadd231ps ymm1,ymm9,ymm0
  403b95:	c4 62 3d b8 f0       	vfmadd231ps ymm14,ymm8,ymm0
  403b9a:	c4 62 55 a8 4c 24 28 	vfmadd213ps ymm9,ymm5,YMMWORD PTR [rsp+0x28]
  403ba1:	c4 62 45 98 c5       	vfmadd132ps ymm8,ymm7,ymm5
  403ba6:	c5 fc 10 28          	vmovups ymm5,YMMWORD PTR [rax]
  403baa:	c5 7c 29 6c 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm13
  403bb0:	c5 d4 c6 40 20 88    	vshufps ymm0,ymm5,YMMWORD PTR [rax+0x20],0x88
  403bb6:	c5 fc 10 68 40       	vmovups ymm5,YMMWORD PTR [rax+0x40]
  403bbb:	c4 c2 7d 18 78 18    	vbroadcastss ymm7,DWORD PTR [r8+0x18]
  403bc1:	c5 54 c6 68 60 88    	vshufps ymm13,ymm5,YMMWORD PTR [rax+0x60],0x88
  403bc7:	c5 fc 10 a8 80 00 00 	vmovups ymm5,YMMWORD PTR [rax+0x80]
  403bce:	00 
  403bcf:	c4 e2 25 16 c0       	vpermps ymm0,ymm11,ymm0
  403bd4:	c4 42 25 16 ed       	vpermps ymm13,ymm11,ymm13
  403bd9:	c5 d4 c6 a8 a0 00 00 	vshufps ymm5,ymm5,YMMWORD PTR [rax+0xa0],0x88
  403be0:	00 88 
  403be2:	c4 e2 25 16 ed       	vpermps ymm5,ymm11,ymm5
  403be7:	c4 e2 7d b8 f7       	vfmadd231ps ymm6,ymm0,ymm7
  403bec:	c4 e2 15 b8 e7       	vfmadd231ps ymm4,ymm13,ymm7
  403bf1:	c4 62 55 b8 ff       	vfmadd231ps ymm15,ymm5,ymm7
  403bf6:	c4 c2 7d 18 7b 18    	vbroadcastss ymm7,DWORD PTR [r11+0x18]
  403bfc:	c4 e2 7d b8 df       	vfmadd231ps ymm3,ymm0,ymm7
  403c01:	c4 e2 15 b8 d7       	vfmadd231ps ymm2,ymm13,ymm7
  403c06:	c4 62 55 b8 d7       	vfmadd231ps ymm10,ymm5,ymm7
  403c0b:	c4 c2 7d 18 79 18    	vbroadcastss ymm7,DWORD PTR [r9+0x18]
  403c11:	c4 e2 7d b8 cf       	vfmadd231ps ymm1,ymm0,ymm7
  403c16:	c4 62 15 b8 f7       	vfmadd231ps ymm14,ymm13,ymm7
  403c1b:	c4 e2 1d 98 fd       	vfmadd132ps ymm7,ymm12,ymm5
  403c20:	c4 42 7d 18 62 18    	vbroadcastss ymm12,DWORD PTR [r10+0x18]
  403c26:	c4 e2 1d a8 6c 24 28 	vfmadd213ps ymm5,ymm12,YMMWORD PTR [rsp+0x28]
  403c2d:	c4 42 7d b8 cc       	vfmadd231ps ymm9,ymm0,ymm12
  403c32:	c4 42 15 b8 c4       	vfmadd231ps ymm8,ymm13,ymm12
  403c37:	c5 7c 10 60 04       	vmovups ymm12,YMMWORD PTR [rax+0x4]
  403c3c:	c5 9c c6 40 24 88    	vshufps ymm0,ymm12,YMMWORD PTR [rax+0x24],0x88
  403c42:	c5 7c 10 60 44       	vmovups ymm12,YMMWORD PTR [rax+0x44]
  403c47:	c5 fc 29 6c 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm5
  403c4d:	c5 1c c6 68 64 88    	vshufps ymm13,ymm12,YMMWORD PTR [rax+0x64],0x88
  403c53:	c5 7c 10 a0 84 00 00 	vmovups ymm12,YMMWORD PTR [rax+0x84]
  403c5a:	00 
  403c5b:	c4 e2 25 16 c0       	vpermps ymm0,ymm11,ymm0
  403c60:	c5 9c c6 a8 a4 00 00 	vshufps ymm5,ymm12,YMMWORD PTR [rax+0xa4],0x88
  403c67:	00 88 
  403c69:	c4 42 7d 18 60 1c    	vbroadcastss ymm12,DWORD PTR [r8+0x1c]
  403c6f:	c4 42 25 16 ed       	vpermps ymm13,ymm11,ymm13
  403c74:	c4 e2 25 16 ed       	vpermps ymm5,ymm11,ymm5
  403c79:	c4 c2 7d b8 f4       	vfmadd231ps ymm6,ymm0,ymm12
  403c7e:	c4 c2 15 b8 e4       	vfmadd231ps ymm4,ymm13,ymm12
  403c83:	c4 42 55 b8 fc       	vfmadd231ps ymm15,ymm5,ymm12
  403c88:	c4 42 7d 18 63 1c    	vbroadcastss ymm12,DWORD PTR [r11+0x1c]
  403c8e:	c4 c2 7d b8 dc       	vfmadd231ps ymm3,ymm0,ymm12
  403c93:	c4 c2 15 b8 d4       	vfmadd231ps ymm2,ymm13,ymm12
  403c98:	c4 42 55 b8 d4       	vfmadd231ps ymm10,ymm5,ymm12
  403c9d:	c4 42 7d 18 61 1c    	vbroadcastss ymm12,DWORD PTR [r9+0x1c]
  403ca3:	c4 c2 7d b8 cc       	vfmadd231ps ymm1,ymm0,ymm12
  403ca8:	c4 42 15 b8 f4       	vfmadd231ps ymm14,ymm13,ymm12
  403cad:	c4 62 45 98 e5       	vfmadd132ps ymm12,ymm7,ymm5
  403cb2:	c4 c2 7d 18 7a 1c    	vbroadcastss ymm7,DWORD PTR [r10+0x1c]
  403cb8:	c4 e2 35 98 c7       	vfmadd132ps ymm0,ymm9,ymm7
  403cbd:	c4 62 3d 98 ef       	vfmadd132ps ymm13,ymm8,ymm7
  403cc2:	c4 e2 45 a8 6c 24 08 	vfmadd213ps ymm5,ymm7,YMMWORD PTR [rsp+0x8]
  403cc9:	c5 fc 29 44 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm0
  403ccf:	c5 7c 29 6c 24 e8    	vmovaps YMMWORD PTR [rsp-0x18],ymm13
  403cd5:	c5 fc 29 6c 24 c8    	vmovaps YMMWORD PTR [rsp-0x38],ymm5
  403cdb:	c5 fc 10 68 08       	vmovups ymm5,YMMWORD PTR [rax+0x8]
  403ce0:	c5 fc 10 b8 88 00 00 	vmovups ymm7,YMMWORD PTR [rax+0x88]
  403ce7:	00 
  403ce8:	c5 54 c6 48 28 88    	vshufps ymm9,ymm5,YMMWORD PTR [rax+0x28],0x88
  403cee:	c5 fc 10 68 48       	vmovups ymm5,YMMWORD PTR [rax+0x48]
  403cf3:	c4 42 25 16 c9       	vpermps ymm9,ymm11,ymm9
  403cf8:	c5 54 c6 40 68 88    	vshufps ymm8,ymm5,YMMWORD PTR [rax+0x68],0x88
  403cfe:	c4 42 25 16 c0       	vpermps ymm8,ymm11,ymm8
  403d03:	83 fb 31             	cmp    ebx,0x31
  403d06:	0f 84 24 02 00 00    	je     403f30 <select_o4_v3+0x6d0>
  403d0c:	c5 fc 10 80 a8 00 00 	vmovups ymm0,YMMWORD PTR [rax+0xa8]
  403d13:	00 
  403d14:	c4 42 7d 18 6b 20    	vbroadcastss ymm13,DWORD PTR [r11+0x20]
  403d1a:	c5 c4 c6 f8 88       	vshufps ymm7,ymm7,ymm0,0x88
  403d1f:	c4 e2 25 16 ff       	vpermps ymm7,ymm11,ymm7
  403d24:	c4 c2 35 b8 dd       	vfmadd231ps ymm3,ymm9,ymm13
  403d29:	c4 c2 3d b8 d5       	vfmadd231ps ymm2,ymm8,ymm13
  403d2e:	c4 62 2d 98 ef       	vfmadd132ps ymm13,ymm10,ymm7
  403d33:	c4 c2 7d 18 40 20    	vbroadcastss ymm0,DWORD PTR [r8+0x20]
  403d39:	49 83 c0 24          	add    r8,0x24
  403d3d:	c4 e2 35 b8 f0       	vfmadd231ps ymm6,ymm9,ymm0
  403d42:	c4 62 45 b8 f8       	vfmadd231ps ymm15,ymm7,ymm0
  403d47:	c5 7c 29 6c 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm13
  403d4d:	c4 c2 7d 18 69 20    	vbroadcastss ymm5,DWORD PTR [r9+0x20]
  403d53:	c4 e2 3d b8 e0       	vfmadd231ps ymm4,ymm8,ymm0
  403d58:	c5 7c 29 f0          	vmovaps ymm0,ymm14
  403d5c:	c4 e2 35 b8 cd       	vfmadd231ps ymm1,ymm9,ymm5
  403d61:	c4 e2 3d b8 c5       	vfmadd231ps ymm0,ymm8,ymm5
  403d66:	c4 e2 1d 98 ef       	vfmadd132ps ymm5,ymm12,ymm7
  403d6b:	c4 42 7d 18 62 20    	vbroadcastss ymm12,DWORD PTR [r10+0x20]
  403d71:	c5 7c 28 74 24 e8    	vmovaps ymm14,YMMWORD PTR [rsp-0x18]
  403d77:	c4 62 1d a8 4c 24 28 	vfmadd213ps ymm9,ymm12,YMMWORD PTR [rsp+0x28]
  403d7e:	c4 42 3d b8 f4       	vfmadd231ps ymm14,ymm8,ymm12
  403d83:	c4 e2 1d a8 7c 24 c8 	vfmadd213ps ymm7,ymm12,YMMWORD PTR [rsp-0x38]
  403d8a:	48 01 d7             	add    rdi,rdx
  403d8d:	49 83 c3 24          	add    r11,0x24
  403d91:	c5 7c 29 4c 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm9
  403d97:	49 83 c1 24          	add    r9,0x24
  403d9b:	49 83 c2 24          	add    r10,0x24
  403d9f:	48 01 d0             	add    rax,rdx
  403da2:	48 01 d1             	add    rcx,rdx
  403da5:	4c 39 c6             	cmp    rsi,r8
  403da8:	0f 84 f2 01 00 00    	je     403fa0 <select_o4_v3+0x740>
  403dae:	c5 7c 10 07          	vmovups ymm8,YMMWORD PTR [rdi]
  403db2:	c5 7c 10 97 80 00 00 	vmovups ymm10,YMMWORD PTR [rdi+0x80]
  403db9:	00 
  403dba:	c5 3c c6 4f 20 88    	vshufps ymm9,ymm8,YMMWORD PTR [rdi+0x20],0x88
  403dc0:	c5 7c 10 47 40       	vmovups ymm8,YMMWORD PTR [rdi+0x40]
  403dc5:	c4 42 7d 18 20       	vbroadcastss ymm12,DWORD PTR [r8]
  403dca:	c4 42 25 16 c9       	vpermps ymm9,ymm11,ymm9
  403dcf:	c5 3c c6 47 60 88    	vshufps ymm8,ymm8,YMMWORD PTR [rdi+0x60],0x88
  403dd5:	c5 2c c6 97 a0 00 00 	vshufps ymm10,ymm10,YMMWORD PTR [rdi+0xa0],0x88
  403ddc:	00 88 
  403dde:	c4 42 25 16 c0       	vpermps ymm8,ymm11,ymm8
  403de3:	c4 42 25 16 d2       	vpermps ymm10,ymm11,ymm10
  403de8:	c4 c2 35 b8 f4       	vfmadd231ps ymm6,ymm9,ymm12
  403ded:	c4 c2 3d b8 e4       	vfmadd231ps ymm4,ymm8,ymm12
  403df2:	c4 42 2d b8 fc       	vfmadd231ps ymm15,ymm10,ymm12
  403df7:	c4 42 7d 18 21       	vbroadcastss ymm12,DWORD PTR [r9]
  403dfc:	c4 42 7d 18 2b       	vbroadcastss ymm13,DWORD PTR [r11]
  403e01:	c4 c2 35 b8 cc       	vfmadd231ps ymm1,ymm9,ymm12
  403e06:	c4 c2 3d b8 c4       	vfmadd231ps ymm0,ymm8,ymm12
  403e0b:	c4 c2 2d b8 ec       	vfmadd231ps ymm5,ymm10,ymm12
  403e10:	c4 42 7d 18 22       	vbroadcastss ymm12,DWORD PTR [r10]
  403e15:	c4 c2 35 b8 dd       	vfmadd231ps ymm3,ymm9,ymm13
  403e1a:	c4 c2 3d b8 d5       	vfmadd231ps ymm2,ymm8,ymm13
  403e1f:	c4 62 2d a8 6c 24 08 	vfmadd213ps ymm13,ymm10,YMMWORD PTR [rsp+0x8]
  403e26:	c4 42 45 98 d4       	vfmadd132ps ymm10,ymm7,ymm12
  403e2b:	c5 fc 10 7f 04       	vmovups ymm7,YMMWORD PTR [rdi+0x4]
  403e30:	c4 62 1d a8 4c 24 28 	vfmadd213ps ymm9,ymm12,YMMWORD PTR [rsp+0x28]
  403e37:	c4 42 0d 98 c4       	vfmadd132ps ymm8,ymm14,ymm12
  403e3c:	c5 44 c6 67 24 88    	vshufps ymm12,ymm7,YMMWORD PTR [rdi+0x24],0x88
  403e42:	c5 fc 10 7f 44       	vmovups ymm7,YMMWORD PTR [rdi+0x44]
  403e47:	c5 7c 29 54 24 e8    	vmovaps YMMWORD PTR [rsp-0x18],ymm10
  403e4d:	c5 44 c6 57 64 88    	vshufps ymm10,ymm7,YMMWORD PTR [rdi+0x64],0x88
  403e53:	c5 fc 10 bf 84 00 00 	vmovups ymm7,YMMWORD PTR [rdi+0x84]
  403e5a:	00 
  403e5b:	c4 42 7d 18 70 04    	vbroadcastss ymm14,DWORD PTR [r8+0x4]
  403e61:	c4 42 25 16 e4       	vpermps ymm12,ymm11,ymm12
  403e66:	c4 42 25 16 d2       	vpermps ymm10,ymm11,ymm10
  403e6b:	c5 c4 c6 bf a4 00 00 	vshufps ymm7,ymm7,YMMWORD PTR [rdi+0xa4],0x88
  403e72:	00 88 
  403e74:	c4 e2 25 16 ff       	vpermps ymm7,ymm11,ymm7
  403e79:	c4 c2 1d b8 f6       	vfmadd231ps ymm6,ymm12,ymm14
  403e7e:	c4 42 45 b8 fe       	vfmadd231ps ymm15,ymm7,ymm14
  403e83:	c4 c2 2d b8 e6       	vfmadd231ps ymm4,ymm10,ymm14
  403e88:	c4 42 7d 18 73 04    	vbroadcastss ymm14,DWORD PTR [r11+0x4]
  403e8e:	c4 c2 1d b8 de       	vfmadd231ps ymm3,ymm12,ymm14
  403e93:	c4 c2 2d b8 d6       	vfmadd231ps ymm2,ymm10,ymm14
  403e98:	c4 62 15 98 f7       	vfmadd132ps ymm14,ymm13,ymm7
  403e9d:	c5 7c 29 74 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm14
  403ea3:	c4 42 7d 18 69 04    	vbroadcastss ymm13,DWORD PTR [r9+0x4]
  403ea9:	c4 c2 2d b8 c5       	vfmadd231ps ymm0,ymm10,ymm13
  403eae:	c4 c2 45 b8 ed       	vfmadd231ps ymm5,ymm7,ymm13
  403eb3:	c4 c2 1d b8 cd       	vfmadd231ps ymm1,ymm12,ymm13
  403eb8:	c5 7c 28 f0          	vmovaps ymm14,ymm0
  403ebc:	c4 c2 7d 18 42 04    	vbroadcastss ymm0,DWORD PTR [r10+0x4]
  403ec2:	c4 e2 7d a8 7c 24 e8 	vfmadd213ps ymm7,ymm0,YMMWORD PTR [rsp-0x18]
  403ec9:	c4 62 35 98 e0       	vfmadd132ps ymm12,ymm9,ymm0
  403ece:	c4 41 7c 28 ca       	vmovaps ymm9,ymm10
  403ed3:	c4 62 3d 98 c8       	vfmadd132ps ymm9,ymm8,ymm0
  403ed8:	c5 fc 10 47 08       	vmovups ymm0,YMMWORD PTR [rdi+0x8]
  403edd:	c5 fc 29 7c 24 e8    	vmovaps YMMWORD PTR [rsp-0x18],ymm7
  403ee3:	c5 fc 10 7f 48       	vmovups ymm7,YMMWORD PTR [rdi+0x48]
  403ee8:	c5 7c 29 4c 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm9
  403eee:	c5 44 c6 47 68 88    	vshufps ymm8,ymm7,YMMWORD PTR [rdi+0x68],0x88
  403ef4:	c5 7c c6 4f 28 88    	vshufps ymm9,ymm0,YMMWORD PTR [rdi+0x28],0x88
  403efa:	c4 42 25 16 c0       	vpermps ymm8,ymm11,ymm8
  403eff:	c4 42 25 16 c9       	vpermps ymm9,ymm11,ymm9
  403f04:	c5 fc 10 bf 88 00 00 	vmovups ymm7,YMMWORD PTR [rdi+0x88]
  403f0b:	00 
  403f0c:	83 fb 31             	cmp    ebx,0x31
  403f0f:	0f 85 5b fa ff ff    	jne    403970 <select_o4_v3+0x110>
  403f15:	c5 fd 6f 05 a3 dc 00 	vmovdqa ymm0,YMMWORD PTR [rip+0xdca3]        # 411bc0 <variants+0x4a0>
  403f1c:	00 
  403f1d:	c4 e2 7d 2c 87 a8 00 	vmaskmovps ymm0,ymm0,YMMWORD PTR [rdi+0xa8]
  403f24:	00 00 
  403f26:	e9 4d fa ff ff       	jmp    403978 <select_o4_v3+0x118>
  403f2b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  403f30:	c5 fd 6f 2d 88 dc 00 	vmovdqa ymm5,YMMWORD PTR [rip+0xdc88]        # 411bc0 <variants+0x4a0>
  403f37:	00 
  403f38:	c4 e2 55 2c 80 a8 00 	vmaskmovps ymm0,ymm5,YMMWORD PTR [rax+0xa8]
  403f3f:	00 00 
  403f41:	e9 ce fd ff ff       	jmp    403d14 <select_o4_v3+0x4b4>
  403f46:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  403f4d:	00 00 00 
  403f50:	c5 fd 6f 2d 68 dc 00 	vmovdqa ymm5,YMMWORD PTR [rip+0xdc68]        # 411bc0 <variants+0x4a0>
  403f57:	00 
  403f58:	c4 e2 55 2c 81 a8 00 	vmaskmovps ymm0,ymm5,YMMWORD PTR [rcx+0xa8]
  403f5f:	00 00 
  403f61:	e9 de fb ff ff       	jmp    403b44 <select_o4_v3+0x2e4>
  403f66:	c5 c0 57 ff          	vxorps xmm7,xmm7,xmm7
  403f6a:	c5 fc 28 e7          	vmovaps ymm4,ymm7
  403f6e:	c5 7c 28 f7          	vmovaps ymm14,ymm7
  403f72:	c5 fc 28 f7          	vmovaps ymm6,ymm7
  403f76:	c5 fc 29 7c 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm7
  403f7c:	c5 fc 28 ef          	vmovaps ymm5,ymm7
  403f80:	c5 fc 28 c7          	vmovaps ymm0,ymm7
  403f84:	c5 fc 28 cf          	vmovaps ymm1,ymm7
  403f88:	c5 fc 28 d7          	vmovaps ymm2,ymm7
  403f8c:	c5 fc 29 7c 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm7
  403f92:	c5 fc 28 df          	vmovaps ymm3,ymm7
  403f96:	c5 7c 28 ff          	vmovaps ymm15,ymm7
  403f9a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  403fa0:	c4 c1 7c 11 94 24 80 	vmovups YMMWORD PTR [r12+0x80],ymm2
  403fa7:	00 00 00 
  403faa:	c4 c1 7c 11 8c 24 c0 	vmovups YMMWORD PTR [r12+0xc0],ymm1
  403fb1:	00 00 00 
  403fb4:	c5 fc 28 54 24 08    	vmovaps ymm2,YMMWORD PTR [rsp+0x8]
  403fba:	c5 fc 28 4c 24 28    	vmovaps ymm1,YMMWORD PTR [rsp+0x28]
  403fc0:	c4 c1 7c 11 34 24    	vmovups YMMWORD PTR [r12],ymm6
  403fc6:	c4 c1 7c 11 64 24 20 	vmovups YMMWORD PTR [r12+0x20],ymm4
  403fcd:	c4 41 7c 11 7c 24 40 	vmovups YMMWORD PTR [r12+0x40],ymm15
  403fd4:	c4 c1 7c 11 5c 24 60 	vmovups YMMWORD PTR [r12+0x60],ymm3
  403fdb:	c4 c1 7c 11 94 24 a0 	vmovups YMMWORD PTR [r12+0xa0],ymm2
  403fe2:	00 00 00 
  403fe5:	c4 c1 7c 11 84 24 e0 	vmovups YMMWORD PTR [r12+0xe0],ymm0
  403fec:	00 00 00 
  403fef:	c4 c1 7c 11 ac 24 00 	vmovups YMMWORD PTR [r12+0x100],ymm5
  403ff6:	01 00 00 
  403ff9:	c4 c1 7c 11 8c 24 20 	vmovups YMMWORD PTR [r12+0x120],ymm1
  404000:	01 00 00 
  404003:	c4 41 7c 11 b4 24 40 	vmovups YMMWORD PTR [r12+0x140],ymm14
  40400a:	01 00 00 
  40400d:	c4 c1 7c 11 bc 24 60 	vmovups YMMWORD PTR [r12+0x160],ymm7
  404014:	01 00 00 
  404017:	49 81 c4 80 01 00 00 	add    r12,0x180
  40401e:	4c 01 fe             	add    rsi,r15
  404021:	4d 01 fd             	add    r13,r15
  404024:	4d 01 fe             	add    r14,r15
  404027:	4c 39 64 24 c0       	cmp    QWORD PTR [rsp-0x40],r12
  40402c:	0f 85 d6 f8 ff ff    	jne    403908 <select_o4_v3+0xa8>
  404032:	c5 f8 77             	vzeroupper 
  404035:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  404039:	5b                   	pop    rbx
  40403a:	41 5c                	pop    r12
  40403c:	41 5d                	pop    r13
  40403e:	41 5e                	pop    r14
  404040:	41 5f                	pop    r15
  404042:	5d                   	pop    rbp
  404043:	c3                   	ret    
  404044:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40404b:	00 00 00 00 
  40404f:	90                   	nop

0000000000404050 <swizzle_o4_v3>:
  404050:	55                   	push   rbp
  404051:	48 89 e5             	mov    rbp,rsp
  404054:	41 57                	push   r15
  404056:	41 56                	push   r14
  404058:	41 55                	push   r13
  40405a:	41 54                	push   r12
  40405c:	53                   	push   rbx
  40405d:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  404061:	48 83 ec 28          	sub    rsp,0x28
  404065:	48 89 7c 24 a0       	mov    QWORD PTR [rsp-0x60],rdi
  40406a:	89 4c 24 bc          	mov    DWORD PTR [rsp-0x44],ecx
  40406e:	8b 5d 10             	mov    ebx,DWORD PTR [rbp+0x10]
  404071:	45 85 c0             	test   r8d,r8d
  404074:	0f 8e f7 06 00 00    	jle    404771 <swizzle_o4_v3+0x721>
  40407a:	89 c8                	mov    eax,ecx
  40407c:	48 98                	cdqe   
  40407e:	49 89 fa             	mov    r10,rdi
  404081:	48 8d 3c c0          	lea    rdi,[rax+rax*8]
  404085:	8d 40 ff             	lea    eax,[rax-0x1]
  404088:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  40408c:	49 89 f5             	mov    r13,rsi
  40408f:	48 8d 74 86 24       	lea    rsi,[rsi+rax*4+0x24]
  404094:	41 8d 40 ff          	lea    eax,[r8-0x1]
  404098:	c1 e8 02             	shr    eax,0x2
  40409b:	48 8d 04 40          	lea    rax,[rax+rax*2]
  40409f:	49 89 d4             	mov    r12,rdx
  4040a2:	48 c1 e0 07          	shl    rax,0x7
  4040a6:	48 63 cb             	movsxd rcx,ebx
  4040a9:	49 8d 84 04 80 01 00 	lea    rax,[r12+rax*1+0x180]
  4040b0:	00 
  4040b1:	48 89 44 24 c0       	mov    QWORD PTR [rsp-0x40],rax
  4040b6:	49 63 d1             	movsxd rdx,r9d
  4040b9:	48 8d 04 8d 00 00 00 	lea    rax,[rcx*4+0x0]
  4040c0:	00 
  4040c1:	49 89 ff             	mov    r15,rdi
  4040c4:	4d 8d 74 fd 00       	lea    r14,[r13+rdi*8+0x0]
  4040c9:	48 0f af d0          	imul   rdx,rax
  4040cd:	48 c1 e7 02          	shl    rdi,0x2
  4040d1:	49 8d 0c ca          	lea    rcx,[r10+rcx*8]
  4040d5:	4c 01 d0             	add    rax,r10
  4040d8:	48 89 7c 24 98       	mov    QWORD PTR [rsp-0x68],rdi
  4040dd:	48 89 4c 24 a8       	mov    QWORD PTR [rsp-0x58],rcx
  4040e2:	48 89 44 24 b0       	mov    QWORD PTR [rsp-0x50],rax
  4040e7:	49 c1 e7 04          	shl    r15,0x4
  4040eb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  4040f0:	8b 44 24 bc          	mov    eax,DWORD PTR [rsp-0x44]
  4040f4:	85 c0                	test   eax,eax
  4040f6:	0f 8e 84 06 00 00    	jle    404780 <swizzle_o4_v3+0x730>
  4040fc:	48 8b 44 24 98       	mov    rax,QWORD PTR [rsp-0x68]
  404101:	c4 41 38 57 c0       	vxorps xmm8,xmm8,xmm8
  404106:	4e 8d 1c 28          	lea    r11,[rax+r13*1]
  40410a:	4e 8d 14 30          	lea    r10,[rax+r14*1]
  40410e:	48 8b 7c 24 a0       	mov    rdi,QWORD PTR [rsp-0x60]
  404113:	48 8b 4c 24 b0       	mov    rcx,QWORD PTR [rsp-0x50]
  404118:	48 8b 44 24 a8       	mov    rax,QWORD PTR [rsp-0x58]
  40411d:	4d 89 f1             	mov    r9,r14
  404120:	4d 89 e8             	mov    r8,r13
  404123:	c4 41 7c 28 c8       	vmovaps ymm9,ymm8
  404128:	c5 7c 29 c1          	vmovaps ymm1,ymm8
  40412c:	c5 7c 29 44 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm8
  404132:	c5 7c 29 c2          	vmovaps ymm2,ymm8
  404136:	c4 41 7c 28 d8       	vmovaps ymm11,ymm8
  40413b:	c5 7c 29 c0          	vmovaps ymm0,ymm8
  40413f:	c4 41 7c 28 f8       	vmovaps ymm15,ymm8
  404144:	c5 7c 29 c3          	vmovaps ymm3,ymm8
  404148:	c4 41 7c 28 e8       	vmovaps ymm13,ymm8
  40414d:	c5 7c 29 c4          	vmovaps ymm4,ymm8
  404151:	c5 7c 29 c5          	vmovaps ymm5,ymm8
  404155:	e9 b0 03 00 00       	jmp    40450a <swizzle_o4_v3+0x4ba>
  40415a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  404160:	c5 fc 10 b7 a8 00 00 	vmovups ymm6,YMMWORD PTR [rdi+0xa8]
  404167:	00 
  404168:	c5 3c c6 c6 88       	vshufps ymm8,ymm8,ymm6,0x88
  40416d:	c4 c2 7d 18 73 08    	vbroadcastss ymm6,DWORD PTR [r11+0x8]
  404173:	c4 42 7d 18 60 08    	vbroadcastss ymm12,DWORD PTR [r8+0x8]
  404179:	c4 62 3d b8 f6       	vfmadd231ps ymm14,ymm8,ymm6
  40417e:	c4 e2 2d b8 de       	vfmadd231ps ymm3,ymm10,ymm6
  404183:	c4 e2 35 b8 d6       	vfmadd231ps ymm2,ymm9,ymm6
  404188:	c4 c2 7d 18 71 08    	vbroadcastss ymm6,DWORD PTR [r9+0x8]
  40418e:	c4 42 3d b8 fc       	vfmadd231ps ymm15,ymm8,ymm12
  404193:	c4 c2 2d b8 cc       	vfmadd231ps ymm1,ymm10,ymm12
  404198:	c4 c2 35 b8 c4       	vfmadd231ps ymm0,ymm9,ymm12
  40419d:	c4 e2 2d b8 ee       	vfmadd231ps ymm5,ymm10,ymm6
  4041a2:	c4 e2 35 b8 e6       	vfmadd231ps ymm4,ymm9,ymm6
  4041a7:	c4 62 3d b8 ee       	vfmadd231ps ymm13,ymm8,ymm6
  4041ac:	c5 7c 10 a1 80 00 00 	vmovups ymm12,YMMWORD PTR [rcx+0x80]
  4041b3:	00 
  4041b4:	c4 c2 7d 18 72 08    	vbroadcastss ymm6,DWORD PTR [r10+0x8]
  4041ba:	c4 62 25 98 d6       	vfmadd132ps ymm10,ymm11,ymm6
  4041bf:	c4 62 45 98 ce       	vfmadd132ps ymm9,ymm7,ymm6
  4041c4:	c5 1c c6 99 a0 00 00 	vshufps ymm11,ymm12,YMMWORD PTR [rcx+0xa0],0x88
  4041cb:	00 88 
  4041cd:	c4 62 4d a8 44 24 08 	vfmadd213ps ymm8,ymm6,YMMWORD PTR [rsp+0x8]
  4041d4:	c4 42 7d 18 60 0c    	vbroadcastss ymm12,DWORD PTR [r8+0xc]
  4041da:	c5 fc 10 39          	vmovups ymm7,YMMWORD PTR [rcx]
  4041de:	c5 fc 10 71 40       	vmovups ymm6,YMMWORD PTR [rcx+0x40]
  4041e3:	c5 c4 c6 79 20 88    	vshufps ymm7,ymm7,YMMWORD PTR [rcx+0x20],0x88
  4041e9:	c5 cc c6 71 60 88    	vshufps ymm6,ymm6,YMMWORD PTR [rcx+0x60],0x88
  4041ef:	c4 c2 45 b8 cc       	vfmadd231ps ymm1,ymm7,ymm12
  4041f4:	c4 c2 4d b8 c4       	vfmadd231ps ymm0,ymm6,ymm12
  4041f9:	c4 42 05 98 e3       	vfmadd132ps ymm12,ymm15,ymm11
  4041fe:	c4 42 7d 18 7b 0c    	vbroadcastss ymm15,DWORD PTR [r11+0xc]
  404204:	c4 c2 45 b8 df       	vfmadd231ps ymm3,ymm7,ymm15
  404209:	c4 c2 4d b8 d7       	vfmadd231ps ymm2,ymm6,ymm15
  40420e:	c4 42 0d 98 fb       	vfmadd132ps ymm15,ymm14,ymm11
  404213:	c4 42 7d 18 71 0c    	vbroadcastss ymm14,DWORD PTR [r9+0xc]
  404219:	c4 c2 45 b8 ee       	vfmadd231ps ymm5,ymm7,ymm14
  40421e:	c4 c2 4d b8 e6       	vfmadd231ps ymm4,ymm6,ymm14
  404223:	c4 42 25 b8 ee       	vfmadd231ps ymm13,ymm11,ymm14
  404228:	c4 42 7d 18 72 0c    	vbroadcastss ymm14,DWORD PTR [r10+0xc]
  40422e:	c4 c2 2d 98 fe       	vfmadd132ps ymm7,ymm10,ymm14
  404233:	c4 c2 35 98 f6       	vfmadd132ps ymm6,ymm9,ymm14
  404238:	c4 42 3d 98 f3       	vfmadd132ps ymm14,ymm8,ymm11
  40423d:	c5 7c 10 81 84 00 00 	vmovups ymm8,YMMWORD PTR [rcx+0x84]
  404244:	00 
  404245:	c5 7c 10 49 04       	vmovups ymm9,YMMWORD PTR [rcx+0x4]
  40424a:	c5 3c c6 99 a4 00 00 	vshufps ymm11,ymm8,YMMWORD PTR [rcx+0xa4],0x88
  404251:	00 88 
  404253:	c5 7c 10 51 44       	vmovups ymm10,YMMWORD PTR [rcx+0x44]
  404258:	c4 42 7d 18 40 10    	vbroadcastss ymm8,DWORD PTR [r8+0x10]
  40425e:	c5 34 c6 49 24 88    	vshufps ymm9,ymm9,YMMWORD PTR [rcx+0x24],0x88
  404264:	c5 2c c6 51 64 88    	vshufps ymm10,ymm10,YMMWORD PTR [rcx+0x64],0x88
  40426a:	c4 c2 35 b8 c8       	vfmadd231ps ymm1,ymm9,ymm8
  40426f:	c4 c2 2d b8 c0       	vfmadd231ps ymm0,ymm10,ymm8
  404274:	c4 42 25 b8 e0       	vfmadd231ps ymm12,ymm11,ymm8
  404279:	c4 42 7d 18 43 10    	vbroadcastss ymm8,DWORD PTR [r11+0x10]
  40427f:	c4 c2 35 b8 d8       	vfmadd231ps ymm3,ymm9,ymm8
  404284:	c4 c2 2d b8 d0       	vfmadd231ps ymm2,ymm10,ymm8
  404289:	c4 42 25 b8 f8       	vfmadd231ps ymm15,ymm11,ymm8
  40428e:	c4 42 7d 18 41 10    	vbroadcastss ymm8,DWORD PTR [r9+0x10]
  404294:	c4 c2 35 b8 e8       	vfmadd231ps ymm5,ymm9,ymm8
  404299:	c4 c2 2d b8 e0       	vfmadd231ps ymm4,ymm10,ymm8
  40429e:	c4 42 25 b8 e8       	vfmadd231ps ymm13,ymm11,ymm8
  4042a3:	c4 42 7d 18 42 10    	vbroadcastss ymm8,DWORD PTR [r10+0x10]
  4042a9:	c4 42 0d 98 d8       	vfmadd132ps ymm11,ymm14,ymm8
  4042ae:	c4 42 45 98 c8       	vfmadd132ps ymm9,ymm7,ymm8
  4042b3:	c4 42 4d 98 d0       	vfmadd132ps ymm10,ymm6,ymm8
  4042b8:	c5 fc 10 79 08       	vmovups ymm7,YMMWORD PTR [rcx+0x8]
  4042bd:	c5 fc 10 71 48       	vmovups ymm6,YMMWORD PTR [rcx+0x48]
  4042c2:	c5 7c 29 5c 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm11
  4042c8:	c5 c4 c6 79 28 88    	vshufps ymm7,ymm7,YMMWORD PTR [rcx+0x28],0x88
  4042ce:	c5 cc c6 71 68 88    	vshufps ymm6,ymm6,YMMWORD PTR [rcx+0x68],0x88
  4042d4:	c5 7c 10 99 88 00 00 	vmovups ymm11,YMMWORD PTR [rcx+0x88]
  4042db:	00 
  4042dc:	83 fb 31             	cmp    ebx,0x31
  4042df:	0f 84 7b 03 00 00    	je     404660 <swizzle_o4_v3+0x610>
  4042e5:	c5 7c 10 81 a8 00 00 	vmovups ymm8,YMMWORD PTR [rcx+0xa8]
  4042ec:	00 
  4042ed:	c4 42 7d 18 73 14    	vbroadcastss ymm14,DWORD PTR [r11+0x14]
  4042f3:	c4 41 24 c6 d8 88    	vshufps ymm11,ymm11,ymm8,0x88
  4042f9:	c4 42 7d 18 40 14    	vbroadcastss ymm8,DWORD PTR [r8+0x14]
  4042ff:	c4 42 25 b8 fe       	vfmadd231ps ymm15,ymm11,ymm14
  404304:	c4 c2 45 b8 de       	vfmadd231ps ymm3,ymm7,ymm14
  404309:	c4 c2 4d b8 d6       	vfmadd231ps ymm2,ymm6,ymm14
  40430e:	c4 42 7d 18 71 14    	vbroadcastss ymm14,DWORD PTR [r9+0x14]
  404314:	c4 c2 45 b8 c8       	vfmadd231ps ymm1,ymm7,ymm8
  404319:	c4 c2 4d b8 c0       	vfmadd231ps ymm0,ymm6,ymm8
  40431e:	c4 42 1d 98 c3       	vfmadd132ps ymm8,ymm12,ymm11
  404323:	c4 c2 45 b8 ee       	vfmadd231ps ymm5,ymm7,ymm14
  404328:	c4 c2 4d b8 e6       	vfmadd231ps ymm4,ymm6,ymm14
  40432d:	c4 42 25 b8 ee       	vfmadd231ps ymm13,ymm11,ymm14
  404332:	c5 7c 10 a0 80 00 00 	vmovups ymm12,YMMWORD PTR [rax+0x80]
  404339:	00 
  40433a:	c4 42 7d 18 72 14    	vbroadcastss ymm14,DWORD PTR [r10+0x14]
  404340:	c4 42 4d b8 d6       	vfmadd231ps ymm10,ymm6,ymm14
  404345:	c4 c2 35 98 fe       	vfmadd132ps ymm7,ymm9,ymm14
  40434a:	c5 fc 10 30          	vmovups ymm6,YMMWORD PTR [rax]
  40434e:	c4 62 25 a8 74 24 08 	vfmadd213ps ymm14,ymm11,YMMWORD PTR [rsp+0x8]
  404355:	c5 7c 10 48 40       	vmovups ymm9,YMMWORD PTR [rax+0x40]
  40435a:	c5 1c c6 98 a0 00 00 	vshufps ymm11,ymm12,YMMWORD PTR [rax+0xa0],0x88
  404361:	00 88 
  404363:	c4 42 7d 18 60 18    	vbroadcastss ymm12,DWORD PTR [r8+0x18]
  404369:	c5 cc c6 70 20 88    	vshufps ymm6,ymm6,YMMWORD PTR [rax+0x20],0x88
  40436f:	c5 34 c6 48 60 88    	vshufps ymm9,ymm9,YMMWORD PTR [rax+0x60],0x88
  404375:	c4 c2 4d b8 cc       	vfmadd231ps ymm1,ymm6,ymm12
  40437a:	c4 c2 35 b8 c4       	vfmadd231ps ymm0,ymm9,ymm12
  40437f:	c4 42 3d 98 e3       	vfmadd132ps ymm12,ymm8,ymm11
  404384:	c4 42 7d 18 43 18    	vbroadcastss ymm8,DWORD PTR [r11+0x18]
  40438a:	c4 c2 4d b8 d8       	vfmadd231ps ymm3,ymm6,ymm8
  40438f:	c4 c2 35 b8 d0       	vfmadd231ps ymm2,ymm9,ymm8
  404394:	c4 42 05 98 c3       	vfmadd132ps ymm8,ymm15,ymm11
  404399:	c4 42 7d 18 79 18    	vbroadcastss ymm15,DWORD PTR [r9+0x18]
  40439f:	c4 c2 4d b8 ef       	vfmadd231ps ymm5,ymm6,ymm15
  4043a4:	c4 c2 35 b8 e7       	vfmadd231ps ymm4,ymm9,ymm15
  4043a9:	c4 42 25 b8 ef       	vfmadd231ps ymm13,ymm11,ymm15
  4043ae:	c4 42 7d 18 7a 18    	vbroadcastss ymm15,DWORD PTR [r10+0x18]
  4043b4:	c4 42 2d 98 cf       	vfmadd132ps ymm9,ymm10,ymm15
  4043b9:	c4 c2 4d b8 ff       	vfmadd231ps ymm7,ymm6,ymm15
  4043be:	c5 7c 10 50 44       	vmovups ymm10,YMMWORD PTR [rax+0x44]
  4043c3:	c4 42 0d 98 fb       	vfmadd132ps ymm15,ymm14,ymm11
  4043c8:	c5 fc 10 70 04       	vmovups ymm6,YMMWORD PTR [rax+0x4]
  4043cd:	c4 42 7d 18 58 1c    	vbroadcastss ymm11,DWORD PTR [r8+0x1c]
  4043d3:	c5 7c 10 b0 84 00 00 	vmovups ymm14,YMMWORD PTR [rax+0x84]
  4043da:	00 
  4043db:	c5 cc c6 70 24 88    	vshufps ymm6,ymm6,YMMWORD PTR [rax+0x24],0x88
  4043e1:	c5 2c c6 50 64 88    	vshufps ymm10,ymm10,YMMWORD PTR [rax+0x64],0x88
  4043e7:	c5 0c c6 b0 a4 00 00 	vshufps ymm14,ymm14,YMMWORD PTR [rax+0xa4],0x88
  4043ee:	00 88 
  4043f0:	c4 c2 4d b8 cb       	vfmadd231ps ymm1,ymm6,ymm11
  4043f5:	c4 c2 2d b8 c3       	vfmadd231ps ymm0,ymm10,ymm11
  4043fa:	c4 42 0d b8 e3       	vfmadd231ps ymm12,ymm14,ymm11
  4043ff:	c4 42 7d 18 5b 1c    	vbroadcastss ymm11,DWORD PTR [r11+0x1c]
  404405:	c4 c2 4d b8 db       	vfmadd231ps ymm3,ymm6,ymm11
  40440a:	c4 c2 2d b8 d3       	vfmadd231ps ymm2,ymm10,ymm11
  40440f:	c4 42 3d 98 de       	vfmadd132ps ymm11,ymm8,ymm14
  404414:	c5 7c 29 5c 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm11
  40441a:	c4 42 7d 18 59 1c    	vbroadcastss ymm11,DWORD PTR [r9+0x1c]
  404420:	c4 42 7d 18 42 1c    	vbroadcastss ymm8,DWORD PTR [r10+0x1c]
  404426:	c4 c2 2d b8 e3       	vfmadd231ps ymm4,ymm10,ymm11
  40442b:	c4 42 35 98 d0       	vfmadd132ps ymm10,ymm9,ymm8
  404430:	c4 c2 4d b8 eb       	vfmadd231ps ymm5,ymm6,ymm11
  404435:	c4 42 15 98 de       	vfmadd132ps ymm11,ymm13,ymm14
  40443a:	c4 42 05 98 f0       	vfmadd132ps ymm14,ymm15,ymm8
  40443f:	c4 c2 4d b8 f8       	vfmadd231ps ymm7,ymm6,ymm8
  404444:	c5 fc 10 70 08       	vmovups ymm6,YMMWORD PTR [rax+0x8]
  404449:	c5 7c 29 54 24 e8    	vmovaps YMMWORD PTR [rsp-0x18],ymm10
  40444f:	c5 4c c6 50 28 88    	vshufps ymm10,ymm6,YMMWORD PTR [rax+0x28],0x88
  404455:	c5 fc 10 70 48       	vmovups ymm6,YMMWORD PTR [rax+0x48]
  40445a:	c5 7c 29 74 24 c8    	vmovaps YMMWORD PTR [rsp-0x38],ymm14
  404460:	c5 4c c6 48 68 88    	vshufps ymm9,ymm6,YMMWORD PTR [rax+0x68],0x88
  404466:	c5 7c 10 80 88 00 00 	vmovups ymm8,YMMWORD PTR [rax+0x88]
  40446d:	00 
  40446e:	83 fb 31             	cmp    ebx,0x31
  404471:	0f 84 c9 01 00 00    	je     404640 <swizzle_o4_v3+0x5f0>
  404477:	c5 fc 10 b0 a8 00 00 	vmovups ymm6,YMMWORD PTR [rax+0xa8]
  40447e:	00 
  40447f:	c5 3c c6 c6 88       	vshufps ymm8,ymm8,ymm6,0x88
  404484:	c4 c2 7d 18 71 20    	vbroadcastss ymm6,DWORD PTR [r9+0x20]
  40448a:	c4 42 7d 18 68 20    	vbroadcastss ymm13,DWORD PTR [r8+0x20]
  404490:	c4 42 7d 18 73 20    	vbroadcastss ymm14,DWORD PTR [r11+0x20]
  404496:	c4 e2 2d b8 ee       	vfmadd231ps ymm5,ymm10,ymm6
  40449b:	c4 e2 35 b8 e6       	vfmadd231ps ymm4,ymm9,ymm6
  4044a0:	c4 62 3d b8 de       	vfmadd231ps ymm11,ymm8,ymm6
  4044a5:	c4 c2 7d 18 72 20    	vbroadcastss ymm6,DWORD PTR [r10+0x20]
  4044ab:	c4 c2 2d b8 cd       	vfmadd231ps ymm1,ymm10,ymm13
  4044b0:	c4 c2 2d b8 de       	vfmadd231ps ymm3,ymm10,ymm14
  4044b5:	c4 62 45 98 d6       	vfmadd132ps ymm10,ymm7,ymm6
  4044ba:	c5 7c 28 7c 24 08    	vmovaps ymm15,YMMWORD PTR [rsp+0x8]
  4044c0:	49 83 c0 24          	add    r8,0x24
  4044c4:	c4 c2 35 b8 c5       	vfmadd231ps ymm0,ymm9,ymm13
  4044c9:	c4 c2 35 b8 d6       	vfmadd231ps ymm2,ymm9,ymm14
  4044ce:	c4 42 1d 98 e8       	vfmadd132ps ymm13,ymm12,ymm8
  4044d3:	c4 42 3d b8 fe       	vfmadd231ps ymm15,ymm8,ymm14
  4044d8:	c5 7c 29 54 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm10
  4044de:	c4 62 4d a8 4c 24 e8 	vfmadd213ps ymm9,ymm6,YMMWORD PTR [rsp-0x18]
  4044e5:	c4 62 4d a8 44 24 c8 	vfmadd213ps ymm8,ymm6,YMMWORD PTR [rsp-0x38]
  4044ec:	48 01 d7             	add    rdi,rdx
  4044ef:	49 83 c3 24          	add    r11,0x24
  4044f3:	49 83 c1 24          	add    r9,0x24
  4044f7:	49 83 c2 24          	add    r10,0x24
  4044fb:	48 01 d0             	add    rax,rdx
  4044fe:	48 01 d1             	add    rcx,rdx
  404501:	4c 39 c6             	cmp    rsi,r8
  404504:	0f 84 76 01 00 00    	je     404680 <swizzle_o4_v3+0x630>
  40450a:	c5 fc 10 3f          	vmovups ymm7,YMMWORD PTR [rdi]
  40450e:	c4 42 7d 18 20       	vbroadcastss ymm12,DWORD PTR [r8]
  404513:	c5 44 c6 57 20 88    	vshufps ymm10,ymm7,YMMWORD PTR [rdi+0x20],0x88
  404519:	c5 fc 10 b7 80 00 00 	vmovups ymm6,YMMWORD PTR [rdi+0x80]
  404520:	00 
  404521:	c5 fc 10 7f 40       	vmovups ymm7,YMMWORD PTR [rdi+0x40]
  404526:	c5 cc c6 b7 a0 00 00 	vshufps ymm6,ymm6,YMMWORD PTR [rdi+0xa0],0x88
  40452d:	00 88 
  40452f:	c5 c4 c6 7f 60 88    	vshufps ymm7,ymm7,YMMWORD PTR [rdi+0x60],0x88
  404535:	c4 c2 2d b8 cc       	vfmadd231ps ymm1,ymm10,ymm12
  40453a:	c4 c2 45 b8 c4       	vfmadd231ps ymm0,ymm7,ymm12
  40453f:	c4 62 15 98 e6       	vfmadd132ps ymm12,ymm13,ymm6
  404544:	c4 42 7d 18 29       	vbroadcastss ymm13,DWORD PTR [r9]
  404549:	c4 42 7d 18 33       	vbroadcastss ymm14,DWORD PTR [r11]
  40454e:	c4 c2 2d b8 ed       	vfmadd231ps ymm5,ymm10,ymm13
  404553:	c4 c2 45 b8 e5       	vfmadd231ps ymm4,ymm7,ymm13
  404558:	c4 62 25 98 ee       	vfmadd132ps ymm13,ymm11,ymm6
  40455d:	c4 42 7d 18 1a       	vbroadcastss ymm11,DWORD PTR [r10]
  404562:	c4 c2 45 b8 d6       	vfmadd231ps ymm2,ymm7,ymm14
  404567:	c4 42 45 b8 cb       	vfmadd231ps ymm9,ymm7,ymm11
  40456c:	c5 fc 10 7f 04       	vmovups ymm7,YMMWORD PTR [rdi+0x4]
  404571:	c4 c2 2d b8 de       	vfmadd231ps ymm3,ymm10,ymm14
  404576:	c4 62 05 98 f6       	vfmadd132ps ymm14,ymm15,ymm6
  40457b:	c4 62 25 a8 54 24 08 	vfmadd213ps ymm10,ymm11,YMMWORD PTR [rsp+0x8]
  404582:	c4 42 4d b8 c3       	vfmadd231ps ymm8,ymm6,ymm11
  404587:	c4 42 7d 18 78 04    	vbroadcastss ymm15,DWORD PTR [r8+0x4]
  40458d:	c5 44 c6 5f 24 88    	vshufps ymm11,ymm7,YMMWORD PTR [rdi+0x24],0x88
  404593:	c5 fc 10 b7 84 00 00 	vmovups ymm6,YMMWORD PTR [rdi+0x84]
  40459a:	00 
  40459b:	c5 fc 10 7f 44       	vmovups ymm7,YMMWORD PTR [rdi+0x44]
  4045a0:	c5 cc c6 b7 a4 00 00 	vshufps ymm6,ymm6,YMMWORD PTR [rdi+0xa4],0x88
  4045a7:	00 88 
  4045a9:	c5 c4 c6 7f 64 88    	vshufps ymm7,ymm7,YMMWORD PTR [rdi+0x64],0x88
  4045af:	c4 c2 25 b8 cf       	vfmadd231ps ymm1,ymm11,ymm15
  4045b4:	c4 c2 45 b8 c7       	vfmadd231ps ymm0,ymm7,ymm15
  4045b9:	c4 62 1d 98 fe       	vfmadd132ps ymm15,ymm12,ymm6
  4045be:	c4 42 7d 18 63 04    	vbroadcastss ymm12,DWORD PTR [r11+0x4]
  4045c4:	c4 c2 25 b8 dc       	vfmadd231ps ymm3,ymm11,ymm12
  4045c9:	c4 c2 45 b8 d4       	vfmadd231ps ymm2,ymm7,ymm12
  4045ce:	c4 42 4d b8 f4       	vfmadd231ps ymm14,ymm6,ymm12
  4045d3:	c4 42 7d 18 61 04    	vbroadcastss ymm12,DWORD PTR [r9+0x4]
  4045d9:	c4 c2 25 b8 ec       	vfmadd231ps ymm5,ymm11,ymm12
  4045de:	c4 c2 45 b8 e4       	vfmadd231ps ymm4,ymm7,ymm12
  4045e3:	c4 42 4d b8 ec       	vfmadd231ps ymm13,ymm6,ymm12
  4045e8:	c4 42 7d 18 62 04    	vbroadcastss ymm12,DWORD PTR [r10+0x4]
  4045ee:	c4 c2 3d 98 f4       	vfmadd132ps ymm6,ymm8,ymm12
  4045f3:	c4 42 2d 98 dc       	vfmadd132ps ymm11,ymm10,ymm12
  4045f8:	c4 c2 35 98 fc       	vfmadd132ps ymm7,ymm9,ymm12
  4045fd:	c5 7c 10 87 88 00 00 	vmovups ymm8,YMMWORD PTR [rdi+0x88]
  404604:	00 
  404605:	c5 fc 29 74 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm6
  40460b:	c5 fc 10 77 08       	vmovups ymm6,YMMWORD PTR [rdi+0x8]
  404610:	c5 4c c6 57 28 88    	vshufps ymm10,ymm6,YMMWORD PTR [rdi+0x28],0x88
  404616:	c5 fc 10 77 48       	vmovups ymm6,YMMWORD PTR [rdi+0x48]
  40461b:	c5 4c c6 4f 68 88    	vshufps ymm9,ymm6,YMMWORD PTR [rdi+0x68],0x88
  404621:	83 fb 31             	cmp    ebx,0x31
  404624:	0f 85 36 fb ff ff    	jne    404160 <swizzle_o4_v3+0x110>
  40462a:	c5 fd 6f 35 8e d5 00 	vmovdqa ymm6,YMMWORD PTR [rip+0xd58e]        # 411bc0 <variants+0x4a0>
  404631:	00 
  404632:	c4 e2 4d 2c b7 a8 00 	vmaskmovps ymm6,ymm6,YMMWORD PTR [rdi+0xa8]
  404639:	00 00 
  40463b:	e9 28 fb ff ff       	jmp    404168 <swizzle_o4_v3+0x118>
  404640:	c5 fd 6f 35 78 d5 00 	vmovdqa ymm6,YMMWORD PTR [rip+0xd578]        # 411bc0 <variants+0x4a0>
  404647:	00 
  404648:	c4 e2 4d 2c b0 a8 00 	vmaskmovps ymm6,ymm6,YMMWORD PTR [rax+0xa8]
  40464f:	00 00 
  404651:	e9 29 fe ff ff       	jmp    40447f <swizzle_o4_v3+0x42f>
  404656:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  40465d:	00 00 00 
  404660:	c5 7d 6f 35 58 d5 00 	vmovdqa ymm14,YMMWORD PTR [rip+0xd558]        # 411bc0 <variants+0x4a0>
  404667:	00 
  404668:	c4 62 0d 2c 81 a8 00 	vmaskmovps ymm8,ymm14,YMMWORD PTR [rcx+0xa8]
  40466f:	00 00 
  404671:	e9 77 fc ff ff       	jmp    4042ed <swizzle_o4_v3+0x29d>
  404676:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  40467d:	00 00 00 
  404680:	c5 fc 28 f1          	vmovaps ymm6,ymm1
  404684:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  404688:	c5 fc 28 cd          	vmovaps ymm1,ymm5
  40468c:	c5 fc 28 c4          	vmovaps ymm0,ymm4
  404690:	c4 41 7c 28 e3       	vmovaps ymm12,ymm11
  404695:	c5 fc 28 e7          	vmovaps ymm4,ymm7
  404699:	c5 fc 28 ee          	vmovaps ymm5,ymm6
  40469d:	c5 fd 6f 3d fb d4 00 	vmovdqa ymm7,YMMWORD PTR [rip+0xd4fb]        # 411ba0 <variants+0x480>
  4046a4:	00 
  4046a5:	49 81 c4 80 01 00 00 	add    r12,0x180
  4046ac:	c4 e2 45 16 ed       	vpermps ymm5,ymm7,ymm5
  4046b1:	c4 c1 7c 11 ac 24 80 	vmovups YMMWORD PTR [r12-0x180],ymm5
  4046b8:	fe ff ff 
  4046bb:	c4 e2 45 16 e4       	vpermps ymm4,ymm7,ymm4
  4046c0:	c5 fd 6f ef          	vmovdqa ymm5,ymm7
  4046c4:	c4 42 45 16 ed       	vpermps ymm13,ymm7,ymm13
  4046c9:	c4 e2 45 16 db       	vpermps ymm3,ymm7,ymm3
  4046ce:	c4 e2 45 16 d2       	vpermps ymm2,ymm7,ymm2
  4046d3:	c4 42 45 16 ff       	vpermps ymm15,ymm7,ymm15
  4046d8:	c4 e2 45 16 c9       	vpermps ymm1,ymm7,ymm1
  4046dd:	c4 e2 45 16 c0       	vpermps ymm0,ymm7,ymm0
  4046e2:	c4 42 45 16 e4       	vpermps ymm12,ymm7,ymm12
  4046e7:	c4 e2 45 16 7c 24 08 	vpermps ymm7,ymm7,YMMWORD PTR [rsp+0x8]
  4046ee:	c4 42 55 16 c9       	vpermps ymm9,ymm5,ymm9
  4046f3:	c4 42 55 16 c0       	vpermps ymm8,ymm5,ymm8
  4046f8:	c4 c1 7c 11 a4 24 a0 	vmovups YMMWORD PTR [r12-0x160],ymm4
  4046ff:	fe ff ff 
  404702:	c4 41 7c 11 ac 24 c0 	vmovups YMMWORD PTR [r12-0x140],ymm13
  404709:	fe ff ff 
  40470c:	c4 c1 7c 11 9c 24 e0 	vmovups YMMWORD PTR [r12-0x120],ymm3
  404713:	fe ff ff 
  404716:	c4 c1 7c 11 94 24 00 	vmovups YMMWORD PTR [r12-0x100],ymm2
  40471d:	ff ff ff 
  404720:	c4 41 7c 11 bc 24 20 	vmovups YMMWORD PTR [r12-0xe0],ymm15
  404727:	ff ff ff 
  40472a:	c4 c1 7c 11 8c 24 40 	vmovups YMMWORD PTR [r12-0xc0],ymm1
  404731:	ff ff ff 
  404734:	c4 c1 7c 11 84 24 60 	vmovups YMMWORD PTR [r12-0xa0],ymm0
  40473b:	ff ff ff 
  40473e:	c4 41 7c 11 64 24 80 	vmovups YMMWORD PTR [r12-0x80],ymm12
  404745:	c4 c1 7c 11 7c 24 a0 	vmovups YMMWORD PTR [r12-0x60],ymm7
  40474c:	c4 41 7c 11 4c 24 c0 	vmovups YMMWORD PTR [r12-0x40],ymm9
  404753:	c4 41 7c 11 44 24 e0 	vmovups YMMWORD PTR [r12-0x20],ymm8
  40475a:	4c 01 fe             	add    rsi,r15
  40475d:	4d 01 fd             	add    r13,r15
  404760:	4d 01 fe             	add    r14,r15
  404763:	4c 39 64 24 c0       	cmp    QWORD PTR [rsp-0x40],r12
  404768:	0f 85 82 f9 ff ff    	jne    4040f0 <swizzle_o4_v3+0xa0>
  40476e:	c5 f8 77             	vzeroupper 
  404771:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  404775:	5b                   	pop    rbx
  404776:	41 5c                	pop    r12
  404778:	41 5d                	pop    r13
  40477a:	41 5e                	pop    r14
  40477c:	41 5f                	pop    r15
  40477e:	5d                   	pop    rbp
  40477f:	c3                   	ret    
  404780:	c4 41 38 57 c0       	vxorps xmm8,xmm8,xmm8
  404785:	c4 41 7c 28 c8       	vmovaps ymm9,ymm8
  40478a:	c5 7c 29 c3          	vmovaps ymm3,ymm8
  40478e:	c5 7c 29 44 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm8
  404794:	c5 7c 29 c4          	vmovaps ymm4,ymm8
  404798:	c4 41 7c 28 e0       	vmovaps ymm12,ymm8
  40479d:	c5 7c 29 c0          	vmovaps ymm0,ymm8
  4047a1:	c5 7c 29 c1          	vmovaps ymm1,ymm8
  4047a5:	c4 41 7c 28 f8       	vmovaps ymm15,ymm8
  4047aa:	c5 7c 29 c2          	vmovaps ymm2,ymm8
  4047ae:	c4 41 7c 28 e8       	vmovaps ymm13,ymm8
  4047b3:	c5 7c 29 c5          	vmovaps ymm5,ymm8
  4047b7:	e9 e1 fe ff ff       	jmp    40469d <swizzle_o4_v3+0x64d>
  4047bc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

00000000004047c0 <swizzle_o8_v3>:
  4047c0:	55                   	push   rbp
  4047c1:	48 89 e5             	mov    rbp,rsp
  4047c4:	41 57                	push   r15
  4047c6:	41 56                	push   r14
  4047c8:	41 55                	push   r13
  4047ca:	41 54                	push   r12
  4047cc:	53                   	push   rbx
  4047cd:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  4047d1:	48 83 ec 08          	sub    rsp,0x8
  4047d5:	48 89 7c 24 90       	mov    QWORD PTR [rsp-0x70],rdi
  4047da:	89 4c 24 b4          	mov    DWORD PTR [rsp-0x4c],ecx
  4047de:	44 8b 7d 10          	mov    r15d,DWORD PTR [rbp+0x10]
  4047e2:	45 85 c0             	test   r8d,r8d
  4047e5:	0f 8e 96 0c 00 00    	jle    405481 <swizzle_o8_v3+0xcc1>
  4047eb:	89 cb                	mov    ebx,ecx
  4047ed:	48 63 c3             	movsxd rax,ebx
  4047f0:	49 89 d5             	mov    r13,rdx
  4047f3:	48 8d 14 c0          	lea    rdx,[rax+rax*8]
  4047f7:	49 89 d6             	mov    r14,rdx
  4047fa:	49 c1 e6 05          	shl    r14,0x5
  4047fe:	48 6b c0 6c          	imul   rax,rax,0x6c
  404802:	4c 89 74 24 a8       	mov    QWORD PTR [rsp-0x58],r14
  404807:	49 89 f6             	mov    r14,rsi
  40480a:	48 89 74 24 d0       	mov    QWORD PTR [rsp-0x30],rsi
  40480f:	8d 73 ff             	lea    esi,[rbx-0x1]
  404812:	4c 89 f3             	mov    rbx,r14
  404815:	48 01 c3             	add    rbx,rax
  404818:	48 01 d8             	add    rax,rbx
  40481b:	48 89 44 24 e0       	mov    QWORD PTR [rsp-0x20],rax
  404820:	41 8d 40 ff          	lea    eax,[r8-0x1]
  404824:	c1 e8 03             	shr    eax,0x3
  404827:	48 8d 04 40          	lea    rax,[rax+rax*2]
  40482b:	48 c1 e0 08          	shl    rax,0x8
  40482f:	49 63 cf             	movsxd rcx,r15d
  404832:	49 8d 84 05 00 03 00 	lea    rax,[r13+rax*1+0x300]
  404839:	00 
  40483a:	48 8d 34 f6          	lea    rsi,[rsi+rsi*8]
  40483e:	49 8d 74 b6 24       	lea    rsi,[r14+rsi*4+0x24]
  404843:	48 89 5c 24 d8       	mov    QWORD PTR [rsp-0x28],rbx
  404848:	48 89 44 24 b8       	mov    QWORD PTR [rsp-0x48],rax
  40484d:	48 8d 1c 95 00 00 00 	lea    rbx,[rdx*4+0x0]
  404854:	00 
  404855:	48 8d 04 8d 00 00 00 	lea    rax,[rcx*4+0x0]
  40485c:	00 
  40485d:	4d 63 f1             	movsxd r14,r9d
  404860:	4c 0f af f0          	imul   r14,rax
  404864:	48 89 5c 24 88       	mov    QWORD PTR [rsp-0x78],rbx
  404869:	48 01 f8             	add    rax,rdi
  40486c:	48 8d 1c cf          	lea    rbx,[rdi+rcx*8]
  404870:	48 89 74 24 c8       	mov    QWORD PTR [rsp-0x38],rsi
  404875:	48 89 5c 24 98       	mov    QWORD PTR [rsp-0x68],rbx
  40487a:	48 89 44 24 a0       	mov    QWORD PTR [rsp-0x60],rax
  40487f:	62 f1 fd 28 6f 35 17 	vmovdqa64 ymm6,YMMWORD PTR [rip+0xd317]        # 411ba0 <variants+0x480>
  404886:	d3 00 00 
  404889:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  404890:	8b 44 24 b4          	mov    eax,DWORD PTR [rsp-0x4c]
  404894:	85 c0                	test   eax,eax
  404896:	0f 8e f4 0b 00 00    	jle    405490 <swizzle_o8_v3+0xcd0>
  40489c:	48 8b 44 24 88       	mov    rax,QWORD PTR [rsp-0x78]
  4048a1:	48 8b 74 24 d0       	mov    rsi,QWORD PTR [rsp-0x30]
  4048a6:	4c 8b 4c 24 d8       	mov    r9,QWORD PTR [rsp-0x28]
  4048ab:	49 89 c0             	mov    r8,rax
  4048ae:	48 89 c7             	mov    rdi,rax
  4048b1:	4c 8b 54 24 e0       	mov    r10,QWORD PTR [rsp-0x20]
  4048b6:	49 01 f0             	add    r8,rsi
  4048b9:	4c 01 cf             	add    rdi,r9
  4048bc:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  4048c0:	4d 8d 24 00          	lea    r12,[r8+rax*1]
  4048c4:	48 8d 1c 07          	lea    rbx,[rdi+rax*1]
  4048c8:	4c 01 d0             	add    rax,r10
  4048cb:	49 89 c3             	mov    r11,rax
  4048ce:	4c 89 6c 24 c0       	mov    QWORD PTR [rsp-0x40],r13
  4048d3:	48 8b 4c 24 90       	mov    rcx,QWORD PTR [rsp-0x70]
  4048d8:	48 8b 54 24 a0       	mov    rdx,QWORD PTR [rsp-0x60]
  4048dd:	48 8b 44 24 98       	mov    rax,QWORD PTR [rsp-0x68]
  4048e2:	c5 fc 28 c8          	vmovaps ymm1,ymm0
  4048e6:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  4048ea:	62 61 7c 28 28 c8    	vmovaps ymm25,ymm0
  4048f0:	62 e1 7c 28 28 e0    	vmovaps ymm20,ymm0
  4048f6:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  4048fa:	62 61 7c 28 28 d8    	vmovaps ymm27,ymm0
  404900:	62 e1 7c 28 28 d0    	vmovaps ymm18,ymm0
  404906:	62 e1 7c 28 28 c8    	vmovaps ymm17,ymm0
  40490c:	62 61 7c 28 28 d0    	vmovaps ymm26,ymm0
  404912:	62 e1 7c 28 28 c0    	vmovaps ymm16,ymm0
  404918:	c5 7c 28 f8          	vmovaps ymm15,ymm0
  40491c:	62 61 7c 28 28 c0    	vmovaps ymm24,ymm0
  404922:	c5 7c 28 f0          	vmovaps ymm14,ymm0
  404926:	c5 7c 28 e8          	vmovaps ymm13,ymm0
  40492a:	62 e1 7c 28 28 f8    	vmovaps ymm23,ymm0
  404930:	c5 7c 28 e0          	vmovaps ymm12,ymm0
  404934:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  404938:	62 e1 7c 28 28 f0    	vmovaps ymm22,ymm0
  40493e:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  404942:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  404946:	62 e1 7c 28 28 e8    	vmovaps ymm21,ymm0
  40494c:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  404950:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  404954:	4c 8b 6c 24 c8       	mov    r13,QWORD PTR [rsp-0x38]
  404959:	e9 15 07 00 00       	jmp    405073 <swizzle_o8_v3+0x8b3>
  40495e:	66 90                	xchg   ax,ax
  404960:	62 e1 7c 28 10 99 a8 	vmovups ymm19,YMMWORD PTR [rcx+0xa8]
  404967:	00 00 00 
  40496a:	62 21 04 20 c6 fb 88 	vshufps ymm31,ymm31,ymm19,0x88
  404971:	62 e2 7d 28 18 5e 02 	vbroadcastss ymm19,DWORD PTR [rsi+0x8]
  404978:	62 42 7d 28 18 73 02 	vbroadcastss ymm30,DWORD PTR [r11+0x8]
  40497f:	62 b2 75 28 b8 eb    	vfmadd231ps ymm5,ymm1,ymm19
  404985:	62 b2 7d 28 b8 e3    	vfmadd231ps ymm4,ymm0,ymm19
  40498b:	62 a2 05 20 b8 eb    	vfmadd231ps ymm21,ymm31,ymm19
  404991:	62 c2 7d 28 18 58 02 	vbroadcastss ymm19,DWORD PTR [r8+0x8]
  404998:	62 61 7c 28 28 e9    	vmovaps ymm29,ymm1
  40499e:	62 32 75 28 b8 cb    	vfmadd231ps ymm9,ymm1,ymm19
  4049a4:	62 32 7d 28 b8 d3    	vfmadd231ps ymm10,ymm0,ymm19
  4049aa:	62 a2 05 20 b8 f3    	vfmadd231ps ymm22,ymm31,ymm19
  4049b0:	62 c2 7d 28 18 5c 24 	vbroadcastss ymm19,DWORD PTR [r12+0x8]
  4049b7:	02 
  4049b8:	62 62 0d 20 a8 ac 24 	vfmadd213ps ymm29,ymm30,YMMWORD PTR [rsp-0x18]
  4049bf:	e8 ff ff ff 
  4049c3:	62 32 75 28 b8 db    	vfmadd231ps ymm11,ymm1,ymm19
  4049c9:	62 32 7d 28 b8 e3    	vfmadd231ps ymm12,ymm0,ymm19
  4049cf:	62 a2 05 20 b8 fb    	vfmadd231ps ymm23,ymm31,ymm19
  4049d5:	62 c2 7d 28 18 59 02 	vbroadcastss ymm19,DWORD PTR [r9+0x8]
  4049dc:	62 12 7d 28 b8 c6    	vfmadd231ps ymm8,ymm0,ymm30
  4049e2:	62 32 75 28 b8 eb    	vfmadd231ps ymm13,ymm1,ymm19
  4049e8:	62 32 7d 28 b8 f3    	vfmadd231ps ymm14,ymm0,ymm19
  4049ee:	62 22 05 20 b8 c3    	vfmadd231ps ymm24,ymm31,ymm19
  4049f4:	62 e2 7d 28 18 5f 02 	vbroadcastss ymm19,DWORD PTR [rdi+0x8]
  4049fb:	62 02 1d 20 98 f7    	vfmadd132ps ymm30,ymm28,ymm31
  404a01:	62 32 75 28 b8 fb    	vfmadd231ps ymm15,ymm1,ymm19
  404a07:	62 a2 7d 28 b8 c3    	vfmadd231ps ymm16,ymm0,ymm19
  404a0d:	62 22 05 20 b8 d3    	vfmadd231ps ymm26,ymm31,ymm19
  404a13:	62 e2 7d 28 18 5b 02 	vbroadcastss ymm19,DWORD PTR [rbx+0x8]
  404a1a:	62 61 7c 28 10 22    	vmovups ymm28,YMMWORD PTR [rdx]
  404a20:	62 a2 75 28 b8 cb    	vfmadd231ps ymm17,ymm1,ymm19
  404a26:	62 a2 7d 28 b8 d3    	vfmadd231ps ymm18,ymm0,ymm19
  404a2c:	62 22 05 20 b8 db    	vfmadd231ps ymm27,ymm31,ymm19
  404a32:	62 c2 7d 28 18 5a 02 	vbroadcastss ymm19,DWORD PTR [r10+0x8]
  404a39:	62 e1 7c 28 10 a2 04 	vmovups ymm20,YMMWORD PTR [rdx+0x4]
  404a40:	00 00 00 
  404a43:	62 b2 75 28 b8 fb    	vfmadd231ps ymm7,ymm1,ymm19
  404a49:	62 b2 7d 28 b8 db    	vfmadd231ps ymm3,ymm0,ymm19
  404a4f:	62 f1 1c 20 c6 4a 01 	vshufps ymm1,ymm28,YMMWORD PTR [rdx+0x20],0x88
  404a56:	88 
  404a57:	62 22 05 20 b8 cb    	vfmadd231ps ymm25,ymm31,ymm19
  404a5d:	62 61 7c 28 10 62 02 	vmovups ymm28,YMMWORD PTR [rdx+0x40]
  404a64:	62 e2 7d 28 18 5e 03 	vbroadcastss ymm19,DWORD PTR [rsi+0xc]
  404a6b:	62 61 7c 28 10 7a 04 	vmovups ymm31,YMMWORD PTR [rdx+0x80]
  404a72:	62 f1 1c 20 c6 42 03 	vshufps ymm0,ymm28,YMMWORD PTR [rdx+0x60],0x88
  404a79:	88 
  404a7a:	62 f1 04 20 c6 52 05 	vshufps ymm2,ymm31,YMMWORD PTR [rdx+0xa0],0x88
  404a81:	88 
  404a82:	62 b2 75 28 b8 eb    	vfmadd231ps ymm5,ymm1,ymm19
  404a88:	62 b2 7d 28 b8 e3    	vfmadd231ps ymm4,ymm0,ymm19
  404a8e:	62 a2 6d 28 b8 eb    	vfmadd231ps ymm21,ymm2,ymm19
  404a94:	62 c2 7d 28 18 58 03 	vbroadcastss ymm19,DWORD PTR [r8+0xc]
  404a9b:	62 42 7d 28 18 7b 03 	vbroadcastss ymm31,DWORD PTR [r11+0xc]
  404aa2:	62 32 75 28 b8 cb    	vfmadd231ps ymm9,ymm1,ymm19
  404aa8:	62 32 7d 28 b8 d3    	vfmadd231ps ymm10,ymm0,ymm19
  404aae:	62 a2 6d 28 b8 f3    	vfmadd231ps ymm22,ymm2,ymm19
  404ab4:	62 c2 7d 28 18 5c 24 	vbroadcastss ymm19,DWORD PTR [r12+0xc]
  404abb:	03 
  404abc:	62 02 75 28 b8 ef    	vfmadd231ps ymm29,ymm1,ymm31
  404ac2:	62 32 75 28 b8 db    	vfmadd231ps ymm11,ymm1,ymm19
  404ac8:	62 32 7d 28 b8 e3    	vfmadd231ps ymm12,ymm0,ymm19
  404ace:	62 a2 6d 28 b8 fb    	vfmadd231ps ymm23,ymm2,ymm19
  404ad4:	62 c2 7d 28 18 59 03 	vbroadcastss ymm19,DWORD PTR [r9+0xc]
  404adb:	62 12 7d 28 b8 c7    	vfmadd231ps ymm8,ymm0,ymm31
  404ae1:	62 32 75 28 b8 eb    	vfmadd231ps ymm13,ymm1,ymm19
  404ae7:	62 32 7d 28 b8 f3    	vfmadd231ps ymm14,ymm0,ymm19
  404aed:	62 22 6d 28 b8 c3    	vfmadd231ps ymm24,ymm2,ymm19
  404af3:	62 e2 7d 28 18 5f 03 	vbroadcastss ymm19,DWORD PTR [rdi+0xc]
  404afa:	62 62 0d 20 98 fa    	vfmadd132ps ymm31,ymm30,ymm2
  404b00:	62 32 75 28 b8 fb    	vfmadd231ps ymm15,ymm1,ymm19
  404b06:	62 a2 7d 28 b8 c3    	vfmadd231ps ymm16,ymm0,ymm19
  404b0c:	62 22 6d 28 b8 d3    	vfmadd231ps ymm26,ymm2,ymm19
  404b12:	62 e2 7d 28 18 5b 03 	vbroadcastss ymm19,DWORD PTR [rbx+0xc]
  404b19:	62 61 7c 28 10 b2 84 	vmovups ymm30,YMMWORD PTR [rdx+0x84]
  404b20:	00 00 00 
  404b23:	62 a2 75 28 b8 cb    	vfmadd231ps ymm17,ymm1,ymm19
  404b29:	62 a2 7d 28 b8 d3    	vfmadd231ps ymm18,ymm0,ymm19
  404b2f:	62 22 6d 28 b8 db    	vfmadd231ps ymm27,ymm2,ymm19
  404b35:	62 c2 7d 28 18 5a 03 	vbroadcastss ymm19,DWORD PTR [r10+0xc]
  404b3c:	62 61 7c 28 10 a2 44 	vmovups ymm28,YMMWORD PTR [rdx+0x44]
  404b43:	00 00 00 
  404b46:	62 b2 75 28 b8 fb    	vfmadd231ps ymm7,ymm1,ymm19
  404b4c:	62 b2 7d 28 b8 db    	vfmadd231ps ymm3,ymm0,ymm19
  404b52:	62 22 6d 28 b8 cb    	vfmadd231ps ymm25,ymm2,ymm19
  404b58:	62 e2 7d 28 18 5e 04 	vbroadcastss ymm19,DWORD PTR [rsi+0x10]
  404b5f:	62 f1 5c 20 c6 8a 24 	vshufps ymm1,ymm20,YMMWORD PTR [rdx+0x24],0x88
  404b66:	00 00 00 88 
  404b6a:	62 f1 1c 20 c6 82 64 	vshufps ymm0,ymm28,YMMWORD PTR [rdx+0x64],0x88
  404b71:	00 00 00 88 
  404b75:	62 f1 0c 20 c6 92 a4 	vshufps ymm2,ymm30,YMMWORD PTR [rdx+0xa4],0x88
  404b7c:	00 00 00 88 
  404b80:	62 b2 75 28 b8 eb    	vfmadd231ps ymm5,ymm1,ymm19
  404b86:	62 b2 7d 28 b8 e3    	vfmadd231ps ymm4,ymm0,ymm19
  404b8c:	62 a2 6d 28 b8 eb    	vfmadd231ps ymm21,ymm2,ymm19
  404b92:	62 c2 7d 28 18 58 04 	vbroadcastss ymm19,DWORD PTR [r8+0x10]
  404b99:	62 32 75 28 b8 cb    	vfmadd231ps ymm9,ymm1,ymm19
  404b9f:	62 32 7d 28 b8 d3    	vfmadd231ps ymm10,ymm0,ymm19
  404ba5:	62 a2 6d 28 b8 f3    	vfmadd231ps ymm22,ymm2,ymm19
  404bab:	62 c2 7d 28 18 5c 24 	vbroadcastss ymm19,DWORD PTR [r12+0x10]
  404bb2:	04 
  404bb3:	62 32 75 28 b8 db    	vfmadd231ps ymm11,ymm1,ymm19
  404bb9:	62 32 7d 28 b8 e3    	vfmadd231ps ymm12,ymm0,ymm19
  404bbf:	62 a2 6d 28 b8 fb    	vfmadd231ps ymm23,ymm2,ymm19
  404bc5:	62 c2 7d 28 18 59 04 	vbroadcastss ymm19,DWORD PTR [r9+0x10]
  404bcc:	62 42 7d 28 18 73 04 	vbroadcastss ymm30,DWORD PTR [r11+0x10]
  404bd3:	62 32 75 28 b8 eb    	vfmadd231ps ymm13,ymm1,ymm19
  404bd9:	62 32 7d 28 b8 f3    	vfmadd231ps ymm14,ymm0,ymm19
  404bdf:	62 22 6d 28 b8 c3    	vfmadd231ps ymm24,ymm2,ymm19
  404be5:	62 e2 7d 28 18 5f 04 	vbroadcastss ymm19,DWORD PTR [rdi+0x10]
  404bec:	62 02 75 28 b8 ee    	vfmadd231ps ymm29,ymm1,ymm30
  404bf2:	62 32 75 28 b8 fb    	vfmadd231ps ymm15,ymm1,ymm19
  404bf8:	62 a2 7d 28 b8 c3    	vfmadd231ps ymm16,ymm0,ymm19
  404bfe:	62 22 6d 28 b8 d3    	vfmadd231ps ymm26,ymm2,ymm19
  404c04:	62 e2 7d 28 18 5b 04 	vbroadcastss ymm19,DWORD PTR [rbx+0x10]
  404c0b:	62 12 7d 28 b8 c6    	vfmadd231ps ymm8,ymm0,ymm30
  404c11:	62 a2 75 28 b8 cb    	vfmadd231ps ymm17,ymm1,ymm19
  404c17:	62 a2 7d 28 b8 d3    	vfmadd231ps ymm18,ymm0,ymm19
  404c1d:	62 22 6d 28 b8 db    	vfmadd231ps ymm27,ymm2,ymm19
  404c23:	62 62 05 20 98 f2    	vfmadd132ps ymm30,ymm31,ymm2
  404c29:	62 c2 7d 28 18 5a 04 	vbroadcastss ymm19,DWORD PTR [r10+0x10]
  404c30:	62 61 7c 28 10 ba 08 	vmovups ymm31,YMMWORD PTR [rdx+0x8]
  404c37:	00 00 00 
  404c3a:	62 e1 7c 28 10 a2 48 	vmovups ymm20,YMMWORD PTR [rdx+0x48]
  404c41:	00 00 00 
  404c44:	62 b2 75 28 b8 fb    	vfmadd231ps ymm7,ymm1,ymm19
  404c4a:	62 b2 7d 28 b8 db    	vfmadd231ps ymm3,ymm0,ymm19
  404c50:	62 22 6d 28 b8 cb    	vfmadd231ps ymm25,ymm2,ymm19
  404c56:	62 f1 04 20 c6 8a 28 	vshufps ymm1,ymm31,YMMWORD PTR [rdx+0x28],0x88
  404c5d:	00 00 00 88 
  404c61:	62 f1 5c 20 c6 82 68 	vshufps ymm0,ymm20,YMMWORD PTR [rdx+0x68],0x88
  404c68:	00 00 00 88 
  404c6c:	62 e1 7c 28 10 9a 88 	vmovups ymm19,YMMWORD PTR [rdx+0x88]
  404c73:	00 00 00 
  404c76:	41 83 ff 31          	cmp    r15d,0x31
  404c7a:	0f 84 70 06 00 00    	je     4052f0 <swizzle_o8_v3+0xb30>
  404c80:	c5 fc 10 92 a8 00 00 	vmovups ymm2,YMMWORD PTR [rdx+0xa8]
  404c87:	00 
  404c88:	62 e2 7d 28 18 66 05 	vbroadcastss ymm20,DWORD PTR [rsi+0x14]
  404c8f:	62 f1 64 20 c6 d2 88 	vshufps ymm2,ymm19,ymm2,0x88
  404c96:	62 b2 7d 28 b8 e4    	vfmadd231ps ymm4,ymm0,ymm20
  404c9c:	62 b2 75 28 b8 ec    	vfmadd231ps ymm5,ymm1,ymm20
  404ca2:	62 a2 6d 28 b8 ec    	vfmadd231ps ymm21,ymm2,ymm20
  404ca8:	62 42 7d 28 18 7b 05 	vbroadcastss ymm31,DWORD PTR [r11+0x14]
  404caf:	62 e1 7c 28 28 e3    	vmovaps ymm20,ymm3
  404cb5:	62 e1 7c 28 28 dc    	vmovaps ymm19,ymm4
  404cbb:	c4 c2 7d 18 60 14    	vbroadcastss ymm4,DWORD PTR [r8+0x14]
  404cc1:	62 12 7d 28 b8 c7    	vfmadd231ps ymm8,ymm0,ymm31
  404cc7:	c4 62 75 b8 cc       	vfmadd231ps ymm9,ymm1,ymm4
  404ccc:	c4 62 7d b8 d4       	vfmadd231ps ymm10,ymm0,ymm4
  404cd1:	62 e2 6d 28 b8 f4    	vfmadd231ps ymm22,ymm2,ymm4
  404cd7:	c4 c2 7d 18 64 24 14 	vbroadcastss ymm4,DWORD PTR [r12+0x14]
  404cde:	62 02 6d 28 b8 f7    	vfmadd231ps ymm30,ymm2,ymm31
  404ce4:	c4 62 75 b8 dc       	vfmadd231ps ymm11,ymm1,ymm4
  404ce9:	c4 62 7d b8 e4       	vfmadd231ps ymm12,ymm0,ymm4
  404cee:	62 e2 6d 28 b8 fc    	vfmadd231ps ymm23,ymm2,ymm4
  404cf4:	c4 c2 7d 18 61 14    	vbroadcastss ymm4,DWORD PTR [r9+0x14]
  404cfa:	62 61 7c 28 10 20    	vmovups ymm28,YMMWORD PTR [rax]
  404d00:	c4 62 75 b8 ec       	vfmadd231ps ymm13,ymm1,ymm4
  404d05:	c4 62 7d b8 f4       	vfmadd231ps ymm14,ymm0,ymm4
  404d0a:	62 62 6d 28 b8 c4    	vfmadd231ps ymm24,ymm2,ymm4
  404d10:	c4 e2 7d 18 67 14    	vbroadcastss ymm4,DWORD PTR [rdi+0x14]
  404d16:	c4 62 75 b8 fc       	vfmadd231ps ymm15,ymm1,ymm4
  404d1b:	62 e2 7d 28 b8 c4    	vfmadd231ps ymm16,ymm0,ymm4
  404d21:	62 62 6d 28 b8 d4    	vfmadd231ps ymm26,ymm2,ymm4
  404d27:	c4 e2 7d 18 63 14    	vbroadcastss ymm4,DWORD PTR [rbx+0x14]
  404d2d:	62 e2 75 28 b8 cc    	vfmadd231ps ymm17,ymm1,ymm4
  404d33:	62 e2 7d 28 b8 d4    	vfmadd231ps ymm18,ymm0,ymm4
  404d39:	62 62 6d 28 b8 dc    	vfmadd231ps ymm27,ymm2,ymm4
  404d3f:	c4 c2 7d 18 62 14    	vbroadcastss ymm4,DWORD PTR [r10+0x14]
  404d45:	c4 e2 75 b8 fc       	vfmadd231ps ymm7,ymm1,ymm4
  404d4a:	62 e2 7d 28 b8 e4    	vfmadd231ps ymm20,ymm0,ymm4
  404d50:	62 92 15 20 98 cf    	vfmadd132ps ymm1,ymm29,ymm31
  404d56:	c4 e2 7d 18 46 18    	vbroadcastss ymm0,DWORD PTR [rsi+0x18]
  404d5c:	62 61 7c 28 10 68 02 	vmovups ymm29,YMMWORD PTR [rax+0x40]
  404d63:	62 61 7c 28 10 78 04 	vmovups ymm31,YMMWORD PTR [rax+0x80]
  404d6a:	62 f1 14 20 c6 58 03 	vshufps ymm3,ymm29,YMMWORD PTR [rax+0x60],0x88
  404d71:	88 
  404d72:	62 62 6d 28 b8 cc    	vfmadd231ps ymm25,ymm2,ymm4
  404d78:	62 e2 65 28 b8 d8    	vfmadd231ps ymm19,ymm3,ymm0
  404d7e:	62 f1 04 20 c6 50 05 	vshufps ymm2,ymm31,YMMWORD PTR [rax+0xa0],0x88
  404d85:	88 
  404d86:	62 f1 1c 20 c6 60 01 	vshufps ymm4,ymm28,YMMWORD PTR [rax+0x20],0x88
  404d8d:	88 
  404d8e:	62 e2 6d 28 b8 e8    	vfmadd231ps ymm21,ymm2,ymm0
  404d94:	c4 e2 5d b8 e8       	vfmadd231ps ymm5,ymm4,ymm0
  404d99:	c4 c2 7d 18 40 18    	vbroadcastss ymm0,DWORD PTR [r8+0x18]
  404d9f:	62 61 7c 28 10 a0 04 	vmovups ymm28,YMMWORD PTR [rax+0x4]
  404da6:	00 00 00 
  404da9:	c4 62 65 b8 d0       	vfmadd231ps ymm10,ymm3,ymm0
  404dae:	62 e2 6d 28 b8 f0    	vfmadd231ps ymm22,ymm2,ymm0
  404db4:	c4 62 5d b8 c8       	vfmadd231ps ymm9,ymm4,ymm0
  404db9:	c4 c2 7d 18 44 24 18 	vbroadcastss ymm0,DWORD PTR [r12+0x18]
  404dc0:	62 61 7c 28 10 b8 44 	vmovups ymm31,YMMWORD PTR [rax+0x44]
  404dc7:	00 00 00 
  404dca:	c4 62 65 b8 e0       	vfmadd231ps ymm12,ymm3,ymm0
  404dcf:	62 e2 6d 28 b8 f8    	vfmadd231ps ymm23,ymm2,ymm0
  404dd5:	c4 62 5d b8 d8       	vfmadd231ps ymm11,ymm4,ymm0
  404dda:	c4 c2 7d 18 41 18    	vbroadcastss ymm0,DWORD PTR [r9+0x18]
  404de0:	62 61 7c 28 28 ec    	vmovaps ymm29,ymm4
  404de6:	c4 62 65 b8 f0       	vfmadd231ps ymm14,ymm3,ymm0
  404deb:	62 62 6d 28 b8 c0    	vfmadd231ps ymm24,ymm2,ymm0
  404df1:	c4 62 5d b8 e8       	vfmadd231ps ymm13,ymm4,ymm0
  404df6:	c4 e2 7d 18 47 18    	vbroadcastss ymm0,DWORD PTR [rdi+0x18]
  404dfc:	62 e2 65 28 b8 c0    	vfmadd231ps ymm16,ymm3,ymm0
  404e02:	62 62 6d 28 b8 d0    	vfmadd231ps ymm26,ymm2,ymm0
  404e08:	c4 62 5d b8 f8       	vfmadd231ps ymm15,ymm4,ymm0
  404e0d:	c4 e2 7d 18 43 18    	vbroadcastss ymm0,DWORD PTR [rbx+0x18]
  404e13:	62 e2 65 28 b8 d0    	vfmadd231ps ymm18,ymm3,ymm0
  404e19:	62 62 6d 28 b8 d8    	vfmadd231ps ymm27,ymm2,ymm0
  404e1f:	62 e2 5d 28 b8 c8    	vfmadd231ps ymm17,ymm4,ymm0
  404e25:	c4 c2 7d 18 42 18    	vbroadcastss ymm0,DWORD PTR [r10+0x18]
  404e2b:	62 e2 65 28 b8 e0    	vfmadd231ps ymm20,ymm3,ymm0
  404e31:	62 62 6d 28 b8 c8    	vfmadd231ps ymm25,ymm2,ymm0
  404e37:	c4 e2 5d b8 f8       	vfmadd231ps ymm7,ymm4,ymm0
  404e3c:	c4 c2 7d 18 43 18    	vbroadcastss ymm0,DWORD PTR [r11+0x18]
  404e42:	c4 62 65 b8 c0       	vfmadd231ps ymm8,ymm3,ymm0
  404e47:	62 62 6d 28 b8 f0    	vfmadd231ps ymm30,ymm2,ymm0
  404e4d:	c4 e2 7d 18 5e 1c    	vbroadcastss ymm3,DWORD PTR [rsi+0x1c]
  404e53:	62 f1 1c 20 c6 90 24 	vshufps ymm2,ymm28,YMMWORD PTR [rax+0x24],0x88
  404e5a:	00 00 00 88 
  404e5e:	62 61 7c 28 10 a0 84 	vmovups ymm28,YMMWORD PTR [rax+0x84]
  404e65:	00 00 00 
  404e68:	62 62 75 28 98 e8    	vfmadd132ps ymm29,ymm1,ymm0
  404e6e:	c4 e2 6d b8 eb       	vfmadd231ps ymm5,ymm2,ymm3
  404e73:	62 f1 04 20 c6 88 64 	vshufps ymm1,ymm31,YMMWORD PTR [rax+0x64],0x88
  404e7a:	00 00 00 88 
  404e7e:	62 f1 1c 20 c6 80 a4 	vshufps ymm0,ymm28,YMMWORD PTR [rax+0xa4],0x88
  404e85:	00 00 00 88 
  404e89:	62 e2 75 28 b8 db    	vfmadd231ps ymm19,ymm1,ymm3
  404e8f:	62 e2 7d 28 b8 eb    	vfmadd231ps ymm21,ymm0,ymm3
  404e95:	c4 c2 7d 18 58 1c    	vbroadcastss ymm3,DWORD PTR [r8+0x1c]
  404e9b:	c4 62 6d b8 cb       	vfmadd231ps ymm9,ymm2,ymm3
  404ea0:	c4 62 75 b8 d3       	vfmadd231ps ymm10,ymm1,ymm3
  404ea5:	62 e2 7d 28 b8 f3    	vfmadd231ps ymm22,ymm0,ymm3
  404eab:	c4 c2 7d 18 5c 24 1c 	vbroadcastss ymm3,DWORD PTR [r12+0x1c]
  404eb2:	c4 62 6d b8 db       	vfmadd231ps ymm11,ymm2,ymm3
  404eb7:	c4 62 75 b8 e3       	vfmadd231ps ymm12,ymm1,ymm3
  404ebc:	62 e2 7d 28 b8 fb    	vfmadd231ps ymm23,ymm0,ymm3
  404ec2:	c4 c2 7d 18 59 1c    	vbroadcastss ymm3,DWORD PTR [r9+0x1c]
  404ec8:	c4 62 6d b8 eb       	vfmadd231ps ymm13,ymm2,ymm3
  404ecd:	c4 62 75 b8 f3       	vfmadd231ps ymm14,ymm1,ymm3
  404ed2:	62 62 7d 28 b8 c3    	vfmadd231ps ymm24,ymm0,ymm3
  404ed8:	c4 e2 7d 18 5f 1c    	vbroadcastss ymm3,DWORD PTR [rdi+0x1c]
  404ede:	62 61 7c 28 10 b8 08 	vmovups ymm31,YMMWORD PTR [rax+0x8]
  404ee5:	00 00 00 
  404ee8:	c4 62 6d b8 fb       	vfmadd231ps ymm15,ymm2,ymm3
  404eed:	62 e2 75 28 b8 c3    	vfmadd231ps ymm16,ymm1,ymm3
  404ef3:	62 62 7d 28 b8 d3    	vfmadd231ps ymm26,ymm0,ymm3
  404ef9:	c4 e2 7d 18 5b 1c    	vbroadcastss ymm3,DWORD PTR [rbx+0x1c]
  404eff:	62 61 7c 28 10 a0 48 	vmovups ymm28,YMMWORD PTR [rax+0x48]
  404f06:	00 00 00 
  404f09:	62 e2 6d 28 b8 cb    	vfmadd231ps ymm17,ymm2,ymm3
  404f0f:	62 e2 75 28 b8 d3    	vfmadd231ps ymm18,ymm1,ymm3
  404f15:	62 62 7d 28 b8 db    	vfmadd231ps ymm27,ymm0,ymm3
  404f1b:	c4 c2 7d 18 5a 1c    	vbroadcastss ymm3,DWORD PTR [r10+0x1c]
  404f21:	c4 e2 6d b8 fb       	vfmadd231ps ymm7,ymm2,ymm3
  404f26:	62 e2 75 28 b8 e3    	vfmadd231ps ymm20,ymm1,ymm3
  404f2c:	62 62 7d 28 b8 cb    	vfmadd231ps ymm25,ymm0,ymm3
  404f32:	c4 c2 7d 18 5b 1c    	vbroadcastss ymm3,DWORD PTR [r11+0x1c]
  404f38:	62 62 6d 28 b8 eb    	vfmadd231ps ymm29,ymm2,ymm3
  404f3e:	c4 62 75 b8 c3       	vfmadd231ps ymm8,ymm1,ymm3
  404f43:	62 62 7d 28 b8 f3    	vfmadd231ps ymm30,ymm0,ymm3
  404f49:	62 f1 04 20 c6 90 28 	vshufps ymm2,ymm31,YMMWORD PTR [rax+0x28],0x88
  404f50:	00 00 00 88 
  404f54:	62 f1 1c 20 c6 88 68 	vshufps ymm1,ymm28,YMMWORD PTR [rax+0x68],0x88
  404f5b:	00 00 00 88 
  404f5f:	c5 fc 10 98 88 00 00 	vmovups ymm3,YMMWORD PTR [rax+0x88]
  404f66:	00 
  404f67:	41 83 ff 31          	cmp    r15d,0x31
  404f6b:	0f 84 5f 03 00 00    	je     4052d0 <swizzle_o8_v3+0xb10>
  404f71:	c5 fc 10 80 a8 00 00 	vmovups ymm0,YMMWORD PTR [rax+0xa8]
  404f78:	00 
  404f79:	62 62 7d 28 18 66 08 	vbroadcastss ymm28,DWORD PTR [rsi+0x20]
  404f80:	c5 e4 c6 c0 88       	vshufps ymm0,ymm3,ymm0,0x88
  404f85:	62 92 6d 28 b8 ec    	vfmadd231ps ymm5,ymm2,ymm28
  404f8b:	62 b1 7c 28 28 e3    	vmovaps ymm4,ymm19
  404f91:	48 83 c6 24          	add    rsi,0x24
  404f95:	62 92 75 28 b8 e4    	vfmadd231ps ymm4,ymm1,ymm28
  404f9b:	62 82 7d 28 b8 ec    	vfmadd231ps ymm21,ymm0,ymm28
  404fa1:	c5 fc 28 dd          	vmovaps ymm3,ymm5
  404fa5:	c4 c2 7d 18 68 20    	vbroadcastss ymm5,DWORD PTR [r8+0x20]
  404fab:	4c 01 f1             	add    rcx,r14
  404fae:	c4 62 6d b8 cd       	vfmadd231ps ymm9,ymm2,ymm5
  404fb3:	c4 62 75 b8 d5       	vfmadd231ps ymm10,ymm1,ymm5
  404fb8:	62 e2 7d 28 b8 f5    	vfmadd231ps ymm22,ymm0,ymm5
  404fbe:	c4 c2 7d 18 6c 24 20 	vbroadcastss ymm5,DWORD PTR [r12+0x20]
  404fc5:	49 83 c0 24          	add    r8,0x24
  404fc9:	c4 62 6d b8 dd       	vfmadd231ps ymm11,ymm2,ymm5
  404fce:	c4 62 75 b8 e5       	vfmadd231ps ymm12,ymm1,ymm5
  404fd3:	62 e2 7d 28 b8 fd    	vfmadd231ps ymm23,ymm0,ymm5
  404fd9:	c4 c2 7d 18 69 20    	vbroadcastss ymm5,DWORD PTR [r9+0x20]
  404fdf:	49 83 c4 24          	add    r12,0x24
  404fe3:	c4 62 6d b8 ed       	vfmadd231ps ymm13,ymm2,ymm5
  404fe8:	c4 62 75 b8 f5       	vfmadd231ps ymm14,ymm1,ymm5
  404fed:	62 62 7d 28 b8 c5    	vfmadd231ps ymm24,ymm0,ymm5
  404ff3:	c4 e2 7d 18 6f 20    	vbroadcastss ymm5,DWORD PTR [rdi+0x20]
  404ff9:	49 83 c1 24          	add    r9,0x24
  404ffd:	c4 62 6d b8 fd       	vfmadd231ps ymm15,ymm2,ymm5
  405002:	62 e2 75 28 b8 c5    	vfmadd231ps ymm16,ymm1,ymm5
  405008:	62 62 7d 28 b8 d5    	vfmadd231ps ymm26,ymm0,ymm5
  40500e:	c4 e2 7d 18 6b 20    	vbroadcastss ymm5,DWORD PTR [rbx+0x20]
  405014:	48 83 c7 24          	add    rdi,0x24
  405018:	62 e2 6d 28 b8 cd    	vfmadd231ps ymm17,ymm2,ymm5
  40501e:	62 e2 75 28 b8 d5    	vfmadd231ps ymm18,ymm1,ymm5
  405024:	62 62 7d 28 b8 dd    	vfmadd231ps ymm27,ymm0,ymm5
  40502a:	c4 c2 7d 18 6a 20    	vbroadcastss ymm5,DWORD PTR [r10+0x20]
  405030:	48 83 c3 24          	add    rbx,0x24
  405034:	c4 e2 6d b8 fd       	vfmadd231ps ymm7,ymm2,ymm5
  405039:	62 e2 75 28 b8 e5    	vfmadd231ps ymm20,ymm1,ymm5
  40503f:	62 62 7d 28 b8 cd    	vfmadd231ps ymm25,ymm0,ymm5
  405045:	c4 c2 7d 18 6b 20    	vbroadcastss ymm5,DWORD PTR [r11+0x20]
  40504b:	49 83 c2 24          	add    r10,0x24
  40504f:	62 f2 15 20 98 d5    	vfmadd132ps ymm2,ymm29,ymm5
  405055:	c4 e2 3d 98 cd       	vfmadd132ps ymm1,ymm8,ymm5
  40505a:	62 f2 0d 20 98 c5    	vfmadd132ps ymm0,ymm30,ymm5
  405060:	49 83 c3 24          	add    r11,0x24
  405064:	4c 01 f0             	add    rax,r14
  405067:	4c 01 f2             	add    rdx,r14
  40506a:	49 39 f5             	cmp    r13,rsi
  40506d:	0f 84 9d 02 00 00    	je     405310 <swizzle_o8_v3+0xb50>
  405073:	62 61 7c 28 10 21    	vmovups ymm28,YMMWORD PTR [rcx]
  405079:	62 61 7c 28 10 79 04 	vmovups ymm31,YMMWORD PTR [rcx+0x80]
  405080:	62 e1 1c 20 c6 59 01 	vshufps ymm19,ymm28,YMMWORD PTR [rcx+0x20],0x88
  405087:	88 
  405088:	c5 fc 28 eb          	vmovaps ymm5,ymm3
  40508c:	62 61 7c 28 10 61 02 	vmovups ymm28,YMMWORD PTR [rcx+0x40]
  405093:	c4 c2 7d 18 18       	vbroadcastss ymm3,DWORD PTR [r8]
  405098:	62 71 1c 20 c6 41 03 	vshufps ymm8,ymm28,YMMWORD PTR [rcx+0x60],0x88
  40509f:	88 
  4050a0:	62 72 65 20 b8 cb    	vfmadd231ps ymm9,ymm19,ymm3
  4050a6:	62 61 04 20 c6 61 05 	vshufps ymm28,ymm31,YMMWORD PTR [rcx+0xa0],0x88
  4050ad:	88 
  4050ae:	c4 62 3d b8 d3       	vfmadd231ps ymm10,ymm8,ymm3
  4050b3:	62 e2 1d 20 b8 f3    	vfmadd231ps ymm22,ymm28,ymm3
  4050b9:	c4 c2 7d 18 1c 24    	vbroadcastss ymm3,DWORD PTR [r12]
  4050bf:	62 62 7d 28 18 2e    	vbroadcastss ymm29,DWORD PTR [rsi]
  4050c5:	c4 62 3d b8 e3       	vfmadd231ps ymm12,ymm8,ymm3
  4050ca:	62 e2 1d 20 b8 fb    	vfmadd231ps ymm23,ymm28,ymm3
  4050d0:	62 72 65 20 b8 db    	vfmadd231ps ymm11,ymm19,ymm3
  4050d6:	c4 c2 7d 18 19       	vbroadcastss ymm3,DWORD PTR [r9]
  4050db:	62 92 3d 28 b8 e5    	vfmadd231ps ymm4,ymm8,ymm29
  4050e1:	c4 62 3d b8 f3       	vfmadd231ps ymm14,ymm8,ymm3
  4050e6:	62 62 1d 20 b8 c3    	vfmadd231ps ymm24,ymm28,ymm3
  4050ec:	62 72 65 20 b8 eb    	vfmadd231ps ymm13,ymm19,ymm3
  4050f2:	c4 e2 7d 18 1f       	vbroadcastss ymm3,DWORD PTR [rdi]
  4050f7:	62 82 1d 20 b8 ed    	vfmadd231ps ymm21,ymm28,ymm29
  4050fd:	62 92 65 20 b8 ed    	vfmadd231ps ymm5,ymm19,ymm29
  405103:	62 42 7d 28 18 2a    	vbroadcastss ymm29,DWORD PTR [r10]
  405109:	62 42 7d 28 18 33    	vbroadcastss ymm30,DWORD PTR [r11]
  40510f:	62 e2 3d 28 b8 c3    	vfmadd231ps ymm16,ymm8,ymm3
  405115:	62 62 1d 20 b8 d3    	vfmadd231ps ymm26,ymm28,ymm3
  40511b:	62 72 65 20 b8 fb    	vfmadd231ps ymm15,ymm19,ymm3
  405121:	c4 e2 7d 18 1b       	vbroadcastss ymm3,DWORD PTR [rbx]
  405126:	62 82 3d 28 b8 e5    	vfmadd231ps ymm20,ymm8,ymm29
  40512c:	62 92 1d 20 b8 c6    	vfmadd231ps ymm0,ymm28,ymm30
  405132:	62 62 1d 20 b8 db    	vfmadd231ps ymm27,ymm28,ymm3
  405138:	62 02 1d 20 b8 cd    	vfmadd231ps ymm25,ymm28,ymm29
  40513e:	62 61 7c 28 10 a1 04 	vmovups ymm28,YMMWORD PTR [rcx+0x4]
  405145:	00 00 00 
  405148:	62 92 3d 28 b8 ce    	vfmadd231ps ymm1,ymm8,ymm30
  40514e:	62 e2 3d 28 b8 d3    	vfmadd231ps ymm18,ymm8,ymm3
  405154:	62 61 7c 28 10 b9 44 	vmovups ymm31,YMMWORD PTR [rcx+0x44]
  40515b:	00 00 00 
  40515e:	c4 62 7d 18 46 04    	vbroadcastss ymm8,DWORD PTR [rsi+0x4]
  405164:	62 92 65 20 b8 fd    	vfmadd231ps ymm7,ymm19,ymm29
  40516a:	62 61 1c 20 c6 a9 24 	vshufps ymm29,ymm28,YMMWORD PTR [rcx+0x24],0x88
  405171:	00 00 00 88 
  405175:	62 61 7c 28 10 a1 84 	vmovups ymm28,YMMWORD PTR [rcx+0x84]
  40517c:	00 00 00 
  40517f:	62 e2 65 20 b8 cb    	vfmadd231ps ymm17,ymm19,ymm3
  405185:	62 92 65 20 b8 d6    	vfmadd231ps ymm2,ymm19,ymm30
  40518b:	62 b1 7c 28 28 dc    	vmovaps ymm3,ymm20
  405191:	62 61 1c 20 c6 b1 a4 	vshufps ymm30,ymm28,YMMWORD PTR [rcx+0xa4],0x88
  405198:	00 00 00 88 
  40519c:	62 e1 04 20 c6 a1 64 	vshufps ymm20,ymm31,YMMWORD PTR [rcx+0x64],0x88
  4051a3:	00 00 00 88 
  4051a7:	62 d2 15 20 b8 e8    	vfmadd231ps ymm5,ymm29,ymm8
  4051ad:	62 d2 5d 20 b8 e0    	vfmadd231ps ymm4,ymm20,ymm8
  4051b3:	62 c2 0d 20 b8 e8    	vfmadd231ps ymm21,ymm30,ymm8
  4051b9:	c4 42 7d 18 40 04    	vbroadcastss ymm8,DWORD PTR [r8+0x4]
  4051bf:	62 42 7d 28 18 63 01 	vbroadcastss ymm28,DWORD PTR [r11+0x4]
  4051c6:	62 52 15 20 b8 c8    	vfmadd231ps ymm9,ymm29,ymm8
  4051cc:	62 52 5d 20 b8 d0    	vfmadd231ps ymm10,ymm20,ymm8
  4051d2:	62 c2 0d 20 b8 f0    	vfmadd231ps ymm22,ymm30,ymm8
  4051d8:	c4 42 7d 18 44 24 04 	vbroadcastss ymm8,DWORD PTR [r12+0x4]
  4051df:	62 61 7c 28 10 b9 08 	vmovups ymm31,YMMWORD PTR [rcx+0x8]
  4051e6:	00 00 00 
  4051e9:	62 52 15 20 b8 d8    	vfmadd231ps ymm11,ymm29,ymm8
  4051ef:	62 52 5d 20 b8 e0    	vfmadd231ps ymm12,ymm20,ymm8
  4051f5:	62 c2 0d 20 b8 f8    	vfmadd231ps ymm23,ymm30,ymm8
  4051fb:	c4 42 7d 18 41 04    	vbroadcastss ymm8,DWORD PTR [r9+0x4]
  405201:	62 52 15 20 b8 e8    	vfmadd231ps ymm13,ymm29,ymm8
  405207:	62 52 5d 20 b8 f0    	vfmadd231ps ymm14,ymm20,ymm8
  40520d:	62 42 0d 20 b8 c0    	vfmadd231ps ymm24,ymm30,ymm8
  405213:	c4 62 7d 18 47 04    	vbroadcastss ymm8,DWORD PTR [rdi+0x4]
  405219:	62 52 15 20 b8 f8    	vfmadd231ps ymm15,ymm29,ymm8
  40521f:	62 c2 5d 20 b8 c0    	vfmadd231ps ymm16,ymm20,ymm8
  405225:	62 42 0d 20 b8 d0    	vfmadd231ps ymm26,ymm30,ymm8
  40522b:	c4 62 7d 18 43 04    	vbroadcastss ymm8,DWORD PTR [rbx+0x4]
  405231:	62 c2 15 20 b8 c8    	vfmadd231ps ymm17,ymm29,ymm8
  405237:	62 c2 5d 20 b8 d0    	vfmadd231ps ymm18,ymm20,ymm8
  40523d:	62 42 0d 20 b8 d8    	vfmadd231ps ymm27,ymm30,ymm8
  405243:	c4 42 7d 18 42 04    	vbroadcastss ymm8,DWORD PTR [r10+0x4]
  405249:	62 d2 15 20 b8 f8    	vfmadd231ps ymm7,ymm29,ymm8
  40524f:	62 d2 5d 20 b8 d8    	vfmadd231ps ymm3,ymm20,ymm8
  405255:	62 02 6d 28 98 ec    	vfmadd132ps ymm29,ymm2,ymm28
  40525b:	62 82 75 28 98 e4    	vfmadd132ps ymm20,ymm1,ymm28
  405261:	62 f1 04 20 c6 89 28 	vshufps ymm1,ymm31,YMMWORD PTR [rcx+0x28],0x88
  405268:	00 00 00 88 
  40526c:	62 61 7c 28 10 b9 48 	vmovups ymm31,YMMWORD PTR [rcx+0x48]
  405273:	00 00 00 
  405276:	62 42 0d 20 b8 c8    	vfmadd231ps ymm25,ymm30,ymm8
  40527c:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp-0x18],ymm29
  405283:	e8 ff ff ff 
  405287:	62 02 7d 28 98 e6    	vfmadd132ps ymm28,ymm0,ymm30
  40528d:	62 31 7c 28 28 c4    	vmovaps ymm8,ymm20
  405293:	62 f1 04 20 c6 81 68 	vshufps ymm0,ymm31,YMMWORD PTR [rcx+0x68],0x88
  40529a:	00 00 00 88 
  40529e:	62 61 7c 28 10 b9 88 	vmovups ymm31,YMMWORD PTR [rcx+0x88]
  4052a5:	00 00 00 
  4052a8:	41 83 ff 31          	cmp    r15d,0x31
  4052ac:	0f 85 ae f6 ff ff    	jne    404960 <swizzle_o8_v3+0x1a0>
  4052b2:	62 f1 fd 28 6f 15 04 	vmovdqa64 ymm2,YMMWORD PTR [rip+0xc904]        # 411bc0 <variants+0x4a0>
  4052b9:	c9 00 00 
  4052bc:	c4 e2 6d 2c 91 a8 00 	vmaskmovps ymm2,ymm2,YMMWORD PTR [rcx+0xa8]
  4052c3:	00 00 
  4052c5:	62 e1 7c 28 28 da    	vmovaps ymm19,ymm2
  4052cb:	e9 9a f6 ff ff       	jmp    40496a <swizzle_o8_v3+0x1aa>
  4052d0:	62 f1 fd 28 6f 25 e6 	vmovdqa64 ymm4,YMMWORD PTR [rip+0xc8e6]        # 411bc0 <variants+0x4a0>
  4052d7:	c8 00 00 
  4052da:	c4 e2 5d 2c 80 a8 00 	vmaskmovps ymm0,ymm4,YMMWORD PTR [rax+0xa8]
  4052e1:	00 00 
  4052e3:	e9 91 fc ff ff       	jmp    404f79 <swizzle_o8_v3+0x7b9>
  4052e8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  4052ef:	00 
  4052f0:	62 f1 fd 28 6f 15 c6 	vmovdqa64 ymm2,YMMWORD PTR [rip+0xc8c6]        # 411bc0 <variants+0x4a0>
  4052f7:	c8 00 00 
  4052fa:	c4 e2 6d 2c 92 a8 00 	vmaskmovps ymm2,ymm2,YMMWORD PTR [rdx+0xa8]
  405301:	00 00 
  405303:	e9 80 f9 ff ff       	jmp    404c88 <swizzle_o8_v3+0x4c8>
  405308:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  40530f:	00 
  405310:	4c 8b 6c 24 c0       	mov    r13,QWORD PTR [rsp-0x40]
  405315:	c4 e2 4d 16 db       	vpermps ymm3,ymm6,ymm3
  40531a:	48 8b 44 24 a8       	mov    rax,QWORD PTR [rsp-0x58]
  40531f:	c4 c1 7c 11 5d 00    	vmovups YMMWORD PTR [r13+0x0],ymm3
  405325:	c4 e2 4d 16 e4       	vpermps ymm4,ymm6,ymm4
  40532a:	62 a2 4d 28 16 ed    	vpermps ymm21,ymm6,ymm21
  405330:	c4 42 4d 16 c9       	vpermps ymm9,ymm6,ymm9
  405335:	c4 42 4d 16 d2       	vpermps ymm10,ymm6,ymm10
  40533a:	62 a2 4d 28 16 f6    	vpermps ymm22,ymm6,ymm22
  405340:	c4 42 4d 16 db       	vpermps ymm11,ymm6,ymm11
  405345:	c4 42 4d 16 e4       	vpermps ymm12,ymm6,ymm12
  40534a:	62 a2 4d 28 16 ff    	vpermps ymm23,ymm6,ymm23
  405350:	c4 42 4d 16 ed       	vpermps ymm13,ymm6,ymm13
  405355:	c4 42 4d 16 f6       	vpermps ymm14,ymm6,ymm14
  40535a:	62 02 4d 28 16 c0    	vpermps ymm24,ymm6,ymm24
  405360:	c4 42 4d 16 ff       	vpermps ymm15,ymm6,ymm15
  405365:	62 a2 4d 28 16 c0    	vpermps ymm16,ymm6,ymm16
  40536b:	62 02 4d 28 16 d2    	vpermps ymm26,ymm6,ymm26
  405371:	62 a2 4d 28 16 c9    	vpermps ymm17,ymm6,ymm17
  405377:	62 a2 4d 28 16 d2    	vpermps ymm18,ymm6,ymm18
  40537d:	62 02 4d 28 16 db    	vpermps ymm27,ymm6,ymm27
  405383:	c4 e2 4d 16 ff       	vpermps ymm7,ymm6,ymm7
  405388:	62 b2 4d 28 16 dc    	vpermps ymm3,ymm6,ymm20
  40538e:	62 02 4d 28 16 c9    	vpermps ymm25,ymm6,ymm25
  405394:	c4 e2 4d 16 d2       	vpermps ymm2,ymm6,ymm2
  405399:	c4 e2 4d 16 c9       	vpermps ymm1,ymm6,ymm1
  40539e:	c4 e2 4d 16 c0       	vpermps ymm0,ymm6,ymm0
  4053a3:	c4 c1 7c 11 65 20    	vmovups YMMWORD PTR [r13+0x20],ymm4
  4053a9:	62 c1 7c 28 11 6d 02 	vmovups YMMWORD PTR [r13+0x40],ymm21
  4053b0:	c4 41 7c 11 4d 60    	vmovups YMMWORD PTR [r13+0x60],ymm9
  4053b6:	c4 41 7c 11 95 80 00 	vmovups YMMWORD PTR [r13+0x80],ymm10
  4053bd:	00 00 
  4053bf:	62 c1 7c 28 11 75 05 	vmovups YMMWORD PTR [r13+0xa0],ymm22
  4053c6:	c4 41 7c 11 9d c0 00 	vmovups YMMWORD PTR [r13+0xc0],ymm11
  4053cd:	00 00 
  4053cf:	c4 41 7c 11 a5 e0 00 	vmovups YMMWORD PTR [r13+0xe0],ymm12
  4053d6:	00 00 
  4053d8:	62 c1 7c 28 11 7d 08 	vmovups YMMWORD PTR [r13+0x100],ymm23
  4053df:	c4 41 7c 11 ad 20 01 	vmovups YMMWORD PTR [r13+0x120],ymm13
  4053e6:	00 00 
  4053e8:	c4 41 7c 11 b5 40 01 	vmovups YMMWORD PTR [r13+0x140],ymm14
  4053ef:	00 00 
  4053f1:	62 41 7c 28 11 45 0b 	vmovups YMMWORD PTR [r13+0x160],ymm24
  4053f8:	c4 41 7c 11 bd 80 01 	vmovups YMMWORD PTR [r13+0x180],ymm15
  4053ff:	00 00 
  405401:	62 c1 7c 28 11 45 0d 	vmovups YMMWORD PTR [r13+0x1a0],ymm16
  405408:	62 41 7c 28 11 55 0e 	vmovups YMMWORD PTR [r13+0x1c0],ymm26
  40540f:	62 c1 7c 28 11 4d 0f 	vmovups YMMWORD PTR [r13+0x1e0],ymm17
  405416:	62 c1 7c 28 11 55 10 	vmovups YMMWORD PTR [r13+0x200],ymm18
  40541d:	62 41 7c 28 11 5d 11 	vmovups YMMWORD PTR [r13+0x220],ymm27
  405424:	c4 c1 7c 11 bd 40 02 	vmovups YMMWORD PTR [r13+0x240],ymm7
  40542b:	00 00 
  40542d:	c4 c1 7c 11 9d 60 02 	vmovups YMMWORD PTR [r13+0x260],ymm3
  405434:	00 00 
  405436:	62 41 7c 28 11 4d 14 	vmovups YMMWORD PTR [r13+0x280],ymm25
  40543d:	c4 c1 7c 11 95 a0 02 	vmovups YMMWORD PTR [r13+0x2a0],ymm2
  405444:	00 00 
  405446:	c4 c1 7c 11 8d c0 02 	vmovups YMMWORD PTR [r13+0x2c0],ymm1
  40544d:	00 00 
  40544f:	c4 c1 7c 11 85 e0 02 	vmovups YMMWORD PTR [r13+0x2e0],ymm0
  405456:	00 00 
  405458:	49 81 c5 00 03 00 00 	add    r13,0x300
  40545f:	48 01 44 24 c8       	add    QWORD PTR [rsp-0x38],rax
  405464:	48 01 44 24 d0       	add    QWORD PTR [rsp-0x30],rax
  405469:	48 01 44 24 d8       	add    QWORD PTR [rsp-0x28],rax
  40546e:	48 01 44 24 e0       	add    QWORD PTR [rsp-0x20],rax
  405473:	4c 39 6c 24 b8       	cmp    QWORD PTR [rsp-0x48],r13
  405478:	0f 85 12 f4 ff ff    	jne    404890 <swizzle_o8_v3+0xd0>
  40547e:	c5 f8 77             	vzeroupper 
  405481:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  405485:	5b                   	pop    rbx
  405486:	41 5c                	pop    r12
  405488:	41 5d                	pop    r13
  40548a:	41 5e                	pop    r14
  40548c:	41 5f                	pop    r15
  40548e:	5d                   	pop    rbp
  40548f:	c3                   	ret    
  405490:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  405494:	c5 fc 28 c8          	vmovaps ymm1,ymm0
  405498:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  40549c:	62 61 7c 28 28 c8    	vmovaps ymm25,ymm0
  4054a2:	62 e1 7c 28 28 e0    	vmovaps ymm20,ymm0
  4054a8:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  4054ac:	62 61 7c 28 28 d8    	vmovaps ymm27,ymm0
  4054b2:	62 e1 7c 28 28 d0    	vmovaps ymm18,ymm0
  4054b8:	62 e1 7c 28 28 c8    	vmovaps ymm17,ymm0
  4054be:	62 61 7c 28 28 d0    	vmovaps ymm26,ymm0
  4054c4:	62 e1 7c 28 28 c0    	vmovaps ymm16,ymm0
  4054ca:	c5 7c 28 f8          	vmovaps ymm15,ymm0
  4054ce:	62 61 7c 28 28 c0    	vmovaps ymm24,ymm0
  4054d4:	c5 7c 28 f0          	vmovaps ymm14,ymm0
  4054d8:	c5 7c 28 e8          	vmovaps ymm13,ymm0
  4054dc:	62 e1 7c 28 28 f8    	vmovaps ymm23,ymm0
  4054e2:	c5 7c 28 e0          	vmovaps ymm12,ymm0
  4054e6:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  4054ea:	62 e1 7c 28 28 f0    	vmovaps ymm22,ymm0
  4054f0:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  4054f4:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  4054f8:	62 e1 7c 28 28 e8    	vmovaps ymm21,ymm0
  4054fe:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  405502:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  405506:	e9 0a fe ff ff       	jmp    405315 <swizzle_o8_v3+0xb55>
  40550b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]

0000000000405510 <reuse_o4_v3>:
  405510:	55                   	push   rbp
  405511:	48 89 e5             	mov    rbp,rsp
  405514:	41 57                	push   r15
  405516:	41 56                	push   r14
  405518:	41 55                	push   r13
  40551a:	41 54                	push   r12
  40551c:	53                   	push   rbx
  40551d:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  405521:	48 81 ec e8 01 00 00 	sub    rsp,0x1e8
  405528:	48 89 7c 24 a0       	mov    QWORD PTR [rsp-0x60],rdi
  40552d:	89 4c 24 bc          	mov    DWORD PTR [rsp-0x44],ecx
  405531:	45 85 c0             	test   r8d,r8d
  405534:	0f 8e 18 0a 00 00    	jle    405f52 <reuse_o4_v3+0xa42>
  40553a:	48 63 c1             	movsxd rax,ecx
  40553d:	4c 8d 3c c0          	lea    r15,[rax+rax*8]
  405541:	8d 40 ff             	lea    eax,[rax-0x1]
  405544:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  405548:	4e 8d 2c fe          	lea    r13,[rsi+r15*8]
  40554c:	49 89 f4             	mov    r12,rsi
  40554f:	48 8d 74 86 24       	lea    rsi,[rsi+rax*4+0x24]
  405554:	41 8d 40 ff          	lea    eax,[r8-0x1]
  405558:	c1 e8 02             	shr    eax,0x2
  40555b:	48 8d 04 40          	lea    rax,[rax+rax*2]
  40555f:	48 89 d3             	mov    rbx,rdx
  405562:	48 c1 e0 07          	shl    rax,0x7
  405566:	48 8d 84 03 80 01 00 	lea    rax,[rbx+rax*1+0x180]
  40556d:	00 
  40556e:	48 89 44 24 c0       	mov    QWORD PTR [rsp-0x40],rax
  405573:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  405577:	49 63 d1             	movsxd rdx,r9d
  40557a:	48 c1 e0 02          	shl    rax,0x2
  40557e:	48 01 c7             	add    rdi,rax
  405581:	48 0f af d0          	imul   rdx,rax
  405585:	48 01 f8             	add    rax,rdi
  405588:	48 89 7c 24 a8       	mov    QWORD PTR [rsp-0x58],rdi
  40558d:	48 89 44 24 b0       	mov    QWORD PTR [rsp-0x50],rax
  405592:	4d 89 fe             	mov    r14,r15
  405595:	49 c1 e6 04          	shl    r14,0x4
  405599:	49 c1 e7 02          	shl    r15,0x2
  40559d:	0f 1f 00             	nop    DWORD PTR [rax]
  4055a0:	8b 44 24 bc          	mov    eax,DWORD PTR [rsp-0x44]
  4055a4:	85 c0                	test   eax,eax
  4055a6:	0f 8e b5 09 00 00    	jle    405f61 <reuse_o4_v3+0xa51>
  4055ac:	c5 e0 57 db          	vxorps xmm3,xmm3,xmm3
  4055b0:	4c 8b 5c 24 a0       	mov    r11,QWORD PTR [rsp-0x60]
  4055b5:	4c 8b 44 24 b0       	mov    r8,QWORD PTR [rsp-0x50]
  4055ba:	48 8b 7c 24 a8       	mov    rdi,QWORD PTR [rsp-0x58]
  4055bf:	4f 8d 14 27          	lea    r10,[r15+r12*1]
  4055c3:	4f 8d 0c 2f          	lea    r9,[r15+r13*1]
  4055c7:	4c 89 e9             	mov    rcx,r13
  4055ca:	4c 89 e0             	mov    rax,r12
  4055cd:	c5 fc 29 9c 24 88 00 	vmovaps YMMWORD PTR [rsp+0x88],ymm3
  4055d4:	00 00 
  4055d6:	c5 fc 29 9c 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm3
  4055dd:	00 00 
  4055df:	c5 fc 29 9c 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm3
  4055e6:	00 00 
  4055e8:	c5 fc 29 9c 24 a8 01 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm3
  4055ef:	00 00 
  4055f1:	c5 fc 29 9c 24 08 01 	vmovaps YMMWORD PTR [rsp+0x108],ymm3
  4055f8:	00 00 
  4055fa:	c5 fc 29 9c 24 e8 00 	vmovaps YMMWORD PTR [rsp+0xe8],ymm3
  405601:	00 00 
  405603:	c5 fc 29 9c 24 c8 00 	vmovaps YMMWORD PTR [rsp+0xc8],ymm3
  40560a:	00 00 
  40560c:	c5 fc 29 9c 24 a8 00 	vmovaps YMMWORD PTR [rsp+0xa8],ymm3
  405613:	00 00 
  405615:	c5 fc 29 9c 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm3
  40561c:	00 00 
  40561e:	c5 fc 29 9c 24 c8 01 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm3
  405625:	00 00 
  405627:	c5 7c 28 f3          	vmovaps ymm14,ymm3
  40562b:	c5 fc 29 9c 24 88 01 	vmovaps YMMWORD PTR [rsp+0x188],ymm3
  405632:	00 00 
  405634:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  405638:	c4 c1 7c 10 43 20    	vmovups ymm0,YMMWORD PTR [r11+0x20]
  40563e:	c4 c1 7c 10 0b       	vmovups ymm1,YMMWORD PTR [r11]
  405643:	c5 fd 6f 1d 55 c5 00 	vmovdqa ymm3,YMMWORD PTR [rip+0xc555]        # 411ba0 <variants+0x480>
  40564a:	00 
  40564b:	c4 42 7d 18 2a       	vbroadcastss ymm13,DWORD PTR [r10]
  405650:	c5 7c 28 8c 24 68 01 	vmovaps ymm9,YMMWORD PTR [rsp+0x168]
  405657:	00 00 
  405659:	c5 74 c6 d0 88       	vshufps ymm10,ymm1,ymm0,0x88
  40565e:	c4 42 65 16 d2       	vpermps ymm10,ymm3,ymm10
  405663:	c4 42 2d b8 cd       	vfmadd231ps ymm9,ymm10,ymm13
  405668:	c4 62 7d 18 38       	vbroadcastss ymm15,DWORD PTR [rax]
  40566d:	c5 7c 28 a4 24 88 01 	vmovaps ymm12,YMMWORD PTR [rsp+0x188]
  405674:	00 00 
  405676:	c4 e2 7d 18 39       	vbroadcastss ymm7,DWORD PTR [rcx]
  40567b:	c4 c2 7d 18 11       	vbroadcastss ymm2,DWORD PTR [r9]
  405680:	c5 fc 28 b4 24 e8 00 	vmovaps ymm6,YMMWORD PTR [rsp+0xe8]
  405687:	00 00 
  405689:	c5 f4 c6 c8 dd       	vshufps ymm1,ymm1,ymm0,0xdd
  40568e:	c5 fc 28 84 24 48 01 	vmovaps ymm0,YMMWORD PTR [rsp+0x148]
  405695:	00 00 
  405697:	c4 c2 7d 18 62 04    	vbroadcastss ymm4,DWORD PTR [r10+0x4]
  40569d:	c4 42 2d b8 e7       	vfmadd231ps ymm12,ymm10,ymm15
  4056a2:	c4 e2 65 16 c9       	vpermps ymm1,ymm3,ymm1
  4056a7:	c4 e2 2d b8 c2       	vfmadd231ps ymm0,ymm10,ymm2
  4056ac:	c4 e2 2d b8 f7       	vfmadd231ps ymm6,ymm10,ymm7
  4056b1:	c4 62 75 b8 cc       	vfmadd231ps ymm9,ymm1,ymm4
  4056b6:	c4 e2 7d 18 68 04    	vbroadcastss ymm5,DWORD PTR [rax+0x4]
  4056bc:	c4 42 7d 18 59 04    	vbroadcastss ymm11,DWORD PTR [r9+0x4]
  4056c2:	c4 e2 7d 18 59 04    	vbroadcastss ymm3,DWORD PTR [rcx+0x4]
  4056c8:	c4 62 75 b8 e5       	vfmadd231ps ymm12,ymm1,ymm5
  4056cd:	c4 e2 75 b8 f3       	vfmadd231ps ymm6,ymm1,ymm3
  4056d2:	c4 c2 7d 98 cb       	vfmadd132ps ymm1,ymm0,ymm11
  4056d7:	c5 fd 6f 05 01 c5 00 	vmovdqa ymm0,YMMWORD PTR [rip+0xc501]        # 411be0 <variants+0x4c0>
  4056de:	00 
  4056df:	c5 7c 28 c7          	vmovaps ymm8,ymm7
  4056e3:	c5 7c 29 cf          	vmovaps ymm7,ymm9
  4056e7:	c4 42 7d 18 4b 40    	vbroadcastss ymm9,DWORD PTR [r11+0x40]
  4056ed:	c4 c2 7d 16 c2       	vpermps ymm0,ymm0,ymm10
  4056f2:	c4 62 7d 18 50 08    	vbroadcastss ymm10,DWORD PTR [rax+0x8]
  4056f8:	c4 c3 7d 0c c1 80    	vblendps ymm0,ymm0,ymm9,0x80
  4056fe:	c4 42 7d b8 e2       	vfmadd231ps ymm12,ymm0,ymm10
  405703:	48 83 c0 24          	add    rax,0x24
  405707:	49 83 c2 24          	add    r10,0x24
  40570b:	48 83 c1 24          	add    rcx,0x24
  40570f:	49 83 c1 24          	add    r9,0x24
  405713:	c5 7c 29 a4 24 e8 00 	vmovaps YMMWORD PTR [rsp+0xe8],ymm12
  40571a:	00 00 
  40571c:	c4 42 7d 18 4a e4    	vbroadcastss ymm9,DWORD PTR [r10-0x1c]
  405722:	c4 41 7c 10 63 40    	vmovups ymm12,YMMWORD PTR [r11+0x40]
  405728:	c4 c2 7d b8 f9       	vfmadd231ps ymm7,ymm0,ymm9
  40572d:	c5 fc 29 7c 24 68    	vmovaps YMMWORD PTR [rsp+0x68],ymm7
  405733:	c4 e2 7d 18 79 e4    	vbroadcastss ymm7,DWORD PTR [rcx-0x1c]
  405739:	c4 e2 7d b8 f7       	vfmadd231ps ymm6,ymm0,ymm7
  40573e:	c5 fc 29 74 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm6
  405744:	c4 c2 7d 18 71 e4    	vbroadcastss ymm6,DWORD PTR [r9-0x1c]
  40574a:	c5 7c 29 bc 24 88 01 	vmovaps YMMWORD PTR [rsp+0x188],ymm15
  405751:	00 00 
  405753:	c4 e2 75 98 c6       	vfmadd132ps ymm0,ymm1,ymm6
  405758:	c4 c1 7c 10 4b 60    	vmovups ymm1,YMMWORD PTR [r11+0x60]
  40575e:	c5 7c 29 ac 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm13
  405765:	00 00 
  405767:	c5 fc 29 44 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm0
  40576d:	c5 9c c6 c1 88       	vshufps ymm0,ymm12,ymm1,0x88
  405772:	c5 9c c6 c9 dd       	vshufps ymm1,ymm12,ymm1,0xdd
  405777:	c5 7d 6f 25 21 c4 00 	vmovdqa ymm12,YMMWORD PTR [rip+0xc421]        # 411ba0 <variants+0x480>
  40577e:	00 
  40577f:	c4 e2 1d 16 c0       	vpermps ymm0,ymm12,ymm0
  405784:	c4 42 7d b8 f7       	vfmadd231ps ymm14,ymm0,ymm15
  405789:	c5 7c 28 bc 24 a8 00 	vmovaps ymm15,YMMWORD PTR [rsp+0xa8]
  405790:	00 00 
  405792:	c4 e2 1d 16 c9       	vpermps ymm1,ymm12,ymm1
  405797:	c4 42 7d b8 fd       	vfmadd231ps ymm15,ymm0,ymm13
  40579c:	c5 7c 28 a4 24 08 01 	vmovaps ymm12,YMMWORD PTR [rsp+0x108]
  4057a3:	00 00 
  4057a5:	c5 7c 29 84 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm8
  4057ac:	00 00 
  4057ae:	c4 42 7d b8 e0       	vfmadd231ps ymm12,ymm0,ymm8
  4057b3:	c5 7d 6f 05 25 c4 00 	vmovdqa ymm8,YMMWORD PTR [rip+0xc425]        # 411be0 <variants+0x4c0>
  4057ba:	00 
  4057bb:	c4 41 7c 28 ef       	vmovaps ymm13,ymm15
  4057c0:	c5 7c 28 bc 24 28 01 	vmovaps ymm15,YMMWORD PTR [rsp+0x128]
  4057c7:	00 00 
  4057c9:	c4 62 75 b8 f5       	vfmadd231ps ymm14,ymm1,ymm5
  4057ce:	c4 62 7d b8 fa       	vfmadd231ps ymm15,ymm0,ymm2
  4057d3:	c4 62 75 b8 e3       	vfmadd231ps ymm12,ymm1,ymm3
  4057d8:	c4 62 75 b8 ec       	vfmadd231ps ymm13,ymm1,ymm4
  4057dd:	c4 e2 3d 16 c0       	vpermps ymm0,ymm8,ymm0
  4057e2:	c5 7d 6f 05 b6 c3 00 	vmovdqa ymm8,YMMWORD PTR [rip+0xc3b6]        # 411ba0 <variants+0x480>
  4057e9:	00 
  4057ea:	c4 c2 05 98 cb       	vfmadd132ps ymm1,ymm15,ymm11
  4057ef:	c4 42 7d 18 bb 80 00 	vbroadcastss ymm15,DWORD PTR [r11+0x80]
  4057f6:	00 00 
  4057f8:	c4 c3 7d 0c c7 80    	vblendps ymm0,ymm0,ymm15,0x80
  4057fe:	c4 62 7d b8 e7       	vfmadd231ps ymm12,ymm0,ymm7
  405803:	c4 42 7d b8 f2       	vfmadd231ps ymm14,ymm0,ymm10
  405808:	c4 42 7d b8 e9       	vfmadd231ps ymm13,ymm0,ymm9
  40580d:	c4 e2 75 98 c6       	vfmadd132ps ymm0,ymm1,ymm6
  405812:	c4 c1 7c 10 8b a0 00 	vmovups ymm1,YMMWORD PTR [r11+0xa0]
  405819:	00 00 
  40581b:	c5 7c 29 a4 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm12
  405822:	00 00 
  405824:	c4 41 7c 10 a3 80 00 	vmovups ymm12,YMMWORD PTR [r11+0x80]
  40582b:	00 00 
  40582d:	c5 7c 28 bc 24 88 01 	vmovaps ymm15,YMMWORD PTR [rsp+0x188]
  405834:	00 00 
  405836:	c5 fc 29 84 24 08 01 	vmovaps YMMWORD PTR [rsp+0x108],ymm0
  40583d:	00 00 
  40583f:	c5 9c c6 c1 88       	vshufps ymm0,ymm12,ymm1,0x88
  405844:	c4 e2 3d 16 c0       	vpermps ymm0,ymm8,ymm0
  405849:	c4 62 7d a8 bc 24 c8 	vfmadd213ps ymm15,ymm0,YMMWORD PTR [rsp+0x1c8]
  405850:	01 00 00 
  405853:	c5 9c c6 c9 dd       	vshufps ymm1,ymm12,ymm1,0xdd
  405858:	c5 7c 28 a4 24 68 01 	vmovaps ymm12,YMMWORD PTR [rsp+0x168]
  40585f:	00 00 
  405861:	c4 e2 3d 16 c9       	vpermps ymm1,ymm8,ymm1
  405866:	c4 62 7d a8 a4 24 c8 	vfmadd213ps ymm12,ymm0,YMMWORD PTR [rsp+0xc8]
  40586d:	00 00 00 
  405870:	c4 41 7c 28 c7       	vmovaps ymm8,ymm15
  405875:	c5 7c 28 bc 24 48 01 	vmovaps ymm15,YMMWORD PTR [rsp+0x148]
  40587c:	00 00 
  40587e:	c4 e2 7d a8 94 24 88 	vfmadd213ps ymm2,ymm0,YMMWORD PTR [rsp+0x88]
  405885:	00 00 00 
  405888:	c4 62 7d a8 bc 24 a8 	vfmadd213ps ymm15,ymm0,YMMWORD PTR [rsp+0x1a8]
  40588f:	01 00 00 
  405892:	c4 e2 1d 98 e1       	vfmadd132ps ymm4,ymm12,ymm1
  405897:	c4 e2 3d 98 e9       	vfmadd132ps ymm5,ymm8,ymm1
  40589c:	c5 7d 6f 05 3c c3 00 	vmovdqa ymm8,YMMWORD PTR [rip+0xc33c]        # 411be0 <variants+0x4c0>
  4058a3:	00 
  4058a4:	c5 7c 28 a4 24 e8 00 	vmovaps ymm12,YMMWORD PTR [rsp+0xe8]
  4058ab:	00 00 
  4058ad:	c4 e2 05 98 d9       	vfmadd132ps ymm3,ymm15,ymm1
  4058b2:	c4 c2 6d 98 cb       	vfmadd132ps ymm1,ymm2,ymm11
  4058b7:	c4 c2 7d 18 93 c0 00 	vbroadcastss ymm2,DWORD PTR [r11+0xc0]
  4058be:	00 00 
  4058c0:	c4 e2 3d 16 c0       	vpermps ymm0,ymm8,ymm0
  4058c5:	c4 e3 7d 0c c2 80    	vblendps ymm0,ymm0,ymm2,0x80
  4058cb:	c4 62 5d 98 c8       	vfmadd132ps ymm9,ymm4,ymm0
  4058d0:	c5 fc 28 e7          	vmovaps ymm4,ymm7
  4058d4:	c4 e2 65 98 e0       	vfmadd132ps ymm4,ymm3,ymm0
  4058d9:	c4 41 7c 28 fa       	vmovaps ymm15,ymm10
  4058de:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  4058e2:	c4 62 55 98 f8       	vfmadd132ps ymm15,ymm5,ymm0
  4058e7:	c4 e2 75 98 de       	vfmadd132ps ymm3,ymm1,ymm6
  4058ec:	c5 7c 29 8c 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm9
  4058f3:	00 00 
  4058f5:	c5 fc 29 a4 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm4
  4058fc:	00 00 
  4058fe:	c5 fc 10 47 20       	vmovups ymm0,YMMWORD PTR [rdi+0x20]
  405903:	c5 7c 29 bc 24 88 01 	vmovaps YMMWORD PTR [rsp+0x188],ymm15
  40590a:	00 00 
  40590c:	c5 fc 29 9c 24 c8 00 	vmovaps YMMWORD PTR [rsp+0xc8],ymm3
  405913:	00 00 
  405915:	c4 e2 7d 18 58 e8    	vbroadcastss ymm3,DWORD PTR [rax-0x18]
  40591b:	c5 fc 10 0f          	vmovups ymm1,YMMWORD PTR [rdi]
  40591f:	c5 fc 29 9c 24 c8 01 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm3
  405926:	00 00 
  405928:	c4 42 7d 18 52 e8    	vbroadcastss ymm10,DWORD PTR [r10-0x18]
  40592e:	c5 fd 6f 25 6a c2 00 	vmovdqa ymm4,YMMWORD PTR [rip+0xc26a]        # 411ba0 <variants+0x480>
  405935:	00 
  405936:	c5 7c 29 94 24 a8 01 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm10
  40593d:	00 00 
  40593f:	c5 f4 c6 e8 88       	vshufps ymm5,ymm1,ymm0,0x88
  405944:	c5 fc 28 54 24 48    	vmovaps ymm2,YMMWORD PTR [rsp+0x48]
  40594a:	c4 e2 5d 16 ed       	vpermps ymm5,ymm4,ymm5
  40594f:	c5 f4 c6 c8 dd       	vshufps ymm1,ymm1,ymm0,0xdd
  405954:	c4 e2 5d 16 c9       	vpermps ymm1,ymm4,ymm1
  405959:	c4 e2 7d 18 61 e8    	vbroadcastss ymm4,DWORD PTR [rcx-0x18]
  40595f:	c4 62 55 b8 e3       	vfmadd231ps ymm12,ymm5,ymm3
  405964:	c4 e2 55 b8 d4       	vfmadd231ps ymm2,ymm5,ymm4
  405969:	c5 7c 28 5c 24 68    	vmovaps ymm11,YMMWORD PTR [rsp+0x68]
  40596f:	c4 c2 7d 18 71 e8    	vbroadcastss ymm6,DWORD PTR [r9-0x18]
  405975:	c5 fc 28 44 24 28    	vmovaps ymm0,YMMWORD PTR [rsp+0x28]
  40597b:	c5 7c 28 c4          	vmovaps ymm8,ymm4
  40597f:	c4 e2 55 b8 c6       	vfmadd231ps ymm0,ymm5,ymm6
  405984:	c4 e2 7d 18 60 ec    	vbroadcastss ymm4,DWORD PTR [rax-0x14]
  40598a:	c4 42 55 b8 da       	vfmadd231ps ymm11,ymm5,ymm10
  40598f:	c4 62 75 b8 e4       	vfmadd231ps ymm12,ymm1,ymm4
  405994:	c4 42 7d 18 49 ec    	vbroadcastss ymm9,DWORD PTR [r9-0x14]
  40599a:	c4 c2 7d 18 5a ec    	vbroadcastss ymm3,DWORD PTR [r10-0x14]
  4059a0:	c5 7c 28 d2          	vmovaps ymm10,ymm2
  4059a4:	c4 e2 7d 18 51 ec    	vbroadcastss ymm2,DWORD PTR [rcx-0x14]
  4059aa:	c5 fd 6f 3d 2e c2 00 	vmovdqa ymm7,YMMWORD PTR [rip+0xc22e]        # 411be0 <variants+0x4c0>
  4059b1:	00 
  4059b2:	c4 62 75 b8 d2       	vfmadd231ps ymm10,ymm1,ymm2
  4059b7:	c4 62 75 b8 db       	vfmadd231ps ymm11,ymm1,ymm3
  4059bc:	c4 c2 7d 98 c9       	vfmadd132ps ymm1,ymm0,ymm9
  4059c1:	c4 e2 7d 18 47 40    	vbroadcastss ymm0,DWORD PTR [rdi+0x40]
  4059c7:	c4 e2 45 16 ed       	vpermps ymm5,ymm7,ymm5
  4059cc:	c4 e2 7d 18 78 f0    	vbroadcastss ymm7,DWORD PTR [rax-0x10]
  4059d2:	c4 e3 55 0c c0 80    	vblendps ymm0,ymm5,ymm0,0x80
  4059d8:	c5 7c 29 e5          	vmovaps ymm5,ymm12
  4059dc:	c4 e2 7d b8 ef       	vfmadd231ps ymm5,ymm0,ymm7
  4059e1:	49 01 d3             	add    r11,rdx
  4059e4:	c5 fc 29 ac 24 e8 00 	vmovaps YMMWORD PTR [rsp+0xe8],ymm5
  4059eb:	00 00 
  4059ed:	c4 42 7d 18 7a f0    	vbroadcastss ymm15,DWORD PTR [r10-0x10]
  4059f3:	c5 7c 29 d5          	vmovaps ymm5,ymm10
  4059f7:	c4 42 7d b8 df       	vfmadd231ps ymm11,ymm0,ymm15
  4059fc:	c5 7c 10 57 40       	vmovups ymm10,YMMWORD PTR [rdi+0x40]
  405a01:	c5 7c 29 9c 24 a8 00 	vmovaps YMMWORD PTR [rsp+0xa8],ymm11
  405a08:	00 00 
  405a0a:	c4 62 7d 18 59 f0    	vbroadcastss ymm11,DWORD PTR [rcx-0x10]
  405a10:	c4 c2 7d b8 eb       	vfmadd231ps ymm5,ymm0,ymm11
  405a15:	c5 fc 29 ac 24 88 00 	vmovaps YMMWORD PTR [rsp+0x88],ymm5
  405a1c:	00 00 
  405a1e:	c4 c2 7d 18 69 f0    	vbroadcastss ymm5,DWORD PTR [r9-0x10]
  405a24:	c4 e2 75 98 c5       	vfmadd132ps ymm0,ymm1,ymm5
  405a29:	c5 fc 10 4f 60       	vmovups ymm1,YMMWORD PTR [rdi+0x60]
  405a2e:	c5 fc 29 44 24 68    	vmovaps YMMWORD PTR [rsp+0x68],ymm0
  405a34:	c5 ac c6 c1 88       	vshufps ymm0,ymm10,ymm1,0x88
  405a39:	c5 ac c6 c9 dd       	vshufps ymm1,ymm10,ymm1,0xdd
  405a3e:	c5 7d 6f 15 5a c1 00 	vmovdqa ymm10,YMMWORD PTR [rip+0xc15a]        # 411ba0 <variants+0x480>
  405a45:	00 
  405a46:	c4 e2 2d 16 c0       	vpermps ymm0,ymm10,ymm0
  405a4b:	c4 e2 2d 16 c9       	vpermps ymm1,ymm10,ymm1
  405a50:	c5 7c 28 94 24 28 01 	vmovaps ymm10,YMMWORD PTR [rsp+0x128]
  405a57:	00 00 
  405a59:	c4 62 7d b8 ac 24 a8 	vfmadd231ps ymm13,ymm0,YMMWORD PTR [rsp+0x1a8]
  405a60:	01 00 00 
  405a63:	c4 42 7d b8 d0       	vfmadd231ps ymm10,ymm0,ymm8
  405a68:	c4 62 7d b8 b4 24 c8 	vfmadd231ps ymm14,ymm0,YMMWORD PTR [rsp+0x1c8]
  405a6f:	01 00 00 
  405a72:	c5 7c 29 84 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm8
  405a79:	00 00 
  405a7b:	c5 7d 6f 05 5d c1 00 	vmovdqa ymm8,YMMWORD PTR [rip+0xc15d]        # 411be0 <variants+0x4c0>
  405a82:	00 
  405a83:	c4 62 75 b8 eb       	vfmadd231ps ymm13,ymm1,ymm3
  405a88:	c4 41 7c 28 e2       	vmovaps ymm12,ymm10
  405a8d:	c5 7c 28 94 24 08 01 	vmovaps ymm10,YMMWORD PTR [rsp+0x108]
  405a94:	00 00 
  405a96:	c4 62 75 b8 f4       	vfmadd231ps ymm14,ymm1,ymm4
  405a9b:	c4 62 7d b8 d6       	vfmadd231ps ymm10,ymm0,ymm6
  405aa0:	c4 62 75 b8 e2       	vfmadd231ps ymm12,ymm1,ymm2
  405aa5:	c4 e2 3d 16 c0       	vpermps ymm0,ymm8,ymm0
  405aaa:	c4 c2 2d 98 c9       	vfmadd132ps ymm1,ymm10,ymm9
  405aaf:	c4 62 7d 18 97 80 00 	vbroadcastss ymm10,DWORD PTR [rdi+0x80]
  405ab6:	00 00 
  405ab8:	c4 c3 7d 0c c2 80    	vblendps ymm0,ymm0,ymm10,0x80
  405abe:	c4 42 7d b8 ef       	vfmadd231ps ymm13,ymm0,ymm15
  405ac3:	c4 42 7d b8 e3       	vfmadd231ps ymm12,ymm0,ymm11
  405ac8:	c4 62 7d b8 f7       	vfmadd231ps ymm14,ymm0,ymm7
  405acd:	c4 e2 75 98 c5       	vfmadd132ps ymm0,ymm1,ymm5
  405ad2:	c5 7c 10 97 80 00 00 	vmovups ymm10,YMMWORD PTR [rdi+0x80]
  405ad9:	00 
  405ada:	c5 fc 10 8f a0 00 00 	vmovups ymm1,YMMWORD PTR [rdi+0xa0]
  405ae1:	00 
  405ae2:	c5 7c 29 ac 24 08 01 	vmovaps YMMWORD PTR [rsp+0x108],ymm13
  405ae9:	00 00 
  405aeb:	c5 7d 6f 2d ad c0 00 	vmovdqa ymm13,YMMWORD PTR [rip+0xc0ad]        # 411ba0 <variants+0x480>
  405af2:	00 
  405af3:	c5 7c 29 64 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm12
  405af9:	c5 fc 29 44 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm0
  405aff:	c5 ac c6 c1 88       	vshufps ymm0,ymm10,ymm1,0x88
  405b04:	c5 ac c6 c9 dd       	vshufps ymm1,ymm10,ymm1,0xdd
  405b09:	c4 e2 15 16 c0       	vpermps ymm0,ymm13,ymm0
  405b0e:	c4 e2 15 16 c9       	vpermps ymm1,ymm13,ymm1
  405b13:	c5 7c 28 ac 24 c8 01 	vmovaps ymm13,YMMWORD PTR [rsp+0x1c8]
  405b1a:	00 00 
  405b1c:	c5 7c 28 94 24 a8 01 	vmovaps ymm10,YMMWORD PTR [rsp+0x1a8]
  405b23:	00 00 
  405b25:	c4 62 7d a8 ac 24 88 	vfmadd213ps ymm13,ymm0,YMMWORD PTR [rsp+0x188]
  405b2c:	01 00 00 
  405b2f:	c5 7c 28 a4 24 28 01 	vmovaps ymm12,YMMWORD PTR [rsp+0x128]
  405b36:	00 00 
  405b38:	c4 62 7d a8 94 24 68 	vfmadd213ps ymm10,ymm0,YMMWORD PTR [rsp+0x168]
  405b3f:	01 00 00 
  405b42:	c4 e2 7d a8 b4 24 c8 	vfmadd213ps ymm6,ymm0,YMMWORD PTR [rsp+0xc8]
  405b49:	00 00 00 
  405b4c:	c4 62 7d a8 a4 24 48 	vfmadd213ps ymm12,ymm0,YMMWORD PTR [rsp+0x148]
  405b53:	01 00 00 
  405b56:	c4 e2 15 98 e1       	vfmadd132ps ymm4,ymm13,ymm1
  405b5b:	c4 e2 3d 16 c0       	vpermps ymm0,ymm8,ymm0
  405b60:	c4 e2 2d 98 d9       	vfmadd132ps ymm3,ymm10,ymm1
  405b65:	c5 7c 28 94 24 88 00 	vmovaps ymm10,YMMWORD PTR [rsp+0x88]
  405b6c:	00 00 
  405b6e:	c4 e2 1d 98 d1       	vfmadd132ps ymm2,ymm12,ymm1
  405b73:	c4 c2 4d 98 c9       	vfmadd132ps ymm1,ymm6,ymm9
  405b78:	c4 e2 7d 18 b7 c0 00 	vbroadcastss ymm6,DWORD PTR [rdi+0xc0]
  405b7f:	00 00 
  405b81:	c5 7c 28 a4 24 e8 00 	vmovaps ymm12,YMMWORD PTR [rsp+0xe8]
  405b88:	00 00 
  405b8a:	c4 e3 7d 0c c6 80    	vblendps ymm0,ymm0,ymm6,0x80
  405b90:	c4 e2 5d 98 f8       	vfmadd132ps ymm7,ymm4,ymm0
  405b95:	c5 7c 29 fc          	vmovaps ymm4,ymm15
  405b99:	c4 e2 65 98 e0       	vfmadd132ps ymm4,ymm3,ymm0
  405b9e:	c5 7c 29 db          	vmovaps ymm3,ymm11
  405ba2:	c4 e2 6d 98 d8       	vfmadd132ps ymm3,ymm2,ymm0
  405ba7:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  405bab:	c4 e2 75 98 d5       	vfmadd132ps ymm2,ymm1,ymm5
  405bb0:	c5 fc 29 bc 24 c8 00 	vmovaps YMMWORD PTR [rsp+0xc8],ymm7
  405bb7:	00 00 
  405bb9:	c5 fc 29 64 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm4
  405bbf:	c5 fc 29 5c 24 e8    	vmovaps YMMWORD PTR [rsp-0x18],ymm3
  405bc5:	c4 c1 7c 10 48 20    	vmovups ymm1,YMMWORD PTR [r8+0x20]
  405bcb:	c5 fc 29 54 24 c8    	vmovaps YMMWORD PTR [rsp-0x38],ymm2
  405bd1:	c4 c2 7d 18 52 f4    	vbroadcastss ymm2,DWORD PTR [r10-0xc]
  405bd7:	c4 62 7d 18 78 f4    	vbroadcastss ymm15,DWORD PTR [rax-0xc]
  405bdd:	c4 c1 7c 10 00       	vmovups ymm0,YMMWORD PTR [r8]
  405be2:	c5 fc 29 94 24 c8 01 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm2
  405be9:	00 00 
  405beb:	c5 fd 6f 1d ad bf 00 	vmovdqa ymm3,YMMWORD PTR [rip+0xbfad]        # 411ba0 <variants+0x480>
  405bf2:	00 
  405bf3:	c4 e2 7d 18 79 f4    	vbroadcastss ymm7,DWORD PTR [rcx-0xc]
  405bf9:	c5 fc c6 f1 88       	vshufps ymm6,ymm0,ymm1,0x88
  405bfe:	c5 7c 28 9c 24 a8 00 	vmovaps ymm11,YMMWORD PTR [rsp+0xa8]
  405c05:	00 00 
  405c07:	c4 e2 65 16 f6       	vpermps ymm6,ymm3,ymm6
  405c0c:	c5 fc 29 bc 24 a8 01 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm7
  405c13:	00 00 
  405c15:	c4 42 4d b8 e7       	vfmadd231ps ymm12,ymm6,ymm15
  405c1a:	c4 c2 7d 18 69 f4    	vbroadcastss ymm5,DWORD PTR [r9-0xc]
  405c20:	c4 62 4d b8 da       	vfmadd231ps ymm11,ymm6,ymm2
  405c25:	c5 fc c6 c1 dd       	vshufps ymm0,ymm0,ymm1,0xdd
  405c2a:	c5 fc 28 4c 24 68    	vmovaps ymm1,YMMWORD PTR [rsp+0x68]
  405c30:	c4 e2 7d 18 60 f8    	vbroadcastss ymm4,DWORD PTR [rax-0x8]
  405c36:	c4 e2 4d b8 cd       	vfmadd231ps ymm1,ymm6,ymm5
  405c3b:	c4 62 4d b8 d7       	vfmadd231ps ymm10,ymm6,ymm7
  405c40:	c4 e2 65 16 c0       	vpermps ymm0,ymm3,ymm0
  405c45:	c4 62 7d b8 e4       	vfmadd231ps ymm12,ymm0,ymm4
  405c4a:	c4 c2 7d 18 5a f8    	vbroadcastss ymm3,DWORD PTR [r10-0x8]
  405c50:	c4 e2 7d 18 51 f8    	vbroadcastss ymm2,DWORD PTR [rcx-0x8]
  405c56:	c4 41 7c 28 cb       	vmovaps ymm9,ymm11
  405c5b:	c4 42 7d 18 59 f8    	vbroadcastss ymm11,DWORD PTR [r9-0x8]
  405c61:	c4 62 7d b8 d2       	vfmadd231ps ymm10,ymm0,ymm2
  405c66:	c4 62 7d b8 cb       	vfmadd231ps ymm9,ymm0,ymm3
  405c6b:	c4 c2 75 98 c3       	vfmadd132ps ymm0,ymm1,ymm11
  405c70:	c4 c2 7d 18 48 40    	vbroadcastss ymm1,DWORD PTR [r8+0x40]
  405c76:	c4 e2 7d 18 78 fc    	vbroadcastss ymm7,DWORD PTR [rax-0x4]
  405c7c:	c4 e2 3d 16 f6       	vpermps ymm6,ymm8,ymm6
  405c81:	c4 e3 4d 0c c9 80    	vblendps ymm1,ymm6,ymm1,0x80
  405c87:	c5 7c 29 e6          	vmovaps ymm6,ymm12
  405c8b:	c4 e2 75 b8 f7       	vfmadd231ps ymm6,ymm1,ymm7
  405c90:	c4 41 7c 28 ea       	vmovaps ymm13,ymm10
  405c95:	48 01 d7             	add    rdi,rdx
  405c98:	c5 fc 29 b4 24 88 01 	vmovaps YMMWORD PTR [rsp+0x188],ymm6
  405c9f:	00 00 
  405ca1:	c4 42 7d 18 52 fc    	vbroadcastss ymm10,DWORD PTR [r10-0x4]
  405ca7:	c5 7c 29 ee          	vmovaps ymm6,ymm13
  405cab:	c4 42 75 b8 ca       	vfmadd231ps ymm9,ymm1,ymm10
  405cb0:	c4 41 7c 10 60 40    	vmovups ymm12,YMMWORD PTR [r8+0x40]
  405cb6:	c5 7d 6f 2d e2 be 00 	vmovdqa ymm13,YMMWORD PTR [rip+0xbee2]        # 411ba0 <variants+0x480>
  405cbd:	00 
  405cbe:	c5 7c 29 8c 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm9
  405cc5:	00 00 
  405cc7:	c4 62 7d 18 49 fc    	vbroadcastss ymm9,DWORD PTR [rcx-0x4]
  405ccd:	c4 c2 75 b8 f1       	vfmadd231ps ymm6,ymm1,ymm9
  405cd2:	c5 fc 29 b4 24 e8 00 	vmovaps YMMWORD PTR [rsp+0xe8],ymm6
  405cd9:	00 00 
  405cdb:	c4 c2 7d 18 71 fc    	vbroadcastss ymm6,DWORD PTR [r9-0x4]
  405ce1:	c5 7c 29 bc 24 88 00 	vmovaps YMMWORD PTR [rsp+0x88],ymm15
  405ce8:	00 00 
  405cea:	c4 e2 7d 98 ce       	vfmadd132ps ymm1,ymm0,ymm6
  405cef:	c5 fc 29 8c 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm1
  405cf6:	00 00 
  405cf8:	c4 c1 7c 10 48 60    	vmovups ymm1,YMMWORD PTR [r8+0x60]
  405cfe:	c5 9c c6 c1 88       	vshufps ymm0,ymm12,ymm1,0x88
  405d03:	c4 e2 15 16 c0       	vpermps ymm0,ymm13,ymm0
  405d08:	c4 42 7d b8 f7       	vfmadd231ps ymm14,ymm0,ymm15
  405d0d:	c5 7c 28 7c 24 48    	vmovaps ymm15,YMMWORD PTR [rsp+0x48]
  405d13:	c5 9c c6 c9 dd       	vshufps ymm1,ymm12,ymm1,0xdd
  405d18:	c4 62 7d b8 bc 24 a8 	vfmadd231ps ymm15,ymm0,YMMWORD PTR [rsp+0x1a8]
  405d1f:	01 00 00 
  405d22:	c4 e2 15 16 c9       	vpermps ymm1,ymm13,ymm1
  405d27:	c5 7c 28 ac 24 08 01 	vmovaps ymm13,YMMWORD PTR [rsp+0x108]
  405d2e:	00 00 
  405d30:	c4 62 75 b8 f4       	vfmadd231ps ymm14,ymm1,ymm4
  405d35:	c4 62 7d b8 ac 24 c8 	vfmadd231ps ymm13,ymm0,YMMWORD PTR [rsp+0x1c8]
  405d3c:	01 00 00 
  405d3f:	c4 41 7c 28 e7       	vmovaps ymm12,ymm15
  405d44:	c5 7c 28 7c 24 28    	vmovaps ymm15,YMMWORD PTR [rsp+0x28]
  405d4a:	c4 62 75 b8 e2       	vfmadd231ps ymm12,ymm1,ymm2
  405d4f:	c4 62 7d b8 fd       	vfmadd231ps ymm15,ymm0,ymm5
  405d54:	c4 62 75 b8 eb       	vfmadd231ps ymm13,ymm1,ymm3
  405d59:	c4 e2 3d 16 c0       	vpermps ymm0,ymm8,ymm0
  405d5e:	c4 c2 05 98 cb       	vfmadd132ps ymm1,ymm15,ymm11
  405d63:	c4 42 7d 18 b8 80 00 	vbroadcastss ymm15,DWORD PTR [r8+0x80]
  405d6a:	00 00 
  405d6c:	c4 c3 7d 0c c7 80    	vblendps ymm0,ymm0,ymm15,0x80
  405d72:	c4 42 7d b8 ea       	vfmadd231ps ymm13,ymm0,ymm10
  405d77:	c4 62 7d b8 f7       	vfmadd231ps ymm14,ymm0,ymm7
  405d7c:	c5 7c 28 bc 24 c8 01 	vmovaps ymm15,YMMWORD PTR [rsp+0x1c8]
  405d83:	00 00 
  405d85:	c5 7c 29 ac 24 a8 00 	vmovaps YMMWORD PTR [rsp+0xa8],ymm13
  405d8c:	00 00 
  405d8e:	c4 41 7c 28 ec       	vmovaps ymm13,ymm12
  405d93:	c4 42 7d b8 e9       	vfmadd231ps ymm13,ymm0,ymm9
  405d98:	c4 e2 75 98 c6       	vfmadd132ps ymm0,ymm1,ymm6
  405d9d:	c4 41 7c 10 a0 80 00 	vmovups ymm12,YMMWORD PTR [r8+0x80]
  405da4:	00 00 
  405da6:	c4 c1 7c 10 88 a0 00 	vmovups ymm1,YMMWORD PTR [r8+0xa0]
  405dad:	00 00 
  405daf:	c5 7c 29 ac 24 08 01 	vmovaps YMMWORD PTR [rsp+0x108],ymm13
  405db6:	00 00 
  405db8:	c5 7d 6f 2d e0 bd 00 	vmovdqa ymm13,YMMWORD PTR [rip+0xbde0]        # 411ba0 <variants+0x480>
  405dbf:	00 
  405dc0:	c5 fc 29 84 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm0
  405dc7:	00 00 
  405dc9:	c5 9c c6 c1 88       	vshufps ymm0,ymm12,ymm1,0x88
  405dce:	c5 9c c6 c9 dd       	vshufps ymm1,ymm12,ymm1,0xdd
  405dd3:	c4 e2 15 16 c0       	vpermps ymm0,ymm13,ymm0
  405dd8:	c4 e2 15 16 c9       	vpermps ymm1,ymm13,ymm1
  405ddd:	c5 7c 28 a4 24 a8 01 	vmovaps ymm12,YMMWORD PTR [rsp+0x1a8]
  405de4:	00 00 
  405de6:	c5 7c 28 ac 24 88 00 	vmovaps ymm13,YMMWORD PTR [rsp+0x88]
  405ded:	00 00 
  405def:	c4 e2 7d a8 6c 24 c8 	vfmadd213ps ymm5,ymm0,YMMWORD PTR [rsp-0x38]
  405df6:	c4 62 7d a8 ac 24 c8 	vfmadd213ps ymm13,ymm0,YMMWORD PTR [rsp+0xc8]
  405dfd:	00 00 00 
  405e00:	c4 62 7d a8 7c 24 08 	vfmadd213ps ymm15,ymm0,YMMWORD PTR [rsp+0x8]
  405e07:	c4 62 7d a8 64 24 e8 	vfmadd213ps ymm12,ymm0,YMMWORD PTR [rsp-0x18]
  405e0e:	c4 e2 3d 16 c0       	vpermps ymm0,ymm8,ymm0
  405e13:	c4 e2 15 98 e1       	vfmadd132ps ymm4,ymm13,ymm1
  405e18:	c4 e2 05 98 d9       	vfmadd132ps ymm3,ymm15,ymm1
  405e1d:	c4 e2 1d 98 d1       	vfmadd132ps ymm2,ymm12,ymm1
  405e22:	c4 c2 55 98 cb       	vfmadd132ps ymm1,ymm5,ymm11
  405e27:	c4 c2 7d 18 a8 c0 00 	vbroadcastss ymm5,DWORD PTR [r8+0xc0]
  405e2e:	00 00 
  405e30:	49 01 d0             	add    r8,rdx
  405e33:	c4 e3 7d 0c c5 80    	vblendps ymm0,ymm0,ymm5,0x80
  405e39:	c4 e2 5d 98 f8       	vfmadd132ps ymm7,ymm4,ymm0
  405e3e:	c4 62 65 98 d0       	vfmadd132ps ymm10,ymm3,ymm0
  405e43:	c4 62 6d 98 c8       	vfmadd132ps ymm9,ymm2,ymm0
  405e48:	c4 e2 75 98 c6       	vfmadd132ps ymm0,ymm1,ymm6
  405e4d:	c5 fc 29 bc 24 c8 01 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm7
  405e54:	00 00 
  405e56:	c5 7c 29 94 24 c8 00 	vmovaps YMMWORD PTR [rsp+0xc8],ymm10
  405e5d:	00 00 
  405e5f:	c5 7c 29 8c 24 a8 01 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm9
  405e66:	00 00 
  405e68:	c5 fc 29 84 24 88 00 	vmovaps YMMWORD PTR [rsp+0x88],ymm0
  405e6f:	00 00 
  405e71:	48 39 c6             	cmp    rsi,rax
  405e74:	0f 85 be f7 ff ff    	jne    405638 <reuse_o4_v3+0x128>
  405e7a:	c5 7c 29 f2          	vmovaps ymm2,ymm14
  405e7e:	c5 fc 28 9c 24 88 01 	vmovaps ymm3,YMMWORD PTR [rsp+0x188]
  405e85:	00 00 
  405e87:	c5 fc 28 a4 24 68 01 	vmovaps ymm4,YMMWORD PTR [rsp+0x168]
  405e8e:	00 00 
  405e90:	c5 fc 11 1b          	vmovups YMMWORD PTR [rbx],ymm3
  405e94:	c5 fc 28 9c 24 c8 01 	vmovaps ymm3,YMMWORD PTR [rsp+0x1c8]
  405e9b:	00 00 
  405e9d:	c5 fc 11 63 60       	vmovups YMMWORD PTR [rbx+0x60],ymm4
  405ea2:	c5 fc 11 5b 40       	vmovups YMMWORD PTR [rbx+0x40],ymm3
  405ea7:	c5 fc 28 a4 24 c8 00 	vmovaps ymm4,YMMWORD PTR [rsp+0xc8]
  405eae:	00 00 
  405eb0:	c5 fc 28 9c 24 a8 00 	vmovaps ymm3,YMMWORD PTR [rsp+0xa8]
  405eb7:	00 00 
  405eb9:	c5 fc 11 a3 a0 00 00 	vmovups YMMWORD PTR [rbx+0xa0],ymm4
  405ec0:	00 
  405ec1:	c5 fc 11 9b 80 00 00 	vmovups YMMWORD PTR [rbx+0x80],ymm3
  405ec8:	00 
  405ec9:	c5 fc 28 a4 24 08 01 	vmovaps ymm4,YMMWORD PTR [rsp+0x108]
  405ed0:	00 00 
  405ed2:	c5 fc 28 9c 24 e8 00 	vmovaps ymm3,YMMWORD PTR [rsp+0xe8]
  405ed9:	00 00 
  405edb:	c5 fc 11 a3 e0 00 00 	vmovups YMMWORD PTR [rbx+0xe0],ymm4
  405ee2:	00 
  405ee3:	c5 fc 11 9b c0 00 00 	vmovups YMMWORD PTR [rbx+0xc0],ymm3
  405eea:	00 
  405eeb:	c5 fc 28 a4 24 48 01 	vmovaps ymm4,YMMWORD PTR [rsp+0x148]
  405ef2:	00 00 
  405ef4:	c5 fc 28 9c 24 a8 01 	vmovaps ymm3,YMMWORD PTR [rsp+0x1a8]
  405efb:	00 00 
  405efd:	c5 fc 11 a3 20 01 00 	vmovups YMMWORD PTR [rbx+0x120],ymm4
  405f04:	00 
  405f05:	c5 fc 11 9b 00 01 00 	vmovups YMMWORD PTR [rbx+0x100],ymm3
  405f0c:	00 
  405f0d:	c5 fc 28 a4 24 88 00 	vmovaps ymm4,YMMWORD PTR [rsp+0x88]
  405f14:	00 00 
  405f16:	c5 fc 28 9c 24 28 01 	vmovaps ymm3,YMMWORD PTR [rsp+0x128]
  405f1d:	00 00 
  405f1f:	c5 fc 11 53 20       	vmovups YMMWORD PTR [rbx+0x20],ymm2
  405f24:	c5 fc 11 9b 40 01 00 	vmovups YMMWORD PTR [rbx+0x140],ymm3
  405f2b:	00 
  405f2c:	c5 fc 11 a3 60 01 00 	vmovups YMMWORD PTR [rbx+0x160],ymm4
  405f33:	00 
  405f34:	48 81 c3 80 01 00 00 	add    rbx,0x180
  405f3b:	4d 01 f4             	add    r12,r14
  405f3e:	4d 01 f5             	add    r13,r14
  405f41:	4c 01 f6             	add    rsi,r14
  405f44:	48 39 5c 24 c0       	cmp    QWORD PTR [rsp-0x40],rbx
  405f49:	0f 85 51 f6 ff ff    	jne    4055a0 <reuse_o4_v3+0x90>
  405f4f:	c5 f8 77             	vzeroupper 
  405f52:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  405f56:	5b                   	pop    rbx
  405f57:	41 5c                	pop    r12
  405f59:	41 5d                	pop    r13
  405f5b:	41 5e                	pop    r14
  405f5d:	41 5f                	pop    r15
  405f5f:	5d                   	pop    rbp
  405f60:	c3                   	ret    
  405f61:	c5 d8 57 e4          	vxorps xmm4,xmm4,xmm4
  405f65:	c5 fc 29 a4 24 88 00 	vmovaps YMMWORD PTR [rsp+0x88],ymm4
  405f6c:	00 00 
  405f6e:	c5 fc 29 a4 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm4
  405f75:	00 00 
  405f77:	c5 fc 29 a4 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm4
  405f7e:	00 00 
  405f80:	c5 fc 29 a4 24 a8 01 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm4
  405f87:	00 00 
  405f89:	c5 fc 29 a4 24 08 01 	vmovaps YMMWORD PTR [rsp+0x108],ymm4
  405f90:	00 00 
  405f92:	c5 fc 29 a4 24 e8 00 	vmovaps YMMWORD PTR [rsp+0xe8],ymm4
  405f99:	00 00 
  405f9b:	c5 fc 28 d4          	vmovaps ymm2,ymm4
  405f9f:	c5 fc 29 a4 24 c8 00 	vmovaps YMMWORD PTR [rsp+0xc8],ymm4
  405fa6:	00 00 
  405fa8:	c5 fc 29 a4 24 a8 00 	vmovaps YMMWORD PTR [rsp+0xa8],ymm4
  405faf:	00 00 
  405fb1:	c5 fc 29 a4 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm4
  405fb8:	00 00 
  405fba:	c5 fc 29 a4 24 c8 01 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm4
  405fc1:	00 00 
  405fc3:	c5 fc 29 a4 24 88 01 	vmovaps YMMWORD PTR [rsp+0x188],ymm4
  405fca:	00 00 
  405fcc:	e9 ad fe ff ff       	jmp    405e7e <reuse_o4_v3+0x96e>
  405fd1:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  405fd8:	00 00 00 00 
  405fdc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000000405fe0 <reuse_swizzle_o4_v3>:
  405fe0:	55                   	push   rbp
  405fe1:	48 89 e5             	mov    rbp,rsp
  405fe4:	41 57                	push   r15
  405fe6:	41 56                	push   r14
  405fe8:	41 55                	push   r13
  405fea:	41 54                	push   r12
  405fec:	53                   	push   rbx
  405fed:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  405ff1:	48 81 ec a8 01 00 00 	sub    rsp,0x1a8
  405ff8:	48 89 7c 24 a0       	mov    QWORD PTR [rsp-0x60],rdi
  405ffd:	89 4c 24 bc          	mov    DWORD PTR [rsp-0x44],ecx
  406001:	45 85 c0             	test   r8d,r8d
  406004:	0f 8e 75 09 00 00    	jle    40697f <reuse_swizzle_o4_v3+0x99f>
  40600a:	48 63 c1             	movsxd rax,ecx
  40600d:	4c 8d 3c c0          	lea    r15,[rax+rax*8]
  406011:	8d 40 ff             	lea    eax,[rax-0x1]
  406014:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  406018:	4e 8d 2c fe          	lea    r13,[rsi+r15*8]
  40601c:	49 89 f4             	mov    r12,rsi
  40601f:	48 8d 74 86 24       	lea    rsi,[rsi+rax*4+0x24]
  406024:	41 8d 40 ff          	lea    eax,[r8-0x1]
  406028:	c1 e8 02             	shr    eax,0x2
  40602b:	48 8d 04 40          	lea    rax,[rax+rax*2]
  40602f:	48 89 d3             	mov    rbx,rdx
  406032:	48 c1 e0 07          	shl    rax,0x7
  406036:	48 8d 84 03 80 01 00 	lea    rax,[rbx+rax*1+0x180]
  40603d:	00 
  40603e:	48 89 44 24 c0       	mov    QWORD PTR [rsp-0x40],rax
  406043:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  406047:	49 63 d1             	movsxd rdx,r9d
  40604a:	48 c1 e0 02          	shl    rax,0x2
  40604e:	48 01 c7             	add    rdi,rax
  406051:	48 0f af d0          	imul   rdx,rax
  406055:	48 01 f8             	add    rax,rdi
  406058:	48 89 7c 24 a8       	mov    QWORD PTR [rsp-0x58],rdi
  40605d:	48 89 44 24 b0       	mov    QWORD PTR [rsp-0x50],rax
  406062:	4d 89 fe             	mov    r14,r15
  406065:	49 c1 e6 04          	shl    r14,0x4
  406069:	49 c1 e7 02          	shl    r15,0x2
  40606d:	0f 1f 00             	nop    DWORD PTR [rax]
  406070:	8b 44 24 bc          	mov    eax,DWORD PTR [rsp-0x44]
  406074:	85 c0                	test   eax,eax
  406076:	0f 8e 12 09 00 00    	jle    40698e <reuse_swizzle_o4_v3+0x9ae>
  40607c:	c5 c8 57 f6          	vxorps xmm6,xmm6,xmm6
  406080:	4c 8b 5c 24 a0       	mov    r11,QWORD PTR [rsp-0x60]
  406085:	4c 8b 44 24 b0       	mov    r8,QWORD PTR [rsp-0x50]
  40608a:	48 8b 7c 24 a8       	mov    rdi,QWORD PTR [rsp-0x58]
  40608f:	4f 8d 14 27          	lea    r10,[r15+r12*1]
  406093:	4f 8d 0c 2f          	lea    r9,[r15+r13*1]
  406097:	4c 89 e9             	mov    rcx,r13
  40609a:	4c 89 e0             	mov    rax,r12
  40609d:	c5 fc 29 74 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm6
  4060a3:	c5 fc 29 74 24 68    	vmovaps YMMWORD PTR [rsp+0x68],ymm6
  4060a9:	c5 fc 29 b4 24 e8 00 	vmovaps YMMWORD PTR [rsp+0xe8],ymm6
  4060b0:	00 00 
  4060b2:	c5 fc 29 b4 24 c8 00 	vmovaps YMMWORD PTR [rsp+0xc8],ymm6
  4060b9:	00 00 
  4060bb:	c5 fc 29 b4 24 a8 00 	vmovaps YMMWORD PTR [rsp+0xa8],ymm6
  4060c2:	00 00 
  4060c4:	c5 fc 29 b4 24 88 00 	vmovaps YMMWORD PTR [rsp+0x88],ymm6
  4060cb:	00 00 
  4060cd:	c5 fc 29 74 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm6
  4060d3:	c5 fc 29 74 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm6
  4060d9:	c5 fc 29 b4 24 08 01 	vmovaps YMMWORD PTR [rsp+0x108],ymm6
  4060e0:	00 00 
  4060e2:	c5 fc 29 b4 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm6
  4060e9:	00 00 
  4060eb:	c5 fc 29 b4 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm6
  4060f2:	00 00 
  4060f4:	c5 fc 29 b4 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm6
  4060fb:	00 00 
  4060fd:	0f 1f 00             	nop    DWORD PTR [rax]
  406100:	c4 e2 7d 18 31       	vbroadcastss ymm6,DWORD PTR [rcx]
  406105:	c4 c1 7c 10 43 20    	vmovups ymm0,YMMWORD PTR [r11+0x20]
  40610b:	c4 c1 7c 10 0b       	vmovups ymm1,YMMWORD PTR [r11]
  406110:	c5 fc 28 9c 24 88 00 	vmovaps ymm3,YMMWORD PTR [rsp+0x88]
  406117:	00 00 
  406119:	c4 62 7d 18 38       	vbroadcastss ymm15,DWORD PTR [rax]
  40611e:	c5 7c 28 8c 24 68 01 	vmovaps ymm9,YMMWORD PTR [rsp+0x168]
  406125:	00 00 
  406127:	c4 42 7d 18 22       	vbroadcastss ymm12,DWORD PTR [r10]
  40612c:	c4 c2 7d 18 21       	vbroadcastss ymm4,DWORD PTR [r9]
  406131:	c5 f4 c6 f8 88       	vshufps ymm7,ymm1,ymm0,0x88
  406136:	c5 7c 28 ac 24 08 01 	vmovaps ymm13,YMMWORD PTR [rsp+0x108]
  40613d:	00 00 
  40613f:	c5 f4 c6 c8 dd       	vshufps ymm1,ymm1,ymm0,0xdd
  406144:	c4 e2 45 b8 de       	vfmadd231ps ymm3,ymm7,ymm6
  406149:	c5 fc 28 84 24 e8 00 	vmovaps ymm0,YMMWORD PTR [rsp+0xe8]
  406150:	00 00 
  406152:	c4 42 45 b8 cf       	vfmadd231ps ymm9,ymm7,ymm15
  406157:	c4 e2 45 b8 c4       	vfmadd231ps ymm0,ymm7,ymm4
  40615c:	c4 42 45 b8 ec       	vfmadd231ps ymm13,ymm7,ymm12
  406161:	c5 fc 29 a4 24 88 01 	vmovaps YMMWORD PTR [rsp+0x188],ymm4
  406168:	00 00 
  40616a:	c4 e2 7d 18 68 04    	vbroadcastss ymm5,DWORD PTR [rax+0x4]
  406170:	c4 42 7d 18 59 04    	vbroadcastss ymm11,DWORD PTR [r9+0x4]
  406176:	c4 c2 7d 18 62 04    	vbroadcastss ymm4,DWORD PTR [r10+0x4]
  40617c:	c5 7c 29 e2          	vmovaps ymm2,ymm12
  406180:	c5 7c 28 e3          	vmovaps ymm12,ymm3
  406184:	c4 e2 7d 18 59 04    	vbroadcastss ymm3,DWORD PTR [rcx+0x4]
  40618a:	c4 62 75 b8 cd       	vfmadd231ps ymm9,ymm1,ymm5
  40618f:	c4 62 75 b8 e3       	vfmadd231ps ymm12,ymm1,ymm3
  406194:	c4 62 75 b8 ec       	vfmadd231ps ymm13,ymm1,ymm4
  406199:	c4 c2 7d 98 cb       	vfmadd132ps ymm1,ymm0,ymm11
  40619e:	c5 fd 6f 05 5a ba 00 	vmovdqa ymm0,YMMWORD PTR [rip+0xba5a]        # 411c00 <variants+0x4e0>
  4061a5:	00 
  4061a6:	c4 42 7d 18 43 40    	vbroadcastss ymm8,DWORD PTR [r11+0x40]
  4061ac:	c4 62 7d 18 50 08    	vbroadcastss ymm10,DWORD PTR [rax+0x8]
  4061b2:	c4 e2 7d 16 c7       	vpermps ymm0,ymm0,ymm7
  4061b7:	c4 c3 7d 0c c0 80    	vblendps ymm0,ymm0,ymm8,0x80
  4061bd:	c4 42 7d b8 ca       	vfmadd231ps ymm9,ymm0,ymm10
  4061c2:	c5 7c 29 e7          	vmovaps ymm7,ymm12
  4061c6:	c4 41 7c 10 63 40    	vmovups ymm12,YMMWORD PTR [r11+0x40]
  4061cc:	c5 7c 28 b4 24 48 01 	vmovaps ymm14,YMMWORD PTR [rsp+0x148]
  4061d3:	00 00 
  4061d5:	48 83 c0 24          	add    rax,0x24
  4061d9:	c5 7c 29 8c 24 08 01 	vmovaps YMMWORD PTR [rsp+0x108],ymm9
  4061e0:	00 00 
  4061e2:	c4 42 7d 18 4a 08    	vbroadcastss ymm9,DWORD PTR [r10+0x8]
  4061e8:	48 83 c1 24          	add    rcx,0x24
  4061ec:	c4 42 7d b8 e9       	vfmadd231ps ymm13,ymm0,ymm9
  4061f1:	49 83 c2 24          	add    r10,0x24
  4061f5:	49 83 c1 24          	add    r9,0x24
  4061f9:	c5 7c 29 ac 24 e8 00 	vmovaps YMMWORD PTR [rsp+0xe8],ymm13
  406200:	00 00 
  406202:	c4 62 7d 18 41 e4    	vbroadcastss ymm8,DWORD PTR [rcx-0x1c]
  406208:	c5 7c 28 6c 24 28    	vmovaps ymm13,YMMWORD PTR [rsp+0x28]
  40620e:	c4 c2 7d b8 f8       	vfmadd231ps ymm7,ymm0,ymm8
  406213:	c5 fc 29 bc 24 88 00 	vmovaps YMMWORD PTR [rsp+0x88],ymm7
  40621a:	00 00 
  40621c:	c4 c2 7d 18 79 e4    	vbroadcastss ymm7,DWORD PTR [r9-0x1c]
  406222:	c5 fc 29 94 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm2
  406229:	00 00 
  40622b:	c4 e2 75 98 c7       	vfmadd132ps ymm0,ymm1,ymm7
  406230:	c4 c1 7c 10 4b 60    	vmovups ymm1,YMMWORD PTR [r11+0x60]
  406236:	c5 7c 29 bc 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm15
  40623d:	00 00 
  40623f:	c5 fc 29 44 24 e8    	vmovaps YMMWORD PTR [rsp-0x18],ymm0
  406245:	c5 9c c6 c1 88       	vshufps ymm0,ymm12,ymm1,0x88
  40624a:	c5 9c c6 c9 dd       	vshufps ymm1,ymm12,ymm1,0xdd
  40624f:	c5 7c 28 a4 24 a8 00 	vmovaps ymm12,YMMWORD PTR [rsp+0xa8]
  406256:	00 00 
  406258:	c4 42 7d b8 f7       	vfmadd231ps ymm14,ymm0,ymm15
  40625d:	c4 62 7d b8 e6       	vfmadd231ps ymm12,ymm0,ymm6
  406262:	c5 7c 28 7c 24 68    	vmovaps ymm15,YMMWORD PTR [rsp+0x68]
  406268:	c4 62 7d b8 ea       	vfmadd231ps ymm13,ymm0,ymm2
  40626d:	c4 62 7d b8 bc 24 88 	vfmadd231ps ymm15,ymm0,YMMWORD PTR [rsp+0x188]
  406274:	01 00 00 
  406277:	c5 fd 6f 15 81 b9 00 	vmovdqa ymm2,YMMWORD PTR [rip+0xb981]        # 411c00 <variants+0x4e0>
  40627e:	00 
  40627f:	c4 62 75 b8 e3       	vfmadd231ps ymm12,ymm1,ymm3
  406284:	c4 62 75 b8 f5       	vfmadd231ps ymm14,ymm1,ymm5
  406289:	c4 62 75 b8 ec       	vfmadd231ps ymm13,ymm1,ymm4
  40628e:	c4 c2 05 98 cb       	vfmadd132ps ymm1,ymm15,ymm11
  406293:	c4 42 7d 18 bb 80 00 	vbroadcastss ymm15,DWORD PTR [r11+0x80]
  40629a:	00 00 
  40629c:	c4 e2 6d 16 c0       	vpermps ymm0,ymm2,ymm0
  4062a1:	c4 c3 7d 0c c7 80    	vblendps ymm0,ymm0,ymm15,0x80
  4062a7:	c4 42 7d b8 e0       	vfmadd231ps ymm12,ymm0,ymm8
  4062ac:	c4 42 7d b8 f2       	vfmadd231ps ymm14,ymm0,ymm10
  4062b1:	c4 42 7d b8 e9       	vfmadd231ps ymm13,ymm0,ymm9
  4062b6:	c4 e2 75 98 c7       	vfmadd132ps ymm0,ymm1,ymm7
  4062bb:	c4 c1 7c 10 8b a0 00 	vmovups ymm1,YMMWORD PTR [r11+0xa0]
  4062c2:	00 00 
  4062c4:	c5 7c 29 a4 24 a8 00 	vmovaps YMMWORD PTR [rsp+0xa8],ymm12
  4062cb:	00 00 
  4062cd:	c4 41 7c 10 a3 80 00 	vmovups ymm12,YMMWORD PTR [r11+0x80]
  4062d4:	00 00 
  4062d6:	c5 fc 28 94 24 88 01 	vmovaps ymm2,YMMWORD PTR [rsp+0x188]
  4062dd:	00 00 
  4062df:	c5 fc 29 44 24 68    	vmovaps YMMWORD PTR [rsp+0x68],ymm0
  4062e5:	c5 9c c6 c1 88       	vshufps ymm0,ymm12,ymm1,0x88
  4062ea:	c5 9c c6 c9 dd       	vshufps ymm1,ymm12,ymm1,0xdd
  4062ef:	c5 7c 28 a4 24 48 01 	vmovaps ymm12,YMMWORD PTR [rsp+0x148]
  4062f6:	00 00 
  4062f8:	c5 7c 28 bc 24 68 01 	vmovaps ymm15,YMMWORD PTR [rsp+0x168]
  4062ff:	00 00 
  406301:	c4 62 7d a8 64 24 48 	vfmadd213ps ymm12,ymm0,YMMWORD PTR [rsp+0x48]
  406308:	c4 62 7d a8 bc 24 28 	vfmadd213ps ymm15,ymm0,YMMWORD PTR [rsp+0x128]
  40630f:	01 00 00 
  406312:	c4 e2 7d a8 b4 24 c8 	vfmadd213ps ymm6,ymm0,YMMWORD PTR [rsp+0xc8]
  406319:	00 00 00 
  40631c:	c4 e2 7d a8 54 24 08 	vfmadd213ps ymm2,ymm0,YMMWORD PTR [rsp+0x8]
  406323:	c4 e2 1d 98 e1       	vfmadd132ps ymm4,ymm12,ymm1
  406328:	c4 e2 05 98 e9       	vfmadd132ps ymm5,ymm15,ymm1
  40632d:	c4 e2 75 b8 f3       	vfmadd231ps ymm6,ymm1,ymm3
  406332:	c4 c2 6d 98 cb       	vfmadd132ps ymm1,ymm2,ymm11
  406337:	c5 fd 6f 1d c1 b8 00 	vmovdqa ymm3,YMMWORD PTR [rip+0xb8c1]        # 411c00 <variants+0x4e0>
  40633e:	00 
  40633f:	c4 c2 7d 18 93 c0 00 	vbroadcastss ymm2,DWORD PTR [r11+0xc0]
  406346:	00 00 
  406348:	c4 e2 65 16 c0       	vpermps ymm0,ymm3,ymm0
  40634d:	c4 e3 7d 0c c2 80    	vblendps ymm0,ymm0,ymm2,0x80
  406353:	c5 7c 29 cb          	vmovaps ymm3,ymm9
  406357:	c4 e2 5d 98 d8       	vfmadd132ps ymm3,ymm4,ymm0
  40635c:	c5 7c 29 d2          	vmovaps ymm2,ymm10
  406360:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  406364:	c4 e2 55 98 d0       	vfmadd132ps ymm2,ymm5,ymm0
  406369:	c4 62 4d 98 c0       	vfmadd132ps ymm8,ymm6,ymm0
  40636e:	c4 e2 75 98 e7       	vfmadd132ps ymm4,ymm1,ymm7
  406373:	c5 fc 29 9c 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm3
  40637a:	00 00 
  40637c:	c5 fc 10 47 20       	vmovups ymm0,YMMWORD PTR [rdi+0x20]
  406381:	c5 fc 29 94 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm2
  406388:	00 00 
  40638a:	c5 7c 29 84 24 c8 00 	vmovaps YMMWORD PTR [rsp+0xc8],ymm8
  406391:	00 00 
  406393:	c5 fc 29 64 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm4
  406399:	c4 e2 7d 18 58 e8    	vbroadcastss ymm3,DWORD PTR [rax-0x18]
  40639f:	c5 fc 10 0f          	vmovups ymm1,YMMWORD PTR [rdi]
  4063a3:	c5 fc 29 9c 24 88 01 	vmovaps YMMWORD PTR [rsp+0x188],ymm3
  4063aa:	00 00 
  4063ac:	c4 c2 7d 18 62 e8    	vbroadcastss ymm4,DWORD PTR [r10-0x18]
  4063b2:	c5 fc 28 ac 24 e8 00 	vmovaps ymm5,YMMWORD PTR [rsp+0xe8]
  4063b9:	00 00 
  4063bb:	c5 f4 c6 f0 88       	vshufps ymm6,ymm1,ymm0,0x88
  4063c0:	c4 e2 4d b8 ec       	vfmadd231ps ymm5,ymm6,ymm4
  4063c5:	c5 7c 28 9c 24 08 01 	vmovaps ymm11,YMMWORD PTR [rsp+0x108]
  4063cc:	00 00 
  4063ce:	c5 f4 c6 c8 dd       	vshufps ymm1,ymm1,ymm0,0xdd
  4063d3:	c4 62 4d b8 db       	vfmadd231ps ymm11,ymm6,ymm3
  4063d8:	c4 62 7d 18 41 e8    	vbroadcastss ymm8,DWORD PTR [rcx-0x18]
  4063de:	c4 c2 7d 18 79 e8    	vbroadcastss ymm7,DWORD PTR [r9-0x18]
  4063e4:	c5 7c 28 d5          	vmovaps ymm10,ymm5
  4063e8:	c5 fc 28 44 24 e8    	vmovaps ymm0,YMMWORD PTR [rsp-0x18]
  4063ee:	c5 fc 28 ac 24 88 00 	vmovaps ymm5,YMMWORD PTR [rsp+0x88]
  4063f5:	00 00 
  4063f7:	c5 fc 28 dc          	vmovaps ymm3,ymm4
  4063fb:	c4 e2 4d b8 c7       	vfmadd231ps ymm0,ymm6,ymm7
  406400:	c4 e2 7d 18 60 ec    	vbroadcastss ymm4,DWORD PTR [rax-0x14]
  406406:	c4 c2 4d b8 e8       	vfmadd231ps ymm5,ymm6,ymm8
  40640b:	c4 c2 7d 18 52 ec    	vbroadcastss ymm2,DWORD PTR [r10-0x14]
  406411:	c4 62 75 b8 dc       	vfmadd231ps ymm11,ymm1,ymm4
  406416:	c5 fc 29 94 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm2
  40641d:	00 00 
  40641f:	c4 42 7d 18 49 ec    	vbroadcastss ymm9,DWORD PTR [r9-0x14]
  406425:	c4 62 75 b8 d2       	vfmadd231ps ymm10,ymm1,ymm2
  40642a:	c5 7d 6f 3d ce b7 00 	vmovdqa ymm15,YMMWORD PTR [rip+0xb7ce]        # 411c00 <variants+0x4e0>
  406431:	00 
  406432:	c4 e2 7d 18 51 ec    	vbroadcastss ymm2,DWORD PTR [rcx-0x14]
  406438:	c4 62 7d 18 67 40    	vbroadcastss ymm12,DWORD PTR [rdi+0x40]
  40643e:	c4 e2 75 b8 ea       	vfmadd231ps ymm5,ymm1,ymm2
  406443:	c4 c2 7d 98 c9       	vfmadd132ps ymm1,ymm0,ymm9
  406448:	c4 e2 05 16 c6       	vpermps ymm0,ymm15,ymm6
  40644d:	c4 62 7d 18 78 f0    	vbroadcastss ymm15,DWORD PTR [rax-0x10]
  406453:	c4 c3 7d 0c c4 80    	vblendps ymm0,ymm0,ymm12,0x80
  406459:	c4 42 7d b8 df       	vfmadd231ps ymm11,ymm0,ymm15
  40645e:	c5 7c 29 d6          	vmovaps ymm6,ymm10
  406462:	c5 7c 10 57 40       	vmovups ymm10,YMMWORD PTR [rdi+0x40]
  406467:	c5 7c 28 a4 24 a8 00 	vmovaps ymm12,YMMWORD PTR [rsp+0xa8]
  40646e:	00 00 
  406470:	49 01 d3             	add    r11,rdx
  406473:	c5 7c 29 9c 24 e8 00 	vmovaps YMMWORD PTR [rsp+0xe8],ymm11
  40647a:	00 00 
  40647c:	c4 42 7d 18 5a f0    	vbroadcastss ymm11,DWORD PTR [r10-0x10]
  406482:	c4 c2 7d b8 f3       	vfmadd231ps ymm6,ymm0,ymm11
  406487:	c5 fc 29 b4 24 88 00 	vmovaps YMMWORD PTR [rsp+0x88],ymm6
  40648e:	00 00 
  406490:	c4 e2 7d 18 71 f0    	vbroadcastss ymm6,DWORD PTR [rcx-0x10]
  406496:	c4 e2 7d b8 ee       	vfmadd231ps ymm5,ymm0,ymm6
  40649b:	c5 fc 29 6c 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm5
  4064a1:	c4 c2 7d 18 69 f0    	vbroadcastss ymm5,DWORD PTR [r9-0x10]
  4064a7:	c5 fc 29 9c 24 08 01 	vmovaps YMMWORD PTR [rsp+0x108],ymm3
  4064ae:	00 00 
  4064b0:	c4 e2 75 98 c5       	vfmadd132ps ymm0,ymm1,ymm5
  4064b5:	c5 fc 10 4f 60       	vmovups ymm1,YMMWORD PTR [rdi+0x60]
  4064ba:	c5 fc 29 44 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm0
  4064c0:	c5 ac c6 c1 88       	vshufps ymm0,ymm10,ymm1,0x88
  4064c5:	c5 ac c6 c9 dd       	vshufps ymm1,ymm10,ymm1,0xdd
  4064ca:	c5 7c 28 54 24 68    	vmovaps ymm10,YMMWORD PTR [rsp+0x68]
  4064d0:	c4 62 7d b8 eb       	vfmadd231ps ymm13,ymm0,ymm3
  4064d5:	c4 62 7d b8 d7       	vfmadd231ps ymm10,ymm0,ymm7
  4064da:	c4 62 7d b8 b4 24 88 	vfmadd231ps ymm14,ymm0,YMMWORD PTR [rsp+0x188]
  4064e1:	01 00 00 
  4064e4:	c4 42 7d b8 e0       	vfmadd231ps ymm12,ymm0,ymm8
  4064e9:	c5 fd 6f 1d 0f b7 00 	vmovdqa ymm3,YMMWORD PTR [rip+0xb70f]        # 411c00 <variants+0x4e0>
  4064f0:	00 
  4064f1:	c4 62 75 b8 ac 24 68 	vfmadd231ps ymm13,ymm1,YMMWORD PTR [rsp+0x168]
  4064f8:	01 00 00 
  4064fb:	c4 e2 65 16 c0       	vpermps ymm0,ymm3,ymm0
  406500:	c4 62 75 b8 f4       	vfmadd231ps ymm14,ymm1,ymm4
  406505:	c4 62 75 b8 e2       	vfmadd231ps ymm12,ymm1,ymm2
  40650a:	c4 c2 2d 98 c9       	vfmadd132ps ymm1,ymm10,ymm9
  40650f:	c4 62 7d 18 97 80 00 	vbroadcastss ymm10,DWORD PTR [rdi+0x80]
  406516:	00 00 
  406518:	c4 c3 7d 0c c2 80    	vblendps ymm0,ymm0,ymm10,0x80
  40651e:	c4 42 7d b8 eb       	vfmadd231ps ymm13,ymm0,ymm11
  406523:	c4 62 7d b8 e6       	vfmadd231ps ymm12,ymm0,ymm6
  406528:	c4 42 7d b8 f7       	vfmadd231ps ymm14,ymm0,ymm15
  40652d:	c4 e2 75 98 c5       	vfmadd132ps ymm0,ymm1,ymm5
  406532:	c5 7c 10 97 80 00 00 	vmovups ymm10,YMMWORD PTR [rdi+0x80]
  406539:	00 
  40653a:	c5 fc 10 8f a0 00 00 	vmovups ymm1,YMMWORD PTR [rdi+0xa0]
  406541:	00 
  406542:	c5 7c 29 ac 24 a8 00 	vmovaps YMMWORD PTR [rsp+0xa8],ymm13
  406549:	00 00 
  40654b:	c5 7c 28 ac 24 88 01 	vmovaps ymm13,YMMWORD PTR [rsp+0x188]
  406552:	00 00 
  406554:	c5 fc 29 44 24 e8    	vmovaps YMMWORD PTR [rsp-0x18],ymm0
  40655a:	c5 ac c6 c1 88       	vshufps ymm0,ymm10,ymm1,0x88
  40655f:	c5 ac c6 c9 dd       	vshufps ymm1,ymm10,ymm1,0xdd
  406564:	c5 7c 28 94 24 08 01 	vmovaps ymm10,YMMWORD PTR [rsp+0x108]
  40656b:	00 00 
  40656d:	c4 62 7d a8 ac 24 48 	vfmadd213ps ymm13,ymm0,YMMWORD PTR [rsp+0x148]
  406574:	01 00 00 
  406577:	c5 7c 29 64 24 68    	vmovaps YMMWORD PTR [rsp+0x68],ymm12
  40657d:	c4 62 7d a8 94 24 28 	vfmadd213ps ymm10,ymm0,YMMWORD PTR [rsp+0x128]
  406584:	01 00 00 
  406587:	c4 e2 7d a8 7c 24 48 	vfmadd213ps ymm7,ymm0,YMMWORD PTR [rsp+0x48]
  40658e:	c4 62 7d a8 84 24 c8 	vfmadd213ps ymm8,ymm0,YMMWORD PTR [rsp+0xc8]
  406595:	00 00 00 
  406598:	c5 fc 28 9c 24 68 01 	vmovaps ymm3,YMMWORD PTR [rsp+0x168]
  40659f:	00 00 
  4065a1:	c4 e2 15 98 e1       	vfmadd132ps ymm4,ymm13,ymm1
  4065a6:	c4 e2 2d 98 d9       	vfmadd132ps ymm3,ymm10,ymm1
  4065ab:	c5 7c 28 ac 24 88 00 	vmovaps ymm13,YMMWORD PTR [rsp+0x88]
  4065b2:	00 00 
  4065b4:	c4 62 75 b8 c2       	vfmadd231ps ymm8,ymm1,ymm2
  4065b9:	c4 c2 45 98 c9       	vfmadd132ps ymm1,ymm7,ymm9
  4065be:	c5 fd 6f 3d 3a b6 00 	vmovdqa ymm7,YMMWORD PTR [rip+0xb63a]        # 411c00 <variants+0x4e0>
  4065c5:	00 
  4065c6:	c4 e2 7d 18 97 c0 00 	vbroadcastss ymm2,DWORD PTR [rdi+0xc0]
  4065cd:	00 00 
  4065cf:	c4 e2 45 16 c0       	vpermps ymm0,ymm7,ymm0
  4065d4:	c4 e3 7d 0c c2 80    	vblendps ymm0,ymm0,ymm2,0x80
  4065da:	c5 7c 29 fa          	vmovaps ymm2,ymm15
  4065de:	c4 e2 5d 98 d0       	vfmadd132ps ymm2,ymm4,ymm0
  4065e3:	c5 7c 29 dc          	vmovaps ymm4,ymm11
  4065e7:	c4 e2 65 98 e0       	vfmadd132ps ymm4,ymm3,ymm0
  4065ec:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  4065f0:	c5 fc 28 de          	vmovaps ymm3,ymm6
  4065f4:	c4 e2 3d 98 d8       	vfmadd132ps ymm3,ymm8,ymm0
  4065f9:	c4 e2 75 98 fd       	vfmadd132ps ymm7,ymm1,ymm5
  4065fe:	c5 fc 29 94 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm2
  406605:	00 00 
  406607:	c5 fc 29 a4 24 c8 00 	vmovaps YMMWORD PTR [rsp+0xc8],ymm4
  40660e:	00 00 
  406610:	c4 c1 7c 10 40 20    	vmovups ymm0,YMMWORD PTR [r8+0x20]
  406616:	c5 fc 29 5c 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm3
  40661c:	c5 fc 29 7c 24 c8    	vmovaps YMMWORD PTR [rsp-0x38],ymm7
  406622:	c4 62 7d 18 78 f4    	vbroadcastss ymm15,DWORD PTR [rax-0xc]
  406628:	c4 41 7c 10 00       	vmovups ymm8,YMMWORD PTR [r8]
  40662d:	c5 7c 29 bc 24 88 01 	vmovaps YMMWORD PTR [rsp+0x188],ymm15
  406634:	00 00 
  406636:	c4 c2 7d 18 52 f4    	vbroadcastss ymm2,DWORD PTR [r10-0xc]
  40663c:	c4 e2 7d 18 71 f4    	vbroadcastss ymm6,DWORD PTR [rcx-0xc]
  406642:	c4 c2 7d 18 69 f4    	vbroadcastss ymm5,DWORD PTR [r9-0xc]
  406648:	c5 7c 28 8c 24 e8 00 	vmovaps ymm9,YMMWORD PTR [rsp+0xe8]
  40664f:	00 00 
  406651:	c5 7c 28 64 24 28    	vmovaps ymm12,YMMWORD PTR [rsp+0x28]
  406657:	c5 fc 28 4c 24 08    	vmovaps ymm1,YMMWORD PTR [rsp+0x8]
  40665d:	c5 bc c6 f8 88       	vshufps ymm7,ymm8,ymm0,0x88
  406662:	c4 42 45 b8 cf       	vfmadd231ps ymm9,ymm7,ymm15
  406667:	c4 62 45 b8 ea       	vfmadd231ps ymm13,ymm7,ymm2
  40666c:	c4 62 45 b8 e6       	vfmadd231ps ymm12,ymm7,ymm6
  406671:	c4 e2 45 b8 cd       	vfmadd231ps ymm1,ymm7,ymm5
  406676:	c4 e2 7d 18 60 f8    	vbroadcastss ymm4,DWORD PTR [rax-0x8]
  40667c:	c4 c2 7d 18 5a f8    	vbroadcastss ymm3,DWORD PTR [r10-0x8]
  406682:	c4 42 7d 18 59 f8    	vbroadcastss ymm11,DWORD PTR [r9-0x8]
  406688:	c5 7c 28 d2          	vmovaps ymm10,ymm2
  40668c:	c4 e2 7d 18 51 f8    	vbroadcastss ymm2,DWORD PTR [rcx-0x8]
  406692:	c5 3c c6 c0 dd       	vshufps ymm8,ymm8,ymm0,0xdd
  406697:	c4 62 3d b8 eb       	vfmadd231ps ymm13,ymm8,ymm3
  40669c:	c4 62 3d b8 cc       	vfmadd231ps ymm9,ymm8,ymm4
  4066a1:	c4 62 3d b8 e2       	vfmadd231ps ymm12,ymm8,ymm2
  4066a6:	c4 c2 3d b8 cb       	vfmadd231ps ymm1,ymm8,ymm11
  4066ab:	c5 7d 6f 05 4d b5 00 	vmovdqa ymm8,YMMWORD PTR [rip+0xb54d]        # 411c00 <variants+0x4e0>
  4066b2:	00 
  4066b3:	c4 c2 7d 18 40 40    	vbroadcastss ymm0,DWORD PTR [r8+0x40]
  4066b9:	c4 e2 3d 16 ff       	vpermps ymm7,ymm8,ymm7
  4066be:	c4 e3 45 0c c0 80    	vblendps ymm0,ymm7,ymm0,0x80
  4066c4:	c4 e2 7d 18 78 fc    	vbroadcastss ymm7,DWORD PTR [rax-0x4]
  4066ca:	c4 41 7c 28 c5       	vmovaps ymm8,ymm13
  4066cf:	c4 62 7d b8 cf       	vfmadd231ps ymm9,ymm0,ymm7
  4066d4:	c5 fc 29 bc 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm7
  4066db:	00 00 
  4066dd:	c5 7c 29 e7          	vmovaps ymm7,ymm12
  4066e1:	48 01 d7             	add    rdi,rdx
  4066e4:	c5 7c 29 8c 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm9
  4066eb:	00 00 
  4066ed:	c4 42 7d 18 4a fc    	vbroadcastss ymm9,DWORD PTR [r10-0x4]
  4066f3:	c4 42 7d b8 c1       	vfmadd231ps ymm8,ymm0,ymm9
  4066f8:	c5 7c 29 84 24 08 01 	vmovaps YMMWORD PTR [rsp+0x108],ymm8
  4066ff:	00 00 
  406701:	c4 62 7d 18 41 fc    	vbroadcastss ymm8,DWORD PTR [rcx-0x4]
  406707:	c4 41 7c 10 78 40    	vmovups ymm15,YMMWORD PTR [r8+0x40]
  40670d:	c4 c2 7d b8 f8       	vfmadd231ps ymm7,ymm0,ymm8
  406712:	c5 7c 28 ac 24 a8 00 	vmovaps ymm13,YMMWORD PTR [rsp+0xa8]
  406719:	00 00 
  40671b:	c5 7c 28 64 24 68    	vmovaps ymm12,YMMWORD PTR [rsp+0x68]
  406721:	c5 fc 29 bc 24 88 00 	vmovaps YMMWORD PTR [rsp+0x88],ymm7
  406728:	00 00 
  40672a:	c4 c2 7d 18 79 fc    	vbroadcastss ymm7,DWORD PTR [r9-0x4]
  406730:	c5 7c 29 54 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm10
  406736:	c4 e2 75 98 c7       	vfmadd132ps ymm0,ymm1,ymm7
  40673b:	c4 c1 7c 10 48 60    	vmovups ymm1,YMMWORD PTR [r8+0x60]
  406741:	c5 fc 29 84 24 e8 00 	vmovaps YMMWORD PTR [rsp+0xe8],ymm0
  406748:	00 00 
  40674a:	c5 84 c6 c1 88       	vshufps ymm0,ymm15,ymm1,0x88
  40674f:	c5 84 c6 c9 dd       	vshufps ymm1,ymm15,ymm1,0xdd
  406754:	c5 7c 28 7c 24 e8    	vmovaps ymm15,YMMWORD PTR [rsp-0x18]
  40675a:	c4 42 7d b8 ea       	vfmadd231ps ymm13,ymm0,ymm10
  40675f:	c4 62 7d b8 fd       	vfmadd231ps ymm15,ymm0,ymm5
  406764:	c4 62 7d b8 e6       	vfmadd231ps ymm12,ymm0,ymm6
  406769:	c4 62 7d b8 b4 24 88 	vfmadd231ps ymm14,ymm0,YMMWORD PTR [rsp+0x188]
  406770:	01 00 00 
  406773:	c5 7d 6f 15 85 b4 00 	vmovdqa ymm10,YMMWORD PTR [rip+0xb485]        # 411c00 <variants+0x4e0>
  40677a:	00 
  40677b:	c4 62 75 b8 eb       	vfmadd231ps ymm13,ymm1,ymm3
  406780:	c4 e2 2d 16 c0       	vpermps ymm0,ymm10,ymm0
  406785:	c4 62 75 b8 e2       	vfmadd231ps ymm12,ymm1,ymm2
  40678a:	c4 62 75 b8 f4       	vfmadd231ps ymm14,ymm1,ymm4
  40678f:	c4 c2 05 98 cb       	vfmadd132ps ymm1,ymm15,ymm11
  406794:	c4 42 7d 18 b8 80 00 	vbroadcastss ymm15,DWORD PTR [r8+0x80]
  40679b:	00 00 
  40679d:	c5 7c 28 94 24 48 01 	vmovaps ymm10,YMMWORD PTR [rsp+0x148]
  4067a4:	00 00 
  4067a6:	c4 c3 7d 0c c7 80    	vblendps ymm0,ymm0,ymm15,0x80
  4067ac:	c4 42 7d b8 f2       	vfmadd231ps ymm14,ymm0,ymm10
  4067b1:	c4 42 7d b8 e0       	vfmadd231ps ymm12,ymm0,ymm8
  4067b6:	c4 42 7d b8 e9       	vfmadd231ps ymm13,ymm0,ymm9
  4067bb:	c4 e2 75 98 c7       	vfmadd132ps ymm0,ymm1,ymm7
  4067c0:	c5 7c 28 bc 24 88 01 	vmovaps ymm15,YMMWORD PTR [rsp+0x188]
  4067c7:	00 00 
  4067c9:	c4 c1 7c 10 88 a0 00 	vmovups ymm1,YMMWORD PTR [r8+0xa0]
  4067d0:	00 00 
  4067d2:	c5 7c 29 b4 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm14
  4067d9:	00 00 
  4067db:	c5 7c 28 74 24 08    	vmovaps ymm14,YMMWORD PTR [rsp+0x8]
  4067e1:	c5 fc 29 44 24 68    	vmovaps YMMWORD PTR [rsp+0x68],ymm0
  4067e7:	c4 c1 7c 10 80 80 00 	vmovups ymm0,YMMWORD PTR [r8+0x80]
  4067ee:	00 00 
  4067f0:	c5 7c 29 a4 24 a8 00 	vmovaps YMMWORD PTR [rsp+0xa8],ymm12
  4067f7:	00 00 
  4067f9:	c5 7c c6 e1 88       	vshufps ymm12,ymm0,ymm1,0x88
  4067fe:	c4 62 1d a8 bc 24 28 	vfmadd213ps ymm15,ymm12,YMMWORD PTR [rsp+0x128]
  406805:	01 00 00 
  406808:	c4 62 1d a8 b4 24 c8 	vfmadd213ps ymm14,ymm12,YMMWORD PTR [rsp+0xc8]
  40680f:	00 00 00 
  406812:	c4 e2 1d a8 74 24 48 	vfmadd213ps ymm6,ymm12,YMMWORD PTR [rsp+0x48]
  406819:	c4 e2 1d a8 6c 24 c8 	vfmadd213ps ymm5,ymm12,YMMWORD PTR [rsp-0x38]
  406820:	c5 fc c6 c1 dd       	vshufps ymm0,ymm0,ymm1,0xdd
  406825:	c4 e2 05 98 e0       	vfmadd132ps ymm4,ymm15,ymm0
  40682a:	c4 e2 0d 98 d8       	vfmadd132ps ymm3,ymm14,ymm0
  40682f:	c4 e2 7d b8 f2       	vfmadd231ps ymm6,ymm0,ymm2
  406834:	c4 c2 55 98 c3       	vfmadd132ps ymm0,ymm5,ymm11
  406839:	c5 7c 29 6c 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm13
  40683f:	c5 fd 6f 2d b9 b3 00 	vmovdqa ymm5,YMMWORD PTR [rip+0xb3b9]        # 411c00 <variants+0x4e0>
  406846:	00 
  406847:	c4 c2 7d 18 88 c0 00 	vbroadcastss ymm1,DWORD PTR [r8+0xc0]
  40684e:	00 00 
  406850:	c4 42 55 16 e4       	vpermps ymm12,ymm5,ymm12
  406855:	c4 63 1d 0c e1 80    	vblendps ymm12,ymm12,ymm1,0x80
  40685b:	c4 42 5d 98 d4       	vfmadd132ps ymm10,ymm4,ymm12
  406860:	c4 42 65 98 cc       	vfmadd132ps ymm9,ymm3,ymm12
  406865:	c4 42 4d 98 c4       	vfmadd132ps ymm8,ymm6,ymm12
  40686a:	c4 62 7d 98 e7       	vfmadd132ps ymm12,ymm0,ymm7
  40686f:	49 01 d0             	add    r8,rdx
  406872:	c5 7c 29 94 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm10
  406879:	00 00 
  40687b:	c5 7c 29 4c 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm9
  406881:	c5 7c 29 84 24 c8 00 	vmovaps YMMWORD PTR [rsp+0xc8],ymm8
  406888:	00 00 
  40688a:	c5 7c 29 64 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm12
  406890:	48 39 c6             	cmp    rsi,rax
  406893:	0f 85 67 f8 ff ff    	jne    406100 <reuse_swizzle_o4_v3+0x120>
  406899:	c5 fd 6f 25 ff b2 00 	vmovdqa ymm4,YMMWORD PTR [rip+0xb2ff]        # 411ba0 <variants+0x480>
  4068a0:	00 
  4068a1:	48 81 c3 80 01 00 00 	add    rbx,0x180
  4068a8:	c4 e2 5d 16 84 24 a8 	vpermps ymm0,ymm4,YMMWORD PTR [rsp+0xa8]
  4068af:	00 00 00 
  4068b2:	c4 e2 5d 16 94 24 68 	vpermps ymm2,ymm4,YMMWORD PTR [rsp+0x168]
  4068b9:	01 00 00 
  4068bc:	c5 fc 11 83 60 ff ff 	vmovups YMMWORD PTR [rbx-0xa0],ymm0
  4068c3:	ff 
  4068c4:	c4 e2 5d 16 84 24 e8 	vpermps ymm0,ymm4,YMMWORD PTR [rsp+0xe8]
  4068cb:	00 00 00 
  4068ce:	c4 62 5d 16 bc 24 48 	vpermps ymm15,ymm4,YMMWORD PTR [rsp+0x148]
  4068d5:	01 00 00 
  4068d8:	c5 fc 11 43 a0       	vmovups YMMWORD PTR [rbx-0x60],ymm0
  4068dd:	c4 62 5d 16 ac 24 28 	vpermps ymm13,ymm4,YMMWORD PTR [rsp+0x128]
  4068e4:	01 00 00 
  4068e7:	c4 62 5d 16 a4 24 08 	vpermps ymm12,ymm4,YMMWORD PTR [rsp+0x108]
  4068ee:	01 00 00 
  4068f1:	c4 62 5d 16 74 24 28 	vpermps ymm14,ymm4,YMMWORD PTR [rsp+0x28]
  4068f8:	c4 62 5d 16 4c 24 48 	vpermps ymm9,ymm4,YMMWORD PTR [rsp+0x48]
  4068ff:	c4 62 5d 16 9c 24 88 	vpermps ymm11,ymm4,YMMWORD PTR [rsp+0x88]
  406906:	00 00 00 
  406909:	c4 e2 5d 16 bc 24 c8 	vpermps ymm7,ymm4,YMMWORD PTR [rsp+0xc8]
  406910:	00 00 00 
  406913:	c4 e2 5d 16 44 24 68 	vpermps ymm0,ymm4,YMMWORD PTR [rsp+0x68]
  40691a:	c4 62 5d 16 54 24 08 	vpermps ymm10,ymm4,YMMWORD PTR [rsp+0x8]
  406921:	c5 fc 11 93 80 fe ff 	vmovups YMMWORD PTR [rbx-0x180],ymm2
  406928:	ff 
  406929:	c5 7c 11 bb a0 fe ff 	vmovups YMMWORD PTR [rbx-0x160],ymm15
  406930:	ff 
  406931:	c5 7c 11 ab c0 fe ff 	vmovups YMMWORD PTR [rbx-0x140],ymm13
  406938:	ff 
  406939:	c5 7c 11 a3 e0 fe ff 	vmovups YMMWORD PTR [rbx-0x120],ymm12
  406940:	ff 
  406941:	c5 7c 11 b3 00 ff ff 	vmovups YMMWORD PTR [rbx-0x100],ymm14
  406948:	ff 
  406949:	c5 7c 11 8b 20 ff ff 	vmovups YMMWORD PTR [rbx-0xe0],ymm9
  406950:	ff 
  406951:	c5 7c 11 9b 40 ff ff 	vmovups YMMWORD PTR [rbx-0xc0],ymm11
  406958:	ff 
  406959:	c5 fc 11 7b 80       	vmovups YMMWORD PTR [rbx-0x80],ymm7
  40695e:	c5 fc 11 43 c0       	vmovups YMMWORD PTR [rbx-0x40],ymm0
  406963:	c5 7c 11 53 e0       	vmovups YMMWORD PTR [rbx-0x20],ymm10
  406968:	4d 01 f4             	add    r12,r14
  40696b:	4d 01 f5             	add    r13,r14
  40696e:	4c 01 f6             	add    rsi,r14
  406971:	48 39 5c 24 c0       	cmp    QWORD PTR [rsp-0x40],rbx
  406976:	0f 85 f4 f6 ff ff    	jne    406070 <reuse_swizzle_o4_v3+0x90>
  40697c:	c5 f8 77             	vzeroupper 
  40697f:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  406983:	5b                   	pop    rbx
  406984:	41 5c                	pop    r12
  406986:	41 5d                	pop    r13
  406988:	41 5e                	pop    r14
  40698a:	41 5f                	pop    r15
  40698c:	5d                   	pop    rbp
  40698d:	c3                   	ret    
  40698e:	c5 c8 57 f6          	vxorps xmm6,xmm6,xmm6
  406992:	c5 fc 29 74 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm6
  406998:	c5 fc 29 74 24 68    	vmovaps YMMWORD PTR [rsp+0x68],ymm6
  40699e:	c5 fc 29 b4 24 e8 00 	vmovaps YMMWORD PTR [rsp+0xe8],ymm6
  4069a5:	00 00 
  4069a7:	c5 fc 29 b4 24 c8 00 	vmovaps YMMWORD PTR [rsp+0xc8],ymm6
  4069ae:	00 00 
  4069b0:	c5 fc 29 b4 24 a8 00 	vmovaps YMMWORD PTR [rsp+0xa8],ymm6
  4069b7:	00 00 
  4069b9:	c5 fc 29 b4 24 88 00 	vmovaps YMMWORD PTR [rsp+0x88],ymm6
  4069c0:	00 00 
  4069c2:	c5 fc 29 74 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm6
  4069c8:	c5 fc 29 74 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm6
  4069ce:	c5 fc 29 b4 24 08 01 	vmovaps YMMWORD PTR [rsp+0x108],ymm6
  4069d5:	00 00 
  4069d7:	c5 fc 29 b4 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm6
  4069de:	00 00 
  4069e0:	c5 fc 29 b4 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm6
  4069e7:	00 00 
  4069e9:	c5 fc 29 b4 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm6
  4069f0:	00 00 
  4069f2:	e9 a2 fe ff ff       	jmp    406899 <reuse_swizzle_o4_v3+0x8b9>
  4069f7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  4069fe:	00 00 

0000000000406a00 <reuse_swizzle_o8_v3>:
  406a00:	55                   	push   rbp
  406a01:	48 89 e5             	mov    rbp,rsp
  406a04:	41 57                	push   r15
  406a06:	41 56                	push   r14
  406a08:	41 55                	push   r13
  406a0a:	41 54                	push   r12
  406a0c:	53                   	push   rbx
  406a0d:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  406a11:	48 81 ec a8 02 00 00 	sub    rsp,0x2a8
  406a18:	48 89 7c 24 a0       	mov    QWORD PTR [rsp-0x60],rdi
  406a1d:	89 4c 24 c4          	mov    DWORD PTR [rsp-0x3c],ecx
  406a21:	45 85 c0             	test   r8d,r8d
  406a24:	0f 8e 52 11 00 00    	jle    407b7c <reuse_swizzle_o8_v3+0x117c>
  406a2a:	48 63 c1             	movsxd rax,ecx
  406a2d:	49 89 d5             	mov    r13,rdx
  406a30:	48 8d 14 c0          	lea    rdx,[rax+rax*8]
  406a34:	48 6b c0 6c          	imul   rax,rax,0x6c
  406a38:	48 89 d3             	mov    rbx,rdx
  406a3b:	48 c1 e3 05          	shl    rbx,0x5
  406a3f:	48 89 5c 24 b8       	mov    QWORD PTR [rsp-0x48],rbx
  406a44:	48 89 74 24 d0       	mov    QWORD PTR [rsp-0x30],rsi
  406a49:	48 89 f3             	mov    rbx,rsi
  406a4c:	48 8d 34 06          	lea    rsi,[rsi+rax*1]
  406a50:	48 01 f0             	add    rax,rsi
  406a53:	48 89 44 24 e0       	mov    QWORD PTR [rsp-0x20],rax
  406a58:	8d 41 ff             	lea    eax,[rcx-0x1]
  406a5b:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  406a5f:	4c 8d 7c 83 24       	lea    r15,[rbx+rax*4+0x24]
  406a64:	41 8d 40 ff          	lea    eax,[r8-0x1]
  406a68:	c1 e8 03             	shr    eax,0x3
  406a6b:	48 8d 04 40          	lea    rax,[rax+rax*2]
  406a6f:	48 c1 e0 08          	shl    rax,0x8
  406a73:	49 8d 84 05 00 03 00 	lea    rax,[r13+rax*1+0x300]
  406a7a:	00 
  406a7b:	48 89 44 24 c8       	mov    QWORD PTR [rsp-0x38],rax
  406a80:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  406a84:	48 8d 0c 95 00 00 00 	lea    rcx,[rdx*4+0x0]
  406a8b:	00 
  406a8c:	48 c1 e0 02          	shl    rax,0x2
  406a90:	48 8d 14 07          	lea    rdx,[rdi+rax*1]
  406a94:	4d 63 f1             	movsxd r14,r9d
  406a97:	4c 0f af f0          	imul   r14,rax
  406a9b:	48 01 d0             	add    rax,rdx
  406a9e:	48 89 74 24 d8       	mov    QWORD PTR [rsp-0x28],rsi
  406aa3:	48 89 4c 24 98       	mov    QWORD PTR [rsp-0x68],rcx
  406aa8:	48 89 54 24 a8       	mov    QWORD PTR [rsp-0x58],rdx
  406aad:	48 89 44 24 b0       	mov    QWORD PTR [rsp-0x50],rax
  406ab2:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  406ab9:	00 00 00 00 
  406abd:	0f 1f 00             	nop    DWORD PTR [rax]
  406ac0:	8b 44 24 c4          	mov    eax,DWORD PTR [rsp-0x3c]
  406ac4:	85 c0                	test   eax,eax
  406ac6:	0f 8e bf 10 00 00    	jle    407b8b <reuse_swizzle_o8_v3+0x118b>
  406acc:	48 8b 7c 24 98       	mov    rdi,QWORD PTR [rsp-0x68]
  406ad1:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  406ad6:	48 8b 74 24 d8       	mov    rsi,QWORD PTR [rsp-0x28]
  406adb:	48 89 f9             	mov    rcx,rdi
  406ade:	48 89 fa             	mov    rdx,rdi
  406ae1:	48 01 c1             	add    rcx,rax
  406ae4:	48 01 f2             	add    rdx,rsi
  406ae7:	49 89 fa             	mov    r10,rdi
  406aea:	48 8d 1c 39          	lea    rbx,[rcx+rdi*1]
  406aee:	4c 8d 1c 3a          	lea    r11,[rdx+rdi*1]
  406af2:	48 8b 7c 24 e0       	mov    rdi,QWORD PTR [rsp-0x20]
  406af7:	62 01 24 00 57 db    	vxorps xmm27,xmm27,xmm27
  406afd:	4c 8b 64 24 a0       	mov    r12,QWORD PTR [rsp-0x60]
  406b02:	4c 8b 4c 24 b0       	mov    r9,QWORD PTR [rsp-0x50]
  406b07:	4c 8b 44 24 a8       	mov    r8,QWORD PTR [rsp-0x58]
  406b0c:	49 01 fa             	add    r10,rdi
  406b0f:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x8],ymm27
  406b16:	08 00 00 00 
  406b1a:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x168],ymm27
  406b21:	68 01 00 00 
  406b25:	62 01 7c 28 28 e3    	vmovaps ymm28,ymm27
  406b2b:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x148],ymm27
  406b32:	48 01 00 00 
  406b36:	62 01 7c 28 28 eb    	vmovaps ymm29,ymm27
  406b3c:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x128],ymm27
  406b43:	28 01 00 00 
  406b47:	62 01 7c 28 28 f3    	vmovaps ymm30,ymm27
  406b4d:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x108],ymm27
  406b54:	08 01 00 00 
  406b58:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0xe8],ymm27
  406b5f:	e8 00 00 00 
  406b63:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0xc8],ymm27
  406b6a:	c8 00 00 00 
  406b6e:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0xa8],ymm27
  406b75:	a8 00 00 00 
  406b79:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x88],ymm27
  406b80:	88 00 00 00 
  406b84:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x68],ymm27
  406b8b:	68 00 00 00 
  406b8f:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x48],ymm27
  406b96:	48 00 00 00 
  406b9a:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x28],ymm27
  406ba1:	28 00 00 00 
  406ba5:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x188],ymm27
  406bac:	88 01 00 00 
  406bb0:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm27
  406bb7:	a8 01 00 00 
  406bbb:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm27
  406bc2:	c8 01 00 00 
  406bc6:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm27
  406bcd:	e8 01 00 00 
  406bd1:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x208],ymm27
  406bd8:	08 02 00 00 
  406bdc:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x228],ymm27
  406be3:	28 02 00 00 
  406be7:	62 01 7c 28 28 fb    	vmovaps ymm31,ymm27
  406bed:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x248],ymm27
  406bf4:	48 02 00 00 
  406bf8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  406bff:	00 
  406c00:	c4 e2 7d 18 32       	vbroadcastss ymm6,DWORD PTR [rdx]
  406c05:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  406c0a:	c4 62 7d 18 29       	vbroadcastss ymm13,DWORD PTR [rcx]
  406c0f:	c4 62 7d 18 23       	vbroadcastss ymm12,DWORD PTR [rbx]
  406c14:	c4 62 7d 18 1e       	vbroadcastss ymm11,DWORD PTR [rsi]
  406c19:	c5 fc 29 b4 24 88 02 	vmovaps YMMWORD PTR [rsp+0x288],ymm6
  406c20:	00 00 
  406c22:	c4 c2 7d 18 3b       	vbroadcastss ymm7,DWORD PTR [r11]
  406c27:	c4 c1 7c 10 14 24    	vmovups ymm2,YMMWORD PTR [r12]
  406c2d:	c4 c1 7c 10 4c 24 20 	vmovups ymm1,YMMWORD PTR [r12+0x20]
  406c34:	62 e1 7c 28 28 b4 24 	vmovaps ymm22,YMMWORD PTR [rsp+0x208]
  406c3b:	08 02 00 00 
  406c3f:	c5 fc 29 bc 24 68 02 	vmovaps YMMWORD PTR [rsp+0x268],ymm7
  406c46:	00 00 
  406c48:	c5 ec c6 c1 88       	vshufps ymm0,ymm2,ymm1,0x88
  406c4d:	62 61 7c 28 28 94 24 	vmovaps ymm26,YMMWORD PTR [rsp+0x248]
  406c54:	48 02 00 00 
  406c58:	c5 ec c6 c9 dd       	vshufps ymm1,ymm2,ymm1,0xdd
  406c5d:	62 c2 7d 28 b8 f5    	vfmadd231ps ymm22,ymm0,ymm13
  406c63:	c4 c2 7d 18 12       	vbroadcastss ymm2,DWORD PTR [r10]
  406c68:	c4 62 7d 18 17       	vbroadcastss ymm10,DWORD PTR [rdi]
  406c6d:	62 e1 7c 28 28 ac 24 	vmovaps ymm21,YMMWORD PTR [rsp+0x1c8]
  406c74:	c8 01 00 00 
  406c78:	62 e1 7c 28 28 94 24 	vmovaps ymm18,YMMWORD PTR [rsp+0x188]
  406c7f:	88 01 00 00 
  406c83:	62 e1 7c 28 28 8c 24 	vmovaps ymm17,YMMWORD PTR [rsp+0x48]
  406c8a:	48 00 00 00 
  406c8e:	62 e1 7c 28 28 84 24 	vmovaps ymm16,YMMWORD PTR [rsp+0xa8]
  406c95:	a8 00 00 00 
  406c99:	c5 7c 28 bc 24 08 01 	vmovaps ymm15,YMMWORD PTR [rsp+0x108]
  406ca0:	00 00 
  406ca2:	62 e1 7c 28 28 9c 24 	vmovaps ymm19,YMMWORD PTR [rsp+0x168]
  406ca9:	68 01 00 00 
  406cad:	c5 fc 29 94 24 48 02 	vmovaps YMMWORD PTR [rsp+0x248],ymm2
  406cb4:	00 00 
  406cb6:	62 42 7d 28 b8 d6    	vfmadd231ps ymm26,ymm0,ymm14
  406cbc:	c4 62 7d 18 41 04    	vbroadcastss ymm8,DWORD PTR [rcx+0x4]
  406cc2:	62 e2 7d 28 b8 da    	vfmadd231ps ymm19,ymm0,ymm2
  406cc8:	62 c2 7d 28 b8 ec    	vfmadd231ps ymm21,ymm0,ymm12
  406cce:	62 c2 7d 28 b8 d3    	vfmadd231ps ymm18,ymm0,ymm11
  406cd4:	62 e2 7d 28 b8 ce    	vfmadd231ps ymm17,ymm0,ymm6
  406cda:	62 e2 7d 28 b8 c7    	vfmadd231ps ymm16,ymm0,ymm7
  406ce0:	c4 42 7d b8 fa       	vfmadd231ps ymm15,ymm0,ymm10
  406ce5:	c4 62 7d 18 48 04    	vbroadcastss ymm9,DWORD PTR [rax+0x4]
  406ceb:	62 c2 75 28 b8 f0    	vfmadd231ps ymm22,ymm1,ymm8
  406cf1:	c4 e2 7d 18 7b 04    	vbroadcastss ymm7,DWORD PTR [rbx+0x4]
  406cf7:	c4 e2 7d 18 76 04    	vbroadcastss ymm6,DWORD PTR [rsi+0x4]
  406cfd:	c4 e2 7d 18 5f 04    	vbroadcastss ymm3,DWORD PTR [rdi+0x4]
  406d03:	62 c2 7d 28 18 7a 01 	vbroadcastss ymm23,DWORD PTR [r10+0x4]
  406d0a:	c4 e2 7d 18 6a 04    	vbroadcastss ymm5,DWORD PTR [rdx+0x4]
  406d10:	c4 c2 7d 18 63 04    	vbroadcastss ymm4,DWORD PTR [r11+0x4]
  406d16:	62 42 75 28 b8 d1    	vfmadd231ps ymm26,ymm1,ymm9
  406d1c:	62 e2 75 28 b8 ef    	vfmadd231ps ymm21,ymm1,ymm7
  406d22:	62 e2 75 28 b8 d6    	vfmadd231ps ymm18,ymm1,ymm6
  406d28:	62 e2 75 28 b8 cd    	vfmadd231ps ymm17,ymm1,ymm5
  406d2e:	62 e2 75 28 b8 c4    	vfmadd231ps ymm16,ymm1,ymm4
  406d34:	c4 62 75 b8 fb       	vfmadd231ps ymm15,ymm1,ymm3
  406d39:	62 e1 fd 28 6f 25 bd 	vmovdqa64 ymm20,YMMWORD PTR [rip+0xaebd]        # 411c00 <variants+0x4e0>
  406d40:	ae 00 00 
  406d43:	62 b2 65 20 98 cf    	vfmadd132ps ymm1,ymm19,ymm23
  406d49:	62 c2 7d 28 18 5c 24 	vbroadcastss ymm19,DWORD PTR [r12+0x40]
  406d50:	10 
  406d51:	62 21 7c 28 28 ce    	vmovaps ymm25,ymm22
  406d57:	62 b1 7c 28 28 d3    	vmovaps ymm2,ymm19
  406d5d:	62 e2 7d 28 18 70 02 	vbroadcastss ymm22,DWORD PTR [rax+0x8]
  406d64:	62 f2 5d 20 16 c0    	vpermps ymm0,ymm20,ymm0
  406d6a:	c4 e3 7d 0c c2 80    	vblendps ymm0,ymm0,ymm2,0x80
  406d70:	62 22 7d 28 b8 d6    	vfmadd231ps ymm26,ymm0,ymm22
  406d76:	62 21 7c 28 28 c5    	vmovaps ymm24,ymm21
  406d7c:	48 83 c0 24          	add    rax,0x24
  406d80:	48 83 c1 24          	add    rcx,0x24
  406d84:	48 83 c3 24          	add    rbx,0x24
  406d88:	62 61 7c 28 29 94 24 	vmovaps YMMWORD PTR [rsp+0x208],ymm26
  406d8f:	08 02 00 00 
  406d93:	62 e2 7d 28 18 69 f9 	vbroadcastss ymm21,DWORD PTR [rcx-0x1c]
  406d9a:	62 61 7c 28 28 94 24 	vmovaps ymm26,YMMWORD PTR [rsp+0x68]
  406da1:	68 00 00 00 
  406da5:	62 22 7d 28 b8 cd    	vfmadd231ps ymm25,ymm0,ymm21
  406dab:	62 f1 fd 28 6f 15 4b 	vmovdqa64 ymm2,YMMWORD PTR [rip+0xae4b]        # 411c00 <variants+0x4e0>
  406db2:	ae 00 00 
  406db5:	48 83 c6 24          	add    rsi,0x24
  406db9:	48 83 c2 24          	add    rdx,0x24
  406dbd:	49 83 c3 24          	add    r11,0x24
  406dc1:	62 61 7c 28 29 8c 24 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm25
  406dc8:	c8 01 00 00 
  406dcc:	62 e2 7d 28 18 63 f9 	vbroadcastss ymm20,DWORD PTR [rbx-0x1c]
  406dd3:	62 61 7c 28 28 8c 24 	vmovaps ymm25,YMMWORD PTR [rsp+0xc8]
  406dda:	c8 00 00 00 
  406dde:	62 22 7d 28 b8 c4    	vfmadd231ps ymm24,ymm0,ymm20
  406de4:	48 83 c7 24          	add    rdi,0x24
  406de8:	49 83 c2 24          	add    r10,0x24
  406dec:	62 61 7c 28 29 84 24 	vmovaps YMMWORD PTR [rsp+0x188],ymm24
  406df3:	88 01 00 00 
  406df7:	62 e2 7d 28 18 5e f9 	vbroadcastss ymm19,DWORD PTR [rsi-0x1c]
  406dfe:	62 41 7c 28 10 44 24 	vmovups ymm24,YMMWORD PTR [r12+0x40]
  406e05:	02 
  406e06:	62 a2 7d 28 b8 d3    	vfmadd231ps ymm18,ymm0,ymm19
  406e0c:	62 e1 7c 28 29 94 24 	vmovaps YMMWORD PTR [rsp+0x168],ymm18
  406e13:	68 01 00 00 
  406e17:	62 e2 7d 28 18 52 f9 	vbroadcastss ymm18,DWORD PTR [rdx-0x1c]
  406e1e:	62 a2 7d 28 b8 ca    	vfmadd231ps ymm17,ymm0,ymm18
  406e24:	62 e1 7c 28 29 8c 24 	vmovaps YMMWORD PTR [rsp+0x108],ymm17
  406e2b:	08 01 00 00 
  406e2f:	62 c2 7d 28 18 4b f9 	vbroadcastss ymm17,DWORD PTR [r11-0x1c]
  406e36:	62 a2 7d 28 b8 c1    	vfmadd231ps ymm16,ymm0,ymm17
  406e3c:	62 e1 7c 28 29 84 24 	vmovaps YMMWORD PTR [rsp+0xa8],ymm16
  406e43:	a8 00 00 00 
  406e47:	62 e2 7d 28 18 47 f9 	vbroadcastss ymm16,DWORD PTR [rdi-0x1c]
  406e4e:	62 32 7d 28 b8 f8    	vfmadd231ps ymm15,ymm0,ymm16
  406e54:	c5 7c 29 7c 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm15
  406e5a:	c4 42 7d 18 7a e4    	vbroadcastss ymm15,DWORD PTR [r10-0x1c]
  406e60:	c4 c2 75 98 c7       	vfmadd132ps ymm0,ymm1,ymm15
  406e65:	c4 c1 7c 10 4c 24 60 	vmovups ymm1,YMMWORD PTR [r12+0x60]
  406e6c:	c5 fc 29 44 24 e8    	vmovaps YMMWORD PTR [rsp-0x18],ymm0
  406e72:	62 f1 3c 20 c6 c1 88 	vshufps ymm0,ymm24,ymm1,0x88
  406e79:	62 f1 3c 20 c6 c9 dd 	vshufps ymm1,ymm24,ymm1,0xdd
  406e80:	62 61 7c 28 28 84 24 	vmovaps ymm24,YMMWORD PTR [rsp+0x128]
  406e87:	28 01 00 00 
  406e8b:	62 62 7d 28 b8 bc 24 	vfmadd231ps ymm31,ymm0,YMMWORD PTR [rsp+0x248]
  406e92:	48 02 00 00 
  406e96:	62 42 7d 28 b8 f6    	vfmadd231ps ymm30,ymm0,ymm14
  406e9c:	62 42 7d 28 b8 ed    	vfmadd231ps ymm29,ymm0,ymm13
  406ea2:	62 42 7d 28 b8 e4    	vfmadd231ps ymm28,ymm0,ymm12
  406ea8:	62 42 7d 28 b8 db    	vfmadd231ps ymm27,ymm0,ymm11
  406eae:	62 62 7d 28 b8 94 24 	vfmadd231ps ymm26,ymm0,YMMWORD PTR [rsp+0x288]
  406eb5:	88 02 00 00 
  406eb9:	62 62 7d 28 b8 8c 24 	vfmadd231ps ymm25,ymm0,YMMWORD PTR [rsp+0x268]
  406ec0:	68 02 00 00 
  406ec4:	62 42 7d 28 b8 c2    	vfmadd231ps ymm24,ymm0,ymm10
  406eca:	62 42 75 28 b8 f1    	vfmadd231ps ymm30,ymm1,ymm9
  406ed0:	62 42 75 28 b8 e8    	vfmadd231ps ymm29,ymm1,ymm8
  406ed6:	62 62 75 28 b8 e7    	vfmadd231ps ymm28,ymm1,ymm7
  406edc:	62 62 75 28 b8 de    	vfmadd231ps ymm27,ymm1,ymm6
  406ee2:	62 62 75 28 b8 d5    	vfmadd231ps ymm26,ymm1,ymm5
  406ee8:	62 62 75 28 b8 cc    	vfmadd231ps ymm25,ymm1,ymm4
  406eee:	62 62 75 28 b8 c3    	vfmadd231ps ymm24,ymm1,ymm3
  406ef4:	62 b2 05 20 98 cf    	vfmadd132ps ymm1,ymm31,ymm23
  406efa:	62 42 7d 28 18 7c 24 	vbroadcastss ymm31,DWORD PTR [r12+0x80]
  406f01:	20 
  406f02:	c4 e2 6d 16 c0       	vpermps ymm0,ymm2,ymm0
  406f07:	62 91 7c 28 28 d7    	vmovaps ymm2,ymm31
  406f0d:	c4 e3 7d 0c c2 80    	vblendps ymm0,ymm0,ymm2,0x80
  406f13:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  406f17:	c4 c2 75 98 d7       	vfmadd132ps ymm2,ymm1,ymm15
  406f1c:	62 41 7c 28 10 7c 24 	vmovups ymm31,YMMWORD PTR [r12+0x80]
  406f23:	04 
  406f24:	62 22 7d 28 b8 f6    	vfmadd231ps ymm30,ymm0,ymm22
  406f2a:	62 22 7d 28 b8 ed    	vfmadd231ps ymm29,ymm0,ymm21
  406f30:	62 22 7d 28 b8 e4    	vfmadd231ps ymm28,ymm0,ymm20
  406f36:	62 22 7d 28 b8 db    	vfmadd231ps ymm27,ymm0,ymm19
  406f3c:	62 22 7d 28 b8 d2    	vfmadd231ps ymm26,ymm0,ymm18
  406f42:	62 22 7d 28 b8 c9    	vfmadd231ps ymm25,ymm0,ymm17
  406f48:	62 22 7d 28 b8 c0    	vfmadd231ps ymm24,ymm0,ymm16
  406f4e:	c4 c1 7c 10 84 24 a0 	vmovups ymm0,YMMWORD PTR [r12+0xa0]
  406f55:	00 00 00 
  406f58:	c5 fc 29 94 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm2
  406f5f:	00 00 
  406f61:	62 f1 04 20 c6 c8 88 	vshufps ymm1,ymm31,ymm0,0x88
  406f68:	62 f1 04 20 c6 c0 dd 	vshufps ymm0,ymm31,ymm0,0xdd
  406f6f:	62 61 7c 28 28 bc 24 	vmovaps ymm31,YMMWORD PTR [rsp+0x288]
  406f76:	88 02 00 00 
  406f7a:	c4 62 75 a8 b4 24 28 	vfmadd213ps ymm14,ymm1,YMMWORD PTR [rsp+0x228]
  406f81:	02 00 00 
  406f84:	c4 62 75 a8 ac 24 e8 	vfmadd213ps ymm13,ymm1,YMMWORD PTR [rsp+0x1e8]
  406f8b:	01 00 00 
  406f8e:	c4 62 75 a8 a4 24 a8 	vfmadd213ps ymm12,ymm1,YMMWORD PTR [rsp+0x1a8]
  406f95:	01 00 00 
  406f98:	c4 62 75 a8 5c 24 28 	vfmadd213ps ymm11,ymm1,YMMWORD PTR [rsp+0x28]
  406f9f:	62 62 75 28 a8 bc 24 	vfmadd213ps ymm31,ymm1,YMMWORD PTR [rsp+0x88]
  406fa6:	88 00 00 00 
  406faa:	c5 fc 28 94 24 48 02 	vmovaps ymm2,YMMWORD PTR [rsp+0x248]
  406fb1:	00 00 
  406fb3:	c4 62 75 a8 94 24 48 	vfmadd213ps ymm10,ymm1,YMMWORD PTR [rsp+0x148]
  406fba:	01 00 00 
  406fbd:	c4 e2 75 a8 54 24 08 	vfmadd213ps ymm2,ymm1,YMMWORD PTR [rsp+0x8]
  406fc4:	c4 62 7d b8 e7       	vfmadd231ps ymm12,ymm0,ymm7
  406fc9:	62 61 7c 28 29 bc 24 	vmovaps YMMWORD PTR [rsp+0x288],ymm31
  406fd0:	88 02 00 00 
  406fd4:	62 61 7c 28 28 bc 24 	vmovaps ymm31,YMMWORD PTR [rsp+0x268]
  406fdb:	68 02 00 00 
  406fdf:	c4 e2 7d a8 ac 24 88 	vfmadd213ps ymm5,ymm0,YMMWORD PTR [rsp+0x288]
  406fe6:	02 00 00 
  406fe9:	62 62 75 28 a8 bc 24 	vfmadd213ps ymm31,ymm1,YMMWORD PTR [rsp+0xe8]
  406ff0:	e8 00 00 00 
  406ff4:	62 f1 fd 28 6f 3d 02 	vmovdqa64 ymm7,YMMWORD PTR [rip+0xac02]        # 411c00 <variants+0x4e0>
  406ffb:	ac 00 00 
  406ffe:	c4 42 7d b8 f1       	vfmadd231ps ymm14,ymm0,ymm9
  407003:	c4 42 7d b8 e8       	vfmadd231ps ymm13,ymm0,ymm8
  407008:	c4 62 7d b8 de       	vfmadd231ps ymm11,ymm0,ymm6
  40700d:	62 f2 05 20 98 e0    	vfmadd132ps ymm4,ymm31,ymm0
  407013:	c4 62 7d b8 d3       	vfmadd231ps ymm10,ymm0,ymm3
  407018:	62 b2 6d 28 98 c7    	vfmadd132ps ymm0,ymm2,ymm23
  40701e:	c4 c2 7d 18 94 24 c0 	vbroadcastss ymm2,DWORD PTR [r12+0xc0]
  407025:	00 00 00 
  407028:	c4 e2 45 16 c9       	vpermps ymm1,ymm7,ymm1
  40702d:	c4 e3 75 0c ca 80    	vblendps ymm1,ymm1,ymm2,0x80
  407033:	62 b1 7c 28 28 fa    	vmovaps ymm7,ymm18
  407039:	c4 e2 55 98 f9       	vfmadd132ps ymm7,ymm5,ymm1
  40703e:	62 b1 7c 28 28 e9    	vmovaps ymm5,ymm17
  407044:	c4 e2 5d 98 e9       	vfmadd132ps ymm5,ymm4,ymm1
  407049:	62 61 7c 28 28 f9    	vmovaps ymm31,ymm1
  40704f:	62 b1 7c 28 28 e0    	vmovaps ymm4,ymm16
  407055:	62 e2 0d 28 98 f1    	vfmadd132ps ymm22,ymm14,ymm1
  40705b:	62 e2 15 28 98 e9    	vfmadd132ps ymm21,ymm13,ymm1
  407061:	62 e2 1d 28 98 e1    	vfmadd132ps ymm20,ymm12,ymm1
  407067:	62 e2 25 28 98 d9    	vfmadd132ps ymm19,ymm11,ymm1
  40706d:	c4 e2 2d 98 e1       	vfmadd132ps ymm4,ymm10,ymm1
  407072:	62 42 7d 28 98 ff    	vfmadd132ps ymm31,ymm0,ymm15
  407078:	c5 fc 29 bc 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm7
  40707f:	00 00 
  407081:	c5 fc 29 ac 24 e8 00 	vmovaps YMMWORD PTR [rsp+0xe8],ymm5
  407088:	00 00 
  40708a:	62 e1 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x248],ymm22
  407091:	48 02 00 00 
  407095:	c5 fc 29 a4 24 c8 00 	vmovaps YMMWORD PTR [rsp+0xc8],ymm4
  40709c:	00 00 
  40709e:	62 61 7c 28 29 bc 24 	vmovaps YMMWORD PTR [rsp+0x88],ymm31
  4070a5:	88 00 00 00 
  4070a9:	62 e1 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x228],ymm21
  4070b0:	28 02 00 00 
  4070b4:	62 e1 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm20
  4070bb:	e8 01 00 00 
  4070bf:	62 e1 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm19
  4070c6:	a8 01 00 00 
  4070ca:	c4 e2 7d 18 72 e8    	vbroadcastss ymm6,DWORD PTR [rdx-0x18]
  4070d0:	c4 c1 7c 10 10       	vmovups ymm2,YMMWORD PTR [r8]
  4070d5:	c4 c1 7c 10 48 20    	vmovups ymm1,YMMWORD PTR [r8+0x20]
  4070db:	62 e2 7d 28 18 70 fa 	vbroadcastss ymm22,DWORD PTR [rax-0x18]
  4070e2:	62 e2 7d 28 18 69 fa 	vbroadcastss ymm21,DWORD PTR [rcx-0x18]
  4070e9:	62 e2 7d 28 18 63 fa 	vbroadcastss ymm20,DWORD PTR [rbx-0x18]
  4070f0:	62 e2 7d 28 18 5e fa 	vbroadcastss ymm19,DWORD PTR [rsi-0x18]
  4070f7:	62 e1 7c 28 28 bc 24 	vmovaps ymm23,YMMWORD PTR [rsp+0x208]
  4070fe:	08 02 00 00 
  407102:	c5 fc 29 b4 24 08 02 	vmovaps YMMWORD PTR [rsp+0x208],ymm6
  407109:	00 00 
  40710b:	c5 ec c6 c1 88       	vshufps ymm0,ymm2,ymm1,0x88
  407110:	c5 7c 28 b4 24 c8 01 	vmovaps ymm14,YMMWORD PTR [rsp+0x1c8]
  407117:	00 00 
  407119:	c5 ec c6 c9 dd       	vshufps ymm1,ymm2,ymm1,0xdd
  40711e:	c5 7c 28 ac 24 88 01 	vmovaps ymm13,YMMWORD PTR [rsp+0x188]
  407125:	00 00 
  407127:	c4 c2 7d 18 53 e8    	vbroadcastss ymm2,DWORD PTR [r11-0x18]
  40712d:	c5 7c 28 a4 24 68 01 	vmovaps ymm12,YMMWORD PTR [rsp+0x168]
  407134:	00 00 
  407136:	c5 7c 28 9c 24 08 01 	vmovaps ymm11,YMMWORD PTR [rsp+0x108]
  40713d:	00 00 
  40713f:	c5 7c 28 94 24 a8 00 	vmovaps ymm10,YMMWORD PTR [rsp+0xa8]
  407146:	00 00 
  407148:	62 e2 7d 28 18 47 fa 	vbroadcastss ymm16,DWORD PTR [rdi-0x18]
  40714f:	c5 7c 28 7c 24 48    	vmovaps ymm15,YMMWORD PTR [rsp+0x48]
  407155:	c4 e2 7d 18 61 ec    	vbroadcastss ymm4,DWORD PTR [rcx-0x14]
  40715b:	62 32 7d 28 b8 f8    	vfmadd231ps ymm15,ymm0,ymm16
  407161:	c5 7c 28 c2          	vmovaps ymm8,ymm2
  407165:	62 32 7d 28 b8 f5    	vfmadd231ps ymm14,ymm0,ymm21
  40716b:	62 32 7d 28 b8 e3    	vfmadd231ps ymm12,ymm0,ymm19
  407171:	c4 62 7d b8 d2       	vfmadd231ps ymm10,ymm0,ymm2
  407176:	62 e1 7c 28 28 8c 24 	vmovaps ymm17,YMMWORD PTR [rsp-0x18]
  40717d:	e8 ff ff ff 
  407181:	c5 7c 29 fa          	vmovaps ymm2,ymm15
  407185:	c4 42 7d 18 7a e8    	vbroadcastss ymm15,DWORD PTR [r10-0x18]
  40718b:	c4 62 7d 18 48 ec    	vbroadcastss ymm9,DWORD PTR [rax-0x14]
  407191:	62 a2 7d 28 b8 fe    	vfmadd231ps ymm23,ymm0,ymm22
  407197:	c5 fc 29 a4 24 88 02 	vmovaps YMMWORD PTR [rsp+0x288],ymm4
  40719e:	00 00 
  4071a0:	c4 e2 7d 18 6e ec    	vbroadcastss ymm5,DWORD PTR [rsi-0x14]
  4071a6:	62 c2 7d 28 b8 cf    	vfmadd231ps ymm17,ymm0,ymm15
  4071ac:	62 32 7d 28 b8 ec    	vfmadd231ps ymm13,ymm0,ymm20
  4071b2:	c4 62 7d b8 de       	vfmadd231ps ymm11,ymm0,ymm6
  4071b7:	c4 e2 7d 18 7b ec    	vbroadcastss ymm7,DWORD PTR [rbx-0x14]
  4071bd:	c5 fc 29 ac 24 68 02 	vmovaps YMMWORD PTR [rsp+0x268],ymm5
  4071c4:	00 00 
  4071c6:	c4 e2 7d 18 5f ec    	vbroadcastss ymm3,DWORD PTR [rdi-0x14]
  4071cc:	62 c2 7d 28 18 52 fb 	vbroadcastss ymm18,DWORD PTR [r10-0x14]
  4071d3:	c4 62 75 b8 f4       	vfmadd231ps ymm14,ymm1,ymm4
  4071d8:	c4 62 75 b8 e5       	vfmadd231ps ymm12,ymm1,ymm5
  4071dd:	c4 c2 7d 18 63 ec    	vbroadcastss ymm4,DWORD PTR [r11-0x14]
  4071e3:	c4 e2 7d 18 6a ec    	vbroadcastss ymm5,DWORD PTR [rdx-0x14]
  4071e9:	62 c2 75 28 b8 f9    	vfmadd231ps ymm23,ymm1,ymm9
  4071ef:	c4 e2 75 b8 d3       	vfmadd231ps ymm2,ymm1,ymm3
  4071f4:	c4 62 75 b8 ef       	vfmadd231ps ymm13,ymm1,ymm7
  4071f9:	c4 62 75 b8 dd       	vfmadd231ps ymm11,ymm1,ymm5
  4071fe:	c4 62 75 b8 d4       	vfmadd231ps ymm10,ymm1,ymm4
  407203:	62 61 fd 28 6f 3d f3 	vmovdqa64 ymm31,YMMWORD PTR [rip+0xa9f3]        # 411c00 <variants+0x4e0>
  40720a:	a9 00 00 
  40720d:	62 b2 75 20 98 ca    	vfmadd132ps ymm1,ymm17,ymm18
  407213:	62 c2 7d 28 18 48 10 	vbroadcastss ymm17,DWORD PTR [r8+0x40]
  40721a:	62 f2 05 20 16 c0    	vpermps ymm0,ymm31,ymm0
  407220:	62 b1 7c 28 28 f1    	vmovaps ymm6,ymm17
  407226:	62 e2 7d 28 18 48 fc 	vbroadcastss ymm17,DWORD PTR [rax-0x10]
  40722d:	c4 e3 7d 0c c6 80    	vblendps ymm0,ymm0,ymm6,0x80
  407233:	62 a2 7d 28 b8 f9    	vfmadd231ps ymm23,ymm0,ymm17
  407239:	4d 01 f4             	add    r12,r14
  40723c:	62 e1 7c 28 29 bc 24 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm23
  407243:	c8 01 00 00 
  407247:	62 62 7d 28 18 79 fc 	vbroadcastss ymm31,DWORD PTR [rcx-0x10]
  40724e:	62 12 7d 28 b8 f7    	vfmadd231ps ymm14,ymm0,ymm31
  407254:	c5 7c 29 b4 24 88 01 	vmovaps YMMWORD PTR [rsp+0x188],ymm14
  40725b:	00 00 
  40725d:	62 e2 7d 28 18 7b fc 	vbroadcastss ymm23,DWORD PTR [rbx-0x10]
  407264:	62 32 7d 28 b8 ef    	vfmadd231ps ymm13,ymm0,ymm23
  40726a:	c5 7c 29 ac 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm13
  407271:	00 00 
  407273:	c4 62 7d 18 76 f0    	vbroadcastss ymm14,DWORD PTR [rsi-0x10]
  407279:	c4 42 7d b8 e6       	vfmadd231ps ymm12,ymm0,ymm14
  40727e:	c5 7c 29 a4 24 08 01 	vmovaps YMMWORD PTR [rsp+0x108],ymm12
  407285:	00 00 
  407287:	c4 62 7d 18 6a f0    	vbroadcastss ymm13,DWORD PTR [rdx-0x10]
  40728d:	c4 42 7d b8 dd       	vfmadd231ps ymm11,ymm0,ymm13
  407292:	c5 7c 29 9c 24 a8 00 	vmovaps YMMWORD PTR [rsp+0xa8],ymm11
  407299:	00 00 
  40729b:	c4 42 7d 18 63 f0    	vbroadcastss ymm12,DWORD PTR [r11-0x10]
  4072a1:	c4 42 7d b8 d4       	vfmadd231ps ymm10,ymm0,ymm12
  4072a6:	c5 7c 29 54 24 68    	vmovaps YMMWORD PTR [rsp+0x68],ymm10
  4072ac:	c4 62 7d 18 5f f0    	vbroadcastss ymm11,DWORD PTR [rdi-0x10]
  4072b2:	c5 7c 28 d2          	vmovaps ymm10,ymm2
  4072b6:	c4 42 7d b8 d3       	vfmadd231ps ymm10,ymm0,ymm11
  4072bb:	c5 7c 29 54 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm10
  4072c1:	c4 42 7d 18 52 f0    	vbroadcastss ymm10,DWORD PTR [r10-0x10]
  4072c7:	c4 c2 75 98 c2       	vfmadd132ps ymm0,ymm1,ymm10
  4072cc:	c5 fc 29 44 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm0
  4072d2:	c4 c1 7c 10 48 40    	vmovups ymm1,YMMWORD PTR [r8+0x40]
  4072d8:	c4 c1 7c 10 40 60    	vmovups ymm0,YMMWORD PTR [r8+0x60]
  4072de:	c5 fc 28 b4 24 08 02 	vmovaps ymm6,YMMWORD PTR [rsp+0x208]
  4072e5:	00 00 
  4072e7:	c5 f4 c6 d0 88       	vshufps ymm2,ymm1,ymm0,0x88
  4072ec:	c5 f4 c6 c0 dd       	vshufps ymm0,ymm1,ymm0,0xdd
  4072f1:	c5 fc 28 8c 24 28 01 	vmovaps ymm1,YMMWORD PTR [rsp+0x128]
  4072f8:	00 00 
  4072fa:	62 22 6d 28 b8 f6    	vfmadd231ps ymm30,ymm2,ymm22
  407300:	c4 c2 6d b8 cf       	vfmadd231ps ymm1,ymm2,ymm15
  407305:	62 22 6d 28 b8 ed    	vfmadd231ps ymm29,ymm2,ymm21
  40730b:	62 22 6d 28 b8 e4    	vfmadd231ps ymm28,ymm2,ymm20
  407311:	62 22 6d 28 b8 db    	vfmadd231ps ymm27,ymm2,ymm19
  407317:	62 62 6d 28 b8 d6    	vfmadd231ps ymm26,ymm2,ymm6
  40731d:	62 42 6d 28 b8 c8    	vfmadd231ps ymm25,ymm2,ymm8
  407323:	62 22 6d 28 b8 c0    	vfmadd231ps ymm24,ymm2,ymm16
  407329:	62 42 7d 28 b8 f1    	vfmadd231ps ymm30,ymm0,ymm9
  40732f:	62 62 7d 28 b8 ac 24 	vfmadd231ps ymm29,ymm0,YMMWORD PTR [rsp+0x288]
  407336:	88 02 00 00 
  40733a:	62 62 7d 28 b8 e7    	vfmadd231ps ymm28,ymm0,ymm7
  407340:	62 62 7d 28 b8 9c 24 	vfmadd231ps ymm27,ymm0,YMMWORD PTR [rsp+0x268]
  407347:	68 02 00 00 
  40734b:	62 62 7d 28 b8 d5    	vfmadd231ps ymm26,ymm0,ymm5
  407351:	62 62 7d 28 b8 cc    	vfmadd231ps ymm25,ymm0,ymm4
  407357:	62 62 7d 28 b8 c3    	vfmadd231ps ymm24,ymm0,ymm3
  40735d:	62 b2 75 28 98 c2    	vfmadd132ps ymm0,ymm1,ymm18
  407363:	c5 7c 29 84 24 08 02 	vmovaps YMMWORD PTR [rsp+0x208],ymm8
  40736a:	00 00 
  40736c:	62 71 fd 28 6f 05 8a 	vmovdqa64 ymm8,YMMWORD PTR [rip+0xa88a]        # 411c00 <variants+0x4e0>
  407373:	a8 00 00 
  407376:	c4 c2 7d 18 88 80 00 	vbroadcastss ymm1,DWORD PTR [r8+0x80]
  40737d:	00 00 
  40737f:	c4 e2 3d 16 d2       	vpermps ymm2,ymm8,ymm2
  407384:	c4 e3 6d 0c d1 80    	vblendps ymm2,ymm2,ymm1,0x80
  40738a:	62 22 6d 28 b8 f1    	vfmadd231ps ymm30,ymm2,ymm17
  407390:	62 02 6d 28 b8 ef    	vfmadd231ps ymm29,ymm2,ymm31
  407396:	62 22 6d 28 b8 e7    	vfmadd231ps ymm28,ymm2,ymm23
  40739c:	62 42 6d 28 b8 de    	vfmadd231ps ymm27,ymm2,ymm14
  4073a2:	62 42 6d 28 b8 d5    	vfmadd231ps ymm26,ymm2,ymm13
  4073a8:	62 42 6d 28 b8 cc    	vfmadd231ps ymm25,ymm2,ymm12
  4073ae:	62 42 6d 28 b8 c3    	vfmadd231ps ymm24,ymm2,ymm11
  4073b4:	c4 c2 7d 98 d2       	vfmadd132ps ymm2,ymm0,ymm10
  4073b9:	c4 c1 7c 10 88 a0 00 	vmovups ymm1,YMMWORD PTR [r8+0xa0]
  4073c0:	00 00 
  4073c2:	c5 fc 29 94 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm2
  4073c9:	00 00 
  4073cb:	c4 c1 7c 10 90 80 00 	vmovups ymm2,YMMWORD PTR [r8+0x80]
  4073d2:	00 00 
  4073d4:	c5 ec c6 c1 88       	vshufps ymm0,ymm2,ymm1,0x88
  4073d9:	c5 ec c6 c9 dd       	vshufps ymm1,ymm2,ymm1,0xdd
  4073de:	c5 fc 28 94 24 08 02 	vmovaps ymm2,YMMWORD PTR [rsp+0x208]
  4073e5:	00 00 
  4073e7:	c4 e2 7d a8 b4 24 48 	vfmadd213ps ymm6,ymm0,YMMWORD PTR [rsp+0x148]
  4073ee:	01 00 00 
  4073f1:	c4 e2 7d a8 94 24 e8 	vfmadd213ps ymm2,ymm0,YMMWORD PTR [rsp+0xe8]
  4073f8:	00 00 00 
  4073fb:	62 e2 7d 28 a8 ac 24 	vfmadd213ps ymm21,ymm0,YMMWORD PTR [rsp+0x228]
  407402:	28 02 00 00 
  407406:	62 e2 7d 28 a8 a4 24 	vfmadd213ps ymm20,ymm0,YMMWORD PTR [rsp+0x1e8]
  40740d:	e8 01 00 00 
  407411:	62 e2 7d 28 a8 9c 24 	vfmadd213ps ymm19,ymm0,YMMWORD PTR [rsp+0x1a8]
  407418:	a8 01 00 00 
  40741c:	c4 62 7d a8 bc 24 88 	vfmadd213ps ymm15,ymm0,YMMWORD PTR [rsp+0x88]
  407423:	00 00 00 
  407426:	62 e2 7d 28 a8 b4 24 	vfmadd213ps ymm22,ymm0,YMMWORD PTR [rsp+0x248]
  40742d:	48 02 00 00 
  407431:	62 e2 7d 28 a8 84 24 	vfmadd213ps ymm16,ymm0,YMMWORD PTR [rsp+0xc8]
  407438:	c8 00 00 00 
  40743c:	c4 e2 4d 98 e9       	vfmadd132ps ymm5,ymm6,ymm1
  407441:	c4 e2 6d 98 e1       	vfmadd132ps ymm4,ymm2,ymm1
  407446:	62 e2 75 28 b8 ac 24 	vfmadd231ps ymm21,ymm1,YMMWORD PTR [rsp+0x288]
  40744d:	88 02 00 00 
  407451:	62 c2 75 28 b8 f1    	vfmadd231ps ymm22,ymm1,ymm9
  407457:	62 e2 75 28 b8 e7    	vfmadd231ps ymm20,ymm1,ymm7
  40745d:	62 e2 75 28 b8 9c 24 	vfmadd231ps ymm19,ymm1,YMMWORD PTR [rsp+0x268]
  407464:	68 02 00 00 
  407468:	62 e2 75 28 b8 c3    	vfmadd231ps ymm16,ymm1,ymm3
  40746e:	62 32 75 28 b8 fa    	vfmadd231ps ymm15,ymm1,ymm18
  407474:	c4 c2 7d 18 88 c0 00 	vbroadcastss ymm1,DWORD PTR [r8+0xc0]
  40747b:	00 00 
  40747d:	c4 e2 3d 16 c0       	vpermps ymm0,ymm8,ymm0
  407482:	c4 e3 7d 0c c1 80    	vblendps ymm0,ymm0,ymm1,0x80
  407488:	c5 7c 29 e9          	vmovaps ymm1,ymm13
  40748c:	c4 e2 55 98 c8       	vfmadd132ps ymm1,ymm5,ymm0
  407491:	c5 7c 29 e5          	vmovaps ymm5,ymm12
  407495:	c4 e2 5d 98 e8       	vfmadd132ps ymm5,ymm4,ymm0
  40749a:	62 91 7c 28 28 ff    	vmovaps ymm7,ymm31
  4074a0:	c5 7c 29 f6          	vmovaps ymm6,ymm14
  4074a4:	c5 7c 29 dc          	vmovaps ymm4,ymm11
  4074a8:	62 e2 4d 20 98 c8    	vfmadd132ps ymm17,ymm22,ymm0
  4074ae:	62 f2 55 20 98 f8    	vfmadd132ps ymm7,ymm21,ymm0
  4074b4:	62 e2 5d 20 98 f8    	vfmadd132ps ymm23,ymm20,ymm0
  4074ba:	62 f2 65 20 98 f0    	vfmadd132ps ymm6,ymm19,ymm0
  4074c0:	62 f2 7d 20 98 e0    	vfmadd132ps ymm4,ymm16,ymm0
  4074c6:	c4 c2 05 98 c2       	vfmadd132ps ymm0,ymm15,ymm10
  4074cb:	62 e1 7c 28 29 8c 24 	vmovaps YMMWORD PTR [rsp+0x228],ymm17
  4074d2:	28 02 00 00 
  4074d6:	c5 fc 29 bc 24 e8 01 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm7
  4074dd:	00 00 
  4074df:	62 e1 7c 28 29 bc 24 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm23
  4074e6:	a8 01 00 00 
  4074ea:	c5 fc 29 b4 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm6
  4074f1:	00 00 
  4074f3:	c5 fc 29 8c 24 e8 00 	vmovaps YMMWORD PTR [rsp+0xe8],ymm1
  4074fa:	00 00 
  4074fc:	c5 fc 29 ac 24 88 00 	vmovaps YMMWORD PTR [rsp+0x88],ymm5
  407503:	00 00 
  407505:	c5 fc 29 64 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm4
  40750b:	c5 fc 29 44 24 e8    	vmovaps YMMWORD PTR [rsp-0x18],ymm0
  407511:	c4 c1 7c 10 11       	vmovups ymm2,YMMWORD PTR [r9]
  407516:	c4 c2 7d 18 63 f4    	vbroadcastss ymm4,DWORD PTR [r11-0xc]
  40751c:	c4 c1 7c 10 49 20    	vmovups ymm1,YMMWORD PTR [r9+0x20]
  407522:	62 e2 7d 28 18 48 fd 	vbroadcastss ymm17,DWORD PTR [rax-0xc]
  407529:	c5 ec c6 c1 88       	vshufps ymm0,ymm2,ymm1,0x88
  40752e:	c4 62 7d 18 61 f4    	vbroadcastss ymm12,DWORD PTR [rcx-0xc]
  407534:	c5 ec c6 c9 dd       	vshufps ymm1,ymm2,ymm1,0xdd
  407539:	62 e2 7d 28 18 7b fd 	vbroadcastss ymm23,DWORD PTR [rbx-0xc]
  407540:	c4 e2 7d 18 52 f4    	vbroadcastss ymm2,DWORD PTR [rdx-0xc]
  407546:	c4 62 7d 18 76 f4    	vbroadcastss ymm14,DWORD PTR [rsi-0xc]
  40754c:	c5 fc 29 a4 24 88 02 	vmovaps YMMWORD PTR [rsp+0x288],ymm4
  407553:	00 00 
  407555:	c4 42 7d 18 52 f4    	vbroadcastss ymm10,DWORD PTR [r10-0xc]
  40755b:	c5 7c 28 ac 24 c8 01 	vmovaps ymm13,YMMWORD PTR [rsp+0x1c8]
  407562:	00 00 
  407564:	c5 fc 28 5c 24 28    	vmovaps ymm3,YMMWORD PTR [rsp+0x28]
  40756a:	c4 62 7d 18 5f f4    	vbroadcastss ymm11,DWORD PTR [rdi-0xc]
  407570:	62 e1 7c 28 28 b4 24 	vmovaps ymm22,YMMWORD PTR [rsp+0x188]
  407577:	88 01 00 00 
  40757b:	62 e1 7c 28 28 ac 24 	vmovaps ymm21,YMMWORD PTR [rsp+0x168]
  407582:	68 01 00 00 
  407586:	62 e1 7c 28 28 a4 24 	vmovaps ymm20,YMMWORD PTR [rsp+0x108]
  40758d:	08 01 00 00 
  407591:	62 e1 7c 28 28 9c 24 	vmovaps ymm19,YMMWORD PTR [rsp+0xa8]
  407598:	a8 00 00 00 
  40759c:	62 e1 7c 28 28 94 24 	vmovaps ymm18,YMMWORD PTR [rsp+0x68]
  4075a3:	68 00 00 00 
  4075a7:	62 e1 7c 28 28 84 24 	vmovaps ymm16,YMMWORD PTR [rsp+0x48]
  4075ae:	48 00 00 00 
  4075b2:	62 32 7d 28 b8 e9    	vfmadd231ps ymm13,ymm0,ymm17
  4075b8:	c4 c2 7d b8 da       	vfmadd231ps ymm3,ymm0,ymm10
  4075bd:	62 c2 7d 28 b8 f4    	vfmadd231ps ymm22,ymm0,ymm12
  4075c3:	62 a2 7d 28 b8 ef    	vfmadd231ps ymm21,ymm0,ymm23
  4075c9:	62 c2 7d 28 b8 e6    	vfmadd231ps ymm20,ymm0,ymm14
  4075cf:	62 e2 7d 28 b8 da    	vfmadd231ps ymm19,ymm0,ymm2
  4075d5:	62 e2 7d 28 b8 d4    	vfmadd231ps ymm18,ymm0,ymm4
  4075db:	62 c2 7d 28 b8 c3    	vfmadd231ps ymm16,ymm0,ymm11
  4075e1:	c4 62 7d 18 78 f8    	vbroadcastss ymm15,DWORD PTR [rax-0x8]
  4075e7:	62 42 7d 28 18 7a fe 	vbroadcastss ymm31,DWORD PTR [r10-0x8]
  4075ee:	c4 c2 7d 18 6b f8    	vbroadcastss ymm5,DWORD PTR [r11-0x8]
  4075f4:	c4 62 7d 18 49 f8    	vbroadcastss ymm9,DWORD PTR [rcx-0x8]
  4075fa:	c4 62 7d 18 43 f8    	vbroadcastss ymm8,DWORD PTR [rbx-0x8]
  407600:	c4 e2 7d 18 7e f8    	vbroadcastss ymm7,DWORD PTR [rsi-0x8]
  407606:	c4 e2 7d 18 72 f8    	vbroadcastss ymm6,DWORD PTR [rdx-0x8]
  40760c:	c4 e2 7d 18 67 f8    	vbroadcastss ymm4,DWORD PTR [rdi-0x8]
  407612:	62 92 75 28 b8 df    	vfmadd231ps ymm3,ymm1,ymm31
  407618:	62 61 7c 28 29 bc 24 	vmovaps YMMWORD PTR [rsp+0x268],ymm31
  40761f:	68 02 00 00 
  407623:	c4 42 75 b8 ef       	vfmadd231ps ymm13,ymm1,ymm15
  407628:	62 61 fd 28 6f 3d ce 	vmovdqa64 ymm31,YMMWORD PTR [rip+0xa5ce]        # 411c00 <variants+0x4e0>
  40762f:	a5 00 00 
  407632:	62 e2 75 28 b8 d5    	vfmadd231ps ymm18,ymm1,ymm5
  407638:	62 c2 75 28 b8 f1    	vfmadd231ps ymm22,ymm1,ymm9
  40763e:	62 c2 75 28 b8 e8    	vfmadd231ps ymm21,ymm1,ymm8
  407644:	62 e2 75 28 b8 e7    	vfmadd231ps ymm20,ymm1,ymm7
  40764a:	62 e2 75 28 b8 de    	vfmadd231ps ymm19,ymm1,ymm6
  407650:	62 e2 75 28 b8 c4    	vfmadd231ps ymm16,ymm1,ymm4
  407656:	c4 c2 7d 18 49 40    	vbroadcastss ymm1,DWORD PTR [r9+0x40]
  40765c:	62 f2 05 20 16 c0    	vpermps ymm0,ymm31,ymm0
  407662:	c4 e3 7d 0c c9 80    	vblendps ymm1,ymm0,ymm1,0x80
  407668:	c4 e2 7d 18 40 fc    	vbroadcastss ymm0,DWORD PTR [rax-0x4]
  40766e:	4d 01 f0             	add    r8,r14
  407671:	c4 62 75 b8 e8       	vfmadd231ps ymm13,ymm1,ymm0
  407676:	c5 7c 29 ac 24 48 02 	vmovaps YMMWORD PTR [rsp+0x248],ymm13
  40767d:	00 00 
  40767f:	c4 62 7d 18 69 fc    	vbroadcastss ymm13,DWORD PTR [rcx-0x4]
  407685:	62 41 7c 28 10 79 02 	vmovups ymm31,YMMWORD PTR [r9+0x40]
  40768c:	62 c2 75 28 b8 f5    	vfmadd231ps ymm22,ymm1,ymm13
  407692:	62 e1 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x208],ymm22
  407699:	08 02 00 00 
  40769d:	62 e2 7d 28 18 73 ff 	vbroadcastss ymm22,DWORD PTR [rbx-0x4]
  4076a4:	62 a2 75 28 b8 ee    	vfmadd231ps ymm21,ymm1,ymm22
  4076aa:	62 e1 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm21
  4076b1:	c8 01 00 00 
  4076b5:	62 e2 7d 28 18 6e ff 	vbroadcastss ymm21,DWORD PTR [rsi-0x4]
  4076bc:	62 a2 75 28 b8 e5    	vfmadd231ps ymm20,ymm1,ymm21
  4076c2:	62 e1 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x188],ymm20
  4076c9:	88 01 00 00 
  4076cd:	62 e2 7d 28 18 62 ff 	vbroadcastss ymm20,DWORD PTR [rdx-0x4]
  4076d4:	62 a2 75 28 b8 dc    	vfmadd231ps ymm19,ymm1,ymm20
  4076da:	62 e1 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x48],ymm19
  4076e1:	48 00 00 00 
  4076e5:	62 c2 7d 28 18 5b ff 	vbroadcastss ymm19,DWORD PTR [r11-0x4]
  4076ec:	62 a2 75 28 b8 d3    	vfmadd231ps ymm18,ymm1,ymm19
  4076f2:	62 e1 7c 28 29 94 24 	vmovaps YMMWORD PTR [rsp+0xa8],ymm18
  4076f9:	a8 00 00 00 
  4076fd:	62 e2 7d 28 18 57 ff 	vbroadcastss ymm18,DWORD PTR [rdi-0x4]
  407704:	62 a2 75 28 b8 c2    	vfmadd231ps ymm16,ymm1,ymm18
  40770a:	62 e1 7c 28 29 84 24 	vmovaps YMMWORD PTR [rsp+0x108],ymm16
  407711:	08 01 00 00 
  407715:	62 c2 7d 28 18 42 ff 	vbroadcastss ymm16,DWORD PTR [r10-0x4]
  40771c:	c5 fc 29 54 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm2
  407722:	62 b2 65 28 98 c8    	vfmadd132ps ymm1,ymm3,ymm16
  407728:	c5 fc 29 8c 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm1
  40772f:	00 00 
  407731:	c4 c1 7c 10 49 60    	vmovups ymm1,YMMWORD PTR [r9+0x60]
  407737:	62 f1 04 20 c6 d9 88 	vshufps ymm3,ymm31,ymm1,0x88
  40773e:	62 f1 04 20 c6 c9 dd 	vshufps ymm1,ymm31,ymm1,0xdd
  407745:	62 42 65 28 b8 c3    	vfmadd231ps ymm24,ymm3,ymm11
  40774b:	62 61 7c 28 28 bc 24 	vmovaps ymm31,YMMWORD PTR [rsp+0x128]
  407752:	28 01 00 00 
  407756:	62 62 65 28 b8 8c 24 	vfmadd231ps ymm25,ymm3,YMMWORD PTR [rsp+0x288]
  40775d:	88 02 00 00 
  407761:	62 42 65 28 b8 fa    	vfmadd231ps ymm31,ymm3,ymm10
  407767:	62 22 65 28 b8 f1    	vfmadd231ps ymm30,ymm3,ymm17
  40776d:	62 42 65 28 b8 ec    	vfmadd231ps ymm29,ymm3,ymm12
  407773:	62 22 65 28 b8 e7    	vfmadd231ps ymm28,ymm3,ymm23
  407779:	62 42 65 28 b8 de    	vfmadd231ps ymm27,ymm3,ymm14
  40777f:	62 62 65 28 b8 d2    	vfmadd231ps ymm26,ymm3,ymm2
  407785:	62 62 75 28 b8 c4    	vfmadd231ps ymm24,ymm1,ymm4
  40778b:	62 62 75 28 b8 cd    	vfmadd231ps ymm25,ymm1,ymm5
  407791:	62 f1 fd 28 6f 15 65 	vmovdqa64 ymm2,YMMWORD PTR [rip+0xa465]        # 411c00 <variants+0x4e0>
  407798:	a4 00 00 
  40779b:	62 42 75 28 b8 f7    	vfmadd231ps ymm30,ymm1,ymm15
  4077a1:	62 42 75 28 b8 e9    	vfmadd231ps ymm29,ymm1,ymm9
  4077a7:	62 42 75 28 b8 e0    	vfmadd231ps ymm28,ymm1,ymm8
  4077ad:	62 62 75 28 b8 df    	vfmadd231ps ymm27,ymm1,ymm7
  4077b3:	62 62 75 28 b8 d6    	vfmadd231ps ymm26,ymm1,ymm6
  4077b9:	62 f2 05 20 98 8c 24 	vfmadd132ps ymm1,ymm31,YMMWORD PTR [rsp+0x268]
  4077c0:	68 02 00 00 
  4077c4:	62 42 7d 28 18 79 20 	vbroadcastss ymm31,DWORD PTR [r9+0x80]
  4077cb:	c4 e2 6d 16 db       	vpermps ymm3,ymm2,ymm3
  4077d0:	62 91 7c 28 28 d7    	vmovaps ymm2,ymm31
  4077d6:	c4 e3 65 0c da 80    	vblendps ymm3,ymm3,ymm2,0x80
  4077dc:	62 01 7c 28 28 f8    	vmovaps ymm31,ymm24
  4077e2:	62 22 65 28 b8 cb    	vfmadd231ps ymm25,ymm3,ymm19
  4077e8:	62 22 65 28 b8 fa    	vfmadd231ps ymm31,ymm3,ymm18
  4077ee:	62 22 65 28 b8 d4    	vfmadd231ps ymm26,ymm3,ymm20
  4077f4:	62 41 7c 28 10 41 04 	vmovups ymm24,YMMWORD PTR [r9+0x80]
  4077fb:	62 62 65 28 b8 f0    	vfmadd231ps ymm30,ymm3,ymm0
  407801:	62 42 65 28 b8 ed    	vfmadd231ps ymm29,ymm3,ymm13
  407807:	62 22 65 28 b8 e6    	vfmadd231ps ymm28,ymm3,ymm22
  40780d:	62 22 65 28 b8 dd    	vfmadd231ps ymm27,ymm3,ymm21
  407813:	62 61 7c 28 29 8c 24 	vmovaps YMMWORD PTR [rsp+0xc8],ymm25
  40781a:	c8 00 00 00 
  40781e:	62 61 7c 28 29 bc 24 	vmovaps YMMWORD PTR [rsp+0x128],ymm31
  407825:	28 01 00 00 
  407829:	62 61 7c 28 28 8c 24 	vmovaps ymm25,YMMWORD PTR [rsp+0x28]
  407830:	28 00 00 00 
  407834:	62 61 7c 28 28 fb    	vmovaps ymm31,ymm3
  40783a:	c4 c1 7c 10 99 a0 00 	vmovups ymm3,YMMWORD PTR [r9+0xa0]
  407841:	00 00 
  407843:	62 61 7c 28 29 94 24 	vmovaps YMMWORD PTR [rsp+0x68],ymm26
  40784a:	68 00 00 00 
  40784e:	62 22 75 28 98 f8    	vfmadd132ps ymm31,ymm1,ymm16
  407854:	62 f1 3c 20 c6 cb 88 	vshufps ymm1,ymm24,ymm3,0x88
  40785b:	62 e2 75 28 a8 8c 24 	vfmadd213ps ymm17,ymm1,YMMWORD PTR [rsp+0x228]
  407862:	28 02 00 00 
  407866:	c4 62 75 a8 a4 24 e8 	vfmadd213ps ymm12,ymm1,YMMWORD PTR [rsp+0x1e8]
  40786d:	01 00 00 
  407870:	62 e2 75 28 a8 bc 24 	vfmadd213ps ymm23,ymm1,YMMWORD PTR [rsp+0x1a8]
  407877:	a8 01 00 00 
  40787b:	c4 62 75 a8 b4 24 48 	vfmadd213ps ymm14,ymm1,YMMWORD PTR [rsp+0x148]
  407882:	01 00 00 
  407885:	62 62 75 28 a8 8c 24 	vfmadd213ps ymm25,ymm1,YMMWORD PTR [rsp+0xe8]
  40788c:	e8 00 00 00 
  407890:	62 61 7c 28 28 94 24 	vmovaps ymm26,YMMWORD PTR [rsp+0x288]
  407897:	88 02 00 00 
  40789b:	c4 62 75 a8 5c 24 08 	vfmadd213ps ymm11,ymm1,YMMWORD PTR [rsp+0x8]
  4078a2:	62 62 75 28 a8 94 24 	vfmadd213ps ymm26,ymm1,YMMWORD PTR [rsp+0x88]
  4078a9:	88 00 00 00 
  4078ad:	c4 62 75 a8 54 24 e8 	vfmadd213ps ymm10,ymm1,YMMWORD PTR [rsp-0x18]
  4078b4:	62 f1 3c 20 c6 db dd 	vshufps ymm3,ymm24,ymm3,0xdd
  4078bb:	62 c2 65 28 b8 cf    	vfmadd231ps ymm17,ymm3,ymm15
  4078c1:	c4 42 65 b8 e1       	vfmadd231ps ymm12,ymm3,ymm9
  4078c6:	62 62 65 28 b8 d5    	vfmadd231ps ymm26,ymm3,ymm5
  4078cc:	62 c2 65 28 b8 f8    	vfmadd231ps ymm23,ymm3,ymm8
  4078d2:	c4 62 65 b8 f7       	vfmadd231ps ymm14,ymm3,ymm7
  4078d7:	62 62 65 28 b8 ce    	vfmadd231ps ymm25,ymm3,ymm6
  4078dd:	c4 62 65 b8 dc       	vfmadd231ps ymm11,ymm3,ymm4
  4078e2:	c4 62 65 b8 94 24 68 	vfmadd231ps ymm10,ymm3,YMMWORD PTR [rsp+0x268]
  4078e9:	02 00 00 
  4078ec:	62 f1 fd 28 6f 2d 0a 	vmovdqa64 ymm5,YMMWORD PTR [rip+0xa30a]        # 411c00 <variants+0x4e0>
  4078f3:	a3 00 00 
  4078f6:	c4 c2 7d 18 91 c0 00 	vbroadcastss ymm2,DWORD PTR [r9+0xc0]
  4078fd:	00 00 
  4078ff:	c4 e2 55 16 c9       	vpermps ymm1,ymm5,ymm1
  407904:	c4 e3 75 0c ca 80    	vblendps ymm1,ymm1,ymm2,0x80
  40790a:	62 f2 75 20 98 c1    	vfmadd132ps ymm0,ymm17,ymm1
  407910:	c4 62 1d 98 e9       	vfmadd132ps ymm13,ymm12,ymm1
  407915:	62 e2 45 20 98 f1    	vfmadd132ps ymm22,ymm23,ymm1
  40791b:	62 e2 0d 28 98 e9    	vfmadd132ps ymm21,ymm14,ymm1
  407921:	62 e2 35 20 98 e1    	vfmadd132ps ymm20,ymm25,ymm1
  407927:	62 e2 2d 20 98 d9    	vfmadd132ps ymm19,ymm26,ymm1
  40792d:	62 e2 25 28 98 d1    	vfmadd132ps ymm18,ymm11,ymm1
  407933:	62 b2 2d 28 98 c8    	vfmadd132ps ymm1,ymm10,ymm16
  407939:	c5 fc 29 84 24 28 02 	vmovaps YMMWORD PTR [rsp+0x228],ymm0
  407940:	00 00 
  407942:	c5 7c 29 ac 24 e8 01 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm13
  407949:	00 00 
  40794b:	62 e1 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm22
  407952:	a8 01 00 00 
  407956:	62 e1 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x28],ymm21
  40795d:	28 00 00 00 
  407961:	62 e1 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x88],ymm20
  407968:	88 00 00 00 
  40796c:	62 e1 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0xe8],ymm19
  407973:	e8 00 00 00 
  407977:	62 e1 7c 28 29 94 24 	vmovaps YMMWORD PTR [rsp+0x148],ymm18
  40797e:	48 01 00 00 
  407982:	c5 fc 29 4c 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm1
  407988:	4d 01 f1             	add    r9,r14
  40798b:	49 39 c7             	cmp    r15,rax
  40798e:	0f 85 6c f2 ff ff    	jne    406c00 <reuse_swizzle_o8_v3+0x200>
  407994:	62 91 7c 28 28 e7    	vmovaps ymm4,ymm31
  40799a:	62 01 7c 28 28 fe    	vmovaps ymm31,ymm30
  4079a0:	62 01 7c 28 28 f5    	vmovaps ymm30,ymm29
  4079a6:	62 01 7c 28 28 ec    	vmovaps ymm29,ymm28
  4079ac:	62 01 7c 28 28 e3    	vmovaps ymm28,ymm27
  4079b2:	62 f1 fd 28 6f 2d e4 	vmovdqa64 ymm5,YMMWORD PTR [rip+0xa1e4]        # 411ba0 <variants+0x480>
  4079b9:	a1 00 00 
  4079bc:	49 81 c5 00 03 00 00 	add    r13,0x300
  4079c3:	c4 e2 55 16 94 24 48 	vpermps ymm2,ymm5,YMMWORD PTR [rsp+0x248]
  4079ca:	02 00 00 
  4079cd:	62 62 55 28 16 8c 24 	vpermps ymm25,ymm5,YMMWORD PTR [rsp+0x228]
  4079d4:	28 02 00 00 
  4079d8:	62 62 55 28 16 84 24 	vpermps ymm24,ymm5,YMMWORD PTR [rsp+0x208]
  4079df:	08 02 00 00 
  4079e3:	62 e2 55 28 16 8c 24 	vpermps ymm17,ymm5,YMMWORD PTR [rsp+0x1e8]
  4079ea:	e8 01 00 00 
  4079ee:	62 e2 55 28 16 bc 24 	vpermps ymm23,ymm5,YMMWORD PTR [rsp+0x1c8]
  4079f5:	c8 01 00 00 
  4079f9:	c4 62 55 16 bc 24 a8 	vpermps ymm15,ymm5,YMMWORD PTR [rsp+0x1a8]
  407a00:	01 00 00 
  407a03:	62 e2 55 28 16 b4 24 	vpermps ymm22,ymm5,YMMWORD PTR [rsp+0x188]
  407a0a:	88 01 00 00 
  407a0e:	c4 62 55 16 74 24 28 	vpermps ymm14,ymm5,YMMWORD PTR [rsp+0x28]
  407a15:	62 e2 55 28 16 ac 24 	vpermps ymm21,ymm5,YMMWORD PTR [rsp+0x48]
  407a1c:	48 00 00 00 
  407a20:	62 62 55 28 16 9c 24 	vpermps ymm27,ymm5,YMMWORD PTR [rsp+0x68]
  407a27:	68 00 00 00 
  407a2b:	c4 62 55 16 ac 24 88 	vpermps ymm13,ymm5,YMMWORD PTR [rsp+0x88]
  407a32:	00 00 00 
  407a35:	62 e2 55 28 16 a4 24 	vpermps ymm20,ymm5,YMMWORD PTR [rsp+0xa8]
  407a3c:	a8 00 00 00 
  407a40:	62 62 55 28 16 94 24 	vpermps ymm26,ymm5,YMMWORD PTR [rsp+0xc8]
  407a47:	c8 00 00 00 
  407a4b:	c4 62 55 16 a4 24 e8 	vpermps ymm12,ymm5,YMMWORD PTR [rsp+0xe8]
  407a52:	00 00 00 
  407a55:	62 02 55 28 16 ff    	vpermps ymm31,ymm5,ymm31
  407a5b:	62 02 55 28 16 f6    	vpermps ymm30,ymm5,ymm30
  407a61:	62 02 55 28 16 ed    	vpermps ymm29,ymm5,ymm29
  407a67:	62 02 55 28 16 e4    	vpermps ymm28,ymm5,ymm28
  407a6d:	c4 c1 7c 11 95 00 fd 	vmovups YMMWORD PTR [r13-0x300],ymm2
  407a74:	ff ff 
  407a76:	62 41 7c 28 11 7d e9 	vmovups YMMWORD PTR [r13-0x2e0],ymm31
  407a7d:	62 41 7c 28 11 4d ea 	vmovups YMMWORD PTR [r13-0x2c0],ymm25
  407a84:	62 41 7c 28 11 45 eb 	vmovups YMMWORD PTR [r13-0x2a0],ymm24
  407a8b:	62 41 7c 28 11 75 ec 	vmovups YMMWORD PTR [r13-0x280],ymm30
  407a92:	62 c1 7c 28 11 4d ed 	vmovups YMMWORD PTR [r13-0x260],ymm17
  407a99:	62 c1 7c 28 11 7d ee 	vmovups YMMWORD PTR [r13-0x240],ymm23
  407aa0:	62 41 7c 28 11 6d ef 	vmovups YMMWORD PTR [r13-0x220],ymm29
  407aa7:	c4 41 7c 11 bd 00 fe 	vmovups YMMWORD PTR [r13-0x200],ymm15
  407aae:	ff ff 
  407ab0:	62 c1 7c 28 11 75 f1 	vmovups YMMWORD PTR [r13-0x1e0],ymm22
  407ab7:	62 41 7c 28 11 65 f2 	vmovups YMMWORD PTR [r13-0x1c0],ymm28
  407abe:	c4 41 7c 11 b5 60 fe 	vmovups YMMWORD PTR [r13-0x1a0],ymm14
  407ac5:	ff ff 
  407ac7:	62 c1 7c 28 11 6d f4 	vmovups YMMWORD PTR [r13-0x180],ymm21
  407ace:	62 41 7c 28 11 5d f5 	vmovups YMMWORD PTR [r13-0x160],ymm27
  407ad5:	c4 41 7c 11 ad c0 fe 	vmovups YMMWORD PTR [r13-0x140],ymm13
  407adc:	ff ff 
  407ade:	62 c1 7c 28 11 65 f7 	vmovups YMMWORD PTR [r13-0x120],ymm20
  407ae5:	62 41 7c 28 11 55 f8 	vmovups YMMWORD PTR [r13-0x100],ymm26
  407aec:	c4 41 7c 11 a5 20 ff 	vmovups YMMWORD PTR [r13-0xe0],ymm12
  407af3:	ff ff 
  407af5:	c4 e2 55 16 84 24 28 	vpermps ymm0,ymm5,YMMWORD PTR [rsp+0x128]
  407afc:	01 00 00 
  407aff:	62 e2 55 28 16 9c 24 	vpermps ymm19,ymm5,YMMWORD PTR [rsp+0x108]
  407b06:	08 01 00 00 
  407b0a:	c4 c1 7c 11 85 60 ff 	vmovups YMMWORD PTR [r13-0xa0],ymm0
  407b11:	ff ff 
  407b13:	c4 e2 55 16 84 24 68 	vpermps ymm0,ymm5,YMMWORD PTR [rsp+0x168]
  407b1a:	01 00 00 
  407b1d:	c4 62 55 16 9c 24 48 	vpermps ymm11,ymm5,YMMWORD PTR [rsp+0x148]
  407b24:	01 00 00 
  407b27:	62 e2 55 28 16 94 24 	vpermps ymm18,ymm5,YMMWORD PTR [rsp+0x8]
  407b2e:	08 00 00 00 
  407b32:	48 8b 44 24 b8       	mov    rax,QWORD PTR [rsp-0x48]
  407b37:	c4 c1 7c 11 45 a0    	vmovups YMMWORD PTR [r13-0x60],ymm0
  407b3d:	c4 e2 55 16 c4       	vpermps ymm0,ymm5,ymm4
  407b42:	62 c1 7c 28 11 5d fa 	vmovups YMMWORD PTR [r13-0xc0],ymm19
  407b49:	c4 41 7c 11 5d 80    	vmovups YMMWORD PTR [r13-0x80],ymm11
  407b4f:	c4 c1 7c 11 45 c0    	vmovups YMMWORD PTR [r13-0x40],ymm0
  407b55:	62 c1 7c 28 11 55 ff 	vmovups YMMWORD PTR [r13-0x20],ymm18
  407b5c:	48 01 44 24 d0       	add    QWORD PTR [rsp-0x30],rax
  407b61:	48 01 44 24 d8       	add    QWORD PTR [rsp-0x28],rax
  407b66:	48 01 44 24 e0       	add    QWORD PTR [rsp-0x20],rax
  407b6b:	49 01 c7             	add    r15,rax
  407b6e:	4c 39 6c 24 c8       	cmp    QWORD PTR [rsp-0x38],r13
  407b73:	0f 85 47 ef ff ff    	jne    406ac0 <reuse_swizzle_o8_v3+0xc0>
  407b79:	c5 f8 77             	vzeroupper 
  407b7c:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  407b80:	5b                   	pop    rbx
  407b81:	41 5c                	pop    r12
  407b83:	41 5d                	pop    r13
  407b85:	41 5e                	pop    r14
  407b87:	41 5f                	pop    r15
  407b89:	5d                   	pop    rbp
  407b8a:	c3                   	ret    
  407b8b:	62 01 1c 00 57 e4    	vxorps xmm28,xmm28,xmm28
  407b91:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x8],ymm28
  407b98:	08 00 00 00 
  407b9c:	62 01 7c 28 28 ec    	vmovaps ymm29,ymm28
  407ba2:	62 91 7c 28 28 e4    	vmovaps ymm4,ymm28
  407ba8:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x168],ymm28
  407baf:	68 01 00 00 
  407bb3:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x148],ymm28
  407bba:	48 01 00 00 
  407bbe:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x128],ymm28
  407bc5:	28 01 00 00 
  407bc9:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x108],ymm28
  407bd0:	08 01 00 00 
  407bd4:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0xe8],ymm28
  407bdb:	e8 00 00 00 
  407bdf:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0xc8],ymm28
  407be6:	c8 00 00 00 
  407bea:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0xa8],ymm28
  407bf1:	a8 00 00 00 
  407bf5:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x88],ymm28
  407bfc:	88 00 00 00 
  407c00:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x68],ymm28
  407c07:	68 00 00 00 
  407c0b:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x48],ymm28
  407c12:	48 00 00 00 
  407c16:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x28],ymm28
  407c1d:	28 00 00 00 
  407c21:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x188],ymm28
  407c28:	88 01 00 00 
  407c2c:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm28
  407c33:	a8 01 00 00 
  407c37:	62 01 7c 28 28 f4    	vmovaps ymm30,ymm28
  407c3d:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm28
  407c44:	c8 01 00 00 
  407c48:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm28
  407c4f:	e8 01 00 00 
  407c53:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x208],ymm28
  407c5a:	08 02 00 00 
  407c5e:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x228],ymm28
  407c65:	28 02 00 00 
  407c69:	62 01 7c 28 28 fc    	vmovaps ymm31,ymm28
  407c6f:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x248],ymm28
  407c76:	48 02 00 00 
  407c7a:	e9 33 fd ff ff       	jmp    4079b2 <reuse_swizzle_o8_v3+0xfb2>
  407c7f:	90                   	nop

0000000000407c80 <reuse_swizzle_o16_v1>:
  407c80:	55                   	push   rbp
  407c81:	48 89 e5             	mov    rbp,rsp
  407c84:	41 57                	push   r15
  407c86:	41 56                	push   r14
  407c88:	41 55                	push   r13
  407c8a:	41 54                	push   r12
  407c8c:	53                   	push   rbx
  407c8d:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  407c91:	48 83 ec 28          	sub    rsp,0x28
  407c95:	48 89 7c 24 a0       	mov    QWORD PTR [rsp-0x60],rdi
  407c9a:	89 4c 24 c4          	mov    DWORD PTR [rsp-0x3c],ecx
  407c9e:	45 85 c0             	test   r8d,r8d
  407ca1:	0f 8e f7 0a 00 00    	jle    40879e <reuse_swizzle_o16_v1+0xb1e>
  407ca7:	89 cb                	mov    ebx,ecx
  407ca9:	48 63 c3             	movsxd rax,ebx
  407cac:	48 89 d1             	mov    rcx,rdx
  407caf:	48 89 54 24 d0       	mov    QWORD PTR [rsp-0x30],rdx
  407cb4:	48 8d 14 c0          	lea    rdx,[rax+rax*8]
  407cb8:	48 89 d0             	mov    rax,rdx
  407cbb:	48 c1 e0 06          	shl    rax,0x6
  407cbf:	48 89 44 24 b8       	mov    QWORD PTR [rsp-0x48],rax
  407cc4:	8d 43 ff             	lea    eax,[rbx-0x1]
  407cc7:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  407ccb:	48 8d 44 86 24       	lea    rax,[rsi+rax*4+0x24]
  407cd0:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  407cd5:	41 8d 40 ff          	lea    eax,[r8-0x1]
  407cd9:	c1 e8 04             	shr    eax,0x4
  407cdc:	48 c1 e0 09          	shl    rax,0x9
  407ce0:	48 8d 84 01 00 02 00 	lea    rax,[rcx+rax*1+0x200]
  407ce7:	00 
  407ce8:	48 89 44 24 c8       	mov    QWORD PTR [rsp-0x38],rax
  407ced:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  407cf1:	4d 63 c9             	movsxd r9,r9d
  407cf4:	48 c1 e0 02          	shl    rax,0x2
  407cf8:	4c 0f af c8          	imul   r9,rax
  407cfc:	48 89 74 24 d8       	mov    QWORD PTR [rsp-0x28],rsi
  407d01:	48 8d 34 95 00 00 00 	lea    rsi,[rdx*4+0x0]
  407d08:	00 
  407d09:	48 89 74 24 98       	mov    QWORD PTR [rsp-0x68],rsi
  407d0e:	48 8d 34 07          	lea    rsi,[rdi+rax*1]
  407d12:	48 01 f0             	add    rax,rsi
  407d15:	4c 89 4c 24 e0       	mov    QWORD PTR [rsp-0x20],r9
  407d1a:	48 89 74 24 a8       	mov    QWORD PTR [rsp-0x58],rsi
  407d1f:	48 89 44 24 b0       	mov    QWORD PTR [rsp-0x50],rax
  407d24:	62 e1 fd 28 6f 25 72 	vmovdqa64 ymm20,YMMWORD PTR [rip+0x9e72]        # 411ba0 <variants+0x480>
  407d2b:	9e 00 00 
  407d2e:	62 71 fd 28 6f 35 c8 	vmovdqa64 ymm14,YMMWORD PTR [rip+0x9ec8]        # 411c00 <variants+0x4e0>
  407d35:	9e 00 00 
  407d38:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  407d3f:	00 
  407d40:	8b 44 24 c4          	mov    eax,DWORD PTR [rsp-0x3c]
  407d44:	85 c0                	test   eax,eax
  407d46:	0f 8e 61 0a 00 00    	jle    4087ad <reuse_swizzle_o16_v1+0xb2d>
  407d4c:	48 8b 4c 24 98       	mov    rcx,QWORD PTR [rsp-0x68]
  407d51:	4c 8b 74 24 d8       	mov    r14,QWORD PTR [rsp-0x28]
  407d56:	48 8b 44 24 a0       	mov    rax,QWORD PTR [rsp-0x60]
  407d5b:	49 01 ce             	add    r14,rcx
  407d5e:	4d 8d 2c 0e          	lea    r13,[r14+rcx*1]
  407d62:	4d 8d 64 0d 00       	lea    r12,[r13+rcx*1+0x0]
  407d67:	49 8d 1c 0c          	lea    rbx,[r12+rcx*1]
  407d6b:	4c 8d 3c 0b          	lea    r15,[rbx+rcx*1]
  407d6f:	4c 89 7c 24 20       	mov    QWORD PTR [rsp+0x20],r15
  407d74:	49 01 cf             	add    r15,rcx
  407d77:	4d 8d 1c 0f          	lea    r11,[r15+rcx*1]
  407d7b:	4d 8d 14 0b          	lea    r10,[r11+rcx*1]
  407d7f:	4d 8d 0c 0a          	lea    r9,[r10+rcx*1]
  407d83:	4d 8d 04 09          	lea    r8,[r9+rcx*1]
  407d87:	49 8d 3c 08          	lea    rdi,[r8+rcx*1]
  407d8b:	48 8d 34 0f          	lea    rsi,[rdi+rcx*1]
  407d8f:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  407d94:	48 89 c8             	mov    rax,rcx
  407d97:	48 8d 0c 0e          	lea    rcx,[rsi+rcx*1]
  407d9b:	48 8d 14 01          	lea    rdx,[rcx+rax*1]
  407d9f:	48 01 d0             	add    rax,rdx
  407da2:	48 89 44 24 f0       	mov    QWORD PTR [rsp-0x10],rax
  407da7:	48 8b 44 24 b0       	mov    rax,QWORD PTR [rsp-0x50]
  407dac:	48 89 54 24 18       	mov    QWORD PTR [rsp+0x18],rdx
  407db1:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
  407db6:	48 8b 44 24 a8       	mov    rax,QWORD PTR [rsp-0x58]
  407dbb:	48 89 4c 24 10       	mov    QWORD PTR [rsp+0x10],rcx
  407dc0:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  407dc4:	48 89 04 24          	mov    QWORD PTR [rsp],rax
  407dc8:	48 8b 44 24 d8       	mov    rax,QWORD PTR [rsp-0x28]
  407dcd:	62 e1 7c 28 28 d0    	vmovaps ymm18,ymm0
  407dd3:	62 e1 7c 28 28 c8    	vmovaps ymm17,ymm0
  407dd9:	62 e1 7c 28 28 c0    	vmovaps ymm16,ymm0
  407ddf:	c5 7c 28 f8          	vmovaps ymm15,ymm0
  407de3:	c5 7c 28 e8          	vmovaps ymm13,ymm0
  407de7:	c5 7c 28 e0          	vmovaps ymm12,ymm0
  407deb:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  407def:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  407df3:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  407df7:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  407dfb:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  407dff:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  407e03:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  407e07:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  407e0b:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  407e0f:	90                   	nop
  407e10:	48 8b 54 24 f8       	mov    rdx,QWORD PTR [rsp-0x8]
  407e15:	48 8b 4c 24 f0       	mov    rcx,QWORD PTR [rsp-0x10]
  407e1a:	62 e1 7c 28 10 1a    	vmovups ymm19,YMMWORD PTR [rdx]
  407e20:	c5 fc 10 52 20       	vmovups ymm2,YMMWORD PTR [rdx+0x20]
  407e25:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
  407e2a:	62 f1 64 20 c6 ca 88 	vshufps ymm1,ymm19,ymm2,0x88
  407e31:	62 f1 64 20 c6 d2 dd 	vshufps ymm2,ymm19,ymm2,0xdd
  407e38:	62 e2 7d 28 18 18    	vbroadcastss ymm19,DWORD PTR [rax]
  407e3e:	48 83 c0 24          	add    rax,0x24
  407e42:	62 b2 75 28 b8 db    	vfmadd231ps ymm3,ymm1,ymm19
  407e48:	62 c2 7d 28 18 1e    	vbroadcastss ymm19,DWORD PTR [r14]
  407e4e:	49 83 c5 24          	add    r13,0x24
  407e52:	62 b2 75 28 b8 e3    	vfmadd231ps ymm4,ymm1,ymm19
  407e58:	62 c2 7d 28 18 5d f7 	vbroadcastss ymm19,DWORD PTR [r13-0x24]
  407e5f:	49 83 c6 24          	add    r14,0x24
  407e63:	62 b2 75 28 b8 eb    	vfmadd231ps ymm5,ymm1,ymm19
  407e69:	62 c2 7d 28 18 1c 24 	vbroadcastss ymm19,DWORD PTR [r12]
  407e70:	48 83 c3 24          	add    rbx,0x24
  407e74:	62 b2 75 28 b8 f3    	vfmadd231ps ymm6,ymm1,ymm19
  407e7a:	62 e2 7d 28 18 5b f7 	vbroadcastss ymm19,DWORD PTR [rbx-0x24]
  407e81:	49 83 c4 24          	add    r12,0x24
  407e85:	62 b2 75 28 b8 fb    	vfmadd231ps ymm7,ymm1,ymm19
  407e8b:	62 e2 7d 28 18 1a    	vbroadcastss ymm19,DWORD PTR [rdx]
  407e91:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
  407e96:	62 32 75 28 b8 c3    	vfmadd231ps ymm8,ymm1,ymm19
  407e9c:	62 c2 7d 28 18 1f    	vbroadcastss ymm19,DWORD PTR [r15]
  407ea2:	49 83 c3 24          	add    r11,0x24
  407ea6:	62 32 75 28 b8 cb    	vfmadd231ps ymm9,ymm1,ymm19
  407eac:	62 c2 7d 28 18 5b f7 	vbroadcastss ymm19,DWORD PTR [r11-0x24]
  407eb3:	49 83 c7 24          	add    r15,0x24
  407eb7:	62 32 75 28 b8 d3    	vfmadd231ps ymm10,ymm1,ymm19
  407ebd:	62 c2 7d 28 18 1a    	vbroadcastss ymm19,DWORD PTR [r10]
  407ec3:	49 83 c1 24          	add    r9,0x24
  407ec7:	62 32 75 28 b8 db    	vfmadd231ps ymm11,ymm1,ymm19
  407ecd:	62 c2 7d 28 18 59 f7 	vbroadcastss ymm19,DWORD PTR [r9-0x24]
  407ed4:	49 83 c2 24          	add    r10,0x24
  407ed8:	62 32 75 28 b8 e3    	vfmadd231ps ymm12,ymm1,ymm19
  407ede:	62 c2 7d 28 18 18    	vbroadcastss ymm19,DWORD PTR [r8]
  407ee4:	48 83 c7 24          	add    rdi,0x24
  407ee8:	62 32 75 28 b8 eb    	vfmadd231ps ymm13,ymm1,ymm19
  407eee:	62 e2 7d 28 18 5f f7 	vbroadcastss ymm19,DWORD PTR [rdi-0x24]
  407ef5:	49 83 c0 24          	add    r8,0x24
  407ef9:	62 32 75 28 b8 fb    	vfmadd231ps ymm15,ymm1,ymm19
  407eff:	62 e2 7d 28 18 1e    	vbroadcastss ymm19,DWORD PTR [rsi]
  407f05:	48 83 c6 24          	add    rsi,0x24
  407f09:	62 a2 75 28 b8 c3    	vfmadd231ps ymm16,ymm1,ymm19
  407f0f:	62 e2 7d 28 18 1a    	vbroadcastss ymm19,DWORD PTR [rdx]
  407f15:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
  407f1a:	62 a2 75 28 b8 cb    	vfmadd231ps ymm17,ymm1,ymm19
  407f20:	62 e2 7d 28 18 1a    	vbroadcastss ymm19,DWORD PTR [rdx]
  407f26:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
  407f2b:	62 a2 75 28 b8 d3    	vfmadd231ps ymm18,ymm1,ymm19
  407f31:	62 e2 7d 28 18 19    	vbroadcastss ymm19,DWORD PTR [rcx]
  407f37:	62 b2 75 28 b8 c3    	vfmadd231ps ymm0,ymm1,ymm19
  407f3d:	62 e2 7d 28 18 58 f8 	vbroadcastss ymm19,DWORD PTR [rax-0x20]
  407f44:	c4 e2 0d 16 c9       	vpermps ymm1,ymm14,ymm1
  407f49:	62 b2 6d 28 b8 db    	vfmadd231ps ymm3,ymm2,ymm19
  407f4f:	62 c2 7d 28 18 5e f8 	vbroadcastss ymm19,DWORD PTR [r14-0x20]
  407f56:	62 b2 6d 28 b8 e3    	vfmadd231ps ymm4,ymm2,ymm19
  407f5c:	62 c2 7d 28 18 5d f8 	vbroadcastss ymm19,DWORD PTR [r13-0x20]
  407f63:	62 b2 6d 28 b8 eb    	vfmadd231ps ymm5,ymm2,ymm19
  407f69:	62 c2 7d 28 18 5c 24 	vbroadcastss ymm19,DWORD PTR [r12-0x20]
  407f70:	f8 
  407f71:	62 b2 6d 28 b8 f3    	vfmadd231ps ymm6,ymm2,ymm19
  407f77:	62 e2 7d 28 18 5b f8 	vbroadcastss ymm19,DWORD PTR [rbx-0x20]
  407f7e:	62 b2 6d 28 b8 fb    	vfmadd231ps ymm7,ymm2,ymm19
  407f84:	62 e2 7d 28 18 5a 01 	vbroadcastss ymm19,DWORD PTR [rdx+0x4]
  407f8b:	62 32 6d 28 b8 c3    	vfmadd231ps ymm8,ymm2,ymm19
  407f91:	62 c2 7d 28 18 5f f8 	vbroadcastss ymm19,DWORD PTR [r15-0x20]
  407f98:	62 32 6d 28 b8 cb    	vfmadd231ps ymm9,ymm2,ymm19
  407f9e:	62 c2 7d 28 18 5b f8 	vbroadcastss ymm19,DWORD PTR [r11-0x20]
  407fa5:	62 32 6d 28 b8 d3    	vfmadd231ps ymm10,ymm2,ymm19
  407fab:	62 c2 7d 28 18 5a f8 	vbroadcastss ymm19,DWORD PTR [r10-0x20]
  407fb2:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
  407fb7:	62 32 6d 28 b8 db    	vfmadd231ps ymm11,ymm2,ymm19
  407fbd:	62 c2 7d 28 18 59 f8 	vbroadcastss ymm19,DWORD PTR [r9-0x20]
  407fc4:	62 32 6d 28 b8 e3    	vfmadd231ps ymm12,ymm2,ymm19
  407fca:	62 c2 7d 28 18 58 f8 	vbroadcastss ymm19,DWORD PTR [r8-0x20]
  407fd1:	62 32 6d 28 b8 eb    	vfmadd231ps ymm13,ymm2,ymm19
  407fd7:	62 e2 7d 28 18 5f f8 	vbroadcastss ymm19,DWORD PTR [rdi-0x20]
  407fde:	62 32 6d 28 b8 fb    	vfmadd231ps ymm15,ymm2,ymm19
  407fe4:	62 e2 7d 28 18 5e f8 	vbroadcastss ymm19,DWORD PTR [rsi-0x20]
  407feb:	62 a2 6d 28 b8 c3    	vfmadd231ps ymm16,ymm2,ymm19
  407ff1:	62 e2 7d 28 18 5a 01 	vbroadcastss ymm19,DWORD PTR [rdx+0x4]
  407ff8:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
  407ffd:	62 a2 6d 28 b8 cb    	vfmadd231ps ymm17,ymm2,ymm19
  408003:	62 e2 7d 28 18 5a 01 	vbroadcastss ymm19,DWORD PTR [rdx+0x4]
  40800a:	48 8b 54 24 f8       	mov    rdx,QWORD PTR [rsp-0x8]
  40800f:	62 a2 6d 28 b8 d3    	vfmadd231ps ymm18,ymm2,ymm19
  408015:	62 e2 7d 28 18 59 01 	vbroadcastss ymm19,DWORD PTR [rcx+0x4]
  40801c:	62 b2 6d 28 b8 c3    	vfmadd231ps ymm0,ymm2,ymm19
  408022:	c4 e2 7d 18 52 40    	vbroadcastss ymm2,DWORD PTR [rdx+0x40]
  408028:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
  40802d:	c4 e3 75 0c ca 80    	vblendps ymm1,ymm1,ymm2,0x80
  408033:	c4 e2 7d 18 50 e4    	vbroadcastss ymm2,DWORD PTR [rax-0x1c]
  408039:	c4 e2 75 b8 da       	vfmadd231ps ymm3,ymm1,ymm2
  40803e:	c4 c2 7d 18 56 e4    	vbroadcastss ymm2,DWORD PTR [r14-0x1c]
  408044:	c4 e2 75 b8 e2       	vfmadd231ps ymm4,ymm1,ymm2
  408049:	c4 c2 7d 18 55 e4    	vbroadcastss ymm2,DWORD PTR [r13-0x1c]
  40804f:	c4 e2 75 b8 ea       	vfmadd231ps ymm5,ymm1,ymm2
  408054:	c4 c2 7d 18 54 24 e4 	vbroadcastss ymm2,DWORD PTR [r12-0x1c]
  40805b:	c4 e2 75 b8 f2       	vfmadd231ps ymm6,ymm1,ymm2
  408060:	c4 e2 7d 18 53 e4    	vbroadcastss ymm2,DWORD PTR [rbx-0x1c]
  408066:	c4 e2 75 b8 fa       	vfmadd231ps ymm7,ymm1,ymm2
  40806b:	c4 e2 7d 18 52 08    	vbroadcastss ymm2,DWORD PTR [rdx+0x8]
  408071:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
  408076:	c4 62 75 b8 c2       	vfmadd231ps ymm8,ymm1,ymm2
  40807b:	c4 c2 7d 18 57 e4    	vbroadcastss ymm2,DWORD PTR [r15-0x1c]
  408081:	c4 62 75 b8 ca       	vfmadd231ps ymm9,ymm1,ymm2
  408086:	c4 c2 7d 18 53 e4    	vbroadcastss ymm2,DWORD PTR [r11-0x1c]
  40808c:	c4 62 75 b8 d2       	vfmadd231ps ymm10,ymm1,ymm2
  408091:	c4 c2 7d 18 52 e4    	vbroadcastss ymm2,DWORD PTR [r10-0x1c]
  408097:	c4 62 75 b8 da       	vfmadd231ps ymm11,ymm1,ymm2
  40809c:	c4 c2 7d 18 51 e4    	vbroadcastss ymm2,DWORD PTR [r9-0x1c]
  4080a2:	c4 62 75 b8 e2       	vfmadd231ps ymm12,ymm1,ymm2
  4080a7:	c4 c2 7d 18 50 e4    	vbroadcastss ymm2,DWORD PTR [r8-0x1c]
  4080ad:	c4 62 75 b8 ea       	vfmadd231ps ymm13,ymm1,ymm2
  4080b2:	c4 e2 7d 18 57 e4    	vbroadcastss ymm2,DWORD PTR [rdi-0x1c]
  4080b8:	c4 62 75 b8 fa       	vfmadd231ps ymm15,ymm1,ymm2
  4080bd:	c4 e2 7d 18 56 e4    	vbroadcastss ymm2,DWORD PTR [rsi-0x1c]
  4080c3:	62 e2 75 28 b8 c2    	vfmadd231ps ymm16,ymm1,ymm2
  4080c9:	c4 e2 7d 18 52 08    	vbroadcastss ymm2,DWORD PTR [rdx+0x8]
  4080cf:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
  4080d4:	62 e2 75 28 b8 ca    	vfmadd231ps ymm17,ymm1,ymm2
  4080da:	c4 e2 7d 18 52 08    	vbroadcastss ymm2,DWORD PTR [rdx+0x8]
  4080e0:	48 8b 14 24          	mov    rdx,QWORD PTR [rsp]
  4080e4:	62 e2 75 28 b8 d2    	vfmadd231ps ymm18,ymm1,ymm2
  4080ea:	c4 e2 7d 18 51 08    	vbroadcastss ymm2,DWORD PTR [rcx+0x8]
  4080f0:	62 e1 7c 28 10 1a    	vmovups ymm19,YMMWORD PTR [rdx]
  4080f6:	c4 e2 7d 98 ca       	vfmadd132ps ymm1,ymm0,ymm2
  4080fb:	c5 fc 10 52 20       	vmovups ymm2,YMMWORD PTR [rdx+0x20]
  408100:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
  408105:	62 f1 64 20 c6 c2 88 	vshufps ymm0,ymm19,ymm2,0x88
  40810c:	62 f1 64 20 c6 d2 dd 	vshufps ymm2,ymm19,ymm2,0xdd
  408113:	62 e2 7d 28 18 58 fa 	vbroadcastss ymm19,DWORD PTR [rax-0x18]
  40811a:	62 b2 7d 28 b8 db    	vfmadd231ps ymm3,ymm0,ymm19
  408120:	62 c2 7d 28 18 5e fa 	vbroadcastss ymm19,DWORD PTR [r14-0x18]
  408127:	62 b2 7d 28 b8 e3    	vfmadd231ps ymm4,ymm0,ymm19
  40812d:	62 c2 7d 28 18 5d fa 	vbroadcastss ymm19,DWORD PTR [r13-0x18]
  408134:	62 b2 7d 28 b8 eb    	vfmadd231ps ymm5,ymm0,ymm19
  40813a:	62 c2 7d 28 18 5c 24 	vbroadcastss ymm19,DWORD PTR [r12-0x18]
  408141:	fa 
  408142:	62 b2 7d 28 b8 f3    	vfmadd231ps ymm6,ymm0,ymm19
  408148:	62 e2 7d 28 18 5b fa 	vbroadcastss ymm19,DWORD PTR [rbx-0x18]
  40814f:	62 b2 7d 28 b8 fb    	vfmadd231ps ymm7,ymm0,ymm19
  408155:	62 e2 7d 28 18 5a 03 	vbroadcastss ymm19,DWORD PTR [rdx+0xc]
  40815c:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
  408161:	62 32 7d 28 b8 c3    	vfmadd231ps ymm8,ymm0,ymm19
  408167:	62 c2 7d 28 18 5f fa 	vbroadcastss ymm19,DWORD PTR [r15-0x18]
  40816e:	62 32 7d 28 b8 cb    	vfmadd231ps ymm9,ymm0,ymm19
  408174:	62 c2 7d 28 18 5b fa 	vbroadcastss ymm19,DWORD PTR [r11-0x18]
  40817b:	62 32 7d 28 b8 d3    	vfmadd231ps ymm10,ymm0,ymm19
  408181:	62 c2 7d 28 18 5a fa 	vbroadcastss ymm19,DWORD PTR [r10-0x18]
  408188:	62 32 7d 28 b8 db    	vfmadd231ps ymm11,ymm0,ymm19
  40818e:	62 c2 7d 28 18 59 fa 	vbroadcastss ymm19,DWORD PTR [r9-0x18]
  408195:	62 32 7d 28 b8 e3    	vfmadd231ps ymm12,ymm0,ymm19
  40819b:	62 c2 7d 28 18 58 fa 	vbroadcastss ymm19,DWORD PTR [r8-0x18]
  4081a2:	62 32 7d 28 b8 eb    	vfmadd231ps ymm13,ymm0,ymm19
  4081a8:	62 e2 7d 28 18 5f fa 	vbroadcastss ymm19,DWORD PTR [rdi-0x18]
  4081af:	62 32 7d 28 b8 fb    	vfmadd231ps ymm15,ymm0,ymm19
  4081b5:	62 e2 7d 28 18 5e fa 	vbroadcastss ymm19,DWORD PTR [rsi-0x18]
  4081bc:	62 a2 7d 28 b8 c3    	vfmadd231ps ymm16,ymm0,ymm19
  4081c2:	62 e2 7d 28 18 5a 03 	vbroadcastss ymm19,DWORD PTR [rdx+0xc]
  4081c9:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
  4081ce:	62 a2 7d 28 b8 cb    	vfmadd231ps ymm17,ymm0,ymm19
  4081d4:	62 e2 7d 28 18 5a 03 	vbroadcastss ymm19,DWORD PTR [rdx+0xc]
  4081db:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
  4081e0:	62 a2 7d 28 b8 d3    	vfmadd231ps ymm18,ymm0,ymm19
  4081e6:	62 e2 7d 28 18 59 03 	vbroadcastss ymm19,DWORD PTR [rcx+0xc]
  4081ed:	62 b2 7d 28 b8 cb    	vfmadd231ps ymm1,ymm0,ymm19
  4081f3:	62 e2 7d 28 18 58 fb 	vbroadcastss ymm19,DWORD PTR [rax-0x14]
  4081fa:	c4 e2 0d 16 c0       	vpermps ymm0,ymm14,ymm0
  4081ff:	62 b2 6d 28 b8 db    	vfmadd231ps ymm3,ymm2,ymm19
  408205:	62 c2 7d 28 18 5e fb 	vbroadcastss ymm19,DWORD PTR [r14-0x14]
  40820c:	62 b2 6d 28 b8 e3    	vfmadd231ps ymm4,ymm2,ymm19
  408212:	62 c2 7d 28 18 5d fb 	vbroadcastss ymm19,DWORD PTR [r13-0x14]
  408219:	62 b2 6d 28 b8 eb    	vfmadd231ps ymm5,ymm2,ymm19
  40821f:	62 c2 7d 28 18 5c 24 	vbroadcastss ymm19,DWORD PTR [r12-0x14]
  408226:	fb 
  408227:	62 b2 6d 28 b8 f3    	vfmadd231ps ymm6,ymm2,ymm19
  40822d:	62 e2 7d 28 18 5b fb 	vbroadcastss ymm19,DWORD PTR [rbx-0x14]
  408234:	62 b2 6d 28 b8 fb    	vfmadd231ps ymm7,ymm2,ymm19
  40823a:	62 e2 7d 28 18 5a 04 	vbroadcastss ymm19,DWORD PTR [rdx+0x10]
  408241:	62 32 6d 28 b8 c3    	vfmadd231ps ymm8,ymm2,ymm19
  408247:	62 c2 7d 28 18 5f fb 	vbroadcastss ymm19,DWORD PTR [r15-0x14]
  40824e:	62 32 6d 28 b8 cb    	vfmadd231ps ymm9,ymm2,ymm19
  408254:	62 c2 7d 28 18 5b fb 	vbroadcastss ymm19,DWORD PTR [r11-0x14]
  40825b:	62 32 6d 28 b8 d3    	vfmadd231ps ymm10,ymm2,ymm19
  408261:	62 c2 7d 28 18 5a fb 	vbroadcastss ymm19,DWORD PTR [r10-0x14]
  408268:	62 32 6d 28 b8 db    	vfmadd231ps ymm11,ymm2,ymm19
  40826e:	62 c2 7d 28 18 59 fb 	vbroadcastss ymm19,DWORD PTR [r9-0x14]
  408275:	62 32 6d 28 b8 e3    	vfmadd231ps ymm12,ymm2,ymm19
  40827b:	62 c2 7d 28 18 58 fb 	vbroadcastss ymm19,DWORD PTR [r8-0x14]
  408282:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
  408287:	62 32 6d 28 b8 eb    	vfmadd231ps ymm13,ymm2,ymm19
  40828d:	62 e2 7d 28 18 5f fb 	vbroadcastss ymm19,DWORD PTR [rdi-0x14]
  408294:	62 32 6d 28 b8 fb    	vfmadd231ps ymm15,ymm2,ymm19
  40829a:	62 e2 7d 28 18 5e fb 	vbroadcastss ymm19,DWORD PTR [rsi-0x14]
  4082a1:	62 a2 6d 28 b8 c3    	vfmadd231ps ymm16,ymm2,ymm19
  4082a7:	62 e2 7d 28 18 5a 04 	vbroadcastss ymm19,DWORD PTR [rdx+0x10]
  4082ae:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
  4082b3:	62 a2 6d 28 b8 cb    	vfmadd231ps ymm17,ymm2,ymm19
  4082b9:	62 e2 7d 28 18 5a 04 	vbroadcastss ymm19,DWORD PTR [rdx+0x10]
  4082c0:	48 8b 14 24          	mov    rdx,QWORD PTR [rsp]
  4082c4:	62 a2 6d 28 b8 d3    	vfmadd231ps ymm18,ymm2,ymm19
  4082ca:	62 e2 7d 28 18 59 04 	vbroadcastss ymm19,DWORD PTR [rcx+0x10]
  4082d1:	62 b2 6d 28 b8 cb    	vfmadd231ps ymm1,ymm2,ymm19
  4082d7:	c4 e2 7d 18 52 40    	vbroadcastss ymm2,DWORD PTR [rdx+0x40]
  4082dd:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
  4082e2:	c4 e3 7d 0c c2 80    	vblendps ymm0,ymm0,ymm2,0x80
  4082e8:	c4 e2 7d 18 50 f0    	vbroadcastss ymm2,DWORD PTR [rax-0x10]
  4082ee:	c4 e2 7d b8 da       	vfmadd231ps ymm3,ymm0,ymm2
  4082f3:	c4 c2 7d 18 56 f0    	vbroadcastss ymm2,DWORD PTR [r14-0x10]
  4082f9:	c4 e2 7d b8 e2       	vfmadd231ps ymm4,ymm0,ymm2
  4082fe:	c4 c2 7d 18 55 f0    	vbroadcastss ymm2,DWORD PTR [r13-0x10]
  408304:	c4 e2 7d b8 ea       	vfmadd231ps ymm5,ymm0,ymm2
  408309:	c4 c2 7d 18 54 24 f0 	vbroadcastss ymm2,DWORD PTR [r12-0x10]
  408310:	c4 e2 7d b8 f2       	vfmadd231ps ymm6,ymm0,ymm2
  408315:	c4 e2 7d 18 53 f0    	vbroadcastss ymm2,DWORD PTR [rbx-0x10]
  40831b:	c4 e2 7d b8 fa       	vfmadd231ps ymm7,ymm0,ymm2
  408320:	c4 e2 7d 18 52 14    	vbroadcastss ymm2,DWORD PTR [rdx+0x14]
  408326:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
  40832b:	c4 62 7d b8 c2       	vfmadd231ps ymm8,ymm0,ymm2
  408330:	c4 c2 7d 18 57 f0    	vbroadcastss ymm2,DWORD PTR [r15-0x10]
  408336:	c4 62 7d b8 ca       	vfmadd231ps ymm9,ymm0,ymm2
  40833b:	c4 c2 7d 18 53 f0    	vbroadcastss ymm2,DWORD PTR [r11-0x10]
  408341:	c4 62 7d b8 d2       	vfmadd231ps ymm10,ymm0,ymm2
  408346:	c4 c2 7d 18 52 f0    	vbroadcastss ymm2,DWORD PTR [r10-0x10]
  40834c:	c4 62 7d b8 da       	vfmadd231ps ymm11,ymm0,ymm2
  408351:	c4 c2 7d 18 51 f0    	vbroadcastss ymm2,DWORD PTR [r9-0x10]
  408357:	c4 62 7d b8 e2       	vfmadd231ps ymm12,ymm0,ymm2
  40835c:	c4 c2 7d 18 50 f0    	vbroadcastss ymm2,DWORD PTR [r8-0x10]
  408362:	c4 62 7d b8 ea       	vfmadd231ps ymm13,ymm0,ymm2
  408367:	c4 e2 7d 18 57 f0    	vbroadcastss ymm2,DWORD PTR [rdi-0x10]
  40836d:	c4 62 7d b8 fa       	vfmadd231ps ymm15,ymm0,ymm2
  408372:	c4 e2 7d 18 56 f0    	vbroadcastss ymm2,DWORD PTR [rsi-0x10]
  408378:	62 e2 7d 28 b8 c2    	vfmadd231ps ymm16,ymm0,ymm2
  40837e:	c4 e2 7d 18 52 14    	vbroadcastss ymm2,DWORD PTR [rdx+0x14]
  408384:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
  408389:	62 e2 7d 28 b8 ca    	vfmadd231ps ymm17,ymm0,ymm2
  40838f:	c4 e2 7d 18 52 14    	vbroadcastss ymm2,DWORD PTR [rdx+0x14]
  408395:	48 8b 54 24 08       	mov    rdx,QWORD PTR [rsp+0x8]
  40839a:	62 e2 7d 28 b8 d2    	vfmadd231ps ymm18,ymm0,ymm2
  4083a0:	c4 e2 7d 18 51 14    	vbroadcastss ymm2,DWORD PTR [rcx+0x14]
  4083a6:	62 e1 7c 28 10 1a    	vmovups ymm19,YMMWORD PTR [rdx]
  4083ac:	c4 e2 75 98 d0       	vfmadd132ps ymm2,ymm1,ymm0
  4083b1:	c5 fc 10 4a 20       	vmovups ymm1,YMMWORD PTR [rdx+0x20]
  4083b6:	62 f1 64 20 c6 c1 88 	vshufps ymm0,ymm19,ymm1,0x88
  4083bd:	62 f1 64 20 c6 c9 dd 	vshufps ymm1,ymm19,ymm1,0xdd
  4083c4:	62 e2 7d 28 18 58 fd 	vbroadcastss ymm19,DWORD PTR [rax-0xc]
  4083cb:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
  4083d0:	62 b2 7d 28 b8 db    	vfmadd231ps ymm3,ymm0,ymm19
  4083d6:	62 c2 7d 28 18 5e fd 	vbroadcastss ymm19,DWORD PTR [r14-0xc]
  4083dd:	62 e1 7c 28 28 e9    	vmovaps ymm21,ymm1
  4083e3:	62 b2 7d 28 b8 e3    	vfmadd231ps ymm4,ymm0,ymm19
  4083e9:	62 c2 7d 28 18 5d fd 	vbroadcastss ymm19,DWORD PTR [r13-0xc]
  4083f0:	62 b2 7d 28 b8 eb    	vfmadd231ps ymm5,ymm0,ymm19
  4083f6:	62 c2 7d 28 18 5c 24 	vbroadcastss ymm19,DWORD PTR [r12-0xc]
  4083fd:	fd 
  4083fe:	62 b2 7d 28 b8 f3    	vfmadd231ps ymm6,ymm0,ymm19
  408404:	62 e2 7d 28 18 5b fd 	vbroadcastss ymm19,DWORD PTR [rbx-0xc]
  40840b:	62 b2 7d 28 b8 fb    	vfmadd231ps ymm7,ymm0,ymm19
  408411:	62 e2 7d 28 18 5a 06 	vbroadcastss ymm19,DWORD PTR [rdx+0x18]
  408418:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
  40841d:	62 32 7d 28 b8 c3    	vfmadd231ps ymm8,ymm0,ymm19
  408423:	62 c2 7d 28 18 5f fd 	vbroadcastss ymm19,DWORD PTR [r15-0xc]
  40842a:	62 32 7d 28 b8 cb    	vfmadd231ps ymm9,ymm0,ymm19
  408430:	62 c2 7d 28 18 5b fd 	vbroadcastss ymm19,DWORD PTR [r11-0xc]
  408437:	62 32 7d 28 b8 d3    	vfmadd231ps ymm10,ymm0,ymm19
  40843d:	62 c2 7d 28 18 5a fd 	vbroadcastss ymm19,DWORD PTR [r10-0xc]
  408444:	62 32 7d 28 b8 db    	vfmadd231ps ymm11,ymm0,ymm19
  40844a:	62 c2 7d 28 18 59 fd 	vbroadcastss ymm19,DWORD PTR [r9-0xc]
  408451:	62 32 7d 28 b8 e3    	vfmadd231ps ymm12,ymm0,ymm19
  408457:	62 c2 7d 28 18 58 fd 	vbroadcastss ymm19,DWORD PTR [r8-0xc]
  40845e:	62 32 7d 28 b8 eb    	vfmadd231ps ymm13,ymm0,ymm19
  408464:	62 e2 7d 28 18 5f fd 	vbroadcastss ymm19,DWORD PTR [rdi-0xc]
  40846b:	62 32 7d 28 b8 fb    	vfmadd231ps ymm15,ymm0,ymm19
  408471:	62 e2 7d 28 18 5e fd 	vbroadcastss ymm19,DWORD PTR [rsi-0xc]
  408478:	62 a2 7d 28 b8 c3    	vfmadd231ps ymm16,ymm0,ymm19
  40847e:	62 e2 7d 28 18 5a 06 	vbroadcastss ymm19,DWORD PTR [rdx+0x18]
  408485:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
  40848a:	62 a2 7d 28 b8 cb    	vfmadd231ps ymm17,ymm0,ymm19
  408490:	62 e2 7d 28 18 5a 06 	vbroadcastss ymm19,DWORD PTR [rdx+0x18]
  408497:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
  40849c:	62 a2 7d 28 b8 d3    	vfmadd231ps ymm18,ymm0,ymm19
  4084a2:	62 e2 7d 28 18 59 06 	vbroadcastss ymm19,DWORD PTR [rcx+0x18]
  4084a9:	62 e2 6d 28 98 d8    	vfmadd132ps ymm19,ymm2,ymm0
  4084af:	c4 e2 7d 18 50 f8    	vbroadcastss ymm2,DWORD PTR [rax-0x8]
  4084b5:	c4 e2 0d 16 c0       	vpermps ymm0,ymm14,ymm0
  4084ba:	c4 e2 75 b8 da       	vfmadd231ps ymm3,ymm1,ymm2
  4084bf:	c4 c2 7d 18 56 f8    	vbroadcastss ymm2,DWORD PTR [r14-0x8]
  4084c5:	c4 e2 75 b8 e2       	vfmadd231ps ymm4,ymm1,ymm2
  4084ca:	c4 c2 7d 18 55 f8    	vbroadcastss ymm2,DWORD PTR [r13-0x8]
  4084d0:	c4 e2 75 b8 ea       	vfmadd231ps ymm5,ymm1,ymm2
  4084d5:	c4 c2 7d 18 54 24 f8 	vbroadcastss ymm2,DWORD PTR [r12-0x8]
  4084dc:	c4 e2 75 b8 f2       	vfmadd231ps ymm6,ymm1,ymm2
  4084e1:	c4 e2 7d 18 53 f8    	vbroadcastss ymm2,DWORD PTR [rbx-0x8]
  4084e7:	c4 e2 75 b8 fa       	vfmadd231ps ymm7,ymm1,ymm2
  4084ec:	c4 e2 7d 18 52 1c    	vbroadcastss ymm2,DWORD PTR [rdx+0x1c]
  4084f2:	c4 62 75 b8 c2       	vfmadd231ps ymm8,ymm1,ymm2
  4084f7:	c4 c2 7d 18 57 f8    	vbroadcastss ymm2,DWORD PTR [r15-0x8]
  4084fd:	c4 62 75 b8 ca       	vfmadd231ps ymm9,ymm1,ymm2
  408502:	c4 c2 7d 18 53 f8    	vbroadcastss ymm2,DWORD PTR [r11-0x8]
  408508:	c4 62 75 b8 d2       	vfmadd231ps ymm10,ymm1,ymm2
  40850d:	c4 c2 7d 18 52 f8    	vbroadcastss ymm2,DWORD PTR [r10-0x8]
  408513:	c4 62 75 b8 da       	vfmadd231ps ymm11,ymm1,ymm2
  408518:	c4 c2 7d 18 51 f8    	vbroadcastss ymm2,DWORD PTR [r9-0x8]
  40851e:	c4 62 75 b8 e2       	vfmadd231ps ymm12,ymm1,ymm2
  408523:	c4 c2 7d 18 50 f8    	vbroadcastss ymm2,DWORD PTR [r8-0x8]
  408529:	c4 62 75 b8 ea       	vfmadd231ps ymm13,ymm1,ymm2
  40852e:	c4 e2 7d 18 57 f8    	vbroadcastss ymm2,DWORD PTR [rdi-0x8]
  408534:	c4 62 75 b8 fa       	vfmadd231ps ymm15,ymm1,ymm2
  408539:	c4 e2 7d 18 56 f8    	vbroadcastss ymm2,DWORD PTR [rsi-0x8]
  40853f:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
  408544:	62 e2 75 28 b8 c2    	vfmadd231ps ymm16,ymm1,ymm2
  40854a:	c4 e2 7d 18 52 1c    	vbroadcastss ymm2,DWORD PTR [rdx+0x1c]
  408550:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
  408555:	62 f2 75 20 98 d1    	vfmadd132ps ymm2,ymm17,ymm1
  40855b:	62 e2 7d 28 18 4a 07 	vbroadcastss ymm17,DWORD PTR [rdx+0x1c]
  408562:	48 8b 54 24 08       	mov    rdx,QWORD PTR [rsp+0x8]
  408567:	62 a2 75 28 b8 d1    	vfmadd231ps ymm18,ymm1,ymm17
  40856d:	62 e2 7d 28 18 49 07 	vbroadcastss ymm17,DWORD PTR [rcx+0x1c]
  408574:	62 a2 65 20 98 e9    	vfmadd132ps ymm21,ymm19,ymm17
  40857a:	62 e2 7d 28 18 4a 10 	vbroadcastss ymm17,DWORD PTR [rdx+0x40]
  408581:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
  408586:	62 b1 7c 28 28 c9    	vmovaps ymm1,ymm17
  40858c:	62 e2 7d 28 18 48 ff 	vbroadcastss ymm17,DWORD PTR [rax-0x4]
  408593:	c4 e3 7d 0c c1 80    	vblendps ymm0,ymm0,ymm1,0x80
  408599:	62 b2 7d 28 b8 d9    	vfmadd231ps ymm3,ymm0,ymm17
  40859f:	62 c2 7d 28 18 4e ff 	vbroadcastss ymm17,DWORD PTR [r14-0x4]
  4085a6:	62 b2 7d 28 b8 e1    	vfmadd231ps ymm4,ymm0,ymm17
  4085ac:	62 c2 7d 28 18 4d ff 	vbroadcastss ymm17,DWORD PTR [r13-0x4]
  4085b3:	62 b2 7d 28 b8 e9    	vfmadd231ps ymm5,ymm0,ymm17
  4085b9:	62 c2 7d 28 18 4c 24 	vbroadcastss ymm17,DWORD PTR [r12-0x4]
  4085c0:	ff 
  4085c1:	62 b2 7d 28 b8 f1    	vfmadd231ps ymm6,ymm0,ymm17
  4085c7:	62 e2 7d 28 18 4b ff 	vbroadcastss ymm17,DWORD PTR [rbx-0x4]
  4085ce:	62 b2 7d 28 b8 f9    	vfmadd231ps ymm7,ymm0,ymm17
  4085d4:	62 e2 7d 28 18 4a 08 	vbroadcastss ymm17,DWORD PTR [rdx+0x20]
  4085db:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
  4085e0:	62 32 7d 28 b8 c1    	vfmadd231ps ymm8,ymm0,ymm17
  4085e6:	62 c2 7d 28 18 4f ff 	vbroadcastss ymm17,DWORD PTR [r15-0x4]
  4085ed:	62 32 7d 28 b8 c9    	vfmadd231ps ymm9,ymm0,ymm17
  4085f3:	62 c2 7d 28 18 4b ff 	vbroadcastss ymm17,DWORD PTR [r11-0x4]
  4085fa:	62 32 7d 28 b8 d1    	vfmadd231ps ymm10,ymm0,ymm17
  408600:	62 c2 7d 28 18 4a ff 	vbroadcastss ymm17,DWORD PTR [r10-0x4]
  408607:	62 32 7d 28 b8 d9    	vfmadd231ps ymm11,ymm0,ymm17
  40860d:	62 c2 7d 28 18 49 ff 	vbroadcastss ymm17,DWORD PTR [r9-0x4]
  408614:	62 32 7d 28 b8 e1    	vfmadd231ps ymm12,ymm0,ymm17
  40861a:	62 c2 7d 28 18 48 ff 	vbroadcastss ymm17,DWORD PTR [r8-0x4]
  408621:	62 32 7d 28 b8 e9    	vfmadd231ps ymm13,ymm0,ymm17
  408627:	62 e2 7d 28 18 4f ff 	vbroadcastss ymm17,DWORD PTR [rdi-0x4]
  40862e:	62 32 7d 28 b8 f9    	vfmadd231ps ymm15,ymm0,ymm17
  408634:	62 e2 7d 28 18 4e ff 	vbroadcastss ymm17,DWORD PTR [rsi-0x4]
  40863b:	62 a2 7d 28 b8 c1    	vfmadd231ps ymm16,ymm0,ymm17
  408641:	62 e2 7d 28 18 4a 08 	vbroadcastss ymm17,DWORD PTR [rdx+0x20]
  408648:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
  40864d:	62 e2 6d 28 98 c8    	vfmadd132ps ymm17,ymm2,ymm0
  408653:	c4 e2 7d 18 52 20    	vbroadcastss ymm2,DWORD PTR [rdx+0x20]
  408659:	62 e2 7d 28 b8 d2    	vfmadd231ps ymm18,ymm0,ymm2
  40865f:	c4 e2 7d 18 51 20    	vbroadcastss ymm2,DWORD PTR [rcx+0x20]
  408665:	48 8b 4c 24 e0       	mov    rcx,QWORD PTR [rsp-0x20]
  40866a:	48 83 44 24 20 24    	add    QWORD PTR [rsp+0x20],0x24
  408670:	48 01 4c 24 f8       	add    QWORD PTR [rsp-0x8],rcx
  408675:	62 f2 55 20 98 c2    	vfmadd132ps ymm0,ymm21,ymm2
  40867b:	48 83 44 24 10 24    	add    QWORD PTR [rsp+0x10],0x24
  408681:	48 83 44 24 18 24    	add    QWORD PTR [rsp+0x18],0x24
  408687:	48 83 44 24 f0 24    	add    QWORD PTR [rsp-0x10],0x24
  40868d:	48 01 0c 24          	add    QWORD PTR [rsp],rcx
  408691:	48 01 4c 24 08       	add    QWORD PTR [rsp+0x8],rcx
  408696:	48 39 44 24 e8       	cmp    QWORD PTR [rsp-0x18],rax
  40869b:	0f 85 6f f7 ff ff    	jne    407e10 <reuse_swizzle_o16_v1+0x190>
  4086a1:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  4086a6:	48 8b 7c 24 b8       	mov    rdi,QWORD PTR [rsp-0x48]
  4086ab:	62 f2 5d 20 16 db    	vpermps ymm3,ymm20,ymm3
  4086b1:	62 f2 5d 20 16 e4    	vpermps ymm4,ymm20,ymm4
  4086b7:	62 f2 5d 20 16 ed    	vpermps ymm5,ymm20,ymm5
  4086bd:	62 f2 5d 20 16 f6    	vpermps ymm6,ymm20,ymm6
  4086c3:	62 f2 5d 20 16 ff    	vpermps ymm7,ymm20,ymm7
  4086c9:	62 52 5d 20 16 c0    	vpermps ymm8,ymm20,ymm8
  4086cf:	62 52 5d 20 16 c9    	vpermps ymm9,ymm20,ymm9
  4086d5:	62 52 5d 20 16 d2    	vpermps ymm10,ymm20,ymm10
  4086db:	62 52 5d 20 16 db    	vpermps ymm11,ymm20,ymm11
  4086e1:	62 52 5d 20 16 e4    	vpermps ymm12,ymm20,ymm12
  4086e7:	62 52 5d 20 16 ed    	vpermps ymm13,ymm20,ymm13
  4086ed:	62 52 5d 20 16 ff    	vpermps ymm15,ymm20,ymm15
  4086f3:	62 a2 5d 20 16 c0    	vpermps ymm16,ymm20,ymm16
  4086f9:	62 a2 5d 20 16 c9    	vpermps ymm17,ymm20,ymm17
  4086ff:	62 a2 5d 20 16 d2    	vpermps ymm18,ymm20,ymm18
  408705:	62 f2 5d 20 16 c0    	vpermps ymm0,ymm20,ymm0
  40870b:	c5 fc 11 18          	vmovups YMMWORD PTR [rax],ymm3
  40870f:	c5 fc 11 60 20       	vmovups YMMWORD PTR [rax+0x20],ymm4
  408714:	c5 fc 11 68 40       	vmovups YMMWORD PTR [rax+0x40],ymm5
  408719:	c5 fc 11 70 60       	vmovups YMMWORD PTR [rax+0x60],ymm6
  40871e:	c5 fc 11 b8 80 00 00 	vmovups YMMWORD PTR [rax+0x80],ymm7
  408725:	00 
  408726:	c5 7c 11 80 a0 00 00 	vmovups YMMWORD PTR [rax+0xa0],ymm8
  40872d:	00 
  40872e:	c5 7c 11 88 c0 00 00 	vmovups YMMWORD PTR [rax+0xc0],ymm9
  408735:	00 
  408736:	c5 7c 11 90 e0 00 00 	vmovups YMMWORD PTR [rax+0xe0],ymm10
  40873d:	00 
  40873e:	c5 7c 11 98 00 01 00 	vmovups YMMWORD PTR [rax+0x100],ymm11
  408745:	00 
  408746:	c5 7c 11 a0 20 01 00 	vmovups YMMWORD PTR [rax+0x120],ymm12
  40874d:	00 
  40874e:	c5 7c 11 a8 40 01 00 	vmovups YMMWORD PTR [rax+0x140],ymm13
  408755:	00 
  408756:	c5 7c 11 b8 60 01 00 	vmovups YMMWORD PTR [rax+0x160],ymm15
  40875d:	00 
  40875e:	62 e1 7c 28 11 40 0c 	vmovups YMMWORD PTR [rax+0x180],ymm16
  408765:	62 e1 7c 28 11 48 0d 	vmovups YMMWORD PTR [rax+0x1a0],ymm17
  40876c:	62 e1 7c 28 11 50 0e 	vmovups YMMWORD PTR [rax+0x1c0],ymm18
  408773:	c5 fc 11 80 e0 01 00 	vmovups YMMWORD PTR [rax+0x1e0],ymm0
  40877a:	00 
  40877b:	48 05 00 02 00 00    	add    rax,0x200
  408781:	48 89 44 24 d0       	mov    QWORD PTR [rsp-0x30],rax
  408786:	48 01 7c 24 d8       	add    QWORD PTR [rsp-0x28],rdi
  40878b:	48 01 7c 24 e8       	add    QWORD PTR [rsp-0x18],rdi
  408790:	48 39 44 24 c8       	cmp    QWORD PTR [rsp-0x38],rax
  408795:	0f 85 a5 f5 ff ff    	jne    407d40 <reuse_swizzle_o16_v1+0xc0>
  40879b:	c5 f8 77             	vzeroupper 
  40879e:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  4087a2:	5b                   	pop    rbx
  4087a3:	41 5c                	pop    r12
  4087a5:	41 5d                	pop    r13
  4087a7:	41 5e                	pop    r14
  4087a9:	41 5f                	pop    r15
  4087ab:	5d                   	pop    rbp
  4087ac:	c3                   	ret    
  4087ad:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  4087b1:	62 e1 7c 28 28 d0    	vmovaps ymm18,ymm0
  4087b7:	62 e1 7c 28 28 c8    	vmovaps ymm17,ymm0
  4087bd:	62 e1 7c 28 28 c0    	vmovaps ymm16,ymm0
  4087c3:	c5 7c 28 f8          	vmovaps ymm15,ymm0
  4087c7:	c5 7c 28 e8          	vmovaps ymm13,ymm0
  4087cb:	c5 7c 28 e0          	vmovaps ymm12,ymm0
  4087cf:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  4087d3:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  4087d7:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  4087db:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  4087df:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  4087e3:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  4087e7:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  4087eb:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  4087ef:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  4087f3:	e9 a9 fe ff ff       	jmp    4086a1 <reuse_swizzle_o16_v1+0xa21>
  4087f8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  4087ff:	00 

0000000000408800 <gather_o4_v3>:
  408800:	55                   	push   rbp
  408801:	48 89 e5             	mov    rbp,rsp
  408804:	41 57                	push   r15
  408806:	41 56                	push   r14
  408808:	41 55                	push   r13
  40880a:	41 54                	push   r12
  40880c:	53                   	push   rbx
  40880d:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  408811:	48 83 ec 68          	sub    rsp,0x68
  408815:	48 89 7c 24 a0       	mov    QWORD PTR [rsp-0x60],rdi
  40881a:	89 4c 24 bc          	mov    DWORD PTR [rsp-0x44],ecx
  40881e:	45 85 c0             	test   r8d,r8d
  408821:	0f 8e 81 06 00 00    	jle    408ea8 <gather_o4_v3+0x6a8>
  408827:	48 63 c1             	movsxd rax,ecx
  40882a:	4c 8d 3c c0          	lea    r15,[rax+rax*8]
  40882e:	8d 40 ff             	lea    eax,[rax-0x1]
  408831:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  408835:	4e 8d 2c fe          	lea    r13,[rsi+r15*8]
  408839:	49 89 f4             	mov    r12,rsi
  40883c:	48 8d 74 86 24       	lea    rsi,[rsi+rax*4+0x24]
  408841:	41 8d 40 ff          	lea    eax,[r8-0x1]
  408845:	c1 e8 02             	shr    eax,0x2
  408848:	48 8d 04 40          	lea    rax,[rax+rax*2]
  40884c:	48 89 d3             	mov    rbx,rdx
  40884f:	48 c1 e0 07          	shl    rax,0x7
  408853:	48 8d 84 03 80 01 00 	lea    rax,[rbx+rax*1+0x180]
  40885a:	00 
  40885b:	48 89 44 24 c0       	mov    QWORD PTR [rsp-0x40],rax
  408860:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  408864:	49 63 d1             	movsxd rdx,r9d
  408867:	48 c1 e0 02          	shl    rax,0x2
  40886b:	48 01 c7             	add    rdi,rax
  40886e:	48 0f af d0          	imul   rdx,rax
  408872:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  408876:	48 01 f8             	add    rax,rdi
  408879:	48 89 7c 24 a8       	mov    QWORD PTR [rsp-0x58],rdi
  40887e:	48 89 44 24 b0       	mov    QWORD PTR [rsp-0x50],rax
  408883:	c5 fc c2 c0 00       	vcmpeqps ymm0,ymm0,ymm0
  408888:	4d 89 fe             	mov    r14,r15
  40888b:	c5 7d 6f 15 8d 93 00 	vmovdqa ymm10,YMMWORD PTR [rip+0x938d]        # 411c20 <variants+0x500>
  408892:	00 
  408893:	49 c1 e6 04          	shl    r14,0x4
  408897:	49 c1 e7 02          	shl    r15,0x2
  40889b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  4088a0:	8b 44 24 bc          	mov    eax,DWORD PTR [rsp-0x44]
  4088a4:	85 c0                	test   eax,eax
  4088a6:	0f 8e 0b 06 00 00    	jle    408eb7 <gather_o4_v3+0x6b7>
  4088ac:	c5 c0 57 ff          	vxorps xmm7,xmm7,xmm7
  4088b0:	4c 8b 5c 24 a0       	mov    r11,QWORD PTR [rsp-0x60]
  4088b5:	4c 8b 44 24 b0       	mov    r8,QWORD PTR [rsp-0x50]
  4088ba:	48 8b 7c 24 a8       	mov    rdi,QWORD PTR [rsp-0x58]
  4088bf:	4f 8d 14 27          	lea    r10,[r15+r12*1]
  4088c3:	4f 8d 0c 2f          	lea    r9,[r15+r13*1]
  4088c7:	4c 89 e9             	mov    rcx,r13
  4088ca:	4c 89 e0             	mov    rax,r12
  4088cd:	c5 fc 28 cf          	vmovaps ymm1,ymm7
  4088d1:	c5 fc 29 7c 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm7
  4088d7:	c5 fc 28 ef          	vmovaps ymm5,ymm7
  4088db:	c5 fc 29 7c 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm7
  4088e1:	c5 7c 28 ff          	vmovaps ymm15,ymm7
  4088e5:	c5 fc 28 f7          	vmovaps ymm6,ymm7
  4088e9:	c5 fc 29 7c 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm7
  4088ef:	c5 fc 28 d7          	vmovaps ymm2,ymm7
  4088f3:	c5 fc 28 df          	vmovaps ymm3,ymm7
  4088f7:	c5 7c 28 df          	vmovaps ymm11,ymm7
  4088fb:	c5 7c 28 e7          	vmovaps ymm12,ymm7
  4088ff:	90                   	nop
  408900:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  408904:	c4 02 5d 92 2c 93    	vgatherdps ymm13,DWORD PTR [r11+ymm10*4],ymm4
  40890a:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  40890e:	c4 02 5d 92 4c 93 40 	vgatherdps ymm9,DWORD PTR [r11+ymm10*4+0x40],ymm4
  408915:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  408919:	c4 02 5d 92 84 93 80 	vgatherdps ymm8,DWORD PTR [r11+ymm10*4+0x80],ymm4
  408920:	00 00 00 
  408923:	c4 e2 7d 18 20       	vbroadcastss ymm4,DWORD PTR [rax]
  408928:	48 83 c0 24          	add    rax,0x24
  40892c:	c4 e2 15 b8 ec       	vfmadd231ps ymm5,ymm13,ymm4
  408931:	c4 e2 35 b8 f4       	vfmadd231ps ymm6,ymm9,ymm4
  408936:	c4 c2 25 98 e0       	vfmadd132ps ymm4,ymm11,ymm8
  40893b:	c4 42 7d 18 1a       	vbroadcastss ymm11,DWORD PTR [r10]
  408940:	48 83 c1 24          	add    rcx,0x24
  408944:	c4 c2 15 b8 db       	vfmadd231ps ymm3,ymm13,ymm11
  408949:	49 83 c2 24          	add    r10,0x24
  40894d:	c5 7c 28 f4          	vmovaps ymm14,ymm4
  408951:	c5 fc 28 e2          	vmovaps ymm4,ymm2
  408955:	c4 e2 7d 18 51 dc    	vbroadcastss ymm2,DWORD PTR [rcx-0x24]
  40895b:	c4 c2 35 b8 e3       	vfmadd231ps ymm4,ymm9,ymm11
  408960:	c4 e2 15 b8 ca       	vfmadd231ps ymm1,ymm13,ymm2
  408965:	c4 62 35 b8 fa       	vfmadd231ps ymm15,ymm9,ymm2
  40896a:	c4 62 3d b8 e2       	vfmadd231ps ymm12,ymm8,ymm2
  40896f:	c4 c2 7d 18 11       	vbroadcastss ymm2,DWORD PTR [r9]
  408974:	c4 62 3d a8 5c 24 28 	vfmadd213ps ymm11,ymm8,YMMWORD PTR [rsp+0x28]
  40897b:	c4 62 6d a8 6c 24 48 	vfmadd213ps ymm13,ymm2,YMMWORD PTR [rsp+0x48]
  408982:	c4 62 6d a8 4c 24 08 	vfmadd213ps ymm9,ymm2,YMMWORD PTR [rsp+0x8]
  408989:	c4 62 45 98 c2       	vfmadd132ps ymm8,ymm7,ymm2
  40898e:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  408992:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  408996:	c5 7c 29 6c 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm13
  40899c:	c5 7c 29 4c 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm9
  4089a2:	c5 7c 29 44 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm8
  4089a8:	c4 02 45 92 6c 93 04 	vgatherdps ymm13,DWORD PTR [r11+ymm10*4+0x4],ymm7
  4089af:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  4089b3:	c4 02 45 92 4c 93 44 	vgatherdps ymm9,DWORD PTR [r11+ymm10*4+0x44],ymm7
  4089ba:	c4 82 6d 92 bc 93 84 	vgatherdps ymm7,DWORD PTR [r11+ymm10*4+0x84],ymm2
  4089c1:	00 00 00 
  4089c4:	c4 e2 7d 18 50 e0    	vbroadcastss ymm2,DWORD PTR [rax-0x20]
  4089ca:	49 83 c1 24          	add    r9,0x24
  4089ce:	c4 e2 15 b8 ea       	vfmadd231ps ymm5,ymm13,ymm2
  4089d3:	c4 e2 35 b8 f2       	vfmadd231ps ymm6,ymm9,ymm2
  4089d8:	c4 62 45 b8 f2       	vfmadd231ps ymm14,ymm7,ymm2
  4089dd:	c4 c2 7d 18 52 e0    	vbroadcastss ymm2,DWORD PTR [r10-0x20]
  4089e3:	c4 e2 15 b8 da       	vfmadd231ps ymm3,ymm13,ymm2
  4089e8:	c4 e2 35 b8 e2       	vfmadd231ps ymm4,ymm9,ymm2
  4089ed:	c4 62 45 b8 da       	vfmadd231ps ymm11,ymm7,ymm2
  4089f2:	c4 e2 7d 18 51 e0    	vbroadcastss ymm2,DWORD PTR [rcx-0x20]
  4089f8:	c4 e2 15 b8 ca       	vfmadd231ps ymm1,ymm13,ymm2
  4089fd:	c4 62 35 b8 fa       	vfmadd231ps ymm15,ymm9,ymm2
  408a02:	c4 62 45 b8 e2       	vfmadd231ps ymm12,ymm7,ymm2
  408a07:	c4 c2 7d 18 51 e0    	vbroadcastss ymm2,DWORD PTR [r9-0x20]
  408a0d:	c5 7c 28 c3          	vmovaps ymm8,ymm3
  408a11:	c4 62 6d a8 4c 24 28 	vfmadd213ps ymm9,ymm2,YMMWORD PTR [rsp+0x28]
  408a18:	c4 e2 6d a8 7c 24 08 	vfmadd213ps ymm7,ymm2,YMMWORD PTR [rsp+0x8]
  408a1f:	c5 fc 28 5c 24 48    	vmovaps ymm3,YMMWORD PTR [rsp+0x48]
  408a25:	c4 e2 15 b8 da       	vfmadd231ps ymm3,ymm13,ymm2
  408a2a:	c5 7c 29 4c 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm9
  408a30:	c5 fc 29 7c 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm7
  408a36:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  408a3a:	c4 02 6d 92 6c 93 08 	vgatherdps ymm13,DWORD PTR [r11+ymm10*4+0x8],ymm2
  408a41:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  408a45:	c4 02 6d 92 4c 93 48 	vgatherdps ymm9,DWORD PTR [r11+ymm10*4+0x48],ymm2
  408a4c:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  408a50:	c4 82 6d 92 bc 93 88 	vgatherdps ymm7,DWORD PTR [r11+ymm10*4+0x88],ymm2
  408a57:	00 00 00 
  408a5a:	c4 e2 7d 18 50 e4    	vbroadcastss ymm2,DWORD PTR [rax-0x1c]
  408a60:	49 01 d3             	add    r11,rdx
  408a63:	c4 e2 15 b8 ea       	vfmadd231ps ymm5,ymm13,ymm2
  408a68:	c4 e2 35 b8 f2       	vfmadd231ps ymm6,ymm9,ymm2
  408a6d:	c4 62 45 b8 f2       	vfmadd231ps ymm14,ymm7,ymm2
  408a72:	c4 c2 7d 18 52 e4    	vbroadcastss ymm2,DWORD PTR [r10-0x1c]
  408a78:	c4 62 15 b8 c2       	vfmadd231ps ymm8,ymm13,ymm2
  408a7d:	c4 e2 35 b8 e2       	vfmadd231ps ymm4,ymm9,ymm2
  408a82:	c4 62 45 b8 da       	vfmadd231ps ymm11,ymm7,ymm2
  408a87:	c4 e2 7d 18 51 e4    	vbroadcastss ymm2,DWORD PTR [rcx-0x1c]
  408a8d:	c4 e2 15 b8 ca       	vfmadd231ps ymm1,ymm13,ymm2
  408a92:	c4 62 35 b8 fa       	vfmadd231ps ymm15,ymm9,ymm2
  408a97:	c4 62 45 b8 e2       	vfmadd231ps ymm12,ymm7,ymm2
  408a9c:	c4 c2 7d 18 51 e4    	vbroadcastss ymm2,DWORD PTR [r9-0x1c]
  408aa2:	c4 62 6d a8 4c 24 48 	vfmadd213ps ymm9,ymm2,YMMWORD PTR [rsp+0x48]
  408aa9:	c4 e2 6d a8 7c 24 28 	vfmadd213ps ymm7,ymm2,YMMWORD PTR [rsp+0x28]
  408ab0:	c4 e2 15 b8 da       	vfmadd231ps ymm3,ymm13,ymm2
  408ab5:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  408ab9:	c5 7c 29 4c 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm9
  408abf:	c5 fc 29 7c 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm7
  408ac5:	c4 22 6d 92 2c 97    	vgatherdps ymm13,DWORD PTR [rdi+ymm10*4],ymm2
  408acb:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  408acf:	c4 22 6d 92 4c 97 40 	vgatherdps ymm9,DWORD PTR [rdi+ymm10*4+0x40],ymm2
  408ad6:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  408ada:	c4 a2 6d 92 bc 97 80 	vgatherdps ymm7,DWORD PTR [rdi+ymm10*4+0x80],ymm2
  408ae1:	00 00 00 
  408ae4:	c4 e2 7d 18 50 e8    	vbroadcastss ymm2,DWORD PTR [rax-0x18]
  408aea:	c4 e2 15 b8 ea       	vfmadd231ps ymm5,ymm13,ymm2
  408aef:	c4 e2 35 b8 f2       	vfmadd231ps ymm6,ymm9,ymm2
  408af4:	c4 62 45 b8 f2       	vfmadd231ps ymm14,ymm7,ymm2
  408af9:	c4 c2 7d 18 52 e8    	vbroadcastss ymm2,DWORD PTR [r10-0x18]
  408aff:	c4 62 15 b8 c2       	vfmadd231ps ymm8,ymm13,ymm2
  408b04:	c4 e2 35 b8 e2       	vfmadd231ps ymm4,ymm9,ymm2
  408b09:	c4 62 45 b8 da       	vfmadd231ps ymm11,ymm7,ymm2
  408b0e:	c4 e2 7d 18 51 e8    	vbroadcastss ymm2,DWORD PTR [rcx-0x18]
  408b14:	c4 e2 15 b8 ca       	vfmadd231ps ymm1,ymm13,ymm2
  408b19:	c4 62 35 b8 fa       	vfmadd231ps ymm15,ymm9,ymm2
  408b1e:	c4 62 45 b8 e2       	vfmadd231ps ymm12,ymm7,ymm2
  408b23:	c4 c2 7d 18 51 e8    	vbroadcastss ymm2,DWORD PTR [r9-0x18]
  408b29:	c4 62 6d a8 4c 24 48 	vfmadd213ps ymm9,ymm2,YMMWORD PTR [rsp+0x48]
  408b30:	c4 e2 6d a8 7c 24 28 	vfmadd213ps ymm7,ymm2,YMMWORD PTR [rsp+0x28]
  408b37:	c4 e2 15 b8 da       	vfmadd231ps ymm3,ymm13,ymm2
  408b3c:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  408b40:	c5 7c 29 4c 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm9
  408b46:	c5 fc 29 7c 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm7
  408b4c:	c4 22 6d 92 6c 97 04 	vgatherdps ymm13,DWORD PTR [rdi+ymm10*4+0x4],ymm2
  408b53:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  408b57:	c4 22 6d 92 4c 97 44 	vgatherdps ymm9,DWORD PTR [rdi+ymm10*4+0x44],ymm2
  408b5e:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  408b62:	c4 a2 6d 92 bc 97 84 	vgatherdps ymm7,DWORD PTR [rdi+ymm10*4+0x84],ymm2
  408b69:	00 00 00 
  408b6c:	c4 e2 7d 18 50 ec    	vbroadcastss ymm2,DWORD PTR [rax-0x14]
  408b72:	c4 e2 15 b8 ea       	vfmadd231ps ymm5,ymm13,ymm2
  408b77:	c4 e2 35 b8 f2       	vfmadd231ps ymm6,ymm9,ymm2
  408b7c:	c4 62 45 b8 f2       	vfmadd231ps ymm14,ymm7,ymm2
  408b81:	c4 c2 7d 18 52 ec    	vbroadcastss ymm2,DWORD PTR [r10-0x14]
  408b87:	c4 62 15 b8 c2       	vfmadd231ps ymm8,ymm13,ymm2
  408b8c:	c4 e2 35 b8 e2       	vfmadd231ps ymm4,ymm9,ymm2
  408b91:	c4 62 45 b8 da       	vfmadd231ps ymm11,ymm7,ymm2
  408b96:	c4 e2 7d 18 51 ec    	vbroadcastss ymm2,DWORD PTR [rcx-0x14]
  408b9c:	c4 e2 15 b8 ca       	vfmadd231ps ymm1,ymm13,ymm2
  408ba1:	c4 62 35 b8 fa       	vfmadd231ps ymm15,ymm9,ymm2
  408ba6:	c4 62 45 b8 e2       	vfmadd231ps ymm12,ymm7,ymm2
  408bab:	c4 c2 7d 18 51 ec    	vbroadcastss ymm2,DWORD PTR [r9-0x14]
  408bb1:	c4 62 6d a8 4c 24 48 	vfmadd213ps ymm9,ymm2,YMMWORD PTR [rsp+0x48]
  408bb8:	c4 e2 6d a8 7c 24 28 	vfmadd213ps ymm7,ymm2,YMMWORD PTR [rsp+0x28]
  408bbf:	c4 62 65 98 ea       	vfmadd132ps ymm13,ymm3,ymm2
  408bc4:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  408bc8:	c5 7c 29 4c 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm9
  408bce:	c5 fc 29 7c 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm7
  408bd4:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  408bd8:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  408bdc:	c4 a2 6d 92 5c 97 08 	vgatherdps ymm3,DWORD PTR [rdi+ymm10*4+0x8],ymm2
  408be3:	c4 a2 45 92 54 97 48 	vgatherdps ymm2,DWORD PTR [rdi+ymm10*4+0x48],ymm7
  408bea:	c4 a2 35 92 bc 97 88 	vgatherdps ymm7,DWORD PTR [rdi+ymm10*4+0x88],ymm9
  408bf1:	00 00 00 
  408bf4:	c4 62 7d 18 48 f0    	vbroadcastss ymm9,DWORD PTR [rax-0x10]
  408bfa:	48 01 d7             	add    rdi,rdx
  408bfd:	c4 c2 65 b8 e9       	vfmadd231ps ymm5,ymm3,ymm9
  408c02:	c4 c2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm9
  408c07:	c4 42 45 b8 f1       	vfmadd231ps ymm14,ymm7,ymm9
  408c0c:	c4 42 7d 18 4a f0    	vbroadcastss ymm9,DWORD PTR [r10-0x10]
  408c12:	c4 42 65 b8 c1       	vfmadd231ps ymm8,ymm3,ymm9
  408c17:	c4 c2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm9
  408c1c:	c4 42 45 b8 d9       	vfmadd231ps ymm11,ymm7,ymm9
  408c21:	c4 62 7d 18 49 f0    	vbroadcastss ymm9,DWORD PTR [rcx-0x10]
  408c27:	c4 c2 65 b8 c9       	vfmadd231ps ymm1,ymm3,ymm9
  408c2c:	c4 42 6d b8 f9       	vfmadd231ps ymm15,ymm2,ymm9
  408c31:	c4 42 45 b8 e1       	vfmadd231ps ymm12,ymm7,ymm9
  408c36:	c4 42 7d 18 49 f0    	vbroadcastss ymm9,DWORD PTR [r9-0x10]
  408c3c:	c4 e2 35 a8 54 24 48 	vfmadd213ps ymm2,ymm9,YMMWORD PTR [rsp+0x48]
  408c43:	c4 e2 35 a8 7c 24 28 	vfmadd213ps ymm7,ymm9,YMMWORD PTR [rsp+0x28]
  408c4a:	c4 42 65 b8 e9       	vfmadd231ps ymm13,ymm3,ymm9
  408c4f:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  408c53:	c5 fc 29 54 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm2
  408c59:	c5 fc 29 7c 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm7
  408c5f:	c4 82 35 92 1c 90    	vgatherdps ymm3,DWORD PTR [r8+ymm10*4],ymm9
  408c65:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  408c69:	c4 82 35 92 54 90 40 	vgatherdps ymm2,DWORD PTR [r8+ymm10*4+0x40],ymm9
  408c70:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  408c74:	c4 82 35 92 bc 90 80 	vgatherdps ymm7,DWORD PTR [r8+ymm10*4+0x80],ymm9
  408c7b:	00 00 00 
  408c7e:	c4 62 7d 18 48 f4    	vbroadcastss ymm9,DWORD PTR [rax-0xc]
  408c84:	c4 42 45 b8 f1       	vfmadd231ps ymm14,ymm7,ymm9
  408c89:	c4 c2 65 b8 e9       	vfmadd231ps ymm5,ymm3,ymm9
  408c8e:	c4 c2 6d b8 f1       	vfmadd231ps ymm6,ymm2,ymm9
  408c93:	c4 42 7d 18 4a f4    	vbroadcastss ymm9,DWORD PTR [r10-0xc]
  408c99:	c4 42 65 b8 c1       	vfmadd231ps ymm8,ymm3,ymm9
  408c9e:	c4 42 45 b8 d9       	vfmadd231ps ymm11,ymm7,ymm9
  408ca3:	c4 c2 6d b8 e1       	vfmadd231ps ymm4,ymm2,ymm9
  408ca8:	c4 62 7d 18 49 f4    	vbroadcastss ymm9,DWORD PTR [rcx-0xc]
  408cae:	c4 c2 65 b8 c9       	vfmadd231ps ymm1,ymm3,ymm9
  408cb3:	c4 42 6d b8 f9       	vfmadd231ps ymm15,ymm2,ymm9
  408cb8:	c4 42 45 b8 e1       	vfmadd231ps ymm12,ymm7,ymm9
  408cbd:	c4 42 7d 18 49 f4    	vbroadcastss ymm9,DWORD PTR [r9-0xc]
  408cc3:	c4 e2 35 a8 7c 24 28 	vfmadd213ps ymm7,ymm9,YMMWORD PTR [rsp+0x28]
  408cca:	c4 c2 15 98 d9       	vfmadd132ps ymm3,ymm13,ymm9
  408ccf:	c4 e2 35 a8 54 24 48 	vfmadd213ps ymm2,ymm9,YMMWORD PTR [rsp+0x48]
  408cd6:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  408cda:	c5 fc 29 7c 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm7
  408ce0:	c5 fc 29 5c 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm3
  408ce6:	c5 fc 29 54 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm2
  408cec:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  408cf0:	c4 02 35 92 6c 90 04 	vgatherdps ymm13,DWORD PTR [r8+ymm10*4+0x4],ymm9
  408cf7:	c4 e2 7d 18 50 f8    	vbroadcastss ymm2,DWORD PTR [rax-0x8]
  408cfd:	c4 02 65 92 4c 90 44 	vgatherdps ymm9,DWORD PTR [r8+ymm10*4+0x44],ymm3
  408d04:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  408d08:	c4 82 65 92 bc 90 84 	vgatherdps ymm7,DWORD PTR [r8+ymm10*4+0x84],ymm3
  408d0f:	00 00 00 
  408d12:	c4 e2 15 b8 ea       	vfmadd231ps ymm5,ymm13,ymm2
  408d17:	c4 e2 35 b8 f2       	vfmadd231ps ymm6,ymm9,ymm2
  408d1c:	c4 e2 0d 98 d7       	vfmadd132ps ymm2,ymm14,ymm7
  408d21:	c5 7c 29 c3          	vmovaps ymm3,ymm8
  408d25:	c5 fc 29 54 24 e8    	vmovaps YMMWORD PTR [rsp-0x18],ymm2
  408d2b:	c4 42 7d 18 72 f8    	vbroadcastss ymm14,DWORD PTR [r10-0x8]
  408d31:	c4 c2 35 b8 e6       	vfmadd231ps ymm4,ymm9,ymm14
  408d36:	c4 c2 15 b8 de       	vfmadd231ps ymm3,ymm13,ymm14
  408d3b:	c4 62 25 98 f7       	vfmadd132ps ymm14,ymm11,ymm7
  408d40:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  408d44:	c5 fc 28 d4          	vmovaps ymm2,ymm4
  408d48:	c4 e2 7d 18 61 f8    	vbroadcastss ymm4,DWORD PTR [rcx-0x8]
  408d4e:	c4 e2 15 b8 cc       	vfmadd231ps ymm1,ymm13,ymm4
  408d53:	c4 62 35 b8 fc       	vfmadd231ps ymm15,ymm9,ymm4
  408d58:	c4 62 45 b8 e4       	vfmadd231ps ymm12,ymm7,ymm4
  408d5d:	c4 c2 7d 18 61 f8    	vbroadcastss ymm4,DWORD PTR [r9-0x8]
  408d63:	c4 e2 5d a8 7c 24 28 	vfmadd213ps ymm7,ymm4,YMMWORD PTR [rsp+0x28]
  408d6a:	c4 62 5d a8 4c 24 48 	vfmadd213ps ymm9,ymm4,YMMWORD PTR [rsp+0x48]
  408d71:	c4 62 5d a8 6c 24 08 	vfmadd213ps ymm13,ymm4,YMMWORD PTR [rsp+0x8]
  408d78:	c5 fc 29 7c 24 c8    	vmovaps YMMWORD PTR [rsp-0x38],ymm7
  408d7e:	c5 7c 29 4c 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm9
  408d84:	c4 02 25 92 4c 90 08 	vgatherdps ymm9,DWORD PTR [r8+ymm10*4+0x8],ymm11
  408d8b:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  408d8f:	c4 02 25 92 44 90 48 	vgatherdps ymm8,DWORD PTR [r8+ymm10*4+0x48],ymm11
  408d96:	c4 c2 7d 18 62 fc    	vbroadcastss ymm4,DWORD PTR [r10-0x4]
  408d9c:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  408da0:	c4 82 25 92 bc 90 88 	vgatherdps ymm7,DWORD PTR [r8+ymm10*4+0x88],ymm11
  408da7:	00 00 00 
  408daa:	c4 e2 3d b8 d4       	vfmadd231ps ymm2,ymm8,ymm4
  408daf:	c4 e2 35 b8 dc       	vfmadd231ps ymm3,ymm9,ymm4
  408db4:	c4 e2 0d 98 e7       	vfmadd132ps ymm4,ymm14,ymm7
  408db9:	c4 62 7d 18 58 fc    	vbroadcastss ymm11,DWORD PTR [rax-0x4]
  408dbf:	c4 41 7c 28 f1       	vmovaps ymm14,ymm9
  408dc4:	c4 c2 3d b8 f3       	vfmadd231ps ymm6,ymm8,ymm11
  408dc9:	c4 c2 35 b8 eb       	vfmadd231ps ymm5,ymm9,ymm11
  408dce:	c5 fc 29 64 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm4
  408dd4:	c4 62 45 a8 5c 24 e8 	vfmadd213ps ymm11,ymm7,YMMWORD PTR [rsp-0x18]
  408ddb:	c4 e2 7d 18 61 fc    	vbroadcastss ymm4,DWORD PTR [rcx-0x4]
  408de1:	49 01 d0             	add    r8,rdx
  408de4:	c4 62 3d b8 fc       	vfmadd231ps ymm15,ymm8,ymm4
  408de9:	c4 62 45 b8 e4       	vfmadd231ps ymm12,ymm7,ymm4
  408dee:	c4 e2 35 b8 cc       	vfmadd231ps ymm1,ymm9,ymm4
  408df3:	c4 c2 7d 18 61 fc    	vbroadcastss ymm4,DWORD PTR [r9-0x4]
  408df9:	c4 62 15 98 f4       	vfmadd132ps ymm14,ymm13,ymm4
  408dfe:	c4 62 5d a8 44 24 08 	vfmadd213ps ymm8,ymm4,YMMWORD PTR [rsp+0x8]
  408e05:	c4 e2 5d a8 7c 24 c8 	vfmadd213ps ymm7,ymm4,YMMWORD PTR [rsp-0x38]
  408e0c:	c5 7c 29 74 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm14
  408e12:	c5 7c 29 44 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm8
  408e18:	48 39 c6             	cmp    rsi,rax
  408e1b:	0f 85 df fa ff ff    	jne    408900 <gather_o4_v3+0x100>
  408e21:	c5 7c 29 e4          	vmovaps ymm4,ymm12
  408e25:	c5 fc 11 2b          	vmovups YMMWORD PTR [rbx],ymm5
  408e29:	c5 fc 11 73 20       	vmovups YMMWORD PTR [rbx+0x20],ymm6
  408e2e:	c5 fc 11 8b c0 00 00 	vmovups YMMWORD PTR [rbx+0xc0],ymm1
  408e35:	00 
  408e36:	c5 fc 28 6c 24 28    	vmovaps ymm5,YMMWORD PTR [rsp+0x28]
  408e3c:	c5 fc 28 4c 24 48    	vmovaps ymm1,YMMWORD PTR [rsp+0x48]
  408e42:	c5 fc 28 74 24 08    	vmovaps ymm6,YMMWORD PTR [rsp+0x8]
  408e48:	c5 7c 11 5b 40       	vmovups YMMWORD PTR [rbx+0x40],ymm11
  408e4d:	c5 fc 11 5b 60       	vmovups YMMWORD PTR [rbx+0x60],ymm3
  408e52:	c5 fc 11 93 80 00 00 	vmovups YMMWORD PTR [rbx+0x80],ymm2
  408e59:	00 
  408e5a:	c5 fc 11 ab a0 00 00 	vmovups YMMWORD PTR [rbx+0xa0],ymm5
  408e61:	00 
  408e62:	c5 7c 11 bb e0 00 00 	vmovups YMMWORD PTR [rbx+0xe0],ymm15
  408e69:	00 
  408e6a:	c5 fc 11 a3 00 01 00 	vmovups YMMWORD PTR [rbx+0x100],ymm4
  408e71:	00 
  408e72:	c5 fc 11 8b 20 01 00 	vmovups YMMWORD PTR [rbx+0x120],ymm1
  408e79:	00 
  408e7a:	c5 fc 11 b3 40 01 00 	vmovups YMMWORD PTR [rbx+0x140],ymm6
  408e81:	00 
  408e82:	c5 fc 11 bb 60 01 00 	vmovups YMMWORD PTR [rbx+0x160],ymm7
  408e89:	00 
  408e8a:	48 81 c3 80 01 00 00 	add    rbx,0x180
  408e91:	4d 01 f4             	add    r12,r14
  408e94:	4d 01 f5             	add    r13,r14
  408e97:	4c 01 f6             	add    rsi,r14
  408e9a:	48 39 5c 24 c0       	cmp    QWORD PTR [rsp-0x40],rbx
  408e9f:	0f 85 fb f9 ff ff    	jne    4088a0 <gather_o4_v3+0xa0>
  408ea5:	c5 f8 77             	vzeroupper 
  408ea8:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  408eac:	5b                   	pop    rbx
  408ead:	41 5c                	pop    r12
  408eaf:	41 5d                	pop    r13
  408eb1:	41 5e                	pop    r14
  408eb3:	41 5f                	pop    r15
  408eb5:	5d                   	pop    rbp
  408eb6:	c3                   	ret    
  408eb7:	c5 c0 57 ff          	vxorps xmm7,xmm7,xmm7
  408ebb:	c5 fc 28 cf          	vmovaps ymm1,ymm7
  408ebf:	c5 fc 29 7c 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm7
  408ec5:	c5 fc 28 ef          	vmovaps ymm5,ymm7
  408ec9:	c5 fc 29 7c 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm7
  408ecf:	c5 fc 28 e7          	vmovaps ymm4,ymm7
  408ed3:	c5 7c 28 ff          	vmovaps ymm15,ymm7
  408ed7:	c5 fc 28 f7          	vmovaps ymm6,ymm7
  408edb:	c5 fc 29 7c 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm7
  408ee1:	c5 fc 28 d7          	vmovaps ymm2,ymm7
  408ee5:	c5 fc 28 df          	vmovaps ymm3,ymm7
  408ee9:	c5 7c 28 df          	vmovaps ymm11,ymm7
  408eed:	e9 33 ff ff ff       	jmp    408e25 <gather_o4_v3+0x625>
  408ef2:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  408ef9:	00 00 00 00 
  408efd:	0f 1f 00             	nop    DWORD PTR [rax]

0000000000408f00 <vlperm_o4_v3>:
  408f00:	55                   	push   rbp
  408f01:	48 89 e5             	mov    rbp,rsp
  408f04:	41 57                	push   r15
  408f06:	41 56                	push   r14
  408f08:	41 55                	push   r13
  408f0a:	41 54                	push   r12
  408f0c:	53                   	push   rbx
  408f0d:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  408f11:	48 89 7c 24 d8       	mov    QWORD PTR [rsp-0x28],rdi
  408f16:	89 4c 24 f4          	mov    DWORD PTR [rsp-0xc],ecx
  408f1a:	8b 5d 10             	mov    ebx,DWORD PTR [rbp+0x10]
  408f1d:	45 85 c0             	test   r8d,r8d
  408f20:	0f 8e 60 07 00 00    	jle    409686 <vlperm_o4_v3+0x786>
  408f26:	89 c8                	mov    eax,ecx
  408f28:	48 98                	cdqe   
  408f2a:	49 89 fa             	mov    r10,rdi
  408f2d:	48 8d 3c c0          	lea    rdi,[rax+rax*8]
  408f31:	8d 40 ff             	lea    eax,[rax-0x1]
  408f34:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  408f38:	49 89 f5             	mov    r13,rsi
  408f3b:	48 8d 74 86 24       	lea    rsi,[rsi+rax*4+0x24]
  408f40:	41 8d 40 ff          	lea    eax,[r8-0x1]
  408f44:	c1 e8 02             	shr    eax,0x2
  408f47:	48 8d 04 40          	lea    rax,[rax+rax*2]
  408f4b:	49 89 d4             	mov    r12,rdx
  408f4e:	48 c1 e0 07          	shl    rax,0x7
  408f52:	48 63 cb             	movsxd rcx,ebx
  408f55:	49 8d 84 04 80 01 00 	lea    rax,[r12+rax*1+0x180]
  408f5c:	00 
  408f5d:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  408f62:	49 63 d1             	movsxd rdx,r9d
  408f65:	48 8d 04 8d 00 00 00 	lea    rax,[rcx*4+0x0]
  408f6c:	00 
  408f6d:	49 89 ff             	mov    r15,rdi
  408f70:	4d 8d 74 fd 00       	lea    r14,[r13+rdi*8+0x0]
  408f75:	48 0f af d0          	imul   rdx,rax
  408f79:	48 c1 e7 02          	shl    rdi,0x2
  408f7d:	49 8d 0c ca          	lea    rcx,[r10+rcx*8]
  408f81:	4c 01 d0             	add    rax,r10
  408f84:	62 71 fd 28 6f 1d 32 	vmovdqa64 ymm11,YMMWORD PTR [rip+0x8c32]        # 411bc0 <variants+0x4a0>
  408f8b:	8c 00 00 
  408f8e:	48 89 7c 24 d0       	mov    QWORD PTR [rsp-0x30],rdi
  408f93:	48 89 4c 24 e0       	mov    QWORD PTR [rsp-0x20],rcx
  408f98:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  408f9d:	62 f1 fd 28 6f 05 79 	vmovdqa64 ymm0,YMMWORD PTR [rip+0x8c79]        # 411c20 <variants+0x500>
  408fa4:	8c 00 00 
  408fa7:	49 c1 e7 04          	shl    r15,0x4
  408fab:	62 51 fd 28 6f eb    	vmovdqa64 ymm13,ymm11
  408fb1:	62 51 fd 28 6f e3    	vmovdqa64 ymm12,ymm11
  408fb7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  408fbe:	00 00 
  408fc0:	8b 44 24 f4          	mov    eax,DWORD PTR [rsp-0xc]
  408fc4:	85 c0                	test   eax,eax
  408fc6:	0f 8e f2 05 00 00    	jle    4095be <vlperm_o4_v3+0x6be>
  408fcc:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  408fd1:	c5 c0 57 ff          	vxorps xmm7,xmm7,xmm7
  408fd5:	4e 8d 1c 28          	lea    r11,[rax+r13*1]
  408fd9:	4e 8d 14 30          	lea    r10,[rax+r14*1]
  408fdd:	48 8b 7c 24 d8       	mov    rdi,QWORD PTR [rsp-0x28]
  408fe2:	48 8b 4c 24 e8       	mov    rcx,QWORD PTR [rsp-0x18]
  408fe7:	48 8b 44 24 e0       	mov    rax,QWORD PTR [rsp-0x20]
  408fec:	4d 89 f1             	mov    r9,r14
  408fef:	4d 89 e8             	mov    r8,r13
  408ff2:	62 e1 7c 28 28 df    	vmovaps ymm19,ymm7
  408ff8:	c5 fc 28 df          	vmovaps ymm3,ymm7
  408ffc:	c5 7c 28 cf          	vmovaps ymm9,ymm7
  409000:	c5 7c 28 ff          	vmovaps ymm15,ymm7
  409004:	c5 7c 28 f7          	vmovaps ymm14,ymm7
  409008:	c5 7c 28 d7          	vmovaps ymm10,ymm7
  40900c:	62 e1 7c 28 28 cf    	vmovaps ymm17,ymm7
  409012:	62 e1 7c 28 28 c7    	vmovaps ymm16,ymm7
  409018:	c5 7c 28 c7          	vmovaps ymm8,ymm7
  40901c:	c5 fc 28 d7          	vmovaps ymm2,ymm7
  409020:	c5 fc 28 cf          	vmovaps ymm1,ymm7
  409024:	e9 0c 04 00 00       	jmp    409435 <vlperm_o4_v3+0x535>
  409029:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  409030:	c5 fc 10 bf a8 00 00 	vmovups ymm7,YMMWORD PTR [rdi+0xa8]
  409037:	00 
  409038:	62 e2 7d 28 7f d7    	vpermt2ps ymm18,ymm0,ymm7
  40903e:	c4 c2 7d 18 78 08    	vbroadcastss ymm7,DWORD PTR [r8+0x8]
  409044:	62 c2 7d 28 18 70 04 	vbroadcastss ymm22,DWORD PTR [r8+0x10]
  40904b:	62 72 6d 20 b8 c7    	vfmadd231ps ymm8,ymm18,ymm7
  409051:	c4 e2 5d b8 cf       	vfmadd231ps ymm1,ymm4,ymm7
  409056:	62 f2 65 20 b8 d7    	vfmadd231ps ymm2,ymm19,ymm7
  40905c:	c4 c2 7d 18 7b 08    	vbroadcastss ymm7,DWORD PTR [r11+0x8]
  409062:	62 e2 5d 28 b8 c7    	vfmadd231ps ymm16,ymm4,ymm7
  409068:	62 e2 65 20 b8 cf    	vfmadd231ps ymm17,ymm19,ymm7
  40906e:	62 72 6d 20 b8 d7    	vfmadd231ps ymm10,ymm18,ymm7
  409074:	c4 c2 7d 18 79 08    	vbroadcastss ymm7,DWORD PTR [r9+0x8]
  40907a:	62 e2 5d 28 b8 e7    	vfmadd231ps ymm20,ymm4,ymm7
  409080:	62 72 65 20 b8 ff    	vfmadd231ps ymm15,ymm19,ymm7
  409086:	62 72 6d 20 b8 cf    	vfmadd231ps ymm9,ymm18,ymm7
  40908c:	c4 c2 7d 18 7a 08    	vbroadcastss ymm7,DWORD PTR [r10+0x8]
  409092:	62 f2 65 20 b8 f7    	vfmadd231ps ymm6,ymm19,ymm7
  409098:	62 f2 6d 20 b8 ef    	vfmadd231ps ymm5,ymm18,ymm7
  40909e:	c4 e2 65 98 e7       	vfmadd132ps ymm4,ymm3,ymm7
  4090a3:	62 e1 7c 28 10 59 02 	vmovups ymm19,YMMWORD PTR [rcx+0x40]
  4090aa:	c5 fc 10 19          	vmovups ymm3,YMMWORD PTR [rcx]
  4090ae:	62 e1 7c 28 10 51 04 	vmovups ymm18,YMMWORD PTR [rcx+0x80]
  4090b5:	c4 c2 7d 18 7b 0c    	vbroadcastss ymm7,DWORD PTR [r11+0xc]
  4090bb:	62 f2 7d 28 7f 59 01 	vpermt2ps ymm3,ymm0,YMMWORD PTR [rcx+0x20]
  4090c2:	62 e2 7d 28 7f 59 03 	vpermt2ps ymm19,ymm0,YMMWORD PTR [rcx+0x60]
  4090c9:	62 e2 7d 28 7f 51 05 	vpermt2ps ymm18,ymm0,YMMWORD PTR [rcx+0xa0]
  4090d0:	62 e2 65 28 b8 c7    	vfmadd231ps ymm16,ymm3,ymm7
  4090d6:	62 e2 65 20 b8 cf    	vfmadd231ps ymm17,ymm19,ymm7
  4090dc:	62 72 6d 20 b8 d7    	vfmadd231ps ymm10,ymm18,ymm7
  4090e2:	c4 c2 7d 18 79 0c    	vbroadcastss ymm7,DWORD PTR [r9+0xc]
  4090e8:	62 31 7c 28 28 f4    	vmovaps ymm14,ymm20
  4090ee:	62 72 6d 20 b8 cf    	vfmadd231ps ymm9,ymm18,ymm7
  4090f4:	62 c2 7d 28 18 60 03 	vbroadcastss ymm20,DWORD PTR [r8+0xc]
  4090fb:	c4 62 65 b8 f7       	vfmadd231ps ymm14,ymm3,ymm7
  409100:	62 72 65 20 b8 ff    	vfmadd231ps ymm15,ymm19,ymm7
  409106:	c4 c2 7d 18 7a 0c    	vbroadcastss ymm7,DWORD PTR [r10+0xc]
  40910c:	62 b2 65 28 b8 cc    	vfmadd231ps ymm1,ymm3,ymm20
  409112:	62 b2 65 20 b8 d4    	vfmadd231ps ymm2,ymm19,ymm20
  409118:	c4 e2 65 b8 e7       	vfmadd231ps ymm4,ymm3,ymm7
  40911d:	62 a2 3d 28 98 e2    	vfmadd132ps ymm20,ymm8,ymm18
  409123:	62 e2 4d 28 98 df    	vfmadd132ps ymm19,ymm6,ymm7
  409129:	62 e2 55 28 98 d7    	vfmadd132ps ymm18,ymm5,ymm7
  40912f:	c5 fc 10 59 04       	vmovups ymm3,YMMWORD PTR [rcx+0x4]
  409134:	c5 7c 10 41 44       	vmovups ymm8,YMMWORD PTR [rcx+0x44]
  409139:	c5 fc 10 b9 84 00 00 	vmovups ymm7,YMMWORD PTR [rcx+0x84]
  409140:	00 
  409141:	c4 c2 7d 18 69 10    	vbroadcastss ymm5,DWORD PTR [r9+0x10]
  409147:	62 f2 7d 28 7f 99 24 	vpermt2ps ymm3,ymm0,YMMWORD PTR [rcx+0x24]
  40914e:	00 00 00 
  409151:	62 72 7d 28 7f 81 64 	vpermt2ps ymm8,ymm0,YMMWORD PTR [rcx+0x64]
  409158:	00 00 00 
  40915b:	62 f2 7d 28 7f b9 a4 	vpermt2ps ymm7,ymm0,YMMWORD PTR [rcx+0xa4]
  409162:	00 00 00 
  409165:	c4 c2 7d 18 73 10    	vbroadcastss ymm6,DWORD PTR [r11+0x10]
  40916b:	c4 62 65 b8 f5       	vfmadd231ps ymm14,ymm3,ymm5
  409170:	c4 62 3d b8 fd       	vfmadd231ps ymm15,ymm8,ymm5
  409175:	c4 e2 35 98 ef       	vfmadd132ps ymm5,ymm9,ymm7
  40917a:	c4 42 7d 18 4a 10    	vbroadcastss ymm9,DWORD PTR [r10+0x10]
  409180:	62 e2 65 28 b8 c6    	vfmadd231ps ymm16,ymm3,ymm6
  409186:	62 e2 3d 28 b8 ce    	vfmadd231ps ymm17,ymm8,ymm6
  40918c:	62 b2 65 28 b8 ce    	vfmadd231ps ymm1,ymm3,ymm22
  409192:	62 b2 3d 28 b8 d6    	vfmadd231ps ymm2,ymm8,ymm22
  409198:	c4 c2 65 b8 e1       	vfmadd231ps ymm4,ymm3,ymm9
  40919d:	62 c2 3d 28 b8 d9    	vfmadd231ps ymm19,ymm8,ymm9
  4091a3:	c5 fc 10 59 08       	vmovups ymm3,YMMWORD PTR [rcx+0x8]
  4091a8:	c5 7c 10 41 48       	vmovups ymm8,YMMWORD PTR [rcx+0x48]
  4091ad:	62 a2 45 28 b8 e6    	vfmadd231ps ymm20,ymm7,ymm22
  4091b3:	c4 e2 2d 98 f7       	vfmadd132ps ymm6,ymm10,ymm7
  4091b8:	62 c2 45 28 b8 d1    	vfmadd231ps ymm18,ymm7,ymm9
  4091be:	62 f2 7d 28 7f 99 28 	vpermt2ps ymm3,ymm0,YMMWORD PTR [rcx+0x28]
  4091c5:	00 00 00 
  4091c8:	62 72 7d 28 7f 81 68 	vpermt2ps ymm8,ymm0,YMMWORD PTR [rcx+0x68]
  4091cf:	00 00 00 
  4091d2:	c5 fc 10 b9 88 00 00 	vmovups ymm7,YMMWORD PTR [rcx+0x88]
  4091d9:	00 
  4091da:	83 fb 31             	cmp    ebx,0x31
  4091dd:	0f 84 cd 03 00 00    	je     4095b0 <vlperm_o4_v3+0x6b0>
  4091e3:	c5 7c 10 89 a8 00 00 	vmovups ymm9,YMMWORD PTR [rcx+0xa8]
  4091ea:	00 
  4091eb:	62 d2 7d 28 7f f9    	vpermt2ps ymm7,ymm0,ymm9
  4091f1:	62 c2 7d 28 18 70 05 	vbroadcastss ymm22,DWORD PTR [r8+0x14]
  4091f8:	c4 42 7d 18 49 14    	vbroadcastss ymm9,DWORD PTR [r9+0x14]
  4091fe:	62 a2 45 28 b8 e6    	vfmadd231ps ymm20,ymm7,ymm22
  409204:	62 b2 65 28 b8 ce    	vfmadd231ps ymm1,ymm3,ymm22
  40920a:	62 b2 3d 28 b8 d6    	vfmadd231ps ymm2,ymm8,ymm22
  409210:	c4 42 7d 18 53 14    	vbroadcastss ymm10,DWORD PTR [r11+0x14]
  409216:	c4 42 65 b8 f1       	vfmadd231ps ymm14,ymm3,ymm9
  40921b:	c4 42 3d b8 f9       	vfmadd231ps ymm15,ymm8,ymm9
  409220:	c4 62 55 98 cf       	vfmadd132ps ymm9,ymm5,ymm7
  409225:	c4 c2 7d 18 6a 14    	vbroadcastss ymm5,DWORD PTR [r10+0x14]
  40922b:	62 c2 65 28 b8 c2    	vfmadd231ps ymm16,ymm3,ymm10
  409231:	c4 e2 65 b8 e5       	vfmadd231ps ymm4,ymm3,ymm5
  409236:	62 c2 3d 28 b8 ca    	vfmadd231ps ymm17,ymm8,ymm10
  40923c:	c5 fc 10 18          	vmovups ymm3,YMMWORD PTR [rax]
  409240:	c4 62 4d 98 d7       	vfmadd132ps ymm10,ymm6,ymm7
  409245:	62 72 65 20 98 c5    	vfmadd132ps ymm8,ymm19,ymm5
  40924b:	62 f2 6d 20 98 fd    	vfmadd132ps ymm7,ymm18,ymm5
  409251:	c5 fc 10 70 40       	vmovups ymm6,YMMWORD PTR [rax+0x40]
  409256:	c5 fc 10 a8 80 00 00 	vmovups ymm5,YMMWORD PTR [rax+0x80]
  40925d:	00 
  40925e:	62 c2 7d 28 18 70 06 	vbroadcastss ymm22,DWORD PTR [r8+0x18]
  409265:	62 f2 7d 28 7f 70 03 	vpermt2ps ymm6,ymm0,YMMWORD PTR [rax+0x60]
  40926c:	62 f2 7d 28 7f 68 05 	vpermt2ps ymm5,ymm0,YMMWORD PTR [rax+0xa0]
  409273:	62 f2 7d 28 7f 58 01 	vpermt2ps ymm3,ymm0,YMMWORD PTR [rax+0x20]
  40927a:	62 c2 7d 28 18 6b 06 	vbroadcastss ymm21,DWORD PTR [r11+0x18]
  409281:	62 c2 7d 28 18 51 06 	vbroadcastss ymm18,DWORD PTR [r9+0x18]
  409288:	62 b2 65 28 b8 ce    	vfmadd231ps ymm1,ymm3,ymm22
  40928e:	62 b2 4d 28 b8 d6    	vfmadd231ps ymm2,ymm6,ymm22
  409294:	62 e2 5d 20 98 f5    	vfmadd132ps ymm22,ymm20,ymm5
  40929a:	62 c2 7d 28 18 62 06 	vbroadcastss ymm20,DWORD PTR [r10+0x18]
  4092a1:	62 a2 65 28 b8 c5    	vfmadd231ps ymm16,ymm3,ymm21
  4092a7:	62 32 65 28 b8 f2    	vfmadd231ps ymm14,ymm3,ymm18
  4092ad:	62 b2 5d 28 98 dc    	vfmadd132ps ymm3,ymm4,ymm20
  4092b3:	62 a2 4d 28 b8 cd    	vfmadd231ps ymm17,ymm6,ymm21
  4092b9:	62 32 4d 28 b8 fa    	vfmadd231ps ymm15,ymm6,ymm18
  4092bf:	62 b2 55 28 b8 fc    	vfmadd231ps ymm7,ymm5,ymm20
  4092c5:	62 32 55 28 b8 d5    	vfmadd231ps ymm10,ymm5,ymm21
  4092cb:	62 32 55 28 b8 ca    	vfmadd231ps ymm9,ymm5,ymm18
  4092d1:	62 32 4d 28 b8 c4    	vfmadd231ps ymm8,ymm6,ymm20
  4092d7:	62 e1 7c 28 28 d3    	vmovaps ymm18,ymm3
  4092dd:	c5 fc 10 70 44       	vmovups ymm6,YMMWORD PTR [rax+0x44]
  4092e2:	c5 fc 10 58 04       	vmovups ymm3,YMMWORD PTR [rax+0x4]
  4092e7:	62 e1 7c 28 10 a0 84 	vmovups ymm20,YMMWORD PTR [rax+0x84]
  4092ee:	00 00 00 
  4092f1:	62 a1 7c 28 28 de    	vmovaps ymm19,ymm22
  4092f7:	62 c2 7d 28 18 6b 07 	vbroadcastss ymm21,DWORD PTR [r11+0x1c]
  4092fe:	62 c2 7d 28 18 70 07 	vbroadcastss ymm22,DWORD PTR [r8+0x1c]
  409305:	c4 c2 7d 18 61 1c    	vbroadcastss ymm4,DWORD PTR [r9+0x1c]
  40930b:	c4 c2 7d 18 6a 1c    	vbroadcastss ymm5,DWORD PTR [r10+0x1c]
  409311:	62 f2 7d 28 7f 98 24 	vpermt2ps ymm3,ymm0,YMMWORD PTR [rax+0x24]
  409318:	00 00 00 
  40931b:	62 f2 7d 28 7f b0 64 	vpermt2ps ymm6,ymm0,YMMWORD PTR [rax+0x64]
  409322:	00 00 00 
  409325:	62 e2 7d 28 7f a0 a4 	vpermt2ps ymm20,ymm0,YMMWORD PTR [rax+0xa4]
  40932c:	00 00 00 
  40932f:	62 b2 65 28 b8 ce    	vfmadd231ps ymm1,ymm3,ymm22
  409335:	62 b2 4d 28 b8 d6    	vfmadd231ps ymm2,ymm6,ymm22
  40933b:	62 a2 65 28 b8 c5    	vfmadd231ps ymm16,ymm3,ymm21
  409341:	62 a2 65 20 98 f4    	vfmadd132ps ymm22,ymm19,ymm20
  409347:	62 a2 4d 28 b8 cd    	vfmadd231ps ymm17,ymm6,ymm21
  40934d:	62 e1 7c 28 28 de    	vmovaps ymm19,ymm6
  409353:	c4 62 65 b8 f4       	vfmadd231ps ymm14,ymm3,ymm4
  409358:	c4 62 4d b8 fc       	vfmadd231ps ymm15,ymm6,ymm4
  40935d:	62 e2 65 28 b8 d5    	vfmadd231ps ymm18,ymm3,ymm5
  409363:	c5 fc 10 70 48       	vmovups ymm6,YMMWORD PTR [rax+0x48]
  409368:	c5 fc 10 58 08       	vmovups ymm3,YMMWORD PTR [rax+0x8]
  40936d:	62 a2 2d 28 98 ec    	vfmadd132ps ymm21,ymm10,ymm20
  409373:	62 72 5d 20 b8 cc    	vfmadd231ps ymm9,ymm20,ymm4
  409379:	62 e2 3d 28 98 dd    	vfmadd132ps ymm19,ymm8,ymm5
  40937f:	62 e2 45 28 98 e5    	vfmadd132ps ymm20,ymm7,ymm5
  409385:	62 f2 7d 28 7f 98 28 	vpermt2ps ymm3,ymm0,YMMWORD PTR [rax+0x28]
  40938c:	00 00 00 
  40938f:	62 f2 7d 28 7f b0 68 	vpermt2ps ymm6,ymm0,YMMWORD PTR [rax+0x68]
  409396:	00 00 00 
  409399:	c5 fc 10 b8 88 00 00 	vmovups ymm7,YMMWORD PTR [rax+0x88]
  4093a0:	00 
  4093a1:	83 fb 31             	cmp    ebx,0x31
  4093a4:	0f 84 f6 01 00 00    	je     4095a0 <vlperm_o4_v3+0x6a0>
  4093aa:	c5 fc 10 a8 a8 00 00 	vmovups ymm5,YMMWORD PTR [rax+0xa8]
  4093b1:	00 
  4093b2:	62 f2 7d 28 7f fd    	vpermt2ps ymm7,ymm0,ymm5
  4093b8:	c4 42 7d 18 40 20    	vbroadcastss ymm8,DWORD PTR [r8+0x20]
  4093be:	c4 42 7d 18 53 20    	vbroadcastss ymm10,DWORD PTR [r11+0x20]
  4093c4:	c4 c2 7d 18 61 20    	vbroadcastss ymm4,DWORD PTR [r9+0x20]
  4093ca:	c4 c2 7d 18 6a 20    	vbroadcastss ymm5,DWORD PTR [r10+0x20]
  4093d0:	49 83 c0 24          	add    r8,0x24
  4093d4:	c4 c2 65 b8 c8       	vfmadd231ps ymm1,ymm3,ymm8
  4093d9:	62 c2 65 28 b8 c2    	vfmadd231ps ymm16,ymm3,ymm10
  4093df:	c4 c2 4d b8 d0       	vfmadd231ps ymm2,ymm6,ymm8
  4093e4:	62 c2 4d 28 b8 ca    	vfmadd231ps ymm17,ymm6,ymm10
  4093ea:	62 72 4d 20 98 c7    	vfmadd132ps ymm8,ymm22,ymm7
  4093f0:	62 72 55 20 98 d7    	vfmadd132ps ymm10,ymm21,ymm7
  4093f6:	c4 62 65 b8 f4       	vfmadd231ps ymm14,ymm3,ymm4
  4093fb:	c4 62 45 b8 cc       	vfmadd231ps ymm9,ymm7,ymm4
  409400:	c4 62 4d b8 fc       	vfmadd231ps ymm15,ymm6,ymm4
  409405:	62 f2 6d 20 98 dd    	vfmadd132ps ymm3,ymm18,ymm5
  40940b:	62 e2 4d 28 b8 dd    	vfmadd231ps ymm19,ymm6,ymm5
  409411:	62 f2 5d 20 98 fd    	vfmadd132ps ymm7,ymm20,ymm5
  409417:	48 01 d7             	add    rdi,rdx
  40941a:	49 83 c3 24          	add    r11,0x24
  40941e:	49 83 c1 24          	add    r9,0x24
  409422:	49 83 c2 24          	add    r10,0x24
  409426:	48 01 d0             	add    rax,rdx
  409429:	48 01 d1             	add    rcx,rdx
  40942c:	4c 39 c6             	cmp    rsi,r8
  40942f:	0f 84 cb 01 00 00    	je     409600 <vlperm_o4_v3+0x700>
  409435:	c5 fc 10 27          	vmovups ymm4,YMMWORD PTR [rdi]
  409439:	c5 fc 10 77 40       	vmovups ymm6,YMMWORD PTR [rdi+0x40]
  40943e:	c5 fc 10 af 80 00 00 	vmovups ymm5,YMMWORD PTR [rdi+0x80]
  409445:	00 
  409446:	62 c2 7d 28 18 10    	vbroadcastss ymm18,DWORD PTR [r8]
  40944c:	62 f2 7d 28 7f 67 01 	vpermt2ps ymm4,ymm0,YMMWORD PTR [rdi+0x20]
  409453:	62 f2 7d 28 7f 6f 05 	vpermt2ps ymm5,ymm0,YMMWORD PTR [rdi+0xa0]
  40945a:	62 f2 7d 28 7f 77 03 	vpermt2ps ymm6,ymm0,YMMWORD PTR [rdi+0x60]
  409461:	62 b2 5d 28 b8 ca    	vfmadd231ps ymm1,ymm4,ymm18
  409467:	62 b2 4d 28 b8 d2    	vfmadd231ps ymm2,ymm6,ymm18
  40946d:	62 32 55 28 b8 c2    	vfmadd231ps ymm8,ymm5,ymm18
  409473:	62 c2 7d 28 18 13    	vbroadcastss ymm18,DWORD PTR [r11]
  409479:	62 c1 7c 28 28 e6    	vmovaps ymm20,ymm14
  40947f:	62 a2 5d 28 b8 c2    	vfmadd231ps ymm16,ymm4,ymm18
  409485:	62 a2 4d 28 b8 ca    	vfmadd231ps ymm17,ymm6,ymm18
  40948b:	62 32 55 28 b8 d2    	vfmadd231ps ymm10,ymm5,ymm18
  409491:	62 c2 7d 28 18 11    	vbroadcastss ymm18,DWORD PTR [r9]
  409497:	62 a2 5d 28 b8 e2    	vfmadd231ps ymm20,ymm4,ymm18
  40949d:	62 32 4d 28 b8 fa    	vfmadd231ps ymm15,ymm6,ymm18
  4094a3:	62 32 55 28 b8 ca    	vfmadd231ps ymm9,ymm5,ymm18
  4094a9:	62 c2 7d 28 18 12    	vbroadcastss ymm18,DWORD PTR [r10]
  4094af:	62 b2 65 20 98 f2    	vfmadd132ps ymm6,ymm19,ymm18
  4094b5:	62 b2 5d 28 b8 da    	vfmadd231ps ymm3,ymm4,ymm18
  4094bb:	62 b2 55 28 b8 fa    	vfmadd231ps ymm7,ymm5,ymm18
  4094c1:	c5 fc 10 67 04       	vmovups ymm4,YMMWORD PTR [rdi+0x4]
  4094c6:	c5 fc 10 af 84 00 00 	vmovups ymm5,YMMWORD PTR [rdi+0x84]
  4094cd:	00 
  4094ce:	c5 7c 28 f6          	vmovaps ymm14,ymm6
  4094d2:	c5 fc 10 77 44       	vmovups ymm6,YMMWORD PTR [rdi+0x44]
  4094d7:	62 c2 7d 28 18 50 01 	vbroadcastss ymm18,DWORD PTR [r8+0x4]
  4094de:	62 f2 7d 28 7f a7 24 	vpermt2ps ymm4,ymm0,YMMWORD PTR [rdi+0x24]
  4094e5:	00 00 00 
  4094e8:	62 f2 7d 28 7f b7 64 	vpermt2ps ymm6,ymm0,YMMWORD PTR [rdi+0x64]
  4094ef:	00 00 00 
  4094f2:	62 f2 7d 28 7f af a4 	vpermt2ps ymm5,ymm0,YMMWORD PTR [rdi+0xa4]
  4094f9:	00 00 00 
  4094fc:	62 b2 5d 28 b8 ca    	vfmadd231ps ymm1,ymm4,ymm18
  409502:	62 b2 4d 28 b8 d2    	vfmadd231ps ymm2,ymm6,ymm18
  409508:	62 32 55 28 b8 c2    	vfmadd231ps ymm8,ymm5,ymm18
  40950e:	62 c2 7d 28 18 53 01 	vbroadcastss ymm18,DWORD PTR [r11+0x4]
  409515:	62 e1 7c 28 10 9f 48 	vmovups ymm19,YMMWORD PTR [rdi+0x48]
  40951c:	00 00 00 
  40951f:	62 a2 5d 28 b8 c2    	vfmadd231ps ymm16,ymm4,ymm18
  409525:	62 a2 4d 28 b8 ca    	vfmadd231ps ymm17,ymm6,ymm18
  40952b:	62 32 55 28 b8 d2    	vfmadd231ps ymm10,ymm5,ymm18
  409531:	62 c2 7d 28 18 51 01 	vbroadcastss ymm18,DWORD PTR [r9+0x4]
  409538:	62 e2 7d 28 7f 9f 68 	vpermt2ps ymm19,ymm0,YMMWORD PTR [rdi+0x68]
  40953f:	00 00 00 
  409542:	62 a2 5d 28 b8 e2    	vfmadd231ps ymm20,ymm4,ymm18
  409548:	62 32 4d 28 b8 fa    	vfmadd231ps ymm15,ymm6,ymm18
  40954e:	62 32 55 28 b8 ca    	vfmadd231ps ymm9,ymm5,ymm18
  409554:	62 c2 7d 28 18 52 01 	vbroadcastss ymm18,DWORD PTR [r10+0x4]
  40955b:	62 b2 5d 28 b8 da    	vfmadd231ps ymm3,ymm4,ymm18
  409561:	c5 fc 10 67 08       	vmovups ymm4,YMMWORD PTR [rdi+0x8]
  409566:	62 b2 0d 28 98 f2    	vfmadd132ps ymm6,ymm14,ymm18
  40956c:	62 b2 45 28 98 ea    	vfmadd132ps ymm5,ymm7,ymm18
  409572:	62 f2 7d 28 7f a7 28 	vpermt2ps ymm4,ymm0,YMMWORD PTR [rdi+0x28]
  409579:	00 00 00 
  40957c:	62 e1 7c 28 10 97 88 	vmovups ymm18,YMMWORD PTR [rdi+0x88]
  409583:	00 00 00 
  409586:	83 fb 31             	cmp    ebx,0x31
  409589:	0f 85 a1 fa ff ff    	jne    409030 <vlperm_o4_v3+0x130>
  40958f:	c4 e2 25 2c bf a8 00 	vmaskmovps ymm7,ymm11,YMMWORD PTR [rdi+0xa8]
  409596:	00 00 
  409598:	e9 9b fa ff ff       	jmp    409038 <vlperm_o4_v3+0x138>
  40959d:	0f 1f 00             	nop    DWORD PTR [rax]
  4095a0:	c4 e2 1d 2c a8 a8 00 	vmaskmovps ymm5,ymm12,YMMWORD PTR [rax+0xa8]
  4095a7:	00 00 
  4095a9:	e9 04 fe ff ff       	jmp    4093b2 <vlperm_o4_v3+0x4b2>
  4095ae:	66 90                	xchg   ax,ax
  4095b0:	c4 62 15 2c 89 a8 00 	vmaskmovps ymm9,ymm13,YMMWORD PTR [rcx+0xa8]
  4095b7:	00 00 
  4095b9:	e9 2d fc ff ff       	jmp    4091eb <vlperm_o4_v3+0x2eb>
  4095be:	c5 c0 57 ff          	vxorps xmm7,xmm7,xmm7
  4095c2:	62 e1 7c 28 28 df    	vmovaps ymm19,ymm7
  4095c8:	c5 fc 28 df          	vmovaps ymm3,ymm7
  4095cc:	c5 7c 28 cf          	vmovaps ymm9,ymm7
  4095d0:	c5 7c 28 ff          	vmovaps ymm15,ymm7
  4095d4:	c5 7c 28 f7          	vmovaps ymm14,ymm7
  4095d8:	c5 7c 28 d7          	vmovaps ymm10,ymm7
  4095dc:	62 e1 7c 28 28 cf    	vmovaps ymm17,ymm7
  4095e2:	62 e1 7c 28 28 c7    	vmovaps ymm16,ymm7
  4095e8:	c5 7c 28 c7          	vmovaps ymm8,ymm7
  4095ec:	c5 fc 28 d7          	vmovaps ymm2,ymm7
  4095f0:	c5 fc 28 cf          	vmovaps ymm1,ymm7
  4095f4:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  4095fb:	00 00 00 00 
  4095ff:	90                   	nop
  409600:	c4 c1 7c 11 0c 24    	vmovups YMMWORD PTR [r12],ymm1
  409606:	c4 c1 7c 11 54 24 20 	vmovups YMMWORD PTR [r12+0x20],ymm2
  40960d:	c4 41 7c 11 44 24 40 	vmovups YMMWORD PTR [r12+0x40],ymm8
  409614:	62 c1 7c 28 11 44 24 	vmovups YMMWORD PTR [r12+0x60],ymm16
  40961b:	03 
  40961c:	62 c1 7c 28 11 4c 24 	vmovups YMMWORD PTR [r12+0x80],ymm17
  409623:	04 
  409624:	c4 41 7c 11 94 24 a0 	vmovups YMMWORD PTR [r12+0xa0],ymm10
  40962b:	00 00 00 
  40962e:	c4 41 7c 11 b4 24 c0 	vmovups YMMWORD PTR [r12+0xc0],ymm14
  409635:	00 00 00 
  409638:	c4 41 7c 11 bc 24 e0 	vmovups YMMWORD PTR [r12+0xe0],ymm15
  40963f:	00 00 00 
  409642:	c4 41 7c 11 8c 24 00 	vmovups YMMWORD PTR [r12+0x100],ymm9
  409649:	01 00 00 
  40964c:	c4 c1 7c 11 9c 24 20 	vmovups YMMWORD PTR [r12+0x120],ymm3
  409653:	01 00 00 
  409656:	62 c1 7c 28 11 5c 24 	vmovups YMMWORD PTR [r12+0x140],ymm19
  40965d:	0a 
  40965e:	c4 c1 7c 11 bc 24 60 	vmovups YMMWORD PTR [r12+0x160],ymm7
  409665:	01 00 00 
  409668:	49 81 c4 80 01 00 00 	add    r12,0x180
  40966f:	4c 01 fe             	add    rsi,r15
  409672:	4d 01 fd             	add    r13,r15
  409675:	4d 01 fe             	add    r14,r15
  409678:	4c 39 64 24 f8       	cmp    QWORD PTR [rsp-0x8],r12
  40967d:	0f 85 3d f9 ff ff    	jne    408fc0 <vlperm_o4_v3+0xc0>
  409683:	c5 f8 77             	vzeroupper 
  409686:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  40968a:	5b                   	pop    rbx
  40968b:	41 5c                	pop    r12
  40968d:	41 5d                	pop    r13
  40968f:	41 5e                	pop    r14
  409691:	41 5f                	pop    r15
  409693:	5d                   	pop    rbp
  409694:	c3                   	ret    
  409695:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40969c:	00 00 00 00 

00000000004096a0 <vlreuse_o4_v3>:
  4096a0:	55                   	push   rbp
  4096a1:	48 89 e5             	mov    rbp,rsp
  4096a4:	41 57                	push   r15
  4096a6:	41 56                	push   r14
  4096a8:	41 55                	push   r13
  4096aa:	41 54                	push   r12
  4096ac:	53                   	push   rbx
  4096ad:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  4096b1:	48 89 7c 24 d8       	mov    QWORD PTR [rsp-0x28],rdi
  4096b6:	89 4c 24 f4          	mov    DWORD PTR [rsp-0xc],ecx
  4096ba:	45 85 c0             	test   r8d,r8d
  4096bd:	0f 8e ba 06 00 00    	jle    409d7d <vlreuse_o4_v3+0x6dd>
  4096c3:	48 63 c1             	movsxd rax,ecx
  4096c6:	4c 8d 3c c0          	lea    r15,[rax+rax*8]
  4096ca:	8d 40 ff             	lea    eax,[rax-0x1]
  4096cd:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  4096d1:	4e 8d 2c fe          	lea    r13,[rsi+r15*8]
  4096d5:	49 89 f4             	mov    r12,rsi
  4096d8:	48 8d 74 86 24       	lea    rsi,[rsi+rax*4+0x24]
  4096dd:	41 8d 40 ff          	lea    eax,[r8-0x1]
  4096e1:	c1 e8 02             	shr    eax,0x2
  4096e4:	48 8d 04 40          	lea    rax,[rax+rax*2]
  4096e8:	48 89 d3             	mov    rbx,rdx
  4096eb:	48 c1 e0 07          	shl    rax,0x7
  4096ef:	48 8d 84 03 80 01 00 	lea    rax,[rbx+rax*1+0x180]
  4096f6:	00 
  4096f7:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  4096fc:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  409700:	49 63 d1             	movsxd rdx,r9d
  409703:	48 c1 e0 02          	shl    rax,0x2
  409707:	48 01 c7             	add    rdi,rax
  40970a:	48 0f af d0          	imul   rdx,rax
  40970e:	48 01 f8             	add    rax,rdi
  409711:	48 89 7c 24 e0       	mov    QWORD PTR [rsp-0x20],rdi
  409716:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  40971b:	4d 89 fe             	mov    r14,r15
  40971e:	62 e1 fd 28 6f 15 f8 	vmovdqa64 ymm18,YMMWORD PTR [rip+0x84f8]        # 411c20 <variants+0x500>
  409725:	84 00 00 
  409728:	62 e1 fd 28 6f 0d 0e 	vmovdqa64 ymm17,YMMWORD PTR [rip+0x850e]        # 411c40 <variants+0x520>
  40972f:	85 00 00 
  409732:	62 e1 fd 28 6f 05 a4 	vmovdqa64 ymm16,YMMWORD PTR [rip+0x84a4]        # 411be0 <variants+0x4c0>
  409739:	84 00 00 
  40973c:	49 c1 e6 04          	shl    r14,0x4
  409740:	49 c1 e7 02          	shl    r15,0x2
  409744:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40974b:	00 00 00 00 
  40974f:	90                   	nop
  409750:	8b 44 24 f4          	mov    eax,DWORD PTR [rsp-0xc]
  409754:	85 c0                	test   eax,eax
  409756:	0f 8e 30 06 00 00    	jle    409d8c <vlreuse_o4_v3+0x6ec>
  40975c:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  409760:	4c 8b 5c 24 d8       	mov    r11,QWORD PTR [rsp-0x28]
  409765:	4c 8b 44 24 e8       	mov    r8,QWORD PTR [rsp-0x18]
  40976a:	48 8b 7c 24 e0       	mov    rdi,QWORD PTR [rsp-0x20]
  40976f:	4f 8d 14 27          	lea    r10,[r15+r12*1]
  409773:	4f 8d 0c 2f          	lea    r9,[r15+r13*1]
  409777:	4c 89 e9             	mov    rcx,r13
  40977a:	4c 89 e0             	mov    rax,r12
  40977d:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  409781:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  409785:	62 61 7c 28 28 d0    	vmovaps ymm26,ymm0
  40978b:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  40978f:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  409793:	62 61 7c 28 28 d8    	vmovaps ymm27,ymm0
  409799:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  40979d:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  4097a1:	c5 7c 28 e8          	vmovaps ymm13,ymm0
  4097a5:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  4097a9:	c5 fc 28 c8          	vmovaps ymm1,ymm0
  4097ad:	0f 1f 00             	nop    DWORD PTR [rax]
  4097b0:	c4 c1 7c 10 33       	vmovups ymm6,YMMWORD PTR [r11]
  4097b5:	c4 41 7c 10 5b 20    	vmovups ymm11,YMMWORD PTR [r11+0x20]
  4097bb:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  4097c0:	62 c2 7d 28 18 32    	vbroadcastss ymm22,DWORD PTR [r10]
  4097c6:	62 e2 7d 28 18 21    	vbroadcastss ymm20,DWORD PTR [rcx]
  4097cc:	62 42 7d 28 18 09    	vbroadcastss ymm25,DWORD PTR [r9]
  4097d2:	c5 fc 28 ee          	vmovaps ymm5,ymm6
  4097d6:	62 d2 6d 20 7f eb    	vpermt2ps ymm5,ymm18,ymm11
  4097dc:	c4 c2 55 b8 ce       	vfmadd231ps ymm1,ymm5,ymm14
  4097e1:	62 32 55 28 b8 ce    	vfmadd231ps ymm9,ymm5,ymm22
  4097e7:	62 32 55 28 b8 d4    	vfmadd231ps ymm10,ymm5,ymm20
  4097ed:	62 92 55 28 b8 e1    	vfmadd231ps ymm4,ymm5,ymm25
  4097f3:	62 d2 75 20 7f f3    	vpermt2ps ymm6,ymm17,ymm11
  4097f9:	62 e2 7d 28 18 58 01 	vbroadcastss ymm19,DWORD PTR [rax+0x4]
  409800:	62 c2 7d 28 18 6a 01 	vbroadcastss ymm21,DWORD PTR [r10+0x4]
  409807:	c4 62 7d 18 59 04    	vbroadcastss ymm11,DWORD PTR [rcx+0x4]
  40980d:	62 c2 7d 28 18 79 01 	vbroadcastss ymm23,DWORD PTR [r9+0x4]
  409814:	62 b2 4d 28 b8 cb    	vfmadd231ps ymm1,ymm6,ymm19
  40981a:	62 b2 4d 28 b8 e7    	vfmadd231ps ymm4,ymm6,ymm23
  409820:	62 32 4d 28 b8 cd    	vfmadd231ps ymm9,ymm6,ymm21
  409826:	c4 42 4d b8 d3       	vfmadd231ps ymm10,ymm6,ymm11
  40982b:	c4 42 7d 18 63 40    	vbroadcastss ymm12,DWORD PTR [r11+0x40]
  409831:	62 62 7d 28 18 70 02 	vbroadcastss ymm30,DWORD PTR [rax+0x8]
  409838:	62 42 7d 28 18 6a 02 	vbroadcastss ymm29,DWORD PTR [r10+0x8]
  40983f:	62 62 7d 28 18 79 02 	vbroadcastss ymm31,DWORD PTR [rcx+0x8]
  409846:	62 42 7d 28 18 41 02 	vbroadcastss ymm24,DWORD PTR [r9+0x8]
  40984d:	62 f2 7d 20 16 f5    	vpermps ymm6,ymm16,ymm5
  409853:	c4 c1 7c 10 6b 40    	vmovups ymm5,YMMWORD PTR [r11+0x40]
  409859:	c4 c3 4d 0c f4 80    	vblendps ymm6,ymm6,ymm12,0x80
  40985f:	c4 41 7c 10 63 60    	vmovups ymm12,YMMWORD PTR [r11+0x60]
  409865:	62 12 4d 28 b8 d7    	vfmadd231ps ymm10,ymm6,ymm31
  40986b:	62 92 4d 28 b8 ce    	vfmadd231ps ymm1,ymm6,ymm30
  409871:	62 12 4d 28 b8 cd    	vfmadd231ps ymm9,ymm6,ymm29
  409877:	62 92 5d 28 98 f0    	vfmadd132ps ymm6,ymm4,ymm24
  40987d:	c5 fc 28 e5          	vmovaps ymm4,ymm5
  409881:	62 d2 6d 20 7f e4    	vpermt2ps ymm4,ymm18,ymm12
  409887:	c4 c2 5d b8 d6       	vfmadd231ps ymm2,ymm4,ymm14
  40988c:	62 32 5d 28 b8 c6    	vfmadd231ps ymm8,ymm4,ymm22
  409892:	62 b2 5d 28 b8 fc    	vfmadd231ps ymm7,ymm4,ymm20
  409898:	62 92 5d 28 b8 d9    	vfmadd231ps ymm3,ymm4,ymm25
  40989e:	62 d2 75 20 7f ec    	vpermt2ps ymm5,ymm17,ymm12
  4098a4:	62 b2 55 28 b8 d3    	vfmadd231ps ymm2,ymm5,ymm19
  4098aa:	62 32 55 28 b8 c5    	vfmadd231ps ymm8,ymm5,ymm21
  4098b0:	c4 c2 55 b8 fb       	vfmadd231ps ymm7,ymm5,ymm11
  4098b5:	62 b2 55 28 b8 df    	vfmadd231ps ymm3,ymm5,ymm23
  4098bb:	c4 42 7d 18 a3 80 00 	vbroadcastss ymm12,DWORD PTR [r11+0x80]
  4098c2:	00 00 
  4098c4:	62 f2 7d 20 16 ec    	vpermps ymm5,ymm16,ymm4
  4098ca:	c4 c1 7c 10 a3 80 00 	vmovups ymm4,YMMWORD PTR [r11+0x80]
  4098d1:	00 00 
  4098d3:	c4 c3 55 0c ec 80    	vblendps ymm5,ymm5,ymm12,0x80
  4098d9:	c4 41 7c 10 a3 a0 00 	vmovups ymm12,YMMWORD PTR [r11+0xa0]
  4098e0:	00 00 
  4098e2:	62 92 55 28 b8 d6    	vfmadd231ps ymm2,ymm5,ymm30
  4098e8:	62 12 55 28 b8 c5    	vfmadd231ps ymm8,ymm5,ymm29
  4098ee:	62 92 55 28 b8 ff    	vfmadd231ps ymm7,ymm5,ymm31
  4098f4:	62 92 65 28 98 e8    	vfmadd132ps ymm5,ymm3,ymm24
  4098fa:	c5 fc 28 dc          	vmovaps ymm3,ymm4
  4098fe:	62 d2 6d 20 7f dc    	vpermt2ps ymm3,ymm18,ymm12
  409904:	62 22 65 28 b8 de    	vfmadd231ps ymm27,ymm3,ymm22
  40990a:	c4 41 7c 28 fe       	vmovaps ymm15,ymm14
  40990f:	c4 62 15 98 fb       	vfmadd132ps ymm15,ymm13,ymm3
  409914:	62 92 65 28 b8 c1    	vfmadd231ps ymm0,ymm3,ymm25
  40991a:	62 d2 75 20 7f e4    	vpermt2ps ymm4,ymm17,ymm12
  409920:	62 22 65 28 b8 d4    	vfmadd231ps ymm26,ymm3,ymm20
  409926:	62 e2 25 20 98 ec    	vfmadd132ps ymm21,ymm27,ymm4
  40992c:	62 32 5d 28 b8 fb    	vfmadd231ps ymm15,ymm4,ymm19
  409932:	62 e2 7d 28 98 fc    	vfmadd132ps ymm23,ymm0,ymm4
  409938:	c4 c2 7d 18 83 c0 00 	vbroadcastss ymm0,DWORD PTR [r11+0xc0]
  40993f:	00 00 
  409941:	62 72 2d 20 98 dc    	vfmadd132ps ymm11,ymm26,ymm4
  409947:	62 72 7d 20 16 e3    	vpermps ymm12,ymm16,ymm3
  40994d:	c5 fc 10 27          	vmovups ymm4,YMMWORD PTR [rdi]
  409951:	c4 63 1d 0c e0 80    	vblendps ymm12,ymm12,ymm0,0x80
  409957:	62 31 7c 28 28 ed    	vmovaps ymm13,ymm21
  40995d:	c5 fc 10 47 20       	vmovups ymm0,YMMWORD PTR [rdi+0x20]
  409962:	62 42 7d 28 18 59 03 	vbroadcastss ymm27,DWORD PTR [r9+0xc]
  409969:	62 62 7d 28 18 61 03 	vbroadcastss ymm28,DWORD PTR [rcx+0xc]
  409970:	62 12 1d 28 b8 fe    	vfmadd231ps ymm15,ymm12,ymm30
  409976:	62 12 1d 28 b8 ed    	vfmadd231ps ymm13,ymm12,ymm29
  40997c:	62 62 7d 28 18 70 03 	vbroadcastss ymm30,DWORD PTR [rax+0xc]
  409983:	62 42 7d 28 18 6a 03 	vbroadcastss ymm29,DWORD PTR [r10+0xc]
  40998a:	c5 fc 28 dc          	vmovaps ymm3,ymm4
  40998e:	62 f2 6d 20 7f d8    	vpermt2ps ymm3,ymm18,ymm0
  409994:	62 f2 75 20 7f e0    	vpermt2ps ymm4,ymm17,ymm0
  40999a:	c5 7c 29 d0          	vmovaps ymm0,ymm10
  40999e:	62 92 65 28 b8 ce    	vfmadd231ps ymm1,ymm3,ymm30
  4099a4:	62 12 65 28 b8 cd    	vfmadd231ps ymm9,ymm3,ymm29
  4099aa:	62 92 65 28 b8 c4    	vfmadd231ps ymm0,ymm3,ymm28
  4099b0:	62 92 65 28 b8 f3    	vfmadd231ps ymm6,ymm3,ymm27
  4099b6:	62 62 7d 28 18 50 04 	vbroadcastss ymm26,DWORD PTR [rax+0x10]
  4099bd:	62 42 7d 28 18 4a 04 	vbroadcastss ymm25,DWORD PTR [r10+0x10]
  4099c4:	c4 62 7d 18 51 10    	vbroadcastss ymm10,DWORD PTR [rcx+0x10]
  4099ca:	62 c2 7d 28 18 59 04 	vbroadcastss ymm19,DWORD PTR [r9+0x10]
  4099d1:	62 92 5d 28 b8 ca    	vfmadd231ps ymm1,ymm4,ymm26
  4099d7:	62 b2 5d 28 b8 f3    	vfmadd231ps ymm6,ymm4,ymm19
  4099dd:	62 12 5d 28 b8 c9    	vfmadd231ps ymm9,ymm4,ymm25
  4099e3:	c4 c2 5d b8 c2       	vfmadd231ps ymm0,ymm4,ymm10
  4099e8:	62 42 25 28 98 fc    	vfmadd132ps ymm31,ymm11,ymm12
  4099ee:	c4 62 7d 18 5f 40    	vbroadcastss ymm11,DWORD PTR [rdi+0x40]
  4099f4:	62 12 45 20 98 e0    	vfmadd132ps ymm12,ymm23,ymm24
  4099fa:	62 f2 7d 20 16 e3    	vpermps ymm4,ymm16,ymm3
  409a00:	62 62 7d 28 18 40 05 	vbroadcastss ymm24,DWORD PTR [rax+0x14]
  409a07:	c4 42 7d 18 71 14    	vbroadcastss ymm14,DWORD PTR [r9+0x14]
  409a0d:	62 c2 7d 28 18 7a 05 	vbroadcastss ymm23,DWORD PTR [r10+0x14]
  409a14:	62 e2 7d 28 18 71 05 	vbroadcastss ymm22,DWORD PTR [rcx+0x14]
  409a1b:	c5 fc 10 5f 40       	vmovups ymm3,YMMWORD PTR [rdi+0x40]
  409a20:	c4 c3 5d 0c e3 80    	vblendps ymm4,ymm4,ymm11,0x80
  409a26:	c5 7c 10 5f 60       	vmovups ymm11,YMMWORD PTR [rdi+0x60]
  409a2b:	62 92 5d 28 b8 c8    	vfmadd231ps ymm1,ymm4,ymm24
  409a31:	62 32 5d 28 b8 cf    	vfmadd231ps ymm9,ymm4,ymm23
  409a37:	62 b2 5d 28 b8 c6    	vfmadd231ps ymm0,ymm4,ymm22
  409a3d:	c4 c2 4d 98 e6       	vfmadd132ps ymm4,ymm6,ymm14
  409a42:	c5 fc 28 f3          	vmovaps ymm6,ymm3
  409a46:	62 d2 6d 20 7f f3    	vpermt2ps ymm6,ymm18,ymm11
  409a4c:	62 92 4d 28 b8 d6    	vfmadd231ps ymm2,ymm6,ymm30
  409a52:	62 12 4d 28 b8 c5    	vfmadd231ps ymm8,ymm6,ymm29
  409a58:	62 92 4d 28 b8 fc    	vfmadd231ps ymm7,ymm6,ymm28
  409a5e:	62 92 4d 28 b8 eb    	vfmadd231ps ymm5,ymm6,ymm27
  409a64:	62 d2 75 20 7f db    	vpermt2ps ymm3,ymm17,ymm11
  409a6a:	62 92 65 28 b8 d2    	vfmadd231ps ymm2,ymm3,ymm26
  409a70:	62 12 65 28 b8 c1    	vfmadd231ps ymm8,ymm3,ymm25
  409a76:	c4 c2 65 b8 fa       	vfmadd231ps ymm7,ymm3,ymm10
  409a7b:	62 b2 65 28 b8 eb    	vfmadd231ps ymm5,ymm3,ymm19
  409a81:	c4 62 7d 18 9f 80 00 	vbroadcastss ymm11,DWORD PTR [rdi+0x80]
  409a88:	00 00 
  409a8a:	62 f2 7d 20 16 de    	vpermps ymm3,ymm16,ymm6
  409a90:	c4 c3 65 0c db 80    	vblendps ymm3,ymm3,ymm11,0x80
  409a96:	c5 7c 10 9f 80 00 00 	vmovups ymm11,YMMWORD PTR [rdi+0x80]
  409a9d:	00 
  409a9e:	c5 fc 10 b7 a0 00 00 	vmovups ymm6,YMMWORD PTR [rdi+0xa0]
  409aa5:	00 
  409aa6:	62 92 65 28 b8 d0    	vfmadd231ps ymm2,ymm3,ymm24
  409aac:	62 32 65 28 b8 c7    	vfmadd231ps ymm8,ymm3,ymm23
  409ab2:	62 b2 65 28 b8 fe    	vfmadd231ps ymm7,ymm3,ymm22
  409ab8:	c4 c2 55 98 de       	vfmadd132ps ymm3,ymm5,ymm14
  409abd:	c5 7c 29 dd          	vmovaps ymm5,ymm11
  409ac1:	62 f2 6d 20 7f ee    	vpermt2ps ymm5,ymm18,ymm6
  409ac7:	62 62 05 20 98 e5    	vfmadd132ps ymm28,ymm31,ymm5
  409acd:	62 62 05 28 98 f5    	vfmadd132ps ymm30,ymm15,ymm5
  409ad3:	62 62 15 28 98 ed    	vfmadd132ps ymm29,ymm13,ymm5
  409ad9:	62 12 55 28 b8 e3    	vfmadd231ps ymm12,ymm5,ymm27
  409adf:	62 72 75 20 7f de    	vpermt2ps ymm11,ymm17,ymm6
  409ae5:	62 52 1d 20 98 d3    	vfmadd132ps ymm10,ymm28,ymm11
  409aeb:	62 42 0d 20 98 d3    	vfmadd132ps ymm26,ymm30,ymm11
  409af1:	62 42 15 20 98 cb    	vfmadd132ps ymm25,ymm29,ymm11
  409af7:	62 c2 1d 28 98 db    	vfmadd132ps ymm19,ymm12,ymm11
  409afd:	c4 e2 7d 18 b7 c0 00 	vbroadcastss ymm6,DWORD PTR [rdi+0xc0]
  409b04:	00 00 
  409b06:	62 72 7d 20 16 dd    	vpermps ymm11,ymm16,ymm5
  409b0c:	c4 63 25 0c de 80    	vblendps ymm11,ymm11,ymm6,0x80
  409b12:	c4 c1 7c 10 30       	vmovups ymm6,YMMWORD PTR [r8]
  409b17:	62 c2 2d 28 98 f3    	vfmadd132ps ymm22,ymm10,ymm11
  409b1d:	c4 41 7c 10 50 20    	vmovups ymm10,YMMWORD PTR [r8+0x20]
  409b23:	62 42 2d 20 98 c3    	vfmadd132ps ymm24,ymm26,ymm11
  409b29:	62 c2 35 20 98 fb    	vfmadd132ps ymm23,ymm25,ymm11
  409b2f:	c5 fc 28 ee          	vmovaps ymm5,ymm6
  409b33:	62 52 65 20 98 de    	vfmadd132ps ymm11,ymm19,ymm14
  409b39:	62 e2 7d 28 18 59 06 	vbroadcastss ymm19,DWORD PTR [rcx+0x18]
  409b40:	62 d2 6d 20 7f ea    	vpermt2ps ymm5,ymm18,ymm10
  409b46:	62 b2 55 28 b8 c3    	vfmadd231ps ymm0,ymm5,ymm19
  409b4c:	62 e2 7d 28 18 68 06 	vbroadcastss ymm21,DWORD PTR [rax+0x18]
  409b53:	62 c2 7d 28 18 62 06 	vbroadcastss ymm20,DWORD PTR [r10+0x18]
  409b5a:	62 42 7d 28 18 69 06 	vbroadcastss ymm29,DWORD PTR [r9+0x18]
  409b61:	c4 62 7d 18 79 1c    	vbroadcastss ymm15,DWORD PTR [rcx+0x1c]
  409b67:	62 b2 55 28 b8 cd    	vfmadd231ps ymm1,ymm5,ymm21
  409b6d:	62 32 55 28 b8 cc    	vfmadd231ps ymm9,ymm5,ymm20
  409b73:	62 92 55 28 b8 e5    	vfmadd231ps ymm4,ymm5,ymm29
  409b79:	62 d2 75 20 7f f2    	vpermt2ps ymm6,ymm17,ymm10
  409b7f:	c4 c2 4d b8 c7       	vfmadd231ps ymm0,ymm6,ymm15
  409b84:	c4 62 7d 18 60 1c    	vbroadcastss ymm12,DWORD PTR [rax+0x1c]
  409b8a:	c4 42 7d 18 72 1c    	vbroadcastss ymm14,DWORD PTR [r10+0x1c]
  409b90:	62 42 7d 28 18 71 07 	vbroadcastss ymm30,DWORD PTR [r9+0x1c]
  409b97:	c4 42 7d 18 50 40    	vbroadcastss ymm10,DWORD PTR [r8+0x40]
  409b9d:	62 62 7d 28 18 51 08 	vbroadcastss ymm26,DWORD PTR [rcx+0x20]
  409ba4:	c4 c2 4d b8 cc       	vfmadd231ps ymm1,ymm6,ymm12
  409ba9:	c4 42 4d b8 ce       	vfmadd231ps ymm9,ymm6,ymm14
  409bae:	62 92 5d 28 98 f6    	vfmadd132ps ymm6,ymm4,ymm30
  409bb4:	62 f2 7d 20 16 e5    	vpermps ymm4,ymm16,ymm5
  409bba:	c4 c3 5d 0c e2 80    	vblendps ymm4,ymm4,ymm10,0x80
  409bc0:	62 92 5d 28 b8 c2    	vfmadd231ps ymm0,ymm4,ymm26
  409bc6:	62 62 7d 28 18 60 08 	vbroadcastss ymm28,DWORD PTR [rax+0x20]
  409bcd:	62 42 7d 28 18 5a 08 	vbroadcastss ymm27,DWORD PTR [r10+0x20]
  409bd4:	62 42 7d 28 18 49 08 	vbroadcastss ymm25,DWORD PTR [r9+0x20]
  409bdb:	c4 c1 7c 10 68 40    	vmovups ymm5,YMMWORD PTR [r8+0x40]
  409be1:	62 92 5d 28 b8 cc    	vfmadd231ps ymm1,ymm4,ymm28
  409be7:	62 12 5d 28 b8 cb    	vfmadd231ps ymm9,ymm4,ymm27
  409bed:	62 92 4d 28 98 e1    	vfmadd132ps ymm4,ymm6,ymm25
  409bf3:	c4 c1 7c 10 70 60    	vmovups ymm6,YMMWORD PTR [r8+0x60]
  409bf9:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  409bfd:	c5 fc 28 c5          	vmovaps ymm0,ymm5
  409c01:	62 f2 6d 20 7f c6    	vpermt2ps ymm0,ymm18,ymm6
  409c07:	62 b2 7d 28 b8 d5    	vfmadd231ps ymm2,ymm0,ymm21
  409c0d:	62 32 7d 28 b8 c4    	vfmadd231ps ymm8,ymm0,ymm20
  409c13:	62 b2 7d 28 b8 fb    	vfmadd231ps ymm7,ymm0,ymm19
  409c19:	62 92 7d 28 b8 dd    	vfmadd231ps ymm3,ymm0,ymm29
  409c1f:	62 f2 75 20 7f ee    	vpermt2ps ymm5,ymm17,ymm6
  409c25:	c4 c2 55 b8 d4       	vfmadd231ps ymm2,ymm5,ymm12
  409c2a:	c4 42 55 b8 c6       	vfmadd231ps ymm8,ymm5,ymm14
  409c2f:	c4 c2 55 b8 ff       	vfmadd231ps ymm7,ymm5,ymm15
  409c34:	62 92 65 28 98 ee    	vfmadd132ps ymm5,ymm3,ymm30
  409c3a:	c4 c2 7d 18 b0 80 00 	vbroadcastss ymm6,DWORD PTR [r8+0x80]
  409c41:	00 00 
  409c43:	62 f2 7d 20 16 d8    	vpermps ymm3,ymm16,ymm0
  409c49:	c4 e3 65 0c de 80    	vblendps ymm3,ymm3,ymm6,0x80
  409c4f:	62 92 65 28 b8 d4    	vfmadd231ps ymm2,ymm3,ymm28
  409c55:	62 12 65 28 b8 c3    	vfmadd231ps ymm8,ymm3,ymm27
  409c5b:	62 92 65 28 b8 fa    	vfmadd231ps ymm7,ymm3,ymm26
  409c61:	62 92 55 28 98 d9    	vfmadd132ps ymm3,ymm5,ymm25
  409c67:	c4 c1 7c 10 a8 80 00 	vmovups ymm5,YMMWORD PTR [r8+0x80]
  409c6e:	00 00 
  409c70:	c4 c1 7c 10 b0 a0 00 	vmovups ymm6,YMMWORD PTR [r8+0xa0]
  409c77:	00 00 
  409c79:	c5 fc 28 c5          	vmovaps ymm0,ymm5
  409c7d:	62 f2 6d 20 7f c6    	vpermt2ps ymm0,ymm18,ymm6
  409c83:	62 e2 3d 20 98 e8    	vfmadd132ps ymm21,ymm24,ymm0
  409c89:	62 e2 45 20 98 e0    	vfmadd132ps ymm20,ymm23,ymm0
  409c8f:	62 e2 4d 20 98 d8    	vfmadd132ps ymm19,ymm22,ymm0
  409c95:	62 12 7d 28 b8 dd    	vfmadd231ps ymm11,ymm0,ymm29
  409c9b:	62 f2 75 20 7f ee    	vpermt2ps ymm5,ymm17,ymm6
  409ca1:	62 72 55 20 98 e5    	vfmadd132ps ymm12,ymm21,ymm5
  409ca7:	62 72 5d 20 98 f5    	vfmadd132ps ymm14,ymm20,ymm5
  409cad:	62 72 65 20 98 fd    	vfmadd132ps ymm15,ymm19,ymm5
  409cb3:	62 62 25 28 98 f5    	vfmadd132ps ymm30,ymm11,ymm5
  409cb9:	c4 c2 7d 18 a8 c0 00 	vbroadcastss ymm5,DWORD PTR [r8+0xc0]
  409cc0:	00 00 
  409cc2:	62 f2 7d 20 16 c0    	vpermps ymm0,ymm16,ymm0
  409cc8:	c4 e3 7d 0c c5 80    	vblendps ymm0,ymm0,ymm5,0x80
  409cce:	62 62 1d 28 98 e0    	vfmadd132ps ymm28,ymm12,ymm0
  409cd4:	48 83 c0 24          	add    rax,0x24
  409cd8:	62 62 0d 28 98 d8    	vfmadd132ps ymm27,ymm14,ymm0
  409cde:	62 62 05 28 98 d0    	vfmadd132ps ymm26,ymm15,ymm0
  409ce4:	49 01 d3             	add    r11,rdx
  409ce7:	62 11 7c 28 28 ec    	vmovaps ymm13,ymm28
  409ced:	62 92 0d 20 98 c1    	vfmadd132ps ymm0,ymm30,ymm25
  409cf3:	49 83 c2 24          	add    r10,0x24
  409cf7:	48 83 c1 24          	add    rcx,0x24
  409cfb:	49 83 c1 24          	add    r9,0x24
  409cff:	48 01 d7             	add    rdi,rdx
  409d02:	49 01 d0             	add    r8,rdx
  409d05:	48 39 c6             	cmp    rsi,rax
  409d08:	0f 85 a2 fa ff ff    	jne    4097b0 <vlreuse_o4_v3+0x110>
  409d0e:	c5 fc 11 0b          	vmovups YMMWORD PTR [rbx],ymm1
  409d12:	c5 fc 11 53 20       	vmovups YMMWORD PTR [rbx+0x20],ymm2
  409d17:	c5 7c 11 6b 40       	vmovups YMMWORD PTR [rbx+0x40],ymm13
  409d1c:	c5 7c 11 4b 60       	vmovups YMMWORD PTR [rbx+0x60],ymm9
  409d21:	c5 7c 11 83 80 00 00 	vmovups YMMWORD PTR [rbx+0x80],ymm8
  409d28:	00 
  409d29:	62 61 7c 28 11 5b 05 	vmovups YMMWORD PTR [rbx+0xa0],ymm27
  409d30:	c5 7c 11 93 c0 00 00 	vmovups YMMWORD PTR [rbx+0xc0],ymm10
  409d37:	00 
  409d38:	c5 fc 11 bb e0 00 00 	vmovups YMMWORD PTR [rbx+0xe0],ymm7
  409d3f:	00 
  409d40:	62 61 7c 28 11 53 08 	vmovups YMMWORD PTR [rbx+0x100],ymm26
  409d47:	c5 fc 11 a3 20 01 00 	vmovups YMMWORD PTR [rbx+0x120],ymm4
  409d4e:	00 
  409d4f:	c5 fc 11 9b 40 01 00 	vmovups YMMWORD PTR [rbx+0x140],ymm3
  409d56:	00 
  409d57:	c5 fc 11 83 60 01 00 	vmovups YMMWORD PTR [rbx+0x160],ymm0
  409d5e:	00 
  409d5f:	48 81 c3 80 01 00 00 	add    rbx,0x180
  409d66:	4d 01 f4             	add    r12,r14
  409d69:	4d 01 f5             	add    r13,r14
  409d6c:	4c 01 f6             	add    rsi,r14
  409d6f:	48 39 5c 24 f8       	cmp    QWORD PTR [rsp-0x8],rbx
  409d74:	0f 85 d6 f9 ff ff    	jne    409750 <vlreuse_o4_v3+0xb0>
  409d7a:	c5 f8 77             	vzeroupper 
  409d7d:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  409d81:	5b                   	pop    rbx
  409d82:	41 5c                	pop    r12
  409d84:	41 5d                	pop    r13
  409d86:	41 5e                	pop    r14
  409d88:	41 5f                	pop    r15
  409d8a:	5d                   	pop    rbp
  409d8b:	c3                   	ret    
  409d8c:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  409d90:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  409d94:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  409d98:	62 61 7c 28 28 d0    	vmovaps ymm26,ymm0
  409d9e:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  409da2:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  409da6:	62 61 7c 28 28 d8    	vmovaps ymm27,ymm0
  409dac:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  409db0:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  409db4:	c5 7c 28 e8          	vmovaps ymm13,ymm0
  409db8:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  409dbc:	c5 fc 28 c8          	vmovaps ymm1,ymm0
  409dc0:	e9 49 ff ff ff       	jmp    409d0e <vlreuse_o4_v3+0x66e>
  409dc5:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  409dcc:	00 00 00 00 

0000000000409dd0 <vlperm_o8_v3>:
  409dd0:	55                   	push   rbp
  409dd1:	48 89 e5             	mov    rbp,rsp
  409dd4:	41 57                	push   r15
  409dd6:	41 56                	push   r14
  409dd8:	41 55                	push   r13
  409dda:	41 54                	push   r12
  409ddc:	53                   	push   rbx
  409ddd:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  409de1:	48 83 ec 08          	sub    rsp,0x8
  409de5:	48 89 7c 24 90       	mov    QWORD PTR [rsp-0x70],rdi
  409dea:	89 4c 24 b4          	mov    DWORD PTR [rsp-0x4c],ecx
  409dee:	44 8b 7d 10          	mov    r15d,DWORD PTR [rbp+0x10]
  409df2:	45 85 c0             	test   r8d,r8d
  409df5:	0f 8e d1 0b 00 00    	jle    40a9cc <vlperm_o8_v3+0xbfc>
  409dfb:	89 cb                	mov    ebx,ecx
  409dfd:	48 63 c3             	movsxd rax,ebx
  409e00:	49 89 d5             	mov    r13,rdx
  409e03:	48 8d 14 c0          	lea    rdx,[rax+rax*8]
  409e07:	49 89 d6             	mov    r14,rdx
  409e0a:	49 c1 e6 05          	shl    r14,0x5
  409e0e:	48 6b c0 6c          	imul   rax,rax,0x6c
  409e12:	4c 89 74 24 a8       	mov    QWORD PTR [rsp-0x58],r14
  409e17:	49 89 f6             	mov    r14,rsi
  409e1a:	48 89 74 24 d0       	mov    QWORD PTR [rsp-0x30],rsi
  409e1f:	8d 73 ff             	lea    esi,[rbx-0x1]
  409e22:	4c 89 f3             	mov    rbx,r14
  409e25:	48 01 c3             	add    rbx,rax
  409e28:	48 01 d8             	add    rax,rbx
  409e2b:	48 89 44 24 e0       	mov    QWORD PTR [rsp-0x20],rax
  409e30:	41 8d 40 ff          	lea    eax,[r8-0x1]
  409e34:	c1 e8 03             	shr    eax,0x3
  409e37:	48 8d 04 40          	lea    rax,[rax+rax*2]
  409e3b:	48 c1 e0 08          	shl    rax,0x8
  409e3f:	49 63 cf             	movsxd rcx,r15d
  409e42:	49 8d 84 05 00 03 00 	lea    rax,[r13+rax*1+0x300]
  409e49:	00 
  409e4a:	48 8d 34 f6          	lea    rsi,[rsi+rsi*8]
  409e4e:	49 8d 74 b6 24       	lea    rsi,[r14+rsi*4+0x24]
  409e53:	48 89 5c 24 d8       	mov    QWORD PTR [rsp-0x28],rbx
  409e58:	48 89 44 24 b8       	mov    QWORD PTR [rsp-0x48],rax
  409e5d:	48 8d 1c 95 00 00 00 	lea    rbx,[rdx*4+0x0]
  409e64:	00 
  409e65:	48 8d 04 8d 00 00 00 	lea    rax,[rcx*4+0x0]
  409e6c:	00 
  409e6d:	4d 63 f1             	movsxd r14,r9d
  409e70:	4c 0f af f0          	imul   r14,rax
  409e74:	48 89 5c 24 88       	mov    QWORD PTR [rsp-0x78],rbx
  409e79:	48 01 f8             	add    rax,rdi
  409e7c:	48 8d 1c cf          	lea    rbx,[rdi+rcx*8]
  409e80:	48 89 74 24 c8       	mov    QWORD PTR [rsp-0x38],rsi
  409e85:	48 89 5c 24 98       	mov    QWORD PTR [rsp-0x68],rbx
  409e8a:	48 89 44 24 a0       	mov    QWORD PTR [rsp-0x60],rax
  409e8f:	62 f1 fd 28 6f 05 87 	vmovdqa64 ymm0,YMMWORD PTR [rip+0x7d87]        # 411c20 <variants+0x500>
  409e96:	7d 00 00 
  409e99:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  409ea0:	8b 44 24 b4          	mov    eax,DWORD PTR [rsp-0x4c]
  409ea4:	85 c0                	test   eax,eax
  409ea6:	0f 8e 2f 0b 00 00    	jle    40a9db <vlperm_o8_v3+0xc0b>
  409eac:	48 8b 44 24 88       	mov    rax,QWORD PTR [rsp-0x78]
  409eb1:	48 8b 74 24 d0       	mov    rsi,QWORD PTR [rsp-0x30]
  409eb6:	4c 8b 4c 24 d8       	mov    r9,QWORD PTR [rsp-0x28]
  409ebb:	49 89 c0             	mov    r8,rax
  409ebe:	48 89 c7             	mov    rdi,rax
  409ec1:	4c 8b 54 24 e0       	mov    r10,QWORD PTR [rsp-0x20]
  409ec6:	49 01 f0             	add    r8,rsi
  409ec9:	4c 01 cf             	add    rdi,r9
  409ecc:	c5 f0 57 c9          	vxorps xmm1,xmm1,xmm1
  409ed0:	4d 8d 24 00          	lea    r12,[r8+rax*1]
  409ed4:	48 8d 1c 07          	lea    rbx,[rdi+rax*1]
  409ed8:	4c 01 d0             	add    rax,r10
  409edb:	49 89 c3             	mov    r11,rax
  409ede:	4c 89 6c 24 c0       	mov    QWORD PTR [rsp-0x40],r13
  409ee3:	48 8b 4c 24 90       	mov    rcx,QWORD PTR [rsp-0x70]
  409ee8:	48 8b 54 24 a0       	mov    rdx,QWORD PTR [rsp-0x60]
  409eed:	48 8b 44 24 98       	mov    rax,QWORD PTR [rsp-0x68]
  409ef2:	c5 fc 28 d1          	vmovaps ymm2,ymm1
  409ef6:	c5 fc 28 d9          	vmovaps ymm3,ymm1
  409efa:	62 61 7c 28 28 c9    	vmovaps ymm25,ymm1
  409f00:	62 e1 7c 28 28 e1    	vmovaps ymm20,ymm1
  409f06:	c5 fc 28 f9          	vmovaps ymm7,ymm1
  409f0a:	62 61 7c 28 28 d9    	vmovaps ymm27,ymm1
  409f10:	62 e1 7c 28 28 d1    	vmovaps ymm18,ymm1
  409f16:	62 e1 7c 28 28 c9    	vmovaps ymm17,ymm1
  409f1c:	62 61 7c 28 28 d1    	vmovaps ymm26,ymm1
  409f22:	62 e1 7c 28 28 c1    	vmovaps ymm16,ymm1
  409f28:	c5 7c 28 f9          	vmovaps ymm15,ymm1
  409f2c:	62 61 7c 28 28 c1    	vmovaps ymm24,ymm1
  409f32:	c5 7c 28 f1          	vmovaps ymm14,ymm1
  409f36:	c5 7c 28 e9          	vmovaps ymm13,ymm1
  409f3a:	62 e1 7c 28 28 f9    	vmovaps ymm23,ymm1
  409f40:	c5 7c 28 e1          	vmovaps ymm12,ymm1
  409f44:	c5 7c 28 d9          	vmovaps ymm11,ymm1
  409f48:	62 e1 7c 28 28 f1    	vmovaps ymm22,ymm1
  409f4e:	c5 7c 28 d1          	vmovaps ymm10,ymm1
  409f52:	c5 7c 28 c9          	vmovaps ymm9,ymm1
  409f56:	62 e1 7c 28 28 e9    	vmovaps ymm21,ymm1
  409f5c:	c5 fc 28 e9          	vmovaps ymm5,ymm1
  409f60:	c5 fc 28 e1          	vmovaps ymm4,ymm1
  409f64:	4c 8b 6c 24 c8       	mov    r13,QWORD PTR [rsp-0x38]
  409f69:	e9 da 06 00 00       	jmp    40a648 <vlperm_o8_v3+0x878>
  409f6e:	66 90                	xchg   ax,ax
  409f70:	62 61 7c 28 10 b1 a8 	vmovups ymm30,YMMWORD PTR [rcx+0xa8]
  409f77:	00 00 00 
  409f7a:	62 e2 7d 28 18 5e 02 	vbroadcastss ymm19,DWORD PTR [rsi+0x8]
  409f81:	62 02 7d 28 7f fe    	vpermt2ps ymm31,ymm0,ymm30
  409f87:	62 b2 6d 28 b8 f3    	vfmadd231ps ymm6,ymm2,ymm19
  409f8d:	62 b2 75 28 b8 eb    	vfmadd231ps ymm5,ymm1,ymm19
  409f93:	62 a2 05 20 b8 eb    	vfmadd231ps ymm21,ymm31,ymm19
  409f99:	62 c2 7d 28 18 58 02 	vbroadcastss ymm19,DWORD PTR [r8+0x8]
  409fa0:	62 42 7d 28 18 73 02 	vbroadcastss ymm30,DWORD PTR [r11+0x8]
  409fa7:	62 32 6d 28 b8 cb    	vfmadd231ps ymm9,ymm2,ymm19
  409fad:	62 32 75 28 b8 d3    	vfmadd231ps ymm10,ymm1,ymm19
  409fb3:	62 a2 05 20 b8 f3    	vfmadd231ps ymm22,ymm31,ymm19
  409fb9:	62 c2 7d 28 18 5c 24 	vbroadcastss ymm19,DWORD PTR [r12+0x8]
  409fc0:	02 
  409fc1:	62 12 75 28 b8 c6    	vfmadd231ps ymm8,ymm1,ymm30
  409fc7:	62 32 6d 28 b8 db    	vfmadd231ps ymm11,ymm2,ymm19
  409fcd:	62 32 75 28 b8 e3    	vfmadd231ps ymm12,ymm1,ymm19
  409fd3:	62 a2 05 20 b8 fb    	vfmadd231ps ymm23,ymm31,ymm19
  409fd9:	62 c2 7d 28 18 59 02 	vbroadcastss ymm19,DWORD PTR [r9+0x8]
  409fe0:	62 61 7c 28 28 ea    	vmovaps ymm29,ymm2
  409fe6:	62 32 6d 28 b8 eb    	vfmadd231ps ymm13,ymm2,ymm19
  409fec:	62 32 75 28 b8 f3    	vfmadd231ps ymm14,ymm1,ymm19
  409ff2:	62 22 05 20 b8 c3    	vfmadd231ps ymm24,ymm31,ymm19
  409ff8:	62 e2 7d 28 18 5f 02 	vbroadcastss ymm19,DWORD PTR [rdi+0x8]
  409fff:	c5 fc 10 9a 80 00 00 	vmovups ymm3,YMMWORD PTR [rdx+0x80]
  40a006:	00 
  40a007:	62 32 6d 28 b8 fb    	vfmadd231ps ymm15,ymm2,ymm19
  40a00d:	62 a2 75 28 b8 c3    	vfmadd231ps ymm16,ymm1,ymm19
  40a013:	62 22 05 20 b8 d3    	vfmadd231ps ymm26,ymm31,ymm19
  40a019:	62 e2 7d 28 18 5b 02 	vbroadcastss ymm19,DWORD PTR [rbx+0x8]
  40a020:	62 f2 7d 28 7f 5a 05 	vpermt2ps ymm3,ymm0,YMMWORD PTR [rdx+0xa0]
  40a027:	62 a2 6d 28 b8 cb    	vfmadd231ps ymm17,ymm2,ymm19
  40a02d:	62 a2 75 28 b8 d3    	vfmadd231ps ymm18,ymm1,ymm19
  40a033:	62 22 05 20 b8 db    	vfmadd231ps ymm27,ymm31,ymm19
  40a039:	62 c2 7d 28 18 5a 02 	vbroadcastss ymm19,DWORD PTR [r10+0x8]
  40a040:	62 62 0d 20 a8 ac 24 	vfmadd213ps ymm29,ymm30,YMMWORD PTR [rsp-0x18]
  40a047:	e8 ff ff ff 
  40a04b:	62 b2 6d 28 b8 fb    	vfmadd231ps ymm7,ymm2,ymm19
  40a051:	62 b2 75 28 b8 e3    	vfmadd231ps ymm4,ymm1,ymm19
  40a057:	c5 fc 10 12          	vmovups ymm2,YMMWORD PTR [rdx]
  40a05b:	c5 fc 10 4a 40       	vmovups ymm1,YMMWORD PTR [rdx+0x40]
  40a060:	62 22 05 20 b8 cb    	vfmadd231ps ymm25,ymm31,ymm19
  40a066:	62 e2 7d 28 18 5e 03 	vbroadcastss ymm19,DWORD PTR [rsi+0xc]
  40a06d:	62 f2 7d 28 7f 52 01 	vpermt2ps ymm2,ymm0,YMMWORD PTR [rdx+0x20]
  40a074:	62 f2 7d 28 7f 4a 03 	vpermt2ps ymm1,ymm0,YMMWORD PTR [rdx+0x60]
  40a07b:	62 b2 6d 28 b8 f3    	vfmadd231ps ymm6,ymm2,ymm19
  40a081:	62 b2 75 28 b8 eb    	vfmadd231ps ymm5,ymm1,ymm19
  40a087:	62 a2 65 28 b8 eb    	vfmadd231ps ymm21,ymm3,ymm19
  40a08d:	62 c2 7d 28 18 58 03 	vbroadcastss ymm19,DWORD PTR [r8+0xc]
  40a094:	62 02 1d 20 98 f7    	vfmadd132ps ymm30,ymm28,ymm31
  40a09a:	62 32 6d 28 b8 cb    	vfmadd231ps ymm9,ymm2,ymm19
  40a0a0:	62 32 75 28 b8 d3    	vfmadd231ps ymm10,ymm1,ymm19
  40a0a6:	62 a2 65 28 b8 f3    	vfmadd231ps ymm22,ymm3,ymm19
  40a0ac:	62 c2 7d 28 18 5c 24 	vbroadcastss ymm19,DWORD PTR [r12+0xc]
  40a0b3:	03 
  40a0b4:	62 42 7d 28 18 7b 03 	vbroadcastss ymm31,DWORD PTR [r11+0xc]
  40a0bb:	62 32 6d 28 b8 db    	vfmadd231ps ymm11,ymm2,ymm19
  40a0c1:	62 32 75 28 b8 e3    	vfmadd231ps ymm12,ymm1,ymm19
  40a0c7:	62 a2 65 28 b8 fb    	vfmadd231ps ymm23,ymm3,ymm19
  40a0cd:	62 c2 7d 28 18 59 03 	vbroadcastss ymm19,DWORD PTR [r9+0xc]
  40a0d4:	62 02 6d 28 b8 ef    	vfmadd231ps ymm29,ymm2,ymm31
  40a0da:	62 32 6d 28 b8 eb    	vfmadd231ps ymm13,ymm2,ymm19
  40a0e0:	62 32 75 28 b8 f3    	vfmadd231ps ymm14,ymm1,ymm19
  40a0e6:	62 22 65 28 b8 c3    	vfmadd231ps ymm24,ymm3,ymm19
  40a0ec:	62 e2 7d 28 18 5f 03 	vbroadcastss ymm19,DWORD PTR [rdi+0xc]
  40a0f3:	62 12 75 28 b8 c7    	vfmadd231ps ymm8,ymm1,ymm31
  40a0f9:	62 32 6d 28 b8 fb    	vfmadd231ps ymm15,ymm2,ymm19
  40a0ff:	62 a2 75 28 b8 c3    	vfmadd231ps ymm16,ymm1,ymm19
  40a105:	62 22 65 28 b8 d3    	vfmadd231ps ymm26,ymm3,ymm19
  40a10b:	62 e2 7d 28 18 5b 03 	vbroadcastss ymm19,DWORD PTR [rbx+0xc]
  40a112:	62 62 0d 20 98 fb    	vfmadd132ps ymm31,ymm30,ymm3
  40a118:	62 a2 6d 28 b8 cb    	vfmadd231ps ymm17,ymm2,ymm19
  40a11e:	62 a2 75 28 b8 d3    	vfmadd231ps ymm18,ymm1,ymm19
  40a124:	62 22 65 28 b8 db    	vfmadd231ps ymm27,ymm3,ymm19
  40a12a:	62 c2 7d 28 18 5a 03 	vbroadcastss ymm19,DWORD PTR [r10+0xc]
  40a131:	62 b2 6d 28 b8 fb    	vfmadd231ps ymm7,ymm2,ymm19
  40a137:	62 b2 75 28 b8 e3    	vfmadd231ps ymm4,ymm1,ymm19
  40a13d:	62 22 65 28 b8 cb    	vfmadd231ps ymm25,ymm3,ymm19
  40a143:	c5 fc 10 52 04       	vmovups ymm2,YMMWORD PTR [rdx+0x4]
  40a148:	c5 fc 10 4a 44       	vmovups ymm1,YMMWORD PTR [rdx+0x44]
  40a14d:	c5 fc 10 9a 84 00 00 	vmovups ymm3,YMMWORD PTR [rdx+0x84]
  40a154:	00 
  40a155:	62 e2 7d 28 18 5e 04 	vbroadcastss ymm19,DWORD PTR [rsi+0x10]
  40a15c:	62 f2 7d 28 7f 92 24 	vpermt2ps ymm2,ymm0,YMMWORD PTR [rdx+0x24]
  40a163:	00 00 00 
  40a166:	62 f2 7d 28 7f 8a 64 	vpermt2ps ymm1,ymm0,YMMWORD PTR [rdx+0x64]
  40a16d:	00 00 00 
  40a170:	62 f2 7d 28 7f 9a a4 	vpermt2ps ymm3,ymm0,YMMWORD PTR [rdx+0xa4]
  40a177:	00 00 00 
  40a17a:	62 b2 6d 28 b8 f3    	vfmadd231ps ymm6,ymm2,ymm19
  40a180:	62 b2 75 28 b8 eb    	vfmadd231ps ymm5,ymm1,ymm19
  40a186:	62 a2 65 28 b8 eb    	vfmadd231ps ymm21,ymm3,ymm19
  40a18c:	62 c2 7d 28 18 58 04 	vbroadcastss ymm19,DWORD PTR [r8+0x10]
  40a193:	62 32 6d 28 b8 cb    	vfmadd231ps ymm9,ymm2,ymm19
  40a199:	62 32 75 28 b8 d3    	vfmadd231ps ymm10,ymm1,ymm19
  40a19f:	62 a2 65 28 b8 f3    	vfmadd231ps ymm22,ymm3,ymm19
  40a1a5:	62 c2 7d 28 18 5c 24 	vbroadcastss ymm19,DWORD PTR [r12+0x10]
  40a1ac:	04 
  40a1ad:	62 32 6d 28 b8 db    	vfmadd231ps ymm11,ymm2,ymm19
  40a1b3:	62 32 75 28 b8 e3    	vfmadd231ps ymm12,ymm1,ymm19
  40a1b9:	62 a2 65 28 b8 fb    	vfmadd231ps ymm23,ymm3,ymm19
  40a1bf:	62 c2 7d 28 18 59 04 	vbroadcastss ymm19,DWORD PTR [r9+0x10]
  40a1c6:	62 42 7d 28 18 73 04 	vbroadcastss ymm30,DWORD PTR [r11+0x10]
  40a1cd:	62 32 6d 28 b8 eb    	vfmadd231ps ymm13,ymm2,ymm19
  40a1d3:	62 32 75 28 b8 f3    	vfmadd231ps ymm14,ymm1,ymm19
  40a1d9:	62 22 65 28 b8 c3    	vfmadd231ps ymm24,ymm3,ymm19
  40a1df:	62 e2 7d 28 18 5f 04 	vbroadcastss ymm19,DWORD PTR [rdi+0x10]
  40a1e6:	62 02 6d 28 b8 ee    	vfmadd231ps ymm29,ymm2,ymm30
  40a1ec:	62 32 6d 28 b8 fb    	vfmadd231ps ymm15,ymm2,ymm19
  40a1f2:	62 a2 75 28 b8 c3    	vfmadd231ps ymm16,ymm1,ymm19
  40a1f8:	62 22 65 28 b8 d3    	vfmadd231ps ymm26,ymm3,ymm19
  40a1fe:	62 e2 7d 28 18 5b 04 	vbroadcastss ymm19,DWORD PTR [rbx+0x10]
  40a205:	62 12 75 28 b8 c6    	vfmadd231ps ymm8,ymm1,ymm30
  40a20b:	62 a2 6d 28 b8 cb    	vfmadd231ps ymm17,ymm2,ymm19
  40a211:	62 a2 75 28 b8 d3    	vfmadd231ps ymm18,ymm1,ymm19
  40a217:	62 22 65 28 b8 db    	vfmadd231ps ymm27,ymm3,ymm19
  40a21d:	62 c2 7d 28 18 5a 04 	vbroadcastss ymm19,DWORD PTR [r10+0x10]
  40a224:	62 62 05 20 98 f3    	vfmadd132ps ymm30,ymm31,ymm3
  40a22a:	62 b2 6d 28 b8 fb    	vfmadd231ps ymm7,ymm2,ymm19
  40a230:	62 b2 75 28 b8 e3    	vfmadd231ps ymm4,ymm1,ymm19
  40a236:	c5 fc 10 52 08       	vmovups ymm2,YMMWORD PTR [rdx+0x8]
  40a23b:	c5 fc 10 4a 48       	vmovups ymm1,YMMWORD PTR [rdx+0x48]
  40a240:	62 22 65 28 b8 cb    	vfmadd231ps ymm25,ymm3,ymm19
  40a246:	62 f2 7d 28 7f 92 28 	vpermt2ps ymm2,ymm0,YMMWORD PTR [rdx+0x28]
  40a24d:	00 00 00 
  40a250:	62 f2 7d 28 7f 8a 68 	vpermt2ps ymm1,ymm0,YMMWORD PTR [rdx+0x68]
  40a257:	00 00 00 
  40a25a:	62 61 7c 28 10 ba 88 	vmovups ymm31,YMMWORD PTR [rdx+0x88]
  40a261:	00 00 00 
  40a264:	41 83 ff 31          	cmp    r15d,0x31
  40a268:	0f 84 52 06 00 00    	je     40a8c0 <vlperm_o8_v3+0xaf0>
  40a26e:	62 e1 7c 28 10 9a a8 	vmovups ymm19,YMMWORD PTR [rdx+0xa8]
  40a275:	00 00 00 
  40a278:	62 e2 7d 28 18 66 05 	vbroadcastss ymm20,DWORD PTR [rsi+0x14]
  40a27f:	62 22 7d 28 7f fb    	vpermt2ps ymm31,ymm0,ymm19
  40a285:	62 b2 75 28 b8 ec    	vfmadd231ps ymm5,ymm1,ymm20
  40a28b:	62 91 7c 28 28 df    	vmovaps ymm3,ymm31
  40a291:	62 b2 6d 28 b8 f4    	vfmadd231ps ymm6,ymm2,ymm20
  40a297:	62 a2 05 20 b8 ec    	vfmadd231ps ymm21,ymm31,ymm20
  40a29d:	62 e1 7c 28 28 e4    	vmovaps ymm20,ymm4
  40a2a3:	62 e1 7c 28 28 dd    	vmovaps ymm19,ymm5
  40a2a9:	c4 c2 7d 18 68 14    	vbroadcastss ymm5,DWORD PTR [r8+0x14]
  40a2af:	c5 fc 10 60 40       	vmovups ymm4,YMMWORD PTR [rax+0x40]
  40a2b4:	c4 62 6d b8 cd       	vfmadd231ps ymm9,ymm2,ymm5
  40a2b9:	c4 62 75 b8 d5       	vfmadd231ps ymm10,ymm1,ymm5
  40a2be:	62 e2 05 20 b8 f5    	vfmadd231ps ymm22,ymm31,ymm5
  40a2c4:	c4 c2 7d 18 6c 24 14 	vbroadcastss ymm5,DWORD PTR [r12+0x14]
  40a2cb:	62 f2 7d 28 7f 60 03 	vpermt2ps ymm4,ymm0,YMMWORD PTR [rax+0x60]
  40a2d2:	c4 62 6d b8 dd       	vfmadd231ps ymm11,ymm2,ymm5
  40a2d7:	c4 62 75 b8 e5       	vfmadd231ps ymm12,ymm1,ymm5
  40a2dc:	62 e2 05 20 b8 fd    	vfmadd231ps ymm23,ymm31,ymm5
  40a2e2:	c4 c2 7d 18 69 14    	vbroadcastss ymm5,DWORD PTR [r9+0x14]
  40a2e8:	c4 62 6d b8 ed       	vfmadd231ps ymm13,ymm2,ymm5
  40a2ed:	c4 62 75 b8 f5       	vfmadd231ps ymm14,ymm1,ymm5
  40a2f2:	62 62 05 20 b8 c5    	vfmadd231ps ymm24,ymm31,ymm5
  40a2f8:	c4 e2 7d 18 6f 14    	vbroadcastss ymm5,DWORD PTR [rdi+0x14]
  40a2fe:	c4 62 6d b8 fd       	vfmadd231ps ymm15,ymm2,ymm5
  40a303:	62 e2 75 28 b8 c5    	vfmadd231ps ymm16,ymm1,ymm5
  40a309:	62 62 05 20 b8 d5    	vfmadd231ps ymm26,ymm31,ymm5
  40a30f:	c4 e2 7d 18 6b 14    	vbroadcastss ymm5,DWORD PTR [rbx+0x14]
  40a315:	62 e2 6d 28 b8 cd    	vfmadd231ps ymm17,ymm2,ymm5
  40a31b:	62 e2 75 28 b8 d5    	vfmadd231ps ymm18,ymm1,ymm5
  40a321:	62 62 05 20 b8 dd    	vfmadd231ps ymm27,ymm31,ymm5
  40a327:	c4 c2 7d 18 6a 14    	vbroadcastss ymm5,DWORD PTR [r10+0x14]
  40a32d:	62 62 05 20 b8 cd    	vfmadd231ps ymm25,ymm31,ymm5
  40a333:	62 42 7d 28 18 7b 05 	vbroadcastss ymm31,DWORD PTR [r11+0x14]
  40a33a:	c4 e2 6d b8 fd       	vfmadd231ps ymm7,ymm2,ymm5
  40a33f:	62 e2 75 28 b8 e5    	vfmadd231ps ymm20,ymm1,ymm5
  40a345:	62 02 65 28 b8 f7    	vfmadd231ps ymm30,ymm3,ymm31
  40a34b:	c5 fc 10 28          	vmovups ymm5,YMMWORD PTR [rax]
  40a34f:	c5 fc 10 98 80 00 00 	vmovups ymm3,YMMWORD PTR [rax+0x80]
  40a356:	00 
  40a357:	62 12 75 28 b8 c7    	vfmadd231ps ymm8,ymm1,ymm31
  40a35d:	c4 e2 7d 18 4e 18    	vbroadcastss ymm1,DWORD PTR [rsi+0x18]
  40a363:	62 f2 7d 28 7f 58 05 	vpermt2ps ymm3,ymm0,YMMWORD PTR [rax+0xa0]
  40a36a:	62 f2 7d 28 7f 68 01 	vpermt2ps ymm5,ymm0,YMMWORD PTR [rax+0x20]
  40a371:	62 e2 5d 28 b8 d9    	vfmadd231ps ymm19,ymm4,ymm1
  40a377:	62 e2 65 28 b8 e9    	vfmadd231ps ymm21,ymm3,ymm1
  40a37d:	c4 e2 55 b8 f1       	vfmadd231ps ymm6,ymm5,ymm1
  40a382:	c4 c2 7d 18 48 18    	vbroadcastss ymm1,DWORD PTR [r8+0x18]
  40a388:	62 92 15 20 98 d7    	vfmadd132ps ymm2,ymm29,ymm31
  40a38e:	c4 62 5d b8 d1       	vfmadd231ps ymm10,ymm4,ymm1
  40a393:	62 e2 65 28 b8 f1    	vfmadd231ps ymm22,ymm3,ymm1
  40a399:	c4 62 55 b8 c9       	vfmadd231ps ymm9,ymm5,ymm1
  40a39e:	c4 c2 7d 18 4c 24 18 	vbroadcastss ymm1,DWORD PTR [r12+0x18]
  40a3a5:	62 61 7c 28 28 ed    	vmovaps ymm29,ymm5
  40a3ab:	c4 62 5d b8 e1       	vfmadd231ps ymm12,ymm4,ymm1
  40a3b0:	62 e2 65 28 b8 f9    	vfmadd231ps ymm23,ymm3,ymm1
  40a3b6:	c4 62 55 b8 d9       	vfmadd231ps ymm11,ymm5,ymm1
  40a3bb:	c4 c2 7d 18 49 18    	vbroadcastss ymm1,DWORD PTR [r9+0x18]
  40a3c1:	c4 62 5d b8 f1       	vfmadd231ps ymm14,ymm4,ymm1
  40a3c6:	62 62 65 28 b8 c1    	vfmadd231ps ymm24,ymm3,ymm1
  40a3cc:	c4 62 55 b8 e9       	vfmadd231ps ymm13,ymm5,ymm1
  40a3d1:	c4 e2 7d 18 4f 18    	vbroadcastss ymm1,DWORD PTR [rdi+0x18]
  40a3d7:	62 e2 5d 28 b8 c1    	vfmadd231ps ymm16,ymm4,ymm1
  40a3dd:	62 62 65 28 b8 d1    	vfmadd231ps ymm26,ymm3,ymm1
  40a3e3:	c4 62 55 b8 f9       	vfmadd231ps ymm15,ymm5,ymm1
  40a3e8:	c4 e2 7d 18 4b 18    	vbroadcastss ymm1,DWORD PTR [rbx+0x18]
  40a3ee:	62 e2 5d 28 b8 d1    	vfmadd231ps ymm18,ymm4,ymm1
  40a3f4:	62 62 65 28 b8 d9    	vfmadd231ps ymm27,ymm3,ymm1
  40a3fa:	62 e2 55 28 b8 c9    	vfmadd231ps ymm17,ymm5,ymm1
  40a400:	c4 c2 7d 18 4a 18    	vbroadcastss ymm1,DWORD PTR [r10+0x18]
  40a406:	62 e2 5d 28 b8 e1    	vfmadd231ps ymm20,ymm4,ymm1
  40a40c:	62 62 65 28 b8 c9    	vfmadd231ps ymm25,ymm3,ymm1
  40a412:	c4 e2 55 b8 f9       	vfmadd231ps ymm7,ymm5,ymm1
  40a417:	c4 c2 7d 18 4b 18    	vbroadcastss ymm1,DWORD PTR [r11+0x18]
  40a41d:	62 62 6d 28 98 e9    	vfmadd132ps ymm29,ymm2,ymm1
  40a423:	c4 62 5d b8 c1       	vfmadd231ps ymm8,ymm4,ymm1
  40a428:	62 62 65 28 b8 f1    	vfmadd231ps ymm30,ymm3,ymm1
  40a42e:	c5 fc 10 50 44       	vmovups ymm2,YMMWORD PTR [rax+0x44]
  40a433:	c5 fc 10 58 04       	vmovups ymm3,YMMWORD PTR [rax+0x4]
  40a438:	c5 fc 10 88 84 00 00 	vmovups ymm1,YMMWORD PTR [rax+0x84]
  40a43f:	00 
  40a440:	c4 e2 7d 18 66 1c    	vbroadcastss ymm4,DWORD PTR [rsi+0x1c]
  40a446:	62 f2 7d 28 7f 98 24 	vpermt2ps ymm3,ymm0,YMMWORD PTR [rax+0x24]
  40a44d:	00 00 00 
  40a450:	62 f2 7d 28 7f 90 64 	vpermt2ps ymm2,ymm0,YMMWORD PTR [rax+0x64]
  40a457:	00 00 00 
  40a45a:	62 f2 7d 28 7f 88 a4 	vpermt2ps ymm1,ymm0,YMMWORD PTR [rax+0xa4]
  40a461:	00 00 00 
  40a464:	c4 e2 65 b8 f4       	vfmadd231ps ymm6,ymm3,ymm4
  40a469:	62 e2 6d 28 b8 dc    	vfmadd231ps ymm19,ymm2,ymm4
  40a46f:	62 e2 75 28 b8 ec    	vfmadd231ps ymm21,ymm1,ymm4
  40a475:	c4 c2 7d 18 60 1c    	vbroadcastss ymm4,DWORD PTR [r8+0x1c]
  40a47b:	c4 62 65 b8 cc       	vfmadd231ps ymm9,ymm3,ymm4
  40a480:	c4 62 6d b8 d4       	vfmadd231ps ymm10,ymm2,ymm4
  40a485:	62 e2 75 28 b8 f4    	vfmadd231ps ymm22,ymm1,ymm4
  40a48b:	c4 c2 7d 18 64 24 1c 	vbroadcastss ymm4,DWORD PTR [r12+0x1c]
  40a492:	c4 62 65 b8 dc       	vfmadd231ps ymm11,ymm3,ymm4
  40a497:	c4 62 6d b8 e4       	vfmadd231ps ymm12,ymm2,ymm4
  40a49c:	62 e2 75 28 b8 fc    	vfmadd231ps ymm23,ymm1,ymm4
  40a4a2:	c4 c2 7d 18 61 1c    	vbroadcastss ymm4,DWORD PTR [r9+0x1c]
  40a4a8:	c4 62 65 b8 ec       	vfmadd231ps ymm13,ymm3,ymm4
  40a4ad:	c4 62 6d b8 f4       	vfmadd231ps ymm14,ymm2,ymm4
  40a4b2:	62 62 75 28 b8 c4    	vfmadd231ps ymm24,ymm1,ymm4
  40a4b8:	c4 e2 7d 18 67 1c    	vbroadcastss ymm4,DWORD PTR [rdi+0x1c]
  40a4be:	c4 62 65 b8 fc       	vfmadd231ps ymm15,ymm3,ymm4
  40a4c3:	62 e2 6d 28 b8 c4    	vfmadd231ps ymm16,ymm2,ymm4
  40a4c9:	62 62 75 28 b8 d4    	vfmadd231ps ymm26,ymm1,ymm4
  40a4cf:	c4 e2 7d 18 63 1c    	vbroadcastss ymm4,DWORD PTR [rbx+0x1c]
  40a4d5:	62 e2 65 28 b8 cc    	vfmadd231ps ymm17,ymm3,ymm4
  40a4db:	62 e2 6d 28 b8 d4    	vfmadd231ps ymm18,ymm2,ymm4
  40a4e1:	62 62 75 28 b8 dc    	vfmadd231ps ymm27,ymm1,ymm4
  40a4e7:	c4 c2 7d 18 62 1c    	vbroadcastss ymm4,DWORD PTR [r10+0x1c]
  40a4ed:	c4 e2 65 b8 fc       	vfmadd231ps ymm7,ymm3,ymm4
  40a4f2:	62 e2 6d 28 b8 e4    	vfmadd231ps ymm20,ymm2,ymm4
  40a4f8:	62 62 75 28 b8 cc    	vfmadd231ps ymm25,ymm1,ymm4
  40a4fe:	c4 c2 7d 18 63 1c    	vbroadcastss ymm4,DWORD PTR [r11+0x1c]
  40a504:	62 62 65 28 b8 ec    	vfmadd231ps ymm29,ymm3,ymm4
  40a50a:	c4 62 6d b8 c4       	vfmadd231ps ymm8,ymm2,ymm4
  40a50f:	c5 fc 10 58 08       	vmovups ymm3,YMMWORD PTR [rax+0x8]
  40a514:	c5 fc 10 50 48       	vmovups ymm2,YMMWORD PTR [rax+0x48]
  40a519:	62 62 75 28 b8 f4    	vfmadd231ps ymm30,ymm1,ymm4
  40a51f:	62 f2 7d 28 7f 98 28 	vpermt2ps ymm3,ymm0,YMMWORD PTR [rax+0x28]
  40a526:	00 00 00 
  40a529:	62 f2 7d 28 7f 90 68 	vpermt2ps ymm2,ymm0,YMMWORD PTR [rax+0x68]
  40a530:	00 00 00 
  40a533:	c5 fc 10 88 88 00 00 	vmovups ymm1,YMMWORD PTR [rax+0x88]
  40a53a:	00 
  40a53b:	41 83 ff 31          	cmp    r15d,0x31
  40a53f:	0f 84 5b 03 00 00    	je     40a8a0 <vlperm_o8_v3+0xad0>
  40a545:	c5 fc 10 a0 a8 00 00 	vmovups ymm4,YMMWORD PTR [rax+0xa8]
  40a54c:	00 
  40a54d:	62 62 7d 28 18 66 08 	vbroadcastss ymm28,DWORD PTR [rsi+0x20]
  40a554:	62 f2 7d 28 7f cc    	vpermt2ps ymm1,ymm0,ymm4
  40a55a:	62 92 65 28 b8 f4    	vfmadd231ps ymm6,ymm3,ymm28
  40a560:	62 b1 7c 28 28 eb    	vmovaps ymm5,ymm19
  40a566:	48 83 c6 24          	add    rsi,0x24
  40a56a:	62 92 6d 28 b8 ec    	vfmadd231ps ymm5,ymm2,ymm28
  40a570:	62 82 75 28 b8 ec    	vfmadd231ps ymm21,ymm1,ymm28
  40a576:	c5 fc 28 e6          	vmovaps ymm4,ymm6
  40a57a:	c4 c2 7d 18 70 20    	vbroadcastss ymm6,DWORD PTR [r8+0x20]
  40a580:	4c 01 f1             	add    rcx,r14
  40a583:	c4 62 65 b8 ce       	vfmadd231ps ymm9,ymm3,ymm6
  40a588:	c4 62 6d b8 d6       	vfmadd231ps ymm10,ymm2,ymm6
  40a58d:	62 e2 75 28 b8 f6    	vfmadd231ps ymm22,ymm1,ymm6
  40a593:	c4 c2 7d 18 74 24 20 	vbroadcastss ymm6,DWORD PTR [r12+0x20]
  40a59a:	49 83 c0 24          	add    r8,0x24
  40a59e:	c4 62 65 b8 de       	vfmadd231ps ymm11,ymm3,ymm6
  40a5a3:	c4 62 6d b8 e6       	vfmadd231ps ymm12,ymm2,ymm6
  40a5a8:	62 e2 75 28 b8 fe    	vfmadd231ps ymm23,ymm1,ymm6
  40a5ae:	c4 c2 7d 18 71 20    	vbroadcastss ymm6,DWORD PTR [r9+0x20]
  40a5b4:	49 83 c4 24          	add    r12,0x24
  40a5b8:	c4 62 65 b8 ee       	vfmadd231ps ymm13,ymm3,ymm6
  40a5bd:	c4 62 6d b8 f6       	vfmadd231ps ymm14,ymm2,ymm6
  40a5c2:	62 62 75 28 b8 c6    	vfmadd231ps ymm24,ymm1,ymm6
  40a5c8:	c4 e2 7d 18 77 20    	vbroadcastss ymm6,DWORD PTR [rdi+0x20]
  40a5ce:	49 83 c1 24          	add    r9,0x24
  40a5d2:	c4 62 65 b8 fe       	vfmadd231ps ymm15,ymm3,ymm6
  40a5d7:	62 e2 6d 28 b8 c6    	vfmadd231ps ymm16,ymm2,ymm6
  40a5dd:	62 62 75 28 b8 d6    	vfmadd231ps ymm26,ymm1,ymm6
  40a5e3:	c4 e2 7d 18 73 20    	vbroadcastss ymm6,DWORD PTR [rbx+0x20]
  40a5e9:	48 83 c7 24          	add    rdi,0x24
  40a5ed:	62 e2 65 28 b8 ce    	vfmadd231ps ymm17,ymm3,ymm6
  40a5f3:	62 e2 6d 28 b8 d6    	vfmadd231ps ymm18,ymm2,ymm6
  40a5f9:	62 62 75 28 b8 de    	vfmadd231ps ymm27,ymm1,ymm6
  40a5ff:	c4 c2 7d 18 72 20    	vbroadcastss ymm6,DWORD PTR [r10+0x20]
  40a605:	48 83 c3 24          	add    rbx,0x24
  40a609:	c4 e2 65 b8 fe       	vfmadd231ps ymm7,ymm3,ymm6
  40a60e:	62 e2 6d 28 b8 e6    	vfmadd231ps ymm20,ymm2,ymm6
  40a614:	62 62 75 28 b8 ce    	vfmadd231ps ymm25,ymm1,ymm6
  40a61a:	c4 c2 7d 18 73 20    	vbroadcastss ymm6,DWORD PTR [r11+0x20]
  40a620:	49 83 c2 24          	add    r10,0x24
  40a624:	62 f2 15 20 98 de    	vfmadd132ps ymm3,ymm29,ymm6
  40a62a:	c4 e2 3d 98 d6       	vfmadd132ps ymm2,ymm8,ymm6
  40a62f:	62 f2 0d 20 98 ce    	vfmadd132ps ymm1,ymm30,ymm6
  40a635:	49 83 c3 24          	add    r11,0x24
  40a639:	4c 01 f0             	add    rax,r14
  40a63c:	4c 01 f2             	add    rdx,r14
  40a63f:	49 39 f5             	cmp    r13,rsi
  40a642:	0f 84 98 02 00 00    	je     40a8e0 <vlperm_o8_v3+0xb10>
  40a648:	62 e1 7c 28 10 19    	vmovups ymm19,YMMWORD PTR [rcx]
  40a64e:	c5 7c 10 41 40       	vmovups ymm8,YMMWORD PTR [rcx+0x40]
  40a653:	62 61 7c 28 10 61 04 	vmovups ymm28,YMMWORD PTR [rcx+0x80]
  40a65a:	c5 fc 28 f4          	vmovaps ymm6,ymm4
  40a65e:	c4 c2 7d 18 20       	vbroadcastss ymm4,DWORD PTR [r8]
  40a663:	62 72 7d 28 7f 41 03 	vpermt2ps ymm8,ymm0,YMMWORD PTR [rcx+0x60]
  40a66a:	62 62 7d 28 7f 61 05 	vpermt2ps ymm28,ymm0,YMMWORD PTR [rcx+0xa0]
  40a671:	62 e2 7d 28 7f 59 01 	vpermt2ps ymm19,ymm0,YMMWORD PTR [rcx+0x20]
  40a678:	62 62 7d 28 18 2e    	vbroadcastss ymm29,DWORD PTR [rsi]
  40a67e:	c4 62 3d b8 d4       	vfmadd231ps ymm10,ymm8,ymm4
  40a683:	62 e2 1d 20 b8 f4    	vfmadd231ps ymm22,ymm28,ymm4
  40a689:	62 72 65 20 b8 cc    	vfmadd231ps ymm9,ymm19,ymm4
  40a68f:	c4 c2 7d 18 24 24    	vbroadcastss ymm4,DWORD PTR [r12]
  40a695:	62 92 3d 28 b8 ed    	vfmadd231ps ymm5,ymm8,ymm29
  40a69b:	62 82 1d 20 b8 ed    	vfmadd231ps ymm21,ymm28,ymm29
  40a6a1:	62 92 65 20 b8 f5    	vfmadd231ps ymm6,ymm19,ymm29
  40a6a7:	62 42 7d 28 18 2a    	vbroadcastss ymm29,DWORD PTR [r10]
  40a6ad:	c4 62 3d b8 e4       	vfmadd231ps ymm12,ymm8,ymm4
  40a6b2:	62 e2 1d 20 b8 fc    	vfmadd231ps ymm23,ymm28,ymm4
  40a6b8:	62 72 65 20 b8 dc    	vfmadd231ps ymm11,ymm19,ymm4
  40a6be:	c4 c2 7d 18 21       	vbroadcastss ymm4,DWORD PTR [r9]
  40a6c3:	62 82 3d 28 b8 e5    	vfmadd231ps ymm20,ymm8,ymm29
  40a6c9:	c4 62 3d b8 f4       	vfmadd231ps ymm14,ymm8,ymm4
  40a6ce:	62 62 1d 20 b8 c4    	vfmadd231ps ymm24,ymm28,ymm4
  40a6d4:	62 72 65 20 b8 ec    	vfmadd231ps ymm13,ymm19,ymm4
  40a6da:	c4 e2 7d 18 27       	vbroadcastss ymm4,DWORD PTR [rdi]
  40a6df:	62 42 7d 28 18 33    	vbroadcastss ymm30,DWORD PTR [r11]
  40a6e5:	62 e2 3d 28 b8 c4    	vfmadd231ps ymm16,ymm8,ymm4
  40a6eb:	62 62 1d 20 b8 d4    	vfmadd231ps ymm26,ymm28,ymm4
  40a6f1:	62 72 65 20 b8 fc    	vfmadd231ps ymm15,ymm19,ymm4
  40a6f7:	c4 e2 7d 18 23       	vbroadcastss ymm4,DWORD PTR [rbx]
  40a6fc:	62 92 3d 28 b8 d6    	vfmadd231ps ymm2,ymm8,ymm30
  40a702:	62 92 1d 20 b8 ce    	vfmadd231ps ymm1,ymm28,ymm30
  40a708:	62 e2 3d 28 b8 d4    	vfmadd231ps ymm18,ymm8,ymm4
  40a70e:	62 62 1d 20 b8 dc    	vfmadd231ps ymm27,ymm28,ymm4
  40a714:	62 02 1d 20 b8 cd    	vfmadd231ps ymm25,ymm28,ymm29
  40a71a:	62 e2 65 20 b8 cc    	vfmadd231ps ymm17,ymm19,ymm4
  40a720:	62 92 65 20 b8 fd    	vfmadd231ps ymm7,ymm19,ymm29
  40a726:	62 b1 7c 28 28 e4    	vmovaps ymm4,ymm20
  40a72c:	62 92 65 20 b8 de    	vfmadd231ps ymm3,ymm19,ymm30
  40a732:	62 61 7c 28 10 a9 04 	vmovups ymm29,YMMWORD PTR [rcx+0x4]
  40a739:	00 00 00 
  40a73c:	62 e1 7c 28 10 a1 44 	vmovups ymm20,YMMWORD PTR [rcx+0x44]
  40a743:	00 00 00 
  40a746:	62 61 7c 28 10 b1 84 	vmovups ymm30,YMMWORD PTR [rcx+0x84]
  40a74d:	00 00 00 
  40a750:	c4 62 7d 18 46 04    	vbroadcastss ymm8,DWORD PTR [rsi+0x4]
  40a756:	62 62 7d 28 7f a9 24 	vpermt2ps ymm29,ymm0,YMMWORD PTR [rcx+0x24]
  40a75d:	00 00 00 
  40a760:	62 e2 7d 28 7f a1 64 	vpermt2ps ymm20,ymm0,YMMWORD PTR [rcx+0x64]
  40a767:	00 00 00 
  40a76a:	62 62 7d 28 7f b1 a4 	vpermt2ps ymm30,ymm0,YMMWORD PTR [rcx+0xa4]
  40a771:	00 00 00 
  40a774:	62 d2 15 20 b8 f0    	vfmadd231ps ymm6,ymm29,ymm8
  40a77a:	62 d2 5d 20 b8 e8    	vfmadd231ps ymm5,ymm20,ymm8
  40a780:	62 c2 0d 20 b8 e8    	vfmadd231ps ymm21,ymm30,ymm8
  40a786:	c4 42 7d 18 40 04    	vbroadcastss ymm8,DWORD PTR [r8+0x4]
  40a78c:	62 42 7d 28 18 63 01 	vbroadcastss ymm28,DWORD PTR [r11+0x4]
  40a793:	62 52 15 20 b8 c8    	vfmadd231ps ymm9,ymm29,ymm8
  40a799:	62 52 5d 20 b8 d0    	vfmadd231ps ymm10,ymm20,ymm8
  40a79f:	62 c2 0d 20 b8 f0    	vfmadd231ps ymm22,ymm30,ymm8
  40a7a5:	c4 42 7d 18 44 24 04 	vbroadcastss ymm8,DWORD PTR [r12+0x4]
  40a7ac:	62 52 15 20 b8 d8    	vfmadd231ps ymm11,ymm29,ymm8
  40a7b2:	62 52 5d 20 b8 e0    	vfmadd231ps ymm12,ymm20,ymm8
  40a7b8:	62 c2 0d 20 b8 f8    	vfmadd231ps ymm23,ymm30,ymm8
  40a7be:	c4 42 7d 18 41 04    	vbroadcastss ymm8,DWORD PTR [r9+0x4]
  40a7c4:	62 52 15 20 b8 e8    	vfmadd231ps ymm13,ymm29,ymm8
  40a7ca:	62 52 5d 20 b8 f0    	vfmadd231ps ymm14,ymm20,ymm8
  40a7d0:	62 42 0d 20 b8 c0    	vfmadd231ps ymm24,ymm30,ymm8
  40a7d6:	c4 62 7d 18 47 04    	vbroadcastss ymm8,DWORD PTR [rdi+0x4]
  40a7dc:	62 52 15 20 b8 f8    	vfmadd231ps ymm15,ymm29,ymm8
  40a7e2:	62 c2 5d 20 b8 c0    	vfmadd231ps ymm16,ymm20,ymm8
  40a7e8:	62 42 0d 20 b8 d0    	vfmadd231ps ymm26,ymm30,ymm8
  40a7ee:	c4 62 7d 18 43 04    	vbroadcastss ymm8,DWORD PTR [rbx+0x4]
  40a7f4:	62 c2 15 20 b8 c8    	vfmadd231ps ymm17,ymm29,ymm8
  40a7fa:	62 c2 5d 20 b8 d0    	vfmadd231ps ymm18,ymm20,ymm8
  40a800:	62 42 0d 20 b8 d8    	vfmadd231ps ymm27,ymm30,ymm8
  40a806:	c4 42 7d 18 42 04    	vbroadcastss ymm8,DWORD PTR [r10+0x4]
  40a80c:	62 d2 15 20 b8 f8    	vfmadd231ps ymm7,ymm29,ymm8
  40a812:	62 d2 5d 20 b8 e0    	vfmadd231ps ymm4,ymm20,ymm8
  40a818:	62 02 65 28 98 ec    	vfmadd132ps ymm29,ymm3,ymm28
  40a81e:	62 82 6d 28 98 e4    	vfmadd132ps ymm20,ymm2,ymm28
  40a824:	c5 fc 10 51 08       	vmovups ymm2,YMMWORD PTR [rcx+0x8]
  40a829:	62 02 75 28 98 e6    	vfmadd132ps ymm28,ymm1,ymm30
  40a82f:	c5 fc 10 49 48       	vmovups ymm1,YMMWORD PTR [rcx+0x48]
  40a834:	62 42 0d 20 b8 c8    	vfmadd231ps ymm25,ymm30,ymm8
  40a83a:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp-0x18],ymm29
  40a841:	e8 ff ff ff 
  40a845:	62 f2 7d 28 7f 91 28 	vpermt2ps ymm2,ymm0,YMMWORD PTR [rcx+0x28]
  40a84c:	00 00 00 
  40a84f:	62 31 7c 28 28 c4    	vmovaps ymm8,ymm20
  40a855:	62 f2 7d 28 7f 89 68 	vpermt2ps ymm1,ymm0,YMMWORD PTR [rcx+0x68]
  40a85c:	00 00 00 
  40a85f:	62 61 7c 28 10 b9 88 	vmovups ymm31,YMMWORD PTR [rcx+0x88]
  40a866:	00 00 00 
  40a869:	41 83 ff 31          	cmp    r15d,0x31
  40a86d:	0f 85 fd f6 ff ff    	jne    409f70 <vlperm_o8_v3+0x1a0>
  40a873:	62 f1 fd 28 6f 1d 43 	vmovdqa64 ymm3,YMMWORD PTR [rip+0x7343]        # 411bc0 <variants+0x4a0>
  40a87a:	73 00 00 
  40a87d:	c4 e2 65 2c 99 a8 00 	vmaskmovps ymm3,ymm3,YMMWORD PTR [rcx+0xa8]
  40a884:	00 00 
  40a886:	62 61 7c 28 28 f3    	vmovaps ymm30,ymm3
  40a88c:	e9 e9 f6 ff ff       	jmp    409f7a <vlperm_o8_v3+0x1aa>
  40a891:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40a898:	00 00 00 00 
  40a89c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  40a8a0:	62 f1 fd 28 6f 2d 16 	vmovdqa64 ymm5,YMMWORD PTR [rip+0x7316]        # 411bc0 <variants+0x4a0>
  40a8a7:	73 00 00 
  40a8aa:	c4 e2 55 2c a0 a8 00 	vmaskmovps ymm4,ymm5,YMMWORD PTR [rax+0xa8]
  40a8b1:	00 00 
  40a8b3:	e9 95 fc ff ff       	jmp    40a54d <vlperm_o8_v3+0x77d>
  40a8b8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  40a8bf:	00 
  40a8c0:	62 f1 fd 28 6f 1d f6 	vmovdqa64 ymm3,YMMWORD PTR [rip+0x72f6]        # 411bc0 <variants+0x4a0>
  40a8c7:	72 00 00 
  40a8ca:	c4 e2 65 2c 9a a8 00 	vmaskmovps ymm3,ymm3,YMMWORD PTR [rdx+0xa8]
  40a8d1:	00 00 
  40a8d3:	62 e1 7c 28 28 db    	vmovaps ymm19,ymm3
  40a8d9:	e9 9a f9 ff ff       	jmp    40a278 <vlperm_o8_v3+0x4a8>
  40a8de:	66 90                	xchg   ax,ax
  40a8e0:	4c 8b 6c 24 c0       	mov    r13,QWORD PTR [rsp-0x40]
  40a8e5:	48 8b 44 24 a8       	mov    rax,QWORD PTR [rsp-0x58]
  40a8ea:	c4 c1 7c 11 65 00    	vmovups YMMWORD PTR [r13+0x0],ymm4
  40a8f0:	c4 c1 7c 11 6d 20    	vmovups YMMWORD PTR [r13+0x20],ymm5
  40a8f6:	62 c1 7c 28 11 6d 02 	vmovups YMMWORD PTR [r13+0x40],ymm21
  40a8fd:	c4 41 7c 11 4d 60    	vmovups YMMWORD PTR [r13+0x60],ymm9
  40a903:	c4 41 7c 11 95 80 00 	vmovups YMMWORD PTR [r13+0x80],ymm10
  40a90a:	00 00 
  40a90c:	62 c1 7c 28 11 75 05 	vmovups YMMWORD PTR [r13+0xa0],ymm22
  40a913:	c4 41 7c 11 9d c0 00 	vmovups YMMWORD PTR [r13+0xc0],ymm11
  40a91a:	00 00 
  40a91c:	c4 41 7c 11 a5 e0 00 	vmovups YMMWORD PTR [r13+0xe0],ymm12
  40a923:	00 00 
  40a925:	62 c1 7c 28 11 7d 08 	vmovups YMMWORD PTR [r13+0x100],ymm23
  40a92c:	c4 41 7c 11 ad 20 01 	vmovups YMMWORD PTR [r13+0x120],ymm13
  40a933:	00 00 
  40a935:	c4 41 7c 11 b5 40 01 	vmovups YMMWORD PTR [r13+0x140],ymm14
  40a93c:	00 00 
  40a93e:	62 41 7c 28 11 45 0b 	vmovups YMMWORD PTR [r13+0x160],ymm24
  40a945:	c4 41 7c 11 bd 80 01 	vmovups YMMWORD PTR [r13+0x180],ymm15
  40a94c:	00 00 
  40a94e:	62 c1 7c 28 11 45 0d 	vmovups YMMWORD PTR [r13+0x1a0],ymm16
  40a955:	62 41 7c 28 11 55 0e 	vmovups YMMWORD PTR [r13+0x1c0],ymm26
  40a95c:	62 c1 7c 28 11 4d 0f 	vmovups YMMWORD PTR [r13+0x1e0],ymm17
  40a963:	62 c1 7c 28 11 55 10 	vmovups YMMWORD PTR [r13+0x200],ymm18
  40a96a:	62 41 7c 28 11 5d 11 	vmovups YMMWORD PTR [r13+0x220],ymm27
  40a971:	c4 c1 7c 11 bd 40 02 	vmovups YMMWORD PTR [r13+0x240],ymm7
  40a978:	00 00 
  40a97a:	62 c1 7c 28 11 65 13 	vmovups YMMWORD PTR [r13+0x260],ymm20
  40a981:	62 41 7c 28 11 4d 14 	vmovups YMMWORD PTR [r13+0x280],ymm25
  40a988:	c4 c1 7c 11 9d a0 02 	vmovups YMMWORD PTR [r13+0x2a0],ymm3
  40a98f:	00 00 
  40a991:	c4 c1 7c 11 95 c0 02 	vmovups YMMWORD PTR [r13+0x2c0],ymm2
  40a998:	00 00 
  40a99a:	c4 c1 7c 11 8d e0 02 	vmovups YMMWORD PTR [r13+0x2e0],ymm1
  40a9a1:	00 00 
  40a9a3:	49 81 c5 00 03 00 00 	add    r13,0x300
  40a9aa:	48 01 44 24 c8       	add    QWORD PTR [rsp-0x38],rax
  40a9af:	48 01 44 24 d0       	add    QWORD PTR [rsp-0x30],rax
  40a9b4:	48 01 44 24 d8       	add    QWORD PTR [rsp-0x28],rax
  40a9b9:	48 01 44 24 e0       	add    QWORD PTR [rsp-0x20],rax
  40a9be:	4c 39 6c 24 b8       	cmp    QWORD PTR [rsp-0x48],r13
  40a9c3:	0f 85 d7 f4 ff ff    	jne    409ea0 <vlperm_o8_v3+0xd0>
  40a9c9:	c5 f8 77             	vzeroupper 
  40a9cc:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  40a9d0:	5b                   	pop    rbx
  40a9d1:	41 5c                	pop    r12
  40a9d3:	41 5d                	pop    r13
  40a9d5:	41 5e                	pop    r14
  40a9d7:	41 5f                	pop    r15
  40a9d9:	5d                   	pop    rbp
  40a9da:	c3                   	ret    
  40a9db:	c5 f0 57 c9          	vxorps xmm1,xmm1,xmm1
  40a9df:	c5 fc 28 d1          	vmovaps ymm2,ymm1
  40a9e3:	c5 fc 28 d9          	vmovaps ymm3,ymm1
  40a9e7:	62 61 7c 28 28 c9    	vmovaps ymm25,ymm1
  40a9ed:	62 e1 7c 28 28 e1    	vmovaps ymm20,ymm1
  40a9f3:	c5 fc 28 f9          	vmovaps ymm7,ymm1
  40a9f7:	62 61 7c 28 28 d9    	vmovaps ymm27,ymm1
  40a9fd:	62 e1 7c 28 28 d1    	vmovaps ymm18,ymm1
  40aa03:	62 e1 7c 28 28 c9    	vmovaps ymm17,ymm1
  40aa09:	62 61 7c 28 28 d1    	vmovaps ymm26,ymm1
  40aa0f:	62 e1 7c 28 28 c1    	vmovaps ymm16,ymm1
  40aa15:	c5 7c 28 f9          	vmovaps ymm15,ymm1
  40aa19:	62 61 7c 28 28 c1    	vmovaps ymm24,ymm1
  40aa1f:	c5 7c 28 f1          	vmovaps ymm14,ymm1
  40aa23:	c5 7c 28 e9          	vmovaps ymm13,ymm1
  40aa27:	62 e1 7c 28 28 f9    	vmovaps ymm23,ymm1
  40aa2d:	c5 7c 28 e1          	vmovaps ymm12,ymm1
  40aa31:	c5 7c 28 d9          	vmovaps ymm11,ymm1
  40aa35:	62 e1 7c 28 28 f1    	vmovaps ymm22,ymm1
  40aa3b:	c5 7c 28 d1          	vmovaps ymm10,ymm1
  40aa3f:	c5 7c 28 c9          	vmovaps ymm9,ymm1
  40aa43:	62 e1 7c 28 28 e9    	vmovaps ymm21,ymm1
  40aa49:	c5 fc 28 e9          	vmovaps ymm5,ymm1
  40aa4d:	c5 fc 28 e1          	vmovaps ymm4,ymm1
  40aa51:	e9 8f fe ff ff       	jmp    40a8e5 <vlperm_o8_v3+0xb15>
  40aa56:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  40aa5d:	00 00 00 

000000000040aa60 <vlreuse_o8_v3>:
  40aa60:	55                   	push   rbp
  40aa61:	48 89 e5             	mov    rbp,rsp
  40aa64:	41 57                	push   r15
  40aa66:	41 56                	push   r14
  40aa68:	41 55                	push   r13
  40aa6a:	41 54                	push   r12
  40aa6c:	53                   	push   rbx
  40aa6d:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  40aa71:	48 81 ec e8 02 00 00 	sub    rsp,0x2e8
  40aa78:	48 89 7c 24 a0       	mov    QWORD PTR [rsp-0x60],rdi
  40aa7d:	89 4c 24 c4          	mov    DWORD PTR [rsp-0x3c],ecx
  40aa81:	45 85 c0             	test   r8d,r8d
  40aa84:	0f 8e 13 12 00 00    	jle    40bc9d <vlreuse_o8_v3+0x123d>
  40aa8a:	48 63 c1             	movsxd rax,ecx
  40aa8d:	49 89 d5             	mov    r13,rdx
  40aa90:	48 8d 14 c0          	lea    rdx,[rax+rax*8]
  40aa94:	48 6b c0 6c          	imul   rax,rax,0x6c
  40aa98:	48 89 d3             	mov    rbx,rdx
  40aa9b:	48 c1 e3 05          	shl    rbx,0x5
  40aa9f:	48 89 5c 24 b8       	mov    QWORD PTR [rsp-0x48],rbx
  40aaa4:	48 89 74 24 d0       	mov    QWORD PTR [rsp-0x30],rsi
  40aaa9:	48 89 f3             	mov    rbx,rsi
  40aaac:	48 8d 34 06          	lea    rsi,[rsi+rax*1]
  40aab0:	48 01 f0             	add    rax,rsi
  40aab3:	48 89 44 24 e0       	mov    QWORD PTR [rsp-0x20],rax
  40aab8:	8d 41 ff             	lea    eax,[rcx-0x1]
  40aabb:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  40aabf:	4c 8d 7c 83 24       	lea    r15,[rbx+rax*4+0x24]
  40aac4:	41 8d 40 ff          	lea    eax,[r8-0x1]
  40aac8:	c1 e8 03             	shr    eax,0x3
  40aacb:	48 8d 04 40          	lea    rax,[rax+rax*2]
  40aacf:	48 c1 e0 08          	shl    rax,0x8
  40aad3:	49 8d 84 05 00 03 00 	lea    rax,[r13+rax*1+0x300]
  40aada:	00 
  40aadb:	48 89 44 24 c8       	mov    QWORD PTR [rsp-0x38],rax
  40aae0:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  40aae4:	48 8d 0c 95 00 00 00 	lea    rcx,[rdx*4+0x0]
  40aaeb:	00 
  40aaec:	48 c1 e0 02          	shl    rax,0x2
  40aaf0:	48 8d 14 07          	lea    rdx,[rdi+rax*1]
  40aaf4:	4d 63 f1             	movsxd r14,r9d
  40aaf7:	4c 0f af f0          	imul   r14,rax
  40aafb:	48 01 d0             	add    rax,rdx
  40aafe:	48 89 74 24 d8       	mov    QWORD PTR [rsp-0x28],rsi
  40ab03:	48 89 4c 24 98       	mov    QWORD PTR [rsp-0x68],rcx
  40ab08:	48 89 54 24 a8       	mov    QWORD PTR [rsp-0x58],rdx
  40ab0d:	48 89 44 24 b0       	mov    QWORD PTR [rsp-0x50],rax
  40ab12:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40ab19:	00 00 00 00 
  40ab1d:	0f 1f 00             	nop    DWORD PTR [rax]
  40ab20:	8b 44 24 c4          	mov    eax,DWORD PTR [rsp-0x3c]
  40ab24:	85 c0                	test   eax,eax
  40ab26:	0f 8e 80 11 00 00    	jle    40bcac <vlreuse_o8_v3+0x124c>
  40ab2c:	48 8b 7c 24 98       	mov    rdi,QWORD PTR [rsp-0x68]
  40ab31:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  40ab36:	48 8b 74 24 d8       	mov    rsi,QWORD PTR [rsp-0x28]
  40ab3b:	48 89 f9             	mov    rcx,rdi
  40ab3e:	48 89 fa             	mov    rdx,rdi
  40ab41:	48 01 c1             	add    rcx,rax
  40ab44:	48 01 f2             	add    rdx,rsi
  40ab47:	49 89 fa             	mov    r10,rdi
  40ab4a:	48 8d 1c 39          	lea    rbx,[rcx+rdi*1]
  40ab4e:	4c 8d 1c 3a          	lea    r11,[rdx+rdi*1]
  40ab52:	48 8b 7c 24 e0       	mov    rdi,QWORD PTR [rsp-0x20]
  40ab57:	62 01 0c 00 57 f6    	vxorps xmm30,xmm30,xmm30
  40ab5d:	4c 8b 64 24 a0       	mov    r12,QWORD PTR [rsp-0x60]
  40ab62:	4c 8b 4c 24 b0       	mov    r9,QWORD PTR [rsp-0x50]
  40ab67:	4c 8b 44 24 a8       	mov    r8,QWORD PTR [rsp-0x58]
  40ab6c:	49 01 fa             	add    r10,rdi
  40ab6f:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x28],ymm30
  40ab76:	28 00 00 00 
  40ab7a:	62 01 7c 28 28 de    	vmovaps ymm27,ymm30
  40ab80:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm30
  40ab87:	a8 01 00 00 
  40ab8b:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x188],ymm30
  40ab92:	88 01 00 00 
  40ab96:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x168],ymm30
  40ab9d:	68 01 00 00 
  40aba1:	62 01 7c 28 28 e6    	vmovaps ymm28,ymm30
  40aba7:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x148],ymm30
  40abae:	48 01 00 00 
  40abb2:	62 01 7c 28 28 ee    	vmovaps ymm29,ymm30
  40abb8:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x128],ymm30
  40abbf:	28 01 00 00 
  40abc3:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x108],ymm30
  40abca:	08 01 00 00 
  40abce:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0xe8],ymm30
  40abd5:	e8 00 00 00 
  40abd9:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0xc8],ymm30
  40abe0:	c8 00 00 00 
  40abe4:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0xa8],ymm30
  40abeb:	a8 00 00 00 
  40abef:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x88],ymm30
  40abf6:	88 00 00 00 
  40abfa:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x68],ymm30
  40ac01:	68 00 00 00 
  40ac05:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x48],ymm30
  40ac0c:	48 00 00 00 
  40ac10:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm30
  40ac17:	c8 01 00 00 
  40ac1b:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm30
  40ac22:	e8 01 00 00 
  40ac26:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x208],ymm30
  40ac2d:	08 02 00 00 
  40ac31:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x228],ymm30
  40ac38:	28 02 00 00 
  40ac3c:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x248],ymm30
  40ac43:	48 02 00 00 
  40ac47:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x288],ymm30
  40ac4e:	88 02 00 00 
  40ac52:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x268],ymm30
  40ac59:	68 02 00 00 
  40ac5d:	0f 1f 00             	nop    DWORD PTR [rax]
  40ac60:	62 42 7d 28 18 3b    	vbroadcastss ymm31,DWORD PTR [r11]
  40ac66:	c4 c1 7c 10 44 24 20 	vmovups ymm0,YMMWORD PTR [r12+0x20]
  40ac6d:	c4 c1 7c 10 0c 24    	vmovups ymm1,YMMWORD PTR [r12]
  40ac73:	62 e1 fd 28 6f 2d a3 	vmovdqa64 ymm21,YMMWORD PTR [rip+0x6fa3]        # 411c20 <variants+0x500>
  40ac7a:	6f 00 00 
  40ac7d:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  40ac82:	62 e1 fd 28 6f 35 b4 	vmovdqa64 ymm22,YMMWORD PTR [rip+0x6fb4]        # 411c40 <variants+0x520>
  40ac89:	6f 00 00 
  40ac8c:	62 61 7c 28 28 84 24 	vmovaps ymm24,YMMWORD PTR [rsp+0x268]
  40ac93:	68 02 00 00 
  40ac97:	62 e2 75 28 77 e8    	vpermi2ps ymm21,ymm1,ymm0
  40ac9d:	62 62 7d 28 18 0e    	vbroadcastss ymm25,DWORD PTR [rsi]
  40aca3:	c4 62 7d 18 29       	vbroadcastss ymm13,DWORD PTR [rcx]
  40aca8:	c4 62 7d 18 23       	vbroadcastss ymm12,DWORD PTR [rbx]
  40acad:	c4 62 7d 18 1a       	vbroadcastss ymm11,DWORD PTR [rdx]
  40acb2:	62 61 7c 28 29 bc 24 	vmovaps YMMWORD PTR [rsp+0x2c8],ymm31
  40acb9:	c8 02 00 00 
  40acbd:	62 f2 4d 20 7f c8    	vpermt2ps ymm1,ymm22,ymm0
  40acc3:	c4 62 7d 18 17       	vbroadcastss ymm10,DWORD PTR [rdi]
  40acc8:	c4 c2 7d 18 12       	vbroadcastss ymm2,DWORD PTR [r10]
  40accd:	62 42 55 20 b8 c6    	vfmadd231ps ymm24,ymm21,ymm14
  40acd3:	62 e1 7c 28 28 a4 24 	vmovaps ymm20,YMMWORD PTR [rsp+0x248]
  40acda:	48 02 00 00 
  40acde:	62 e1 7c 28 28 9c 24 	vmovaps ymm19,YMMWORD PTR [rsp+0x208]
  40ace5:	08 02 00 00 
  40ace9:	62 e1 7c 28 28 94 24 	vmovaps ymm18,YMMWORD PTR [rsp+0x1c8]
  40acf0:	c8 01 00 00 
  40acf4:	62 e1 7c 28 28 8c 24 	vmovaps ymm17,YMMWORD PTR [rsp+0x68]
  40acfb:	68 00 00 00 
  40acff:	62 e1 7c 28 28 84 24 	vmovaps ymm16,YMMWORD PTR [rsp+0xc8]
  40ad06:	c8 00 00 00 
  40ad0a:	c5 7c 28 bc 24 28 01 	vmovaps ymm15,YMMWORD PTR [rsp+0x128]
  40ad11:	00 00 
  40ad13:	c5 fc 28 84 24 88 01 	vmovaps ymm0,YMMWORD PTR [rsp+0x188]
  40ad1a:	00 00 
  40ad1c:	c5 fc 29 94 24 a8 02 	vmovaps YMMWORD PTR [rsp+0x2a8],ymm2
  40ad23:	00 00 
  40ad25:	62 f2 55 20 b8 c2    	vfmadd231ps ymm0,ymm21,ymm2
  40ad2b:	62 c2 55 20 b8 e5    	vfmadd231ps ymm20,ymm21,ymm13
  40ad31:	62 c2 55 20 b8 dc    	vfmadd231ps ymm19,ymm21,ymm12
  40ad37:	62 82 55 20 b8 d1    	vfmadd231ps ymm18,ymm21,ymm25
  40ad3d:	62 c2 55 20 b8 cb    	vfmadd231ps ymm17,ymm21,ymm11
  40ad43:	62 82 55 20 b8 c7    	vfmadd231ps ymm16,ymm21,ymm31
  40ad49:	62 52 55 20 b8 fa    	vfmadd231ps ymm15,ymm21,ymm10
  40ad4f:	c4 62 7d 18 48 04    	vbroadcastss ymm9,DWORD PTR [rax+0x4]
  40ad55:	c4 62 7d 18 41 04    	vbroadcastss ymm8,DWORD PTR [rcx+0x4]
  40ad5b:	c4 e2 7d 18 7b 04    	vbroadcastss ymm7,DWORD PTR [rbx+0x4]
  40ad61:	c4 e2 7d 18 6a 04    	vbroadcastss ymm5,DWORD PTR [rdx+0x4]
  40ad67:	c4 e2 7d 18 5f 04    	vbroadcastss ymm3,DWORD PTR [rdi+0x4]
  40ad6d:	62 c2 7d 28 18 7a 01 	vbroadcastss ymm23,DWORD PTR [r10+0x4]
  40ad74:	c4 e2 7d 18 76 04    	vbroadcastss ymm6,DWORD PTR [rsi+0x4]
  40ad7a:	c4 c2 7d 18 63 04    	vbroadcastss ymm4,DWORD PTR [r11+0x4]
  40ad80:	62 42 75 28 b8 c1    	vfmadd231ps ymm24,ymm1,ymm9
  40ad86:	62 e1 fd 28 6f 35 50 	vmovdqa64 ymm22,YMMWORD PTR [rip+0x6e50]        # 411be0 <variants+0x4c0>
  40ad8d:	6e 00 00 
  40ad90:	62 c2 75 28 b8 e0    	vfmadd231ps ymm20,ymm1,ymm8
  40ad96:	62 e2 75 28 b8 df    	vfmadd231ps ymm19,ymm1,ymm7
  40ad9c:	62 e2 75 28 b8 d6    	vfmadd231ps ymm18,ymm1,ymm6
  40ada2:	62 e2 75 28 b8 cd    	vfmadd231ps ymm17,ymm1,ymm5
  40ada8:	62 e2 75 28 b8 c4    	vfmadd231ps ymm16,ymm1,ymm4
  40adae:	c4 62 75 b8 fb       	vfmadd231ps ymm15,ymm1,ymm3
  40adb3:	62 a2 4d 20 16 ed    	vpermps ymm21,ymm22,ymm21
  40adb9:	62 b2 7d 28 98 cf    	vfmadd132ps ymm1,ymm0,ymm23
  40adbf:	c4 c2 7d 18 44 24 40 	vbroadcastss ymm0,DWORD PTR [r12+0x40]
  40adc6:	62 b1 7c 28 28 d5    	vmovaps ymm2,ymm21
  40adcc:	62 e2 7d 28 18 70 02 	vbroadcastss ymm22,DWORD PTR [rax+0x8]
  40add3:	c4 e3 6d 0c c0 80    	vblendps ymm0,ymm2,ymm0,0x80
  40add9:	62 22 7d 28 b8 c6    	vfmadd231ps ymm24,ymm0,ymm22
  40addf:	62 61 fd 28 6f 15 57 	vmovdqa64 ymm26,YMMWORD PTR [rip+0x6e57]        # 411c40 <variants+0x520>
  40ade6:	6e 00 00 
  40ade9:	c5 fc 28 94 24 a8 01 	vmovaps ymm2,YMMWORD PTR [rsp+0x1a8]
  40adf0:	00 00 
  40adf2:	48 83 c0 24          	add    rax,0x24
  40adf6:	48 83 c1 24          	add    rcx,0x24
  40adfa:	62 61 7c 28 29 84 24 	vmovaps YMMWORD PTR [rsp+0x248],ymm24
  40ae01:	48 02 00 00 
  40ae05:	62 e2 7d 28 18 69 f9 	vbroadcastss ymm21,DWORD PTR [rcx-0x1c]
  40ae0c:	62 41 7c 28 10 44 24 	vmovups ymm24,YMMWORD PTR [r12+0x60]
  40ae13:	03 
  40ae14:	62 a2 7d 28 b8 e5    	vfmadd231ps ymm20,ymm0,ymm21
  40ae1a:	48 83 c3 24          	add    rbx,0x24
  40ae1e:	48 83 c6 24          	add    rsi,0x24
  40ae22:	48 83 c2 24          	add    rdx,0x24
  40ae26:	49 83 c3 24          	add    r11,0x24
  40ae2a:	62 e1 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x208],ymm20
  40ae31:	08 02 00 00 
  40ae35:	62 e2 7d 28 18 63 f9 	vbroadcastss ymm20,DWORD PTR [rbx-0x1c]
  40ae3c:	48 83 c7 24          	add    rdi,0x24
  40ae40:	62 a2 7d 28 b8 dc    	vfmadd231ps ymm19,ymm0,ymm20
  40ae46:	49 83 c2 24          	add    r10,0x24
  40ae4a:	62 e1 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm19
  40ae51:	c8 01 00 00 
  40ae55:	62 e2 7d 28 18 5e f9 	vbroadcastss ymm19,DWORD PTR [rsi-0x1c]
  40ae5c:	62 a2 7d 28 b8 d3    	vfmadd231ps ymm18,ymm0,ymm19
  40ae62:	62 e1 7c 28 29 94 24 	vmovaps YMMWORD PTR [rsp+0x188],ymm18
  40ae69:	88 01 00 00 
  40ae6d:	62 e2 7d 28 18 52 f9 	vbroadcastss ymm18,DWORD PTR [rdx-0x1c]
  40ae74:	62 a2 7d 28 b8 ca    	vfmadd231ps ymm17,ymm0,ymm18
  40ae7a:	62 e1 7c 28 29 8c 24 	vmovaps YMMWORD PTR [rsp+0x128],ymm17
  40ae81:	28 01 00 00 
  40ae85:	62 c2 7d 28 18 4b f9 	vbroadcastss ymm17,DWORD PTR [r11-0x1c]
  40ae8c:	62 a2 7d 28 b8 c1    	vfmadd231ps ymm16,ymm0,ymm17
  40ae92:	62 e1 7c 28 29 84 24 	vmovaps YMMWORD PTR [rsp+0xc8],ymm16
  40ae99:	c8 00 00 00 
  40ae9d:	62 e2 7d 28 18 47 f9 	vbroadcastss ymm16,DWORD PTR [rdi-0x1c]
  40aea4:	62 32 7d 28 b8 f8    	vfmadd231ps ymm15,ymm0,ymm16
  40aeaa:	c5 7c 29 7c 24 68    	vmovaps YMMWORD PTR [rsp+0x68],ymm15
  40aeb0:	c4 42 7d 18 7a e4    	vbroadcastss ymm15,DWORD PTR [r10-0x1c]
  40aeb6:	62 61 7c 28 29 8c 24 	vmovaps YMMWORD PTR [rsp+0x268],ymm25
  40aebd:	68 02 00 00 
  40aec1:	c4 c2 75 98 c7       	vfmadd132ps ymm0,ymm1,ymm15
  40aec6:	c4 c1 7c 10 4c 24 40 	vmovups ymm1,YMMWORD PTR [r12+0x40]
  40aecd:	c5 fc 29 44 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm0
  40aed3:	62 f1 fd 28 6f 05 43 	vmovdqa64 ymm0,YMMWORD PTR [rip+0x6d43]        # 411c20 <variants+0x500>
  40aeda:	6d 00 00 
  40aedd:	62 42 7d 28 18 7c 24 	vbroadcastss ymm31,DWORD PTR [r12+0x80]
  40aee4:	20 
  40aee5:	62 92 75 28 77 c0    	vpermi2ps ymm0,ymm1,ymm24
  40aeeb:	62 02 7d 28 b8 d9    	vfmadd231ps ymm27,ymm0,ymm25
  40aef1:	62 92 2d 20 7f c8    	vpermt2ps ymm1,ymm26,ymm24
  40aef7:	62 61 7c 28 28 8c 24 	vmovaps ymm25,YMMWORD PTR [rsp+0xe8]
  40aefe:	e8 00 00 00 
  40af02:	62 61 7c 28 28 94 24 	vmovaps ymm26,YMMWORD PTR [rsp+0x88]
  40af09:	88 00 00 00 
  40af0d:	62 61 7c 28 28 84 24 	vmovaps ymm24,YMMWORD PTR [rsp+0x148]
  40af14:	48 01 00 00 
  40af18:	c4 e2 7d b8 94 24 a8 	vfmadd231ps ymm2,ymm0,YMMWORD PTR [rsp+0x2a8]
  40af1f:	02 00 00 
  40af22:	62 42 7d 28 b8 f6    	vfmadd231ps ymm30,ymm0,ymm14
  40af28:	62 42 7d 28 b8 ed    	vfmadd231ps ymm29,ymm0,ymm13
  40af2e:	62 42 7d 28 b8 e4    	vfmadd231ps ymm28,ymm0,ymm12
  40af34:	62 42 7d 28 b8 d3    	vfmadd231ps ymm26,ymm0,ymm11
  40af3a:	62 62 7d 28 b8 8c 24 	vfmadd231ps ymm25,ymm0,YMMWORD PTR [rsp+0x2c8]
  40af41:	c8 02 00 00 
  40af45:	62 42 7d 28 b8 c2    	vfmadd231ps ymm24,ymm0,ymm10
  40af4b:	62 42 75 28 b8 f1    	vfmadd231ps ymm30,ymm1,ymm9
  40af51:	62 42 75 28 b8 e8    	vfmadd231ps ymm29,ymm1,ymm8
  40af57:	62 62 75 28 b8 e7    	vfmadd231ps ymm28,ymm1,ymm7
  40af5d:	62 62 75 28 b8 de    	vfmadd231ps ymm27,ymm1,ymm6
  40af63:	62 62 75 28 b8 d5    	vfmadd231ps ymm26,ymm1,ymm5
  40af69:	62 62 75 28 b8 cc    	vfmadd231ps ymm25,ymm1,ymm4
  40af6f:	62 62 75 28 b8 c3    	vfmadd231ps ymm24,ymm1,ymm3
  40af75:	62 b2 6d 28 98 cf    	vfmadd132ps ymm1,ymm2,ymm23
  40af7b:	62 f1 fd 28 6f 15 5b 	vmovdqa64 ymm2,YMMWORD PTR [rip+0x6c5b]        # 411be0 <variants+0x4c0>
  40af82:	6c 00 00 
  40af85:	c4 e2 6d 16 c0       	vpermps ymm0,ymm2,ymm0
  40af8a:	62 91 7c 28 28 d7    	vmovaps ymm2,ymm31
  40af90:	c4 e3 7d 0c c2 80    	vblendps ymm0,ymm0,ymm2,0x80
  40af96:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  40af9a:	c4 c2 75 98 d7       	vfmadd132ps ymm2,ymm1,ymm15
  40af9f:	62 41 7c 28 10 7c 24 	vmovups ymm31,YMMWORD PTR [r12+0xa0]
  40afa6:	05 
  40afa7:	c4 c1 7c 10 8c 24 80 	vmovups ymm1,YMMWORD PTR [r12+0x80]
  40afae:	00 00 00 
  40afb1:	62 22 7d 28 b8 f6    	vfmadd231ps ymm30,ymm0,ymm22
  40afb7:	62 22 7d 28 b8 ed    	vfmadd231ps ymm29,ymm0,ymm21
  40afbd:	62 22 7d 28 b8 e4    	vfmadd231ps ymm28,ymm0,ymm20
  40afc3:	62 22 7d 28 b8 db    	vfmadd231ps ymm27,ymm0,ymm19
  40afc9:	62 22 7d 28 b8 d2    	vfmadd231ps ymm26,ymm0,ymm18
  40afcf:	62 22 7d 28 b8 c9    	vfmadd231ps ymm25,ymm0,ymm17
  40afd5:	62 22 7d 28 b8 c0    	vfmadd231ps ymm24,ymm0,ymm16
  40afdb:	c5 fc 29 94 24 a8 01 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm2
  40afe2:	00 00 
  40afe4:	62 f1 fd 28 6f 05 32 	vmovdqa64 ymm0,YMMWORD PTR [rip+0x6c32]        # 411c20 <variants+0x500>
  40afeb:	6c 00 00 
  40afee:	62 f1 fd 28 6f 15 48 	vmovdqa64 ymm2,YMMWORD PTR [rip+0x6c48]        # 411c40 <variants+0x520>
  40aff5:	6c 00 00 
  40aff8:	62 92 75 28 77 c7    	vpermi2ps ymm0,ymm1,ymm31
  40affe:	62 92 6d 28 7f cf    	vpermt2ps ymm1,ymm2,ymm31
  40b004:	62 61 7c 28 28 bc 24 	vmovaps ymm31,YMMWORD PTR [rsp+0x268]
  40b00b:	68 02 00 00 
  40b00f:	c4 62 7d a8 b4 24 88 	vfmadd213ps ymm14,ymm0,YMMWORD PTR [rsp+0x288]
  40b016:	02 00 00 
  40b019:	62 62 7d 28 a8 bc 24 	vfmadd213ps ymm31,ymm0,YMMWORD PTR [rsp+0x48]
  40b020:	48 00 00 00 
  40b024:	c5 fc 28 94 24 a8 02 	vmovaps ymm2,YMMWORD PTR [rsp+0x2a8]
  40b02b:	00 00 
  40b02d:	c4 62 7d a8 ac 24 28 	vfmadd213ps ymm13,ymm0,YMMWORD PTR [rsp+0x228]
  40b034:	02 00 00 
  40b037:	c4 62 7d a8 a4 24 e8 	vfmadd213ps ymm12,ymm0,YMMWORD PTR [rsp+0x1e8]
  40b03e:	01 00 00 
  40b041:	c4 62 7d a8 9c 24 a8 	vfmadd213ps ymm11,ymm0,YMMWORD PTR [rsp+0xa8]
  40b048:	00 00 00 
  40b04b:	62 61 7c 28 29 bc 24 	vmovaps YMMWORD PTR [rsp+0x288],ymm31
  40b052:	88 02 00 00 
  40b056:	62 61 7c 28 28 bc 24 	vmovaps ymm31,YMMWORD PTR [rsp+0x2c8]
  40b05d:	c8 02 00 00 
  40b061:	c4 62 7d a8 94 24 68 	vfmadd213ps ymm10,ymm0,YMMWORD PTR [rsp+0x168]
  40b068:	01 00 00 
  40b06b:	62 62 7d 28 a8 bc 24 	vfmadd213ps ymm31,ymm0,YMMWORD PTR [rsp+0x108]
  40b072:	08 01 00 00 
  40b076:	c4 e2 7d a8 54 24 28 	vfmadd213ps ymm2,ymm0,YMMWORD PTR [rsp+0x28]
  40b07d:	c4 e2 75 a8 b4 24 88 	vfmadd213ps ymm6,ymm1,YMMWORD PTR [rsp+0x288]
  40b084:	02 00 00 
  40b087:	c4 42 75 b8 f1       	vfmadd231ps ymm14,ymm1,ymm9
  40b08c:	c4 42 75 b8 e8       	vfmadd231ps ymm13,ymm1,ymm8
  40b091:	62 f2 05 20 98 e1    	vfmadd132ps ymm4,ymm31,ymm1
  40b097:	c4 62 75 b8 e7       	vfmadd231ps ymm12,ymm1,ymm7
  40b09c:	c4 62 75 b8 dd       	vfmadd231ps ymm11,ymm1,ymm5
  40b0a1:	c4 62 75 b8 d3       	vfmadd231ps ymm10,ymm1,ymm3
  40b0a6:	62 f1 fd 28 6f 2d 30 	vmovdqa64 ymm5,YMMWORD PTR [rip+0x6b30]        # 411be0 <variants+0x4c0>
  40b0ad:	6b 00 00 
  40b0b0:	62 b2 6d 28 98 cf    	vfmadd132ps ymm1,ymm2,ymm23
  40b0b6:	c4 c2 7d 18 94 24 c0 	vbroadcastss ymm2,DWORD PTR [r12+0xc0]
  40b0bd:	00 00 00 
  40b0c0:	c4 e2 55 16 c0       	vpermps ymm0,ymm5,ymm0
  40b0c5:	c4 e3 7d 0c c2 80    	vblendps ymm0,ymm0,ymm2,0x80
  40b0cb:	62 b1 7c 28 28 fb    	vmovaps ymm7,ymm19
  40b0d1:	c4 e2 4d 98 f8       	vfmadd132ps ymm7,ymm6,ymm0
  40b0d6:	62 e2 5d 28 98 c8    	vfmadd132ps ymm17,ymm4,ymm0
  40b0dc:	62 b1 7c 28 28 ec    	vmovaps ymm5,ymm20
  40b0e2:	62 b1 7c 28 28 da    	vmovaps ymm3,ymm18
  40b0e8:	62 b1 7c 28 28 e0    	vmovaps ymm4,ymm16
  40b0ee:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  40b0f2:	62 e2 0d 28 98 f0    	vfmadd132ps ymm22,ymm14,ymm0
  40b0f8:	62 e2 15 28 98 e8    	vfmadd132ps ymm21,ymm13,ymm0
  40b0fe:	c4 e2 1d 98 e8       	vfmadd132ps ymm5,ymm12,ymm0
  40b103:	c4 e2 25 98 d8       	vfmadd132ps ymm3,ymm11,ymm0
  40b108:	c4 e2 2d 98 e0       	vfmadd132ps ymm4,ymm10,ymm0
  40b10d:	c4 c2 75 98 f7       	vfmadd132ps ymm6,ymm1,ymm15
  40b112:	c5 fc 29 bc 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm7
  40b119:	00 00 
  40b11b:	c5 fc 29 ac 24 e8 01 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm5
  40b122:	00 00 
  40b124:	c5 fc 29 9c 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm3
  40b12b:	00 00 
  40b12d:	62 e1 7c 28 29 8c 24 	vmovaps YMMWORD PTR [rsp+0x108],ymm17
  40b134:	08 01 00 00 
  40b138:	c5 fc 29 a4 24 e8 00 	vmovaps YMMWORD PTR [rsp+0xe8],ymm4
  40b13f:	00 00 
  40b141:	c5 fc 29 b4 24 a8 00 	vmovaps YMMWORD PTR [rsp+0xa8],ymm6
  40b148:	00 00 
  40b14a:	62 e1 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x268],ymm22
  40b151:	68 02 00 00 
  40b155:	62 e1 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x228],ymm21
  40b15c:	28 02 00 00 
  40b160:	c4 c1 7c 10 40 20    	vmovups ymm0,YMMWORD PTR [r8+0x20]
  40b166:	62 e2 7d 28 18 70 fa 	vbroadcastss ymm22,DWORD PTR [rax-0x18]
  40b16d:	62 e2 7d 28 18 69 fa 	vbroadcastss ymm21,DWORD PTR [rcx-0x18]
  40b174:	c4 c1 7c 10 08       	vmovups ymm1,YMMWORD PTR [r8]
  40b179:	62 61 fd 28 6f 3d bd 	vmovdqa64 ymm31,YMMWORD PTR [rip+0x6abd]        # 411c40 <variants+0x520>
  40b180:	6a 00 00 
  40b183:	62 71 fd 28 6f 25 93 	vmovdqa64 ymm12,YMMWORD PTR [rip+0x6a93]        # 411c20 <variants+0x500>
  40b18a:	6a 00 00 
  40b18d:	62 e1 7c 28 28 bc 24 	vmovaps ymm23,YMMWORD PTR [rsp+0x248]
  40b194:	48 02 00 00 
  40b198:	c5 7c 28 b4 24 08 02 	vmovaps ymm14,YMMWORD PTR [rsp+0x208]
  40b19f:	00 00 
  40b1a1:	c4 c2 7d 18 63 e8    	vbroadcastss ymm4,DWORD PTR [r11-0x18]
  40b1a7:	c4 e2 7d 18 76 e8    	vbroadcastss ymm6,DWORD PTR [rsi-0x18]
  40b1ad:	62 e2 7d 28 18 63 fa 	vbroadcastss ymm20,DWORD PTR [rbx-0x18]
  40b1b4:	62 e2 7d 28 18 52 fa 	vbroadcastss ymm18,DWORD PTR [rdx-0x18]
  40b1bb:	c5 7c 28 ac 24 c8 01 	vmovaps ymm13,YMMWORD PTR [rsp+0x1c8]
  40b1c2:	00 00 
  40b1c4:	c5 fc 29 a4 24 c8 02 	vmovaps YMMWORD PTR [rsp+0x2c8],ymm4
  40b1cb:	00 00 
  40b1cd:	62 72 75 28 77 e0    	vpermi2ps ymm12,ymm1,ymm0
  40b1d3:	c4 62 7d 18 40 ec    	vbroadcastss ymm8,DWORD PTR [rax-0x14]
  40b1d9:	62 f2 05 20 7f c8    	vpermt2ps ymm1,ymm31,ymm0
  40b1df:	62 e2 7d 28 18 47 fa 	vbroadcastss ymm16,DWORD PTR [rdi-0x18]
  40b1e6:	c4 42 7d 18 7a e8    	vbroadcastss ymm15,DWORD PTR [r10-0x18]
  40b1ec:	62 a2 1d 28 b8 fe    	vfmadd231ps ymm23,ymm12,ymm22
  40b1f2:	62 32 1d 28 b8 ec    	vfmadd231ps ymm13,ymm12,ymm20
  40b1f8:	62 e1 7c 28 28 9c 24 	vmovaps ymm19,YMMWORD PTR [rsp+0x188]
  40b1ff:	88 01 00 00 
  40b203:	c5 7c 28 9c 24 28 01 	vmovaps ymm11,YMMWORD PTR [rsp+0x128]
  40b20a:	00 00 
  40b20c:	c5 7c 28 94 24 c8 00 	vmovaps ymm10,YMMWORD PTR [rsp+0xc8]
  40b213:	00 00 
  40b215:	c5 7c 28 4c 24 68    	vmovaps ymm9,YMMWORD PTR [rsp+0x68]
  40b21b:	c5 fc 28 44 24 08    	vmovaps ymm0,YMMWORD PTR [rsp+0x8]
  40b221:	c5 7c 29 84 24 a8 02 	vmovaps YMMWORD PTR [rsp+0x2a8],ymm8
  40b228:	00 00 
  40b22a:	c4 e2 7d 18 6b ec    	vbroadcastss ymm5,DWORD PTR [rbx-0x14]
  40b230:	c4 c2 1d b8 c7       	vfmadd231ps ymm0,ymm12,ymm15
  40b235:	62 32 1d 28 b8 f5    	vfmadd231ps ymm14,ymm12,ymm21
  40b23b:	62 e2 1d 28 b8 de    	vfmadd231ps ymm19,ymm12,ymm6
  40b241:	62 32 1d 28 b8 da    	vfmadd231ps ymm11,ymm12,ymm18
  40b247:	c4 62 1d b8 d4       	vfmadd231ps ymm10,ymm12,ymm4
  40b24c:	62 32 1d 28 b8 c8    	vfmadd231ps ymm9,ymm12,ymm16
  40b252:	c4 e2 7d 18 79 ec    	vbroadcastss ymm7,DWORD PTR [rcx-0x14]
  40b258:	c5 fc 29 ac 24 88 02 	vmovaps YMMWORD PTR [rsp+0x288],ymm5
  40b25f:	00 00 
  40b261:	c4 e2 7d 18 62 ec    	vbroadcastss ymm4,DWORD PTR [rdx-0x14]
  40b267:	c4 e2 7d 18 57 ec    	vbroadcastss ymm2,DWORD PTR [rdi-0x14]
  40b26d:	62 c2 7d 28 18 4a fb 	vbroadcastss ymm17,DWORD PTR [r10-0x14]
  40b274:	c4 c2 7d 18 5b ec    	vbroadcastss ymm3,DWORD PTR [r11-0x14]
  40b27a:	62 c2 75 28 b8 f8    	vfmadd231ps ymm23,ymm1,ymm8
  40b280:	c4 62 75 b8 ed       	vfmadd231ps ymm13,ymm1,ymm5
  40b285:	c4 e2 7d 18 6e ec    	vbroadcastss ymm5,DWORD PTR [rsi-0x14]
  40b28b:	62 61 fd 28 6f 3d 4b 	vmovdqa64 ymm31,YMMWORD PTR [rip+0x694b]        # 411be0 <variants+0x4c0>
  40b292:	69 00 00 
  40b295:	62 e2 75 28 b8 dd    	vfmadd231ps ymm19,ymm1,ymm5
  40b29b:	c4 62 75 b8 f7       	vfmadd231ps ymm14,ymm1,ymm7
  40b2a0:	c4 62 75 b8 dc       	vfmadd231ps ymm11,ymm1,ymm4
  40b2a5:	c4 62 75 b8 d3       	vfmadd231ps ymm10,ymm1,ymm3
  40b2aa:	c4 62 75 b8 ca       	vfmadd231ps ymm9,ymm1,ymm2
  40b2af:	62 b2 7d 28 98 c9    	vfmadd132ps ymm1,ymm0,ymm17
  40b2b5:	c4 c2 7d 18 40 40    	vbroadcastss ymm0,DWORD PTR [r8+0x40]
  40b2bb:	62 52 05 20 16 e4    	vpermps ymm12,ymm31,ymm12
  40b2c1:	62 62 7d 28 18 78 fc 	vbroadcastss ymm31,DWORD PTR [rax-0x10]
  40b2c8:	c4 e3 1d 0c c0 80    	vblendps ymm0,ymm12,ymm0,0x80
  40b2ce:	62 82 7d 28 b8 ff    	vfmadd231ps ymm23,ymm0,ymm31
  40b2d4:	62 31 7c 28 28 e3    	vmovaps ymm12,ymm19
  40b2da:	4d 01 f4             	add    r12,r14
  40b2dd:	62 e1 7c 28 29 bc 24 	vmovaps YMMWORD PTR [rsp+0x208],ymm23
  40b2e4:	08 02 00 00 
  40b2e8:	62 e2 7d 28 18 79 fc 	vbroadcastss ymm23,DWORD PTR [rcx-0x10]
  40b2ef:	62 32 7d 28 b8 f7    	vfmadd231ps ymm14,ymm0,ymm23
  40b2f5:	c5 7c 29 b4 24 c8 01 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm14
  40b2fc:	00 00 
  40b2fe:	c4 62 7d 18 73 f0    	vbroadcastss ymm14,DWORD PTR [rbx-0x10]
  40b304:	c4 42 7d b8 ee       	vfmadd231ps ymm13,ymm0,ymm14
  40b309:	c5 7c 29 ac 24 88 01 	vmovaps YMMWORD PTR [rsp+0x188],ymm13
  40b310:	00 00 
  40b312:	c4 62 7d 18 6e f0    	vbroadcastss ymm13,DWORD PTR [rsi-0x10]
  40b318:	62 c1 7c 28 10 58 03 	vmovups ymm19,YMMWORD PTR [r8+0x60]
  40b31f:	c4 42 7d b8 e5       	vfmadd231ps ymm12,ymm0,ymm13
  40b324:	62 71 fd 28 6f 05 12 	vmovdqa64 ymm8,YMMWORD PTR [rip+0x6912]        # 411c40 <variants+0x520>
  40b32b:	69 00 00 
  40b32e:	c5 7c 29 a4 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm12
  40b335:	00 00 
  40b337:	c4 62 7d 18 62 f0    	vbroadcastss ymm12,DWORD PTR [rdx-0x10]
  40b33d:	c4 42 7d b8 dc       	vfmadd231ps ymm11,ymm0,ymm12
  40b342:	c5 7c 29 9c 24 c8 00 	vmovaps YMMWORD PTR [rsp+0xc8],ymm11
  40b349:	00 00 
  40b34b:	c4 42 7d 18 5b f0    	vbroadcastss ymm11,DWORD PTR [r11-0x10]
  40b351:	c4 42 7d b8 d3       	vfmadd231ps ymm10,ymm0,ymm11
  40b356:	c5 7c 29 94 24 88 00 	vmovaps YMMWORD PTR [rsp+0x88],ymm10
  40b35d:	00 00 
  40b35f:	c4 62 7d 18 57 f0    	vbroadcastss ymm10,DWORD PTR [rdi-0x10]
  40b365:	c4 42 7d b8 ca       	vfmadd231ps ymm9,ymm0,ymm10
  40b36a:	c5 7c 29 4c 24 68    	vmovaps YMMWORD PTR [rsp+0x68],ymm9
  40b370:	c4 42 7d 18 4a f0    	vbroadcastss ymm9,DWORD PTR [r10-0x10]
  40b376:	c5 fc 29 b4 24 48 02 	vmovaps YMMWORD PTR [rsp+0x248],ymm6
  40b37d:	00 00 
  40b37f:	c4 c2 75 98 c1       	vfmadd132ps ymm0,ymm1,ymm9
  40b384:	c4 c1 7c 10 48 40    	vmovups ymm1,YMMWORD PTR [r8+0x40]
  40b38a:	c5 fc 29 44 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm0
  40b390:	62 f1 fd 28 6f 05 86 	vmovdqa64 ymm0,YMMWORD PTR [rip+0x6886]        # 411c20 <variants+0x500>
  40b397:	68 00 00 
  40b39a:	62 b2 75 28 77 c3    	vpermi2ps ymm0,ymm1,ymm19
  40b3a0:	62 b2 3d 28 7f cb    	vpermt2ps ymm1,ymm8,ymm19
  40b3a6:	62 e1 7c 28 28 9c 24 	vmovaps ymm19,YMMWORD PTR [rsp+0x1a8]
  40b3ad:	a8 01 00 00 
  40b3b1:	62 22 7d 28 b8 f6    	vfmadd231ps ymm30,ymm0,ymm22
  40b3b7:	62 c2 7d 28 b8 df    	vfmadd231ps ymm19,ymm0,ymm15
  40b3bd:	62 22 7d 28 b8 ed    	vfmadd231ps ymm29,ymm0,ymm21
  40b3c3:	62 22 7d 28 b8 e4    	vfmadd231ps ymm28,ymm0,ymm20
  40b3c9:	62 62 7d 28 b8 de    	vfmadd231ps ymm27,ymm0,ymm6
  40b3cf:	62 22 7d 28 b8 d2    	vfmadd231ps ymm26,ymm0,ymm18
  40b3d5:	62 62 7d 28 b8 8c 24 	vfmadd231ps ymm25,ymm0,YMMWORD PTR [rsp+0x2c8]
  40b3dc:	c8 02 00 00 
  40b3e0:	62 22 7d 28 b8 c0    	vfmadd231ps ymm24,ymm0,ymm16
  40b3e6:	62 62 75 28 b8 b4 24 	vfmadd231ps ymm30,ymm1,YMMWORD PTR [rsp+0x2a8]
  40b3ed:	a8 02 00 00 
  40b3f1:	62 62 75 28 b8 ef    	vfmadd231ps ymm29,ymm1,ymm7
  40b3f7:	62 62 75 28 b8 a4 24 	vfmadd231ps ymm28,ymm1,YMMWORD PTR [rsp+0x288]
  40b3fe:	88 02 00 00 
  40b402:	62 62 75 28 b8 dd    	vfmadd231ps ymm27,ymm1,ymm5
  40b408:	62 62 75 28 b8 d4    	vfmadd231ps ymm26,ymm1,ymm4
  40b40e:	62 62 75 28 b8 cb    	vfmadd231ps ymm25,ymm1,ymm3
  40b414:	62 62 75 28 b8 c2    	vfmadd231ps ymm24,ymm1,ymm2
  40b41a:	62 b2 65 20 98 c9    	vfmadd132ps ymm1,ymm19,ymm17
  40b420:	62 71 fd 28 6f 05 b6 	vmovdqa64 ymm8,YMMWORD PTR [rip+0x67b6]        # 411be0 <variants+0x4c0>
  40b427:	67 00 00 
  40b42a:	62 c2 7d 28 18 58 20 	vbroadcastss ymm19,DWORD PTR [r8+0x80]
  40b431:	c4 e2 3d 16 c0       	vpermps ymm0,ymm8,ymm0
  40b436:	62 b1 7c 28 28 f3    	vmovaps ymm6,ymm19
  40b43c:	c4 e3 7d 0c c6 80    	vblendps ymm0,ymm0,ymm6,0x80
  40b442:	62 02 7d 28 b8 f7    	vfmadd231ps ymm30,ymm0,ymm31
  40b448:	62 22 7d 28 b8 ef    	vfmadd231ps ymm29,ymm0,ymm23
  40b44e:	62 42 7d 28 b8 e6    	vfmadd231ps ymm28,ymm0,ymm14
  40b454:	62 42 7d 28 b8 dd    	vfmadd231ps ymm27,ymm0,ymm13
  40b45a:	62 42 7d 28 b8 d4    	vfmadd231ps ymm26,ymm0,ymm12
  40b460:	62 42 7d 28 b8 cb    	vfmadd231ps ymm25,ymm0,ymm11
  40b466:	62 42 7d 28 b8 c2    	vfmadd231ps ymm24,ymm0,ymm10
  40b46c:	c4 c2 75 98 c1       	vfmadd132ps ymm0,ymm1,ymm9
  40b471:	62 c1 7c 28 10 58 05 	vmovups ymm19,YMMWORD PTR [r8+0xa0]
  40b478:	c4 c1 7c 10 88 80 00 	vmovups ymm1,YMMWORD PTR [r8+0x80]
  40b47f:	00 00 
  40b481:	c5 fc 28 b4 24 48 02 	vmovaps ymm6,YMMWORD PTR [rsp+0x248]
  40b488:	00 00 
  40b48a:	62 71 fd 28 6f 05 ac 	vmovdqa64 ymm8,YMMWORD PTR [rip+0x67ac]        # 411c40 <variants+0x520>
  40b491:	67 00 00 
  40b494:	c5 fc 29 84 24 a8 01 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm0
  40b49b:	00 00 
  40b49d:	62 f1 fd 28 6f 05 79 	vmovdqa64 ymm0,YMMWORD PTR [rip+0x6779]        # 411c20 <variants+0x500>
  40b4a4:	67 00 00 
  40b4a7:	62 b2 75 28 77 c3    	vpermi2ps ymm0,ymm1,ymm19
  40b4ad:	c4 e2 7d a8 b4 24 68 	vfmadd213ps ymm6,ymm0,YMMWORD PTR [rsp+0x168]
  40b4b4:	01 00 00 
  40b4b7:	62 e2 7d 28 a8 94 24 	vfmadd213ps ymm18,ymm0,YMMWORD PTR [rsp+0x148]
  40b4be:	48 01 00 00 
  40b4c2:	62 b2 3d 28 7f cb    	vpermt2ps ymm1,ymm8,ymm19
  40b4c8:	62 e2 7d 28 a8 b4 24 	vfmadd213ps ymm22,ymm0,YMMWORD PTR [rsp+0x268]
  40b4cf:	68 02 00 00 
  40b4d3:	62 e2 7d 28 a8 ac 24 	vfmadd213ps ymm21,ymm0,YMMWORD PTR [rsp+0x228]
  40b4da:	28 02 00 00 
  40b4de:	62 e2 7d 28 a8 a4 24 	vfmadd213ps ymm20,ymm0,YMMWORD PTR [rsp+0x1e8]
  40b4e5:	e8 01 00 00 
  40b4e9:	62 e1 7c 28 28 9c 24 	vmovaps ymm19,YMMWORD PTR [rsp+0x2c8]
  40b4f0:	c8 02 00 00 
  40b4f4:	62 e2 7d 28 a8 84 24 	vfmadd213ps ymm16,ymm0,YMMWORD PTR [rsp+0xe8]
  40b4fb:	e8 00 00 00 
  40b4ff:	c4 e2 4d 98 e9       	vfmadd132ps ymm5,ymm6,ymm1
  40b504:	62 e2 7d 28 a8 9c 24 	vfmadd213ps ymm19,ymm0,YMMWORD PTR [rsp+0x108]
  40b50b:	08 01 00 00 
  40b50f:	62 e2 75 28 b8 d4    	vfmadd231ps ymm18,ymm1,ymm4
  40b515:	62 f1 fd 28 6f 25 c1 	vmovdqa64 ymm4,YMMWORD PTR [rip+0x66c1]        # 411be0 <variants+0x4c0>
  40b51c:	66 00 00 
  40b51f:	c4 62 7d a8 bc 24 a8 	vfmadd213ps ymm15,ymm0,YMMWORD PTR [rsp+0xa8]
  40b526:	00 00 00 
  40b529:	62 e2 75 28 b8 c2    	vfmadd231ps ymm16,ymm1,ymm2
  40b52f:	c4 c2 7d 18 90 c0 00 	vbroadcastss ymm2,DWORD PTR [r8+0xc0]
  40b536:	00 00 
  40b538:	c4 e2 5d 16 c0       	vpermps ymm0,ymm4,ymm0
  40b53d:	c4 e3 7d 0c c2 80    	vblendps ymm0,ymm0,ymm2,0x80
  40b543:	c5 7c 29 ee          	vmovaps ymm6,ymm13
  40b547:	c4 e2 55 98 f0       	vfmadd132ps ymm6,ymm5,ymm0
  40b54c:	c5 7c 29 e5          	vmovaps ymm5,ymm12
  40b550:	62 e2 75 28 b8 b4 24 	vfmadd231ps ymm22,ymm1,YMMWORD PTR [rsp+0x2a8]
  40b557:	a8 02 00 00 
  40b55b:	62 e2 75 28 b8 a4 24 	vfmadd231ps ymm20,ymm1,YMMWORD PTR [rsp+0x288]
  40b562:	88 02 00 00 
  40b566:	62 f2 65 20 98 d9    	vfmadd132ps ymm3,ymm19,ymm1
  40b56c:	62 f2 6d 20 98 e8    	vfmadd132ps ymm5,ymm18,ymm0
  40b572:	62 e2 75 28 b8 ef    	vfmadd231ps ymm21,ymm1,ymm7
  40b578:	62 b2 05 28 98 c9    	vfmadd132ps ymm1,ymm15,ymm17
  40b57e:	62 91 7c 28 28 e7    	vmovaps ymm4,ymm31
  40b584:	c5 7c 29 f7          	vmovaps ymm7,ymm14
  40b588:	c4 41 7c 28 c3       	vmovaps ymm8,ymm11
  40b58d:	c5 fc 29 ac 24 a8 00 	vmovaps YMMWORD PTR [rsp+0xa8],ymm5
  40b594:	00 00 
  40b596:	62 f2 4d 20 98 e0    	vfmadd132ps ymm4,ymm22,ymm0
  40b59c:	62 f2 5d 20 98 f8    	vfmadd132ps ymm7,ymm20,ymm0
  40b5a2:	c4 62 65 98 c0       	vfmadd132ps ymm8,ymm3,ymm0
  40b5a7:	62 a1 7c 28 28 f7    	vmovaps ymm22,ymm23
  40b5ad:	c5 7c 29 d3          	vmovaps ymm3,ymm10
  40b5b1:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  40b5b5:	62 e2 55 20 98 f0    	vfmadd132ps ymm22,ymm21,ymm0
  40b5bb:	62 f2 7d 20 98 d8    	vfmadd132ps ymm3,ymm16,ymm0
  40b5c1:	c4 c2 75 98 e9       	vfmadd132ps ymm5,ymm1,ymm9
  40b5c6:	c5 fc 29 bc 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm7
  40b5cd:	00 00 
  40b5cf:	c4 c1 7c 10 51 20    	vmovups ymm2,YMMWORD PTR [r9+0x20]
  40b5d5:	c4 c1 7c 10 09       	vmovups ymm1,YMMWORD PTR [r9]
  40b5da:	62 f1 fd 28 6f 3d 5c 	vmovdqa64 ymm7,YMMWORD PTR [rip+0x665c]        # 411c40 <variants+0x520>
  40b5e1:	66 00 00 
  40b5e4:	62 f1 fd 28 6f 05 32 	vmovdqa64 ymm0,YMMWORD PTR [rip+0x6632]        # 411c20 <variants+0x500>
  40b5eb:	66 00 00 
  40b5ee:	c5 fc 29 a4 24 28 02 	vmovaps YMMWORD PTR [rsp+0x228],ymm4
  40b5f5:	00 00 
  40b5f7:	62 e1 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm22
  40b5fe:	e8 01 00 00 
  40b602:	c5 fc 29 b4 24 08 01 	vmovaps YMMWORD PTR [rsp+0x108],ymm6
  40b609:	00 00 
  40b60b:	c5 7c 29 44 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm8
  40b611:	c5 fc 29 6c 24 e8    	vmovaps YMMWORD PTR [rsp-0x18],ymm5
  40b617:	c5 fc 29 5c 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm3
  40b61d:	62 f2 75 28 77 c2    	vpermi2ps ymm0,ymm1,ymm2
  40b623:	62 f2 45 28 7f ca    	vpermt2ps ymm1,ymm7,ymm2
  40b629:	c4 e2 7d 18 7e f4    	vbroadcastss ymm7,DWORD PTR [rsi-0xc]
  40b62f:	c4 62 7d 18 58 f4    	vbroadcastss ymm11,DWORD PTR [rax-0xc]
  40b635:	62 e2 7d 28 18 79 fd 	vbroadcastss ymm23,DWORD PTR [rcx-0xc]
  40b63c:	c4 62 7d 18 73 f4    	vbroadcastss ymm14,DWORD PTR [rbx-0xc]
  40b642:	c5 fc 29 bc 24 c8 02 	vmovaps YMMWORD PTR [rsp+0x2c8],ymm7
  40b649:	00 00 
  40b64b:	c4 c2 7d 18 5b f4    	vbroadcastss ymm3,DWORD PTR [r11-0xc]
  40b651:	c4 62 7d 18 62 f4    	vbroadcastss ymm12,DWORD PTR [rdx-0xc]
  40b657:	c5 7c 28 ac 24 08 02 	vmovaps ymm13,YMMWORD PTR [rsp+0x208]
  40b65e:	00 00 
  40b660:	62 e1 7c 28 28 a4 24 	vmovaps ymm20,YMMWORD PTR [rsp+0x1c8]
  40b667:	c8 01 00 00 
  40b66b:	62 e1 7c 28 28 9c 24 	vmovaps ymm19,YMMWORD PTR [rsp+0x188]
  40b672:	88 01 00 00 
  40b676:	62 e1 7c 28 28 94 24 	vmovaps ymm18,YMMWORD PTR [rsp+0x128]
  40b67d:	28 01 00 00 
  40b681:	62 e1 7c 28 28 8c 24 	vmovaps ymm17,YMMWORD PTR [rsp+0xc8]
  40b688:	c8 00 00 00 
  40b68c:	62 e1 7c 28 28 84 24 	vmovaps ymm16,YMMWORD PTR [rsp+0x88]
  40b693:	88 00 00 00 
  40b697:	c5 fc 29 9c 24 a8 02 	vmovaps YMMWORD PTR [rsp+0x2a8],ymm3
  40b69e:	00 00 
  40b6a0:	c4 62 7d 18 57 f4    	vbroadcastss ymm10,DWORD PTR [rdi-0xc]
  40b6a6:	c4 42 7d 18 4a f4    	vbroadcastss ymm9,DWORD PTR [r10-0xc]
  40b6ac:	c5 7c 28 7c 24 68    	vmovaps ymm15,YMMWORD PTR [rsp+0x68]
  40b6b2:	62 e1 7c 28 28 ac 24 	vmovaps ymm21,YMMWORD PTR [rsp+0x48]
  40b6b9:	48 00 00 00 
  40b6bd:	c4 42 7d b8 eb       	vfmadd231ps ymm13,ymm0,ymm11
  40b6c2:	c4 e2 7d 18 57 f8    	vbroadcastss ymm2,DWORD PTR [rdi-0x8]
  40b6c8:	62 c2 7d 28 b8 e9    	vfmadd231ps ymm21,ymm0,ymm9
  40b6ce:	62 a2 7d 28 b8 e7    	vfmadd231ps ymm20,ymm0,ymm23
  40b6d4:	62 c2 7d 28 b8 de    	vfmadd231ps ymm19,ymm0,ymm14
  40b6da:	62 e2 7d 28 b8 d7    	vfmadd231ps ymm18,ymm0,ymm7
  40b6e0:	62 c2 7d 28 b8 cc    	vfmadd231ps ymm17,ymm0,ymm12
  40b6e6:	62 e2 7d 28 b8 c3    	vfmadd231ps ymm16,ymm0,ymm3
  40b6ec:	c4 42 7d b8 fa       	vfmadd231ps ymm15,ymm0,ymm10
  40b6f1:	c4 62 7d 18 40 f8    	vbroadcastss ymm8,DWORD PTR [rax-0x8]
  40b6f7:	c4 e2 7d 18 79 f8    	vbroadcastss ymm7,DWORD PTR [rcx-0x8]
  40b6fd:	c4 e2 7d 18 73 f8    	vbroadcastss ymm6,DWORD PTR [rbx-0x8]
  40b703:	c4 e2 7d 18 6e f8    	vbroadcastss ymm5,DWORD PTR [rsi-0x8]
  40b709:	c4 e2 7d 18 62 f8    	vbroadcastss ymm4,DWORD PTR [rdx-0x8]
  40b70f:	c4 c2 7d 18 5b f8    	vbroadcastss ymm3,DWORD PTR [r11-0x8]
  40b715:	c5 fc 29 94 24 88 02 	vmovaps YMMWORD PTR [rsp+0x288],ymm2
  40b71c:	00 00 
  40b71e:	62 c2 7d 28 18 72 fe 	vbroadcastss ymm22,DWORD PTR [r10-0x8]
  40b725:	c4 42 75 b8 e8       	vfmadd231ps ymm13,ymm1,ymm8
  40b72a:	62 e2 75 28 b8 d5    	vfmadd231ps ymm18,ymm1,ymm5
  40b730:	62 e2 75 28 b8 c3    	vfmadd231ps ymm16,ymm1,ymm3
  40b736:	c4 62 75 b8 fa       	vfmadd231ps ymm15,ymm1,ymm2
  40b73b:	62 61 fd 28 6f 3d 9b 	vmovdqa64 ymm31,YMMWORD PTR [rip+0x649b]        # 411be0 <variants+0x4c0>
  40b742:	64 00 00 
  40b745:	62 e2 75 28 b8 e7    	vfmadd231ps ymm20,ymm1,ymm7
  40b74b:	62 e2 75 28 b8 de    	vfmadd231ps ymm19,ymm1,ymm6
  40b751:	62 e2 75 28 b8 cc    	vfmadd231ps ymm17,ymm1,ymm4
  40b757:	62 b2 55 20 98 ce    	vfmadd132ps ymm1,ymm21,ymm22
  40b75d:	62 c2 7d 28 18 69 10 	vbroadcastss ymm21,DWORD PTR [r9+0x40]
  40b764:	62 f2 05 20 16 c0    	vpermps ymm0,ymm31,ymm0
  40b76a:	62 b1 7c 28 28 d5    	vmovaps ymm2,ymm21
  40b770:	62 e2 7d 28 18 68 ff 	vbroadcastss ymm21,DWORD PTR [rax-0x4]
  40b777:	c4 e3 7d 0c c2 80    	vblendps ymm0,ymm0,ymm2,0x80
  40b77d:	62 32 7d 28 b8 ed    	vfmadd231ps ymm13,ymm0,ymm21
  40b783:	4d 01 f0             	add    r8,r14
  40b786:	c5 7c 29 ac 24 68 02 	vmovaps YMMWORD PTR [rsp+0x268],ymm13
  40b78d:	00 00 
  40b78f:	c4 62 7d 18 69 fc    	vbroadcastss ymm13,DWORD PTR [rcx-0x4]
  40b795:	62 c2 7d 28 b8 e5    	vfmadd231ps ymm20,ymm0,ymm13
  40b79b:	62 e1 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x248],ymm20
  40b7a2:	48 02 00 00 
  40b7a6:	62 e2 7d 28 18 63 ff 	vbroadcastss ymm20,DWORD PTR [rbx-0x4]
  40b7ad:	62 a2 7d 28 b8 dc    	vfmadd231ps ymm19,ymm0,ymm20
  40b7b3:	62 e1 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x208],ymm19
  40b7ba:	08 02 00 00 
  40b7be:	62 e2 7d 28 18 5e ff 	vbroadcastss ymm19,DWORD PTR [rsi-0x4]
  40b7c5:	62 a2 7d 28 b8 d3    	vfmadd231ps ymm18,ymm0,ymm19
  40b7cb:	62 e1 7c 28 29 94 24 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm18
  40b7d2:	c8 01 00 00 
  40b7d6:	62 e2 7d 28 18 52 ff 	vbroadcastss ymm18,DWORD PTR [rdx-0x4]
  40b7dd:	62 a2 7d 28 b8 ca    	vfmadd231ps ymm17,ymm0,ymm18
  40b7e3:	62 e1 7c 28 29 8c 24 	vmovaps YMMWORD PTR [rsp+0x68],ymm17
  40b7ea:	68 00 00 00 
  40b7ee:	62 c2 7d 28 18 4b ff 	vbroadcastss ymm17,DWORD PTR [r11-0x4]
  40b7f5:	62 a2 7d 28 b8 c1    	vfmadd231ps ymm16,ymm0,ymm17
  40b7fb:	62 e1 7c 28 29 84 24 	vmovaps YMMWORD PTR [rsp+0xc8],ymm16
  40b802:	c8 00 00 00 
  40b806:	62 e2 7d 28 18 47 ff 	vbroadcastss ymm16,DWORD PTR [rdi-0x4]
  40b80d:	62 32 7d 28 b8 f8    	vfmadd231ps ymm15,ymm0,ymm16
  40b813:	c5 7c 29 bc 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm15
  40b81a:	00 00 
  40b81c:	c4 42 7d 18 7a fc    	vbroadcastss ymm15,DWORD PTR [r10-0x4]
  40b822:	c4 c2 75 98 c7       	vfmadd132ps ymm0,ymm1,ymm15
  40b827:	c5 fc 29 84 24 88 01 	vmovaps YMMWORD PTR [rsp+0x188],ymm0
  40b82e:	00 00 
  40b830:	62 41 7c 28 10 79 03 	vmovups ymm31,YMMWORD PTR [r9+0x60]
  40b837:	c4 c1 7c 10 49 40    	vmovups ymm1,YMMWORD PTR [r9+0x40]
  40b83d:	62 f1 fd 28 6f 15 f9 	vmovdqa64 ymm2,YMMWORD PTR [rip+0x63f9]        # 411c40 <variants+0x520>
  40b844:	63 00 00 
  40b847:	62 f1 fd 28 6f 05 cf 	vmovdqa64 ymm0,YMMWORD PTR [rip+0x63cf]        # 411c20 <variants+0x500>
  40b84e:	63 00 00 
  40b851:	62 92 75 28 77 c7    	vpermi2ps ymm0,ymm1,ymm31
  40b857:	62 92 6d 28 7f cf    	vpermt2ps ymm1,ymm2,ymm31
  40b85d:	62 61 7c 28 28 bc 24 	vmovaps ymm31,YMMWORD PTR [rsp+0x1a8]
  40b864:	a8 01 00 00 
  40b868:	62 22 7d 28 b8 ef    	vfmadd231ps ymm29,ymm0,ymm23
  40b86e:	62 42 7d 28 b8 f9    	vfmadd231ps ymm31,ymm0,ymm9
  40b874:	62 42 7d 28 b8 e6    	vfmadd231ps ymm28,ymm0,ymm14
  40b87a:	62 62 7d 28 b8 9c 24 	vfmadd231ps ymm27,ymm0,YMMWORD PTR [rsp+0x2c8]
  40b881:	c8 02 00 00 
  40b885:	62 42 7d 28 b8 d4    	vfmadd231ps ymm26,ymm0,ymm12
  40b88b:	62 62 7d 28 b8 8c 24 	vfmadd231ps ymm25,ymm0,YMMWORD PTR [rsp+0x2a8]
  40b892:	a8 02 00 00 
  40b896:	62 42 7d 28 b8 c2    	vfmadd231ps ymm24,ymm0,ymm10
  40b89c:	62 42 7d 28 b8 f3    	vfmadd231ps ymm30,ymm0,ymm11
  40b8a2:	62 62 75 28 b8 dd    	vfmadd231ps ymm27,ymm1,ymm5
  40b8a8:	62 62 75 28 b8 ef    	vfmadd231ps ymm29,ymm1,ymm7
  40b8ae:	62 62 75 28 b8 cb    	vfmadd231ps ymm25,ymm1,ymm3
  40b8b4:	62 62 75 28 b8 84 24 	vfmadd231ps ymm24,ymm1,YMMWORD PTR [rsp+0x288]
  40b8bb:	88 02 00 00 
  40b8bf:	62 42 75 28 b8 f0    	vfmadd231ps ymm30,ymm1,ymm8
  40b8c5:	62 62 75 28 b8 e6    	vfmadd231ps ymm28,ymm1,ymm6
  40b8cb:	62 62 75 28 b8 d4    	vfmadd231ps ymm26,ymm1,ymm4
  40b8d1:	62 b2 05 20 98 ce    	vfmadd132ps ymm1,ymm31,ymm22
  40b8d7:	62 f1 fd 28 6f 15 ff 	vmovdqa64 ymm2,YMMWORD PTR [rip+0x62ff]        # 411be0 <variants+0x4c0>
  40b8de:	62 00 00 
  40b8e1:	62 42 7d 28 18 79 20 	vbroadcastss ymm31,DWORD PTR [r9+0x80]
  40b8e8:	c4 e2 6d 16 c0       	vpermps ymm0,ymm2,ymm0
  40b8ed:	62 91 7c 28 28 d7    	vmovaps ymm2,ymm31
  40b8f3:	c4 e3 7d 0c c2 80    	vblendps ymm0,ymm0,ymm2,0x80
  40b8f9:	62 22 7d 28 b8 d2    	vfmadd231ps ymm26,ymm0,ymm18
  40b8ff:	62 22 7d 28 b8 c9    	vfmadd231ps ymm25,ymm0,ymm17
  40b905:	62 22 7d 28 b8 c0    	vfmadd231ps ymm24,ymm0,ymm16
  40b90b:	62 22 7d 28 b8 f5    	vfmadd231ps ymm30,ymm0,ymm21
  40b911:	62 42 7d 28 b8 ed    	vfmadd231ps ymm29,ymm0,ymm13
  40b917:	62 22 7d 28 b8 e4    	vfmadd231ps ymm28,ymm0,ymm20
  40b91d:	62 22 7d 28 b8 db    	vfmadd231ps ymm27,ymm0,ymm19
  40b923:	c4 c2 75 98 c7       	vfmadd132ps ymm0,ymm1,ymm15
  40b928:	62 61 7c 28 29 94 24 	vmovaps YMMWORD PTR [rsp+0x88],ymm26
  40b92f:	88 00 00 00 
  40b933:	c4 c1 7c 10 89 a0 00 	vmovups ymm1,YMMWORD PTR [r9+0xa0]
  40b93a:	00 00 
  40b93c:	62 61 7c 28 29 84 24 	vmovaps YMMWORD PTR [rsp+0x148],ymm24
  40b943:	48 01 00 00 
  40b947:	62 61 fd 28 6f 15 ef 	vmovdqa64 ymm26,YMMWORD PTR [rip+0x62ef]        # 411c40 <variants+0x520>
  40b94e:	62 00 00 
  40b951:	c5 fc 29 84 24 a8 01 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm0
  40b958:	00 00 
  40b95a:	62 61 fd 28 6f 05 bc 	vmovdqa64 ymm24,YMMWORD PTR [rip+0x62bc]        # 411c20 <variants+0x500>
  40b961:	62 00 00 
  40b964:	c4 c1 7c 10 81 80 00 	vmovups ymm0,YMMWORD PTR [r9+0x80]
  40b96b:	00 00 
  40b96d:	62 61 7c 28 29 8c 24 	vmovaps YMMWORD PTR [rsp+0xe8],ymm25
  40b974:	e8 00 00 00 
  40b978:	62 62 7d 28 77 c1    	vpermi2ps ymm24,ymm0,ymm1
  40b97e:	62 61 7c 28 28 bc 24 	vmovaps ymm31,YMMWORD PTR [rsp+0x228]
  40b985:	28 02 00 00 
  40b989:	62 f2 2d 20 7f c1    	vpermt2ps ymm0,ymm26,ymm1
  40b98f:	62 61 7c 28 28 8c 24 	vmovaps ymm25,YMMWORD PTR [rsp+0x2c8]
  40b996:	c8 02 00 00 
  40b99a:	62 61 7c 28 28 94 24 	vmovaps ymm26,YMMWORD PTR [rsp+0x2a8]
  40b9a1:	a8 02 00 00 
  40b9a5:	62 e2 3d 20 a8 bc 24 	vfmadd213ps ymm23,ymm24,YMMWORD PTR [rsp+0x1e8]
  40b9ac:	e8 01 00 00 
  40b9b0:	62 72 3d 20 a8 b4 24 	vfmadd213ps ymm14,ymm24,YMMWORD PTR [rsp+0x168]
  40b9b7:	68 01 00 00 
  40b9bb:	62 62 3d 20 a8 8c 24 	vfmadd213ps ymm25,ymm24,YMMWORD PTR [rsp+0x108]
  40b9c2:	08 01 00 00 
  40b9c6:	62 72 3d 20 a8 a4 24 	vfmadd213ps ymm12,ymm24,YMMWORD PTR [rsp+0xa8]
  40b9cd:	a8 00 00 00 
  40b9d1:	62 62 3d 20 a8 94 24 	vfmadd213ps ymm26,ymm24,YMMWORD PTR [rsp+0x28]
  40b9d8:	28 00 00 00 
  40b9dc:	62 72 3d 20 a8 94 24 	vfmadd213ps ymm10,ymm24,YMMWORD PTR [rsp+0x8]
  40b9e3:	08 00 00 00 
  40b9e7:	62 72 3d 20 a8 8c 24 	vfmadd213ps ymm9,ymm24,YMMWORD PTR [rsp-0x18]
  40b9ee:	e8 ff ff ff 
  40b9f2:	62 42 3d 20 b8 fb    	vfmadd231ps ymm31,ymm24,ymm11
  40b9f8:	62 e2 7d 28 b8 ff    	vfmadd231ps ymm23,ymm0,ymm7
  40b9fe:	c4 62 7d b8 f6       	vfmadd231ps ymm14,ymm0,ymm6
  40ba03:	c4 62 7d b8 94 24 88 	vfmadd231ps ymm10,ymm0,YMMWORD PTR [rsp+0x288]
  40ba0a:	02 00 00 
  40ba0d:	62 f2 35 20 98 e8    	vfmadd132ps ymm5,ymm25,ymm0
  40ba13:	62 72 05 20 98 c0    	vfmadd132ps ymm8,ymm31,ymm0
  40ba19:	c4 62 7d b8 e4       	vfmadd231ps ymm12,ymm0,ymm4
  40ba1e:	62 f2 2d 20 98 d8    	vfmadd132ps ymm3,ymm26,ymm0
  40ba24:	62 b2 35 28 98 c6    	vfmadd132ps ymm0,ymm9,ymm22
  40ba2a:	62 e1 fd 28 6f 35 ac 	vmovdqa64 ymm22,YMMWORD PTR [rip+0x61ac]        # 411be0 <variants+0x4c0>
  40ba31:	61 00 00 
  40ba34:	c4 c2 7d 18 89 c0 00 	vbroadcastss ymm1,DWORD PTR [r9+0xc0]
  40ba3b:	00 00 
  40ba3d:	62 92 4d 20 16 d0    	vpermps ymm2,ymm22,ymm24
  40ba43:	c4 e3 6d 0c d1 80    	vblendps ymm2,ymm2,ymm1,0x80
  40ba49:	62 e2 3d 28 98 ea    	vfmadd132ps ymm21,ymm8,ymm2
  40ba4f:	62 72 45 20 98 ea    	vfmadd132ps ymm13,ymm23,ymm2
  40ba55:	62 e2 0d 28 98 e2    	vfmadd132ps ymm20,ymm14,ymm2
  40ba5b:	62 e2 55 28 98 da    	vfmadd132ps ymm19,ymm5,ymm2
  40ba61:	62 e2 1d 28 98 d2    	vfmadd132ps ymm18,ymm12,ymm2
  40ba67:	62 e2 65 28 98 ca    	vfmadd132ps ymm17,ymm3,ymm2
  40ba6d:	62 e2 2d 28 98 c2    	vfmadd132ps ymm16,ymm10,ymm2
  40ba73:	c4 c2 7d 98 d7       	vfmadd132ps ymm2,ymm0,ymm15
  40ba78:	62 e1 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x288],ymm21
  40ba7f:	88 02 00 00 
  40ba83:	4d 01 f1             	add    r9,r14
  40ba86:	c5 7c 29 ac 24 28 02 	vmovaps YMMWORD PTR [rsp+0x228],ymm13
  40ba8d:	00 00 
  40ba8f:	62 e1 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm20
  40ba96:	e8 01 00 00 
  40ba9a:	62 e1 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x48],ymm19
  40baa1:	48 00 00 00 
  40baa5:	62 e1 7c 28 29 94 24 	vmovaps YMMWORD PTR [rsp+0xa8],ymm18
  40baac:	a8 00 00 00 
  40bab0:	62 e1 7c 28 29 8c 24 	vmovaps YMMWORD PTR [rsp+0x108],ymm17
  40bab7:	08 01 00 00 
  40babb:	62 e1 7c 28 29 84 24 	vmovaps YMMWORD PTR [rsp+0x168],ymm16
  40bac2:	68 01 00 00 
  40bac6:	c5 fc 29 54 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm2
  40bacc:	49 39 c7             	cmp    r15,rax
  40bacf:	0f 85 8b f1 ff ff    	jne    40ac60 <vlreuse_o8_v3+0x200>
  40bad5:	62 01 7c 28 28 fe    	vmovaps ymm31,ymm30
  40badb:	62 01 7c 28 28 f5    	vmovaps ymm30,ymm29
  40bae1:	62 01 7c 28 28 ec    	vmovaps ymm29,ymm28
  40bae7:	62 01 7c 28 28 e3    	vmovaps ymm28,ymm27
  40baed:	62 61 7c 28 28 9c 24 	vmovaps ymm27,YMMWORD PTR [rsp+0x268]
  40baf4:	68 02 00 00 
  40baf8:	62 41 7c 28 11 75 04 	vmovups YMMWORD PTR [r13+0x80],ymm30
  40baff:	62 41 7c 28 11 5d 00 	vmovups YMMWORD PTR [r13+0x0],ymm27
  40bb06:	62 61 7c 28 28 9c 24 	vmovaps ymm27,YMMWORD PTR [rsp+0x288]
  40bb0d:	88 02 00 00 
  40bb11:	62 61 7c 28 28 b4 24 	vmovaps ymm30,YMMWORD PTR [rsp+0x228]
  40bb18:	28 02 00 00 
  40bb1c:	62 41 7c 28 11 5d 02 	vmovups YMMWORD PTR [r13+0x40],ymm27
  40bb23:	62 41 7c 28 11 6d 07 	vmovups YMMWORD PTR [r13+0xe0],ymm29
  40bb2a:	62 61 7c 28 28 9c 24 	vmovaps ymm27,YMMWORD PTR [rsp+0x248]
  40bb31:	48 02 00 00 
  40bb35:	62 61 7c 28 28 ac 24 	vmovaps ymm29,YMMWORD PTR [rsp+0x1e8]
  40bb3c:	e8 01 00 00 
  40bb40:	62 41 7c 28 11 65 0a 	vmovups YMMWORD PTR [r13+0x140],ymm28
  40bb47:	62 61 7c 28 28 a4 24 	vmovaps ymm28,YMMWORD PTR [rsp+0x48]
  40bb4e:	48 00 00 00 
  40bb52:	62 41 7c 28 11 5d 03 	vmovups YMMWORD PTR [r13+0x60],ymm27
  40bb59:	62 41 7c 28 11 75 05 	vmovups YMMWORD PTR [r13+0xa0],ymm30
  40bb60:	62 41 7c 28 11 6d 08 	vmovups YMMWORD PTR [r13+0x100],ymm29
  40bb67:	62 61 7c 28 28 b4 24 	vmovaps ymm30,YMMWORD PTR [rsp+0x208]
  40bb6e:	08 02 00 00 
  40bb72:	62 61 7c 28 28 ac 24 	vmovaps ymm29,YMMWORD PTR [rsp+0x1c8]
  40bb79:	c8 01 00 00 
  40bb7d:	62 41 7c 28 11 65 0b 	vmovups YMMWORD PTR [r13+0x160],ymm28
  40bb84:	62 61 7c 28 28 9c 24 	vmovaps ymm27,YMMWORD PTR [rsp+0x88]
  40bb8b:	88 00 00 00 
  40bb8f:	62 61 7c 28 28 a4 24 	vmovaps ymm28,YMMWORD PTR [rsp+0x68]
  40bb96:	68 00 00 00 
  40bb9a:	62 41 7c 28 11 75 06 	vmovups YMMWORD PTR [r13+0xc0],ymm30
  40bba1:	62 41 7c 28 11 6d 09 	vmovups YMMWORD PTR [r13+0x120],ymm29
  40bba8:	62 41 7c 28 11 65 0c 	vmovups YMMWORD PTR [r13+0x180],ymm28
  40bbaf:	62 41 7c 28 11 5d 0d 	vmovups YMMWORD PTR [r13+0x1a0],ymm27
  40bbb6:	62 61 7c 28 28 ac 24 	vmovaps ymm29,YMMWORD PTR [rsp+0xc8]
  40bbbd:	c8 00 00 00 
  40bbc1:	62 61 7c 28 28 b4 24 	vmovaps ymm30,YMMWORD PTR [rsp+0xe8]
  40bbc8:	e8 00 00 00 
  40bbcc:	62 61 7c 28 28 9c 24 	vmovaps ymm27,YMMWORD PTR [rsp+0x108]
  40bbd3:	08 01 00 00 
  40bbd7:	62 61 7c 28 28 a4 24 	vmovaps ymm28,YMMWORD PTR [rsp+0xa8]
  40bbde:	a8 00 00 00 
  40bbe2:	62 41 7c 28 11 6d 0f 	vmovups YMMWORD PTR [r13+0x1e0],ymm29
  40bbe9:	62 41 7c 28 11 75 10 	vmovups YMMWORD PTR [r13+0x200],ymm30
  40bbf0:	62 41 7c 28 11 5d 11 	vmovups YMMWORD PTR [r13+0x220],ymm27
  40bbf7:	62 41 7c 28 11 7d 01 	vmovups YMMWORD PTR [r13+0x20],ymm31
  40bbfe:	62 41 7c 28 11 65 0e 	vmovups YMMWORD PTR [r13+0x1c0],ymm28
  40bc05:	62 61 7c 28 28 a4 24 	vmovaps ymm28,YMMWORD PTR [rsp+0x128]
  40bc0c:	28 01 00 00 
  40bc10:	62 61 7c 28 28 ac 24 	vmovaps ymm29,YMMWORD PTR [rsp+0x148]
  40bc17:	48 01 00 00 
  40bc1b:	62 41 7c 28 11 65 12 	vmovups YMMWORD PTR [r13+0x240],ymm28
  40bc22:	62 41 7c 28 11 6d 13 	vmovups YMMWORD PTR [r13+0x260],ymm29
  40bc29:	62 61 7c 28 28 b4 24 	vmovaps ymm30,YMMWORD PTR [rsp+0x168]
  40bc30:	68 01 00 00 
  40bc34:	62 61 7c 28 28 9c 24 	vmovaps ymm27,YMMWORD PTR [rsp+0x188]
  40bc3b:	88 01 00 00 
  40bc3f:	62 61 7c 28 28 a4 24 	vmovaps ymm28,YMMWORD PTR [rsp+0x1a8]
  40bc46:	a8 01 00 00 
  40bc4a:	62 61 7c 28 28 ac 24 	vmovaps ymm29,YMMWORD PTR [rsp+0x28]
  40bc51:	28 00 00 00 
  40bc55:	48 8b 44 24 b8       	mov    rax,QWORD PTR [rsp-0x48]
  40bc5a:	62 41 7c 28 11 75 14 	vmovups YMMWORD PTR [r13+0x280],ymm30
  40bc61:	62 41 7c 28 11 5d 15 	vmovups YMMWORD PTR [r13+0x2a0],ymm27
  40bc68:	62 41 7c 28 11 65 16 	vmovups YMMWORD PTR [r13+0x2c0],ymm28
  40bc6f:	62 41 7c 28 11 6d 17 	vmovups YMMWORD PTR [r13+0x2e0],ymm29
  40bc76:	49 81 c5 00 03 00 00 	add    r13,0x300
  40bc7d:	48 01 44 24 d0       	add    QWORD PTR [rsp-0x30],rax
  40bc82:	48 01 44 24 d8       	add    QWORD PTR [rsp-0x28],rax
  40bc87:	48 01 44 24 e0       	add    QWORD PTR [rsp-0x20],rax
  40bc8c:	49 01 c7             	add    r15,rax
  40bc8f:	4c 39 6c 24 c8       	cmp    QWORD PTR [rsp-0x38],r13
  40bc94:	0f 85 86 ee ff ff    	jne    40ab20 <vlreuse_o8_v3+0xc0>
  40bc9a:	c5 f8 77             	vzeroupper 
  40bc9d:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  40bca1:	5b                   	pop    rbx
  40bca2:	41 5c                	pop    r12
  40bca4:	41 5d                	pop    r13
  40bca6:	41 5e                	pop    r14
  40bca8:	41 5f                	pop    r15
  40bcaa:	5d                   	pop    rbp
  40bcab:	c3                   	ret    
  40bcac:	62 01 1c 00 57 e4    	vxorps xmm28,xmm28,xmm28
  40bcb2:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x28],ymm28
  40bcb9:	28 00 00 00 
  40bcbd:	62 01 7c 28 28 ec    	vmovaps ymm29,ymm28
  40bcc3:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm28
  40bcca:	a8 01 00 00 
  40bcce:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x188],ymm28
  40bcd5:	88 01 00 00 
  40bcd9:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x168],ymm28
  40bce0:	68 01 00 00 
  40bce4:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x148],ymm28
  40bceb:	48 01 00 00 
  40bcef:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x128],ymm28
  40bcf6:	28 01 00 00 
  40bcfa:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x108],ymm28
  40bd01:	08 01 00 00 
  40bd05:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0xe8],ymm28
  40bd0c:	e8 00 00 00 
  40bd10:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0xc8],ymm28
  40bd17:	c8 00 00 00 
  40bd1b:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0xa8],ymm28
  40bd22:	a8 00 00 00 
  40bd26:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x88],ymm28
  40bd2d:	88 00 00 00 
  40bd31:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x68],ymm28
  40bd38:	68 00 00 00 
  40bd3c:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x48],ymm28
  40bd43:	48 00 00 00 
  40bd47:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm28
  40bd4e:	c8 01 00 00 
  40bd52:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm28
  40bd59:	e8 01 00 00 
  40bd5d:	62 01 7c 28 28 f4    	vmovaps ymm30,ymm28
  40bd63:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x208],ymm28
  40bd6a:	08 02 00 00 
  40bd6e:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x228],ymm28
  40bd75:	28 02 00 00 
  40bd79:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x248],ymm28
  40bd80:	48 02 00 00 
  40bd84:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x288],ymm28
  40bd8b:	88 02 00 00 
  40bd8f:	62 01 7c 28 28 fc    	vmovaps ymm31,ymm28
  40bd95:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x268],ymm28
  40bd9c:	68 02 00 00 
  40bda0:	e9 48 fd ff ff       	jmp    40baed <vlreuse_o8_v3+0x108d>
  40bda5:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40bdac:	00 00 00 00 

000000000040bdb0 <vlreuse_o16_v1>:
  40bdb0:	55                   	push   rbp
  40bdb1:	48 89 e5             	mov    rbp,rsp
  40bdb4:	41 57                	push   r15
  40bdb6:	41 56                	push   r14
  40bdb8:	41 55                	push   r13
  40bdba:	41 54                	push   r12
  40bdbc:	53                   	push   rbx
  40bdbd:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
  40bdc1:	48 83 ec 28          	sub    rsp,0x28
  40bdc5:	48 89 7c 24 a0       	mov    QWORD PTR [rsp-0x60],rdi
  40bdca:	89 4c 24 c4          	mov    DWORD PTR [rsp-0x3c],ecx
  40bdce:	45 85 c0             	test   r8d,r8d
  40bdd1:	0f 8e 86 0a 00 00    	jle    40c85d <vlreuse_o16_v1+0xaad>
  40bdd7:	89 cb                	mov    ebx,ecx
  40bdd9:	48 63 c3             	movsxd rax,ebx
  40bddc:	48 89 d1             	mov    rcx,rdx
  40bddf:	48 89 54 24 d0       	mov    QWORD PTR [rsp-0x30],rdx
  40bde4:	48 8d 14 c0          	lea    rdx,[rax+rax*8]
  40bde8:	48 89 d0             	mov    rax,rdx
  40bdeb:	48 c1 e0 06          	shl    rax,0x6
  40bdef:	48 89 44 24 b8       	mov    QWORD PTR [rsp-0x48],rax
  40bdf4:	8d 43 ff             	lea    eax,[rbx-0x1]
  40bdf7:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  40bdfb:	48 8d 44 86 24       	lea    rax,[rsi+rax*4+0x24]
  40be00:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  40be05:	41 8d 40 ff          	lea    eax,[r8-0x1]
  40be09:	c1 e8 04             	shr    eax,0x4
  40be0c:	48 c1 e0 09          	shl    rax,0x9
  40be10:	48 8d 84 01 00 02 00 	lea    rax,[rcx+rax*1+0x200]
  40be17:	00 
  40be18:	48 89 44 24 c8       	mov    QWORD PTR [rsp-0x38],rax
  40be1d:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  40be21:	4d 63 c9             	movsxd r9,r9d
  40be24:	48 c1 e0 02          	shl    rax,0x2
  40be28:	4c 0f af c8          	imul   r9,rax
  40be2c:	48 89 74 24 d8       	mov    QWORD PTR [rsp-0x28],rsi
  40be31:	48 8d 34 95 00 00 00 	lea    rsi,[rdx*4+0x0]
  40be38:	00 
  40be39:	48 89 74 24 98       	mov    QWORD PTR [rsp-0x68],rsi
  40be3e:	48 8d 34 07          	lea    rsi,[rdi+rax*1]
  40be42:	48 01 f0             	add    rax,rsi
  40be45:	4c 89 4c 24 e0       	mov    QWORD PTR [rsp-0x20],r9
  40be4a:	48 89 74 24 a8       	mov    QWORD PTR [rsp-0x58],rsi
  40be4f:	48 89 44 24 b0       	mov    QWORD PTR [rsp-0x50],rax
  40be54:	62 71 fd 28 6f 3d c2 	vmovdqa64 ymm15,YMMWORD PTR [rip+0x5dc2]        # 411c20 <variants+0x500>
  40be5b:	5d 00 00 
  40be5e:	62 71 fd 28 6f 35 d8 	vmovdqa64 ymm14,YMMWORD PTR [rip+0x5dd8]        # 411c40 <variants+0x520>
  40be65:	5d 00 00 
  40be68:	62 71 fd 28 6f 2d 6e 	vmovdqa64 ymm13,YMMWORD PTR [rip+0x5d6e]        # 411be0 <variants+0x4c0>
  40be6f:	5d 00 00 
  40be72:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40be79:	00 00 00 00 
  40be7d:	0f 1f 00             	nop    DWORD PTR [rax]
  40be80:	8b 44 24 c4          	mov    eax,DWORD PTR [rsp-0x3c]
  40be84:	85 c0                	test   eax,eax
  40be86:	0f 8e e0 09 00 00    	jle    40c86c <vlreuse_o16_v1+0xabc>
  40be8c:	48 8b 4c 24 98       	mov    rcx,QWORD PTR [rsp-0x68]
  40be91:	4c 8b 74 24 d8       	mov    r14,QWORD PTR [rsp-0x28]
  40be96:	48 8b 44 24 a0       	mov    rax,QWORD PTR [rsp-0x60]
  40be9b:	49 01 ce             	add    r14,rcx
  40be9e:	4d 8d 2c 0e          	lea    r13,[r14+rcx*1]
  40bea2:	4d 8d 64 0d 00       	lea    r12,[r13+rcx*1+0x0]
  40bea7:	49 8d 1c 0c          	lea    rbx,[r12+rcx*1]
  40beab:	4c 8d 3c 0b          	lea    r15,[rbx+rcx*1]
  40beaf:	4c 89 7c 24 20       	mov    QWORD PTR [rsp+0x20],r15
  40beb4:	49 01 cf             	add    r15,rcx
  40beb7:	4d 8d 1c 0f          	lea    r11,[r15+rcx*1]
  40bebb:	4d 8d 14 0b          	lea    r10,[r11+rcx*1]
  40bebf:	4d 8d 0c 0a          	lea    r9,[r10+rcx*1]
  40bec3:	4d 8d 04 09          	lea    r8,[r9+rcx*1]
  40bec7:	49 8d 3c 08          	lea    rdi,[r8+rcx*1]
  40becb:	48 8d 34 0f          	lea    rsi,[rdi+rcx*1]
  40becf:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  40bed4:	48 89 c8             	mov    rax,rcx
  40bed7:	48 8d 0c 0e          	lea    rcx,[rsi+rcx*1]
  40bedb:	48 8d 14 01          	lea    rdx,[rcx+rax*1]
  40bedf:	48 01 d0             	add    rax,rdx
  40bee2:	48 89 44 24 f0       	mov    QWORD PTR [rsp-0x10],rax
  40bee7:	48 8b 44 24 b0       	mov    rax,QWORD PTR [rsp-0x50]
  40beec:	48 89 54 24 18       	mov    QWORD PTR [rsp+0x18],rdx
  40bef1:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
  40bef6:	48 8b 44 24 a8       	mov    rax,QWORD PTR [rsp-0x58]
  40befb:	48 89 4c 24 10       	mov    QWORD PTR [rsp+0x10],rcx
  40bf00:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  40bf04:	48 89 04 24          	mov    QWORD PTR [rsp],rax
  40bf08:	48 8b 44 24 d8       	mov    rax,QWORD PTR [rsp-0x28]
  40bf0d:	62 e1 7c 28 28 e0    	vmovaps ymm20,ymm0
  40bf13:	62 e1 7c 28 28 d8    	vmovaps ymm19,ymm0
  40bf19:	62 e1 7c 28 28 d0    	vmovaps ymm18,ymm0
  40bf1f:	62 e1 7c 28 28 c8    	vmovaps ymm17,ymm0
  40bf25:	62 e1 7c 28 28 c0    	vmovaps ymm16,ymm0
  40bf2b:	c5 7c 28 e0          	vmovaps ymm12,ymm0
  40bf2f:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  40bf33:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  40bf37:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  40bf3b:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  40bf3f:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  40bf43:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  40bf47:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  40bf4b:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  40bf4f:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  40bf53:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40bf5a:	00 00 00 00 
  40bf5e:	66 90                	xchg   ax,ax
  40bf60:	48 8b 54 24 f8       	mov    rdx,QWORD PTR [rsp-0x8]
  40bf65:	48 8b 4c 24 f0       	mov    rcx,QWORD PTR [rsp-0x10]
  40bf6a:	c5 fc 10 12          	vmovups ymm2,YMMWORD PTR [rdx]
  40bf6e:	62 e1 7c 28 10 6a 01 	vmovups ymm21,YMMWORD PTR [rdx+0x20]
  40bf75:	c5 fc 28 ca          	vmovaps ymm1,ymm2
  40bf79:	62 b2 05 28 7f cd    	vpermt2ps ymm1,ymm15,ymm21
  40bf7f:	62 b2 0d 28 7f d5    	vpermt2ps ymm2,ymm14,ymm21
  40bf85:	62 e2 7d 28 18 28    	vbroadcastss ymm21,DWORD PTR [rax]
  40bf8b:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
  40bf90:	62 b2 75 28 b8 dd    	vfmadd231ps ymm3,ymm1,ymm21
  40bf96:	62 c2 7d 28 18 2e    	vbroadcastss ymm21,DWORD PTR [r14]
  40bf9c:	62 42 7d 28 18 46 01 	vbroadcastss ymm24,DWORD PTR [r14+0x4]
  40bfa3:	62 b2 75 28 b8 e5    	vfmadd231ps ymm4,ymm1,ymm21
  40bfa9:	62 c2 7d 28 18 6d 00 	vbroadcastss ymm21,DWORD PTR [r13+0x0]
  40bfb0:	62 c2 7d 28 18 7d 01 	vbroadcastss ymm23,DWORD PTR [r13+0x4]
  40bfb7:	62 b2 75 28 b8 ed    	vfmadd231ps ymm5,ymm1,ymm21
  40bfbd:	62 c2 7d 28 18 2c 24 	vbroadcastss ymm21,DWORD PTR [r12]
  40bfc4:	62 92 6d 28 b8 e0    	vfmadd231ps ymm4,ymm2,ymm24
  40bfca:	62 b2 75 28 b8 f5    	vfmadd231ps ymm6,ymm1,ymm21
  40bfd0:	62 e2 7d 28 18 2b    	vbroadcastss ymm21,DWORD PTR [rbx]
  40bfd6:	62 b2 6d 28 b8 ef    	vfmadd231ps ymm5,ymm2,ymm23
  40bfdc:	62 b2 75 28 b8 fd    	vfmadd231ps ymm7,ymm1,ymm21
  40bfe2:	62 e2 7d 28 18 2a    	vbroadcastss ymm21,DWORD PTR [rdx]
  40bfe8:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
  40bfed:	62 32 75 28 b8 c5    	vfmadd231ps ymm8,ymm1,ymm21
  40bff3:	62 c2 7d 28 18 2f    	vbroadcastss ymm21,DWORD PTR [r15]
  40bff9:	48 83 c0 24          	add    rax,0x24
  40bffd:	62 32 75 28 b8 cd    	vfmadd231ps ymm9,ymm1,ymm21
  40c003:	62 c2 7d 28 18 2b    	vbroadcastss ymm21,DWORD PTR [r11]
  40c009:	49 83 c6 24          	add    r14,0x24
  40c00d:	62 32 75 28 b8 d5    	vfmadd231ps ymm10,ymm1,ymm21
  40c013:	62 c2 7d 28 18 2a    	vbroadcastss ymm21,DWORD PTR [r10]
  40c019:	49 83 c5 24          	add    r13,0x24
  40c01d:	62 32 75 28 b8 dd    	vfmadd231ps ymm11,ymm1,ymm21
  40c023:	62 c2 7d 28 18 29    	vbroadcastss ymm21,DWORD PTR [r9]
  40c029:	49 83 c4 24          	add    r12,0x24
  40c02d:	62 32 75 28 b8 e5    	vfmadd231ps ymm12,ymm1,ymm21
  40c033:	62 c2 7d 28 18 28    	vbroadcastss ymm21,DWORD PTR [r8]
  40c039:	48 83 c3 24          	add    rbx,0x24
  40c03d:	62 a2 75 28 b8 c5    	vfmadd231ps ymm16,ymm1,ymm21
  40c043:	62 e2 7d 28 18 2f    	vbroadcastss ymm21,DWORD PTR [rdi]
  40c049:	49 83 c7 24          	add    r15,0x24
  40c04d:	62 a2 75 28 b8 cd    	vfmadd231ps ymm17,ymm1,ymm21
  40c053:	62 e2 7d 28 18 2e    	vbroadcastss ymm21,DWORD PTR [rsi]
  40c059:	49 83 c3 24          	add    r11,0x24
  40c05d:	62 a2 75 28 b8 d5    	vfmadd231ps ymm18,ymm1,ymm21
  40c063:	62 e2 7d 28 18 2a    	vbroadcastss ymm21,DWORD PTR [rdx]
  40c069:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
  40c06e:	62 a2 75 28 b8 dd    	vfmadd231ps ymm19,ymm1,ymm21
  40c074:	62 e2 7d 28 18 29    	vbroadcastss ymm21,DWORD PTR [rcx]
  40c07a:	62 e2 7d 28 18 32    	vbroadcastss ymm22,DWORD PTR [rdx]
  40c080:	62 b2 75 28 b8 c5    	vfmadd231ps ymm0,ymm1,ymm21
  40c086:	62 e2 7d 28 18 68 f8 	vbroadcastss ymm21,DWORD PTR [rax-0x20]
  40c08d:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
  40c092:	62 b2 6d 28 b8 dd    	vfmadd231ps ymm3,ymm2,ymm21
  40c098:	62 c2 7d 28 18 6c 24 	vbroadcastss ymm21,DWORD PTR [r12-0x20]
  40c09f:	f8 
  40c0a0:	62 a2 75 28 b8 e6    	vfmadd231ps ymm20,ymm1,ymm22
  40c0a6:	62 b2 6d 28 b8 f5    	vfmadd231ps ymm6,ymm2,ymm21
  40c0ac:	62 e2 7d 28 18 6b f8 	vbroadcastss ymm21,DWORD PTR [rbx-0x20]
  40c0b3:	c4 e2 15 16 c9       	vpermps ymm1,ymm13,ymm1
  40c0b8:	62 b2 6d 28 b8 fd    	vfmadd231ps ymm7,ymm2,ymm21
  40c0be:	62 e2 7d 28 18 6a 01 	vbroadcastss ymm21,DWORD PTR [rdx+0x4]
  40c0c5:	49 83 c2 24          	add    r10,0x24
  40c0c9:	62 32 6d 28 b8 c5    	vfmadd231ps ymm8,ymm2,ymm21
  40c0cf:	62 c2 7d 28 18 6f f8 	vbroadcastss ymm21,DWORD PTR [r15-0x20]
  40c0d6:	49 83 c1 24          	add    r9,0x24
  40c0da:	62 32 6d 28 b8 cd    	vfmadd231ps ymm9,ymm2,ymm21
  40c0e0:	62 c2 7d 28 18 6b f8 	vbroadcastss ymm21,DWORD PTR [r11-0x20]
  40c0e7:	49 83 c0 24          	add    r8,0x24
  40c0eb:	62 32 6d 28 b8 d5    	vfmadd231ps ymm10,ymm2,ymm21
  40c0f1:	62 c2 7d 28 18 6a f8 	vbroadcastss ymm21,DWORD PTR [r10-0x20]
  40c0f8:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
  40c0fd:	62 32 6d 28 b8 dd    	vfmadd231ps ymm11,ymm2,ymm21
  40c103:	62 c2 7d 28 18 69 f8 	vbroadcastss ymm21,DWORD PTR [r9-0x20]
  40c10a:	62 c2 7d 28 18 7d f9 	vbroadcastss ymm23,DWORD PTR [r13-0x1c]
  40c111:	62 32 6d 28 b8 e5    	vfmadd231ps ymm12,ymm2,ymm21
  40c117:	62 c2 7d 28 18 68 f8 	vbroadcastss ymm21,DWORD PTR [r8-0x20]
  40c11e:	48 83 c7 24          	add    rdi,0x24
  40c122:	62 a2 6d 28 b8 c5    	vfmadd231ps ymm16,ymm2,ymm21
  40c128:	62 e2 7d 28 18 6f f8 	vbroadcastss ymm21,DWORD PTR [rdi-0x20]
  40c12f:	48 83 c6 24          	add    rsi,0x24
  40c133:	62 a2 6d 28 b8 cd    	vfmadd231ps ymm17,ymm2,ymm21
  40c139:	62 e2 7d 28 18 6e f8 	vbroadcastss ymm21,DWORD PTR [rsi-0x20]
  40c140:	62 a2 6d 28 b8 d5    	vfmadd231ps ymm18,ymm2,ymm21
  40c146:	62 e2 7d 28 18 6a 01 	vbroadcastss ymm21,DWORD PTR [rdx+0x4]
  40c14d:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
  40c152:	62 a2 6d 28 b8 dd    	vfmadd231ps ymm19,ymm2,ymm21
  40c158:	62 e2 7d 28 18 72 01 	vbroadcastss ymm22,DWORD PTR [rdx+0x4]
  40c15f:	48 8b 54 24 f8       	mov    rdx,QWORD PTR [rsp-0x8]
  40c164:	62 e2 5d 20 98 f2    	vfmadd132ps ymm22,ymm20,ymm2
  40c16a:	62 e2 7d 28 18 61 01 	vbroadcastss ymm20,DWORD PTR [rcx+0x4]
  40c171:	62 e2 7d 28 18 68 f9 	vbroadcastss ymm21,DWORD PTR [rax-0x1c]
  40c178:	62 b2 6d 28 b8 c4    	vfmadd231ps ymm0,ymm2,ymm20
  40c17e:	c4 e2 7d 18 52 40    	vbroadcastss ymm2,DWORD PTR [rdx+0x40]
  40c184:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
  40c189:	c4 e3 75 0c ca 80    	vblendps ymm1,ymm1,ymm2,0x80
  40c18f:	c4 c2 7d 18 54 24 e4 	vbroadcastss ymm2,DWORD PTR [r12-0x1c]
  40c196:	62 e2 55 28 98 f9    	vfmadd132ps ymm23,ymm5,ymm1
  40c19c:	c4 e2 75 b8 f2       	vfmadd231ps ymm6,ymm1,ymm2
  40c1a1:	c4 e2 7d 18 53 e4    	vbroadcastss ymm2,DWORD PTR [rbx-0x1c]
  40c1a7:	62 c2 7d 28 18 66 f9 	vbroadcastss ymm20,DWORD PTR [r14-0x1c]
  40c1ae:	c4 e2 75 b8 fa       	vfmadd231ps ymm7,ymm1,ymm2
  40c1b3:	c4 e2 7d 18 52 08    	vbroadcastss ymm2,DWORD PTR [rdx+0x8]
  40c1b9:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
  40c1be:	c4 62 75 b8 c2       	vfmadd231ps ymm8,ymm1,ymm2
  40c1c3:	c4 c2 7d 18 57 e4    	vbroadcastss ymm2,DWORD PTR [r15-0x1c]
  40c1c9:	c4 e2 7d 18 6a 08    	vbroadcastss ymm5,DWORD PTR [rdx+0x8]
  40c1cf:	c4 62 75 b8 ca       	vfmadd231ps ymm9,ymm1,ymm2
  40c1d4:	c4 c2 7d 18 53 e4    	vbroadcastss ymm2,DWORD PTR [r11-0x1c]
  40c1da:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
  40c1df:	c4 62 75 b8 d2       	vfmadd231ps ymm10,ymm1,ymm2
  40c1e4:	c4 c2 7d 18 52 e4    	vbroadcastss ymm2,DWORD PTR [r10-0x1c]
  40c1ea:	62 e2 65 28 98 e9    	vfmadd132ps ymm21,ymm3,ymm1
  40c1f0:	c4 62 75 b8 da       	vfmadd231ps ymm11,ymm1,ymm2
  40c1f5:	c4 c2 7d 18 51 e4    	vbroadcastss ymm2,DWORD PTR [r9-0x1c]
  40c1fb:	c4 e2 7d 18 5a 08    	vbroadcastss ymm3,DWORD PTR [rdx+0x8]
  40c201:	c4 62 75 b8 e2       	vfmadd231ps ymm12,ymm1,ymm2
  40c206:	c4 c2 7d 18 50 e4    	vbroadcastss ymm2,DWORD PTR [r8-0x1c]
  40c20c:	48 8b 14 24          	mov    rdx,QWORD PTR [rsp]
  40c210:	62 e2 75 28 b8 c2    	vfmadd231ps ymm16,ymm1,ymm2
  40c216:	c4 e2 7d 18 57 e4    	vbroadcastss ymm2,DWORD PTR [rdi-0x1c]
  40c21c:	62 21 7c 28 28 c4    	vmovaps ymm24,ymm20
  40c222:	62 e2 75 28 b8 ca    	vfmadd231ps ymm17,ymm1,ymm2
  40c228:	c4 e2 7d 18 56 e4    	vbroadcastss ymm2,DWORD PTR [rsi-0x1c]
  40c22e:	62 e2 75 28 b8 dd    	vfmadd231ps ymm19,ymm1,ymm5
  40c234:	62 e2 75 28 b8 d2    	vfmadd231ps ymm18,ymm1,ymm2
  40c23a:	c4 e2 7d 18 51 08    	vbroadcastss ymm2,DWORD PTR [rcx+0x8]
  40c240:	62 e2 75 28 b8 f3    	vfmadd231ps ymm22,ymm1,ymm3
  40c246:	62 62 5d 28 98 c1    	vfmadd132ps ymm24,ymm4,ymm1
  40c24c:	c4 e2 7d 98 ca       	vfmadd132ps ymm1,ymm0,ymm2
  40c251:	c5 fc 10 12          	vmovups ymm2,YMMWORD PTR [rdx]
  40c255:	c5 fc 10 5a 20       	vmovups ymm3,YMMWORD PTR [rdx+0x20]
  40c25a:	c5 fc 28 c2          	vmovaps ymm0,ymm2
  40c25e:	62 f2 05 28 7f c3    	vpermt2ps ymm0,ymm15,ymm3
  40c264:	62 f2 0d 28 7f d3    	vpermt2ps ymm2,ymm14,ymm3
  40c26a:	c4 c2 7d 18 5c 24 e8 	vbroadcastss ymm3,DWORD PTR [r12-0x18]
  40c271:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
  40c276:	c4 e2 7d b8 f3       	vfmadd231ps ymm6,ymm0,ymm3
  40c27b:	c4 e2 7d 18 5b e8    	vbroadcastss ymm3,DWORD PTR [rbx-0x18]
  40c281:	62 c2 7d 28 18 66 fa 	vbroadcastss ymm20,DWORD PTR [r14-0x18]
  40c288:	c4 e2 7d b8 fb       	vfmadd231ps ymm7,ymm0,ymm3
  40c28d:	c4 e2 7d 18 5a 0c    	vbroadcastss ymm3,DWORD PTR [rdx+0xc]
  40c293:	c4 c2 7d 18 6d e8    	vbroadcastss ymm5,DWORD PTR [r13-0x18]
  40c299:	c4 62 7d b8 c3       	vfmadd231ps ymm8,ymm0,ymm3
  40c29e:	c4 c2 7d 18 5f e8    	vbroadcastss ymm3,DWORD PTR [r15-0x18]
  40c2a4:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
  40c2a9:	c4 62 7d b8 cb       	vfmadd231ps ymm9,ymm0,ymm3
  40c2ae:	c4 c2 7d 18 5b e8    	vbroadcastss ymm3,DWORD PTR [r11-0x18]
  40c2b4:	62 e2 3d 20 98 e0    	vfmadd132ps ymm20,ymm24,ymm0
  40c2ba:	c4 62 7d b8 d3       	vfmadd231ps ymm10,ymm0,ymm3
  40c2bf:	c4 c2 7d 18 5a e8    	vbroadcastss ymm3,DWORD PTR [r10-0x18]
  40c2c5:	62 e2 7d 28 b8 fd    	vfmadd231ps ymm23,ymm0,ymm5
  40c2cb:	c4 62 7d b8 db       	vfmadd231ps ymm11,ymm0,ymm3
  40c2d0:	c4 e2 7d 18 6a 0c    	vbroadcastss ymm5,DWORD PTR [rdx+0xc]
  40c2d6:	c4 c2 7d 18 59 e8    	vbroadcastss ymm3,DWORD PTR [r9-0x18]
  40c2dc:	62 f2 65 20 98 e8    	vfmadd132ps ymm5,ymm19,ymm0
  40c2e2:	c4 62 7d b8 e3       	vfmadd231ps ymm12,ymm0,ymm3
  40c2e7:	62 c2 7d 28 18 5e fb 	vbroadcastss ymm19,DWORD PTR [r14-0x14]
  40c2ee:	c4 c2 7d 18 58 e8    	vbroadcastss ymm3,DWORD PTR [r8-0x18]
  40c2f4:	62 a2 6d 28 b8 e3    	vfmadd231ps ymm20,ymm2,ymm19
  40c2fa:	62 e2 7d 28 b8 c3    	vfmadd231ps ymm16,ymm0,ymm3
  40c300:	62 c2 7d 28 18 5d fb 	vbroadcastss ymm19,DWORD PTR [r13-0x14]
  40c307:	c4 e2 7d 18 5f e8    	vbroadcastss ymm3,DWORD PTR [rdi-0x18]
  40c30d:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
  40c312:	62 e2 7d 28 b8 cb    	vfmadd231ps ymm17,ymm0,ymm3
  40c318:	62 a2 6d 28 b8 fb    	vfmadd231ps ymm23,ymm2,ymm19
  40c31e:	c4 e2 7d 18 5e e8    	vbroadcastss ymm3,DWORD PTR [rsi-0x18]
  40c324:	62 c2 7d 28 18 5c 24 	vbroadcastss ymm19,DWORD PTR [r12-0x14]
  40c32b:	fb 
  40c32c:	62 e2 7d 28 b8 d3    	vfmadd231ps ymm18,ymm0,ymm3
  40c332:	62 b2 6d 28 b8 f3    	vfmadd231ps ymm6,ymm2,ymm19
  40c338:	c4 e2 7d 18 5a 0c    	vbroadcastss ymm3,DWORD PTR [rdx+0xc]
  40c33e:	62 e2 7d 28 18 5b fb 	vbroadcastss ymm19,DWORD PTR [rbx-0x14]
  40c345:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
  40c34a:	62 b2 6d 28 b8 fb    	vfmadd231ps ymm7,ymm2,ymm19
  40c350:	62 e2 7d 28 18 5a 04 	vbroadcastss ymm19,DWORD PTR [rdx+0x10]
  40c357:	c4 e2 7d 18 60 e8    	vbroadcastss ymm4,DWORD PTR [rax-0x18]
  40c35d:	62 32 6d 28 b8 c3    	vfmadd231ps ymm8,ymm2,ymm19
  40c363:	62 c2 7d 28 18 5f fb 	vbroadcastss ymm19,DWORD PTR [r15-0x14]
  40c36a:	62 e2 7d 28 b8 ec    	vfmadd231ps ymm21,ymm0,ymm4
  40c370:	62 32 6d 28 b8 cb    	vfmadd231ps ymm9,ymm2,ymm19
  40c376:	62 c2 7d 28 18 5b fb 	vbroadcastss ymm19,DWORD PTR [r11-0x14]
  40c37d:	c4 e2 7d 18 61 0c    	vbroadcastss ymm4,DWORD PTR [rcx+0xc]
  40c383:	62 32 6d 28 b8 d3    	vfmadd231ps ymm10,ymm2,ymm19
  40c389:	62 c2 7d 28 18 5a fb 	vbroadcastss ymm19,DWORD PTR [r10-0x14]
  40c390:	c4 e2 7d b8 cc       	vfmadd231ps ymm1,ymm0,ymm4
  40c395:	62 32 6d 28 b8 db    	vfmadd231ps ymm11,ymm2,ymm19
  40c39b:	62 c2 7d 28 18 59 fb 	vbroadcastss ymm19,DWORD PTR [r9-0x14]
  40c3a2:	c4 e2 7d 18 60 ec    	vbroadcastss ymm4,DWORD PTR [rax-0x14]
  40c3a8:	62 32 6d 28 b8 e3    	vfmadd231ps ymm12,ymm2,ymm19
  40c3ae:	62 c2 7d 28 18 58 fb 	vbroadcastss ymm19,DWORD PTR [r8-0x14]
  40c3b5:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
  40c3ba:	62 a2 6d 28 b8 c3    	vfmadd231ps ymm16,ymm2,ymm19
  40c3c0:	62 e2 7d 28 18 5f fb 	vbroadcastss ymm19,DWORD PTR [rdi-0x14]
  40c3c7:	62 f2 4d 20 98 d8    	vfmadd132ps ymm3,ymm22,ymm0
  40c3cd:	62 a2 6d 28 b8 cb    	vfmadd231ps ymm17,ymm2,ymm19
  40c3d3:	62 e2 7d 28 18 5e fb 	vbroadcastss ymm19,DWORD PTR [rsi-0x14]
  40c3da:	62 f2 55 20 98 e2    	vfmadd132ps ymm4,ymm21,ymm2
  40c3e0:	62 a2 6d 28 b8 d3    	vfmadd231ps ymm18,ymm2,ymm19
  40c3e6:	62 e2 7d 28 18 5a 04 	vbroadcastss ymm19,DWORD PTR [rdx+0x10]
  40c3ed:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
  40c3f2:	62 e2 55 28 98 da    	vfmadd132ps ymm19,ymm5,ymm2
  40c3f8:	c4 e2 7d 18 6a 10    	vbroadcastss ymm5,DWORD PTR [rdx+0x10]
  40c3fe:	48 8b 14 24          	mov    rdx,QWORD PTR [rsp]
  40c402:	c4 e2 6d b8 dd       	vfmadd231ps ymm3,ymm2,ymm5
  40c407:	c4 e2 7d 18 69 10    	vbroadcastss ymm5,DWORD PTR [rcx+0x10]
  40c40d:	c4 e2 15 16 c0       	vpermps ymm0,ymm13,ymm0
  40c412:	c4 e2 6d b8 cd       	vfmadd231ps ymm1,ymm2,ymm5
  40c417:	c4 e2 7d 18 52 40    	vbroadcastss ymm2,DWORD PTR [rdx+0x40]
  40c41d:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
  40c422:	c4 e3 7d 0c c2 80    	vblendps ymm0,ymm0,ymm2,0x80
  40c428:	c4 e2 7d 18 50 f0    	vbroadcastss ymm2,DWORD PTR [rax-0x10]
  40c42e:	c4 c2 7d 18 6d f0    	vbroadcastss ymm5,DWORD PTR [r13-0x10]
  40c434:	c4 e2 7d b8 e2       	vfmadd231ps ymm4,ymm0,ymm2
  40c439:	c4 c2 7d 18 56 f0    	vbroadcastss ymm2,DWORD PTR [r14-0x10]
  40c43f:	62 e2 7d 28 b8 fd    	vfmadd231ps ymm23,ymm0,ymm5
  40c445:	62 e2 7d 28 b8 e2    	vfmadd231ps ymm20,ymm0,ymm2
  40c44b:	c4 c2 7d 18 54 24 f0 	vbroadcastss ymm2,DWORD PTR [r12-0x10]
  40c452:	c4 e2 7d b8 f2       	vfmadd231ps ymm6,ymm0,ymm2
  40c457:	c4 e2 7d 18 53 f0    	vbroadcastss ymm2,DWORD PTR [rbx-0x10]
  40c45d:	c4 e2 7d b8 fa       	vfmadd231ps ymm7,ymm0,ymm2
  40c462:	c4 e2 7d 18 52 14    	vbroadcastss ymm2,DWORD PTR [rdx+0x14]
  40c468:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
  40c46d:	c4 62 7d b8 c2       	vfmadd231ps ymm8,ymm0,ymm2
  40c472:	c4 c2 7d 18 57 f0    	vbroadcastss ymm2,DWORD PTR [r15-0x10]
  40c478:	c4 62 7d b8 ca       	vfmadd231ps ymm9,ymm0,ymm2
  40c47d:	c4 c2 7d 18 53 f0    	vbroadcastss ymm2,DWORD PTR [r11-0x10]
  40c483:	c4 62 7d b8 d2       	vfmadd231ps ymm10,ymm0,ymm2
  40c488:	c4 c2 7d 18 52 f0    	vbroadcastss ymm2,DWORD PTR [r10-0x10]
  40c48e:	c4 62 7d b8 da       	vfmadd231ps ymm11,ymm0,ymm2
  40c493:	c4 c2 7d 18 51 f0    	vbroadcastss ymm2,DWORD PTR [r9-0x10]
  40c499:	c4 62 7d b8 e2       	vfmadd231ps ymm12,ymm0,ymm2
  40c49e:	c4 c2 7d 18 50 f0    	vbroadcastss ymm2,DWORD PTR [r8-0x10]
  40c4a4:	62 e2 7d 28 b8 c2    	vfmadd231ps ymm16,ymm0,ymm2
  40c4aa:	c4 e2 7d 18 57 f0    	vbroadcastss ymm2,DWORD PTR [rdi-0x10]
  40c4b0:	62 e2 7d 28 b8 ca    	vfmadd231ps ymm17,ymm0,ymm2
  40c4b6:	c4 e2 7d 18 56 f0    	vbroadcastss ymm2,DWORD PTR [rsi-0x10]
  40c4bc:	62 e2 7d 28 b8 d2    	vfmadd231ps ymm18,ymm0,ymm2
  40c4c2:	c4 e2 7d 18 52 14    	vbroadcastss ymm2,DWORD PTR [rdx+0x14]
  40c4c8:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
  40c4cd:	62 e2 7d 28 b8 da    	vfmadd231ps ymm19,ymm0,ymm2
  40c4d3:	c4 e2 7d 18 52 14    	vbroadcastss ymm2,DWORD PTR [rdx+0x14]
  40c4d9:	48 8b 54 24 08       	mov    rdx,QWORD PTR [rsp+0x8]
  40c4de:	c4 e2 7d b8 da       	vfmadd231ps ymm3,ymm0,ymm2
  40c4e3:	c4 e2 7d 18 51 14    	vbroadcastss ymm2,DWORD PTR [rcx+0x14]
  40c4e9:	c5 fc 10 6a 20       	vmovups ymm5,YMMWORD PTR [rdx+0x20]
  40c4ee:	c4 e2 75 98 d0       	vfmadd132ps ymm2,ymm1,ymm0
  40c4f3:	c5 fc 10 0a          	vmovups ymm1,YMMWORD PTR [rdx]
  40c4f7:	c5 fc 28 c1          	vmovaps ymm0,ymm1
  40c4fb:	62 f2 05 28 7f c5    	vpermt2ps ymm0,ymm15,ymm5
  40c501:	62 f2 0d 28 7f cd    	vpermt2ps ymm1,ymm14,ymm5
  40c507:	c4 e2 7d 18 68 f4    	vbroadcastss ymm5,DWORD PTR [rax-0xc]
  40c50d:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
  40c512:	c4 e2 7d b8 e5       	vfmadd231ps ymm4,ymm0,ymm5
  40c517:	c4 c2 7d 18 6e f4    	vbroadcastss ymm5,DWORD PTR [r14-0xc]
  40c51d:	62 e2 7d 28 18 69 06 	vbroadcastss ymm21,DWORD PTR [rcx+0x18]
  40c524:	62 e2 7d 28 b8 e5    	vfmadd231ps ymm20,ymm0,ymm5
  40c52a:	c4 c2 7d 18 6d f4    	vbroadcastss ymm5,DWORD PTR [r13-0xc]
  40c530:	62 e2 6d 28 98 e8    	vfmadd132ps ymm21,ymm2,ymm0
  40c536:	62 e2 7d 28 b8 fd    	vfmadd231ps ymm23,ymm0,ymm5
  40c53c:	c4 c2 7d 18 6c 24 f4 	vbroadcastss ymm5,DWORD PTR [r12-0xc]
  40c543:	c4 c2 7d 18 54 24 f8 	vbroadcastss ymm2,DWORD PTR [r12-0x8]
  40c54a:	c4 e2 7d b8 f5       	vfmadd231ps ymm6,ymm0,ymm5
  40c54f:	c4 e2 7d 18 6b f4    	vbroadcastss ymm5,DWORD PTR [rbx-0xc]
  40c555:	62 e2 7d 28 18 70 fe 	vbroadcastss ymm22,DWORD PTR [rax-0x8]
  40c55c:	c4 e2 7d b8 fd       	vfmadd231ps ymm7,ymm0,ymm5
  40c561:	c4 e2 7d 18 6a 18    	vbroadcastss ymm5,DWORD PTR [rdx+0x18]
  40c567:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
  40c56c:	c4 62 7d b8 c5       	vfmadd231ps ymm8,ymm0,ymm5
  40c571:	c4 c2 7d 18 6f f4    	vbroadcastss ymm5,DWORD PTR [r15-0xc]
  40c577:	c4 e2 75 b8 f2       	vfmadd231ps ymm6,ymm1,ymm2
  40c57c:	c4 62 7d b8 cd       	vfmadd231ps ymm9,ymm0,ymm5
  40c581:	c4 c2 7d 18 6b f4    	vbroadcastss ymm5,DWORD PTR [r11-0xc]
  40c587:	c4 e2 7d 18 53 f8    	vbroadcastss ymm2,DWORD PTR [rbx-0x8]
  40c58d:	c4 62 7d b8 d5       	vfmadd231ps ymm10,ymm0,ymm5
  40c592:	c4 c2 7d 18 6a f4    	vbroadcastss ymm5,DWORD PTR [r10-0xc]
  40c598:	c4 e2 75 b8 fa       	vfmadd231ps ymm7,ymm1,ymm2
  40c59d:	c4 62 7d b8 dd       	vfmadd231ps ymm11,ymm0,ymm5
  40c5a2:	c4 c2 7d 18 69 f4    	vbroadcastss ymm5,DWORD PTR [r9-0xc]
  40c5a8:	62 e2 5d 28 98 f1    	vfmadd132ps ymm22,ymm4,ymm1
  40c5ae:	c4 62 7d b8 e5       	vfmadd231ps ymm12,ymm0,ymm5
  40c5b3:	c4 c2 7d 18 68 f4    	vbroadcastss ymm5,DWORD PTR [r8-0xc]
  40c5b9:	c4 c2 7d 18 66 f8    	vbroadcastss ymm4,DWORD PTR [r14-0x8]
  40c5bf:	62 e2 7d 28 b8 c5    	vfmadd231ps ymm16,ymm0,ymm5
  40c5c5:	c4 e2 7d 18 6f f4    	vbroadcastss ymm5,DWORD PTR [rdi-0xc]
  40c5cb:	62 f2 5d 20 98 e1    	vfmadd132ps ymm4,ymm20,ymm1
  40c5d1:	62 e2 7d 28 b8 cd    	vfmadd231ps ymm17,ymm0,ymm5
  40c5d7:	c4 e2 7d 18 6e f4    	vbroadcastss ymm5,DWORD PTR [rsi-0xc]
  40c5dd:	62 e2 7d 28 b8 d5    	vfmadd231ps ymm18,ymm0,ymm5
  40c5e3:	c4 e2 7d 18 6a 18    	vbroadcastss ymm5,DWORD PTR [rdx+0x18]
  40c5e9:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
  40c5ee:	62 e2 7d 28 b8 dd    	vfmadd231ps ymm19,ymm0,ymm5
  40c5f4:	c4 e2 7d 18 6a 18    	vbroadcastss ymm5,DWORD PTR [rdx+0x18]
  40c5fa:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
  40c5ff:	c4 e2 7d b8 dd       	vfmadd231ps ymm3,ymm0,ymm5
  40c604:	c4 e2 7d 18 52 1c    	vbroadcastss ymm2,DWORD PTR [rdx+0x1c]
  40c60a:	c4 c2 7d 18 6d f8    	vbroadcastss ymm5,DWORD PTR [r13-0x8]
  40c610:	c4 62 75 b8 c2       	vfmadd231ps ymm8,ymm1,ymm2
  40c615:	c4 c2 7d 18 57 f8    	vbroadcastss ymm2,DWORD PTR [r15-0x8]
  40c61b:	62 f2 45 20 98 e9    	vfmadd132ps ymm5,ymm23,ymm1
  40c621:	c4 62 75 b8 ca       	vfmadd231ps ymm9,ymm1,ymm2
  40c626:	c4 c2 7d 18 53 f8    	vbroadcastss ymm2,DWORD PTR [r11-0x8]
  40c62c:	c4 e2 15 16 c0       	vpermps ymm0,ymm13,ymm0
  40c631:	c4 62 75 b8 d2       	vfmadd231ps ymm10,ymm1,ymm2
  40c636:	c4 c2 7d 18 52 f8    	vbroadcastss ymm2,DWORD PTR [r10-0x8]
  40c63c:	c4 62 75 b8 da       	vfmadd231ps ymm11,ymm1,ymm2
  40c641:	c4 c2 7d 18 51 f8    	vbroadcastss ymm2,DWORD PTR [r9-0x8]
  40c647:	c4 62 75 b8 e2       	vfmadd231ps ymm12,ymm1,ymm2
  40c64c:	c4 c2 7d 18 50 f8    	vbroadcastss ymm2,DWORD PTR [r8-0x8]
  40c652:	62 e2 75 28 b8 c2    	vfmadd231ps ymm16,ymm1,ymm2
  40c658:	c4 e2 7d 18 57 f8    	vbroadcastss ymm2,DWORD PTR [rdi-0x8]
  40c65e:	62 f2 75 20 98 d1    	vfmadd132ps ymm2,ymm17,ymm1
  40c664:	62 e2 7d 28 18 4e fe 	vbroadcastss ymm17,DWORD PTR [rsi-0x8]
  40c66b:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
  40c670:	62 a2 75 28 b8 d1    	vfmadd231ps ymm18,ymm1,ymm17
  40c676:	62 e2 7d 28 18 4a 07 	vbroadcastss ymm17,DWORD PTR [rdx+0x1c]
  40c67d:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
  40c682:	62 a2 75 28 b8 d9    	vfmadd231ps ymm19,ymm1,ymm17
  40c688:	62 e2 7d 28 18 62 07 	vbroadcastss ymm20,DWORD PTR [rdx+0x1c]
  40c68f:	48 8b 54 24 08       	mov    rdx,QWORD PTR [rsp+0x8]
  40c694:	62 e2 65 28 98 e1    	vfmadd132ps ymm20,ymm3,ymm1
  40c69a:	c4 e2 7d 18 59 1c    	vbroadcastss ymm3,DWORD PTR [rcx+0x1c]
  40c6a0:	62 c2 7d 28 18 4e ff 	vbroadcastss ymm17,DWORD PTR [r14-0x4]
  40c6a7:	62 f2 55 20 98 cb    	vfmadd132ps ymm1,ymm21,ymm3
  40c6ad:	c4 e2 7d 18 5a 40    	vbroadcastss ymm3,DWORD PTR [rdx+0x40]
  40c6b3:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
  40c6b8:	c4 e3 7d 0c c3 80    	vblendps ymm0,ymm0,ymm3,0x80
  40c6be:	62 b2 7d 28 b8 e1    	vfmadd231ps ymm4,ymm0,ymm17
  40c6c4:	62 c2 7d 28 18 4d ff 	vbroadcastss ymm17,DWORD PTR [r13-0x4]
  40c6cb:	c4 e2 7d 18 58 fc    	vbroadcastss ymm3,DWORD PTR [rax-0x4]
  40c6d1:	62 b2 7d 28 b8 e9    	vfmadd231ps ymm5,ymm0,ymm17
  40c6d7:	62 c2 7d 28 18 4c 24 	vbroadcastss ymm17,DWORD PTR [r12-0x4]
  40c6de:	ff 
  40c6df:	62 f2 4d 20 98 d8    	vfmadd132ps ymm3,ymm22,ymm0
  40c6e5:	62 b2 7d 28 b8 f1    	vfmadd231ps ymm6,ymm0,ymm17
  40c6eb:	62 e2 7d 28 18 4b ff 	vbroadcastss ymm17,DWORD PTR [rbx-0x4]
  40c6f2:	62 b2 7d 28 b8 f9    	vfmadd231ps ymm7,ymm0,ymm17
  40c6f8:	62 e2 7d 28 18 4a 08 	vbroadcastss ymm17,DWORD PTR [rdx+0x20]
  40c6ff:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
  40c704:	62 32 7d 28 b8 c1    	vfmadd231ps ymm8,ymm0,ymm17
  40c70a:	62 c2 7d 28 18 4f ff 	vbroadcastss ymm17,DWORD PTR [r15-0x4]
  40c711:	62 32 7d 28 b8 c9    	vfmadd231ps ymm9,ymm0,ymm17
  40c717:	62 c2 7d 28 18 4b ff 	vbroadcastss ymm17,DWORD PTR [r11-0x4]
  40c71e:	62 32 7d 28 b8 d1    	vfmadd231ps ymm10,ymm0,ymm17
  40c724:	62 c2 7d 28 18 4a ff 	vbroadcastss ymm17,DWORD PTR [r10-0x4]
  40c72b:	62 32 7d 28 b8 d9    	vfmadd231ps ymm11,ymm0,ymm17
  40c731:	62 c2 7d 28 18 49 ff 	vbroadcastss ymm17,DWORD PTR [r9-0x4]
  40c738:	62 32 7d 28 b8 e1    	vfmadd231ps ymm12,ymm0,ymm17
  40c73e:	62 c2 7d 28 18 48 ff 	vbroadcastss ymm17,DWORD PTR [r8-0x4]
  40c745:	62 a2 7d 28 b8 c1    	vfmadd231ps ymm16,ymm0,ymm17
  40c74b:	62 e2 7d 28 18 4f ff 	vbroadcastss ymm17,DWORD PTR [rdi-0x4]
  40c752:	62 e2 6d 28 98 c8    	vfmadd132ps ymm17,ymm2,ymm0
  40c758:	c4 e2 7d 18 56 fc    	vbroadcastss ymm2,DWORD PTR [rsi-0x4]
  40c75e:	62 e2 7d 28 b8 d2    	vfmadd231ps ymm18,ymm0,ymm2
  40c764:	c4 e2 7d 18 52 20    	vbroadcastss ymm2,DWORD PTR [rdx+0x20]
  40c76a:	48 8b 54 24 18       	mov    rdx,QWORD PTR [rsp+0x18]
  40c76f:	62 e2 7d 28 b8 da    	vfmadd231ps ymm19,ymm0,ymm2
  40c775:	c4 e2 7d 18 52 20    	vbroadcastss ymm2,DWORD PTR [rdx+0x20]
  40c77b:	62 e2 7d 28 b8 e2    	vfmadd231ps ymm20,ymm0,ymm2
  40c781:	c4 e2 7d 18 51 20    	vbroadcastss ymm2,DWORD PTR [rcx+0x20]
  40c787:	48 8b 4c 24 e0       	mov    rcx,QWORD PTR [rsp-0x20]
  40c78c:	48 83 44 24 20 24    	add    QWORD PTR [rsp+0x20],0x24
  40c792:	48 01 4c 24 f8       	add    QWORD PTR [rsp-0x8],rcx
  40c797:	c4 e2 75 98 c2       	vfmadd132ps ymm0,ymm1,ymm2
  40c79c:	48 83 44 24 10 24    	add    QWORD PTR [rsp+0x10],0x24
  40c7a2:	48 83 44 24 18 24    	add    QWORD PTR [rsp+0x18],0x24
  40c7a8:	48 83 44 24 f0 24    	add    QWORD PTR [rsp-0x10],0x24
  40c7ae:	48 01 0c 24          	add    QWORD PTR [rsp],rcx
  40c7b2:	48 01 4c 24 08       	add    QWORD PTR [rsp+0x8],rcx
  40c7b7:	48 39 44 24 e8       	cmp    QWORD PTR [rsp-0x18],rax
  40c7bc:	0f 85 9e f7 ff ff    	jne    40bf60 <vlreuse_o16_v1+0x1b0>
  40c7c2:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  40c7c7:	48 8b 7c 24 b8       	mov    rdi,QWORD PTR [rsp-0x48]
  40c7cc:	c5 fc 11 18          	vmovups YMMWORD PTR [rax],ymm3
  40c7d0:	c5 fc 11 60 20       	vmovups YMMWORD PTR [rax+0x20],ymm4
  40c7d5:	c5 fc 11 68 40       	vmovups YMMWORD PTR [rax+0x40],ymm5
  40c7da:	c5 fc 11 70 60       	vmovups YMMWORD PTR [rax+0x60],ymm6
  40c7df:	c5 fc 11 b8 80 00 00 	vmovups YMMWORD PTR [rax+0x80],ymm7
  40c7e6:	00 
  40c7e7:	c5 7c 11 80 a0 00 00 	vmovups YMMWORD PTR [rax+0xa0],ymm8
  40c7ee:	00 
  40c7ef:	c5 7c 11 88 c0 00 00 	vmovups YMMWORD PTR [rax+0xc0],ymm9
  40c7f6:	00 
  40c7f7:	c5 7c 11 90 e0 00 00 	vmovups YMMWORD PTR [rax+0xe0],ymm10
  40c7fe:	00 
  40c7ff:	c5 7c 11 98 00 01 00 	vmovups YMMWORD PTR [rax+0x100],ymm11
  40c806:	00 
  40c807:	c5 7c 11 a0 20 01 00 	vmovups YMMWORD PTR [rax+0x120],ymm12
  40c80e:	00 
  40c80f:	62 e1 7c 28 11 40 0a 	vmovups YMMWORD PTR [rax+0x140],ymm16
  40c816:	62 e1 7c 28 11 48 0b 	vmovups YMMWORD PTR [rax+0x160],ymm17
  40c81d:	62 e1 7c 28 11 50 0c 	vmovups YMMWORD PTR [rax+0x180],ymm18
  40c824:	62 e1 7c 28 11 58 0d 	vmovups YMMWORD PTR [rax+0x1a0],ymm19
  40c82b:	62 e1 7c 28 11 60 0e 	vmovups YMMWORD PTR [rax+0x1c0],ymm20
  40c832:	c5 fc 11 80 e0 01 00 	vmovups YMMWORD PTR [rax+0x1e0],ymm0
  40c839:	00 
  40c83a:	48 05 00 02 00 00    	add    rax,0x200
  40c840:	48 89 44 24 d0       	mov    QWORD PTR [rsp-0x30],rax
  40c845:	48 01 7c 24 d8       	add    QWORD PTR [rsp-0x28],rdi
  40c84a:	48 01 7c 24 e8       	add    QWORD PTR [rsp-0x18],rdi
  40c84f:	48 39 44 24 c8       	cmp    QWORD PTR [rsp-0x38],rax
  40c854:	0f 85 26 f6 ff ff    	jne    40be80 <vlreuse_o16_v1+0xd0>
  40c85a:	c5 f8 77             	vzeroupper 
  40c85d:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  40c861:	5b                   	pop    rbx
  40c862:	41 5c                	pop    r12
  40c864:	41 5d                	pop    r13
  40c866:	41 5e                	pop    r14
  40c868:	41 5f                	pop    r15
  40c86a:	5d                   	pop    rbp
  40c86b:	c3                   	ret    
  40c86c:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  40c870:	62 e1 7c 28 28 e0    	vmovaps ymm20,ymm0
  40c876:	62 e1 7c 28 28 d8    	vmovaps ymm19,ymm0
  40c87c:	62 e1 7c 28 28 d0    	vmovaps ymm18,ymm0
  40c882:	62 e1 7c 28 28 c8    	vmovaps ymm17,ymm0
  40c888:	62 e1 7c 28 28 c0    	vmovaps ymm16,ymm0
  40c88e:	c5 7c 28 e0          	vmovaps ymm12,ymm0
  40c892:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  40c896:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  40c89a:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  40c89e:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  40c8a2:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  40c8a6:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  40c8aa:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  40c8ae:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  40c8b2:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  40c8b6:	e9 07 ff ff ff       	jmp    40c7c2 <vlreuse_o16_v1+0xa12>
  40c8bb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]

000000000040c8c0 <zperm_o4_v3>:
  40c8c0:	55                   	push   rbp
  40c8c1:	48 89 e5             	mov    rbp,rsp
  40c8c4:	41 57                	push   r15
  40c8c6:	41 56                	push   r14
  40c8c8:	41 55                	push   r13
  40c8ca:	41 54                	push   r12
  40c8cc:	53                   	push   rbx
  40c8cd:	48 83 e4 c0          	and    rsp,0xffffffffffffffc0
  40c8d1:	48 89 7c 24 d8       	mov    QWORD PTR [rsp-0x28],rdi
  40c8d6:	89 4c 24 f4          	mov    DWORD PTR [rsp-0xc],ecx
  40c8da:	8b 5d 10             	mov    ebx,DWORD PTR [rbp+0x10]
  40c8dd:	45 85 c0             	test   r8d,r8d
  40c8e0:	0f 8e 42 06 00 00    	jle    40cf28 <zperm_o4_v3+0x668>
  40c8e6:	89 c8                	mov    eax,ecx
  40c8e8:	48 98                	cdqe   
  40c8ea:	49 89 fa             	mov    r10,rdi
  40c8ed:	48 8d 3c c0          	lea    rdi,[rax+rax*8]
  40c8f1:	8d 40 ff             	lea    eax,[rax-0x1]
  40c8f4:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  40c8f8:	49 89 f5             	mov    r13,rsi
  40c8fb:	48 8d 74 86 24       	lea    rsi,[rsi+rax*4+0x24]
  40c900:	41 8d 40 ff          	lea    eax,[r8-0x1]
  40c904:	c1 e8 02             	shr    eax,0x2
  40c907:	48 8d 04 40          	lea    rax,[rax+rax*2]
  40c90b:	49 89 d4             	mov    r12,rdx
  40c90e:	48 c1 e0 07          	shl    rax,0x7
  40c912:	48 63 cb             	movsxd rcx,ebx
  40c915:	49 8d 84 04 80 01 00 	lea    rax,[r12+rax*1+0x180]
  40c91c:	00 
  40c91d:	49 89 ff             	mov    r15,rdi
  40c920:	4d 8d 74 fd 00       	lea    r14,[r13+rdi*8+0x0]
  40c925:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  40c92a:	48 c1 e7 02          	shl    rdi,0x2
  40c92e:	48 8d 04 8d 00 00 00 	lea    rax,[rcx*4+0x0]
  40c935:	00 
  40c936:	49 8d 0c ca          	lea    rcx,[r10+rcx*8]
  40c93a:	49 63 d1             	movsxd rdx,r9d
  40c93d:	48 89 7c 24 d0       	mov    QWORD PTR [rsp-0x30],rdi
  40c942:	48 89 4c 24 e0       	mov    QWORD PTR [rsp-0x20],rcx
  40c947:	48 0f af d0          	imul   rdx,rax
  40c94b:	62 f1 fd 48 6f 05 ab 	vmovdqa64 zmm0,ZMMWORD PTR [rip+0x50ab]        # 411a00 <variants+0x2e0>
  40c952:	50 00 00 
  40c955:	4c 01 d0             	add    rax,r10
  40c958:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  40c95d:	49 c1 e7 04          	shl    r15,0x4
  40c961:	b8 ff 7f 00 00       	mov    eax,0x7fff
  40c966:	c5 f8 92 c8          	kmovw  k1,eax
  40c96a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  40c970:	8b 44 24 f4          	mov    eax,DWORD PTR [rsp-0xc]
  40c974:	85 c0                	test   eax,eax
  40c976:	0f 8e e3 04 00 00    	jle    40ce5f <zperm_o4_v3+0x59f>
  40c97c:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  40c981:	c5 e0 57 db          	vxorps xmm3,xmm3,xmm3
  40c985:	4e 8d 14 28          	lea    r10,[rax+r13*1]
  40c989:	4e 8d 0c 30          	lea    r9,[rax+r14*1]
  40c98d:	4c 8b 5c 24 d8       	mov    r11,QWORD PTR [rsp-0x28]
  40c992:	4c 8b 44 24 e8       	mov    r8,QWORD PTR [rsp-0x18]
  40c997:	48 8b 7c 24 e0       	mov    rdi,QWORD PTR [rsp-0x20]
  40c99c:	4c 89 f1             	mov    rcx,r14
  40c99f:	4c 89 e8             	mov    rax,r13
  40c9a2:	c5 fc 28 e3          	vmovaps ymm4,ymm3
  40c9a6:	c5 fc 28 eb          	vmovaps ymm5,ymm3
  40c9aa:	c5 7c 28 e3          	vmovaps ymm12,ymm3
  40c9ae:	c5 7c 28 fb          	vmovaps ymm15,ymm3
  40c9b2:	c5 7c 28 f3          	vmovaps ymm14,ymm3
  40c9b6:	c5 7c 28 db          	vmovaps ymm11,ymm3
  40c9ba:	62 e1 7c 28 28 cb    	vmovaps ymm17,ymm3
  40c9c0:	62 e1 7c 28 28 c3    	vmovaps ymm16,ymm3
  40c9c6:	c5 7c 28 c3          	vmovaps ymm8,ymm3
  40c9ca:	c5 fc 28 d3          	vmovaps ymm2,ymm3
  40c9ce:	c5 fc 28 cb          	vmovaps ymm1,ymm3
  40c9d2:	e9 5b 03 00 00       	jmp    40cd32 <zperm_o4_v3+0x472>
  40c9d7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  40c9de:	00 00 
  40c9e0:	62 d1 7c 48 10 9b 88 	vmovups zmm3,ZMMWORD PTR [r11+0x88]
  40c9e7:	00 00 00 
  40c9ea:	c4 e2 7d 18 70 08    	vbroadcastss ymm6,DWORD PTR [rax+0x8]
  40c9f0:	62 f2 7d 48 16 db    	vpermps zmm3,zmm0,zmm3
  40c9f6:	c4 e2 4d b8 cd       	vfmadd231ps ymm1,ymm6,ymm5
  40c9fb:	c4 e2 4d b8 d7       	vfmadd231ps ymm2,ymm6,ymm7
  40ca00:	c4 62 4d b8 eb       	vfmadd231ps ymm13,ymm6,ymm3
  40ca05:	c4 c2 7d 18 71 08    	vbroadcastss ymm6,DWORD PTR [r9+0x8]
  40ca0b:	c5 7c 28 d1          	vmovaps ymm10,ymm1
  40ca0f:	c4 c2 7d 18 4a 08    	vbroadcastss ymm1,DWORD PTR [r10+0x8]
  40ca15:	c4 62 4d b8 cd       	vfmadd231ps ymm9,ymm6,ymm5
  40ca1a:	62 e2 75 28 b8 c5    	vfmadd231ps ymm16,ymm1,ymm5
  40ca20:	62 e2 75 28 b8 cf    	vfmadd231ps ymm17,ymm1,ymm7
  40ca26:	c4 62 75 b8 db       	vfmadd231ps ymm11,ymm1,ymm3
  40ca2b:	c4 e2 7d 18 49 08    	vbroadcastss ymm1,DWORD PTR [rcx+0x8]
  40ca31:	c4 62 75 b8 f5       	vfmadd231ps ymm14,ymm1,ymm5
  40ca36:	c4 62 75 b8 ff       	vfmadd231ps ymm15,ymm1,ymm7
  40ca3b:	c4 62 75 b8 e3       	vfmadd231ps ymm12,ymm1,ymm3
  40ca40:	62 d2 7d 48 16 28    	vpermps zmm5,zmm0,ZMMWORD PTR [r8]
  40ca46:	c4 e2 3d 98 de       	vfmadd132ps ymm3,ymm8,ymm6
  40ca4b:	c4 c2 7d 18 4a 0c    	vbroadcastss ymm1,DWORD PTR [r10+0xc]
  40ca51:	c4 e2 5d 98 fe       	vfmadd132ps ymm7,ymm4,ymm6
  40ca56:	62 d2 7d 48 16 60 01 	vpermps zmm4,zmm0,ZMMWORD PTR [r8+0x40]
  40ca5d:	62 d2 7d 48 16 70 02 	vpermps zmm6,zmm0,ZMMWORD PTR [r8+0x80]
  40ca64:	62 e2 75 28 b8 c5    	vfmadd231ps ymm16,ymm1,ymm5
  40ca6a:	62 e2 75 28 b8 cc    	vfmadd231ps ymm17,ymm1,ymm4
  40ca70:	c4 62 75 b8 de       	vfmadd231ps ymm11,ymm1,ymm6
  40ca75:	c4 e2 7d 18 49 0c    	vbroadcastss ymm1,DWORD PTR [rcx+0xc]
  40ca7b:	c4 62 7d 18 40 0c    	vbroadcastss ymm8,DWORD PTR [rax+0xc]
  40ca81:	c4 62 75 b8 f5       	vfmadd231ps ymm14,ymm1,ymm5
  40ca86:	c4 62 75 b8 fc       	vfmadd231ps ymm15,ymm1,ymm4
  40ca8b:	c4 62 75 b8 e6       	vfmadd231ps ymm12,ymm1,ymm6
  40ca90:	c4 c2 7d 18 49 0c    	vbroadcastss ymm1,DWORD PTR [r9+0xc]
  40ca96:	c4 62 3d b8 d5       	vfmadd231ps ymm10,ymm8,ymm5
  40ca9b:	c4 e2 3d b8 d4       	vfmadd231ps ymm2,ymm8,ymm4
  40caa0:	c4 62 3d b8 ee       	vfmadd231ps ymm13,ymm8,ymm6
  40caa5:	c4 62 75 b8 cd       	vfmadd231ps ymm9,ymm1,ymm5
  40caaa:	c4 e2 75 b8 fc       	vfmadd231ps ymm7,ymm1,ymm4
  40caaf:	62 d2 7d 48 16 a8 04 	vpermps zmm5,zmm0,ZMMWORD PTR [r8+0x4]
  40cab6:	00 00 00 
  40cab9:	62 d2 7d 48 16 a0 44 	vpermps zmm4,zmm0,ZMMWORD PTR [r8+0x44]
  40cac0:	00 00 00 
  40cac3:	c4 e2 65 98 f1       	vfmadd132ps ymm6,ymm3,ymm1
  40cac8:	62 d2 7d 48 16 88 84 	vpermps zmm1,zmm0,ZMMWORD PTR [r8+0x84]
  40cacf:	00 00 00 
  40cad2:	c4 c2 7d 18 5a 10    	vbroadcastss ymm3,DWORD PTR [r10+0x10]
  40cad8:	c4 62 7d 18 40 10    	vbroadcastss ymm8,DWORD PTR [rax+0x10]
  40cade:	62 e2 65 28 b8 c5    	vfmadd231ps ymm16,ymm3,ymm5
  40cae4:	62 e2 65 28 b8 cc    	vfmadd231ps ymm17,ymm3,ymm4
  40caea:	c4 62 65 b8 d9       	vfmadd231ps ymm11,ymm3,ymm1
  40caef:	c4 e2 7d 18 59 10    	vbroadcastss ymm3,DWORD PTR [rcx+0x10]
  40caf5:	c4 62 3d b8 d5       	vfmadd231ps ymm10,ymm8,ymm5
  40cafa:	c4 62 65 b8 f5       	vfmadd231ps ymm14,ymm3,ymm5
  40caff:	c4 62 65 b8 fc       	vfmadd231ps ymm15,ymm3,ymm4
  40cb04:	c4 62 65 b8 e1       	vfmadd231ps ymm12,ymm3,ymm1
  40cb09:	c4 c2 7d 18 59 10    	vbroadcastss ymm3,DWORD PTR [r9+0x10]
  40cb0f:	c4 e2 3d b8 d4       	vfmadd231ps ymm2,ymm8,ymm4
  40cb14:	c4 62 3d b8 e9       	vfmadd231ps ymm13,ymm8,ymm1
  40cb19:	c4 62 65 b8 cd       	vfmadd231ps ymm9,ymm3,ymm5
  40cb1e:	c4 e2 65 b8 fc       	vfmadd231ps ymm7,ymm3,ymm4
  40cb23:	c4 e2 4d 98 cb       	vfmadd132ps ymm1,ymm6,ymm3
  40cb28:	62 d2 7d 48 16 a8 08 	vpermps zmm5,zmm0,ZMMWORD PTR [r8+0x8]
  40cb2f:	00 00 00 
  40cb32:	62 d2 7d 48 16 a0 48 	vpermps zmm4,zmm0,ZMMWORD PTR [r8+0x48]
  40cb39:	00 00 00 
  40cb3c:	83 fb 31             	cmp    ebx,0x31
  40cb3f:	0f 84 0b 03 00 00    	je     40ce50 <zperm_o4_v3+0x590>
  40cb45:	62 d1 7c 48 10 98 88 	vmovups zmm3,ZMMWORD PTR [r8+0x88]
  40cb4c:	00 00 00 
  40cb4f:	c4 62 7d 18 40 14    	vbroadcastss ymm8,DWORD PTR [rax+0x14]
  40cb55:	c4 c2 7d 18 72 14    	vbroadcastss ymm6,DWORD PTR [r10+0x14]
  40cb5b:	62 f2 7d 48 16 db    	vpermps zmm3,zmm0,zmm3
  40cb61:	c4 62 3d b8 d5       	vfmadd231ps ymm10,ymm8,ymm5
  40cb66:	62 e2 4d 28 b8 c5    	vfmadd231ps ymm16,ymm6,ymm5
  40cb6c:	62 e2 4d 28 b8 cc    	vfmadd231ps ymm17,ymm6,ymm4
  40cb72:	c4 62 4d b8 db       	vfmadd231ps ymm11,ymm6,ymm3
  40cb77:	c4 e2 7d 18 71 14    	vbroadcastss ymm6,DWORD PTR [rcx+0x14]
  40cb7d:	c4 e2 3d b8 d4       	vfmadd231ps ymm2,ymm8,ymm4
  40cb82:	c4 62 3d b8 eb       	vfmadd231ps ymm13,ymm8,ymm3
  40cb87:	c4 62 4d b8 f5       	vfmadd231ps ymm14,ymm6,ymm5
  40cb8c:	c4 62 4d b8 fc       	vfmadd231ps ymm15,ymm6,ymm4
  40cb91:	c4 62 4d b8 e3       	vfmadd231ps ymm12,ymm6,ymm3
  40cb96:	c4 c2 7d 18 71 14    	vbroadcastss ymm6,DWORD PTR [r9+0x14]
  40cb9c:	c4 62 7d 18 40 18    	vbroadcastss ymm8,DWORD PTR [rax+0x18]
  40cba2:	c4 62 4d b8 cd       	vfmadd231ps ymm9,ymm6,ymm5
  40cba7:	c4 e2 4d b8 fc       	vfmadd231ps ymm7,ymm6,ymm4
  40cbac:	62 f2 7d 48 16 2f    	vpermps zmm5,zmm0,ZMMWORD PTR [rdi]
  40cbb2:	62 f2 7d 48 16 67 01 	vpermps zmm4,zmm0,ZMMWORD PTR [rdi+0x40]
  40cbb9:	c4 e2 75 98 de       	vfmadd132ps ymm3,ymm1,ymm6
  40cbbe:	62 f2 7d 48 16 77 02 	vpermps zmm6,zmm0,ZMMWORD PTR [rdi+0x80]
  40cbc5:	c5 7c 29 d1          	vmovaps ymm1,ymm10
  40cbc9:	c4 42 7d 18 52 18    	vbroadcastss ymm10,DWORD PTR [r10+0x18]
  40cbcf:	c4 e2 3d b8 cd       	vfmadd231ps ymm1,ymm8,ymm5
  40cbd4:	62 e2 2d 28 b8 c5    	vfmadd231ps ymm16,ymm10,ymm5
  40cbda:	62 e2 2d 28 b8 cc    	vfmadd231ps ymm17,ymm10,ymm4
  40cbe0:	c4 62 2d b8 de       	vfmadd231ps ymm11,ymm10,ymm6
  40cbe5:	c4 62 7d 18 51 18    	vbroadcastss ymm10,DWORD PTR [rcx+0x18]
  40cbeb:	c4 e2 3d b8 d4       	vfmadd231ps ymm2,ymm8,ymm4
  40cbf0:	c4 62 15 98 c6       	vfmadd132ps ymm8,ymm13,ymm6
  40cbf5:	c4 62 2d b8 f5       	vfmadd231ps ymm14,ymm10,ymm5
  40cbfa:	c4 62 2d b8 fc       	vfmadd231ps ymm15,ymm10,ymm4
  40cbff:	c4 62 2d b8 e6       	vfmadd231ps ymm12,ymm10,ymm6
  40cc04:	c4 42 7d 18 51 18    	vbroadcastss ymm10,DWORD PTR [r9+0x18]
  40cc0a:	c4 62 2d b8 cd       	vfmadd231ps ymm9,ymm10,ymm5
  40cc0f:	c4 e2 2d b8 fc       	vfmadd231ps ymm7,ymm10,ymm4
  40cc14:	62 f2 7d 48 16 af 04 	vpermps zmm5,zmm0,ZMMWORD PTR [rdi+0x4]
  40cc1b:	00 00 00 
  40cc1e:	62 f2 7d 48 16 a7 44 	vpermps zmm4,zmm0,ZMMWORD PTR [rdi+0x44]
  40cc25:	00 00 00 
  40cc28:	c4 e2 2d b8 de       	vfmadd231ps ymm3,ymm10,ymm6
  40cc2d:	62 f2 7d 48 16 b7 84 	vpermps zmm6,zmm0,ZMMWORD PTR [rdi+0x84]
  40cc34:	00 00 00 
  40cc37:	c4 62 7d 18 50 1c    	vbroadcastss ymm10,DWORD PTR [rax+0x1c]
  40cc3d:	c4 e2 2d b8 cd       	vfmadd231ps ymm1,ymm10,ymm5
  40cc42:	c4 e2 2d b8 d4       	vfmadd231ps ymm2,ymm10,ymm4
  40cc47:	c4 62 2d b8 c6       	vfmadd231ps ymm8,ymm10,ymm6
  40cc4c:	c4 42 7d 18 52 1c    	vbroadcastss ymm10,DWORD PTR [r10+0x1c]
  40cc52:	62 e2 2d 28 b8 c5    	vfmadd231ps ymm16,ymm10,ymm5
  40cc58:	62 e2 2d 28 b8 cc    	vfmadd231ps ymm17,ymm10,ymm4
  40cc5e:	c4 62 2d b8 de       	vfmadd231ps ymm11,ymm10,ymm6
  40cc63:	c4 62 7d 18 51 1c    	vbroadcastss ymm10,DWORD PTR [rcx+0x1c]
  40cc69:	c4 62 2d b8 f5       	vfmadd231ps ymm14,ymm10,ymm5
  40cc6e:	c4 62 2d b8 fc       	vfmadd231ps ymm15,ymm10,ymm4
  40cc73:	c4 62 2d b8 e6       	vfmadd231ps ymm12,ymm10,ymm6
  40cc78:	c4 42 7d 18 51 1c    	vbroadcastss ymm10,DWORD PTR [r9+0x1c]
  40cc7e:	c4 62 2d b8 cd       	vfmadd231ps ymm9,ymm10,ymm5
  40cc83:	c4 e2 2d b8 fc       	vfmadd231ps ymm7,ymm10,ymm4
  40cc88:	c4 c2 65 98 f2       	vfmadd132ps ymm6,ymm3,ymm10
  40cc8d:	62 f2 7d 48 16 af 08 	vpermps zmm5,zmm0,ZMMWORD PTR [rdi+0x8]
  40cc94:	00 00 00 
  40cc97:	62 f2 7d 48 16 a7 48 	vpermps zmm4,zmm0,ZMMWORD PTR [rdi+0x48]
  40cc9e:	00 00 00 
  40cca1:	83 fb 31             	cmp    ebx,0x31
  40cca4:	0f 84 96 01 00 00    	je     40ce40 <zperm_o4_v3+0x580>
  40ccaa:	62 f1 7c 48 10 9f 88 	vmovups zmm3,ZMMWORD PTR [rdi+0x88]
  40ccb1:	00 00 00 
  40ccb4:	c4 62 7d 18 50 20    	vbroadcastss ymm10,DWORD PTR [rax+0x20]
  40ccba:	62 f2 7d 48 16 db    	vpermps zmm3,zmm0,zmm3
  40ccc0:	c4 e2 2d b8 cd       	vfmadd231ps ymm1,ymm10,ymm5
  40ccc5:	c4 e2 2d b8 d4       	vfmadd231ps ymm2,ymm10,ymm4
  40ccca:	c4 62 2d b8 c3       	vfmadd231ps ymm8,ymm10,ymm3
  40cccf:	c4 42 7d 18 52 20    	vbroadcastss ymm10,DWORD PTR [r10+0x20]
  40ccd5:	48 83 c0 24          	add    rax,0x24
  40ccd9:	62 e2 2d 28 b8 c5    	vfmadd231ps ymm16,ymm10,ymm5
  40ccdf:	62 e2 2d 28 b8 cc    	vfmadd231ps ymm17,ymm10,ymm4
  40cce5:	c4 62 2d b8 db       	vfmadd231ps ymm11,ymm10,ymm3
  40ccea:	c4 62 7d 18 51 20    	vbroadcastss ymm10,DWORD PTR [rcx+0x20]
  40ccf0:	49 01 d3             	add    r11,rdx
  40ccf3:	c4 62 2d b8 f5       	vfmadd231ps ymm14,ymm10,ymm5
  40ccf8:	c4 62 2d b8 fc       	vfmadd231ps ymm15,ymm10,ymm4
  40ccfd:	c4 62 2d b8 e3       	vfmadd231ps ymm12,ymm10,ymm3
  40cd02:	c4 42 7d 18 51 20    	vbroadcastss ymm10,DWORD PTR [r9+0x20]
  40cd08:	49 83 c2 24          	add    r10,0x24
  40cd0c:	c4 c2 35 98 ea       	vfmadd132ps ymm5,ymm9,ymm10
  40cd11:	c4 c2 45 98 e2       	vfmadd132ps ymm4,ymm7,ymm10
  40cd16:	c4 c2 4d 98 da       	vfmadd132ps ymm3,ymm6,ymm10
  40cd1b:	48 83 c1 24          	add    rcx,0x24
  40cd1f:	49 83 c1 24          	add    r9,0x24
  40cd23:	48 01 d7             	add    rdi,rdx
  40cd26:	49 01 d0             	add    r8,rdx
  40cd29:	48 39 c6             	cmp    rsi,rax
  40cd2c:	0f 84 6e 01 00 00    	je     40cea0 <zperm_o4_v3+0x5e0>
  40cd32:	62 52 7d 48 16 0b    	vpermps zmm9,zmm0,ZMMWORD PTR [r11]
  40cd38:	62 d2 7d 48 16 7b 01 	vpermps zmm7,zmm0,ZMMWORD PTR [r11+0x40]
  40cd3f:	62 52 7d 48 16 53 02 	vpermps zmm10,zmm0,ZMMWORD PTR [r11+0x80]
  40cd46:	c4 62 7d 18 28       	vbroadcastss ymm13,DWORD PTR [rax]
  40cd4b:	c4 c2 7d 18 32       	vbroadcastss ymm6,DWORD PTR [r10]
  40cd50:	c4 c2 15 b8 c9       	vfmadd231ps ymm1,ymm13,ymm9
  40cd55:	c4 e2 15 b8 d7       	vfmadd231ps ymm2,ymm13,ymm7
  40cd5a:	c4 42 3d 98 ea       	vfmadd132ps ymm13,ymm8,ymm10
  40cd5f:	62 c2 4d 28 b8 c1    	vfmadd231ps ymm16,ymm6,ymm9
  40cd65:	c4 42 7d 18 01       	vbroadcastss ymm8,DWORD PTR [r9]
  40cd6a:	62 e2 4d 28 b8 cf    	vfmadd231ps ymm17,ymm6,ymm7
  40cd70:	c4 42 4d b8 da       	vfmadd231ps ymm11,ymm6,ymm10
  40cd75:	c4 e2 7d 18 31       	vbroadcastss ymm6,DWORD PTR [rcx]
  40cd7a:	c4 c2 3d b8 e9       	vfmadd231ps ymm5,ymm8,ymm9
  40cd7f:	c4 e2 3d b8 e7       	vfmadd231ps ymm4,ymm8,ymm7
  40cd84:	c4 42 4d b8 f1       	vfmadd231ps ymm14,ymm6,ymm9
  40cd89:	c4 62 4d b8 ff       	vfmadd231ps ymm15,ymm6,ymm7
  40cd8e:	62 52 7d 48 16 8b 04 	vpermps zmm9,zmm0,ZMMWORD PTR [r11+0x4]
  40cd95:	00 00 00 
  40cd98:	62 d2 7d 48 16 bb 44 	vpermps zmm7,zmm0,ZMMWORD PTR [r11+0x44]
  40cd9f:	00 00 00 
  40cda2:	c4 42 4d b8 e2       	vfmadd231ps ymm12,ymm6,ymm10
  40cda7:	c4 42 65 98 d0       	vfmadd132ps ymm10,ymm3,ymm8
  40cdac:	62 52 7d 48 16 83 84 	vpermps zmm8,zmm0,ZMMWORD PTR [r11+0x84]
  40cdb3:	00 00 00 
  40cdb6:	c4 e2 7d 18 58 04    	vbroadcastss ymm3,DWORD PTR [rax+0x4]
  40cdbc:	c4 c2 65 b8 c9       	vfmadd231ps ymm1,ymm3,ymm9
  40cdc1:	c4 e2 65 b8 d7       	vfmadd231ps ymm2,ymm3,ymm7
  40cdc6:	c4 42 65 b8 e8       	vfmadd231ps ymm13,ymm3,ymm8
  40cdcb:	c4 c2 7d 18 5a 04    	vbroadcastss ymm3,DWORD PTR [r10+0x4]
  40cdd1:	62 c2 65 28 b8 c1    	vfmadd231ps ymm16,ymm3,ymm9
  40cdd7:	62 e2 65 28 b8 cf    	vfmadd231ps ymm17,ymm3,ymm7
  40cddd:	c4 42 65 b8 d8       	vfmadd231ps ymm11,ymm3,ymm8
  40cde2:	c4 e2 7d 18 59 04    	vbroadcastss ymm3,DWORD PTR [rcx+0x4]
  40cde8:	c4 42 65 b8 f1       	vfmadd231ps ymm14,ymm3,ymm9
  40cded:	c4 62 65 b8 ff       	vfmadd231ps ymm15,ymm3,ymm7
  40cdf2:	c4 42 65 b8 e0       	vfmadd231ps ymm12,ymm3,ymm8
  40cdf7:	c4 c2 7d 18 59 04    	vbroadcastss ymm3,DWORD PTR [r9+0x4]
  40cdfd:	c4 62 55 98 cb       	vfmadd132ps ymm9,ymm5,ymm3
  40ce02:	c4 e2 65 b8 e7       	vfmadd231ps ymm4,ymm3,ymm7
  40ce07:	c4 62 2d 98 c3       	vfmadd132ps ymm8,ymm10,ymm3
  40ce0c:	62 d2 7d 48 16 ab 08 	vpermps zmm5,zmm0,ZMMWORD PTR [r11+0x8]
  40ce13:	00 00 00 
  40ce16:	62 d2 7d 48 16 bb 48 	vpermps zmm7,zmm0,ZMMWORD PTR [r11+0x48]
  40ce1d:	00 00 00 
  40ce20:	83 fb 31             	cmp    ebx,0x31
  40ce23:	0f 85 b7 fb ff ff    	jne    40c9e0 <zperm_o4_v3+0x120>
  40ce29:	62 d1 7c c9 10 9b 88 	vmovups zmm3{k1}{z},ZMMWORD PTR [r11+0x88]
  40ce30:	00 00 00 
  40ce33:	e9 b2 fb ff ff       	jmp    40c9ea <zperm_o4_v3+0x12a>
  40ce38:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  40ce3f:	00 
  40ce40:	62 f1 7c c9 10 9f 88 	vmovups zmm3{k1}{z},ZMMWORD PTR [rdi+0x88]
  40ce47:	00 00 00 
  40ce4a:	e9 65 fe ff ff       	jmp    40ccb4 <zperm_o4_v3+0x3f4>
  40ce4f:	90                   	nop
  40ce50:	62 d1 7c c9 10 98 88 	vmovups zmm3{k1}{z},ZMMWORD PTR [r8+0x88]
  40ce57:	00 00 00 
  40ce5a:	e9 f0 fc ff ff       	jmp    40cb4f <zperm_o4_v3+0x28f>
  40ce5f:	c5 e0 57 db          	vxorps xmm3,xmm3,xmm3
  40ce63:	c5 fc 28 e3          	vmovaps ymm4,ymm3
  40ce67:	c5 fc 28 eb          	vmovaps ymm5,ymm3
  40ce6b:	c5 7c 28 e3          	vmovaps ymm12,ymm3
  40ce6f:	c5 7c 28 fb          	vmovaps ymm15,ymm3
  40ce73:	c5 7c 28 f3          	vmovaps ymm14,ymm3
  40ce77:	c5 7c 28 db          	vmovaps ymm11,ymm3
  40ce7b:	62 e1 7c 28 28 cb    	vmovaps ymm17,ymm3
  40ce81:	62 e1 7c 28 28 c3    	vmovaps ymm16,ymm3
  40ce87:	c5 7c 28 c3          	vmovaps ymm8,ymm3
  40ce8b:	c5 fc 28 d3          	vmovaps ymm2,ymm3
  40ce8f:	c5 fc 28 cb          	vmovaps ymm1,ymm3
  40ce93:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40ce9a:	00 00 00 00 
  40ce9e:	66 90                	xchg   ax,ax
  40cea0:	c4 c1 7c 11 0c 24    	vmovups YMMWORD PTR [r12],ymm1
  40cea6:	c4 c1 7c 11 54 24 20 	vmovups YMMWORD PTR [r12+0x20],ymm2
  40cead:	c4 41 7c 11 44 24 40 	vmovups YMMWORD PTR [r12+0x40],ymm8
  40ceb4:	62 c1 7c 28 11 44 24 	vmovups YMMWORD PTR [r12+0x60],ymm16
  40cebb:	03 
  40cebc:	62 c1 7c 28 11 4c 24 	vmovups YMMWORD PTR [r12+0x80],ymm17
  40cec3:	04 
  40cec4:	c4 41 7c 11 9c 24 a0 	vmovups YMMWORD PTR [r12+0xa0],ymm11
  40cecb:	00 00 00 
  40cece:	c4 41 7c 11 b4 24 c0 	vmovups YMMWORD PTR [r12+0xc0],ymm14
  40ced5:	00 00 00 
  40ced8:	c4 41 7c 11 bc 24 e0 	vmovups YMMWORD PTR [r12+0xe0],ymm15
  40cedf:	00 00 00 
  40cee2:	c4 41 7c 11 a4 24 00 	vmovups YMMWORD PTR [r12+0x100],ymm12
  40cee9:	01 00 00 
  40ceec:	c4 c1 7c 11 ac 24 20 	vmovups YMMWORD PTR [r12+0x120],ymm5
  40cef3:	01 00 00 
  40cef6:	c4 c1 7c 11 a4 24 40 	vmovups YMMWORD PTR [r12+0x140],ymm4
  40cefd:	01 00 00 
  40cf00:	c4 c1 7c 11 9c 24 60 	vmovups YMMWORD PTR [r12+0x160],ymm3
  40cf07:	01 00 00 
  40cf0a:	49 81 c4 80 01 00 00 	add    r12,0x180
  40cf11:	4c 01 fe             	add    rsi,r15
  40cf14:	4d 01 fd             	add    r13,r15
  40cf17:	4d 01 fe             	add    r14,r15
  40cf1a:	4c 39 64 24 f8       	cmp    QWORD PTR [rsp-0x8],r12
  40cf1f:	0f 85 4b fa ff ff    	jne    40c970 <zperm_o4_v3+0xb0>
  40cf25:	c5 f8 77             	vzeroupper 
  40cf28:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  40cf2c:	5b                   	pop    rbx
  40cf2d:	41 5c                	pop    r12
  40cf2f:	41 5d                	pop    r13
  40cf31:	41 5e                	pop    r14
  40cf33:	41 5f                	pop    r15
  40cf35:	5d                   	pop    rbp
  40cf36:	c3                   	ret    
  40cf37:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  40cf3e:	00 00 

000000000040cf40 <zreuse_o4_v3>:
  40cf40:	55                   	push   rbp
  40cf41:	48 89 e5             	mov    rbp,rsp
  40cf44:	41 57                	push   r15
  40cf46:	41 56                	push   r14
  40cf48:	41 55                	push   r13
  40cf4a:	41 54                	push   r12
  40cf4c:	53                   	push   rbx
  40cf4d:	48 83 e4 c0          	and    rsp,0xffffffffffffffc0
  40cf51:	48 89 7c 24 d8       	mov    QWORD PTR [rsp-0x28],rdi
  40cf56:	89 4c 24 f4          	mov    DWORD PTR [rsp-0xc],ecx
  40cf5a:	45 85 c0             	test   r8d,r8d
  40cf5d:	0f 8e 2f 06 00 00    	jle    40d592 <zreuse_o4_v3+0x652>
  40cf63:	48 63 c1             	movsxd rax,ecx
  40cf66:	4c 8d 3c c0          	lea    r15,[rax+rax*8]
  40cf6a:	8d 40 ff             	lea    eax,[rax-0x1]
  40cf6d:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  40cf71:	4e 8d 2c fe          	lea    r13,[rsi+r15*8]
  40cf75:	49 89 f4             	mov    r12,rsi
  40cf78:	48 8d 74 86 24       	lea    rsi,[rsi+rax*4+0x24]
  40cf7d:	41 8d 40 ff          	lea    eax,[r8-0x1]
  40cf81:	c1 e8 02             	shr    eax,0x2
  40cf84:	48 8d 04 40          	lea    rax,[rax+rax*2]
  40cf88:	48 89 d3             	mov    rbx,rdx
  40cf8b:	48 c1 e0 07          	shl    rax,0x7
  40cf8f:	48 8d 84 03 80 01 00 	lea    rax,[rbx+rax*1+0x180]
  40cf96:	00 
  40cf97:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  40cf9c:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  40cfa0:	49 63 d1             	movsxd rdx,r9d
  40cfa3:	48 c1 e0 02          	shl    rax,0x2
  40cfa7:	48 01 c7             	add    rdi,rax
  40cfaa:	48 0f af d0          	imul   rdx,rax
  40cfae:	48 01 f8             	add    rax,rdi
  40cfb1:	48 89 7c 24 e0       	mov    QWORD PTR [rsp-0x20],rdi
  40cfb6:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  40cfbb:	4d 89 fe             	mov    r14,r15
  40cfbe:	62 e1 fd 48 6f 0d 78 	vmovdqa64 zmm17,ZMMWORD PTR [rip+0x4a78]        # 411a40 <variants+0x320>
  40cfc5:	4a 00 00 
  40cfc8:	62 e1 fd 28 6f 05 0e 	vmovdqa64 ymm16,YMMWORD PTR [rip+0x4c0e]        # 411be0 <variants+0x4c0>
  40cfcf:	4c 00 00 
  40cfd2:	49 c1 e6 04          	shl    r14,0x4
  40cfd6:	49 c1 e7 02          	shl    r15,0x2
  40cfda:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  40cfe0:	8b 44 24 f4          	mov    eax,DWORD PTR [rsp-0xc]
  40cfe4:	85 c0                	test   eax,eax
  40cfe6:	0f 8e b5 05 00 00    	jle    40d5a1 <zreuse_o4_v3+0x661>
  40cfec:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  40cff0:	4c 8b 5c 24 d8       	mov    r11,QWORD PTR [rsp-0x28]
  40cff5:	4c 8b 54 24 e8       	mov    r10,QWORD PTR [rsp-0x18]
  40cffa:	4c 8b 4c 24 e0       	mov    r9,QWORD PTR [rsp-0x20]
  40cfff:	4f 8d 04 27          	lea    r8,[r15+r12*1]
  40d003:	4b 8d 3c 2f          	lea    rdi,[r15+r13*1]
  40d007:	4c 89 e9             	mov    rcx,r13
  40d00a:	4c 89 e0             	mov    rax,r12
  40d00d:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  40d011:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  40d015:	62 61 7c 28 28 c8    	vmovaps ymm25,ymm0
  40d01b:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  40d01f:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  40d023:	62 61 7c 28 28 d0    	vmovaps ymm26,ymm0
  40d029:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  40d02d:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  40d031:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  40d035:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  40d039:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  40d03d:	0f 1f 00             	nop    DWORD PTR [rax]
  40d040:	62 52 75 40 16 0b    	vpermps zmm9,zmm17,ZMMWORD PTR [r11]
  40d046:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  40d04b:	c4 42 7d 18 38       	vbroadcastss ymm15,DWORD PTR [r8]
  40d050:	62 e2 7d 28 18 11    	vbroadcastss ymm18,DWORD PTR [rcx]
  40d056:	62 62 7d 28 18 27    	vbroadcastss ymm28,DWORD PTR [rdi]
  40d05c:	c5 7d 29 c9          	vmovapd ymm1,ymm9
  40d060:	62 72 1d 20 b8 d9    	vfmadd231ps ymm11,ymm28,ymm1
  40d066:	c4 e2 0d b8 d9       	vfmadd231ps ymm3,ymm14,ymm1
  40d06b:	c4 e2 05 b8 e9       	vfmadd231ps ymm5,ymm15,ymm1
  40d070:	62 f2 6d 20 b8 f9    	vfmadd231ps ymm7,ymm18,ymm1
  40d076:	62 62 7d 28 18 58 01 	vbroadcastss ymm27,DWORD PTR [rax+0x4]
  40d07d:	62 42 7d 28 18 40 01 	vbroadcastss ymm24,DWORD PTR [r8+0x4]
  40d084:	62 e2 7d 28 18 69 01 	vbroadcastss ymm21,DWORD PTR [rcx+0x4]
  40d08b:	62 e2 7d 28 18 67 01 	vbroadcastss ymm20,DWORD PTR [rdi+0x4]
  40d092:	62 53 7d 48 1b c9 01 	vextractf32x8 ymm9,zmm9,0x1
  40d099:	62 92 35 28 b8 db    	vfmadd231ps ymm3,ymm9,ymm27
  40d09f:	62 92 35 28 b8 e8    	vfmadd231ps ymm5,ymm9,ymm24
  40d0a5:	62 b2 35 28 b8 fd    	vfmadd231ps ymm7,ymm9,ymm21
  40d0ab:	62 32 25 28 98 cc    	vfmadd132ps ymm9,ymm11,ymm20
  40d0b1:	c4 42 7d 18 5b 40    	vbroadcastss ymm11,DWORD PTR [r11+0x40]
  40d0b7:	62 e2 7d 28 18 5f 02 	vbroadcastss ymm19,DWORD PTR [rdi+0x8]
  40d0be:	c4 62 7d 18 68 08    	vbroadcastss ymm13,DWORD PTR [rax+0x8]
  40d0c4:	62 62 7d 28 18 79 02 	vbroadcastss ymm31,DWORD PTR [rcx+0x8]
  40d0cb:	c4 41 7c 28 e1       	vmovaps ymm12,ymm9
  40d0d0:	62 72 7d 20 16 c9    	vpermps ymm9,ymm16,ymm1
  40d0d6:	c4 43 35 0c cb 80    	vblendps ymm9,ymm9,ymm11,0x80
  40d0dc:	62 c2 75 40 16 73 01 	vpermps zmm22,zmm17,ZMMWORD PTR [r11+0x40]
  40d0e3:	c4 42 7d 18 58 08    	vbroadcastss ymm11,DWORD PTR [r8+0x8]
  40d0e9:	c4 c2 35 b8 dd       	vfmadd231ps ymm3,ymm9,ymm13
  40d0ee:	c4 c2 35 b8 eb       	vfmadd231ps ymm5,ymm9,ymm11
  40d0f3:	62 92 35 28 b8 ff    	vfmadd231ps ymm7,ymm9,ymm31
  40d0f9:	62 32 1d 28 98 cb    	vfmadd132ps ymm9,ymm12,ymm19
  40d0ff:	62 31 fd 28 28 e6    	vmovapd ymm12,ymm22
  40d105:	62 d2 1d 20 b8 d4    	vfmadd231ps ymm2,ymm28,ymm12
  40d10b:	c4 c2 0d b8 e4       	vfmadd231ps ymm4,ymm14,ymm12
  40d110:	c4 c2 05 b8 f4       	vfmadd231ps ymm6,ymm15,ymm12
  40d115:	62 52 6d 20 b8 c4    	vfmadd231ps ymm8,ymm18,ymm12
  40d11b:	62 a3 7d 48 1b f6 01 	vextractf32x8 ymm22,zmm22,0x1
  40d122:	c4 c2 7d 18 8b 80 00 	vbroadcastss ymm1,DWORD PTR [r11+0x80]
  40d129:	00 00 
  40d12b:	62 92 4d 20 b8 e3    	vfmadd231ps ymm4,ymm22,ymm27
  40d131:	62 92 4d 20 b8 f0    	vfmadd231ps ymm6,ymm22,ymm24
  40d137:	62 32 4d 20 b8 c5    	vfmadd231ps ymm8,ymm22,ymm21
  40d13d:	62 a2 6d 28 98 f4    	vfmadd132ps ymm22,ymm2,ymm20
  40d143:	62 d2 7d 20 16 d4    	vpermps ymm2,ymm16,ymm12
  40d149:	62 52 75 40 16 63 02 	vpermps zmm12,zmm17,ZMMWORD PTR [r11+0x80]
  40d150:	c4 e3 6d 0c d1 80    	vblendps ymm2,ymm2,ymm1,0x80
  40d156:	c5 7d 29 e1          	vmovapd ymm1,ymm12
  40d15a:	62 62 05 28 b8 d1    	vfmadd231ps ymm26,ymm15,ymm1
  40d160:	c4 62 0d b8 d1       	vfmadd231ps ymm10,ymm14,ymm1
  40d165:	62 f2 1d 20 b8 c1    	vfmadd231ps ymm0,ymm28,ymm1
  40d16b:	62 53 7d 48 1b e4 01 	vextractf32x8 ymm12,zmm12,0x1
  40d172:	62 62 6d 20 b8 c9    	vfmadd231ps ymm25,ymm18,ymm1
  40d178:	62 42 2d 20 98 c4    	vfmadd132ps ymm24,ymm26,ymm12
  40d17e:	62 42 2d 28 98 dc    	vfmadd132ps ymm27,ymm10,ymm12
  40d184:	62 c2 7d 28 98 e4    	vfmadd132ps ymm20,ymm0,ymm12
  40d18a:	c4 c2 7d 18 83 c0 00 	vbroadcastss ymm0,DWORD PTR [r11+0xc0]
  40d191:	00 00 
  40d193:	62 f2 7d 20 16 c9    	vpermps ymm1,ymm16,ymm1
  40d199:	c4 e3 75 0c c0 80    	vblendps ymm0,ymm1,ymm0,0x80
  40d19f:	c4 c2 6d b8 f3       	vfmadd231ps ymm6,ymm2,ymm11
  40d1a4:	62 72 3d 20 98 d8    	vfmadd132ps ymm11,ymm24,ymm0
  40d1aa:	62 42 75 40 16 01    	vpermps zmm24,zmm17,ZMMWORD PTR [r9]
  40d1b0:	62 62 7d 28 18 70 03 	vbroadcastss ymm30,DWORD PTR [rax+0xc]
  40d1b7:	62 42 7d 28 18 68 03 	vbroadcastss ymm29,DWORD PTR [r8+0xc]
  40d1be:	62 62 7d 28 18 61 03 	vbroadcastss ymm28,DWORD PTR [rcx+0xc]
  40d1c5:	c4 c2 6d b8 e5       	vfmadd231ps ymm4,ymm2,ymm13
  40d1ca:	62 72 25 20 98 e8    	vfmadd132ps ymm13,ymm27,ymm0
  40d1d0:	62 62 7d 28 18 5f 03 	vbroadcastss ymm27,DWORD PTR [rdi+0xc]
  40d1d7:	62 91 fd 28 28 c8    	vmovapd ymm1,ymm24
  40d1dd:	62 72 25 20 b8 c9    	vfmadd231ps ymm9,ymm27,ymm1
  40d1e3:	62 f2 0d 20 b8 d9    	vfmadd231ps ymm3,ymm30,ymm1
  40d1e9:	62 f2 15 20 b8 e9    	vfmadd231ps ymm5,ymm29,ymm1
  40d1ef:	62 f2 1d 20 b8 f9    	vfmadd231ps ymm7,ymm28,ymm1
  40d1f5:	62 62 7d 28 18 50 04 	vbroadcastss ymm26,DWORD PTR [rax+0x10]
  40d1fc:	62 e2 7d 28 18 51 04 	vbroadcastss ymm18,DWORD PTR [rcx+0x10]
  40d203:	c4 62 7d 18 7f 10    	vbroadcastss ymm15,DWORD PTR [rdi+0x10]
  40d209:	62 c2 35 20 98 ec    	vfmadd132ps ymm21,ymm25,ymm12
  40d20f:	62 42 7d 28 18 48 04 	vbroadcastss ymm25,DWORD PTR [r8+0x10]
  40d216:	62 03 7d 48 1b c0 01 	vextractf32x8 ymm24,zmm24,0x1
  40d21d:	62 92 3d 20 b8 da    	vfmadd231ps ymm3,ymm24,ymm26
  40d223:	62 92 3d 20 b8 e9    	vfmadd231ps ymm5,ymm24,ymm25
  40d229:	62 b2 3d 20 b8 fa    	vfmadd231ps ymm7,ymm24,ymm18
  40d22f:	62 42 35 28 98 c7    	vfmadd132ps ymm24,ymm9,ymm15
  40d235:	c4 42 7d 18 49 40    	vbroadcastss ymm9,DWORD PTR [r9+0x40]
  40d23b:	c4 62 7d 18 77 14    	vbroadcastss ymm14,DWORD PTR [rdi+0x14]
  40d241:	c4 62 7d 18 50 14    	vbroadcastss ymm10,DWORD PTR [rax+0x14]
  40d247:	62 c2 7d 28 18 78 05 	vbroadcastss ymm23,DWORD PTR [r8+0x14]
  40d24e:	62 12 6d 28 b8 c7    	vfmadd231ps ymm8,ymm2,ymm31
  40d254:	62 f2 7d 20 16 c9    	vpermps ymm1,ymm16,ymm1
  40d25a:	62 b2 4d 20 98 d3    	vfmadd132ps ymm2,ymm22,ymm19
  40d260:	62 e2 7d 28 18 71 05 	vbroadcastss ymm22,DWORD PTR [rcx+0x14]
  40d267:	c4 c3 75 0c c9 80    	vblendps ymm1,ymm1,ymm9,0x80
  40d26d:	c4 c2 75 b8 da       	vfmadd231ps ymm3,ymm1,ymm10
  40d272:	62 b2 75 28 b8 ef    	vfmadd231ps ymm5,ymm1,ymm23
  40d278:	62 b2 75 28 b8 fe    	vfmadd231ps ymm7,ymm1,ymm22
  40d27e:	62 42 75 28 b8 c6    	vfmadd231ps ymm24,ymm1,ymm14
  40d284:	62 d2 75 40 16 49 01 	vpermps zmm1,zmm17,ZMMWORD PTR [r9+0x40]
  40d28b:	62 62 55 20 98 f8    	vfmadd132ps ymm31,ymm21,ymm0
  40d291:	c5 7d 28 c9          	vmovapd ymm9,ymm1
  40d295:	62 d2 0d 20 b8 e1    	vfmadd231ps ymm4,ymm30,ymm9
  40d29b:	62 d2 15 20 b8 f1    	vfmadd231ps ymm6,ymm29,ymm9
  40d2a1:	62 52 1d 20 b8 c1    	vfmadd231ps ymm8,ymm28,ymm9
  40d2a7:	62 d2 25 20 b8 d1    	vfmadd231ps ymm2,ymm27,ymm9
  40d2ad:	62 f3 7d 48 1b c9 01 	vextractf32x8 ymm1,zmm1,0x1
  40d2b4:	62 92 75 28 b8 e2    	vfmadd231ps ymm4,ymm1,ymm26
  40d2ba:	62 92 75 28 b8 f1    	vfmadd231ps ymm6,ymm1,ymm25
  40d2c0:	62 32 75 28 b8 c2    	vfmadd231ps ymm8,ymm1,ymm18
  40d2c6:	c4 c2 75 b8 d7       	vfmadd231ps ymm2,ymm1,ymm15
  40d2cb:	c4 42 7d 18 a1 80 00 	vbroadcastss ymm12,DWORD PTR [r9+0x80]
  40d2d2:	00 00 
  40d2d4:	62 d2 7d 20 16 c9    	vpermps ymm1,ymm16,ymm9
  40d2da:	c4 c3 75 0c cc 80    	vblendps ymm1,ymm1,ymm12,0x80
  40d2e0:	62 b2 5d 20 98 c3    	vfmadd132ps ymm0,ymm20,ymm19
  40d2e6:	62 52 75 40 16 61 02 	vpermps zmm12,zmm17,ZMMWORD PTR [r9+0x80]
  40d2ed:	c4 c2 75 b8 e2       	vfmadd231ps ymm4,ymm1,ymm10
  40d2f2:	62 b2 75 28 b8 f7    	vfmadd231ps ymm6,ymm1,ymm23
  40d2f8:	62 32 75 28 b8 c6    	vfmadd231ps ymm8,ymm1,ymm22
  40d2fe:	c4 c2 6d 98 ce       	vfmadd132ps ymm1,ymm2,ymm14
  40d303:	c5 7d 29 e2          	vmovapd ymm2,ymm12
  40d307:	62 62 05 20 98 e2    	vfmadd132ps ymm28,ymm31,ymm2
  40d30d:	62 f2 25 20 b8 c2    	vfmadd231ps ymm0,ymm27,ymm2
  40d313:	62 62 15 28 98 f2    	vfmadd132ps ymm30,ymm13,ymm2
  40d319:	62 62 25 28 98 ea    	vfmadd132ps ymm29,ymm11,ymm2
  40d31f:	62 53 7d 48 1b e4 01 	vextractf32x8 ymm12,zmm12,0x1
  40d326:	62 c2 1d 20 98 d4    	vfmadd132ps ymm18,ymm28,ymm12
  40d32c:	c4 42 7d 98 fc       	vfmadd132ps ymm15,ymm0,ymm12
  40d331:	c4 c2 7d 18 81 c0 00 	vbroadcastss ymm0,DWORD PTR [r9+0xc0]
  40d338:	00 00 
  40d33a:	62 42 0d 20 98 d4    	vfmadd132ps ymm26,ymm30,ymm12
  40d340:	62 42 15 20 98 cc    	vfmadd132ps ymm25,ymm29,ymm12
  40d346:	62 72 7d 20 16 e2    	vpermps ymm12,ymm16,ymm2
  40d34c:	c4 63 1d 0c e0 80    	vblendps ymm12,ymm12,ymm0,0x80
  40d352:	62 52 75 40 16 1a    	vpermps zmm11,zmm17,ZMMWORD PTR [r10]
  40d358:	62 e2 7d 28 18 68 06 	vbroadcastss ymm21,DWORD PTR [rax+0x18]
  40d35f:	62 c2 7d 28 18 60 06 	vbroadcastss ymm20,DWORD PTR [r8+0x18]
  40d366:	62 e2 7d 28 18 59 06 	vbroadcastss ymm19,DWORD PTR [rcx+0x18]
  40d36d:	62 c2 6d 20 98 f4    	vfmadd132ps ymm22,ymm18,ymm12
  40d373:	62 e2 7d 28 18 57 06 	vbroadcastss ymm18,DWORD PTR [rdi+0x18]
  40d37a:	c5 7d 29 d8          	vmovapd ymm0,ymm11
  40d37e:	62 f2 5d 20 b8 e8    	vfmadd231ps ymm5,ymm20,ymm0
  40d384:	62 f2 65 20 b8 f8    	vfmadd231ps ymm7,ymm19,ymm0
  40d38a:	62 62 6d 20 b8 c0    	vfmadd231ps ymm24,ymm18,ymm0
  40d390:	62 f2 55 20 b8 d8    	vfmadd231ps ymm3,ymm21,ymm0
  40d396:	c4 62 7d 18 68 1c    	vbroadcastss ymm13,DWORD PTR [rax+0x1c]
  40d39c:	62 62 7d 28 18 67 07 	vbroadcastss ymm28,DWORD PTR [rdi+0x1c]
  40d3a3:	62 52 2d 20 98 d4    	vfmadd132ps ymm10,ymm26,ymm12
  40d3a9:	62 c2 35 20 98 fc    	vfmadd132ps ymm23,ymm25,ymm12
  40d3af:	c4 42 05 98 e6       	vfmadd132ps ymm12,ymm15,ymm14
  40d3b4:	c4 42 7d 18 70 1c    	vbroadcastss ymm14,DWORD PTR [r8+0x1c]
  40d3ba:	c4 62 7d 18 79 1c    	vbroadcastss ymm15,DWORD PTR [rcx+0x1c]
  40d3c0:	62 53 7d 48 1b db 01 	vextractf32x8 ymm11,zmm11,0x1
  40d3c7:	c4 c2 25 b8 ee       	vfmadd231ps ymm5,ymm11,ymm14
  40d3cc:	c4 c2 25 b8 ff       	vfmadd231ps ymm7,ymm11,ymm15
  40d3d1:	c4 c2 25 b8 dd       	vfmadd231ps ymm3,ymm11,ymm13
  40d3d6:	62 12 3d 20 98 dc    	vfmadd132ps ymm11,ymm24,ymm28
  40d3dc:	c4 c2 7d 18 52 40    	vbroadcastss ymm2,DWORD PTR [r10+0x40]
  40d3e2:	62 62 7d 28 18 58 08 	vbroadcastss ymm27,DWORD PTR [rax+0x20]
  40d3e9:	62 42 7d 28 18 50 08 	vbroadcastss ymm26,DWORD PTR [r8+0x20]
  40d3f0:	62 62 7d 28 18 49 08 	vbroadcastss ymm25,DWORD PTR [rcx+0x20]
  40d3f7:	c4 41 7c 28 cb       	vmovaps ymm9,ymm11
  40d3fc:	62 72 7d 20 16 d8    	vpermps ymm11,ymm16,ymm0
  40d402:	62 d2 75 40 16 42 01 	vpermps zmm0,zmm17,ZMMWORD PTR [r10+0x40]
  40d409:	c4 63 25 0c da 80    	vblendps ymm11,ymm11,ymm2,0x80
  40d40f:	c5 fd 28 d0          	vmovapd ymm2,ymm0
  40d413:	62 f2 5d 20 b8 f2    	vfmadd231ps ymm6,ymm20,ymm2
  40d419:	62 72 65 20 b8 c2    	vfmadd231ps ymm8,ymm19,ymm2
  40d41f:	62 f2 55 20 b8 e2    	vfmadd231ps ymm4,ymm21,ymm2
  40d425:	62 f2 6d 20 b8 ca    	vfmadd231ps ymm1,ymm18,ymm2
  40d42b:	62 f3 7d 48 1b c0 01 	vextractf32x8 ymm0,zmm0,0x1
  40d432:	c4 c2 7d b8 f6       	vfmadd231ps ymm6,ymm0,ymm14
  40d437:	c4 42 7d b8 c7       	vfmadd231ps ymm8,ymm0,ymm15
  40d43c:	c4 c2 7d b8 e5       	vfmadd231ps ymm4,ymm0,ymm13
  40d441:	62 92 7d 28 b8 cc    	vfmadd231ps ymm1,ymm0,ymm28
  40d447:	c4 c2 7d 18 82 80 00 	vbroadcastss ymm0,DWORD PTR [r10+0x80]
  40d44e:	00 00 
  40d450:	62 62 7d 28 18 47 08 	vbroadcastss ymm24,DWORD PTR [rdi+0x20]
  40d457:	62 f2 7d 20 16 d2    	vpermps ymm2,ymm16,ymm2
  40d45d:	c4 e3 6d 0c d0 80    	vblendps ymm2,ymm2,ymm0,0x80
  40d463:	62 92 6d 28 b8 f2    	vfmadd231ps ymm6,ymm2,ymm26
  40d469:	62 12 6d 28 b8 c1    	vfmadd231ps ymm8,ymm2,ymm25
  40d46f:	62 92 6d 28 b8 e3    	vfmadd231ps ymm4,ymm2,ymm27
  40d475:	62 92 75 28 98 d0    	vfmadd132ps ymm2,ymm1,ymm24
  40d47b:	62 d2 75 40 16 4a 02 	vpermps zmm1,zmm17,ZMMWORD PTR [r10+0x80]
  40d482:	48 83 c0 24          	add    rax,0x24
  40d486:	c5 fd 28 c1          	vmovapd ymm0,ymm1
  40d48a:	62 72 55 20 b8 d0    	vfmadd231ps ymm10,ymm21,ymm0
  40d490:	62 e2 45 20 98 e0    	vfmadd132ps ymm20,ymm23,ymm0
  40d496:	62 e2 4d 20 98 d8    	vfmadd132ps ymm19,ymm22,ymm0
  40d49c:	62 72 6d 20 b8 e0    	vfmadd231ps ymm12,ymm18,ymm0
  40d4a2:	62 f3 7d 48 1b c9 01 	vextractf32x8 ymm1,zmm1,0x1
  40d4a9:	c4 42 75 b8 d5       	vfmadd231ps ymm10,ymm1,ymm13
  40d4ae:	62 72 5d 20 98 f1    	vfmadd132ps ymm14,ymm20,ymm1
  40d4b4:	62 72 65 20 98 f9    	vfmadd132ps ymm15,ymm19,ymm1
  40d4ba:	62 62 1d 28 98 e1    	vfmadd132ps ymm28,ymm12,ymm1
  40d4c0:	c4 c2 7d 18 8a c0 00 	vbroadcastss ymm1,DWORD PTR [r10+0xc0]
  40d4c7:	00 00 
  40d4c9:	62 f2 7d 20 16 c0    	vpermps ymm0,ymm16,ymm0
  40d4cf:	c4 e3 7d 0c c1 80    	vblendps ymm0,ymm0,ymm1,0x80
  40d4d5:	62 92 25 28 b8 ea    	vfmadd231ps ymm5,ymm11,ymm26
  40d4db:	62 92 25 28 b8 f9    	vfmadd231ps ymm7,ymm11,ymm25
  40d4e1:	62 92 25 28 b8 db    	vfmadd231ps ymm3,ymm11,ymm27
  40d4e7:	62 12 7d 28 b8 d3    	vfmadd231ps ymm10,ymm0,ymm27
  40d4ed:	62 62 0d 28 98 d0    	vfmadd132ps ymm26,ymm14,ymm0
  40d4f3:	62 62 05 28 98 c8    	vfmadd132ps ymm25,ymm15,ymm0
  40d4f9:	62 12 35 28 98 d8    	vfmadd132ps ymm11,ymm9,ymm24
  40d4ff:	62 92 1d 20 98 c0    	vfmadd132ps ymm0,ymm28,ymm24
  40d505:	49 01 d3             	add    r11,rdx
  40d508:	49 83 c0 24          	add    r8,0x24
  40d50c:	48 83 c1 24          	add    rcx,0x24
  40d510:	48 83 c7 24          	add    rdi,0x24
  40d514:	49 01 d1             	add    r9,rdx
  40d517:	49 01 d2             	add    r10,rdx
  40d51a:	48 39 c6             	cmp    rsi,rax
  40d51d:	0f 85 1d fb ff ff    	jne    40d040 <zreuse_o4_v3+0x100>
  40d523:	c5 fc 11 1b          	vmovups YMMWORD PTR [rbx],ymm3
  40d527:	c5 fc 11 63 20       	vmovups YMMWORD PTR [rbx+0x20],ymm4
  40d52c:	c5 7c 11 53 40       	vmovups YMMWORD PTR [rbx+0x40],ymm10
  40d531:	c5 fc 11 6b 60       	vmovups YMMWORD PTR [rbx+0x60],ymm5
  40d536:	c5 fc 11 b3 80 00 00 	vmovups YMMWORD PTR [rbx+0x80],ymm6
  40d53d:	00 
  40d53e:	62 61 7c 28 11 53 05 	vmovups YMMWORD PTR [rbx+0xa0],ymm26
  40d545:	c5 fc 11 bb c0 00 00 	vmovups YMMWORD PTR [rbx+0xc0],ymm7
  40d54c:	00 
  40d54d:	c5 7c 11 83 e0 00 00 	vmovups YMMWORD PTR [rbx+0xe0],ymm8
  40d554:	00 
  40d555:	62 61 7c 28 11 4b 08 	vmovups YMMWORD PTR [rbx+0x100],ymm25
  40d55c:	c5 7c 11 9b 20 01 00 	vmovups YMMWORD PTR [rbx+0x120],ymm11
  40d563:	00 
  40d564:	c5 fc 11 93 40 01 00 	vmovups YMMWORD PTR [rbx+0x140],ymm2
  40d56b:	00 
  40d56c:	c5 fc 11 83 60 01 00 	vmovups YMMWORD PTR [rbx+0x160],ymm0
  40d573:	00 
  40d574:	48 81 c3 80 01 00 00 	add    rbx,0x180
  40d57b:	4d 01 f4             	add    r12,r14
  40d57e:	4d 01 f5             	add    r13,r14
  40d581:	4c 01 f6             	add    rsi,r14
  40d584:	48 39 5c 24 f8       	cmp    QWORD PTR [rsp-0x8],rbx
  40d589:	0f 85 51 fa ff ff    	jne    40cfe0 <zreuse_o4_v3+0xa0>
  40d58f:	c5 f8 77             	vzeroupper 
  40d592:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  40d596:	5b                   	pop    rbx
  40d597:	41 5c                	pop    r12
  40d599:	41 5d                	pop    r13
  40d59b:	41 5e                	pop    r14
  40d59d:	41 5f                	pop    r15
  40d59f:	5d                   	pop    rbp
  40d5a0:	c3                   	ret    
  40d5a1:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  40d5a5:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  40d5a9:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  40d5ad:	62 61 7c 28 28 c8    	vmovaps ymm25,ymm0
  40d5b3:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  40d5b7:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  40d5bb:	62 61 7c 28 28 d0    	vmovaps ymm26,ymm0
  40d5c1:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  40d5c5:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  40d5c9:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  40d5cd:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  40d5d1:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  40d5d5:	e9 49 ff ff ff       	jmp    40d523 <zreuse_o4_v3+0x5e3>
  40d5da:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

000000000040d5e0 <zreuse_o8_v3>:
  40d5e0:	55                   	push   rbp
  40d5e1:	48 89 e5             	mov    rbp,rsp
  40d5e4:	41 57                	push   r15
  40d5e6:	41 56                	push   r14
  40d5e8:	41 55                	push   r13
  40d5ea:	41 54                	push   r12
  40d5ec:	53                   	push   rbx
  40d5ed:	48 83 e4 c0          	and    rsp,0xffffffffffffffc0
  40d5f1:	48 81 ec 08 03 00 00 	sub    rsp,0x308
  40d5f8:	48 89 7c 24 c0       	mov    QWORD PTR [rsp-0x40],rdi
  40d5fd:	89 4c 24 e4          	mov    DWORD PTR [rsp-0x1c],ecx
  40d601:	45 85 c0             	test   r8d,r8d
  40d604:	0f 8e 8c 11 00 00    	jle    40e796 <zreuse_o8_v3+0x11b6>
  40d60a:	48 63 c1             	movsxd rax,ecx
  40d60d:	49 89 d5             	mov    r13,rdx
  40d610:	48 8d 14 c0          	lea    rdx,[rax+rax*8]
  40d614:	48 6b c0 6c          	imul   rax,rax,0x6c
  40d618:	89 cb                	mov    ebx,ecx
  40d61a:	48 89 d1             	mov    rcx,rdx
  40d61d:	48 c1 e1 05          	shl    rcx,0x5
  40d621:	48 89 4c 24 d8       	mov    QWORD PTR [rsp-0x28],rcx
  40d626:	48 89 74 24 f0       	mov    QWORD PTR [rsp-0x10],rsi
  40d62b:	48 89 f1             	mov    rcx,rsi
  40d62e:	48 8d 34 06          	lea    rsi,[rsi+rax*1]
  40d632:	48 01 f0             	add    rax,rsi
  40d635:	48 89 04 24          	mov    QWORD PTR [rsp],rax
  40d639:	8d 43 ff             	lea    eax,[rbx-0x1]
  40d63c:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  40d640:	4c 8d 7c 81 24       	lea    r15,[rcx+rax*4+0x24]
  40d645:	41 8d 40 ff          	lea    eax,[r8-0x1]
  40d649:	c1 e8 03             	shr    eax,0x3
  40d64c:	48 8d 04 40          	lea    rax,[rax+rax*2]
  40d650:	48 c1 e0 08          	shl    rax,0x8
  40d654:	49 8d 84 05 00 03 00 	lea    rax,[r13+rax*1+0x300]
  40d65b:	00 
  40d65c:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  40d661:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  40d665:	48 8d 1c 95 00 00 00 	lea    rbx,[rdx*4+0x0]
  40d66c:	00 
  40d66d:	48 c1 e0 02          	shl    rax,0x2
  40d671:	4d 63 f1             	movsxd r14,r9d
  40d674:	48 89 5c 24 b8       	mov    QWORD PTR [rsp-0x48],rbx
  40d679:	48 8d 1c 07          	lea    rbx,[rdi+rax*1]
  40d67d:	4c 0f af f0          	imul   r14,rax
  40d681:	48 01 d8             	add    rax,rbx
  40d684:	48 89 74 24 f8       	mov    QWORD PTR [rsp-0x8],rsi
  40d689:	48 89 5c 24 c8       	mov    QWORD PTR [rsp-0x38],rbx
  40d68e:	48 89 44 24 d0       	mov    QWORD PTR [rsp-0x30],rax
  40d693:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40d69a:	00 00 00 00 
  40d69e:	66 90                	xchg   ax,ax
  40d6a0:	8b 44 24 e4          	mov    eax,DWORD PTR [rsp-0x1c]
  40d6a4:	85 c0                	test   eax,eax
  40d6a6:	0f 8e f9 10 00 00    	jle    40e7a5 <zreuse_o8_v3+0x11c5>
  40d6ac:	48 8b 5c 24 b8       	mov    rbx,QWORD PTR [rsp-0x48]
  40d6b1:	48 8b 44 24 f0       	mov    rax,QWORD PTR [rsp-0x10]
  40d6b6:	48 8b 74 24 f8       	mov    rsi,QWORD PTR [rsp-0x8]
  40d6bb:	48 89 d9             	mov    rcx,rbx
  40d6be:	48 89 da             	mov    rdx,rbx
  40d6c1:	48 8b 3c 24          	mov    rdi,QWORD PTR [rsp]
  40d6c5:	48 01 c1             	add    rcx,rax
  40d6c8:	48 01 f2             	add    rdx,rsi
  40d6cb:	4c 8d 14 19          	lea    r10,[rcx+rbx*1]
  40d6cf:	4c 8d 0c 1a          	lea    r9,[rdx+rbx*1]
  40d6d3:	48 01 fb             	add    rbx,rdi
  40d6d6:	62 01 0c 00 57 f6    	vxorps xmm30,xmm30,xmm30
  40d6dc:	49 89 d8             	mov    r8,rbx
  40d6df:	4c 8b 64 24 c0       	mov    r12,QWORD PTR [rsp-0x40]
  40d6e4:	48 8b 5c 24 d0       	mov    rbx,QWORD PTR [rsp-0x30]
  40d6e9:	4c 8b 5c 24 c8       	mov    r11,QWORD PTR [rsp-0x38]
  40d6ee:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x48],ymm30
  40d6f5:	48 00 00 00 
  40d6f9:	62 01 7c 28 28 e6    	vmovaps ymm28,ymm30
  40d6ff:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm30
  40d706:	c8 01 00 00 
  40d70a:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm30
  40d711:	a8 01 00 00 
  40d715:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x188],ymm30
  40d71c:	88 01 00 00 
  40d720:	62 01 7c 28 28 ee    	vmovaps ymm29,ymm30
  40d726:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x168],ymm30
  40d72d:	68 01 00 00 
  40d731:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x148],ymm30
  40d738:	48 01 00 00 
  40d73c:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x128],ymm30
  40d743:	28 01 00 00 
  40d747:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x108],ymm30
  40d74e:	08 01 00 00 
  40d752:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0xe8],ymm30
  40d759:	e8 00 00 00 
  40d75d:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0xc8],ymm30
  40d764:	c8 00 00 00 
  40d768:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0xa8],ymm30
  40d76f:	a8 00 00 00 
  40d773:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x88],ymm30
  40d77a:	88 00 00 00 
  40d77e:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x68],ymm30
  40d785:	68 00 00 00 
  40d789:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm30
  40d790:	e8 01 00 00 
  40d794:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x208],ymm30
  40d79b:	08 02 00 00 
  40d79f:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x228],ymm30
  40d7a6:	28 02 00 00 
  40d7aa:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x248],ymm30
  40d7b1:	48 02 00 00 
  40d7b5:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x268],ymm30
  40d7bc:	68 02 00 00 
  40d7c0:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x288],ymm30
  40d7c7:	88 02 00 00 
  40d7cb:	62 01 7c 28 28 fe    	vmovaps ymm31,ymm30
  40d7d1:	62 61 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x2a8],ymm30
  40d7d8:	a8 02 00 00 
  40d7dc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  40d7e0:	c4 62 7d 18 26       	vbroadcastss ymm12,DWORD PTR [rsi]
  40d7e5:	62 e1 fd 48 6f 1d 51 	vmovdqa64 zmm19,ZMMWORD PTR [rip+0x4251]        # 411a40 <variants+0x320>
  40d7ec:	42 00 00 
  40d7ef:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  40d7f4:	c4 62 7d 18 29       	vbroadcastss ymm13,DWORD PTR [rcx]
  40d7f9:	c4 42 7d 18 1a       	vbroadcastss ymm11,DWORD PTR [r10]
  40d7fe:	c5 7c 29 a4 24 e8 02 	vmovaps YMMWORD PTR [rsp+0x2e8],ymm12
  40d805:	00 00 
  40d807:	c4 e2 7d 18 3a       	vbroadcastss ymm7,DWORD PTR [rdx]
  40d80c:	62 d2 65 40 16 0c 24 	vpermps zmm1,zmm19,ZMMWORD PTR [r12]
  40d813:	62 e1 7c 28 28 b4 24 	vmovaps ymm22,YMMWORD PTR [rsp+0x228]
  40d81a:	28 02 00 00 
  40d81e:	c5 fc 29 bc 24 c8 02 	vmovaps YMMWORD PTR [rsp+0x2c8],ymm7
  40d825:	00 00 
  40d827:	c5 fd 28 c1          	vmovapd ymm0,ymm1
  40d82b:	62 e1 7c 28 28 bc 24 	vmovaps ymm23,YMMWORD PTR [rsp+0x2a8]
  40d832:	a8 02 00 00 
  40d836:	c4 c2 7d 18 21       	vbroadcastss ymm4,DWORD PTR [r9]
  40d83b:	62 e2 25 28 b8 f0    	vfmadd231ps ymm22,ymm11,ymm0
  40d841:	62 e2 0d 28 b8 f8    	vfmadd231ps ymm23,ymm14,ymm0
  40d847:	62 e1 7c 28 28 8c 24 	vmovaps ymm17,YMMWORD PTR [rsp+0xa8]
  40d84e:	a8 00 00 00 
  40d852:	c5 fc 29 a4 24 a8 02 	vmovaps YMMWORD PTR [rsp+0x2a8],ymm4
  40d859:	00 00 
  40d85b:	62 e2 7d 28 b8 cf    	vfmadd231ps ymm17,ymm0,ymm7
  40d861:	c4 c2 7d 18 7a 04    	vbroadcastss ymm7,DWORD PTR [r10+0x4]
  40d867:	62 f3 7d 48 1b c9 01 	vextractf32x8 ymm1,zmm1,0x1
  40d86e:	c4 62 7d 18 48 04    	vbroadcastss ymm9,DWORD PTR [rax+0x4]
  40d874:	62 e2 75 28 b8 f7    	vfmadd231ps ymm22,ymm1,ymm7
  40d87a:	62 21 7c 28 28 d7    	vmovaps ymm26,ymm23
  40d880:	62 42 75 28 b8 d1    	vfmadd231ps ymm26,ymm1,ymm9
  40d886:	62 61 7c 28 28 8c 24 	vmovaps ymm25,YMMWORD PTR [rsp+0x268]
  40d88d:	68 02 00 00 
  40d891:	c4 62 7d 18 17       	vbroadcastss ymm10,DWORD PTR [rdi]
  40d896:	c4 c2 7d 18 10       	vbroadcastss ymm2,DWORD PTR [r8]
  40d89b:	62 c2 7d 28 18 5c 24 	vbroadcastss ymm19,DWORD PTR [r12+0x40]
  40d8a2:	10 
  40d8a3:	62 e1 fd 28 6f 25 33 	vmovdqa64 ymm20,YMMWORD PTR [rip+0x4333]        # 411be0 <variants+0x4c0>
  40d8aa:	43 00 00 
  40d8ad:	62 e1 7c 28 28 94 24 	vmovaps ymm18,YMMWORD PTR [rsp+0x1e8]
  40d8b4:	e8 01 00 00 
  40d8b8:	62 e1 7c 28 28 84 24 	vmovaps ymm16,YMMWORD PTR [rsp+0x108]
  40d8bf:	08 01 00 00 
  40d8c3:	c5 7c 28 bc 24 68 01 	vmovaps ymm15,YMMWORD PTR [rsp+0x168]
  40d8ca:	00 00 
  40d8cc:	62 61 7c 28 28 9c 24 	vmovaps ymm27,YMMWORD PTR [rsp+0x1c8]
  40d8d3:	c8 01 00 00 
  40d8d7:	62 62 15 28 b8 c8    	vfmadd231ps ymm25,ymm13,ymm0
  40d8dd:	62 62 6d 28 b8 d8    	vfmadd231ps ymm27,ymm2,ymm0
  40d8e3:	62 c2 7d 28 b8 d4    	vfmadd231ps ymm18,ymm0,ymm12
  40d8e9:	62 e2 7d 28 b8 c4    	vfmadd231ps ymm16,ymm0,ymm4
  40d8ef:	c4 62 2d b8 f8       	vfmadd231ps ymm15,ymm10,ymm0
  40d8f4:	62 31 7c 28 28 e3    	vmovaps ymm12,ymm19
  40d8fa:	62 21 7c 28 28 c6    	vmovaps ymm24,ymm22
  40d900:	62 f2 5d 20 16 c0    	vpermps ymm0,ymm20,ymm0
  40d906:	62 e2 7d 28 18 70 02 	vbroadcastss ymm22,DWORD PTR [rax+0x8]
  40d90d:	c4 c3 7d 0c c4 80    	vblendps ymm0,ymm0,ymm12,0x80
  40d913:	c4 62 7d 18 41 04    	vbroadcastss ymm8,DWORD PTR [rcx+0x4]
  40d919:	62 22 7d 28 b8 d6    	vfmadd231ps ymm26,ymm0,ymm22
  40d91f:	62 42 75 28 b8 c8    	vfmadd231ps ymm25,ymm1,ymm8
  40d925:	c4 e2 7d 18 5f 04    	vbroadcastss ymm3,DWORD PTR [rdi+0x4]
  40d92b:	62 c2 7d 28 18 78 01 	vbroadcastss ymm23,DWORD PTR [r8+0x4]
  40d932:	c4 e2 7d 18 76 04    	vbroadcastss ymm6,DWORD PTR [rsi+0x4]
  40d938:	c4 e2 7d 18 6a 04    	vbroadcastss ymm5,DWORD PTR [rdx+0x4]
  40d93e:	c4 c2 7d 18 61 04    	vbroadcastss ymm4,DWORD PTR [r9+0x4]
  40d944:	62 61 7c 28 29 94 24 	vmovaps YMMWORD PTR [rsp+0x268],ymm26
  40d94b:	68 02 00 00 
  40d94f:	62 e2 7d 28 18 69 02 	vbroadcastss ymm21,DWORD PTR [rcx+0x8]
  40d956:	62 e2 75 28 b8 d6    	vfmadd231ps ymm18,ymm1,ymm6
  40d95c:	62 22 7d 28 b8 cd    	vfmadd231ps ymm25,ymm0,ymm21
  40d962:	62 e2 75 28 b8 cd    	vfmadd231ps ymm17,ymm1,ymm5
  40d968:	62 e2 75 28 b8 c4    	vfmadd231ps ymm16,ymm1,ymm4
  40d96e:	c4 62 75 b8 fb       	vfmadd231ps ymm15,ymm1,ymm3
  40d973:	62 b2 25 20 98 cf    	vfmadd132ps ymm1,ymm27,ymm23
  40d979:	62 61 7c 28 29 8c 24 	vmovaps YMMWORD PTR [rsp+0x228],ymm25
  40d980:	28 02 00 00 
  40d984:	62 c2 7d 28 18 62 02 	vbroadcastss ymm20,DWORD PTR [r10+0x8]
  40d98b:	62 21 7c 28 28 d9    	vmovaps ymm27,ymm17
  40d991:	62 22 7d 28 b8 c4    	vfmadd231ps ymm24,ymm0,ymm20
  40d997:	62 61 7c 28 28 8c 24 	vmovaps ymm25,YMMWORD PTR [rsp+0x128]
  40d99e:	28 01 00 00 
  40d9a2:	62 61 7c 28 28 94 24 	vmovaps ymm26,YMMWORD PTR [rsp+0xc8]
  40d9a9:	c8 00 00 00 
  40d9ad:	62 71 fd 28 6f 25 29 	vmovdqa64 ymm12,YMMWORD PTR [rip+0x4229]        # 411be0 <variants+0x4c0>
  40d9b4:	42 00 00 
  40d9b7:	48 83 c0 24          	add    rax,0x24
  40d9bb:	62 61 7c 28 29 84 24 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm24
  40d9c2:	e8 01 00 00 
  40d9c6:	62 e2 7d 28 18 5e 02 	vbroadcastss ymm19,DWORD PTR [rsi+0x8]
  40d9cd:	62 61 7c 28 28 84 24 	vmovaps ymm24,YMMWORD PTR [rsp+0x188]
  40d9d4:	88 01 00 00 
  40d9d8:	62 a2 7d 28 b8 d3    	vfmadd231ps ymm18,ymm0,ymm19
  40d9de:	48 83 c1 24          	add    rcx,0x24
  40d9e2:	49 83 c2 24          	add    r10,0x24
  40d9e6:	48 83 c6 24          	add    rsi,0x24
  40d9ea:	48 83 c2 24          	add    rdx,0x24
  40d9ee:	62 e1 7c 28 29 94 24 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm18
  40d9f5:	c8 01 00 00 
  40d9f9:	62 e2 7d 28 18 52 f9 	vbroadcastss ymm18,DWORD PTR [rdx-0x1c]
  40da00:	49 83 c1 24          	add    r9,0x24
  40da04:	62 22 7d 28 b8 da    	vfmadd231ps ymm27,ymm0,ymm18
  40da0a:	48 83 c7 24          	add    rdi,0x24
  40da0e:	49 83 c0 24          	add    r8,0x24
  40da12:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x168],ymm27
  40da19:	68 01 00 00 
  40da1d:	62 c2 7d 28 18 49 f9 	vbroadcastss ymm17,DWORD PTR [r9-0x1c]
  40da24:	62 61 fd 48 6f 1d 12 	vmovdqa64 zmm27,ZMMWORD PTR [rip+0x4012]        # 411a40 <variants+0x320>
  40da2b:	40 00 00 
  40da2e:	62 a2 7d 28 b8 c1    	vfmadd231ps ymm16,ymm0,ymm17
  40da34:	62 e1 7c 28 29 84 24 	vmovaps YMMWORD PTR [rsp+0x108],ymm16
  40da3b:	08 01 00 00 
  40da3f:	62 e2 7d 28 18 47 f9 	vbroadcastss ymm16,DWORD PTR [rdi-0x1c]
  40da46:	62 32 7d 28 b8 f8    	vfmadd231ps ymm15,ymm0,ymm16
  40da4c:	c5 7c 29 bc 24 a8 00 	vmovaps YMMWORD PTR [rsp+0xa8],ymm15
  40da53:	00 00 
  40da55:	c4 42 7d 18 78 e4    	vbroadcastss ymm15,DWORD PTR [r8-0x1c]
  40da5b:	c4 c2 75 98 c7       	vfmadd132ps ymm0,ymm1,ymm15
  40da60:	62 d2 25 40 16 4c 24 	vpermps zmm1,zmm27,ZMMWORD PTR [r12+0x40]
  40da67:	01 
  40da68:	62 61 7c 28 28 9c 24 	vmovaps ymm27,YMMWORD PTR [rsp+0x68]
  40da6f:	68 00 00 00 
  40da73:	c5 fc 29 44 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm0
  40da79:	c5 fd 28 c1          	vmovapd ymm0,ymm1
  40da7d:	62 62 6d 28 b8 f8    	vfmadd231ps ymm31,ymm2,ymm0
  40da83:	62 62 0d 28 b8 f0    	vfmadd231ps ymm30,ymm14,ymm0
  40da89:	62 62 15 28 b8 e8    	vfmadd231ps ymm29,ymm13,ymm0
  40da8f:	62 62 25 28 b8 e0    	vfmadd231ps ymm28,ymm11,ymm0
  40da95:	62 62 7d 28 b8 9c 24 	vfmadd231ps ymm27,ymm0,YMMWORD PTR [rsp+0x2e8]
  40da9c:	e8 02 00 00 
  40daa0:	62 62 7d 28 b8 94 24 	vfmadd231ps ymm26,ymm0,YMMWORD PTR [rsp+0x2c8]
  40daa7:	c8 02 00 00 
  40daab:	62 62 7d 28 b8 8c 24 	vfmadd231ps ymm25,ymm0,YMMWORD PTR [rsp+0x2a8]
  40dab2:	a8 02 00 00 
  40dab6:	62 62 2d 28 b8 c0    	vfmadd231ps ymm24,ymm10,ymm0
  40dabc:	62 f3 7d 48 1b c9 01 	vextractf32x8 ymm1,zmm1,0x1
  40dac3:	62 42 75 28 b8 f1    	vfmadd231ps ymm30,ymm1,ymm9
  40dac9:	62 42 75 28 b8 e8    	vfmadd231ps ymm29,ymm1,ymm8
  40dacf:	62 62 75 28 b8 e7    	vfmadd231ps ymm28,ymm1,ymm7
  40dad5:	62 62 75 28 b8 de    	vfmadd231ps ymm27,ymm1,ymm6
  40dadb:	62 62 75 28 b8 d5    	vfmadd231ps ymm26,ymm1,ymm5
  40dae1:	62 62 75 28 b8 cc    	vfmadd231ps ymm25,ymm1,ymm4
  40dae7:	62 62 75 28 b8 c3    	vfmadd231ps ymm24,ymm1,ymm3
  40daed:	62 b2 05 20 98 cf    	vfmadd132ps ymm1,ymm31,ymm23
  40daf3:	62 42 7d 28 18 7c 24 	vbroadcastss ymm31,DWORD PTR [r12+0x80]
  40dafa:	20 
  40dafb:	c4 e2 1d 16 c0       	vpermps ymm0,ymm12,ymm0
  40db00:	62 11 7c 28 28 e7    	vmovaps ymm12,ymm31
  40db06:	c4 c3 7d 0c c4 80    	vblendps ymm0,ymm0,ymm12,0x80
  40db0c:	62 61 7c 28 28 f8    	vmovaps ymm31,ymm0
  40db12:	62 42 75 28 98 ff    	vfmadd132ps ymm31,ymm1,ymm15
  40db18:	62 22 7d 28 b8 c0    	vfmadd231ps ymm24,ymm0,ymm16
  40db1e:	62 22 7d 28 b8 f6    	vfmadd231ps ymm30,ymm0,ymm22
  40db24:	62 22 7d 28 b8 ed    	vfmadd231ps ymm29,ymm0,ymm21
  40db2a:	62 22 7d 28 b8 e4    	vfmadd231ps ymm28,ymm0,ymm20
  40db30:	62 61 7c 28 29 bc 24 	vmovaps YMMWORD PTR [rsp+0x128],ymm31
  40db37:	28 01 00 00 
  40db3b:	62 61 fd 48 6f 3d fb 	vmovdqa64 zmm31,ZMMWORD PTR [rip+0x3efb]        # 411a40 <variants+0x320>
  40db42:	3e 00 00 
  40db45:	62 61 7c 28 29 84 24 	vmovaps YMMWORD PTR [rsp+0x188],ymm24
  40db4c:	88 01 00 00 
  40db50:	62 42 05 40 16 44 24 	vpermps zmm24,zmm31,ZMMWORD PTR [r12+0x80]
  40db57:	02 
  40db58:	62 22 7d 28 b8 db    	vfmadd231ps ymm27,ymm0,ymm19
  40db5e:	62 91 fd 28 28 c8    	vmovapd ymm1,ymm24
  40db64:	c4 62 75 a8 b4 24 88 	vfmadd213ps ymm14,ymm1,YMMWORD PTR [rsp+0x288]
  40db6b:	02 00 00 
  40db6e:	c4 62 75 a8 ac 24 48 	vfmadd213ps ymm13,ymm1,YMMWORD PTR [rsp+0x248]
  40db75:	02 00 00 
  40db78:	c4 62 75 a8 9c 24 08 	vfmadd213ps ymm11,ymm1,YMMWORD PTR [rsp+0x208]
  40db7f:	02 00 00 
  40db82:	c5 7c 28 a4 24 e8 02 	vmovaps ymm12,YMMWORD PTR [rsp+0x2e8]
  40db89:	00 00 
  40db8b:	62 61 7c 28 28 bc 24 	vmovaps ymm31,YMMWORD PTR [rsp+0x2c8]
  40db92:	c8 02 00 00 
  40db96:	62 22 7d 28 b8 d2    	vfmadd231ps ymm26,ymm0,ymm18
  40db9c:	62 22 7d 28 b8 c9    	vfmadd231ps ymm25,ymm0,ymm17
  40dba2:	c5 fc 28 84 24 a8 02 	vmovaps ymm0,YMMWORD PTR [rsp+0x2a8]
  40dba9:	00 00 
  40dbab:	62 62 75 28 a8 bc 24 	vfmadd213ps ymm31,ymm1,YMMWORD PTR [rsp+0xe8]
  40dbb2:	e8 00 00 00 
  40dbb6:	c4 e2 75 a8 84 24 48 	vfmadd213ps ymm0,ymm1,YMMWORD PTR [rsp+0x148]
  40dbbd:	01 00 00 
  40dbc0:	c4 62 75 a8 a4 24 88 	vfmadd213ps ymm12,ymm1,YMMWORD PTR [rsp+0x88]
  40dbc7:	00 00 00 
  40dbca:	c4 62 75 a8 94 24 a8 	vfmadd213ps ymm10,ymm1,YMMWORD PTR [rsp+0x1a8]
  40dbd1:	01 00 00 
  40dbd4:	c4 e2 75 a8 54 24 48 	vfmadd213ps ymm2,ymm1,YMMWORD PTR [rsp+0x48]
  40dbdb:	62 03 7d 48 1b c0 01 	vextractf32x8 ymm24,zmm24,0x1
  40dbe2:	62 92 05 20 98 e8    	vfmadd132ps ymm5,ymm31,ymm24
  40dbe8:	62 72 3d 20 b8 df    	vfmadd231ps ymm11,ymm24,ymm7
  40dbee:	62 92 1d 28 98 f0    	vfmadd132ps ymm6,ymm12,ymm24
  40dbf4:	62 92 7d 28 98 e0    	vfmadd132ps ymm4,ymm0,ymm24
  40dbfa:	62 f1 fd 28 6f 3d dc 	vmovdqa64 ymm7,YMMWORD PTR [rip+0x3fdc]        # 411be0 <variants+0x4c0>
  40dc01:	3f 00 00 
  40dc04:	c4 c2 7d 18 84 24 c0 	vbroadcastss ymm0,DWORD PTR [r12+0xc0]
  40dc0b:	00 00 00 
  40dc0e:	62 52 3d 20 b8 f1    	vfmadd231ps ymm14,ymm24,ymm9
  40dc14:	62 52 3d 20 b8 e8    	vfmadd231ps ymm13,ymm24,ymm8
  40dc1a:	62 72 3d 20 b8 d3    	vfmadd231ps ymm10,ymm24,ymm3
  40dc20:	62 b2 3d 20 b8 d7    	vfmadd231ps ymm2,ymm24,ymm23
  40dc26:	c4 e2 45 16 c9       	vpermps ymm1,ymm7,ymm1
  40dc2b:	c4 e3 75 0c c8 80    	vblendps ymm1,ymm1,ymm0,0x80
  40dc31:	62 b1 7c 28 28 fa    	vmovaps ymm7,ymm18
  40dc37:	c4 e2 55 98 f9       	vfmadd132ps ymm7,ymm5,ymm1
  40dc3c:	62 b1 7c 28 28 e9    	vmovaps ymm5,ymm17
  40dc42:	62 e2 4d 28 98 d9    	vfmadd132ps ymm19,ymm6,ymm1
  40dc48:	c4 e2 5d 98 e9       	vfmadd132ps ymm5,ymm4,ymm1
  40dc4d:	c5 fc 28 f1          	vmovaps ymm6,ymm1
  40dc51:	62 b1 7c 28 28 e0    	vmovaps ymm4,ymm16
  40dc57:	62 e2 0d 28 98 f1    	vfmadd132ps ymm22,ymm14,ymm1
  40dc5d:	62 e2 15 28 98 e9    	vfmadd132ps ymm21,ymm13,ymm1
  40dc63:	62 e2 25 28 98 e1    	vfmadd132ps ymm20,ymm11,ymm1
  40dc69:	c4 e2 2d 98 e1       	vfmadd132ps ymm4,ymm10,ymm1
  40dc6e:	c4 c2 6d 98 f7       	vfmadd132ps ymm6,ymm2,ymm15
  40dc73:	62 e1 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x208],ymm19
  40dc7a:	08 02 00 00 
  40dc7e:	c5 fc 29 bc 24 a8 01 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm7
  40dc85:	00 00 
  40dc87:	62 e1 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x2a8],ymm22
  40dc8e:	a8 02 00 00 
  40dc92:	c5 fc 29 a4 24 e8 00 	vmovaps YMMWORD PTR [rsp+0xe8],ymm4
  40dc99:	00 00 
  40dc9b:	c5 fc 29 b4 24 c8 00 	vmovaps YMMWORD PTR [rsp+0xc8],ymm6
  40dca2:	00 00 
  40dca4:	62 e1 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x288],ymm21
  40dcab:	88 02 00 00 
  40dcaf:	62 e1 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x248],ymm20
  40dcb6:	48 02 00 00 
  40dcba:	c5 fc 29 ac 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm5
  40dcc1:	00 00 
  40dcc3:	c4 e2 7d 18 52 e8    	vbroadcastss ymm2,DWORD PTR [rdx-0x18]
  40dcc9:	62 f1 fd 48 6f 35 6d 	vmovdqa64 zmm6,ZMMWORD PTR [rip+0x3d6d]        # 411a40 <variants+0x320>
  40dcd0:	3d 00 00 
  40dcd3:	62 62 7d 28 18 46 fa 	vbroadcastss ymm24,DWORD PTR [rsi-0x18]
  40dcda:	62 e2 7d 28 18 70 fa 	vbroadcastss ymm22,DWORD PTR [rax-0x18]
  40dce1:	62 e2 7d 28 18 69 fa 	vbroadcastss ymm21,DWORD PTR [rcx-0x18]
  40dce8:	62 c2 7d 28 18 62 fa 	vbroadcastss ymm20,DWORD PTR [r10-0x18]
  40dcef:	62 d2 4d 48 16 0b    	vpermps zmm1,zmm6,ZMMWORD PTR [r11]
  40dcf5:	c5 fc 29 94 24 e8 02 	vmovaps YMMWORD PTR [rsp+0x2e8],ymm2
  40dcfc:	00 00 
  40dcfe:	c4 c2 7d 18 69 e8    	vbroadcastss ymm5,DWORD PTR [r9-0x18]
  40dd04:	62 e1 7c 28 28 8c 24 	vmovaps ymm17,YMMWORD PTR [rsp+0x268]
  40dd0b:	68 02 00 00 
  40dd0f:	62 e1 7c 28 28 bc 24 	vmovaps ymm23,YMMWORD PTR [rsp+0x228]
  40dd16:	28 02 00 00 
  40dd1a:	c5 7c 28 b4 24 e8 01 	vmovaps ymm14,YMMWORD PTR [rsp+0x1e8]
  40dd21:	00 00 
  40dd23:	c5 7c 28 ac 24 c8 01 	vmovaps ymm13,YMMWORD PTR [rsp+0x1c8]
  40dd2a:	00 00 
  40dd2c:	c5 7c 28 9c 24 68 01 	vmovaps ymm11,YMMWORD PTR [rsp+0x168]
  40dd33:	00 00 
  40dd35:	c5 7c 28 94 24 08 01 	vmovaps ymm10,YMMWORD PTR [rsp+0x108]
  40dd3c:	00 00 
  40dd3e:	62 e2 7d 28 18 47 fa 	vbroadcastss ymm16,DWORD PTR [rdi-0x18]
  40dd45:	c5 7c 28 bc 24 a8 00 	vmovaps ymm15,YMMWORD PTR [rsp+0xa8]
  40dd4c:	00 00 
  40dd4e:	c5 fd 28 c1          	vmovapd ymm0,ymm1
  40dd52:	62 72 7d 20 b8 f8    	vfmadd231ps ymm15,ymm16,ymm0
  40dd58:	62 e2 55 20 b8 f8    	vfmadd231ps ymm23,ymm21,ymm0
  40dd5e:	c4 62 7d b8 da       	vfmadd231ps ymm11,ymm0,ymm2
  40dd63:	62 e1 7c 28 28 94 24 	vmovaps ymm18,YMMWORD PTR [rsp+0x28]
  40dd6a:	28 00 00 00 
  40dd6e:	62 e2 4d 20 b8 c8    	vfmadd231ps ymm17,ymm22,ymm0
  40dd74:	c5 7c 29 fa          	vmovaps ymm2,ymm15
  40dd78:	c4 42 7d 18 78 e8    	vbroadcastss ymm15,DWORD PTR [r8-0x18]
  40dd7e:	c5 7c 28 c5          	vmovaps ymm8,ymm5
  40dd82:	62 e2 05 28 b8 d0    	vfmadd231ps ymm18,ymm15,ymm0
  40dd88:	62 72 5d 20 b8 f0    	vfmadd231ps ymm14,ymm20,ymm0
  40dd8e:	62 12 7d 28 b8 e8    	vfmadd231ps ymm13,ymm0,ymm24
  40dd94:	c4 62 7d b8 d5       	vfmadd231ps ymm10,ymm0,ymm5
  40dd99:	c4 e2 7d 18 69 ec    	vbroadcastss ymm5,DWORD PTR [rcx-0x14]
  40dd9f:	c4 62 7d 18 48 ec    	vbroadcastss ymm9,DWORD PTR [rax-0x14]
  40dda5:	62 f3 7d 48 1b c9 01 	vextractf32x8 ymm1,zmm1,0x1
  40ddac:	c5 fc 29 ac 24 c8 02 	vmovaps YMMWORD PTR [rsp+0x2c8],ymm5
  40ddb3:	00 00 
  40ddb5:	c4 c2 7d 18 7a ec    	vbroadcastss ymm7,DWORD PTR [r10-0x14]
  40ddbb:	c4 e2 7d 18 5f ec    	vbroadcastss ymm3,DWORD PTR [rdi-0x14]
  40ddc1:	62 c2 7d 28 18 58 fb 	vbroadcastss ymm19,DWORD PTR [r8-0x14]
  40ddc8:	c4 e2 7d 18 76 ec    	vbroadcastss ymm6,DWORD PTR [rsi-0x14]
  40ddce:	c4 c2 7d 18 61 ec    	vbroadcastss ymm4,DWORD PTR [r9-0x14]
  40ddd4:	62 e2 75 28 b8 fd    	vfmadd231ps ymm23,ymm1,ymm5
  40ddda:	c4 e2 7d 18 6a ec    	vbroadcastss ymm5,DWORD PTR [rdx-0x14]
  40dde0:	62 c2 75 28 b8 c9    	vfmadd231ps ymm17,ymm1,ymm9
  40dde6:	c4 e2 75 b8 d3       	vfmadd231ps ymm2,ymm1,ymm3
  40ddeb:	c4 62 75 b8 f7       	vfmadd231ps ymm14,ymm1,ymm7
  40ddf0:	c4 62 75 b8 ee       	vfmadd231ps ymm13,ymm1,ymm6
  40ddf5:	c4 62 75 b8 dd       	vfmadd231ps ymm11,ymm1,ymm5
  40ddfa:	c4 62 75 b8 d4       	vfmadd231ps ymm10,ymm1,ymm4
  40ddff:	62 71 fd 28 6f 25 d7 	vmovdqa64 ymm12,YMMWORD PTR [rip+0x3dd7]        # 411be0 <variants+0x4c0>
  40de06:	3d 00 00 
  40de09:	62 b2 6d 20 98 cb    	vfmadd132ps ymm1,ymm18,ymm19
  40de0f:	62 c2 7d 28 18 53 10 	vbroadcastss ymm18,DWORD PTR [r11+0x40]
  40de16:	c4 e2 1d 16 c0       	vpermps ymm0,ymm12,ymm0
  40de1b:	62 31 7c 28 28 e2    	vmovaps ymm12,ymm18
  40de21:	62 e2 7d 28 18 50 fc 	vbroadcastss ymm18,DWORD PTR [rax-0x10]
  40de28:	c4 c3 7d 0c c4 80    	vblendps ymm0,ymm0,ymm12,0x80
  40de2e:	62 a2 7d 28 b8 ca    	vfmadd231ps ymm17,ymm0,ymm18
  40de34:	c5 7c 28 e2          	vmovaps ymm12,ymm2
  40de38:	4d 01 f4             	add    r12,r14
  40de3b:	62 e1 7c 28 29 8c 24 	vmovaps YMMWORD PTR [rsp+0x228],ymm17
  40de42:	28 02 00 00 
  40de46:	62 e2 7d 28 18 49 fc 	vbroadcastss ymm17,DWORD PTR [rcx-0x10]
  40de4d:	62 a2 7d 28 b8 f9    	vfmadd231ps ymm23,ymm0,ymm17
  40de53:	62 e1 7c 28 29 bc 24 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm23
  40de5a:	e8 01 00 00 
  40de5e:	62 42 7d 28 18 7a fc 	vbroadcastss ymm31,DWORD PTR [r10-0x10]
  40de65:	62 12 7d 28 b8 f7    	vfmadd231ps ymm14,ymm0,ymm31
  40de6b:	c5 7c 29 b4 24 c8 01 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm14
  40de72:	00 00 
  40de74:	62 e2 7d 28 18 7e fc 	vbroadcastss ymm23,DWORD PTR [rsi-0x10]
  40de7b:	62 32 7d 28 b8 ef    	vfmadd231ps ymm13,ymm0,ymm23
  40de81:	c5 7c 29 ac 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm13
  40de88:	00 00 
  40de8a:	c4 62 7d 18 72 f0    	vbroadcastss ymm14,DWORD PTR [rdx-0x10]
  40de90:	c4 42 7d b8 de       	vfmadd231ps ymm11,ymm0,ymm14
  40de95:	c5 7c 29 9c 24 08 01 	vmovaps YMMWORD PTR [rsp+0x108],ymm11
  40de9c:	00 00 
  40de9e:	c4 42 7d 18 69 f0    	vbroadcastss ymm13,DWORD PTR [r9-0x10]
  40dea4:	c4 42 7d b8 d5       	vfmadd231ps ymm10,ymm0,ymm13
  40dea9:	c5 7c 29 94 24 a8 00 	vmovaps YMMWORD PTR [rsp+0xa8],ymm10
  40deb0:	00 00 
  40deb2:	c4 62 7d 18 5f f0    	vbroadcastss ymm11,DWORD PTR [rdi-0x10]
  40deb8:	c4 42 7d b8 e3       	vfmadd231ps ymm12,ymm0,ymm11
  40debd:	c5 7c 29 a4 24 88 00 	vmovaps YMMWORD PTR [rsp+0x88],ymm12
  40dec4:	00 00 
  40dec6:	c4 42 7d 18 50 f0    	vbroadcastss ymm10,DWORD PTR [r8-0x10]
  40decc:	62 11 7c 28 28 e0    	vmovaps ymm12,ymm24
  40ded2:	c4 c2 75 98 c2       	vfmadd132ps ymm0,ymm1,ymm10
  40ded7:	c5 fc 29 44 24 68    	vmovaps YMMWORD PTR [rsp+0x68],ymm0
  40dedd:	62 f1 fd 48 6f 05 59 	vmovdqa64 zmm0,ZMMWORD PTR [rip+0x3b59]        # 411a40 <variants+0x320>
  40dee4:	3b 00 00 
  40dee7:	c5 fc 28 8c 24 28 01 	vmovaps ymm1,YMMWORD PTR [rsp+0x128]
  40deee:	00 00 
  40def0:	62 d2 7d 48 16 43 01 	vpermps zmm0,zmm0,ZMMWORD PTR [r11+0x40]
  40def7:	c5 7c 29 84 24 68 02 	vmovaps YMMWORD PTR [rsp+0x268],ymm8
  40defe:	00 00 
  40df00:	c5 fd 28 d0          	vmovapd ymm2,ymm0
  40df04:	62 02 6d 28 b8 d8    	vfmadd231ps ymm27,ymm2,ymm24
  40df0a:	62 61 7c 28 28 84 24 	vmovaps ymm24,YMMWORD PTR [rsp+0x188]
  40df11:	88 01 00 00 
  40df15:	c4 e2 05 b8 ca       	vfmadd231ps ymm1,ymm15,ymm2
  40df1a:	62 62 4d 20 b8 f2    	vfmadd231ps ymm30,ymm22,ymm2
  40df20:	62 62 55 20 b8 ea    	vfmadd231ps ymm29,ymm21,ymm2
  40df26:	62 62 5d 20 b8 e2    	vfmadd231ps ymm28,ymm20,ymm2
  40df2c:	62 62 6d 28 b8 94 24 	vfmadd231ps ymm26,ymm2,YMMWORD PTR [rsp+0x2e8]
  40df33:	e8 02 00 00 
  40df37:	62 42 6d 28 b8 c8    	vfmadd231ps ymm25,ymm2,ymm8
  40df3d:	62 62 7d 20 b8 c2    	vfmadd231ps ymm24,ymm16,ymm2
  40df43:	62 f3 7d 48 1b c0 01 	vextractf32x8 ymm0,zmm0,0x1
  40df4a:	62 42 7d 28 b8 f1    	vfmadd231ps ymm30,ymm0,ymm9
  40df50:	62 62 7d 28 b8 ac 24 	vfmadd231ps ymm29,ymm0,YMMWORD PTR [rsp+0x2c8]
  40df57:	c8 02 00 00 
  40df5b:	62 62 7d 28 b8 e7    	vfmadd231ps ymm28,ymm0,ymm7
  40df61:	62 62 7d 28 b8 de    	vfmadd231ps ymm27,ymm0,ymm6
  40df67:	62 62 7d 28 b8 d5    	vfmadd231ps ymm26,ymm0,ymm5
  40df6d:	62 62 7d 28 b8 cc    	vfmadd231ps ymm25,ymm0,ymm4
  40df73:	62 62 7d 28 b8 c3    	vfmadd231ps ymm24,ymm0,ymm3
  40df79:	62 71 fd 28 6f 05 5d 	vmovdqa64 ymm8,YMMWORD PTR [rip+0x3c5d]        # 411be0 <variants+0x4c0>
  40df80:	3c 00 00 
  40df83:	62 b2 75 28 98 c3    	vfmadd132ps ymm0,ymm1,ymm19
  40df89:	c4 c2 7d 18 8b 80 00 	vbroadcastss ymm1,DWORD PTR [r11+0x80]
  40df90:	00 00 
  40df92:	c4 e2 3d 16 d2       	vpermps ymm2,ymm8,ymm2
  40df97:	c4 e3 6d 0c d1 80    	vblendps ymm2,ymm2,ymm1,0x80
  40df9d:	c5 fc 28 ca          	vmovaps ymm1,ymm2
  40dfa1:	c4 c2 7d 98 ca       	vfmadd132ps ymm1,ymm0,ymm10
  40dfa6:	62 f1 fd 48 6f 05 90 	vmovdqa64 zmm0,ZMMWORD PTR [rip+0x3a90]        # 411a40 <variants+0x320>
  40dfad:	3a 00 00 
  40dfb0:	62 22 6d 28 b8 f2    	vfmadd231ps ymm30,ymm2,ymm18
  40dfb6:	62 22 6d 28 b8 e9    	vfmadd231ps ymm29,ymm2,ymm17
  40dfbc:	62 02 6d 28 b8 e7    	vfmadd231ps ymm28,ymm2,ymm31
  40dfc2:	c5 fc 29 8c 24 88 01 	vmovaps YMMWORD PTR [rsp+0x188],ymm1
  40dfc9:	00 00 
  40dfcb:	62 d2 7d 48 16 4b 02 	vpermps zmm1,zmm0,ZMMWORD PTR [r11+0x80]
  40dfd2:	62 22 6d 28 b8 df    	vfmadd231ps ymm27,ymm2,ymm23
  40dfd8:	62 42 6d 28 b8 d6    	vfmadd231ps ymm26,ymm2,ymm14
  40dfde:	62 42 6d 28 b8 cd    	vfmadd231ps ymm25,ymm2,ymm13
  40dfe4:	62 42 6d 28 b8 c3    	vfmadd231ps ymm24,ymm2,ymm11
  40dfea:	c5 fc 28 94 24 e8 02 	vmovaps ymm2,YMMWORD PTR [rsp+0x2e8]
  40dff1:	00 00 
  40dff3:	c5 fd 28 c1          	vmovapd ymm0,ymm1
  40dff7:	c4 e2 7d a8 94 24 a8 	vfmadd213ps ymm2,ymm0,YMMWORD PTR [rsp+0x1a8]
  40dffe:	01 00 00 
  40e001:	c4 62 7d a8 a4 24 08 	vfmadd213ps ymm12,ymm0,YMMWORD PTR [rsp+0x208]
  40e008:	02 00 00 
  40e00b:	62 e2 7d 28 a8 a4 24 	vfmadd213ps ymm20,ymm0,YMMWORD PTR [rsp+0x248]
  40e012:	48 02 00 00 
  40e016:	62 e2 7d 28 a8 ac 24 	vfmadd213ps ymm21,ymm0,YMMWORD PTR [rsp+0x288]
  40e01d:	88 02 00 00 
  40e021:	62 e2 7d 28 a8 84 24 	vfmadd213ps ymm16,ymm0,YMMWORD PTR [rsp+0xe8]
  40e028:	e8 00 00 00 
  40e02c:	c5 7c 28 c2          	vmovaps ymm8,ymm2
  40e030:	c5 fc 28 94 24 68 02 	vmovaps ymm2,YMMWORD PTR [rsp+0x268]
  40e037:	00 00 
  40e039:	62 e2 7d 28 a8 b4 24 	vfmadd213ps ymm22,ymm0,YMMWORD PTR [rsp+0x2a8]
  40e040:	a8 02 00 00 
  40e044:	c4 e2 7d a8 94 24 48 	vfmadd213ps ymm2,ymm0,YMMWORD PTR [rsp+0x148]
  40e04b:	01 00 00 
  40e04e:	c4 62 7d a8 bc 24 c8 	vfmadd213ps ymm15,ymm0,YMMWORD PTR [rsp+0xc8]
  40e055:	00 00 00 
  40e058:	62 f3 7d 48 1b c9 01 	vextractf32x8 ymm1,zmm1,0x1
  40e05f:	c4 e2 1d 98 f1       	vfmadd132ps ymm6,ymm12,ymm1
  40e064:	62 e2 75 28 b8 e7    	vfmadd231ps ymm20,ymm1,ymm7
  40e06a:	c4 e2 3d 98 e9       	vfmadd132ps ymm5,ymm8,ymm1
  40e06f:	62 f1 fd 28 6f 3d 67 	vmovdqa64 ymm7,YMMWORD PTR [rip+0x3b67]        # 411be0 <variants+0x4c0>
  40e076:	3b 00 00 
  40e079:	62 c2 75 28 b8 f1    	vfmadd231ps ymm22,ymm1,ymm9
  40e07f:	62 e2 75 28 b8 ac 24 	vfmadd231ps ymm21,ymm1,YMMWORD PTR [rsp+0x2c8]
  40e086:	c8 02 00 00 
  40e08a:	c4 e2 6d 98 e1       	vfmadd132ps ymm4,ymm2,ymm1
  40e08f:	62 e2 75 28 b8 c3    	vfmadd231ps ymm16,ymm1,ymm3
  40e095:	62 32 75 28 b8 fb    	vfmadd231ps ymm15,ymm1,ymm19
  40e09b:	c4 c2 7d 18 8b c0 00 	vbroadcastss ymm1,DWORD PTR [r11+0xc0]
  40e0a2:	00 00 
  40e0a4:	c4 e2 45 16 c0       	vpermps ymm0,ymm7,ymm0
  40e0a9:	c4 e3 7d 0c c1 80    	vblendps ymm0,ymm0,ymm1,0x80
  40e0af:	62 b1 7c 28 28 d7    	vmovaps ymm2,ymm23
  40e0b5:	c4 e2 4d 98 d0       	vfmadd132ps ymm2,ymm6,ymm0
  40e0ba:	c5 7c 29 f6          	vmovaps ymm6,ymm14
  40e0be:	c4 e2 55 98 f0       	vfmadd132ps ymm6,ymm5,ymm0
  40e0c3:	c5 7c 29 ed          	vmovaps ymm5,ymm13
  40e0c7:	c4 e2 5d 98 e8       	vfmadd132ps ymm5,ymm4,ymm0
  40e0cc:	62 b1 7c 28 28 f9    	vmovaps ymm7,ymm17
  40e0d2:	c5 7c 29 dc          	vmovaps ymm4,ymm11
  40e0d6:	62 e2 4d 20 98 d0    	vfmadd132ps ymm18,ymm22,ymm0
  40e0dc:	62 f2 55 20 98 f8    	vfmadd132ps ymm7,ymm21,ymm0
  40e0e2:	62 62 5d 20 98 f8    	vfmadd132ps ymm31,ymm20,ymm0
  40e0e8:	62 f2 7d 20 98 e0    	vfmadd132ps ymm4,ymm16,ymm0
  40e0ee:	c4 c2 05 98 c2       	vfmadd132ps ymm0,ymm15,ymm10
  40e0f3:	62 e1 7c 28 29 94 24 	vmovaps YMMWORD PTR [rsp+0x288],ymm18
  40e0fa:	88 02 00 00 
  40e0fe:	c5 fc 29 bc 24 48 02 	vmovaps YMMWORD PTR [rsp+0x248],ymm7
  40e105:	00 00 
  40e107:	62 61 7c 28 29 bc 24 	vmovaps YMMWORD PTR [rsp+0x208],ymm31
  40e10e:	08 02 00 00 
  40e112:	c5 fc 29 94 24 a8 01 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm2
  40e119:	00 00 
  40e11b:	c5 fc 29 b4 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm6
  40e122:	00 00 
  40e124:	c5 fc 29 ac 24 e8 00 	vmovaps YMMWORD PTR [rsp+0xe8],ymm5
  40e12b:	00 00 
  40e12d:	c5 fc 29 64 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm4
  40e133:	c5 fc 29 44 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm0
  40e139:	62 f1 fd 48 6f 3d fd 	vmovdqa64 zmm7,ZMMWORD PTR [rip+0x38fd]        # 411a40 <variants+0x320>
  40e140:	38 00 00 
  40e143:	c4 c2 7d 18 71 f4    	vbroadcastss ymm6,DWORD PTR [r9-0xc]
  40e149:	62 f2 45 48 16 0b    	vpermps zmm1,zmm7,ZMMWORD PTR [rbx]
  40e14f:	62 62 7d 28 18 7e fd 	vbroadcastss ymm31,DWORD PTR [rsi-0xc]
  40e156:	c4 62 7d 18 62 f4    	vbroadcastss ymm12,DWORD PTR [rdx-0xc]
  40e15c:	62 e2 7d 28 18 50 fd 	vbroadcastss ymm18,DWORD PTR [rax-0xc]
  40e163:	62 e2 7d 28 18 49 fd 	vbroadcastss ymm17,DWORD PTR [rcx-0xc]
  40e16a:	c4 42 7d 18 6a f4    	vbroadcastss ymm13,DWORD PTR [r10-0xc]
  40e170:	62 e1 7c 28 28 bc 24 	vmovaps ymm23,YMMWORD PTR [rsp+0x228]
  40e177:	28 02 00 00 
  40e17b:	c5 fc 29 b4 24 e8 02 	vmovaps YMMWORD PTR [rsp+0x2e8],ymm6
  40e182:	00 00 
  40e184:	62 e1 7c 28 28 b4 24 	vmovaps ymm22,YMMWORD PTR [rsp+0x1c8]
  40e18b:	c8 01 00 00 
  40e18f:	c5 fd 28 c1          	vmovapd ymm0,ymm1
  40e193:	c4 62 7d 18 5f f4    	vbroadcastss ymm11,DWORD PTR [rdi-0xc]
  40e199:	c4 42 7d 18 50 f4    	vbroadcastss ymm10,DWORD PTR [r8-0xc]
  40e19f:	c5 7c 28 b4 24 e8 01 	vmovaps ymm14,YMMWORD PTR [rsp+0x1e8]
  40e1a6:	00 00 
  40e1a8:	62 e1 7c 28 28 ac 24 	vmovaps ymm21,YMMWORD PTR [rsp+0x168]
  40e1af:	68 01 00 00 
  40e1b3:	62 e1 7c 28 28 a4 24 	vmovaps ymm20,YMMWORD PTR [rsp+0x108]
  40e1ba:	08 01 00 00 
  40e1be:	62 e1 7c 28 28 9c 24 	vmovaps ymm19,YMMWORD PTR [rsp+0xa8]
  40e1c5:	a8 00 00 00 
  40e1c9:	62 e1 7c 28 28 84 24 	vmovaps ymm16,YMMWORD PTR [rsp+0x88]
  40e1d0:	88 00 00 00 
  40e1d4:	c5 fc 28 5c 24 68    	vmovaps ymm3,YMMWORD PTR [rsp+0x68]
  40e1da:	62 e2 6d 20 b8 f8    	vfmadd231ps ymm23,ymm18,ymm0
  40e1e0:	62 e2 15 28 b8 f0    	vfmadd231ps ymm22,ymm13,ymm0
  40e1e6:	c4 42 7d 18 42 f8    	vbroadcastss ymm8,DWORD PTR [r10-0x8]
  40e1ec:	62 72 75 20 b8 f0    	vfmadd231ps ymm14,ymm17,ymm0
  40e1f2:	62 82 7d 28 b8 ef    	vfmadd231ps ymm21,ymm0,ymm31
  40e1f8:	62 c2 7d 28 b8 e4    	vfmadd231ps ymm20,ymm0,ymm12
  40e1fe:	62 e2 7d 28 b8 de    	vfmadd231ps ymm19,ymm0,ymm6
  40e204:	62 e2 25 28 b8 c0    	vfmadd231ps ymm16,ymm11,ymm0
  40e20a:	c4 e2 2d b8 d8       	vfmadd231ps ymm3,ymm10,ymm0
  40e20f:	c4 62 7d 18 78 f8    	vbroadcastss ymm15,DWORD PTR [rax-0x8]
  40e215:	c4 62 7d 18 49 f8    	vbroadcastss ymm9,DWORD PTR [rcx-0x8]
  40e21b:	c5 7c 29 84 24 c8 02 	vmovaps YMMWORD PTR [rsp+0x2c8],ymm8
  40e222:	00 00 
  40e224:	62 f3 7d 48 1b c9 01 	vextractf32x8 ymm1,zmm1,0x1
  40e22b:	c4 c2 7d 18 50 f8    	vbroadcastss ymm2,DWORD PTR [r8-0x8]
  40e231:	c4 e2 7d 18 7e f8    	vbroadcastss ymm7,DWORD PTR [rsi-0x8]
  40e237:	c4 e2 7d 18 72 f8    	vbroadcastss ymm6,DWORD PTR [rdx-0x8]
  40e23d:	c4 c2 7d 18 69 f8    	vbroadcastss ymm5,DWORD PTR [r9-0x8]
  40e243:	c4 e2 7d 18 67 f8    	vbroadcastss ymm4,DWORD PTR [rdi-0x8]
  40e249:	62 c2 75 28 b8 f0    	vfmadd231ps ymm22,ymm1,ymm8
  40e24f:	62 c2 75 28 b8 ff    	vfmadd231ps ymm23,ymm1,ymm15
  40e255:	62 71 fd 28 6f 05 81 	vmovdqa64 ymm8,YMMWORD PTR [rip+0x3981]        # 411be0 <variants+0x4c0>
  40e25c:	39 00 00 
  40e25f:	c4 e2 75 b8 da       	vfmadd231ps ymm3,ymm1,ymm2
  40e264:	c4 42 75 b8 f1       	vfmadd231ps ymm14,ymm1,ymm9
  40e269:	62 e2 75 28 b8 ef    	vfmadd231ps ymm21,ymm1,ymm7
  40e26f:	62 e2 75 28 b8 e6    	vfmadd231ps ymm20,ymm1,ymm6
  40e275:	62 e2 75 28 b8 dd    	vfmadd231ps ymm19,ymm1,ymm5
  40e27b:	62 e2 75 28 b8 c4    	vfmadd231ps ymm16,ymm1,ymm4
  40e281:	c4 e2 7d 18 4b 40    	vbroadcastss ymm1,DWORD PTR [rbx+0x40]
  40e287:	c4 e2 3d 16 c0       	vpermps ymm0,ymm8,ymm0
  40e28c:	c4 e3 7d 0c c9 80    	vblendps ymm1,ymm0,ymm1,0x80
  40e292:	c4 e2 7d 18 40 fc    	vbroadcastss ymm0,DWORD PTR [rax-0x4]
  40e298:	4d 01 f3             	add    r11,r14
  40e29b:	62 e2 75 28 b8 f8    	vfmadd231ps ymm23,ymm1,ymm0
  40e2a1:	62 e1 7c 28 29 bc 24 	vmovaps YMMWORD PTR [rsp+0x2a8],ymm23
  40e2a8:	a8 02 00 00 
  40e2ac:	62 e2 7d 28 18 79 ff 	vbroadcastss ymm23,DWORD PTR [rcx-0x4]
  40e2b3:	62 32 75 28 b8 f7    	vfmadd231ps ymm14,ymm1,ymm23
  40e2b9:	c5 7c 29 b4 24 68 02 	vmovaps YMMWORD PTR [rsp+0x268],ymm14
  40e2c0:	00 00 
  40e2c2:	c4 42 7d 18 72 fc    	vbroadcastss ymm14,DWORD PTR [r10-0x4]
  40e2c8:	62 c2 75 28 b8 f6    	vfmadd231ps ymm22,ymm1,ymm14
  40e2ce:	62 e1 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x228],ymm22
  40e2d5:	28 02 00 00 
  40e2d9:	62 e2 7d 28 18 76 ff 	vbroadcastss ymm22,DWORD PTR [rsi-0x4]
  40e2e0:	62 a2 75 28 b8 ee    	vfmadd231ps ymm21,ymm1,ymm22
  40e2e6:	62 e1 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm21
  40e2ed:	e8 01 00 00 
  40e2f1:	62 e2 7d 28 18 6a ff 	vbroadcastss ymm21,DWORD PTR [rdx-0x4]
  40e2f8:	62 a2 75 28 b8 e5    	vfmadd231ps ymm20,ymm1,ymm21
  40e2fe:	62 e1 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0xa8],ymm20
  40e305:	a8 00 00 00 
  40e309:	62 c2 7d 28 18 61 ff 	vbroadcastss ymm20,DWORD PTR [r9-0x4]
  40e310:	62 a2 75 28 b8 dc    	vfmadd231ps ymm19,ymm1,ymm20
  40e316:	62 e1 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x108],ymm19
  40e31d:	08 01 00 00 
  40e321:	62 e2 7d 28 18 5f ff 	vbroadcastss ymm19,DWORD PTR [rdi-0x4]
  40e328:	62 a2 75 28 b8 c3    	vfmadd231ps ymm16,ymm1,ymm19
  40e32e:	62 e1 7c 28 29 84 24 	vmovaps YMMWORD PTR [rsp+0x168],ymm16
  40e335:	68 01 00 00 
  40e339:	62 c2 7d 28 18 40 ff 	vbroadcastss ymm16,DWORD PTR [r8-0x4]
  40e340:	62 61 7c 28 29 bc 24 	vmovaps YMMWORD PTR [rsp+0x88],ymm31
  40e347:	88 00 00 00 
  40e34b:	62 b2 65 28 98 c8    	vfmadd132ps ymm1,ymm3,ymm16
  40e351:	62 f1 fd 48 6f 1d e5 	vmovdqa64 zmm3,ZMMWORD PTR [rip+0x36e5]        # 411a40 <variants+0x320>
  40e358:	36 00 00 
  40e35b:	c5 7c 29 64 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm12
  40e361:	c5 fc 29 8c 24 c8 01 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm1
  40e368:	00 00 
  40e36a:	62 f2 65 48 16 4b 01 	vpermps zmm1,zmm3,ZMMWORD PTR [rbx+0x40]
  40e371:	c5 fd 28 d9          	vmovapd ymm3,ymm1
  40e375:	62 02 65 28 b8 df    	vfmadd231ps ymm27,ymm3,ymm31
  40e37b:	62 61 7c 28 28 bc 24 	vmovaps ymm31,YMMWORD PTR [rsp+0x188]
  40e382:	88 01 00 00 
  40e386:	62 42 65 28 b8 d4    	vfmadd231ps ymm26,ymm3,ymm12
  40e38c:	62 62 2d 28 b8 fb    	vfmadd231ps ymm31,ymm10,ymm3
  40e392:	62 62 6d 20 b8 f3    	vfmadd231ps ymm30,ymm18,ymm3
  40e398:	62 62 75 20 b8 eb    	vfmadd231ps ymm29,ymm17,ymm3
  40e39e:	62 62 15 28 b8 e3    	vfmadd231ps ymm28,ymm13,ymm3
  40e3a4:	62 62 65 28 b8 8c 24 	vfmadd231ps ymm25,ymm3,YMMWORD PTR [rsp+0x2e8]
  40e3ab:	e8 02 00 00 
  40e3af:	62 62 25 28 b8 c3    	vfmadd231ps ymm24,ymm11,ymm3
  40e3b5:	62 f3 7d 48 1b c9 01 	vextractf32x8 ymm1,zmm1,0x1
  40e3bc:	62 62 75 28 b8 d6    	vfmadd231ps ymm26,ymm1,ymm6
  40e3c2:	62 62 75 28 b8 a4 24 	vfmadd231ps ymm28,ymm1,YMMWORD PTR [rsp+0x2c8]
  40e3c9:	c8 02 00 00 
  40e3cd:	62 42 75 28 b8 f7    	vfmadd231ps ymm30,ymm1,ymm15
  40e3d3:	62 42 75 28 b8 e9    	vfmadd231ps ymm29,ymm1,ymm9
  40e3d9:	62 62 75 28 b8 df    	vfmadd231ps ymm27,ymm1,ymm7
  40e3df:	62 62 75 28 b8 cd    	vfmadd231ps ymm25,ymm1,ymm5
  40e3e5:	62 62 75 28 b8 c4    	vfmadd231ps ymm24,ymm1,ymm4
  40e3eb:	62 f2 05 20 98 ca    	vfmadd132ps ymm1,ymm31,ymm2
  40e3f1:	62 62 7d 28 18 7b 20 	vbroadcastss ymm31,DWORD PTR [rbx+0x80]
  40e3f8:	c4 e2 3d 16 db       	vpermps ymm3,ymm8,ymm3
  40e3fd:	62 11 7c 28 28 e7    	vmovaps ymm12,ymm31
  40e403:	c4 c3 65 0c dc 80    	vblendps ymm3,ymm3,ymm12,0x80
  40e409:	62 22 65 28 b8 d5    	vfmadd231ps ymm26,ymm3,ymm21
  40e40f:	62 22 65 28 b8 de    	vfmadd231ps ymm27,ymm3,ymm22
  40e415:	62 22 65 28 b8 cc    	vfmadd231ps ymm25,ymm3,ymm20
  40e41b:	62 62 65 28 b8 f0    	vfmadd231ps ymm30,ymm3,ymm0
  40e421:	62 22 65 28 b8 ef    	vfmadd231ps ymm29,ymm3,ymm23
  40e427:	62 61 7c 28 29 94 24 	vmovaps YMMWORD PTR [rsp+0xc8],ymm26
  40e42e:	c8 00 00 00 
  40e432:	62 01 7c 28 28 d0    	vmovaps ymm26,ymm24
  40e438:	62 22 65 28 b8 d3    	vfmadd231ps ymm26,ymm3,ymm19
  40e43e:	62 42 65 28 b8 e6    	vfmadd231ps ymm28,ymm3,ymm14
  40e444:	62 b2 75 28 98 d8    	vfmadd132ps ymm3,ymm1,ymm16
  40e44a:	62 61 7c 28 29 8c 24 	vmovaps YMMWORD PTR [rsp+0x128],ymm25
  40e451:	28 01 00 00 
  40e455:	62 61 7c 28 28 8c 24 	vmovaps ymm25,YMMWORD PTR [rsp+0x88]
  40e45c:	88 00 00 00 
  40e460:	62 61 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x68],ymm27
  40e467:	68 00 00 00 
  40e46b:	62 61 7c 28 29 94 24 	vmovaps YMMWORD PTR [rsp+0x188],ymm26
  40e472:	88 01 00 00 
  40e476:	62 61 7c 28 28 fb    	vmovaps ymm31,ymm3
  40e47c:	62 f1 fd 48 6f 1d ba 	vmovdqa64 zmm3,ZMMWORD PTR [rip+0x35ba]        # 411a40 <variants+0x320>
  40e483:	35 00 00 
  40e486:	62 f2 65 48 16 5b 02 	vpermps zmm3,zmm3,ZMMWORD PTR [rbx+0x80]
  40e48d:	c5 fd 28 cb          	vmovapd ymm1,ymm3
  40e491:	62 e2 75 28 a8 94 24 	vfmadd213ps ymm18,ymm1,YMMWORD PTR [rsp+0x288]
  40e498:	88 02 00 00 
  40e49c:	62 e2 75 28 a8 8c 24 	vfmadd213ps ymm17,ymm1,YMMWORD PTR [rsp+0x248]
  40e4a3:	48 02 00 00 
  40e4a7:	c4 62 75 a8 ac 24 08 	vfmadd213ps ymm13,ymm1,YMMWORD PTR [rsp+0x208]
  40e4ae:	02 00 00 
  40e4b1:	62 62 75 28 a8 8c 24 	vfmadd213ps ymm25,ymm1,YMMWORD PTR [rsp+0x1a8]
  40e4b8:	a8 01 00 00 
  40e4bc:	62 61 7c 28 28 94 24 	vmovaps ymm26,YMMWORD PTR [rsp+0x8]
  40e4c3:	08 00 00 00 
  40e4c7:	62 61 7c 28 28 9c 24 	vmovaps ymm27,YMMWORD PTR [rsp+0x2e8]
  40e4ce:	e8 02 00 00 
  40e4d2:	62 62 75 28 a8 94 24 	vfmadd213ps ymm26,ymm1,YMMWORD PTR [rsp+0x148]
  40e4d9:	48 01 00 00 
  40e4dd:	62 62 75 28 a8 9c 24 	vfmadd213ps ymm27,ymm1,YMMWORD PTR [rsp+0xe8]
  40e4e4:	e8 00 00 00 
  40e4e8:	c4 62 75 a8 5c 24 48 	vfmadd213ps ymm11,ymm1,YMMWORD PTR [rsp+0x48]
  40e4ef:	c4 62 75 a8 54 24 28 	vfmadd213ps ymm10,ymm1,YMMWORD PTR [rsp+0x28]
  40e4f6:	62 f3 7d 48 1b db 01 	vextractf32x8 ymm3,zmm3,0x1
  40e4fd:	62 c2 65 28 b8 d7    	vfmadd231ps ymm18,ymm3,ymm15
  40e503:	62 c2 65 28 b8 c9    	vfmadd231ps ymm17,ymm3,ymm9
  40e509:	c4 62 65 b8 ac 24 c8 	vfmadd231ps ymm13,ymm3,YMMWORD PTR [rsp+0x2c8]
  40e510:	02 00 00 
  40e513:	c4 62 65 b8 d2       	vfmadd231ps ymm10,ymm3,ymm2
  40e518:	62 62 65 28 b8 cf    	vfmadd231ps ymm25,ymm3,ymm7
  40e51e:	62 62 65 28 b8 d6    	vfmadd231ps ymm26,ymm3,ymm6
  40e524:	62 62 65 28 b8 dd    	vfmadd231ps ymm27,ymm3,ymm5
  40e52a:	c4 62 65 b8 dc       	vfmadd231ps ymm11,ymm3,ymm4
  40e52f:	c4 e2 7d 18 93 c0 00 	vbroadcastss ymm2,DWORD PTR [rbx+0xc0]
  40e536:	00 00 
  40e538:	c4 e2 3d 16 c9       	vpermps ymm1,ymm8,ymm1
  40e53d:	c4 e3 75 0c ca 80    	vblendps ymm1,ymm1,ymm2,0x80
  40e543:	62 f2 6d 20 98 c1    	vfmadd132ps ymm0,ymm18,ymm1
  40e549:	62 e2 75 20 98 f9    	vfmadd132ps ymm23,ymm17,ymm1
  40e54f:	c4 62 15 98 f1       	vfmadd132ps ymm14,ymm13,ymm1
  40e554:	62 e2 35 20 98 f1    	vfmadd132ps ymm22,ymm25,ymm1
  40e55a:	62 e2 2d 20 98 e9    	vfmadd132ps ymm21,ymm26,ymm1
  40e560:	62 e2 25 20 98 e1    	vfmadd132ps ymm20,ymm27,ymm1
  40e566:	62 e2 25 28 98 d9    	vfmadd132ps ymm19,ymm11,ymm1
  40e56c:	62 b2 2d 28 98 c8    	vfmadd132ps ymm1,ymm10,ymm16
  40e572:	c5 fc 29 84 24 88 02 	vmovaps YMMWORD PTR [rsp+0x288],ymm0
  40e579:	00 00 
  40e57b:	62 e1 7c 28 29 bc 24 	vmovaps YMMWORD PTR [rsp+0x248],ymm23
  40e582:	48 02 00 00 
  40e586:	c5 7c 29 b4 24 08 02 	vmovaps YMMWORD PTR [rsp+0x208],ymm14
  40e58d:	00 00 
  40e58f:	62 e1 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x88],ymm22
  40e596:	88 00 00 00 
  40e59a:	62 e1 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0xe8],ymm21
  40e5a1:	e8 00 00 00 
  40e5a5:	62 e1 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x148],ymm20
  40e5ac:	48 01 00 00 
  40e5b0:	62 e1 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm19
  40e5b7:	a8 01 00 00 
  40e5bb:	c5 fc 29 4c 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm1
  40e5c1:	4c 01 f3             	add    rbx,r14
  40e5c4:	49 39 c7             	cmp    r15,rax
  40e5c7:	0f 85 13 f2 ff ff    	jne    40d7e0 <zreuse_o8_v3+0x200>
  40e5cd:	62 91 7c 28 28 f7    	vmovaps ymm6,ymm31
  40e5d3:	62 01 7c 28 28 fe    	vmovaps ymm31,ymm30
  40e5d9:	62 01 7c 28 28 f5    	vmovaps ymm30,ymm29
  40e5df:	62 01 7c 28 28 ec    	vmovaps ymm29,ymm28
  40e5e5:	62 61 7c 28 28 a4 24 	vmovaps ymm28,YMMWORD PTR [rsp+0x2a8]
  40e5ec:	a8 02 00 00 
  40e5f0:	62 41 7c 28 11 6d 07 	vmovups YMMWORD PTR [r13+0xe0],ymm29
  40e5f7:	62 41 7c 28 11 65 00 	vmovups YMMWORD PTR [r13+0x0],ymm28
  40e5fe:	62 61 7c 28 28 ac 24 	vmovaps ymm29,YMMWORD PTR [rsp+0x208]
  40e605:	08 02 00 00 
  40e609:	62 61 7c 28 28 a4 24 	vmovaps ymm28,YMMWORD PTR [rsp+0x288]
  40e610:	88 02 00 00 
  40e614:	62 41 7c 28 11 75 04 	vmovups YMMWORD PTR [r13+0x80],ymm30
  40e61b:	62 41 7c 28 11 65 02 	vmovups YMMWORD PTR [r13+0x40],ymm28
  40e622:	62 61 7c 28 28 b4 24 	vmovaps ymm30,YMMWORD PTR [rsp+0x248]
  40e629:	48 02 00 00 
  40e62d:	62 61 7c 28 28 a4 24 	vmovaps ymm28,YMMWORD PTR [rsp+0x268]
  40e634:	68 02 00 00 
  40e638:	62 41 7c 28 11 6d 08 	vmovups YMMWORD PTR [r13+0x100],ymm29
  40e63f:	62 61 7c 28 28 ac 24 	vmovaps ymm29,YMMWORD PTR [rsp+0x1e8]
  40e646:	e8 01 00 00 
  40e64a:	62 41 7c 28 11 65 03 	vmovups YMMWORD PTR [r13+0x60],ymm28
  40e651:	62 41 7c 28 11 75 05 	vmovups YMMWORD PTR [r13+0xa0],ymm30
  40e658:	62 41 7c 28 11 6d 09 	vmovups YMMWORD PTR [r13+0x120],ymm29
  40e65f:	62 61 7c 28 28 b4 24 	vmovaps ymm30,YMMWORD PTR [rsp+0x228]
  40e666:	28 02 00 00 
  40e66a:	62 61 7c 28 28 a4 24 	vmovaps ymm28,YMMWORD PTR [rsp+0x68]
  40e671:	68 00 00 00 
  40e675:	62 61 7c 28 28 ac 24 	vmovaps ymm29,YMMWORD PTR [rsp+0x88]
  40e67c:	88 00 00 00 
  40e680:	62 41 7c 28 11 75 06 	vmovups YMMWORD PTR [r13+0xc0],ymm30
  40e687:	62 41 7c 28 11 65 0a 	vmovups YMMWORD PTR [r13+0x140],ymm28
  40e68e:	62 41 7c 28 11 6d 0b 	vmovups YMMWORD PTR [r13+0x160],ymm29
  40e695:	62 61 7c 28 28 b4 24 	vmovaps ymm30,YMMWORD PTR [rsp+0xa8]
  40e69c:	a8 00 00 00 
  40e6a0:	62 61 7c 28 28 a4 24 	vmovaps ymm28,YMMWORD PTR [rsp+0xc8]
  40e6a7:	c8 00 00 00 
  40e6ab:	62 61 7c 28 28 ac 24 	vmovaps ymm29,YMMWORD PTR [rsp+0xe8]
  40e6b2:	e8 00 00 00 
  40e6b6:	62 41 7c 28 11 75 0c 	vmovups YMMWORD PTR [r13+0x180],ymm30
  40e6bd:	62 41 7c 28 11 65 0d 	vmovups YMMWORD PTR [r13+0x1a0],ymm28
  40e6c4:	62 41 7c 28 11 6d 0e 	vmovups YMMWORD PTR [r13+0x1c0],ymm29
  40e6cb:	62 61 7c 28 28 b4 24 	vmovaps ymm30,YMMWORD PTR [rsp+0x108]
  40e6d2:	08 01 00 00 
  40e6d6:	62 61 7c 28 28 a4 24 	vmovaps ymm28,YMMWORD PTR [rsp+0x128]
  40e6dd:	28 01 00 00 
  40e6e1:	62 61 7c 28 28 ac 24 	vmovaps ymm29,YMMWORD PTR [rsp+0x148]
  40e6e8:	48 01 00 00 
  40e6ec:	62 41 7c 28 11 75 0f 	vmovups YMMWORD PTR [r13+0x1e0],ymm30
  40e6f3:	62 41 7c 28 11 65 10 	vmovups YMMWORD PTR [r13+0x200],ymm28
  40e6fa:	62 41 7c 28 11 7d 01 	vmovups YMMWORD PTR [r13+0x20],ymm31
  40e701:	62 41 7c 28 11 6d 11 	vmovups YMMWORD PTR [r13+0x220],ymm29
  40e708:	62 61 7c 28 28 b4 24 	vmovaps ymm30,YMMWORD PTR [rsp+0x168]
  40e70f:	68 01 00 00 
  40e713:	62 61 7c 28 28 ac 24 	vmovaps ymm29,YMMWORD PTR [rsp+0x1a8]
  40e71a:	a8 01 00 00 
  40e71e:	62 41 7c 28 11 75 12 	vmovups YMMWORD PTR [r13+0x240],ymm30
  40e725:	62 41 7c 28 11 6d 14 	vmovups YMMWORD PTR [r13+0x280],ymm29
  40e72c:	62 61 7c 28 28 a4 24 	vmovaps ymm28,YMMWORD PTR [rsp+0x188]
  40e733:	88 01 00 00 
  40e737:	62 61 7c 28 28 b4 24 	vmovaps ymm30,YMMWORD PTR [rsp+0x1c8]
  40e73e:	c8 01 00 00 
  40e742:	62 61 7c 28 28 ac 24 	vmovaps ymm29,YMMWORD PTR [rsp+0x48]
  40e749:	48 00 00 00 
  40e74d:	48 8b 44 24 d8       	mov    rax,QWORD PTR [rsp-0x28]
  40e752:	62 41 7c 28 11 65 13 	vmovups YMMWORD PTR [r13+0x260],ymm28
  40e759:	62 41 7c 28 11 75 15 	vmovups YMMWORD PTR [r13+0x2a0],ymm30
  40e760:	c4 c1 7c 11 b5 c0 02 	vmovups YMMWORD PTR [r13+0x2c0],ymm6
  40e767:	00 00 
  40e769:	62 41 7c 28 11 6d 17 	vmovups YMMWORD PTR [r13+0x2e0],ymm29
  40e770:	49 81 c5 00 03 00 00 	add    r13,0x300
  40e777:	48 01 44 24 f0       	add    QWORD PTR [rsp-0x10],rax
  40e77c:	48 01 44 24 f8       	add    QWORD PTR [rsp-0x8],rax
  40e781:	48 01 04 24          	add    QWORD PTR [rsp],rax
  40e785:	49 01 c7             	add    r15,rax
  40e788:	4c 39 6c 24 e8       	cmp    QWORD PTR [rsp-0x18],r13
  40e78d:	0f 85 0d ef ff ff    	jne    40d6a0 <zreuse_o8_v3+0xc0>
  40e793:	c5 f8 77             	vzeroupper 
  40e796:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  40e79a:	5b                   	pop    rbx
  40e79b:	41 5c                	pop    r12
  40e79d:	41 5d                	pop    r13
  40e79f:	41 5e                	pop    r14
  40e7a1:	41 5f                	pop    r15
  40e7a3:	5d                   	pop    rbp
  40e7a4:	c3                   	ret    
  40e7a5:	62 01 14 00 57 ed    	vxorps xmm29,xmm29,xmm29
  40e7ab:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x48],ymm29
  40e7b2:	48 00 00 00 
  40e7b6:	62 91 7c 28 28 f5    	vmovaps ymm6,ymm29
  40e7bc:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm29
  40e7c3:	c8 01 00 00 
  40e7c7:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm29
  40e7ce:	a8 01 00 00 
  40e7d2:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x188],ymm29
  40e7d9:	88 01 00 00 
  40e7dd:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x168],ymm29
  40e7e4:	68 01 00 00 
  40e7e8:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x148],ymm29
  40e7ef:	48 01 00 00 
  40e7f3:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x128],ymm29
  40e7fa:	28 01 00 00 
  40e7fe:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x108],ymm29
  40e805:	08 01 00 00 
  40e809:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0xe8],ymm29
  40e810:	e8 00 00 00 
  40e814:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0xc8],ymm29
  40e81b:	c8 00 00 00 
  40e81f:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0xa8],ymm29
  40e826:	a8 00 00 00 
  40e82a:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x88],ymm29
  40e831:	88 00 00 00 
  40e835:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x68],ymm29
  40e83c:	68 00 00 00 
  40e840:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm29
  40e847:	e8 01 00 00 
  40e84b:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x208],ymm29
  40e852:	08 02 00 00 
  40e856:	62 01 7c 28 28 f5    	vmovaps ymm30,ymm29
  40e85c:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x228],ymm29
  40e863:	28 02 00 00 
  40e867:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x248],ymm29
  40e86e:	48 02 00 00 
  40e872:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x268],ymm29
  40e879:	68 02 00 00 
  40e87d:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x288],ymm29
  40e884:	88 02 00 00 
  40e888:	62 01 7c 28 28 fd    	vmovaps ymm31,ymm29
  40e88e:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x2a8],ymm29
  40e895:	a8 02 00 00 
  40e899:	e9 47 fd ff ff       	jmp    40e5e5 <zreuse_o8_v3+0x1005>
  40e89e:	66 90                	xchg   ax,ax

000000000040e8a0 <zreuse_o16_v1>:
  40e8a0:	55                   	push   rbp
  40e8a1:	48 89 e5             	mov    rbp,rsp
  40e8a4:	41 57                	push   r15
  40e8a6:	41 56                	push   r14
  40e8a8:	41 55                	push   r13
  40e8aa:	41 54                	push   r12
  40e8ac:	53                   	push   rbx
  40e8ad:	48 83 e4 c0          	and    rsp,0xffffffffffffffc0
  40e8b1:	48 83 ec 48          	sub    rsp,0x48
  40e8b5:	48 89 7c 24 c0       	mov    QWORD PTR [rsp-0x40],rdi
  40e8ba:	89 4c 24 e4          	mov    DWORD PTR [rsp-0x1c],ecx
  40e8be:	45 85 c0             	test   r8d,r8d
  40e8c1:	0f 8e 5f 0a 00 00    	jle    40f326 <zreuse_o16_v1+0xa86>
  40e8c7:	48 63 c1             	movsxd rax,ecx
  40e8ca:	48 89 d3             	mov    rbx,rdx
  40e8cd:	48 89 54 24 f0       	mov    QWORD PTR [rsp-0x10],rdx
  40e8d2:	48 8d 14 c0          	lea    rdx,[rax+rax*8]
  40e8d6:	48 89 d0             	mov    rax,rdx
  40e8d9:	48 c1 e0 06          	shl    rax,0x6
  40e8dd:	48 89 44 24 d8       	mov    QWORD PTR [rsp-0x28],rax
  40e8e2:	8d 41 ff             	lea    eax,[rcx-0x1]
  40e8e5:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  40e8e9:	48 8d 44 86 24       	lea    rax,[rsi+rax*4+0x24]
  40e8ee:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
  40e8f3:	41 8d 40 ff          	lea    eax,[r8-0x1]
  40e8f7:	c1 e8 04             	shr    eax,0x4
  40e8fa:	48 c1 e0 09          	shl    rax,0x9
  40e8fe:	48 8d 84 03 00 02 00 	lea    rax,[rbx+rax*1+0x200]
  40e905:	00 
  40e906:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  40e90b:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  40e90f:	4d 63 c9             	movsxd r9,r9d
  40e912:	48 c1 e0 02          	shl    rax,0x2
  40e916:	4c 0f af c8          	imul   r9,rax
  40e91a:	48 8d 0c 07          	lea    rcx,[rdi+rax*1]
  40e91e:	48 89 74 24 f8       	mov    QWORD PTR [rsp-0x8],rsi
  40e923:	48 01 c8             	add    rax,rcx
  40e926:	48 8d 34 95 00 00 00 	lea    rsi,[rdx*4+0x0]
  40e92d:	00 
  40e92e:	4c 89 0c 24          	mov    QWORD PTR [rsp],r9
  40e932:	48 89 74 24 b8       	mov    QWORD PTR [rsp-0x48],rsi
  40e937:	48 89 4c 24 c8       	mov    QWORD PTR [rsp-0x38],rcx
  40e93c:	48 89 44 24 d0       	mov    QWORD PTR [rsp-0x30],rax
  40e941:	62 71 fd 48 6f 3d f5 	vmovdqa64 zmm15,ZMMWORD PTR [rip+0x30f5]        # 411a40 <variants+0x320>
  40e948:	30 00 00 
  40e94b:	62 71 fd 28 6f 35 8b 	vmovdqa64 ymm14,YMMWORD PTR [rip+0x328b]        # 411be0 <variants+0x4c0>
  40e952:	32 00 00 
  40e955:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40e95c:	00 00 00 00 
  40e960:	8b 44 24 e4          	mov    eax,DWORD PTR [rsp-0x1c]
  40e964:	85 c0                	test   eax,eax
  40e966:	0f 8e c9 09 00 00    	jle    40f335 <zreuse_o16_v1+0xa95>
  40e96c:	48 8b 4c 24 b8       	mov    rcx,QWORD PTR [rsp-0x48]
  40e971:	4c 8b 74 24 f8       	mov    r14,QWORD PTR [rsp-0x8]
  40e976:	48 8b 44 24 c0       	mov    rax,QWORD PTR [rsp-0x40]
  40e97b:	49 01 ce             	add    r14,rcx
  40e97e:	4d 8d 2c 0e          	lea    r13,[r14+rcx*1]
  40e982:	4d 8d 7c 0d 00       	lea    r15,[r13+rcx*1+0x0]
  40e987:	4c 89 7c 24 40       	mov    QWORD PTR [rsp+0x40],r15
  40e98c:	49 01 cf             	add    r15,rcx
  40e98f:	4d 8d 24 0f          	lea    r12,[r15+rcx*1]
  40e993:	49 8d 1c 0c          	lea    rbx,[r12+rcx*1]
  40e997:	4c 8d 1c 0b          	lea    r11,[rbx+rcx*1]
  40e99b:	4d 8d 14 0b          	lea    r10,[r11+rcx*1]
  40e99f:	4d 8d 0c 0a          	lea    r9,[r10+rcx*1]
  40e9a3:	4d 8d 04 09          	lea    r8,[r9+rcx*1]
  40e9a7:	49 8d 3c 08          	lea    rdi,[r8+rcx*1]
  40e9ab:	48 8d 34 0f          	lea    rsi,[rdi+rcx*1]
  40e9af:	48 89 44 24 10       	mov    QWORD PTR [rsp+0x10],rax
  40e9b4:	48 89 c8             	mov    rax,rcx
  40e9b7:	48 8d 0c 0e          	lea    rcx,[rsi+rcx*1]
  40e9bb:	48 8d 14 01          	lea    rdx,[rcx+rax*1]
  40e9bf:	48 01 d0             	add    rax,rdx
  40e9c2:	48 89 44 24 18       	mov    QWORD PTR [rsp+0x18],rax
  40e9c7:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  40e9cc:	48 89 54 24 38       	mov    QWORD PTR [rsp+0x38],rdx
  40e9d1:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
  40e9d6:	48 8b 44 24 c8       	mov    rax,QWORD PTR [rsp-0x38]
  40e9db:	48 89 4c 24 30       	mov    QWORD PTR [rsp+0x30],rcx
  40e9e0:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  40e9e4:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
  40e9e9:	48 8b 44 24 f8       	mov    rax,QWORD PTR [rsp-0x8]
  40e9ee:	62 e1 7c 28 28 d8    	vmovaps ymm19,ymm0
  40e9f4:	62 e1 7c 28 28 d0    	vmovaps ymm18,ymm0
  40e9fa:	62 e1 7c 28 28 c8    	vmovaps ymm17,ymm0
  40ea00:	62 e1 7c 28 28 c0    	vmovaps ymm16,ymm0
  40ea06:	c5 7c 28 e8          	vmovaps ymm13,ymm0
  40ea0a:	c5 7c 28 e0          	vmovaps ymm12,ymm0
  40ea0e:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  40ea12:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  40ea16:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  40ea1a:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  40ea1e:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  40ea22:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  40ea26:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  40ea2a:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  40ea2e:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  40ea32:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40ea39:	00 00 00 00 
  40ea3d:	0f 1f 00             	nop    DWORD PTR [rax]
  40ea40:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
  40ea45:	62 e2 7d 28 18 20    	vbroadcastss ymm20,DWORD PTR [rax]
  40ea4b:	62 f2 05 48 16 12    	vpermps zmm2,zmm15,ZMMWORD PTR [rdx]
  40ea51:	48 8b 54 24 40       	mov    rdx,QWORD PTR [rsp+0x40]
  40ea56:	c5 fd 28 ca          	vmovapd ymm1,ymm2
  40ea5a:	62 f2 5d 20 b8 d9    	vfmadd231ps ymm3,ymm20,ymm1
  40ea60:	62 c2 7d 28 18 26    	vbroadcastss ymm20,DWORD PTR [r14]
  40ea66:	48 8b 4c 24 18       	mov    rcx,QWORD PTR [rsp+0x18]
  40ea6b:	62 f2 5d 20 b8 e1    	vfmadd231ps ymm4,ymm20,ymm1
  40ea71:	62 c2 7d 28 18 65 00 	vbroadcastss ymm20,DWORD PTR [r13+0x0]
  40ea78:	62 f3 7d 48 1b d2 01 	vextractf32x8 ymm2,zmm2,0x1
  40ea7f:	62 f2 5d 20 b8 e9    	vfmadd231ps ymm5,ymm20,ymm1
  40ea85:	62 e2 7d 28 18 22    	vbroadcastss ymm20,DWORD PTR [rdx]
  40ea8b:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
  40ea90:	62 f2 5d 20 b8 f1    	vfmadd231ps ymm6,ymm20,ymm1
  40ea96:	62 c2 7d 28 18 27    	vbroadcastss ymm20,DWORD PTR [r15]
  40ea9c:	48 83 c0 24          	add    rax,0x24
  40eaa0:	62 f2 5d 20 b8 f9    	vfmadd231ps ymm7,ymm20,ymm1
  40eaa6:	62 c2 7d 28 18 24 24 	vbroadcastss ymm20,DWORD PTR [r12]
  40eaad:	49 83 c6 24          	add    r14,0x24
  40eab1:	62 72 5d 20 b8 c1    	vfmadd231ps ymm8,ymm20,ymm1
  40eab7:	62 e2 7d 28 18 23    	vbroadcastss ymm20,DWORD PTR [rbx]
  40eabd:	49 83 c5 24          	add    r13,0x24
  40eac1:	62 72 5d 20 b8 c9    	vfmadd231ps ymm9,ymm20,ymm1
  40eac7:	62 c2 7d 28 18 23    	vbroadcastss ymm20,DWORD PTR [r11]
  40eacd:	49 83 c7 24          	add    r15,0x24
  40ead1:	62 72 5d 20 b8 d1    	vfmadd231ps ymm10,ymm20,ymm1
  40ead7:	62 c2 7d 28 18 22    	vbroadcastss ymm20,DWORD PTR [r10]
  40eadd:	49 83 c4 24          	add    r12,0x24
  40eae1:	62 72 5d 20 b8 d9    	vfmadd231ps ymm11,ymm20,ymm1
  40eae7:	62 c2 7d 28 18 21    	vbroadcastss ymm20,DWORD PTR [r9]
  40eaed:	48 83 c3 24          	add    rbx,0x24
  40eaf1:	62 72 5d 20 b8 e1    	vfmadd231ps ymm12,ymm20,ymm1
  40eaf7:	62 c2 7d 28 18 20    	vbroadcastss ymm20,DWORD PTR [r8]
  40eafd:	49 83 c3 24          	add    r11,0x24
  40eb01:	62 72 5d 20 b8 e9    	vfmadd231ps ymm13,ymm20,ymm1
  40eb07:	62 e2 7d 28 18 27    	vbroadcastss ymm20,DWORD PTR [rdi]
  40eb0d:	49 83 c2 24          	add    r10,0x24
  40eb11:	62 e2 5d 20 b8 c1    	vfmadd231ps ymm16,ymm20,ymm1
  40eb17:	62 e2 7d 28 18 26    	vbroadcastss ymm20,DWORD PTR [rsi]
  40eb1d:	49 83 c1 24          	add    r9,0x24
  40eb21:	62 e2 5d 20 b8 c9    	vfmadd231ps ymm17,ymm20,ymm1
  40eb27:	62 e2 7d 28 18 22    	vbroadcastss ymm20,DWORD PTR [rdx]
  40eb2d:	48 8b 54 24 38       	mov    rdx,QWORD PTR [rsp+0x38]
  40eb32:	62 e2 5d 20 b8 d1    	vfmadd231ps ymm18,ymm20,ymm1
  40eb38:	62 e2 7d 28 18 22    	vbroadcastss ymm20,DWORD PTR [rdx]
  40eb3e:	48 8b 54 24 40       	mov    rdx,QWORD PTR [rsp+0x40]
  40eb43:	62 e2 5d 20 b8 d9    	vfmadd231ps ymm19,ymm20,ymm1
  40eb49:	62 e2 7d 28 18 21    	vbroadcastss ymm20,DWORD PTR [rcx]
  40eb4f:	49 83 c0 24          	add    r8,0x24
  40eb53:	62 f2 5d 20 b8 c1    	vfmadd231ps ymm0,ymm20,ymm1
  40eb59:	62 e2 7d 28 18 60 f8 	vbroadcastss ymm20,DWORD PTR [rax-0x20]
  40eb60:	c4 e2 0d 16 c9       	vpermps ymm1,ymm14,ymm1
  40eb65:	62 b2 6d 28 b8 dc    	vfmadd231ps ymm3,ymm2,ymm20
  40eb6b:	62 c2 7d 28 18 66 f8 	vbroadcastss ymm20,DWORD PTR [r14-0x20]
  40eb72:	48 83 c7 24          	add    rdi,0x24
  40eb76:	62 b2 6d 28 b8 e4    	vfmadd231ps ymm4,ymm2,ymm20
  40eb7c:	62 c2 7d 28 18 65 f8 	vbroadcastss ymm20,DWORD PTR [r13-0x20]
  40eb83:	48 83 c6 24          	add    rsi,0x24
  40eb87:	62 b2 6d 28 b8 ec    	vfmadd231ps ymm5,ymm2,ymm20
  40eb8d:	62 e2 7d 28 18 62 01 	vbroadcastss ymm20,DWORD PTR [rdx+0x4]
  40eb94:	62 b2 6d 28 b8 f4    	vfmadd231ps ymm6,ymm2,ymm20
  40eb9a:	62 c2 7d 28 18 67 f8 	vbroadcastss ymm20,DWORD PTR [r15-0x20]
  40eba1:	62 b2 6d 28 b8 fc    	vfmadd231ps ymm7,ymm2,ymm20
  40eba7:	62 c2 7d 28 18 64 24 	vbroadcastss ymm20,DWORD PTR [r12-0x20]
  40ebae:	f8 
  40ebaf:	62 32 6d 28 b8 c4    	vfmadd231ps ymm8,ymm2,ymm20
  40ebb5:	62 e2 7d 28 18 63 f8 	vbroadcastss ymm20,DWORD PTR [rbx-0x20]
  40ebbc:	62 32 6d 28 b8 cc    	vfmadd231ps ymm9,ymm2,ymm20
  40ebc2:	62 c2 7d 28 18 63 f8 	vbroadcastss ymm20,DWORD PTR [r11-0x20]
  40ebc9:	62 32 6d 28 b8 d4    	vfmadd231ps ymm10,ymm2,ymm20
  40ebcf:	62 c2 7d 28 18 62 f8 	vbroadcastss ymm20,DWORD PTR [r10-0x20]
  40ebd6:	62 32 6d 28 b8 dc    	vfmadd231ps ymm11,ymm2,ymm20
  40ebdc:	62 c2 7d 28 18 61 f8 	vbroadcastss ymm20,DWORD PTR [r9-0x20]
  40ebe3:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
  40ebe8:	62 32 6d 28 b8 e4    	vfmadd231ps ymm12,ymm2,ymm20
  40ebee:	62 c2 7d 28 18 60 f8 	vbroadcastss ymm20,DWORD PTR [r8-0x20]
  40ebf5:	62 32 6d 28 b8 ec    	vfmadd231ps ymm13,ymm2,ymm20
  40ebfb:	62 e2 7d 28 18 67 f8 	vbroadcastss ymm20,DWORD PTR [rdi-0x20]
  40ec02:	62 a2 6d 28 b8 c4    	vfmadd231ps ymm16,ymm2,ymm20
  40ec08:	62 e2 7d 28 18 66 f8 	vbroadcastss ymm20,DWORD PTR [rsi-0x20]
  40ec0f:	62 a2 6d 28 b8 cc    	vfmadd231ps ymm17,ymm2,ymm20
  40ec15:	62 e2 7d 28 18 62 01 	vbroadcastss ymm20,DWORD PTR [rdx+0x4]
  40ec1c:	48 8b 54 24 38       	mov    rdx,QWORD PTR [rsp+0x38]
  40ec21:	62 a2 6d 28 b8 d4    	vfmadd231ps ymm18,ymm2,ymm20
  40ec27:	62 e2 7d 28 18 62 01 	vbroadcastss ymm20,DWORD PTR [rdx+0x4]
  40ec2e:	48 8b 54 24 10       	mov    rdx,QWORD PTR [rsp+0x10]
  40ec33:	62 a2 6d 28 b8 dc    	vfmadd231ps ymm19,ymm2,ymm20
  40ec39:	62 e2 7d 28 18 61 01 	vbroadcastss ymm20,DWORD PTR [rcx+0x4]
  40ec40:	62 b2 6d 28 b8 c4    	vfmadd231ps ymm0,ymm2,ymm20
  40ec46:	c4 e2 7d 18 52 40    	vbroadcastss ymm2,DWORD PTR [rdx+0x40]
  40ec4c:	48 8b 54 24 40       	mov    rdx,QWORD PTR [rsp+0x40]
  40ec51:	c4 e3 75 0c ca 80    	vblendps ymm1,ymm1,ymm2,0x80
  40ec57:	c4 e2 7d 18 50 e4    	vbroadcastss ymm2,DWORD PTR [rax-0x1c]
  40ec5d:	62 c2 7d 28 18 65 f9 	vbroadcastss ymm20,DWORD PTR [r13-0x1c]
  40ec64:	c4 e2 75 b8 da       	vfmadd231ps ymm3,ymm1,ymm2
  40ec69:	c4 c2 7d 18 56 e4    	vbroadcastss ymm2,DWORD PTR [r14-0x1c]
  40ec6f:	62 e2 55 28 98 e1    	vfmadd132ps ymm20,ymm5,ymm1
  40ec75:	c4 e2 75 b8 e2       	vfmadd231ps ymm4,ymm1,ymm2
  40ec7a:	c4 e2 7d 18 52 08    	vbroadcastss ymm2,DWORD PTR [rdx+0x8]
  40ec80:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
  40ec85:	c4 e2 75 b8 f2       	vfmadd231ps ymm6,ymm1,ymm2
  40ec8a:	c4 c2 7d 18 57 e4    	vbroadcastss ymm2,DWORD PTR [r15-0x1c]
  40ec90:	c4 e2 75 b8 fa       	vfmadd231ps ymm7,ymm1,ymm2
  40ec95:	c4 c2 7d 18 54 24 e4 	vbroadcastss ymm2,DWORD PTR [r12-0x1c]
  40ec9c:	c4 62 75 b8 c2       	vfmadd231ps ymm8,ymm1,ymm2
  40eca1:	c4 e2 7d 18 53 e4    	vbroadcastss ymm2,DWORD PTR [rbx-0x1c]
  40eca7:	c4 62 75 b8 ca       	vfmadd231ps ymm9,ymm1,ymm2
  40ecac:	c4 c2 7d 18 53 e4    	vbroadcastss ymm2,DWORD PTR [r11-0x1c]
  40ecb2:	c4 62 75 b8 d2       	vfmadd231ps ymm10,ymm1,ymm2
  40ecb7:	c4 c2 7d 18 52 e4    	vbroadcastss ymm2,DWORD PTR [r10-0x1c]
  40ecbd:	c4 62 75 b8 da       	vfmadd231ps ymm11,ymm1,ymm2
  40ecc2:	c4 c2 7d 18 51 e4    	vbroadcastss ymm2,DWORD PTR [r9-0x1c]
  40ecc8:	c4 62 75 b8 e2       	vfmadd231ps ymm12,ymm1,ymm2
  40eccd:	c4 c2 7d 18 50 e4    	vbroadcastss ymm2,DWORD PTR [r8-0x1c]
  40ecd3:	c4 62 75 b8 ea       	vfmadd231ps ymm13,ymm1,ymm2
  40ecd8:	c4 e2 7d 18 57 e4    	vbroadcastss ymm2,DWORD PTR [rdi-0x1c]
  40ecde:	62 e2 75 28 b8 c2    	vfmadd231ps ymm16,ymm1,ymm2
  40ece4:	c4 e2 7d 18 56 e4    	vbroadcastss ymm2,DWORD PTR [rsi-0x1c]
  40ecea:	62 e2 75 28 b8 ca    	vfmadd231ps ymm17,ymm1,ymm2
  40ecf0:	c4 e2 7d 18 52 08    	vbroadcastss ymm2,DWORD PTR [rdx+0x8]
  40ecf6:	48 8b 54 24 38       	mov    rdx,QWORD PTR [rsp+0x38]
  40ecfb:	62 e2 75 28 b8 d2    	vfmadd231ps ymm18,ymm1,ymm2
  40ed01:	c4 e2 7d 18 6a 08    	vbroadcastss ymm5,DWORD PTR [rdx+0x8]
  40ed07:	c4 e2 7d 18 51 08    	vbroadcastss ymm2,DWORD PTR [rcx+0x8]
  40ed0d:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
  40ed12:	62 e2 75 28 b8 dd    	vfmadd231ps ymm19,ymm1,ymm5
  40ed18:	c4 e2 7d 98 ca       	vfmadd132ps ymm1,ymm0,ymm2
  40ed1d:	62 f2 05 48 16 12    	vpermps zmm2,zmm15,ZMMWORD PTR [rdx]
  40ed23:	c4 e2 7d 18 68 e8    	vbroadcastss ymm5,DWORD PTR [rax-0x18]
  40ed29:	c5 fd 28 c2          	vmovapd ymm0,ymm2
  40ed2d:	c4 e2 55 b8 d8       	vfmadd231ps ymm3,ymm5,ymm0
  40ed32:	c4 c2 7d 18 6e e8    	vbroadcastss ymm5,DWORD PTR [r14-0x18]
  40ed38:	48 8b 54 24 40       	mov    rdx,QWORD PTR [rsp+0x40]
  40ed3d:	c4 e2 55 b8 e0       	vfmadd231ps ymm4,ymm5,ymm0
  40ed42:	c4 c2 7d 18 6d e8    	vbroadcastss ymm5,DWORD PTR [r13-0x18]
  40ed48:	62 f3 7d 48 1b d2 01 	vextractf32x8 ymm2,zmm2,0x1
  40ed4f:	62 e2 55 28 b8 e0    	vfmadd231ps ymm20,ymm5,ymm0
  40ed55:	c4 e2 7d 18 6a 0c    	vbroadcastss ymm5,DWORD PTR [rdx+0xc]
  40ed5b:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
  40ed60:	c4 e2 55 b8 f0       	vfmadd231ps ymm6,ymm5,ymm0
  40ed65:	c4 c2 7d 18 6f e8    	vbroadcastss ymm5,DWORD PTR [r15-0x18]
  40ed6b:	c4 e2 55 b8 f8       	vfmadd231ps ymm7,ymm5,ymm0
  40ed70:	c4 c2 7d 18 6c 24 e8 	vbroadcastss ymm5,DWORD PTR [r12-0x18]
  40ed77:	c4 62 55 b8 c0       	vfmadd231ps ymm8,ymm5,ymm0
  40ed7c:	c4 e2 7d 18 6b e8    	vbroadcastss ymm5,DWORD PTR [rbx-0x18]
  40ed82:	c4 62 55 b8 c8       	vfmadd231ps ymm9,ymm5,ymm0
  40ed87:	c4 c2 7d 18 6b e8    	vbroadcastss ymm5,DWORD PTR [r11-0x18]
  40ed8d:	c4 62 55 b8 d0       	vfmadd231ps ymm10,ymm5,ymm0
  40ed92:	c4 c2 7d 18 6a e8    	vbroadcastss ymm5,DWORD PTR [r10-0x18]
  40ed98:	c4 62 55 b8 d8       	vfmadd231ps ymm11,ymm5,ymm0
  40ed9d:	c4 c2 7d 18 69 e8    	vbroadcastss ymm5,DWORD PTR [r9-0x18]
  40eda3:	c4 62 55 b8 e0       	vfmadd231ps ymm12,ymm5,ymm0
  40eda8:	c4 c2 7d 18 68 e8    	vbroadcastss ymm5,DWORD PTR [r8-0x18]
  40edae:	c4 62 55 b8 e8       	vfmadd231ps ymm13,ymm5,ymm0
  40edb3:	c4 e2 7d 18 6f e8    	vbroadcastss ymm5,DWORD PTR [rdi-0x18]
  40edb9:	62 e2 55 28 b8 c0    	vfmadd231ps ymm16,ymm5,ymm0
  40edbf:	c4 e2 7d 18 6e e8    	vbroadcastss ymm5,DWORD PTR [rsi-0x18]
  40edc5:	62 e2 55 28 b8 c8    	vfmadd231ps ymm17,ymm5,ymm0
  40edcb:	c4 e2 7d 18 6a 0c    	vbroadcastss ymm5,DWORD PTR [rdx+0xc]
  40edd1:	48 8b 54 24 38       	mov    rdx,QWORD PTR [rsp+0x38]
  40edd6:	62 e2 55 28 b8 d0    	vfmadd231ps ymm18,ymm5,ymm0
  40eddc:	c4 e2 7d 18 6a 0c    	vbroadcastss ymm5,DWORD PTR [rdx+0xc]
  40ede2:	48 8b 54 24 40       	mov    rdx,QWORD PTR [rsp+0x40]
  40ede7:	62 f2 65 20 98 e8    	vfmadd132ps ymm5,ymm19,ymm0
  40eded:	62 e2 7d 28 18 59 03 	vbroadcastss ymm19,DWORD PTR [rcx+0xc]
  40edf4:	62 f2 65 20 b8 c8    	vfmadd231ps ymm1,ymm19,ymm0
  40edfa:	62 e2 7d 28 18 58 fb 	vbroadcastss ymm19,DWORD PTR [rax-0x14]
  40ee01:	c4 e2 0d 16 c0       	vpermps ymm0,ymm14,ymm0
  40ee06:	62 b2 6d 28 b8 db    	vfmadd231ps ymm3,ymm2,ymm19
  40ee0c:	62 c2 7d 28 18 5e fb 	vbroadcastss ymm19,DWORD PTR [r14-0x14]
  40ee13:	62 b2 6d 28 b8 e3    	vfmadd231ps ymm4,ymm2,ymm19
  40ee19:	62 c2 7d 28 18 5d fb 	vbroadcastss ymm19,DWORD PTR [r13-0x14]
  40ee20:	62 a2 6d 28 b8 e3    	vfmadd231ps ymm20,ymm2,ymm19
  40ee26:	62 e2 7d 28 18 5a 04 	vbroadcastss ymm19,DWORD PTR [rdx+0x10]
  40ee2d:	62 b2 6d 28 b8 f3    	vfmadd231ps ymm6,ymm2,ymm19
  40ee33:	62 c2 7d 28 18 5f fb 	vbroadcastss ymm19,DWORD PTR [r15-0x14]
  40ee3a:	62 b2 6d 28 b8 fb    	vfmadd231ps ymm7,ymm2,ymm19
  40ee40:	62 c2 7d 28 18 5c 24 	vbroadcastss ymm19,DWORD PTR [r12-0x14]
  40ee47:	fb 
  40ee48:	62 32 6d 28 b8 c3    	vfmadd231ps ymm8,ymm2,ymm19
  40ee4e:	62 e2 7d 28 18 5b fb 	vbroadcastss ymm19,DWORD PTR [rbx-0x14]
  40ee55:	62 32 6d 28 b8 cb    	vfmadd231ps ymm9,ymm2,ymm19
  40ee5b:	62 c2 7d 28 18 5b fb 	vbroadcastss ymm19,DWORD PTR [r11-0x14]
  40ee62:	62 32 6d 28 b8 d3    	vfmadd231ps ymm10,ymm2,ymm19
  40ee68:	62 c2 7d 28 18 5a fb 	vbroadcastss ymm19,DWORD PTR [r10-0x14]
  40ee6f:	62 32 6d 28 b8 db    	vfmadd231ps ymm11,ymm2,ymm19
  40ee75:	62 c2 7d 28 18 59 fb 	vbroadcastss ymm19,DWORD PTR [r9-0x14]
  40ee7c:	62 32 6d 28 b8 e3    	vfmadd231ps ymm12,ymm2,ymm19
  40ee82:	62 c2 7d 28 18 58 fb 	vbroadcastss ymm19,DWORD PTR [r8-0x14]
  40ee89:	62 32 6d 28 b8 eb    	vfmadd231ps ymm13,ymm2,ymm19
  40ee8f:	62 e2 7d 28 18 5f fb 	vbroadcastss ymm19,DWORD PTR [rdi-0x14]
  40ee96:	62 a2 6d 28 b8 c3    	vfmadd231ps ymm16,ymm2,ymm19
  40ee9c:	62 e2 7d 28 18 5e fb 	vbroadcastss ymm19,DWORD PTR [rsi-0x14]
  40eea3:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
  40eea8:	62 a2 6d 28 b8 cb    	vfmadd231ps ymm17,ymm2,ymm19
  40eeae:	62 e2 7d 28 18 5a 04 	vbroadcastss ymm19,DWORD PTR [rdx+0x10]
  40eeb5:	48 8b 54 24 38       	mov    rdx,QWORD PTR [rsp+0x38]
  40eeba:	62 a2 6d 28 b8 d3    	vfmadd231ps ymm18,ymm2,ymm19
  40eec0:	62 e2 7d 28 18 5a 04 	vbroadcastss ymm19,DWORD PTR [rdx+0x10]
  40eec7:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
  40eecc:	62 e2 55 28 98 da    	vfmadd132ps ymm19,ymm5,ymm2
  40eed2:	c4 e2 7d 18 69 10    	vbroadcastss ymm5,DWORD PTR [rcx+0x10]
  40eed8:	c4 e2 6d b8 cd       	vfmadd231ps ymm1,ymm2,ymm5
  40eedd:	c4 e2 7d 18 52 40    	vbroadcastss ymm2,DWORD PTR [rdx+0x40]
  40eee3:	48 8b 54 24 40       	mov    rdx,QWORD PTR [rsp+0x40]
  40eee8:	c4 e3 7d 0c c2 80    	vblendps ymm0,ymm0,ymm2,0x80
  40eeee:	c4 e2 7d 18 50 f0    	vbroadcastss ymm2,DWORD PTR [rax-0x10]
  40eef4:	c4 c2 7d 18 6d f0    	vbroadcastss ymm5,DWORD PTR [r13-0x10]
  40eefa:	c4 e2 7d b8 da       	vfmadd231ps ymm3,ymm0,ymm2
  40eeff:	c4 c2 7d 18 56 f0    	vbroadcastss ymm2,DWORD PTR [r14-0x10]
  40ef05:	62 e2 7d 28 b8 e5    	vfmadd231ps ymm20,ymm0,ymm5
  40ef0b:	c4 e2 7d b8 e2       	vfmadd231ps ymm4,ymm0,ymm2
  40ef10:	c4 e2 7d 18 52 14    	vbroadcastss ymm2,DWORD PTR [rdx+0x14]
  40ef16:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
  40ef1b:	c4 e2 7d b8 f2       	vfmadd231ps ymm6,ymm0,ymm2
  40ef20:	c4 c2 7d 18 57 f0    	vbroadcastss ymm2,DWORD PTR [r15-0x10]
  40ef26:	c4 e2 7d 18 68 f4    	vbroadcastss ymm5,DWORD PTR [rax-0xc]
  40ef2c:	c4 e2 7d b8 fa       	vfmadd231ps ymm7,ymm0,ymm2
  40ef31:	c4 c2 7d 18 54 24 f0 	vbroadcastss ymm2,DWORD PTR [r12-0x10]
  40ef38:	c4 62 7d b8 c2       	vfmadd231ps ymm8,ymm0,ymm2
  40ef3d:	c4 e2 7d 18 53 f0    	vbroadcastss ymm2,DWORD PTR [rbx-0x10]
  40ef43:	c4 62 7d b8 ca       	vfmadd231ps ymm9,ymm0,ymm2
  40ef48:	c4 c2 7d 18 53 f0    	vbroadcastss ymm2,DWORD PTR [r11-0x10]
  40ef4e:	c4 62 7d b8 d2       	vfmadd231ps ymm10,ymm0,ymm2
  40ef53:	c4 c2 7d 18 52 f0    	vbroadcastss ymm2,DWORD PTR [r10-0x10]
  40ef59:	c4 62 7d b8 da       	vfmadd231ps ymm11,ymm0,ymm2
  40ef5e:	c4 c2 7d 18 51 f0    	vbroadcastss ymm2,DWORD PTR [r9-0x10]
  40ef64:	c4 62 7d b8 e2       	vfmadd231ps ymm12,ymm0,ymm2
  40ef69:	c4 c2 7d 18 50 f0    	vbroadcastss ymm2,DWORD PTR [r8-0x10]
  40ef6f:	c4 62 7d b8 ea       	vfmadd231ps ymm13,ymm0,ymm2
  40ef74:	c4 e2 7d 18 57 f0    	vbroadcastss ymm2,DWORD PTR [rdi-0x10]
  40ef7a:	62 e2 7d 28 b8 c2    	vfmadd231ps ymm16,ymm0,ymm2
  40ef80:	c4 e2 7d 18 56 f0    	vbroadcastss ymm2,DWORD PTR [rsi-0x10]
  40ef86:	62 e2 7d 28 b8 ca    	vfmadd231ps ymm17,ymm0,ymm2
  40ef8c:	c4 e2 7d 18 52 14    	vbroadcastss ymm2,DWORD PTR [rdx+0x14]
  40ef92:	48 8b 54 24 38       	mov    rdx,QWORD PTR [rsp+0x38]
  40ef97:	62 e2 7d 28 b8 d2    	vfmadd231ps ymm18,ymm0,ymm2
  40ef9d:	c4 e2 7d 18 52 14    	vbroadcastss ymm2,DWORD PTR [rdx+0x14]
  40efa3:	48 8b 54 24 28       	mov    rdx,QWORD PTR [rsp+0x28]
  40efa8:	62 e2 7d 28 b8 da    	vfmadd231ps ymm19,ymm0,ymm2
  40efae:	c4 e2 7d 18 51 14    	vbroadcastss ymm2,DWORD PTR [rcx+0x14]
  40efb4:	c4 e2 75 98 d0       	vfmadd132ps ymm2,ymm1,ymm0
  40efb9:	62 f2 05 48 16 0a    	vpermps zmm1,zmm15,ZMMWORD PTR [rdx]
  40efbf:	c5 fd 28 c1          	vmovapd ymm0,ymm1
  40efc3:	c4 e2 55 b8 d8       	vfmadd231ps ymm3,ymm5,ymm0
  40efc8:	c4 c2 7d 18 6e f4    	vbroadcastss ymm5,DWORD PTR [r14-0xc]
  40efce:	62 f3 7d 48 1b c9 01 	vextractf32x8 ymm1,zmm1,0x1
  40efd5:	c4 e2 55 b8 e0       	vfmadd231ps ymm4,ymm5,ymm0
  40efda:	c4 c2 7d 18 6d f4    	vbroadcastss ymm5,DWORD PTR [r13-0xc]
  40efe0:	48 8b 54 24 40       	mov    rdx,QWORD PTR [rsp+0x40]
  40efe5:	62 e2 55 28 b8 e0    	vfmadd231ps ymm20,ymm5,ymm0
  40efeb:	c4 e2 7d 18 6a 18    	vbroadcastss ymm5,DWORD PTR [rdx+0x18]
  40eff1:	62 e2 7d 28 18 69 06 	vbroadcastss ymm21,DWORD PTR [rcx+0x18]
  40eff8:	c4 e2 55 b8 f0       	vfmadd231ps ymm6,ymm5,ymm0
  40effd:	c4 c2 7d 18 6f f4    	vbroadcastss ymm5,DWORD PTR [r15-0xc]
  40f003:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
  40f008:	c4 e2 55 b8 f8       	vfmadd231ps ymm7,ymm5,ymm0
  40f00d:	c4 c2 7d 18 6c 24 f4 	vbroadcastss ymm5,DWORD PTR [r12-0xc]
  40f014:	62 e2 6d 28 98 e8    	vfmadd132ps ymm21,ymm2,ymm0
  40f01a:	c4 62 55 b8 c0       	vfmadd231ps ymm8,ymm5,ymm0
  40f01f:	c4 e2 7d 18 6b f4    	vbroadcastss ymm5,DWORD PTR [rbx-0xc]
  40f025:	c4 e2 7d 18 50 f8    	vbroadcastss ymm2,DWORD PTR [rax-0x8]
  40f02b:	c4 62 55 b8 c8       	vfmadd231ps ymm9,ymm5,ymm0
  40f030:	c4 c2 7d 18 6b f4    	vbroadcastss ymm5,DWORD PTR [r11-0xc]
  40f036:	c4 e2 75 b8 da       	vfmadd231ps ymm3,ymm1,ymm2
  40f03b:	c4 62 55 b8 d0       	vfmadd231ps ymm10,ymm5,ymm0
  40f040:	c4 c2 7d 18 6a f4    	vbroadcastss ymm5,DWORD PTR [r10-0xc]
  40f046:	c4 c2 7d 18 56 f8    	vbroadcastss ymm2,DWORD PTR [r14-0x8]
  40f04c:	c4 62 55 b8 d8       	vfmadd231ps ymm11,ymm5,ymm0
  40f051:	c4 c2 7d 18 69 f4    	vbroadcastss ymm5,DWORD PTR [r9-0xc]
  40f057:	c4 e2 75 b8 e2       	vfmadd231ps ymm4,ymm1,ymm2
  40f05c:	c4 62 55 b8 e0       	vfmadd231ps ymm12,ymm5,ymm0
  40f061:	c4 c2 7d 18 68 f4    	vbroadcastss ymm5,DWORD PTR [r8-0xc]
  40f067:	62 e1 7c 28 28 f1    	vmovaps ymm22,ymm1
  40f06d:	c4 62 55 b8 e8       	vfmadd231ps ymm13,ymm5,ymm0
  40f072:	c4 e2 7d 18 6f f4    	vbroadcastss ymm5,DWORD PTR [rdi-0xc]
  40f078:	62 e2 55 28 b8 c0    	vfmadd231ps ymm16,ymm5,ymm0
  40f07e:	c4 e2 7d 18 6e f4    	vbroadcastss ymm5,DWORD PTR [rsi-0xc]
  40f084:	62 e2 55 28 b8 c8    	vfmadd231ps ymm17,ymm5,ymm0
  40f08a:	c4 e2 7d 18 6a 18    	vbroadcastss ymm5,DWORD PTR [rdx+0x18]
  40f090:	48 8b 54 24 38       	mov    rdx,QWORD PTR [rsp+0x38]
  40f095:	62 e2 55 28 b8 d0    	vfmadd231ps ymm18,ymm5,ymm0
  40f09b:	c4 e2 7d 18 6a 18    	vbroadcastss ymm5,DWORD PTR [rdx+0x18]
  40f0a1:	48 8b 54 24 40       	mov    rdx,QWORD PTR [rsp+0x40]
  40f0a6:	62 e2 55 28 b8 d8    	vfmadd231ps ymm19,ymm5,ymm0
  40f0ac:	c4 e2 7d 18 52 1c    	vbroadcastss ymm2,DWORD PTR [rdx+0x1c]
  40f0b2:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
  40f0b7:	c4 e2 75 b8 f2       	vfmadd231ps ymm6,ymm1,ymm2
  40f0bc:	c4 c2 7d 18 57 f8    	vbroadcastss ymm2,DWORD PTR [r15-0x8]
  40f0c2:	c4 c2 7d 18 6d f8    	vbroadcastss ymm5,DWORD PTR [r13-0x8]
  40f0c8:	c4 e2 75 b8 fa       	vfmadd231ps ymm7,ymm1,ymm2
  40f0cd:	c4 c2 7d 18 54 24 f8 	vbroadcastss ymm2,DWORD PTR [r12-0x8]
  40f0d4:	62 f2 5d 20 98 e9    	vfmadd132ps ymm5,ymm20,ymm1
  40f0da:	c4 62 75 b8 c2       	vfmadd231ps ymm8,ymm1,ymm2
  40f0df:	c4 e2 7d 18 53 f8    	vbroadcastss ymm2,DWORD PTR [rbx-0x8]
  40f0e5:	c4 e2 0d 16 c0       	vpermps ymm0,ymm14,ymm0
  40f0ea:	c4 62 75 b8 ca       	vfmadd231ps ymm9,ymm1,ymm2
  40f0ef:	c4 c2 7d 18 53 f8    	vbroadcastss ymm2,DWORD PTR [r11-0x8]
  40f0f5:	c4 62 75 b8 d2       	vfmadd231ps ymm10,ymm1,ymm2
  40f0fa:	c4 c2 7d 18 52 f8    	vbroadcastss ymm2,DWORD PTR [r10-0x8]
  40f100:	c4 62 75 b8 da       	vfmadd231ps ymm11,ymm1,ymm2
  40f105:	c4 c2 7d 18 51 f8    	vbroadcastss ymm2,DWORD PTR [r9-0x8]
  40f10b:	c4 62 75 b8 e2       	vfmadd231ps ymm12,ymm1,ymm2
  40f110:	c4 c2 7d 18 50 f8    	vbroadcastss ymm2,DWORD PTR [r8-0x8]
  40f116:	c4 62 75 b8 ea       	vfmadd231ps ymm13,ymm1,ymm2
  40f11b:	c4 e2 7d 18 57 f8    	vbroadcastss ymm2,DWORD PTR [rdi-0x8]
  40f121:	62 e2 75 28 b8 c2    	vfmadd231ps ymm16,ymm1,ymm2
  40f127:	c4 e2 7d 18 56 f8    	vbroadcastss ymm2,DWORD PTR [rsi-0x8]
  40f12d:	62 f2 75 20 98 d1    	vfmadd132ps ymm2,ymm17,ymm1
  40f133:	62 e2 7d 28 18 4a 07 	vbroadcastss ymm17,DWORD PTR [rdx+0x1c]
  40f13a:	48 8b 54 24 38       	mov    rdx,QWORD PTR [rsp+0x38]
  40f13f:	62 a2 75 28 b8 d1    	vfmadd231ps ymm18,ymm1,ymm17
  40f145:	62 e2 7d 28 18 4a 07 	vbroadcastss ymm17,DWORD PTR [rdx+0x1c]
  40f14c:	48 8b 54 24 28       	mov    rdx,QWORD PTR [rsp+0x28]
  40f151:	62 a2 75 28 b8 d9    	vfmadd231ps ymm19,ymm1,ymm17
  40f157:	62 e2 7d 28 18 49 07 	vbroadcastss ymm17,DWORD PTR [rcx+0x1c]
  40f15e:	62 a2 55 20 98 f1    	vfmadd132ps ymm22,ymm21,ymm17
  40f164:	62 e2 7d 28 18 4a 10 	vbroadcastss ymm17,DWORD PTR [rdx+0x40]
  40f16b:	48 8b 54 24 40       	mov    rdx,QWORD PTR [rsp+0x40]
  40f170:	62 b1 7c 28 28 c9    	vmovaps ymm1,ymm17
  40f176:	62 e2 7d 28 18 48 ff 	vbroadcastss ymm17,DWORD PTR [rax-0x4]
  40f17d:	c4 e3 7d 0c c1 80    	vblendps ymm0,ymm0,ymm1,0x80
  40f183:	62 b2 7d 28 b8 d9    	vfmadd231ps ymm3,ymm0,ymm17
  40f189:	62 c2 7d 28 18 4e ff 	vbroadcastss ymm17,DWORD PTR [r14-0x4]
  40f190:	62 b2 7d 28 b8 e1    	vfmadd231ps ymm4,ymm0,ymm17
  40f196:	62 c2 7d 28 18 4d ff 	vbroadcastss ymm17,DWORD PTR [r13-0x4]
  40f19d:	62 b2 7d 28 b8 e9    	vfmadd231ps ymm5,ymm0,ymm17
  40f1a3:	62 e2 7d 28 18 4a 08 	vbroadcastss ymm17,DWORD PTR [rdx+0x20]
  40f1aa:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
  40f1af:	62 b2 7d 28 b8 f1    	vfmadd231ps ymm6,ymm0,ymm17
  40f1b5:	62 c2 7d 28 18 4f ff 	vbroadcastss ymm17,DWORD PTR [r15-0x4]
  40f1bc:	62 b2 7d 28 b8 f9    	vfmadd231ps ymm7,ymm0,ymm17
  40f1c2:	62 c2 7d 28 18 4c 24 	vbroadcastss ymm17,DWORD PTR [r12-0x4]
  40f1c9:	ff 
  40f1ca:	62 32 7d 28 b8 c1    	vfmadd231ps ymm8,ymm0,ymm17
  40f1d0:	62 e2 7d 28 18 4b ff 	vbroadcastss ymm17,DWORD PTR [rbx-0x4]
  40f1d7:	62 32 7d 28 b8 c9    	vfmadd231ps ymm9,ymm0,ymm17
  40f1dd:	62 c2 7d 28 18 4b ff 	vbroadcastss ymm17,DWORD PTR [r11-0x4]
  40f1e4:	62 32 7d 28 b8 d1    	vfmadd231ps ymm10,ymm0,ymm17
  40f1ea:	62 c2 7d 28 18 4a ff 	vbroadcastss ymm17,DWORD PTR [r10-0x4]
  40f1f1:	62 32 7d 28 b8 d9    	vfmadd231ps ymm11,ymm0,ymm17
  40f1f7:	62 c2 7d 28 18 49 ff 	vbroadcastss ymm17,DWORD PTR [r9-0x4]
  40f1fe:	62 32 7d 28 b8 e1    	vfmadd231ps ymm12,ymm0,ymm17
  40f204:	62 c2 7d 28 18 48 ff 	vbroadcastss ymm17,DWORD PTR [r8-0x4]
  40f20b:	62 32 7d 28 b8 e9    	vfmadd231ps ymm13,ymm0,ymm17
  40f211:	62 e2 7d 28 18 4f ff 	vbroadcastss ymm17,DWORD PTR [rdi-0x4]
  40f218:	62 a2 7d 28 b8 c1    	vfmadd231ps ymm16,ymm0,ymm17
  40f21e:	62 e2 7d 28 18 4e ff 	vbroadcastss ymm17,DWORD PTR [rsi-0x4]
  40f225:	62 e2 6d 28 98 c8    	vfmadd132ps ymm17,ymm2,ymm0
  40f22b:	c4 e2 7d 18 52 20    	vbroadcastss ymm2,DWORD PTR [rdx+0x20]
  40f231:	48 8b 54 24 38       	mov    rdx,QWORD PTR [rsp+0x38]
  40f236:	62 e2 7d 28 b8 d2    	vfmadd231ps ymm18,ymm0,ymm2
  40f23c:	c4 e2 7d 18 52 20    	vbroadcastss ymm2,DWORD PTR [rdx+0x20]
  40f242:	62 e2 7d 28 b8 da    	vfmadd231ps ymm19,ymm0,ymm2
  40f248:	c4 e2 7d 18 51 20    	vbroadcastss ymm2,DWORD PTR [rcx+0x20]
  40f24e:	48 8b 0c 24          	mov    rcx,QWORD PTR [rsp]
  40f252:	48 83 44 24 40 24    	add    QWORD PTR [rsp+0x40],0x24
  40f258:	48 01 4c 24 10       	add    QWORD PTR [rsp+0x10],rcx
  40f25d:	48 83 44 24 30 24    	add    QWORD PTR [rsp+0x30],0x24
  40f263:	62 f2 4d 20 98 c2    	vfmadd132ps ymm0,ymm22,ymm2
  40f269:	48 83 44 24 38 24    	add    QWORD PTR [rsp+0x38],0x24
  40f26f:	48 83 44 24 18 24    	add    QWORD PTR [rsp+0x18],0x24
  40f275:	48 01 4c 24 20       	add    QWORD PTR [rsp+0x20],rcx
  40f27a:	48 01 4c 24 28       	add    QWORD PTR [rsp+0x28],rcx
  40f27f:	48 39 44 24 08       	cmp    QWORD PTR [rsp+0x8],rax
  40f284:	0f 85 b6 f7 ff ff    	jne    40ea40 <zreuse_o16_v1+0x1a0>
  40f28a:	48 8b 44 24 f0       	mov    rax,QWORD PTR [rsp-0x10]
  40f28f:	48 8b 5c 24 d8       	mov    rbx,QWORD PTR [rsp-0x28]
  40f294:	c5 fc 11 18          	vmovups YMMWORD PTR [rax],ymm3
  40f298:	c5 fc 11 60 20       	vmovups YMMWORD PTR [rax+0x20],ymm4
  40f29d:	c5 fc 11 68 40       	vmovups YMMWORD PTR [rax+0x40],ymm5
  40f2a2:	c5 fc 11 70 60       	vmovups YMMWORD PTR [rax+0x60],ymm6
  40f2a7:	c5 fc 11 b8 80 00 00 	vmovups YMMWORD PTR [rax+0x80],ymm7
  40f2ae:	00 
  40f2af:	c5 7c 11 80 a0 00 00 	vmovups YMMWORD PTR [rax+0xa0],ymm8
  40f2b6:	00 
  40f2b7:	c5 7c 11 88 c0 00 00 	vmovups YMMWORD PTR [rax+0xc0],ymm9
  40f2be:	00 
  40f2bf:	c5 7c 11 90 e0 00 00 	vmovups YMMWORD PTR [rax+0xe0],ymm10
  40f2c6:	00 
  40f2c7:	c5 7c 11 98 00 01 00 	vmovups YMMWORD PTR [rax+0x100],ymm11
  40f2ce:	00 
  40f2cf:	c5 7c 11 a0 20 01 00 	vmovups YMMWORD PTR [rax+0x120],ymm12
  40f2d6:	00 
  40f2d7:	c5 7c 11 a8 40 01 00 	vmovups YMMWORD PTR [rax+0x140],ymm13
  40f2de:	00 
  40f2df:	62 e1 7c 28 11 40 0b 	vmovups YMMWORD PTR [rax+0x160],ymm16
  40f2e6:	62 e1 7c 28 11 48 0c 	vmovups YMMWORD PTR [rax+0x180],ymm17
  40f2ed:	62 e1 7c 28 11 50 0d 	vmovups YMMWORD PTR [rax+0x1a0],ymm18
  40f2f4:	62 e1 7c 28 11 58 0e 	vmovups YMMWORD PTR [rax+0x1c0],ymm19
  40f2fb:	c5 fc 11 80 e0 01 00 	vmovups YMMWORD PTR [rax+0x1e0],ymm0
  40f302:	00 
  40f303:	48 05 00 02 00 00    	add    rax,0x200
  40f309:	48 89 44 24 f0       	mov    QWORD PTR [rsp-0x10],rax
  40f30e:	48 01 5c 24 f8       	add    QWORD PTR [rsp-0x8],rbx
  40f313:	48 01 5c 24 08       	add    QWORD PTR [rsp+0x8],rbx
  40f318:	48 39 44 24 e8       	cmp    QWORD PTR [rsp-0x18],rax
  40f31d:	0f 85 3d f6 ff ff    	jne    40e960 <zreuse_o16_v1+0xc0>
  40f323:	c5 f8 77             	vzeroupper 
  40f326:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  40f32a:	5b                   	pop    rbx
  40f32b:	41 5c                	pop    r12
  40f32d:	41 5d                	pop    r13
  40f32f:	41 5e                	pop    r14
  40f331:	41 5f                	pop    r15
  40f333:	5d                   	pop    rbp
  40f334:	c3                   	ret    
  40f335:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  40f339:	62 e1 7c 28 28 d8    	vmovaps ymm19,ymm0
  40f33f:	62 e1 7c 28 28 d0    	vmovaps ymm18,ymm0
  40f345:	62 e1 7c 28 28 c8    	vmovaps ymm17,ymm0
  40f34b:	62 e1 7c 28 28 c0    	vmovaps ymm16,ymm0
  40f351:	c5 7c 28 e8          	vmovaps ymm13,ymm0
  40f355:	c5 7c 28 e0          	vmovaps ymm12,ymm0
  40f359:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  40f35d:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  40f361:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  40f365:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  40f369:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  40f36d:	c5 fc 28 f0          	vmovaps ymm6,ymm0
  40f371:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  40f375:	c5 fc 28 e0          	vmovaps ymm4,ymm0
  40f379:	c5 fc 28 d8          	vmovaps ymm3,ymm0
  40f37d:	e9 08 ff ff ff       	jmp    40f28a <zreuse_o16_v1+0x9ea>
  40f382:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40f389:	00 00 00 00 
  40f38d:	0f 1f 00             	nop    DWORD PTR [rax]

000000000040f390 <compress_o4_v3>:
  40f390:	55                   	push   rbp
  40f391:	48 89 e5             	mov    rbp,rsp
  40f394:	41 57                	push   r15
  40f396:	41 56                	push   r14
  40f398:	41 55                	push   r13
  40f39a:	41 54                	push   r12
  40f39c:	53                   	push   rbx
  40f39d:	48 83 e4 c0          	and    rsp,0xffffffffffffffc0
  40f3a1:	48 89 7c 24 d8       	mov    QWORD PTR [rsp-0x28],rdi
  40f3a6:	89 4c 24 f4          	mov    DWORD PTR [rsp-0xc],ecx
  40f3aa:	8b 5d 10             	mov    ebx,DWORD PTR [rbp+0x10]
  40f3ad:	45 85 c0             	test   r8d,r8d
  40f3b0:	0f 8e 51 07 00 00    	jle    40fb07 <compress_o4_v3+0x777>
  40f3b6:	89 c8                	mov    eax,ecx
  40f3b8:	48 98                	cdqe   
  40f3ba:	49 89 fa             	mov    r10,rdi
  40f3bd:	48 8d 3c c0          	lea    rdi,[rax+rax*8]
  40f3c1:	8d 40 ff             	lea    eax,[rax-0x1]
  40f3c4:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  40f3c8:	49 89 f5             	mov    r13,rsi
  40f3cb:	48 8d 74 86 24       	lea    rsi,[rsi+rax*4+0x24]
  40f3d0:	41 8d 40 ff          	lea    eax,[r8-0x1]
  40f3d4:	c1 e8 02             	shr    eax,0x2
  40f3d7:	48 8d 04 40          	lea    rax,[rax+rax*2]
  40f3db:	49 89 d4             	mov    r12,rdx
  40f3de:	48 c1 e0 07          	shl    rax,0x7
  40f3e2:	48 63 cb             	movsxd rcx,ebx
  40f3e5:	49 8d 84 04 80 01 00 	lea    rax,[r12+rax*1+0x180]
  40f3ec:	00 
  40f3ed:	49 89 ff             	mov    r15,rdi
  40f3f0:	4d 8d 74 fd 00       	lea    r14,[r13+rdi*8+0x0]
  40f3f5:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  40f3fa:	49 63 d1             	movsxd rdx,r9d
  40f3fd:	48 8d 04 8d 00 00 00 	lea    rax,[rcx*4+0x0]
  40f404:	00 
  40f405:	48 c1 e7 02          	shl    rdi,0x2
  40f409:	49 8d 0c ca          	lea    rcx,[r10+rcx*8]
  40f40d:	48 0f af d0          	imul   rdx,rax
  40f411:	48 89 7c 24 d0       	mov    QWORD PTR [rsp-0x30],rdi
  40f416:	4c 01 d0             	add    rax,r10
  40f419:	48 89 4c 24 e0       	mov    QWORD PTR [rsp-0x20],rcx
  40f41e:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  40f423:	b8 55 55 00 00       	mov    eax,0x5555
  40f428:	c5 f8 92 c8          	kmovw  k1,eax
  40f42c:	49 c1 e7 04          	shl    r15,0x4
  40f430:	b8 ff 7f 00 00       	mov    eax,0x7fff
  40f435:	c5 f8 92 d0          	kmovw  k2,eax
  40f439:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  40f440:	8b 44 24 f4          	mov    eax,DWORD PTR [rsp-0xc]
  40f444:	85 c0                	test   eax,eax
  40f446:	0f 8e f3 05 00 00    	jle    40fa3f <compress_o4_v3+0x6af>
  40f44c:	48 8b 44 24 d0       	mov    rax,QWORD PTR [rsp-0x30]
  40f451:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  40f455:	4e 8d 14 28          	lea    r10,[rax+r13*1]
  40f459:	4e 8d 0c 30          	lea    r9,[rax+r14*1]
  40f45d:	4c 8b 5c 24 d8       	mov    r11,QWORD PTR [rsp-0x28]
  40f462:	4c 8b 44 24 e8       	mov    r8,QWORD PTR [rsp-0x18]
  40f467:	48 8b 7c 24 e0       	mov    rdi,QWORD PTR [rsp-0x20]
  40f46c:	4c 89 f1             	mov    rcx,r14
  40f46f:	4c 89 e8             	mov    rax,r13
  40f472:	c5 fc 28 c8          	vmovaps ymm1,ymm0
  40f476:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  40f47a:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  40f47e:	62 e1 7c 28 28 c0    	vmovaps ymm16,ymm0
  40f484:	c5 7c 28 f0          	vmovaps ymm14,ymm0
  40f488:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  40f48c:	c5 7c 28 e0          	vmovaps ymm12,ymm0
  40f490:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  40f494:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  40f498:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  40f49c:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  40f4a0:	e9 0f 04 00 00       	jmp    40f8b4 <compress_o4_v3+0x524>
  40f4a5:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40f4ac:	00 00 00 00 
  40f4b0:	62 d1 7c 48 10 83 88 	vmovups zmm0,ZMMWORD PTR [r11+0x88]
  40f4b7:	00 00 00 
  40f4ba:	c4 62 7d 18 68 08    	vbroadcastss ymm13,DWORD PTR [rax+0x8]
  40f4c0:	62 f2 7d c9 8a c0    	vcompressps zmm0{k1}{z},zmm0
  40f4c6:	c4 62 15 b8 fc       	vfmadd231ps ymm15,ymm13,ymm4
  40f4cb:	c4 62 15 b8 e3       	vfmadd231ps ymm12,ymm13,ymm3
  40f4d0:	c4 62 15 b8 c8       	vfmadd231ps ymm9,ymm13,ymm0
  40f4d5:	c4 42 7d 18 52 08    	vbroadcastss ymm10,DWORD PTR [r10+0x8]
  40f4db:	c4 62 7d 18 69 08    	vbroadcastss ymm13,DWORD PTR [rcx+0x8]
  40f4e1:	c4 62 2d b8 c4       	vfmadd231ps ymm8,ymm10,ymm4
  40f4e6:	c4 c2 7d 18 69 08    	vbroadcastss ymm5,DWORD PTR [r9+0x8]
  40f4ec:	62 41 7c 48 10 28    	vmovups zmm29,ZMMWORD PTR [r8]
  40f4f2:	62 41 7c 48 10 70 01 	vmovups zmm30,ZMMWORD PTR [r8+0x40]
  40f4f9:	62 41 7c 48 10 78 02 	vmovups zmm31,ZMMWORD PTR [r8+0x80]
  40f500:	c4 62 15 b8 f3       	vfmadd231ps ymm14,ymm13,ymm3
  40f505:	c4 e2 2d b8 f3       	vfmadd231ps ymm6,ymm10,ymm3
  40f50a:	c4 e2 15 b8 fc       	vfmadd231ps ymm7,ymm13,ymm4
  40f50f:	c4 62 15 b8 d8       	vfmadd231ps ymm11,ymm13,ymm0
  40f514:	c5 7c 28 eb          	vmovaps ymm13,ymm3
  40f518:	c4 e2 7d 18 58 0c    	vbroadcastss ymm3,DWORD PTR [rax+0xc]
  40f51e:	62 72 75 20 98 d0    	vfmadd132ps ymm10,ymm17,ymm0
  40f524:	c4 e2 6d 98 e5       	vfmadd132ps ymm4,ymm2,ymm5
  40f529:	c4 62 75 98 ed       	vfmadd132ps ymm13,ymm1,ymm5
  40f52e:	62 62 7d c9 8a ea    	vcompressps zmm2{k1}{z},zmm29
  40f534:	62 62 7d c9 8a f1    	vcompressps zmm1{k1}{z},zmm30
  40f53a:	62 f2 7d 20 98 e8    	vfmadd132ps ymm5,ymm16,ymm0
  40f540:	62 62 7d c9 8a f8    	vcompressps zmm0{k1}{z},zmm31
  40f546:	c4 62 65 b8 fa       	vfmadd231ps ymm15,ymm3,ymm2
  40f54b:	c4 62 65 b8 e1       	vfmadd231ps ymm12,ymm3,ymm1
  40f550:	c4 62 65 b8 c8       	vfmadd231ps ymm9,ymm3,ymm0
  40f555:	c4 c2 7d 18 5a 0c    	vbroadcastss ymm3,DWORD PTR [r10+0xc]
  40f55b:	62 e2 7d 28 18 41 03 	vbroadcastss ymm16,DWORD PTR [rcx+0xc]
  40f562:	c4 62 65 b8 c2       	vfmadd231ps ymm8,ymm3,ymm2
  40f567:	62 f2 7d 20 b8 fa    	vfmadd231ps ymm7,ymm16,ymm2
  40f56d:	c4 e2 65 b8 f1       	vfmadd231ps ymm6,ymm3,ymm1
  40f572:	c4 62 65 b8 d0       	vfmadd231ps ymm10,ymm3,ymm0
  40f577:	62 c1 7c 48 10 a8 04 	vmovups zmm21,ZMMWORD PTR [r8+0x4]
  40f57e:	00 00 00 
  40f581:	c5 7c 29 f3          	vmovaps ymm3,ymm14
  40f585:	c4 42 7d 18 71 0c    	vbroadcastss ymm14,DWORD PTR [r9+0xc]
  40f58b:	62 c1 7c 28 28 c8    	vmovaps ymm17,ymm8
  40f591:	c4 62 7d 18 41 10    	vbroadcastss ymm8,DWORD PTR [rcx+0x10]
  40f597:	c4 e2 0d b8 e2       	vfmadd231ps ymm4,ymm14,ymm2
  40f59c:	62 e2 7d c9 8a ea    	vcompressps zmm2{k1}{z},zmm21
  40f5a2:	c4 e2 3d b8 fa       	vfmadd231ps ymm7,ymm8,ymm2
  40f5a7:	62 c1 7c 48 10 b0 44 	vmovups zmm22,ZMMWORD PTR [r8+0x44]
  40f5ae:	00 00 00 
  40f5b1:	62 c1 7c 48 10 b8 84 	vmovups zmm23,ZMMWORD PTR [r8+0x84]
  40f5b8:	00 00 00 
  40f5bb:	c4 62 0d b8 e9       	vfmadd231ps ymm13,ymm14,ymm1
  40f5c0:	c4 e2 0d b8 e8       	vfmadd231ps ymm5,ymm14,ymm0
  40f5c5:	c4 62 7d 18 70 10    	vbroadcastss ymm14,DWORD PTR [rax+0x10]
  40f5cb:	62 f2 7d 20 b8 d9    	vfmadd231ps ymm3,ymm16,ymm1
  40f5d1:	62 72 7d 20 b8 d8    	vfmadd231ps ymm11,ymm16,ymm0
  40f5d7:	62 e2 7d c9 8a f1    	vcompressps zmm1{k1}{z},zmm22
  40f5dd:	62 e2 7d c9 8a f8    	vcompressps zmm0{k1}{z},zmm23
  40f5e3:	c4 62 0d b8 fa       	vfmadd231ps ymm15,ymm14,ymm2
  40f5e8:	c4 62 0d b8 e1       	vfmadd231ps ymm12,ymm14,ymm1
  40f5ed:	c4 62 0d b8 c8       	vfmadd231ps ymm9,ymm14,ymm0
  40f5f2:	c4 42 7d 18 72 10    	vbroadcastss ymm14,DWORD PTR [r10+0x10]
  40f5f8:	62 41 7c 48 10 80 08 	vmovups zmm24,ZMMWORD PTR [r8+0x8]
  40f5ff:	00 00 00 
  40f602:	62 e2 0d 28 b8 ca    	vfmadd231ps ymm17,ymm14,ymm2
  40f608:	c4 e2 0d b8 f1       	vfmadd231ps ymm6,ymm14,ymm1
  40f60d:	c4 62 0d b8 d0       	vfmadd231ps ymm10,ymm14,ymm0
  40f612:	62 41 7c 48 10 88 48 	vmovups zmm25,ZMMWORD PTR [r8+0x48]
  40f619:	00 00 00 
  40f61c:	c5 7c 28 f7          	vmovaps ymm14,ymm7
  40f620:	c4 c2 7d 18 79 10    	vbroadcastss ymm7,DWORD PTR [r9+0x10]
  40f626:	c4 e2 3d b8 d9       	vfmadd231ps ymm3,ymm8,ymm1
  40f62b:	c4 e2 45 b8 e2       	vfmadd231ps ymm4,ymm7,ymm2
  40f630:	c4 62 45 b8 e9       	vfmadd231ps ymm13,ymm7,ymm1
  40f635:	c4 62 3d b8 d8       	vfmadd231ps ymm11,ymm8,ymm0
  40f63a:	c4 e2 45 b8 e8       	vfmadd231ps ymm5,ymm7,ymm0
  40f63f:	62 62 7d c9 8a c2    	vcompressps zmm2{k1}{z},zmm24
  40f645:	62 62 7d c9 8a c9    	vcompressps zmm1{k1}{z},zmm25
  40f64b:	83 fb 31             	cmp    ebx,0x31
  40f64e:	0f 84 dc 03 00 00    	je     40fa30 <compress_o4_v3+0x6a0>
  40f654:	62 d1 7c 48 10 80 88 	vmovups zmm0,ZMMWORD PTR [r8+0x88]
  40f65b:	00 00 00 
  40f65e:	62 e2 7d 28 18 40 05 	vbroadcastss ymm16,DWORD PTR [rax+0x14]
  40f665:	c5 7c 29 ff          	vmovaps ymm7,ymm15
  40f669:	c4 42 7d 18 7a 14    	vbroadcastss ymm15,DWORD PTR [r10+0x14]
  40f66f:	62 72 7d 20 b8 e1    	vfmadd231ps ymm12,ymm16,ymm1
  40f675:	c4 e2 05 b8 f1       	vfmadd231ps ymm6,ymm15,ymm1
  40f67a:	62 e2 7d 28 18 61 05 	vbroadcastss ymm20,DWORD PTR [rcx+0x14]
  40f681:	62 e2 05 28 b8 ca    	vfmadd231ps ymm17,ymm15,ymm2
  40f687:	62 f2 7d c9 8a c0    	vcompressps zmm0{k1}{z},zmm0
  40f68d:	c4 62 05 b8 d0       	vfmadd231ps ymm10,ymm15,ymm0
  40f692:	62 72 5d 20 b8 f2    	vfmadd231ps ymm14,ymm20,ymm2
  40f698:	c4 42 7d 18 79 14    	vbroadcastss ymm15,DWORD PTR [r9+0x14]
  40f69e:	62 f2 5d 20 b8 d9    	vfmadd231ps ymm3,ymm20,ymm1
  40f6a4:	62 61 7c 48 10 17    	vmovups zmm26,ZMMWORD PTR [rdi]
  40f6aa:	62 72 7d 20 b8 c8    	vfmadd231ps ymm9,ymm16,ymm0
  40f6b0:	62 f2 7d 20 b8 fa    	vfmadd231ps ymm7,ymm16,ymm2
  40f6b6:	62 c2 7d 28 18 42 06 	vbroadcastss ymm16,DWORD PTR [r10+0x18]
  40f6bd:	c4 e2 05 b8 e2       	vfmadd231ps ymm4,ymm15,ymm2
  40f6c2:	c4 e2 05 b8 e8       	vfmadd231ps ymm5,ymm15,ymm0
  40f6c7:	62 62 7d c9 8a d2    	vcompressps zmm2{k1}{z},zmm26
  40f6cd:	c4 62 05 b8 e9       	vfmadd231ps ymm13,ymm15,ymm1
  40f6d2:	62 61 7c 48 10 5f 01 	vmovups zmm27,ZMMWORD PTR [rdi+0x40]
  40f6d9:	62 e2 7d 20 b8 ca    	vfmadd231ps ymm17,ymm16,ymm2
  40f6df:	c4 41 7c 28 c4       	vmovaps ymm8,ymm12
  40f6e4:	62 61 7c 48 10 67 02 	vmovups zmm28,ZMMWORD PTR [rdi+0x80]
  40f6eb:	c5 7c 28 e6          	vmovaps ymm12,ymm6
  40f6ef:	c4 e2 7d 18 71 18    	vbroadcastss ymm6,DWORD PTR [rcx+0x18]
  40f6f5:	62 62 7d c9 8a d9    	vcompressps zmm1{k1}{z},zmm27
  40f6fb:	62 72 5d 20 b8 d8    	vfmadd231ps ymm11,ymm20,ymm0
  40f701:	62 e2 7d 28 18 50 06 	vbroadcastss ymm18,DWORD PTR [rax+0x18]
  40f708:	62 62 7d c9 8a e0    	vcompressps zmm0{k1}{z},zmm28
  40f70e:	c4 62 4d b8 f2       	vfmadd231ps ymm14,ymm6,ymm2
  40f713:	c4 e2 4d b8 d9       	vfmadd231ps ymm3,ymm6,ymm1
  40f718:	62 e1 7c 28 28 e6    	vmovaps ymm20,ymm6
  40f71e:	62 61 7c 48 10 af 04 	vmovups zmm29,ZMMWORD PTR [rdi+0x4]
  40f725:	00 00 00 
  40f728:	c4 c2 7d 18 71 18    	vbroadcastss ymm6,DWORD PTR [r9+0x18]
  40f72e:	62 72 7d 20 b8 e1    	vfmadd231ps ymm12,ymm16,ymm1
  40f734:	62 e1 7c 28 28 da    	vmovaps ymm19,ymm2
  40f73a:	62 e2 2d 28 98 c0    	vfmadd132ps ymm16,ymm10,ymm0
  40f740:	c4 42 7d 18 52 1c    	vbroadcastss ymm10,DWORD PTR [r10+0x1c]
  40f746:	62 f2 6d 20 b8 fa    	vfmadd231ps ymm7,ymm18,ymm2
  40f74c:	62 e2 5d 28 98 de    	vfmadd132ps ymm19,ymm4,ymm6
  40f752:	62 62 7d c9 8a ea    	vcompressps zmm2{k1}{z},zmm29
  40f758:	c4 62 4d b8 e9       	vfmadd231ps ymm13,ymm6,ymm1
  40f75d:	c4 e2 55 98 f0       	vfmadd132ps ymm6,ymm5,ymm0
  40f762:	62 e2 2d 28 b8 ca    	vfmadd231ps ymm17,ymm10,ymm2
  40f768:	62 72 6d 20 b8 c1    	vfmadd231ps ymm8,ymm18,ymm1
  40f76e:	62 e2 25 28 98 e0    	vfmadd132ps ymm20,ymm11,ymm0
  40f774:	62 e2 35 28 98 d0    	vfmadd132ps ymm18,ymm9,ymm0
  40f77a:	c4 e2 7d 18 61 1c    	vbroadcastss ymm4,DWORD PTR [rcx+0x1c]
  40f780:	62 61 7c 48 10 b7 44 	vmovups zmm30,ZMMWORD PTR [rdi+0x44]
  40f787:	00 00 00 
  40f78a:	62 61 7c 48 10 bf 84 	vmovups zmm31,ZMMWORD PTR [rdi+0x84]
  40f791:	00 00 00 
  40f794:	c4 62 7d 18 48 1c    	vbroadcastss ymm9,DWORD PTR [rax+0x1c]
  40f79a:	c5 7c 28 fe          	vmovaps ymm15,ymm6
  40f79e:	62 e1 7c 48 10 af 08 	vmovups zmm21,ZMMWORD PTR [rdi+0x8]
  40f7a5:	00 00 00 
  40f7a8:	c4 c2 7d 18 71 1c    	vbroadcastss ymm6,DWORD PTR [r9+0x1c]
  40f7ae:	62 e1 7c 48 10 b7 48 	vmovups zmm22,ZMMWORD PTR [rdi+0x48]
  40f7b5:	00 00 00 
  40f7b8:	62 62 7d c9 8a f1    	vcompressps zmm1{k1}{z},zmm30
  40f7be:	62 62 7d c9 8a f8    	vcompressps zmm0{k1}{z},zmm31
  40f7c4:	62 31 7c 28 28 d9    	vmovaps ymm11,ymm17
  40f7ca:	c5 fc 28 ec          	vmovaps ymm5,ymm4
  40f7ce:	62 e1 7c 28 28 ca    	vmovaps ymm17,ymm2
  40f7d4:	c4 e2 35 b8 fa       	vfmadd231ps ymm7,ymm9,ymm2
  40f7d9:	c4 62 35 b8 c1       	vfmadd231ps ymm8,ymm9,ymm1
  40f7de:	c4 62 2d b8 e1       	vfmadd231ps ymm12,ymm10,ymm1
  40f7e3:	c4 62 5d b8 f2       	vfmadd231ps ymm14,ymm4,ymm2
  40f7e8:	c4 e2 5d b8 d9       	vfmadd231ps ymm3,ymm4,ymm1
  40f7ed:	c4 62 4d b8 e9       	vfmadd231ps ymm13,ymm6,ymm1
  40f7f2:	62 e2 35 28 b8 d0    	vfmadd231ps ymm18,ymm9,ymm0
  40f7f8:	62 e2 2d 28 b8 c0    	vfmadd231ps ymm16,ymm10,ymm0
  40f7fe:	62 f2 5d 20 98 e8    	vfmadd132ps ymm5,ymm20,ymm0
  40f804:	62 e2 65 20 98 ce    	vfmadd132ps ymm17,ymm19,ymm6
  40f80a:	c4 62 4d b8 f8       	vfmadd231ps ymm15,ymm6,ymm0
  40f80f:	62 e2 7d c9 8a ea    	vcompressps zmm2{k1}{z},zmm21
  40f815:	62 e2 7d c9 8a f1    	vcompressps zmm1{k1}{z},zmm22
  40f81b:	83 fb 31             	cmp    ebx,0x31
  40f81e:	0f 84 fc 01 00 00    	je     40fa20 <compress_o4_v3+0x690>
  40f824:	62 f1 7c 48 10 87 88 	vmovups zmm0,ZMMWORD PTR [rdi+0x88]
  40f82b:	00 00 00 
  40f82e:	c4 42 7d 18 52 20    	vbroadcastss ymm10,DWORD PTR [r10+0x20]
  40f834:	62 f2 7d c9 8a c0    	vcompressps zmm0{k1}{z},zmm0
  40f83a:	c4 62 7d 18 48 20    	vbroadcastss ymm9,DWORD PTR [rax+0x20]
  40f840:	c4 e2 7d 18 61 20    	vbroadcastss ymm4,DWORD PTR [rcx+0x20]
  40f846:	c4 c2 7d 18 71 20    	vbroadcastss ymm6,DWORD PTR [r9+0x20]
  40f84c:	c4 62 2d b8 da       	vfmadd231ps ymm11,ymm10,ymm2
  40f851:	c4 62 2d b8 e1       	vfmadd231ps ymm12,ymm10,ymm1
  40f856:	48 83 c0 24          	add    rax,0x24
  40f85a:	62 72 7d 20 98 d0    	vfmadd132ps ymm10,ymm16,ymm0
  40f860:	62 e1 7c 28 28 c3    	vmovaps ymm16,ymm3
  40f866:	c4 e2 35 b8 fa       	vfmadd231ps ymm7,ymm9,ymm2
  40f86b:	c4 62 35 b8 c1       	vfmadd231ps ymm8,ymm9,ymm1
  40f870:	c4 62 5d b8 f2       	vfmadd231ps ymm14,ymm4,ymm2
  40f875:	62 72 6d 20 98 c8    	vfmadd132ps ymm9,ymm18,ymm0
  40f87b:	62 e2 5d 28 b8 c1    	vfmadd231ps ymm16,ymm4,ymm1
  40f881:	c4 e2 5d b8 e8       	vfmadd231ps ymm5,ymm4,ymm0
  40f886:	62 f2 75 20 98 d6    	vfmadd132ps ymm2,ymm17,ymm6
  40f88c:	c4 e2 15 98 ce       	vfmadd132ps ymm1,ymm13,ymm6
  40f891:	c4 e2 05 98 c6       	vfmadd132ps ymm0,ymm15,ymm6
  40f896:	49 01 d3             	add    r11,rdx
  40f899:	49 83 c2 24          	add    r10,0x24
  40f89d:	48 83 c1 24          	add    rcx,0x24
  40f8a1:	49 83 c1 24          	add    r9,0x24
  40f8a5:	48 01 d7             	add    rdi,rdx
  40f8a8:	49 01 d0             	add    r8,rdx
  40f8ab:	48 39 c6             	cmp    rsi,rax
  40f8ae:	0f 84 cc 01 00 00    	je     40fa80 <compress_o4_v3+0x6f0>
  40f8b4:	62 c1 7c 48 10 2b    	vmovups zmm21,ZMMWORD PTR [r11]
  40f8ba:	c4 62 7d 18 28       	vbroadcastss ymm13,DWORD PTR [rax]
  40f8bf:	62 e2 7d c9 8a ec    	vcompressps zmm4{k1}{z},zmm21
  40f8c5:	c4 e2 15 b8 fc       	vfmadd231ps ymm7,ymm13,ymm4
  40f8ca:	62 c1 7c 48 10 73 01 	vmovups zmm22,ZMMWORD PTR [r11+0x40]
  40f8d1:	62 c1 7c 48 10 7b 02 	vmovups zmm23,ZMMWORD PTR [r11+0x80]
  40f8d8:	62 e2 7d c9 8a f3    	vcompressps zmm3{k1}{z},zmm22
  40f8de:	62 e2 7d c9 8a fe    	vcompressps zmm6{k1}{z},zmm23
  40f8e4:	c5 7c 28 ff          	vmovaps ymm15,ymm7
  40f8e8:	c4 c2 7d 18 3a       	vbroadcastss ymm7,DWORD PTR [r10]
  40f8ed:	62 c1 7c 28 28 c8    	vmovaps ymm17,ymm8
  40f8f3:	c4 41 7c 28 c3       	vmovaps ymm8,ymm11
  40f8f8:	c4 62 7d 18 19       	vbroadcastss ymm11,DWORD PTR [rcx]
  40f8fd:	c4 62 45 b8 e3       	vfmadd231ps ymm12,ymm7,ymm3
  40f902:	c4 62 45 b8 d6       	vfmadd231ps ymm10,ymm7,ymm6
  40f907:	62 e2 15 28 b8 cb    	vfmadd231ps ymm17,ymm13,ymm3
  40f90d:	c4 62 45 b8 c4       	vfmadd231ps ymm8,ymm7,ymm4
  40f912:	c5 7c 29 f7          	vmovaps ymm7,ymm14
  40f916:	62 e2 25 28 b8 c3    	vfmadd231ps ymm16,ymm11,ymm3
  40f91c:	c4 e2 25 b8 fc       	vfmadd231ps ymm7,ymm11,ymm4
  40f921:	c4 62 55 98 de       	vfmadd132ps ymm11,ymm5,ymm6
  40f926:	c4 c2 7d 18 29       	vbroadcastss ymm5,DWORD PTR [r9]
  40f92b:	62 41 7c 48 10 8b 44 	vmovups zmm25,ZMMWORD PTR [r11+0x44]
  40f932:	00 00 00 
  40f935:	c4 62 15 b8 ce       	vfmadd231ps ymm9,ymm13,ymm6
  40f93a:	c4 e2 55 b8 c6       	vfmadd231ps ymm0,ymm5,ymm6
  40f93f:	c4 e2 7d 18 70 04    	vbroadcastss ymm6,DWORD PTR [rax+0x4]
  40f945:	c4 e2 55 b8 cb       	vfmadd231ps ymm1,ymm5,ymm3
  40f94a:	62 62 7d c9 8a cb    	vcompressps zmm3{k1}{z},zmm25
  40f950:	62 e2 4d 28 b8 cb    	vfmadd231ps ymm17,ymm6,ymm3
  40f956:	62 41 7c 48 10 83 04 	vmovups zmm24,ZMMWORD PTR [r11+0x4]
  40f95d:	00 00 00 
  40f960:	62 41 7c 48 10 93 84 	vmovups zmm26,ZMMWORD PTR [r11+0x84]
  40f967:	00 00 00 
  40f96a:	c4 e2 55 b8 d4       	vfmadd231ps ymm2,ymm5,ymm4
  40f96f:	c4 41 7c 28 ec       	vmovaps ymm13,ymm12
  40f974:	62 62 7d c9 8a c4    	vcompressps zmm4{k1}{z},zmm24
  40f97a:	62 62 7d c9 8a d5    	vcompressps zmm5{k1}{z},zmm26
  40f980:	62 31 7c 28 28 e1    	vmovaps ymm12,ymm17
  40f986:	62 c2 7d 28 18 4a 01 	vbroadcastss ymm17,DWORD PTR [r10+0x4]
  40f98d:	c4 62 4d b8 fc       	vfmadd231ps ymm15,ymm6,ymm4
  40f992:	c4 62 4d b8 cd       	vfmadd231ps ymm9,ymm6,ymm5
  40f997:	c5 7c 29 ee          	vmovaps ymm6,ymm13
  40f99b:	c4 42 7d 18 69 04    	vbroadcastss ymm13,DWORD PTR [r9+0x4]
  40f9a1:	62 72 75 20 b8 c4    	vfmadd231ps ymm8,ymm17,ymm4
  40f9a7:	62 f2 75 20 b8 f3    	vfmadd231ps ymm6,ymm17,ymm3
  40f9ad:	62 41 7c 48 10 9b 08 	vmovups zmm27,ZMMWORD PTR [r11+0x8]
  40f9b4:	00 00 00 
  40f9b7:	62 e2 2d 28 98 cd    	vfmadd132ps ymm17,ymm10,ymm5
  40f9bd:	62 41 7c 48 10 a3 48 	vmovups zmm28,ZMMWORD PTR [r11+0x48]
  40f9c4:	00 00 00 
  40f9c7:	c4 62 7d 18 51 04    	vbroadcastss ymm10,DWORD PTR [rcx+0x4]
  40f9cd:	62 31 7c 28 28 f0    	vmovaps ymm14,ymm16
  40f9d3:	62 c1 7c 28 28 c5    	vmovaps ymm16,ymm13
  40f9d9:	c4 e2 2d b8 fc       	vfmadd231ps ymm7,ymm10,ymm4
  40f9de:	c4 62 2d b8 f3       	vfmadd231ps ymm14,ymm10,ymm3
  40f9e3:	c4 e2 15 b8 d4       	vfmadd231ps ymm2,ymm13,ymm4
  40f9e8:	c4 e2 15 b8 cb       	vfmadd231ps ymm1,ymm13,ymm3
  40f9ed:	c4 62 2d b8 dd       	vfmadd231ps ymm11,ymm10,ymm5
  40f9f2:	62 e2 7d 28 98 c5    	vfmadd132ps ymm16,ymm0,ymm5
  40f9f8:	62 62 7d c9 8a dc    	vcompressps zmm4{k1}{z},zmm27
  40f9fe:	62 62 7d c9 8a e3    	vcompressps zmm3{k1}{z},zmm28
  40fa04:	83 fb 31             	cmp    ebx,0x31
  40fa07:	0f 85 a3 fa ff ff    	jne    40f4b0 <compress_o4_v3+0x120>
  40fa0d:	62 d1 7c ca 10 83 88 	vmovups zmm0{k2}{z},ZMMWORD PTR [r11+0x88]
  40fa14:	00 00 00 
  40fa17:	e9 9e fa ff ff       	jmp    40f4ba <compress_o4_v3+0x12a>
  40fa1c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  40fa20:	62 f1 7c ca 10 87 88 	vmovups zmm0{k2}{z},ZMMWORD PTR [rdi+0x88]
  40fa27:	00 00 00 
  40fa2a:	e9 ff fd ff ff       	jmp    40f82e <compress_o4_v3+0x49e>
  40fa2f:	90                   	nop
  40fa30:	62 d1 7c ca 10 80 88 	vmovups zmm0{k2}{z},ZMMWORD PTR [r8+0x88]
  40fa37:	00 00 00 
  40fa3a:	e9 1f fc ff ff       	jmp    40f65e <compress_o4_v3+0x2ce>
  40fa3f:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
  40fa43:	c5 fc 28 c8          	vmovaps ymm1,ymm0
  40fa47:	c5 fc 28 d0          	vmovaps ymm2,ymm0
  40fa4b:	c5 fc 28 e8          	vmovaps ymm5,ymm0
  40fa4f:	62 e1 7c 28 28 c0    	vmovaps ymm16,ymm0
  40fa55:	c5 7c 28 f0          	vmovaps ymm14,ymm0
  40fa59:	c5 7c 28 d0          	vmovaps ymm10,ymm0
  40fa5d:	c5 7c 28 e0          	vmovaps ymm12,ymm0
  40fa61:	c5 7c 28 d8          	vmovaps ymm11,ymm0
  40fa65:	c5 7c 28 c8          	vmovaps ymm9,ymm0
  40fa69:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  40fa6d:	c5 fc 28 f8          	vmovaps ymm7,ymm0
  40fa71:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40fa78:	00 00 00 00 
  40fa7c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  40fa80:	c4 c1 7c 11 3c 24    	vmovups YMMWORD PTR [r12],ymm7
  40fa86:	c4 41 7c 11 44 24 20 	vmovups YMMWORD PTR [r12+0x20],ymm8
  40fa8d:	c4 41 7c 11 4c 24 40 	vmovups YMMWORD PTR [r12+0x40],ymm9
  40fa94:	c4 41 7c 11 5c 24 60 	vmovups YMMWORD PTR [r12+0x60],ymm11
  40fa9b:	c4 41 7c 11 a4 24 80 	vmovups YMMWORD PTR [r12+0x80],ymm12
  40faa2:	00 00 00 
  40faa5:	c4 41 7c 11 94 24 a0 	vmovups YMMWORD PTR [r12+0xa0],ymm10
  40faac:	00 00 00 
  40faaf:	c4 41 7c 11 b4 24 c0 	vmovups YMMWORD PTR [r12+0xc0],ymm14
  40fab6:	00 00 00 
  40fab9:	62 c1 7c 28 11 44 24 	vmovups YMMWORD PTR [r12+0xe0],ymm16
  40fac0:	07 
  40fac1:	c4 c1 7c 11 ac 24 00 	vmovups YMMWORD PTR [r12+0x100],ymm5
  40fac8:	01 00 00 
  40facb:	c4 c1 7c 11 94 24 20 	vmovups YMMWORD PTR [r12+0x120],ymm2
  40fad2:	01 00 00 
  40fad5:	c4 c1 7c 11 8c 24 40 	vmovups YMMWORD PTR [r12+0x140],ymm1
  40fadc:	01 00 00 
  40fadf:	c4 c1 7c 11 84 24 60 	vmovups YMMWORD PTR [r12+0x160],ymm0
  40fae6:	01 00 00 
  40fae9:	49 81 c4 80 01 00 00 	add    r12,0x180
  40faf0:	4c 01 fe             	add    rsi,r15
  40faf3:	4d 01 fd             	add    r13,r15
  40faf6:	4d 01 fe             	add    r14,r15
  40faf9:	4c 39 64 24 f8       	cmp    QWORD PTR [rsp-0x8],r12
  40fafe:	0f 85 3c f9 ff ff    	jne    40f440 <compress_o4_v3+0xb0>
  40fb04:	c5 f8 77             	vzeroupper 
  40fb07:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  40fb0b:	5b                   	pop    rbx
  40fb0c:	41 5c                	pop    r12
  40fb0e:	41 5d                	pop    r13
  40fb10:	41 5e                	pop    r14
  40fb12:	41 5f                	pop    r15
  40fb14:	5d                   	pop    rbp
  40fb15:	c3                   	ret    
  40fb16:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  40fb1d:	00 00 00 

000000000040fb20 <creuse_o4_v3>:
  40fb20:	55                   	push   rbp
  40fb21:	48 89 e5             	mov    rbp,rsp
  40fb24:	41 57                	push   r15
  40fb26:	41 56                	push   r14
  40fb28:	41 55                	push   r13
  40fb2a:	41 54                	push   r12
  40fb2c:	53                   	push   rbx
  40fb2d:	48 83 e4 c0          	and    rsp,0xffffffffffffffc0
  40fb31:	48 89 7c 24 d8       	mov    QWORD PTR [rsp-0x28],rdi
  40fb36:	89 4c 24 f4          	mov    DWORD PTR [rsp-0xc],ecx
  40fb3a:	45 85 c0             	test   r8d,r8d
  40fb3d:	0f 8e 67 06 00 00    	jle    4101aa <creuse_o4_v3+0x68a>
  40fb43:	48 63 c1             	movsxd rax,ecx
  40fb46:	4c 8d 3c c0          	lea    r15,[rax+rax*8]
  40fb4a:	8d 40 ff             	lea    eax,[rax-0x1]
  40fb4d:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  40fb51:	4e 8d 2c fe          	lea    r13,[rsi+r15*8]
  40fb55:	49 89 f4             	mov    r12,rsi
  40fb58:	48 8d 74 86 24       	lea    rsi,[rsi+rax*4+0x24]
  40fb5d:	41 8d 40 ff          	lea    eax,[r8-0x1]
  40fb61:	c1 e8 02             	shr    eax,0x2
  40fb64:	48 8d 04 40          	lea    rax,[rax+rax*2]
  40fb68:	48 89 d3             	mov    rbx,rdx
  40fb6b:	48 c1 e0 07          	shl    rax,0x7
  40fb6f:	48 8d 84 03 80 01 00 	lea    rax,[rbx+rax*1+0x180]
  40fb76:	00 
  40fb77:	48 89 44 24 f8       	mov    QWORD PTR [rsp-0x8],rax
  40fb7c:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  40fb80:	49 63 d1             	movsxd rdx,r9d
  40fb83:	48 c1 e0 02          	shl    rax,0x2
  40fb87:	48 01 c7             	add    rdi,rax
  40fb8a:	48 0f af d0          	imul   rdx,rax
  40fb8e:	48 89 7c 24 e0       	mov    QWORD PTR [rsp-0x20],rdi
  40fb93:	48 01 f8             	add    rax,rdi
  40fb96:	4d 89 fe             	mov    r14,r15
  40fb99:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  40fb9e:	62 71 fd 28 6f 35 38 	vmovdqa64 ymm14,YMMWORD PTR [rip+0x2038]        # 411be0 <variants+0x4c0>
  40fba5:	20 00 00 
  40fba8:	b8 55 55 00 00       	mov    eax,0x5555
  40fbad:	c5 f8 92 d0          	kmovw  k2,eax
  40fbb1:	49 c1 e6 04          	shl    r14,0x4
  40fbb5:	b8 aa aa ff ff       	mov    eax,0xffffaaaa
  40fbba:	49 c1 e7 02          	shl    r15,0x2
  40fbbe:	c5 f8 92 c8          	kmovw  k1,eax
  40fbc2:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40fbc9:	00 00 00 00 
  40fbcd:	0f 1f 00             	nop    DWORD PTR [rax]
  40fbd0:	8b 44 24 f4          	mov    eax,DWORD PTR [rsp-0xc]
  40fbd4:	85 c0                	test   eax,eax
  40fbd6:	0f 8e dd 05 00 00    	jle    4101b9 <creuse_o4_v3+0x699>
  40fbdc:	62 a1 4c 00 57 f6    	vxorps xmm22,xmm22,xmm22
  40fbe2:	4c 8b 5c 24 d8       	mov    r11,QWORD PTR [rsp-0x28]
  40fbe7:	4c 8b 54 24 e8       	mov    r10,QWORD PTR [rsp-0x18]
  40fbec:	4c 8b 4c 24 e0       	mov    r9,QWORD PTR [rsp-0x20]
  40fbf1:	4f 8d 04 27          	lea    r8,[r15+r12*1]
  40fbf5:	4b 8d 3c 2f          	lea    rdi,[r15+r13*1]
  40fbf9:	4c 89 e9             	mov    rcx,r13
  40fbfc:	4c 89 e0             	mov    rax,r12
  40fbff:	62 b1 7c 28 28 d6    	vmovaps ymm2,ymm22
  40fc05:	62 31 7c 28 28 ce    	vmovaps ymm9,ymm22
  40fc0b:	62 a1 7c 28 28 fe    	vmovaps ymm23,ymm22
  40fc11:	62 b1 7c 28 28 de    	vmovaps ymm3,ymm22
  40fc17:	62 31 7c 28 28 d6    	vmovaps ymm10,ymm22
  40fc1d:	62 21 7c 28 28 c6    	vmovaps ymm24,ymm22
  40fc23:	62 b1 7c 28 28 e6    	vmovaps ymm4,ymm22
  40fc29:	62 b1 7c 28 28 fe    	vmovaps ymm7,ymm22
  40fc2f:	62 21 7c 28 28 ce    	vmovaps ymm25,ymm22
  40fc35:	62 b1 7c 28 28 ee    	vmovaps ymm5,ymm22
  40fc3b:	62 31 7c 28 28 c6    	vmovaps ymm8,ymm22
  40fc41:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  40fc48:	00 00 00 00 
  40fc4c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  40fc50:	62 c1 7c 48 10 13    	vmovups zmm18,ZMMWORD PTR [r11]
  40fc56:	c4 62 7d 18 28       	vbroadcastss ymm13,DWORD PTR [rax]
  40fc5b:	c4 42 7d 18 20       	vbroadcastss ymm12,DWORD PTR [r8]
  40fc60:	c4 62 7d 18 39       	vbroadcastss ymm15,DWORD PTR [rcx]
  40fc65:	62 e2 7d 28 18 0f    	vbroadcastss ymm17,DWORD PTR [rdi]
  40fc6b:	62 e2 7d ca 8a d1    	vcompressps zmm1{k2}{z},zmm18
  40fc71:	c5 7c 29 c8          	vmovaps ymm0,ymm9
  40fc75:	62 f2 75 20 b8 c1    	vfmadd231ps ymm0,ymm17,ymm1
  40fc7b:	c4 62 15 b8 c1       	vfmadd231ps ymm8,ymm13,ymm1
  40fc80:	c4 e2 1d b8 f9       	vfmadd231ps ymm7,ymm12,ymm1
  40fc85:	c4 62 05 b8 d1       	vfmadd231ps ymm10,ymm15,ymm1
  40fc8a:	62 e2 7d 28 18 60 01 	vbroadcastss ymm20,DWORD PTR [rax+0x4]
  40fc91:	62 c2 7d 28 18 40 01 	vbroadcastss ymm16,DWORD PTR [r8+0x4]
  40fc98:	62 62 7d 28 18 79 01 	vbroadcastss ymm31,DWORD PTR [rcx+0x4]
  40fc9f:	62 62 7d 28 18 77 01 	vbroadcastss ymm30,DWORD PTR [rdi+0x4]
  40fca6:	62 a2 7d c9 8a d2    	vcompressps zmm18{k1}{z},zmm18
  40fcac:	62 32 5d 20 b8 c2    	vfmadd231ps ymm8,ymm20,ymm18
  40fcb2:	62 b2 7d 20 b8 fa    	vfmadd231ps ymm7,ymm16,ymm18
  40fcb8:	62 32 05 20 b8 d2    	vfmadd231ps ymm10,ymm31,ymm18
  40fcbe:	62 82 7d 28 98 d6    	vfmadd132ps ymm18,ymm0,ymm30
  40fcc4:	c4 c2 7d 18 43 40    	vbroadcastss ymm0,DWORD PTR [r11+0x40]
  40fcca:	62 62 7d 28 18 58 02 	vbroadcastss ymm27,DWORD PTR [rax+0x8]
  40fcd1:	62 e2 7d 28 18 5f 02 	vbroadcastss ymm19,DWORD PTR [rdi+0x8]
  40fcd8:	62 42 7d 28 18 68 02 	vbroadcastss ymm29,DWORD PTR [r8+0x8]
  40fcdf:	62 62 7d 28 18 61 02 	vbroadcastss ymm28,DWORD PTR [rcx+0x8]
  40fce6:	62 d1 7c 48 10 73 01 	vmovups zmm6,ZMMWORD PTR [r11+0x40]
  40fced:	c4 e2 0d 16 c9       	vpermps ymm1,ymm14,ymm1
  40fcf2:	c4 e3 75 0c c8 80    	vblendps ymm1,ymm1,ymm0,0x80
  40fcf8:	62 12 75 28 b8 c3    	vfmadd231ps ymm8,ymm1,ymm27
  40fcfe:	62 92 75 28 b8 fd    	vfmadd231ps ymm7,ymm1,ymm29
  40fd04:	62 12 75 28 b8 d4    	vfmadd231ps ymm10,ymm1,ymm28
  40fd0a:	62 a2 75 28 b8 d3    	vfmadd231ps ymm18,ymm1,ymm19
  40fd10:	62 f2 7d ca 8a f1    	vcompressps zmm1{k2}{z},zmm6
  40fd16:	62 f2 75 20 b8 d1    	vfmadd231ps ymm2,ymm17,ymm1
  40fd1c:	c4 e2 15 b8 e9       	vfmadd231ps ymm5,ymm13,ymm1
  40fd21:	c4 e2 1d b8 e1       	vfmadd231ps ymm4,ymm12,ymm1
  40fd26:	c4 e2 05 b8 d9       	vfmadd231ps ymm3,ymm15,ymm1
  40fd2b:	62 f2 7d c9 8a f6    	vcompressps zmm6{k1}{z},zmm6
  40fd31:	c4 c2 7d 18 83 80 00 	vbroadcastss ymm0,DWORD PTR [r11+0x80]
  40fd38:	00 00 
  40fd3a:	62 f2 5d 20 b8 ee    	vfmadd231ps ymm5,ymm20,ymm6
  40fd40:	62 f2 7d 20 b8 e6    	vfmadd231ps ymm4,ymm16,ymm6
  40fd46:	62 f2 05 20 b8 de    	vfmadd231ps ymm3,ymm31,ymm6
  40fd4c:	62 92 6d 28 98 f6    	vfmadd132ps ymm6,ymm2,ymm30
  40fd52:	c4 e2 0d 16 d1       	vpermps ymm2,ymm14,ymm1
  40fd57:	c4 e3 6d 0c d0 80    	vblendps ymm2,ymm2,ymm0,0x80
  40fd5d:	62 92 6d 28 b8 eb    	vfmadd231ps ymm5,ymm2,ymm27
  40fd63:	62 92 6d 28 b8 e5    	vfmadd231ps ymm4,ymm2,ymm29
  40fd69:	62 92 6d 28 b8 dc    	vfmadd231ps ymm3,ymm2,ymm28
  40fd6f:	62 b2 4d 28 98 d3    	vfmadd132ps ymm2,ymm6,ymm19
  40fd75:	62 d1 7c 48 10 73 02 	vmovups zmm6,ZMMWORD PTR [r11+0x80]
  40fd7c:	c4 c2 7d 18 83 c0 00 	vbroadcastss ymm0,DWORD PTR [r11+0xc0]
  40fd83:	00 00 
  40fd85:	62 d2 7d ca 8a f1    	vcompressps zmm9{k2}{z},zmm6
  40fd8b:	62 42 15 28 b8 c9    	vfmadd231ps ymm25,ymm13,ymm9
  40fd91:	62 f2 7d c9 8a f6    	vcompressps zmm6{k1}{z},zmm6
  40fd97:	62 42 1d 28 b8 c1    	vfmadd231ps ymm24,ymm12,ymm9
  40fd9d:	62 c2 05 28 b8 f9    	vfmadd231ps ymm23,ymm15,ymm9
  40fda3:	62 c2 75 20 b8 f1    	vfmadd231ps ymm22,ymm17,ymm9
  40fda9:	62 e2 35 20 98 e6    	vfmadd132ps ymm20,ymm25,ymm6
  40fdaf:	62 51 7c 48 10 39    	vmovups zmm15,ZMMWORD PTR [r9]
  40fdb5:	62 e2 3d 20 98 c6    	vfmadd132ps ymm16,ymm24,ymm6
  40fdbb:	62 62 45 20 98 fe    	vfmadd132ps ymm31,ymm23,ymm6
  40fdc1:	62 62 4d 20 98 f6    	vfmadd132ps ymm30,ymm22,ymm6
  40fdc7:	c4 c2 0d 16 f1       	vpermps ymm6,ymm14,ymm9
  40fdcc:	c4 e3 4d 0c f0 80    	vblendps ymm6,ymm6,ymm0,0x80
  40fdd2:	62 31 7c 28 28 dc    	vmovaps ymm11,ymm20
  40fdd8:	62 62 7d 28 18 47 03 	vbroadcastss ymm24,DWORD PTR [rdi+0xc]
  40fddf:	62 42 7d 28 18 50 03 	vbroadcastss ymm26,DWORD PTR [r8+0xc]
  40fde6:	62 62 7d 28 18 49 03 	vbroadcastss ymm25,DWORD PTR [rcx+0xc]
  40fded:	62 12 4d 28 b8 db    	vfmadd231ps ymm11,ymm6,ymm27
  40fdf3:	62 62 7d 28 18 58 03 	vbroadcastss ymm27,DWORD PTR [rax+0xc]
  40fdfa:	62 72 7d ca 8a f8    	vcompressps zmm0{k2}{z},zmm15
  40fe00:	62 e2 3d 20 b8 d0    	vfmadd231ps ymm18,ymm24,ymm0
  40fe06:	62 72 25 20 b8 c0    	vfmadd231ps ymm8,ymm27,ymm0
  40fe0c:	62 f2 2d 20 b8 f8    	vfmadd231ps ymm7,ymm26,ymm0
  40fe12:	62 72 35 20 b8 d0    	vfmadd231ps ymm10,ymm25,ymm0
  40fe18:	62 e2 7d 28 18 78 04 	vbroadcastss ymm23,DWORD PTR [rax+0x10]
  40fe1f:	62 c2 7d 28 18 70 04 	vbroadcastss ymm22,DWORD PTR [r8+0x10]
  40fe26:	c4 62 7d 18 4f 10    	vbroadcastss ymm9,DWORD PTR [rdi+0x10]
  40fe2c:	62 62 7d 20 98 ee    	vfmadd132ps ymm29,ymm16,ymm6
  40fe32:	62 e2 7d 28 18 41 04 	vbroadcastss ymm16,DWORD PTR [rcx+0x10]
  40fe39:	62 52 7d c9 8a ff    	vcompressps zmm15{k1}{z},zmm15
  40fe3f:	62 52 45 20 b8 c7    	vfmadd231ps ymm8,ymm23,ymm15
  40fe45:	62 d2 4d 20 b8 ff    	vfmadd231ps ymm7,ymm22,ymm15
  40fe4b:	62 52 7d 20 b8 d7    	vfmadd231ps ymm10,ymm16,ymm15
  40fe51:	62 52 6d 20 98 f9    	vfmadd132ps ymm15,ymm18,ymm9
  40fe57:	c4 c2 7d 18 49 40    	vbroadcastss ymm1,DWORD PTR [r9+0x40]
  40fe5d:	c4 e2 0d 16 c0       	vpermps ymm0,ymm14,ymm0
  40fe62:	c4 e3 7d 0c c1 80    	vblendps ymm0,ymm0,ymm1,0x80
  40fe68:	62 e2 7d 28 18 68 05 	vbroadcastss ymm21,DWORD PTR [rax+0x14]
  40fe6f:	62 c2 7d 28 18 60 05 	vbroadcastss ymm20,DWORD PTR [r8+0x14]
  40fe76:	62 62 05 20 98 e6    	vfmadd132ps ymm28,ymm31,ymm6
  40fe7c:	62 b2 0d 20 98 f3    	vfmadd132ps ymm6,ymm30,ymm19
  40fe82:	62 e2 7d 28 18 59 05 	vbroadcastss ymm19,DWORD PTR [rcx+0x14]
  40fe89:	62 62 7d 28 18 77 05 	vbroadcastss ymm30,DWORD PTR [rdi+0x14]
  40fe90:	62 d1 7c 48 10 49 01 	vmovups zmm1,ZMMWORD PTR [r9+0x40]
  40fe97:	62 32 7d 28 b8 c5    	vfmadd231ps ymm8,ymm0,ymm21
  40fe9d:	62 b2 7d 28 b8 fc    	vfmadd231ps ymm7,ymm0,ymm20
  40fea3:	62 32 7d 28 b8 d3    	vfmadd231ps ymm10,ymm0,ymm19
  40fea9:	62 12 7d 28 b8 fe    	vfmadd231ps ymm15,ymm0,ymm30
  40feaf:	62 f2 7d ca 8a c8    	vcompressps zmm0{k2}{z},zmm1
  40feb5:	62 f2 25 20 b8 e8    	vfmadd231ps ymm5,ymm27,ymm0
  40febb:	62 f2 2d 20 b8 e0    	vfmadd231ps ymm4,ymm26,ymm0
  40fec1:	62 f2 35 20 b8 d8    	vfmadd231ps ymm3,ymm25,ymm0
  40fec7:	62 f2 3d 20 b8 d0    	vfmadd231ps ymm2,ymm24,ymm0
  40fecd:	62 f2 7d c9 8a c9    	vcompressps zmm1{k1}{z},zmm1
  40fed3:	62 f2 45 20 b8 e9    	vfmadd231ps ymm5,ymm23,ymm1
  40fed9:	62 f2 4d 20 b8 e1    	vfmadd231ps ymm4,ymm22,ymm1
  40fedf:	62 f2 7d 20 b8 d9    	vfmadd231ps ymm3,ymm16,ymm1
  40fee5:	c4 e2 35 b8 d1       	vfmadd231ps ymm2,ymm9,ymm1
  40feea:	c4 42 7d 18 a1 80 00 	vbroadcastss ymm12,DWORD PTR [r9+0x80]
  40fef1:	00 00 
  40fef3:	c4 e2 0d 16 c8       	vpermps ymm1,ymm14,ymm0
  40fef8:	62 d1 7c 48 10 41 02 	vmovups zmm0,ZMMWORD PTR [r9+0x80]
  40feff:	c4 c3 75 0c cc 80    	vblendps ymm1,ymm1,ymm12,0x80
  40ff05:	62 b2 75 28 b8 ed    	vfmadd231ps ymm5,ymm1,ymm21
  40ff0b:	62 b2 75 28 b8 e4    	vfmadd231ps ymm4,ymm1,ymm20
  40ff11:	62 b2 75 28 b8 db    	vfmadd231ps ymm3,ymm1,ymm19
  40ff17:	62 92 6d 28 98 ce    	vfmadd132ps ymm1,ymm2,ymm30
  40ff1d:	62 f2 7d ca 8a c2    	vcompressps zmm2{k2}{z},zmm0
  40ff23:	62 f2 3d 20 b8 f2    	vfmadd231ps ymm6,ymm24,ymm2
  40ff29:	62 62 25 28 98 da    	vfmadd132ps ymm27,ymm11,ymm2
  40ff2f:	62 62 15 20 98 d2    	vfmadd132ps ymm26,ymm29,ymm2
  40ff35:	62 62 1d 20 98 ca    	vfmadd132ps ymm25,ymm28,ymm2
  40ff3b:	62 f2 7d c9 8a c0    	vcompressps zmm0{k1}{z},zmm0
  40ff41:	c4 62 4d 98 c8       	vfmadd132ps ymm9,ymm6,ymm0
  40ff46:	62 e2 25 20 98 f8    	vfmadd132ps ymm23,ymm27,ymm0
  40ff4c:	62 e2 2d 20 98 f0    	vfmadd132ps ymm22,ymm26,ymm0
  40ff52:	62 e2 35 20 98 c0    	vfmadd132ps ymm16,ymm25,ymm0
  40ff58:	c4 c2 7d 18 81 c0 00 	vbroadcastss ymm0,DWORD PTR [r9+0xc0]
  40ff5f:	00 00 
  40ff61:	c4 e2 0d 16 f2       	vpermps ymm6,ymm14,ymm2
  40ff66:	c4 e3 4d 0c f0 80    	vblendps ymm6,ymm6,ymm0,0x80
  40ff6c:	62 e2 45 20 98 ee    	vfmadd132ps ymm21,ymm23,ymm6
  40ff72:	62 e2 4d 20 98 e6    	vfmadd132ps ymm20,ymm22,ymm6
  40ff78:	62 e2 7d 20 98 de    	vfmadd132ps ymm19,ymm16,ymm6
  40ff7e:	62 92 35 28 98 f6    	vfmadd132ps ymm6,ymm9,ymm30
  40ff84:	62 51 7c 48 10 0a    	vmovups zmm9,ZMMWORD PTR [r10]
  40ff8a:	62 e2 7d 28 18 50 06 	vbroadcastss ymm18,DWORD PTR [rax+0x18]
  40ff91:	62 c2 7d 28 18 48 06 	vbroadcastss ymm17,DWORD PTR [r8+0x18]
  40ff98:	62 62 7d 28 18 51 06 	vbroadcastss ymm26,DWORD PTR [rcx+0x18]
  40ff9f:	62 e2 7d 28 18 47 06 	vbroadcastss ymm16,DWORD PTR [rdi+0x18]
  40ffa6:	62 72 7d ca 8a c8    	vcompressps zmm0{k2}{z},zmm9
  40ffac:	c5 7c 29 fa          	vmovaps ymm2,ymm15
  40ffb0:	62 72 6d 20 b8 c0    	vfmadd231ps ymm8,ymm18,ymm0
  40ffb6:	62 f2 75 20 b8 f8    	vfmadd231ps ymm7,ymm17,ymm0
  40ffbc:	62 f2 7d 20 b8 d0    	vfmadd231ps ymm2,ymm16,ymm0
  40ffc2:	62 72 2d 20 b8 d0    	vfmadd231ps ymm10,ymm26,ymm0
  40ffc8:	c4 62 7d 18 58 1c    	vbroadcastss ymm11,DWORD PTR [rax+0x1c]
  40ffce:	c4 42 7d 18 60 1c    	vbroadcastss ymm12,DWORD PTR [r8+0x1c]
  40ffd4:	c4 62 7d 18 69 1c    	vbroadcastss ymm13,DWORD PTR [rcx+0x1c]
  40ffda:	c4 62 7d 18 7f 1c    	vbroadcastss ymm15,DWORD PTR [rdi+0x1c]
  40ffe0:	62 52 7d c9 8a c9    	vcompressps zmm9{k1}{z},zmm9
  40ffe6:	c4 42 25 b8 c1       	vfmadd231ps ymm8,ymm11,ymm9
  40ffeb:	c4 c2 1d b8 f9       	vfmadd231ps ymm7,ymm12,ymm9
  40fff0:	c4 42 15 b8 d1       	vfmadd231ps ymm10,ymm13,ymm9
  40fff5:	c4 42 6d 98 cf       	vfmadd132ps ymm9,ymm2,ymm15
  40fffa:	c4 c2 7d 18 52 40    	vbroadcastss ymm2,DWORD PTR [r10+0x40]
  410000:	c4 e2 0d 16 c0       	vpermps ymm0,ymm14,ymm0
  410005:	c4 e3 7d 0c c2 80    	vblendps ymm0,ymm0,ymm2,0x80
  41000b:	62 62 7d 28 18 48 08 	vbroadcastss ymm25,DWORD PTR [rax+0x20]
  410012:	62 42 7d 28 18 40 08 	vbroadcastss ymm24,DWORD PTR [r8+0x20]
  410019:	62 e2 7d 28 18 79 08 	vbroadcastss ymm23,DWORD PTR [rcx+0x20]
  410020:	62 e2 7d 28 18 77 08 	vbroadcastss ymm22,DWORD PTR [rdi+0x20]
  410027:	62 d1 7c 48 10 52 01 	vmovups zmm2,ZMMWORD PTR [r10+0x40]
  41002e:	62 12 7d 28 b8 c1    	vfmadd231ps ymm8,ymm0,ymm25
  410034:	62 92 7d 28 b8 f8    	vfmadd231ps ymm7,ymm0,ymm24
  41003a:	62 32 7d 28 b8 d7    	vfmadd231ps ymm10,ymm0,ymm23
  410040:	62 32 7d 28 b8 ce    	vfmadd231ps ymm9,ymm0,ymm22
  410046:	62 f2 7d ca 8a d0    	vcompressps zmm0{k2}{z},zmm2
  41004c:	62 f2 6d 20 b8 e8    	vfmadd231ps ymm5,ymm18,ymm0
  410052:	62 f2 75 20 b8 e0    	vfmadd231ps ymm4,ymm17,ymm0
  410058:	62 f2 7d 20 b8 c8    	vfmadd231ps ymm1,ymm16,ymm0
  41005e:	62 f2 2d 20 b8 d8    	vfmadd231ps ymm3,ymm26,ymm0
  410064:	62 f2 7d c9 8a d2    	vcompressps zmm2{k1}{z},zmm2
  41006a:	c4 e2 25 b8 ea       	vfmadd231ps ymm5,ymm11,ymm2
  41006f:	c4 e2 1d b8 e2       	vfmadd231ps ymm4,ymm12,ymm2
  410074:	c4 e2 0d 16 c0       	vpermps ymm0,ymm14,ymm0
  410079:	c4 e2 15 b8 da       	vfmadd231ps ymm3,ymm13,ymm2
  41007e:	c4 c2 75 98 d7       	vfmadd132ps ymm2,ymm1,ymm15
  410083:	c4 c2 7d 18 8a 80 00 	vbroadcastss ymm1,DWORD PTR [r10+0x80]
  41008a:	00 00 
  41008c:	48 83 c0 24          	add    rax,0x24
  410090:	c4 e3 7d 0c c1 80    	vblendps ymm0,ymm0,ymm1,0x80
  410096:	62 d1 7c 48 10 4a 02 	vmovups zmm1,ZMMWORD PTR [r10+0x80]
  41009d:	62 92 7d 28 b8 e9    	vfmadd231ps ymm5,ymm0,ymm25
  4100a3:	62 92 7d 28 b8 e0    	vfmadd231ps ymm4,ymm0,ymm24
  4100a9:	62 b2 7d 28 b8 df    	vfmadd231ps ymm3,ymm0,ymm23
  4100af:	62 b2 7d 28 b8 d6    	vfmadd231ps ymm2,ymm0,ymm22
  4100b5:	62 f2 7d ca 8a c8    	vcompressps zmm0{k2}{z},zmm1
  4100bb:	62 e2 55 20 98 d0    	vfmadd132ps ymm18,ymm21,ymm0
  4100c1:	62 e2 5d 20 98 c8    	vfmadd132ps ymm17,ymm20,ymm0
  4100c7:	62 e2 2d 20 b8 d8    	vfmadd231ps ymm19,ymm26,ymm0
  4100cd:	62 f2 7d 20 b8 f0    	vfmadd231ps ymm6,ymm16,ymm0
  4100d3:	62 f2 7d c9 8a c9    	vcompressps zmm1{k1}{z},zmm1
  4100d9:	62 72 6d 20 98 d9    	vfmadd132ps ymm11,ymm18,ymm1
  4100df:	62 72 75 20 98 e1    	vfmadd132ps ymm12,ymm17,ymm1
  4100e5:	62 72 65 20 98 e9    	vfmadd132ps ymm13,ymm19,ymm1
  4100eb:	c4 62 4d 98 f9       	vfmadd132ps ymm15,ymm6,ymm1
  4100f0:	c4 c2 7d 18 8a c0 00 	vbroadcastss ymm1,DWORD PTR [r10+0xc0]
  4100f7:	00 00 
  4100f9:	c4 e2 0d 16 c0       	vpermps ymm0,ymm14,ymm0
  4100fe:	c4 e3 7d 0c c1 80    	vblendps ymm0,ymm0,ymm1,0x80
  410104:	62 62 25 28 98 c8    	vfmadd132ps ymm25,ymm11,ymm0
  41010a:	62 62 1d 28 98 c0    	vfmadd132ps ymm24,ymm12,ymm0
  410110:	62 e2 15 28 98 f8    	vfmadd132ps ymm23,ymm13,ymm0
  410116:	62 e2 05 28 98 f0    	vfmadd132ps ymm22,ymm15,ymm0
  41011c:	49 01 d3             	add    r11,rdx
  41011f:	49 83 c0 24          	add    r8,0x24
  410123:	48 83 c1 24          	add    rcx,0x24
  410127:	48 83 c7 24          	add    rdi,0x24
  41012b:	49 01 d1             	add    r9,rdx
  41012e:	49 01 d2             	add    r10,rdx
  410131:	48 39 c6             	cmp    rsi,rax
  410134:	0f 85 16 fb ff ff    	jne    40fc50 <creuse_o4_v3+0x130>
  41013a:	c5 7c 11 03          	vmovups YMMWORD PTR [rbx],ymm8
  41013e:	c5 fc 11 6b 20       	vmovups YMMWORD PTR [rbx+0x20],ymm5
  410143:	62 61 7c 28 11 4b 02 	vmovups YMMWORD PTR [rbx+0x40],ymm25
  41014a:	c5 fc 11 7b 60       	vmovups YMMWORD PTR [rbx+0x60],ymm7
  41014f:	c5 fc 11 a3 80 00 00 	vmovups YMMWORD PTR [rbx+0x80],ymm4
  410156:	00 
  410157:	62 61 7c 28 11 43 05 	vmovups YMMWORD PTR [rbx+0xa0],ymm24
  41015e:	c5 7c 11 93 c0 00 00 	vmovups YMMWORD PTR [rbx+0xc0],ymm10
  410165:	00 
  410166:	c5 fc 11 9b e0 00 00 	vmovups YMMWORD PTR [rbx+0xe0],ymm3
  41016d:	00 
  41016e:	62 e1 7c 28 11 7b 08 	vmovups YMMWORD PTR [rbx+0x100],ymm23
  410175:	c5 7c 11 8b 20 01 00 	vmovups YMMWORD PTR [rbx+0x120],ymm9
  41017c:	00 
  41017d:	c5 fc 11 93 40 01 00 	vmovups YMMWORD PTR [rbx+0x140],ymm2
  410184:	00 
  410185:	62 e1 7c 28 11 73 0b 	vmovups YMMWORD PTR [rbx+0x160],ymm22
  41018c:	48 81 c3 80 01 00 00 	add    rbx,0x180
  410193:	4d 01 f4             	add    r12,r14
  410196:	4d 01 f5             	add    r13,r14
  410199:	4c 01 f6             	add    rsi,r14
  41019c:	48 39 5c 24 f8       	cmp    QWORD PTR [rsp-0x8],rbx
  4101a1:	0f 85 29 fa ff ff    	jne    40fbd0 <creuse_o4_v3+0xb0>
  4101a7:	c5 f8 77             	vzeroupper 
  4101aa:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  4101ae:	5b                   	pop    rbx
  4101af:	41 5c                	pop    r12
  4101b1:	41 5d                	pop    r13
  4101b3:	41 5e                	pop    r14
  4101b5:	41 5f                	pop    r15
  4101b7:	5d                   	pop    rbp
  4101b8:	c3                   	ret    
  4101b9:	62 a1 4c 00 57 f6    	vxorps xmm22,xmm22,xmm22
  4101bf:	62 b1 7c 28 28 d6    	vmovaps ymm2,ymm22
  4101c5:	62 31 7c 28 28 ce    	vmovaps ymm9,ymm22
  4101cb:	62 a1 7c 28 28 fe    	vmovaps ymm23,ymm22
  4101d1:	62 b1 7c 28 28 de    	vmovaps ymm3,ymm22
  4101d7:	62 31 7c 28 28 d6    	vmovaps ymm10,ymm22
  4101dd:	62 21 7c 28 28 c6    	vmovaps ymm24,ymm22
  4101e3:	62 b1 7c 28 28 e6    	vmovaps ymm4,ymm22
  4101e9:	62 b1 7c 28 28 fe    	vmovaps ymm7,ymm22
  4101ef:	62 21 7c 28 28 ce    	vmovaps ymm25,ymm22
  4101f5:	62 b1 7c 28 28 ee    	vmovaps ymm5,ymm22
  4101fb:	62 31 7c 28 28 c6    	vmovaps ymm8,ymm22
  410201:	e9 34 ff ff ff       	jmp    41013a <creuse_o4_v3+0x61a>
  410206:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  41020d:	00 00 00 

0000000000410210 <creuse_o8_v3>:
  410210:	55                   	push   rbp
  410211:	48 89 e5             	mov    rbp,rsp
  410214:	41 57                	push   r15
  410216:	41 56                	push   r14
  410218:	41 55                	push   r13
  41021a:	41 54                	push   r12
  41021c:	53                   	push   rbx
  41021d:	48 83 e4 c0          	and    rsp,0xffffffffffffffc0
  410221:	48 81 ec c8 02 00 00 	sub    rsp,0x2c8
  410228:	48 89 7c 24 c0       	mov    QWORD PTR [rsp-0x40],rdi
  41022d:	89 4c 24 e4          	mov    DWORD PTR [rsp-0x1c],ecx
  410231:	45 85 c0             	test   r8d,r8d
  410234:	0f 8e f3 10 00 00    	jle    41132d <creuse_o8_v3+0x111d>
  41023a:	48 63 c1             	movsxd rax,ecx
  41023d:	49 89 d5             	mov    r13,rdx
  410240:	48 8d 14 c0          	lea    rdx,[rax+rax*8]
  410244:	48 6b c0 6c          	imul   rax,rax,0x6c
  410248:	89 cb                	mov    ebx,ecx
  41024a:	48 89 d1             	mov    rcx,rdx
  41024d:	48 c1 e1 05          	shl    rcx,0x5
  410251:	48 89 4c 24 d8       	mov    QWORD PTR [rsp-0x28],rcx
  410256:	48 89 74 24 f0       	mov    QWORD PTR [rsp-0x10],rsi
  41025b:	48 89 f1             	mov    rcx,rsi
  41025e:	48 8d 34 06          	lea    rsi,[rsi+rax*1]
  410262:	48 01 f0             	add    rax,rsi
  410265:	48 89 04 24          	mov    QWORD PTR [rsp],rax
  410269:	8d 43 ff             	lea    eax,[rbx-0x1]
  41026c:	48 8d 04 c0          	lea    rax,[rax+rax*8]
  410270:	4c 8d 7c 81 24       	lea    r15,[rcx+rax*4+0x24]
  410275:	41 8d 40 ff          	lea    eax,[r8-0x1]
  410279:	c1 e8 03             	shr    eax,0x3
  41027c:	48 8d 04 40          	lea    rax,[rax+rax*2]
  410280:	48 c1 e0 08          	shl    rax,0x8
  410284:	49 8d 84 05 00 03 00 	lea    rax,[r13+rax*1+0x300]
  41028b:	00 
  41028c:	48 89 44 24 e8       	mov    QWORD PTR [rsp-0x18],rax
  410291:	48 63 45 10          	movsxd rax,DWORD PTR [rbp+0x10]
  410295:	48 8d 1c 95 00 00 00 	lea    rbx,[rdx*4+0x0]
  41029c:	00 
  41029d:	48 c1 e0 02          	shl    rax,0x2
  4102a1:	4d 63 f1             	movsxd r14,r9d
  4102a4:	48 89 5c 24 b8       	mov    QWORD PTR [rsp-0x48],rbx
  4102a9:	48 8d 1c 07          	lea    rbx,[rdi+rax*1]
  4102ad:	4c 0f af f0          	imul   r14,rax
  4102b1:	48 89 74 24 f8       	mov    QWORD PTR [rsp-0x8],rsi
  4102b6:	48 01 d8             	add    rax,rbx
  4102b9:	48 89 5c 24 c8       	mov    QWORD PTR [rsp-0x38],rbx
  4102be:	48 89 44 24 d0       	mov    QWORD PTR [rsp-0x30],rax
  4102c3:	b8 55 55 00 00       	mov    eax,0x5555
  4102c8:	c5 f8 92 d0          	kmovw  k2,eax
  4102cc:	b8 aa aa ff ff       	mov    eax,0xffffaaaa
  4102d1:	c5 f8 92 c8          	kmovw  k1,eax
  4102d5:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  4102dc:	00 00 00 00 
  4102e0:	8b 44 24 e4          	mov    eax,DWORD PTR [rsp-0x1c]
  4102e4:	85 c0                	test   eax,eax
  4102e6:	0f 8e 50 10 00 00    	jle    41133c <creuse_o8_v3+0x112c>
  4102ec:	48 8b 5c 24 b8       	mov    rbx,QWORD PTR [rsp-0x48]
  4102f1:	48 8b 44 24 f0       	mov    rax,QWORD PTR [rsp-0x10]
  4102f6:	48 8b 74 24 f8       	mov    rsi,QWORD PTR [rsp-0x8]
  4102fb:	48 89 d9             	mov    rcx,rbx
  4102fe:	48 89 da             	mov    rdx,rbx
  410301:	48 8b 3c 24          	mov    rdi,QWORD PTR [rsp]
  410305:	48 01 c1             	add    rcx,rax
  410308:	48 01 f2             	add    rdx,rsi
  41030b:	4c 8d 14 19          	lea    r10,[rcx+rbx*1]
  41030f:	4c 8d 0c 1a          	lea    r9,[rdx+rbx*1]
  410313:	48 01 fb             	add    rbx,rdi
  410316:	62 01 14 00 57 ed    	vxorps xmm29,xmm29,xmm29
  41031c:	49 89 d8             	mov    r8,rbx
  41031f:	4c 8b 64 24 c0       	mov    r12,QWORD PTR [rsp-0x40]
  410324:	48 8b 5c 24 d0       	mov    rbx,QWORD PTR [rsp-0x30]
  410329:	4c 8b 5c 24 c8       	mov    r11,QWORD PTR [rsp-0x38]
  41032e:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x28],ymm29
  410335:	28 00 00 00 
  410339:	62 01 7c 28 28 f5    	vmovaps ymm30,ymm29
  41033f:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x188],ymm29
  410346:	88 01 00 00 
  41034a:	62 01 7c 28 28 cd    	vmovaps ymm25,ymm29
  410350:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x168],ymm29
  410357:	68 01 00 00 
  41035b:	62 01 7c 28 28 dd    	vmovaps ymm27,ymm29
  410361:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x148],ymm29
  410368:	48 01 00 00 
  41036c:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x128],ymm29
  410373:	28 01 00 00 
  410377:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x108],ymm29
  41037e:	08 01 00 00 
  410382:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0xe8],ymm29
  410389:	e8 00 00 00 
  41038d:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0xc8],ymm29
  410394:	c8 00 00 00 
  410398:	62 01 7c 28 28 e5    	vmovaps ymm28,ymm29
  41039e:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0xa8],ymm29
  4103a5:	a8 00 00 00 
  4103a9:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x88],ymm29
  4103b0:	88 00 00 00 
  4103b4:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x68],ymm29
  4103bb:	68 00 00 00 
  4103bf:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x48],ymm29
  4103c6:	48 00 00 00 
  4103ca:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm29
  4103d1:	a8 01 00 00 
  4103d5:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm29
  4103dc:	c8 01 00 00 
  4103e0:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm29
  4103e7:	e8 01 00 00 
  4103eb:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x208],ymm29
  4103f2:	08 02 00 00 
  4103f6:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x228],ymm29
  4103fd:	28 02 00 00 
  410401:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x248],ymm29
  410408:	48 02 00 00 
  41040c:	62 61 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x268],ymm29
  410413:	68 02 00 00 
  410417:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  41041e:	00 00 
  410420:	62 d1 7c 48 10 0c 24 	vmovups zmm1,ZMMWORD PTR [r12]
  410427:	c4 62 7d 18 30       	vbroadcastss ymm14,DWORD PTR [rax]
  41042c:	62 e1 7c 28 28 a4 24 	vmovaps ymm20,YMMWORD PTR [rsp+0x268]
  410433:	68 02 00 00 
  410437:	62 b2 7d ca 8a cd    	vcompressps zmm21{k2}{z},zmm1
  41043d:	c4 c2 7d 18 20       	vbroadcastss ymm4,DWORD PTR [r8]
  410442:	62 42 7d 28 18 39    	vbroadcastss ymm31,DWORD PTR [r9]
  410448:	c4 62 7d 18 29       	vbroadcastss ymm13,DWORD PTR [rcx]
  41044d:	c4 42 7d 18 22       	vbroadcastss ymm12,DWORD PTR [r10]
  410452:	c4 62 7d 18 1e       	vbroadcastss ymm11,DWORD PTR [rsi]
  410457:	c4 62 7d 18 12       	vbroadcastss ymm10,DWORD PTR [rdx]
  41045c:	c4 62 7d 18 0f       	vbroadcastss ymm9,DWORD PTR [rdi]
  410461:	62 a2 0d 28 b8 e5    	vfmadd231ps ymm20,ymm14,ymm21
  410467:	62 e1 7c 28 28 9c 24 	vmovaps ymm19,YMMWORD PTR [rsp+0x228]
  41046e:	28 02 00 00 
  410472:	62 61 7c 28 28 84 24 	vmovaps ymm24,YMMWORD PTR [rsp+0x1e8]
  410479:	e8 01 00 00 
  41047d:	62 e1 7c 28 28 94 24 	vmovaps ymm18,YMMWORD PTR [rsp+0x1a8]
  410484:	a8 01 00 00 
  410488:	62 e1 7c 28 28 8c 24 	vmovaps ymm17,YMMWORD PTR [rsp+0x68]
  41048f:	68 00 00 00 
  410493:	62 e1 7c 28 28 84 24 	vmovaps ymm16,YMMWORD PTR [rsp+0xc8]
  41049a:	c8 00 00 00 
  41049e:	c5 7c 28 bc 24 08 01 	vmovaps ymm15,YMMWORD PTR [rsp+0x108]
  4104a5:	00 00 
  4104a7:	c5 fc 28 84 24 68 01 	vmovaps ymm0,YMMWORD PTR [rsp+0x168]
  4104ae:	00 00 
  4104b0:	c5 fc 29 a4 24 a8 02 	vmovaps YMMWORD PTR [rsp+0x2a8],ymm4
  4104b7:	00 00 
  4104b9:	c4 e2 7d 18 57 04    	vbroadcastss ymm2,DWORD PTR [rdi+0x4]
  4104bf:	62 f2 55 20 b8 c4    	vfmadd231ps ymm0,ymm21,ymm4
  4104c5:	62 a2 15 28 b8 dd    	vfmadd231ps ymm19,ymm13,ymm21
  4104cb:	62 22 1d 28 b8 c5    	vfmadd231ps ymm24,ymm12,ymm21
  4104d1:	62 a2 25 28 b8 d5    	vfmadd231ps ymm18,ymm11,ymm21
  4104d7:	62 a2 2d 28 b8 cd    	vfmadd231ps ymm17,ymm10,ymm21
  4104dd:	62 82 55 20 b8 c7    	vfmadd231ps ymm16,ymm21,ymm31
  4104e3:	62 32 35 28 b8 fd    	vfmadd231ps ymm15,ymm9,ymm21
  4104e9:	c4 62 7d 18 40 04    	vbroadcastss ymm8,DWORD PTR [rax+0x4]
  4104ef:	62 f2 7d c9 8a c9    	vcompressps zmm1{k1}{z},zmm1
  4104f5:	c4 e2 7d 18 79 04    	vbroadcastss ymm7,DWORD PTR [rcx+0x4]
  4104fb:	c4 c2 7d 18 72 04    	vbroadcastss ymm6,DWORD PTR [r10+0x4]
  410501:	c4 e2 7d 18 6e 04    	vbroadcastss ymm5,DWORD PTR [rsi+0x4]
  410507:	c4 e2 7d 18 62 04    	vbroadcastss ymm4,DWORD PTR [rdx+0x4]
  41050d:	c4 c2 7d 18 59 04    	vbroadcastss ymm3,DWORD PTR [r9+0x4]
  410513:	c5 fc 29 94 24 88 02 	vmovaps YMMWORD PTR [rsp+0x288],ymm2
  41051a:	00 00 
  41051c:	62 c2 7d 28 18 78 01 	vbroadcastss ymm23,DWORD PTR [r8+0x4]
  410523:	62 e2 3d 28 b8 e1    	vfmadd231ps ymm20,ymm8,ymm1
  410529:	62 e1 fd 28 6f 35 ad 	vmovdqa64 ymm22,YMMWORD PTR [rip+0x16ad]        # 411be0 <variants+0x4c0>
  410530:	16 00 00 
  410533:	62 e2 5d 28 b8 c9    	vfmadd231ps ymm17,ymm4,ymm1
  410539:	62 e2 45 28 b8 d9    	vfmadd231ps ymm19,ymm7,ymm1
  41053f:	62 62 4d 28 b8 c1    	vfmadd231ps ymm24,ymm6,ymm1
  410545:	62 e2 55 28 b8 d1    	vfmadd231ps ymm18,ymm5,ymm1
  41054b:	62 e2 65 28 b8 c1    	vfmadd231ps ymm16,ymm3,ymm1
  410551:	c4 62 75 b8 fa       	vfmadd231ps ymm15,ymm1,ymm2
  410556:	62 a2 4d 20 16 ed    	vpermps ymm21,ymm22,ymm21
  41055c:	62 b2 7d 28 98 cf    	vfmadd132ps ymm1,ymm0,ymm23
  410562:	c4 c2 7d 18 44 24 40 	vbroadcastss ymm0,DWORD PTR [r12+0x40]
  410569:	62 e2 7d 28 18 70 02 	vbroadcastss ymm22,DWORD PTR [rax+0x8]
  410570:	62 b1 7c 28 28 d5    	vmovaps ymm2,ymm21
  410576:	c4 e3 6d 0c c0 80    	vblendps ymm0,ymm2,ymm0,0x80
  41057c:	62 a2 7d 28 b8 e6    	vfmadd231ps ymm20,ymm0,ymm22
  410582:	62 b1 7c 28 28 d1    	vmovaps ymm2,ymm17
  410588:	48 83 c0 24          	add    rax,0x24
  41058c:	48 83 c1 24          	add    rcx,0x24
  410590:	49 83 c2 24          	add    r10,0x24
  410594:	62 e1 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x228],ymm20
  41059b:	28 02 00 00 
  41059f:	62 e2 7d 28 18 69 f9 	vbroadcastss ymm21,DWORD PTR [rcx-0x1c]
  4105a6:	48 83 c6 24          	add    rsi,0x24
  4105aa:	62 a2 7d 28 b8 dd    	vfmadd231ps ymm19,ymm0,ymm21
  4105b0:	48 83 c2 24          	add    rdx,0x24
  4105b4:	49 83 c1 24          	add    r9,0x24
  4105b8:	48 83 c7 24          	add    rdi,0x24
  4105bc:	49 83 c0 24          	add    r8,0x24
  4105c0:	62 e1 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm19
  4105c7:	e8 01 00 00 
  4105cb:	62 c2 7d 28 18 62 f9 	vbroadcastss ymm20,DWORD PTR [r10-0x1c]
  4105d2:	62 61 7c 28 28 94 24 	vmovaps ymm26,YMMWORD PTR [rsp+0x88]
  4105d9:	88 00 00 00 
  4105dd:	62 22 7d 28 b8 c4    	vfmadd231ps ymm24,ymm0,ymm20
  4105e3:	62 61 7c 28 29 84 24 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm24
  4105ea:	a8 01 00 00 
  4105ee:	62 e2 7d 28 18 5e f9 	vbroadcastss ymm19,DWORD PTR [rsi-0x1c]
  4105f5:	62 61 7c 28 28 84 24 	vmovaps ymm24,YMMWORD PTR [rsp+0x128]
  4105fc:	28 01 00 00 
  410600:	62 a2 7d 28 b8 d3    	vfmadd231ps ymm18,ymm0,ymm19
  410606:	62 e1 7c 28 29 94 24 	vmovaps YMMWORD PTR [rsp+0x168],ymm18
  41060d:	68 01 00 00 
  410611:	62 e2 7d 28 18 52 f9 	vbroadcastss ymm18,DWORD PTR [rdx-0x1c]
  410618:	62 b2 7d 28 b8 d2    	vfmadd231ps ymm2,ymm0,ymm18
  41061e:	c5 fc 29 94 24 08 01 	vmovaps YMMWORD PTR [rsp+0x108],ymm2
  410625:	00 00 
  410627:	62 c2 7d 28 18 49 f9 	vbroadcastss ymm17,DWORD PTR [r9-0x1c]
  41062e:	c5 fc 28 94 24 88 01 	vmovaps ymm2,YMMWORD PTR [rsp+0x188]
  410635:	00 00 
  410637:	62 a2 7d 28 b8 c1    	vfmadd231ps ymm16,ymm0,ymm17
  41063d:	62 e1 7c 28 29 84 24 	vmovaps YMMWORD PTR [rsp+0xc8],ymm16
  410644:	c8 00 00 00 
  410648:	62 e2 7d 28 18 47 f9 	vbroadcastss ymm16,DWORD PTR [rdi-0x1c]
  41064f:	62 32 7d 28 b8 f8    	vfmadd231ps ymm15,ymm0,ymm16
  410655:	c5 7c 29 7c 24 68    	vmovaps YMMWORD PTR [rsp+0x68],ymm15
  41065b:	c4 42 7d 18 78 e4    	vbroadcastss ymm15,DWORD PTR [r8-0x1c]
  410661:	62 61 7c 28 29 bc 24 	vmovaps YMMWORD PTR [rsp+0x268],ymm31
  410668:	68 02 00 00 
  41066c:	c4 c2 75 98 c7       	vfmadd132ps ymm0,ymm1,ymm15
  410671:	62 d1 7c 48 10 4c 24 	vmovups zmm1,ZMMWORD PTR [r12+0x40]
  410678:	01 
  410679:	c5 fc 29 44 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm0
  41067f:	62 f2 7d ca 8a c8    	vcompressps zmm0{k2}{z},zmm1
  410685:	c4 e2 7d b8 94 24 a8 	vfmadd231ps ymm2,ymm0,YMMWORD PTR [rsp+0x2a8]
  41068c:	02 00 00 
  41068f:	62 62 0d 28 b8 f0    	vfmadd231ps ymm30,ymm14,ymm0
  410695:	62 62 15 28 b8 e8    	vfmadd231ps ymm29,ymm13,ymm0
  41069b:	62 62 1d 28 b8 e0    	vfmadd231ps ymm28,ymm12,ymm0
  4106a1:	62 62 25 28 b8 d8    	vfmadd231ps ymm27,ymm11,ymm0
  4106a7:	62 62 2d 28 b8 d0    	vfmadd231ps ymm26,ymm10,ymm0
  4106ad:	62 02 7d 28 b8 cf    	vfmadd231ps ymm25,ymm0,ymm31
  4106b3:	62 62 35 28 b8 c0    	vfmadd231ps ymm24,ymm9,ymm0
  4106b9:	62 f2 7d c9 8a c9    	vcompressps zmm1{k1}{z},zmm1
  4106bf:	62 62 3d 28 b8 f1    	vfmadd231ps ymm30,ymm8,ymm1
  4106c5:	62 62 45 28 b8 e9    	vfmadd231ps ymm29,ymm7,ymm1
  4106cb:	62 62 4d 28 b8 e1    	vfmadd231ps ymm28,ymm6,ymm1
  4106d1:	62 62 55 28 b8 d9    	vfmadd231ps ymm27,ymm5,ymm1
  4106d7:	62 62 5d 28 b8 d1    	vfmadd231ps ymm26,ymm4,ymm1
  4106dd:	62 62 65 28 b8 c9    	vfmadd231ps ymm25,ymm3,ymm1
  4106e3:	62 62 75 28 b8 84 24 	vfmadd231ps ymm24,ymm1,YMMWORD PTR [rsp+0x288]
  4106ea:	88 02 00 00 
  4106ee:	62 b2 6d 28 98 cf    	vfmadd132ps ymm1,ymm2,ymm23
  4106f4:	62 42 7d 28 18 7c 24 	vbroadcastss ymm31,DWORD PTR [r12+0x80]
  4106fb:	20 
  4106fc:	62 f1 fd 28 6f 15 da 	vmovdqa64 ymm2,YMMWORD PTR [rip+0x14da]        # 411be0 <variants+0x4c0>
  410703:	14 00 00 
  410706:	c4 e2 6d 16 c0       	vpermps ymm0,ymm2,ymm0
  41070b:	62 91 7c 28 28 d7    	vmovaps ymm2,ymm31
  410711:	c4 e3 7d 0c c2 80    	vblendps ymm0,ymm0,ymm2,0x80
  410717:	62 22 7d 28 b8 f6    	vfmadd231ps ymm30,ymm0,ymm22
  41071d:	62 22 7d 28 b8 ed    	vfmadd231ps ymm29,ymm0,ymm21
  410723:	62 22 7d 28 b8 e4    	vfmadd231ps ymm28,ymm0,ymm20
  410729:	62 22 7d 28 b8 db    	vfmadd231ps ymm27,ymm0,ymm19
  41072f:	62 22 7d 28 b8 d2    	vfmadd231ps ymm26,ymm0,ymm18
  410735:	62 22 7d 28 b8 c9    	vfmadd231ps ymm25,ymm0,ymm17
  41073b:	62 22 7d 28 b8 c0    	vfmadd231ps ymm24,ymm0,ymm16
  410741:	c4 c2 75 98 c7       	vfmadd132ps ymm0,ymm1,ymm15
  410746:	62 d1 7c 48 10 4c 24 	vmovups zmm1,ZMMWORD PTR [r12+0x80]
  41074d:	02 
  41074e:	c5 fc 28 94 24 68 02 	vmovaps ymm2,YMMWORD PTR [rsp+0x268]
  410755:	00 00 
  410757:	62 61 7c 28 28 bc 24 	vmovaps ymm31,YMMWORD PTR [rsp+0x2a8]
  41075e:	a8 02 00 00 
  410762:	c5 fc 29 84 24 88 01 	vmovaps YMMWORD PTR [rsp+0x188],ymm0
  410769:	00 00 
  41076b:	62 f2 7d ca 8a c8    	vcompressps zmm0{k2}{z},zmm1
  410771:	c4 e2 7d a8 94 24 e8 	vfmadd213ps ymm2,ymm0,YMMWORD PTR [rsp+0xe8]
  410778:	00 00 00 
  41077b:	c4 62 7d a8 b4 24 48 	vfmadd213ps ymm14,ymm0,YMMWORD PTR [rsp+0x248]
  410782:	02 00 00 
  410785:	c4 62 7d a8 ac 24 08 	vfmadd213ps ymm13,ymm0,YMMWORD PTR [rsp+0x208]
  41078c:	02 00 00 
  41078f:	c4 62 7d a8 a4 24 c8 	vfmadd213ps ymm12,ymm0,YMMWORD PTR [rsp+0x1c8]
  410796:	01 00 00 
  410799:	c4 62 7d a8 5c 24 48 	vfmadd213ps ymm11,ymm0,YMMWORD PTR [rsp+0x48]
  4107a0:	c4 62 7d a8 94 24 a8 	vfmadd213ps ymm10,ymm0,YMMWORD PTR [rsp+0xa8]
  4107a7:	00 00 00 
  4107aa:	c4 62 7d a8 8c 24 48 	vfmadd213ps ymm9,ymm0,YMMWORD PTR [rsp+0x148]
  4107b1:	01 00 00 
  4107b4:	62 62 7d 28 a8 bc 24 	vfmadd213ps ymm31,ymm0,YMMWORD PTR [rsp+0x28]
  4107bb:	28 00 00 00 
  4107bf:	62 f2 7d c9 8a c9    	vcompressps zmm1{k1}{z},zmm1
  4107c5:	c4 e2 6d 98 d9       	vfmadd132ps ymm3,ymm2,ymm1
  4107ca:	c4 62 3d b8 f1       	vfmadd231ps ymm14,ymm8,ymm1
  4107cf:	c4 62 75 b8 8c 24 88 	vfmadd231ps ymm9,ymm1,YMMWORD PTR [rsp+0x288]
  4107d6:	02 00 00 
  4107d9:	c4 62 45 b8 e9       	vfmadd231ps ymm13,ymm7,ymm1
  4107de:	c4 62 4d b8 e1       	vfmadd231ps ymm12,ymm6,ymm1
  4107e3:	c4 62 55 b8 d9       	vfmadd231ps ymm11,ymm5,ymm1
  4107e8:	c4 62 5d b8 d1       	vfmadd231ps ymm10,ymm4,ymm1
  4107ed:	62 e2 05 20 98 f9    	vfmadd132ps ymm23,ymm31,ymm1
  4107f3:	62 f1 fd 28 6f 3d e3 	vmovdqa64 ymm7,YMMWORD PTR [rip+0x13e3]        # 411be0 <variants+0x4c0>
  4107fa:	13 00 00 
  4107fd:	c4 c2 7d 18 8c 24 c0 	vbroadcastss ymm1,DWORD PTR [r12+0xc0]
  410804:	00 00 00 
  410807:	c4 e2 45 16 c0       	vpermps ymm0,ymm7,ymm0
  41080c:	c4 e3 7d 0c c1 80    	vblendps ymm0,ymm0,ymm1,0x80
  410812:	62 b1 7c 28 28 f1    	vmovaps ymm6,ymm17
  410818:	c4 e2 65 98 f0       	vfmadd132ps ymm6,ymm3,ymm0
  41081d:	62 b1 7c 28 28 fc    	vmovaps ymm7,ymm20
  410823:	62 b1 7c 28 28 e3    	vmovaps ymm4,ymm19
  410829:	62 b1 7c 28 28 ea    	vmovaps ymm5,ymm18
  41082f:	62 b1 7c 28 28 d8    	vmovaps ymm3,ymm16
  410835:	62 61 7c 28 28 f8    	vmovaps ymm31,ymm0
  41083b:	62 e2 0d 28 98 f0    	vfmadd132ps ymm22,ymm14,ymm0
  410841:	62 e2 15 28 98 e8    	vfmadd132ps ymm21,ymm13,ymm0
  410847:	c4 e2 1d 98 f8       	vfmadd132ps ymm7,ymm12,ymm0
  41084c:	c4 e2 25 98 e0       	vfmadd132ps ymm4,ymm11,ymm0
  410851:	c4 e2 2d 98 e8       	vfmadd132ps ymm5,ymm10,ymm0
  410856:	c4 e2 35 98 d8       	vfmadd132ps ymm3,ymm9,ymm0
  41085b:	62 42 45 20 98 ff    	vfmadd132ps ymm31,ymm23,ymm15
  410861:	c5 fc 29 b4 24 e8 00 	vmovaps YMMWORD PTR [rsp+0xe8],ymm6
  410868:	00 00 
  41086a:	c5 fc 29 a4 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm4
  410871:	00 00 
  410873:	62 e1 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0x248],ymm22
  41087a:	48 02 00 00 
  41087e:	c5 fc 29 9c 24 a8 00 	vmovaps YMMWORD PTR [rsp+0xa8],ymm3
  410885:	00 00 
  410887:	62 61 7c 28 29 bc 24 	vmovaps YMMWORD PTR [rsp+0x88],ymm31
  41088e:	88 00 00 00 
  410892:	62 e1 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x208],ymm21
  410899:	08 02 00 00 
  41089d:	c5 fc 29 bc 24 c8 01 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm7
  4108a4:	00 00 
  4108a6:	c5 fc 29 ac 24 28 01 	vmovaps YMMWORD PTR [rsp+0x128],ymm5
  4108ad:	00 00 
  4108af:	c4 c2 7d 18 69 e8    	vbroadcastss ymm5,DWORD PTR [r9-0x18]
  4108b5:	62 d1 7c 48 10 0b    	vmovups zmm1,ZMMWORD PTR [r11]
  4108bb:	62 e2 7d 28 18 70 fa 	vbroadcastss ymm22,DWORD PTR [rax-0x18]
  4108c2:	62 e1 7c 28 28 8c 24 	vmovaps ymm17,YMMWORD PTR [rsp+0x228]
  4108c9:	28 02 00 00 
  4108cd:	62 f2 7d ca 8a c8    	vcompressps zmm0{k2}{z},zmm1
  4108d3:	62 e2 7d 28 18 69 fa 	vbroadcastss ymm21,DWORD PTR [rcx-0x18]
  4108da:	62 c2 7d 28 18 62 fa 	vbroadcastss ymm20,DWORD PTR [r10-0x18]
  4108e1:	62 e2 7d 28 18 5e fa 	vbroadcastss ymm19,DWORD PTR [rsi-0x18]
  4108e8:	62 e2 7d 28 18 52 fa 	vbroadcastss ymm18,DWORD PTR [rdx-0x18]
  4108ef:	c5 fc 29 ac 24 a8 02 	vmovaps YMMWORD PTR [rsp+0x2a8],ymm5
  4108f6:	00 00 
  4108f8:	62 e2 7d 28 18 47 fa 	vbroadcastss ymm16,DWORD PTR [rdi-0x18]
  4108ff:	c4 42 7d 18 78 e8    	vbroadcastss ymm15,DWORD PTR [r8-0x18]
  410905:	62 e2 4d 20 b8 c8    	vfmadd231ps ymm17,ymm22,ymm0
  41090b:	c5 7c 28 b4 24 e8 01 	vmovaps ymm14,YMMWORD PTR [rsp+0x1e8]
  410912:	00 00 
  410914:	c5 7c 28 ac 24 a8 01 	vmovaps ymm13,YMMWORD PTR [rsp+0x1a8]
  41091b:	00 00 
  41091d:	c5 7c 28 a4 24 68 01 	vmovaps ymm12,YMMWORD PTR [rsp+0x168]
  410924:	00 00 
  410926:	c5 7c 28 9c 24 08 01 	vmovaps ymm11,YMMWORD PTR [rsp+0x108]
  41092d:	00 00 
  41092f:	c5 7c 28 94 24 c8 00 	vmovaps ymm10,YMMWORD PTR [rsp+0xc8]
  410936:	00 00 
  410938:	c5 7c 28 4c 24 68    	vmovaps ymm9,YMMWORD PTR [rsp+0x68]
  41093e:	62 e1 7c 28 28 bc 24 	vmovaps ymm23,YMMWORD PTR [rsp+0x8]
  410945:	08 00 00 00 
  410949:	62 72 55 20 b8 f0    	vfmadd231ps ymm14,ymm21,ymm0
  41094f:	62 c2 7d 28 b8 ff    	vfmadd231ps ymm23,ymm0,ymm15
  410955:	62 72 5d 20 b8 e8    	vfmadd231ps ymm13,ymm20,ymm0
  41095b:	62 72 65 20 b8 e0    	vfmadd231ps ymm12,ymm19,ymm0
  410961:	62 72 6d 20 b8 d8    	vfmadd231ps ymm11,ymm18,ymm0
  410967:	c4 62 7d b8 d5       	vfmadd231ps ymm10,ymm0,ymm5
  41096c:	62 72 7d 20 b8 c8    	vfmadd231ps ymm9,ymm16,ymm0
  410972:	c5 7c 29 bc 24 88 02 	vmovaps YMMWORD PTR [rsp+0x288],ymm15
  410979:	00 00 
  41097b:	c4 62 7d 18 40 ec    	vbroadcastss ymm8,DWORD PTR [rax-0x14]
  410981:	62 f2 7d c9 8a c9    	vcompressps zmm1{k1}{z},zmm1
  410987:	c4 e2 7d 18 79 ec    	vbroadcastss ymm7,DWORD PTR [rcx-0x14]
  41098d:	c4 42 7d 18 78 ec    	vbroadcastss ymm15,DWORD PTR [r8-0x14]
  410993:	c4 c2 7d 18 72 ec    	vbroadcastss ymm6,DWORD PTR [r10-0x14]
  410999:	c4 e2 7d 18 6e ec    	vbroadcastss ymm5,DWORD PTR [rsi-0x14]
  41099f:	c4 e2 7d 18 62 ec    	vbroadcastss ymm4,DWORD PTR [rdx-0x14]
  4109a5:	c4 e2 7d 18 57 ec    	vbroadcastss ymm2,DWORD PTR [rdi-0x14]
  4109ab:	c4 c2 7d 18 59 ec    	vbroadcastss ymm3,DWORD PTR [r9-0x14]
  4109b1:	62 e2 3d 28 b8 c9    	vfmadd231ps ymm17,ymm8,ymm1
  4109b7:	c5 7c 29 bc 24 68 02 	vmovaps YMMWORD PTR [rsp+0x268],ymm15
  4109be:	00 00 
  4109c0:	c4 62 45 b8 f1       	vfmadd231ps ymm14,ymm7,ymm1
  4109c5:	c4 62 4d b8 e9       	vfmadd231ps ymm13,ymm6,ymm1
  4109ca:	c4 62 55 b8 e1       	vfmadd231ps ymm12,ymm5,ymm1
  4109cf:	c4 62 5d b8 d9       	vfmadd231ps ymm11,ymm4,ymm1
  4109d4:	c4 62 65 b8 d1       	vfmadd231ps ymm10,ymm3,ymm1
  4109d9:	c4 62 6d b8 c9       	vfmadd231ps ymm9,ymm2,ymm1
  4109de:	62 61 fd 28 6f 3d f8 	vmovdqa64 ymm31,YMMWORD PTR [rip+0x11f8]        # 411be0 <variants+0x4c0>
  4109e5:	11 00 00 
  4109e8:	62 d2 45 20 98 cf    	vfmadd132ps ymm1,ymm23,ymm15
  4109ee:	62 c2 7d 28 18 7b 10 	vbroadcastss ymm23,DWORD PTR [r11+0x40]
  4109f5:	62 f2 05 20 16 c0    	vpermps ymm0,ymm31,ymm0
  4109fb:	62 31 7c 28 28 ff    	vmovaps ymm15,ymm23
  410a01:	62 62 7d 28 18 78 fc 	vbroadcastss ymm31,DWORD PTR [rax-0x10]
  410a08:	c4 c3 7d 0c c7 80    	vblendps ymm0,ymm0,ymm15,0x80
  410a0e:	62 a1 7c 28 28 f9    	vmovaps ymm23,ymm17
  410a14:	62 82 7d 28 b8 ff    	vfmadd231ps ymm23,ymm0,ymm31
  410a1a:	62 e1 7c 28 28 8c 24 	vmovaps ymm17,YMMWORD PTR [rsp+0x188]
  410a21:	88 01 00 00 
  410a25:	4d 01 f4             	add    r12,r14
  410a28:	62 e1 7c 28 29 bc 24 	vmovaps YMMWORD PTR [rsp+0x228],ymm23
  410a2f:	28 02 00 00 
  410a33:	62 e2 7d 28 18 79 fc 	vbroadcastss ymm23,DWORD PTR [rcx-0x10]
  410a3a:	62 32 7d 28 b8 f7    	vfmadd231ps ymm14,ymm0,ymm23
  410a40:	c5 7c 29 b4 24 e8 01 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm14
  410a47:	00 00 
  410a49:	c4 42 7d 18 72 f0    	vbroadcastss ymm14,DWORD PTR [r10-0x10]
  410a4f:	c4 42 7d b8 ee       	vfmadd231ps ymm13,ymm0,ymm14
  410a54:	c5 7c 29 ac 24 a8 01 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm13
  410a5b:	00 00 
  410a5d:	c4 62 7d 18 6e f0    	vbroadcastss ymm13,DWORD PTR [rsi-0x10]
  410a63:	c4 42 7d b8 e5       	vfmadd231ps ymm12,ymm0,ymm13
  410a68:	c5 7c 29 a4 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm12
  410a6f:	00 00 
  410a71:	c4 62 7d 18 62 f0    	vbroadcastss ymm12,DWORD PTR [rdx-0x10]
  410a77:	c4 42 7d b8 dc       	vfmadd231ps ymm11,ymm0,ymm12
  410a7c:	c5 7c 29 9c 24 08 01 	vmovaps YMMWORD PTR [rsp+0x108],ymm11
  410a83:	00 00 
  410a85:	c4 42 7d 18 59 f0    	vbroadcastss ymm11,DWORD PTR [r9-0x10]
  410a8b:	c4 42 7d b8 d3       	vfmadd231ps ymm10,ymm0,ymm11
  410a90:	c5 7c 29 94 24 c8 00 	vmovaps YMMWORD PTR [rsp+0xc8],ymm10
  410a97:	00 00 
  410a99:	c4 62 7d 18 57 f0    	vbroadcastss ymm10,DWORD PTR [rdi-0x10]
  410a9f:	c4 42 7d b8 ca       	vfmadd231ps ymm9,ymm0,ymm10
  410aa4:	c5 7c 29 4c 24 68    	vmovaps YMMWORD PTR [rsp+0x68],ymm9
  410aaa:	c4 42 7d 18 48 f0    	vbroadcastss ymm9,DWORD PTR [r8-0x10]
  410ab0:	c4 c2 75 98 c1       	vfmadd132ps ymm0,ymm1,ymm9
  410ab5:	62 d1 7c 48 10 4b 01 	vmovups zmm1,ZMMWORD PTR [r11+0x40]
  410abc:	c5 fc 29 44 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm0
  410ac2:	62 f2 7d ca 8a c8    	vcompressps zmm0{k2}{z},zmm1
  410ac8:	62 e2 7d 28 b8 8c 24 	vfmadd231ps ymm17,ymm0,YMMWORD PTR [rsp+0x288]
  410acf:	88 02 00 00 
  410ad3:	62 62 4d 20 b8 f0    	vfmadd231ps ymm30,ymm22,ymm0
  410ad9:	62 62 55 20 b8 e8    	vfmadd231ps ymm29,ymm21,ymm0
  410adf:	62 62 5d 20 b8 e0    	vfmadd231ps ymm28,ymm20,ymm0
  410ae5:	62 62 65 20 b8 d8    	vfmadd231ps ymm27,ymm19,ymm0
  410aeb:	62 62 6d 20 b8 d0    	vfmadd231ps ymm26,ymm18,ymm0
  410af1:	62 62 7d 28 b8 8c 24 	vfmadd231ps ymm25,ymm0,YMMWORD PTR [rsp+0x2a8]
  410af8:	a8 02 00 00 
  410afc:	62 62 7d 20 b8 c0    	vfmadd231ps ymm24,ymm16,ymm0
  410b02:	62 f2 7d c9 8a c9    	vcompressps zmm1{k1}{z},zmm1
  410b08:	62 62 3d 28 b8 f1    	vfmadd231ps ymm30,ymm8,ymm1
  410b0e:	62 62 45 28 b8 e9    	vfmadd231ps ymm29,ymm7,ymm1
  410b14:	62 62 4d 28 b8 e1    	vfmadd231ps ymm28,ymm6,ymm1
  410b1a:	62 62 55 28 b8 d9    	vfmadd231ps ymm27,ymm5,ymm1
  410b20:	62 62 5d 28 b8 d1    	vfmadd231ps ymm26,ymm4,ymm1
  410b26:	62 62 65 28 b8 c9    	vfmadd231ps ymm25,ymm3,ymm1
  410b2c:	62 62 6d 28 b8 c1    	vfmadd231ps ymm24,ymm2,ymm1
  410b32:	62 f2 75 20 98 8c 24 	vfmadd132ps ymm1,ymm17,YMMWORD PTR [rsp+0x268]
  410b39:	68 02 00 00 
  410b3d:	62 c2 7d 28 18 4b 20 	vbroadcastss ymm17,DWORD PTR [r11+0x80]
  410b44:	62 71 fd 28 6f 3d 92 	vmovdqa64 ymm15,YMMWORD PTR [rip+0x1092]        # 411be0 <variants+0x4c0>
  410b4b:	10 00 00 
  410b4e:	c4 e2 05 16 c0       	vpermps ymm0,ymm15,ymm0
  410b53:	62 31 7c 28 28 f9    	vmovaps ymm15,ymm17
  410b59:	c4 c3 7d 0c c7 80    	vblendps ymm0,ymm0,ymm15,0x80
  410b5f:	62 02 7d 28 b8 f7    	vfmadd231ps ymm30,ymm0,ymm31
  410b65:	62 22 7d 28 b8 ef    	vfmadd231ps ymm29,ymm0,ymm23
  410b6b:	62 42 7d 28 b8 e6    	vfmadd231ps ymm28,ymm0,ymm14
  410b71:	62 42 7d 28 b8 dd    	vfmadd231ps ymm27,ymm0,ymm13
  410b77:	62 42 7d 28 b8 d4    	vfmadd231ps ymm26,ymm0,ymm12
  410b7d:	62 42 7d 28 b8 cb    	vfmadd231ps ymm25,ymm0,ymm11
  410b83:	62 42 7d 28 b8 c2    	vfmadd231ps ymm24,ymm0,ymm10
  410b89:	c4 c2 75 98 c1       	vfmadd132ps ymm0,ymm1,ymm9
  410b8e:	62 d1 7c 48 10 4b 02 	vmovups zmm1,ZMMWORD PTR [r11+0x80]
  410b95:	62 e1 7c 28 28 8c 24 	vmovaps ymm17,YMMWORD PTR [rsp+0x2a8]
  410b9c:	a8 02 00 00 
  410ba0:	c5 7c 28 bc 24 88 02 	vmovaps ymm15,YMMWORD PTR [rsp+0x288]
  410ba7:	00 00 
  410ba9:	c5 fc 29 84 24 88 01 	vmovaps YMMWORD PTR [rsp+0x188],ymm0
  410bb0:	00 00 
  410bb2:	62 f2 7d ca 8a c8    	vcompressps zmm0{k2}{z},zmm1
  410bb8:	62 e2 7d 28 a8 8c 24 	vfmadd213ps ymm17,ymm0,YMMWORD PTR [rsp+0xe8]
  410bbf:	e8 00 00 00 
  410bc3:	62 e2 7d 28 a8 b4 24 	vfmadd213ps ymm22,ymm0,YMMWORD PTR [rsp+0x248]
  410bca:	48 02 00 00 
  410bce:	62 e2 7d 28 a8 ac 24 	vfmadd213ps ymm21,ymm0,YMMWORD PTR [rsp+0x208]
  410bd5:	08 02 00 00 
  410bd9:	62 e2 7d 28 a8 a4 24 	vfmadd213ps ymm20,ymm0,YMMWORD PTR [rsp+0x1c8]
  410be0:	c8 01 00 00 
  410be4:	62 e2 7d 28 a8 9c 24 	vfmadd213ps ymm19,ymm0,YMMWORD PTR [rsp+0x148]
  410beb:	48 01 00 00 
  410bef:	62 e2 7d 28 a8 84 24 	vfmadd213ps ymm16,ymm0,YMMWORD PTR [rsp+0xa8]
  410bf6:	a8 00 00 00 
  410bfa:	62 e2 7d 28 a8 94 24 	vfmadd213ps ymm18,ymm0,YMMWORD PTR [rsp+0x128]
  410c01:	28 01 00 00 
  410c05:	c4 62 7d a8 bc 24 88 	vfmadd213ps ymm15,ymm0,YMMWORD PTR [rsp+0x88]
  410c0c:	00 00 00 
  410c0f:	62 f2 7d c9 8a c9    	vcompressps zmm1{k1}{z},zmm1
  410c15:	62 e2 3d 28 b8 f1    	vfmadd231ps ymm22,ymm8,ymm1
  410c1b:	62 f2 75 20 98 d9    	vfmadd132ps ymm3,ymm17,ymm1
  410c21:	62 e2 45 28 b8 e9    	vfmadd231ps ymm21,ymm7,ymm1
  410c27:	62 e2 4d 28 b8 e1    	vfmadd231ps ymm20,ymm6,ymm1
  410c2d:	62 e2 55 28 b8 d9    	vfmadd231ps ymm19,ymm5,ymm1
  410c33:	62 e2 5d 28 b8 d1    	vfmadd231ps ymm18,ymm4,ymm1
  410c39:	62 e2 6d 28 b8 c1    	vfmadd231ps ymm16,ymm2,ymm1
  410c3f:	c4 62 75 b8 bc 24 68 	vfmadd231ps ymm15,ymm1,YMMWORD PTR [rsp+0x268]
  410c46:	02 00 00 
  410c49:	62 f1 fd 28 6f 3d 8d 	vmovdqa64 ymm7,YMMWORD PTR [rip+0xf8d]        # 411be0 <variants+0x4c0>
  410c50:	0f 00 00 
  410c53:	c4 c2 7d 18 8b c0 00 	vbroadcastss ymm1,DWORD PTR [r11+0xc0]
  410c5a:	00 00 
  410c5c:	c4 e2 45 16 c0       	vpermps ymm0,ymm7,ymm0
  410c61:	c4 e3 7d 0c c1 80    	vblendps ymm0,ymm0,ymm1,0x80
  410c67:	62 91 7c 28 28 ff    	vmovaps ymm7,ymm31
  410c6d:	c5 7c 29 d9          	vmovaps ymm1,ymm11
  410c71:	62 f2 4d 20 98 f8    	vfmadd132ps ymm7,ymm22,ymm0
  410c77:	c4 e2 65 98 c8       	vfmadd132ps ymm1,ymm3,ymm0
  410c7c:	62 b1 7c 28 28 e7    	vmovaps ymm4,ymm23
  410c82:	c5 7c 29 f5          	vmovaps ymm5,ymm14
  410c86:	c5 7c 29 ee          	vmovaps ymm6,ymm13
  410c8a:	62 c1 7c 28 28 f4    	vmovaps ymm22,ymm12
  410c90:	c5 7c 29 d3          	vmovaps ymm3,ymm10
  410c94:	c5 7c 28 c0          	vmovaps ymm8,ymm0
  410c98:	62 f2 55 20 98 e0    	vfmadd132ps ymm4,ymm21,ymm0
  410c9e:	62 f2 5d 20 98 e8    	vfmadd132ps ymm5,ymm20,ymm0
  410ca4:	62 f2 65 20 98 f0    	vfmadd132ps ymm6,ymm19,ymm0
  410caa:	62 e2 6d 20 98 f0    	vfmadd132ps ymm22,ymm18,ymm0
  410cb0:	62 f2 7d 20 98 d8    	vfmadd132ps ymm3,ymm16,ymm0
  410cb6:	c4 42 05 98 c1       	vfmadd132ps ymm8,ymm15,ymm9
  410cbb:	c5 fc 29 bc 24 48 02 	vmovaps YMMWORD PTR [rsp+0x248],ymm7
  410cc2:	00 00 
  410cc4:	c5 fc 29 a4 24 08 02 	vmovaps YMMWORD PTR [rsp+0x208],ymm4
  410ccb:	00 00 
  410ccd:	c5 fc 29 ac 24 c8 01 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm5
  410cd4:	00 00 
  410cd6:	c5 fc 29 b4 24 48 01 	vmovaps YMMWORD PTR [rsp+0x148],ymm6
  410cdd:	00 00 
  410cdf:	62 e1 7c 28 29 b4 24 	vmovaps YMMWORD PTR [rsp+0xe8],ymm22
  410ce6:	e8 00 00 00 
  410cea:	c5 fc 29 8c 24 a8 00 	vmovaps YMMWORD PTR [rsp+0xa8],ymm1
  410cf1:	00 00 
  410cf3:	c5 fc 29 5c 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm3
  410cf9:	c5 7c 29 44 24 08    	vmovaps YMMWORD PTR [rsp+0x8],ymm8
  410cff:	62 f1 7c 48 10 0b    	vmovups zmm1,ZMMWORD PTR [rbx]
  410d05:	c4 62 7d 18 48 f4    	vbroadcastss ymm9,DWORD PTR [rax-0xc]
  410d0b:	62 e2 7d 28 18 79 fd 	vbroadcastss ymm23,DWORD PTR [rcx-0xc]
  410d12:	c4 42 7d 18 72 f4    	vbroadcastss ymm14,DWORD PTR [r10-0xc]
  410d18:	c4 62 7d 18 6e f4    	vbroadcastss ymm13,DWORD PTR [rsi-0xc]
  410d1e:	62 e1 7c 28 28 a4 24 	vmovaps ymm20,YMMWORD PTR [rsp+0x228]
  410d25:	28 02 00 00 
  410d29:	62 e1 7c 28 28 9c 24 	vmovaps ymm19,YMMWORD PTR [rsp+0x1e8]
  410d30:	e8 01 00 00 
  410d34:	c5 7c 28 9c 24 a8 01 	vmovaps ymm11,YMMWORD PTR [rsp+0x1a8]
  410d3b:	00 00 
  410d3d:	62 e1 7c 28 28 94 24 	vmovaps ymm18,YMMWORD PTR [rsp+0x168]
  410d44:	68 01 00 00 
  410d48:	c4 c2 7d 18 70 f4    	vbroadcastss ymm6,DWORD PTR [r8-0xc]
  410d4e:	62 42 7d 28 18 79 fd 	vbroadcastss ymm31,DWORD PTR [r9-0xc]
  410d55:	c4 62 7d 18 62 f4    	vbroadcastss ymm12,DWORD PTR [rdx-0xc]
  410d5b:	c4 62 7d 18 57 f4    	vbroadcastss ymm10,DWORD PTR [rdi-0xc]
  410d61:	62 f2 7d ca 8a c8    	vcompressps zmm0{k2}{z},zmm1
  410d67:	c5 7c 28 7c 24 68    	vmovaps ymm15,YMMWORD PTR [rsp+0x68]
  410d6d:	62 e1 7c 28 28 8c 24 	vmovaps ymm17,YMMWORD PTR [rsp+0x108]
  410d74:	08 01 00 00 
  410d78:	62 e1 7c 28 28 84 24 	vmovaps ymm16,YMMWORD PTR [rsp+0xc8]
  410d7f:	c8 00 00 00 
  410d83:	62 e1 7c 28 28 ac 24 	vmovaps ymm21,YMMWORD PTR [rsp+0x48]
  410d8a:	48 00 00 00 
  410d8e:	c5 fc 29 b4 24 a8 02 	vmovaps YMMWORD PTR [rsp+0x2a8],ymm6
  410d95:	00 00 
  410d97:	62 e2 35 28 b8 e0    	vfmadd231ps ymm20,ymm9,ymm0
  410d9d:	c4 e2 7d 18 57 f8    	vbroadcastss ymm2,DWORD PTR [rdi-0x8]
  410da3:	62 e2 7d 28 b8 ee    	vfmadd231ps ymm21,ymm0,ymm6
  410da9:	62 e2 45 20 b8 d8    	vfmadd231ps ymm19,ymm23,ymm0
  410daf:	c4 62 0d b8 d8       	vfmadd231ps ymm11,ymm14,ymm0
  410db4:	62 e2 15 28 b8 d0    	vfmadd231ps ymm18,ymm13,ymm0
  410dba:	62 e2 1d 28 b8 c8    	vfmadd231ps ymm17,ymm12,ymm0
  410dc0:	62 82 7d 28 b8 c7    	vfmadd231ps ymm16,ymm0,ymm31
  410dc6:	c4 62 2d b8 f8       	vfmadd231ps ymm15,ymm10,ymm0
  410dcb:	c4 e2 7d 18 79 f8    	vbroadcastss ymm7,DWORD PTR [rcx-0x8]
  410dd1:	c4 62 7d 18 40 f8    	vbroadcastss ymm8,DWORD PTR [rax-0x8]
  410dd7:	c4 c2 7d 18 72 f8    	vbroadcastss ymm6,DWORD PTR [r10-0x8]
  410ddd:	c4 e2 7d 18 6e f8    	vbroadcastss ymm5,DWORD PTR [rsi-0x8]
  410de3:	c4 e2 7d 18 62 f8    	vbroadcastss ymm4,DWORD PTR [rdx-0x8]
  410de9:	c4 c2 7d 18 59 f8    	vbroadcastss ymm3,DWORD PTR [r9-0x8]
  410def:	c5 fc 29 94 24 88 02 	vmovaps YMMWORD PTR [rsp+0x288],ymm2
  410df6:	00 00 
  410df8:	62 c2 7d 28 18 70 fe 	vbroadcastss ymm22,DWORD PTR [r8-0x8]
  410dff:	62 f2 7d c9 8a c9    	vcompressps zmm1{k1}{z},zmm1
  410e05:	62 e2 3d 28 b8 e1    	vfmadd231ps ymm20,ymm8,ymm1
  410e0b:	62 e2 45 28 b8 d9    	vfmadd231ps ymm19,ymm7,ymm1
  410e11:	62 e2 65 28 b8 c1    	vfmadd231ps ymm16,ymm3,ymm1
  410e17:	c4 62 75 b8 fa       	vfmadd231ps ymm15,ymm1,ymm2
  410e1c:	c4 62 4d b8 d9       	vfmadd231ps ymm11,ymm6,ymm1
  410e21:	62 f1 fd 28 6f 15 b5 	vmovdqa64 ymm2,YMMWORD PTR [rip+0xdb5]        # 411be0 <variants+0x4c0>
  410e28:	0d 00 00 
  410e2b:	62 e2 55 28 b8 d1    	vfmadd231ps ymm18,ymm5,ymm1
  410e31:	62 e2 5d 28 b8 c9    	vfmadd231ps ymm17,ymm4,ymm1
  410e37:	62 b2 55 20 98 ce    	vfmadd132ps ymm1,ymm21,ymm22
  410e3d:	62 e2 7d 28 18 6b 10 	vbroadcastss ymm21,DWORD PTR [rbx+0x40]
  410e44:	c4 e2 6d 16 c0       	vpermps ymm0,ymm2,ymm0
  410e49:	62 b1 7c 28 28 d5    	vmovaps ymm2,ymm21
  410e4f:	62 e2 7d 28 18 68 ff 	vbroadcastss ymm21,DWORD PTR [rax-0x4]
  410e56:	c4 e3 7d 0c c2 80    	vblendps ymm0,ymm0,ymm2,0x80
  410e5c:	62 a2 7d 28 b8 e5    	vfmadd231ps ymm20,ymm0,ymm21
  410e62:	4d 01 f3             	add    r11,r14
  410e65:	62 e1 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x268],ymm20
  410e6c:	68 02 00 00 
  410e70:	62 e2 7d 28 18 61 ff 	vbroadcastss ymm20,DWORD PTR [rcx-0x4]
  410e77:	62 a2 7d 28 b8 dc    	vfmadd231ps ymm19,ymm0,ymm20
  410e7d:	62 e1 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x228],ymm19
  410e84:	28 02 00 00 
  410e88:	62 c2 7d 28 18 5a ff 	vbroadcastss ymm19,DWORD PTR [r10-0x4]
  410e8f:	62 32 7d 28 b8 db    	vfmadd231ps ymm11,ymm0,ymm19
  410e95:	c5 7c 29 9c 24 e8 01 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm11
  410e9c:	00 00 
  410e9e:	c4 62 7d 18 5e fc    	vbroadcastss ymm11,DWORD PTR [rsi-0x4]
  410ea4:	62 c2 7d 28 b8 d3    	vfmadd231ps ymm18,ymm0,ymm11
  410eaa:	62 e1 7c 28 29 94 24 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm18
  410eb1:	a8 01 00 00 
  410eb5:	62 e2 7d 28 18 52 ff 	vbroadcastss ymm18,DWORD PTR [rdx-0x4]
  410ebc:	62 a2 7d 28 b8 ca    	vfmadd231ps ymm17,ymm0,ymm18
  410ec2:	62 e1 7c 28 29 8c 24 	vmovaps YMMWORD PTR [rsp+0x68],ymm17
  410ec9:	68 00 00 00 
  410ecd:	62 c2 7d 28 18 49 ff 	vbroadcastss ymm17,DWORD PTR [r9-0x4]
  410ed4:	62 a2 7d 28 b8 c1    	vfmadd231ps ymm16,ymm0,ymm17
  410eda:	62 e1 7c 28 29 84 24 	vmovaps YMMWORD PTR [rsp+0xc8],ymm16
  410ee1:	c8 00 00 00 
  410ee5:	62 e2 7d 28 18 47 ff 	vbroadcastss ymm16,DWORD PTR [rdi-0x4]
  410eec:	62 f1 fd 28 6f 15 ea 	vmovdqa64 ymm2,YMMWORD PTR [rip+0xcea]        # 411be0 <variants+0x4c0>
  410ef3:	0c 00 00 
  410ef6:	62 32 7d 28 b8 f8    	vfmadd231ps ymm15,ymm0,ymm16
  410efc:	c5 7c 29 bc 24 08 01 	vmovaps YMMWORD PTR [rsp+0x108],ymm15
  410f03:	00 00 
  410f05:	c4 42 7d 18 78 fc    	vbroadcastss ymm15,DWORD PTR [r8-0x4]
  410f0b:	62 61 7c 28 29 bc 24 	vmovaps YMMWORD PTR [rsp+0x48],ymm31
  410f12:	48 00 00 00 
  410f16:	c4 c2 75 98 c7       	vfmadd132ps ymm0,ymm1,ymm15
  410f1b:	62 f1 7c 48 10 4b 01 	vmovups zmm1,ZMMWORD PTR [rbx+0x40]
  410f22:	c5 fc 29 84 24 68 01 	vmovaps YMMWORD PTR [rsp+0x168],ymm0
  410f29:	00 00 
  410f2b:	62 f2 7d ca 8a c8    	vcompressps zmm0{k2}{z},zmm1
  410f31:	62 02 7d 28 b8 cf    	vfmadd231ps ymm25,ymm0,ymm31
  410f37:	62 61 7c 28 28 bc 24 	vmovaps ymm31,YMMWORD PTR [rsp+0x188]
  410f3e:	88 01 00 00 
  410f42:	62 62 1d 28 b8 d0    	vfmadd231ps ymm26,ymm12,ymm0
  410f48:	62 62 7d 28 b8 bc 24 	vfmadd231ps ymm31,ymm0,YMMWORD PTR [rsp+0x2a8]
  410f4f:	a8 02 00 00 
  410f53:	62 62 45 20 b8 e8    	vfmadd231ps ymm29,ymm23,ymm0
  410f59:	62 62 0d 28 b8 e0    	vfmadd231ps ymm28,ymm14,ymm0
  410f5f:	62 62 15 28 b8 d8    	vfmadd231ps ymm27,ymm13,ymm0
  410f65:	62 62 2d 28 b8 c0    	vfmadd231ps ymm24,ymm10,ymm0
  410f6b:	62 62 35 28 b8 f0    	vfmadd231ps ymm30,ymm9,ymm0
  410f71:	62 f2 7d c9 8a c9    	vcompressps zmm1{k1}{z},zmm1
  410f77:	62 62 5d 28 b8 d1    	vfmadd231ps ymm26,ymm4,ymm1
  410f7d:	62 62 45 28 b8 e9    	vfmadd231ps ymm29,ymm7,ymm1
  410f83:	62 62 65 28 b8 c9    	vfmadd231ps ymm25,ymm3,ymm1
  410f89:	62 62 3d 28 b8 f1    	vfmadd231ps ymm30,ymm8,ymm1
  410f8f:	62 62 75 28 b8 84 24 	vfmadd231ps ymm24,ymm1,YMMWORD PTR [rsp+0x288]
  410f96:	88 02 00 00 
  410f9a:	62 62 4d 28 b8 e1    	vfmadd231ps ymm28,ymm6,ymm1
  410fa0:	62 62 55 28 b8 d9    	vfmadd231ps ymm27,ymm5,ymm1
  410fa6:	62 b2 05 20 98 ce    	vfmadd132ps ymm1,ymm31,ymm22
  410fac:	62 62 7d 28 18 7b 20 	vbroadcastss ymm31,DWORD PTR [rbx+0x80]
  410fb3:	c4 e2 6d 16 c0       	vpermps ymm0,ymm2,ymm0
  410fb8:	62 91 7c 28 28 d7    	vmovaps ymm2,ymm31
  410fbe:	c4 e3 7d 0c c2 80    	vblendps ymm0,ymm0,ymm2,0x80
  410fc4:	62 22 7d 28 b8 d2    	vfmadd231ps ymm26,ymm0,ymm18
  410fca:	62 22 7d 28 b8 c0    	vfmadd231ps ymm24,ymm0,ymm16
  410fd0:	c5 fc 28 94 24 48 02 	vmovaps ymm2,YMMWORD PTR [rsp+0x248]
  410fd7:	00 00 
  410fd9:	62 22 7d 28 b8 f5    	vfmadd231ps ymm30,ymm0,ymm21
  410fdf:	62 22 7d 28 b8 ec    	vfmadd231ps ymm29,ymm0,ymm20
  410fe5:	62 61 7c 28 29 94 24 	vmovaps YMMWORD PTR [rsp+0x88],ymm26
  410fec:	88 00 00 00 
  410ff0:	62 61 7c 28 28 d0    	vmovaps ymm26,ymm0
  410ff6:	62 42 75 28 98 d7    	vfmadd132ps ymm26,ymm1,ymm15
  410ffc:	62 61 7c 28 29 84 24 	vmovaps YMMWORD PTR [rsp+0x128],ymm24
  411003:	28 01 00 00 
  411007:	62 22 7d 28 b8 e3    	vfmadd231ps ymm28,ymm0,ymm19
  41100d:	62 61 7c 28 28 84 24 	vmovaps ymm24,YMMWORD PTR [rsp+0x48]
  411014:	48 00 00 00 
  411018:	62 42 7d 28 b8 db    	vfmadd231ps ymm27,ymm0,ymm11
  41101e:	62 61 7c 28 29 94 24 	vmovaps YMMWORD PTR [rsp+0x188],ymm26
  411025:	88 01 00 00 
  411029:	62 61 7c 48 10 53 02 	vmovups zmm26,ZMMWORD PTR [rbx+0x80]
  411030:	62 22 7d 28 b8 c9    	vfmadd231ps ymm25,ymm0,ymm17
  411036:	c5 fc 28 84 24 a8 02 	vmovaps ymm0,YMMWORD PTR [rsp+0x2a8]
  41103d:	00 00 
  41103f:	62 62 7d ca 8a d1    	vcompressps zmm1{k2}{z},zmm26
  411045:	62 e2 75 28 a8 bc 24 	vfmadd213ps ymm23,ymm1,YMMWORD PTR [rsp+0x208]
  41104c:	08 02 00 00 
  411050:	c4 62 75 a8 b4 24 c8 	vfmadd213ps ymm14,ymm1,YMMWORD PTR [rsp+0x1c8]
  411057:	01 00 00 
  41105a:	c4 e2 75 a8 44 24 08 	vfmadd213ps ymm0,ymm1,YMMWORD PTR [rsp+0x8]
  411061:	c4 62 75 a8 ac 24 48 	vfmadd213ps ymm13,ymm1,YMMWORD PTR [rsp+0x148]
  411068:	01 00 00 
  41106b:	c4 62 75 a8 a4 24 e8 	vfmadd213ps ymm12,ymm1,YMMWORD PTR [rsp+0xe8]
  411072:	00 00 00 
  411075:	62 62 75 28 a8 84 24 	vfmadd213ps ymm24,ymm1,YMMWORD PTR [rsp+0xa8]
  41107c:	a8 00 00 00 
  411080:	c4 62 75 a8 54 24 28 	vfmadd213ps ymm10,ymm1,YMMWORD PTR [rsp+0x28]
  411087:	c4 e2 35 b8 d1       	vfmadd231ps ymm2,ymm9,ymm1
  41108c:	62 02 7d c9 8a d2    	vcompressps zmm26{k1}{z},zmm26
  411092:	62 82 45 28 b8 fa    	vfmadd231ps ymm23,ymm7,ymm26
  411098:	62 82 7d 28 98 f2    	vfmadd132ps ymm22,ymm0,ymm26
  41109e:	62 72 2d 20 b8 94 24 	vfmadd231ps ymm10,ymm26,YMMWORD PTR [rsp+0x288]
  4110a5:	88 02 00 00 
  4110a9:	62 12 6d 28 98 c2    	vfmadd132ps ymm8,ymm2,ymm26
  4110af:	62 12 4d 28 b8 f2    	vfmadd231ps ymm14,ymm6,ymm26
  4110b5:	62 12 55 28 b8 ea    	vfmadd231ps ymm13,ymm5,ymm26
  4110bb:	62 12 5d 28 b8 e2    	vfmadd231ps ymm12,ymm4,ymm26
  4110c1:	62 92 3d 20 98 da    	vfmadd132ps ymm3,ymm24,ymm26
  4110c7:	62 f1 fd 28 6f 3d 0f 	vmovdqa64 ymm7,YMMWORD PTR [rip+0xb0f]        # 411be0 <variants+0x4c0>
  4110ce:	0b 00 00 
  4110d1:	c4 e2 7d 18 83 c0 00 	vbroadcastss ymm0,DWORD PTR [rbx+0xc0]
  4110d8:	00 00 
  4110da:	c4 e2 45 16 c9       	vpermps ymm1,ymm7,ymm1
  4110df:	c4 e3 75 0c c8 80    	vblendps ymm1,ymm1,ymm0,0x80
  4110e5:	62 e2 3d 28 98 e9    	vfmadd132ps ymm21,ymm8,ymm1
  4110eb:	62 e2 45 20 98 e1    	vfmadd132ps ymm20,ymm23,ymm1
  4110f1:	62 e2 0d 28 98 d9    	vfmadd132ps ymm19,ymm14,ymm1
  4110f7:	c4 62 15 98 d9       	vfmadd132ps ymm11,ymm13,ymm1
  4110fc:	62 e2 1d 28 98 d1    	vfmadd132ps ymm18,ymm12,ymm1
  411102:	62 e2 65 28 98 c9    	vfmadd132ps ymm17,ymm3,ymm1
  411108:	62 e2 2d 28 98 c1    	vfmadd132ps ymm16,ymm10,ymm1
  41110e:	62 d2 4d 20 98 cf    	vfmadd132ps ymm1,ymm22,ymm15
  411114:	62 e1 7c 28 29 ac 24 	vmovaps YMMWORD PTR [rsp+0x248],ymm21
  41111b:	48 02 00 00 
  41111f:	62 e1 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x208],ymm20
  411126:	08 02 00 00 
  41112a:	62 e1 7c 28 29 9c 24 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm19
  411131:	c8 01 00 00 
  411135:	c5 7c 29 5c 24 48    	vmovaps YMMWORD PTR [rsp+0x48],ymm11
  41113b:	4c 01 f3             	add    rbx,r14
  41113e:	62 e1 7c 28 29 94 24 	vmovaps YMMWORD PTR [rsp+0xa8],ymm18
  411145:	a8 00 00 00 
  411149:	62 e1 7c 28 29 8c 24 	vmovaps YMMWORD PTR [rsp+0xe8],ymm17
  411150:	e8 00 00 00 
  411154:	62 e1 7c 28 29 84 24 	vmovaps YMMWORD PTR [rsp+0x148],ymm16
  41115b:	48 01 00 00 
  41115f:	c5 fc 29 4c 24 28    	vmovaps YMMWORD PTR [rsp+0x28],ymm1
  411165:	49 39 c7             	cmp    r15,rax
  411168:	0f 85 b2 f2 ff ff    	jne    410420 <creuse_o8_v3+0x210>
  41116e:	62 01 7c 28 28 fe    	vmovaps ymm31,ymm30
  411174:	62 91 7c 28 28 d9    	vmovaps ymm3,ymm25
  41117a:	62 01 7c 28 28 f5    	vmovaps ymm30,ymm29
  411180:	62 01 7c 28 28 ec    	vmovaps ymm29,ymm28
  411186:	62 01 7c 28 28 e3    	vmovaps ymm28,ymm27
  41118c:	62 21 7c 28 28 dd    	vmovaps ymm27,ymm21
  411192:	62 61 7c 28 28 8c 24 	vmovaps ymm25,YMMWORD PTR [rsp+0x268]
  411199:	68 02 00 00 
  41119d:	62 41 7c 28 11 5d 02 	vmovups YMMWORD PTR [r13+0x40],ymm27
  4111a4:	62 41 7c 28 11 65 0a 	vmovups YMMWORD PTR [r13+0x140],ymm28
  4111ab:	62 61 7c 28 28 9c 24 	vmovaps ymm27,YMMWORD PTR [rsp+0x208]
  4111b2:	08 02 00 00 
  4111b6:	62 61 7c 28 28 a4 24 	vmovaps ymm28,YMMWORD PTR [rsp+0x48]
  4111bd:	48 00 00 00 
  4111c1:	62 41 7c 28 11 4d 00 	vmovups YMMWORD PTR [r13+0x0],ymm25
  4111c8:	62 41 7c 28 11 75 04 	vmovups YMMWORD PTR [r13+0x80],ymm30
  4111cf:	62 61 7c 28 28 8c 24 	vmovaps ymm25,YMMWORD PTR [rsp+0x228]
  4111d6:	28 02 00 00 
  4111da:	62 41 7c 28 11 5d 05 	vmovups YMMWORD PTR [r13+0xa0],ymm27
  4111e1:	62 61 7c 28 28 b4 24 	vmovaps ymm30,YMMWORD PTR [rsp+0x1e8]
  4111e8:	e8 01 00 00 
  4111ec:	62 41 7c 28 11 6d 07 	vmovups YMMWORD PTR [r13+0xe0],ymm29
  4111f3:	62 41 7c 28 11 65 0b 	vmovups YMMWORD PTR [r13+0x160],ymm28
  4111fa:	62 61 7c 28 28 ac 24 	vmovaps ymm29,YMMWORD PTR [rsp+0x1c8]
  411201:	c8 01 00 00 
  411205:	62 61 7c 28 28 9c 24 	vmovaps ymm27,YMMWORD PTR [rsp+0x68]
  41120c:	68 00 00 00 
  411210:	62 61 7c 28 28 a4 24 	vmovaps ymm28,YMMWORD PTR [rsp+0x88]
  411217:	88 00 00 00 
  41121b:	62 41 7c 28 11 4d 03 	vmovups YMMWORD PTR [r13+0x60],ymm25
  411222:	62 41 7c 28 11 75 06 	vmovups YMMWORD PTR [r13+0xc0],ymm30
  411229:	62 41 7c 28 11 6d 08 	vmovups YMMWORD PTR [r13+0x100],ymm29
  411230:	62 61 7c 28 28 8c 24 	vmovaps ymm25,YMMWORD PTR [rsp+0x1a8]
  411237:	a8 01 00 00 
  41123b:	62 41 7c 28 11 5d 0c 	vmovups YMMWORD PTR [r13+0x180],ymm27
  411242:	62 41 7c 28 11 65 0d 	vmovups YMMWORD PTR [r13+0x1a0],ymm28
  411249:	62 61 7c 28 28 b4 24 	vmovaps ymm30,YMMWORD PTR [rsp+0xc8]
  411250:	c8 00 00 00 
  411254:	62 61 7c 28 28 9c 24 	vmovaps ymm27,YMMWORD PTR [rsp+0xe8]
  41125b:	e8 00 00 00 
  41125f:	62 61 7c 28 28 a4 24 	vmovaps ymm28,YMMWORD PTR [rsp+0x108]
  411266:	08 01 00 00 
  41126a:	62 61 7c 28 28 ac 24 	vmovaps ymm29,YMMWORD PTR [rsp+0xa8]
  411271:	a8 00 00 00 
  411275:	62 41 7c 28 11 4d 09 	vmovups YMMWORD PTR [r13+0x120],ymm25
  41127c:	62 41 7c 28 11 75 0f 	vmovups YMMWORD PTR [r13+0x1e0],ymm30
  411283:	62 41 7c 28 11 5d 11 	vmovups YMMWORD PTR [r13+0x220],ymm27
  41128a:	62 41 7c 28 11 65 12 	vmovups YMMWORD PTR [r13+0x240],ymm28
  411291:	62 41 7c 28 11 7d 01 	vmovups YMMWORD PTR [r13+0x20],ymm31
  411298:	62 41 7c 28 11 6d 0e 	vmovups YMMWORD PTR [r13+0x1c0],ymm29
  41129f:	c4 c1 7c 11 9d 00 02 	vmovups YMMWORD PTR [r13+0x200],ymm3
  4112a6:	00 00 
  4112a8:	62 61 7c 28 28 ac 24 	vmovaps ymm29,YMMWORD PTR [rsp+0x128]
  4112af:	28 01 00 00 
  4112b3:	62 61 7c 28 28 b4 24 	vmovaps ymm30,YMMWORD PTR [rsp+0x148]
  4112ba:	48 01 00 00 
  4112be:	62 61 7c 28 28 8c 24 	vmovaps ymm25,YMMWORD PTR [rsp+0x168]
  4112c5:	68 01 00 00 
  4112c9:	62 61 7c 28 28 9c 24 	vmovaps ymm27,YMMWORD PTR [rsp+0x188]
  4112d0:	88 01 00 00 
  4112d4:	62 61 7c 28 28 a4 24 	vmovaps ymm28,YMMWORD PTR [rsp+0x28]
  4112db:	28 00 00 00 
  4112df:	48 8b 44 24 d8       	mov    rax,QWORD PTR [rsp-0x28]
  4112e4:	62 41 7c 28 11 6d 13 	vmovups YMMWORD PTR [r13+0x260],ymm29
  4112eb:	62 41 7c 28 11 75 14 	vmovups YMMWORD PTR [r13+0x280],ymm30
  4112f2:	62 41 7c 28 11 4d 15 	vmovups YMMWORD PTR [r13+0x2a0],ymm25
  4112f9:	62 41 7c 28 11 5d 16 	vmovups YMMWORD PTR [r13+0x2c0],ymm27
  411300:	62 41 7c 28 11 65 17 	vmovups YMMWORD PTR [r13+0x2e0],ymm28
  411307:	49 81 c5 00 03 00 00 	add    r13,0x300
  41130e:	48 01 44 24 f0       	add    QWORD PTR [rsp-0x10],rax
  411313:	48 01 44 24 f8       	add    QWORD PTR [rsp-0x8],rax
  411318:	48 01 04 24          	add    QWORD PTR [rsp],rax
  41131c:	49 01 c7             	add    r15,rax
  41131f:	4c 39 6c 24 e8       	cmp    QWORD PTR [rsp-0x18],r13
  411324:	0f 85 b6 ef ff ff    	jne    4102e0 <creuse_o8_v3+0xd0>
  41132a:	c5 f8 77             	vzeroupper 
  41132d:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
  411331:	5b                   	pop    rbx
  411332:	41 5c                	pop    r12
  411334:	41 5d                	pop    r13
  411336:	41 5e                	pop    r14
  411338:	41 5f                	pop    r15
  41133a:	5d                   	pop    rbp
  41133b:	c3                   	ret    
  41133c:	62 01 1c 00 57 e4    	vxorps xmm28,xmm28,xmm28
  411342:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x28],ymm28
  411349:	28 00 00 00 
  41134d:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x188],ymm28
  411354:	88 01 00 00 
  411358:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x168],ymm28
  41135f:	68 01 00 00 
  411363:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x148],ymm28
  41136a:	48 01 00 00 
  41136e:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x128],ymm28
  411375:	28 01 00 00 
  411379:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x108],ymm28
  411380:	08 01 00 00 
  411384:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0xe8],ymm28
  41138b:	e8 00 00 00 
  41138f:	62 91 7c 28 28 dc    	vmovaps ymm3,ymm28
  411395:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0xc8],ymm28
  41139c:	c8 00 00 00 
  4113a0:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0xa8],ymm28
  4113a7:	a8 00 00 00 
  4113ab:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x88],ymm28
  4113b2:	88 00 00 00 
  4113b6:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x68],ymm28
  4113bd:	68 00 00 00 
  4113c1:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x48],ymm28
  4113c8:	48 00 00 00 
  4113cc:	62 01 7c 28 28 ec    	vmovaps ymm29,ymm28
  4113d2:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x1a8],ymm28
  4113d9:	a8 01 00 00 
  4113dd:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x1c8],ymm28
  4113e4:	c8 01 00 00 
  4113e8:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x1e8],ymm28
  4113ef:	e8 01 00 00 
  4113f3:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x208],ymm28
  4113fa:	08 02 00 00 
  4113fe:	62 01 7c 28 28 f4    	vmovaps ymm30,ymm28
  411404:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x228],ymm28
  41140b:	28 02 00 00 
  41140f:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x248],ymm28
  411416:	48 02 00 00 
  41141a:	62 01 7c 28 28 fc    	vmovaps ymm31,ymm28
  411420:	62 61 7c 28 29 a4 24 	vmovaps YMMWORD PTR [rsp+0x268],ymm28
  411427:	68 02 00 00 
  41142b:	62 01 7c 28 28 dc    	vmovaps ymm27,ymm28
  411431:	e9 5c fd ff ff       	jmp    411192 <creuse_o8_v3+0xf82>
  411436:	66 2e 0f 1f 84 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  41143d:	00 00 00 

0000000000411440 <__libc_csu_init>:
  411440:	f3 0f 1e fa          	endbr64 
  411444:	41 57                	push   r15
  411446:	49 89 d7             	mov    r15,rdx
  411449:	41 56                	push   r14
  41144b:	49 89 f6             	mov    r14,rsi
  41144e:	41 55                	push   r13
  411450:	41 89 fd             	mov    r13d,edi
  411453:	41 54                	push   r12
  411455:	4c 8d 25 94 19 20 00 	lea    r12,[rip+0x201994]        # 612df0 <__frame_dummy_init_array_entry>
  41145c:	55                   	push   rbp
  41145d:	48 8d 2d 94 19 20 00 	lea    rbp,[rip+0x201994]        # 612df8 <__init_array_end>
  411464:	53                   	push   rbx
  411465:	4c 29 e5             	sub    rbp,r12
  411468:	48 83 ec 08          	sub    rsp,0x8
  41146c:	e8 cf f2 fe ff       	call   400740 <_init>
  411471:	48 c1 fd 03          	sar    rbp,0x3
  411475:	74 1f                	je     411496 <__libc_csu_init+0x56>
  411477:	31 db                	xor    ebx,ebx
  411479:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  411480:	4c 89 fa             	mov    rdx,r15
  411483:	4c 89 f6             	mov    rsi,r14
  411486:	44 89 ef             	mov    edi,r13d
  411489:	41 ff 14 dc          	call   QWORD PTR [r12+rbx*8]
  41148d:	48 83 c3 01          	add    rbx,0x1
  411491:	48 39 dd             	cmp    rbp,rbx
  411494:	75 ea                	jne    411480 <__libc_csu_init+0x40>
  411496:	48 83 c4 08          	add    rsp,0x8
  41149a:	5b                   	pop    rbx
  41149b:	5d                   	pop    rbp
  41149c:	41 5c                	pop    r12
  41149e:	41 5d                	pop    r13
  4114a0:	41 5e                	pop    r14
  4114a2:	41 5f                	pop    r15
  4114a4:	c3                   	ret    

00000000004114a5 <.annobin___libc_csu_fini.start>:
  4114a5:	66 66 2e 0f 1f 84 00 	data16 nop WORD PTR cs:[rax+rax*1+0x0]
  4114ac:	00 00 00 00 

00000000004114b0 <__libc_csu_fini>:
  4114b0:	f3 0f 1e fa          	endbr64 
  4114b4:	c3                   	ret    

Disassembly of section .fini:

00000000004114b8 <_fini>:
  4114b8:	f3 0f 1e fa          	endbr64 
  4114bc:	48 83 ec 08          	sub    rsp,0x8
  4114c0:	48 83 c4 08          	add    rsp,0x8
  4114c4:	c3                   	ret    
