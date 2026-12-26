005cae70  push ebp 
005cae71  mov ebp, esp 
005cae73  sub esp, 8 
005cae76  push 0x402376 
005cae7b  mov eax, dword ptr fs:[0] 
005cae81  push eax 
005cae82  mov dword ptr fs:[0], esp 
005cae89  sub esp, 0x3c 
005cae8c  mov eax, dword ptr [0x5e0024] 
005cae91  push ebx 
005cae92  push esi 
005cae93  push edi 
005cae94  xor esi, esi 
005cae96  mov dword ptr [ebp - 8], esp 
005cae99  lea edx, [ebp - 0x38] 
005cae9c  push edx 
005cae9d  mov dword ptr [ebp - 0x20], esi 
005caea0  mov dword ptr [ebp - 0x24], esi 
005caea3  mov dword ptr [ebp - 0x38], esi 
005caea6  mov ecx, dword ptr [eax] 
005caea8  push eax 
005caea9  mov dword ptr [ebp - 4], 0x4020d8 
005caeb0  mov dword ptr [ebp - 0x34], esi 
005caeb3  call dword ptr [ecx + 0x24] 
005caeb6  cmp eax, esi 
005caeb8  jge 0x5caed3 
005caeba  mov ecx, dword ptr [0x5e0024] 
005caec0  mov edi, dword ptr [0x5ea324] 
005caec6  push 0x24 
005caec8  push 0x411c68 
005caecd  push ecx 
005caece  push eax 
005caecf  call edi 
005caed1  jmp 0x5caed9 
005caed3  mov edi, dword ptr [0x5ea324] 
005caed9  or eax, 0xffffffff 
005caedc  cmp word ptr [ebp - 0x38], ax 
005caee0  jne 0x5cb194 
005caee6  mov word ptr [0x5e0072], ax 
005caeec  cmp dword ptr [0x5e136c], esi 
005caef2  jne 0x5caf08 
005caef4  mov ebx, dword ptr [0x5ea460] 
005caefa  push 0x5e136c 
005caeff  push 0x40c8e8 
005caf04  call ebx 
005caf06  jmp 0x5caf0e 
005caf08  mov ebx, dword ptr [0x5ea460] 
005caf0e  mov esi, dword ptr [0x5e136c] 
005caf14  mov edx, dword ptr [esi] 
005caf16  lea eax, [ebp - 0x24] 
005caf19  push eax 
005caf1a  push esi 
005caf1b  call dword ptr [edx + 0x18] 
005caf1e  test eax, eax 
005caf20  jge 0x5caf2d 
005caf22  push 0x18 
005caf24  push 0x40c8d8 
005caf29  push esi 
005caf2a  push eax 
005caf2b  call edi 
005caf2d  mov eax, dword ptr [ebp - 0x24] 
005caf30  mov ecx, dword ptr [eax] 
005caf32  push 0 
005caf34  push eax 
005caf35  mov esi, eax 
005caf37  call dword ptr [ecx + 0x7c] 
005caf3a  test eax, eax 
005caf3c  jge 0x5caf49 
005caf3e  push 0x7c 
005caf40  push 0x40d900 
005caf45  push esi 
005caf46  push eax 
005caf47  call edi 
005caf49  lea ecx, [ebp - 0x24] 
005caf4c  call dword ptr [0x5ea514] __vbaFreeObj
005caf52  push 0x411c68 
005caf57  push 0 
005caf59  call dword ptr [0x5ea4ec] __vbaCastObj
005caf5f  push eax 
005caf60  push 0x5e0024 
005caf65  call dword ptr [0x5ea358] __vbaObjSet
005caf6b  mov eax, dword ptr [0x5e0600] 
005caf70  test eax, eax 
005caf72  jne 0x5caf80 
005caf74  push 0x5e0600 
005caf79  push 0x40a204 
005caf7e  call ebx 
005caf80  mov esi, dword ptr [0x5e0600] 
005caf86  mov edx, dword ptr [esi] 
005caf88  push -1 
005caf8a  push esi 
005caf8b  call dword ptr [edx + 0x1bc] 
005caf91  test eax, eax 
005caf93  jge 0x5cafa3 
005caf95  push 0x1bc 
005caf9a  push 0x40dafc 
005caf9f  push esi 
005cafa0  push eax 
005cafa1  call edi 
005cafa3  mov eax, dword ptr [0x5e05d8] 
005cafa8  test eax, eax 
005cafaa  jne 0x5cafb8 
005cafac  push 0x5e05d8 
005cafb1  push 0x403f60 
005cafb6  call ebx 
005cafb8  mov esi, dword ptr [0x5e05d8] 
005cafbe  mov eax, dword ptr [esi] 
005cafc0  push -1 
005cafc2  push esi 
005cafc3  call dword ptr [eax + 0x1bc] 
005cafc9  test eax, eax 
005cafcb  jge 0x5cafdb 
005cafcd  push 0x1bc 
005cafd2  push 0x40d840 
005cafd7  push esi 
005cafd8  push eax 
005cafd9  call edi 
005cafdb  mov eax, dword ptr [0x5e05b0] 
005cafe0  test eax, eax 
005cafe2  jne 0x5caff0 
005cafe4  push 0x5e05b0 
005cafe9  push 0x40802c 
005cafee  call ebx 
005caff0  mov esi, dword ptr [0x5e05b0] 
005caff6  mov ecx, dword ptr [esi] 
005caff8  push -1 
005caffa  push esi 
005caffb  call dword ptr [ecx + 0x1bc] 
005cb001  test eax, eax 
005cb003  jge 0x5cb013 
005cb005  push 0x1bc 
005cb00a  push 0x40d1d0 
005cb00f  push esi 
005cb010  push eax 
005cb011  call edi 
005cb013  mov eax, dword ptr [0x5e05b0] 
005cb018  test eax, eax 
005cb01a  jne 0x5cb028 
005cb01c  push 0x5e05b0 
005cb021  push 0x40802c 
005cb026  call ebx 
005cb028  mov esi, dword ptr [0x5e05b0] 
005cb02e  mov edx, dword ptr [esi] 
005cb030  push -1 
005cb032  push esi 
005cb033  call dword ptr [edx + 0x94] 
005cb039  test eax, eax 
005cb03b  jge 0x5cb04b 
005cb03d  push 0x94 
005cb042  push 0x40d1d0 
005cb047  push esi 
005cb048  push eax 
005cb049  call edi 
005cb04b  mov eax, dword ptr [0x5e0588] 
005cb050  test eax, eax 
005cb052  jne 0x5cb060 
005cb054  push 0x5e0588 
005cb059  push 0x4090f8 
005cb05e  call ebx 
005cb060  mov esi, dword ptr [0x5e0588] 
005cb066  mov eax, dword ptr [esi] 
005cb068  push -1 
005cb06a  push esi 
005cb06b  call dword ptr [eax + 0x1bc] 
005cb071  test eax, eax 
005cb073  jge 0x5cb083 
005cb075  push 0x1bc 
005cb07a  push 0x40cc6c 
005cb07f  push esi 
005cb080  push eax 
005cb081  call edi 
005cb083  mov eax, dword ptr [0x5e0588] 
005cb088  test eax, eax 
005cb08a  jne 0x5cb098 
005cb08c  push 0x5e0588 
005cb091  push 0x4090f8 
005cb096  call ebx 
005cb098  mov esi, dword ptr [0x5e0588] 
005cb09e  mov ecx, dword ptr [esi] 
005cb0a0  push -1 
005cb0a2  push esi 
005cb0a3  call dword ptr [ecx + 0x94] 
005cb0a9  test eax, eax 
005cb0ab  jge 0x5cb0bb 
005cb0ad  push 0x94 
005cb0b2  push 0x40cc6c 
005cb0b7  push esi 
005cb0b8  push eax 
005cb0b9  call edi 
005cb0bb  mov eax, dword ptr [0x5e05d8] 
005cb0c0  test eax, eax 
005cb0c2  jne 0x5cb0d5 
005cb0c4  push 0x5e05d8 
005cb0c9  push 0x403f60 
005cb0ce  call ebx 
005cb0d0  mov eax, dword ptr [0x5e05d8] 
005cb0d5  mov edx, dword ptr [eax] 
005cb0d7  push eax 
005cb0d8  call dword ptr [edx + 0x300] 
005cb0de  push eax 
005cb0df  lea eax, [ebp - 0x24] 
005cb0e2  push eax 
005cb0e3  call dword ptr [0x5ea358] __vbaObjSet
005cb0e9  mov esi, eax 
005cb0eb  mov ecx, dword ptr [esi] 
005cb0ed  push -1 
005cb0ef  push esi 
005cb0f0  call dword ptr [ecx + 0x5c] 
005cb0f3  test eax, eax 
005cb0f5  jge 0x5cb102 
005cb0f7  push 0x5c 
005cb0f9  push 0x40e0fc 
005cb0fe  push esi 
005cb0ff  push eax 
005cb100  call edi 
005cb102  lea ecx, [ebp - 0x24] 
005cb105  call dword ptr [0x5ea514] __vbaFreeObj
005cb10b  mov eax, dword ptr [0x5e05d8] 
005cb110  test eax, eax 
005cb112  jne 0x5cb125 
005cb114  push 0x5e05d8 
005cb119  push 0x403f60 
005cb11e  call ebx 
005cb120  mov eax, dword ptr [0x5e05d8] 
005cb125  mov edx, dword ptr [eax] 
005cb127  push eax 
005cb128  call dword ptr [edx + 0x304] 
005cb12e  push eax 
005cb12f  lea eax, [ebp - 0x24] 
005cb132  push eax 
005cb133  call dword ptr [0x5ea358] __vbaObjSet
005cb139  mov esi, eax 
005cb13b  mov ecx, dword ptr [esi] 
005cb13d  push -1 
005cb13f  push esi 
005cb140  call dword ptr [ecx + 0x94] 
005cb146  test eax, eax 
005cb148  jge 0x5cb158 
005cb14a  push 0x94 
005cb14f  push 0x40d8e0 
005cb154  push esi 
005cb155  push eax 
005cb156  call edi 
005cb158  lea ecx, [ebp - 0x24] 
005cb15b  call dword ptr [0x5ea514] __vbaFreeObj
005cb161  sub esp, 0x10 
005cb164  mov edx, esp 
005cb166  mov ecx, 0xb 
005cb16b  mov dword ptr [edx], ecx 
005cb16d  mov ecx, dword ptr [ebp - 0x30] 
005cb170  mov dword ptr [edx + 4], ecx 
005cb173  xor eax, eax 
005cb175  mov dword ptr [edx + 8], eax 
005cb178  mov eax, dword ptr [ebp - 0x28] 
005cb17b  push 0x411fc4 
005cb180  lea ecx, [ebp - 0x20] 
005cb183  push ecx 
005cb184  mov dword ptr [edx + 0xc], eax 
005cb187  call dword ptr [0x5ea3c4] __vbaObjVar
005cb18d  push eax 
005cb18e  call dword ptr [0x5ea334] __vbaLateMemSt
005cb194  push 0x5cb1af 
005cb199  jmp 0x5cb1a5 
005cb19b  lea ecx, [ebp - 0x24] 
005cb19e  call dword ptr [0x5ea514] __vbaFreeObj
005cb1a4  ret  
005cb1a5  lea ecx, [ebp - 0x20] 
005cb1a8  jmp dword ptr [0x5ea2d8] __vbaFreeVar
005cb1ae  ret  
005cb1af  mov ecx, dword ptr [ebp - 0x10] 
005cb1b2  pop edi 
005cb1b3  pop esi 
005cb1b4  xor eax, eax 
005cb1b6  mov dword ptr fs:[0], ecx 
005cb1bd  pop ebx 
005cb1be  mov esp, ebp 
005cb1c0  pop ebp 
005cb1c1  ret 4 
005cb1c4  nop  
005cb1c5  nop  
005cb1c6  nop  
005cb1c7  nop  
005cb1c8  nop  
005cb1c9  nop  
005cb1ca  nop  
005cb1cb  nop  
005cb1cc  nop  
005cb1cd  nop  
005cb1ce  nop  
005cb1cf  nop  
