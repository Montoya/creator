00565370  push ebp 
00565371  mov ebp, esp 
00565373  sub esp, 0xc 
00565376  push 0x402376 
0056537b  mov eax, dword ptr fs:[0] 
00565381  push eax 
00565382  mov dword ptr fs:[0], esp 
00565389  sub esp, 0x38 
0056538c  push ebx 
0056538d  push esi 
0056538e  push edi 
0056538f  mov edi, dword ptr [ebp + 8] 
00565392  mov eax, edi 
00565394  and edi, 0xfffffffe 
00565397  mov ecx, dword ptr [edi] 
00565399  mov dword ptr [ebp - 0xc], esp 
0056539c  and eax, 1 
0056539f  mov dword ptr [ebp - 8], 0x401218 
005653a6  push edi 
005653a7  mov dword ptr [ebp - 4], eax 
005653aa  mov dword ptr [ebp + 8], edi 
005653ad  call dword ptr [ecx + 4] 
005653b0  xor esi, esi 
005653b2  push 0x5e017c 
005653b7  lea edx, [ebp - 0x3c] 
005653ba  mov dword ptr [ebp - 0x3c], esi 
005653bd  push edx 
005653be  mov dword ptr [ebp - 0x18], esi 
005653c1  mov dword ptr [ebp - 0x1c], esi 
005653c4  mov dword ptr [ebp - 0x2c], esi 
005653c7  mov dword ptr [ebp - 0x34], 1 
005653ce  mov dword ptr [ebp - 0x3c], 0x8002 
005653d5  call dword ptr [0x5ea3c0] __vbaVarTstEq
005653db  test ax, ax 
005653de  je 0x565405 
005653e0  mov edx, 0x40e9f8 
005653e5  lea ecx, [ebp - 0x18] 
005653e8  call dword ptr [0x5ea474] __vbaStrCopy
005653ee  lea eax, [ebp - 0x18] 
005653f1  push eax 
005653f2  call 0x5b0550 
005653f7  lea ecx, [ebp - 0x18] 
005653fa  call dword ptr [0x5ea510] __vbaFreeStr
00565400  jmp 0x56553e 
00565405  call 0x5abb80 
0056540a  mov eax, dword ptr [0x5e0574] 
0056540f  cmp eax, esi 
00565411  mov word ptr [0x5e0072], si 
00565418  jne 0x56542f 
0056541a  push 0x5e0574 
0056541f  push 0x402f1c 
00565424  call dword ptr [0x5ea460] __vbaNew2
0056542a  mov eax, dword ptr [0x5e0574] 
0056542f  mov ecx, dword ptr [eax] 
00565431  push esi 
00565432  push 8 
00565434  push eax 
00565435  call dword ptr [ecx + 0x2fc] 
0056543b  mov ebx, dword ptr [0x5ea358] 
00565441  push eax 
00565442  lea edx, [ebp - 0x1c] 
00565445  push edx 
00565446  call ebx 
00565448  push eax 
00565449  call dword ptr [0x5ea2e4] __vbaLateIdCall
0056544f  add esp, 0xc 
00565452  lea ecx, [ebp - 0x1c] 
00565455  call dword ptr [0x5ea514] __vbaFreeObj
0056545b  cmp dword ptr [0x5e0574], esi 
00565461  jne 0x565473 
00565463  push 0x5e0574 
00565468  push 0x402f1c 
0056546d  call dword ptr [0x5ea460] __vbaNew2
00565473  mov esi, dword ptr [0x5e0574] 
00565479  mov edx, 0x5e04d8 
0056547e  lea ecx, [ebp - 0x2c] 
00565481  call dword ptr [0x5ea4d0] __vbaVarCopy
00565487  mov eax, dword ptr [esi] 
00565489  lea ecx, [ebp - 0x2c] 
0056548c  push ecx 
0056548d  push esi 
0056548e  call dword ptr [eax + 0x6fc] 
00565494  test eax, eax 
00565496  jge 0x5654aa 
00565498  push 0x6fc 
0056549d  push 0x40cbb8 
005654a2  push esi 
005654a3  push eax 
005654a4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005654aa  lea ecx, [ebp - 0x2c] 
005654ad  call dword ptr [0x5ea2d8] __vbaFreeVar
005654b3  mov edx, dword ptr [edi] 
005654b5  push edi 
005654b6  call dword ptr [edx + 0x328] 
005654bc  push eax 
005654bd  lea eax, [ebp - 0x1c] 
005654c0  push eax 
005654c1  call ebx 
005654c3  mov esi, eax 
005654c5  mov ebx, dword ptr [esi] 
005654c7  push 0 
005654c9  call dword ptr [0x5ea2b8] __vbaStrI2
005654cf  mov edx, eax 
005654d1  lea ecx, [ebp - 0x18] 
005654d4  call dword ptr [0x5ea4e8] __vbaStrMove
005654da  push eax 
005654db  push esi 
005654dc  call dword ptr [ebx + 0x74] 
005654df  test eax, eax 
005654e1  jge 0x5654f2 
005654e3  push 0x74 
005654e5  push 0x40e0fc 
005654ea  push esi 
005654eb  push eax 
005654ec  call dword ptr [0x5ea324] __vbaHresultCheckObj
005654f2  lea ecx, [ebp - 0x18] 
005654f5  call dword ptr [0x5ea510] __vbaFreeStr
005654fb  mov ebx, dword ptr [0x5ea514] 
00565501  lea ecx, [ebp - 0x1c] 
00565504  call ebx 
00565506  mov ecx, dword ptr [edi] 
00565508  push edi 
00565509  call dword ptr [ecx + 0x328] 
0056550f  push eax 
00565510  lea edx, [ebp - 0x1c] 
00565513  push edx 
00565514  call dword ptr [0x5ea358] __vbaObjSet
0056551a  mov esi, eax 
0056551c  mov eax, dword ptr [esi] 
0056551e  push -1 
00565520  push esi 
00565521  call dword ptr [eax + 0x5c] 
00565524  test eax, eax 
00565526  jge 0x565537 
00565528  push 0x5c 
0056552a  push 0x40e0fc 
0056552f  push esi 
00565530  push eax 
00565531  call dword ptr [0x5ea324] __vbaHresultCheckObj
00565537  lea ecx, [ebp - 0x1c] 
0056553a  call ebx 
0056553c  xor esi, esi 
0056553e  mov dword ptr [ebp - 4], esi 
00565541  push 0x565565 
00565546  jmp 0x565564 
00565548  lea ecx, [ebp - 0x18] 
0056554b  call dword ptr [0x5ea510] __vbaFreeStr
00565551  lea ecx, [ebp - 0x1c] 
00565554  call dword ptr [0x5ea514] __vbaFreeObj
0056555a  lea ecx, [ebp - 0x2c] 
0056555d  call dword ptr [0x5ea2d8] __vbaFreeVar
00565563  ret  
00565564  ret  
00565565  mov eax, dword ptr [ebp + 8] 
00565568  mov ecx, dword ptr [eax] 
0056556a  push eax 
0056556b  call dword ptr [ecx + 8] 
0056556e  mov ecx, dword ptr [ebp - 0x14] 
00565571  mov eax, dword ptr [ebp - 4] 
00565574  pop edi 
00565575  pop esi 
00565576  mov dword ptr fs:[0], ecx 
0056557d  pop ebx 
0056557e  mov esp, ebp 
00565580  pop ebp 
00565581  ret 4 
00565584  nop  
00565585  nop  
00565586  nop  
00565587  nop  
00565588  nop  
00565589  nop  
0056558a  nop  
0056558b  nop  
0056558c  nop  
0056558d  nop  
0056558e  nop  
0056558f  nop  
