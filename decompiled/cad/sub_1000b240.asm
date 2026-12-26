1000b240  sub esp, 0x1c
1000b243  push ebp
1000b244  push esi
1000b245  push edi
1000b246  mov edi, dword ptr [esp + 0x30]
1000b24a  xor ebp, ebp
1000b24c  push ebp
1000b24d  push edi
1000b24e  call 0x10001370
1000b253  add esp, 8
1000b256  mov esi, eax
1000b258  mov eax, dword ptr [esp + 0x2c]
1000b25c  push ebp
1000b25d  push eax
1000b25e  call 0x10001370
1000b263  add esp, 8
1000b266  cmp esi, ebp
1000b268  mov dword ptr [esp + 0x24], eax
1000b26c  je 0x1000b408
1000b272  cmp eax, ebp
1000b274  je 0x1000b408
1000b27a  mov ecx, dword ptr [esp + 0x38]
1000b27e  push ebx
1000b27f  mov dword ptr [esp + 0x10], ecx
1000b283  mov eax, dword ptr [esi + 0x1a]
1000b286  mov ebx, dword ptr [esp + 0x38]
1000b28a  mov ecx, dword ptr [esp + 0x40]
1000b28e  cdq 
1000b28f  sub eax, edx
1000b291  sar eax, 1
1000b293  add eax, ebx
1000b295  mov dword ptr [esp + 0x14], eax
1000b299  mov eax, dword ptr [esi + 0x22]
1000b29c  cdq 
1000b29d  sub eax, edx
1000b29f  lea edx, [esp + 0x34]
1000b2a3  sar eax, 1
1000b2a5  add eax, ecx
1000b2a7  push edx
1000b2a8  mov dword ptr [esp + 0x1c], eax
1000b2ac  lea eax, [esp + 0x38]
1000b2b0  lea ecx, [esp + 0x38]
1000b2b4  push eax
1000b2b5  push ecx
1000b2b6  push ebp
1000b2b7  lea edx, [esp + 0x28]
1000b2bb  push edi
1000b2bc  lea eax, [esp + 0x24]
1000b2c0  push edx
1000b2c1  lea ecx, [esp + 0x2c]
1000b2c5  push eax
1000b2c6  push ecx
1000b2c7  call 0x10001260
1000b2cc  mov edx, dword ptr [esp + 0x30]
1000b2d0  mov esi, dword ptr [esp + 0x34]
1000b2d4  mov ecx, dword ptr [0x1001bc78]
1000b2da  add esp, 0x20
1000b2dd  mov dword ptr [esp + 0x30], edx
1000b2e1  xor ebx, ebx
1000b2e3  cmp ecx, ebp
1000b2e5  mov dword ptr [esp + 0x3c], ebp
1000b2e9  jle 0x1000b3cd
1000b2ef  xor eax, eax
1000b2f1  lea esi, [eax*4]
1000b2f8  mov eax, dword ptr [0x1001bc80]
1000b2fd  push ebp
1000b2fe  mov cx, word ptr [eax + esi]
1000b302  push ecx
1000b303  call 0x10001370
1000b308  add esp, 8
1000b30b  lea edx, [esp + 0x34]
1000b30f  mov edi, eax
1000b311  lea eax, [esp + 0x34]
1000b315  push edx
1000b316  mov edx, dword ptr [0x1001bc80]
1000b31c  lea ecx, [esp + 0x38]
1000b320  mov dword ptr [esp + 0x24], ebp
1000b324  mov dword ptr [esp + 0x28], ebp
1000b328  mov dword ptr [esp + 0x20], ebp
1000b32c  push eax
1000b32d  mov ax, word ptr [edx + esi]
1000b331  push ecx
1000b332  push ebp
1000b333  lea ecx, [esp + 0x30]
1000b337  push eax
1000b338  lea edx, [esp + 0x38]
1000b33c  push ecx
1000b33d  lea eax, [esp + 0x34]
1000b341  push edx
1000b342  push eax
1000b343  call 0x10001260
1000b348  mov eax, dword ptr [esp + 0x3c]
1000b34c  mov esi, dword ptr [esp + 0x34]
1000b350  add esp, 0x20
1000b353  cmp eax, esi
1000b355  jg 0x1000b3b3
1000b357  mov ecx, dword ptr [edi + 0x1a]
1000b35a  add ecx, eax
1000b35c  cmp ecx, esi
1000b35e  jl 0x1000b3b3
1000b360  mov eax, dword ptr [esp + 0x20]
1000b364  mov ecx, dword ptr [esp + 0x18]
1000b368  cmp eax, ecx
1000b36a  jg 0x1000b3b3
1000b36c  mov edx, dword ptr [edi + 0x22]
1000b36f  add edx, eax
1000b371  cmp edx, ecx
1000b373  jl 0x1000b3b3
1000b375  mov eax, dword ptr [esp + 0x10]
1000b379  lea edx, [eax + 1]
1000b37c  mov eax, dword ptr [esp + 0x24]
1000b380  cmp eax, edx
1000b382  jg 0x1000b396
1000b384  mov ecx, dword ptr [edi + 0x1e]
1000b387  add ecx, eax
1000b389  cmp ecx, edx
1000b38b  jl 0x1000b396
1000b38d  mov dword ptr [esp + 0x10], ecx
1000b391  mov ebx, 1
1000b396  mov edx, dword ptr [esp + 0x30]
1000b39a  lea ecx, [edx - 1]
1000b39d  cmp eax, ecx
1000b39f  jg 0x1000b3b3
1000b3a1  mov edx, dword ptr [edi + 0x1e]
1000b3a4  add edx, eax
1000b3a6  cmp edx, ecx
1000b3a8  jl 0x1000b3b3
1000b3aa  mov dword ptr [esp + 0x30], eax
1000b3ae  mov ebx, 1
1000b3b3  mov eax, dword ptr [esp + 0x3c]
1000b3b7  mov ecx, dword ptr [0x1001bc78]
1000b3bd  inc eax
1000b3be  mov dword ptr [esp + 0x3c], eax
1000b3c2  movsx eax, ax
1000b3c5  cmp eax, ecx
1000b3c7  jl 0x1000b2f1
1000b3cd  cmp ebx, ebp
1000b3cf  jne 0x1000b2e1
1000b3d5  mov ecx, dword ptr [esp + 0x28]
1000b3d9  pop ebx
1000b3da  mov eax, dword ptr [ecx + 0x1a]
1000b3dd  cdq 
1000b3de  sub eax, edx
1000b3e0  sar eax, 1
1000b3e2  sub esi, eax
1000b3e4  mov eax, dword ptr [ecx + 0x22]
1000b3e7  cdq 
1000b3e8  mov dword ptr [ecx + 0x26], esi
1000b3eb  mov esi, dword ptr [esp + 0x2c]
1000b3ef  sub eax, edx
1000b3f1  mov dword ptr [ecx + 0x2a], esi
1000b3f4  mov edx, dword ptr [esp + 0x14]
1000b3f8  sar eax, 1
1000b3fa  sub edx, eax
1000b3fc  mov dword ptr [ecx + 0x2e], edx
1000b3ff  mov eax, dword ptr [esp + 0xc]
1000b403  sub eax, esi
1000b405  mov dword ptr [ecx + 0x1e], eax
1000b408  pop edi
1000b409  pop esi
1000b40a  pop ebp
1000b40b  add esp, 0x1c
1000b40e  ret 
