00574a40  push ebp 
00574a41  mov ebp, esp 
00574a43  sub esp, 0xc 
00574a46  push 0x402376 
00574a4b  mov eax, dword ptr fs:[0] 
00574a51  push eax 
00574a52  mov dword ptr fs:[0], esp 
00574a59  sub esp, 0x184 
00574a5f  push ebx 
00574a60  push esi 
00574a61  mov esi, dword ptr [ebp + 8] 
00574a64  mov eax, dword ptr [esi] 
00574a66  push edi 
00574a67  mov dword ptr [ebp - 0xc], esp 
00574a6a  xor edi, edi 
00574a6c  mov dword ptr [ebp - 8], 0x401578 
00574a73  push esi 
00574a74  mov dword ptr [ebp - 4], edi 
00574a77  call dword ptr [eax + 4] 
00574a7a  cmp dword ptr [0x5e0588], edi 
00574a80  mov dword ptr [ebp - 0x18], edi 
00574a83  mov dword ptr [ebp - 0x1c], edi 
00574a86  mov dword ptr [ebp - 0x2c], edi 
00574a89  mov dword ptr [ebp - 0x3c], edi 
00574a8c  mov dword ptr [ebp - 0x4c], edi 
00574a8f  mov dword ptr [ebp - 0x5c], edi 
00574a92  mov dword ptr [ebp - 0x6c], edi 
00574a95  mov dword ptr [ebp - 0x9c], edi 
00574a9b  mov dword ptr [ebp - 0x130], edi 
00574aa1  mov dword ptr [ebp - 0x134], edi 
00574aa7  mov dword ptr [ebp - 0x138], edi 
00574aad  mov dword ptr [ebp - 0x13c], edi 
00574ab3  mov dword ptr [ebp - 0x140], edi 
00574ab9  mov dword ptr [ebp - 0x144], edi 
00574abf  mov dword ptr [ebp - 0x148], edi 
00574ac5  mov dword ptr [ebp - 0x14c], edi 
00574acb  jne 0x574add 
00574acd  push 0x5e0588 
00574ad2  push 0x4090f8 
00574ad7  call dword ptr [0x5ea460] __vbaNew2
00574add  mov ebx, dword ptr [0x5e0588] 
00574ae3  mov ecx, dword ptr [ebx] 
00574ae5  lea edx, [ebp - 0x130] 
00574aeb  push edx 
00574aec  push ebx 
00574aed  call dword ptr [ecx + 0x70] 
00574af0  cmp eax, edi 
00574af2  jge 0x574b03 
00574af4  push 0x70 
00574af6  push 0x40cc6c 
00574afb  push ebx 
00574afc  push eax 
00574afd  call dword ptr [0x5ea324] __vbaHresultCheckObj
00574b03  mov eax, dword ptr [0x5e0588] 
00574b08  cmp eax, edi 
00574b0a  jne 0x574b21 
00574b0c  push 0x5e0588 
00574b11  push 0x4090f8 
00574b16  call dword ptr [0x5ea460] __vbaNew2
00574b1c  mov eax, dword ptr [0x5e0588] 
00574b21  mov ecx, dword ptr [eax] 
00574b23  push edi 
00574b24  push 0x80010005 
00574b29  push eax 
00574b2a  call dword ptr [ecx + 0x34c] 
00574b30  push eax 
00574b31  lea edx, [ebp - 0x18] 
00574b34  push edx 
00574b35  call dword ptr [0x5ea358] __vbaObjSet
00574b3b  push eax 
00574b3c  lea eax, [ebp - 0x3c] 
00574b3f  push eax 
00574b40  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00574b46  mov edi, dword ptr [esi] 
00574b48  add esp, 0x10 
00574b4b  lea ebx, [ebp - 0x134] 
00574b51  push ebx 
00574b52  sub esp, 0x10 
00574b55  mov ebx, esp 
00574b57  mov ecx, 3 
00574b5c  mov dword ptr [ebx], ecx 
00574b5e  mov edx, ecx 
00574b60  mov ecx, dword ptr [ebp - 0x88] 
00574b66  mov dword ptr [ebx + 4], ecx 
00574b69  mov eax, 1 
00574b6e  mov dword ptr [ebx + 8], eax 
00574b71  mov eax, dword ptr [ebp - 0x80] 
00574b74  mov dword ptr [ebx + 0xc], eax 
00574b77  sub esp, 0x10 
00574b7a  mov eax, edx 
00574b7c  mov ecx, esp 
00574b7e  mov dword ptr [ecx], eax 
00574b80  mov eax, dword ptr [ebp - 0x78] 
00574b83  mov dword ptr [ecx + 4], eax 
00574b86  mov dword ptr [ecx + 8], edx 
00574b89  mov edx, dword ptr [ebp - 0x70] 
00574b8c  lea eax, [ebp - 0x3c] 
00574b8f  push eax 
00574b90  mov dword ptr [ecx + 0xc], edx 
00574b93  call dword ptr [0x5ea3e0] __vbaR4Var
00574b99  push ecx 
00574b9a  fstp dword ptr [esp] 
00574b9d  push esi 
00574b9e  call dword ptr [edi + 0x2dc] 
00574ba4  test eax, eax 
00574ba6  jge 0x574bbe 
00574ba8  mov ebx, dword ptr [0x5ea324] 
00574bae  push 0x2dc 
00574bb3  push 0x40e15c 
00574bb8  push esi 
00574bb9  push eax 
00574bba  call ebx 
00574bbc  jmp 0x574bc4 
00574bbe  mov ebx, dword ptr [0x5ea324] 
00574bc4  mov ecx, dword ptr [esi] 
00574bc6  lea edx, [ebp - 0x138] 
00574bcc  push edx 
00574bcd  push esi 
00574bce  call dword ptr [ecx + 0x80] 
00574bd4  test eax, eax 
00574bd6  jge 0x574be6 
00574bd8  push 0x80 
00574bdd  push 0x40e15c 
00574be2  push esi 
00574be3  push eax 
00574be4  call ebx 
00574be6  mov eax, dword ptr [0x5e0588] 
00574beb  test eax, eax 
00574bed  jne 0x574bff 
00574bef  push 0x5e0588 
00574bf4  push 0x4090f8 
00574bf9  call dword ptr [0x5ea460] __vbaNew2
00574bff  mov edi, dword ptr [0x5e0588] 
00574c05  mov eax, dword ptr [edi] 
00574c07  lea ecx, [ebp - 0x13c] 
00574c0d  push ecx 
00574c0e  push edi 
00574c0f  call dword ptr [eax + 0x78] 
00574c12  test eax, eax 
00574c14  jge 0x574c21 
00574c16  push 0x78 
00574c18  push 0x40cc6c 
00574c1d  push edi 
00574c1e  push eax 
00574c1f  call ebx 
00574c21  mov eax, dword ptr [0x5e0588] 
00574c26  test eax, eax 
00574c28  jne 0x574c3f 
00574c2a  push 0x5e0588 
00574c2f  push 0x4090f8 
00574c34  call dword ptr [0x5ea460] __vbaNew2
00574c3a  mov eax, dword ptr [0x5e0588] 
00574c3f  mov edx, dword ptr [eax] 
00574c41  push 0 
00574c43  push 0x80010006 
00574c48  push eax 
00574c49  call dword ptr [edx + 0x34c] 
00574c4f  push eax 
00574c50  lea eax, [ebp - 0x1c] 
00574c53  push eax 
00574c54  call dword ptr [0x5ea358] __vbaObjSet
00574c5a  push eax 
00574c5b  lea ecx, [ebp - 0x5c] 
00574c5e  push ecx 
00574c5f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00574c65  mov edi, dword ptr [esi] 
00574c67  add esp, 0x10 
00574c6a  lea ebx, [ebp - 0x140] 
00574c70  push ebx 
00574c71  sub esp, 0x10 
00574c74  mov ebx, esp 
00574c76  mov ecx, 3 
00574c7b  mov dword ptr [ebx], ecx 
00574c7d  mov edx, ecx 
00574c7f  mov ecx, dword ptr [ebp - 0xb8] 
00574c85  mov dword ptr [ebx + 4], ecx 
00574c88  mov eax, 1 
00574c8d  mov dword ptr [ebx + 8], eax 
00574c90  mov eax, dword ptr [ebp - 0xb0] 
00574c96  mov dword ptr [ebx + 0xc], eax 
00574c99  sub esp, 0x10 
00574c9c  mov eax, edx 
00574c9e  mov ecx, esp 
00574ca0  mov dword ptr [ecx], eax 
00574ca2  mov eax, dword ptr [ebp - 0xa8] 
00574ca8  mov dword ptr [ecx + 4], eax 
00574cab  mov dword ptr [ecx + 8], edx 
00574cae  mov edx, dword ptr [ebp - 0xa0] 
00574cb4  lea eax, [ebp - 0x5c] 
00574cb7  push eax 
00574cb8  mov dword ptr [ecx + 0xc], edx 
00574cbb  call dword ptr [0x5ea3e0] __vbaR4Var
00574cc1  push ecx 
00574cc2  fstp dword ptr [esp] 
00574cc5  push esi 
00574cc6  call dword ptr [edi + 0x2e0] 
00574ccc  test eax, eax 
00574cce  jge 0x574ce2 
00574cd0  push 0x2e0 
00574cd5  push 0x40e15c 
00574cda  push esi 
00574cdb  push eax 
00574cdc  call dword ptr [0x5ea324] __vbaHresultCheckObj
00574ce2  mov ecx, dword ptr [esi] 
00574ce4  lea edx, [ebp - 0x144] 
00574cea  push edx 
00574ceb  push esi 
00574cec  call dword ptr [ecx + 0x88] 
00574cf2  test eax, eax 
00574cf4  jge 0x574d08 
00574cf6  push 0x88 
00574cfb  push 0x40e15c 
00574d00  push esi 
00574d01  push eax 
00574d02  call dword ptr [0x5ea324] __vbaHresultCheckObj
00574d08  mov edi, dword ptr [esi] 
00574d0a  lea ebx, [ebp - 0x148] 
00574d10  push ebx 
00574d11  sub esp, 0x10 
00574d14  mov ebx, esp 
00574d16  mov ecx, 3 
00574d1b  mov dword ptr [ebx], ecx 
00574d1d  mov edx, ecx 
00574d1f  mov ecx, dword ptr [ebp - 0xd8] 
00574d25  mov dword ptr [ebx + 4], ecx 
00574d28  mov eax, 1 
00574d2d  mov dword ptr [ebx + 8], eax 
00574d30  mov eax, dword ptr [ebp - 0xd0] 
00574d36  mov dword ptr [ebx + 0xc], eax 
00574d39  sub esp, 0x10 
00574d3c  mov ecx, esp 
00574d3e  mov eax, edx 
00574d40  mov dword ptr [ecx], eax 
00574d42  mov eax, dword ptr [ebp - 0xc8] 
00574d48  mov dword ptr [ecx + 4], eax 
00574d4b  mov dword ptr [ecx + 8], edx 
00574d4e  mov edx, dword ptr [ebp - 0xc0] 
00574d54  push 0x437a0000 
00574d59  push esi 
00574d5a  mov dword ptr [ecx + 0xc], edx 
00574d5d  call dword ptr [edi + 0x2dc] 
00574d63  test eax, eax 
00574d65  jge 0x574d79 
00574d67  push 0x2dc 
00574d6c  push 0x40e15c 
00574d71  push esi 
00574d72  push eax 
00574d73  call dword ptr [0x5ea324] __vbaHresultCheckObj
00574d79  mov edi, dword ptr [esi] 
00574d7b  lea ebx, [ebp - 0x14c] 
00574d81  push ebx 
00574d82  mov edx, 3 
00574d87  sub esp, 0x10 
00574d8a  mov ebx, esp 
00574d8c  mov ecx, edx 
00574d8e  mov dword ptr [ebx], ecx 
00574d90  mov ecx, dword ptr [ebp - 0xf8] 
00574d96  mov dword ptr [ebx + 4], ecx 
00574d99  mov eax, 1 
00574d9e  mov dword ptr [ebx + 8], eax 
00574da1  mov eax, dword ptr [ebp - 0xf0] 
00574da7  mov dword ptr [ebx + 0xc], eax 
00574daa  sub esp, 0x10 
00574dad  mov ecx, esp 
00574daf  mov eax, edx 
00574db1  mov dword ptr [ecx], eax 
00574db3  mov eax, dword ptr [ebp - 0xe8] 
00574db9  mov dword ptr [ecx + 4], eax 
00574dbc  mov dword ptr [ecx + 8], edx 
00574dbf  mov dword ptr [ebp - 0xec], edx 
00574dc5  mov edx, dword ptr [ebp - 0xe0] 
00574dcb  push 0x43480000 
00574dd0  push esi 
00574dd1  mov dword ptr [ecx + 0xc], edx 
00574dd4  call dword ptr [edi + 0x2e0] 
00574dda  test eax, eax 
00574ddc  jge 0x574df0 
00574dde  push 0x2e0 
00574de3  push 0x40e15c 
00574de8  push esi 
00574de9  push eax 
00574dea  call dword ptr [0x5ea324] __vbaHresultCheckObj
00574df0  fld dword ptr [ebp - 0x140] 
00574df6  mov eax, dword ptr [ebp - 0x148] 
00574dfc  cmp dword ptr [0x5e0000], 0 
00574e03  jne 0x574e0d 
00574e05  fdiv dword ptr [0x401548] 
00574e0b  jmp 0x574e18 
00574e0d  push dword ptr [0x401548] 
00574e13  call 0x402388 
00574e18  mov edi, dword ptr [ebp - 0x14c] 
00574e1e  mov dword ptr [ebp - 0x114], eax 
00574e24  mov ebx, 4 
00574e29  fld dword ptr [ebp - 0x144] 
00574e2f  cmp dword ptr [0x5e0000], 0 
00574e36  jne 0x574e40 
00574e38  fdiv dword ptr [0x401548] 
00574e3e  jmp 0x574e4b 
00574e40  push dword ptr [0x401548] 
00574e46  call 0x402388 
00574e4b  fsubp st(1) 
00574e4d  fnstsw ax 
00574e4f  test al, 0xd 
00574e51  jne 0x575058 
00574e57  call dword ptr [0x5ea4c0] __vbaFpI2
00574e5d  movsx ecx, ax 
00574e60  mov dword ptr [ebp - 0x184], ecx 
00574e66  mov edx, dword ptr [ebp - 0x130] 
00574e6c  mov dword ptr [ebp - 0x64], edx 
00574e6f  fild dword ptr [ebp - 0x184] 
00574e75  mov dword ptr [ebp - 0x6c], ebx 
00574e78  fstp qword ptr [ebp - 0x18c] 
00574e7e  fld dword ptr [ebp - 0x13c] 
00574e84  fild dword ptr [0x5e01b0] 
00574e8a  fstp qword ptr [ebp - 0x194] 
00574e90  fadd qword ptr [ebp - 0x194] 
00574e96  fadd qword ptr [ebp - 0x18c] 
00574e9c  fstp qword ptr [ebp - 0x104] 
00574ea2  fnstsw ax 
00574ea4  test al, 0xd 
00574ea6  jne 0x575058 
00574eac  fld dword ptr [ebp - 0x134] 
00574eb2  cmp dword ptr [0x5e0000], 0 
00574eb9  jne 0x574ec3 
00574ebb  fdiv dword ptr [0x401548] 
00574ec1  jmp 0x574ece 
00574ec3  push dword ptr [0x401548] 
00574ec9  call 0x402388 
00574ece  fld dword ptr [ebp - 0x138] 
00574ed4  cmp dword ptr [0x5e0000], 0 
00574edb  jne 0x574ee5 
00574edd  fdiv dword ptr [0x401548] 
00574ee3  jmp 0x574ef0 
00574ee5  push dword ptr [0x401548] 
00574eeb  call 0x402388 
00574ef0  fsubp st(1) 
00574ef2  fnstsw ax 
00574ef4  test al, 0xd 
00574ef6  jne 0x575058 
00574efc  call dword ptr [0x5ea4c0] __vbaFpI2
00574f02  mov ecx, dword ptr [ebp - 0x128] 
00574f08  mov word ptr [ebp - 0x94], ax 
00574f0f  sub esp, 0x10 
00574f12  mov eax, esp 
00574f14  mov dword ptr [eax], ebx 
00574f16  mov dword ptr [eax + 4], ecx 
00574f19  mov ecx, dword ptr [ebp - 0x120] 
00574f1f  mov dword ptr [eax + 8], edi 
00574f22  mov dword ptr [eax + 0xc], ecx 
00574f25  sub esp, 0x10 
00574f28  mov ecx, esp 
00574f2a  mov edx, dword ptr [esi] 
00574f2c  mov edi, dword ptr [0x5ea4b0] 
00574f32  mov eax, ebx 
00574f34  mov dword ptr [ecx], eax 
00574f36  mov eax, dword ptr [ebp - 0x118] 
00574f3c  mov dword ptr [ecx + 4], eax 
00574f3f  mov eax, dword ptr [ebp - 0x114] 
00574f45  mov dword ptr [ecx + 8], eax 
00574f48  mov eax, dword ptr [ebp - 0x110] 
00574f4e  mov dword ptr [ecx + 0xc], eax 
00574f51  sub esp, 0x10 
00574f54  mov ecx, esp 
00574f56  mov eax, 5 
00574f5b  mov dword ptr [ecx], eax 
00574f5d  mov eax, dword ptr [ebp - 0x108] 
00574f63  mov dword ptr [ecx + 4], eax 
00574f66  mov eax, dword ptr [ebp - 0x104] 
00574f6c  mov dword ptr [ecx + 8], eax 
00574f6f  mov eax, dword ptr [ebp - 0x100] 
00574f75  mov dword ptr [ecx + 0xc], eax 
00574f78  lea ecx, [ebp - 0x6c] 
00574f7b  push ecx 
00574f7c  push 0x5e01a0 
00574f81  lea eax, [ebp - 0x2c] 
00574f84  push eax 
00574f85  mov dword ptr [ebp - 0x9c], 2 
00574f8f  mov dword ptr [ebp - 0x198], edx 
00574f95  call edi 
00574f97  push eax 
00574f98  lea ecx, [ebp - 0x9c] 
00574f9e  push ecx 
00574f9f  lea edx, [ebp - 0x4c] 
00574fa2  push edx 
00574fa3  call edi 
00574fa5  push eax 
00574fa6  call dword ptr [0x5ea3e0] __vbaR4Var
00574fac  mov eax, dword ptr [ebp - 0x198] 
00574fb2  push ecx 
00574fb3  fstp dword ptr [esp] 
00574fb6  push esi 
00574fb7  call dword ptr [eax + 0x2a4] 
00574fbd  test eax, eax 
00574fbf  jge 0x574fd3 
00574fc1  push 0x2a4 
00574fc6  push 0x40e15c 
00574fcb  push esi 
00574fcc  push eax 
00574fcd  call dword ptr [0x5ea324] __vbaHresultCheckObj
00574fd3  lea ecx, [ebp - 0x1c] 
00574fd6  push ecx 
00574fd7  lea edx, [ebp - 0x18] 
00574fda  push edx 
00574fdb  push 2 
00574fdd  call dword ptr [0x5ea300] __vbaFreeObjList
00574fe3  add esp, 0xc 
00574fe6  lea eax, [ebp - 0x4c] 
00574fe9  push eax 
00574fea  lea ecx, [ebp - 0x5c] 
00574fed  push ecx 
00574fee  lea edx, [ebp - 0x2c] 
00574ff1  push edx 
00574ff2  lea eax, [ebp - 0x3c] 
00574ff5  push eax 
00574ff6  push 4 
00574ff8  call dword ptr [0x5ea2f0] __vbaFreeVarList
00574ffe  add esp, 0x14 
00575001  wait  
00575002  push 0x575039 
00575007  jmp 0x575038 
00575009  lea ecx, [ebp - 0x1c] 
0057500c  push ecx 
0057500d  lea edx, [ebp - 0x18] 
00575010  push edx 
00575011  push 2 
00575013  call dword ptr [0x5ea300] __vbaFreeObjList
00575019  add esp, 0xc 
0057501c  lea eax, [ebp - 0x5c] 
0057501f  push eax 
00575020  lea ecx, [ebp - 0x4c] 
00575023  push ecx 
00575024  lea edx, [ebp - 0x3c] 
00575027  push edx 
00575028  lea eax, [ebp - 0x2c] 
0057502b  push eax 
0057502c  push 4 
0057502e  call dword ptr [0x5ea2f0] __vbaFreeVarList
00575034  add esp, 0x14 
00575037  ret  
00575038  ret  
00575039  mov eax, dword ptr [ebp + 8] 
0057503c  mov ecx, dword ptr [eax] 
0057503e  push eax 
0057503f  call dword ptr [ecx + 8] 
00575042  mov ecx, dword ptr [ebp - 0x14] 
00575045  mov eax, dword ptr [ebp - 4] 
00575048  pop edi 
00575049  pop esi 
0057504a  mov dword ptr fs:[0], ecx 
00575051  pop ebx 
00575052  mov esp, ebp 
00575054  pop ebp 
00575055  ret 4 
00575058  jmp 0x40237c 
0057505d  nop  
0057505e  nop  
0057505f  nop  
