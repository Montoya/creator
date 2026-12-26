10010530  sub esp, 0xb0
10010536  mov eax, dword ptr [0x1001bce0]
1001053b  mov ecx, dword ptr [0x1001bcdc]
10010541  push ebx
10010542  push ebp
10010543  push esi
10010544  or esi, 0xffffffff
10010547  cmp ecx, eax
10010549  push edi
1001054a  mov dword ptr [esp + 0x1c], esi
1001054e  jl 0x10010576
10010550  mov ecx, dword ptr [0x1001bcd8]
10010556  add eax, 0x1f4
1001055b  mov dword ptr [0x1001bce0], eax
10010560  lea eax, [eax + eax*8]
10010563  shl eax, 2
10010566  push eax
10010567  push ecx
10010568  call dword ptr [0x1001a084]
1001056e  add esp, 8
10010571  mov dword ptr [0x1001bcd8], eax
10010576  fld dword ptr [esp + 0xc4]
1001057d  fcomp dword ptr [esp + 0xd0]
10010584  fnstsw ax
10010586  test ah, 0x40
10010589  je 0x1001061d
1001058f  fld dword ptr [esp + 0xc8]
10010596  fcomp dword ptr [esp + 0xd4]
1001059d  fnstsw ax
1001059f  test ah, 0x40
100105a2  je 0x1001061d
100105a4  fld dword ptr [esp + 0xcc]
100105ab  fcomp dword ptr [esp + 0xd8]
100105b2  fnstsw ax
100105b4  test ah, 0x41
100105b7  jne 0x1001060d
100105b9  mov edi, dword ptr [esp + 0xc4]
100105c0  mov eax, dword ptr [esp + 0xd0]
100105c7  mov ecx, dword ptr [esp + 0xd4]
100105ce  mov edx, dword ptr [esp + 0xd8]
100105d5  mov dword ptr [esp + 0xd0], edi
100105dc  mov edi, dword ptr [esp + 0xc8]
100105e3  mov dword ptr [esp + 0xd4], edi
100105ea  mov edi, dword ptr [esp + 0xcc]
100105f1  mov dword ptr [esp + 0xd8], edi
100105f8  mov dword ptr [esp + 0xc4], eax
100105ff  mov dword ptr [esp + 0xc8], ecx
10010606  mov dword ptr [esp + 0xcc], edx
1001060d  mov dword ptr [esp + 0xb4], 3
10010618  jmp 0x10010766
1001061d  fld dword ptr [esp + 0xc8]
10010624  fcomp dword ptr [esp + 0xd4]
1001062b  fnstsw ax
1001062d  test ah, 0x40
10010630  je 0x100106c4
10010636  fld dword ptr [esp + 0xcc]
1001063d  fcomp dword ptr [esp + 0xd8]
10010644  fnstsw ax
10010646  test ah, 0x40
10010649  je 0x100106c4
1001064b  fld dword ptr [esp + 0xc4]
10010652  fcomp dword ptr [esp + 0xd0]
10010659  fnstsw ax
1001065b  test ah, 0x41
1001065e  jne 0x100106b4
10010660  mov edi, dword ptr [esp + 0xc4]
10010667  mov eax, dword ptr [esp + 0xd0]
1001066e  mov ecx, dword ptr [esp + 0xd4]
10010675  mov edx, dword ptr [esp + 0xd8]
1001067c  mov dword ptr [esp + 0xd0], edi
10010683  mov edi, dword ptr [esp + 0xc8]
1001068a  mov dword ptr [esp + 0xd4], edi
10010691  mov edi, dword ptr [esp + 0xcc]
10010698  mov dword ptr [esp + 0xd8], edi
1001069f  mov dword ptr [esp + 0xc4], eax
100106a6  mov dword ptr [esp + 0xc8], ecx
100106ad  mov dword ptr [esp + 0xcc], edx
100106b4  mov dword ptr [esp + 0xb4], 1
100106bf  jmp 0x10010766
100106c4  fld dword ptr [esp + 0xcc]
100106cb  fcomp dword ptr [esp + 0xd8]
100106d2  fnstsw ax
100106d4  test ah, 0x40
100106d7  je 0x10010766
100106dd  fld dword ptr [esp + 0xc4]
100106e4  fcomp dword ptr [esp + 0xd0]
100106eb  fnstsw ax
100106ed  test ah, 0x40
100106f0  je 0x10010766
100106f2  fld dword ptr [esp + 0xc8]
100106f9  fcomp dword ptr [esp + 0xd4]
10010700  fnstsw ax
10010702  test ah, 0x41
10010705  jne 0x1001075b
10010707  mov edi, dword ptr [esp + 0xc4]
1001070e  mov eax, dword ptr [esp + 0xd0]
10010715  mov ecx, dword ptr [esp + 0xd4]
1001071c  mov edx, dword ptr [esp + 0xd8]
10010723  mov dword ptr [esp + 0xd0], edi
1001072a  mov edi, dword ptr [esp + 0xc8]
10010731  mov dword ptr [esp + 0xd4], edi
10010738  mov edi, dword ptr [esp + 0xcc]
1001073f  mov dword ptr [esp + 0xd8], edi
10010746  mov dword ptr [esp + 0xc4], eax
1001074d  mov dword ptr [esp + 0xc8], ecx
10010754  mov dword ptr [esp + 0xcc], edx
1001075b  mov dword ptr [esp + 0xb4], 2
10010766  mov eax, dword ptr [esp + 0xc8]
1001076d  mov edx, dword ptr [esp + 0xc4]
10010774  mov ecx, dword ptr [esp + 0xcc]
1001077b  mov dword ptr [esp + 0xa0], eax
10010782  mov eax, dword ptr [esp + 0xd4]
10010789  mov ebx, dword ptr [esp + 0xdc]
10010790  mov dword ptr [esp + 0xac], eax
10010797  mov ax, word ptr [esp + 0xe4]
1001079f  mov dword ptr [esp + 0x9c], edx
100107a6  mov edx, dword ptr [esp + 0xd0]
100107ad  mov dword ptr [esp + 0xa4], ecx
100107b4  mov ecx, dword ptr [esp + 0xd8]
100107bb  mov word ptr [esp + 0xbe], ax
100107c3  mov eax, dword ptr [0x1001bcdc]
100107c8  mov dword ptr [esp + 0xa8], edx
100107cf  mov dx, word ptr [esp + 0xe0]
100107d7  mov dword ptr [esp + 0xb0], ecx
100107de  xor ecx, ecx
100107e0  test eax, eax
100107e2  mov dword ptr [esp + 0xb8], ebx
100107e9  mov word ptr [esp + 0xbc], dx
100107f1  mov dword ptr [esp + 0x14], ecx
100107f5  mov dword ptr [esp + 0x20], eax
100107f9  mov dword ptr [esp + 0x18], ecx
100107fd  jle 0x10010f7d
10010803  xor ebp, ebp
10010805  mov dword ptr [esp + 0x10], ebp
10010809  mov edx, dword ptr [0x1001bcd8]
1001080f  mov eax, dword ptr [esp + 0xb4]
10010816  add edx, ebp
10010818  cmp dword ptr [edx + 0x18], eax
1001081b  jne 0x10010f58
10010821  dec eax
10010822  je 0x10010cb2
10010828  dec eax
10010829  je 0x10010a71
1001082f  dec eax
10010830  jne 0x10010f22
10010836  fld dword ptr [esp + 0xc4]
1001083d  fcomp dword ptr [edx]
1001083f  fnstsw ax
10010841  test ah, 0x40
10010844  je 0x10010f22
1001084a  fld dword ptr [esp + 0xc8]
10010851  fcomp dword ptr [edx + 4]
10010854  fnstsw ax
10010856  test ah, 0x40
10010859  je 0x10010f22
1001085f  fld dword ptr [esp + 0xcc]
10010866  fcomp dword ptr [edx + 0x14]
10010869  fnstsw ax
1001086b  test ah, 1
1001086e  je 0x10010f22
10010874  fld dword ptr [edx + 8]
10010877  fcomp dword ptr [esp + 0xd8]
1001087e  fnstsw ax
10010880  test ah, 1
10010883  je 0x10010f22
10010889  mov eax, dword ptr [edx + 0x1c]
1001088c  mov ecx, 9
10010891  fld dword ptr [esp + 0xcc]
10010898  mov esi, edx
1001089a  lea edi, [esp + 0x24]
1001089e  or eax, ebx
100108a0  mov dword ptr [esp + 0x14], 1
100108a8  rep movsd dword ptr es:[edi], dword ptr [esi]
100108aa  mov dword ptr [edx + 0x1c], eax
100108ad  mov ecx, dword ptr [0x1001bcd8]
100108b3  fcomp dword ptr [ecx + ebp + 8]
100108b7  fnstsw ax
100108b9  test ah, 0x41
100108bc  jne 0x100108cf
100108be  fld dword ptr [esp + 0xcc]
100108c5  fstp dword ptr [ecx + ebp + 8]
100108c9  mov ecx, dword ptr [0x1001bcd8]
100108cf  fld dword ptr [esp + 0xd8]
100108d6  fcomp dword ptr [ecx + ebp + 0x14]
100108da  fnstsw ax
100108dc  test ah, 1
100108df  je 0x100108ec
100108e1  fld dword ptr [esp + 0xd8]
100108e8  fstp dword ptr [ecx + ebp + 0x14]
100108ec  fld dword ptr [esp + 0xcc]
100108f3  fcomp dword ptr [esp + 0x2c]
100108f7  fnstsw ax
100108f9  test ah, 1
100108fc  je 0x10010952
100108fe  mov eax, dword ptr [esp + 0xe4]
10010905  mov ecx, dword ptr [esp + 0xe0]
1001090c  push eax
1001090d  mov eax, dword ptr [esp + 0x28]
10010911  push ecx
10010912  push ebx
10010913  mov ecx, dword ptr [esp + 0x34]
10010917  sub esp, 0xc
1001091a  mov edx, esp
1001091c  sub esp, 0xc
1001091f  mov dword ptr [edx], eax
10010921  mov eax, dword ptr [esp + 0x50]
10010925  mov dword ptr [edx + 4], ecx
10010928  mov ecx, esp
1001092a  mov dword ptr [edx + 8], eax
1001092d  mov edx, dword ptr [esp + 0xe8]
10010934  mov eax, dword ptr [esp + 0xec]
1001093b  mov dword ptr [ecx], edx
1001093d  mov edx, dword ptr [esp + 0xf0]
10010944  mov dword ptr [ecx + 4], eax
10010947  mov dword ptr [ecx + 8], edx
1001094a  call 0x10010530
1001094f  add esp, 0x24
10010952  fld dword ptr [esp + 0xd8]
10010959  fcomp dword ptr [esp + 0x38]
1001095d  mov ebp, dword ptr [esp + 0x30]
10010961  fnstsw ax
10010963  test ah, 0x41
10010966  jne 0x100109b8
10010968  mov eax, dword ptr [esp + 0xe4]
1001096f  mov ecx, dword ptr [esp + 0xe0]
10010976  push eax
10010977  mov eax, dword ptr [esp + 0xd4]
1001097e  push ecx
1001097f  push ebx
10010980  mov ecx, dword ptr [esp + 0xe0]
10010987  sub esp, 0xc
1001098a  mov edx, esp
1001098c  sub esp, 0xc
1001098f  mov dword ptr [edx], eax
10010991  mov eax, dword ptr [esp + 0xfc]
10010998  mov dword ptr [edx + 4], ecx
1001099b  mov ecx, esp
1001099d  mov dword ptr [edx + 8], eax
100109a0  mov edx, dword ptr [esp + 0x58]
100109a4  mov eax, dword ptr [esp + 0x5c]
100109a8  mov dword ptr [ecx], ebp
100109aa  mov dword ptr [ecx + 4], edx
100109ad  mov dword ptr [ecx + 8], eax
100109b0  call 0x10010530
100109b5  add esp, 0x24
100109b8  fld dword ptr [esp + 0xcc]
100109bf  fcomp dword ptr [esp + 0x2c]
100109c3  mov esi, dword ptr [esp + 0x46]
100109c7  mov edi, dword ptr [esp + 0x44]
100109cb  mov ebx, dword ptr [esp + 0x40]
100109cf  fnstsw ax
100109d1  test ah, 0x41
100109d4  jne 0x10010a1c
100109d6  mov edx, dword ptr [esp + 0xc4]
100109dd  push esi
100109de  push edi
100109df  push ebx
100109e0  mov eax, dword ptr [esp + 0xd4]
100109e7  sub esp, 0xc
100109ea  mov ecx, esp
100109ec  sub esp, 0xc
100109ef  mov dword ptr [ecx], edx
100109f1  mov edx, dword ptr [esp + 0xf0]
100109f8  mov dword ptr [ecx + 4], eax
100109fb  mov eax, esp
100109fd  mov dword ptr [ecx + 8], edx
10010a00  mov ecx, dword ptr [esp + 0x48]
10010a04  mov edx, dword ptr [esp + 0x4c]
10010a08  mov dword ptr [eax], ecx
10010a0a  mov ecx, dword ptr [esp + 0x50]
10010a0e  mov dword ptr [eax + 4], edx
10010a11  mov dword ptr [eax + 8], ecx
10010a14  call 0x10010530
10010a19  add esp, 0x24
10010a1c  fld dword ptr [esp + 0xd8]
10010a23  fcomp dword ptr [esp + 0x38]
10010a27  fnstsw ax
10010a29  test ah, 1
10010a2c  je 0x10010f17
10010a32  push esi
10010a33  push edi
10010a34  push ebx
10010a35  mov eax, dword ptr [esp + 0x40]
10010a39  sub esp, 0xc
10010a3c  mov ecx, dword ptr [esp + 0x50]
10010a40  mov edx, esp
10010a42  sub esp, 0xc
10010a45  mov dword ptr [edx], ebp
10010a47  mov dword ptr [edx + 4], eax
10010a4a  mov eax, dword ptr [esp + 0xf4]
10010a51  mov dword ptr [edx + 8], ecx
10010a54  mov ecx, dword ptr [esp + 0xf8]
10010a5b  mov edx, esp
10010a5d  mov dword ptr [edx], eax
10010a5f  mov eax, dword ptr [esp + 0xfc]
10010a66  mov dword ptr [edx + 4], ecx
10010a69  mov dword ptr [edx + 8], eax
10010a6c  jmp 0x10010f0f
10010a71  fld dword ptr [esp + 0xc4]
10010a78  fcomp dword ptr [edx]
10010a7a  fnstsw ax
10010a7c  test ah, 0x40
10010a7f  je 0x10010f22
10010a85  fld dword ptr [esp + 0xcc]
10010a8c  fcomp dword ptr [edx + 8]
10010a8f  fnstsw ax
10010a91  test ah, 0x40
10010a94  je 0x10010f22
10010a9a  fld dword ptr [esp + 0xc8]
10010aa1  fcomp dword ptr [edx + 0x10]
10010aa4  fnstsw ax
10010aa6  test ah, 1
10010aa9  je 0x10010f22
10010aaf  fld dword ptr [edx + 4]
10010ab2  fcomp dword ptr [esp + 0xd4]
10010ab9  fnstsw ax
10010abb  test ah, 1
10010abe  je 0x10010f22
10010ac4  mov eax, dword ptr [edx + 0x1c]
10010ac7  mov ecx, 9
10010acc  fld dword ptr [esp + 0xc8]
10010ad3  mov esi, edx
10010ad5  lea edi, [esp + 0x4c]
10010ad9  or eax, ebx
10010adb  mov dword ptr [esp + 0x14], 1
10010ae3  rep movsd dword ptr es:[edi], dword ptr [esi]
10010ae5  mov dword ptr [edx + 0x1c], eax
10010ae8  mov ecx, dword ptr [0x1001bcd8]
10010aee  fcomp dword ptr [ecx + ebp + 4]
10010af2  fnstsw ax
10010af4  test ah, 0x41
10010af7  jne 0x10010b0a
10010af9  fld dword ptr [esp + 0xc8]
10010b00  fstp dword ptr [ecx + ebp + 4]
10010b04  mov ecx, dword ptr [0x1001bcd8]
10010b0a  fld dword ptr [esp + 0xd4]
10010b11  fcomp dword ptr [ecx + ebp + 0x10]
10010b15  fnstsw ax
10010b17  test ah, 1
10010b1a  je 0x10010b27
10010b1c  fld dword ptr [esp + 0xd4]
10010b23  fstp dword ptr [ecx + ebp + 0x10]
10010b27  fld dword ptr [esp + 0xc8]
10010b2e  fcomp dword ptr [esp + 0x50]
10010b32  fnstsw ax
10010b34  test ah, 1
10010b37  je 0x10010b8d
10010b39  mov ecx, dword ptr [esp + 0xe4]
10010b40  mov edx, dword ptr [esp + 0xe0]
10010b47  push ecx
10010b48  mov ecx, dword ptr [esp + 0x50]
10010b4c  push edx
10010b4d  push ebx
10010b4e  mov edx, dword ptr [esp + 0x5c]
10010b52  sub esp, 0xc
10010b55  mov eax, esp
10010b57  sub esp, 0xc
10010b5a  mov dword ptr [eax], ecx
10010b5c  mov ecx, dword ptr [esp + 0x78]
10010b60  mov dword ptr [eax + 4], edx
10010b63  mov edx, esp
10010b65  mov dword ptr [eax + 8], ecx
10010b68  mov eax, dword ptr [esp + 0xe8]
10010b6f  mov ecx, dword ptr [esp + 0xec]
10010b76  mov dword ptr [edx], eax
10010b78  mov eax, dword ptr [esp + 0xf0]
10010b7f  mov dword ptr [edx + 4], ecx
10010b82  mov dword ptr [edx + 8], eax
10010b85  call 0x10010530
10010b8a  add esp, 0x24
10010b8d  fld dword ptr [esp + 0xd4]
10010b94  fcomp dword ptr [esp + 0x5c]
10010b98  mov ebp, dword ptr [esp + 0x58]
10010b9c  fnstsw ax
10010b9e  test ah, 0x41
10010ba1  jne 0x10010bf9
10010ba3  mov ecx, dword ptr [esp + 0xe4]
10010baa  mov edx, dword ptr [esp + 0xe0]
10010bb1  push ecx
10010bb2  mov ecx, dword ptr [esp + 0xd4]
10010bb9  push edx
10010bba  push ebx
10010bbb  mov edx, dword ptr [esp + 0xe0]
10010bc2  sub esp, 0xc
10010bc5  mov eax, esp
10010bc7  sub esp, 0xc
10010bca  mov dword ptr [eax], ecx
10010bcc  mov ecx, dword ptr [esp + 0xfc]
10010bd3  mov dword ptr [eax + 4], edx
10010bd6  mov edx, esp
10010bd8  mov dword ptr [eax + 8], ecx
10010bdb  mov eax, dword ptr [esp + 0x80]
10010be2  mov ecx, dword ptr [esp + 0x84]
10010be9  mov dword ptr [edx], ebp
10010beb  mov dword ptr [edx + 4], eax
10010bee  mov dword ptr [edx + 8], ecx
10010bf1  call 0x10010530
10010bf6  add esp, 0x24
10010bf9  fld dword ptr [esp + 0xc8]
10010c00  fcomp dword ptr [esp + 0x50]
10010c04  mov esi, dword ptr [esp + 0x6e]
10010c08  mov edi, dword ptr [esp + 0x6c]
10010c0c  mov ebx, dword ptr [esp + 0x68]
10010c10  fnstsw ax
10010c12  test ah, 0x41
10010c15  jne 0x10010c5d
10010c17  mov eax, dword ptr [esp + 0xc4]
10010c1e  push esi
10010c1f  push edi
10010c20  push ebx
10010c21  mov ecx, dword ptr [esp + 0xd4]
10010c28  sub esp, 0xc
10010c2b  mov edx, esp
10010c2d  sub esp, 0xc
10010c30  mov dword ptr [edx], eax
10010c32  mov eax, dword ptr [esp + 0xf0]
10010c39  mov dword ptr [edx + 4], ecx
10010c3c  mov ecx, esp
10010c3e  mov dword ptr [edx + 8], eax
10010c41  mov edx, dword ptr [esp + 0x70]
10010c45  mov eax, dword ptr [esp + 0x74]
10010c49  mov dword ptr [ecx], edx
10010c4b  mov edx, dword ptr [esp + 0x78]
10010c4f  mov dword ptr [ecx + 4], eax
10010c52  mov dword ptr [ecx + 8], edx
10010c55  call 0x10010530
10010c5a  add esp, 0x24
10010c5d  fld dword ptr [esp + 0xd4]
10010c64  fcomp dword ptr [esp + 0x5c]
10010c68  fnstsw ax
10010c6a  test ah, 1
10010c6d  je 0x10010f17
10010c73  push esi
10010c74  push edi
10010c75  push ebx
10010c76  mov ecx, dword ptr [esp + 0x68]
10010c7a  sub esp, 0xc
10010c7d  mov edx, dword ptr [esp + 0x78]
10010c81  mov eax, esp
10010c83  sub esp, 0xc
10010c86  mov dword ptr [eax], ebp
10010c88  mov dword ptr [eax + 4], ecx
10010c8b  mov ecx, dword ptr [esp + 0xf4]
10010c92  mov dword ptr [eax + 8], edx
10010c95  mov edx, dword ptr [esp + 0xf8]
10010c9c  mov eax, esp
10010c9e  mov dword ptr [eax], ecx
10010ca0  mov ecx, dword ptr [esp + 0xfc]
10010ca7  mov dword ptr [eax + 4], edx
10010caa  mov dword ptr [eax + 8], ecx
10010cad  jmp 0x10010f0f
10010cb2  fld dword ptr [esp + 0xc8]
10010cb9  fcomp dword ptr [edx + 4]
10010cbc  fnstsw ax
10010cbe  test ah, 0x40
10010cc1  je 0x10010f22
10010cc7  fld dword ptr [esp + 0xcc]
10010cce  fcomp dword ptr [edx + 8]
10010cd1  fnstsw ax
10010cd3  test ah, 0x40
10010cd6  je 0x10010f22
10010cdc  fld dword ptr [esp + 0xc4]
10010ce3  fcomp dword ptr [edx + 0xc]
10010ce6  fnstsw ax
10010ce8  test ah, 1
10010ceb  je 0x10010f22
10010cf1  fld dword ptr [edx]
10010cf3  fcomp dword ptr [esp + 0xd0]
10010cfa  fnstsw ax
10010cfc  test ah, 1
10010cff  je 0x10010f22
10010d05  mov eax, dword ptr [edx + 0x1c]
10010d08  mov ecx, 9
10010d0d  fld dword ptr [esp + 0xc4]
10010d14  mov esi, edx
10010d16  lea edi, [esp + 0x74]
10010d1a  or eax, ebx
10010d1c  mov dword ptr [esp + 0x14], 1
10010d24  rep movsd dword ptr es:[edi], dword ptr [esi]
10010d26  mov dword ptr [edx + 0x1c], eax
10010d29  mov ecx, dword ptr [0x1001bcd8]
10010d2f  fcomp dword ptr [ecx + ebp]
10010d32  fnstsw ax
10010d34  test ah, 0x41
10010d37  jne 0x10010d49
10010d39  fld dword ptr [esp + 0xc4]
10010d40  fstp dword ptr [ecx + ebp]
10010d43  mov ecx, dword ptr [0x1001bcd8]
10010d49  fld dword ptr [esp + 0xd0]
10010d50  fcomp dword ptr [ecx + ebp + 0xc]
10010d54  fnstsw ax
10010d56  test ah, 1
10010d59  je 0x10010d66
10010d5b  fld dword ptr [esp + 0xd0]
10010d62  fstp dword ptr [ecx + ebp + 0xc]
10010d66  fld dword ptr [esp + 0xc4]
10010d6d  fcomp dword ptr [esp + 0x74]
10010d71  fnstsw ax
10010d73  test ah, 1
10010d76  je 0x10010dd2
10010d78  mov edx, dword ptr [esp + 0xe4]
10010d7f  mov eax, dword ptr [esp + 0xe0]
10010d86  push edx
10010d87  mov edx, dword ptr [esp + 0x78]
10010d8b  push eax
10010d8c  push ebx
10010d8d  mov eax, dword ptr [esp + 0x84]
10010d94  sub esp, 0xc
10010d97  mov ecx, esp
10010d99  sub esp, 0xc
10010d9c  mov dword ptr [ecx], edx
10010d9e  mov edx, dword ptr [esp + 0xa0]
10010da5  mov dword ptr [ecx + 4], eax
10010da8  mov eax, esp
10010daa  mov dword ptr [ecx + 8], edx
10010dad  mov ecx, dword ptr [esp + 0xe8]
10010db4  mov edx, dword ptr [esp + 0xec]
10010dbb  mov dword ptr [eax], ecx
10010dbd  mov ecx, dword ptr [esp + 0xf0]
10010dc4  mov dword ptr [eax + 4], edx
10010dc7  mov dword ptr [eax + 8], ecx
10010dca  call 0x10010530
10010dcf  add esp, 0x24
10010dd2  fld dword ptr [esp + 0xd0]
10010dd9  fcomp dword ptr [esp + 0x80]
10010de0  mov ebp, dword ptr [esp + 0x80]
10010de7  fnstsw ax
10010de9  test ah, 0x41
10010dec  jne 0x10010e44
10010dee  mov edx, dword ptr [esp + 0xe4]
10010df5  mov eax, dword ptr [esp + 0xe0]
10010dfc  push edx
10010dfd  mov edx, dword ptr [esp + 0xd4]
10010e04  push eax
10010e05  push ebx
10010e06  mov eax, dword ptr [esp + 0xe0]
10010e0d  sub esp, 0xc
10010e10  mov ecx, esp
10010e12  sub esp, 0xc
10010e15  mov dword ptr [ecx], edx
10010e17  mov edx, dword ptr [esp + 0xfc]
10010e1e  mov dword ptr [ecx + 4], eax
10010e21  mov eax, esp
10010e23  mov dword ptr [ecx + 8], edx
10010e26  mov ecx, dword ptr [esp + 0xa8]
10010e2d  mov edx, dword ptr [esp + 0xac]
10010e34  mov dword ptr [eax], ebp
10010e36  mov dword ptr [eax + 4], ecx
10010e39  mov dword ptr [eax + 8], edx
10010e3c  call 0x10010530
10010e41  add esp, 0x24
10010e44  fld dword ptr [esp + 0xc4]
10010e4b  fcomp dword ptr [esp + 0x74]
10010e4f  mov esi, dword ptr [esp + 0x96]
10010e56  mov edi, dword ptr [esp + 0x94]
10010e5d  mov ebx, dword ptr [esp + 0x90]
10010e64  fnstsw ax
10010e66  test ah, 0x41
10010e69  jne 0x10010eba
10010e6b  mov ecx, dword ptr [esp + 0xc4]
10010e72  push esi
10010e73  push edi
10010e74  push ebx
10010e75  mov edx, dword ptr [esp + 0xd4]
10010e7c  sub esp, 0xc
10010e7f  mov eax, esp
10010e81  sub esp, 0xc
10010e84  mov dword ptr [eax], ecx
10010e86  mov ecx, dword ptr [esp + 0xf0]
10010e8d  mov dword ptr [eax + 4], edx
10010e90  mov edx, esp
10010e92  mov dword ptr [eax + 8], ecx
10010e95  mov eax, dword ptr [esp + 0x98]
10010e9c  mov ecx, dword ptr [esp + 0x9c]
10010ea3  mov dword ptr [edx], eax
10010ea5  mov eax, dword ptr [esp + 0xa0]
10010eac  mov dword ptr [edx + 4], ecx
10010eaf  mov dword ptr [edx + 8], eax
10010eb2  call 0x10010530
10010eb7  add esp, 0x24
10010eba  fld dword ptr [esp + 0xd0]
10010ec1  fcomp dword ptr [esp + 0x80]
10010ec8  fnstsw ax
10010eca  test ah, 1
10010ecd  je 0x10010f17
10010ecf  push esi
10010ed0  push edi
10010ed1  push ebx
10010ed2  mov edx, dword ptr [esp + 0x90]
10010ed9  sub esp, 0xc
10010edc  mov eax, dword ptr [esp + 0xa0]
10010ee3  mov ecx, esp
10010ee5  sub esp, 0xc
10010ee8  mov dword ptr [ecx], ebp
10010eea  mov dword ptr [ecx + 4], edx
10010eed  mov edx, dword ptr [esp + 0xf4]
10010ef4  mov dword ptr [ecx + 8], eax
10010ef7  mov eax, dword ptr [esp + 0xf8]
10010efe  mov ecx, esp
10010f00  mov dword ptr [ecx], edx
10010f02  mov edx, dword ptr [esp + 0xfc]
10010f09  mov dword ptr [ecx + 4], eax
10010f0c  mov dword ptr [ecx + 8], edx
10010f0f  call 0x10010530
10010f14  add esp, 0x24
10010f17  mov ebx, dword ptr [esp + 0xdc]
10010f1e  mov ebp, dword ptr [esp + 0x10]
10010f22  mov ecx, dword ptr [esp + 0x14]
10010f26  test ecx, ecx
10010f28  jne 0x10010f58
10010f2a  mov eax, dword ptr [0x1001bcd8]
10010f2f  mov eax, dword ptr [eax + ebp + 0x1c]
10010f33  test eax, eax
10010f35  je 0x10010f50
10010f37  cmp eax, 3
10010f3a  je 0x10010f50
10010f3c  cmp eax, 6
10010f3f  je 0x10010f50
10010f41  cmp eax, 9
10010f44  je 0x10010f50
10010f46  cmp eax, 0xc
10010f49  je 0x10010f50
10010f4b  cmp eax, 0xf
10010f4e  jne 0x10010f58
10010f50  mov edx, dword ptr [esp + 0x18]
10010f54  mov dword ptr [esp + 0x1c], edx
10010f58  mov eax, dword ptr [esp + 0x18]
10010f5c  mov edx, dword ptr [esp + 0x20]
10010f60  inc eax
10010f61  add ebp, 0x24
10010f64  cmp eax, edx
10010f66  mov dword ptr [esp + 0x18], eax
10010f6a  mov dword ptr [esp + 0x10], ebp
10010f6e  jl 0x10010809
10010f74  mov esi, dword ptr [esp + 0x1c]
10010f78  mov eax, dword ptr [0x1001bcdc]
10010f7d  test ecx, ecx
10010f7f  jne 0x10010fc9
10010f81  test esi, esi
10010f83  jl 0x10010faa
10010f85  mov ecx, dword ptr [0x1001bcd8]
10010f8b  lea eax, [esi + esi*8]
10010f8e  lea esi, [esp + 0x9c]
10010f95  lea edi, [ecx + eax*4]
10010f98  mov ecx, 9
10010f9d  rep movsd dword ptr es:[edi], dword ptr [esi]
10010f9f  pop edi
10010fa0  pop esi
10010fa1  pop ebp
10010fa2  pop ebx
10010fa3  add esp, 0xb0
10010fa9  ret 
10010faa  lea edx, [eax + eax*8]
10010fad  mov eax, dword ptr [0x1001bcd8]
10010fb2  mov ecx, 9
10010fb7  lea esi, [esp + 0x9c]
10010fbe  lea edi, [eax + edx*4]
10010fc1  rep movsd dword ptr es:[edi], dword ptr [esi]
10010fc3  inc dword ptr [0x1001bcdc]
10010fc9  pop edi
10010fca  pop esi
10010fcb  pop ebp
10010fcc  pop ebx
10010fcd  add esp, 0xb0
10010fd3  ret 
