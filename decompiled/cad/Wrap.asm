100044a0  push 1
100044a2  mov dword ptr [0x1001bbf0], 1
100044ac  call 0x10001240
100044b1  add esp, 4
100044b4  push 0
100044b6  push eax
100044b7  call 0x10001370
100044bc  add esp, 8
100044bf  test eax, eax
100044c1  je 0x100044ce
100044c3  push 0
100044c5  push eax
100044c6  call 0x10018170
100044cb  add esp, 8
100044ce  mov dword ptr [0x1001bbf0], 0
100044d8  ret 
