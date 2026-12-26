0059a200  push ebp 
0059a201  mov ebp, esp 
0059a203  sub esp, 0xc 
0059a206  push 0x402376 
0059a20b  mov eax, dword ptr fs:[0] 
0059a211  push eax 
0059a212  mov dword ptr fs:[0], esp 
0059a219  sub esp, 8 
0059a21c  mov eax, dword ptr [ebp + 8] 
0059a21f  push ebx 
0059a220  push esi 
0059a221  push edi 
0059a222  mov ecx, eax 
0059a224  and eax, 0xfffffffe 
0059a227  mov edx, dword ptr [eax] 
0059a229  mov dword ptr [ebp - 0xc], esp 
0059a22c  and ecx, 1 
0059a22f  mov dword ptr [ebp - 8], 0x401a60 
0059a236  mov dword ptr [ebp - 4], ecx 
0059a239  push eax 
0059a23a  mov dword ptr [ebp + 8], eax 
0059a23d  call dword ptr [edx + 4] 
0059a240  mov dword ptr [ebp - 4], 0 
0059a247  mov eax, dword ptr [ebp + 8] 
0059a24a  mov ecx, dword ptr [eax] 
0059a24c  push eax 
0059a24d  call dword ptr [ecx + 8] 
0059a250  mov ecx, dword ptr [ebp - 0x14] 
0059a253  mov eax, dword ptr [ebp - 4] 
0059a256  pop edi 
0059a257  pop esi 
0059a258  mov dword ptr fs:[0], ecx 
0059a25f  pop ebx 
0059a260  mov esp, ebp 
0059a262  pop ebp 
0059a263  ret 4 
0059a266  nop  
0059a267  nop  
0059a268  nop  
0059a269  nop  
0059a26a  nop  
0059a26b  nop  
0059a26c  nop  
0059a26d  nop  
0059a26e  nop  
0059a26f  nop  
