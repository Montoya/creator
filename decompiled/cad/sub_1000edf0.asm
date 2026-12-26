1000edf0  sub esp, 0x67c
1000edf6  mov eax, dword ptr [0x1003d1f0]
1000edfb  push ebx
1000edfc  push ebp
1000edfd  xor ebp, ebp
1000edff  mov ecx, dword ptr [eax + 0x830]
1000ee05  push esi
1000ee06  push edi
1000ee07  lea edi, [esp + 0x44]
1000ee0b  mov eax, dword ptr [ecx]
1000ee0d  mov dword ptr [esp + 0x3c], ebp
1000ee11  fild dword ptr [eax + 0x14]
1000ee14  fstp dword ptr [esp + 0x34]
1000ee18  fild dword ptr [eax + 0x18]
1000ee1b  mov eax, dword ptr [esp + 0x690]
1000ee22  cmp eax, ebp
1000ee24  fstp dword ptr [esp + 0x38]
1000ee28  jle 0x1000f3aa
1000ee2e  mov edx, dword ptr [esp + 0x694]
1000ee35  mov ebx, dword ptr [esp + 0x698]
1000ee3c  dec eax
1000ee3d  mov dword ptr [esp + 0x40], eax
1000ee41  lea esi, [edx + 4]
1000ee44  mov eax, dword ptr [esp + 0x40]
1000ee48  mov ecx, dword ptr [esp + 0x3c]
1000ee4c  cmp ecx, eax
1000ee4e  mov eax, dword ptr [esp + 0x694]
1000ee55  je 0x1000ee5a
1000ee57  lea eax, [esi + 8]
1000ee5a  mov ecx, dword ptr [esi - 4]
1000ee5d  mov edx, dword ptr [esi]
1000ee5f  mov dword ptr [esp + 0x1c], ecx
1000ee63  mov ecx, dword ptr [esi + 4]
1000ee66  mov dword ptr [esp + 0x20], edx
1000ee6a  mov edx, dword ptr [eax]
1000ee6c  mov dword ptr [esp + 0x10], ecx
1000ee70  mov ecx, dword ptr [eax + 4]
1000ee73  mov dword ptr [esp + 0x2c], edx
1000ee77  mov edx, dword ptr [eax + 8]
1000ee7a  mov dword ptr [esp + 0x28], ecx
1000ee7e  mov dword ptr [esp + 0x14], edx
1000ee82  xor edx, edx
1000ee84  xor ecx, ecx
1000ee86  test ebx, ebx
1000ee88  jne 0x1000ef56
1000ee8e  fld dword ptr [esp + 0x1c]
1000ee92  fcomp dword ptr [esp + 0x10]
1000ee96  fnstsw ax
1000ee98  test ah, 0x41
1000ee9b  jne 0x1000eeb0
1000ee9d  fld dword ptr [esp + 0x2c]
1000eea1  fcomp dword ptr [esp + 0x14]
1000eea5  fnstsw ax
1000eea7  test ah, 0x41
1000eeaa  je 0x1000f38d
1000eeb0  fld dword ptr [esp + 0x1c]
1000eeb4  fcomp dword ptr [esp + 0x10]
1000eeb8  fnstsw ax
1000eeba  test ah, 0x41
1000eebd  je 0x1000eec4
1000eebf  mov ecx, 1
1000eec4  fld dword ptr [esp + 0x1c]
1000eec8  fcomp dword ptr [esp + 0x10]
1000eecc  fnstsw ax
1000eece  test ah, 0x41
1000eed1  je 0x1000eee6
1000eed3  fld dword ptr [esp + 0x2c]
1000eed7  fcomp dword ptr [esp + 0x14]
1000eedb  fnstsw ax
1000eedd  test ah, 0x41
1000eee0  jne 0x1000f1e0
1000eee6  fld dword ptr [esp + 0x2c]
1000eeea  fsub dword ptr [esp + 0x1c]
1000eeee  fld dword ptr [esp + 0x10]
1000eef2  fsub dword ptr [esp + 0x1c]
1000eef6  fld dword ptr [esp + 0x14]
1000eefa  fxch st(2)
1000eefc  fsub dword ptr [esp + 0x14]
1000ef00  fxch st(2)
1000ef02  fsub dword ptr [esp + 0x10]
1000ef06  fld dword ptr [esp + 0x28]
1000ef0a  fxch st(3)
1000ef0c  fadd dword ptr [esp + 0x10]
1000ef10  fxch st(3)
1000ef12  fsub dword ptr [esp + 0x20]
1000ef16  fxch st(2)
1000ef18  fstp dword ptr [esp + 0x18]
1000ef1c  mov edx, 1
1000ef21  fmul dword ptr [esp + 0x18]
1000ef25  fxch st(1)
1000ef27  fmul dword ptr [esp + 0x18]
1000ef2b  fxch st(1)
1000ef2d  fdiv st(2)
1000ef2f  fxch st(1)
1000ef31  fdiv st(2)
1000ef33  fxch st(1)
1000ef35  fadd dword ptr [esp + 0x10]
1000ef39  fxch st(1)
1000ef3b  fadd dword ptr [esp + 0x20]
1000ef3f  fxch st(1)
1000ef41  fstp dword ptr [esp + 0x24]
1000ef45  mov eax, dword ptr [esp + 0x24]
1000ef49  fstp dword ptr [esp + 0x18]
1000ef4d  mov dword ptr [esp + 0x30], eax
1000ef51  jmp 0x1000f1de
1000ef56  cmp ebx, 1
1000ef59  jne 0x1000f037
1000ef5f  fld dword ptr [esp + 0x1c]
1000ef63  fld dword ptr [esp + 0x10]
1000ef67  fchs 
1000ef69  fxch st(1)
1000ef6b  fcomp st(1)
1000ef6d  fnstsw ax
1000ef6f  test bl, ah
1000ef71  je 0x1000ef8b
1000ef73  fld dword ptr [esp + 0x2c]
1000ef77  fld dword ptr [esp + 0x14]
1000ef7b  fchs 
1000ef7d  fxch st(1)
1000ef7f  fcompp 
1000ef81  fnstsw ax
1000ef83  test bl, ah
1000ef85  jne 0x1000f38b
1000ef8b  fld dword ptr [esp + 0x1c]
1000ef8f  fcomp st(1)
1000ef91  fnstsw ax
1000ef93  test ah, 1
1000ef96  jne 0x1000ef9d
1000ef98  mov ecx, 1
1000ef9d  fld dword ptr [esp + 0x1c]
1000efa1  fcomp st(1)
1000efa3  fnstsw ax
1000efa5  test ah, 1
1000efa8  fstp st(0)
1000efaa  jne 0x1000efc5
1000efac  fld dword ptr [esp + 0x2c]
1000efb0  fld dword ptr [esp + 0x14]
1000efb4  fchs 
1000efb6  fxch st(1)
1000efb8  fcompp 
1000efba  fnstsw ax
1000efbc  test ah, 1
1000efbf  je 0x1000f1e0
1000efc5  fld dword ptr [esp + 0x1c]
1000efc9  fsub dword ptr [esp + 0x2c]
1000efcd  fld dword ptr [esp + 0x10]
1000efd1  fadd dword ptr [esp + 0x1c]
1000efd5  fld dword ptr [esp + 0x14]
1000efd9  fxch st(2)
1000efdb  fsub dword ptr [esp + 0x14]
1000efdf  fxch st(2)
1000efe1  fsub dword ptr [esp + 0x10]
1000efe5  fld dword ptr [esp + 0x28]
1000efe9  fxch st(3)
1000efeb  fadd dword ptr [esp + 0x10]
1000efef  fxch st(2)
1000eff1  fstp dword ptr [esp + 0x18]
1000eff5  fxch st(2)
1000eff7  fsub dword ptr [esp + 0x20]
1000effb  fxch st(2)
1000effd  fmul dword ptr [esp + 0x18]
1000f001  fxch st(2)
1000f003  fmul dword ptr [esp + 0x18]
1000f007  fxch st(2)
1000f009  fdiv st(1)
1000f00b  fxch st(2)
1000f00d  mov edx, 1
1000f012  fdiv st(1)
1000f014  fxch st(2)
1000f016  fadd dword ptr [esp + 0x10]
1000f01a  fxch st(2)
1000f01c  fadd dword ptr [esp + 0x20]
1000f020  fxch st(2)
1000f022  fst dword ptr [esp + 0x24]
1000f026  fchs 
1000f028  fstp dword ptr [esp + 0x30]
1000f02c  fxch st(1)
1000f02e  fstp dword ptr [esp + 0x18]
1000f032  jmp 0x1000f1de
1000f037  cmp ebx, 2
1000f03a  jne 0x1000f104
1000f040  fld dword ptr [esp + 0x20]
1000f044  fcomp dword ptr [esp + 0x10]
1000f048  fnstsw ax
1000f04a  test ah, 0x41
1000f04d  jne 0x1000f062
1000f04f  fld dword ptr [esp + 0x28]
1000f053  fcomp dword ptr [esp + 0x14]
1000f057  fnstsw ax
1000f059  test ah, 0x41
1000f05c  je 0x1000f38d
1000f062  fld dword ptr [esp + 0x20]
1000f066  fcomp dword ptr [esp + 0x10]
1000f06a  fnstsw ax
1000f06c  test ah, 0x41
1000f06f  je 0x1000f076
1000f071  mov ecx, 1
1000f076  fld dword ptr [esp + 0x20]
1000f07a  fcomp dword ptr [esp + 0x10]
1000f07e  fnstsw ax
1000f080  test ah, 0x41
1000f083  je 0x1000f098
1000f085  fld dword ptr [esp + 0x28]
1000f089  fcomp dword ptr [esp + 0x14]
1000f08d  fnstsw ax
1000f08f  test ah, 0x41
1000f092  jne 0x1000f1e0
1000f098  fld dword ptr [esp + 0x28]
1000f09c  fsub dword ptr [esp + 0x20]
1000f0a0  fld dword ptr [esp + 0x10]
1000f0a4  fsub dword ptr [esp + 0x20]
1000f0a8  fld dword ptr [esp + 0x14]
1000f0ac  fxch st(2)
1000f0ae  fsub dword ptr [esp + 0x14]
1000f0b2  fxch st(2)
1000f0b4  fsub dword ptr [esp + 0x10]
1000f0b8  fld dword ptr [esp + 0x2c]
1000f0bc  fxch st(3)
1000f0be  fadd dword ptr [esp + 0x10]
1000f0c2  fxch st(3)
1000f0c4  fsub dword ptr [esp + 0x1c]
1000f0c8  fxch st(2)
1000f0ca  fstp dword ptr [esp + 0x30]
1000f0ce  mov edx, 1
1000f0d3  fmul dword ptr [esp + 0x30]
1000f0d7  fxch st(1)
1000f0d9  fmul dword ptr [esp + 0x30]
1000f0dd  fxch st(1)
1000f0df  fdiv st(2)
1000f0e1  fxch st(1)
1000f0e3  fdiv st(2)
1000f0e5  fxch st(1)
1000f0e7  fadd dword ptr [esp + 0x10]
1000f0eb  fxch st(1)
1000f0ed  fadd dword ptr [esp + 0x1c]
1000f0f1  fxch st(1)
1000f0f3  fstp dword ptr [esp + 0x24]
1000f0f7  mov eax, dword ptr [esp + 0x24]
1000f0fb  mov dword ptr [esp + 0x18], eax
1000f0ff  jmp 0x1000f1da
1000f104  cmp ebx, 3
1000f107  jne 0x1000f1e0
1000f10d  fld dword ptr [esp + 0x20]
1000f111  fld dword ptr [esp + 0x10]
1000f115  fchs 
1000f117  fxch st(1)
1000f119  fcomp st(1)
1000f11b  fnstsw ax
1000f11d  test ah, 1
1000f120  je 0x1000f13b
1000f122  fld dword ptr [esp + 0x28]
1000f126  fld dword ptr [esp + 0x14]
1000f12a  fchs 
1000f12c  fxch st(1)
1000f12e  fcompp 
1000f130  fnstsw ax
1000f132  test ah, 1
1000f135  jne 0x1000f38b
1000f13b  fld dword ptr [esp + 0x20]
1000f13f  fcomp st(1)
1000f141  fnstsw ax
1000f143  test ah, 1
1000f146  jne 0x1000f14d
1000f148  mov ecx, 1
1000f14d  fld dword ptr [esp + 0x20]
1000f151  fcomp st(1)
1000f153  fnstsw ax
1000f155  test ah, 1
1000f158  fstp st(0)
1000f15a  jne 0x1000f171
1000f15c  fld dword ptr [esp + 0x28]
1000f160  fld dword ptr [esp + 0x14]
1000f164  fchs 
1000f166  fxch st(1)
1000f168  fcompp 
1000f16a  fnstsw ax
1000f16c  test ah, 1
1000f16f  je 0x1000f1e0
1000f171  fld dword ptr [esp + 0x20]
1000f175  fsub dword ptr [esp + 0x28]
1000f179  fld dword ptr [esp + 0x10]
1000f17d  fadd dword ptr [esp + 0x20]
1000f181  fld dword ptr [esp + 0x14]
1000f185  fxch st(2)
1000f187  fsub dword ptr [esp + 0x14]
1000f18b  fxch st(2)
1000f18d  fsub dword ptr [esp + 0x10]
1000f191  fld dword ptr [esp + 0x2c]
1000f195  fxch st(3)
1000f197  fadd dword ptr [esp + 0x10]
1000f19b  fxch st(2)
1000f19d  fstp dword ptr [esp + 0x18]
1000f1a1  fxch st(2)
1000f1a3  fsub dword ptr [esp + 0x1c]
1000f1a7  fxch st(2)
1000f1a9  fmul dword ptr [esp + 0x18]
1000f1ad  fxch st(2)
1000f1af  fmul dword ptr [esp + 0x18]
1000f1b3  fxch st(2)
1000f1b5  fdiv st(1)
1000f1b7  fxch st(2)
1000f1b9  mov edx, 1
1000f1be  fdiv st(1)
1000f1c0  fxch st(2)
1000f1c2  fadd dword ptr [esp + 0x10]
1000f1c6  fxch st(2)
1000f1c8  fadd dword ptr [esp + 0x1c]
1000f1cc  fxch st(2)
1000f1ce  fst dword ptr [esp + 0x24]
1000f1d2  fchs 
1000f1d4  fstp dword ptr [esp + 0x18]
1000f1d8  fxch st(1)
1000f1da  fstp dword ptr [esp + 0x30]
1000f1de  fstp st(0)
1000f1e0  cmp ebx, 4
1000f1e3  jne 0x1000f297
1000f1e9  fld dword ptr [esp + 0x10]
1000f1ed  fcomp dword ptr [esp + 0x34]
1000f1f1  fnstsw ax
1000f1f3  test ah, 1
1000f1f6  je 0x1000f20b
1000f1f8  fld dword ptr [esp + 0x14]
1000f1fc  fcomp dword ptr [esp + 0x34]
1000f200  fnstsw ax
1000f202  test ah, 1
1000f205  jne 0x1000f38d
1000f20b  fld dword ptr [esp + 0x10]
1000f20f  fcomp dword ptr [esp + 0x34]
1000f213  fnstsw ax
1000f215  test ah, 1
1000f218  jne 0x1000f21f
1000f21a  mov ecx, 1
1000f21f  fld dword ptr [esp + 0x10]
1000f223  fcomp dword ptr [esp + 0x34]
1000f227  fnstsw ax
1000f229  test ah, 1
1000f22c  jne 0x1000f241
1000f22e  fld dword ptr [esp + 0x14]
1000f232  fcomp dword ptr [esp + 0x34]
1000f236  fnstsw ax
1000f238  test ah, 1
1000f23b  je 0x1000f353
1000f241  fld dword ptr [esp + 0x34]
1000f245  fsub dword ptr [esp + 0x10]
1000f249  fld dword ptr [esp + 0x28]
1000f24d  fld dword ptr [esp + 0x2c]
1000f251  fsub dword ptr [esp + 0x1c]
1000f255  fxch st(1)
1000f257  fsub dword ptr [esp + 0x20]
1000f25b  fld dword ptr [esp + 0x14]
1000f25f  fsub dword ptr [esp + 0x10]
1000f263  fxch st(2)
1000f265  fmul st(3)
1000f267  fxch st(1)
1000f269  fmul st(3)
1000f26b  fxch st(2)
1000f26d  fstp dword ptr [esp + 0x18]
1000f271  mov eax, dword ptr [esp + 0x34]
1000f275  mov edx, 1
1000f27a  fdiv dword ptr [esp + 0x18]
1000f27e  fxch st(1)
1000f280  fdiv dword ptr [esp + 0x18]
1000f284  fxch st(1)
1000f286  fadd dword ptr [esp + 0x1c]
1000f28a  fxch st(1)
1000f28c  fadd dword ptr [esp + 0x20]
1000f290  fxch st(1)
1000f292  jmp 0x1000f345
1000f297  cmp ebx, 5
1000f29a  jne 0x1000f353
1000f2a0  fld dword ptr [esp + 0x10]
1000f2a4  fcomp dword ptr [esp + 0x38]
1000f2a8  fnstsw ax
1000f2aa  test ah, 0x41
1000f2ad  jne 0x1000f2c2
1000f2af  fld dword ptr [esp + 0x14]
1000f2b3  fcomp dword ptr [esp + 0x38]
1000f2b7  fnstsw ax
1000f2b9  test ah, 0x41
1000f2bc  je 0x1000f38d
1000f2c2  fld dword ptr [esp + 0x10]
1000f2c6  fcomp dword ptr [esp + 0x38]
1000f2ca  fnstsw ax
1000f2cc  test ah, 0x41
1000f2cf  je 0x1000f2d6
1000f2d1  mov ecx, 1
1000f2d6  fld dword ptr [esp + 0x10]
1000f2da  fcomp dword ptr [esp + 0x38]
1000f2de  fnstsw ax
1000f2e0  test ah, 0x41
1000f2e3  je 0x1000f2f4
1000f2e5  fld dword ptr [esp + 0x14]
1000f2e9  fcomp dword ptr [esp + 0x38]
1000f2ed  fnstsw ax
1000f2ef  test ah, 0x41
1000f2f2  jne 0x1000f353
1000f2f4  fld dword ptr [esp + 0x38]
1000f2f8  fsub dword ptr [esp + 0x10]
1000f2fc  fld dword ptr [esp + 0x28]
1000f300  fld dword ptr [esp + 0x2c]
1000f304  fsub dword ptr [esp + 0x1c]
1000f308  fxch st(1)
1000f30a  fsub dword ptr [esp + 0x20]
1000f30e  fld dword ptr [esp + 0x14]
1000f312  fsub dword ptr [esp + 0x10]
1000f316  fxch st(2)
1000f318  fmul st(3)
1000f31a  fxch st(1)
1000f31c  fmul st(3)
1000f31e  fxch st(2)
1000f320  fstp dword ptr [esp + 0x18]
1000f324  mov eax, dword ptr [esp + 0x38]
1000f328  mov edx, 1
1000f32d  fdiv dword ptr [esp + 0x18]
1000f331  fxch st(1)
1000f333  fdiv dword ptr [esp + 0x18]
1000f337  fxch st(1)
1000f339  fadd dword ptr [esp + 0x1c]
1000f33d  fxch st(1)
1000f33f  fadd dword ptr [esp + 0x20]
1000f343  fxch st(1)
1000f345  fstp dword ptr [esp + 0x30]
1000f349  mov dword ptr [esp + 0x24], eax
1000f34d  fstp dword ptr [esp + 0x18]
1000f351  fstp st(0)
1000f353  test ecx, ecx
1000f355  je 0x1000f36d
1000f357  mov eax, dword ptr [esi - 4]
1000f35a  mov ecx, edi
1000f35c  add edi, 0xc
1000f35f  inc ebp
1000f360  mov dword ptr [ecx], eax
1000f362  mov eax, dword ptr [esi]
1000f364  mov dword ptr [ecx + 4], eax
1000f367  mov eax, dword ptr [esi + 4]
1000f36a  mov dword ptr [ecx + 8], eax
1000f36d  test edx, edx
1000f36f  je 0x1000f38d
1000f371  mov ecx, dword ptr [esp + 0x30]
1000f375  mov edx, dword ptr [esp + 0x18]
1000f379  mov eax, dword ptr [esp + 0x24]
1000f37d  mov dword ptr [edi], ecx
1000f37f  mov dword ptr [edi + 4], edx
1000f382  mov dword ptr [edi + 8], eax
1000f385  add edi, 0xc
1000f388  inc ebp
1000f389  jmp 0x1000f38d
1000f38b  fstp st(0)
1000f38d  mov eax, dword ptr [esp + 0x3c]
1000f391  mov ecx, dword ptr [esp + 0x690]
1000f398  inc eax
1000f399  add esi, 0xc
1000f39c  cmp eax, ecx
1000f39e  mov dword ptr [esp + 0x3c], eax
1000f3a2  jl 0x1000ee44
1000f3a8  mov eax, ecx
1000f3aa  cmp eax, 2
1000f3ad  jne 0x1000f3b5
1000f3af  cmp ebp, eax
1000f3b1  jle 0x1000f3b5
1000f3b3  mov ebp, eax
1000f3b5  test ebp, ebp
1000f3b7  jle 0x1000f3d0
1000f3b9  mov edi, dword ptr [esp + 0x694]
1000f3c0  lea ecx, [ebp + ebp*2]
1000f3c4  shl ecx, 2
1000f3c7  shr ecx, 2
1000f3ca  lea esi, [esp + 0x44]
1000f3ce  rep movsd dword ptr es:[edi], dword ptr [esi]
1000f3d0  pop edi
1000f3d1  mov eax, ebp
1000f3d3  pop esi
1000f3d4  pop ebp
1000f3d5  pop ebx
1000f3d6  add esp, 0x67c
1000f3dc  ret 
