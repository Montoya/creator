10008160  mov edx, dword ptr [0x1001bc78]
10008166  push ebx
10008167  xor eax, eax
10008169  push esi
1000816a  test edx, edx
1000816c  push edi
1000816d  jle 0x100081d1
1000816f  mov edi, dword ptr [0x1001bc80]
10008175  mov esi, dword ptr [esp + 0x10]
10008179  mov ecx, edi
1000817b  cmp dword ptr [ecx], esi
1000817d  je 0x1000818b
1000817f  inc eax
10008180  add ecx, 4
10008183  cmp eax, edx
10008185  jl 0x1000817b
10008187  pop edi
10008188  pop esi
10008189  pop ebx
1000818a  ret 
1000818b  lea ecx, [eax + 1]
1000818e  mov ebx, ecx
10008190  shl ebx, 0x1e
10008193  sub ebx, ecx
10008195  lea ecx, [edi + ecx*4]
10008198  add ebx, edx
1000819a  lea edx, [edi + eax*4]
1000819d  shl ebx, 2
100081a0  push ebx
100081a1  push ecx
100081a2  push edx
100081a3  call dword ptr [0x1001a080]
100081a9  mov edx, dword ptr [0x1001bc78]
100081af  mov eax, dword ptr [0x1001bc58]
100081b4  add esp, 0xc
100081b7  dec edx
100081b8  mov dword ptr [0x1001bc78], edx
100081be  mov eax, dword ptr [eax + esi*4]
100081c1  test eax, eax
100081c3  je 0x100081cf
100081c5  and dword ptr [eax + 0x84], 0xf7ffffff
100081cf  xor eax, eax
100081d1  pop edi
100081d2  pop esi
100081d3  pop ebx
100081d4  ret 
