10008d10  mov eax, dword ptr [0x1001bc78]
10008d15  sub esp, 8
10008d18  push ebx
10008d19  push ebp
10008d1a  xor ebx, ebx
10008d1c  push esi
10008d1d  test eax, eax
10008d1f  push edi
10008d20  jle 0x10008df9
10008d26  mov esi, dword ptr [esp + 0x10]
10008d2a  mov edi, dword ptr [esp + 0x14]
10008d2e  mov ebp, 0x100
10008d33  mov eax, dword ptr [0x1001bc80]
10008d38  push 0
10008d3a  mov cx, word ptr [eax + ebx*4]
10008d3e  push ecx
10008d3f  call 0x10001370
10008d44  add esp, 8
10008d47  test eax, eax
10008d49  je 0x10008de9
10008d4f  mov ecx, dword ptr [eax + 0x3a]
10008d52  test ch, 6
10008d55  je 0x10008d63
10008d57  test ebp, ecx
10008d59  jne 0x10008d63
10008d5b  mov eax, dword ptr [eax + 0x10]
10008d5e  test dword ptr [eax + 0x3a], ebp
10008d61  je 0x10008d5b
10008d63  test ebx, ebx
10008d65  jne 0x10008d7c
10008d67  mov eax, dword ptr [eax + 0x10]
10008d6a  xor edi, edi
10008d6c  test eax, eax
10008d6e  mov esi, eax
10008d70  je 0x10008de9
10008d72  mov eax, dword ptr [eax + 0x10]
10008d75  inc edi
10008d76  test eax, eax
10008d78  jne 0x10008d72
10008d7a  jmp 0x10008de9
10008d7c  xor ecx, ecx
10008d7e  mov edx, eax
10008d80  test eax, eax
10008d82  je 0x10008d8c
10008d84  mov edx, dword ptr [edx + 0x10]
10008d87  inc ecx
10008d88  test edx, edx
10008d8a  jne 0x10008d84
10008d8c  cmp cx, di
10008d8f  jbe 0x10008db7
10008d91  mov ebp, edi
10008d93  mov edx, ecx
10008d95  and ebp, 0xffff
10008d9b  and edx, 0xffff
10008da1  sub edx, ebp
10008da3  mov eax, dword ptr [eax + 0x10]
10008da6  add ecx, 0xffff
10008dac  dec edx
10008dad  jne 0x10008da3
10008daf  mov ebp, 0x100
10008db4  cmp cx, di
10008db7  jae 0x10008dd5
10008db9  mov edx, edi
10008dbb  and ecx, 0xffff
10008dc1  and edx, 0xffff
10008dc7  sub edx, ecx
10008dc9  mov esi, dword ptr [esi + 0x10]
10008dcc  add edi, 0xffff
10008dd2  dec edx
10008dd3  jne 0x10008dc9
10008dd5  cmp esi, eax
10008dd7  je 0x10008de9
10008dd9  mov eax, dword ptr [eax + 0x10]
10008ddc  mov esi, dword ptr [esi + 0x10]
10008ddf  add edi, 0xffff
10008de5  cmp esi, eax
10008de7  jne 0x10008dd9
10008de9  mov eax, dword ptr [0x1001bc78]
10008dee  inc ebx
10008def  cmp ebx, eax
10008df1  jl 0x10008d33
10008df7  jmp 0x10008dfd
10008df9  mov esi, dword ptr [esp + 0x10]
10008dfd  test esi, esi
10008dff  je 0x10008f21
10008e05  mov di, word ptr [esi + 6]
10008e09  push -1
10008e0b  push 0
10008e0d  push 0x1001b7c8
10008e12  mov dword ptr [esp + 0x20], edi
10008e16  call 0x10001410
10008e1b  add esp, 0xc
10008e1e  mov ebp, eax
10008e20  push 0
10008e22  push ebp
10008e23  call 0x10001370
10008e28  add esp, 8
10008e2b  test eax, eax
10008e2d  je 0x10008f21
10008e33  push 0
10008e35  push edi
10008e36  call 0x10001370
10008e3b  add esp, 8
10008e3e  mov esi, eax
10008e40  push 0
10008e42  push ebp
10008e43  call 0x10001370
10008e48  add esp, 8
10008e4b  push esi
10008e4c  push eax
10008e4d  call 0x10009c60
10008e52  add esp, 8
10008e55  push 0
10008e57  push edi
10008e58  call 0x10001370
10008e5d  add esp, 8
10008e60  mov edi, eax
10008e62  push 0
10008e64  push ebp
10008e65  call 0x10001370
10008e6a  mov ebx, eax
10008e6c  mov eax, dword ptr [0x1001bc78]
10008e71  add esp, 8
10008e74  mov dword ptr [esp + 0x10], 0
10008e7c  test eax, eax
10008e7e  jle 0x10008f0c
10008e84  mov edx, dword ptr [0x1001bc80]
10008e8a  mov eax, dword ptr [esp + 0x10]
10008e8e  push 0
10008e90  mov cx, word ptr [edx + eax*4]
10008e94  push ecx
10008e95  call 0x10001370
10008e9a  mov esi, eax
10008e9c  add esp, 8
10008e9f  test esi, esi
10008ea1  je 0x10008ef5
10008ea3  mov eax, dword ptr [esi + 0x10]
10008ea6  cmp eax, edi
10008ea8  je 0x10008eb3
10008eaa  mov esi, eax
10008eac  mov eax, dword ptr [esi + 0x10]
10008eaf  cmp eax, edi
10008eb1  jne 0x10008eaa
10008eb3  cmp esi, ebx
10008eb5  je 0x10008ef5
10008eb7  push ebx
10008eb8  push esi
10008eb9  call 0x10009c60
10008ebe  mov eax, dword ptr [0x1001bc58]
10008ec3  xor edx, edx
10008ec5  mov dx, word ptr [esi + 6]
10008ec9  add esp, 8
10008ecc  mov eax, dword ptr [eax + edx*4]
10008ecf  test eax, eax
10008ed1  je 0x10008ed7
10008ed3  mov word ptr [eax + 2], bp
10008ed7  mov ecx, dword ptr [esp + 0x14]
10008edb  push 0
10008edd  push ecx
10008ede  call 0x10001370
10008ee3  add esp, 8
10008ee6  mov edi, eax
10008ee8  push 0
10008eea  push ebp
10008eeb  call 0x10001370
10008ef0  add esp, 8
10008ef3  mov ebx, eax
10008ef5  mov eax, dword ptr [esp + 0x10]
10008ef9  mov ecx, dword ptr [0x1001bc78]
10008eff  inc eax
10008f00  cmp eax, ecx
10008f02  mov dword ptr [esp + 0x10], eax
10008f06  jl 0x10008e84
10008f0c  push 1
10008f0e  push ebx
10008f0f  call 0x10018170
10008f14  add esp, 8
10008f17  mov eax, ebx
10008f19  pop edi
10008f1a  pop esi
10008f1b  pop ebp
10008f1c  pop ebx
10008f1d  add esp, 8
10008f20  ret 
10008f21  pop edi
10008f22  pop esi
10008f23  pop ebp
10008f24  xor eax, eax
10008f26  pop ebx
10008f27  add esp, 8
10008f2a  ret 
