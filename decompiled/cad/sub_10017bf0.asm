10017bf0  sub esp, 0x1c
10017bf3  push ebx
10017bf4  push ebp
10017bf5  mov ebp, dword ptr [esp + 0x28]
10017bf9  push esi
10017bfa  mov esi, dword ptr [esp + 0x2c]
10017bfe  push edi
10017bff  test dword ptr [esi + 0x3e], 0x80000000
10017c06  jne 0x10017da4
10017c0c  test dword ptr [esi + 0x3a], 0x10000000
10017c13  jne 0x10017da4
10017c19  mov bx, word ptr [esi + 6]
10017c1d  call 0x1000e450
10017c22  fild dword ptr [esi + 0x26]
10017c25  fild dword ptr [esi + 0x2a]
10017c28  fild dword ptr [esi + 0x2e]
10017c2b  fild dword ptr [esi + 0x1a]
10017c2e  fild dword ptr [esi + 0x1e]
10017c31  fild dword ptr [esi + 0x22]
10017c34  fxch st(5)
10017c36  fstp dword ptr [esp + 0x20]
10017c3a  fxch st(3)
10017c3c  fstp dword ptr [esp + 0x1c]
10017c40  fxch st(1)
10017c42  fstp dword ptr [esp + 0x18]
10017c46  push 3
10017c48  push ebx
10017c49  fstp dword ptr [esp + 0x30]
10017c4d  fstp dword ptr [esp + 0x38]
10017c51  fstp dword ptr [esp + 0x2c]
10017c55  call 0x10001370
10017c5a  mov edi, eax
10017c5c  add esp, 8
10017c5f  test edi, edi
10017c61  je 0x10017d00
10017c67  cmp word ptr [edi + 4], 0
10017c6c  jne 0x10017c80
10017c6e  cmp word ptr [edi + 6], 0
10017c73  jne 0x10017c80
10017c75  cmp word ptr [edi + 8], 0
10017c7a  je 0x10017d00
10017c80  fild dword ptr [edi + 0x1a]
10017c83  fild dword ptr [edi + 0x16]
10017c86  fild dword ptr [edi + 0x12]
10017c89  fxch st(2)
10017c8b  fst dword ptr [esp + 0x10]
10017c8f  fadd dword ptr [esp + 0x18]
10017c93  fxch st(1)
10017c95  fst dword ptr [esp + 0x14]
10017c99  fadd dword ptr [esp + 0x1c]
10017c9d  fxch st(2)
10017c9f  fst dword ptr [esp + 0x18]
10017ca3  fadd dword ptr [esp + 0x20]
10017ca7  fxch st(1)
10017ca9  push ecx
10017caa  fstp dword ptr [esp]
10017cad  push ecx
10017cae  fxch st(1)
10017cb0  fstp dword ptr [esp]
10017cb3  push ecx
10017cb4  fstp dword ptr [esp]
10017cb7  call 0x1000e2a0
10017cbc  mov ax, word ptr [edi + 8]
10017cc0  mov cx, word ptr [edi + 4]
10017cc4  mov dx, word ptr [edi + 6]
10017cc8  add esp, 0xc
10017ccb  neg ax
10017cce  push eax
10017ccf  push edx
10017cd0  neg cx
10017cd3  push ecx
10017cd4  call 0x1000df40
10017cd9  fld dword ptr [esp + 0x1c]
10017cdd  fld dword ptr [esp + 0x20]
10017ce1  fxch st(1)
10017ce3  fchs 
10017ce5  add esp, 0xc
10017ce8  push ecx
10017ce9  fstp dword ptr [esp]
10017cec  fld dword ptr [esp + 0x1c]
10017cf0  fxch st(1)
10017cf2  fchs 
10017cf4  push ecx
10017cf5  fstp dword ptr [esp]
10017cf8  push ecx
10017cf9  fchs 
10017cfb  fstp dword ptr [esp]
10017cfe  jmp 0x10017d0f
10017d00  mov eax, dword ptr [esp + 0x18]
10017d04  mov ecx, dword ptr [esp + 0x1c]
10017d08  mov edx, dword ptr [esp + 0x20]
10017d0c  push eax
10017d0d  push ecx
10017d0e  push edx
10017d0f  call 0x1000e2a0
10017d14  mov eax, dword ptr [0x1001bc58]
10017d19  add esp, 0xc
10017d1c  xor edi, edi
10017d1e  test eax, eax
10017d20  je 0x10017d42
10017d22  and ebx, 0xffff
10017d28  mov ebp, dword ptr [eax + ebx*4]
10017d2b  test ebp, ebp
10017d2d  je 0x10017d42
10017d2f  fld dword ptr [esp + 0x30]
10017d33  fadd dword ptr [0x1001b6e4]
10017d39  mov edi, 1
10017d3e  fstp dword ptr [esp + 0x30]
10017d42  mov eax, dword ptr [esp + 0x24]
10017d46  mov ecx, dword ptr [esp + 0x30]
10017d4a  mov edx, dword ptr [esp + 0x28]
10017d4e  push eax
10017d4f  push ecx
10017d50  push edx
10017d51  push 0
10017d53  push 0
10017d55  push 0
10017d57  call 0x10017dc0
10017d5c  add esp, 0x18
10017d5f  test al, al
10017d61  jne 0x10017d9f
10017d63  test edi, edi
10017d65  je 0x10017d8d
10017d67  mov eax, dword ptr [esi + 0x3a]
10017d6a  mov cl, byte ptr [0x1003b9e4]
10017d70  and eax, 1
10017d73  jne 0x10017d7a
10017d75  test cl, 4
10017d78  jne 0x10017d83
10017d7a  test eax, eax
10017d7c  je 0x10017d8d
10017d7e  test cl, 2
10017d81  je 0x10017d8d
10017d83  push ebp
10017d84  push esi
10017d85  call 0x10018560
10017d8a  add esp, 8
10017d8d  mov eax, dword ptr [esi + 8]
10017d90  test eax, eax
10017d92  je 0x10017d9f
10017d94  add eax, esi
10017d96  push eax
10017d97  call 0x10017bf0
10017d9c  add esp, 4
10017d9f  call 0x1000e480
10017da4  mov eax, dword ptr [esi + 0xc]
10017da7  add esi, eax
10017da9  test eax, eax
10017dab  jne 0x10017bff
10017db1  pop edi
10017db2  pop esi
10017db3  pop ebp
10017db4  pop ebx
10017db5  add esp, 0x1c
10017db8  ret 
