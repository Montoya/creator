1000c6a0  sub esp, 0x30
1000c6a3  mov ecx, dword ptr [esp + 0x38]
1000c6a7  mov edx, dword ptr [esp + 0x34]
1000c6ab  lea eax, [esp]
1000c6af  push eax
1000c6b0  push ecx
1000c6b1  push edx
1000c6b2  call 0x1000c370
1000c6b7  add esp, 0xc
1000c6ba  lea eax, [esp]
1000c6be  push eax
1000c6bf  call 0x1000c300
1000c6c4  mov ecx, dword ptr [esp + 0x44]
1000c6c8  add esp, 4
1000c6cb  lea edx, [esp + 0x18]
1000c6cf  fild dword ptr [ecx]
1000c6d1  fild dword ptr [0x1001bcb8]
1000c6d7  fild dword ptr [0x1001bcc0]
1000c6dd  fild dword ptr [0x1001bcbc]
1000c6e3  fld dword ptr [0x1001a140]
1000c6e9  fld dword ptr [0x1001a140]
1000c6ef  fxch st(4)
1000c6f1  fstp dword ptr [esp + 0xc]
1000c6f5  fxch st(2)
1000c6f7  fstp dword ptr [esp + 0x14]
1000c6fb  fld dword ptr [0x1001a130]
1000c701  fxch st(4)
1000c703  fsubp st(1)
1000c705  fxch st(1)
1000c707  fstp dword ptr [esp + 0x20]
1000c70b  mov eax, dword ptr [esp + 0xc]
1000c70f  mov ecx, dword ptr [esp + 0x14]
1000c713  fstp dword ptr [esp + 0x28]
1000c717  mov dword ptr [esp + 0x24], eax
1000c71b  lea eax, [esp]
1000c71f  fstp dword ptr [esp + 0x18]
1000c723  push edx
1000c724  push eax
1000c725  fstp dword ptr [esp + 0x24]
1000c729  mov dword ptr [esp + 0x34], ecx
1000c72d  call 0x1000c280
1000c732  fst dword ptr [esp + 0x40]
1000c736  fabs 
1000c738  fcomp qword ptr [0x1001a148]
1000c73e  add esp, 8
1000c741  fnstsw ax
1000c743  test ah, 1
1000c746  jne 0x1000c7d9
1000c74c  lea ecx, [esp + 0x18]
1000c750  lea edx, [esp + 0x24]
1000c754  push ecx
1000c755  push edx
1000c756  call 0x1000c280
1000c75b  fdiv dword ptr [esp + 0x40]
1000c75f  add esp, 8
1000c762  fcom qword ptr [0x1001a128]
1000c768  fnstsw ax
1000c76a  test ah, 1
1000c76d  je 0x1000c7d7
1000c76f  fld st(0)
1000c771  fmul dword ptr [esp]
1000c775  fsubr dword ptr [esp + 0xc]
1000c779  call 0x10019e30
1000c77e  mov ecx, dword ptr [esp + 0x3c]
1000c782  fld st(0)
1000c784  fmul dword ptr [esp + 8]
1000c788  mov dword ptr [ecx], eax
1000c78a  fsubr dword ptr [esp + 0x14]
1000c78e  call 0x10019e30
1000c793  mov ecx, dword ptr [esp + 0x48]
1000c797  mov edx, dword ptr [esp + 0x44]
1000c79b  fld st(0)
1000c79d  test ecx, ecx
1000c79f  fmulp st(1)
1000c7a1  mov dword ptr [edx], eax
1000c7a3  je 0x1000c7cd
1000c7a5  fld dword ptr [esp]
1000c7a9  fld dword ptr [esp + 4]
1000c7ad  fmul dword ptr [esp + 4]
1000c7b1  fld dword ptr [esp + 8]
1000c7b5  fxch st(2)
1000c7b7  fmul dword ptr [esp]
1000c7bb  fxch st(2)
1000c7bd  fmul dword ptr [esp + 8]
1000c7c1  fxch st(2)
1000c7c3  faddp st(1)
1000c7c5  fxch st(1)
1000c7c7  faddp st(1)
1000c7c9  fmul st(1)
1000c7cb  fstp dword ptr [ecx]
1000c7cd  fstp st(0)
1000c7cf  mov ax, 1
1000c7d3  add esp, 0x30
1000c7d6  ret 
1000c7d7  fstp st(0)
1000c7d9  xor ax, ax
1000c7dc  add esp, 0x30
1000c7df  ret 
