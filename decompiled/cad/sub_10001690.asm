10001690  push edi
10001691  mov edi, dword ptr [esp + 8]
10001695  mov eax, dword ptr [edi + 8]
10001698  test eax, eax
1000169a  je 0x100016c2
1000169c  push esi
1000169d  push ebx
1000169e  mov ebx, dword ptr [esp + 0x14]
100016a2  lea esi, [edi + eax]
100016a5  push ebx
100016a6  push esi
100016a7  call 0x10001690
100016ac  add esp, 8
100016af  push ebx
100016b0  push esi
100016b1  call 0x10018080
100016b6  mov eax, dword ptr [edi + 8]
100016b9  add esp, 8
100016bc  test eax, eax
100016be  jne 0x100016a2
100016c0  pop ebx
100016c1  pop esi
100016c2  pop edi
100016c3  ret 
