004b84c0  push ebp 
004b84c1  mov ebp, esp 
004b84c3  sub esp, 0xc 
004b84c6  push 0x401096 
004b84cb  mov eax, dword ptr fs:[0] 
004b84d1  push eax 
004b84d2  mov dword ptr fs:[0], esp 
004b84d9  sub esp, 8 
004b84dc  mov eax, dword ptr [ebp + 8] 
004b84df  push ebx 
004b84e0  push esi 
004b84e1  push edi 
004b84e2  mov ecx, eax 
004b84e4  and eax, 0xfffffffe 
004b84e7  mov edx, dword ptr [eax] 
004b84e9  mov dword ptr [ebp - 0xc], esp 
004b84ec  and ecx, 1 
004b84ef  mov dword ptr [ebp - 8], 0x401070 
004b84f6  mov dword ptr [ebp - 4], ecx 
004b84f9  push eax 
004b84fa  mov dword ptr [ebp + 8], eax 
004b84fd  call dword ptr [edx + 4] 
004b8500  call dword ptr [0x4ba100] __vbaEnd
004b8506  mov dword ptr [ebp - 4], 0 
004b850d  mov eax, dword ptr [ebp + 8] 
004b8510  mov ecx, dword ptr [eax] 
004b8512  push eax 
004b8513  call dword ptr [ecx + 8] 
004b8516  mov ecx, dword ptr [ebp - 0x14] 
004b8519  mov eax, dword ptr [ebp - 4] 
004b851c  pop edi 
004b851d  pop esi 
004b851e  mov dword ptr fs:[0], ecx 
004b8525  pop ebx 
004b8526  mov esp, ebp 
004b8528  pop ebp 
004b8529  ret 4 
004b852c  nop  
004b852d  nop  
004b852e  nop  
004b852f  nop  
