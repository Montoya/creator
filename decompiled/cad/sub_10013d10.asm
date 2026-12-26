10013d10  push ebp
10013d11  mov ebp, esp
10013d13  sub esp, 0x4c
10013d16  push ebx
10013d17  push esi
10013d18  push edi
10013d19  mov edi, dword ptr [ebp + 8]
10013d1c  test edi, edi
10013d1e  je 0x10013ed7
10013d24  push 0x1001bb08
10013d29  push edi
10013d2a  call dword ptr [0x1001a068]
10013d30  mov esi, eax
10013d32  add esp, 8
10013d35  test esi, esi
10013d37  je 0x10013dcc
10013d3d  push esi
10013d3e  push 1
10013d40  lea eax, [ebp - 1]
10013d43  push 1
10013d45  push eax
10013d46  call dword ptr [0x1001a06c]
10013d4c  add esp, 0x10
10013d4f  cmp eax, 1
10013d52  jne 0x10013dcc
10013d54  push esi
10013d55  call dword ptr [0x1001a070]
10013d5b  add esp, 4
10013d5e  lea ecx, [ebp - 8]
10013d61  push ecx
10013d62  push edi
10013d63  call 0x10013b30
10013d68  mov al, byte ptr [ebp - 8]
10013d6b  add esp, 8
10013d6e  test al, 1
10013d70  push edi
10013d71  je 0x10013d9f
10013d73  lea edx, [ebp - 0x4c]
10013d76  push 0x1001baf0
10013d7b  push edx
10013d7c  call dword ptr [0x1001a07c]
10013d82  add esp, 0xc
10013d85  lea eax, [ebp - 0x4c]
10013d88  push 1
10013d8a  push 3
10013d8c  push eax
10013d8d  call 0x10001300
10013d92  add esp, 0xc
10013d95  or eax, 0xffffffff
10013d98  pop edi
10013d99  pop esi
10013d9a  pop ebx
10013d9b  mov esp, ebp
10013d9d  pop ebp
10013d9e  ret 
10013d9f  lea ecx, [ebp - 0x4c]
10013da2  push 0x1001badc
10013da7  push ecx
10013da8  call dword ptr [0x1001a07c]
10013dae  add esp, 0xc
10013db1  lea edx, [ebp - 0x4c]
10013db4  push 3
10013db6  push 2
10013db8  push edx
10013db9  call 0x10001300
10013dbe  add esp, 0xc
10013dc1  cmp eax, 0x58000002
10013dc6  je 0x10013ed7
10013dcc  call 0x10001450
10013dd1  test ax, ax
10013dd4  jne 0x10013ed7
10013dda  mov esi, dword ptr [ebp + 0xc]
10013ddd  mov ecx, dword ptr [esi + 4]
10013de0  lea eax, [ecx + 3]
10013de3  and al, 0xfc
10013de5  mov dword ptr [ebp - 8], eax
10013de8  mov eax, dword ptr [esi + 8]
10013deb  test eax, eax
10013ded  jge 0x10013df1
10013def  neg eax
10013df1  mov word ptr [ebp - 0x10], cx
10013df5  mov word ptr [ebp - 0xe], ax
10013df9  mov byte ptr [ebp - 0xa], 8
10013dfd  push ebx
10013dfe  mov ecx, dword ptr [0x1003d1f0]
10013e04  lea eax, [ebp - 0x18]
10013e07  push eax
10013e08  call dword ptr [ecx + 0x678]
10013e0e  add esp, 4
10013e11  pop ebx
10013e12  test eax, eax
10013e14  jne 0x10013ed7
10013e1a  mov eax, dword ptr [ebp - 0x18]
10013e1d  test eax, eax
10013e1f  je 0x10013ed7
10013e25  mov eax, dword ptr [ebp - 0x14]
10013e28  test eax, eax
10013e2a  je 0x10013e49
10013e2c  mov edx, dword ptr [0x1003d1f0]
10013e32  mov ecx, 0xc0
10013e37  mov edi, eax
10013e39  mov edx, dword ptr [edx + 0x290]
10013e3f  mov esi, dword ptr [edx]
10013e41  rep movsd dword ptr es:[edi], dword ptr [esi]
10013e43  mov esi, dword ptr [ebp + 0xc]
10013e46  mov edi, dword ptr [ebp + 8]
10013e49  cmp word ptr [ebp - 0xe], 0
10013e4e  mov eax, dword ptr [ebp - 0x18]
10013e51  lea edx, [esi + 0x428]
10013e57  mov dword ptr [ebp + 0xc], 0
10013e5e  jbe 0x10013ea2
10013e60  mov ecx, dword ptr [ebp - 0x10]
10013e63  mov esi, edx
10013e65  and ecx, 0xffff
10013e6b  mov edi, eax
10013e6d  mov ebx, ecx
10013e6f  shr ecx, 2
10013e72  rep movsd dword ptr es:[edi], dword ptr [esi]
10013e74  mov ecx, ebx
10013e76  and ecx, 3
10013e79  rep movsb byte ptr es:[edi], byte ptr [esi]
10013e7b  mov ecx, dword ptr [ebp - 0xc]
10013e7e  mov edi, dword ptr [ebp - 8]
10013e81  mov esi, dword ptr [ebp - 0xe]
10013e84  and ecx, 0xffff
10013e8a  add eax, ecx
10013e8c  mov ecx, dword ptr [ebp + 0xc]
10013e8f  add edx, edi
10013e91  inc ecx
10013e92  and esi, 0xffff
10013e98  mov dword ptr [ebp + 0xc], ecx
10013e9b  cmp ecx, esi
10013e9d  jl 0x10013e60
10013e9f  mov edi, dword ptr [ebp + 8]
10013ea2  push ebx
10013ea3  mov eax, dword ptr [0x1003d1f0]
10013ea8  lea edx, [ebp - 0x18]
10013eab  push 0
10013ead  push edx
10013eae  push edi
10013eaf  call dword ptr [eax + 0x684]
10013eb5  add esp, 0xc
10013eb8  pop ebx
10013eb9  push ebx
10013eba  mov edx, dword ptr [0x1003d1f0]
10013ec0  lea ecx, [ebp - 0x18]
10013ec3  push ecx
10013ec4  call dword ptr [edx + 0x67c]
10013eca  add esp, 4
10013ecd  pop ebx
10013ece  xor eax, eax
10013ed0  pop edi
10013ed1  pop esi
10013ed2  pop ebx
10013ed3  mov esp, ebp
10013ed5  pop ebp
10013ed6  ret 
10013ed7  pop edi
10013ed8  pop esi
10013ed9  or eax, 0xffffffff
10013edc  pop ebx
10013edd  mov esp, ebp
10013edf  pop ebp
10013ee0  ret 
