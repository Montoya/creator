10003b90  push esi
10003b91  push 0
10003b93  mov dword ptr [0x1001bbf0], 1
10003b9d  call 0x10001240
10003ba2  mov esi, eax
10003ba4  add esp, 4
10003ba7  test esi, esi
10003ba9  jl 0x10003bae
10003bab  and esi, 3
10003bae  push 1
10003bb0  call 0x10001240
10003bb5  add esp, 4
10003bb8  push esi
10003bb9  push eax
10003bba  call 0x10004ca0
10003bbf  add esp, 8
10003bc2  push eax
10003bc3  push 0
10003bc5  call 0x10001220
10003bca  add esp, 8
10003bcd  mov dword ptr [0x1001bbf0], 0
10003bd7  pop esi
10003bd8  ret 
