1000dbe0  mov ax, word ptr [esp + 0xc]
1000dbe5  sub esp, 0x40
1000dbe8  test ax, ax
1000dbeb  push esi
1000dbec  push edi
1000dbed  je 0x1000dcff
1000dbf3  movsx eax, ax
1000dbf6  mov dword ptr [esp + 0x54], eax
1000dbfa  mov eax, dword ptr [0x1003c9cc]
1000dbff  fild dword ptr [esp + 0x54]
1000dc03  shl eax, 6
1000dc06  add eax, 0x1003c9e0
1000dc0b  mov ecx, 0x10
1000dc10  fmul qword ptr [0x1001a160]
1000dc16  lea edi, [esp + 8]
1000dc1a  mov esi, eax
1000dc1c  rep movsd dword ptr es:[edi], dword ptr [esi]
1000dc1e  fld st(0)
1000dc20  fsin 
1000dc22  fxch st(1)
1000dc24  fcos 
1000dc26  fld dword ptr [esp + 0x18]
1000dc2a  fld dword ptr [esp + 8]
1000dc2e  fld dword ptr [esp + 0x18]
1000dc32  fld dword ptr [esp + 8]
1000dc36  fxch st(5)
1000dc38  fstp dword ptr [esp + 0x54]
1000dc3c  fxch st(2)
1000dc3e  fmul dword ptr [esp + 0x54]
1000dc42  fxch st(3)
1000dc44  fxch st(4)
1000dc46  fxch st(3)
1000dc48  fxch st(2)
1000dc4a  fxch st(1)
1000dc4c  fmul st(4)
1000dc4e  fld dword ptr [esp + 0x1c]
1000dc52  fxch st(2)
1000dc54  fmul st(5)
1000dc56  fxch st(1)
1000dc58  faddp st(3)
1000dc5a  fxch st(3)
1000dc5c  fmul dword ptr [esp + 0x54]
1000dc60  fld dword ptr [esp + 0xc]
1000dc64  fxch st(2)
1000dc66  fmul dword ptr [esp + 0x54]
1000dc6a  fxch st(1)
1000dc6c  fsubp st(4)
1000dc6e  fxch st(1)
1000dc70  fmul st(4)
1000dc72  fxch st(2)
1000dc74  fstp dword ptr [eax]
1000dc76  fxch st(2)
1000dc78  fstp dword ptr [eax + 0x10]
1000dc7b  faddp st(1)
1000dc7d  fld dword ptr [esp + 0x1c]
1000dc81  fmul st(2)
1000dc83  fxch st(1)
1000dc85  fstp dword ptr [eax + 4]
1000dc88  fld dword ptr [esp + 0xc]
1000dc8c  fld dword ptr [esp + 0x20]
1000dc90  fld dword ptr [esp + 0x10]
1000dc94  fld dword ptr [esp + 0x20]
1000dc98  fld dword ptr [esp + 0x10]
1000dc9c  fxch st(4)
1000dc9e  fmul dword ptr [esp + 0x54]
1000dca2  fsubp st(5)
1000dca4  fxch st(2)
1000dca6  fmul dword ptr [esp + 0x54]
1000dcaa  fld dword ptr [esp + 0x24]
1000dcae  fxch st(5)
1000dcb0  fstp dword ptr [eax + 0x14]
1000dcb3  fld dword ptr [esp + 0x14]
1000dcb7  fxch st(2)
1000dcb9  fmul st(6)
1000dcbb  faddp st(1)
1000dcbd  fxch st(2)
1000dcbf  fmul st(5)
1000dcc1  fld dword ptr [esp + 0x24]
1000dcc5  fxch st(3)
1000dcc7  fstp dword ptr [eax + 8]
1000dcca  fld dword ptr [esp + 0x14]
1000dcce  fxch st(4)
1000dcd0  fmul dword ptr [esp + 0x54]
1000dcd4  fsubp st(1)
1000dcd6  fxch st(4)
1000dcd8  fmul dword ptr [esp + 0x54]
1000dcdc  fxch st(4)
1000dcde  fstp dword ptr [eax + 0x18]
1000dce1  fmul st(4)
1000dce3  fxch st(1)
1000dce5  fmul st(4)
1000dce7  fxch st(1)
1000dce9  faddp st(3)
1000dceb  fxch st(1)
1000dced  fmul dword ptr [esp + 0x54]
1000dcf1  fxch st(2)
1000dcf3  fstp dword ptr [eax + 0xc]
1000dcf6  fxch st(1)
1000dcf8  fsubp st(1)
1000dcfa  fstp dword ptr [eax + 0x1c]
1000dcfd  fstp st(0)
1000dcff  mov ax, word ptr [esp + 0x4c]
1000dd04  test ax, ax
1000dd07  je 0x1000de1a
1000dd0d  movsx ecx, ax
1000dd10  mov dword ptr [esp + 0x54], ecx
1000dd14  mov eax, dword ptr [0x1003c9cc]
1000dd19  fild dword ptr [esp + 0x54]
1000dd1d  shl eax, 6
1000dd20  add eax, 0x1003c9e0
1000dd25  mov ecx, 0x10
1000dd2a  fmul qword ptr [0x1001a160]
1000dd30  lea edi, [esp + 8]
1000dd34  mov esi, eax
1000dd36  rep movsd dword ptr es:[edi], dword ptr [esi]
1000dd38  fld st(0)
1000dd3a  fsin 
1000dd3c  fxch st(1)
1000dd3e  fcos 
1000dd40  fld dword ptr [esp + 0x28]
1000dd44  fld dword ptr [esp + 0x18]
1000dd48  fld dword ptr [esp + 0x28]
1000dd4c  fld dword ptr [esp + 0x18]
1000dd50  fxch st(5)
1000dd52  fstp dword ptr [esp + 0x54]
1000dd56  fxch st(2)
1000dd58  fmul dword ptr [esp + 0x54]
1000dd5c  fxch st(3)
1000dd5e  fxch st(4)
1000dd60  fxch st(3)
1000dd62  fxch st(2)
1000dd64  fxch st(1)
1000dd66  fmul st(4)
1000dd68  fld dword ptr [esp + 0x2c]
1000dd6c  fxch st(2)
1000dd6e  fmul st(5)
1000dd70  fxch st(1)
1000dd72  faddp st(3)
1000dd74  fxch st(3)
1000dd76  fmul dword ptr [esp + 0x54]
1000dd7a  fld dword ptr [esp + 0x1c]
1000dd7e  fxch st(2)
1000dd80  fmul dword ptr [esp + 0x54]
1000dd84  fxch st(1)
1000dd86  fsubp st(4)
1000dd88  fxch st(1)
1000dd8a  fmul st(4)
1000dd8c  fxch st(2)
1000dd8e  fstp dword ptr [eax + 0x10]
1000dd91  fxch st(2)
1000dd93  fstp dword ptr [eax + 0x20]
1000dd96  faddp st(1)
1000dd98  fld dword ptr [esp + 0x2c]
1000dd9c  fmul st(2)
1000dd9e  fxch st(1)
1000dda0  fstp dword ptr [eax + 0x14]
1000dda3  fld dword ptr [esp + 0x1c]
1000dda7  fld dword ptr [esp + 0x30]
1000ddab  fld dword ptr [esp + 0x20]
1000ddaf  fld dword ptr [esp + 0x30]
1000ddb3  fld dword ptr [esp + 0x20]
1000ddb7  fxch st(4)
1000ddb9  fmul dword ptr [esp + 0x54]
1000ddbd  fsubp st(5)
1000ddbf  fxch st(2)
1000ddc1  fmul dword ptr [esp + 0x54]
1000ddc5  fld dword ptr [esp + 0x34]
1000ddc9  fxch st(5)
1000ddcb  fstp dword ptr [eax + 0x24]
1000ddce  fld dword ptr [esp + 0x24]
1000ddd2  fxch st(2)
1000ddd4  fmul st(6)
1000ddd6  faddp st(1)
1000ddd8  fxch st(2)
1000ddda  fmul st(5)
1000dddc  fld dword ptr [esp + 0x34]
1000dde0  fxch st(3)
1000dde2  fstp dword ptr [eax + 0x18]
1000dde5  fld dword ptr [esp + 0x24]
1000dde9  fxch st(4)
1000ddeb  fmul dword ptr [esp + 0x54]
1000ddef  fsubp st(1)
1000ddf1  fxch st(4)
1000ddf3  fmul dword ptr [esp + 0x54]
1000ddf7  fxch st(4)
1000ddf9  fstp dword ptr [eax + 0x28]
1000ddfc  fmul st(4)
1000ddfe  fxch st(1)
1000de00  fmul st(4)
1000de02  fxch st(1)
1000de04  faddp st(3)
1000de06  fxch st(1)
1000de08  fmul dword ptr [esp + 0x54]
1000de0c  fxch st(2)
1000de0e  fstp dword ptr [eax + 0x1c]
1000de11  fxch st(1)
1000de13  fsubp st(1)
1000de15  fstp dword ptr [eax + 0x2c]
1000de18  fstp st(0)
1000de1a  mov ax, word ptr [esp + 0x50]
1000de1f  test ax, ax
1000de22  je 0x1000df38
1000de28  movsx edx, ax
1000de2b  mov dword ptr [esp + 0x54], edx
1000de2f  mov eax, dword ptr [0x1003c9cc]
1000de34  fild dword ptr [esp + 0x54]
1000de38  shl eax, 6
1000de3b  add eax, 0x1003c9e0
1000de40  mov ecx, 0x10
1000de45  fmul qword ptr [0x1001a160]
1000de4b  lea edi, [esp + 8]
1000de4f  mov esi, eax
1000de51  rep movsd dword ptr es:[edi], dword ptr [esi]
1000de53  fld st(0)
1000de55  fsin 
1000de57  fxch st(1)
1000de59  fcos 
1000de5b  fld dword ptr [esp + 8]
1000de5f  fld dword ptr [esp + 0x28]
1000de63  fld dword ptr [esp + 8]
1000de67  fld dword ptr [esp + 0x28]
1000de6b  fxch st(5)
1000de6d  fstp dword ptr [esp + 0x54]
1000de71  fxch st(1)
1000de73  fmul dword ptr [esp + 0x54]
1000de77  fxch st(3)
1000de79  fxch st(4)
1000de7b  fxch st(3)
1000de7d  fxch st(2)
1000de7f  fxch st(1)
1000de81  fxch st(1)
1000de83  fmul st(4)
1000de85  fld dword ptr [esp + 0xc]
1000de89  fxch st(2)
1000de8b  fmul dword ptr [esp + 0x54]
1000de8f  fxch st(3)
1000de91  fsubp st(1)
1000de93  fxch st(3)
1000de95  fmul st(4)
1000de97  fld dword ptr [esp + 0x2c]
1000de9b  fxch st(2)
1000de9d  fmul st(5)
1000de9f  fxch st(1)
1000dea1  faddp st(3)
1000dea3  fxch st(1)
1000dea5  fmul dword ptr [esp + 0x54]
1000dea9  fxch st(3)
1000deab  fstp dword ptr [eax]
1000dead  fxch st(1)
1000deaf  fstp dword ptr [eax + 0x20]
1000deb2  fxch st(1)
1000deb4  fsubp st(1)
1000deb6  fld dword ptr [esp + 0xc]
1000deba  fmul dword ptr [esp + 0x54]
1000debe  fxch st(1)
1000dec0  fstp dword ptr [eax + 4]
1000dec3  fld dword ptr [esp + 0x2c]
1000dec7  fld dword ptr [esp + 0x10]
1000decb  fld dword ptr [esp + 0x30]
1000decf  fld dword ptr [esp + 0x10]
1000ded3  fld dword ptr [esp + 0x30]
1000ded7  fxch st(4)
1000ded9  fmul st(6)
1000dedb  faddp st(5)
1000dedd  fxch st(2)
1000dedf  fmul st(5)
1000dee1  fld dword ptr [esp + 0x14]
1000dee5  fxch st(5)
1000dee7  fstp dword ptr [eax + 0x24]
1000deea  fld dword ptr [esp + 0x34]
1000deee  fxch st(2)
1000def0  fmul dword ptr [esp + 0x54]
1000def4  fsubp st(1)
1000def6  fxch st(2)
1000def8  fmul dword ptr [esp + 0x54]
1000defc  fld dword ptr [esp + 0x14]
1000df00  fxch st(3)
1000df02  fstp dword ptr [eax + 8]
1000df05  fld dword ptr [esp + 0x34]
1000df09  fxch st(4)
1000df0b  fmul st(6)
1000df0d  faddp st(1)
1000df0f  fxch st(4)
1000df11  fmul st(5)
1000df13  fxch st(4)
1000df15  fstp dword ptr [eax + 0x28]
1000df18  fmul dword ptr [esp + 0x54]
1000df1c  fxch st(1)
1000df1e  fmul dword ptr [esp + 0x54]
1000df22  fxch st(1)
1000df24  fsubp st(3)
1000df26  fxch st(1)
1000df28  fmul st(3)
1000df2a  fxch st(2)
1000df2c  fstp dword ptr [eax + 0xc]
1000df2f  fxch st(1)
1000df31  faddp st(1)
1000df33  fstp dword ptr [eax + 0x2c]
1000df36  fstp st(0)
1000df38  pop edi
1000df39  pop esi
1000df3a  add esp, 0x40
1000df3d  ret 
