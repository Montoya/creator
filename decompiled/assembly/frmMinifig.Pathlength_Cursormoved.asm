0058c500  push ebp 
0058c501  mov ebp, esp 
0058c503  sub esp, 0xc 
0058c506  push 0x402376 
0058c50b  mov eax, dword ptr fs:[0] 
0058c511  push eax 
0058c512  mov dword ptr fs:[0], esp 
0058c519  sub esp, 0x68 
0058c51c  push ebx 
0058c51d  push esi 
0058c51e  mov esi, dword ptr [ebp + 8] 
0058c521  push edi 
0058c522  mov eax, esi 
0058c524  and esi, 0xfffffffe 
0058c527  mov ecx, dword ptr [esi] 
0058c529  mov dword ptr [ebp - 0xc], esp 
0058c52c  and eax, 1 
0058c52f  mov dword ptr [ebp - 8], 0x401868 
0058c536  push esi 
0058c537  mov dword ptr [ebp - 4], eax 
0058c53a  mov dword ptr [ebp + 8], esi 
0058c53d  call dword ptr [ecx + 4] 
0058c540  xor ebx, ebx 
0058c542  push 0x5e017c 
0058c547  lea edx, [ebp - 0x5c] 
0058c54a  mov dword ptr [ebp - 0x5c], ebx 
0058c54d  push edx 
0058c54e  mov dword ptr [ebp - 0x18], ebx 
0058c551  mov dword ptr [ebp - 0x1c], ebx 
0058c554  mov dword ptr [ebp - 0x2c], ebx 
0058c557  mov dword ptr [ebp - 0x3c], ebx 
0058c55a  mov dword ptr [ebp - 0x4c], ebx 
0058c55d  mov dword ptr [ebp - 0x6c], ebx 
0058c560  mov dword ptr [ebp - 0x54], 1 
0058c567  mov dword ptr [ebp - 0x5c], 0x8002 
0058c56e  call dword ptr [0x5ea49c] __vbaVarTstNe
0058c574  test ax, ax 
0058c577  je 0x58c736 
0058c57d  cmp word ptr [esi + 0xd0], bx 
0058c584  jne 0x58c5de 
0058c586  cmp dword ptr [0x5e0574], ebx 
0058c58c  jne 0x58c59e 
0058c58e  push 0x5e0574 
0058c593  push 0x402f1c 
0058c598  call dword ptr [0x5ea460] __vbaNew2
0058c59e  mov edi, dword ptr [0x5e0574] 
0058c5a4  mov edx, 0x5e0458 
0058c5a9  lea ecx, [ebp - 0x2c] 
0058c5ac  call dword ptr [0x5ea4d0] __vbaVarCopy
0058c5b2  mov eax, dword ptr [edi] 
0058c5b4  lea ecx, [ebp - 0x2c] 
0058c5b7  push ecx 
0058c5b8  push edi 
0058c5b9  call dword ptr [eax + 0x6fc] 
0058c5bf  cmp eax, ebx 
0058c5c1  jge 0x58c5d5 
0058c5c3  push 0x6fc 
0058c5c8  push 0x40cbb8 
0058c5cd  push edi 
0058c5ce  push eax 
0058c5cf  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058c5d5  lea ecx, [ebp - 0x2c] 
0058c5d8  call dword ptr [0x5ea2d8] __vbaFreeVar
0058c5de  mov word ptr [esi + 0xd0], 0xffff 
0058c5e7  cmp dword ptr [0x5e0588], ebx 
0058c5ed  jne 0x58c5ff 
0058c5ef  push 0x5e0588 
0058c5f4  push 0x4090f8 
0058c5f9  call dword ptr [0x5ea460] __vbaNew2
0058c5ff  mov edi, dword ptr [0x5e0588] 
0058c605  mov edx, dword ptr [edi] 
0058c607  lea eax, [ebp - 0x2c] 
0058c60a  push eax 
0058c60b  push edi 
0058c60c  call dword ptr [edx + 0x754] 
0058c612  cmp eax, ebx 
0058c614  jge 0x58c628 
0058c616  push 0x754 
0058c61b  push 0x40cc9c 
0058c620  push edi 
0058c621  push eax 
0058c622  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058c628  lea ecx, [ebp - 0x2c] 
0058c62b  push ecx 
0058c62c  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058c632  mov edx, dword ptr [esi] 
0058c634  push ebx 
0058c635  mov dword ptr [ebp - 0x44], eax 
0058c638  mov eax, 8 
0058c63d  push 0x68030000 
0058c642  push esi 
0058c643  mov dword ptr [ebp - 0x4c], eax 
0058c646  mov dword ptr [ebp - 0x54], 0x4103a8 
0058c64d  mov dword ptr [ebp - 0x5c], eax 
0058c650  call dword ptr [edx + 0x338] 
0058c656  mov esi, dword ptr [0x5ea358] 
0058c65c  push eax 
0058c65d  lea eax, [ebp - 0x18] 
0058c660  push eax 
0058c661  call esi 
0058c663  push eax 
0058c664  lea ecx, [ebp - 0x3c] 
0058c667  push ecx 
0058c668  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058c66e  add esp, 0x10 
0058c671  push eax 
0058c672  call dword ptr [0x5ea450] __vbaI2Var
0058c678  movsx edi, ax 
0058c67b  mov eax, dword ptr [0x5e0588] 
0058c680  test eax, eax 
0058c682  mov ebx, 3 
0058c687  jne 0x58c69e 
0058c689  push 0x5e0588 
0058c68e  push 0x4090f8 
0058c693  call dword ptr [0x5ea460] __vbaNew2
0058c699  mov eax, dword ptr [0x5e0588] 
0058c69e  mov ecx, dword ptr [ebp - 0x4c] 
0058c6a1  sub esp, 0x10 
0058c6a4  mov edx, esp 
0058c6a6  mov dword ptr [edx], ecx 
0058c6a8  mov ecx, dword ptr [ebp - 0x48] 
0058c6ab  mov dword ptr [edx + 4], ecx 
0058c6ae  mov ecx, dword ptr [ebp - 0x44] 
0058c6b1  mov dword ptr [edx + 8], ecx 
0058c6b4  mov ecx, dword ptr [ebp - 0x40] 
0058c6b7  mov dword ptr [edx + 0xc], ecx 
0058c6ba  mov ecx, dword ptr [ebp - 0x5c] 
0058c6bd  sub esp, 0x10 
0058c6c0  mov edx, esp 
0058c6c2  mov dword ptr [edx], ecx 
0058c6c4  mov ecx, dword ptr [ebp - 0x58] 
0058c6c7  mov dword ptr [edx + 4], ecx 
0058c6ca  mov ecx, dword ptr [ebp - 0x54] 
0058c6cd  mov dword ptr [edx + 8], ecx 
0058c6d0  mov ecx, dword ptr [ebp - 0x50] 
0058c6d3  mov dword ptr [edx + 0xc], ecx 
0058c6d6  mov ecx, dword ptr [ebp - 0x68] 
0058c6d9  sub esp, 0x10 
0058c6dc  mov edx, esp 
0058c6de  mov dword ptr [edx], ebx 
0058c6e0  mov dword ptr [edx + 4], ecx 
0058c6e3  mov ecx, dword ptr [ebp - 0x60] 
0058c6e6  push 3 
0058c6e8  mov dword ptr [edx + 8], edi 
0058c6eb  push 0x1d 
0058c6ed  mov dword ptr [edx + 0xc], ecx 
0058c6f0  mov edx, dword ptr [eax] 
0058c6f2  push eax 
0058c6f3  call dword ptr [edx + 0x34c] 
0058c6f9  push eax 
0058c6fa  lea eax, [ebp - 0x1c] 
0058c6fd  push eax 
0058c6fe  call esi 
0058c700  push eax 
0058c701  call dword ptr [0x5ea2e4] __vbaLateIdCall
0058c707  add esp, 0x3c 
0058c70a  lea ecx, [ebp - 0x1c] 
0058c70d  push ecx 
0058c70e  lea edx, [ebp - 0x18] 
0058c711  push edx 
0058c712  push 2 
0058c714  call dword ptr [0x5ea300] __vbaFreeObjList
0058c71a  add esp, 0xc 
0058c71d  lea eax, [ebp - 0x4c] 
0058c720  push eax 
0058c721  lea ecx, [ebp - 0x2c] 
0058c724  push ecx 
0058c725  lea edx, [ebp - 0x3c] 
0058c728  push edx 
0058c729  push 3 
0058c72b  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058c731  add esp, 0x10 
0058c734  xor ebx, ebx 
0058c736  mov dword ptr [ebp - 4], ebx 
0058c739  push 0x58c76c 
0058c73e  jmp 0x58c76b 
0058c740  lea eax, [ebp - 0x1c] 
0058c743  push eax 
0058c744  lea ecx, [ebp - 0x18] 
0058c747  push ecx 
0058c748  push 2 
0058c74a  call dword ptr [0x5ea300] __vbaFreeObjList
0058c750  add esp, 0xc 
0058c753  lea edx, [ebp - 0x4c] 
0058c756  push edx 
0058c757  lea eax, [ebp - 0x3c] 
0058c75a  push eax 
0058c75b  lea ecx, [ebp - 0x2c] 
0058c75e  push ecx 
0058c75f  push 3 
0058c761  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058c767  add esp, 0x10 
0058c76a  ret  
0058c76b  ret  
0058c76c  mov eax, dword ptr [ebp + 8] 
0058c76f  mov edx, dword ptr [eax] 
0058c771  push eax 
0058c772  call dword ptr [edx + 8] 
0058c775  mov ecx, dword ptr [ebp - 0x14] 
0058c778  mov eax, dword ptr [ebp - 4] 
0058c77b  pop edi 
0058c77c  pop esi 
0058c77d  mov dword ptr fs:[0], ecx 
0058c784  pop ebx 
0058c785  mov esp, ebp 
0058c787  pop ebp 
0058c788  ret 4 
0058c78b  nop  
0058c78c  nop  
0058c78d  nop  
0058c78e  nop  
0058c78f  nop  
