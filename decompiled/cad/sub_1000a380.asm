1000a380  push ecx
1000a381  mov eax, dword ptr [0x1001bc6c]
1000a386  push ebx
1000a387  push ebp
1000a388  push esi
1000a389  xor ebp, ebp
1000a38b  xor esi, esi
1000a38d  cmp eax, ebp
1000a38f  push edi
1000a390  jle 0x1000a3cd
1000a392  xor eax, eax
1000a394  mov edi, 0xffffff7f
1000a399  lea ecx, [eax + eax*8]
1000a39c  lea edx, [eax + ecx*2]
1000a39f  mov eax, dword ptr [0x1001bc5c]
1000a3a4  lea eax, [eax + edx*8]
1000a3a7  cmp eax, ebp
1000a3a9  je 0x1000a3bf
1000a3ab  mov cx, word ptr [eax]
1000a3ae  push ebp
1000a3af  push ecx
1000a3b0  call 0x10001370
1000a3b5  add esp, 8
1000a3b8  cmp eax, ebp
1000a3ba  je 0x1000a3bf
1000a3bc  and dword ptr [eax + 0x3a], edi
1000a3bf  mov ecx, dword ptr [0x1001bc6c]
1000a3c5  inc esi
1000a3c6  movsx eax, si
1000a3c9  cmp eax, ecx
1000a3cb  jl 0x1000a399
1000a3cd  push ebp
1000a3ce  push ebp
1000a3cf  call 0x10001370
1000a3d4  mov esi, eax
1000a3d6  add esp, 8
1000a3d9  mov eax, dword ptr [esi + 8]
1000a3dc  cmp eax, ebp
1000a3de  je 0x1000a439
1000a3e0  add esi, eax
1000a3e2  mov bl, 8
1000a3e4  mov edi, 0xfffffff7
1000a3e9  test byte ptr [esi + 0x3a], bl
1000a3ec  je 0x1000a42e
1000a3ee  mov dx, word ptr [esi + 6]
1000a3f2  push 3
1000a3f4  push edx
1000a3f5  call 0x10001370
1000a3fa  add esp, 8
1000a3fd  cmp eax, ebp
1000a3ff  je 0x1000a40d
1000a401  mov word ptr [eax + 8], bp
1000a405  mov word ptr [eax + 6], bp
1000a409  mov word ptr [eax + 4], bp
1000a40d  mov eax, dword ptr [esi + 0x3a]
1000a410  push 5
1000a412  and eax, edi
1000a414  mov dword ptr [esi + 0x3a], eax
1000a417  mov ax, word ptr [esi + 6]
1000a41b  push eax
1000a41c  call 0x10007900
1000a421  add esp, 8
1000a424  push 2
1000a426  call 0x100084e0
1000a42b  add esp, 4
1000a42e  mov eax, dword ptr [esi + 0xc]
1000a431  cmp eax, ebp
1000a433  je 0x1000a439
1000a435  add esi, eax
1000a437  jmp 0x1000a3e9
1000a439  mov eax, dword ptr [0x1001bc6c]
1000a43e  mov dword ptr [esp + 0x10], ebp
1000a442  cmp eax, ebp
1000a444  jle 0x1000a4e8
1000a44a  xor eax, eax
1000a44c  lea ecx, [eax + eax*8]
1000a44f  lea edx, [eax + ecx*2]
1000a452  mov eax, dword ptr [0x1001bc5c]
1000a457  lea edi, [eax + edx*8]
1000a45a  cmp edi, ebp
1000a45c  je 0x1000a4ce
1000a45e  mov cx, word ptr [edi]
1000a461  push ebp
1000a462  push ecx
1000a463  call 0x10001370
1000a468  mov edx, dword ptr [eax + 0x3a]
1000a46b  add esp, 8
1000a46e  and edx, 0x68
1000a471  cmp dl, 0x40
1000a474  jne 0x1000a4ce
1000a476  mov bx, word ptr [edi + 2]
1000a47a  push ebp
1000a47b  push ebx
1000a47c  call 0x10001370
1000a481  mov ecx, dword ptr [eax + 8]
1000a484  add esp, 8
1000a487  cmp ecx, ebp
1000a489  je 0x1000a4ce
1000a48b  lea esi, [eax + ecx]
1000a48e  mov ax, word ptr [eax + ecx + 6]
1000a493  cmp ax, word ptr [edi]
1000a496  jne 0x1000a4a1
1000a498  mov eax, dword ptr [esi + 0xc]
1000a49b  cmp eax, ebp
1000a49d  je 0x1000a4ce
1000a49f  add esi, eax
1000a4a1  mov edx, dword ptr [0x1001bc58]
1000a4a7  xor ecx, ecx
1000a4a9  mov cx, word ptr [esi + 6]
1000a4ad  mov eax, dword ptr [edx + ecx*4]
1000a4b0  cmp eax, ebp
1000a4b2  je 0x1000a4b8
1000a4b4  mov word ptr [eax + 2], bp
1000a4b8  push ebp
1000a4b9  push ebp
1000a4ba  call 0x10001370
1000a4bf  add esp, 8
1000a4c2  push eax
1000a4c3  push esi
1000a4c4  call 0x10009c60
1000a4c9  add esp, 8
1000a4cc  jmp 0x1000a47a
1000a4ce  mov eax, dword ptr [esp + 0x10]
1000a4d2  mov ecx, dword ptr [0x1001bc6c]
1000a4d8  inc eax
1000a4d9  mov dword ptr [esp + 0x10], eax
1000a4dd  movsx eax, ax
1000a4e0  cmp eax, ecx
1000a4e2  jl 0x1000a44c
1000a4e8  pop edi
1000a4e9  mov dword ptr [0x1001bc78], ebp
1000a4ef  pop esi
1000a4f0  pop ebp
1000a4f1  pop ebx
1000a4f2  pop ecx
1000a4f3  ret 
