0057afa0  push ebp 
0057afa1  mov ebp, esp 
0057afa3  sub esp, 0xc 
0057afa6  push 0x402376 
0057afab  mov eax, dword ptr fs:[0] 
0057afb1  push eax 
0057afb2  mov dword ptr fs:[0], esp 
0057afb9  sub esp, 8 
0057afbc  push ebx 
0057afbd  push esi 
0057afbe  mov esi, dword ptr [ebp + 8] 
0057afc1  push edi 
0057afc2  mov eax, esi 
0057afc4  and esi, 0xfffffffe 
0057afc7  mov ecx, dword ptr [esi] 
0057afc9  mov dword ptr [ebp - 0xc], esp 
0057afcc  and eax, 1 
0057afcf  mov dword ptr [ebp - 8], 0x401650 
0057afd6  mov dword ptr [ebp - 4], eax 
0057afd9  push esi 
0057afda  mov dword ptr [ebp + 8], esi 
0057afdd  call dword ptr [ecx + 4] 
0057afe0  xor eax, eax 
0057afe2  mov word ptr [esi + 0x92], ax 
0057afe9  mov dword ptr [ebp - 4], eax 
0057afec  mov eax, dword ptr [ebp + 8] 
0057afef  mov edx, dword ptr [eax] 
0057aff1  push eax 
0057aff2  call dword ptr [edx + 8] 
0057aff5  mov ecx, dword ptr [ebp - 0x14] 
0057aff8  mov eax, dword ptr [ebp - 4] 
0057affb  pop edi 
0057affc  pop esi 
0057affd  mov dword ptr fs:[0], ecx 
0057b004  pop ebx 
0057b005  mov esp, ebp 
0057b007  pop ebp 
0057b008  ret 4 
0057b00b  nop  
0057b00c  nop  
0057b00d  nop  
0057b00e  nop  
0057b00f  nop  
