00559e20  push ebp 
00559e21  mov ebp, esp 
00559e23  sub esp, 0xc 
00559e26  push 0x402376 
00559e2b  mov eax, dword ptr fs:[0] 
00559e31  push eax 
00559e32  mov dword ptr fs:[0], esp 
00559e39  sub esp, 0x18 
00559e3c  push ebx 
00559e3d  push esi 
00559e3e  mov esi, dword ptr [ebp + 8] 
00559e41  push edi 
00559e42  mov eax, esi 
00559e44  and esi, 0xfffffffe 
00559e47  mov ecx, dword ptr [esi] 
00559e49  mov dword ptr [ebp - 0xc], esp 
00559e4c  and eax, 1 
00559e4f  mov dword ptr [ebp - 8], 0x401150 
00559e56  push esi 
00559e57  mov dword ptr [ebp - 4], eax 
00559e5a  mov dword ptr [ebp + 8], esi 
00559e5d  call dword ptr [ecx + 4] 
00559e60  mov edx, dword ptr [0x5e0284] 
00559e66  push edx 
00559e67  xor ebx, ebx 
00559e69  push 0x40e130 
00559e6e  mov dword ptr [ebp - 0x18], ebx 
00559e71  mov dword ptr [ebp - 0x1c], ebx 
00559e74  call dword ptr [0x5ea3bc] __vbaStrCmp
00559e7a  test eax, eax 
00559e7c  je 0x559f21 
00559e82  mov eax, dword ptr [esi] 
00559e84  push esi 
00559e85  call dword ptr [eax + 0x30c] 
00559e8b  push eax 
00559e8c  lea ecx, [ebp - 0x1c] 
00559e8f  push ecx 
00559e90  call dword ptr [0x5ea358] __vbaObjSet
00559e96  mov edi, eax 
00559e98  mov ebx, dword ptr [edi] 
00559e9a  push 1 
00559e9c  call dword ptr [0x5ea2b8] __vbaStrI2
00559ea2  mov edx, eax 
00559ea4  lea ecx, [ebp - 0x18] 
00559ea7  call dword ptr [0x5ea4e8] __vbaStrMove
00559ead  push eax 
00559eae  push edi 
00559eaf  call dword ptr [ebx + 0x74] 
00559eb2  xor ebx, ebx 
00559eb4  cmp eax, ebx 
00559eb6  jge 0x559ec7 
00559eb8  push 0x74 
00559eba  push 0x40e0fc 
00559ebf  push edi 
00559ec0  push eax 
00559ec1  call dword ptr [0x5ea324] __vbaHresultCheckObj
00559ec7  lea ecx, [ebp - 0x18] 
00559eca  call dword ptr [0x5ea510] __vbaFreeStr
00559ed0  mov edi, dword ptr [0x5ea514] 
00559ed6  lea ecx, [ebp - 0x1c] 
00559ed9  call edi 
00559edb  mov edx, dword ptr [esi] 
00559edd  push esi 
00559ede  call dword ptr [edx + 0x30c] 
00559ee4  push eax 
00559ee5  lea eax, [ebp - 0x1c] 
00559ee8  push eax 
00559ee9  call dword ptr [0x5ea358] __vbaObjSet
00559eef  mov esi, eax 
00559ef1  mov ecx, dword ptr [esi] 
00559ef3  push -1 
00559ef5  push esi 
00559ef6  call dword ptr [ecx + 0x5c] 
00559ef9  cmp eax, ebx 
00559efb  jge 0x559f0c 
00559efd  push 0x5c 
00559eff  push 0x40e0fc 
00559f04  push esi 
00559f05  push eax 
00559f06  call dword ptr [0x5ea324] __vbaHresultCheckObj
00559f0c  lea ecx, [ebp - 0x1c] 
00559f0f  call edi 
00559f11  mov edx, 0x40e130 
00559f16  mov ecx, 0x5e0284 
00559f1b  call dword ptr [0x5ea474] __vbaStrCopy
00559f21  mov dword ptr [ebp - 4], ebx 
00559f24  push 0x559f3f 
00559f29  jmp 0x559f3e 
00559f2b  lea ecx, [ebp - 0x18] 
00559f2e  call dword ptr [0x5ea510] __vbaFreeStr
00559f34  lea ecx, [ebp - 0x1c] 
00559f37  call dword ptr [0x5ea514] __vbaFreeObj
00559f3d  ret  
00559f3e  ret  
00559f3f  mov eax, dword ptr [ebp + 8] 
00559f42  mov edx, dword ptr [eax] 
00559f44  push eax 
00559f45  call dword ptr [edx + 8] 
00559f48  mov ecx, dword ptr [ebp - 0x14] 
00559f4b  mov eax, dword ptr [ebp - 4] 
00559f4e  pop edi 
00559f4f  pop esi 
00559f50  mov dword ptr fs:[0], ecx 
00559f57  pop ebx 
00559f58  mov esp, ebp 
00559f5a  pop ebp 
00559f5b  ret 0x14 
00559f5e  nop  
00559f5f  nop  
