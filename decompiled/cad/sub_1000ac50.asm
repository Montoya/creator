1000ac50  movsx eax, word ptr [esp + 4]
1000ac55  mov ecx, dword ptr [0x1001bc58]
1000ac5b  mov eax, dword ptr [ecx + eax*4]
1000ac5e  test eax, eax
1000ac60  je 0x1000ac87
1000ac62  mov ax, word ptr [eax + 2]
1000ac66  test ax, ax
1000ac69  je 0x1000ac87
1000ac6b  push 0
1000ac6d  push eax
1000ac6e  call 0x10001370
1000ac73  mov edx, dword ptr [eax + 0x3a]
1000ac76  add esp, 8
1000ac79  and edx, 0x68
1000ac7c  cmp dl, 0x20
1000ac7f  jne 0x1000ac87
1000ac81  mov eax, 1
1000ac86  ret 
1000ac87  xor eax, eax
1000ac89  ret 
