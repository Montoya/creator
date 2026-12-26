00567320  push ebp 
00567321  mov ebp, esp 
00567323  sub esp, 0xc 
00567326  push 0x402376 
0056732b  mov eax, dword ptr fs:[0] 
00567331  push eax 
00567332  mov dword ptr fs:[0], esp 
00567339  sub esp, 8 
0056733c  mov eax, dword ptr [ebp + 8] 
0056733f  push ebx 
00567340  push esi 
00567341  push edi 
00567342  mov ecx, eax 
00567344  and eax, 0xfffffffe 
00567347  mov edx, dword ptr [eax] 
00567349  mov dword ptr [ebp - 0xc], esp 
0056734c  and ecx, 1 
0056734f  mov dword ptr [ebp - 8], 0x401348 
00567356  mov dword ptr [ebp - 4], ecx 
00567359  push eax 
0056735a  mov dword ptr [ebp + 8], eax 
0056735d  call dword ptr [edx + 4] 
00567360  call 0x5b0a20 
00567365  mov dword ptr [ebp - 4], 0 
0056736c  mov eax, dword ptr [ebp + 8] 
0056736f  mov ecx, dword ptr [eax] 
00567371  push eax 
00567372  call dword ptr [ecx + 8] 
00567375  mov ecx, dword ptr [ebp - 0x14] 
00567378  mov eax, dword ptr [ebp - 4] 
0056737b  pop edi 
0056737c  pop esi 
0056737d  mov dword ptr fs:[0], ecx 
00567384  pop ebx 
00567385  mov esp, ebp 
00567387  pop ebp 
00567388  ret 4 
0056738b  nop  
0056738c  nop  
0056738d  nop  
0056738e  nop  
0056738f  nop  
