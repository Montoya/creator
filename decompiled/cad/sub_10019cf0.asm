10019cf0  mov eax, dword ptr [0x1003ba04]
10019cf5  push esi
10019cf6  mov esi, dword ptr [0x1003b9f0]
10019cfc  test eax, eax
10019cfe  jle 0x10019d39
10019d00  cmp esi, dword ptr [0x1003b9f4]
10019d06  jae 0x10019d39
10019d08  movsx eax, word ptr [esi]
10019d0b  sub eax, 2
10019d0e  je 0x10019d24
10019d10  sub eax, 2
10019d13  jne 0x10019d2a
10019d15  mov ax, word ptr [esi + 6]
10019d19  push eax
10019d1a  call 0x10019c60
10019d1f  add esp, 4
10019d22  jmp 0x10019d2a
10019d24  dec dword ptr [0x1003ba04]
10019d2a  movsx ecx, word ptr [esi + 2]
10019d2e  mov eax, dword ptr [0x1003ba04]
10019d33  add esi, ecx
10019d35  test eax, eax
10019d37  jg 0x10019d00
10019d39  mov dword ptr [0x1003ba04], 0
10019d43  pop esi
10019d44  ret 
