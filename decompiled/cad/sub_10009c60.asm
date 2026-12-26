10009c60  sub esp, 0x18
10009c63  push ebx
10009c64  push esi
10009c65  mov esi, dword ptr [esp + 0x24]
10009c69  lea eax, [esp + 0x24]
10009c6d  push edi
10009c6e  lea ecx, [esp + 0x28]
10009c72  push eax
10009c73  mov ax, word ptr [esi + 6]
10009c77  lea edx, [esp + 0x2c]
10009c7b  xor edi, edi
10009c7d  push ecx
10009c7e  push edx
10009c7f  push edi
10009c80  lea ecx, [esp + 0x24]
10009c84  push eax
10009c85  lea edx, [esp + 0x24]
10009c89  push ecx
10009c8a  lea eax, [esp + 0x24]
10009c8e  push edx
10009c8f  push eax
10009c90  mov dword ptr [esp + 0x40], edi
10009c94  mov dword ptr [esp + 0x3c], edi
10009c98  mov dword ptr [esp + 0x38], edi
10009c9c  mov dword ptr [esp + 0x34], edi
10009ca0  mov dword ptr [esp + 0x30], edi
10009ca4  mov dword ptr [esp + 0x2c], edi
10009ca8  call 0x10001260
10009cad  mov ecx, dword ptr [esp + 0x4c]
10009cb1  add esp, 0x20
10009cb4  push ecx
10009cb5  push esi
10009cb6  call 0x10018080
10009cbb  add esp, 8
10009cbe  lea edx, [esp + 0x28]
10009cc2  lea eax, [esp + 0x28]
10009cc6  lea ecx, [esp + 0x28]
10009cca  push edx
10009ccb  mov dx, word ptr [esi + 6]
10009ccf  push eax
10009cd0  push ecx
10009cd1  push edi
10009cd2  lea eax, [esp + 0x30]
10009cd6  push edx
10009cd7  lea ecx, [esp + 0x30]
10009cdb  push eax
10009cdc  lea edx, [esp + 0x30]
10009ce0  push ecx
10009ce1  push edx
10009ce2  call 0x10001260
10009ce7  mov eax, dword ptr [esp + 0x2c]
10009ceb  mov ebx, dword ptr [esp + 0x38]
10009cef  mov ecx, dword ptr [esp + 0x30]
10009cf3  mov edx, dword ptr [esp + 0x3c]
10009cf7  sub eax, ebx
10009cf9  mov ebx, dword ptr [esp + 0x40]
10009cfd  sub ecx, edx
10009cff  mov edx, dword ptr [esp + 0x34]
10009d03  sub edx, ebx
10009d05  mov ebx, dword ptr [esi + 0x26]
10009d08  mov dword ptr [esp + 0x2c], eax
10009d0c  add ebx, eax
10009d0e  mov eax, dword ptr [esi + 0x2a]
10009d11  add esp, 0x20
10009d14  add eax, ecx
10009d16  mov dword ptr [esp + 0x10], ecx
10009d1a  mov ecx, dword ptr [esi + 0x2e]
10009d1d  mov dword ptr [esi + 0x2a], eax
10009d20  mov ax, word ptr [esi + 6]
10009d24  add ecx, edx
10009d26  push 0x15
10009d28  push eax
10009d29  mov dword ptr [esp + 0x1c], edx
10009d2d  mov dword ptr [esi + 0x26], ebx
10009d30  mov dword ptr [esi + 0x2e], ecx
10009d33  call 0x10001370
10009d38  add esp, 8
10009d3b  cmp eax, edi
10009d3d  je 0x10009d63
10009d3f  mov ecx, dword ptr [esp + 0xc]
10009d43  mov edi, dword ptr [eax + 4]
10009d46  mov esi, dword ptr [eax + 8]
10009d49  add edi, ecx
10009d4b  mov dword ptr [eax + 4], edi
10009d4e  mov edx, dword ptr [esp + 0x10]
10009d52  add esi, edx
10009d54  mov edx, dword ptr [eax + 0xc]
10009d57  mov dword ptr [eax + 8], esi
10009d5a  mov ecx, dword ptr [esp + 0x14]
10009d5e  add edx, ecx
10009d60  mov dword ptr [eax + 0xc], edx
10009d63  pop edi
10009d64  pop esi
10009d65  pop ebx
10009d66  add esp, 0x18
10009d69  ret 
