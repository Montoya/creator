005ab8d0  push ebp 
005ab8d1  mov ebp, esp 
005ab8d3  sub esp, 0xc 
005ab8d6  push 0x402376 
005ab8db  mov eax, dword ptr fs:[0] 
005ab8e1  push eax 
005ab8e2  mov dword ptr fs:[0], esp 
005ab8e9  sub esp, 0xc 
005ab8ec  push ebx 
005ab8ed  push esi 
005ab8ee  mov esi, dword ptr [ebp + 8] 
005ab8f1  mov eax, dword ptr [esi] 
005ab8f3  push edi 
005ab8f4  mov dword ptr [ebp - 0xc], esp 
005ab8f7  mov dword ptr [ebp - 8], 0x401d58 
005ab8fe  push esi 
005ab8ff  mov dword ptr [ebp - 4], 0 
005ab906  call dword ptr [eax + 4] 
005ab909  mov ecx, dword ptr [esi + 0x40] 
005ab90c  mov dword ptr [ebp - 0x18], 0 
005ab913  mov dword ptr [ebp - 0x18], ecx 
005ab916  mov eax, dword ptr [ebp + 8] 
005ab919  mov edx, dword ptr [eax] 
005ab91b  push eax 
005ab91c  call dword ptr [edx + 8] 
005ab91f  mov eax, dword ptr [ebp + 0xc] 
005ab922  mov ecx, dword ptr [ebp - 0x18] 
005ab925  mov dword ptr [eax], ecx 
005ab927  mov ecx, dword ptr [ebp - 0x14] 
005ab92a  mov eax, dword ptr [ebp - 4] 
005ab92d  pop edi 
005ab92e  pop esi 
005ab92f  mov dword ptr fs:[0], ecx 
005ab936  pop ebx 
005ab937  mov esp, ebp 
005ab939  pop ebp 
005ab93a  ret 8 
005ab93d  nop  
005ab93e  nop  
005ab93f  nop  
