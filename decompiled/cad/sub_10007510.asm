10007510  mov cl, byte ptr [esp + 0xc]
10007514  mov edx, dword ptr [esp + 4]
10007518  xor eax, eax
1000751a  push esi
1000751b  test cl, 0x10
1000751e  je 0x10007528
10007520  mov eax, dword ptr [edx + 0x64]
10007523  mov ecx, dword ptr [edx + 0x4c]
10007526  jmp 0x10007546
10007528  test cl, 0x20
1000752b  je 0x10007535
1000752d  mov eax, dword ptr [edx + 0x68]
10007530  mov ecx, dword ptr [edx + 0x50]
10007533  jmp 0x10007546
10007535  test cl, 0x40
10007538  je 0x10007542
1000753a  mov eax, dword ptr [edx + 0x6c]
1000753d  mov ecx, dword ptr [edx + 0x54]
10007540  jmp 0x10007546
10007542  mov ecx, dword ptr [esp + 0x10]
10007546  test ecx, ecx
10007548  mov dword ptr [0x1003d1e8], edx
1000754e  jle 0x1000756b
10007550  mov edx, dword ptr [esp + 0xc]
10007554  mov esi, 0x800
10007559  test dword ptr [eax + 8], esi
1000755c  je 0x10007563
1000755e  test edx, edx
10007560  je 0x1000756d
10007562  dec edx
10007563  add eax, 0x20
10007566  dec ecx
10007567  test ecx, ecx
10007569  jg 0x10007559
1000756b  xor eax, eax
1000756d  pop esi
1000756e  ret 
