10019bd0  push esi
10019bd1  push edi
10019bd2  mov edi, dword ptr [esp + 0xc]
10019bd6  push 0
10019bd8  push edi
10019bd9  call 0x10001370
10019bde  mov esi, dword ptr [esp + 0x18]
10019be2  add esp, 8
10019be5  test eax, eax
10019be7  je 0x10019bfa
10019be9  mov ecx, dword ptr [esi]
10019beb  mov dword ptr [eax + 0x26], ecx
10019bee  mov edx, dword ptr [esi + 4]
10019bf1  mov dword ptr [eax + 0x2a], edx
10019bf4  mov ecx, dword ptr [esi + 8]
10019bf7  mov dword ptr [eax + 0x2e], ecx
10019bfa  push 0x15
10019bfc  push edi
10019bfd  call 0x10001370
10019c02  add esp, 8
10019c05  test eax, eax
10019c07  je 0x10019c1a
10019c09  mov edx, dword ptr [esi]
10019c0b  mov dword ptr [eax + 4], edx
10019c0e  mov ecx, dword ptr [esi + 4]
10019c11  mov dword ptr [eax + 8], ecx
10019c14  mov edx, dword ptr [esi + 8]
10019c17  mov dword ptr [eax + 0xc], edx
10019c1a  mov eax, dword ptr [0x1001bc78]
10019c1f  mov esi, dword ptr [0x1001bc80]
10019c25  xor edi, edi
10019c27  test eax, eax
10019c29  jle 0x10019c4c
10019c2b  mov eax, dword ptr [esi]
10019c2d  mov ecx, dword ptr [0x1001bc58]
10019c33  add esi, 4
10019c36  mov eax, dword ptr [ecx + eax*4]
10019c39  push eax
10019c3a  call 0x10009170
10019c3f  mov eax, dword ptr [0x1001bc78]
10019c44  add esp, 4
10019c47  inc edi
10019c48  cmp edi, eax
10019c4a  jl 0x10019c2b
10019c4c  push 2
10019c4e  call 0x100084e0
10019c53  add esp, 4
10019c56  pop edi
10019c57  pop esi
10019c58  ret 
