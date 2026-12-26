10004f70  push esi
10004f71  mov esi, dword ptr [esp + 8]
10004f75  push edi
10004f76  mov eax, dword ptr [esi + 0x3a]
10004f79  and eax, 7
10004f7c  cmp al, 2
10004f7e  jne 0x10004f9f
10004f80  mov edx, dword ptr [0x1001bc58]
10004f86  xor ecx, ecx
10004f88  mov cx, word ptr [esi + 6]
10004f8c  push 1
10004f8e  mov eax, dword ptr [edx + ecx*4]
10004f91  mov cx, word ptr [eax]
10004f94  push ecx
10004f95  call 0x10005060
10004f9a  add esp, 8
10004f9d  jmp 0x10004fe1
10004f9f  mov eax, dword ptr [esi + 8]
10004fa2  test eax, eax
10004fa4  je 0x10004fb1
10004fa6  add eax, esi
10004fa8  push eax
10004fa9  call 0x10004f70
10004fae  add esp, 4
10004fb1  mov eax, dword ptr [esi + 0x1a]
10004fb4  mov edx, dword ptr [esi + 0x22]
10004fb7  mov dword ptr [esi + 0x22], eax
10004fba  mov ax, word ptr [esi + 6]
10004fbe  push 3
10004fc0  push eax
10004fc1  mov dword ptr [esi + 0x1a], edx
10004fc4  call 0x10001370
10004fc9  add esp, 8
10004fcc  test eax, eax
10004fce  je 0x10004fe1
10004fd0  mov edx, dword ptr [esi + 0x1a]
10004fd3  mov edi, dword ptr [eax + 0x1a]
10004fd6  mov ecx, dword ptr [eax + 0x12]
10004fd9  sub edx, edi
10004fdb  mov dword ptr [eax + 0x12], edx
10004fde  mov dword ptr [eax + 0x1a], ecx
10004fe1  mov eax, dword ptr [esi + 0x10]
10004fe4  test eax, eax
10004fe6  je 0x10005023
10004fe8  mov eax, dword ptr [eax + 0x22]
10004feb  mov edx, dword ptr [esi + 0x1a]
10004fee  mov ecx, dword ptr [esi + 0x2e]
10004ff1  sub eax, edx
10004ff3  mov dx, word ptr [esi + 6]
10004ff7  sub eax, ecx
10004ff9  mov ecx, dword ptr [esi + 0x26]
10004ffc  push 0x15
10004ffe  push edx
10004fff  mov dword ptr [esi + 0x2e], ecx
10005002  mov dword ptr [esi + 0x26], eax
10005005  call 0x10001370
1000500a  add esp, 8
1000500d  test eax, eax
1000500f  je 0x10005023
10005011  mov ecx, dword ptr [esi + 0x26]
10005014  mov dword ptr [eax + 4], ecx
10005017  mov edx, dword ptr [esi + 0x2a]
1000501a  mov dword ptr [eax + 8], edx
1000501d  mov ecx, dword ptr [esi + 0x2e]
10005020  mov dword ptr [eax + 0xc], ecx
10005023  mov dx, word ptr [esi + 6]
10005027  push 0xf
10005029  push edx
1000502a  call 0x10001370
1000502f  add esp, 8
10005032  test eax, eax
10005034  je 0x10005048
10005036  mov ecx, dword ptr [esi + 0x1a]
10005039  mov dword ptr [eax + 4], ecx
1000503c  mov edx, dword ptr [esi + 0x1e]
1000503f  mov dword ptr [eax + 8], edx
10005042  mov ecx, dword ptr [esi + 0x22]
10005045  mov dword ptr [eax + 0xc], ecx
10005048  mov eax, dword ptr [esi + 0xc]
1000504b  add esi, eax
1000504d  test eax, eax
1000504f  jne 0x10004f76
10005055  pop edi
10005056  pop esi
10005057  ret 
