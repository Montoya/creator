00582df0  push ebp 
00582df1  mov ebp, esp 
00582df3  sub esp, 0xc 
00582df6  push 0x402376 
00582dfb  mov eax, dword ptr fs:[0] 
00582e01  push eax 
00582e02  mov dword ptr fs:[0], esp 
00582e09  sub esp, 0x2c 
00582e0c  push ebx 
00582e0d  push esi 
00582e0e  mov esi, dword ptr [ebp + 8] 
00582e11  push edi 
00582e12  mov eax, esi 
00582e14  and esi, 0xfffffffe 
00582e17  mov ecx, dword ptr [esi] 
00582e19  mov dword ptr [ebp - 0xc], esp 
00582e1c  and eax, 1 
00582e1f  mov dword ptr [ebp - 8], 0x401718 
00582e26  push esi 
00582e27  mov dword ptr [ebp - 4], eax 
00582e2a  mov dword ptr [ebp + 8], esi 
00582e2d  call dword ptr [ecx + 4] 
00582e30  xor edi, edi 
00582e32  push 0x5e017c 
00582e37  lea edx, [ebp - 0x38] 
00582e3a  mov dword ptr [ebp - 0x38], edi 
00582e3d  push edx 
00582e3e  mov dword ptr [ebp - 0x18], edi 
00582e41  mov dword ptr [ebp - 0x28], edi 
00582e44  mov dword ptr [ebp - 0x30], 1 
00582e4b  mov dword ptr [ebp - 0x38], 0x8002 
00582e52  call dword ptr [0x5ea3c0] __vbaVarTstEq
00582e58  test ax, ax 
00582e5b  je 0x582e7f 
00582e5d  mov edx, 0x40ff0c 
00582e62  lea ecx, [ebp - 0x18] 
00582e65  call dword ptr [0x5ea474] __vbaStrCopy
00582e6b  lea eax, [ebp - 0x18] 
00582e6e  push eax 
00582e6f  call 0x5b0550 
00582e74  lea ecx, [ebp - 0x18] 
00582e77  call dword ptr [0x5ea510] __vbaFreeStr
00582e7d  jmp 0x582e88 
00582e7f  mov ecx, dword ptr [esi] 
00582e81  push esi 
00582e82  call dword ptr [ecx + 0x784] 
00582e88  mov dword ptr [ebp - 4], edi 
00582e8b  push 0x582ea6 
00582e90  jmp 0x582ea5 
00582e92  lea ecx, [ebp - 0x18] 
00582e95  call dword ptr [0x5ea510] __vbaFreeStr
00582e9b  lea ecx, [ebp - 0x28] 
00582e9e  call dword ptr [0x5ea2d8] __vbaFreeVar
00582ea4  ret  
00582ea5  ret  
00582ea6  mov eax, dword ptr [ebp + 8] 
00582ea9  mov edx, dword ptr [eax] 
00582eab  push eax 
00582eac  call dword ptr [edx + 8] 
00582eaf  mov ecx, dword ptr [ebp - 0x14] 
00582eb2  mov eax, dword ptr [ebp - 4] 
00582eb5  pop edi 
00582eb6  pop esi 
00582eb7  mov dword ptr fs:[0], ecx 
00582ebe  pop ebx 
00582ebf  mov esp, ebp 
00582ec1  pop ebp 
00582ec2  ret 4 
00582ec5  nop  
00582ec6  nop  
00582ec7  nop  
00582ec8  nop  
00582ec9  nop  
00582eca  nop  
00582ecb  nop  
00582ecc  nop  
00582ecd  nop  
00582ece  nop  
00582ecf  nop  
