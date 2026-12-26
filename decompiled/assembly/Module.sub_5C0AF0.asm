005c0af0  push ebp 
005c0af1  mov ebp, esp 
005c0af3  sub esp, 8 
005c0af6  push 0x402376 
005c0afb  mov eax, dword ptr fs:[0] 
005c0b01  push eax 
005c0b02  mov dword ptr fs:[0], esp 
005c0b09  sub esp, 0x58 
005c0b0c  xor eax, eax 
005c0b0e  push ebx 
005c0b0f  push esi 
005c0b10  mov esi, dword ptr [0x5ea4d0] 
005c0b16  push edi 
005c0b17  mov edx, 0x5e014c 
005c0b1c  lea ecx, [ebp - 0x64] 
005c0b1f  mov dword ptr [ebp - 8], esp 
005c0b22  mov dword ptr [ebp - 4], 0x401f88 
005c0b29  mov dword ptr [ebp - 0x14], eax 
005c0b2c  mov dword ptr [ebp - 0x18], eax 
005c0b2f  mov dword ptr [ebp - 0x28], eax 
005c0b32  mov dword ptr [ebp - 0x38], eax 
005c0b35  mov dword ptr [ebp - 0x48], eax 
005c0b38  mov byte ptr [ebp - 0x4c], al 
005c0b3b  mov dword ptr [ebp - 0x64], eax 
005c0b3e  call esi 
005c0b40  mov edi, dword ptr [0x5ea3c0] 
005c0b46  lea eax, [ebp - 0x64] 
005c0b49  push eax 
005c0b4a  lea ecx, [ebp - 0x38] 
005c0b4d  mov ebx, 0x8008 
005c0b52  push ecx 
005c0b53  mov dword ptr [ebp - 0x30], 0x4108c4 
005c0b5a  mov dword ptr [ebp - 0x38], ebx 
005c0b5d  call edi 
005c0b5f  test ax, ax 
005c0b62  je 0x5c0c0a 
005c0b68  push 0x5e014c 
005c0b6d  call dword ptr [0x5ea4f0] __vbaStrVarCopy
005c0b73  mov edx, eax 
005c0b75  mov ecx, 0x5e0730 
005c0b7a  call dword ptr [0x5ea4e8] __vbaStrMove
005c0b80  mov edx, 0x5e06a0 
005c0b85  mov ecx, 0x5e06e4 
005c0b8a  call esi 
005c0b8c  mov eax, dword ptr [0x5e05b0] 
005c0b91  test eax, eax 
005c0b93  jne 0x5c0baa 
005c0b95  push 0x5e05b0 
005c0b9a  push 0x40802c 
005c0b9f  call dword ptr [0x5ea460] __vbaNew2
005c0ba5  mov eax, dword ptr [0x5e05b0] 
005c0baa  mov edx, dword ptr [eax] 
005c0bac  push eax 
005c0bad  call dword ptr [edx + 0x348] 
005c0bb3  push eax 
005c0bb4  lea eax, [ebp - 0x18] 
005c0bb7  push eax 
005c0bb8  call dword ptr [0x5ea358] __vbaObjSet
005c0bbe  mov edx, dword ptr [0x5e008c] 
005c0bc4  mov esi, eax 
005c0bc6  mov ecx, dword ptr [esi] 
005c0bc8  push edx 
005c0bc9  push esi 
005c0bca  call dword ptr [ecx + 0xac] 
005c0bd0  test eax, eax 
005c0bd2  jge 0x5c0be6 
005c0bd4  push 0xac 
005c0bd9  push 0x40f0ec 
005c0bde  push esi 
005c0bdf  push eax 
005c0be0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c0be6  lea ecx, [ebp - 0x18] 
005c0be9  call dword ptr [0x5ea514] __vbaFreeObj
005c0bef  mov ecx, 1 
005c0bf4  call dword ptr [0x5ea3fc] __vbaUI1I2
005c0bfa  mov byte ptr [ebp - 0x4c], al 
005c0bfd  lea eax, [ebp - 0x4c] 
005c0c00  push eax 
005c0c01  lea ecx, [ebp - 0x28] 
005c0c04  push ecx 
005c0c05  jmp 0x5c134c 
005c0c0a  lea edx, [ebp - 0x64] 
005c0c0d  push edx 
005c0c0e  lea eax, [ebp - 0x38] 
005c0c11  push eax 
005c0c12  mov dword ptr [ebp - 0x30], 0x4120d4 
005c0c19  mov dword ptr [ebp - 0x38], ebx 
005c0c1c  call edi 
005c0c1e  test ax, ax 
005c0c21  je 0x5c0cf0 
005c0c27  mov edi, dword ptr [0x5ea4f0] 
005c0c2d  push 0x5e014c 
005c0c32  call edi 
005c0c34  mov ebx, dword ptr [0x5ea4e8] 
005c0c3a  mov edx, eax 
005c0c3c  mov ecx, 0x5e0730 
005c0c41  call ebx 
005c0c43  mov edx, 0x5e06b0 
005c0c48  mov ecx, 0x5e06e4 
005c0c4d  call esi 
005c0c4f  mov eax, dword ptr [0x5e05b0] 
005c0c54  test eax, eax 
005c0c56  jne 0x5c0c6d 
005c0c58  push 0x5e05b0 
005c0c5d  push 0x40802c 
005c0c62  call dword ptr [0x5ea460] __vbaNew2
005c0c68  mov eax, dword ptr [0x5e05b0] 
005c0c6d  mov ecx, dword ptr [eax] 
005c0c6f  push eax 
005c0c70  call dword ptr [ecx + 0x348] 
005c0c76  push eax 
005c0c77  lea edx, [ebp - 0x18] 
005c0c7a  push edx 
005c0c7b  call dword ptr [0x5ea358] __vbaObjSet
005c0c81  mov ecx, dword ptr [0x5e0090] 
005c0c87  mov esi, eax 
005c0c89  mov eax, dword ptr [esi] 
005c0c8b  push ecx 
005c0c8c  push esi 
005c0c8d  call dword ptr [eax + 0xac] 
005c0c93  test eax, eax 
005c0c95  jge 0x5c0ca9 
005c0c97  push 0xac 
005c0c9c  push 0x40f0ec 
005c0ca1  push esi 
005c0ca2  push eax 
005c0ca3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c0ca9  lea ecx, [ebp - 0x18] 
005c0cac  call dword ptr [0x5ea514] __vbaFreeObj
005c0cb2  mov ecx, 1 
005c0cb7  call dword ptr [0x5ea3fc] __vbaUI1I2
005c0cbd  lea edx, [ebp - 0x4c] 
005c0cc0  mov byte ptr [ebp - 0x4c], al 
005c0cc3  push edx 
005c0cc4  lea eax, [ebp - 0x28] 
005c0cc7  push eax 
005c0cc8  call 0x5bebd0 
005c0ccd  lea ecx, [ebp - 0x28] 
005c0cd0  call dword ptr [0x5ea2d8] __vbaFreeVar
005c0cd6  push 0x5e014c 
005c0cdb  call edi 
005c0cdd  mov edx, eax 
005c0cdf  mov ecx, 0x5e0730 
005c0ce4  call ebx 
005c0ce6  push 0x5c1387 
005c0ceb  jmp 0x5c137d 
005c0cf0  lea ecx, [ebp - 0x64] 
005c0cf3  push ecx 
005c0cf4  lea edx, [ebp - 0x38] 
005c0cf7  push edx 
005c0cf8  mov dword ptr [ebp - 0x30], 0x412348 
005c0cff  mov dword ptr [ebp - 0x38], ebx 
005c0d02  call edi 
005c0d04  test ax, ax 
005c0d07  je 0x5c0d9e 
005c0d0d  push 0x5e014c 
005c0d12  call dword ptr [0x5ea4f0] __vbaStrVarCopy
005c0d18  mov edx, eax 
005c0d1a  mov ecx, 0x5e0730 
005c0d1f  call dword ptr [0x5ea4e8] __vbaStrMove
005c0d25  mov edx, 0x5e065c 
005c0d2a  mov ecx, 0x5e06e4 
005c0d2f  call esi 
005c0d31  mov eax, dword ptr [0x5e05b0] 
005c0d36  test eax, eax 
005c0d38  jne 0x5c0d4f 
005c0d3a  push 0x5e05b0 
005c0d3f  push 0x40802c 
005c0d44  call dword ptr [0x5ea460] __vbaNew2
005c0d4a  mov eax, dword ptr [0x5e05b0] 
005c0d4f  mov ecx, dword ptr [eax] 
005c0d51  push eax 
005c0d52  call dword ptr [ecx + 0x348] 
005c0d58  push eax 
005c0d59  lea edx, [ebp - 0x18] 
005c0d5c  push edx 
005c0d5d  call dword ptr [0x5ea358] __vbaObjSet
005c0d63  mov ecx, dword ptr [0x5e0094] 
005c0d69  mov esi, eax 
005c0d6b  mov eax, dword ptr [esi] 
005c0d6d  push ecx 
005c0d6e  push esi 
005c0d6f  call dword ptr [eax + 0xac] 
005c0d75  test eax, eax 
005c0d77  jge 0x5c0d8b 
005c0d79  push 0xac 
005c0d7e  push 0x40f0ec 
005c0d83  push esi 
005c0d84  push eax 
005c0d85  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c0d8b  lea ecx, [ebp - 0x18] 
005c0d8e  call dword ptr [0x5ea514] __vbaFreeObj
005c0d94  mov ecx, 1 
005c0d99  jmp 0x5c133b 
005c0d9e  lea ecx, [ebp - 0x64] 
005c0da1  push ecx 
005c0da2  lea edx, [ebp - 0x38] 
005c0da5  push edx 
005c0da6  mov dword ptr [ebp - 0x30], 0x412304 
005c0dad  mov dword ptr [ebp - 0x38], ebx 
005c0db0  call edi 
005c0db2  test ax, ax 
005c0db5  je 0x5c0fbf 
005c0dbb  push 0x5e014c 
005c0dc0  call dword ptr [0x5ea4f0] __vbaStrVarCopy
005c0dc6  mov edx, eax 
005c0dc8  mov ecx, 0x5e0730 
005c0dcd  call dword ptr [0x5ea4e8] __vbaStrMove
005c0dd3  mov edx, 0x5e065c 
005c0dd8  mov ecx, 0x5e06e4 
005c0ddd  call esi 
005c0ddf  mov eax, dword ptr [0x5e05b0] 
005c0de4  test eax, eax 
005c0de6  jne 0x5c0dfd 
005c0de8  push 0x5e05b0 
005c0ded  push 0x40802c 
005c0df2  call dword ptr [0x5ea460] __vbaNew2
005c0df8  mov eax, dword ptr [0x5e05b0] 
005c0dfd  mov ecx, dword ptr [eax] 
005c0dff  push eax 
005c0e00  call dword ptr [ecx + 0x348] 
005c0e06  mov ebx, dword ptr [0x5ea358] 
005c0e0c  push eax 
005c0e0d  lea edx, [ebp - 0x18] 
005c0e10  push edx 
005c0e11  call ebx 
005c0e13  mov ecx, dword ptr [0x5e00a0] 
005c0e19  mov esi, eax 
005c0e1b  mov eax, dword ptr [esi] 
005c0e1d  push ecx 
005c0e1e  push esi 
005c0e1f  call dword ptr [eax + 0xac] 
005c0e25  test eax, eax 
005c0e27  jge 0x5c0e3b 
005c0e29  push 0xac 
005c0e2e  push 0x40f0ec 
005c0e33  push esi 
005c0e34  push eax 
005c0e35  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c0e3b  lea ecx, [ebp - 0x18] 
005c0e3e  call dword ptr [0x5ea514] __vbaFreeObj
005c0e44  mov ecx, 1 
005c0e49  call dword ptr [0x5ea3fc] __vbaUI1I2
005c0e4f  lea edx, [ebp - 0x4c] 
005c0e52  mov byte ptr [ebp - 0x4c], al 
005c0e55  push edx 
005c0e56  lea eax, [ebp - 0x28] 
005c0e59  push eax 
005c0e5a  call 0x5bebd0 
005c0e5f  lea ecx, [ebp - 0x28] 
005c0e62  call dword ptr [0x5ea2d8] __vbaFreeVar
005c0e68  mov ecx, dword ptr [ebp + 8] 
005c0e6b  cmp word ptr [ecx], -1 
005c0e6f  jne 0x5c135a 
005c0e75  mov eax, dword ptr [0x5e0588] 
005c0e7a  test eax, eax 
005c0e7c  mov edi, 2 
005c0e81  mov dword ptr [ebp - 0x30], 1 
005c0e88  mov dword ptr [ebp - 0x38], edi 
005c0e8b  mov esi, 0x66 
005c0e90  jne 0x5c0ea7 
005c0e92  push 0x5e0588 
005c0e97  push 0x4090f8 
005c0e9c  call dword ptr [0x5ea460] __vbaNew2
005c0ea2  mov eax, dword ptr [0x5e0588] 
005c0ea7  mov ecx, dword ptr [ebp - 0x38] 
005c0eaa  sub esp, 0x10 
005c0ead  mov edx, esp 
005c0eaf  mov dword ptr [edx], ecx 
005c0eb1  mov ecx, dword ptr [ebp - 0x34] 
005c0eb4  mov dword ptr [edx + 4], ecx 
005c0eb7  mov ecx, dword ptr [ebp - 0x30] 
005c0eba  mov dword ptr [edx + 8], ecx 
005c0ebd  mov ecx, dword ptr [ebp - 0x2c] 
005c0ec0  mov dword ptr [edx + 0xc], ecx 
005c0ec3  mov ecx, dword ptr [ebp - 0x44] 
005c0ec6  sub esp, 0x10 
005c0ec9  mov edx, esp 
005c0ecb  mov dword ptr [edx], edi 
005c0ecd  mov dword ptr [edx + 4], ecx 
005c0ed0  mov ecx, dword ptr [ebp - 0x3c] 
005c0ed3  push 2 
005c0ed5  mov dword ptr [edx + 8], esi 
005c0ed8  push 5 
005c0eda  mov dword ptr [edx + 0xc], ecx 
005c0edd  mov edx, dword ptr [eax] 
005c0edf  push eax 
005c0ee0  call dword ptr [edx + 0x34c] 
005c0ee6  push eax 
005c0ee7  lea eax, [ebp - 0x18] 
005c0eea  push eax 
005c0eeb  call ebx 
005c0eed  push eax 
005c0eee  call dword ptr [0x5ea2e4] __vbaLateIdCall
005c0ef4  mov edi, dword ptr [0x5ea514] 
005c0efa  add esp, 0x2c 
005c0efd  lea ecx, [ebp - 0x18] 
005c0f00  call edi 
005c0f02  mov eax, dword ptr [0x5e0600] 
005c0f07  test eax, eax 
005c0f09  jne 0x5c0f20 
005c0f0b  push 0x5e0600 
005c0f10  push 0x40a204 
005c0f15  call dword ptr [0x5ea460] __vbaNew2
005c0f1b  mov eax, dword ptr [0x5e0600] 
005c0f20  mov ecx, dword ptr [eax] 
005c0f22  push eax 
005c0f23  call dword ptr [ecx + 0x3a4] 
005c0f29  push eax 
005c0f2a  lea edx, [ebp - 0x18] 
005c0f2d  push edx 
005c0f2e  call ebx 
005c0f30  mov esi, eax 
005c0f32  mov ebx, dword ptr [esi] 
005c0f34  push 5 
005c0f36  call dword ptr [0x5ea2b8] __vbaStrI2
005c0f3c  mov edx, eax 
005c0f3e  lea ecx, [ebp - 0x14] 
005c0f41  call dword ptr [0x5ea4e8] __vbaStrMove
005c0f47  push eax 
005c0f48  push esi 
005c0f49  call dword ptr [ebx + 0x134] 
005c0f4f  test eax, eax 
005c0f51  jge 0x5c0f65 
005c0f53  push 0x134 
005c0f58  push 0x40dec4 
005c0f5d  push esi 
005c0f5e  push eax 
005c0f5f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c0f65  lea ecx, [ebp - 0x14] 
005c0f68  call dword ptr [0x5ea510] __vbaFreeStr
005c0f6e  lea ecx, [ebp - 0x18] 
005c0f71  call edi 
005c0f73  mov eax, dword ptr [0x5e0600] 
005c0f78  test eax, eax 
005c0f7a  jne 0x5c0f8c 
005c0f7c  push 0x5e0600 
005c0f81  push 0x40a204 
005c0f86  call dword ptr [0x5ea460] __vbaNew2
005c0f8c  mov esi, dword ptr [0x5e0600] 
005c0f92  mov eax, dword ptr [esi] 
005c0f94  push esi 
005c0f95  call dword ptr [eax + 0x700] 
005c0f9b  test eax, eax 
005c0f9d  jge 0x5c135a 
005c0fa3  push 0x700 
005c0fa8  push 0x40db2c 
005c0fad  push esi 
005c0fae  push eax 
005c0faf  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c0fb5  push 0x5c1387 
005c0fba  jmp 0x5c137d 
005c0fbf  lea ecx, [ebp - 0x64] 
005c0fc2  push ecx 
005c0fc3  lea edx, [ebp - 0x38] 
005c0fc6  push edx 
005c0fc7  mov dword ptr [ebp - 0x30], 0x412394 
005c0fce  mov dword ptr [ebp - 0x38], ebx 
005c0fd1  call edi 
005c0fd3  test ax, ax 
005c0fd6  je 0x5c103a 
005c0fd8  push 0x5e014c 
005c0fdd  call dword ptr [0x5ea4f0] __vbaStrVarCopy
005c0fe3  mov edx, eax 
005c0fe5  mov ecx, 0x5e0730 
005c0fea  call dword ptr [0x5ea4e8] __vbaStrMove
005c0ff0  mov edx, 0x5e0690 
005c0ff5  mov ecx, 0x5e06e4 
005c0ffa  call esi 
005c0ffc  mov eax, dword ptr [0x5e05b0] 
005c1001  test eax, eax 
005c1003  jne 0x5c101a 
005c1005  push 0x5e05b0 
005c100a  push 0x40802c 
005c100f  call dword ptr [0x5ea460] __vbaNew2
005c1015  mov eax, dword ptr [0x5e05b0] 
005c101a  mov ecx, dword ptr [eax] 
005c101c  push eax 
005c101d  call dword ptr [ecx + 0x348] 
005c1023  push eax 
005c1024  lea edx, [ebp - 0x18] 
005c1027  push edx 
005c1028  call dword ptr [0x5ea358] __vbaObjSet
005c102e  mov ecx, dword ptr [0x5e009c] 
005c1034  mov esi, eax 
005c1036  mov eax, dword ptr [esi] 
005c1038  jmp 0x5c10b3 
005c103a  lea ecx, [ebp - 0x64] 
005c103d  push ecx 
005c103e  lea edx, [ebp - 0x38] 
005c1041  push edx 
005c1042  mov dword ptr [ebp - 0x30], 0x41206c 
005c1049  mov dword ptr [ebp - 0x38], ebx 
005c104c  call edi 
005c104e  test ax, ax 
005c1051  je 0x5c10c8 
005c1053  push 0x5e014c 
005c1058  call dword ptr [0x5ea4f0] __vbaStrVarCopy
005c105e  mov edx, eax 
005c1060  mov ecx, 0x5e0730 
005c1065  call dword ptr [0x5ea4e8] __vbaStrMove
005c106b  mov edx, 0x5e06b0 
005c1070  mov ecx, 0x5e06e4 
005c1075  call esi 
005c1077  mov eax, dword ptr [0x5e05b0] 
005c107c  test eax, eax 
005c107e  jne 0x5c1095 
005c1080  push 0x5e05b0 
005c1085  push 0x40802c 
005c108a  call dword ptr [0x5ea460] __vbaNew2
005c1090  mov eax, dword ptr [0x5e05b0] 
005c1095  mov ecx, dword ptr [eax] 
005c1097  push eax 
005c1098  call dword ptr [ecx + 0x348] 
005c109e  push eax 
005c109f  lea edx, [ebp - 0x18] 
005c10a2  push edx 
005c10a3  call dword ptr [0x5ea358] __vbaObjSet
005c10a9  mov ecx, dword ptr [0x5e00a8] 
005c10af  mov esi, eax 
005c10b1  mov eax, dword ptr [esi] 
005c10b3  push ecx 
005c10b4  push esi 
005c10b5  call dword ptr [eax + 0xac] 
005c10bb  test eax, eax 
005c10bd  jge 0x5c11de 
005c10c3  jmp 0x5c11cc 
005c10c8  lea ecx, [ebp - 0x64] 
005c10cb  push ecx 
005c10cc  lea edx, [ebp - 0x38] 
005c10cf  push edx 
005c10d0  mov dword ptr [ebp - 0x30], 0x412374 
005c10d7  mov dword ptr [ebp - 0x38], ebx 
005c10da  call edi 
005c10dc  test ax, ax 
005c10df  je 0x5c1143 
005c10e1  push 0x5e014c 
005c10e6  call dword ptr [0x5ea4f0] __vbaStrVarCopy
005c10ec  mov edx, eax 
005c10ee  mov ecx, 0x5e0730 
005c10f3  call dword ptr [0x5ea4e8] __vbaStrMove
005c10f9  mov edx, 0x5e0680 
005c10fe  mov ecx, 0x5e06e4 
005c1103  call esi 
005c1105  mov eax, dword ptr [0x5e05b0] 
005c110a  test eax, eax 
005c110c  jne 0x5c1123 
005c110e  push 0x5e05b0 
005c1113  push 0x40802c 
005c1118  call dword ptr [0x5ea460] __vbaNew2
005c111e  mov eax, dword ptr [0x5e05b0] 
005c1123  mov ecx, dword ptr [eax] 
005c1125  push eax 
005c1126  call dword ptr [ecx + 0x348] 
005c112c  push eax 
005c112d  lea edx, [ebp - 0x18] 
005c1130  push edx 
005c1131  call dword ptr [0x5ea358] __vbaObjSet
005c1137  mov ecx, dword ptr [0x5e0098] 
005c113d  mov esi, eax 
005c113f  mov eax, dword ptr [esi] 
005c1141  jmp 0x5c11c0 
005c1143  lea ecx, [ebp - 0x64] 
005c1146  push ecx 
005c1147  lea edx, [ebp - 0x38] 
005c114a  push edx 
005c114b  mov dword ptr [ebp - 0x30], 0x4123a8 
005c1152  mov dword ptr [ebp - 0x38], ebx 
005c1155  call edi 
005c1157  test ax, ax 
005c115a  je 0x5c11f1 
005c1160  push 0x5e014c 
005c1165  call dword ptr [0x5ea4f0] __vbaStrVarCopy
005c116b  mov edx, eax 
005c116d  mov ecx, 0x5e0730 
005c1172  call dword ptr [0x5ea4e8] __vbaStrMove
005c1178  mov edx, 0x5e06c0 
005c117d  mov ecx, 0x5e06e4 
005c1182  call esi 
005c1184  mov eax, dword ptr [0x5e05b0] 
005c1189  test eax, eax 
005c118b  jne 0x5c11a2 
005c118d  push 0x5e05b0 
005c1192  push 0x40802c 
005c1197  call dword ptr [0x5ea460] __vbaNew2
005c119d  mov eax, dword ptr [0x5e05b0] 
005c11a2  mov ecx, dword ptr [eax] 
005c11a4  push eax 
005c11a5  call dword ptr [ecx + 0x348] 
005c11ab  push eax 
005c11ac  lea edx, [ebp - 0x18] 
005c11af  push edx 
005c11b0  call dword ptr [0x5ea358] __vbaObjSet
005c11b6  mov ecx, dword ptr [0x5e00a4] 
005c11bc  mov esi, eax 
005c11be  mov eax, dword ptr [esi] 
005c11c0  push ecx 
005c11c1  push esi 
005c11c2  call dword ptr [eax + 0xac] 
005c11c8  test eax, eax 
005c11ca  jge 0x5c11de 
005c11cc  push 0xac 
005c11d1  push 0x40f0ec 
005c11d6  push esi 
005c11d7  push eax 
005c11d8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c11de  lea ecx, [ebp - 0x18] 
005c11e1  call dword ptr [0x5ea514] __vbaFreeObj
005c11e7  mov ecx, 2 
005c11ec  jmp 0x5c133b 
005c11f1  lea ecx, [ebp - 0x64] 
005c11f4  push ecx 
005c11f5  lea edx, [ebp - 0x38] 
005c11f8  push edx 
005c11f9  mov dword ptr [ebp - 0x30], 0x410938 
005c1200  mov dword ptr [ebp - 0x38], ebx 
005c1203  call edi 
005c1205  test ax, ax 
005c1208  je 0x5c127f 
005c120a  push 0x5e014c 
005c120f  call dword ptr [0x5ea4f0] __vbaStrVarCopy
005c1215  mov edx, eax 
005c1217  mov ecx, 0x5e0734 
005c121c  call dword ptr [0x5ea4e8] __vbaStrMove
005c1222  mov edx, 0x5e06d0 
005c1227  mov ecx, 0x5e06e4 
005c122c  call esi 
005c122e  mov eax, dword ptr [0x5e05b0] 
005c1233  test eax, eax 
005c1235  jne 0x5c124c 
005c1237  push 0x5e05b0 
005c123c  push 0x40802c 
005c1241  call dword ptr [0x5ea460] __vbaNew2
005c1247  mov eax, dword ptr [0x5e05b0] 
005c124c  mov ecx, dword ptr [eax] 
005c124e  push eax 
005c124f  call dword ptr [ecx + 0x348] 
005c1255  push eax 
005c1256  lea edx, [ebp - 0x18] 
005c1259  push edx 
005c125a  call dword ptr [0x5ea358] __vbaObjSet
005c1260  mov ecx, dword ptr [0x5e00ac] 
005c1266  mov esi, eax 
005c1268  mov eax, dword ptr [esi] 
005c126a  push ecx 
005c126b  push esi 
005c126c  call dword ptr [eax + 0xac] 
005c1272  test eax, eax 
005c1274  jge 0x5c132d 
005c127a  jmp 0x5c131b 
005c127f  lea ecx, [ebp - 0x64] 
005c1282  push ecx 
005c1283  lea edx, [ebp - 0x38] 
005c1286  push edx 
005c1287  mov dword ptr [ebp - 0x30], 0x4123e0 
005c128e  mov dword ptr [ebp - 0x38], ebx 
005c1291  call edi 
005c1293  test ax, ax 
005c1296  je 0x5c135a 
005c129c  push 0x5e014c 
005c12a1  call dword ptr [0x5ea4f0] __vbaStrVarCopy
005c12a7  mov edx, eax 
005c12a9  mov ecx, 0x5e0734 
005c12ae  call dword ptr [0x5ea4e8] __vbaStrMove
005c12b4  mov ax, word ptr [0x5e06e0] 
005c12ba  lea edx, [ebp - 0x38] 
005c12bd  mov ecx, 0x5e06e4 
005c12c2  mov word ptr [ebp - 0x30], ax 
005c12c6  mov dword ptr [ebp - 0x38], 2 
005c12cd  call dword ptr [0x5ea2cc] __vbaVarMove
005c12d3  mov eax, dword ptr [0x5e05b0] 
005c12d8  test eax, eax 
005c12da  jne 0x5c12f1 
005c12dc  push 0x5e05b0 
005c12e1  push 0x40802c 
005c12e6  call dword ptr [0x5ea460] __vbaNew2
005c12ec  mov eax, dword ptr [0x5e05b0] 
005c12f1  mov ecx, dword ptr [eax] 
005c12f3  push eax 
005c12f4  call dword ptr [ecx + 0x348] 
005c12fa  push eax 
005c12fb  lea edx, [ebp - 0x18] 
005c12fe  push edx 
005c12ff  call dword ptr [0x5ea358] __vbaObjSet
005c1305  mov ecx, dword ptr [0x5e00b0] 
005c130b  mov esi, eax 
005c130d  mov eax, dword ptr [esi] 
005c130f  push ecx 
005c1310  push esi 
005c1311  call dword ptr [eax + 0xac] 
005c1317  test eax, eax 
005c1319  jge 0x5c132d 
005c131b  push 0xac 
005c1320  push 0x40f0ec 
005c1325  push esi 
005c1326  push eax 
005c1327  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c132d  lea ecx, [ebp - 0x18] 
005c1330  call dword ptr [0x5ea514] __vbaFreeObj
005c1336  mov ecx, 3 
005c133b  call dword ptr [0x5ea3fc] __vbaUI1I2
005c1341  lea edx, [ebp - 0x4c] 
005c1344  mov byte ptr [ebp - 0x4c], al 
005c1347  push edx 
005c1348  lea eax, [ebp - 0x28] 
005c134b  push eax 
005c134c  call 0x5bebd0 
005c1351  lea ecx, [ebp - 0x28] 
005c1354  call dword ptr [0x5ea2d8] __vbaFreeVar
005c135a  push 0x5c1387 
005c135f  jmp 0x5c137d 
005c1361  lea ecx, [ebp - 0x14] 
005c1364  call dword ptr [0x5ea510] __vbaFreeStr
005c136a  lea ecx, [ebp - 0x18] 
005c136d  call dword ptr [0x5ea514] __vbaFreeObj
005c1373  lea ecx, [ebp - 0x28] 
005c1376  call dword ptr [0x5ea2d8] __vbaFreeVar
005c137c  ret  
005c137d  lea ecx, [ebp - 0x64] 
005c1380  jmp dword ptr [0x5ea2d8] __vbaFreeVar
005c1386  ret  
005c1387  mov ecx, dword ptr [ebp - 0x10] 
005c138a  pop edi 
005c138b  pop esi 
005c138c  mov dword ptr fs:[0], ecx 
005c1393  pop ebx 
005c1394  mov esp, ebp 
005c1396  pop ebp 
005c1397  ret 4 
005c139a  nop  
005c139b  nop  
005c139c  nop  
005c139d  nop  
005c139e  nop  
005c139f  nop  
