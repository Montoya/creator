10003a80  sub esp, 0x10
10003a83  push esi
10003a84  push edi
10003a85  push 0
10003a87  mov dword ptr [0x1001bbf0], 1
10003a91  call 0x10001240
10003a96  add esp, 4
10003a99  mov edi, eax
10003a9b  push 1
10003a9d  call 0x10001240
10003aa2  add esp, 4
10003aa5  mov esi, eax
10003aa7  lea eax, [esp + 8]
10003aab  mov word ptr [esp + 8], si
10003ab0  push eax
10003ab1  push 0xe
10003ab3  push 4
10003ab5  call 0x10019510
10003aba  add esp, 0xc
10003abd  push edi
10003abe  push esi
10003abf  call 0x10004a60
10003ac4  add esp, 8
10003ac7  push eax
10003ac8  push 0
10003aca  call 0x10001220
10003acf  add esp, 8
10003ad2  mov dword ptr [0x1001bbf0], 0
10003adc  pop edi
10003add  pop esi
10003ade  add esp, 0x10
10003ae1  ret 
