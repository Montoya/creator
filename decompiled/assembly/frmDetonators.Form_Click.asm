005dc030  push ebp 
005dc031  mov ebp, esp 
005dc033  sub esp, 0xc 
005dc036  push 0x402376 
005dc03b  mov eax, dword ptr fs:[0] 
005dc041  push eax 
005dc042  mov dword ptr fs:[0], esp 
005dc049  sub esp, 8 
005dc04c  mov eax, dword ptr [ebp + 8] 
005dc04f  push ebx 
005dc050  push esi 
005dc051  push edi 
005dc052  mov ecx, eax 
005dc054  and eax, 0xfffffffe 
005dc057  mov edx, dword ptr [eax] 
005dc059  mov dword ptr [ebp - 0xc], esp 
005dc05c  and ecx, 1 
005dc05f  mov dword ptr [ebp - 8], 0x4022e8 
005dc066  mov dword ptr [ebp - 4], ecx 
005dc069  push eax 
005dc06a  mov dword ptr [ebp + 8], eax 
005dc06d  call dword ptr [edx + 4] 
005dc070  call 0x5b0a20 
005dc075  mov dword ptr [ebp - 4], 0 
005dc07c  mov eax, dword ptr [ebp + 8] 
005dc07f  mov ecx, dword ptr [eax] 
005dc081  push eax 
005dc082  call dword ptr [ecx + 8] 
005dc085  mov ecx, dword ptr [ebp - 0x14] 
005dc088  mov eax, dword ptr [ebp - 4] 
005dc08b  pop edi 
005dc08c  pop esi 
005dc08d  mov dword ptr fs:[0], ecx 
005dc094  pop ebx 
005dc095  mov esp, ebp 
005dc097  pop ebp 
005dc098  ret 4 
005dc09b  nop  
005dc09c  nop  
005dc09d  nop  
005dc09e  nop  
005dc09f  nop  
