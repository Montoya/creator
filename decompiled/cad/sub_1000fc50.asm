1000fc50  sub esp, 0x3c
1000fc53  mov eax, dword ptr [0x1003d1f0]
1000fc58  push ebx
1000fc59  push ebp
1000fc5a  push esi
1000fc5b  mov ecx, dword ptr [eax + 0x830]
1000fc61  mov eax, dword ptr [esp + 0x50]
1000fc65  xor esi, esi
1000fc67  push edi
1000fc68  mov edx, dword ptr [ecx]
1000fc6a  cmp eax, esi
1000fc6c  fild dword ptr [edx + 0x14]
1000fc6f  fstp dword ptr [esp + 0x10]
1000fc73  jne 0x1000fc8c
1000fc75  push 0x1001bcd0
1000fc7a  push 0x1001bccc
1000fc7f  push 0x1001bcc8
1000fc84  call 0x1000e850
1000fc89  add esp, 0xc
1000fc8c  mov ebx, dword ptr [esp + 0x50]
1000fc90  cmp ebx, esi
1000fc92  je 0x100102b5
1000fc98  mov edi, dword ptr [0x1001bcdc]
1000fc9e  cmp word ptr [ebx], si
1000fca1  mov dword ptr [esp + 0x30], ebx
1000fca5  jne 0x100102b5
1000fcab  xor ebp, ebp
1000fcad  cmp edi, esi
1000fcaf  mov dword ptr [esp + 0x14], ebp
1000fcb3  jle 0x1000fcec
1000fcb5  mov eax, dword ptr [0x1001bcd8]
1000fcba  lea ecx, [eax + 0x18]
1000fcbd  mov ax, word ptr [ebx + 4]
1000fcc1  cmp ax, word ptr [ecx + 8]
1000fcc5  jne 0x1000fce0
1000fcc7  cmp dword ptr [ecx], esi
1000fcc9  je 0x1000fce0
1000fccb  mov eax, dword ptr [ecx + 4]
1000fcce  mov esi, 3
1000fcd3  cdq 
1000fcd4  idiv esi
1000fcd6  test edx, edx
1000fcd8  jne 0x100102bd
1000fcde  xor esi, esi
1000fce0  inc ebp
1000fce1  add ecx, 0x24
1000fce4  cmp ebp, edi
1000fce6  jl 0x1000fcbd
1000fce8  mov dword ptr [esp + 0x14], ebp
1000fcec  cmp ebp, edi
1000fcee  je 0x1001028b
1000fcf4  mov cx, word ptr [ebx + 4]
1000fcf8  push esi
1000fcf9  push ecx
1000fcfa  call 0x10001370
1000fcff  add esp, 8
1000fd02  cmp eax, esi
1000fd04  je 0x10010285
1000fd0a  mov ecx, dword ptr [0x1003d1f0]
1000fd10  mov edx, dword ptr [ecx + 0x2dc]
1000fd16  mov eax, dword ptr [edx]
1000fd18  mov edx, dword ptr [ecx + 0x2e0]
1000fd1e  mov ecx, dword ptr [ecx + 0x2d4]
1000fd24  mov dword ptr [esp + 0x2c], eax
1000fd28  mov edx, dword ptr [edx]
1000fd2a  add edx, dword ptr [ecx]
1000fd2c  sub edx, eax
1000fd2e  cmp edx, 0x1388
1000fd34  jl 0x100102b5
1000fd3a  mov word ptr [eax], si
1000fd3d  mov word ptr [eax + 2], 0x18
1000fd43  mov word ptr [eax + 4], si
1000fd47  mov dword ptr [eax + 6], esi
1000fd4a  mov cx, word ptr [ebx + 0x16]
1000fd4e  mov word ptr [eax + 0x16], cx
1000fd52  mov edx, dword ptr [ebx + 0xa]
1000fd55  mov dword ptr [eax + 0xa], edx
1000fd58  mov ecx, dword ptr [ebx + 0xe]
1000fd5b  mov dword ptr [eax + 0xe], ecx
1000fd5e  mov dword ptr [eax + 0x12], ebx
1000fd61  mov ecx, dword ptr [ebx + 0xe]
1000fd64  cmp ecx, esi
1000fd66  je 0x1000fd6d
1000fd68  mov dword ptr [ecx + 0xa], eax
1000fd6b  jmp 0x1000fd78
1000fd6d  mov ecx, dword ptr [esp + 0x54]
1000fd71  cmp ecx, esi
1000fd73  je 0x1000fd78
1000fd75  mov dword ptr [ecx + 0x12], eax
1000fd78  mov ecx, dword ptr [ebx + 0xa]
1000fd7b  cmp ecx, esi
1000fd7d  je 0x1000fd82
1000fd7f  mov dword ptr [ecx + 0xe], eax
1000fd82  xor edx, edx
1000fd84  mov dword ptr [ebx + 0xe], esi
1000fd87  mov dword ptr [ebx + 0xa], esi
1000fd8a  mov dx, word ptr [eax + 2]
1000fd8e  mov edi, eax
1000fd90  add edi, edx
1000fd92  mov word ptr [edi], 8
1000fd97  mov word ptr [edi + 2], 6
1000fd9d  mov word ptr [edi + 4], si
1000fda1  mov edx, dword ptr [0x1001bcdc]
1000fda7  lea ecx, [edi + 6]
1000fdaa  cmp ebp, edx
1000fdac  mov dword ptr [esp + 0x28], ecx
1000fdb0  je 0x10010261
1000fdb6  lea ebp, [ebp + ebp*8]
1000fdba  lea esi, [ecx + 0xa]
1000fdbd  mov ecx, dword ptr [0x1001bcd8]
1000fdc3  shl ebp, 2
1000fdc6  mov dx, word ptr [ebx + 4]
1000fdca  cmp dx, word ptr [ecx + ebp + 0x20]
1000fdcf  jne 0x10010243
1000fdd5  mov edx, dword ptr [ecx + ebp + 0x18]
1000fdd9  test edx, edx
1000fddb  je 0x10010243
1000fde1  mov eax, dword ptr [ecx + ebp + 0x1c]
1000fde5  mov ebx, 3
1000fdea  cdq 
1000fdeb  idiv ebx
1000fded  test edx, edx
1000fdef  je 0x1001023b
1000fdf5  mov eax, dword ptr [esp + 0x28]
1000fdf9  mov byte ptr [esi - 8], 0
1000fdfd  mov byte ptr [esi - 7], 0xf
1000fe01  mov word ptr [esi - 6], 2
1000fe07  mov word ptr [eax], 0
1000fe0c  mov ecx, dword ptr [0x1001bcd8]
1000fe12  add ecx, ebp
1000fe14  mov edx, ecx
1000fe16  mov eax, dword ptr [edx]
1000fe18  mov dword ptr [esp + 0x34], eax
1000fe1c  mov eax, dword ptr [edx + 4]
1000fe1f  fld dword ptr [esp + 0x34]
1000fe23  fadd dword ptr [0x1003c9b0]
1000fe29  mov dword ptr [esp + 0x38], eax
1000fe2d  mov edx, dword ptr [edx + 8]
1000fe30  lea eax, [ecx + 0xc]
1000fe33  mov dword ptr [esp + 0x3c], edx
1000fe37  mov edx, dword ptr [eax]
1000fe39  mov dword ptr [esp + 0x40], edx
1000fe3d  mov edx, dword ptr [eax + 4]
1000fe40  mov dword ptr [esp + 0x44], edx
1000fe44  mov eax, dword ptr [eax + 8]
1000fe47  fstp dword ptr [esp + 0x34]
1000fe4b  fld dword ptr [esp + 0x38]
1000fe4f  fadd dword ptr [0x1003c9b4]
1000fe55  mov dword ptr [esp + 0x48], eax
1000fe59  or eax, 0xffffffff
1000fe5c  fstp dword ptr [esp + 0x38]
1000fe60  fld dword ptr [esp + 0x3c]
1000fe64  fadd dword ptr [0x1003c9b8]
1000fe6a  fstp dword ptr [esp + 0x3c]
1000fe6e  fld dword ptr [esp + 0x40]
1000fe72  fadd dword ptr [0x1003c9b0]
1000fe78  fstp dword ptr [esp + 0x40]
1000fe7c  fld dword ptr [esp + 0x44]
1000fe80  fadd dword ptr [0x1003c9b4]
1000fe86  fstp dword ptr [esp + 0x44]
1000fe8a  fld dword ptr [esp + 0x48]
1000fe8e  fadd dword ptr [0x1003c9b8]
1000fe94  fstp dword ptr [esp + 0x48]
1000fe98  mov edx, dword ptr [ecx + 0x18]
1000fe9b  dec edx
1000fe9c  je 0x1000fed9
1000fe9e  dec edx
1000fe9f  je 0x1000feb0
1000fea1  dec edx
1000fea2  jne 0x1000ff1a
1000fea4  fild dword ptr [0x1001bccc]
1000feaa  fcomp dword ptr [esp + 0x38]
1000feae  jmp 0x1000feba
1000feb0  fild dword ptr [0x1001bcd0]
1000feb6  fcomp dword ptr [esp + 0x3c]
1000feba  fild dword ptr [0x1001bcc8]
1000fec0  fnstsw ax
1000fec2  fcomp dword ptr [esp + 0x34]
1000fec6  test ah, 1
1000fec9  fnstsw ax
1000fecb  jne 0x1000fef6
1000fecd  test ah, 1
1000fed0  je 0x1000ff15
1000fed2  mov eax, 2
1000fed7  jmp 0x1000ff1a
1000fed9  fild dword ptr [0x1001bcd0]
1000fedf  fcomp dword ptr [esp + 0x3c]
1000fee3  fild dword ptr [0x1001bccc]
1000fee9  fnstsw ax
1000feeb  fcomp dword ptr [esp + 0x38]
1000feef  test ah, 1
1000fef2  fnstsw ax
1000fef4  je 0x1000ff09
1000fef6  test ah, 1
1000fef9  je 0x1000ff02
1000fefb  mov eax, 4
1000ff00  jmp 0x1000ff1a
1000ff02  mov eax, 8
1000ff07  jmp 0x1000ff1a
1000ff09  test ah, 1
1000ff0c  je 0x1000ff15
1000ff0e  mov eax, 2
1000ff13  jmp 0x1000ff1a
1000ff15  mov eax, 1
1000ff1a  xor edx, edx
1000ff1c  mov dx, word ptr [ecx + 0x22]
1000ff20  cmp edx, eax
1000ff22  jne 0x1000ff28
1000ff24  mov byte ptr [esi - 8], 0x20
1000ff28  mov eax, dword ptr [0x1003c9bc]
1000ff2d  lea ecx, [esp + 0x34]
1000ff31  push eax
1000ff32  push ecx
1000ff33  call 0x1000e4a0
1000ff38  mov edx, dword ptr [0x1003c9bc]
1000ff3e  add esp, 8
1000ff41  lea eax, [esp + 0x40]
1000ff45  push edx
1000ff46  push eax
1000ff47  call 0x1000e4a0
1000ff4c  fld dword ptr [esp + 0x44]
1000ff50  fcomp dword ptr [esp + 0x18]
1000ff54  add esp, 8
1000ff57  fnstsw ax
1000ff59  test ah, 1
1000ff5c  je 0x1000ff71
1000ff5e  fld dword ptr [esp + 0x48]
1000ff62  fcomp dword ptr [esp + 0x10]
1000ff66  fnstsw ax
1000ff68  test ah, 1
1000ff6b  jne 0x10010235
1000ff71  fld dword ptr [esp + 0x48]
1000ff75  fcomp dword ptr [esp + 0x10]
1000ff79  fnstsw ax
1000ff7b  test ah, 1
1000ff7e  je 0x1000ffe0
1000ff80  fld dword ptr [esp + 0x10]
1000ff84  fsub dword ptr [esp + 0x3c]
1000ff88  fld dword ptr [esp + 0x40]
1000ff8c  fld dword ptr [esp + 0x44]
1000ff90  fld dword ptr [esp + 0x48]
1000ff94  fxch st(2)
1000ff96  fsub dword ptr [esp + 0x34]
1000ff9a  fxch st(1)
1000ff9c  fsub dword ptr [esp + 0x38]
1000ffa0  fxch st(2)
1000ffa2  fsub dword ptr [esp + 0x3c]
1000ffa6  fxch st(1)
1000ffa8  fmul st(3)
1000ffaa  fxch st(2)
1000ffac  fmul st(3)
1000ffae  fxch st(1)
1000ffb0  fstp dword ptr [esp + 0x30]
1000ffb4  fxch st(1)
1000ffb6  fdiv dword ptr [esp + 0x30]
1000ffba  fxch st(1)
1000ffbc  mov ecx, dword ptr [esp + 0x10]
1000ffc0  mov dword ptr [esp + 0x48], ecx
1000ffc4  fdiv dword ptr [esp + 0x30]
1000ffc8  fxch st(1)
1000ffca  fadd dword ptr [esp + 0x34]
1000ffce  fxch st(1)
1000ffd0  fadd dword ptr [esp + 0x38]
1000ffd4  fxch st(1)
1000ffd6  fstp dword ptr [esp + 0x40]
1000ffda  fstp dword ptr [esp + 0x44]
1000ffde  fstp st(0)
1000ffe0  fld dword ptr [esp + 0x3c]
1000ffe4  fcomp dword ptr [esp + 0x10]
1000ffe8  fnstsw ax
1000ffea  test ah, 1
1000ffed  je 0x1001004f
1000ffef  fld dword ptr [esp + 0x10]
1000fff3  fsub dword ptr [esp + 0x48]
1000fff7  fld dword ptr [esp + 0x34]
1000fffb  fld dword ptr [esp + 0x38]
1000ffff  fld dword ptr [esp + 0x3c]
10010003  fxch st(2)
10010005  fsub dword ptr [esp + 0x40]
10010009  fxch st(1)
1001000b  fsub dword ptr [esp + 0x44]
1001000f  fxch st(2)
10010011  fsub dword ptr [esp + 0x48]
10010015  fxch st(1)
10010017  fmul st(3)
10010019  fxch st(2)
1001001b  fmul st(3)
1001001d  fxch st(1)
1001001f  fstp dword ptr [esp + 0x30]
10010023  fxch st(1)
10010025  fdiv dword ptr [esp + 0x30]
10010029  fxch st(1)
1001002b  mov edx, dword ptr [esp + 0x10]
1001002f  mov dword ptr [esp + 0x3c], edx
10010033  fdiv dword ptr [esp + 0x30]
10010037  fxch st(1)
10010039  fadd dword ptr [esp + 0x40]
1001003d  fxch st(1)
1001003f  fadd dword ptr [esp + 0x44]
10010043  fxch st(1)
10010045  fstp dword ptr [esp + 0x34]
10010049  fstp dword ptr [esp + 0x38]
1001004d  fstp st(0)
1001004f  fld dword ptr [esp + 0x3c]
10010053  fcomp dword ptr [0x1001a170]
10010059  mov ebx, dword ptr [0x1003d1f0]
1001005f  fnstsw ax
10010061  test ah, 0x41
10010064  jne 0x1001008e
10010066  fld dword ptr [esp + 0x34]
1001006a  fmul dword ptr [0x1003ba10]
10010070  fdiv dword ptr [esp + 0x3c]
10010074  fadd dword ptr [0x1003ba28]
1001007a  fsub dword ptr [0x1001a194]
10010080  call 0x10019e30
10010085  movsx eax, ax
10010088  mov dword ptr [esp + 0x18], eax
1001008c  jmp 0x1001009e
1001008e  mov ecx, dword ptr [ebx + 0x194]
10010094  xor edx, edx
10010096  mov dx, word ptr [ecx + 4]
1001009a  mov dword ptr [esp + 0x18], edx
1001009e  fld dword ptr [esp + 0x3c]
100100a2  fcomp dword ptr [0x1001a170]
100100a8  fnstsw ax
100100aa  test ah, 0x41
100100ad  jne 0x100100db
100100af  fld dword ptr [esp + 0x38]
100100b3  fmul dword ptr [0x1003ba14]
100100b9  fld dword ptr [0x1003ba30]
100100bf  fsub dword ptr [0x1001a194]
100100c5  fxch st(1)
100100c7  fdiv dword ptr [esp + 0x3c]
100100cb  fsubp st(1)
100100cd  call 0x10019e30
100100d2  movsx eax, ax
100100d5  mov dword ptr [esp + 0x1c], eax
100100d9  jmp 0x100100eb
100100db  mov ecx, dword ptr [ebx + 0x194]
100100e1  xor edx, edx
100100e3  mov dx, word ptr [ecx + 6]
100100e7  mov dword ptr [esp + 0x1c], edx
100100eb  fld dword ptr [esp + 0x48]
100100ef  fcomp dword ptr [0x1001a170]
100100f5  fnstsw ax
100100f7  test ah, 0x41
100100fa  jne 0x10010124
100100fc  fld dword ptr [esp + 0x40]
10010100  fmul dword ptr [0x1003ba10]
10010106  fdiv dword ptr [esp + 0x48]
1001010a  fadd dword ptr [0x1003ba28]
10010110  fsub dword ptr [0x1001a194]
10010116  call 0x10019e30
1001011b  movsx eax, ax
1001011e  mov dword ptr [esp + 0x20], eax
10010122  jmp 0x10010134
10010124  mov ecx, dword ptr [ebx + 0x194]
1001012a  xor edx, edx
1001012c  mov dx, word ptr [ecx + 4]
10010130  mov dword ptr [esp + 0x20], edx
10010134  fld dword ptr [esp + 0x48]
10010138  fcomp dword ptr [0x1001a170]
1001013e  fnstsw ax
10010140  test ah, 0x41
10010143  jne 0x10010171
10010145  fld dword ptr [esp + 0x44]
10010149  fmul dword ptr [0x1003ba14]
1001014f  fld dword ptr [0x1003ba30]
10010155  fsub dword ptr [0x1001a194]
1001015b  fxch st(1)
1001015d  fdiv dword ptr [esp + 0x48]
10010161  fsubp st(1)
10010163  call 0x10019e30
10010168  movsx eax, ax
1001016b  mov dword ptr [esp + 0x24], eax
1001016f  jmp 0x10010181
10010171  mov ecx, dword ptr [ebx + 0x194]
10010177  xor edx, edx
10010179  mov dx, word ptr [ecx + 6]
1001017d  mov dword ptr [esp + 0x24], edx
10010181  lea eax, [esp + 0x24]
10010185  lea ecx, [esp + 0x20]
10010189  push eax
1001018a  lea edx, [esp + 0x20]
1001018e  push ecx
1001018f  lea eax, [esp + 0x20]
10010193  push edx
10010194  push eax
10010195  call 0x100102d0
1001019a  add esp, 0x10
1001019d  test eax, eax
1001019f  je 0x10010235
100101a5  mov cx, word ptr [esp + 0x18]
100101aa  mov word ptr [esi - 4], cx
100101ae  mov dx, word ptr [esp + 0x1c]
100101b3  mov word ptr [esi - 2], dx
100101b7  mov eax, dword ptr [0x1003d1f0]
100101bc  fld dword ptr [esp + 0x3c]
100101c0  mov ecx, dword ptr [eax + 0x194]
100101c6  mov eax, 0xffffff
100101cb  fmul dword ptr [0x1001a198]
100101d1  movsx edx, word ptr [ecx + 0x34]
100101d5  mov dword ptr [esp + 0x30], edx
100101d9  mov dword ptr [esi + 0xc], eax
100101dc  fidiv dword ptr [esp + 0x30]
100101e0  fstp dword ptr [esi]
100101e2  mov cx, word ptr [esp + 0x20]
100101e7  mov word ptr [esi + 0x10], cx
100101eb  mov dx, word ptr [esp + 0x24]
100101f0  mov word ptr [esi + 0x12], dx
100101f4  mov ecx, dword ptr [0x1003d1f0]
100101fa  fld dword ptr [esp + 0x48]
100101fe  mov edx, dword ptr [ecx + 0x194]
10010204  fmul dword ptr [0x1001a198]
1001020a  movsx ecx, word ptr [edx + 0x34]
1001020e  mov dword ptr [esp + 0x30], ecx
10010212  mov edx, dword ptr [esp + 0x28]
10010216  fidiv dword ptr [esp + 0x30]
1001021a  mov dword ptr [esi + 0x20], eax
1001021d  mov eax, 0x2e
10010222  add edx, eax
10010224  mov dword ptr [esp + 0x28], edx
10010228  fstp dword ptr [esi + 0x14]
1001022b  add word ptr [edi + 2], ax
1001022f  inc word ptr [edi + 4]
10010233  add esi, eax
10010235  mov ecx, dword ptr [0x1001bcd8]
1001023b  mov ebx, dword ptr [esp + 0x50]
1001023f  mov eax, dword ptr [esp + 0x2c]
10010243  mov edx, dword ptr [esp + 0x14]
10010247  add ebp, 0x24
1001024a  inc edx
1001024b  mov dword ptr [esp + 0x14], edx
1001024f  mov edx, dword ptr [0x1001bcdc]
10010255  cmp dword ptr [esp + 0x14], edx
10010259  jne 0x1000fdc6
1001025f  xor esi, esi
10010261  xor ecx, ecx
10010263  mov dword ptr [esp + 0x30], eax
10010267  mov cx, word ptr [edi + 2]
1001026b  add edi, ecx
1001026d  mov word ptr [edi], 0xffff
10010272  mov edx, dword ptr [0x1003d1f0]
10010278  add edi, 2
1001027b  mov ecx, dword ptr [edx + 0x2dc]
10010281  mov dword ptr [ecx], edi
10010283  jmp 0x1001029c
10010285  mov edi, dword ptr [0x1001bcdc]
1001028b  mov eax, dword ptr [ebx + 0x12]
1001028e  cmp eax, esi
10010290  je 0x100102a2
10010292  push ebx
10010293  push eax
10010294  call 0x1000fc50
10010299  add esp, 8
1001029c  mov edi, dword ptr [0x1001bcdc]
100102a2  mov edx, dword ptr [esp + 0x30]
100102a6  mov ebx, dword ptr [edx + 0xa]
100102a9  cmp ebx, esi
100102ab  mov dword ptr [esp + 0x50], ebx
100102af  jne 0x1000fc9e
100102b5  pop edi
100102b6  pop esi
100102b7  pop ebp
100102b8  pop ebx
100102b9  add esp, 0x3c
100102bc  ret 
100102bd  mov dword ptr [esp + 0x14], ebp
100102c1  xor esi, esi
100102c3  jmp 0x1000fcec
