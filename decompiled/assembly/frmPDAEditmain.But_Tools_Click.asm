00596aa0  push ebp 
00596aa1  mov ebp, esp 
00596aa3  sub esp, 0xc 
00596aa6  push 0x402376 
00596aab  mov eax, dword ptr fs:[0] 
00596ab1  push eax 
00596ab2  mov dword ptr fs:[0], esp 
00596ab9  sub esp, 8 
00596abc  mov eax, dword ptr [ebp + 8] 
00596abf  push ebx 
00596ac0  push esi 
00596ac1  push edi 
00596ac2  mov ecx, eax 
00596ac4  and eax, 0xfffffffe 
00596ac7  mov edx, dword ptr [eax] 
00596ac9  mov dword ptr [ebp - 0xc], esp 
00596acc  and ecx, 1 
00596acf  mov dword ptr [ebp - 8], 0x401928 
00596ad6  mov dword ptr [ebp - 4], ecx 
00596ad9  push eax 
00596ada  mov dword ptr [ebp + 8], eax 
00596add  call dword ptr [edx + 4] 
00596ae0  call 0x5b5dd0 
00596ae5  mov dword ptr [ebp - 4], 0 
00596aec  mov eax, dword ptr [ebp + 8] 
00596aef  mov ecx, dword ptr [eax] 
00596af1  push eax 
00596af2  call dword ptr [ecx + 8] 
00596af5  mov ecx, dword ptr [ebp - 0x14] 
00596af8  mov eax, dword ptr [ebp - 4] 
00596afb  pop edi 
00596afc  pop esi 
00596afd  mov dword ptr fs:[0], ecx 
00596b04  pop ebx 
00596b05  mov esp, ebp 
00596b07  pop ebp 
00596b08  ret 4 
00596b0b  nop  
00596b0c  nop  
00596b0d  nop  
00596b0e  nop  
00596b0f  nop  
