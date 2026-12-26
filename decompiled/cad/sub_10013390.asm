10013390  sub esp, 0xc
10013393  push ebx
10013394  push ebp
10013395  push esi
10013396  push edi
10013397  xor edi, edi
10013399  push edi
1001339a  push edi
1001339b  push edi
1001339c  push edi
1001339d  push edi
1001339e  push edi
1001339f  push edi
100133a0  call 0x10013180
100133a5  mov ebp, dword ptr [esp + 0x3c]
100133a9  add esp, 0x1c
100133ac  xor ebx, ebx
100133ae  movsx esi, bx
100133b1  shl esi, 1
100133b3  cmp bp, word ptr [esi + 0x1001bd30]
100133ba  jne 0x1001361a
100133c0  mov ax, word ptr [esi + 0x1001bd60]
100133c7  cmp ax, di
100133ca  je 0x1001361a
100133d0  cmp word ptr [esi + 0x1001bd48], di
100133d7  je 0x1001361a
100133dd  push edi
100133de  push eax
100133df  call 0x10001370
100133e4  add esp, 8
100133e7  mov edi, eax
100133e9  mov ax, word ptr [esi + 0x1001bd48]
100133f0  push 0
100133f2  push eax
100133f3  call 0x10001370
100133f8  add esp, 8
100133fb  test edi, edi
100133fd  je 0x10013411
100133ff  test eax, eax
10013401  je 0x10013411
10013403  push eax
10013404  push edi
10013405  call 0x10013640
1001340a  add esp, 8
1001340d  test eax, eax
1001340f  jne 0x1001341c
10013411  xor edi, edi
10013413  inc ebx
10013414  cmp bx, 0xa
10013418  jl 0x100133ae
1001341a  jmp 0x1001349b
1001341c  movsx edx, bx
1001341f  cmp bx, 9
10013423  lea eax, [edx + edx]
10013426  mov di, word ptr [eax + 0x1001bd60]
1001342d  mov si, word ptr [eax + 0x1001bd48]
10013434  mov bp, word ptr [eax + 0x1001bd30]
1001343b  jge 0x10013476
1001343d  mov ecx, 9
10013442  sub ecx, edx
10013444  add ebx, ecx
10013446  mov dx, word ptr [eax + 0x1001bd62]
1001344d  mov word ptr [eax + 0x1001bd60], dx
10013454  mov dx, word ptr [eax + 0x1001bd4a]
1001345b  mov word ptr [eax + 0x1001bd48], dx
10013462  mov dx, word ptr [eax + 0x1001bd32]
10013469  mov word ptr [eax + 0x1001bd30], dx
10013470  add eax, 2
10013473  dec ecx
10013474  jne 0x10013446
10013476  movsx eax, bx
10013479  shl eax, 1
1001347b  mov word ptr [eax + 0x1001bd60], di
10013482  mov word ptr [eax + 0x1001bd48], si
10013489  mov word ptr [eax + 0x1001bd30], bp
10013490  movsx eax, si
10013493  pop edi
10013494  pop esi
10013495  pop ebp
10013496  pop ebx
10013497  add esp, 0xc
1001349a  ret 
1001349b  push edi
1001349c  push ebp
1001349d  mov word ptr [0x1001bd44], bp
100134a4  mov word ptr [0x1003b978], di
100134ab  mov word ptr [0x1003b97c], di
100134b2  call 0x10001370
100134b7  add esp, 8
100134ba  mov ebx, eax
100134bc  push edi
100134bd  push edi
100134be  call 0x10001370
100134c3  add esp, 8
100134c6  cmp ebx, edi
100134c8  mov esi, eax
100134ca  je 0x10013610
100134d0  mov eax, dword ptr [esi + 8]
100134d3  cmp eax, edi
100134d5  je 0x100134db
100134d7  add esi, eax
100134d9  jmp 0x100134e8
100134db  mov eax, dword ptr [esi + 0xc]
100134de  cmp eax, edi
100134e0  je 0x100134e6
100134e2  add esi, eax
100134e4  jmp 0x100134e8
100134e6  xor esi, esi
100134e8  cmp esi, edi
100134ea  je 0x10013537
100134ec  cmp ebx, esi
100134ee  je 0x100134fe
100134f0  push esi
100134f1  push ebx
100134f2  call 0x10013640
100134f7  add esp, 8
100134fa  test eax, eax
100134fc  jne 0x10013523
100134fe  mov eax, dword ptr [esi + 0xc]
10013501  cmp eax, edi
10013503  je 0x10013509
10013505  add esi, eax
10013507  jmp 0x1001351d
10013509  mov esi, dword ptr [esi + 0x10]
1001350c  cmp esi, edi
1001350e  je 0x1001351b
10013510  mov eax, dword ptr [esi + 0xc]
10013513  cmp eax, edi
10013515  je 0x1001351b
10013517  add esi, eax
10013519  jmp 0x1001351d
1001351b  xor esi, esi
1001351d  cmp esi, edi
1001351f  jne 0x100134ec
10013521  jmp 0x10013537
10013523  call 0x10013330
10013528  movsx eax, word ptr [0x1003b978]
1001352f  pop edi
10013530  pop esi
10013531  pop ebp
10013532  pop ebx
10013533  add esp, 0xc
10013536  ret 
10013537  mov ecx, dword ptr [ebx + 8]
1001353a  lea eax, [ebx + 8]
1001353d  cmp ecx, edi
1001353f  mov esi, ebx
10013541  je 0x1001355a
10013543  mov ecx, dword ptr [esi + 0x3a]
10013546  and ecx, 7
10013549  cmp cl, 2
1001354c  je 0x1001355a
1001354e  add esi, dword ptr [eax]
10013550  mov ecx, dword ptr [esi + 8]
10013553  lea eax, [esi + 8]
10013556  cmp ecx, edi
10013558  jne 0x10013543
1001355a  mov edx, dword ptr [esi + 0x3a]
1001355d  and edx, 7
10013560  cmp dl, 2
10013563  jne 0x100135aa
10013565  cmp dword ptr [esi + 0x1e], edi
10013568  jne 0x100135aa
1001356a  lea eax, [esp + 0x20]
1001356e  lea ecx, [esp + 0x20]
10013572  push eax
10013573  mov ax, word ptr [esi + 6]
10013577  lea edx, [esp + 0x24]
1001357b  push ecx
1001357c  push edx
1001357d  push edi
1001357e  lea ecx, [esp + 0x24]
10013582  push eax
10013583  lea edx, [esp + 0x24]
10013587  push ecx
10013588  lea eax, [esp + 0x30]
1001358c  push edx
1001358d  push eax
1001358e  mov dword ptr [esp + 0x38], edi
10013592  mov dword ptr [esp + 0x30], edi
10013596  mov dword ptr [esp + 0x34], edi
1001359a  call 0x10001260
1001359f  mov eax, dword ptr [esp + 0x30]
100135a3  add esp, 0x20
100135a6  cmp eax, edi
100135a8  jne 0x10013605
100135aa  cmp esi, ebx
100135ac  je 0x100135e8
100135ae  mov eax, dword ptr [esi + 8]
100135b1  cmp eax, edi
100135b3  je 0x100135c4
100135b5  mov ecx, dword ptr [esi + 0x3a]
100135b8  and ecx, 7
100135bb  cmp cl, 2
100135be  je 0x100135c4
100135c0  add esi, eax
100135c2  jmp 0x1001355a
100135c4  mov eax, dword ptr [esi + 0xc]
100135c7  cmp eax, edi
100135c9  je 0x100135cf
100135cb  add esi, eax
100135cd  jmp 0x1001355a
100135cf  mov esi, dword ptr [esi + 0x10]
100135d2  cmp esi, ebx
100135d4  je 0x100135e8
100135d6  mov eax, dword ptr [esi + 0xc]
100135d9  cmp eax, edi
100135db  je 0x100135cf
100135dd  cmp esi, ebx
100135df  je 0x100135e8
100135e1  add esi, eax
100135e3  jmp 0x1001355a
100135e8  push edi
100135e9  push edi
100135ea  call 0x10001370
100135ef  add esp, 8
100135f2  push eax
100135f3  push ebx
100135f4  call 0x10013640
100135f9  add esp, 8
100135fc  test eax, eax
100135fe  je 0x10013610
10013600  call 0x10013330
10013605  or eax, 0xffffffff
10013608  pop edi
10013609  pop esi
1001360a  pop ebp
1001360b  pop ebx
1001360c  add esp, 0xc
1001360f  ret 
10013610  pop edi
10013611  pop esi
10013612  pop ebp
10013613  xor eax, eax
10013615  pop ebx
10013616  add esp, 0xc
10013619  ret 
1001361a  or eax, 0xffffffff
1001361d  mov word ptr [esi + 0x1001bd48], ax
10013624  mov word ptr [esi + 0x1001bd60], ax
1001362b  mov word ptr [esi + 0x1001bd30], ax
10013632  jmp 0x10013413
