005a76a0  push ebp 
005a76a1  mov ebp, esp 
005a76a3  sub esp, 0xc 
005a76a6  push 0x402376 
005a76ab  mov eax, dword ptr fs:[0] 
005a76b1  push eax 
005a76b2  mov dword ptr fs:[0], esp 
005a76b9  sub esp, 8 
005a76bc  mov eax, dword ptr [ebp + 8] 
005a76bf  push ebx 
005a76c0  push esi 
005a76c1  push edi 
005a76c2  mov ecx, eax 
005a76c4  and eax, 0xfffffffe 
005a76c7  mov edx, dword ptr [eax] 
005a76c9  mov dword ptr [ebp - 0xc], esp 
005a76cc  and ecx, 1 
005a76cf  mov dword ptr [ebp - 8], 0x401ce8 
005a76d6  mov dword ptr [ebp - 4], ecx 
005a76d9  push eax 
005a76da  mov dword ptr [ebp + 8], eax 
005a76dd  call dword ptr [edx + 4] 
005a76e0  call 0x5b0a20 
005a76e5  mov dword ptr [ebp - 4], 0 
005a76ec  mov eax, dword ptr [ebp + 8] 
005a76ef  mov ecx, dword ptr [eax] 
005a76f1  push eax 
005a76f2  call dword ptr [ecx + 8] 
005a76f5  mov ecx, dword ptr [ebp - 0x14] 
005a76f8  mov eax, dword ptr [ebp - 4] 
005a76fb  pop edi 
005a76fc  pop esi 
005a76fd  mov dword ptr fs:[0], ecx 
005a7704  pop ebx 
005a7705  mov esp, ebp 
005a7707  pop ebp 
005a7708  ret 4 
005a770b  nop  
005a770c  nop  
005a770d  nop  
005a770e  nop  
005a770f  nop  
