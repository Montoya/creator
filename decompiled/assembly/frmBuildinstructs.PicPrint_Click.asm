00558720  push ebp 
00558721  mov ebp, esp 
00558723  sub esp, 0xc 
00558726  push 0x402376 
0055872b  mov eax, dword ptr fs:[0] 
00558731  push eax 
00558732  mov dword ptr fs:[0], esp 
00558739  sub esp, 0x48 
0055873c  mov eax, dword ptr [ebp + 8] 
0055873f  push ebx 
00558740  push esi 
00558741  push edi 
00558742  mov ecx, eax 
00558744  and eax, 0xfffffffe 
00558747  mov edx, dword ptr [eax] 
00558749  mov dword ptr [ebp - 0xc], esp 
0055874c  and ecx, 1 
0055874f  mov dword ptr [ebp - 8], 0x4010c0 
00558756  push eax 
00558757  mov dword ptr [ebp - 4], ecx 
0055875a  mov dword ptr [ebp + 8], eax 
0055875d  call dword ptr [edx + 4] 
00558760  xor edi, edi 
00558762  push 0x5e017c 
00558767  lea eax, [ebp - 0x3c] 
0055876a  mov dword ptr [ebp - 0x3c], edi 
0055876d  push eax 
0055876e  mov dword ptr [ebp - 0x18], edi 
00558771  mov dword ptr [ebp - 0x1c], edi 
00558774  mov dword ptr [ebp - 0x2c], edi 
00558777  mov dword ptr [ebp - 0x4c], edi 
0055877a  mov dword ptr [ebp - 0x34], 1 
00558781  mov dword ptr [ebp - 0x3c], 0x8002 
00558788  call dword ptr [0x5ea3c0] __vbaVarTstEq
0055878e  test ax, ax 
00558791  je 0x5587b8 
00558793  mov edx, 0x40daf0 
00558798  lea ecx, [ebp - 0x18] 
0055879b  call dword ptr [0x5ea474] __vbaStrCopy
005587a1  lea ecx, [ebp - 0x18] 
005587a4  push ecx 
005587a5  call 0x5b0550 
005587aa  lea ecx, [ebp - 0x18] 
005587ad  call dword ptr [0x5ea510] __vbaFreeStr
005587b3  jmp 0x5588e3 
005587b8  mov eax, dword ptr [0x5e0574] 
005587bd  cmp eax, edi 
005587bf  jne 0x5587d6 
005587c1  push 0x5e0574 
005587c6  push 0x402f1c 
005587cb  call dword ptr [0x5ea460] __vbaNew2
005587d1  mov eax, dword ptr [0x5e0574] 
005587d6  mov edx, dword ptr [eax] 
005587d8  push edi 
005587d9  push 8 
005587db  push eax 
005587dc  call dword ptr [edx + 0x2fc] 
005587e2  mov ebx, dword ptr [0x5ea358] 
005587e8  push eax 
005587e9  lea eax, [ebp - 0x1c] 
005587ec  push eax 
005587ed  call ebx 
005587ef  push eax 
005587f0  call dword ptr [0x5ea2e4] __vbaLateIdCall
005587f6  add esp, 0xc 
005587f9  lea ecx, [ebp - 0x1c] 
005587fc  call dword ptr [0x5ea514] __vbaFreeObj
00558802  cmp dword ptr [0x5e0574], edi 
00558808  jne 0x55881a 
0055880a  push 0x5e0574 
0055880f  push 0x402f1c 
00558814  call dword ptr [0x5ea460] __vbaNew2
0055881a  mov esi, dword ptr [0x5e0574] 
00558820  mov edx, 0x5e0538 
00558825  lea ecx, [ebp - 0x2c] 
00558828  call dword ptr [0x5ea4d0] __vbaVarCopy
0055882e  mov ecx, dword ptr [esi] 
00558830  lea edx, [ebp - 0x2c] 
00558833  push edx 
00558834  push esi 
00558835  call dword ptr [ecx + 0x6fc] 
0055883b  cmp eax, edi 
0055883d  jge 0x558851 
0055883f  push 0x6fc 
00558844  push 0x40cbb8 
00558849  push esi 
0055884a  push eax 
0055884b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00558851  lea ecx, [ebp - 0x2c] 
00558854  call dword ptr [0x5ea2d8] __vbaFreeVar
0055885a  mov eax, dword ptr [0x5e0588] 
0055885f  test eax, eax 
00558861  mov dword ptr [ebp - 0x34], edi 
00558864  mov edi, 2 
00558869  mov dword ptr [ebp - 0x3c], edi 
0055886c  mov esi, 0x14 
00558871  jne 0x558888 
00558873  push 0x5e0588 
00558878  push 0x4090f8 
0055887d  call dword ptr [0x5ea460] __vbaNew2
00558883  mov eax, dword ptr [0x5e0588] 
00558888  mov edx, dword ptr [ebp - 0x3c] 
0055888b  sub esp, 0x10 
0055888e  mov ecx, esp 
00558890  mov dword ptr [ecx], edx 
00558892  mov edx, dword ptr [ebp - 0x38] 
00558895  mov dword ptr [ecx + 4], edx 
00558898  mov edx, dword ptr [ebp - 0x34] 
0055889b  mov dword ptr [ecx + 8], edx 
0055889e  mov edx, dword ptr [ebp - 0x30] 
005588a1  mov dword ptr [ecx + 0xc], edx 
005588a4  mov edx, dword ptr [ebp - 0x48] 
005588a7  sub esp, 0x10 
005588aa  mov ecx, esp 
005588ac  mov dword ptr [ecx], edi 
005588ae  mov dword ptr [ecx + 4], edx 
005588b1  mov edx, dword ptr [ebp - 0x40] 
005588b4  push 2 
005588b6  mov dword ptr [ecx + 8], esi 
005588b9  push 5 
005588bb  mov dword ptr [ecx + 0xc], edx 
005588be  mov ecx, dword ptr [eax] 
005588c0  push eax 
005588c1  call dword ptr [ecx + 0x34c] 
005588c7  push eax 
005588c8  lea edx, [ebp - 0x1c] 
005588cb  push edx 
005588cc  call ebx 
005588ce  push eax 
005588cf  call dword ptr [0x5ea2e4] __vbaLateIdCall
005588d5  add esp, 0x2c 
005588d8  lea ecx, [ebp - 0x1c] 
005588db  call dword ptr [0x5ea514] __vbaFreeObj
005588e1  xor edi, edi 
005588e3  mov dword ptr [ebp - 4], edi 
005588e6  push 0x55890a 
005588eb  jmp 0x558909 
005588ed  lea ecx, [ebp - 0x18] 
005588f0  call dword ptr [0x5ea510] __vbaFreeStr
005588f6  lea ecx, [ebp - 0x1c] 
005588f9  call dword ptr [0x5ea514] __vbaFreeObj
005588ff  lea ecx, [ebp - 0x2c] 
00558902  call dword ptr [0x5ea2d8] __vbaFreeVar
00558908  ret  
00558909  ret  
0055890a  mov eax, dword ptr [ebp + 8] 
0055890d  mov ecx, dword ptr [eax] 
0055890f  push eax 
00558910  call dword ptr [ecx + 8] 
00558913  mov ecx, dword ptr [ebp - 0x14] 
00558916  mov eax, dword ptr [ebp - 4] 
00558919  pop edi 
0055891a  pop esi 
0055891b  mov dword ptr fs:[0], ecx 
00558922  pop ebx 
00558923  mov esp, ebp 
00558925  pop ebp 
00558926  ret 4 
00558929  nop  
0055892a  nop  
0055892b  nop  
0055892c  nop  
0055892d  nop  
0055892e  nop  
0055892f  nop  
