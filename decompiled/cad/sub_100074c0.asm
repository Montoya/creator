100074c0  push esi
100074c1  mov esi, dword ptr [esp + 8]
100074c5  push edi
100074c6  mov edi, dword ptr [esp + 0x10]
100074ca  push 2
100074cc  push 8
100074ce  push edi
100074cf  push esi
100074d0  call 0x10005b80
100074d5  add esp, 0x10
100074d8  push edi
100074d9  push esi
100074da  call 0x1000bb40
100074df  mov eax, dword ptr [esi + 8]
100074e2  add esp, 8
100074e5  test eax, eax
100074e7  je 0x100074f5
100074e9  add eax, esi
100074eb  push edi
100074ec  push eax
100074ed  call 0x100074c0
100074f2  add esp, 8
100074f5  mov eax, dword ptr [esi + 0xc]
100074f8  add esi, eax
100074fa  test eax, eax
100074fc  jne 0x100074ca
100074fe  pop edi
100074ff  pop esi
10007500  ret 
