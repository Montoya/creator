0057ca00  push ebp 
0057ca01  mov ebp, esp 
0057ca03  sub esp, 0xc 
0057ca06  push 0x402376 
0057ca0b  mov eax, dword ptr fs:[0] 
0057ca11  push eax 
0057ca12  mov dword ptr fs:[0], esp 
0057ca19  sub esp, 0x7c 
0057ca1c  push ebx 
0057ca1d  push esi 
0057ca1e  mov esi, dword ptr [ebp + 8] 
0057ca21  push edi 
0057ca22  mov eax, esi 
0057ca24  and esi, 0xfffffffe 
0057ca27  mov ecx, dword ptr [esi] 
0057ca29  mov dword ptr [ebp - 0xc], esp 
0057ca2c  and eax, 1 
0057ca2f  mov dword ptr [ebp - 8], 0x4016c0 
0057ca36  push esi 
0057ca37  mov dword ptr [ebp - 4], eax 
0057ca3a  mov dword ptr [ebp + 8], esi 
0057ca3d  call dword ptr [ecx + 4] 
0057ca40  xor edi, edi 
0057ca42  push 0x5e017c 
0057ca47  lea edx, [ebp - 0x60] 
0057ca4a  mov dword ptr [ebp - 0x60], edi 
0057ca4d  push edx 
0057ca4e  mov dword ptr [ebp - 0x18], edi 
0057ca51  mov dword ptr [ebp - 0x1c], edi 
0057ca54  mov dword ptr [ebp - 0x20], edi 
0057ca57  mov dword ptr [ebp - 0x24], edi 
0057ca5a  mov dword ptr [ebp - 0x28], edi 
0057ca5d  mov dword ptr [ebp - 0x2c], edi 
0057ca60  mov dword ptr [ebp - 0x30], edi 
0057ca63  mov dword ptr [ebp - 0x40], edi 
0057ca66  mov dword ptr [ebp - 0x50], edi 
0057ca69  mov dword ptr [ebp - 0x58], 1 
0057ca70  mov dword ptr [ebp - 0x60], 0x8002 
0057ca77  call dword ptr [0x5ea49c] __vbaVarTstNe
0057ca7d  test ax, ax 
0057ca80  je 0x57ccfc 
0057ca86  mov eax, dword ptr [ebp + 0xc] 
0057ca89  mov ax, word ptr [eax] 
0057ca8c  xor ecx, ecx 
0057ca8e  cmp ax, 2 
0057ca92  setne cl 
0057ca95  xor edx, edx 
0057ca97  cmp ax, 3 
0057ca9b  setne dl 
0057ca9e  test edx, ecx 
0057caa0  jne 0x57ccfc 
0057caa6  cmp word ptr [esi + 0xd2], di 
0057caad  jne 0x57cbd7 
0057cab3  mov eax, dword ptr [esi] 
0057cab5  push esi 
0057cab6  call dword ptr [eax + 0x30c] 
0057cabc  mov edi, dword ptr [0x5ea358] 
0057cac2  push eax 
0057cac3  lea ecx, [ebp - 0x28] 
0057cac6  push ecx 
0057cac7  call edi 
0057cac9  mov ecx, dword ptr [ebp + 0xc] 
0057cacc  mov ebx, eax 
0057cace  mov edx, dword ptr [ebx] 
0057cad0  lea eax, [ebp - 0x2c] 
0057cad3  push eax 
0057cad4  xor eax, eax 
0057cad6  mov ax, word ptr [ecx] 
0057cad9  push eax 
0057cada  push ebx 
0057cadb  call dword ptr [edx + 0x40] 
0057cade  test eax, eax 
0057cae0  jge 0x57caf1 
0057cae2  push 0x40 
0057cae4  push 0x40dadc 
0057cae9  push ebx 
0057caea  push eax 
0057caeb  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057caf1  mov ecx, dword ptr [esi] 
0057caf3  mov ebx, dword ptr [ebp - 0x2c] 
0057caf6  push 0x40c928 
0057cafb  push 0 
0057cafd  push 4 
0057caff  push esi 
0057cb00  call dword ptr [ecx + 0x340] 
0057cb06  push eax 
0057cb07  lea edx, [ebp - 0x18] 
0057cb0a  push edx 
0057cb0b  call edi 
0057cb0d  push eax 
0057cb0e  lea eax, [ebp - 0x40] 
0057cb11  push eax 
0057cb12  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057cb18  add esp, 0x10 
0057cb1b  push eax 
0057cb1c  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057cb22  push eax 
0057cb23  lea ecx, [ebp - 0x1c] 
0057cb26  push ecx 
0057cb27  call edi 
0057cb29  mov esi, eax 
0057cb2b  lea eax, [ebp - 0x20] 
0057cb2e  push eax 
0057cb2f  lea ecx, [ebp - 0x50] 
0057cb32  push ecx 
0057cb33  mov dword ptr [ebp - 0x48], 6 
0057cb3a  mov dword ptr [ebp - 0x50], 2 
0057cb41  mov edx, dword ptr [esi] 
0057cb43  push esi 
0057cb44  call dword ptr [edx + 0x24] 
0057cb47  test eax, eax 
0057cb49  jge 0x57cb5a 
0057cb4b  push 0x24 
0057cb4d  push 0x40c928 
0057cb52  push esi 
0057cb53  push eax 
0057cb54  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057cb5a  mov eax, dword ptr [ebp - 0x20] 
0057cb5d  mov edx, dword ptr [eax] 
0057cb5f  lea ecx, [ebp - 0x24] 
0057cb62  push ecx 
0057cb63  push eax 
0057cb64  mov esi, eax 
0057cb66  call dword ptr [edx + 0x34] 
0057cb69  test eax, eax 
0057cb6b  jge 0x57cb7c 
0057cb6d  push 0x34 
0057cb6f  push 0x40c970 
0057cb74  push esi 
0057cb75  push eax 
0057cb76  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057cb7c  mov eax, dword ptr [ebp - 0x24] 
0057cb7f  push eax 
0057cb80  lea edx, [ebp - 0x30] 
0057cb83  mov dword ptr [ebp - 0x24], 0 
0057cb8a  mov esi, dword ptr [ebx] 
0057cb8c  push edx 
0057cb8d  call edi 
0057cb8f  push eax 
0057cb90  push ebx 
0057cb91  call dword ptr [esi + 0x5c] 
0057cb94  test eax, eax 
0057cb96  jge 0x57cba7 
0057cb98  push 0x5c 
0057cb9a  push 0x40c980 
0057cb9f  push ebx 
0057cba0  push eax 
0057cba1  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057cba7  lea eax, [ebp - 0x2c] 
0057cbaa  push eax 
0057cbab  lea ecx, [ebp - 0x30] 
0057cbae  push ecx 
0057cbaf  lea edx, [ebp - 0x28] 
0057cbb2  push edx 
0057cbb3  lea eax, [ebp - 0x20] 
0057cbb6  push eax 
0057cbb7  lea ecx, [ebp - 0x1c] 
0057cbba  push ecx 
0057cbbb  lea edx, [ebp - 0x18] 
0057cbbe  push edx 
0057cbbf  push 6 
0057cbc1  call dword ptr [0x5ea300] __vbaFreeObjList
0057cbc7  add esp, 0x1c 
0057cbca  lea eax, [ebp - 0x50] 
0057cbcd  push eax 
0057cbce  lea ecx, [ebp - 0x40] 
0057cbd1  push ecx 
0057cbd2  jmp 0x57ccef 
0057cbd7  mov edx, dword ptr [esi] 
0057cbd9  push esi 
0057cbda  call dword ptr [edx + 0x30c] 
0057cbe0  mov edi, dword ptr [0x5ea358] 
0057cbe6  push eax 
0057cbe7  lea eax, [ebp - 0x28] 
0057cbea  push eax 
0057cbeb  call edi 
0057cbed  lea edx, [ebp - 0x2c] 
0057cbf0  push edx 
0057cbf1  mov ebx, eax 
0057cbf3  mov ecx, dword ptr [ebx] 
0057cbf5  push 2 
0057cbf7  push ebx 
0057cbf8  call dword ptr [ecx + 0x40] 
0057cbfb  test eax, eax 
0057cbfd  jge 0x57cc0e 
0057cbff  push 0x40 
0057cc01  push 0x40dadc 
0057cc06  push ebx 
0057cc07  push eax 
0057cc08  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057cc0e  mov eax, dword ptr [esi] 
0057cc10  mov ebx, dword ptr [ebp - 0x2c] 
0057cc13  push 0x40c928 
0057cc18  push 0 
0057cc1a  push 4 
0057cc1c  push esi 
0057cc1d  call dword ptr [eax + 0x340] 
0057cc23  push eax 
0057cc24  lea ecx, [ebp - 0x18] 
0057cc27  push ecx 
0057cc28  call edi 
0057cc2a  push eax 
0057cc2b  lea edx, [ebp - 0x40] 
0057cc2e  push edx 
0057cc2f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057cc35  add esp, 0x10 
0057cc38  push eax 
0057cc39  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057cc3f  push eax 
0057cc40  lea eax, [ebp - 0x1c] 
0057cc43  push eax 
0057cc44  call edi 
0057cc46  mov esi, eax 
0057cc48  lea edx, [ebp - 0x20] 
0057cc4b  push edx 
0057cc4c  lea eax, [ebp - 0x50] 
0057cc4f  push eax 
0057cc50  mov dword ptr [ebp - 0x48], 4 
0057cc57  mov dword ptr [ebp - 0x50], 2 
0057cc5e  mov ecx, dword ptr [esi] 
0057cc60  push esi 
0057cc61  call dword ptr [ecx + 0x24] 
0057cc64  test eax, eax 
0057cc66  jge 0x57cc77 
0057cc68  push 0x24 
0057cc6a  push 0x40c928 
0057cc6f  push esi 
0057cc70  push eax 
0057cc71  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057cc77  mov eax, dword ptr [ebp - 0x20] 
0057cc7a  mov ecx, dword ptr [eax] 
0057cc7c  lea edx, [ebp - 0x24] 
0057cc7f  push edx 
0057cc80  push eax 
0057cc81  mov esi, eax 
0057cc83  call dword ptr [ecx + 0x34] 
0057cc86  test eax, eax 
0057cc88  jge 0x57cc99 
0057cc8a  push 0x34 
0057cc8c  push 0x40c970 
0057cc91  push esi 
0057cc92  push eax 
0057cc93  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057cc99  mov eax, dword ptr [ebp - 0x24] 
0057cc9c  push eax 
0057cc9d  lea eax, [ebp - 0x30] 
0057cca0  mov dword ptr [ebp - 0x24], 0 
0057cca7  mov esi, dword ptr [ebx] 
0057cca9  push eax 
0057ccaa  call edi 
0057ccac  push eax 
0057ccad  push ebx 
0057ccae  call dword ptr [esi + 0x5c] 
0057ccb1  test eax, eax 
0057ccb3  jge 0x57ccc4 
0057ccb5  push 0x5c 
0057ccb7  push 0x40c980 
0057ccbc  push ebx 
0057ccbd  push eax 
0057ccbe  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057ccc4  lea ecx, [ebp - 0x2c] 
0057ccc7  push ecx 
0057ccc8  lea edx, [ebp - 0x30] 
0057cccb  push edx 
0057cccc  lea eax, [ebp - 0x28] 
0057cccf  push eax 
0057ccd0  lea ecx, [ebp - 0x20] 
0057ccd3  push ecx 
0057ccd4  lea edx, [ebp - 0x1c] 
0057ccd7  push edx 
0057ccd8  lea eax, [ebp - 0x18] 
0057ccdb  push eax 
0057ccdc  push 6 
0057ccde  call dword ptr [0x5ea300] __vbaFreeObjList
0057cce4  add esp, 0x1c 
0057cce7  lea ecx, [ebp - 0x50] 
0057ccea  push ecx 
0057cceb  lea edx, [ebp - 0x40] 
0057ccee  push edx 
0057ccef  push 2 
0057ccf1  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057ccf7  add esp, 0xc 
0057ccfa  xor edi, edi 
0057ccfc  mov dword ptr [ebp - 4], edi 
0057ccff  push 0x57cd42 
0057cd04  jmp 0x57cd41 
0057cd06  lea eax, [ebp - 0x30] 
0057cd09  push eax 
0057cd0a  lea ecx, [ebp - 0x2c] 
0057cd0d  push ecx 
0057cd0e  lea edx, [ebp - 0x28] 
0057cd11  push edx 
0057cd12  lea eax, [ebp - 0x24] 
0057cd15  push eax 
0057cd16  lea ecx, [ebp - 0x20] 
0057cd19  push ecx 
0057cd1a  lea edx, [ebp - 0x1c] 
0057cd1d  push edx 
0057cd1e  lea eax, [ebp - 0x18] 
0057cd21  push eax 
0057cd22  push 7 
0057cd24  call dword ptr [0x5ea300] __vbaFreeObjList
0057cd2a  add esp, 0x20 
0057cd2d  lea ecx, [ebp - 0x50] 
0057cd30  push ecx 
0057cd31  lea edx, [ebp - 0x40] 
0057cd34  push edx 
0057cd35  push 2 
0057cd37  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057cd3d  add esp, 0xc 
0057cd40  ret  
0057cd41  ret  
0057cd42  mov eax, dword ptr [ebp + 8] 
0057cd45  mov ecx, dword ptr [eax] 
0057cd47  push eax 
0057cd48  call dword ptr [ecx + 8] 
0057cd4b  mov ecx, dword ptr [ebp - 0x14] 
0057cd4e  mov eax, dword ptr [ebp - 4] 
0057cd51  pop edi 
0057cd52  pop esi 
0057cd53  mov dword ptr fs:[0], ecx 
0057cd5a  pop ebx 
0057cd5b  mov esp, ebp 
0057cd5d  pop ebp 
0057cd5e  ret 0x18 
0057cd61  nop  
0057cd62  nop  
0057cd63  nop  
0057cd64  nop  
0057cd65  nop  
0057cd66  nop  
0057cd67  nop  
0057cd68  nop  
0057cd69  nop  
0057cd6a  nop  
0057cd6b  nop  
0057cd6c  nop  
0057cd6d  nop  
0057cd6e  nop  
0057cd6f  nop  
