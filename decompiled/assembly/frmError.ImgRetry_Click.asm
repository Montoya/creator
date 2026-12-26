005721a0  push ebp 
005721a1  mov ebp, esp 
005721a3  sub esp, 0xc 
005721a6  push 0x402376 
005721ab  mov eax, dword ptr fs:[0] 
005721b1  push eax 
005721b2  mov dword ptr fs:[0], esp 
005721b9  sub esp, 0x38 
005721bc  push ebx 
005721bd  push esi 
005721be  push edi 
005721bf  mov edi, dword ptr [ebp + 8] 
005721c2  mov eax, edi 
005721c4  and edi, 0xfffffffe 
005721c7  mov ecx, dword ptr [edi] 
005721c9  mov dword ptr [ebp - 0xc], esp 
005721cc  and eax, 1 
005721cf  mov dword ptr [ebp - 8], 0x4014d0 
005721d6  push edi 
005721d7  mov dword ptr [ebp - 4], eax 
005721da  mov dword ptr [ebp + 8], edi 
005721dd  call dword ptr [ecx + 4] 
005721e0  mov edx, dword ptr [ebp + 0xc] 
005721e3  movsx eax, word ptr [edx] 
005721e6  sub eax, 0 
005721e9  mov dword ptr [ebp - 0x18], 0 
005721f0  mov dword ptr [ebp - 0x28], 0 
005721f7  je 0x572223 
005721f9  dec eax 
005721fa  jne 0x5722fc 
00572200  movsx eax, word ptr [0x5e0288] 
00572207  dec eax 
00572208  je 0x57221a 
0057220a  dec eax 
0057220b  jne 0x5722fc 
00572211  lea eax, [ebp - 0x28] 
00572214  push eax 
00572215  jmp 0x5722ee 
0057221a  lea ecx, [ebp - 0x28] 
0057221d  push ecx 
0057221e  jmp 0x5722ee 
00572223  movsx eax, word ptr [0x5e0288] 
0057222a  dec eax 
0057222b  je 0x5722ea 
00572231  dec eax 
00572232  je 0x572290 
00572234  dec eax 
00572235  jne 0x5722fc 
0057223b  mov eax, dword ptr [0x5e136c] 
00572240  test eax, eax 
00572242  jne 0x572254 
00572244  push 0x5e136c 
00572249  push 0x40c8e8 
0057224e  call dword ptr [0x5ea460] __vbaNew2
00572254  mov esi, dword ptr [0x5e136c] 
0057225a  mov edx, dword ptr [esi] 
0057225c  push edi 
0057225d  lea eax, [ebp - 0x18] 
00572260  push eax 
00572261  mov dword ptr [ebp - 0x48], edx 
00572264  call dword ptr [0x5ea364] __vbaObjSetAddref
0057226a  mov ecx, dword ptr [ebp - 0x48] 
0057226d  push eax 
0057226e  push esi 
0057226f  call dword ptr [ecx + 0x10] 
00572272  test eax, eax 
00572274  jge 0x5722df 
00572276  push 0x10 
00572278  push 0x40c8d8 
0057227d  push esi 
0057227e  push eax 
0057227f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00572285  lea ecx, [ebp - 0x18] 
00572288  call dword ptr [0x5ea514] __vbaFreeObj
0057228e  jmp 0x5722fc 
00572290  call 0x5abc20 
00572295  mov eax, dword ptr [0x5e136c] 
0057229a  test eax, eax 
0057229c  jne 0x5722ae 
0057229e  push 0x5e136c 
005722a3  push 0x40c8e8 
005722a8  call dword ptr [0x5ea460] __vbaNew2
005722ae  mov esi, dword ptr [0x5e136c] 
005722b4  mov edx, dword ptr [esi] 
005722b6  push edi 
005722b7  lea eax, [ebp - 0x18] 
005722ba  push eax 
005722bb  mov dword ptr [ebp - 0x4c], edx 
005722be  call dword ptr [0x5ea364] __vbaObjSetAddref
005722c4  mov ecx, dword ptr [ebp - 0x4c] 
005722c7  push eax 
005722c8  push esi 
005722c9  call dword ptr [ecx + 0x10] 
005722cc  test eax, eax 
005722ce  jge 0x5722df 
005722d0  push 0x10 
005722d2  push 0x40c8d8 
005722d7  push esi 
005722d8  push eax 
005722d9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005722df  lea ecx, [ebp - 0x18] 
005722e2  call dword ptr [0x5ea514] __vbaFreeObj
005722e8  jmp 0x5722fc 
005722ea  lea edx, [ebp - 0x28] 
005722ed  push edx 
005722ee  call 0x5aed50 
005722f3  lea ecx, [ebp - 0x28] 
005722f6  call dword ptr [0x5ea2d8] __vbaFreeVar
005722fc  mov dword ptr [ebp - 4], 0 
00572303  push 0x57231e 
00572308  jmp 0x57231d 
0057230a  lea ecx, [ebp - 0x18] 
0057230d  call dword ptr [0x5ea514] __vbaFreeObj
00572313  lea ecx, [ebp - 0x28] 
00572316  call dword ptr [0x5ea2d8] __vbaFreeVar
0057231c  ret  
0057231d  ret  
0057231e  mov eax, dword ptr [ebp + 8] 
00572321  mov ecx, dword ptr [eax] 
00572323  push eax 
00572324  call dword ptr [ecx + 8] 
00572327  mov ecx, dword ptr [ebp - 0x14] 
0057232a  mov eax, dword ptr [ebp - 4] 
0057232d  pop edi 
0057232e  pop esi 
0057232f  mov dword ptr fs:[0], ecx 
00572336  pop ebx 
00572337  mov esp, ebp 
00572339  pop ebp 
0057233a  ret 8 
0057233d  nop  
0057233e  nop  
0057233f  nop  
