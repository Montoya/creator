10003af0  sub esp, 0x10
10003af3  mov dword ptr [0x1001bbf0], 1
10003afd  push ebx
10003afe  push esi
10003aff  push edi
10003b00  push 1
10003b02  call 0x10001240
10003b07  add esp, 4
10003b0a  mov edi, eax
10003b0c  push edi
10003b0d  call 0x10004b70
10003b12  add esp, 4
10003b15  xor ebx, ebx
10003b17  push eax
10003b18  push ebx
10003b19  call 0x10001220
10003b1e  add esp, 8
10003b21  push ebx
10003b22  push edi
10003b23  call 0x10001370
10003b28  mov esi, eax
10003b2a  add esp, 8
10003b2d  cmp esi, ebx
10003b2f  je 0x10003b6d
10003b31  mov ax, word ptr [0x1001bca0]
10003b37  push ebx
10003b38  push eax
10003b39  call 0x10001370
10003b3e  add esp, 8
10003b41  cmp eax, ebx
10003b43  je 0x10003b6d
10003b45  push eax
10003b46  push esi
10003b47  call 0x10018080
10003b4c  mov ecx, dword ptr [esi + 0x26]
10003b4f  add esp, 8
10003b52  mov dword ptr [esp + 0xe], ecx
10003b56  mov edx, dword ptr [esi + 0x2a]
10003b59  mov dword ptr [esp + 0x12], edx
10003b5d  mov eax, dword ptr [esi + 0x2e]
10003b60  mov dword ptr [esp + 0x16], eax
10003b64  mov dword ptr [esi + 0x2e], ebx
10003b67  mov dword ptr [esi + 0x2a], ebx
10003b6a  mov dword ptr [esi + 0x26], ebx
10003b6d  lea ecx, [esp + 0xc]
10003b71  mov word ptr [esp + 0xc], di
10003b76  push ecx
10003b77  push 0xe
10003b79  push 5
10003b7b  call 0x10019510
10003b80  add esp, 0xc
10003b83  mov dword ptr [0x1001bbf0], ebx
10003b89  pop edi
10003b8a  pop esi
10003b8b  pop ebx
10003b8c  add esp, 0x10
10003b8f  ret 
