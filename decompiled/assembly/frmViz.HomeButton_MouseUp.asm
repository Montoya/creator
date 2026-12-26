005ca660  push ebp 
005ca661  mov ebp, esp 
005ca663  sub esp, 0xc 
005ca666  push 0x402376 
005ca66b  mov eax, dword ptr fs:[0] 
005ca671  push eax 
005ca672  mov dword ptr fs:[0], esp 
005ca679  sub esp, 0x70 
005ca67c  push ebx 
005ca67d  push esi 
005ca67e  mov esi, dword ptr [ebp + 8] 
005ca681  push edi 
005ca682  mov eax, esi 
005ca684  and esi, 0xfffffffe 
005ca687  mov ecx, dword ptr [esi] 
005ca689  mov dword ptr [ebp - 0xc], esp 
005ca68c  and eax, 1 
005ca68f  mov dword ptr [ebp - 8], 0x402040 
005ca696  push esi 
005ca697  mov dword ptr [ebp - 4], eax 
005ca69a  mov dword ptr [ebp + 8], esi 
005ca69d  call dword ptr [ecx + 4] 
005ca6a0  mov edx, dword ptr [esi] 
005ca6a2  xor edi, edi 
005ca6a4  push esi 
005ca6a5  mov dword ptr [ebp - 0x18], edi 
005ca6a8  mov dword ptr [ebp - 0x1c], edi 
005ca6ab  mov dword ptr [ebp - 0x20], edi 
005ca6ae  mov dword ptr [ebp - 0x24], edi 
005ca6b1  mov dword ptr [ebp - 0x28], edi 
005ca6b4  mov dword ptr [ebp - 0x2c], edi 
005ca6b7  mov dword ptr [ebp - 0x3c], edi 
005ca6ba  mov dword ptr [ebp - 0x4c], edi 
005ca6bd  call dword ptr [edx + 0x334] 
005ca6c3  mov ebx, dword ptr [0x5ea358] 
005ca6c9  push eax 
005ca6ca  lea eax, [ebp - 0x2c] 
005ca6cd  push eax 
005ca6ce  call ebx 
005ca6d0  mov ecx, dword ptr [esi] 
005ca6d2  push 0x40c928 
005ca6d7  push edi 
005ca6d8  push 4 
005ca6da  push esi 
005ca6db  mov dword ptr [ebp - 0x70], eax 
005ca6de  call dword ptr [ecx + 0x36c] 
005ca6e4  push eax 
005ca6e5  lea edx, [ebp - 0x18] 
005ca6e8  push edx 
005ca6e9  call ebx 
005ca6eb  push eax 
005ca6ec  lea eax, [ebp - 0x3c] 
005ca6ef  push eax 
005ca6f0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005ca6f6  add esp, 0x10 
005ca6f9  push eax 
005ca6fa  call dword ptr [0x5ea3d4] __vbaCastObjVar
005ca700  push eax 
005ca701  lea ecx, [ebp - 0x1c] 
005ca704  push ecx 
005ca705  call ebx 
005ca707  mov esi, eax 
005ca709  lea eax, [ebp - 0x20] 
005ca70c  push eax 
005ca70d  lea ecx, [ebp - 0x4c] 
005ca710  push ecx 
005ca711  mov dword ptr [ebp - 0x44], 0x1b 
005ca718  mov dword ptr [ebp - 0x4c], 2 
005ca71f  mov edx, dword ptr [esi] 
005ca721  push esi 
005ca722  call dword ptr [edx + 0x24] 
005ca725  cmp eax, edi 
005ca727  jge 0x5ca738 
005ca729  push 0x24 
005ca72b  push 0x40c928 
005ca730  push esi 
005ca731  push eax 
005ca732  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ca738  mov eax, dword ptr [ebp - 0x20] 
005ca73b  mov edx, dword ptr [eax] 
005ca73d  lea ecx, [ebp - 0x24] 
005ca740  push ecx 
005ca741  push eax 
005ca742  mov esi, eax 
005ca744  call dword ptr [edx + 0x34] 
005ca747  cmp eax, edi 
005ca749  jge 0x5ca75a 
005ca74b  push 0x34 
005ca74d  push 0x40c970 
005ca752  push esi 
005ca753  push eax 
005ca754  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ca75a  mov eax, dword ptr [ebp - 0x24] 
005ca75d  mov esi, dword ptr [ebp - 0x70] 
005ca760  push eax 
005ca761  mov dword ptr [ebp - 0x24], edi 
005ca764  mov edx, dword ptr [esi] 
005ca766  lea eax, [ebp - 0x28] 
005ca769  push eax 
005ca76a  mov dword ptr [ebp - 0x84], edx 
005ca770  call ebx 
005ca772  mov ecx, dword ptr [ebp - 0x84] 
005ca778  push eax 
005ca779  push esi 
005ca77a  call dword ptr [ecx + 0x5c] 
005ca77d  cmp eax, edi 
005ca77f  jge 0x5ca790 
005ca781  push 0x5c 
005ca783  push 0x40c980 
005ca788  push esi 
005ca789  push eax 
005ca78a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ca790  lea edx, [ebp - 0x2c] 
005ca793  push edx 
005ca794  lea eax, [ebp - 0x28] 
005ca797  push eax 
005ca798  lea ecx, [ebp - 0x20] 
005ca79b  push ecx 
005ca79c  lea edx, [ebp - 0x1c] 
005ca79f  push edx 
005ca7a0  lea eax, [ebp - 0x18] 
005ca7a3  push eax 
005ca7a4  push 5 
005ca7a6  call dword ptr [0x5ea300] __vbaFreeObjList
005ca7ac  add esp, 0x18 
005ca7af  lea ecx, [ebp - 0x4c] 
005ca7b2  push ecx 
005ca7b3  lea edx, [ebp - 0x3c] 
005ca7b6  push edx 
005ca7b7  push 2 
005ca7b9  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ca7bf  add esp, 0xc 
005ca7c2  mov dword ptr [ebp - 4], edi 
005ca7c5  push 0x5ca804 
005ca7ca  jmp 0x5ca803 
005ca7cc  lea eax, [ebp - 0x2c] 
005ca7cf  push eax 
005ca7d0  lea ecx, [ebp - 0x28] 
005ca7d3  push ecx 
005ca7d4  lea edx, [ebp - 0x24] 
005ca7d7  push edx 
005ca7d8  lea eax, [ebp - 0x20] 
005ca7db  push eax 
005ca7dc  lea ecx, [ebp - 0x1c] 
005ca7df  push ecx 
005ca7e0  lea edx, [ebp - 0x18] 
005ca7e3  push edx 
005ca7e4  push 6 
005ca7e6  call dword ptr [0x5ea300] __vbaFreeObjList
005ca7ec  add esp, 0x1c 
005ca7ef  lea eax, [ebp - 0x4c] 
005ca7f2  push eax 
005ca7f3  lea ecx, [ebp - 0x3c] 
005ca7f6  push ecx 
005ca7f7  push 2 
005ca7f9  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ca7ff  add esp, 0xc 
005ca802  ret  
005ca803  ret  
005ca804  mov eax, dword ptr [ebp + 8] 
005ca807  mov edx, dword ptr [eax] 
005ca809  push eax 
005ca80a  call dword ptr [edx + 8] 
005ca80d  mov ecx, dword ptr [ebp - 0x14] 
005ca810  mov eax, dword ptr [ebp - 4] 
005ca813  pop edi 
005ca814  pop esi 
005ca815  mov dword ptr fs:[0], ecx 
005ca81c  pop ebx 
005ca81d  mov esp, ebp 
005ca81f  pop ebp 
005ca820  ret 0x14 
005ca823  nop  
005ca824  nop  
005ca825  nop  
005ca826  nop  
005ca827  nop  
005ca828  nop  
005ca829  nop  
005ca82a  nop  
005ca82b  nop  
005ca82c  nop  
005ca82d  nop  
005ca82e  nop  
005ca82f  nop  
