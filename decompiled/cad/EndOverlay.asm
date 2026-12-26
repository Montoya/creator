10003450  mov eax, dword ptr [0x1001bbf4]
10003455  test eax, eax
10003457  je 0x10003467
10003459  push 2
1000345b  push 0
1000345d  push 1
1000345f  push 0x11
10003461  call dword ptr [0x1001a0b4]
10003467  mov eax, dword ptr [0x1003d1f0]
1000346c  mov ecx, dword ptr [eax + 0x2a0]
10003472  mov al, byte ptr [ecx + 0xf]
10003475  test al, al
10003477  jne 0x1000347e
10003479  call 0x10003320
1000347e  jmp 0x100179a0
100179a0  mov eax, dword ptr [0x1003b9e0]
100179a5  push ebx
100179a6  push ebp
100179a7  push esi
100179a8  push edi
100179a9  xor edi, edi
100179ab  xor ebp, ebp
100179ad  cmp eax, edi
100179af  je 0x10017a42
100179b5  test byte ptr [0x1003b9e4], 6
100179bc  je 0x10017a42
100179c2  mov eax, dword ptr [0x1003b9c4]
100179c7  push edi
100179c8  mov cx, word ptr [eax]
100179cb  push ecx
100179cc  call 0x10001370
100179d1  add esp, 8
100179d4  cmp eax, edi
100179d6  je 0x100179db
100179d8  mov ebp, dword ptr [eax + 0x10]
100179db  mov eax, dword ptr [0x1003b9dc]
100179e0  xor ebx, ebx
100179e2  cmp eax, edi
100179e4  jle 0x10017a42
100179e6  mov edx, dword ptr [0x1003b9d4]
100179ec  push edi
100179ed  mov ax, word ptr [edx + ebx*2]
100179f1  push eax
100179f2  call 0x10001370
100179f7  mov esi, eax
100179f9  add esp, 8
100179fc  cmp esi, edi
100179fe  je 0x10017a38
10017a00  push ebp
10017a01  push esi
10017a02  call 0x10018080
10017a07  mov dword ptr [esi + 0x2e], edi
10017a0a  mov dword ptr [esi + 0x2a], edi
10017a0d  mov dword ptr [esi + 0x26], edi
10017a10  mov ecx, dword ptr [0x1001b6d8]
10017a16  mov dword ptr [esi + 0x22], ecx
10017a19  mov edx, dword ptr [0x1001b6d8]
10017a1f  mov dword ptr [esi + 0x1a], edx
10017a22  mov eax, dword ptr [0x1001b6dc]
10017a27  mov dword ptr [esi + 0x1e], eax
10017a2a  mov eax, dword ptr [esi + 0x3e]
10017a2d  add esp, 8
10017a30  or eax, 0x80000000
10017a35  mov dword ptr [esi + 0x3e], eax
10017a38  mov eax, dword ptr [0x1003b9dc]
10017a3d  inc ebx
10017a3e  cmp ebx, eax
10017a40  jl 0x100179e6
10017a42  pop edi
10017a43  pop esi
10017a44  pop ebp
10017a45  pop ebx
10017a46  ret 
