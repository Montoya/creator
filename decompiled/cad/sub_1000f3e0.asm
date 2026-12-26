1000f3e0  sub esp, 0xdc
1000f3e6  push ebx
1000f3e7  push ebp
1000f3e8  mov ebp, dword ptr [esp + 0xec]
1000f3ef  push esi
1000f3f0  push edi
1000f3f1  mov edi, dword ptr [esp + 0xf0]
1000f3f8  test bp, bp
1000f3fb  jle 0x1000f417
1000f3fd  mov esi, edi
1000f3ff  movsx ebx, bp
1000f402  mov eax, dword ptr [0x1003c9bc]
1000f407  push eax
1000f408  push esi
1000f409  call 0x1000e4a0
1000f40e  add esp, 8
1000f411  add esi, 0xc
1000f414  dec ebx
1000f415  jne 0x1000f402
1000f417  mov eax, ebp
1000f419  xor esi, esi
1000f41b  jmp 0x1000f421
1000f41d  mov eax, dword ptr [esp + 0x14]
1000f421  movsx ecx, si
1000f424  movsx edx, ax
1000f427  push ecx
1000f428  push edi
1000f429  push edx
1000f42a  call 0x1000edf0
1000f42f  mov ecx, eax
1000f431  add esp, 0xc
1000f434  test cx, cx
1000f437  mov dword ptr [esp + 0x14], ecx
1000f43b  je 0x1000f5c1
1000f441  inc esi
1000f442  cmp si, 6
1000f446  jl 0x1000f41d
1000f448  test cx, cx
1000f44b  je 0x1000f5c1
1000f451  mov al, byte ptr [esp + 0xf8]
1000f458  mov ebp, dword ptr [0x1003d1f0]
1000f45e  test al, al
1000f460  jne 0x1000f471
1000f462  mov ebx, 0x80000000
1000f467  mov byte ptr [esp + 0xf8], 0xe2
1000f46f  jmp 0x1000f4a2
1000f471  mov eax, dword ptr [esp + 0xf8]
1000f478  mov edx, dword ptr [ebp + 0x290]
1000f47e  and eax, 0xff
1000f483  xor ebx, ebx
1000f485  mov esi, dword ptr [edx]
1000f487  xor edx, edx
1000f489  lea eax, [eax + eax*2]
1000f48c  add eax, esi
1000f48e  mov bl, byte ptr [eax + 2]
1000f491  mov dl, byte ptr [eax + 1]
1000f494  shl ebx, 8
1000f497  add ebx, edx
1000f499  xor edx, edx
1000f49b  mov dl, byte ptr [eax]
1000f49d  shl ebx, 8
1000f4a0  add ebx, edx
1000f4a2  test cx, cx
1000f4a5  jle 0x1000f588
1000f4ab  movsx eax, cx
1000f4ae  lea esi, [esp + 0x2e]
1000f4b2  add edi, 8
1000f4b5  mov dword ptr [esp + 0x18], eax
1000f4b9  fld dword ptr [edi]
1000f4bb  fcomp dword ptr [0x1001a170]
1000f4c1  fnstsw ax
1000f4c3  test ah, 0x41
1000f4c6  jne 0x1000f4fe
1000f4c8  mov eax, dword ptr [ebp + 0x194]
1000f4ce  xor ecx, ecx
1000f4d0  fld dword ptr [edi - 8]
1000f4d3  mov cx, word ptr [eax]
1000f4d6  xor edx, edx
1000f4d8  mov dword ptr [esp + 0x10], ecx
1000f4dc  mov dx, word ptr [eax + 4]
1000f4e0  fild dword ptr [esp + 0x10]
1000f4e4  mov dword ptr [esp + 0x10], edx
1000f4e8  fmulp st(1)
1000f4ea  fdiv dword ptr [edi]
1000f4ec  fiadd dword ptr [esp + 0x10]
1000f4f0  call 0x10019e30
1000f4f5  mov ecx, dword ptr [esp + 0x14]
1000f4f9  movsx eax, ax
1000f4fc  jmp 0x1000f50a
1000f4fe  mov edx, dword ptr [ebp + 0x194]
1000f504  xor eax, eax
1000f506  mov ax, word ptr [edx + 4]
1000f50a  fld dword ptr [edi]
1000f50c  fcomp dword ptr [0x1001a170]
1000f512  mov word ptr [esi - 0xc], ax
1000f516  fnstsw ax
1000f518  test ah, 0x41
1000f51b  jne 0x1000f556
1000f51d  mov eax, dword ptr [ebp + 0x194]
1000f523  xor ecx, ecx
1000f525  xor edx, edx
1000f527  mov cx, word ptr [eax + 6]
1000f52b  mov dx, word ptr [eax + 2]
1000f52f  mov dword ptr [esp + 0x10], ecx
1000f533  fild dword ptr [esp + 0x10]
1000f537  fld dword ptr [edi - 4]
1000f53a  mov dword ptr [esp + 0x10], edx
1000f53e  fild dword ptr [esp + 0x10]
1000f542  fmulp st(1)
1000f544  fdiv dword ptr [edi]
1000f546  fsubp st(1)
1000f548  call 0x10019e30
1000f54d  mov ecx, dword ptr [esp + 0x14]
1000f551  movsx eax, ax
1000f554  jmp 0x1000f562
1000f556  mov edx, dword ptr [ebp + 0x194]
1000f55c  xor eax, eax
1000f55e  mov ax, word ptr [edx + 6]
1000f562  mov word ptr [esi - 0xa], ax
1000f566  xor eax, eax
1000f568  mov dword ptr [esi], eax
1000f56a  mov dword ptr [esi - 4], eax
1000f56d  mov dword ptr [esi - 8], eax
1000f570  mov eax, dword ptr [esp + 0x18]
1000f574  mov dword ptr [esi + 4], ebx
1000f577  add edi, 0xc
1000f57a  add esi, 0x14
1000f57d  dec eax
1000f57e  mov dword ptr [esp + 0x18], eax
1000f582  jne 0x1000f4b9
1000f588  mov al, byte ptr [esp + 0xf8]
1000f58f  mov edx, dword ptr [esp + 0xfc]
1000f596  mov byte ptr [esp + 0x1f], al
1000f59a  lea eax, [ecx + ecx*4]
1000f59d  mov word ptr [esp + 0x20], cx
1000f5a2  push edx
1000f5a3  lea ecx, [eax*4 + 6]
1000f5aa  push 0
1000f5ac  lea edx, [esp + 0x24]
1000f5b0  push ecx
1000f5b1  push edx
1000f5b2  push 8
1000f5b4  mov byte ptr [esp + 0x32], 0
1000f5b9  call 0x1000e920
1000f5be  add esp, 0x14
1000f5c1  pop edi
1000f5c2  pop esi
1000f5c3  pop ebp
1000f5c4  pop ebx
1000f5c5  add esp, 0xdc
1000f5cb  ret 
