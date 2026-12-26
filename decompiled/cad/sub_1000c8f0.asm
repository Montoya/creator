1000c8f0  sub esp, 0xe8
1000c8f6  mov ecx, dword ptr [esp + 0xf0]
1000c8fd  mov edx, dword ptr [esp + 0xec]
1000c904  push ebx
1000c905  push ebp
1000c906  push esi
1000c907  lea eax, [esp + 0x30]
1000c90b  push edi
1000c90c  push eax
1000c90d  xor ebp, ebp
1000c90f  push ecx
1000c910  push edx
1000c911  mov dword ptr [esp + 0x58], ebp
1000c915  call 0x1000c370
1000c91a  mov eax, dword ptr [esp + 0x120]
1000c921  add esp, 0xc
1000c924  test eax, eax
1000c926  jne 0x1000c936
1000c928  lea eax, [esp + 0xe0]
1000c92f  mov dword ptr [esp + 0x114], eax
1000c936  mov edi, dword ptr [esp + 0x110]
1000c93d  push 0
1000c93f  push edi
1000c940  call 0x10001370
1000c945  add esp, 8
1000c948  test eax, eax
1000c94a  jne 0x1000c95b
1000c94c  or ax, 0xffff
1000c950  pop edi
1000c951  pop esi
1000c952  pop ebp
1000c953  pop ebx
1000c954  add esp, 0xe8
1000c95a  ret 
1000c95b  mov ebx, 1
1000c960  push 0x14
1000c962  push edi
1000c963  mov dword ptr [esp + 0x4c], ebx
1000c967  call 0x10001370
1000c96c  mov esi, eax
1000c96e  xor ecx, ecx
1000c970  add esp, 8
1000c973  cmp esi, ecx
1000c975  mov dword ptr [esp + 0x48], esi
1000c979  je 0x1000c985
1000c97b  mov bx, word ptr [esi + 4]
1000c97f  mov dword ptr [esp + 0x44], ebx
1000c983  jmp 0x1000c9ae
1000c985  mov eax, dword ptr [0x1001bc58]
1000c98a  movsx edx, di
1000c98d  mov eax, dword ptr [eax + edx*4]
1000c990  cmp eax, ecx
1000c992  je 0x1000c9ae
1000c994  cmp dword ptr [eax + 0x7c], ecx
1000c997  jle 0x1000c9ae
1000c999  mov ebp, dword ptr [eax + 0x80]
1000c99f  mov bx, word ptr [eax + 0x7c]
1000c9a3  add ebp, 4
1000c9a6  mov dword ptr [esp + 0x44], ebx
1000c9aa  mov dword ptr [esp + 0x4c], ebp
1000c9ae  mov eax, dword ptr [esp + 0x114]
1000c9b5  mov dword ptr [esp + 0x40], ecx
1000c9b9  cmp eax, ecx
1000c9bb  je 0x1000c9c3
1000c9bd  mov dword ptr [eax], 0x7b4097ce
1000c9c3  cmp bx, cx
1000c9c6  mov dword ptr [esp + 0x30], ecx
1000c9ca  jle 0x1000d183
1000c9d0  jmp 0x1000c9e1
1000c9d2  mov edi, dword ptr [esp + 0x110]
1000c9d9  mov ebp, dword ptr [esp + 0x4c]
1000c9dd  mov esi, dword ptr [esp + 0x48]
1000c9e1  push 0
1000c9e3  push edi
1000c9e4  call 0x10001370
1000c9e9  add esp, 8
1000c9ec  mov ebx, eax
1000c9ee  test esi, esi
1000c9f0  mov dword ptr [esp + 0x14], ebx
1000c9f4  jne 0x1000cbfb
1000c9fa  test ebp, ebp
1000c9fc  jne 0x1000caa0
1000ca02  test di, di
1000ca05  jne 0x1000ca5e
1000ca07  mov edx, dword ptr [0x1001b978]
1000ca0d  mov esi, dword ptr [0x1001b980]
1000ca13  mov edi, dword ptr [0x1001b97c]
1000ca19  mov ebp, dword ptr [0x1001b984]
1000ca1f  xor ecx, ecx
1000ca21  lea eax, [esp + 0x84]
1000ca28  mov dword ptr [eax - 4], edx
1000ca2b  mov dword ptr [eax], 0
1000ca31  test cl, 1
1000ca34  mov dword ptr [eax + 4], esi
1000ca37  je 0x1000ca3c
1000ca39  mov dword ptr [eax - 4], edi
1000ca3c  test cl, 4
1000ca3f  je 0x1000ca47
1000ca41  mov dword ptr [eax], 0x7fffffff
1000ca47  test cl, 2
1000ca4a  je 0x1000ca4f
1000ca4c  mov dword ptr [eax + 4], ebp
1000ca4f  inc ecx
1000ca50  add eax, 0xc
1000ca53  cmp cx, 8
1000ca57  jl 0x1000ca28
1000ca59  jmp 0x1000cc54
1000ca5e  mov edx, dword ptr [ebx + 0x1a]
1000ca61  mov esi, dword ptr [ebx + 0x1e]
1000ca64  mov edi, dword ptr [ebx + 0x22]
1000ca67  xor ebp, ebp
1000ca69  xor ecx, ecx
1000ca6b  lea eax, [esp + 0x84]
1000ca72  mov dword ptr [eax - 4], ebp
1000ca75  mov dword ptr [eax], ebp
1000ca77  test cl, 1
1000ca7a  mov dword ptr [eax + 4], ebp
1000ca7d  je 0x1000ca82
1000ca7f  mov dword ptr [eax - 4], edx
1000ca82  test cl, 4
1000ca85  je 0x1000ca89
1000ca87  mov dword ptr [eax], esi
1000ca89  test cl, 2
1000ca8c  je 0x1000ca91
1000ca8e  mov dword ptr [eax + 4], edi
1000ca91  inc ecx
1000ca92  add eax, 0xc
1000ca95  cmp cx, 8
1000ca99  jl 0x1000ca72
1000ca9b  jmp 0x1000cc54
1000caa0  mov eax, dword ptr [esp + 0x30]
1000caa4  mov esi, ebp
1000caa6  test ax, ax
1000caa9  jle 0x1000cab5
1000caab  movsx eax, ax
1000caae  mov edx, dword ptr [esi]
1000cab0  add esi, edx
1000cab2  dec eax
1000cab3  jne 0x1000caae
1000cab5  lea edx, [esi + 0x10]
1000cab8  mov ecx, edx
1000caba  mov ebp, dword ptr [ecx]
1000cabc  mov dword ptr [esp + 0xd4], ebp
1000cac3  mov eax, dword ptr [ecx + 4]
1000cac6  mov dword ptr [esp + 0xd8], eax
1000cacd  mov eax, edx
1000cacf  mov ecx, dword ptr [ecx + 8]
1000cad2  mov dword ptr [esp + 0xdc], ecx
1000cad9  mov edi, dword ptr [eax]
1000cadb  mov dword ptr [esp + 0x80], edi
1000cae2  mov ecx, dword ptr [eax + 4]
1000cae5  mov dword ptr [esp + 0x84], ecx
1000caec  mov eax, dword ptr [eax + 8]
1000caef  mov dword ptr [esp + 0x88], eax
1000caf6  mov ecx, dword ptr [esi + 4]
1000caf9  mov eax, 1
1000cafe  cmp ecx, eax
1000cb00  mov dword ptr [esp + 0x18], eax
1000cb04  jle 0x1000cb9e
1000cb0a  lea ecx, [eax + eax*2]
1000cb0d  lea eax, [edx + ecx*4]
1000cb10  mov ecx, dword ptr [edx + ecx*4]
1000cb13  cmp ecx, edi
1000cb15  jge 0x1000cb20
1000cb17  mov edi, ecx
1000cb19  mov dword ptr [esp + 0x80], edi
1000cb20  mov ecx, dword ptr [eax + 4]
1000cb23  mov ebx, dword ptr [esp + 0x84]
1000cb2a  cmp ecx, ebx
1000cb2c  jge 0x1000cb35
1000cb2e  mov dword ptr [esp + 0x84], ecx
1000cb35  mov ecx, dword ptr [eax + 8]
1000cb38  mov ebx, dword ptr [esp + 0x88]
1000cb3f  cmp ecx, ebx
1000cb41  jge 0x1000cb4a
1000cb43  mov dword ptr [esp + 0x88], ecx
1000cb4a  mov ecx, dword ptr [eax]
1000cb4c  cmp ecx, ebp
1000cb4e  jle 0x1000cb59
1000cb50  mov ebp, ecx
1000cb52  mov dword ptr [esp + 0xd4], ebp
1000cb59  mov ecx, dword ptr [eax + 4]
1000cb5c  mov ebx, dword ptr [esp + 0xd8]
1000cb63  cmp ecx, ebx
1000cb65  jle 0x1000cb6e
1000cb67  mov dword ptr [esp + 0xd8], ecx
1000cb6e  mov eax, dword ptr [eax + 8]
1000cb71  mov ecx, dword ptr [esp + 0xdc]
1000cb78  cmp eax, ecx
1000cb7a  jle 0x1000cb83
1000cb7c  mov dword ptr [esp + 0xdc], eax
1000cb83  mov eax, dword ptr [esp + 0x18]
1000cb87  mov ecx, dword ptr [esi + 4]
1000cb8a  inc eax
1000cb8b  mov dword ptr [esp + 0x18], eax
1000cb8f  movsx eax, ax
1000cb92  cmp eax, ecx
1000cb94  jl 0x1000cb0a
1000cb9a  mov ebx, dword ptr [esp + 0x14]
1000cb9e  mov eax, 1
1000cba3  lea ecx, [esp + 0x90]
1000cbaa  jmp 0x1000cbba
1000cbac  mov ebp, dword ptr [esp + 0xd4]
1000cbb3  mov edi, dword ptr [esp + 0x80]
1000cbba  test al, 1
1000cbbc  je 0x1000cbc3
1000cbbe  mov dword ptr [ecx - 4], ebp
1000cbc1  jmp 0x1000cbc6
1000cbc3  mov dword ptr [ecx - 4], edi
1000cbc6  mov edx, dword ptr [esp + 0xd8]
1000cbcd  test al, 4
1000cbcf  jne 0x1000cbd8
1000cbd1  mov edx, dword ptr [esp + 0x84]
1000cbd8  mov dword ptr [ecx], edx
1000cbda  mov edx, dword ptr [esp + 0xdc]
1000cbe1  test al, 2
1000cbe3  jne 0x1000cbec
1000cbe5  mov edx, dword ptr [esp + 0x88]
1000cbec  mov dword ptr [ecx + 4], edx
1000cbef  inc eax
1000cbf0  add ecx, 0xc
1000cbf3  cmp ax, 6
1000cbf7  jle 0x1000cbac
1000cbf9  jmp 0x1000cc54
1000cbfb  movsx eax, word ptr [esp + 0x30]
1000cc00  mov ecx, dword ptr [esp + 0x48]
1000cc04  lea eax, [eax + eax*2]
1000cc07  shl eax, 4
1000cc0a  add ecx, eax
1000cc0c  xor edx, edx
1000cc0e  lea eax, [esp + 0x84]
1000cc15  mov esi, dword ptr [ecx + 6]
1000cc18  mov edi, dword ptr [ecx + 0xa]
1000cc1b  mov ebp, dword ptr [ecx + 0xe]
1000cc1e  mov ebx, dword ptr [ecx + 0x12]
1000cc21  mov dword ptr [eax - 4], ebx
1000cc24  mov ebx, dword ptr [ecx + 0x16]
1000cc27  mov dword ptr [eax], ebx
1000cc29  mov ebx, dword ptr [ecx + 0x1a]
1000cc2c  test dl, 1
1000cc2f  mov dword ptr [eax + 4], ebx
1000cc32  je 0x1000cc37
1000cc34  add dword ptr [eax - 4], esi
1000cc37  test dl, 4
1000cc3a  je 0x1000cc3e
1000cc3c  add dword ptr [eax], edi
1000cc3e  test dl, 2
1000cc41  je 0x1000cc46
1000cc43  add dword ptr [eax + 4], ebp
1000cc46  inc edx
1000cc47  add eax, 0xc
1000cc4a  cmp dx, 8
1000cc4e  jl 0x1000cc1e
1000cc50  mov ebx, dword ptr [esp + 0x14]
1000cc54  mov eax, dword ptr [esp + 0x48]
1000cc58  mov esi, dword ptr [esp + 0x20]
1000cc5c  mov ebp, dword ptr [esp + 0x10]
1000cc60  test eax, eax
1000cc62  je 0x1000ccaf
1000cc64  mov edx, dword ptr [esp + 0xd4]
1000cc6b  mov ecx, dword ptr [esp + 0x80]
1000cc72  sub edx, ecx
1000cc74  cmp edx, 1
1000cc77  jle 0x1000d16f
1000cc7d  mov eax, dword ptr [esp + 0xd8]
1000cc84  mov edx, dword ptr [esp + 0x84]
1000cc8b  sub eax, edx
1000cc8d  cmp eax, 1
1000cc90  jle 0x1000d16f
1000cc96  mov ecx, dword ptr [esp + 0xdc]
1000cc9d  mov edx, dword ptr [esp + 0x88]
1000cca4  sub ecx, edx
1000cca6  cmp ecx, 1
1000cca9  jle 0x1000d16f
1000ccaf  mov eax, dword ptr [ebx + 0x10]
1000ccb2  test eax, eax
1000ccb4  je 0x1000cda8
1000ccba  mov dx, word ptr [ebx + 6]
1000ccbe  push 3
1000ccc0  push edx
1000ccc1  call 0x10001370
1000ccc6  mov edi, eax
1000ccc8  add esp, 8
1000cccb  test edi, edi
1000cccd  je 0x1000cd68
1000ccd3  mov dx, word ptr [edi + 8]
1000ccd7  mov cx, word ptr [edi + 6]
1000ccdb  mov ax, word ptr [edi + 4]
1000ccdf  mov ebp, edx
1000cce1  or ebp, ecx
1000cce3  or ebp, eax
1000cce5  test bp, bp
1000cce8  je 0x1000cd64
1000ccea  lea esi, [esp + 0xe4]
1000ccf1  push esi
1000ccf2  push edx
1000ccf3  push ecx
1000ccf4  push eax
1000ccf5  call 0x100011b0
1000ccfa  add esp, 0x10
1000ccfd  lea esi, [esp + 0x80]
1000cd04  mov ebp, 8
1000cd09  mov eax, dword ptr [edi + 0x12]
1000cd0c  mov ecx, dword ptr [esi]
1000cd0e  sub ecx, eax
1000cd10  lea eax, [esp + 0xe4]
1000cd17  mov dword ptr [esi], ecx
1000cd19  mov ecx, dword ptr [edi + 0x16]
1000cd1c  mov edx, dword ptr [esi + 4]
1000cd1f  push -1
1000cd21  sub edx, ecx
1000cd23  push eax
1000cd24  mov dword ptr [esi + 4], edx
1000cd27  mov edx, dword ptr [edi + 0x1a]
1000cd2a  mov ecx, dword ptr [esi + 8]
1000cd2d  push esi
1000cd2e  sub ecx, edx
1000cd30  mov dword ptr [esi + 8], ecx
1000cd33  call 0x100011e0
1000cd38  mov ecx, dword ptr [edi + 0x12]
1000cd3b  mov edx, dword ptr [esi]
1000cd3d  add edx, ecx
1000cd3f  add esp, 0xc
1000cd42  mov dword ptr [esi], edx
1000cd44  mov edx, dword ptr [edi + 0x16]
1000cd47  mov eax, dword ptr [esi + 4]
1000cd4a  add esi, 0xc
1000cd4d  add eax, edx
1000cd4f  mov dword ptr [esi - 8], eax
1000cd52  mov eax, dword ptr [edi + 0x1a]
1000cd55  mov edx, dword ptr [esi - 4]
1000cd58  add edx, eax
1000cd5a  dec ebp
1000cd5b  mov dword ptr [esi - 4], edx
1000cd5e  jne 0x1000cd09
1000cd60  mov esi, dword ptr [esp + 0x20]
1000cd64  mov ebp, dword ptr [esp + 0x10]
1000cd68  lea eax, [esp + 0x84]
1000cd6f  mov ecx, 8
1000cd74  mov edx, dword ptr [ebx + 0x26]
1000cd77  mov edi, dword ptr [eax - 4]
1000cd7a  add edi, edx
1000cd7c  mov dword ptr [eax - 4], edi
1000cd7f  mov edx, dword ptr [ebx + 0x2a]
1000cd82  mov edi, dword ptr [eax]
1000cd84  add eax, 0xc
1000cd87  add edi, edx
1000cd89  mov dword ptr [eax - 0xc], edi
1000cd8c  mov edx, dword ptr [ebx + 0x2e]
1000cd8f  mov edi, dword ptr [eax - 8]
1000cd92  add edi, edx
1000cd94  dec ecx
1000cd95  mov dword ptr [eax - 8], edi
1000cd98  jne 0x1000cd74
1000cd9a  mov ebx, dword ptr [ebx + 0x10]
1000cd9d  mov eax, dword ptr [ebx + 0x10]
1000cda0  test eax, eax
1000cda2  jne 0x1000ccba
1000cda8  mov eax, 1
1000cdad  mov ecx, 7
1000cdb2  mov dword ptr [esp + 0x18], eax
1000cdb6  movsx eax, ax
1000cdb9  dec eax
1000cdba  cmp eax, 5
1000cdbd  ja 0x1000ce30
1000cdbf  jmp dword ptr [eax*4 + 0x1000d194] ; 0=1000cdc6, 1=1000cdda, 2=1000cdee, 3=1000ce02, 4=1000ce12, 5=1000ce22
1000cdc6  mov dword ptr [esp + 0x1c], 0
1000cdce  mov ebp, 2
1000cdd3  mov esi, 1
1000cdd8  jmp 0x1000ce30
1000cdda  mov dword ptr [esp + 0x1c], 0
1000cde2  mov ebp, 1
1000cde7  mov esi, 4
1000cdec  jmp 0x1000ce30
1000cdee  mov dword ptr [esp + 0x1c], 0
1000cdf6  mov ebp, 4
1000cdfb  mov esi, 2
1000ce00  jmp 0x1000ce30
1000ce02  mov dword ptr [esp + 0x1c], ecx
1000ce06  mov ebp, 5
1000ce0b  mov esi, 3
1000ce10  jmp 0x1000ce30
1000ce12  mov dword ptr [esp + 0x1c], ecx
1000ce16  mov ebp, 3
1000ce1b  mov esi, 6
1000ce20  jmp 0x1000ce30
1000ce22  mov dword ptr [esp + 0x1c], ecx
1000ce26  mov ebp, 6
1000ce2b  mov esi, 5
1000ce30  cmp word ptr [esp + 0x110], 0
1000ce39  jne 0x1000ce41
1000ce3b  mov eax, esi
1000ce3d  mov esi, ebp
1000ce3f  mov ebp, eax
1000ce41  movsx eax, word ptr [esp + 0x1c]
1000ce46  movsx ecx, bp
1000ce49  lea eax, [eax + eax*2]
1000ce4c  lea edi, [esp + 0x5c]
1000ce50  shl eax, 2
1000ce53  lea ecx, [ecx + ecx*2]
1000ce56  lea ebx, [esp + 0x74]
1000ce5a  fild dword ptr [esp + eax + 0x80]
1000ce61  fild dword ptr [esp + eax + 0x84]
1000ce68  fild dword ptr [esp + eax + 0x88]
1000ce6f  shl ecx, 2
1000ce72  movsx edx, si
1000ce75  fild dword ptr [esp + ecx + 0x80]
1000ce7c  fild dword ptr [esp + ecx + 0x84]
1000ce83  fild dword ptr [esp + ecx + 0x88]
1000ce8a  fxch st(5)
1000ce8c  fstp dword ptr [esp + 0x24]
1000ce90  fxch st(1)
1000ce92  fsub dword ptr [esp + 0x24]
1000ce96  fxch st(3)
1000ce98  fstp dword ptr [esp + 0x28]
1000ce9c  lea edx, [edx + edx*2]
1000ce9f  push edi
1000cea0  fsub dword ptr [esp + 0x2c]
1000cea4  fxch st(1)
1000cea6  fstp dword ptr [esp + 0x30]
1000ceaa  fxch st(2)
1000ceac  fsub dword ptr [esp + 0x30]
1000ceb0  fxch st(1)
1000ceb2  fstp dword ptr [esp + 0x6c]
1000ceb6  fxch st(1)
1000ceb8  fstp dword ptr [esp + 0x70]
1000cebc  shl edx, 2
1000cebf  lea eax, [esp + 0x6c]
1000cec3  push ebx
1000cec4  fild dword ptr [esp + edx + 0x88]
1000cecb  fild dword ptr [esp + edx + 0x8c]
1000ced2  fild dword ptr [esp + edx + 0x90]
1000ced9  fxch st(2)
1000cedb  fsub dword ptr [esp + 0x2c]
1000cedf  fxch st(1)
1000cee1  fsub dword ptr [esp + 0x30]
1000cee5  fxch st(2)
1000cee7  fsub dword ptr [esp + 0x34]
1000ceeb  fxch st(3)
1000ceed  fstp dword ptr [esp + 0x78]
1000cef1  push eax
1000cef2  fstp dword ptr [esp + 0x80]
1000cef9  fstp dword ptr [esp + 0x84]
1000cf00  fstp dword ptr [esp + 0x88]
1000cf07  call 0x1000c2b0
1000cf0c  fild dword ptr [0x1001bcb8]
1000cf12  fild dword ptr [0x1001bcbc]
1000cf18  fild dword ptr [0x1001bcc0]
1000cf1e  fxch st(2)
1000cf20  fst dword ptr [esp + 0x5c]
1000cf24  fxch st(1)
1000cf26  fst dword ptr [esp + 0x60]
1000cf2a  fxch st(2)
1000cf2c  fst dword ptr [esp + 0x64]
1000cf30  fxch st(1)
1000cf32  fsub dword ptr [esp + 0x30]
1000cf36  fxch st(2)
1000cf38  fsub dword ptr [esp + 0x34]
1000cf3c  fxch st(1)
1000cf3e  fsub dword ptr [esp + 0x38]
1000cf42  fxch st(2)
1000cf44  fstp dword ptr [esp + 0x30]
1000cf48  add esp, 0xc
1000cf4b  lea ecx, [esp + 0x5c]
1000cf4f  fstp dword ptr [esp + 0x28]
1000cf53  lea edx, [esp + 0x34]
1000cf57  push ecx
1000cf58  fstp dword ptr [esp + 0x30]
1000cf5c  push edx
1000cf5d  call 0x1000c280
1000cf62  fst dword ptr [esp + 0x18]
1000cf66  fcomp qword ptr [0x1001a128]
1000cf6c  add esp, 8
1000cf6f  fnstsw ax
1000cf71  test ah, 0x41
1000cf74  je 0x1000cf7e
1000cf76  fld dword ptr [0x1001a158]
1000cf7c  jmp 0x1000cf96
1000cf7e  lea eax, [esp + 0x5c]
1000cf82  lea ecx, [esp + 0x24]
1000cf86  push eax
1000cf87  push ecx
1000cf88  call 0x1000c280
1000cf8d  fdiv dword ptr [esp + 0x18]
1000cf91  add esp, 8
1000cf94  fchs 
1000cf96  fst dword ptr [esp + 0x14]
1000cf9a  fcomp qword ptr [0x1001a128]
1000cfa0  fnstsw ax
1000cfa2  test ah, 0x41
1000cfa5  jne 0x1000d087
1000cfab  lea edx, [esp + 0x5c]
1000cfaf  lea eax, [esp + 0x34]
1000cfb3  push edx
1000cfb4  lea ecx, [esp + 0x78]
1000cfb8  push eax
1000cfb9  push ecx
1000cfba  call 0x1000c2b0
1000cfbf  add esp, 0xc
1000cfc2  lea edx, [esp + 0x5c]
1000cfc6  lea eax, [esp + 0x68]
1000cfca  push edx
1000cfcb  push eax
1000cfcc  call 0x1000c280
1000cfd1  fst dword ptr [esp + 0x18]
1000cfd5  fcomp qword ptr [0x1001a128]
1000cfdb  add esp, 8
1000cfde  fnstsw ax
1000cfe0  test ah, 0x40
1000cfe3  jne 0x1000d087
1000cfe9  lea ecx, [esp + 0x5c]
1000cfed  lea edx, [esp + 0x24]
1000cff1  push ecx
1000cff2  push edx
1000cff3  call 0x1000c280
1000cff8  fdiv dword ptr [esp + 0x18]
1000cffc  add esp, 8
1000cfff  fcom qword ptr [0x1001a128]
1000d005  fnstsw ax
1000d007  test ah, 1
1000d00a  jne 0x1000d085
1000d00c  fcomp dword ptr [0x1001a130]
1000d012  fnstsw ax
1000d014  test ah, 0x41
1000d017  je 0x1000d087
1000d019  lea eax, [esp + 0x5c]
1000d01d  lea ecx, [esp + 0x34]
1000d021  push eax
1000d022  lea edx, [esp + 0x6c]
1000d026  push ecx
1000d027  push edx
1000d028  call 0x1000c2b0
1000d02d  add esp, 0xc
1000d030  lea eax, [esp + 0x5c]
1000d034  lea ecx, [esp + 0x74]
1000d038  push eax
1000d039  push ecx
1000d03a  call 0x1000c280
1000d03f  fst dword ptr [esp + 0x18]
1000d043  fcomp qword ptr [0x1001a128]
1000d049  add esp, 8
1000d04c  fnstsw ax
1000d04e  test ah, 0x40
1000d051  jne 0x1000d087
1000d053  lea edx, [esp + 0x5c]
1000d057  lea eax, [esp + 0x24]
1000d05b  push edx
1000d05c  push eax
1000d05d  call 0x1000c280
1000d062  fdiv dword ptr [esp + 0x18]
1000d066  add esp, 8
1000d069  fcom qword ptr [0x1001a128]
1000d06f  fnstsw ax
1000d071  test ah, 1
1000d074  jne 0x1000d085
1000d076  fcomp dword ptr [0x1001a130]
1000d07c  fnstsw ax
1000d07e  test ah, 0x41
1000d081  jne 0x1000d0ab
1000d083  jmp 0x1000d087
1000d085  fstp st(0)
1000d087  mov eax, dword ptr [esp + 0x18]
1000d08b  mov ecx, 7
1000d090  inc eax
1000d091  cmp ax, cx
1000d094  mov dword ptr [esp + 0x18], eax
1000d098  jl 0x1000cdb6
1000d09e  mov dword ptr [esp + 0x20], esi
1000d0a2  mov dword ptr [esp + 0x10], ebp
1000d0a6  jmp 0x1000d16f
1000d0ab  fld dword ptr [esp + 0x34]
1000d0af  fld dword ptr [esp + 0x3c]
1000d0b3  fmul dword ptr [esp + 0x3c]
1000d0b7  fld dword ptr [esp + 0x38]
1000d0bb  fxch st(2)
1000d0bd  fmul dword ptr [esp + 0x34]
1000d0c1  fld dword ptr [esp + 0x14]
1000d0c5  fxch st(3)
1000d0c7  fmul dword ptr [esp + 0x38]
1000d0cb  fxch st(1)
1000d0cd  faddp st(2)
1000d0cf  fxch st(2)
1000d0d1  fmul dword ptr [esp + 0x14]
1000d0d5  mov dword ptr [esp + 0x20], esi
1000d0d9  mov esi, dword ptr [esp + 0x114]
1000d0e0  mov dword ptr [esp + 0x10], ebp
1000d0e4  fld dword ptr [esi]
1000d0e6  fxch st(3)
1000d0e8  faddp st(2)
1000d0ea  fmulp st(1)
1000d0ec  fxch st(1)
1000d0ee  fcomp st(1)
1000d0f0  fnstsw ax
1000d0f2  test ah, 0x41
1000d0f5  jne 0x1000d16d
1000d0f7  fld dword ptr [esp + 0x14]
1000d0fb  fmul dword ptr [esp + 0x34]
1000d0ff  fadd dword ptr [esp + 0x50]
1000d103  call 0x10019e30
1000d108  fld dword ptr [esp + 0x14]
1000d10c  fmul dword ptr [esp + 0x38]
1000d110  mov ecx, dword ptr [esp + 0x104]
1000d117  fadd dword ptr [esp + 0x54]
1000d11b  mov dword ptr [ecx], eax
1000d11d  call 0x10019e30
1000d122  fld dword ptr [esp + 0x14]
1000d126  fmul dword ptr [esp + 0x3c]
1000d12a  mov edx, dword ptr [esp + 0x108]
1000d131  fadd dword ptr [esp + 0x58]
1000d135  mov dword ptr [edx], eax
1000d137  call 0x10019e30
1000d13c  mov ecx, dword ptr [esp + 0x10c]
1000d143  cmp word ptr [esp + 0x110], 0
1000d14c  mov dword ptr [ecx], eax
1000d14e  fstp dword ptr [esi]
1000d150  je 0x1000d15c
1000d152  mov edx, dword ptr [esp + 0x18]
1000d156  mov dword ptr [esp + 0x40], edx
1000d15a  jmp 0x1000d16f
1000d15c  mov ecx, dword ptr [esp + 0x18]
1000d160  mov eax, 7
1000d165  sub eax, ecx
1000d167  mov dword ptr [esp + 0x40], eax
1000d16b  jmp 0x1000d16f
1000d16d  fstp st(0)
1000d16f  mov eax, dword ptr [esp + 0x30]
1000d173  inc eax
1000d174  cmp ax, word ptr [esp + 0x44]
1000d179  mov dword ptr [esp + 0x30], eax
1000d17d  jl 0x1000c9d2
1000d183  mov ax, word ptr [esp + 0x40]
1000d188  pop edi
1000d189  pop esi
1000d18a  pop ebp
1000d18b  pop ebx
1000d18c  add esp, 0xe8
1000d192  ret 
