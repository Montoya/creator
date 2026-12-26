10009170  sub esp, 0xc
10009173  push ebx
10009174  push esi
10009175  mov esi, dword ptr [esp + 0x18]
10009179  push edi
1000917a  test esi, esi
1000917c  je 0x10009284
10009182  mov ax, word ptr [esi]
10009185  push 0
10009187  push eax
10009188  call 0x10001370
1000918d  mov edi, eax
1000918f  add esp, 8
10009192  test edi, edi
10009194  je 0x10009284
1000919a  lea ecx, [esp + 0x1c]
1000919e  lea edx, [esp + 0x1c]
100091a2  push ecx
100091a3  mov cx, word ptr [esi]
100091a6  lea eax, [esp + 0x20]
100091aa  push edx
100091ab  push eax
100091ac  push 0
100091ae  lea edx, [esp + 0x24]
100091b2  push ecx
100091b3  lea eax, [esp + 0x24]
100091b7  push edx
100091b8  lea ecx, [esp + 0x24]
100091bc  push eax
100091bd  push ecx
100091be  mov dword ptr [esp + 0x34], 0
100091c6  mov dword ptr [esp + 0x30], 0
100091ce  mov dword ptr [esp + 0x2c], 0
100091d6  call 0x10001260
100091db  mov eax, dword ptr [esp + 0x2c]
100091df  mov ecx, dword ptr [esp + 0x30]
100091e3  mov ebx, dword ptr [esp + 0x34]
100091e7  mov dword ptr [esi + 0x1c], eax
100091ea  mov dword ptr [esi + 0x20], ecx
100091ed  mov dword ptr [esi + 0x24], ebx
100091f0  mov edx, dword ptr [edi + 0x1a]
100091f3  add esp, 0x20
100091f6  mov dword ptr [esi + 0x28], edx
100091f9  mov edx, dword ptr [edi + 0x1e]
100091fc  mov dword ptr [esi + 0x2c], edx
100091ff  mov edx, dword ptr [edi + 0x22]
10009202  mov dword ptr [esi + 0x30], edx
10009205  cdq 
10009206  idiv dword ptr [0x1001b6d0]
1000920c  mov dword ptr [esi + 0x40], eax
1000920f  mov eax, ecx
10009211  cdq 
10009212  idiv dword ptr [0x1001b6d4]
10009218  mov dword ptr [esi + 0x44], eax
1000921b  mov eax, ebx
1000921d  cdq 
1000921e  idiv dword ptr [0x1001b6d0]
10009224  mov dword ptr [esi + 0x48], eax
10009227  mov eax, dword ptr [edi + 0x1a]
1000922a  cdq 
1000922b  idiv dword ptr [0x1001b6d0]
10009231  mov dword ptr [esi + 0x34], eax
10009234  mov eax, dword ptr [edi + 0x1e]
10009237  cdq 
10009238  idiv dword ptr [0x1001b6d4]
1000923e  mov dword ptr [esi + 0x38], eax
10009241  mov eax, dword ptr [edi + 0x22]
10009244  cdq 
10009245  idiv dword ptr [0x1001b6d0]
1000924b  mov dword ptr [esi + 0x3c], eax
1000924e  mov ax, word ptr [esi + 2]
10009252  test ax, ax
10009255  je 0x10009284
10009257  push 0
10009259  push eax
1000925a  call 0x10001370
1000925f  mov eax, dword ptr [eax + 0x3a]
10009262  add esp, 8
10009265  and eax, 7
10009268  cmp al, 6
1000926a  jne 0x10009284
1000926c  mov edx, dword ptr [0x1001bc58]
10009272  xor ecx, ecx
10009274  mov cx, word ptr [esi + 2]
10009278  mov eax, dword ptr [edx + ecx*4]
1000927b  push eax
1000927c  call 0x10009170
10009281  add esp, 4
10009284  pop edi
10009285  pop esi
10009286  pop ebx
10009287  add esp, 0xc
1000928a  ret 
