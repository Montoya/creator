1000bc30  push esi
1000bc31  push edi
1000bc32  push 0
1000bc34  push 0
1000bc36  call 0x10001370
1000bc3b  mov ecx, dword ptr [eax + 8]
1000bc3e  add esp, 8
1000bc41  test ecx, ecx
1000bc43  je 0x1000bc90
1000bc45  add eax, ecx
1000bc47  mov edi, 0xffff
1000bc4c  mov ecx, dword ptr [eax + 0xc]
1000bc4f  xor esi, esi
1000bc51  test ecx, ecx
1000bc53  je 0x1000bc5a
1000bc55  mov si, word ptr [eax + ecx + 6]
1000bc5a  cmp word ptr [eax + 0x36], di
1000bc5e  jne 0x1000bc7e
1000bc60  mov ecx, dword ptr [eax + 8]
1000bc63  test ecx, ecx
1000bc65  jne 0x1000bc7e
1000bc67  mov ax, word ptr [eax + 6]
1000bc6b  push eax
1000bc6c  call 0x10001430
1000bc71  add esp, 4
1000bc74  push 0
1000bc76  call 0x10001240
1000bc7b  add esp, 4
1000bc7e  test si, si
1000bc81  je 0x1000bc90
1000bc83  push 0
1000bc85  push esi
1000bc86  call 0x10001370
1000bc8b  add esp, 8
1000bc8e  jmp 0x1000bc4c
1000bc90  pop edi
1000bc91  pop esi
1000bc92  ret 
