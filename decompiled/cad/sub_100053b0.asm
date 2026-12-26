100053b0  push ebx
100053b1  mov ebx, dword ptr [esp + 0xc]
100053b5  push ebp
100053b6  push esi
100053b7  cmp ebx, -2
100053ba  push edi
100053bb  jne 0x100053cf
100053bd  mov eax, dword ptr [esp + 0x14]
100053c1  push eax
100053c2  call 0x10005300
100053c7  add esp, 4
100053ca  pop edi
100053cb  pop esi
100053cc  pop ebp
100053cd  pop ebx
100053ce  ret 
100053cf  mov ebp, dword ptr [esp + 0x14]
100053d3  push 0
100053d5  push ebp
100053d6  call 0x10001370
100053db  mov esi, eax
100053dd  add esp, 8
100053e0  test esi, esi
100053e2  jne 0x100053e9
100053e4  pop edi
100053e5  pop esi
100053e6  pop ebp
100053e7  pop ebx
100053e8  ret 
100053e9  mov eax, dword ptr [esi + 0x3a]
100053ec  and eax, 7
100053ef  cmp eax, 4
100053f2  je 0x10005553
100053f8  cmp eax, 6
100053fb  je 0x10005553
10005401  cmp bp, 0x7fbc
10005406  jae 0x1000554b
1000540c  push 0
1000540e  push ebp
1000540f  call 0x10001370
10005414  mov esi, eax
10005416  add esp, 8
10005419  test esi, esi
1000541b  je 0x1000554b
10005421  mov eax, dword ptr [0x1001bc58]
10005426  test eax, eax
10005428  je 0x1000554b
1000542e  mov ecx, ebp
10005430  and ecx, 0xffff
10005436  mov edi, dword ptr [eax + ecx*4]
10005439  test edi, edi
1000543b  je 0x1000554b
10005441  cmp ebx, 0x15
10005444  jge 0x1000554b
1000544a  test dword ptr [esi + 0x3a], 0x10000
10005451  je 0x1000545b
10005453  or eax, 0xffffffff
10005456  pop edi
10005457  pop esi
10005458  pop ebp
10005459  pop ebx
1000545a  ret 
1000545b  cmp ebx, -1
1000545e  jne 0x10005470
10005460  xor eax, eax
10005462  mov al, byte ptr [edi + 6]
10005465  shr eax, 3
10005468  sub eax, 2
1000546b  pop edi
1000546c  pop esi
1000546d  pop ebp
1000546e  pop ebx
1000546f  ret 
10005470  mov eax, dword ptr [edi + 8]
10005473  mov edx, 1
10005478  mov ecx, ebx
1000547a  shl edx, cl
1000547c  test eax, edx
1000547e  je 0x10005488
10005480  add bl, 2
10005483  shl bl, 3
10005486  jmp 0x100054a5
10005488  xor ecx, ecx
1000548a  mov edx, 1
1000548f  mov cl, byte ptr [edi + 6]
10005492  shr ecx, 3
10005495  sub ecx, 2
10005498  shl edx, cl
1000549a  test eax, edx
1000549c  jne 0x1000554b
100054a2  mov bl, byte ptr [edi + 7]
100054a5  mov al, byte ptr [edi + 6]
100054a8  cmp al, bl
100054aa  je 0x1000553b
100054b0  shr al, 3
100054b3  sub al, 2
100054b5  lea ecx, [esp + 0x14]
100054b9  mov byte ptr [esp + 0x16], al
100054bd  mov al, bl
100054bf  shr al, 3
100054c2  push ecx
100054c3  sub al, 2
100054c5  push 4
100054c7  push 6
100054c9  mov word ptr [esp + 0x20], bp
100054ce  mov byte ptr [esp + 0x23], al
100054d2  call 0x10019510
100054d7  mov byte ptr [edi + 6], bl
100054da  mov eax, dword ptr [esi + 8]
100054dd  add esp, 0xc
100054e0  test eax, eax
100054e2  je 0x100054f0
100054e4  add esi, eax
100054e6  push edi
100054e7  push esi
100054e8  call 0x100074c0
100054ed  add esp, 8
100054f0  mov cl, byte ptr [esp + 0x17]
100054f4  mov al, byte ptr [esp + 0x16]
100054f8  cmp cl, 0xf
100054fb  jb 0x10005501
100054fd  cmp al, 0xf
100054ff  jb 0x1000550a
10005501  cmp al, 0xf
10005503  jb 0x1000553b
10005505  cmp cl, 0xf
10005508  jae 0x1000553b
1000550a  mov eax, dword ptr [edi + 0x60]
1000550d  mov esi, dword ptr [edi + 0x78]
10005510  xor ebx, ebx
10005512  test eax, eax
10005514  jle 0x1000553b
10005516  mov eax, dword ptr [0x1001bc58]
1000551b  xor edx, edx
1000551d  mov dx, word ptr [esi]
10005520  add esi, 2
10005523  mov eax, dword ptr [eax + edx*4]
10005526  test eax, eax
10005528  je 0x10005533
1000552a  push eax
1000552b  call 0x1000bd30
10005530  add esp, 4
10005533  mov eax, dword ptr [edi + 0x60]
10005536  inc ebx
10005537  cmp ebx, eax
10005539  jl 0x10005516
1000553b  xor eax, eax
1000553d  mov al, byte ptr [edi + 6]
10005540  shr eax, 3
10005543  sub eax, 2
10005546  pop edi
10005547  pop esi
10005548  pop ebp
10005549  pop ebx
1000554a  ret 
1000554b  or eax, 0xffffffff
1000554e  pop edi
1000554f  pop esi
10005550  pop ebp
10005551  pop ebx
10005552  ret 
10005553  mov eax, dword ptr [esi + 8]
10005556  or edi, 0xffffffff
10005559  xor ebp, ebp
1000555b  test eax, eax
1000555d  je 0x100055b7
1000555f  mov cx, word ptr [esi + eax + 6]
10005564  add esi, eax
10005566  push ebx
10005567  push ecx
10005568  call 0x100053b0
1000556d  add esp, 8
10005570  test ebx, ebx
10005572  jl 0x10005578
10005574  cmp eax, ebx
10005576  je 0x10005581
10005578  cmp ebx, -1
1000557b  jne 0x100055b0
1000557d  test eax, eax
1000557f  jl 0x100055b0
10005581  test ebp, ebp
10005583  jne 0x100055b0
10005585  mov ecx, dword ptr [0x1001bc58]
1000558b  xor edx, edx
1000558d  mov dx, word ptr [esi + 6]
10005591  mov edi, eax
10005593  mov edx, dword ptr [ecx + edx*4]
10005596  mov ecx, dword ptr [edx + 8]
10005599  test ecx, ecx
1000559b  je 0x100055a6
1000559d  test cl, 1
100055a0  jne 0x100055a6
100055a2  sar ecx, 1
100055a4  jne 0x1000559d
100055a6  cmp ecx, 1
100055a9  je 0x100055b0
100055ab  mov ebp, 1
100055b0  mov eax, dword ptr [esi + 0xc]
100055b3  test eax, eax
100055b5  jne 0x1000555f
100055b7  mov eax, edi
100055b9  pop edi
100055ba  pop esi
100055bb  pop ebp
100055bc  pop ebx
100055bd  ret 
