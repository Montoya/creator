10019710  mov eax, dword ptr [0x1003b9f0]
10019715  mov ecx, dword ptr [0x1001bc8c]
1001971b  push ebx
1001971c  push ebp
1001971d  push esi
1001971e  mov esi, dword ptr [0x1003ba00]
10019724  mov ebx, eax
10019726  xor ebp, ebp
10019728  sub ebx, esi
1001972a  cmp ecx, ebp
1001972c  push edi
1001972d  je 0x1001973c
1001972f  cmp ecx, 2
10019732  je 0x1001973c
10019734  or eax, 0xffffffff
10019737  pop edi
10019738  pop esi
10019739  pop ebp
1001973a  pop ebx
1001973b  ret 
1001973c  mov ecx, dword ptr [0x1003b9ec]
10019742  cmp ebx, ecx
10019744  ja 0x1001974e
10019746  or eax, 0xffffffff
10019749  pop edi
1001974a  pop esi
1001974b  pop ebp
1001974c  pop ebx
1001974d  ret 
1001974e  cmp word ptr [ebx], 2
10019752  je 0x1001975e
10019754  movsx edx, word ptr [eax + 4]
10019758  sub ebx, edx
1001975a  cmp ebx, ecx
1001975c  ja 0x1001974e
1001975e  cmp ebx, ecx
10019760  ja 0x10019774
10019762  push 2
10019764  call 0x100193a0
10019769  add esp, 4
1001976c  or eax, 0xffffffff
1001976f  pop edi
10019770  pop esi
10019771  pop ebp
10019772  pop ebx
10019773  ret 
10019774  movsx eax, word ptr [ebx + 4]
10019778  sub ebx, eax
1001977a  cmp ebx, ecx
1001977c  jbe 0x100198ff
10019782  movsx eax, word ptr [ebx]
10019785  add eax, -3
10019788  cmp eax, 5
1001978b  ja 0x100198e3
10019791  jmp dword ptr [eax*4 + 0x1001993c] ; 0=10019798, 1=10019816, 2=10019893, 3=100197b1, 4=100197c6, 5=100197f9
10019798  mov ecx, dword ptr [ebx + 6]
1001979b  mov edi, dword ptr [0x1001bc80]
100197a1  lea esi, [ebx + 0xa]
100197a4  mov dword ptr [0x1001bc78], ecx
100197aa  rep movsd dword ptr es:[edi], dword ptr [esi]
100197ac  jmp 0x100198e3
100197b1  mov dx, word ptr [ebx + 6]
100197b5  xor ecx, ecx
100197b7  mov cl, byte ptr [ebx + 8]
100197ba  push ecx
100197bb  push edx
100197bc  call 0x100053b0
100197c1  jmp 0x100198e0
100197c6  call 0x10019b80
100197cb  mov esi, eax
100197cd  cmp si, bp
100197d0  je 0x10019933
100197d6  mov edx, dword ptr [ebx + 6]
100197d9  mov eax, 4
100197de  sub eax, edx
100197e0  push eax
100197e1  push esi
100197e2  call 0x10004ca0
100197e7  add esp, 8
100197ea  lea ecx, [ebx + 0xa]
100197ed  push ecx
100197ee  push esi
100197ef  call 0x10019bd0
100197f4  jmp 0x100198e0
100197f9  call 0x10019b80
100197fe  cmp ax, bp
10019801  je 0x10019933
10019807  lea edx, [ebx + 6]
1001980a  push edx
1001980b  push eax
1001980c  call 0x10019bd0
10019811  jmp 0x100198e0
10019816  mov word ptr [ebx + 6], bp
1001981a  mov eax, dword ptr [0x1001bc78]
1001981f  cmp eax, ebp
10019821  jle 0x100198e3
10019827  call 0x10019b80
1001982c  mov esi, eax
1001982e  cmp si, bp
10019831  je 0x100198e3
10019837  push esi
10019838  call 0x10004b70
1001983d  add esp, 4
10019840  mov word ptr [ebx + 6], si
10019844  push ebp
10019845  push esi
10019846  call 0x10001370
1001984b  mov esi, eax
1001984d  add esp, 8
10019850  cmp esi, ebp
10019852  je 0x100198e3
10019858  mov ax, word ptr [0x1001bca0]
1001985e  push ebp
1001985f  push eax
10019860  call 0x10001370
10019865  add esp, 8
10019868  cmp eax, ebp
1001986a  je 0x100198e3
1001986c  push eax
1001986d  push esi
1001986e  call 0x10018080
10019873  mov ecx, dword ptr [esi + 0x26]
10019876  add esp, 8
10019879  mov dword ptr [ebx + 8], ecx
1001987c  mov edx, dword ptr [esi + 0x2a]
1001987f  mov dword ptr [ebx + 0xc], edx
10019882  mov eax, dword ptr [esi + 0x2e]
10019885  mov dword ptr [ebx + 0x10], eax
10019888  mov dword ptr [esi + 0x2e], ebp
1001988b  mov dword ptr [esi + 0x2a], ebp
1001988e  mov dword ptr [esi + 0x26], ebp
10019891  jmp 0x100198e3
10019893  mov ax, word ptr [ebx + 6]
10019897  cmp ax, bp
1001989a  je 0x100198e3
1001989c  push ebp
1001989d  push eax
1001989e  call 0x10001370
100198a3  mov esi, eax
100198a5  add esp, 8
100198a8  cmp esi, ebp
100198aa  je 0x100198e3
100198ac  push ebp
100198ad  push ebp
100198ae  call 0x10001370
100198b3  add esp, 8
100198b6  cmp eax, ebp
100198b8  je 0x100198e3
100198ba  push eax
100198bb  push esi
100198bc  call 0x10018080
100198c1  mov dx, word ptr [ebx + 6]
100198c5  add esp, 8
100198c8  lea ecx, [ebx + 8]
100198cb  push ecx
100198cc  push edx
100198cd  call 0x10019bd0
100198d2  mov ax, word ptr [ebx + 6]
100198d6  add esp, 8
100198d9  push ebp
100198da  push eax
100198db  call 0x10004a60
100198e0  add esp, 8
100198e3  movsx ecx, word ptr [ebx + 4]
100198e7  sub ebx, ecx
100198e9  mov ecx, dword ptr [0x1003b9ec]
100198ef  cmp ebx, ecx
100198f1  jbe 0x100198ff
100198f3  cmp word ptr [ebx], 1
100198f7  jne 0x10019782
100198fd  cmp ebx, ecx
100198ff  jae 0x10019912
10019901  push 2
10019903  call 0x100193a0
10019908  add esp, 4
1001990b  xor eax, eax
1001990d  pop edi
1001990e  pop esi
1001990f  pop ebp
10019910  pop ebx
10019911  ret 
10019912  mov eax, dword ptr [0x1003ba04]
10019917  mov dword ptr [0x1003b9f0], ebx
1001991d  movsx edx, word ptr [ebx + 4]
10019921  inc eax
10019922  mov dword ptr [0x1003ba00], edx
10019928  mov dword ptr [0x1003ba08], ebp
1001992e  mov dword ptr [0x1003ba04], eax
10019933  pop edi
10019934  pop esi
10019935  pop ebp
10019936  xor eax, eax
10019938  pop ebx
10019939  ret 
