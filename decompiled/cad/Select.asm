10003c30  push esi
10003c31  push 0
10003c33  mov dword ptr [0x1001bbf0], 1
10003c3d  call 0x10001240
10003c42  add esp, 4
10003c45  mov esi, eax
10003c47  push 0
10003c49  push 0
10003c4b  push 3
10003c4d  call 0x10019510
10003c52  add esp, 0xc
10003c55  push 0x1001bc78
10003c5a  push 4
10003c5c  push -1
10003c5e  call 0x10019510
10003c63  mov ecx, dword ptr [0x1001bc78]
10003c69  mov eax, dword ptr [0x1001bc80]
10003c6e  add esp, 0xc
10003c71  lea edx, [ecx*4]
10003c78  push eax
10003c79  push edx
10003c7a  push -1
10003c7c  call 0x10019510
10003c81  add esp, 0xc
10003c84  push 1
10003c86  call 0x10001240
10003c8b  add esp, 4
10003c8e  push esi
10003c8f  push eax
10003c90  call 0x10007900
10003c95  add esp, 8
10003c98  push eax
10003c99  push 1
10003c9b  call 0x10001220
10003ca0  add esp, 8
10003ca3  push 0x1001bc78
10003ca8  push 4
10003caa  push -1
10003cac  call 0x10019510
10003cb1  mov ecx, dword ptr [0x1001bc78]
10003cb7  mov eax, dword ptr [0x1001bc80]
10003cbc  add esp, 0xc
10003cbf  lea edx, [ecx*4]
10003cc6  push eax
10003cc7  push edx
10003cc8  push -1
10003cca  call 0x10019510
10003ccf  add esp, 0xc
10003cd2  mov dword ptr [0x1001bbf0], 0
10003cdc  pop esi
10003cdd  ret 
