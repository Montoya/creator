00577aa0  push ebp 
00577aa1  mov ebp, esp 
00577aa3  sub esp, 0xc 
00577aa6  push 0x402376 
00577aab  mov eax, dword ptr fs:[0] 
00577ab1  push eax 
00577ab2  mov dword ptr fs:[0], esp 
00577ab9  sub esp, 0x10c 
00577abf  push ebx 
00577ac0  push esi 
00577ac1  mov esi, dword ptr [ebp + 8] 
00577ac4  push edi 
00577ac5  mov eax, esi 
00577ac7  and esi, 0xfffffffe 
00577aca  mov ecx, dword ptr [esi] 
00577acc  mov dword ptr [ebp - 0xc], esp 
00577acf  and eax, 1 
00577ad2  mov dword ptr [ebp - 8], 0x4015c0 
00577ad9  push esi 
00577ada  mov dword ptr [ebp - 4], eax 
00577add  mov dword ptr [ebp + 8], esi 
00577ae0  call dword ptr [ecx + 4] 
00577ae3  xor ebx, ebx 
00577ae5  push 0x5e017c 
00577aea  lea edx, [ebp - 0x64] 
00577aed  mov dword ptr [ebp - 0x64], ebx 
00577af0  push edx 
00577af1  mov dword ptr [ebp - 0x18], ebx 
00577af4  mov dword ptr [ebp - 0x1c], ebx 
00577af7  mov dword ptr [ebp - 0x20], ebx 
00577afa  mov dword ptr [ebp - 0x24], ebx 
00577afd  mov dword ptr [ebp - 0x28], ebx 
00577b00  mov dword ptr [ebp - 0x2c], ebx 
00577b03  mov dword ptr [ebp - 0x30], ebx 
00577b06  mov dword ptr [ebp - 0x34], ebx 
00577b09  mov dword ptr [ebp - 0x44], ebx 
00577b0c  mov dword ptr [ebp - 0x54], ebx 
00577b0f  mov dword ptr [ebp - 0x74], ebx 
00577b12  mov dword ptr [ebp - 0x78], ebx 
00577b15  mov dword ptr [ebp - 0x5c], 1 
00577b1c  mov dword ptr [ebp - 0x64], 0x8002 
00577b23  call dword ptr [0x5ea3c0] __vbaVarTstEq
00577b29  test ax, ax 
00577b2c  je 0x577bb7 
00577b32  mov eax, dword ptr [ebp + 0xc] 
00577b35  movsx eax, word ptr [eax] 
00577b38  sub eax, ebx 
00577b3a  je 0x577b92 
00577b3c  sub eax, 2 
00577b3f  je 0x577b6d 
00577b41  dec eax 
00577b42  jne 0x5794e6 
00577b48  mov edx, 0x40f4f0 
00577b4d  lea ecx, [ebp - 0x18] 
00577b50  call dword ptr [0x5ea474] __vbaStrCopy
00577b56  lea ecx, [ebp - 0x18] 
00577b59  push ecx 
00577b5a  call 0x5b0550 
00577b5f  lea ecx, [ebp - 0x18] 
00577b62  call dword ptr [0x5ea510] __vbaFreeStr
00577b68  jmp 0x5794e6 
00577b6d  mov edx, 0x40f4e0 
00577b72  lea ecx, [ebp - 0x18] 
00577b75  call dword ptr [0x5ea474] __vbaStrCopy
00577b7b  lea edx, [ebp - 0x18] 
00577b7e  push edx 
00577b7f  call 0x5b0550 
00577b84  lea ecx, [ebp - 0x18] 
00577b87  call dword ptr [0x5ea510] __vbaFreeStr
00577b8d  jmp 0x5794e6 
00577b92  mov edx, 0x40f4d0 
00577b97  lea ecx, [ebp - 0x18] 
00577b9a  call dword ptr [0x5ea474] __vbaStrCopy
00577ba0  lea eax, [ebp - 0x18] 
00577ba3  push eax 
00577ba4  call 0x5b0550 
00577ba9  lea ecx, [ebp - 0x18] 
00577bac  call dword ptr [0x5ea510] __vbaFreeStr
00577bb2  jmp 0x5794e6 
00577bb7  cmp word ptr [esi + 0x90], bx 
00577bbe  jne 0x577c18 
00577bc0  cmp dword ptr [0x5e0574], ebx 
00577bc6  jne 0x577bd8 
00577bc8  push 0x5e0574 
00577bcd  push 0x402f1c 
00577bd2  call dword ptr [0x5ea460] __vbaNew2
00577bd8  mov edi, dword ptr [0x5e0574] 
00577bde  mov edx, 0x5e0438 
00577be3  lea ecx, [ebp - 0x44] 
00577be6  call dword ptr [0x5ea4d0] __vbaVarCopy
00577bec  mov ecx, dword ptr [edi] 
00577bee  lea edx, [ebp - 0x44] 
00577bf1  push edx 
00577bf2  push edi 
00577bf3  call dword ptr [ecx + 0x6fc] 
00577bf9  cmp eax, ebx 
00577bfb  jge 0x577c0f 
00577bfd  push 0x6fc 
00577c02  push 0x40cbb8 
00577c07  push edi 
00577c08  push eax 
00577c09  call dword ptr [0x5ea324] __vbaHresultCheckObj
00577c0f  lea ecx, [ebp - 0x44] 
00577c12  call dword ptr [0x5ea2d8] __vbaFreeVar
00577c18  mov eax, dword ptr [ebp + 0xc] 
00577c1b  movsx eax, word ptr [eax] 
00577c1e  cmp eax, 3 
00577c21  mov edi, dword ptr [0x5ea324] 
00577c27  ja 0x5794e6 
00577c2d  jmp dword ptr [eax*4 + 0x579554] 
00577c34  mov ecx, dword ptr [esi] 
00577c36  push esi 
00577c37  call dword ptr [ecx + 0x2fc] 
00577c3d  mov edi, dword ptr [0x5ea358] 
00577c43  push eax 
00577c44  lea edx, [ebp - 0x1c] 
00577c47  push edx 
00577c48  call edi 
00577c4a  mov ecx, dword ptr [eax] 
00577c4c  push -1 
00577c4e  push eax 
00577c4f  mov dword ptr [ebp - 0x7c], eax 
00577c52  call dword ptr [ecx + 0x9c] 
00577c58  cmp eax, ebx 
00577c5a  jge 0x577c71 
00577c5c  mov edx, dword ptr [ebp - 0x7c] 
00577c5f  push 0x9c 
00577c64  push 0x40d8e0 
00577c69  push edx 
00577c6a  push eax 
00577c6b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00577c71  lea ecx, [ebp - 0x1c] 
00577c74  call dword ptr [0x5ea514] __vbaFreeObj
00577c7a  mov eax, dword ptr [esi] 
00577c7c  push esi 
00577c7d  call dword ptr [eax + 0x308] 
00577c83  push eax 
00577c84  lea ecx, [ebp - 0x1c] 
00577c87  push ecx 
00577c88  call edi 
00577c8a  mov ebx, eax 
00577c8c  mov edx, dword ptr [ebx] 
00577c8e  push 0 
00577c90  push ebx 
00577c91  call dword ptr [edx + 0x9c] 
00577c97  test eax, eax 
00577c99  jge 0x577cad 
00577c9b  push 0x9c 
00577ca0  push 0x40d8e0 
00577ca5  push ebx 
00577ca6  push eax 
00577ca7  call dword ptr [0x5ea324] __vbaHresultCheckObj
00577cad  lea ecx, [ebp - 0x1c] 
00577cb0  call dword ptr [0x5ea514] __vbaFreeObj
00577cb6  mov eax, dword ptr [esi] 
00577cb8  push esi 
00577cb9  call dword ptr [eax + 0x32c] 
00577cbf  push eax 
00577cc0  lea ecx, [ebp - 0x30] 
00577cc3  push ecx 
00577cc4  call edi 
00577cc6  mov edx, dword ptr [esi] 
00577cc8  push 0x40c928 
00577ccd  push 0 
00577ccf  push 4 
00577cd1  push esi 
00577cd2  mov dword ptr [ebp - 0x8c], eax 
00577cd8  call dword ptr [edx + 0x344] 
00577cde  push eax 
00577cdf  lea eax, [ebp - 0x1c] 
00577ce2  push eax 
00577ce3  call edi 
00577ce5  push eax 
00577ce6  lea ecx, [ebp - 0x44] 
00577ce9  push ecx 
00577cea  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00577cf0  add esp, 0x10 
00577cf3  push eax 
00577cf4  call dword ptr [0x5ea3d4] __vbaCastObjVar
00577cfa  push eax 
00577cfb  lea edx, [ebp - 0x20] 
00577cfe  push edx 
00577cff  call edi 
00577d01  mov ebx, eax 
00577d03  lea ecx, [ebp - 0x24] 
00577d06  push ecx 
00577d07  mov eax, 2 
00577d0c  lea edx, [ebp - 0x54] 
00577d0f  push edx 
00577d10  mov dword ptr [ebp - 0x4c], eax 
00577d13  mov dword ptr [ebp - 0x54], eax 
00577d16  mov eax, dword ptr [ebx] 
00577d18  push ebx 
00577d19  call dword ptr [eax + 0x24] 
00577d1c  test eax, eax 
00577d1e  jge 0x577d2f 
00577d20  push 0x24 
00577d22  push 0x40c928 
00577d27  push ebx 
00577d28  push eax 
00577d29  call dword ptr [0x5ea324] __vbaHresultCheckObj
00577d2f  mov eax, dword ptr [ebp - 0x24] 
00577d32  mov ecx, dword ptr [eax] 
00577d34  lea edx, [ebp - 0x28] 
00577d37  push edx 
00577d38  push eax 
00577d39  mov ebx, eax 
00577d3b  call dword ptr [ecx + 0x34] 
00577d3e  test eax, eax 
00577d40  jge 0x577d51 
00577d42  push 0x34 
00577d44  push 0x40c970 
00577d49  push ebx 
00577d4a  push eax 
00577d4b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00577d51  mov eax, dword ptr [ebp - 0x28] 
00577d54  mov ecx, dword ptr [ebp - 0x8c] 
00577d5a  push eax 
00577d5b  lea edx, [ebp - 0x2c] 
00577d5e  mov dword ptr [ebp - 0x28], 0 
00577d65  mov ebx, dword ptr [ecx] 
00577d67  push edx 
00577d68  call edi 
00577d6a  push eax 
00577d6b  mov dword ptr [ebp - 0xec], ebx 
00577d71  mov ebx, dword ptr [ebp - 0x8c] 
00577d77  mov eax, dword ptr [ebp - 0xec] 
00577d7d  push ebx 
00577d7e  call dword ptr [eax + 0x5c] 
00577d81  test eax, eax 
00577d83  jge 0x577d94 
00577d85  push 0x5c 
00577d87  push 0x40c980 
00577d8c  push ebx 
00577d8d  push eax 
00577d8e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00577d94  lea ecx, [ebp - 0x30] 
00577d97  push ecx 
00577d98  lea edx, [ebp - 0x2c] 
00577d9b  push edx 
00577d9c  lea eax, [ebp - 0x24] 
00577d9f  push eax 
00577da0  lea ecx, [ebp - 0x20] 
00577da3  push ecx 
00577da4  lea edx, [ebp - 0x1c] 
00577da7  push edx 
00577da8  push 5 
00577daa  call dword ptr [0x5ea300] __vbaFreeObjList
00577db0  add esp, 0x18 
00577db3  lea eax, [ebp - 0x54] 
00577db6  push eax 
00577db7  lea ecx, [ebp - 0x44] 
00577dba  push ecx 
00577dbb  push 2 
00577dbd  call dword ptr [0x5ea2f0] __vbaFreeVarList
00577dc3  mov edx, dword ptr [esi] 
00577dc5  add esp, 0xc 
00577dc8  push esi 
00577dc9  call dword ptr [edx + 0x328] 
00577dcf  push eax 
00577dd0  lea eax, [ebp - 0x30] 
00577dd3  push eax 
00577dd4  call edi 
00577dd6  mov ecx, dword ptr [esi] 
00577dd8  push 0x40c928 
00577ddd  push 0 
00577ddf  push 4 
00577de1  push esi 
00577de2  mov dword ptr [ebp - 0x8c], eax 
00577de8  call dword ptr [ecx + 0x344] 
00577dee  push eax 
00577def  lea edx, [ebp - 0x1c] 
00577df2  push edx 
00577df3  call edi 
00577df5  push eax 
00577df6  lea eax, [ebp - 0x44] 
00577df9  push eax 
00577dfa  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00577e00  add esp, 0x10 
00577e03  push eax 
00577e04  call dword ptr [0x5ea3d4] __vbaCastObjVar
00577e0a  push eax 
00577e0b  lea ecx, [ebp - 0x20] 
00577e0e  push ecx 
00577e0f  call edi 
00577e11  mov ebx, eax 
00577e13  lea eax, [ebp - 0x24] 
00577e16  push eax 
00577e17  lea ecx, [ebp - 0x54] 
00577e1a  push ecx 
00577e1b  mov dword ptr [ebp - 0x4c], 1 
00577e22  mov dword ptr [ebp - 0x54], 2 
00577e29  mov edx, dword ptr [ebx] 
00577e2b  push ebx 
00577e2c  call dword ptr [edx + 0x24] 
00577e2f  test eax, eax 
00577e31  jge 0x577e42 
00577e33  push 0x24 
00577e35  push 0x40c928 
00577e3a  push ebx 
00577e3b  push eax 
00577e3c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00577e42  mov eax, dword ptr [ebp - 0x24] 
00577e45  mov edx, dword ptr [eax] 
00577e47  lea ecx, [ebp - 0x28] 
00577e4a  push ecx 
00577e4b  push eax 
00577e4c  mov ebx, eax 
00577e4e  call dword ptr [edx + 0x34] 
00577e51  test eax, eax 
00577e53  jge 0x577e64 
00577e55  push 0x34 
00577e57  push 0x40c970 
00577e5c  push ebx 
00577e5d  push eax 
00577e5e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00577e64  mov eax, dword ptr [ebp - 0x28] 
00577e67  mov edx, dword ptr [ebp - 0x8c] 
00577e6d  push eax 
00577e6e  lea eax, [ebp - 0x2c] 
00577e71  mov dword ptr [ebp - 0x28], 0 
00577e78  mov ebx, dword ptr [edx] 
00577e7a  push eax 
00577e7b  call edi 
00577e7d  mov dword ptr [ebp - 0xf0], ebx 
00577e83  mov ebx, dword ptr [ebp - 0x8c] 
00577e89  mov ecx, dword ptr [ebp - 0xf0] 
00577e8f  push eax 
00577e90  push ebx 
00577e91  call dword ptr [ecx + 0x5c] 
00577e94  test eax, eax 
00577e96  jge 0x577ea7 
00577e98  push 0x5c 
00577e9a  push 0x40c980 
00577e9f  push ebx 
00577ea0  push eax 
00577ea1  call dword ptr [0x5ea324] __vbaHresultCheckObj
00577ea7  lea edx, [ebp - 0x30] 
00577eaa  push edx 
00577eab  lea eax, [ebp - 0x2c] 
00577eae  push eax 
00577eaf  lea ecx, [ebp - 0x24] 
00577eb2  push ecx 
00577eb3  lea edx, [ebp - 0x20] 
00577eb6  push edx 
00577eb7  lea eax, [ebp - 0x1c] 
00577eba  push eax 
00577ebb  push 5 
00577ebd  call dword ptr [0x5ea300] __vbaFreeObjList
00577ec3  add esp, 0x18 
00577ec6  lea ecx, [ebp - 0x54] 
00577ec9  push ecx 
00577eca  lea edx, [ebp - 0x44] 
00577ecd  push edx 
00577ece  push 2 
00577ed0  call dword ptr [0x5ea2f0] __vbaFreeVarList
00577ed6  mov eax, dword ptr [esi] 
00577ed8  add esp, 0xc 
00577edb  push esi 
00577edc  call dword ptr [eax + 0x320] 
00577ee2  push eax 
00577ee3  lea ecx, [ebp - 0x30] 
00577ee6  push ecx 
00577ee7  call edi 
00577ee9  mov edx, dword ptr [esi] 
00577eeb  push 0x40c928 
00577ef0  push 0 
00577ef2  push 4 
00577ef4  push esi 
00577ef5  mov dword ptr [ebp - 0x8c], eax 
00577efb  call dword ptr [edx + 0x344] 
00577f01  push eax 
00577f02  lea eax, [ebp - 0x1c] 
00577f05  push eax 
00577f06  call edi 
00577f08  push eax 
00577f09  lea ecx, [ebp - 0x44] 
00577f0c  push ecx 
00577f0d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00577f13  add esp, 0x10 
00577f16  push eax 
00577f17  call dword ptr [0x5ea3d4] __vbaCastObjVar
00577f1d  push eax 
00577f1e  lea edx, [ebp - 0x20] 
00577f21  push edx 
00577f22  call edi 
00577f24  lea ecx, [ebp - 0x24] 
00577f27  push ecx 
00577f28  lea edx, [ebp - 0x54] 
00577f2b  mov ebx, eax 
00577f2d  push edx 
00577f2e  mov dword ptr [ebp - 0x4c], 1 
00577f35  mov dword ptr [ebp - 0x54], 2 
00577f3c  mov eax, dword ptr [ebx] 
00577f3e  push ebx 
00577f3f  call dword ptr [eax + 0x24] 
00577f42  test eax, eax 
00577f44  jge 0x577f55 
00577f46  push 0x24 
00577f48  push 0x40c928 
00577f4d  push ebx 
00577f4e  push eax 
00577f4f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00577f55  mov eax, dword ptr [ebp - 0x24] 
00577f58  mov ecx, dword ptr [eax] 
00577f5a  lea edx, [ebp - 0x28] 
00577f5d  push edx 
00577f5e  push eax 
00577f5f  mov ebx, eax 
00577f61  call dword ptr [ecx + 0x34] 
00577f64  test eax, eax 
00577f66  jge 0x577f77 
00577f68  push 0x34 
00577f6a  push 0x40c970 
00577f6f  push ebx 
00577f70  push eax 
00577f71  call dword ptr [0x5ea324] __vbaHresultCheckObj
00577f77  mov eax, dword ptr [ebp - 0x28] 
00577f7a  mov ecx, dword ptr [ebp - 0x8c] 
00577f80  push eax 
00577f81  lea edx, [ebp - 0x2c] 
00577f84  mov dword ptr [ebp - 0x28], 0 
00577f8b  mov ebx, dword ptr [ecx] 
00577f8d  push edx 
00577f8e  call edi 
00577f90  push eax 
00577f91  mov dword ptr [ebp - 0xf4], ebx 
00577f97  mov ebx, dword ptr [ebp - 0x8c] 
00577f9d  mov eax, dword ptr [ebp - 0xf4] 
00577fa3  push ebx 
00577fa4  call dword ptr [eax + 0x5c] 
00577fa7  test eax, eax 
00577fa9  jge 0x577fba 
00577fab  push 0x5c 
00577fad  push 0x40c980 
00577fb2  push ebx 
00577fb3  push eax 
00577fb4  call dword ptr [0x5ea324] __vbaHresultCheckObj
00577fba  lea ecx, [ebp - 0x30] 
00577fbd  push ecx 
00577fbe  lea edx, [ebp - 0x2c] 
00577fc1  push edx 
00577fc2  lea eax, [ebp - 0x24] 
00577fc5  push eax 
00577fc6  lea ecx, [ebp - 0x20] 
00577fc9  push ecx 
00577fca  lea edx, [ebp - 0x1c] 
00577fcd  push edx 
00577fce  push 5 
00577fd0  call dword ptr [0x5ea300] __vbaFreeObjList
00577fd6  add esp, 0x18 
00577fd9  lea eax, [ebp - 0x54] 
00577fdc  push eax 
00577fdd  lea ecx, [ebp - 0x44] 
00577fe0  push ecx 
00577fe1  push 2 
00577fe3  call dword ptr [0x5ea2f0] __vbaFreeVarList
00577fe9  mov edx, dword ptr [esi] 
00577feb  add esp, 0xc 
00577fee  push esi 
00577fef  call dword ptr [edx + 0x300] 
00577ff5  push eax 
00577ff6  lea eax, [ebp - 0x2c] 
00577ff9  push eax 
00577ffa  call edi 
00577ffc  lea edx, [ebp - 0x30] 
00577fff  push edx 
00578000  mov ebx, eax 
00578002  mov ecx, dword ptr [ebx] 
00578004  push 0 
00578006  push ebx 
00578007  call dword ptr [ecx + 0x40] 
0057800a  test eax, eax 
0057800c  jge 0x57801d 
0057800e  push 0x40 
00578010  push 0x40dadc 
00578015  push ebx 
00578016  push eax 
00578017  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057801d  mov eax, dword ptr [ebp - 0x30] 
00578020  mov ecx, dword ptr [esi] 
00578022  push 0x40c928 
00578027  push 0 
00578029  push 4 
0057802b  push esi 
0057802c  mov dword ptr [ebp - 0x94], eax 
00578032  call dword ptr [ecx + 0x344] 
00578038  push eax 
00578039  lea edx, [ebp - 0x1c] 
0057803c  push edx 
0057803d  call edi 
0057803f  push eax 
00578040  lea eax, [ebp - 0x44] 
00578043  push eax 
00578044  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057804a  add esp, 0x10 
0057804d  push eax 
0057804e  call dword ptr [0x5ea3d4] __vbaCastObjVar
00578054  push eax 
00578055  lea ecx, [ebp - 0x20] 
00578058  push ecx 
00578059  call edi 
0057805b  mov ebx, eax 
0057805d  mov eax, 2 
00578062  mov dword ptr [ebp - 0x4c], eax 
00578065  mov dword ptr [ebp - 0x54], eax 
00578068  mov edx, dword ptr [ebx] 
0057806a  lea eax, [ebp - 0x24] 
0057806d  push eax 
0057806e  lea ecx, [ebp - 0x54] 
00578071  push ecx 
00578072  push ebx 
00578073  call dword ptr [edx + 0x24] 
00578076  test eax, eax 
00578078  jge 0x578089 
0057807a  push 0x24 
0057807c  push 0x40c928 
00578081  push ebx 
00578082  push eax 
00578083  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578089  mov eax, dword ptr [ebp - 0x24] 
0057808c  mov edx, dword ptr [eax] 
0057808e  lea ecx, [ebp - 0x28] 
00578091  push ecx 
00578092  push eax 
00578093  mov ebx, eax 
00578095  call dword ptr [edx + 0x34] 
00578098  test eax, eax 
0057809a  jge 0x5780ab 
0057809c  push 0x34 
0057809e  push 0x40c970 
005780a3  push ebx 
005780a4  push eax 
005780a5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005780ab  mov eax, dword ptr [ebp - 0x28] 
005780ae  mov edx, dword ptr [ebp - 0x94] 
005780b4  push eax 
005780b5  lea eax, [ebp - 0x34] 
005780b8  mov dword ptr [ebp - 0x28], 0 
005780bf  mov ebx, dword ptr [edx] 
005780c1  push eax 
005780c2  call edi 
005780c4  mov dword ptr [ebp - 0xf8], ebx 
005780ca  mov ebx, dword ptr [ebp - 0x94] 
005780d0  mov ecx, dword ptr [ebp - 0xf8] 
005780d6  push eax 
005780d7  push ebx 
005780d8  call dword ptr [ecx + 0x5c] 
005780db  test eax, eax 
005780dd  jge 0x5780ee 
005780df  push 0x5c 
005780e1  push 0x40c980 
005780e6  push ebx 
005780e7  push eax 
005780e8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005780ee  lea edx, [ebp - 0x30] 
005780f1  push edx 
005780f2  lea eax, [ebp - 0x34] 
005780f5  push eax 
005780f6  lea ecx, [ebp - 0x2c] 
005780f9  push ecx 
005780fa  lea edx, [ebp - 0x24] 
005780fd  push edx 
005780fe  lea eax, [ebp - 0x20] 
00578101  push eax 
00578102  lea ecx, [ebp - 0x1c] 
00578105  push ecx 
00578106  push 6 
00578108  call dword ptr [0x5ea300] __vbaFreeObjList
0057810e  add esp, 0x1c 
00578111  lea edx, [ebp - 0x54] 
00578114  push edx 
00578115  lea eax, [ebp - 0x44] 
00578118  push eax 
00578119  push 2 
0057811b  call dword ptr [0x5ea2f0] __vbaFreeVarList
00578121  mov ecx, dword ptr [esi] 
00578123  add esp, 0xc 
00578126  push esi 
00578127  call dword ptr [ecx + 0x300] 
0057812d  push eax 
0057812e  lea edx, [ebp - 0x2c] 
00578131  push edx 
00578132  call edi 
00578134  lea ecx, [ebp - 0x30] 
00578137  push ecx 
00578138  mov ebx, eax 
0057813a  mov eax, dword ptr [ebx] 
0057813c  push 1 
0057813e  push ebx 
0057813f  call dword ptr [eax + 0x40] 
00578142  test eax, eax 
00578144  jge 0x578155 
00578146  push 0x40 
00578148  push 0x40dadc 
0057814d  push ebx 
0057814e  push eax 
0057814f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578155  mov edx, dword ptr [esi] 
00578157  mov ebx, dword ptr [ebp - 0x30] 
0057815a  push 0x40c928 
0057815f  push 0 
00578161  push 4 
00578163  push esi 
00578164  call dword ptr [edx + 0x344] 
0057816a  push eax 
0057816b  lea eax, [ebp - 0x1c] 
0057816e  push eax 
0057816f  call edi 
00578171  push eax 
00578172  lea ecx, [ebp - 0x44] 
00578175  push ecx 
00578176  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057817c  add esp, 0x10 
0057817f  push eax 
00578180  call dword ptr [0x5ea3d4] __vbaCastObjVar
00578186  push eax 
00578187  lea edx, [ebp - 0x20] 
0057818a  push edx 
0057818b  call edi 
0057818d  lea ecx, [ebp - 0x24] 
00578190  push ecx 
00578191  lea edx, [ebp - 0x54] 
00578194  mov esi, eax 
00578196  push edx 
00578197  mov dword ptr [ebp - 0x4c], 1 
0057819e  mov dword ptr [ebp - 0x54], 2 
005781a5  mov eax, dword ptr [esi] 
005781a7  push esi 
005781a8  call dword ptr [eax + 0x24] 
005781ab  test eax, eax 
005781ad  jge 0x5781be 
005781af  push 0x24 
005781b1  push 0x40c928 
005781b6  push esi 
005781b7  push eax 
005781b8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005781be  mov eax, dword ptr [ebp - 0x24] 
005781c1  mov ecx, dword ptr [eax] 
005781c3  lea edx, [ebp - 0x28] 
005781c6  push edx 
005781c7  push eax 
005781c8  mov esi, eax 
005781ca  call dword ptr [ecx + 0x34] 
005781cd  test eax, eax 
005781cf  jge 0x5781e0 
005781d1  push 0x34 
005781d3  push 0x40c970 
005781d8  push esi 
005781d9  push eax 
005781da  call dword ptr [0x5ea324] __vbaHresultCheckObj
005781e0  mov eax, dword ptr [ebp - 0x28] 
005781e3  push eax 
005781e4  lea eax, [ebp - 0x34] 
005781e7  mov dword ptr [ebp - 0x28], 0 
005781ee  mov esi, dword ptr [ebx] 
005781f0  push eax 
005781f1  call edi 
005781f3  push eax 
005781f4  push ebx 
005781f5  call dword ptr [esi + 0x5c] 
005781f8  test eax, eax 
005781fa  jge 0x57820b 
005781fc  push 0x5c 
005781fe  push 0x40c980 
00578203  push ebx 
00578204  push eax 
00578205  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057820b  lea ecx, [ebp - 0x30] 
0057820e  push ecx 
0057820f  lea edx, [ebp - 0x34] 
00578212  push edx 
00578213  lea eax, [ebp - 0x2c] 
00578216  push eax 
00578217  lea ecx, [ebp - 0x24] 
0057821a  push ecx 
0057821b  lea edx, [ebp - 0x20] 
0057821e  push edx 
0057821f  lea eax, [ebp - 0x1c] 
00578222  push eax 
00578223  push 6 
00578225  call dword ptr [0x5ea300] __vbaFreeObjList
0057822b  add esp, 0x1c 
0057822e  lea ecx, [ebp - 0x54] 
00578231  push ecx 
00578232  lea edx, [ebp - 0x44] 
00578235  push edx 
00578236  push 2 
00578238  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057823e  mov eax, dword ptr [0x5e0588] 
00578243  add esp, 0xc 
00578246  test eax, eax 
00578248  jne 0x57825a 
0057824a  push 0x5e0588 
0057824f  push 0x4090f8 
00578254  call dword ptr [0x5ea460] __vbaNew2
0057825a  mov esi, dword ptr [0x5e0588] 
00578260  mov eax, dword ptr [esi] 
00578262  lea ecx, [ebp - 0x44] 
00578265  push ecx 
00578266  push esi 
00578267  call dword ptr [eax + 0x754] 
0057826d  test eax, eax 
0057826f  jge 0x578283 
00578271  push 0x754 
00578276  push 0x40cc9c 
0057827b  push esi 
0057827c  push eax 
0057827d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578283  lea edx, [ebp - 0x44] 
00578286  push edx 
00578287  call dword ptr [0x5ea2e8] __vbaStrVarMove
0057828d  mov dword ptr [ebp - 0x4c], eax 
00578290  mov eax, 8 
00578295  mov dword ptr [ebp - 0x54], eax 
00578298  mov dword ptr [ebp - 0x5c], 0x40f500 
0057829f  mov dword ptr [ebp - 0x64], eax 
005782a2  xor esi, esi 
005782a4  jmp 0x579411 
005782a9  mov edx, dword ptr [esi] 
005782ab  push esi 
005782ac  call dword ptr [edx + 0x2fc] 
005782b2  mov edi, dword ptr [0x5ea358] 
005782b8  push eax 
005782b9  lea eax, [ebp - 0x1c] 
005782bc  push eax 
005782bd  call edi 
005782bf  mov ecx, dword ptr [eax] 
005782c1  push -1 
005782c3  push eax 
005782c4  mov dword ptr [ebp - 0x7c], eax 
005782c7  call dword ptr [ecx + 0x9c] 
005782cd  cmp eax, ebx 
005782cf  jge 0x5782e6 
005782d1  mov edx, dword ptr [ebp - 0x7c] 
005782d4  push 0x9c 
005782d9  push 0x40d8e0 
005782de  push edx 
005782df  push eax 
005782e0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005782e6  lea ecx, [ebp - 0x1c] 
005782e9  call dword ptr [0x5ea514] __vbaFreeObj
005782ef  mov eax, dword ptr [esi] 
005782f1  push esi 
005782f2  call dword ptr [eax + 0x308] 
005782f8  push eax 
005782f9  lea ecx, [ebp - 0x1c] 
005782fc  push ecx 
005782fd  call edi 
005782ff  mov ebx, eax 
00578301  mov edx, dword ptr [ebx] 
00578303  push 0 
00578305  push ebx 
00578306  call dword ptr [edx + 0x9c] 
0057830c  test eax, eax 
0057830e  jge 0x578322 
00578310  push 0x9c 
00578315  push 0x40d8e0 
0057831a  push ebx 
0057831b  push eax 
0057831c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578322  lea ecx, [ebp - 0x1c] 
00578325  call dword ptr [0x5ea514] __vbaFreeObj
0057832b  mov eax, dword ptr [esi] 
0057832d  push esi 
0057832e  call dword ptr [eax + 0x32c] 
00578334  push eax 
00578335  lea ecx, [ebp - 0x30] 
00578338  push ecx 
00578339  call edi 
0057833b  mov edx, dword ptr [esi] 
0057833d  push 0x40c928 
00578342  push 0 
00578344  push 4 
00578346  push esi 
00578347  mov dword ptr [ebp - 0x8c], eax 
0057834d  call dword ptr [edx + 0x344] 
00578353  push eax 
00578354  lea eax, [ebp - 0x1c] 
00578357  push eax 
00578358  call edi 
0057835a  push eax 
0057835b  lea ecx, [ebp - 0x44] 
0057835e  push ecx 
0057835f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00578365  add esp, 0x10 
00578368  push eax 
00578369  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057836f  push eax 
00578370  lea edx, [ebp - 0x20] 
00578373  push edx 
00578374  call edi 
00578376  mov ebx, eax 
00578378  lea ecx, [ebp - 0x24] 
0057837b  push ecx 
0057837c  mov eax, 2 
00578381  lea edx, [ebp - 0x54] 
00578384  push edx 
00578385  mov dword ptr [ebp - 0x4c], eax 
00578388  mov dword ptr [ebp - 0x54], eax 
0057838b  mov eax, dword ptr [ebx] 
0057838d  push ebx 
0057838e  call dword ptr [eax + 0x24] 
00578391  test eax, eax 
00578393  jge 0x5783a4 
00578395  push 0x24 
00578397  push 0x40c928 
0057839c  push ebx 
0057839d  push eax 
0057839e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005783a4  mov eax, dword ptr [ebp - 0x24] 
005783a7  mov ecx, dword ptr [eax] 
005783a9  lea edx, [ebp - 0x28] 
005783ac  push edx 
005783ad  push eax 
005783ae  mov ebx, eax 
005783b0  call dword ptr [ecx + 0x34] 
005783b3  test eax, eax 
005783b5  jge 0x5783c6 
005783b7  push 0x34 
005783b9  push 0x40c970 
005783be  push ebx 
005783bf  push eax 
005783c0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005783c6  mov eax, dword ptr [ebp - 0x28] 
005783c9  mov ecx, dword ptr [ebp - 0x8c] 
005783cf  push eax 
005783d0  lea edx, [ebp - 0x2c] 
005783d3  mov dword ptr [ebp - 0x28], 0 
005783da  mov ebx, dword ptr [ecx] 
005783dc  push edx 
005783dd  call edi 
005783df  push eax 
005783e0  mov dword ptr [ebp - 0xfc], ebx 
005783e6  mov ebx, dword ptr [ebp - 0x8c] 
005783ec  mov eax, dword ptr [ebp - 0xfc] 
005783f2  push ebx 
005783f3  call dword ptr [eax + 0x5c] 
005783f6  test eax, eax 
005783f8  jge 0x578409 
005783fa  push 0x5c 
005783fc  push 0x40c980 
00578401  push ebx 
00578402  push eax 
00578403  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578409  lea ecx, [ebp - 0x30] 
0057840c  push ecx 
0057840d  lea edx, [ebp - 0x2c] 
00578410  push edx 
00578411  lea eax, [ebp - 0x24] 
00578414  push eax 
00578415  lea ecx, [ebp - 0x20] 
00578418  push ecx 
00578419  lea edx, [ebp - 0x1c] 
0057841c  push edx 
0057841d  push 5 
0057841f  call dword ptr [0x5ea300] __vbaFreeObjList
00578425  add esp, 0x18 
00578428  lea eax, [ebp - 0x54] 
0057842b  push eax 
0057842c  lea ecx, [ebp - 0x44] 
0057842f  push ecx 
00578430  push 2 
00578432  call dword ptr [0x5ea2f0] __vbaFreeVarList
00578438  mov edx, dword ptr [esi] 
0057843a  add esp, 0xc 
0057843d  push esi 
0057843e  call dword ptr [edx + 0x328] 
00578444  push eax 
00578445  lea eax, [ebp - 0x30] 
00578448  push eax 
00578449  call edi 
0057844b  mov ecx, dword ptr [esi] 
0057844d  push 0x40c928 
00578452  push 0 
00578454  push 4 
00578456  push esi 
00578457  mov dword ptr [ebp - 0x8c], eax 
0057845d  call dword ptr [ecx + 0x344] 
00578463  push eax 
00578464  lea edx, [ebp - 0x1c] 
00578467  push edx 
00578468  call edi 
0057846a  push eax 
0057846b  lea eax, [ebp - 0x44] 
0057846e  push eax 
0057846f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00578475  add esp, 0x10 
00578478  push eax 
00578479  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057847f  push eax 
00578480  lea ecx, [ebp - 0x20] 
00578483  push ecx 
00578484  call edi 
00578486  mov ebx, eax 
00578488  lea eax, [ebp - 0x24] 
0057848b  push eax 
0057848c  lea ecx, [ebp - 0x54] 
0057848f  push ecx 
00578490  mov dword ptr [ebp - 0x4c], 1 
00578497  mov dword ptr [ebp - 0x54], 2 
0057849e  mov edx, dword ptr [ebx] 
005784a0  push ebx 
005784a1  call dword ptr [edx + 0x24] 
005784a4  test eax, eax 
005784a6  jge 0x5784b7 
005784a8  push 0x24 
005784aa  push 0x40c928 
005784af  push ebx 
005784b0  push eax 
005784b1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005784b7  mov eax, dword ptr [ebp - 0x24] 
005784ba  mov edx, dword ptr [eax] 
005784bc  lea ecx, [ebp - 0x28] 
005784bf  push ecx 
005784c0  push eax 
005784c1  mov ebx, eax 
005784c3  call dword ptr [edx + 0x34] 
005784c6  test eax, eax 
005784c8  jge 0x5784d9 
005784ca  push 0x34 
005784cc  push 0x40c970 
005784d1  push ebx 
005784d2  push eax 
005784d3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005784d9  mov eax, dword ptr [ebp - 0x28] 
005784dc  mov edx, dword ptr [ebp - 0x8c] 
005784e2  push eax 
005784e3  lea eax, [ebp - 0x2c] 
005784e6  mov dword ptr [ebp - 0x28], 0 
005784ed  mov ebx, dword ptr [edx] 
005784ef  push eax 
005784f0  call edi 
005784f2  mov dword ptr [ebp - 0x100], ebx 
005784f8  mov ebx, dword ptr [ebp - 0x8c] 
005784fe  mov ecx, dword ptr [ebp - 0x100] 
00578504  push eax 
00578505  push ebx 
00578506  call dword ptr [ecx + 0x5c] 
00578509  test eax, eax 
0057850b  jge 0x57851c 
0057850d  push 0x5c 
0057850f  push 0x40c980 
00578514  push ebx 
00578515  push eax 
00578516  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057851c  lea edx, [ebp - 0x30] 
0057851f  push edx 
00578520  lea eax, [ebp - 0x2c] 
00578523  push eax 
00578524  lea ecx, [ebp - 0x24] 
00578527  push ecx 
00578528  lea edx, [ebp - 0x20] 
0057852b  push edx 
0057852c  lea eax, [ebp - 0x1c] 
0057852f  push eax 
00578530  push 5 
00578532  call dword ptr [0x5ea300] __vbaFreeObjList
00578538  add esp, 0x18 
0057853b  lea ecx, [ebp - 0x54] 
0057853e  push ecx 
0057853f  lea edx, [ebp - 0x44] 
00578542  push edx 
00578543  push 2 
00578545  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057854b  mov eax, dword ptr [esi] 
0057854d  add esp, 0xc 
00578550  push esi 
00578551  call dword ptr [eax + 0x320] 
00578557  push eax 
00578558  lea ecx, [ebp - 0x30] 
0057855b  push ecx 
0057855c  call edi 
0057855e  mov edx, dword ptr [esi] 
00578560  push 0x40c928 
00578565  push 0 
00578567  push 4 
00578569  push esi 
0057856a  mov dword ptr [ebp - 0x8c], eax 
00578570  call dword ptr [edx + 0x344] 
00578576  push eax 
00578577  lea eax, [ebp - 0x1c] 
0057857a  push eax 
0057857b  call edi 
0057857d  push eax 
0057857e  lea ecx, [ebp - 0x44] 
00578581  push ecx 
00578582  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00578588  add esp, 0x10 
0057858b  push eax 
0057858c  call dword ptr [0x5ea3d4] __vbaCastObjVar
00578592  push eax 
00578593  lea edx, [ebp - 0x20] 
00578596  push edx 
00578597  call edi 
00578599  lea ecx, [ebp - 0x24] 
0057859c  push ecx 
0057859d  lea edx, [ebp - 0x54] 
005785a0  mov ebx, eax 
005785a2  push edx 
005785a3  mov dword ptr [ebp - 0x4c], 1 
005785aa  mov dword ptr [ebp - 0x54], 2 
005785b1  mov eax, dword ptr [ebx] 
005785b3  push ebx 
005785b4  call dword ptr [eax + 0x24] 
005785b7  test eax, eax 
005785b9  jge 0x5785ca 
005785bb  push 0x24 
005785bd  push 0x40c928 
005785c2  push ebx 
005785c3  push eax 
005785c4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005785ca  mov eax, dword ptr [ebp - 0x24] 
005785cd  mov ecx, dword ptr [eax] 
005785cf  lea edx, [ebp - 0x28] 
005785d2  push edx 
005785d3  push eax 
005785d4  mov ebx, eax 
005785d6  call dword ptr [ecx + 0x34] 
005785d9  test eax, eax 
005785db  jge 0x5785ec 
005785dd  push 0x34 
005785df  push 0x40c970 
005785e4  push ebx 
005785e5  push eax 
005785e6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005785ec  mov eax, dword ptr [ebp - 0x28] 
005785ef  mov ecx, dword ptr [ebp - 0x8c] 
005785f5  push eax 
005785f6  lea edx, [ebp - 0x2c] 
005785f9  mov dword ptr [ebp - 0x28], 0 
00578600  mov ebx, dword ptr [ecx] 
00578602  push edx 
00578603  call edi 
00578605  push eax 
00578606  mov dword ptr [ebp - 0x104], ebx 
0057860c  mov ebx, dword ptr [ebp - 0x8c] 
00578612  mov eax, dword ptr [ebp - 0x104] 
00578618  push ebx 
00578619  call dword ptr [eax + 0x5c] 
0057861c  test eax, eax 
0057861e  jge 0x57862f 
00578620  push 0x5c 
00578622  push 0x40c980 
00578627  push ebx 
00578628  push eax 
00578629  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057862f  lea ecx, [ebp - 0x30] 
00578632  push ecx 
00578633  lea edx, [ebp - 0x2c] 
00578636  push edx 
00578637  lea eax, [ebp - 0x24] 
0057863a  push eax 
0057863b  lea ecx, [ebp - 0x20] 
0057863e  push ecx 
0057863f  lea edx, [ebp - 0x1c] 
00578642  push edx 
00578643  push 5 
00578645  call dword ptr [0x5ea300] __vbaFreeObjList
0057864b  add esp, 0x18 
0057864e  lea eax, [ebp - 0x54] 
00578651  push eax 
00578652  lea ecx, [ebp - 0x44] 
00578655  push ecx 
00578656  push 2 
00578658  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057865e  mov edx, dword ptr [esi] 
00578660  add esp, 0xc 
00578663  push esi 
00578664  call dword ptr [edx + 0x300] 
0057866a  push eax 
0057866b  lea eax, [ebp - 0x2c] 
0057866e  push eax 
0057866f  call edi 
00578671  lea edx, [ebp - 0x30] 
00578674  push edx 
00578675  mov ebx, eax 
00578677  mov ecx, dword ptr [ebx] 
00578679  push 0 
0057867b  push ebx 
0057867c  call dword ptr [ecx + 0x40] 
0057867f  test eax, eax 
00578681  jge 0x578692 
00578683  push 0x40 
00578685  push 0x40dadc 
0057868a  push ebx 
0057868b  push eax 
0057868c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578692  mov eax, dword ptr [ebp - 0x30] 
00578695  mov ecx, dword ptr [esi] 
00578697  push 0x40c928 
0057869c  push 0 
0057869e  push 4 
005786a0  push esi 
005786a1  mov dword ptr [ebp - 0x94], eax 
005786a7  call dword ptr [ecx + 0x344] 
005786ad  push eax 
005786ae  lea edx, [ebp - 0x1c] 
005786b1  push edx 
005786b2  call edi 
005786b4  push eax 
005786b5  lea eax, [ebp - 0x44] 
005786b8  push eax 
005786b9  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005786bf  add esp, 0x10 
005786c2  push eax 
005786c3  call dword ptr [0x5ea3d4] __vbaCastObjVar
005786c9  push eax 
005786ca  lea ecx, [ebp - 0x20] 
005786cd  push ecx 
005786ce  call edi 
005786d0  mov ebx, eax 
005786d2  lea eax, [ebp - 0x24] 
005786d5  push eax 
005786d6  lea ecx, [ebp - 0x54] 
005786d9  push ecx 
005786da  mov dword ptr [ebp - 0x4c], 1 
005786e1  mov dword ptr [ebp - 0x54], 2 
005786e8  mov edx, dword ptr [ebx] 
005786ea  push ebx 
005786eb  call dword ptr [edx + 0x24] 
005786ee  test eax, eax 
005786f0  jge 0x578701 
005786f2  push 0x24 
005786f4  push 0x40c928 
005786f9  push ebx 
005786fa  push eax 
005786fb  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578701  mov eax, dword ptr [ebp - 0x24] 
00578704  mov edx, dword ptr [eax] 
00578706  lea ecx, [ebp - 0x28] 
00578709  push ecx 
0057870a  push eax 
0057870b  mov ebx, eax 
0057870d  call dword ptr [edx + 0x34] 
00578710  test eax, eax 
00578712  jge 0x578723 
00578714  push 0x34 
00578716  push 0x40c970 
0057871b  push ebx 
0057871c  push eax 
0057871d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578723  mov eax, dword ptr [ebp - 0x28] 
00578726  mov edx, dword ptr [ebp - 0x94] 
0057872c  push eax 
0057872d  lea eax, [ebp - 0x34] 
00578730  mov dword ptr [ebp - 0x28], 0 
00578737  mov ebx, dword ptr [edx] 
00578739  push eax 
0057873a  call edi 
0057873c  mov dword ptr [ebp - 0x108], ebx 
00578742  mov ebx, dword ptr [ebp - 0x94] 
00578748  mov ecx, dword ptr [ebp - 0x108] 
0057874e  push eax 
0057874f  push ebx 
00578750  call dword ptr [ecx + 0x5c] 
00578753  test eax, eax 
00578755  jge 0x578766 
00578757  push 0x5c 
00578759  push 0x40c980 
0057875e  push ebx 
0057875f  push eax 
00578760  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578766  lea edx, [ebp - 0x30] 
00578769  push edx 
0057876a  lea eax, [ebp - 0x34] 
0057876d  push eax 
0057876e  lea ecx, [ebp - 0x2c] 
00578771  push ecx 
00578772  lea edx, [ebp - 0x24] 
00578775  push edx 
00578776  lea eax, [ebp - 0x20] 
00578779  push eax 
0057877a  lea ecx, [ebp - 0x1c] 
0057877d  push ecx 
0057877e  push 6 
00578780  call dword ptr [0x5ea300] __vbaFreeObjList
00578786  add esp, 0x1c 
00578789  lea edx, [ebp - 0x54] 
0057878c  push edx 
0057878d  lea eax, [ebp - 0x44] 
00578790  push eax 
00578791  push 2 
00578793  call dword ptr [0x5ea2f0] __vbaFreeVarList
00578799  mov ecx, dword ptr [esi] 
0057879b  add esp, 0xc 
0057879e  push esi 
0057879f  call dword ptr [ecx + 0x300] 
005787a5  push eax 
005787a6  lea edx, [ebp - 0x2c] 
005787a9  push edx 
005787aa  call edi 
005787ac  lea ecx, [ebp - 0x30] 
005787af  push ecx 
005787b0  mov ebx, eax 
005787b2  mov eax, dword ptr [ebx] 
005787b4  push 1 
005787b6  push ebx 
005787b7  call dword ptr [eax + 0x40] 
005787ba  test eax, eax 
005787bc  jge 0x5787cd 
005787be  push 0x40 
005787c0  push 0x40dadc 
005787c5  push ebx 
005787c6  push eax 
005787c7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005787cd  mov edx, dword ptr [esi] 
005787cf  mov ebx, dword ptr [ebp - 0x30] 
005787d2  push 0x40c928 
005787d7  push 0 
005787d9  push 4 
005787db  push esi 
005787dc  call dword ptr [edx + 0x344] 
005787e2  push eax 
005787e3  lea eax, [ebp - 0x1c] 
005787e6  push eax 
005787e7  call edi 
005787e9  push eax 
005787ea  lea ecx, [ebp - 0x44] 
005787ed  push ecx 
005787ee  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005787f4  add esp, 0x10 
005787f7  push eax 
005787f8  call dword ptr [0x5ea3d4] __vbaCastObjVar
005787fe  push eax 
005787ff  lea edx, [ebp - 0x20] 
00578802  push edx 
00578803  call edi 
00578805  mov esi, eax 
00578807  lea ecx, [ebp - 0x24] 
0057880a  push ecx 
0057880b  mov eax, 2 
00578810  lea edx, [ebp - 0x54] 
00578813  push edx 
00578814  mov dword ptr [ebp - 0x4c], eax 
00578817  mov dword ptr [ebp - 0x54], eax 
0057881a  mov eax, dword ptr [esi] 
0057881c  push esi 
0057881d  call dword ptr [eax + 0x24] 
00578820  test eax, eax 
00578822  jge 0x578833 
00578824  push 0x24 
00578826  push 0x40c928 
0057882b  push esi 
0057882c  push eax 
0057882d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578833  mov eax, dword ptr [ebp - 0x24] 
00578836  mov ecx, dword ptr [eax] 
00578838  lea edx, [ebp - 0x28] 
0057883b  push edx 
0057883c  push eax 
0057883d  mov esi, eax 
0057883f  call dword ptr [ecx + 0x34] 
00578842  test eax, eax 
00578844  jge 0x578855 
00578846  push 0x34 
00578848  push 0x40c970 
0057884d  push esi 
0057884e  push eax 
0057884f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578855  mov eax, dword ptr [ebp - 0x28] 
00578858  push eax 
00578859  lea eax, [ebp - 0x34] 
0057885c  mov dword ptr [ebp - 0x28], 0 
00578863  mov esi, dword ptr [ebx] 
00578865  push eax 
00578866  call edi 
00578868  push eax 
00578869  push ebx 
0057886a  call dword ptr [esi + 0x5c] 
0057886d  test eax, eax 
0057886f  jge 0x578880 
00578871  push 0x5c 
00578873  push 0x40c980 
00578878  push ebx 
00578879  push eax 
0057887a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578880  lea ecx, [ebp - 0x30] 
00578883  push ecx 
00578884  lea edx, [ebp - 0x34] 
00578887  push edx 
00578888  lea eax, [ebp - 0x2c] 
0057888b  push eax 
0057888c  lea ecx, [ebp - 0x24] 
0057888f  push ecx 
00578890  lea edx, [ebp - 0x20] 
00578893  push edx 
00578894  lea eax, [ebp - 0x1c] 
00578897  push eax 
00578898  push 6 
0057889a  call dword ptr [0x5ea300] __vbaFreeObjList
005788a0  add esp, 0x1c 
005788a3  lea ecx, [ebp - 0x54] 
005788a6  push ecx 
005788a7  lea edx, [ebp - 0x44] 
005788aa  push edx 
005788ab  push 2 
005788ad  call dword ptr [0x5ea2f0] __vbaFreeVarList
005788b3  mov eax, dword ptr [0x5e0588] 
005788b8  add esp, 0xc 
005788bb  test eax, eax 
005788bd  jne 0x5788cf 
005788bf  push 0x5e0588 
005788c4  push 0x4090f8 
005788c9  call dword ptr [0x5ea460] __vbaNew2
005788cf  mov esi, dword ptr [0x5e0588] 
005788d5  mov eax, dword ptr [esi] 
005788d7  lea ecx, [ebp - 0x44] 
005788da  push ecx 
005788db  push esi 
005788dc  call dword ptr [eax + 0x754] 
005788e2  test eax, eax 
005788e4  jge 0x5788f8 
005788e6  push 0x754 
005788eb  push 0x40cc9c 
005788f0  push esi 
005788f1  push eax 
005788f2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005788f8  lea edx, [ebp - 0x44] 
005788fb  push edx 
005788fc  call dword ptr [0x5ea2e8] __vbaStrVarMove
00578902  mov dword ptr [ebp - 0x4c], eax 
00578905  mov eax, 8 
0057890a  mov dword ptr [ebp - 0x54], eax 
0057890d  mov dword ptr [ebp - 0x5c], 0x40f500 
00578914  mov dword ptr [ebp - 0x64], eax 
00578917  mov esi, 1 
0057891c  jmp 0x578e7e 
00578921  mov edx, dword ptr [esi] 
00578923  lea eax, [ebp - 0x78] 
00578926  push eax 
00578927  push esi 
00578928  mov dword ptr [ebp - 0x78], 0xffffffff 
0057892f  call dword ptr [edx + 0x6f8] 
00578935  cmp eax, ebx 
00578937  jge 0x578947 
00578939  push 0x6f8 
0057893e  push 0x40f154 
00578943  push esi 
00578944  push eax 
00578945  call edi 
00578947  mov ecx, dword ptr [esi] 
00578949  push esi 
0057894a  call dword ptr [ecx + 0x2fc] 
00578950  mov edi, dword ptr [0x5ea358] 
00578956  push eax 
00578957  lea edx, [ebp - 0x1c] 
0057895a  push edx 
0057895b  call edi 
0057895d  mov ecx, dword ptr [eax] 
0057895f  push ebx 
00578960  push eax 
00578961  mov dword ptr [ebp - 0x7c], eax 
00578964  call dword ptr [ecx + 0x9c] 
0057896a  cmp eax, ebx 
0057896c  jge 0x578983 
0057896e  mov edx, dword ptr [ebp - 0x7c] 
00578971  push 0x9c 
00578976  push 0x40d8e0 
0057897b  push edx 
0057897c  push eax 
0057897d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578983  lea ecx, [ebp - 0x1c] 
00578986  call dword ptr [0x5ea514] __vbaFreeObj
0057898c  mov eax, dword ptr [esi] 
0057898e  push esi 
0057898f  call dword ptr [eax + 0x308] 
00578995  push eax 
00578996  lea ecx, [ebp - 0x1c] 
00578999  push ecx 
0057899a  call edi 
0057899c  mov ebx, eax 
0057899e  mov edx, dword ptr [ebx] 
005789a0  push -1 
005789a2  push ebx 
005789a3  call dword ptr [edx + 0x9c] 
005789a9  test eax, eax 
005789ab  jge 0x5789bf 
005789ad  push 0x9c 
005789b2  push 0x40d8e0 
005789b7  push ebx 
005789b8  push eax 
005789b9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005789bf  lea ecx, [ebp - 0x1c] 
005789c2  call dword ptr [0x5ea514] __vbaFreeObj
005789c8  mov eax, dword ptr [esi] 
005789ca  push esi 
005789cb  call dword ptr [eax + 0x32c] 
005789d1  push eax 
005789d2  lea ecx, [ebp - 0x30] 
005789d5  push ecx 
005789d6  call edi 
005789d8  mov edx, dword ptr [esi] 
005789da  push 0x40c928 
005789df  push 0 
005789e1  push 4 
005789e3  push esi 
005789e4  mov dword ptr [ebp - 0x8c], eax 
005789ea  call dword ptr [edx + 0x344] 
005789f0  push eax 
005789f1  lea eax, [ebp - 0x1c] 
005789f4  push eax 
005789f5  call edi 
005789f7  push eax 
005789f8  lea ecx, [ebp - 0x44] 
005789fb  push ecx 
005789fc  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00578a02  add esp, 0x10 
00578a05  push eax 
00578a06  call dword ptr [0x5ea3d4] __vbaCastObjVar
00578a0c  push eax 
00578a0d  lea edx, [ebp - 0x20] 
00578a10  push edx 
00578a11  call edi 
00578a13  lea ecx, [ebp - 0x24] 
00578a16  push ecx 
00578a17  lea edx, [ebp - 0x54] 
00578a1a  mov ebx, eax 
00578a1c  push edx 
00578a1d  mov dword ptr [ebp - 0x4c], 1 
00578a24  mov dword ptr [ebp - 0x54], 2 
00578a2b  mov eax, dword ptr [ebx] 
00578a2d  push ebx 
00578a2e  call dword ptr [eax + 0x24] 
00578a31  test eax, eax 
00578a33  jge 0x578a44 
00578a35  push 0x24 
00578a37  push 0x40c928 
00578a3c  push ebx 
00578a3d  push eax 
00578a3e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578a44  mov eax, dword ptr [ebp - 0x24] 
00578a47  mov ecx, dword ptr [eax] 
00578a49  lea edx, [ebp - 0x28] 
00578a4c  push edx 
00578a4d  push eax 
00578a4e  mov ebx, eax 
00578a50  call dword ptr [ecx + 0x34] 
00578a53  test eax, eax 
00578a55  jge 0x578a66 
00578a57  push 0x34 
00578a59  push 0x40c970 
00578a5e  push ebx 
00578a5f  push eax 
00578a60  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578a66  mov eax, dword ptr [ebp - 0x28] 
00578a69  mov ecx, dword ptr [ebp - 0x8c] 
00578a6f  push eax 
00578a70  lea edx, [ebp - 0x2c] 
00578a73  mov dword ptr [ebp - 0x28], 0 
00578a7a  mov ebx, dword ptr [ecx] 
00578a7c  push edx 
00578a7d  call edi 
00578a7f  push eax 
00578a80  mov dword ptr [ebp - 0x10c], ebx 
00578a86  mov ebx, dword ptr [ebp - 0x8c] 
00578a8c  mov eax, dword ptr [ebp - 0x10c] 
00578a92  push ebx 
00578a93  call dword ptr [eax + 0x5c] 
00578a96  test eax, eax 
00578a98  jge 0x578aa9 
00578a9a  push 0x5c 
00578a9c  push 0x40c980 
00578aa1  push ebx 
00578aa2  push eax 
00578aa3  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578aa9  lea ecx, [ebp - 0x30] 
00578aac  push ecx 
00578aad  lea edx, [ebp - 0x2c] 
00578ab0  push edx 
00578ab1  lea eax, [ebp - 0x24] 
00578ab4  push eax 
00578ab5  lea ecx, [ebp - 0x20] 
00578ab8  push ecx 
00578ab9  lea edx, [ebp - 0x1c] 
00578abc  push edx 
00578abd  push 5 
00578abf  call dword ptr [0x5ea300] __vbaFreeObjList
00578ac5  add esp, 0x18 
00578ac8  lea eax, [ebp - 0x54] 
00578acb  push eax 
00578acc  lea ecx, [ebp - 0x44] 
00578acf  push ecx 
00578ad0  push 2 
00578ad2  call dword ptr [0x5ea2f0] __vbaFreeVarList
00578ad8  mov edx, dword ptr [esi] 
00578ada  add esp, 0xc 
00578add  push esi 
00578ade  call dword ptr [edx + 0x328] 
00578ae4  push eax 
00578ae5  lea eax, [ebp - 0x30] 
00578ae8  push eax 
00578ae9  call edi 
00578aeb  mov ecx, dword ptr [esi] 
00578aed  push 0x40c928 
00578af2  push 0 
00578af4  push 4 
00578af6  push esi 
00578af7  mov dword ptr [ebp - 0x8c], eax 
00578afd  call dword ptr [ecx + 0x344] 
00578b03  push eax 
00578b04  lea edx, [ebp - 0x1c] 
00578b07  push edx 
00578b08  call edi 
00578b0a  push eax 
00578b0b  lea eax, [ebp - 0x44] 
00578b0e  push eax 
00578b0f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00578b15  add esp, 0x10 
00578b18  push eax 
00578b19  call dword ptr [0x5ea3d4] __vbaCastObjVar
00578b1f  push eax 
00578b20  lea ecx, [ebp - 0x20] 
00578b23  push ecx 
00578b24  call edi 
00578b26  mov ebx, eax 
00578b28  mov eax, 2 
00578b2d  mov dword ptr [ebp - 0x4c], eax 
00578b30  mov dword ptr [ebp - 0x54], eax 
00578b33  mov edx, dword ptr [ebx] 
00578b35  lea eax, [ebp - 0x24] 
00578b38  push eax 
00578b39  lea ecx, [ebp - 0x54] 
00578b3c  push ecx 
00578b3d  push ebx 
00578b3e  call dword ptr [edx + 0x24] 
00578b41  test eax, eax 
00578b43  jge 0x578b54 
00578b45  push 0x24 
00578b47  push 0x40c928 
00578b4c  push ebx 
00578b4d  push eax 
00578b4e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578b54  mov eax, dword ptr [ebp - 0x24] 
00578b57  mov edx, dword ptr [eax] 
00578b59  lea ecx, [ebp - 0x28] 
00578b5c  push ecx 
00578b5d  push eax 
00578b5e  mov ebx, eax 
00578b60  call dword ptr [edx + 0x34] 
00578b63  test eax, eax 
00578b65  jge 0x578b76 
00578b67  push 0x34 
00578b69  push 0x40c970 
00578b6e  push ebx 
00578b6f  push eax 
00578b70  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578b76  mov eax, dword ptr [ebp - 0x28] 
00578b79  mov edx, dword ptr [ebp - 0x8c] 
00578b7f  push eax 
00578b80  lea eax, [ebp - 0x2c] 
00578b83  mov dword ptr [ebp - 0x28], 0 
00578b8a  mov ebx, dword ptr [edx] 
00578b8c  push eax 
00578b8d  call edi 
00578b8f  mov dword ptr [ebp - 0x110], ebx 
00578b95  mov ebx, dword ptr [ebp - 0x8c] 
00578b9b  mov ecx, dword ptr [ebp - 0x110] 
00578ba1  push eax 
00578ba2  push ebx 
00578ba3  call dword ptr [ecx + 0x5c] 
00578ba6  test eax, eax 
00578ba8  jge 0x578bb9 
00578baa  push 0x5c 
00578bac  push 0x40c980 
00578bb1  push ebx 
00578bb2  push eax 
00578bb3  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578bb9  lea edx, [ebp - 0x30] 
00578bbc  push edx 
00578bbd  lea eax, [ebp - 0x2c] 
00578bc0  push eax 
00578bc1  lea ecx, [ebp - 0x24] 
00578bc4  push ecx 
00578bc5  lea edx, [ebp - 0x20] 
00578bc8  push edx 
00578bc9  lea eax, [ebp - 0x1c] 
00578bcc  push eax 
00578bcd  push 5 
00578bcf  call dword ptr [0x5ea300] __vbaFreeObjList
00578bd5  add esp, 0x18 
00578bd8  lea ecx, [ebp - 0x54] 
00578bdb  push ecx 
00578bdc  lea edx, [ebp - 0x44] 
00578bdf  push edx 
00578be0  push 2 
00578be2  call dword ptr [0x5ea2f0] __vbaFreeVarList
00578be8  mov eax, dword ptr [esi] 
00578bea  add esp, 0xc 
00578bed  push esi 
00578bee  call dword ptr [eax + 0x320] 
00578bf4  push eax 
00578bf5  lea ecx, [ebp - 0x30] 
00578bf8  push ecx 
00578bf9  call edi 
00578bfb  mov edx, dword ptr [esi] 
00578bfd  push 0x40c928 
00578c02  push 0 
00578c04  push 4 
00578c06  push esi 
00578c07  mov dword ptr [ebp - 0x8c], eax 
00578c0d  call dword ptr [edx + 0x344] 
00578c13  push eax 
00578c14  lea eax, [ebp - 0x1c] 
00578c17  push eax 
00578c18  call edi 
00578c1a  push eax 
00578c1b  lea ecx, [ebp - 0x44] 
00578c1e  push ecx 
00578c1f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00578c25  add esp, 0x10 
00578c28  push eax 
00578c29  call dword ptr [0x5ea3d4] __vbaCastObjVar
00578c2f  push eax 
00578c30  lea edx, [ebp - 0x20] 
00578c33  push edx 
00578c34  call edi 
00578c36  lea ecx, [ebp - 0x24] 
00578c39  push ecx 
00578c3a  lea edx, [ebp - 0x54] 
00578c3d  mov ebx, eax 
00578c3f  push edx 
00578c40  mov dword ptr [ebp - 0x4c], 1 
00578c47  mov dword ptr [ebp - 0x54], 2 
00578c4e  mov eax, dword ptr [ebx] 
00578c50  push ebx 
00578c51  call dword ptr [eax + 0x24] 
00578c54  test eax, eax 
00578c56  jge 0x578c67 
00578c58  push 0x24 
00578c5a  push 0x40c928 
00578c5f  push ebx 
00578c60  push eax 
00578c61  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578c67  mov eax, dword ptr [ebp - 0x24] 
00578c6a  mov ecx, dword ptr [eax] 
00578c6c  lea edx, [ebp - 0x28] 
00578c6f  push edx 
00578c70  push eax 
00578c71  mov ebx, eax 
00578c73  call dword ptr [ecx + 0x34] 
00578c76  test eax, eax 
00578c78  jge 0x578c89 
00578c7a  push 0x34 
00578c7c  push 0x40c970 
00578c81  push ebx 
00578c82  push eax 
00578c83  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578c89  mov eax, dword ptr [ebp - 0x28] 
00578c8c  mov ecx, dword ptr [ebp - 0x8c] 
00578c92  push eax 
00578c93  lea edx, [ebp - 0x2c] 
00578c96  mov dword ptr [ebp - 0x28], 0 
00578c9d  mov ebx, dword ptr [ecx] 
00578c9f  push edx 
00578ca0  call edi 
00578ca2  push eax 
00578ca3  mov dword ptr [ebp - 0x114], ebx 
00578ca9  mov ebx, dword ptr [ebp - 0x8c] 
00578caf  mov eax, dword ptr [ebp - 0x114] 
00578cb5  push ebx 
00578cb6  call dword ptr [eax + 0x5c] 
00578cb9  test eax, eax 
00578cbb  jge 0x578ccc 
00578cbd  push 0x5c 
00578cbf  push 0x40c980 
00578cc4  push ebx 
00578cc5  push eax 
00578cc6  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578ccc  lea ecx, [ebp - 0x30] 
00578ccf  push ecx 
00578cd0  lea edx, [ebp - 0x2c] 
00578cd3  push edx 
00578cd4  lea eax, [ebp - 0x24] 
00578cd7  push eax 
00578cd8  lea ecx, [ebp - 0x20] 
00578cdb  push ecx 
00578cdc  lea edx, [ebp - 0x1c] 
00578cdf  push edx 
00578ce0  push 5 
00578ce2  call dword ptr [0x5ea300] __vbaFreeObjList
00578ce8  add esp, 0x18 
00578ceb  lea eax, [ebp - 0x54] 
00578cee  push eax 
00578cef  lea ecx, [ebp - 0x44] 
00578cf2  push ecx 
00578cf3  push 2 
00578cf5  call dword ptr [0x5ea2f0] __vbaFreeVarList
00578cfb  add esp, 0xc 
00578cfe  sub esp, 0x10 
00578d01  mov edx, esp 
00578d03  mov ecx, 0xb 
00578d08  mov dword ptr [edx], ecx 
00578d0a  mov dword ptr [ebp - 0x64], ecx 
00578d0d  mov ecx, dword ptr [ebp - 0x60] 
00578d10  or eax, 0xffffffff 
00578d13  mov dword ptr [edx + 4], ecx 
00578d16  mov ecx, dword ptr [esi] 
00578d18  mov dword ptr [edx + 8], eax 
00578d1b  mov dword ptr [ebp - 0x5c], eax 
00578d1e  mov eax, dword ptr [ebp - 0x58] 
00578d21  push 0x80010007 
00578d26  push esi 
00578d27  mov dword ptr [edx + 0xc], eax 
00578d2a  call dword ptr [ecx + 0x340] 
00578d30  push eax 
00578d31  lea edx, [ebp - 0x1c] 
00578d34  push edx 
00578d35  call edi 
00578d37  mov ebx, dword ptr [0x5ea4fc] 
00578d3d  push eax 
00578d3e  call ebx 
00578d40  lea ecx, [ebp - 0x1c] 
00578d43  call dword ptr [0x5ea514] __vbaFreeObj
00578d49  sub esp, 0x10 
00578d4c  mov edx, esp 
00578d4e  mov ecx, 0xb 
00578d53  mov dword ptr [edx], ecx 
00578d55  mov dword ptr [ebp - 0x64], ecx 
00578d58  mov ecx, dword ptr [ebp - 0x60] 
00578d5b  or eax, 0xffffffff 
00578d5e  mov dword ptr [edx + 4], ecx 
00578d61  mov ecx, dword ptr [esi] 
00578d63  mov dword ptr [edx + 8], eax 
00578d66  mov dword ptr [ebp - 0x5c], eax 
00578d69  mov eax, dword ptr [ebp - 0x58] 
00578d6c  push 0x80010007 
00578d71  push esi 
00578d72  mov dword ptr [edx + 0xc], eax 
00578d75  call dword ptr [ecx + 0x33c] 
00578d7b  push eax 
00578d7c  lea edx, [ebp - 0x1c] 
00578d7f  push edx 
00578d80  call edi 
00578d82  push eax 
00578d83  call ebx 
00578d85  lea ecx, [ebp - 0x1c] 
00578d88  call dword ptr [0x5ea514] __vbaFreeObj
00578d8e  or eax, 0xffffffff 
00578d91  mov ecx, 0xb 
00578d96  sub esp, 0x10 
00578d99  mov edx, esp 
00578d9b  mov dword ptr [edx], ecx 
00578d9d  mov dword ptr [ebp - 0x64], ecx 
00578da0  mov ecx, dword ptr [ebp - 0x60] 
00578da3  mov dword ptr [edx + 4], ecx 
00578da6  mov dword ptr [edx + 8], eax 
00578da9  mov dword ptr [ebp - 0x5c], eax 
00578dac  mov eax, dword ptr [ebp - 0x58] 
00578daf  mov dword ptr [edx + 0xc], eax 
00578db2  mov ecx, dword ptr [esi] 
00578db4  push 0x80010007 
00578db9  push esi 
00578dba  call dword ptr [ecx + 0x338] 
00578dc0  push eax 
00578dc1  lea edx, [ebp - 0x1c] 
00578dc4  push edx 
00578dc5  call edi 
00578dc7  push eax 
00578dc8  call ebx 
00578dca  lea ecx, [ebp - 0x1c] 
00578dcd  call dword ptr [0x5ea514] __vbaFreeObj
00578dd3  sub esp, 0x10 
00578dd6  mov edx, esp 
00578dd8  mov ecx, 0xb 
00578ddd  mov dword ptr [edx], ecx 
00578ddf  mov dword ptr [ebp - 0x64], ecx 
00578de2  mov ecx, dword ptr [ebp - 0x60] 
00578de5  or eax, 0xffffffff 
00578de8  mov dword ptr [edx + 4], ecx 
00578deb  mov ecx, dword ptr [esi] 
00578ded  mov dword ptr [edx + 8], eax 
00578df0  mov dword ptr [ebp - 0x5c], eax 
00578df3  mov eax, dword ptr [ebp - 0x58] 
00578df6  push 0x80010007 
00578dfb  push esi 
00578dfc  mov dword ptr [edx + 0xc], eax 
00578dff  call dword ptr [ecx + 0x334] 
00578e05  push eax 
00578e06  lea edx, [ebp - 0x1c] 
00578e09  push edx 
00578e0a  call edi 
00578e0c  push eax 
00578e0d  call ebx 
00578e0f  lea ecx, [ebp - 0x1c] 
00578e12  call dword ptr [0x5ea514] __vbaFreeObj
00578e18  mov eax, dword ptr [0x5e0588] 
00578e1d  test eax, eax 
00578e1f  jne 0x578e31 
00578e21  push 0x5e0588 
00578e26  push 0x4090f8 
00578e2b  call dword ptr [0x5ea460] __vbaNew2
00578e31  mov esi, dword ptr [0x5e0588] 
00578e37  mov eax, dword ptr [esi] 
00578e39  lea ecx, [ebp - 0x44] 
00578e3c  push ecx 
00578e3d  push esi 
00578e3e  call dword ptr [eax + 0x754] 
00578e44  test eax, eax 
00578e46  jge 0x578e5a 
00578e48  push 0x754 
00578e4d  push 0x40cc9c 
00578e52  push esi 
00578e53  push eax 
00578e54  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578e5a  lea edx, [ebp - 0x44] 
00578e5d  push edx 
00578e5e  call dword ptr [0x5ea2e8] __vbaStrVarMove
00578e64  mov dword ptr [ebp - 0x4c], eax 
00578e67  mov eax, 8 
00578e6c  mov dword ptr [ebp - 0x54], eax 
00578e6f  mov dword ptr [ebp - 0x5c], 0x40f500 
00578e76  mov dword ptr [ebp - 0x64], eax 
00578e79  mov esi, 2 
00578e7e  mov eax, dword ptr [0x5e0588] 
00578e83  test eax, eax 
00578e85  mov ebx, 3 
00578e8a  jne 0x579434 
00578e90  jmp 0x57941f 
00578e95  mov edx, dword ptr [esi] 
00578e97  lea eax, [ebp - 0x78] 
00578e9a  push eax 
00578e9b  push esi 
00578e9c  mov dword ptr [ebp - 0x78], ebx 
00578e9f  call dword ptr [edx + 0x6f8] 
00578ea5  cmp eax, ebx 
00578ea7  jge 0x578eb7 
00578ea9  push 0x6f8 
00578eae  push 0x40f154 
00578eb3  push esi 
00578eb4  push eax 
00578eb5  call edi 
00578eb7  lea ecx, [esi + 0x64] 
00578eba  push ecx 
00578ebb  lea edx, [ebp - 0x64] 
00578ebe  push edx 
00578ebf  mov dword ptr [ebp - 0x5c], 0x168 
00578ec6  mov dword ptr [ebp - 0x64], 0x8002 
00578ecd  call dword ptr [0x5ea3c0] __vbaVarTstEq
00578ed3  test ax, ax 
00578ed6  je 0x5794c0 
00578edc  mov eax, dword ptr [esi] 
00578ede  push esi 
00578edf  call dword ptr [eax + 0x2fc] 
00578ee5  mov edi, dword ptr [0x5ea358] 
00578eeb  push eax 
00578eec  lea ecx, [ebp - 0x1c] 
00578eef  push ecx 
00578ef0  call edi 
00578ef2  mov edx, dword ptr [eax] 
00578ef4  push ebx 
00578ef5  push eax 
00578ef6  mov dword ptr [ebp - 0x7c], eax 
00578ef9  call dword ptr [edx + 0x9c] 
00578eff  cmp eax, ebx 
00578f01  jge 0x578f18 
00578f03  mov ecx, dword ptr [ebp - 0x7c] 
00578f06  push 0x9c 
00578f0b  push 0x40d8e0 
00578f10  push ecx 
00578f11  push eax 
00578f12  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578f18  lea ecx, [ebp - 0x1c] 
00578f1b  call dword ptr [0x5ea514] __vbaFreeObj
00578f21  mov edx, dword ptr [esi] 
00578f23  push esi 
00578f24  call dword ptr [edx + 0x308] 
00578f2a  push eax 
00578f2b  lea eax, [ebp - 0x1c] 
00578f2e  push eax 
00578f2f  call edi 
00578f31  mov ebx, eax 
00578f33  mov ecx, dword ptr [ebx] 
00578f35  push -1 
00578f37  push ebx 
00578f38  call dword ptr [ecx + 0x9c] 
00578f3e  test eax, eax 
00578f40  jge 0x578f54 
00578f42  push 0x9c 
00578f47  push 0x40d8e0 
00578f4c  push ebx 
00578f4d  push eax 
00578f4e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578f54  lea ecx, [ebp - 0x1c] 
00578f57  call dword ptr [0x5ea514] __vbaFreeObj
00578f5d  mov edx, dword ptr [esi] 
00578f5f  push esi 
00578f60  call dword ptr [edx + 0x32c] 
00578f66  push eax 
00578f67  lea eax, [ebp - 0x30] 
00578f6a  push eax 
00578f6b  call edi 
00578f6d  mov ecx, dword ptr [esi] 
00578f6f  push 0x40c928 
00578f74  push 0 
00578f76  push 4 
00578f78  push esi 
00578f79  mov dword ptr [ebp - 0x8c], eax 
00578f7f  call dword ptr [ecx + 0x344] 
00578f85  push eax 
00578f86  lea edx, [ebp - 0x1c] 
00578f89  push edx 
00578f8a  call edi 
00578f8c  push eax 
00578f8d  lea eax, [ebp - 0x44] 
00578f90  push eax 
00578f91  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00578f97  add esp, 0x10 
00578f9a  push eax 
00578f9b  call dword ptr [0x5ea3d4] __vbaCastObjVar
00578fa1  push eax 
00578fa2  lea ecx, [ebp - 0x20] 
00578fa5  push ecx 
00578fa6  call edi 
00578fa8  mov ebx, eax 
00578faa  lea eax, [ebp - 0x24] 
00578fad  push eax 
00578fae  lea ecx, [ebp - 0x54] 
00578fb1  push ecx 
00578fb2  mov dword ptr [ebp - 0x4c], 1 
00578fb9  mov dword ptr [ebp - 0x54], 2 
00578fc0  mov edx, dword ptr [ebx] 
00578fc2  push ebx 
00578fc3  call dword ptr [edx + 0x24] 
00578fc6  test eax, eax 
00578fc8  jge 0x578fd9 
00578fca  push 0x24 
00578fcc  push 0x40c928 
00578fd1  push ebx 
00578fd2  push eax 
00578fd3  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578fd9  mov eax, dword ptr [ebp - 0x24] 
00578fdc  mov edx, dword ptr [eax] 
00578fde  lea ecx, [ebp - 0x28] 
00578fe1  push ecx 
00578fe2  push eax 
00578fe3  mov ebx, eax 
00578fe5  call dword ptr [edx + 0x34] 
00578fe8  test eax, eax 
00578fea  jge 0x578ffb 
00578fec  push 0x34 
00578fee  push 0x40c970 
00578ff3  push ebx 
00578ff4  push eax 
00578ff5  call dword ptr [0x5ea324] __vbaHresultCheckObj
00578ffb  mov eax, dword ptr [ebp - 0x28] 
00578ffe  mov edx, dword ptr [ebp - 0x8c] 
00579004  push eax 
00579005  lea eax, [ebp - 0x2c] 
00579008  mov dword ptr [ebp - 0x28], 0 
0057900f  mov ebx, dword ptr [edx] 
00579011  push eax 
00579012  call edi 
00579014  mov dword ptr [ebp - 0x118], ebx 
0057901a  mov ebx, dword ptr [ebp - 0x8c] 
00579020  mov ecx, dword ptr [ebp - 0x118] 
00579026  push eax 
00579027  push ebx 
00579028  call dword ptr [ecx + 0x5c] 
0057902b  test eax, eax 
0057902d  jge 0x57903e 
0057902f  push 0x5c 
00579031  push 0x40c980 
00579036  push ebx 
00579037  push eax 
00579038  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057903e  lea edx, [ebp - 0x30] 
00579041  push edx 
00579042  lea eax, [ebp - 0x2c] 
00579045  push eax 
00579046  lea ecx, [ebp - 0x24] 
00579049  push ecx 
0057904a  lea edx, [ebp - 0x20] 
0057904d  push edx 
0057904e  lea eax, [ebp - 0x1c] 
00579051  push eax 
00579052  push 5 
00579054  call dword ptr [0x5ea300] __vbaFreeObjList
0057905a  add esp, 0x18 
0057905d  lea ecx, [ebp - 0x54] 
00579060  push ecx 
00579061  lea edx, [ebp - 0x44] 
00579064  push edx 
00579065  push 2 
00579067  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057906d  mov eax, dword ptr [esi] 
0057906f  add esp, 0xc 
00579072  push esi 
00579073  call dword ptr [eax + 0x328] 
00579079  push eax 
0057907a  lea ecx, [ebp - 0x30] 
0057907d  push ecx 
0057907e  call edi 
00579080  mov edx, dword ptr [esi] 
00579082  push 0x40c928 
00579087  push 0 
00579089  push 4 
0057908b  push esi 
0057908c  mov dword ptr [ebp - 0x8c], eax 
00579092  call dword ptr [edx + 0x344] 
00579098  push eax 
00579099  lea eax, [ebp - 0x1c] 
0057909c  push eax 
0057909d  call edi 
0057909f  push eax 
005790a0  lea ecx, [ebp - 0x44] 
005790a3  push ecx 
005790a4  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005790aa  add esp, 0x10 
005790ad  push eax 
005790ae  call dword ptr [0x5ea3d4] __vbaCastObjVar
005790b4  push eax 
005790b5  lea edx, [ebp - 0x20] 
005790b8  push edx 
005790b9  call edi 
005790bb  lea ecx, [ebp - 0x24] 
005790be  push ecx 
005790bf  lea edx, [ebp - 0x54] 
005790c2  mov ebx, eax 
005790c4  push edx 
005790c5  mov dword ptr [ebp - 0x4c], 1 
005790cc  mov dword ptr [ebp - 0x54], 2 
005790d3  mov eax, dword ptr [ebx] 
005790d5  push ebx 
005790d6  call dword ptr [eax + 0x24] 
005790d9  test eax, eax 
005790db  jge 0x5790ec 
005790dd  push 0x24 
005790df  push 0x40c928 
005790e4  push ebx 
005790e5  push eax 
005790e6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005790ec  mov eax, dword ptr [ebp - 0x24] 
005790ef  mov ecx, dword ptr [eax] 
005790f1  lea edx, [ebp - 0x28] 
005790f4  push edx 
005790f5  push eax 
005790f6  mov ebx, eax 
005790f8  call dword ptr [ecx + 0x34] 
005790fb  test eax, eax 
005790fd  jge 0x57910e 
005790ff  push 0x34 
00579101  push 0x40c970 
00579106  push ebx 
00579107  push eax 
00579108  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057910e  mov eax, dword ptr [ebp - 0x28] 
00579111  mov ecx, dword ptr [ebp - 0x8c] 
00579117  push eax 
00579118  lea edx, [ebp - 0x2c] 
0057911b  mov dword ptr [ebp - 0x28], 0 
00579122  mov ebx, dword ptr [ecx] 
00579124  push edx 
00579125  call edi 
00579127  push eax 
00579128  mov dword ptr [ebp - 0x11c], ebx 
0057912e  mov ebx, dword ptr [ebp - 0x8c] 
00579134  mov eax, dword ptr [ebp - 0x11c] 
0057913a  push ebx 
0057913b  call dword ptr [eax + 0x5c] 
0057913e  test eax, eax 
00579140  jge 0x579151 
00579142  push 0x5c 
00579144  push 0x40c980 
00579149  push ebx 
0057914a  push eax 
0057914b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00579151  lea ecx, [ebp - 0x30] 
00579154  push ecx 
00579155  lea edx, [ebp - 0x2c] 
00579158  push edx 
00579159  lea eax, [ebp - 0x24] 
0057915c  push eax 
0057915d  lea ecx, [ebp - 0x20] 
00579160  push ecx 
00579161  lea edx, [ebp - 0x1c] 
00579164  push edx 
00579165  push 5 
00579167  call dword ptr [0x5ea300] __vbaFreeObjList
0057916d  add esp, 0x18 
00579170  lea eax, [ebp - 0x54] 
00579173  push eax 
00579174  lea ecx, [ebp - 0x44] 
00579177  push ecx 
00579178  push 2 
0057917a  call dword ptr [0x5ea2f0] __vbaFreeVarList
00579180  mov edx, dword ptr [esi] 
00579182  add esp, 0xc 
00579185  push esi 
00579186  call dword ptr [edx + 0x320] 
0057918c  push eax 
0057918d  lea eax, [ebp - 0x30] 
00579190  push eax 
00579191  call edi 
00579193  mov ecx, dword ptr [esi] 
00579195  push 0x40c928 
0057919a  push 0 
0057919c  push 4 
0057919e  push esi 
0057919f  mov dword ptr [ebp - 0x8c], eax 
005791a5  call dword ptr [ecx + 0x344] 
005791ab  push eax 
005791ac  lea edx, [ebp - 0x1c] 
005791af  push edx 
005791b0  call edi 
005791b2  push eax 
005791b3  lea eax, [ebp - 0x44] 
005791b6  push eax 
005791b7  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005791bd  add esp, 0x10 
005791c0  push eax 
005791c1  call dword ptr [0x5ea3d4] __vbaCastObjVar
005791c7  push eax 
005791c8  lea ecx, [ebp - 0x20] 
005791cb  push ecx 
005791cc  call edi 
005791ce  mov ebx, eax 
005791d0  mov eax, 2 
005791d5  mov dword ptr [ebp - 0x4c], eax 
005791d8  mov dword ptr [ebp - 0x54], eax 
005791db  mov edx, dword ptr [ebx] 
005791dd  lea eax, [ebp - 0x24] 
005791e0  push eax 
005791e1  lea ecx, [ebp - 0x54] 
005791e4  push ecx 
005791e5  push ebx 
005791e6  call dword ptr [edx + 0x24] 
005791e9  test eax, eax 
005791eb  jge 0x5791fc 
005791ed  push 0x24 
005791ef  push 0x40c928 
005791f4  push ebx 
005791f5  push eax 
005791f6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005791fc  mov eax, dword ptr [ebp - 0x24] 
005791ff  mov edx, dword ptr [eax] 
00579201  lea ecx, [ebp - 0x28] 
00579204  push ecx 
00579205  push eax 
00579206  mov ebx, eax 
00579208  call dword ptr [edx + 0x34] 
0057920b  test eax, eax 
0057920d  jge 0x57921e 
0057920f  push 0x34 
00579211  push 0x40c970 
00579216  push ebx 
00579217  push eax 
00579218  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057921e  mov eax, dword ptr [ebp - 0x28] 
00579221  mov edx, dword ptr [ebp - 0x8c] 
00579227  push eax 
00579228  lea eax, [ebp - 0x2c] 
0057922b  mov dword ptr [ebp - 0x28], 0 
00579232  mov ebx, dword ptr [edx] 
00579234  push eax 
00579235  call edi 
00579237  mov dword ptr [ebp - 0x120], ebx 
0057923d  mov ebx, dword ptr [ebp - 0x8c] 
00579243  mov ecx, dword ptr [ebp - 0x120] 
00579249  push eax 
0057924a  push ebx 
0057924b  call dword ptr [ecx + 0x5c] 
0057924e  test eax, eax 
00579250  jge 0x579261 
00579252  push 0x5c 
00579254  push 0x40c980 
00579259  push ebx 
0057925a  push eax 
0057925b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00579261  lea edx, [ebp - 0x30] 
00579264  push edx 
00579265  lea eax, [ebp - 0x2c] 
00579268  push eax 
00579269  lea ecx, [ebp - 0x24] 
0057926c  push ecx 
0057926d  lea edx, [ebp - 0x20] 
00579270  push edx 
00579271  lea eax, [ebp - 0x1c] 
00579274  push eax 
00579275  push 5 
00579277  call dword ptr [0x5ea300] __vbaFreeObjList
0057927d  add esp, 0x18 
00579280  lea ecx, [ebp - 0x54] 
00579283  push ecx 
00579284  lea edx, [ebp - 0x44] 
00579287  push edx 
00579288  push 2 
0057928a  call dword ptr [0x5ea2f0] __vbaFreeVarList
00579290  add esp, 0xc 
00579293  sub esp, 0x10 
00579296  mov edx, esp 
00579298  mov ecx, 0xb 
0057929d  mov dword ptr [edx], ecx 
0057929f  mov dword ptr [ebp - 0x64], ecx 
005792a2  mov ecx, dword ptr [ebp - 0x60] 
005792a5  or eax, 0xffffffff 
005792a8  mov dword ptr [edx + 4], ecx 
005792ab  mov ecx, dword ptr [esi] 
005792ad  mov dword ptr [edx + 8], eax 
005792b0  mov dword ptr [ebp - 0x5c], eax 
005792b3  mov eax, dword ptr [ebp - 0x58] 
005792b6  push 0x80010007 
005792bb  push esi 
005792bc  mov dword ptr [edx + 0xc], eax 
005792bf  call dword ptr [ecx + 0x340] 
005792c5  push eax 
005792c6  lea edx, [ebp - 0x1c] 
005792c9  push edx 
005792ca  call edi 
005792cc  mov ebx, dword ptr [0x5ea4fc] 
005792d2  push eax 
005792d3  call ebx 
005792d5  lea ecx, [ebp - 0x1c] 
005792d8  call dword ptr [0x5ea514] __vbaFreeObj
005792de  sub esp, 0x10 
005792e1  mov edx, esp 
005792e3  mov ecx, 0xb 
005792e8  mov dword ptr [edx], ecx 
005792ea  mov dword ptr [ebp - 0x64], ecx 
005792ed  mov ecx, dword ptr [ebp - 0x60] 
005792f0  xor eax, eax 
005792f2  mov dword ptr [edx + 4], ecx 
005792f5  mov ecx, dword ptr [esi] 
005792f7  mov dword ptr [edx + 8], eax 
005792fa  mov dword ptr [ebp - 0x5c], eax 
005792fd  mov eax, dword ptr [ebp - 0x58] 
00579300  push 0x80010007 
00579305  push esi 
00579306  mov dword ptr [edx + 0xc], eax 
00579309  call dword ptr [ecx + 0x33c] 
0057930f  push eax 
00579310  lea edx, [ebp - 0x1c] 
00579313  push edx 
00579314  call edi 
00579316  push eax 
00579317  call ebx 
00579319  lea ecx, [ebp - 0x1c] 
0057931c  call dword ptr [0x5ea514] __vbaFreeObj
00579322  xor eax, eax 
00579324  mov ecx, 0xb 
00579329  sub esp, 0x10 
0057932c  mov edx, esp 
0057932e  mov dword ptr [edx], ecx 
00579330  mov dword ptr [ebp - 0x64], ecx 
00579333  mov ecx, dword ptr [ebp - 0x60] 
00579336  mov dword ptr [edx + 4], ecx 
00579339  mov dword ptr [edx + 8], eax 
0057933c  mov dword ptr [ebp - 0x5c], eax 
0057933f  mov eax, dword ptr [ebp - 0x58] 
00579342  mov dword ptr [edx + 0xc], eax 
00579345  mov ecx, dword ptr [esi] 
00579347  push 0x80010007 
0057934c  push esi 
0057934d  call dword ptr [ecx + 0x338] 
00579353  push eax 
00579354  lea edx, [ebp - 0x1c] 
00579357  push edx 
00579358  call edi 
0057935a  push eax 
0057935b  call ebx 
0057935d  lea ecx, [ebp - 0x1c] 
00579360  call dword ptr [0x5ea514] __vbaFreeObj
00579366  sub esp, 0x10 
00579369  mov edx, esp 
0057936b  mov ecx, 0xb 
00579370  mov dword ptr [edx], ecx 
00579372  mov dword ptr [ebp - 0x64], ecx 
00579375  mov ecx, dword ptr [ebp - 0x60] 
00579378  or eax, 0xffffffff 
0057937b  mov dword ptr [edx + 4], ecx 
0057937e  mov ecx, dword ptr [esi] 
00579380  mov dword ptr [edx + 8], eax 
00579383  mov dword ptr [ebp - 0x5c], eax 
00579386  mov eax, dword ptr [ebp - 0x58] 
00579389  push 0x80010007 
0057938e  push esi 
0057938f  mov dword ptr [edx + 0xc], eax 
00579392  call dword ptr [ecx + 0x334] 
00579398  push eax 
00579399  lea edx, [ebp - 0x1c] 
0057939c  push edx 
0057939d  call edi 
0057939f  push eax 
005793a0  call ebx 
005793a2  lea ecx, [ebp - 0x1c] 
005793a5  call dword ptr [0x5ea514] __vbaFreeObj
005793ab  mov eax, dword ptr [0x5e0588] 
005793b0  test eax, eax 
005793b2  jne 0x5793c4 
005793b4  push 0x5e0588 
005793b9  push 0x4090f8 
005793be  call dword ptr [0x5ea460] __vbaNew2
005793c4  mov esi, dword ptr [0x5e0588] 
005793ca  mov eax, dword ptr [esi] 
005793cc  lea ecx, [ebp - 0x44] 
005793cf  push ecx 
005793d0  push esi 
005793d1  call dword ptr [eax + 0x754] 
005793d7  test eax, eax 
005793d9  jge 0x5793ed 
005793db  push 0x754 
005793e0  push 0x40cc9c 
005793e5  push esi 
005793e6  push eax 
005793e7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005793ed  lea edx, [ebp - 0x44] 
005793f0  push edx 
005793f1  call dword ptr [0x5ea2e8] __vbaStrVarMove
005793f7  mov dword ptr [ebp - 0x4c], eax 
005793fa  mov eax, 8 
005793ff  mov dword ptr [ebp - 0x54], eax 
00579402  mov dword ptr [ebp - 0x5c], 0x40f500 
00579409  mov dword ptr [ebp - 0x64], eax 
0057940c  mov esi, 3 
00579411  mov eax, dword ptr [0x5e0588] 
00579416  test eax, eax 
00579418  mov ebx, 3 
0057941d  jne 0x579434 
0057941f  push 0x5e0588 
00579424  push 0x4090f8 
00579429  call dword ptr [0x5ea460] __vbaNew2
0057942f  mov eax, dword ptr [0x5e0588] 
00579434  mov edx, dword ptr [ebp - 0x54] 
00579437  sub esp, 0x10 
0057943a  mov ecx, esp 
0057943c  mov dword ptr [ecx], edx 
0057943e  mov edx, dword ptr [ebp - 0x50] 
00579441  mov dword ptr [ecx + 4], edx 
00579444  mov edx, dword ptr [ebp - 0x4c] 
00579447  mov dword ptr [ecx + 8], edx 
0057944a  mov edx, dword ptr [ebp - 0x48] 
0057944d  mov dword ptr [ecx + 0xc], edx 
00579450  mov edx, dword ptr [ebp - 0x64] 
00579453  sub esp, 0x10 
00579456  mov ecx, esp 
00579458  mov dword ptr [ecx], edx 
0057945a  mov edx, dword ptr [ebp - 0x60] 
0057945d  mov dword ptr [ecx + 4], edx 
00579460  mov edx, dword ptr [ebp - 0x5c] 
00579463  mov dword ptr [ecx + 8], edx 
00579466  mov edx, dword ptr [ebp - 0x58] 
00579469  mov dword ptr [ecx + 0xc], edx 
0057946c  mov edx, dword ptr [ebp - 0x70] 
0057946f  sub esp, 0x10 
00579472  mov ecx, esp 
00579474  mov dword ptr [ecx], ebx 
00579476  mov dword ptr [ecx + 4], edx 
00579479  mov edx, dword ptr [ebp - 0x68] 
0057947c  push 3 
0057947e  mov dword ptr [ecx + 8], esi 
00579481  push 0x1d 
00579483  mov dword ptr [ecx + 0xc], edx 
00579486  mov ecx, dword ptr [eax] 
00579488  push eax 
00579489  call dword ptr [ecx + 0x34c] 
0057948f  push eax 
00579490  lea edx, [ebp - 0x1c] 
00579493  push edx 
00579494  call edi 
00579496  push eax 
00579497  call dword ptr [0x5ea2e4] __vbaLateIdCall
0057949d  add esp, 0x3c 
005794a0  lea ecx, [ebp - 0x1c] 
005794a3  call dword ptr [0x5ea514] __vbaFreeObj
005794a9  lea eax, [ebp - 0x54] 
005794ac  push eax 
005794ad  lea ecx, [ebp - 0x44] 
005794b0  push ecx 
005794b1  push 2 
005794b3  call dword ptr [0x5ea2f0] __vbaFreeVarList
005794b9  add esp, 0xc 
005794bc  xor ebx, ebx 
005794be  jmp 0x5794e6 
005794c0  mov edx, dword ptr [esi] 
005794c2  lea eax, [ebp - 0x78] 
005794c5  push eax 
005794c6  push esi 
005794c7  mov dword ptr [ebp - 0x78], 2 
005794ce  call dword ptr [edx + 0x710] 
005794d4  cmp eax, ebx 
005794d6  jge 0x5794e6 
005794d8  push 0x710 
005794dd  push 0x40f154 
005794e2  push esi 
005794e3  push eax 
005794e4  call edi 
005794e6  mov dword ptr [ebp - 4], ebx 
005794e9  push 0x579535 
005794ee  jmp 0x579534 
005794f0  lea ecx, [ebp - 0x18] 
005794f3  call dword ptr [0x5ea510] __vbaFreeStr
005794f9  lea ecx, [ebp - 0x34] 
005794fc  push ecx 
005794fd  lea edx, [ebp - 0x30] 
00579500  push edx 
00579501  lea eax, [ebp - 0x2c] 
00579504  push eax 
00579505  lea ecx, [ebp - 0x28] 
00579508  push ecx 
00579509  lea edx, [ebp - 0x24] 
0057950c  push edx 
0057950d  lea eax, [ebp - 0x20] 
00579510  push eax 
00579511  lea ecx, [ebp - 0x1c] 
00579514  push ecx 
00579515  push 7 
00579517  call dword ptr [0x5ea300] __vbaFreeObjList
0057951d  add esp, 0x20 
00579520  lea edx, [ebp - 0x54] 
00579523  push edx 
00579524  lea eax, [ebp - 0x44] 
00579527  push eax 
00579528  push 2 
0057952a  call dword ptr [0x5ea2f0] __vbaFreeVarList
00579530  add esp, 0xc 
00579533  ret  
00579534  ret  
00579535  mov eax, dword ptr [ebp + 8] 
00579538  mov ecx, dword ptr [eax] 
0057953a  push eax 
0057953b  call dword ptr [ecx + 8] 
0057953e  mov ecx, dword ptr [ebp - 0x14] 
00579541  mov eax, dword ptr [ebp - 4] 
00579544  pop edi 
00579545  pop esi 
00579546  mov dword ptr fs:[0], ecx 
0057954d  pop ebx 
0057954e  mov esp, ebp 
00579550  pop ebp 
00579551  ret 8 
00579564  nop  
00579565  nop  
00579566  nop  
00579567  nop  
00579568  nop  
00579569  nop  
0057956a  nop  
0057956b  nop  
0057956c  nop  
0057956d  nop  
0057956e  nop  
0057956f  nop  
