100102d0  sub esp, 0xc
100102d3  mov ecx, dword ptr [0x1001bcd4]
100102d9  push ebx
100102da  push ebp
100102db  push esi
100102dc  xor esi, esi
100102de  xor ebp, ebp
100102e0  mov si, word ptr [ecx + 0xe]
100102e4  mov bp, word ptr [ecx + 8]
100102e8  xor edx, edx
100102ea  xor eax, eax
100102ec  mov dx, word ptr [ecx + 0xa]
100102f0  mov ax, word ptr [ecx + 0xc]
100102f4  mov ecx, dword ptr [esp + 0x1c]
100102f8  mov dword ptr [esp + 0x10], esi
100102fc  mov esi, dword ptr [esp + 0x20]
10010300  push edi
10010301  mov ecx, dword ptr [ecx]
10010303  mov edi, dword ptr [esp + 0x2c]
10010307  mov ebx, dword ptr [esi]
10010309  mov esi, dword ptr [esp + 0x28]
1001030d  mov edi, dword ptr [edi]
1001030f  cmp ecx, ebp
10010311  mov esi, dword ptr [esi]
10010313  mov dword ptr [esp + 0x18], edx
10010317  mov dword ptr [esp + 0x10], eax
1001031b  jge 0x1001034f
1001031d  cmp esi, ebp
1001031f  jge 0x1001032b
10010321  xor eax, eax
10010323  pop edi
10010324  pop esi
10010325  pop ebp
10010326  pop ebx
10010327  add esp, 0xc
1001032a  ret 
1001032b  cmp ecx, ebp
1001032d  jge 0x1001034f
1001032f  mov eax, ebx
10010331  mov edx, esi
10010333  sub eax, edi
10010335  sub edx, ebp
10010337  imul eax, edx
1001033a  mov ebx, esi
1001033c  cdq 
1001033d  sub ebx, ecx
1001033f  mov ecx, ebp
10010341  idiv ebx
10010343  mov edx, dword ptr [esp + 0x18]
10010347  add eax, edi
10010349  mov ebx, eax
1001034b  mov eax, dword ptr [esp + 0x10]
1001034f  cmp esi, ebp
10010351  jge 0x10010371
10010353  mov eax, ecx
10010355  sub edi, ebx
10010357  sub eax, ebp
10010359  imul eax, edi
1001035c  mov edi, ecx
1001035e  cdq 
1001035f  sub edi, esi
10010361  mov esi, ebp
10010363  idiv edi
10010365  mov edx, dword ptr [esp + 0x18]
10010369  add eax, ebx
1001036b  mov edi, eax
1001036d  mov eax, dword ptr [esp + 0x10]
10010371  cmp ecx, edx
10010373  jle 0x100103a5
10010375  cmp esi, edx
10010377  jle 0x10010383
10010379  xor eax, eax
1001037b  pop edi
1001037c  pop esi
1001037d  pop ebp
1001037e  pop ebx
1001037f  add esp, 0xc
10010382  ret 
10010383  cmp ecx, edx
10010385  jle 0x100103a5
10010387  mov eax, esi
10010389  sub ebx, edi
1001038b  sub eax, edx
1001038d  imul eax, ebx
10010390  mov ebx, esi
10010392  cdq 
10010393  sub ebx, ecx
10010395  mov ecx, dword ptr [esp + 0x18]
10010399  idiv ebx
1001039b  mov edx, ecx
1001039d  add eax, edi
1001039f  mov ebx, eax
100103a1  mov eax, dword ptr [esp + 0x10]
100103a5  cmp esi, edx
100103a7  jle 0x100103c5
100103a9  mov eax, ecx
100103ab  sub edi, ebx
100103ad  sub eax, edx
100103af  imul eax, edi
100103b2  mov edi, ecx
100103b4  cdq 
100103b5  sub edi, esi
100103b7  mov esi, dword ptr [esp + 0x18]
100103bb  idiv edi
100103bd  add eax, ebx
100103bf  mov edi, eax
100103c1  mov eax, dword ptr [esp + 0x10]
100103c5  cmp ebx, eax
100103c7  jge 0x100103f9
100103c9  cmp edi, eax
100103cb  jge 0x100103d7
100103cd  xor eax, eax
100103cf  pop edi
100103d0  pop esi
100103d1  pop ebp
100103d2  pop ebx
100103d3  add esp, 0xc
100103d6  ret 
100103d7  cmp ebx, eax
100103d9  jge 0x100103f9
100103db  mov edx, dword ptr [esp + 0x10]
100103df  mov eax, edi
100103e1  sub eax, edx
100103e3  sub ecx, esi
100103e5  imul eax, ecx
100103e8  mov ecx, edi
100103ea  cdq 
100103eb  sub ecx, ebx
100103ed  mov ebx, dword ptr [esp + 0x10]
100103f1  idiv ecx
100103f3  add eax, esi
100103f5  mov ecx, eax
100103f7  mov eax, ebx
100103f9  cmp edi, eax
100103fb  jge 0x10010417
100103fd  mov ebp, dword ptr [esp + 0x10]
10010401  mov eax, ebx
10010403  sub eax, ebp
10010405  sub esi, ecx
10010407  imul eax, esi
1001040a  mov esi, ebx
1001040c  cdq 
1001040d  sub esi, edi
1001040f  mov edi, ebp
10010411  idiv esi
10010413  add eax, ecx
10010415  mov esi, eax
10010417  mov eax, dword ptr [esp + 0x14]
1001041b  cmp ebx, eax
1001041d  jle 0x1001044f
1001041f  cmp edi, eax
10010421  jle 0x1001042d
10010423  xor eax, eax
10010425  pop edi
10010426  pop esi
10010427  pop ebp
10010428  pop ebx
10010429  add esp, 0xc
1001042c  ret 
1001042d  cmp ebx, eax
1001042f  jle 0x1001044f
10010431  mov edx, dword ptr [esp + 0x14]
10010435  mov eax, edi
10010437  sub eax, edx
10010439  sub ecx, esi
1001043b  imul eax, ecx
1001043e  mov ecx, edi
10010440  cdq 
10010441  sub ecx, ebx
10010443  mov ebx, dword ptr [esp + 0x14]
10010447  idiv ecx
10010449  add eax, esi
1001044b  mov ecx, eax
1001044d  mov eax, ebx
1001044f  cmp edi, eax
10010451  jle 0x1001046d
10010453  mov ebp, dword ptr [esp + 0x14]
10010457  mov eax, ebx
10010459  sub eax, ebp
1001045b  sub esi, ecx
1001045d  imul eax, esi
10010460  mov esi, ebx
10010462  cdq 
10010463  sub esi, edi
10010465  mov edi, ebp
10010467  idiv esi
10010469  add eax, ecx
1001046b  mov esi, eax
1001046d  mov edx, dword ptr [esp + 0x20]
10010471  mov eax, dword ptr [esp + 0x24]
10010475  mov dword ptr [edx], ecx
10010477  mov ecx, dword ptr [esp + 0x28]
1001047b  mov edx, dword ptr [esp + 0x2c]
1001047f  mov dword ptr [eax], ebx
10010481  mov dword ptr [ecx], esi
10010483  mov eax, 1
10010488  mov dword ptr [edx], edi
1001048a  pop edi
1001048b  pop esi
1001048c  pop ebp
1001048d  pop ebx
1001048e  add esp, 0xc
10010491  ret 
