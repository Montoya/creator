10014b80  sub esp, 0x20
10014b83  mov eax, dword ptr [0x1003d1f0]
10014b88  push ebx
10014b89  xor ebx, ebx
10014b8b  mov dword ptr [0x1003b9b0], ebx
10014b91  mov ecx, dword ptr [eax + 0x1c8]
10014b97  mov edx, dword ptr [ecx]
10014b99  add edx, 0x100
10014b9f  push edx
10014ba0  call 0x10016d50
10014ba5  mov eax, dword ptr [0x1003b9b0]
10014baa  add esp, 4
10014bad  cmp eax, ebx
10014baf  mov dword ptr [0x1003b998], ebx
10014bb5  mov dword ptr [esp + 0x18], ebx
10014bb9  jle 0x10014d5d
10014bbf  push edi
10014bc0  push esi
10014bc1  push ebp
10014bc2  mov ebp, 0x1003ba68
10014bc7  mov dword ptr [esp + 0x28], ebp
10014bcb  mov ax, word ptr [ebp - 8]
10014bcf  push ebx
10014bd0  push eax
10014bd1  call 0x10001370
10014bd6  mov esi, eax
10014bd8  add esp, 8
10014bdb  cmp esi, ebx
10014bdd  je 0x10014d36
10014be3  mov edi, dword ptr [0x1003b998]
10014be9  push 3
10014beb  mov dword ptr [ebp - 4], edi
10014bee  mov cx, word ptr [ebp - 8]
10014bf2  push ecx
10014bf3  mov dword ptr [esp + 0x24], ebx
10014bf7  mov dword ptr [esp + 0x20], ebx
10014bfb  mov dword ptr [esp + 0x1c], ebx
10014bff  call 0x10001370
10014c04  add esp, 8
10014c07  cmp eax, ebx
10014c09  je 0x10014c20
10014c0b  mov edx, dword ptr [eax + 0x12]
10014c0e  mov dword ptr [esp + 0x14], edx
10014c12  mov ecx, dword ptr [eax + 0x16]
10014c15  mov dword ptr [esp + 0x18], ecx
10014c19  mov edx, dword ptr [eax + 0x1a]
10014c1c  mov dword ptr [esp + 0x1c], edx
10014c20  lea eax, [esp + 0x12]
10014c24  lea ecx, [esp + 0x12]
10014c28  push eax
10014c29  mov ax, word ptr [esi + 6]
10014c2d  lea edx, [esp + 0x16]
10014c31  push ecx
10014c32  push edx
10014c33  push ebx
10014c34  lea ecx, [esp + 0x2c]
10014c38  push eax
10014c39  lea edx, [esp + 0x2c]
10014c3d  push ecx
10014c3e  lea eax, [esp + 0x2c]
10014c42  push edx
10014c43  push eax
10014c44  call 0x10001260
10014c49  fild dword ptr [esp + 0x34]
10014c4d  add esp, 0x20
10014c50  fstp dword ptr [0x1003ba40]
10014c56  fild dword ptr [esp + 0x18]
10014c5a  push esi
10014c5b  fstp dword ptr [0x1003ba44]
10014c61  fild dword ptr [esp + 0x20]
10014c65  fstp dword ptr [0x1003ba48]
10014c6b  call 0x10016010
10014c70  mov eax, dword ptr [0x1003b998]
10014c75  mov ebx, edi
10014c77  shl ebx, 4
10014c7a  add ebx, edi
10014c7c  add esp, 4
10014c7f  shl ebx, 2
10014c82  cmp edi, eax
10014c84  mov dword ptr [esp + 0x2c], ebx
10014c88  mov dword ptr [esp + 0x20], edi
10014c8c  jge 0x10014ce1
10014c8e  mov ecx, dword ptr [0x1003b9ac]
10014c94  lea eax, [ecx + ebx + 4]
10014c98  mov edx, dword ptr [eax]
10014c9a  xor ecx, ecx
10014c9c  test edx, edx
10014c9e  jle 0x10014cc0
10014ca0  xor edx, edx
10014ca2  mov ebx, dword ptr [esi + 0x1e]
10014ca5  mov ebp, dword ptr [eax + 8]
10014ca8  sar ebx, 1
10014caa  mov dword ptr [edx + ebp + 4], ebx
10014cae  mov ebx, dword ptr [eax]
10014cb0  inc ecx
10014cb1  add edx, 0xc
10014cb4  cmp ecx, ebx
10014cb6  jl 0x10014ca2
10014cb8  mov ebp, dword ptr [esp + 0x28]
10014cbc  mov ebx, dword ptr [esp + 0x2c]
10014cc0  mov ecx, dword ptr [esi + 0x1e]
10014cc3  add eax, 0x44
10014cc6  sar ecx, 1
10014cc8  mov dword ptr [eax - 0x18], ecx
10014ccb  mov dword ptr [eax - 0xc], ecx
10014cce  mov ecx, dword ptr [esp + 0x20]
10014cd2  mov edx, dword ptr [0x1003b998]
10014cd8  inc ecx
10014cd9  cmp ecx, edx
10014cdb  mov dword ptr [esp + 0x20], ecx
10014cdf  jl 0x10014c98
10014ce1  push edi
10014ce2  call 0x10016600
10014ce7  mov ecx, dword ptr [0x1003b998]
10014ced  add esp, 4
10014cf0  cmp edi, ecx
10014cf2  mov edx, edi
10014cf4  jge 0x10014d2f
10014cf6  mov eax, dword ptr [0x1003b9ac]
10014cfb  lea eax, [eax + ebx + 4]
10014cff  test byte ptr [eax - 2], 2
10014d03  jne 0x10014d27
10014d05  mov ecx, dword ptr [eax]
10014d07  mov esi, dword ptr [eax + 8]
10014d0a  lea ecx, [ecx + ecx*2]
10014d0d  shl ecx, 2
10014d10  lea edi, [esi + ecx]
10014d13  mov ebx, ecx
10014d15  shr ecx, 2
10014d18  rep movsd dword ptr es:[edi], dword ptr [esi]
10014d1a  mov ecx, ebx
10014d1c  and ecx, 3
10014d1f  rep movsb byte ptr es:[edi], byte ptr [esi]
10014d21  mov ecx, dword ptr [0x1003b998]
10014d27  add eax, 0x44
10014d2a  inc edx
10014d2b  cmp edx, ecx
10014d2d  jl 0x10014cff
10014d2f  mov dword ptr [ebp], ecx
10014d32  xor ebx, ebx
10014d34  jmp 0x10014d3c
10014d36  mov dword ptr [ebp], ebx
10014d39  mov dword ptr [ebp - 4], ebx
10014d3c  mov eax, dword ptr [esp + 0x24]
10014d40  mov ecx, dword ptr [0x1003b9b0]
10014d46  inc eax
10014d47  add ebp, 0x24
10014d4a  cmp eax, ecx
10014d4c  mov dword ptr [esp + 0x24], eax
10014d50  mov dword ptr [esp + 0x28], ebp
10014d54  jl 0x10014bcb
10014d5a  pop ebp
10014d5b  pop esi
10014d5c  pop edi
10014d5d  pop ebx
10014d5e  add esp, 0x20
10014d61  ret 
