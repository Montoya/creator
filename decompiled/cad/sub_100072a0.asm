100072a0  push ebx
100072a1  mov ebx, dword ptr [esp + 8]
100072a5  push esi
100072a6  push edi
100072a7  test ebx, ebx
100072a9  je 0x10007418
100072af  cmp word ptr [esp + 0x14], 0
100072b5  je 0x10007418
100072bb  mov eax, dword ptr [0x1001bc68]
100072c0  mov ecx, dword ptr [0x1001bc64]
100072c6  mov edx, eax
100072c8  sub edx, ecx
100072ca  cmp edx, 2
100072cd  jae 0x100073a5
100072d3  add eax, 0x1388
100072d8  push eax
100072d9  mov eax, dword ptr [0x1001bc60]
100072de  push eax
100072df  call dword ptr [0x1001a084]
100072e5  add esp, 8
100072e8  test eax, eax
100072ea  je 0x10007418
100072f0  mov esi, dword ptr [0x1001bc68]
100072f6  mov ecx, dword ptr [0x1001bc60]
100072fc  add esi, 0x1388
10007302  cmp eax, ecx
10007304  mov dword ptr [0x1001bc68], esi
1000730a  je 0x10007398
10007310  mov esi, dword ptr [0x1001bc6c]
10007316  mov edx, eax
10007318  sub edx, ecx
1000731a  mov ecx, dword ptr [0x1001bc5c]
10007320  xor edi, edi
10007322  test esi, esi
10007324  jle 0x10007398
10007326  add ecx, 0x68
10007329  mov esi, dword ptr [ecx - 4]
1000732c  test esi, esi
1000732e  je 0x10007335
10007330  add esi, edx
10007332  mov dword ptr [ecx - 4], esi
10007335  mov esi, dword ptr [ecx]
10007337  test esi, esi
10007339  je 0x1000733f
1000733b  add esi, edx
1000733d  mov dword ptr [ecx], esi
1000733f  mov esi, dword ptr [ecx + 4]
10007342  test esi, esi
10007344  je 0x1000734b
10007346  add esi, edx
10007348  mov dword ptr [ecx + 4], esi
1000734b  mov esi, dword ptr [ecx + 8]
1000734e  test esi, esi
10007350  je 0x10007357
10007352  add esi, edx
10007354  mov dword ptr [ecx + 8], esi
10007357  mov esi, dword ptr [ecx + 0xc]
1000735a  test esi, esi
1000735c  je 0x10007363
1000735e  add esi, edx
10007360  mov dword ptr [ecx + 0xc], esi
10007363  mov esi, dword ptr [ecx + 0x10]
10007366  test esi, esi
10007368  je 0x1000736f
1000736a  add esi, edx
1000736c  mov dword ptr [ecx + 0x10], esi
1000736f  mov esi, dword ptr [ecx + 0x18]
10007372  test esi, esi
10007374  je 0x1000737b
10007376  add esi, edx
10007378  mov dword ptr [ecx + 0x18], esi
1000737b  mov esi, dword ptr [ecx + 0x2c]
1000737e  test esi, esi
10007380  je 0x10007387
10007382  add esi, edx
10007384  mov dword ptr [ecx + 0x2c], esi
10007387  mov esi, dword ptr [0x1001bc6c]
1000738d  add ecx, 0x98
10007393  inc edi
10007394  cmp edi, esi
10007396  jl 0x10007329
10007398  mov ecx, dword ptr [0x1001bc64]
1000739e  mov dword ptr [0x1001bc60], eax
100073a3  jmp 0x100073aa
100073a5  mov eax, dword ptr [0x1001bc60]
100073aa  mov dl, byte ptr [esp + 0x18]
100073ae  test dl, 4
100073b1  je 0x100073e3
100073b3  mov esi, dword ptr [ebx + 0x74]
100073b6  test esi, esi
100073b8  jne 0x100073bd
100073ba  lea esi, [ecx + eax]
100073bd  mov edx, dword ptr [ebx + 0x5c]
100073c0  lea ecx, [esp + 0x14]
100073c4  push 2
100073c6  push ecx
100073c7  lea eax, [esi + edx*2]
100073ca  push eax
100073cb  call 0x100057d0
100073d0  mov eax, dword ptr [ebx + 0x5c]
100073d3  add esp, 0xc
100073d6  inc eax
100073d7  mov dword ptr [ebx + 0x74], esi
100073da  mov dword ptr [ebx + 0x5c], eax
100073dd  xor eax, eax
100073df  pop edi
100073e0  pop esi
100073e1  pop ebx
100073e2  ret 
100073e3  test dl, 8
100073e6  je 0x10007412
100073e8  mov esi, dword ptr [ebx + 0x78]
100073eb  test esi, esi
100073ed  jne 0x100073f2
100073ef  lea esi, [ecx + eax]
100073f2  mov edx, dword ptr [ebx + 0x60]
100073f5  lea ecx, [esp + 0x14]
100073f9  push 2
100073fb  push ecx
100073fc  lea eax, [esi + edx*2]
100073ff  push eax
10007400  call 0x100057d0
10007405  mov eax, dword ptr [ebx + 0x60]
10007408  add esp, 0xc
1000740b  inc eax
1000740c  mov dword ptr [ebx + 0x78], esi
1000740f  mov dword ptr [ebx + 0x60], eax
10007412  xor eax, eax
10007414  pop edi
10007415  pop esi
10007416  pop ebx
10007417  ret 
10007418  pop edi
10007419  pop esi
1000741a  or eax, 0xffffffff
1000741d  pop ebx
1000741e  ret 
