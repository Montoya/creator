0058c270  push ebp 
0058c271  mov ebp, esp 
0058c273  sub esp, 0xc 
0058c276  push 0x402376 
0058c27b  mov eax, dword ptr fs:[0] 
0058c281  push eax 
0058c282  mov dword ptr fs:[0], esp 
0058c289  sub esp, 0x68 
0058c28c  push ebx 
0058c28d  push esi 
0058c28e  mov esi, dword ptr [ebp + 8] 
0058c291  push edi 
0058c292  mov eax, esi 
0058c294  and esi, 0xfffffffe 
0058c297  mov ecx, dword ptr [esi] 
0058c299  mov dword ptr [ebp - 0xc], esp 
0058c29c  and eax, 1 
0058c29f  mov dword ptr [ebp - 8], 0x401858 
0058c2a6  push esi 
0058c2a7  mov dword ptr [ebp - 4], eax 
0058c2aa  mov dword ptr [ebp + 8], esi 
0058c2ad  call dword ptr [ecx + 4] 
0058c2b0  xor ebx, ebx 
0058c2b2  push 0x5e017c 
0058c2b7  lea edx, [ebp - 0x5c] 
0058c2ba  mov dword ptr [ebp - 0x5c], ebx 
0058c2bd  push edx 
0058c2be  mov dword ptr [ebp - 0x18], ebx 
0058c2c1  mov dword ptr [ebp - 0x1c], ebx 
0058c2c4  mov dword ptr [ebp - 0x2c], ebx 
0058c2c7  mov dword ptr [ebp - 0x3c], ebx 
0058c2ca  mov dword ptr [ebp - 0x4c], ebx 
0058c2cd  mov dword ptr [ebp - 0x6c], ebx 
0058c2d0  mov dword ptr [ebp - 0x54], 1 
0058c2d7  mov dword ptr [ebp - 0x5c], 0x8002 
0058c2de  call dword ptr [0x5ea49c] __vbaVarTstNe
0058c2e4  test ax, ax 
0058c2e7  je 0x58c4a6 
0058c2ed  cmp word ptr [esi + 0xd0], bx 
0058c2f4  jne 0x58c34e 
0058c2f6  cmp dword ptr [0x5e0574], ebx 
0058c2fc  jne 0x58c30e 
0058c2fe  push 0x5e0574 
0058c303  push 0x402f1c 
0058c308  call dword ptr [0x5ea460] __vbaNew2
0058c30e  mov edi, dword ptr [0x5e0574] 
0058c314  mov edx, 0x5e0458 
0058c319  lea ecx, [ebp - 0x2c] 
0058c31c  call dword ptr [0x5ea4d0] __vbaVarCopy
0058c322  mov eax, dword ptr [edi] 
0058c324  lea ecx, [ebp - 0x2c] 
0058c327  push ecx 
0058c328  push edi 
0058c329  call dword ptr [eax + 0x6fc] 
0058c32f  cmp eax, ebx 
0058c331  jge 0x58c345 
0058c333  push 0x6fc 
0058c338  push 0x40cbb8 
0058c33d  push edi 
0058c33e  push eax 
0058c33f  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058c345  lea ecx, [ebp - 0x2c] 
0058c348  call dword ptr [0x5ea2d8] __vbaFreeVar
0058c34e  mov word ptr [esi + 0xd0], 0xffff 
0058c357  cmp dword ptr [0x5e0588], ebx 
0058c35d  jne 0x58c36f 
0058c35f  push 0x5e0588 
0058c364  push 0x4090f8 
0058c369  call dword ptr [0x5ea460] __vbaNew2
0058c36f  mov edi, dword ptr [0x5e0588] 
0058c375  mov edx, dword ptr [edi] 
0058c377  lea eax, [ebp - 0x2c] 
0058c37a  push eax 
0058c37b  push edi 
0058c37c  call dword ptr [edx + 0x754] 
0058c382  cmp eax, ebx 
0058c384  jge 0x58c398 
0058c386  push 0x754 
0058c38b  push 0x40cc9c 
0058c390  push edi 
0058c391  push eax 
0058c392  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058c398  lea ecx, [ebp - 0x2c] 
0058c39b  push ecx 
0058c39c  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058c3a2  mov edx, dword ptr [esi] 
0058c3a4  push ebx 
0058c3a5  mov dword ptr [ebp - 0x44], eax 
0058c3a8  mov eax, 8 
0058c3ad  push 0x68030000 
0058c3b2  push esi 
0058c3b3  mov dword ptr [ebp - 0x4c], eax 
0058c3b6  mov dword ptr [ebp - 0x54], 0x41038c 
0058c3bd  mov dword ptr [ebp - 0x5c], eax 
0058c3c0  call dword ptr [edx + 0x33c] 
0058c3c6  mov esi, dword ptr [0x5ea358] 
0058c3cc  push eax 
0058c3cd  lea eax, [ebp - 0x18] 
0058c3d0  push eax 
0058c3d1  call esi 
0058c3d3  push eax 
0058c3d4  lea ecx, [ebp - 0x3c] 
0058c3d7  push ecx 
0058c3d8  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058c3de  add esp, 0x10 
0058c3e1  push eax 
0058c3e2  call dword ptr [0x5ea450] __vbaI2Var
0058c3e8  movsx edi, ax 
0058c3eb  mov eax, dword ptr [0x5e0588] 
0058c3f0  test eax, eax 
0058c3f2  mov ebx, 3 
0058c3f7  jne 0x58c40e 
0058c3f9  push 0x5e0588 
0058c3fe  push 0x4090f8 
0058c403  call dword ptr [0x5ea460] __vbaNew2
0058c409  mov eax, dword ptr [0x5e0588] 
0058c40e  mov ecx, dword ptr [ebp - 0x4c] 
0058c411  sub esp, 0x10 
0058c414  mov edx, esp 
0058c416  mov dword ptr [edx], ecx 
0058c418  mov ecx, dword ptr [ebp - 0x48] 
0058c41b  mov dword ptr [edx + 4], ecx 
0058c41e  mov ecx, dword ptr [ebp - 0x44] 
0058c421  mov dword ptr [edx + 8], ecx 
0058c424  mov ecx, dword ptr [ebp - 0x40] 
0058c427  mov dword ptr [edx + 0xc], ecx 
0058c42a  mov ecx, dword ptr [ebp - 0x5c] 
0058c42d  sub esp, 0x10 
0058c430  mov edx, esp 
0058c432  mov dword ptr [edx], ecx 
0058c434  mov ecx, dword ptr [ebp - 0x58] 
0058c437  mov dword ptr [edx + 4], ecx 
0058c43a  mov ecx, dword ptr [ebp - 0x54] 
0058c43d  mov dword ptr [edx + 8], ecx 
0058c440  mov ecx, dword ptr [ebp - 0x50] 
0058c443  mov dword ptr [edx + 0xc], ecx 
0058c446  mov ecx, dword ptr [ebp - 0x68] 
0058c449  sub esp, 0x10 
0058c44c  mov edx, esp 
0058c44e  mov dword ptr [edx], ebx 
0058c450  mov dword ptr [edx + 4], ecx 
0058c453  mov ecx, dword ptr [ebp - 0x60] 
0058c456  push 3 
0058c458  mov dword ptr [edx + 8], edi 
0058c45b  push 0x1d 
0058c45d  mov dword ptr [edx + 0xc], ecx 
0058c460  mov edx, dword ptr [eax] 
0058c462  push eax 
0058c463  call dword ptr [edx + 0x34c] 
0058c469  push eax 
0058c46a  lea eax, [ebp - 0x1c] 
0058c46d  push eax 
0058c46e  call esi 
0058c470  push eax 
0058c471  call dword ptr [0x5ea2e4] __vbaLateIdCall
0058c477  add esp, 0x3c 
0058c47a  lea ecx, [ebp - 0x1c] 
0058c47d  push ecx 
0058c47e  lea edx, [ebp - 0x18] 
0058c481  push edx 
0058c482  push 2 
0058c484  call dword ptr [0x5ea300] __vbaFreeObjList
0058c48a  add esp, 0xc 
0058c48d  lea eax, [ebp - 0x4c] 
0058c490  push eax 
0058c491  lea ecx, [ebp - 0x2c] 
0058c494  push ecx 
0058c495  lea edx, [ebp - 0x3c] 
0058c498  push edx 
0058c499  push 3 
0058c49b  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058c4a1  add esp, 0x10 
0058c4a4  xor ebx, ebx 
0058c4a6  mov dword ptr [ebp - 4], ebx 
0058c4a9  push 0x58c4dc 
0058c4ae  jmp 0x58c4db 
0058c4b0  lea eax, [ebp - 0x1c] 
0058c4b3  push eax 
0058c4b4  lea ecx, [ebp - 0x18] 
0058c4b7  push ecx 
0058c4b8  push 2 
0058c4ba  call dword ptr [0x5ea300] __vbaFreeObjList
0058c4c0  add esp, 0xc 
0058c4c3  lea edx, [ebp - 0x4c] 
0058c4c6  push edx 
0058c4c7  lea eax, [ebp - 0x3c] 
0058c4ca  push eax 
0058c4cb  lea ecx, [ebp - 0x2c] 
0058c4ce  push ecx 
0058c4cf  push 3 
0058c4d1  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058c4d7  add esp, 0x10 
0058c4da  ret  
0058c4db  ret  
0058c4dc  mov eax, dword ptr [ebp + 8] 
0058c4df  mov edx, dword ptr [eax] 
0058c4e1  push eax 
0058c4e2  call dword ptr [edx + 8] 
0058c4e5  mov ecx, dword ptr [ebp - 0x14] 
0058c4e8  mov eax, dword ptr [ebp - 4] 
0058c4eb  pop edi 
0058c4ec  pop esi 
0058c4ed  mov dword ptr fs:[0], ecx 
0058c4f4  pop ebx 
0058c4f5  mov esp, ebp 
0058c4f7  pop ebp 
0058c4f8  ret 4 
0058c4fb  nop  
0058c4fc  nop  
0058c4fd  nop  
0058c4fe  nop  
0058c4ff  nop  
