10005b80  push ebx
10005b81  push ebp
10005b82  push esi
10005b83  mov esi, dword ptr [esp + 0x10]
10005b87  push edi
10005b88  push 1
10005b8a  mov ax, word ptr [esi + 6]
10005b8e  push eax
10005b8f  call 0x10001370
10005b94  add esp, 8
10005b97  test eax, eax
10005b99  je 0x10005d4c
10005b9f  mov ecx, dword ptr [0x1003d1f0]
10005ba5  xor ebx, ebx
10005ba7  mov bx, word ptr [esi + 0x36]
10005bab  or edi, 0xffffffff
10005bae  mov edx, dword ptr [ecx + 0x1cc]
10005bb4  mov edx, dword ptr [edx]
10005bb6  add edx, 0x100
10005bbc  mov cx, word ptr [edx]
10005bbf  cmp cx, 0xffff
10005bc4  je 0x10005d4c
10005bca  mov esi, dword ptr [esp + 0x1c]
10005bce  cmp cx, 0xffff
10005bd3  je 0x10005c03
10005bd5  cmp edi, ebx
10005bd7  jne 0x10005bf1
10005bd9  and ecx, 0xffff
10005bdf  cmp ecx, esi
10005be1  jne 0x10005bf1
10005be3  cmp esi, 8
10005be6  je 0x10005c1f
10005be8  cmp esi, 3
10005beb  je 0x10005d02
10005bf1  xor ecx, ecx
10005bf3  mov cx, word ptr [edx + 2]
10005bf7  add edx, ecx
10005bf9  mov cx, word ptr [edx]
10005bfc  cmp cx, 0xffff
10005c01  jne 0x10005bd5
10005c03  cmp edi, ebx
10005c05  je 0x10005d4c
10005c0b  mov cx, word ptr [edx + 2]
10005c0f  add edx, 2
10005c12  inc edi
10005c13  cmp cx, 0xffff
10005c18  jne 0x10005bd5
10005c1a  pop edi
10005c1b  pop esi
10005c1c  pop ebp
10005c1d  pop ebx
10005c1e  ret 
10005c1f  mov ebp, dword ptr [esp + 0x18]
10005c23  xor esi, esi
10005c25  mov si, word ptr [edx + 6]
10005c29  mov ecx, dword ptr [ebp + 0xc]
10005c2c  cmp esi, ecx
10005c2e  jle 0x10005d4c
10005c34  xor ebx, ebx
10005c36  mov bx, word ptr [edx + 4]
10005c3a  mov esi, ebx
10005c3c  imul esi, ecx
10005c3f  xor ecx, ecx
10005c41  mov cx, word ptr [eax + 2]
10005c45  lea esi, [esi + edx + 8]
10005c49  add ecx, -4
10005c4c  cmp ebx, ecx
10005c4e  jle 0x10005c52
10005c50  mov ebx, ecx
10005c52  mov ecx, dword ptr [esp + 0x20]
10005c56  cmp ecx, 2
10005c59  jne 0x10005c9c
10005c5b  mov ecx, ebx
10005c5d  add eax, 4
10005c60  mov edx, ecx
10005c62  mov edi, eax
10005c64  shr ecx, 2
10005c67  rep movsd dword ptr es:[edi], dword ptr [esi]
10005c69  mov ecx, edx
10005c6b  and ecx, 3
10005c6e  rep movsb byte ptr es:[edi], byte ptr [esi]
10005c70  test ebx, ebx
10005c72  mov ecx, eax
10005c74  jle 0x10005d4c
10005c7a  mov esi, ebx
10005c7c  mov al, byte ptr [ecx]
10005c7e  mov bl, byte ptr [ebp + 7]
10005c81  mov dl, al
10005c83  and dl, 0xf8
10005c86  cmp dl, bl
10005c88  jne 0x10005c93
10005c8a  mov dl, byte ptr [ebp + 6]
10005c8d  and al, 7
10005c8f  add dl, al
10005c91  mov byte ptr [ecx], dl
10005c93  inc ecx
10005c94  dec esi
10005c95  jne 0x10005c7c
10005c97  pop edi
10005c98  pop esi
10005c99  pop ebp
10005c9a  pop ebx
10005c9b  ret 
10005c9c  cmp ecx, 3
10005c9f  jne 0x10005cd3
10005ca1  mov ecx, ebx
10005ca3  add eax, 4
10005ca6  mov edx, ecx
10005ca8  mov edi, eax
10005caa  shr ecx, 2
10005cad  rep movsd dword ptr es:[edi], dword ptr [esi]
10005caf  mov ecx, edx
10005cb1  and ecx, 3
10005cb4  test ebx, ebx
10005cb6  rep movsb byte ptr es:[edi], byte ptr [esi]
10005cb8  jle 0x10005d4c
10005cbe  mov cl, byte ptr [eax]
10005cc0  mov dl, byte ptr [ebp + 6]
10005cc3  and cl, 7
10005cc6  add cl, dl
10005cc8  mov byte ptr [eax], cl
10005cca  inc eax
10005ccb  dec ebx
10005ccc  jne 0x10005cbe
10005cce  pop edi
10005ccf  pop esi
10005cd0  pop ebp
10005cd1  pop ebx
10005cd2  ret 
10005cd3  xor edi, edi
10005cd5  test ebx, ebx
10005cd7  jle 0x10005d4c
10005cd9  mov cl, byte ptr [ebp + 7]
10005cdc  mov dl, byte ptr [esi]
10005cde  and dl, 0xf8
10005ce1  cmp dl, cl
10005ce3  je 0x10005cec
10005ce5  inc esi
10005ce6  dec ebx
10005ce7  inc edi
10005ce8  test ebx, ebx
10005cea  jg 0x10005cdc
10005cec  test ebx, ebx
10005cee  jle 0x10005d4c
10005cf0  mov al, byte ptr [edi + eax + 4]
10005cf4  and al, 0xf8
10005cf6  cmp al, 0x10
10005cf8  jb 0x10005d4c
10005cfa  mov byte ptr [ebp + 6], al
10005cfd  pop edi
10005cfe  pop esi
10005cff  pop ebp
10005d00  pop ebx
10005d01  ret 
10005d02  xor ebx, ebx
10005d04  xor ecx, ecx
10005d06  mov bx, word ptr [edx + 2]
10005d0a  mov cx, word ptr [eax + 2]
10005d0e  sub ebx, 4
10005d11  add ecx, -4
10005d14  add edx, 4
10005d17  cmp ebx, ecx
10005d19  jle 0x10005d1d
10005d1b  mov ebx, ecx
10005d1d  mov ecx, ebx
10005d1f  mov esi, edx
10005d21  add eax, 4
10005d24  mov edx, ecx
10005d26  mov edi, eax
10005d28  shr ecx, 2
10005d2b  rep movsd dword ptr es:[edi], dword ptr [esi]
10005d2d  mov ecx, edx
10005d2f  and ecx, 3
10005d32  test ebx, ebx
10005d34  rep movsb byte ptr es:[edi], byte ptr [esi]
10005d36  jle 0x10005d4c
10005d38  mov esi, dword ptr [esp + 0x18]
10005d3c  mov cl, byte ptr [eax]
10005d3e  mov dl, byte ptr [esi + 6]
10005d41  and cl, 7
10005d44  add cl, dl
10005d46  mov byte ptr [eax], cl
10005d48  inc eax
10005d49  dec ebx
10005d4a  jne 0x10005d3c
10005d4c  pop edi
10005d4d  pop esi
10005d4e  pop ebp
10005d4f  pop ebx
10005d50  ret 
