00598a00  push ebp 
00598a01  mov ebp, esp 
00598a03  sub esp, 0xc 
00598a06  push 0x402376 
00598a0b  mov eax, dword ptr fs:[0] 
00598a11  push eax 
00598a12  mov dword ptr fs:[0], esp 
00598a19  sub esp, 0xb4 
00598a1f  push ebx 
00598a20  push esi 
00598a21  mov esi, dword ptr [ebp + 8] 
00598a24  push edi 
00598a25  mov eax, esi 
00598a27  and esi, 0xfffffffe 
00598a2a  mov ecx, dword ptr [esi] 
00598a2c  mov dword ptr [ebp - 0xc], esp 
00598a2f  and eax, 1 
00598a32  mov dword ptr [ebp - 8], 0x401a10 
00598a39  push esi 
00598a3a  mov dword ptr [ebp - 4], eax 
00598a3d  mov dword ptr [ebp + 8], esi 
00598a40  call dword ptr [ecx + 4] 
00598a43  xor ebx, ebx 
00598a45  push 0x5e017c 
00598a4a  lea edx, [ebp - 0x60] 
00598a4d  mov dword ptr [ebp - 0x60], ebx 
00598a50  push edx 
00598a51  mov dword ptr [ebp - 0x24], ebx 
00598a54  mov dword ptr [ebp - 0x28], ebx 
00598a57  mov dword ptr [ebp - 0x2c], ebx 
00598a5a  mov dword ptr [ebp - 0x30], ebx 
00598a5d  mov dword ptr [ebp - 0x40], ebx 
00598a60  mov dword ptr [ebp - 0x50], ebx 
00598a63  mov dword ptr [ebp - 0x70], ebx 
00598a66  mov dword ptr [ebp - 0x80], ebx 
00598a69  mov dword ptr [ebp - 0x84], ebx 
00598a6f  mov dword ptr [ebp - 0xac], ebx 
00598a75  mov dword ptr [ebp - 0xbc], ebx 
00598a7b  mov dword ptr [ebp - 0x58], 1 
00598a82  mov dword ptr [ebp - 0x60], 0x8002 
00598a89  call dword ptr [0x5ea3c0] __vbaVarTstEq
00598a8f  test ax, ax 
00598a92  je 0x598a9e 
00598a94  call 0x5b0a20 
00598a99  jmp 0x598fd9 
00598a9e  mov eax, dword ptr [ebp + 0xc] 
00598aa1  mov cx, word ptr [eax] 
00598aa4  lea edx, [ebp - 0x40] 
00598aa7  push edx 
00598aa8  lea eax, [ebp - 0x50] 
00598aab  mov edi, 2 
00598ab0  push eax 
00598ab1  mov word ptr [ebp - 0x38], cx 
00598ab5  mov dword ptr [ebp - 0x40], edi 
00598ab8  call 0x5ba9c0 
00598abd  lea ecx, [ebp - 0x50] 
00598ac0  push ecx 
00598ac1  lea edx, [ebp - 0x40] 
00598ac4  push edx 
00598ac5  push edi 
00598ac6  call dword ptr [0x5ea2f0] __vbaFreeVarList
00598acc  add esp, 0xc 
00598acf  lea eax, [ebp - 0x60] 
00598ad2  push eax 
00598ad3  lea ecx, [ebp - 0x70] 
00598ad6  push ecx 
00598ad7  lea edx, [ebp - 0x80] 
00598ada  push edx 
00598adb  lea eax, [ebp - 0xbc] 
00598ae1  push eax 
00598ae2  lea ecx, [ebp - 0xac] 
00598ae8  push ecx 
00598ae9  lea edx, [ebp - 0x24] 
00598aec  push edx 
00598aed  mov dword ptr [ebp - 0x58], 1 
00598af4  mov dword ptr [ebp - 0x60], edi 
00598af7  mov dword ptr [ebp - 0x68], 3 
00598afe  mov dword ptr [ebp - 0x70], edi 
00598b01  mov dword ptr [ebp - 0x78], ebx 
00598b04  mov dword ptr [ebp - 0x80], edi 
00598b07  call dword ptr [0x5ea340] __vbaVarForInit
00598b0d  mov edi, dword ptr [0x5ea358] 
00598b13  cmp eax, ebx 
00598b15  je 0x598bb3 
00598b1b  mov eax, dword ptr [esi] 
00598b1d  push esi 
00598b1e  call dword ptr [eax + 0x31c] 
00598b24  push eax 
00598b25  lea ecx, [ebp - 0x28] 
00598b28  push ecx 
00598b29  call edi 
00598b2b  mov edi, eax 
00598b2d  mov ebx, dword ptr [edi] 
00598b2f  lea edx, [ebp - 0x2c] 
00598b32  push edx 
00598b33  lea eax, [ebp - 0x24] 
00598b36  push eax 
00598b37  call dword ptr [0x5ea450] __vbaI2Var
00598b3d  push eax 
00598b3e  push edi 
00598b3f  call dword ptr [ebx + 0x40] 
00598b42  test eax, eax 
00598b44  jge 0x598b55 
00598b46  push 0x40 
00598b48  push 0x40dadc 
00598b4d  push edi 
00598b4e  push eax 
00598b4f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598b55  mov eax, dword ptr [ebp - 0x2c] 
00598b58  mov ecx, dword ptr [eax] 
00598b5a  push 0 
00598b5c  push eax 
00598b5d  mov edi, eax 
00598b5f  call dword ptr [ecx + 0x16c] 
00598b65  test eax, eax 
00598b67  jge 0x598b7b 
00598b69  push 0x16c 
00598b6e  push 0x40d8e0 
00598b73  push edi 
00598b74  push eax 
00598b75  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598b7b  lea edx, [ebp - 0x2c] 
00598b7e  push edx 
00598b7f  lea eax, [ebp - 0x28] 
00598b82  push eax 
00598b83  push 2 
00598b85  call dword ptr [0x5ea300] __vbaFreeObjList
00598b8b  add esp, 0xc 
00598b8e  lea ecx, [ebp - 0xbc] 
00598b94  push ecx 
00598b95  lea edx, [ebp - 0xac] 
00598b9b  push edx 
00598b9c  lea eax, [ebp - 0x24] 
00598b9f  push eax 
00598ba0  call dword ptr [0x5ea508] __vbaVarForNext
00598ba6  mov edi, dword ptr [0x5ea358] 
00598bac  xor ebx, ebx 
00598bae  jmp 0x598b13 
00598bb3  mov ecx, dword ptr [esi] 
00598bb5  push esi 
00598bb6  call dword ptr [ecx + 0x31c] 
00598bbc  push eax 
00598bbd  lea edx, [ebp - 0x28] 
00598bc0  push edx 
00598bc1  call edi 
00598bc3  mov edx, dword ptr [ebp + 0xc] 
00598bc6  lea ecx, [ebp - 0x2c] 
00598bc9  push ecx 
00598bca  xor ecx, ecx 
00598bcc  mov cx, word ptr [edx] 
00598bcf  mov ebx, eax 
00598bd1  mov eax, dword ptr [ebx] 
00598bd3  push ecx 
00598bd4  push ebx 
00598bd5  call dword ptr [eax + 0x40] 
00598bd8  test eax, eax 
00598bda  jge 0x598beb 
00598bdc  push 0x40 
00598bde  push 0x40dadc 
00598be3  push ebx 
00598be4  push eax 
00598be5  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598beb  mov eax, dword ptr [ebp - 0x2c] 
00598bee  mov edx, dword ptr [eax] 
00598bf0  push 1 
00598bf2  push eax 
00598bf3  mov ebx, eax 
00598bf5  call dword ptr [edx + 0x16c] 
00598bfb  test eax, eax 
00598bfd  jge 0x598c11 
00598bff  push 0x16c 
00598c04  push 0x40d8e0 
00598c09  push ebx 
00598c0a  push eax 
00598c0b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598c11  lea eax, [ebp - 0x2c] 
00598c14  push eax 
00598c15  lea ecx, [ebp - 0x28] 
00598c18  push ecx 
00598c19  push 2 
00598c1b  call dword ptr [0x5ea300] __vbaFreeObjList
00598c21  mov eax, dword ptr [0x5e0574] 
00598c26  add esp, 0xc 
00598c29  test eax, eax 
00598c2b  jne 0x598c3d 
00598c2d  push 0x5e0574 
00598c32  push 0x402f1c 
00598c37  call dword ptr [0x5ea460] __vbaNew2
00598c3d  mov ebx, dword ptr [0x5e0574] 
00598c43  mov edx, 0x5e04a8 
00598c48  lea ecx, [ebp - 0x40] 
00598c4b  call dword ptr [0x5ea4d0] __vbaVarCopy
00598c51  mov edx, dword ptr [ebx] 
00598c53  lea eax, [ebp - 0x40] 
00598c56  push eax 
00598c57  push ebx 
00598c58  call dword ptr [edx + 0x6fc] 
00598c5e  test eax, eax 
00598c60  jge 0x598c74 
00598c62  push 0x6fc 
00598c67  push 0x40cbb8 
00598c6c  push ebx 
00598c6d  push eax 
00598c6e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598c74  lea ecx, [ebp - 0x40] 
00598c77  call dword ptr [0x5ea2d8] __vbaFreeVar
00598c7d  mov ecx, dword ptr [esi] 
00598c7f  push esi 
00598c80  call dword ptr [ecx + 0x338] 
00598c86  push eax 
00598c87  lea edx, [ebp - 0x30] 
00598c8a  push edx 
00598c8b  call edi 
00598c8d  mov dword ptr [ebp - 0x98], eax 
00598c93  mov eax, dword ptr [esi] 
00598c95  push esi 
00598c96  call dword ptr [eax + 0x31c] 
00598c9c  push eax 
00598c9d  lea ecx, [ebp - 0x28] 
00598ca0  push ecx 
00598ca1  call edi 
00598ca3  mov ecx, dword ptr [ebp + 0xc] 
00598ca6  mov ebx, eax 
00598ca8  mov edx, dword ptr [ebx] 
00598caa  lea eax, [ebp - 0x2c] 
00598cad  push eax 
00598cae  xor eax, eax 
00598cb0  mov ax, word ptr [ecx] 
00598cb3  push eax 
00598cb4  push ebx 
00598cb5  call dword ptr [edx + 0x40] 
00598cb8  test eax, eax 
00598cba  jge 0x598ccb 
00598cbc  push 0x40 
00598cbe  push 0x40dadc 
00598cc3  push ebx 
00598cc4  push eax 
00598cc5  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598ccb  mov eax, dword ptr [ebp - 0x2c] 
00598cce  mov ecx, dword ptr [eax] 
00598cd0  lea edx, [ebp - 0x84] 
00598cd6  push edx 
00598cd7  push eax 
00598cd8  mov ebx, eax 
00598cda  call dword ptr [ecx + 0x70] 
00598cdd  test eax, eax 
00598cdf  jge 0x598cf0 
00598ce1  push 0x70 
00598ce3  push 0x40d8e0 
00598ce8  push ebx 
00598ce9  push eax 
00598cea  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598cf0  fld dword ptr [ebp - 0x84] 
00598cf6  mov ebx, dword ptr [ebp - 0x98] 
00598cfc  fsub dword ptr [0x401a08] 
00598d02  mov ecx, dword ptr [ebx] 
00598d04  push ecx 
00598d05  fnstsw ax 
00598d07  test al, 0xd 
00598d09  jne 0x599051 
00598d0f  fstp dword ptr [esp] 
00598d12  push ebx 
00598d13  call dword ptr [ecx + 0x6c] 
00598d16  test eax, eax 
00598d18  jge 0x598d29 
00598d1a  push 0x6c 
00598d1c  push 0x410a68 
00598d21  push ebx 
00598d22  push eax 
00598d23  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598d29  lea edx, [ebp - 0x30] 
00598d2c  push edx 
00598d2d  lea eax, [ebp - 0x2c] 
00598d30  push eax 
00598d31  lea ecx, [ebp - 0x28] 
00598d34  push ecx 
00598d35  push 3 
00598d37  call dword ptr [0x5ea300] __vbaFreeObjList
00598d3d  mov edx, dword ptr [esi] 
00598d3f  add esp, 0x10 
00598d42  push esi 
00598d43  call dword ptr [edx + 0x338] 
00598d49  push eax 
00598d4a  lea eax, [ebp - 0x30] 
00598d4d  push eax 
00598d4e  call edi 
00598d50  mov ecx, dword ptr [esi] 
00598d52  push esi 
00598d53  mov dword ptr [ebp - 0x98], eax 
00598d59  call dword ptr [ecx + 0x31c] 
00598d5f  push eax 
00598d60  lea edx, [ebp - 0x28] 
00598d63  push edx 
00598d64  call edi 
00598d66  mov edx, dword ptr [ebp + 0xc] 
00598d69  lea ecx, [ebp - 0x2c] 
00598d6c  push ecx 
00598d6d  xor ecx, ecx 
00598d6f  mov cx, word ptr [edx] 
00598d72  mov ebx, eax 
00598d74  mov eax, dword ptr [ebx] 
00598d76  push ecx 
00598d77  push ebx 
00598d78  call dword ptr [eax + 0x40] 
00598d7b  test eax, eax 
00598d7d  jge 0x598d8e 
00598d7f  push 0x40 
00598d81  push 0x40dadc 
00598d86  push ebx 
00598d87  push eax 
00598d88  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598d8e  mov eax, dword ptr [ebp - 0x2c] 
00598d91  mov edx, dword ptr [eax] 
00598d93  lea ecx, [ebp - 0x84] 
00598d99  push ecx 
00598d9a  push eax 
00598d9b  mov ebx, eax 
00598d9d  call dword ptr [edx + 0x78] 
00598da0  test eax, eax 
00598da2  jge 0x598db3 
00598da4  push 0x78 
00598da6  push 0x40d8e0 
00598dab  push ebx 
00598dac  push eax 
00598dad  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598db3  fld dword ptr [ebp - 0x84] 
00598db9  mov ebx, dword ptr [ebp - 0x98] 
00598dbf  fsub dword ptr [0x401a08] 
00598dc5  mov edx, dword ptr [ebx] 
00598dc7  push ecx 
00598dc8  fnstsw ax 
00598dca  test al, 0xd 
00598dcc  jne 0x599051 
00598dd2  fstp dword ptr [esp] 
00598dd5  push ebx 
00598dd6  call dword ptr [edx + 0x74] 
00598dd9  test eax, eax 
00598ddb  jge 0x598dec 
00598ddd  push 0x74 
00598ddf  push 0x410a68 
00598de4  push ebx 
00598de5  push eax 
00598de6  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598dec  lea eax, [ebp - 0x30] 
00598def  push eax 
00598df0  lea ecx, [ebp - 0x2c] 
00598df3  push ecx 
00598df4  lea edx, [ebp - 0x28] 
00598df7  push edx 
00598df8  push 3 
00598dfa  call dword ptr [0x5ea300] __vbaFreeObjList
00598e00  mov eax, dword ptr [esi] 
00598e02  add esp, 0x10 
00598e05  push esi 
00598e06  call dword ptr [eax + 0x338] 
00598e0c  push eax 
00598e0d  lea ecx, [ebp - 0x30] 
00598e10  push ecx 
00598e11  call edi 
00598e13  mov edx, dword ptr [esi] 
00598e15  push esi 
00598e16  mov dword ptr [ebp - 0x98], eax 
00598e1c  call dword ptr [edx + 0x31c] 
00598e22  push eax 
00598e23  lea eax, [ebp - 0x28] 
00598e26  push eax 
00598e27  call edi 
00598e29  mov ebx, eax 
00598e2b  mov eax, dword ptr [ebp + 0xc] 
00598e2e  mov ecx, dword ptr [ebx] 
00598e30  lea edx, [ebp - 0x2c] 
00598e33  push edx 
00598e34  xor edx, edx 
00598e36  mov dx, word ptr [eax] 
00598e39  push edx 
00598e3a  push ebx 
00598e3b  call dword ptr [ecx + 0x40] 
00598e3e  test eax, eax 
00598e40  jge 0x598e51 
00598e42  push 0x40 
00598e44  push 0x40dadc 
00598e49  push ebx 
00598e4a  push eax 
00598e4b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598e51  mov eax, dword ptr [ebp - 0x2c] 
00598e54  mov ecx, dword ptr [eax] 
00598e56  lea edx, [ebp - 0x84] 
00598e5c  push edx 
00598e5d  push eax 
00598e5e  mov ebx, eax 
00598e60  call dword ptr [ecx + 0x80] 
00598e66  test eax, eax 
00598e68  jge 0x598e7c 
00598e6a  push 0x80 
00598e6f  push 0x40d8e0 
00598e74  push ebx 
00598e75  push eax 
00598e76  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598e7c  fld dword ptr [ebp - 0x84] 
00598e82  mov ebx, dword ptr [ebp - 0x98] 
00598e88  fsub dword ptr [0x401a0c] 
00598e8e  mov ecx, dword ptr [ebx] 
00598e90  push ecx 
00598e91  fnstsw ax 
00598e93  test al, 0xd 
00598e95  jne 0x599051 
00598e9b  fstp dword ptr [esp] 
00598e9e  push ebx 
00598e9f  call dword ptr [ecx + 0x7c] 
00598ea2  test eax, eax 
00598ea4  jge 0x598eb5 
00598ea6  push 0x7c 
00598ea8  push 0x410a68 
00598ead  push ebx 
00598eae  push eax 
00598eaf  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598eb5  lea edx, [ebp - 0x30] 
00598eb8  push edx 
00598eb9  lea eax, [ebp - 0x2c] 
00598ebc  push eax 
00598ebd  lea ecx, [ebp - 0x28] 
00598ec0  push ecx 
00598ec1  push 3 
00598ec3  call dword ptr [0x5ea300] __vbaFreeObjList
00598ec9  mov edx, dword ptr [esi] 
00598ecb  add esp, 0x10 
00598ece  push esi 
00598ecf  call dword ptr [edx + 0x338] 
00598ed5  push eax 
00598ed6  lea eax, [ebp - 0x30] 
00598ed9  push eax 
00598eda  call edi 
00598edc  mov ecx, dword ptr [esi] 
00598ede  push esi 
00598edf  mov dword ptr [ebp - 0x98], eax 
00598ee5  call dword ptr [ecx + 0x31c] 
00598eeb  push eax 
00598eec  lea edx, [ebp - 0x28] 
00598eef  push edx 
00598ef0  call edi 
00598ef2  mov edx, dword ptr [ebp + 0xc] 
00598ef5  lea ecx, [ebp - 0x2c] 
00598ef8  push ecx 
00598ef9  xor ecx, ecx 
00598efb  mov cx, word ptr [edx] 
00598efe  mov ebx, eax 
00598f00  mov eax, dword ptr [ebx] 
00598f02  push ecx 
00598f03  push ebx 
00598f04  call dword ptr [eax + 0x40] 
00598f07  test eax, eax 
00598f09  jge 0x598f1a 
00598f0b  push 0x40 
00598f0d  push 0x40dadc 
00598f12  push ebx 
00598f13  push eax 
00598f14  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598f1a  mov eax, dword ptr [ebp - 0x2c] 
00598f1d  mov edx, dword ptr [eax] 
00598f1f  lea ecx, [ebp - 0x84] 
00598f25  push ecx 
00598f26  push eax 
00598f27  mov ebx, eax 
00598f29  call dword ptr [edx + 0x88] 
00598f2f  test eax, eax 
00598f31  jge 0x598f45 
00598f33  push 0x88 
00598f38  push 0x40d8e0 
00598f3d  push ebx 
00598f3e  push eax 
00598f3f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598f45  fld dword ptr [ebp - 0x84] 
00598f4b  mov ebx, dword ptr [ebp - 0x98] 
00598f51  fsub dword ptr [0x401a0c] 
00598f57  mov edx, dword ptr [ebx] 
00598f59  push ecx 
00598f5a  fnstsw ax 
00598f5c  test al, 0xd 
00598f5e  jne 0x599051 
00598f64  fstp dword ptr [esp] 
00598f67  push ebx 
00598f68  call dword ptr [edx + 0x84] 
00598f6e  test eax, eax 
00598f70  jge 0x598f84 
00598f72  push 0x84 
00598f77  push 0x410a68 
00598f7c  push ebx 
00598f7d  push eax 
00598f7e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598f84  lea eax, [ebp - 0x30] 
00598f87  push eax 
00598f88  lea ecx, [ebp - 0x2c] 
00598f8b  push ecx 
00598f8c  lea edx, [ebp - 0x28] 
00598f8f  push edx 
00598f90  push 3 
00598f92  call dword ptr [0x5ea300] __vbaFreeObjList
00598f98  mov eax, dword ptr [esi] 
00598f9a  add esp, 0x10 
00598f9d  push esi 
00598f9e  call dword ptr [eax + 0x338] 
00598fa4  push eax 
00598fa5  lea ecx, [ebp - 0x28] 
00598fa8  push ecx 
00598fa9  call edi 
00598fab  mov esi, eax 
00598fad  mov edx, dword ptr [esi] 
00598faf  push -1 
00598fb1  push esi 
00598fb2  call dword ptr [edx + 0x8c] 
00598fb8  test eax, eax 
00598fba  jge 0x598fce 
00598fbc  push 0x8c 
00598fc1  push 0x410a68 
00598fc6  push esi 
00598fc7  push eax 
00598fc8  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598fce  lea ecx, [ebp - 0x28] 
00598fd1  call dword ptr [0x5ea514] __vbaFreeObj
00598fd7  xor ebx, ebx 
00598fd9  mov dword ptr [ebp - 4], ebx 
00598fdc  wait  
00598fdd  push 0x599032 
00598fe2  jmp 0x59900f 
00598fe4  lea eax, [ebp - 0x30] 
00598fe7  push eax 
00598fe8  lea ecx, [ebp - 0x2c] 
00598feb  push ecx 
00598fec  lea edx, [ebp - 0x28] 
00598fef  push edx 
00598ff0  push 3 
00598ff2  call dword ptr [0x5ea300] __vbaFreeObjList
00598ff8  add esp, 0x10 
00598ffb  lea eax, [ebp - 0x50] 
00598ffe  push eax 
00598fff  lea ecx, [ebp - 0x40] 
00599002  push ecx 
00599003  push 2 
00599005  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059900b  add esp, 0xc 
0059900e  ret  
0059900f  lea edx, [ebp - 0xbc] 
00599015  push edx 
00599016  lea eax, [ebp - 0xac] 
0059901c  push eax 
0059901d  push 2 
0059901f  call dword ptr [0x5ea2f0] __vbaFreeVarList
00599025  add esp, 0xc 
00599028  lea ecx, [ebp - 0x24] 
0059902b  jmp dword ptr [0x5ea2d8] __vbaFreeVar
00599031  ret  
00599032  mov eax, dword ptr [ebp + 8] 
00599035  mov ecx, dword ptr [eax] 
00599037  push eax 
00599038  call dword ptr [ecx + 8] 
0059903b  mov ecx, dword ptr [ebp - 0x14] 
0059903e  mov eax, dword ptr [ebp - 4] 
00599041  pop edi 
00599042  pop esi 
00599043  mov dword ptr fs:[0], ecx 
0059904a  pop ebx 
0059904b  mov esp, ebp 
0059904d  pop ebp 
0059904e  ret 8 
00599051  jmp 0x40237c 
00599056  nop  
00599057  nop  
00599058  nop  
00599059  nop  
0059905a  nop  
0059905b  nop  
0059905c  nop  
0059905d  nop  
0059905e  nop  
0059905f  nop  
