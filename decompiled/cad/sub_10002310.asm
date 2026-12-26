10002310  mov eax, dword ptr [0x1001bbec]
10002315  mov ecx, dword ptr [0x1001bbe8]
1000231b  push esi
1000231c  cmp ecx, eax
1000231e  push edi
1000231f  jl 0x10002356
10002321  add eax, 0x14
10002324  mov dword ptr [0x1001bbec], eax
10002329  shl eax, 5
1000232c  push eax
1000232d  mov eax, dword ptr [0x1001bbe4]
10002332  push eax
10002333  call dword ptr [0x1001a084]
10002339  xor ecx, ecx
1000233b  add esp, 8
1000233e  cmp eax, ecx
10002340  mov dword ptr [0x1001bbe4], eax
10002345  jne 0x1000235b
10002347  mov dword ptr [0x1001bbec], ecx
1000234d  mov dword ptr [0x1001bbe8], ecx
10002353  pop edi
10002354  pop esi
10002355  ret 
10002356  mov eax, dword ptr [0x1001bbe4]
1000235b  mov edi, dword ptr [0x1001bbe8]
10002361  mov esi, dword ptr [esp + 0xc]
10002365  shl edi, 5
10002368  add edi, eax
1000236a  mov ecx, 8
1000236f  rep movsd dword ptr es:[edi], dword ptr [esi]
10002371  mov eax, dword ptr [0x1001bbe8]
10002376  pop edi
10002377  inc eax
10002378  pop esi
10002379  mov dword ptr [0x1001bbe8], eax
1000237e  ret 
