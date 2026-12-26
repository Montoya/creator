00565590  push ebp 
00565591  mov ebp, esp 
00565593  sub esp, 0xc 
00565596  push 0x402376 
0056559b  mov eax, dword ptr fs:[0] 
005655a1  push eax 
005655a2  mov dword ptr fs:[0], esp 
005655a9  sub esp, 0x18 
005655ac  push ebx 
005655ad  push esi 
005655ae  mov esi, dword ptr [ebp + 8] 
005655b1  push edi 
005655b2  mov eax, esi 
005655b4  and esi, 0xfffffffe 
005655b7  mov ecx, dword ptr [esi] 
005655b9  mov dword ptr [ebp - 0xc], esp 
005655bc  and eax, 1 
005655bf  mov dword ptr [ebp - 8], 0x401228 
005655c6  push esi 
005655c7  mov dword ptr [ebp - 4], eax 
005655ca  mov dword ptr [ebp + 8], esi 
005655cd  call dword ptr [ecx + 4] 
005655d0  mov edx, dword ptr [0x5e0284] 
005655d6  push edx 
005655d7  xor ebx, ebx 
005655d9  push 0x40ea08 
005655de  mov dword ptr [ebp - 0x18], ebx 
005655e1  mov dword ptr [ebp - 0x1c], ebx 
005655e4  call dword ptr [0x5ea3bc] __vbaStrCmp
005655ea  test eax, eax 
005655ec  je 0x565691 
005655f2  mov eax, dword ptr [esi] 
005655f4  push esi 
005655f5  call dword ptr [eax + 0x328] 
005655fb  push eax 
005655fc  lea ecx, [ebp - 0x1c] 
005655ff  push ecx 
00565600  call dword ptr [0x5ea358] __vbaObjSet
00565606  mov edi, eax 
00565608  mov ebx, dword ptr [edi] 
0056560a  push 1 
0056560c  call dword ptr [0x5ea2b8] __vbaStrI2
00565612  mov edx, eax 
00565614  lea ecx, [ebp - 0x18] 
00565617  call dword ptr [0x5ea4e8] __vbaStrMove
0056561d  push eax 
0056561e  push edi 
0056561f  call dword ptr [ebx + 0x74] 
00565622  xor ebx, ebx 
00565624  cmp eax, ebx 
00565626  jge 0x565637 
00565628  push 0x74 
0056562a  push 0x40e0fc 
0056562f  push edi 
00565630  push eax 
00565631  call dword ptr [0x5ea324] __vbaHresultCheckObj
00565637  lea ecx, [ebp - 0x18] 
0056563a  call dword ptr [0x5ea510] __vbaFreeStr
00565640  mov edi, dword ptr [0x5ea514] 
00565646  lea ecx, [ebp - 0x1c] 
00565649  call edi 
0056564b  mov edx, dword ptr [esi] 
0056564d  push esi 
0056564e  call dword ptr [edx + 0x328] 
00565654  push eax 
00565655  lea eax, [ebp - 0x1c] 
00565658  push eax 
00565659  call dword ptr [0x5ea358] __vbaObjSet
0056565f  mov esi, eax 
00565661  mov ecx, dword ptr [esi] 
00565663  push -1 
00565665  push esi 
00565666  call dword ptr [ecx + 0x5c] 
00565669  cmp eax, ebx 
0056566b  jge 0x56567c 
0056566d  push 0x5c 
0056566f  push 0x40e0fc 
00565674  push esi 
00565675  push eax 
00565676  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056567c  lea ecx, [ebp - 0x1c] 
0056567f  call edi 
00565681  mov edx, 0x40ea08 
00565686  mov ecx, 0x5e0284 
0056568b  call dword ptr [0x5ea474] __vbaStrCopy
00565691  mov dword ptr [ebp - 4], ebx 
00565694  push 0x5656af 
00565699  jmp 0x5656ae 
0056569b  lea ecx, [ebp - 0x18] 
0056569e  call dword ptr [0x5ea510] __vbaFreeStr
005656a4  lea ecx, [ebp - 0x1c] 
005656a7  call dword ptr [0x5ea514] __vbaFreeObj
005656ad  ret  
005656ae  ret  
005656af  mov eax, dword ptr [ebp + 8] 
005656b2  mov edx, dword ptr [eax] 
005656b4  push eax 
005656b5  call dword ptr [edx + 8] 
005656b8  mov ecx, dword ptr [ebp - 0x14] 
005656bb  mov eax, dword ptr [ebp - 4] 
005656be  pop edi 
005656bf  pop esi 
005656c0  mov dword ptr fs:[0], ecx 
005656c7  pop ebx 
005656c8  mov esp, ebp 
005656ca  pop ebp 
005656cb  ret 0x14 
005656ce  nop  
005656cf  nop  
