10014b20  push ebx
10014b21  push 0
10014b23  mov dword ptr [0x1001bbf0], 1
10014b2d  call 0x10001240
10014b32  add esp, 4
10014b35  mov ebx, eax
10014b37  push 1
10014b39  call 0x10001240
10014b3e  add esp, 4
10014b41  test ax, ax
10014b44  jne 0x10014b68
10014b46  test bl, 4
10014b49  je 0x10014b5f
10014b4b  mov dword ptr [0x1003b998], 0
10014b55  mov dword ptr [0x1003b9b0], 0
10014b5f  and ebx, 3
10014b62  mov dword ptr [0x1001bbb8], ebx
10014b68  mov dword ptr [0x1001bbf0], 0
10014b72  pop ebx
10014b73  ret 
