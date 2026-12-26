0057b0e0  push ebp 
0057b0e1  mov ebp, esp 
0057b0e3  sub esp, 0xc 
0057b0e6  push 0x402376 
0057b0eb  mov eax, dword ptr fs:[0] 
0057b0f1  push eax 
0057b0f2  mov dword ptr fs:[0], esp 
0057b0f9  sub esp, 0x5c 
0057b0fc  push ebx 
0057b0fd  push esi 
0057b0fe  mov esi, dword ptr [ebp + 8] 
0057b101  push edi 
0057b102  mov eax, esi 
0057b104  and esi, 0xfffffffe 
0057b107  mov ecx, dword ptr [esi] 
0057b109  mov dword ptr [ebp - 0xc], esp 
0057b10c  and eax, 1 
0057b10f  mov dword ptr [ebp - 8], 0x401678 
0057b116  push esi 
0057b117  mov dword ptr [ebp - 4], eax 
0057b11a  mov dword ptr [ebp + 8], esi 
0057b11d  call dword ptr [ecx + 4] 
0057b120  xor edi, edi 
0057b122  push 0x5e017c 
0057b127  lea edx, [ebp - 0x48] 
0057b12a  mov dword ptr [ebp - 0x48], edi 
0057b12d  push edx 
0057b12e  mov dword ptr [ebp - 0x18], edi 
0057b131  mov dword ptr [ebp - 0x28], edi 
0057b134  mov dword ptr [ebp - 0x38], edi 
0057b137  mov dword ptr [ebp - 0x58], edi 
0057b13a  mov dword ptr [ebp - 0x40], 1 
0057b141  mov dword ptr [ebp - 0x48], 0x8002 
0057b148  call dword ptr [0x5ea49c] __vbaVarTstNe
0057b14e  test ax, ax 
0057b151  je 0x57b367 
0057b157  cmp word ptr [esi + 0x90], di 
0057b15e  jne 0x57b367 
0057b164  cmp word ptr [esi + 0x92], di 
0057b16b  jne 0x57b1c7 
0057b16d  cmp dword ptr [0x5e0574], edi 
0057b173  jne 0x57b185 
0057b175  push 0x5e0574 
0057b17a  push 0x402f1c 
0057b17f  call dword ptr [0x5ea460] __vbaNew2
0057b185  mov edi, dword ptr [0x5e0574] 
0057b18b  mov edx, 0x5e0458 
0057b190  lea ecx, [ebp - 0x28] 
0057b193  call dword ptr [0x5ea4d0] __vbaVarCopy
0057b199  mov eax, dword ptr [edi] 
0057b19b  lea ecx, [ebp - 0x28] 
0057b19e  push ecx 
0057b19f  push edi 
0057b1a0  call dword ptr [eax + 0x6fc] 
0057b1a6  test eax, eax 
0057b1a8  jge 0x57b1bc 
0057b1aa  push 0x6fc 
0057b1af  push 0x40cbb8 
0057b1b4  push edi 
0057b1b5  push eax 
0057b1b6  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057b1bc  lea ecx, [ebp - 0x28] 
0057b1bf  call dword ptr [0x5ea2d8] __vbaFreeVar
0057b1c5  xor edi, edi 
0057b1c7  mov edx, dword ptr [esi] 
0057b1c9  push edi 
0057b1ca  push 0x68030000 
0057b1cf  push esi 
0057b1d0  mov word ptr [esi + 0x92], 0xffff 
0057b1d9  call dword ptr [edx + 0x334] 
0057b1df  mov ebx, dword ptr [0x5ea358] 
0057b1e5  push eax 
0057b1e6  lea eax, [ebp - 0x18] 
0057b1e9  push eax 
0057b1ea  call ebx 
0057b1ec  push eax 
0057b1ed  lea ecx, [ebp - 0x28] 
0057b1f0  push ecx 
0057b1f1  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057b1f7  add esp, 0x10 
0057b1fa  push eax 
0057b1fb  call dword ptr [0x5ea450] __vbaI2Var
0057b201  movsx edx, ax 
0057b204  mov dword ptr [ebp - 0x6c], edx 
0057b207  lea ecx, [ebp - 0x18] 
0057b20a  fild dword ptr [ebp - 0x6c] 
0057b20d  fstp dword ptr [ebp - 0x70] 
0057b210  fld dword ptr [ebp - 0x70] 
0057b213  cmp dword ptr [0x5e0000], 0 
0057b21a  jne 0x57b224 
0057b21c  fdiv dword ptr [0x401668] 
0057b222  jmp 0x57b22f 
0057b224  push dword ptr [0x401668] 
0057b22a  call 0x402388 
0057b22f  fstp qword ptr [esi + 0x88] 
0057b235  fnstsw ax 
0057b237  test al, 0xd 
0057b239  jne 0x57b3af 
0057b23f  call dword ptr [0x5ea514] __vbaFreeObj
0057b245  lea ecx, [ebp - 0x28] 
0057b248  call dword ptr [0x5ea2d8] __vbaFreeVar
0057b24e  cmp dword ptr [0x5e0588], edi 
0057b254  jne 0x57b266 
0057b256  push 0x5e0588 
0057b25b  push 0x4090f8 
0057b260  call dword ptr [0x5ea460] __vbaNew2
0057b266  mov edi, dword ptr [0x5e0588] 
0057b26c  mov eax, dword ptr [edi] 
0057b26e  lea ecx, [ebp - 0x28] 
0057b271  push ecx 
0057b272  push edi 
0057b273  call dword ptr [eax + 0x754] 
0057b279  test eax, eax 
0057b27b  jge 0x57b28f 
0057b27d  push 0x754 
0057b282  push 0x40cc9c 
0057b287  push edi 
0057b288  push eax 
0057b289  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057b28f  lea edx, [ebp - 0x28] 
0057b292  push edx 
0057b293  call dword ptr [0x5ea2e8] __vbaStrVarMove
0057b299  fld qword ptr [esi + 0x88] 
0057b29f  mov dword ptr [ebp - 0x30], eax 
0057b2a2  fstp dword ptr [ebp - 0x50] 
0057b2a5  mov eax, 8 
0057b2aa  mov dword ptr [ebp - 0x38], eax 
0057b2ad  mov dword ptr [ebp - 0x48], eax 
0057b2b0  mov eax, dword ptr [0x5e0588] 
0057b2b5  test eax, eax 
0057b2b7  mov dword ptr [ebp - 0x40], 0x40f5b8 
0057b2be  mov esi, 4 
0057b2c3  jne 0x57b2da 
0057b2c5  push 0x5e0588 
0057b2ca  push 0x4090f8 
0057b2cf  call dword ptr [0x5ea460] __vbaNew2
0057b2d5  mov eax, dword ptr [0x5e0588] 
0057b2da  mov edx, dword ptr [ebp - 0x38] 
0057b2dd  sub esp, 0x10 
0057b2e0  mov ecx, esp 
0057b2e2  mov dword ptr [ecx], edx 
0057b2e4  mov edx, dword ptr [ebp - 0x34] 
0057b2e7  mov dword ptr [ecx + 4], edx 
0057b2ea  mov edx, dword ptr [ebp - 0x30] 
0057b2ed  mov dword ptr [ecx + 8], edx 
0057b2f0  mov edx, dword ptr [ebp - 0x2c] 
0057b2f3  mov dword ptr [ecx + 0xc], edx 
0057b2f6  mov edx, dword ptr [ebp - 0x48] 
0057b2f9  sub esp, 0x10 
0057b2fc  mov ecx, esp 
0057b2fe  mov dword ptr [ecx], edx 
0057b300  mov edx, dword ptr [ebp - 0x44] 
0057b303  mov dword ptr [ecx + 4], edx 
0057b306  mov edx, dword ptr [ebp - 0x40] 
0057b309  mov dword ptr [ecx + 8], edx 
0057b30c  mov edx, dword ptr [ebp - 0x3c] 
0057b30f  mov dword ptr [ecx + 0xc], edx 
0057b312  mov edx, dword ptr [ebp - 0x54] 
0057b315  sub esp, 0x10 
0057b318  mov ecx, esp 
0057b31a  mov dword ptr [ecx], esi 
0057b31c  mov dword ptr [ecx + 4], edx 
0057b31f  mov edx, dword ptr [ebp - 0x50] 
0057b322  mov dword ptr [ecx + 8], edx 
0057b325  mov edx, dword ptr [ebp - 0x4c] 
0057b328  push 3 
0057b32a  push 0x1f 
0057b32c  mov dword ptr [ecx + 0xc], edx 
0057b32f  mov ecx, dword ptr [eax] 
0057b331  push eax 
0057b332  call dword ptr [ecx + 0x34c] 
0057b338  push eax 
0057b339  lea edx, [ebp - 0x18] 
0057b33c  push edx 
0057b33d  call ebx 
0057b33f  push eax 
0057b340  call dword ptr [0x5ea2e4] __vbaLateIdCall
0057b346  add esp, 0x3c 
0057b349  lea ecx, [ebp - 0x18] 
0057b34c  call dword ptr [0x5ea514] __vbaFreeObj
0057b352  lea eax, [ebp - 0x38] 
0057b355  push eax 
0057b356  lea ecx, [ebp - 0x28] 
0057b359  push ecx 
0057b35a  push 2 
0057b35c  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057b362  add esp, 0xc 
0057b365  xor edi, edi 
0057b367  mov dword ptr [ebp - 4], edi 
0057b36a  wait  
0057b36b  push 0x57b390 
0057b370  jmp 0x57b38f 
0057b372  lea ecx, [ebp - 0x18] 
0057b375  call dword ptr [0x5ea514] __vbaFreeObj
0057b37b  lea edx, [ebp - 0x38] 
0057b37e  push edx 
0057b37f  lea eax, [ebp - 0x28] 
0057b382  push eax 
0057b383  push 2 
0057b385  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057b38b  add esp, 0xc 
0057b38e  ret  
0057b38f  ret  
0057b390  mov eax, dword ptr [ebp + 8] 
0057b393  mov ecx, dword ptr [eax] 
0057b395  push eax 
0057b396  call dword ptr [ecx + 8] 
0057b399  mov ecx, dword ptr [ebp - 0x14] 
0057b39c  mov eax, dword ptr [ebp - 4] 
0057b39f  pop edi 
0057b3a0  pop esi 
0057b3a1  mov dword ptr fs:[0], ecx 
0057b3a8  pop ebx 
0057b3a9  mov esp, ebp 
0057b3ab  pop ebp 
0057b3ac  ret 4 
0057b3af  jmp 0x40237c 
0057b3b4  nop  
0057b3b5  nop  
0057b3b6  nop  
0057b3b7  nop  
0057b3b8  nop  
0057b3b9  nop  
0057b3ba  nop  
0057b3bb  nop  
0057b3bc  nop  
0057b3bd  nop  
0057b3be  nop  
0057b3bf  nop  
