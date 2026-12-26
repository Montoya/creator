10001800  mov eax, dword ptr [esp + 4]
10001804  push eax
10001805  push 0
10001807  call 0x10001220
1000180c  mov ecx, dword ptr [esp + 0x10]
10001810  add esp, 8
10001813  push ecx
10001814  push 0
10001816  call 0x10001220
1000181b  mov edx, dword ptr [0x1003d1f0]
10001821  add esp, 8
10001824  mov eax, dword ptr [edx + 0x6a0]
1000182a  jmp dword ptr [eax + 0x5cc]
