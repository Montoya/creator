1000f5d0  mov al, byte ptr [0x1003b9e4]
1000f5d5  sub esp, 0xb4
1000f5db  push ebx
1000f5dc  push ebp
1000f5dd  push esi
1000f5de  push edi
1000f5df  xor edi, edi
1000f5e1  xor esi, esi
1000f5e3  test al, 1
1000f5e5  jne 0x1000f600
1000f5e7  test byte ptr [0x1001bbb8], 2
1000f5ee  je 0x1000fc43
1000f5f4  cmp dword ptr [0x1003b998], edi
1000f5fa  jle 0x1000fc43
1000f600  mov dword ptr [0x1003c9cc], edi
1000f606  call 0x1000e520
1000f60b  call 0x1000e490
1000f610  mov dword ptr [0x1003c9bc], eax
1000f615  mov al, byte ptr [0x1003b9e4]
1000f61a  test al, 1
1000f61c  je 0x1000fb8a
1000f622  mov eax, dword ptr [0x1003d1f0]
1000f627  mov ecx, dword ptr [eax + 0x390]
1000f62d  lea eax, [esp + 0xb8]
1000f634  push eax
1000f635  mov dl, byte ptr [ecx]
1000f637  lea ecx, [esp + 0x40]
1000f63b  mov byte ptr [esp + 0x30], dl
1000f63f  lea edx, [esp + 0xc4]
1000f646  push ecx
1000f647  push edx
1000f648  call 0x1000e850
1000f64d  mov ecx, dword ptr [esp + 0x48]
1000f651  add esp, 0xc
1000f654  cmp ecx, edi
1000f656  jle 0x1000f6e0
1000f65c  mov eax, dword ptr [0x1003d1f0]
1000f661  mov edx, ecx
1000f663  imul edx, ecx
1000f666  fild dword ptr [esp + 0x3c]
1000f66a  mov eax, dword ptr [eax + 0x194]
1000f670  xor edi, edi
1000f672  mov dword ptr [esp + 0x24], edx
1000f676  movsx ecx, word ptr [eax + 0x32]
1000f67a  fild dword ptr [esp + 0x24]
1000f67e  mov di, word ptr [eax + 2]
1000f682  mov dword ptr [esp + 0x1c], ecx
1000f686  fild dword ptr [esp + 0x1c]
1000f68a  movsx edx, word ptr [eax + 0x34]
1000f68e  mov dword ptr [esp + 0x24], edi
1000f692  fild dword ptr [esp + 0x24]
1000f696  mov dword ptr [esp + 0x24], edx
1000f69a  fsub dword ptr [0x1001a174]
1000f6a0  fmulp st(1)
1000f6a2  fild dword ptr [esp + 0x24]
1000f6a6  fxch st(1)
1000f6a8  fmul dword ptr [0x1001b6e0]
1000f6ae  fxch st(1)
1000f6b0  fxch st(3)
1000f6b2  fxch st(2)
1000f6b4  fxch st(1)
1000f6b6  fmul qword ptr [0x1001a178]
1000f6bc  fxch st(3)
1000f6be  fdivp st(3)
1000f6c0  fxch st(1)
1000f6c2  fmulp st(2)
1000f6c4  fsubp st(1)
1000f6c6  fcom qword ptr [0x1001a180]
1000f6cc  fnstsw ax
1000f6ce  test ah, 1
1000f6d1  jne 0x1000f6de
1000f6d3  fsqrt 
1000f6d5  call 0x10019e30
1000f6da  mov esi, eax
1000f6dc  jmp 0x1000f6e0
1000f6de  fstp st(0)
1000f6e0  cmp esi, 0x1388
1000f6e6  jle 0x1000f6ed
1000f6e8  mov esi, 0x1388
1000f6ed  mov ecx, dword ptr [0x1001b6d8]
1000f6f3  mov eax, esi
1000f6f5  cdq 
1000f6f6  idiv ecx
1000f6f8  mov edi, dword ptr [esp + 0xc0]
1000f6ff  mov eax, edi
1000f701  sub esi, edx
1000f703  cdq 
1000f704  idiv ecx
1000f706  mov eax, ecx
1000f708  mov dword ptr [esp + 0x34], esi
1000f70c  mov ebx, edx
1000f70e  cdq 
1000f70f  and edx, 3
1000f712  add eax, edx
1000f714  sar eax, 2
1000f717  sub eax, ebx
1000f719  add eax, edi
1000f71b  mov edi, dword ptr [esp + 0xb8]
1000f722  mov dword ptr [esp + 0x20], eax
1000f726  mov eax, edi
1000f728  cdq 
1000f729  idiv ecx
1000f72b  mov eax, ecx
1000f72d  mov ebp, edx
1000f72f  cdq 
1000f730  and edx, 3
1000f733  add eax, edx
1000f735  sar eax, 2
1000f738  mov ebx, eax
1000f73a  mov eax, esi
1000f73c  neg ebx
1000f73e  cdq 
1000f73f  sub ebx, ebp
1000f741  sub eax, edx
1000f743  add ebx, edi
1000f745  mov edi, esi
1000f747  mov ebp, eax
1000f749  mov dword ptr [esp + 0x18], ebx
1000f74d  neg edi
1000f74f  sar ebp, 1
1000f751  cmp edi, esi
1000f753  mov dword ptr [esp + 0x10], ebp
1000f757  mov dword ptr [esp + 0x30], edi
1000f75b  mov dword ptr [esp + 0x28], edi
1000f75f  jg 0x1000f86f
1000f765  fild dword ptr [esp + 0x20]
1000f769  mov eax, esi
1000f76b  cdq 
1000f76c  fstp dword ptr [esp + 0x1c]
1000f770  fild dword ptr [esp + 0x18]
1000f774  sub eax, edx
1000f776  sar eax, 1
1000f778  fstp dword ptr [esp + 0x14]
1000f77c  neg eax
1000f77e  mov dword ptr [esp + 0xbc], eax
1000f785  mov al, byte ptr [esp + 0x2c]
1000f789  inc al
1000f78b  mov byte ptr [esp + 0x38], al
1000f78f  fild dword ptr [esp + 0x28]
1000f793  mov eax, ecx
1000f795  mov dword ptr [esp + 0x68], 0
1000f79d  fld dword ptr [esp + 0x1c]
1000f7a1  cdq 
1000f7a2  sub eax, edx
1000f7a4  sar eax, 1
1000f7a6  mov dword ptr [esp + 0x24], eax
1000f7aa  cmp edi, ebp
1000f7ac  fild dword ptr [esp + 0x24]
1000f7b0  fadd dword ptr [esp + 0x1c]
1000f7b4  fxch st(1)
1000f7b6  fadd st(2)
1000f7b8  fxch st(1)
1000f7ba  fadd st(2)
1000f7bc  fld dword ptr [0x1001a170]
1000f7c2  fld dword ptr [0x1001a170]
1000f7c8  fld dword ptr [0x1001a170]
1000f7ce  fxch st(4)
1000f7d0  fst dword ptr [esp + 0x4c]
1000f7d4  fxch st(3)
1000f7d6  fst dword ptr [esp + 0x64]
1000f7da  fxch st(2)
1000f7dc  fstp dword ptr [esp + 0x5c]
1000f7e0  fstp dword ptr [esp + 0x50]
1000f7e4  fxch st(2)
1000f7e6  fstp dword ptr [esp + 0x44]
1000f7ea  fstp dword ptr [esp + 0x40]
1000f7ee  fstp dword ptr [esp + 0x58]
1000f7f2  fstp st(0)
1000f7f4  jle 0x1000f7fa
1000f7f6  sub dword ptr [esp + 0x10], ecx
1000f7fa  fild dword ptr [esp + 0x10]
1000f7fe  fld dword ptr [esp + 0x14]
1000f802  fld dword ptr [esp + 0x14]
1000f806  mov eax, dword ptr [esp + 0xbc]
1000f80d  fadd st(2)
1000f80f  fxch st(1)
1000f811  fsub st(2)
1000f813  fxch st(1)
1000f815  cmp edi, eax
1000f817  fstp dword ptr [esp + 0x6c]
1000f81b  mov eax, dword ptr [esp + 0x6c]
1000f81f  fstp dword ptr [esp + 0x60]
1000f823  mov edx, dword ptr [esp + 0x60]
1000f827  mov dword ptr [esp + 0x48], eax
1000f82b  mov dword ptr [esp + 0x54], edx
1000f82f  fstp st(0)
1000f831  jge 0x1000f841
1000f833  mov eax, dword ptr [esp + 0x10]
1000f837  cmp eax, esi
1000f839  jge 0x1000f841
1000f83b  add eax, ecx
1000f83d  mov dword ptr [esp + 0x10], eax
1000f841  mov eax, dword ptr [esp + 0x38]
1000f845  push 1
1000f847  push eax
1000f848  lea ecx, [esp + 0x48]
1000f84c  push 4
1000f84e  push ecx
1000f84f  call 0x1000f3e0
1000f854  mov ecx, dword ptr [0x1001b6d8]
1000f85a  add esp, 0x10
1000f85d  add edi, ecx
1000f85f  cmp edi, esi
1000f861  mov dword ptr [esp + 0x28], edi
1000f865  jle 0x1000f78f
1000f86b  mov edi, dword ptr [esp + 0x30]
1000f86f  mov ebp, dword ptr [esp + 0x2c]
1000f873  cmp edi, esi
1000f875  mov dword ptr [esp + 0x28], edi
1000f879  jg 0x1000f95c
1000f87f  fild dword ptr [esp + 0x34]
1000f883  fild dword ptr [esp + 0x20]
1000f887  fild dword ptr [esp + 0x18]
1000f88b  fxch st(2)
1000f88d  fst dword ptr [esp + 0x1c]
1000f891  fld st(1)
1000f893  fxch st(1)
1000f895  fadd st(2)
1000f897  fxch st(1)
1000f899  fsub dword ptr [esp + 0x1c]
1000f89d  fxch st(3)
1000f89f  fstp dword ptr [esp + 0x14]
1000f8a3  fstp dword ptr [esp + 0x30]
1000f8a7  fxch st(1)
1000f8a9  fstp dword ptr [esp + 0x38]
1000f8ad  fstp st(0)
1000f8af  mov eax, ecx
1000f8b1  push 1
1000f8b3  fild dword ptr [esp + 0x2c]
1000f8b7  cdq 
1000f8b8  sub eax, edx
1000f8ba  push ebp
1000f8bb  sar eax, 1
1000f8bd  mov dword ptr [esp + 0x3c], eax
1000f8c1  lea edx, [esp + 0x48]
1000f8c5  fild dword ptr [esp + 0x3c]
1000f8c9  fld st(1)
1000f8cb  fxch st(1)
1000f8cd  fadd st(2)
1000f8cf  fld dword ptr [0x1001b6e0]
1000f8d5  fxch st(2)
1000f8d7  fadd dword ptr [esp + 0x1c]
1000f8db  fxch st(1)
1000f8dd  fadd dword ptr [esp + 0x1c]
1000f8e1  fxch st(2)
1000f8e3  fadd dword ptr [esp + 0x38]
1000f8e7  fld dword ptr [esp + 0x40]
1000f8eb  fld dword ptr [0x1001a170]
1000f8f1  fxch st(3)
1000f8f3  fst dword ptr [esp + 0x74]
1000f8f7  fxch st(4)
1000f8f9  fst dword ptr [esp + 0x5c]
1000f8fd  fxch st(2)
1000f8ff  fst dword ptr [esp + 0x54]
1000f903  fxch st(1)
1000f905  fst dword ptr [esp + 0x60]
1000f909  fxch st(3)
1000f90b  fstp dword ptr [esp + 0x4c]
1000f90f  fxch st(3)
1000f911  fstp dword ptr [esp + 0x50]
1000f915  push 4
1000f917  push edx
1000f918  fstp dword ptr [esp + 0x70]
1000f91c  fxch st(1)
1000f91e  fstp dword ptr [esp + 0x50]
1000f922  mov dword ptr [esp + 0x78], 0
1000f92a  mov dword ptr [esp + 0x6c], 0
1000f932  fstp dword ptr [esp + 0x74]
1000f936  mov dword ptr [esp + 0x60], 0
1000f93e  fstp st(0)
1000f940  call 0x1000f3e0
1000f945  mov ecx, dword ptr [0x1001b6d8]
1000f94b  add esp, 0x10
1000f94e  add edi, ecx
1000f950  cmp edi, esi
1000f952  mov dword ptr [esp + 0x28], edi
1000f956  jle 0x1000f8af
1000f95c  mov edi, esi
1000f95e  mov dword ptr [esp + 0x10], 0
1000f966  sar edi, 1
1000f968  add edi, esi
1000f96a  mov esi, dword ptr [esp + 0x20]
1000f96e  add edi, ecx
1000f970  mov eax, edi
1000f972  cdq 
1000f973  fld dword ptr [0x1001b6e0]
1000f979  idiv ecx
1000f97b  fmul dword ptr [0x1001a188]
1000f981  fstp dword ptr [esp + 0x2c]
1000f985  mov eax, ecx
1000f987  sub edi, edx
1000f989  cdq 
1000f98a  and edx, 3
1000f98d  mov dword ptr [esp + 0x30], edi
1000f991  add eax, edx
1000f993  sar eax, 2
1000f996  sub esi, eax
1000f998  add ebx, eax
1000f99a  mov eax, ecx
1000f99c  mov dword ptr [esp + 0x18], ebx
1000f9a0  cdq 
1000f9a1  fild dword ptr [esp + 0x18]
1000f9a5  sub eax, edx
1000f9a7  sub ebx, edi
1000f9a9  mov ecx, eax
1000f9ab  mov eax, edi
1000f9ad  fsub dword ptr [esp + 0x2c]
1000f9b1  cdq 
1000f9b2  sar ecx, 1
1000f9b4  idiv ecx
1000f9b6  fstp dword ptr [esp + 0x18]
1000f9ba  mov dword ptr [esp + 0x34], ebx
1000f9be  mov dword ptr [esp + 0x20], esi
1000f9c2  fild dword ptr [esp + 0x34]
1000f9c6  fsub dword ptr [esp + 0x2c]
1000f9ca  fstp dword ptr [esp + 0x14]
1000f9ce  fild dword ptr [esp + 0x20]
1000f9d2  fld st(0)
1000f9d4  fsub dword ptr [0x1001a18c]
1000f9da  fstp dword ptr [esp + 0x1c]
1000f9de  fsub dword ptr [0x1001a190]
1000f9e4  fstp dword ptr [esp + 0x28]
1000f9e8  fild dword ptr [esp + 0x30]
1000f9ec  test eax, eax
1000f9ee  fstp dword ptr [esp + 0x20]
1000f9f2  jl 0x1000fb88
1000f9f8  fld dword ptr [esp + 0x20]
1000f9fc  fld dword ptr [esp + 0x20]
1000fa00  fadd dword ptr [esp + 0x1c]
1000fa04  fxch st(1)
1000fa06  fadd dword ptr [esp + 0x28]
1000fa0a  fxch st(1)
1000fa0c  lea esi, [eax + 1]
1000fa0f  fstp dword ptr [esp + 0x34]
1000fa13  fstp dword ptr [esp + 0x30]
1000fa17  fld dword ptr [esp + 0x1c]
1000fa1b  fld dword ptr [esp + 0x28]
1000fa1f  fadd dword ptr [esp + 0x10]
1000fa23  fxch st(1)
1000fa25  fadd dword ptr [esp + 0x10]
1000fa29  fld dword ptr [0x1001a170]
1000fa2f  fld dword ptr [0x1001a170]
1000fa35  fxch st(3)
1000fa37  fst dword ptr [esp + 0x24]
1000fa3b  fld st(2)
1000fa3d  fxch st(1)
1000fa3f  fsub dword ptr [esp + 0x20]
1000fa43  fxch st(1)
1000fa45  fsub dword ptr [esp + 0x20]
1000fa49  fld dword ptr [0x1001a170]
1000fa4f  fld dword ptr [0x1001a170]
1000fa55  fxch st(4)
1000fa57  fstp dword ptr [esp + 0x68]
1000fa5b  fxch st(5)
1000fa5d  fstp dword ptr [esp + 0x5c]
1000fa61  fld dword ptr [esp + 0x24]
1000fa65  fxch st(5)
1000fa67  fstp dword ptr [esp + 0x50]
1000fa6b  fld dword ptr [esp + 0x18]
1000fa6f  fxch st(3)
1000fa71  fstp dword ptr [esp + 0x44]
1000fa75  fld dword ptr [esp + 0x18]
1000fa79  fxch st(2)
1000fa7b  fstp dword ptr [esp + 0x40]
1000fa7f  fld dword ptr [esp + 0x14]
1000fa83  fxch st(1)
1000fa85  fstp dword ptr [esp + 0x4c]
1000fa89  fld dword ptr [esp + 0x14]
1000fa8d  fxch st(4)
1000fa8f  fstp dword ptr [esp + 0x58]
1000fa93  fxch st(4)
1000fa95  fstp dword ptr [esp + 0x64]
1000fa99  fxch st(1)
1000fa9b  fstp dword ptr [esp + 0x54]
1000fa9f  push 1
1000faa1  push ebp
1000faa2  fstp dword ptr [esp + 0x50]
1000faa6  fxch st(1)
1000faa8  fstp dword ptr [esp + 0x68]
1000faac  lea edx, [esp + 0x48]
1000fab0  push 4
1000fab2  fstp dword ptr [esp + 0x78]
1000fab6  push edx
1000fab7  call 0x1000f3e0
1000fabc  fld dword ptr [esp + 0x38]
1000fac0  fld dword ptr [esp + 0x2c]
1000fac4  fld dword ptr [esp + 0x44]
1000fac8  fld dword ptr [esp + 0x40]
1000facc  fxch st(3)
1000face  fsub dword ptr [esp + 0x20]
1000fad2  fxch st(2)
1000fad4  fsub dword ptr [esp + 0x20]
1000fad8  fxch st(1)
1000fada  fsub dword ptr [esp + 0x20]
1000fade  fxch st(3)
1000fae0  fsub dword ptr [esp + 0x20]
1000fae4  fld dword ptr [esp + 0x24]
1000fae8  fld dword ptr [esp + 0x24]
1000faec  fxch st(4)
1000faee  fstp dword ptr [esp + 0x5c]
1000faf2  fld dword ptr [esp + 0x28]
1000faf6  fxch st(3)
1000faf8  fstp dword ptr [esp + 0x50]
1000fafc  fld dword ptr [esp + 0x28]
1000fb00  fxch st(5)
1000fb02  fstp dword ptr [esp + 0x74]
1000fb06  add esp, 0x10
1000fb09  lea eax, [esp + 0x40]
1000fb0d  mov dword ptr [esp + 0x68], 0
1000fb15  mov dword ptr [esp + 0x5c], 0
1000fb1d  push 1
1000fb1f  push ebp
1000fb20  mov dword ptr [esp + 0x58], 0
1000fb28  mov dword ptr [esp + 0x4c], 0
1000fb30  fxch st(1)
1000fb32  push 4
1000fb34  fstp dword ptr [esp + 0x64]
1000fb38  push eax
1000fb39  fstp dword ptr [esp + 0x64]
1000fb3d  fxch st(1)
1000fb3f  fstp dword ptr [esp + 0x58]
1000fb43  fstp dword ptr [esp + 0x70]
1000fb47  fstp dword ptr [esp + 0x7c]
1000fb4b  call 0x1000f3e0
1000fb50  fld dword ptr [esp + 0x3c]
1000fb54  fld dword ptr [esp + 0x3c]
1000fb58  fld dword ptr [esp + 0x3c]
1000fb5c  fxch st(2)
1000fb5e  fadd dword ptr [esp + 0x20]
1000fb62  fxch st(1)
1000fb64  fadd dword ptr [esp + 0x28]
1000fb68  fxch st(2)
1000fb6a  fadd dword ptr [esp + 0x24]
1000fb6e  fxch st(1)
1000fb70  fstp dword ptr [esp + 0x20]
1000fb74  fxch st(1)
1000fb76  fstp dword ptr [esp + 0x28]
1000fb7a  add esp, 0x10
1000fb7d  dec esi
1000fb7e  fstp dword ptr [esp + 0x14]
1000fb82  jne 0x1000fa17
1000fb88  xor edi, edi
1000fb8a  test byte ptr [0x1001bce8], 2
1000fb91  je 0x1000fc33
1000fb97  test byte ptr [0x1001bbb8], 2
1000fb9e  je 0x1000fc33
1000fba4  mov edx, dword ptr [0x1003b998]
1000fbaa  cmp edx, edi
1000fbac  jle 0x1000fc33
1000fbb2  mov esi, dword ptr [0x1003b9ac]
1000fbb8  xor ebx, ebx
1000fbba  cmp edx, edi
1000fbbc  jle 0x1000fc33
1000fbbe  add esi, 4
1000fbc1  test byte ptr [esi - 2], 2
1000fbc5  jne 0x1000fc2b
1000fbc7  mov ecx, dword ptr [esi + 0x2c]
1000fbca  mov eax, dword ptr [esi + 0x38]
1000fbcd  cmp ecx, eax
1000fbcf  jne 0x1000fc2b
1000fbd1  mov eax, dword ptr [esi]
1000fbd3  xor ecx, ecx
1000fbd5  cmp eax, edi
1000fbd7  jle 0x1000fc2b
1000fbd9  xor eax, eax
1000fbdb  mov ebp, dword ptr [esi + 8]
1000fbde  inc ecx
1000fbdf  fild dword ptr [ebp + eax]
1000fbe3  add eax, 0xc
1000fbe6  fadd dword ptr [0x1003ba40]
1000fbec  fstp dword ptr [esp + eax + 0x34]
1000fbf0  mov dword ptr [esp + eax + 0x38], edi
1000fbf4  mov ebp, dword ptr [esi + 8]
1000fbf7  fild dword ptr [ebp + eax - 4]
1000fbfb  fadd dword ptr [0x1003ba48]
1000fc01  fstp dword ptr [esp + eax + 0x3c]
1000fc05  mov ebp, dword ptr [esi]
1000fc07  cmp ecx, ebp
1000fc09  jl 0x1000fbdb
1000fc0b  mov eax, ebp
1000fc0d  cmp eax, edi
1000fc0f  jle 0x1000fc2b
1000fc11  mov dx, word ptr [esi]
1000fc14  push 1
1000fc16  push edi
1000fc17  lea eax, [esp + 0x48]
1000fc1b  push edx
1000fc1c  push eax
1000fc1d  call 0x1000f3e0
1000fc22  mov edx, dword ptr [0x1003b998]
1000fc28  add esp, 0x10
1000fc2b  add esi, 0x44
1000fc2e  inc ebx
1000fc2f  cmp ebx, edx
1000fc31  jl 0x1000fbc1
1000fc33  push 1
1000fc35  push 1
1000fc37  push edi
1000fc38  push edi
1000fc39  push -1
1000fc3b  call 0x1000e920
1000fc40  add esp, 0x14
1000fc43  pop edi
1000fc44  pop esi
1000fc45  pop ebp
1000fc46  pop ebx
1000fc47  add esp, 0xb4
1000fc4d  ret 
