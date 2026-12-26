1000d280  sub esp, 0x10
1000d283  push esi
1000d284  push edi
1000d285  mov edi, dword ptr [esp + 0x30]
1000d289  push 0
1000d28b  push edi
1000d28c  call 0x10001370
1000d291  mov esi, eax
1000d293  add esp, 8
1000d296  test esi, esi
1000d298  jne 0x1000d2a4
1000d29a  or ax, 0xffff
1000d29e  pop edi
1000d29f  pop esi
1000d2a0  add esp, 0x10
1000d2a3  ret 
1000d2a4  push ebp
1000d2a5  mov ebp, dword ptr [esp + 0x30]
1000d2a9  push ebx
1000d2aa  mov ebx, dword ptr [esp + 0x3c]
1000d2ae  test di, di
1000d2b1  mov edi, dword ptr [esp + 0x40]
1000d2b5  jne 0x1000d2e5
1000d2b7  mov eax, dword ptr [esp + 0x30]
1000d2bb  mov ecx, dword ptr [esp + 0x2c]
1000d2bf  mov edx, dword ptr [esp + 0x28]
1000d2c3  push 0x1001bcb4
1000d2c8  push ebx
1000d2c9  push ebp
1000d2ca  push eax
1000d2cb  mov eax, dword ptr [esp + 0x34]
1000d2cf  push ecx
1000d2d0  push edx
1000d2d1  push eax
1000d2d2  call 0x1000d1b0
1000d2d7  mov word ptr [0x1001bcb0], ax
1000d2dd  add esp, 0x1c
1000d2e0  mov word ptr [edi], 0
1000d2e5  mov eax, dword ptr [esp + 0x38]
1000d2e9  test ax, ax
1000d2ec  je 0x1000d384
1000d2f2  push 0
1000d2f4  push eax
1000d2f5  call 0x10001370
1000d2fa  mov ecx, dword ptr [eax + 0x3a]
1000d2fd  add esp, 8
1000d300  and ecx, 7
1000d303  cmp cl, 2
1000d306  jne 0x1000d384
1000d308  mov eax, dword ptr [esp + 0x38]
1000d30c  lea edx, [esp + 0x10]
1000d310  push edx
1000d311  lea ecx, [esp + 0x20]
1000d315  push eax
1000d316  lea edx, [esp + 0x20]
1000d31a  push ecx
1000d31b  mov ecx, dword ptr [esp + 0x34]
1000d31f  lea eax, [esp + 0x20]
1000d323  push edx
1000d324  mov edx, dword ptr [esp + 0x34]
1000d328  push eax
1000d329  push ecx
1000d32a  push edx
1000d32b  call 0x1000c8f0
1000d330  mov ecx, eax
1000d332  add esp, 0x1c
1000d335  test cx, cx
1000d338  jle 0x1000d3c7
1000d33e  fld dword ptr [esp + 0x10]
1000d342  fcomp dword ptr [0x1001bcb4]
1000d348  fnstsw ax
1000d34a  test ah, 1
1000d34d  je 0x1000d3c7
1000d34f  mov edx, dword ptr [esp + 0x2c]
1000d353  mov eax, dword ptr [esp + 0x14]
1000d357  mov dword ptr [edx], eax
1000d359  mov edx, dword ptr [esp + 0x30]
1000d35d  mov eax, dword ptr [esp + 0x18]
1000d361  mov dword ptr [edx], eax
1000d363  mov eax, dword ptr [esp + 0x1c]
1000d367  mov edx, dword ptr [esp + 0x10]
1000d36b  mov dword ptr [ebp], eax
1000d36e  mov dword ptr [0x1001bcb4], edx
1000d374  mov word ptr [0x1001bcb0], cx
1000d37b  mov ax, word ptr [esi + 6]
1000d37f  mov word ptr [edi], ax
1000d382  jmp 0x1000d3c7
1000d384  mov eax, dword ptr [esi + 8]
1000d387  test eax, eax
1000d389  je 0x1000d3c7
1000d38b  add esi, eax
1000d38d  movsx ecx, bx
1000d390  mov ax, word ptr [esi + 6]
1000d394  mov edx, eax
1000d396  and edx, 0xffff
1000d39c  cmp edx, ecx
1000d39e  je 0x1000d3c0
1000d3a0  mov ecx, dword ptr [esp + 0x2c]
1000d3a4  mov edx, dword ptr [esp + 0x28]
1000d3a8  push edi
1000d3a9  push ebx
1000d3aa  push eax
1000d3ab  mov eax, dword ptr [esp + 0x3c]
1000d3af  push ebp
1000d3b0  push eax
1000d3b1  mov eax, dword ptr [esp + 0x38]
1000d3b5  push ecx
1000d3b6  push edx
1000d3b7  push eax
1000d3b8  call 0x1000d280
1000d3bd  add esp, 0x20
1000d3c0  mov eax, dword ptr [esi + 0xc]
1000d3c3  test eax, eax
1000d3c5  jne 0x1000d38b
1000d3c7  cmp word ptr [esp + 0x38], 0
1000d3cd  jne 0x1000d445
1000d3cf  cmp word ptr [edi], 0
1000d3d3  jne 0x1000d445
1000d3d5  lea ecx, [esp + 0x10]
1000d3d9  lea edx, [esp + 0x1c]
1000d3dd  push ecx
1000d3de  push 0
1000d3e0  lea eax, [esp + 0x20]
1000d3e4  push edx
1000d3e5  mov edx, dword ptr [esp + 0x34]
1000d3e9  lea ecx, [esp + 0x20]
1000d3ed  push eax
1000d3ee  mov eax, dword ptr [esp + 0x34]
1000d3f2  push ecx
1000d3f3  push edx
1000d3f4  push eax
1000d3f5  call 0x1000c8f0
1000d3fa  mov ecx, eax
1000d3fc  add esp, 0x1c
1000d3ff  test cx, cx
1000d402  jle 0x1000d445
1000d404  fld dword ptr [esp + 0x10]
1000d408  fcomp dword ptr [0x1001bcb4]
1000d40e  fnstsw ax
1000d410  test ah, 1
1000d413  je 0x1000d445
1000d415  mov eax, dword ptr [esp + 0x2c]
1000d419  mov edx, dword ptr [esp + 0x14]
1000d41d  mov dword ptr [eax], edx
1000d41f  mov eax, dword ptr [esp + 0x30]
1000d423  mov edx, dword ptr [esp + 0x18]
1000d427  mov dword ptr [eax], edx
1000d429  mov edx, dword ptr [esp + 0x1c]
1000d42d  mov eax, dword ptr [esp + 0x10]
1000d431  mov dword ptr [ebp], edx
1000d434  mov dword ptr [0x1001bcb4], eax
1000d439  mov word ptr [0x1001bcb0], cx
1000d440  mov word ptr [edi], 0
1000d445  mov ax, word ptr [0x1001bcb0]
1000d44b  pop ebx
1000d44c  pop ebp
1000d44d  pop edi
1000d44e  pop esi
1000d44f  add esp, 0x10
1000d452  ret 
