10001460  sub esp, 8
10001463  push ebp
10001464  push 1
10001466  mov dword ptr [0x1001bbf0], 1
10001470  call 0x10001240
10001475  add esp, 4
10001478  mov dword ptr [esp + 8], eax
1000147c  push 0
1000147e  push eax
1000147f  call 0x10001370
10001484  mov ebp, eax
10001486  add esp, 8
10001489  mov dword ptr [esp + 4], ebp
1000148d  mov eax, dword ptr [ebp + 8]
10001490  test eax, eax
10001492  je 0x10001681
10001498  push edi
10001499  push esi
1000149a  push ebx
1000149b  lea esi, [ebp + eax]
1000149f  mov eax, dword ptr [esi + 8]
100014a2  test eax, eax
100014a4  je 0x100014b0
100014a6  push ebp
100014a7  push esi
100014a8  call 0x10001690
100014ad  add esp, 8
100014b0  mov eax, dword ptr [esi + 0xc]
100014b3  test eax, eax
100014b5  je 0x100014bb
100014b7  add esi, eax
100014b9  jmp 0x1000149f
100014bb  mov eax, dword ptr [ebp + 8]
100014be  mov ebx, dword ptr [0x1001a080]
100014c4  mov edi, ebp
100014c6  add edi, eax
100014c8  mov ax, word ptr [edi + 6]
100014cc  push 0
100014ce  push eax
100014cf  call 0x100013f0
100014d4  add esp, 8
100014d7  test eax, eax
100014d9  je 0x10001533
100014db  cmp word ptr [eax], 0xffff
100014e0  mov esi, 2
100014e5  mov ecx, eax
100014e7  je 0x100014fb
100014e9  mov dx, word ptr [ecx + 2]
100014ed  add esi, edx
100014ef  movsx edx, dx
100014f2  add ecx, edx
100014f4  cmp word ptr [ecx], 0xffff
100014f9  jne 0x100014e9
100014fb  mov edx, dword ptr [0x1003d1f0]
10001501  movsx esi, si
10001504  mov ebp, dword ptr [edx + 0x25c]
1000150a  mov edx, dword ptr [edx + 0x1c8]
10001510  lea ecx, [eax + esi]
10001513  mov ebp, dword ptr [ebp]
10001516  add ebp, dword ptr [edx]
10001518  sub ebp, ecx
1000151a  push ebp
1000151b  push ecx
1000151c  push eax
1000151d  call ebx
1000151f  mov eax, dword ptr [0x1003d1f0]
10001524  mov ebp, dword ptr [esp + 0x1c]
10001528  add esp, 0xc
1000152b  mov eax, dword ptr [eax + 0x25c]
10001531  sub dword ptr [eax], esi
10001533  mov eax, dword ptr [edi + 0xc]
10001536  test eax, eax
10001538  je 0x1000153e
1000153a  add edi, eax
1000153c  jmp 0x100014c8
1000153e  mov ecx, dword ptr [ebp + 8]
10001541  mov eax, ebp
10001543  add eax, ecx
10001545  xor edi, edi
10001547  xor esi, esi
10001549  mov edx, ebp
1000154b  mov ecx, dword ptr [eax + 0xc]
1000154e  cmp ecx, edi
10001550  je 0x100015a8
10001552  add ecx, eax
10001554  cmp ecx, eax
10001556  jae 0x1000159d
10001558  cmp edx, ebp
1000155a  mov esi, ecx
1000155c  jne 0x10001565
1000155e  sub esi, edx
10001560  mov dword ptr [edx + 8], esi
10001563  jmp 0x1000156a
10001565  sub esi, edx
10001567  mov dword ptr [edx + 0xc], esi
1000156a  mov edx, dword ptr [ecx + 0xc]
1000156d  cmp edx, edi
1000156f  je 0x1000158a
10001571  mov esi, ecx
10001573  sub esi, eax
10001575  add esi, edx
10001577  mov edx, eax
10001579  sub edx, ecx
1000157b  mov dword ptr [eax + 0xc], esi
1000157e  mov dword ptr [ecx + 0xc], edx
10001581  mov edx, ecx
10001583  mov esi, 1
10001588  jmp 0x100015a1
1000158a  mov edx, eax
1000158c  mov dword ptr [eax + 0xc], edi
1000158f  sub edx, ecx
10001591  mov esi, 1
10001596  mov dword ptr [ecx + 0xc], edx
10001599  mov edx, ecx
1000159b  jmp 0x100015a1
1000159d  mov edx, eax
1000159f  mov eax, ecx
100015a1  mov ecx, dword ptr [eax + 0xc]
100015a4  cmp ecx, edi
100015a6  jne 0x10001552
100015a8  cmp esi, edi
100015aa  jne 0x1000153e
100015ac  mov eax, dword ptr [ebp + 8]
100015af  mov ecx, ebp
100015b1  add ecx, eax
100015b3  mov eax, ecx
100015b5  cmp word ptr [ecx], 0xffff
100015ba  je 0x100015cb
100015bc  xor edx, edx
100015be  mov dx, word ptr [eax + 2]
100015c2  add eax, edx
100015c4  cmp word ptr [eax], 0xffff
100015c9  jne 0x100015bc
100015cb  sub eax, ecx
100015cd  add eax, 2
100015d0  mov word ptr [ecx + 4], ax
100015d4  mov eax, dword ptr [ecx + 0xc]
100015d7  test eax, eax
100015d9  je 0x100015dd
100015db  jmp 0x100015b1
100015dd  mov esi, dword ptr [ebp + 8]
100015e0  mov eax, ebp
100015e2  add eax, esi
100015e4  mov ecx, dword ptr [eax + 0xc]
100015e7  test ecx, ecx
100015e9  je 0x1000164e
100015eb  add ecx, eax
100015ed  xor edx, edx
100015ef  mov dx, word ptr [eax + 4]
100015f3  mov esi, ecx
100015f5  sub esi, eax
100015f7  sub esi, edx
100015f9  cmp esi, 0x44
100015fc  jae 0x10001645
100015fe  xor edi, edi
10001600  mov di, word ptr [ecx + 4]
10001604  add edi, ecx
10001606  sub edi, eax
10001608  cmp edi, 0x7fff
1000160e  jg 0x10001645
10001610  lea esi, [eax + edx - 2]
10001614  mov edx, dword ptr [ecx + 0xc]
10001617  test edx, edx
10001619  je 0x10001626
1000161b  mov ebx, ecx
1000161d  sub ebx, eax
1000161f  add ebx, edx
10001621  mov dword ptr [eax + 0xc], ebx
10001624  jmp 0x1000162d
10001626  mov dword ptr [eax + 0xc], 0
1000162d  mov word ptr [eax + 4], di
10001631  mov dx, word ptr [ecx + 2]
10001635  add dx, cx
10001638  mov word ptr [esi], 1
1000163d  sub edx, esi
1000163f  mov word ptr [esi + 2], dx
10001643  jmp 0x10001647
10001645  mov eax, ecx
10001647  mov ecx, dword ptr [eax + 0xc]
1000164a  test ecx, ecx
1000164c  jne 0x100015eb
1000164e  mov eax, dword ptr [esp + 0x14]
10001652  push 0
10001654  push eax
10001655  call 0x10001370
1000165a  mov ecx, dword ptr [eax + 8]
1000165d  add esp, 8
10001660  test ecx, ecx
10001662  je 0x1000167e
10001664  mov cx, word ptr [eax + ecx + 6]
10001669  push ecx
1000166a  call 0x10001430
1000166f  add esp, 4
10001672  push 0
10001674  call 0x10001240
10001679  add esp, 4
1000167c  jmp 0x1000164e
1000167e  pop ebx
1000167f  pop esi
10001680  pop edi
10001681  mov dword ptr [0x1001bbf0], 0
1000168b  pop ebp
1000168c  add esp, 8
1000168f  ret 
