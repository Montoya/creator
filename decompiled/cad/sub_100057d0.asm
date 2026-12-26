100057d0  push ecx
100057d1  mov ecx, dword ptr [0x1001bc60]
100057d7  mov eax, dword ptr [0x1001bc5c]
100057dc  push ebx
100057dd  push ebp
100057de  push esi
100057df  push edi
100057e0  test ecx, ecx
100057e2  mov dword ptr [esp + 0x10], eax
100057e6  je 0x100058d1
100057ec  mov ebp, dword ptr [esp + 0x18]
100057f0  cmp ebp, ecx
100057f2  jb 0x100058d1
100057f8  mov ebx, dword ptr [esp + 0x20]
100057fc  test ebx, ebx
100057fe  jle 0x100058d1
10005804  mov edx, dword ptr [0x1001bc68]
1000580a  lea eax, [ebx + ebp]
1000580d  add edx, ecx
1000580f  cmp eax, edx
10005811  ja 0x100058d1
10005817  mov edx, dword ptr [0x1001bc64]
1000581d  sub edx, ebp
1000581f  add edx, ecx
10005821  push edx
10005822  push ebp
10005823  push eax
10005824  call dword ptr [0x1001a080]
1000582a  mov esi, dword ptr [esp + 0x28]
1000582e  mov ecx, ebx
10005830  mov eax, ecx
10005832  mov edi, ebp
10005834  shr ecx, 2
10005837  rep movsd dword ptr es:[edi], dword ptr [esi]
10005839  mov ecx, eax
1000583b  add esp, 0xc
1000583e  and ecx, 3
10005841  xor edx, edx
10005843  rep movsb byte ptr es:[edi], byte ptr [esi]
10005845  mov ecx, dword ptr [0x1001bc64]
1000584b  mov eax, dword ptr [0x1001bc6c]
10005850  add ecx, ebx
10005852  test eax, eax
10005854  mov dword ptr [0x1001bc64], ecx
1000585a  jle 0x100058d1
1000585c  mov ecx, dword ptr [esp + 0x10]
10005860  lea eax, [ecx + 0x68]
10005863  mov ecx, dword ptr [eax - 4]
10005866  cmp ecx, ebp
10005868  jb 0x1000586f
1000586a  add ecx, ebx
1000586c  mov dword ptr [eax - 4], ecx
1000586f  mov ecx, dword ptr [eax]
10005871  cmp ecx, ebp
10005873  jb 0x10005879
10005875  add ecx, ebx
10005877  mov dword ptr [eax], ecx
10005879  mov ecx, dword ptr [eax + 4]
1000587c  cmp ecx, ebp
1000587e  jb 0x10005885
10005880  add ecx, ebx
10005882  mov dword ptr [eax + 4], ecx
10005885  mov ecx, dword ptr [eax + 8]
10005888  cmp ecx, ebp
1000588a  jb 0x10005891
1000588c  add ecx, ebx
1000588e  mov dword ptr [eax + 8], ecx
10005891  mov ecx, dword ptr [eax + 0xc]
10005894  cmp ecx, ebp
10005896  jb 0x1000589d
10005898  add ecx, ebx
1000589a  mov dword ptr [eax + 0xc], ecx
1000589d  mov ecx, dword ptr [eax + 0x10]
100058a0  cmp ecx, ebp
100058a2  jb 0x100058a9
100058a4  add ecx, ebx
100058a6  mov dword ptr [eax + 0x10], ecx
100058a9  mov ecx, dword ptr [eax + 0x18]
100058ac  cmp ecx, ebp
100058ae  jb 0x100058b5
100058b0  add ecx, ebx
100058b2  mov dword ptr [eax + 0x18], ecx
100058b5  mov ecx, dword ptr [eax + 0x2c]
100058b8  cmp ecx, ebp
100058ba  jb 0x100058c1
100058bc  add ecx, ebx
100058be  mov dword ptr [eax + 0x2c], ecx
100058c1  mov ecx, dword ptr [0x1001bc6c]
100058c7  add eax, 0x98
100058cc  inc edx
100058cd  cmp edx, ecx
100058cf  jl 0x10005863
100058d1  pop edi
100058d2  pop esi
100058d3  pop ebp
100058d4  pop ebx
100058d5  pop ecx
100058d6  ret 
