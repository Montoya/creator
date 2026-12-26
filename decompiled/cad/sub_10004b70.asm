10004b70  push ecx
10004b71  push ebx
10004b72  push ebp
10004b73  push esi
10004b74  push edi
10004b75  mov edi, dword ptr [esp + 0x18]
10004b79  cmp di, 0x7fbc
10004b7e  jae 0x10004c94
10004b84  mov eax, dword ptr [0x1001bc58]
10004b89  test eax, eax
10004b8b  je 0x10004c94
10004b91  push 0
10004b93  push edi
10004b94  call 0x10001370
10004b99  mov esi, eax
10004b9b  add esp, 8
10004b9e  test esi, esi
10004ba0  je 0x10004c94
10004ba6  mov eax, dword ptr [esi + 0x3a]
10004ba9  and eax, 7
10004bac  mov dword ptr [esp + 0x10], eax
10004bb0  je 0x10004c8c
10004bb6  test al, 2
10004bb8  je 0x10004c6a
10004bbe  mov ebp, dword ptr [0x1001bc78]
10004bc4  mov ebx, dword ptr [0x1001bc80]
10004bca  and edi, 0xffff
10004bd0  lea eax, [esp + 0x18]
10004bd4  push 0x12
10004bd6  mov dword ptr [esp + 0x1c], edi
10004bda  mov dword ptr [0x1001bc78], 1
10004be4  mov dword ptr [0x1001bc80], eax
10004be9  call 0x100084e0
10004bee  mov ecx, dword ptr [0x1001bc58]
10004bf4  mov dword ptr [0x1001bc78], ebp
10004bfa  mov dword ptr [0x1001bc80], ebx
10004c00  add esp, 4
10004c03  mov edi, dword ptr [ecx + edi*4]
10004c06  test edi, edi
10004c08  je 0x10004c61
10004c0a  push edi
10004c0b  call 0x100056c0
10004c10  mov ebx, dword ptr [0x1001bc5c]
10004c16  mov ecx, edi
10004c18  sub ecx, ebx
10004c1a  mov eax, 0x6bca1af3
10004c1f  add ecx, 0x98
10004c25  add esp, 4
10004c28  imul ecx
10004c2a  sar edx, 6
10004c2d  mov eax, edx
10004c2f  shr eax, 0x1f
10004c32  add edx, eax
10004c34  mov eax, dword ptr [0x1001bc6c]
10004c39  sub eax, edx
10004c3b  lea ecx, [eax + eax*8]
10004c3e  lea edx, [eax + ecx*2]
10004c41  lea eax, [edi + 0x98]
10004c47  shl edx, 3
10004c4a  push edx
10004c4b  push eax
10004c4c  push edi
10004c4d  call dword ptr [0x1001a080]
10004c53  mov eax, dword ptr [0x1001bc6c]
10004c58  add esp, 0xc
10004c5b  dec eax
10004c5c  mov dword ptr [0x1001bc6c], eax
10004c61  call 0x10005670
10004c66  mov eax, dword ptr [esp + 0x10]
10004c6a  test al, 4
10004c6c  je 0x10004c8c
10004c6e  mov eax, dword ptr [esi + 8]
10004c71  test eax, eax
10004c73  je 0x10004c8c
10004c75  mov cx, word ptr [esi + eax + 6]
10004c7a  add esi, eax
10004c7c  push ecx
10004c7d  call 0x10004b70
10004c82  mov eax, dword ptr [esi + 0xc]
10004c85  add esp, 4
10004c88  test eax, eax
10004c8a  jne 0x10004c75
10004c8c  xor eax, eax
10004c8e  pop edi
10004c8f  pop esi
10004c90  pop ebp
10004c91  pop ebx
10004c92  pop ecx
10004c93  ret 
10004c94  pop edi
10004c95  pop esi
10004c96  pop ebp
10004c97  or eax, 0xffffffff
10004c9a  pop ebx
10004c9b  pop ecx
10004c9c  ret 
