005ca120  push ebp 
005ca121  mov ebp, esp 
005ca123  sub esp, 0xc 
005ca126  push 0x402376 
005ca12b  mov eax, dword ptr fs:[0] 
005ca131  push eax 
005ca132  mov dword ptr fs:[0], esp 
005ca139  sub esp, 8 
005ca13c  mov eax, dword ptr [ebp + 8] 
005ca13f  push ebx 
005ca140  push esi 
005ca141  push edi 
005ca142  mov ecx, eax 
005ca144  and eax, 0xfffffffe 
005ca147  mov edx, dword ptr [eax] 
005ca149  mov dword ptr [ebp - 0xc], esp 
005ca14c  and ecx, 1 
005ca14f  mov dword ptr [ebp - 8], 0x402018 
005ca156  mov dword ptr [ebp - 4], ecx 
005ca159  push eax 
005ca15a  mov dword ptr [ebp + 8], eax 
005ca15d  call dword ptr [edx + 4] 
005ca160  mov dword ptr [ebp - 4], 0 
005ca167  mov eax, dword ptr [ebp + 8] 
005ca16a  mov ecx, dword ptr [eax] 
005ca16c  push eax 
005ca16d  call dword ptr [ecx + 8] 
005ca170  mov ecx, dword ptr [ebp - 0x14] 
005ca173  mov eax, dword ptr [ebp - 4] 
005ca176  pop edi 
005ca177  pop esi 
005ca178  mov dword ptr fs:[0], ecx 
005ca17f  pop ebx 
005ca180  mov esp, ebp 
005ca182  pop ebp 
005ca183  ret 0x14 
005ca186  nop  
005ca187  nop  
005ca188  nop  
005ca189  nop  
005ca18a  nop  
005ca18b  nop  
005ca18c  nop  
005ca18d  nop  
005ca18e  nop  
005ca18f  nop  
