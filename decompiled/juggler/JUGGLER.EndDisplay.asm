004b8460  push ebp 
004b8461  mov ebp, esp 
004b8463  sub esp, 0xc 
004b8466  push 0x401096 
004b846b  mov eax, dword ptr fs:[0] 
004b8471  push eax 
004b8472  mov dword ptr fs:[0], esp 
004b8479  sub esp, 8 
004b847c  mov eax, dword ptr [ebp + 8] 
004b847f  mov ecx, dword ptr [eax] 
004b8481  push ebx 
004b8482  push esi 
004b8483  push edi 
004b8484  mov dword ptr [ebp - 0xc], esp 
004b8487  mov dword ptr [ebp - 8], 0x401068 
004b848e  push eax 
004b848f  mov dword ptr [ebp - 4], 0 
004b8496  call dword ptr [ecx + 4] 
004b8499  call 0x4b82f0 
004b849e  mov eax, dword ptr [ebp + 8] 
004b84a1  mov edx, dword ptr [eax] 
004b84a3  push eax 
004b84a4  call dword ptr [edx + 8] 
004b84a7  mov ecx, dword ptr [ebp - 0x14] 
004b84aa  mov eax, dword ptr [ebp - 4] 
004b84ad  pop edi 
004b84ae  pop esi 
004b84af  mov dword ptr fs:[0], ecx 
004b84b6  pop ebx 
004b84b7  mov esp, ebp 
004b84b9  pop ebp 
004b84ba  ret 4 
004b84bd  nop  
004b84be  nop  
004b84bf  nop  
