1000b410  push esi
1000b411  mov esi, dword ptr [esp + 8]
1000b415  mov eax, dword ptr [esi + 0x3a]
1000b418  and eax, 0x100
1000b41d  cmp eax, 0x100
1000b422  jne 0x1000b431
1000b424  mov cx, word ptr [esi + 6]
1000b428  push ecx
1000b429  call 0x1000b450
1000b42e  add esp, 4
1000b431  mov eax, dword ptr [esi + 8]
1000b434  test eax, eax
1000b436  je 0x1000b443
1000b438  add eax, esi
1000b43a  push eax
1000b43b  call 0x1000b410
1000b440  add esp, 4
1000b443  mov eax, dword ptr [esi + 0xc]
1000b446  add esi, eax
1000b448  test eax, eax
1000b44a  jne 0x1000b415
1000b44c  pop esi
1000b44d  ret 
