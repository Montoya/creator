100016d0  push esi
100016d1  push 0
100016d3  mov dword ptr [0x1001bbf0], 1
100016dd  call 0x10001240
100016e2  add esp, 4
100016e5  mov esi, eax
100016e7  push 1
100016e9  call 0x10001240
100016ee  add esp, 4
100016f1  test ax, ax
100016f4  jne 0x10001707
100016f6  call 0x100023c0
100016fb  mov dword ptr [0x1001bbf0], 0
10001705  pop esi
10001706  ret 
10001707  cmp esi, -1
1000170a  jne 0x1000171e
1000170c  mov word ptr [0x1001b030], ax
10001712  mov dword ptr [0x1001bbf0], 0
1000171c  pop esi
1000171d  ret 
1000171e  push esi
1000171f  push eax
10001720  call 0x100019e0
10001725  add esp, 8
10001728  mov dword ptr [0x1001bbf0], 0
10001732  pop esi
10001733  ret 
