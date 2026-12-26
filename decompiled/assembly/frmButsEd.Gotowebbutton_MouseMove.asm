00567010  push ebp 
00567011  mov ebp, esp 
00567013  sub esp, 0xc 
00567016  push 0x402376 
0056701b  mov eax, dword ptr fs:[0] 
00567021  push eax 
00567022  mov dword ptr fs:[0], esp 
00567029  sub esp, 0x18 
0056702c  push ebx 
0056702d  push esi 
0056702e  mov esi, dword ptr [ebp + 8] 
00567031  push edi 
00567032  mov eax, esi 
00567034  and esi, 0xfffffffe 
00567037  mov ecx, dword ptr [esi] 
00567039  mov dword ptr [ebp - 0xc], esp 
0056703c  and eax, 1 
0056703f  mov dword ptr [ebp - 8], 0x401320 
00567046  push esi 
00567047  mov dword ptr [ebp - 4], eax 
0056704a  mov dword ptr [ebp + 8], esi 
0056704d  call dword ptr [ecx + 4] 
00567050  mov edx, dword ptr [0x5e0284] 
00567056  push edx 
00567057  xor ebx, ebx 
00567059  push 0x40eb50 
0056705e  mov dword ptr [ebp - 0x18], ebx 
00567061  mov dword ptr [ebp - 0x1c], ebx 
00567064  call dword ptr [0x5ea3bc] __vbaStrCmp
0056706a  test eax, eax 
0056706c  je 0x567111 
00567072  mov eax, dword ptr [esi] 
00567074  push esi 
00567075  call dword ptr [eax + 0x310] 
0056707b  push eax 
0056707c  lea ecx, [ebp - 0x1c] 
0056707f  push ecx 
00567080  call dword ptr [0x5ea358] __vbaObjSet
00567086  mov edi, eax 
00567088  mov ebx, dword ptr [edi] 
0056708a  push 1 
0056708c  call dword ptr [0x5ea2b8] __vbaStrI2
00567092  mov edx, eax 
00567094  lea ecx, [ebp - 0x18] 
00567097  call dword ptr [0x5ea4e8] __vbaStrMove
0056709d  push eax 
0056709e  push edi 
0056709f  call dword ptr [ebx + 0x74] 
005670a2  xor ebx, ebx 
005670a4  cmp eax, ebx 
005670a6  jge 0x5670b7 
005670a8  push 0x74 
005670aa  push 0x40e0fc 
005670af  push edi 
005670b0  push eax 
005670b1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005670b7  lea ecx, [ebp - 0x18] 
005670ba  call dword ptr [0x5ea510] __vbaFreeStr
005670c0  mov edi, dword ptr [0x5ea514] 
005670c6  lea ecx, [ebp - 0x1c] 
005670c9  call edi 
005670cb  mov edx, dword ptr [esi] 
005670cd  push esi 
005670ce  call dword ptr [edx + 0x310] 
005670d4  push eax 
005670d5  lea eax, [ebp - 0x1c] 
005670d8  push eax 
005670d9  call dword ptr [0x5ea358] __vbaObjSet
005670df  mov esi, eax 
005670e1  mov ecx, dword ptr [esi] 
005670e3  push -1 
005670e5  push esi 
005670e6  call dword ptr [ecx + 0x5c] 
005670e9  cmp eax, ebx 
005670eb  jge 0x5670fc 
005670ed  push 0x5c 
005670ef  push 0x40e0fc 
005670f4  push esi 
005670f5  push eax 
005670f6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005670fc  lea ecx, [ebp - 0x1c] 
005670ff  call edi 
00567101  mov edx, 0x40eb50 
00567106  mov ecx, 0x5e0284 
0056710b  call dword ptr [0x5ea474] __vbaStrCopy
00567111  mov dword ptr [ebp - 4], ebx 
00567114  push 0x56712f 
00567119  jmp 0x56712e 
0056711b  lea ecx, [ebp - 0x18] 
0056711e  call dword ptr [0x5ea510] __vbaFreeStr
00567124  lea ecx, [ebp - 0x1c] 
00567127  call dword ptr [0x5ea514] __vbaFreeObj
0056712d  ret  
0056712e  ret  
0056712f  mov eax, dword ptr [ebp + 8] 
00567132  mov edx, dword ptr [eax] 
00567134  push eax 
00567135  call dword ptr [edx + 8] 
00567138  mov ecx, dword ptr [ebp - 0x14] 
0056713b  mov eax, dword ptr [ebp - 4] 
0056713e  pop edi 
0056713f  pop esi 
00567140  mov dword ptr fs:[0], ecx 
00567147  pop ebx 
00567148  mov esp, ebp 
0056714a  pop ebp 
0056714b  ret 0x14 
0056714e  nop  
0056714f  nop  
