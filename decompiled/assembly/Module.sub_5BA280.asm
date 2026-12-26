005ba280  push ebp 
005ba281  mov ebp, esp 
005ba283  sub esp, 8 
005ba286  push 0x402376 
005ba28b  mov eax, dword ptr fs:[0] 
005ba291  push eax 
005ba292  mov dword ptr fs:[0], esp 
005ba299  sub esp, 0x68 
005ba29c  push ebx 
005ba29d  push esi 
005ba29e  push edi 
005ba29f  xor ebx, ebx 
005ba2a1  mov dword ptr [ebp - 8], esp 
005ba2a4  push 0x5e06f4 
005ba2a9  lea eax, [ebp - 0x4c] 
005ba2ac  push eax 
005ba2ad  mov dword ptr [ebp - 4], 0x401f18 
005ba2b4  mov dword ptr [ebp - 0x14], ebx 
005ba2b7  mov dword ptr [ebp - 0x18], ebx 
005ba2ba  mov dword ptr [ebp - 0x1c], ebx 
005ba2bd  mov dword ptr [ebp - 0x2c], ebx 
005ba2c0  mov dword ptr [ebp - 0x3c], ebx 
005ba2c3  mov dword ptr [ebp - 0x5c], ebx 
005ba2c6  mov dword ptr [ebp - 0x44], ebx 
005ba2c9  mov dword ptr [ebp - 0x4c], 0x8002 
005ba2d0  call dword ptr [0x5ea2ac] __vbaVarTstGt
005ba2d6  test ax, ax 
005ba2d9  je 0x5ba353 
005ba2db  push 0x5e0794 
005ba2e0  push 0x5e0774 
005ba2e5  lea ecx, [ebp - 0x2c] 
005ba2e8  push ecx 
005ba2e9  call dword ptr [0x5ea2a8] __vbaVarSub
005ba2ef  push eax 
005ba2f0  push 0x5e06f4 
005ba2f5  lea edx, [ebp - 0x3c] 
005ba2f8  push edx 
005ba2f9  call dword ptr [0x5ea434] __vbaVarDiv
005ba2ff  push eax 
005ba300  call dword ptr [0x5ea3e0] __vbaR4Var
005ba306  fstp dword ptr [0x5e0724] 
005ba30c  mov eax, dword ptr [0x5e05b0] 
005ba311  cmp eax, ebx 
005ba313  jne 0x5ba32a 
005ba315  push 0x5e05b0 
005ba31a  push 0x40802c 
005ba31f  call dword ptr [0x5ea460] __vbaNew2
005ba325  mov eax, dword ptr [0x5e05b0] 
005ba32a  mov ecx, dword ptr [eax] 
005ba32c  push eax 
005ba32d  call dword ptr [ecx + 0x32c] 
005ba333  mov edi, dword ptr [0x5ea358] 
005ba339  push eax 
005ba33a  lea edx, [ebp - 0x14] 
005ba33d  push edx 
005ba33e  call edi 
005ba340  mov esi, eax 
005ba342  mov eax, dword ptr [esi] 
005ba344  push -1 
005ba346  push esi 
005ba347  call dword ptr [eax + 0x9c] 
005ba34d  cmp eax, ebx 
005ba34f  jge 0x5ba3a9 
005ba351  jmp 0x5ba397 
005ba353  mov eax, dword ptr [0x5e05b0] 
005ba358  cmp eax, ebx 
005ba35a  jne 0x5ba371 
005ba35c  push 0x5e05b0 
005ba361  push 0x40802c 
005ba366  call dword ptr [0x5ea460] __vbaNew2
005ba36c  mov eax, dword ptr [0x5e05b0] 
005ba371  mov ecx, dword ptr [eax] 
005ba373  push eax 
005ba374  call dword ptr [ecx + 0x32c] 
005ba37a  mov edi, dword ptr [0x5ea358] 
005ba380  push eax 
005ba381  lea edx, [ebp - 0x14] 
005ba384  push edx 
005ba385  call edi 
005ba387  mov esi, eax 
005ba389  mov eax, dword ptr [esi] 
005ba38b  push ebx 
005ba38c  push esi 
005ba38d  call dword ptr [eax + 0x9c] 
005ba393  cmp eax, ebx 
005ba395  jge 0x5ba3a9 
005ba397  push 0x9c 
005ba39c  push 0x40d8e0 
005ba3a1  push esi 
005ba3a2  push eax 
005ba3a3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ba3a9  lea ecx, [ebp - 0x14] 
005ba3ac  call dword ptr [0x5ea514] __vbaFreeObj
005ba3b2  mov ebx, dword ptr [ebp + 8] 
005ba3b5  mov ax, word ptr [ebx] 
005ba3b8  xor ecx, ecx 
005ba3ba  cmp ax, 0xffff 
005ba3be  setg cl 
005ba3c1  lea edx, [ebp - 0x4c] 
005ba3c4  push edx 
005ba3c5  mov word ptr [ebp - 0x44], ax 
005ba3c9  push 0x5e06f4 
005ba3ce  lea eax, [ebp - 0x2c] 
005ba3d1  push eax 
005ba3d2  neg ecx 
005ba3d4  mov dword ptr [ebp - 0x4c], 0x8002 
005ba3db  mov word ptr [ebp - 0x54], cx 
005ba3df  mov dword ptr [ebp - 0x5c], 0xb 
005ba3e6  call dword ptr [0x5ea43c] __vbaVarCmpLe
005ba3ec  push eax 
005ba3ed  lea ecx, [ebp - 0x5c] 
005ba3f0  push ecx 
005ba3f1  lea edx, [ebp - 0x3c] 
005ba3f4  push edx 
005ba3f5  call dword ptr [0x5ea408] __vbaVarAnd
005ba3fb  push eax 
005ba3fc  call dword ptr [0x5ea38c] __vbaBoolVarNull
005ba402  lea ecx, [ebp - 0x5c] 
005ba405  mov si, ax 
005ba408  call dword ptr [0x5ea2d8] __vbaFreeVar
005ba40e  test si, si 
005ba411  je 0x5ba637 
005ba417  mov eax, dword ptr [0x5e05b0] 
005ba41c  test eax, eax 
005ba41e  mov dword ptr [ebp - 0x44], 0 
005ba425  mov dword ptr [ebp - 0x4c], 2 
005ba42c  jne 0x5ba443 
005ba42e  push 0x5e05b0 
005ba433  push 0x40802c 
005ba438  call dword ptr [0x5ea460] __vbaNew2
005ba43e  mov eax, dword ptr [0x5e05b0] 
005ba443  mov edx, dword ptr [ebp - 0x4c] 
005ba446  sub esp, 0x10 
005ba449  mov ecx, esp 
005ba44b  mov dword ptr [ecx], edx 
005ba44d  mov edx, dword ptr [ebp - 0x48] 
005ba450  mov dword ptr [ecx + 4], edx 
005ba453  mov edx, dword ptr [ebp - 0x44] 
005ba456  mov dword ptr [ecx + 8], edx 
005ba459  mov edx, dword ptr [ebp - 0x40] 
005ba45c  push 4 
005ba45e  mov dword ptr [ecx + 0xc], edx 
005ba461  mov ecx, dword ptr [eax] 
005ba463  push eax 
005ba464  call dword ptr [ecx + 0x370] 
005ba46a  push eax 
005ba46b  lea edx, [ebp - 0x14] 
005ba46e  push edx 
005ba46f  call edi 
005ba471  push eax 
005ba472  call dword ptr [0x5ea4fc] __vbaLateIdSt
005ba478  mov esi, dword ptr [0x5ea514] 
005ba47e  lea ecx, [ebp - 0x14] 
005ba481  call esi 
005ba483  cmp word ptr [0x5e0088], 0x400 
005ba48c  movsx eax, word ptr [ebx] 
005ba48f  jne 0x5ba4df 
005ba491  mov dword ptr [ebp - 0x6c], eax 
005ba494  fild dword ptr [ebp - 0x6c] 
005ba497  fstp dword ptr [ebp - 0x70] 
005ba49a  fld dword ptr [ebp - 0x70] 
005ba49d  fmul dword ptr [0x5e0724] 
005ba4a3  fnstsw ax 
005ba4a5  test al, 0xd 
005ba4a7  jne 0x5ba67e 
005ba4ad  call dword ptr [0x5ea504] __vbaFPInt
005ba4b3  fsubr dword ptr [0x401f00] 
005ba4b9  fnstsw ax 
005ba4bb  test al, 0xd 
005ba4bd  jne 0x5ba67e 
005ba4c3  call dword ptr [0x5ea4c0] __vbaFpI2
005ba4c9  mov word ptr [ebp - 0x44], ax 
005ba4cd  mov eax, dword ptr [0x5e05b0] 
005ba4d2  test eax, eax 
005ba4d4  mov dword ptr [ebp - 0x4c], 2 
005ba4db  jne 0x5ba540 
005ba4dd  jmp 0x5ba52b 
005ba4df  mov dword ptr [ebp - 0x74], eax 
005ba4e2  fild dword ptr [ebp - 0x74] 
005ba4e5  fstp dword ptr [ebp - 0x78] 
005ba4e8  fld dword ptr [ebp - 0x78] 
005ba4eb  fmul dword ptr [0x5e0724] 
005ba4f1  fnstsw ax 
005ba4f3  test al, 0xd 
005ba4f5  jne 0x5ba67e 
005ba4fb  call dword ptr [0x5ea504] __vbaFPInt
005ba501  fsubr dword ptr [0x401f04] 
005ba507  fnstsw ax 
005ba509  test al, 0xd 
005ba50b  jne 0x5ba67e 
005ba511  call dword ptr [0x5ea4c0] __vbaFpI2
005ba517  mov word ptr [ebp - 0x44], ax 
005ba51b  mov eax, dword ptr [0x5e05b0] 
005ba520  test eax, eax 
005ba522  mov dword ptr [ebp - 0x4c], 2 
005ba529  jne 0x5ba540 
005ba52b  push 0x5e05b0 
005ba530  push 0x40802c 
005ba535  call dword ptr [0x5ea460] __vbaNew2
005ba53b  mov eax, dword ptr [0x5e05b0] 
005ba540  mov edx, dword ptr [ebp - 0x4c] 
005ba543  sub esp, 0x10 
005ba546  mov ecx, esp 
005ba548  mov dword ptr [ecx], edx 
005ba54a  mov edx, dword ptr [ebp - 0x48] 
005ba54d  mov dword ptr [ecx + 4], edx 
005ba550  mov edx, dword ptr [ebp - 0x44] 
005ba553  mov dword ptr [ecx + 8], edx 
005ba556  mov edx, dword ptr [ebp - 0x40] 
005ba559  push 5 
005ba55b  mov dword ptr [ecx + 0xc], edx 
005ba55e  mov ecx, dword ptr [eax] 
005ba560  push eax 
005ba561  call dword ptr [ecx + 0x370] 
005ba567  push eax 
005ba568  lea edx, [ebp - 0x14] 
005ba56b  push edx 
005ba56c  call edi 
005ba56e  push eax 
005ba56f  call dword ptr [0x5ea4fc] __vbaLateIdSt
005ba575  lea ecx, [ebp - 0x14] 
005ba578  call esi 
005ba57a  mov eax, dword ptr [0x5e05b0] 
005ba57f  test eax, eax 
005ba581  jne 0x5ba598 
005ba583  push 0x5e05b0 
005ba588  push 0x40802c 
005ba58d  call dword ptr [0x5ea460] __vbaNew2
005ba593  mov eax, dword ptr [0x5e05b0] 
005ba598  mov ecx, dword ptr [eax] 
005ba59a  push eax 
005ba59b  call dword ptr [ecx + 0x32c] 
005ba5a1  push eax 
005ba5a2  lea edx, [ebp - 0x1c] 
005ba5a5  push edx 
005ba5a6  call edi 
005ba5a8  mov esi, eax 
005ba5aa  mov eax, dword ptr [0x5e05b0] 
005ba5af  test eax, eax 
005ba5b1  jne 0x5ba5c8 
005ba5b3  push 0x5e05b0 
005ba5b8  push 0x40802c 
005ba5bd  call dword ptr [0x5ea460] __vbaNew2
005ba5c3  mov eax, dword ptr [0x5e05b0] 
005ba5c8  mov ecx, dword ptr [eax] 
005ba5ca  mov ebx, dword ptr [esi] 
005ba5cc  push 0x41138c 
005ba5d1  push 0 
005ba5d3  push 0xe 
005ba5d5  push eax 
005ba5d6  call dword ptr [ecx + 0x370] 
005ba5dc  push eax 
005ba5dd  lea edx, [ebp - 0x14] 
005ba5e0  push edx 
005ba5e1  call edi 
005ba5e3  push eax 
005ba5e4  lea eax, [ebp - 0x2c] 
005ba5e7  push eax 
005ba5e8  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005ba5ee  add esp, 0x10 
005ba5f1  push eax 
005ba5f2  call dword ptr [0x5ea3d4] __vbaCastObjVar
005ba5f8  push eax 
005ba5f9  lea ecx, [ebp - 0x18] 
005ba5fc  push ecx 
005ba5fd  call edi 
005ba5ff  push eax 
005ba600  push esi 
005ba601  call dword ptr [ebx + 0x64] 
005ba604  test eax, eax 
005ba606  jge 0x5ba617 
005ba608  push 0x64 
005ba60a  push 0x40d8e0 
005ba60f  push esi 
005ba610  push eax 
005ba611  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ba617  lea edx, [ebp - 0x1c] 
005ba61a  push edx 
005ba61b  lea eax, [ebp - 0x18] 
005ba61e  push eax 
005ba61f  lea ecx, [ebp - 0x14] 
005ba622  push ecx 
005ba623  push 3 
005ba625  call dword ptr [0x5ea300] __vbaFreeObjList
005ba62b  add esp, 0x10 
005ba62e  lea ecx, [ebp - 0x2c] 
005ba631  call dword ptr [0x5ea2d8] __vbaFreeVar
005ba637  wait  
005ba638  push 0x5ba66b 
005ba63d  jmp 0x5ba66a 
005ba63f  lea edx, [ebp - 0x1c] 
005ba642  push edx 
005ba643  lea eax, [ebp - 0x18] 
005ba646  push eax 
005ba647  lea ecx, [ebp - 0x14] 
005ba64a  push ecx 
005ba64b  push 3 
005ba64d  call dword ptr [0x5ea300] __vbaFreeObjList
005ba653  add esp, 0x10 
005ba656  lea edx, [ebp - 0x3c] 
005ba659  push edx 
005ba65a  lea eax, [ebp - 0x2c] 
005ba65d  push eax 
005ba65e  push 2 
005ba660  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ba666  add esp, 0xc 
005ba669  ret  
005ba66a  ret  
005ba66b  mov ecx, dword ptr [ebp - 0x10] 
005ba66e  pop edi 
005ba66f  pop esi 
005ba670  mov dword ptr fs:[0], ecx 
005ba677  pop ebx 
005ba678  mov esp, ebp 
005ba67a  pop ebp 
005ba67b  ret 4 
005ba67e  jmp 0x40237c 
005ba683  nop  
005ba684  nop  
005ba685  nop  
005ba686  nop  
005ba687  nop  
005ba688  nop  
005ba689  nop  
005ba68a  nop  
005ba68b  nop  
005ba68c  nop  
005ba68d  nop  
005ba68e  nop  
005ba68f  nop  
