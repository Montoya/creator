00556b60  push ebp 
00556b61  mov ebp, esp 
00556b63  sub esp, 0xc 
00556b66  push 0x402376 
00556b6b  mov eax, dword ptr fs:[0] 
00556b71  push eax 
00556b72  mov dword ptr fs:[0], esp 
00556b79  sub esp, 8 
00556b7c  mov eax, dword ptr [ebp + 8] 
00556b7f  push ebx 
00556b80  push esi 
00556b81  push edi 
00556b82  mov ecx, eax 
00556b84  and eax, 0xfffffffe 
00556b87  mov edx, dword ptr [eax] 
00556b89  mov dword ptr [ebp - 0xc], esp 
00556b8c  and ecx, 1 
00556b8f  mov dword ptr [ebp - 8], 0x4010a8 
00556b96  mov dword ptr [ebp - 4], ecx 
00556b99  push eax 
00556b9a  mov dword ptr [ebp + 8], eax 
00556b9d  call dword ptr [edx + 4] 
00556ba0  call 0x5b0a20 
00556ba5  mov dword ptr [ebp - 4], 0 
00556bac  mov eax, dword ptr [ebp + 8] 
00556baf  mov ecx, dword ptr [eax] 
00556bb1  push eax 
00556bb2  call dword ptr [ecx + 8] 
00556bb5  mov ecx, dword ptr [ebp - 0x14] 
00556bb8  mov eax, dword ptr [ebp - 4] 
00556bbb  pop edi 
00556bbc  pop esi 
00556bbd  mov dword ptr fs:[0], ecx 
00556bc4  pop ebx 
00556bc5  mov esp, ebp 
00556bc7  pop ebp 
00556bc8  ret 4 
00556bcb  nop  
00556bcc  nop  
00556bcd  nop  
00556bce  nop  
00556bcf  nop  
