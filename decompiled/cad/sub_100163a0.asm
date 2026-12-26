100163a0  mov eax, dword ptr [0x1003b998]
100163a5  push ebx
100163a6  push ebp
100163a7  push esi
100163a8  push edi
100163a9  xor edi, edi
100163ab  cmp eax, edi
100163ad  jne 0x100163b5
100163af  mov dword ptr [0x1003b9a0], edi
100163b5  mov ecx, dword ptr [0x1003b9a8]
100163bb  mov ebp, dword ptr [0x1001a084]
100163c1  cmp eax, ecx
100163c3  jl 0x1001642b
100163c5  lea eax, [ecx + 0x32]
100163c8  mov edx, dword ptr [0x1003b9ac]
100163ce  mov ecx, eax
100163d0  shl ecx, 4
100163d3  add ecx, eax
100163d5  shl ecx, 2
100163d8  push ecx
100163d9  push edx
100163da  call ebp
100163dc  add esp, 8
100163df  cmp eax, edi
100163e1  jne 0x100163ea
100163e3  xor eax, eax
100163e5  pop edi
100163e6  pop esi
100163e7  pop ebp
100163e8  pop ebx
100163e9  ret 
100163ea  mov ebx, dword ptr [esp + 0x20]
100163ee  mov ecx, dword ptr [0x1003b9a8]
100163f4  cmp ebx, edi
100163f6  je 0x10016416
100163f8  mov edx, dword ptr [0x1003b9ac]
100163fe  cmp ebx, edx
10016400  jb 0x10016416
10016402  mov esi, ecx
10016404  shl esi, 4
10016407  add esi, ecx
10016409  lea esi, [edx + esi*4]
1001640c  cmp ebx, esi
1001640e  jae 0x10016416
10016410  mov esi, eax
10016412  sub esi, edx
10016414  add ebx, esi
10016416  add ecx, 0x32
10016419  mov dword ptr [0x1003b9ac], eax
1001641e  mov eax, dword ptr [0x1003b998]
10016423  mov dword ptr [0x1003b9a8], ecx
10016429  jmp 0x1001642f
1001642b  mov ebx, dword ptr [esp + 0x20]
1001642f  mov edx, dword ptr [0x1003b9ac]
10016435  mov ecx, eax
10016437  mov esi, dword ptr [esp + 0x18]
1001643b  shl ecx, 4
1001643e  add ecx, eax
10016440  lea eax, [edx + ecx*4]
10016443  mov ecx, dword ptr [0x1003b99c]
10016449  mov edx, dword ptr [0x1003b9a0]
1001644f  sub ecx, edx
10016451  lea edx, [esi + esi*2]
10016454  shl edx, 4
10016457  cmp ecx, edx
10016459  jge 0x100164f5
1001645f  mov dword ptr [eax + 4], edi
10016462  mov dword ptr [eax + 8], edi
10016465  mov dword ptr [eax + 0xc], edi
10016468  mov dword ptr [eax + 0x10], edi
1001646b  mov eax, dword ptr [0x1003b99c]
10016470  mov ecx, dword ptr [0x1003b9a4]
10016476  add eax, 0x2710
1001647b  push eax
1001647c  push ecx
1001647d  call ebp
1001647f  mov ebp, eax
10016481  add esp, 8
10016484  cmp ebp, edi
10016486  jne 0x1001648f
10016488  xor eax, eax
1001648a  pop edi
1001648b  pop esi
1001648c  pop ebp
1001648d  pop ebx
1001648e  ret 
1001648f  mov edx, dword ptr [0x1003b9a4]
10016495  mov edi, dword ptr [0x1003b998]
1001649b  mov ecx, ebp
1001649d  sub ecx, edx
1001649f  xor edx, edx
100164a1  test edi, edi
100164a3  jle 0x100164cb
100164a5  mov eax, dword ptr [0x1003b9ac]
100164aa  add eax, 0x10
100164ad  mov edi, dword ptr [eax - 4]
100164b0  add eax, 0x44
100164b3  add edi, ecx
100164b5  mov dword ptr [eax - 0x48], edi
100164b8  mov edi, dword ptr [eax - 0x44]
100164bb  add edi, ecx
100164bd  inc edx
100164be  mov dword ptr [eax - 0x44], edi
100164c1  mov edi, dword ptr [0x1003b998]
100164c7  cmp edx, edi
100164c9  jl 0x100164ad
100164cb  mov edx, dword ptr [0x1003b9ac]
100164d1  mov ecx, edi
100164d3  shl ecx, 4
100164d6  add ecx, edi
100164d8  mov dword ptr [0x1003b9a4], ebp
100164de  lea eax, [edx + ecx*4]
100164e1  mov ecx, dword ptr [0x1003b99c]
100164e7  add ecx, 0x2710
100164ed  xor edi, edi
100164ef  mov dword ptr [0x1003b99c], ecx
100164f5  mov cx, word ptr [esp + 0x14]
100164fa  mov edx, dword ptr [esp + 0x1c]
100164fe  mov word ptr [eax], cx
10016501  mov dword ptr [eax + 4], esi
10016504  mov dword ptr [eax + 8], edx
10016507  mov ecx, dword ptr [0x1003b9a0]
1001650d  mov edx, dword ptr [0x1003b9a4]
10016513  add edx, ecx
10016515  lea ecx, [esi + esi*2]
10016518  mov dword ptr [eax + 0xc], edx
1001651b  mov edx, dword ptr [0x1003b9a0]
10016521  mov ebp, dword ptr [0x1003b9a4]
10016527  shl ecx, 3
1001652a  add edx, ecx
1001652c  mov dword ptr [0x1003b9a0], edx
10016532  add ebp, edx
10016534  lea edx, [esi + esi*2]
10016537  mov dword ptr [eax + 0x10], ebp
1001653a  mov ebp, dword ptr [0x1003b9a0]
10016540  shl edx, 2
10016543  add ebp, edx
10016545  mov dword ptr [0x1003b9a0], ebp
1001654b  mov ebp, dword ptr [0x1003b998]
10016551  inc ebp
10016552  cmp ebx, edi
10016554  mov dword ptr [0x1003b998], ebp
1001655a  je 0x100165be
1001655c  cmp dword ptr [ebx + 4], esi
1001655f  jne 0x100165be
10016561  mov si, word ptr [ebx + 2]
10016565  lea edi, [eax + 0x2c]
10016568  mov word ptr [eax + 2], si
1001656c  lea esi, [ebx + 0x2c]
1001656f  mov ebp, dword ptr [ebx + 0x2c]
10016572  mov dword ptr [edi], ebp
10016574  mov ebp, dword ptr [esi + 4]
10016577  mov dword ptr [edi + 4], ebp
1001657a  mov esi, dword ptr [esi + 8]
1001657d  mov dword ptr [edi + 8], esi
10016580  lea esi, [ebx + 0x38]
10016583  lea edi, [eax + 0x38]
10016586  mov ebp, dword ptr [esi]
10016588  mov dword ptr [edi], ebp
1001658a  mov ebp, dword ptr [esi + 4]
1001658d  mov dword ptr [edi + 4], ebp
10016590  mov ebp, ecx
10016592  mov esi, dword ptr [esi + 8]
10016595  mov dword ptr [edi + 8], esi
10016598  mov esi, dword ptr [ebx + 0xc]
1001659b  mov edi, dword ptr [eax + 0xc]
1001659e  shr ecx, 2
100165a1  rep movsd dword ptr es:[edi], dword ptr [esi]
100165a3  mov ecx, ebp
100165a5  and ecx, 3
100165a8  rep movsb byte ptr es:[edi], byte ptr [esi]
100165aa  mov esi, dword ptr [ebx + 0x10]
100165ad  mov edi, dword ptr [eax + 0x10]
100165b0  mov ecx, edx
100165b2  shr ecx, 2
100165b5  rep movsd dword ptr es:[edi], dword ptr [esi]
100165b7  mov ecx, edx
100165b9  and ecx, 3
100165bc  rep movsb byte ptr es:[edi], byte ptr [esi]
100165be  pop edi
100165bf  pop esi
100165c0  pop ebp
100165c1  pop ebx
100165c2  ret 
