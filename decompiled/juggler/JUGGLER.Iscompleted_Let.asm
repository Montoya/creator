004b85b0  push ebp 
004b85b1  mov ebp, esp 
004b85b3  sub esp, 0xc 
004b85b6  push 0x401096 
004b85bb  mov eax, dword ptr fs:[0] 
004b85c1  push eax 
004b85c2  mov dword ptr fs:[0], esp 
004b85c9  sub esp, 8 
004b85cc  mov eax, dword ptr [ebp + 8] 
004b85cf  mov ecx, dword ptr [eax] 
004b85d1  push ebx 
004b85d2  push esi 
004b85d3  push edi 
004b85d4  mov dword ptr [ebp - 0xc], esp 
004b85d7  mov dword ptr [ebp - 8], 0x401080 
004b85de  push eax 
004b85df  mov dword ptr [ebp - 4], 0 
004b85e6  call dword ptr [ecx + 4] 
004b85e9  mov edx, dword ptr [ebp + 0xc] 
004b85ec  mov ax, word ptr [edx] 
004b85ef  mov word ptr [0x4b9024], ax 
004b85f5  mov eax, dword ptr [ebp + 8] 
004b85f8  mov ecx, dword ptr [eax] 
004b85fa  push eax 
004b85fb  call dword ptr [ecx + 8] 
004b85fe  mov ecx, dword ptr [ebp - 0x14] 
004b8601  mov eax, dword ptr [ebp - 4] 
004b8604  pop edi 
004b8605  pop esi 
004b8606  mov dword ptr fs:[0], ecx 
004b860d  pop ebx 
004b860e  mov esp, ebp 
004b8610  pop ebp 
004b8611  ret 8 
