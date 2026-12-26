00567150  push ebp 
00567151  mov ebp, esp 
00567153  sub esp, 0xc 
00567156  push 0x402376 
0056715b  mov eax, dword ptr fs:[0] 
00567161  push eax 
00567162  mov dword ptr fs:[0], esp 
00567169  sub esp, 0xc 
0056716c  push ebx 
0056716d  push esi 
0056716e  mov esi, dword ptr [ebp + 8] 
00567171  push edi 
00567172  mov eax, esi 
00567174  and esi, 0xfffffffe 
00567177  mov ecx, dword ptr [esi] 
00567179  mov dword ptr [ebp - 0xc], esp 
0056717c  and eax, 1 
0056717f  mov dword ptr [ebp - 8], 0x401330 
00567186  push esi 
00567187  mov dword ptr [ebp - 4], eax 
0056718a  mov dword ptr [ebp + 8], esi 
0056718d  call dword ptr [ecx + 4] 
00567190  mov edx, dword ptr [esi] 
00567192  push esi 
00567193  call dword ptr [edx + 0x760] 
00567199  test eax, eax 
0056719b  jge 0x5671af 
0056719d  push 0x760 
005671a2  push 0x40db2c 
005671a7  push esi 
005671a8  push eax 
005671a9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005671af  mov dword ptr [ebp - 4], 0 
005671b6  mov eax, dword ptr [ebp + 8] 
005671b9  mov ecx, dword ptr [eax] 
005671bb  push eax 
005671bc  call dword ptr [ecx + 8] 
005671bf  mov ecx, dword ptr [ebp - 0x14] 
005671c2  mov eax, dword ptr [ebp - 4] 
005671c5  pop edi 
005671c6  pop esi 
005671c7  mov dword ptr fs:[0], ecx 
005671ce  pop ebx 
005671cf  mov esp, ebp 
005671d1  pop ebp 
005671d2  ret 4 
005671d5  nop  
005671d6  nop  
005671d7  nop  
005671d8  nop  
005671d9  nop  
005671da  nop  
005671db  nop  
005671dc  nop  
005671dd  nop  
005671de  nop  
005671df  nop  
