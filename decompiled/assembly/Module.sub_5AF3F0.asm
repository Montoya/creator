005af3f0  push ebp 
005af3f1  mov ebp, esp 
005af3f3  sub esp, 0xc 
005af3f6  push 0x402376 
005af3fb  mov eax, dword ptr fs:[0] 
005af401  push eax 
005af402  mov dword ptr fs:[0], esp 
005af409  sub esp, 0x78 
005af40c  mov eax, dword ptr [ebp + 0xc] 
005af40f  mov edx, dword ptr [eax] 
005af411  push ebx 
005af412  xor ebx, ebx 
005af414  push esi 
005af415  push edi 
005af416  lea ecx, [ebp - 0x78] 
005af419  mov dword ptr [ebp - 0xc], esp 
005af41c  mov dword ptr [ebp - 8], 0x401e20 
005af423  mov dword ptr [ebp - 0x24], ebx 
005af426  mov dword ptr [ebp - 0x34], ebx 
005af429  mov dword ptr [ebp - 0x38], ebx 
005af42c  mov dword ptr [ebp - 0x3c], ebx 
005af42f  mov dword ptr [ebp - 0x4c], ebx 
005af432  mov dword ptr [ebp - 0x5c], ebx 
005af435  mov dword ptr [ebp - 0x6c], ebx 
005af438  mov dword ptr [ebp - 0x78], ebx 
005af43b  call dword ptr [0x5ea474] __vbaStrCopy
005af441  mov ecx, dword ptr [ebp - 0x78] 
005af444  mov esi, dword ptr [0x5ea3bc] 
005af44a  push ecx 
005af44b  push 0x410d90 
005af450  call esi 
005af452  test eax, eax 
005af454  jne 0x5af48c 
005af456  cmp dword ptr [0x5e136c], ebx 
005af45c  jne 0x5af472 
005af45e  mov edi, dword ptr [0x5ea460] 
005af464  push 0x5e136c 
005af469  push 0x40c8e8 
005af46e  call edi 
005af470  jmp 0x5af478 
005af472  mov edi, dword ptr [0x5ea460] 
005af478  mov esi, dword ptr [0x5e136c] 
005af47e  mov edx, dword ptr [esi] 
005af480  lea eax, [ebp - 0x38] 
005af483  push eax 
005af484  push 0x6a 
005af486  push esi 
005af487  call dword ptr [edx + 0x30] 
005af48a  jmp 0x5af4d3 
005af48c  mov eax, dword ptr [ebp - 0x78] 
005af48f  push eax 
005af490  push 0x411cf4 
005af495  call esi 
005af497  test eax, eax 
005af499  jne 0x5af5dd 
005af49f  cmp dword ptr [0x5e136c], ebx 
005af4a5  jne 0x5af4bb 
005af4a7  mov edi, dword ptr [0x5ea460] 
005af4ad  push 0x5e136c 
005af4b2  push 0x40c8e8 
005af4b7  call edi 
005af4b9  jmp 0x5af4c1 
005af4bb  mov edi, dword ptr [0x5ea460] 
005af4c1  mov esi, dword ptr [0x5e136c] 
005af4c7  mov ecx, dword ptr [esi] 
005af4c9  lea edx, [ebp - 0x38] 
005af4cc  push edx 
005af4cd  push 0x6a 
005af4cf  push esi 
005af4d0  call dword ptr [ecx + 0x30] 
005af4d3  cmp eax, ebx 
005af4d5  jge 0x5af4e6 
005af4d7  push 0x30 
005af4d9  push 0x40c8d8 
005af4de  push esi 
005af4df  push eax 
005af4e0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005af4e6  mov eax, dword ptr [ebp - 0x38] 
005af4e9  lea edx, [ebp - 0x4c] 
005af4ec  lea ecx, [ebp - 0x34] 
005af4ef  mov dword ptr [ebp - 0x38], ebx 
005af4f2  mov dword ptr [ebp - 0x44], eax 
005af4f5  mov dword ptr [ebp - 0x4c], 8 
005af4fc  call dword ptr [0x5ea2cc] __vbaVarMove
005af502  mov eax, dword ptr [0x5e07c0] 
005af507  cmp eax, ebx 
005af509  jne 0x5af51c 
005af50b  push 0x5e07c0 
005af510  push 0x40373c 
005af515  call edi 
005af517  mov eax, dword ptr [0x5e07c0] 
005af51c  mov ecx, dword ptr [eax] 
005af51e  push eax 
005af51f  call dword ptr [ecx + 0x2fc] 
005af525  push eax 
005af526  lea edx, [ebp - 0x3c] 
005af529  push edx 
005af52a  call dword ptr [0x5ea358] __vbaObjSet
005af530  mov esi, eax 
005af532  mov ebx, dword ptr [esi] 
005af534  lea eax, [ebp - 0x34] 
005af537  push eax 
005af538  lea ecx, [ebp - 0x38] 
005af53b  push ecx 
005af53c  call dword ptr [0x5ea444] __vbaStrVarVal
005af542  push eax 
005af543  push esi 
005af544  call dword ptr [ebx + 0x54] 
005af547  test eax, eax 
005af549  jge 0x5af55a 
005af54b  push 0x54 
005af54d  push 0x40dec4 
005af552  push esi 
005af553  push eax 
005af554  call dword ptr [0x5ea324] __vbaHresultCheckObj
005af55a  lea ecx, [ebp - 0x38] 
005af55d  call dword ptr [0x5ea510] __vbaFreeStr
005af563  lea ecx, [ebp - 0x3c] 
005af566  call dword ptr [0x5ea514] __vbaFreeObj
005af56c  mov eax, dword ptr [0x5e07c0] 
005af571  test eax, eax 
005af573  jne 0x5af581 
005af575  push 0x5e07c0 
005af57a  push 0x40373c 
005af57f  call edi 
005af581  mov esi, dword ptr [0x5e07c0] 
005af587  mov edi, dword ptr [esi] 
005af589  sub esp, 0x10 
005af58c  mov ebx, esp 
005af58e  mov ecx, 0xa 
005af593  mov dword ptr [ebx], ecx 
005af595  mov ecx, dword ptr [ebp - 0x68] 
005af598  mov dword ptr [ebx + 4], ecx 
005af59b  mov eax, 0x80020004 
005af5a0  mov dword ptr [ebx + 8], eax 
005af5a3  mov eax, dword ptr [ebp - 0x60] 
005af5a6  mov dword ptr [ebx + 0xc], eax 
005af5a9  sub esp, 0x10 
005af5ac  mov ecx, esp 
005af5ae  mov eax, 3 
005af5b3  mov dword ptr [ecx], eax 
005af5b5  mov eax, dword ptr [ebp - 0x58] 
005af5b8  mov dword ptr [ecx + 4], eax 
005af5bb  mov edx, 1 
005af5c0  mov dword ptr [ecx + 8], edx 
005af5c3  mov edx, dword ptr [ebp - 0x50] 
005af5c6  push esi 
005af5c7  mov dword ptr [ecx + 0xc], edx 
005af5ca  call dword ptr [edi + 0x2b0] 
005af5d0  test eax, eax 
005af5d2  jge 0x5af737 
005af5d8  jmp 0x5af725 
005af5dd  mov eax, dword ptr [ebp - 0x78] 
005af5e0  push eax 
005af5e1  push 0x412038 
005af5e6  call esi 
005af5e8  test eax, eax 
005af5ea  jne 0x5af737 
005af5f0  cmp dword ptr [0x5e136c], ebx 
005af5f6  jne 0x5af60c 
005af5f8  mov edi, dword ptr [0x5ea460] 
005af5fe  push 0x5e136c 
005af603  push 0x40c8e8 
005af608  call edi 
005af60a  jmp 0x5af612 
005af60c  mov edi, dword ptr [0x5ea460] 
005af612  mov esi, dword ptr [0x5e136c] 
005af618  mov ecx, dword ptr [esi] 
005af61a  lea edx, [ebp - 0x38] 
005af61d  push edx 
005af61e  push 0x6a 
005af620  push esi 
005af621  call dword ptr [ecx + 0x30] 
005af624  cmp eax, ebx 
005af626  jge 0x5af637 
005af628  push 0x30 
005af62a  push 0x40c8d8 
005af62f  push esi 
005af630  push eax 
005af631  call dword ptr [0x5ea324] __vbaHresultCheckObj
005af637  mov eax, dword ptr [ebp - 0x38] 
005af63a  lea edx, [ebp - 0x4c] 
005af63d  lea ecx, [ebp - 0x34] 
005af640  mov dword ptr [ebp - 0x38], ebx 
005af643  mov dword ptr [ebp - 0x44], eax 
005af646  mov dword ptr [ebp - 0x4c], 8 
005af64d  call dword ptr [0x5ea2cc] __vbaVarMove
005af653  mov eax, dword ptr [0x5e07c0] 
005af658  cmp eax, ebx 
005af65a  jne 0x5af66d 
005af65c  push 0x5e07c0 
005af661  push 0x40373c 
005af666  call edi 
005af668  mov eax, dword ptr [0x5e07c0] 
005af66d  mov ecx, dword ptr [eax] 
005af66f  push eax 
005af670  call dword ptr [ecx + 0x2fc] 
005af676  push eax 
005af677  lea edx, [ebp - 0x3c] 
005af67a  push edx 
005af67b  call dword ptr [0x5ea358] __vbaObjSet
005af681  mov esi, eax 
005af683  mov ebx, dword ptr [esi] 
005af685  lea eax, [ebp - 0x34] 
005af688  push eax 
005af689  lea ecx, [ebp - 0x38] 
005af68c  push ecx 
005af68d  call dword ptr [0x5ea444] __vbaStrVarVal
005af693  push eax 
005af694  push esi 
005af695  call dword ptr [ebx + 0x54] 
005af698  test eax, eax 
005af69a  jge 0x5af6ab 
005af69c  push 0x54 
005af69e  push 0x40dec4 
005af6a3  push esi 
005af6a4  push eax 
005af6a5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005af6ab  lea ecx, [ebp - 0x38] 
005af6ae  call dword ptr [0x5ea510] __vbaFreeStr
005af6b4  lea ecx, [ebp - 0x3c] 
005af6b7  call dword ptr [0x5ea514] __vbaFreeObj
005af6bd  mov eax, dword ptr [0x5e07c0] 
005af6c2  test eax, eax 
005af6c4  jne 0x5af6d2 
005af6c6  push 0x5e07c0 
005af6cb  push 0x40373c 
005af6d0  call edi 
005af6d2  mov esi, dword ptr [0x5e07c0] 
005af6d8  mov edi, dword ptr [esi] 
005af6da  sub esp, 0x10 
005af6dd  mov ebx, esp 
005af6df  mov ecx, 0xa 
005af6e4  mov dword ptr [ebx], ecx 
005af6e6  mov ecx, dword ptr [ebp - 0x68] 
005af6e9  mov dword ptr [ebx + 4], ecx 
005af6ec  mov eax, 0x80020004 
005af6f1  mov dword ptr [ebx + 8], eax 
005af6f4  mov eax, dword ptr [ebp - 0x60] 
005af6f7  mov dword ptr [ebx + 0xc], eax 
005af6fa  sub esp, 0x10 
005af6fd  mov ecx, esp 
005af6ff  mov eax, 3 
005af704  mov dword ptr [ecx], eax 
005af706  mov eax, dword ptr [ebp - 0x58] 
005af709  mov dword ptr [ecx + 4], eax 
005af70c  mov edx, 1 
005af711  mov dword ptr [ecx + 8], edx 
005af714  mov edx, dword ptr [ebp - 0x50] 
005af717  push esi 
005af718  mov dword ptr [ecx + 0xc], edx 
005af71b  call dword ptr [edi + 0x2b0] 
005af721  test eax, eax 
005af723  jge 0x5af737 
005af725  push 0x2b0 
005af72a  push 0x40eaf0 
005af72f  push esi 
005af730  push eax 
005af731  call dword ptr [0x5ea324] __vbaHresultCheckObj
005af737  push 0x5af77c 
005af73c  jmp 0x5af769 
005af73e  test byte ptr [ebp - 4], 4 
005af742  je 0x5af74d 
005af744  lea ecx, [ebp - 0x24] 
005af747  call dword ptr [0x5ea2d8] __vbaFreeVar
005af74d  lea ecx, [ebp - 0x38] 
005af750  call dword ptr [0x5ea510] __vbaFreeStr
005af756  lea ecx, [ebp - 0x3c] 
005af759  call dword ptr [0x5ea514] __vbaFreeObj
005af75f  lea ecx, [ebp - 0x4c] 
005af762  call dword ptr [0x5ea2d8] __vbaFreeVar
005af768  ret  
005af769  lea ecx, [ebp - 0x78] 
005af76c  call dword ptr [0x5ea510] __vbaFreeStr
005af772  lea ecx, [ebp - 0x34] 
005af775  jmp dword ptr [0x5ea2d8] __vbaFreeVar
005af77b  ret  
005af77c  mov eax, dword ptr [ebp + 8] 
005af77f  mov edx, dword ptr [ebp - 0x24] 
005af782  mov ecx, eax 
005af784  mov dword ptr [ecx], edx 
005af786  mov edx, dword ptr [ebp - 0x20] 
005af789  mov dword ptr [ecx + 4], edx 
005af78c  mov edx, dword ptr [ebp - 0x1c] 
005af78f  mov dword ptr [ecx + 8], edx 
005af792  mov edx, dword ptr [ebp - 0x18] 
005af795  pop edi 
005af796  mov dword ptr [ecx + 0xc], edx 
005af799  mov ecx, dword ptr [ebp - 0x14] 
005af79c  pop esi 
005af79d  mov dword ptr fs:[0], ecx 
005af7a4  pop ebx 
005af7a5  mov esp, ebp 
005af7a7  pop ebp 
005af7a8  ret 8 
005af7ab  nop  
005af7ac  nop  
005af7ad  nop  
005af7ae  nop  
005af7af  nop  
