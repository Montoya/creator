005ca190  push ebp 
005ca191  mov ebp, esp 
005ca193  sub esp, 0xc 
005ca196  push 0x402376 
005ca19b  mov eax, dword ptr fs:[0] 
005ca1a1  push eax 
005ca1a2  mov dword ptr fs:[0], esp 
005ca1a9  sub esp, 0x58 
005ca1ac  push ebx 
005ca1ad  push esi 
005ca1ae  mov esi, dword ptr [ebp + 8] 
005ca1b1  push edi 
005ca1b2  mov eax, esi 
005ca1b4  and esi, 0xfffffffe 
005ca1b7  mov ecx, dword ptr [esi] 
005ca1b9  mov dword ptr [ebp - 0xc], esp 
005ca1bc  and eax, 1 
005ca1bf  mov dword ptr [ebp - 8], 0x402020 
005ca1c6  push esi 
005ca1c7  mov dword ptr [ebp - 4], eax 
005ca1ca  mov dword ptr [ebp + 8], esi 
005ca1cd  call dword ptr [ecx + 4] 
005ca1d0  xor ebx, ebx 
005ca1d2  push 0x5e017c 
005ca1d7  lea edx, [ebp - 0x3c] 
005ca1da  mov dword ptr [ebp - 0x3c], ebx 
005ca1dd  push edx 
005ca1de  mov dword ptr [ebp - 0x18], ebx 
005ca1e1  mov dword ptr [ebp - 0x1c], ebx 
005ca1e4  mov dword ptr [ebp - 0x2c], ebx 
005ca1e7  mov dword ptr [ebp - 0x4c], ebx 
005ca1ea  mov dword ptr [ebp - 0x5c], ebx 
005ca1ed  mov dword ptr [ebp - 0x34], 1 
005ca1f4  mov dword ptr [ebp - 0x3c], 0x8002 
005ca1fb  call dword ptr [0x5ea49c] __vbaVarTstNe
005ca201  test ax, ax 
005ca204  je 0x5ca377 
005ca20a  cmp word ptr [esi + 0xa4], bx 
005ca211  jne 0x5ca26b 
005ca213  cmp dword ptr [0x5e0574], ebx 
005ca219  jne 0x5ca22b 
005ca21b  push 0x5e0574 
005ca220  push 0x402f1c 
005ca225  call dword ptr [0x5ea460] __vbaNew2
005ca22b  mov edi, dword ptr [0x5e0574] 
005ca231  mov edx, 0x5e0458 
005ca236  lea ecx, [ebp - 0x2c] 
005ca239  call dword ptr [0x5ea4d0] __vbaVarCopy
005ca23f  mov eax, dword ptr [edi] 
005ca241  lea ecx, [ebp - 0x2c] 
005ca244  push ecx 
005ca245  push edi 
005ca246  call dword ptr [eax + 0x6fc] 
005ca24c  cmp eax, ebx 
005ca24e  jge 0x5ca262 
005ca250  push 0x6fc 
005ca255  push 0x40cbb8 
005ca25a  push edi 
005ca25b  push eax 
005ca25c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ca262  lea ecx, [ebp - 0x2c] 
005ca265  call dword ptr [0x5ea2d8] __vbaFreeVar
005ca26b  mov edx, dword ptr [esi] 
005ca26d  push 0 
005ca26f  push 0x68030000 
005ca274  mov ebx, 8 
005ca279  push esi 
005ca27a  mov word ptr [esi + 0xa4], 0xffff 
005ca283  mov dword ptr [ebp - 0x34], 0x413070 
005ca28a  mov dword ptr [ebp - 0x3c], ebx 
005ca28d  mov edi, 0x411520 
005ca292  call dword ptr [edx + 0x350] 
005ca298  mov esi, dword ptr [0x5ea358] 
005ca29e  push eax 
005ca29f  lea eax, [ebp - 0x18] 
005ca2a2  push eax 
005ca2a3  call esi 
005ca2a5  push eax 
005ca2a6  lea ecx, [ebp - 0x2c] 
005ca2a9  push ecx 
005ca2aa  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005ca2b0  add esp, 0x10 
005ca2b3  push eax 
005ca2b4  call dword ptr [0x5ea450] __vbaI2Var
005ca2ba  mov dx, 0x64 
005ca2be  sub dx, ax 
005ca2c1  jo 0x5ca3be 
005ca2c7  movsx eax, dx 
005ca2ca  mov dword ptr [ebp - 0x54], eax 
005ca2cd  mov eax, dword ptr [0x5e0588] 
005ca2d2  test eax, eax 
005ca2d4  jne 0x5ca2eb 
005ca2d6  push 0x5e0588 
005ca2db  push 0x4090f8 
005ca2e0  call dword ptr [0x5ea460] __vbaNew2
005ca2e6  mov eax, dword ptr [0x5e0588] 
005ca2eb  mov edx, dword ptr [ebp - 0x3c] 
005ca2ee  sub esp, 0x10 
005ca2f1  mov ecx, esp 
005ca2f3  mov dword ptr [ecx], edx 
005ca2f5  mov edx, dword ptr [ebp - 0x38] 
005ca2f8  mov dword ptr [ecx + 4], edx 
005ca2fb  mov edx, dword ptr [ebp - 0x34] 
005ca2fe  mov dword ptr [ecx + 8], edx 
005ca301  mov edx, dword ptr [ebp - 0x30] 
005ca304  mov dword ptr [ecx + 0xc], edx 
005ca307  mov edx, dword ptr [ebp - 0x48] 
005ca30a  sub esp, 0x10 
005ca30d  mov ecx, esp 
005ca30f  mov dword ptr [ecx], ebx 
005ca311  mov dword ptr [ecx + 4], edx 
005ca314  mov edx, dword ptr [ebp - 0x40] 
005ca317  mov dword ptr [ecx + 8], edi 
005ca31a  mov dword ptr [ecx + 0xc], edx 
005ca31d  sub esp, 0x10 
005ca320  mov edx, esp 
005ca322  mov ecx, 3 
005ca327  mov dword ptr [edx], ecx 
005ca329  mov ecx, dword ptr [ebp - 0x58] 
005ca32c  mov dword ptr [edx + 4], ecx 
005ca32f  mov ecx, dword ptr [ebp - 0x54] 
005ca332  mov dword ptr [edx + 8], ecx 
005ca335  mov ecx, dword ptr [ebp - 0x50] 
005ca338  push 3 
005ca33a  push 0x1d 
005ca33c  mov dword ptr [edx + 0xc], ecx 
005ca33f  mov edx, dword ptr [eax] 
005ca341  push eax 
005ca342  call dword ptr [edx + 0x34c] 
005ca348  push eax 
005ca349  lea eax, [ebp - 0x1c] 
005ca34c  push eax 
005ca34d  call esi 
005ca34f  push eax 
005ca350  call dword ptr [0x5ea2e4] __vbaLateIdCall
005ca356  add esp, 0x3c 
005ca359  lea ecx, [ebp - 0x1c] 
005ca35c  push ecx 
005ca35d  lea edx, [ebp - 0x18] 
005ca360  push edx 
005ca361  push 2 
005ca363  call dword ptr [0x5ea300] __vbaFreeObjList
005ca369  add esp, 0xc 
005ca36c  lea ecx, [ebp - 0x2c] 
005ca36f  call dword ptr [0x5ea2d8] __vbaFreeVar
005ca375  xor ebx, ebx 
005ca377  mov dword ptr [ebp - 4], ebx 
005ca37a  push 0x5ca39f 
005ca37f  jmp 0x5ca39e 
005ca381  lea eax, [ebp - 0x1c] 
005ca384  push eax 
005ca385  lea ecx, [ebp - 0x18] 
005ca388  push ecx 
005ca389  push 2 
005ca38b  call dword ptr [0x5ea300] __vbaFreeObjList
005ca391  add esp, 0xc 
005ca394  lea ecx, [ebp - 0x2c] 
005ca397  call dword ptr [0x5ea2d8] __vbaFreeVar
005ca39d  ret  
005ca39e  ret  
005ca39f  mov eax, dword ptr [ebp + 8] 
005ca3a2  mov edx, dword ptr [eax] 
005ca3a4  push eax 
005ca3a5  call dword ptr [edx + 8] 
005ca3a8  mov ecx, dword ptr [ebp - 0x14] 
005ca3ab  mov eax, dword ptr [ebp - 4] 
005ca3ae  pop edi 
005ca3af  pop esi 
005ca3b0  mov dword ptr fs:[0], ecx 
005ca3b7  pop ebx 
005ca3b8  mov esp, ebp 
005ca3ba  pop ebp 
005ca3bb  ret 4 
005ca3be  call dword ptr [0x5ea458] __vbaErrorOverflow
005ca3c4  nop  
005ca3c5  nop  
005ca3c6  nop  
005ca3c7  nop  
005ca3c8  nop  
005ca3c9  nop  
005ca3ca  nop  
005ca3cb  nop  
005ca3cc  nop  
005ca3cd  nop  
005ca3ce  nop  
005ca3cf  nop  
