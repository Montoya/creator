10017960  push ebx
10017961  push 0
10017963  mov dword ptr [0x1001bbf0], 1
1001796d  call 0x10001240
10017972  mov ebx, eax
10017974  add esp, 4
10017977  test bl, 6
1001797a  jne 0x1001798a
1001797c  test byte ptr [0x1003b9e4], 6
10017983  je 0x1001798a
10017985  call 0x100179a0
1001798a  mov dword ptr [0x1003b9e4], ebx
10017990  mov dword ptr [0x1001bbf0], 0
1001799a  pop ebx
1001799b  ret 
