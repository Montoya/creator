00572130  push ebp 
00572131  mov ebp, esp 
00572133  sub esp, 0xc 
00572136  push 0x402376 
0057213b  mov eax, dword ptr fs:[0] 
00572141  push eax 
00572142  mov dword ptr fs:[0], esp 
00572149  sub esp, 8 
0057214c  mov eax, dword ptr [ebp + 8] 
0057214f  push ebx 
00572150  push esi 
00572151  push edi 
00572152  mov ecx, eax 
00572154  and eax, 0xfffffffe 
00572157  mov edx, dword ptr [eax] 
00572159  mov dword ptr [ebp - 0xc], esp 
0057215c  and ecx, 1 
0057215f  mov dword ptr [ebp - 8], 0x4014c8 
00572166  mov dword ptr [ebp - 4], ecx 
00572169  push eax 
0057216a  mov dword ptr [ebp + 8], eax 
0057216d  call dword ptr [edx + 4] 
00572170  call 0x5b0a20 
00572175  mov dword ptr [ebp - 4], 0 
0057217c  mov eax, dword ptr [ebp + 8] 
0057217f  mov ecx, dword ptr [eax] 
00572181  push eax 
00572182  call dword ptr [ecx + 8] 
00572185  mov ecx, dword ptr [ebp - 0x14] 
00572188  mov eax, dword ptr [ebp - 4] 
0057218b  pop edi 
0057218c  pop esi 
0057218d  mov dword ptr fs:[0], ecx 
00572194  pop ebx 
00572195  mov esp, ebp 
00572197  pop ebp 
00572198  ret 4 
0057219b  nop  
0057219c  nop  
0057219d  nop  
0057219e  nop  
0057219f  nop  
