0055a960  push ebp 
0055a961  mov ebp, esp 
0055a963  sub esp, 0xc 
0055a966  push 0x402376 
0055a96b  mov eax, dword ptr fs:[0] 
0055a971  push eax 
0055a972  mov dword ptr fs:[0], esp 
0055a979  sub esp, 8 
0055a97c  mov eax, dword ptr [ebp + 8] 
0055a97f  push ebx 
0055a980  push esi 
0055a981  push edi 
0055a982  mov ecx, eax 
0055a984  and eax, 0xfffffffe 
0055a987  mov edx, dword ptr [eax] 
0055a989  mov dword ptr [ebp - 0xc], esp 
0055a98c  and ecx, 1 
0055a98f  mov dword ptr [ebp - 8], 0x401180 
0055a996  mov dword ptr [ebp - 4], ecx 
0055a999  push eax 
0055a99a  mov dword ptr [ebp + 8], eax 
0055a99d  call dword ptr [edx + 4] 
0055a9a0  call 0x5b0a20 
0055a9a5  mov dword ptr [ebp - 4], 0 
0055a9ac  mov eax, dword ptr [ebp + 8] 
0055a9af  mov ecx, dword ptr [eax] 
0055a9b1  push eax 
0055a9b2  call dword ptr [ecx + 8] 
0055a9b5  mov ecx, dword ptr [ebp - 0x14] 
0055a9b8  mov eax, dword ptr [ebp - 4] 
0055a9bb  pop edi 
0055a9bc  pop esi 
0055a9bd  mov dword ptr fs:[0], ecx 
0055a9c4  pop ebx 
0055a9c5  mov esp, ebp 
0055a9c7  pop ebp 
0055a9c8  ret 4 
0055a9cb  nop  
0055a9cc  nop  
0055a9cd  nop  
0055a9ce  nop  
0055a9cf  nop  
