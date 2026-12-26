10008410  push esi
10008411  mov esi, dword ptr [esp + 8]
10008415  push edi
10008416  push 0
10008418  push esi
10008419  call 0x10001370
1000841e  add esp, 8
10008421  test eax, eax
10008423  je 0x100084da
10008429  mov edi, dword ptr [0x1001bc78]
1000842f  test edi, edi
10008431  je 0x100084da
10008437  mov ecx, dword ptr [eax + 0x3a]
1000843a  and ecx, 7
1000843d  cmp cl, 6
10008440  jne 0x10008482
10008442  mov ecx, dword ptr [eax + 8]
10008445  test ecx, ecx
10008447  je 0x10008452
10008449  add eax, ecx
1000844b  mov ecx, dword ptr [eax + 8]
1000844e  test ecx, ecx
10008450  jne 0x10008449
10008452  mov cl, byte ptr [eax + 0x3a]
10008455  mov dl, 2
10008457  test dl, cl
10008459  jne 0x1000847e
1000845b  mov ecx, dword ptr [eax + 0xc]
1000845e  test ecx, ecx
10008460  je 0x10008476
10008462  add eax, ecx
10008464  mov ecx, dword ptr [eax + 8]
10008467  test ecx, ecx
10008469  je 0x10008479
1000846b  add eax, ecx
1000846d  mov ecx, dword ptr [eax + 8]
10008470  test ecx, ecx
10008472  jne 0x1000846b
10008474  jmp 0x10008479
10008476  mov eax, dword ptr [eax + 0x10]
10008479  test byte ptr [eax + 0x3a], dl
1000847c  je 0x1000845b
1000847e  mov si, word ptr [eax + 6]
10008482  mov ecx, dword ptr [0x1001bc58]
10008488  mov edx, esi
1000848a  and edx, 0xffff
10008490  cmp dword ptr [ecx + edx*4], 0
10008494  jne 0x100084af
10008496  mov eax, dword ptr [eax + 0x10]
10008499  test eax, eax
1000849b  je 0x100084da
1000849d  mov si, word ptr [eax + 6]
100084a1  mov edx, esi
100084a3  and edx, 0xffff
100084a9  cmp dword ptr [ecx + edx*4], 0
100084ad  je 0x10008496
100084af  xor eax, eax
100084b1  test edi, edi
100084b3  jle 0x100084da
100084b5  mov ecx, dword ptr [0x1001bc80]
100084bb  and esi, 0xffff
100084c1  cmp dword ptr [ecx], esi
100084c3  je 0x100084d2
100084c5  inc eax
100084c6  add ecx, 4
100084c9  cmp eax, edi
100084cb  jl 0x100084c1
100084cd  xor eax, eax
100084cf  pop edi
100084d0  pop esi
100084d1  ret 
100084d2  mov eax, 1
100084d7  pop edi
100084d8  pop esi
100084d9  ret 
100084da  pop edi
100084db  pop esi
100084dc  xor eax, eax
100084de  ret 
