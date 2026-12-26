0057d520  push ebp 
0057d521  mov ebp, esp 
0057d523  sub esp, 0xc 
0057d526  push 0x402376 
0057d52b  mov eax, dword ptr fs:[0] 
0057d531  push eax 
0057d532  mov dword ptr fs:[0], esp 
0057d539  sub esp, 8 
0057d53c  mov eax, dword ptr [ebp + 8] 
0057d53f  push ebx 
0057d540  push esi 
0057d541  push edi 
0057d542  mov ecx, eax 
0057d544  and eax, 0xfffffffe 
0057d547  mov edx, dword ptr [eax] 
0057d549  mov dword ptr [ebp - 0xc], esp 
0057d54c  and ecx, 1 
0057d54f  mov dword ptr [ebp - 8], 0x401700 
0057d556  mov dword ptr [ebp - 4], ecx 
0057d559  push eax 
0057d55a  mov dword ptr [ebp + 8], eax 
0057d55d  call dword ptr [edx + 4] 
0057d560  call 0x5b0a20 
0057d565  mov dword ptr [ebp - 4], 0 
0057d56c  mov eax, dword ptr [ebp + 8] 
0057d56f  mov ecx, dword ptr [eax] 
0057d571  push eax 
0057d572  call dword ptr [ecx + 8] 
0057d575  mov ecx, dword ptr [ebp - 0x14] 
0057d578  mov eax, dword ptr [ebp - 4] 
0057d57b  pop edi 
0057d57c  pop esi 
0057d57d  mov dword ptr fs:[0], ecx 
0057d584  pop ebx 
0057d585  mov esp, ebp 
0057d587  pop ebp 
0057d588  ret 4 
0057d58b  nop  
0057d58c  nop  
0057d58d  nop  
0057d58e  nop  
0057d58f  nop  
