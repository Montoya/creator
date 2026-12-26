10019510  mov eax, dword ptr [0x1003ba08]
10019515  push ebx
10019516  push ebp
10019517  push esi
10019518  test eax, eax
1001951a  push edi
1001951b  jne 0x1001952c
1001951d  cmp dword ptr [esp + 0x14], 1
10019522  jne 0x10019700
10019528  test eax, eax
1001952a  je 0x1001953b
1001952c  mov ecx, dword ptr [esp + 0x14]
10019530  cmp ecx, 1
10019533  je 0x10019700
10019539  jmp 0x1001953f
1001953b  mov ecx, dword ptr [esp + 0x14]
1001953f  cmp ecx, 8
10019542  jne 0x10019575
10019544  mov eax, dword ptr [0x1003b9f0]
10019549  mov esi, dword ptr [0x1003ba00]
1001954f  sub eax, esi
10019551  cmp word ptr [eax], cx
10019554  jne 0x10019575
10019556  mov ecx, dword ptr [esp + 0x1c]
1001955a  add ecx, 0xc
1001955d  add eax, 0x12
10019560  mov edx, dword ptr [ecx]
10019562  mov dword ptr [eax], edx
10019564  mov edx, dword ptr [ecx + 4]
10019567  mov dword ptr [eax + 4], edx
1001956a  mov ecx, dword ptr [ecx + 8]
1001956d  mov dword ptr [eax + 8], ecx
10019570  pop edi
10019571  pop esi
10019572  pop ebp
10019573  pop ebx
10019574  ret 
10019575  test ecx, ecx
10019577  jl 0x10019582
10019579  mov ebx, dword ptr [esp + 0x18]
1001957d  add ebx, 6
10019580  jmp 0x10019593
10019582  mov eax, dword ptr [0x1003b9f8]
10019587  test eax, eax
10019589  je 0x10019700
1001958f  mov ebx, dword ptr [esp + 0x18]
10019593  call 0x10019cf0
10019598  mov eax, dword ptr [0x1003b9f0]
1001959d  mov ecx, dword ptr [0x1003b9f4]
100195a3  lea edx, [ebx + eax]
100195a6  cmp edx, ecx
100195a8  jbe 0x10019669
100195ae  mov ebp, dword ptr [0x1001a080]
100195b4  mov edi, dword ptr [0x1003b9ec]
100195ba  cmp eax, edi
100195bc  jb 0x10019669
100195c2  mov esi, edi
100195c4  cmp esi, eax
100195c6  jae 0x10019669
100195cc  cmp word ptr [esi], 2
100195d0  je 0x100195dc
100195d2  movsx edx, word ptr [esi + 2]
100195d6  add esi, edx
100195d8  cmp esi, eax
100195da  jb 0x100195cc
100195dc  cmp esi, eax
100195de  jae 0x10019669
100195e4  cmp edi, esi
100195e6  jae 0x10019605
100195e8  cmp word ptr [edi], 5
100195ec  jne 0x100195fb
100195ee  mov ax, word ptr [edi + 6]
100195f2  push eax
100195f3  call 0x10019c60
100195f8  add esp, 4
100195fb  movsx ecx, word ptr [edi + 2]
100195ff  add edi, ecx
10019601  cmp edi, esi
10019603  jb 0x100195e8
10019605  movsx edx, word ptr [esi + 2]
10019609  add esi, edx
1001960b  mov word ptr [esi + 4], 0
10019611  mov eax, dword ptr [0x1003b9f0]
10019616  mov ecx, dword ptr [0x1003b9ec]
1001961c  sub eax, esi
1001961e  push eax
1001961f  push esi
10019620  push ecx
10019621  call ebp
10019623  mov edi, dword ptr [0x1003b9ec]
10019629  mov eax, dword ptr [0x1003b9f0]
1001962e  mov ecx, dword ptr [0x1003b9f8]
10019634  mov edx, edi
10019636  sub edx, esi
10019638  add esp, 0xc
1001963b  add eax, edx
1001963d  test ecx, ecx
1001963f  mov dword ptr [0x1003b9f0], eax
10019644  je 0x10019658
10019646  mov edx, dword ptr [0x1003b9f8]
1001964c  mov ecx, edi
1001964e  sub ecx, esi
10019650  add edx, ecx
10019652  mov dword ptr [0x1003b9f8], edx
10019658  mov ecx, dword ptr [0x1003b9f4]
1001965e  lea edx, [ebx + eax]
10019661  cmp edx, ecx
10019663  ja 0x100195ba
10019669  lea edx, [ebx + eax]
1001966c  cmp edx, ecx
1001966e  jbe 0x1001967f
10019670  push 2
10019672  call 0x100193a0
10019677  add esp, 4
1001967a  pop edi
1001967b  pop esi
1001967c  pop ebp
1001967d  pop ebx
1001967e  ret 
1001967f  mov ecx, dword ptr [esp + 0x14]
10019683  test ecx, ecx
10019685  jl 0x100196c1
10019687  mov word ptr [eax], cx
1001968a  mov eax, dword ptr [0x1003b9f0]
1001968f  mov word ptr [eax + 2], bx
10019693  mov edx, dword ptr [0x1003b9f0]
10019699  mov cx, word ptr [0x1003ba00]
100196a0  mov word ptr [edx + 4], cx
100196a4  mov eax, dword ptr [0x1003b9f0]
100196a9  mov dword ptr [0x1003ba00], ebx
100196af  sub ebx, 6
100196b2  mov dword ptr [0x1003b9f8], eax
100196b7  add eax, 6
100196ba  mov dword ptr [0x1003b9f0], eax
100196bf  jmp 0x100196d8
100196c1  mov edx, dword ptr [0x1003ba00]
100196c7  mov eax, dword ptr [0x1003b9f8]
100196cc  add edx, ebx
100196ce  mov dword ptr [0x1003ba00], edx
100196d4  add word ptr [eax + 2], bx
100196d8  mov esi, dword ptr [esp + 0x1c]
100196dc  test esi, esi
100196de  je 0x100196fa
100196e0  test ebx, ebx
100196e2  jle 0x100196fa
100196e4  mov edi, dword ptr [0x1003b9f0]
100196ea  mov ecx, ebx
100196ec  mov eax, ecx
100196ee  shr ecx, 2
100196f1  rep movsd dword ptr es:[edi], dword ptr [esi]
100196f3  mov ecx, eax
100196f5  and ecx, 3
100196f8  rep movsb byte ptr es:[edi], byte ptr [esi]
100196fa  add dword ptr [0x1003b9f0], ebx
10019700  pop edi
10019701  pop esi
10019702  pop ebp
10019703  pop ebx
10019704  ret 
