005d7eb0  push ebp 
005d7eb1  mov ebp, esp 
005d7eb3  sub esp, 0xc 
005d7eb6  push 0x402376 
005d7ebb  mov eax, dword ptr fs:[0] 
005d7ec1  push eax 
005d7ec2  mov dword ptr fs:[0], esp 
005d7ec9  sub esp, 0xe0 
005d7ecf  push ebx 
005d7ed0  push esi 
005d7ed1  mov esi, dword ptr [ebp + 8] 
005d7ed4  push edi 
005d7ed5  mov eax, esi 
005d7ed7  and esi, 0xfffffffe 
005d7eda  mov ecx, dword ptr [esi] 
005d7edc  mov dword ptr [ebp - 0xc], esp 
005d7edf  and eax, 1 
005d7ee2  mov dword ptr [ebp - 8], 0x402248 
005d7ee9  push esi 
005d7eea  mov dword ptr [ebp - 4], eax 
005d7eed  mov dword ptr [ebp + 8], esi 
005d7ef0  call dword ptr [ecx + 4] 
005d7ef3  mov ebx, dword ptr [0x5ea2cc] 
005d7ef9  xor edi, edi 
005d7efb  mov dword ptr [ebp - 0x60], edi 
005d7efe  lea edx, [ebp - 0x60] 
005d7f01  mov ecx, 0x5e011c 
005d7f06  mov dword ptr [ebp - 0x24], edi 
005d7f09  mov dword ptr [ebp - 0x34], edi 
005d7f0c  mov dword ptr [ebp - 0x38], edi 
005d7f0f  mov dword ptr [ebp - 0x3c], edi 
005d7f12  mov dword ptr [ebp - 0x40], edi 
005d7f15  mov dword ptr [ebp - 0x50], edi 
005d7f18  mov dword ptr [ebp - 0x70], edi 
005d7f1b  mov dword ptr [ebp - 0x80], edi 
005d7f1e  mov dword ptr [ebp - 0x98], edi 
005d7f24  mov dword ptr [ebp - 0xa8], edi 
005d7f2a  mov dword ptr [ebp - 0xb8], edi 
005d7f30  mov dword ptr [ebp - 0xc8], edi 
005d7f36  mov dword ptr [ebp - 0x58], edi 
005d7f39  mov dword ptr [ebp - 0x60], 2 
005d7f40  call ebx 
005d7f42  movsx eax, word ptr [0x5e0088] 
005d7f49  cmp eax, 0x320 
005d7f4e  je 0x5d8223 
005d7f54  cmp eax, 0x400 
005d7f59  jne 0x5d852c 
005d7f5f  mov edx, dword ptr [esi] 
005d7f61  push edi 
005d7f62  push 5 
005d7f64  push esi 
005d7f65  call dword ptr [edx + 0x360] 
005d7f6b  mov edi, dword ptr [0x5ea358] 
005d7f71  push eax 
005d7f72  lea eax, [ebp - 0x38] 
005d7f75  push eax 
005d7f76  call edi 
005d7f78  push eax 
005d7f79  lea ecx, [ebp - 0x50] 
005d7f7c  push ecx 
005d7f7d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d7f83  add esp, 0x10 
005d7f86  push eax 
005d7f87  call dword ptr [0x5ea450] __vbaI2Var
005d7f8d  mov dx, 0x37 
005d7f91  sub dx, ax 
005d7f94  jo 0x5d85ba 
005d7f9a  movsx eax, dx 
005d7f9d  mov dword ptr [ebp - 0xe0], eax 
005d7fa3  lea edx, [ebp - 0x60] 
005d7fa6  lea ecx, [ebp - 0x24] 
005d7fa9  fild dword ptr [ebp - 0xe0] 
005d7faf  mov dword ptr [ebp - 0x60], 4 
005d7fb6  fstp dword ptr [ebp - 0xe4] 
005d7fbc  fld dword ptr [ebp - 0xe4] 
005d7fc2  cmp dword ptr [0x5e0000], 0 
005d7fc9  jne 0x5d7fd3 
005d7fcb  fdiv dword ptr [0x4020a8] 
005d7fd1  jmp 0x5d7fde 
005d7fd3  push dword ptr [0x4020a8] 
005d7fd9  call 0x402388 
005d7fde  fstp dword ptr [ebp - 0x58] 
005d7fe1  fnstsw ax 
005d7fe3  test al, 0xd 
005d7fe5  jne 0x5d85b5 
005d7feb  call ebx 
005d7fed  lea ecx, [ebp - 0x38] 
005d7ff0  call dword ptr [0x5ea514] __vbaFreeObj
005d7ff6  mov ebx, dword ptr [0x5ea2d8] 
005d7ffc  lea ecx, [ebp - 0x50] 
005d7fff  call ebx 
005d8001  mov ecx, 1 
005d8006  mov dword ptr [ebp - 0x58], ecx 
005d8009  mov dword ptr [ebp - 0x78], ecx 
005d800c  mov eax, 2 
005d8011  lea ecx, [ebp - 0x60] 
005d8014  push ecx 
005d8015  mov dword ptr [ebp - 0x60], eax 
005d8018  mov dword ptr [ebp - 0x70], eax 
005d801b  mov dword ptr [ebp - 0x80], eax 
005d801e  lea edx, [ebp - 0x70] 
005d8021  push edx 
005d8022  lea eax, [ebp - 0x80] 
005d8025  push eax 
005d8026  lea ecx, [ebp - 0xa8] 
005d802c  push ecx 
005d802d  lea edx, [ebp - 0x98] 
005d8033  push edx 
005d8034  lea eax, [ebp - 0x34] 
005d8037  push eax 
005d8038  mov dword ptr [ebp - 0x68], 5 
005d803f  call dword ptr [0x5ea340] __vbaVarForInit
005d8045  test eax, eax 
005d8047  je 0x5d8176 
005d804d  lea ecx, [ebp - 0x60] 
005d8050  push ecx 
005d8051  lea edx, [ebp - 0x24] 
005d8054  push edx 
005d8055  lea eax, [ebp - 0x50] 
005d8058  push eax 
005d8059  mov dword ptr [ebp - 0x58], 0x37 
005d8060  mov dword ptr [ebp - 0x60], 2 
005d8067  call dword ptr [0x5ea4b0] __vbaVarAdd
005d806d  push eax 
005d806e  call dword ptr [0x5ea450] __vbaI2Var
005d8074  mov edx, dword ptr [ebp - 0x6c] 
005d8077  sub esp, 0x10 
005d807a  mov word ptr [ebp - 0x68], ax 
005d807e  mov ecx, esp 
005d8080  mov eax, 2 
005d8085  mov dword ptr [ecx], eax 
005d8087  mov dword ptr [ebp - 0x70], eax 
005d808a  mov eax, dword ptr [ebp - 0x68] 
005d808d  mov dword ptr [ecx + 4], edx 
005d8090  mov edx, dword ptr [ebp - 0x64] 
005d8093  mov dword ptr [ecx + 8], eax 
005d8096  mov eax, dword ptr [esi] 
005d8098  push 5 
005d809a  push esi 
005d809b  mov dword ptr [ecx + 0xc], edx 
005d809e  call dword ptr [eax + 0x360] 
005d80a4  push eax 
005d80a5  lea ecx, [ebp - 0x38] 
005d80a8  push ecx 
005d80a9  call edi 
005d80ab  push eax 
005d80ac  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d80b2  lea ecx, [ebp - 0x38] 
005d80b5  call dword ptr [0x5ea514] __vbaFreeObj
005d80bb  lea ecx, [ebp - 0x50] 
005d80be  call ebx 
005d80c0  mov edx, dword ptr [esi] 
005d80c2  push esi 
005d80c3  call dword ptr [edx + 0x304] 
005d80c9  push eax 
005d80ca  lea eax, [ebp - 0x40] 
005d80cd  push eax 
005d80ce  call edi 
005d80d0  mov ecx, dword ptr [esi] 
005d80d2  mov ebx, dword ptr [eax] 
005d80d4  push 0x41138c 
005d80d9  push 0 
005d80db  push 0xe 
005d80dd  push esi 
005d80de  mov dword ptr [ebp - 0x84], eax 
005d80e4  call dword ptr [ecx + 0x360] 
005d80ea  push eax 
005d80eb  lea edx, [ebp - 0x38] 
005d80ee  push edx 
005d80ef  call edi 
005d80f1  push eax 
005d80f2  lea eax, [ebp - 0x50] 
005d80f5  push eax 
005d80f6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d80fc  add esp, 0x10 
005d80ff  push eax 
005d8100  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d8106  push eax 
005d8107  lea ecx, [ebp - 0x3c] 
005d810a  push ecx 
005d810b  call edi 
005d810d  mov dword ptr [ebp - 0xe8], ebx 
005d8113  mov ebx, dword ptr [ebp - 0x84] 
005d8119  mov edx, dword ptr [ebp - 0xe8] 
005d811f  push eax 
005d8120  push ebx 
005d8121  call dword ptr [edx + 0x64] 
005d8124  test eax, eax 
005d8126  jge 0x5d8137 
005d8128  push 0x64 
005d812a  push 0x40d8e0 
005d812f  push ebx 
005d8130  push eax 
005d8131  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d8137  lea eax, [ebp - 0x40] 
005d813a  push eax 
005d813b  lea ecx, [ebp - 0x3c] 
005d813e  push ecx 
005d813f  lea edx, [ebp - 0x38] 
005d8142  push edx 
005d8143  push 3 
005d8145  call dword ptr [0x5ea300] __vbaFreeObjList
005d814b  mov ebx, dword ptr [0x5ea2d8] 
005d8151  add esp, 0x10 
005d8154  lea ecx, [ebp - 0x50] 
005d8157  call ebx 
005d8159  lea eax, [ebp - 0xa8] 
005d815f  push eax 
005d8160  lea ecx, [ebp - 0x98] 
005d8166  push ecx 
005d8167  lea edx, [ebp - 0x34] 
005d816a  push edx 
005d816b  call dword ptr [0x5ea508] __vbaVarForNext
005d8171  jmp 0x5d8045 
005d8176  sub esp, 0x10 
005d8179  mov edx, esp 
005d817b  mov ecx, 2 
005d8180  mov dword ptr [edx], ecx 
005d8182  mov dword ptr [ebp - 0x60], ecx 
005d8185  mov ecx, dword ptr [ebp - 0x5c] 
005d8188  mov dword ptr [edx + 4], ecx 
005d818b  mov ecx, dword ptr [esi] 
005d818d  mov eax, 0x37 
005d8192  mov dword ptr [edx + 8], eax 
005d8195  mov dword ptr [ebp - 0x58], eax 
005d8198  mov eax, dword ptr [ebp - 0x54] 
005d819b  push 5 
005d819d  push esi 
005d819e  mov dword ptr [edx + 0xc], eax 
005d81a1  call dword ptr [ecx + 0x360] 
005d81a7  push eax 
005d81a8  lea edx, [ebp - 0x38] 
005d81ab  push edx 
005d81ac  call edi 
005d81ae  push eax 
005d81af  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d81b5  lea ecx, [ebp - 0x38] 
005d81b8  call dword ptr [0x5ea514] __vbaFreeObj
005d81be  mov eax, dword ptr [esi] 
005d81c0  push esi 
005d81c1  call dword ptr [eax + 0x304] 
005d81c7  push eax 
005d81c8  lea ecx, [ebp - 0x40] 
005d81cb  push ecx 
005d81cc  call edi 
005d81ce  mov edx, dword ptr [esi] 
005d81d0  mov ebx, dword ptr [eax] 
005d81d2  push 0x41138c 
005d81d7  push 0 
005d81d9  push 0xe 
005d81db  push esi 
005d81dc  mov dword ptr [ebp - 0x84], eax 
005d81e2  call dword ptr [edx + 0x360] 
005d81e8  push eax 
005d81e9  lea eax, [ebp - 0x38] 
005d81ec  push eax 
005d81ed  call edi 
005d81ef  push eax 
005d81f0  lea ecx, [ebp - 0x50] 
005d81f3  push ecx 
005d81f4  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d81fa  add esp, 0x10 
005d81fd  push eax 
005d81fe  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d8204  push eax 
005d8205  lea edx, [ebp - 0x3c] 
005d8208  push edx 
005d8209  call edi 
005d820b  mov edi, dword ptr [ebp - 0x84] 
005d8211  push eax 
005d8212  push edi 
005d8213  call dword ptr [ebx + 0x64] 
005d8216  test eax, eax 
005d8218  jge 0x5d84ed 
005d821e  jmp 0x5d84de 
005d8223  mov eax, dword ptr [esi] 
005d8225  push edi 
005d8226  push 5 
005d8228  push esi 
005d8229  call dword ptr [eax + 0x360] 
005d822f  mov edi, dword ptr [0x5ea358] 
005d8235  push eax 
005d8236  lea ecx, [ebp - 0x38] 
005d8239  push ecx 
005d823a  call edi 
005d823c  push eax 
005d823d  lea edx, [ebp - 0x50] 
005d8240  push edx 
005d8241  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d8247  add esp, 0x10 
005d824a  push eax 
005d824b  call dword ptr [0x5ea450] __vbaI2Var
005d8251  mov cx, 0x2b 
005d8255  sub cx, ax 
005d8258  jo 0x5d85ba 
005d825e  movsx edx, cx 
005d8261  mov dword ptr [ebp - 0xec], edx 
005d8267  lea edx, [ebp - 0x60] 
005d826a  lea ecx, [ebp - 0x24] 
005d826d  fild dword ptr [ebp - 0xec] 
005d8273  mov dword ptr [ebp - 0x60], 4 
005d827a  fstp dword ptr [ebp - 0xf0] 
005d8280  fld dword ptr [ebp - 0xf0] 
005d8286  cmp dword ptr [0x5e0000], 0 
005d828d  jne 0x5d8297 
005d828f  fdiv dword ptr [0x4020a8] 
005d8295  jmp 0x5d82a2 
005d8297  push dword ptr [0x4020a8] 
005d829d  call 0x402388 
005d82a2  fstp dword ptr [ebp - 0x58] 
005d82a5  fnstsw ax 
005d82a7  test al, 0xd 
005d82a9  jne 0x5d85b5 
005d82af  call ebx 
005d82b1  lea ecx, [ebp - 0x38] 
005d82b4  call dword ptr [0x5ea514] __vbaFreeObj
005d82ba  mov ebx, dword ptr [0x5ea2d8] 
005d82c0  lea ecx, [ebp - 0x50] 
005d82c3  call ebx 
005d82c5  mov eax, 2 
005d82ca  mov ecx, 1 
005d82cf  mov dword ptr [ebp - 0x60], eax 
005d82d2  mov dword ptr [ebp - 0x70], eax 
005d82d5  mov dword ptr [ebp - 0x80], eax 
005d82d8  mov dword ptr [ebp - 0x58], ecx 
005d82db  mov dword ptr [ebp - 0x78], ecx 
005d82de  lea eax, [ebp - 0x60] 
005d82e1  push eax 
005d82e2  lea ecx, [ebp - 0x70] 
005d82e5  push ecx 
005d82e6  lea edx, [ebp - 0x80] 
005d82e9  push edx 
005d82ea  lea eax, [ebp - 0xc8] 
005d82f0  push eax 
005d82f1  lea ecx, [ebp - 0xb8] 
005d82f7  push ecx 
005d82f8  lea edx, [ebp - 0x34] 
005d82fb  push edx 
005d82fc  mov dword ptr [ebp - 0x68], 5 
005d8303  call dword ptr [0x5ea340] __vbaVarForInit
005d8309  test eax, eax 
005d830b  je 0x5d843a 
005d8311  lea eax, [ebp - 0x60] 
005d8314  push eax 
005d8315  lea ecx, [ebp - 0x24] 
005d8318  push ecx 
005d8319  lea edx, [ebp - 0x50] 
005d831c  push edx 
005d831d  mov dword ptr [ebp - 0x58], 0x2b 
005d8324  mov dword ptr [ebp - 0x60], 2 
005d832b  call dword ptr [0x5ea4b0] __vbaVarAdd
005d8331  push eax 
005d8332  call dword ptr [0x5ea450] __vbaI2Var
005d8338  mov edx, dword ptr [ebp - 0x6c] 
005d833b  sub esp, 0x10 
005d833e  mov word ptr [ebp - 0x68], ax 
005d8342  mov ecx, esp 
005d8344  mov eax, 2 
005d8349  mov dword ptr [ecx], eax 
005d834b  mov dword ptr [ebp - 0x70], eax 
005d834e  mov eax, dword ptr [ebp - 0x68] 
005d8351  mov dword ptr [ecx + 4], edx 
005d8354  mov edx, dword ptr [ebp - 0x64] 
005d8357  mov dword ptr [ecx + 8], eax 
005d835a  mov eax, dword ptr [esi] 
005d835c  push 5 
005d835e  push esi 
005d835f  mov dword ptr [ecx + 0xc], edx 
005d8362  call dword ptr [eax + 0x360] 
005d8368  push eax 
005d8369  lea ecx, [ebp - 0x38] 
005d836c  push ecx 
005d836d  call edi 
005d836f  push eax 
005d8370  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d8376  lea ecx, [ebp - 0x38] 
005d8379  call dword ptr [0x5ea514] __vbaFreeObj
005d837f  lea ecx, [ebp - 0x50] 
005d8382  call ebx 
005d8384  mov edx, dword ptr [esi] 
005d8386  push esi 
005d8387  call dword ptr [edx + 0x304] 
005d838d  push eax 
005d838e  lea eax, [ebp - 0x40] 
005d8391  push eax 
005d8392  call edi 
005d8394  mov ecx, dword ptr [esi] 
005d8396  mov ebx, dword ptr [eax] 
005d8398  push 0x41138c 
005d839d  push 0 
005d839f  push 0xe 
005d83a1  push esi 
005d83a2  mov dword ptr [ebp - 0x84], eax 
005d83a8  call dword ptr [ecx + 0x360] 
005d83ae  push eax 
005d83af  lea edx, [ebp - 0x38] 
005d83b2  push edx 
005d83b3  call edi 
005d83b5  push eax 
005d83b6  lea eax, [ebp - 0x50] 
005d83b9  push eax 
005d83ba  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d83c0  add esp, 0x10 
005d83c3  push eax 
005d83c4  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d83ca  push eax 
005d83cb  lea ecx, [ebp - 0x3c] 
005d83ce  push ecx 
005d83cf  call edi 
005d83d1  mov dword ptr [ebp - 0xf4], ebx 
005d83d7  mov ebx, dword ptr [ebp - 0x84] 
005d83dd  mov edx, dword ptr [ebp - 0xf4] 
005d83e3  push eax 
005d83e4  push ebx 
005d83e5  call dword ptr [edx + 0x64] 
005d83e8  test eax, eax 
005d83ea  jge 0x5d83fb 
005d83ec  push 0x64 
005d83ee  push 0x40d8e0 
005d83f3  push ebx 
005d83f4  push eax 
005d83f5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d83fb  lea eax, [ebp - 0x40] 
005d83fe  push eax 
005d83ff  lea ecx, [ebp - 0x3c] 
005d8402  push ecx 
005d8403  lea edx, [ebp - 0x38] 
005d8406  push edx 
005d8407  push 3 
005d8409  call dword ptr [0x5ea300] __vbaFreeObjList
005d840f  mov ebx, dword ptr [0x5ea2d8] 
005d8415  add esp, 0x10 
005d8418  lea ecx, [ebp - 0x50] 
005d841b  call ebx 
005d841d  lea eax, [ebp - 0xc8] 
005d8423  push eax 
005d8424  lea ecx, [ebp - 0xb8] 
005d842a  push ecx 
005d842b  lea edx, [ebp - 0x34] 
005d842e  push edx 
005d842f  call dword ptr [0x5ea508] __vbaVarForNext
005d8435  jmp 0x5d8309 
005d843a  sub esp, 0x10 
005d843d  mov edx, esp 
005d843f  mov ecx, 2 
005d8444  mov dword ptr [edx], ecx 
005d8446  mov dword ptr [ebp - 0x60], ecx 
005d8449  mov ecx, dword ptr [ebp - 0x5c] 
005d844c  mov dword ptr [edx + 4], ecx 
005d844f  mov ecx, dword ptr [esi] 
005d8451  mov eax, 0x2b 
005d8456  mov dword ptr [edx + 8], eax 
005d8459  mov dword ptr [ebp - 0x58], eax 
005d845c  mov eax, dword ptr [ebp - 0x54] 
005d845f  push 5 
005d8461  push esi 
005d8462  mov dword ptr [edx + 0xc], eax 
005d8465  call dword ptr [ecx + 0x360] 
005d846b  push eax 
005d846c  lea edx, [ebp - 0x38] 
005d846f  push edx 
005d8470  call edi 
005d8472  push eax 
005d8473  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d8479  lea ecx, [ebp - 0x38] 
005d847c  call dword ptr [0x5ea514] __vbaFreeObj
005d8482  mov eax, dword ptr [esi] 
005d8484  push esi 
005d8485  call dword ptr [eax + 0x304] 
005d848b  push eax 
005d848c  lea ecx, [ebp - 0x40] 
005d848f  push ecx 
005d8490  call edi 
005d8492  mov edx, dword ptr [esi] 
005d8494  mov ebx, dword ptr [eax] 
005d8496  push 0x41138c 
005d849b  push 0 
005d849d  push 0xe 
005d849f  push esi 
005d84a0  mov dword ptr [ebp - 0x84], eax 
005d84a6  call dword ptr [edx + 0x360] 
005d84ac  push eax 
005d84ad  lea eax, [ebp - 0x38] 
005d84b0  push eax 
005d84b1  call edi 
005d84b3  push eax 
005d84b4  lea ecx, [ebp - 0x50] 
005d84b7  push ecx 
005d84b8  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d84be  add esp, 0x10 
005d84c1  push eax 
005d84c2  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d84c8  push eax 
005d84c9  lea edx, [ebp - 0x3c] 
005d84cc  push edx 
005d84cd  call edi 
005d84cf  mov edi, dword ptr [ebp - 0x84] 
005d84d5  push eax 
005d84d6  push edi 
005d84d7  call dword ptr [ebx + 0x64] 
005d84da  test eax, eax 
005d84dc  jge 0x5d84ed 
005d84de  push 0x64 
005d84e0  push 0x40d8e0 
005d84e5  push edi 
005d84e6  push eax 
005d84e7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d84ed  lea eax, [ebp - 0x40] 
005d84f0  push eax 
005d84f1  lea ecx, [ebp - 0x3c] 
005d84f4  push ecx 
005d84f5  lea edx, [ebp - 0x38] 
005d84f8  push edx 
005d84f9  push 3 
005d84fb  call dword ptr [0x5ea300] __vbaFreeObjList
005d8501  add esp, 0x10 
005d8504  lea ecx, [ebp - 0x50] 
005d8507  call dword ptr [0x5ea2d8] __vbaFreeVar
005d850d  lea edx, [ebp - 0x60] 
005d8510  lea ecx, [esi + 0x94] 
005d8516  mov dword ptr [ebp - 0x58], 0 
005d851d  mov dword ptr [ebp - 0x60], 0xb 
005d8524  call dword ptr [0x5ea2cc] __vbaVarMove
005d852a  xor edi, edi 
005d852c  mov dword ptr [esi + 0x188], edi 
005d8532  mov dword ptr [ebp - 4], edi 
005d8535  wait  
005d8536  push 0x5d8596 
005d853b  jmp 0x5d855e 
005d853d  lea eax, [ebp - 0x40] 
005d8540  push eax 
005d8541  lea ecx, [ebp - 0x3c] 
005d8544  push ecx 
005d8545  lea edx, [ebp - 0x38] 
005d8548  push edx 
005d8549  push 3 
005d854b  call dword ptr [0x5ea300] __vbaFreeObjList
005d8551  add esp, 0x10 
005d8554  lea ecx, [ebp - 0x50] 
005d8557  call dword ptr [0x5ea2d8] __vbaFreeVar
005d855d  ret  
005d855e  lea eax, [ebp - 0xc8] 
005d8564  push eax 
005d8565  lea ecx, [ebp - 0xb8] 
005d856b  push ecx 
005d856c  lea edx, [ebp - 0xa8] 
005d8572  push edx 
005d8573  lea eax, [ebp - 0x98] 
005d8579  push eax 
005d857a  push 4 
005d857c  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d8582  mov esi, dword ptr [0x5ea2d8] 
005d8588  add esp, 0x14 
005d858b  lea ecx, [ebp - 0x24] 
005d858e  call esi 
005d8590  lea ecx, [ebp - 0x34] 
005d8593  jmp esi 
005d8595  ret  
005d8596  mov eax, dword ptr [ebp + 8] 
005d8599  mov ecx, dword ptr [eax] 
005d859b  push eax 
005d859c  call dword ptr [ecx + 8] 
005d859f  mov ecx, dword ptr [ebp - 0x14] 
005d85a2  mov eax, dword ptr [ebp - 4] 
005d85a5  pop edi 
005d85a6  pop esi 
005d85a7  mov dword ptr fs:[0], ecx 
005d85ae  pop ebx 
005d85af  mov esp, ebp 
005d85b1  pop ebp 
005d85b2  ret 0x14 
005d85b5  jmp 0x40237c 
005d85ba  call dword ptr [0x5ea458] __vbaErrorOverflow
