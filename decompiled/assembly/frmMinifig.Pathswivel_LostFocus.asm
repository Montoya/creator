0058c130  push ebp 
0058c131  mov ebp, esp 
0058c133  sub esp, 0xc 
0058c136  push 0x402376 
0058c13b  mov eax, dword ptr fs:[0] 
0058c141  push eax 
0058c142  mov dword ptr fs:[0], esp 
0058c149  sub esp, 8 
0058c14c  push ebx 
0058c14d  push esi 
0058c14e  mov esi, dword ptr [ebp + 8] 
0058c151  push edi 
0058c152  mov eax, esi 
0058c154  and esi, 0xfffffffe 
0058c157  mov ecx, dword ptr [esi] 
0058c159  mov dword ptr [ebp - 0xc], esp 
0058c15c  and eax, 1 
0058c15f  mov dword ptr [ebp - 8], 0x401840 
0058c166  mov dword ptr [ebp - 4], eax 
0058c169  push esi 
0058c16a  mov dword ptr [ebp + 8], esi 
0058c16d  call dword ptr [ecx + 4] 
0058c170  xor eax, eax 
0058c172  mov word ptr [esi + 0xd0], ax 
0058c179  mov dword ptr [ebp - 4], eax 
0058c17c  mov eax, dword ptr [ebp + 8] 
0058c17f  mov edx, dword ptr [eax] 
0058c181  push eax 
0058c182  call dword ptr [edx + 8] 
0058c185  mov ecx, dword ptr [ebp - 0x14] 
0058c188  mov eax, dword ptr [ebp - 4] 
0058c18b  pop edi 
0058c18c  pop esi 
0058c18d  mov dword ptr fs:[0], ecx 
0058c194  pop ebx 
0058c195  mov esp, ebp 
0058c197  pop ebp 
0058c198  ret 4 
0058c19b  nop  
0058c19c  nop  
0058c19d  nop  
0058c19e  nop  
0058c19f  nop  
