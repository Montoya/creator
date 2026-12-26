100130c0  push ebx
100130c1  push esi
100130c2  push edi
100130c3  mov di, word ptr [0x1003b980]
100130ca  xor edx, edx
100130cc  test di, di
100130cf  jle 0x10013177
100130d5  mov bx, word ptr [esp + 0x14]
100130da  mov esi, dword ptr [esp + 0x10]
100130de  movsx ecx, dx
100130e1  mov eax, ecx
100130e3  shl eax, 7
100130e6  sub eax, ecx
100130e8  shl eax, 1
100130ea  cmp dword ptr [eax + 0x1001bd78], esi
100130f0  jne 0x100130fb
100130f2  cmp word ptr [eax + 0x1001bd7c], bx
100130f9  je 0x10013107
100130fb  inc edx
100130fc  cmp dx, di
100130ff  jl 0x100130de
10013101  xor eax, eax
10013103  pop edi
10013104  pop esi
10013105  pop ebx
10013106  ret 
10013107  movsx ecx, dx
1001310a  mov eax, ecx
1001310c  mov edx, dword ptr [esp + 0x1c]
10013110  shl eax, 7
10013113  sub eax, ecx
10013115  mov edi, dword ptr [esp + 0x18]
10013119  shl eax, 1
1001311b  mov cx, word ptr [eax + 0x1001bd7e]
10013122  lea esi, [eax + 0x1001bd86]
10013128  mov word ptr [edx], cx
1001312b  movsx ecx, cx
1001312e  lea ecx, [ecx + ecx*2]
10013131  shl ecx, 2
10013134  mov edx, ecx
10013136  shr ecx, 2
10013139  rep movsd dword ptr es:[edi], dword ptr [esi]
1001313b  mov ecx, edx
1001313d  mov edx, dword ptr [esp + 0x24]
10013141  and ecx, 3
10013144  rep movsb byte ptr es:[edi], byte ptr [esi]
10013146  mov cl, byte ptr [eax + 0x1001bd80]
1001314c  and ecx, 1
1001314f  mov word ptr [edx], cx
10013152  mov cl, byte ptr [eax + 0x1001bd80]
10013158  mov edx, dword ptr [esp + 0x28]
1001315c  and ecx, 2
1001315f  mov word ptr [edx], cx
10013162  mov ecx, dword ptr [esp + 0x20]
10013166  mov eax, dword ptr [eax + 0x1001bd82]
1001316c  mov dword ptr [ecx], eax
1001316e  mov eax, 1
10013173  pop edi
10013174  pop esi
10013175  pop ebx
10013176  ret 
10013177  pop edi
10013178  pop esi
10013179  xor eax, eax
1001317b  pop ebx
1001317c  ret 
