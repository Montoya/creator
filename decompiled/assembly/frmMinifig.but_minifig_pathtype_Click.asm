005868c0  push ebp 
005868c1  mov ebp, esp 
005868c3  sub esp, 0xc 
005868c6  push 0x402376 
005868cb  mov eax, dword ptr fs:[0] 
005868d1  push eax 
005868d2  mov dword ptr fs:[0], esp 
005868d9  sub esp, 0xc8 
005868df  push ebx 
005868e0  push esi 
005868e1  mov esi, dword ptr [ebp + 8] 
005868e4  push edi 
005868e5  mov eax, esi 
005868e7  and esi, 0xfffffffe 
005868ea  mov ecx, dword ptr [esi] 
005868ec  mov edi, 1 
005868f1  mov dword ptr [ebp - 0xc], esp 
005868f4  and eax, edi 
005868f6  mov dword ptr [ebp - 8], 0x401788 
005868fd  push esi 
005868fe  mov dword ptr [ebp - 4], eax 
00586901  mov dword ptr [ebp + 8], esi 
00586904  call dword ptr [ecx + 4] 
00586907  mov edx, dword ptr [ebp + 0xc] 
0058690a  movsx eax, word ptr [edx] 
0058690d  xor ebx, ebx 
0058690f  sub eax, ebx 
00586911  mov dword ptr [ebp - 0x18], ebx 
00586914  mov dword ptr [ebp - 0x1c], ebx 
00586917  mov dword ptr [ebp - 0x20], ebx 
0058691a  mov dword ptr [ebp - 0x24], ebx 
0058691d  mov dword ptr [ebp - 0x28], ebx 
00586920  mov dword ptr [ebp - 0x2c], ebx 
00586923  mov dword ptr [ebp - 0x30], ebx 
00586926  mov dword ptr [ebp - 0x34], ebx 
00586929  mov dword ptr [ebp - 0x44], ebx 
0058692c  mov dword ptr [ebp - 0x54], ebx 
0058692f  mov dword ptr [ebp - 0x64], ebx 
00586932  mov dword ptr [ebp - 0x74], ebx 
00586935  je 0x5873e4 
0058693b  dec eax 
0058693c  je 0x586de9 
00586942  dec eax 
00586943  jne 0x587a37 
00586949  push 0x5e017c 
0058694e  lea eax, [ebp - 0x64] 
00586951  push eax 
00586952  mov dword ptr [ebp - 0x5c], edi 
00586955  mov dword ptr [ebp - 0x64], 0x8002 
0058695c  call dword ptr [0x5ea3c0] __vbaVarTstEq
00586962  test ax, ax 
00586965  je 0x58698c 
00586967  mov edx, 0x41013c 
0058696c  lea ecx, [ebp - 0x18] 
0058696f  call dword ptr [0x5ea474] __vbaStrCopy
00586975  lea ecx, [ebp - 0x18] 
00586978  push ecx 
00586979  call 0x5b0550 
0058697e  lea ecx, [ebp - 0x18] 
00586981  call dword ptr [0x5ea510] __vbaFreeStr
00586987  jmp 0x587a37 
0058698c  cmp dword ptr [0x5e0574], ebx 
00586992  jne 0x5869a4 
00586994  push 0x5e0574 
00586999  push 0x402f1c 
0058699e  call dword ptr [0x5ea460] __vbaNew2
005869a4  mov edi, dword ptr [0x5e0574] 
005869aa  mov edx, 0x5e0438 
005869af  lea ecx, [ebp - 0x44] 
005869b2  call dword ptr [0x5ea4d0] __vbaVarCopy
005869b8  mov edx, dword ptr [edi] 
005869ba  lea eax, [ebp - 0x44] 
005869bd  push eax 
005869be  push edi 
005869bf  call dword ptr [edx + 0x6fc] 
005869c5  cmp eax, ebx 
005869c7  jge 0x5869db 
005869c9  push 0x6fc 
005869ce  push 0x40cbb8 
005869d3  push edi 
005869d4  push eax 
005869d5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005869db  lea ecx, [ebp - 0x44] 
005869de  call dword ptr [0x5ea2d8] __vbaFreeVar
005869e4  cmp dword ptr [0x5e0588], ebx 
005869ea  jne 0x5869fc 
005869ec  push 0x5e0588 
005869f1  push 0x4090f8 
005869f6  call dword ptr [0x5ea460] __vbaNew2
005869fc  mov edi, dword ptr [0x5e0588] 
00586a02  mov ecx, dword ptr [edi] 
00586a04  lea edx, [ebp - 0x44] 
00586a07  push edx 
00586a08  push edi 
00586a09  call dword ptr [ecx + 0x754] 
00586a0f  cmp eax, ebx 
00586a11  jge 0x586a25 
00586a13  push 0x754 
00586a18  push 0x40cc9c 
00586a1d  push edi 
00586a1e  push eax 
00586a1f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00586a25  lea eax, [ebp - 0x44] 
00586a28  push eax 
00586a29  call dword ptr [0x5ea2e8] __vbaStrVarMove
00586a2f  mov dword ptr [ebp - 0x4c], eax 
00586a32  mov eax, 8 
00586a37  mov dword ptr [ebp - 0x54], eax 
00586a3a  mov dword ptr [ebp - 0x64], eax 
00586a3d  mov eax, dword ptr [0x5e0588] 
00586a42  or edi, 0xffffffff 
00586a45  test eax, eax 
00586a47  mov dword ptr [ebp - 0x5c], 0x41010c 
00586a4e  mov ebx, 0xb 
00586a53  jne 0x586a6a 
00586a55  push 0x5e0588 
00586a5a  push 0x4090f8 
00586a5f  call dword ptr [0x5ea460] __vbaNew2
00586a65  mov eax, dword ptr [0x5e0588] 
00586a6a  mov edx, dword ptr [ebp - 0x54] 
00586a6d  sub esp, 0x10 
00586a70  mov ecx, esp 
00586a72  mov dword ptr [ecx], edx 
00586a74  mov edx, dword ptr [ebp - 0x50] 
00586a77  mov dword ptr [ecx + 4], edx 
00586a7a  mov edx, dword ptr [ebp - 0x4c] 
00586a7d  mov dword ptr [ecx + 8], edx 
00586a80  mov edx, dword ptr [ebp - 0x48] 
00586a83  mov dword ptr [ecx + 0xc], edx 
00586a86  mov edx, dword ptr [ebp - 0x64] 
00586a89  sub esp, 0x10 
00586a8c  mov ecx, esp 
00586a8e  mov dword ptr [ecx], edx 
00586a90  mov edx, dword ptr [ebp - 0x60] 
00586a93  mov dword ptr [ecx + 4], edx 
00586a96  mov edx, dword ptr [ebp - 0x5c] 
00586a99  mov dword ptr [ecx + 8], edx 
00586a9c  mov edx, dword ptr [ebp - 0x58] 
00586a9f  mov dword ptr [ecx + 0xc], edx 
00586aa2  mov edx, dword ptr [ebp - 0x70] 
00586aa5  sub esp, 0x10 
00586aa8  mov ecx, esp 
00586aaa  mov dword ptr [ecx], ebx 
00586aac  mov dword ptr [ecx + 4], edx 
00586aaf  mov edx, dword ptr [ebp - 0x68] 
00586ab2  push 3 
00586ab4  mov dword ptr [ecx + 8], edi 
00586ab7  push 0x23 
00586ab9  mov dword ptr [ecx + 0xc], edx 
00586abc  mov ecx, dword ptr [eax] 
00586abe  push eax 
00586abf  call dword ptr [ecx + 0x34c] 
00586ac5  mov edi, dword ptr [0x5ea358] 
00586acb  push eax 
00586acc  lea edx, [ebp - 0x1c] 
00586acf  push edx 
00586ad0  call edi 
00586ad2  push eax 
00586ad3  call dword ptr [0x5ea2e4] __vbaLateIdCall
00586ad9  add esp, 0x3c 
00586adc  lea ecx, [ebp - 0x1c] 
00586adf  call dword ptr [0x5ea514] __vbaFreeObj
00586ae5  lea eax, [ebp - 0x54] 
00586ae8  push eax 
00586ae9  lea ecx, [ebp - 0x44] 
00586aec  push ecx 
00586aed  push 2 
00586aef  call dword ptr [0x5ea2f0] __vbaFreeVarList
00586af5  mov edx, dword ptr [esi] 
00586af7  add esp, 0xc 
00586afa  push esi 
00586afb  call dword ptr [edx + 0x318] 
00586b01  push eax 
00586b02  lea eax, [ebp - 0x2c] 
00586b05  push eax 
00586b06  call edi 
00586b08  lea edx, [ebp - 0x30] 
00586b0b  push edx 
00586b0c  mov ebx, eax 
00586b0e  mov ecx, dword ptr [ebx] 
00586b10  push 5 
00586b12  push ebx 
00586b13  call dword ptr [ecx + 0x40] 
00586b16  test eax, eax 
00586b18  jge 0x586b29 
00586b1a  push 0x40 
00586b1c  push 0x40dadc 
00586b21  push ebx 
00586b22  push eax 
00586b23  call dword ptr [0x5ea324] __vbaHresultCheckObj
00586b29  mov eax, dword ptr [ebp - 0x30] 
00586b2c  mov ecx, dword ptr [esi] 
00586b2e  push 0x40c928 
00586b33  push 0 
00586b35  push 4 
00586b37  push esi 
00586b38  mov dword ptr [ebp - 0x90], eax 
00586b3e  call dword ptr [ecx + 0x344] 
00586b44  push eax 
00586b45  lea edx, [ebp - 0x1c] 
00586b48  push edx 
00586b49  call edi 
00586b4b  push eax 
00586b4c  lea eax, [ebp - 0x44] 
00586b4f  push eax 
00586b50  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00586b56  add esp, 0x10 
00586b59  push eax 
00586b5a  call dword ptr [0x5ea3d4] __vbaCastObjVar
00586b60  push eax 
00586b61  lea ecx, [ebp - 0x20] 
00586b64  push ecx 
00586b65  call edi 
00586b67  mov ebx, eax 
00586b69  lea eax, [ebp - 0x24] 
00586b6c  push eax 
00586b6d  lea ecx, [ebp - 0x54] 
00586b70  push ecx 
00586b71  mov dword ptr [ebp - 0x4c], 1 
00586b78  mov dword ptr [ebp - 0x54], 2 
00586b7f  mov edx, dword ptr [ebx] 
00586b81  push ebx 
00586b82  call dword ptr [edx + 0x24] 
00586b85  test eax, eax 
00586b87  jge 0x586b98 
00586b89  push 0x24 
00586b8b  push 0x40c928 
00586b90  push ebx 
00586b91  push eax 
00586b92  call dword ptr [0x5ea324] __vbaHresultCheckObj
00586b98  mov eax, dword ptr [ebp - 0x24] 
00586b9b  mov edx, dword ptr [eax] 
00586b9d  lea ecx, [ebp - 0x28] 
00586ba0  push ecx 
00586ba1  push eax 
00586ba2  mov ebx, eax 
00586ba4  call dword ptr [edx + 0x34] 
00586ba7  test eax, eax 
00586ba9  jge 0x586bba 
00586bab  push 0x34 
00586bad  push 0x40c970 
00586bb2  push ebx 
00586bb3  push eax 
00586bb4  call dword ptr [0x5ea324] __vbaHresultCheckObj
00586bba  mov eax, dword ptr [ebp - 0x28] 
00586bbd  mov edx, dword ptr [ebp - 0x90] 
00586bc3  push eax 
00586bc4  lea eax, [ebp - 0x34] 
00586bc7  mov dword ptr [ebp - 0x28], 0 
00586bce  mov ebx, dword ptr [edx] 
00586bd0  push eax 
00586bd1  call edi 
00586bd3  mov dword ptr [ebp - 0xc8], ebx 
00586bd9  mov ebx, dword ptr [ebp - 0x90] 
00586bdf  mov ecx, dword ptr [ebp - 0xc8] 
00586be5  push eax 
00586be6  push ebx 
00586be7  call dword ptr [ecx + 0x5c] 
00586bea  test eax, eax 
00586bec  jge 0x586bfd 
00586bee  push 0x5c 
00586bf0  push 0x40c980 
00586bf5  push ebx 
00586bf6  push eax 
00586bf7  call dword ptr [0x5ea324] __vbaHresultCheckObj
00586bfd  lea edx, [ebp - 0x30] 
00586c00  push edx 
00586c01  lea eax, [ebp - 0x34] 
00586c04  push eax 
00586c05  lea ecx, [ebp - 0x2c] 
00586c08  push ecx 
00586c09  lea edx, [ebp - 0x24] 
00586c0c  push edx 
00586c0d  lea eax, [ebp - 0x20] 
00586c10  push eax 
00586c11  lea ecx, [ebp - 0x1c] 
00586c14  push ecx 
00586c15  push 6 
00586c17  call dword ptr [0x5ea300] __vbaFreeObjList
00586c1d  add esp, 0x1c 
00586c20  lea edx, [ebp - 0x54] 
00586c23  push edx 
00586c24  lea eax, [ebp - 0x44] 
00586c27  push eax 
00586c28  push 2 
00586c2a  call dword ptr [0x5ea2f0] __vbaFreeVarList
00586c30  mov ecx, dword ptr [esi] 
00586c32  add esp, 0xc 
00586c35  push esi 
00586c36  call dword ptr [ecx + 0x318] 
00586c3c  push eax 
00586c3d  lea edx, [ebp - 0x2c] 
00586c40  push edx 
00586c41  call edi 
00586c43  lea ecx, [ebp - 0x30] 
00586c46  push ecx 
00586c47  mov ebx, eax 
00586c49  mov eax, dword ptr [ebx] 
00586c4b  push 6 
00586c4d  push ebx 
00586c4e  call dword ptr [eax + 0x40] 
00586c51  test eax, eax 
00586c53  jge 0x586c64 
00586c55  push 0x40 
00586c57  push 0x40dadc 
00586c5c  push ebx 
00586c5d  push eax 
00586c5e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00586c64  mov edx, dword ptr [ebp - 0x30] 
00586c67  mov eax, dword ptr [esi] 
00586c69  push 0x40c928 
00586c6e  push 0 
00586c70  push 4 
00586c72  push esi 
00586c73  mov dword ptr [ebp - 0x90], edx 
00586c79  call dword ptr [eax + 0x344] 
00586c7f  push eax 
00586c80  lea ecx, [ebp - 0x1c] 
00586c83  push ecx 
00586c84  call edi 
00586c86  push eax 
00586c87  lea edx, [ebp - 0x44] 
00586c8a  push edx 
00586c8b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00586c91  add esp, 0x10 
00586c94  push eax 
00586c95  call dword ptr [0x5ea3d4] __vbaCastObjVar
00586c9b  push eax 
00586c9c  lea eax, [ebp - 0x20] 
00586c9f  push eax 
00586ca0  call edi 
00586ca2  mov ebx, eax 
00586ca4  lea edx, [ebp - 0x24] 
00586ca7  push edx 
00586ca8  lea eax, [ebp - 0x54] 
00586cab  push eax 
00586cac  mov dword ptr [ebp - 0x4c], 1 
00586cb3  mov dword ptr [ebp - 0x54], 2 
00586cba  mov ecx, dword ptr [ebx] 
00586cbc  push ebx 
00586cbd  call dword ptr [ecx + 0x24] 
00586cc0  test eax, eax 
00586cc2  jge 0x586cd3 
00586cc4  push 0x24 
00586cc6  push 0x40c928 
00586ccb  push ebx 
00586ccc  push eax 
00586ccd  call dword ptr [0x5ea324] __vbaHresultCheckObj
00586cd3  mov eax, dword ptr [ebp - 0x24] 
00586cd6  mov ecx, dword ptr [eax] 
00586cd8  lea edx, [ebp - 0x28] 
00586cdb  push edx 
00586cdc  push eax 
00586cdd  mov ebx, eax 
00586cdf  call dword ptr [ecx + 0x34] 
00586ce2  test eax, eax 
00586ce4  jge 0x586cf5 
00586ce6  push 0x34 
00586ce8  push 0x40c970 
00586ced  push ebx 
00586cee  push eax 
00586cef  call dword ptr [0x5ea324] __vbaHresultCheckObj
00586cf5  mov eax, dword ptr [ebp - 0x28] 
00586cf8  mov ecx, dword ptr [ebp - 0x90] 
00586cfe  push eax 
00586cff  lea edx, [ebp - 0x34] 
00586d02  mov dword ptr [ebp - 0x28], 0 
00586d09  mov ebx, dword ptr [ecx] 
00586d0b  push edx 
00586d0c  call edi 
00586d0e  push eax 
00586d0f  mov dword ptr [ebp - 0xcc], ebx 
00586d15  mov ebx, dword ptr [ebp - 0x90] 
00586d1b  mov eax, dword ptr [ebp - 0xcc] 
00586d21  push ebx 
00586d22  call dword ptr [eax + 0x5c] 
00586d25  test eax, eax 
00586d27  jge 0x586d38 
00586d29  push 0x5c 
00586d2b  push 0x40c980 
00586d30  push ebx 
00586d31  push eax 
00586d32  call dword ptr [0x5ea324] __vbaHresultCheckObj
00586d38  lea ecx, [ebp - 0x30] 
00586d3b  push ecx 
00586d3c  lea edx, [ebp - 0x34] 
00586d3f  push edx 
00586d40  lea eax, [ebp - 0x2c] 
00586d43  push eax 
00586d44  lea ecx, [ebp - 0x24] 
00586d47  push ecx 
00586d48  lea edx, [ebp - 0x20] 
00586d4b  push edx 
00586d4c  lea eax, [ebp - 0x1c] 
00586d4f  push eax 
00586d50  push 6 
00586d52  call dword ptr [0x5ea300] __vbaFreeObjList
00586d58  add esp, 0x1c 
00586d5b  lea ecx, [ebp - 0x54] 
00586d5e  push ecx 
00586d5f  lea edx, [ebp - 0x44] 
00586d62  push edx 
00586d63  push 2 
00586d65  call dword ptr [0x5ea2f0] __vbaFreeVarList
00586d6b  mov eax, dword ptr [esi] 
00586d6d  add esp, 0xc 
00586d70  push esi 
00586d71  call dword ptr [eax + 0x318] 
00586d77  push eax 
00586d78  lea ecx, [ebp - 0x2c] 
00586d7b  push ecx 
00586d7c  call edi 
00586d7e  mov ebx, eax 
00586d80  mov edx, dword ptr [ebx] 
00586d82  lea eax, [ebp - 0x30] 
00586d85  push eax 
00586d86  push 7 
00586d88  push ebx 
00586d89  call dword ptr [edx + 0x40] 
00586d8c  test eax, eax 
00586d8e  jge 0x586d9f 
00586d90  push 0x40 
00586d92  push 0x40dadc 
00586d97  push ebx 
00586d98  push eax 
00586d99  call dword ptr [0x5ea324] __vbaHresultCheckObj
00586d9f  mov ecx, dword ptr [esi] 
00586da1  mov ebx, dword ptr [ebp - 0x30] 
00586da4  push 0x40c928 
00586da9  push 0 
00586dab  push 4 
00586dad  push esi 
00586dae  call dword ptr [ecx + 0x344] 
00586db4  push eax 
00586db5  lea edx, [ebp - 0x1c] 
00586db8  push edx 
00586db9  call edi 
00586dbb  push eax 
00586dbc  lea eax, [ebp - 0x44] 
00586dbf  push eax 
00586dc0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00586dc6  add esp, 0x10 
00586dc9  push eax 
00586dca  call dword ptr [0x5ea3d4] __vbaCastObjVar
00586dd0  push eax 
00586dd1  lea ecx, [ebp - 0x20] 
00586dd4  push ecx 
00586dd5  call edi 
00586dd7  mov esi, eax 
00586dd9  mov eax, 2 
00586dde  mov dword ptr [ebp - 0x4c], eax 
00586de1  mov dword ptr [ebp - 0x54], eax 
00586de4  jmp 0x58737c 
00586de9  push 0x5e017c 
00586dee  lea edx, [ebp - 0x64] 
00586df1  push edx 
00586df2  mov dword ptr [ebp - 0x5c], edi 
00586df5  mov dword ptr [ebp - 0x64], 0x8002 
00586dfc  call dword ptr [0x5ea3c0] __vbaVarTstEq
00586e02  test ax, ax 
00586e05  je 0x586e11 
00586e07  mov edx, 0x41012c 
00586e0c  jmp 0x587407 
00586e11  cmp dword ptr [0x5e0574], ebx 
00586e17  jne 0x586e29 
00586e19  push 0x5e0574 
00586e1e  push 0x402f1c 
00586e23  call dword ptr [0x5ea460] __vbaNew2
00586e29  mov edi, dword ptr [0x5e0574] 
00586e2f  mov edx, 0x5e0438 
00586e34  lea ecx, [ebp - 0x44] 
00586e37  call dword ptr [0x5ea4d0] __vbaVarCopy
00586e3d  mov ecx, dword ptr [edi] 
00586e3f  lea edx, [ebp - 0x44] 
00586e42  push edx 
00586e43  push edi 
00586e44  call dword ptr [ecx + 0x6fc] 
00586e4a  cmp eax, ebx 
00586e4c  jge 0x586e60 
00586e4e  push 0x6fc 
00586e53  push 0x40cbb8 
00586e58  push edi 
00586e59  push eax 
00586e5a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00586e60  lea ecx, [ebp - 0x44] 
00586e63  call dword ptr [0x5ea2d8] __vbaFreeVar
00586e69  cmp dword ptr [0x5e0588], ebx 
00586e6f  jne 0x586e81 
00586e71  push 0x5e0588 
00586e76  push 0x4090f8 
00586e7b  call dword ptr [0x5ea460] __vbaNew2
00586e81  mov edi, dword ptr [0x5e0588] 
00586e87  mov eax, dword ptr [edi] 
00586e89  lea ecx, [ebp - 0x44] 
00586e8c  push ecx 
00586e8d  push edi 
00586e8e  call dword ptr [eax + 0x754] 
00586e94  cmp eax, ebx 
00586e96  jge 0x586eaa 
00586e98  push 0x754 
00586e9d  push 0x40cc9c 
00586ea2  push edi 
00586ea3  push eax 
00586ea4  call dword ptr [0x5ea324] __vbaHresultCheckObj
00586eaa  lea edx, [ebp - 0x44] 
00586ead  push edx 
00586eae  call dword ptr [0x5ea2e8] __vbaStrVarMove
00586eb4  mov dword ptr [ebp - 0x4c], eax 
00586eb7  mov eax, 8 
00586ebc  mov dword ptr [ebp - 0x54], eax 
00586ebf  mov dword ptr [ebp - 0x64], eax 
00586ec2  mov eax, dword ptr [0x5e0588] 
00586ec7  or edi, 0xffffffff 
00586eca  test eax, eax 
00586ecc  mov dword ptr [ebp - 0x5c], 0x4100e8 
00586ed3  mov ebx, 0xb 
00586ed8  jne 0x586eef 
00586eda  push 0x5e0588 
00586edf  push 0x4090f8 
00586ee4  call dword ptr [0x5ea460] __vbaNew2
00586eea  mov eax, dword ptr [0x5e0588] 
00586eef  mov edx, dword ptr [ebp - 0x54] 
00586ef2  sub esp, 0x10 
00586ef5  mov ecx, esp 
00586ef7  mov dword ptr [ecx], edx 
00586ef9  mov edx, dword ptr [ebp - 0x50] 
00586efc  mov dword ptr [ecx + 4], edx 
00586eff  mov edx, dword ptr [ebp - 0x4c] 
00586f02  mov dword ptr [ecx + 8], edx 
00586f05  mov edx, dword ptr [ebp - 0x48] 
00586f08  mov dword ptr [ecx + 0xc], edx 
00586f0b  mov edx, dword ptr [ebp - 0x64] 
00586f0e  sub esp, 0x10 
00586f11  mov ecx, esp 
00586f13  mov dword ptr [ecx], edx 
00586f15  mov edx, dword ptr [ebp - 0x60] 
00586f18  mov dword ptr [ecx + 4], edx 
00586f1b  mov edx, dword ptr [ebp - 0x5c] 
00586f1e  mov dword ptr [ecx + 8], edx 
00586f21  mov edx, dword ptr [ebp - 0x58] 
00586f24  mov dword ptr [ecx + 0xc], edx 
00586f27  mov edx, dword ptr [ebp - 0x70] 
00586f2a  sub esp, 0x10 
00586f2d  mov ecx, esp 
00586f2f  mov dword ptr [ecx], ebx 
00586f31  mov dword ptr [ecx + 4], edx 
00586f34  mov edx, dword ptr [ebp - 0x68] 
00586f37  push 3 
00586f39  mov dword ptr [ecx + 8], edi 
00586f3c  push 0x23 
00586f3e  mov dword ptr [ecx + 0xc], edx 
00586f41  mov ecx, dword ptr [eax] 
00586f43  push eax 
00586f44  call dword ptr [ecx + 0x34c] 
00586f4a  mov edi, dword ptr [0x5ea358] 
00586f50  push eax 
00586f51  lea edx, [ebp - 0x1c] 
00586f54  push edx 
00586f55  call edi 
00586f57  push eax 
00586f58  call dword ptr [0x5ea2e4] __vbaLateIdCall
00586f5e  add esp, 0x3c 
00586f61  lea ecx, [ebp - 0x1c] 
00586f64  call dword ptr [0x5ea514] __vbaFreeObj
00586f6a  lea eax, [ebp - 0x54] 
00586f6d  push eax 
00586f6e  lea ecx, [ebp - 0x44] 
00586f71  push ecx 
00586f72  push 2 
00586f74  call dword ptr [0x5ea2f0] __vbaFreeVarList
00586f7a  mov eax, dword ptr [0x5e0588] 
00586f7f  add esp, 0xc 
00586f82  test eax, eax 
00586f84  jne 0x586f96 
00586f86  push 0x5e0588 
00586f8b  push 0x4090f8 
00586f90  call dword ptr [0x5ea460] __vbaNew2
00586f96  mov ebx, dword ptr [0x5e0588] 
00586f9c  mov edx, dword ptr [ebx] 
00586f9e  lea eax, [ebp - 0x44] 
00586fa1  push eax 
00586fa2  push ebx 
00586fa3  call dword ptr [edx + 0x754] 
00586fa9  test eax, eax 
00586fab  jge 0x586fbf 
00586fad  push 0x754 
00586fb2  push 0x40cc9c 
00586fb7  push ebx 
00586fb8  push eax 
00586fb9  call dword ptr [0x5ea324] __vbaHresultCheckObj
00586fbf  lea ecx, [ebp - 0x44] 
00586fc2  push ecx 
00586fc3  call dword ptr [0x5ea2e8] __vbaStrVarMove
00586fc9  mov dword ptr [ebp - 0x4c], eax 
00586fcc  mov eax, 8 
00586fd1  mov dword ptr [ebp - 0x54], eax 
00586fd4  mov dword ptr [ebp - 0x64], eax 
00586fd7  mov eax, dword ptr [0x5e0588] 
00586fdc  xor ebx, ebx 
00586fde  test eax, eax 
00586fe0  mov dword ptr [ebp - 0x5c], 0x41010c 
00586fe7  mov dword ptr [ebp - 0x74], 0xb 
00586fee  jne 0x587005 
00586ff0  push 0x5e0588 
00586ff5  push 0x4090f8 
00586ffa  call dword ptr [0x5ea460] __vbaNew2
00587000  mov eax, dword ptr [0x5e0588] 
00587005  mov ecx, dword ptr [ebp - 0x54] 
00587008  sub esp, 0x10 
0058700b  mov edx, esp 
0058700d  mov dword ptr [edx], ecx 
0058700f  mov ecx, dword ptr [ebp - 0x50] 
00587012  mov dword ptr [edx + 4], ecx 
00587015  mov ecx, dword ptr [ebp - 0x4c] 
00587018  mov dword ptr [edx + 8], ecx 
0058701b  mov ecx, dword ptr [ebp - 0x48] 
0058701e  mov dword ptr [edx + 0xc], ecx 
00587021  mov ecx, dword ptr [ebp - 0x64] 
00587024  sub esp, 0x10 
00587027  mov edx, esp 
00587029  mov dword ptr [edx], ecx 
0058702b  mov ecx, dword ptr [ebp - 0x60] 
0058702e  mov dword ptr [edx + 4], ecx 
00587031  mov ecx, dword ptr [ebp - 0x5c] 
00587034  mov dword ptr [edx + 8], ecx 
00587037  mov ecx, dword ptr [ebp - 0x58] 
0058703a  mov dword ptr [edx + 0xc], ecx 
0058703d  mov ecx, dword ptr [ebp - 0x74] 
00587040  sub esp, 0x10 
00587043  mov edx, esp 
00587045  mov dword ptr [edx], ecx 
00587047  mov ecx, dword ptr [ebp - 0x70] 
0058704a  mov dword ptr [edx + 4], ecx 
0058704d  mov ecx, dword ptr [ebp - 0x68] 
00587050  push 3 
00587052  mov dword ptr [edx + 8], ebx 
00587055  push 0x23 
00587057  mov dword ptr [edx + 0xc], ecx 
0058705a  mov edx, dword ptr [eax] 
0058705c  push eax 
0058705d  call dword ptr [edx + 0x34c] 
00587063  push eax 
00587064  lea eax, [ebp - 0x1c] 
00587067  push eax 
00587068  call edi 
0058706a  push eax 
0058706b  call dword ptr [0x5ea2e4] __vbaLateIdCall
00587071  add esp, 0x3c 
00587074  lea ecx, [ebp - 0x1c] 
00587077  call dword ptr [0x5ea514] __vbaFreeObj
0058707d  lea ecx, [ebp - 0x54] 
00587080  push ecx 
00587081  lea edx, [ebp - 0x44] 
00587084  push edx 
00587085  push 2 
00587087  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058708d  mov eax, dword ptr [esi] 
0058708f  add esp, 0xc 
00587092  push esi 
00587093  call dword ptr [eax + 0x318] 
00587099  push eax 
0058709a  lea ecx, [ebp - 0x2c] 
0058709d  push ecx 
0058709e  call edi 
005870a0  mov ebx, eax 
005870a2  mov edx, dword ptr [ebx] 
005870a4  lea eax, [ebp - 0x30] 
005870a7  push eax 
005870a8  push 5 
005870aa  push ebx 
005870ab  call dword ptr [edx + 0x40] 
005870ae  test eax, eax 
005870b0  jge 0x5870c1 
005870b2  push 0x40 
005870b4  push 0x40dadc 
005870b9  push ebx 
005870ba  push eax 
005870bb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005870c1  mov ecx, dword ptr [ebp - 0x30] 
005870c4  mov edx, dword ptr [esi] 
005870c6  push 0x40c928 
005870cb  push 0 
005870cd  push 4 
005870cf  push esi 
005870d0  mov dword ptr [ebp - 0x90], ecx 
005870d6  call dword ptr [edx + 0x344] 
005870dc  push eax 
005870dd  lea eax, [ebp - 0x1c] 
005870e0  push eax 
005870e1  call edi 
005870e3  push eax 
005870e4  lea ecx, [ebp - 0x44] 
005870e7  push ecx 
005870e8  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005870ee  add esp, 0x10 
005870f1  push eax 
005870f2  call dword ptr [0x5ea3d4] __vbaCastObjVar
005870f8  push eax 
005870f9  lea edx, [ebp - 0x20] 
005870fc  push edx 
005870fd  call edi 
005870ff  lea ecx, [ebp - 0x24] 
00587102  push ecx 
00587103  lea edx, [ebp - 0x54] 
00587106  mov ebx, eax 
00587108  push edx 
00587109  mov dword ptr [ebp - 0x4c], 1 
00587110  mov dword ptr [ebp - 0x54], 2 
00587117  mov eax, dword ptr [ebx] 
00587119  push ebx 
0058711a  call dword ptr [eax + 0x24] 
0058711d  test eax, eax 
0058711f  jge 0x587130 
00587121  push 0x24 
00587123  push 0x40c928 
00587128  push ebx 
00587129  push eax 
0058712a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00587130  mov eax, dword ptr [ebp - 0x24] 
00587133  mov ecx, dword ptr [eax] 
00587135  lea edx, [ebp - 0x28] 
00587138  push edx 
00587139  push eax 
0058713a  mov ebx, eax 
0058713c  call dword ptr [ecx + 0x34] 
0058713f  test eax, eax 
00587141  jge 0x587152 
00587143  push 0x34 
00587145  push 0x40c970 
0058714a  push ebx 
0058714b  push eax 
0058714c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00587152  mov eax, dword ptr [ebp - 0x28] 
00587155  mov ecx, dword ptr [ebp - 0x90] 
0058715b  push eax 
0058715c  lea edx, [ebp - 0x34] 
0058715f  mov dword ptr [ebp - 0x28], 0 
00587166  mov ebx, dword ptr [ecx] 
00587168  push edx 
00587169  call edi 
0058716b  push eax 
0058716c  mov dword ptr [ebp - 0xd0], ebx 
00587172  mov ebx, dword ptr [ebp - 0x90] 
00587178  mov eax, dword ptr [ebp - 0xd0] 
0058717e  push ebx 
0058717f  call dword ptr [eax + 0x5c] 
00587182  test eax, eax 
00587184  jge 0x587195 
00587186  push 0x5c 
00587188  push 0x40c980 
0058718d  push ebx 
0058718e  push eax 
0058718f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00587195  lea ecx, [ebp - 0x30] 
00587198  push ecx 
00587199  lea edx, [ebp - 0x34] 
0058719c  push edx 
0058719d  lea eax, [ebp - 0x2c] 
005871a0  push eax 
005871a1  lea ecx, [ebp - 0x24] 
005871a4  push ecx 
005871a5  lea edx, [ebp - 0x20] 
005871a8  push edx 
005871a9  lea eax, [ebp - 0x1c] 
005871ac  push eax 
005871ad  push 6 
005871af  call dword ptr [0x5ea300] __vbaFreeObjList
005871b5  add esp, 0x1c 
005871b8  lea ecx, [ebp - 0x54] 
005871bb  push ecx 
005871bc  lea edx, [ebp - 0x44] 
005871bf  push edx 
005871c0  push 2 
005871c2  call dword ptr [0x5ea2f0] __vbaFreeVarList
005871c8  mov eax, dword ptr [esi] 
005871ca  add esp, 0xc 
005871cd  push esi 
005871ce  call dword ptr [eax + 0x318] 
005871d4  push eax 
005871d5  lea ecx, [ebp - 0x2c] 
005871d8  push ecx 
005871d9  call edi 
005871db  mov ebx, eax 
005871dd  mov edx, dword ptr [ebx] 
005871df  lea eax, [ebp - 0x30] 
005871e2  push eax 
005871e3  push 6 
005871e5  push ebx 
005871e6  call dword ptr [edx + 0x40] 
005871e9  test eax, eax 
005871eb  jge 0x5871fc 
005871ed  push 0x40 
005871ef  push 0x40dadc 
005871f4  push ebx 
005871f5  push eax 
005871f6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005871fc  mov ecx, dword ptr [ebp - 0x30] 
005871ff  mov edx, dword ptr [esi] 
00587201  push 0x40c928 
00587206  push 0 
00587208  push 4 
0058720a  push esi 
0058720b  mov dword ptr [ebp - 0x90], ecx 
00587211  call dword ptr [edx + 0x344] 
00587217  push eax 
00587218  lea eax, [ebp - 0x1c] 
0058721b  push eax 
0058721c  call edi 
0058721e  push eax 
0058721f  lea ecx, [ebp - 0x44] 
00587222  push ecx 
00587223  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00587229  add esp, 0x10 
0058722c  push eax 
0058722d  call dword ptr [0x5ea3d4] __vbaCastObjVar
00587233  push eax 
00587234  lea edx, [ebp - 0x20] 
00587237  push edx 
00587238  call edi 
0058723a  mov ebx, eax 
0058723c  lea ecx, [ebp - 0x24] 
0058723f  push ecx 
00587240  mov eax, 2 
00587245  lea edx, [ebp - 0x54] 
00587248  push edx 
00587249  mov dword ptr [ebp - 0x4c], eax 
0058724c  mov dword ptr [ebp - 0x54], eax 
0058724f  mov eax, dword ptr [ebx] 
00587251  push ebx 
00587252  call dword ptr [eax + 0x24] 
00587255  test eax, eax 
00587257  jge 0x587268 
00587259  push 0x24 
0058725b  push 0x40c928 
00587260  push ebx 
00587261  push eax 
00587262  call dword ptr [0x5ea324] __vbaHresultCheckObj
00587268  mov eax, dword ptr [ebp - 0x24] 
0058726b  mov ecx, dword ptr [eax] 
0058726d  lea edx, [ebp - 0x28] 
00587270  push edx 
00587271  push eax 
00587272  mov ebx, eax 
00587274  call dword ptr [ecx + 0x34] 
00587277  test eax, eax 
00587279  jge 0x58728a 
0058727b  push 0x34 
0058727d  push 0x40c970 
00587282  push ebx 
00587283  push eax 
00587284  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058728a  mov eax, dword ptr [ebp - 0x28] 
0058728d  mov ecx, dword ptr [ebp - 0x90] 
00587293  push eax 
00587294  lea edx, [ebp - 0x34] 
00587297  mov dword ptr [ebp - 0x28], 0 
0058729e  mov ebx, dword ptr [ecx] 
005872a0  push edx 
005872a1  call edi 
005872a3  push eax 
005872a4  mov dword ptr [ebp - 0xd4], ebx 
005872aa  mov ebx, dword ptr [ebp - 0x90] 
005872b0  mov eax, dword ptr [ebp - 0xd4] 
005872b6  push ebx 
005872b7  call dword ptr [eax + 0x5c] 
005872ba  test eax, eax 
005872bc  jge 0x5872cd 
005872be  push 0x5c 
005872c0  push 0x40c980 
005872c5  push ebx 
005872c6  push eax 
005872c7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005872cd  lea ecx, [ebp - 0x30] 
005872d0  push ecx 
005872d1  lea edx, [ebp - 0x34] 
005872d4  push edx 
005872d5  lea eax, [ebp - 0x2c] 
005872d8  push eax 
005872d9  lea ecx, [ebp - 0x24] 
005872dc  push ecx 
005872dd  lea edx, [ebp - 0x20] 
005872e0  push edx 
005872e1  lea eax, [ebp - 0x1c] 
005872e4  push eax 
005872e5  push 6 
005872e7  call dword ptr [0x5ea300] __vbaFreeObjList
005872ed  add esp, 0x1c 
005872f0  lea ecx, [ebp - 0x54] 
005872f3  push ecx 
005872f4  lea edx, [ebp - 0x44] 
005872f7  push edx 
005872f8  push 2 
005872fa  call dword ptr [0x5ea2f0] __vbaFreeVarList
00587300  mov eax, dword ptr [esi] 
00587302  add esp, 0xc 
00587305  push esi 
00587306  call dword ptr [eax + 0x318] 
0058730c  push eax 
0058730d  lea ecx, [ebp - 0x2c] 
00587310  push ecx 
00587311  call edi 
00587313  mov ebx, eax 
00587315  mov edx, dword ptr [ebx] 
00587317  lea eax, [ebp - 0x30] 
0058731a  push eax 
0058731b  push 7 
0058731d  push ebx 
0058731e  call dword ptr [edx + 0x40] 
00587321  test eax, eax 
00587323  jge 0x587334 
00587325  push 0x40 
00587327  push 0x40dadc 
0058732c  push ebx 
0058732d  push eax 
0058732e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00587334  mov ecx, dword ptr [esi] 
00587336  mov ebx, dword ptr [ebp - 0x30] 
00587339  push 0x40c928 
0058733e  push 0 
00587340  push 4 
00587342  push esi 
00587343  call dword ptr [ecx + 0x344] 
00587349  push eax 
0058734a  lea edx, [ebp - 0x1c] 
0058734d  push edx 
0058734e  call edi 
00587350  push eax 
00587351  lea eax, [ebp - 0x44] 
00587354  push eax 
00587355  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058735b  add esp, 0x10 
0058735e  push eax 
0058735f  call dword ptr [0x5ea3d4] __vbaCastObjVar
00587365  push eax 
00587366  lea ecx, [ebp - 0x20] 
00587369  push ecx 
0058736a  call edi 
0058736c  mov esi, eax 
0058736e  mov dword ptr [ebp - 0x4c], 1 
00587375  mov dword ptr [ebp - 0x54], 2 
0058737c  mov edx, dword ptr [esi] 
0058737e  lea eax, [ebp - 0x24] 
00587381  push eax 
00587382  lea ecx, [ebp - 0x54] 
00587385  push ecx 
00587386  push esi 
00587387  call dword ptr [edx + 0x24] 
0058738a  test eax, eax 
0058738c  jge 0x58739d 
0058738e  push 0x24 
00587390  push 0x40c928 
00587395  push esi 
00587396  push eax 
00587397  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058739d  mov eax, dword ptr [ebp - 0x24] 
005873a0  mov edx, dword ptr [eax] 
005873a2  lea ecx, [ebp - 0x28] 
005873a5  push ecx 
005873a6  push eax 
005873a7  mov esi, eax 
005873a9  call dword ptr [edx + 0x34] 
005873ac  test eax, eax 
005873ae  jge 0x5873bf 
005873b0  push 0x34 
005873b2  push 0x40c970 
005873b7  push esi 
005873b8  push eax 
005873b9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005873bf  mov eax, dword ptr [ebp - 0x28] 
005873c2  push eax 
005873c3  lea edx, [ebp - 0x34] 
005873c6  mov dword ptr [ebp - 0x28], 0 
005873cd  mov esi, dword ptr [ebx] 
005873cf  push edx 
005873d0  call edi 
005873d2  push eax 
005873d3  push ebx 
005873d4  call dword ptr [esi + 0x5c] 
005873d7  test eax, eax 
005873d9  jge 0x5879ff 
005873df  jmp 0x5879f0 
005873e4  push 0x5e017c 
005873e9  lea edx, [ebp - 0x64] 
005873ec  push edx 
005873ed  mov dword ptr [ebp - 0x5c], edi 
005873f0  mov dword ptr [ebp - 0x64], 0x8002 
005873f7  call dword ptr [0x5ea3c0] __vbaVarTstEq
005873fd  test ax, ax 
00587400  je 0x587427 
00587402  mov edx, 0x4100d8 
00587407  lea ecx, [ebp - 0x18] 
0058740a  call dword ptr [0x5ea474] __vbaStrCopy
00587410  lea eax, [ebp - 0x18] 
00587413  push eax 
00587414  call 0x5b0550 
00587419  lea ecx, [ebp - 0x18] 
0058741c  call dword ptr [0x5ea510] __vbaFreeStr
00587422  jmp 0x587a37 
00587427  cmp dword ptr [0x5e0574], ebx 
0058742d  jne 0x58743f 
0058742f  push 0x5e0574 
00587434  push 0x402f1c 
00587439  call dword ptr [0x5ea460] __vbaNew2
0058743f  mov edi, dword ptr [0x5e0574] 
00587445  mov edx, 0x5e0438 
0058744a  lea ecx, [ebp - 0x44] 
0058744d  call dword ptr [0x5ea4d0] __vbaVarCopy
00587453  mov ecx, dword ptr [edi] 
00587455  lea edx, [ebp - 0x44] 
00587458  push edx 
00587459  push edi 
0058745a  call dword ptr [ecx + 0x6fc] 
00587460  cmp eax, ebx 
00587462  jge 0x587476 
00587464  push 0x6fc 
00587469  push 0x40cbb8 
0058746e  push edi 
0058746f  push eax 
00587470  call dword ptr [0x5ea324] __vbaHresultCheckObj
00587476  lea ecx, [ebp - 0x44] 
00587479  call dword ptr [0x5ea2d8] __vbaFreeVar
0058747f  cmp dword ptr [0x5e0588], ebx 
00587485  jne 0x587497 
00587487  push 0x5e0588 
0058748c  push 0x4090f8 
00587491  call dword ptr [0x5ea460] __vbaNew2
00587497  mov edi, dword ptr [0x5e0588] 
0058749d  mov eax, dword ptr [edi] 
0058749f  lea ecx, [ebp - 0x44] 
005874a2  push ecx 
005874a3  push edi 
005874a4  call dword ptr [eax + 0x754] 
005874aa  cmp eax, ebx 
005874ac  jge 0x5874c0 
005874ae  push 0x754 
005874b3  push 0x40cc9c 
005874b8  push edi 
005874b9  push eax 
005874ba  call dword ptr [0x5ea324] __vbaHresultCheckObj
005874c0  lea edx, [ebp - 0x44] 
005874c3  push edx 
005874c4  call dword ptr [0x5ea2e8] __vbaStrVarMove
005874ca  mov dword ptr [ebp - 0x4c], eax 
005874cd  mov eax, 8 
005874d2  mov dword ptr [ebp - 0x54], eax 
005874d5  mov dword ptr [ebp - 0x64], eax 
005874d8  mov eax, dword ptr [0x5e0588] 
005874dd  xor edi, edi 
005874df  test eax, eax 
005874e1  mov dword ptr [ebp - 0x5c], 0x4100e8 
005874e8  mov ebx, 0xb 
005874ed  jne 0x587504 
005874ef  push 0x5e0588 
005874f4  push 0x4090f8 
005874f9  call dword ptr [0x5ea460] __vbaNew2
005874ff  mov eax, dword ptr [0x5e0588] 
00587504  mov edx, dword ptr [ebp - 0x54] 
00587507  sub esp, 0x10 
0058750a  mov ecx, esp 
0058750c  mov dword ptr [ecx], edx 
0058750e  mov edx, dword ptr [ebp - 0x50] 
00587511  mov dword ptr [ecx + 4], edx 
00587514  mov edx, dword ptr [ebp - 0x4c] 
00587517  mov dword ptr [ecx + 8], edx 
0058751a  mov edx, dword ptr [ebp - 0x48] 
0058751d  mov dword ptr [ecx + 0xc], edx 
00587520  mov edx, dword ptr [ebp - 0x64] 
00587523  sub esp, 0x10 
00587526  mov ecx, esp 
00587528  mov dword ptr [ecx], edx 
0058752a  mov edx, dword ptr [ebp - 0x60] 
0058752d  mov dword ptr [ecx + 4], edx 
00587530  mov edx, dword ptr [ebp - 0x5c] 
00587533  mov dword ptr [ecx + 8], edx 
00587536  mov edx, dword ptr [ebp - 0x58] 
00587539  mov dword ptr [ecx + 0xc], edx 
0058753c  mov edx, dword ptr [ebp - 0x70] 
0058753f  sub esp, 0x10 
00587542  mov ecx, esp 
00587544  mov dword ptr [ecx], ebx 
00587546  mov dword ptr [ecx + 4], edx 
00587549  mov edx, dword ptr [ebp - 0x68] 
0058754c  push 3 
0058754e  mov dword ptr [ecx + 8], edi 
00587551  push 0x23 
00587553  mov dword ptr [ecx + 0xc], edx 
00587556  mov ecx, dword ptr [eax] 
00587558  push eax 
00587559  call dword ptr [ecx + 0x34c] 
0058755f  mov edi, dword ptr [0x5ea358] 
00587565  push eax 
00587566  lea edx, [ebp - 0x1c] 
00587569  push edx 
0058756a  call edi 
0058756c  push eax 
0058756d  call dword ptr [0x5ea2e4] __vbaLateIdCall
00587573  add esp, 0x3c 
00587576  lea ecx, [ebp - 0x1c] 
00587579  call dword ptr [0x5ea514] __vbaFreeObj
0058757f  lea eax, [ebp - 0x54] 
00587582  push eax 
00587583  lea ecx, [ebp - 0x44] 
00587586  push ecx 
00587587  push 2 
00587589  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058758f  mov eax, dword ptr [0x5e0588] 
00587594  add esp, 0xc 
00587597  test eax, eax 
00587599  jne 0x5875ab 
0058759b  push 0x5e0588 
005875a0  push 0x4090f8 
005875a5  call dword ptr [0x5ea460] __vbaNew2
005875ab  mov ebx, dword ptr [0x5e0588] 
005875b1  mov edx, dword ptr [ebx] 
005875b3  lea eax, [ebp - 0x44] 
005875b6  push eax 
005875b7  push ebx 
005875b8  call dword ptr [edx + 0x754] 
005875be  test eax, eax 
005875c0  jge 0x5875d4 
005875c2  push 0x754 
005875c7  push 0x40cc9c 
005875cc  push ebx 
005875cd  push eax 
005875ce  call dword ptr [0x5ea324] __vbaHresultCheckObj
005875d4  lea ecx, [ebp - 0x44] 
005875d7  push ecx 
005875d8  call dword ptr [0x5ea2e8] __vbaStrVarMove
005875de  mov dword ptr [ebp - 0x4c], eax 
005875e1  mov eax, 8 
005875e6  mov dword ptr [ebp - 0x54], eax 
005875e9  mov dword ptr [ebp - 0x64], eax 
005875ec  mov eax, dword ptr [0x5e0588] 
005875f1  xor ebx, ebx 
005875f3  test eax, eax 
005875f5  mov dword ptr [ebp - 0x5c], 0x41010c 
005875fc  mov dword ptr [ebp - 0x74], 0xb 
00587603  jne 0x58761a 
00587605  push 0x5e0588 
0058760a  push 0x4090f8 
0058760f  call dword ptr [0x5ea460] __vbaNew2
00587615  mov eax, dword ptr [0x5e0588] 
0058761a  mov ecx, dword ptr [ebp - 0x54] 
0058761d  sub esp, 0x10 
00587620  mov edx, esp 
00587622  mov dword ptr [edx], ecx 
00587624  mov ecx, dword ptr [ebp - 0x50] 
00587627  mov dword ptr [edx + 4], ecx 
0058762a  mov ecx, dword ptr [ebp - 0x4c] 
0058762d  mov dword ptr [edx + 8], ecx 
00587630  mov ecx, dword ptr [ebp - 0x48] 
00587633  mov dword ptr [edx + 0xc], ecx 
00587636  mov ecx, dword ptr [ebp - 0x64] 
00587639  sub esp, 0x10 
0058763c  mov edx, esp 
0058763e  mov dword ptr [edx], ecx 
00587640  mov ecx, dword ptr [ebp - 0x60] 
00587643  mov dword ptr [edx + 4], ecx 
00587646  mov ecx, dword ptr [ebp - 0x5c] 
00587649  mov dword ptr [edx + 8], ecx 
0058764c  mov ecx, dword ptr [ebp - 0x58] 
0058764f  mov dword ptr [edx + 0xc], ecx 
00587652  mov ecx, dword ptr [ebp - 0x74] 
00587655  sub esp, 0x10 
00587658  mov edx, esp 
0058765a  mov dword ptr [edx], ecx 
0058765c  mov ecx, dword ptr [ebp - 0x70] 
0058765f  mov dword ptr [edx + 4], ecx 
00587662  mov ecx, dword ptr [ebp - 0x68] 
00587665  push 3 
00587667  mov dword ptr [edx + 8], ebx 
0058766a  push 0x23 
0058766c  mov dword ptr [edx + 0xc], ecx 
0058766f  mov edx, dword ptr [eax] 
00587671  push eax 
00587672  call dword ptr [edx + 0x34c] 
00587678  push eax 
00587679  lea eax, [ebp - 0x1c] 
0058767c  push eax 
0058767d  call edi 
0058767f  push eax 
00587680  call dword ptr [0x5ea2e4] __vbaLateIdCall
00587686  add esp, 0x3c 
00587689  lea ecx, [ebp - 0x1c] 
0058768c  call dword ptr [0x5ea514] __vbaFreeObj
00587692  lea ecx, [ebp - 0x54] 
00587695  push ecx 
00587696  lea edx, [ebp - 0x44] 
00587699  push edx 
0058769a  push 2 
0058769c  call dword ptr [0x5ea2f0] __vbaFreeVarList
005876a2  mov eax, dword ptr [esi] 
005876a4  add esp, 0xc 
005876a7  push esi 
005876a8  call dword ptr [eax + 0x318] 
005876ae  push eax 
005876af  lea ecx, [ebp - 0x2c] 
005876b2  push ecx 
005876b3  call edi 
005876b5  mov ebx, eax 
005876b7  mov edx, dword ptr [ebx] 
005876b9  lea eax, [ebp - 0x30] 
005876bc  push eax 
005876bd  push 5 
005876bf  push ebx 
005876c0  call dword ptr [edx + 0x40] 
005876c3  test eax, eax 
005876c5  jge 0x5876d6 
005876c7  push 0x40 
005876c9  push 0x40dadc 
005876ce  push ebx 
005876cf  push eax 
005876d0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005876d6  mov ecx, dword ptr [ebp - 0x30] 
005876d9  mov edx, dword ptr [esi] 
005876db  push 0x40c928 
005876e0  push 0 
005876e2  push 4 
005876e4  push esi 
005876e5  mov dword ptr [ebp - 0x90], ecx 
005876eb  call dword ptr [edx + 0x344] 
005876f1  push eax 
005876f2  lea eax, [ebp - 0x1c] 
005876f5  push eax 
005876f6  call edi 
005876f8  push eax 
005876f9  lea ecx, [ebp - 0x44] 
005876fc  push ecx 
005876fd  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00587703  add esp, 0x10 
00587706  push eax 
00587707  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058770d  push eax 
0058770e  lea edx, [ebp - 0x20] 
00587711  push edx 
00587712  call edi 
00587714  mov ebx, eax 
00587716  lea ecx, [ebp - 0x24] 
00587719  push ecx 
0058771a  mov eax, 2 
0058771f  lea edx, [ebp - 0x54] 
00587722  push edx 
00587723  mov dword ptr [ebp - 0x4c], eax 
00587726  mov dword ptr [ebp - 0x54], eax 
00587729  mov eax, dword ptr [ebx] 
0058772b  push ebx 
0058772c  call dword ptr [eax + 0x24] 
0058772f  test eax, eax 
00587731  jge 0x587742 
00587733  push 0x24 
00587735  push 0x40c928 
0058773a  push ebx 
0058773b  push eax 
0058773c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00587742  mov eax, dword ptr [ebp - 0x24] 
00587745  mov ecx, dword ptr [eax] 
00587747  lea edx, [ebp - 0x28] 
0058774a  push edx 
0058774b  push eax 
0058774c  mov ebx, eax 
0058774e  call dword ptr [ecx + 0x34] 
00587751  test eax, eax 
00587753  jge 0x587764 
00587755  push 0x34 
00587757  push 0x40c970 
0058775c  push ebx 
0058775d  push eax 
0058775e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00587764  mov eax, dword ptr [ebp - 0x28] 
00587767  mov ecx, dword ptr [ebp - 0x90] 
0058776d  push eax 
0058776e  lea edx, [ebp - 0x34] 
00587771  mov dword ptr [ebp - 0x28], 0 
00587778  mov ebx, dword ptr [ecx] 
0058777a  push edx 
0058777b  call edi 
0058777d  push eax 
0058777e  mov dword ptr [ebp - 0xd8], ebx 
00587784  mov ebx, dword ptr [ebp - 0x90] 
0058778a  mov eax, dword ptr [ebp - 0xd8] 
00587790  push ebx 
00587791  call dword ptr [eax + 0x5c] 
00587794  test eax, eax 
00587796  jge 0x5877a7 
00587798  push 0x5c 
0058779a  push 0x40c980 
0058779f  push ebx 
005877a0  push eax 
005877a1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005877a7  lea ecx, [ebp - 0x30] 
005877aa  push ecx 
005877ab  lea edx, [ebp - 0x34] 
005877ae  push edx 
005877af  lea eax, [ebp - 0x2c] 
005877b2  push eax 
005877b3  lea ecx, [ebp - 0x24] 
005877b6  push ecx 
005877b7  lea edx, [ebp - 0x20] 
005877ba  push edx 
005877bb  lea eax, [ebp - 0x1c] 
005877be  push eax 
005877bf  push 6 
005877c1  call dword ptr [0x5ea300] __vbaFreeObjList
005877c7  add esp, 0x1c 
005877ca  lea ecx, [ebp - 0x54] 
005877cd  push ecx 
005877ce  lea edx, [ebp - 0x44] 
005877d1  push edx 
005877d2  push 2 
005877d4  call dword ptr [0x5ea2f0] __vbaFreeVarList
005877da  mov eax, dword ptr [esi] 
005877dc  add esp, 0xc 
005877df  push esi 
005877e0  call dword ptr [eax + 0x318] 
005877e6  push eax 
005877e7  lea ecx, [ebp - 0x2c] 
005877ea  push ecx 
005877eb  call edi 
005877ed  mov ebx, eax 
005877ef  mov edx, dword ptr [ebx] 
005877f1  lea eax, [ebp - 0x30] 
005877f4  push eax 
005877f5  push 6 
005877f7  push ebx 
005877f8  call dword ptr [edx + 0x40] 
005877fb  test eax, eax 
005877fd  jge 0x58780e 
005877ff  push 0x40 
00587801  push 0x40dadc 
00587806  push ebx 
00587807  push eax 
00587808  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058780e  mov ecx, dword ptr [ebp - 0x30] 
00587811  mov edx, dword ptr [esi] 
00587813  push 0x40c928 
00587818  push 0 
0058781a  push 4 
0058781c  push esi 
0058781d  mov dword ptr [ebp - 0x90], ecx 
00587823  call dword ptr [edx + 0x344] 
00587829  push eax 
0058782a  lea eax, [ebp - 0x1c] 
0058782d  push eax 
0058782e  call edi 
00587830  push eax 
00587831  lea ecx, [ebp - 0x44] 
00587834  push ecx 
00587835  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058783b  add esp, 0x10 
0058783e  push eax 
0058783f  call dword ptr [0x5ea3d4] __vbaCastObjVar
00587845  push eax 
00587846  lea edx, [ebp - 0x20] 
00587849  push edx 
0058784a  call edi 
0058784c  lea ecx, [ebp - 0x24] 
0058784f  push ecx 
00587850  lea edx, [ebp - 0x54] 
00587853  mov ebx, eax 
00587855  push edx 
00587856  mov dword ptr [ebp - 0x4c], 1 
0058785d  mov dword ptr [ebp - 0x54], 2 
00587864  mov eax, dword ptr [ebx] 
00587866  push ebx 
00587867  call dword ptr [eax + 0x24] 
0058786a  test eax, eax 
0058786c  jge 0x58787d 
0058786e  push 0x24 
00587870  push 0x40c928 
00587875  push ebx 
00587876  push eax 
00587877  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058787d  mov eax, dword ptr [ebp - 0x24] 
00587880  mov ecx, dword ptr [eax] 
00587882  lea edx, [ebp - 0x28] 
00587885  push edx 
00587886  push eax 
00587887  mov ebx, eax 
00587889  call dword ptr [ecx + 0x34] 
0058788c  test eax, eax 
0058788e  jge 0x58789f 
00587890  push 0x34 
00587892  push 0x40c970 
00587897  push ebx 
00587898  push eax 
00587899  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058789f  mov eax, dword ptr [ebp - 0x28] 
005878a2  mov ecx, dword ptr [ebp - 0x90] 
005878a8  push eax 
005878a9  lea edx, [ebp - 0x34] 
005878ac  mov dword ptr [ebp - 0x28], 0 
005878b3  mov ebx, dword ptr [ecx] 
005878b5  push edx 
005878b6  call edi 
005878b8  push eax 
005878b9  mov dword ptr [ebp - 0xdc], ebx 
005878bf  mov ebx, dword ptr [ebp - 0x90] 
005878c5  mov eax, dword ptr [ebp - 0xdc] 
005878cb  push ebx 
005878cc  call dword ptr [eax + 0x5c] 
005878cf  test eax, eax 
005878d1  jge 0x5878e2 
005878d3  push 0x5c 
005878d5  push 0x40c980 
005878da  push ebx 
005878db  push eax 
005878dc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005878e2  lea ecx, [ebp - 0x30] 
005878e5  push ecx 
005878e6  lea edx, [ebp - 0x34] 
005878e9  push edx 
005878ea  lea eax, [ebp - 0x2c] 
005878ed  push eax 
005878ee  lea ecx, [ebp - 0x24] 
005878f1  push ecx 
005878f2  lea edx, [ebp - 0x20] 
005878f5  push edx 
005878f6  lea eax, [ebp - 0x1c] 
005878f9  push eax 
005878fa  push 6 
005878fc  call dword ptr [0x5ea300] __vbaFreeObjList
00587902  add esp, 0x1c 
00587905  lea ecx, [ebp - 0x54] 
00587908  push ecx 
00587909  lea edx, [ebp - 0x44] 
0058790c  push edx 
0058790d  push 2 
0058790f  call dword ptr [0x5ea2f0] __vbaFreeVarList
00587915  mov eax, dword ptr [esi] 
00587917  add esp, 0xc 
0058791a  push esi 
0058791b  call dword ptr [eax + 0x318] 
00587921  push eax 
00587922  lea ecx, [ebp - 0x2c] 
00587925  push ecx 
00587926  call edi 
00587928  mov ebx, eax 
0058792a  mov edx, dword ptr [ebx] 
0058792c  lea eax, [ebp - 0x30] 
0058792f  push eax 
00587930  push 7 
00587932  push ebx 
00587933  call dword ptr [edx + 0x40] 
00587936  test eax, eax 
00587938  jge 0x587949 
0058793a  push 0x40 
0058793c  push 0x40dadc 
00587941  push ebx 
00587942  push eax 
00587943  call dword ptr [0x5ea324] __vbaHresultCheckObj
00587949  mov ecx, dword ptr [esi] 
0058794b  mov ebx, dword ptr [ebp - 0x30] 
0058794e  push 0x40c928 
00587953  push 0 
00587955  push 4 
00587957  push esi 
00587958  call dword ptr [ecx + 0x344] 
0058795e  push eax 
0058795f  lea edx, [ebp - 0x1c] 
00587962  push edx 
00587963  call edi 
00587965  push eax 
00587966  lea eax, [ebp - 0x44] 
00587969  push eax 
0058796a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00587970  add esp, 0x10 
00587973  push eax 
00587974  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058797a  push eax 
0058797b  lea ecx, [ebp - 0x20] 
0058797e  push ecx 
0058797f  call edi 
00587981  mov esi, eax 
00587983  lea eax, [ebp - 0x24] 
00587986  push eax 
00587987  lea ecx, [ebp - 0x54] 
0058798a  push ecx 
0058798b  mov dword ptr [ebp - 0x4c], 1 
00587992  mov dword ptr [ebp - 0x54], 2 
00587999  mov edx, dword ptr [esi] 
0058799b  push esi 
0058799c  call dword ptr [edx + 0x24] 
0058799f  test eax, eax 
005879a1  jge 0x5879b2 
005879a3  push 0x24 
005879a5  push 0x40c928 
005879aa  push esi 
005879ab  push eax 
005879ac  call dword ptr [0x5ea324] __vbaHresultCheckObj
005879b2  mov eax, dword ptr [ebp - 0x24] 
005879b5  mov edx, dword ptr [eax] 
005879b7  lea ecx, [ebp - 0x28] 
005879ba  push ecx 
005879bb  push eax 
005879bc  mov esi, eax 
005879be  call dword ptr [edx + 0x34] 
005879c1  test eax, eax 
005879c3  jge 0x5879d4 
005879c5  push 0x34 
005879c7  push 0x40c970 
005879cc  push esi 
005879cd  push eax 
005879ce  call dword ptr [0x5ea324] __vbaHresultCheckObj
005879d4  mov eax, dword ptr [ebp - 0x28] 
005879d7  push eax 
005879d8  lea edx, [ebp - 0x34] 
005879db  mov dword ptr [ebp - 0x28], 0 
005879e2  mov esi, dword ptr [ebx] 
005879e4  push edx 
005879e5  call edi 
005879e7  push eax 
005879e8  push ebx 
005879e9  call dword ptr [esi + 0x5c] 
005879ec  test eax, eax 
005879ee  jge 0x5879ff 
005879f0  push 0x5c 
005879f2  push 0x40c980 
005879f7  push ebx 
005879f8  push eax 
005879f9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005879ff  lea eax, [ebp - 0x30] 
00587a02  push eax 
00587a03  lea ecx, [ebp - 0x34] 
00587a06  push ecx 
00587a07  lea edx, [ebp - 0x2c] 
00587a0a  push edx 
00587a0b  lea eax, [ebp - 0x24] 
00587a0e  push eax 
00587a0f  lea ecx, [ebp - 0x20] 
00587a12  push ecx 
00587a13  lea edx, [ebp - 0x1c] 
00587a16  push edx 
00587a17  push 6 
00587a19  call dword ptr [0x5ea300] __vbaFreeObjList
00587a1f  add esp, 0x1c 
00587a22  lea eax, [ebp - 0x54] 
00587a25  push eax 
00587a26  lea ecx, [ebp - 0x44] 
00587a29  push ecx 
00587a2a  push 2 
00587a2c  call dword ptr [0x5ea2f0] __vbaFreeVarList
00587a32  add esp, 0xc 
00587a35  xor ebx, ebx 
00587a37  mov dword ptr [ebp - 4], ebx 
00587a3a  push 0x587a86 
00587a3f  jmp 0x587a85 
00587a41  lea ecx, [ebp - 0x18] 
00587a44  call dword ptr [0x5ea510] __vbaFreeStr
00587a4a  lea edx, [ebp - 0x34] 
00587a4d  push edx 
00587a4e  lea eax, [ebp - 0x30] 
00587a51  push eax 
00587a52  lea ecx, [ebp - 0x2c] 
00587a55  push ecx 
00587a56  lea edx, [ebp - 0x28] 
00587a59  push edx 
00587a5a  lea eax, [ebp - 0x24] 
00587a5d  push eax 
00587a5e  lea ecx, [ebp - 0x20] 
00587a61  push ecx 
00587a62  lea edx, [ebp - 0x1c] 
00587a65  push edx 
00587a66  push 7 
00587a68  call dword ptr [0x5ea300] __vbaFreeObjList
00587a6e  add esp, 0x20 
00587a71  lea eax, [ebp - 0x54] 
00587a74  push eax 
00587a75  lea ecx, [ebp - 0x44] 
00587a78  push ecx 
00587a79  push 2 
00587a7b  call dword ptr [0x5ea2f0] __vbaFreeVarList
00587a81  add esp, 0xc 
00587a84  ret  
00587a85  ret  
00587a86  mov eax, dword ptr [ebp + 8] 
00587a89  mov edx, dword ptr [eax] 
00587a8b  push eax 
00587a8c  call dword ptr [edx + 8] 
00587a8f  mov ecx, dword ptr [ebp - 0x14] 
00587a92  mov eax, dword ptr [ebp - 4] 
00587a95  pop edi 
00587a96  pop esi 
00587a97  mov dword ptr fs:[0], ecx 
00587a9e  pop ebx 
00587a9f  mov esp, ebp 
00587aa1  pop ebp 
00587aa2  ret 8 
00587aa5  nop  
00587aa6  nop  
00587aa7  nop  
00587aa8  nop  
00587aa9  nop  
00587aaa  nop  
00587aab  nop  
00587aac  nop  
00587aad  nop  
00587aae  nop  
00587aaf  nop  
