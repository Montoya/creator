10011420  push ebx
10011421  push esi
10011422  push edi
10011423  mov edi, dword ptr [esp + 0x10]
10011427  cmp di, word ptr [0x1001bce4]
1001142e  je 0x100115c9
10011434  cmp di, -1
10011438  mov word ptr [0x1003ba34], di
1001143f  mov word ptr [0x1001bce4], di
10011446  mov dword ptr [0x1001bcdc], 0
10011450  mov dword ptr [0x1003b998], 0
1001145a  jne 0x10011529
10011460  mov eax, dword ptr [0x1001bc78]
10011465  xor ebx, ebx
10011467  test eax, eax
10011469  jle 0x100115bf
1001146f  xor eax, eax
10011471  mov ecx, dword ptr [0x1001bc80]
10011477  push 0
10011479  mov di, word ptr [ecx + eax*4]
1001147d  push edi
1001147e  call 0x10001370
10011483  mov esi, eax
10011485  add esp, 8
10011488  test esi, esi
1001148a  je 0x10011509
1001148c  test bx, bx
1001148f  jne 0x100114f7
10011491  fild dword ptr [esi + 0x26]
10011494  fstp dword ptr [0x1003c9b0]
1001149a  fild dword ptr [esi + 0x2a]
1001149d  mov edx, dword ptr [0x1003c9b0]
100114a3  fstp dword ptr [0x1003c9b4]
100114a9  fild dword ptr [esi + 0x2e]
100114ac  mov eax, dword ptr [0x1003c9b4]
100114b1  mov dword ptr [0x1003ba40], edx
100114b7  mov dword ptr [0x1003ba44], eax
100114bc  fstp dword ptr [0x1003c9b8]
100114c2  mov ecx, dword ptr [0x1003c9b8]
100114c8  mov dword ptr [0x1003ba48], ecx
100114ce  fild dword ptr [esi + 0x1a]
100114d1  fstp dword ptr [0x1003c9c0]
100114d7  fild dword ptr [esi + 0x1e]
100114da  fstp dword ptr [0x1003c9c4]
100114e0  fild dword ptr [esi + 0x22]
100114e3  mov word ptr [0x1003ba34], di
100114ea  mov word ptr [0x1001bce4], di
100114f1  fstp dword ptr [0x1003c9c8]
100114f7  push esi
100114f8  call 0x10010fe0
100114fd  add esp, 4
10011500  push esi
10011501  call 0x10016010
10011506  add esp, 4
10011509  mov ecx, dword ptr [0x1001bc78]
1001150f  inc ebx
10011510  movsx eax, bx
10011513  cmp eax, ecx
10011515  jl 0x10011471
1001151b  push 0
1001151d  call 0x10016600
10011522  add esp, 4
10011525  pop edi
10011526  pop esi
10011527  pop ebx
10011528  ret 
10011529  test di, di
1001152c  jle 0x100115c9
10011532  push 0
10011534  push edi
10011535  call 0x10001370
1001153a  mov esi, eax
1001153c  add esp, 8
1001153f  test esi, esi
10011541  je 0x100115c9
10011547  fild dword ptr [esi + 0x26]
1001154a  push esi
1001154b  fstp dword ptr [0x1003c9b0]
10011551  fild dword ptr [esi + 0x2a]
10011554  mov edx, dword ptr [0x1003c9b0]
1001155a  fstp dword ptr [0x1003c9b4]
10011560  fild dword ptr [esi + 0x2e]
10011563  mov eax, dword ptr [0x1003c9b4]
10011568  mov dword ptr [0x1003ba40], edx
1001156e  mov dword ptr [0x1003ba44], eax
10011573  fstp dword ptr [0x1003c9b8]
10011579  mov ecx, dword ptr [0x1003c9b8]
1001157f  mov dword ptr [0x1003ba48], ecx
10011585  fild dword ptr [esi + 0x1a]
10011588  fstp dword ptr [0x1003c9c0]
1001158e  fild dword ptr [esi + 0x1e]
10011591  fstp dword ptr [0x1003c9c4]
10011597  fild dword ptr [esi + 0x22]
1001159a  mov word ptr [0x1003ba34], di
100115a1  mov word ptr [0x1001bce4], di
100115a8  fstp dword ptr [0x1003c9c8]
100115ae  call 0x10010fe0
100115b3  add esp, 4
100115b6  push esi
100115b7  call 0x10016010
100115bc  add esp, 4
100115bf  push 0
100115c1  call 0x10016600
100115c6  add esp, 4
100115c9  pop edi
100115ca  pop esi
100115cb  pop ebx
100115cc  ret 
