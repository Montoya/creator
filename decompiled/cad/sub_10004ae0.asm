10004ae0  push ebx
10004ae1  push ebp
10004ae2  mov ebp, dword ptr [esp + 0x14]
10004ae6  push esi
10004ae7  mov esi, dword ptr [esp + 0x10]
10004aeb  push edi
10004aec  mov edi, dword ptr [esp + 0x18]
10004af0  mov bl, 8
10004af2  mov eax, dword ptr [esi + 0x3a]
10004af5  test bl, al
10004af7  je 0x10004afd
10004af9  mov ebp, edi
10004afb  xor edi, edi
10004afd  test al, 2
10004aff  je 0x10004b35
10004b01  and eax, 1
10004b04  push eax
10004b05  mov ax, word ptr [esi + 6]
10004b09  push eax
10004b0a  call 0x10004610
10004b0f  mov edx, dword ptr [0x1001bc58]
10004b15  xor ecx, ecx
10004b17  mov cx, word ptr [esi + 6]
10004b1b  add esp, 8
10004b1e  mov eax, dword ptr [edx + ecx*4]
10004b21  test eax, eax
10004b23  je 0x10004b35
10004b25  test byte ptr [esi + 0x3a], 0x80
10004b29  je 0x10004b31
10004b2b  mov word ptr [eax + 2], bp
10004b2f  jmp 0x10004b35
10004b31  mov word ptr [eax + 2], di
10004b35  mov ecx, dword ptr [esi + 8]
10004b38  test ecx, ecx
10004b3a  je 0x10004b5a
10004b3c  mov edx, dword ptr [esi + 0x3a]
10004b3f  mov eax, edi
10004b41  and edx, 7
10004b44  cmp dl, 6
10004b47  jne 0x10004b4d
10004b49  mov ax, word ptr [esi + 6]
10004b4d  push ebp
10004b4e  add ecx, esi
10004b50  push eax
10004b51  push ecx
10004b52  call 0x10004ae0
10004b57  add esp, 0xc
10004b5a  test byte ptr [esi + 0x3a], bl
10004b5d  je 0x10004b61
10004b5f  mov edi, ebp
10004b61  mov eax, dword ptr [esi + 0xc]
10004b64  add esi, eax
10004b66  test eax, eax
10004b68  jne 0x10004af2
10004b6a  pop edi
10004b6b  pop esi
10004b6c  pop ebp
10004b6d  pop ebx
10004b6e  ret 
