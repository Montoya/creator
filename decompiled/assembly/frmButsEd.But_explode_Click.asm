0056e990  push ebp 
0056e991  mov ebp, esp 
0056e993  sub esp, 0xc 
0056e996  push 0x402376 
0056e99b  mov eax, dword ptr fs:[0] 
0056e9a1  push eax 
0056e9a2  mov dword ptr fs:[0], esp 
0056e9a9  sub esp, 0x3c 
0056e9ac  push ebx 
0056e9ad  push esi 
0056e9ae  push edi 
0056e9af  mov edi, dword ptr [ebp + 8] 
0056e9b2  mov eax, edi 
0056e9b4  and edi, 0xfffffffe 
0056e9b7  mov ecx, dword ptr [edi] 
0056e9b9  mov dword ptr [ebp - 0xc], esp 
0056e9bc  and eax, 1 
0056e9bf  mov dword ptr [ebp - 8], 0x401428 
0056e9c6  push edi 
0056e9c7  mov dword ptr [ebp - 4], eax 
0056e9ca  mov dword ptr [ebp + 8], edi 
0056e9cd  call dword ptr [ecx + 4] 
0056e9d0  xor ebx, ebx 
0056e9d2  push 0x5e017c 
0056e9d7  lea edx, [ebp - 0x3c] 
0056e9da  mov dword ptr [ebp - 0x3c], ebx 
0056e9dd  push edx 
0056e9de  mov dword ptr [ebp - 0x18], ebx 
0056e9e1  mov dword ptr [ebp - 0x1c], ebx 
0056e9e4  mov dword ptr [ebp - 0x2c], ebx 
0056e9e7  mov dword ptr [ebp - 0x40], ebx 
0056e9ea  mov dword ptr [ebp - 0x34], 1 
0056e9f1  mov dword ptr [ebp - 0x3c], 0x8002 
0056e9f8  call dword ptr [0x5ea3c0] __vbaVarTstEq
0056e9fe  test ax, ax 
0056ea01  je 0x56ea28 
0056ea03  mov edx, 0x40eca8 
0056ea08  lea ecx, [ebp - 0x18] 
0056ea0b  call dword ptr [0x5ea474] __vbaStrCopy
0056ea11  lea eax, [ebp - 0x18] 
0056ea14  push eax 
0056ea15  call 0x5b0550 
0056ea1a  lea ecx, [ebp - 0x18] 
0056ea1d  call dword ptr [0x5ea510] __vbaFreeStr
0056ea23  jmp 0x56eba3 
0056ea28  lea ecx, [ebp - 0x40] 
0056ea2b  push ecx 
0056ea2c  mov dword ptr [ebp - 0x40], 0xffffffff 
0056ea33  call 0x5b20f0 
0056ea38  cmp dword ptr [0x5e07d4], ebx 
0056ea3e  jne 0x56ea50 
0056ea40  push 0x5e07d4 
0056ea45  push 0x4053c8 
0056ea4a  call dword ptr [0x5ea460] __vbaNew2
0056ea50  mov esi, dword ptr [0x5e07d4] 
0056ea56  mov edx, dword ptr [esi] 
0056ea58  push esi 
0056ea59  call dword ptr [edx + 0x6f8] 
0056ea5f  cmp eax, ebx 
0056ea61  jge 0x56ea75 
0056ea63  push 0x6f8 
0056ea68  push 0x40ece4 
0056ea6d  push esi 
0056ea6e  push eax 
0056ea6f  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056ea75  mov eax, dword ptr [0x5e0574] 
0056ea7a  cmp eax, ebx 
0056ea7c  jne 0x56ea93 
0056ea7e  push 0x5e0574 
0056ea83  push 0x402f1c 
0056ea88  call dword ptr [0x5ea460] __vbaNew2
0056ea8e  mov eax, dword ptr [0x5e0574] 
0056ea93  mov ecx, dword ptr [eax] 
0056ea95  push ebx 
0056ea96  push 8 
0056ea98  push eax 
0056ea99  call dword ptr [ecx + 0x2fc] 
0056ea9f  mov ebx, dword ptr [0x5ea358] 
0056eaa5  push eax 
0056eaa6  lea edx, [ebp - 0x1c] 
0056eaa9  push edx 
0056eaaa  call ebx 
0056eaac  push eax 
0056eaad  call dword ptr [0x5ea2e4] __vbaLateIdCall
0056eab3  add esp, 0xc 
0056eab6  lea ecx, [ebp - 0x1c] 
0056eab9  call dword ptr [0x5ea514] __vbaFreeObj
0056eabf  mov eax, dword ptr [0x5e0574] 
0056eac4  test eax, eax 
0056eac6  jne 0x56ead8 
0056eac8  push 0x5e0574 
0056eacd  push 0x402f1c 
0056ead2  call dword ptr [0x5ea460] __vbaNew2
0056ead8  mov esi, dword ptr [0x5e0574] 
0056eade  mov edx, 0x5e0528 
0056eae3  lea ecx, [ebp - 0x2c] 
0056eae6  call dword ptr [0x5ea4d0] __vbaVarCopy
0056eaec  mov eax, dword ptr [esi] 
0056eaee  lea ecx, [ebp - 0x2c] 
0056eaf1  push ecx 
0056eaf2  push esi 
0056eaf3  call dword ptr [eax + 0x6fc] 
0056eaf9  test eax, eax 
0056eafb  jge 0x56eb0f 
0056eafd  push 0x6fc 
0056eb02  push 0x40cbb8 
0056eb07  push esi 
0056eb08  push eax 
0056eb09  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056eb0f  lea ecx, [ebp - 0x2c] 
0056eb12  call dword ptr [0x5ea2d8] __vbaFreeVar
0056eb18  mov edx, dword ptr [edi] 
0056eb1a  push edi 
0056eb1b  call dword ptr [edx + 0x378] 
0056eb21  push eax 
0056eb22  lea eax, [ebp - 0x1c] 
0056eb25  push eax 
0056eb26  call ebx 
0056eb28  mov esi, eax 
0056eb2a  mov ebx, dword ptr [esi] 
0056eb2c  push 0 
0056eb2e  call dword ptr [0x5ea2b8] __vbaStrI2
0056eb34  mov edx, eax 
0056eb36  lea ecx, [ebp - 0x18] 
0056eb39  call dword ptr [0x5ea4e8] __vbaStrMove
0056eb3f  push eax 
0056eb40  push esi 
0056eb41  call dword ptr [ebx + 0x74] 
0056eb44  test eax, eax 
0056eb46  jge 0x56eb57 
0056eb48  push 0x74 
0056eb4a  push 0x40e0fc 
0056eb4f  push esi 
0056eb50  push eax 
0056eb51  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056eb57  lea ecx, [ebp - 0x18] 
0056eb5a  call dword ptr [0x5ea510] __vbaFreeStr
0056eb60  mov ebx, dword ptr [0x5ea514] 
0056eb66  lea ecx, [ebp - 0x1c] 
0056eb69  call ebx 
0056eb6b  mov ecx, dword ptr [edi] 
0056eb6d  push edi 
0056eb6e  call dword ptr [ecx + 0x378] 
0056eb74  push eax 
0056eb75  lea edx, [ebp - 0x1c] 
0056eb78  push edx 
0056eb79  call dword ptr [0x5ea358] __vbaObjSet
0056eb7f  mov esi, eax 
0056eb81  mov eax, dword ptr [esi] 
0056eb83  push -1 
0056eb85  push esi 
0056eb86  call dword ptr [eax + 0x5c] 
0056eb89  test eax, eax 
0056eb8b  jge 0x56eb9c 
0056eb8d  push 0x5c 
0056eb8f  push 0x40e0fc 
0056eb94  push esi 
0056eb95  push eax 
0056eb96  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056eb9c  lea ecx, [ebp - 0x1c] 
0056eb9f  call ebx 
0056eba1  xor ebx, ebx 
0056eba3  mov dword ptr [ebp - 4], ebx 
0056eba6  push 0x56ebca 
0056ebab  jmp 0x56ebc9 
0056ebad  lea ecx, [ebp - 0x18] 
0056ebb0  call dword ptr [0x5ea510] __vbaFreeStr
0056ebb6  lea ecx, [ebp - 0x1c] 
0056ebb9  call dword ptr [0x5ea514] __vbaFreeObj
0056ebbf  lea ecx, [ebp - 0x2c] 
0056ebc2  call dword ptr [0x5ea2d8] __vbaFreeVar
0056ebc8  ret  
0056ebc9  ret  
0056ebca  mov eax, dword ptr [ebp + 8] 
0056ebcd  mov ecx, dword ptr [eax] 
0056ebcf  push eax 
0056ebd0  call dword ptr [ecx + 8] 
0056ebd3  mov ecx, dword ptr [ebp - 0x14] 
0056ebd6  mov eax, dword ptr [ebp - 4] 
0056ebd9  pop edi 
0056ebda  pop esi 
0056ebdb  mov dword ptr fs:[0], ecx 
0056ebe2  pop ebx 
0056ebe3  mov esp, ebp 
0056ebe5  pop ebp 
0056ebe6  ret 4 
0056ebe9  nop  
0056ebea  nop  
0056ebeb  nop  
0056ebec  nop  
0056ebed  nop  
0056ebee  nop  
0056ebef  nop  
