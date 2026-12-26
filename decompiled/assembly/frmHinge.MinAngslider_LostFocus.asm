0057aae0  push ebp 
0057aae1  mov ebp, esp 
0057aae3  sub esp, 0xc 
0057aae6  push 0x402376 
0057aaeb  mov eax, dword ptr fs:[0] 
0057aaf1  push eax 
0057aaf2  mov dword ptr fs:[0], esp 
0057aaf9  sub esp, 8 
0057aafc  push ebx 
0057aafd  push esi 
0057aafe  mov esi, dword ptr [ebp + 8] 
0057ab01  push edi 
0057ab02  mov eax, esi 
0057ab04  and esi, 0xfffffffe 
0057ab07  mov ecx, dword ptr [esi] 
0057ab09  mov dword ptr [ebp - 0xc], esp 
0057ab0c  and eax, 1 
0057ab0f  mov dword ptr [ebp - 8], 0x401628 
0057ab16  mov dword ptr [ebp - 4], eax 
0057ab19  push esi 
0057ab1a  mov dword ptr [ebp + 8], esi 
0057ab1d  call dword ptr [ecx + 4] 
0057ab20  xor eax, eax 
0057ab22  mov word ptr [esi + 0x92], ax 
0057ab29  mov dword ptr [ebp - 4], eax 
0057ab2c  mov eax, dword ptr [ebp + 8] 
0057ab2f  mov edx, dword ptr [eax] 
0057ab31  push eax 
0057ab32  call dword ptr [edx + 8] 
0057ab35  mov ecx, dword ptr [ebp - 0x14] 
0057ab38  mov eax, dword ptr [ebp - 4] 
0057ab3b  pop edi 
0057ab3c  pop esi 
0057ab3d  mov dword ptr fs:[0], ecx 
0057ab44  pop ebx 
0057ab45  mov esp, ebp 
0057ab47  pop ebp 
0057ab48  ret 4 
0057ab4b  nop  
0057ab4c  nop  
0057ab4d  nop  
0057ab4e  nop  
0057ab4f  nop  
