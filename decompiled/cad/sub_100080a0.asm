100080a0  mov eax, dword ptr [0x1001bc58]
100080a5  push esi
100080a6  push edi
100080a7  mov edi, dword ptr [esp + 0xc]
100080ab  mov esi, dword ptr [eax + edi*4]
100080ae  test esi, esi
100080b0  jne 0x100080b8
100080b2  or eax, 0xffffffff
100080b5  pop edi
100080b6  pop esi
100080b7  ret 
100080b8  mov eax, dword ptr [esi + 0x84]
100080be  test eax, 0x8000000
100080c3  jne 0x1000814c
100080c9  test eax, 0x800000
100080ce  jne 0x1000814c
100080d0  mov ecx, dword ptr [0x1001bc84]
100080d6  test ecx, ecx
100080d8  je 0x100080e1
100080da  test eax, 0x10000000
100080df  jne 0x1000814c
100080e1  mov eax, dword ptr [0x1001bc7c]
100080e6  mov ecx, dword ptr [0x1001bc78]
100080ec  cmp ecx, eax
100080ee  jl 0x10008120
100080f0  mov edx, dword ptr [0x1001bc80]
100080f6  lea ecx, [eax*4 + 0x190]
100080fd  push ecx
100080fe  push edx
100080ff  call dword ptr [0x1001a084]
10008105  add esp, 8
10008108  mov dword ptr [0x1001bc80], eax
1000810d  test eax, eax
1000810f  jne 0x10008117
10008111  or eax, 0xffffffff
10008114  pop edi
10008115  pop esi
10008116  ret 
10008117  add dword ptr [0x1001bc7c], 0x64
1000811e  jmp 0x10008125
10008120  mov eax, dword ptr [0x1001bc80]
10008125  mov ecx, dword ptr [0x1001bc78]
1000812b  mov dword ptr [eax + ecx*4], edi
1000812e  mov ecx, dword ptr [0x1001bc78]
10008134  inc ecx
10008135  mov dword ptr [0x1001bc78], ecx
1000813b  mov eax, dword ptr [esi + 0x84]
10008141  or eax, 0x8000000
10008146  mov dword ptr [esi + 0x84], eax
1000814c  pop edi
1000814d  xor eax, eax
1000814f  pop esi
10008150  ret 
