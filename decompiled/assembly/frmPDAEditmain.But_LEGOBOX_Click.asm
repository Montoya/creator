00595cf0  push ebp 
00595cf1  mov ebp, esp 
00595cf3  sub esp, 0xc 
00595cf6  push 0x402376 
00595cfb  mov eax, dword ptr fs:[0] 
00595d01  push eax 
00595d02  mov dword ptr fs:[0], esp 
00595d09  sub esp, 0x3c 
00595d0c  push ebx 
00595d0d  push esi 
00595d0e  mov esi, dword ptr [ebp + 8] 
00595d11  push edi 
00595d12  mov eax, esi 
00595d14  and esi, 0xfffffffe 
00595d17  mov ecx, dword ptr [esi] 
00595d19  mov dword ptr [ebp - 0xc], esp 
00595d1c  and eax, 1 
00595d1f  mov dword ptr [ebp - 8], 0x4018f8 
00595d26  push esi 
00595d27  mov dword ptr [ebp - 4], eax 
00595d2a  mov dword ptr [ebp + 8], esi 
00595d2d  call dword ptr [ecx + 4] 
00595d30  xor edi, edi 
00595d32  push 0x5e017c 
00595d37  lea edx, [ebp - 0x3c] 
00595d3a  mov dword ptr [ebp - 0x3c], edi 
00595d3d  push edx 
00595d3e  mov dword ptr [ebp - 0x18], edi 
00595d41  mov dword ptr [ebp - 0x1c], edi 
00595d44  mov dword ptr [ebp - 0x2c], edi 
00595d47  mov dword ptr [ebp - 0x40], edi 
00595d4a  mov dword ptr [ebp - 0x34], 1 
00595d51  mov dword ptr [ebp - 0x3c], 0x8002 
00595d58  call dword ptr [0x5ea3c0] __vbaVarTstEq
00595d5e  test ax, ax 
00595d61  je 0x595d8e 
00595d63  mov edx, 0x4108e0 
00595d68  lea ecx, [ebp - 0x18] 
00595d6b  call dword ptr [0x5ea474] __vbaStrCopy
00595d71  lea eax, [ebp - 0x18] 
00595d74  push eax 
00595d75  call 0x5b0550 
00595d7a  lea ecx, [ebp - 0x18] 
00595d7d  call dword ptr [0x5ea510] __vbaFreeStr
00595d83  mov ebx, dword ptr [0x5ea358] 
00595d89  jmp 0x595f0f 
00595d8e  cmp dword ptr [0x5e0574], edi 
00595d94  jne 0x595da6 
00595d96  push 0x5e0574 
00595d9b  push 0x402f1c 
00595da0  call dword ptr [0x5ea460] __vbaNew2
00595da6  mov ebx, dword ptr [0x5ea4d0] 
00595dac  mov edi, dword ptr [0x5e0574] 
00595db2  mov edx, 0x5e0518 
00595db7  lea ecx, [ebp - 0x2c] 
00595dba  call ebx 
00595dbc  mov ecx, dword ptr [edi] 
00595dbe  lea edx, [ebp - 0x2c] 
00595dc1  push edx 
00595dc2  push edi 
00595dc3  call dword ptr [ecx + 0x6fc] 
00595dc9  test eax, eax 
00595dcb  jge 0x595ddf 
00595dcd  push 0x6fc 
00595dd2  push 0x40cbb8 
00595dd7  push edi 
00595dd8  push eax 
00595dd9  call dword ptr [0x5ea324] __vbaHresultCheckObj
00595ddf  mov edi, dword ptr [0x5ea2d8] 
00595de5  lea ecx, [ebp - 0x2c] 
00595de8  call edi 
00595dea  lea eax, [ebp - 0x2c] 
00595ded  push eax 
00595dee  call 0x5bc2b0 
00595df3  lea ecx, [ebp - 0x2c] 
00595df6  call edi 
00595df8  cmp word ptr [0x5e072c], 0 
00595e00  jne 0x595e0b 
00595e02  mov word ptr [0x5e072c], 1 
00595e0b  mov ecx, dword ptr [0x5e072c] 
00595e11  lea edx, [ebp - 0x40] 
00595e14  push edx 
00595e15  lea eax, [ebp - 0x2c] 
00595e18  push eax 
00595e19  mov dword ptr [ebp - 0x40], ecx 
00595e1c  call 0x5bc4d0 
00595e21  lea ecx, [ebp - 0x2c] 
00595e24  call edi 
00595e26  mov ecx, dword ptr [0x5e0730] 
00595e2c  push ecx 
00595e2d  push 0x40e250 
00595e32  call dword ptr [0x5ea3bc] __vbaStrCmp
00595e38  test eax, eax 
00595e3a  jne 0x595e4c 
00595e3c  mov edx, 0x4108c4 
00595e41  mov ecx, 0x5e0730 
00595e46  call dword ptr [0x5ea474] __vbaStrCopy
00595e4c  mov edx, dword ptr [0x5e0730] 
00595e52  mov dword ptr [ebp - 0x34], edx 
00595e55  lea edx, [ebp - 0x3c] 
00595e58  mov ecx, 0x5e014c 
00595e5d  mov dword ptr [ebp - 0x3c], 8 
00595e64  call ebx 
00595e66  mov edx, 0x4108f0 
00595e6b  lea ecx, [ebp - 0x18] 
00595e6e  call dword ptr [0x5ea474] __vbaStrCopy
00595e74  lea eax, [ebp - 0x18] 
00595e77  push eax 
00595e78  lea ecx, [ebp - 0x2c] 
00595e7b  push ecx 
00595e7c  call 0x5b8ac0 
00595e81  lea ecx, [ebp - 0x18] 
00595e84  call dword ptr [0x5ea510] __vbaFreeStr
00595e8a  lea ecx, [ebp - 0x2c] 
00595e8d  call edi 
00595e8f  mov edx, dword ptr [esi] 
00595e91  push esi 
00595e92  call dword ptr [edx + 0x308] 
00595e98  mov ebx, dword ptr [0x5ea358] 
00595e9e  push eax 
00595e9f  lea eax, [ebp - 0x1c] 
00595ea2  push eax 
00595ea3  call ebx 
00595ea5  mov edi, eax 
00595ea7  mov ecx, dword ptr [edi] 
00595ea9  push -1 
00595eab  push edi 
00595eac  call dword ptr [ecx + 0x9c] 
00595eb2  test eax, eax 
00595eb4  jge 0x595ec8 
00595eb6  push 0x9c 
00595ebb  push 0x4108fc 
00595ec0  push edi 
00595ec1  push eax 
00595ec2  call dword ptr [0x5ea324] __vbaHresultCheckObj
00595ec8  lea ecx, [ebp - 0x1c] 
00595ecb  call dword ptr [0x5ea514] __vbaFreeObj
00595ed1  mov edx, dword ptr [esi] 
00595ed3  push esi 
00595ed4  call dword ptr [edx + 0x30c] 
00595eda  push eax 
00595edb  lea eax, [ebp - 0x1c] 
00595ede  push eax 
00595edf  call ebx 
00595ee1  mov edi, eax 
00595ee3  mov ecx, dword ptr [edi] 
00595ee5  push -1 
00595ee7  push edi 
00595ee8  call dword ptr [ecx + 0x9c] 
00595eee  test eax, eax 
00595ef0  jge 0x595f04 
00595ef2  push 0x9c 
00595ef7  push 0x40d8e0 
00595efc  push edi 
00595efd  push eax 
00595efe  call dword ptr [0x5ea324] __vbaHresultCheckObj
00595f04  lea ecx, [ebp - 0x1c] 
00595f07  call dword ptr [0x5ea514] __vbaFreeObj
00595f0d  xor edi, edi 
00595f0f  mov edx, dword ptr [esi] 
00595f11  push esi 
00595f12  call dword ptr [edx + 0x368] 
00595f18  push eax 
00595f19  lea eax, [ebp - 0x1c] 
00595f1c  push eax 
00595f1d  call ebx 
00595f1f  mov esi, eax 
00595f21  mov ecx, dword ptr [esi] 
00595f23  push 0x410910 
00595f28  push esi 
00595f29  call dword ptr [ecx + 0xbc] 
00595f2f  cmp eax, edi 
00595f31  jge 0x595f45 
00595f33  push 0xbc 
00595f38  push 0x40c980 
00595f3d  push esi 
00595f3e  push eax 
00595f3f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00595f45  lea ecx, [ebp - 0x1c] 
00595f48  call dword ptr [0x5ea514] __vbaFreeObj
00595f4e  mov dword ptr [ebp - 4], edi 
00595f51  push 0x595f75 
00595f56  jmp 0x595f74 
00595f58  lea ecx, [ebp - 0x18] 
00595f5b  call dword ptr [0x5ea510] __vbaFreeStr
00595f61  lea ecx, [ebp - 0x1c] 
00595f64  call dword ptr [0x5ea514] __vbaFreeObj
00595f6a  lea ecx, [ebp - 0x2c] 
00595f6d  call dword ptr [0x5ea2d8] __vbaFreeVar
00595f73  ret  
00595f74  ret  
00595f75  mov eax, dword ptr [ebp + 8] 
00595f78  mov edx, dword ptr [eax] 
00595f7a  push eax 
00595f7b  call dword ptr [edx + 8] 
00595f7e  mov ecx, dword ptr [ebp - 0x14] 
00595f81  mov eax, dword ptr [ebp - 4] 
00595f84  pop edi 
00595f85  pop esi 
00595f86  mov dword ptr fs:[0], ecx 
00595f8d  pop ebx 
00595f8e  mov esp, ebp 
00595f90  pop ebp 
00595f91  ret 4 
00595f94  nop  
00595f95  nop  
00595f96  nop  
00595f97  nop  
00595f98  nop  
00595f99  nop  
00595f9a  nop  
00595f9b  nop  
00595f9c  nop  
00595f9d  nop  
00595f9e  nop  
00595f9f  nop  
