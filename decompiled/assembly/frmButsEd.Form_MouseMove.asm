005669a0  push ebp 
005669a1  mov ebp, esp 
005669a3  sub esp, 0xc 
005669a6  push 0x402376 
005669ab  mov eax, dword ptr fs:[0] 
005669b1  push eax 
005669b2  mov dword ptr fs:[0], esp 
005669b9  sub esp, 8 
005669bc  mov eax, dword ptr [ebp + 8] 
005669bf  push ebx 
005669c0  push esi 
005669c1  push edi 
005669c2  mov ecx, eax 
005669c4  and eax, 0xfffffffe 
005669c7  mov edx, dword ptr [eax] 
005669c9  mov dword ptr [ebp - 0xc], esp 
005669cc  and ecx, 1 
005669cf  mov dword ptr [ebp - 8], 0x4012f0 
005669d6  mov dword ptr [ebp - 4], ecx 
005669d9  push eax 
005669da  mov dword ptr [ebp + 8], eax 
005669dd  call dword ptr [edx + 4] 
005669e0  mov edx, 0x40e250 
005669e5  mov ecx, 0x5e0284 
005669ea  call dword ptr [0x5ea474] __vbaStrCopy
005669f0  mov dword ptr [ebp - 4], 0 
005669f7  mov eax, dword ptr [ebp + 8] 
005669fa  mov ecx, dword ptr [eax] 
005669fc  push eax 
005669fd  call dword ptr [ecx + 8] 
00566a00  mov ecx, dword ptr [ebp - 0x14] 
00566a03  mov eax, dword ptr [ebp - 4] 
00566a06  pop edi 
00566a07  pop esi 
00566a08  mov dword ptr fs:[0], ecx 
00566a0f  pop ebx 
00566a10  mov esp, ebp 
00566a12  pop ebp 
00566a13  ret 0x14 
00566a16  nop  
00566a17  nop  
00566a18  nop  
00566a19  nop  
00566a1a  nop  
00566a1b  nop  
00566a1c  nop  
00566a1d  nop  
00566a1e  nop  
00566a1f  nop  
