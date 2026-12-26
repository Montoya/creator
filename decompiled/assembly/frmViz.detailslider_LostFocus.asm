005c2c40  push ebp 
005c2c41  mov ebp, esp 
005c2c43  sub esp, 0xc 
005c2c46  push 0x402376 
005c2c4b  mov eax, dword ptr fs:[0] 
005c2c51  push eax 
005c2c52  mov dword ptr fs:[0], esp 
005c2c59  sub esp, 8 
005c2c5c  push ebx 
005c2c5d  push esi 
005c2c5e  mov esi, dword ptr [ebp + 8] 
005c2c61  push edi 
005c2c62  mov eax, esi 
005c2c64  and esi, 0xfffffffe 
005c2c67  mov ecx, dword ptr [esi] 
005c2c69  mov dword ptr [ebp - 0xc], esp 
005c2c6c  and eax, 1 
005c2c6f  mov dword ptr [ebp - 8], 0x401fe8 
005c2c76  mov dword ptr [ebp - 4], eax 
005c2c79  push esi 
005c2c7a  mov dword ptr [ebp + 8], esi 
005c2c7d  call dword ptr [ecx + 4] 
005c2c80  xor eax, eax 
005c2c82  mov word ptr [esi + 0xa4], ax 
005c2c89  mov dword ptr [ebp - 4], eax 
005c2c8c  mov eax, dword ptr [ebp + 8] 
005c2c8f  mov edx, dword ptr [eax] 
005c2c91  push eax 
005c2c92  call dword ptr [edx + 8] 
005c2c95  mov ecx, dword ptr [ebp - 0x14] 
005c2c98  mov eax, dword ptr [ebp - 4] 
005c2c9b  pop edi 
005c2c9c  pop esi 
005c2c9d  mov dword ptr fs:[0], ecx 
005c2ca4  pop ebx 
005c2ca5  mov esp, ebp 
005c2ca7  pop ebp 
005c2ca8  ret 4 
005c2cab  nop  
005c2cac  nop  
005c2cad  nop  
005c2cae  nop  
005c2caf  nop  
