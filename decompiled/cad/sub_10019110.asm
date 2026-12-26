10019110  sub esp, 0x14
10019113  push ebx
10019114  push ebp
10019115  push esi
10019116  push edi
10019117  mov edi, dword ptr [esp + 0x28]
1001911b  push 4
1001911d  mov ax, word ptr [edi + 6]
10019121  push eax
10019122  call 0x10001370
10019127  mov ebx, eax
10019129  add esp, 8
1001912c  test ebx, ebx
1001912e  je 0x100192e1
10019134  mov ax, word ptr [edi + 6]
10019138  cmp ax, word ptr [ebx + 0xc]
1001913c  je 0x100192e1
10019142  mov ecx, dword ptr [edi + 0x1a]
10019145  mov edx, dword ptr [edi + 0x1e]
10019148  sar ecx, 1
1001914a  mov dword ptr [esp + 0x14], ecx
1001914e  mov ecx, dword ptr [edi + 0x22]
10019151  sar edx, 1
10019153  mov dword ptr [esp + 0x18], edx
10019157  lea edx, [esp + 0x28]
1001915b  sar ecx, 1
1001915d  mov dword ptr [esp + 0x1c], ecx
10019161  push edx
10019162  lea ecx, [esp + 0x14]
10019166  lea edx, [esp + 0x16]
1001916a  push ecx
1001916b  push edx
1001916c  push 0
1001916e  push eax
1001916f  lea eax, [esp + 0x30]
10019173  lea ecx, [esp + 0x2c]
10019177  push eax
10019178  lea edx, [esp + 0x2c]
1001917c  push ecx
1001917d  push edx
1001917e  call 0x10001260
10019183  mov esi, dword ptr [0x1003d1f0]
10019189  mov edx, dword ptr [esp + 0x34]
1001918d  add esp, 0x20
10019190  mov eax, dword ptr [esi + 0x194]
10019196  mov ecx, dword ptr [eax + 0x36]
10019199  mov eax, dword ptr [esp + 0x18]
1001919d  sub edx, ecx
1001919f  mov dword ptr [esp + 0x14], edx
100191a3  mov ecx, dword ptr [esi + 0x194]
100191a9  mov ebp, dword ptr [ecx + 0x3a]
100191ac  mov ecx, dword ptr [esp + 0x1c]
100191b0  sub eax, ebp
100191b2  mov dword ptr [esp + 0x18], eax
100191b6  mov ebp, dword ptr [esi + 0x194]
100191bc  sub ecx, dword ptr [ebp + 0x3e]
100191bf  test edx, edx
100191c1  mov dword ptr [esp + 0x1c], ecx
100191c5  jge 0x100191c9
100191c7  neg edx
100191c9  test eax, eax
100191cb  jge 0x100191d1
100191cd  sub edx, eax
100191cf  jmp 0x100191d3
100191d1  add edx, eax
100191d3  test ecx, ecx
100191d5  jge 0x100191db
100191d7  sub edx, ecx
100191d9  jmp 0x100191dd
100191db  add edx, ecx
100191dd  mov dword ptr [esp + 0x14], edx
100191e1  mov eax, dword ptr [esi + 0x194]
100191e7  mov ax, word ptr [eax + 0x34]
100191eb  cmp ax, 0x4000
100191ef  jge 0x100191ff
100191f1  add eax, eax
100191f3  sar edx, 1
100191f5  cmp ax, 0x4000
100191f9  jl 0x100191f1
100191fb  mov dword ptr [esp + 0x14], edx
100191ff  mov ecx, dword ptr [esi + 0x414]
10019205  mov ax, word ptr [ecx]
10019208  test ax, ax
1001920b  jl 0x10019239
1001920d  xor ecx, ecx
1001920f  test ax, ax
10019212  jle 0x1001924d
10019214  shl edx, 2
10019217  mov eax, 0x66666667
1001921c  imul edx
1001921e  sar edx, 1
10019220  mov eax, edx
10019222  shr eax, 0x1f
10019225  add edx, eax
10019227  inc ecx
10019228  mov dword ptr [esp + 0x14], edx
1001922c  mov eax, dword ptr [esi + 0x414]
10019232  cmp cx, word ptr [eax]
10019235  jl 0x10019214
10019237  jmp 0x1001924d
10019239  movsx eax, ax
1001923c  neg eax
1001923e  lea ecx, [edx + edx*4]
10019241  mov edx, ecx
10019243  sar edx, 2
10019246  dec eax
10019247  jne 0x1001923e
10019249  mov dword ptr [esp + 0x14], edx
1001924d  mov eax, dword ptr [edi + 0x10]
10019250  mov si, word ptr [edi + 6]
10019254  xor ebp, ebp
10019256  mov dword ptr [esp + 0x20], eax
1001925a  test edi, edi
1001925c  je 0x100192d7
1001925e  test si, si
10019261  je 0x100192d7
10019263  test ebp, ebp
10019265  jne 0x10019280
10019267  test ebx, ebx
10019269  je 0x1001927e
1001926b  cmp edx, dword ptr [ebx + 4]
1001926e  jl 0x1001927e
10019270  cmp edx, dword ptr [ebx + 8]
10019273  jge 0x10019280
10019275  test dword ptr [edi + 0x3e], 0x2000000
1001927c  jne 0x10019280
1001927e  mov ebp, edi
10019280  test ebx, ebx
10019282  je 0x100192d7
10019284  mov ax, word ptr [ebx + 0xc]
10019288  movsx ecx, si
1001928b  mov edx, eax
1001928d  and edx, 0xffff
10019293  cmp ecx, edx
10019295  je 0x100192d7
10019297  mov esi, eax
10019299  test si, si
1001929c  je 0x100192d7
1001929e  push 0
100192a0  push esi
100192a1  call 0x10001370
100192a6  mov edi, eax
100192a8  add esp, 8
100192ab  test edi, edi
100192ad  je 0x100192d7
100192af  mov eax, dword ptr [esp + 0x20]
100192b3  mov ecx, dword ptr [edi + 0x10]
100192b6  cmp ecx, eax
100192b8  jne 0x100192cd
100192ba  push 4
100192bc  push esi
100192bd  call 0x10001370
100192c2  mov edx, dword ptr [esp + 0x1c]
100192c6  add esp, 8
100192c9  mov ebx, eax
100192cb  jmp 0x1001925e
100192cd  xor eax, eax
100192cf  pop edi
100192d0  pop esi
100192d1  pop ebp
100192d2  pop ebx
100192d3  add esp, 0x14
100192d6  ret 
100192d7  mov eax, ebp
100192d9  pop edi
100192da  pop esi
100192db  pop ebp
100192dc  pop ebx
100192dd  add esp, 0x14
100192e0  ret 
100192e1  mov eax, edi
100192e3  pop edi
100192e4  pop esi
100192e5  pop ebp
100192e6  pop ebx
100192e7  add esp, 0x14
100192ea  ret 
