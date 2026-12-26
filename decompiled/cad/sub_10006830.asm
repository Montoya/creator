10006830  push esi
10006831  mov esi, dword ptr [esp + 8]
10006835  test esi, esi
10006837  push edi
10006838  je 0x100068a9
1000683a  mov edi, dword ptr [esp + 0x10]
1000683e  test edi, edi
10006840  je 0x100068a9
10006842  mov al, byte ptr [esi]
10006844  inc esi
10006845  test al, al
10006847  je 0x10006872
10006849  cmp al, 0x20
1000684b  jle 0x10006851
1000684d  cmp al, 0x3b
1000684f  jne 0x10006872
10006851  cmp al, 0x3b
10006853  jne 0x1000686b
10006855  mov al, byte ptr [esi]
10006857  inc esi
10006858  test al, al
1000685a  je 0x1000686b
1000685c  cmp al, 0xd
1000685e  je 0x1000686b
10006860  cmp al, 0xa
10006862  je 0x1000686b
10006864  mov al, byte ptr [esi]
10006866  inc esi
10006867  test al, al
10006869  jne 0x1000685c
1000686b  mov al, byte ptr [esi]
1000686d  inc esi
1000686e  test al, al
10006870  jne 0x10006849
10006872  mov cl, byte ptr [esi - 1]
10006875  lea eax, [esi - 1]
10006878  cmp cl, 0x30
1000687b  jl 0x100068a9
1000687d  cmp cl, 0x39
10006880  jg 0x100068a9
10006882  push eax
10006883  call dword ptr [0x1001a078]
10006889  mov dword ptr [edi], eax
1000688b  mov al, byte ptr [esi]
1000688d  add esp, 4
10006890  inc esi
10006891  test al, al
10006893  je 0x100068a0
10006895  cmp al, 0x20
10006897  jle 0x100068a0
10006899  mov al, byte ptr [esi]
1000689b  inc esi
1000689c  test al, al
1000689e  jne 0x10006895
100068a0  neg al
100068a2  sbb eax, eax
100068a4  and eax, esi
100068a6  pop edi
100068a7  pop esi
100068a8  ret 
100068a9  pop edi
100068aa  xor eax, eax
100068ac  pop esi
100068ad  ret 
