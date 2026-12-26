10018080  push ebx
10018081  mov ebx, dword ptr [esp + 0xc]
10018085  push esi
10018086  mov esi, dword ptr [esp + 0xc]
1001808a  push edi
1001808b  mov eax, dword ptr [esi + 0x10]
1001808e  cmp eax, ebx
10018090  je 0x1001815f
10018096  xor edi, edi
10018098  cmp eax, edi
1001809a  je 0x100180c2
1001809c  mov edx, dword ptr [eax + 8]
1001809f  mov ecx, eax
100180a1  add ecx, edx
100180a3  cmp ecx, esi
100180a5  jne 0x100180be
100180a7  mov ecx, dword ptr [esi + 0xc]
100180aa  cmp ecx, edi
100180ac  jne 0x100180b3
100180ae  mov dword ptr [eax + 8], edi
100180b1  jmp 0x10018101
100180b3  mov edx, esi
100180b5  sub edx, eax
100180b7  add edx, ecx
100180b9  mov dword ptr [eax + 8], edx
100180bc  jmp 0x10018101
100180be  cmp eax, edi
100180c0  jne 0x100180ce
100180c2  push edi
100180c3  push edi
100180c4  call 0x10001370
100180c9  add esp, 8
100180cc  jmp 0x100180d1
100180ce  add eax, dword ptr [eax + 8]
100180d1  mov ecx, dword ptr [eax + 0xc]
100180d4  cmp ecx, edi
100180d6  je 0x100180e7
100180d8  add ecx, eax
100180da  cmp ecx, esi
100180dc  je 0x100180e7
100180de  mov eax, ecx
100180e0  mov ecx, dword ptr [eax + 0xc]
100180e3  cmp ecx, edi
100180e5  jne 0x100180d8
100180e7  cmp dword ptr [eax + 0xc], edi
100180ea  je 0x10018101
100180ec  mov ecx, dword ptr [esi + 0xc]
100180ef  cmp ecx, edi
100180f1  jne 0x100180f8
100180f3  mov dword ptr [eax + 0xc], edi
100180f6  jmp 0x10018101
100180f8  mov edx, esi
100180fa  sub edx, eax
100180fc  add edx, ecx
100180fe  mov dword ptr [eax + 0xc], edx
10018101  cmp ebx, edi
10018103  mov dword ptr [esi + 0xc], edi
10018106  mov dword ptr [esi + 0x10], ebx
10018109  je 0x10018130
1001810b  mov eax, dword ptr [ebx + 8]
1001810e  cmp eax, edi
10018110  jne 0x1001811e
10018112  mov dword ptr [esi + 0xc], edi
10018115  sub esi, ebx
10018117  mov dword ptr [ebx + 8], esi
1001811a  pop edi
1001811b  pop esi
1001811c  pop ebx
1001811d  ret 
1001811e  mov ecx, ebx
10018120  sub ecx, esi
10018122  add ecx, eax
10018124  mov dword ptr [esi + 0xc], ecx
10018127  sub esi, ebx
10018129  mov dword ptr [ebx + 8], esi
1001812c  pop edi
1001812d  pop esi
1001812e  pop ebx
1001812f  ret 
10018130  push edi
10018131  push edi
10018132  call 0x10001370
10018137  add esp, 8
1001813a  cmp eax, edi
1001813c  je 0x1001815f
1001813e  mov ecx, dword ptr [eax + 0xc]
10018141  cmp ecx, edi
10018143  jne 0x10018151
10018145  mov dword ptr [esi + 0xc], edi
10018148  sub esi, eax
1001814a  mov dword ptr [eax + 0xc], esi
1001814d  pop edi
1001814e  pop esi
1001814f  pop ebx
10018150  ret 
10018151  mov edx, eax
10018153  sub edx, esi
10018155  add edx, ecx
10018157  mov dword ptr [esi + 0xc], edx
1001815a  sub esi, eax
1001815c  mov dword ptr [eax + 0xc], esi
1001815f  pop edi
10018160  pop esi
10018161  pop ebx
10018162  ret 
