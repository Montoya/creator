100176d0  mov eax, dword ptr [0x1003b9d0]
100176d5  push esi
100176d6  mov esi, dword ptr [0x1001a094]
100176dc  test eax, eax
100176de  je 0x100176e6
100176e0  push eax
100176e1  call esi
100176e3  add esp, 4
100176e6  mov eax, dword ptr [0x1003b9d4]
100176eb  test eax, eax
100176ed  je 0x100176f5
100176ef  push eax
100176f0  call esi
100176f2  add esp, 4
100176f5  pop esi
100176f6  ret 
