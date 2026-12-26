0058be90  push ebp 
0058be91  mov ebp, esp 
0058be93  sub esp, 0xc 
0058be96  push 0x402376 
0058be9b  mov eax, dword ptr fs:[0] 
0058bea1  push eax 
0058bea2  mov dword ptr fs:[0], esp 
0058bea9  sub esp, 0x6c 
0058beac  push ebx 
0058bead  push esi 
0058beae  push edi 
0058beaf  mov edi, dword ptr [ebp + 8] 
0058beb2  mov eax, edi 
0058beb4  and edi, 0xfffffffe 
0058beb7  mov ecx, dword ptr [edi] 
0058beb9  mov dword ptr [ebp - 0xc], esp 
0058bebc  and eax, 1 
0058bebf  mov dword ptr [ebp - 8], 0x401830 
0058bec6  push edi 
0058bec7  mov dword ptr [ebp - 4], eax 
0058beca  mov dword ptr [ebp + 8], edi 
0058becd  call dword ptr [ecx + 4] 
0058bed0  xor ebx, ebx 
0058bed2  push 0x5e017c 
0058bed7  lea edx, [ebp - 0x5c] 
0058beda  mov dword ptr [ebp - 0x5c], ebx 
0058bedd  push edx 
0058bede  mov dword ptr [ebp - 0x18], ebx 
0058bee1  mov dword ptr [ebp - 0x1c], ebx 
0058bee4  mov dword ptr [ebp - 0x2c], ebx 
0058bee7  mov dword ptr [ebp - 0x3c], ebx 
0058beea  mov dword ptr [ebp - 0x4c], ebx 
0058beed  mov dword ptr [ebp - 0x6c], ebx 
0058bef0  mov dword ptr [ebp - 0x54], 1 
0058bef7  mov dword ptr [ebp - 0x5c], 0x8002 
0058befe  call dword ptr [0x5ea49c] __vbaVarTstNe
0058bf04  test ax, ax 
0058bf07  je 0x58c0d0 
0058bf0d  cmp word ptr [edi + 0xd0], bx 
0058bf14  jne 0x58bf6e 
0058bf16  cmp dword ptr [0x5e0574], ebx 
0058bf1c  jne 0x58bf2e 
0058bf1e  push 0x5e0574 
0058bf23  push 0x402f1c 
0058bf28  call dword ptr [0x5ea460] __vbaNew2
0058bf2e  mov esi, dword ptr [0x5e0574] 
0058bf34  mov edx, 0x5e0458 
0058bf39  lea ecx, [ebp - 0x2c] 
0058bf3c  call dword ptr [0x5ea4d0] __vbaVarCopy
0058bf42  mov eax, dword ptr [esi] 
0058bf44  lea ecx, [ebp - 0x2c] 
0058bf47  push ecx 
0058bf48  push esi 
0058bf49  call dword ptr [eax + 0x6fc] 
0058bf4f  cmp eax, ebx 
0058bf51  jge 0x58bf65 
0058bf53  push 0x6fc 
0058bf58  push 0x40cbb8 
0058bf5d  push esi 
0058bf5e  push eax 
0058bf5f  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058bf65  lea ecx, [ebp - 0x2c] 
0058bf68  call dword ptr [0x5ea2d8] __vbaFreeVar
0058bf6e  mov word ptr [edi + 0xd0], 0xffff 
0058bf77  cmp dword ptr [0x5e0588], ebx 
0058bf7d  jne 0x58bf8f 
0058bf7f  push 0x5e0588 
0058bf84  push 0x4090f8 
0058bf89  call dword ptr [0x5ea460] __vbaNew2
0058bf8f  mov esi, dword ptr [0x5e0588] 
0058bf95  mov edx, dword ptr [esi] 
0058bf97  lea eax, [ebp - 0x2c] 
0058bf9a  push eax 
0058bf9b  push esi 
0058bf9c  call dword ptr [edx + 0x754] 
0058bfa2  cmp eax, ebx 
0058bfa4  jge 0x58bfb8 
0058bfa6  push 0x754 
0058bfab  push 0x40cc9c 
0058bfb0  push esi 
0058bfb1  push eax 
0058bfb2  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058bfb8  lea ecx, [ebp - 0x2c] 
0058bfbb  push ecx 
0058bfbc  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058bfc2  mov edx, dword ptr [edi] 
0058bfc4  push ebx 
0058bfc5  mov dword ptr [ebp - 0x44], eax 
0058bfc8  mov eax, 8 
0058bfcd  push 0x68030000 
0058bfd2  push edi 
0058bfd3  mov dword ptr [ebp - 0x4c], eax 
0058bfd6  mov dword ptr [ebp - 0x54], 0x410360 
0058bfdd  mov dword ptr [ebp - 0x5c], eax 
0058bfe0  call dword ptr [edx + 0x330] 
0058bfe6  mov esi, dword ptr [0x5ea358] 
0058bfec  push eax 
0058bfed  lea eax, [ebp - 0x18] 
0058bff0  push eax 
0058bff1  call esi 
0058bff3  push eax 
0058bff4  lea ecx, [ebp - 0x3c] 
0058bff7  push ecx 
0058bff8  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058bffe  add esp, 0x10 
0058c001  push eax 
0058c002  call dword ptr [0x5ea450] __vbaI2Var
0058c008  movsx edx, ax 
0058c00b  mov eax, dword ptr [0x5e0588] 
0058c010  cmp eax, ebx 
0058c012  mov dword ptr [ebp - 0x80], edx 
0058c015  mov edi, 4 
0058c01a  fild dword ptr [ebp - 0x80] 
0058c01d  fstp dword ptr [ebp - 0x64] 
0058c020  jne 0x58c037 
0058c022  push 0x5e0588 
0058c027  push 0x4090f8 
0058c02c  call dword ptr [0x5ea460] __vbaNew2
0058c032  mov eax, dword ptr [0x5e0588] 
0058c037  mov edx, dword ptr [ebp - 0x4c] 
0058c03a  sub esp, 0x10 
0058c03d  mov ecx, esp 
0058c03f  mov dword ptr [ecx], edx 
0058c041  mov edx, dword ptr [ebp - 0x48] 
0058c044  mov dword ptr [ecx + 4], edx 
0058c047  mov edx, dword ptr [ebp - 0x44] 
0058c04a  mov dword ptr [ecx + 8], edx 
0058c04d  mov edx, dword ptr [ebp - 0x40] 
0058c050  mov dword ptr [ecx + 0xc], edx 
0058c053  mov edx, dword ptr [ebp - 0x5c] 
0058c056  sub esp, 0x10 
0058c059  mov ecx, esp 
0058c05b  mov dword ptr [ecx], edx 
0058c05d  mov edx, dword ptr [ebp - 0x58] 
0058c060  mov dword ptr [ecx + 4], edx 
0058c063  mov edx, dword ptr [ebp - 0x54] 
0058c066  mov dword ptr [ecx + 8], edx 
0058c069  mov edx, dword ptr [ebp - 0x50] 
0058c06c  mov dword ptr [ecx + 0xc], edx 
0058c06f  mov edx, dword ptr [ebp - 0x68] 
0058c072  sub esp, 0x10 
0058c075  mov ecx, esp 
0058c077  mov dword ptr [ecx], edi 
0058c079  mov dword ptr [ecx + 4], edx 
0058c07c  mov edx, dword ptr [ebp - 0x64] 
0058c07f  mov dword ptr [ecx + 8], edx 
0058c082  mov edx, dword ptr [ebp - 0x60] 
0058c085  push 3 
0058c087  push 0x1f 
0058c089  mov dword ptr [ecx + 0xc], edx 
0058c08c  mov ecx, dword ptr [eax] 
0058c08e  push eax 
0058c08f  call dword ptr [ecx + 0x34c] 
0058c095  push eax 
0058c096  lea edx, [ebp - 0x1c] 
0058c099  push edx 
0058c09a  call esi 
0058c09c  push eax 
0058c09d  call dword ptr [0x5ea2e4] __vbaLateIdCall
0058c0a3  add esp, 0x3c 
0058c0a6  lea eax, [ebp - 0x1c] 
0058c0a9  push eax 
0058c0aa  lea ecx, [ebp - 0x18] 
0058c0ad  push ecx 
0058c0ae  push 2 
0058c0b0  call dword ptr [0x5ea300] __vbaFreeObjList
0058c0b6  add esp, 0xc 
0058c0b9  lea edx, [ebp - 0x4c] 
0058c0bc  push edx 
0058c0bd  lea eax, [ebp - 0x2c] 
0058c0c0  push eax 
0058c0c1  lea ecx, [ebp - 0x3c] 
0058c0c4  push ecx 
0058c0c5  push 3 
0058c0c7  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058c0cd  add esp, 0x10 
0058c0d0  mov dword ptr [ebp - 4], ebx 
0058c0d3  wait  
0058c0d4  push 0x58c107 
0058c0d9  jmp 0x58c106 
0058c0db  lea edx, [ebp - 0x1c] 
0058c0de  push edx 
0058c0df  lea eax, [ebp - 0x18] 
0058c0e2  push eax 
0058c0e3  push 2 
0058c0e5  call dword ptr [0x5ea300] __vbaFreeObjList
0058c0eb  add esp, 0xc 
0058c0ee  lea ecx, [ebp - 0x4c] 
0058c0f1  push ecx 
0058c0f2  lea edx, [ebp - 0x3c] 
0058c0f5  push edx 
0058c0f6  lea eax, [ebp - 0x2c] 
0058c0f9  push eax 
0058c0fa  push 3 
0058c0fc  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058c102  add esp, 0x10 
0058c105  ret  
0058c106  ret  
0058c107  mov eax, dword ptr [ebp + 8] 
0058c10a  mov ecx, dword ptr [eax] 
0058c10c  push eax 
0058c10d  call dword ptr [ecx + 8] 
0058c110  mov ecx, dword ptr [ebp - 0x14] 
0058c113  mov eax, dword ptr [ebp - 4] 
0058c116  pop edi 
0058c117  pop esi 
0058c118  mov dword ptr fs:[0], ecx 
0058c11f  pop ebx 
0058c120  mov esp, ebp 
0058c122  pop ebp 
0058c123  ret 4 
0058c126  nop  
0058c127  nop  
0058c128  nop  
0058c129  nop  
0058c12a  nop  
0058c12b  nop  
0058c12c  nop  
0058c12d  nop  
0058c12e  nop  
0058c12f  nop  
