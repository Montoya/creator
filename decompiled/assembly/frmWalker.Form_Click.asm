0059e100  push ebp 
0059e101  mov ebp, esp 
0059e103  sub esp, 0xc 
0059e106  push 0x402376 
0059e10b  mov eax, dword ptr fs:[0] 
0059e111  push eax 
0059e112  mov dword ptr fs:[0], esp 
0059e119  sub esp, 8 
0059e11c  mov eax, dword ptr [ebp + 8] 
0059e11f  push ebx 
0059e120  push esi 
0059e121  push edi 
0059e122  mov ecx, eax 
0059e124  and eax, 0xfffffffe 
0059e127  mov edx, dword ptr [eax] 
0059e129  mov dword ptr [ebp - 0xc], esp 
0059e12c  and ecx, 1 
0059e12f  mov dword ptr [ebp - 8], 0x401bf8 
0059e136  mov dword ptr [ebp - 4], ecx 
0059e139  push eax 
0059e13a  mov dword ptr [ebp + 8], eax 
0059e13d  call dword ptr [edx + 4] 
0059e140  call 0x5b0a20 
0059e145  mov dword ptr [ebp - 4], 0 
0059e14c  mov eax, dword ptr [ebp + 8] 
0059e14f  mov ecx, dword ptr [eax] 
0059e151  push eax 
0059e152  call dword ptr [ecx + 8] 
0059e155  mov ecx, dword ptr [ebp - 0x14] 
0059e158  mov eax, dword ptr [ebp - 4] 
0059e15b  pop edi 
0059e15c  pop esi 
0059e15d  mov dword ptr fs:[0], ecx 
0059e164  pop ebx 
0059e165  mov esp, ebp 
0059e167  pop ebp 
0059e168  ret 4 
0059e16b  nop  
0059e16c  nop  
0059e16d  nop  
0059e16e  nop  
0059e16f  nop  
