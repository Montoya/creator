005b5b40  push ebp 
005b5b41  mov ebp, esp 
005b5b43  sub esp, 8 
005b5b46  push 0x402376 
005b5b4b  mov eax, dword ptr fs:[0] 
005b5b51  push eax 
005b5b52  mov dword ptr fs:[0], esp 
005b5b59  sub esp, 0x14 
005b5b5c  mov eax, dword ptr [ebp + 8] 
005b5b5f  push ebx 
005b5b60  push esi 
005b5b61  push edi 
005b5b62  xor edi, edi 
005b5b64  cmp word ptr [eax], -1 
005b5b68  mov dword ptr [ebp - 8], esp 
005b5b6b  mov dword ptr [ebp - 4], 0x401ea0 
005b5b72  mov dword ptr [ebp - 0x14], edi 
005b5b75  mov dword ptr [ebp - 0x18], edi 
005b5b78  jne 0x5b5c91 
005b5b7e  mov edx, 0x41019c 
005b5b83  lea ecx, [ebp - 0x14] 
005b5b86  call dword ptr [0x5ea474] __vbaStrCopy
005b5b8c  lea ecx, [ebp - 0x14] 
005b5b8f  push ecx 
005b5b90  call 0x5b50f0 
005b5b95  lea ecx, [ebp - 0x14] 
005b5b98  call dword ptr [0x5ea510] __vbaFreeStr
005b5b9e  cmp dword ptr [0x5e0600], edi 
005b5ba4  jne 0x5b5bba 
005b5ba6  mov ebx, dword ptr [0x5ea460] 
005b5bac  push 0x5e0600 
005b5bb1  push 0x40a204 
005b5bb6  call ebx 
005b5bb8  jmp 0x5b5bc0 
005b5bba  mov ebx, dword ptr [0x5ea460] 
005b5bc0  mov esi, dword ptr [0x5e0600] 
005b5bc6  mov edx, dword ptr [esi] 
005b5bc8  push edi 
005b5bc9  push esi 
005b5bca  call dword ptr [edx + 0x94] 
005b5bd0  cmp eax, edi 
005b5bd2  jge 0x5b5bea 
005b5bd4  mov edi, dword ptr [0x5ea324] 
005b5bda  push 0x94 
005b5bdf  push 0x40dafc 
005b5be4  push esi 
005b5be5  push eax 
005b5be6  call edi 
005b5be8  jmp 0x5b5bf0 
005b5bea  mov edi, dword ptr [0x5ea324] 
005b5bf0  mov eax, dword ptr [0x5e05d8] 
005b5bf5  test eax, eax 
005b5bf7  jne 0x5b5c0a 
005b5bf9  push 0x5e05d8 
005b5bfe  push 0x403f60 
005b5c03  call ebx 
005b5c05  mov eax, dword ptr [0x5e05d8] 
005b5c0a  mov ecx, dword ptr [eax] 
005b5c0c  push eax 
005b5c0d  call dword ptr [ecx + 0x304] 
005b5c13  push eax 
005b5c14  lea edx, [ebp - 0x18] 
005b5c17  push edx 
005b5c18  call dword ptr [0x5ea358] __vbaObjSet
005b5c1e  mov esi, eax 
005b5c20  mov eax, dword ptr [esi] 
005b5c22  push 0 
005b5c24  push esi 
005b5c25  call dword ptr [eax + 0x94] 
005b5c2b  test eax, eax 
005b5c2d  jge 0x5b5c3d 
005b5c2f  push 0x94 
005b5c34  push 0x40d8e0 
005b5c39  push esi 
005b5c3a  push eax 
005b5c3b  call edi 
005b5c3d  lea ecx, [ebp - 0x18] 
005b5c40  call dword ptr [0x5ea514] __vbaFreeObj
005b5c46  mov eax, dword ptr [0x5e05b0] 
005b5c4b  test eax, eax 
005b5c4d  jne 0x5b5c5b 
005b5c4f  push 0x5e05b0 
005b5c54  push 0x40802c 
005b5c59  call ebx 
005b5c5b  mov esi, dword ptr [0x5e05b0] 
005b5c61  mov ecx, dword ptr [esi] 
005b5c63  push 0 
005b5c65  push esi 
005b5c66  call dword ptr [ecx + 0x94] 
005b5c6c  test eax, eax 
005b5c6e  jge 0x5b5c7e 
005b5c70  push 0x94 
005b5c75  push 0x40d1d0 
005b5c7a  push esi 
005b5c7b  push eax 
005b5c7c  call edi 
005b5c7e  mov word ptr [0x5e0070], 0xffff 
005b5c87  push 0x5b5db6 
005b5c8c  jmp 0x5b5db5 
005b5c91  mov edx, 0x40d580 
005b5c96  lea ecx, [ebp - 0x14] 
005b5c99  call dword ptr [0x5ea474] __vbaStrCopy
005b5c9f  lea edx, [ebp - 0x14] 
005b5ca2  push edx 
005b5ca3  call 0x5b50f0 
005b5ca8  lea ecx, [ebp - 0x14] 
005b5cab  call dword ptr [0x5ea510] __vbaFreeStr
005b5cb1  cmp dword ptr [0x5e0600], edi 
005b5cb7  jne 0x5b5ccd 
005b5cb9  mov ebx, dword ptr [0x5ea460] 
005b5cbf  push 0x5e0600 
005b5cc4  push 0x40a204 
005b5cc9  call ebx 
005b5ccb  jmp 0x5b5cd3 
005b5ccd  mov ebx, dword ptr [0x5ea460] 
005b5cd3  mov esi, dword ptr [0x5e0600] 
005b5cd9  mov eax, dword ptr [esi] 
005b5cdb  push -1 
005b5cdd  push esi 
005b5cde  call dword ptr [eax + 0x94] 
005b5ce4  cmp eax, edi 
005b5ce6  jge 0x5b5cfe 
005b5ce8  mov edi, dword ptr [0x5ea324] 
005b5cee  push 0x94 
005b5cf3  push 0x40dafc 
005b5cf8  push esi 
005b5cf9  push eax 
005b5cfa  call edi 
005b5cfc  jmp 0x5b5d04 
005b5cfe  mov edi, dword ptr [0x5ea324] 
005b5d04  mov eax, dword ptr [0x5e05d8] 
005b5d09  test eax, eax 
005b5d0b  jne 0x5b5d1e 
005b5d0d  push 0x5e05d8 
005b5d12  push 0x403f60 
005b5d17  call ebx 
005b5d19  mov eax, dword ptr [0x5e05d8] 
005b5d1e  mov ecx, dword ptr [eax] 
005b5d20  push eax 
005b5d21  call dword ptr [ecx + 0x304] 
005b5d27  push eax 
005b5d28  lea edx, [ebp - 0x18] 
005b5d2b  push edx 
005b5d2c  call dword ptr [0x5ea358] __vbaObjSet
005b5d32  mov esi, eax 
005b5d34  mov eax, dword ptr [esi] 
005b5d36  push -1 
005b5d38  push esi 
005b5d39  call dword ptr [eax + 0x94] 
005b5d3f  test eax, eax 
005b5d41  jge 0x5b5d51 
005b5d43  push 0x94 
005b5d48  push 0x40d8e0 
005b5d4d  push esi 
005b5d4e  push eax 
005b5d4f  call edi 
005b5d51  lea ecx, [ebp - 0x18] 
005b5d54  call dword ptr [0x5ea514] __vbaFreeObj
005b5d5a  mov eax, dword ptr [0x5e05b0] 
005b5d5f  test eax, eax 
005b5d61  jne 0x5b5d6f 
005b5d63  push 0x5e05b0 
005b5d68  push 0x40802c 
005b5d6d  call ebx 
005b5d6f  mov esi, dword ptr [0x5e05b0] 
005b5d75  mov ecx, dword ptr [esi] 
005b5d77  push -1 
005b5d79  push esi 
005b5d7a  call dword ptr [ecx + 0x94] 
005b5d80  test eax, eax 
005b5d82  jge 0x5b5d92 
005b5d84  push 0x94 
005b5d89  push 0x40d1d0 
005b5d8e  push esi 
005b5d8f  push eax 
005b5d90  call edi 
005b5d92  mov word ptr [0x5e0070], 0 
005b5d9b  push 0x5b5db6 
005b5da0  jmp 0x5b5db5 
005b5da2  lea ecx, [ebp - 0x14] 
005b5da5  call dword ptr [0x5ea510] __vbaFreeStr
005b5dab  lea ecx, [ebp - 0x18] 
005b5dae  call dword ptr [0x5ea514] __vbaFreeObj
005b5db4  ret  
005b5db5  ret  
005b5db6  mov ecx, dword ptr [ebp - 0x10] 
005b5db9  pop edi 
005b5dba  pop esi 
005b5dbb  mov dword ptr fs:[0], ecx 
005b5dc2  pop ebx 
005b5dc3  mov esp, ebp 
005b5dc5  pop ebp 
005b5dc6  ret 4 
005b5dc9  nop  
005b5dca  nop  
005b5dcb  nop  
005b5dcc  nop  
005b5dcd  nop  
005b5dce  nop  
005b5dcf  nop  
