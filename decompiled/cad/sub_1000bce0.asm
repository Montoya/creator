1000bce0  mov eax, dword ptr [0x1001bc78]
1000bce5  xor ecx, ecx
1000bce7  test eax, eax
1000bce9  jle 0x1000bd24
1000bceb  mov edx, dword ptr [esp + 4]
1000bcef  push edi
1000bcf0  push esi
1000bcf1  mov eax, dword ptr [0x1001bc80]
1000bcf6  mov esi, dword ptr [0x1001bc58]
1000bcfc  mov eax, dword ptr [eax + ecx*4]
1000bcff  mov eax, dword ptr [esi + eax*4]
1000bd02  test eax, eax
1000bd04  je 0x1000bd18
1000bd06  mov edi, dword ptr [eax + 0x84]
1000bd0c  mov esi, edx
1000bd0e  not esi
1000bd10  and edi, esi
1000bd12  mov dword ptr [eax + 0x84], edi
1000bd18  mov eax, dword ptr [0x1001bc78]
1000bd1d  inc ecx
1000bd1e  cmp ecx, eax
1000bd20  jl 0x1000bcf1
1000bd22  pop esi
1000bd23  pop edi
1000bd24  ret 
