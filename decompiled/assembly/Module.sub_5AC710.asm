005ac710  push ebp 
005ac711  mov ebp, esp 
005ac713  sub esp, 0xc 
005ac716  push 0x402376 
005ac71b  mov eax, dword ptr fs:[0] 
005ac721  push eax 
005ac722  mov dword ptr fs:[0], esp 
005ac729  sub esp, 0x60 
005ac72c  mov eax, dword ptr [ebp + 8] 
005ac72f  movsx eax, word ptr [eax] 
005ac732  push ebx 
005ac733  push esi 
005ac734  push edi 
005ac735  xor edi, edi 
005ac737  dec eax 
005ac738  cmp eax, 4 
005ac73b  mov dword ptr [ebp - 0xc], esp 
005ac73e  mov dword ptr [ebp - 8], 0x401db8 
005ac745  mov dword ptr [ebp - 0x18], edi 
005ac748  mov dword ptr [ebp - 0x1c], edi 
005ac74b  mov dword ptr [ebp - 0x20], edi 
005ac74e  mov dword ptr [ebp - 0x24], edi 
005ac751  mov dword ptr [ebp - 0x28], edi 
005ac754  mov dword ptr [ebp - 0x38], edi 
005ac757  mov dword ptr [ebp - 0x48], edi 
005ac75a  ja 0x5aca3d 
005ac760  jmp dword ptr [eax*4 + 0x5aca9c] 
005ac767  cmp dword ptr [0x5e136c], edi 
005ac76d  jne 0x5ac77f 
005ac76f  push 0x5e136c 
005ac774  push 0x40c8e8 
005ac779  call dword ptr [0x5ea460] __vbaNew2
005ac77f  mov esi, dword ptr [0x5e136c] 
005ac785  mov ecx, dword ptr [esi] 
005ac787  lea edx, [ebp - 0x20] 
005ac78a  push edx 
005ac78b  push 0x69 
005ac78d  push esi 
005ac78e  call dword ptr [ecx + 0x30] 
005ac791  cmp eax, edi 
005ac793  jge 0x5ac7a8 
005ac795  mov ebx, dword ptr [0x5ea324] 
005ac79b  push 0x30 
005ac79d  push 0x40c8d8 
005ac7a2  push esi 
005ac7a3  push eax 
005ac7a4  call ebx 
005ac7a6  jmp 0x5ac7ae 
005ac7a8  mov ebx, dword ptr [0x5ea324] 
005ac7ae  mov edx, dword ptr [ebp - 0x20] 
005ac7b1  lea ecx, [ebp - 0x1c] 
005ac7b4  mov dword ptr [ebp - 0x20], edi 
005ac7b7  call dword ptr [0x5ea4e8] __vbaStrMove
005ac7bd  mov eax, dword ptr [0x5e07c0] 
005ac7c2  cmp eax, edi 
005ac7c4  mov word ptr [0x5e0288], 1 
005ac7cd  jne 0x5ac7e4 
005ac7cf  push 0x5e07c0 
005ac7d4  push 0x40373c 
005ac7d9  call dword ptr [0x5ea460] __vbaNew2
005ac7df  mov eax, dword ptr [0x5e07c0] 
005ac7e4  mov ecx, dword ptr [eax] 
005ac7e6  push eax 
005ac7e7  call dword ptr [ecx + 0x300] 
005ac7ed  push eax 
005ac7ee  lea edx, [ebp - 0x24] 
005ac7f1  push edx 
005ac7f2  call dword ptr [0x5ea358] __vbaObjSet
005ac7f8  lea ecx, [ebp - 0x28] 
005ac7fb  push ecx 
005ac7fc  mov esi, eax 
005ac7fe  mov eax, dword ptr [esi] 
005ac800  push edi 
005ac801  push esi 
005ac802  call dword ptr [eax + 0x40] 
005ac805  cmp eax, edi 
005ac807  jge 0x5ac814 
005ac809  push 0x40 
005ac80b  push 0x40dadc 
005ac810  push esi 
005ac811  push eax 
005ac812  call ebx 
005ac814  mov eax, dword ptr [ebp - 0x28] 
005ac817  mov edx, dword ptr [eax] 
005ac819  push edi 
005ac81a  push eax 
005ac81b  mov esi, eax 
005ac81d  call dword ptr [edx + 0x8c] 
005ac823  cmp eax, edi 
005ac825  jge 0x5ac835 
005ac827  push 0x8c 
005ac82c  push 0x40c980 
005ac831  push esi 
005ac832  push eax 
005ac833  call ebx 
005ac835  lea eax, [ebp - 0x28] 
005ac838  push eax 
005ac839  lea ecx, [ebp - 0x24] 
005ac83c  push ecx 
005ac83d  push 2 
005ac83f  call dword ptr [0x5ea300] __vbaFreeObjList
005ac845  mov eax, dword ptr [0x5e07c0] 
005ac84a  add esp, 0xc 
005ac84d  cmp eax, edi 
005ac84f  jne 0x5ac861 
005ac851  push 0x5e07c0 
005ac856  push 0x40373c 
005ac85b  call dword ptr [0x5ea460] __vbaNew2
005ac861  mov esi, dword ptr [0x5e07c0] 
005ac867  mov edi, dword ptr [esi] 
005ac869  sub esp, 0x10 
005ac86c  mov ebx, esp 
005ac86e  mov ecx, 0xa 
005ac873  mov dword ptr [ebx], ecx 
005ac875  mov dword ptr [ebp - 0x38], ecx 
005ac878  mov ecx, dword ptr [ebp - 0x44] 
005ac87b  mov dword ptr [ebx + 4], ecx 
005ac87e  mov eax, 0x80020004 
005ac883  mov dword ptr [ebx + 8], eax 
005ac886  mov edx, eax 
005ac888  mov eax, dword ptr [ebp - 0x3c] 
005ac88b  mov dword ptr [ebx + 0xc], eax 
005ac88e  mov eax, dword ptr [ebp - 0x38] 
005ac891  sub esp, 0x10 
005ac894  mov ecx, esp 
005ac896  mov dword ptr [ecx], eax 
005ac898  mov eax, dword ptr [ebp - 0x34] 
005ac89b  mov dword ptr [ecx + 4], eax 
005ac89e  mov dword ptr [ecx + 8], edx 
005ac8a1  mov edx, dword ptr [ebp - 0x2c] 
005ac8a4  push esi 
005ac8a5  mov dword ptr [ecx + 0xc], edx 
005ac8a8  call dword ptr [edi + 0x2b0] 
005ac8ae  test eax, eax 
005ac8b0  jge 0x5aca3d 
005ac8b6  push 0x2b0 
005ac8bb  push 0x40eaf0 
005ac8c0  push esi 
005ac8c1  push eax 
005ac8c2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ac8c8  jmp 0x5aca3d 
005ac8cd  cmp dword ptr [0x5e136c], edi 
005ac8d3  jne 0x5ac8e5 
005ac8d5  push 0x5e136c 
005ac8da  push 0x40c8e8 
005ac8df  call dword ptr [0x5ea460] __vbaNew2
005ac8e5  mov esi, dword ptr [0x5e136c] 
005ac8eb  mov eax, dword ptr [esi] 
005ac8ed  lea ecx, [ebp - 0x20] 
005ac8f0  push ecx 
005ac8f1  push 0x6a 
005ac8f3  push esi 
005ac8f4  call dword ptr [eax + 0x30] 
005ac8f7  cmp eax, edi 
005ac8f9  jge 0x5ac90a 
005ac8fb  push 0x30 
005ac8fd  push 0x40c8d8 
005ac902  push esi 
005ac903  push eax 
005ac904  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ac90a  mov edx, dword ptr [ebp - 0x20] 
005ac90d  lea ecx, [ebp - 0x1c] 
005ac910  mov dword ptr [ebp - 0x20], edi 
005ac913  call dword ptr [0x5ea4e8] __vbaStrMove
005ac919  mov word ptr [0x5e0288], 1 
005ac922  jmp 0x5aca3d 
005ac927  cmp dword ptr [0x5e136c], edi 
005ac92d  jne 0x5ac93f 
005ac92f  push 0x5e136c 
005ac934  push 0x40c8e8 
005ac939  call dword ptr [0x5ea460] __vbaNew2
005ac93f  mov esi, dword ptr [0x5e136c] 
005ac945  mov edx, dword ptr [esi] 
005ac947  lea eax, [ebp - 0x20] 
005ac94a  push eax 
005ac94b  push 0x6b 
005ac94d  push esi 
005ac94e  call dword ptr [edx + 0x30] 
005ac951  cmp eax, edi 
005ac953  jge 0x5ac964 
005ac955  push 0x30 
005ac957  push 0x40c8d8 
005ac95c  push esi 
005ac95d  push eax 
005ac95e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ac964  mov edx, dword ptr [ebp - 0x20] 
005ac967  lea ecx, [ebp - 0x1c] 
005ac96a  mov dword ptr [ebp - 0x20], edi 
005ac96d  call dword ptr [0x5ea4e8] __vbaStrMove
005ac973  mov eax, dword ptr [0x5e07c0] 
005ac978  cmp eax, edi 
005ac97a  mov word ptr [0x5e0288], 2 
005ac983  jne 0x5ac99a 
005ac985  push 0x5e07c0 
005ac98a  push 0x40373c 
005ac98f  call dword ptr [0x5ea460] __vbaNew2
005ac995  mov eax, dword ptr [0x5e07c0] 
005ac99a  mov ecx, dword ptr [eax] 
005ac99c  push eax 
005ac99d  call dword ptr [ecx + 0x2fc] 
005ac9a3  push eax 
005ac9a4  lea edx, [ebp - 0x24] 
005ac9a7  push edx 
005ac9a8  call dword ptr [0x5ea358] __vbaObjSet
005ac9ae  mov ecx, dword ptr [ebp - 0x1c] 
005ac9b1  mov esi, eax 
005ac9b3  mov eax, dword ptr [esi] 
005ac9b5  push ecx 
005ac9b6  push esi 
005ac9b7  call dword ptr [eax + 0x54] 
005ac9ba  cmp eax, edi 
005ac9bc  jge 0x5ac9cd 
005ac9be  push 0x54 
005ac9c0  push 0x40dec4 
005ac9c5  push esi 
005ac9c6  push eax 
005ac9c7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ac9cd  lea ecx, [ebp - 0x24] 
005ac9d0  call dword ptr [0x5ea514] __vbaFreeObj
005ac9d6  jmp 0x5aca3d 
005ac9d8  cmp dword ptr [0x5e136c], edi 
005ac9de  jne 0x5ac9f0 
005ac9e0  push 0x5e136c 
005ac9e5  push 0x40c8e8 
005ac9ea  call dword ptr [0x5ea460] __vbaNew2
005ac9f0  mov esi, dword ptr [0x5e136c] 
005ac9f6  mov edx, dword ptr [esi] 
005ac9f8  lea eax, [ebp - 0x20] 
005ac9fb  push eax 
005ac9fc  push 0x6c 
005ac9fe  push esi 
005ac9ff  call dword ptr [edx + 0x30] 
005aca02  cmp eax, edi 
005aca04  jge 0x5aca15 
005aca06  push 0x30 
005aca08  push 0x40c8d8 
005aca0d  push esi 
005aca0e  push eax 
005aca0f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005aca15  mov edx, dword ptr [ebp - 0x20] 
005aca18  lea ecx, [ebp - 0x1c] 
005aca1b  mov dword ptr [ebp - 0x20], edi 
005aca1e  call dword ptr [0x5ea4e8] __vbaStrMove
005aca24  jmp 0x5aca3d 
005aca26  mov edx, 0x4119f0 
005aca2b  lea ecx, [ebp - 0x1c] 
005aca2e  call dword ptr [0x5ea474] __vbaStrCopy
005aca34  mov word ptr [0x5e0288], 3 
005aca3d  mov edx, dword ptr [ebp - 0x1c] 
005aca40  lea ecx, [ebp - 0x18] 
005aca43  call dword ptr [0x5ea474] __vbaStrCopy
005aca49  push 0x5aca86 
005aca4e  jmp 0x5aca7c 
005aca50  test byte ptr [ebp - 4], 4 
005aca54  je 0x5aca5f 
005aca56  lea ecx, [ebp - 0x18] 
005aca59  call dword ptr [0x5ea510] __vbaFreeStr
005aca5f  lea ecx, [ebp - 0x20] 
005aca62  call dword ptr [0x5ea510] __vbaFreeStr
005aca68  lea ecx, [ebp - 0x28] 
005aca6b  push ecx 
005aca6c  lea edx, [ebp - 0x24] 
005aca6f  push edx 
005aca70  push 2 
005aca72  call dword ptr [0x5ea300] __vbaFreeObjList
005aca78  add esp, 0xc 
005aca7b  ret  
005aca7c  lea ecx, [ebp - 0x1c] 
005aca7f  jmp dword ptr [0x5ea510] __vbaFreeStr
005aca85  ret  
005aca86  mov ecx, dword ptr [ebp - 0x14] 
005aca89  mov eax, dword ptr [ebp - 0x18] 
005aca8c  pop edi 
005aca8d  pop esi 
005aca8e  mov dword ptr fs:[0], ecx 
005aca95  pop ebx 
005aca96  mov esp, ebp 
005aca98  pop ebp 
005aca99  ret 4 
