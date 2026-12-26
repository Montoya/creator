100068b0  sub esp, 0x58
100068b3  push ebx
100068b4  push ebp
100068b5  push esi
100068b6  mov esi, dword ptr [esp + 0x6c]
100068ba  push edi
100068bb  push 0
100068bd  push esi
100068be  call 0x10005ad0
100068c3  add esp, 8
100068c6  mov ebp, eax
100068c8  push 1
100068ca  push esi
100068cb  call 0x10005ad0
100068d0  add esp, 8
100068d3  mov ebx, eax
100068d5  mov dword ptr [esp + 0x20], ebx
100068d9  push 2
100068db  push esi
100068dc  call 0x10005ad0
100068e1  add esp, 8
100068e4  mov dword ptr [esp + 0x24], eax
100068e8  push 8
100068ea  push esi
100068eb  call 0x10005ad0
100068f0  mov ecx, eax
100068f2  add esp, 8
100068f5  test ecx, ecx
100068f7  mov dword ptr [esp + 0x34], ecx
100068fb  mov edi, 8
10006900  mov eax, 1
10006905  je 0x1000690b
10006907  mov ax, word ptr [ecx + 6]
1000690b  test ebp, ebp
1000690d  je 0x1000691b
1000690f  mov di, word ptr [ebp + 4]
10006913  mov ax, word ptr [ebp + 6]
10006917  add di, 8
1000691b  test ebx, ebx
1000691d  je 0x10006fcf
10006923  mov edx, dword ptr [esp + 0x24]
10006927  test edx, edx
10006929  je 0x10006fcf
1000692f  test ecx, ecx
10006931  je 0x10006fcf
10006937  mov ecx, dword ptr [esp + 0x74]
1000693b  movsx eax, ax
1000693e  cmp ecx, eax
10006940  jg 0x10006fcf
10006946  mov esi, dword ptr [0x1001a088]
1000694c  movsx ebx, di
1000694f  mov dword ptr [esp + 0x28], ebx
10006953  lea ecx, [ebx*8]
1000695a  push ecx
1000695b  call esi
1000695d  lea edx, [ebx + ebx*2]
10006960  add esp, 4
10006963  shl edx, 2
10006966  push edx
10006967  mov dword ptr [esp + 0x14], eax
1000696b  call esi
1000696d  mov ecx, dword ptr [esp + 0x24]
10006971  mov dword ptr [esp + 0x30], eax
10006975  xor eax, eax
10006977  add esp, 4
1000697a  mov ax, word ptr [ecx + 4]
1000697e  shl eax, 2
10006981  push eax
10006982  call esi
10006984  mov edx, dword ptr [esp + 0x28]
10006988  mov dword ptr [esp + 0x18], eax
1000698c  xor eax, eax
1000698e  add esp, 4
10006991  mov ax, word ptr [edx + 4]
10006995  lea eax, [eax + eax*2]
10006998  shl eax, 1
1000699a  push eax
1000699b  call esi
1000699d  add esp, 4
100069a0  cmp di, 8
100069a4  mov dword ptr [esp + 0x1c], eax
100069a8  lea esi, [ebp + 8]
100069ab  jg 0x100069b1
100069ad  mov esi, dword ptr [esp + 0x74]
100069b1  mov ecx, dword ptr [esp + 0x10]
100069b5  xor eax, eax
100069b7  add ecx, 4
100069ba  mov dl, al
100069bc  mov word ptr [ecx - 4], 1
100069c2  and edx, 4
100069c5  add ecx, 8
100069c8  shl edx, 0xc
100069cb  mov word ptr [ecx - 0xa], dx
100069cf  mov dl, al
100069d1  and edx, 2
100069d4  shl edx, 0xd
100069d7  mov word ptr [ecx - 8], dx
100069db  mov dl, al
100069dd  and edx, 1
100069e0  shl edx, 0xe
100069e3  mov word ptr [ecx - 6], dx
100069e7  inc eax
100069e8  cmp eax, 8
100069eb  jl 0x100069ba
100069ed  lea eax, [ebx - 8]
100069f0  test eax, eax
100069f2  jle 0x10006a4e
100069f4  mov ecx, dword ptr [esp + 0x10]
100069f8  mov edx, eax
100069fa  add ecx, 0x42
100069fd  mov al, byte ptr [esi]
100069ff  mov edi, dword ptr [esp + 0x74]
10006a03  and eax, 7
10006a06  mov word ptr [ecx - 2], ax
10006a0a  test byte ptr [esi + 1], 0x80
10006a0e  je 0x10006a34
10006a10  lea eax, [edi + edi*2]
10006a13  mov edi, ecx
10006a15  lea eax, [esi + eax*2 - 4]
10006a19  mov ebx, dword ptr [eax]
10006a1b  mov dword ptr [edi], ebx
10006a1d  mov ax, word ptr [eax + 4]
10006a21  mov word ptr [edi + 4], ax
10006a25  xor eax, eax
10006a27  mov ax, word ptr [ebp + 6]
10006a2b  lea eax, [eax + eax*2]
10006a2e  lea esi, [esi + eax*2 - 6]
10006a32  jmp 0x10006a45
10006a34  lea eax, [esi + 2]
10006a37  mov edi, ecx
10006a39  mov ebx, dword ptr [eax]
10006a3b  mov dword ptr [edi], ebx
10006a3d  mov ax, word ptr [eax + 4]
10006a41  mov word ptr [edi + 4], ax
10006a45  add esi, 8
10006a48  add ecx, 8
10006a4b  dec edx
10006a4c  jne 0x100069fd
10006a4e  mov ecx, dword ptr [esp + 0x28]
10006a52  test ecx, ecx
10006a54  mov dword ptr [esp + 0x30], 0
10006a5c  jle 0x10006b36
10006a62  mov edx, dword ptr [esp + 0x10]
10006a66  mov dword ptr [esp + 0x18], ecx
10006a6a  lea eax, [edx + 2]
10006a6d  cmp word ptr [eax - 2], 2
10006a72  jne 0x10006b20
10006a78  mov cx, word ptr [eax]
10006a7b  mov edi, dword ptr [esp + 0x10]
10006a7f  movsx ecx, cx
10006a82  cmp word ptr [edi + ecx*8], 2
10006a87  mov dx, word ptr [eax + 2]
10006a8b  lea esi, [edi + ecx*8]
10006a8e  je 0x10006b18
10006a94  movsx edx, dx
10006a97  cmp word ptr [edi + edx*8], 2
10006a9c  lea edi, [edi + edx*8]
10006a9f  je 0x10006b18
10006aa1  movzx dx, byte ptr [eax + 5]
10006aa6  movzx cx, byte ptr [eax + 4]
10006aab  test dx, dx
10006aae  mov word ptr [eax - 2], 1
10006ab4  jne 0x10006abb
10006ab6  mov edx, 1
10006abb  mov bx, word ptr [esi + 2]
10006abf  and edx, 0xffff
10006ac5  movsx ebp, word ptr [edi + 2]
10006ac9  movsx ebx, bx
10006acc  sub ebp, ebx
10006ace  mov bx, word ptr [esi + 2]
10006ad2  imul ebp, edx
10006ad5  and ecx, 0xffff
10006adb  sar ebp, cl
10006add  add ebp, ebx
10006adf  mov word ptr [eax], bp
10006ae2  mov bx, word ptr [esi + 4]
10006ae6  movsx ebp, word ptr [edi + 4]
10006aea  movsx ebx, bx
10006aed  sub ebp, ebx
10006aef  mov bx, word ptr [esi + 4]
10006af3  imul ebp, edx
10006af6  sar ebp, cl
10006af8  add ebp, ebx
10006afa  mov word ptr [eax + 2], bp
10006afe  mov si, word ptr [esi + 6]
10006b02  movsx edi, word ptr [edi + 6]
10006b06  movsx ebx, si
10006b09  sub edi, ebx
10006b0b  imul edi, edx
10006b0e  sar edi, cl
10006b10  add edi, esi
10006b12  mov word ptr [eax + 4], di
10006b16  jmp 0x10006b20
10006b18  mov dword ptr [esp + 0x30], 1
10006b20  mov ecx, dword ptr [esp + 0x18]
10006b24  add eax, 8
10006b27  dec ecx
10006b28  mov dword ptr [esp + 0x18], ecx
10006b2c  jne 0x10006a6d
10006b32  mov ecx, dword ptr [esp + 0x28]
10006b36  mov eax, dword ptr [esp + 0x30]
10006b3a  test eax, eax
10006b3c  jne 0x10006a52
10006b42  mov eax, dword ptr [esp + 0x74]
10006b46  xor edx, edx
10006b48  mov byte ptr [esp + 0x74], 0x10
10006b4d  lea ecx, [eax - 1]
10006b50  mov eax, dword ptr [esp + 0x34]
10006b54  mov dx, word ptr [eax + 4]
10006b58  imul ecx, edx
10006b5b  lea eax, [ecx + eax + 8]
10006b5f  mov dword ptr [esp + 0x38], eax
10006b63  mov eax, dword ptr [esp + 0x78]
10006b67  test eax, eax
10006b69  je 0x10006f69
10006b6f  test byte ptr [esp + 0x78], 1
10006b74  je 0x10006f4e
10006b7a  mov eax, dword ptr [esp + 0x24]
10006b7e  xor esi, esi
10006b80  xor edi, edi
10006b82  mov dword ptr [esp + 0x3c], esi
10006b86  mov dword ptr [esp + 0x40], edi
10006b8a  mov dword ptr [esp + 0x44], esi
10006b8e  mov dword ptr [esp + 0x48], esi
10006b92  cmp word ptr [eax + 4], si
10006b96  lea ebx, [eax + 6]
10006b99  mov dword ptr [esp + 0x34], esi
10006b9d  jbe 0x10006ce5
10006ba3  test byte ptr [ebx + 1], 0x18
10006ba7  jne 0x10006cc2
10006bad  mov al, byte ptr [ebx]
10006baf  cmp al, 2
10006bb1  jbe 0x10006cc2
10006bb7  mov edx, dword ptr [esp + 0x38]
10006bbb  xor ecx, ecx
10006bbd  mov cx, word ptr [ebx + 2]
10006bc1  mov cl, byte ptr [ecx + edx - 1]
10006bc5  mov dl, byte ptr [esp + 0x74]
10006bc9  and cl, 0xf8
10006bcc  cmp cl, dl
10006bce  jne 0x10006cc2
10006bd4  test al, al
10006bd6  mov dword ptr [esp + 0x18], 0
10006bde  jbe 0x10006c4d
10006be0  lea ebp, [ebx + 4]
10006be3  mov ax, word ptr [ebp]
10006be7  mov ecx, dword ptr [esp + 0x20]
10006beb  and eax, 0x7fff
10006bf0  mov di, word ptr [ecx + eax*4 + 6]
10006bf5  mov ax, word ptr [ecx + eax*4 + 8]
10006bfa  xor ecx, ecx
10006bfc  mov word ptr [esp + 0x30], di
10006c01  test esi, esi
10006c03  mov word ptr [esp + 0x32], ax
10006c08  jle 0x10006c21
10006c0a  mov edx, dword ptr [esp + 0x14]
10006c0e  cmp word ptr [edx], di
10006c11  jne 0x10006c19
10006c13  cmp word ptr [edx + 2], ax
10006c17  je 0x10006c21
10006c19  inc ecx
10006c1a  add edx, 4
10006c1d  cmp ecx, esi
10006c1f  jl 0x10006c0e
10006c21  cmp ecx, esi
10006c23  jne 0x10006c39
10006c25  mov eax, dword ptr [esp + 0x14]
10006c29  mov edx, dword ptr [esp + 0x30]
10006c2d  mov dword ptr [eax + ecx*4], edx
10006c30  mov esi, dword ptr [esp + 0x44]
10006c34  inc esi
10006c35  mov dword ptr [esp + 0x44], esi
10006c39  mov eax, dword ptr [esp + 0x18]
10006c3d  xor ecx, ecx
10006c3f  mov cl, byte ptr [ebx]
10006c41  inc eax
10006c42  add ebp, 2
10006c45  cmp eax, ecx
10006c47  mov dword ptr [esp + 0x18], eax
10006c4b  jl 0x10006be3
10006c4d  xor eax, eax
10006c4f  mov ax, word ptr [ebx + 4]
10006c53  test ah, 0x80
10006c56  je 0x10006c6d
10006c58  mov edx, dword ptr [esp + 0x20]
10006c5c  and eax, 0x7fff
10006c61  mov si, word ptr [edx + eax*4 + 8]
10006c66  mov ax, word ptr [edx + eax*4 + 6]
10006c6b  jmp 0x10006c7b
10006c6d  mov edx, dword ptr [esp + 0x20]
10006c71  mov si, word ptr [edx + eax*4 + 6]
10006c76  mov ax, word ptr [edx + eax*4 + 8]
10006c7b  xor ecx, ecx
10006c7d  mov cx, word ptr [ebx + 6]
10006c81  test ch, 0x80
10006c84  je 0x10006c93
10006c86  and ecx, 0x7fff
10006c8c  mov dx, word ptr [edx + ecx*4 + 6]
10006c91  jmp 0x10006c98
10006c93  mov dx, word ptr [edx + ecx*4 + 8]
10006c98  mov ecx, dword ptr [esp + 0x48]
10006c9c  mov edi, dword ptr [esp + 0x1c]
10006ca0  lea ecx, [ecx + ecx*2]
10006ca3  lea ecx, [edi + ecx*2]
10006ca6  mov word ptr [ecx], ax
10006ca9  mov word ptr [ecx + 2], si
10006cad  mov word ptr [ecx + 4], dx
10006cb1  mov eax, dword ptr [esp + 0x48]
10006cb5  mov esi, dword ptr [esp + 0x44]
10006cb9  mov edi, dword ptr [esp + 0x40]
10006cbd  inc eax
10006cbe  mov dword ptr [esp + 0x48], eax
10006cc2  mov eax, dword ptr [esp + 0x34]
10006cc6  xor edx, edx
10006cc8  mov dl, byte ptr [ebx]
10006cca  xor ecx, ecx
10006ccc  inc eax
10006ccd  lea ebx, [ebx + edx*2 + 4]
10006cd1  mov edx, dword ptr [esp + 0x24]
10006cd5  mov dword ptr [esp + 0x34], eax
10006cd9  mov cx, word ptr [edx + 4]
10006cdd  cmp eax, ecx
10006cdf  jl 0x10006ba3
10006ce5  mov eax, dword ptr [esp + 0x28]
10006ce9  xor ebp, ebp
10006ceb  test eax, eax
10006ced  jle 0x10006e5a
10006cf3  mov eax, dword ptr [esp + 0x10]
10006cf7  mov ebx, dword ptr [esp + 0x70]
10006cfb  add eax, 4
10006cfe  mov dword ptr [esp + 0x18], eax
10006d02  xor ecx, ecx
10006d04  test esi, esi
10006d06  jle 0x10006e42
10006d0c  mov eax, dword ptr [esp + 0x14]
10006d10  xor edx, edx
10006d12  mov dx, word ptr [eax]
10006d15  cmp edx, ebp
10006d17  je 0x10006d30
10006d19  xor edx, edx
10006d1b  mov dx, word ptr [eax + 2]
10006d1f  cmp edx, ebp
10006d21  je 0x10006d30
10006d23  inc ecx
10006d24  add eax, 4
10006d27  cmp ecx, esi
10006d29  jl 0x10006d10
10006d2b  jmp 0x10006e42
10006d30  mov ecx, dword ptr [esp + 0x2c]
10006d34  mov edx, dword ptr [esp + 0x18]
10006d38  lea eax, [edi + edi*2]
10006d3b  fild dword ptr [ebx + 0x1a]
10006d3e  lea esi, [ecx + eax*4]
10006d41  movsx eax, word ptr [edx - 2]
10006d45  mov dword ptr [esp + 0x34], eax
10006d49  fild dword ptr [esp + 0x34]
10006d4d  fmulp st(1)
10006d4f  fmul qword ptr [0x1001a108]
10006d55  call 0x10019e30
10006d5a  mov ecx, dword ptr [ebx + 0x26]
10006d5d  mov edx, dword ptr [esp + 0x18]
10006d61  sub ecx, eax
10006d63  mov dword ptr [esi], ecx
10006d65  movsx eax, word ptr [edx]
10006d68  fild dword ptr [ebx + 0x1e]
10006d6b  mov dword ptr [esp + 0x34], eax
10006d6f  fild dword ptr [esp + 0x34]
10006d73  fmulp st(1)
10006d75  fmul qword ptr [0x1001a108]
10006d7b  call 0x10019e30
10006d80  mov ecx, dword ptr [ebx + 0x2a]
10006d83  mov edx, dword ptr [esp + 0x18]
10006d87  sub ecx, eax
10006d89  mov dword ptr [esi + 4], ecx
10006d8c  movsx eax, word ptr [edx + 2]
10006d90  fild dword ptr [ebx + 0x22]
10006d93  mov dword ptr [esp + 0x34], eax
10006d97  fild dword ptr [esp + 0x34]
10006d9b  fmulp st(1)
10006d9d  fmul qword ptr [0x1001a108]
10006da3  call 0x10019e30
10006da8  mov ecx, dword ptr [ebx + 0x2e]
10006dab  sub ecx, eax
10006dad  mov dword ptr [esi + 8], ecx
10006db0  mov esi, dword ptr [esp + 0x44]
10006db4  xor ecx, ecx
10006db6  test esi, esi
10006db8  jle 0x10006de8
10006dba  mov eax, dword ptr [esp + 0x14]
10006dbe  xor edx, edx
10006dc0  mov dx, word ptr [eax]
10006dc3  cmp edx, ebp
10006dc5  jne 0x10006dce
10006dc7  mov word ptr [eax], di
10006dca  mov esi, dword ptr [esp + 0x44]
10006dce  xor edx, edx
10006dd0  mov dx, word ptr [eax + 2]
10006dd4  cmp edx, ebp
10006dd6  jne 0x10006de0
10006dd8  mov word ptr [eax + 2], di
10006ddc  mov esi, dword ptr [esp + 0x44]
10006de0  inc ecx
10006de1  add eax, 4
10006de4  cmp ecx, esi
10006de6  jl 0x10006dbe
10006de8  mov eax, dword ptr [esp + 0x48]
10006dec  xor ecx, ecx
10006dee  test eax, eax
10006df0  jle 0x10006e39
10006df2  mov eax, dword ptr [esp + 0x1c]
10006df6  add eax, 4
10006df9  xor edx, edx
10006dfb  mov dx, word ptr [eax - 4]
10006dff  cmp edx, ebp
10006e01  jne 0x10006e0b
10006e03  mov word ptr [eax - 4], di
10006e07  mov esi, dword ptr [esp + 0x44]
10006e0b  xor edx, edx
10006e0d  mov dx, word ptr [eax - 2]
10006e11  cmp edx, ebp
10006e13  jne 0x10006e1d
10006e15  mov word ptr [eax - 2], di
10006e19  mov esi, dword ptr [esp + 0x44]
10006e1d  xor edx, edx
10006e1f  mov dx, word ptr [eax]
10006e22  cmp edx, ebp
10006e24  jne 0x10006e2d
10006e26  mov word ptr [eax], di
10006e29  mov esi, dword ptr [esp + 0x44]
10006e2d  mov edx, dword ptr [esp + 0x48]
10006e31  inc ecx
10006e32  add eax, 6
10006e35  cmp ecx, edx
10006e37  jl 0x10006df9
10006e39  mov edi, dword ptr [esp + 0x40]
10006e3d  inc edi
10006e3e  mov dword ptr [esp + 0x40], edi
10006e42  mov ecx, dword ptr [esp + 0x18]
10006e46  mov eax, dword ptr [esp + 0x28]
10006e4a  inc ebp
10006e4b  add ecx, 8
10006e4e  cmp ebp, eax
10006e50  mov dword ptr [esp + 0x18], ecx
10006e54  jl 0x10006d02
10006e5a  mov eax, dword ptr [esp + 0x48]
10006e5e  lea edx, [esi*4 + 0x10]
10006e65  lea eax, [eax + edi*2]
10006e68  lea ecx, [eax + eax*2]
10006e6b  lea edi, [edx + ecx*2]
10006e6e  mov dword ptr [esp + 0x3c], edi
10006e72  lea eax, [edi + 0x15]
10006e75  push eax
10006e76  call 0x10006fe0
10006e7b  add esp, 4
10006e7e  cmp eax, -1
10006e81  je 0x10006fa1
10006e87  mov ebp, dword ptr [esp + 0x6c]
10006e8b  mov eax, dword ptr [ebp + 0x80]
10006e91  test eax, eax
10006e93  jne 0x10006ec2
10006e95  mov ecx, dword ptr [0x1001bc60]
10006e9b  mov edx, dword ptr [0x1001bc64]
10006ea1  lea eax, [esp + 0x50]
10006ea5  push 4
10006ea7  lea esi, [edx + ecx]
10006eaa  push eax
10006eab  push esi
10006eac  mov dword ptr [esp + 0x5c], 4
10006eb4  call 0x100057d0
10006eb9  add esp, 0xc
10006ebc  mov dword ptr [ebp + 0x80], esi
10006ec2  mov eax, dword ptr [ebp + 0x80]
10006ec8  lea ecx, [esp + 0x3c]
10006ecc  push 0x10
10006ece  push ecx
10006ecf  mov esi, dword ptr [eax]
10006ed1  add esi, eax
10006ed3  push esi
10006ed4  call 0x100057d0
10006ed9  mov eax, dword ptr [esp + 0x4c]
10006edd  add esp, 0xc
10006ee0  add esi, 0x10
10006ee3  lea edx, [eax + eax*2]
10006ee6  mov eax, dword ptr [esp + 0x2c]
10006eea  shl edx, 2
10006eed  push edx
10006eee  push eax
10006eef  push esi
10006ef0  call 0x100057d0
10006ef5  mov eax, dword ptr [esp + 0x4c]
10006ef9  mov edx, dword ptr [esp + 0x50]
10006efd  add esp, 0xc
10006f00  lea ecx, [eax + eax*2]
10006f03  lea eax, [edx*4]
10006f0a  push eax
10006f0b  lea esi, [esi + ecx*4]
10006f0e  mov ecx, dword ptr [esp + 0x18]
10006f12  push ecx
10006f13  push esi
10006f14  call 0x100057d0
10006f19  mov eax, dword ptr [esp + 0x54]
10006f1d  mov ecx, dword ptr [esp + 0x50]
10006f21  add esp, 0xc
10006f24  lea edx, [eax + eax*2]
10006f27  mov eax, dword ptr [esp + 0x1c]
10006f2b  shl edx, 1
10006f2d  push edx
10006f2e  lea edx, [esi + ecx*4]
10006f31  push eax
10006f32  push edx
10006f33  call 0x100057d0
10006f38  mov eax, dword ptr [ebp + 0x80]
10006f3e  add esp, 0xc
10006f41  mov ecx, dword ptr [eax]
10006f43  add ecx, edi
10006f45  mov dword ptr [eax], ecx
10006f47  mov eax, dword ptr [ebp + 0x7c]
10006f4a  inc eax
10006f4b  mov dword ptr [ebp + 0x7c], eax
10006f4e  mov cl, byte ptr [esp + 0x74]
10006f52  mov eax, dword ptr [esp + 0x78]
10006f56  add cl, 8
10006f59  sar eax, 1
10006f5b  mov byte ptr [esp + 0x74], cl
10006f5f  mov dword ptr [esp + 0x78], eax
10006f63  jne 0x10006b6f
10006f69  mov ecx, dword ptr [esp + 0x10]
10006f6d  mov esi, dword ptr [0x1001a094]
10006f73  push ecx
10006f74  call esi
10006f76  mov edx, dword ptr [esp + 0x30]
10006f7a  add esp, 4
10006f7d  push edx
10006f7e  call esi
10006f80  mov eax, dword ptr [esp + 0x18]
10006f84  add esp, 4
10006f87  push eax
10006f88  call esi
10006f8a  mov ecx, dword ptr [esp + 0x20]
10006f8e  add esp, 4
10006f91  push ecx
10006f92  call esi
10006f94  add esp, 4
10006f97  xor eax, eax
10006f99  pop edi
10006f9a  pop esi
10006f9b  pop ebp
10006f9c  pop ebx
10006f9d  add esp, 0x58
10006fa0  ret 
10006fa1  mov eax, dword ptr [esp + 0x10]
10006fa5  mov esi, dword ptr [0x1001a094]
10006fab  push eax
10006fac  call esi
10006fae  mov ecx, dword ptr [esp + 0x30]
10006fb2  add esp, 4
10006fb5  push ecx
10006fb6  call esi
10006fb8  mov edx, dword ptr [esp + 0x18]
10006fbc  add esp, 4
10006fbf  push edx
10006fc0  call esi
10006fc2  mov eax, dword ptr [esp + 0x20]
10006fc6  add esp, 4
10006fc9  push eax
10006fca  call esi
10006fcc  add esp, 4
10006fcf  pop edi
10006fd0  pop esi
10006fd1  pop ebp
10006fd2  or eax, 0xffffffff
10006fd5  pop ebx
10006fd6  add esp, 0x58
10006fd9  ret 
