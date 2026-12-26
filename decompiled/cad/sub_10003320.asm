10003320  sub esp, 0x14
10003323  push ebx
10003324  push esi
10003325  push edi
10003326  xor edi, edi
10003328  call dword ptr [0x1001a0ac]
1000332e  test eax, eax
10003330  je 0x100033a7
10003332  mov ecx, dword ptr [0x1003d1f0]
10003338  mov edx, dword ptr [ecx + 0x7c0]
1000333e  cmp eax, dword ptr [edx]
10003340  je 0x100033a7
10003342  lea ecx, [esp + 0xc]
10003346  push 0x13
10003348  push ecx
10003349  push eax
1000334a  call dword ptr [0x1001a0d0]
10003350  mov esi, 0x1001b66c
10003355  lea eax, [esp + 0xc]
10003359  mov dl, byte ptr [eax]
1000335b  mov bl, byte ptr [esi]
1000335d  mov cl, dl
1000335f  cmp dl, bl
10003361  jne 0x10003381
10003363  test cl, cl
10003365  je 0x1000337d
10003367  mov dl, byte ptr [eax + 1]
1000336a  mov bl, byte ptr [esi + 1]
1000336d  mov cl, dl
1000336f  cmp dl, bl
10003371  jne 0x10003381
10003373  add eax, 2
10003376  add esi, 2
10003379  test cl, cl
1000337b  jne 0x10003359
1000337d  xor eax, eax
1000337f  jmp 0x10003386
10003381  sbb eax, eax
10003383  sbb eax, -1
10003386  test eax, eax
10003388  je 0x100033a7
1000338a  mov esi, dword ptr [0x1001a0a0]
10003390  push 2
10003392  call esi
10003394  push 1
10003396  mov bx, ax
10003399  call esi
1000339b  or ebx, eax
1000339d  test bx, bx
100033a0  jl 0x100033a7
100033a2  mov edi, 1
100033a7  test edi, edi
100033a9  je 0x100033f2
100033ab  mov eax, dword ptr [0x1001b658]
100033b0  test eax, eax
100033b2  jge 0x100033ca
100033b4  call 0x10002380
100033b9  add eax, 0x1f4
100033be  mov dword ptr [0x1001b658], eax
100033c3  pop edi
100033c4  pop esi
100033c5  pop ebx
100033c6  add esp, 0x14
100033c9  ret 
100033ca  call 0x10002380
100033cf  cmp eax, dword ptr [0x1001b658]
100033d5  jl 0x100033fc
100033d7  mov eax, dword ptr [0x1003d1f0]
100033dc  mov ecx, dword ptr [eax + 0x7c0]
100033e2  mov edx, dword ptr [ecx]
100033e4  push edx
100033e5  call dword ptr [0x1001a0a8]
100033eb  pop edi
100033ec  pop esi
100033ed  pop ebx
100033ee  add esp, 0x14
100033f1  ret 
100033f2  mov dword ptr [0x1001b658], 0xffffffff
100033fc  pop edi
100033fd  pop esi
100033fe  pop ebx
100033ff  add esp, 0x14
10003402  ret 
