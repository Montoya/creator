00558cb0  push ebp 
00558cb1  mov ebp, esp 
00558cb3  sub esp, 0xc 
00558cb6  push 0x402376 
00558cbb  mov eax, dword ptr fs:[0] 
00558cc1  push eax 
00558cc2  mov dword ptr fs:[0], esp 
00558cc9  sub esp, 0x6c 
00558ccc  push ebx 
00558ccd  push esi 
00558cce  mov esi, dword ptr [ebp + 8] 
00558cd1  push edi 
00558cd2  mov eax, esi 
00558cd4  and esi, 0xfffffffe 
00558cd7  mov ecx, dword ptr [esi] 
00558cd9  mov dword ptr [ebp - 0xc], esp 
00558cdc  and eax, 1 
00558cdf  mov dword ptr [ebp - 8], 0x4010e0 
00558ce6  push esi 
00558ce7  mov dword ptr [ebp - 4], eax 
00558cea  mov dword ptr [ebp + 8], esi 
00558ced  call dword ptr [ecx + 4] 
00558cf0  xor edi, edi 
00558cf2  push 0x5e017c 
00558cf7  lea edx, [ebp - 0x5c] 
00558cfa  mov dword ptr [ebp - 0x5c], edi 
00558cfd  push edx 
00558cfe  mov dword ptr [ebp - 0x18], edi 
00558d01  mov dword ptr [ebp - 0x1c], edi 
00558d04  mov dword ptr [ebp - 0x20], edi 
00558d07  mov dword ptr [ebp - 0x24], edi 
00558d0a  mov dword ptr [ebp - 0x28], edi 
00558d0d  mov dword ptr [ebp - 0x2c], edi 
00558d10  mov dword ptr [ebp - 0x3c], edi 
00558d13  mov dword ptr [ebp - 0x4c], edi 
00558d16  mov dword ptr [ebp - 0x54], 1 
00558d1d  mov dword ptr [ebp - 0x5c], 0x8002 
00558d24  call dword ptr [0x5ea49c] __vbaVarTstNe
00558d2a  test ax, ax 
00558d2d  je 0x558e32 
00558d33  mov eax, dword ptr [esi] 
00558d35  push esi 
00558d36  call dword ptr [eax + 0x310] 
00558d3c  mov edi, dword ptr [0x5ea358] 
00558d42  push eax 
00558d43  lea ecx, [ebp - 0x2c] 
00558d46  push ecx 
00558d47  call edi 
00558d49  mov edx, dword ptr [esi] 
00558d4b  push 0x40c928 
00558d50  push 0 
00558d52  push 4 
00558d54  push esi 
00558d55  mov ebx, eax 
00558d57  call dword ptr [edx + 0x314] 
00558d5d  push eax 
00558d5e  lea eax, [ebp - 0x18] 
00558d61  push eax 
00558d62  call edi 
00558d64  push eax 
00558d65  lea ecx, [ebp - 0x3c] 
00558d68  push ecx 
00558d69  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00558d6f  add esp, 0x10 
00558d72  push eax 
00558d73  call dword ptr [0x5ea3d4] __vbaCastObjVar
00558d79  push eax 
00558d7a  lea edx, [ebp - 0x1c] 
00558d7d  push edx 
00558d7e  call edi 
00558d80  lea ecx, [ebp - 0x20] 
00558d83  push ecx 
00558d84  lea edx, [ebp - 0x4c] 
00558d87  mov esi, eax 
00558d89  push edx 
00558d8a  mov dword ptr [ebp - 0x44], 6 
00558d91  mov dword ptr [ebp - 0x4c], 2 
00558d98  mov eax, dword ptr [esi] 
00558d9a  push esi 
00558d9b  call dword ptr [eax + 0x24] 
00558d9e  test eax, eax 
00558da0  jge 0x558db1 
00558da2  push 0x24 
00558da4  push 0x40c928 
00558da9  push esi 
00558daa  push eax 
00558dab  call dword ptr [0x5ea324] __vbaHresultCheckObj
00558db1  mov eax, dword ptr [ebp - 0x20] 
00558db4  mov ecx, dword ptr [eax] 
00558db6  lea edx, [ebp - 0x24] 
00558db9  push edx 
00558dba  push eax 
00558dbb  mov esi, eax 
00558dbd  call dword ptr [ecx + 0x34] 
00558dc0  test eax, eax 
00558dc2  jge 0x558dd3 
00558dc4  push 0x34 
00558dc6  push 0x40c970 
00558dcb  push esi 
00558dcc  push eax 
00558dcd  call dword ptr [0x5ea324] __vbaHresultCheckObj
00558dd3  mov eax, dword ptr [ebp - 0x24] 
00558dd6  push eax 
00558dd7  lea eax, [ebp - 0x28] 
00558dda  mov dword ptr [ebp - 0x24], 0 
00558de1  mov esi, dword ptr [ebx] 
00558de3  push eax 
00558de4  call edi 
00558de6  push eax 
00558de7  push ebx 
00558de8  call dword ptr [esi + 0x5c] 
00558deb  test eax, eax 
00558ded  jge 0x558dfe 
00558def  push 0x5c 
00558df1  push 0x40c980 
00558df6  push ebx 
00558df7  push eax 
00558df8  call dword ptr [0x5ea324] __vbaHresultCheckObj
00558dfe  lea ecx, [ebp - 0x2c] 
00558e01  push ecx 
00558e02  lea edx, [ebp - 0x28] 
00558e05  push edx 
00558e06  lea eax, [ebp - 0x20] 
00558e09  push eax 
00558e0a  lea ecx, [ebp - 0x1c] 
00558e0d  push ecx 
00558e0e  lea edx, [ebp - 0x18] 
00558e11  push edx 
00558e12  push 5 
00558e14  call dword ptr [0x5ea300] __vbaFreeObjList
00558e1a  add esp, 0x18 
00558e1d  lea eax, [ebp - 0x4c] 
00558e20  push eax 
00558e21  lea ecx, [ebp - 0x3c] 
00558e24  push ecx 
00558e25  push 2 
00558e27  call dword ptr [0x5ea2f0] __vbaFreeVarList
00558e2d  add esp, 0xc 
00558e30  xor edi, edi 
00558e32  mov dword ptr [ebp - 4], edi 
00558e35  push 0x558e74 
00558e3a  jmp 0x558e73 
00558e3c  lea edx, [ebp - 0x2c] 
00558e3f  push edx 
00558e40  lea eax, [ebp - 0x28] 
00558e43  push eax 
00558e44  lea ecx, [ebp - 0x24] 
00558e47  push ecx 
00558e48  lea edx, [ebp - 0x20] 
00558e4b  push edx 
00558e4c  lea eax, [ebp - 0x1c] 
00558e4f  push eax 
00558e50  lea ecx, [ebp - 0x18] 
00558e53  push ecx 
00558e54  push 6 
00558e56  call dword ptr [0x5ea300] __vbaFreeObjList
00558e5c  add esp, 0x1c 
00558e5f  lea edx, [ebp - 0x4c] 
00558e62  push edx 
00558e63  lea eax, [ebp - 0x3c] 
00558e66  push eax 
00558e67  push 2 
00558e69  call dword ptr [0x5ea2f0] __vbaFreeVarList
00558e6f  add esp, 0xc 
00558e72  ret  
00558e73  ret  
00558e74  mov eax, dword ptr [ebp + 8] 
00558e77  mov ecx, dword ptr [eax] 
00558e79  push eax 
00558e7a  call dword ptr [ecx + 8] 
00558e7d  mov ecx, dword ptr [ebp - 0x14] 
00558e80  mov eax, dword ptr [ebp - 4] 
00558e83  pop edi 
00558e84  pop esi 
00558e85  mov dword ptr fs:[0], ecx 
00558e8c  pop ebx 
00558e8d  mov esp, ebp 
00558e8f  pop ebp 
00558e90  ret 0x14 
00558e93  nop  
00558e94  nop  
00558e95  nop  
00558e96  nop  
00558e97  nop  
00558e98  nop  
00558e99  nop  
00558e9a  nop  
00558e9b  nop  
00558e9c  nop  
00558e9d  nop  
00558e9e  nop  
00558e9f  nop  
