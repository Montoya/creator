00598800  push ebp 
00598801  mov ebp, esp 
00598803  sub esp, 0xc 
00598806  push 0x402376 
0059880b  mov eax, dword ptr fs:[0] 
00598811  push eax 
00598812  mov dword ptr fs:[0], esp 
00598819  sub esp, 0x38 
0059881c  mov eax, dword ptr [ebp + 8] 
0059881f  push ebx 
00598820  push esi 
00598821  push edi 
00598822  mov ecx, eax 
00598824  and eax, 0xfffffffe 
00598827  mov edx, dword ptr [eax] 
00598829  mov dword ptr [ebp - 0xc], esp 
0059882c  and ecx, 1 
0059882f  mov dword ptr [ebp - 8], 0x4019f8 
00598836  push eax 
00598837  mov dword ptr [ebp - 4], ecx 
0059883a  mov dword ptr [ebp + 8], eax 
0059883d  call dword ptr [edx + 4] 
00598840  mov esi, dword ptr [ebp + 0xc] 
00598843  xor ebx, ebx 
00598845  cmp word ptr [esi], 1 
00598849  mov dword ptr [ebp - 0x18], ebx 
0059884c  mov dword ptr [ebp - 0x1c], ebx 
0059884f  mov dword ptr [ebp - 0x2c], ebx 
00598852  mov dword ptr [ebp - 0x3c], ebx 
00598855  jne 0x5989af 
0059885b  push 0x5e017c 
00598860  lea eax, [ebp - 0x3c] 
00598863  push eax 
00598864  mov dword ptr [ebp - 0x34], 1 
0059886b  mov dword ptr [ebp - 0x3c], 0x8002 
00598872  call dword ptr [0x5ea3c0] __vbaVarTstEq
00598878  test ax, ax 
0059887b  je 0x5988a2 
0059887d  mov edx, 0x410c64 
00598882  lea ecx, [ebp - 0x18] 
00598885  call dword ptr [0x5ea474] __vbaStrCopy
0059888b  lea ecx, [ebp - 0x18] 
0059888e  push ecx 
0059888f  call 0x5b0550 
00598894  lea ecx, [ebp - 0x18] 
00598897  call dword ptr [0x5ea510] __vbaFreeStr
0059889d  jmp 0x5989af 
005988a2  mov edx, dword ptr [ebp + 0x18] 
005988a5  mov eax, dword ptr [ebp + 0x14] 
005988a8  push edx 
005988a9  push eax 
005988aa  push esi 
005988ab  lea ecx, [ebp - 0x2c] 
005988ae  push ecx 
005988af  call 0x5ba690 
005988b4  mov edi, dword ptr [0x5ea2d8] 
005988ba  lea ecx, [ebp - 0x2c] 
005988bd  call edi 
005988bf  push 0x5e0358 
005988c4  call dword ptr [0x5ea4a0] __vbaI4Var
005988ca  mov dword ptr [ebp - 0x34], eax 
005988cd  mov eax, dword ptr [0x5e0574] 
005988d2  cmp eax, ebx 
005988d4  mov dword ptr [ebp - 0x3c], 3 
005988db  jne 0x5988f2 
005988dd  push 0x5e0574 
005988e2  push 0x402f1c 
005988e7  call dword ptr [0x5ea460] __vbaNew2
005988ed  mov eax, dword ptr [0x5e0574] 
005988f2  mov ecx, dword ptr [ebp - 0x3c] 
005988f5  sub esp, 0x10 
005988f8  mov edx, esp 
005988fa  mov dword ptr [edx], ecx 
005988fc  mov ecx, dword ptr [ebp - 0x38] 
005988ff  mov dword ptr [edx + 4], ecx 
00598902  mov ecx, dword ptr [ebp - 0x34] 
00598905  mov dword ptr [edx + 8], ecx 
00598908  mov ecx, dword ptr [ebp - 0x30] 
0059890b  push 1 
0059890d  push 0x14 
0059890f  mov dword ptr [edx + 0xc], ecx 
00598912  mov edx, dword ptr [eax] 
00598914  push eax 
00598915  call dword ptr [edx + 0x2fc] 
0059891b  push eax 
0059891c  lea eax, [ebp - 0x1c] 
0059891f  push eax 
00598920  call dword ptr [0x5ea358] __vbaObjSet
00598926  push eax 
00598927  lea ecx, [ebp - 0x2c] 
0059892a  push ecx 
0059892b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00598931  add esp, 0x20 
00598934  push eax 
00598935  call dword ptr [0x5ea37c] __vbaBoolVar
0059893b  xor esi, esi 
0059893d  mov si, ax 
00598940  neg si 
00598943  lea ecx, [ebp - 0x1c] 
00598946  sbb esi, esi 
00598948  inc esi 
00598949  neg esi 
0059894b  call dword ptr [0x5ea514] __vbaFreeObj
00598951  lea ecx, [ebp - 0x2c] 
00598954  call edi 
00598956  cmp si, bx 
00598959  je 0x5989af 
0059895b  cmp dword ptr [0x5e0574], ebx 
00598961  jne 0x598973 
00598963  push 0x5e0574 
00598968  push 0x402f1c 
0059896d  call dword ptr [0x5ea460] __vbaNew2
00598973  mov esi, dword ptr [0x5e0574] 
00598979  mov edx, 0x5e0358 
0059897e  lea ecx, [ebp - 0x2c] 
00598981  call dword ptr [0x5ea4d0] __vbaVarCopy
00598987  mov edx, dword ptr [esi] 
00598989  lea eax, [ebp - 0x2c] 
0059898c  push eax 
0059898d  push esi 
0059898e  call dword ptr [edx + 0x6fc] 
00598994  cmp eax, ebx 
00598996  jge 0x5989aa 
00598998  push 0x6fc 
0059899d  push 0x40cbb8 
005989a2  push esi 
005989a3  push eax 
005989a4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005989aa  lea ecx, [ebp - 0x2c] 
005989ad  call edi 
005989af  mov dword ptr [ebp - 4], ebx 
005989b2  push 0x5989d6 
005989b7  jmp 0x5989d5 
005989b9  lea ecx, [ebp - 0x18] 
005989bc  call dword ptr [0x5ea510] __vbaFreeStr
005989c2  lea ecx, [ebp - 0x1c] 
005989c5  call dword ptr [0x5ea514] __vbaFreeObj
005989cb  lea ecx, [ebp - 0x2c] 
005989ce  call dword ptr [0x5ea2d8] __vbaFreeVar
005989d4  ret  
005989d5  ret  
005989d6  mov eax, dword ptr [ebp + 8] 
005989d9  mov ecx, dword ptr [eax] 
005989db  push eax 
005989dc  call dword ptr [ecx + 8] 
005989df  mov ecx, dword ptr [ebp - 0x14] 
005989e2  mov eax, dword ptr [ebp - 4] 
005989e5  pop edi 
005989e6  pop esi 
005989e7  mov dword ptr fs:[0], ecx 
005989ee  pop ebx 
005989ef  mov esp, ebp 
005989f1  pop ebp 
005989f2  ret 0x14 
005989f5  nop  
005989f6  nop  
005989f7  nop  
005989f8  nop  
005989f9  nop  
005989fa  nop  
005989fb  nop  
005989fc  nop  
005989fd  nop  
005989fe  nop  
005989ff  nop  
