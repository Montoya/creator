1000e380  mov eax, dword ptr [0x1003c9cc]
1000e385  sub esp, 0x40
1000e388  shl eax, 6
1000e38b  push esi
1000e38c  add eax, 0x1003c9e0
1000e391  push edi
1000e392  mov ecx, 0x10
1000e397  lea edi, [esp + 8]
1000e39b  mov esi, eax
1000e39d  rep movsd dword ptr es:[edi], dword ptr [esi]
1000e39f  fld dword ptr [esp + 8]
1000e3a3  fld dword ptr [esp + 0x18]
1000e3a7  fld dword ptr [esp + 0x28]
1000e3ab  fld dword ptr [esp + 0xc]
1000e3af  fld dword ptr [esp + 0x1c]
1000e3b3  fld dword ptr [esp + 0x2c]
1000e3b7  fxch st(5)
1000e3b9  fmul dword ptr [esp + 0x4c]
1000e3bd  fstp dword ptr [eax]
1000e3bf  fld dword ptr [esp + 0x10]
1000e3c3  fxch st(4)
1000e3c5  fmul dword ptr [esp + 0x50]
1000e3c9  pop edi
1000e3ca  pop esi
1000e3cb  fstp dword ptr [eax + 0x10]
1000e3ce  fld dword ptr [esp + 0x18]
1000e3d2  fxch st(3)
1000e3d4  fmul dword ptr [esp + 0x4c]
1000e3d8  fstp dword ptr [eax + 0x20]
1000e3db  fld dword ptr [esp + 0x28]
1000e3df  fxch st(2)
1000e3e1  fmul dword ptr [esp + 0x44]
1000e3e5  fstp dword ptr [eax + 4]
1000e3e8  fld dword ptr [esp + 0xc]
1000e3ec  fxch st(1)
1000e3ee  fmul dword ptr [esp + 0x48]
1000e3f2  fstp dword ptr [eax + 0x14]
1000e3f5  fld dword ptr [esp + 0x1c]
1000e3f9  fxch st(5)
1000e3fb  fmul dword ptr [esp + 0x4c]
1000e3ff  fstp dword ptr [eax + 0x24]
1000e402  fld dword ptr [esp + 0x2c]
1000e406  fxch st(4)
1000e408  fmul dword ptr [esp + 0x44]
1000e40c  fstp dword ptr [eax + 8]
1000e40f  fxch st(2)
1000e411  fmul dword ptr [esp + 0x48]
1000e415  fxch st(1)
1000e417  fmul dword ptr [esp + 0x4c]
1000e41b  fxch st(2)
1000e41d  fmul dword ptr [esp + 0x44]
1000e421  fxch st(1)
1000e423  fstp dword ptr [eax + 0x18]
1000e426  fxch st(3)
1000e428  fmul dword ptr [esp + 0x48]
1000e42c  fxch st(1)
1000e42e  fstp dword ptr [eax + 0x28]
1000e431  fxch st(1)
1000e433  fmul dword ptr [esp + 0x4c]
1000e437  fxch st(2)
1000e439  fstp dword ptr [eax + 0xc]
1000e43c  fstp dword ptr [eax + 0x1c]
1000e43f  fstp dword ptr [eax + 0x2c]
1000e442  add esp, 0x40
1000e445  ret 
