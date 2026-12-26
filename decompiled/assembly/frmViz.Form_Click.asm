005c2cb0  push ebp 
005c2cb1  mov ebp, esp 
005c2cb3  sub esp, 0xc 
005c2cb6  push 0x402376 
005c2cbb  mov eax, dword ptr fs:[0] 
005c2cc1  push eax 
005c2cc2  mov dword ptr fs:[0], esp 
005c2cc9  sub esp, 8 
005c2ccc  mov eax, dword ptr [ebp + 8] 
005c2ccf  push ebx 
005c2cd0  push esi 
005c2cd1  push edi 
005c2cd2  mov ecx, eax 
005c2cd4  and eax, 0xfffffffe 
005c2cd7  mov edx, dword ptr [eax] 
005c2cd9  mov dword ptr [ebp - 0xc], esp 
005c2cdc  and ecx, 1 
005c2cdf  mov dword ptr [ebp - 8], 0x401ff0 
005c2ce6  mov dword ptr [ebp - 4], ecx 
005c2ce9  push eax 
005c2cea  mov dword ptr [ebp + 8], eax 
005c2ced  call dword ptr [edx + 4] 
005c2cf0  call 0x5b0a20 
005c2cf5  mov dword ptr [ebp - 4], 0 
005c2cfc  mov eax, dword ptr [ebp + 8] 
005c2cff  mov ecx, dword ptr [eax] 
005c2d01  push eax 
005c2d02  call dword ptr [ecx + 8] 
005c2d05  mov ecx, dword ptr [ebp - 0x14] 
005c2d08  mov eax, dword ptr [ebp - 4] 
005c2d0b  pop edi 
005c2d0c  pop esi 
005c2d0d  mov dword ptr fs:[0], ecx 
005c2d14  pop ebx 
005c2d15  mov esp, ebp 
005c2d17  pop ebp 
005c2d18  ret 4 
005c2d1b  nop  
005c2d1c  nop  
005c2d1d  nop  
005c2d1e  nop  
005c2d1f  nop  
