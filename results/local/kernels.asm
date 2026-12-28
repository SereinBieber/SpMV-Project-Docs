
build/kernels.o:     file format pe-x86-64


Disassembly of section .text:

0000000000000000 <balanced._omp_fn.0>:
   0:	41 57                	push   %r15
   2:	41 56                	push   %r14
   4:	41 55                	push   %r13
   6:	41 54                	push   %r12
   8:	55                   	push   %rbp
   9:	57                   	push   %rdi
   a:	56                   	push   %rsi
   b:	53                   	push   %rbx
   c:	48 81 ec b8 00 00 00 	sub    $0xb8,%rsp
  13:	c5 f8 29 b4 24 a0 00 	vmovaps %xmm6,0xa0(%rsp)
  1a:	00 00 
  1c:	44 8b 69 30          	mov    0x30(%rcx),%r13d
  20:	48 89 cb             	mov    %rcx,%rbx
  23:	e8 00 00 00 00       	call   28 <balanced._omp_fn.0+0x28>
  28:	89 c2                	mov    %eax,%edx
  2a:	41 39 c5             	cmp    %eax,%r13d
  2d:	0f 8e e4 03 00 00    	jle    417 <balanced._omp_fn.0+0x417>
  33:	48 8b 43 08          	mov    0x8(%rbx),%rax
  37:	4c 8b 7b 10          	mov    0x10(%rbx),%r15
  3b:	89 54 24 48          	mov    %edx,0x48(%rsp)
  3f:	44 8b 63 34          	mov    0x34(%rbx),%r12d
  43:	48 8b 33             	mov    (%rbx),%rsi
  46:	4c 8b 73 28          	mov    0x28(%rbx),%r14
  4a:	48 8b 7b 20          	mov    0x20(%rbx),%rdi
  4e:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
  53:	e8 00 00 00 00       	call   58 <balanced._omp_fn.0+0x58>
  58:	48 63 54 24 48       	movslq 0x48(%rsp),%rdx
  5d:	4c 89 7c 24 78       	mov    %r15,0x78(%rsp)
  62:	c5 e9 ef d2          	vpxor  %xmm2,%xmm2,%xmm2
  66:	48 8b 6b 18          	mov    0x18(%rbx),%rbp
  6a:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
  6f:	4c 63 c8             	movslq %eax,%r9
  72:	c5 e0 57 db          	vxorps %xmm3,%xmm3,%xmm3
  76:	48 89 d0             	mov    %rdx,%rax
  79:	49 89 f2             	mov    %rsi,%r10
  7c:	44 89 e2             	mov    %r12d,%edx
  7f:	90                   	nop
  80:	8b 34 81             	mov    (%rcx,%rax,4),%esi
  83:	44 8b 44 81 04       	mov    0x4(%rcx,%rax,4),%r8d
  88:	44 39 c6             	cmp    %r8d,%esi
  8b:	0f 8d 77 03 00 00    	jge    408 <balanced._omp_fn.0+0x408>
  91:	4c 63 e6             	movslq %esi,%r12
  94:	4c 8b 7c 24 78       	mov    0x78(%rsp),%r15
  99:	41 29 f0             	sub    %esi,%r8d
  9c:	4a 8d 1c a5 00 00 00 	lea    0x0(,%r12,4),%rbx
  a3:	00 
  a4:	4d 01 e0             	add    %r12,%r8
  a7:	4d 89 d4             	mov    %r10,%r12
  aa:	4d 8d 1c 1f          	lea    (%r15,%rbx,1),%r11
  ae:	4f 8d 3c 87          	lea    (%r15,%r8,4),%r15
  b2:	45 89 e8             	mov    %r13d,%r8d
  b5:	4c 89 de             	mov    %r11,%rsi
  b8:	4e 8d 2c 13          	lea    (%rbx,%r10,1),%r13
  bc:	49 89 fb             	mov    %rdi,%r11
  bf:	49 89 ea             	mov    %rbp,%r10
  c2:	48 89 cf             	mov    %rcx,%rdi
  c5:	48 89 c5             	mov    %rax,%rbp
  c8:	4c 89 c9             	mov    %r9,%rcx
  cb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  d0:	8b 1e                	mov    (%rsi),%ebx
  d2:	44 8b 4e 04          	mov    0x4(%rsi),%r9d
  d6:	85 d2                	test   %edx,%edx
  d8:	0f 84 c3 02 00 00    	je     3a1 <balanced._omp_fn.0+0x3a1>
  de:	44 89 c8             	mov    %r9d,%eax
  e1:	44 89 44 24 48       	mov    %r8d,0x48(%rsp)
  e6:	4d 89 e8             	mov    %r13,%r8
  e9:	29 d8                	sub    %ebx,%eax
  eb:	48 89 7c 24 28       	mov    %rdi,0x28(%rsp)
  f0:	4c 89 ff             	mov    %r15,%rdi
  f3:	89 54 24 20          	mov    %edx,0x20(%rsp)
  f7:	4c 89 64 24 30       	mov    %r12,0x30(%rsp)
  fc:	48 89 6c 24 38       	mov    %rbp,0x38(%rsp)
 101:	48 89 4c 24 40       	mov    %rcx,0x40(%rsp)
 106:	83 f8 0f             	cmp    $0xf,%eax
 109:	0f 8e 6f 02 00 00    	jle    37e <balanced._omp_fn.0+0x37e>
 10f:	c5 fe 7f 94 24 80 00 	vmovdqu %ymm2,0x80(%rsp)
 116:	00 00 
 118:	41 39 d9             	cmp    %ebx,%r9d
 11b:	0f 8e eb 01 00 00    	jle    30c <balanced._omp_fn.0+0x30c>
 121:	8d 50 ff             	lea    -0x1(%rax),%edx
 124:	83 fa 06             	cmp    $0x6,%edx
 127:	0f 86 f6 00 00 00    	jbe    223 <balanced._omp_fn.0+0x223>
 12d:	89 c2                	mov    %eax,%edx
 12f:	4c 63 e3             	movslq %ebx,%r12
 132:	4c 89 5c 24 50       	mov    %r11,0x50(%rsp)
 137:	c5 f8 57 c0          	vxorps %xmm0,%xmm0,%xmm0
 13b:	c1 ea 03             	shr    $0x3,%edx
 13e:	4c 89 54 24 58       	mov    %r10,0x58(%rsp)
 143:	49 c1 e4 02          	shl    $0x2,%r12
 147:	89 5c 24 60          	mov    %ebx,0x60(%rsp)
 14b:	41 89 d5             	mov    %edx,%r13d
 14e:	4f 8d 3c 23          	lea    (%r11,%r12,1),%r15
 152:	4d 01 d4             	add    %r10,%r12
 155:	44 89 4c 24 64       	mov    %r9d,0x64(%rsp)
 15a:	49 c1 e5 05          	shl    $0x5,%r13
 15e:	4c 89 44 24 68       	mov    %r8,0x68(%rsp)
 163:	48 89 74 24 70       	mov    %rsi,0x70(%rsp)
 168:	89 54 24 4c          	mov    %edx,0x4c(%rsp)
 16c:	31 d2                	xor    %edx,%edx
 16e:	66 90                	xchg   %ax,%ax
 170:	49 8d 0c 14          	lea    (%r12,%rdx,1),%rcx
 174:	48 63 71 10          	movslq 0x10(%rcx),%rsi
 178:	48 63 69 18          	movslq 0x18(%rcx),%rbp
 17c:	4c 63 09             	movslq (%rcx),%r9
 17f:	4c 63 41 04          	movslq 0x4(%rcx),%r8
 183:	4c 63 59 08          	movslq 0x8(%rcx),%r11
 187:	4c 63 51 0c          	movslq 0xc(%rcx),%r10
 18b:	48 63 59 14          	movslq 0x14(%rcx),%rbx
 18f:	c4 c1 7a 10 2c ae    	vmovss (%r14,%rbp,4),%xmm5
 195:	48 63 49 1c          	movslq 0x1c(%rcx),%rcx
 199:	c4 c1 7a 10 0c b6    	vmovss (%r14,%rsi,4),%xmm1
 19f:	c4 c3 51 21 2c 8e 10 	vinsertps $0x10,(%r14,%rcx,4),%xmm5,%xmm5
 1a6:	c4 c3 71 21 0c 9e 10 	vinsertps $0x10,(%r14,%rbx,4),%xmm1,%xmm1
 1ad:	c5 f0 16 f5          	vmovlhps %xmm5,%xmm1,%xmm6
 1b1:	c4 81 7a 10 2c 9e    	vmovss (%r14,%r11,4),%xmm5
 1b7:	c4 81 7a 10 0c 8e    	vmovss (%r14,%r9,4),%xmm1
 1bd:	c4 83 51 21 2c 96 10 	vinsertps $0x10,(%r14,%r10,4),%xmm5,%xmm5
 1c4:	c4 83 71 21 0c 86 10 	vinsertps $0x10,(%r14,%r8,4),%xmm1,%xmm1
 1cb:	c5 f0 16 cd          	vmovlhps %xmm5,%xmm1,%xmm1
 1cf:	c4 e3 75 18 ce 01    	vinsertf128 $0x1,%xmm6,%ymm1,%ymm1
 1d5:	c4 c1 74 59 0c 17    	vmulps (%r15,%rdx,1),%ymm1,%ymm1
 1db:	48 83 c2 20          	add    $0x20,%rdx
 1df:	c5 f4 58 c0          	vaddps %ymm0,%ymm1,%ymm0
 1e3:	c5 fc 11 84 24 80 00 	vmovups %ymm0,0x80(%rsp)
 1ea:	00 00 
 1ec:	49 39 d5             	cmp    %rdx,%r13
 1ef:	0f 85 7b ff ff ff    	jne    170 <balanced._omp_fn.0+0x170>
 1f5:	8b 54 24 4c          	mov    0x4c(%rsp),%edx
 1f9:	4c 8b 5c 24 50       	mov    0x50(%rsp),%r11
 1fe:	4c 8b 54 24 58       	mov    0x58(%rsp),%r10
 203:	8b 5c 24 60          	mov    0x60(%rsp),%ebx
 207:	c1 e2 03             	shl    $0x3,%edx
 20a:	44 8b 4c 24 64       	mov    0x64(%rsp),%r9d
 20f:	4c 8b 44 24 68       	mov    0x68(%rsp),%r8
 214:	48 8b 74 24 70       	mov    0x70(%rsp),%rsi
 219:	39 d0                	cmp    %edx,%eax
 21b:	0f 84 eb 00 00 00    	je     30c <balanced._omp_fn.0+0x30c>
 221:	01 d3                	add    %edx,%ebx
 223:	48 63 c3             	movslq %ebx,%rax
 226:	49 63 14 82          	movslq (%r10,%rax,4),%rdx
 22a:	c4 c1 7a 10 04 96    	vmovss (%r14,%rdx,4),%xmm0
 230:	8d 53 01             	lea    0x1(%rbx),%edx
 233:	c4 c1 7a 59 04 83    	vmulss (%r11,%rax,4),%xmm0,%xmm0
 239:	c5 fa 58 84 24 80 00 	vaddss 0x80(%rsp),%xmm0,%xmm0
 240:	00 00 
 242:	44 39 ca             	cmp    %r9d,%edx
 245:	0f 8d b8 00 00 00    	jge    303 <balanced._omp_fn.0+0x303>
 24b:	49 63 54 82 04       	movslq 0x4(%r10,%rax,4),%rdx
 250:	c4 c1 7a 10 0c 96    	vmovss (%r14,%rdx,4),%xmm1
 256:	8d 53 02             	lea    0x2(%rbx),%edx
 259:	c4 c1 72 59 4c 83 04 	vmulss 0x4(%r11,%rax,4),%xmm1,%xmm1
 260:	c5 f2 58 c0          	vaddss %xmm0,%xmm1,%xmm0
 264:	44 39 ca             	cmp    %r9d,%edx
 267:	0f 8d 96 00 00 00    	jge    303 <balanced._omp_fn.0+0x303>
 26d:	49 63 54 82 08       	movslq 0x8(%r10,%rax,4),%rdx
 272:	c4 c1 7a 10 0c 96    	vmovss (%r14,%rdx,4),%xmm1
 278:	8d 53 03             	lea    0x3(%rbx),%edx
 27b:	c4 c1 72 59 4c 83 08 	vmulss 0x8(%r11,%rax,4),%xmm1,%xmm1
 282:	c5 f2 58 c8          	vaddss %xmm0,%xmm1,%xmm1
 286:	41 39 d1             	cmp    %edx,%r9d
 289:	0f 8e a5 01 00 00    	jle    434 <balanced._omp_fn.0+0x434>
 28f:	49 63 54 82 0c       	movslq 0xc(%r10,%rax,4),%rdx
 294:	c4 c1 7a 10 04 96    	vmovss (%r14,%rdx,4),%xmm0
 29a:	8d 53 04             	lea    0x4(%rbx),%edx
 29d:	c4 c1 7a 59 44 83 0c 	vmulss 0xc(%r11,%rax,4),%xmm0,%xmm0
 2a4:	c5 fa 58 c1          	vaddss %xmm1,%xmm0,%xmm0
 2a8:	41 39 d1             	cmp    %edx,%r9d
 2ab:	7e 56                	jle    303 <balanced._omp_fn.0+0x303>
 2ad:	49 63 54 82 10       	movslq 0x10(%r10,%rax,4),%rdx
 2b2:	c4 c1 7a 10 0c 96    	vmovss (%r14,%rdx,4),%xmm1
 2b8:	8d 53 05             	lea    0x5(%rbx),%edx
 2bb:	c4 c1 72 59 4c 83 10 	vmulss 0x10(%r11,%rax,4),%xmm1,%xmm1
 2c2:	c5 f2 58 c8          	vaddss %xmm0,%xmm1,%xmm1
 2c6:	41 39 d1             	cmp    %edx,%r9d
 2c9:	0f 8e 65 01 00 00    	jle    434 <balanced._omp_fn.0+0x434>
 2cf:	49 63 54 82 14       	movslq 0x14(%r10,%rax,4),%rdx
 2d4:	83 c3 06             	add    $0x6,%ebx
 2d7:	c4 c1 7a 10 04 96    	vmovss (%r14,%rdx,4),%xmm0
 2dd:	c4 c1 7a 59 44 83 14 	vmulss 0x14(%r11,%rax,4),%xmm0,%xmm0
 2e4:	c5 fa 58 c1          	vaddss %xmm1,%xmm0,%xmm0
 2e8:	41 39 d9             	cmp    %ebx,%r9d
 2eb:	7e 16                	jle    303 <balanced._omp_fn.0+0x303>
 2ed:	49 63 54 82 18       	movslq 0x18(%r10,%rax,4),%rdx
 2f2:	c4 c1 7a 10 0c 96    	vmovss (%r14,%rdx,4),%xmm1
 2f8:	c4 c1 72 59 4c 83 18 	vmulss 0x18(%r11,%rax,4),%xmm1,%xmm1
 2ff:	c5 f2 58 c0          	vaddss %xmm0,%xmm1,%xmm0
 303:	c5 fa 11 84 24 80 00 	vmovss %xmm0,0x80(%rsp)
 30a:	00 00 
 30c:	c5 e2 58 84 24 80 00 	vaddss 0x80(%rsp),%xmm3,%xmm0
 313:	00 00 
 315:	48 83 c6 04          	add    $0x4,%rsi
 319:	c5 fa 58 84 24 84 00 	vaddss 0x84(%rsp),%xmm0,%xmm0
 320:	00 00 
 322:	c5 fa 58 84 24 88 00 	vaddss 0x88(%rsp),%xmm0,%xmm0
 329:	00 00 
 32b:	c5 fa 58 84 24 8c 00 	vaddss 0x8c(%rsp),%xmm0,%xmm0
 332:	00 00 
 334:	c5 fa 58 84 24 90 00 	vaddss 0x90(%rsp),%xmm0,%xmm0
 33b:	00 00 
 33d:	c5 fa 58 84 24 94 00 	vaddss 0x94(%rsp),%xmm0,%xmm0
 344:	00 00 
 346:	c5 fa 58 84 24 98 00 	vaddss 0x98(%rsp),%xmm0,%xmm0
 34d:	00 00 
 34f:	c5 fa 58 84 24 9c 00 	vaddss 0x9c(%rsp),%xmm0,%xmm0
 356:	00 00 
 358:	c4 c1 7a 11 00       	vmovss %xmm0,(%r8)
 35d:	48 39 fe             	cmp    %rdi,%rsi
 360:	0f 84 dc 00 00 00    	je     442 <balanced._omp_fn.0+0x442>
 366:	44 8b 4e 04          	mov    0x4(%rsi),%r9d
 36a:	8b 1e                	mov    (%rsi),%ebx
 36c:	49 83 c0 04          	add    $0x4,%r8
 370:	44 89 c8             	mov    %r9d,%eax
 373:	29 d8                	sub    %ebx,%eax
 375:	83 f8 0f             	cmp    $0xf,%eax
 378:	0f 8f 91 fd ff ff    	jg     10f <balanced._omp_fn.0+0x10f>
 37e:	4d 89 c5             	mov    %r8,%r13
 381:	49 89 ff             	mov    %rdi,%r15
 384:	8b 54 24 20          	mov    0x20(%rsp),%edx
 388:	4c 8b 64 24 30       	mov    0x30(%rsp),%r12
 38d:	44 8b 44 24 48       	mov    0x48(%rsp),%r8d
 392:	48 8b 6c 24 38       	mov    0x38(%rsp),%rbp
 397:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
 39c:	48 8b 7c 24 28       	mov    0x28(%rsp),%rdi
 3a1:	48 63 c3             	movslq %ebx,%rax
 3a4:	c5 f0 57 c9          	vxorps %xmm1,%xmm1,%xmm1
 3a8:	41 39 d9             	cmp    %ebx,%r9d
 3ab:	7e 2f                	jle    3dc <balanced._omp_fn.0+0x3dc>
 3ad:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
 3b4:	00 
 3b5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
 3bc:	00 00 00 00 
 3c0:	49 63 1c 82          	movslq (%r10,%rax,4),%rbx
 3c4:	c4 c1 7a 10 04 9e    	vmovss (%r14,%rbx,4),%xmm0
 3ca:	c4 c1 7a 59 04 83    	vmulss (%r11,%rax,4),%xmm0,%xmm0
 3d0:	48 ff c0             	inc    %rax
 3d3:	c5 f2 58 c8          	vaddss %xmm0,%xmm1,%xmm1
 3d7:	41 39 c1             	cmp    %eax,%r9d
 3da:	7f e4                	jg     3c0 <balanced._omp_fn.0+0x3c0>
 3dc:	48 83 c6 04          	add    $0x4,%rsi
 3e0:	c4 c1 7a 11 4d 00    	vmovss %xmm1,0x0(%r13)
 3e6:	49 83 c5 04          	add    $0x4,%r13
 3ea:	4c 39 fe             	cmp    %r15,%rsi
 3ed:	0f 85 dd fc ff ff    	jne    d0 <balanced._omp_fn.0+0xd0>
 3f3:	48 89 e8             	mov    %rbp,%rax
 3f6:	49 89 c9             	mov    %rcx,%r9
 3f9:	4c 89 d5             	mov    %r10,%rbp
 3fc:	48 89 f9             	mov    %rdi,%rcx
 3ff:	45 89 c5             	mov    %r8d,%r13d
 402:	4d 89 e2             	mov    %r12,%r10
 405:	4c 89 df             	mov    %r11,%rdi
 408:	4c 01 c8             	add    %r9,%rax
 40b:	41 39 c5             	cmp    %eax,%r13d
 40e:	0f 8f 6c fc ff ff    	jg     80 <balanced._omp_fn.0+0x80>
 414:	c5 f8 77             	vzeroupper
 417:	c5 f8 28 b4 24 a0 00 	vmovaps 0xa0(%rsp),%xmm6
 41e:	00 00 
 420:	48 81 c4 b8 00 00 00 	add    $0xb8,%rsp
 427:	5b                   	pop    %rbx
 428:	5e                   	pop    %rsi
 429:	5f                   	pop    %rdi
 42a:	5d                   	pop    %rbp
 42b:	41 5c                	pop    %r12
 42d:	41 5d                	pop    %r13
 42f:	41 5e                	pop    %r14
 431:	41 5f                	pop    %r15
 433:	c3                   	ret
 434:	c5 fa 11 8c 24 80 00 	vmovss %xmm1,0x80(%rsp)
 43b:	00 00 
 43d:	e9 ca fe ff ff       	jmp    30c <balanced._omp_fn.0+0x30c>
 442:	4c 89 d5             	mov    %r10,%rbp
 445:	8b 54 24 20          	mov    0x20(%rsp),%edx
 449:	44 8b 6c 24 48       	mov    0x48(%rsp),%r13d
 44e:	4c 89 df             	mov    %r11,%rdi
 451:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
 456:	4c 8b 54 24 30       	mov    0x30(%rsp),%r10
 45b:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
 460:	4c 8b 4c 24 40       	mov    0x40(%rsp),%r9
 465:	eb a1                	jmp    408 <balanced._omp_fn.0+0x408>
 467:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
 46e:	00 00 

