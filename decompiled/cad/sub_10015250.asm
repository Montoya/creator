10015250  mov eax, dword ptr [esp + 4]
10015254  sub esp, 0x620
1001525a  test eax, eax
1001525c  push ebx
1001525d  push ebp
1001525e  push esi
1001525f  push edi
10015260  je 0x10015435
10015266  mov esi, dword ptr [0x1003b9e8]
1001526c  mov ebx, dword ptr [0x1003b998]
10015272  mov eax, dword ptr [esp + 0x634]
10015279  cmp word ptr [eax], 0
1001527d  jne 0x10015435
10015283  mov di, word ptr [eax + 4]
10015287  xor eax, eax
10015289  test esi, esi
1001528b  mov edx, edi
1001528d  jle 0x100152ab
1001528f  mov ebp, dword ptr [0x1003b9d8]
10015295  mov ecx, ebp
10015297  cmp word ptr [ecx], dx
1001529a  je 0x100152a6
1001529c  inc eax
1001529d  add ecx, 4
100152a0  cmp eax, esi
100152a2  jl 0x10015297
100152a4  jmp 0x100152ab
100152a6  mov dx, word ptr [ebp + eax*4 + 2]
100152ab  xor eax, eax
100152ad  test ebx, ebx
100152af  jle 0x100152c4
100152b1  mov ecx, dword ptr [0x1003b9ac]
100152b7  cmp dx, word ptr [ecx]
100152ba  je 0x100152c4
100152bc  inc eax
100152bd  add ecx, 0x44
100152c0  cmp eax, ebx
100152c2  jl 0x100152b7
100152c4  cmp eax, ebx
100152c6  jne 0x1001541c
100152cc  push 0
100152ce  push edi
100152cf  call 0x10001370
100152d4  add esp, 8
100152d7  mov dword ptr [esp + 0x14], eax
100152db  test eax, eax
100152dd  je 0x10015410
100152e3  xor edi, edi
100152e5  lea esi, [esp + 0x34]
100152e9  jmp 0x100152ef
100152eb  mov eax, dword ptr [esp + 0x14]
100152ef  mov ax, word ptr [eax + 6]
100152f3  lea ebx, [esi + 4]
100152f6  lea ebp, [esi - 4]
100152f9  push ebx
100152fa  push esi
100152fb  push ebp
100152fc  push edi
100152fd  push eax
100152fe  call 0x100012d0
10015303  add esp, 0x14
10015306  lea ecx, [esp + 0x12]
1001530a  lea edx, [esp + 0x12]
1001530e  lea eax, [esp + 0x12]
10015312  push ecx
10015313  mov ecx, dword ptr [esp + 0x18]
10015317  push edx
10015318  push eax
10015319  mov dx, word ptr [ecx + 6]
1001531d  push 0
1001531f  push edx
10015320  push ebx
10015321  push esi
10015322  push ebp
10015323  call 0x10001260
10015328  add esp, 0x20
1001532b  add esi, 0xc
1001532e  inc edi
1001532f  cmp edi, 8
10015332  jl 0x100152eb
10015334  lea eax, [esp + 0x18]
10015338  lea ecx, [esp + 0x24]
1001533c  push eax
1001533d  lea edx, [esp + 0x34]
10015341  push ecx
10015342  push edx
10015343  push 8
10015345  call 0x10015970
1001534a  mov eax, dword ptr [0x1001bc8c]
1001534f  mov edx, 1
10015354  add esp, 0x10
10015357  cmp eax, edx
10015359  jne 0x10015368
1001535b  mov edx, dword ptr [0x1003b9b0]
10015361  mov eax, 0x1003ba60
10015366  jmp 0x1001536d
10015368  mov eax, 0x1003bd40
1001536d  xor ecx, ecx
1001536f  test edx, edx
10015371  jle 0x100153b3
10015373  mov esi, dword ptr [esp + 0x20]
10015377  mov edi, dword ptr [esp + 0x1c]
1001537b  mov ebx, dword ptr [esp + 0x18]
1001537f  add eax, 0x18
10015382  cmp ebx, dword ptr [eax - 0xc]
10015385  jge 0x100153ab
10015387  mov ebp, dword ptr [esp + 0x24]
1001538b  cmp ebp, dword ptr [eax]
1001538d  jle 0x100153ab
1001538f  cmp edi, dword ptr [eax - 8]
10015392  jge 0x100153ab
10015394  mov ebp, dword ptr [esp + 0x28]
10015398  cmp ebp, dword ptr [eax + 4]
1001539b  jle 0x100153ab
1001539d  cmp esi, dword ptr [eax - 4]
100153a0  jge 0x100153ab
100153a2  mov ebp, dword ptr [esp + 0x2c]
100153a6  cmp ebp, dword ptr [eax + 8]
100153a9  jg 0x100153b3
100153ab  add eax, 0x24
100153ae  inc ecx
100153af  cmp ecx, edx
100153b1  jl 0x10015382
100153b3  cmp ecx, edx
100153b5  jge 0x10015410
100153b7  mov edi, dword ptr [esp + 0x634]
100153be  xor esi, esi
100153c0  mov si, word ptr [edi + 2]
100153c4  add esi, edi
100153c6  mov ax, word ptr [esi]
100153c9  cmp ax, 0xffff
100153cd  je 0x100153f8
100153cf  cmp ax, 8
100153d3  jne 0x100153e7
100153d5  mov eax, dword ptr [esp + 0x638]
100153dc  push eax
100153dd  push esi
100153de  push edi
100153df  call 0x10015440
100153e4  add esp, 0xc
100153e7  xor ecx, ecx
100153e9  mov cx, word ptr [esi + 2]
100153ed  add esi, ecx
100153ef  mov ax, word ptr [esi]
100153f2  cmp ax, 0xffff
100153f6  jne 0x100153cf
100153f8  mov eax, dword ptr [edi + 0x12]
100153fb  test eax, eax
100153fd  je 0x10015410
100153ff  mov edx, dword ptr [esp + 0x634]
10015406  push edx
10015407  push eax
10015408  call 0x10015250
1001540d  add esp, 8
10015410  mov esi, dword ptr [0x1003b9e8]
10015416  mov ebx, dword ptr [0x1003b998]
1001541c  mov eax, dword ptr [esp + 0x634]
10015423  mov eax, dword ptr [eax + 0xa]
10015426  test eax, eax
10015428  mov dword ptr [esp + 0x634], eax
1001542f  jne 0x10015272
10015435  pop edi
10015436  pop esi
10015437  pop ebp
10015438  pop ebx
10015439  add esp, 0x620
1001543f  ret 
