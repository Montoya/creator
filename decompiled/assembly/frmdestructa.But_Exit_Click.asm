005559b0  push ebp 
005559b1  mov ebp, esp 
005559b3  sub esp, 0xc 
005559b6  push 0x402376 
005559bb  mov eax, dword ptr fs:[0] 
005559c1  push eax 
005559c2  mov dword ptr fs:[0], esp 
005559c9  sub esp, 0x4c 
005559cc  mov eax, dword ptr [ebp + 8] 
005559cf  push ebx 
005559d0  push esi 
005559d1  push edi 
005559d2  mov ecx, eax 
005559d4  and eax, 0xfffffffe 
005559d7  mov edx, dword ptr [eax] 
005559d9  mov dword ptr [ebp - 0xc], esp 
005559dc  and ecx, 1 
005559df  mov dword ptr [ebp - 8], 0x401050 
005559e6  push eax 
005559e7  mov dword ptr [ebp - 4], ecx 
005559ea  mov dword ptr [ebp + 8], eax 
005559ed  call dword ptr [edx + 4] 
005559f0  xor ebx, ebx 
005559f2  push 0x5e017c 
005559f7  lea eax, [ebp - 0x3c] 
005559fa  mov dword ptr [ebp - 0x3c], ebx 
005559fd  push eax 
005559fe  mov dword ptr [ebp - 0x18], ebx 
00555a01  mov dword ptr [ebp - 0x1c], ebx 
00555a04  mov dword ptr [ebp - 0x2c], ebx 
00555a07  mov dword ptr [ebp - 0x4c], ebx 
00555a0a  mov dword ptr [ebp - 0x50], ebx 
00555a0d  mov dword ptr [ebp - 0x34], 1 
00555a14  mov dword ptr [ebp - 0x3c], 0x8002 
00555a1b  call dword ptr [0x5ea3c0] __vbaVarTstEq
00555a21  test ax, ax 
00555a24  je 0x555a4b 
00555a26  mov edx, 0x40d1b4 
00555a2b  lea ecx, [ebp - 0x18] 
00555a2e  call dword ptr [0x5ea474] __vbaStrCopy
00555a34  lea ecx, [ebp - 0x18] 
00555a37  push ecx 
00555a38  call 0x5b0550 
00555a3d  lea ecx, [ebp - 0x18] 
00555a40  call dword ptr [0x5ea510] __vbaFreeStr
00555a46  jmp 0x555b79 
00555a4b  lea edx, [ebp - 0x50] 
00555a4e  push edx 
00555a4f  mov dword ptr [ebp - 0x50], ebx 
00555a52  call 0x5b20f0 
00555a57  cmp dword ptr [0x5e0574], ebx 
00555a5d  jne 0x555a6f 
00555a5f  push 0x5e0574 
00555a64  push 0x402f1c 
00555a69  call dword ptr [0x5ea460] __vbaNew2
00555a6f  mov esi, dword ptr [0x5e0574] 
00555a75  mov edx, 0x5e0428 
00555a7a  lea ecx, [ebp - 0x2c] 
00555a7d  call dword ptr [0x5ea4d0] __vbaVarCopy
00555a83  mov eax, dword ptr [esi] 
00555a85  lea ecx, [ebp - 0x2c] 
00555a88  push ecx 
00555a89  push esi 
00555a8a  call dword ptr [eax + 0x6fc] 
00555a90  cmp eax, ebx 
00555a92  jge 0x555aa6 
00555a94  push 0x6fc 
00555a99  push 0x40cbb8 
00555a9e  push esi 
00555a9f  push eax 
00555aa0  call dword ptr [0x5ea324] __vbaHresultCheckObj
00555aa6  lea ecx, [ebp - 0x2c] 
00555aa9  call dword ptr [0x5ea2d8] __vbaFreeVar
00555aaf  cmp dword ptr [0x5e0010], ebx 
00555ab5  jne 0x555ac7 
00555ab7  push 0x5e0010 
00555abc  push 0x403c38 
00555ac1  call dword ptr [0x5ea460] __vbaNew2
00555ac7  mov esi, dword ptr [0x5e0010] 
00555acd  mov edx, dword ptr [esi] 
00555acf  push ebx 
00555ad0  push esi 
00555ad1  call dword ptr [edx + 0x1bc] 
00555ad7  cmp eax, ebx 
00555ad9  jge 0x555aed 
00555adb  push 0x1bc 
00555ae0  push 0x40c300 
00555ae5  push esi 
00555ae6  push eax 
00555ae7  call dword ptr [0x5ea324] __vbaHresultCheckObj
00555aed  mov eax, dword ptr [0x5e0588] 
00555af2  mov edi, 2 
00555af7  xor esi, esi 
00555af9  cmp eax, ebx 
00555afb  mov dword ptr [ebp - 0x34], 0xc 
00555b02  mov dword ptr [ebp - 0x3c], edi 
00555b05  jne 0x555b1c 
00555b07  push 0x5e0588 
00555b0c  push 0x4090f8 
00555b11  call dword ptr [0x5ea460] __vbaNew2
00555b17  mov eax, dword ptr [0x5e0588] 
00555b1c  mov edx, dword ptr [ebp - 0x3c] 
00555b1f  sub esp, 0x10 
00555b22  mov ecx, esp 
00555b24  mov dword ptr [ecx], edx 
00555b26  mov edx, dword ptr [ebp - 0x38] 
00555b29  mov dword ptr [ecx + 4], edx 
00555b2c  mov edx, dword ptr [ebp - 0x34] 
00555b2f  mov dword ptr [ecx + 8], edx 
00555b32  mov edx, dword ptr [ebp - 0x30] 
00555b35  mov dword ptr [ecx + 0xc], edx 
00555b38  mov edx, dword ptr [ebp - 0x48] 
00555b3b  sub esp, 0x10 
00555b3e  mov ecx, esp 
00555b40  mov dword ptr [ecx], edi 
00555b42  mov dword ptr [ecx + 4], edx 
00555b45  mov edx, dword ptr [ebp - 0x40] 
00555b48  push 2 
00555b4a  mov dword ptr [ecx + 8], esi 
00555b4d  push 5 
00555b4f  mov dword ptr [ecx + 0xc], edx 
00555b52  mov ecx, dword ptr [eax] 
00555b54  push eax 
00555b55  call dword ptr [ecx + 0x34c] 
00555b5b  push eax 
00555b5c  lea edx, [ebp - 0x1c] 
00555b5f  push edx 
00555b60  call dword ptr [0x5ea358] __vbaObjSet
00555b66  push eax 
00555b67  call dword ptr [0x5ea2e4] __vbaLateIdCall
00555b6d  add esp, 0x2c 
00555b70  lea ecx, [ebp - 0x1c] 
00555b73  call dword ptr [0x5ea514] __vbaFreeObj
00555b79  mov dword ptr [ebp - 4], ebx 
00555b7c  push 0x555ba0 
00555b81  jmp 0x555b9f 
00555b83  lea ecx, [ebp - 0x18] 
00555b86  call dword ptr [0x5ea510] __vbaFreeStr
00555b8c  lea ecx, [ebp - 0x1c] 
00555b8f  call dword ptr [0x5ea514] __vbaFreeObj
00555b95  lea ecx, [ebp - 0x2c] 
00555b98  call dword ptr [0x5ea2d8] __vbaFreeVar
00555b9e  ret  
00555b9f  ret  
00555ba0  mov eax, dword ptr [ebp + 8] 
00555ba3  mov ecx, dword ptr [eax] 
00555ba5  push eax 
00555ba6  call dword ptr [ecx + 8] 
00555ba9  mov ecx, dword ptr [ebp - 0x14] 
00555bac  mov eax, dword ptr [ebp - 4] 
00555baf  pop edi 
00555bb0  pop esi 
00555bb1  mov dword ptr fs:[0], ecx 
00555bb8  pop ebx 
00555bb9  mov esp, ebp 
00555bbb  pop ebp 
00555bbc  ret 4 
00555bbf  nop  
