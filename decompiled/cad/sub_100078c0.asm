100078c0  mov ecx, dword ptr [esp + 4]
100078c4  mov edx, dword ptr [esp + 8]
100078c8  push esi
100078c9  push edi
100078ca  mov eax, dword ptr [ecx + 0xc]
100078cd  mov edi, dword ptr [ecx + 0x10]
100078d0  mov dword ptr [ecx + 0x10], eax
100078d3  mov eax, dword ptr [edx + 0x30]
100078d6  cdq 
100078d7  idiv dword ptr [0x1001b6d0]
100078dd  mov esi, dword ptr [ecx + 0x18]
100078e0  sub eax, edi
100078e2  pop edi
100078e3  sub eax, esi
100078e5  inc eax
100078e6  mov dword ptr [ecx + 0xc], eax
100078e9  mov eax, dword ptr [ecx + 0x14]
100078ec  mov dword ptr [ecx + 0x14], esi
100078ef  mov dword ptr [ecx + 0x18], eax
100078f2  pop esi
100078f3  ret 
