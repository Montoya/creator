0058fac0  push ebp 
0058fac1  mov ebp, esp 
0058fac3  sub esp, 0xc 
0058fac6  push 0x402376 
0058facb  mov eax, dword ptr fs:[0] 
0058fad1  push eax 
0058fad2  mov dword ptr fs:[0], esp 
0058fad9  sub esp, 8 
0058fadc  mov eax, dword ptr [ebp + 8] 
0058fadf  push ebx 
0058fae0  push esi 
0058fae1  push edi 
0058fae2  mov ecx, eax 
0058fae4  and eax, 0xfffffffe 
0058fae7  mov edx, dword ptr [eax] 
0058fae9  mov dword ptr [ebp - 0xc], esp 
0058faec  and ecx, 1 
0058faef  mov dword ptr [ebp - 8], 0x4018e0 
0058faf6  mov dword ptr [ebp - 4], ecx 
0058faf9  push eax 
0058fafa  mov dword ptr [ebp + 8], eax 
0058fafd  call dword ptr [edx + 4] 
0058fb00  call 0x5b0a20 
0058fb05  mov dword ptr [ebp - 4], 0 
0058fb0c  mov eax, dword ptr [ebp + 8] 
0058fb0f  mov ecx, dword ptr [eax] 
0058fb11  push eax 
0058fb12  call dword ptr [ecx + 8] 
0058fb15  mov ecx, dword ptr [ebp - 0x14] 
0058fb18  mov eax, dword ptr [ebp - 4] 
0058fb1b  pop edi 
0058fb1c  pop esi 
0058fb1d  mov dword ptr fs:[0], ecx 
0058fb24  pop ebx 
0058fb25  mov esp, ebp 
0058fb27  pop ebp 
0058fb28  ret 4 
0058fb2b  nop  
0058fb2c  nop  
0058fb2d  nop  
0058fb2e  nop  
0058fb2f  nop  
