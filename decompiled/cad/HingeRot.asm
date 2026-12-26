10004250  push ebx
10004251  push esi
10004252  push edi
10004253  push 0
10004255  mov dword ptr [0x1001bbf0], 1
1000425f  call 0x10001240
10004264  add esp, 4
10004267  mov esi, eax
10004269  push 0
1000426b  call 0x10001240
10004270  add esp, 4
10004273  mov edi, eax
10004275  push 0
10004277  call 0x10001240
1000427c  add esp, 4
1000427f  mov ebx, eax
10004281  push 1
10004283  call 0x10001240
10004288  add esp, 4
1000428b  push esi
1000428c  push edi
1000428d  push ebx
1000428e  push eax
1000428f  call 0x1000b790
10004294  movsx eax, ax
10004297  add esp, 0x10
1000429a  push eax
1000429b  push 0
1000429d  call 0x10001220
100042a2  add esp, 8
100042a5  mov dword ptr [0x1001bbf0], 0
100042af  pop edi
100042b0  pop esi
100042b1  pop ebx
100042b2  ret 
