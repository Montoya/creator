005c2b70  push ebp 
005c2b71  mov ebp, esp 
005c2b73  sub esp, 0xc 
005c2b76  push 0x402376 
005c2b7b  mov eax, dword ptr fs:[0] 
005c2b81  push eax 
005c2b82  mov dword ptr fs:[0], esp 
005c2b89  sub esp, 0x2c 
005c2b8c  mov eax, dword ptr [ebp + 8] 
005c2b8f  push ebx 
005c2b90  push esi 
005c2b91  push edi 
005c2b92  mov ecx, eax 
005c2b94  and eax, 0xfffffffe 
005c2b97  mov edx, dword ptr [eax] 
005c2b99  mov dword ptr [ebp - 0xc], esp 
005c2b9c  and ecx, 1 
005c2b9f  mov dword ptr [ebp - 8], 0x401fd8 
005c2ba6  push eax 
005c2ba7  mov dword ptr [ebp - 4], ecx 
005c2baa  mov dword ptr [ebp + 8], eax 
005c2bad  call dword ptr [edx + 4] 
005c2bb0  xor esi, esi 
005c2bb2  push 0x5e017c 
005c2bb7  lea eax, [ebp - 0x38] 
005c2bba  mov dword ptr [ebp - 0x38], esi 
005c2bbd  push eax 
005c2bbe  mov dword ptr [ebp - 0x18], esi 
005c2bc1  mov dword ptr [ebp - 0x28], esi 
005c2bc4  mov dword ptr [ebp - 0x30], 1 
005c2bcb  mov dword ptr [ebp - 0x38], 0x8002 
005c2bd2  call dword ptr [0x5ea3c0] __vbaVarTstEq
005c2bd8  test ax, ax 
005c2bdb  je 0x5c2bfd 
005c2bdd  mov edx, 0x412b68 
005c2be2  lea ecx, [ebp - 0x18] 
005c2be5  call dword ptr [0x5ea474] __vbaStrCopy
005c2beb  lea ecx, [ebp - 0x18] 
005c2bee  push ecx 
005c2bef  call 0x5b0550 
005c2bf4  lea ecx, [ebp - 0x18] 
005c2bf7  call dword ptr [0x5ea510] __vbaFreeStr
005c2bfd  mov dword ptr [ebp - 4], esi 
005c2c00  push 0x5c2c1b 
005c2c05  jmp 0x5c2c1a 
005c2c07  lea ecx, [ebp - 0x18] 
005c2c0a  call dword ptr [0x5ea510] __vbaFreeStr
005c2c10  lea ecx, [ebp - 0x28] 
005c2c13  call dword ptr [0x5ea2d8] __vbaFreeVar
005c2c19  ret  
005c2c1a  ret  
005c2c1b  mov eax, dword ptr [ebp + 8] 
005c2c1e  mov edx, dword ptr [eax] 
005c2c20  push eax 
005c2c21  call dword ptr [edx + 8] 
005c2c24  mov ecx, dword ptr [ebp - 0x14] 
005c2c27  mov eax, dword ptr [ebp - 4] 
005c2c2a  pop edi 
005c2c2b  pop esi 
005c2c2c  mov dword ptr fs:[0], ecx 
005c2c33  pop ebx 
005c2c34  mov esp, ebp 
005c2c36  pop ebp 
005c2c37  ret 4 
005c2c3a  nop  
005c2c3b  nop  
005c2c3c  nop  
005c2c3d  nop  
005c2c3e  nop  
005c2c3f  nop  
