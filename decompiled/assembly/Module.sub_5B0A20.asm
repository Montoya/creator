005b0a20  push ebp 
005b0a21  mov ebp, esp 
005b0a23  sub esp, 8 
005b0a26  push 0x402376 
005b0a2b  mov eax, dword ptr fs:[0] 
005b0a31  push eax 
005b0a32  mov dword ptr fs:[0], esp 
005b0a39  sub esp, 0x20 
005b0a3c  push ebx 
005b0a3d  push esi 
005b0a3e  push edi 
005b0a3f  xor esi, esi 
005b0a41  mov dword ptr [ebp - 8], esp 
005b0a44  push 0x5e0324 
005b0a49  mov dword ptr [ebp - 4], 0x401e60 
005b0a50  mov dword ptr [ebp - 0x14], esi 
005b0a53  mov dword ptr [ebp - 0x18], esi 
005b0a56  mov dword ptr [ebp - 0x28], esi 
005b0a59  mov dword ptr [ebp - 0x2c], esi 
005b0a5c  call dword ptr [0x5ea4a0] __vbaI4Var
005b0a62  mov dword ptr [ebp - 0x20], eax 
005b0a65  mov eax, dword ptr [0x5e0628] 
005b0a6a  cmp eax, esi 
005b0a6c  mov dword ptr [ebp - 0x28], 3 
005b0a73  jne 0x5b0a8a 
005b0a75  push 0x5e0628 
005b0a7a  push 0x402d6c 
005b0a7f  call dword ptr [0x5ea460] __vbaNew2
005b0a85  mov eax, dword ptr [0x5e0628] 
005b0a8a  mov edx, dword ptr [ebp - 0x28] 
005b0a8d  sub esp, 0x10 
005b0a90  mov ecx, esp 
005b0a92  mov dword ptr [ecx], edx 
005b0a94  mov edx, dword ptr [ebp - 0x24] 
005b0a97  mov dword ptr [ecx + 4], edx 
005b0a9a  mov edx, dword ptr [ebp - 0x20] 
005b0a9d  mov dword ptr [ecx + 8], edx 
005b0aa0  mov edx, dword ptr [ebp - 0x1c] 
005b0aa3  push 1 
005b0aa5  push 5 
005b0aa7  mov dword ptr [ecx + 0xc], edx 
005b0aaa  mov ecx, dword ptr [eax] 
005b0aac  push eax 
005b0aad  call dword ptr [ecx + 0x2fc] 
005b0ab3  push eax 
005b0ab4  lea edx, [ebp - 0x18] 
005b0ab7  push edx 
005b0ab8  call dword ptr [0x5ea358] __vbaObjSet
005b0abe  push eax 
005b0abf  call dword ptr [0x5ea2e4] __vbaLateIdCall
005b0ac5  add esp, 0x1c 
005b0ac8  lea ecx, [ebp - 0x18] 
005b0acb  call dword ptr [0x5ea514] __vbaFreeObj
005b0ad1  mov edi, dword ptr [0x5ea2cc] 
005b0ad7  lea edx, [ebp - 0x28] 
005b0ada  mov ecx, 0x5e017c 
005b0adf  mov word ptr [0x5e0334], si 
005b0ae6  mov dword ptr [ebp - 0x20], esi 
005b0ae9  mov dword ptr [ebp - 0x28], 2 
005b0af0  call edi 
005b0af2  lea eax, [ebp - 0x2c] 
005b0af5  push eax 
005b0af6  mov dword ptr [ebp - 0x2c], esi 
005b0af9  call 0x5afcd0 
005b0afe  lea edx, [ebp - 0x28] 
005b0b01  mov ecx, 0x5e017c 
005b0b06  mov dword ptr [ebp - 0x20], esi 
005b0b09  mov dword ptr [ebp - 0x28], 2 
005b0b10  call edi 
005b0b12  mov edx, 0x40d580 
005b0b17  lea ecx, [ebp - 0x14] 
005b0b1a  call dword ptr [0x5ea474] __vbaStrCopy
005b0b20  lea ecx, [ebp - 0x14] 
005b0b23  push ecx 
005b0b24  call 0x5b50f0 
005b0b29  lea ecx, [ebp - 0x14] 
005b0b2c  call dword ptr [0x5ea510] __vbaFreeStr
005b0b32  push 0x5b0b4d 
005b0b37  jmp 0x5b0b4c 
005b0b39  lea ecx, [ebp - 0x14] 
005b0b3c  call dword ptr [0x5ea510] __vbaFreeStr
005b0b42  lea ecx, [ebp - 0x18] 
005b0b45  call dword ptr [0x5ea514] __vbaFreeObj
005b0b4b  ret  
005b0b4c  ret  
005b0b4d  mov ecx, dword ptr [ebp - 0x10] 
005b0b50  pop edi 
005b0b51  pop esi 
005b0b52  mov dword ptr fs:[0], ecx 
005b0b59  pop ebx 
005b0b5a  mov esp, ebp 
005b0b5c  pop ebp 
005b0b5d  ret  
005b0b5e  nop  
005b0b5f  nop  
