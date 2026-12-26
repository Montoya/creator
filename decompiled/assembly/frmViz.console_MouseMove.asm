005d65e0  push ebp 
005d65e1  mov ebp, esp 
005d65e3  sub esp, 0xc 
005d65e6  push 0x402376 
005d65eb  mov eax, dword ptr fs:[0] 
005d65f1  push eax 
005d65f2  mov dword ptr fs:[0], esp 
005d65f9  sub esp, 0x4c 
005d65fc  push ebx 
005d65fd  push esi 
005d65fe  mov esi, dword ptr [ebp + 8] 
005d6601  push edi 
005d6602  mov eax, esi 
005d6604  and esi, 0xfffffffe 
005d6607  mov ecx, dword ptr [esi] 
005d6609  mov dword ptr [ebp - 0xc], esp 
005d660c  and eax, 1 
005d660f  mov dword ptr [ebp - 8], 0x4021f8 
005d6616  push esi 
005d6617  mov dword ptr [ebp - 4], eax 
005d661a  mov dword ptr [ebp + 8], esi 
005d661d  call dword ptr [ecx + 4] 
005d6620  mov eax, dword ptr [ebp + 0xc] 
005d6623  xor ebx, ebx 
005d6625  xor edx, edx 
005d6627  cmp word ptr [eax], 1 
005d662b  lea ecx, [ebp - 0x54] 
005d662e  sete dl 
005d6631  push ecx 
005d6632  push 0x5e011c 
005d6637  lea eax, [ebp - 0x24] 
005d663a  mov dword ptr [ebp - 0x44], ebx 
005d663d  mov dword ptr [ebp - 0x54], ebx 
005d6640  mov dword ptr [ebp - 0x24], ebx 
005d6643  neg edx 
005d6645  mov word ptr [ebp - 0x4c], dx 
005d6649  lea edx, [ebp - 0x44] 
005d664c  push edx 
005d664d  push eax 
005d664e  mov dword ptr [ebp - 0x34], ebx 
005d6651  mov dword ptr [ebp - 0x54], 0xb 
005d6658  mov dword ptr [ebp - 0x3c], 1 
005d665f  mov dword ptr [ebp - 0x44], 0x8002 
005d6666  call dword ptr [0x5ea4a8] __vbaVarCmpEq
005d666c  push eax 
005d666d  lea ecx, [ebp - 0x34] 
005d6670  push ecx 
005d6671  call dword ptr [0x5ea408] __vbaVarAnd
005d6677  push eax 
005d6678  call dword ptr [0x5ea38c] __vbaBoolVarNull
005d667e  lea ecx, [ebp - 0x54] 
005d6681  mov edi, eax 
005d6683  call dword ptr [0x5ea2d8] __vbaFreeVar
005d6689  cmp di, bx 
005d668c  je 0x5d66f7 
005d668e  mov edx, dword ptr [ebp + 0x14] 
005d6691  mov eax, dword ptr [edx] 
005d6693  mov edi, dword ptr [0x5ea2a8] 
005d6699  lea ecx, [ebp - 0x44] 
005d669c  push ecx 
005d669d  lea edx, [esi + 0xcc] 
005d66a3  mov dword ptr [ebp - 0x3c], eax 
005d66a6  push edx 
005d66a7  lea eax, [ebp - 0x24] 
005d66aa  mov ebx, 4 
005d66af  push eax 
005d66b0  mov dword ptr [ebp - 0x44], ebx 
005d66b3  call edi 
005d66b5  mov edx, eax 
005d66b7  lea ecx, [esi + 0xec] 
005d66bd  call dword ptr [0x5ea2cc] __vbaVarMove
005d66c3  mov ecx, dword ptr [ebp + 0x18] 
005d66c6  mov edx, dword ptr [ecx] 
005d66c8  lea eax, [ebp - 0x44] 
005d66cb  push eax 
005d66cc  lea ecx, [esi + 0xdc] 
005d66d2  mov dword ptr [ebp - 0x3c], edx 
005d66d5  push ecx 
005d66d6  lea edx, [ebp - 0x24] 
005d66d9  push edx 
005d66da  mov dword ptr [ebp - 0x44], ebx 
005d66dd  call edi 
005d66df  push eax 
005d66e0  call dword ptr [0x5ea4a0] __vbaI4Var
005d66e6  mov dword ptr [esi + 0xfc], eax 
005d66ec  mov eax, dword ptr [esi] 
005d66ee  push esi 
005d66ef  call dword ptr [eax + 0x804] 
005d66f5  jmp 0x5d6702 
005d66f7  mov edi, dword ptr [0x5ea2a8] 
005d66fd  mov ebx, 4 
005d6702  push 0x5e011c 
005d6707  lea ecx, [ebp - 0x44] 
005d670a  push ecx 
005d670b  mov dword ptr [ebp - 0x3c], 2 
005d6712  mov dword ptr [ebp - 0x44], 0x8002 
005d6719  call dword ptr [0x5ea3c0] __vbaVarTstEq
005d671f  test ax, ax 
005d6722  je 0x5d6780 
005d6724  mov edx, dword ptr [ebp + 0x14] 
005d6727  mov eax, dword ptr [edx] 
005d6729  lea ecx, [ebp - 0x44] 
005d672c  push ecx 
005d672d  lea edx, [esi + 0xcc] 
005d6733  mov dword ptr [ebp - 0x3c], eax 
005d6736  push edx 
005d6737  lea eax, [ebp - 0x24] 
005d673a  push eax 
005d673b  mov dword ptr [ebp - 0x44], ebx 
005d673e  call edi 
005d6740  mov edx, eax 
005d6742  lea ecx, [esi + 0xec] 
005d6748  call dword ptr [0x5ea2cc] __vbaVarMove
005d674e  mov ecx, dword ptr [ebp + 0x18] 
005d6751  mov edx, dword ptr [ecx] 
005d6753  lea eax, [ebp - 0x44] 
005d6756  push eax 
005d6757  lea ecx, [esi + 0xdc] 
005d675d  mov dword ptr [ebp - 0x3c], edx 
005d6760  push ecx 
005d6761  lea edx, [ebp - 0x24] 
005d6764  push edx 
005d6765  mov dword ptr [ebp - 0x44], ebx 
005d6768  call edi 
005d676a  push eax 
005d676b  call dword ptr [0x5ea4a0] __vbaI4Var
005d6771  mov dword ptr [esi + 0xfc], eax 
005d6777  mov eax, dword ptr [esi] 
005d6779  push esi 
005d677a  call dword ptr [eax + 0x800] 
005d6780  mov dword ptr [ebp - 4], 0 
005d6787  wait  
005d6788  push 0x5d67a4 
005d678d  jmp 0x5d67a3 
005d678f  lea ecx, [ebp - 0x34] 
005d6792  push ecx 
005d6793  lea edx, [ebp - 0x24] 
005d6796  push edx 
005d6797  push 2 
005d6799  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d679f  add esp, 0xc 
005d67a2  ret  
005d67a3  ret  
005d67a4  mov eax, dword ptr [ebp + 8] 
005d67a7  mov ecx, dword ptr [eax] 
005d67a9  push eax 
005d67aa  call dword ptr [ecx + 8] 
005d67ad  mov ecx, dword ptr [ebp - 0x14] 
005d67b0  mov eax, dword ptr [ebp - 4] 
005d67b3  pop edi 
005d67b4  pop esi 
005d67b5  mov dword ptr fs:[0], ecx 
005d67bc  pop ebx 
005d67bd  mov esp, ebp 
005d67bf  pop ebp 
005d67c0  ret 0x14 
005d67c3  nop  
005d67c4  nop  
005d67c5  nop  
005d67c6  nop  
005d67c7  nop  
005d67c8  nop  
005d67c9  nop  
005d67ca  nop  
005d67cb  nop  
005d67cc  nop  
005d67cd  nop  
005d67ce  nop  
005d67cf  nop  
