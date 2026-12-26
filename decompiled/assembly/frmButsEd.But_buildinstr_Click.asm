00559b60  push ebp 
00559b61  mov ebp, esp 
00559b63  sub esp, 0xc 
00559b66  push 0x402376 
00559b6b  mov eax, dword ptr fs:[0] 
00559b71  push eax 
00559b72  mov dword ptr fs:[0], esp 
00559b79  sub esp, 0x38 
00559b7c  push ebx 
00559b7d  push esi 
00559b7e  mov esi, dword ptr [ebp + 8] 
00559b81  push edi 
00559b82  mov eax, esi 
00559b84  and esi, 0xfffffffe 
00559b87  mov ecx, dword ptr [esi] 
00559b89  mov dword ptr [ebp - 0xc], esp 
00559b8c  and eax, 1 
00559b8f  mov dword ptr [ebp - 8], 0x401140 
00559b96  push esi 
00559b97  mov dword ptr [ebp - 4], eax 
00559b9a  mov dword ptr [ebp + 8], esi 
00559b9d  call dword ptr [ecx + 4] 
00559ba0  xor edi, edi 
00559ba2  push 0x5e017c 
00559ba7  lea edx, [ebp - 0x3c] 
00559baa  mov dword ptr [ebp - 0x3c], edi 
00559bad  push edx 
00559bae  mov dword ptr [ebp - 0x18], edi 
00559bb1  mov dword ptr [ebp - 0x1c], edi 
00559bb4  mov dword ptr [ebp - 0x2c], edi 
00559bb7  mov dword ptr [ebp - 0x34], 1 
00559bbe  mov dword ptr [ebp - 0x3c], 0x8002 
00559bc5  call dword ptr [0x5ea3c0] __vbaVarTstEq
00559bcb  test ax, ax 
00559bce  je 0x559bf5 
00559bd0  mov edx, 0x40e120 
00559bd5  lea ecx, [ebp - 0x18] 
00559bd8  call dword ptr [0x5ea474] __vbaStrCopy
00559bde  lea eax, [ebp - 0x18] 
00559be1  push eax 
00559be2  call 0x5b0550 
00559be7  lea ecx, [ebp - 0x18] 
00559bea  call dword ptr [0x5ea510] __vbaFreeStr
00559bf0  jmp 0x559dd1 
00559bf5  call 0x5abb80 
00559bfa  mov eax, dword ptr [0x5e0574] 
00559bff  cmp eax, edi 
00559c01  jne 0x559c18 
00559c03  push 0x5e0574 
00559c08  push 0x402f1c 
00559c0d  call dword ptr [0x5ea460] __vbaNew2
00559c13  mov eax, dword ptr [0x5e0574] 
00559c18  mov ecx, dword ptr [eax] 
00559c1a  push edi 
00559c1b  push 8 
00559c1d  push eax 
00559c1e  call dword ptr [ecx + 0x2fc] 
00559c24  mov ebx, dword ptr [0x5ea358] 
00559c2a  push eax 
00559c2b  lea edx, [ebp - 0x1c] 
00559c2e  push edx 
00559c2f  call ebx 
00559c31  push eax 
00559c32  call dword ptr [0x5ea2e4] __vbaLateIdCall
00559c38  add esp, 0xc 
00559c3b  lea ecx, [ebp - 0x1c] 
00559c3e  call dword ptr [0x5ea514] __vbaFreeObj
00559c44  cmp dword ptr [0x5e0574], edi 
00559c4a  jne 0x559c5c 
00559c4c  push 0x5e0574 
00559c51  push 0x402f1c 
00559c56  call dword ptr [0x5ea460] __vbaNew2
00559c5c  mov edi, dword ptr [0x5e0574] 
00559c62  mov edx, 0x5e0338 
00559c67  lea ecx, [ebp - 0x2c] 
00559c6a  call dword ptr [0x5ea4d0] __vbaVarCopy
00559c70  mov eax, dword ptr [edi] 
00559c72  lea ecx, [ebp - 0x2c] 
00559c75  push ecx 
00559c76  push edi 
00559c77  call dword ptr [eax + 0x6fc] 
00559c7d  test eax, eax 
00559c7f  jge 0x559c93 
00559c81  push 0x6fc 
00559c86  push 0x40cbb8 
00559c8b  push edi 
00559c8c  push eax 
00559c8d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00559c93  lea ecx, [ebp - 0x2c] 
00559c96  call dword ptr [0x5ea2d8] __vbaFreeVar
00559c9c  mov edx, dword ptr [esi] 
00559c9e  push esi 
00559c9f  call dword ptr [edx + 0x30c] 
00559ca5  push eax 
00559ca6  lea eax, [ebp - 0x1c] 
00559ca9  push eax 
00559caa  call ebx 
00559cac  mov edi, eax 
00559cae  mov ebx, dword ptr [edi] 
00559cb0  push 0 
00559cb2  call dword ptr [0x5ea2b8] __vbaStrI2
00559cb8  mov edx, eax 
00559cba  lea ecx, [ebp - 0x18] 
00559cbd  call dword ptr [0x5ea4e8] __vbaStrMove
00559cc3  push eax 
00559cc4  push edi 
00559cc5  call dword ptr [ebx + 0x74] 
00559cc8  test eax, eax 
00559cca  jge 0x559cdb 
00559ccc  push 0x74 
00559cce  push 0x40e0fc 
00559cd3  push edi 
00559cd4  push eax 
00559cd5  call dword ptr [0x5ea324] __vbaHresultCheckObj
00559cdb  lea ecx, [ebp - 0x18] 
00559cde  call dword ptr [0x5ea510] __vbaFreeStr
00559ce4  lea ecx, [ebp - 0x1c] 
00559ce7  call dword ptr [0x5ea514] __vbaFreeObj
00559ced  mov ecx, dword ptr [esi] 
00559cef  push esi 
00559cf0  call dword ptr [ecx + 0x30c] 
00559cf6  mov ebx, dword ptr [0x5ea358] 
00559cfc  push eax 
00559cfd  lea edx, [ebp - 0x1c] 
00559d00  push edx 
00559d01  call ebx 
00559d03  mov edi, eax 
00559d05  mov eax, dword ptr [edi] 
00559d07  push -1 
00559d09  push edi 
00559d0a  call dword ptr [eax + 0x5c] 
00559d0d  test eax, eax 
00559d0f  jge 0x559d20 
00559d11  push 0x5c 
00559d13  push 0x40e0fc 
00559d18  push edi 
00559d19  push eax 
00559d1a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00559d20  lea ecx, [ebp - 0x1c] 
00559d23  call dword ptr [0x5ea514] __vbaFreeObj
00559d29  mov ecx, dword ptr [esi] 
00559d2b  push esi 
00559d2c  call dword ptr [ecx + 0x314] 
00559d32  push eax 
00559d33  lea edx, [ebp - 0x1c] 
00559d36  push edx 
00559d37  call ebx 
00559d39  mov edi, eax 
00559d3b  mov eax, dword ptr [edi] 
00559d3d  push 0 
00559d3f  push edi 
00559d40  call dword ptr [eax + 0x5c] 
00559d43  test eax, eax 
00559d45  jge 0x559d56 
00559d47  push 0x5c 
00559d49  push 0x40e0fc 
00559d4e  push edi 
00559d4f  push eax 
00559d50  call dword ptr [0x5ea324] __vbaHresultCheckObj
00559d56  lea ecx, [ebp - 0x1c] 
00559d59  call dword ptr [0x5ea514] __vbaFreeObj
00559d5f  mov ecx, dword ptr [esi] 
00559d61  push esi 
00559d62  call dword ptr [ecx + 0x378] 
00559d68  push eax 
00559d69  lea edx, [ebp - 0x1c] 
00559d6c  push edx 
00559d6d  call ebx 
00559d6f  mov edi, eax 
00559d71  mov eax, dword ptr [edi] 
00559d73  push 0 
00559d75  push edi 
00559d76  call dword ptr [eax + 0x5c] 
00559d79  test eax, eax 
00559d7b  jge 0x559d8c 
00559d7d  push 0x5c 
00559d7f  push 0x40e0fc 
00559d84  push edi 
00559d85  push eax 
00559d86  call dword ptr [0x5ea324] __vbaHresultCheckObj
00559d8c  mov edi, dword ptr [0x5ea514] 
00559d92  lea ecx, [ebp - 0x1c] 
00559d95  call edi 
00559d97  mov ecx, dword ptr [esi] 
00559d99  push esi 
00559d9a  call dword ptr [ecx + 0x330] 
00559da0  push eax 
00559da1  lea edx, [ebp - 0x1c] 
00559da4  push edx 
00559da5  call ebx 
00559da7  mov esi, eax 
00559da9  mov eax, dword ptr [esi] 
00559dab  push 0 
00559dad  push esi 
00559dae  call dword ptr [eax + 0x84] 
00559db4  test eax, eax 
00559db6  jge 0x559dca 
00559db8  push 0x84 
00559dbd  push 0x40c980 
00559dc2  push esi 
00559dc3  push eax 
00559dc4  call dword ptr [0x5ea324] __vbaHresultCheckObj
00559dca  lea ecx, [ebp - 0x1c] 
00559dcd  call edi 
00559dcf  xor edi, edi 
00559dd1  mov dword ptr [ebp - 4], edi 
00559dd4  push 0x559df8 
00559dd9  jmp 0x559df7 
00559ddb  lea ecx, [ebp - 0x18] 
00559dde  call dword ptr [0x5ea510] __vbaFreeStr
00559de4  lea ecx, [ebp - 0x1c] 
00559de7  call dword ptr [0x5ea514] __vbaFreeObj
00559ded  lea ecx, [ebp - 0x2c] 
00559df0  call dword ptr [0x5ea2d8] __vbaFreeVar
00559df6  ret  
00559df7  ret  
00559df8  mov eax, dword ptr [ebp + 8] 
00559dfb  mov ecx, dword ptr [eax] 
00559dfd  push eax 
00559dfe  call dword ptr [ecx + 8] 
00559e01  mov ecx, dword ptr [ebp - 0x14] 
00559e04  mov eax, dword ptr [ebp - 4] 
00559e07  pop edi 
00559e08  pop esi 
00559e09  mov dword ptr fs:[0], ecx 
00559e10  pop ebx 
00559e11  mov esp, ebp 
00559e13  pop ebp 
00559e14  ret 4 
00559e17  nop  
00559e18  nop  
00559e19  nop  
00559e1a  nop  
00559e1b  nop  
00559e1c  nop  
00559e1d  nop  
00559e1e  nop  
00559e1f  nop  
