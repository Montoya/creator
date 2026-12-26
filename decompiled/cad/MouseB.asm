10003e70  push ebx
10003e71  push esi
10003e72  mov dword ptr [0x1001bbf0], 1
10003e7c  call dword ptr [0x1001a0ac]
10003e82  mov ecx, dword ptr [0x1003d1f0]
10003e88  mov edx, dword ptr [ecx + 0x7c0]
10003e8e  cmp eax, dword ptr [edx]
10003e90  je 0x10003ea2
10003e92  mov eax, dword ptr [ecx + 0x1a4]
10003e98  mov ecx, dword ptr [eax]
10003e9a  mov word ptr [ecx + 4], 0
10003ea0  jmp 0x10003f01
10003ea2  mov edx, dword ptr [ecx + 0x1a4]
10003ea8  push 0
10003eaa  mov eax, dword ptr [edx]
10003eac  mov edx, dword ptr [ecx + 0x5ac]
10003eb2  mov ecx, dword ptr [ecx + 0x2b8]
10003eb8  movsx esi, word ptr [eax + 4]
10003ebc  movsx eax, word ptr [edx]
10003ebf  mov edx, dword ptr [ecx + eax*4 + 0x40]
10003ec3  call dword ptr [edx + 0xc]
10003ec6  mov eax, dword ptr [0x1003d1f0]
10003ecb  add esp, 4
10003ece  mov ecx, dword ptr [eax + 0x5ac]
10003ed4  mov eax, dword ptr [eax + 0x2b8]
10003eda  push 0
10003edc  movsx edx, word ptr [ecx]
10003edf  mov ecx, dword ptr [eax + edx*4 + 0x40]
10003ee3  call dword ptr [ecx + 0xc]
10003ee6  mov edx, dword ptr [0x1003d1f0]
10003eec  add esp, 4
10003eef  mov eax, dword ptr [edx + 0x1a4]
10003ef5  mov eax, dword ptr [eax]
10003ef7  mov cx, word ptr [eax + 4]
10003efb  or esi, ecx
10003efd  mov word ptr [eax + 4], si
10003f01  mov edx, dword ptr [0x1003d1f0]
10003f07  mov eax, dword ptr [edx + 0x608]
10003f0d  test byte ptr [eax], 0x10
10003f10  je 0x10003f1c
10003f12  xor ebx, ebx
10003f14  mov dword ptr [0x1001bcac], ebx
10003f1a  jmp 0x10003f7d
10003f1c  mov ecx, dword ptr [edx + 0x1a4]
10003f22  mov eax, dword ptr [ecx]
10003f24  movsx ebx, word ptr [eax + 4]
10003f28  test ebx, ebx
10003f2a  jne 0x10003f34
10003f2c  mov dword ptr [0x1001bcac], ebx
10003f32  jmp 0x10003f7d
10003f34  mov ecx, dword ptr [0x1001bcac]
10003f3a  test ecx, ecx
10003f3c  jne 0x10003f7d
10003f3e  movsx ecx, word ptr [eax]
10003f41  movsx esi, word ptr [eax + 2]
10003f45  mov eax, dword ptr [edx + 0x194]
10003f4b  xor edx, edx
10003f4d  mov dx, word ptr [eax + 8]
10003f51  cmp ecx, edx
10003f53  jl 0x10003f7b
10003f55  xor edx, edx
10003f57  mov dx, word ptr [eax + 0xa]
10003f5b  cmp ecx, edx
10003f5d  jg 0x10003f7b
10003f5f  xor ecx, ecx
10003f61  mov cx, word ptr [eax + 0xc]
10003f65  cmp esi, ecx
10003f67  jl 0x10003f7b
10003f69  xor edx, edx
10003f6b  mov dx, word ptr [eax + 0xe]
10003f6f  cmp esi, edx
10003f71  jg 0x10003f7b
10003f73  mov dword ptr [0x1001bcac], ebx
10003f79  jmp 0x10003f7d
10003f7b  xor ebx, ebx
10003f7d  mov esi, dword ptr [0x1001a0a0]
10003f83  test bl, 1
10003f86  jne 0x10003f94
10003f88  push 1
10003f8a  call esi
10003f8c  test ah, 0x80
10003f8f  je 0x10003f94
10003f91  or ebx, 4
10003f94  test bl, 2
10003f97  jne 0x10003fa5
10003f99  push 2
10003f9b  call esi
10003f9d  test ah, 0x80
10003fa0  je 0x10003fa5
10003fa2  or ebx, 8
10003fa5  push ebx
10003fa6  push 0
10003fa8  call 0x10001220
10003fad  add esp, 8
10003fb0  mov dword ptr [0x1001bbf0], 0
10003fba  pop esi
10003fbb  pop ebx
10003fbc  ret 
