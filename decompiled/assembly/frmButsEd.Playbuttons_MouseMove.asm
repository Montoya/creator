00567390  push ebp 
00567391  mov ebp, esp 
00567393  sub esp, 0xc 
00567396  push 0x402376 
0056739b  mov eax, dword ptr fs:[0] 
005673a1  push eax 
005673a2  mov dword ptr fs:[0], esp 
005673a9  sub esp, 8 
005673ac  mov eax, dword ptr [ebp + 8] 
005673af  push ebx 
005673b0  push esi 
005673b1  push edi 
005673b2  mov ecx, eax 
005673b4  and eax, 0xfffffffe 
005673b7  mov edx, dword ptr [eax] 
005673b9  mov dword ptr [ebp - 0xc], esp 
005673bc  and ecx, 1 
005673bf  mov dword ptr [ebp - 8], 0x401350 
005673c6  mov dword ptr [ebp - 4], ecx 
005673c9  push eax 
005673ca  mov dword ptr [ebp + 8], eax 
005673cd  call dword ptr [edx + 4] 
005673d0  mov edx, 0x40e250 
005673d5  mov ecx, 0x5e0284 
005673da  call dword ptr [0x5ea474] __vbaStrCopy
005673e0  mov dword ptr [ebp - 4], 0 
005673e7  mov eax, dword ptr [ebp + 8] 
005673ea  mov ecx, dword ptr [eax] 
005673ec  push eax 
005673ed  call dword ptr [ecx + 8] 
005673f0  mov ecx, dword ptr [ebp - 0x14] 
005673f3  mov eax, dword ptr [ebp - 4] 
005673f6  pop edi 
005673f7  pop esi 
005673f8  mov dword ptr fs:[0], ecx 
005673ff  pop ebx 
00567400  mov esp, ebp 
00567402  pop ebp 
00567403  ret 0x14 
00567406  nop  
00567407  nop  
00567408  nop  
00567409  nop  
0056740a  nop  
0056740b  nop  
0056740c  nop  
0056740d  nop  
0056740e  nop  
0056740f  nop  
