0057b3c0  push ebp 
0057b3c1  mov ebp, esp 
0057b3c3  sub esp, 0xc 
0057b3c6  push 0x402376 
0057b3cb  mov eax, dword ptr fs:[0] 
0057b3d1  push eax 
0057b3d2  mov dword ptr fs:[0], esp 
0057b3d9  sub esp, 0x4c 
0057b3dc  push ebx 
0057b3dd  push esi 
0057b3de  push edi 
0057b3df  mov edi, dword ptr [ebp + 8] 
0057b3e2  mov eax, edi 
0057b3e4  and edi, 0xfffffffe 
0057b3e7  mov ecx, dword ptr [edi] 
0057b3e9  mov dword ptr [ebp - 0xc], esp 
0057b3ec  and eax, 1 
0057b3ef  mov dword ptr [ebp - 8], 0x401688 
0057b3f6  push edi 
0057b3f7  mov dword ptr [ebp - 4], eax 
0057b3fa  mov dword ptr [ebp + 8], edi 
0057b3fd  call dword ptr [ecx + 4] 
0057b400  xor ebx, ebx 
0057b402  push 0x5e017c 
0057b407  lea edx, [ebp - 0x3c] 
0057b40a  mov dword ptr [ebp - 0x3c], ebx 
0057b40d  push edx 
0057b40e  mov dword ptr [ebp - 0x18], ebx 
0057b411  mov dword ptr [ebp - 0x1c], ebx 
0057b414  mov dword ptr [ebp - 0x2c], ebx 
0057b417  mov dword ptr [ebp - 0x4c], ebx 
0057b41a  mov dword ptr [ebp - 0x50], ebx 
0057b41d  mov dword ptr [ebp - 0x34], 1 
0057b424  mov dword ptr [ebp - 0x3c], 0x8002 
0057b42b  call dword ptr [0x5ea3c0] __vbaVarTstEq
0057b431  test ax, ax 
0057b434  je 0x57b45b 
0057b436  mov edx, 0x40d1b4 
0057b43b  lea ecx, [ebp - 0x18] 
0057b43e  call dword ptr [0x5ea474] __vbaStrCopy
0057b444  lea eax, [ebp - 0x18] 
0057b447  push eax 
0057b448  call 0x5b0550 
0057b44d  lea ecx, [ebp - 0x18] 
0057b450  call dword ptr [0x5ea510] __vbaFreeStr
0057b456  jmp 0x57b5d0 
0057b45b  mov eax, dword ptr [0x5e05d8] 
0057b460  cmp eax, ebx 
0057b462  jne 0x57b479 
0057b464  push 0x5e05d8 
0057b469  push 0x403f60 
0057b46e  call dword ptr [0x5ea460] __vbaNew2
0057b474  mov eax, dword ptr [0x5e05d8] 
0057b479  mov ecx, dword ptr [eax] 
0057b47b  push eax 
0057b47c  call dword ptr [ecx + 0x304] 
0057b482  push eax 
0057b483  lea edx, [ebp - 0x1c] 
0057b486  push edx 
0057b487  call dword ptr [0x5ea358] __vbaObjSet
0057b48d  mov esi, eax 
0057b48f  mov eax, dword ptr [esi] 
0057b491  push -1 
0057b493  push esi 
0057b494  call dword ptr [eax + 0x94] 
0057b49a  cmp eax, ebx 
0057b49c  jge 0x57b4b0 
0057b49e  push 0x94 
0057b4a3  push 0x40d8e0 
0057b4a8  push esi 
0057b4a9  push eax 
0057b4aa  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057b4b0  lea ecx, [ebp - 0x1c] 
0057b4b3  call dword ptr [0x5ea514] __vbaFreeObj
0057b4b9  cmp dword ptr [0x5e0574], ebx 
0057b4bf  jne 0x57b4d1 
0057b4c1  push 0x5e0574 
0057b4c6  push 0x402f1c 
0057b4cb  call dword ptr [0x5ea460] __vbaNew2
0057b4d1  mov esi, dword ptr [0x5e0574] 
0057b4d7  mov edx, 0x5e0428 
0057b4dc  lea ecx, [ebp - 0x2c] 
0057b4df  call dword ptr [0x5ea4d0] __vbaVarCopy
0057b4e5  mov ecx, dword ptr [esi] 
0057b4e7  lea edx, [ebp - 0x2c] 
0057b4ea  push edx 
0057b4eb  push esi 
0057b4ec  call dword ptr [ecx + 0x6fc] 
0057b4f2  cmp eax, ebx 
0057b4f4  jge 0x57b508 
0057b4f6  push 0x6fc 
0057b4fb  push 0x40cbb8 
0057b500  push esi 
0057b501  push eax 
0057b502  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057b508  lea ecx, [ebp - 0x2c] 
0057b50b  call dword ptr [0x5ea2d8] __vbaFreeVar
0057b511  lea eax, [ebp - 0x50] 
0057b514  push eax 
0057b515  mov dword ptr [ebp - 0x50], ebx 
0057b518  call 0x5b20f0 
0057b51d  mov eax, dword ptr [0x5e0588] 
0057b522  xor esi, esi 
0057b524  test eax, eax 
0057b526  mov dword ptr [ebp - 0x34], 0xc 
0057b52d  mov dword ptr [ebp - 0x3c], 2 
0057b534  mov ebx, 2 
0057b539  jne 0x57b550 
0057b53b  push 0x5e0588 
0057b540  push 0x4090f8 
0057b545  call dword ptr [0x5ea460] __vbaNew2
0057b54b  mov eax, dword ptr [0x5e0588] 
0057b550  mov edx, dword ptr [ebp - 0x3c] 
0057b553  sub esp, 0x10 
0057b556  mov ecx, esp 
0057b558  mov dword ptr [ecx], edx 
0057b55a  mov edx, dword ptr [ebp - 0x38] 
0057b55d  mov dword ptr [ecx + 4], edx 
0057b560  mov edx, dword ptr [ebp - 0x34] 
0057b563  mov dword ptr [ecx + 8], edx 
0057b566  mov edx, dword ptr [ebp - 0x30] 
0057b569  mov dword ptr [ecx + 0xc], edx 
0057b56c  mov edx, dword ptr [ebp - 0x48] 
0057b56f  sub esp, 0x10 
0057b572  mov ecx, esp 
0057b574  mov dword ptr [ecx], ebx 
0057b576  mov dword ptr [ecx + 4], edx 
0057b579  mov edx, dword ptr [ebp - 0x40] 
0057b57c  push 2 
0057b57e  mov dword ptr [ecx + 8], esi 
0057b581  push 5 
0057b583  mov dword ptr [ecx + 0xc], edx 
0057b586  mov ecx, dword ptr [eax] 
0057b588  push eax 
0057b589  call dword ptr [ecx + 0x34c] 
0057b58f  push eax 
0057b590  lea edx, [ebp - 0x1c] 
0057b593  push edx 
0057b594  call dword ptr [0x5ea358] __vbaObjSet
0057b59a  push eax 
0057b59b  call dword ptr [0x5ea2e4] __vbaLateIdCall
0057b5a1  add esp, 0x2c 
0057b5a4  lea ecx, [ebp - 0x1c] 
0057b5a7  call dword ptr [0x5ea514] __vbaFreeObj
0057b5ad  mov eax, dword ptr [edi] 
0057b5af  push 0 
0057b5b1  push edi 
0057b5b2  call dword ptr [eax + 0x1bc] 
0057b5b8  test eax, eax 
0057b5ba  jge 0x57b5ce 
0057b5bc  push 0x1bc 
0057b5c1  push 0x40f124 
0057b5c6  push edi 
0057b5c7  push eax 
0057b5c8  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057b5ce  xor ebx, ebx 
0057b5d0  mov dword ptr [ebp - 4], ebx 
0057b5d3  push 0x57b5f7 
0057b5d8  jmp 0x57b5f6 
0057b5da  lea ecx, [ebp - 0x18] 
0057b5dd  call dword ptr [0x5ea510] __vbaFreeStr
0057b5e3  lea ecx, [ebp - 0x1c] 
0057b5e6  call dword ptr [0x5ea514] __vbaFreeObj
0057b5ec  lea ecx, [ebp - 0x2c] 
0057b5ef  call dword ptr [0x5ea2d8] __vbaFreeVar
0057b5f5  ret  
0057b5f6  ret  
0057b5f7  mov eax, dword ptr [ebp + 8] 
0057b5fa  mov ecx, dword ptr [eax] 
0057b5fc  push eax 
0057b5fd  call dword ptr [ecx + 8] 
0057b600  mov ecx, dword ptr [ebp - 0x14] 
0057b603  mov eax, dword ptr [ebp - 4] 
0057b606  pop edi 
0057b607  pop esi 
0057b608  mov dword ptr fs:[0], ecx 
0057b60f  pop ebx 
0057b610  mov esp, ebp 
0057b612  pop ebp 
0057b613  ret 4 
0057b616  nop  
0057b617  nop  
0057b618  nop  
0057b619  nop  
0057b61a  nop  
0057b61b  nop  
0057b61c  nop  
0057b61d  nop  
0057b61e  nop  
0057b61f  nop  
