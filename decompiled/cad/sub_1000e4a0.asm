1000e4a0  mov ecx, dword ptr [esp + 4]
1000e4a4  mov eax, dword ptr [esp + 8]
1000e4a8  fld dword ptr [ecx]
1000e4aa  fld dword ptr [ecx + 8]
1000e4ad  fld dword ptr [eax + 0x20]
1000e4b0  fld dword ptr [ecx + 4]
1000e4b3  fld st(3)
1000e4b5  fmul dword ptr [eax]
1000e4b7  fxch st(2)
1000e4b9  fmul st(3)
1000e4bb  fld dword ptr [eax + 0x10]
1000e4be  fmul st(2)
1000e4c0  fxch st(1)
1000e4c2  faddp st(3)
1000e4c4  faddp st(2)
1000e4c6  fxch st(1)
1000e4c8  fadd dword ptr [eax + 0x30]
1000e4cb  fstp dword ptr [ecx]
1000e4cd  fld dword ptr [eax + 4]
1000e4d0  fld dword ptr [eax + 0x24]
1000e4d3  fmul st(3)
1000e4d5  fld dword ptr [eax + 0x14]
1000e4d8  fxch st(2)
1000e4da  fmul st(5)
1000e4dc  fxch st(2)
1000e4de  fmul st(3)
1000e4e0  fxch st(2)
1000e4e2  faddp st(1)
1000e4e4  fxch st(1)
1000e4e6  faddp st(1)
1000e4e8  fadd dword ptr [eax + 0x34]
1000e4eb  fstp dword ptr [ecx + 4]
1000e4ee  fld dword ptr [eax + 8]
1000e4f1  fld dword ptr [eax + 0x28]
1000e4f4  fmul st(3)
1000e4f6  fld dword ptr [eax + 0x18]
1000e4f9  fxch st(2)
1000e4fb  fmul st(5)
1000e4fd  fxch st(2)
1000e4ff  fmul st(3)
1000e501  fxch st(2)
1000e503  faddp st(1)
1000e505  fxch st(1)
1000e507  faddp st(1)
1000e509  fadd dword ptr [eax + 0x38]
1000e50c  fstp dword ptr [ecx + 8]
1000e50f  fstp st(0)
1000e511  fstp st(0)
1000e513  fstp st(0)
1000e515  ret 