0000000000000470 <cuts>:
 470:	55                   	push   %rbp
 471:	57                   	push   %rdi
 472:	56                   	push   %rsi
 473:	53                   	push   %rbx
 474:	41 c7 00 00 00 00 00 	movl   $0x0,(%r8)
 47b:	48 89 cb             	mov    %rcx,%rbx
 47e:	89 d7                	mov    %edx,%edi
 480:	4c 89 c5             	mov    %r8,%rbp
 483:	83 fa 01             	cmp    $0x1,%edx
 486:	7e 63                	jle    4eb <cuts+0x7b>
 488:	89 d6                	mov    %edx,%esi
 48a:	41 b8 01 00 00 00    	mov    $0x1,%r8d
 490:	48 63 43 08          	movslq 0x8(%rbx),%rax
 494:	42 8b 4c 85 fc       	mov    -0x4(%rbp,%r8,4),%ecx
 499:	44 8b 0b             	mov    (%rbx),%r9d
 49c:	49 0f af c0          	imul   %r8,%rax
 4a0:	48 8d 44 06 ff       	lea    -0x1(%rsi,%rax,1),%rax
 4a5:	48 99                	cqto
 4a7:	48 f7 fe             	idiv   %rsi
 4aa:	eb 2d                	jmp    4d9 <cuts+0x69>
 4ac:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
 4b3:	00 00 
 4b5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
 4bc:	00 00 00 00 
 4c0:	44 89 ca             	mov    %r9d,%edx
 4c3:	4c 8b 53 10          	mov    0x10(%rbx),%r10
 4c7:	29 ca                	sub    %ecx,%edx
 4c9:	d1 fa                	sar    $1,%edx
 4cb:	01 ca                	add    %ecx,%edx
 4cd:	4c 63 da             	movslq %edx,%r11
 4d0:	43 39 04 9a          	cmp    %eax,(%r10,%r11,4)
 4d4:	7c 2a                	jl     500 <cuts+0x90>
 4d6:	41 89 d1             	mov    %edx,%r9d
 4d9:	44 39 c9             	cmp    %r9d,%ecx
 4dc:	7c e2                	jl     4c0 <cuts+0x50>
 4de:	42 89 4c 85 00       	mov    %ecx,0x0(%rbp,%r8,4)
 4e3:	49 ff c0             	inc    %r8
 4e6:	49 39 f0             	cmp    %rsi,%r8
 4e9:	75 a5                	jne    490 <cuts+0x20>
 4eb:	8b 03                	mov    (%rbx),%eax
 4ed:	48 63 ff             	movslq %edi,%rdi
 4f0:	89 44 bd 00          	mov    %eax,0x0(%rbp,%rdi,4)
 4f4:	5b                   	pop    %rbx
 4f5:	5e                   	pop    %rsi
 4f6:	5f                   	pop    %rdi
 4f7:	5d                   	pop    %rbp
 4f8:	c3                   	ret
 4f9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
 500:	8d 4a 01             	lea    0x1(%rdx),%ecx
 503:	eb d4                	jmp    4d9 <cuts+0x69>
 505:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
 50c:	00 00 00 00 

