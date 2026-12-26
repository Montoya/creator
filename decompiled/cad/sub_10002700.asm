10002700  sub esp, 8
10002703  mov eax, dword ptr [0x1001bbe8]
10002708  push ebp
10002709  xor ebp, ebp
1000270b  cmp eax, ebp
1000270d  mov dword ptr [esp + 8], ebp
10002711  jle 0x10002840
10002717  push edi
10002718  push esi
10002719  push ebx
1000271a  mov dword ptr [esp + 0x10], ebp
1000271e  mov eax, dword ptr [0x1001bbe4]
10002723  mov ecx, dword ptr [esp + 0x10]
10002727  push ebp
10002728  mov dx, word ptr [eax + ecx + 2]
1000272d  lea edi, [eax + ecx]
10002730  push edx
10002731  call 0x10001370
10002736  add esp, 8
10002739  cmp eax, ebp
1000273b  je 0x1000281b
10002741  mov ax, word ptr [edi]
10002744  push ebp
10002745  push eax
10002746  call 0x10001370
1000274b  mov esi, eax
1000274d  add esp, 8
10002750  mov ecx, dword ptr [esi + 0x3a]
10002753  and ecx, 0x100
10002759  cmp ecx, 0x100
1000275f  jne 0x1000276d
10002761  mov dx, word ptr [edi]
10002764  push edx
10002765  call 0x1000b450
1000276a  add esp, 4
1000276d  movsx eax, word ptr [edi]
10002770  mov ecx, dword ptr [0x1001bc58]
10002776  mov ebx, dword ptr [ecx + eax*4]
10002779  cmp ebx, ebp
1000277b  je 0x100027b7
1000277d  mov edx, dword ptr [ebx + 0x1c]
10002780  push 0x15
10002782  mov dword ptr [esi + 0x26], edx
10002785  mov eax, dword ptr [ebx + 0x20]
10002788  mov dword ptr [esi + 0x2a], eax
1000278b  mov ecx, dword ptr [ebx + 0x24]
1000278e  mov dword ptr [esi + 0x2e], ecx
10002791  mov dx, word ptr [edi]
10002794  push edx
10002795  call 0x10001370
1000279a  add esp, 8
1000279d  cmp eax, ebp
1000279f  je 0x100027b3
100027a1  mov ecx, dword ptr [esi + 0x26]
100027a4  mov dword ptr [eax + 4], ecx
100027a7  mov edx, dword ptr [esi + 0x2a]
100027aa  mov dword ptr [eax + 8], edx
100027ad  mov ecx, dword ptr [esi + 0x2e]
100027b0  mov dword ptr [eax + 0xc], ecx
100027b3  mov word ptr [ebx + 2], bp
100027b7  push ebp
100027b8  push ebp
100027b9  call 0x10001370
100027be  add esp, 8
100027c1  push eax
100027c2  push esi
100027c3  call 0x10018080
100027c8  mov ax, word ptr [edi + 2]
100027cc  add esp, 8
100027cf  cmp ax, word ptr [edi]
100027d2  je 0x1000281b
100027d4  push ebp
100027d5  push eax
100027d6  call 0x10001370
100027db  mov esi, eax
100027dd  mov ax, word ptr [0x1001b030]
100027e3  add esp, 8
100027e6  cmp ax, bp
100027e9  jle 0x10002805
100027eb  push ebp
100027ec  push eax
100027ed  call 0x10001370
100027f2  add esp, 8
100027f5  cmp eax, ebp
100027f7  je 0x10002805
100027f9  push eax
100027fa  push esi
100027fb  call 0x10018080
10002800  add esp, 8
10002803  jmp 0x1000281b
10002805  mov dx, word ptr [esi + 6]
10002809  push edx
1000280a  call 0x10001430
1000280f  add esp, 4
10002812  push ebp
10002813  call 0x10001240
10002818  add esp, 4
1000281b  mov eax, dword ptr [esp + 0x14]
1000281f  mov edx, dword ptr [esp + 0x10]
10002823  mov ecx, dword ptr [0x1001bbe8]
10002829  inc eax
1000282a  add edx, 0x20
1000282d  cmp eax, ecx
1000282f  mov dword ptr [esp + 0x14], eax
10002833  mov dword ptr [esp + 0x10], edx
10002837  jl 0x1000271e
1000283d  pop ebx
1000283e  pop esi
1000283f  pop edi
10002840  mov dword ptr [0x1001bbe8], ebp
10002846  call 0x10001830
1000284b  pop ebp
1000284c  add esp, 8
1000284f  ret 
