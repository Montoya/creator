005aba20  push ebp 
005aba21  mov ebp, esp 
005aba23  sub esp, 0xc 
005aba26  push 0x402376 
005aba2b  mov eax, dword ptr fs:[0] 
005aba31  push eax 
005aba32  mov dword ptr fs:[0], esp 
005aba39  sub esp, 0xc 
005aba3c  push ebx 
005aba3d  push esi 
005aba3e  mov esi, dword ptr [ebp + 8] 
005aba41  mov eax, dword ptr [esi] 
005aba43  push edi 
005aba44  mov dword ptr [ebp - 0xc], esp 
005aba47  mov dword ptr [ebp - 8], 0x401d70 
005aba4e  push esi 
005aba4f  mov dword ptr [ebp - 4], 0 
005aba56  call dword ptr [eax + 4] 
005aba59  mov ecx, dword ptr [esi + 0x4c] 
005aba5c  mov dword ptr [ebp - 0x18], 0 
005aba63  mov dword ptr [ebp - 0x18], ecx 
005aba66  mov eax, dword ptr [ebp + 8] 
005aba69  mov edx, dword ptr [eax] 
005aba6b  push eax 
005aba6c  call dword ptr [edx + 8] 
005aba6f  mov eax, dword ptr [ebp + 0xc] 
005aba72  mov ecx, dword ptr [ebp - 0x18] 
005aba75  mov dword ptr [eax], ecx 
005aba77  mov ecx, dword ptr [ebp - 0x14] 
005aba7a  mov eax, dword ptr [ebp - 4] 
005aba7d  pop edi 
005aba7e  pop esi 
005aba7f  mov dword ptr fs:[0], ecx 
005aba86  pop ebx 
005aba87  mov esp, ebp 
005aba89  pop ebp 
005aba8a  ret 8 
005aba8d  nop  
005aba8e  nop  
005aba8f  nop  
