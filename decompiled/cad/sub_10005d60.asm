10005d60  sub esp, 0x2c
10005d63  mov ecx, dword ptr [esp + 0x34]
10005d67  xor eax, eax
10005d69  push ebx
10005d6a  push ebp
10005d6b  mov ax, word ptr [ecx]
10005d6e  push esi
10005d6f  push edi
10005d70  mov dword ptr [esp + 0x18], 0xffffffff
10005d78  mov dword ptr [esp + 0x10], 0
10005d80  mov dword ptr [esp + 0x1c], eax
10005d84  mov ebx, dword ptr [esp + 0x40]
10005d88  mov eax, dword ptr [esp + 0x10]
10005d8c  mov edx, eax
10005d8e  and edx, 0xf
10005d91  cmp dl, 0xf
10005d94  jne 0x10005dbe
10005d96  mov ecx, dword ptr [esp + 0x44]
10005d9a  push eax
10005d9b  lea eax, [esp + 0x20]
10005d9f  push eax
10005da0  push ecx
10005da1  call 0x100070e0
10005da6  mov ecx, dword ptr [esp + 0x30]
10005daa  mov eax, dword ptr [esp + 0x1c]
10005dae  add esp, 0xc
10005db1  and ch, 0xf7
10005db4  and al, 0xf3
10005db6  mov dword ptr [esp + 0x24], ecx
10005dba  mov dword ptr [esp + 0x10], eax
10005dbe  push 0x1001bc08
10005dc3  push ebx
10005dc4  call 0x100067d0
10005dc9  mov ebx, eax
10005dcb  add esp, 8
10005dce  test ebx, ebx
10005dd0  je 0x100067c6
10005dd6  mov esi, 0x1001b968
10005ddb  mov eax, 0x1001bc08
10005de0  mov dl, byte ptr [eax]
10005de2  mov cl, dl
10005de4  cmp dl, byte ptr [esi]
10005de6  jne 0x10005e04
10005de8  test cl, cl
10005dea  je 0x10005e00
10005dec  mov dl, byte ptr [eax + 1]
10005def  mov cl, dl
10005df1  cmp dl, byte ptr [esi + 1]
10005df4  jne 0x10005e04
10005df6  add eax, 2
10005df9  add esi, 2
10005dfc  test cl, cl
10005dfe  jne 0x10005de0
10005e00  xor eax, eax
10005e02  jmp 0x10005e09
10005e04  sbb eax, eax
10005e06  sbb eax, -1
10005e09  test eax, eax
10005e0b  jne 0x10005e3f
10005e0d  mov eax, dword ptr [esp + 0x18]
10005e11  cmp eax, -1
10005e14  je 0x10005e22
10005e16  cmp eax, dword ptr [0x1001bc74]
10005e1c  je 0x100067c6
10005e22  mov eax, dword ptr [esp + 0x48]
10005e26  lea ecx, [esp + 0x18]
10005e2a  push eax
10005e2b  push ecx
10005e2c  push ebx
10005e2d  call 0x10006830
10005e32  mov ebx, eax
10005e34  add esp, 0xc
10005e37  test ebx, ebx
10005e39  je 0x100067c6
10005e3f  mov eax, dword ptr [esp + 0x18]
10005e43  cmp eax, -1
10005e46  je 0x10005e54
10005e48  cmp dword ptr [0x1001bc74], eax
10005e4e  jne 0x10005d88
10005e54  mov esi, 0x1001b960
10005e59  mov eax, 0x1001bc08
10005e5e  mov dl, byte ptr [eax]
10005e60  mov cl, dl
10005e62  cmp dl, byte ptr [esi]
10005e64  jne 0x10005e82
10005e66  test cl, cl
10005e68  je 0x10005e7e
10005e6a  mov dl, byte ptr [eax + 1]
10005e6d  mov cl, dl
10005e6f  cmp dl, byte ptr [esi + 1]
10005e72  jne 0x10005e82
10005e74  add eax, 2
10005e77  add esi, 2
10005e7a  test cl, cl
10005e7c  jne 0x10005e5e
10005e7e  xor eax, eax
10005e80  jmp 0x10005e87
10005e82  sbb eax, eax
10005e84  sbb eax, -1
10005e87  test eax, eax
10005e89  jne 0x10005ecd
10005e8b  mov eax, dword ptr [esp + 0x48]
10005e8f  lea ecx, [esp + 0x20]
10005e93  push eax
10005e94  push ecx
10005e95  push ebx
10005e96  call 0x10006830
10005e9b  mov ebx, eax
10005e9d  add esp, 0xc
10005ea0  test ebx, ebx
10005ea2  je 0x100067c6
10005ea8  mov edx, dword ptr [0x1003d1e4]
10005eae  mov eax, dword ptr [esp + 0x20]
10005eb2  add eax, edx
10005eb4  mov dword ptr [esp + 0x24], 0x800
10005ebc  mov dword ptr [esp + 0x20], eax
10005ec0  mov dword ptr [esp + 0x10], 0x11
10005ec8  jmp 0x10005d88
10005ecd  mov esi, 0x1001b958
10005ed2  mov eax, 0x1001bc08
10005ed7  mov dl, byte ptr [eax]
10005ed9  mov cl, dl
10005edb  cmp dl, byte ptr [esi]
10005edd  jne 0x10005efb
10005edf  test cl, cl
10005ee1  je 0x10005ef7
10005ee3  mov dl, byte ptr [eax + 1]
10005ee6  mov cl, dl
10005ee8  cmp dl, byte ptr [esi + 1]
10005eeb  jne 0x10005efb
10005eed  add eax, 2
10005ef0  add esi, 2
10005ef3  test cl, cl
10005ef5  jne 0x10005ed7
10005ef7  xor eax, eax
10005ef9  jmp 0x10005f00
10005efb  sbb eax, eax
10005efd  sbb eax, -1
10005f00  test eax, eax
10005f02  jne 0x10005f46
10005f04  mov eax, dword ptr [esp + 0x48]
10005f08  lea ecx, [esp + 0x20]
10005f0c  push eax
10005f0d  push ecx
10005f0e  push ebx
10005f0f  call 0x10006830
10005f14  mov ebx, eax
10005f16  add esp, 0xc
10005f19  test ebx, ebx
10005f1b  je 0x100067c6
10005f21  mov edx, dword ptr [0x1003d1e4]
10005f27  mov eax, dword ptr [esp + 0x20]
10005f2b  add eax, edx
10005f2d  mov dword ptr [esp + 0x24], 0x800
10005f35  mov dword ptr [esp + 0x20], eax
10005f39  mov dword ptr [esp + 0x10], 0x21
10005f41  jmp 0x10005d88
10005f46  mov esi, 0x1001b950
10005f4b  mov eax, 0x1001bc08
10005f50  mov dl, byte ptr [eax]
10005f52  mov cl, dl
10005f54  cmp dl, byte ptr [esi]
10005f56  jne 0x10005f74
10005f58  test cl, cl
10005f5a  je 0x10005f70
10005f5c  mov dl, byte ptr [eax + 1]
10005f5f  mov cl, dl
10005f61  cmp dl, byte ptr [esi + 1]
10005f64  jne 0x10005f74
10005f66  add eax, 2
10005f69  add esi, 2
10005f6c  test cl, cl
10005f6e  jne 0x10005f50
10005f70  xor eax, eax
10005f72  jmp 0x10005f79
10005f74  sbb eax, eax
10005f76  sbb eax, -1
10005f79  test eax, eax
10005f7b  jne 0x10005fbf
10005f7d  mov eax, dword ptr [esp + 0x48]
10005f81  lea ecx, [esp + 0x20]
10005f85  push eax
10005f86  push ecx
10005f87  push ebx
10005f88  call 0x10006830
10005f8d  mov ebx, eax
10005f8f  add esp, 0xc
10005f92  test ebx, ebx
10005f94  je 0x100067c6
10005f9a  mov edx, dword ptr [0x1003d1e4]
10005fa0  mov eax, dword ptr [esp + 0x20]
10005fa4  add eax, edx
10005fa6  mov dword ptr [esp + 0x24], 0x800
10005fae  mov dword ptr [esp + 0x20], eax
10005fb2  mov dword ptr [esp + 0x10], 0x41
10005fba  jmp 0x10005d88
10005fbf  mov edi, dword ptr [esp + 0x10]
10005fc3  and edi, 1
10005fc6  je 0x10006126
10005fcc  mov esi, 0x1001b948
10005fd1  mov eax, 0x1001bc08
10005fd6  mov dl, byte ptr [eax]
10005fd8  mov cl, dl
10005fda  cmp dl, byte ptr [esi]
10005fdc  jne 0x10005ffa
10005fde  test cl, cl
10005fe0  je 0x10005ff6
10005fe2  mov dl, byte ptr [eax + 1]
10005fe5  mov cl, dl
10005fe7  cmp dl, byte ptr [esi + 1]
10005fea  jne 0x10005ffa
10005fec  add eax, 2
10005fef  add esi, 2
10005ff2  test cl, cl
10005ff4  jne 0x10005fd6
10005ff6  xor eax, eax
10005ff8  jmp 0x10005fff
10005ffa  sbb eax, eax
10005ffc  sbb eax, -1
10005fff  test eax, eax
10006001  jne 0x10006126
10006007  push 0x1001bc08
1000600c  push ebx
1000600d  call 0x100067d0
10006012  add esp, 8
10006015  mov dword ptr [esp + 0x40], eax
10006019  test eax, eax
1000601b  je 0x100067c6
10006021  mov edi, dword ptr [esp + 0x24]
10006025  mov al, byte ptr [0x1001bc08]
1000602a  and edi, 0xfffff8ff
10006030  cmp al, 0x2b
10006032  mov edx, 0x1001bc08
10006037  jne 0x1000604a
10006039  or edi, 0x100
1000603f  mov edx, 0x1001bc09
10006044  mov dword ptr [esp + 0x24], edi
10006048  jmp 0x10006069
1000604a  cmp al, 0x2d
1000604c  jne 0x1000605f
1000604e  or edi, 0x200
10006054  mov edx, 0x1001bc09
10006059  mov dword ptr [esp + 0x24], edi
1000605d  jmp 0x10006069
1000605f  or edi, 0x400
10006065  mov dword ptr [esp + 0x24], edi
10006069  mov dword ptr [esp + 0x14], 0
10006071  mov ebp, 0x1001b700
10006076  mov esi, dword ptr [ebp]
10006079  mov eax, edx
1000607b  mov bl, byte ptr [eax]
1000607d  mov cl, bl
1000607f  cmp bl, byte ptr [esi]
10006081  jne 0x1000609f
10006083  test cl, cl
10006085  je 0x1000609b
10006087  mov bl, byte ptr [eax + 1]
1000608a  mov cl, bl
1000608c  cmp bl, byte ptr [esi + 1]
1000608f  jne 0x1000609f
10006091  add eax, 2
10006094  add esi, 2
10006097  test cl, cl
10006099  jne 0x1000607b
1000609b  xor eax, eax
1000609d  jmp 0x100060a4
1000609f  sbb eax, eax
100060a1  sbb eax, -1
100060a4  test eax, eax
100060a6  je 0x100060be
100060a8  mov esi, dword ptr [esp + 0x14]
100060ac  add ebp, 4
100060af  inc esi
100060b0  cmp ebp, 0x1001b728
100060b6  mov dword ptr [esp + 0x14], esi
100060ba  jl 0x10006076
100060bc  jmp 0x100060ce
100060be  mov eax, dword ptr [esp + 0x14]
100060c2  and edi, 0xffffff00
100060c8  or edi, eax
100060ca  mov dword ptr [esp + 0x24], edi
100060ce  cmp dword ptr [esp + 0x14], 0xa
100060d3  je 0x100067c6
100060d9  mov eax, dword ptr [esp + 0x10]
100060dd  and al, 0xf3
100060df  or al, 2
100060e1  test al, 0x40
100060e3  mov dword ptr [esp + 0x10], eax
100060e7  je 0x10005d84
100060ed  mov eax, edi
100060ef  and eax, 0xff
100060f4  cmp eax, 7
100060f7  jne 0x1000610b
100060f9  and edi, 0xffffff0a
100060ff  or edi, 0xa
10006102  mov dword ptr [esp + 0x24], edi
10006106  jmp 0x10005d84
1000610b  cmp eax, 8
1000610e  jne 0x10005d84
10006114  and edi, 0xffffff0b
1000611a  or edi, 0xb
1000611d  mov dword ptr [esp + 0x24], edi
10006121  jmp 0x10005d84
10006126  test edi, edi
10006128  je 0x10006271
1000612e  mov esi, 0x1001b940
10006133  mov eax, 0x1001bc08
10006138  mov dl, byte ptr [eax]
1000613a  mov cl, dl
1000613c  cmp dl, byte ptr [esi]
1000613e  jne 0x1000615c
10006140  test cl, cl
10006142  je 0x10006158
10006144  mov dl, byte ptr [eax + 1]
10006147  mov cl, dl
10006149  cmp dl, byte ptr [esi + 1]
1000614c  jne 0x1000615c
1000614e  add eax, 2
10006151  add esi, 2
10006154  test cl, cl
10006156  jne 0x10006138
10006158  xor eax, eax
1000615a  jmp 0x10006161
1000615c  sbb eax, eax
1000615e  sbb eax, -1
10006161  test eax, eax
10006163  jne 0x100061c7
10006165  mov esi, dword ptr [esp + 0x48]
10006169  lea eax, [esp + 0x28]
1000616d  push esi
1000616e  push eax
1000616f  push ebx
10006170  call 0x10006830
10006175  add esp, 0xc
10006178  test eax, eax
1000617a  je 0x100067c6
10006180  lea ecx, [esp + 0x2c]
10006184  push esi
10006185  push ecx
10006186  push eax
10006187  call 0x10006830
1000618c  mov ebx, eax
1000618e  add esp, 0xc
10006191  test ebx, ebx
10006193  je 0x100067c6
10006199  mov eax, dword ptr [0x1003d1ec]
1000619e  mov ecx, dword ptr [esp + 0x2c]
100061a2  mov edx, dword ptr [0x1003d1e0]
100061a8  mov esi, dword ptr [esp + 0x28]
100061ac  add ecx, eax
100061ae  mov eax, dword ptr [esp + 0x10]
100061b2  add esi, edx
100061b4  or al, 4
100061b6  mov dword ptr [esp + 0x28], esi
100061ba  mov dword ptr [esp + 0x2c], ecx
100061be  mov dword ptr [esp + 0x10], eax
100061c2  jmp 0x10005d88
100061c7  test edi, edi
100061c9  je 0x10006271
100061cf  mov esi, 0x1001b938
100061d4  mov eax, 0x1001bc08
100061d9  mov dl, byte ptr [eax]
100061db  mov cl, dl
100061dd  cmp dl, byte ptr [esi]
100061df  jne 0x100061fd
100061e1  test cl, cl
100061e3  je 0x100061f9
100061e5  mov dl, byte ptr [eax + 1]
100061e8  mov cl, dl
100061ea  cmp dl, byte ptr [esi + 1]
100061ed  jne 0x100061fd
100061ef  add eax, 2
100061f2  add esi, 2
100061f5  test cl, cl
100061f7  jne 0x100061d9
100061f9  xor eax, eax
100061fb  jmp 0x10006202
100061fd  sbb eax, eax
100061ff  sbb eax, -1
10006202  test eax, eax
10006204  jne 0x10006271
10006206  mov esi, dword ptr [esp + 0x48]
1000620a  lea eax, [esp + 0x30]
1000620e  push esi
1000620f  push eax
10006210  push ebx
10006211  call 0x10006830
10006216  add esp, 0xc
10006219  test eax, eax
1000621b  je 0x100067c6
10006221  test byte ptr [esp + 0x10], 0x40
10006226  je 0x10006241
10006228  lea ecx, [esp + 0x38]
1000622c  push esi
1000622d  push ecx
1000622e  push eax
1000622f  call 0x10006830
10006234  add esp, 0xc
10006237  test eax, eax
10006239  je 0x100067c6
1000623f  jmp 0x10006249
10006241  mov dword ptr [esp + 0x38], 0
10006249  lea edx, [esp + 0x34]
1000624d  push esi
1000624e  push edx
1000624f  push eax
10006250  call 0x10006830
10006255  mov ebx, eax
10006257  add esp, 0xc
1000625a  test ebx, ebx
1000625c  je 0x100067c6
10006262  mov eax, dword ptr [esp + 0x10]
10006266  or al, 8
10006268  mov dword ptr [esp + 0x10], eax
1000626c  jmp 0x10005d88
10006271  mov esi, 0x1001b930
10006276  mov eax, 0x1001bc08
1000627b  mov dl, byte ptr [eax]
1000627d  mov cl, dl
1000627f  cmp dl, byte ptr [esi]
10006281  jne 0x1000629f
10006283  test cl, cl
10006285  je 0x1000629b
10006287  mov dl, byte ptr [eax + 1]
1000628a  mov cl, dl
1000628c  cmp dl, byte ptr [esi + 1]
1000628f  jne 0x1000629f
10006291  add eax, 2
10006294  add esi, 2
10006297  test cl, cl
10006299  jne 0x1000627b
1000629b  xor eax, eax
1000629d  jmp 0x100062a4
1000629f  sbb eax, eax
100062a1  sbb eax, -1
100062a4  xor ebp, ebp
100062a6  cmp eax, ebp
100062a8  jne 0x10006445
100062ae  mov eax, dword ptr [esp + 0x44]
100062b2  push 0x1001bc08
100062b7  push ebx
100062b8  mov dword ptr [esp + 0x18], ebp
100062bc  mov dword ptr [eax + 8], ebp
100062bf  call 0x100067d0
100062c4  mov edi, eax
100062c6  add esp, 8
100062c9  cmp edi, ebp
100062cb  je 0x100067c6
100062d1  mov esi, 0x1001b92c
100062d6  mov ecx, 0x1001bc08
100062db  mov al, byte ptr [ecx]
100062dd  mov bl, byte ptr [esi]
100062df  mov dl, al
100062e1  cmp al, bl
100062e3  jne 0x10006303
100062e5  test dl, dl
100062e7  je 0x100062ff
100062e9  mov al, byte ptr [ecx + 1]
100062ec  mov bl, byte ptr [esi + 1]
100062ef  mov dl, al
100062f1  cmp al, bl
100062f3  jne 0x10006303
100062f5  add ecx, 2
100062f8  add esi, 2
100062fb  test dl, dl
100062fd  jne 0x100062db
100062ff  xor ecx, ecx
10006301  jmp 0x10006308
10006303  sbb ecx, ecx
10006305  sbb ecx, -1
10006308  cmp ecx, ebp
1000630a  jne 0x100067c6
10006310  push 0x1001bc08
10006315  push edi
10006316  call 0x100067d0
1000631b  mov ebx, eax
1000631d  add esp, 8
10006320  cmp ebx, ebp
10006322  je 0x100067c6
10006328  mov esi, 0x1001b928
1000632d  mov eax, 0x1001bc08
10006332  mov dl, byte ptr [eax]
10006334  mov cl, dl
10006336  cmp dl, byte ptr [esi]
10006338  jne 0x10006356
1000633a  test cl, cl
1000633c  je 0x10006352
1000633e  mov dl, byte ptr [eax + 1]
10006341  mov cl, dl
10006343  cmp dl, byte ptr [esi + 1]
10006346  jne 0x10006356
10006348  add eax, 2
1000634b  add esi, 2
1000634e  test cl, cl
10006350  jne 0x10006332
10006352  xor eax, eax
10006354  jmp 0x1000635b
10006356  sbb eax, eax
10006358  sbb eax, -1
1000635b  test eax, eax
1000635d  je 0x10005d88
10006363  mov dword ptr [esp + 0x14], 0
1000636b  mov edi, 0x1001b728
10006370  mov esi, dword ptr [edi]
10006372  mov eax, 0x1001bc08
10006377  mov dl, byte ptr [eax]
10006379  mov cl, dl
1000637b  cmp dl, byte ptr [esi]
1000637d  jne 0x1000639b
1000637f  test cl, cl
10006381  je 0x10006397
10006383  mov dl, byte ptr [eax + 1]
10006386  mov cl, dl
10006388  cmp dl, byte ptr [esi + 1]
1000638b  jne 0x1000639b
1000638d  add eax, 2
10006390  add esi, 2
10006393  test cl, cl
10006395  jne 0x10006377
10006397  xor eax, eax
10006399  jmp 0x100063a0
1000639b  sbb eax, eax
1000639d  sbb eax, -1
100063a0  test eax, eax
100063a2  je 0x100063ba
100063a4  mov edx, dword ptr [esp + 0x14]
100063a8  add edi, 4
100063ab  inc edx
100063ac  cmp edi, 0x1001b77c
100063b2  mov dword ptr [esp + 0x14], edx
100063b6  jl 0x10006370
100063b8  jmp 0x100063e2
100063ba  mov esi, dword ptr [esp + 0x44]
100063be  mov eax, dword ptr [esi + 8]
100063c1  test eax, eax
100063c3  jne 0x100063d2
100063c5  mov cl, byte ptr [esp + 0x14]
100063c9  add cl, 2
100063cc  shl cl, 3
100063cf  mov byte ptr [esi + 7], cl
100063d2  mov ecx, dword ptr [esp + 0x14]
100063d6  mov edx, 1
100063db  shl edx, cl
100063dd  or edx, eax
100063df  mov dword ptr [esi + 8], edx
100063e2  cmp dword ptr [esp + 0x14], 0x15
100063e7  je 0x100067c6
100063ed  push 0x1001bc08
100063f2  push ebx
100063f3  call 0x100067d0
100063f8  mov ebx, eax
100063fa  add esp, 8
100063fd  test ebx, ebx
100063ff  je 0x100067c6
10006405  mov esi, 0x1001b928
1000640a  mov eax, 0x1001bc08
1000640f  mov dl, byte ptr [eax]
10006411  mov cl, dl
10006413  cmp dl, byte ptr [esi]
10006415  jne 0x10006433
10006417  test cl, cl
10006419  je 0x1000642f
1000641b  mov dl, byte ptr [eax + 1]
1000641e  mov cl, dl
10006420  cmp dl, byte ptr [esi + 1]
10006423  jne 0x10006433
10006425  add eax, 2
10006428  add esi, 2
1000642b  test cl, cl
1000642d  jne 0x1000640f
1000642f  xor eax, eax
10006431  jmp 0x10006438
10006433  sbb eax, eax
10006435  sbb eax, -1
10006438  test eax, eax
1000643a  jne 0x10006363
10006440  jmp 0x10005d88
10006445  mov esi, 0x1001b920
1000644a  mov eax, 0x1001bc08
1000644f  mov dl, byte ptr [eax]
10006451  mov cl, dl
10006453  cmp dl, byte ptr [esi]
10006455  jne 0x10006473
10006457  test cl, cl
10006459  je 0x1000646f
1000645b  mov dl, byte ptr [eax + 1]
1000645e  mov cl, dl
10006460  cmp dl, byte ptr [esi + 1]
10006463  jne 0x10006473
10006465  add eax, 2
10006468  add esi, 2
1000646b  test cl, cl
1000646d  jne 0x1000644f
1000646f  xor eax, eax
10006471  jmp 0x10006478
10006473  sbb eax, eax
10006475  sbb eax, -1
10006478  test eax, eax
1000647a  jne 0x10006640
10006480  xor ebp, ebp
10006482  push 0x1001bc08
10006487  push ebx
10006488  mov dword ptr [esp + 0x48], ebp
1000648c  mov dword ptr [esp + 0x18], ebp
10006490  call 0x100067d0
10006495  mov edi, eax
10006497  add esp, 8
1000649a  cmp edi, ebp
1000649c  je 0x100067c6
100064a2  mov esi, 0x1001b92c
100064a7  mov ecx, 0x1001bc08
100064ac  mov al, byte ptr [ecx]
100064ae  mov bl, byte ptr [esi]
100064b0  mov dl, al
100064b2  cmp al, bl
100064b4  jne 0x100064d4
100064b6  test dl, dl
100064b8  je 0x100064d0
100064ba  mov al, byte ptr [ecx + 1]
100064bd  mov bl, byte ptr [esi + 1]
100064c0  mov dl, al
100064c2  cmp al, bl
100064c4  jne 0x100064d4
100064c6  add ecx, 2
100064c9  add esi, 2
100064cc  test dl, dl
100064ce  jne 0x100064ac
100064d0  xor ecx, ecx
100064d2  jmp 0x100064d9
100064d4  sbb ecx, ecx
100064d6  sbb ecx, -1
100064d9  test ecx, ecx
100064db  jne 0x100067c6
100064e1  push 0x1001bc08
100064e6  push edi
100064e7  call 0x100067d0
100064ec  mov ebx, eax
100064ee  add esp, 8
100064f1  test ebx, ebx
100064f3  je 0x100067c6
100064f9  mov esi, 0x1001b928
100064fe  mov eax, 0x1001bc08
10006503  mov dl, byte ptr [eax]
10006505  mov cl, dl
10006507  cmp dl, byte ptr [esi]
10006509  jne 0x10006527
1000650b  test cl, cl
1000650d  je 0x10006523
1000650f  mov dl, byte ptr [eax + 1]
10006512  mov cl, dl
10006514  cmp dl, byte ptr [esi + 1]
10006517  jne 0x10006527
10006519  add eax, 2
1000651c  add esi, 2
1000651f  test cl, cl
10006521  jne 0x10006503
10006523  xor eax, eax
10006525  jmp 0x1000652c
10006527  sbb eax, eax
10006529  sbb eax, -1
1000652c  test eax, eax
1000652e  je 0x10006613
10006534  mov eax, dword ptr [esp + 0x40]
10006538  test eax, eax
1000653a  jne 0x10006555
1000653c  mov eax, dword ptr [esp + 0x48]
10006540  lea ecx, [esp + 0x40]
10006544  push eax
10006545  push ecx
10006546  push 0x1001bc08
1000654b  call 0x10006830
10006550  add esp, 0xc
10006553  jmp 0x100065b9
10006555  mov dword ptr [esp + 0x14], 0
1000655d  mov edi, 0x1001b728
10006562  mov esi, dword ptr [edi]
10006564  mov eax, 0x1001bc08
10006569  mov dl, byte ptr [eax]
1000656b  mov cl, dl
1000656d  cmp dl, byte ptr [esi]
1000656f  jne 0x1000658d
10006571  test cl, cl
10006573  je 0x10006589
10006575  mov dl, byte ptr [eax + 1]
10006578  mov cl, dl
1000657a  cmp dl, byte ptr [esi + 1]
1000657d  jne 0x1000658d
1000657f  add eax, 2
10006582  add esi, 2
10006585  test cl, cl
10006587  jne 0x10006569
10006589  xor eax, eax
1000658b  jmp 0x10006592
1000658d  sbb eax, eax
1000658f  sbb eax, -1
10006592  test eax, eax
10006594  je 0x100065ac
10006596  mov edx, dword ptr [esp + 0x14]
1000659a  add edi, 4
1000659d  inc edx
1000659e  cmp edi, 0x1001b77c
100065a4  mov dword ptr [esp + 0x14], edx
100065a8  jl 0x10006562
100065aa  jmp 0x100065b9
100065ac  mov ecx, dword ptr [esp + 0x14]
100065b0  mov eax, 1
100065b5  shl eax, cl
100065b7  or ebp, eax
100065b9  cmp dword ptr [esp + 0x14], 0x15
100065be  je 0x100067c6
100065c4  push 0x1001bc08
100065c9  push ebx
100065ca  call 0x100067d0
100065cf  mov ebx, eax
100065d1  add esp, 8
100065d4  test ebx, ebx
100065d6  je 0x10006613
100065d8  mov esi, 0x1001b928
100065dd  mov eax, 0x1001bc08
100065e2  mov dl, byte ptr [eax]
100065e4  mov cl, dl
100065e6  cmp dl, byte ptr [esi]
100065e8  jne 0x10006606
100065ea  test cl, cl
100065ec  je 0x10006602
100065ee  mov dl, byte ptr [eax + 1]
100065f1  mov cl, dl
100065f3  cmp dl, byte ptr [esi + 1]
100065f6  jne 0x10006606
100065f8  add eax, 2
100065fb  add esi, 2
100065fe  test cl, cl
10006600  jne 0x100065e2
10006602  xor eax, eax
10006604  jmp 0x1000660b
10006606  sbb eax, eax
10006608  sbb eax, -1
1000660b  test eax, eax
1000660d  jne 0x10006534
10006613  test ebp, ebp
10006615  je 0x100067bf
1000661b  mov eax, dword ptr [esp + 0x40]
1000661f  mov ecx, dword ptr [esp + 0x48]
10006623  mov edx, dword ptr [esp + 0x44]
10006627  push ebp
10006628  push eax
10006629  push ecx
1000662a  push edx
1000662b  call 0x100068b0
10006630  add esp, 0x10
10006633  test eax, eax
10006635  jne 0x100067c6
1000663b  jmp 0x10005d88
10006640  mov esi, 0x1001b918
10006645  mov eax, 0x1001bc08
1000664a  mov dl, byte ptr [eax]
1000664c  mov cl, dl
1000664e  cmp dl, byte ptr [esi]
10006650  jne 0x1000666e
10006652  test cl, cl
10006654  je 0x1000666a
10006656  mov dl, byte ptr [eax + 1]
10006659  mov cl, dl
1000665b  cmp dl, byte ptr [esi + 1]
1000665e  jne 0x1000666e
10006660  add eax, 2
10006663  add esi, 2
10006666  test cl, cl
10006668  jne 0x1000664a
1000666a  xor eax, eax
1000666c  jmp 0x10006673
1000666e  sbb eax, eax
10006670  sbb eax, -1
10006673  xor ebp, ebp
10006675  cmp eax, ebp
10006677  jne 0x100067c6
1000667d  mov eax, dword ptr [esp + 0x44]
10006681  push 0x1001bc08
10006686  push ebx
10006687  mov dword ptr [esp + 0x18], ebp
1000668b  mov dword ptr [eax + 0x90], ebp
10006691  call 0x100067d0
10006696  mov edi, eax
10006698  add esp, 8
1000669b  cmp edi, ebp
1000669d  je 0x100067c6
100066a3  mov esi, 0x1001b92c
100066a8  mov ecx, 0x1001bc08
100066ad  mov al, byte ptr [ecx]
100066af  mov bl, byte ptr [esi]
100066b1  mov dl, al
100066b3  cmp al, bl
100066b5  jne 0x100066d5
100066b7  test dl, dl
100066b9  je 0x100066d1
100066bb  mov al, byte ptr [ecx + 1]
100066be  mov bl, byte ptr [esi + 1]
100066c1  mov dl, al
100066c3  cmp al, bl
100066c5  jne 0x100066d5
100066c7  add ecx, 2
100066ca  add esi, 2
100066cd  test dl, dl
100066cf  jne 0x100066ad
100066d1  xor ecx, ecx
100066d3  jmp 0x100066da
100066d5  sbb ecx, ecx
100066d7  sbb ecx, -1
100066da  cmp ecx, ebp
100066dc  jne 0x100067c6
100066e2  push 0x1001bc08
100066e7  push edi
100066e8  call 0x100067d0
100066ed  mov ebx, eax
100066ef  add esp, 8
100066f2  cmp ebx, ebp
100066f4  je 0x100067c6
100066fa  mov esi, 0x1001b928
100066ff  mov eax, 0x1001bc08
10006704  mov dl, byte ptr [eax]
10006706  mov cl, dl
10006708  cmp dl, byte ptr [esi]
1000670a  jne 0x10006728
1000670c  test cl, cl
1000670e  je 0x10006724
10006710  mov dl, byte ptr [eax + 1]
10006713  mov cl, dl
10006715  cmp dl, byte ptr [esi + 1]
10006718  jne 0x10006728
1000671a  add eax, 2
1000671d  add esi, 2
10006720  test cl, cl
10006722  jne 0x10006704
10006724  xor eax, eax
10006726  jmp 0x1000672d
10006728  sbb eax, eax
1000672a  sbb eax, -1
1000672d  test eax, eax
1000672f  je 0x10005d88
10006735  push 0x1001bc08
1000673a  call dword ptr [0x1001a078]
10006740  add esp, 4
10006743  mov dword ptr [esp + 0x14], eax
10006747  test eax, eax
10006749  jl 0x100067c6
1000674b  cmp eax, 0x13
1000674e  jg 0x100067c6
10006750  mov edx, 1
10006755  mov ecx, eax
10006757  mov eax, dword ptr [esp + 0x44]
1000675b  push 0x1001bc08
10006760  shl edx, cl
10006762  mov edi, dword ptr [eax + 0x90]
10006768  push ebx
10006769  or edi, edx
1000676b  mov dword ptr [eax + 0x90], edi
10006771  call 0x100067d0
10006776  mov ebx, eax
10006778  add esp, 8
1000677b  test ebx, ebx
1000677d  je 0x100067c6
1000677f  mov esi, 0x1001b928
10006784  mov eax, 0x1001bc08
10006789  mov dl, byte ptr [eax]
1000678b  mov cl, dl
1000678d  cmp dl, byte ptr [esi]
1000678f  jne 0x100067ad
10006791  test cl, cl
10006793  je 0x100067a9
10006795  mov dl, byte ptr [eax + 1]
10006798  mov cl, dl
1000679a  cmp dl, byte ptr [esi + 1]
1000679d  jne 0x100067ad
1000679f  add eax, 2
100067a2  add esi, 2
100067a5  test cl, cl
100067a7  jne 0x10006789
100067a9  xor eax, eax
100067ab  jmp 0x100067b2
100067ad  sbb eax, eax
100067af  sbb eax, -1
100067b2  test eax, eax
100067b4  jne 0x10006735
100067ba  jmp 0x10005d88
100067bf  mov byte ptr [0x1001bc08], 0
100067c6  pop edi
100067c7  pop esi
100067c8  pop ebp
100067c9  pop ebx
100067ca  add esp, 0x2c
100067cd  ret 
