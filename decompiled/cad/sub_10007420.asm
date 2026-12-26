10007420  push ebx
10007421  push ebp
10007422  push esi
10007423  mov esi, dword ptr [esp + 0x10]
10007427  push edi
10007428  mov edi, dword ptr [esp + 0x18]
1000742c  mov ebp, 0xffffc000
10007431  mov ax, word ptr [esi + 6]
10007435  push 3
10007437  push eax
10007438  call 0x10001370
1000743d  mov ecx, eax
1000743f  add esp, 8
10007442  test ecx, ecx
10007444  je 0x10007496
10007446  mov eax, dword ptr [esi + 0x1a]
10007449  mov ebx, dword ptr [esi + 0x26]
1000744c  cdq 
1000744d  sub eax, edx
1000744f  mov edx, dword ptr [ecx + 0x1a]
10007452  sar eax, 1
10007454  neg eax
10007456  sub eax, edx
10007458  mov edx, dword ptr [edi + 0x30]
1000745b  add eax, edx
1000745d  mov edx, dword ptr [esi + 0x2e]
10007460  sub eax, edx
10007462  push 2
10007464  mov dword ptr [esi + 0x26], eax
10007467  mov eax, dword ptr [esi + 0x22]
1000746a  cdq 
1000746b  sub eax, edx
1000746d  mov edx, dword ptr [ecx + 0x12]
10007470  sar eax, 1
10007472  sub edx, eax
10007474  push 8
10007476  add edx, ebx
10007478  push edi
10007479  mov dword ptr [esi + 0x2e], edx
1000747c  add word ptr [ecx + 6], bp
10007480  add word ptr [ecx + 0xc], bp
10007484  push esi
10007485  call 0x10005b80
1000748a  add esp, 0x10
1000748d  push edi
1000748e  push esi
1000748f  call 0x1000bb40
10007494  jmp 0x100074a6
10007496  mov eax, dword ptr [esi + 8]
10007499  test eax, eax
1000749b  je 0x100074a9
1000749d  add eax, esi
1000749f  push edi
100074a0  push eax
100074a1  call 0x10007420
100074a6  add esp, 8
100074a9  mov eax, dword ptr [esi + 0xc]
100074ac  add esi, eax
100074ae  test eax, eax
100074b0  jne 0x10007431
100074b6  pop edi
100074b7  pop esi
100074b8  pop ebp
100074b9  pop ebx
100074ba  ret 
