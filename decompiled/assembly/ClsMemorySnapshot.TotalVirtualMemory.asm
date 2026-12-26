005ab9b0  push ebp 
005ab9b1  mov ebp, esp 
005ab9b3  sub esp, 0xc 
005ab9b6  push 0x402376 
005ab9bb  mov eax, dword ptr fs:[0] 
005ab9c1  push eax 
005ab9c2  mov dword ptr fs:[0], esp 
005ab9c9  sub esp, 0xc 
005ab9cc  push ebx 
005ab9cd  push esi 
005ab9ce  mov esi, dword ptr [ebp + 8] 
005ab9d1  mov eax, dword ptr [esi] 
005ab9d3  push edi 
005ab9d4  mov dword ptr [ebp - 0xc], esp 
005ab9d7  mov dword ptr [ebp - 8], 0x401d68 
005ab9de  push esi 
005ab9df  mov dword ptr [ebp - 4], 0 
005ab9e6  call dword ptr [eax + 4] 
005ab9e9  mov ecx, dword ptr [esi + 0x48] 
005ab9ec  mov dword ptr [ebp - 0x18], 0 
005ab9f3  mov dword ptr [ebp - 0x18], ecx 
005ab9f6  mov eax, dword ptr [ebp + 8] 
005ab9f9  mov edx, dword ptr [eax] 
005ab9fb  push eax 
005ab9fc  call dword ptr [edx + 8] 
005ab9ff  mov eax, dword ptr [ebp + 0xc] 
005aba02  mov ecx, dword ptr [ebp - 0x18] 
005aba05  mov dword ptr [eax], ecx 
005aba07  mov ecx, dword ptr [ebp - 0x14] 
005aba0a  mov eax, dword ptr [ebp - 4] 
005aba0d  pop edi 
005aba0e  pop esi 
005aba0f  mov dword ptr fs:[0], ecx 
005aba16  pop ebx 
005aba17  mov esp, ebp 
005aba19  pop ebp 
005aba1a  ret 8 
005aba1d  nop  
005aba1e  nop  
005aba1f  nop  
