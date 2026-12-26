10016ee0  sub esp, 0x40
10016ee3  push ebx
10016ee4  push esi
10016ee5  push edi
10016ee6  xor edi, edi
10016ee8  push edi
10016ee9  call 0x10001240
10016eee  add esp, 4
10016ef1  mov bl, al
10016ef3  push edi
10016ef4  call 0x10001240
10016ef9  add esp, 4
10016efc  movsx eax, ax
10016eff  push edi
10016f00  mov dword ptr [esp + 0x28], eax
10016f04  call 0x10001240
10016f09  add esp, 4
10016f0c  mov byte ptr [esp + 0xd], al
10016f10  push edi
10016f11  call 0x10001240
10016f16  add esp, 4
10016f19  mov byte ptr [esp + 0x20], al
10016f1d  push 1
10016f1f  call 0x10001240
10016f24  add esp, 4
10016f27  mov esi, eax
10016f29  push edi
10016f2a  call 0x10001240
10016f2f  mov dword ptr [esp + 0x2c], eax
10016f33  mov dword ptr [esp + 0x30], eax
10016f37  and eax, 0xff
10016f3c  mov word ptr [esp + 0x34], 5
10016f43  mov dword ptr [esp + 0x36], eax
10016f47  mov eax, dword ptr [0x1003d1f0]
10016f4c  add esp, 4
10016f4f  mov ecx, dword ptr [eax + 0x304]
10016f55  mov eax, dword ptr [eax + 0x2b8]
10016f5b  movsx edx, word ptr [ecx]
10016f5e  mov ecx, dword ptr [eax + edx*4 + 0x180]
10016f65  lea edx, [esp + 0x2c]
10016f69  push edx
10016f6a  call dword ptr [ecx + 0x18]
10016f6d  add esp, 4
10016f70  cmp bl, 0x10
10016f73  jae 0x100171a0
10016f79  push 0x1d
10016f7b  push esi
10016f7c  call 0x10001370
10016f81  add esp, 8
10016f84  test eax, eax
10016f86  je 0x10016f9e
10016f88  mov ecx, dword ptr [esp + 0x20]
10016f8c  and ecx, 0xff
10016f92  mov al, byte ptr [eax + ecx*2 + 4]
10016f96  inc al
10016f98  mov byte ptr [esp + 0x20], al
10016f9c  jmp 0x10016fa2
10016f9e  mov al, byte ptr [esp + 0x20]
10016fa2  mov ecx, dword ptr [esp + 0x24]
10016fa6  test ecx, ecx
10016fa8  jge 0x1001713e
10016fae  push 3
10016fb0  push esi
10016fb1  call 0x10001370
10016fb6  add esp, 8
10016fb9  test eax, eax
10016fbb  je 0x10016fd4
10016fbd  mov edx, dword ptr [eax + 0x12]
10016fc0  mov dword ptr [esp + 0x14], edx
10016fc4  mov ecx, dword ptr [eax + 0x16]
10016fc7  mov dword ptr [esp + 0x18], ecx
10016fcb  mov edx, dword ptr [eax + 0x1a]
10016fce  mov dword ptr [esp + 0x1c], edx
10016fd2  jmp 0x10017018
10016fd4  push 0
10016fd6  push esi
10016fd7  call 0x10001370
10016fdc  add esp, 8
10016fdf  test eax, eax
10016fe1  je 0x10017000
10016fe3  mov ecx, dword ptr [eax + 0x1a]
10016fe6  sar ecx, 1
10016fe8  mov dword ptr [esp + 0x14], ecx
10016fec  mov edx, dword ptr [eax + 0x1e]
10016fef  sar edx, 1
10016ff1  mov dword ptr [esp + 0x18], edx
10016ff5  mov eax, dword ptr [eax + 0x22]
10016ff8  sar eax, 1
10016ffa  mov dword ptr [esp + 0x1c], eax
10016ffe  jmp 0x10017018
10017000  mov dword ptr [esp + 0x1c], 0
10017008  mov dword ptr [esp + 0x18], 0
10017010  mov dword ptr [esp + 0x14], 0
10017018  lea ecx, [esp + 0x10]
1001701c  lea edx, [esp + 0x12]
10017020  push ecx
10017021  lea eax, [esp + 0x12]
10017025  push edx
10017026  push eax
10017027  push 0
10017029  lea ecx, [esp + 0x2c]
1001702d  push esi
1001702e  lea edx, [esp + 0x2c]
10017032  push ecx
10017033  lea eax, [esp + 0x2c]
10017037  push edx
10017038  push eax
10017039  call 0x10001260
1001703e  mov ecx, dword ptr [0x1003d1f0]
10017044  mov edi, dword ptr [esp + 0x38]
10017048  add esp, 0x20
1001704b  lea edx, [esp + 0xe]
1001704f  mov esi, dword ptr [ecx + 0x194]
10017055  push edx
10017056  mov edx, dword ptr [esp + 0x20]
1001705a  mov eax, dword ptr [esi + 0x3e]
1001705d  mov ecx, dword ptr [esi + 0x3a]
10017060  sub eax, edx
10017062  mov edx, dword ptr [esi + 0x36]
10017065  sub ecx, edi
10017067  push eax
10017068  push ecx
10017069  mov ecx, dword ptr [esp + 0x20]
1001706d  sub edx, ecx
1001706f  push edx
10017070  call 0x100012a0
10017075  mov edx, dword ptr [esp + 0x24]
10017079  mov di, ax
1001707c  mov ax, word ptr [esi + 0x50]
10017080  add esp, 0x10
10017083  add ax, word ptr [esi + 0x56]
10017087  neg edi
10017089  sub edi, eax
1001708b  mov eax, dword ptr [esi + 0x36]
1001708e  cmp eax, edx
10017090  jle 0x10017098
10017092  sub eax, edx
10017094  mov edx, eax
10017096  jmp 0x1001709a
10017098  sub edx, eax
1001709a  mov ecx, dword ptr [esp + 0x18]
1001709e  mov dword ptr [esp + 0x14], edx
100170a2  mov eax, dword ptr [esi + 0x3a]
100170a5  cmp eax, ecx
100170a7  jle 0x100170ad
100170a9  sub eax, ecx
100170ab  jmp 0x100170b1
100170ad  sub ecx, eax
100170af  mov eax, ecx
100170b1  add edx, eax
100170b3  mov eax, dword ptr [esp + 0x1c]
100170b7  mov dword ptr [esp + 0x14], edx
100170bb  mov esi, dword ptr [esi + 0x3e]
100170be  cmp esi, eax
100170c0  jle 0x100170c8
100170c2  sub esi, eax
100170c4  mov eax, esi
100170c6  jmp 0x100170ca
100170c8  sub eax, esi
100170ca  lea ecx, [edx + eax]
100170cd  mov eax, dword ptr [esp + 0x24]
100170d1  neg eax
100170d3  shl eax, 7
100170d6  cdq 
100170d7  idiv ecx
100170d9  mov ecx, 0x7f
100170de  cmp eax, 0x7f
100170e1  mov dword ptr [esp + 0x14], eax
100170e5  jg 0x100170e9
100170e7  mov ecx, eax
100170e9  mov edx, edi
100170eb  mov al, bl
100170ed  sar edx, 9
100170f0  and dl, 0x7f
100170f3  or al, 0xb0
100170f5  mov byte ptr [esp + 0x3b], dl
100170f9  mov dl, bl
100170fb  or dl, 0xc0
100170fe  mov byte ptr [esp + 0x39], al
10017102  mov byte ptr [esp + 0x3c], dl
10017106  mov dl, byte ptr [esp + 0x20]
1001710a  mov byte ptr [esp + 0x3d], dl
1001710e  mov dl, byte ptr [esp + 0xd]
10017112  mov byte ptr [esp + 0x41], al
10017116  mov al, byte ptr [esp + 0x28]
1001711a  or bl, 0x90
1001711d  mov byte ptr [esp + 0x38], 0xb
10017122  mov byte ptr [esp + 0x3a], 0x37
10017127  mov byte ptr [esp + 0x3e], bl
1001712b  mov byte ptr [esp + 0x3f], dl
1001712f  mov byte ptr [esp + 0x40], cl
10017133  mov byte ptr [esp + 0x42], 0x66
10017138  mov byte ptr [esp + 0x43], al
1001713c  jmp 0x10017178
1001713e  mov byte ptr [esp + 0x3a], al
10017142  mov dl, bl
10017144  mov al, bl
10017146  or dl, 0xc0
10017149  or al, 0x90
1001714b  mov byte ptr [esp + 0x39], dl
1001714f  mov dl, byte ptr [esp + 0xd]
10017153  mov byte ptr [esp + 0x3b], al
10017157  mov al, byte ptr [esp + 0x28]
1001715b  or bl, 0xb0
1001715e  mov byte ptr [esp + 0x38], 8
10017163  mov byte ptr [esp + 0x3c], dl
10017167  mov byte ptr [esp + 0x3d], cl
1001716b  mov byte ptr [esp + 0x3e], bl
1001716f  mov byte ptr [esp + 0x3f], 0x66
10017174  mov byte ptr [esp + 0x40], al
10017178  mov eax, dword ptr [0x1003d1f0]
1001717d  mov ecx, dword ptr [eax + 0x304]
10017183  mov eax, dword ptr [eax + 0x2b8]
10017189  movsx edx, word ptr [ecx]
1001718c  mov ecx, dword ptr [eax + edx*4 + 0x180]
10017193  lea edx, [esp + 0x38]
10017197  push edx
10017198  call dword ptr [ecx + 0xc]
1001719b  add esp, 4
1001719e  mov edi, eax
100171a0  test edi, edi
100171a2  jne 0x100171b6
100171a4  push -1
100171a6  push edi
100171a7  call 0x10001220
100171ac  add esp, 8
100171af  pop edi
100171b0  pop esi
100171b1  pop ebx
100171b2  add esp, 0x40
100171b5  ret 
100171b6  mov eax, dword ptr [edi]
100171b8  push eax
100171b9  push 0
100171bb  call 0x10001220
100171c0  add esp, 8
100171c3  pop edi
100171c4  pop esi
100171c5  pop ebx
100171c6  add esp, 0x40
100171c9  ret 
