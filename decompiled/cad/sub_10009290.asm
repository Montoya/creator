10009290  push ecx
10009291  push ebx
10009292  mov ebx, dword ptr [esp + 0xc]
10009296  mov edx, dword ptr [0x1001bc58]
1000929c  push ebp
1000929d  mov ax, word ptr [ebx + 6]
100092a1  mov ebp, dword ptr [esp + 0x14]
100092a5  mov ecx, eax
100092a7  push esi
100092a8  mov si, word ptr [ebp + 6]
100092ac  and ecx, 0xffff
100092b2  push edi
100092b3  mov dword ptr [esp + 0x10], eax
100092b7  mov edi, dword ptr [edx + ecx*4]
100092ba  mov dword ptr [esp + 0x18], esi
100092be  test edi, edi
100092c0  jne 0x100092cb
100092c2  or eax, 0xffffffff
100092c5  pop edi
100092c6  pop esi
100092c7  pop ebp
100092c8  pop ebx
100092c9  pop ecx
100092ca  ret 
100092cb  cmp word ptr [edi + 2], si
100092cf  je 0x100094a0
100092d5  mov ecx, dword ptr [edi + 0x1c]
100092d8  mov edx, dword ptr [ebp + 0x26]
100092db  sub ecx, edx
100092dd  push 0x15
100092df  mov dword ptr [ebx + 0x26], ecx
100092e2  mov edx, dword ptr [edi + 0x20]
100092e5  mov ecx, dword ptr [ebp + 0x2a]
100092e8  push eax
100092e9  sub edx, ecx
100092eb  mov dword ptr [ebx + 0x2a], edx
100092ee  mov ecx, dword ptr [edi + 0x24]
100092f1  sub ecx, dword ptr [ebp + 0x2e]
100092f4  mov dword ptr [ebx + 0x2e], ecx
100092f7  call 0x10001370
100092fc  add esp, 8
100092ff  test eax, eax
10009301  je 0x10009315
10009303  mov edx, dword ptr [ebx + 0x26]
10009306  mov dword ptr [eax + 4], edx
10009309  mov ecx, dword ptr [ebx + 0x2a]
1000930c  mov dword ptr [eax + 8], ecx
1000930f  mov edx, dword ptr [ebx + 0x2e]
10009312  mov dword ptr [eax + 0xc], edx
10009315  cmp word ptr [edi + 2], 0
1000931a  jne 0x10009332
1000931c  push ebp
1000931d  push ebx
1000931e  call 0x10018080
10009323  add esp, 8
10009326  mov word ptr [edi + 2], si
1000932a  xor eax, eax
1000932c  pop edi
1000932d  pop esi
1000932e  pop ebp
1000932f  pop ebx
10009330  pop ecx
10009331  ret 
10009332  mov esi, dword ptr [ebx + 0x10]
10009335  push ebp
10009336  push ebx
10009337  call 0x10018080
1000933c  mov ebp, dword ptr [esp + 0x20]
10009340  add esp, 8
10009343  mov word ptr [edi + 2], bp
10009347  mov edi, dword ptr [esp + 0x18]
1000934b  cmp word ptr [esi + 0x36], 0xffff
10009351  jne 0x100094a0
10009357  mov eax, dword ptr [esi + 8]
1000935a  xor ecx, ecx
1000935c  test eax, eax
1000935e  je 0x1000936f
10009360  lea edi, [esi + eax]
10009363  mov eax, dword ptr [edi + 0xc]
10009366  inc ecx
10009367  test eax, eax
10009369  je 0x1000936f
1000936b  add edi, eax
1000936d  jmp 0x10009363
1000936f  cmp ecx, 1
10009372  jne 0x100093e7
10009374  mov ebx, dword ptr [esi + 0x3a]
10009377  xor eax, eax
10009379  test ebx, ebx
1000937b  sete al
1000937e  test ah, 8
10009381  je 0x100093e7
10009383  mov ecx, dword ptr [esi + 0x10]
10009386  push ecx
10009387  push edi
10009388  call 0x10018080
1000938d  mov edx, dword ptr [esi + 0x26]
10009390  mov eax, dword ptr [edi + 0x26]
10009393  mov ebx, dword ptr [edi + 0x2a]
10009396  add eax, edx
10009398  mov edx, dword ptr [edi + 0x2e]
1000939b  mov dword ptr [edi + 0x26], eax
1000939e  mov eax, dword ptr [esi + 0x2a]
100093a1  add esp, 8
100093a4  add ebx, eax
100093a6  mov dword ptr [edi + 0x2a], ebx
100093a9  mov ecx, dword ptr [esi + 0x2e]
100093ac  add edx, ecx
100093ae  push 0x15
100093b0  mov dword ptr [edi + 0x2e], edx
100093b3  mov dx, word ptr [edi + 6]
100093b7  push edx
100093b8  call 0x10001370
100093bd  add esp, 8
100093c0  test eax, eax
100093c2  je 0x100093e5
100093c4  mov ecx, dword ptr [esi + 0x26]
100093c7  mov edx, dword ptr [eax + 4]
100093ca  mov ebx, dword ptr [eax + 8]
100093cd  add edx, ecx
100093cf  mov dword ptr [eax + 4], edx
100093d2  mov edx, dword ptr [esi + 0x2a]
100093d5  add ebx, edx
100093d7  mov edx, dword ptr [eax + 0xc]
100093da  mov dword ptr [eax + 8], ebx
100093dd  mov ecx, dword ptr [esi + 0x2e]
100093e0  add edx, ecx
100093e2  mov dword ptr [eax + 0xc], edx
100093e5  xor ecx, ecx
100093e7  test ecx, ecx
100093e9  jg 0x10009484
100093ef  mov edx, dword ptr [0x1001bc6c]
100093f5  mov eax, dword ptr [0x1001bc5c]
100093fa  xor ecx, ecx
100093fc  test edx, edx
100093fe  jle 0x10009421
10009400  add eax, 2
10009403  mov dx, word ptr [eax]
10009406  cmp dx, word ptr [esi + 6]
1000940a  jne 0x10009411
1000940c  mov word ptr [eax], 0
10009411  mov edx, dword ptr [0x1001bc6c]
10009417  add eax, 0x98
1000941c  inc ecx
1000941d  cmp ecx, edx
1000941f  jl 0x10009403
10009421  mov eax, dword ptr [esi + 0x10]
10009424  test eax, eax
10009426  jne 0x1000942c
10009428  xor ebx, ebx
1000942a  jmp 0x10009430
1000942c  mov bx, word ptr [eax + 6]
10009430  mov ax, word ptr [esi + 6]
10009434  push eax
10009435  call 0x10001430
1000943a  add esp, 4
1000943d  push 0
1000943f  call 0x10001240
10009444  add esp, 4
10009447  test bx, bx
1000944a  je 0x100094a0
1000944c  mov ecx, dword ptr [esp + 0x10]
10009450  push 0
10009452  push ecx
10009453  call 0x10001370
10009458  add esp, 8
1000945b  test eax, eax
1000945d  je 0x10009497
1000945f  push 0
10009461  push ebp
10009462  call 0x10001370
10009467  add esp, 8
1000946a  test eax, eax
1000946c  je 0x10009497
1000946e  push 0
10009470  push ebx
10009471  call 0x10001370
10009476  mov esi, eax
10009478  add esp, 8
1000947b  test esi, esi
1000947d  je 0x10009497
1000947f  jmp 0x1000934b
10009484  push 1
10009486  push esi
10009487  call 0x10018170
1000948c  add esp, 8
1000948f  xor eax, eax
10009491  pop edi
10009492  pop esi
10009493  pop ebp
10009494  pop ebx
10009495  pop ecx
10009496  ret 
10009497  or eax, 0xffffffff
1000949a  pop edi
1000949b  pop esi
1000949c  pop ebp
1000949d  pop ebx
1000949e  pop ecx
1000949f  ret 
100094a0  pop edi
100094a1  pop esi
100094a2  pop ebp
100094a3  xor eax, eax
100094a5  pop ebx
100094a6  pop ecx
100094a7  ret 
