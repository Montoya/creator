10016d50  mov edx, dword ptr [0x1003b9b0]
10016d56  push esi
10016d57  mov esi, dword ptr [esp + 8]
10016d5b  push edi
10016d5c  mov eax, dword ptr [esi + 0x3a]
10016d5f  test al, 8
10016d61  je 0x10016dbd
10016d63  mov ecx, eax
10016d65  and ecx, 7
10016d68  cmp cl, 6
10016d6b  jne 0x10016da0
10016d6d  mov ecx, dword ptr [esi + 8]
10016d70  test ecx, ecx
10016d72  je 0x10016da0
10016d74  test al, 0x20
10016d76  jne 0x10016da0
10016d78  add ecx, esi
10016d7a  cmp edx, 0x14
10016d7d  jge 0x10016d95
10016d7f  mov di, word ptr [ecx + 6]
10016d83  lea eax, [edx + edx*8]
10016d86  inc edx
10016d87  mov word ptr [eax*4 + 0x1003ba60], di
10016d8f  mov dword ptr [0x1003b9b0], edx
10016d95  mov eax, dword ptr [ecx + 0xc]
10016d98  add ecx, eax
10016d9a  test eax, eax
10016d9c  jne 0x10016d7a
10016d9e  jmp 0x10016dd5
10016da0  cmp edx, 0x14
10016da3  jge 0x10016dd5
10016da5  mov ax, word ptr [esi + 6]
10016da9  lea ecx, [edx + edx*8]
10016dac  inc edx
10016dad  mov word ptr [ecx*4 + 0x1003ba60], ax
10016db5  mov dword ptr [0x1003b9b0], edx
10016dbb  jmp 0x10016dd5
10016dbd  mov eax, dword ptr [esi + 8]
10016dc0  test eax, eax
10016dc2  je 0x10016dd5
10016dc4  add eax, esi
10016dc6  push eax
10016dc7  call 0x10016d50
10016dcc  mov edx, dword ptr [0x1003b9b0]
10016dd2  add esp, 4
10016dd5  mov eax, dword ptr [esi + 0xc]
10016dd8  add esi, eax
10016dda  test eax, eax
10016ddc  jne 0x10016d5c
10016de2  pop edi
10016de3  pop esi
10016de4  ret 