0000000000000510 <balanced>:
 510:	48 83 ec 68          	sub    $0x68,%rsp
 514:	c5 fa 6f 41 10       	vmovdqu 0x10(%rcx),%xmm0
 519:	c5 fa 6f 49 20       	vmovdqu 0x20(%rcx),%xmm1
 51e:	44 89 4c 24 50       	mov    %r9d,0x50(%rsp)
 523:	48 8d 0d d6 fa ff ff 	lea    -0x52a(%rip),%rcx        # 0 <balanced._omp_fn.0>
 52a:	8b 84 24 90 00 00 00 	mov    0x90(%rsp),%eax
 531:	4c 89 44 24 28       	mov    %r8,0x28(%rsp)
 536:	45 31 c9             	xor    %r9d,%r9d
 539:	45 31 c0             	xor    %r8d,%r8d
 53c:	48 89 54 24 20       	mov    %rdx,0x20(%rsp)
 541:	48 8d 54 24 20       	lea    0x20(%rsp),%rdx
 546:	89 44 24 54          	mov    %eax,0x54(%rsp)
 54a:	c5 f9 7f 4c 24 40    	vmovdqa %xmm1,0x40(%rsp)
 550:	c5 f9 7f 44 24 30    	vmovdqa %xmm0,0x30(%rsp)
 556:	e8 00 00 00 00       	call   55b <balanced+0x4b>
 55b:	90                   	nop
 55c:	48 83 c4 68          	add    $0x68,%rsp
 560:	c3                   	ret
 561:	90                   	nop
 562:	90                   	nop
 563:	90                   	nop
 564:	90                   	nop
 565:	90                   	nop
 566:	90                   	nop
 567:	90                   	nop
 568:	90                   	nop
 569:	90                   	nop
 56a:	90                   	nop
 56b:	90                   	nop
 56c:	90                   	nop
 56d:	90                   	nop
 56e:	90                   	nop
 56f:	90                   	nop
 570:	90                   	nop
 571:	90                   	nop
 572:	90                   	nop
 573:	90                   	nop
 574:	90                   	nop
 575:	90                   	nop
 576:	90                   	nop
 577:	90                   	nop
 578:	90                   	nop
 579:	90                   	nop
 57a:	90                   	nop
 57b:	90                   	nop
 57c:	90                   	nop
 57d:	90                   	nop
 57e:	90                   	nop
 57f:	90                   	nop
