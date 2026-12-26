1000bfe0  mov eax, dword ptr [0x1001bc8c]
1000bfe5  push esi
1000bfe6  cmp eax, 1
1000bfe9  push edi
1000bfea  jne 0x1000c047
1000bfec  movsx eax, word ptr [esp + 0xc]
1000bff1  cmp eax, dword ptr [0x1001bc90]
1000bff7  jge 0x1000c047
1000bff9  mov ecx, dword ptr [0x1001bc98]
1000bfff  mov esi, dword ptr [esp + 0x10]
1000c003  test esi, esi
1000c005  mov ax, word ptr [ecx + eax*2]
1000c009  je 0x1000c058
1000c00b  mov edi, dword ptr [0x1001bc58]
1000c011  xor ecx, ecx
1000c013  movsx edx, ax
1000c016  mov edx, dword ptr [edi + edx*4]
1000c019  test edx, edx
1000c01b  je 0x1000c042
1000c01d  mov ecx, dword ptr [edx + 0x90]
1000c023  mov edx, dword ptr [edx + 0xc]
1000c026  test edx, edx
1000c028  je 0x1000c042
1000c02a  mov edi, ecx
1000c02c  and edi, 0xfff77777
1000c032  sar ecx, 3
1000c035  shl edi, 1
1000c037  and ecx, 0x11111
1000c03d  or ecx, edi
1000c03f  dec edx
1000c040  jne 0x1000c02a
1000c042  mov dword ptr [esi], ecx
1000c044  pop edi
1000c045  pop esi
1000c046  ret 
1000c047  mov eax, dword ptr [esp + 0x10]
1000c04b  test eax, eax
1000c04d  je 0x1000c055
1000c04f  mov dword ptr [eax], 0
1000c055  xor ax, ax
1000c058  pop edi
1000c059  pop esi
1000c05a  ret 
