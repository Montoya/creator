1000b580  sub esp, 0x3c
1000b583  push ebx
1000b584  push ebp
1000b585  push esi
1000b586  mov esi, dword ptr [esp + 0x4c]
1000b58a  push edi
1000b58b  push 3
1000b58d  mov eax, dword ptr [esi + 0x2a]
1000b590  mov ecx, dword ptr [esi + 0x1e]
1000b593  mov ebx, dword ptr [esi + 0x2e]
1000b596  mov ebp, dword ptr [esi + 0x26]
1000b599  mov edx, dword ptr [esi + 0x1a]
1000b59c  mov dword ptr [esp + 0x1c], eax
1000b5a0  add eax, ecx
1000b5a2  mov dword ptr [esp + 0x20], ebx
1000b5a6  mov dword ptr [esp + 0x24], eax
1000b5aa  mov eax, dword ptr [esi + 0x22]
1000b5ad  add ebx, eax
1000b5af  mov ax, word ptr [esi + 6]
1000b5b3  mov dword ptr [esp + 0x18], ebp
1000b5b7  add ebp, edx
1000b5b9  push eax
1000b5ba  mov dword ptr [esp + 0x18], ebp
1000b5be  mov dword ptr [esp + 0x30], ebx
1000b5c2  call 0x10001370
1000b5c7  mov edi, eax
1000b5c9  add esp, 8
1000b5cc  test edi, edi
1000b5ce  je 0x1000b741
1000b5d4  mov ax, word ptr [edi + 4]
1000b5d8  test ax, ax
1000b5db  jne 0x1000b5ed
1000b5dd  cmp word ptr [edi + 8], ax
1000b5e1  jne 0x1000b5ed
1000b5e3  cmp word ptr [edi + 6], ax
1000b5e7  je 0x1000b741
1000b5ed  mov dx, word ptr [edi + 8]
1000b5f1  lea ecx, [esp + 0x38]
1000b5f5  push ecx
1000b5f6  mov cx, word ptr [edi + 6]
1000b5fa  push edx
1000b5fb  push ecx
1000b5fc  push eax
1000b5fd  call 0x10001180
1000b602  mov ebp, dword ptr [edi + 0x12]
1000b605  mov edx, dword ptr [edi + 0x16]
1000b608  add esp, 0x10
1000b60b  xor ebx, ebx
1000b60d  mov dword ptr [esp + 0x24], ebx
1000b611  jmp 0x1000b617
1000b613  mov ebx, dword ptr [esp + 0x24]
1000b617  xor eax, eax
1000b619  xor ecx, ecx
1000b61b  xor esi, esi
1000b61d  test bl, 1
1000b620  je 0x1000b629
1000b622  mov eax, dword ptr [esp + 0x50]
1000b626  mov eax, dword ptr [eax + 0x1a]
1000b629  test bl, 2
1000b62c  je 0x1000b635
1000b62e  mov ecx, dword ptr [esp + 0x50]
1000b632  mov ecx, dword ptr [ecx + 0x1e]
1000b635  test bl, 4
1000b638  je 0x1000b641
1000b63a  mov esi, dword ptr [esp + 0x50]
1000b63e  mov esi, dword ptr [esi + 0x22]
1000b641  sub eax, ebp
1000b643  mov ebp, dword ptr [edi + 0x1a]
1000b646  sub ecx, edx
1000b648  mov dword ptr [esp + 0x2c], eax
1000b64c  lea edx, [esp + 0x38]
1000b650  push -1
1000b652  lea eax, [esp + 0x30]
1000b656  sub esi, ebp
1000b658  push edx
1000b659  push eax
1000b65a  mov dword ptr [esp + 0x3c], ecx
1000b65e  mov dword ptr [esp + 0x40], esi
1000b662  call 0x100011e0
1000b667  mov ebp, dword ptr [edi + 0x12]
1000b66a  mov eax, dword ptr [esp + 0x38]
1000b66e  mov edx, dword ptr [edi + 0x16]
1000b671  mov ecx, dword ptr [esp + 0x3c]
1000b675  mov ebx, dword ptr [edi + 0x1a]
1000b678  mov esi, dword ptr [esp + 0x40]
1000b67c  add esp, 0xc
1000b67f  add eax, ebp
1000b681  add ecx, edx
1000b683  add esi, ebx
1000b685  cmp word ptr [esp + 0x24], 0
1000b68b  jne 0x1000b6a9
1000b68d  mov ebx, esi
1000b68f  mov dword ptr [esp + 0x10], eax
1000b693  mov dword ptr [esp + 0x14], eax
1000b697  mov dword ptr [esp + 0x20], ecx
1000b69b  mov dword ptr [esp + 0x18], ecx
1000b69f  mov dword ptr [esp + 0x28], ebx
1000b6a3  mov dword ptr [esp + 0x1c], esi
1000b6a7  jmp 0x1000b6e9
1000b6a9  cmp eax, dword ptr [esp + 0x14]
1000b6ad  jge 0x1000b6b3
1000b6af  mov dword ptr [esp + 0x14], eax
1000b6b3  cmp ecx, dword ptr [esp + 0x18]
1000b6b7  jge 0x1000b6bd
1000b6b9  mov dword ptr [esp + 0x18], ecx
1000b6bd  cmp esi, dword ptr [esp + 0x1c]
1000b6c1  jge 0x1000b6c7
1000b6c3  mov dword ptr [esp + 0x1c], esi
1000b6c7  cmp eax, dword ptr [esp + 0x10]
1000b6cb  jle 0x1000b6d1
1000b6cd  mov dword ptr [esp + 0x10], eax
1000b6d1  cmp ecx, dword ptr [esp + 0x20]
1000b6d5  jle 0x1000b6db
1000b6d7  mov dword ptr [esp + 0x20], ecx
1000b6db  mov ebx, dword ptr [esp + 0x28]
1000b6df  cmp esi, ebx
1000b6e1  jle 0x1000b6e9
1000b6e3  mov ebx, esi
1000b6e5  mov dword ptr [esp + 0x28], ebx
1000b6e9  mov eax, dword ptr [esp + 0x24]
1000b6ed  inc eax
1000b6ee  cmp ax, 8
1000b6f2  mov dword ptr [esp + 0x24], eax
1000b6f6  jl 0x1000b613
1000b6fc  mov esi, dword ptr [esp + 0x50]
1000b700  mov ecx, dword ptr [esp + 0x10]
1000b704  mov ebp, dword ptr [esp + 0x20]
1000b708  mov edi, dword ptr [esp + 0x18]
1000b70c  mov eax, dword ptr [esi + 0x26]
1000b70f  mov edx, dword ptr [esi + 0x2e]
1000b712  add ecx, eax
1000b714  add ebx, edx
1000b716  mov dword ptr [esp + 0x10], ecx
1000b71a  mov ecx, dword ptr [esi + 0x2a]
1000b71d  add ebp, ecx
1000b71f  add edi, ecx
1000b721  mov dword ptr [esp + 0x20], ebp
1000b725  mov ebp, dword ptr [esp + 0x14]
1000b729  add ebp, eax
1000b72b  mov eax, dword ptr [esp + 0x1c]
1000b72f  add eax, edx
1000b731  mov dword ptr [esp + 0x14], ebp
1000b735  mov ebp, dword ptr [esp + 0x10]
1000b739  mov dword ptr [esp + 0x18], edi
1000b73d  mov dword ptr [esp + 0x1c], eax
1000b741  mov eax, dword ptr [esp + 0x14]
1000b745  mov esi, dword ptr [esi + 0x10]
1000b748  test eax, eax
1000b74a  jl 0x1000b77b
1000b74c  mov eax, dword ptr [esp + 0x18]
1000b750  test eax, eax
1000b752  jl 0x1000b77b
1000b754  mov eax, dword ptr [esp + 0x1c]
1000b758  test eax, eax
1000b75a  jl 0x1000b77b
1000b75c  cmp ebp, dword ptr [esi + 0x1a]
1000b75f  jg 0x1000b77b
1000b761  mov ecx, dword ptr [esp + 0x20]
1000b765  mov eax, dword ptr [esi + 0x1e]
1000b768  cmp ecx, eax
1000b76a  jg 0x1000b77b
1000b76c  cmp ebx, dword ptr [esi + 0x22]
1000b76f  jg 0x1000b77b
1000b771  xor eax, eax
1000b773  pop edi
1000b774  pop esi
1000b775  pop ebp
1000b776  pop ebx
1000b777  add esp, 0x3c
1000b77a  ret 
1000b77b  pop edi
1000b77c  pop esi
1000b77d  pop ebp
1000b77e  mov eax, 1
1000b783  pop ebx
1000b784  add esp, 0x3c
1000b787  ret 
