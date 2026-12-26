00599cc0  push ebp 
00599cc1  mov ebp, esp 
00599cc3  sub esp, 8 
00599cc6  push 0x402376 
00599ccb  mov eax, dword ptr fs:[0] 
00599cd1  push eax 
00599cd2  mov dword ptr fs:[0], esp 
00599cd9  sub esp, 0x44 
00599cdc  mov eax, dword ptr [0x5e0574] 
00599ce1  push ebx 
00599ce2  push esi 
00599ce3  push edi 
00599ce4  xor edi, edi 
00599ce6  cmp eax, edi 
00599ce8  mov dword ptr [ebp - 8], esp 
00599ceb  mov dword ptr [ebp - 4], 0x401a50 
00599cf2  mov dword ptr [ebp - 0x14], edi 
00599cf5  mov dword ptr [ebp - 0x24], edi 
00599cf8  mov dword ptr [ebp - 0x44], edi 
00599cfb  jne 0x599d12 
00599cfd  push 0x5e0574 
00599d02  push 0x402f1c 
00599d07  call dword ptr [0x5ea460] __vbaNew2
00599d0d  mov eax, dword ptr [0x5e0574] 
00599d12  mov ecx, dword ptr [eax] 
00599d14  push edi 
00599d15  push 8 
00599d17  push eax 
00599d18  call dword ptr [ecx + 0x2fc] 
00599d1e  push eax 
00599d1f  lea edx, [ebp - 0x14] 
00599d22  push edx 
00599d23  call dword ptr [0x5ea358] __vbaObjSet
00599d29  push eax 
00599d2a  call dword ptr [0x5ea2e4] __vbaLateIdCall
00599d30  add esp, 0xc 
00599d33  lea ecx, [ebp - 0x14] 
00599d36  call dword ptr [0x5ea514] __vbaFreeObj
00599d3c  cmp dword ptr [0x5e0574], edi 
00599d42  jne 0x599d54 
00599d44  push 0x5e0574 
00599d49  push 0x402f1c 
00599d4e  call dword ptr [0x5ea460] __vbaNew2
00599d54  mov esi, dword ptr [0x5e0574] 
00599d5a  mov edx, 0x5e03f8 
00599d5f  lea ecx, [ebp - 0x24] 
00599d62  call dword ptr [0x5ea4d0] __vbaVarCopy
00599d68  mov eax, dword ptr [esi] 
00599d6a  lea ecx, [ebp - 0x24] 
00599d6d  push ecx 
00599d6e  push esi 
00599d6f  call dword ptr [eax + 0x6fc] 
00599d75  cmp eax, edi 
00599d77  jge 0x599d8b 
00599d79  push 0x6fc 
00599d7e  push 0x40cbb8 
00599d83  push esi 
00599d84  push eax 
00599d85  call dword ptr [0x5ea324] __vbaHresultCheckObj
00599d8b  lea ecx, [ebp - 0x24] 
00599d8e  call dword ptr [0x5ea2d8] __vbaFreeVar
00599d94  mov ebx, dword ptr [0x5ea37c] 
00599d9a  push 0x5e03f8 
00599d9f  call dword ptr [0x5ea4a0] __vbaI4Var
00599da5  mov esi, eax 
00599da7  mov eax, dword ptr [0x5e0574] 
00599dac  test eax, eax 
00599dae  mov edi, 3 
00599db3  jne 0x599dca 
00599db5  push 0x5e0574 
00599dba  push 0x402f1c 
00599dbf  call dword ptr [0x5ea460] __vbaNew2
00599dc5  mov eax, dword ptr [0x5e0574] 
00599dca  mov ecx, dword ptr [ebp - 0x30] 
00599dcd  sub esp, 0x10 
00599dd0  mov edx, esp 
00599dd2  mov dword ptr [edx], edi 
00599dd4  mov dword ptr [edx + 4], ecx 
00599dd7  mov ecx, dword ptr [ebp - 0x28] 
00599dda  push 1 
00599ddc  mov dword ptr [edx + 8], esi 
00599ddf  push 0x14 
00599de1  mov dword ptr [edx + 0xc], ecx 
00599de4  mov edx, dword ptr [eax] 
00599de6  push eax 
00599de7  call dword ptr [edx + 0x2fc] 
00599ded  push eax 
00599dee  lea eax, [ebp - 0x14] 
00599df1  push eax 
00599df2  call dword ptr [0x5ea358] __vbaObjSet
00599df8  push eax 
00599df9  lea ecx, [ebp - 0x24] 
00599dfc  push ecx 
00599dfd  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00599e03  add esp, 0x20 
00599e06  push eax 
00599e07  call ebx 
00599e09  lea ecx, [ebp - 0x14] 
00599e0c  mov si, ax 
00599e0f  call dword ptr [0x5ea514] __vbaFreeObj
00599e15  lea ecx, [ebp - 0x24] 
00599e18  call dword ptr [0x5ea2d8] __vbaFreeVar
00599e1e  test si, si 
00599e21  jne 0x599d9a 
00599e27  mov eax, dword ptr [0x5e0588] 
00599e2c  xor esi, esi 
00599e2e  test eax, eax 
00599e30  mov edi, 2 
00599e35  mov ebx, 0x17 
00599e3a  jne 0x599e51 
00599e3c  push 0x5e0588 
00599e41  push 0x4090f8 
00599e46  call dword ptr [0x5ea460] __vbaNew2
00599e4c  mov eax, dword ptr [0x5e0588] 
00599e51  mov ecx, dword ptr [ebp - 0x30] 
00599e54  sub esp, 0x10 
00599e57  mov edx, esp 
00599e59  mov dword ptr [edx], edi 
00599e5b  mov dword ptr [edx + 4], ecx 
00599e5e  mov ecx, dword ptr [ebp - 0x28] 
00599e61  mov dword ptr [edx + 8], esi 
00599e64  mov dword ptr [edx + 0xc], ecx 
00599e67  sub esp, 0x10 
00599e6a  mov edx, esp 
00599e6c  mov ecx, 2 
00599e71  mov dword ptr [edx], ecx 
00599e73  mov ecx, dword ptr [ebp - 0x40] 
00599e76  mov dword ptr [edx + 4], ecx 
00599e79  mov ecx, dword ptr [ebp - 0x38] 
00599e7c  push 2 
00599e7e  mov dword ptr [edx + 8], ebx 
00599e81  push 5 
00599e83  mov dword ptr [edx + 0xc], ecx 
00599e86  mov edx, dword ptr [eax] 
00599e88  push eax 
00599e89  call dword ptr [edx + 0x34c] 
00599e8f  mov esi, dword ptr [0x5ea358] 
00599e95  push eax 
00599e96  lea eax, [ebp - 0x14] 
00599e99  push eax 
00599e9a  call esi 
00599e9c  mov edi, dword ptr [0x5ea2e4] 
00599ea2  push eax 
00599ea3  call edi 
00599ea5  mov ebx, dword ptr [0x5ea514] 
00599eab  add esp, 0x2c 
00599eae  lea ecx, [ebp - 0x14] 
00599eb1  call ebx 
00599eb3  mov eax, dword ptr [0x5e0628] 
00599eb8  test eax, eax 
00599eba  jne 0x599ed1 
00599ebc  push 0x5e0628 
00599ec1  push 0x402d6c 
00599ec6  call dword ptr [0x5ea460] __vbaNew2
00599ecc  mov eax, dword ptr [0x5e0628] 
00599ed1  mov ecx, dword ptr [eax] 
00599ed3  push 0 
00599ed5  push 8 
00599ed7  push eax 
00599ed8  call dword ptr [ecx + 0x2fc] 
00599ede  push eax 
00599edf  lea edx, [ebp - 0x14] 
00599ee2  push edx 
00599ee3  call esi 
00599ee5  push eax 
00599ee6  call edi 
00599ee8  add esp, 0xc 
00599eeb  lea ecx, [ebp - 0x14] 
00599eee  call ebx 
00599ef0  mov eax, dword ptr [0x5e0574] 
00599ef5  test eax, eax 
00599ef7  jne 0x599f0e 
00599ef9  push 0x5e0574 
00599efe  push 0x402f1c 
00599f03  call dword ptr [0x5ea460] __vbaNew2
00599f09  mov eax, dword ptr [0x5e0574] 
00599f0e  mov ecx, dword ptr [eax] 
00599f10  push 0 
00599f12  push 8 
00599f14  push eax 
00599f15  call dword ptr [ecx + 0x2fc] 
00599f1b  push eax 
00599f1c  lea edx, [ebp - 0x14] 
00599f1f  push edx 
00599f20  call esi 
00599f22  push eax 
00599f23  call edi 
00599f25  add esp, 0xc 
00599f28  lea ecx, [ebp - 0x14] 
00599f2b  call ebx 
00599f2d  mov eax, dword ptr [0x5e136c] 
00599f32  test eax, eax 
00599f34  jne 0x599f46 
00599f36  push 0x5e136c 
00599f3b  push 0x40c8e8 
00599f40  call dword ptr [0x5ea460] __vbaNew2
00599f46  mov eax, dword ptr [0x5e0628] 
00599f4b  test eax, eax 
00599f4d  mov esi, dword ptr [0x5e136c] 
00599f53  jne 0x599f65 
00599f55  push 0x5e0628 
00599f5a  push 0x402d6c 
00599f5f  call dword ptr [0x5ea460] __vbaNew2
00599f65  mov eax, dword ptr [0x5e0628] 
00599f6a  mov edi, dword ptr [esi] 
00599f6c  push eax 
00599f6d  lea ecx, [ebp - 0x14] 
00599f70  push ecx 
00599f71  call dword ptr [0x5ea364] __vbaObjSetAddref
00599f77  push eax 
00599f78  push esi 
00599f79  call dword ptr [edi + 0x10] 
00599f7c  test eax, eax 
00599f7e  jge 0x599f8f 
00599f80  push 0x10 
00599f82  push 0x40c8d8 
00599f87  push esi 
00599f88  push eax 
00599f89  call dword ptr [0x5ea324] __vbaHresultCheckObj
00599f8f  lea ecx, [ebp - 0x14] 
00599f92  call ebx 
00599f94  mov eax, dword ptr [0x5e136c] 
00599f99  test eax, eax 
00599f9b  jne 0x599fad 
00599f9d  push 0x5e136c 
00599fa2  push 0x40c8e8 
00599fa7  call dword ptr [0x5ea460] __vbaNew2
00599fad  mov eax, dword ptr [0x5e0574] 
00599fb2  test eax, eax 
00599fb4  mov esi, dword ptr [0x5e136c] 
00599fba  jne 0x599fcc 
00599fbc  push 0x5e0574 
00599fc1  push 0x402f1c 
00599fc6  call dword ptr [0x5ea460] __vbaNew2
00599fcc  mov edx, dword ptr [0x5e0574] 
00599fd2  mov edi, dword ptr [esi] 
00599fd4  push edx 
00599fd5  lea eax, [ebp - 0x14] 
00599fd8  push eax 
00599fd9  call dword ptr [0x5ea364] __vbaObjSetAddref
00599fdf  push eax 
00599fe0  push esi 
00599fe1  call dword ptr [edi + 0x10] 
00599fe4  test eax, eax 
00599fe6  jge 0x599ff7 
00599fe8  push 0x10 
00599fea  push 0x40c8d8 
00599fef  push esi 
00599ff0  push eax 
00599ff1  call dword ptr [0x5ea324] __vbaHresultCheckObj
00599ff7  lea ecx, [ebp - 0x14] 
00599ffa  call ebx 
00599ffc  mov eax, dword ptr [0x5e0810] 
0059a001  test eax, eax 
0059a003  jne 0x59a015 
0059a005  push 0x5e0810 
0059a00a  push 0x404834 
0059a00f  call dword ptr [0x5ea460] __vbaNew2
0059a015  mov esi, dword ptr [0x5e0810] 
0059a01b  mov edi, dword ptr [esi] 
0059a01d  sub esp, 0x10 
0059a020  mov ebx, esp 
0059a022  mov ecx, 0xa 
0059a027  mov dword ptr [ebx], ecx 
0059a029  mov dword ptr [ebp - 0x34], ecx 
0059a02c  mov ecx, dword ptr [ebp - 0x40] 
0059a02f  mov dword ptr [ebx + 4], ecx 
0059a032  mov eax, 0x80020004 
0059a037  mov dword ptr [ebx + 8], eax 
0059a03a  mov edx, eax 
0059a03c  mov eax, dword ptr [ebp - 0x38] 
0059a03f  mov dword ptr [ebx + 0xc], eax 
0059a042  mov eax, dword ptr [ebp - 0x34] 
0059a045  mov ebx, dword ptr [ebp - 0x30] 
0059a048  sub esp, 0x10 
0059a04b  mov ecx, esp 
0059a04d  mov dword ptr [ecx], eax 
0059a04f  mov dword ptr [ecx + 4], ebx 
0059a052  mov dword ptr [ecx + 8], edx 
0059a055  mov dword ptr [ebp - 0x54], edi 
0059a058  mov edi, dword ptr [ebp - 0x28] 
0059a05b  mov dword ptr [ecx + 0xc], edi 
0059a05e  mov ecx, dword ptr [ebp - 0x54] 
0059a061  push esi 
0059a062  call dword ptr [ecx + 0x2b0] 
0059a068  test eax, eax 
0059a06a  jge 0x59a07e 
0059a06c  push 0x2b0 
0059a071  push 0x4109a4 
0059a076  push esi 
0059a077  push eax 
0059a078  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059a07e  mov eax, dword ptr [0x5e0588] 
0059a083  xor esi, esi 
0059a085  test eax, eax 
0059a087  jne 0x59a09e 
0059a089  push 0x5e0588 
0059a08e  push 0x4090f8 
0059a093  call dword ptr [0x5ea460] __vbaNew2
0059a099  mov eax, dword ptr [0x5e0588] 
0059a09e  sub esp, 0x10 
0059a0a1  mov edx, esp 
0059a0a3  mov ecx, 0xb 
0059a0a8  mov dword ptr [edx], ecx 
0059a0aa  mov ecx, dword ptr [eax] 
0059a0ac  mov dword ptr [edx + 4], ebx 
0059a0af  push 0x80010007 
0059a0b4  mov dword ptr [edx + 8], esi 
0059a0b7  push eax 
0059a0b8  mov dword ptr [edx + 0xc], edi 
0059a0bb  call dword ptr [ecx + 0x34c] 
0059a0c1  mov edi, dword ptr [0x5ea358] 
0059a0c7  push eax 
0059a0c8  lea edx, [ebp - 0x14] 
0059a0cb  push edx 
0059a0cc  call edi 
0059a0ce  push eax 
0059a0cf  call dword ptr [0x5ea4fc] __vbaLateIdSt
0059a0d5  lea ecx, [ebp - 0x14] 
0059a0d8  call dword ptr [0x5ea514] __vbaFreeObj
0059a0de  mov eax, dword ptr [0x5e05d8] 
0059a0e3  test eax, eax 
0059a0e5  jne 0x59a0f7 
0059a0e7  push 0x5e05d8 
0059a0ec  push 0x403f60 
0059a0f1  call dword ptr [0x5ea460] __vbaNew2
0059a0f7  mov esi, dword ptr [0x5e05d8] 
0059a0fd  mov eax, dword ptr [esi] 
0059a0ff  push 0 
0059a101  push esi 
0059a102  call dword ptr [eax + 0x94] 
0059a108  test eax, eax 
0059a10a  jge 0x59a122 
0059a10c  mov ebx, dword ptr [0x5ea324] 
0059a112  push 0x94 
0059a117  push 0x40d840 
0059a11c  push esi 
0059a11d  push eax 
0059a11e  call ebx 
0059a120  jmp 0x59a128 
0059a122  mov ebx, dword ptr [0x5ea324] 
0059a128  mov eax, dword ptr [0x5e05d8] 
0059a12d  test eax, eax 
0059a12f  jne 0x59a146 
0059a131  push 0x5e05d8 
0059a136  push 0x403f60 
0059a13b  call dword ptr [0x5ea460] __vbaNew2
0059a141  mov eax, dword ptr [0x5e05d8] 
0059a146  mov ecx, dword ptr [eax] 
0059a148  push eax 
0059a149  call dword ptr [ecx + 0x300] 
0059a14f  push eax 
0059a150  lea edx, [ebp - 0x14] 
0059a153  push edx 
0059a154  call edi 
0059a156  mov esi, eax 
0059a158  mov eax, dword ptr [esi] 
0059a15a  push 0 
0059a15c  push esi 
0059a15d  call dword ptr [eax + 0x5c] 
0059a160  test eax, eax 
0059a162  jge 0x59a16f 
0059a164  push 0x5c 
0059a166  push 0x40e0fc 
0059a16b  push esi 
0059a16c  push eax 
0059a16d  call ebx 
0059a16f  lea ecx, [ebp - 0x14] 
0059a172  call dword ptr [0x5ea514] __vbaFreeObj
0059a178  mov edx, dword ptr [0x5e0074] 
0059a17e  mov ecx, 0x5e0074 
0059a183  call dword ptr [0x5ea474] __vbaStrCopy
0059a189  mov eax, dword ptr [0x5e0810] 
0059a18e  test eax, eax 
0059a190  jne 0x59a1a2 
0059a192  push 0x5e0810 
0059a197  push 0x404834 
0059a19c  call dword ptr [0x5ea460] __vbaNew2
0059a1a2  mov esi, dword ptr [0x5e0810] 
0059a1a8  mov ecx, dword ptr [esi] 
0059a1aa  push esi 
0059a1ab  call dword ptr [ecx + 0x6fc] 
0059a1b1  test eax, eax 
0059a1b3  jge 0x59a1c3 
0059a1b5  push 0x6fc 
0059a1ba  push 0x4109d4 
0059a1bf  push esi 
0059a1c0  push eax 
0059a1c1  call ebx 
0059a1c3  push 0x59a1de 
0059a1c8  jmp 0x59a1dd 
0059a1ca  lea ecx, [ebp - 0x14] 
0059a1cd  call dword ptr [0x5ea514] __vbaFreeObj
0059a1d3  lea ecx, [ebp - 0x24] 
0059a1d6  call dword ptr [0x5ea2d8] __vbaFreeVar
0059a1dc  ret  
0059a1dd  ret  
0059a1de  mov ecx, dword ptr [ebp - 0x10] 
0059a1e1  pop edi 
0059a1e2  pop esi 
0059a1e3  xor eax, eax 
0059a1e5  mov dword ptr fs:[0], ecx 
0059a1ec  pop ebx 
0059a1ed  mov esp, ebp 
0059a1ef  pop ebp 
0059a1f0  ret 4 
0059a1f3  nop  
0059a1f4  nop  
0059a1f5  nop  
0059a1f6  nop  
0059a1f7  nop  
0059a1f8  nop  
0059a1f9  nop  
0059a1fa  nop  
0059a1fb  nop  
0059a1fc  nop  
0059a1fd  nop  
0059a1fe  nop  
0059a1ff  nop  
