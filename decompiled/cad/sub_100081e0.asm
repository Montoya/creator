100081e0  mov ecx, dword ptr [0x1001bc80]
100081e6  sub esp, 0xc
100081e9  xor eax, eax
100081eb  push ebx
100081ec  push ebp
100081ed  push esi
100081ee  cmp ecx, eax
100081f0  push edi
100081f1  je 0x100082fc
100081f7  mov edx, dword ptr [0x1001bc78]
100081fd  mov dword ptr [esp + 0x14], eax
10008201  cmp edx, eax
10008203  jle 0x100082fc
10008209  mov ecx, dword ptr [0x1001bc80]
1000820f  mov eax, dword ptr [ecx + eax*4]
10008212  mov ecx, dword ptr [0x1001bc58]
10008218  mov ebp, dword ptr [ecx + eax*4]
1000821b  xor eax, eax
1000821d  cmp ebp, eax
1000821f  mov dword ptr [esp + 0x18], ebp
10008223  je 0x100082d1
10008229  mov ecx, dword ptr [ebp + 0x5c]
1000822c  mov dword ptr [esp + 0x10], eax
10008230  cmp ecx, eax
10008232  jle 0x10008277
10008234  mov edi, dword ptr [ebp + 0x74]
10008237  mov si, word ptr [edi + eax*2]
1000823b  xor ecx, ecx
1000823d  test edx, edx
1000823f  jle 0x10008259
10008241  xor eax, eax
10008243  movsx esi, si
10008246  mov ebx, dword ptr [0x1001bc80]
1000824c  cmp dword ptr [ebx + eax*4], esi
1000824f  je 0x10008259
10008251  inc ecx
10008252  movsx eax, cx
10008255  cmp eax, edx
10008257  jl 0x10008246
10008259  movsx eax, cx
1000825c  cmp eax, edx
1000825e  je 0x100082ef
10008264  mov eax, dword ptr [esp + 0x10]
10008268  mov ecx, dword ptr [ebp + 0x5c]
1000826b  inc eax
1000826c  mov dword ptr [esp + 0x10], eax
10008270  movsx eax, ax
10008273  cmp eax, ecx
10008275  jl 0x10008237
10008277  mov eax, dword ptr [ebp + 0x60]
1000827a  xor ebx, ebx
1000827c  test eax, eax
1000827e  jle 0x100082be
10008280  mov edi, dword ptr [ebp + 0x78]
10008283  xor eax, eax
10008285  mov si, word ptr [edi + eax*2]
10008289  xor ecx, ecx
1000828b  test edx, edx
1000828d  jle 0x100082ac
1000828f  xor eax, eax
10008291  movsx esi, si
10008294  mov ebp, dword ptr [0x1001bc80]
1000829a  cmp dword ptr [ebp + eax*4], esi
1000829e  je 0x100082a8
100082a0  inc ecx
100082a1  movsx eax, cx
100082a4  cmp eax, edx
100082a6  jl 0x10008294
100082a8  mov ebp, dword ptr [esp + 0x18]
100082ac  movsx ecx, cx
100082af  cmp ecx, edx
100082b1  je 0x100082ef
100082b3  mov ecx, dword ptr [ebp + 0x60]
100082b6  inc ebx
100082b7  movsx eax, bx
100082ba  cmp eax, ecx
100082bc  jl 0x10008285
100082be  push ebp
100082bf  call 0x100083c0
100082c4  add esp, 4
100082c7  test eax, eax
100082c9  jne 0x100082ef
100082cb  mov edx, dword ptr [0x1001bc78]
100082d1  mov eax, dword ptr [esp + 0x14]
100082d5  inc eax
100082d6  mov dword ptr [esp + 0x14], eax
100082da  movsx eax, ax
100082dd  cmp eax, edx
100082df  jl 0x10008209
100082e5  xor eax, eax
100082e7  pop edi
100082e8  pop esi
100082e9  pop ebp
100082ea  pop ebx
100082eb  add esp, 0xc
100082ee  ret 
100082ef  mov eax, 1
100082f4  pop edi
100082f5  pop esi
100082f6  pop ebp
100082f7  pop ebx
100082f8  add esp, 0xc
100082fb  ret 
100082fc  pop edi
100082fd  pop esi
100082fe  pop ebp
100082ff  xor eax, eax
10008301  pop ebx
10008302  add esp, 0xc
10008305  ret 
