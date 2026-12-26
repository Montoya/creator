0058c790  push ebp 
0058c791  mov ebp, esp 
0058c793  sub esp, 0xc 
0058c796  push 0x402376 
0058c79b  mov eax, dword ptr fs:[0] 
0058c7a1  push eax 
0058c7a2  mov dword ptr fs:[0], esp 
0058c7a9  sub esp, 8 
0058c7ac  push ebx 
0058c7ad  push esi 
0058c7ae  mov esi, dword ptr [ebp + 8] 
0058c7b1  push edi 
0058c7b2  mov eax, esi 
0058c7b4  and esi, 0xfffffffe 
0058c7b7  mov ecx, dword ptr [esi] 
0058c7b9  mov dword ptr [ebp - 0xc], esp 
0058c7bc  and eax, 1 
0058c7bf  mov dword ptr [ebp - 8], 0x401878 
0058c7c6  mov dword ptr [ebp - 4], eax 
0058c7c9  push esi 
0058c7ca  mov dword ptr [ebp + 8], esi 
0058c7cd  call dword ptr [ecx + 4] 
0058c7d0  xor eax, eax 
0058c7d2  mov word ptr [esi + 0xd0], ax 
0058c7d9  mov dword ptr [ebp - 4], eax 
0058c7dc  mov eax, dword ptr [ebp + 8] 
0058c7df  mov edx, dword ptr [eax] 
0058c7e1  push eax 
0058c7e2  call dword ptr [edx + 8] 
0058c7e5  mov ecx, dword ptr [ebp - 0x14] 
0058c7e8  mov eax, dword ptr [ebp - 4] 
0058c7eb  pop edi 
0058c7ec  pop esi 
0058c7ed  mov dword ptr fs:[0], ecx 
0058c7f4  pop ebx 
0058c7f5  mov esp, ebp 
0058c7f7  pop ebp 
0058c7f8  ret 4 
0058c7fb  nop  
0058c7fc  nop  
0058c7fd  nop  
0058c7fe  nop  
0058c7ff  nop  
