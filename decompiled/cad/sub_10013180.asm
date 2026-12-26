10013180  push ebx
10013181  push esi
10013182  mov esi, dword ptr [esp + 0xc]
10013186  push edi
10013187  test esi, esi
10013189  jne 0x10013196
1001318b  mov word ptr [0x1003b980], si
10013192  pop edi
10013193  pop esi
10013194  pop ebx
10013195  ret 
10013196  mov dx, word ptr [0x1003b980]
1001319d  cmp dx, word ptr [0x1001bad8]
100131a4  jge 0x10013224
100131a6  movsx ecx, dx
100131a9  mov eax, ecx
100131ab  shl eax, 7
100131ae  sub eax, ecx
100131b0  mov cx, word ptr [esp + 0x14]
100131b5  shl eax, 1
100131b7  mov dword ptr [eax + 0x1001bd78], esi
100131bd  mov si, word ptr [esp + 0x1c]
100131c2  mov word ptr [eax + 0x1001bd7c], cx
100131c9  mov ecx, dword ptr [esp + 0x20]
100131cd  mov word ptr [eax + 0x1001bd7e], si
100131d4  mov dword ptr [eax + 0x1001bd82], ecx
100131da  mov cx, word ptr [esp + 0x28]
100131df  lea edi, [eax + 0x1001bd86]
100131e5  neg cx
100131e8  sbb ecx, ecx
100131ea  xor ebx, ebx
100131ec  and ecx, 2
100131ef  cmp word ptr [esp + 0x24], bx
100131f4  setne bl
100131f7  or ecx, ebx
100131f9  mov word ptr [eax + 0x1001bd80], cx
10013200  movsx ecx, si
10013203  mov esi, dword ptr [esp + 0x18]
10013207  lea ecx, [ecx + ecx*2]
1001320a  shl ecx, 2
1001320d  mov eax, ecx
1001320f  shr ecx, 2
10013212  rep movsd dword ptr es:[edi], dword ptr [esi]
10013214  mov ecx, eax
10013216  and ecx, 3
10013219  inc dx
1001321b  rep movsb byte ptr es:[edi], byte ptr [esi]
1001321d  mov word ptr [0x1003b980], dx
10013224  pop edi
10013225  pop esi
10013226  pop ebx
10013227  ret 
