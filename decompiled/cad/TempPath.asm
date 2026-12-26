10003490  push ebp
10003491  push esi
10003492  push edi
10003493  push 0
10003495  call 0x10001240
1000349a  add esp, 4
1000349d  mov esi, eax
1000349f  push 0x40
100034a1  call 0x100013d0
100034a6  mov ebp, dword ptr [0x1001a04c]
100034ac  add esp, 4
100034af  mov edi, eax
100034b1  push 0
100034b3  push 0
100034b5  call ebp
100034b7  cmp eax, esi
100034b9  jg 0x100034c1
100034bb  push edi
100034bc  push esi
100034bd  call ebp
100034bf  jmp 0x1000350a
100034c1  push ebx
100034c2  lea ebx, [eax + 5]
100034c5  push ebx
100034c6  call dword ptr [0x1001a088]
100034cc  add esp, 4
100034cf  mov esi, eax
100034d1  push esi
100034d2  push ebx
100034d3  call ebp
100034d5  cmp byte ptr [esi + 1], 0x3a
100034d9  jne 0x100034fc
100034db  mov al, byte ptr [esi + 2]
100034de  cmp al, 0x5c
100034e0  je 0x100034e6
100034e2  cmp al, 0x2f
100034e4  jne 0x100034fc
100034e6  mov eax, esi
100034e8  mov ecx, edi
100034ea  mov dx, word ptr [eax]
100034ed  mov word ptr [ecx], dx
100034f0  mov al, byte ptr [eax + 2]
100034f3  mov byte ptr [edi + 3], 0
100034f7  mov byte ptr [ecx + 2], al
100034fa  jmp 0x100034ff
100034fc  mov byte ptr [edi], 0
100034ff  push esi
10003500  call dword ptr [0x1001a094]
10003506  add esp, 4
10003509  pop ebx
1000350a  or ecx, 0xffffffff
1000350d  xor eax, eax
1000350f  repne scasb al, byte ptr es:[edi]
10003511  not ecx
10003513  dec ecx
10003514  push ecx
10003515  push eax
10003516  call 0x10001220
1000351b  add esp, 8
1000351e  pop edi
1000351f  pop esi
10003520  pop ebp
10003521  ret 
