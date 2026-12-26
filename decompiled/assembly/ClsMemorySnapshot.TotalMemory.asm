005ab940  push ebp 
005ab941  mov ebp, esp 
005ab943  sub esp, 0xc 
005ab946  push 0x402376 
005ab94b  mov eax, dword ptr fs:[0] 
005ab951  push eax 
005ab952  mov dword ptr fs:[0], esp 
005ab959  sub esp, 0xc 
005ab95c  push ebx 
005ab95d  push esi 
005ab95e  mov esi, dword ptr [ebp + 8] 
005ab961  mov eax, dword ptr [esi] 
005ab963  push edi 
005ab964  mov dword ptr [ebp - 0xc], esp 
005ab967  mov dword ptr [ebp - 8], 0x401d60 
005ab96e  push esi 
005ab96f  mov dword ptr [ebp - 4], 0 
005ab976  call dword ptr [eax + 4] 
005ab979  mov ecx, dword ptr [esi + 0x3c] 
005ab97c  mov dword ptr [ebp - 0x18], 0 
005ab983  mov dword ptr [ebp - 0x18], ecx 
005ab986  mov eax, dword ptr [ebp + 8] 
005ab989  mov edx, dword ptr [eax] 
005ab98b  push eax 
005ab98c  call dword ptr [edx + 8] 
005ab98f  mov eax, dword ptr [ebp + 0xc] 
005ab992  mov ecx, dword ptr [ebp - 0x18] 
005ab995  mov dword ptr [eax], ecx 
005ab997  mov ecx, dword ptr [ebp - 0x14] 
005ab99a  mov eax, dword ptr [ebp - 4] 
005ab99d  pop edi 
005ab99e  pop esi 
005ab99f  mov dword ptr fs:[0], ecx 
005ab9a6  pop ebx 
005ab9a7  mov esp, ebp 
005ab9a9  pop ebp 
005ab9aa  ret 8 
005ab9ad  nop  
005ab9ae  nop  
005ab9af  nop  
