100083c0  mov edx, dword ptr [esp + 4]
100083c4  push esi
100083c5  test edx, edx
100083c7  push edi
100083c8  je 0x100083fc
100083ca  mov edi, dword ptr [edx + 0x50]
100083cd  xor ecx, ecx
100083cf  test edi, edi
100083d1  jle 0x100083fc
100083d3  mov esi, dword ptr [edx + 0x68]
100083d6  mov edx, dword ptr [edx + 0x44]
100083d9  xor eax, eax
100083db  shl eax, 5
100083de  add eax, esi
100083e0  mov eax, dword ptr [eax + 4]
100083e3  add eax, edx
100083e5  je 0x100083f4
100083e7  inc ecx
100083e8  movsx eax, cx
100083eb  cmp eax, edi
100083ed  jl 0x100083db
100083ef  xor eax, eax
100083f1  pop edi
100083f2  pop esi
100083f3  ret 
100083f4  mov eax, 1
100083f9  pop edi
100083fa  pop esi
100083fb  ret 
100083fc  pop edi
100083fd  xor eax, eax
100083ff  pop esi
10008400  ret 
