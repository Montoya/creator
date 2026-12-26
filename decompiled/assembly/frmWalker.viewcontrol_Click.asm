005a3b70  push ebp 
005a3b71  mov ebp, esp 
005a3b73  sub esp, 0xc 
005a3b76  push 0x402376 
005a3b7b  mov eax, dword ptr fs:[0] 
005a3b81  push eax 
005a3b82  mov dword ptr fs:[0], esp 
005a3b89  sub esp, 0xb8 
005a3b8f  push ebx 
005a3b90  push esi 
005a3b91  mov esi, dword ptr [ebp + 8] 
005a3b94  push edi 
005a3b95  mov eax, esi 
005a3b97  and esi, 0xfffffffe 
005a3b9a  mov ecx, dword ptr [esi] 
005a3b9c  mov edi, 1 
005a3ba1  mov dword ptr [ebp - 0xc], esp 
005a3ba4  and eax, edi 
005a3ba6  mov dword ptr [ebp - 8], 0x401ca8 
005a3bad  push esi 
005a3bae  mov dword ptr [ebp - 4], eax 
005a3bb1  mov dword ptr [ebp + 8], esi 
005a3bb4  call dword ptr [ecx + 4] 
005a3bb7  mov edx, dword ptr [ebp + 0xc] 
005a3bba  movsx eax, word ptr [edx] 
005a3bbd  xor ebx, ebx 
005a3bbf  sub eax, ebx 
005a3bc1  mov dword ptr [ebp - 0x18], ebx 
005a3bc4  mov dword ptr [ebp - 0x1c], ebx 
005a3bc7  mov dword ptr [ebp - 0x20], ebx 
005a3bca  mov dword ptr [ebp - 0x24], ebx 
005a3bcd  mov dword ptr [ebp - 0x28], ebx 
005a3bd0  mov dword ptr [ebp - 0x2c], ebx 
005a3bd3  mov dword ptr [ebp - 0x30], ebx 
005a3bd6  mov dword ptr [ebp - 0x40], ebx 
005a3bd9  mov dword ptr [ebp - 0x50], ebx 
005a3bdc  mov dword ptr [ebp - 0x60], ebx 
005a3bdf  mov dword ptr [ebp - 0x70], ebx 
005a3be2  mov dword ptr [ebp - 0x80], ebx 
005a3be5  mov dword ptr [ebp - 0x90], ebx 
005a3beb  je 0x5a428d 
005a3bf1  dec eax 
005a3bf2  jne 0x5a46de 
005a3bf8  push 0x5e017c 
005a3bfd  lea eax, [ebp - 0x70] 
005a3c00  push eax 
005a3c01  mov dword ptr [ebp - 0x68], edi 
005a3c04  mov dword ptr [ebp - 0x70], 0x8002 
005a3c0b  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a3c11  test ax, ax 
005a3c14  je 0x5a3cbe 
005a3c1a  mov ecx, dword ptr [esi + 0x34] 
005a3c1d  push ecx 
005a3c1e  push 0x411414 
005a3c23  call dword ptr [0x5ea3bc] __vbaStrCmp
005a3c29  test eax, eax 
005a3c2b  jne 0x5a3c51 
005a3c2d  mov edi, dword ptr [0x5ea474] 
005a3c33  mov edx, 0x41149c 
005a3c38  lea ecx, [ebp - 0x18] 
005a3c3b  call edi 
005a3c3d  lea edx, [ebp - 0x18] 
005a3c40  push edx 
005a3c41  call 0x5b0550 
005a3c46  lea ecx, [ebp - 0x18] 
005a3c49  call dword ptr [0x5ea510] __vbaFreeStr
005a3c4f  jmp 0x5a3c57 
005a3c51  mov edi, dword ptr [0x5ea474] 
005a3c57  mov eax, dword ptr [esi + 0x34] 
005a3c5a  push eax 
005a3c5b  push 0x411438 
005a3c60  call dword ptr [0x5ea3bc] __vbaStrCmp
005a3c66  test eax, eax 
005a3c68  jne 0x5a3c86 
005a3c6a  mov edx, 0x4114ac 
005a3c6f  lea ecx, [ebp - 0x18] 
005a3c72  call edi 
005a3c74  lea ecx, [ebp - 0x18] 
005a3c77  push ecx 
005a3c78  call 0x5b0550 
005a3c7d  lea ecx, [ebp - 0x18] 
005a3c80  call dword ptr [0x5ea510] __vbaFreeStr
005a3c86  mov edx, dword ptr [esi + 0x34] 
005a3c89  push edx 
005a3c8a  push 0x41145c 
005a3c8f  call dword ptr [0x5ea3bc] __vbaStrCmp
005a3c95  test eax, eax 
005a3c97  jne 0x5a46de 
005a3c9d  mov edx, 0x4114bc 
005a3ca2  lea ecx, [ebp - 0x18] 
005a3ca5  call edi 
005a3ca7  lea eax, [ebp - 0x18] 
005a3caa  push eax 
005a3cab  call 0x5b0550 
005a3cb0  lea ecx, [ebp - 0x18] 
005a3cb3  call dword ptr [0x5ea510] __vbaFreeStr
005a3cb9  jmp 0x5a46de 
005a3cbe  cmp dword ptr [0x5e0574], ebx 
005a3cc4  jne 0x5a3cd6 
005a3cc6  push 0x5e0574 
005a3ccb  push 0x402f1c 
005a3cd0  call dword ptr [0x5ea460] __vbaNew2
005a3cd6  mov edi, dword ptr [0x5e0574] 
005a3cdc  mov edx, 0x5e0438 
005a3ce1  lea ecx, [ebp - 0x40] 
005a3ce4  call dword ptr [0x5ea4d0] __vbaVarCopy
005a3cea  mov ecx, dword ptr [edi] 
005a3cec  lea edx, [ebp - 0x40] 
005a3cef  push edx 
005a3cf0  push edi 
005a3cf1  call dword ptr [ecx + 0x6fc] 
005a3cf7  cmp eax, ebx 
005a3cf9  jge 0x5a3d0d 
005a3cfb  push 0x6fc 
005a3d00  push 0x40cbb8 
005a3d05  push edi 
005a3d06  push eax 
005a3d07  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3d0d  lea ecx, [ebp - 0x40] 
005a3d10  call dword ptr [0x5ea2d8] __vbaFreeVar
005a3d16  mov eax, dword ptr [esi] 
005a3d18  push esi 
005a3d19  call dword ptr [eax + 0x338] 
005a3d1f  mov ebx, dword ptr [0x5ea358] 
005a3d25  push eax 
005a3d26  lea ecx, [ebp - 0x2c] 
005a3d29  push ecx 
005a3d2a  call ebx 
005a3d2c  mov edi, eax 
005a3d2e  mov edx, dword ptr [edi] 
005a3d30  lea eax, [ebp - 0x30] 
005a3d33  push eax 
005a3d34  push 0 
005a3d36  push edi 
005a3d37  call dword ptr [edx + 0x40] 
005a3d3a  test eax, eax 
005a3d3c  jge 0x5a3d4d 
005a3d3e  push 0x40 
005a3d40  push 0x40dadc 
005a3d45  push edi 
005a3d46  push eax 
005a3d47  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3d4d  mov ecx, dword ptr [ebp - 0x30] 
005a3d50  mov edx, dword ptr [esi] 
005a3d52  push 0x40c928 
005a3d57  push 0 
005a3d59  push 4 
005a3d5b  push esi 
005a3d5c  mov dword ptr [ebp - 0xac], ecx 
005a3d62  call dword ptr [edx + 0x350] 
005a3d68  push eax 
005a3d69  lea eax, [ebp - 0x1c] 
005a3d6c  push eax 
005a3d6d  call ebx 
005a3d6f  push eax 
005a3d70  lea ecx, [ebp - 0x40] 
005a3d73  push ecx 
005a3d74  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a3d7a  add esp, 0x10 
005a3d7d  push eax 
005a3d7e  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a3d84  push eax 
005a3d85  lea edx, [ebp - 0x20] 
005a3d88  push edx 
005a3d89  call ebx 
005a3d8b  lea ecx, [ebp - 0x24] 
005a3d8e  push ecx 
005a3d8f  lea edx, [ebp - 0x50] 
005a3d92  mov edi, eax 
005a3d94  push edx 
005a3d95  mov dword ptr [ebp - 0x48], 7 
005a3d9c  mov dword ptr [ebp - 0x50], 2 
005a3da3  mov eax, dword ptr [edi] 
005a3da5  push edi 
005a3da6  call dword ptr [eax + 0x24] 
005a3da9  test eax, eax 
005a3dab  jge 0x5a3dbc 
005a3dad  push 0x24 
005a3daf  push 0x40c928 
005a3db4  push edi 
005a3db5  push eax 
005a3db6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3dbc  mov eax, dword ptr [ebp - 0x24] 
005a3dbf  mov ecx, dword ptr [eax] 
005a3dc1  lea edx, [ebp - 0x28] 
005a3dc4  push edx 
005a3dc5  push eax 
005a3dc6  mov edi, eax 
005a3dc8  call dword ptr [ecx + 0x34] 
005a3dcb  test eax, eax 
005a3dcd  jge 0x5a3dde 
005a3dcf  push 0x34 
005a3dd1  push 0x40c970 
005a3dd6  push edi 
005a3dd7  push eax 
005a3dd8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3dde  mov eax, dword ptr [ebp - 0x28] 
005a3de1  mov edi, dword ptr [ebp - 0xac] 
005a3de7  mov dword ptr [ebp - 0x58], eax 
005a3dea  sub esp, 0x10 
005a3ded  mov eax, 9 
005a3df2  mov dword ptr [ebp - 0x60], eax 
005a3df5  mov edx, esp 
005a3df7  mov dword ptr [edx], eax 
005a3df9  mov eax, dword ptr [ebp - 0x5c] 
005a3dfc  mov dword ptr [edx + 4], eax 
005a3dff  mov eax, dword ptr [ebp - 0x58] 
005a3e02  mov dword ptr [edx + 8], eax 
005a3e05  mov eax, dword ptr [ebp - 0x54] 
005a3e08  mov dword ptr [ebp - 0x28], 0 
005a3e0f  mov ecx, dword ptr [edi] 
005a3e11  push edi 
005a3e12  mov dword ptr [edx + 0xc], eax 
005a3e15  call dword ptr [ecx + 0x44] 
005a3e18  test eax, eax 
005a3e1a  jge 0x5a3e2b 
005a3e1c  push 0x44 
005a3e1e  push 0x40c980 
005a3e23  push edi 
005a3e24  push eax 
005a3e25  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3e2b  lea ecx, [ebp - 0x30] 
005a3e2e  push ecx 
005a3e2f  lea edx, [ebp - 0x2c] 
005a3e32  push edx 
005a3e33  lea eax, [ebp - 0x24] 
005a3e36  push eax 
005a3e37  lea ecx, [ebp - 0x20] 
005a3e3a  push ecx 
005a3e3b  lea edx, [ebp - 0x1c] 
005a3e3e  push edx 
005a3e3f  push 5 
005a3e41  call dword ptr [0x5ea300] __vbaFreeObjList
005a3e47  add esp, 0x18 
005a3e4a  lea eax, [ebp - 0x60] 
005a3e4d  push eax 
005a3e4e  lea ecx, [ebp - 0x50] 
005a3e51  push ecx 
005a3e52  lea edx, [ebp - 0x40] 
005a3e55  push edx 
005a3e56  push 3 
005a3e58  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a3e5e  mov eax, dword ptr [esi] 
005a3e60  add esp, 0x10 
005a3e63  push esi 
005a3e64  call dword ptr [eax + 0x338] 
005a3e6a  push eax 
005a3e6b  lea ecx, [ebp - 0x2c] 
005a3e6e  push ecx 
005a3e6f  call ebx 
005a3e71  mov edi, eax 
005a3e73  mov edx, dword ptr [edi] 
005a3e75  lea eax, [ebp - 0x30] 
005a3e78  push eax 
005a3e79  push 1 
005a3e7b  push edi 
005a3e7c  call dword ptr [edx + 0x40] 
005a3e7f  test eax, eax 
005a3e81  jge 0x5a3e92 
005a3e83  push 0x40 
005a3e85  push 0x40dadc 
005a3e8a  push edi 
005a3e8b  push eax 
005a3e8c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3e92  mov ecx, dword ptr [esi] 
005a3e94  mov edi, dword ptr [ebp - 0x30] 
005a3e97  push 0x40c928 
005a3e9c  push 0 
005a3e9e  push 4 
005a3ea0  push esi 
005a3ea1  call dword ptr [ecx + 0x350] 
005a3ea7  push eax 
005a3ea8  lea edx, [ebp - 0x1c] 
005a3eab  push edx 
005a3eac  call ebx 
005a3eae  push eax 
005a3eaf  lea eax, [ebp - 0x40] 
005a3eb2  push eax 
005a3eb3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a3eb9  add esp, 0x10 
005a3ebc  push eax 
005a3ebd  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a3ec3  push eax 
005a3ec4  lea ecx, [ebp - 0x20] 
005a3ec7  push ecx 
005a3ec8  call ebx 
005a3eca  mov esi, eax 
005a3ecc  lea eax, [ebp - 0x24] 
005a3ecf  push eax 
005a3ed0  lea ecx, [ebp - 0x50] 
005a3ed3  push ecx 
005a3ed4  mov dword ptr [ebp - 0x48], 8 
005a3edb  mov dword ptr [ebp - 0x50], 2 
005a3ee2  mov edx, dword ptr [esi] 
005a3ee4  push esi 
005a3ee5  call dword ptr [edx + 0x24] 
005a3ee8  test eax, eax 
005a3eea  jge 0x5a3efb 
005a3eec  push 0x24 
005a3eee  push 0x40c928 
005a3ef3  push esi 
005a3ef4  push eax 
005a3ef5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3efb  mov eax, dword ptr [ebp - 0x24] 
005a3efe  mov edx, dword ptr [eax] 
005a3f00  lea ecx, [ebp - 0x28] 
005a3f03  push ecx 
005a3f04  push eax 
005a3f05  mov esi, eax 
005a3f07  call dword ptr [edx + 0x34] 
005a3f0a  test eax, eax 
005a3f0c  jge 0x5a3f1d 
005a3f0e  push 0x34 
005a3f10  push 0x40c970 
005a3f15  push esi 
005a3f16  push eax 
005a3f17  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3f1d  mov eax, dword ptr [ebp - 0x28] 
005a3f20  sub esp, 0x10 
005a3f23  mov ecx, 9 
005a3f28  mov esi, esp 
005a3f2a  mov dword ptr [esi], ecx 
005a3f2c  mov dword ptr [ebp - 0x60], ecx 
005a3f2f  mov ecx, dword ptr [ebp - 0x5c] 
005a3f32  mov dword ptr [esi + 4], ecx 
005a3f35  mov dword ptr [ebp - 0x58], eax 
005a3f38  mov dword ptr [esi + 8], eax 
005a3f3b  mov eax, dword ptr [ebp - 0x54] 
005a3f3e  mov dword ptr [ebp - 0x28], 0 
005a3f45  mov edx, dword ptr [edi] 
005a3f47  push edi 
005a3f48  mov dword ptr [esi + 0xc], eax 
005a3f4b  call dword ptr [edx + 0x44] 
005a3f4e  test eax, eax 
005a3f50  jge 0x5a3f61 
005a3f52  push 0x44 
005a3f54  push 0x40c980 
005a3f59  push edi 
005a3f5a  push eax 
005a3f5b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a3f61  lea ecx, [ebp - 0x30] 
005a3f64  push ecx 
005a3f65  lea edx, [ebp - 0x2c] 
005a3f68  push edx 
005a3f69  lea eax, [ebp - 0x24] 
005a3f6c  push eax 
005a3f6d  lea ecx, [ebp - 0x20] 
005a3f70  push ecx 
005a3f71  lea edx, [ebp - 0x1c] 
005a3f74  push edx 
005a3f75  push 5 
005a3f77  call dword ptr [0x5ea300] __vbaFreeObjList
005a3f7d  add esp, 0x18 
005a3f80  lea eax, [ebp - 0x60] 
005a3f83  push eax 
005a3f84  lea ecx, [ebp - 0x50] 
005a3f87  push ecx 
005a3f88  lea edx, [ebp - 0x40] 
005a3f8b  push edx 
005a3f8c  push 3 
005a3f8e  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a3f94  mov eax, dword ptr [0x5e0588] 
005a3f99  add esp, 0x10 
005a3f9c  mov edi, 2 
005a3fa1  xor esi, esi 
005a3fa3  test eax, eax 
005a3fa5  mov dword ptr [ebp - 0x68], 0xf 
005a3fac  mov dword ptr [ebp - 0x70], edi 
005a3faf  jne 0x5a3fc6 
005a3fb1  push 0x5e0588 
005a3fb6  push 0x4090f8 
005a3fbb  call dword ptr [0x5ea460] __vbaNew2
005a3fc1  mov eax, dword ptr [0x5e0588] 
005a3fc6  mov edx, dword ptr [ebp - 0x70] 
005a3fc9  sub esp, 0x10 
005a3fcc  mov ecx, esp 
005a3fce  mov dword ptr [ecx], edx 
005a3fd0  mov edx, dword ptr [ebp - 0x6c] 
005a3fd3  mov dword ptr [ecx + 4], edx 
005a3fd6  mov edx, dword ptr [ebp - 0x68] 
005a3fd9  mov dword ptr [ecx + 8], edx 
005a3fdc  mov edx, dword ptr [ebp - 0x64] 
005a3fdf  mov dword ptr [ecx + 0xc], edx 
005a3fe2  mov edx, dword ptr [ebp - 0x7c] 
005a3fe5  sub esp, 0x10 
005a3fe8  mov ecx, esp 
005a3fea  mov dword ptr [ecx], edi 
005a3fec  mov dword ptr [ecx + 4], edx 
005a3fef  mov edx, dword ptr [ebp - 0x74] 
005a3ff2  push 2 
005a3ff4  mov dword ptr [ecx + 8], esi 
005a3ff7  push 5 
005a3ff9  mov dword ptr [ecx + 0xc], edx 
005a3ffc  mov ecx, dword ptr [eax] 
005a3ffe  push eax 
005a3fff  call dword ptr [ecx + 0x34c] 
005a4005  push eax 
005a4006  lea edx, [ebp - 0x1c] 
005a4009  push edx 
005a400a  call ebx 
005a400c  mov esi, dword ptr [0x5ea2e4] 
005a4012  push eax 
005a4013  call esi 
005a4015  mov edi, dword ptr [0x5ea514] 
005a401b  add esp, 0x2c 
005a401e  lea ecx, [ebp - 0x1c] 
005a4021  call edi 
005a4023  mov eax, dword ptr [0x5e0588] 
005a4028  test eax, eax 
005a402a  jne 0x5a4041 
005a402c  push 0x5e0588 
005a4031  push 0x4090f8 
005a4036  call dword ptr [0x5ea460] __vbaNew2
005a403c  mov eax, dword ptr [0x5e0588] 
005a4041  mov ecx, dword ptr [eax] 
005a4043  push 0 
005a4045  push 0x80011000 
005a404a  push eax 
005a404b  call dword ptr [ecx + 0x34c] 
005a4051  push eax 
005a4052  lea edx, [ebp - 0x1c] 
005a4055  push edx 
005a4056  call ebx 
005a4058  push eax 
005a4059  call esi 
005a405b  add esp, 0xc 
005a405e  lea ecx, [ebp - 0x1c] 
005a4061  call edi 
005a4063  mov eax, dword ptr [0x5e0588] 
005a4068  test eax, eax 
005a406a  mov edi, 8 
005a406f  mov dword ptr [ebp - 0x68], 0x410d14 
005a4076  mov dword ptr [ebp - 0x70], edi 
005a4079  mov esi, 0x41147c 
005a407e  jne 0x5a4095 
005a4080  push 0x5e0588 
005a4085  push 0x4090f8 
005a408a  call dword ptr [0x5ea460] __vbaNew2
005a4090  mov eax, dword ptr [0x5e0588] 
005a4095  mov edx, dword ptr [ebp - 0x70] 
005a4098  sub esp, 0x10 
005a409b  mov ecx, esp 
005a409d  mov dword ptr [ecx], edx 
005a409f  mov edx, dword ptr [ebp - 0x6c] 
005a40a2  mov dword ptr [ecx + 4], edx 
005a40a5  mov edx, dword ptr [ebp - 0x68] 
005a40a8  mov dword ptr [ecx + 8], edx 
005a40ab  mov edx, dword ptr [ebp - 0x64] 
005a40ae  mov dword ptr [ecx + 0xc], edx 
005a40b1  mov edx, dword ptr [ebp - 0x74] 
005a40b4  sub esp, 0x10 
005a40b7  mov ecx, esp 
005a40b9  mov dword ptr [ecx], edi 
005a40bb  mov edi, dword ptr [ebp - 0x7c] 
005a40be  mov dword ptr [ecx + 4], edi 
005a40c1  push 2 
005a40c3  mov dword ptr [ecx + 8], esi 
005a40c6  push 0x22 
005a40c8  mov dword ptr [ecx + 0xc], edx 
005a40cb  mov ecx, dword ptr [eax] 
005a40cd  push eax 
005a40ce  call dword ptr [ecx + 0x34c] 
005a40d4  push eax 
005a40d5  lea edx, [ebp - 0x1c] 
005a40d8  push edx 
005a40d9  call ebx 
005a40db  push eax 
005a40dc  lea eax, [ebp - 0x40] 
005a40df  push eax 
005a40e0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a40e6  add esp, 0x30 
005a40e9  push eax 
005a40ea  call dword ptr [0x5ea37c] __vbaBoolVar
005a40f0  xor ecx, ecx 
005a40f2  cmp ax, 0xffff 
005a40f6  setne cl 
005a40f9  neg ecx 
005a40fb  mov esi, ecx 
005a40fd  lea ecx, [ebp - 0x1c] 
005a4100  call dword ptr [0x5ea514] __vbaFreeObj
005a4106  lea ecx, [ebp - 0x40] 
005a4109  call dword ptr [0x5ea2d8] __vbaFreeVar
005a410f  test si, si 
005a4112  je 0x5a41d6 
005a4118  mov eax, dword ptr [0x5e0588] 
005a411d  mov edi, 8 
005a4122  or ebx, 0xffffffff 
005a4125  test eax, eax 
005a4127  mov dword ptr [ebp - 0x68], 0x410d14 
005a412e  mov dword ptr [ebp - 0x70], edi 
005a4131  mov esi, 0x41147c 
005a4136  jne 0x5a414d 
005a4138  push 0x5e0588 
005a413d  push 0x4090f8 
005a4142  call dword ptr [0x5ea460] __vbaNew2
005a4148  mov eax, dword ptr [0x5e0588] 
005a414d  mov ecx, dword ptr [ebp - 0x70] 
005a4150  sub esp, 0x10 
005a4153  mov edx, esp 
005a4155  mov dword ptr [edx], ecx 
005a4157  mov ecx, dword ptr [ebp - 0x6c] 
005a415a  mov dword ptr [edx + 4], ecx 
005a415d  mov ecx, dword ptr [ebp - 0x68] 
005a4160  mov dword ptr [edx + 8], ecx 
005a4163  mov ecx, dword ptr [ebp - 0x64] 
005a4166  mov dword ptr [edx + 0xc], ecx 
005a4169  mov ecx, dword ptr [ebp - 0x7c] 
005a416c  sub esp, 0x10 
005a416f  mov edx, esp 
005a4171  mov dword ptr [edx], edi 
005a4173  mov dword ptr [edx + 4], ecx 
005a4176  mov ecx, dword ptr [ebp - 0x74] 
005a4179  mov dword ptr [edx + 8], esi 
005a417c  mov dword ptr [edx + 0xc], ecx 
005a417f  sub esp, 0x10 
005a4182  mov edx, esp 
005a4184  mov ecx, 0xb 
005a4189  mov dword ptr [edx], ecx 
005a418b  mov ecx, dword ptr [ebp - 0x8c] 
005a4191  mov dword ptr [edx + 4], ecx 
005a4194  mov ecx, dword ptr [ebp - 0x84] 
005a419a  push 3 
005a419c  mov dword ptr [edx + 8], ebx 
005a419f  push 0x23 
005a41a1  mov dword ptr [edx + 0xc], ecx 
005a41a4  mov edx, dword ptr [eax] 
005a41a6  push eax 
005a41a7  call dword ptr [edx + 0x34c] 
005a41ad  push eax 
005a41ae  lea eax, [ebp - 0x1c] 
005a41b1  push eax 
005a41b2  call dword ptr [0x5ea358] __vbaObjSet
005a41b8  push eax 
005a41b9  call dword ptr [0x5ea2e4] __vbaLateIdCall
005a41bf  add esp, 0x3c 
005a41c2  lea ecx, [ebp - 0x1c] 
005a41c5  call dword ptr [0x5ea514] __vbaFreeObj
005a41cb  mov ebx, dword ptr [0x5ea358] 
005a41d1  jmp 0x5a4063 
005a41d6  mov eax, 8 
005a41db  mov dword ptr [ebp - 0x70], eax 
005a41de  mov dword ptr [ebp - 0x80], eax 
005a41e1  mov eax, dword ptr [0x5e0588] 
005a41e6  test eax, eax 
005a41e8  mov dword ptr [ebp - 0x68], 0x4114cc 
005a41ef  mov esi, 0x4114f4 
005a41f4  jne 0x5a420b 
005a41f6  push 0x5e0588 
005a41fb  push 0x4090f8 
005a4200  call dword ptr [0x5ea460] __vbaNew2
005a4206  mov eax, dword ptr [0x5e0588] 
005a420b  mov edx, dword ptr [ebp - 0x70] 
005a420e  sub esp, 0x10 
005a4211  mov ecx, esp 
005a4213  mov dword ptr [ecx], edx 
005a4215  mov edx, dword ptr [ebp - 0x6c] 
005a4218  mov dword ptr [ecx + 4], edx 
005a421b  mov edx, dword ptr [ebp - 0x68] 
005a421e  mov dword ptr [ecx + 8], edx 
005a4221  mov edx, dword ptr [ebp - 0x64] 
005a4224  mov dword ptr [ecx + 0xc], edx 
005a4227  mov edx, dword ptr [ebp - 0x80] 
005a422a  sub esp, 0x10 
005a422d  mov ecx, esp 
005a422f  mov dword ptr [ecx], edx 
005a4231  mov edx, dword ptr [ebp - 0x74] 
005a4234  mov dword ptr [ecx + 4], edi 
005a4237  mov dword ptr [ecx + 8], esi 
005a423a  mov dword ptr [ecx + 0xc], edx 
005a423d  sub esp, 0x10 
005a4240  mov edx, esp 
005a4242  mov ecx, 0xb 
005a4247  mov dword ptr [edx], ecx 
005a4249  mov ecx, dword ptr [ebp - 0x8c] 
005a424f  mov dword ptr [edx + 4], ecx 
005a4252  or ecx, 0xffffffff 
005a4255  mov dword ptr [edx + 8], ecx 
005a4258  mov ecx, dword ptr [ebp - 0x84] 
005a425e  push 3 
005a4260  push 0x23 
005a4262  mov dword ptr [edx + 0xc], ecx 
005a4265  mov edx, dword ptr [eax] 
005a4267  push eax 
005a4268  call dword ptr [edx + 0x34c] 
005a426e  push eax 
005a426f  lea eax, [ebp - 0x1c] 
005a4272  push eax 
005a4273  call ebx 
005a4275  push eax 
005a4276  call dword ptr [0x5ea2e4] __vbaLateIdCall
005a427c  add esp, 0x3c 
005a427f  lea ecx, [ebp - 0x1c] 
005a4282  call dword ptr [0x5ea514] __vbaFreeObj
005a4288  jmp 0x5a46dc 
005a428d  push 0x5e017c 
005a4292  lea ecx, [ebp - 0x70] 
005a4295  push ecx 
005a4296  mov dword ptr [ebp - 0x68], edi 
005a4299  mov dword ptr [ebp - 0x70], 0x8002 
005a42a0  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a42a6  test ax, ax 
005a42a9  je 0x5a4353 
005a42af  mov edx, dword ptr [esi + 0x34] 
005a42b2  push edx 
005a42b3  push 0x411414 
005a42b8  call dword ptr [0x5ea3bc] __vbaStrCmp
005a42be  test eax, eax 
005a42c0  jne 0x5a42e8 
005a42c2  mov edi, dword ptr [0x5ea474] 
005a42c8  mov edx, 0x411428 
005a42cd  lea ecx, [ebp - 0x18] 
005a42d0  call edi 
005a42d2  lea eax, [ebp - 0x18] 
005a42d5  push eax 
005a42d6  call 0x5b0550 
005a42db  mov ebx, dword ptr [0x5ea510] 
005a42e1  lea ecx, [ebp - 0x18] 
005a42e4  call ebx 
005a42e6  jmp 0x5a42f4 
005a42e8  mov edi, dword ptr [0x5ea474] 
005a42ee  mov ebx, dword ptr [0x5ea510] 
005a42f4  mov ecx, dword ptr [esi + 0x34] 
005a42f7  push ecx 
005a42f8  push 0x411438 
005a42fd  call dword ptr [0x5ea3bc] __vbaStrCmp
005a4303  test eax, eax 
005a4305  jne 0x5a431f 
005a4307  mov edx, 0x41144c 
005a430c  lea ecx, [ebp - 0x18] 
005a430f  call edi 
005a4311  lea edx, [ebp - 0x18] 
005a4314  push edx 
005a4315  call 0x5b0550 
005a431a  lea ecx, [ebp - 0x18] 
005a431d  call ebx 
005a431f  mov eax, dword ptr [esi + 0x34] 
005a4322  push eax 
005a4323  push 0x41145c 
005a4328  call dword ptr [0x5ea3bc] __vbaStrCmp
005a432e  test eax, eax 
005a4330  jne 0x5a46dc 
005a4336  mov edx, 0x41146c 
005a433b  lea ecx, [ebp - 0x18] 
005a433e  call edi 
005a4340  lea ecx, [ebp - 0x18] 
005a4343  push ecx 
005a4344  call 0x5b0550 
005a4349  lea ecx, [ebp - 0x18] 
005a434c  call ebx 
005a434e  jmp 0x5a46dc 
005a4353  cmp dword ptr [0x5e0574], ebx 
005a4359  jne 0x5a436b 
005a435b  push 0x5e0574 
005a4360  push 0x402f1c 
005a4365  call dword ptr [0x5ea460] __vbaNew2
005a436b  mov edi, dword ptr [0x5e0574] 
005a4371  mov edx, 0x5e0438 
005a4376  lea ecx, [ebp - 0x40] 
005a4379  call dword ptr [0x5ea4d0] __vbaVarCopy
005a437f  mov edx, dword ptr [edi] 
005a4381  lea eax, [ebp - 0x40] 
005a4384  push eax 
005a4385  push edi 
005a4386  call dword ptr [edx + 0x6fc] 
005a438c  cmp eax, ebx 
005a438e  jge 0x5a43a2 
005a4390  push 0x6fc 
005a4395  push 0x40cbb8 
005a439a  push edi 
005a439b  push eax 
005a439c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a43a2  lea ecx, [ebp - 0x40] 
005a43a5  call dword ptr [0x5ea2d8] __vbaFreeVar
005a43ab  mov eax, dword ptr [0x5e0588] 
005a43b0  test eax, eax 
005a43b2  mov ebx, 8 
005a43b7  mov dword ptr [ebp - 0x68], 0x410d14 
005a43be  mov dword ptr [ebp - 0x70], ebx 
005a43c1  mov edi, 0x41147c 
005a43c6  jne 0x5a43dd 
005a43c8  push 0x5e0588 
005a43cd  push 0x4090f8 
005a43d2  call dword ptr [0x5ea460] __vbaNew2
005a43d8  mov eax, dword ptr [0x5e0588] 
005a43dd  mov edx, dword ptr [ebp - 0x70] 
005a43e0  sub esp, 0x10 
005a43e3  mov ecx, esp 
005a43e5  mov dword ptr [ecx], edx 
005a43e7  mov edx, dword ptr [ebp - 0x6c] 
005a43ea  mov dword ptr [ecx + 4], edx 
005a43ed  mov edx, dword ptr [ebp - 0x68] 
005a43f0  mov dword ptr [ecx + 8], edx 
005a43f3  mov edx, dword ptr [ebp - 0x64] 
005a43f6  mov dword ptr [ecx + 0xc], edx 
005a43f9  mov edx, dword ptr [ebp - 0x7c] 
005a43fc  sub esp, 0x10 
005a43ff  mov ecx, esp 
005a4401  mov dword ptr [ecx], ebx 
005a4403  mov dword ptr [ecx + 4], edx 
005a4406  mov edx, dword ptr [ebp - 0x74] 
005a4409  mov dword ptr [ecx + 8], edi 
005a440c  mov dword ptr [ecx + 0xc], edx 
005a440f  sub esp, 0x10 
005a4412  mov edx, esp 
005a4414  mov ecx, 0xb 
005a4419  mov dword ptr [edx], ecx 
005a441b  mov ecx, dword ptr [ebp - 0x8c] 
005a4421  mov dword ptr [edx + 4], ecx 
005a4424  xor ecx, ecx 
005a4426  mov dword ptr [edx + 8], ecx 
005a4429  mov ecx, dword ptr [ebp - 0x84] 
005a442f  push 3 
005a4431  push 0x23 
005a4433  mov dword ptr [edx + 0xc], ecx 
005a4436  mov edx, dword ptr [eax] 
005a4438  push eax 
005a4439  call dword ptr [edx + 0x34c] 
005a443f  mov ebx, dword ptr [0x5ea358] 
005a4445  push eax 
005a4446  lea eax, [ebp - 0x1c] 
005a4449  push eax 
005a444a  call ebx 
005a444c  push eax 
005a444d  call dword ptr [0x5ea2e4] __vbaLateIdCall
005a4453  add esp, 0x3c 
005a4456  lea ecx, [ebp - 0x1c] 
005a4459  call dword ptr [0x5ea514] __vbaFreeObj
005a445f  mov ecx, dword ptr [esi] 
005a4461  push esi 
005a4462  call dword ptr [ecx + 0x338] 
005a4468  push eax 
005a4469  lea edx, [ebp - 0x2c] 
005a446c  push edx 
005a446d  call ebx 
005a446f  lea ecx, [ebp - 0x30] 
005a4472  push ecx 
005a4473  mov edi, eax 
005a4475  mov eax, dword ptr [edi] 
005a4477  push 0 
005a4479  push edi 
005a447a  call dword ptr [eax + 0x40] 
005a447d  test eax, eax 
005a447f  jge 0x5a4490 
005a4481  push 0x40 
005a4483  push 0x40dadc 
005a4488  push edi 
005a4489  push eax 
005a448a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a4490  mov edx, dword ptr [ebp - 0x30] 
005a4493  mov eax, dword ptr [esi] 
005a4495  push 0x40c928 
005a449a  push 0 
005a449c  push 4 
005a449e  push esi 
005a449f  mov dword ptr [ebp - 0xac], edx 
005a44a5  call dword ptr [eax + 0x350] 
005a44ab  push eax 
005a44ac  lea ecx, [ebp - 0x1c] 
005a44af  push ecx 
005a44b0  call ebx 
005a44b2  push eax 
005a44b3  lea edx, [ebp - 0x40] 
005a44b6  push edx 
005a44b7  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a44bd  add esp, 0x10 
005a44c0  push eax 
005a44c1  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a44c7  push eax 
005a44c8  lea eax, [ebp - 0x20] 
005a44cb  push eax 
005a44cc  call ebx 
005a44ce  mov edi, eax 
005a44d0  lea edx, [ebp - 0x24] 
005a44d3  push edx 
005a44d4  lea eax, [ebp - 0x50] 
005a44d7  push eax 
005a44d8  mov dword ptr [ebp - 0x48], 8 
005a44df  mov dword ptr [ebp - 0x50], 2 
005a44e6  mov ecx, dword ptr [edi] 
005a44e8  push edi 
005a44e9  call dword ptr [ecx + 0x24] 
005a44ec  test eax, eax 
005a44ee  jge 0x5a44ff 
005a44f0  push 0x24 
005a44f2  push 0x40c928 
005a44f7  push edi 
005a44f8  push eax 
005a44f9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a44ff  mov eax, dword ptr [ebp - 0x24] 
005a4502  mov ecx, dword ptr [eax] 
005a4504  lea edx, [ebp - 0x28] 
005a4507  push edx 
005a4508  push eax 
005a4509  mov edi, eax 
005a450b  call dword ptr [ecx + 0x34] 
005a450e  test eax, eax 
005a4510  jge 0x5a4521 
005a4512  push 0x34 
005a4514  push 0x40c970 
005a4519  push edi 
005a451a  push eax 
005a451b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a4521  mov eax, dword ptr [ebp - 0x28] 
005a4524  mov edi, dword ptr [ebp - 0xac] 
005a452a  mov dword ptr [ebp - 0x58], eax 
005a452d  sub esp, 0x10 
005a4530  mov eax, 9 
005a4535  mov dword ptr [ebp - 0x60], eax 
005a4538  mov edx, esp 
005a453a  mov dword ptr [edx], eax 
005a453c  mov eax, dword ptr [ebp - 0x5c] 
005a453f  mov dword ptr [edx + 4], eax 
005a4542  mov eax, dword ptr [ebp - 0x58] 
005a4545  mov dword ptr [edx + 8], eax 
005a4548  mov eax, dword ptr [ebp - 0x54] 
005a454b  mov dword ptr [ebp - 0x28], 0 
005a4552  mov ecx, dword ptr [edi] 
005a4554  push edi 
005a4555  mov dword ptr [edx + 0xc], eax 
005a4558  call dword ptr [ecx + 0x44] 
005a455b  test eax, eax 
005a455d  jge 0x5a456e 
005a455f  push 0x44 
005a4561  push 0x40c980 
005a4566  push edi 
005a4567  push eax 
005a4568  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a456e  lea ecx, [ebp - 0x30] 
005a4571  push ecx 
005a4572  lea edx, [ebp - 0x2c] 
005a4575  push edx 
005a4576  lea eax, [ebp - 0x24] 
005a4579  push eax 
005a457a  lea ecx, [ebp - 0x20] 
005a457d  push ecx 
005a457e  lea edx, [ebp - 0x1c] 
005a4581  push edx 
005a4582  push 5 
005a4584  call dword ptr [0x5ea300] __vbaFreeObjList
005a458a  add esp, 0x18 
005a458d  lea eax, [ebp - 0x60] 
005a4590  push eax 
005a4591  lea ecx, [ebp - 0x50] 
005a4594  push ecx 
005a4595  lea edx, [ebp - 0x40] 
005a4598  push edx 
005a4599  push 3 
005a459b  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a45a1  mov eax, dword ptr [esi] 
005a45a3  add esp, 0x10 
005a45a6  push esi 
005a45a7  call dword ptr [eax + 0x338] 
005a45ad  push eax 
005a45ae  lea ecx, [ebp - 0x2c] 
005a45b1  push ecx 
005a45b2  call ebx 
005a45b4  mov edi, eax 
005a45b6  mov edx, dword ptr [edi] 
005a45b8  lea eax, [ebp - 0x30] 
005a45bb  push eax 
005a45bc  push 1 
005a45be  push edi 
005a45bf  call dword ptr [edx + 0x40] 
005a45c2  test eax, eax 
005a45c4  jge 0x5a45d5 
005a45c6  push 0x40 
005a45c8  push 0x40dadc 
005a45cd  push edi 
005a45ce  push eax 
005a45cf  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a45d5  mov ecx, dword ptr [esi] 
005a45d7  mov edi, dword ptr [ebp - 0x30] 
005a45da  push 0x40c928 
005a45df  push 0 
005a45e1  push 4 
005a45e3  push esi 
005a45e4  call dword ptr [ecx + 0x350] 
005a45ea  push eax 
005a45eb  lea edx, [ebp - 0x1c] 
005a45ee  push edx 
005a45ef  call ebx 
005a45f1  push eax 
005a45f2  lea eax, [ebp - 0x40] 
005a45f5  push eax 
005a45f6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a45fc  add esp, 0x10 
005a45ff  push eax 
005a4600  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a4606  push eax 
005a4607  lea ecx, [ebp - 0x20] 
005a460a  push ecx 
005a460b  call ebx 
005a460d  mov esi, eax 
005a460f  lea eax, [ebp - 0x24] 
005a4612  push eax 
005a4613  lea ecx, [ebp - 0x50] 
005a4616  push ecx 
005a4617  mov dword ptr [ebp - 0x48], 7 
005a461e  mov dword ptr [ebp - 0x50], 2 
005a4625  mov edx, dword ptr [esi] 
005a4627  push esi 
005a4628  call dword ptr [edx + 0x24] 
005a462b  test eax, eax 
005a462d  jge 0x5a4642 
005a462f  mov ebx, dword ptr [0x5ea324] 
005a4635  push 0x24 
005a4637  push 0x40c928 
005a463c  push esi 
005a463d  push eax 
005a463e  call ebx 
005a4640  jmp 0x5a4648 
005a4642  mov ebx, dword ptr [0x5ea324] 
005a4648  mov eax, dword ptr [ebp - 0x24] 
005a464b  mov edx, dword ptr [eax] 
005a464d  lea ecx, [ebp - 0x28] 
005a4650  push ecx 
005a4651  push eax 
005a4652  mov esi, eax 
005a4654  call dword ptr [edx + 0x34] 
005a4657  test eax, eax 
005a4659  jge 0x5a4666 
005a465b  push 0x34 
005a465d  push 0x40c970 
005a4662  push esi 
005a4663  push eax 
005a4664  call ebx 
005a4666  mov eax, dword ptr [ebp - 0x28] 
005a4669  sub esp, 0x10 
005a466c  mov ecx, 9 
005a4671  mov esi, esp 
005a4673  mov dword ptr [esi], ecx 
005a4675  mov dword ptr [ebp - 0x60], ecx 
005a4678  mov ecx, dword ptr [ebp - 0x5c] 
005a467b  mov dword ptr [esi + 4], ecx 
005a467e  mov dword ptr [ebp - 0x58], eax 
005a4681  mov dword ptr [esi + 8], eax 
005a4684  mov eax, dword ptr [ebp - 0x54] 
005a4687  mov dword ptr [ebp - 0x28], 0 
005a468e  mov edx, dword ptr [edi] 
005a4690  push edi 
005a4691  mov dword ptr [esi + 0xc], eax 
005a4694  call dword ptr [edx + 0x44] 
005a4697  test eax, eax 
005a4699  jge 0x5a46a6 
005a469b  push 0x44 
005a469d  push 0x40c980 
005a46a2  push edi 
005a46a3  push eax 
005a46a4  call ebx 
005a46a6  lea ecx, [ebp - 0x30] 
005a46a9  push ecx 
005a46aa  lea edx, [ebp - 0x2c] 
005a46ad  push edx 
005a46ae  lea eax, [ebp - 0x24] 
005a46b1  push eax 
005a46b2  lea ecx, [ebp - 0x20] 
005a46b5  push ecx 
005a46b6  lea edx, [ebp - 0x1c] 
005a46b9  push edx 
005a46ba  push 5 
005a46bc  call dword ptr [0x5ea300] __vbaFreeObjList
005a46c2  add esp, 0x18 
005a46c5  lea eax, [ebp - 0x60] 
005a46c8  push eax 
005a46c9  lea ecx, [ebp - 0x50] 
005a46cc  push ecx 
005a46cd  lea edx, [ebp - 0x40] 
005a46d0  push edx 
005a46d1  push 3 
005a46d3  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a46d9  add esp, 0x10 
005a46dc  xor ebx, ebx 
005a46de  mov dword ptr [ebp - 4], ebx 
005a46e1  push 0x5a472d 
005a46e6  jmp 0x5a472c 
005a46e8  lea ecx, [ebp - 0x18] 
005a46eb  call dword ptr [0x5ea510] __vbaFreeStr
005a46f1  lea eax, [ebp - 0x30] 
005a46f4  push eax 
005a46f5  lea ecx, [ebp - 0x2c] 
005a46f8  push ecx 
005a46f9  lea edx, [ebp - 0x28] 
005a46fc  push edx 
005a46fd  lea eax, [ebp - 0x24] 
005a4700  push eax 
005a4701  lea ecx, [ebp - 0x20] 
005a4704  push ecx 
005a4705  lea edx, [ebp - 0x1c] 
005a4708  push edx 
005a4709  push 6 
005a470b  call dword ptr [0x5ea300] __vbaFreeObjList
005a4711  add esp, 0x1c 
005a4714  lea eax, [ebp - 0x60] 
005a4717  push eax 
005a4718  lea ecx, [ebp - 0x50] 
005a471b  push ecx 
005a471c  lea edx, [ebp - 0x40] 
005a471f  push edx 
005a4720  push 3 
005a4722  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a4728  add esp, 0x10 
005a472b  ret  
005a472c  ret  
005a472d  mov eax, dword ptr [ebp + 8] 
005a4730  mov ecx, dword ptr [eax] 
005a4732  push eax 
005a4733  call dword ptr [ecx + 8] 
005a4736  mov ecx, dword ptr [ebp - 0x14] 
005a4739  mov eax, dword ptr [ebp - 4] 
005a473c  pop edi 
005a473d  pop esi 
005a473e  mov dword ptr fs:[0], ecx 
005a4745  pop ebx 
005a4746  mov esp, ebp 
005a4748  pop ebp 
005a4749  ret 8 
005a474c  nop  
005a474d  nop  
005a474e  nop  
005a474f  nop  
