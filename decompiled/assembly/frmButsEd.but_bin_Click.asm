005648f0  push ebp 
005648f1  mov ebp, esp 
005648f3  sub esp, 0xc 
005648f6  push 0x402376 
005648fb  mov eax, dword ptr fs:[0] 
00564901  push eax 
00564902  mov dword ptr fs:[0], esp 
00564909  sub esp, 0x38 
0056490c  push ebx 
0056490d  push esi 
0056490e  mov esi, dword ptr [ebp + 8] 
00564911  push edi 
00564912  mov eax, esi 
00564914  and esi, 0xfffffffe 
00564917  mov ecx, dword ptr [esi] 
00564919  mov dword ptr [ebp - 0xc], esp 
0056491c  and eax, 1 
0056491f  mov dword ptr [ebp - 8], 0x4011b8 
00564926  push esi 
00564927  mov dword ptr [ebp - 4], eax 
0056492a  mov dword ptr [ebp + 8], esi 
0056492d  call dword ptr [ecx + 4] 
00564930  xor edi, edi 
00564932  push 0x5e017c 
00564937  lea edx, [ebp - 0x3c] 
0056493a  mov dword ptr [ebp - 0x3c], edi 
0056493d  push edx 
0056493e  mov dword ptr [ebp - 0x18], edi 
00564941  mov dword ptr [ebp - 0x1c], edi 
00564944  mov dword ptr [ebp - 0x2c], edi 
00564947  mov dword ptr [ebp - 0x34], 1 
0056494e  mov dword ptr [ebp - 0x3c], 0x8002 
00564955  call dword ptr [0x5ea3c0] __vbaVarTstEq
0056495b  test ax, ax 
0056495e  je 0x564985 
00564960  mov edx, 0x40e910 
00564965  lea ecx, [ebp - 0x18] 
00564968  call dword ptr [0x5ea474] __vbaStrCopy
0056496e  lea eax, [ebp - 0x18] 
00564971  push eax 
00564972  call 0x5b0550 
00564977  lea ecx, [ebp - 0x18] 
0056497a  call dword ptr [0x5ea510] __vbaFreeStr
00564980  jmp 0x564afc 
00564985  call 0x5abb80 
0056498a  mov eax, dword ptr [0x5e0574] 
0056498f  cmp eax, edi 
00564991  mov word ptr [0x5e0072], di 
00564998  jne 0x5649af 
0056499a  push 0x5e0574 
0056499f  push 0x402f1c 
005649a4  call dword ptr [0x5ea460] __vbaNew2
005649aa  mov eax, dword ptr [0x5e0574] 
005649af  mov ecx, dword ptr [eax] 
005649b1  push edi 
005649b2  push 8 
005649b4  push eax 
005649b5  call dword ptr [ecx + 0x2fc] 
005649bb  mov ebx, dword ptr [0x5ea358] 
005649c1  push eax 
005649c2  lea edx, [ebp - 0x1c] 
005649c5  push edx 
005649c6  call ebx 
005649c8  push eax 
005649c9  call dword ptr [0x5ea2e4] __vbaLateIdCall
005649cf  add esp, 0xc 
005649d2  lea ecx, [ebp - 0x1c] 
005649d5  call dword ptr [0x5ea514] __vbaFreeObj
005649db  cmp dword ptr [0x5e0574], edi 
005649e1  jne 0x5649f3 
005649e3  push 0x5e0574 
005649e8  push 0x402f1c 
005649ed  call dword ptr [0x5ea460] __vbaNew2
005649f3  mov edi, dword ptr [0x5e0574] 
005649f9  mov edx, 0x5e0508 
005649fe  lea ecx, [ebp - 0x2c] 
00564a01  call dword ptr [0x5ea4d0] __vbaVarCopy
00564a07  mov eax, dword ptr [edi] 
00564a09  lea ecx, [ebp - 0x2c] 
00564a0c  push ecx 
00564a0d  push edi 
00564a0e  call dword ptr [eax + 0x6fc] 
00564a14  test eax, eax 
00564a16  jge 0x564a2a 
00564a18  push 0x6fc 
00564a1d  push 0x40cbb8 
00564a22  push edi 
00564a23  push eax 
00564a24  call dword ptr [0x5ea324] __vbaHresultCheckObj
00564a2a  lea ecx, [ebp - 0x2c] 
00564a2d  call dword ptr [0x5ea2d8] __vbaFreeVar
00564a33  mov edx, dword ptr [esi] 
00564a35  push esi 
00564a36  call dword ptr [edx + 0x314] 
00564a3c  push eax 
00564a3d  lea eax, [ebp - 0x1c] 
00564a40  push eax 
00564a41  call ebx 
00564a43  mov edi, eax 
00564a45  mov ebx, dword ptr [edi] 
00564a47  push 0 
00564a49  call dword ptr [0x5ea2b8] __vbaStrI2
00564a4f  mov edx, eax 
00564a51  lea ecx, [ebp - 0x18] 
00564a54  call dword ptr [0x5ea4e8] __vbaStrMove
00564a5a  push eax 
00564a5b  push edi 
00564a5c  call dword ptr [ebx + 0x74] 
00564a5f  test eax, eax 
00564a61  jge 0x564a72 
00564a63  push 0x74 
00564a65  push 0x40e0fc 
00564a6a  push edi 
00564a6b  push eax 
00564a6c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00564a72  lea ecx, [ebp - 0x18] 
00564a75  call dword ptr [0x5ea510] __vbaFreeStr
00564a7b  lea ecx, [ebp - 0x1c] 
00564a7e  call dword ptr [0x5ea514] __vbaFreeObj
00564a84  mov ecx, dword ptr [esi] 
00564a86  push esi 
00564a87  call dword ptr [ecx + 0x314] 
00564a8d  mov ebx, dword ptr [0x5ea358] 
00564a93  push eax 
00564a94  lea edx, [ebp - 0x1c] 
00564a97  push edx 
00564a98  call ebx 
00564a9a  mov edi, eax 
00564a9c  mov eax, dword ptr [edi] 
00564a9e  push -1 
00564aa0  push edi 
00564aa1  call dword ptr [eax + 0x5c] 
00564aa4  test eax, eax 
00564aa6  jge 0x564ab7 
00564aa8  push 0x5c 
00564aaa  push 0x40e0fc 
00564aaf  push edi 
00564ab0  push eax 
00564ab1  call dword ptr [0x5ea324] __vbaHresultCheckObj
00564ab7  mov edi, dword ptr [0x5ea514] 
00564abd  lea ecx, [ebp - 0x1c] 
00564ac0  call edi 
00564ac2  mov ecx, dword ptr [esi] 
00564ac4  push esi 
00564ac5  call dword ptr [ecx + 0x338] 
00564acb  push eax 
00564acc  lea edx, [ebp - 0x1c] 
00564acf  push edx 
00564ad0  call ebx 
00564ad2  mov esi, eax 
00564ad4  mov eax, dword ptr [esi] 
00564ad6  push 0 
00564ad8  push esi 
00564ad9  call dword ptr [eax + 0x84] 
00564adf  test eax, eax 
00564ae1  jge 0x564af5 
00564ae3  push 0x84 
00564ae8  push 0x40c980 
00564aed  push esi 
00564aee  push eax 
00564aef  call dword ptr [0x5ea324] __vbaHresultCheckObj
00564af5  lea ecx, [ebp - 0x1c] 
00564af8  call edi 
00564afa  xor edi, edi 
00564afc  mov dword ptr [ebp - 4], edi 
00564aff  push 0x564b23 
00564b04  jmp 0x564b22 
00564b06  lea ecx, [ebp - 0x18] 
00564b09  call dword ptr [0x5ea510] __vbaFreeStr
00564b0f  lea ecx, [ebp - 0x1c] 
00564b12  call dword ptr [0x5ea514] __vbaFreeObj
00564b18  lea ecx, [ebp - 0x2c] 
00564b1b  call dword ptr [0x5ea2d8] __vbaFreeVar
00564b21  ret  
00564b22  ret  
00564b23  mov eax, dword ptr [ebp + 8] 
00564b26  mov ecx, dword ptr [eax] 
00564b28  push eax 
00564b29  call dword ptr [ecx + 8] 
00564b2c  mov ecx, dword ptr [ebp - 0x14] 
00564b2f  mov eax, dword ptr [ebp - 4] 
00564b32  pop edi 
00564b33  pop esi 
00564b34  mov dword ptr fs:[0], ecx 
00564b3b  pop ebx 
00564b3c  mov esp, ebp 
00564b3e  pop ebp 
00564b3f  ret 4 
00564b42  nop  
00564b43  nop  
00564b44  nop  
00564b45  nop  
00564b46  nop  
00564b47  nop  
00564b48  nop  
00564b49  nop  
00564b4a  nop  
00564b4b  nop  
00564b4c  nop  
00564b4d  nop  
00564b4e  nop  
00564b4f  nop  
