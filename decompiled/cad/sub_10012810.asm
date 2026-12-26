10012810  sub esp, 0x8c
10012816  mov ecx, dword ptr [esp + 0x90]
1001281d  push ebx
1001281e  mov ebx, dword ptr [esp + 0x98]
10012825  push ebp
10012826  push esi
10012827  push edi
10012828  mov edi, ecx
1001282a  mov ebp, ebx
1001282c  mov dword ptr [esp + 0x24], 0
10012834  mov edx, dword ptr [edi + 0x10]
10012837  xor eax, eax
10012839  cmp edx, eax
1001283b  mov dword ptr [esp + 0x34], eax
1001283f  jle 0x100129f4
10012845  mov ecx, dword ptr [edi + 4]
10012848  mov edx, dword ptr [edi + 0x14]
1001284b  lea eax, [eax + eax*2]
1001284e  mov si, word ptr [edx + eax*2]
10012852  lea eax, [edx + eax*2]
10012855  movsx esi, si
10012858  mov dx, word ptr [eax + 2]
1001285c  mov ax, word ptr [eax + 4]
10012860  movsx edx, dx
10012863  lea esi, [esi + esi*2]
10012866  lea edx, [edx + edx*2]
10012869  shl esi, 2
1001286c  fld dword ptr [ecx + edx*4]
1001286f  fsub dword ptr [esi + ecx]
10012872  lea edx, [ecx + edx*4]
10012875  movsx eax, ax
10012878  fst dword ptr [esp + 0x44]
1001287c  fld dword ptr [edx + 4]
1001287f  fsub dword ptr [esi + ecx + 4]
10012883  lea eax, [eax + eax*2]
10012886  lea eax, [ecx + eax*4]
10012889  fstp dword ptr [esp + 0x48]
1001288d  fld dword ptr [edx + 8]
10012890  fsub dword ptr [esi + ecx + 8]
10012894  fstp dword ptr [esp + 0x4c]
10012898  fld dword ptr [eax]
1001289a  fsub dword ptr [esi + ecx]
1001289d  fstp dword ptr [esp + 0x74]
100128a1  fld dword ptr [eax + 4]
100128a4  fsub dword ptr [esi + ecx + 4]
100128a8  fstp dword ptr [esp + 0x78]
100128ac  fld dword ptr [eax + 8]
100128af  fsub dword ptr [esi + ecx + 8]
100128b3  fstp dword ptr [esp + 0x7c]
100128b7  fcomp dword ptr [0x1001a1a0]
100128bd  fnstsw ax
100128bf  test ah, 0x40
100128c2  je 0x100128ea
100128c4  fld dword ptr [esp + 0x48]
100128c8  fcomp dword ptr [0x1001a1a0]
100128ce  fnstsw ax
100128d0  test ah, 0x40
100128d3  je 0x100128ea
100128d5  fld dword ptr [esp + 0x4c]
100128d9  fcomp dword ptr [0x1001a1a0]
100128df  fnstsw ax
100128e1  test ah, 0x40
100128e4  jne 0x100129d6
100128ea  fld dword ptr [esp + 0x74]
100128ee  fcomp dword ptr [0x1001a1a0]
100128f4  fnstsw ax
100128f6  test ah, 0x40
100128f9  je 0x10012921
100128fb  fld dword ptr [esp + 0x78]
100128ff  fcomp dword ptr [0x1001a1a0]
10012905  fnstsw ax
10012907  test ah, 0x40
1001290a  je 0x10012921
1001290c  fld dword ptr [esp + 0x7c]
10012910  fcomp dword ptr [0x1001a1a0]
10012916  fnstsw ax
10012918  test ah, 0x40
1001291b  jne 0x100129d6
10012921  lea ecx, [esp + 0x5c]
10012925  lea edx, [esp + 0x74]
10012929  push ecx
1001292a  lea eax, [esp + 0x48]
1001292e  push edx
1001292f  push eax
10012930  call 0x1000c2b0
10012935  mov ecx, dword ptr [edi + 4]
10012938  add esp, 0xc
1001293b  add esi, ecx
1001293d  mov edx, dword ptr [esi]
1001293f  mov dword ptr [esp + 0x68], edx
10012943  mov eax, dword ptr [esi + 4]
10012946  mov dword ptr [esp + 0x6c], eax
1001294a  mov edx, dword ptr [esi + 8]
1001294d  xor esi, esi
1001294f  mov dword ptr [esp + 0x70], edx
10012953  mov edx, dword ptr [ebp]
10012956  test edx, edx
10012958  jle 0x100129c1
1001295a  mov ebx, dword ptr [ebp + 4]
1001295d  xor eax, eax
1001295f  lea eax, [eax + eax*2]
10012962  fld dword ptr [ebx + eax*4]
10012965  fsub dword ptr [esp + 0x68]
10012969  fld dword ptr [ebx + eax*4 + 4]
1001296d  lea eax, [ebx + eax*4]
10012970  fsub dword ptr [esp + 0x6c]
10012974  fxch st(1)
10012976  fmul dword ptr [esp + 0x5c]
1001297a  fld dword ptr [eax + 8]
1001297d  fsub dword ptr [esp + 0x70]
10012981  fxch st(2)
10012983  fmul dword ptr [esp + 0x60]
10012987  fadd st(1)
10012989  fxch st(2)
1001298b  fmul dword ptr [esp + 0x64]
1001298f  fxch st(2)
10012991  fstp dword ptr [esp + 0x10]
10012995  fxch st(1)
10012997  fadd dword ptr [esp + 0x10]
1001299b  fstp dword ptr [esp + 0x10]
1001299f  fstp st(0)
100129a1  fld dword ptr [esp + 0x10]
100129a5  fcomp dword ptr [0x1001a1a0]
100129ab  fnstsw ax
100129ad  test ah, 1
100129b0  jne 0x100129ba
100129b2  inc esi
100129b3  movsx eax, si
100129b6  cmp eax, edx
100129b8  jl 0x1001295f
100129ba  mov ebx, dword ptr [esp + 0xa4]
100129c1  fld dword ptr [esp + 0x10]
100129c5  fcomp dword ptr [0x1001a1a0]
100129cb  fnstsw ax
100129cd  test ah, 1
100129d0  je 0x100130a7
100129d6  mov eax, dword ptr [esp + 0x34]
100129da  mov edx, dword ptr [edi + 0x10]
100129dd  inc eax
100129de  mov dword ptr [esp + 0x34], eax
100129e2  movsx eax, ax
100129e5  cmp eax, edx
100129e7  jl 0x10012848
100129ed  mov ecx, dword ptr [esp + 0xa0]
100129f4  mov eax, dword ptr [esp + 0x24]
100129f8  mov edi, ebx
100129fa  inc eax
100129fb  mov ebp, ecx
100129fd  cmp ax, 2
10012a01  mov dword ptr [esp + 0x24], eax
10012a05  jl 0x10012834
10012a0b  mov edx, dword ptr [ecx + 8]
10012a0e  xor eax, eax
10012a10  cmp edx, eax
10012a12  mov dword ptr [esp + 0x34], 0x7b4097ce
10012a1a  mov dword ptr [esp + 0x24], eax
10012a1e  jle 0x10012d60
10012a24  mov ecx, dword ptr [ecx + 0xc]
10012a27  mov edi, dword ptr [esp + 0xa0]
10012a2e  mov dx, word ptr [ecx + eax*4]
10012a32  lea eax, [ecx + eax*4]
10012a35  mov ecx, dword ptr [edi + 4]
10012a38  mov ax, word ptr [eax + 2]
10012a3c  movsx edx, dx
10012a3f  movsx eax, ax
10012a42  lea edx, [edx + edx*2]
10012a45  lea eax, [eax + eax*2]
10012a48  lea edx, [ecx + edx*4]
10012a4b  lea ecx, [ecx + eax*4]
10012a4e  mov esi, dword ptr [edx]
10012a50  mov dword ptr [esp + 0x28], esi
10012a54  mov esi, dword ptr [edx + 4]
10012a57  mov dword ptr [esp + 0x2c], esi
10012a5b  xor esi, esi
10012a5d  mov edx, dword ptr [edx + 8]
10012a60  mov dword ptr [esp + 0x30], edx
10012a64  mov edx, dword ptr [ecx]
10012a66  mov dword ptr [esp + 0x38], edx
10012a6a  fld dword ptr [esp + 0x38]
10012a6e  fsub dword ptr [esp + 0x28]
10012a72  mov eax, dword ptr [ecx + 4]
10012a75  mov dword ptr [esp + 0x3c], eax
10012a79  mov eax, dword ptr [ebx + 8]
10012a7c  mov ecx, dword ptr [ecx + 8]
10012a7f  fstp dword ptr [esp + 0x44]
10012a83  fld dword ptr [esp + 0x3c]
10012a87  fsub dword ptr [esp + 0x2c]
10012a8b  mov dword ptr [esp + 0x40], ecx
10012a8f  test eax, eax
10012a91  fstp dword ptr [esp + 0x48]
10012a95  fld dword ptr [esp + 0x40]
10012a99  fsub dword ptr [esp + 0x30]
10012a9d  fstp dword ptr [esp + 0x4c]
10012aa1  jle 0x10012d42
10012aa7  xor eax, eax
10012aa9  mov edx, dword ptr [ebx + 0xc]
10012aac  mov ecx, dword ptr [ebx + 4]
10012aaf  lea eax, [edx + eax*4]
10012ab2  mov dx, word ptr [eax]
10012ab5  mov ax, word ptr [eax + 2]
10012ab9  movsx edx, dx
10012abc  movsx eax, ax
10012abf  lea edx, [edx + edx*2]
10012ac2  lea eax, [eax + eax*2]
10012ac5  lea edx, [ecx + edx*4]
10012ac8  lea ecx, [ecx + eax*4]
10012acb  mov ebp, dword ptr [edx]
10012acd  mov dword ptr [esp + 0x14], ebp
10012ad1  mov ebp, dword ptr [edx + 4]
10012ad4  mov dword ptr [esp + 0x18], ebp
10012ad8  mov edx, dword ptr [edx + 8]
10012adb  mov dword ptr [esp + 0x1c], edx
10012adf  mov edx, dword ptr [ecx]
10012ae1  mov dword ptr [esp + 0x38], edx
10012ae5  lea edx, [esp + 0x50]
10012ae9  fld dword ptr [esp + 0x38]
10012aed  fsub dword ptr [esp + 0x14]
10012af1  mov eax, dword ptr [ecx + 4]
10012af4  push edx
10012af5  mov dword ptr [esp + 0x40], eax
10012af9  lea eax, [esp + 0x78]
10012afd  mov ecx, dword ptr [ecx + 8]
10012b00  push eax
10012b01  fstp dword ptr [esp + 0x7c]
10012b05  fld dword ptr [esp + 0x44]
10012b09  fsub dword ptr [esp + 0x20]
10012b0d  mov dword ptr [esp + 0x48], ecx
10012b11  lea ecx, [esp + 0x4c]
10012b15  push ecx
10012b16  fstp dword ptr [esp + 0x84]
10012b1d  fld dword ptr [esp + 0x4c]
10012b21  fsub dword ptr [esp + 0x28]
10012b25  fstp dword ptr [esp + 0x88]
10012b2c  call 0x1000c2b0
10012b31  add esp, 0xc
10012b34  lea edx, [esp + 0x50]
10012b38  lea eax, [esp + 0x50]
10012b3c  push edx
10012b3d  push eax
10012b3e  call 0x1000c280
10012b43  fst dword ptr [esp + 0x18]
10012b47  fcomp dword ptr [0x1001a1a8]
10012b4d  add esp, 8
10012b50  fnstsw ax
10012b52  test ah, 0x41
10012b55  jne 0x10012d33
10012b5b  fld dword ptr [esp + 0x14]
10012b5f  fsub dword ptr [esp + 0x28]
10012b63  lea ecx, [esp + 0x90]
10012b6a  lea edx, [esp + 0x74]
10012b6e  push ecx
10012b6f  lea eax, [esp + 0x88]
10012b76  push edx
10012b77  push eax
10012b78  fstp dword ptr [esp + 0x90]
10012b7f  fld dword ptr [esp + 0x24]
10012b83  fsub dword ptr [esp + 0x38]
10012b87  fstp dword ptr [esp + 0x94]
10012b8e  fld dword ptr [esp + 0x28]
10012b92  fsub dword ptr [esp + 0x3c]
10012b96  fstp dword ptr [esp + 0x98]
10012b9d  call 0x1000c2b0
10012ba2  add esp, 0xc
10012ba5  lea ecx, [esp + 0x50]
10012ba9  lea edx, [esp + 0x90]
10012bb0  push ecx
10012bb1  push edx
10012bb2  call 0x1000c280
10012bb7  fdiv dword ptr [esp + 0x18]
10012bbb  add esp, 8
10012bbe  lea eax, [esp + 0x90]
10012bc5  lea ecx, [esp + 0x44]
10012bc9  lea edx, [esp + 0x84]
10012bd0  push eax
10012bd1  push ecx
10012bd2  push edx
10012bd3  fstp dword ptr [esp + 0x2c]
10012bd7  call 0x1000c2b0
10012bdc  add esp, 0xc
10012bdf  lea eax, [esp + 0x50]
10012be3  lea ecx, [esp + 0x90]
10012bea  push eax
10012beb  push ecx
10012bec  call 0x1000c280
10012bf1  fdiv dword ptr [esp + 0x18]
10012bf5  add esp, 8
10012bf8  fstp dword ptr [esp + 0x10]
10012bfc  fld dword ptr [esp + 0x20]
10012c00  fcomp qword ptr [0x1001a1b0]
10012c06  fnstsw ax
10012c08  test ah, 1
10012c0b  jne 0x10012d33
10012c11  fld dword ptr [esp + 0x20]
10012c15  fcomp qword ptr [0x1001a1b8]
10012c1b  fnstsw ax
10012c1d  test ah, 0x41
10012c20  je 0x10012d33
10012c26  fld dword ptr [esp + 0x10]
10012c2a  fcomp qword ptr [0x1001a1b0]
10012c30  fnstsw ax
10012c32  test ah, 1
10012c35  jne 0x10012d33
10012c3b  fld dword ptr [esp + 0x10]
10012c3f  fcomp qword ptr [0x1001a1b8]
10012c45  fnstsw ax
10012c47  test ah, 0x41
10012c4a  je 0x10012d33
10012c50  fld dword ptr [esp + 0x10]
10012c54  fld dword ptr [esp + 0x10]
10012c58  fld dword ptr [esp + 0x10]
10012c5c  fxch st(2)
10012c5e  fmul dword ptr [esp + 0x74]
10012c62  fld dword ptr [esp + 0x20]
10012c66  fxch st(2)
10012c68  fmul dword ptr [esp + 0x78]
10012c6c  fld dword ptr [esp + 0x20]
10012c70  fxch st(4)
10012c72  fmul dword ptr [esp + 0x7c]
10012c76  fld dword ptr [esp + 0x20]
10012c7a  fxch st(3)
10012c7c  fadd dword ptr [esp + 0x14]
10012c80  lea edx, [esp + 0x38]
10012c84  lea eax, [esp + 0x38]
10012c88  push edx
10012c89  push eax
10012c8a  fstp dword ptr [esp + 0x1c]
10012c8e  fxch st(3)
10012c90  fmul dword ptr [esp + 0x4c]
10012c94  fxch st(1)
10012c96  fadd dword ptr [esp + 0x20]
10012c9a  fxch st(4)
10012c9c  fmul dword ptr [esp + 0x50]
10012ca0  fxch st(3)
10012ca2  fadd dword ptr [esp + 0x24]
10012ca6  fxch st(2)
10012ca8  fmul dword ptr [esp + 0x54]
10012cac  fxch st(1)
10012cae  fadd dword ptr [esp + 0x30]
10012cb2  fxch st(3)
10012cb4  fadd dword ptr [esp + 0x34]
10012cb8  fxch st(1)
10012cba  fadd dword ptr [esp + 0x38]
10012cbe  fxch st(3)
10012cc0  fsub dword ptr [esp + 0x1c]
10012cc4  fxch st(4)
10012cc6  fstp dword ptr [esp + 0x20]
10012cca  fsub dword ptr [esp + 0x20]
10012cce  fxch st(1)
10012cd0  fstp dword ptr [esp + 0x24]
10012cd4  fxch st(1)
10012cd6  fsub dword ptr [esp + 0x24]
10012cda  fxch st(2)
10012cdc  fstp dword ptr [esp + 0x40]
10012ce0  fstp dword ptr [esp + 0x44]
10012ce4  fstp dword ptr [esp + 0x48]
10012ce8  call 0x1000c280
10012ced  fcom dword ptr [esp + 0x3c]
10012cf1  add esp, 8
10012cf4  fnstsw ax
10012cf6  test ah, 1
10012cf9  je 0x10012d31
10012cfb  mov ecx, dword ptr [esp + 0x14]
10012cff  mov edx, dword ptr [esp + 0x18]
10012d03  mov eax, dword ptr [esp + 0x1c]
10012d07  mov dword ptr [esp + 0x68], ecx
10012d0b  mov ecx, dword ptr [esp + 0x50]
10012d0f  mov dword ptr [esp + 0x6c], edx
10012d13  mov edx, dword ptr [esp + 0x54]
10012d17  mov dword ptr [esp + 0x70], eax
10012d1b  mov eax, dword ptr [esp + 0x58]
10012d1f  mov dword ptr [esp + 0x5c], ecx
10012d23  fstp dword ptr [esp + 0x34]
10012d27  mov dword ptr [esp + 0x60], edx
10012d2b  mov dword ptr [esp + 0x64], eax
10012d2f  jmp 0x10012d33
10012d31  fstp st(0)
10012d33  mov ecx, dword ptr [ebx + 8]
10012d36  inc esi
10012d37  movsx eax, si
10012d3a  cmp eax, ecx
10012d3c  jl 0x10012aa9
10012d42  mov eax, dword ptr [esp + 0x24]
10012d46  mov ecx, dword ptr [edi + 8]
10012d49  inc eax
10012d4a  mov dword ptr [esp + 0x24], eax
10012d4e  movsx eax, ax
10012d51  cmp eax, ecx
10012d53  mov ecx, dword ptr [esp + 0xa0]
10012d5a  jl 0x10012a24
10012d60  mov edi, ecx
10012d62  mov esi, ebx
10012d64  mov dword ptr [esp + 0x10], 2
10012d6c  mov edx, dword ptr [edi + 8]
10012d6f  xor eax, eax
10012d71  cmp edx, eax
10012d73  mov dword ptr [esp + 0x24], eax
10012d77  jle 0x10012f6d
10012d7d  mov ecx, dword ptr [edi + 0xc]
10012d80  mov dx, word ptr [ecx + eax*4]
10012d84  lea eax, [ecx + eax*4]
10012d87  mov ecx, dword ptr [edi + 4]
10012d8a  mov ax, word ptr [eax + 2]
10012d8e  movsx edx, dx
10012d91  movsx eax, ax
10012d94  lea edx, [edx + edx*2]
10012d97  lea eax, [eax + eax*2]
10012d9a  lea edx, [ecx + edx*4]
10012d9d  lea ecx, [ecx + eax*4]
10012da0  mov ebp, dword ptr [edx]
10012da2  mov dword ptr [esp + 0x28], ebp
10012da6  mov ebp, dword ptr [edx + 4]
10012da9  mov dword ptr [esp + 0x2c], ebp
10012dad  mov edx, dword ptr [edx + 8]
10012db0  mov dword ptr [esp + 0x30], edx
10012db4  mov edx, dword ptr [ecx]
10012db6  mov dword ptr [esp + 0x38], edx
10012dba  fld dword ptr [esp + 0x38]
10012dbe  fsub dword ptr [esp + 0x28]
10012dc2  mov eax, dword ptr [ecx + 4]
10012dc5  mov dword ptr [esp + 0x3c], eax
10012dc9  xor eax, eax
10012dcb  mov ecx, dword ptr [ecx + 8]
10012dce  mov dword ptr [esp + 0x20], eax
10012dd2  fstp dword ptr [esp + 0x44]
10012dd6  fld dword ptr [esp + 0x3c]
10012dda  fsub dword ptr [esp + 0x2c]
10012dde  mov dword ptr [esp + 0x40], ecx
10012de2  mov ecx, dword ptr [esi]
10012de4  cmp ecx, eax
10012de6  fstp dword ptr [esp + 0x48]
10012dea  fld dword ptr [esp + 0x40]
10012dee  fsub dword ptr [esp + 0x30]
10012df2  fstp dword ptr [esp + 0x4c]
10012df6  jle 0x10012f4f
10012dfc  lea edx, [eax + eax*2]
10012dff  mov eax, dword ptr [esi + 4]
10012e02  lea ecx, [eax + edx*4]
10012e05  lea eax, [esp + 0x50]
10012e09  push eax
10012e0a  mov ebx, dword ptr [ecx]
10012e0c  mov dword ptr [esp + 0x18], ebx
10012e10  fld dword ptr [esp + 0x18]
10012e14  fsub dword ptr [esp + 0x2c]
10012e18  mov ebp, dword ptr [ecx + 4]
10012e1b  mov dword ptr [esp + 0x1c], ebp
10012e1f  mov edx, dword ptr [ecx + 8]
10012e22  lea ecx, [esp + 0x48]
10012e26  fstp dword ptr [esp + 0x54]
10012e2a  fld dword ptr [esp + 0x1c]
10012e2e  fsub dword ptr [esp + 0x30]
10012e32  mov dword ptr [esp + 0x20], edx
10012e36  push ecx
10012e37  fstp dword ptr [esp + 0x5c]
10012e3b  fld dword ptr [esp + 0x24]
10012e3f  fsub dword ptr [esp + 0x38]
10012e43  fstp dword ptr [esp + 0x60]
10012e47  call 0x1000c280
10012e4c  fstp dword ptr [esp + 0x88]
10012e53  add esp, 8
10012e56  lea edx, [esp + 0x44]
10012e5a  lea eax, [esp + 0x44]
10012e5e  push edx
10012e5f  push eax
10012e60  call 0x1000c280
10012e65  fdivr dword ptr [esp + 0x88]
10012e6c  add esp, 8
10012e6f  fcom qword ptr [0x1001a1b0]
10012e75  fnstsw ax
10012e77  test ah, 1
10012e7a  je 0x10012e86
10012e7c  fstp st(0)
10012e7e  fld dword ptr [0x1001a1a0]
10012e84  jmp 0x10012e9b
10012e86  fcom qword ptr [0x1001a1b8]
10012e8c  fnstsw ax
10012e8e  test ah, 0x41
10012e91  jne 0x10012e9b
10012e93  fstp st(0)
10012e95  fld dword ptr [0x1001a1c0]
10012e9b  fld st(0)
10012e9d  fld st(1)
10012e9f  fxch st(1)
10012ea1  fmul dword ptr [esp + 0x44]
10012ea5  fxch st(1)
10012ea7  fmul dword ptr [esp + 0x48]
10012eab  fxch st(1)
10012ead  fadd dword ptr [esp + 0x28]
10012eb1  fxch st(2)
10012eb3  fmul dword ptr [esp + 0x4c]
10012eb7  fxch st(1)
10012eb9  fadd dword ptr [esp + 0x2c]
10012ebd  fxch st(2)
10012ebf  fsub dword ptr [esp + 0x14]
10012ec3  fxch st(1)
10012ec5  fadd dword ptr [esp + 0x30]
10012ec9  fxch st(2)
10012ecb  fsub dword ptr [esp + 0x18]
10012ecf  fxch st(2)
10012ed1  fsub dword ptr [esp + 0x1c]
10012ed5  fxch st(1)
10012ed7  fstp dword ptr [esp + 0x50]
10012edb  fxch st(1)
10012edd  fstp dword ptr [esp + 0x54]
10012ee1  lea ecx, [esp + 0x50]
10012ee5  lea edx, [esp + 0x50]
10012ee9  fstp dword ptr [esp + 0x58]
10012eed  push ecx
10012eee  push edx
10012eef  call 0x1000c280
10012ef4  fcom dword ptr [esp + 0x3c]
10012ef8  add esp, 8
10012efb  fnstsw ax
10012efd  test ah, 1
10012f00  je 0x10012f30
10012f02  mov eax, dword ptr [esp + 0x1c]
10012f06  mov ecx, dword ptr [esp + 0x50]
10012f0a  mov edx, dword ptr [esp + 0x54]
10012f0e  mov dword ptr [esp + 0x70], eax
10012f12  mov eax, dword ptr [esp + 0x58]
10012f16  mov dword ptr [esp + 0x68], ebx
10012f1a  fstp dword ptr [esp + 0x34]
10012f1e  mov dword ptr [esp + 0x6c], ebp
10012f22  mov dword ptr [esp + 0x5c], ecx
10012f26  mov dword ptr [esp + 0x60], edx
10012f2a  mov dword ptr [esp + 0x64], eax
10012f2e  jmp 0x10012f32
10012f30  fstp st(0)
10012f32  mov eax, dword ptr [esp + 0x20]
10012f36  mov ecx, dword ptr [esi]
10012f38  inc eax
10012f39  mov dword ptr [esp + 0x20], eax
10012f3d  movsx eax, ax
10012f40  cmp eax, ecx
10012f42  jl 0x10012dfc
10012f48  mov ebx, dword ptr [esp + 0xa4]
10012f4f  mov eax, dword ptr [esp + 0x24]
10012f53  mov ecx, dword ptr [edi + 8]
10012f56  inc eax
10012f57  mov dword ptr [esp + 0x24], eax
10012f5b  movsx eax, ax
10012f5e  cmp eax, ecx
10012f60  jl 0x10012d7d
10012f66  mov ecx, dword ptr [esp + 0xa0]
10012f6d  mov eax, dword ptr [esp + 0x10]
10012f71  mov edi, ebx
10012f73  dec eax
10012f74  mov esi, ecx
10012f76  mov dword ptr [esp + 0x10], eax
10012f7a  jne 0x10012d6c
10012f80  fld dword ptr [esp + 0x5c]
10012f84  fcomp dword ptr [0x1001a1a0]
10012f8a  fnstsw ax
10012f8c  test ah, 0x40
10012f8f  je 0x10012fc3
10012f91  fld dword ptr [esp + 0x60]
10012f95  fcomp dword ptr [0x1001a1a0]
10012f9b  fnstsw ax
10012f9d  test ah, 0x40
10012fa0  je 0x10012fc3
10012fa2  fld dword ptr [esp + 0x64]
10012fa6  fcomp dword ptr [0x1001a1a0]
10012fac  fnstsw ax
10012fae  test ah, 0x40
10012fb1  je 0x10012fc3
10012fb3  mov eax, 1
10012fb8  pop edi
10012fb9  pop esi
10012fba  pop ebp
10012fbb  pop ebx
10012fbc  add esp, 0x8c
10012fc2  ret 
10012fc3  fld dword ptr [0x1001a1a0]
10012fc9  xor edi, edi
10012fcb  mov esi, dword ptr [ecx]
10012fcd  xor edx, edx
10012fcf  test esi, esi
10012fd1  jle 0x10013075
10012fd7  mov ecx, dword ptr [ecx + 4]
10012fda  xor eax, eax
10012fdc  lea eax, [eax + eax*2]
10012fdf  fld dword ptr [ecx + eax*4]
10012fe2  fsub dword ptr [esp + 0x68]
10012fe6  fld dword ptr [ecx + eax*4 + 4]
10012fea  lea eax, [ecx + eax*4]
10012fed  fsub dword ptr [esp + 0x6c]
10012ff1  fxch st(1)
10012ff3  fmul dword ptr [esp + 0x5c]
10012ff7  fld dword ptr [eax + 8]
10012ffa  fsub dword ptr [esp + 0x70]
10012ffe  fxch st(2)
10013000  fmul dword ptr [esp + 0x60]
10013004  fadd st(1)
10013006  fxch st(2)
10013008  fmul dword ptr [esp + 0x64]
1001300c  fxch st(2)
1001300e  fstp dword ptr [esp + 0x10]
10013012  fxch st(1)
10013014  fadd dword ptr [esp + 0x10]
10013018  fst dword ptr [esp + 0x10]
1001301c  fstp st(1)
1001301e  fcom qword ptr [0x1001a1b0]
10013024  fnstsw ax
10013026  test ah, 0x41
10013029  jne 0x1001303a
1001302b  fld st(1)
1001302d  fcomp qword ptr [0x1001a1b0]
10013033  fnstsw ax
10013035  test ah, 1
10013038  jne 0x10013093
1001303a  fcom qword ptr [0x1001a1b0]
10013040  fnstsw ax
10013042  test ah, 1
10013045  je 0x10013056
10013047  fld st(1)
10013049  fcomp qword ptr [0x1001a1b0]
1001304f  fnstsw ax
10013051  test ah, 0x41
10013054  je 0x10013093
10013056  fcomp qword ptr [0x1001a1b0]
1001305c  fnstsw ax
1001305e  test ah, 0x40
10013061  jne 0x10013069
10013063  fstp st(0)
10013065  fld dword ptr [esp + 0x10]
10013069  inc edx
1001306a  movsx eax, dx
1001306d  cmp eax, esi
1001306f  jl 0x10012fdc
10013075  inc edi
10013076  mov ecx, ebx
10013078  cmp di, 2
1001307c  fchs 
1001307e  jl 0x10012fcb
10013084  fstp st(0)
10013086  xor eax, eax
10013088  pop edi
10013089  pop esi
1001308a  pop ebp
1001308b  pop ebx
1001308c  add esp, 0x8c
10013092  ret 
10013093  fstp st(0)
10013095  fstp st(0)
10013097  mov eax, 1
1001309c  pop edi
1001309d  pop esi
1001309e  pop ebp
1001309f  pop ebx
100130a0  add esp, 0x8c
100130a6  ret 
100130a7  pop edi
100130a8  pop esi
100130a9  pop ebp
100130aa  xor eax, eax
100130ac  pop ebx
100130ad  add esp, 0x8c
100130b3  ret 
