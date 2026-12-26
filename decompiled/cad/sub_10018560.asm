10018560  sub esp, 0x78
10018563  push ebx
10018564  mov ebx, dword ptr [esp + 0x84]
1001856b  xor eax, eax
1001856d  push ebp
1001856e  mov al, byte ptr [ebx + 6]
10018571  push esi
10018572  shr eax, 3
10018575  sub eax, 2
10018578  mov esi, 5
1001857d  push edi
1001857e  mov dword ptr [esp + 0x30], eax
10018582  xor edi, edi
10018584  mov dword ptr [esp + 0x14], 0x10
1001858c  mov dword ptr [esp + 0x10], esi
10018590  jmp 0x1001859a
10018592  mov edi, dword ptr [esp + 0x7c]
10018596  mov esi, dword ptr [esp + 0x10]
1001859a  mov ebp, dword ptr [esp + 0x14]
1001859e  push ebp
1001859f  push edi
100185a0  push ebx
100185a1  call 0x10007510
100185a6  add esp, 0xc
100185a9  mov dword ptr [esp + 0x40], eax
100185ad  test eax, eax
100185af  jne 0x10018672
100185b5  cmp ebp, 0x10
100185b8  jne 0x100185f7
100185ba  cmp dword ptr [esp + 0x30], 0xf
100185bf  jl 0x100185f7
100185c1  mov ebp, 0x40
100185c6  xor edi, edi
100185c8  push ebp
100185c9  mov esi, 0xa
100185ce  push edi
100185cf  push ebx
100185d0  mov dword ptr [esp + 0x20], ebp
100185d4  mov dword ptr [esp + 0x1c], esi
100185d8  call 0x10007510
100185dd  add esp, 0xc
100185e0  mov dword ptr [esp + 0x40], eax
100185e4  test eax, eax
100185e6  je 0x100185f7
100185e8  cmp byte ptr [eax + 8], 9
100185ec  jne 0x100185f7
100185ee  mov esi, 9
100185f3  mov dword ptr [esp + 0x10], esi
100185f7  cmp ebp, 0x40
100185fa  je 0x10018601
100185fc  cmp ebp, 0x10
100185ff  jne 0x10018633
10018601  test eax, eax
10018603  jne 0x10018633
10018605  mov ecx, dword ptr [0x1003b9e4]
1001860b  test ch, 0x80
1001860e  je 0x10018633
10018610  mov ebp, 0x20
10018615  xor edi, edi
10018617  push ebp
10018618  mov esi, 4
1001861d  push edi
1001861e  push ebx
1001861f  mov dword ptr [esp + 0x20], ebp
10018623  mov dword ptr [esp + 0x1c], esi
10018627  call 0x10007510
1001862c  add esp, 0xc
1001862f  mov dword ptr [esp + 0x40], eax
10018633  cmp ebp, 0x20
10018636  jne 0x1001866a
10018638  cmp esi, 4
1001863b  jne 0x1001866a
1001863d  test eax, eax
1001863f  jne 0x10018672
10018641  mov ecx, dword ptr [0x1003b9e4]
10018647  test ch, 0x80
1001864a  je 0x1001866a
1001864c  xor edi, edi
1001864e  push ebp
1001864f  mov esi, 6
10018654  push edi
10018655  push ebx
10018656  mov dword ptr [esp + 0x20], ebp
1001865a  mov dword ptr [esp + 0x1c], esi
1001865e  call 0x10007510
10018663  add esp, 0xc
10018666  mov dword ptr [esp + 0x40], eax
1001866a  test eax, eax
1001866c  je 0x10019103
10018672  mov edx, dword ptr [eax + 0xc]
10018675  mov ecx, dword ptr [eax + 0x14]
10018678  mov ebp, dword ptr [eax + 0x10]
1001867b  inc edi
1001867c  mov dword ptr [esp + 0x7c], edi
10018680  lea edi, [edx + ecx]
10018683  mov dword ptr [esp + 0x78], edi
10018687  mov edi, dword ptr [eax + 0x18]
1001868a  mov dword ptr [esp + 0x28], ebp
1001868e  add ebp, edi
10018690  mov dword ptr [esp + 0x74], ebp
10018694  mov ebp, dword ptr [0x1001b6d0]
1001869a  cmp esi, 9
1001869d  mov dword ptr [esp + 0x34], edx
100186a1  je 0x100186f7
100186a3  cmp esi, 0xa
100186a6  jne 0x100186be
100186a8  lea esi, [ebp + ebp]
100186ac  mov dword ptr [esp + 0x2c], 2
100186b4  mov dword ptr [esp + 0x70], esi
100186b8  fild dword ptr [esp + 0x70]
100186bc  jmp 0x100186d7
100186be  cmp esi, 5
100186c1  jne 0x100186eb
100186c3  lea esi, [ebp + ebp]
100186c7  mov dword ptr [esp + 0x2c], 2
100186cf  mov dword ptr [esp + 0x70], esi
100186d3  fild dword ptr [esp + 0x70]
100186d7  mov esi, dword ptr [esp + 0x28]
100186db  inc edx
100186dc  fstp dword ptr [esp + 0x3c]
100186e0  inc esi
100186e1  mov dword ptr [esp + 0x34], edx
100186e5  mov dword ptr [esp + 0x28], esi
100186e9  jmp 0x10018709
100186eb  test dword ptr [0x1003b9e4], 0x8000
100186f5  je 0x10018709
100186f7  fild dword ptr [0x1001b6d0]
100186fd  mov dword ptr [esp + 0x2c], 1
10018705  fstp dword ptr [esp + 0x3c]
10018709  dec edx
1001870a  imul edx, ebp
1001870d  mov dword ptr [esp + 0x50], edx
10018711  mov edx, dword ptr [eax + 4]
10018714  imul edx, dword ptr [0x1001b6d4]
1001871b  mov dword ptr [esp + 0x44], edx
1001871f  mov edx, dword ptr [esp + 0x28]
10018723  lea esi, [edx - 1]
10018726  mov edx, ebp
10018728  imul edx, esi
1001872b  mov esi, dword ptr [esp + 0x2c]
1001872f  mov dword ptr [esp + 0x58], edx
10018733  sub ecx, esi
10018735  inc ecx
10018736  imul ecx, ebp
10018739  mov dword ptr [esp + 0x4c], ecx
1001873d  mov ecx, dword ptr [esp + 0x14]
10018741  cmp ecx, 0x40
10018744  jne 0x10018757
10018746  mov eax, dword ptr [eax + 0x1c]
10018749  imul eax, dword ptr [0x1001b6d4]
10018750  cdq 
10018751  sub eax, edx
10018753  sar eax, 1
10018755  jmp 0x10018762
10018757  fld dword ptr [0x1001b6e4]
1001875d  call 0x10019e30
10018762  fild dword ptr [esp + 0x50]
10018766  sub edi, esi
10018768  mov dword ptr [esp + 0x38], eax
1001876c  inc edi
1001876d  push ecx
1001876e  fstp dword ptr [esp + 0x24]
10018772  imul edi, ebp
10018775  fild dword ptr [esp + 0x48]
10018779  fstp dword ptr [esp + 0x20]
1001877d  fild dword ptr [esp + 0x3c]
10018781  fstp dword ptr [esp + 0x64]
10018785  mov eax, dword ptr [esp + 0x64]
10018789  mov dword ptr [esp + 0x60], edi
1001878d  fild dword ptr [esp + 0x60]
10018791  mov edx, dword ptr [esp + 0x24]
10018795  fstp dword ptr [esp]
10018798  fild dword ptr [esp + 0x50]
1001879c  push eax
1001879d  push ecx
1001879e  fstp dword ptr [esp]
100187a1  fild dword ptr [esp + 0x64]
100187a5  push ecx
100187a6  mov ecx, dword ptr [esp + 0x2c]
100187aa  fstp dword ptr [esp]
100187ad  push ecx
100187ae  push edx
100187af  call 0x10017dc0
100187b4  add esp, 0x18
100187b7  test al, al
100187b9  jne 0x10018592
100187bf  fld dword ptr [esp + 0x1c]
100187c3  and eax, 0xff00
100187c8  mov dword ptr [esp + 0x48], 0
100187d0  neg eax
100187d2  sbb eax, eax
100187d4  inc eax
100187d5  mov dword ptr [esp + 0x84], eax
100187dc  call 0x10019e30
100187e1  mov esi, dword ptr [esp + 0x8c]
100187e8  cmp eax, dword ptr [esi + 0x1e]
100187eb  jge 0x1001896a
100187f1  mov eax, dword ptr [esi + 8]
100187f4  xor ecx, ecx
100187f6  cmp eax, ecx
100187f8  mov dword ptr [esp + 0x6c], ecx
100187fc  mov dword ptr [esp + 0x68], ecx
10018800  mov dword ptr [esp + 0x64], ecx
10018804  mov dword ptr [esp + 0x48], esi
10018808  je 0x1001896a
1001880e  mov ecx, dword ptr [esi + eax + 0x2e]
10018812  mov ebp, dword ptr [esi + eax + 0x26]
10018816  mov edx, dword ptr [esi + eax + 0x1e]
1001881a  add esi, eax
1001881c  mov dword ptr [esp + 0x18], ecx
10018820  push 3
10018822  mov eax, dword ptr [esi + 0x2a]
10018825  mov cx, word ptr [esi + 6]
10018829  mov edi, dword ptr [esi + 0x1a]
1001882c  mov dword ptr [esp + 0x74], eax
10018830  mov eax, dword ptr [esi + 0x22]
10018833  push ecx
10018834  mov dword ptr [esp + 0x5c], ebp
10018838  mov dword ptr [esp + 0x88], edx
1001883f  mov dword ptr [esp + 0x2c], eax
10018843  call 0x10001370
10018848  add esp, 8
1001884b  test eax, eax
1001884d  je 0x100188d7
10018853  mov dx, word ptr [eax + 6]
10018857  test dx, dx
1001885a  je 0x100188d7
1001885c  mov ecx, dword ptr [eax + 0x12]
1001885f  mov eax, dword ptr [eax + 0x1a]
10018862  cmp dx, 0x4000
10018867  jne 0x1001888d
10018869  mov ebp, dword ptr [esp + 0x18]
1001886d  mov edx, eax
1001886f  sub edx, edi
10018871  add edx, ecx
10018873  sub ecx, eax
10018875  mov eax, dword ptr [esp + 0x24]
10018879  add ebp, edx
1001887b  mov dword ptr [esp + 0x18], ebp
1001887f  mov ebp, dword ptr [esp + 0x54]
10018883  mov dword ptr [esp + 0x24], edi
10018887  add ebp, ecx
10018889  mov edi, eax
1001888b  jmp 0x100188d7
1001888d  cmp dx, 0x8000
10018892  jne 0x100188ae
10018894  mov edx, dword ptr [esp + 0x24]
10018898  add eax, eax
1001889a  sub eax, edx
1001889c  mov edx, dword ptr [esp + 0x18]
100188a0  add ecx, ecx
100188a2  add edx, eax
100188a4  sub ecx, edi
100188a6  mov dword ptr [esp + 0x18], edx
100188aa  add ebp, ecx
100188ac  jmp 0x100188d7
100188ae  cmp dx, 0xc000
100188b3  jne 0x100188d7
100188b5  mov ebp, dword ptr [esp + 0x18]
100188b9  mov edx, eax
100188bb  sub edx, ecx
100188bd  add ebp, edx
100188bf  mov edx, dword ptr [esp + 0x24]
100188c3  sub eax, edx
100188c5  mov dword ptr [esp + 0x18], ebp
100188c9  mov ebp, dword ptr [esp + 0x54]
100188cd  add eax, ecx
100188cf  mov dword ptr [esp + 0x24], edi
100188d3  add ebp, eax
100188d5  mov edi, edx
100188d7  test dword ptr [esi + 0x3e], 0x80000000
100188de  jne 0x10018945
100188e0  test dword ptr [esi + 0x3a], 0x10000000
100188e7  jne 0x10018945
100188e9  mov eax, dword ptr [esp + 0x50]
100188ed  cmp eax, ebp
100188ef  jl 0x10018945
100188f1  mov ecx, dword ptr [esp + 0x4c]
100188f5  add edi, ebp
100188f7  add ecx, eax
100188f9  cmp ecx, edi
100188fb  jg 0x10018945
100188fd  mov ecx, dword ptr [esp + 0x44]
10018901  mov eax, dword ptr [esp + 0x70]
10018905  cmp ecx, eax
10018907  jl 0x10018945
10018909  mov edx, dword ptr [esp + 0x38]
1001890d  add edx, ecx
1001890f  mov ecx, dword ptr [esp + 0x80]
10018916  add ecx, eax
10018918  cmp edx, ecx
1001891a  jg 0x10018945
1001891c  mov ecx, dword ptr [esp + 0x58]
10018920  mov eax, dword ptr [esp + 0x18]
10018924  cmp ecx, eax
10018926  jl 0x10018945
10018928  mov edx, dword ptr [esp + 0x5c]
1001892c  add edx, ecx
1001892e  mov ecx, dword ptr [esp + 0x24]
10018932  add ecx, eax
10018934  cmp edx, ecx
10018936  jg 0x10018945
10018938  push esi
10018939  call 0x10019110
1001893e  add esp, 4
10018941  test eax, eax
10018943  jne 0x10018951
10018945  mov eax, dword ptr [esi + 0xc]
10018948  test eax, eax
1001894a  je 0x1001896a
1001894c  jmp 0x1001880e
10018951  mov edx, dword ptr [esi + 0x26]
10018954  mov ecx, dword ptr [esi + 0x2e]
10018957  mov dword ptr [esp + 0x48], eax
1001895b  mov eax, dword ptr [esi + 0x2a]
1001895e  mov dword ptr [esp + 0x64], edx
10018962  mov dword ptr [esp + 0x68], eax
10018966  mov dword ptr [esp + 0x6c], ecx
1001896a  mov eax, dword ptr [esp + 0x34]
1001896e  mov ecx, dword ptr [esp + 0x78]
10018972  xor edi, edi
10018974  cmp eax, ecx
10018976  mov dword ptr [esp + 0x18], edi
1001897a  mov dword ptr [esp + 0x50], edi
1001897e  mov dword ptr [esp + 0x54], eax
10018982  jge 0x100190e4
10018988  mov eax, dword ptr [esp + 0x28]
1001898c  mov edx, dword ptr [0x1001b6d0]
10018992  xor ebp, ebp
10018994  lea ecx, [eax - 1]
10018997  mov dword ptr [esp + 0x58], ebp
1001899b  imul edx, ecx
1001899e  mov dword ptr [esp + 0x80], edx
100189a5  mov edx, dword ptr [esp + 0x74]
100189a9  fild dword ptr [esp + 0x80]
100189b0  mov ecx, eax
100189b2  cmp eax, edx
100189b4  mov dword ptr [esp + 0x70], ecx
100189b8  fstp dword ptr [esp + 0x24]
100189bc  jge 0x10019096
100189c2  jmp 0x100189c6
100189c4  xor ebp, ebp
100189c6  mov eax, dword ptr [esp + 0x54]
100189ca  push ebp
100189cb  push ecx
100189cc  mov ecx, dword ptr [esp + 0x48]
100189d0  push eax
100189d1  push ecx
100189d2  call 0x10007570
100189d7  mov ecx, dword ptr [esp + 0x20]
100189db  add esp, 0x10
100189de  cmp eax, ecx
100189e0  jne 0x10019048
100189e6  mov edx, dword ptr [0x1003b9dc]
100189ec  mov eax, dword ptr [0x1003b9e8]
100189f1  add edx, -2
100189f4  cmp eax, edx
100189f6  jge 0x10019103
100189fc  cmp word ptr [esp + 0x84], bp
10018a04  je 0x10018a0a
10018a06  xor eax, eax
10018a08  jmp 0x10018a2d
10018a0a  mov eax, dword ptr [0x1001b6e0]
10018a0f  mov ecx, dword ptr [esp + 0x60]
10018a13  mov edx, dword ptr [esp + 0x24]
10018a17  push eax
10018a18  push ecx
10018a19  mov ecx, dword ptr [esp + 0x28]
10018a1d  push eax
10018a1e  mov eax, dword ptr [esp + 0x28]
10018a22  push edx
10018a23  push eax
10018a24  push ecx
10018a25  call 0x10017dc0
10018a2a  add esp, 0x18
10018a2d  test al, al
10018a2f  jne 0x10019040
10018a35  mov ecx, dword ptr [0x1003b9c8]
10018a3b  cmp ebp, ecx
10018a3d  jge 0x10018a5e
10018a3f  mov edx, dword ptr [0x1003b9c0]
10018a45  fld dword ptr [0x1003ba2c]
10018a4b  fcomp dword ptr [edx]
10018a4d  fnstsw ax
10018a4f  test ah, 1
10018a52  jne 0x10018a5c
10018a54  inc ebp
10018a55  add edx, 4
10018a58  cmp ebp, ecx
10018a5a  jl 0x10018a45
10018a5c  cmp ebp, ecx
10018a5e  je 0x1001906e
10018a64  mov edx, dword ptr [0x1003b9d4]
10018a6a  mov eax, dword ptr [0x1003b9e8]
10018a6f  push 0
10018a71  mov cx, word ptr [edx + eax*2]
10018a75  push ecx
10018a76  call 0x10001370
10018a7b  mov esi, eax
10018a7d  add esp, 8
10018a80  test esi, esi
10018a82  je 0x1001906e
10018a88  mov ecx, dword ptr [esi + 0x3e]
10018a8b  mov eax, dword ptr [esp + 0x14]
10018a8f  and ecx, 0x7fffffff
10018a95  cmp eax, 0x10
10018a98  mov dword ptr [esp + 0x58], 1
10018aa0  mov dword ptr [esi + 0x3e], ecx
10018aa3  jne 0x10018b3f
10018aa9  mov edx, dword ptr [0x1001b6e8]
10018aaf  mov dword ptr [esi + 0x22], edx
10018ab2  mov eax, dword ptr [0x1001b6e8]
10018ab7  mov dword ptr [esi + 0x1a], eax
10018aba  mov ecx, dword ptr [0x1003b9c8]
10018ac0  mov edx, dword ptr [0x1003b9c0]
10018ac6  fld dword ptr [0x1003ba2c]
10018acc  fdiv dword ptr [edx + ecx*4 - 4]
10018ad0  fsubr qword ptr [0x1001a1e0]
10018ad6  fmul dword ptr [0x1001b6e4]
10018adc  call 0x10019e30
10018ae1  fld dword ptr [esp + 0x20]
10018ae5  mov dword ptr [esi + 0x1e], eax
10018ae8  call 0x10019e30
10018aed  mov edx, dword ptr [0x1001b6f4]
10018af3  fld dword ptr [esp + 0x24]
10018af7  add eax, edx
10018af9  mov dword ptr [esi + 0x26], eax
10018afc  call 0x10019e30
10018b01  add eax, dword ptr [0x1001b6f4]
10018b07  mov dword ptr [esi + 0x2e], eax
10018b0a  mov eax, dword ptr [esp + 0x30]
10018b0e  cmp eax, 0xf
10018b11  jl 0x10018b2d
10018b13  mov eax, dword ptr [0x1003b9c8]
10018b18  mov ecx, dword ptr [0x1003b9d0]
10018b1e  add ebp, eax
10018b20  mov dx, word ptr [ecx + ebp*2]
10018b24  mov word ptr [esi + 0x36], dx
10018b28  jmp 0x10018ca5
10018b2d  mov eax, dword ptr [0x1003b9d0]
10018b32  mov cx, word ptr [eax + ebp*2]
10018b36  mov word ptr [esi + 0x36], cx
10018b3a  jmp 0x10018ca5
10018b3f  mov edx, dword ptr [esp + 0x38]
10018b43  mov dword ptr [esi + 0x1e], edx
10018b46  mov eax, dword ptr [0x1003b9c8]
10018b4b  mov ecx, dword ptr [0x1003b9d0]
10018b51  add ebp, eax
10018b53  mov eax, dword ptr [esp + 0x10]
10018b57  mov dx, word ptr [ecx + ebp*2]
10018b5b  cmp eax, 9
10018b5e  mov word ptr [esi + 0x36], dx
10018b62  jne 0x10018ba1
10018b64  mov eax, dword ptr [0x1001b6f0]
10018b69  fld dword ptr [esp + 0x20]
10018b6d  mov dword ptr [esi + 0x22], eax
10018b70  mov ecx, dword ptr [0x1001b6f0]
10018b76  mov dword ptr [esi + 0x1a], ecx
10018b79  call 0x10019e30
10018b7e  mov edx, dword ptr [0x1001b6fc]
10018b84  mov ebp, eax
10018b86  fld dword ptr [esp + 0x24]
10018b8a  add edx, ebp
10018b8c  mov dword ptr [esi + 0x26], edx
10018b8f  call 0x10019e30
10018b94  mov ecx, dword ptr [0x1001b6fc]
10018b9a  add ecx, eax
10018b9c  mov dword ptr [esi + 0x2e], ecx
10018b9f  jmp 0x10018bdc
10018ba1  mov edx, dword ptr [0x1001b6ec]
10018ba7  fld dword ptr [esp + 0x20]
10018bab  mov dword ptr [esi + 0x22], edx
10018bae  mov eax, dword ptr [0x1001b6ec]
10018bb3  mov dword ptr [esi + 0x1a], eax
10018bb6  call 0x10019e30
10018bbb  mov ecx, dword ptr [0x1001b6f8]
10018bc1  mov ebp, eax
10018bc3  fld dword ptr [esp + 0x24]
10018bc7  add ecx, ebp
10018bc9  mov dword ptr [esi + 0x26], ecx
10018bcc  call 0x10019e30
10018bd1  mov edx, dword ptr [0x1001b6f8]
10018bd7  add edx, eax
10018bd9  mov dword ptr [esi + 0x2e], edx
10018bdc  mov edx, dword ptr [0x1003b9e4]
10018be2  mov ecx, 0x8000
10018be7  test ecx, edx
10018be9  je 0x10018ca5
10018bef  cmp dword ptr [esp + 0x10], 4
10018bf4  jne 0x10018c46
10018bf6  mov edx, dword ptr [0x1001b6e8]
10018bfc  mov dword ptr [esp + 0x30], 3
10018c04  mov dword ptr [esi + 0x22], edx
10018c07  mov edx, dword ptr [0x1001b6e8]
10018c0d  mov dword ptr [esi + 0x1a], edx
10018c10  mov dword ptr [esi + 0x1e], 8
10018c17  mov edx, dword ptr [0x1001b6f4]
10018c1d  add edx, ebp
10018c1f  mov dword ptr [esi + 0x26], edx
10018c22  mov edx, dword ptr [0x1001b6f4]
10018c28  add edx, eax
10018c2a  mov dword ptr [esi + 0x2e], edx
10018c2d  mov edx, dword ptr [esp + 0x44]
10018c31  add edx, -4
10018c34  mov dword ptr [esp + 0x80], edx
10018c3b  fild dword ptr [esp + 0x80]
10018c42  fstp dword ptr [esp + 0x1c]
10018c46  test dword ptr [0x1003b9e4], ecx
10018c4c  je 0x10018ca5
10018c4e  cmp dword ptr [esp + 0x10], 6
10018c53  jne 0x10018ca5
10018c55  mov ecx, dword ptr [0x1001b6f0]
10018c5b  mov dword ptr [esp + 0x30], 1
10018c63  mov dword ptr [esi + 0x22], ecx
10018c66  mov edx, dword ptr [0x1001b6f0]
10018c6c  mov dword ptr [esi + 0x1a], edx
10018c6f  mov dword ptr [esi + 0x1e], 8
10018c76  mov ecx, dword ptr [0x1001b6fc]
10018c7c  add ecx, ebp
10018c7e  mov dword ptr [esi + 0x26], ecx
10018c81  mov edx, dword ptr [0x1001b6fc]
10018c87  add edx, eax
10018c89  mov eax, dword ptr [esp + 0x44]
10018c8d  add eax, -4
10018c90  mov dword ptr [esi + 0x2e], edx
10018c93  mov dword ptr [esp + 0x80], eax
10018c9a  fild dword ptr [esp + 0x80]
10018ca1  fstp dword ptr [esp + 0x1c]
10018ca5  mov ecx, dword ptr [0x1003b9e8]
10018cab  mov edx, dword ptr [0x1003b9d4]
10018cb1  push 7
10018cb3  mov ax, word ptr [edx + ecx*2]
10018cb7  push eax
10018cb8  call 0x10001370
10018cbd  add esp, 8
10018cc0  mov dword ptr [esp + 0x4c], eax
10018cc4  test eax, eax
10018cc6  je 0x10018cd5
10018cc8  mov cx, word ptr [ebx + 0xc]
10018ccc  inc cx
10018cce  shl ecx, 8
10018cd1  mov word ptr [eax + 8], cx
10018cd5  push 3
10018cd7  push 8
10018cd9  push ebx
10018cda  push esi
10018cdb  call 0x10005b80
10018ce0  mov edx, dword ptr [0x1003b9e8]
10018ce6  mov eax, dword ptr [0x1003b9d4]
10018ceb  add esp, 0x10
10018cee  mov cx, word ptr [eax + edx*2]
10018cf2  push 0x20
10018cf4  push ecx
10018cf5  call 0x10001370
10018cfa  add esp, 8
10018cfd  test eax, eax
10018cff  je 0x10018d19
10018d01  mov ecx, dword ptr [esp + 0x30]
10018d05  cmp ecx, 0xf
10018d08  jl 0x10018d12
10018d0a  mov word ptr [eax + 0xc], 0
10018d10  jmp 0x10018d19
10018d12  add ecx, 0x79
10018d15  mov word ptr [eax + 0xc], cx
10018d19  mov eax, dword ptr [0x1003b9e8]
10018d1e  mov edx, dword ptr [0x1003b9d4]
10018d24  mov ebp, dword ptr [esp + 0x48]
10018d28  mov cx, word ptr [edx + eax*2]
10018d2c  mov edx, dword ptr [0x1003b9d8]
10018d32  mov word ptr [edx + eax*4], cx
10018d36  mov eax, dword ptr [esp + 0x8c]
10018d3d  mov edx, dword ptr [0x1003b9e8]
10018d43  mov cx, word ptr [eax + 6]
10018d47  mov eax, dword ptr [0x1003b9d8]
10018d4c  mov word ptr [eax + edx*4 + 2], cx
10018d51  mov ecx, dword ptr [0x1003b9e8]
10018d57  inc ecx
10018d58  test ebp, ebp
10018d5a  mov dword ptr [0x1003b9e8], ecx
10018d60  je 0x10018eb6
10018d66  mov ecx, dword ptr [esp + 0x64]
10018d6a  mov eax, dword ptr [esi + 0x26]
10018d6d  fld dword ptr [esp + 0x1c]
10018d71  sub eax, ecx
10018d73  mov dword ptr [esi + 0x26], eax
10018d76  call 0x10019e30
10018d7b  mov edx, dword ptr [esp + 0x68]
10018d7f  mov ecx, dword ptr [esi + 0x2e]
10018d82  sub eax, edx
10018d84  mov edx, dword ptr [esp + 0x6c]
10018d88  sub ecx, edx
10018d8a  mov dword ptr [esi + 0x2a], eax
10018d8d  mov dword ptr [esi + 0x2e], ecx
10018d90  mov ax, word ptr [ebp + 6]
10018d94  push 3
10018d96  push eax
10018d97  mov dword ptr [esp + 0x64], ebp
10018d9b  call 0x10001370
10018da0  add esp, 8
10018da3  mov dword ptr [esp + 0x34], eax
10018da7  test eax, eax
10018da9  je 0x10019030
10018daf  mov ecx, eax
10018db1  mov ax, word ptr [ecx + 6]
10018db5  test ax, ax
10018db8  mov dword ptr [esp + 0x80], eax
10018dbf  je 0x10019030
10018dc5  mov eax, dword ptr [esi + 0x1a]
10018dc8  mov ebx, dword ptr [esi + 0x26]
10018dcb  cdq 
10018dcc  sub eax, edx
10018dce  mov edx, ecx
10018dd0  sar eax, 1
10018dd2  mov ebp, dword ptr [edx + 0x12]
10018dd5  mov edx, dword ptr [edx + 0x1a]
10018dd8  mov ecx, ebp
10018dda  sub edx, eax
10018ddc  sub ecx, eax
10018dde  sub ecx, ebx
10018de0  mov ebx, dword ptr [esi + 0x2e]
10018de3  sub edx, ebx
10018de5  mov ebx, dword ptr [esp + 0x80]
10018dec  cmp bx, 0xc000
10018df1  jne 0x10018e29
10018df3  sub ebp, edx
10018df5  mov edx, dword ptr [esp + 0x34]
10018df9  sub ebp, eax
10018dfb  sub ecx, eax
10018dfd  mov eax, dword ptr [esp + 0x4c]
10018e01  mov dword ptr [esi + 0x26], ebp
10018e04  add ecx, dword ptr [edx + 0x1a]
10018e07  test eax, eax
10018e09  mov dword ptr [esi + 0x2e], ecx
10018e0c  je 0x10019029
10018e12  mov ebx, dword ptr [esp + 0x90]
10018e19  mov cx, word ptr [ebx + 0xc]
10018e1d  shl cx, 8
10018e21  sub ecx, 0x100
10018e27  jmp 0x10018e93
10018e29  cmp bx, 0x8000
10018e2e  jne 0x10018e62
10018e30  sub ecx, eax
10018e32  sub edx, eax
10018e34  mov eax, dword ptr [esp + 0x34]
10018e38  add ecx, ebp
10018e3a  mov dword ptr [esi + 0x26], ecx
10018e3d  mov ebx, dword ptr [eax + 0x1a]
10018e40  mov eax, dword ptr [esp + 0x4c]
10018e44  add edx, ebx
10018e46  test eax, eax
10018e48  mov dword ptr [esi + 0x2e], edx
10018e4b  je 0x10019029
10018e51  mov ebx, dword ptr [esp + 0x90]
10018e58  mov cx, word ptr [ebx + 0xc]
10018e5c  sub cx, 2
10018e60  jmp 0x10018e90
10018e62  sub edx, eax
10018e64  add edx, ebp
10018e66  mov dword ptr [esi + 0x26], edx
10018e69  mov edx, dword ptr [esp + 0x34]
10018e6d  mov edx, dword ptr [edx + 0x1a]
10018e70  sub edx, ecx
10018e72  sub edx, eax
10018e74  mov eax, dword ptr [esp + 0x4c]
10018e78  test eax, eax
10018e7a  mov dword ptr [esi + 0x2e], edx
10018e7d  je 0x10019029
10018e83  mov ebx, dword ptr [esp + 0x90]
10018e8a  mov cx, word ptr [ebx + 0xc]
10018e8e  inc cx
10018e90  shl ecx, 8
10018e93  and ecx, 0x300
10018e99  add ecx, 0x100
10018e9f  mov word ptr [eax + 8], cx
10018ea3  mov eax, dword ptr [esp + 0x5c]
10018ea7  push eax
10018ea8  push esi
10018ea9  call 0x10018080
10018eae  add esp, 8
10018eb1  jmp 0x1001906e
10018eb6  test edi, edi
10018eb8  jne 0x10019007
10018ebe  mov edx, dword ptr [0x1003b9d4]
10018ec4  mov eax, dword ptr [0x1003b9e8]
10018ec9  push edi
10018eca  mov cx, word ptr [edx + eax*2]
10018ece  push ecx
10018ecf  call 0x10001370
10018ed4  mov edi, eax
10018ed6  add esp, 8
10018ed9  test edi, edi
10018edb  je 0x10019007
10018ee1  mov edx, dword ptr [esp + 0x8c]
10018ee8  mov eax, dword ptr [0x1003b9e8]
10018eed  mov ecx, dword ptr [0x1003b9d4]
10018ef3  mov dword ptr [esp + 0x18], 0
10018efb  mov ebp, dword ptr [edx + 0x10]
10018efe  mov dx, word ptr [ecx + eax*2]
10018f02  mov ecx, dword ptr [0x1003b9d8]
10018f08  push ebp
10018f09  push edi
10018f0a  mov word ptr [ecx + eax*4], dx
10018f0e  mov edx, dword ptr [esp + 0x94]
10018f15  mov ecx, dword ptr [0x1003b9e8]
10018f1b  mov ax, word ptr [edx + 6]
10018f1f  mov edx, dword ptr [0x1003b9d8]
10018f25  mov word ptr [edx + ecx*4 + 2], ax
10018f2a  mov ecx, dword ptr [0x1003b9e8]
10018f30  inc ecx
10018f31  mov dword ptr [0x1003b9e8], ecx
10018f37  call 0x10018080
10018f3c  mov eax, dword ptr [edi + 0x3e]
10018f3f  mov ecx, dword ptr [esp + 0x94]
10018f46  and eax, 0x7fffffff
10018f4b  add esp, 8
10018f4e  fld dword ptr [esp + 0x1c]
10018f52  mov dword ptr [edi + 0x3e], eax
10018f55  mov eax, dword ptr [0x1001b6d0]
10018f5a  add eax, eax
10018f5c  mov dword ptr [edi + 0x22], eax
10018f5f  mov dword ptr [edi + 0x1a], eax
10018f62  mov edx, dword ptr [ecx + 0x26]
10018f65  mov dword ptr [edi + 0x26], edx
10018f68  call 0x10019e30
10018f6d  mov ecx, dword ptr [esp + 0x8c]
10018f74  mov edx, dword ptr [ecx + 0x2a]
10018f77  add edx, eax
10018f79  mov dword ptr [edi + 0x2a], edx
10018f7c  mov eax, dword ptr [ecx + 0x2e]
10018f7f  mov dword ptr [edi + 0x2e], eax
10018f82  mov eax, dword ptr [esp + 0x38]
10018f86  mov dword ptr [edi + 0x1e], eax
10018f89  mov ecx, dword ptr [0x1003b9c8]
10018f8f  mov edx, dword ptr [0x1003b9d0]
10018f95  mov cx, word ptr [edx + ecx*4]
10018f99  mov edx, dword ptr [edi + 0x2a]
10018f9c  mov word ptr [edi + 0x36], cx
10018fa0  mov ecx, dword ptr [ebp + 0x1e]
10018fa3  add eax, edx
10018fa5  cmp eax, ecx
10018fa7  jle 0x10019007
10018fa9  mov dx, word ptr [ebp + 6]
10018fad  push 3
10018faf  push edx
10018fb0  call 0x10001370
10018fb5  add esp, 8
10018fb8  test eax, eax
10018fba  je 0x10018fca
10018fbc  mov cx, word ptr [eax + 6]
10018fc0  or cx, word ptr [eax + 4]
10018fc4  or cx, word ptr [eax + 8]
10018fc8  jne 0x10019007
10018fca  mov edx, dword ptr [ebp + 0x26]
10018fcd  mov eax, dword ptr [edi + 0x26]
10018fd0  mov ecx, dword ptr [edi + 0x2a]
10018fd3  add eax, edx
10018fd5  mov edx, dword ptr [edi + 0x2e]
10018fd8  mov dword ptr [edi + 0x26], eax
10018fdb  mov eax, dword ptr [ebp + 0x2a]
10018fde  add ecx, eax
10018fe0  mov dword ptr [edi + 0x2a], ecx
10018fe3  mov ecx, dword ptr [ebp + 0x2e]
10018fe6  add edx, ecx
10018fe8  mov dword ptr [edi + 0x2e], edx
10018feb  mov ebp, dword ptr [ebp + 0x10]
10018fee  push ebp
10018fef  push edi
10018ff0  call 0x10018080
10018ff5  mov edx, dword ptr [edi + 0x1e]
10018ff8  mov ecx, dword ptr [edi + 0x2a]
10018ffb  mov eax, dword ptr [ebp + 0x1e]
10018ffe  add edx, ecx
10019000  add esp, 8
10019003  cmp edx, eax
10019005  jg 0x10018fa9
10019007  mov eax, dword ptr [esp + 0x18]
1001900b  mov dword ptr [esi + 0x2a], 0
10019012  inc eax
10019013  mov dword ptr [esp + 0x5c], edi
10019017  mov dword ptr [esp + 0x18], eax
1001901b  mov eax, edi
1001901d  push eax
1001901e  push esi
1001901f  call 0x10018080
10019024  add esp, 8
10019027  jmp 0x1001906e
10019029  mov ebx, dword ptr [esp + 0x90]
10019030  mov eax, dword ptr [esp + 0x5c]
10019034  push eax
10019035  push esi
10019036  call 0x10018080
1001903b  add esp, 8
1001903e  jmp 0x1001906e
10019040  cmp dword ptr [esp + 0x58], ebp
10019044  jne 0x10019096
10019046  jmp 0x1001906e
10019048  cmp eax, 0xff
1001904d  jne 0x1001906e
1001904f  cmp dword ptr [esp + 0x18], ebp
10019053  jle 0x10019066
10019055  push 1
10019057  push edi
10019058  call 0x10018170
1001905d  add esp, 8
10019060  xor edi, edi
10019062  mov dword ptr [esp + 0x18], ebp
10019066  mov dword ptr [esp + 0x50], 1
1001906e  fld dword ptr [esp + 0x3c]
10019072  fadd dword ptr [esp + 0x24]
10019076  mov ecx, dword ptr [esp + 0x70]
1001907a  mov edx, dword ptr [esp + 0x2c]
1001907e  mov eax, dword ptr [esp + 0x74]
10019082  add ecx, edx
10019084  cmp ecx, eax
10019086  mov dword ptr [esp + 0x70], ecx
1001908a  fstp dword ptr [esp + 0x24]
1001908e  jl 0x100189c4
10019094  xor ebp, ebp
10019096  fld dword ptr [esp + 0x3c]
1001909a  fadd dword ptr [esp + 0x20]
1001909e  mov eax, dword ptr [esp + 0x18]
100190a2  cmp eax, 8
100190a5  fstp dword ptr [esp + 0x20]
100190a9  jg 0x100190b5
100190ab  cmp dword ptr [esp + 0x50], ebp
100190af  je 0x100190ca
100190b1  cmp eax, ebp
100190b3  jle 0x100190ca
100190b5  push 1
100190b7  push edi
100190b8  call 0x10018170
100190bd  add esp, 8
100190c0  xor edi, edi
100190c2  mov dword ptr [esp + 0x18], ebp
100190c6  mov dword ptr [esp + 0x50], ebp
100190ca  mov eax, dword ptr [esp + 0x54]
100190ce  mov edx, dword ptr [esp + 0x2c]
100190d2  mov ecx, dword ptr [esp + 0x78]
100190d6  add eax, edx
100190d8  cmp eax, ecx
100190da  mov dword ptr [esp + 0x54], eax
100190de  jl 0x10018988
100190e4  push 1
100190e6  push edi
100190e7  call 0x10018170
100190ec  mov esi, dword ptr [esp + 0x18]
100190f0  mov ebp, dword ptr [esp + 0x1c]
100190f4  mov edi, dword ptr [esp + 0x84]
100190fb  add esp, 8
100190fe  jmp 0x1001859e
10019103  pop edi
10019104  pop esi
10019105  pop ebp
10019106  pop ebx
10019107  add esp, 0x78
1001910a  ret 
