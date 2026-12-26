005b0b60  push ebp 
005b0b61  mov ebp, esp 
005b0b63  sub esp, 8 
005b0b66  push 0x402376 
005b0b6b  mov eax, dword ptr fs:[0] 
005b0b71  push eax 
005b0b72  mov dword ptr fs:[0], esp 
005b0b79  sub esp, 0xb0 
005b0b7f  mov eax, dword ptr [ebp + 8] 
005b0b82  push ebx 
005b0b83  xor ebx, ebx 
005b0b85  cmp word ptr [eax], bx 
005b0b88  mov eax, dword ptr [0x5e0600] 
005b0b8d  push esi 
005b0b8e  push edi 
005b0b8f  mov dword ptr [ebp - 8], esp 
005b0b92  mov dword ptr [ebp - 4], 0x401e70 
005b0b99  mov dword ptr [ebp - 0x20], ebx 
005b0b9c  mov dword ptr [ebp - 0x24], ebx 
005b0b9f  mov dword ptr [ebp - 0x28], ebx 
005b0ba2  mov dword ptr [ebp - 0x2c], ebx 
005b0ba5  mov dword ptr [ebp - 0x30], ebx 
005b0ba8  mov dword ptr [ebp - 0x34], ebx 
005b0bab  mov dword ptr [ebp - 0x38], ebx 
005b0bae  mov dword ptr [ebp - 0x3c], ebx 
005b0bb1  mov dword ptr [ebp - 0x4c], ebx 
005b0bb4  mov dword ptr [ebp - 0x5c], ebx 
005b0bb7  mov dword ptr [ebp - 0x6c], ebx 
005b0bba  mov dword ptr [ebp - 0x7c], ebx 
005b0bbd  jne 0x5b1298 
005b0bc3  cmp eax, ebx 
005b0bc5  jne 0x5b0bdc 
005b0bc7  push 0x5e0600 
005b0bcc  push 0x40a204 
005b0bd1  call dword ptr [0x5ea460] __vbaNew2
005b0bd7  mov eax, dword ptr [0x5e0600] 
005b0bdc  mov ecx, dword ptr [eax] 
005b0bde  push eax 
005b0bdf  call dword ptr [ecx + 0x330] 
005b0be5  mov esi, dword ptr [0x5ea358] 
005b0beb  push eax 
005b0bec  lea edx, [ebp - 0x28] 
005b0bef  push edx 
005b0bf0  call esi 
005b0bf2  mov edi, eax 
005b0bf4  mov eax, dword ptr [edi] 
005b0bf6  push ebx 
005b0bf7  push edi 
005b0bf8  call dword ptr [eax + 0x84] 
005b0bfe  cmp eax, ebx 
005b0c00  jge 0x5b0c14 
005b0c02  push 0x84 
005b0c07  push 0x40c980 
005b0c0c  push edi 
005b0c0d  push eax 
005b0c0e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b0c14  lea ecx, [ebp - 0x28] 
005b0c17  call dword ptr [0x5ea514] __vbaFreeObj
005b0c1d  mov eax, dword ptr [0x5e0600] 
005b0c22  cmp eax, ebx 
005b0c24  jne 0x5b0c3b 
005b0c26  push 0x5e0600 
005b0c2b  push 0x40a204 
005b0c30  call dword ptr [0x5ea460] __vbaNew2
005b0c36  mov eax, dword ptr [0x5e0600] 
005b0c3b  mov ecx, dword ptr [eax] 
005b0c3d  push eax 
005b0c3e  call dword ptr [ecx + 0x330] 
005b0c44  push eax 
005b0c45  lea edx, [ebp - 0x3c] 
005b0c48  push edx 
005b0c49  call esi 
005b0c4b  mov ebx, eax 
005b0c4d  mov eax, dword ptr [0x5e0600] 
005b0c52  test eax, eax 
005b0c54  jne 0x5b0c6b 
005b0c56  push 0x5e0600 
005b0c5b  push 0x40a204 
005b0c60  call dword ptr [0x5ea460] __vbaNew2
005b0c66  mov eax, dword ptr [0x5e0600] 
005b0c6b  mov ecx, dword ptr [eax] 
005b0c6d  push 0x40c928 
005b0c72  push 0 
005b0c74  push 4 
005b0c76  push eax 
005b0c77  call dword ptr [ecx + 0x3a8] 
005b0c7d  push eax 
005b0c7e  lea edx, [ebp - 0x28] 
005b0c81  push edx 
005b0c82  call esi 
005b0c84  push eax 
005b0c85  lea eax, [ebp - 0x4c] 
005b0c88  push eax 
005b0c89  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b0c8f  add esp, 0x10 
005b0c92  push eax 
005b0c93  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b0c99  push eax 
005b0c9a  lea ecx, [ebp - 0x2c] 
005b0c9d  push ecx 
005b0c9e  call esi 
005b0ca0  mov edi, eax 
005b0ca2  lea eax, [ebp - 0x30] 
005b0ca5  push eax 
005b0ca6  lea ecx, [ebp - 0x5c] 
005b0ca9  push ecx 
005b0caa  mov dword ptr [ebp - 0x54], 0xc 
005b0cb1  mov dword ptr [ebp - 0x5c], 2 
005b0cb8  mov edx, dword ptr [edi] 
005b0cba  push edi 
005b0cbb  call dword ptr [edx + 0x24] 
005b0cbe  test eax, eax 
005b0cc0  jge 0x5b0cd1 
005b0cc2  push 0x24 
005b0cc4  push 0x40c928 
005b0cc9  push edi 
005b0cca  push eax 
005b0ccb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b0cd1  mov eax, dword ptr [ebp - 0x30] 
005b0cd4  mov edx, dword ptr [eax] 
005b0cd6  lea ecx, [ebp - 0x34] 
005b0cd9  push ecx 
005b0cda  push eax 
005b0cdb  mov edi, eax 
005b0cdd  call dword ptr [edx + 0x34] 
005b0ce0  test eax, eax 
005b0ce2  jge 0x5b0cf3 
005b0ce4  push 0x34 
005b0ce6  push 0x40c970 
005b0ceb  push edi 
005b0cec  push eax 
005b0ced  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b0cf3  mov eax, dword ptr [ebp - 0x34] 
005b0cf6  push eax 
005b0cf7  lea edx, [ebp - 0x38] 
005b0cfa  mov dword ptr [ebp - 0x34], 0 
005b0d01  mov edi, dword ptr [ebx] 
005b0d03  push edx 
005b0d04  call esi 
005b0d06  push eax 
005b0d07  push ebx 
005b0d08  call dword ptr [edi + 0x5c] 
005b0d0b  test eax, eax 
005b0d0d  jge 0x5b0d1e 
005b0d0f  push 0x5c 
005b0d11  push 0x40c980 
005b0d16  push ebx 
005b0d17  push eax 
005b0d18  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b0d1e  lea eax, [ebp - 0x3c] 
005b0d21  push eax 
005b0d22  lea ecx, [ebp - 0x38] 
005b0d25  push ecx 
005b0d26  lea edx, [ebp - 0x30] 
005b0d29  push edx 
005b0d2a  lea eax, [ebp - 0x2c] 
005b0d2d  push eax 
005b0d2e  lea ecx, [ebp - 0x28] 
005b0d31  push ecx 
005b0d32  push 5 
005b0d34  call dword ptr [0x5ea300] __vbaFreeObjList
005b0d3a  add esp, 0x18 
005b0d3d  lea edx, [ebp - 0x5c] 
005b0d40  push edx 
005b0d41  lea eax, [ebp - 0x4c] 
005b0d44  push eax 
005b0d45  push 2 
005b0d47  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b0d4d  mov eax, dword ptr [0x5e0600] 
005b0d52  add esp, 0xc 
005b0d55  test eax, eax 
005b0d57  jne 0x5b0d6e 
005b0d59  push 0x5e0600 
005b0d5e  push 0x40a204 
005b0d63  call dword ptr [0x5ea460] __vbaNew2
005b0d69  mov eax, dword ptr [0x5e0600] 
005b0d6e  mov ecx, dword ptr [eax] 
005b0d70  push eax 
005b0d71  call dword ptr [ecx + 0x348] 
005b0d77  push eax 
005b0d78  lea edx, [ebp - 0x28] 
005b0d7b  push edx 
005b0d7c  call esi 
005b0d7e  mov edi, eax 
005b0d80  mov eax, dword ptr [edi] 
005b0d82  push 0 
005b0d84  push edi 
005b0d85  call dword ptr [eax + 0x84] 
005b0d8b  test eax, eax 
005b0d8d  jge 0x5b0da1 
005b0d8f  push 0x84 
005b0d94  push 0x40c980 
005b0d99  push edi 
005b0d9a  push eax 
005b0d9b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b0da1  lea ecx, [ebp - 0x28] 
005b0da4  call dword ptr [0x5ea514] __vbaFreeObj
005b0daa  mov eax, dword ptr [0x5e0600] 
005b0daf  test eax, eax 
005b0db1  jne 0x5b0dc8 
005b0db3  push 0x5e0600 
005b0db8  push 0x40a204 
005b0dbd  call dword ptr [0x5ea460] __vbaNew2
005b0dc3  mov eax, dword ptr [0x5e0600] 
005b0dc8  mov ecx, dword ptr [eax] 
005b0dca  push eax 
005b0dcb  call dword ptr [ecx + 0x348] 
005b0dd1  push eax 
005b0dd2  lea edx, [ebp - 0x3c] 
005b0dd5  push edx 
005b0dd6  call esi 
005b0dd8  mov ebx, eax 
005b0dda  mov eax, dword ptr [0x5e0600] 
005b0ddf  test eax, eax 
005b0de1  jne 0x5b0df8 
005b0de3  push 0x5e0600 
005b0de8  push 0x40a204 
005b0ded  call dword ptr [0x5ea460] __vbaNew2
005b0df3  mov eax, dword ptr [0x5e0600] 
005b0df8  mov ecx, dword ptr [eax] 
005b0dfa  push 0x40c928 
005b0dff  push 0 
005b0e01  push 4 
005b0e03  push eax 
005b0e04  call dword ptr [ecx + 0x3c8] 
005b0e0a  push eax 
005b0e0b  lea edx, [ebp - 0x28] 
005b0e0e  push edx 
005b0e0f  call esi 
005b0e11  push eax 
005b0e12  lea eax, [ebp - 0x4c] 
005b0e15  push eax 
005b0e16  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b0e1c  add esp, 0x10 
005b0e1f  push eax 
005b0e20  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b0e26  push eax 
005b0e27  lea ecx, [ebp - 0x2c] 
005b0e2a  push ecx 
005b0e2b  call esi 
005b0e2d  mov edi, eax 
005b0e2f  lea eax, [ebp - 0x30] 
005b0e32  push eax 
005b0e33  lea ecx, [ebp - 0x5c] 
005b0e36  push ecx 
005b0e37  mov dword ptr [ebp - 0x54], 9 
005b0e3e  mov dword ptr [ebp - 0x5c], 2 
005b0e45  mov edx, dword ptr [edi] 
005b0e47  push edi 
005b0e48  call dword ptr [edx + 0x24] 
005b0e4b  test eax, eax 
005b0e4d  jge 0x5b0e5e 
005b0e4f  push 0x24 
005b0e51  push 0x40c928 
005b0e56  push edi 
005b0e57  push eax 
005b0e58  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b0e5e  mov eax, dword ptr [ebp - 0x30] 
005b0e61  mov edx, dword ptr [eax] 
005b0e63  lea ecx, [ebp - 0x34] 
005b0e66  push ecx 
005b0e67  push eax 
005b0e68  mov edi, eax 
005b0e6a  call dword ptr [edx + 0x34] 
005b0e6d  test eax, eax 
005b0e6f  jge 0x5b0e80 
005b0e71  push 0x34 
005b0e73  push 0x40c970 
005b0e78  push edi 
005b0e79  push eax 
005b0e7a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b0e80  mov eax, dword ptr [ebp - 0x34] 
005b0e83  push eax 
005b0e84  lea edx, [ebp - 0x38] 
005b0e87  mov dword ptr [ebp - 0x34], 0 
005b0e8e  mov edi, dword ptr [ebx] 
005b0e90  push edx 
005b0e91  call esi 
005b0e93  push eax 
005b0e94  push ebx 
005b0e95  call dword ptr [edi + 0x5c] 
005b0e98  test eax, eax 
005b0e9a  jge 0x5b0eab 
005b0e9c  push 0x5c 
005b0e9e  push 0x40c980 
005b0ea3  push ebx 
005b0ea4  push eax 
005b0ea5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b0eab  lea eax, [ebp - 0x3c] 
005b0eae  push eax 
005b0eaf  lea ecx, [ebp - 0x38] 
005b0eb2  push ecx 
005b0eb3  lea edx, [ebp - 0x30] 
005b0eb6  push edx 
005b0eb7  lea eax, [ebp - 0x2c] 
005b0eba  push eax 
005b0ebb  lea ecx, [ebp - 0x28] 
005b0ebe  push ecx 
005b0ebf  push 5 
005b0ec1  call dword ptr [0x5ea300] __vbaFreeObjList
005b0ec7  add esp, 0x18 
005b0eca  lea edx, [ebp - 0x5c] 
005b0ecd  push edx 
005b0ece  lea eax, [ebp - 0x4c] 
005b0ed1  push eax 
005b0ed2  push 2 
005b0ed4  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b0eda  mov eax, dword ptr [0x5e0600] 
005b0edf  add esp, 0xc 
005b0ee2  test eax, eax 
005b0ee4  jne 0x5b0efb 
005b0ee6  push 0x5e0600 
005b0eeb  push 0x40a204 
005b0ef0  call dword ptr [0x5ea460] __vbaNew2
005b0ef6  mov eax, dword ptr [0x5e0600] 
005b0efb  mov ecx, dword ptr [eax] 
005b0efd  push eax 
005b0efe  call dword ptr [ecx + 0x344] 
005b0f04  push eax 
005b0f05  lea edx, [ebp - 0x28] 
005b0f08  push edx 
005b0f09  call esi 
005b0f0b  mov edi, eax 
005b0f0d  mov eax, dword ptr [edi] 
005b0f0f  push 0 
005b0f11  push edi 
005b0f12  call dword ptr [eax + 0x84] 
005b0f18  test eax, eax 
005b0f1a  jge 0x5b0f2e 
005b0f1c  push 0x84 
005b0f21  push 0x40c980 
005b0f26  push edi 
005b0f27  push eax 
005b0f28  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b0f2e  lea ecx, [ebp - 0x28] 
005b0f31  call dword ptr [0x5ea514] __vbaFreeObj
005b0f37  mov eax, dword ptr [0x5e0600] 
005b0f3c  test eax, eax 
005b0f3e  jne 0x5b0f55 
005b0f40  push 0x5e0600 
005b0f45  push 0x40a204 
005b0f4a  call dword ptr [0x5ea460] __vbaNew2
005b0f50  mov eax, dword ptr [0x5e0600] 
005b0f55  mov ecx, dword ptr [eax] 
005b0f57  push eax 
005b0f58  call dword ptr [ecx + 0x344] 
005b0f5e  push eax 
005b0f5f  lea edx, [ebp - 0x3c] 
005b0f62  push edx 
005b0f63  call esi 
005b0f65  mov ebx, eax 
005b0f67  mov eax, dword ptr [0x5e0600] 
005b0f6c  test eax, eax 
005b0f6e  jne 0x5b0f85 
005b0f70  push 0x5e0600 
005b0f75  push 0x40a204 
005b0f7a  call dword ptr [0x5ea460] __vbaNew2
005b0f80  mov eax, dword ptr [0x5e0600] 
005b0f85  mov ecx, dword ptr [eax] 
005b0f87  push 0x40c928 
005b0f8c  push 0 
005b0f8e  push 4 
005b0f90  push eax 
005b0f91  call dword ptr [ecx + 0x3c0] 
005b0f97  push eax 
005b0f98  lea edx, [ebp - 0x28] 
005b0f9b  push edx 
005b0f9c  call esi 
005b0f9e  push eax 
005b0f9f  lea eax, [ebp - 0x4c] 
005b0fa2  push eax 
005b0fa3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b0fa9  add esp, 0x10 
005b0fac  push eax 
005b0fad  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b0fb3  push eax 
005b0fb4  lea ecx, [ebp - 0x2c] 
005b0fb7  push ecx 
005b0fb8  call esi 
005b0fba  mov edi, eax 
005b0fbc  lea eax, [ebp - 0x30] 
005b0fbf  push eax 
005b0fc0  lea ecx, [ebp - 0x5c] 
005b0fc3  push ecx 
005b0fc4  mov dword ptr [ebp - 0x54], 8 
005b0fcb  mov dword ptr [ebp - 0x5c], 2 
005b0fd2  mov edx, dword ptr [edi] 
005b0fd4  push edi 
005b0fd5  call dword ptr [edx + 0x24] 
005b0fd8  test eax, eax 
005b0fda  jge 0x5b0feb 
005b0fdc  push 0x24 
005b0fde  push 0x40c928 
005b0fe3  push edi 
005b0fe4  push eax 
005b0fe5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b0feb  mov eax, dword ptr [ebp - 0x30] 
005b0fee  mov edx, dword ptr [eax] 
005b0ff0  lea ecx, [ebp - 0x34] 
005b0ff3  push ecx 
005b0ff4  push eax 
005b0ff5  mov edi, eax 
005b0ff7  call dword ptr [edx + 0x34] 
005b0ffa  test eax, eax 
005b0ffc  jge 0x5b100d 
005b0ffe  push 0x34 
005b1000  push 0x40c970 
005b1005  push edi 
005b1006  push eax 
005b1007  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b100d  mov eax, dword ptr [ebp - 0x34] 
005b1010  push eax 
005b1011  lea edx, [ebp - 0x38] 
005b1014  mov dword ptr [ebp - 0x34], 0 
005b101b  mov edi, dword ptr [ebx] 
005b101d  push edx 
005b101e  call esi 
005b1020  push eax 
005b1021  push ebx 
005b1022  call dword ptr [edi + 0x5c] 
005b1025  test eax, eax 
005b1027  jge 0x5b1038 
005b1029  push 0x5c 
005b102b  push 0x40c980 
005b1030  push ebx 
005b1031  push eax 
005b1032  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1038  lea eax, [ebp - 0x3c] 
005b103b  push eax 
005b103c  lea ecx, [ebp - 0x38] 
005b103f  push ecx 
005b1040  lea edx, [ebp - 0x30] 
005b1043  push edx 
005b1044  lea eax, [ebp - 0x2c] 
005b1047  push eax 
005b1048  lea ecx, [ebp - 0x28] 
005b104b  push ecx 
005b104c  push 5 
005b104e  call dword ptr [0x5ea300] __vbaFreeObjList
005b1054  add esp, 0x18 
005b1057  lea edx, [ebp - 0x5c] 
005b105a  push edx 
005b105b  lea eax, [ebp - 0x4c] 
005b105e  push eax 
005b105f  push 2 
005b1061  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b1067  mov eax, dword ptr [0x5e0600] 
005b106c  add esp, 0xc 
005b106f  test eax, eax 
005b1071  jne 0x5b1088 
005b1073  push 0x5e0600 
005b1078  push 0x40a204 
005b107d  call dword ptr [0x5ea460] __vbaNew2
005b1083  mov eax, dword ptr [0x5e0600] 
005b1088  mov ecx, dword ptr [eax] 
005b108a  push eax 
005b108b  call dword ptr [ecx + 0x338] 
005b1091  push eax 
005b1092  lea edx, [ebp - 0x28] 
005b1095  push edx 
005b1096  call esi 
005b1098  mov edi, eax 
005b109a  mov eax, dword ptr [edi] 
005b109c  push 0 
005b109e  push edi 
005b109f  call dword ptr [eax + 0x84] 
005b10a5  test eax, eax 
005b10a7  jge 0x5b10bb 
005b10a9  push 0x84 
005b10ae  push 0x40c980 
005b10b3  push edi 
005b10b4  push eax 
005b10b5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b10bb  lea ecx, [ebp - 0x28] 
005b10be  call dword ptr [0x5ea514] __vbaFreeObj
005b10c4  mov eax, dword ptr [0x5e0600] 
005b10c9  test eax, eax 
005b10cb  jne 0x5b10e2 
005b10cd  push 0x5e0600 
005b10d2  push 0x40a204 
005b10d7  call dword ptr [0x5ea460] __vbaNew2
005b10dd  mov eax, dword ptr [0x5e0600] 
005b10e2  mov ecx, dword ptr [eax] 
005b10e4  push eax 
005b10e5  call dword ptr [ecx + 0x338] 
005b10eb  push eax 
005b10ec  lea edx, [ebp - 0x3c] 
005b10ef  push edx 
005b10f0  call esi 
005b10f2  mov ebx, eax 
005b10f4  mov eax, dword ptr [0x5e0600] 
005b10f9  test eax, eax 
005b10fb  jne 0x5b1112 
005b10fd  push 0x5e0600 
005b1102  push 0x40a204 
005b1107  call dword ptr [0x5ea460] __vbaNew2
005b110d  mov eax, dword ptr [0x5e0600] 
005b1112  mov ecx, dword ptr [eax] 
005b1114  push 0x40c928 
005b1119  push 0 
005b111b  push 4 
005b111d  push eax 
005b111e  call dword ptr [ecx + 0x3b4] 
005b1124  push eax 
005b1125  lea edx, [ebp - 0x28] 
005b1128  push edx 
005b1129  call esi 
005b112b  push eax 
005b112c  lea eax, [ebp - 0x4c] 
005b112f  push eax 
005b1130  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b1136  add esp, 0x10 
005b1139  push eax 
005b113a  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b1140  push eax 
005b1141  lea ecx, [ebp - 0x2c] 
005b1144  push ecx 
005b1145  call esi 
005b1147  mov edi, eax 
005b1149  lea eax, [ebp - 0x30] 
005b114c  push eax 
005b114d  lea ecx, [ebp - 0x5c] 
005b1150  push ecx 
005b1151  mov dword ptr [ebp - 0x54], 8 
005b1158  mov dword ptr [ebp - 0x5c], 2 
005b115f  mov edx, dword ptr [edi] 
005b1161  push edi 
005b1162  call dword ptr [edx + 0x24] 
005b1165  test eax, eax 
005b1167  jge 0x5b1178 
005b1169  push 0x24 
005b116b  push 0x40c928 
005b1170  push edi 
005b1171  push eax 
005b1172  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1178  mov eax, dword ptr [ebp - 0x30] 
005b117b  mov edx, dword ptr [eax] 
005b117d  lea ecx, [ebp - 0x34] 
005b1180  push ecx 
005b1181  push eax 
005b1182  mov edi, eax 
005b1184  call dword ptr [edx + 0x34] 
005b1187  test eax, eax 
005b1189  jge 0x5b119a 
005b118b  push 0x34 
005b118d  push 0x40c970 
005b1192  push edi 
005b1193  push eax 
005b1194  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b119a  mov eax, dword ptr [ebp - 0x34] 
005b119d  push eax 
005b119e  lea edx, [ebp - 0x38] 
005b11a1  mov dword ptr [ebp - 0x34], 0 
005b11a8  mov edi, dword ptr [ebx] 
005b11aa  push edx 
005b11ab  call esi 
005b11ad  push eax 
005b11ae  push ebx 
005b11af  call dword ptr [edi + 0x5c] 
005b11b2  test eax, eax 
005b11b4  jge 0x5b11c5 
005b11b6  push 0x5c 
005b11b8  push 0x40c980 
005b11bd  push ebx 
005b11be  push eax 
005b11bf  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b11c5  lea eax, [ebp - 0x3c] 
005b11c8  push eax 
005b11c9  lea ecx, [ebp - 0x38] 
005b11cc  push ecx 
005b11cd  lea edx, [ebp - 0x30] 
005b11d0  push edx 
005b11d1  lea eax, [ebp - 0x2c] 
005b11d4  push eax 
005b11d5  lea ecx, [ebp - 0x28] 
005b11d8  push ecx 
005b11d9  push 5 
005b11db  call dword ptr [0x5ea300] __vbaFreeObjList
005b11e1  add esp, 0x18 
005b11e4  lea edx, [ebp - 0x5c] 
005b11e7  push edx 
005b11e8  lea eax, [ebp - 0x4c] 
005b11eb  push eax 
005b11ec  push 2 
005b11ee  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b11f4  mov eax, dword ptr [0x5e05b0] 
005b11f9  add esp, 0xc 
005b11fc  test eax, eax 
005b11fe  jne 0x5b1215 
005b1200  push 0x5e05b0 
005b1205  push 0x40802c 
005b120a  call dword ptr [0x5ea460] __vbaNew2
005b1210  mov eax, dword ptr [0x5e05b0] 
005b1215  mov ecx, dword ptr [eax] 
005b1217  push eax 
005b1218  call dword ptr [ecx + 0x324] 
005b121e  push eax 
005b121f  lea edx, [ebp - 0x28] 
005b1222  push edx 
005b1223  call esi 
005b1225  mov edi, eax 
005b1227  mov eax, dword ptr [edi] 
005b1229  push 0 
005b122b  push edi 
005b122c  call dword ptr [eax + 0x9c] 
005b1232  test eax, eax 
005b1234  jge 0x5b1248 
005b1236  push 0x9c 
005b123b  push 0x40d8e0 
005b1240  push edi 
005b1241  push eax 
005b1242  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1248  mov ebx, dword ptr [0x5ea514] 
005b124e  lea ecx, [ebp - 0x28] 
005b1251  call ebx 
005b1253  mov eax, dword ptr [0x5e05b0] 
005b1258  test eax, eax 
005b125a  jne 0x5b1271 
005b125c  push 0x5e05b0 
005b1261  push 0x40802c 
005b1266  call dword ptr [0x5ea460] __vbaNew2
005b126c  mov eax, dword ptr [0x5e05b0] 
005b1271  mov ecx, dword ptr [eax] 
005b1273  push eax 
005b1274  call dword ptr [ecx + 0x318] 
005b127a  push eax 
005b127b  lea edx, [ebp - 0x28] 
005b127e  push edx 
005b127f  call esi 
005b1281  mov edi, eax 
005b1283  mov eax, dword ptr [edi] 
005b1285  push 0 
005b1287  push edi 
005b1288  call dword ptr [eax + 0x5c] 
005b128b  test eax, eax 
005b128d  jge 0x5b1982 
005b1293  jmp 0x5b1973 
005b1298  cmp eax, ebx 
005b129a  jne 0x5b12b1 
005b129c  push 0x5e0600 
005b12a1  push 0x40a204 
005b12a6  call dword ptr [0x5ea460] __vbaNew2
005b12ac  mov eax, dword ptr [0x5e0600] 
005b12b1  mov ecx, dword ptr [eax] 
005b12b3  push eax 
005b12b4  call dword ptr [ecx + 0x330] 
005b12ba  mov esi, dword ptr [0x5ea358] 
005b12c0  push eax 
005b12c1  lea edx, [ebp - 0x28] 
005b12c4  push edx 
005b12c5  call esi 
005b12c7  mov edi, eax 
005b12c9  mov eax, dword ptr [edi] 
005b12cb  push -1 
005b12cd  push edi 
005b12ce  call dword ptr [eax + 0x84] 
005b12d4  cmp eax, ebx 
005b12d6  jge 0x5b12ea 
005b12d8  push 0x84 
005b12dd  push 0x40c980 
005b12e2  push edi 
005b12e3  push eax 
005b12e4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b12ea  lea ecx, [ebp - 0x28] 
005b12ed  call dword ptr [0x5ea514] __vbaFreeObj
005b12f3  mov eax, dword ptr [0x5e0600] 
005b12f8  cmp eax, ebx 
005b12fa  jne 0x5b1311 
005b12fc  push 0x5e0600 
005b1301  push 0x40a204 
005b1306  call dword ptr [0x5ea460] __vbaNew2
005b130c  mov eax, dword ptr [0x5e0600] 
005b1311  mov ecx, dword ptr [eax] 
005b1313  push eax 
005b1314  call dword ptr [ecx + 0x330] 
005b131a  push eax 
005b131b  lea edx, [ebp - 0x3c] 
005b131e  push edx 
005b131f  call esi 
005b1321  mov ebx, eax 
005b1323  mov eax, dword ptr [0x5e0600] 
005b1328  test eax, eax 
005b132a  jne 0x5b1341 
005b132c  push 0x5e0600 
005b1331  push 0x40a204 
005b1336  call dword ptr [0x5ea460] __vbaNew2
005b133c  mov eax, dword ptr [0x5e0600] 
005b1341  mov ecx, dword ptr [eax] 
005b1343  push 0x40c928 
005b1348  push 0 
005b134a  push 4 
005b134c  push eax 
005b134d  call dword ptr [ecx + 0x3a8] 
005b1353  push eax 
005b1354  lea edx, [ebp - 0x28] 
005b1357  push edx 
005b1358  call esi 
005b135a  push eax 
005b135b  lea eax, [ebp - 0x4c] 
005b135e  push eax 
005b135f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b1365  add esp, 0x10 
005b1368  push eax 
005b1369  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b136f  push eax 
005b1370  lea ecx, [ebp - 0x2c] 
005b1373  push ecx 
005b1374  call esi 
005b1376  mov edi, eax 
005b1378  lea eax, [ebp - 0x30] 
005b137b  push eax 
005b137c  lea ecx, [ebp - 0x5c] 
005b137f  push ecx 
005b1380  mov dword ptr [ebp - 0x54], 1 
005b1387  mov dword ptr [ebp - 0x5c], 2 
005b138e  mov edx, dword ptr [edi] 
005b1390  push edi 
005b1391  call dword ptr [edx + 0x24] 
005b1394  test eax, eax 
005b1396  jge 0x5b13a7 
005b1398  push 0x24 
005b139a  push 0x40c928 
005b139f  push edi 
005b13a0  push eax 
005b13a1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b13a7  mov eax, dword ptr [ebp - 0x30] 
005b13aa  mov edx, dword ptr [eax] 
005b13ac  lea ecx, [ebp - 0x34] 
005b13af  push ecx 
005b13b0  push eax 
005b13b1  mov edi, eax 
005b13b3  call dword ptr [edx + 0x34] 
005b13b6  test eax, eax 
005b13b8  jge 0x5b13c9 
005b13ba  push 0x34 
005b13bc  push 0x40c970 
005b13c1  push edi 
005b13c2  push eax 
005b13c3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b13c9  mov eax, dword ptr [ebp - 0x34] 
005b13cc  push eax 
005b13cd  lea edx, [ebp - 0x38] 
005b13d0  mov dword ptr [ebp - 0x34], 0 
005b13d7  mov edi, dword ptr [ebx] 
005b13d9  push edx 
005b13da  call esi 
005b13dc  push eax 
005b13dd  push ebx 
005b13de  call dword ptr [edi + 0x5c] 
005b13e1  test eax, eax 
005b13e3  jge 0x5b13f4 
005b13e5  push 0x5c 
005b13e7  push 0x40c980 
005b13ec  push ebx 
005b13ed  push eax 
005b13ee  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b13f4  lea eax, [ebp - 0x3c] 
005b13f7  push eax 
005b13f8  lea ecx, [ebp - 0x38] 
005b13fb  push ecx 
005b13fc  lea edx, [ebp - 0x30] 
005b13ff  push edx 
005b1400  lea eax, [ebp - 0x2c] 
005b1403  push eax 
005b1404  lea ecx, [ebp - 0x28] 
005b1407  push ecx 
005b1408  push 5 
005b140a  call dword ptr [0x5ea300] __vbaFreeObjList
005b1410  add esp, 0x18 
005b1413  lea edx, [ebp - 0x5c] 
005b1416  push edx 
005b1417  lea eax, [ebp - 0x4c] 
005b141a  push eax 
005b141b  push 2 
005b141d  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b1423  mov eax, dword ptr [0x5e0600] 
005b1428  add esp, 0xc 
005b142b  test eax, eax 
005b142d  jne 0x5b1444 
005b142f  push 0x5e0600 
005b1434  push 0x40a204 
005b1439  call dword ptr [0x5ea460] __vbaNew2
005b143f  mov eax, dword ptr [0x5e0600] 
005b1444  mov ecx, dword ptr [eax] 
005b1446  push eax 
005b1447  call dword ptr [ecx + 0x348] 
005b144d  push eax 
005b144e  lea edx, [ebp - 0x28] 
005b1451  push edx 
005b1452  call esi 
005b1454  mov edi, eax 
005b1456  mov eax, dword ptr [edi] 
005b1458  push -1 
005b145a  push edi 
005b145b  call dword ptr [eax + 0x84] 
005b1461  test eax, eax 
005b1463  jge 0x5b1477 
005b1465  push 0x84 
005b146a  push 0x40c980 
005b146f  push edi 
005b1470  push eax 
005b1471  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1477  lea ecx, [ebp - 0x28] 
005b147a  call dword ptr [0x5ea514] __vbaFreeObj
005b1480  mov eax, dword ptr [0x5e0600] 
005b1485  test eax, eax 
005b1487  jne 0x5b149e 
005b1489  push 0x5e0600 
005b148e  push 0x40a204 
005b1493  call dword ptr [0x5ea460] __vbaNew2
005b1499  mov eax, dword ptr [0x5e0600] 
005b149e  mov ecx, dword ptr [eax] 
005b14a0  push eax 
005b14a1  call dword ptr [ecx + 0x348] 
005b14a7  push eax 
005b14a8  lea edx, [ebp - 0x3c] 
005b14ab  push edx 
005b14ac  call esi 
005b14ae  mov ebx, eax 
005b14b0  mov eax, dword ptr [0x5e0600] 
005b14b5  test eax, eax 
005b14b7  jne 0x5b14ce 
005b14b9  push 0x5e0600 
005b14be  push 0x40a204 
005b14c3  call dword ptr [0x5ea460] __vbaNew2
005b14c9  mov eax, dword ptr [0x5e0600] 
005b14ce  mov ecx, dword ptr [eax] 
005b14d0  push 0x40c928 
005b14d5  push 0 
005b14d7  push 4 
005b14d9  push eax 
005b14da  call dword ptr [ecx + 0x3c8] 
005b14e0  push eax 
005b14e1  lea edx, [ebp - 0x28] 
005b14e4  push edx 
005b14e5  call esi 
005b14e7  push eax 
005b14e8  lea eax, [ebp - 0x4c] 
005b14eb  push eax 
005b14ec  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b14f2  add esp, 0x10 
005b14f5  push eax 
005b14f6  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b14fc  push eax 
005b14fd  lea ecx, [ebp - 0x2c] 
005b1500  push ecx 
005b1501  call esi 
005b1503  mov edi, eax 
005b1505  lea eax, [ebp - 0x30] 
005b1508  push eax 
005b1509  lea ecx, [ebp - 0x5c] 
005b150c  push ecx 
005b150d  mov dword ptr [ebp - 0x54], 1 
005b1514  mov dword ptr [ebp - 0x5c], 2 
005b151b  mov edx, dword ptr [edi] 
005b151d  push edi 
005b151e  call dword ptr [edx + 0x24] 
005b1521  test eax, eax 
005b1523  jge 0x5b1534 
005b1525  push 0x24 
005b1527  push 0x40c928 
005b152c  push edi 
005b152d  push eax 
005b152e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1534  mov eax, dword ptr [ebp - 0x30] 
005b1537  mov edx, dword ptr [eax] 
005b1539  lea ecx, [ebp - 0x34] 
005b153c  push ecx 
005b153d  push eax 
005b153e  mov edi, eax 
005b1540  call dword ptr [edx + 0x34] 
005b1543  test eax, eax 
005b1545  jge 0x5b1556 
005b1547  push 0x34 
005b1549  push 0x40c970 
005b154e  push edi 
005b154f  push eax 
005b1550  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1556  mov eax, dword ptr [ebp - 0x34] 
005b1559  push eax 
005b155a  lea edx, [ebp - 0x38] 
005b155d  mov dword ptr [ebp - 0x34], 0 
005b1564  mov edi, dword ptr [ebx] 
005b1566  push edx 
005b1567  call esi 
005b1569  push eax 
005b156a  push ebx 
005b156b  call dword ptr [edi + 0x5c] 
005b156e  test eax, eax 
005b1570  jge 0x5b1581 
005b1572  push 0x5c 
005b1574  push 0x40c980 
005b1579  push ebx 
005b157a  push eax 
005b157b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1581  lea eax, [ebp - 0x3c] 
005b1584  push eax 
005b1585  lea ecx, [ebp - 0x38] 
005b1588  push ecx 
005b1589  lea edx, [ebp - 0x30] 
005b158c  push edx 
005b158d  lea eax, [ebp - 0x2c] 
005b1590  push eax 
005b1591  lea ecx, [ebp - 0x28] 
005b1594  push ecx 
005b1595  push 5 
005b1597  call dword ptr [0x5ea300] __vbaFreeObjList
005b159d  add esp, 0x18 
005b15a0  lea edx, [ebp - 0x5c] 
005b15a3  push edx 
005b15a4  lea eax, [ebp - 0x4c] 
005b15a7  push eax 
005b15a8  push 2 
005b15aa  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b15b0  mov eax, dword ptr [0x5e0600] 
005b15b5  add esp, 0xc 
005b15b8  test eax, eax 
005b15ba  jne 0x5b15d1 
005b15bc  push 0x5e0600 
005b15c1  push 0x40a204 
005b15c6  call dword ptr [0x5ea460] __vbaNew2
005b15cc  mov eax, dword ptr [0x5e0600] 
005b15d1  mov ecx, dword ptr [eax] 
005b15d3  push eax 
005b15d4  call dword ptr [ecx + 0x344] 
005b15da  push eax 
005b15db  lea edx, [ebp - 0x28] 
005b15de  push edx 
005b15df  call esi 
005b15e1  mov edi, eax 
005b15e3  mov eax, dword ptr [edi] 
005b15e5  push -1 
005b15e7  push edi 
005b15e8  call dword ptr [eax + 0x84] 
005b15ee  test eax, eax 
005b15f0  jge 0x5b1604 
005b15f2  push 0x84 
005b15f7  push 0x40c980 
005b15fc  push edi 
005b15fd  push eax 
005b15fe  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1604  lea ecx, [ebp - 0x28] 
005b1607  call dword ptr [0x5ea514] __vbaFreeObj
005b160d  mov eax, dword ptr [0x5e0600] 
005b1612  test eax, eax 
005b1614  jne 0x5b162b 
005b1616  push 0x5e0600 
005b161b  push 0x40a204 
005b1620  call dword ptr [0x5ea460] __vbaNew2
005b1626  mov eax, dword ptr [0x5e0600] 
005b162b  mov ecx, dword ptr [eax] 
005b162d  push eax 
005b162e  call dword ptr [ecx + 0x344] 
005b1634  push eax 
005b1635  lea edx, [ebp - 0x3c] 
005b1638  push edx 
005b1639  call esi 
005b163b  mov ebx, eax 
005b163d  mov eax, dword ptr [0x5e0600] 
005b1642  test eax, eax 
005b1644  jne 0x5b165b 
005b1646  push 0x5e0600 
005b164b  push 0x40a204 
005b1650  call dword ptr [0x5ea460] __vbaNew2
005b1656  mov eax, dword ptr [0x5e0600] 
005b165b  mov ecx, dword ptr [eax] 
005b165d  push 0x40c928 
005b1662  push 0 
005b1664  push 4 
005b1666  push eax 
005b1667  call dword ptr [ecx + 0x3c0] 
005b166d  push eax 
005b166e  lea edx, [ebp - 0x28] 
005b1671  push edx 
005b1672  call esi 
005b1674  push eax 
005b1675  lea eax, [ebp - 0x4c] 
005b1678  push eax 
005b1679  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b167f  add esp, 0x10 
005b1682  push eax 
005b1683  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b1689  push eax 
005b168a  lea ecx, [ebp - 0x2c] 
005b168d  push ecx 
005b168e  call esi 
005b1690  mov edi, eax 
005b1692  lea eax, [ebp - 0x30] 
005b1695  push eax 
005b1696  lea ecx, [ebp - 0x5c] 
005b1699  push ecx 
005b169a  mov dword ptr [ebp - 0x54], 5 
005b16a1  mov dword ptr [ebp - 0x5c], 2 
005b16a8  mov edx, dword ptr [edi] 
005b16aa  push edi 
005b16ab  call dword ptr [edx + 0x24] 
005b16ae  test eax, eax 
005b16b0  jge 0x5b16c1 
005b16b2  push 0x24 
005b16b4  push 0x40c928 
005b16b9  push edi 
005b16ba  push eax 
005b16bb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b16c1  mov eax, dword ptr [ebp - 0x30] 
005b16c4  mov edx, dword ptr [eax] 
005b16c6  lea ecx, [ebp - 0x34] 
005b16c9  push ecx 
005b16ca  push eax 
005b16cb  mov edi, eax 
005b16cd  call dword ptr [edx + 0x34] 
005b16d0  test eax, eax 
005b16d2  jge 0x5b16e3 
005b16d4  push 0x34 
005b16d6  push 0x40c970 
005b16db  push edi 
005b16dc  push eax 
005b16dd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b16e3  mov eax, dword ptr [ebp - 0x34] 
005b16e6  push eax 
005b16e7  lea edx, [ebp - 0x38] 
005b16ea  mov dword ptr [ebp - 0x34], 0 
005b16f1  mov edi, dword ptr [ebx] 
005b16f3  push edx 
005b16f4  call esi 
005b16f6  push eax 
005b16f7  push ebx 
005b16f8  call dword ptr [edi + 0x5c] 
005b16fb  test eax, eax 
005b16fd  jge 0x5b170e 
005b16ff  push 0x5c 
005b1701  push 0x40c980 
005b1706  push ebx 
005b1707  push eax 
005b1708  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b170e  lea eax, [ebp - 0x3c] 
005b1711  push eax 
005b1712  lea ecx, [ebp - 0x38] 
005b1715  push ecx 
005b1716  lea edx, [ebp - 0x30] 
005b1719  push edx 
005b171a  lea eax, [ebp - 0x2c] 
005b171d  push eax 
005b171e  lea ecx, [ebp - 0x28] 
005b1721  push ecx 
005b1722  push 5 
005b1724  call dword ptr [0x5ea300] __vbaFreeObjList
005b172a  add esp, 0x18 
005b172d  lea edx, [ebp - 0x5c] 
005b1730  push edx 
005b1731  lea eax, [ebp - 0x4c] 
005b1734  push eax 
005b1735  push 2 
005b1737  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b173d  mov eax, dword ptr [0x5e0600] 
005b1742  add esp, 0xc 
005b1745  test eax, eax 
005b1747  jne 0x5b175e 
005b1749  push 0x5e0600 
005b174e  push 0x40a204 
005b1753  call dword ptr [0x5ea460] __vbaNew2
005b1759  mov eax, dword ptr [0x5e0600] 
005b175e  mov ecx, dword ptr [eax] 
005b1760  push eax 
005b1761  call dword ptr [ecx + 0x338] 
005b1767  push eax 
005b1768  lea edx, [ebp - 0x28] 
005b176b  push edx 
005b176c  call esi 
005b176e  mov edi, eax 
005b1770  mov eax, dword ptr [edi] 
005b1772  push -1 
005b1774  push edi 
005b1775  call dword ptr [eax + 0x84] 
005b177b  test eax, eax 
005b177d  jge 0x5b1791 
005b177f  push 0x84 
005b1784  push 0x40c980 
005b1789  push edi 
005b178a  push eax 
005b178b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1791  lea ecx, [ebp - 0x28] 
005b1794  call dword ptr [0x5ea514] __vbaFreeObj
005b179a  mov eax, dword ptr [0x5e0600] 
005b179f  test eax, eax 
005b17a1  jne 0x5b17b8 
005b17a3  push 0x5e0600 
005b17a8  push 0x40a204 
005b17ad  call dword ptr [0x5ea460] __vbaNew2
005b17b3  mov eax, dword ptr [0x5e0600] 
005b17b8  mov ecx, dword ptr [eax] 
005b17ba  push eax 
005b17bb  call dword ptr [ecx + 0x338] 
005b17c1  push eax 
005b17c2  lea edx, [ebp - 0x3c] 
005b17c5  push edx 
005b17c6  call esi 
005b17c8  mov ebx, eax 
005b17ca  mov eax, dword ptr [0x5e0600] 
005b17cf  test eax, eax 
005b17d1  jne 0x5b17e8 
005b17d3  push 0x5e0600 
005b17d8  push 0x40a204 
005b17dd  call dword ptr [0x5ea460] __vbaNew2
005b17e3  mov eax, dword ptr [0x5e0600] 
005b17e8  mov ecx, dword ptr [eax] 
005b17ea  push 0x40c928 
005b17ef  push 0 
005b17f1  push 4 
005b17f3  push eax 
005b17f4  call dword ptr [ecx + 0x3b4] 
005b17fa  push eax 
005b17fb  lea edx, [ebp - 0x28] 
005b17fe  push edx 
005b17ff  call esi 
005b1801  push eax 
005b1802  lea eax, [ebp - 0x4c] 
005b1805  push eax 
005b1806  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b180c  add esp, 0x10 
005b180f  push eax 
005b1810  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b1816  push eax 
005b1817  lea ecx, [ebp - 0x2c] 
005b181a  push ecx 
005b181b  call esi 
005b181d  mov edi, eax 
005b181f  lea eax, [ebp - 0x30] 
005b1822  push eax 
005b1823  lea ecx, [ebp - 0x5c] 
005b1826  push ecx 
005b1827  mov dword ptr [ebp - 0x54], 5 
005b182e  mov dword ptr [ebp - 0x5c], 2 
005b1835  mov edx, dword ptr [edi] 
005b1837  push edi 
005b1838  call dword ptr [edx + 0x24] 
005b183b  test eax, eax 
005b183d  jge 0x5b184e 
005b183f  push 0x24 
005b1841  push 0x40c928 
005b1846  push edi 
005b1847  push eax 
005b1848  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b184e  mov eax, dword ptr [ebp - 0x30] 
005b1851  mov edx, dword ptr [eax] 
005b1853  lea ecx, [ebp - 0x34] 
005b1856  push ecx 
005b1857  push eax 
005b1858  mov edi, eax 
005b185a  call dword ptr [edx + 0x34] 
005b185d  test eax, eax 
005b185f  jge 0x5b1870 
005b1861  push 0x34 
005b1863  push 0x40c970 
005b1868  push edi 
005b1869  push eax 
005b186a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1870  mov eax, dword ptr [ebp - 0x34] 
005b1873  push eax 
005b1874  lea edx, [ebp - 0x38] 
005b1877  mov dword ptr [ebp - 0x34], 0 
005b187e  mov edi, dword ptr [ebx] 
005b1880  push edx 
005b1881  call esi 
005b1883  push eax 
005b1884  push ebx 
005b1885  call dword ptr [edi + 0x5c] 
005b1888  test eax, eax 
005b188a  jge 0x5b189b 
005b188c  push 0x5c 
005b188e  push 0x40c980 
005b1893  push ebx 
005b1894  push eax 
005b1895  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b189b  lea eax, [ebp - 0x3c] 
005b189e  push eax 
005b189f  lea ecx, [ebp - 0x38] 
005b18a2  push ecx 
005b18a3  lea edx, [ebp - 0x30] 
005b18a6  push edx 
005b18a7  lea eax, [ebp - 0x2c] 
005b18aa  push eax 
005b18ab  lea ecx, [ebp - 0x28] 
005b18ae  push ecx 
005b18af  push 5 
005b18b1  call dword ptr [0x5ea300] __vbaFreeObjList
005b18b7  add esp, 0x18 
005b18ba  lea edx, [ebp - 0x5c] 
005b18bd  push edx 
005b18be  lea eax, [ebp - 0x4c] 
005b18c1  push eax 
005b18c2  push 2 
005b18c4  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b18ca  add esp, 0xc 
005b18cd  cmp word ptr [0x5e006e], -1 
005b18d5  jne 0x5b1987 
005b18db  mov eax, dword ptr [0x5e05b0] 
005b18e0  test eax, eax 
005b18e2  jne 0x5b18f9 
005b18e4  push 0x5e05b0 
005b18e9  push 0x40802c 
005b18ee  call dword ptr [0x5ea460] __vbaNew2
005b18f4  mov eax, dword ptr [0x5e05b0] 
005b18f9  mov ecx, dword ptr [eax] 
005b18fb  push eax 
005b18fc  call dword ptr [ecx + 0x324] 
005b1902  push eax 
005b1903  lea edx, [ebp - 0x28] 
005b1906  push edx 
005b1907  call esi 
005b1909  mov edi, eax 
005b190b  mov eax, dword ptr [edi] 
005b190d  push -1 
005b190f  push edi 
005b1910  call dword ptr [eax + 0x9c] 
005b1916  test eax, eax 
005b1918  jge 0x5b192c 
005b191a  push 0x9c 
005b191f  push 0x40d8e0 
005b1924  push edi 
005b1925  push eax 
005b1926  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b192c  mov ebx, dword ptr [0x5ea514] 
005b1932  lea ecx, [ebp - 0x28] 
005b1935  call ebx 
005b1937  mov eax, dword ptr [0x5e05b0] 
005b193c  test eax, eax 
005b193e  jne 0x5b1955 
005b1940  push 0x5e05b0 
005b1945  push 0x40802c 
005b194a  call dword ptr [0x5ea460] __vbaNew2
005b1950  mov eax, dword ptr [0x5e05b0] 
005b1955  mov ecx, dword ptr [eax] 
005b1957  push eax 
005b1958  call dword ptr [ecx + 0x318] 
005b195e  push eax 
005b195f  lea edx, [ebp - 0x28] 
005b1962  push edx 
005b1963  call esi 
005b1965  mov edi, eax 
005b1967  mov eax, dword ptr [edi] 
005b1969  push -1 
005b196b  push edi 
005b196c  call dword ptr [eax + 0x5c] 
005b196f  test eax, eax 
005b1971  jge 0x5b1982 
005b1973  push 0x5c 
005b1975  push 0x40e0fc 
005b197a  push edi 
005b197b  push eax 
005b197c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1982  lea ecx, [ebp - 0x28] 
005b1985  call ebx 
005b1987  mov ecx, dword ptr [ebp + 0xc] 
005b198a  cmp word ptr [ecx], -1 
005b198e  mov eax, dword ptr [0x5e05d8] 
005b1993  jne 0x5b1d5b 
005b1999  test eax, eax 
005b199b  jne 0x5b19b2 
005b199d  push 0x5e05d8 
005b19a2  push 0x403f60 
005b19a7  call dword ptr [0x5ea460] __vbaNew2
005b19ad  mov eax, dword ptr [0x5e05d8] 
005b19b2  mov edx, dword ptr [eax] 
005b19b4  push eax 
005b19b5  call dword ptr [edx + 0x304] 
005b19bb  push eax 
005b19bc  lea eax, [ebp - 0x28] 
005b19bf  push eax 
005b19c0  call esi 
005b19c2  mov edi, eax 
005b19c4  mov ecx, dword ptr [edi] 
005b19c6  push -1 
005b19c8  push edi 
005b19c9  call dword ptr [ecx + 0x94] 
005b19cf  test eax, eax 
005b19d1  jge 0x5b19e5 
005b19d3  push 0x94 
005b19d8  push 0x40d8e0 
005b19dd  push edi 
005b19de  push eax 
005b19df  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b19e5  lea ecx, [ebp - 0x28] 
005b19e8  call dword ptr [0x5ea514] __vbaFreeObj
005b19ee  mov eax, dword ptr [0x5e05d8] 
005b19f3  test eax, eax 
005b19f5  jne 0x5b1a10 
005b19f7  mov ebx, dword ptr [0x5ea460] 
005b19fd  push 0x5e05d8 
005b1a02  push 0x403f60 
005b1a07  call ebx 
005b1a09  mov eax, dword ptr [0x5e05d8] 
005b1a0e  jmp 0x5b1a16 
005b1a10  mov ebx, dword ptr [0x5ea460] 
005b1a16  mov edx, dword ptr [eax] 
005b1a18  push eax 
005b1a19  call dword ptr [edx + 0x304] 
005b1a1f  push eax 
005b1a20  lea eax, [ebp - 0x28] 
005b1a23  push eax 
005b1a24  call esi 
005b1a26  lea edx, [ebp - 0x24] 
005b1a29  mov edi, eax 
005b1a2b  mov ecx, dword ptr [edi] 
005b1a2d  push edx 
005b1a2e  push edi 
005b1a2f  call dword ptr [ecx + 0x1b8] 
005b1a35  test eax, eax 
005b1a37  jge 0x5b1a4b 
005b1a39  push 0x1b8 
005b1a3e  push 0x40d8e0 
005b1a43  push edi 
005b1a44  push eax 
005b1a45  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1a4b  mov eax, dword ptr [ebp - 0x24] 
005b1a4e  push eax 
005b1a4f  push 0x410dec 
005b1a54  call dword ptr [0x5ea3bc] __vbaStrCmp
005b1a5a  mov edi, eax 
005b1a5c  neg edi 
005b1a5e  sbb edi, edi 
005b1a60  inc edi 
005b1a61  lea ecx, [ebp - 0x24] 
005b1a64  neg edi 
005b1a66  call dword ptr [0x5ea510] __vbaFreeStr
005b1a6c  lea ecx, [ebp - 0x28] 
005b1a6f  call dword ptr [0x5ea514] __vbaFreeObj
005b1a75  test di, di 
005b1a78  je 0x5b1bb3 
005b1a7e  mov eax, dword ptr [0x5e05d8] 
005b1a83  test eax, eax 
005b1a85  jne 0x5b1a98 
005b1a87  push 0x5e05d8 
005b1a8c  push 0x403f60 
005b1a91  call ebx 
005b1a93  mov eax, dword ptr [0x5e05d8] 
005b1a98  mov ecx, dword ptr [eax] 
005b1a9a  push eax 
005b1a9b  call dword ptr [ecx + 0x304] 
005b1aa1  push eax 
005b1aa2  lea edx, [ebp - 0x3c] 
005b1aa5  push edx 
005b1aa6  call esi 
005b1aa8  mov ebx, eax 
005b1aaa  mov eax, dword ptr [0x5e05d8] 
005b1aaf  test eax, eax 
005b1ab1  jne 0x5b1ac8 
005b1ab3  push 0x5e05d8 
005b1ab8  push 0x403f60 
005b1abd  call dword ptr [0x5ea460] __vbaNew2
005b1ac3  mov eax, dword ptr [0x5e05d8] 
005b1ac8  mov ecx, dword ptr [eax] 
005b1aca  push 0x40c928 
005b1acf  push 0 
005b1ad1  push 4 
005b1ad3  push eax 
005b1ad4  call dword ptr [ecx + 0x314] 
005b1ada  push eax 
005b1adb  lea edx, [ebp - 0x28] 
005b1ade  push edx 
005b1adf  call esi 
005b1ae1  push eax 
005b1ae2  lea eax, [ebp - 0x4c] 
005b1ae5  push eax 
005b1ae6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b1aec  add esp, 0x10 
005b1aef  push eax 
005b1af0  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b1af6  push eax 
005b1af7  lea ecx, [ebp - 0x2c] 
005b1afa  push ecx 
005b1afb  call esi 
005b1afd  mov edi, eax 
005b1aff  lea eax, [ebp - 0x30] 
005b1b02  push eax 
005b1b03  lea ecx, [ebp - 0x5c] 
005b1b06  push ecx 
005b1b07  mov dword ptr [ebp - 0x54], 1 
005b1b0e  mov dword ptr [ebp - 0x5c], 2 
005b1b15  mov edx, dword ptr [edi] 
005b1b17  push edi 
005b1b18  call dword ptr [edx + 0x24] 
005b1b1b  test eax, eax 
005b1b1d  jge 0x5b1b2e 
005b1b1f  push 0x24 
005b1b21  push 0x40c928 
005b1b26  push edi 
005b1b27  push eax 
005b1b28  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1b2e  mov eax, dword ptr [ebp - 0x30] 
005b1b31  mov edx, dword ptr [eax] 
005b1b33  lea ecx, [ebp - 0x34] 
005b1b36  push ecx 
005b1b37  push eax 
005b1b38  mov edi, eax 
005b1b3a  call dword ptr [edx + 0x34] 
005b1b3d  test eax, eax 
005b1b3f  jge 0x5b1b50 
005b1b41  push 0x34 
005b1b43  push 0x40c970 
005b1b48  push edi 
005b1b49  push eax 
005b1b4a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1b50  mov eax, dword ptr [ebp - 0x34] 
005b1b53  push eax 
005b1b54  lea edx, [ebp - 0x38] 
005b1b57  mov dword ptr [ebp - 0x34], 0 
005b1b5e  mov edi, dword ptr [ebx] 
005b1b60  push edx 
005b1b61  call esi 
005b1b63  push eax 
005b1b64  push ebx 
005b1b65  call dword ptr [edi + 0x64] 
005b1b68  test eax, eax 
005b1b6a  jge 0x5b1b7b 
005b1b6c  push 0x64 
005b1b6e  push 0x40d8e0 
005b1b73  push ebx 
005b1b74  push eax 
005b1b75  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1b7b  lea eax, [ebp - 0x3c] 
005b1b7e  push eax 
005b1b7f  lea ecx, [ebp - 0x38] 
005b1b82  push ecx 
005b1b83  lea edx, [ebp - 0x30] 
005b1b86  push edx 
005b1b87  lea eax, [ebp - 0x2c] 
005b1b8a  push eax 
005b1b8b  lea ecx, [ebp - 0x28] 
005b1b8e  push ecx 
005b1b8f  push 5 
005b1b91  call dword ptr [0x5ea300] __vbaFreeObjList
005b1b97  add esp, 0x18 
005b1b9a  lea edx, [ebp - 0x5c] 
005b1b9d  push edx 
005b1b9e  lea eax, [ebp - 0x4c] 
005b1ba1  push eax 
005b1ba2  push 2 
005b1ba4  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b1baa  mov ebx, dword ptr [0x5ea460] 
005b1bb0  add esp, 0xc 
005b1bb3  mov eax, dword ptr [0x5e05d8] 
005b1bb8  test eax, eax 
005b1bba  jne 0x5b1bcd 
005b1bbc  push 0x5e05d8 
005b1bc1  push 0x403f60 
005b1bc6  call ebx 
005b1bc8  mov eax, dword ptr [0x5e05d8] 
005b1bcd  mov ecx, dword ptr [eax] 
005b1bcf  push eax 
005b1bd0  call dword ptr [ecx + 0x304] 
005b1bd6  push eax 
005b1bd7  lea edx, [ebp - 0x28] 
005b1bda  push edx 
005b1bdb  call esi 
005b1bdd  lea ecx, [ebp - 0x24] 
005b1be0  mov edi, eax 
005b1be2  mov eax, dword ptr [edi] 
005b1be4  push ecx 
005b1be5  push edi 
005b1be6  call dword ptr [eax + 0x1b8] 
005b1bec  test eax, eax 
005b1bee  jge 0x5b1c02 
005b1bf0  push 0x1b8 
005b1bf5  push 0x40d8e0 
005b1bfa  push edi 
005b1bfb  push eax 
005b1bfc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1c02  mov edx, dword ptr [ebp - 0x24] 
005b1c05  push edx 
005b1c06  push 0x411004 
005b1c0b  call dword ptr [0x5ea3bc] __vbaStrCmp
005b1c11  mov edi, eax 
005b1c13  neg edi 
005b1c15  sbb edi, edi 
005b1c17  inc edi 
005b1c18  lea ecx, [ebp - 0x24] 
005b1c1b  neg edi 
005b1c1d  call dword ptr [0x5ea510] __vbaFreeStr
005b1c23  lea ecx, [ebp - 0x28] 
005b1c26  call dword ptr [0x5ea514] __vbaFreeObj
005b1c2c  test di, di 
005b1c2f  je 0x5b207c 
005b1c35  mov eax, dword ptr [0x5e05d8] 
005b1c3a  test eax, eax 
005b1c3c  jne 0x5b1c4f 
005b1c3e  push 0x5e05d8 
005b1c43  push 0x403f60 
005b1c48  call ebx 
005b1c4a  mov eax, dword ptr [0x5e05d8] 
005b1c4f  mov ecx, dword ptr [eax] 
005b1c51  push eax 
005b1c52  call dword ptr [ecx + 0x304] 
005b1c58  push eax 
005b1c59  lea edx, [ebp - 0x3c] 
005b1c5c  push edx 
005b1c5d  call esi 
005b1c5f  mov ebx, eax 
005b1c61  mov eax, dword ptr [0x5e05d8] 
005b1c66  test eax, eax 
005b1c68  jne 0x5b1c7f 
005b1c6a  push 0x5e05d8 
005b1c6f  push 0x403f60 
005b1c74  call dword ptr [0x5ea460] __vbaNew2
005b1c7a  mov eax, dword ptr [0x5e05d8] 
005b1c7f  mov ecx, dword ptr [eax] 
005b1c81  push 0x40c928 
005b1c86  push 0 
005b1c88  push 4 
005b1c8a  push eax 
005b1c8b  call dword ptr [ecx + 0x314] 
005b1c91  push eax 
005b1c92  lea edx, [ebp - 0x28] 
005b1c95  push edx 
005b1c96  call esi 
005b1c98  push eax 
005b1c99  lea eax, [ebp - 0x4c] 
005b1c9c  push eax 
005b1c9d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b1ca3  add esp, 0x10 
005b1ca6  push eax 
005b1ca7  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b1cad  push eax 
005b1cae  lea ecx, [ebp - 0x2c] 
005b1cb1  push ecx 
005b1cb2  call esi 
005b1cb4  mov edi, eax 
005b1cb6  mov eax, 2 
005b1cbb  mov dword ptr [ebp - 0x54], eax 
005b1cbe  mov dword ptr [ebp - 0x5c], eax 
005b1cc1  mov edx, dword ptr [edi] 
005b1cc3  lea eax, [ebp - 0x30] 
005b1cc6  push eax 
005b1cc7  lea ecx, [ebp - 0x5c] 
005b1cca  push ecx 
005b1ccb  push edi 
005b1ccc  call dword ptr [edx + 0x24] 
005b1ccf  test eax, eax 
005b1cd1  jge 0x5b1ce2 
005b1cd3  push 0x24 
005b1cd5  push 0x40c928 
005b1cda  push edi 
005b1cdb  push eax 
005b1cdc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1ce2  mov eax, dword ptr [ebp - 0x30] 
005b1ce5  mov edx, dword ptr [eax] 
005b1ce7  lea ecx, [ebp - 0x34] 
005b1cea  push ecx 
005b1ceb  push eax 
005b1cec  mov edi, eax 
005b1cee  call dword ptr [edx + 0x34] 
005b1cf1  test eax, eax 
005b1cf3  jge 0x5b1d04 
005b1cf5  push 0x34 
005b1cf7  push 0x40c970 
005b1cfc  push edi 
005b1cfd  push eax 
005b1cfe  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1d04  mov eax, dword ptr [ebp - 0x34] 
005b1d07  push eax 
005b1d08  lea edx, [ebp - 0x38] 
005b1d0b  mov dword ptr [ebp - 0x34], 0 
005b1d12  mov edi, dword ptr [ebx] 
005b1d14  push edx 
005b1d15  call esi 
005b1d17  push eax 
005b1d18  push ebx 
005b1d19  call dword ptr [edi + 0x64] 
005b1d1c  test eax, eax 
005b1d1e  jge 0x5b1d2f 
005b1d20  push 0x64 
005b1d22  push 0x40d8e0 
005b1d27  push ebx 
005b1d28  push eax 
005b1d29  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1d2f  lea eax, [ebp - 0x3c] 
005b1d32  push eax 
005b1d33  lea ecx, [ebp - 0x38] 
005b1d36  push ecx 
005b1d37  lea edx, [ebp - 0x30] 
005b1d3a  push edx 
005b1d3b  lea eax, [ebp - 0x2c] 
005b1d3e  push eax 
005b1d3f  lea ecx, [ebp - 0x28] 
005b1d42  push ecx 
005b1d43  push 5 
005b1d45  call dword ptr [0x5ea300] __vbaFreeObjList
005b1d4b  add esp, 0x18 
005b1d4e  lea edx, [ebp - 0x5c] 
005b1d51  push edx 
005b1d52  lea eax, [ebp - 0x4c] 
005b1d55  push eax 
005b1d56  jmp 0x5b2071 
005b1d5b  test eax, eax 
005b1d5d  jne 0x5b1d74 
005b1d5f  push 0x5e05d8 
005b1d64  push 0x403f60 
005b1d69  call dword ptr [0x5ea460] __vbaNew2
005b1d6f  mov eax, dword ptr [0x5e05d8] 
005b1d74  mov ecx, dword ptr [eax] 
005b1d76  push eax 
005b1d77  call dword ptr [ecx + 0x304] 
005b1d7d  push eax 
005b1d7e  lea edx, [ebp - 0x28] 
005b1d81  push edx 
005b1d82  call esi 
005b1d84  mov edi, eax 
005b1d86  mov eax, dword ptr [edi] 
005b1d88  push 0 
005b1d8a  push edi 
005b1d8b  call dword ptr [eax + 0x94] 
005b1d91  test eax, eax 
005b1d93  jge 0x5b1da7 
005b1d95  push 0x94 
005b1d9a  push 0x40d8e0 
005b1d9f  push edi 
005b1da0  push eax 
005b1da1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1da7  lea ecx, [ebp - 0x28] 
005b1daa  call dword ptr [0x5ea514] __vbaFreeObj
005b1db0  mov eax, dword ptr [0x5e05d8] 
005b1db5  test eax, eax 
005b1db7  jne 0x5b1dd2 
005b1db9  mov ebx, dword ptr [0x5ea460] 
005b1dbf  push 0x5e05d8 
005b1dc4  push 0x403f60 
005b1dc9  call ebx 
005b1dcb  mov eax, dword ptr [0x5e05d8] 
005b1dd0  jmp 0x5b1dd8 
005b1dd2  mov ebx, dword ptr [0x5ea460] 
005b1dd8  mov ecx, dword ptr [eax] 
005b1dda  push eax 
005b1ddb  call dword ptr [ecx + 0x304] 
005b1de1  push eax 
005b1de2  lea edx, [ebp - 0x28] 
005b1de5  push edx 
005b1de6  call esi 
005b1de8  lea ecx, [ebp - 0x24] 
005b1deb  mov edi, eax 
005b1ded  mov eax, dword ptr [edi] 
005b1def  push ecx 
005b1df0  push edi 
005b1df1  call dword ptr [eax + 0x1b8] 
005b1df7  test eax, eax 
005b1df9  jge 0x5b1e0d 
005b1dfb  push 0x1b8 
005b1e00  push 0x40d8e0 
005b1e05  push edi 
005b1e06  push eax 
005b1e07  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1e0d  mov edx, dword ptr [ebp - 0x24] 
005b1e10  push edx 
005b1e11  push 0x410dec 
005b1e16  call dword ptr [0x5ea3bc] __vbaStrCmp
005b1e1c  mov edi, eax 
005b1e1e  neg edi 
005b1e20  sbb edi, edi 
005b1e22  inc edi 
005b1e23  lea ecx, [ebp - 0x24] 
005b1e26  neg edi 
005b1e28  call dword ptr [0x5ea510] __vbaFreeStr
005b1e2e  lea ecx, [ebp - 0x28] 
005b1e31  call dword ptr [0x5ea514] __vbaFreeObj
005b1e37  test di, di 
005b1e3a  je 0x5b1f20 
005b1e40  mov eax, dword ptr [0x5e05d8] 
005b1e45  test eax, eax 
005b1e47  jne 0x5b1e5a 
005b1e49  push 0x5e05d8 
005b1e4e  push 0x403f60 
005b1e53  call ebx 
005b1e55  mov eax, dword ptr [0x5e05d8] 
005b1e5a  mov ecx, dword ptr [eax] 
005b1e5c  push eax 
005b1e5d  call dword ptr [ecx + 0x304] 
005b1e63  push eax 
005b1e64  lea edx, [ebp - 0x2c] 
005b1e67  push edx 
005b1e68  call esi 
005b1e6a  push 0x41138c 
005b1e6f  push 0 
005b1e71  push 0x412268 
005b1e76  sub esp, 0x10 
005b1e79  mov edx, esp 
005b1e7b  mov ecx, 2 
005b1e80  mov dword ptr [edx], ecx 
005b1e82  mov ecx, dword ptr [ebp - 0x78] 
005b1e85  mov edi, eax 
005b1e87  mov ebx, dword ptr [edi] 
005b1e89  mov dword ptr [edx + 4], ecx 
005b1e8c  push 1 
005b1e8e  mov eax, 3 
005b1e93  mov dword ptr [edx + 8], eax 
005b1e96  mov eax, dword ptr [ebp - 0x70] 
005b1e99  push 0x412250 
005b1e9e  lea ecx, [ebp - 0x20] 
005b1ea1  push ecx 
005b1ea2  mov dword ptr [edx + 0xc], eax 
005b1ea5  call dword ptr [0x5ea3c4] __vbaObjVar
005b1eab  push eax 
005b1eac  lea edx, [ebp - 0x5c] 
005b1eaf  push edx 
005b1eb0  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005b1eb6  add esp, 0x20 
005b1eb9  push eax 
005b1eba  call dword ptr [0x5ea3c4] __vbaObjVar
005b1ec0  push eax 
005b1ec1  lea eax, [ebp - 0x6c] 
005b1ec4  push eax 
005b1ec5  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005b1ecb  add esp, 0x10 
005b1ece  push eax 
005b1ecf  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b1ed5  push eax 
005b1ed6  lea ecx, [ebp - 0x28] 
005b1ed9  push ecx 
005b1eda  call esi 
005b1edc  push eax 
005b1edd  push edi 
005b1ede  call dword ptr [ebx + 0x64] 
005b1ee1  test eax, eax 
005b1ee3  jge 0x5b1ef4 
005b1ee5  push 0x64 
005b1ee7  push 0x40d8e0 
005b1eec  push edi 
005b1eed  push eax 
005b1eee  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1ef4  lea edx, [ebp - 0x2c] 
005b1ef7  push edx 
005b1ef8  lea eax, [ebp - 0x28] 
005b1efb  push eax 
005b1efc  push 2 
005b1efe  call dword ptr [0x5ea300] __vbaFreeObjList
005b1f04  add esp, 0xc 
005b1f07  lea ecx, [ebp - 0x6c] 
005b1f0a  push ecx 
005b1f0b  lea edx, [ebp - 0x5c] 
005b1f0e  push edx 
005b1f0f  push 2 
005b1f11  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b1f17  mov ebx, dword ptr [0x5ea460] 
005b1f1d  add esp, 0xc 
005b1f20  mov eax, dword ptr [0x5e05d8] 
005b1f25  test eax, eax 
005b1f27  jne 0x5b1f3a 
005b1f29  push 0x5e05d8 
005b1f2e  push 0x403f60 
005b1f33  call ebx 
005b1f35  mov eax, dword ptr [0x5e05d8] 
005b1f3a  mov ecx, dword ptr [eax] 
005b1f3c  push eax 
005b1f3d  call dword ptr [ecx + 0x304] 
005b1f43  push eax 
005b1f44  lea edx, [ebp - 0x28] 
005b1f47  push edx 
005b1f48  call esi 
005b1f4a  lea ecx, [ebp - 0x24] 
005b1f4d  mov edi, eax 
005b1f4f  mov eax, dword ptr [edi] 
005b1f51  push ecx 
005b1f52  push edi 
005b1f53  call dword ptr [eax + 0x1b8] 
005b1f59  test eax, eax 
005b1f5b  jge 0x5b1f6f 
005b1f5d  push 0x1b8 
005b1f62  push 0x40d8e0 
005b1f67  push edi 
005b1f68  push eax 
005b1f69  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b1f6f  mov edx, dword ptr [ebp - 0x24] 
005b1f72  push edx 
005b1f73  push 0x411004 
005b1f78  call dword ptr [0x5ea3bc] __vbaStrCmp
005b1f7e  mov edi, eax 
005b1f80  neg edi 
005b1f82  sbb edi, edi 
005b1f84  inc edi 
005b1f85  lea ecx, [ebp - 0x24] 
005b1f88  neg edi 
005b1f8a  call dword ptr [0x5ea510] __vbaFreeStr
005b1f90  lea ecx, [ebp - 0x28] 
005b1f93  call dword ptr [0x5ea514] __vbaFreeObj
005b1f99  test di, di 
005b1f9c  je 0x5b207c 
005b1fa2  mov eax, dword ptr [0x5e05d8] 
005b1fa7  test eax, eax 
005b1fa9  jne 0x5b1fbc 
005b1fab  push 0x5e05d8 
005b1fb0  push 0x403f60 
005b1fb5  call ebx 
005b1fb7  mov eax, dword ptr [0x5e05d8] 
005b1fbc  mov ecx, dword ptr [eax] 
005b1fbe  push eax 
005b1fbf  call dword ptr [ecx + 0x304] 
005b1fc5  push eax 
005b1fc6  lea edx, [ebp - 0x2c] 
005b1fc9  push edx 
005b1fca  call esi 
005b1fcc  push 0x41138c 
005b1fd1  push 0 
005b1fd3  push 0x412268 
005b1fd8  sub esp, 0x10 
005b1fdb  mov edx, esp 
005b1fdd  mov ecx, 2 
005b1fe2  mov dword ptr [edx], ecx 
005b1fe4  mov ecx, dword ptr [ebp - 0x78] 
005b1fe7  mov edi, eax 
005b1fe9  mov ebx, dword ptr [edi] 
005b1feb  mov dword ptr [edx + 4], ecx 
005b1fee  push 1 
005b1ff0  mov eax, 4 
005b1ff5  mov dword ptr [edx + 8], eax 
005b1ff8  mov eax, dword ptr [ebp - 0x70] 
005b1ffb  push 0x412250 
005b2000  lea ecx, [ebp - 0x20] 
005b2003  push ecx 
005b2004  mov dword ptr [edx + 0xc], eax 
005b2007  call dword ptr [0x5ea3c4] __vbaObjVar
005b200d  push eax 
005b200e  lea edx, [ebp - 0x5c] 
005b2011  push edx 
005b2012  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005b2018  add esp, 0x20 
005b201b  push eax 
005b201c  call dword ptr [0x5ea3c4] __vbaObjVar
005b2022  push eax 
005b2023  lea eax, [ebp - 0x6c] 
005b2026  push eax 
005b2027  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005b202d  add esp, 0x10 
005b2030  push eax 
005b2031  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b2037  push eax 
005b2038  lea ecx, [ebp - 0x28] 
005b203b  push ecx 
005b203c  call esi 
005b203e  push eax 
005b203f  push edi 
005b2040  call dword ptr [ebx + 0x64] 
005b2043  test eax, eax 
005b2045  jge 0x5b2056 
005b2047  push 0x64 
005b2049  push 0x40d8e0 
005b204e  push edi 
005b204f  push eax 
005b2050  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b2056  lea edx, [ebp - 0x2c] 
005b2059  push edx 
005b205a  lea eax, [ebp - 0x28] 
005b205d  push eax 
005b205e  push 2 
005b2060  call dword ptr [0x5ea300] __vbaFreeObjList
005b2066  add esp, 0xc 
005b2069  lea ecx, [ebp - 0x6c] 
005b206c  push ecx 
005b206d  lea edx, [ebp - 0x5c] 
005b2070  push edx 
005b2071  push 2 
005b2073  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b2079  add esp, 0xc 
005b207c  push 0x5b20d1 
005b2081  jmp 0x5b20c7 
005b2083  lea ecx, [ebp - 0x24] 
005b2086  call dword ptr [0x5ea510] __vbaFreeStr
005b208c  lea eax, [ebp - 0x3c] 
005b208f  push eax 
005b2090  lea ecx, [ebp - 0x38] 
005b2093  push ecx 
005b2094  lea edx, [ebp - 0x34] 
005b2097  push edx 
005b2098  lea eax, [ebp - 0x30] 
005b209b  push eax 
005b209c  lea ecx, [ebp - 0x2c] 
005b209f  push ecx 
005b20a0  lea edx, [ebp - 0x28] 
005b20a3  push edx 
005b20a4  push 6 
005b20a6  call dword ptr [0x5ea300] __vbaFreeObjList
005b20ac  add esp, 0x1c 
005b20af  lea eax, [ebp - 0x6c] 
005b20b2  push eax 
005b20b3  lea ecx, [ebp - 0x5c] 
005b20b6  push ecx 
005b20b7  lea edx, [ebp - 0x4c] 
005b20ba  push edx 
005b20bb  push 3 
005b20bd  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b20c3  add esp, 0x10 
005b20c6  ret  
005b20c7  lea ecx, [ebp - 0x20] 
005b20ca  jmp dword ptr [0x5ea2d8] __vbaFreeVar
005b20d0  ret  
005b20d1  mov ecx, dword ptr [ebp - 0x10] 
005b20d4  pop edi 
005b20d5  pop esi 
005b20d6  mov dword ptr fs:[0], ecx 
005b20dd  pop ebx 
005b20de  mov esp, ebp 
005b20e0  pop ebp 
005b20e1  ret 8 
005b20e4  nop  
005b20e5  nop  
005b20e6  nop  
005b20e7  nop  
005b20e8  nop  
005b20e9  nop  
005b20ea  nop  
005b20eb  nop  
005b20ec  nop  
005b20ed  nop  
005b20ee  nop  
005b20ef  nop  
