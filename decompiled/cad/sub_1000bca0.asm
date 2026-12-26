1000bca0  mov eax, dword ptr [0x1001bc78]
1000bca5  xor ecx, ecx
1000bca7  test eax, eax
1000bca9  jle 0x1000bcd6
1000bcab  mov edx, dword ptr [esp + 4]
1000bcaf  push esi
1000bcb0  mov eax, dword ptr [0x1001bc80]
1000bcb5  mov esi, dword ptr [0x1001bc58]
1000bcbb  mov eax, dword ptr [eax + ecx*4]
1000bcbe  mov eax, dword ptr [esi + eax*4]
1000bcc1  test eax, eax
1000bcc3  je 0x1000bccb
1000bcc5  or dword ptr [eax + 0x84], edx
1000bccb  mov eax, dword ptr [0x1001bc78]
1000bcd0  inc ecx
1000bcd1  cmp ecx, eax
1000bcd3  jl 0x1000bcb0
1000bcd5  pop esi
1000bcd6  ret 
