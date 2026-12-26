005cacb0  push ebp 
005cacb1  mov ebp, esp 
005cacb3  sub esp, 0xc 
005cacb6  push 0x402376 
005cacbb  mov eax, dword ptr fs:[0] 
005cacc1  push eax 
005cacc2  mov dword ptr fs:[0], esp 
005cacc9  sub esp, 8 
005caccc  push ebx 
005caccd  push esi 
005cacce  mov esi, dword ptr [ebp + 8] 
005cacd1  push edi 
005cacd2  mov eax, esi 
005cacd4  and esi, 0xfffffffe 
005cacd7  mov ecx, dword ptr [esi] 
005cacd9  mov dword ptr [ebp - 0xc], esp 
005cacdc  and eax, 1 
005cacdf  mov dword ptr [ebp - 8], 0x4020c0 
005cace6  mov dword ptr [ebp - 4], eax 
005cace9  push esi 
005cacea  mov dword ptr [ebp + 8], esi 
005caced  call dword ptr [ecx + 4] 
005cacf0  xor eax, eax 
005cacf2  mov word ptr [esi + 0xa4], ax 
005cacf9  mov dword ptr [ebp - 4], eax 
005cacfc  mov eax, dword ptr [ebp + 8] 
005cacff  mov edx, dword ptr [eax] 
005cad01  push eax 
005cad02  call dword ptr [edx + 8] 
005cad05  mov ecx, dword ptr [ebp - 0x14] 
005cad08  mov eax, dword ptr [ebp - 4] 
005cad0b  pop edi 
005cad0c  pop esi 
005cad0d  mov dword ptr fs:[0], ecx 
005cad14  pop ebx 
005cad15  mov esp, ebp 
005cad17  pop ebp 
005cad18  ret 4 
005cad1b  nop  
005cad1c  nop  
005cad1d  nop  
005cad1e  nop  
005cad1f  nop  
