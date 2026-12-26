100019e0  sub esp, 0x5c
100019e3  push ebp
100019e4  push esi
100019e5  mov esi, dword ptr [esp + 0x68]
100019e9  xor ebp, ebp
100019eb  push ebp
100019ec  push esi
100019ed  call 0x10001370
100019f2  add esp, 8
100019f5  cmp eax, ebp
100019f7  je 0x100022fe
100019fd  mov ecx, dword ptr [0x1001bc58]
10001a03  movsx eax, si
10001a06  mov ecx, dword ptr [ecx + eax*4]
10001a09  cmp ecx, ebp
10001a0b  je 0x100022fe
10001a11  mov dword ptr [0x1001bc78], ebp
10001a17  mov eax, dword ptr [ecx + 0x28]
10001a1a  cdq 
10001a1b  sub eax, edx
10001a1d  push edi
10001a1e  sar eax, 1
10001a20  mov dword ptr [esp + 0x30], eax
10001a24  mov eax, dword ptr [ecx + 0x2c]
10001a27  cdq 
10001a28  sub eax, edx
10001a2a  push ebx
10001a2b  sar eax, 1
10001a2d  mov dword ptr [esp + 0x38], eax
10001a31  mov eax, dword ptr [ecx + 0x30]
10001a34  cdq 
10001a35  sub eax, edx
10001a37  lea edx, [esp + 0x10]
10001a3b  sar eax, 1
10001a3d  mov dword ptr [esp + 0x3c], eax
10001a41  lea eax, [esp + 0x10]
10001a45  push edx
10001a46  lea ecx, [esp + 0x14]
10001a4a  push eax
10001a4b  push ecx
10001a4c  push ebp
10001a4d  lea edx, [esp + 0x4c]
10001a51  push esi
10001a52  lea eax, [esp + 0x4c]
10001a56  push edx
10001a57  lea ecx, [esp + 0x4c]
10001a5b  push eax
10001a5c  push ecx
10001a5d  call 0x10001260
10001a62  add esp, 0x20
10001a65  push 0x803
10001a6a  push esi
10001a6b  call 0x10007900
10001a70  mov edi, dword ptr [esp + 0x7c]
10001a74  add esp, 8
10001a77  cmp edi, ebp
10001a79  jle 0x10001b6e
10001a7f  mov eax, dword ptr [0x1001bc6c]
10001a84  mov esi, dword ptr [0x1001bc5c]
10001a8a  cmp eax, ebp
10001a8c  mov dword ptr [esp + 0x10], ebp
10001a90  jl 0x10001b6a
10001a96  cmp word ptr [esi], bp
10001a99  jbe 0x10001b4a
10001a9f  mov eax, dword ptr [esi + 0x28]
10001aa2  lea ecx, [esp + 0x14]
10001aa6  cdq 
10001aa7  sub eax, edx
10001aa9  sar eax, 1
10001aab  mov dword ptr [esp + 0x40], eax
10001aaf  mov eax, dword ptr [esi + 0x2c]
10001ab2  cdq 
10001ab3  sub eax, edx
10001ab5  sar eax, 1
10001ab7  mov dword ptr [esp + 0x44], eax
10001abb  mov eax, dword ptr [esi + 0x30]
10001abe  cdq 
10001abf  sub eax, edx
10001ac1  lea edx, [esp + 0x14]
10001ac5  sar eax, 1
10001ac7  mov dword ptr [esp + 0x48], eax
10001acb  lea eax, [esp + 0x14]
10001acf  push edx
10001ad0  mov dx, word ptr [esi]
10001ad3  push eax
10001ad4  push ecx
10001ad5  push ebp
10001ad6  lea eax, [esp + 0x58]
10001ada  push edx
10001adb  lea ecx, [esp + 0x58]
10001adf  push eax
10001ae0  lea edx, [esp + 0x58]
10001ae4  push ecx
10001ae5  push edx
10001ae6  call 0x10001260
10001aeb  mov eax, dword ptr [esp + 0x60]
10001aef  mov ecx, dword ptr [esp + 0x54]
10001af3  sub eax, ecx
10001af5  mov ebx, dword ptr [esi + 0x2c]
10001af8  cdq 
10001af9  mov ecx, eax
10001afb  mov eax, dword ptr [esp + 0x64]
10001aff  xor ecx, edx
10001b01  add esp, 0x20
10001b04  sub ecx, edx
10001b06  mov edx, dword ptr [esp + 0x38]
10001b0a  sub eax, edx
10001b0c  cdq 
10001b0d  xor eax, edx
10001b0f  sub eax, edx
10001b11  mov edx, dword ptr [esp + 0x3c]
10001b15  add ecx, eax
10001b17  mov eax, dword ptr [esp + 0x48]
10001b1b  sub eax, edx
10001b1d  cdq 
10001b1e  xor eax, edx
10001b20  sub eax, edx
10001b22  mov edx, dword ptr [esi + 0x28]
10001b25  add ecx, eax
10001b27  mov eax, dword ptr [esi + 0x30]
10001b2a  add eax, ebx
10001b2c  add eax, edx
10001b2e  cdq 
10001b2f  sub eax, edx
10001b31  sar eax, 1
10001b33  add ecx, eax
10001b35  cmp ecx, edi
10001b37  jg 0x10001b4a
10001b39  mov dx, word ptr [esi]
10001b3c  push 0x800
10001b41  push edx
10001b42  call 0x10007900
10001b47  add esp, 8
10001b4a  mov eax, dword ptr [esp + 0x10]
10001b4e  mov ecx, dword ptr [0x1001bc6c]
10001b54  add esi, 0x98
10001b5a  inc eax
10001b5b  mov dword ptr [esp + 0x10], eax
10001b5f  movsx eax, ax
10001b62  cmp eax, ecx
10001b64  jle 0x10001a96
10001b6a  sub dword ptr [esp + 0x38], edi
10001b6e  mov ecx, dword ptr [0x1001bc78]
10001b74  xor eax, eax
10001b76  cmp ecx, ebp
10001b78  mov dword ptr [esp + 0x10], eax
10001b7c  jle 0x10001bf6
10001b7e  mov edx, dword ptr [0x1001bc80]
10001b84  push ebp
10001b85  movsx ecx, ax
10001b88  mov ax, word ptr [edx + ecx*4]
10001b8c  push eax
10001b8d  call 0x10001370
10001b92  mov ecx, dword ptr [eax + 0x10]
10001b95  add esp, 8
10001b98  cmp ecx, ebp
10001b9a  je 0x10001bab
10001b9c  cmp word ptr [ecx + 6], bp
10001ba0  je 0x10001bab
10001ba2  mov eax, ecx
10001ba4  mov ecx, dword ptr [eax + 0x10]
10001ba7  cmp ecx, ebp
10001ba9  jne 0x10001b9c
10001bab  mov ecx, dword ptr [eax + 0x3a]
10001bae  and ecx, 0xc
10001bb1  cmp cl, 0xc
10001bb4  jne 0x10001be0
10001bb6  mov dx, word ptr [eax + 6]
10001bba  push edx
10001bbb  call 0x10016df0
10001bc0  movsx eax, word ptr [esp + 0x14]
10001bc5  mov ecx, dword ptr [0x1001bc80]
10001bcb  add esp, 4
10001bce  mov dx, word ptr [ecx + eax*4]
10001bd2  push 0x805
10001bd7  push edx
10001bd8  call 0x10007900
10001bdd  add esp, 8
10001be0  mov eax, dword ptr [esp + 0x10]
10001be4  mov edx, dword ptr [0x1001bc78]
10001bea  inc eax
10001beb  movsx ecx, ax
10001bee  cmp ecx, edx
10001bf0  mov dword ptr [esp + 0x10], eax
10001bf4  jl 0x10001b7e
10001bf6  cmp dword ptr [0x1001bbf0], ebp
10001bfc  jne 0x10001c0d
10001bfe  mov edx, dword ptr [0x1003d1f0]
10001c04  mov eax, dword ptr [edx + 0x360]
10001c0a  mov word ptr [eax], bp
10001c0d  mov ecx, dword ptr [0x1003d1f0]
10001c13  mov edx, dword ptr [ecx + 0x6a0]
10001c19  call dword ptr [edx + 0x308]
10001c1f  push 0x41
10001c21  call 0x100013d0
10001c26  mov ax, word ptr [eax]
10001c29  add esp, 4
10001c2c  mov dword ptr [esp + 0x10], eax
10001c30  push 0x1000
10001c35  push eax
10001c36  call 0x10007900
10001c3b  mov ecx, dword ptr [0x1001bc78]
10001c41  add esp, 8
10001c44  xor eax, eax
10001c46  cmp ecx, ebp
10001c48  mov dword ptr [esp + 0x10], eax
10001c4c  jle 0x10001cfd
10001c52  mov edx, dword ptr [0x1001bc80]
10001c58  movsx ecx, ax
10001c5b  mov ecx, dword ptr [edx + ecx*4]
10001c5e  mov edx, dword ptr [0x1001bc58]
10001c64  mov edi, dword ptr [edx + ecx*4]
10001c67  cmp edi, ebp
10001c69  je 0x10001ce7
10001c6b  mov ax, word ptr [edi]
10001c6e  push ebp
10001c6f  push eax
10001c70  call 0x10001370
10001c75  mov ecx, dword ptr [eax + 0x3a]
10001c78  add esp, 8
10001c7b  and ecx, 0x68
10001c7e  cmp cl, 0x40
10001c81  jne 0x10001ce3
10001c83  mov dx, word ptr [edi + 2]
10001c87  mov word ptr [esp + 0x14], dx
10001c8c  mov eax, dword ptr [esp + 0x14]
10001c90  push ebp
10001c91  push eax
10001c92  call 0x10001370
10001c97  mov ecx, dword ptr [eax + 8]
10001c9a  add esp, 8
10001c9d  cmp ecx, ebp
10001c9f  je 0x10001ce3
10001ca1  lea esi, [eax + ecx]
10001ca4  mov cx, word ptr [eax + ecx + 6]
10001ca9  cmp cx, word ptr [edi]
10001cac  jne 0x10001cb7
10001cae  mov eax, dword ptr [esi + 0xc]
10001cb1  cmp eax, ebp
10001cb3  je 0x10001ce3
10001cb5  add esi, eax
10001cb7  mov eax, dword ptr [0x1001bc58]
10001cbc  xor edx, edx
10001cbe  mov dx, word ptr [esi + 6]
10001cc2  mov eax, dword ptr [eax + edx*4]
10001cc5  cmp eax, ebp
10001cc7  je 0x10001ccd
10001cc9  mov word ptr [eax + 2], bp
10001ccd  push ebp
10001cce  push ebp
10001ccf  call 0x10001370
10001cd4  add esp, 8
10001cd7  push eax
10001cd8  push esi
10001cd9  call 0x10009c60
10001cde  add esp, 8
10001ce1  jmp 0x10001c8c
10001ce3  mov eax, dword ptr [esp + 0x10]
10001ce7  mov ecx, dword ptr [0x1001bc78]
10001ced  inc eax
10001cee  movsx edx, ax
10001cf1  cmp edx, ecx
10001cf3  mov dword ptr [esp + 0x10], eax
10001cf7  jl 0x10001c52
10001cfd  xor eax, eax
10001cff  cmp ecx, ebp
10001d01  mov dword ptr [esp + 0x10], eax
10001d05  jle 0x1000228b
10001d0b  mov edi, dword ptr [esp + 0x70]
10001d0f  jmp 0x10001d13
10001d11  xor ebp, ebp
10001d13  mov ecx, dword ptr [0x1001bc80]
10001d19  movsx eax, ax
10001d1c  mov eax, dword ptr [ecx + eax*4]
10001d1f  cmp eax, -1
10001d22  je 0x1000226f
10001d28  mov edx, dword ptr [0x1001bc58]
10001d2e  mov eax, dword ptr [edx + eax*4]
10001d31  mov bx, word ptr [eax]
10001d34  lea esi, [eax + 2]
10001d37  mov ax, word ptr [eax + 2]
10001d3b  cmp ax, bp
10001d3e  je 0x10001d6f
10001d40  push ebp
10001d41  push eax
10001d42  call 0x10001370
10001d47  mov eax, dword ptr [eax + 0x3a]
10001d4a  add esp, 8
10001d4d  and eax, 7
10001d50  cmp al, 6
10001d52  jne 0x10001d6f
10001d54  mov bx, word ptr [esi]
10001d57  mov edx, dword ptr [0x1001bc58]
10001d5d  movsx ecx, bx
10001d60  mov eax, dword ptr [edx + ecx*4]
10001d63  lea esi, [eax + 2]
10001d66  mov ax, word ptr [eax + 2]
10001d6a  cmp ax, bp
10001d6d  jne 0x10001d40
10001d6f  movsx ecx, word ptr [esp + 0x10]
10001d74  mov edx, dword ptr [0x1001bc80]
10001d7a  movsx eax, bx
10001d7d  cmp eax, dword ptr [edx + ecx*4]
10001d80  je 0x10001e2b
10001d86  mov eax, dword ptr [0x1001bc78]
10001d8b  xor ecx, ecx
10001d8d  cmp eax, ebp
10001d8f  mov dword ptr [esp + 0x14], ecx
10001d93  jle 0x10001e2b
10001d99  mov edx, dword ptr [0x1001bc80]
10001d9f  movsx eax, cx
10001da2  mov eax, dword ptr [edx + eax*4]
10001da5  cmp eax, -1
10001da8  je 0x10001e16
10001daa  cmp cx, word ptr [esp + 0x10]
10001daf  je 0x10001e16
10001db1  mov edx, dword ptr [0x1001bc58]
10001db7  mov eax, dword ptr [edx + eax*4]
10001dba  mov bp, word ptr [eax]
10001dbd  lea esi, [eax + 2]
10001dc0  mov ax, word ptr [eax + 2]
10001dc4  test ax, ax
10001dc7  je 0x10001dfd
10001dc9  push 0
10001dcb  push eax
10001dcc  call 0x10001370
10001dd1  mov eax, dword ptr [eax + 0x3a]
10001dd4  add esp, 8
10001dd7  and eax, 7
10001dda  cmp al, 6
10001ddc  jne 0x10001df9
10001dde  mov bp, word ptr [esi]
10001de1  mov edx, dword ptr [0x1001bc58]
10001de7  movsx ecx, bp
10001dea  mov eax, dword ptr [edx + ecx*4]
10001ded  lea esi, [eax + 2]
10001df0  mov ax, word ptr [eax + 2]
10001df4  test ax, ax
10001df7  jne 0x10001dc9
10001df9  mov ecx, dword ptr [esp + 0x14]
10001dfd  cmp bp, bx
10001e00  jne 0x10001e16
10001e02  movsx eax, cx
10001e05  mov ecx, dword ptr [0x1001bc80]
10001e0b  mov dword ptr [ecx + eax*4], 0xffffffff
10001e12  mov ecx, dword ptr [esp + 0x14]
10001e16  mov eax, dword ptr [0x1001bc78]
10001e1b  inc ecx
10001e1c  movsx edx, cx
10001e1f  cmp edx, eax
10001e21  mov dword ptr [esp + 0x14], ecx
10001e25  jl 0x10001d99
10001e2b  push 0
10001e2d  push ebx
10001e2e  call 0x10001370
10001e33  mov ecx, dword ptr [eax + 0x1e]
10001e36  add esp, 8
10001e39  test ecx, ecx
10001e3b  je 0x1000226f
10001e41  mov ecx, dword ptr [eax + 0x3a]
10001e44  test ch, 0x40
10001e47  jne 0x1000226f
10001e4d  mov edx, dword ptr [0x1001bbe8]
10001e53  xor ecx, ecx
10001e55  test edx, edx
10001e57  mov dword ptr [esp + 0x14], ecx
10001e5b  jle 0x10001e7a
10001e5d  mov esi, dword ptr [0x1001bbe4]
10001e63  xor eax, eax
10001e65  shl eax, 5
10001e68  cmp word ptr [eax + esi], bx
10001e6c  je 0x10001e7a
10001e6e  inc ecx
10001e6f  movsx eax, cx
10001e72  cmp eax, edx
10001e74  mov dword ptr [esp + 0x14], ecx
10001e78  jl 0x10001e65
10001e7a  movsx eax, cx
10001e7d  cmp eax, edx
10001e7f  jne 0x1000226f
10001e85  push 0
10001e87  push ebx
10001e88  call 0x10001370
10001e8d  mov ecx, dword ptr [eax + 0x3a]
10001e90  add esp, 8
10001e93  test ecx, 0x8020
10001e99  jne 0x10001eae
10001e9b  mov edx, ecx
10001e9d  and edx, 0xe
10001ea0  cmp dl, 0xe
10001ea3  je 0x10001eae
10001ea5  or dword ptr [eax + 0x3e], 0x20000000
10001eac  jmp 0x10001eb4
10001eae  or ch, 0x40
10001eb1  mov dword ptr [eax + 0x3a], ecx
10001eb4  mov ecx, eax
10001eb6  mov eax, dword ptr [eax + 0x10]
10001eb9  test eax, eax
10001ebb  je 0x10001ecd
10001ebd  cmp word ptr [eax + 6], 0
10001ec2  je 0x10001ecd
10001ec4  mov ecx, eax
10001ec6  mov eax, dword ptr [ecx + 0x10]
10001ec9  test eax, eax
10001ecb  jne 0x10001ebd
10001ecd  mov eax, dword ptr [ecx + 0x3a]
10001ed0  and eax, 0xc
10001ed3  cmp al, 0xc
10001ed5  jne 0x10001ee4
10001ed7  mov cx, word ptr [ecx + 6]
10001edb  push ecx
10001edc  call 0x10016df0
10001ee1  add esp, 4
10001ee4  mov ax, word ptr [0x1001b030]
10001eea  or ebp, 0xffffffff
10001eed  test ax, ax
10001ef0  jle 0x10001f10
10001ef2  push 0
10001ef4  push eax
10001ef5  call 0x10001370
10001efa  add esp, 8
10001efd  test eax, eax
10001eff  je 0x10001f10
10001f01  mov ecx, dword ptr [eax + 8]
10001f04  test ecx, ecx
10001f06  je 0x10001f10
10001f08  mov bp, word ptr [eax + ecx + 6]
10001f0d  lea edi, [eax + ecx]
10001f10  test bp, bp
10001f13  jle 0x10002056
10001f19  xor esi, esi
10001f1b  push esi
10001f1c  push esi
10001f1d  call 0x10001370
10001f22  add esp, 8
10001f25  push eax
10001f26  push edi
10001f27  call 0x10009c60
10001f2c  add esp, 8
10001f2f  lea edx, [esp + 0x70]
10001f33  lea eax, [esp + 0x70]
10001f37  lea ecx, [esp + 0x70]
10001f3b  push edx
10001f3c  push eax
10001f3d  push ecx
10001f3e  push esi
10001f3f  lea edx, [esp + 0x30]
10001f43  push ebx
10001f44  lea eax, [esp + 0x30]
10001f48  push edx
10001f49  lea ecx, [esp + 0x30]
10001f4d  push eax
10001f4e  mov dword ptr [edi + 0x2e], esi
10001f51  mov dword ptr [edi + 0x2a], esi
10001f54  mov dword ptr [edi + 0x26], esi
10001f57  mov dword ptr [edi + 0x3e], esi
10001f5a  mov dword ptr [edi + 0x3a], 0x800000
10001f61  push ecx
10001f62  mov dword ptr [esp + 0x40], esi
10001f66  mov dword ptr [esp + 0x3c], esi
10001f6a  mov dword ptr [esp + 0x38], esi
10001f6e  call 0x10001260
10001f73  add esp, 0x20
10001f76  push esi
10001f77  push ebx
10001f78  call 0x10001370
10001f7d  add esp, 8
10001f80  push edi
10001f81  push eax
10001f82  call 0x10009290
10001f87  add esp, 8
10001f8a  push esi
10001f8b  push ebx
10001f8c  call 0x10001370
10001f91  mov edx, dword ptr [esp + 0x20]
10001f95  add esp, 8
10001f98  mov dword ptr [eax + 0x26], edx
10001f9b  mov ecx, dword ptr [esp + 0x1c]
10001f9f  mov dword ptr [eax + 0x2a], ecx
10001fa2  mov edx, dword ptr [esp + 0x20]
10001fa6  push esi
10001fa7  push ebp
10001fa8  mov dword ptr [eax + 0x2e], edx
10001fab  call 0x10001370
10001fb0  add esp, 8
10001fb3  mov edi, eax
10001fb5  push 1
10001fb7  push edi
10001fb8  call 0x10018170
10001fbd  add esp, 8
10001fc0  push 5
10001fc2  push ebp
10001fc3  call 0x10001370
10001fc8  mov esi, eax
10001fca  add esp, 8
10001fcd  test esi, esi
10001fcf  je 0x1000200d
10001fd1  call dword ptr [0x1001a090]
10001fd7  and eax, 0xfff
10001fdc  sub eax, 0x800
10001fe1  mov word ptr [esi + 4], ax
10001fe5  call dword ptr [0x1001a090]
10001feb  and eax, 0xfff
10001ff0  sub eax, 0x800
10001ff5  mov word ptr [esi + 6], ax
10001ff9  call dword ptr [0x1001a090]
10001fff  and eax, 0xfff
10002004  sub eax, 0x800
10002009  mov word ptr [esi + 8], ax
1000200d  push 3
1000200f  push ebp
10002010  call 0x10001370
10002015  mov ecx, eax
10002017  xor esi, esi
10002019  add esp, 8
1000201c  cmp ecx, esi
1000201e  je 0x100020f3
10002024  mov word ptr [ecx + 8], si
10002028  mov word ptr [ecx + 6], si
1000202c  mov word ptr [ecx + 4], si
10002030  mov eax, dword ptr [edi + 0x1a]
10002033  cdq 
10002034  sub eax, edx
10002036  sar eax, 1
10002038  mov dword ptr [ecx + 0x12], eax
1000203b  mov eax, dword ptr [edi + 0x1e]
1000203e  cdq 
1000203f  sub eax, edx
10002041  sar eax, 1
10002043  mov dword ptr [ecx + 0x16], eax
10002046  mov eax, dword ptr [edi + 0x22]
10002049  cdq 
1000204a  sub eax, edx
1000204c  sar eax, 1
1000204e  mov dword ptr [ecx + 0x1a], eax
10002051  jmp 0x100020f3
10002056  lea eax, [esp + 0x74]
1000205a  lea ecx, [esp + 0x74]
1000205e  push eax
1000205f  lea edx, [esp + 0x78]
10002063  xor edi, edi
10002065  push ecx
10002066  push edx
10002067  push edi
10002068  lea eax, [esp + 0x3c]
1000206c  push ebx
1000206d  lea ecx, [esp + 0x3c]
10002071  push eax
10002072  lea edx, [esp + 0x3c]
10002076  push ecx
10002077  push edx
10002078  mov dword ptr [esp + 0x4c], edi
1000207c  mov dword ptr [esp + 0x48], edi
10002080  mov dword ptr [esp + 0x44], edi
10002084  call 0x10001260
10002089  add esp, 0x20
1000208c  push edi
1000208d  push ebx
1000208e  call 0x10001370
10002093  mov esi, eax
10002095  add esp, 8
10002098  mov al, byte ptr [esi + 0x3a]
1000209b  push edi
1000209c  test al, 2
1000209e  push edi
1000209f  je 0x100020b2
100020a1  call 0x10001370
100020a6  add esp, 8
100020a9  push eax
100020aa  push esi
100020ab  call 0x10009290
100020b0  jmp 0x100020c1
100020b2  call 0x10001370
100020b7  add esp, 8
100020ba  push eax
100020bb  push esi
100020bc  call 0x10009c60
100020c1  add esp, 8
100020c4  push 0
100020c6  push ebx
100020c7  call 0x10001370
100020cc  add esp, 8
100020cf  push 0
100020d1  push ebx
100020d2  call 0x10001370
100020d7  mov edi, eax
100020d9  mov eax, dword ptr [esp + 0x2c]
100020dd  add esp, 8
100020e0  xor esi, esi
100020e2  mov dword ptr [edi + 0x26], eax
100020e5  mov ecx, dword ptr [esp + 0x28]
100020e9  mov dword ptr [edi + 0x2a], ecx
100020ec  mov edx, dword ptr [esp + 0x2c]
100020f0  mov dword ptr [edi + 0x2e], edx
100020f3  cmp bp, si
100020f6  jle 0x100020ff
100020f8  mov word ptr [esp + 0x4e], bp
100020fd  jmp 0x10002107
100020ff  movsx eax, bx
10002102  mov word ptr [esp + 0x4e], ax
10002107  mov word ptr [esp + 0x4c], bx
1000210c  mov dword ptr [esp + 0x50], 0xffffffff
10002114  mov eax, dword ptr [edi + 0x26]
10002117  mov dword ptr [esp + 0x60], eax
1000211b  mov ecx, dword ptr [edi + 0x2a]
1000211e  mov dword ptr [esp + 0x64], ecx
10002122  mov edx, dword ptr [edi + 0x2e]
10002125  mov dword ptr [esp + 0x68], edx
10002129  mov eax, dword ptr [edi + 0x1a]
1000212c  cdq 
1000212d  sub eax, edx
1000212f  mov edx, dword ptr [esp + 0x34]
10002133  mov ecx, eax
10002135  mov eax, dword ptr [edi + 0x26]
10002138  sar ecx, 1
1000213a  sub ecx, edx
1000213c  add ecx, eax
1000213e  mov dword ptr [esp + 0x54], ecx
10002142  mov eax, dword ptr [edi + 0x1e]
10002145  cdq 
10002146  sub eax, edx
10002148  mov edx, dword ptr [esp + 0x38]
1000214c  mov esi, eax
1000214e  mov eax, dword ptr [edi + 0x2a]
10002151  sar esi, 1
10002153  sub esi, edx
10002155  add esi, eax
10002157  mov dword ptr [esp + 0x58], esi
1000215b  mov eax, dword ptr [edi + 0x22]
1000215e  cdq 
1000215f  sub eax, edx
10002161  mov edx, dword ptr [esp + 0x3c]
10002165  mov ebp, eax
10002167  mov eax, dword ptr [edi + 0x2e]
1000216a  sar ebp, 1
1000216c  sub ebp, edx
1000216e  add ebp, eax
10002170  mov eax, ecx
10002172  cdq 
10002173  mov ecx, eax
10002175  mov eax, esi
10002177  xor ecx, edx
10002179  mov dword ptr [esp + 0x5c], ebp
1000217d  sub ecx, edx
1000217f  cdq 
10002180  xor eax, edx
10002182  sub eax, edx
10002184  add ecx, eax
10002186  mov eax, ebp
10002188  cdq 
10002189  xor eax, edx
1000218b  sub eax, edx
1000218d  add ecx, eax
1000218f  mov dword ptr [esp + 0x30], ecx
10002193  jne 0x1000219f
10002195  mov dword ptr [esp + 0x58], 0xa00
1000219d  jmp 0x100021e4
1000219f  fild dword ptr [esp + 0x30]
100021a3  fild dword ptr [esp + 0x54]
100021a7  fmul dword ptr [0x1001a0e8]
100021ad  fdiv st(1)
100021af  call 0x10019e30
100021b4  fild dword ptr [esp + 0x58]
100021b8  mov dword ptr [esp + 0x54], eax
100021bc  fmul dword ptr [0x1001a0e8]
100021c2  fdiv st(1)
100021c4  call 0x10019e30
100021c9  fild dword ptr [esp + 0x5c]
100021cd  mov dword ptr [esp + 0x58], eax
100021d1  fmul dword ptr [0x1001a0e8]
100021d7  fdiv st(1)
100021d9  call 0x10019e30
100021de  fstp st(0)
100021e0  mov dword ptr [esp + 0x5c], eax
100021e4  mov esi, dword ptr [0x1001a090]
100021ea  call esi
100021ec  mov edx, dword ptr [esp + 0x54]
100021f0  and eax, 0x7f
100021f3  add eax, 0x80
100021f8  mov ecx, dword ptr [esp + 0x58]
100021fc  imul edx, eax
100021ff  imul ecx, eax
10002202  mov dword ptr [esp + 0x54], edx
10002206  mov edx, dword ptr [esp + 0x5c]
1000220a  imul edx, eax
1000220d  shl ecx, 1
1000220f  mov dword ptr [esp + 0x58], ecx
10002213  mov dword ptr [esp + 0x5c], edx
10002217  call esi
10002219  mov ecx, dword ptr [esp + 0x54]
1000221d  and eax, 0x3fff
10002222  sub eax, 0x1fff
10002227  shl eax, 6
1000222a  add ecx, eax
1000222c  mov dword ptr [esp + 0x54], ecx
10002230  call esi
10002232  mov ecx, dword ptr [esp + 0x58]
10002236  and eax, 0x3fff
1000223b  sub eax, 0x1fff
10002240  shl eax, 6
10002243  add ecx, eax
10002245  mov dword ptr [esp + 0x58], ecx
10002249  call esi
1000224b  mov edx, dword ptr [esp + 0x5c]
1000224f  and eax, 0x3fff
10002254  sub eax, 0x1fff
10002259  shl eax, 6
1000225c  add edx, eax
1000225e  lea eax, [esp + 0x4c]
10002262  push eax
10002263  mov dword ptr [esp + 0x60], edx
10002267  call 0x10002310
1000226c  add esp, 4
1000226f  mov eax, dword ptr [esp + 0x10]
10002273  mov edx, dword ptr [0x1001bc78]
10002279  inc eax
1000227a  movsx ecx, ax
1000227d  cmp ecx, edx
1000227f  mov dword ptr [esp + 0x10], eax
10002283  jl 0x10001d11
10002289  xor ebp, ebp
1000228b  call 0x10002380
10002290  mov ecx, dword ptr [0x1001bbe8]
10002296  xor edx, edx
10002298  cmp ecx, ebp
1000229a  mov dword ptr [esp + 0x10], edx
1000229e  jle 0x100022cd
100022a0  mov esi, dword ptr [0x1001bbe4]
100022a6  movsx ecx, dx
100022a9  shl ecx, 5
100022ac  lea ecx, [ecx + esi + 4]
100022b0  cmp dword ptr [ecx], -1
100022b3  jne 0x100022bb
100022b5  mov dword ptr [ecx], eax
100022b7  mov edx, dword ptr [esp + 0x10]
100022bb  mov esi, dword ptr [0x1001bbe8]
100022c1  inc edx
100022c2  movsx ecx, dx
100022c5  cmp ecx, esi
100022c7  mov dword ptr [esp + 0x10], edx
100022cb  jl 0x100022a0
100022cd  push ebp
100022ce  push 0x7f
100022d0  push 0x40
100022d2  push 0x23
100022d4  call 0x10001740
100022d9  add esp, 0x10
100022dc  push 9
100022de  push 0x7f
100022e0  push 0x33
100022e2  push 0x23
100022e4  call 0x10001740
100022e9  add esp, 0x10
100022ec  push 8
100022ee  push 0x7f
100022f0  push 0x35
100022f2  push 0x23
100022f4  call 0x10001740
100022f9  add esp, 0x10
100022fc  pop ebx
100022fd  pop edi
100022fe  pop esi
100022ff  pop ebp
10002300  add esp, 0x5c
10002303  ret 
