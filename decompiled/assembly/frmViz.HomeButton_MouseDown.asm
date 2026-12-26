005ca3d0  push ebp 
005ca3d1  mov ebp, esp 
005ca3d3  sub esp, 0xc 
005ca3d6  push 0x402376 
005ca3db  mov eax, dword ptr fs:[0] 
005ca3e1  push eax 
005ca3e2  mov dword ptr fs:[0], esp 
005ca3e9  sub esp, 0x7c 
005ca3ec  push ebx 
005ca3ed  push esi 
005ca3ee  push edi 
005ca3ef  mov edi, dword ptr [ebp + 8] 
005ca3f2  mov eax, edi 
005ca3f4  and edi, 0xfffffffe 
005ca3f7  mov ecx, dword ptr [edi] 
005ca3f9  mov ebx, 1 
005ca3fe  mov dword ptr [ebp - 0xc], esp 
005ca401  and eax, ebx 
005ca403  mov dword ptr [ebp - 8], 0x402030 
005ca40a  push edi 
005ca40b  mov dword ptr [ebp - 4], eax 
005ca40e  mov dword ptr [ebp + 8], edi 
005ca411  call dword ptr [ecx + 4] 
005ca414  xor esi, esi 
005ca416  push 0x5e017c 
005ca41b  lea edx, [ebp - 0x5c] 
005ca41e  mov dword ptr [ebp - 0x5c], esi 
005ca421  push edx 
005ca422  mov dword ptr [ebp - 0x18], esi 
005ca425  mov dword ptr [ebp - 0x1c], esi 
005ca428  mov dword ptr [ebp - 0x20], esi 
005ca42b  mov dword ptr [ebp - 0x24], esi 
005ca42e  mov dword ptr [ebp - 0x28], esi 
005ca431  mov dword ptr [ebp - 0x2c], esi 
005ca434  mov dword ptr [ebp - 0x3c], esi 
005ca437  mov dword ptr [ebp - 0x4c], esi 
005ca43a  mov dword ptr [ebp - 0x6c], esi 
005ca43d  mov dword ptr [ebp - 0x54], ebx 
005ca440  mov dword ptr [ebp - 0x5c], 0x8002 
005ca447  call dword ptr [0x5ea49c] __vbaVarTstNe
005ca44d  test ax, ax 
005ca450  je 0x5ca5f3 
005ca456  mov eax, dword ptr [ebp + 0x10] 
005ca459  cmp word ptr [eax], si 
005ca45c  je 0x5ca4f4 
005ca462  mov eax, dword ptr [0x5e0588] 
005ca467  cmp eax, esi 
005ca469  mov dword ptr [ebp - 0x54], 0xf 
005ca470  mov dword ptr [ebp - 0x5c], 2 
005ca477  jne 0x5ca48e 
005ca479  push 0x5e0588 
005ca47e  push 0x4090f8 
005ca483  call dword ptr [0x5ea460] __vbaNew2
005ca489  mov eax, dword ptr [0x5e0588] 
005ca48e  mov edx, dword ptr [ebp - 0x5c] 
005ca491  sub esp, 0x10 
005ca494  mov ecx, esp 
005ca496  mov dword ptr [ecx], edx 
005ca498  mov edx, dword ptr [ebp - 0x58] 
005ca49b  mov dword ptr [ecx + 4], edx 
005ca49e  mov edx, dword ptr [ebp - 0x54] 
005ca4a1  mov dword ptr [ecx + 8], edx 
005ca4a4  mov edx, dword ptr [ebp - 0x50] 
005ca4a7  mov dword ptr [ecx + 0xc], edx 
005ca4aa  sub esp, 0x10 
005ca4ad  mov edx, esp 
005ca4af  mov ecx, 2 
005ca4b4  mov dword ptr [edx], ecx 
005ca4b6  mov ecx, dword ptr [ebp - 0x68] 
005ca4b9  mov dword ptr [edx + 4], ecx 
005ca4bc  mov ecx, dword ptr [ebp - 0x60] 
005ca4bf  push 2 
005ca4c1  mov dword ptr [edx + 8], ebx 
005ca4c4  push 5 
005ca4c6  mov dword ptr [edx + 0xc], ecx 
005ca4c9  mov edx, dword ptr [eax] 
005ca4cb  push eax 
005ca4cc  call dword ptr [edx + 0x34c] 
005ca4d2  mov esi, dword ptr [0x5ea358] 
005ca4d8  push eax 
005ca4d9  lea eax, [ebp - 0x18] 
005ca4dc  push eax 
005ca4dd  call esi 
005ca4df  push eax 
005ca4e0  call dword ptr [0x5ea2e4] __vbaLateIdCall
005ca4e6  add esp, 0x2c 
005ca4e9  lea ecx, [ebp - 0x18] 
005ca4ec  call dword ptr [0x5ea514] __vbaFreeObj
005ca4f2  jmp 0x5ca4fa 
005ca4f4  mov esi, dword ptr [0x5ea358] 
005ca4fa  mov ecx, dword ptr [edi] 
005ca4fc  push edi 
005ca4fd  call dword ptr [ecx + 0x334] 
005ca503  push eax 
005ca504  lea edx, [ebp - 0x2c] 
005ca507  push edx 
005ca508  call esi 
005ca50a  push 0x40c928 
005ca50f  push 0 
005ca511  push 4 
005ca513  mov ebx, eax 
005ca515  mov eax, dword ptr [edi] 
005ca517  push edi 
005ca518  call dword ptr [eax + 0x36c] 
005ca51e  push eax 
005ca51f  lea ecx, [ebp - 0x18] 
005ca522  push ecx 
005ca523  call esi 
005ca525  push eax 
005ca526  lea edx, [ebp - 0x3c] 
005ca529  push edx 
005ca52a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005ca530  add esp, 0x10 
005ca533  push eax 
005ca534  call dword ptr [0x5ea3d4] __vbaCastObjVar
005ca53a  push eax 
005ca53b  lea eax, [ebp - 0x1c] 
005ca53e  push eax 
005ca53f  call esi 
005ca541  mov edi, eax 
005ca543  lea edx, [ebp - 0x20] 
005ca546  push edx 
005ca547  lea eax, [ebp - 0x4c] 
005ca54a  push eax 
005ca54b  mov dword ptr [ebp - 0x44], 0x1c 
005ca552  mov dword ptr [ebp - 0x4c], 2 
005ca559  mov ecx, dword ptr [edi] 
005ca55b  push edi 
005ca55c  call dword ptr [ecx + 0x24] 
005ca55f  test eax, eax 
005ca561  jge 0x5ca572 
005ca563  push 0x24 
005ca565  push 0x40c928 
005ca56a  push edi 
005ca56b  push eax 
005ca56c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ca572  mov eax, dword ptr [ebp - 0x20] 
005ca575  mov ecx, dword ptr [eax] 
005ca577  lea edx, [ebp - 0x24] 
005ca57a  push edx 
005ca57b  push eax 
005ca57c  mov edi, eax 
005ca57e  call dword ptr [ecx + 0x34] 
005ca581  test eax, eax 
005ca583  jge 0x5ca594 
005ca585  push 0x34 
005ca587  push 0x40c970 
005ca58c  push edi 
005ca58d  push eax 
005ca58e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ca594  mov eax, dword ptr [ebp - 0x24] 
005ca597  push eax 
005ca598  lea eax, [ebp - 0x28] 
005ca59b  mov dword ptr [ebp - 0x24], 0 
005ca5a2  mov edi, dword ptr [ebx] 
005ca5a4  push eax 
005ca5a5  call esi 
005ca5a7  push eax 
005ca5a8  push ebx 
005ca5a9  call dword ptr [edi + 0x5c] 
005ca5ac  test eax, eax 
005ca5ae  jge 0x5ca5bf 
005ca5b0  push 0x5c 
005ca5b2  push 0x40c980 
005ca5b7  push ebx 
005ca5b8  push eax 
005ca5b9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ca5bf  lea ecx, [ebp - 0x2c] 
005ca5c2  push ecx 
005ca5c3  lea edx, [ebp - 0x28] 
005ca5c6  push edx 
005ca5c7  lea eax, [ebp - 0x20] 
005ca5ca  push eax 
005ca5cb  lea ecx, [ebp - 0x1c] 
005ca5ce  push ecx 
005ca5cf  lea edx, [ebp - 0x18] 
005ca5d2  push edx 
005ca5d3  push 5 
005ca5d5  call dword ptr [0x5ea300] __vbaFreeObjList
005ca5db  add esp, 0x18 
005ca5de  lea eax, [ebp - 0x4c] 
005ca5e1  push eax 
005ca5e2  lea ecx, [ebp - 0x3c] 
005ca5e5  push ecx 
005ca5e6  push 2 
005ca5e8  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ca5ee  add esp, 0xc 
005ca5f1  xor esi, esi 
005ca5f3  mov dword ptr [ebp - 4], esi 
005ca5f6  push 0x5ca635 
005ca5fb  jmp 0x5ca634 
005ca5fd  lea edx, [ebp - 0x2c] 
005ca600  push edx 
005ca601  lea eax, [ebp - 0x28] 
005ca604  push eax 
005ca605  lea ecx, [ebp - 0x24] 
005ca608  push ecx 
005ca609  lea edx, [ebp - 0x20] 
005ca60c  push edx 
005ca60d  lea eax, [ebp - 0x1c] 
005ca610  push eax 
005ca611  lea ecx, [ebp - 0x18] 
005ca614  push ecx 
005ca615  push 6 
005ca617  call dword ptr [0x5ea300] __vbaFreeObjList
005ca61d  add esp, 0x1c 
005ca620  lea edx, [ebp - 0x4c] 
005ca623  push edx 
005ca624  lea eax, [ebp - 0x3c] 
005ca627  push eax 
005ca628  push 2 
005ca62a  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ca630  add esp, 0xc 
005ca633  ret  
005ca634  ret  
005ca635  mov eax, dword ptr [ebp + 8] 
005ca638  mov ecx, dword ptr [eax] 
005ca63a  push eax 
005ca63b  call dword ptr [ecx + 8] 
005ca63e  mov ecx, dword ptr [ebp - 0x14] 
005ca641  mov eax, dword ptr [ebp - 4] 
005ca644  pop edi 
005ca645  pop esi 
005ca646  mov dword ptr fs:[0], ecx 
005ca64d  pop ebx 
005ca64e  mov esp, ebp 
005ca650  pop ebp 
005ca651  ret 0x14 
005ca654  nop  
005ca655  nop  
005ca656  nop  
005ca657  nop  
005ca658  nop  
005ca659  nop  
005ca65a  nop  
005ca65b  nop  
005ca65c  nop  
005ca65d  nop  
005ca65e  nop  
005ca65f  nop  
