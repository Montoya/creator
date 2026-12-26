10004a60  push esi
10004a61  push edi
10004a62  mov edi, dword ptr [esp + 0xc]
10004a66  push 0
10004a68  push edi
10004a69  call 0x10001370
10004a6e  mov esi, eax
10004a70  add esp, 8
10004a73  test esi, esi
10004a75  jne 0x10004a7d
10004a77  or eax, 0xffffffff
10004a7a  pop edi
10004a7b  pop esi
10004a7c  ret 
10004a7d  mov eax, dword ptr [esp + 0x10]
10004a81  test eax, eax
10004a83  jne 0x10004a8b
10004a85  mov eax, dword ptr [esi + 0x3a]
10004a88  and eax, 7
10004a8b  test al, 4
10004a8d  jne 0x10004a9c
10004a8f  push eax
10004a90  push edi
10004a91  call 0x10004610
10004a96  add esp, 8
10004a99  pop edi
10004a9a  pop esi
10004a9b  ret 
10004a9c  mov ecx, dword ptr [esi + 0x3a]
10004a9f  or ecx, 4
10004aa2  test al, 2
10004aa4  mov dword ptr [esi + 0x3a], ecx
10004aa7  je 0x10004abd
10004aa9  push eax
10004aaa  mov ax, word ptr [esi + 6]
10004aae  or ecx, 2
10004ab1  push eax
10004ab2  mov dword ptr [esi + 0x3a], ecx
10004ab5  call 0x10004610
10004aba  add esp, 8
10004abd  mov eax, dword ptr [esi + 8]
10004ac0  test eax, eax
10004ac2  je 0x10004ad1
10004ac4  push edi
10004ac5  add esi, eax
10004ac7  push edi
10004ac8  push esi
10004ac9  call 0x10004ae0
10004ace  add esp, 0xc
10004ad1  pop edi
10004ad2  pop esi
10004ad3  ret 
