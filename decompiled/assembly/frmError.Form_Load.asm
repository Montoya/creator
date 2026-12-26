005718c0  push ebp 
005718c1  mov ebp, esp 
005718c3  sub esp, 0xc 
005718c6  push 0x402376 
005718cb  mov eax, dword ptr fs:[0] 
005718d1  push eax 
005718d2  mov dword ptr fs:[0], esp 
005718d9  sub esp, 0xa0 
005718df  push ebx 
005718e0  push esi 
005718e1  mov esi, dword ptr [ebp + 8] 
005718e4  push edi 
005718e5  mov eax, esi 
005718e7  and esi, 0xfffffffe 
005718ea  mov ecx, dword ptr [esi] 
005718ec  mov dword ptr [ebp - 0xc], esp 
005718ef  and eax, 1 
005718f2  mov dword ptr [ebp - 8], 0x4014b8 
005718f9  push esi 
005718fa  mov dword ptr [ebp - 4], eax 
005718fd  mov dword ptr [ebp + 8], esi 
00571900  call dword ptr [ecx + 4] 
00571903  mov eax, dword ptr [0x5e136c] 
00571908  xor ebx, ebx 
0057190a  cmp eax, ebx 
0057190c  mov dword ptr [ebp - 0x30], ebx 
0057190f  mov dword ptr [ebp - 0x34], ebx 
00571912  mov dword ptr [ebp - 0x38], ebx 
00571915  mov dword ptr [ebp - 0x3c], ebx 
00571918  mov dword ptr [ebp - 0x40], ebx 
0057191b  mov dword ptr [ebp - 0x44], ebx 
0057191e  mov dword ptr [ebp - 0x54], ebx 
00571921  mov dword ptr [ebp - 0x68], ebx 
00571924  mov dword ptr [ebp - 0x6c], ebx 
00571927  mov dword ptr [ebp - 0x90], ebx 
0057192d  jne 0x57193f 
0057192f  push 0x5e136c 
00571934  push 0x40c8e8 
00571939  call dword ptr [0x5ea460] __vbaNew2
0057193f  mov edi, dword ptr [0x5e136c] 
00571945  mov edx, dword ptr [edi] 
00571947  lea eax, [ebp - 0x34] 
0057194a  push eax 
0057194b  push edi 
0057194c  call dword ptr [edx + 0x18] 
0057194f  cmp eax, ebx 
00571951  jge 0x571966 
00571953  push 0x18 
00571955  push 0x40c8d8 
0057195a  push edi 
0057195b  mov edi, dword ptr [0x5ea324] 
00571961  push eax 
00571962  call edi 
00571964  jmp 0x57196c 
00571966  mov edi, dword ptr [0x5ea324] 
0057196c  mov eax, dword ptr [ebp - 0x34] 
0057196f  mov ecx, dword ptr [eax] 
00571971  lea edx, [ebp - 0x68] 
00571974  push edx 
00571975  push eax 
00571976  mov dword ptr [ebp - 0x78], eax 
00571979  call dword ptr [ecx + 0x80] 
0057197f  cmp eax, ebx 
00571981  jge 0x571994 
00571983  mov ecx, dword ptr [ebp - 0x78] 
00571986  push 0x80 
0057198b  push 0x40d900 
00571990  push ecx 
00571991  push eax 
00571992  call edi 
00571994  cmp dword ptr [ebp - 0x68], 0x41700000 
0057199b  je 0x5719a4 
0057199d  mov ebx, 1 
005719a2  jmp 0x5719a6 
005719a4  xor ebx, ebx 
005719a6  lea ecx, [ebp - 0x34] 
005719a9  call dword ptr [0x5ea514] __vbaFreeObj
005719af  neg ebx 
005719b1  test bx, bx 
005719b4  je 0x571b2f 
005719ba  mov eax, dword ptr [0x5e136c] 
005719bf  test eax, eax 
005719c1  jne 0x5719d3 
005719c3  push 0x5e136c 
005719c8  push 0x40c8e8 
005719cd  call dword ptr [0x5ea460] __vbaNew2
005719d3  mov ebx, dword ptr [0x5e136c] 
005719d9  mov edx, dword ptr [ebx] 
005719db  lea eax, [ebp - 0x3c] 
005719de  push eax 
005719df  push ebx 
005719e0  call dword ptr [edx + 0x18] 
005719e3  test eax, eax 
005719e5  jge 0x5719f2 
005719e7  push 0x18 
005719e9  push 0x40c8d8 
005719ee  push ebx 
005719ef  push eax 
005719f0  call edi 
005719f2  mov eax, dword ptr [ebp - 0x3c] 
005719f5  mov ecx, dword ptr [eax] 
005719f7  lea edx, [ebp - 0x68] 
005719fa  push edx 
005719fb  push eax 
005719fc  mov ebx, eax 
005719fe  call dword ptr [ecx + 0x80] 
00571a04  test eax, eax 
00571a06  jge 0x571a16 
00571a08  push 0x80 
00571a0d  push 0x40d900 
00571a12  push ebx 
00571a13  push eax 
00571a14  call edi 
00571a16  mov eax, dword ptr [esi] 
00571a18  push esi 
00571a19  call dword ptr [eax + 0x2fc] 
00571a1f  push eax 
00571a20  lea ecx, [ebp - 0x34] 
00571a23  push ecx 
00571a24  call dword ptr [0x5ea358] __vbaObjSet
00571a2a  mov ebx, eax 
00571a2c  mov edx, dword ptr [ebx] 
00571a2e  lea eax, [ebp - 0x38] 
00571a31  push eax 
00571a32  push ebx 
00571a33  call dword ptr [edx + 0x170] 
00571a39  test eax, eax 
00571a3b  jge 0x571a4b 
00571a3d  push 0x170 
00571a42  push 0x40dec4 
00571a47  push ebx 
00571a48  push eax 
00571a49  call edi 
00571a4b  mov ecx, dword ptr [ebp - 0x38] 
00571a4e  push 0 
00571a50  push 2 
00571a52  push ecx 
00571a53  lea edx, [ebp - 0x54] 
00571a56  push edx 
00571a57  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00571a5d  add esp, 0x10 
00571a60  push eax 
00571a61  call dword ptr [0x5ea3a8] __vbaCyVar
00571a67  push edx 
00571a68  push eax 
00571a69  call dword ptr [0x5ea3e8] __vbaR8Cy
00571a6f  fmul dword ptr [ebp - 0x68] 
00571a72  cmp dword ptr [0x5e0000], 0 
00571a79  jne 0x571a83 
00571a7b  fdiv qword ptr [0x4014a8] 
00571a81  jmp 0x571a94 
00571a83  push dword ptr [0x4014ac] 
00571a89  push dword ptr [0x4014a8] 
00571a8f  call 0x402394 
00571a94  fnstsw ax 
00571a96  test al, 0xd 
00571a98  jne 0x57211e 
00571a9e  call dword ptr [0x5ea4c0] __vbaFpI2
00571aa4  mov word ptr [ebp - 0x5c], ax 
00571aa8  mov eax, dword ptr [esi] 
00571aaa  push esi 
00571aab  call dword ptr [eax + 0x2fc] 
00571ab1  push eax 
00571ab2  lea ecx, [ebp - 0x40] 
00571ab5  push ecx 
00571ab6  call dword ptr [0x5ea358] __vbaObjSet
00571abc  mov ebx, eax 
00571abe  mov edx, dword ptr [ebx] 
00571ac0  lea eax, [ebp - 0x44] 
00571ac3  push eax 
00571ac4  push ebx 
00571ac5  call dword ptr [edx + 0x170] 
00571acb  test eax, eax 
00571acd  jge 0x571add 
00571acf  push 0x170 
00571ad4  push 0x40dec4 
00571ad9  push ebx 
00571ada  push eax 
00571adb  call edi 
00571add  mov edx, dword ptr [ebp - 0x60] 
00571ae0  sub esp, 0x10 
00571ae3  mov ecx, esp 
00571ae5  mov eax, 2 
00571aea  mov dword ptr [ecx], eax 
00571aec  mov eax, dword ptr [ebp - 0x5c] 
00571aef  mov dword ptr [ecx + 4], edx 
00571af2  mov edx, dword ptr [ebp - 0x58] 
00571af5  mov dword ptr [ecx + 8], eax 
00571af8  mov eax, dword ptr [ebp - 0x44] 
00571afb  push 2 
00571afd  push eax 
00571afe  mov dword ptr [ecx + 0xc], edx 
00571b01  call dword ptr [0x5ea4fc] __vbaLateIdSt
00571b07  lea ecx, [ebp - 0x44] 
00571b0a  push ecx 
00571b0b  lea edx, [ebp - 0x40] 
00571b0e  push edx 
00571b0f  lea eax, [ebp - 0x3c] 
00571b12  push eax 
00571b13  lea ecx, [ebp - 0x38] 
00571b16  push ecx 
00571b17  lea edx, [ebp - 0x34] 
00571b1a  push edx 
00571b1b  push 5 
00571b1d  call dword ptr [0x5ea300] __vbaFreeObjList
00571b23  add esp, 0x18 
00571b26  lea ecx, [ebp - 0x54] 
00571b29  call dword ptr [0x5ea2d8] __vbaFreeVar
00571b2f  push esi 
00571b30  lea eax, [ebp - 0x90] 
00571b36  push eax 
00571b37  call dword ptr [0x5ea364] __vbaObjSetAddref
00571b3d  mov eax, dword ptr [0x5e136c] 
00571b42  test eax, eax 
00571b44  jne 0x571b56 
00571b46  push 0x5e136c 
00571b4b  push 0x40c8e8 
00571b50  call dword ptr [0x5ea460] __vbaNew2
00571b56  mov eax, dword ptr [0x5e136c] 
00571b5b  mov ebx, dword ptr [eax] 
00571b5d  lea ecx, [ebp - 0x34] 
00571b60  push ecx 
00571b61  lea edx, [ebp - 0x30] 
00571b64  push edx 
00571b65  mov dword ptr [ebp - 0x70], eax 
00571b68  call dword ptr [0x5ea450] __vbaI2Var
00571b6e  mov edx, dword ptr [ebp - 0x60] 
00571b71  mov dword ptr [ebp - 0xa4], ebx 
00571b77  mov ebx, dword ptr [ebp - 0x70] 
00571b7a  push eax 
00571b7b  sub esp, 0x10 
00571b7e  mov ecx, esp 
00571b80  mov eax, 8 
00571b85  mov dword ptr [ecx], eax 
00571b87  mov dword ptr [ecx + 4], edx 
00571b8a  mov eax, 0x40f058 
00571b8f  mov dword ptr [ecx + 8], eax 
00571b92  mov eax, dword ptr [ebp - 0x58] 
00571b95  mov dword ptr [ecx + 0xc], eax 
00571b98  mov ecx, dword ptr [ebp - 0xa4] 
00571b9e  push ebx 
00571b9f  call dword ptr [ecx + 0x34] 
00571ba2  test eax, eax 
00571ba4  jge 0x571bb1 
00571ba6  push 0x34 
00571ba8  push 0x40c8d8 
00571bad  push ebx 
00571bae  push eax 
00571baf  call edi 
00571bb1  mov eax, dword ptr [ebp - 0x34] 
00571bb4  mov edx, dword ptr [ebp - 0x90] 
00571bba  push eax 
00571bbb  lea eax, [ebp - 0x38] 
00571bbe  mov dword ptr [ebp - 0x34], 0 
00571bc5  mov ebx, dword ptr [edx] 
00571bc7  push eax 
00571bc8  call dword ptr [0x5ea358] __vbaObjSet
00571bce  mov ecx, dword ptr [ebp - 0x90] 
00571bd4  push eax 
00571bd5  push ecx 
00571bd6  call dword ptr [ebx + 0x154] 
00571bdc  test eax, eax 
00571bde  jge 0x571bf4 
00571be0  mov edx, dword ptr [ebp - 0x90] 
00571be6  push 0x154 
00571beb  push 0x40eaf0 
00571bf0  push edx 
00571bf1  push eax 
00571bf2  call edi 
00571bf4  lea ecx, [ebp - 0x38] 
00571bf7  call dword ptr [0x5ea514] __vbaFreeObj
00571bfd  mov eax, dword ptr [esi] 
00571bff  lea ecx, [ebp - 0x6c] 
00571c02  push ecx 
00571c03  push esi 
00571c04  call dword ptr [eax + 0x80] 
00571c0a  test eax, eax 
00571c0c  jge 0x571c1c 
00571c0e  push 0x80 
00571c13  push 0x40eaf0 
00571c18  push esi 
00571c19  push eax 
00571c1a  call edi 
00571c1c  mov eax, dword ptr [0x5e136c] 
00571c21  test eax, eax 
00571c23  jne 0x571c35 
00571c25  push 0x5e136c 
00571c2a  push 0x40c8e8 
00571c2f  call dword ptr [0x5ea460] __vbaNew2
00571c35  mov ebx, dword ptr [0x5e136c] 
00571c3b  mov edx, dword ptr [ebx] 
00571c3d  lea eax, [ebp - 0x34] 
00571c40  push eax 
00571c41  push ebx 
00571c42  call dword ptr [edx + 0x18] 
00571c45  test eax, eax 
00571c47  jge 0x571c54 
00571c49  push 0x18 
00571c4b  push 0x40c8d8 
00571c50  push ebx 
00571c51  push eax 
00571c52  call edi 
00571c54  mov eax, dword ptr [ebp - 0x34] 
00571c57  mov ecx, dword ptr [eax] 
00571c59  lea edx, [ebp - 0x68] 
00571c5c  push edx 
00571c5d  push eax 
00571c5e  mov ebx, eax 
00571c60  call dword ptr [ecx + 0x98] 
00571c66  test eax, eax 
00571c68  jge 0x571c78 
00571c6a  push 0x98 
00571c6f  push 0x40d900 
00571c74  push ebx 
00571c75  push eax 
00571c76  call edi 
00571c78  fld dword ptr [ebp - 0x68] 
00571c7b  mov eax, dword ptr [ebp - 0x90] 
00571c81  fsub dword ptr [ebp - 0x6c] 
00571c84  mov ebx, dword ptr [eax] 
00571c86  cmp dword ptr [0x5e0000], 0 
00571c8d  jne 0x571c97 
00571c8f  fdiv dword ptr [0x4014b0] 
00571c95  jmp 0x571ca2 
00571c97  push dword ptr [0x4014b0] 
00571c9d  call 0x402388 
00571ca2  fnstsw ax 
00571ca4  test al, 0xd 
00571ca6  jne 0x57211e 
00571cac  call dword ptr [0x5ea4c0] __vbaFpI2
00571cb2  movsx ecx, ax 
00571cb5  mov eax, dword ptr [ebp - 0x90] 
00571cbb  mov dword ptr [ebp - 0xa8], ecx 
00571cc1  fild dword ptr [ebp - 0xa8] 
00571cc7  fstp dword ptr [ebp - 0xac] 
00571ccd  mov edx, dword ptr [ebp - 0xac] 
00571cd3  push edx 
00571cd4  push eax 
00571cd5  call dword ptr [ebx + 0x74] 
00571cd8  test eax, eax 
00571cda  jge 0x571ced 
00571cdc  mov ecx, dword ptr [ebp - 0x90] 
00571ce2  push 0x74 
00571ce4  push 0x40eaf0 
00571ce9  push ecx 
00571cea  push eax 
00571ceb  call edi 
00571ced  lea ecx, [ebp - 0x34] 
00571cf0  call dword ptr [0x5ea514] __vbaFreeObj
00571cf6  mov edx, dword ptr [esi] 
00571cf8  lea eax, [ebp - 0x6c] 
00571cfb  push eax 
00571cfc  push esi 
00571cfd  call dword ptr [edx + 0x80] 
00571d03  test eax, eax 
00571d05  jge 0x571d15 
00571d07  push 0x80 
00571d0c  push 0x40eaf0 
00571d11  push esi 
00571d12  push eax 
00571d13  call edi 
00571d15  mov eax, dword ptr [0x5e136c] 
00571d1a  test eax, eax 
00571d1c  jne 0x571d2e 
00571d1e  push 0x5e136c 
00571d23  push 0x40c8e8 
00571d28  call dword ptr [0x5ea460] __vbaNew2
00571d2e  mov ebx, dword ptr [0x5e136c] 
00571d34  mov ecx, dword ptr [ebx] 
00571d36  lea edx, [ebp - 0x34] 
00571d39  push edx 
00571d3a  push ebx 
00571d3b  call dword ptr [ecx + 0x18] 
00571d3e  test eax, eax 
00571d40  jge 0x571d4d 
00571d42  push 0x18 
00571d44  push 0x40c8d8 
00571d49  push ebx 
00571d4a  push eax 
00571d4b  call edi 
00571d4d  mov eax, dword ptr [ebp - 0x34] 
00571d50  mov ecx, dword ptr [eax] 
00571d52  lea edx, [ebp - 0x68] 
00571d55  push edx 
00571d56  push eax 
00571d57  mov ebx, eax 
00571d59  call dword ptr [ecx + 0x98] 
00571d5f  test eax, eax 
00571d61  jge 0x571d71 
00571d63  push 0x98 
00571d68  push 0x40d900 
00571d6d  push ebx 
00571d6e  push eax 
00571d6f  call edi 
00571d71  fld dword ptr [ebp - 0x68] 
00571d74  mov eax, dword ptr [ebp - 0x90] 
00571d7a  fsub dword ptr [ebp - 0x6c] 
00571d7d  mov ebx, dword ptr [eax] 
00571d7f  cmp dword ptr [0x5e0000], 0 
00571d86  jne 0x571d90 
00571d88  fdiv dword ptr [0x4014b0] 
00571d8e  jmp 0x571d9b 
00571d90  push dword ptr [0x4014b0] 
00571d96  call 0x402388 
00571d9b  fnstsw ax 
00571d9d  test al, 0xd 
00571d9f  jne 0x57211e 
00571da5  call dword ptr [0x5ea4c0] __vbaFpI2
00571dab  movsx ecx, ax 
00571dae  mov eax, dword ptr [ebp - 0x90] 
00571db4  mov dword ptr [ebp - 0xb0], ecx 
00571dba  fild dword ptr [ebp - 0xb0] 
00571dc0  fstp dword ptr [ebp - 0xb4] 
00571dc6  mov edx, dword ptr [ebp - 0xb4] 
00571dcc  push edx 
00571dcd  push eax 
00571dce  call dword ptr [ebx + 0x7c] 
00571dd1  test eax, eax 
00571dd3  jge 0x571de6 
00571dd5  mov ecx, dword ptr [ebp - 0x90] 
00571ddb  push 0x7c 
00571ddd  push 0x40eaf0 
00571de2  push ecx 
00571de3  push eax 
00571de4  call edi 
00571de6  lea ecx, [ebp - 0x34] 
00571de9  call dword ptr [0x5ea514] __vbaFreeObj
00571def  push 0 
00571df1  lea edx, [ebp - 0x90] 
00571df7  push edx 
00571df8  call dword ptr [0x5ea364] __vbaObjSetAddref
00571dfe  mov eax, dword ptr [esi] 
00571e00  push esi 
00571e01  call dword ptr [eax + 0x300] 
00571e07  push eax 
00571e08  lea ecx, [ebp - 0x34] 
00571e0b  push ecx 
00571e0c  call dword ptr [0x5ea358] __vbaObjSet
00571e12  mov ebx, eax 
00571e14  mov edx, dword ptr [ebx] 
00571e16  lea eax, [ebp - 0x38] 
00571e19  push eax 
00571e1a  push 0 
00571e1c  push ebx 
00571e1d  call dword ptr [edx + 0x40] 
00571e20  test eax, eax 
00571e22  jge 0x571e2f 
00571e24  push 0x40 
00571e26  push 0x40dadc 
00571e2b  push ebx 
00571e2c  push eax 
00571e2d  call edi 
00571e2f  mov eax, dword ptr [ebp - 0x38] 
00571e32  mov ecx, dword ptr [eax] 
00571e34  push 0x43070000 
00571e39  push eax 
00571e3a  mov ebx, eax 
00571e3c  call dword ptr [ecx + 0x64] 
00571e3f  test eax, eax 
00571e41  jge 0x571e4e 
00571e43  push 0x64 
00571e45  push 0x40c980 
00571e4a  push ebx 
00571e4b  push eax 
00571e4c  call edi 
00571e4e  lea edx, [ebp - 0x38] 
00571e51  push edx 
00571e52  lea eax, [ebp - 0x34] 
00571e55  push eax 
00571e56  push 2 
00571e58  call dword ptr [0x5ea300] __vbaFreeObjList
00571e5e  mov ecx, dword ptr [esi] 
00571e60  add esp, 0xc 
00571e63  push esi 
00571e64  call dword ptr [ecx + 0x300] 
00571e6a  push eax 
00571e6b  lea edx, [ebp - 0x34] 
00571e6e  push edx 
00571e6f  call dword ptr [0x5ea358] __vbaObjSet
00571e75  lea ecx, [ebp - 0x38] 
00571e78  push ecx 
00571e79  mov ebx, eax 
00571e7b  mov eax, dword ptr [ebx] 
00571e7d  push 0 
00571e7f  push ebx 
00571e80  call dword ptr [eax + 0x40] 
00571e83  test eax, eax 
00571e85  jge 0x571e92 
00571e87  push 0x40 
00571e89  push 0x40dadc 
00571e8e  push ebx 
00571e8f  push eax 
00571e90  call edi 
00571e92  mov eax, dword ptr [ebp - 0x38] 
00571e95  mov edx, dword ptr [eax] 
00571e97  push 0x42e40000 
00571e9c  push eax 
00571e9d  mov ebx, eax 
00571e9f  call dword ptr [edx + 0x6c] 
00571ea2  test eax, eax 
00571ea4  jge 0x571eb1 
00571ea6  push 0x6c 
00571ea8  push 0x40c980 
00571ead  push ebx 
00571eae  push eax 
00571eaf  call edi 
00571eb1  lea eax, [ebp - 0x38] 
00571eb4  push eax 
00571eb5  lea ecx, [ebp - 0x34] 
00571eb8  push ecx 
00571eb9  push 2 
00571ebb  call dword ptr [0x5ea300] __vbaFreeObjList
00571ec1  mov edx, dword ptr [esi] 
00571ec3  add esp, 0xc 
00571ec6  push esi 
00571ec7  call dword ptr [edx + 0x300] 
00571ecd  push eax 
00571ece  lea eax, [ebp - 0x34] 
00571ed1  push eax 
00571ed2  call dword ptr [0x5ea358] __vbaObjSet
00571ed8  lea edx, [ebp - 0x38] 
00571edb  push edx 
00571edc  mov ebx, eax 
00571ede  mov ecx, dword ptr [ebx] 
00571ee0  push 1 
00571ee2  push ebx 
00571ee3  call dword ptr [ecx + 0x40] 
00571ee6  test eax, eax 
00571ee8  jge 0x571ef5 
00571eea  push 0x40 
00571eec  push 0x40dadc 
00571ef1  push ebx 
00571ef2  push eax 
00571ef3  call edi 
00571ef5  mov eax, dword ptr [ebp - 0x38] 
00571ef8  mov ecx, dword ptr [eax] 
00571efa  push 0x42640000 
00571eff  push eax 
00571f00  mov ebx, eax 
00571f02  call dword ptr [ecx + 0x64] 
00571f05  test eax, eax 
00571f07  jge 0x571f14 
00571f09  push 0x64 
00571f0b  push 0x40c980 
00571f10  push ebx 
00571f11  push eax 
00571f12  call edi 
00571f14  lea edx, [ebp - 0x38] 
00571f17  push edx 
00571f18  lea eax, [ebp - 0x34] 
00571f1b  push eax 
00571f1c  push 2 
00571f1e  call dword ptr [0x5ea300] __vbaFreeObjList
00571f24  mov ecx, dword ptr [esi] 
00571f26  add esp, 0xc 
00571f29  push esi 
00571f2a  call dword ptr [ecx + 0x300] 
00571f30  push eax 
00571f31  lea edx, [ebp - 0x34] 
00571f34  push edx 
00571f35  call dword ptr [0x5ea358] __vbaObjSet
00571f3b  lea ecx, [ebp - 0x38] 
00571f3e  push ecx 
00571f3f  mov ebx, eax 
00571f41  mov eax, dword ptr [ebx] 
00571f43  push 1 
00571f45  push ebx 
00571f46  call dword ptr [eax + 0x40] 
00571f49  test eax, eax 
00571f4b  jge 0x571f58 
00571f4d  push 0x40 
00571f4f  push 0x40dadc 
00571f54  push ebx 
00571f55  push eax 
00571f56  call edi 
00571f58  mov eax, dword ptr [ebp - 0x38] 
00571f5b  mov edx, dword ptr [eax] 
00571f5d  push 0x42e40000 
00571f62  push eax 
00571f63  mov ebx, eax 
00571f65  call dword ptr [edx + 0x6c] 
00571f68  test eax, eax 
00571f6a  jge 0x571f77 
00571f6c  push 0x6c 
00571f6e  push 0x40c980 
00571f73  push ebx 
00571f74  push eax 
00571f75  call edi 
00571f77  mov ebx, dword ptr [0x5ea300] 
00571f7d  lea eax, [ebp - 0x38] 
00571f80  push eax 
00571f81  lea ecx, [ebp - 0x34] 
00571f84  push ecx 
00571f85  push 2 
00571f87  call ebx 
00571f89  movsx eax, word ptr [0x5e0288] 
00571f90  add esp, 0xc 
00571f93  dec eax 
00571f94  je 0x57204f 
00571f9a  dec eax 
00571f9b  je 0x571ff2 
00571f9d  dec eax 
00571f9e  jne 0x5720b1 
00571fa4  mov edx, dword ptr [esi] 
00571fa6  push esi 
00571fa7  call dword ptr [edx + 0x300] 
00571fad  push eax 
00571fae  lea eax, [ebp - 0x34] 
00571fb1  push eax 
00571fb2  call dword ptr [0x5ea358] __vbaObjSet
00571fb8  lea edx, [ebp - 0x38] 
00571fbb  push edx 
00571fbc  mov esi, eax 
00571fbe  mov ecx, dword ptr [esi] 
00571fc0  push 1 
00571fc2  push esi 
00571fc3  call dword ptr [ecx + 0x40] 
00571fc6  test eax, eax 
00571fc8  jge 0x571fd5 
00571fca  push 0x40 
00571fcc  push 0x40dadc 
00571fd1  push esi 
00571fd2  push eax 
00571fd3  call edi 
00571fd5  mov eax, dword ptr [ebp - 0x38] 
00571fd8  mov ecx, dword ptr [eax] 
00571fda  push 0 
00571fdc  push eax 
00571fdd  mov esi, eax 
00571fdf  call dword ptr [ecx + 0x8c] 
00571fe5  test eax, eax 
00571fe7  jge 0x5720a2 
00571fed  jmp 0x572094 
00571ff2  mov ecx, dword ptr [esi] 
00571ff4  push esi 
00571ff5  call dword ptr [ecx + 0x300] 
00571ffb  push eax 
00571ffc  lea edx, [ebp - 0x34] 
00571fff  push edx 
00572000  call dword ptr [0x5ea358] __vbaObjSet
00572006  lea ecx, [ebp - 0x38] 
00572009  push ecx 
0057200a  mov esi, eax 
0057200c  mov eax, dword ptr [esi] 
0057200e  push 1 
00572010  push esi 
00572011  call dword ptr [eax + 0x40] 
00572014  test eax, eax 
00572016  jge 0x572023 
00572018  push 0x40 
0057201a  push 0x40dadc 
0057201f  push esi 
00572020  push eax 
00572021  call edi 
00572023  mov eax, dword ptr [ebp - 0x38] 
00572026  mov edx, dword ptr [eax] 
00572028  push 0 
0057202a  push eax 
0057202b  mov esi, eax 
0057202d  call dword ptr [edx + 0x8c] 
00572033  test eax, eax 
00572035  jge 0x572045 
00572037  push 0x8c 
0057203c  push 0x40c980 
00572041  push esi 
00572042  push eax 
00572043  call edi 
00572045  lea eax, [ebp - 0x38] 
00572048  push eax 
00572049  lea ecx, [ebp - 0x34] 
0057204c  push ecx 
0057204d  jmp 0x5720aa 
0057204f  mov edx, dword ptr [esi] 
00572051  push esi 
00572052  call dword ptr [edx + 0x300] 
00572058  push eax 
00572059  lea eax, [ebp - 0x34] 
0057205c  push eax 
0057205d  call dword ptr [0x5ea358] __vbaObjSet
00572063  lea edx, [ebp - 0x38] 
00572066  push edx 
00572067  mov esi, eax 
00572069  mov ecx, dword ptr [esi] 
0057206b  push 0 
0057206d  push esi 
0057206e  call dword ptr [ecx + 0x40] 
00572071  test eax, eax 
00572073  jge 0x572080 
00572075  push 0x40 
00572077  push 0x40dadc 
0057207c  push esi 
0057207d  push eax 
0057207e  call edi 
00572080  mov eax, dword ptr [ebp - 0x38] 
00572083  mov ecx, dword ptr [eax] 
00572085  push 0 
00572087  push eax 
00572088  mov esi, eax 
0057208a  call dword ptr [ecx + 0x8c] 
00572090  test eax, eax 
00572092  jge 0x5720a2 
00572094  push 0x8c 
00572099  push 0x40c980 
0057209e  push esi 
0057209f  push eax 
005720a0  call edi 
005720a2  lea edx, [ebp - 0x38] 
005720a5  push edx 
005720a6  lea eax, [ebp - 0x34] 
005720a9  push eax 
005720aa  push 2 
005720ac  call ebx 
005720ae  add esp, 0xc 
005720b1  mov dword ptr [ebp - 4], 0 
005720b8  wait  
005720b9  push 0x5720ff 
005720be  jmp 0x5720e9 
005720c0  lea ecx, [ebp - 0x44] 
005720c3  push ecx 
005720c4  lea edx, [ebp - 0x40] 
005720c7  push edx 
005720c8  lea eax, [ebp - 0x3c] 
005720cb  push eax 
005720cc  lea ecx, [ebp - 0x38] 
005720cf  push ecx 
005720d0  lea edx, [ebp - 0x34] 
005720d3  push edx 
005720d4  push 5 
005720d6  call dword ptr [0x5ea300] __vbaFreeObjList
005720dc  add esp, 0x18 
005720df  lea ecx, [ebp - 0x54] 
005720e2  call dword ptr [0x5ea2d8] __vbaFreeVar
005720e8  ret  
005720e9  lea ecx, [ebp - 0x90] 
005720ef  call dword ptr [0x5ea514] __vbaFreeObj
005720f5  lea ecx, [ebp - 0x30] 
005720f8  jmp dword ptr [0x5ea2d8] __vbaFreeVar
005720fe  ret  
005720ff  mov eax, dword ptr [ebp + 8] 
00572102  mov ecx, dword ptr [eax] 
00572104  push eax 
00572105  call dword ptr [ecx + 8] 
00572108  mov ecx, dword ptr [ebp - 0x14] 
0057210b  mov eax, dword ptr [ebp - 4] 
0057210e  pop edi 
0057210f  pop esi 
00572110  mov dword ptr fs:[0], ecx 
00572117  pop ebx 
00572118  mov esp, ebp 
0057211a  pop ebp 
0057211b  ret 4 
0057211e  jmp 0x40237c 
00572123  nop  
00572124  nop  
00572125  nop  
00572126  nop  
00572127  nop  
00572128  nop  
00572129  nop  
0057212a  nop  
0057212b  nop  
0057212c  nop  
0057212d  nop  
0057212e  nop  
0057212f  nop  
