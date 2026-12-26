0058c9e0  push ebp 
0058c9e1  mov ebp, esp 
0058c9e3  sub esp, 8 
0058c9e6  push 0x402376 
0058c9eb  mov eax, dword ptr fs:[0] 
0058c9f1  push eax 
0058c9f2  mov dword ptr fs:[0], esp 
0058c9f9  sub esp, 0x7c 
0058c9fc  mov eax, dword ptr [0x5e05d8] 
0058ca01  push ebx 
0058ca02  push esi 
0058ca03  push edi 
0058ca04  xor edi, edi 
0058ca06  cmp eax, edi 
0058ca08  mov dword ptr [ebp - 8], esp 
0058ca0b  mov dword ptr [ebp - 4], 0x401890 
0058ca12  mov dword ptr [ebp - 0x14], edi 
0058ca15  mov dword ptr [ebp - 0x18], edi 
0058ca18  mov dword ptr [ebp - 0x1c], edi 
0058ca1b  mov dword ptr [ebp - 0x20], edi 
0058ca1e  mov dword ptr [ebp - 0x24], edi 
0058ca21  mov dword ptr [ebp - 0x28], edi 
0058ca24  mov dword ptr [ebp - 0x38], edi 
0058ca27  mov dword ptr [ebp - 0x48], edi 
0058ca2a  mov dword ptr [ebp - 0x6c], edi 
0058ca2d  jne 0x58ca48 
0058ca2f  mov ebx, dword ptr [0x5ea460] 
0058ca35  push 0x5e05d8 
0058ca3a  push 0x403f60 
0058ca3f  call ebx 
0058ca41  mov eax, dword ptr [0x5e05d8] 
0058ca46  jmp 0x58ca4e 
0058ca48  mov ebx, dword ptr [0x5ea460] 
0058ca4e  mov ecx, dword ptr [eax] 
0058ca50  push eax 
0058ca51  call dword ptr [ecx + 0x304] 
0058ca57  push eax 
0058ca58  lea edx, [ebp - 0x14] 
0058ca5b  push edx 
0058ca5c  call dword ptr [0x5ea358] __vbaObjSet
0058ca62  mov esi, eax 
0058ca64  mov eax, dword ptr [esi] 
0058ca66  push -1 
0058ca68  push esi 
0058ca69  call dword ptr [eax + 0x94] 
0058ca6f  cmp eax, edi 
0058ca71  jge 0x58ca85 
0058ca73  push 0x94 
0058ca78  push 0x40d8e0 
0058ca7d  push esi 
0058ca7e  push eax 
0058ca7f  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058ca85  lea ecx, [ebp - 0x14] 
0058ca88  call dword ptr [0x5ea514] __vbaFreeObj
0058ca8e  cmp dword ptr [0x5e0574], edi 
0058ca94  jne 0x58caa2 
0058ca96  push 0x5e0574 
0058ca9b  push 0x402f1c 
0058caa0  call ebx 
0058caa2  mov esi, dword ptr [0x5e0574] 
0058caa8  mov edx, 0x5e0428 
0058caad  lea ecx, [ebp - 0x38] 
0058cab0  call dword ptr [0x5ea4d0] __vbaVarCopy
0058cab6  mov ecx, dword ptr [esi] 
0058cab8  lea edx, [ebp - 0x38] 
0058cabb  push edx 
0058cabc  push esi 
0058cabd  call dword ptr [ecx + 0x6fc] 
0058cac3  cmp eax, edi 
0058cac5  jge 0x58cad9 
0058cac7  push 0x6fc 
0058cacc  push 0x40cbb8 
0058cad1  push esi 
0058cad2  push eax 
0058cad3  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058cad9  lea ecx, [ebp - 0x38] 
0058cadc  call dword ptr [0x5ea2d8] __vbaFreeVar
0058cae2  cmp dword ptr [0x5e05b0], edi 
0058cae8  jne 0x58caf6 
0058caea  push 0x5e05b0 
0058caef  push 0x40802c 
0058caf4  call ebx 
0058caf6  mov esi, dword ptr [0x5e05b0] 
0058cafc  mov edi, dword ptr [esi] 
0058cafe  sub esp, 0x10 
0058cb01  mov ebx, esp 
0058cb03  mov ecx, 0xa 
0058cb08  mov dword ptr [ebx], ecx 
0058cb0a  mov dword ptr [ebp - 0x58], ecx 
0058cb0d  mov ecx, dword ptr [ebp - 0x64] 
0058cb10  mov dword ptr [ebx + 4], ecx 
0058cb13  mov eax, 0x80020004 
0058cb18  mov dword ptr [ebx + 8], eax 
0058cb1b  mov edx, eax 
0058cb1d  mov eax, dword ptr [ebp - 0x5c] 
0058cb20  mov dword ptr [ebx + 0xc], eax 
0058cb23  mov eax, dword ptr [ebp - 0x58] 
0058cb26  sub esp, 0x10 
0058cb29  mov ecx, esp 
0058cb2b  mov dword ptr [ecx], eax 
0058cb2d  mov eax, dword ptr [ebp - 0x54] 
0058cb30  mov dword ptr [ecx + 4], eax 
0058cb33  mov dword ptr [ecx + 8], edx 
0058cb36  mov edx, dword ptr [ebp - 0x4c] 
0058cb39  push esi 
0058cb3a  mov dword ptr [ecx + 0xc], edx 
0058cb3d  call dword ptr [edi + 0x2b0] 
0058cb43  test eax, eax 
0058cb45  jge 0x58cb59 
0058cb47  push 0x2b0 
0058cb4c  push 0x40d1d0 
0058cb51  push esi 
0058cb52  push eax 
0058cb53  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058cb59  mov esi, dword ptr [ebp + 8] 
0058cb5c  mov eax, dword ptr [esi] 
0058cb5e  push esi 
0058cb5f  call dword ptr [eax + 0x32c] 
0058cb65  mov edi, dword ptr [0x5ea358] 
0058cb6b  push eax 
0058cb6c  lea ecx, [ebp - 0x28] 
0058cb6f  push ecx 
0058cb70  call edi 
0058cb72  mov edx, dword ptr [esi] 
0058cb74  push 0x40c928 
0058cb79  push 0 
0058cb7b  push 4 
0058cb7d  push esi 
0058cb7e  mov ebx, eax 
0058cb80  call dword ptr [edx + 0x340] 
0058cb86  push eax 
0058cb87  lea eax, [ebp - 0x14] 
0058cb8a  push eax 
0058cb8b  call edi 
0058cb8d  push eax 
0058cb8e  lea ecx, [ebp - 0x38] 
0058cb91  push ecx 
0058cb92  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058cb98  add esp, 0x10 
0058cb9b  push eax 
0058cb9c  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058cba2  push eax 
0058cba3  lea edx, [ebp - 0x18] 
0058cba6  push edx 
0058cba7  call edi 
0058cba9  lea ecx, [ebp - 0x1c] 
0058cbac  push ecx 
0058cbad  lea edx, [ebp - 0x48] 
0058cbb0  mov esi, eax 
0058cbb2  push edx 
0058cbb3  mov dword ptr [ebp - 0x40], 3 
0058cbba  mov dword ptr [ebp - 0x48], 2 
0058cbc1  mov eax, dword ptr [esi] 
0058cbc3  push esi 
0058cbc4  call dword ptr [eax + 0x24] 
0058cbc7  test eax, eax 
0058cbc9  jge 0x58cbda 
0058cbcb  push 0x24 
0058cbcd  push 0x40c928 
0058cbd2  push esi 
0058cbd3  push eax 
0058cbd4  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058cbda  mov eax, dword ptr [ebp - 0x1c] 
0058cbdd  mov ecx, dword ptr [eax] 
0058cbdf  lea edx, [ebp - 0x20] 
0058cbe2  push edx 
0058cbe3  push eax 
0058cbe4  mov esi, eax 
0058cbe6  call dword ptr [ecx + 0x34] 
0058cbe9  test eax, eax 
0058cbeb  jge 0x58cbfc 
0058cbed  push 0x34 
0058cbef  push 0x40c970 
0058cbf4  push esi 
0058cbf5  push eax 
0058cbf6  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058cbfc  mov eax, dword ptr [ebp - 0x20] 
0058cbff  push eax 
0058cc00  lea eax, [ebp - 0x24] 
0058cc03  mov dword ptr [ebp - 0x20], 0 
0058cc0a  mov esi, dword ptr [ebx] 
0058cc0c  push eax 
0058cc0d  call edi 
0058cc0f  push eax 
0058cc10  push ebx 
0058cc11  call dword ptr [esi + 0x5c] 
0058cc14  test eax, eax 
0058cc16  jge 0x58cc27 
0058cc18  push 0x5c 
0058cc1a  push 0x40c980 
0058cc1f  push ebx 
0058cc20  push eax 
0058cc21  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058cc27  lea ecx, [ebp - 0x28] 
0058cc2a  push ecx 
0058cc2b  lea edx, [ebp - 0x24] 
0058cc2e  push edx 
0058cc2f  lea eax, [ebp - 0x1c] 
0058cc32  push eax 
0058cc33  lea ecx, [ebp - 0x18] 
0058cc36  push ecx 
0058cc37  lea edx, [ebp - 0x14] 
0058cc3a  push edx 
0058cc3b  push 5 
0058cc3d  call dword ptr [0x5ea300] __vbaFreeObjList
0058cc43  add esp, 0x18 
0058cc46  lea eax, [ebp - 0x48] 
0058cc49  push eax 
0058cc4a  lea ecx, [ebp - 0x38] 
0058cc4d  push ecx 
0058cc4e  push 2 
0058cc50  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058cc56  mov eax, dword ptr [0x5e07fc] 
0058cc5b  add esp, 0xc 
0058cc5e  test eax, eax 
0058cc60  jne 0x58cc72 
0058cc62  push 0x5e07fc 
0058cc67  push 0x4074c4 
0058cc6c  call dword ptr [0x5ea460] __vbaNew2
0058cc72  mov esi, dword ptr [0x5e07fc] 
0058cc78  mov edx, dword ptr [esi] 
0058cc7a  xor ebx, ebx 
0058cc7c  push ebx 
0058cc7d  push esi 
0058cc7e  call dword ptr [edx + 0x1bc] 
0058cc84  cmp eax, ebx 
0058cc86  jge 0x58cc9a 
0058cc88  push 0x1bc 
0058cc8d  push 0x40f668 
0058cc92  push esi 
0058cc93  push eax 
0058cc94  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058cc9a  lea eax, [ebp - 0x6c] 
0058cc9d  push eax 
0058cc9e  mov dword ptr [ebp - 0x6c], ebx 
0058cca1  call 0x5b20f0 
0058cca6  cmp dword ptr [0x5e07fc], ebx 
0058ccac  jne 0x58ccbe 
0058ccae  push 0x5e07fc 
0058ccb3  push 0x4074c4 
0058ccb8  call dword ptr [0x5ea460] __vbaNew2
0058ccbe  mov esi, dword ptr [0x5e07fc] 
0058ccc4  mov ecx, dword ptr [esi] 
0058ccc6  push ebx 
0058ccc7  push esi 
0058ccc8  call dword ptr [ecx + 0x94] 
0058ccce  cmp eax, ebx 
0058ccd0  jge 0x58cce4 
0058ccd2  push 0x94 
0058ccd7  push 0x40f668 
0058ccdc  push esi 
0058ccdd  push eax 
0058ccde  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058cce4  mov eax, dword ptr [0x5e0588] 
0058cce9  test eax, eax 
0058cceb  mov esi, 0xc 
0058ccf0  mov edi, 2 
0058ccf5  jne 0x58cd0c 
0058ccf7  push 0x5e0588 
0058ccfc  push 0x4090f8 
0058cd01  call dword ptr [0x5ea460] __vbaNew2
0058cd07  mov eax, dword ptr [0x5e0588] 
0058cd0c  mov ecx, dword ptr [ebp - 0x54] 
0058cd0f  sub esp, 0x10 
0058cd12  mov edx, esp 
0058cd14  mov dword ptr [edx], edi 
0058cd16  mov dword ptr [edx + 4], ecx 
0058cd19  mov ecx, dword ptr [ebp - 0x4c] 
0058cd1c  mov dword ptr [edx + 8], esi 
0058cd1f  mov dword ptr [edx + 0xc], ecx 
0058cd22  sub esp, 0x10 
0058cd25  mov edx, esp 
0058cd27  mov ecx, 2 
0058cd2c  mov dword ptr [edx], ecx 
0058cd2e  mov ecx, dword ptr [ebp - 0x64] 
0058cd31  mov dword ptr [edx + 4], ecx 
0058cd34  mov ecx, dword ptr [ebp - 0x5c] 
0058cd37  push 2 
0058cd39  mov dword ptr [edx + 8], ebx 
0058cd3c  push 5 
0058cd3e  mov dword ptr [edx + 0xc], ecx 
0058cd41  mov edx, dword ptr [eax] 
0058cd43  push eax 
0058cd44  call dword ptr [edx + 0x34c] 
0058cd4a  push eax 
0058cd4b  lea eax, [ebp - 0x14] 
0058cd4e  push eax 
0058cd4f  call dword ptr [0x5ea358] __vbaObjSet
0058cd55  push eax 
0058cd56  call dword ptr [0x5ea2e4] __vbaLateIdCall
0058cd5c  add esp, 0x2c 
0058cd5f  lea ecx, [ebp - 0x14] 
0058cd62  call dword ptr [0x5ea514] __vbaFreeObj
0058cd68  push 0x58cda7 
0058cd6d  jmp 0x58cda6 
0058cd6f  lea ecx, [ebp - 0x28] 
0058cd72  push ecx 
0058cd73  lea edx, [ebp - 0x24] 
0058cd76  push edx 
0058cd77  lea eax, [ebp - 0x20] 
0058cd7a  push eax 
0058cd7b  lea ecx, [ebp - 0x1c] 
0058cd7e  push ecx 
0058cd7f  lea edx, [ebp - 0x18] 
0058cd82  push edx 
0058cd83  lea eax, [ebp - 0x14] 
0058cd86  push eax 
0058cd87  push 6 
0058cd89  call dword ptr [0x5ea300] __vbaFreeObjList
0058cd8f  add esp, 0x1c 
0058cd92  lea ecx, [ebp - 0x48] 
0058cd95  push ecx 
0058cd96  lea edx, [ebp - 0x38] 
0058cd99  push edx 
0058cd9a  push 2 
0058cd9c  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058cda2  add esp, 0xc 
0058cda5  ret  
0058cda6  ret  
0058cda7  mov ecx, dword ptr [ebp - 0x10] 
0058cdaa  pop edi 
0058cdab  pop esi 
0058cdac  xor eax, eax 
0058cdae  mov dword ptr fs:[0], ecx 
0058cdb5  pop ebx 
0058cdb6  mov esp, ebp 
0058cdb8  pop ebp 
0058cdb9  ret 4 
0058cdbc  nop  
0058cdbd  nop  
0058cdbe  nop  
0058cdbf  nop  
