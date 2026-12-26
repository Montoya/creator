10019330  mov eax, dword ptr [0x1001bc8c]
10019335  xor ecx, ecx
10019337  push esi
10019338  push edi
10019339  test eax, eax
1001933b  mov dword ptr [0x1001bbf0], 1
10019345  je 0x1001934c
10019347  cmp eax, 2
1001934a  jne 0x10019380
1001934c  mov eax, dword ptr [0x1003b9ec]
10019351  test eax, eax
10019353  je 0x10019380
10019355  mov edx, dword ptr [0x1003b9f0]
1001935b  mov edi, dword ptr [0x1003ba00]
10019361  mov esi, edx
10019363  sub esi, edi
10019365  cmp esi, eax
10019367  jbe 0x1001936e
10019369  mov ecx, 1
1001936e  mov eax, dword ptr [0x1003ba04]
10019373  test eax, eax
10019375  jle 0x10019380
10019377  cmp word ptr [edx], 1
1001937b  jne 0x10019380
1001937d  or ecx, 2
10019380  push ecx
10019381  push 0
10019383  call 0x10001220
10019388  add esp, 8
1001938b  mov dword ptr [0x1001bbf0], 0
10019395  pop edi
10019396  pop esi
10019397  ret 
