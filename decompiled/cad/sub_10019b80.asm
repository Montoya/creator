10019b80  mov eax, dword ptr [0x1001bc78]
10019b85  test eax, eax
10019b87  jg 0x10019b97
10019b89  push 2
10019b8b  call 0x100193a0
10019b90  add esp, 4
10019b93  xor ax, ax
10019b96  ret 
10019b97  mov eax, dword ptr [0x1001bc80]
10019b9c  mov edx, dword ptr [0x1001bc58]
10019ba2  mov ax, word ptr [eax]
10019ba5  mov ecx, eax
10019ba7  and ecx, 0xffff
10019bad  mov ecx, dword ptr [edx + ecx*4]
10019bb0  test ecx, ecx
10019bb2  je 0x10019bcc
10019bb4  mov cx, word ptr [ecx + 2]
10019bb8  test cx, cx
10019bbb  je 0x10019bcc
10019bbd  mov eax, ecx
10019bbf  and ecx, 0xffff
10019bc5  mov ecx, dword ptr [edx + ecx*4]
10019bc8  test ecx, ecx
10019bca  jne 0x10019bb4
10019bcc  ret 
