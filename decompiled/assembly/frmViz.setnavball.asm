005d85c0  push ebp 
005d85c1  mov ebp, esp 
005d85c3  sub esp, 0xc 
005d85c6  push 0x402376 
005d85cb  mov eax, dword ptr fs:[0] 
005d85d1  push eax 
005d85d2  mov dword ptr fs:[0], esp 
005d85d9  sub esp, 0x24 
005d85dc  push ebx 
005d85dd  push esi 
005d85de  mov esi, dword ptr [ebp + 8] 
005d85e1  mov eax, dword ptr [esi] 
005d85e3  push edi 
005d85e4  mov dword ptr [ebp - 0xc], esp 
005d85e7  xor edi, edi 
005d85e9  mov dword ptr [ebp - 8], 0x402258 
005d85f0  push esi 
005d85f1  mov dword ptr [ebp - 4], edi 
005d85f4  call dword ptr [eax + 4] 
005d85f7  cmp word ptr [0x5e0088], 0x400 
005d8600  mov dword ptr [ebp - 0x18], edi 
005d8603  mov dword ptr [ebp - 0x28], edi 
005d8606  jl 0x5d8741 
005d860c  lea edx, [ebp - 0x28] 
005d860f  lea ecx, [esi + 0x114] 
005d8615  mov dword ptr [ebp - 0x20], 0x190 
005d861c  mov dword ptr [ebp - 0x28], 2 
005d8623  call dword ptr [0x5ea2cc] __vbaVarMove
005d8629  mov ecx, dword ptr [esi] 
005d862b  push esi 
005d862c  call dword ptr [ecx + 0x308] 
005d8632  mov ebx, dword ptr [0x5ea358] 
005d8638  push eax 
005d8639  lea edx, [ebp - 0x18] 
005d863c  push edx 
005d863d  call ebx 
005d863f  mov edi, eax 
005d8641  mov eax, dword ptr [edi] 
005d8643  push 0x42c80000 
005d8648  push edi 
005d8649  call dword ptr [eax + 0x84] 
005d864f  test eax, eax 
005d8651  jge 0x5d8665 
005d8653  push 0x84 
005d8658  push 0x40d8e0 
005d865d  push edi 
005d865e  push eax 
005d865f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d8665  mov edi, dword ptr [0x5ea514] 
005d866b  lea ecx, [ebp - 0x18] 
005d866e  call edi 
005d8670  mov ecx, dword ptr [esi] 
005d8672  push esi 
005d8673  call dword ptr [ecx + 0x308] 
005d8679  push eax 
005d867a  lea edx, [ebp - 0x18] 
005d867d  push edx 
005d867e  call ebx 
005d8680  mov ecx, dword ptr [eax] 
005d8682  push 0x42c80000 
005d8687  push eax 
005d8688  mov dword ptr [ebp - 0x2c], eax 
005d868b  call dword ptr [ecx + 0x8c] 
005d8691  test eax, eax 
005d8693  jge 0x5d86aa 
005d8695  mov edx, dword ptr [ebp - 0x2c] 
005d8698  push 0x8c 
005d869d  push 0x40d8e0 
005d86a2  push edx 
005d86a3  push eax 
005d86a4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d86aa  lea ecx, [ebp - 0x18] 
005d86ad  call edi 
005d86af  sub esp, 0x10 
005d86b2  mov edx, esp 
005d86b4  mov ecx, 2 
005d86b9  mov dword ptr [edx], ecx 
005d86bb  mov dword ptr [ebp - 0x28], ecx 
005d86be  mov ecx, dword ptr [ebp - 0x24] 
005d86c1  mov dword ptr [edx + 4], ecx 
005d86c4  mov ecx, dword ptr [esi] 
005d86c6  mov eax, 0x64 
005d86cb  mov dword ptr [edx + 8], eax 
005d86ce  mov dword ptr [ebp - 0x20], eax 
005d86d1  mov eax, dword ptr [ebp - 0x1c] 
005d86d4  push 6 
005d86d6  push esi 
005d86d7  mov dword ptr [edx + 0xc], eax 
005d86da  call dword ptr [ecx + 0x35c] 
005d86e0  push eax 
005d86e1  lea edx, [ebp - 0x18] 
005d86e4  push edx 
005d86e5  call ebx 
005d86e7  push eax 
005d86e8  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d86ee  lea ecx, [ebp - 0x18] 
005d86f1  call edi 
005d86f3  sub esp, 0x10 
005d86f6  mov edx, esp 
005d86f8  mov ecx, 2 
005d86fd  mov dword ptr [edx], ecx 
005d86ff  mov dword ptr [ebp - 0x28], ecx 
005d8702  mov ecx, dword ptr [ebp - 0x24] 
005d8705  mov dword ptr [edx + 4], ecx 
005d8708  mov ecx, dword ptr [esi] 
005d870a  mov eax, 0x64 
005d870f  mov dword ptr [edx + 8], eax 
005d8712  mov dword ptr [ebp - 0x20], eax 
005d8715  mov eax, dword ptr [ebp - 0x1c] 
005d8718  push 7 
005d871a  push esi 
005d871b  mov dword ptr [edx + 0xc], eax 
005d871e  call dword ptr [ecx + 0x35c] 
005d8724  push eax 
005d8725  lea edx, [ebp - 0x18] 
005d8728  push edx 
005d8729  call ebx 
005d872b  push eax 
005d872c  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d8732  lea ecx, [ebp - 0x18] 
005d8735  call edi 
005d8737  mov ebx, 0x96 
005d873c  jmp 0x5d8871 
005d8741  lea edx, [ebp - 0x28] 
005d8744  lea ecx, [esi + 0x114] 
005d874a  mov dword ptr [ebp - 0x20], 0x138 
005d8751  mov dword ptr [ebp - 0x28], 2 
005d8758  call dword ptr [0x5ea2cc] __vbaVarMove
005d875e  mov eax, dword ptr [esi] 
005d8760  push esi 
005d8761  call dword ptr [eax + 0x308] 
005d8767  mov ebx, dword ptr [0x5ea358] 
005d876d  push eax 
005d876e  lea ecx, [ebp - 0x18] 
005d8771  push ecx 
005d8772  call ebx 
005d8774  mov edi, eax 
005d8776  mov edx, dword ptr [edi] 
005d8778  push 0x429c0000 
005d877d  push edi 
005d877e  call dword ptr [edx + 0x84] 
005d8784  test eax, eax 
005d8786  jge 0x5d879a 
005d8788  push 0x84 
005d878d  push 0x40d8e0 
005d8792  push edi 
005d8793  push eax 
005d8794  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d879a  mov edi, dword ptr [0x5ea514] 
005d87a0  lea ecx, [ebp - 0x18] 
005d87a3  call edi 
005d87a5  mov eax, dword ptr [esi] 
005d87a7  push esi 
005d87a8  call dword ptr [eax + 0x308] 
005d87ae  push eax 
005d87af  lea ecx, [ebp - 0x18] 
005d87b2  push ecx 
005d87b3  call ebx 
005d87b5  mov edx, dword ptr [eax] 
005d87b7  push 0x429c0000 
005d87bc  push eax 
005d87bd  mov dword ptr [ebp - 0x2c], eax 
005d87c0  call dword ptr [edx + 0x8c] 
005d87c6  test eax, eax 
005d87c8  jge 0x5d87df 
005d87ca  mov ecx, dword ptr [ebp - 0x2c] 
005d87cd  push 0x8c 
005d87d2  push 0x40d8e0 
005d87d7  push ecx 
005d87d8  push eax 
005d87d9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d87df  lea ecx, [ebp - 0x18] 
005d87e2  call edi 
005d87e4  sub esp, 0x10 
005d87e7  mov edx, esp 
005d87e9  mov ecx, 2 
005d87ee  mov dword ptr [edx], ecx 
005d87f0  mov dword ptr [ebp - 0x28], ecx 
005d87f3  mov ecx, dword ptr [ebp - 0x24] 
005d87f6  mov dword ptr [edx + 4], ecx 
005d87f9  mov ecx, dword ptr [esi] 
005d87fb  mov eax, 0x4e 
005d8800  mov dword ptr [edx + 8], eax 
005d8803  mov dword ptr [ebp - 0x20], eax 
005d8806  mov eax, dword ptr [ebp - 0x1c] 
005d8809  push 6 
005d880b  push esi 
005d880c  mov dword ptr [edx + 0xc], eax 
005d880f  call dword ptr [ecx + 0x35c] 
005d8815  push eax 
005d8816  lea edx, [ebp - 0x18] 
005d8819  push edx 
005d881a  call ebx 
005d881c  push eax 
005d881d  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d8823  lea ecx, [ebp - 0x18] 
005d8826  call edi 
005d8828  sub esp, 0x10 
005d882b  mov edx, esp 
005d882d  mov ecx, 2 
005d8832  mov dword ptr [edx], ecx 
005d8834  mov dword ptr [ebp - 0x28], ecx 
005d8837  mov ecx, dword ptr [ebp - 0x24] 
005d883a  mov dword ptr [edx + 4], ecx 
005d883d  mov ecx, dword ptr [esi] 
005d883f  mov eax, 0x4e 
005d8844  mov dword ptr [edx + 8], eax 
005d8847  mov dword ptr [ebp - 0x20], eax 
005d884a  mov eax, dword ptr [ebp - 0x1c] 
005d884d  push 7 
005d884f  push esi 
005d8850  mov dword ptr [edx + 0xc], eax 
005d8853  call dword ptr [ecx + 0x35c] 
005d8859  push eax 
005d885a  lea edx, [ebp - 0x18] 
005d885d  push edx 
005d885e  call ebx 
005d8860  push eax 
005d8861  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d8867  lea ecx, [ebp - 0x18] 
005d886a  call edi 
005d886c  mov ebx, 0x74 
005d8871  mov edi, dword ptr [0x5ea2cc] 
005d8877  lea edx, [ebp - 0x28] 
005d887a  lea ecx, [esi + 0x124] 
005d8880  mov dword ptr [ebp - 0x20], ebx 
005d8883  mov dword ptr [ebp - 0x28], 2 
005d888a  call edi 
005d888c  lea edx, [ebp - 0x28] 
005d888f  lea ecx, [esi + 0x134] 
005d8895  mov dword ptr [ebp - 0x20], ebx 
005d8898  mov dword ptr [ebp - 0x28], 2 
005d889f  call edi 
005d88a1  wait  
005d88a2  push 0x5d88b4 
005d88a7  jmp 0x5d88b3 
005d88a9  lea ecx, [ebp - 0x18] 
005d88ac  call dword ptr [0x5ea514] __vbaFreeObj
005d88b2  ret  
005d88b3  ret  
005d88b4  mov eax, dword ptr [ebp + 8] 
005d88b7  mov ecx, dword ptr [eax] 
005d88b9  push eax 
005d88ba  call dword ptr [ecx + 8] 
005d88bd  mov ecx, dword ptr [ebp - 0x14] 
005d88c0  mov eax, dword ptr [ebp - 4] 
005d88c3  pop edi 
005d88c4  pop esi 
005d88c5  mov dword ptr fs:[0], ecx 
005d88cc  pop ebx 
005d88cd  mov esp, ebp 
005d88cf  pop ebp 
005d88d0  ret 4 
005d88d3  nop  
005d88d4  nop  
005d88d5  nop  
005d88d6  nop  
005d88d7  nop  
005d88d8  nop  
005d88d9  nop  
005d88da  nop  
005d88db  nop  
005d88dc  nop  
005d88dd  nop  
005d88de  nop  
005d88df  nop  
