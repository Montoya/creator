004b8530  push ebp 
004b8531  mov ebp, esp 
004b8533  sub esp, 0xc 
004b8536  push 0x401096 
004b853b  mov eax, dword ptr fs:[0] 
004b8541  push eax 
004b8542  mov dword ptr fs:[0], esp 
004b8549  sub esp, 0xc 
004b854c  mov eax, dword ptr [ebp + 8] 
004b854f  mov ecx, dword ptr [eax] 
004b8551  push ebx 
004b8552  push esi 
004b8553  push edi 
004b8554  mov dword ptr [ebp - 0xc], esp 
004b8557  mov dword ptr [ebp - 8], 0x401078 
004b855e  push eax 
004b855f  mov dword ptr [ebp - 4], 0 
004b8566  call dword ptr [ecx + 4] 
004b8569  mov dx, word ptr [0x4b9024] 
004b8570  mov dword ptr [ebp - 0x18], 0 
004b8577  mov word ptr [ebp - 0x18], dx 
004b857b  mov eax, dword ptr [ebp + 8] 
004b857e  mov ecx, dword ptr [eax] 
004b8580  push eax 
004b8581  call dword ptr [ecx + 8] 
004b8584  mov ax, word ptr [ebp - 0x18] 
004b8588  mov edx, dword ptr [ebp + 0xc] 
004b858b  mov ecx, dword ptr [ebp - 0x14] 
004b858e  pop edi 
004b858f  mov word ptr [edx], ax 
004b8592  mov eax, dword ptr [ebp - 4] 
004b8595  pop esi 
004b8596  mov dword ptr fs:[0], ecx 
004b859d  pop ebx 
004b859e  mov esp, ebp 
004b85a0  pop ebp 
004b85a1  ret 8 
004b85a4  nop  
004b85a5  nop  
004b85a6  nop  
004b85a7  nop  
004b85a8  nop  
004b85a9  nop  
004b85aa  nop  
004b85ab  nop  
004b85ac  nop  
004b85ad  nop  
004b85ae  nop  
004b85af  nop  
