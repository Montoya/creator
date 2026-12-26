100193a0  mov ecx, dword ptr [0x1003b9ec]
100193a6  push esi
100193a7  xor esi, esi
100193a9  cmp ecx, esi
100193ab  jne 0x10019405
100193ad  push 0x1388
100193b2  mov dword ptr [0x1003b9fc], esi
100193b8  mov dword ptr [0x1003b9f4], esi
100193be  mov dword ptr [0x1003b9f0], esi
100193c4  call dword ptr [0x1001a088]
100193ca  add esp, 4
100193cd  cmp eax, esi
100193cf  mov dword ptr [0x1003b9ec], eax
100193d4  jne 0x100193da
100193d6  xor eax, eax
100193d8  pop esi
100193d9  ret 
100193da  lea ecx, [eax + 0x1388]
100193e0  push 2
100193e2  mov dword ptr [0x1003b9fc], 0x1388
100193ec  mov dword ptr [0x1003b9f4], ecx
100193f2  mov dword ptr [0x1003b9f0], eax
100193f7  call 0x100193a0
100193fc  mov ecx, dword ptr [0x1003b9ec]
10019402  add esp, 4
10019405  mov eax, dword ptr [esp + 8]
10019409  cmp eax, 6
1001940c  ja 0x100194e6
10019412  jmp dword ptr [eax*4 + 0x100194ec] ; 0=10019419, 1=10019422, 2=100194bb, 3=1001942b, 4=10019451, 5=10019473, 6=100194e0
10019419  call 0x10019710
1001941e  mov esi, eax
10019420  pop esi
10019421  ret 
10019422  call 0x10019960
10019427  mov esi, eax
10019429  pop esi
1001942a  ret 
1001942b  cmp dword ptr [0x1003ba08], esi
10019431  jne 0x100194e6
10019437  push esi
10019438  push esi
10019439  push 1
1001943b  call 0x10019510
10019440  add esp, 0xc
10019443  mov dword ptr [0x1003ba08], 1
1001944d  mov eax, esi
1001944f  pop esi
10019450  ret 
10019451  cmp dword ptr [0x1003ba08], esi
10019457  je 0x100194e6
1001945d  push esi
1001945e  push esi
1001945f  push 2
10019461  call 0x10019510
10019466  add esp, 0xc
10019469  mov dword ptr [0x1003ba08], esi
1001946f  mov eax, esi
10019471  pop esi
10019472  ret 
10019473  mov eax, dword ptr [0x1003b9f0]
10019478  mov edx, dword ptr [0x1003ba00]
1001947e  sub eax, edx
10019480  cmp eax, ecx
10019482  mov dword ptr [0x1003b9f0], eax
10019487  jbe 0x100194bb
10019489  cmp word ptr [eax], 2
1001948d  je 0x1001949e
1001948f  movsx edx, word ptr [eax + 4]
10019493  sub eax, edx
10019495  cmp eax, ecx
10019497  mov dword ptr [0x1003b9f0], eax
1001949c  ja 0x10019489
1001949e  cmp eax, ecx
100194a0  jbe 0x100194bb
100194a2  movsx ecx, word ptr [eax + 2]
100194a6  mov dword ptr [0x1003ba00], ecx
100194ac  movsx edx, word ptr [eax + 2]
100194b0  add eax, edx
100194b2  mov dword ptr [0x1003b9f0], eax
100194b7  mov eax, esi
100194b9  pop esi
100194ba  ret 
100194bb  call 0x10019cf0
100194c0  mov eax, dword ptr [0x1003b9ec]
100194c5  mov dword ptr [0x1003ba08], esi
100194cb  mov dword ptr [0x1003b9f0], eax
100194d0  mov dword ptr [0x1003ba00], esi
100194d6  mov dword ptr [0x1003b9f8], esi
100194dc  mov eax, esi
100194de  pop esi
100194df  ret 
100194e0  mov esi, dword ptr [0x1003ba08]
100194e6  mov eax, esi
100194e8  pop esi
100194e9  ret 
