10016df0  mov eax, dword ptr [0x1003b9b0]
10016df5  push ebx
10016df6  mov ebx, dword ptr [esp + 8]
10016dfa  push ebp
10016dfb  push esi
10016dfc  push edi
10016dfd  xor edi, edi
10016dff  test eax, eax
10016e01  jle 0x10016e48
10016e03  mov edx, 0x1003ba64
10016e08  cmp word ptr [edx - 4], bx
10016e0c  jne 0x10016e3b
10016e0e  mov eax, dword ptr [edx]
10016e10  mov esi, dword ptr [0x1003b9ac]
10016e16  mov ecx, eax
10016e18  shl ecx, 4
10016e1b  add ecx, eax
10016e1d  lea esi, [esi + ecx*4]
10016e20  mov ecx, dword ptr [edx + 4]
10016e23  sub ecx, eax
10016e25  test ecx, ecx
10016e27  jle 0x10016e35
10016e29  lea eax, [esi + 2]
10016e2c  or byte ptr [eax], 6
10016e2f  add eax, 0x44
10016e32  dec ecx
10016e33  jne 0x10016e2c
10016e35  mov word ptr [edx - 4], 0xffff
10016e3b  mov eax, dword ptr [0x1003b9b0]
10016e40  inc edi
10016e41  add edx, 0x24
10016e44  cmp edi, eax
10016e46  jl 0x10016e08
10016e48  push 0
10016e4a  push ebx
10016e4b  call 0x10001370
10016e50  mov ebp, eax
10016e52  add esp, 8
10016e55  mov edx, dword ptr [ebp + 0x3a]
10016e58  and edx, 7
10016e5b  cmp dl, 6
10016e5e  jne 0x10016ed2
10016e60  mov ecx, dword ptr [ebp + 8]
10016e63  test ecx, ecx
10016e65  je 0x10016ed2
10016e67  mov ebx, dword ptr [0x1003b9b0]
10016e6d  add ebp, ecx
10016e6f  mov ax, word ptr [ebp + 6]
10016e73  mov word ptr [esp + 0x14], ax
10016e78  xor eax, eax
10016e7a  test ebx, ebx
10016e7c  jle 0x10016ec9
10016e7e  mov esi, 0x1003ba64
10016e83  mov cx, word ptr [esp + 0x14]
10016e88  cmp word ptr [esi - 4], cx
10016e8c  jne 0x10016ec1
10016e8e  mov ecx, dword ptr [esi]
10016e90  mov edi, dword ptr [0x1003b9ac]
10016e96  mov edx, ecx
10016e98  shl edx, 4
10016e9b  add edx, ecx
10016e9d  lea edi, [edi + edx*4]
10016ea0  mov edx, dword ptr [esi + 4]
10016ea3  sub edx, ecx
10016ea5  test edx, edx
10016ea7  jle 0x10016ebb
10016ea9  lea ecx, [edi + 2]
10016eac  or byte ptr [ecx], 6
10016eaf  add ecx, 0x44
10016eb2  dec edx
10016eb3  jne 0x10016eac
10016eb5  mov ebx, dword ptr [0x1003b9b0]
10016ebb  mov word ptr [esi - 4], 0xffff
10016ec1  inc eax
10016ec2  add esi, 0x24
10016ec5  cmp eax, ebx
10016ec7  jl 0x10016e83
10016ec9  mov ecx, dword ptr [ebp + 0xc]
10016ecc  add ebp, ecx
10016ece  test ecx, ecx
10016ed0  jne 0x10016e6f
10016ed2  pop edi
10016ed3  pop esi
10016ed4  pop ebp
10016ed5  pop ebx
10016ed6  ret 
