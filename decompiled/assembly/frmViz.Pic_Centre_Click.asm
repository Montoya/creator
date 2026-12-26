005d4cc0  push ebp 
005d4cc1  mov ebp, esp 
005d4cc3  sub esp, 0xc 
005d4cc6  push 0x402376 
005d4ccb  mov eax, dword ptr fs:[0] 
005d4cd1  push eax 
005d4cd2  mov dword ptr fs:[0], esp 
005d4cd9  sub esp, 0x48 
005d4cdc  mov eax, dword ptr [ebp + 8] 
005d4cdf  push ebx 
005d4ce0  push esi 
005d4ce1  push edi 
005d4ce2  mov ecx, eax 
005d4ce4  and eax, 0xfffffffe 
005d4ce7  mov edx, dword ptr [eax] 
005d4ce9  mov dword ptr [ebp - 0xc], esp 
005d4cec  and ecx, 1 
005d4cef  mov dword ptr [ebp - 8], 0x4021a8 
005d4cf6  push eax 
005d4cf7  mov dword ptr [ebp - 4], ecx 
005d4cfa  mov dword ptr [ebp + 8], eax 
005d4cfd  call dword ptr [edx + 4] 
005d4d00  xor ebx, ebx 
005d4d02  push 0x5e017c 
005d4d07  lea eax, [ebp - 0x3c] 
005d4d0a  mov dword ptr [ebp - 0x3c], ebx 
005d4d0d  push eax 
005d4d0e  mov dword ptr [ebp - 0x18], ebx 
005d4d11  mov dword ptr [ebp - 0x1c], ebx 
005d4d14  mov dword ptr [ebp - 0x2c], ebx 
005d4d17  mov dword ptr [ebp - 0x4c], ebx 
005d4d1a  mov dword ptr [ebp - 0x34], 1 
005d4d21  mov dword ptr [ebp - 0x3c], 0x8002 
005d4d28  call dword ptr [0x5ea3c0] __vbaVarTstEq
005d4d2e  test ax, ax 
005d4d31  je 0x5d4d58 
005d4d33  mov edx, 0x413268 
005d4d38  lea ecx, [ebp - 0x18] 
005d4d3b  call dword ptr [0x5ea474] __vbaStrCopy
005d4d41  lea ecx, [ebp - 0x18] 
005d4d44  push ecx 
005d4d45  call 0x5b0550 
005d4d4a  lea ecx, [ebp - 0x18] 
005d4d4d  call dword ptr [0x5ea510] __vbaFreeStr
005d4d53  jmp 0x5d4ebe 
005d4d58  mov eax, dword ptr [0x5e0574] 
005d4d5d  cmp eax, ebx 
005d4d5f  jne 0x5d4d76 
005d4d61  push 0x5e0574 
005d4d66  push 0x402f1c 
005d4d6b  call dword ptr [0x5ea460] __vbaNew2
005d4d71  mov eax, dword ptr [0x5e0574] 
005d4d76  mov edx, dword ptr [eax] 
005d4d78  push ebx 
005d4d79  push 8 
005d4d7b  push eax 
005d4d7c  call dword ptr [edx + 0x2fc] 
005d4d82  mov esi, dword ptr [0x5ea358] 
005d4d88  push eax 
005d4d89  lea eax, [ebp - 0x1c] 
005d4d8c  push eax 
005d4d8d  call esi 
005d4d8f  push eax 
005d4d90  call dword ptr [0x5ea2e4] __vbaLateIdCall
005d4d96  add esp, 0xc 
005d4d99  lea ecx, [ebp - 0x1c] 
005d4d9c  call dword ptr [0x5ea514] __vbaFreeObj
005d4da2  cmp dword ptr [0x5e0574], ebx 
005d4da8  jne 0x5d4dba 
005d4daa  push 0x5e0574 
005d4daf  push 0x402f1c 
005d4db4  call dword ptr [0x5ea460] __vbaNew2
005d4dba  mov edi, dword ptr [0x5e0574] 
005d4dc0  mov edx, 0x5e0478 
005d4dc5  lea ecx, [ebp - 0x2c] 
005d4dc8  call dword ptr [0x5ea4d0] __vbaVarCopy
005d4dce  mov ecx, dword ptr [edi] 
005d4dd0  lea edx, [ebp - 0x2c] 
005d4dd3  push edx 
005d4dd4  push edi 
005d4dd5  call dword ptr [ecx + 0x6fc] 
005d4ddb  cmp eax, ebx 
005d4ddd  jge 0x5d4df1 
005d4ddf  push 0x6fc 
005d4de4  push 0x40cbb8 
005d4de9  push edi 
005d4dea  push eax 
005d4deb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d4df1  lea ecx, [ebp - 0x2c] 
005d4df4  call dword ptr [0x5ea2d8] __vbaFreeVar
005d4dfa  mov eax, dword ptr [0x5e0588] 
005d4dff  test eax, eax 
005d4e01  mov ebx, 2 
005d4e06  mov dword ptr [ebp - 0x34], 6 
005d4e0d  mov dword ptr [ebp - 0x3c], ebx 
005d4e10  mov edi, 1 
005d4e15  jne 0x5d4e2c 
005d4e17  push 0x5e0588 
005d4e1c  push 0x4090f8 
005d4e21  call dword ptr [0x5ea460] __vbaNew2
005d4e27  mov eax, dword ptr [0x5e0588] 
005d4e2c  mov edx, dword ptr [ebp - 0x3c] 
005d4e2f  sub esp, 0x10 
005d4e32  mov ecx, esp 
005d4e34  mov dword ptr [ecx], edx 
005d4e36  mov edx, dword ptr [ebp - 0x38] 
005d4e39  mov dword ptr [ecx + 4], edx 
005d4e3c  mov edx, dword ptr [ebp - 0x34] 
005d4e3f  mov dword ptr [ecx + 8], edx 
005d4e42  mov edx, dword ptr [ebp - 0x30] 
005d4e45  mov dword ptr [ecx + 0xc], edx 
005d4e48  mov edx, dword ptr [ebp - 0x48] 
005d4e4b  sub esp, 0x10 
005d4e4e  mov ecx, esp 
005d4e50  mov dword ptr [ecx], ebx 
005d4e52  mov dword ptr [ecx + 4], edx 
005d4e55  mov edx, dword ptr [ebp - 0x40] 
005d4e58  push 2 
005d4e5a  mov dword ptr [ecx + 8], edi 
005d4e5d  push 5 
005d4e5f  mov dword ptr [ecx + 0xc], edx 
005d4e62  mov ecx, dword ptr [eax] 
005d4e64  push eax 
005d4e65  call dword ptr [ecx + 0x34c] 
005d4e6b  push eax 
005d4e6c  lea edx, [ebp - 0x1c] 
005d4e6f  push edx 
005d4e70  call esi 
005d4e72  push eax 
005d4e73  call dword ptr [0x5ea2e4] __vbaLateIdCall
005d4e79  mov edi, dword ptr [0x5ea514] 
005d4e7f  add esp, 0x2c 
005d4e82  lea ecx, [ebp - 0x1c] 
005d4e85  call edi 
005d4e87  mov eax, dword ptr [ebp + 8] 
005d4e8a  mov ecx, dword ptr [eax] 
005d4e8c  push eax 
005d4e8d  call dword ptr [ecx + 0x310] 
005d4e93  push eax 
005d4e94  lea edx, [ebp - 0x1c] 
005d4e97  push edx 
005d4e98  call esi 
005d4e9a  mov esi, eax 
005d4e9c  mov eax, dword ptr [esi] 
005d4e9e  push -1 
005d4ea0  push esi 
005d4ea1  call dword ptr [eax + 0x5c] 
005d4ea4  test eax, eax 
005d4ea6  jge 0x5d4eb7 
005d4ea8  push 0x5c 
005d4eaa  push 0x40e0fc 
005d4eaf  push esi 
005d4eb0  push eax 
005d4eb1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d4eb7  lea ecx, [ebp - 0x1c] 
005d4eba  call edi 
005d4ebc  xor ebx, ebx 
005d4ebe  mov dword ptr [ebp - 4], ebx 
005d4ec1  push 0x5d4ee5 
005d4ec6  jmp 0x5d4ee4 
005d4ec8  lea ecx, [ebp - 0x18] 
005d4ecb  call dword ptr [0x5ea510] __vbaFreeStr
005d4ed1  lea ecx, [ebp - 0x1c] 
005d4ed4  call dword ptr [0x5ea514] __vbaFreeObj
005d4eda  lea ecx, [ebp - 0x2c] 
005d4edd  call dword ptr [0x5ea2d8] __vbaFreeVar
005d4ee3  ret  
005d4ee4  ret  
005d4ee5  mov eax, dword ptr [ebp + 8] 
005d4ee8  mov ecx, dword ptr [eax] 
005d4eea  push eax 
005d4eeb  call dword ptr [ecx + 8] 
005d4eee  mov ecx, dword ptr [ebp - 0x14] 
005d4ef1  mov eax, dword ptr [ebp - 4] 
005d4ef4  pop edi 
005d4ef5  pop esi 
005d4ef6  mov dword ptr fs:[0], ecx 
005d4efd  pop ebx 
005d4efe  mov esp, ebp 
005d4f00  pop ebp 
005d4f01  ret 4 
005d4f04  nop  
005d4f05  nop  
005d4f06  nop  
005d4f07  nop  
005d4f08  nop  
005d4f09  nop  
005d4f0a  nop  
005d4f0b  nop  
005d4f0c  nop  
005d4f0d  nop  
005d4f0e  nop  
005d4f0f  nop  
