00579ea0  push ebp 
00579ea1  mov ebp, esp 
00579ea3  sub esp, 0xc 
00579ea6  push 0x402376 
00579eab  mov eax, dword ptr fs:[0] 
00579eb1  push eax 
00579eb2  mov dword ptr fs:[0], esp 
00579eb9  sub esp, 8 
00579ebc  push ebx 
00579ebd  push esi 
00579ebe  mov esi, dword ptr [ebp + 8] 
00579ec1  push edi 
00579ec2  mov eax, esi 
00579ec4  and esi, 0xfffffffe 
00579ec7  mov ecx, dword ptr [esi] 
00579ec9  mov dword ptr [ebp - 0xc], esp 
00579ecc  and eax, 1 
00579ecf  mov dword ptr [ebp - 8], 0x4015f0 
00579ed6  mov dword ptr [ebp - 4], eax 
00579ed9  push esi 
00579eda  mov dword ptr [ebp + 8], esi 
00579edd  call dword ptr [ecx + 4] 
00579ee0  xor eax, eax 
00579ee2  mov word ptr [esi + 0x92], ax 
00579ee9  mov dword ptr [ebp - 4], eax 
00579eec  mov eax, dword ptr [ebp + 8] 
00579eef  mov edx, dword ptr [eax] 
00579ef1  push eax 
00579ef2  call dword ptr [edx + 8] 
00579ef5  mov ecx, dword ptr [ebp - 0x14] 
00579ef8  mov eax, dword ptr [ebp - 4] 
00579efb  pop edi 
00579efc  pop esi 
00579efd  mov dword ptr fs:[0], ecx 
00579f04  pop ebx 
00579f05  mov esp, ebp 
00579f07  pop ebp 
00579f08  ret 4 
00579f0b  nop  
00579f0c  nop  
00579f0d  nop  
00579f0e  nop  
00579f0f  nop  
