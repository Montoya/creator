00555db0  push ebp 
00555db1  mov ebp, esp 
00555db3  sub esp, 0xc 
00555db6  push 0x402376 
00555dbb  mov eax, dword ptr fs:[0] 
00555dc1  push eax 
00555dc2  mov dword ptr fs:[0], esp 
00555dc9  sub esp, 0x6c 
00555dcc  push ebx 
00555dcd  push esi 
00555dce  mov esi, dword ptr [ebp + 8] 
00555dd1  push edi 
00555dd2  mov eax, esi 
00555dd4  and esi, 0xfffffffe 
00555dd7  mov ecx, dword ptr [esi] 
00555dd9  mov dword ptr [ebp - 0xc], esp 
00555ddc  and eax, 1 
00555ddf  mov dword ptr [ebp - 8], 0x401070 
00555de6  push esi 
00555de7  mov dword ptr [ebp - 4], eax 
00555dea  mov dword ptr [ebp + 8], esi 
00555ded  call dword ptr [ecx + 4] 
00555df0  xor edi, edi 
00555df2  push 0x5e017c 
00555df7  lea edx, [ebp - 0x5c] 
00555dfa  mov dword ptr [ebp - 0x5c], edi 
00555dfd  push edx 
00555dfe  mov dword ptr [ebp - 0x18], edi 
00555e01  mov dword ptr [ebp - 0x1c], edi 
00555e04  mov dword ptr [ebp - 0x20], edi 
00555e07  mov dword ptr [ebp - 0x24], edi 
00555e0a  mov dword ptr [ebp - 0x28], edi 
00555e0d  mov dword ptr [ebp - 0x2c], edi 
00555e10  mov dword ptr [ebp - 0x3c], edi 
00555e13  mov dword ptr [ebp - 0x4c], edi 
00555e16  mov dword ptr [ebp - 0x54], 1 
00555e1d  mov dword ptr [ebp - 0x5c], 0x8002 
00555e24  call dword ptr [0x5ea49c] __vbaVarTstNe
00555e2a  test ax, ax 
00555e2d  je 0x555f32 
00555e33  mov eax, dword ptr [esi] 
00555e35  push esi 
00555e36  call dword ptr [eax + 0x2fc] 
00555e3c  mov edi, dword ptr [0x5ea358] 
00555e42  push eax 
00555e43  lea ecx, [ebp - 0x2c] 
00555e46  push ecx 
00555e47  call edi 
00555e49  mov edx, dword ptr [esi] 
00555e4b  push 0x40c928 
00555e50  push 0 
00555e52  push 4 
00555e54  push esi 
00555e55  mov ebx, eax 
00555e57  call dword ptr [edx + 0x308] 
00555e5d  push eax 
00555e5e  lea eax, [ebp - 0x18] 
00555e61  push eax 
00555e62  call edi 
00555e64  push eax 
00555e65  lea ecx, [ebp - 0x3c] 
00555e68  push ecx 
00555e69  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00555e6f  add esp, 0x10 
00555e72  push eax 
00555e73  call dword ptr [0x5ea3d4] __vbaCastObjVar
00555e79  push eax 
00555e7a  lea edx, [ebp - 0x1c] 
00555e7d  push edx 
00555e7e  call edi 
00555e80  lea ecx, [ebp - 0x20] 
00555e83  push ecx 
00555e84  lea edx, [ebp - 0x4c] 
00555e87  mov esi, eax 
00555e89  push edx 
00555e8a  mov dword ptr [ebp - 0x44], 8 
00555e91  mov dword ptr [ebp - 0x4c], 2 
00555e98  mov eax, dword ptr [esi] 
00555e9a  push esi 
00555e9b  call dword ptr [eax + 0x24] 
00555e9e  test eax, eax 
00555ea0  jge 0x555eb1 
00555ea2  push 0x24 
00555ea4  push 0x40c928 
00555ea9  push esi 
00555eaa  push eax 
00555eab  call dword ptr [0x5ea324] __vbaHresultCheckObj
00555eb1  mov eax, dword ptr [ebp - 0x20] 
00555eb4  mov ecx, dword ptr [eax] 
00555eb6  lea edx, [ebp - 0x24] 
00555eb9  push edx 
00555eba  push eax 
00555ebb  mov esi, eax 
00555ebd  call dword ptr [ecx + 0x34] 
00555ec0  test eax, eax 
00555ec2  jge 0x555ed3 
00555ec4  push 0x34 
00555ec6  push 0x40c970 
00555ecb  push esi 
00555ecc  push eax 
00555ecd  call dword ptr [0x5ea324] __vbaHresultCheckObj
00555ed3  mov eax, dword ptr [ebp - 0x24] 
00555ed6  push eax 
00555ed7  lea eax, [ebp - 0x28] 
00555eda  mov dword ptr [ebp - 0x24], 0 
00555ee1  mov esi, dword ptr [ebx] 
00555ee3  push eax 
00555ee4  call edi 
00555ee6  push eax 
00555ee7  push ebx 
00555ee8  call dword ptr [esi + 0x5c] 
00555eeb  test eax, eax 
00555eed  jge 0x555efe 
00555eef  push 0x5c 
00555ef1  push 0x40c980 
00555ef6  push ebx 
00555ef7  push eax 
00555ef8  call dword ptr [0x5ea324] __vbaHresultCheckObj
00555efe  lea ecx, [ebp - 0x2c] 
00555f01  push ecx 
00555f02  lea edx, [ebp - 0x28] 
00555f05  push edx 
00555f06  lea eax, [ebp - 0x20] 
00555f09  push eax 
00555f0a  lea ecx, [ebp - 0x1c] 
00555f0d  push ecx 
00555f0e  lea edx, [ebp - 0x18] 
00555f11  push edx 
00555f12  push 5 
00555f14  call dword ptr [0x5ea300] __vbaFreeObjList
00555f1a  add esp, 0x18 
00555f1d  lea eax, [ebp - 0x4c] 
00555f20  push eax 
00555f21  lea ecx, [ebp - 0x3c] 
00555f24  push ecx 
00555f25  push 2 
00555f27  call dword ptr [0x5ea2f0] __vbaFreeVarList
00555f2d  add esp, 0xc 
00555f30  xor edi, edi 
00555f32  mov dword ptr [ebp - 4], edi 
00555f35  push 0x555f74 
00555f3a  jmp 0x555f73 
00555f3c  lea edx, [ebp - 0x2c] 
00555f3f  push edx 
00555f40  lea eax, [ebp - 0x28] 
00555f43  push eax 
00555f44  lea ecx, [ebp - 0x24] 
00555f47  push ecx 
00555f48  lea edx, [ebp - 0x20] 
00555f4b  push edx 
00555f4c  lea eax, [ebp - 0x1c] 
00555f4f  push eax 
00555f50  lea ecx, [ebp - 0x18] 
00555f53  push ecx 
00555f54  push 6 
00555f56  call dword ptr [0x5ea300] __vbaFreeObjList
00555f5c  add esp, 0x1c 
00555f5f  lea edx, [ebp - 0x4c] 
00555f62  push edx 
00555f63  lea eax, [ebp - 0x3c] 
00555f66  push eax 
00555f67  push 2 
00555f69  call dword ptr [0x5ea2f0] __vbaFreeVarList
00555f6f  add esp, 0xc 
00555f72  ret  
00555f73  ret  
00555f74  mov eax, dword ptr [ebp + 8] 
00555f77  mov ecx, dword ptr [eax] 
00555f79  push eax 
00555f7a  call dword ptr [ecx + 8] 
00555f7d  mov ecx, dword ptr [ebp - 0x14] 
00555f80  mov eax, dword ptr [ebp - 4] 
00555f83  pop edi 
00555f84  pop esi 
00555f85  mov dword ptr fs:[0], ecx 
00555f8c  pop ebx 
00555f8d  mov esp, ebp 
00555f8f  pop ebp 
00555f90  ret 0x14 
00555f93  nop  
00555f94  nop  
00555f95  nop  
00555f96  nop  
00555f97  nop  
00555f98  nop  
00555f99  nop  
00555f9a  nop  
00555f9b  nop  
00555f9c  nop  
00555f9d  nop  
00555f9e  nop  
00555f9f  nop  
