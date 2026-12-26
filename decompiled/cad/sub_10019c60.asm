10019c60  mov eax, dword ptr [esp + 4]
10019c64  push ebx
10019c65  test ax, ax
10019c68  push edi
10019c69  je 0x10019ce3
10019c6b  push 0
10019c6d  push eax
10019c6e  call 0x10001370
10019c73  mov edi, eax
10019c75  add esp, 8
10019c78  test edi, edi
10019c7a  je 0x10019ce3
10019c7c  mov ax, word ptr [0x1001bc9c]
10019c82  push 0
10019c84  push eax
10019c85  call 0x10001370
10019c8a  mov ebx, eax
10019c8c  add esp, 8
10019c8f  test ebx, ebx
10019c91  je 0x10019ce3
10019c93  mov eax, dword ptr [edi + 8]
10019c96  push esi
10019c97  test eax, eax
10019c99  mov esi, edi
10019c9b  je 0x10019ca6
10019c9d  add esi, eax
10019c9f  mov eax, dword ptr [esi + 8]
10019ca2  test eax, eax
10019ca4  jne 0x10019c9d
10019ca6  cmp esi, edi
10019ca8  je 0x10019cd8
10019caa  mov eax, dword ptr [esi + 0xc]
10019cad  mov ecx, esi
10019caf  test eax, eax
10019cb1  je 0x10019cc7
10019cb3  add esi, eax
10019cb5  mov eax, dword ptr [esi + 8]
10019cb8  test eax, eax
10019cba  je 0x10019cca
10019cbc  add esi, eax
10019cbe  mov eax, dword ptr [esi + 8]
10019cc1  test eax, eax
10019cc3  jne 0x10019cbc
10019cc5  jmp 0x10019cca
10019cc7  mov esi, dword ptr [esi + 0x10]
10019cca  push ebx
10019ccb  push ecx
10019ccc  call 0x10018080
10019cd1  add esp, 8
10019cd4  cmp esi, edi
10019cd6  jne 0x10019caa
10019cd8  push ebx
10019cd9  push edi
10019cda  call 0x10018080
10019cdf  add esp, 8
10019ce2  pop esi
10019ce3  pop edi
10019ce4  pop ebx
10019ce5  ret 
