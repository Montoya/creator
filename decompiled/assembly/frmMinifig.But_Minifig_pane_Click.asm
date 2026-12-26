00587ab0  push ebp 
00587ab1  mov ebp, esp 
00587ab3  sub esp, 0xc 
00587ab6  push 0x402376 
00587abb  mov eax, dword ptr fs:[0] 
00587ac1  push eax 
00587ac2  mov dword ptr fs:[0], esp 
00587ac9  sub esp, 0x3c 
00587acc  push ebx 
00587acd  push esi 
00587ace  mov esi, dword ptr [ebp + 8] 
00587ad1  push edi 
00587ad2  mov eax, esi 
00587ad4  and esi, 0xfffffffe 
00587ad7  mov ecx, dword ptr [esi] 
00587ad9  mov edi, 1 
00587ade  mov dword ptr [ebp - 0xc], esp 
00587ae1  and eax, edi 
00587ae3  mov dword ptr [ebp - 8], 0x401798 
00587aea  push esi 
00587aeb  mov dword ptr [ebp - 4], eax 
00587aee  mov dword ptr [ebp + 8], esi 
00587af1  call dword ptr [ecx + 4] 
00587af4  mov edx, dword ptr [ebp + 0xc] 
00587af7  movsx eax, word ptr [edx] 
00587afa  xor ebx, ebx 
00587afc  cmp eax, 3 
00587aff  mov dword ptr [ebp - 0x18], ebx 
00587b02  mov dword ptr [ebp - 0x1c], ebx 
00587b05  mov dword ptr [ebp - 0x2c], ebx 
00587b08  mov dword ptr [ebp - 0x3c], ebx 
00587b0b  ja 0x587e45 
00587b11  jmp dword ptr [eax*4 + 0x587e8c] 
00587b18  push 0x5e017c 
00587b1d  lea eax, [ebp - 0x3c] 
00587b20  push eax 
00587b21  mov dword ptr [ebp - 0x34], edi 
00587b24  mov dword ptr [ebp - 0x3c], 0x8002 
00587b2b  call dword ptr [0x5ea3c0] __vbaVarTstEq
00587b31  test ax, ax 
00587b34  je 0x587b5b 
00587b36  mov edx, 0x41014c 
00587b3b  lea ecx, [ebp - 0x18] 
00587b3e  call dword ptr [0x5ea474] __vbaStrCopy
00587b44  lea ecx, [ebp - 0x18] 
00587b47  push ecx 
00587b48  call 0x5b0550 
00587b4d  lea ecx, [ebp - 0x18] 
00587b50  call dword ptr [0x5ea510] __vbaFreeStr
00587b56  jmp 0x587e45 
00587b5b  cmp dword ptr [0x5e0574], ebx 
00587b61  jne 0x587b73 
00587b63  push 0x5e0574 
00587b68  push 0x402f1c 
00587b6d  call dword ptr [0x5ea460] __vbaNew2
00587b73  mov edi, dword ptr [0x5e0574] 
00587b79  mov edx, 0x5e0438 
00587b7e  lea ecx, [ebp - 0x2c] 
00587b81  call dword ptr [0x5ea4d0] __vbaVarCopy
00587b87  mov edx, dword ptr [edi] 
00587b89  lea eax, [ebp - 0x2c] 
00587b8c  push eax 
00587b8d  push edi 
00587b8e  call dword ptr [edx + 0x6fc] 
00587b94  cmp eax, ebx 
00587b96  jge 0x587baa 
00587b98  push 0x6fc 
00587b9d  push 0x40cbb8 
00587ba2  push edi 
00587ba3  push eax 
00587ba4  call dword ptr [0x5ea324] __vbaHresultCheckObj
00587baa  lea ecx, [ebp - 0x2c] 
00587bad  call dword ptr [0x5ea2d8] __vbaFreeVar
00587bb3  mov ecx, dword ptr [esi] 
00587bb5  push esi 
00587bb6  call dword ptr [ecx + 0x2fc] 
00587bbc  push eax 
00587bbd  lea edx, [ebp - 0x1c] 
00587bc0  push edx 
00587bc1  call dword ptr [0x5ea358] __vbaObjSet
00587bc7  mov esi, eax 
00587bc9  mov eax, dword ptr [esi] 
00587bcb  push -1 
00587bcd  push esi 
00587bce  call dword ptr [eax + 0x9c] 
00587bd4  cmp eax, ebx 
00587bd6  jge 0x587e3c 
00587bdc  jmp 0x587e2a 
00587be1  push 0x5e017c 
00587be6  lea ecx, [ebp - 0x3c] 
00587be9  push ecx 
00587bea  mov dword ptr [ebp - 0x34], edi 
00587bed  mov dword ptr [ebp - 0x3c], 0x8002 
00587bf4  call dword ptr [0x5ea3c0] __vbaVarTstEq
00587bfa  test ax, ax 
00587bfd  je 0x587c09 
00587bff  mov edx, 0x41015c 
00587c04  jmp 0x587d8e 
00587c09  cmp dword ptr [0x5e0574], ebx 
00587c0f  jne 0x587c21 
00587c11  push 0x5e0574 
00587c16  push 0x402f1c 
00587c1b  call dword ptr [0x5ea460] __vbaNew2
00587c21  mov edi, dword ptr [0x5e0574] 
00587c27  mov edx, 0x5e0438 
00587c2c  lea ecx, [ebp - 0x2c] 
00587c2f  call dword ptr [0x5ea4d0] __vbaVarCopy
00587c35  mov eax, dword ptr [edi] 
00587c37  lea ecx, [ebp - 0x2c] 
00587c3a  push ecx 
00587c3b  push edi 
00587c3c  call dword ptr [eax + 0x6fc] 
00587c42  cmp eax, ebx 
00587c44  jge 0x587c58 
00587c46  push 0x6fc 
00587c4b  push 0x40cbb8 
00587c50  push edi 
00587c51  push eax 
00587c52  call dword ptr [0x5ea324] __vbaHresultCheckObj
00587c58  lea ecx, [ebp - 0x2c] 
00587c5b  call dword ptr [0x5ea2d8] __vbaFreeVar
00587c61  mov edx, dword ptr [esi] 
00587c63  push esi 
00587c64  call dword ptr [edx + 0x314] 
00587c6a  push eax 
00587c6b  lea eax, [ebp - 0x1c] 
00587c6e  push eax 
00587c6f  call dword ptr [0x5ea358] __vbaObjSet
00587c75  mov esi, eax 
00587c77  mov ecx, dword ptr [esi] 
00587c79  push -1 
00587c7b  push esi 
00587c7c  call dword ptr [ecx + 0x9c] 
00587c82  cmp eax, ebx 
00587c84  jge 0x587e3c 
00587c8a  jmp 0x587e2a 
00587c8f  push 0x5e017c 
00587c94  lea edx, [ebp - 0x3c] 
00587c97  push edx 
00587c98  mov dword ptr [ebp - 0x34], edi 
00587c9b  mov dword ptr [ebp - 0x3c], 0x8002 
00587ca2  call dword ptr [0x5ea3c0] __vbaVarTstEq
00587ca8  test ax, ax 
00587cab  je 0x587cd2 
00587cad  mov edx, 0x41016c 
00587cb2  lea ecx, [ebp - 0x18] 
00587cb5  call dword ptr [0x5ea474] __vbaStrCopy
00587cbb  lea eax, [ebp - 0x18] 
00587cbe  push eax 
00587cbf  call 0x5b0550 
00587cc4  lea ecx, [ebp - 0x18] 
00587cc7  call dword ptr [0x5ea510] __vbaFreeStr
00587ccd  jmp 0x587e45 
00587cd2  cmp dword ptr [0x5e0574], ebx 
00587cd8  jne 0x587cea 
00587cda  push 0x5e0574 
00587cdf  push 0x402f1c 
00587ce4  call dword ptr [0x5ea460] __vbaNew2
00587cea  mov edi, dword ptr [0x5e0574] 
00587cf0  mov edx, 0x5e03b8 
00587cf5  lea ecx, [ebp - 0x2c] 
00587cf8  call dword ptr [0x5ea4d0] __vbaVarCopy
00587cfe  mov ecx, dword ptr [edi] 
00587d00  lea edx, [ebp - 0x2c] 
00587d03  push edx 
00587d04  push edi 
00587d05  call dword ptr [ecx + 0x6fc] 
00587d0b  cmp eax, ebx 
00587d0d  jge 0x587d21 
00587d0f  push 0x6fc 
00587d14  push 0x40cbb8 
00587d19  push edi 
00587d1a  push eax 
00587d1b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00587d21  lea ecx, [ebp - 0x2c] 
00587d24  call dword ptr [0x5ea2d8] __vbaFreeVar
00587d2a  cmp word ptr [esi + 0xd2], bx 
00587d31  mov eax, dword ptr [esi] 
00587d33  push esi 
00587d34  jne 0x587d60 
00587d36  call dword ptr [eax + 0x314] 
00587d3c  push eax 
00587d3d  lea ecx, [ebp - 0x1c] 
00587d40  push ecx 
00587d41  call dword ptr [0x5ea358] __vbaObjSet
00587d47  mov esi, eax 
00587d49  mov edx, dword ptr [esi] 
00587d4b  push ebx 
00587d4c  push esi 
00587d4d  call dword ptr [edx + 0x9c] 
00587d53  cmp eax, ebx 
00587d55  jge 0x587e3c 
00587d5b  jmp 0x587e2a 
00587d60  call dword ptr [eax + 0x784] 
00587d66  jmp 0x587e45 
00587d6b  push 0x5e017c 
00587d70  lea ecx, [ebp - 0x3c] 
00587d73  push ecx 
00587d74  mov dword ptr [ebp - 0x34], edi 
00587d77  mov dword ptr [ebp - 0x3c], 0x8002 
00587d7e  call dword ptr [0x5ea3c0] __vbaVarTstEq
00587d84  test ax, ax 
00587d87  je 0x587dae 
00587d89  mov edx, 0x41016c 
00587d8e  lea ecx, [ebp - 0x18] 
00587d91  call dword ptr [0x5ea474] __vbaStrCopy
00587d97  lea edx, [ebp - 0x18] 
00587d9a  push edx 
00587d9b  call 0x5b0550 
00587da0  lea ecx, [ebp - 0x18] 
00587da3  call dword ptr [0x5ea510] __vbaFreeStr
00587da9  jmp 0x587e45 
00587dae  cmp dword ptr [0x5e0574], ebx 
00587db4  jne 0x587dc6 
00587db6  push 0x5e0574 
00587dbb  push 0x402f1c 
00587dc0  call dword ptr [0x5ea460] __vbaNew2
00587dc6  mov edi, dword ptr [0x5e0574] 
00587dcc  mov edx, 0x5e03b8 
00587dd1  lea ecx, [ebp - 0x2c] 
00587dd4  call dword ptr [0x5ea4d0] __vbaVarCopy
00587dda  mov eax, dword ptr [edi] 
00587ddc  lea ecx, [ebp - 0x2c] 
00587ddf  push ecx 
00587de0  push edi 
00587de1  call dword ptr [eax + 0x6fc] 
00587de7  cmp eax, ebx 
00587de9  jge 0x587dfd 
00587deb  push 0x6fc 
00587df0  push 0x40cbb8 
00587df5  push edi 
00587df6  push eax 
00587df7  call dword ptr [0x5ea324] __vbaHresultCheckObj
00587dfd  lea ecx, [ebp - 0x2c] 
00587e00  call dword ptr [0x5ea2d8] __vbaFreeVar
00587e06  mov edx, dword ptr [esi] 
00587e08  push esi 
00587e09  call dword ptr [edx + 0x2fc] 
00587e0f  push eax 
00587e10  lea eax, [ebp - 0x1c] 
00587e13  push eax 
00587e14  call dword ptr [0x5ea358] __vbaObjSet
00587e1a  mov esi, eax 
00587e1c  mov ecx, dword ptr [esi] 
00587e1e  push ebx 
00587e1f  push esi 
00587e20  call dword ptr [ecx + 0x9c] 
00587e26  cmp eax, ebx 
00587e28  jge 0x587e3c 
00587e2a  push 0x9c 
00587e2f  push 0x40d8e0 
00587e34  push esi 
00587e35  push eax 
00587e36  call dword ptr [0x5ea324] __vbaHresultCheckObj
00587e3c  lea ecx, [ebp - 0x1c] 
00587e3f  call dword ptr [0x5ea514] __vbaFreeObj
00587e45  mov dword ptr [ebp - 4], ebx 
00587e48  push 0x587e6c 
00587e4d  jmp 0x587e6b 
00587e4f  lea ecx, [ebp - 0x18] 
00587e52  call dword ptr [0x5ea510] __vbaFreeStr
00587e58  lea ecx, [ebp - 0x1c] 
00587e5b  call dword ptr [0x5ea514] __vbaFreeObj
00587e61  lea ecx, [ebp - 0x2c] 
00587e64  call dword ptr [0x5ea2d8] __vbaFreeVar
00587e6a  ret  
00587e6b  ret  
00587e6c  mov eax, dword ptr [ebp + 8] 
00587e6f  mov edx, dword ptr [eax] 
00587e71  push eax 
00587e72  call dword ptr [edx + 8] 
00587e75  mov ecx, dword ptr [ebp - 0x14] 
00587e78  mov eax, dword ptr [ebp - 4] 
00587e7b  pop edi 
00587e7c  pop esi 
00587e7d  mov dword ptr fs:[0], ecx 
00587e84  pop ebx 
00587e85  mov esp, ebp 
00587e87  pop ebp 
00587e88  ret 8 
00587e8b  nop  
00587e9c  nop  
00587e9d  nop  
00587e9e  nop  
00587e9f  nop  
