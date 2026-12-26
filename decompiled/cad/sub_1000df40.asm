1000df40  mov ax, word ptr [esp + 8]
1000df45  sub esp, 0x40
1000df48  test ax, ax
1000df4b  push esi
1000df4c  push edi
1000df4d  je 0x1000e063
1000df53  movsx eax, ax
1000df56  mov dword ptr [esp + 0x50], eax
1000df5a  mov eax, dword ptr [0x1003c9cc]
1000df5f  fild dword ptr [esp + 0x50]
1000df63  shl eax, 6
1000df66  add eax, 0x1003c9e0
1000df6b  mov ecx, 0x10
1000df70  fmul qword ptr [0x1001a160]
1000df76  lea edi, [esp + 8]
1000df7a  mov esi, eax
1000df7c  rep movsd dword ptr es:[edi], dword ptr [esi]
1000df7e  fld st(0)
1000df80  fsin 
1000df82  fxch st(1)
1000df84  fcos 
1000df86  fld dword ptr [esp + 8]
1000df8a  fld dword ptr [esp + 0x28]
1000df8e  fld dword ptr [esp + 8]
1000df92  fld dword ptr [esp + 0x28]
1000df96  fxch st(5)
1000df98  fstp dword ptr [esp + 0x50]
1000df9c  fxch st(1)
1000df9e  fmul dword ptr [esp + 0x50]
1000dfa2  fxch st(3)
1000dfa4  fxch st(4)
1000dfa6  fxch st(3)
1000dfa8  fxch st(2)
1000dfaa  fxch st(1)
1000dfac  fxch st(1)
1000dfae  fmul st(4)
1000dfb0  fld dword ptr [esp + 0xc]
1000dfb4  fxch st(2)
1000dfb6  fmul dword ptr [esp + 0x50]
1000dfba  fxch st(3)
1000dfbc  fsubp st(1)
1000dfbe  fxch st(3)
1000dfc0  fmul st(4)
1000dfc2  fld dword ptr [esp + 0x2c]
1000dfc6  fxch st(2)
1000dfc8  fmul st(5)
1000dfca  fxch st(1)
1000dfcc  faddp st(3)
1000dfce  fxch st(1)
1000dfd0  fmul dword ptr [esp + 0x50]
1000dfd4  fxch st(3)
1000dfd6  fstp dword ptr [eax]
1000dfd8  fxch st(1)
1000dfda  fstp dword ptr [eax + 0x20]
1000dfdd  fxch st(1)
1000dfdf  fsubp st(1)
1000dfe1  fld dword ptr [esp + 0xc]
1000dfe5  fmul dword ptr [esp + 0x50]
1000dfe9  fxch st(1)
1000dfeb  fstp dword ptr [eax + 4]
1000dfee  fld dword ptr [esp + 0x2c]
1000dff2  fld dword ptr [esp + 0x10]
1000dff6  fld dword ptr [esp + 0x30]
1000dffa  fld dword ptr [esp + 0x10]
1000dffe  fld dword ptr [esp + 0x30]
1000e002  fxch st(4)
1000e004  fmul st(6)
1000e006  faddp st(5)
1000e008  fxch st(2)
1000e00a  fmul st(5)
1000e00c  fld dword ptr [esp + 0x14]
1000e010  fxch st(5)
1000e012  fstp dword ptr [eax + 0x24]
1000e015  fld dword ptr [esp + 0x34]
1000e019  fxch st(2)
1000e01b  fmul dword ptr [esp + 0x50]
1000e01f  fsubp st(1)
1000e021  fxch st(2)
1000e023  fmul dword ptr [esp + 0x50]
1000e027  fld dword ptr [esp + 0x14]
1000e02b  fxch st(3)
1000e02d  fstp dword ptr [eax + 8]
1000e030  fld dword ptr [esp + 0x34]
1000e034  fxch st(4)
1000e036  fmul st(6)
1000e038  faddp st(1)
1000e03a  fxch st(4)
1000e03c  fmul st(5)
1000e03e  fxch st(4)
1000e040  fstp dword ptr [eax + 0x28]
1000e043  fmul dword ptr [esp + 0x50]
1000e047  fxch st(1)
1000e049  fmul dword ptr [esp + 0x50]
1000e04d  fxch st(1)
1000e04f  fsubp st(3)
1000e051  fxch st(1)
1000e053  fmul st(3)
1000e055  fxch st(2)
1000e057  fstp dword ptr [eax + 0xc]
1000e05a  fxch st(1)
1000e05c  faddp st(1)
1000e05e  fstp dword ptr [eax + 0x2c]
1000e061  fstp st(0)
1000e063  mov ax, word ptr [esp + 0x4c]
1000e068  test ax, ax
1000e06b  je 0x1000e17e
1000e071  movsx ecx, ax
1000e074  mov dword ptr [esp + 0x50], ecx
1000e078  mov eax, dword ptr [0x1003c9cc]
1000e07d  fild dword ptr [esp + 0x50]
1000e081  shl eax, 6
1000e084  add eax, 0x1003c9e0
1000e089  mov ecx, 0x10
1000e08e  fmul qword ptr [0x1001a160]
1000e094  lea edi, [esp + 8]
1000e098  mov esi, eax
1000e09a  rep movsd dword ptr es:[edi], dword ptr [esi]
1000e09c  fld st(0)
1000e09e  fsin 
1000e0a0  fxch st(1)
1000e0a2  fcos 
1000e0a4  fld dword ptr [esp + 0x28]
1000e0a8  fld dword ptr [esp + 0x18]
1000e0ac  fld dword ptr [esp + 0x28]
1000e0b0  fld dword ptr [esp + 0x18]
1000e0b4  fxch st(5)
1000e0b6  fstp dword ptr [esp + 0x50]
1000e0ba  fxch st(2)
1000e0bc  fmul dword ptr [esp + 0x50]
1000e0c0  fxch st(3)
1000e0c2  fxch st(4)
1000e0c4  fxch st(3)
1000e0c6  fxch st(2)
1000e0c8  fxch st(1)
1000e0ca  fmul st(4)
1000e0cc  fld dword ptr [esp + 0x2c]
1000e0d0  fxch st(2)
1000e0d2  fmul st(5)
1000e0d4  fxch st(1)
1000e0d6  faddp st(3)
1000e0d8  fxch st(3)
1000e0da  fmul dword ptr [esp + 0x50]
1000e0de  fld dword ptr [esp + 0x1c]
1000e0e2  fxch st(2)
1000e0e4  fmul dword ptr [esp + 0x50]
1000e0e8  fxch st(1)
1000e0ea  fsubp st(4)
1000e0ec  fxch st(1)
1000e0ee  fmul st(4)
1000e0f0  fxch st(2)
1000e0f2  fstp dword ptr [eax + 0x10]
1000e0f5  fxch st(2)
1000e0f7  fstp dword ptr [eax + 0x20]
1000e0fa  faddp st(1)
1000e0fc  fld dword ptr [esp + 0x2c]
1000e100  fmul st(2)
1000e102  fxch st(1)
1000e104  fstp dword ptr [eax + 0x14]
1000e107  fld dword ptr [esp + 0x1c]
1000e10b  fld dword ptr [esp + 0x30]
1000e10f  fld dword ptr [esp + 0x20]
1000e113  fld dword ptr [esp + 0x30]
1000e117  fld dword ptr [esp + 0x20]
1000e11b  fxch st(4)
1000e11d  fmul dword ptr [esp + 0x50]
1000e121  fsubp st(5)
1000e123  fxch st(2)
1000e125  fmul dword ptr [esp + 0x50]
1000e129  fld dword ptr [esp + 0x34]
1000e12d  fxch st(5)
1000e12f  fstp dword ptr [eax + 0x24]
1000e132  fld dword ptr [esp + 0x24]
1000e136  fxch st(2)
1000e138  fmul st(6)
1000e13a  faddp st(1)
1000e13c  fxch st(2)
1000e13e  fmul st(5)
1000e140  fld dword ptr [esp + 0x34]
1000e144  fxch st(3)
1000e146  fstp dword ptr [eax + 0x18]
1000e149  fld dword ptr [esp + 0x24]
1000e14d  fxch st(4)
1000e14f  fmul dword ptr [esp + 0x50]
1000e153  fsubp st(1)
1000e155  fxch st(4)
1000e157  fmul dword ptr [esp + 0x50]
1000e15b  fxch st(4)
1000e15d  fstp dword ptr [eax + 0x28]
1000e160  fmul st(4)
1000e162  fxch st(1)
1000e164  fmul st(4)
1000e166  fxch st(1)
1000e168  faddp st(3)
1000e16a  fxch st(1)
1000e16c  fmul dword ptr [esp + 0x50]
1000e170  fxch st(2)
1000e172  fstp dword ptr [eax + 0x1c]
1000e175  fxch st(1)
1000e177  fsubp st(1)
1000e179  fstp dword ptr [eax + 0x2c]
1000e17c  fstp st(0)
1000e17e  mov ax, word ptr [esp + 0x54]
1000e183  test ax, ax
1000e186  je 0x1000e298
1000e18c  movsx edx, ax
1000e18f  mov dword ptr [esp + 0x50], edx
1000e193  mov eax, dword ptr [0x1003c9cc]
1000e198  fild dword ptr [esp + 0x50]
1000e19c  shl eax, 6
1000e19f  add eax, 0x1003c9e0
1000e1a4  mov ecx, 0x10
1000e1a9  fmul qword ptr [0x1001a160]
1000e1af  lea edi, [esp + 8]
1000e1b3  mov esi, eax
1000e1b5  rep movsd dword ptr es:[edi], dword ptr [esi]
1000e1b7  fld st(0)
1000e1b9  fsin 
1000e1bb  fxch st(1)
1000e1bd  fcos 
1000e1bf  fld dword ptr [esp + 0x18]
1000e1c3  fld dword ptr [esp + 8]
1000e1c7  fld dword ptr [esp + 0x18]
1000e1cb  fld dword ptr [esp + 8]
1000e1cf  fxch st(5)
1000e1d1  fstp dword ptr [esp + 0x50]
1000e1d5  fxch st(2)
1000e1d7  fmul dword ptr [esp + 0x50]
1000e1db  fxch st(3)
1000e1dd  fxch st(4)
1000e1df  fxch st(3)
1000e1e1  fxch st(2)
1000e1e3  fxch st(1)
1000e1e5  fmul st(4)
1000e1e7  fld dword ptr [esp + 0x1c]
1000e1eb  fxch st(2)
1000e1ed  fmul st(5)
1000e1ef  fxch st(1)
1000e1f1  faddp st(3)
1000e1f3  fxch st(3)
1000e1f5  fmul dword ptr [esp + 0x50]
1000e1f9  fld dword ptr [esp + 0xc]
1000e1fd  fxch st(2)
1000e1ff  fmul dword ptr [esp + 0x50]
1000e203  fxch st(1)
1000e205  fsubp st(4)
1000e207  fxch st(1)
1000e209  fmul st(4)
1000e20b  fxch st(2)
1000e20d  fstp dword ptr [eax]
1000e20f  fxch st(2)
1000e211  fstp dword ptr [eax + 0x10]
1000e214  faddp st(1)
1000e216  fld dword ptr [esp + 0x1c]
1000e21a  fmul st(2)
1000e21c  fxch st(1)
1000e21e  fstp dword ptr [eax + 4]
1000e221  fld dword ptr [esp + 0xc]
1000e225  fld dword ptr [esp + 0x20]
1000e229  fld dword ptr [esp + 0x10]
1000e22d  fld dword ptr [esp + 0x20]
1000e231  fld dword ptr [esp + 0x10]
1000e235  fxch st(4)
1000e237  fmul dword ptr [esp + 0x50]
1000e23b  fsubp st(5)
1000e23d  fxch st(2)
1000e23f  fmul dword ptr [esp + 0x50]
1000e243  fld dword ptr [esp + 0x24]
1000e247  fxch st(5)
1000e249  fstp dword ptr [eax + 0x14]
1000e24c  fld dword ptr [esp + 0x14]
1000e250  fxch st(2)
1000e252  fmul st(6)
1000e254  faddp st(1)
1000e256  fxch st(2)
1000e258  fmul st(5)
1000e25a  fld dword ptr [esp + 0x24]
1000e25e  fxch st(3)
1000e260  fstp dword ptr [eax + 8]
1000e263  fld dword ptr [esp + 0x14]
1000e267  fxch st(4)
1000e269  fmul dword ptr [esp + 0x50]
1000e26d  fsubp st(1)
1000e26f  fxch st(4)
1000e271  fmul dword ptr [esp + 0x50]
1000e275  fxch st(4)
1000e277  fstp dword ptr [eax + 0x18]
1000e27a  fmul st(4)
1000e27c  fxch st(1)
1000e27e  fmul st(4)
1000e280  fxch st(1)
1000e282  faddp st(3)
1000e284  fxch st(1)
1000e286  fmul dword ptr [esp + 0x50]
1000e28a  fxch st(2)
1000e28c  fstp dword ptr [eax + 0xc]
1000e28f  fxch st(1)
1000e291  fsubp st(1)
1000e293  fstp dword ptr [eax + 0x1c]
1000e296  fstp st(0)
1000e298  pop edi
1000e299  pop esi
1000e29a  add esp, 0x40
1000e29d  ret 
