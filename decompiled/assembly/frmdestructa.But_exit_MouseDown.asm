00555bc0  push ebp 
00555bc1  mov ebp, esp 
00555bc3  sub esp, 0xc 
00555bc6  push 0x402376 
00555bcb  mov eax, dword ptr fs:[0] 
00555bd1  push eax 
00555bd2  mov dword ptr fs:[0], esp 
00555bd9  sub esp, 0x6c 
00555bdc  push ebx 
00555bdd  push esi 
00555bde  mov esi, dword ptr [ebp + 8] 
00555be1  push edi 
00555be2  mov eax, esi 
00555be4  and esi, 0xfffffffe 
00555be7  mov ecx, dword ptr [esi] 
00555be9  mov dword ptr [ebp - 0xc], esp 
00555bec  and eax, 1 
00555bef  mov dword ptr [ebp - 8], 0x401060 
00555bf6  push esi 
00555bf7  mov dword ptr [ebp - 4], eax 
00555bfa  mov dword ptr [ebp + 8], esi 
00555bfd  call dword ptr [ecx + 4] 
00555c00  xor edi, edi 
00555c02  push 0x5e017c 
00555c07  lea edx, [ebp - 0x5c] 
00555c0a  mov dword ptr [ebp - 0x5c], edi 
00555c0d  push edx 
00555c0e  mov dword ptr [ebp - 0x18], edi 
00555c11  mov dword ptr [ebp - 0x1c], edi 
00555c14  mov dword ptr [ebp - 0x20], edi 
00555c17  mov dword ptr [ebp - 0x24], edi 
00555c1a  mov dword ptr [ebp - 0x28], edi 
00555c1d  mov dword ptr [ebp - 0x2c], edi 
00555c20  mov dword ptr [ebp - 0x3c], edi 
00555c23  mov dword ptr [ebp - 0x4c], edi 
00555c26  mov dword ptr [ebp - 0x54], 1 
00555c2d  mov dword ptr [ebp - 0x5c], 0x8002 
00555c34  call dword ptr [0x5ea49c] __vbaVarTstNe
00555c3a  test ax, ax 
00555c3d  je 0x555d42 
00555c43  mov eax, dword ptr [esi] 
00555c45  push esi 
00555c46  call dword ptr [eax + 0x2fc] 
00555c4c  mov edi, dword ptr [0x5ea358] 
00555c52  push eax 
00555c53  lea ecx, [ebp - 0x2c] 
00555c56  push ecx 
00555c57  call edi 
00555c59  mov edx, dword ptr [esi] 
00555c5b  push 0x40c928 
00555c60  push 0 
00555c62  push 4 
00555c64  push esi 
00555c65  mov ebx, eax 
00555c67  call dword ptr [edx + 0x308] 
00555c6d  push eax 
00555c6e  lea eax, [ebp - 0x18] 
00555c71  push eax 
00555c72  call edi 
00555c74  push eax 
00555c75  lea ecx, [ebp - 0x3c] 
00555c78  push ecx 
00555c79  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00555c7f  add esp, 0x10 
00555c82  push eax 
00555c83  call dword ptr [0x5ea3d4] __vbaCastObjVar
00555c89  push eax 
00555c8a  lea edx, [ebp - 0x1c] 
00555c8d  push edx 
00555c8e  call edi 
00555c90  lea ecx, [ebp - 0x20] 
00555c93  push ecx 
00555c94  lea edx, [ebp - 0x4c] 
00555c97  mov esi, eax 
00555c99  push edx 
00555c9a  mov dword ptr [ebp - 0x44], 9 
00555ca1  mov dword ptr [ebp - 0x4c], 2 
00555ca8  mov eax, dword ptr [esi] 
00555caa  push esi 
00555cab  call dword ptr [eax + 0x24] 
00555cae  test eax, eax 
00555cb0  jge 0x555cc1 
00555cb2  push 0x24 
00555cb4  push 0x40c928 
00555cb9  push esi 
00555cba  push eax 
00555cbb  call dword ptr [0x5ea324] __vbaHresultCheckObj
00555cc1  mov eax, dword ptr [ebp - 0x20] 
00555cc4  mov ecx, dword ptr [eax] 
00555cc6  lea edx, [ebp - 0x24] 
00555cc9  push edx 
00555cca  push eax 
00555ccb  mov esi, eax 
00555ccd  call dword ptr [ecx + 0x34] 
00555cd0  test eax, eax 
00555cd2  jge 0x555ce3 
00555cd4  push 0x34 
00555cd6  push 0x40c970 
00555cdb  push esi 
00555cdc  push eax 
00555cdd  call dword ptr [0x5ea324] __vbaHresultCheckObj
00555ce3  mov eax, dword ptr [ebp - 0x24] 
00555ce6  push eax 
00555ce7  lea eax, [ebp - 0x28] 
00555cea  mov dword ptr [ebp - 0x24], 0 
00555cf1  mov esi, dword ptr [ebx] 
00555cf3  push eax 
00555cf4  call edi 
00555cf6  push eax 
00555cf7  push ebx 
00555cf8  call dword ptr [esi + 0x5c] 
00555cfb  test eax, eax 
00555cfd  jge 0x555d0e 
00555cff  push 0x5c 
00555d01  push 0x40c980 
00555d06  push ebx 
00555d07  push eax 
00555d08  call dword ptr [0x5ea324] __vbaHresultCheckObj
00555d0e  lea ecx, [ebp - 0x2c] 
00555d11  push ecx 
00555d12  lea edx, [ebp - 0x28] 
00555d15  push edx 
00555d16  lea eax, [ebp - 0x20] 
00555d19  push eax 
00555d1a  lea ecx, [ebp - 0x1c] 
00555d1d  push ecx 
00555d1e  lea edx, [ebp - 0x18] 
00555d21  push edx 
00555d22  push 5 
00555d24  call dword ptr [0x5ea300] __vbaFreeObjList
00555d2a  add esp, 0x18 
00555d2d  lea eax, [ebp - 0x4c] 
00555d30  push eax 
00555d31  lea ecx, [ebp - 0x3c] 
00555d34  push ecx 
00555d35  push 2 
00555d37  call dword ptr [0x5ea2f0] __vbaFreeVarList
00555d3d  add esp, 0xc 
00555d40  xor edi, edi 
00555d42  mov dword ptr [ebp - 4], edi 
00555d45  push 0x555d84 
00555d4a  jmp 0x555d83 
00555d4c  lea edx, [ebp - 0x2c] 
00555d4f  push edx 
00555d50  lea eax, [ebp - 0x28] 
00555d53  push eax 
00555d54  lea ecx, [ebp - 0x24] 
00555d57  push ecx 
00555d58  lea edx, [ebp - 0x20] 
00555d5b  push edx 
00555d5c  lea eax, [ebp - 0x1c] 
00555d5f  push eax 
00555d60  lea ecx, [ebp - 0x18] 
00555d63  push ecx 
00555d64  push 6 
00555d66  call dword ptr [0x5ea300] __vbaFreeObjList
00555d6c  add esp, 0x1c 
00555d6f  lea edx, [ebp - 0x4c] 
00555d72  push edx 
00555d73  lea eax, [ebp - 0x3c] 
00555d76  push eax 
00555d77  push 2 
00555d79  call dword ptr [0x5ea2f0] __vbaFreeVarList
00555d7f  add esp, 0xc 
00555d82  ret  
00555d83  ret  
00555d84  mov eax, dword ptr [ebp + 8] 
00555d87  mov ecx, dword ptr [eax] 
00555d89  push eax 
00555d8a  call dword ptr [ecx + 8] 
00555d8d  mov ecx, dword ptr [ebp - 0x14] 
00555d90  mov eax, dword ptr [ebp - 4] 
00555d93  pop edi 
00555d94  pop esi 
00555d95  mov dword ptr fs:[0], ecx 
00555d9c  pop ebx 
00555d9d  mov esp, ebp 
00555d9f  pop ebp 
00555da0  ret 0x14 
00555da3  nop  
00555da4  nop  
00555da5  nop  
00555da6  nop  
00555da7  nop  
00555da8  nop  
00555da9  nop  
00555daa  nop  
00555dab  nop  
00555dac  nop  
00555dad  nop  
00555dae  nop  
00555daf  nop  
