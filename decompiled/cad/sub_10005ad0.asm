10005ad0  mov ecx, dword ptr [0x1003d1f0]
10005ad6  mov eax, dword ptr [esp + 4]
10005ada  push esi
10005adb  xor esi, esi
10005add  mov edx, dword ptr [ecx + 0x1cc]
10005ae3  mov si, word ptr [eax + 0x36]
10005ae7  push edi
10005ae8  mov eax, dword ptr [edx]
10005aea  or edx, 0xffffffff
10005aed  add eax, 0x100
10005af2  mov cx, word ptr [eax]
10005af5  cmp cx, 0xffff
10005afa  je 0x10005b36
10005afc  mov edi, dword ptr [esp + 0x10]
10005b00  cmp cx, 0xffff
10005b05  je 0x10005b27
10005b07  cmp edx, esi
10005b09  jne 0x10005b15
10005b0b  and ecx, 0xffff
10005b11  cmp ecx, edi
10005b13  je 0x10005b38
10005b15  xor ecx, ecx
10005b17  mov cx, word ptr [eax + 2]
10005b1b  add eax, ecx
10005b1d  mov cx, word ptr [eax]
10005b20  cmp cx, 0xffff
10005b25  jne 0x10005b07
10005b27  mov cx, word ptr [eax + 2]
10005b2b  add eax, 2
10005b2e  inc edx
10005b2f  cmp cx, 0xffff
10005b34  jne 0x10005b07
10005b36  xor eax, eax
10005b38  pop edi
10005b39  pop esi
10005b3a  ret 
