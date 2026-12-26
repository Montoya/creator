0057b870  push ebp 
0057b871  mov ebp, esp 
0057b873  sub esp, 0xc 
0057b876  push 0x402376 
0057b87b  mov eax, dword ptr fs:[0] 
0057b881  push eax 
0057b882  mov dword ptr fs:[0], esp 
0057b889  sub esp, 8 
0057b88c  push ebx 
0057b88d  push esi 
0057b88e  mov esi, dword ptr [ebp + 8] 
0057b891  push edi 
0057b892  mov eax, esi 
0057b894  and esi, 0xfffffffe 
0057b897  mov ecx, dword ptr [esi] 
0057b899  mov dword ptr [ebp - 0xc], esp 
0057b89c  and eax, 1 
0057b89f  mov dword ptr [ebp - 8], 0x4016a8 
0057b8a6  mov dword ptr [ebp - 4], eax 
0057b8a9  push esi 
0057b8aa  mov dword ptr [ebp + 8], esi 
0057b8ad  call dword ptr [ecx + 4] 
0057b8b0  xor eax, eax 
0057b8b2  mov word ptr [esi + 0x92], ax 
0057b8b9  mov dword ptr [ebp - 4], eax 
0057b8bc  mov eax, dword ptr [ebp + 8] 
0057b8bf  mov edx, dword ptr [eax] 
0057b8c1  push eax 
0057b8c2  call dword ptr [edx + 8] 
0057b8c5  mov ecx, dword ptr [ebp - 0x14] 
0057b8c8  mov eax, dword ptr [ebp - 4] 
0057b8cb  pop edi 
0057b8cc  pop esi 
0057b8cd  mov dword ptr fs:[0], ecx 
0057b8d4  pop ebx 
0057b8d5  mov esp, ebp 
0057b8d7  pop ebp 
0057b8d8  ret 4 
0057b8db  nop  
0057b8dc  nop  
0057b8dd  nop  
0057b8de  nop  
0057b8df  nop  
