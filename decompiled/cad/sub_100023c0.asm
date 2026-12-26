100023c0  mov eax, dword ptr [0x1001bbe8]
100023c5  sub esp, 0x14
100023c8  push ebp
100023c9  xor ebp, ebp
100023cb  cmp eax, ebp
100023cd  je 0x100026f9
100023d3  call 0x10002380
100023d8  mov dword ptr [esp + 0xc], eax
100023dc  mov eax, dword ptr [0x1001bbe8]
100023e1  cmp eax, ebp
100023e3  mov dword ptr [esp + 0x10], ebp
100023e7  jle 0x100026f4
100023ed  push edi
100023ee  push esi
100023ef  push ebx
100023f0  xor ebx, ebx
100023f2  mov dword ptr [esp + 0x14], ebx
100023f6  mov eax, dword ptr [0x1001bbe4]
100023fb  push ebp
100023fc  mov cx, word ptr [eax + ebx + 2]
10002401  lea esi, [eax + ebx]
10002404  push ecx
10002405  call 0x10001370
1000240a  mov edi, eax
1000240c  add esp, 8
1000240f  cmp edi, ebp
10002411  je 0x10002697
10002417  mov edx, dword ptr [esp + 0x18]
1000241b  mov ecx, dword ptr [esi + 4]
1000241e  sub edx, ecx
10002420  mov dword ptr [esp + 0x10], edx
10002424  fild dword ptr [esp + 0x10]
10002428  fmul dword ptr [0x1001a0ec]
1000242e  fstp dword ptr [esp + 0x10]
10002432  fild dword ptr [esi + 0x14]
10002435  fild dword ptr [esi + 8]
10002438  fmul dword ptr [esp + 0x10]
1000243c  fmul dword ptr [0x1001a0f0]
10002442  fsubp st(1)
10002444  call 0x10019e30
10002449  mov dword ptr [edi + 0x26], eax
1000244c  mov ecx, dword ptr [esi + 0xc]
1000244f  mov eax, 0x1b4e81b5
10002454  imul ecx
10002456  sar edx, 6
10002459  mov eax, edx
1000245b  shr eax, 0x1f
1000245e  add edx, eax
10002460  mov dword ptr [esp + 0x20], edx
10002464  fild dword ptr [esp + 0x20]
10002468  fld dword ptr [esp + 0x10]
1000246c  fmul dword ptr [0x1001a0f4]
10002472  fsubp st(1)
10002474  fmul dword ptr [esp + 0x10]
10002478  fiadd dword ptr [esi + 0x18]
1000247b  call 0x10019e30
10002480  mov dword ptr [edi + 0x2a], eax
10002483  fild dword ptr [esi + 0x1c]
10002486  fild dword ptr [esi + 0x10]
10002489  fmul dword ptr [esp + 0x10]
1000248d  fmul dword ptr [0x1001a0f0]
10002493  fsubp st(1)
10002495  call 0x10019e30
1000249a  mov dword ptr [edi + 0x2e], eax
1000249d  mov eax, dword ptr [edi + 0x2a]
100024a0  cmp eax, ebp
100024a2  jge 0x10002583
100024a8  mov ecx, dword ptr [esi + 0xc]
100024ab  cmp ecx, 0x3a98
100024b1  jle 0x10002528
100024b3  neg eax
100024b5  mov dword ptr [edi + 0x2a], eax
100024b8  mov eax, dword ptr [esi + 0xc]
100024bb  cdq 
100024bc  sub eax, edx
100024be  push 5
100024c0  sar eax, 1
100024c2  mov dword ptr [esi + 0xc], eax
100024c5  mov ecx, dword ptr [edi + 0x26]
100024c8  mov dword ptr [esi + 0x14], ecx
100024cb  mov edx, dword ptr [edi + 0x2a]
100024ce  mov ecx, dword ptr [esp + 0x1c]
100024d2  mov dword ptr [esi + 0x18], edx
100024d5  mov dx, word ptr [esi + 2]
100024d9  mov eax, dword ptr [edi + 0x2e]
100024dc  push edx
100024dd  mov dword ptr [esi + 0x1c], eax
100024e0  mov dword ptr [esi + 4], ecx
100024e3  call 0x10001370
100024e8  mov ecx, eax
100024ea  add esp, 8
100024ed  cmp ecx, ebp
100024ef  je 0x10002583
100024f5  mov ax, word ptr [ecx + 4]
100024f9  mov word ptr [esp + 0x20], ax
100024fe  movsx eax, word ptr [ecx + 6]
10002502  cdq 
10002503  sub eax, edx
10002505  sar eax, 1
10002507  mov word ptr [ecx + 4], ax
1000250b  movsx eax, word ptr [ecx + 8]
1000250f  cdq 
10002510  sub eax, edx
10002512  sar eax, 1
10002514  mov word ptr [ecx + 6], ax
10002518  movsx eax, word ptr [esp + 0x20]
1000251d  cdq 
1000251e  sub eax, edx
10002520  sar eax, 1
10002522  mov word ptr [ecx + 8], ax
10002526  jmp 0x10002583
10002528  cmp ecx, ebp
1000252a  je 0x10002583
1000252c  mov dword ptr [edi + 0x2a], ebp
1000252f  mov dword ptr [esi + 0x10], ebp
10002532  mov dword ptr [esi + 0xc], ebp
10002535  mov dword ptr [esi + 8], ebp
10002538  mov ecx, dword ptr [edi + 0x26]
1000253b  mov dword ptr [esi + 0x14], ecx
1000253e  mov edx, dword ptr [edi + 0x2a]
10002541  mov dword ptr [esi + 0x18], edx
10002544  mov eax, dword ptr [edi + 0x2e]
10002547  mov dword ptr [esi + 0x1c], eax
1000254a  call dword ptr [0x1001a090]
10002550  mov ecx, dword ptr [esp + 0x18]
10002554  mov dx, word ptr [esi + 2]
10002558  and eax, 0x7ff
1000255d  push 5
1000255f  sub ecx, eax
10002561  push edx
10002562  sub ecx, 0x1b58
10002568  mov dword ptr [esi + 4], ecx
1000256b  call 0x10001370
10002570  add esp, 8
10002573  cmp eax, ebp
10002575  je 0x10002583
10002577  mov word ptr [eax + 8], bp
1000257b  mov word ptr [eax + 6], bp
1000257f  mov word ptr [eax + 4], bp
10002583  cmp edi, ebp
10002585  je 0x10002697
1000258b  cmp dword ptr [edi + 0x2a], ebp
1000258e  jl 0x100025a5
10002590  fld dword ptr [esp + 0x10]
10002594  fcomp dword ptr [0x1001a0f8]
1000259a  fnstsw ax
1000259c  test ah, 1
1000259f  jne 0x100026d4
100025a5  cmp edi, ebp
100025a7  je 0x10002697
100025ad  mov ax, word ptr [esi]
100025b0  push ebp
100025b1  push eax
100025b2  call 0x10001370
100025b7  mov edi, eax
100025b9  add esp, 8
100025bc  mov ecx, dword ptr [edi + 0x3a]
100025bf  mov ebx, dword ptr [edi + 0x3e]
100025c2  and ecx, 0x100
100025c8  or ebx, 0x80000000
100025ce  cmp ecx, 0x100
100025d4  mov dword ptr [edi + 0x3e], ebx
100025d7  jne 0x100025e5
100025d9  mov dx, word ptr [esi]
100025dc  push edx
100025dd  call 0x1000b450
100025e2  add esp, 4
100025e5  movsx eax, word ptr [esi]
100025e8  mov ecx, dword ptr [0x1001bc58]
100025ee  mov ebx, dword ptr [ecx + eax*4]
100025f1  cmp ebx, ebp
100025f3  je 0x1000262f
100025f5  mov edx, dword ptr [ebx + 0x1c]
100025f8  push 0x15
100025fa  mov dword ptr [edi + 0x26], edx
100025fd  mov eax, dword ptr [ebx + 0x20]
10002600  mov dword ptr [edi + 0x2a], eax
10002603  mov ecx, dword ptr [ebx + 0x24]
10002606  mov dword ptr [edi + 0x2e], ecx
10002609  mov dx, word ptr [esi]
1000260c  push edx
1000260d  call 0x10001370
10002612  add esp, 8
10002615  cmp eax, ebp
10002617  je 0x1000262b
10002619  mov ecx, dword ptr [edi + 0x26]
1000261c  mov dword ptr [eax + 4], ecx
1000261f  mov edx, dword ptr [edi + 0x2a]
10002622  mov dword ptr [eax + 8], edx
10002625  mov ecx, dword ptr [edi + 0x2e]
10002628  mov dword ptr [eax + 0xc], ecx
1000262b  mov word ptr [ebx + 2], bp
1000262f  push ebp
10002630  push ebp
10002631  call 0x10001370
10002636  add esp, 8
10002639  push eax
1000263a  push edi
1000263b  call 0x10018080
10002640  mov ax, word ptr [esi + 2]
10002644  add esp, 8
10002647  cmp ax, word ptr [esi]
1000264a  je 0x10002693
1000264c  push ebp
1000264d  push eax
1000264e  call 0x10001370
10002653  mov esi, eax
10002655  mov ax, word ptr [0x1001b030]
1000265b  add esp, 8
1000265e  cmp ax, bp
10002661  jle 0x1000267d
10002663  push ebp
10002664  push eax
10002665  call 0x10001370
1000266a  add esp, 8
1000266d  cmp eax, ebp
1000266f  je 0x1000267d
10002671  push eax
10002672  push esi
10002673  call 0x10018080
10002678  add esp, 8
1000267b  jmp 0x10002693
1000267d  mov dx, word ptr [esi + 6]
10002681  push edx
10002682  call 0x10001430
10002687  add esp, 4
1000268a  push ebp
1000268b  call 0x10001240
10002690  add esp, 4
10002693  mov ebx, dword ptr [esp + 0x14]
10002697  mov ecx, dword ptr [0x1001bbe8]
1000269d  mov edx, dword ptr [esp + 0x1c]
100026a1  mov eax, dword ptr [0x1001bbe4]
100026a6  sub ecx, edx
100026a8  dec ecx
100026a9  shl ecx, 5
100026ac  lea esi, [eax + ebx + 0x20]
100026b0  lea edi, [eax + ebx]
100026b3  mov eax, ecx
100026b5  shr ecx, 2
100026b8  rep movsd dword ptr es:[edi], dword ptr [esi]
100026ba  mov ecx, eax
100026bc  and ecx, 3
100026bf  rep movsb byte ptr es:[edi], byte ptr [esi]
100026c1  mov esi, dword ptr [0x1001bbe8]
100026c7  dec esi
100026c8  dec edx
100026c9  mov dword ptr [0x1001bbe8], esi
100026cf  sub ebx, 0x20
100026d2  jmp 0x100026d8
100026d4  mov edx, dword ptr [esp + 0x1c]
100026d8  mov eax, dword ptr [0x1001bbe8]
100026dd  inc edx
100026de  add ebx, 0x20
100026e1  cmp edx, eax
100026e3  mov dword ptr [esp + 0x1c], edx
100026e7  mov dword ptr [esp + 0x14], ebx
100026eb  jl 0x100023f6
100026f1  pop ebx
100026f2  pop esi
100026f3  pop edi
100026f4  call 0x10001830
100026f9  pop ebp
100026fa  add esp, 0x14
100026fd  ret 
