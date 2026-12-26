100094b0  push esi
100094b1  mov esi, dword ptr [esp + 8]
100094b5  cmp word ptr [esi + 6], 0
100094ba  jne 0x1000955d
100094c0  mov eax, dword ptr [0x1001bbf0]
100094c5  test eax, eax
100094c7  jne 0x100094d9
100094c9  mov eax, dword ptr [0x1003d1f0]
100094ce  mov ecx, dword ptr [eax + 0x360]
100094d4  mov word ptr [ecx], 0
100094d9  mov edx, dword ptr [0x1003d1f0]
100094df  mov eax, dword ptr [edx + 0x6a0]
100094e5  call dword ptr [eax + 0x308]
100094eb  push 0x41
100094ed  call 0x100013d0
100094f2  mov ax, word ptr [eax]
100094f5  add esp, 4
100094f8  test ax, ax
100094fb  mov word ptr [0x1001b84c], ax
10009501  je 0x10009512
10009503  push 0
10009505  push eax
10009506  call 0x10001370
1000950b  add esp, 8
1000950e  test eax, eax
10009510  jne 0x1000951b
10009512  mov word ptr [0x1001b84c], 0xffff
1000951b  mov ecx, dword ptr [0x1003d1f0]
10009521  mov edx, dword ptr [ecx + 0x6a0]
10009527  call dword ptr [edx + 0x2c8]
1000952d  push 0x41
1000952f  call 0x100013d0
10009534  mov ax, word ptr [eax]
10009537  add esp, 4
1000953a  test ax, ax
1000953d  mov word ptr [0x1001b850], ax
10009543  je 0x10009554
10009545  push 0
10009547  push eax
10009548  call 0x10001370
1000954d  add esp, 8
10009550  test eax, eax
10009552  jne 0x1000955d
10009554  mov word ptr [0x1001b850], 0xffff
1000955d  mov ax, word ptr [esi + 6]
10009561  cmp ax, word ptr [0x1001b84c]
10009568  je 0x100095e4
1000956a  cmp ax, word ptr [0x1001b850]
10009571  je 0x100095e4
10009573  push 0x15
10009575  push eax
10009576  call 0x10001370
1000957b  add esp, 8
1000957e  test eax, eax
10009580  je 0x10009594
10009582  mov ecx, dword ptr [eax + 4]
10009585  mov dword ptr [esi + 0x26], ecx
10009588  mov edx, dword ptr [eax + 8]
1000958b  mov dword ptr [esi + 0x2a], edx
1000958e  mov eax, dword ptr [eax + 0xc]
10009591  mov dword ptr [esi + 0x2e], eax
10009594  mov cx, word ptr [esi + 6]
10009598  push 3
1000959a  push ecx
1000959b  call 0x10001370
100095a0  add esp, 8
100095a3  test eax, eax
100095a5  je 0x100095bf
100095a7  mov dx, word ptr [eax + 0xa]
100095ab  mov cx, word ptr [eax + 0xc]
100095af  mov word ptr [eax + 4], dx
100095b3  mov dx, word ptr [eax + 0xe]
100095b7  mov word ptr [eax + 6], cx
100095bb  mov word ptr [eax + 8], dx
100095bf  mov ax, word ptr [esi + 6]
100095c3  push 0xf
100095c5  push eax
100095c6  call 0x10001370
100095cb  add esp, 8
100095ce  test eax, eax
100095d0  je 0x100095e4
100095d2  mov ecx, dword ptr [eax + 4]
100095d5  mov dword ptr [esi + 0x1a], ecx
100095d8  mov edx, dword ptr [eax + 8]
100095db  mov dword ptr [esi + 0x1e], edx
100095de  mov eax, dword ptr [eax + 0xc]
100095e1  mov dword ptr [esi + 0x22], eax
100095e4  mov eax, dword ptr [esi + 8]
100095e7  test eax, eax
100095e9  je 0x100095f6
100095eb  add eax, esi
100095ed  push eax
100095ee  call 0x100094b0
100095f3  add esp, 4
100095f6  mov eax, dword ptr [esi + 0xc]
100095f9  add esi, eax
100095fb  test eax, eax
100095fd  jne 0x1000955d
10009603  pop esi
10009604  ret 
