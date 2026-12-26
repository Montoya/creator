1000e2a0  mov eax, dword ptr [0x1003c9cc]
1000e2a5  sub esp, 0x40
1000e2a8  shl eax, 6
1000e2ab  push esi
1000e2ac  add eax, 0x1003c9e0
1000e2b1  push edi
1000e2b2  mov ecx, 0x10
1000e2b7  lea edi, [esp + 8]
1000e2bb  mov esi, eax
1000e2bd  rep movsd dword ptr es:[edi], dword ptr [esi]
1000e2bf  fld dword ptr [esp + 8]
1000e2c3  fld dword ptr [esp + 0x28]
1000e2c7  fld dword ptr [esp + 0xc]
1000e2cb  fld dword ptr [esp + 0x2c]
1000e2cf  fld dword ptr [esp + 0x10]
1000e2d3  fld dword ptr [esp + 0x30]
1000e2d7  fxch st(5)
1000e2d9  fmul dword ptr [esp + 0x4c]
1000e2dd  fld dword ptr [esp + 0x18]
1000e2e1  fxch st(5)
1000e2e3  fmul dword ptr [esp + 0x54]
1000e2e7  faddp st(1)
1000e2e9  fxch st(4)
1000e2eb  fmul dword ptr [esp + 0x50]
1000e2ef  pop edi
1000e2f0  pop esi
1000e2f1  faddp st(4)
1000e2f3  fxch st(2)
1000e2f5  fmul dword ptr [esp + 0x44]
1000e2f9  fld dword ptr [esp + 0x14]
1000e2fd  fxch st(4)
1000e2ff  fadd dword ptr [esp + 0x30]
1000e303  fstp dword ptr [eax + 0x30]
1000e306  fld dword ptr [esp + 0xc]
1000e30a  fxch st(2)
1000e30c  fmul dword ptr [esp + 0x4c]
1000e310  faddp st(1)
1000e312  fld dword ptr [esp + 0x2c]
1000e316  fxch st(4)
1000e318  fmul dword ptr [esp + 0x48]
1000e31c  faddp st(1)
1000e31e  fxch st(2)
1000e320  fmul dword ptr [esp + 0x44]
1000e324  fld dword ptr [esp + 0x18]
1000e328  fxch st(3)
1000e32a  fadd dword ptr [esp + 0x34]
1000e32e  fstp dword ptr [eax + 0x34]
1000e331  fxch st(4)
1000e333  fmul dword ptr [esp + 0x4c]
1000e337  fld dword ptr [esp + 0x1c]
1000e33b  fxch st(1)
1000e33d  faddp st(5)
1000e33f  fxch st(1)
1000e341  fmul dword ptr [esp + 0x44]
1000e345  fxch st(3)
1000e347  fmul dword ptr [esp + 0x4c]
1000e34b  fxch st(2)
1000e34d  fmul dword ptr [esp + 0x48]
1000e351  fxch st(2)
1000e353  faddp st(3)
1000e355  fmul dword ptr [esp + 0x48]
1000e359  fxch st(1)
1000e35b  faddp st(3)
1000e35d  faddp st(1)
1000e35f  fxch st(1)
1000e361  fadd dword ptr [esp + 0x38]
1000e365  fxch st(1)
1000e367  fadd dword ptr [esp + 0x3c]
1000e36b  fxch st(1)
1000e36d  fstp dword ptr [eax + 0x38]
1000e370  fstp dword ptr [eax + 0x3c]
1000e373  add esp, 0x40
1000e376  ret 
