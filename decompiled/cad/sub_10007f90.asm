10007f90  mov eax, dword ptr [esp + 4]
10007f94  mov ecx, dword ptr [0x1001bc78]
10007f9a  push ebp
10007f9b  mov ebp, eax
10007f9d  movsx eax, ax
10007fa0  cmp eax, ecx
10007fa2  jge 0x10008099
10007fa8  push edi
10007fa9  push esi
10007faa  push ebx
10007fab  mov ecx, dword ptr [0x1001bc80]
10007fb1  mov edx, dword ptr [ecx + eax*4]
10007fb4  mov eax, dword ptr [0x1001bc58]
10007fb9  mov eax, dword ptr [eax + edx*4]
10007fbc  lea edi, [eax + 2]
10007fbf  mov ax, word ptr [eax + 2]
10007fc3  test ax, ax
10007fc6  je 0x10008084
10007fcc  push 0
10007fce  push eax
10007fcf  call 0x10001370
10007fd4  mov ecx, dword ptr [eax + 0x3a]
10007fd7  add esp, 8
10007fda  and ecx, 7
10007fdd  cmp cl, 6
10007fe0  jne 0x10008084
10007fe6  mov dx, word ptr [edi]
10007fe9  push 0
10007feb  push edx
10007fec  call 0x10001370
10007ff1  mov esi, eax
10007ff3  add esp, 8
10007ff6  mov ebx, esi
10007ff8  mov eax, dword ptr [esi + 0x3a]
10007ffb  and eax, 7
10007ffe  cmp al, 2
10008000  je 0x10008017
10008002  mov eax, dword ptr [esi + 8]
10008005  test eax, eax
10008007  je 0x10008017
10008009  mov ecx, dword ptr [esi + eax + 0x3a]
1000800d  add esi, eax
1000800f  and ecx, 7
10008012  cmp cl, 2
10008015  jne 0x10008002
10008017  mov edx, dword ptr [esi + 0x3a]
1000801a  and edx, 7
1000801d  cmp dl, 2
10008020  jne 0x10008031
10008022  xor eax, eax
10008024  mov ax, word ptr [esi + 6]
10008028  push eax
10008029  call 0x100080a0
1000802e  add esp, 4
10008031  cmp esi, ebx
10008033  je 0x10008066
10008035  mov eax, dword ptr [esi + 0xc]
10008038  test eax, eax
1000803a  je 0x10008061
1000803c  mov ecx, dword ptr [esi + eax + 0x3a]
10008040  add esi, eax
10008042  and ecx, 7
10008045  cmp cl, 2
10008048  je 0x10008017
1000804a  mov eax, dword ptr [esi + 8]
1000804d  test eax, eax
1000804f  je 0x10008017
10008051  mov edx, dword ptr [esi + eax + 0x3a]
10008055  add esi, eax
10008057  and edx, 7
1000805a  cmp dl, 2
1000805d  jne 0x1000804a
1000805f  jmp 0x10008017
10008061  mov esi, dword ptr [esi + 0x10]
10008064  jmp 0x10008017
10008066  mov ecx, dword ptr [0x1001bc58]
1000806c  xor eax, eax
1000806e  mov ax, word ptr [edi]
10008071  mov eax, dword ptr [ecx + eax*4]
10008074  lea edi, [eax + 2]
10008077  mov ax, word ptr [eax + 2]
1000807b  test ax, ax
1000807e  jne 0x10007fcc
10008084  mov ecx, dword ptr [0x1001bc78]
1000808a  inc ebp
1000808b  movsx eax, bp
1000808e  cmp eax, ecx
10008090  jl 0x10007fab
10008096  pop ebx
10008097  pop esi
10008098  pop edi
10008099  pop ebp
1000809a  ret 
