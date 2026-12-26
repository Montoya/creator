1000b450  push ecx
1000b451  push ebx
1000b452  push ebp
1000b453  mov ebp, dword ptr [esp + 0x10]
1000b457  push esi
1000b458  push edi
1000b459  xor edi, edi
1000b45b  push edi
1000b45c  push ebp
1000b45d  call 0x10001370
1000b462  mov ebx, eax
1000b464  add esp, 8
1000b467  cmp ebx, edi
1000b469  mov esi, ebx
1000b46b  je 0x1000b470
1000b46d  mov ebx, dword ptr [ebx + 0x10]
1000b470  cmp esi, edi
1000b472  je 0x1000b56e
1000b478  mov eax, dword ptr [esi + 0x3a]
1000b47b  and eax, 0x100
1000b480  cmp eax, 0x100
1000b485  jne 0x1000b56e
1000b48b  lea ecx, [esp + 0x18]
1000b48f  lea edx, [esp + 0x10]
1000b493  push ecx
1000b494  push edx
1000b495  push esi
1000b496  mov dword ptr [esp + 0x24], edi
1000b49a  mov dword ptr [esp + 0x1c], edi
1000b49e  call 0x1000a500
1000b4a3  mov eax, dword ptr [esp + 0x1c]
1000b4a7  add esp, 0xc
1000b4aa  cmp ax, di
1000b4ad  je 0x1000b512
1000b4af  cmp word ptr [esp + 0x18], di
1000b4b4  je 0x1000b512
1000b4b6  push edi
1000b4b7  push eax
1000b4b8  call 0x10001370
1000b4bd  mov eax, dword ptr [eax + 0x10]
1000b4c0  add esp, 8
1000b4c3  mov cx, word ptr [eax + 6]
1000b4c7  push 3
1000b4c9  push ecx
1000b4ca  call 0x10001370
1000b4cf  add esp, 8
1000b4d2  cmp eax, edi
1000b4d4  je 0x1000b4e2
1000b4d6  mov word ptr [eax + 4], di
1000b4da  mov word ptr [eax + 6], di
1000b4de  mov word ptr [eax + 8], di
1000b4e2  mov edx, dword ptr [esp + 0x18]
1000b4e6  push edi
1000b4e7  push edx
1000b4e8  call 0x10001370
1000b4ed  mov eax, dword ptr [eax + 0x10]
1000b4f0  add esp, 8
1000b4f3  mov cx, word ptr [eax + 6]
1000b4f7  push 3
1000b4f9  push ecx
1000b4fa  call 0x10001370
1000b4ff  add esp, 8
1000b502  cmp eax, edi
1000b504  je 0x1000b512
1000b506  mov word ptr [eax + 4], di
1000b50a  mov word ptr [eax + 6], di
1000b50e  mov word ptr [eax + 8], di
1000b512  push 3
1000b514  push ebp
1000b515  call 0x10001370
1000b51a  add esp, 8
1000b51d  cmp eax, edi
1000b51f  je 0x1000b52d
1000b521  mov word ptr [eax + 4], di
1000b525  mov word ptr [eax + 6], di
1000b529  mov word ptr [eax + 8], di
1000b52d  mov eax, dword ptr [ebx + 0x3a]
1000b530  test ah, 8
1000b533  je 0x1000b554
1000b535  mov dx, word ptr [ebx + 6]
1000b539  push 3
1000b53b  push edx
1000b53c  call 0x10001370
1000b541  add esp, 8
1000b544  cmp eax, edi
1000b546  je 0x1000b554
1000b548  mov word ptr [eax + 4], di
1000b54c  mov word ptr [eax + 6], di
1000b550  mov word ptr [eax + 8], di
1000b554  cmp word ptr [esi + 6], di
1000b558  je 0x1000b56e
1000b55a  push 1
1000b55c  push esi
1000b55d  call 0x10018170
1000b562  mov esi, dword ptr [esi + 0x10]
1000b565  add esp, 8
1000b568  cmp word ptr [esi + 6], di
1000b56c  jne 0x1000b55a
1000b56e  pop edi
1000b56f  pop esi
1000b570  pop ebp
1000b571  pop ebx
1000b572  pop ecx
1000b573  ret 
