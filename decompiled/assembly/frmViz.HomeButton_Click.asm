005d3de0  push ebp 
005d3de1  mov ebp, esp 
005d3de3  sub esp, 0xc 
005d3de6  push 0x402376 
005d3deb  mov eax, dword ptr fs:[0] 
005d3df1  push eax 
005d3df2  mov dword ptr fs:[0], esp 
005d3df9  sub esp, 0x48 
005d3dfc  push ebx 
005d3dfd  push esi 
005d3dfe  push edi 
005d3dff  mov edi, dword ptr [ebp + 8] 
005d3e02  mov eax, edi 
005d3e04  and edi, 0xfffffffe 
005d3e07  mov ecx, dword ptr [edi] 
005d3e09  mov dword ptr [ebp - 0xc], esp 
005d3e0c  and eax, 1 
005d3e0f  mov dword ptr [ebp - 8], 0x402178 
005d3e16  push edi 
005d3e17  mov dword ptr [ebp - 4], eax 
005d3e1a  mov dword ptr [ebp + 8], edi 
005d3e1d  call dword ptr [ecx + 4] 
005d3e20  xor ebx, ebx 
005d3e22  push 0x5e017c 
005d3e27  lea edx, [ebp - 0x3c] 
005d3e2a  mov dword ptr [ebp - 0x3c], ebx 
005d3e2d  push edx 
005d3e2e  mov dword ptr [ebp - 0x18], ebx 
005d3e31  mov dword ptr [ebp - 0x1c], ebx 
005d3e34  mov dword ptr [ebp - 0x2c], ebx 
005d3e37  mov dword ptr [ebp - 0x4c], ebx 
005d3e3a  mov dword ptr [ebp - 0x34], 1 
005d3e41  mov dword ptr [ebp - 0x3c], 0x8002 
005d3e48  call dword ptr [0x5ea3c0] __vbaVarTstEq
005d3e4e  test ax, ax 
005d3e51  je 0x5d3e78 
005d3e53  mov edx, 0x413248 
005d3e58  lea ecx, [ebp - 0x18] 
005d3e5b  call dword ptr [0x5ea474] __vbaStrCopy
005d3e61  lea eax, [ebp - 0x18] 
005d3e64  push eax 
005d3e65  call 0x5b0550 
005d3e6a  lea ecx, [ebp - 0x18] 
005d3e6d  call dword ptr [0x5ea510] __vbaFreeStr
005d3e73  jmp 0x5d3f97 
005d3e78  cmp dword ptr [0x5e0574], ebx 
005d3e7e  jne 0x5d3e90 
005d3e80  push 0x5e0574 
005d3e85  push 0x402f1c 
005d3e8a  call dword ptr [0x5ea460] __vbaNew2
005d3e90  mov esi, dword ptr [0x5e0574] 
005d3e96  mov edx, 0x5e0468 
005d3e9b  lea ecx, [ebp - 0x2c] 
005d3e9e  call dword ptr [0x5ea4d0] __vbaVarCopy
005d3ea4  mov ecx, dword ptr [esi] 
005d3ea6  lea edx, [ebp - 0x2c] 
005d3ea9  push edx 
005d3eaa  push esi 
005d3eab  call dword ptr [ecx + 0x6fc] 
005d3eb1  cmp eax, ebx 
005d3eb3  jge 0x5d3ec7 
005d3eb5  push 0x6fc 
005d3eba  push 0x40cbb8 
005d3ebf  push esi 
005d3ec0  push eax 
005d3ec1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d3ec7  lea ecx, [ebp - 0x2c] 
005d3eca  call dword ptr [0x5ea2d8] __vbaFreeVar
005d3ed0  mov eax, dword ptr [0x5e0588] 
005d3ed5  test eax, eax 
005d3ed7  mov ebx, 2 
005d3edc  mov dword ptr [ebp - 0x34], 6 
005d3ee3  mov dword ptr [ebp - 0x3c], ebx 
005d3ee6  mov esi, 0xa 
005d3eeb  jne 0x5d3f02 
005d3eed  push 0x5e0588 
005d3ef2  push 0x4090f8 
005d3ef7  call dword ptr [0x5ea460] __vbaNew2
005d3efd  mov eax, dword ptr [0x5e0588] 
005d3f02  mov edx, dword ptr [ebp - 0x3c] 
005d3f05  sub esp, 0x10 
005d3f08  mov ecx, esp 
005d3f0a  mov dword ptr [ecx], edx 
005d3f0c  mov edx, dword ptr [ebp - 0x38] 
005d3f0f  mov dword ptr [ecx + 4], edx 
005d3f12  mov edx, dword ptr [ebp - 0x34] 
005d3f15  mov dword ptr [ecx + 8], edx 
005d3f18  mov edx, dword ptr [ebp - 0x30] 
005d3f1b  mov dword ptr [ecx + 0xc], edx 
005d3f1e  mov edx, dword ptr [ebp - 0x48] 
005d3f21  sub esp, 0x10 
005d3f24  mov ecx, esp 
005d3f26  mov dword ptr [ecx], ebx 
005d3f28  mov dword ptr [ecx + 4], edx 
005d3f2b  mov edx, dword ptr [ebp - 0x40] 
005d3f2e  push 2 
005d3f30  mov dword ptr [ecx + 8], esi 
005d3f33  push 5 
005d3f35  mov dword ptr [ecx + 0xc], edx 
005d3f38  mov ecx, dword ptr [eax] 
005d3f3a  push eax 
005d3f3b  call dword ptr [ecx + 0x34c] 
005d3f41  mov esi, dword ptr [0x5ea358] 
005d3f47  push eax 
005d3f48  lea edx, [ebp - 0x1c] 
005d3f4b  push edx 
005d3f4c  call esi 
005d3f4e  push eax 
005d3f4f  call dword ptr [0x5ea2e4] __vbaLateIdCall
005d3f55  mov ebx, dword ptr [0x5ea514] 
005d3f5b  add esp, 0x2c 
005d3f5e  lea ecx, [ebp - 0x1c] 
005d3f61  call ebx 
005d3f63  mov eax, dword ptr [edi] 
005d3f65  push edi 
005d3f66  call dword ptr [eax + 0x30c] 
005d3f6c  push eax 
005d3f6d  lea ecx, [ebp - 0x1c] 
005d3f70  push ecx 
005d3f71  call esi 
005d3f73  mov esi, eax 
005d3f75  mov edx, dword ptr [esi] 
005d3f77  push 0 
005d3f79  push esi 
005d3f7a  call dword ptr [edx + 0x5c] 
005d3f7d  test eax, eax 
005d3f7f  jge 0x5d3f90 
005d3f81  push 0x5c 
005d3f83  push 0x40e0fc 
005d3f88  push esi 
005d3f89  push eax 
005d3f8a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d3f90  lea ecx, [ebp - 0x1c] 
005d3f93  call ebx 
005d3f95  xor ebx, ebx 
005d3f97  mov dword ptr [ebp - 4], ebx 
005d3f9a  push 0x5d3fbe 
005d3f9f  jmp 0x5d3fbd 
005d3fa1  lea ecx, [ebp - 0x18] 
005d3fa4  call dword ptr [0x5ea510] __vbaFreeStr
005d3faa  lea ecx, [ebp - 0x1c] 
005d3fad  call dword ptr [0x5ea514] __vbaFreeObj
005d3fb3  lea ecx, [ebp - 0x2c] 
005d3fb6  call dword ptr [0x5ea2d8] __vbaFreeVar
005d3fbc  ret  
005d3fbd  ret  
005d3fbe  mov eax, dword ptr [ebp + 8] 
005d3fc1  mov ecx, dword ptr [eax] 
005d3fc3  push eax 
005d3fc4  call dword ptr [ecx + 8] 
005d3fc7  mov ecx, dword ptr [ebp - 0x14] 
005d3fca  mov eax, dword ptr [ebp - 4] 
005d3fcd  pop edi 
005d3fce  pop esi 
005d3fcf  mov dword ptr fs:[0], ecx 
005d3fd6  pop ebx 
005d3fd7  mov esp, ebp 
005d3fd9  pop ebp 
005d3fda  ret 4 
005d3fdd  nop  
005d3fde  nop  
005d3fdf  nop  
