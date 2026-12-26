1000c060  sub esp, 0x2c
1000c063  mov eax, dword ptr [0x1001bc78]
1000c068  push ebx
1000c069  push ebp
1000c06a  xor ebp, ebp
1000c06c  push esi
1000c06d  cmp eax, ebp
1000c06f  push edi
1000c070  mov dword ptr [esp + 0x24], ebp
1000c074  mov dword ptr [esp + 0x28], ebp
1000c078  jle 0x1000c0a9
1000c07a  shl eax, 2
1000c07d  push eax
1000c07e  call dword ptr [0x1001a088]
1000c084  add esp, 4
1000c087  cmp eax, ebp
1000c089  mov dword ptr [esp + 0x24], eax
1000c08d  je 0x1000c0a9
1000c08f  mov ecx, dword ptr [0x1001bc78]
1000c095  mov esi, dword ptr [0x1001bc80]
1000c09b  mov edi, eax
1000c09d  rep movsd dword ptr es:[edi], dword ptr [esi]
1000c09f  mov ecx, dword ptr [0x1001bc78]
1000c0a5  mov dword ptr [esp + 0x28], ecx
1000c0a9  mov edx, dword ptr [esp + 0x40]
1000c0ad  push 5
1000c0af  push edx
1000c0b0  call 0x10007900
1000c0b5  mov ebx, dword ptr [0x1001bc78]
1000c0bb  add esp, 8
1000c0be  xor esi, esi
1000c0c0  xor edi, edi
1000c0c2  xor eax, eax
1000c0c4  xor ecx, ecx
1000c0c6  xor edx, edx
1000c0c8  mov dword ptr [esp + 0x38], eax
1000c0cc  test ebx, ebx
1000c0ce  mov dword ptr [esp + 0x34], ecx
1000c0d2  mov dword ptr [esp + 0x30], edx
1000c0d6  mov dword ptr [esp + 0x40], edx
1000c0da  jle 0x1000c212
1000c0e0  mov eax, dword ptr [0x1001bc80]
1000c0e5  mov ecx, dword ptr [esp + 0x40]
1000c0e9  push 0
1000c0eb  mov dx, word ptr [eax + ecx*4]
1000c0ef  push edx
1000c0f0  call 0x10001370
1000c0f5  add esp, 8
1000c0f8  xor ebx, ebx
1000c0fa  mov dword ptr [esp + 0x2c], eax
1000c0fe  mov dword ptr [esp + 0x20], ebx
1000c102  jmp 0x1000c108
1000c104  mov eax, dword ptr [esp + 0x2c]
1000c108  xor ecx, ecx
1000c10a  test bl, 1
1000c10d  mov dword ptr [esp + 0x1c], ecx
1000c111  mov dword ptr [esp + 0x18], ecx
1000c115  mov dword ptr [esp + 0x14], ecx
1000c119  je 0x1000c122
1000c11b  mov edx, dword ptr [eax + 0x1a]
1000c11e  mov dword ptr [esp + 0x14], edx
1000c122  test bl, 2
1000c125  je 0x1000c12e
1000c127  mov edx, dword ptr [eax + 0x1e]
1000c12a  mov dword ptr [esp + 0x18], edx
1000c12e  test bl, 4
1000c131  je 0x1000c13a
1000c133  mov eax, dword ptr [eax + 0x22]
1000c136  mov dword ptr [esp + 0x1c], eax
1000c13a  lea edx, [esp + 0x12]
1000c13e  lea eax, [esp + 0x12]
1000c142  push edx
1000c143  lea edx, [esp + 0x16]
1000c147  push eax
1000c148  mov eax, dword ptr [0x1001bc80]
1000c14d  push edx
1000c14e  push ecx
1000c14f  mov ecx, dword ptr [esp + 0x50]
1000c153  mov dx, word ptr [eax + ecx*4]
1000c157  lea eax, [esp + 0x2c]
1000c15b  push edx
1000c15c  lea ecx, [esp + 0x2c]
1000c160  push eax
1000c161  lea edx, [esp + 0x2c]
1000c165  push ecx
1000c166  push edx
1000c167  call 0x10001260
1000c16c  mov eax, dword ptr [esp + 0x60]
1000c170  add esp, 0x20
1000c173  test eax, eax
1000c175  jne 0x1000c19b
1000c177  test ebx, ebx
1000c179  jne 0x1000c19b
1000c17b  mov eax, dword ptr [esp + 0x14]
1000c17f  mov ecx, dword ptr [esp + 0x18]
1000c183  mov edx, dword ptr [esp + 0x1c]
1000c187  mov dword ptr [esp + 0x30], eax
1000c18b  mov dword ptr [esp + 0x34], ecx
1000c18f  mov dword ptr [esp + 0x38], edx
1000c193  mov ebp, eax
1000c195  mov edi, ecx
1000c197  mov esi, edx
1000c199  jmp 0x1000c1e1
1000c19b  mov edx, dword ptr [esp + 0x14]
1000c19f  mov eax, dword ptr [esp + 0x30]
1000c1a3  cmp edx, eax
1000c1a5  jge 0x1000c1ab
1000c1a7  mov dword ptr [esp + 0x30], edx
1000c1ab  mov ecx, dword ptr [esp + 0x18]
1000c1af  mov eax, dword ptr [esp + 0x34]
1000c1b3  cmp ecx, eax
1000c1b5  jge 0x1000c1bb
1000c1b7  mov dword ptr [esp + 0x34], ecx
1000c1bb  mov eax, dword ptr [esp + 0x1c]
1000c1bf  mov ebx, dword ptr [esp + 0x38]
1000c1c3  cmp eax, ebx
1000c1c5  jge 0x1000c1cb
1000c1c7  mov dword ptr [esp + 0x38], eax
1000c1cb  cmp edx, ebp
1000c1cd  jle 0x1000c1d1
1000c1cf  mov ebp, edx
1000c1d1  cmp ecx, edi
1000c1d3  jle 0x1000c1d7
1000c1d5  mov edi, ecx
1000c1d7  cmp eax, esi
1000c1d9  jle 0x1000c1dd
1000c1db  mov esi, eax
1000c1dd  mov ebx, dword ptr [esp + 0x20]
1000c1e1  inc ebx
1000c1e2  cmp ebx, 8
1000c1e5  mov dword ptr [esp + 0x20], ebx
1000c1e9  jl 0x1000c104
1000c1ef  mov eax, dword ptr [esp + 0x40]
1000c1f3  mov ecx, dword ptr [0x1001bc78]
1000c1f9  inc eax
1000c1fa  cmp eax, ecx
1000c1fc  mov dword ptr [esp + 0x40], eax
1000c200  jl 0x1000c0e0
1000c206  mov eax, dword ptr [esp + 0x38]
1000c20a  mov ecx, dword ptr [esp + 0x34]
1000c20e  mov edx, dword ptr [esp + 0x30]
1000c212  mov ebx, dword ptr [esp + 0x44]
1000c216  sub ebp, edx
1000c218  sub edi, ecx
1000c21a  sub esi, eax
1000c21c  mov dword ptr [ebx], edx
1000c21e  mov ebx, dword ptr [esp + 0x48]
1000c222  mov edx, dword ptr [esp + 0x50]
1000c226  mov dword ptr [ebx], ecx
1000c228  mov ebx, dword ptr [esp + 0x4c]
1000c22c  mov ecx, dword ptr [esp + 0x54]
1000c230  mov dword ptr [ebx], eax
1000c232  mov eax, dword ptr [esp + 0x24]
1000c236  mov dword ptr [edx], ebp
1000c238  mov edx, dword ptr [esp + 0x58]
1000c23c  mov dword ptr [ecx], edi
1000c23e  test eax, eax
1000c240  mov dword ptr [edx], esi
1000c242  jne 0x1000c251
1000c244  mov dword ptr [0x1001bc78], eax
1000c249  pop edi
1000c24a  pop esi
1000c24b  pop ebp
1000c24c  pop ebx
1000c24d  add esp, 0x2c
1000c250  ret 
1000c251  mov ecx, dword ptr [esp + 0x28]
1000c255  mov edi, dword ptr [0x1001bc80]
1000c25b  mov esi, eax
1000c25d  mov dword ptr [0x1001bc78], ecx
1000c263  rep movsd dword ptr es:[edi], dword ptr [esi]
1000c265  push eax
1000c266  call dword ptr [0x1001a094]
1000c26c  add esp, 4
1000c26f  pop edi
1000c270  pop esi
1000c271  pop ebp
1000c272  pop ebx
1000c273  add esp, 0x2c
1000c276  ret 
