005c13a0  push ebp 
005c13a1  mov ebp, esp 
005c13a3  sub esp, 8 
005c13a6  push 0x402376 
005c13ab  mov eax, dword ptr fs:[0] 
005c13b1  push eax 
005c13b2  mov dword ptr fs:[0], esp 
005c13b9  sub esp, 0x38 
005c13bc  mov eax, dword ptr [0x5e05b0] 
005c13c1  push ebx 
005c13c2  xor ebx, ebx 
005c13c4  cmp eax, ebx 
005c13c6  push esi 
005c13c7  push edi 
005c13c8  mov dword ptr [ebp - 8], esp 
005c13cb  mov dword ptr [ebp - 4], 0x401f98 
005c13d2  mov dword ptr [ebp - 0x14], ebx 
005c13d5  mov dword ptr [ebp - 0x18], ebx 
005c13d8  mov dword ptr [ebp - 0x28], ebx 
005c13db  mov dword ptr [ebp - 0x38], ebx 
005c13de  mov dword ptr [ebp - 0x3c], ebx 
005c13e1  jne 0x5c13f8 
005c13e3  push 0x5e05b0 
005c13e8  push 0x40802c 
005c13ed  call dword ptr [0x5ea460] __vbaNew2
005c13f3  mov eax, dword ptr [0x5e05b0] 
005c13f8  mov ecx, dword ptr [eax] 
005c13fa  push eax 
005c13fb  call dword ptr [ecx + 0x348] 
005c1401  mov edi, dword ptr [0x5ea358] 
005c1407  push eax 
005c1408  lea edx, [ebp - 0x18] 
005c140b  push edx 
005c140c  call edi 
005c140e  mov esi, eax 
005c1410  mov eax, dword ptr [esi] 
005c1412  push esi 
005c1413  call dword ptr [eax + 0x1dc] 
005c1419  cmp eax, ebx 
005c141b  jge 0x5c142f 
005c141d  push 0x1dc 
005c1422  push 0x40f0ec 
005c1427  push esi 
005c1428  push eax 
005c1429  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c142f  lea ecx, [ebp - 0x18] 
005c1432  call dword ptr [0x5ea514] __vbaFreeObj
005c1438  push 0x5e06e4 
005c143d  lea ecx, [ebp - 0x38] 
005c1440  push ecx 
005c1441  mov dword ptr [ebp - 0x30], ebx 
005c1444  mov dword ptr [ebp - 0x38], 0x8002 
005c144b  call dword ptr [0x5ea388] __vbaVarTstLt
005c1451  test ax, ax 
005c1454  je 0x5c146e 
005c1456  lea edx, [ebp - 0x38] 
005c1459  mov ecx, 0x5e06e4 
005c145e  mov dword ptr [ebp - 0x30], ebx 
005c1461  mov dword ptr [ebp - 0x38], 2 
005c1468  call dword ptr [0x5ea2cc] __vbaVarMove
005c146e  mov eax, dword ptr [0x5e05b0] 
005c1473  cmp eax, ebx 
005c1475  jne 0x5c148c 
005c1477  push 0x5e05b0 
005c147c  push 0x40802c 
005c1481  call dword ptr [0x5ea460] __vbaNew2
005c1487  mov eax, dword ptr [0x5e05b0] 
005c148c  mov edx, dword ptr [eax] 
005c148e  push eax 
005c148f  call dword ptr [edx + 0x348] 
005c1495  push eax 
005c1496  lea eax, [ebp - 0x18] 
005c1499  push eax 
005c149a  call edi 
005c149c  lea edx, [ebp - 0x3c] 
005c149f  mov esi, eax 
005c14a1  mov ecx, dword ptr [esi] 
005c14a3  push edx 
005c14a4  push esi 
005c14a5  call dword ptr [ecx + 0xe8] 
005c14ab  cmp eax, ebx 
005c14ad  jge 0x5c14c1 
005c14af  push 0xe8 
005c14b4  push 0x40f0ec 
005c14b9  push esi 
005c14ba  push eax 
005c14bb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c14c1  mov ax, word ptr [ebp - 0x3c] 
005c14c5  sub ax, 4 
005c14c9  jo 0x5c1553 
005c14cf  lea edx, [ebp - 0x38] 
005c14d2  mov ecx, 0x5e06f4 
005c14d7  mov word ptr [ebp - 0x30], ax 
005c14db  mov dword ptr [ebp - 0x38], 2 
005c14e2  call dword ptr [0x5ea2cc] __vbaVarMove
005c14e8  lea ecx, [ebp - 0x18] 
005c14eb  call dword ptr [0x5ea514] __vbaFreeObj
005c14f1  mov edx, 0x412338 
005c14f6  lea ecx, [ebp - 0x14] 
005c14f9  call dword ptr [0x5ea474] __vbaStrCopy
005c14ff  lea ecx, [ebp - 0x14] 
005c1502  push ecx 
005c1503  lea edx, [ebp - 0x28] 
005c1506  push edx 
005c1507  call 0x5b8ac0 
005c150c  lea ecx, [ebp - 0x14] 
005c150f  call dword ptr [0x5ea510] __vbaFreeStr
005c1515  lea ecx, [ebp - 0x28] 
005c1518  call dword ptr [0x5ea2d8] __vbaFreeVar
005c151e  push 0x5c1542 
005c1523  jmp 0x5c1541 
005c1525  lea ecx, [ebp - 0x14] 
005c1528  call dword ptr [0x5ea510] __vbaFreeStr
005c152e  lea ecx, [ebp - 0x18] 
005c1531  call dword ptr [0x5ea514] __vbaFreeObj
005c1537  lea ecx, [ebp - 0x28] 
005c153a  call dword ptr [0x5ea2d8] __vbaFreeVar
005c1540  ret  
005c1541  ret  
005c1542  mov ecx, dword ptr [ebp - 0x10] 
005c1545  pop edi 
005c1546  pop esi 
005c1547  mov dword ptr fs:[0], ecx 
005c154e  pop ebx 
005c154f  mov esp, ebp 
005c1551  pop ebp 
005c1552  ret  
005c1553  call dword ptr [0x5ea458] __vbaErrorOverflow
005c1559  nop  
005c155a  nop  
005c155b  nop  
005c155c  nop  
005c155d  nop  
005c155e  nop  
005c155f  nop  
