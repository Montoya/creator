10001740  mov eax, dword ptr [esp + 4]
10001744  push eax
10001745  push 0
10001747  call 0x10001220
1000174c  mov ecx, dword ptr [esp + 0x10]
10001750  add esp, 8
10001753  push ecx
10001754  push 0
10001756  call 0x10001220
1000175b  mov edx, dword ptr [esp + 0x14]
1000175f  add esp, 8
10001762  push edx
10001763  push 0
10001765  call 0x10001220
1000176a  mov eax, dword ptr [esp + 0x18]
1000176e  add esp, 8
10001771  push eax
10001772  push 0
10001774  call 0x10001220
10001779  mov ecx, dword ptr [0x1003d1f0]
1000177f  add esp, 8
10001782  mov edx, dword ptr [ecx + 0x6a0]
10001788  call dword ptr [edx + 0x5c0]
1000178e  push 0
10001790  call 0x10001240
10001795  add esp, 4
10001798  ret 
