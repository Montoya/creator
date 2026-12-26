1000a500  push ebx
1000a501  push esi
1000a502  mov esi, dword ptr [esp + 0xc]
1000a506  push edi
1000a507  mov eax, dword ptr [esi + 0x3a]
1000a50a  mov ecx, eax
1000a50c  and ecx, 7
1000a50f  cmp cl, 2
1000a512  jne 0x1000a53a
1000a514  test cl, ah
1000a516  je 0x1000a523
1000a518  mov eax, dword ptr [esp + 0x14]
1000a51c  mov dx, word ptr [esi + 6]
1000a520  mov word ptr [eax], dx
1000a523  mov eax, dword ptr [esi + 0x3a]
1000a526  test ah, 4
1000a529  je 0x1000a536
1000a52b  mov edx, dword ptr [esp + 0x18]
1000a52f  mov cx, word ptr [esi + 6]
1000a533  mov word ptr [edx], cx
1000a536  pop edi
1000a537  pop esi
1000a538  pop ebx
1000a539  ret 
1000a53a  mov eax, dword ptr [esi + 8]
1000a53d  test eax, eax
1000a53f  je 0x1000a536
1000a541  mov edi, dword ptr [esp + 0x18]
1000a545  mov ebx, dword ptr [esp + 0x14]
1000a549  add esi, eax
1000a54b  push edi
1000a54c  push ebx
1000a54d  push esi
1000a54e  call 0x1000a500
1000a553  add esp, 0xc
1000a556  mov eax, dword ptr [esi + 0xc]
1000a559  test eax, eax
1000a55b  je 0x1000a536
1000a55d  add esi, eax
1000a55f  jmp 0x1000a54b
