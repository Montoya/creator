00597760  push ebp 
00597761  mov ebp, esp 
00597763  sub esp, 0xc 
00597766  push 0x402376 
0059776b  mov eax, dword ptr fs:[0] 
00597771  push eax 
00597772  mov dword ptr fs:[0], esp 
00597779  sub esp, 0x50 
0059777c  push ebx 
0059777d  push esi 
0059777e  push edi 
0059777f  mov edi, dword ptr [ebp + 8] 
00597782  mov eax, edi 
00597784  and edi, 0xfffffffe 
00597787  mov ecx, dword ptr [edi] 
00597789  mov dword ptr [ebp - 0xc], esp 
0059778c  and eax, 1 
0059778f  mov dword ptr [ebp - 8], 0x4019c0 
00597796  push edi 
00597797  mov dword ptr [ebp - 4], eax 
0059779a  mov dword ptr [ebp + 8], edi 
0059779d  call dword ptr [ecx + 4] 
005977a0  mov edx, dword ptr [edi] 
005977a2  xor eax, eax 
005977a4  push edi 
005977a5  mov dword ptr [ebp - 0x18], eax 
005977a8  mov dword ptr [ebp - 0x1c], eax 
005977ab  mov dword ptr [ebp - 0x20], eax 
005977ae  mov dword ptr [ebp - 0x30], eax 
005977b1  mov dword ptr [ebp - 0x40], eax 
005977b4  mov dword ptr [ebp - 0x54], eax 
005977b7  call dword ptr [edx + 0x308] 
005977bd  mov ebx, dword ptr [0x5ea358] 
005977c3  push eax 
005977c4  lea eax, [ebp - 0x1c] 
005977c7  push eax 
005977c8  call ebx 
005977ca  lea edx, [ebp - 0x18] 
005977cd  mov esi, eax 
005977cf  mov ecx, dword ptr [esi] 
005977d1  push edx 
005977d2  push esi 
005977d3  call dword ptr [ecx + 0xf8] 
005977d9  test eax, eax 
005977db  jge 0x5977ef 
005977dd  push 0xf8 
005977e2  push 0x4108fc 
005977e7  push esi 
005977e8  push eax 
005977e9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005977ef  mov eax, dword ptr [ebp - 0x18] 
005977f2  push eax 
005977f3  push 0x410ad8 
005977f8  call dword ptr [0x5ea3bc] __vbaStrCmp
005977fe  mov edx, dword ptr [ebp + 0xc] 
00597801  mov esi, eax 
00597803  neg esi 
00597805  sbb esi, esi 
00597807  inc esi 
00597808  xor ecx, ecx 
0059780a  neg esi 
0059780c  cmp word ptr [edx], 3 
00597810  sete cl 
00597813  neg ecx 
00597815  and esi, ecx 
00597817  lea ecx, [ebp - 0x18] 
0059781a  call dword ptr [0x5ea510] __vbaFreeStr
00597820  lea ecx, [ebp - 0x1c] 
00597823  call dword ptr [0x5ea514] __vbaFreeObj
00597829  test si, si 
0059782c  jne 0x597833 
0059782e  call 0x5abb80 
00597833  push 0x5e017c 
00597838  lea eax, [ebp - 0x40] 
0059783b  push eax 
0059783c  mov dword ptr [ebp - 0x38], 1 
00597843  mov dword ptr [ebp - 0x40], 0x8002 
0059784a  call dword ptr [0x5ea3c0] __vbaVarTstEq
00597850  test ax, ax 
00597853  je 0x597ac0 
00597859  mov ecx, dword ptr [edi] 
0059785b  push edi 
0059785c  call dword ptr [ecx + 0x308] 
00597862  push eax 
00597863  lea edx, [ebp - 0x1c] 
00597866  push edx 
00597867  call ebx 
00597869  lea ecx, [ebp - 0x18] 
0059786c  mov esi, eax 
0059786e  mov eax, dword ptr [esi] 
00597870  push ecx 
00597871  push esi 
00597872  call dword ptr [eax + 0xf8] 
00597878  test eax, eax 
0059787a  jge 0x59788e 
0059787c  push 0xf8 
00597881  push 0x4108fc 
00597886  push esi 
00597887  push eax 
00597888  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059788e  mov edx, dword ptr [ebp - 0x18] 
00597891  lea ecx, [ebp - 0x54] 
00597894  mov dword ptr [ebp - 0x18], 0 
0059789b  call dword ptr [0x5ea4e8] __vbaStrMove
005978a1  lea ecx, [ebp - 0x1c] 
005978a4  call dword ptr [0x5ea514] __vbaFreeObj
005978aa  mov edx, dword ptr [ebp - 0x54] 
005978ad  mov esi, dword ptr [0x5ea3bc] 
005978b3  push edx 
005978b4  push 0x410af4 
005978b9  call esi 
005978bb  test eax, eax 
005978bd  jne 0x597960 
005978c3  mov ebx, dword ptr [ebp + 0xc] 
005978c6  cmp word ptr [ebx], ax 
005978c9  jne 0x5978f1 
005978cb  mov esi, dword ptr [0x5ea474] 
005978d1  mov edx, 0x410b10 
005978d6  lea ecx, [ebp - 0x18] 
005978d9  call esi 
005978db  lea eax, [ebp - 0x18] 
005978de  push eax 
005978df  call 0x5b0550 
005978e4  mov edi, dword ptr [0x5ea510] 
005978ea  lea ecx, [ebp - 0x18] 
005978ed  call edi 
005978ef  jmp 0x5978fd 
005978f1  mov esi, dword ptr [0x5ea474] 
005978f7  mov edi, dword ptr [0x5ea510] 
005978fd  cmp word ptr [ebx], 1 
00597901  jne 0x59791b 
00597903  mov edx, 0x410b20 
00597908  lea ecx, [ebp - 0x18] 
0059790b  call esi 
0059790d  lea ecx, [ebp - 0x18] 
00597910  push ecx 
00597911  call 0x5b0550 
00597916  lea ecx, [ebp - 0x18] 
00597919  call edi 
0059791b  cmp word ptr [ebx], 2 
0059791f  jne 0x597939 
00597921  mov edx, 0x410b30 
00597926  lea ecx, [ebp - 0x18] 
00597929  call esi 
0059792b  lea edx, [ebp - 0x18] 
0059792e  push edx 
0059792f  call 0x5b0550 
00597934  lea ecx, [ebp - 0x18] 
00597937  call edi 
00597939  cmp word ptr [ebx], 3 
0059793d  jne 0x597e32 
00597943  mov edx, 0x410b40 
00597948  lea ecx, [ebp - 0x18] 
0059794b  call esi 
0059794d  lea eax, [ebp - 0x18] 
00597950  push eax 
00597951  call 0x5b0550 
00597956  lea ecx, [ebp - 0x18] 
00597959  call edi 
0059795b  jmp 0x597e32 
00597960  mov ecx, dword ptr [ebp - 0x54] 
00597963  push ecx 
00597964  push 0x410b50 
00597969  call esi 
0059796b  test eax, eax 
0059796d  jne 0x597a10 
00597973  mov ebx, dword ptr [ebp + 0xc] 
00597976  cmp word ptr [ebx], ax 
00597979  jne 0x5979a1 
0059797b  mov esi, dword ptr [0x5ea474] 
00597981  mov edx, 0x410b6c 
00597986  lea ecx, [ebp - 0x18] 
00597989  call esi 
0059798b  lea edx, [ebp - 0x18] 
0059798e  push edx 
0059798f  call 0x5b0550 
00597994  mov edi, dword ptr [0x5ea510] 
0059799a  lea ecx, [ebp - 0x18] 
0059799d  call edi 
0059799f  jmp 0x5979ad 
005979a1  mov esi, dword ptr [0x5ea474] 
005979a7  mov edi, dword ptr [0x5ea510] 
005979ad  cmp word ptr [ebx], 1 
005979b1  jne 0x5979cb 
005979b3  mov edx, 0x410b7c 
005979b8  lea ecx, [ebp - 0x18] 
005979bb  call esi 
005979bd  lea eax, [ebp - 0x18] 
005979c0  push eax 
005979c1  call 0x5b0550 
005979c6  lea ecx, [ebp - 0x18] 
005979c9  call edi 
005979cb  cmp word ptr [ebx], 2 
005979cf  jne 0x5979e9 
005979d1  mov edx, 0x410b8c 
005979d6  lea ecx, [ebp - 0x18] 
005979d9  call esi 
005979db  lea ecx, [ebp - 0x18] 
005979de  push ecx 
005979df  call 0x5b0550 
005979e4  lea ecx, [ebp - 0x18] 
005979e7  call edi 
005979e9  cmp word ptr [ebx], 3 
005979ed  jne 0x597e32 
005979f3  mov edx, 0x410b9c 
005979f8  lea ecx, [ebp - 0x18] 
005979fb  call esi 
005979fd  lea edx, [ebp - 0x18] 
00597a00  push edx 
00597a01  call 0x5b0550 
00597a06  lea ecx, [ebp - 0x18] 
00597a09  call edi 
00597a0b  jmp 0x597e32 
00597a10  mov eax, dword ptr [ebp - 0x54] 
00597a13  push eax 
00597a14  push 0x410ad8 
00597a19  call esi 
00597a1b  test eax, eax 
00597a1d  jne 0x597e32 
00597a23  mov ebx, dword ptr [ebp + 0xc] 
00597a26  cmp word ptr [ebx], ax 
00597a29  jne 0x597a51 
00597a2b  mov esi, dword ptr [0x5ea474] 
00597a31  mov edx, 0x410bac 
00597a36  lea ecx, [ebp - 0x18] 
00597a39  call esi 
00597a3b  lea ecx, [ebp - 0x18] 
00597a3e  push ecx 
00597a3f  call 0x5b0550 
00597a44  mov edi, dword ptr [0x5ea510] 
00597a4a  lea ecx, [ebp - 0x18] 
00597a4d  call edi 
00597a4f  jmp 0x597a5d 
00597a51  mov esi, dword ptr [0x5ea474] 
00597a57  mov edi, dword ptr [0x5ea510] 
00597a5d  cmp word ptr [ebx], 1 
00597a61  jne 0x597a7b 
00597a63  mov edx, 0x410bbc 
00597a68  lea ecx, [ebp - 0x18] 
00597a6b  call esi 
00597a6d  lea edx, [ebp - 0x18] 
00597a70  push edx 
00597a71  call 0x5b0550 
00597a76  lea ecx, [ebp - 0x18] 
00597a79  call edi 
00597a7b  cmp word ptr [ebx], 2 
00597a7f  jne 0x597a99 
00597a81  mov edx, 0x410bcc 
00597a86  lea ecx, [ebp - 0x18] 
00597a89  call esi 
00597a8b  lea eax, [ebp - 0x18] 
00597a8e  push eax 
00597a8f  call 0x5b0550 
00597a94  lea ecx, [ebp - 0x18] 
00597a97  call edi 
00597a99  cmp word ptr [ebx], 3 
00597a9d  jne 0x597e32 
00597aa3  mov edx, 0x410bdc 
00597aa8  lea ecx, [ebp - 0x18] 
00597aab  call esi 
00597aad  lea ecx, [ebp - 0x18] 
00597ab0  push ecx 
00597ab1  call 0x5b0550 
00597ab6  lea ecx, [ebp - 0x18] 
00597ab9  call edi 
00597abb  jmp 0x597e32 
00597ac0  mov eax, dword ptr [0x5e0574] 
00597ac5  test eax, eax 
00597ac7  jne 0x597ad9 
00597ac9  push 0x5e0574 
00597ace  push 0x402f1c 
00597ad3  call dword ptr [0x5ea460] __vbaNew2
00597ad9  mov esi, dword ptr [0x5e0574] 
00597adf  mov edx, 0x5e0378 
00597ae4  lea ecx, [ebp - 0x30] 
00597ae7  call dword ptr [0x5ea4d0] __vbaVarCopy
00597aed  mov edx, dword ptr [esi] 
00597aef  lea eax, [ebp - 0x30] 
00597af2  push eax 
00597af3  push esi 
00597af4  call dword ptr [edx + 0x6fc] 
00597afa  test eax, eax 
00597afc  jge 0x597b10 
00597afe  push 0x6fc 
00597b03  push 0x40cbb8 
00597b08  push esi 
00597b09  push eax 
00597b0a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00597b10  lea ecx, [ebp - 0x30] 
00597b13  call dword ptr [0x5ea2d8] __vbaFreeVar
00597b19  mov ecx, dword ptr [edi] 
00597b1b  push edi 
00597b1c  call dword ptr [ecx + 0x338] 
00597b22  push eax 
00597b23  lea edx, [ebp - 0x1c] 
00597b26  push edx 
00597b27  call ebx 
00597b29  mov esi, eax 
00597b2b  mov eax, dword ptr [esi] 
00597b2d  push 0 
00597b2f  push esi 
00597b30  call dword ptr [eax + 0x8c] 
00597b36  test eax, eax 
00597b38  jge 0x597b4c 
00597b3a  push 0x8c 
00597b3f  push 0x410a68 
00597b44  push esi 
00597b45  push eax 
00597b46  call dword ptr [0x5ea324] __vbaHresultCheckObj
00597b4c  lea ecx, [ebp - 0x1c] 
00597b4f  call dword ptr [0x5ea514] __vbaFreeObj
00597b55  mov ecx, dword ptr [edi] 
00597b57  push edi 
00597b58  call dword ptr [ecx + 0x30c] 
00597b5e  push eax 
00597b5f  lea edx, [ebp - 0x1c] 
00597b62  push edx 
00597b63  call ebx 
00597b65  lea ecx, [ebp - 0x18] 
00597b68  mov esi, eax 
00597b6a  mov eax, dword ptr [esi] 
00597b6c  push ecx 
00597b6d  push esi 
00597b6e  call dword ptr [eax + 0x1b8] 
00597b74  test eax, eax 
00597b76  jge 0x597b8a 
00597b78  push 0x1b8 
00597b7d  push 0x40d8e0 
00597b82  push esi 
00597b83  push eax 
00597b84  call dword ptr [0x5ea324] __vbaHresultCheckObj
00597b8a  mov edx, dword ptr [ebp - 0x18] 
00597b8d  push edx 
00597b8e  push 0x410bfc 
00597b93  call dword ptr [0x5ea3bc] __vbaStrCmp
00597b99  mov esi, eax 
00597b9b  neg esi 
00597b9d  sbb esi, esi 
00597b9f  inc esi 
00597ba0  lea ecx, [ebp - 0x18] 
00597ba3  neg esi 
00597ba5  call dword ptr [0x5ea510] __vbaFreeStr
00597bab  lea ecx, [ebp - 0x1c] 
00597bae  call dword ptr [0x5ea514] __vbaFreeObj
00597bb4  test si, si 
00597bb7  je 0x597bf8 
00597bb9  mov eax, dword ptr [edi] 
00597bbb  push edi 
00597bbc  call dword ptr [eax + 0x30c] 
00597bc2  push eax 
00597bc3  lea ecx, [ebp - 0x1c] 
00597bc6  push ecx 
00597bc7  call ebx 
00597bc9  mov esi, eax 
00597bcb  mov edx, dword ptr [esi] 
00597bcd  push 0x40e250 
00597bd2  push esi 
00597bd3  call dword ptr [edx + 0x1bc] 
00597bd9  test eax, eax 
00597bdb  jge 0x597bef 
00597bdd  push 0x1bc 
00597be2  push 0x40d8e0 
00597be7  push esi 
00597be8  push eax 
00597be9  call dword ptr [0x5ea324] __vbaHresultCheckObj
00597bef  lea ecx, [ebp - 0x1c] 
00597bf2  call dword ptr [0x5ea514] __vbaFreeObj
00597bf8  mov eax, dword ptr [edi] 
00597bfa  push edi 
00597bfb  call dword ptr [eax + 0x308] 
00597c01  push eax 
00597c02  lea ecx, [ebp - 0x1c] 
00597c05  push ecx 
00597c06  call ebx 
00597c08  mov esi, eax 
00597c0a  mov edx, dword ptr [esi] 
00597c0c  lea eax, [ebp - 0x18] 
00597c0f  push eax 
00597c10  push esi 
00597c11  call dword ptr [edx + 0xf8] 
00597c17  test eax, eax 
00597c19  jge 0x597c2d 
00597c1b  push 0xf8 
00597c20  push 0x4108fc 
00597c25  push esi 
00597c26  push eax 
00597c27  call dword ptr [0x5ea324] __vbaHresultCheckObj
00597c2d  mov ecx, dword ptr [ebp - 0x18] 
00597c30  push ecx 
00597c31  push 0x410ad8 
00597c36  call dword ptr [0x5ea3bc] __vbaStrCmp
00597c3c  mov esi, eax 
00597c3e  mov eax, dword ptr [ebp + 0xc] 
00597c41  neg esi 
00597c43  sbb esi, esi 
00597c45  inc esi 
00597c46  xor edx, edx 
00597c48  neg esi 
00597c4a  cmp word ptr [eax], 1 
00597c4e  lea ecx, [ebp - 0x18] 
00597c51  setg dl 
00597c54  neg edx 
00597c56  and esi, edx 
00597c58  call dword ptr [0x5ea510] __vbaFreeStr
00597c5e  lea ecx, [ebp - 0x1c] 
00597c61  call dword ptr [0x5ea514] __vbaFreeObj
00597c67  test si, si 
00597c6a  je 0x597d70 
00597c70  mov ecx, dword ptr [ebp + 0xc] 
00597c73  cmp word ptr [ecx], 2 
00597c77  mov eax, dword ptr [0x5e0574] 
00597c7c  jne 0x597cec 
00597c7e  test eax, eax 
00597c80  jne 0x597c92 
00597c82  push 0x5e0574 
00597c87  push 0x402f1c 
00597c8c  call dword ptr [0x5ea460] __vbaNew2
00597c92  mov esi, dword ptr [0x5e0574] 
00597c98  mov edx, 0x5e0448 
00597c9d  lea ecx, [ebp - 0x30] 
00597ca0  call dword ptr [0x5ea4d0] __vbaVarCopy
00597ca6  mov edx, dword ptr [esi] 
00597ca8  lea eax, [ebp - 0x30] 
00597cab  push eax 
00597cac  push esi 
00597cad  call dword ptr [edx + 0x6fc] 
00597cb3  test eax, eax 
00597cb5  jge 0x597cc9 
00597cb7  push 0x6fc 
00597cbc  push 0x40cbb8 
00597cc1  push esi 
00597cc2  push eax 
00597cc3  call dword ptr [0x5ea324] __vbaHresultCheckObj
00597cc9  mov esi, dword ptr [0x5ea2d8] 
00597ccf  lea ecx, [ebp - 0x30] 
00597cd2  call esi 
00597cd4  mov edx, 0x410c10 
00597cd9  lea ecx, [ebp - 0x18] 
00597cdc  call dword ptr [0x5ea474] __vbaStrCopy
00597ce2  lea ecx, [ebp - 0x18] 
00597ce5  push ecx 
00597ce6  lea edx, [ebp - 0x30] 
00597ce9  push edx 
00597cea  jmp 0x597d58 
00597cec  test eax, eax 
00597cee  jne 0x597d00 
00597cf0  push 0x5e0574 
00597cf5  push 0x402f1c 
00597cfa  call dword ptr [0x5ea460] __vbaNew2
00597d00  mov esi, dword ptr [0x5e0574] 
00597d06  mov edx, 0x5e0408 
00597d0b  lea ecx, [ebp - 0x30] 
00597d0e  call dword ptr [0x5ea4d0] __vbaVarCopy
00597d14  mov eax, dword ptr [esi] 
00597d16  lea ecx, [ebp - 0x30] 
00597d19  push ecx 
00597d1a  push esi 
00597d1b  call dword ptr [eax + 0x6fc] 
00597d21  test eax, eax 
00597d23  jge 0x597d37 
00597d25  push 0x6fc 
00597d2a  push 0x40cbb8 
00597d2f  push esi 
00597d30  push eax 
00597d31  call dword ptr [0x5ea324] __vbaHresultCheckObj
00597d37  mov esi, dword ptr [0x5ea2d8] 
00597d3d  lea ecx, [ebp - 0x30] 
00597d40  call esi 
00597d42  mov edx, 0x410c28 
00597d47  lea ecx, [ebp - 0x18] 
00597d4a  call dword ptr [0x5ea474] __vbaStrCopy
00597d50  lea edx, [ebp - 0x18] 
00597d53  push edx 
00597d54  lea eax, [ebp - 0x30] 
00597d57  push eax 
00597d58  call 0x5bdcf0 
00597d5d  lea ecx, [ebp - 0x18] 
00597d60  call dword ptr [0x5ea510] __vbaFreeStr
00597d66  lea ecx, [ebp - 0x30] 
00597d69  call esi 
00597d6b  jmp 0x597e32 
00597d70  mov ecx, dword ptr [edi] 
00597d72  push edi 
00597d73  call dword ptr [ecx + 0x320] 
00597d79  push eax 
00597d7a  lea edx, [ebp - 0x1c] 
00597d7d  push edx 
00597d7e  call ebx 
00597d80  mov edx, dword ptr [ebp + 0xc] 
00597d83  lea ecx, [ebp - 0x20] 
00597d86  push ecx 
00597d87  xor ecx, ecx 
00597d89  mov cx, word ptr [edx] 
00597d8c  mov esi, eax 
00597d8e  mov eax, dword ptr [esi] 
00597d90  push ecx 
00597d91  push esi 
00597d92  call dword ptr [eax + 0x40] 
00597d95  test eax, eax 
00597d97  jge 0x597da8 
00597d99  push 0x40 
00597d9b  push 0x40dadc 
00597da0  push esi 
00597da1  push eax 
00597da2  call dword ptr [0x5ea324] __vbaHresultCheckObj
00597da8  mov eax, dword ptr [ebp - 0x20] 
00597dab  mov edx, dword ptr [eax] 
00597dad  lea ecx, [ebp - 0x18] 
00597db0  push ecx 
00597db1  push eax 
00597db2  mov esi, eax 
00597db4  call dword ptr [edx + 0x1b8] 
00597dba  test eax, eax 
00597dbc  jge 0x597dd0 
00597dbe  push 0x1b8 
00597dc3  push 0x40d8e0 
00597dc8  push esi 
00597dc9  push eax 
00597dca  call dword ptr [0x5ea324] __vbaHresultCheckObj
00597dd0  mov eax, dword ptr [ebp - 0x18] 
00597dd3  lea edx, [ebp - 0x30] 
00597dd6  mov ecx, 0x5e014c 
00597ddb  mov dword ptr [ebp - 0x18], 0 
00597de2  mov dword ptr [ebp - 0x28], eax 
00597de5  mov dword ptr [ebp - 0x30], 8 
00597dec  call dword ptr [0x5ea2cc] __vbaVarMove
00597df2  lea edx, [ebp - 0x20] 
00597df5  push edx 
00597df6  lea eax, [ebp - 0x1c] 
00597df9  push eax 
00597dfa  push 2 
00597dfc  call dword ptr [0x5ea300] __vbaFreeObjList
00597e02  add esp, 0xc 
00597e05  mov edx, 0x4108f0 
00597e0a  lea ecx, [ebp - 0x18] 
00597e0d  call dword ptr [0x5ea474] __vbaStrCopy
00597e13  lea ecx, [ebp - 0x18] 
00597e16  push ecx 
00597e17  lea edx, [ebp - 0x30] 
00597e1a  push edx 
00597e1b  call 0x5b8ac0 
00597e20  lea ecx, [ebp - 0x18] 
00597e23  call dword ptr [0x5ea510] __vbaFreeStr
00597e29  lea ecx, [ebp - 0x30] 
00597e2c  call dword ptr [0x5ea2d8] __vbaFreeVar
00597e32  mov dword ptr [ebp - 4], 0 
00597e39  push 0x597e70 
00597e3e  jmp 0x597e66 
00597e40  lea ecx, [ebp - 0x18] 
00597e43  call dword ptr [0x5ea510] __vbaFreeStr
00597e49  lea eax, [ebp - 0x20] 
00597e4c  push eax 
00597e4d  lea ecx, [ebp - 0x1c] 
00597e50  push ecx 
00597e51  push 2 
00597e53  call dword ptr [0x5ea300] __vbaFreeObjList
00597e59  add esp, 0xc 
00597e5c  lea ecx, [ebp - 0x30] 
00597e5f  call dword ptr [0x5ea2d8] __vbaFreeVar
00597e65  ret  
00597e66  lea ecx, [ebp - 0x54] 
00597e69  jmp dword ptr [0x5ea510] __vbaFreeStr
00597e6f  ret  
00597e70  mov eax, dword ptr [ebp + 8] 
00597e73  mov edx, dword ptr [eax] 
00597e75  push eax 
00597e76  call dword ptr [edx + 8] 
00597e79  mov ecx, dword ptr [ebp - 0x14] 
00597e7c  mov eax, dword ptr [ebp - 4] 
00597e7f  pop edi 
00597e80  pop esi 
00597e81  mov dword ptr fs:[0], ecx 
00597e88  pop ebx 
00597e89  mov esp, ebp 
00597e8b  pop ebp 
00597e8c  ret 8 
00597e8f  nop  
