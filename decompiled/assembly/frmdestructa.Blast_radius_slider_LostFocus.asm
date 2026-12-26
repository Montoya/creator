00553d60  push ebp 
00553d61  mov ebp, esp 
00553d63  sub esp, 0xc 
00553d66  push 0x402376 
00553d6b  mov eax, dword ptr fs:[0] 
00553d71  push eax 
00553d72  mov dword ptr fs:[0], esp 
00553d79  sub esp, 8 
00553d7c  push ebx 
00553d7d  push esi 
00553d7e  mov esi, dword ptr [ebp + 8] 
00553d81  push edi 
00553d82  mov eax, esi 
00553d84  and esi, 0xfffffffe 
00553d87  mov ecx, dword ptr [esi] 
00553d89  mov dword ptr [ebp - 0xc], esp 
00553d8c  and eax, 1 
00553d8f  mov dword ptr [ebp - 8], 0x401010 
00553d96  mov dword ptr [ebp - 4], eax 
00553d99  push esi 
00553d9a  mov dword ptr [ebp + 8], esi 
00553d9d  call dword ptr [ecx + 4] 
00553da0  xor eax, eax 
00553da2  mov word ptr [esi + 0x34], ax 
00553da6  mov dword ptr [ebp - 4], eax 
00553da9  mov eax, dword ptr [ebp + 8] 
00553dac  mov edx, dword ptr [eax] 
00553dae  push eax 
00553daf  call dword ptr [edx + 8] 
00553db2  mov ecx, dword ptr [ebp - 0x14] 
00553db5  mov eax, dword ptr [ebp - 4] 
00553db8  pop edi 
00553db9  pop esi 
00553dba  mov dword ptr fs:[0], ecx 
00553dc1  pop ebx 
00553dc2  mov esp, ebp 
00553dc4  pop ebp 
00553dc5  ret 4 
00553dc8  nop  
00553dc9  nop  
00553dca  nop  
00553dcb  nop  
00553dcc  nop  
00553dcd  nop  
00553dce  nop  
00553dcf  nop  
