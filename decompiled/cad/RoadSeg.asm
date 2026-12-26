10004380  push esi
10004381  push 0x43
10004383  mov dword ptr [0x1001bbf0], 1
1000438d  call 0x100013d0
10004392  add esp, 4
10004395  mov esi, eax
10004397  push 0
10004399  call 0x10001240
1000439e  add esp, 4
100043a1  push esi
100043a2  push eax
100043a3  call 0x1000bfe0
100043a8  movsx eax, ax
100043ab  add esp, 8
100043ae  push eax
100043af  push 1
100043b1  call 0x10001220
100043b6  add esp, 8
100043b9  mov dword ptr [0x1001bbf0], 0
100043c3  pop esi
100043c4  ret 
