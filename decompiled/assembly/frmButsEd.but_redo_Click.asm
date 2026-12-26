00565000  push ebp 
00565001  mov ebp, esp 
00565003  sub esp, 0xc 
00565006  push 0x402376 
0056500b  mov eax, dword ptr fs:[0] 
00565011  push eax 
00565012  mov dword ptr fs:[0], esp 
00565019  sub esp, 0x38 
0056501c  push ebx 
0056501d  push esi 
0056501e  push edi 
0056501f  mov edi, dword ptr [ebp + 8] 
00565022  mov eax, edi 
00565024  and edi, 0xfffffffe 
00565027  mov ecx, dword ptr [edi] 
00565029  mov dword ptr [ebp - 0xc], esp 
0056502c  and eax, 1 
0056502f  mov dword ptr [ebp - 8], 0x4011f8 
00565036  push edi 
00565037  mov dword ptr [ebp - 4], eax 
0056503a  mov dword ptr [ebp + 8], edi 
0056503d  call dword ptr [ecx + 4] 
00565040  xor esi, esi 
00565042  push 0x5e017c 
00565047  lea edx, [ebp - 0x3c] 
0056504a  mov dword ptr [ebp - 0x3c], esi 
0056504d  push edx 
0056504e  mov dword ptr [ebp - 0x18], esi 
00565051  mov dword ptr [ebp - 0x1c], esi 
00565054  mov dword ptr [ebp - 0x2c], esi 
00565057  mov dword ptr [ebp - 0x34], 1 
0056505e  mov dword ptr [ebp - 0x3c], 0x8002 
00565065  call dword ptr [0x5ea3c0] __vbaVarTstEq
0056506b  test ax, ax 
0056506e  je 0x5650ad 
00565070  lea edx, [ebp - 0x3c] 
00565073  mov ecx, 0x5e063c 
00565078  mov dword ptr [ebp - 0x34], esi 
0056507b  mov dword ptr [ebp - 0x3c], 2 
00565082  call dword ptr [0x5ea2cc] __vbaVarMove
00565088  mov edx, 0x40e9d8 
0056508d  lea ecx, [ebp - 0x18] 
00565090  call dword ptr [0x5ea474] __vbaStrCopy
00565096  lea eax, [ebp - 0x18] 
00565099  push eax 
0056509a  call 0x5b0550 
0056509f  lea ecx, [ebp - 0x18] 
005650a2  call dword ptr [0x5ea510] __vbaFreeStr
005650a8  jmp 0x5651e6 
005650ad  call 0x5abb80 
005650b2  mov eax, dword ptr [0x5e0574] 
005650b7  cmp eax, esi 
005650b9  mov word ptr [0x5e0072], si 
005650c0  jne 0x5650d7 
005650c2  push 0x5e0574 
005650c7  push 0x402f1c 
005650cc  call dword ptr [0x5ea460] __vbaNew2
005650d2  mov eax, dword ptr [0x5e0574] 
005650d7  mov ecx, dword ptr [eax] 
005650d9  push esi 
005650da  push 8 
005650dc  push eax 
005650dd  call dword ptr [ecx + 0x2fc] 
005650e3  mov ebx, dword ptr [0x5ea358] 
005650e9  push eax 
005650ea  lea edx, [ebp - 0x1c] 
005650ed  push edx 
005650ee  call ebx 
005650f0  push eax 
005650f1  call dword ptr [0x5ea2e4] __vbaLateIdCall
005650f7  add esp, 0xc 
005650fa  lea ecx, [ebp - 0x1c] 
005650fd  call dword ptr [0x5ea514] __vbaFreeObj
00565103  cmp dword ptr [0x5e0574], esi 
00565109  jne 0x56511b 
0056510b  push 0x5e0574 
00565110  push 0x402f1c 
00565115  call dword ptr [0x5ea460] __vbaNew2
0056511b  mov esi, dword ptr [0x5e0574] 
00565121  mov edx, 0x5e04f8 
00565126  lea ecx, [ebp - 0x2c] 
00565129  call dword ptr [0x5ea4d0] __vbaVarCopy
0056512f  mov eax, dword ptr [esi] 
00565131  lea ecx, [ebp - 0x2c] 
00565134  push ecx 
00565135  push esi 
00565136  call dword ptr [eax + 0x6fc] 
0056513c  test eax, eax 
0056513e  jge 0x565152 
00565140  push 0x6fc 
00565145  push 0x40cbb8 
0056514a  push esi 
0056514b  push eax 
0056514c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00565152  lea ecx, [ebp - 0x2c] 
00565155  call dword ptr [0x5ea2d8] __vbaFreeVar
0056515b  mov edx, dword ptr [edi] 
0056515d  push edi 
0056515e  call dword ptr [edx + 0x318] 
00565164  push eax 
00565165  lea eax, [ebp - 0x1c] 
00565168  push eax 
00565169  call ebx 
0056516b  mov esi, eax 
0056516d  mov ebx, dword ptr [esi] 
0056516f  push 0 
00565171  call dword ptr [0x5ea2b8] __vbaStrI2
00565177  mov edx, eax 
00565179  lea ecx, [ebp - 0x18] 
0056517c  call dword ptr [0x5ea4e8] __vbaStrMove
00565182  push eax 
00565183  push esi 
00565184  call dword ptr [ebx + 0x74] 
00565187  test eax, eax 
00565189  jge 0x56519a 
0056518b  push 0x74 
0056518d  push 0x40e0fc 
00565192  push esi 
00565193  push eax 
00565194  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056519a  lea ecx, [ebp - 0x18] 
0056519d  call dword ptr [0x5ea510] __vbaFreeStr
005651a3  mov ebx, dword ptr [0x5ea514] 
005651a9  lea ecx, [ebp - 0x1c] 
005651ac  call ebx 
005651ae  mov ecx, dword ptr [edi] 
005651b0  push edi 
005651b1  call dword ptr [ecx + 0x318] 
005651b7  push eax 
005651b8  lea edx, [ebp - 0x1c] 
005651bb  push edx 
005651bc  call dword ptr [0x5ea358] __vbaObjSet
005651c2  mov esi, eax 
005651c4  mov eax, dword ptr [esi] 
005651c6  push -1 
005651c8  push esi 
005651c9  call dword ptr [eax + 0x5c] 
005651cc  test eax, eax 
005651ce  jge 0x5651df 
005651d0  push 0x5c 
005651d2  push 0x40e0fc 
005651d7  push esi 
005651d8  push eax 
005651d9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005651df  lea ecx, [ebp - 0x1c] 
005651e2  call ebx 
005651e4  xor esi, esi 
005651e6  mov dword ptr [ebp - 4], esi 
005651e9  push 0x56520d 
005651ee  jmp 0x56520c 
005651f0  lea ecx, [ebp - 0x18] 
005651f3  call dword ptr [0x5ea510] __vbaFreeStr
005651f9  lea ecx, [ebp - 0x1c] 
005651fc  call dword ptr [0x5ea514] __vbaFreeObj
00565202  lea ecx, [ebp - 0x2c] 
00565205  call dword ptr [0x5ea2d8] __vbaFreeVar
0056520b  ret  
0056520c  ret  
0056520d  mov eax, dword ptr [ebp + 8] 
00565210  mov ecx, dword ptr [eax] 
00565212  push eax 
00565213  call dword ptr [ecx + 8] 
00565216  mov ecx, dword ptr [ebp - 0x14] 
00565219  mov eax, dword ptr [ebp - 4] 
0056521c  pop edi 
0056521d  pop esi 
0056521e  mov dword ptr fs:[0], ecx 
00565225  pop ebx 
00565226  mov esp, ebp 
00565228  pop ebp 
00565229  ret 4 
0056522c  nop  
0056522d  nop  
0056522e  nop  
0056522f  nop  
