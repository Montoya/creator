10013920  push ecx
10013921  push ebx
10013922  push ebp
10013923  push esi
10013924  push edi
10013925  push 0
10013927  mov dword ptr [0x1001bbf0], 1
10013931  call 0x10001240
10013936  add esp, 4
10013939  mov ebx, eax
1001393b  push 0
1001393d  call 0x10001240
10013942  add esp, 4
10013945  mov ebp, eax
10013947  push 0
10013949  call 0x10001240
1001394e  add esp, 4
10013951  mov esi, eax
10013953  push 0
10013955  call 0x10001240
1001395a  mov edi, eax
1001395c  mov eax, dword ptr [0x1003d1f0]
10013961  add esp, 4
10013964  mov ecx, dword ptr [eax + 0x5b4]
1001396a  mov edx, dword ptr [eax + 0x194]
10013970  mov eax, dword ptr [eax + 0x330]
10013976  mov dword ptr [esp + 0x10], edx
1001397a  movsx ecx, word ptr [ecx]
1001397d  test ebp, ebp
1001397f  mov eax, dword ptr [eax + ecx*4]
10013982  movsx ecx, word ptr [eax]
10013985  movsx eax, word ptr [eax + 2]
10013989  jl 0x100139c0
1001398b  test ebx, ebx
1001398d  jl 0x100139c0
1001398f  test edi, edi
10013991  jge 0x10013997
10013993  add ebp, edi
10013995  xor edi, edi
10013997  lea edx, [ebp + edi]
1001399b  cmp edx, ecx
1001399d  jle 0x100139a3
1001399f  sub ecx, edi
100139a1  mov ebp, ecx
100139a3  test esi, esi
100139a5  jge 0x100139ab
100139a7  add ebx, esi
100139a9  xor esi, esi
100139ab  lea ecx, [ebx + esi]
100139ae  cmp ecx, eax
100139b0  jle 0x100139b6
100139b2  sub eax, esi
100139b4  mov ebx, eax
100139b6  mov eax, dword ptr [esp + 0x10]
100139ba  and byte ptr [eax + 0x5b], 0xfe
100139be  jmp 0x100139cc
100139c0  xor esi, esi
100139c2  xor edi, edi
100139c4  or byte ptr [edx + 0x5b], 1
100139c8  mov ebp, ecx
100139ca  mov ebx, eax
100139cc  mov edx, dword ptr [0x1003d1f0]
100139d2  lea eax, [ebp + edi - 1]
100139d6  lea ebx, [ebx + esi - 1]
100139da  mov ecx, dword ptr [edx + 0x194]
100139e0  mov edx, edi
100139e2  and edx, 0xffff
100139e8  mov word ptr [ecx + 0xa], ax
100139ec  mov word ptr [ecx + 0x18], ax
100139f0  mov word ptr [ecx + 0x28], ax
100139f4  mov word ptr [ecx + 0x14], ax
100139f8  mov word ptr [ecx + 0x24], ax
100139fc  and eax, 0xffff
10013a01  sub eax, edx
10013a03  mov word ptr [ecx + 0xe], bx
10013a07  inc eax
10013a08  mov word ptr [ecx + 0x16], bx
10013a0c  cdq 
10013a0d  sub eax, edx
10013a0f  mov edx, esi
10013a11  mov ebp, eax
10013a13  mov eax, ebx
10013a15  and edx, 0xffff
10013a1b  and eax, 0xffff
10013a20  sub eax, edx
10013a22  mov word ptr [ecx + 0x26], bx
10013a26  sar ebp, 1
10013a28  inc eax
10013a29  mov word ptr [ecx + 0x12], bx
10013a2d  cdq 
10013a2e  sub eax, edx
10013a30  mov word ptr [ecx + 0x22], bx
10013a34  mov ebx, eax
10013a36  mov eax, ebp
10013a38  and eax, 0xffff
10013a3d  mov word ptr [ecx + 0xc], si
10013a41  sar ebx, 1
10013a43  shl eax, 0xe
10013a46  mov word ptr [ecx + 0x1e], si
10013a4a  mov word ptr [ecx + 0x2e], si
10013a4e  mov word ptr [ecx + 0x1a], si
10013a52  mov word ptr [ecx + 0x2a], si
10013a56  mov word ptr [ecx + 2], bx
10013a5a  add esi, ebx
10013a5c  cdq 
10013a5d  and ebx, 0xffff
10013a63  mov word ptr [ecx + 8], di
10013a67  idiv ebx
10013a69  mov word ptr [ecx + 0x1c], di
10013a6d  mov word ptr [ecx + 0x2c], di
10013a71  mov word ptr [ecx + 0x10], di
10013a75  mov word ptr [ecx + 0x20], di
10013a79  add edi, ebp
10013a7b  mov word ptr [ecx + 6], si
10013a7f  mov word ptr [ecx + 4], di
10013a83  mov edi, 0x4000
10013a88  mov word ptr [ecx], bp
10013a8b  mov word ptr [ecx + 0x30], di
10013a8f  mov esi, eax
10013a91  cmp esi, edi
10013a93  jle 0x10013aa7
10013a95  mov eax, 0x10000000
10013a9a  mov word ptr [ecx + 0x32], di
10013a9e  cdq 
10013a9f  idiv esi
10013aa1  mov word ptr [ecx + 0x30], ax
10013aa5  jmp 0x10013aab
10013aa7  mov word ptr [ecx + 0x32], si
10013aab  push 0
10013aad  push 0
10013aaf  call 0x10001220
10013ab4  add esp, 8
10013ab7  mov dword ptr [0x1001bbf0], 0
10013ac1  pop edi
10013ac2  pop esi
10013ac3  pop ebp
10013ac4  pop ebx
10013ac5  pop ecx
10013ac6  ret 
