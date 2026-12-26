0057cd70  push ebp 
0057cd71  mov ebp, esp 
0057cd73  sub esp, 0xc 
0057cd76  push 0x402376 
0057cd7b  mov eax, dword ptr fs:[0] 
0057cd81  push eax 
0057cd82  mov dword ptr fs:[0], esp 
0057cd89  sub esp, 0x7c 
0057cd8c  push ebx 
0057cd8d  push esi 
0057cd8e  mov esi, dword ptr [ebp + 8] 
0057cd91  push edi 
0057cd92  mov eax, esi 
0057cd94  and esi, 0xfffffffe 
0057cd97  mov ecx, dword ptr [esi] 
0057cd99  mov dword ptr [ebp - 0xc], esp 
0057cd9c  and eax, 1 
0057cd9f  mov dword ptr [ebp - 8], 0x4016d0 
0057cda6  push esi 
0057cda7  mov dword ptr [ebp - 4], eax 
0057cdaa  mov dword ptr [ebp + 8], esi 
0057cdad  call dword ptr [ecx + 4] 
0057cdb0  xor edi, edi 
0057cdb2  push 0x5e017c 
0057cdb7  lea edx, [ebp - 0x60] 
0057cdba  mov dword ptr [ebp - 0x60], edi 
0057cdbd  push edx 
0057cdbe  mov dword ptr [ebp - 0x18], edi 
0057cdc1  mov dword ptr [ebp - 0x1c], edi 
0057cdc4  mov dword ptr [ebp - 0x20], edi 
0057cdc7  mov dword ptr [ebp - 0x24], edi 
0057cdca  mov dword ptr [ebp - 0x28], edi 
0057cdcd  mov dword ptr [ebp - 0x2c], edi 
0057cdd0  mov dword ptr [ebp - 0x30], edi 
0057cdd3  mov dword ptr [ebp - 0x40], edi 
0057cdd6  mov dword ptr [ebp - 0x50], edi 
0057cdd9  mov dword ptr [ebp - 0x58], 1 
0057cde0  mov dword ptr [ebp - 0x60], 0x8002 
0057cde7  call dword ptr [0x5ea49c] __vbaVarTstNe
0057cded  test ax, ax 
0057cdf0  je 0x57d06c 
0057cdf6  mov eax, dword ptr [ebp + 0xc] 
0057cdf9  mov ax, word ptr [eax] 
0057cdfc  xor ecx, ecx 
0057cdfe  cmp ax, 2 
0057ce02  setne cl 
0057ce05  xor edx, edx 
0057ce07  cmp ax, 3 
0057ce0b  setne dl 
0057ce0e  test edx, ecx 
0057ce10  jne 0x57d06c 
0057ce16  cmp word ptr [esi + 0xd2], di 
0057ce1d  jne 0x57cf47 
0057ce23  mov eax, dword ptr [esi] 
0057ce25  push esi 
0057ce26  call dword ptr [eax + 0x30c] 
0057ce2c  mov ebx, dword ptr [0x5ea358] 
0057ce32  push eax 
0057ce33  lea ecx, [ebp - 0x28] 
0057ce36  push ecx 
0057ce37  call ebx 
0057ce39  mov ecx, dword ptr [ebp + 0xc] 
0057ce3c  mov edi, eax 
0057ce3e  mov edx, dword ptr [edi] 
0057ce40  lea eax, [ebp - 0x2c] 
0057ce43  push eax 
0057ce44  xor eax, eax 
0057ce46  mov ax, word ptr [ecx] 
0057ce49  push eax 
0057ce4a  push edi 
0057ce4b  call dword ptr [edx + 0x40] 
0057ce4e  test eax, eax 
0057ce50  jge 0x57ce61 
0057ce52  push 0x40 
0057ce54  push 0x40dadc 
0057ce59  push edi 
0057ce5a  push eax 
0057ce5b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057ce61  mov ecx, dword ptr [esi] 
0057ce63  mov edi, dword ptr [ebp - 0x2c] 
0057ce66  push 0x40c928 
0057ce6b  push 0 
0057ce6d  push 4 
0057ce6f  push esi 
0057ce70  call dword ptr [ecx + 0x340] 
0057ce76  push eax 
0057ce77  lea edx, [ebp - 0x18] 
0057ce7a  push edx 
0057ce7b  call ebx 
0057ce7d  push eax 
0057ce7e  lea eax, [ebp - 0x40] 
0057ce81  push eax 
0057ce82  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057ce88  add esp, 0x10 
0057ce8b  push eax 
0057ce8c  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057ce92  push eax 
0057ce93  lea ecx, [ebp - 0x1c] 
0057ce96  push ecx 
0057ce97  call ebx 
0057ce99  mov esi, eax 
0057ce9b  lea eax, [ebp - 0x20] 
0057ce9e  push eax 
0057ce9f  lea ecx, [ebp - 0x50] 
0057cea2  push ecx 
0057cea3  mov dword ptr [ebp - 0x48], 5 
0057ceaa  mov dword ptr [ebp - 0x50], 2 
0057ceb1  mov edx, dword ptr [esi] 
0057ceb3  push esi 
0057ceb4  call dword ptr [edx + 0x24] 
0057ceb7  test eax, eax 
0057ceb9  jge 0x57ceca 
0057cebb  push 0x24 
0057cebd  push 0x40c928 
0057cec2  push esi 
0057cec3  push eax 
0057cec4  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057ceca  mov eax, dword ptr [ebp - 0x20] 
0057cecd  mov edx, dword ptr [eax] 
0057cecf  lea ecx, [ebp - 0x24] 
0057ced2  push ecx 
0057ced3  push eax 
0057ced4  mov esi, eax 
0057ced6  call dword ptr [edx + 0x34] 
0057ced9  test eax, eax 
0057cedb  jge 0x57ceec 
0057cedd  push 0x34 
0057cedf  push 0x40c970 
0057cee4  push esi 
0057cee5  push eax 
0057cee6  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057ceec  mov eax, dword ptr [ebp - 0x24] 
0057ceef  push eax 
0057cef0  lea edx, [ebp - 0x30] 
0057cef3  mov dword ptr [ebp - 0x24], 0 
0057cefa  mov esi, dword ptr [edi] 
0057cefc  push edx 
0057cefd  call ebx 
0057ceff  push eax 
0057cf00  push edi 
0057cf01  call dword ptr [esi + 0x5c] 
0057cf04  test eax, eax 
0057cf06  jge 0x57cf17 
0057cf08  push 0x5c 
0057cf0a  push 0x40c980 
0057cf0f  push edi 
0057cf10  push eax 
0057cf11  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057cf17  lea eax, [ebp - 0x2c] 
0057cf1a  push eax 
0057cf1b  lea ecx, [ebp - 0x30] 
0057cf1e  push ecx 
0057cf1f  lea edx, [ebp - 0x28] 
0057cf22  push edx 
0057cf23  lea eax, [ebp - 0x20] 
0057cf26  push eax 
0057cf27  lea ecx, [ebp - 0x1c] 
0057cf2a  push ecx 
0057cf2b  lea edx, [ebp - 0x18] 
0057cf2e  push edx 
0057cf2f  push 6 
0057cf31  call dword ptr [0x5ea300] __vbaFreeObjList
0057cf37  add esp, 0x1c 
0057cf3a  lea eax, [ebp - 0x50] 
0057cf3d  push eax 
0057cf3e  lea ecx, [ebp - 0x40] 
0057cf41  push ecx 
0057cf42  jmp 0x57d05f 
0057cf47  mov edx, dword ptr [esi] 
0057cf49  push esi 
0057cf4a  call dword ptr [edx + 0x30c] 
0057cf50  mov edi, dword ptr [0x5ea358] 
0057cf56  push eax 
0057cf57  lea eax, [ebp - 0x28] 
0057cf5a  push eax 
0057cf5b  call edi 
0057cf5d  lea edx, [ebp - 0x2c] 
0057cf60  push edx 
0057cf61  mov ebx, eax 
0057cf63  mov ecx, dword ptr [ebx] 
0057cf65  push 2 
0057cf67  push ebx 
0057cf68  call dword ptr [ecx + 0x40] 
0057cf6b  test eax, eax 
0057cf6d  jge 0x57cf7e 
0057cf6f  push 0x40 
0057cf71  push 0x40dadc 
0057cf76  push ebx 
0057cf77  push eax 
0057cf78  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057cf7e  mov eax, dword ptr [esi] 
0057cf80  mov ebx, dword ptr [ebp - 0x2c] 
0057cf83  push 0x40c928 
0057cf88  push 0 
0057cf8a  push 4 
0057cf8c  push esi 
0057cf8d  call dword ptr [eax + 0x340] 
0057cf93  push eax 
0057cf94  lea ecx, [ebp - 0x18] 
0057cf97  push ecx 
0057cf98  call edi 
0057cf9a  push eax 
0057cf9b  lea edx, [ebp - 0x40] 
0057cf9e  push edx 
0057cf9f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057cfa5  add esp, 0x10 
0057cfa8  push eax 
0057cfa9  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057cfaf  push eax 
0057cfb0  lea eax, [ebp - 0x1c] 
0057cfb3  push eax 
0057cfb4  call edi 
0057cfb6  mov esi, eax 
0057cfb8  lea edx, [ebp - 0x20] 
0057cfbb  push edx 
0057cfbc  lea eax, [ebp - 0x50] 
0057cfbf  push eax 
0057cfc0  mov dword ptr [ebp - 0x48], 3 
0057cfc7  mov dword ptr [ebp - 0x50], 2 
0057cfce  mov ecx, dword ptr [esi] 
0057cfd0  push esi 
0057cfd1  call dword ptr [ecx + 0x24] 
0057cfd4  test eax, eax 
0057cfd6  jge 0x57cfe7 
0057cfd8  push 0x24 
0057cfda  push 0x40c928 
0057cfdf  push esi 
0057cfe0  push eax 
0057cfe1  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057cfe7  mov eax, dword ptr [ebp - 0x20] 
0057cfea  mov ecx, dword ptr [eax] 
0057cfec  lea edx, [ebp - 0x24] 
0057cfef  push edx 
0057cff0  push eax 
0057cff1  mov esi, eax 
0057cff3  call dword ptr [ecx + 0x34] 
0057cff6  test eax, eax 
0057cff8  jge 0x57d009 
0057cffa  push 0x34 
0057cffc  push 0x40c970 
0057d001  push esi 
0057d002  push eax 
0057d003  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057d009  mov eax, dword ptr [ebp - 0x24] 
0057d00c  push eax 
0057d00d  lea eax, [ebp - 0x30] 
0057d010  mov dword ptr [ebp - 0x24], 0 
0057d017  mov esi, dword ptr [ebx] 
0057d019  push eax 
0057d01a  call edi 
0057d01c  push eax 
0057d01d  push ebx 
0057d01e  call dword ptr [esi + 0x5c] 
0057d021  test eax, eax 
0057d023  jge 0x57d034 
0057d025  push 0x5c 
0057d027  push 0x40c980 
0057d02c  push ebx 
0057d02d  push eax 
0057d02e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057d034  lea ecx, [ebp - 0x2c] 
0057d037  push ecx 
0057d038  lea edx, [ebp - 0x30] 
0057d03b  push edx 
0057d03c  lea eax, [ebp - 0x28] 
0057d03f  push eax 
0057d040  lea ecx, [ebp - 0x20] 
0057d043  push ecx 
0057d044  lea edx, [ebp - 0x1c] 
0057d047  push edx 
0057d048  lea eax, [ebp - 0x18] 
0057d04b  push eax 
0057d04c  push 6 
0057d04e  call dword ptr [0x5ea300] __vbaFreeObjList
0057d054  add esp, 0x1c 
0057d057  lea ecx, [ebp - 0x50] 
0057d05a  push ecx 
0057d05b  lea edx, [ebp - 0x40] 
0057d05e  push edx 
0057d05f  push 2 
0057d061  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057d067  add esp, 0xc 
0057d06a  xor edi, edi 
0057d06c  mov dword ptr [ebp - 4], edi 
0057d06f  push 0x57d0b2 
0057d074  jmp 0x57d0b1 
0057d076  lea eax, [ebp - 0x30] 
0057d079  push eax 
0057d07a  lea ecx, [ebp - 0x2c] 
0057d07d  push ecx 
0057d07e  lea edx, [ebp - 0x28] 
0057d081  push edx 
0057d082  lea eax, [ebp - 0x24] 
0057d085  push eax 
0057d086  lea ecx, [ebp - 0x20] 
0057d089  push ecx 
0057d08a  lea edx, [ebp - 0x1c] 
0057d08d  push edx 
0057d08e  lea eax, [ebp - 0x18] 
0057d091  push eax 
0057d092  push 7 
0057d094  call dword ptr [0x5ea300] __vbaFreeObjList
0057d09a  add esp, 0x20 
0057d09d  lea ecx, [ebp - 0x50] 
0057d0a0  push ecx 
0057d0a1  lea edx, [ebp - 0x40] 
0057d0a4  push edx 
0057d0a5  push 2 
0057d0a7  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057d0ad  add esp, 0xc 
0057d0b0  ret  
0057d0b1  ret  
0057d0b2  mov eax, dword ptr [ebp + 8] 
0057d0b5  mov ecx, dword ptr [eax] 
0057d0b7  push eax 
0057d0b8  call dword ptr [ecx + 8] 
0057d0bb  mov ecx, dword ptr [ebp - 0x14] 
0057d0be  mov eax, dword ptr [ebp - 4] 
0057d0c1  pop edi 
0057d0c2  pop esi 
0057d0c3  mov dword ptr fs:[0], ecx 
0057d0ca  pop ebx 
0057d0cb  mov esp, ebp 
0057d0cd  pop ebp 
0057d0ce  ret 0x18 
0057d0d1  nop  
0057d0d2  nop  
0057d0d3  nop  
0057d0d4  nop  
0057d0d5  nop  
0057d0d6  nop  
0057d0d7  nop  
0057d0d8  nop  
0057d0d9  nop  
0057d0da  nop  
0057d0db  nop  
0057d0dc  nop  
0057d0dd  nop  
0057d0de  nop  
0057d0df  nop  
