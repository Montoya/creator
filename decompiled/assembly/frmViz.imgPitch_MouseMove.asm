005d7960  push ebp 
005d7961  mov ebp, esp 
005d7963  sub esp, 0xc 
005d7966  push 0x402376 
005d796b  mov eax, dword ptr fs:[0] 
005d7971  push eax 
005d7972  mov dword ptr fs:[0], esp 
005d7979  sub esp, 0x90 
005d797f  push ebx 
005d7980  push esi 
005d7981  mov esi, dword ptr [ebp + 8] 
005d7984  push edi 
005d7985  mov eax, esi 
005d7987  and esi, 0xfffffffe 
005d798a  mov ecx, dword ptr [esi] 
005d798c  mov dword ptr [ebp - 0xc], esp 
005d798f  and eax, 1 
005d7992  mov dword ptr [ebp - 8], 0x402238 
005d7999  push esi 
005d799a  mov dword ptr [ebp - 4], eax 
005d799d  mov dword ptr [ebp + 8], esi 
005d79a0  call dword ptr [ecx + 4] 
005d79a3  mov eax, dword ptr [ebp + 0xc] 
005d79a6  xor ebx, ebx 
005d79a8  xor edx, edx 
005d79aa  cmp word ptr [eax], 1 
005d79ae  lea ecx, [esi + 0x94] 
005d79b4  sete dl 
005d79b7  push ecx 
005d79b8  lea eax, [ebp - 0x40] 
005d79bb  mov dword ptr [ebp - 0x60], ebx 
005d79be  mov dword ptr [ebp - 0x70], ebx 
005d79c1  mov dword ptr [ebp - 0x24], ebx 
005d79c4  mov dword ptr [ebp - 0x28], ebx 
005d79c7  neg edx 
005d79c9  mov word ptr [ebp - 0x68], dx 
005d79cd  lea edx, [ebp - 0x60] 
005d79d0  push edx 
005d79d1  push eax 
005d79d2  mov dword ptr [ebp - 0x2c], ebx 
005d79d5  mov dword ptr [ebp - 0x30], ebx 
005d79d8  mov dword ptr [ebp - 0x40], ebx 
005d79db  mov dword ptr [ebp - 0x50], ebx 
005d79de  mov dword ptr [ebp - 0x58], 0xffffffff 
005d79e5  mov dword ptr [ebp - 0x60], 0x800b 
005d79ec  mov dword ptr [ebp - 0x70], 0xb 
005d79f3  call dword ptr [0x5ea4a8] __vbaVarCmpEq
005d79f9  push eax 
005d79fa  lea ecx, [ebp - 0x70] 
005d79fd  push ecx 
005d79fe  lea edx, [ebp - 0x50] 
005d7a01  push edx 
005d7a02  call dword ptr [0x5ea408] __vbaVarAnd
005d7a08  push eax 
005d7a09  call dword ptr [0x5ea38c] __vbaBoolVarNull
005d7a0f  lea ecx, [ebp - 0x70] 
005d7a12  mov di, ax 
005d7a15  call dword ptr [0x5ea2d8] __vbaFreeVar
005d7a1b  cmp di, bx 
005d7a1e  je 0x5d7e3c 
005d7a24  movsx eax, word ptr [0x5e0088] 
005d7a2b  cmp eax, 0x320 
005d7a30  je 0x5d7c36 
005d7a36  cmp eax, 0x400 
005d7a3b  jne 0x5d7e3c 
005d7a41  movsx eax, word ptr [esi + 0x144] 
005d7a48  mov ecx, dword ptr [ebp + 0x18] 
005d7a4b  mov edi, dword ptr [0x5ea2cc] 
005d7a51  mov dword ptr [ebp - 0x88], eax 
005d7a57  lea edx, [ebp - 0x60] 
005d7a5a  mov dword ptr [ebp - 0x60], 4 
005d7a61  fild dword ptr [ebp - 0x88] 
005d7a67  fstp dword ptr [ebp - 0x8c] 
005d7a6d  fld dword ptr [ecx] 
005d7a6f  lea ecx, [ebp - 0x24] 
005d7a72  fsub dword ptr [ebp - 0x8c] 
005d7a78  fstp dword ptr [ebp - 0x58] 
005d7a7b  fnstsw ax 
005d7a7d  test al, 0xd 
005d7a7f  jne 0x5d7e9b 
005d7a85  call edi 
005d7a87  lea edx, [ebp - 0x24] 
005d7a8a  push edx 
005d7a8b  lea eax, [ebp - 0x40] 
005d7a8e  push eax 
005d7a8f  mov dword ptr [ebp - 0x58], 0x23 
005d7a96  mov dword ptr [ebp - 0x60], 0x8002 
005d7a9d  call dword ptr [0x5ea3b0] __vbaVarAbs
005d7aa3  push eax 
005d7aa4  lea ecx, [ebp - 0x60] 
005d7aa7  push ecx 
005d7aa8  call dword ptr [0x5ea2ac] __vbaVarTstGt
005d7aae  test ax, ax 
005d7ab1  je 0x5d7ae6 
005d7ab3  lea edx, [ebp - 0x24] 
005d7ab6  push edx 
005d7ab7  call dword ptr [0x5ea48c] __vbaR8Var
005d7abd  sub esp, 8 
005d7ac0  fstp qword ptr [esp] 
005d7ac3  call dword ptr [0x5ea304] __vbaR8Sgn
005d7ac9  imul ax, ax, 0x23 
005d7acd  jo 0x5d7ea0 
005d7ad3  lea edx, [ebp - 0x60] 
005d7ad6  lea ecx, [ebp - 0x24] 
005d7ad9  mov word ptr [ebp - 0x58], ax 
005d7add  mov dword ptr [ebp - 0x60], 2 
005d7ae4  call edi 
005d7ae6  lea eax, [ebp - 0x60] 
005d7ae9  push eax 
005d7aea  lea ecx, [ebp - 0x24] 
005d7aed  push ecx 
005d7aee  lea edx, [ebp - 0x40] 
005d7af1  push edx 
005d7af2  mov dword ptr [ebp - 0x58], 0x37 
005d7af9  mov dword ptr [ebp - 0x60], 2 
005d7b00  call dword ptr [0x5ea2a8] __vbaVarSub
005d7b06  push eax 
005d7b07  call dword ptr [0x5ea450] __vbaI2Var
005d7b0d  mov edx, dword ptr [ebp - 0x6c] 
005d7b10  sub esp, 0x10 
005d7b13  mov word ptr [ebp - 0x68], ax 
005d7b17  mov ecx, esp 
005d7b19  mov eax, 2 
005d7b1e  mov dword ptr [ecx], eax 
005d7b20  mov dword ptr [ebp - 0x70], eax 
005d7b23  mov eax, dword ptr [ebp - 0x68] 
005d7b26  mov dword ptr [ecx + 4], edx 
005d7b29  mov edx, dword ptr [ebp - 0x64] 
005d7b2c  mov dword ptr [ecx + 8], eax 
005d7b2f  mov eax, dword ptr [esi] 
005d7b31  push 5 
005d7b33  push esi 
005d7b34  mov dword ptr [ecx + 0xc], edx 
005d7b37  call dword ptr [eax + 0x360] 
005d7b3d  mov edi, dword ptr [0x5ea358] 
005d7b43  push eax 
005d7b44  lea ecx, [ebp - 0x28] 
005d7b47  push ecx 
005d7b48  call edi 
005d7b4a  push eax 
005d7b4b  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d7b51  lea ecx, [ebp - 0x28] 
005d7b54  call dword ptr [0x5ea514] __vbaFreeObj
005d7b5a  mov edx, dword ptr [esi] 
005d7b5c  push esi 
005d7b5d  call dword ptr [edx + 0x304] 
005d7b63  push eax 
005d7b64  lea eax, [ebp - 0x30] 
005d7b67  push eax 
005d7b68  call edi 
005d7b6a  mov edx, dword ptr [eax] 
005d7b6c  mov ecx, dword ptr [esi] 
005d7b6e  push 0x41138c 
005d7b73  push ebx 
005d7b74  push 0xe 
005d7b76  push esi 
005d7b77  mov dword ptr [ebp - 0x74], eax 
005d7b7a  mov dword ptr [ebp - 0x90], edx 
005d7b80  call dword ptr [ecx + 0x360] 
005d7b86  push eax 
005d7b87  lea edx, [ebp - 0x28] 
005d7b8a  push edx 
005d7b8b  call edi 
005d7b8d  push eax 
005d7b8e  lea eax, [ebp - 0x40] 
005d7b91  push eax 
005d7b92  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d7b98  add esp, 0x10 
005d7b9b  push eax 
005d7b9c  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d7ba2  push eax 
005d7ba3  lea ecx, [ebp - 0x2c] 
005d7ba6  push ecx 
005d7ba7  call edi 
005d7ba9  mov ebx, dword ptr [ebp - 0x74] 
005d7bac  mov edx, dword ptr [ebp - 0x90] 
005d7bb2  push eax 
005d7bb3  push ebx 
005d7bb4  call dword ptr [edx + 0x64] 
005d7bb7  test eax, eax 
005d7bb9  jge 0x5d7bca 
005d7bbb  push 0x64 
005d7bbd  push 0x40d8e0 
005d7bc2  push ebx 
005d7bc3  push eax 
005d7bc4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d7bca  lea eax, [ebp - 0x30] 
005d7bcd  push eax 
005d7bce  lea ecx, [ebp - 0x2c] 
005d7bd1  push ecx 
005d7bd2  lea edx, [ebp - 0x28] 
005d7bd5  push edx 
005d7bd6  push 3 
005d7bd8  call dword ptr [0x5ea300] __vbaFreeObjList
005d7bde  mov ebx, dword ptr [0x5ea2d8] 
005d7be4  add esp, 0x10 
005d7be7  lea ecx, [ebp - 0x40] 
005d7bea  call ebx 
005d7bec  mov eax, dword ptr [esi] 
005d7bee  push 0 
005d7bf0  push 5 
005d7bf2  push esi 
005d7bf3  call dword ptr [eax + 0x360] 
005d7bf9  push eax 
005d7bfa  lea ecx, [ebp - 0x28] 
005d7bfd  push ecx 
005d7bfe  call edi 
005d7c00  push eax 
005d7c01  lea edx, [ebp - 0x40] 
005d7c04  push edx 
005d7c05  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d7c0b  add esp, 0x10 
005d7c0e  push eax 
005d7c0f  call dword ptr [0x5ea450] __vbaI2Var
005d7c15  mov cx, 0x37 
005d7c19  sub cx, ax 
005d7c1c  jo 0x5d7ea0 
005d7c22  movsx edx, cx 
005d7c25  mov dword ptr [ebp - 0x94], edx 
005d7c2b  fild dword ptr [ebp - 0x94] 
005d7c31  jmp 0x5d7e26 
005d7c36  movsx eax, word ptr [esi + 0x144] 
005d7c3d  mov ecx, dword ptr [ebp + 0x18] 
005d7c40  mov edi, dword ptr [0x5ea2cc] 
005d7c46  mov dword ptr [ebp - 0x98], eax 
005d7c4c  lea edx, [ebp - 0x60] 
005d7c4f  mov dword ptr [ebp - 0x60], 4 
005d7c56  fild dword ptr [ebp - 0x98] 
005d7c5c  fstp dword ptr [ebp - 0x9c] 
005d7c62  fld dword ptr [ecx] 
005d7c64  lea ecx, [ebp - 0x24] 
005d7c67  fsub dword ptr [ebp - 0x9c] 
005d7c6d  fstp dword ptr [ebp - 0x58] 
005d7c70  fnstsw ax 
005d7c72  test al, 0xd 
005d7c74  jne 0x5d7e9b 
005d7c7a  call edi 
005d7c7c  lea edx, [ebp - 0x24] 
005d7c7f  push edx 
005d7c80  lea eax, [ebp - 0x40] 
005d7c83  push eax 
005d7c84  mov dword ptr [ebp - 0x58], 0x19 
005d7c8b  mov dword ptr [ebp - 0x60], 0x8002 
005d7c92  call dword ptr [0x5ea3b0] __vbaVarAbs
005d7c98  push eax 
005d7c99  lea ecx, [ebp - 0x60] 
005d7c9c  push ecx 
005d7c9d  call dword ptr [0x5ea2ac] __vbaVarTstGt
005d7ca3  test ax, ax 
005d7ca6  je 0x5d7cdb 
005d7ca8  lea edx, [ebp - 0x24] 
005d7cab  push edx 
005d7cac  call dword ptr [0x5ea48c] __vbaR8Var
005d7cb2  sub esp, 8 
005d7cb5  fstp qword ptr [esp] 
005d7cb8  call dword ptr [0x5ea304] __vbaR8Sgn
005d7cbe  imul ax, ax, 0x19 
005d7cc2  jo 0x5d7ea0 
005d7cc8  lea edx, [ebp - 0x60] 
005d7ccb  lea ecx, [ebp - 0x24] 
005d7cce  mov word ptr [ebp - 0x58], ax 
005d7cd2  mov dword ptr [ebp - 0x60], 2 
005d7cd9  call edi 
005d7cdb  lea eax, [ebp - 0x60] 
005d7cde  push eax 
005d7cdf  lea ecx, [ebp - 0x24] 
005d7ce2  push ecx 
005d7ce3  lea edx, [ebp - 0x40] 
005d7ce6  push edx 
005d7ce7  mov dword ptr [ebp - 0x58], 0x2b 
005d7cee  mov dword ptr [ebp - 0x60], 2 
005d7cf5  call dword ptr [0x5ea2a8] __vbaVarSub
005d7cfb  push eax 
005d7cfc  call dword ptr [0x5ea450] __vbaI2Var
005d7d02  mov edx, dword ptr [ebp - 0x6c] 
005d7d05  sub esp, 0x10 
005d7d08  mov word ptr [ebp - 0x68], ax 
005d7d0c  mov ecx, esp 
005d7d0e  mov eax, 2 
005d7d13  mov dword ptr [ecx], eax 
005d7d15  mov dword ptr [ebp - 0x70], eax 
005d7d18  mov eax, dword ptr [ebp - 0x68] 
005d7d1b  mov dword ptr [ecx + 4], edx 
005d7d1e  mov edx, dword ptr [ebp - 0x64] 
005d7d21  mov dword ptr [ecx + 8], eax 
005d7d24  mov eax, dword ptr [esi] 
005d7d26  push 5 
005d7d28  push esi 
005d7d29  mov dword ptr [ecx + 0xc], edx 
005d7d2c  call dword ptr [eax + 0x360] 
005d7d32  mov edi, dword ptr [0x5ea358] 
005d7d38  push eax 
005d7d39  lea ecx, [ebp - 0x28] 
005d7d3c  push ecx 
005d7d3d  call edi 
005d7d3f  push eax 
005d7d40  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d7d46  lea ecx, [ebp - 0x28] 
005d7d49  call dword ptr [0x5ea514] __vbaFreeObj
005d7d4f  mov edx, dword ptr [esi] 
005d7d51  push esi 
005d7d52  call dword ptr [edx + 0x304] 
005d7d58  push eax 
005d7d59  lea eax, [ebp - 0x30] 
005d7d5c  push eax 
005d7d5d  call edi 
005d7d5f  mov edx, dword ptr [eax] 
005d7d61  mov ecx, dword ptr [esi] 
005d7d63  push 0x41138c 
005d7d68  push ebx 
005d7d69  push 0xe 
005d7d6b  push esi 
005d7d6c  mov dword ptr [ebp - 0x74], eax 
005d7d6f  mov dword ptr [ebp - 0xa0], edx 
005d7d75  call dword ptr [ecx + 0x360] 
005d7d7b  push eax 
005d7d7c  lea edx, [ebp - 0x28] 
005d7d7f  push edx 
005d7d80  call edi 
005d7d82  push eax 
005d7d83  lea eax, [ebp - 0x40] 
005d7d86  push eax 
005d7d87  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d7d8d  add esp, 0x10 
005d7d90  push eax 
005d7d91  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d7d97  push eax 
005d7d98  lea ecx, [ebp - 0x2c] 
005d7d9b  push ecx 
005d7d9c  call edi 
005d7d9e  mov ebx, dword ptr [ebp - 0x74] 
005d7da1  mov edx, dword ptr [ebp - 0xa0] 
005d7da7  push eax 
005d7da8  push ebx 
005d7da9  call dword ptr [edx + 0x64] 
005d7dac  test eax, eax 
005d7dae  jge 0x5d7dbf 
005d7db0  push 0x64 
005d7db2  push 0x40d8e0 
005d7db7  push ebx 
005d7db8  push eax 
005d7db9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d7dbf  lea eax, [ebp - 0x30] 
005d7dc2  push eax 
005d7dc3  lea ecx, [ebp - 0x2c] 
005d7dc6  push ecx 
005d7dc7  lea edx, [ebp - 0x28] 
005d7dca  push edx 
005d7dcb  push 3 
005d7dcd  call dword ptr [0x5ea300] __vbaFreeObjList
005d7dd3  mov ebx, dword ptr [0x5ea2d8] 
005d7dd9  add esp, 0x10 
005d7ddc  lea ecx, [ebp - 0x40] 
005d7ddf  call ebx 
005d7de1  mov eax, dword ptr [esi] 
005d7de3  push 0 
005d7de5  push 5 
005d7de7  push esi 
005d7de8  call dword ptr [eax + 0x360] 
005d7dee  push eax 
005d7def  lea ecx, [ebp - 0x28] 
005d7df2  push ecx 
005d7df3  call edi 
005d7df5  push eax 
005d7df6  lea edx, [ebp - 0x40] 
005d7df9  push edx 
005d7dfa  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d7e00  add esp, 0x10 
005d7e03  push eax 
005d7e04  call dword ptr [0x5ea450] __vbaI2Var
005d7e0a  mov cx, 0x2b 
005d7e0e  sub cx, ax 
005d7e11  jo 0x5d7ea0 
005d7e17  movsx edx, cx 
005d7e1a  mov dword ptr [ebp - 0xa4], edx 
005d7e20  fild dword ptr [ebp - 0xa4] 
005d7e26  lea ecx, [ebp - 0x28] 
005d7e29  fstp dword ptr [esi + 0x188] 
005d7e2f  call dword ptr [0x5ea514] __vbaFreeObj
005d7e35  lea ecx, [ebp - 0x40] 
005d7e38  call ebx 
005d7e3a  xor ebx, ebx 
005d7e3c  mov dword ptr [ebp - 4], ebx 
005d7e3f  wait  
005d7e40  push 0x5d7e7c 
005d7e45  jmp 0x5d7e72 
005d7e47  lea eax, [ebp - 0x30] 
005d7e4a  push eax 
005d7e4b  lea ecx, [ebp - 0x2c] 
005d7e4e  push ecx 
005d7e4f  lea edx, [ebp - 0x28] 
005d7e52  push edx 
005d7e53  push 3 
005d7e55  call dword ptr [0x5ea300] __vbaFreeObjList
005d7e5b  add esp, 0x10 
005d7e5e  lea eax, [ebp - 0x50] 
005d7e61  push eax 
005d7e62  lea ecx, [ebp - 0x40] 
005d7e65  push ecx 
005d7e66  push 2 
005d7e68  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d7e6e  add esp, 0xc 
005d7e71  ret  
005d7e72  lea ecx, [ebp - 0x24] 
005d7e75  jmp dword ptr [0x5ea2d8] __vbaFreeVar
005d7e7b  ret  
005d7e7c  mov eax, dword ptr [ebp + 8] 
005d7e7f  mov edx, dword ptr [eax] 
005d7e81  push eax 
005d7e82  call dword ptr [edx + 8] 
005d7e85  mov ecx, dword ptr [ebp - 0x14] 
005d7e88  mov eax, dword ptr [ebp - 4] 
005d7e8b  pop edi 
005d7e8c  pop esi 
005d7e8d  mov dword ptr fs:[0], ecx 
005d7e94  pop ebx 
005d7e95  mov esp, ebp 
005d7e97  pop ebp 
005d7e98  ret 0x14 
005d7e9b  jmp 0x40237c 
005d7ea0  call dword ptr [0x5ea458] __vbaErrorOverflow
005d7ea6  nop  
005d7ea7  nop  
005d7ea8  nop  
005d7ea9  nop  
005d7eaa  nop  
005d7eab  nop  
005d7eac  nop  
005d7ead  nop  
005d7eae  nop  
005d7eaf  nop  
