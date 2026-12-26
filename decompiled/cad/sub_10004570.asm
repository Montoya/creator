10004570  mov eax, dword ptr [0x1001bc58]
10004575  push esi
10004576  mov esi, dword ptr [0x1001a094]
1000457c  push edi
1000457d  xor edi, edi
1000457f  cmp eax, edi
10004581  je 0x10004589
10004583  push eax
10004584  call esi
10004586  add esp, 4
10004589  mov eax, dword ptr [0x1001bc5c]
1000458e  cmp eax, edi
10004590  je 0x10004598
10004592  push eax
10004593  call esi
10004595  add esp, 4
10004598  mov eax, dword ptr [0x1001bc60]
1000459d  cmp eax, edi
1000459f  je 0x100045a7
100045a1  push eax
100045a2  call esi
100045a4  add esp, 4
100045a7  mov eax, dword ptr [0x1001bc80]
100045ac  cmp eax, edi
100045ae  je 0x100045b6
100045b0  push eax
100045b1  call esi
100045b3  add esp, 4
100045b6  mov eax, dword ptr [0x1003b9ec]
100045bb  cmp eax, edi
100045bd  je 0x100045c5
100045bf  push eax
100045c0  call esi
100045c2  add esp, 4
100045c5  mov dword ptr [0x1001bc58], edi
100045cb  mov dword ptr [0x1001bc5c], edi
100045d1  mov dword ptr [0x1001bc60], edi
100045d7  mov dword ptr [0x1001bc80], edi
100045dd  mov dword ptr [0x1003b9ec], edi
100045e3  mov dword ptr [0x1001bc64], edi
100045e9  mov dword ptr [0x1001bc68], edi
100045ef  mov dword ptr [0x1001bc6c], edi
100045f5  mov dword ptr [0x1001bc70], edi
100045fb  mov dword ptr [0x1001bc78], edi
10004601  mov dword ptr [0x1001bc7c], edi
10004607  pop edi
10004608  pop esi
10004609  ret 
