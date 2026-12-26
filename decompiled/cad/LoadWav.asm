10017460  push ebx
10017461  push ebp
10017462  push esi
10017463  push edi
10017464  push 0
10017466  call 0x10001240
1001746b  add esp, 4
1001746e  mov edi, eax
10017470  push 0x40
10017472  call 0x100013d0
10017477  mov ecx, dword ptr [0x1003d1f0]
1001747d  add esp, 4
10017480  mov edx, dword ptr [ecx + 0x2f4]
10017486  mov esi, dword ptr [edx]
10017488  add esi, 0x100
1001748e  cmp edi, 1
10017491  jle 0x100174a5
10017493  cmp word ptr [esi], 0xffff
10017498  je 0x100174ac
1001749a  mov ebx, dword ptr [esi + 2]
1001749d  add esi, ebx
1001749f  dec edi
100174a0  cmp edi, 1
100174a3  jg 0x10017493
100174a5  cmp word ptr [esi], 0xffff
100174aa  jne 0x100174bd
100174ac  push -2
100174ae  push 0
100174b0  call 0x10001220
100174b5  add esp, 8
100174b8  pop edi
100174b9  pop esi
100174ba  pop ebp
100174bb  pop ebx
100174bc  ret 
100174bd  push eax
100174be  call 0x100171d0
100174c3  mov ebx, eax
100174c5  add esp, 4
100174c8  test ebx, ebx
100174ca  jne 0x100174dc
100174cc  push -1
100174ce  push eax
100174cf  call 0x10001220
100174d4  add esp, 8
100174d7  pop edi
100174d8  pop esi
100174d9  pop ebp
100174da  pop ebx
100174db  ret 
100174dc  mov ebp, dword ptr [ebx + 2]
100174df  mov eax, dword ptr [esi + 2]
100174e2  sub ebp, eax
100174e4  mov eax, dword ptr [0x1003d1f0]
100174e9  mov edx, dword ptr [eax + 0x2fc]
100174ef  mov ecx, dword ptr [eax + 0x2f4]
100174f5  mov eax, dword ptr [eax + 0x2f8]
100174fb  mov edx, dword ptr [edx]
100174fd  mov ecx, dword ptr [ecx]
100174ff  sub edx, esi
10017501  add edx, ecx
10017503  push edx
10017504  mov edx, dword ptr [eax]
10017506  mov eax, dword ptr [esi + 2]
10017509  add edx, ecx
1001750b  mov ecx, dword ptr [ebx + 2]
1001750e  push ebx
1001750f  push edx
10017510  push eax
10017511  push ecx
10017512  push esi
10017513  call 0x10001320
10017518  movsx eax, ax
1001751b  add esp, 0x18
1001751e  test eax, eax
10017520  je 0x100175c2
10017526  mov ecx, dword ptr [0x1003d1f0]
1001752c  mov edx, dword ptr [ecx + 0x2f8]
10017532  mov eax, dword ptr [edx]
10017534  lea eax, [eax + eax*2]
10017537  cdq 
10017538  sub eax, edx
1001753a  sar eax, 1
1001753c  push eax
1001753d  mov eax, dword ptr [ecx + 0x2f4]
10017543  mov ecx, dword ptr [eax]
10017545  push ecx
10017546  call 0x10001120
1001754b  mov edi, eax
1001754d  add esp, 8
10017550  test edi, edi
10017552  je 0x100175a8
10017554  mov eax, dword ptr [0x1003d1f0]
10017559  push edi
1001755a  mov edx, dword ptr [eax + 0x304]
10017560  movsx ecx, word ptr [edx]
10017563  mov edx, dword ptr [eax + 0x2b8]
10017569  mov eax, dword ptr [edx + ecx*4 + 0x180]
10017570  call dword ptr [eax + 4]
10017573  mov ecx, dword ptr [0x1003d1f0]
10017579  mov edx, edi
1001757b  add esp, 4
1001757e  mov eax, dword ptr [ecx + 0x2f4]
10017584  mov ecx, dword ptr [eax]
10017586  mov dword ptr [eax], edi
10017588  mov eax, dword ptr [0x1003d1f0]
1001758d  sub edx, ecx
1001758f  add esi, edx
10017591  mov ecx, dword ptr [eax + 0x2f8]
10017597  mov eax, dword ptr [ecx]
10017599  lea eax, [eax + eax*2]
1001759c  cdq 
1001759d  sub eax, edx
1001759f  sar eax, 1
100175a1  mov dword ptr [ecx], eax
100175a3  jmp 0x100174e4
100175a8  push ebx
100175a9  call 0x10001140
100175ae  add esp, 4
100175b1  push -3
100175b3  push 0
100175b5  call 0x10001220
100175ba  add esp, 8
100175bd  pop edi
100175be  pop esi
100175bf  pop ebp
100175c0  pop ebx
100175c1  ret 
100175c2  push ebx
100175c3  call 0x10001140
100175c8  mov ecx, dword ptr [0x1003d1f0]
100175ce  add esp, 4
100175d1  mov eax, dword ptr [ecx + 0x2fc]
100175d7  mov ebx, dword ptr [eax]
100175d9  add ebx, ebp
100175db  mov dword ptr [eax], ebx
100175dd  mov edx, dword ptr [0x1003d1f0]
100175e3  mov eax, dword ptr [edx + 0x2f4]
100175e9  mov eax, dword ptr [eax]
100175eb  mov ecx, dword ptr [eax + 0xf0]
100175f1  test ecx, ecx
100175f3  je 0x1001760a
100175f5  lea edi, [ecx + eax]
100175f8  cmp edi, esi
100175fa  jb 0x1001760a
100175fc  add ecx, ebp
100175fe  mov dword ptr [eax + 0xf0], ecx
10017604  mov edx, dword ptr [0x1003d1f0]
1001760a  mov ecx, dword ptr [eax + 0xec]
10017610  test ecx, ecx
10017612  je 0x10017630
10017614  mov edi, dword ptr [edx + 0x2f4]
1001761a  mov edi, dword ptr [edi]
1001761c  add edi, ecx
1001761e  cmp edi, esi
10017620  jb 0x10017630
10017622  add ebp, ecx
10017624  mov dword ptr [eax + 0xec], ebp
1001762a  mov edx, dword ptr [0x1003d1f0]
10017630  mov eax, dword ptr [edx + 0x304]
10017636  movsx ecx, word ptr [eax]
10017639  mov eax, dword ptr [edx + 0x2b8]
1001763f  mov edx, dword ptr [edx + 0x2f4]
10017645  mov ecx, dword ptr [eax + ecx*4 + 0x180]
1001764c  mov eax, dword ptr [edx]
1001764e  push eax
1001764f  call dword ptr [ecx + 4]
10017652  add esp, 4
10017655  push 0
10017657  push 0
10017659  call 0x10001220
1001765e  add esp, 8
10017661  pop edi
10017662  pop esi
10017663  pop ebp
10017664  pop ebx
10017665  ret 
