1000c300  push ecx
1000c301  mov ecx, dword ptr [esp + 8]
1000c305  mov edx, dword ptr [ecx + 8]
1000c308  mov eax, dword ptr [ecx + 4]
1000c30b  fld dword ptr [ecx]
1000c30d  mov dword ptr [esp], edx
1000c311  mov dword ptr [esp + 8], eax
1000c315  fld dword ptr [esp]
1000c319  fld dword ptr [esp + 8]
1000c31d  fmul dword ptr [esp + 8]
1000c321  fxch st(1)
1000c323  fmul dword ptr [esp]
1000c327  fld st(2)
1000c329  fmul st(3)
1000c32b  fxch st(1)
1000c32d  faddp st(2)
1000c32f  faddp st(1)
1000c331  fsqrt 
1000c333  fstp st(1)
1000c335  fcom qword ptr [0x1001a128]
1000c33b  fnstsw ax
1000c33d  test ah, 0x40
1000c340  jne 0x1000c368
1000c342  fdivr dword ptr [0x1001a130]
1000c348  fld st(0)
1000c34a  fld st(1)
1000c34c  fxch st(1)
1000c34e  fmul dword ptr [ecx]
1000c350  fxch st(1)
1000c352  fmul dword ptr [ecx + 4]
1000c355  fxch st(2)
1000c357  fmul dword ptr [ecx + 8]
1000c35a  fxch st(1)
1000c35c  fstp dword ptr [ecx]
1000c35e  fxch st(1)
1000c360  fstp dword ptr [ecx + 4]
1000c363  fstp dword ptr [ecx + 8]
1000c366  pop ecx
1000c367  ret 
1000c368  fstp st(0)
1000c36a  pop ecx
1000c36b  ret 
