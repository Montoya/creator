0055a9d0  push ebp 
0055a9d1  mov ebp, esp 
0055a9d3  sub esp, 0xc 
0055a9d6  push 0x402376 
0055a9db  mov eax, dword ptr fs:[0] 
0055a9e1  push eax 
0055a9e2  mov dword ptr fs:[0], esp 
0055a9e9  sub esp, 8 
0055a9ec  mov eax, dword ptr [ebp + 8] 
0055a9ef  push ebx 
0055a9f0  push esi 
0055a9f1  push edi 
0055a9f2  mov ecx, eax 
0055a9f4  and eax, 0xfffffffe 
0055a9f7  mov edx, dword ptr [eax] 
0055a9f9  mov dword ptr [ebp - 0xc], esp 
0055a9fc  and ecx, 1 
0055a9ff  mov dword ptr [ebp - 8], 0x401188 
0055aa06  mov dword ptr [ebp - 4], ecx 
0055aa09  push eax 
0055aa0a  mov dword ptr [ebp + 8], eax 
0055aa0d  call dword ptr [edx + 4] 
0055aa10  mov edx, 0x40e250 
0055aa15  mov ecx, 0x5e0284 
0055aa1a  call dword ptr [0x5ea474] __vbaStrCopy
0055aa20  mov dword ptr [ebp - 4], 0 
0055aa27  mov eax, dword ptr [ebp + 8] 
0055aa2a  mov ecx, dword ptr [eax] 
0055aa2c  push eax 
0055aa2d  call dword ptr [ecx + 8] 
0055aa30  mov ecx, dword ptr [ebp - 0x14] 
0055aa33  mov eax, dword ptr [ebp - 4] 
0055aa36  pop edi 
0055aa37  pop esi 
0055aa38  mov dword ptr fs:[0], ecx 
0055aa3f  pop ebx 
0055aa40  mov esp, ebp 
0055aa42  pop ebp 
0055aa43  ret 0x14 
0055aa46  nop  
0055aa47  nop  
0055aa48  nop  
0055aa49  nop  
0055aa4a  nop  
0055aa4b  nop  
0055aa4c  nop  
0055aa4d  nop  
0055aa4e  nop  
0055aa4f  nop  
