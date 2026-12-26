10014aa0  push ecx
10014aa1  mov ecx, dword ptr [0x1003d1f0]
10014aa7  mov eax, dword ptr [esp + 8]
10014aab  push esi
10014aac  mov esi, dword ptr [esp + 0x10]
10014ab0  mov edx, dword ptr [ecx + 0x290]
10014ab6  lea eax, [eax + eax*2]
10014ab9  inc eax
10014aba  mov ecx, dword ptr [edx]
10014abc  mov dl, byte ptr [eax + ecx - 1]
10014ac0  mov byte ptr [esp + 0xc], dl
10014ac4  mov dl, byte ptr [eax + ecx]
10014ac7  mov byte ptr [esp + 4], dl
10014acb  xor edx, edx
10014acd  mov dl, byte ptr [eax + ecx + 1]
10014ad1  mov eax, dword ptr [esp + 0xc]
10014ad5  mov ecx, edx
10014ad7  mov edx, dword ptr [esp + 4]
10014adb  and eax, 0xff
10014ae0  and edx, 0xff
10014ae6  lea eax, [edx + eax*2]
10014ae9  lea edx, [esi + 1]
10014aec  lea eax, [eax + eax*2]
10014aef  add ecx, eax
10014af1  mov eax, 0xcd9a6735
10014af6  imul ecx, edx
10014af9  imul ecx
10014afb  add edx, ecx
10014afd  sar edx, 0xb
10014b00  mov eax, edx
10014b02  shr eax, 0x1f
10014b05  add edx, eax
10014b07  mov eax, edx
10014b09  mov ecx, eax
10014b0b  and ecx, 0xffff
10014b11  cmp ecx, esi
10014b13  jle 0x10014b17
10014b15  mov eax, esi
10014b17  and eax, 0xffff
10014b1c  pop esi
10014b1d  pop ecx
10014b1e  ret 
