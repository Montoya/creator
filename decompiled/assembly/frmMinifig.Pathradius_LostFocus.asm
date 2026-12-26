0058bd50  push ebp 
0058bd51  mov ebp, esp 
0058bd53  sub esp, 0xc 
0058bd56  push 0x402376 
0058bd5b  mov eax, dword ptr fs:[0] 
0058bd61  push eax 
0058bd62  mov dword ptr fs:[0], esp 
0058bd69  sub esp, 8 
0058bd6c  push ebx 
0058bd6d  push esi 
0058bd6e  mov esi, dword ptr [ebp + 8] 
0058bd71  push edi 
0058bd72  mov eax, esi 
0058bd74  and esi, 0xfffffffe 
0058bd77  mov ecx, dword ptr [esi] 
0058bd79  mov dword ptr [ebp - 0xc], esp 
0058bd7c  and eax, 1 
0058bd7f  mov dword ptr [ebp - 8], 0x401818 
0058bd86  mov dword ptr [ebp - 4], eax 
0058bd89  push esi 
0058bd8a  mov dword ptr [ebp + 8], esi 
0058bd8d  call dword ptr [ecx + 4] 
0058bd90  xor eax, eax 
0058bd92  mov word ptr [esi + 0xd0], ax 
0058bd99  mov dword ptr [ebp - 4], eax 
0058bd9c  mov eax, dword ptr [ebp + 8] 
0058bd9f  mov edx, dword ptr [eax] 
0058bda1  push eax 
0058bda2  call dword ptr [edx + 8] 
0058bda5  mov ecx, dword ptr [ebp - 0x14] 
0058bda8  mov eax, dword ptr [ebp - 4] 
0058bdab  pop edi 
0058bdac  pop esi 
0058bdad  mov dword ptr fs:[0], ecx 
0058bdb4  pop ebx 
0058bdb5  mov esp, ebp 
0058bdb7  pop ebp 
0058bdb8  ret 4 
0058bdbb  nop  
0058bdbc  nop  
0058bdbd  nop  
0058bdbe  nop  
0058bdbf  nop  
