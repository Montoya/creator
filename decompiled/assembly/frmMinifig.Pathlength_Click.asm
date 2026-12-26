0058b8b0  push ebp 
0058b8b1  mov ebp, esp 
0058b8b3  sub esp, 0xc 
0058b8b6  push 0x402376 
0058b8bb  mov eax, dword ptr fs:[0] 
0058b8c1  push eax 
0058b8c2  mov dword ptr fs:[0], esp 
0058b8c9  sub esp, 0x2c 
0058b8cc  mov eax, dword ptr [ebp + 8] 
0058b8cf  push ebx 
0058b8d0  push esi 
0058b8d1  push edi 
0058b8d2  mov ecx, eax 
0058b8d4  and eax, 0xfffffffe 
0058b8d7  mov edx, dword ptr [eax] 
0058b8d9  mov dword ptr [ebp - 0xc], esp 
0058b8dc  and ecx, 1 
0058b8df  mov dword ptr [ebp - 8], 0x4017e0 
0058b8e6  push eax 
0058b8e7  mov dword ptr [ebp - 4], ecx 
0058b8ea  mov dword ptr [ebp + 8], eax 
0058b8ed  call dword ptr [edx + 4] 
0058b8f0  xor esi, esi 
0058b8f2  push 0x5e017c 
0058b8f7  lea eax, [ebp - 0x38] 
0058b8fa  mov dword ptr [ebp - 0x38], esi 
0058b8fd  push eax 
0058b8fe  mov dword ptr [ebp - 0x18], esi 
0058b901  mov dword ptr [ebp - 0x28], esi 
0058b904  mov dword ptr [ebp - 0x30], 1 
0058b90b  mov dword ptr [ebp - 0x38], 0x8002 
0058b912  call dword ptr [0x5ea3c0] __vbaVarTstEq
0058b918  test ax, ax 
0058b91b  je 0x58b93d 
0058b91d  mov edx, 0x4102fc 
0058b922  lea ecx, [ebp - 0x18] 
0058b925  call dword ptr [0x5ea474] __vbaStrCopy
0058b92b  lea ecx, [ebp - 0x18] 
0058b92e  push ecx 
0058b92f  call 0x5b0550 
0058b934  lea ecx, [ebp - 0x18] 
0058b937  call dword ptr [0x5ea510] __vbaFreeStr
0058b93d  mov dword ptr [ebp - 4], esi 
0058b940  push 0x58b95b 
0058b945  jmp 0x58b95a 
0058b947  lea ecx, [ebp - 0x18] 
0058b94a  call dword ptr [0x5ea510] __vbaFreeStr
0058b950  lea ecx, [ebp - 0x28] 
0058b953  call dword ptr [0x5ea2d8] __vbaFreeVar
0058b959  ret  
0058b95a  ret  
0058b95b  mov eax, dword ptr [ebp + 8] 
0058b95e  mov edx, dword ptr [eax] 
0058b960  push eax 
0058b961  call dword ptr [edx + 8] 
0058b964  mov ecx, dword ptr [ebp - 0x14] 
0058b967  mov eax, dword ptr [ebp - 4] 
0058b96a  pop edi 
0058b96b  pop esi 
0058b96c  mov dword ptr fs:[0], ecx 
0058b973  pop ebx 
0058b974  mov esp, ebp 
0058b976  pop ebp 
0058b977  ret 4 
0058b97a  nop  
0058b97b  nop  
0058b97c  nop  
0058b97d  nop  
0058b97e  nop  
0058b97f  nop  
