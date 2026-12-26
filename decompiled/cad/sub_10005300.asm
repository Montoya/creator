10005300  push esi
10005301  push edi
10005302  mov edi, dword ptr [esp + 0xc]
10005306  cmp di, 0x7fbc
1000530b  jae 0x1000539d
10005311  push 0
10005313  push edi
10005314  call 0x10001370
10005319  mov esi, eax
1000531b  add esp, 8
1000531e  test esi, esi
10005320  je 0x1000539d
10005322  mov edx, dword ptr [esi + 0x3a]
10005325  mov eax, edx
10005327  and eax, 7
1000532a  cmp eax, 4
1000532d  je 0x10005334
1000532f  cmp eax, 6
10005332  jne 0x1000535e
10005334  mov ecx, dword ptr [esi + 8]
10005337  test ecx, ecx
10005339  je 0x1000535e
1000533b  xor edi, edi
1000533d  add esi, ecx
1000533f  mov ax, word ptr [esi + 6]
10005343  push eax
10005344  call 0x10005300
10005349  or edi, eax
1000534b  mov eax, dword ptr [esi + 0xc]
1000534e  add esp, 4
10005351  test eax, eax
10005353  je 0x10005359
10005355  add esi, eax
10005357  jmp 0x1000533f
10005359  mov eax, edi
1000535b  pop edi
1000535c  pop esi
1000535d  ret 
1000535e  cmp eax, 2
10005361  jne 0x1000539d
10005363  test edx, 0x10000
10005369  jne 0x1000539d
1000536b  mov eax, dword ptr [0x1001bc58]
10005370  test eax, eax
10005372  je 0x1000539d
10005374  and edi, 0xffff
1000537a  mov edx, dword ptr [eax + edi*4]
1000537d  test edx, edx
1000537f  je 0x1000539d
10005381  xor ecx, ecx
10005383  mov eax, 1
10005388  mov cl, byte ptr [edx + 6]
1000538b  shr ecx, 3
1000538e  sub ecx, 2
10005391  shl eax, cl
10005393  mov ecx, dword ptr [edx + 8]
10005396  not eax
10005398  and eax, ecx
1000539a  pop edi
1000539b  pop esi
1000539c  ret 
1000539d  pop edi
1000539e  xor eax, eax
100053a0  pop esi
100053a1  ret 
