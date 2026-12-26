00598790  push ebp 
00598791  mov ebp, esp 
00598793  sub esp, 0xc 
00598796  push 0x402376 
0059879b  mov eax, dword ptr fs:[0] 
005987a1  push eax 
005987a2  mov dword ptr fs:[0], esp 
005987a9  sub esp, 8 
005987ac  mov eax, dword ptr [ebp + 8] 
005987af  push ebx 
005987b0  push esi 
005987b1  push edi 
005987b2  mov ecx, eax 
005987b4  and eax, 0xfffffffe 
005987b7  mov edx, dword ptr [eax] 
005987b9  mov dword ptr [ebp - 0xc], esp 
005987bc  and ecx, 1 
005987bf  mov dword ptr [ebp - 8], 0x4019f0 
005987c6  mov dword ptr [ebp - 4], ecx 
005987c9  push eax 
005987ca  mov dword ptr [ebp + 8], eax 
005987cd  call dword ptr [edx + 4] 
005987d0  call 0x5b0a20 
005987d5  mov dword ptr [ebp - 4], 0 
005987dc  mov eax, dword ptr [ebp + 8] 
005987df  mov ecx, dword ptr [eax] 
005987e1  push eax 
005987e2  call dword ptr [ecx + 8] 
005987e5  mov ecx, dword ptr [ebp - 0x14] 
005987e8  mov eax, dword ptr [ebp - 4] 
005987eb  pop edi 
005987ec  pop esi 
005987ed  mov dword ptr fs:[0], ecx 
005987f4  pop ebx 
005987f5  mov esp, ebp 
005987f7  pop ebp 
005987f8  ret 4 
005987fb  nop  
005987fc  nop  
005987fd  nop  
005987fe  nop  
005987ff  nop  
