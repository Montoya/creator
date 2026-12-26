00564c90  push ebp 
00564c91  mov ebp, esp 
00564c93  sub esp, 0xc 
00564c96  push 0x402376 
00564c9b  mov eax, dword ptr fs:[0] 
00564ca1  push eax 
00564ca2  mov dword ptr fs:[0], esp 
00564ca9  sub esp, 0x38 
00564cac  push ebx 
00564cad  push esi 
00564cae  push edi 
00564caf  mov edi, dword ptr [ebp + 8] 
00564cb2  mov eax, edi 
00564cb4  and edi, 0xfffffffe 
00564cb7  mov ecx, dword ptr [edi] 
00564cb9  mov dword ptr [ebp - 0xc], esp 
00564cbc  and eax, 1 
00564cbf  mov dword ptr [ebp - 8], 0x4011d8 
00564cc6  push edi 
00564cc7  mov dword ptr [ebp - 4], eax 
00564cca  mov dword ptr [ebp + 8], edi 
00564ccd  call dword ptr [ecx + 4] 
00564cd0  xor esi, esi 
00564cd2  mov dword ptr [ebp - 0x3c], esi 
00564cd5  lea edx, [ebp - 0x3c] 
00564cd8  mov ecx, 0x5e063c 
00564cdd  mov dword ptr [ebp - 0x18], esi 
00564ce0  mov dword ptr [ebp - 0x1c], esi 
00564ce3  mov dword ptr [ebp - 0x2c], esi 
00564ce6  mov dword ptr [ebp - 0x34], esi 
00564ce9  mov dword ptr [ebp - 0x3c], 2 
00564cf0  call dword ptr [0x5ea2cc] __vbaVarMove
00564cf6  push 0x5e017c 
00564cfb  lea edx, [ebp - 0x3c] 
00564cfe  push edx 
00564cff  mov dword ptr [ebp - 0x34], 1 
00564d06  mov dword ptr [ebp - 0x3c], 0x8002 
00564d0d  call dword ptr [0x5ea3c0] __vbaVarTstEq
00564d13  test ax, ax 
00564d16  je 0x564d3d 
00564d18  mov edx, 0x40e9b8 
00564d1d  lea ecx, [ebp - 0x18] 
00564d20  call dword ptr [0x5ea474] __vbaStrCopy
00564d26  lea eax, [ebp - 0x18] 
00564d29  push eax 
00564d2a  call 0x5b0550 
00564d2f  lea ecx, [ebp - 0x18] 
00564d32  call dword ptr [0x5ea510] __vbaFreeStr
00564d38  jmp 0x564e76 
00564d3d  mov word ptr [0x5e0072], si 
00564d44  call 0x5abb80 
00564d49  mov eax, dword ptr [0x5e0574] 
00564d4e  cmp eax, esi 
00564d50  jne 0x564d67 
00564d52  push 0x5e0574 
00564d57  push 0x402f1c 
00564d5c  call dword ptr [0x5ea460] __vbaNew2
00564d62  mov eax, dword ptr [0x5e0574] 
00564d67  mov ecx, dword ptr [eax] 
00564d69  push esi 
00564d6a  push 8 
00564d6c  push eax 
00564d6d  call dword ptr [ecx + 0x2fc] 
00564d73  mov ebx, dword ptr [0x5ea358] 
00564d79  push eax 
00564d7a  lea edx, [ebp - 0x1c] 
00564d7d  push edx 
00564d7e  call ebx 
00564d80  push eax 
00564d81  call dword ptr [0x5ea2e4] __vbaLateIdCall
00564d87  add esp, 0xc 
00564d8a  lea ecx, [ebp - 0x1c] 
00564d8d  call dword ptr [0x5ea514] __vbaFreeObj
00564d93  cmp dword ptr [0x5e0574], esi 
00564d99  jne 0x564dab 
00564d9b  push 0x5e0574 
00564da0  push 0x402f1c 
00564da5  call dword ptr [0x5ea460] __vbaNew2
00564dab  mov esi, dword ptr [0x5e0574] 
00564db1  mov edx, 0x5e04c8 
00564db6  lea ecx, [ebp - 0x2c] 
00564db9  call dword ptr [0x5ea4d0] __vbaVarCopy
00564dbf  mov eax, dword ptr [esi] 
00564dc1  lea ecx, [ebp - 0x2c] 
00564dc4  push ecx 
00564dc5  push esi 
00564dc6  call dword ptr [eax + 0x6fc] 
00564dcc  test eax, eax 
00564dce  jge 0x564de2 
00564dd0  push 0x6fc 
00564dd5  push 0x40cbb8 
00564dda  push esi 
00564ddb  push eax 
00564ddc  call dword ptr [0x5ea324] __vbaHresultCheckObj
00564de2  lea ecx, [ebp - 0x2c] 
00564de5  call dword ptr [0x5ea2d8] __vbaFreeVar
00564deb  mov edx, dword ptr [edi] 
00564ded  push edi 
00564dee  call dword ptr [edx + 0x320] 
00564df4  push eax 
00564df5  lea eax, [ebp - 0x1c] 
00564df8  push eax 
00564df9  call ebx 
00564dfb  mov esi, eax 
00564dfd  mov ebx, dword ptr [esi] 
00564dff  push 0 
00564e01  call dword ptr [0x5ea2b8] __vbaStrI2
00564e07  mov edx, eax 
00564e09  lea ecx, [ebp - 0x18] 
00564e0c  call dword ptr [0x5ea4e8] __vbaStrMove
00564e12  push eax 
00564e13  push esi 
00564e14  call dword ptr [ebx + 0x74] 
00564e17  test eax, eax 
00564e19  jge 0x564e2a 
00564e1b  push 0x74 
00564e1d  push 0x40e0fc 
00564e22  push esi 
00564e23  push eax 
00564e24  call dword ptr [0x5ea324] __vbaHresultCheckObj
00564e2a  lea ecx, [ebp - 0x18] 
00564e2d  call dword ptr [0x5ea510] __vbaFreeStr
00564e33  mov ebx, dword ptr [0x5ea514] 
00564e39  lea ecx, [ebp - 0x1c] 
00564e3c  call ebx 
00564e3e  mov ecx, dword ptr [edi] 
00564e40  push edi 
00564e41  call dword ptr [ecx + 0x320] 
00564e47  push eax 
00564e48  lea edx, [ebp - 0x1c] 
00564e4b  push edx 
00564e4c  call dword ptr [0x5ea358] __vbaObjSet
00564e52  mov esi, eax 
00564e54  mov eax, dword ptr [esi] 
00564e56  push -1 
00564e58  push esi 
00564e59  call dword ptr [eax + 0x5c] 
00564e5c  test eax, eax 
00564e5e  jge 0x564e6f 
00564e60  push 0x5c 
00564e62  push 0x40e0fc 
00564e67  push esi 
00564e68  push eax 
00564e69  call dword ptr [0x5ea324] __vbaHresultCheckObj
00564e6f  lea ecx, [ebp - 0x1c] 
00564e72  call ebx 
00564e74  xor esi, esi 
00564e76  mov dword ptr [ebp - 4], esi 
00564e79  push 0x564e9d 
00564e7e  jmp 0x564e9c 
00564e80  lea ecx, [ebp - 0x18] 
00564e83  call dword ptr [0x5ea510] __vbaFreeStr
00564e89  lea ecx, [ebp - 0x1c] 
00564e8c  call dword ptr [0x5ea514] __vbaFreeObj
00564e92  lea ecx, [ebp - 0x2c] 
00564e95  call dword ptr [0x5ea2d8] __vbaFreeVar
00564e9b  ret  
00564e9c  ret  
00564e9d  mov eax, dword ptr [ebp + 8] 
00564ea0  mov ecx, dword ptr [eax] 
00564ea2  push eax 
00564ea3  call dword ptr [ecx + 8] 
00564ea6  mov ecx, dword ptr [ebp - 0x14] 
00564ea9  mov eax, dword ptr [ebp - 4] 
00564eac  pop edi 
00564ead  pop esi 
00564eae  mov dword ptr fs:[0], ecx 
00564eb5  pop ebx 
00564eb6  mov esp, ebp 
00564eb8  pop ebp 
00564eb9  ret 4 
00564ebc  nop  
00564ebd  nop  
00564ebe  nop  
00564ebf  nop  
