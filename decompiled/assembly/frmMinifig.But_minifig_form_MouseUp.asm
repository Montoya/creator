00583510  push ebp 
00583511  mov ebp, esp 
00583513  sub esp, 0xc 
00583516  push 0x402376 
0058351b  mov eax, dword ptr fs:[0] 
00583521  push eax 
00583522  mov dword ptr fs:[0], esp 
00583529  sub esp, 0x88 
0058352f  push ebx 
00583530  push esi 
00583531  mov esi, dword ptr [ebp + 8] 
00583534  push edi 
00583535  mov eax, esi 
00583537  and esi, 0xfffffffe 
0058353a  mov ecx, dword ptr [esi] 
0058353c  mov dword ptr [ebp - 0xc], esp 
0058353f  and eax, 1 
00583542  mov dword ptr [ebp - 8], 0x401758 
00583549  push esi 
0058354a  mov dword ptr [ebp - 4], eax 
0058354d  mov dword ptr [ebp + 8], esi 
00583550  call dword ptr [ecx + 4] 
00583553  xor edi, edi 
00583555  push 0x40ff1c 
0058355a  lea edx, [ebp - 0x2c] 
0058355d  push edx 
0058355e  mov dword ptr [ebp - 0x30], edi 
00583561  mov dword ptr [ebp - 0x34], edi 
00583564  mov dword ptr [ebp - 0x38], edi 
00583567  mov dword ptr [ebp - 0x3c], edi 
0058356a  mov dword ptr [ebp - 0x40], edi 
0058356d  mov dword ptr [ebp - 0x44], edi 
00583570  mov dword ptr [ebp - 0x48], edi 
00583573  mov dword ptr [ebp - 0x58], edi 
00583576  mov dword ptr [ebp - 0x68], edi 
00583579  mov dword ptr [ebp - 0x6c], edi 
0058357c  call dword ptr [0x5ea3d8] __vbaAryConstruct
00583582  mov eax, dword ptr [ebp - 0x20] 
00583585  mov word ptr [eax], 3 
0058358a  mov ecx, dword ptr [ebp - 0x20] 
0058358d  mov word ptr [ecx + 2], 4 
00583593  mov edx, dword ptr [ebp - 0x20] 
00583596  mov word ptr [edx + 4], 5 
0058359c  mov eax, dword ptr [ebp - 0x20] 
0058359f  mov word ptr [eax + 6], 6 
005835a5  mov ecx, dword ptr [ebp - 0x20] 
005835a8  mov word ptr [ecx + 8], 7 
005835ae  mov edx, dword ptr [ebp - 0x20] 
005835b1  mov word ptr [edx + 0xa], 8 
005835b7  mov eax, dword ptr [ebp - 0x20] 
005835ba  mov word ptr [eax + 0xc], 9 
005835c0  mov ecx, dword ptr [esi] 
005835c2  push esi 
005835c3  call dword ptr [ecx + 0x328] 
005835c9  push eax 
005835ca  lea edx, [ebp - 0x40] 
005835cd  push edx 
005835ce  call dword ptr [0x5ea358] __vbaObjSet
005835d4  mov edx, dword ptr [ebp + 0xc] 
005835d7  lea ecx, [ebp - 0x44] 
005835da  push ecx 
005835db  xor ecx, ecx 
005835dd  mov cx, word ptr [edx] 
005835e0  mov ebx, eax 
005835e2  mov eax, dword ptr [ebx] 
005835e4  push ecx 
005835e5  push ebx 
005835e6  call dword ptr [eax + 0x40] 
005835e9  cmp eax, edi 
005835eb  jge 0x5835fc 
005835ed  push 0x40 
005835ef  push 0x40dadc 
005835f4  push ebx 
005835f5  push eax 
005835f6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005835fc  mov edx, dword ptr [ebp - 0x44] 
005835ff  mov eax, dword ptr [esi] 
00583601  push 0x40c928 
00583606  push edi 
00583607  push 4 
00583609  push esi 
0058360a  mov dword ptr [ebp - 0x8c], edx 
00583610  call dword ptr [eax + 0x344] 
00583616  mov esi, dword ptr [0x5ea358] 
0058361c  push eax 
0058361d  lea ecx, [ebp - 0x30] 
00583620  push ecx 
00583621  call esi 
00583623  push eax 
00583624  lea edx, [ebp - 0x58] 
00583627  push edx 
00583628  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058362e  add esp, 0x10 
00583631  push eax 
00583632  call dword ptr [0x5ea3d4] __vbaCastObjVar
00583638  push eax 
00583639  lea eax, [ebp - 0x34] 
0058363c  push eax 
0058363d  call esi 
0058363f  mov ecx, dword ptr [ebp + 0xc] 
00583642  movsx esi, word ptr [ecx] 
00583645  cmp esi, 8 
00583648  mov ebx, eax 
0058364a  jb 0x583652 
0058364c  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
00583652  mov edx, dword ptr [ebp - 0x20] 
00583655  lea eax, [edx + esi*2] 
00583658  mov dword ptr [ebp - 0x60], eax 
0058365b  lea edx, [ebp - 0x38] 
0058365e  push edx 
0058365f  lea eax, [ebp - 0x68] 
00583662  push eax 
00583663  mov dword ptr [ebp - 0x68], 0x4002 
0058366a  mov ecx, dword ptr [ebx] 
0058366c  push ebx 
0058366d  call dword ptr [ecx + 0x24] 
00583670  cmp eax, edi 
00583672  jge 0x583683 
00583674  push 0x24 
00583676  push 0x40c928 
0058367b  push ebx 
0058367c  push eax 
0058367d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583683  mov eax, dword ptr [ebp - 0x38] 
00583686  mov ecx, dword ptr [eax] 
00583688  lea edx, [ebp - 0x3c] 
0058368b  push edx 
0058368c  push eax 
0058368d  mov esi, eax 
0058368f  call dword ptr [ecx + 0x34] 
00583692  cmp eax, edi 
00583694  jge 0x5836a5 
00583696  push 0x34 
00583698  push 0x40c970 
0058369d  push esi 
0058369e  push eax 
0058369f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005836a5  mov eax, dword ptr [ebp - 0x3c] 
005836a8  mov esi, dword ptr [ebp - 0x8c] 
005836ae  push eax 
005836af  lea eax, [ebp - 0x48] 
005836b2  mov dword ptr [ebp - 0x3c], edi 
005836b5  mov ebx, dword ptr [esi] 
005836b7  push eax 
005836b8  call dword ptr [0x5ea358] __vbaObjSet
005836be  push eax 
005836bf  push esi 
005836c0  call dword ptr [ebx + 0x5c] 
005836c3  cmp eax, edi 
005836c5  jge 0x5836d6 
005836c7  push 0x5c 
005836c9  push 0x40c980 
005836ce  push esi 
005836cf  push eax 
005836d0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005836d6  lea ecx, [ebp - 0x44] 
005836d9  push ecx 
005836da  lea edx, [ebp - 0x48] 
005836dd  push edx 
005836de  lea eax, [ebp - 0x40] 
005836e1  push eax 
005836e2  lea ecx, [ebp - 0x38] 
005836e5  push ecx 
005836e6  lea edx, [ebp - 0x34] 
005836e9  push edx 
005836ea  lea eax, [ebp - 0x30] 
005836ed  push eax 
005836ee  push 6 
005836f0  call dword ptr [0x5ea300] __vbaFreeObjList
005836f6  add esp, 0x1c 
005836f9  lea ecx, [ebp - 0x58] 
005836fc  call dword ptr [0x5ea2d8] __vbaFreeVar
00583702  mov dword ptr [ebp - 4], edi 
00583705  push 0x583750 
0058370a  jmp 0x58373d 
0058370c  lea ecx, [ebp - 0x48] 
0058370f  push ecx 
00583710  lea edx, [ebp - 0x44] 
00583713  push edx 
00583714  lea eax, [ebp - 0x40] 
00583717  push eax 
00583718  lea ecx, [ebp - 0x3c] 
0058371b  push ecx 
0058371c  lea edx, [ebp - 0x38] 
0058371f  push edx 
00583720  lea eax, [ebp - 0x34] 
00583723  push eax 
00583724  lea ecx, [ebp - 0x30] 
00583727  push ecx 
00583728  push 7 
0058372a  call dword ptr [0x5ea300] __vbaFreeObjList
00583730  add esp, 0x20 
00583733  lea ecx, [ebp - 0x58] 
00583736  call dword ptr [0x5ea2d8] __vbaFreeVar
0058373c  ret  
0058373d  lea eax, [ebp - 0x6c] 
00583740  push eax 
00583741  lea edx, [ebp - 0x2c] 
00583744  push 0 
00583746  mov dword ptr [ebp - 0x6c], edx 
00583749  call dword ptr [0x5ea330] __vbaAryDestruct
0058374f  ret  
00583750  mov eax, dword ptr [ebp + 8] 
00583753  mov ecx, dword ptr [eax] 
00583755  push eax 
00583756  call dword ptr [ecx + 8] 
00583759  mov ecx, dword ptr [ebp - 0x14] 
0058375c  mov eax, dword ptr [ebp - 4] 
0058375f  pop edi 
00583760  pop esi 
00583761  mov dword ptr fs:[0], ecx 
00583768  pop ebx 
00583769  mov esp, ebp 
0058376b  pop ebp 
0058376c  ret 0x18 
0058376f  nop  
