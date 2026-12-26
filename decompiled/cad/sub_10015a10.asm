10015a10  sub esp, 0x668
10015a16  mov eax, dword ptr [esp + 0x678]
10015a1d  mov ecx, dword ptr [esp + 0x674]
10015a24  push ebx
10015a25  push ebp
10015a26  mov ebx, dword ptr [ecx + 0xc]
10015a29  mov ecx, dword ptr [ecx + 0x10]
10015a2c  lea eax, [eax + eax*2]
10015a2f  push esi
10015a30  shl eax, 2
10015a33  add ebx, eax
10015a35  add ecx, eax
10015a37  mov eax, dword ptr [esp + 0x678]
10015a3e  push edi
10015a3f  xor ebp, ebp
10015a41  lea edi, [esp + 0x30]
10015a45  cmp eax, ebp
10015a47  mov dword ptr [esp + 0x18], ebp
10015a4b  mov dword ptr [esp + 0x2c], ebx
10015a4f  mov dword ptr [esp + 0x28], edi
10015a53  mov dword ptr [esp + 0x1c], ebp
10015a57  jle 0x10015c76
10015a5d  mov eax, dword ptr [esp + 0x680]
10015a64  lea edx, [eax + 4]
10015a67  jmp 0x10015a6d
10015a69  mov ebx, dword ptr [esp + 0x2c]
10015a6d  mov eax, dword ptr [esp + 0x67c]
10015a74  mov esi, dword ptr [esp + 0x1c]
10015a78  dec eax
10015a79  cmp esi, eax
10015a7b  mov esi, dword ptr [esp + 0x680]
10015a82  je 0x10015a87
10015a84  lea esi, [edx + 8]
10015a87  fild dword ptr [ebx + 4]
10015a8a  fild dword ptr [ebx + 8]
10015a8d  fild dword ptr [ebx]
10015a8f  fxch st(2)
10015a91  fadd dword ptr [0x1003ba44]
10015a97  fxch st(1)
10015a99  fadd dword ptr [0x1003ba48]
10015a9f  fxch st(2)
10015aa1  fadd dword ptr [0x1003ba40]
10015aa7  fld dword ptr [edx]
10015aa9  fld dword ptr [edx + 4]
10015aac  fxch st(3)
10015aae  fstp dword ptr [esp + 0x24]
10015ab2  fsub dword ptr [esp + 0x24]
10015ab6  fxch st(3)
10015ab8  fstp dword ptr [esp + 0x20]
10015abc  fxch st(1)
10015abe  fsub dword ptr [esp + 0x20]
10015ac2  fld dword ptr [edx - 4]
10015ac5  fxch st(2)
10015ac7  fstp dword ptr [esp + 0x10]
10015acb  lea ebx, [edx - 4]
10015ace  fxch st(1)
10015ad0  fsub dword ptr [esp + 0x10]
10015ad4  fxch st(2)
10015ad6  fmul dword ptr [ecx + 4]
10015ad9  fxch st(1)
10015adb  fmul dword ptr [ecx + 8]
10015ade  fxch st(2)
10015ae0  fmul dword ptr [ecx]
10015ae2  fxch st(2)
10015ae4  faddp st(1)
10015ae6  fld dword ptr [esi + 4]
10015ae9  fld dword ptr [esi + 8]
10015aec  fsub dword ptr [esp + 0x20]
10015af0  fxch st(1)
10015af2  fsub dword ptr [esp + 0x24]
10015af6  fld dword ptr [esi]
10015af8  fxch st(4)
10015afa  faddp st(3)
10015afc  fxch st(3)
10015afe  fsub dword ptr [esp + 0x10]
10015b02  fxch st(1)
10015b04  fmul dword ptr [ecx + 8]
10015b07  fld st(2)
10015b09  fxch st(4)
10015b0b  fmul dword ptr [ecx + 4]
10015b0e  fxch st(4)
10015b10  fcomp dword ptr [0x1001a1cc]
10015b16  fxch st(1)
10015b18  fmul dword ptr [ecx]
10015b1a  fxch st(3)
10015b1c  faddp st(1)
10015b1e  fxch st(2)
10015b20  fnstsw ax
10015b22  faddp st(2)
10015b24  fxch st(1)
10015b26  test ah, 0x41
10015b29  fstp dword ptr [esp + 0x14]
10015b2d  jne 0x10015b44
10015b2f  fld dword ptr [esp + 0x14]
10015b33  fcomp dword ptr [0x1001a1cc]
10015b39  fnstsw ax
10015b3b  test ah, 0x41
10015b3e  je 0x10015c59
10015b44  fcom dword ptr [0x1001a1cc]
10015b4a  fnstsw ax
10015b4c  test ah, 0x41
10015b4f  je 0x10015b77
10015b51  mov eax, ebx
10015b53  mov ebp, dword ptr [eax]
10015b55  mov dword ptr [edi], ebp
10015b57  mov ebp, dword ptr [eax + 4]
10015b5a  mov dword ptr [edi + 4], ebp
10015b5d  mov ebp, dword ptr [esp + 0x18]
10015b61  mov eax, dword ptr [eax + 8]
10015b64  mov dword ptr [edi + 8], eax
10015b67  mov edi, dword ptr [esp + 0x28]
10015b6b  add edi, 0xc
10015b6e  inc ebp
10015b6f  mov dword ptr [esp + 0x28], edi
10015b73  mov dword ptr [esp + 0x18], ebp
10015b77  fcomp dword ptr [0x1001a1cc]
10015b7d  fnstsw ax
10015b7f  test ah, 0x41
10015b82  je 0x10015b99
10015b84  fld dword ptr [esp + 0x14]
10015b88  fcomp dword ptr [0x1001a1cc]
10015b8e  fnstsw ax
10015b90  test ah, 0x41
10015b93  jne 0x10015c5b
10015b99  fld dword ptr [esi + 8]
10015b9c  fsub dword ptr [edx + 4]
10015b9f  fld dword ptr [esi + 4]
10015ba2  fld dword ptr [esi]
10015ba4  fsub dword ptr [ebx]
10015ba6  fld dword ptr [esp + 0x24]
10015baa  fld dword ptr [esp + 0x20]
10015bae  fxch st(3)
10015bb0  fsub dword ptr [edx]
10015bb2  add edi, 0xc
10015bb5  inc ebp
10015bb6  mov dword ptr [esp + 0x28], edi
10015bba  mov dword ptr [esp + 0x18], ebp
10015bbe  fld st(0)
10015bc0  fld st(5)
10015bc2  fxch st(4)
10015bc4  fstp dword ptr [esp + 0x14]
10015bc8  fld dword ptr [ecx]
10015bca  fxch st(3)
10015bcc  fmul dword ptr [ecx + 4]
10015bcf  fld dword ptr [edx + 4]
10015bd2  fxch st(6)
10015bd4  fmul dword ptr [ecx + 8]
10015bd7  faddp st(1)
10015bd9  fxch st(3)
10015bdb  fmul dword ptr [ebx]
10015bdd  fld dword ptr [ecx]
10015bdf  fmul dword ptr [esp + 0x10]
10015be3  faddp st(4)
10015be5  fxch st(5)
10015be7  fmul dword ptr [ecx + 8]
10015bea  faddp st(5)
10015bec  fld dword ptr [edx]
10015bee  fmul dword ptr [ecx + 4]
10015bf1  faddp st(5)
10015bf3  fld dword ptr [ecx]
10015bf5  fxch st(5)
10015bf7  fsubp st(3)
10015bf9  fxch st(4)
10015bfb  fmul dword ptr [esp + 0x14]
10015bff  fxch st(3)
10015c01  fmul dword ptr [ecx + 8]
10015c04  fxch st(4)
10015c06  fmul dword ptr [ecx + 4]
10015c09  fxch st(4)
10015c0b  faddp st(3)
10015c0d  fxch st(3)
10015c0f  faddp st(2)
10015c11  fxch st(1)
10015c13  fdivp st(1)
10015c15  fst dword ptr [esp + 0x10]
10015c19  fld dword ptr [esp + 0x10]
10015c1d  fld dword ptr [esp + 0x10]
10015c21  fxch st(2)
10015c23  fmul dword ptr [esp + 0x14]
10015c27  fxch st(1)
10015c29  fmul st(3)
10015c2b  fxch st(1)
10015c2d  fadd dword ptr [ebx]
10015c2f  fxch st(2)
10015c31  fmul st(4)
10015c33  fxch st(1)
10015c35  fadd dword ptr [edx]
10015c37  fxch st(1)
10015c39  fadd dword ptr [edx + 4]
10015c3c  fxch st(2)
10015c3e  fstp dword ptr [edi - 0xc]
10015c41  mov dword ptr [0x1003b994], 1
10015c4b  fstp dword ptr [edi - 8]
10015c4e  fstp dword ptr [edi - 4]
10015c51  fxch st(1)
10015c53  fstp st(0)
10015c55  fstp st(0)
10015c57  jmp 0x10015c5b
10015c59  fstp st(0)
10015c5b  mov eax, dword ptr [esp + 0x1c]
10015c5f  mov esi, dword ptr [esp + 0x67c]
10015c66  inc eax
10015c67  add edx, 0xc
10015c6a  cmp eax, esi
10015c6c  mov dword ptr [esp + 0x1c], eax
10015c70  jl 0x10015a69
10015c76  cmp dword ptr [esp + 0x67c], 2
10015c7e  jne 0x10015c8a
10015c80  cmp ebp, 2
10015c83  jle 0x10015c8a
10015c85  mov ebp, 2
10015c8a  mov edi, dword ptr [esp + 0x680]
10015c91  lea ecx, [ebp + ebp*2]
10015c95  shl ecx, 2
10015c98  mov edx, ecx
10015c9a  lea esi, [esp + 0x30]
10015c9e  shr ecx, 2
10015ca1  rep movsd dword ptr es:[edi], dword ptr [esi]
10015ca3  mov ecx, edx
10015ca5  mov eax, ebp
10015ca7  and ecx, 3
10015caa  rep movsb byte ptr es:[edi], byte ptr [esi]
10015cac  pop edi
10015cad  pop esi
10015cae  pop ebp
10015caf  pop ebx
10015cb0  add esp, 0x668
10015cb6  ret 
