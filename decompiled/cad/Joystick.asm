10002850  sub esp, 0x38
10002853  push ebx
10002854  push ebp
10002855  push esi
10002856  push edi
10002857  push 0
10002859  call 0x10001240
1000285e  add esp, 4
10002861  mov esi, eax
10002863  push 0x43
10002865  call 0x100013d0
1000286a  add esp, 4
1000286d  mov edi, eax
1000286f  push 0x43
10002871  call 0x100013d0
10002876  add esp, 4
10002879  mov dword ptr [esp + 0x10], eax
1000287d  push 0x43
1000287f  call 0x100013d0
10002884  add esp, 4
10002887  mov ebp, eax
10002889  push 0x43
1000288b  call 0x100013d0
10002890  add esp, 4
10002893  cmp esi, 1
10002896  mov ebx, eax
10002898  je 0x100028b8
1000289a  cmp esi, 2
1000289d  je 0x100028b8
1000289f  push 0
100028a1  push 1
100028a3  push 0x1001b0b8
100028a8  call 0x10001300
100028ad  add esp, 0xc
100028b0  pop edi
100028b1  pop esi
100028b2  pop ebp
100028b3  pop ebx
100028b4  add esp, 0x38
100028b7  ret 
100028b8  xor ecx, ecx
100028ba  cmp esi, 1
100028bd  lea eax, [esp + 0x14]
100028c1  mov dword ptr [esp + 0x18], 0xff
100028c9  setne cl
100028cc  push eax
100028cd  push ecx
100028ce  mov dword ptr [esp + 0x1c], 0x34
100028d6  call dword ptr [0x1001a0d8]
100028dc  test eax, eax
100028de  jne 0x10002950
100028e0  test ebx, ebx
100028e2  je 0x100028ea
100028e4  mov edx, dword ptr [esp + 0x1c]
100028e8  mov dword ptr [ebx], edx
100028ea  test ebp, ebp
100028ec  je 0x100028f5
100028ee  mov eax, dword ptr [esp + 0x20]
100028f2  mov dword ptr [ebp], eax
100028f5  mov eax, dword ptr [esp + 0x10]
100028f9  test eax, eax
100028fb  je 0x10002903
100028fd  mov ecx, dword ptr [esp + 0x24]
10002901  mov dword ptr [eax], ecx
10002903  test edi, edi
10002905  je 0x10002950
10002907  mov dword ptr [edi], 0
1000290d  mov edx, dword ptr [esp + 0x38]
10002911  lea eax, [edx - 1]
10002914  cmp eax, 7
10002917  ja 0x10002950
10002919  jmp dword ptr [eax*4 + 0x10002958] ; 0=10002920, 1=1000292e, 2=10002950, 3=1000293c, 4=10002950, 5=10002950, 6=10002950, 7=1000294a
10002920  mov dword ptr [edi], 0x3e9
10002926  pop edi
10002927  pop esi
10002928  pop ebp
10002929  pop ebx
1000292a  add esp, 0x38
1000292d  ret 
1000292e  mov dword ptr [edi], 0x3ea
10002934  pop edi
10002935  pop esi
10002936  pop ebp
10002937  pop ebx
10002938  add esp, 0x38
1000293b  ret 
1000293c  mov dword ptr [edi], 0x3eb
10002942  pop edi
10002943  pop esi
10002944  pop ebp
10002945  pop ebx
10002946  add esp, 0x38
10002949  ret 
1000294a  mov dword ptr [edi], 0x3ec
10002950  pop edi
10002951  pop esi
10002952  pop ebp
10002953  pop ebx
10002954  add esp, 0x38
10002957  ret 
