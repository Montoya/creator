100058e0  mov edx, dword ptr [0x1001bc60]
100058e6  push ebx
100058e7  mov ebx, dword ptr [0x1001bc5c]
100058ed  push ebp
100058ee  push esi
100058ef  push edi
100058f0  test edx, edx
100058f2  je 0x100059bf
100058f8  mov edi, dword ptr [esp + 0x14]
100058fc  cmp edi, edx
100058fe  jb 0x100059bf
10005904  mov esi, dword ptr [esp + 0x18]
10005908  test esi, esi
1000590a  jle 0x100059bf
10005910  mov eax, dword ptr [0x1001bc64]
10005915  lea ecx, [esi + edi]
10005918  lea ebp, [eax + edx]
1000591b  cmp ecx, ebp
1000591d  ja 0x100059bf
10005923  sub eax, edi
10005925  sub eax, esi
10005927  add eax, edx
10005929  push eax
1000592a  push ecx
1000592b  push edi
1000592c  call dword ptr [0x1001a080]
10005932  mov ecx, dword ptr [0x1001bc64]
10005938  mov eax, dword ptr [0x1001bc6c]
1000593d  add esp, 0xc
10005940  sub ecx, esi
10005942  xor edx, edx
10005944  mov dword ptr [0x1001bc64], ecx
1000594a  test eax, eax
1000594c  jle 0x100059bf
1000594e  lea eax, [ebx + 0x68]
10005951  mov ecx, dword ptr [eax - 4]
10005954  cmp ecx, edi
10005956  jbe 0x1000595d
10005958  sub ecx, esi
1000595a  mov dword ptr [eax - 4], ecx
1000595d  mov ecx, dword ptr [eax]
1000595f  cmp ecx, edi
10005961  jbe 0x10005967
10005963  sub ecx, esi
10005965  mov dword ptr [eax], ecx
10005967  mov ecx, dword ptr [eax + 4]
1000596a  cmp ecx, edi
1000596c  jbe 0x10005973
1000596e  sub ecx, esi
10005970  mov dword ptr [eax + 4], ecx
10005973  mov ecx, dword ptr [eax + 8]
10005976  cmp ecx, edi
10005978  jbe 0x1000597f
1000597a  sub ecx, esi
1000597c  mov dword ptr [eax + 8], ecx
1000597f  mov ecx, dword ptr [eax + 0xc]
10005982  cmp ecx, edi
10005984  jbe 0x1000598b
10005986  sub ecx, esi
10005988  mov dword ptr [eax + 0xc], ecx
1000598b  mov ecx, dword ptr [eax + 0x10]
1000598e  cmp ecx, edi
10005990  jbe 0x10005997
10005992  sub ecx, esi
10005994  mov dword ptr [eax + 0x10], ecx
10005997  mov ecx, dword ptr [eax + 0x18]
1000599a  cmp ecx, edi
1000599c  jbe 0x100059a3
1000599e  sub ecx, esi
100059a0  mov dword ptr [eax + 0x18], ecx
100059a3  mov ecx, dword ptr [eax + 0x2c]
100059a6  cmp ecx, edi
100059a8  jbe 0x100059af
100059aa  sub ecx, esi
100059ac  mov dword ptr [eax + 0x2c], ecx
100059af  mov ecx, dword ptr [0x1001bc6c]
100059b5  add eax, 0x98
100059ba  inc edx
100059bb  cmp edx, ecx
100059bd  jl 0x10005951
100059bf  pop edi
100059c0  pop esi
100059c1  pop ebp
100059c2  pop ebx
100059c3  ret 
