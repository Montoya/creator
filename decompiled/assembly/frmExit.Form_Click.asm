00573040  push ebp 
00573041  mov ebp, esp 
00573043  sub esp, 0xc 
00573046  push 0x402376 
0057304b  mov eax, dword ptr fs:[0] 
00573051  push eax 
00573052  mov dword ptr fs:[0], esp 
00573059  sub esp, 8 
0057305c  mov eax, dword ptr [ebp + 8] 
0057305f  push ebx 
00573060  push esi 
00573061  push edi 
00573062  mov ecx, eax 
00573064  and eax, 0xfffffffe 
00573067  mov edx, dword ptr [eax] 
00573069  mov dword ptr [ebp - 0xc], esp 
0057306c  and ecx, 1 
0057306f  mov dword ptr [ebp - 8], 0x401550 
00573076  mov dword ptr [ebp - 4], ecx 
00573079  push eax 
0057307a  mov dword ptr [ebp + 8], eax 
0057307d  call dword ptr [edx + 4] 
00573080  call 0x5b0a20 
00573085  mov dword ptr [ebp - 4], 0 
0057308c  mov eax, dword ptr [ebp + 8] 
0057308f  mov ecx, dword ptr [eax] 
00573091  push eax 
00573092  call dword ptr [ecx + 8] 
00573095  mov ecx, dword ptr [ebp - 0x14] 
00573098  mov eax, dword ptr [ebp - 4] 
0057309b  pop edi 
0057309c  pop esi 
0057309d  mov dword ptr fs:[0], ecx 
005730a4  pop ebx 
005730a5  mov esp, ebp 
005730a7  pop ebp 
005730a8  ret 4 
005730ab  nop  
005730ac  nop  
005730ad  nop  
005730ae  nop  
005730af  nop  
