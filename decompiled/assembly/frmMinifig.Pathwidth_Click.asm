0058c1a0  push ebp 
0058c1a1  mov ebp, esp 
0058c1a3  sub esp, 0xc 
0058c1a6  push 0x402376 
0058c1ab  mov eax, dword ptr fs:[0] 
0058c1b1  push eax 
0058c1b2  mov dword ptr fs:[0], esp 
0058c1b9  sub esp, 0x2c 
0058c1bc  mov eax, dword ptr [ebp + 8] 
0058c1bf  push ebx 
0058c1c0  push esi 
0058c1c1  push edi 
0058c1c2  mov ecx, eax 
0058c1c4  and eax, 0xfffffffe 
0058c1c7  mov edx, dword ptr [eax] 
0058c1c9  mov dword ptr [ebp - 0xc], esp 
0058c1cc  and ecx, 1 
0058c1cf  mov dword ptr [ebp - 8], 0x401848 
0058c1d6  push eax 
0058c1d7  mov dword ptr [ebp - 4], ecx 
0058c1da  mov dword ptr [ebp + 8], eax 
0058c1dd  call dword ptr [edx + 4] 
0058c1e0  xor esi, esi 
0058c1e2  push 0x5e017c 
0058c1e7  lea eax, [ebp - 0x38] 
0058c1ea  mov dword ptr [ebp - 0x38], esi 
0058c1ed  push eax 
0058c1ee  mov dword ptr [ebp - 0x18], esi 
0058c1f1  mov dword ptr [ebp - 0x28], esi 
0058c1f4  mov dword ptr [ebp - 0x30], 1 
0058c1fb  mov dword ptr [ebp - 0x38], 0x8002 
0058c202  call dword ptr [0x5ea3c0] __vbaVarTstEq
0058c208  test ax, ax 
0058c20b  je 0x58c22d 
0058c20d  mov edx, 0x41037c 
0058c212  lea ecx, [ebp - 0x18] 
0058c215  call dword ptr [0x5ea474] __vbaStrCopy
0058c21b  lea ecx, [ebp - 0x18] 
0058c21e  push ecx 
0058c21f  call 0x5b0550 
0058c224  lea ecx, [ebp - 0x18] 
0058c227  call dword ptr [0x5ea510] __vbaFreeStr
0058c22d  mov dword ptr [ebp - 4], esi 
0058c230  push 0x58c24b 
0058c235  jmp 0x58c24a 
0058c237  lea ecx, [ebp - 0x18] 
0058c23a  call dword ptr [0x5ea510] __vbaFreeStr
0058c240  lea ecx, [ebp - 0x28] 
0058c243  call dword ptr [0x5ea2d8] __vbaFreeVar
0058c249  ret  
0058c24a  ret  
0058c24b  mov eax, dword ptr [ebp + 8] 
0058c24e  mov edx, dword ptr [eax] 
0058c250  push eax 
0058c251  call dword ptr [edx + 8] 
0058c254  mov ecx, dword ptr [ebp - 0x14] 
0058c257  mov eax, dword ptr [ebp - 4] 
0058c25a  pop edi 
0058c25b  pop esi 
0058c25c  mov dword ptr fs:[0], ecx 
0058c263  pop ebx 
0058c264  mov esp, ebp 
0058c266  pop ebp 
0058c267  ret 4 
0058c26a  nop  
0058c26b  nop  
0058c26c  nop  
0058c26d  nop  
0058c26e  nop  
0058c26f  nop  
