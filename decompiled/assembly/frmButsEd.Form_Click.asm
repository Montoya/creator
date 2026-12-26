0055aa50  push ebp 
0055aa51  mov ebp, esp 
0055aa53  sub esp, 0xc 
0055aa56  push 0x402376 
0055aa5b  mov eax, dword ptr fs:[0] 
0055aa61  push eax 
0055aa62  mov dword ptr fs:[0], esp 
0055aa69  sub esp, 8 
0055aa6c  mov eax, dword ptr [ebp + 8] 
0055aa6f  push ebx 
0055aa70  push esi 
0055aa71  push edi 
0055aa72  mov ecx, eax 
0055aa74  and eax, 0xfffffffe 
0055aa77  mov edx, dword ptr [eax] 
0055aa79  mov dword ptr [ebp - 0xc], esp 
0055aa7c  and ecx, 1 
0055aa7f  mov dword ptr [ebp - 8], 0x401190 
0055aa86  mov dword ptr [ebp - 4], ecx 
0055aa89  push eax 
0055aa8a  mov dword ptr [ebp + 8], eax 
0055aa8d  call dword ptr [edx + 4] 
0055aa90  call 0x5b0a20 
0055aa95  mov dword ptr [ebp - 4], 0 
0055aa9c  mov eax, dword ptr [ebp + 8] 
0055aa9f  mov ecx, dword ptr [eax] 
0055aaa1  push eax 
0055aaa2  call dword ptr [ecx + 8] 
0055aaa5  mov ecx, dword ptr [ebp - 0x14] 
0055aaa8  mov eax, dword ptr [ebp - 4] 
0055aaab  pop edi 
0055aaac  pop esi 
0055aaad  mov dword ptr fs:[0], ecx 
0055aab4  pop ebx 
0055aab5  mov esp, ebp 
0055aab7  pop ebp 
0055aab8  ret 4 
0055aabb  nop  
0055aabc  nop  
0055aabd  nop  
0055aabe  nop  
0055aabf  nop  
