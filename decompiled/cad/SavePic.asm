10013880  sub esp, 8
10013883  mov dword ptr [0x1001bbf0], 1
1001388d  push ebx
1001388e  push esi
1001388f  push edi
10013890  push 0
10013892  or ebx, 0xffffffff
10013895  call 0x10001240
1001389a  add esp, 4
1001389d  push 0x40
1001389f  call 0x100013d0
100138a4  add esp, 4
100138a7  mov edi, eax
100138a9  lea eax, [esp + 0x10]
100138ad  lea ecx, [esp + 0xc]
100138b1  push eax
100138b2  push ecx
100138b3  call 0x10013b60
100138b8  mov esi, eax
100138ba  add esp, 8
100138bd  test esi, esi
100138bf  je 0x10013903
100138c1  test edi, edi
100138c3  je 0x100138d5
100138c5  push esi
100138c6  push edi
100138c7  call 0x10013d10
100138cc  add esp, 8
100138cf  test eax, eax
100138d1  jne 0x100138ee
100138d3  jmp 0x100138ec
100138d5  mov edx, dword ptr [esp + 0x10]
100138d9  mov eax, dword ptr [esp + 0xc]
100138dd  push edx
100138de  push eax
100138df  push esi
100138e0  call 0x10013ef0
100138e5  add esp, 0xc
100138e8  test eax, eax
100138ea  jne 0x100138ee
100138ec  xor ebx, ebx
100138ee  push esi
100138ef  call dword ptr [0x1001a094]
100138f5  mov ecx, dword ptr [esp + 0x10]
100138f9  add esp, 4
100138fc  push ecx
100138fd  call dword ptr [0x1001a040]
10013903  push ebx
10013904  push 0
10013906  call 0x10001220
1001390b  add esp, 8
1001390e  mov dword ptr [0x1001bbf0], 0
10013918  pop edi
10013919  pop esi
1001391a  pop ebx
1001391b  add esp, 8
1001391e  ret 
