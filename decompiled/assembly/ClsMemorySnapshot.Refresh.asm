005abb10  push ebp 
005abb11  mov ebp, esp 
005abb13  sub esp, 0xc 
005abb16  push 0x402376 
005abb1b  mov eax, dword ptr fs:[0] 
005abb21  push eax 
005abb22  mov dword ptr fs:[0], esp 
005abb29  sub esp, 8 
005abb2c  push ebx 
005abb2d  push esi 
005abb2e  mov esi, dword ptr [ebp + 8] 
005abb31  mov eax, dword ptr [esi] 
005abb33  push edi 
005abb34  mov dword ptr [ebp - 0xc], esp 
005abb37  mov dword ptr [ebp - 8], 0x401d80 
005abb3e  push esi 
005abb3f  mov dword ptr [ebp - 4], 0 
005abb46  call dword ptr [eax + 4] 
005abb49  add esi, 0x34 
005abb4c  push esi 
005abb4d  call 0x4118f0 
005abb52  call dword ptr [0x5ea320] __vbaSetSystemError
005abb58  mov eax, dword ptr [ebp + 8] 
005abb5b  mov ecx, dword ptr [eax] 
005abb5d  push eax 
005abb5e  call dword ptr [ecx + 8] 
005abb61  mov ecx, dword ptr [ebp - 0x14] 
005abb64  mov eax, dword ptr [ebp - 4] 
005abb67  pop edi 
005abb68  pop esi 
005abb69  mov dword ptr fs:[0], ecx 
005abb70  pop ebx 
005abb71  mov esp, ebp 
005abb73  pop ebp 
005abb74  ret 4 
005abb77  nop  
005abb78  nop  
005abb79  nop  
005abb7a  nop  
005abb7b  nop  
005abb7c  nop  
005abb7d  nop  
005abb7e  nop  
005abb7f  nop  
