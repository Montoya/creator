10005b40  push esi
10005b41  mov esi, dword ptr [esp + 8]
10005b45  push 0xd
10005b47  mov ax, word ptr [esi + 6]
10005b4b  push eax
10005b4c  call 0x10001370
10005b51  add esp, 8
10005b54  test eax, eax
10005b56  je 0x10005b5d
10005b58  add eax, 4
10005b5b  pop esi
10005b5c  ret 
10005b5d  push 5
10005b5f  push esi
10005b60  call 0x10005ad0
10005b65  add esp, 8
10005b68  test eax, eax
10005b6a  je 0x10005b71
10005b6c  add eax, 4
10005b6f  pop esi
10005b70  ret 
10005b71  xor eax, eax
10005b73  pop esi
10005b74  ret 
