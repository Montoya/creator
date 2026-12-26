1000c280  mov eax, dword ptr [esp + 8]
1000c284  mov ecx, dword ptr [esp + 4]
1000c288  fld dword ptr [eax + 8]
1000c28b  fld dword ptr [eax + 4]
1000c28e  fmul dword ptr [ecx + 4]
1000c291  fld dword ptr [ecx]
1000c293  fxch st(2)
1000c295  fmul dword ptr [ecx + 8]
1000c298  fxch st(2)
1000c29a  fmul dword ptr [eax]
1000c29c  fxch st(2)
1000c29e  faddp st(1)
1000c2a0  fxch st(1)
1000c2a2  faddp st(1)
1000c2a4  ret 
