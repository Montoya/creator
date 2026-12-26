005ca900  push ebp 
005ca901  mov ebp, esp 
005ca903  sub esp, 0xc 
005ca906  push 0x402376 
005ca90b  mov eax, dword ptr fs:[0] 
005ca911  push eax 
005ca912  mov dword ptr fs:[0], esp 
005ca919  sub esp, 0x98 
005ca91f  push ebx 
005ca920  push esi 
005ca921  mov esi, dword ptr [ebp + 8] 
005ca924  push edi 
005ca925  mov eax, esi 
005ca927  and esi, 0xfffffffe 
005ca92a  mov ecx, dword ptr [esi] 
005ca92c  mov dword ptr [ebp - 0xc], esp 
005ca92f  and eax, 1 
005ca932  mov dword ptr [ebp - 8], 0x4020b0 
005ca939  push esi 
005ca93a  mov dword ptr [ebp - 4], eax 
005ca93d  mov dword ptr [ebp + 8], esi 
005ca940  call dword ptr [ecx + 4] 
005ca943  xor edi, edi 
005ca945  push 0x5e017c 
005ca94a  lea edx, [ebp - 0x70] 
005ca94d  mov dword ptr [ebp - 0x70], edi 
005ca950  push edx 
005ca951  mov dword ptr [ebp - 0x18], edi 
005ca954  mov dword ptr [ebp - 0x1c], edi 
005ca957  mov dword ptr [ebp - 0x20], edi 
005ca95a  mov dword ptr [ebp - 0x24], edi 
005ca95d  mov dword ptr [ebp - 0x28], edi 
005ca960  mov dword ptr [ebp - 0x2c], edi 
005ca963  mov dword ptr [ebp - 0x30], edi 
005ca966  mov dword ptr [ebp - 0x40], edi 
005ca969  mov dword ptr [ebp - 0x50], edi 
005ca96c  mov dword ptr [ebp - 0x60], edi 
005ca96f  mov dword ptr [ebp - 0x68], 1 
005ca976  mov dword ptr [ebp - 0x70], 0x8002 
005ca97d  call dword ptr [0x5ea49c] __vbaVarTstNe
005ca983  test ax, ax 
005ca986  je 0x5cac2c 
005ca98c  cmp word ptr [esi + 0xa4], di 
005ca993  jne 0x5ca9ed 
005ca995  cmp dword ptr [0x5e0574], edi 
005ca99b  jne 0x5ca9ad 
005ca99d  push 0x5e0574 
005ca9a2  push 0x402f1c 
005ca9a7  call dword ptr [0x5ea460] __vbaNew2
005ca9ad  mov ebx, dword ptr [0x5e0574] 
005ca9b3  mov edx, 0x5e0458 
005ca9b8  lea ecx, [ebp - 0x40] 
005ca9bb  call dword ptr [0x5ea4d0] __vbaVarCopy
005ca9c1  mov eax, dword ptr [ebx] 
005ca9c3  lea ecx, [ebp - 0x40] 
005ca9c6  push ecx 
005ca9c7  push ebx 
005ca9c8  call dword ptr [eax + 0x6fc] 
005ca9ce  cmp eax, edi 
005ca9d0  jge 0x5ca9e4 
005ca9d2  push 0x6fc 
005ca9d7  push 0x40cbb8 
005ca9dc  push ebx 
005ca9dd  push eax 
005ca9de  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ca9e4  lea ecx, [ebp - 0x40] 
005ca9e7  call dword ptr [0x5ea2d8] __vbaFreeVar
005ca9ed  mov edx, dword ptr [esi] 
005ca9ef  push edi 
005ca9f0  push 0x68030000 
005ca9f5  push esi 
005ca9f6  mov word ptr [esi + 0xa4], 0xffff 
005ca9ff  call dword ptr [edx + 0x354] 
005caa05  mov edi, dword ptr [0x5ea358] 
005caa0b  push eax 
005caa0c  lea eax, [ebp - 0x18] 
005caa0f  push eax 
005caa10  call edi 
005caa12  mov ebx, dword ptr [0x5ea3e4] 
005caa18  push eax 
005caa19  lea ecx, [ebp - 0x40] 
005caa1c  push ecx 
005caa1d  call ebx 
005caa1f  add esp, 0x10 
005caa22  push eax 
005caa23  call dword ptr [0x5ea450] __vbaI2Var
005caa29  movsx edx, ax 
005caa2c  mov dword ptr [ebp - 0x98], edx 
005caa32  fild dword ptr [ebp - 0x98] 
005caa38  fstp qword ptr [ebp - 0xa0] 
005caa3e  fld qword ptr [ebp - 0xa0] 
005caa44  fmul qword ptr [0x402060] 
005caa4a  fnstsw ax 
005caa4c  test al, 0xd 
005caa4e  jne 0x5cac96 
005caa54  call dword ptr [0x5ea4c0] __vbaFpI2
005caa5a  add ax, 0x19 
005caa5e  jo 0x5cac9b 
005caa64  lea edx, [ebp - 0x70] 
005caa67  mov ecx, 0x5e00bc 
005caa6c  mov word ptr [ebp - 0x68], ax 
005caa70  mov dword ptr [ebp - 0x70], 2 
005caa77  call dword ptr [0x5ea2cc] __vbaVarMove
005caa7d  lea ecx, [ebp - 0x18] 
005caa80  call dword ptr [0x5ea514] __vbaFreeObj
005caa86  lea ecx, [ebp - 0x40] 
005caa89  call dword ptr [0x5ea2d8] __vbaFreeVar
005caa8f  mov eax, dword ptr [esi] 
005caa91  push 0 
005caa93  push 0x68030000 
005caa98  push esi 
005caa99  call dword ptr [eax + 0x354] 
005caa9f  push eax 
005caaa0  lea ecx, [ebp - 0x18] 
005caaa3  push ecx 
005caaa4  call edi 
005caaa6  push eax 
005caaa7  lea edx, [ebp - 0x40] 
005caaaa  push edx 
005caaab  call ebx 
005caaad  mov eax, dword ptr [esi] 
005caaaf  add esp, 0x10 
005caab2  push esi 
005caab3  call dword ptr [eax + 0x324] 
005caab9  push eax 
005caaba  lea ecx, [ebp - 0x30] 
005caabd  push ecx 
005caabe  call edi 
005caac0  mov edx, dword ptr [esi] 
005caac2  push 0x40c928 
005caac7  push 0 
005caac9  push 4 
005caacb  push esi 
005caacc  mov dword ptr [ebp - 0x84], eax 
005caad2  call dword ptr [edx + 0x358] 
005caad8  push eax 
005caad9  lea eax, [ebp - 0x1c] 
005caadc  push eax 
005caadd  call edi 
005caadf  push eax 
005caae0  lea ecx, [ebp - 0x50] 
005caae3  push ecx 
005caae4  call ebx 
005caae6  add esp, 0x10 
005caae9  push eax 
005caaea  call dword ptr [0x5ea3d4] __vbaCastObjVar
005caaf0  push eax 
005caaf1  lea edx, [ebp - 0x20] 
005caaf4  push edx 
005caaf5  call edi 
005caaf7  mov esi, eax 
005caaf9  lea eax, [ebp - 0x40] 
005caafc  push eax 
005caafd  call dword ptr [0x5ea450] __vbaI2Var
005cab03  imul ax, ax, 4 
005cab07  jo 0x5cac9b 
005cab0d  movsx ecx, ax 
005cab10  mov dword ptr [ebp - 0xa4], ecx 
005cab16  fild dword ptr [ebp - 0xa4] 
005cab1c  fstp dword ptr [ebp - 0xa8] 
005cab22  fld dword ptr [ebp - 0xa8] 
005cab28  cmp dword ptr [0x5e0000], 0 
005cab2f  jne 0x5cab39 
005cab31  fdiv dword ptr [0x402068] 
005cab37  jmp 0x5cab44 
005cab39  push dword ptr [0x402068] 
005cab3f  call 0x402388 
005cab44  fnstsw ax 
005cab46  test al, 0xd 
005cab48  jne 0x5cac96 
005cab4e  call dword ptr [0x5ea504] __vbaFPInt
005cab54  fsub dword ptr [0x40206c] 
005cab5a  lea ecx, [ebp - 0x60] 
005cab5d  mov dword ptr [ebp - 0x60], 4 
005cab64  fstp dword ptr [ebp - 0x58] 
005cab67  fnstsw ax 
005cab69  test al, 0xd 
005cab6b  jne 0x5cac96 
005cab71  mov edx, dword ptr [esi] 
005cab73  lea eax, [ebp - 0x24] 
005cab76  push eax 
005cab77  push ecx 
005cab78  push esi 
005cab79  call dword ptr [edx + 0x24] 
005cab7c  test eax, eax 
005cab7e  jge 0x5cab93 
005cab80  mov ebx, dword ptr [0x5ea324] 
005cab86  push 0x24 
005cab88  push 0x40c928 
005cab8d  push esi 
005cab8e  push eax 
005cab8f  call ebx 
005cab91  jmp 0x5cab99 
005cab93  mov ebx, dword ptr [0x5ea324] 
005cab99  mov eax, dword ptr [ebp - 0x24] 
005cab9c  mov edx, dword ptr [eax] 
005cab9e  lea ecx, [ebp - 0x28] 
005caba1  push ecx 
005caba2  push eax 
005caba3  mov esi, eax 
005caba5  call dword ptr [edx + 0x34] 
005caba8  test eax, eax 
005cabaa  jge 0x5cabb7 
005cabac  push 0x34 
005cabae  push 0x40c970 
005cabb3  push esi 
005cabb4  push eax 
005cabb5  call ebx 
005cabb7  mov eax, dword ptr [ebp - 0x28] 
005cabba  mov esi, dword ptr [ebp - 0x84] 
005cabc0  push eax 
005cabc1  mov dword ptr [ebp - 0x28], 0 
005cabc8  mov edx, dword ptr [esi] 
005cabca  lea eax, [ebp - 0x2c] 
005cabcd  push eax 
005cabce  mov dword ptr [ebp - 0xac], edx 
005cabd4  call edi 
005cabd6  mov ecx, dword ptr [ebp - 0xac] 
005cabdc  push eax 
005cabdd  push esi 
005cabde  call dword ptr [ecx + 0x5c] 
005cabe1  test eax, eax 
005cabe3  jge 0x5cabf0 
005cabe5  push 0x5c 
005cabe7  push 0x40c980 
005cabec  push esi 
005cabed  push eax 
005cabee  call ebx 
005cabf0  lea edx, [ebp - 0x30] 
005cabf3  push edx 
005cabf4  lea eax, [ebp - 0x2c] 
005cabf7  push eax 
005cabf8  lea ecx, [ebp - 0x24] 
005cabfb  push ecx 
005cabfc  lea edx, [ebp - 0x20] 
005cabff  push edx 
005cac00  lea eax, [ebp - 0x1c] 
005cac03  push eax 
005cac04  lea ecx, [ebp - 0x18] 
005cac07  push ecx 
005cac08  push 6 
005cac0a  call dword ptr [0x5ea300] __vbaFreeObjList
005cac10  add esp, 0x1c 
005cac13  lea edx, [ebp - 0x60] 
005cac16  push edx 
005cac17  lea eax, [ebp - 0x50] 
005cac1a  push eax 
005cac1b  lea ecx, [ebp - 0x40] 
005cac1e  push ecx 
005cac1f  push 3 
005cac21  call dword ptr [0x5ea2f0] __vbaFreeVarList
005cac27  add esp, 0x10 
005cac2a  xor edi, edi 
005cac2c  mov dword ptr [ebp - 4], edi 
005cac2f  wait  
005cac30  push 0x5cac77 
005cac35  jmp 0x5cac76 
005cac37  lea edx, [ebp - 0x30] 
005cac3a  push edx 
005cac3b  lea eax, [ebp - 0x2c] 
005cac3e  push eax 
005cac3f  lea ecx, [ebp - 0x28] 
005cac42  push ecx 
005cac43  lea edx, [ebp - 0x24] 
005cac46  push edx 
005cac47  lea eax, [ebp - 0x20] 
005cac4a  push eax 
005cac4b  lea ecx, [ebp - 0x1c] 
005cac4e  push ecx 
005cac4f  lea edx, [ebp - 0x18] 
005cac52  push edx 
005cac53  push 7 
005cac55  call dword ptr [0x5ea300] __vbaFreeObjList
005cac5b  add esp, 0x20 
005cac5e  lea eax, [ebp - 0x60] 
005cac61  push eax 
005cac62  lea ecx, [ebp - 0x50] 
005cac65  push ecx 
005cac66  lea edx, [ebp - 0x40] 
005cac69  push edx 
005cac6a  push 3 
005cac6c  call dword ptr [0x5ea2f0] __vbaFreeVarList
005cac72  add esp, 0x10 
005cac75  ret  
005cac76  ret  
005cac77  mov eax, dword ptr [ebp + 8] 
005cac7a  mov ecx, dword ptr [eax] 
005cac7c  push eax 
005cac7d  call dword ptr [ecx + 8] 
005cac80  mov ecx, dword ptr [ebp - 0x14] 
005cac83  mov eax, dword ptr [ebp - 4] 
005cac86  pop edi 
005cac87  pop esi 
005cac88  mov dword ptr fs:[0], ecx 
005cac8f  pop ebx 
005cac90  mov esp, ebp 
005cac92  pop ebp 
005cac93  ret 4 
005cac96  jmp 0x40237c 
005cac9b  call dword ptr [0x5ea458] __vbaErrorOverflow
005caca1  nop  
005caca2  nop  
005caca3  nop  
005caca4  nop  
005caca5  nop  
005caca6  nop  
005caca7  nop  
005caca8  nop  
005caca9  nop  
005cacaa  nop  
005cacab  nop  
005cacac  nop  
005cacad  nop  
005cacae  nop  
005cacaf  nop  
