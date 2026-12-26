10004ca0  sub esp, 0x2c
10004ca3  push ebx
10004ca4  push ebp
10004ca5  push esi
10004ca6  push edi
10004ca7  mov edi, dword ptr [esp + 0x44]
10004cab  test edi, edi
10004cad  jle 0x10004f5e
10004cb3  mov eax, dword ptr [esp + 0x40]
10004cb7  test ax, ax
10004cba  jbe 0x10004f5e
10004cc0  push 0
10004cc2  push eax
10004cc3  call 0x10001370
10004cc8  mov esi, eax
10004cca  add esp, 8
10004ccd  test esi, esi
10004ccf  jne 0x10004cdc
10004cd1  or eax, 0xffffffff
10004cd4  pop edi
10004cd5  pop esi
10004cd6  pop ebp
10004cd7  pop ebx
10004cd8  add esp, 0x2c
10004cdb  ret 
10004cdc  mov dword ptr [esp + 0x20], edi
10004ce0  mov eax, dword ptr [esi + 0x26]
10004ce3  mov dword ptr [esp + 0x24], eax
10004ce7  mov ecx, dword ptr [esi + 0x2a]
10004cea  mov dword ptr [esp + 0x28], ecx
10004cee  mov edx, dword ptr [esi + 0x2e]
10004cf1  mov ecx, dword ptr [0x1001b6d0]
10004cf7  mov dword ptr [esp + 0x2c], edx
10004cfb  mov eax, dword ptr [esi + 0x1a]
10004cfe  xor ebp, ebp
10004d00  cdq 
10004d01  idiv ecx
10004d03  mov dword ptr [esp + 0x14], ebp
10004d07  mov dword ptr [esp + 0x10], ebp
10004d0b  test al, 1
10004d0d  je 0x10004d1a
10004d0f  mov eax, ecx
10004d11  cdq 
10004d12  sub eax, edx
10004d14  sar eax, 1
10004d16  mov dword ptr [esp + 0x10], eax
10004d1a  mov eax, dword ptr [esi + 0x22]
10004d1d  cdq 
10004d1e  idiv ecx
10004d20  test al, 1
10004d22  je 0x10004d31
10004d24  mov eax, ecx
10004d26  cdq 
10004d27  sub eax, edx
10004d29  sar eax, 1
10004d2b  mov dword ptr [esp + 0x14], eax
10004d2f  mov ebp, eax
10004d31  mov ax, word ptr [esi + 6]
10004d35  push 3
10004d37  push eax
10004d38  mov dword ptr [esp + 0x20], ecx
10004d3c  mov edi, esi
10004d3e  call 0x10001370
10004d43  add esp, 8
10004d46  test eax, eax
10004d48  jne 0x10004d68
10004d4a  mov ecx, dword ptr [edi + 8]
10004d4d  test ecx, ecx
10004d4f  je 0x10004d66
10004d51  add edi, ecx
10004d53  push 3
10004d55  mov cx, word ptr [edi + 6]
10004d59  push ecx
10004d5a  call 0x10001370
10004d5f  add esp, 8
10004d62  test eax, eax
10004d64  je 0x10004d4a
10004d66  test eax, eax
10004d68  mov ebx, dword ptr [0x1001b6d0]
10004d6e  je 0x10004dc0
10004d70  mov ax, word ptr [eax + 6]
10004d74  and eax, 0xc000
10004d79  cmp eax, 0x4000
10004d7e  je 0x10004db2
10004d80  cmp eax, 0x8000
10004d85  je 0x10004da2
10004d87  cmp eax, 0xc000
10004d8c  jne 0x10004dc0
10004d8e  mov edx, dword ptr [esp + 0x10]
10004d92  mov eax, ebx
10004d94  neg eax
10004d96  neg edx
10004d98  mov dword ptr [esp + 0x18], eax
10004d9c  mov dword ptr [esp + 0x10], edx
10004da0  jmp 0x10004dc0
10004da2  mov eax, dword ptr [esp + 0x10]
10004da6  mov dword ptr [esp + 0x18], ebx
10004daa  neg eax
10004dac  mov dword ptr [esp + 0x10], eax
10004db0  jmp 0x10004dba
10004db2  mov eax, ebx
10004db4  neg eax
10004db6  mov dword ptr [esp + 0x18], eax
10004dba  neg ebp
10004dbc  mov dword ptr [esp + 0x14], ebp
10004dc0  mov eax, dword ptr [esi + 0x1a]
10004dc3  mov ecx, dword ptr [esi + 0x22]
10004dc6  mov dword ptr [esp + 0x1c], eax
10004dca  cdq 
10004dcb  sub eax, edx
10004dcd  mov ebp, eax
10004dcf  mov eax, dword ptr [esp + 0x10]
10004dd3  sar ebp, 1
10004dd5  add ebp, eax
10004dd7  mov eax, ecx
10004dd9  cdq 
10004dda  sub eax, edx
10004ddc  mov edx, dword ptr [esp + 0x14]
10004de0  mov edi, eax
10004de2  mov eax, ebp
10004de4  sar edi, 1
10004de6  add edi, edx
10004de8  cdq 
10004de9  idiv ebx
10004deb  mov eax, edi
10004ded  sub ebp, edx
10004def  cdq 
10004df0  idiv ebx
10004df2  mov eax, dword ptr [esi + 0x2e]
10004df5  mov dword ptr [esp + 0x10], ebp
10004df9  sub edi, edx
10004dfb  mov edx, dword ptr [esi + 0x26]
10004dfe  mov dword ptr [esp + 0x14], edi
10004e02  add edi, eax
10004e04  mov eax, edi
10004e06  add ebp, edx
10004e08  cdq 
10004e09  idiv ebx
10004e0b  mov ebx, eax
10004e0d  mov eax, ebp
10004e0f  cdq 
10004e10  idiv dword ptr [0x1001b6d0]
10004e16  xor ebx, eax
10004e18  test bl, 1
10004e1b  je 0x10004e2f
10004e1d  mov eax, dword ptr [esp + 0x18]
10004e21  mov edx, dword ptr [esp + 0x14]
10004e25  add edi, eax
10004e27  add edx, eax
10004e29  mov dword ptr [esp + 0x14], edx
10004e2d  jmp 0x10004e33
10004e2f  mov edx, dword ptr [esp + 0x14]
10004e33  mov ebx, dword ptr [esp + 0x44]
10004e37  mov eax, ebx
10004e39  and eax, 3
10004e3c  dec eax
10004e3d  je 0x10004e69
10004e3f  dec eax
10004e40  je 0x10004e55
10004e42  dec eax
10004e43  jne 0x10004e77
10004e45  mov eax, dword ptr [esp + 0x1c]
10004e49  mov ecx, edx
10004e4b  sub eax, dword ptr [esp + 0x10]
10004e4f  mov dword ptr [esp + 0x14], eax
10004e53  jmp 0x10004e73
10004e55  mov eax, dword ptr [esp + 0x1c]
10004e59  sub eax, dword ptr [esp + 0x10]
10004e5d  sub ecx, edx
10004e5f  mov dword ptr [esp + 0x14], ecx
10004e63  mov dword ptr [esp + 0x10], eax
10004e67  jmp 0x10004e77
10004e69  sub ecx, edx
10004e6b  mov edx, dword ptr [esp + 0x10]
10004e6f  mov dword ptr [esp + 0x14], edx
10004e73  mov dword ptr [esp + 0x10], ecx
10004e77  mov eax, dword ptr [esi + 0x3a]
10004e7a  and eax, 7
10004e7d  cmp al, 2
10004e7f  jne 0x10004e95
10004e81  push ebx
10004e82  mov ebx, dword ptr [esp + 0x44]
10004e86  push ebx
10004e87  call 0x10005060
10004e8c  add esp, 8
10004e8f  mov dword ptr [esp + 0x40], eax
10004e93  jmp 0x10004eed
10004e95  mov dword ptr [esp + 0x44], ebx
10004e99  mov ebx, dword ptr [esp + 0x40]
10004e9d  mov eax, dword ptr [esi + 8]
10004ea0  test eax, eax
10004ea2  je 0x10004eb0
10004ea4  lea ecx, [esi + eax]
10004ea7  push ecx
10004ea8  call 0x10004f70
10004ead  add esp, 4
10004eb0  mov eax, dword ptr [esi + 0x1a]
10004eb3  mov edx, dword ptr [esi + 0x22]
10004eb6  push 3
10004eb8  push ebx
10004eb9  mov dword ptr [esi + 0x1a], edx
10004ebc  mov dword ptr [esi + 0x22], eax
10004ebf  call 0x10001370
10004ec4  add esp, 8
10004ec7  test eax, eax
10004ec9  je 0x10004eda
10004ecb  mov edx, dword ptr [esi + 0x1a]
10004ece  mov ecx, dword ptr [eax + 0x12]
10004ed1  sub edx, dword ptr [eax + 0x1a]
10004ed4  mov dword ptr [eax + 0x1a], ecx
10004ed7  mov dword ptr [eax + 0x12], edx
10004eda  mov eax, dword ptr [esp + 0x44]
10004ede  dec eax
10004edf  mov dword ptr [esp + 0x44], eax
10004ee3  jne 0x10004e9d
10004ee5  mov dword ptr [esp + 0x40], 0
10004eed  mov eax, dword ptr [esi + 0x26]
10004ef0  mov ecx, dword ptr [esi + 0x2e]
10004ef3  mov edx, dword ptr [esp + 0x10]
10004ef7  mov dword ptr [esp + 0x44], eax
10004efb  mov dword ptr [esp + 0x44], ecx
10004eff  mov ecx, dword ptr [esp + 0x14]
10004f03  sub ebp, edx
10004f05  sub edi, ecx
10004f07  mov dword ptr [esi + 0x26], ebp
10004f0a  mov dword ptr [esi + 0x2e], edi
10004f0d  mov dword ptr [esp + 0x30], ebp
10004f11  mov edx, dword ptr [esi + 0x2a]
10004f14  lea ecx, [esp + 0x20]
10004f18  mov dword ptr [esp + 0x34], edx
10004f1c  mov eax, dword ptr [esi + 0x2e]
10004f1f  push ecx
10004f20  push 0x1c
10004f22  push 7
10004f24  mov dword ptr [esp + 0x44], eax
10004f28  call 0x10019510
10004f2d  mov edx, dword ptr [esi + 0x3a]
10004f30  add esp, 0xc
10004f33  and edx, 7
10004f36  cmp dl, 6
10004f39  jne 0x10004f52
10004f3b  mov eax, dword ptr [0x1001bc58]
10004f40  and ebx, 0xffff
10004f46  mov ecx, dword ptr [eax + ebx*4]
10004f49  push ecx
10004f4a  call 0x10009170
10004f4f  add esp, 4
10004f52  mov eax, dword ptr [esp + 0x40]
10004f56  pop edi
10004f57  pop esi
10004f58  pop ebp
10004f59  pop ebx
10004f5a  add esp, 0x2c
10004f5d  ret 
10004f5e  pop edi
10004f5f  pop esi
10004f60  pop ebp
10004f61  xor eax, eax
10004f63  pop ebx
10004f64  add esp, 0x2c
10004f67  ret 
