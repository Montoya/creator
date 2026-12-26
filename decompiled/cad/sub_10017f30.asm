10017f30  sub esp, 8
10017f33  mov eax, dword ptr [esp + 0x10]
10017f37  push ebp
10017f38  xor ebp, ebp
10017f3a  mov byte ptr [esp + 4], 0
10017f3f  cmp eax, ebp
10017f41  mov byte ptr [esp + 8], 0xff
10017f46  jle 0x10018057
10017f4c  mov ecx, dword ptr [esp + 0x10]
10017f50  push edi
10017f51  push esi
10017f52  push ebx
10017f53  lea esi, [ecx + 8]
10017f56  mov edi, eax
10017f58  jmp 0x10017f5c
10017f5a  xor ebp, ebp
10017f5c  fld dword ptr [esi]
10017f5e  fcomp dword ptr [0x1003ba18]
10017f64  fld dword ptr [esi - 8]
10017f67  fld dword ptr [esi - 4]
10017f6a  fld dword ptr [0x1003ba24]
10017f70  fxch st(2)
10017f72  fmul dword ptr [0x1003ba1c]
10017f78  fxch st(1)
10017f7a  fmul dword ptr [0x1003ba20]
10017f80  fxch st(2)
10017f82  fmul dword ptr [esi]
10017f84  fxch st(2)
10017f86  fstp dword ptr [esp + 0x20]
10017f8a  fnstsw ax
10017f8c  test ah, 0x41
10017f8f  fxch st(1)
10017f91  jne 0x10017f9a
10017f93  mov ecx, 1
10017f98  jmp 0x10017f9c
10017f9a  xor ecx, ecx
10017f9c  fcom dword ptr [0x1001a1dc]
10017fa2  fnstsw ax
10017fa4  test ah, 1
10017fa7  je 0x10017fb0
10017fa9  mov ebx, 1
10017fae  jmp 0x10017fb2
10017fb0  xor ebx, ebx
10017fb2  fld dword ptr [esp + 0x20]
10017fb6  fld st(1)
10017fb8  fxch st(1)
10017fba  fchs 
10017fbc  fxch st(1)
10017fbe  fcompp 
10017fc0  mov dword ptr [esp + 0x1c], 1
10017fc8  fnstsw ax
10017fca  test ah, 1
10017fcd  jne 0x10017fd3
10017fcf  mov dword ptr [esp + 0x1c], ebp
10017fd3  fcom dword ptr [esp + 0x20]
10017fd7  mov dword ptr [esp + 0x20], 1
10017fdf  fnstsw ax
10017fe1  test ah, 1
10017fe4  jne 0x10017fea
10017fe6  mov dword ptr [esp + 0x20], ebp
10017fea  fld st(1)
10017fec  fld st(1)
10017fee  fxch st(1)
10017ff0  fchs 
10017ff2  fxch st(1)
10017ff4  fcompp 
10017ff6  fnstsw ax
10017ff8  test ah, 1
10017ffb  je 0x10018004
10017ffd  mov edx, 1
10018002  jmp 0x10018006
10018004  xor edx, edx
10018006  fcomp st(1)
10018008  fnstsw ax
1001800a  test ah, 1
1001800d  fstp st(0)
1001800f  je 0x10018018
10018011  mov eax, 1
10018016  jmp 0x1001801a
10018018  xor eax, eax
1001801a  shl cl, 1
1001801c  add cl, bl
1001801e  mov bl, byte ptr [esp + 0x1c]
10018022  shl cl, 1
10018024  add cl, bl
10018026  mov bl, byte ptr [esp + 0x20]
1001802a  shl cl, 1
1001802c  add cl, bl
1001802e  mov bl, byte ptr [esp + 0x10]
10018032  shl cl, 1
10018034  add cl, dl
10018036  mov dl, byte ptr [esp + 0x14]
1001803a  shl cl, 1
1001803c  add cl, al
1001803e  add esi, 0xc
10018041  or bl, cl
10018043  and dl, cl
10018045  dec edi
10018046  mov byte ptr [esp + 0x10], bl
1001804a  mov byte ptr [esp + 0x14], dl
1001804e  jne 0x10017f5a
10018054  pop ebx
10018055  pop esi
10018056  pop edi
10018057  mov eax, dword ptr [esp + 4]
1001805b  mov edx, dword ptr [esp + 8]
1001805f  and eax, 0xff
10018064  and edx, 0xff
1001806a  shl eax, 8
1001806d  add eax, edx
1001806f  pop ebp
10018070  add esp, 8
10018073  ret 
