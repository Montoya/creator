100059d0  push ebx
100059d1  push ebp
100059d2  push esi
100059d3  mov esi, dword ptr [esp + 0x10]
100059d7  push edi
100059d8  mov eax, dword ptr [esi + 0x26]
100059db  mov ecx, dword ptr [0x1001b6d0]
100059e1  cdq 
100059e2  idiv ecx
100059e4  push esi
100059e5  mov edi, eax
100059e7  mov eax, dword ptr [esi + 0x2a]
100059ea  cdq 
100059eb  idiv dword ptr [0x1001b6d4]
100059f1  mov ebx, eax
100059f3  mov eax, dword ptr [esi + 0x2e]
100059f6  cdq 
100059f7  idiv ecx
100059f9  mov edx, dword ptr [0x1003d1e4]
100059ff  mov ecx, dword ptr [0x1003d1ec]
10005a05  add edx, ebx
10005a07  mov dword ptr [0x1003d1e4], edx
10005a0d  mov ebp, eax
10005a0f  mov eax, dword ptr [0x1003d1e0]
10005a14  add eax, edi
10005a16  add ecx, ebp
10005a18  mov dword ptr [0x1003d1e0], eax
10005a1d  mov dword ptr [0x1003d1ec], ecx
10005a23  call 0x10005b40
10005a28  add esp, 4
10005a2b  mov dword ptr [esp + 0x14], eax
10005a2f  test eax, eax
10005a31  je 0x10005a6c
10005a33  mov ax, word ptr [esi + 6]
10005a37  push 3
10005a39  push eax
10005a3a  call 0x10001370
10005a3f  add esp, 8
10005a42  test eax, eax
10005a44  je 0x10005a59
10005a46  mov cx, word ptr [eax + 6]
10005a4a  mov edx, dword ptr [esp + 0x18]
10005a4e  sar ecx, 0xe
10005a51  neg ecx
10005a53  and ecx, 3
10005a56  mov dword ptr [edx + 0xc], ecx
10005a59  mov eax, dword ptr [esp + 0x18]
10005a5d  mov ecx, dword ptr [esp + 0x14]
10005a61  push esi
10005a62  push eax
10005a63  push ecx
10005a64  call 0x10005d60
10005a69  add esp, 0xc
10005a6c  mov edx, dword ptr [esp + 0x18]
10005a70  push 1
10005a72  push 8
10005a74  push edx
10005a75  push esi
10005a76  call 0x10005b80
10005a7b  mov eax, dword ptr [esi + 8]
10005a7e  add esp, 0x10
10005a81  test eax, eax
10005a83  je 0x10005a95
10005a85  mov ecx, dword ptr [esp + 0x18]
10005a89  add eax, esi
10005a8b  push ecx
10005a8c  push eax
10005a8d  call 0x100059d0
10005a92  add esp, 8
10005a95  mov ecx, dword ptr [0x1003d1e0]
10005a9b  mov eax, dword ptr [0x1003d1e4]
10005aa0  sub ecx, edi
10005aa2  mov edi, dword ptr [0x1003d1ec]
10005aa8  sub eax, ebx
10005aaa  sub edi, ebp
10005aac  mov dword ptr [0x1003d1e0], ecx
10005ab2  mov dword ptr [0x1003d1e4], eax
10005ab7  mov dword ptr [0x1003d1ec], edi
10005abd  mov eax, dword ptr [esi + 0xc]
10005ac0  add esi, eax
10005ac2  test eax, eax
10005ac4  jne 0x100059d8
10005aca  pop edi
10005acb  pop esi
10005acc  pop ebp
10005acd  pop ebx
10005ace  ret 
