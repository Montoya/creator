005aba90  push ebp 
005aba91  mov ebp, esp 
005aba93  sub esp, 0xc 
005aba96  push 0x402376 
005aba9b  mov eax, dword ptr fs:[0] 
005abaa1  push eax 
005abaa2  mov dword ptr fs:[0], esp 
005abaa9  sub esp, 8 
005abaac  push ebx 
005abaad  push esi 
005abaae  mov esi, dword ptr [ebp + 8] 
005abab1  push edi 
005abab2  mov eax, esi 
005abab4  and esi, 0xfffffffe 
005abab7  mov ecx, dword ptr [esi] 
005abab9  mov dword ptr [ebp - 0xc], esp 
005ababc  and eax, 1 
005ababf  mov dword ptr [ebp - 8], 0x401d78 
005abac6  mov dword ptr [ebp - 4], eax 
005abac9  push esi 
005abaca  mov dword ptr [ebp + 8], esi 
005abacd  call dword ptr [ecx + 4] 
005abad0  lea eax, [esi + 0x34] 
005abad3  push eax 
005abad4  mov dword ptr [eax], 0x1c 
005abada  call 0x4118f0 
005abadf  call dword ptr [0x5ea320] __vbaSetSystemError
005abae5  mov dword ptr [ebp - 4], 0 
005abaec  mov eax, dword ptr [ebp + 8] 
005abaef  mov edx, dword ptr [eax] 
005abaf1  push eax 
005abaf2  call dword ptr [edx + 8] 
005abaf5  mov ecx, dword ptr [ebp - 0x14] 
005abaf8  mov eax, dword ptr [ebp - 4] 
005abafb  pop edi 
005abafc  pop esi 
005abafd  mov dword ptr fs:[0], ecx 
005abb04  pop ebx 
005abb05  mov esp, ebp 
005abb07  pop ebp 
005abb08  ret 4 
005abb0b  nop  
005abb0c  nop  
005abb0d  nop  
005abb0e  nop  
005abb0f  nop  
