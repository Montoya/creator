00565230  push ebp 
00565231  mov ebp, esp 
00565233  sub esp, 0xc 
00565236  push 0x402376 
0056523b  mov eax, dword ptr fs:[0] 
00565241  push eax 
00565242  mov dword ptr fs:[0], esp 
00565249  sub esp, 0x18 
0056524c  push ebx 
0056524d  push esi 
0056524e  mov esi, dword ptr [ebp + 8] 
00565251  push edi 
00565252  mov eax, esi 
00565254  and esi, 0xfffffffe 
00565257  mov ecx, dword ptr [esi] 
00565259  mov dword ptr [ebp - 0xc], esp 
0056525c  and eax, 1 
0056525f  mov dword ptr [ebp - 8], 0x401208 
00565266  push esi 
00565267  mov dword ptr [ebp - 4], eax 
0056526a  mov dword ptr [ebp + 8], esi 
0056526d  call dword ptr [ecx + 4] 
00565270  mov edx, dword ptr [0x5e0284] 
00565276  push edx 
00565277  xor ebx, ebx 
00565279  push 0x40e9e8 
0056527e  mov dword ptr [ebp - 0x18], ebx 
00565281  mov dword ptr [ebp - 0x1c], ebx 
00565284  call dword ptr [0x5ea3bc] __vbaStrCmp
0056528a  test eax, eax 
0056528c  je 0x565331 
00565292  mov eax, dword ptr [esi] 
00565294  push esi 
00565295  call dword ptr [eax + 0x318] 
0056529b  push eax 
0056529c  lea ecx, [ebp - 0x1c] 
0056529f  push ecx 
005652a0  call dword ptr [0x5ea358] __vbaObjSet
005652a6  mov edi, eax 
005652a8  mov ebx, dword ptr [edi] 
005652aa  push 1 
005652ac  call dword ptr [0x5ea2b8] __vbaStrI2
005652b2  mov edx, eax 
005652b4  lea ecx, [ebp - 0x18] 
005652b7  call dword ptr [0x5ea4e8] __vbaStrMove
005652bd  push eax 
005652be  push edi 
005652bf  call dword ptr [ebx + 0x74] 
005652c2  xor ebx, ebx 
005652c4  cmp eax, ebx 
005652c6  jge 0x5652d7 
005652c8  push 0x74 
005652ca  push 0x40e0fc 
005652cf  push edi 
005652d0  push eax 
005652d1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005652d7  lea ecx, [ebp - 0x18] 
005652da  call dword ptr [0x5ea510] __vbaFreeStr
005652e0  mov edi, dword ptr [0x5ea514] 
005652e6  lea ecx, [ebp - 0x1c] 
005652e9  call edi 
005652eb  mov edx, dword ptr [esi] 
005652ed  push esi 
005652ee  call dword ptr [edx + 0x318] 
005652f4  push eax 
005652f5  lea eax, [ebp - 0x1c] 
005652f8  push eax 
005652f9  call dword ptr [0x5ea358] __vbaObjSet
005652ff  mov esi, eax 
00565301  mov ecx, dword ptr [esi] 
00565303  push -1 
00565305  push esi 
00565306  call dword ptr [ecx + 0x5c] 
00565309  cmp eax, ebx 
0056530b  jge 0x56531c 
0056530d  push 0x5c 
0056530f  push 0x40e0fc 
00565314  push esi 
00565315  push eax 
00565316  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056531c  lea ecx, [ebp - 0x1c] 
0056531f  call edi 
00565321  mov edx, 0x40e9e8 
00565326  mov ecx, 0x5e0284 
0056532b  call dword ptr [0x5ea474] __vbaStrCopy
00565331  mov dword ptr [ebp - 4], ebx 
00565334  push 0x56534f 
00565339  jmp 0x56534e 
0056533b  lea ecx, [ebp - 0x18] 
0056533e  call dword ptr [0x5ea510] __vbaFreeStr
00565344  lea ecx, [ebp - 0x1c] 
00565347  call dword ptr [0x5ea514] __vbaFreeObj
0056534d  ret  
0056534e  ret  
0056534f  mov eax, dword ptr [ebp + 8] 
00565352  mov edx, dword ptr [eax] 
00565354  push eax 
00565355  call dword ptr [edx + 8] 
00565358  mov ecx, dword ptr [ebp - 0x14] 
0056535b  mov eax, dword ptr [ebp - 4] 
0056535e  pop edi 
0056535f  pop esi 
00565360  mov dword ptr fs:[0], ecx 
00565367  pop ebx 
00565368  mov esp, ebp 
0056536a  pop ebp 
0056536b  ret 0x14 
0056536e  nop  
0056536f  nop  
