100055c0  push ecx
100055c1  mov eax, dword ptr [0x1001bc78]
100055c6  push ebx
100055c7  push ebp
100055c8  push esi
100055c9  push edi
100055ca  xor ebx, ebx
100055cc  xor edi, edi
100055ce  xor ebp, ebp
100055d0  test eax, eax
100055d2  jle 0x100055ff
100055d4  shl eax, 2
100055d7  push eax
100055d8  call dword ptr [0x1001a088]
100055de  mov ebx, eax
100055e0  add esp, 4
100055e3  test ebx, ebx
100055e5  je 0x100055ff
100055e7  mov ecx, dword ptr [0x1001bc78]
100055ed  mov esi, dword ptr [0x1001bc80]
100055f3  mov edi, ebx
100055f5  mov dword ptr [esp + 0x10], ecx
100055f9  rep movsd dword ptr es:[edi], dword ptr [esi]
100055fb  mov edi, dword ptr [esp + 0x10]
100055ff  movsx ecx, word ptr [esp + 0x1c]
10005604  mov edx, dword ptr [esp + 0x18]
10005608  push ecx
10005609  push edx
1000560a  call 0x10007900
1000560f  mov eax, dword ptr [0x1001bc78]
10005614  add esp, 8
10005617  xor esi, esi
10005619  test eax, eax
1000561b  jle 0x1000563b
1000561d  mov eax, dword ptr [0x1001bc80]
10005622  mov cx, word ptr [eax + esi*4]
10005626  push ecx
10005627  call 0x10005300
1000562c  add esp, 4
1000562f  or ebp, eax
10005631  mov eax, dword ptr [0x1001bc78]
10005636  inc esi
10005637  cmp esi, eax
10005639  jl 0x1000561d
1000563b  test edi, edi
1000563d  mov dword ptr [0x1001bc78], edi
10005643  jle 0x1000565b
10005645  mov ecx, edi
10005647  mov edi, dword ptr [0x1001bc80]
1000564d  mov esi, ebx
1000564f  push ebx
10005650  rep movsd dword ptr es:[edi], dword ptr [esi]
10005652  call dword ptr [0x1001a094]
10005658  add esp, 4
1000565b  pop edi
1000565c  mov eax, ebp
1000565e  pop esi
1000565f  pop ebp
10005660  pop ebx
10005661  pop ecx
10005662  ret 
