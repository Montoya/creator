005bc2b0  push ebp 
005bc2b1  mov ebp, esp 
005bc2b3  sub esp, 0xc 
005bc2b6  push 0x402376 
005bc2bb  mov eax, dword ptr fs:[0] 
005bc2c1  push eax 
005bc2c2  mov dword ptr fs:[0], esp 
005bc2c9  sub esp, 0x94 
005bc2cf  push ebx 
005bc2d0  push esi 
005bc2d1  push edi 
005bc2d2  mov eax, 2 
005bc2d7  mov dword ptr [ebp - 0xc], esp 
005bc2da  mov dword ptr [ebp - 0x4c], eax 
005bc2dd  mov dword ptr [ebp - 0x5c], eax 
005bc2e0  mov dword ptr [ebp - 0x6c], eax 
005bc2e3  lea eax, [ebp - 0x4c] 
005bc2e6  push eax 
005bc2e7  lea ecx, [ebp - 0x5c] 
005bc2ea  push ecx 
005bc2eb  lea edx, [ebp - 0x6c] 
005bc2ee  push edx 
005bc2ef  xor ebx, ebx 
005bc2f1  lea eax, [ebp - 0x9c] 
005bc2f7  push eax 
005bc2f8  lea ecx, [ebp - 0x8c] 
005bc2fe  push ecx 
005bc2ff  lea edx, [ebp - 0x34] 
005bc302  push edx 
005bc303  mov dword ptr [ebp - 8], 0x401f48 
005bc30a  mov dword ptr [ebp - 0x24], ebx 
005bc30d  mov dword ptr [ebp - 0x34], ebx 
005bc310  mov dword ptr [ebp - 0x38], ebx 
005bc313  mov dword ptr [ebp - 0x3c], ebx 
005bc316  mov dword ptr [ebp - 0x8c], ebx 
005bc31c  mov dword ptr [ebp - 0x9c], ebx 
005bc322  mov dword ptr [ebp - 0x44], 1 
005bc329  mov dword ptr [ebp - 0x54], 3 
005bc330  mov dword ptr [ebp - 0x64], ebx 
005bc333  call dword ptr [0x5ea340] __vbaVarForInit
005bc339  mov edi, dword ptr [0x5ea324] 
005bc33f  cmp eax, ebx 
005bc341  mov eax, dword ptr [0x5e05b0] 
005bc346  je 0x5bc3f2 
005bc34c  cmp eax, ebx 
005bc34e  jne 0x5bc365 
005bc350  push 0x5e05b0 
005bc355  push 0x40802c 
005bc35a  call dword ptr [0x5ea460] __vbaNew2
005bc360  mov eax, dword ptr [0x5e05b0] 
005bc365  mov ecx, dword ptr [eax] 
005bc367  push eax 
005bc368  call dword ptr [ecx + 0x31c] 
005bc36e  push eax 
005bc36f  lea edx, [ebp - 0x38] 
005bc372  push edx 
005bc373  call dword ptr [0x5ea358] __vbaObjSet
005bc379  mov esi, eax 
005bc37b  mov ebx, dword ptr [esi] 
005bc37d  lea eax, [ebp - 0x3c] 
005bc380  push eax 
005bc381  lea ecx, [ebp - 0x34] 
005bc384  push ecx 
005bc385  call dword ptr [0x5ea450] __vbaI2Var
005bc38b  push eax 
005bc38c  push esi 
005bc38d  call dword ptr [ebx + 0x40] 
005bc390  xor ebx, ebx 
005bc392  cmp eax, ebx 
005bc394  jge 0x5bc3a1 
005bc396  push 0x40 
005bc398  push 0x40dadc 
005bc39d  push esi 
005bc39e  push eax 
005bc39f  call edi 
005bc3a1  mov eax, dword ptr [ebp - 0x3c] 
005bc3a4  mov edx, dword ptr [eax] 
005bc3a6  push ebx 
005bc3a7  push eax 
005bc3a8  mov esi, eax 
005bc3aa  call dword ptr [edx + 0x9c] 
005bc3b0  cmp eax, ebx 
005bc3b2  jge 0x5bc3c2 
005bc3b4  push 0x9c 
005bc3b9  push 0x40d8e0 
005bc3be  push esi 
005bc3bf  push eax 
005bc3c0  call edi 
005bc3c2  lea eax, [ebp - 0x3c] 
005bc3c5  push eax 
005bc3c6  lea ecx, [ebp - 0x38] 
005bc3c9  push ecx 
005bc3ca  push 2 
005bc3cc  call dword ptr [0x5ea300] __vbaFreeObjList
005bc3d2  add esp, 0xc 
005bc3d5  lea edx, [ebp - 0x9c] 
005bc3db  push edx 
005bc3dc  lea eax, [ebp - 0x8c] 
005bc3e2  push eax 
005bc3e3  lea ecx, [ebp - 0x34] 
005bc3e6  push ecx 
005bc3e7  call dword ptr [0x5ea508] __vbaVarForNext
005bc3ed  jmp 0x5bc33f 
005bc3f2  cmp eax, ebx 
005bc3f4  jne 0x5bc40b 
005bc3f6  push 0x5e05b0 
005bc3fb  push 0x40802c 
005bc400  call dword ptr [0x5ea460] __vbaNew2
005bc406  mov eax, dword ptr [0x5e05b0] 
005bc40b  mov edx, dword ptr [eax] 
005bc40d  push eax 
005bc40e  call dword ptr [edx + 0x338] 
005bc414  push eax 
005bc415  lea eax, [ebp - 0x38] 
005bc418  push eax 
005bc419  call dword ptr [0x5ea358] __vbaObjSet
005bc41f  mov esi, eax 
005bc421  mov ecx, dword ptr [esi] 
005bc423  push ebx 
005bc424  push esi 
005bc425  call dword ptr [ecx + 0x8c] 
005bc42b  cmp eax, ebx 
005bc42d  jge 0x5bc43d 
005bc42f  push 0x8c 
005bc434  push 0x410a68 
005bc439  push esi 
005bc43a  push eax 
005bc43b  call edi 
005bc43d  lea ecx, [ebp - 0x38] 
005bc440  call dword ptr [0x5ea514] __vbaFreeObj
005bc446  push 0x5bc493 
005bc44b  jmp 0x5bc470 
005bc44d  test byte ptr [ebp - 4], 4 
005bc451  je 0x5bc45c 
005bc453  lea ecx, [ebp - 0x24] 
005bc456  call dword ptr [0x5ea2d8] __vbaFreeVar
005bc45c  lea edx, [ebp - 0x3c] 
005bc45f  push edx 
005bc460  lea eax, [ebp - 0x38] 
005bc463  push eax 
005bc464  push 2 
005bc466  call dword ptr [0x5ea300] __vbaFreeObjList
005bc46c  add esp, 0xc 
005bc46f  ret  
005bc470  lea ecx, [ebp - 0x9c] 
005bc476  push ecx 
005bc477  lea edx, [ebp - 0x8c] 
005bc47d  push edx 
005bc47e  push 2 
005bc480  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bc486  add esp, 0xc 
005bc489  lea ecx, [ebp - 0x34] 
005bc48c  jmp dword ptr [0x5ea2d8] __vbaFreeVar
005bc492  ret  
005bc493  mov eax, dword ptr [ebp + 8] 
005bc496  mov edx, dword ptr [ebp - 0x24] 
005bc499  mov ecx, eax 
005bc49b  mov dword ptr [ecx], edx 
005bc49d  mov edx, dword ptr [ebp - 0x20] 
005bc4a0  mov dword ptr [ecx + 4], edx 
005bc4a3  mov edx, dword ptr [ebp - 0x1c] 
005bc4a6  mov dword ptr [ecx + 8], edx 
005bc4a9  mov edx, dword ptr [ebp - 0x18] 
005bc4ac  pop edi 
005bc4ad  mov dword ptr [ecx + 0xc], edx 
005bc4b0  mov ecx, dword ptr [ebp - 0x14] 
005bc4b3  pop esi 
005bc4b4  mov dword ptr fs:[0], ecx 
005bc4bb  pop ebx 
005bc4bc  mov esp, ebp 
005bc4be  pop ebp 
005bc4bf  ret 4 
005bc4c2  nop  
005bc4c3  nop  
005bc4c4  nop  
005bc4c5  nop  
005bc4c6  nop  
005bc4c7  nop  
005bc4c8  nop  
005bc4c9  nop  
005bc4ca  nop  
005bc4cb  nop  
005bc4cc  nop  
005bc4cd  nop  
005bc4ce  nop  
005bc4cf  nop  
