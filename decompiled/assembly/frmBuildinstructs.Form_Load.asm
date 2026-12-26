00556bd0  push ebp 
00556bd1  mov ebp, esp 
00556bd3  sub esp, 0xc 
00556bd6  push 0x402376 
00556bdb  mov eax, dword ptr fs:[0] 
00556be1  push eax 
00556be2  mov dword ptr fs:[0], esp 
00556be9  sub esp, 0x1a8 
00556bef  push ebx 
00556bf0  push esi 
00556bf1  mov esi, dword ptr [ebp + 8] 
00556bf4  push edi 
00556bf5  mov eax, esi 
00556bf7  and esi, 0xfffffffe 
00556bfa  mov ecx, dword ptr [esi] 
00556bfc  mov dword ptr [ebp - 0xc], esp 
00556bff  and eax, 1 
00556c02  mov dword ptr [ebp - 8], 0x4010b0 
00556c09  push esi 
00556c0a  mov dword ptr [ebp - 4], eax 
00556c0d  mov dword ptr [ebp + 8], esi 
00556c10  call dword ptr [ecx + 4] 
00556c13  mov cx, word ptr [0x5e0088] 
00556c1a  xor eax, eax 
00556c1c  cmp cx, 0x400 
00556c21  mov dword ptr [ebp - 0x1c], eax 
00556c24  mov dword ptr [ebp - 0x24], eax 
00556c27  mov dword ptr [ebp - 0x34], eax 
00556c2a  mov dword ptr [ebp - 0x38], eax 
00556c2d  mov dword ptr [ebp - 0x48], eax 
00556c30  mov dword ptr [ebp - 0x4c], eax 
00556c33  mov dword ptr [ebp - 0x50], eax 
00556c36  mov dword ptr [ebp - 0x54], eax 
00556c39  mov dword ptr [ebp - 0x58], eax 
00556c3c  mov dword ptr [ebp - 0x5c], eax 
00556c3f  mov dword ptr [ebp - 0x60], eax 
00556c42  mov dword ptr [ebp - 0x64], eax 
00556c45  mov dword ptr [ebp - 0x68], eax 
00556c48  mov dword ptr [ebp - 0x6c], eax 
00556c4b  mov dword ptr [ebp - 0x7c], eax 
00556c4e  mov dword ptr [ebp - 0x8c], eax 
00556c54  mov dword ptr [ebp - 0x9c], eax 
00556c5a  mov dword ptr [ebp - 0xac], eax 
00556c60  mov dword ptr [ebp - 0xbc], eax 
00556c66  mov dword ptr [ebp - 0xcc], eax 
00556c6c  mov dword ptr [ebp - 0xf0], eax 
00556c72  jl 0x556f06 
00556c78  mov dword ptr [ebp - 0xc4], eax 
00556c7e  mov ebx, dword ptr [esi] 
00556c80  lea eax, [ebp - 0xf0] 
00556c86  push eax 
00556c87  sub esp, 0x10 
00556c8a  mov eax, esp 
00556c8c  mov edx, 3 
00556c91  mov dword ptr [eax], edx 
00556c93  mov edi, edx 
00556c95  mov edx, dword ptr [ebp - 0xe8] 
00556c9b  mov dword ptr [eax + 4], edx 
00556c9e  mov ecx, 1 
00556ca3  mov dword ptr [eax + 8], ecx 
00556ca6  mov dword ptr [ebp - 0xe4], ecx 
00556cac  mov ecx, dword ptr [ebp - 0xe0] 
00556cb2  mov dword ptr [eax + 0xc], ecx 
00556cb5  sub esp, 0x10 
00556cb8  mov edx, esp 
00556cba  mov eax, edi 
00556cbc  mov dword ptr [edx], eax 
00556cbe  mov eax, dword ptr [ebp - 0xd8] 
00556cc4  mov dword ptr [edx + 4], eax 
00556cc7  mov dword ptr [edx + 8], edi 
00556cca  mov edi, dword ptr [ebp - 0xd0] 
00556cd0  lea ecx, [ebp - 0xcc] 
00556cd6  push ecx 
00556cd7  mov dword ptr [edx + 0xc], edi 
00556cda  push 0x5e01a0 
00556cdf  lea edx, [ebp - 0x7c] 
00556ce2  push edx 
00556ce3  mov dword ptr [ebp - 0xcc], 2 
00556ced  call dword ptr [0x5ea4b0] __vbaVarAdd
00556cf3  push eax 
00556cf4  call dword ptr [0x5ea3e0] __vbaR4Var
00556cfa  push ecx 
00556cfb  fstp dword ptr [esp] 
00556cfe  push esi 
00556cff  call dword ptr [ebx + 0x2dc] 
00556d05  test eax, eax 
00556d07  jge 0x556d1b 
00556d09  push 0x2dc 
00556d0e  push 0x40d91c 
00556d13  push esi 
00556d14  push eax 
00556d15  call dword ptr [0x5ea324] __vbaHresultCheckObj
00556d1b  fld dword ptr [ebp - 0xf0] 
00556d21  call dword ptr [0x5ea4c0] __vbaFpI2
00556d27  lea ecx, [ebp - 0x7c] 
00556d2a  mov dword ptr [ebp - 0x24], eax 
00556d2d  call dword ptr [0x5ea2d8] __vbaFreeVar
00556d33  mov edx, dword ptr [esi] 
00556d35  mov dword ptr [ebp - 0x16c], edx 
00556d3b  lea ebx, [ebp - 0xf0] 
00556d41  push ebx 
00556d42  mov ebx, dword ptr [ebp - 0xd8] 
00556d48  sub esp, 0x10 
00556d4b  mov ecx, 3 
00556d50  mov edx, esp 
00556d52  mov dword ptr [edx], ecx 
00556d54  mov dword ptr [edx + 4], ebx 
00556d57  sub esp, 0x10 
00556d5a  mov eax, 1 
00556d5f  mov dword ptr [edx + 8], eax 
00556d62  mov dword ptr [edx + 0xc], edi 
00556d65  mov edx, dword ptr [ebp - 0xc8] 
00556d6b  mov eax, esp 
00556d6d  mov dword ptr [eax], ecx 
00556d6f  mov dword ptr [eax + 4], edx 
00556d72  mov edx, dword ptr [ebp - 0xc0] 
00556d78  mov dword ptr [eax + 8], ecx 
00556d7b  mov dword ptr [eax + 0xc], edx 
00556d7e  mov eax, dword ptr [0x5e01b0] 
00556d83  mov edx, dword ptr [ebp - 0x16c] 
00556d89  add eax, 0xb4 
00556d8e  jo 0x558714 
00556d94  mov dword ptr [ebp - 0x170], eax 
00556d9a  fild dword ptr [ebp - 0x170] 
00556da0  mov dword ptr [ebp - 0xc4], ecx 
00556da6  mov dword ptr [ebp - 0xcc], ecx 
00556dac  fstp dword ptr [ebp - 0x174] 
00556db2  mov ecx, dword ptr [ebp - 0x174] 
00556db8  push ecx 
00556db9  push esi 
00556dba  call dword ptr [edx + 0x2e0] 
00556dc0  test eax, eax 
00556dc2  jge 0x556dd6 
00556dc4  push 0x2e0 
00556dc9  push 0x40d91c 
00556dce  push esi 
00556dcf  push eax 
00556dd0  call dword ptr [0x5ea324] __vbaHresultCheckObj
00556dd6  fld dword ptr [ebp - 0xf0] 
00556ddc  call dword ptr [0x5ea4c0] __vbaFpI2
00556de2  mov ecx, dword ptr [esi] 
00556de4  lea edx, [ebp - 0xf0] 
00556dea  push edx 
00556deb  sub esp, 0x10 
00556dee  mov edx, esp 
00556df0  mov dword ptr [ebp - 0x1c], eax 
00556df3  mov eax, 3 
00556df8  mov dword ptr [edx], eax 
00556dfa  mov dword ptr [edx + 4], ebx 
00556dfd  mov dword ptr [ebp - 0xc4], eax 
00556e03  mov dword ptr [ebp - 0xcc], eax 
00556e09  mov eax, 1 
00556e0e  mov dword ptr [edx + 8], eax 
00556e11  mov dword ptr [edx + 0xc], edi 
00556e14  mov edx, dword ptr [ebp - 0xcc] 
00556e1a  sub esp, 0x10 
00556e1d  mov eax, esp 
00556e1f  mov dword ptr [eax], edx 
00556e21  mov edx, dword ptr [ebp - 0xc8] 
00556e27  mov dword ptr [eax + 4], edx 
00556e2a  mov edx, dword ptr [ebp - 0xc4] 
00556e30  mov dword ptr [eax + 8], edx 
00556e33  mov edx, dword ptr [ebp - 0xc0] 
00556e39  push 0x43af0000 
00556e3e  push esi 
00556e3f  mov dword ptr [eax + 0xc], edx 
00556e42  call dword ptr [ecx + 0x2dc] 
00556e48  test eax, eax 
00556e4a  jge 0x556e5e 
00556e4c  push 0x2dc 
00556e51  push 0x40d91c 
00556e56  push esi 
00556e57  push eax 
00556e58  call dword ptr [0x5ea324] __vbaHresultCheckObj
00556e5e  fld dword ptr [ebp - 0xf0] 
00556e64  call dword ptr [0x5ea4c0] __vbaFpI2
00556e6a  mov ecx, dword ptr [esi] 
00556e6c  lea edx, [ebp - 0xf0] 
00556e72  push edx 
00556e73  sub esp, 0x10 
00556e76  mov edx, esp 
00556e78  mov dword ptr [ebp - 0x38], eax 
00556e7b  mov eax, 3 
00556e80  mov dword ptr [edx], eax 
00556e82  mov dword ptr [edx + 4], ebx 
00556e85  mov dword ptr [ebp - 0xc4], eax 
00556e8b  mov dword ptr [ebp - 0xcc], eax 
00556e91  mov dword ptr [ebp - 0xd4], 1 
00556e9b  mov eax, dword ptr [ebp - 0xd4] 
00556ea1  mov dword ptr [edx + 8], eax 
00556ea4  mov eax, dword ptr [ebp - 0xcc] 
00556eaa  mov dword ptr [edx + 0xc], edi 
00556ead  sub esp, 0x10 
00556eb0  mov edx, esp 
00556eb2  mov dword ptr [edx], eax 
00556eb4  mov eax, dword ptr [ebp - 0xc8] 
00556eba  mov dword ptr [edx + 4], eax 
00556ebd  mov eax, dword ptr [ebp - 0xc4] 
00556ec3  mov dword ptr [edx + 8], eax 
00556ec6  mov eax, dword ptr [ebp - 0xc0] 
00556ecc  push 0x43e58000 
00556ed1  push esi 
00556ed2  mov dword ptr [edx + 0xc], eax 
00556ed5  call dword ptr [ecx + 0x2e0] 
00556edb  test eax, eax 
00556edd  jge 0x55718a 
00556ee3  push 0x2e0 
00556ee8  push 0x40d91c 
00556eed  push esi 
00556eee  push eax 
00556eef  call dword ptr [0x5ea324] __vbaHresultCheckObj
00556ef5  fld dword ptr [ebp - 0xf0] 
00556efb  call dword ptr [0x5ea4c0] __vbaFpI2
00556f01  jmp 0x5571a4 
00556f06  cmp cx, 0x320 
00556f0b  jne 0x557198 
00556f11  mov dword ptr [ebp - 0xc4], eax 
00556f17  mov ebx, dword ptr [esi] 
00556f19  lea eax, [ebp - 0xf0] 
00556f1f  push eax 
00556f20  sub esp, 0x10 
00556f23  mov eax, esp 
00556f25  mov edx, 3 
00556f2a  mov dword ptr [eax], edx 
00556f2c  mov edi, edx 
00556f2e  mov edx, dword ptr [ebp - 0xe8] 
00556f34  mov dword ptr [eax + 4], edx 
00556f37  mov ecx, 1 
00556f3c  mov dword ptr [eax + 8], ecx 
00556f3f  mov dword ptr [ebp - 0xe4], ecx 
00556f45  mov ecx, dword ptr [ebp - 0xe0] 
00556f4b  mov dword ptr [eax + 0xc], ecx 
00556f4e  sub esp, 0x10 
00556f51  mov edx, esp 
00556f53  mov eax, edi 
00556f55  mov dword ptr [edx], eax 
00556f57  mov eax, dword ptr [ebp - 0xd8] 
00556f5d  mov dword ptr [edx + 4], eax 
00556f60  mov dword ptr [edx + 8], edi 
00556f63  mov edi, dword ptr [ebp - 0xd0] 
00556f69  lea ecx, [ebp - 0xcc] 
00556f6f  push ecx 
00556f70  mov dword ptr [edx + 0xc], edi 
00556f73  push 0x5e01a0 
00556f78  lea edx, [ebp - 0x7c] 
00556f7b  push edx 
00556f7c  mov dword ptr [ebp - 0xcc], 2 
00556f86  call dword ptr [0x5ea4b0] __vbaVarAdd
00556f8c  push eax 
00556f8d  call dword ptr [0x5ea3e0] __vbaR4Var
00556f93  push ecx 
00556f94  fstp dword ptr [esp] 
00556f97  push esi 
00556f98  call dword ptr [ebx + 0x2dc] 
00556f9e  test eax, eax 
00556fa0  jge 0x556fb4 
00556fa2  push 0x2dc 
00556fa7  push 0x40d91c 
00556fac  push esi 
00556fad  push eax 
00556fae  call dword ptr [0x5ea324] __vbaHresultCheckObj
00556fb4  fld dword ptr [ebp - 0xf0] 
00556fba  call dword ptr [0x5ea4c0] __vbaFpI2
00556fc0  lea ecx, [ebp - 0x7c] 
00556fc3  mov dword ptr [ebp - 0x24], eax 
00556fc6  call dword ptr [0x5ea2d8] __vbaFreeVar
00556fcc  mov edx, dword ptr [esi] 
00556fce  mov dword ptr [ebp - 0x178], edx 
00556fd4  lea ebx, [ebp - 0xf0] 
00556fda  push ebx 
00556fdb  mov ebx, dword ptr [ebp - 0xd8] 
00556fe1  sub esp, 0x10 
00556fe4  mov ecx, 3 
00556fe9  mov edx, esp 
00556feb  mov dword ptr [edx], ecx 
00556fed  mov dword ptr [edx + 4], ebx 
00556ff0  sub esp, 0x10 
00556ff3  mov eax, 1 
00556ff8  mov dword ptr [edx + 8], eax 
00556ffb  mov dword ptr [edx + 0xc], edi 
00556ffe  mov edx, dword ptr [ebp - 0xc8] 
00557004  mov eax, esp 
00557006  mov dword ptr [eax], ecx 
00557008  mov dword ptr [eax + 4], edx 
0055700b  mov edx, dword ptr [ebp - 0xc0] 
00557011  mov dword ptr [eax + 8], ecx 
00557014  mov dword ptr [eax + 0xc], edx 
00557017  mov eax, dword ptr [0x5e01b0] 
0055701c  mov edx, dword ptr [ebp - 0x178] 
00557022  add eax, 0x8c 
00557027  jo 0x558714 
0055702d  mov dword ptr [ebp - 0x17c], eax 
00557033  fild dword ptr [ebp - 0x17c] 
00557039  mov dword ptr [ebp - 0xc4], ecx 
0055703f  mov dword ptr [ebp - 0xcc], ecx 
00557045  fstp dword ptr [ebp - 0x180] 
0055704b  mov ecx, dword ptr [ebp - 0x180] 
00557051  push ecx 
00557052  push esi 
00557053  call dword ptr [edx + 0x2e0] 
00557059  test eax, eax 
0055705b  jge 0x55706f 
0055705d  push 0x2e0 
00557062  push 0x40d91c 
00557067  push esi 
00557068  push eax 
00557069  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055706f  fld dword ptr [ebp - 0xf0] 
00557075  call dword ptr [0x5ea4c0] __vbaFpI2
0055707b  mov ecx, dword ptr [esi] 
0055707d  lea edx, [ebp - 0xf0] 
00557083  push edx 
00557084  sub esp, 0x10 
00557087  mov edx, esp 
00557089  mov dword ptr [ebp - 0x1c], eax 
0055708c  mov eax, 3 
00557091  mov dword ptr [edx], eax 
00557093  mov dword ptr [edx + 4], ebx 
00557096  mov dword ptr [ebp - 0xc4], eax 
0055709c  mov dword ptr [ebp - 0xcc], eax 
005570a2  mov eax, 1 
005570a7  mov dword ptr [edx + 8], eax 
005570aa  mov dword ptr [edx + 0xc], edi 
005570ad  mov edx, dword ptr [ebp - 0xcc] 
005570b3  sub esp, 0x10 
005570b6  mov eax, esp 
005570b8  mov dword ptr [eax], edx 
005570ba  mov edx, dword ptr [ebp - 0xc8] 
005570c0  mov dword ptr [eax + 4], edx 
005570c3  mov edx, dword ptr [ebp - 0xc4] 
005570c9  mov dword ptr [eax + 8], edx 
005570cc  mov edx, dword ptr [ebp - 0xc0] 
005570d2  push 0x43888000 
005570d7  push esi 
005570d8  mov dword ptr [eax + 0xc], edx 
005570db  call dword ptr [ecx + 0x2dc] 
005570e1  test eax, eax 
005570e3  jge 0x5570f7 
005570e5  push 0x2dc 
005570ea  push 0x40d91c 
005570ef  push esi 
005570f0  push eax 
005570f1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005570f7  fld dword ptr [ebp - 0xf0] 
005570fd  call dword ptr [0x5ea4c0] __vbaFpI2
00557103  mov ecx, dword ptr [esi] 
00557105  lea edx, [ebp - 0xf0] 
0055710b  push edx 
0055710c  sub esp, 0x10 
0055710f  mov edx, esp 
00557111  mov dword ptr [ebp - 0x38], eax 
00557114  mov eax, 3 
00557119  mov dword ptr [edx], eax 
0055711b  mov dword ptr [edx + 4], ebx 
0055711e  mov dword ptr [ebp - 0xc4], eax 
00557124  mov dword ptr [ebp - 0xcc], eax 
0055712a  mov dword ptr [ebp - 0xd4], 1 
00557134  mov eax, dword ptr [ebp - 0xd4] 
0055713a  mov dword ptr [edx + 8], eax 
0055713d  mov eax, dword ptr [ebp - 0xcc] 
00557143  mov dword ptr [edx + 0xc], edi 
00557146  sub esp, 0x10 
00557149  mov edx, esp 
0055714b  mov dword ptr [edx], eax 
0055714d  mov eax, dword ptr [ebp - 0xc8] 
00557153  mov dword ptr [edx + 4], eax 
00557156  mov eax, dword ptr [ebp - 0xc4] 
0055715c  mov dword ptr [edx + 8], eax 
0055715f  mov eax, dword ptr [ebp - 0xc0] 
00557165  push 0x43b38000 
0055716a  push esi 
0055716b  mov dword ptr [edx + 0xc], eax 
0055716e  call dword ptr [ecx + 0x2e0] 
00557174  test eax, eax 
00557176  jge 0x55718a 
00557178  push 0x2e0 
0055717d  push 0x40d91c 
00557182  push esi 
00557183  push eax 
00557184  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055718a  fld dword ptr [ebp - 0xf0] 
00557190  call dword ptr [0x5ea4c0] __vbaFpI2
00557196  jmp 0x5571a4 
00557198  mov edi, dword ptr [ebp - 0xd0] 
0055719e  mov ebx, dword ptr [ebp - 0xd8] 
005571a4  mov dx, word ptr [ebp - 0x1c] 
005571a8  mov cx, word ptr [ebp - 0x38] 
005571ac  mov word ptr [ebp - 0xc4], dx 
005571b3  mov word ptr [ebp - 0xe4], ax 
005571ba  sub esp, 0x10 
005571bd  mov edx, esp 
005571bf  mov eax, 2 
005571c4  mov dword ptr [edx], eax 
005571c6  mov dword ptr [ebp - 0xcc], eax 
005571cc  mov eax, dword ptr [ebp - 0xe8] 
005571d2  mov dword ptr [edx + 4], eax 
005571d5  mov eax, dword ptr [ebp - 0xe4] 
005571db  mov dword ptr [edx + 8], eax 
005571de  mov eax, dword ptr [ebp - 0xe0] 
005571e4  mov dword ptr [edx + 0xc], eax 
005571e7  sub esp, 0x10 
005571ea  mov edx, esp 
005571ec  mov eax, 2 
005571f1  mov dword ptr [edx], eax 
005571f3  mov dword ptr [edx + 4], ebx 
005571f6  mov word ptr [ebp - 0xd4], cx 
005571fd  mov eax, dword ptr [ebp - 0xd4] 
00557203  mov dword ptr [edx + 8], eax 
00557206  mov eax, dword ptr [ebp - 0xcc] 
0055720c  mov dword ptr [edx + 0xc], edi 
0055720f  sub esp, 0x10 
00557212  mov ecx, dword ptr [esi] 
00557214  mov edx, esp 
00557216  mov dword ptr [edx], eax 
00557218  mov eax, dword ptr [ebp - 0xc8] 
0055721e  mov dword ptr [edx + 4], eax 
00557221  mov eax, dword ptr [ebp - 0xc4] 
00557227  mov dword ptr [edx + 8], eax 
0055722a  mov eax, dword ptr [ebp - 0xc0] 
00557230  mov dword ptr [edx + 0xc], eax 
00557233  movsx edx, word ptr [ebp - 0x24] 
00557237  mov dword ptr [ebp - 0x184], edx 
0055723d  fild dword ptr [ebp - 0x184] 
00557243  fstp dword ptr [ebp - 0x188] 
00557249  mov eax, dword ptr [ebp - 0x188] 
0055724f  push eax 
00557250  push esi 
00557251  call dword ptr [ecx + 0x2a4] 
00557257  test eax, eax 
00557259  jge 0x55726d 
0055725b  push 0x2a4 
00557260  push 0x40d91c 
00557265  push esi 
00557266  push eax 
00557267  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055726d  push 0x40c8f8 
00557272  push esi 
00557273  call dword ptr [0x5ea4ec] __vbaCastObj
00557279  mov edi, dword ptr [0x5ea358] 
0055727f  push eax 
00557280  lea ecx, [ebp - 0x54] 
00557283  push ecx 
00557284  call edi 
00557286  lea edx, [ebp - 0x54] 
00557289  push edx 
0055728a  lea eax, [ebp - 0x7c] 
0055728d  push eax 
0055728e  call 0x5acab0 
00557293  lea ecx, [ebp - 0x54] 
00557296  call dword ptr [0x5ea514] __vbaFreeObj
0055729c  lea ecx, [ebp - 0x7c] 
0055729f  call dword ptr [0x5ea2d8] __vbaFreeVar
005572a5  mov eax, dword ptr [0x5e136c] 
005572aa  test eax, eax 
005572ac  jne 0x5572be 
005572ae  push 0x5e136c 
005572b3  push 0x40c8e8 
005572b8  call dword ptr [0x5ea460] __vbaNew2
005572be  mov ebx, dword ptr [0x5e136c] 
005572c4  xor ecx, ecx 
005572c6  mov cx, word ptr [0x5e0088] 
005572cd  push 0x40c8a4 
005572d2  mov dword ptr [ebp - 0xf4], ebx 
005572d8  push ecx 
005572d9  call dword ptr [0x5ea2b8] __vbaStrI2
005572df  mov edx, eax 
005572e1  lea ecx, [ebp - 0x4c] 
005572e4  call dword ptr [0x5ea4e8] __vbaStrMove
005572ea  push eax 
005572eb  call dword ptr [0x5ea318] __vbaStrCat
005572f1  mov dword ptr [ebp - 0x74], eax 
005572f4  lea edx, [ebp - 0x54] 
005572f7  push edx 
005572f8  lea eax, [ebp - 0x34] 
005572fb  mov dword ptr [ebp - 0x7c], 8 
00557302  mov ebx, dword ptr [ebx] 
00557304  push eax 
00557305  call dword ptr [0x5ea450] __vbaI2Var
0055730b  mov edx, dword ptr [ebp - 0x7c] 
0055730e  mov dword ptr [ebp - 0x18c], ebx 
00557314  mov ebx, dword ptr [ebp - 0xf4] 
0055731a  push eax 
0055731b  mov eax, dword ptr [ebp - 0x78] 
0055731e  sub esp, 0x10 
00557321  mov ecx, esp 
00557323  mov dword ptr [ecx], edx 
00557325  mov edx, dword ptr [ebp - 0x74] 
00557328  mov dword ptr [ecx + 4], eax 
0055732b  mov eax, dword ptr [ebp - 0x70] 
0055732e  mov dword ptr [ecx + 8], edx 
00557331  mov dword ptr [ecx + 0xc], eax 
00557334  mov ecx, dword ptr [ebp - 0x18c] 
0055733a  push ebx 
0055733b  call dword ptr [ecx + 0x34] 
0055733e  test eax, eax 
00557340  jge 0x557351 
00557342  push 0x34 
00557344  push 0x40c8d8 
00557349  push ebx 
0055734a  push eax 
0055734b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00557351  mov eax, dword ptr [ebp - 0x54] 
00557354  mov ebx, dword ptr [esi] 
00557356  push eax 
00557357  lea edx, [ebp - 0x58] 
0055735a  push edx 
0055735b  mov dword ptr [ebp - 0x54], 0 
00557362  call edi 
00557364  push eax 
00557365  push esi 
00557366  call dword ptr [ebx + 0x154] 
0055736c  test eax, eax 
0055736e  jge 0x557382 
00557370  push 0x154 
00557375  push 0x40d91c 
0055737a  push esi 
0055737b  push eax 
0055737c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00557382  lea ecx, [ebp - 0x4c] 
00557385  call dword ptr [0x5ea510] __vbaFreeStr
0055738b  lea ecx, [ebp - 0x58] 
0055738e  call dword ptr [0x5ea514] __vbaFreeObj
00557394  lea ecx, [ebp - 0x7c] 
00557397  call dword ptr [0x5ea2d8] __vbaFreeVar
0055739d  mov eax, dword ptr [0x5e136c] 
005573a2  test eax, eax 
005573a4  jne 0x5573b6 
005573a6  push 0x5e136c 
005573ab  push 0x40c8e8 
005573b0  call dword ptr [0x5ea460] __vbaNew2
005573b6  mov ebx, dword ptr [0x5e136c] 
005573bc  xor eax, eax 
005573be  mov ax, word ptr [0x5e0088] 
005573c4  push 0x40da48 
005573c9  mov dword ptr [ebp - 0xf4], ebx 
005573cf  push eax 
005573d0  call dword ptr [0x5ea2b8] __vbaStrI2
005573d6  mov edx, eax 
005573d8  lea ecx, [ebp - 0x4c] 
005573db  call dword ptr [0x5ea4e8] __vbaStrMove
005573e1  push eax 
005573e2  call dword ptr [0x5ea318] __vbaStrCat
005573e8  mov edx, eax 
005573ea  lea ecx, [ebp - 0x50] 
005573ed  call dword ptr [0x5ea4e8] __vbaStrMove
005573f3  push eax 
005573f4  push 0x40da54 
005573f9  call dword ptr [0x5ea318] __vbaStrCat
005573ff  lea ecx, [ebp - 0x54] 
00557402  push ecx 
00557403  lea edx, [ebp - 0x34] 
00557406  mov dword ptr [ebp - 0x74], eax 
00557409  mov dword ptr [ebp - 0x7c], 8 
00557410  mov ebx, dword ptr [ebx] 
00557412  push edx 
00557413  call dword ptr [0x5ea450] __vbaI2Var
00557419  mov ecx, dword ptr [ebp - 0x7c] 
0055741c  mov edx, dword ptr [ebp - 0x78] 
0055741f  mov dword ptr [ebp - 0x190], ebx 
00557425  mov ebx, dword ptr [ebp - 0xf4] 
0055742b  push eax 
0055742c  sub esp, 0x10 
0055742f  mov eax, esp 
00557431  mov dword ptr [eax], ecx 
00557433  mov ecx, dword ptr [ebp - 0x74] 
00557436  mov dword ptr [eax + 4], edx 
00557439  mov edx, dword ptr [ebp - 0x70] 
0055743c  mov dword ptr [eax + 8], ecx 
0055743f  mov dword ptr [eax + 0xc], edx 
00557442  mov eax, dword ptr [ebp - 0x190] 
00557448  push ebx 
00557449  call dword ptr [eax + 0x34] 
0055744c  test eax, eax 
0055744e  jge 0x55745f 
00557450  push 0x34 
00557452  push 0x40c8d8 
00557457  push ebx 
00557458  push eax 
00557459  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055745f  mov ecx, dword ptr [esi] 
00557461  push 0x40c928 
00557466  push 0 
00557468  push 4 
0055746a  push esi 
0055746b  call dword ptr [ecx + 0x314] 
00557471  push eax 
00557472  lea edx, [ebp - 0x58] 
00557475  push edx 
00557476  call edi 
00557478  push eax 
00557479  lea eax, [ebp - 0x8c] 
0055747f  push eax 
00557480  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00557486  add esp, 0x10 
00557489  push eax 
0055748a  call dword ptr [0x5ea3d4] __vbaCastObjVar
00557490  push eax 
00557491  lea ecx, [ebp - 0x5c] 
00557494  push ecx 
00557495  call edi 
00557497  mov ebx, eax 
00557499  mov eax, dword ptr [ebp - 0x54] 
0055749c  mov dword ptr [ebp - 0xb4], eax 
005574a2  lea eax, [ebp - 0x60] 
005574a5  push eax 
005574a6  lea ecx, [ebp - 0xbc] 
005574ac  push ecx 
005574ad  lea eax, [ebp - 0xac] 
005574b3  push eax 
005574b4  lea ecx, [ebp - 0x9c] 
005574ba  push ecx 
005574bb  mov dword ptr [ebp - 0x54], 0 
005574c2  mov dword ptr [ebp - 0xbc], 9 
005574cc  mov dword ptr [ebp - 0xa4], 0x80020004 
005574d6  mov dword ptr [ebp - 0xac], 0xa 
005574e0  mov dword ptr [ebp - 0x94], 1 
005574ea  mov dword ptr [ebp - 0x9c], 2 
005574f4  mov edx, dword ptr [ebx] 
005574f6  push ebx 
005574f7  call dword ptr [edx + 0x2c] 
005574fa  test eax, eax 
005574fc  jge 0x55750d 
005574fe  push 0x2c 
00557500  push 0x40c928 
00557505  push ebx 
00557506  push eax 
00557507  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055750d  mov eax, dword ptr [ebp - 0x60] 
00557510  push eax 
00557511  lea edx, [ebp - 0x48] 
00557514  push edx 
00557515  mov dword ptr [ebp - 0x60], 0 
0055751c  call dword ptr [0x5ea478] __vbaVarSetObj
00557522  lea eax, [ebp - 0x50] 
00557525  push eax 
00557526  lea ecx, [ebp - 0x4c] 
00557529  push ecx 
0055752a  push 2 
0055752c  call dword ptr [0x5ea484] __vbaFreeStrList
00557532  add esp, 0xc 
00557535  lea edx, [ebp - 0x5c] 
00557538  push edx 
00557539  lea eax, [ebp - 0x58] 
0055753c  push eax 
0055753d  push 2 
0055753f  call dword ptr [0x5ea300] __vbaFreeObjList
00557545  add esp, 0xc 
00557548  lea ecx, [ebp - 0xbc] 
0055754e  push ecx 
0055754f  lea edx, [ebp - 0xac] 
00557555  push edx 
00557556  lea eax, [ebp - 0x9c] 
0055755c  push eax 
0055755d  lea ecx, [ebp - 0x8c] 
00557563  push ecx 
00557564  lea edx, [ebp - 0x7c] 
00557567  push edx 
00557568  push 5 
0055756a  call dword ptr [0x5ea2f0] __vbaFreeVarList
00557570  mov eax, dword ptr [0x5e136c] 
00557575  add esp, 0x18 
00557578  test eax, eax 
0055757a  jne 0x55758c 
0055757c  push 0x5e136c 
00557581  push 0x40c8e8 
00557586  call dword ptr [0x5ea460] __vbaNew2
0055758c  mov ebx, dword ptr [0x5e136c] 
00557592  xor eax, eax 
00557594  mov ax, word ptr [0x5e0088] 
0055759a  push 0x40da48 
0055759f  mov dword ptr [ebp - 0xf4], ebx 
005575a5  push eax 
005575a6  call dword ptr [0x5ea2b8] __vbaStrI2
005575ac  mov edx, eax 
005575ae  lea ecx, [ebp - 0x4c] 
005575b1  call dword ptr [0x5ea4e8] __vbaStrMove
005575b7  push eax 
005575b8  call dword ptr [0x5ea318] __vbaStrCat
005575be  mov edx, eax 
005575c0  lea ecx, [ebp - 0x50] 
005575c3  call dword ptr [0x5ea4e8] __vbaStrMove
005575c9  push eax 
005575ca  push 0x40da6c 
005575cf  call dword ptr [0x5ea318] __vbaStrCat
005575d5  lea ecx, [ebp - 0x54] 
005575d8  push ecx 
005575d9  lea edx, [ebp - 0x34] 
005575dc  mov dword ptr [ebp - 0x74], eax 
005575df  mov dword ptr [ebp - 0x7c], 8 
005575e6  mov ebx, dword ptr [ebx] 
005575e8  push edx 
005575e9  call dword ptr [0x5ea450] __vbaI2Var
005575ef  mov ecx, dword ptr [ebp - 0x7c] 
005575f2  mov edx, dword ptr [ebp - 0x78] 
005575f5  mov dword ptr [ebp - 0x194], ebx 
005575fb  mov ebx, dword ptr [ebp - 0xf4] 
00557601  push eax 
00557602  sub esp, 0x10 
00557605  mov eax, esp 
00557607  mov dword ptr [eax], ecx 
00557609  mov ecx, dword ptr [ebp - 0x74] 
0055760c  mov dword ptr [eax + 4], edx 
0055760f  mov edx, dword ptr [ebp - 0x70] 
00557612  mov dword ptr [eax + 8], ecx 
00557615  mov dword ptr [eax + 0xc], edx 
00557618  mov eax, dword ptr [ebp - 0x194] 
0055761e  push ebx 
0055761f  call dword ptr [eax + 0x34] 
00557622  test eax, eax 
00557624  jge 0x557635 
00557626  push 0x34 
00557628  push 0x40c8d8 
0055762d  push ebx 
0055762e  push eax 
0055762f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00557635  mov ecx, dword ptr [esi] 
00557637  push 0x40c928 
0055763c  push 0 
0055763e  push 4 
00557640  push esi 
00557641  call dword ptr [ecx + 0x314] 
00557647  push eax 
00557648  lea edx, [ebp - 0x58] 
0055764b  push edx 
0055764c  call edi 
0055764e  push eax 
0055764f  lea eax, [ebp - 0x8c] 
00557655  push eax 
00557656  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055765c  add esp, 0x10 
0055765f  push eax 
00557660  call dword ptr [0x5ea3d4] __vbaCastObjVar
00557666  push eax 
00557667  lea ecx, [ebp - 0x5c] 
0055766a  push ecx 
0055766b  call edi 
0055766d  mov ebx, eax 
0055766f  mov eax, dword ptr [ebp - 0x54] 
00557672  mov dword ptr [ebp - 0xb4], eax 
00557678  mov eax, 2 
0055767d  mov dword ptr [ebp - 0x94], eax 
00557683  mov dword ptr [ebp - 0x9c], eax 
00557689  lea eax, [ebp - 0x60] 
0055768c  push eax 
0055768d  lea ecx, [ebp - 0xbc] 
00557693  push ecx 
00557694  lea eax, [ebp - 0xac] 
0055769a  push eax 
0055769b  lea ecx, [ebp - 0x9c] 
005576a1  push ecx 
005576a2  mov dword ptr [ebp - 0x54], 0 
005576a9  mov dword ptr [ebp - 0xbc], 9 
005576b3  mov dword ptr [ebp - 0xa4], 0x80020004 
005576bd  mov dword ptr [ebp - 0xac], 0xa 
005576c7  mov edx, dword ptr [ebx] 
005576c9  push ebx 
005576ca  call dword ptr [edx + 0x2c] 
005576cd  test eax, eax 
005576cf  jge 0x5576e0 
005576d1  push 0x2c 
005576d3  push 0x40c928 
005576d8  push ebx 
005576d9  push eax 
005576da  call dword ptr [0x5ea324] __vbaHresultCheckObj
005576e0  mov eax, dword ptr [ebp - 0x60] 
005576e3  push eax 
005576e4  lea edx, [ebp - 0x48] 
005576e7  push edx 
005576e8  mov dword ptr [ebp - 0x60], 0 
005576ef  call dword ptr [0x5ea478] __vbaVarSetObj
005576f5  lea eax, [ebp - 0x50] 
005576f8  push eax 
005576f9  lea ecx, [ebp - 0x4c] 
005576fc  push ecx 
005576fd  push 2 
005576ff  call dword ptr [0x5ea484] __vbaFreeStrList
00557705  add esp, 0xc 
00557708  lea edx, [ebp - 0x5c] 
0055770b  push edx 
0055770c  lea eax, [ebp - 0x58] 
0055770f  push eax 
00557710  push 2 
00557712  call dword ptr [0x5ea300] __vbaFreeObjList
00557718  add esp, 0xc 
0055771b  lea ecx, [ebp - 0xbc] 
00557721  push ecx 
00557722  lea edx, [ebp - 0xac] 
00557728  push edx 
00557729  lea eax, [ebp - 0x9c] 
0055772f  push eax 
00557730  lea ecx, [ebp - 0x8c] 
00557736  push ecx 
00557737  lea edx, [ebp - 0x7c] 
0055773a  push edx 
0055773b  push 5 
0055773d  call dword ptr [0x5ea2f0] __vbaFreeVarList
00557743  mov eax, dword ptr [0x5e136c] 
00557748  add esp, 0x18 
0055774b  test eax, eax 
0055774d  jne 0x55775f 
0055774f  push 0x5e136c 
00557754  push 0x40c8e8 
00557759  call dword ptr [0x5ea460] __vbaNew2
0055775f  mov ebx, dword ptr [0x5e136c] 
00557765  xor eax, eax 
00557767  mov ax, word ptr [0x5e0088] 
0055776d  push 0x40da48 
00557772  mov dword ptr [ebp - 0xf4], ebx 
00557778  push eax 
00557779  call dword ptr [0x5ea2b8] __vbaStrI2
0055777f  mov edx, eax 
00557781  lea ecx, [ebp - 0x4c] 
00557784  call dword ptr [0x5ea4e8] __vbaStrMove
0055778a  push eax 
0055778b  call dword ptr [0x5ea318] __vbaStrCat
00557791  mov edx, eax 
00557793  lea ecx, [ebp - 0x50] 
00557796  call dword ptr [0x5ea4e8] __vbaStrMove
0055779c  push eax 
0055779d  push 0x40da84 
005577a2  call dword ptr [0x5ea318] __vbaStrCat
005577a8  lea ecx, [ebp - 0x54] 
005577ab  push ecx 
005577ac  lea edx, [ebp - 0x34] 
005577af  mov dword ptr [ebp - 0x74], eax 
005577b2  mov dword ptr [ebp - 0x7c], 8 
005577b9  mov ebx, dword ptr [ebx] 
005577bb  push edx 
005577bc  call dword ptr [0x5ea450] __vbaI2Var
005577c2  mov ecx, dword ptr [ebp - 0x7c] 
005577c5  mov edx, dword ptr [ebp - 0x78] 
005577c8  mov dword ptr [ebp - 0x198], ebx 
005577ce  mov ebx, dword ptr [ebp - 0xf4] 
005577d4  push eax 
005577d5  sub esp, 0x10 
005577d8  mov eax, esp 
005577da  mov dword ptr [eax], ecx 
005577dc  mov ecx, dword ptr [ebp - 0x74] 
005577df  mov dword ptr [eax + 4], edx 
005577e2  mov edx, dword ptr [ebp - 0x70] 
005577e5  mov dword ptr [eax + 8], ecx 
005577e8  mov dword ptr [eax + 0xc], edx 
005577eb  mov eax, dword ptr [ebp - 0x198] 
005577f1  push ebx 
005577f2  call dword ptr [eax + 0x34] 
005577f5  test eax, eax 
005577f7  jge 0x557808 
005577f9  push 0x34 
005577fb  push 0x40c8d8 
00557800  push ebx 
00557801  push eax 
00557802  call dword ptr [0x5ea324] __vbaHresultCheckObj
00557808  mov ecx, dword ptr [esi] 
0055780a  push 0x40c928 
0055780f  push 0 
00557811  push 4 
00557813  push esi 
00557814  call dword ptr [ecx + 0x314] 
0055781a  push eax 
0055781b  lea edx, [ebp - 0x58] 
0055781e  push edx 
0055781f  call edi 
00557821  push eax 
00557822  lea eax, [ebp - 0x8c] 
00557828  push eax 
00557829  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055782f  add esp, 0x10 
00557832  push eax 
00557833  call dword ptr [0x5ea3d4] __vbaCastObjVar
00557839  push eax 
0055783a  lea ecx, [ebp - 0x5c] 
0055783d  push ecx 
0055783e  call edi 
00557840  mov ebx, eax 
00557842  mov eax, dword ptr [ebp - 0x54] 
00557845  mov dword ptr [ebp - 0xb4], eax 
0055784b  lea eax, [ebp - 0x60] 
0055784e  push eax 
0055784f  lea ecx, [ebp - 0xbc] 
00557855  push ecx 
00557856  lea eax, [ebp - 0xac] 
0055785c  push eax 
0055785d  lea ecx, [ebp - 0x9c] 
00557863  push ecx 
00557864  mov dword ptr [ebp - 0x54], 0 
0055786b  mov dword ptr [ebp - 0xbc], 9 
00557875  mov dword ptr [ebp - 0xa4], 0x80020004 
0055787f  mov dword ptr [ebp - 0xac], 0xa 
00557889  mov dword ptr [ebp - 0x94], 3 
00557893  mov dword ptr [ebp - 0x9c], 2 
0055789d  mov edx, dword ptr [ebx] 
0055789f  push ebx 
005578a0  call dword ptr [edx + 0x2c] 
005578a3  test eax, eax 
005578a5  jge 0x5578b6 
005578a7  push 0x2c 
005578a9  push 0x40c928 
005578ae  push ebx 
005578af  push eax 
005578b0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005578b6  mov eax, dword ptr [ebp - 0x60] 
005578b9  push eax 
005578ba  lea edx, [ebp - 0x48] 
005578bd  push edx 
005578be  mov dword ptr [ebp - 0x60], 0 
005578c5  call dword ptr [0x5ea478] __vbaVarSetObj
005578cb  lea eax, [ebp - 0x50] 
005578ce  push eax 
005578cf  lea ecx, [ebp - 0x4c] 
005578d2  push ecx 
005578d3  push 2 
005578d5  call dword ptr [0x5ea484] __vbaFreeStrList
005578db  add esp, 0xc 
005578de  lea edx, [ebp - 0x5c] 
005578e1  push edx 
005578e2  lea eax, [ebp - 0x58] 
005578e5  push eax 
005578e6  push 2 
005578e8  call dword ptr [0x5ea300] __vbaFreeObjList
005578ee  add esp, 0xc 
005578f1  lea ecx, [ebp - 0xbc] 
005578f7  push ecx 
005578f8  lea edx, [ebp - 0xac] 
005578fe  push edx 
005578ff  lea eax, [ebp - 0x9c] 
00557905  push eax 
00557906  lea ecx, [ebp - 0x8c] 
0055790c  push ecx 
0055790d  lea edx, [ebp - 0x7c] 
00557910  push edx 
00557911  push 5 
00557913  call dword ptr [0x5ea2f0] __vbaFreeVarList
00557919  mov eax, dword ptr [0x5e136c] 
0055791e  add esp, 0x18 
00557921  test eax, eax 
00557923  jne 0x557935 
00557925  push 0x5e136c 
0055792a  push 0x40c8e8 
0055792f  call dword ptr [0x5ea460] __vbaNew2
00557935  mov ebx, dword ptr [0x5e136c] 
0055793b  xor eax, eax 
0055793d  mov ax, word ptr [0x5e0088] 
00557943  push 0x40da48 
00557948  mov dword ptr [ebp - 0xf4], ebx 
0055794e  push eax 
0055794f  call dword ptr [0x5ea2b8] __vbaStrI2
00557955  mov edx, eax 
00557957  lea ecx, [ebp - 0x4c] 
0055795a  call dword ptr [0x5ea4e8] __vbaStrMove
00557960  push eax 
00557961  call dword ptr [0x5ea318] __vbaStrCat
00557967  mov edx, eax 
00557969  lea ecx, [ebp - 0x50] 
0055796c  call dword ptr [0x5ea4e8] __vbaStrMove
00557972  push eax 
00557973  push 0x40daa0 
00557978  call dword ptr [0x5ea318] __vbaStrCat
0055797e  lea ecx, [ebp - 0x54] 
00557981  push ecx 
00557982  lea edx, [ebp - 0x34] 
00557985  mov dword ptr [ebp - 0x74], eax 
00557988  mov dword ptr [ebp - 0x7c], 8 
0055798f  mov ebx, dword ptr [ebx] 
00557991  push edx 
00557992  call dword ptr [0x5ea450] __vbaI2Var
00557998  mov ecx, dword ptr [ebp - 0x7c] 
0055799b  mov edx, dword ptr [ebp - 0x78] 
0055799e  mov dword ptr [ebp - 0x19c], ebx 
005579a4  mov ebx, dword ptr [ebp - 0xf4] 
005579aa  push eax 
005579ab  sub esp, 0x10 
005579ae  mov eax, esp 
005579b0  mov dword ptr [eax], ecx 
005579b2  mov ecx, dword ptr [ebp - 0x74] 
005579b5  mov dword ptr [eax + 4], edx 
005579b8  mov edx, dword ptr [ebp - 0x70] 
005579bb  mov dword ptr [eax + 8], ecx 
005579be  mov dword ptr [eax + 0xc], edx 
005579c1  mov eax, dword ptr [ebp - 0x19c] 
005579c7  push ebx 
005579c8  call dword ptr [eax + 0x34] 
005579cb  test eax, eax 
005579cd  jge 0x5579de 
005579cf  push 0x34 
005579d1  push 0x40c8d8 
005579d6  push ebx 
005579d7  push eax 
005579d8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005579de  mov ecx, dword ptr [esi] 
005579e0  push 0x40c928 
005579e5  push 0 
005579e7  push 4 
005579e9  push esi 
005579ea  call dword ptr [ecx + 0x314] 
005579f0  push eax 
005579f1  lea edx, [ebp - 0x58] 
005579f4  push edx 
005579f5  call edi 
005579f7  push eax 
005579f8  lea eax, [ebp - 0x8c] 
005579fe  push eax 
005579ff  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00557a05  add esp, 0x10 
00557a08  push eax 
00557a09  call dword ptr [0x5ea3d4] __vbaCastObjVar
00557a0f  push eax 
00557a10  lea ecx, [ebp - 0x5c] 
00557a13  push ecx 
00557a14  call edi 
00557a16  mov ebx, eax 
00557a18  mov eax, dword ptr [ebp - 0x54] 
00557a1b  mov dword ptr [ebp - 0xb4], eax 
00557a21  lea eax, [ebp - 0x60] 
00557a24  push eax 
00557a25  lea ecx, [ebp - 0xbc] 
00557a2b  push ecx 
00557a2c  lea eax, [ebp - 0xac] 
00557a32  push eax 
00557a33  lea ecx, [ebp - 0x9c] 
00557a39  push ecx 
00557a3a  mov dword ptr [ebp - 0x54], 0 
00557a41  mov dword ptr [ebp - 0xbc], 9 
00557a4b  mov dword ptr [ebp - 0xa4], 0x80020004 
00557a55  mov dword ptr [ebp - 0xac], 0xa 
00557a5f  mov dword ptr [ebp - 0x94], 4 
00557a69  mov dword ptr [ebp - 0x9c], 2 
00557a73  mov edx, dword ptr [ebx] 
00557a75  push ebx 
00557a76  call dword ptr [edx + 0x2c] 
00557a79  test eax, eax 
00557a7b  jge 0x557a8c 
00557a7d  push 0x2c 
00557a7f  push 0x40c928 
00557a84  push ebx 
00557a85  push eax 
00557a86  call dword ptr [0x5ea324] __vbaHresultCheckObj
00557a8c  mov eax, dword ptr [ebp - 0x60] 
00557a8f  push eax 
00557a90  lea edx, [ebp - 0x48] 
00557a93  push edx 
00557a94  mov dword ptr [ebp - 0x60], 0 
00557a9b  call dword ptr [0x5ea478] __vbaVarSetObj
00557aa1  lea eax, [ebp - 0x50] 
00557aa4  push eax 
00557aa5  lea ecx, [ebp - 0x4c] 
00557aa8  push ecx 
00557aa9  push 2 
00557aab  call dword ptr [0x5ea484] __vbaFreeStrList
00557ab1  add esp, 0xc 
00557ab4  lea edx, [ebp - 0x5c] 
00557ab7  push edx 
00557ab8  lea eax, [ebp - 0x58] 
00557abb  push eax 
00557abc  push 2 
00557abe  call dword ptr [0x5ea300] __vbaFreeObjList
00557ac4  add esp, 0xc 
00557ac7  lea ecx, [ebp - 0xbc] 
00557acd  push ecx 
00557ace  lea edx, [ebp - 0xac] 
00557ad4  push edx 
00557ad5  lea eax, [ebp - 0x9c] 
00557adb  push eax 
00557adc  lea ecx, [ebp - 0x8c] 
00557ae2  push ecx 
00557ae3  lea edx, [ebp - 0x7c] 
00557ae6  push edx 
00557ae7  push 5 
00557ae9  call dword ptr [0x5ea2f0] __vbaFreeVarList
00557aef  mov eax, dword ptr [0x5e136c] 
00557af4  add esp, 0x18 
00557af7  test eax, eax 
00557af9  jne 0x557b0b 
00557afb  push 0x5e136c 
00557b00  push 0x40c8e8 
00557b05  call dword ptr [0x5ea460] __vbaNew2
00557b0b  mov ebx, dword ptr [0x5e136c] 
00557b11  xor eax, eax 
00557b13  mov ax, word ptr [0x5e0088] 
00557b19  push 0x40c93c 
00557b1e  mov dword ptr [ebp - 0xf4], ebx 
00557b24  push eax 
00557b25  call dword ptr [0x5ea2b8] __vbaStrI2
00557b2b  mov edx, eax 
00557b2d  lea ecx, [ebp - 0x4c] 
00557b30  call dword ptr [0x5ea4e8] __vbaStrMove
00557b36  push eax 
00557b37  call dword ptr [0x5ea318] __vbaStrCat
00557b3d  mov edx, eax 
00557b3f  lea ecx, [ebp - 0x50] 
00557b42  call dword ptr [0x5ea4e8] __vbaStrMove
00557b48  push eax 
00557b49  push 0x40c94c 
00557b4e  call dword ptr [0x5ea318] __vbaStrCat
00557b54  lea ecx, [ebp - 0x54] 
00557b57  push ecx 
00557b58  lea edx, [ebp - 0x34] 
00557b5b  mov dword ptr [ebp - 0x74], eax 
00557b5e  mov dword ptr [ebp - 0x7c], 8 
00557b65  mov ebx, dword ptr [ebx] 
00557b67  push edx 
00557b68  call dword ptr [0x5ea450] __vbaI2Var
00557b6e  mov ecx, dword ptr [ebp - 0x7c] 
00557b71  mov edx, dword ptr [ebp - 0x78] 
00557b74  mov dword ptr [ebp - 0x1a0], ebx 
00557b7a  mov ebx, dword ptr [ebp - 0xf4] 
00557b80  push eax 
00557b81  sub esp, 0x10 
00557b84  mov eax, esp 
00557b86  mov dword ptr [eax], ecx 
00557b88  mov ecx, dword ptr [ebp - 0x74] 
00557b8b  mov dword ptr [eax + 4], edx 
00557b8e  mov edx, dword ptr [ebp - 0x70] 
00557b91  mov dword ptr [eax + 8], ecx 
00557b94  mov dword ptr [eax + 0xc], edx 
00557b97  mov eax, dword ptr [ebp - 0x1a0] 
00557b9d  push ebx 
00557b9e  call dword ptr [eax + 0x34] 
00557ba1  test eax, eax 
00557ba3  jge 0x557bb4 
00557ba5  push 0x34 
00557ba7  push 0x40c8d8 
00557bac  push ebx 
00557bad  push eax 
00557bae  call dword ptr [0x5ea324] __vbaHresultCheckObj
00557bb4  mov ecx, dword ptr [esi] 
00557bb6  push 0x40c928 
00557bbb  push 0 
00557bbd  push 4 
00557bbf  push esi 
00557bc0  call dword ptr [ecx + 0x314] 
00557bc6  push eax 
00557bc7  lea edx, [ebp - 0x58] 
00557bca  push edx 
00557bcb  call edi 
00557bcd  push eax 
00557bce  lea eax, [ebp - 0x8c] 
00557bd4  push eax 
00557bd5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00557bdb  add esp, 0x10 
00557bde  push eax 
00557bdf  call dword ptr [0x5ea3d4] __vbaCastObjVar
00557be5  push eax 
00557be6  lea ecx, [ebp - 0x5c] 
00557be9  push ecx 
00557bea  call edi 
00557bec  mov ebx, eax 
00557bee  mov eax, dword ptr [ebp - 0x54] 
00557bf1  mov dword ptr [ebp - 0xb4], eax 
00557bf7  lea eax, [ebp - 0x60] 
00557bfa  push eax 
00557bfb  lea ecx, [ebp - 0xbc] 
00557c01  push ecx 
00557c02  lea eax, [ebp - 0xac] 
00557c08  push eax 
00557c09  lea ecx, [ebp - 0x9c] 
00557c0f  push ecx 
00557c10  mov dword ptr [ebp - 0x54], 0 
00557c17  mov dword ptr [ebp - 0xbc], 9 
00557c21  mov dword ptr [ebp - 0xa4], 0x80020004 
00557c2b  mov dword ptr [ebp - 0xac], 0xa 
00557c35  mov dword ptr [ebp - 0x94], 5 
00557c3f  mov dword ptr [ebp - 0x9c], 2 
00557c49  mov edx, dword ptr [ebx] 
00557c4b  push ebx 
00557c4c  call dword ptr [edx + 0x2c] 
00557c4f  test eax, eax 
00557c51  jge 0x557c62 
00557c53  push 0x2c 
00557c55  push 0x40c928 
00557c5a  push ebx 
00557c5b  push eax 
00557c5c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00557c62  mov eax, dword ptr [ebp - 0x60] 
00557c65  push eax 
00557c66  lea edx, [ebp - 0x48] 
00557c69  push edx 
00557c6a  mov dword ptr [ebp - 0x60], 0 
00557c71  call dword ptr [0x5ea478] __vbaVarSetObj
00557c77  lea eax, [ebp - 0x50] 
00557c7a  push eax 
00557c7b  lea ecx, [ebp - 0x4c] 
00557c7e  push ecx 
00557c7f  push 2 
00557c81  call dword ptr [0x5ea484] __vbaFreeStrList
00557c87  add esp, 0xc 
00557c8a  lea edx, [ebp - 0x5c] 
00557c8d  push edx 
00557c8e  lea eax, [ebp - 0x58] 
00557c91  push eax 
00557c92  push 2 
00557c94  call dword ptr [0x5ea300] __vbaFreeObjList
00557c9a  add esp, 0xc 
00557c9d  lea ecx, [ebp - 0xbc] 
00557ca3  push ecx 
00557ca4  lea edx, [ebp - 0xac] 
00557caa  push edx 
00557cab  lea eax, [ebp - 0x9c] 
00557cb1  push eax 
00557cb2  lea ecx, [ebp - 0x8c] 
00557cb8  push ecx 
00557cb9  lea edx, [ebp - 0x7c] 
00557cbc  push edx 
00557cbd  push 5 
00557cbf  call dword ptr [0x5ea2f0] __vbaFreeVarList
00557cc5  mov eax, dword ptr [0x5e136c] 
00557cca  add esp, 0x18 
00557ccd  test eax, eax 
00557ccf  jne 0x557ce1 
00557cd1  push 0x5e136c 
00557cd6  push 0x40c8e8 
00557cdb  call dword ptr [0x5ea460] __vbaNew2
00557ce1  mov ebx, dword ptr [0x5e136c] 
00557ce7  xor eax, eax 
00557ce9  mov ax, word ptr [0x5e0088] 
00557cef  push 0x40c93c 
00557cf4  mov dword ptr [ebp - 0xf4], ebx 
00557cfa  push eax 
00557cfb  call dword ptr [0x5ea2b8] __vbaStrI2
00557d01  mov edx, eax 
00557d03  lea ecx, [ebp - 0x4c] 
00557d06  call dword ptr [0x5ea4e8] __vbaStrMove
00557d0c  push eax 
00557d0d  call dword ptr [0x5ea318] __vbaStrCat
00557d13  mov edx, eax 
00557d15  lea ecx, [ebp - 0x50] 
00557d18  call dword ptr [0x5ea4e8] __vbaStrMove
00557d1e  push eax 
00557d1f  push 0x40c960 
00557d24  call dword ptr [0x5ea318] __vbaStrCat
00557d2a  lea ecx, [ebp - 0x54] 
00557d2d  push ecx 
00557d2e  lea edx, [ebp - 0x34] 
00557d31  mov dword ptr [ebp - 0x74], eax 
00557d34  mov dword ptr [ebp - 0x7c], 8 
00557d3b  mov ebx, dword ptr [ebx] 
00557d3d  push edx 
00557d3e  call dword ptr [0x5ea450] __vbaI2Var
00557d44  mov ecx, dword ptr [ebp - 0x7c] 
00557d47  mov edx, dword ptr [ebp - 0x78] 
00557d4a  mov dword ptr [ebp - 0x1a4], ebx 
00557d50  mov ebx, dword ptr [ebp - 0xf4] 
00557d56  push eax 
00557d57  sub esp, 0x10 
00557d5a  mov eax, esp 
00557d5c  mov dword ptr [eax], ecx 
00557d5e  mov ecx, dword ptr [ebp - 0x74] 
00557d61  mov dword ptr [eax + 4], edx 
00557d64  mov edx, dword ptr [ebp - 0x70] 
00557d67  mov dword ptr [eax + 8], ecx 
00557d6a  mov dword ptr [eax + 0xc], edx 
00557d6d  mov eax, dword ptr [ebp - 0x1a4] 
00557d73  push ebx 
00557d74  call dword ptr [eax + 0x34] 
00557d77  test eax, eax 
00557d79  jge 0x557d8a 
00557d7b  push 0x34 
00557d7d  push 0x40c8d8 
00557d82  push ebx 
00557d83  push eax 
00557d84  call dword ptr [0x5ea324] __vbaHresultCheckObj
00557d8a  mov ecx, dword ptr [esi] 
00557d8c  push 0x40c928 
00557d91  push 0 
00557d93  push 4 
00557d95  push esi 
00557d96  call dword ptr [ecx + 0x314] 
00557d9c  push eax 
00557d9d  lea edx, [ebp - 0x58] 
00557da0  push edx 
00557da1  call edi 
00557da3  push eax 
00557da4  lea eax, [ebp - 0x8c] 
00557daa  push eax 
00557dab  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00557db1  add esp, 0x10 
00557db4  push eax 
00557db5  call dword ptr [0x5ea3d4] __vbaCastObjVar
00557dbb  push eax 
00557dbc  lea ecx, [ebp - 0x5c] 
00557dbf  push ecx 
00557dc0  call edi 
00557dc2  mov ebx, eax 
00557dc4  mov eax, dword ptr [ebp - 0x54] 
00557dc7  mov dword ptr [ebp - 0xb4], eax 
00557dcd  lea eax, [ebp - 0x60] 
00557dd0  push eax 
00557dd1  lea ecx, [ebp - 0xbc] 
00557dd7  push ecx 
00557dd8  lea eax, [ebp - 0xac] 
00557dde  push eax 
00557ddf  lea ecx, [ebp - 0x9c] 
00557de5  push ecx 
00557de6  mov dword ptr [ebp - 0x54], 0 
00557ded  mov dword ptr [ebp - 0xbc], 9 
00557df7  mov dword ptr [ebp - 0xa4], 0x80020004 
00557e01  mov dword ptr [ebp - 0xac], 0xa 
00557e0b  mov dword ptr [ebp - 0x94], 6 
00557e15  mov dword ptr [ebp - 0x9c], 2 
00557e1f  mov edx, dword ptr [ebx] 
00557e21  push ebx 
00557e22  call dword ptr [edx + 0x2c] 
00557e25  test eax, eax 
00557e27  jge 0x557e38 
00557e29  push 0x2c 
00557e2b  push 0x40c928 
00557e30  push ebx 
00557e31  push eax 
00557e32  call dword ptr [0x5ea324] __vbaHresultCheckObj
00557e38  mov eax, dword ptr [ebp - 0x60] 
00557e3b  push eax 
00557e3c  lea edx, [ebp - 0x48] 
00557e3f  push edx 
00557e40  mov dword ptr [ebp - 0x60], 0 
00557e47  call dword ptr [0x5ea478] __vbaVarSetObj
00557e4d  lea eax, [ebp - 0x50] 
00557e50  push eax 
00557e51  lea ecx, [ebp - 0x4c] 
00557e54  push ecx 
00557e55  push 2 
00557e57  call dword ptr [0x5ea484] __vbaFreeStrList
00557e5d  add esp, 0xc 
00557e60  lea edx, [ebp - 0x5c] 
00557e63  push edx 
00557e64  lea eax, [ebp - 0x58] 
00557e67  push eax 
00557e68  push 2 
00557e6a  call dword ptr [0x5ea300] __vbaFreeObjList
00557e70  add esp, 0xc 
00557e73  lea ecx, [ebp - 0xbc] 
00557e79  push ecx 
00557e7a  lea edx, [ebp - 0xac] 
00557e80  push edx 
00557e81  lea eax, [ebp - 0x9c] 
00557e87  push eax 
00557e88  lea ecx, [ebp - 0x8c] 
00557e8e  push ecx 
00557e8f  lea edx, [ebp - 0x7c] 
00557e92  push edx 
00557e93  push 5 
00557e95  call dword ptr [0x5ea2f0] __vbaFreeVarList
00557e9b  mov eax, dword ptr [0x5e136c] 
00557ea0  add esp, 0x18 
00557ea3  test eax, eax 
00557ea5  jne 0x557eb7 
00557ea7  push 0x5e136c 
00557eac  push 0x40c8e8 
00557eb1  call dword ptr [0x5ea460] __vbaNew2
00557eb7  mov ebx, dword ptr [0x5e136c] 
00557ebd  xor eax, eax 
00557ebf  mov ax, word ptr [0x5e0088] 
00557ec5  push 0x40da48 
00557eca  mov dword ptr [ebp - 0xf4], ebx 
00557ed0  push eax 
00557ed1  call dword ptr [0x5ea2b8] __vbaStrI2
00557ed7  mov edx, eax 
00557ed9  lea ecx, [ebp - 0x4c] 
00557edc  call dword ptr [0x5ea4e8] __vbaStrMove
00557ee2  push eax 
00557ee3  call dword ptr [0x5ea318] __vbaStrCat
00557ee9  mov edx, eax 
00557eeb  lea ecx, [ebp - 0x50] 
00557eee  call dword ptr [0x5ea4e8] __vbaStrMove
00557ef4  push eax 
00557ef5  push 0x40dab8 
00557efa  call dword ptr [0x5ea318] __vbaStrCat
00557f00  lea ecx, [ebp - 0x54] 
00557f03  push ecx 
00557f04  lea edx, [ebp - 0x34] 
00557f07  mov dword ptr [ebp - 0x74], eax 
00557f0a  mov dword ptr [ebp - 0x7c], 8 
00557f11  mov ebx, dword ptr [ebx] 
00557f13  push edx 
00557f14  call dword ptr [0x5ea450] __vbaI2Var
00557f1a  mov ecx, dword ptr [ebp - 0x7c] 
00557f1d  mov edx, dword ptr [ebp - 0x78] 
00557f20  mov dword ptr [ebp - 0x1a8], ebx 
00557f26  mov ebx, dword ptr [ebp - 0xf4] 
00557f2c  push eax 
00557f2d  sub esp, 0x10 
00557f30  mov eax, esp 
00557f32  mov dword ptr [eax], ecx 
00557f34  mov ecx, dword ptr [ebp - 0x74] 
00557f37  mov dword ptr [eax + 4], edx 
00557f3a  mov edx, dword ptr [ebp - 0x70] 
00557f3d  mov dword ptr [eax + 8], ecx 
00557f40  mov dword ptr [eax + 0xc], edx 
00557f43  mov eax, dword ptr [ebp - 0x1a8] 
00557f49  push ebx 
00557f4a  call dword ptr [eax + 0x34] 
00557f4d  test eax, eax 
00557f4f  jge 0x557f60 
00557f51  push 0x34 
00557f53  push 0x40c8d8 
00557f58  push ebx 
00557f59  push eax 
00557f5a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00557f60  mov ecx, dword ptr [esi] 
00557f62  push 0x40c928 
00557f67  push 0 
00557f69  push 4 
00557f6b  push esi 
00557f6c  call dword ptr [ecx + 0x314] 
00557f72  push eax 
00557f73  lea edx, [ebp - 0x58] 
00557f76  push edx 
00557f77  call edi 
00557f79  push eax 
00557f7a  lea eax, [ebp - 0x8c] 
00557f80  push eax 
00557f81  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00557f87  add esp, 0x10 
00557f8a  push eax 
00557f8b  call dword ptr [0x5ea3d4] __vbaCastObjVar
00557f91  push eax 
00557f92  lea ecx, [ebp - 0x5c] 
00557f95  push ecx 
00557f96  call edi 
00557f98  mov ebx, eax 
00557f9a  mov eax, dword ptr [ebp - 0x54] 
00557f9d  mov dword ptr [ebp - 0xb4], eax 
00557fa3  lea eax, [ebp - 0x60] 
00557fa6  push eax 
00557fa7  lea ecx, [ebp - 0xbc] 
00557fad  push ecx 
00557fae  lea eax, [ebp - 0xac] 
00557fb4  push eax 
00557fb5  lea ecx, [ebp - 0x9c] 
00557fbb  push ecx 
00557fbc  mov dword ptr [ebp - 0x54], 0 
00557fc3  mov dword ptr [ebp - 0xbc], 9 
00557fcd  mov dword ptr [ebp - 0xa4], 0x80020004 
00557fd7  mov dword ptr [ebp - 0xac], 0xa 
00557fe1  mov dword ptr [ebp - 0x94], 7 
00557feb  mov dword ptr [ebp - 0x9c], 2 
00557ff5  mov edx, dword ptr [ebx] 
00557ff7  push ebx 
00557ff8  call dword ptr [edx + 0x2c] 
00557ffb  test eax, eax 
00557ffd  jge 0x55800e 
00557fff  push 0x2c 
00558001  push 0x40c928 
00558006  push ebx 
00558007  push eax 
00558008  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055800e  mov eax, dword ptr [ebp - 0x60] 
00558011  push eax 
00558012  lea edx, [ebp - 0x48] 
00558015  push edx 
00558016  mov dword ptr [ebp - 0x60], 0 
0055801d  call dword ptr [0x5ea478] __vbaVarSetObj
00558023  lea eax, [ebp - 0x50] 
00558026  push eax 
00558027  lea ecx, [ebp - 0x4c] 
0055802a  push ecx 
0055802b  push 2 
0055802d  call dword ptr [0x5ea484] __vbaFreeStrList
00558033  add esp, 0xc 
00558036  lea edx, [ebp - 0x5c] 
00558039  push edx 
0055803a  lea eax, [ebp - 0x58] 
0055803d  push eax 
0055803e  push 2 
00558040  call dword ptr [0x5ea300] __vbaFreeObjList
00558046  add esp, 0xc 
00558049  lea ecx, [ebp - 0xbc] 
0055804f  push ecx 
00558050  lea edx, [ebp - 0xac] 
00558056  push edx 
00558057  lea eax, [ebp - 0x9c] 
0055805d  push eax 
0055805e  lea ecx, [ebp - 0x8c] 
00558064  push ecx 
00558065  lea edx, [ebp - 0x7c] 
00558068  push edx 
00558069  push 5 
0055806b  call dword ptr [0x5ea2f0] __vbaFreeVarList
00558071  mov eax, dword ptr [esi] 
00558073  add esp, 0x18 
00558076  push esi 
00558077  call dword ptr [eax + 0x308] 
0055807d  push eax 
0055807e  lea ecx, [ebp - 0x5c] 
00558081  push ecx 
00558082  call edi 
00558084  mov dword ptr [ebp - 0xfc], eax 
0055808a  mov eax, dword ptr [0x5e136c] 
0055808f  test eax, eax 
00558091  jne 0x5580a3 
00558093  push 0x5e136c 
00558098  push 0x40c8e8 
0055809d  call dword ptr [0x5ea460] __vbaNew2
005580a3  mov ebx, dword ptr [0x5e136c] 
005580a9  xor edx, edx 
005580ab  mov dx, word ptr [0x5e0088] 
005580b2  push 0x40da48 
005580b7  mov dword ptr [ebp - 0xf4], ebx 
005580bd  push edx 
005580be  call dword ptr [0x5ea2b8] __vbaStrI2
005580c4  mov edx, eax 
005580c6  lea ecx, [ebp - 0x4c] 
005580c9  call dword ptr [0x5ea4e8] __vbaStrMove
005580cf  push eax 
005580d0  call dword ptr [0x5ea318] __vbaStrCat
005580d6  mov edx, eax 
005580d8  lea ecx, [ebp - 0x50] 
005580db  call dword ptr [0x5ea4e8] __vbaStrMove
005580e1  push eax 
005580e2  push 0x40dad0 
005580e7  call dword ptr [0x5ea318] __vbaStrCat
005580ed  mov dword ptr [ebp - 0x74], eax 
005580f0  lea eax, [ebp - 0x54] 
005580f3  push eax 
005580f4  lea ecx, [ebp - 0x34] 
005580f7  mov dword ptr [ebp - 0x7c], 8 
005580fe  mov ebx, dword ptr [ebx] 
00558100  push ecx 
00558101  call dword ptr [0x5ea450] __vbaI2Var
00558107  mov ecx, dword ptr [ebp - 0x78] 
0055810a  mov dword ptr [ebp - 0x1ac], ebx 
00558110  mov ebx, dword ptr [ebp - 0xf4] 
00558116  push eax 
00558117  mov eax, dword ptr [ebp - 0x7c] 
0055811a  sub esp, 0x10 
0055811d  mov edx, esp 
0055811f  mov dword ptr [edx], eax 
00558121  mov eax, dword ptr [ebp - 0x74] 
00558124  mov dword ptr [edx + 4], ecx 
00558127  mov ecx, dword ptr [ebp - 0x70] 
0055812a  mov dword ptr [edx + 8], eax 
0055812d  mov dword ptr [edx + 0xc], ecx 
00558130  mov edx, dword ptr [ebp - 0x1ac] 
00558136  push ebx 
00558137  call dword ptr [edx + 0x34] 
0055813a  test eax, eax 
0055813c  jge 0x55814d 
0055813e  push 0x34 
00558140  push 0x40c8d8 
00558145  push ebx 
00558146  push eax 
00558147  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055814d  mov eax, dword ptr [ebp - 0x54] 
00558150  mov ecx, dword ptr [ebp - 0xfc] 
00558156  push eax 
00558157  lea edx, [ebp - 0x58] 
0055815a  mov dword ptr [ebp - 0x54], 0 
00558161  mov ebx, dword ptr [ecx] 
00558163  push edx 
00558164  call edi 
00558166  push eax 
00558167  mov dword ptr [ebp - 0x1b0], ebx 
0055816d  mov ebx, dword ptr [ebp - 0xfc] 
00558173  mov eax, dword ptr [ebp - 0x1b0] 
00558179  push ebx 
0055817a  call dword ptr [eax + 0x64] 
0055817d  test eax, eax 
0055817f  jge 0x558190 
00558181  push 0x64 
00558183  push 0x40d8e0 
00558188  push ebx 
00558189  push eax 
0055818a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00558190  lea ecx, [ebp - 0x50] 
00558193  push ecx 
00558194  lea edx, [ebp - 0x4c] 
00558197  push edx 
00558198  push 2 
0055819a  call dword ptr [0x5ea484] __vbaFreeStrList
005581a0  add esp, 0xc 
005581a3  lea eax, [ebp - 0x5c] 
005581a6  push eax 
005581a7  lea ecx, [ebp - 0x58] 
005581aa  push ecx 
005581ab  push 2 
005581ad  call dword ptr [0x5ea300] __vbaFreeObjList
005581b3  add esp, 0xc 
005581b6  lea ecx, [ebp - 0x7c] 
005581b9  call dword ptr [0x5ea2d8] __vbaFreeVar
005581bf  mov edx, dword ptr [esi] 
005581c1  push esi 
005581c2  call dword ptr [edx + 0x304] 
005581c8  push eax 
005581c9  lea eax, [ebp - 0x64] 
005581cc  push eax 
005581cd  call edi 
005581cf  lea edx, [ebp - 0x68] 
005581d2  push edx 
005581d3  mov ebx, eax 
005581d5  mov ecx, dword ptr [ebx] 
005581d7  push 0 
005581d9  push ebx 
005581da  call dword ptr [ecx + 0x40] 
005581dd  test eax, eax 
005581df  jge 0x5581f0 
005581e1  push 0x40 
005581e3  push 0x40dadc 
005581e8  push ebx 
005581e9  push eax 
005581ea  call dword ptr [0x5ea324] __vbaHresultCheckObj
005581f0  mov eax, dword ptr [ebp - 0x68] 
005581f3  mov ecx, dword ptr [esi] 
005581f5  push 0x40c928 
005581fa  push 0 
005581fc  push 4 
005581fe  push esi 
005581ff  mov dword ptr [ebp - 0x10c], eax 
00558205  call dword ptr [ecx + 0x314] 
0055820b  push eax 
0055820c  lea edx, [ebp - 0x54] 
0055820f  push edx 
00558210  call edi 
00558212  push eax 
00558213  lea eax, [ebp - 0x7c] 
00558216  push eax 
00558217  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055821d  add esp, 0x10 
00558220  push eax 
00558221  call dword ptr [0x5ea3d4] __vbaCastObjVar
00558227  push eax 
00558228  lea ecx, [ebp - 0x58] 
0055822b  push ecx 
0055822c  call edi 
0055822e  mov ebx, eax 
00558230  lea eax, [ebp - 0x5c] 
00558233  push eax 
00558234  lea ecx, [ebp - 0x8c] 
0055823a  push ecx 
0055823b  mov dword ptr [ebp - 0x84], 1 
00558245  mov dword ptr [ebp - 0x8c], 2 
0055824f  mov edx, dword ptr [ebx] 
00558251  push ebx 
00558252  call dword ptr [edx + 0x24] 
00558255  test eax, eax 
00558257  jge 0x558268 
00558259  push 0x24 
0055825b  push 0x40c928 
00558260  push ebx 
00558261  push eax 
00558262  call dword ptr [0x5ea324] __vbaHresultCheckObj
00558268  mov eax, dword ptr [ebp - 0x5c] 
0055826b  mov edx, dword ptr [eax] 
0055826d  lea ecx, [ebp - 0x60] 
00558270  push ecx 
00558271  push eax 
00558272  mov ebx, eax 
00558274  call dword ptr [edx + 0x34] 
00558277  test eax, eax 
00558279  jge 0x55828a 
0055827b  push 0x34 
0055827d  push 0x40c970 
00558282  push ebx 
00558283  push eax 
00558284  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055828a  mov eax, dword ptr [ebp - 0x60] 
0055828d  mov edx, dword ptr [ebp - 0x10c] 
00558293  push eax 
00558294  lea eax, [ebp - 0x6c] 
00558297  mov dword ptr [ebp - 0x60], 0 
0055829e  mov ebx, dword ptr [edx] 
005582a0  push eax 
005582a1  call edi 
005582a3  mov dword ptr [ebp - 0x1b4], ebx 
005582a9  mov ebx, dword ptr [ebp - 0x10c] 
005582af  mov ecx, dword ptr [ebp - 0x1b4] 
005582b5  push eax 
005582b6  push ebx 
005582b7  call dword ptr [ecx + 0x64] 
005582ba  test eax, eax 
005582bc  jge 0x5582cd 
005582be  push 0x64 
005582c0  push 0x40d8e0 
005582c5  push ebx 
005582c6  push eax 
005582c7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005582cd  lea edx, [ebp - 0x68] 
005582d0  push edx 
005582d1  lea eax, [ebp - 0x6c] 
005582d4  push eax 
005582d5  lea ecx, [ebp - 0x64] 
005582d8  push ecx 
005582d9  lea edx, [ebp - 0x5c] 
005582dc  push edx 
005582dd  lea eax, [ebp - 0x58] 
005582e0  push eax 
005582e1  lea ecx, [ebp - 0x54] 
005582e4  push ecx 
005582e5  push 6 
005582e7  call dword ptr [0x5ea300] __vbaFreeObjList
005582ed  add esp, 0x1c 
005582f0  lea edx, [ebp - 0x8c] 
005582f6  push edx 
005582f7  lea eax, [ebp - 0x7c] 
005582fa  push eax 
005582fb  push 2 
005582fd  call dword ptr [0x5ea2f0] __vbaFreeVarList
00558303  mov ecx, dword ptr [esi] 
00558305  add esp, 0xc 
00558308  push esi 
00558309  call dword ptr [ecx + 0x304] 
0055830f  push eax 
00558310  lea edx, [ebp - 0x64] 
00558313  push edx 
00558314  call edi 
00558316  lea ecx, [ebp - 0x68] 
00558319  push ecx 
0055831a  mov ebx, eax 
0055831c  mov eax, dword ptr [ebx] 
0055831e  push 1 
00558320  push ebx 
00558321  call dword ptr [eax + 0x40] 
00558324  test eax, eax 
00558326  jge 0x558337 
00558328  push 0x40 
0055832a  push 0x40dadc 
0055832f  push ebx 
00558330  push eax 
00558331  call dword ptr [0x5ea324] __vbaHresultCheckObj
00558337  mov edx, dword ptr [ebp - 0x68] 
0055833a  mov eax, dword ptr [esi] 
0055833c  push 0x40c928 
00558341  push 0 
00558343  push 4 
00558345  push esi 
00558346  mov dword ptr [ebp - 0x10c], edx 
0055834c  call dword ptr [eax + 0x314] 
00558352  push eax 
00558353  lea ecx, [ebp - 0x54] 
00558356  push ecx 
00558357  call edi 
00558359  push eax 
0055835a  lea edx, [ebp - 0x7c] 
0055835d  push edx 
0055835e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00558364  add esp, 0x10 
00558367  push eax 
00558368  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055836e  push eax 
0055836f  lea eax, [ebp - 0x58] 
00558372  push eax 
00558373  call edi 
00558375  mov ebx, eax 
00558377  lea edx, [ebp - 0x5c] 
0055837a  push edx 
0055837b  lea eax, [ebp - 0x8c] 
00558381  push eax 
00558382  mov dword ptr [ebp - 0x84], 3 
0055838c  mov dword ptr [ebp - 0x8c], 2 
00558396  mov ecx, dword ptr [ebx] 
00558398  push ebx 
00558399  call dword ptr [ecx + 0x24] 
0055839c  test eax, eax 
0055839e  jge 0x5583af 
005583a0  push 0x24 
005583a2  push 0x40c928 
005583a7  push ebx 
005583a8  push eax 
005583a9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005583af  mov eax, dword ptr [ebp - 0x5c] 
005583b2  mov ecx, dword ptr [eax] 
005583b4  lea edx, [ebp - 0x60] 
005583b7  push edx 
005583b8  push eax 
005583b9  mov ebx, eax 
005583bb  call dword ptr [ecx + 0x34] 
005583be  test eax, eax 
005583c0  jge 0x5583d1 
005583c2  push 0x34 
005583c4  push 0x40c970 
005583c9  push ebx 
005583ca  push eax 
005583cb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005583d1  mov eax, dword ptr [ebp - 0x60] 
005583d4  mov ecx, dword ptr [ebp - 0x10c] 
005583da  push eax 
005583db  lea edx, [ebp - 0x6c] 
005583de  mov dword ptr [ebp - 0x60], 0 
005583e5  mov ebx, dword ptr [ecx] 
005583e7  push edx 
005583e8  call edi 
005583ea  push eax 
005583eb  mov dword ptr [ebp - 0x1b8], ebx 
005583f1  mov ebx, dword ptr [ebp - 0x10c] 
005583f7  mov eax, dword ptr [ebp - 0x1b8] 
005583fd  push ebx 
005583fe  call dword ptr [eax + 0x64] 
00558401  test eax, eax 
00558403  jge 0x558414 
00558405  push 0x64 
00558407  push 0x40d8e0 
0055840c  push ebx 
0055840d  push eax 
0055840e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00558414  lea ecx, [ebp - 0x68] 
00558417  push ecx 
00558418  lea edx, [ebp - 0x6c] 
0055841b  push edx 
0055841c  lea eax, [ebp - 0x64] 
0055841f  push eax 
00558420  lea ecx, [ebp - 0x5c] 
00558423  push ecx 
00558424  lea edx, [ebp - 0x58] 
00558427  push edx 
00558428  lea eax, [ebp - 0x54] 
0055842b  push eax 
0055842c  push 6 
0055842e  call dword ptr [0x5ea300] __vbaFreeObjList
00558434  add esp, 0x1c 
00558437  lea ecx, [ebp - 0x8c] 
0055843d  push ecx 
0055843e  lea edx, [ebp - 0x7c] 
00558441  push edx 
00558442  push 2 
00558444  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055844a  mov eax, dword ptr [esi] 
0055844c  add esp, 0xc 
0055844f  push esi 
00558450  call dword ptr [eax + 0x310] 
00558456  push eax 
00558457  lea ecx, [ebp - 0x68] 
0055845a  push ecx 
0055845b  call edi 
0055845d  mov edx, dword ptr [esi] 
0055845f  push 0x40c928 
00558464  push 0 
00558466  push 4 
00558468  push esi 
00558469  mov dword ptr [ebp - 0x104], eax 
0055846f  call dword ptr [edx + 0x314] 
00558475  push eax 
00558476  lea eax, [ebp - 0x54] 
00558479  push eax 
0055847a  call edi 
0055847c  push eax 
0055847d  lea ecx, [ebp - 0x7c] 
00558480  push ecx 
00558481  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00558487  add esp, 0x10 
0055848a  push eax 
0055848b  call dword ptr [0x5ea3d4] __vbaCastObjVar
00558491  push eax 
00558492  lea edx, [ebp - 0x58] 
00558495  push edx 
00558496  call edi 
00558498  lea ecx, [ebp - 0x5c] 
0055849b  push ecx 
0055849c  lea edx, [ebp - 0x8c] 
005584a2  mov ebx, eax 
005584a4  push edx 
005584a5  mov dword ptr [ebp - 0x84], 5 
005584af  mov dword ptr [ebp - 0x8c], 2 
005584b9  mov eax, dword ptr [ebx] 
005584bb  push ebx 
005584bc  call dword ptr [eax + 0x24] 
005584bf  test eax, eax 
005584c1  jge 0x5584d2 
005584c3  push 0x24 
005584c5  push 0x40c928 
005584ca  push ebx 
005584cb  push eax 
005584cc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005584d2  mov eax, dword ptr [ebp - 0x5c] 
005584d5  mov ecx, dword ptr [eax] 
005584d7  lea edx, [ebp - 0x60] 
005584da  push edx 
005584db  push eax 
005584dc  mov ebx, eax 
005584de  call dword ptr [ecx + 0x34] 
005584e1  test eax, eax 
005584e3  jge 0x5584f4 
005584e5  push 0x34 
005584e7  push 0x40c970 
005584ec  push ebx 
005584ed  push eax 
005584ee  call dword ptr [0x5ea324] __vbaHresultCheckObj
005584f4  mov eax, dword ptr [ebp - 0x60] 
005584f7  mov ecx, dword ptr [ebp - 0x104] 
005584fd  push eax 
005584fe  lea edx, [ebp - 0x64] 
00558501  mov dword ptr [ebp - 0x60], 0 
00558508  mov ebx, dword ptr [ecx] 
0055850a  push edx 
0055850b  call edi 
0055850d  push eax 
0055850e  mov dword ptr [ebp - 0x1bc], ebx 
00558514  mov ebx, dword ptr [ebp - 0x104] 
0055851a  mov eax, dword ptr [ebp - 0x1bc] 
00558520  push ebx 
00558521  call dword ptr [eax + 0x5c] 
00558524  test eax, eax 
00558526  jge 0x558537 
00558528  push 0x5c 
0055852a  push 0x40c980 
0055852f  push ebx 
00558530  push eax 
00558531  call dword ptr [0x5ea324] __vbaHresultCheckObj
00558537  lea ecx, [ebp - 0x68] 
0055853a  push ecx 
0055853b  lea edx, [ebp - 0x64] 
0055853e  push edx 
0055853f  lea eax, [ebp - 0x5c] 
00558542  push eax 
00558543  lea ecx, [ebp - 0x58] 
00558546  push ecx 
00558547  lea edx, [ebp - 0x54] 
0055854a  push edx 
0055854b  push 5 
0055854d  call dword ptr [0x5ea300] __vbaFreeObjList
00558553  add esp, 0x18 
00558556  lea eax, [ebp - 0x8c] 
0055855c  push eax 
0055855d  lea ecx, [ebp - 0x7c] 
00558560  push ecx 
00558561  push 2 
00558563  call dword ptr [0x5ea2f0] __vbaFreeVarList
00558569  mov edx, dword ptr [esi] 
0055856b  add esp, 0xc 
0055856e  push esi 
0055856f  call dword ptr [edx + 0x30c] 
00558575  push eax 
00558576  lea eax, [ebp - 0x68] 
00558579  push eax 
0055857a  call edi 
0055857c  mov ecx, dword ptr [esi] 
0055857e  push 0x40c928 
00558583  push 0 
00558585  push 4 
00558587  push esi 
00558588  mov ebx, eax 
0055858a  call dword ptr [ecx + 0x314] 
00558590  push eax 
00558591  lea edx, [ebp - 0x54] 
00558594  push edx 
00558595  call edi 
00558597  push eax 
00558598  lea eax, [ebp - 0x7c] 
0055859b  push eax 
0055859c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005585a2  add esp, 0x10 
005585a5  push eax 
005585a6  call dword ptr [0x5ea3d4] __vbaCastObjVar
005585ac  push eax 
005585ad  lea ecx, [ebp - 0x58] 
005585b0  push ecx 
005585b1  call edi 
005585b3  mov esi, eax 
005585b5  lea eax, [ebp - 0x5c] 
005585b8  push eax 
005585b9  lea ecx, [ebp - 0x8c] 
005585bf  push ecx 
005585c0  mov dword ptr [ebp - 0x84], 7 
005585ca  mov dword ptr [ebp - 0x8c], 2 
005585d4  mov edx, dword ptr [esi] 
005585d6  push esi 
005585d7  call dword ptr [edx + 0x24] 
005585da  test eax, eax 
005585dc  jge 0x5585ed 
005585de  push 0x24 
005585e0  push 0x40c928 
005585e5  push esi 
005585e6  push eax 
005585e7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005585ed  mov eax, dword ptr [ebp - 0x5c] 
005585f0  mov edx, dword ptr [eax] 
005585f2  lea ecx, [ebp - 0x60] 
005585f5  push ecx 
005585f6  push eax 
005585f7  mov esi, eax 
005585f9  call dword ptr [edx + 0x34] 
005585fc  test eax, eax 
005585fe  jge 0x55860f 
00558600  push 0x34 
00558602  push 0x40c970 
00558607  push esi 
00558608  push eax 
00558609  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055860f  mov eax, dword ptr [ebp - 0x60] 
00558612  push eax 
00558613  lea edx, [ebp - 0x64] 
00558616  mov dword ptr [ebp - 0x60], 0 
0055861d  mov esi, dword ptr [ebx] 
0055861f  push edx 
00558620  call edi 
00558622  push eax 
00558623  push ebx 
00558624  call dword ptr [esi + 0x64] 
00558627  test eax, eax 
00558629  jge 0x55863a 
0055862b  push 0x64 
0055862d  push 0x40d8e0 
00558632  push ebx 
00558633  push eax 
00558634  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055863a  lea eax, [ebp - 0x68] 
0055863d  push eax 
0055863e  lea ecx, [ebp - 0x64] 
00558641  push ecx 
00558642  lea edx, [ebp - 0x5c] 
00558645  push edx 
00558646  lea eax, [ebp - 0x58] 
00558649  push eax 
0055864a  lea ecx, [ebp - 0x54] 
0055864d  push ecx 
0055864e  push 5 
00558650  call dword ptr [0x5ea300] __vbaFreeObjList
00558656  add esp, 0x18 
00558659  lea edx, [ebp - 0x8c] 
0055865f  push edx 
00558660  lea eax, [ebp - 0x7c] 
00558663  push eax 
00558664  push 2 
00558666  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055866c  add esp, 0xc 
0055866f  mov dword ptr [ebp - 4], 0 
00558676  wait  
00558677  push 0x5586f5 
0055867c  jmp 0x5586e4 
0055867e  lea ecx, [ebp - 0x50] 
00558681  push ecx 
00558682  lea edx, [ebp - 0x4c] 
00558685  push edx 
00558686  push 2 
00558688  call dword ptr [0x5ea484] __vbaFreeStrList
0055868e  add esp, 0xc 
00558691  lea eax, [ebp - 0x6c] 
00558694  push eax 
00558695  lea ecx, [ebp - 0x68] 
00558698  push ecx 
00558699  lea edx, [ebp - 0x64] 
0055869c  push edx 
0055869d  lea eax, [ebp - 0x60] 
005586a0  push eax 
005586a1  lea ecx, [ebp - 0x5c] 
005586a4  push ecx 
005586a5  lea edx, [ebp - 0x58] 
005586a8  push edx 
005586a9  lea eax, [ebp - 0x54] 
005586ac  push eax 
005586ad  push 7 
005586af  call dword ptr [0x5ea300] __vbaFreeObjList
005586b5  add esp, 0x20 
005586b8  lea ecx, [ebp - 0xbc] 
005586be  push ecx 
005586bf  lea edx, [ebp - 0xac] 
005586c5  push edx 
005586c6  lea eax, [ebp - 0x9c] 
005586cc  push eax 
005586cd  lea ecx, [ebp - 0x8c] 
005586d3  push ecx 
005586d4  lea edx, [ebp - 0x7c] 
005586d7  push edx 
005586d8  push 5 
005586da  call dword ptr [0x5ea2f0] __vbaFreeVarList
005586e0  add esp, 0x18 
005586e3  ret  
005586e4  mov esi, dword ptr [0x5ea2d8] 
005586ea  lea ecx, [ebp - 0x34] 
005586ed  call esi 
005586ef  lea ecx, [ebp - 0x48] 
005586f2  jmp esi 
005586f4  ret  
005586f5  mov eax, dword ptr [ebp + 8] 
005586f8  mov ecx, dword ptr [eax] 
005586fa  push eax 
005586fb  call dword ptr [ecx + 8] 
005586fe  mov ecx, dword ptr [ebp - 0x14] 
00558701  mov eax, dword ptr [ebp - 4] 
00558704  pop edi 
00558705  pop esi 
00558706  mov dword ptr fs:[0], ecx 
0055870d  pop ebx 
0055870e  mov esp, ebp 
00558710  pop ebp 
00558711  ret 4 
00558714  call dword ptr [0x5ea458] __vbaErrorOverflow
0055871a  nop  
0055871b  nop  
0055871c  nop  
0055871d  nop  
0055871e  nop  
0055871f  nop  
