0058b9f0  push ebp 
0058b9f1  mov ebp, esp 
0058b9f3  sub esp, 0xc 
0058b9f6  push 0x402376 
0058b9fb  mov eax, dword ptr fs:[0] 
0058ba01  push eax 
0058ba02  mov dword ptr fs:[0], esp 
0058ba09  sub esp, 0x2c 
0058ba0c  mov eax, dword ptr [ebp + 8] 
0058ba0f  push ebx 
0058ba10  push esi 
0058ba11  push edi 
0058ba12  mov ecx, eax 
0058ba14  and eax, 0xfffffffe 
0058ba17  mov edx, dword ptr [eax] 
0058ba19  mov dword ptr [ebp - 0xc], esp 
0058ba1c  and ecx, 1 
0058ba1f  mov dword ptr [ebp - 8], 0x4017f8 
0058ba26  push eax 
0058ba27  mov dword ptr [ebp - 4], ecx 
0058ba2a  mov dword ptr [ebp + 8], eax 
0058ba2d  call dword ptr [edx + 4] 
0058ba30  xor esi, esi 
0058ba32  push 0x5e017c 
0058ba37  lea eax, [ebp - 0x38] 
0058ba3a  mov dword ptr [ebp - 0x38], esi 
0058ba3d  push eax 
0058ba3e  mov dword ptr [ebp - 0x18], esi 
0058ba41  mov dword ptr [ebp - 0x28], esi 
0058ba44  mov dword ptr [ebp - 0x30], 1 
0058ba4b  mov dword ptr [ebp - 0x38], 0x8002 
0058ba52  call dword ptr [0x5ea3c0] __vbaVarTstEq
0058ba58  test ax, ax 
0058ba5b  je 0x58ba7d 
0058ba5d  mov edx, 0x41030c 
0058ba62  lea ecx, [ebp - 0x18] 
0058ba65  call dword ptr [0x5ea474] __vbaStrCopy
0058ba6b  lea ecx, [ebp - 0x18] 
0058ba6e  push ecx 
0058ba6f  call 0x5b0550 
0058ba74  lea ecx, [ebp - 0x18] 
0058ba77  call dword ptr [0x5ea510] __vbaFreeStr
0058ba7d  mov dword ptr [ebp - 4], esi 
0058ba80  push 0x58ba9b 
0058ba85  jmp 0x58ba9a 
0058ba87  lea ecx, [ebp - 0x18] 
0058ba8a  call dword ptr [0x5ea510] __vbaFreeStr
0058ba90  lea ecx, [ebp - 0x28] 
0058ba93  call dword ptr [0x5ea2d8] __vbaFreeVar
0058ba99  ret  
0058ba9a  ret  
0058ba9b  mov eax, dword ptr [ebp + 8] 
0058ba9e  mov edx, dword ptr [eax] 
0058baa0  push eax 
0058baa1  call dword ptr [edx + 8] 
0058baa4  mov ecx, dword ptr [ebp - 0x14] 
0058baa7  mov eax, dword ptr [ebp - 4] 
0058baaa  pop edi 
0058baab  pop esi 
0058baac  mov dword ptr fs:[0], ecx 
0058bab3  pop ebx 
0058bab4  mov esp, ebp 
0058bab6  pop ebp 
0058bab7  ret 4 
0058baba  nop  
0058babb  nop  
0058babc  nop  
0058babd  nop  
0058babe  nop  
0058babf  nop  
