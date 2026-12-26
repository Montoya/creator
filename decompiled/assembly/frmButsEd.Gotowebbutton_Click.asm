00566a20  push ebp 
00566a21  mov ebp, esp 
00566a23  sub esp, 0x14 
00566a26  push 0x402376 
00566a2b  mov eax, dword ptr fs:[0] 
00566a31  push eax 
00566a32  mov dword ptr fs:[0], esp 
00566a39  sub esp, 0xc0 
00566a3f  push ebx 
00566a40  push esi 
00566a41  push edi 
00566a42  mov dword ptr [ebp - 0x14], esp 
00566a45  mov dword ptr [ebp - 0x10], 0x4012f8 
00566a4c  mov esi, dword ptr [ebp + 8] 
00566a4f  mov eax, esi 
00566a51  and eax, 1 
00566a54  mov dword ptr [ebp - 0xc], eax 
00566a57  and esi, 0xfffffffe 
00566a5a  mov dword ptr [ebp + 8], esi 
00566a5d  xor ebx, ebx 
00566a5f  mov dword ptr [ebp - 8], ebx 
00566a62  mov ecx, dword ptr [esi] 
00566a64  push esi 
00566a65  call dword ptr [ecx + 4] 
00566a68  mov dword ptr [ebp - 0x20], ebx 
00566a6b  mov dword ptr [ebp - 0x30], ebx 
00566a6e  mov dword ptr [ebp - 0x34], ebx 
00566a71  mov dword ptr [ebp - 0x44], ebx 
00566a74  mov dword ptr [ebp - 0x54], ebx 
00566a77  mov dword ptr [ebp - 0x58], ebx 
00566a7a  mov dword ptr [ebp - 0x5c], ebx 
00566a7d  mov dword ptr [ebp - 0x60], ebx 
00566a80  mov dword ptr [ebp - 0x64], ebx 
00566a83  mov dword ptr [ebp - 0x68], ebx 
00566a86  mov dword ptr [ebp - 0x6c], ebx 
00566a89  mov dword ptr [ebp - 0x70], ebx 
00566a8c  mov dword ptr [ebp - 0x80], ebx 
00566a8f  mov dword ptr [ebp - 0x90], ebx 
00566a95  mov dword ptr [ebp - 0xa0], ebx 
00566a9b  mov dword ptr [ebp - 0xa4], ebx 
00566aa1  mov dword ptr [ebp - 0xa8], ebx 
00566aa7  mov dword ptr [ebp - 0x98], 1 
00566ab1  mov dword ptr [ebp - 0xa0], 0x8002 
00566abb  push 0x5e017c 
00566ac0  lea edx, [ebp - 0xa0] 
00566ac6  push edx 
00566ac7  call dword ptr [0x5ea3c0] __vbaVarTstEq
00566acd  test ax, ax 
00566ad0  je 0x566af7 
00566ad2  mov edx, 0x40ea50 
00566ad7  lea ecx, [ebp - 0x58] 
00566ada  call dword ptr [0x5ea474] __vbaStrCopy
00566ae0  lea eax, [ebp - 0x58] 
00566ae3  push eax 
00566ae4  call 0x5b0550 
00566ae9  lea ecx, [ebp - 0x58] 
00566aec  call dword ptr [0x5ea510] __vbaFreeStr
00566af2  jmp 0x566f73 
00566af7  call 0x5abb80 
00566afc  mov ecx, dword ptr [esi] 
00566afe  push esi 
00566aff  call dword ptr [ecx + 0x310] 
00566b05  push eax 
00566b06  lea edx, [ebp - 0x5c] 
00566b09  push edx 
00566b0a  mov edi, dword ptr [0x5ea358] 
00566b10  call edi 
00566b12  mov dword ptr [ebp - 0xac], eax 
00566b18  mov edx, dword ptr [eax] 
00566b1a  push ebx 
00566b1b  mov dword ptr [ebp - 0xd8], edx 
00566b21  call dword ptr [0x5ea2b8] __vbaStrI2
00566b27  mov edx, eax 
00566b29  lea ecx, [ebp - 0x58] 
00566b2c  call dword ptr [0x5ea4e8] __vbaStrMove
00566b32  push eax 
00566b33  mov ebx, dword ptr [ebp - 0xac] 
00566b39  push ebx 
00566b3a  mov eax, dword ptr [ebp - 0xd8] 
00566b40  call dword ptr [eax + 0x74] 
00566b43  test eax, eax 
00566b45  jge 0x566b56 
00566b47  push 0x74 
00566b49  push 0x40e0fc 
00566b4e  push ebx 
00566b4f  push eax 
00566b50  call dword ptr [0x5ea324] __vbaHresultCheckObj
00566b56  lea ecx, [ebp - 0x58] 
00566b59  call dword ptr [0x5ea510] __vbaFreeStr
00566b5f  lea ecx, [ebp - 0x5c] 
00566b62  call dword ptr [0x5ea514] __vbaFreeObj
00566b68  mov ecx, dword ptr [esi] 
00566b6a  push esi 
00566b6b  call dword ptr [ecx + 0x310] 
00566b71  push eax 
00566b72  lea edx, [ebp - 0x5c] 
00566b75  push edx 
00566b76  call edi 
00566b78  mov ebx, eax 
00566b7a  mov eax, dword ptr [ebx] 
00566b7c  push -1 
00566b7e  push ebx 
00566b7f  call dword ptr [eax + 0x5c] 
00566b82  test eax, eax 
00566b84  jge 0x566b95 
00566b86  push 0x5c 
00566b88  push 0x40e0fc 
00566b8d  push ebx 
00566b8e  push eax 
00566b8f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00566b95  lea ecx, [ebp - 0x5c] 
00566b98  mov ebx, dword ptr [0x5ea514] 
00566b9e  call ebx 
00566ba0  mov eax, dword ptr [0x5e0574] 
00566ba5  test eax, eax 
00566ba7  jne 0x566bbe 
00566ba9  push 0x5e0574 
00566bae  push 0x402f1c 
00566bb3  call dword ptr [0x5ea460] __vbaNew2
00566bb9  mov eax, dword ptr [0x5e0574] 
00566bbe  push 0 
00566bc0  push 8 
00566bc2  mov ecx, dword ptr [eax] 
00566bc4  push eax 
00566bc5  call dword ptr [ecx + 0x2fc] 
00566bcb  push eax 
00566bcc  lea edx, [ebp - 0x5c] 
00566bcf  push edx 
00566bd0  call edi 
00566bd2  push eax 
00566bd3  call dword ptr [0x5ea2e4] __vbaLateIdCall
00566bd9  add esp, 0xc 
00566bdc  lea ecx, [ebp - 0x5c] 
00566bdf  call ebx 
00566be1  mov eax, dword ptr [0x5e0574] 
00566be6  test eax, eax 
00566be8  jne 0x566bfa 
00566bea  push 0x5e0574 
00566bef  push 0x402f1c 
00566bf4  call dword ptr [0x5ea460] __vbaNew2
00566bfa  mov ebx, dword ptr [0x5e0574] 
00566c00  mov edx, 0x5e0388 
00566c05  lea ecx, [ebp - 0x80] 
00566c08  call dword ptr [0x5ea4d0] __vbaVarCopy
00566c0e  mov eax, dword ptr [ebx] 
00566c10  lea ecx, [ebp - 0x80] 
00566c13  push ecx 
00566c14  push ebx 
00566c15  call dword ptr [eax + 0x6fc] 
00566c1b  test eax, eax 
00566c1d  jge 0x566c31 
00566c1f  push 0x6fc 
00566c24  push 0x40cbb8 
00566c29  push ebx 
00566c2a  push eax 
00566c2b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00566c31  lea ecx, [ebp - 0x80] 
00566c34  call dword ptr [0x5ea2d8] __vbaFreeVar
00566c3a  mov edx, 0x40ea80 
00566c3f  lea ecx, [ebp - 0x58] 
00566c42  call dword ptr [0x5ea474] __vbaStrCopy
00566c48  mov dword ptr [ebp - 0xa8], 0x80000000 
00566c52  lea edx, [ebp - 0x20] 
00566c55  push edx 
00566c56  lea eax, [ebp - 0x58] 
00566c59  push eax 
00566c5a  lea ecx, [ebp - 0xa8] 
00566c60  push ecx 
00566c61  call 0x5ac310 
00566c66  mov edx, eax 
00566c68  mov ecx, 0x5e0054 
00566c6d  call dword ptr [0x5ea4e8] __vbaStrMove
00566c73  lea ecx, [ebp - 0x58] 
00566c76  call dword ptr [0x5ea510] __vbaFreeStr
00566c7c  push 1 
00566c7e  call dword ptr [0x5ea354] __vbaOnError
00566c84  cmp word ptr [0x5e029c], 0 
00566c8c  jne 0x566f73 
00566c92  mov edx, dword ptr [0x5e0054] 
00566c98  push edx 
00566c99  push 0x40eabc 
00566c9e  call dword ptr [0x5ea318] __vbaStrCat
00566ca4  mov dword ptr [ebp - 0x78], eax 
00566ca7  mov dword ptr [ebp - 0x80], 8 
00566cae  push 3 
00566cb0  lea eax, [ebp - 0x80] 
00566cb3  push eax 
00566cb4  call dword ptr [0x5ea3f8] rtcShell
00566cba  fstp qword ptr [ebp - 0x98] 
00566cc0  mov dword ptr [ebp - 0xa0], 5 
00566cca  lea edx, [ebp - 0xa0] 
00566cd0  lea ecx, [ebp - 0x54] 
00566cd3  mov ebx, dword ptr [0x5ea2cc] 
00566cd9  call ebx 
00566cdb  lea ecx, [ebp - 0x80] 
00566cde  call dword ptr [0x5ea2d8] __vbaFreeVar
00566ce4  mov dword ptr [ebp - 0x98], 0xffffffff 
00566cee  mov dword ptr [ebp - 0xa0], 0xb 
00566cf8  lea edx, [ebp - 0xa0] 
00566cfe  lea ecx, [ebp - 0x30] 
00566d01  call ebx 
00566d03  mov ecx, dword ptr [esi] 
00566d05  push esi 
00566d06  call dword ptr [ecx + 0x334] 
00566d0c  push eax 
00566d0d  lea edx, [ebp - 0x70] 
00566d10  push edx 
00566d11  call edi 
00566d13  mov dword ptr [ebp - 0xbc], eax 
00566d19  push 0x40c928 
00566d1e  push 0 
00566d20  push 4 
00566d22  mov eax, dword ptr [esi] 
00566d24  push esi 
00566d25  call dword ptr [eax + 0x3ac] 
00566d2b  push eax 
00566d2c  lea ecx, [ebp - 0x5c] 
00566d2f  push ecx 
00566d30  call edi 
00566d32  push eax 
00566d33  lea edx, [ebp - 0x80] 
00566d36  push edx 
00566d37  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00566d3d  add esp, 0x10 
00566d40  push eax 
00566d41  call dword ptr [0x5ea3d4] __vbaCastObjVar
00566d47  push eax 
00566d48  lea eax, [ebp - 0x60] 
00566d4b  push eax 
00566d4c  call edi 
00566d4e  mov ebx, eax 
00566d50  mov dword ptr [ebp - 0x88], 1 
00566d5a  mov dword ptr [ebp - 0x90], 2 
00566d64  mov ecx, dword ptr [ebx] 
00566d66  lea edx, [ebp - 0x64] 
00566d69  push edx 
00566d6a  lea eax, [ebp - 0x90] 
00566d70  push eax 
00566d71  push ebx 
00566d72  call dword ptr [ecx + 0x24] 
00566d75  test eax, eax 
00566d77  jge 0x566d88 
00566d79  push 0x24 
00566d7b  push 0x40c928 
00566d80  push ebx 
00566d81  push eax 
00566d82  call dword ptr [0x5ea324] __vbaHresultCheckObj
00566d88  mov eax, dword ptr [ebp - 0x64] 
00566d8b  mov ebx, eax 
00566d8d  mov ecx, dword ptr [eax] 
00566d8f  lea edx, [ebp - 0x68] 
00566d92  push edx 
00566d93  push eax 
00566d94  call dword ptr [ecx + 0x34] 
00566d97  test eax, eax 
00566d99  jge 0x566daa 
00566d9b  push 0x34 
00566d9d  push 0x40c970 
00566da2  push ebx 
00566da3  push eax 
00566da4  call dword ptr [0x5ea324] __vbaHresultCheckObj
00566daa  mov eax, dword ptr [ebp - 0x68] 
00566dad  mov dword ptr [ebp - 0x68], 0 
00566db4  mov ecx, dword ptr [ebp - 0xbc] 
00566dba  mov ebx, dword ptr [ecx] 
00566dbc  push eax 
00566dbd  lea edx, [ebp - 0x6c] 
00566dc0  push edx 
00566dc1  call edi 
00566dc3  push eax 
00566dc4  mov dword ptr [ebp - 0xdc], ebx 
00566dca  mov ebx, dword ptr [ebp - 0xbc] 
00566dd0  push ebx 
00566dd1  mov eax, dword ptr [ebp - 0xdc] 
00566dd7  call dword ptr [eax + 0x5c] 
00566dda  test eax, eax 
00566ddc  jge 0x566ded 
00566dde  push 0x5c 
00566de0  push 0x40c980 
00566de5  push ebx 
00566de6  push eax 
00566de7  call dword ptr [0x5ea324] __vbaHresultCheckObj
00566ded  lea ecx, [ebp - 0x70] 
00566df0  push ecx 
00566df1  lea edx, [ebp - 0x6c] 
00566df4  push edx 
00566df5  lea eax, [ebp - 0x64] 
00566df8  push eax 
00566df9  lea ecx, [ebp - 0x60] 
00566dfc  push ecx 
00566dfd  lea edx, [ebp - 0x5c] 
00566e00  push edx 
00566e01  push 5 
00566e03  call dword ptr [0x5ea300] __vbaFreeObjList
00566e09  add esp, 0x18 
00566e0c  lea eax, [ebp - 0x90] 
00566e12  push eax 
00566e13  lea ecx, [ebp - 0x80] 
00566e16  push ecx 
00566e17  push 2 
00566e19  call dword ptr [0x5ea2f0] __vbaFreeVarList
00566e1f  add esp, 0xc 
00566e22  mov edx, dword ptr [esi] 
00566e24  push esi 
00566e25  call dword ptr [edx + 0x310] 
00566e2b  push eax 
00566e2c  lea eax, [ebp - 0x5c] 
00566e2f  push eax 
00566e30  call edi 
00566e32  mov esi, eax 
00566e34  mov ecx, dword ptr [esi] 
00566e36  push 0 
00566e38  push esi 
00566e39  call dword ptr [ecx + 0x5c] 
00566e3c  test eax, eax 
00566e3e  jge 0x566e4f 
00566e40  push 0x5c 
00566e42  push 0x40e0fc 
00566e47  push esi 
00566e48  push eax 
00566e49  call dword ptr [0x5ea324] __vbaHresultCheckObj
00566e4f  lea ecx, [ebp - 0x5c] 
00566e52  call dword ptr [0x5ea514] __vbaFreeObj
00566e58  jmp 0x566f73 
00566e5d  mov dword ptr [ebp - 0xa4], 3 
00566e67  lea edx, [ebp - 0xa4] 
00566e6d  push edx 
00566e6e  call 0x5ac710 
00566e73  mov edx, eax 
00566e75  lea ecx, [ebp - 0x58] 
00566e78  call dword ptr [0x5ea4e8] __vbaStrMove
00566e7e  lea ecx, [ebp - 0x58] 
00566e81  call dword ptr [0x5ea510] __vbaFreeStr
00566e87  mov eax, dword ptr [ebp + 8] 
00566e8a  mov ecx, dword ptr [eax] 
00566e8c  push eax 
00566e8d  call dword ptr [ecx + 0x310] 
00566e93  push eax 
00566e94  lea edx, [ebp - 0x5c] 
00566e97  push edx 
00566e98  call dword ptr [0x5ea358] __vbaObjSet
00566e9e  mov esi, eax 
00566ea0  mov eax, dword ptr [esi] 
00566ea2  push 0 
00566ea4  push esi 
00566ea5  call dword ptr [eax + 0x5c] 
00566ea8  test eax, eax 
00566eaa  jge 0x566ebb 
00566eac  push 0x5c 
00566eae  push 0x40e0fc 
00566eb3  push esi 
00566eb4  push eax 
00566eb5  call dword ptr [0x5ea324] __vbaHresultCheckObj
00566ebb  lea ecx, [ebp - 0x5c] 
00566ebe  call dword ptr [0x5ea514] __vbaFreeObj
00566ec4  mov eax, dword ptr [0x5e07c0] 
00566ec9  test eax, eax 
00566ecb  jne 0x566edd 
00566ecd  push 0x5e07c0 
00566ed2  push 0x40373c 
00566ed7  call dword ptr [0x5ea460] __vbaNew2
00566edd  mov esi, dword ptr [0x5e07c0] 
00566ee3  mov eax, 0x80020004 
00566ee8  mov dword ptr [ebp - 0x98], eax 
00566eee  mov ecx, 0xa 
00566ef3  mov dword ptr [ebp - 0xa0], ecx 
00566ef9  mov edx, dword ptr [esi] 
00566efb  sub esp, 0x10 
00566efe  mov edi, esp 
00566f00  mov dword ptr [edi], ecx 
00566f02  mov ecx, dword ptr [ebp - 0x9c] 
00566f08  mov dword ptr [edi + 4], ecx 
00566f0b  mov dword ptr [edi + 8], eax 
00566f0e  mov eax, dword ptr [ebp - 0x94] 
00566f14  mov dword ptr [edi + 0xc], eax 
00566f17  sub esp, 0x10 
00566f1a  mov ecx, esp 
00566f1c  mov eax, dword ptr [ebp - 0x44] 
00566f1f  mov dword ptr [ecx], eax 
00566f21  mov eax, dword ptr [ebp - 0x40] 
00566f24  mov dword ptr [ecx + 4], eax 
00566f27  mov eax, dword ptr [ebp - 0x3c] 
00566f2a  mov dword ptr [ecx + 8], eax 
00566f2d  mov eax, dword ptr [ebp - 0x38] 
00566f30  mov dword ptr [ecx + 0xc], eax 
00566f33  push esi 
00566f34  call dword ptr [edx + 0x2b0] 
00566f3a  test eax, eax 
00566f3c  jge 0x566f50 
00566f3e  push 0x2b0 
00566f43  push 0x40eaf0 
00566f48  push esi 
00566f49  push eax 
00566f4a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00566f50  mov dword ptr [ebp - 0x98], 0 
00566f5a  mov dword ptr [ebp - 0xa0], 0xb 
00566f64  lea edx, [ebp - 0xa0] 
00566f6a  lea ecx, [ebp - 0x30] 
00566f6d  call dword ptr [0x5ea2cc] __vbaVarMove
00566f73  call dword ptr [0x5ea344] __vbaExitProc
00566f79  wait  
00566f7a  push 0x566fea 
00566f7f  jmp 0x566fc4 
00566f81  lea ecx, [ebp - 0x58] 
00566f84  call dword ptr [0x5ea510] __vbaFreeStr
00566f8a  lea ecx, [ebp - 0x70] 
00566f8d  push ecx 
00566f8e  lea edx, [ebp - 0x6c] 
00566f91  push edx 
00566f92  lea eax, [ebp - 0x68] 
00566f95  push eax 
00566f96  lea ecx, [ebp - 0x64] 
00566f99  push ecx 
00566f9a  lea edx, [ebp - 0x60] 
00566f9d  push edx 
00566f9e  lea eax, [ebp - 0x5c] 
00566fa1  push eax 
00566fa2  push 6 
00566fa4  call dword ptr [0x5ea300] __vbaFreeObjList
00566faa  add esp, 0x1c 
00566fad  lea ecx, [ebp - 0x90] 
00566fb3  push ecx 
00566fb4  lea edx, [ebp - 0x80] 
00566fb7  push edx 
00566fb8  push 2 
00566fba  call dword ptr [0x5ea2f0] __vbaFreeVarList
00566fc0  add esp, 0xc 
00566fc3  ret  
00566fc4  lea ecx, [ebp - 0x20] 
00566fc7  mov edi, dword ptr [0x5ea510] 
00566fcd  call edi 
00566fcf  lea ecx, [ebp - 0x30] 
00566fd2  mov esi, dword ptr [0x5ea2d8] 
00566fd8  call esi 
00566fda  lea ecx, [ebp - 0x34] 
00566fdd  call edi 
00566fdf  lea ecx, [ebp - 0x44] 
00566fe2  call esi 
00566fe4  lea ecx, [ebp - 0x54] 
00566fe7  jmp esi 
00566fe9  ret  
00566fea  mov eax, dword ptr [ebp + 8] 
00566fed  mov ecx, dword ptr [eax] 
00566fef  push eax 
00566ff0  call dword ptr [ecx + 8] 
00566ff3  mov eax, dword ptr [ebp - 0xc] 
00566ff6  mov ecx, dword ptr [ebp - 0x1c] 
00566ff9  mov dword ptr fs:[0], ecx 
00567000  pop edi 
00567001  pop esi 
00567002  pop ebx 
00567003  mov esp, ebp 
00567005  pop ebp 
00567006  ret 4 
00567009  nop  
0056700a  nop  
0056700b  nop  
0056700c  nop  
0056700d  nop  
0056700e  nop  
0056700f  nop  
