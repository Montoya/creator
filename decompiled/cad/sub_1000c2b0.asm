1000c2b0  mov ecx, dword ptr [esp + 8]
1000c2b4  mov eax, dword ptr [esp + 4]
1000c2b8  mov edx, dword ptr [esp + 0xc]
1000c2bc  fld dword ptr [ecx + 4]
1000c2bf  fld dword ptr [eax + 4]
1000c2c2  fmul dword ptr [ecx + 8]
1000c2c5  fxch st(1)
1000c2c7  fmul dword ptr [eax + 8]
1000c2ca  fsubp st(1)
1000c2cc  fstp dword ptr [edx]
1000c2ce  fld dword ptr [eax]
1000c2d0  fld dword ptr [ecx]
1000c2d2  fmul dword ptr [eax + 8]
1000c2d5  fxch st(1)
1000c2d7  fmul dword ptr [ecx + 8]
1000c2da  fsubp st(1)
1000c2dc  fstp dword ptr [edx + 4]
1000c2df  fld dword ptr [ecx]
1000c2e1  fld dword ptr [eax]
1000c2e3  fmul dword ptr [ecx + 4]
1000c2e6  fxch st(1)
1000c2e8  fmul dword ptr [eax + 4]
1000c2eb  fsubp st(1)
1000c2ed  fstp dword ptr [edx + 8]
1000c2f0  ret 
