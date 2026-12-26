0056d0f0  push ebp 
0056d0f1  mov ebp, esp 
0056d0f3  sub esp, 0xc 
0056d0f6  push 0x402376 
0056d0fb  mov eax, dword ptr fs:[0] 
0056d101  push eax 
0056d102  mov dword ptr fs:[0], esp 
0056d109  sub esp, 0x18 
0056d10c  push ebx 
0056d10d  push esi 
0056d10e  mov esi, dword ptr [ebp + 8] 
0056d111  push edi 
0056d112  mov eax, esi 
0056d114  and esi, 0xfffffffe 
0056d117  mov ecx, dword ptr [esi] 
0056d119  mov dword ptr [ebp - 0xc], esp 
0056d11c  and eax, 1 
0056d11f  mov dword ptr [ebp - 8], 0x4013e8 
0056d126  push esi 
0056d127  mov dword ptr [ebp - 4], eax 
0056d12a  mov dword ptr [ebp + 8], esi 
0056d12d  call dword ptr [ecx + 4] 
0056d130  mov edx, dword ptr [0x5e0284] 
0056d136  push edx 
0056d137  xor ebx, ebx 
0056d139  push 0x40e150 
0056d13e  mov dword ptr [ebp - 0x18], ebx 
0056d141  mov dword ptr [ebp - 0x1c], ebx 
0056d144  call dword ptr [0x5ea3bc] __vbaStrCmp
0056d14a  test eax, eax 
0056d14c  je 0x56d1f1 
0056d152  mov eax, dword ptr [esi] 
0056d154  push esi 
0056d155  call dword ptr [eax + 0x2fc] 
0056d15b  push eax 
0056d15c  lea ecx, [ebp - 0x1c] 
0056d15f  push ecx 
0056d160  call dword ptr [0x5ea358] __vbaObjSet
0056d166  mov edi, eax 
0056d168  mov ebx, dword ptr [edi] 
0056d16a  push 1 
0056d16c  call dword ptr [0x5ea2b8] __vbaStrI2
0056d172  mov edx, eax 
0056d174  lea ecx, [ebp - 0x18] 
0056d177  call dword ptr [0x5ea4e8] __vbaStrMove
0056d17d  push eax 
0056d17e  push edi 
0056d17f  call dword ptr [ebx + 0x74] 
0056d182  xor ebx, ebx 
0056d184  cmp eax, ebx 
0056d186  jge 0x56d197 
0056d188  push 0x74 
0056d18a  push 0x40e0fc 
0056d18f  push edi 
0056d190  push eax 
0056d191  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056d197  lea ecx, [ebp - 0x18] 
0056d19a  call dword ptr [0x5ea510] __vbaFreeStr
0056d1a0  mov edi, dword ptr [0x5ea514] 
0056d1a6  lea ecx, [ebp - 0x1c] 
0056d1a9  call edi 
0056d1ab  mov edx, dword ptr [esi] 
0056d1ad  push esi 
0056d1ae  call dword ptr [edx + 0x2fc] 
0056d1b4  push eax 
0056d1b5  lea eax, [ebp - 0x1c] 
0056d1b8  push eax 
0056d1b9  call dword ptr [0x5ea358] __vbaObjSet
0056d1bf  mov esi, eax 
0056d1c1  mov ecx, dword ptr [esi] 
0056d1c3  push -1 
0056d1c5  push esi 
0056d1c6  call dword ptr [ecx + 0x5c] 
0056d1c9  cmp eax, ebx 
0056d1cb  jge 0x56d1dc 
0056d1cd  push 0x5c 
0056d1cf  push 0x40e0fc 
0056d1d4  push esi 
0056d1d5  push eax 
0056d1d6  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056d1dc  lea ecx, [ebp - 0x1c] 
0056d1df  call edi 
0056d1e1  mov edx, 0x40e150 
0056d1e6  mov ecx, 0x5e0284 
0056d1eb  call dword ptr [0x5ea474] __vbaStrCopy
0056d1f1  mov dword ptr [ebp - 4], ebx 
0056d1f4  push 0x56d20f 
0056d1f9  jmp 0x56d20e 
0056d1fb  lea ecx, [ebp - 0x18] 
0056d1fe  call dword ptr [0x5ea510] __vbaFreeStr
0056d204  lea ecx, [ebp - 0x1c] 
0056d207  call dword ptr [0x5ea514] __vbaFreeObj
0056d20d  ret  
0056d20e  ret  
0056d20f  mov eax, dword ptr [ebp + 8] 
0056d212  mov edx, dword ptr [eax] 
0056d214  push eax 
0056d215  call dword ptr [edx + 8] 
0056d218  mov ecx, dword ptr [ebp - 0x14] 
0056d21b  mov eax, dword ptr [ebp - 4] 
0056d21e  pop edi 
0056d21f  pop esi 
0056d220  mov dword ptr fs:[0], ecx 
0056d227  pop ebx 
0056d228  mov esp, ebp 
0056d22a  pop ebp 
0056d22b  ret 0x14 
0056d22e  nop  
0056d22f  nop  
