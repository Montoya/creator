005dbb80  push ebp 
005dbb81  mov ebp, esp 
005dbb83  sub esp, 0xc 
005dbb86  push 0x402376 
005dbb8b  mov eax, dword ptr fs:[0] 
005dbb91  push eax 
005dbb92  mov dword ptr fs:[0], esp 
005dbb99  sub esp, 0x6c 
005dbb9c  push ebx 
005dbb9d  push esi 
005dbb9e  mov esi, dword ptr [ebp + 8] 
005dbba1  push edi 
005dbba2  mov eax, esi 
005dbba4  and esi, 0xfffffffe 
005dbba7  mov ecx, dword ptr [esi] 
005dbba9  mov dword ptr [ebp - 0xc], esp 
005dbbac  and eax, 1 
005dbbaf  mov dword ptr [ebp - 8], 0x4022b8 
005dbbb6  push esi 
005dbbb7  mov dword ptr [ebp - 4], eax 
005dbbba  mov dword ptr [ebp + 8], esi 
005dbbbd  call dword ptr [ecx + 4] 
005dbbc0  xor edi, edi 
005dbbc2  push 0x5e017c 
005dbbc7  lea edx, [ebp - 0x5c] 
005dbbca  mov dword ptr [ebp - 0x5c], edi 
005dbbcd  push edx 
005dbbce  mov dword ptr [ebp - 0x18], edi 
005dbbd1  mov dword ptr [ebp - 0x1c], edi 
005dbbd4  mov dword ptr [ebp - 0x20], edi 
005dbbd7  mov dword ptr [ebp - 0x24], edi 
005dbbda  mov dword ptr [ebp - 0x28], edi 
005dbbdd  mov dword ptr [ebp - 0x2c], edi 
005dbbe0  mov dword ptr [ebp - 0x3c], edi 
005dbbe3  mov dword ptr [ebp - 0x4c], edi 
005dbbe6  mov dword ptr [ebp - 0x54], 1 
005dbbed  mov dword ptr [ebp - 0x5c], 0x8002 
005dbbf4  call dword ptr [0x5ea49c] __vbaVarTstNe
005dbbfa  test ax, ax 
005dbbfd  je 0x5dbd02 
005dbc03  mov eax, dword ptr [esi] 
005dbc05  push esi 
005dbc06  call dword ptr [eax + 0x31c] 
005dbc0c  mov edi, dword ptr [0x5ea358] 
005dbc12  push eax 
005dbc13  lea ecx, [ebp - 0x2c] 
005dbc16  push ecx 
005dbc17  call edi 
005dbc19  mov edx, dword ptr [esi] 
005dbc1b  push 0x40c928 
005dbc20  push 0 
005dbc22  push 4 
005dbc24  push esi 
005dbc25  mov ebx, eax 
005dbc27  call dword ptr [edx + 0x320] 
005dbc2d  push eax 
005dbc2e  lea eax, [ebp - 0x18] 
005dbc31  push eax 
005dbc32  call edi 
005dbc34  push eax 
005dbc35  lea ecx, [ebp - 0x3c] 
005dbc38  push ecx 
005dbc39  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005dbc3f  add esp, 0x10 
005dbc42  push eax 
005dbc43  call dword ptr [0x5ea3d4] __vbaCastObjVar
005dbc49  push eax 
005dbc4a  lea edx, [ebp - 0x1c] 
005dbc4d  push edx 
005dbc4e  call edi 
005dbc50  lea ecx, [ebp - 0x20] 
005dbc53  push ecx 
005dbc54  lea edx, [ebp - 0x4c] 
005dbc57  mov esi, eax 
005dbc59  push edx 
005dbc5a  mov dword ptr [ebp - 0x44], 0x10 
005dbc61  mov dword ptr [ebp - 0x4c], 2 
005dbc68  mov eax, dword ptr [esi] 
005dbc6a  push esi 
005dbc6b  call dword ptr [eax + 0x24] 
005dbc6e  test eax, eax 
005dbc70  jge 0x5dbc81 
005dbc72  push 0x24 
005dbc74  push 0x40c928 
005dbc79  push esi 
005dbc7a  push eax 
005dbc7b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dbc81  mov eax, dword ptr [ebp - 0x20] 
005dbc84  mov ecx, dword ptr [eax] 
005dbc86  lea edx, [ebp - 0x24] 
005dbc89  push edx 
005dbc8a  push eax 
005dbc8b  mov esi, eax 
005dbc8d  call dword ptr [ecx + 0x34] 
005dbc90  test eax, eax 
005dbc92  jge 0x5dbca3 
005dbc94  push 0x34 
005dbc96  push 0x40c970 
005dbc9b  push esi 
005dbc9c  push eax 
005dbc9d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dbca3  mov eax, dword ptr [ebp - 0x24] 
005dbca6  push eax 
005dbca7  lea eax, [ebp - 0x28] 
005dbcaa  mov dword ptr [ebp - 0x24], 0 
005dbcb1  mov esi, dword ptr [ebx] 
005dbcb3  push eax 
005dbcb4  call edi 
005dbcb6  push eax 
005dbcb7  push ebx 
005dbcb8  call dword ptr [esi + 0x5c] 
005dbcbb  test eax, eax 
005dbcbd  jge 0x5dbcce 
005dbcbf  push 0x5c 
005dbcc1  push 0x40c980 
005dbcc6  push ebx 
005dbcc7  push eax 
005dbcc8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dbcce  lea ecx, [ebp - 0x2c] 
005dbcd1  push ecx 
005dbcd2  lea edx, [ebp - 0x28] 
005dbcd5  push edx 
005dbcd6  lea eax, [ebp - 0x20] 
005dbcd9  push eax 
005dbcda  lea ecx, [ebp - 0x1c] 
005dbcdd  push ecx 
005dbcde  lea edx, [ebp - 0x18] 
005dbce1  push edx 
005dbce2  push 5 
005dbce4  call dword ptr [0x5ea300] __vbaFreeObjList
005dbcea  add esp, 0x18 
005dbced  lea eax, [ebp - 0x4c] 
005dbcf0  push eax 
005dbcf1  lea ecx, [ebp - 0x3c] 
005dbcf4  push ecx 
005dbcf5  push 2 
005dbcf7  call dword ptr [0x5ea2f0] __vbaFreeVarList
005dbcfd  add esp, 0xc 
005dbd00  xor edi, edi 
005dbd02  mov dword ptr [ebp - 4], edi 
005dbd05  push 0x5dbd44 
005dbd0a  jmp 0x5dbd43 
005dbd0c  lea edx, [ebp - 0x2c] 
005dbd0f  push edx 
005dbd10  lea eax, [ebp - 0x28] 
005dbd13  push eax 
005dbd14  lea ecx, [ebp - 0x24] 
005dbd17  push ecx 
005dbd18  lea edx, [ebp - 0x20] 
005dbd1b  push edx 
005dbd1c  lea eax, [ebp - 0x1c] 
005dbd1f  push eax 
005dbd20  lea ecx, [ebp - 0x18] 
005dbd23  push ecx 
005dbd24  push 6 
005dbd26  call dword ptr [0x5ea300] __vbaFreeObjList
005dbd2c  add esp, 0x1c 
005dbd2f  lea edx, [ebp - 0x4c] 
005dbd32  push edx 
005dbd33  lea eax, [ebp - 0x3c] 
005dbd36  push eax 
005dbd37  push 2 
005dbd39  call dword ptr [0x5ea2f0] __vbaFreeVarList
005dbd3f  add esp, 0xc 
005dbd42  ret  
005dbd43  ret  
005dbd44  mov eax, dword ptr [ebp + 8] 
005dbd47  mov ecx, dword ptr [eax] 
005dbd49  push eax 
005dbd4a  call dword ptr [ecx + 8] 
005dbd4d  mov ecx, dword ptr [ebp - 0x14] 
005dbd50  mov eax, dword ptr [ebp - 4] 
005dbd53  pop edi 
005dbd54  pop esi 
005dbd55  mov dword ptr fs:[0], ecx 
005dbd5c  pop ebx 
005dbd5d  mov esp, ebp 
005dbd5f  pop ebp 
005dbd60  ret 0x14 
005dbd63  nop  
005dbd64  nop  
005dbd65  nop  
005dbd66  nop  
005dbd67  nop  
005dbd68  nop  
005dbd69  nop  
005dbd6a  nop  
005dbd6b  nop  
005dbd6c  nop  
005dbd6d  nop  
005dbd6e  nop  
005dbd6f  nop  
