1000c370  sub esp, 0x14
1000c373  mov eax, dword ptr [0x1003d1f0]
1000c378  mov dword ptr [esp + 0x10], 0x3f800000
1000c380  movsx edx, word ptr [esp + 0x18]
1000c385  mov eax, dword ptr [eax + 0x194]
1000c38b  mov dword ptr [esp + 0x18], edx
1000c38f  movsx ecx, word ptr [eax + 0x34]
1000c393  movsx edx, word ptr [eax + 0x30]
1000c397  mov dword ptr [esp], ecx
1000c39b  xor ecx, ecx
1000c39d  fild dword ptr [esp]
1000c3a1  mov cx, word ptr [eax + 4]
1000c3a5  fild dword ptr [esp + 0x18]
1000c3a9  mov dword ptr [esp + 0x18], ecx
1000c3ad  xor ecx, ecx
1000c3af  mov cx, word ptr [eax]
1000c3b2  fisub dword ptr [esp + 0x18]
1000c3b6  imul edx, ecx
1000c3b9  mov dword ptr [esp + 0x18], edx
1000c3bd  xor ecx, ecx
1000c3bf  fmul st(1)
1000c3c1  fidiv dword ptr [esp + 0x18]
1000c3c5  movsx edx, word ptr [esp + 0x1c]
1000c3ca  mov cx, word ptr [eax + 6]
1000c3ce  mov dword ptr [esp + 0x18], edx
1000c3d2  movsx edx, word ptr [eax + 0x32]
1000c3d6  fstp dword ptr [esp + 8]
1000c3da  fild dword ptr [esp + 0x18]
1000c3de  mov dword ptr [esp + 0x18], ecx
1000c3e2  xor ecx, ecx
1000c3e4  mov cx, word ptr [eax + 2]
1000c3e8  fisub dword ptr [esp + 0x18]
1000c3ec  imul edx, ecx
1000c3ef  fmul st(1)
1000c3f1  mov dword ptr [esp + 0x18], edx
1000c3f5  mov cx, word ptr [eax + 0x58]
1000c3f9  test cx, cx
1000c3fc  fchs 
1000c3fe  fidiv dword ptr [esp + 0x18]
1000c402  fstp dword ptr [esp + 0xc]
1000c406  fstp st(0)
1000c408  je 0x1000c46d
1000c40a  fld dword ptr [esp + 0xc]
1000c40e  fld dword ptr [esp + 0xc]
1000c412  movsx edx, cx
1000c415  mov dword ptr [esp + 0x18], edx
1000c419  fild dword ptr [esp + 0x18]
1000c41d  fld dword ptr [esp + 8]
1000c421  fld dword ptr [esp + 8]
1000c425  fxch st(2)
1000c427  fmul qword ptr [0x1001a138]
1000c42d  fst qword ptr [esp]
1000c431  fld qword ptr [esp]
1000c435  fxch st(1)
1000c437  fcos 
1000c439  fstp dword ptr [esp + 0x18]
1000c43d  fxch st(3)
1000c43f  fmul dword ptr [esp + 0x18]
1000c443  fxch st(3)
1000c445  fsin 
1000c447  fxch st(2)
1000c449  fmul dword ptr [esp + 0x18]
1000c44d  fxch st(2)
1000c44f  fstp dword ptr [esp + 0x18]
1000c453  fmul dword ptr [esp + 0x18]
1000c457  fxch st(3)
1000c459  fmul dword ptr [esp + 0x18]
1000c45d  fxch st(3)
1000c45f  faddp st(2)
1000c461  fxch st(2)
1000c463  fsubp st(2)
1000c465  fstp dword ptr [esp + 0xc]
1000c469  fstp dword ptr [esp + 8]
1000c46d  mov cx, word ptr [eax + 0x54]
1000c471  test cx, cx
1000c474  je 0x1000c4c5
1000c476  fld dword ptr [esp + 0xc]
1000c47a  fld dword ptr [esp + 0xc]
1000c47e  movsx ecx, cx
1000c481  mov dword ptr [esp + 0x18], ecx
1000c485  fild dword ptr [esp + 0x18]
1000c489  fmul qword ptr [0x1001a138]
1000c48f  fld st(0)
1000c491  fcos 
1000c493  fxch st(1)
1000c495  fsin 
1000c497  fxch st(1)
1000c499  fstp dword ptr [esp + 0x1c]
1000c49d  fxch st(1)
1000c49f  fmul dword ptr [esp + 0x1c]
1000c4a3  fxch st(1)
1000c4a5  fstp dword ptr [esp + 0x18]
1000c4a9  fxch st(1)
1000c4ab  fmul dword ptr [esp + 0x18]
1000c4af  fxch st(1)
1000c4b1  fsub dword ptr [esp + 0x18]
1000c4b5  fxch st(1)
1000c4b7  fadd dword ptr [esp + 0x1c]
1000c4bb  fxch st(1)
1000c4bd  fstp dword ptr [esp + 0xc]
1000c4c1  fstp dword ptr [esp + 0x10]
1000c4c5  mov cx, word ptr [eax + 0x56]
1000c4c9  test cx, cx
1000c4cc  je 0x1000c531
1000c4ce  fld dword ptr [esp + 8]
1000c4d2  fld dword ptr [esp + 8]
1000c4d6  movsx edx, cx
1000c4d9  mov dword ptr [esp + 0x18], edx
1000c4dd  fild dword ptr [esp + 0x18]
1000c4e1  fld dword ptr [esp + 0x10]
1000c4e5  fld dword ptr [esp + 0x10]
1000c4e9  fxch st(2)
1000c4eb  fmul qword ptr [0x1001a138]
1000c4f1  fst qword ptr [esp]
1000c4f5  fld qword ptr [esp]
1000c4f9  fxch st(1)
1000c4fb  fcos 
1000c4fd  fstp dword ptr [esp + 0x18]
1000c501  fxch st(3)
1000c503  fmul dword ptr [esp + 0x18]
1000c507  fxch st(3)
1000c509  fsin 
1000c50b  fxch st(2)
1000c50d  fmul dword ptr [esp + 0x18]
1000c511  fxch st(2)
1000c513  fstp dword ptr [esp + 0x18]
1000c517  fmul dword ptr [esp + 0x18]
1000c51b  fxch st(3)
1000c51d  fmul dword ptr [esp + 0x18]
1000c521  fxch st(3)
1000c523  fsubp st(2)
1000c525  fxch st(2)
1000c527  faddp st(2)
1000c529  fstp dword ptr [esp + 8]
1000c52d  fstp dword ptr [esp + 0x10]
1000c531  mov cx, word ptr [eax + 0x52]
1000c535  test cx, cx
1000c538  je 0x1000c59d
1000c53a  fld dword ptr [esp + 0xc]
1000c53e  fld dword ptr [esp + 0xc]
1000c542  movsx ecx, cx
1000c545  mov dword ptr [esp + 0x18], ecx
1000c549  fild dword ptr [esp + 0x18]
1000c54d  fld dword ptr [esp + 8]
1000c551  fld dword ptr [esp + 8]
1000c555  fxch st(2)
1000c557  fmul qword ptr [0x1001a138]
1000c55d  fst qword ptr [esp]
1000c561  fld qword ptr [esp]
1000c565  fxch st(1)
1000c567  fcos 
1000c569  fstp dword ptr [esp + 0x18]
1000c56d  fxch st(3)
1000c56f  fmul dword ptr [esp + 0x18]
1000c573  fxch st(3)
1000c575  fsin 
1000c577  fxch st(2)
1000c579  fmul dword ptr [esp + 0x18]
1000c57d  fxch st(2)
1000c57f  fstp dword ptr [esp + 0x18]
1000c583  fmul dword ptr [esp + 0x18]
1000c587  fxch st(3)
1000c589  fmul dword ptr [esp + 0x18]
1000c58d  fxch st(3)
1000c58f  faddp st(2)
1000c591  fxch st(2)
1000c593  fsubp st(2)
1000c595  fstp dword ptr [esp + 0xc]
1000c599  fstp dword ptr [esp + 8]
1000c59d  mov cx, word ptr [eax + 0x4e]
1000c5a1  test cx, cx
1000c5a4  je 0x1000c609
1000c5a6  fld dword ptr [esp + 0x10]
1000c5aa  fld dword ptr [esp + 0x10]
1000c5ae  movsx edx, cx
1000c5b1  mov dword ptr [esp + 0x18], edx
1000c5b5  fild dword ptr [esp + 0x18]
1000c5b9  fld dword ptr [esp + 0xc]
1000c5bd  fld dword ptr [esp + 0xc]
1000c5c1  fxch st(2)
1000c5c3  fmul qword ptr [0x1001a138]
1000c5c9  fst qword ptr [esp]
1000c5cd  fld qword ptr [esp]
1000c5d1  fxch st(1)
1000c5d3  fcos 
1000c5d5  fstp dword ptr [esp + 0x18]
1000c5d9  fxch st(3)
1000c5db  fmul dword ptr [esp + 0x18]
1000c5df  fxch st(3)
1000c5e1  fsin 
1000c5e3  fxch st(2)
1000c5e5  fmul dword ptr [esp + 0x18]
1000c5e9  fxch st(2)
1000c5eb  fstp dword ptr [esp + 0x18]
1000c5ef  fmul dword ptr [esp + 0x18]
1000c5f3  fxch st(3)
1000c5f5  fmul dword ptr [esp + 0x18]
1000c5f9  fxch st(3)
1000c5fb  faddp st(2)
1000c5fd  fxch st(2)
1000c5ff  fsubp st(2)
1000c601  fstp dword ptr [esp + 0x10]
1000c605  fstp dword ptr [esp + 0xc]
1000c609  mov ax, word ptr [eax + 0x50]
1000c60d  test ax, ax
1000c610  je 0x1000c675
1000c612  fld dword ptr [esp + 8]
1000c616  fld dword ptr [esp + 8]
1000c61a  movsx eax, ax
1000c61d  mov dword ptr [esp + 0x18], eax
1000c621  fild dword ptr [esp + 0x18]
1000c625  fld dword ptr [esp + 0x10]
1000c629  fld dword ptr [esp + 0x10]
1000c62d  fxch st(2)
1000c62f  fmul qword ptr [0x1001a138]
1000c635  fst qword ptr [esp]
1000c639  fld qword ptr [esp]
1000c63d  fxch st(1)
1000c63f  fcos 
1000c641  fstp dword ptr [esp + 0x18]
1000c645  fxch st(3)
1000c647  fmul dword ptr [esp + 0x18]
1000c64b  fxch st(3)
1000c64d  fsin 
1000c64f  fxch st(2)
1000c651  fmul dword ptr [esp + 0x18]
1000c655  fxch st(2)
1000c657  fstp dword ptr [esp + 0x18]
1000c65b  fmul dword ptr [esp + 0x18]
1000c65f  fxch st(3)
1000c661  fmul dword ptr [esp + 0x18]
1000c665  fxch st(3)
1000c667  fsubp st(2)
1000c669  fxch st(2)
1000c66b  faddp st(2)
1000c66d  fstp dword ptr [esp + 8]
1000c671  fstp dword ptr [esp + 0x10]
1000c675  mov ecx, dword ptr [esp + 0x20]
1000c679  mov edx, dword ptr [esp + 8]
1000c67d  mov eax, dword ptr [esp + 0xc]
1000c681  mov dword ptr [ecx], edx
1000c683  mov edx, dword ptr [esp + 0x10]
1000c687  mov dword ptr [ecx + 4], eax
1000c68a  mov dword ptr [ecx + 8], edx
1000c68d  add esp, 0x14
1000c690  ret 
