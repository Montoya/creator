005dbd70  push ebp 
005dbd71  mov ebp, esp 
005dbd73  sub esp, 0xc 
005dbd76  push 0x402376 
005dbd7b  mov eax, dword ptr fs:[0] 
005dbd81  push eax 
005dbd82  mov dword ptr fs:[0], esp 
005dbd89  sub esp, 0x6c 
005dbd8c  push ebx 
005dbd8d  push esi 
005dbd8e  mov esi, dword ptr [ebp + 8] 
005dbd91  push edi 
005dbd92  mov eax, esi 
005dbd94  and esi, 0xfffffffe 
005dbd97  mov ecx, dword ptr [esi] 
005dbd99  mov dword ptr [ebp - 0xc], esp 
005dbd9c  and eax, 1 
005dbd9f  mov dword ptr [ebp - 8], 0x4022c8 
005dbda6  push esi 
005dbda7  mov dword ptr [ebp - 4], eax 
005dbdaa  mov dword ptr [ebp + 8], esi 
005dbdad  call dword ptr [ecx + 4] 
005dbdb0  xor edi, edi 
005dbdb2  push 0x5e017c 
005dbdb7  lea edx, [ebp - 0x5c] 
005dbdba  mov dword ptr [ebp - 0x5c], edi 
005dbdbd  push edx 
005dbdbe  mov dword ptr [ebp - 0x18], edi 
005dbdc1  mov dword ptr [ebp - 0x1c], edi 
005dbdc4  mov dword ptr [ebp - 0x20], edi 
005dbdc7  mov dword ptr [ebp - 0x24], edi 
005dbdca  mov dword ptr [ebp - 0x28], edi 
005dbdcd  mov dword ptr [ebp - 0x2c], edi 
005dbdd0  mov dword ptr [ebp - 0x3c], edi 
005dbdd3  mov dword ptr [ebp - 0x4c], edi 
005dbdd6  mov dword ptr [ebp - 0x54], 1 
005dbddd  mov dword ptr [ebp - 0x5c], 0x8002 
005dbde4  call dword ptr [0x5ea49c] __vbaVarTstNe
005dbdea  test ax, ax 
005dbded  je 0x5dbef2 
005dbdf3  mov eax, dword ptr [esi] 
005dbdf5  push esi 
005dbdf6  call dword ptr [eax + 0x31c] 
005dbdfc  mov edi, dword ptr [0x5ea358] 
005dbe02  push eax 
005dbe03  lea ecx, [ebp - 0x2c] 
005dbe06  push ecx 
005dbe07  call edi 
005dbe09  mov edx, dword ptr [esi] 
005dbe0b  push 0x40c928 
005dbe10  push 0 
005dbe12  push 4 
005dbe14  push esi 
005dbe15  mov ebx, eax 
005dbe17  call dword ptr [edx + 0x320] 
005dbe1d  push eax 
005dbe1e  lea eax, [ebp - 0x18] 
005dbe21  push eax 
005dbe22  call edi 
005dbe24  push eax 
005dbe25  lea ecx, [ebp - 0x3c] 
005dbe28  push ecx 
005dbe29  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005dbe2f  add esp, 0x10 
005dbe32  push eax 
005dbe33  call dword ptr [0x5ea3d4] __vbaCastObjVar
005dbe39  push eax 
005dbe3a  lea edx, [ebp - 0x1c] 
005dbe3d  push edx 
005dbe3e  call edi 
005dbe40  lea ecx, [ebp - 0x20] 
005dbe43  push ecx 
005dbe44  lea edx, [ebp - 0x4c] 
005dbe47  mov esi, eax 
005dbe49  push edx 
005dbe4a  mov dword ptr [ebp - 0x44], 0xf 
005dbe51  mov dword ptr [ebp - 0x4c], 2 
005dbe58  mov eax, dword ptr [esi] 
005dbe5a  push esi 
005dbe5b  call dword ptr [eax + 0x24] 
005dbe5e  test eax, eax 
005dbe60  jge 0x5dbe71 
005dbe62  push 0x24 
005dbe64  push 0x40c928 
005dbe69  push esi 
005dbe6a  push eax 
005dbe6b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dbe71  mov eax, dword ptr [ebp - 0x20] 
005dbe74  mov ecx, dword ptr [eax] 
005dbe76  lea edx, [ebp - 0x24] 
005dbe79  push edx 
005dbe7a  push eax 
005dbe7b  mov esi, eax 
005dbe7d  call dword ptr [ecx + 0x34] 
005dbe80  test eax, eax 
005dbe82  jge 0x5dbe93 
005dbe84  push 0x34 
005dbe86  push 0x40c970 
005dbe8b  push esi 
005dbe8c  push eax 
005dbe8d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dbe93  mov eax, dword ptr [ebp - 0x24] 
005dbe96  push eax 
005dbe97  lea eax, [ebp - 0x28] 
005dbe9a  mov dword ptr [ebp - 0x24], 0 
005dbea1  mov esi, dword ptr [ebx] 
005dbea3  push eax 
005dbea4  call edi 
005dbea6  push eax 
005dbea7  push ebx 
005dbea8  call dword ptr [esi + 0x5c] 
005dbeab  test eax, eax 
005dbead  jge 0x5dbebe 
005dbeaf  push 0x5c 
005dbeb1  push 0x40c980 
005dbeb6  push ebx 
005dbeb7  push eax 
005dbeb8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dbebe  lea ecx, [ebp - 0x2c] 
005dbec1  push ecx 
005dbec2  lea edx, [ebp - 0x28] 
005dbec5  push edx 
005dbec6  lea eax, [ebp - 0x20] 
005dbec9  push eax 
005dbeca  lea ecx, [ebp - 0x1c] 
005dbecd  push ecx 
005dbece  lea edx, [ebp - 0x18] 
005dbed1  push edx 
005dbed2  push 5 
005dbed4  call dword ptr [0x5ea300] __vbaFreeObjList
005dbeda  add esp, 0x18 
005dbedd  lea eax, [ebp - 0x4c] 
005dbee0  push eax 
005dbee1  lea ecx, [ebp - 0x3c] 
005dbee4  push ecx 
005dbee5  push 2 
005dbee7  call dword ptr [0x5ea2f0] __vbaFreeVarList
005dbeed  add esp, 0xc 
005dbef0  xor edi, edi 
005dbef2  mov dword ptr [ebp - 4], edi 
005dbef5  push 0x5dbf34 
005dbefa  jmp 0x5dbf33 
005dbefc  lea edx, [ebp - 0x2c] 
005dbeff  push edx 
005dbf00  lea eax, [ebp - 0x28] 
005dbf03  push eax 
005dbf04  lea ecx, [ebp - 0x24] 
005dbf07  push ecx 
005dbf08  lea edx, [ebp - 0x20] 
005dbf0b  push edx 
005dbf0c  lea eax, [ebp - 0x1c] 
005dbf0f  push eax 
005dbf10  lea ecx, [ebp - 0x18] 
005dbf13  push ecx 
005dbf14  push 6 
005dbf16  call dword ptr [0x5ea300] __vbaFreeObjList
005dbf1c  add esp, 0x1c 
005dbf1f  lea edx, [ebp - 0x4c] 
005dbf22  push edx 
005dbf23  lea eax, [ebp - 0x3c] 
005dbf26  push eax 
005dbf27  push 2 
005dbf29  call dword ptr [0x5ea2f0] __vbaFreeVarList
005dbf2f  add esp, 0xc 
005dbf32  ret  
005dbf33  ret  
005dbf34  mov eax, dword ptr [ebp + 8] 
005dbf37  mov ecx, dword ptr [eax] 
005dbf39  push eax 
005dbf3a  call dword ptr [ecx + 8] 
005dbf3d  mov ecx, dword ptr [ebp - 0x14] 
005dbf40  mov eax, dword ptr [ebp - 4] 
005dbf43  pop edi 
005dbf44  pop esi 
005dbf45  mov dword ptr fs:[0], ecx 
005dbf4c  pop ebx 
005dbf4d  mov esp, ebp 
005dbf4f  pop ebp 
005dbf50  ret 0x14 
005dbf53  nop  
005dbf54  nop  
005dbf55  nop  
005dbf56  nop  
005dbf57  nop  
005dbf58  nop  
005dbf59  nop  
005dbf5a  nop  
005dbf5b  nop  
005dbf5c  nop  
005dbf5d  nop  
005dbf5e  nop  
005dbf5f  nop  
