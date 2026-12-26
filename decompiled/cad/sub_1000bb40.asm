1000bb40  push ecx
1000bb41  mov eax, dword ptr [esp + 8]
1000bb45  push ebx
1000bb46  push esi
1000bb47  push edi
1000bb48  mov cx, word ptr [eax + 6]
1000bb4c  push 0x20
1000bb4e  push ecx
1000bb4f  call 0x10001370
1000bb54  add esp, 8
1000bb57  mov dword ptr [esp + 0xc], eax
1000bb5b  test eax, eax
1000bb5d  je 0x1000bc1c
1000bb63  mov ebx, dword ptr [esp + 0x18]
1000bb67  xor edx, edx
1000bb69  mov dl, byte ptr [ebx + 6]
1000bb6c  mov edi, edx
1000bb6e  shr edi, 3
1000bb71  sub edi, 2
1000bb74  js 0x1000bc1c
1000bb7a  cmp word ptr [eax + 4], 0
1000bb7f  lea esi, [eax + 8]
1000bb82  mov dword ptr [esp + 0x14], 0
1000bb8a  jbe 0x1000bc1c
1000bb90  push ebp
1000bb91  mov ax, word ptr [esi + 4]
1000bb95  mov ecx, eax
1000bb97  and ecx, 0xfff
1000bb9d  cmp cx, 0x79
1000bba1  jg 0x1000bbf6
1000bba3  cmp edi, 0xf
1000bba6  jl 0x1000bbad
1000bba8  or ah, 0x70
1000bbab  jmp 0x1000bbf2
1000bbad  and eax, 0xfff
1000bbb2  mov ebp, 0x14
1000bbb7  dec eax
1000bbb8  mov ecx, eax
1000bbba  cdq 
1000bbbb  idiv ebp
1000bbbd  mov eax, 1
1000bbc2  sub eax, edx
1000bbc4  add ecx, eax
1000bbc6  cmp ecx, 0x15
1000bbc9  je 0x1000bbda
1000bbcb  cmp ecx, 0x29
1000bbce  je 0x1000bbda
1000bbd0  mov ecx, dword ptr [ebx + 0xc]
1000bbd3  mov ecx, dword ptr [ecx*4 + 0x1001b858]
1000bbda  lea eax, [edi + ecx]
1000bbdd  mov word ptr [esi + 4], ax
1000bbe1  mov ecx, dword ptr [ebx + 0x84]
1000bbe7  test ecx, 0x4000000
1000bbed  je 0x1000bbf6
1000bbef  or ah, 0x60
1000bbf2  mov word ptr [esi + 4], ax
1000bbf6  mov eax, dword ptr [esp + 0x18]
1000bbfa  xor edx, edx
1000bbfc  mov dx, word ptr [esi + 2]
1000bc00  xor ecx, ecx
1000bc02  inc eax
1000bc03  lea esi, [esi + edx*8 + 0x14]
1000bc07  mov edx, dword ptr [esp + 0x10]
1000bc0b  mov dword ptr [esp + 0x18], eax
1000bc0f  mov cx, word ptr [edx + 4]
1000bc13  cmp eax, ecx
1000bc15  jl 0x1000bb91
1000bc1b  pop ebp
1000bc1c  pop edi
1000bc1d  pop esi
1000bc1e  pop ebx
1000bc1f  pop ecx
1000bc20  ret 
