1000b040  sub esp, 8
1000b043  push ebx
1000b044  push ebp
1000b045  push esi
1000b046  push edi
1000b047  xor ebx, ebx
1000b049  push ebx
1000b04a  push ebx
1000b04b  call 0x10001370
1000b050  mov esi, eax
1000b052  add esp, 8
1000b055  mov eax, dword ptr [esi + 8]
1000b058  cmp eax, ebx
1000b05a  je 0x1000b070
1000b05c  mov ecx, dword ptr [esi + 0x3a]
1000b05f  and ecx, 7
1000b062  cmp cl, 2
1000b065  je 0x1000b070
1000b067  add esi, eax
1000b069  mov eax, dword ptr [esi + 8]
1000b06c  cmp eax, ebx
1000b06e  jne 0x1000b05c
1000b070  cmp esi, ebx
1000b072  je 0x1000b22c
1000b078  mov eax, dword ptr [esi + 0x3a]
1000b07b  mov edx, eax
1000b07d  and edx, 7
1000b080  cmp dl, 2
1000b083  jne 0x1000b090
1000b085  and ah, 0xf7
1000b088  mov dword ptr [esi + 0x3a], eax
1000b08b  jmp 0x1000b148
1000b090  mov ecx, eax
1000b092  and ecx, 0x100
1000b098  cmp ecx, 0x100
1000b09e  jne 0x1000b143
1000b0a4  mov eax, dword ptr [0x1001bc58]
1000b0a9  xor edx, edx
1000b0ab  mov dx, word ptr [esi + 6]
1000b0af  mov eax, dword ptr [eax + edx*4]
1000b0b2  cmp eax, ebx
1000b0b4  je 0x1000b0c0
1000b0b6  and dword ptr [eax + 0x84], 0xfeffffff
1000b0c0  lea ecx, [esp + 0x10]
1000b0c4  lea edx, [esp + 0x14]
1000b0c8  push ecx
1000b0c9  push edx
1000b0ca  push esi
1000b0cb  mov dword ptr [esp + 0x1c], ebx
1000b0cf  mov dword ptr [esp + 0x20], ebx
1000b0d3  call 0x1000a500
1000b0d8  mov eax, dword ptr [esp + 0x20]
1000b0dc  add esp, 0xc
1000b0df  cmp ax, bx
1000b0e2  je 0x1000b125
1000b0e4  cmp word ptr [esp + 0x10], bx
1000b0e9  je 0x1000b125
1000b0eb  push 3
1000b0ed  push eax
1000b0ee  call 0x10001370
1000b0f3  add esp, 8
1000b0f6  cmp eax, ebx
1000b0f8  je 0x1000b106
1000b0fa  mov word ptr [eax + 4], bx
1000b0fe  mov word ptr [eax + 6], bx
1000b102  mov word ptr [eax + 8], bx
1000b106  mov eax, dword ptr [esp + 0x10]
1000b10a  push 3
1000b10c  push eax
1000b10d  call 0x10001370
1000b112  add esp, 8
1000b115  cmp eax, ebx
1000b117  je 0x1000b125
1000b119  mov word ptr [eax + 4], bx
1000b11d  mov word ptr [eax + 6], bx
1000b121  mov word ptr [eax + 8], bx
1000b125  cmp word ptr [esi + 6], bx
1000b129  mov edi, esi
1000b12b  je 0x1000b148
1000b12d  push 1
1000b12f  push edi
1000b130  call 0x10018170
1000b135  mov edi, dword ptr [edi + 0x10]
1000b138  add esp, 8
1000b13b  cmp word ptr [edi + 6], bx
1000b13f  jne 0x1000b12d
1000b141  jmp 0x1000b148
1000b143  test ah, 8
1000b146  jne 0x1000b17e
1000b148  mov eax, dword ptr [esi + 0xc]
1000b14b  cmp eax, ebx
1000b14d  je 0x1000b16e
1000b14f  add esi, eax
1000b151  mov eax, dword ptr [esi + 8]
1000b154  cmp eax, ebx
1000b156  je 0x1000b171
1000b158  mov ecx, dword ptr [esi + 0x3a]
1000b15b  and ecx, 7
1000b15e  cmp cl, 2
1000b161  je 0x1000b171
1000b163  add esi, eax
1000b165  mov eax, dword ptr [esi + 8]
1000b168  cmp eax, ebx
1000b16a  jne 0x1000b158
1000b16c  jmp 0x1000b171
1000b16e  mov esi, dword ptr [esi + 0x10]
1000b171  cmp esi, ebx
1000b173  jne 0x1000b078
1000b179  jmp 0x1000b224
1000b17e  mov ecx, dword ptr [esi + 0x3a]
1000b181  mov eax, dword ptr [esi + 8]
1000b184  and ch, 0xf7
1000b187  cmp eax, ebx
1000b189  mov dword ptr [esi + 0x3a], ecx
1000b18c  je 0x1000b224
1000b192  mov ebx, dword ptr [esi + 0x10]
1000b195  mov ebp, esi
1000b197  add esi, eax
1000b199  mov eax, dword ptr [esi + 0xc]
1000b19c  test eax, eax
1000b19e  je 0x1000b1a5
1000b1a0  lea edi, [esi + eax]
1000b1a3  jmp 0x1000b1a7
1000b1a5  xor edi, edi
1000b1a7  push ebx
1000b1a8  push esi
1000b1a9  call 0x10009c60
1000b1ae  add esp, 8
1000b1b1  test edi, edi
1000b1b3  je 0x1000b1b9
1000b1b5  mov esi, edi
1000b1b7  jmp 0x1000b199
1000b1b9  mov edx, dword ptr [0x1001bc6c]
1000b1bf  mov di, word ptr [ebx + 6]
1000b1c3  mov eax, dword ptr [0x1001bc5c]
1000b1c8  xor ecx, ecx
1000b1ca  test edx, edx
1000b1cc  jle 0x1000b1f0
1000b1ce  add eax, 2
1000b1d1  mov dx, word ptr [eax]
1000b1d4  cmp dx, word ptr [ebp + 6]
1000b1d8  jne 0x1000b1dd
1000b1da  mov word ptr [eax], di
1000b1dd  mov ebx, dword ptr [0x1001bc6c]
1000b1e3  add eax, 0x98
1000b1e8  inc ecx
1000b1e9  movsx edx, cx
1000b1ec  cmp edx, ebx
1000b1ee  jl 0x1000b1d1
1000b1f0  mov ax, word ptr [ebp + 6]
1000b1f4  push eax
1000b1f5  call 0x10001430
1000b1fa  add esp, 4
1000b1fd  push 0
1000b1ff  call 0x10001240
1000b204  add esp, 4
1000b207  test di, di
1000b20a  je 0x1000b222
1000b20c  push 0
1000b20e  push edi
1000b20f  call 0x10001370
1000b214  add esp, 8
1000b217  push 1
1000b219  push eax
1000b21a  call 0x10018170
1000b21f  add esp, 8
1000b222  xor ebx, ebx
1000b224  cmp esi, ebx
1000b226  jne 0x1000b047
1000b22c  pop edi
1000b22d  pop esi
1000b22e  pop ebp
1000b22f  pop ebx
1000b230  add esp, 8
1000b233  ret 
