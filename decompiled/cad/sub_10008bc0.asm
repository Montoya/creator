10008bc0  push ecx
10008bc1  mov eax, dword ptr [esp + 8]
10008bc5  push ebx
10008bc6  push ebp
10008bc7  push esi
10008bc8  test eax, eax
10008bca  push edi
10008bcb  mov eax, 0x1001b7c8
10008bd0  jne 0x10008bd7
10008bd2  mov eax, 0x1001b780
10008bd7  push -1
10008bd9  push 0
10008bdb  push eax
10008bdc  call 0x10001410
10008be1  add esp, 0xc
10008be4  mov esi, eax
10008be6  mov dword ptr [esp + 0x10], esi
10008bea  push 0
10008bec  push esi
10008bed  call 0x10001370
10008bf2  mov ebx, eax
10008bf4  add esp, 8
10008bf7  test ebx, ebx
10008bf9  je 0x10008d05
10008bff  mov eax, dword ptr [0x1001bc78]
10008c04  xor ebp, ebp
10008c06  test eax, eax
10008c08  jle 0x10008cb8
10008c0e  mov eax, dword ptr [0x1001bc80]
10008c13  push 0
10008c15  mov si, word ptr [eax + ebp*4]
10008c19  push esi
10008c1a  call 0x10001370
10008c1f  mov edi, eax
10008c21  add esp, 8
10008c24  test edi, edi
10008c26  je 0x10008ca6
10008c28  mov ecx, dword ptr [0x1001bc58]
10008c2e  and esi, 0xffff
10008c34  mov esi, dword ptr [ecx + esi*4]
10008c37  test esi, esi
10008c39  je 0x10008ca6
10008c3b  mov ax, word ptr [esi + 2]
10008c3f  add esi, 2
10008c42  test ax, ax
10008c45  je 0x10008c87
10008c47  push 0
10008c49  push eax
10008c4a  call 0x10001370
10008c4f  mov edx, dword ptr [eax + 0x3a]
10008c52  add esp, 8
10008c55  and edx, 7
10008c58  cmp dl, 6
10008c5b  jne 0x10008c87
10008c5d  mov ax, word ptr [esi]
10008c60  push 0
10008c62  push eax
10008c63  call 0x10001370
10008c68  mov edx, dword ptr [0x1001bc58]
10008c6e  xor ecx, ecx
10008c70  mov cx, word ptr [esi]
10008c73  mov edi, eax
10008c75  add esp, 8
10008c78  mov eax, dword ptr [edx + ecx*4]
10008c7b  lea esi, [eax + 2]
10008c7e  mov ax, word ptr [eax + 2]
10008c82  test ax, ax
10008c85  jne 0x10008c47
10008c87  push ebx
10008c88  push edi
10008c89  call 0x10009290
10008c8e  mov eax, dword ptr [esp + 0x18]
10008c92  add esp, 8
10008c95  push 0
10008c97  push eax
10008c98  call 0x10001370
10008c9d  mov ebx, eax
10008c9f  add esp, 8
10008ca2  test ebx, ebx
10008ca4  je 0x10008d05
10008ca6  mov eax, dword ptr [0x1001bc78]
10008cab  inc ebp
10008cac  cmp ebp, eax
10008cae  jl 0x10008c0e
10008cb4  mov esi, dword ptr [esp + 0x10]
10008cb8  push 1
10008cba  push ebx
10008cbb  call 0x10018170
10008cc0  mov eax, dword ptr [esp + 0x20]
10008cc4  add esp, 8
10008cc7  test eax, eax
10008cc9  je 0x10008cfd
10008ccb  push 3
10008ccd  push esi
10008cce  call 0x10001370
10008cd3  mov ecx, eax
10008cd5  add esp, 8
10008cd8  test ecx, ecx
10008cda  je 0x10008cfd
10008cdc  mov eax, dword ptr [ebx + 0x1a]
10008cdf  cdq 
10008ce0  sub eax, edx
10008ce2  sar eax, 1
10008ce4  mov dword ptr [ecx + 0x12], eax
10008ce7  mov eax, dword ptr [ebx + 0x1e]
10008cea  cdq 
10008ceb  sub eax, edx
10008ced  sar eax, 1
10008cef  mov dword ptr [ecx + 0x16], eax
10008cf2  mov eax, dword ptr [ebx + 0x22]
10008cf5  cdq 
10008cf6  sub eax, edx
10008cf8  sar eax, 1
10008cfa  mov dword ptr [ecx + 0x1a], eax
10008cfd  mov eax, ebx
10008cff  pop edi
10008d00  pop esi
10008d01  pop ebp
10008d02  pop ebx
10008d03  pop ecx
10008d04  ret 
10008d05  pop edi
10008d06  pop esi
10008d07  pop ebp
10008d08  xor eax, eax
10008d0a  pop ebx
10008d0b  pop ecx
10008d0c  ret 
