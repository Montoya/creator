10007900  mov eax, dword ptr [0x1001bc80]
10007905  sub esp, 0x30
10007908  push ebx
10007909  xor ebx, ebx
1000790b  push ebp
1000790c  push esi
1000790d  cmp eax, ebx
1000790f  push edi
10007910  jne 0x1000793d
10007912  push 0x190
10007917  call dword ptr [0x1001a088]
1000791d  add esp, 4
10007920  cmp eax, ebx
10007922  mov dword ptr [0x1001bc80], eax
10007927  je 0x10007f7f
1000792d  mov dword ptr [0x1001bc7c], 0x64
10007937  mov dword ptr [0x1001bc78], ebx
1000793d  mov ebp, dword ptr [esp + 0x48]
10007941  test ebp, 0x2000
10007947  je 0x10007959
10007949  mov dword ptr [0x1001bc78], ebx
1000794f  xor eax, eax
10007951  pop edi
10007952  pop esi
10007953  pop ebp
10007954  pop ebx
10007955  add esp, 0x30
10007958  ret 
10007959  mov edi, dword ptr [esp + 0x44]
1000795d  test edi, 0x8000
10007963  jne 0x10007f7f
10007969  cmp dword ptr [0x1001bc58], ebx
1000796f  je 0x10007f7f
10007975  mov esi, edi
10007977  push ebx
10007978  push edi
10007979  mov dword ptr [esp + 0x18], esi
1000797d  call 0x10001370
10007982  mov ebx, eax
10007984  add esp, 8
10007987  test ebx, ebx
10007989  je 0x100079ef
1000798b  mov eax, dword ptr [ebx + 0x3a]
1000798e  test al, 4
10007990  je 0x100079ef
10007992  mov ecx, ebp
10007994  and ecx, 0xf
10007997  cmp cl, 7
1000799a  je 0x10007a42
100079a0  and eax, 7
100079a3  cmp al, 6
100079a5  jne 0x100079af
100079a7  and ebp, 0xffffbfff
100079ad  jmp 0x100079b5
100079af  and ebp, 0xfffffff5
100079b2  or ebp, 5
100079b5  mov eax, dword ptr [ebx + 8]
100079b8  xor esi, esi
100079ba  test eax, eax
100079bc  mov dword ptr [esp + 0x48], ebp
100079c0  mov dword ptr [esp + 0x10], esi
100079c4  je 0x100079df
100079c6  add ebx, eax
100079c8  test byte ptr [ebx + 0x3a], 2
100079cc  jne 0x100079d7
100079ce  mov eax, dword ptr [ebx + 0xc]
100079d1  test eax, eax
100079d3  je 0x100079df
100079d5  jmp 0x100079c6
100079d7  mov si, word ptr [ebx + 6]
100079db  mov dword ptr [esp + 0x10], esi
100079df  test si, si
100079e2  jne 0x10007a42
100079e4  or eax, 0xffffffff
100079e7  pop edi
100079e8  pop esi
100079e9  pop ebp
100079ea  pop ebx
100079eb  add esp, 0x30
100079ee  ret 
100079ef  mov eax, dword ptr [0x1001bc58]
100079f4  mov edx, edi
100079f6  and edx, 0xffff
100079fc  mov ebp, dword ptr [eax + edx*4]
100079ff  test ebp, ebp
10007a01  jne 0x10007a46
10007a03  push 0
10007a05  push esi
10007a06  call 0x10001370
10007a0b  add esp, 8
10007a0e  test eax, eax
10007a10  je 0x10007f7f
10007a16  mov eax, dword ptr [eax + 0x10]
10007a19  test eax, eax
10007a1b  je 0x10007f7f
10007a21  mov edx, dword ptr [0x1001bc58]
10007a27  mov ebx, eax
10007a29  mov si, word ptr [ebx + 6]
10007a2d  mov ecx, esi
10007a2f  mov dword ptr [esp + 0x10], esi
10007a33  and ecx, 0xffff
10007a39  mov ebp, dword ptr [edx + ecx*4]
10007a3c  test ebp, ebp
10007a3e  je 0x10007a03
10007a40  jmp 0x10007a46
10007a42  mov ebp, dword ptr [esp + 0x48]
10007a46  test si, si
10007a49  jne 0x10007a9e
10007a4b  mov edx, dword ptr [0x1003b9e8]
10007a51  xor eax, eax
10007a53  test edx, edx
10007a55  jle 0x10007a7c
10007a57  mov esi, dword ptr [0x1003b9d8]
10007a5d  mov ecx, esi
10007a5f  cmp word ptr [ecx], di
10007a62  je 0x10007a6e
10007a64  inc eax
10007a65  add ecx, 4
10007a68  cmp eax, edx
10007a6a  jl 0x10007a5f
10007a6c  jmp 0x10007a78
10007a6e  mov ax, word ptr [esi + eax*4 + 2]
10007a73  mov word ptr [esp + 0x10], ax
10007a78  mov esi, dword ptr [esp + 0x10]
10007a7c  test si, si
10007a7f  je 0x10007f7f
10007a85  mov edx, dword ptr [0x1001bc58]
10007a8b  mov ecx, esi
10007a8d  and ecx, 0xffff
10007a93  mov ebp, dword ptr [edx + ecx*4]
10007a96  test ebp, ebp
10007a98  je 0x10007f7f
10007a9e  mov eax, dword ptr [esp + 0x48]
10007aa2  mov edi, eax
10007aa4  and edi, 0xf
10007aa7  test ah, 0x18
10007aaa  mov dword ptr [esp + 0x18], edi
10007aae  je 0x10007ae6
10007ab0  mov eax, dword ptr [0x1001bc78]
10007ab5  lea ecx, [eax*4]
10007abc  push ecx
10007abd  call dword ptr [0x1001a088]
10007ac3  mov ecx, dword ptr [0x1001bc78]
10007ac9  mov esi, dword ptr [0x1001bc80]
10007acf  mov edi, eax
10007ad1  mov dword ptr [esp + 0x30], ecx
10007ad5  rep movsd dword ptr es:[edi], dword ptr [esi]
10007ad7  mov esi, dword ptr [esp + 0x14]
10007adb  mov edi, dword ptr [esp + 0x1c]
10007adf  add esp, 4
10007ae2  mov dword ptr [esp + 0x24], eax
10007ae6  xor eax, eax
10007ae8  cmp edi, 8
10007aeb  mov dword ptr [0x1001bc78], eax
10007af0  mov dword ptr [esp + 0x20], eax
10007af4  jne 0x10007afe
10007af6  mov dword ptr [esp + 0x20], 1
10007afe  cmp edi, 6
10007b01  jne 0x10007b0a
10007b03  mov dl, byte ptr [ebp + 6]
10007b06  mov byte ptr [esp + 0x44], dl
10007b0a  cmp edi, eax
10007b0c  jne 0x10007b23
10007b0e  mov eax, esi
10007b10  and eax, 0xffff
10007b15  push eax
10007b16  call 0x100080a0
10007b1b  add esp, 4
10007b1e  jmp 0x10007dde
10007b23  cmp edi, 7
10007b26  jne 0x10007b99
10007b28  mov ecx, dword ptr [ebx + 0x3a]
10007b2b  mov esi, ebx
10007b2d  and ecx, edi
10007b2f  cmp cl, 2
10007b32  je 0x10007b49
10007b34  mov eax, dword ptr [esi + 8]
10007b37  test eax, eax
10007b39  je 0x10007b49
10007b3b  mov edx, dword ptr [esi + eax + 0x3a]
10007b3f  add esi, eax
10007b41  and edx, 7
10007b44  cmp dl, 2
10007b47  jne 0x10007b34
10007b49  mov eax, dword ptr [esi + 0x3a]
10007b4c  and eax, 7
10007b4f  cmp al, 2
10007b51  jne 0x10007b62
10007b53  xor ecx, ecx
10007b55  mov cx, word ptr [esi + 6]
10007b59  push ecx
10007b5a  call 0x100080a0
10007b5f  add esp, 4
10007b62  cmp esi, ebx
10007b64  je 0x10007dda
10007b6a  mov eax, dword ptr [esi + 0xc]
10007b6d  test eax, eax
10007b6f  je 0x10007b94
10007b71  mov edx, dword ptr [esi + eax + 0x3a]
10007b75  add esi, eax
10007b77  and edx, 7
10007b7a  cmp dl, 2
10007b7d  je 0x10007b49
10007b7f  mov eax, dword ptr [esi + 8]
10007b82  test eax, eax
10007b84  je 0x10007b49
10007b86  add esi, eax
10007b88  mov eax, dword ptr [esi + 0x3a]
10007b8b  and eax, 7
10007b8e  cmp al, 2
10007b90  jne 0x10007b7f
10007b92  jmp 0x10007b49
10007b94  mov esi, dword ptr [esi + 0x10]
10007b97  jmp 0x10007b49
10007b99  xor ecx, ecx
10007b9b  cmp edi, 3
10007b9e  setne cl
10007ba1  xor edx, edx
10007ba3  cmp edi, 4
10007ba6  setne dl
10007ba9  push 0
10007bab  push esi
10007bac  mov dword ptr [esp + 0x44], ecx
10007bb0  mov dword ptr [esp + 0x40], edx
10007bb4  call 0x10001370
10007bb9  mov edx, dword ptr [eax + 0x1e]
10007bbc  add esp, 8
10007bbf  xor ecx, ecx
10007bc1  test edx, edx
10007bc3  sete cl
10007bc6  cmp edi, 1
10007bc9  mov dword ptr [esp + 0x30], ecx
10007bcd  jne 0x10007bd8
10007bcf  mov edx, dword ptr [ebp + 0x20]
10007bd2  mov dword ptr [esp + 0x1c], edx
10007bd6  jmp 0x10007be9
10007bd8  cmp edi, 2
10007bdb  jne 0x10007be9
10007bdd  mov eax, dword ptr [ebp + 0x2c]
10007be0  mov ecx, dword ptr [ebp + 0x20]
10007be3  add eax, ecx
10007be5  mov dword ptr [esp + 0x1c], eax
10007be9  mov edi, dword ptr [0x1001bc78]
10007bef  mov eax, esi
10007bf1  and eax, 0xffff
10007bf6  mov dword ptr [esp + 0x28], edi
10007bfa  push eax
10007bfb  call 0x100080a0
10007c00  mov eax, dword ptr [esp + 0x4c]
10007c04  add esp, 4
10007c07  and eax, 0x4000
10007c0c  mov dword ptr [esp + 0x34], eax
10007c10  jne 0x10007c1f
10007c12  mov ecx, dword ptr [esp + 0x20]
10007c16  push ecx
10007c17  call 0x10007f90
10007c1c  add esp, 4
10007c1f  mov edx, dword ptr [0x1001bc78]
10007c25  mov dword ptr [esp + 0x14], edx
10007c29  jmp 0x10007c2f
10007c2b  mov edi, dword ptr [esp + 0x28]
10007c2f  mov eax, dword ptr [esp + 0x38]
10007c33  test eax, eax
10007c35  je 0x10007cf4
10007c3b  cmp edi, dword ptr [esp + 0x14]
10007c3f  jge 0x10007cf4
10007c45  mov eax, dword ptr [0x1001bc80]
10007c4a  mov edx, dword ptr [0x1001bc58]
10007c50  mov ecx, dword ptr [eax + edi*4]
10007c53  mov ebx, dword ptr [edx + ecx*4]
10007c56  test ebx, ebx
10007c58  je 0x10007ce3
10007c5e  mov eax, dword ptr [ebx + 0x5c]
10007c61  mov esi, dword ptr [ebx + 0x74]
10007c64  xor ebp, ebp
10007c66  test eax, eax
10007c68  jle 0x10007ce3
10007c6a  mov ecx, dword ptr [0x1001bc58]
10007c70  xor eax, eax
10007c72  mov ax, word ptr [esi]
10007c75  add esi, 2
10007c78  mov ecx, dword ptr [ecx + eax*4]
10007c7b  test ecx, ecx
10007c7d  je 0x10007cdb
10007c7f  test dword ptr [ecx + 0x84], 0x8000000
10007c89  jne 0x10007cdb
10007c8b  cmp dword ptr [esp + 0x18], 1
10007c90  jne 0x10007c9b
10007c92  mov edx, dword ptr [ecx + 0x20]
10007c95  cmp edx, dword ptr [esp + 0x1c]
10007c99  jl 0x10007cdb
10007c9b  cmp dword ptr [esp + 0x18], 2
10007ca0  jne 0x10007cae
10007ca2  mov edx, dword ptr [ecx + 0x2c]
10007ca5  add edx, dword ptr [ecx + 0x20]
10007ca8  cmp edx, dword ptr [esp + 0x1c]
10007cac  jg 0x10007cdb
10007cae  mov edx, dword ptr [ecx + 0x2c]
10007cb1  test edx, edx
10007cb3  jne 0x10007cbd
10007cb5  mov ecx, dword ptr [esp + 0x30]
10007cb9  test ecx, ecx
10007cbb  je 0x10007cdb
10007cbd  push eax
10007cbe  call 0x100080a0
10007cc3  mov eax, dword ptr [esp + 0x38]
10007cc7  add esp, 4
10007cca  test eax, eax
10007ccc  jne 0x10007cdb
10007cce  mov eax, dword ptr [esp + 0x20]
10007cd2  push eax
10007cd3  call 0x10007f90
10007cd8  add esp, 4
10007cdb  mov eax, dword ptr [ebx + 0x5c]
10007cde  inc ebp
10007cdf  cmp ebp, eax
10007ce1  jl 0x10007c6a
10007ce3  mov eax, dword ptr [esp + 0x14]
10007ce7  inc edi
10007ce8  cmp edi, eax
10007cea  jl 0x10007c45
10007cf0  mov esi, dword ptr [esp + 0x10]
10007cf4  mov eax, dword ptr [esp + 0x3c]
10007cf8  test eax, eax
10007cfa  je 0x10007dbf
10007d00  mov edi, dword ptr [esp + 0x28]
10007d04  mov eax, dword ptr [esp + 0x14]
10007d08  cmp edi, eax
10007d0a  jge 0x10007dbf
10007d10  mov ecx, dword ptr [0x1001bc80]
10007d16  mov eax, dword ptr [0x1001bc58]
10007d1b  mov edx, dword ptr [ecx + edi*4]
10007d1e  mov ebx, dword ptr [eax + edx*4]
10007d21  test ebx, ebx
10007d23  je 0x10007dae
10007d29  mov eax, dword ptr [ebx + 0x60]
10007d2c  mov esi, dword ptr [ebx + 0x78]
10007d2f  xor ebp, ebp
10007d31  test eax, eax
10007d33  jle 0x10007dae
10007d35  mov ecx, dword ptr [0x1001bc58]
10007d3b  xor eax, eax
10007d3d  mov ax, word ptr [esi]
10007d40  add esi, 2
10007d43  mov ecx, dword ptr [ecx + eax*4]
10007d46  test ecx, ecx
10007d48  je 0x10007da6
10007d4a  test dword ptr [ecx + 0x84], 0x8000000
10007d54  jne 0x10007da6
10007d56  cmp dword ptr [esp + 0x18], 1
10007d5b  jne 0x10007d66
10007d5d  mov edx, dword ptr [esp + 0x1c]
10007d61  cmp dword ptr [ecx + 0x20], edx
10007d64  jl 0x10007da6
10007d66  cmp dword ptr [esp + 0x18], 2
10007d6b  jne 0x10007d79
10007d6d  mov edx, dword ptr [ecx + 0x2c]
10007d70  add edx, dword ptr [ecx + 0x20]
10007d73  cmp edx, dword ptr [esp + 0x1c]
10007d77  jg 0x10007da6
10007d79  mov edx, dword ptr [ecx + 0x2c]
10007d7c  test edx, edx
10007d7e  jne 0x10007d88
10007d80  mov ecx, dword ptr [esp + 0x30]
10007d84  test ecx, ecx
10007d86  je 0x10007da6
10007d88  push eax
10007d89  call 0x100080a0
10007d8e  mov eax, dword ptr [esp + 0x38]
10007d92  add esp, 4
10007d95  test eax, eax
10007d97  jne 0x10007da6
10007d99  mov eax, dword ptr [esp + 0x20]
10007d9d  push eax
10007d9e  call 0x10007f90
10007da3  add esp, 4
10007da6  mov eax, dword ptr [ebx + 0x60]
10007da9  inc ebp
10007daa  cmp ebp, eax
10007dac  jl 0x10007d35
10007dae  mov eax, dword ptr [esp + 0x14]
10007db2  inc edi
10007db3  cmp edi, eax
10007db5  jl 0x10007d10
10007dbb  mov esi, dword ptr [esp + 0x10]
10007dbf  mov ecx, dword ptr [esp + 0x14]
10007dc3  mov eax, dword ptr [0x1001bc78]
10007dc8  cmp ecx, eax
10007dca  mov dword ptr [esp + 0x28], ecx
10007dce  mov dword ptr [esp + 0x14], eax
10007dd2  jne 0x10007c2b
10007dd8  jmp 0x10007dde
10007dda  mov esi, dword ptr [esp + 0x10]
10007dde  mov eax, dword ptr [esp + 0x18]
10007de2  cmp eax, 6
10007de5  jne 0x10007e77
10007deb  mov eax, dword ptr [0x1001bc78]
10007df0  xor esi, esi
10007df2  test eax, eax
10007df4  jle 0x10007e8b
10007dfa  mov ebp, dword ptr [0x1001a080]
10007e00  mov edi, 0x3fffffff
10007e05  mov ebx, 0xf7ffffff
10007e0a  mov ecx, dword ptr [0x1001bc80]
10007e10  mov eax, dword ptr [0x1001bc58]
10007e15  mov edx, dword ptr [ecx + esi*4]
10007e18  mov cl, byte ptr [esp + 0x44]
10007e1c  mov eax, dword ptr [eax + edx*4]
10007e1f  cmp byte ptr [eax + 6], cl
10007e22  je 0x10007e65
10007e24  mov edx, dword ptr [eax + 0x84]
10007e2a  and edx, ebx
10007e2c  mov dword ptr [eax + 0x84], edx
10007e32  mov edx, dword ptr [0x1001bc78]
10007e38  mov eax, dword ptr [0x1001bc80]
10007e3d  add edx, edi
10007e3f  shl edx, 2
10007e42  push edx
10007e43  lea ecx, [eax + esi*4 + 4]
10007e47  lea edx, [eax + esi*4]
10007e4a  push ecx
10007e4b  push edx
10007e4c  call ebp
10007e4e  mov edx, dword ptr [0x1001bc78]
10007e54  add esp, 0xc
10007e57  dec edx
10007e58  dec esi
10007e59  mov dword ptr [0x1001bc78], edx
10007e5f  sub edi, 0x3fffffff
10007e65  mov eax, dword ptr [0x1001bc78]
10007e6a  inc esi
10007e6b  add edi, 0x3fffffff
10007e71  cmp esi, eax
10007e73  jl 0x10007e0a
10007e75  jmp 0x10007e8b
10007e77  cmp eax, 8
10007e7a  jne 0x10007e8b
10007e7c  and esi, 0xffff
10007e82  push esi
10007e83  call 0x10008160
10007e88  add esp, 4
10007e8b  mov esi, dword ptr [esp + 0x48]
10007e8f  test esi, 0x4000
10007e95  jne 0x10007ea4
10007e97  mov eax, dword ptr [esp + 0x20]
10007e9b  push eax
10007e9c  call 0x10007f90
10007ea1  add esp, 4
10007ea4  test esi, 0x800
10007eaa  je 0x10007edb
10007eac  mov eax, dword ptr [esp + 0x2c]
10007eb0  test eax, eax
10007eb2  jle 0x10007ecb
10007eb4  mov esi, dword ptr [esp + 0x24]
10007eb8  mov ebx, eax
10007eba  mov ecx, dword ptr [esi]
10007ebc  push ecx
10007ebd  call 0x100080a0
10007ec2  add esp, 4
10007ec5  add esi, 4
10007ec8  dec ebx
10007ec9  jne 0x10007eba
10007ecb  mov edx, dword ptr [esp + 0x24]
10007ecf  push edx
10007ed0  call dword ptr [0x1001a094]
10007ed6  jmp 0x10007f65
10007edb  test esi, 0x1000
10007ee1  je 0x10007f68
10007ee7  mov ebp, dword ptr [0x1001bc78]
10007eed  lea esi, [ebp*4]
10007ef4  push esi
10007ef5  call dword ptr [0x1001a088]
10007efb  mov ecx, esi
10007efd  mov esi, dword ptr [0x1001bc80]
10007f03  mov ebx, eax
10007f05  mov eax, ecx
10007f07  mov edi, ebx
10007f09  add esp, 4
10007f0c  shr ecx, 2
10007f0f  rep movsd dword ptr es:[edi], dword ptr [esi]
10007f11  mov ecx, eax
10007f13  push 0x8000000
10007f18  and ecx, 3
10007f1b  rep movsb byte ptr es:[edi], byte ptr [esi]
10007f1d  call 0x1000bce0
10007f22  mov ecx, dword ptr [esp + 0x30]
10007f26  mov esi, dword ptr [esp + 0x28]
10007f2a  mov edi, dword ptr [0x1001bc80]
10007f30  add esp, 4
10007f33  mov dword ptr [0x1001bc78], ecx
10007f39  test ebp, ebp
10007f3b  rep movsd dword ptr es:[edi], dword ptr [esi]
10007f3d  jle 0x10007f52
10007f3f  mov esi, ebx
10007f41  mov ecx, dword ptr [esi]
10007f43  push ecx
10007f44  call 0x10008160
10007f49  add esp, 4
10007f4c  add esi, 4
10007f4f  dec ebp
10007f50  jne 0x10007f41
10007f52  mov edx, dword ptr [esp + 0x24]
10007f56  mov esi, dword ptr [0x1001a094]
10007f5c  push edx
10007f5d  call esi
10007f5f  add esp, 4
10007f62  push ebx
10007f63  call esi
10007f65  add esp, 4
10007f68  push 0x8000000
10007f6d  call 0x1000bce0
10007f72  add esp, 4
10007f75  xor eax, eax
10007f77  pop edi
10007f78  pop esi
10007f79  pop ebp
10007f7a  pop ebx
10007f7b  add esp, 0x30
10007f7e  ret 
10007f7f  pop edi
10007f80  pop esi
10007f81  pop ebp
10007f82  or eax, 0xffffffff
10007f85  pop ebx
10007f86  add esp, 0x30
10007f89  ret 
