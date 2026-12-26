005671e0  push ebp 
005671e1  mov ebp, esp 
005671e3  sub esp, 0xc 
005671e6  push 0x402376 
005671eb  mov eax, dword ptr fs:[0] 
005671f1  push eax 
005671f2  mov dword ptr fs:[0], esp 
005671f9  sub esp, 0x18 
005671fc  push ebx 
005671fd  push esi 
005671fe  mov esi, dword ptr [ebp + 8] 
00567201  push edi 
00567202  mov eax, esi 
00567204  and esi, 0xfffffffe 
00567207  mov ecx, dword ptr [esi] 
00567209  mov dword ptr [ebp - 0xc], esp 
0056720c  and eax, 1 
0056720f  mov dword ptr [ebp - 8], 0x401338 
00567216  push esi 
00567217  mov dword ptr [ebp - 4], eax 
0056721a  mov dword ptr [ebp + 8], esi 
0056721d  call dword ptr [ecx + 4] 
00567220  mov edx, dword ptr [0x5e0284] 
00567226  push edx 
00567227  xor ebx, ebx 
00567229  push 0x40eb50 
0056722e  mov dword ptr [ebp - 0x18], ebx 
00567231  mov dword ptr [ebp - 0x1c], ebx 
00567234  call dword ptr [0x5ea3bc] __vbaStrCmp
0056723a  test eax, eax 
0056723c  je 0x5672e1 
00567242  mov eax, dword ptr [esi] 
00567244  push esi 
00567245  call dword ptr [eax + 0x310] 
0056724b  push eax 
0056724c  lea ecx, [ebp - 0x1c] 
0056724f  push ecx 
00567250  call dword ptr [0x5ea358] __vbaObjSet
00567256  mov edi, eax 
00567258  mov ebx, dword ptr [edi] 
0056725a  push 1 
0056725c  call dword ptr [0x5ea2b8] __vbaStrI2
00567262  mov edx, eax 
00567264  lea ecx, [ebp - 0x18] 
00567267  call dword ptr [0x5ea4e8] __vbaStrMove
0056726d  push eax 
0056726e  push edi 
0056726f  call dword ptr [ebx + 0x74] 
00567272  xor ebx, ebx 
00567274  cmp eax, ebx 
00567276  jge 0x567287 
00567278  push 0x74 
0056727a  push 0x40e0fc 
0056727f  push edi 
00567280  push eax 
00567281  call dword ptr [0x5ea324] __vbaHresultCheckObj
00567287  lea ecx, [ebp - 0x18] 
0056728a  call dword ptr [0x5ea510] __vbaFreeStr
00567290  mov edi, dword ptr [0x5ea514] 
00567296  lea ecx, [ebp - 0x1c] 
00567299  call edi 
0056729b  mov edx, dword ptr [esi] 
0056729d  push esi 
0056729e  call dword ptr [edx + 0x310] 
005672a4  push eax 
005672a5  lea eax, [ebp - 0x1c] 
005672a8  push eax 
005672a9  call dword ptr [0x5ea358] __vbaObjSet
005672af  mov esi, eax 
005672b1  mov ecx, dword ptr [esi] 
005672b3  push -1 
005672b5  push esi 
005672b6  call dword ptr [ecx + 0x5c] 
005672b9  cmp eax, ebx 
005672bb  jge 0x5672cc 
005672bd  push 0x5c 
005672bf  push 0x40e0fc 
005672c4  push esi 
005672c5  push eax 
005672c6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005672cc  lea ecx, [ebp - 0x1c] 
005672cf  call edi 
005672d1  mov edx, 0x40eb50 
005672d6  mov ecx, 0x5e0284 
005672db  call dword ptr [0x5ea474] __vbaStrCopy
005672e1  mov dword ptr [ebp - 4], ebx 
005672e4  push 0x5672ff 
005672e9  jmp 0x5672fe 
005672eb  lea ecx, [ebp - 0x18] 
005672ee  call dword ptr [0x5ea510] __vbaFreeStr
005672f4  lea ecx, [ebp - 0x1c] 
005672f7  call dword ptr [0x5ea514] __vbaFreeObj
005672fd  ret  
005672fe  ret  
005672ff  mov eax, dword ptr [ebp + 8] 
00567302  mov edx, dword ptr [eax] 
00567304  push eax 
00567305  call dword ptr [edx + 8] 
00567308  mov ecx, dword ptr [ebp - 0x14] 
0056730b  mov eax, dword ptr [ebp - 4] 
0056730e  pop edi 
0056730f  pop esi 
00567310  mov dword ptr fs:[0], ecx 
00567317  pop ebx 
00567318  mov esp, ebp 
0056731a  pop ebp 
0056731b  ret 0x14 
0056731e  nop  
0056731f  nop  
