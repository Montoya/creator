0056c910  push ebp 
0056c911  mov ebp, esp 
0056c913  sub esp, 0xc 
0056c916  push 0x402376 
0056c91b  mov eax, dword ptr fs:[0] 
0056c921  push eax 
0056c922  mov dword ptr fs:[0], esp 
0056c929  sub esp, 0xa8 
0056c92f  mov eax, dword ptr [ebp + 8] 
0056c932  push ebx 
0056c933  push esi 
0056c934  push edi 
0056c935  mov ecx, eax 
0056c937  and eax, 0xfffffffe 
0056c93a  mov edx, dword ptr [eax] 
0056c93c  mov dword ptr [ebp - 0xc], esp 
0056c93f  and ecx, 1 
0056c942  mov dword ptr [ebp - 8], 0x4013d8 
0056c949  push eax 
0056c94a  mov dword ptr [ebp - 4], ecx 
0056c94d  mov dword ptr [ebp + 8], eax 
0056c950  call dword ptr [edx + 4] 
0056c953  xor edi, edi 
0056c955  push 0x5e017c 
0056c95a  lea eax, [ebp - 0x60] 
0056c95d  mov dword ptr [ebp - 0x60], edi 
0056c960  push eax 
0056c961  mov dword ptr [ebp - 0x24], edi 
0056c964  mov dword ptr [ebp - 0x28], edi 
0056c967  mov dword ptr [ebp - 0x2c], edi 
0056c96a  mov dword ptr [ebp - 0x30], edi 
0056c96d  mov dword ptr [ebp - 0x40], edi 
0056c970  mov dword ptr [ebp - 0x50], edi 
0056c973  mov dword ptr [ebp - 0x70], edi 
0056c976  mov dword ptr [ebp - 0x80], edi 
0056c979  mov dword ptr [ebp - 0xa0], edi 
0056c97f  mov dword ptr [ebp - 0xb0], edi 
0056c985  mov dword ptr [ebp - 0x58], 1 
0056c98c  mov dword ptr [ebp - 0x60], 0x8002 
0056c993  call dword ptr [0x5ea3c0] __vbaVarTstEq
0056c999  test ax, ax 
0056c99c  je 0x56c9c3 
0056c99e  mov edx, 0x40e140 
0056c9a3  lea ecx, [ebp - 0x28] 
0056c9a6  call dword ptr [0x5ea474] __vbaStrCopy
0056c9ac  lea ecx, [ebp - 0x28] 
0056c9af  push ecx 
0056c9b0  call 0x5b0550 
0056c9b5  lea ecx, [ebp - 0x28] 
0056c9b8  call dword ptr [0x5ea510] __vbaFreeStr
0056c9be  jmp 0x56d072 
0056c9c3  call 0x5abb80 
0056c9c8  mov eax, dword ptr [0x5e0588] 
0056c9cd  cmp eax, edi 
0056c9cf  mov dword ptr [ebp - 0x58], 0xd 
0056c9d6  mov dword ptr [ebp - 0x60], 2 
0056c9dd  jne 0x56c9f4 
0056c9df  push 0x5e0588 
0056c9e4  push 0x4090f8 
0056c9e9  call dword ptr [0x5ea460] __vbaNew2
0056c9ef  mov eax, dword ptr [0x5e0588] 
0056c9f4  mov ecx, dword ptr [ebp - 0x60] 
0056c9f7  sub esp, 0x10 
0056c9fa  mov edx, esp 
0056c9fc  mov dword ptr [edx], ecx 
0056c9fe  mov ecx, dword ptr [ebp - 0x5c] 
0056ca01  mov dword ptr [edx + 4], ecx 
0056ca04  mov ecx, dword ptr [ebp - 0x58] 
0056ca07  mov dword ptr [edx + 8], ecx 
0056ca0a  mov ecx, dword ptr [ebp - 0x54] 
0056ca0d  push 1 
0056ca0f  push 0x19 
0056ca11  mov dword ptr [edx + 0xc], ecx 
0056ca14  mov edx, dword ptr [eax] 
0056ca16  push eax 
0056ca17  call dword ptr [edx + 0x34c] 
0056ca1d  mov ebx, dword ptr [0x5ea358] 
0056ca23  push eax 
0056ca24  lea eax, [ebp - 0x2c] 
0056ca27  push eax 
0056ca28  call ebx 
0056ca2a  push eax 
0056ca2b  lea ecx, [ebp - 0x40] 
0056ca2e  push ecx 
0056ca2f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056ca35  add esp, 0x20 
0056ca38  push eax 
0056ca39  call dword ptr [0x5ea450] __vbaI2Var
0056ca3f  xor esi, esi 
0056ca41  mov si, ax 
0056ca44  dec si 
0056ca46  neg si 
0056ca49  lea ecx, [ebp - 0x2c] 
0056ca4c  sbb esi, esi 
0056ca4e  inc esi 
0056ca4f  xor edx, edx 
0056ca51  neg esi 
0056ca53  cmp word ptr [0x5e0072], di 
0056ca5a  sete dl 
0056ca5d  neg edx 
0056ca5f  or esi, edx 
0056ca61  call dword ptr [0x5ea514] __vbaFreeObj
0056ca67  mov edi, dword ptr [0x5ea2d8] 
0056ca6d  lea ecx, [ebp - 0x40] 
0056ca70  call edi 
0056ca72  test si, si 
0056ca75  mov eax, dword ptr [0x5e0574] 
0056ca7a  je 0x56cd40 
0056ca80  test eax, eax 
0056ca82  jne 0x56ca94 
0056ca84  push 0x5e0574 
0056ca89  push 0x402f1c 
0056ca8e  call dword ptr [0x5ea460] __vbaNew2
0056ca94  mov esi, dword ptr [0x5e0574] 
0056ca9a  mov edx, 0x5e03a8 
0056ca9f  lea ecx, [ebp - 0x40] 
0056caa2  call dword ptr [0x5ea4d0] __vbaVarCopy
0056caa8  mov eax, dword ptr [esi] 
0056caaa  lea ecx, [ebp - 0x40] 
0056caad  push ecx 
0056caae  push esi 
0056caaf  call dword ptr [eax + 0x6fc] 
0056cab5  test eax, eax 
0056cab7  jge 0x56cacb 
0056cab9  push 0x6fc 
0056cabe  push 0x40cbb8 
0056cac3  push esi 
0056cac4  push eax 
0056cac5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056cacb  lea ecx, [ebp - 0x40] 
0056cace  call edi 
0056cad0  mov eax, dword ptr [0x5e0614] 
0056cad5  test eax, eax 
0056cad7  jne 0x56caee 
0056cad9  push 0x5e0614 
0056cade  push 0x4039a8 
0056cae3  call dword ptr [0x5ea460] __vbaNew2
0056cae9  mov eax, dword ptr [0x5e0614] 
0056caee  mov edx, dword ptr [eax] 
0056caf0  push eax 
0056caf1  call dword ptr [edx + 0x300] 
0056caf7  push eax 
0056caf8  lea eax, [ebp - 0x2c] 
0056cafb  push eax 
0056cafc  call ebx 
0056cafe  lea edx, [ebp - 0x30] 
0056cb01  push edx 
0056cb02  mov esi, eax 
0056cb04  mov ecx, dword ptr [esi] 
0056cb06  push 0 
0056cb08  push esi 
0056cb09  call dword ptr [ecx + 0x40] 
0056cb0c  test eax, eax 
0056cb0e  jge 0x56cb23 
0056cb10  mov edi, dword ptr [0x5ea324] 
0056cb16  push 0x40 
0056cb18  push 0x40dadc 
0056cb1d  push esi 
0056cb1e  push eax 
0056cb1f  call edi 
0056cb21  jmp 0x56cb29 
0056cb23  mov edi, dword ptr [0x5ea324] 
0056cb29  mov eax, dword ptr [ebp - 0x30] 
0056cb2c  mov ecx, dword ptr [eax] 
0056cb2e  push -1 
0056cb30  push eax 
0056cb31  mov esi, eax 
0056cb33  call dword ptr [ecx + 0x8c] 
0056cb39  test eax, eax 
0056cb3b  jge 0x56cb4b 
0056cb3d  push 0x8c 
0056cb42  push 0x40c980 
0056cb47  push esi 
0056cb48  push eax 
0056cb49  call edi 
0056cb4b  lea edx, [ebp - 0x30] 
0056cb4e  push edx 
0056cb4f  lea eax, [ebp - 0x2c] 
0056cb52  push eax 
0056cb53  push 2 
0056cb55  call dword ptr [0x5ea300] __vbaFreeObjList
0056cb5b  mov eax, dword ptr [0x5e0614] 
0056cb60  add esp, 0xc 
0056cb63  test eax, eax 
0056cb65  jne 0x56cb7c 
0056cb67  push 0x5e0614 
0056cb6c  push 0x4039a8 
0056cb71  call dword ptr [0x5ea460] __vbaNew2
0056cb77  mov eax, dword ptr [0x5e0614] 
0056cb7c  mov ecx, dword ptr [eax] 
0056cb7e  push eax 
0056cb7f  call dword ptr [ecx + 0x300] 
0056cb85  push eax 
0056cb86  lea edx, [ebp - 0x2c] 
0056cb89  push edx 
0056cb8a  call ebx 
0056cb8c  lea ecx, [ebp - 0x30] 
0056cb8f  push ecx 
0056cb90  mov esi, eax 
0056cb92  mov eax, dword ptr [esi] 
0056cb94  push 1 
0056cb96  push esi 
0056cb97  call dword ptr [eax + 0x40] 
0056cb9a  test eax, eax 
0056cb9c  jge 0x56cba9 
0056cb9e  push 0x40 
0056cba0  push 0x40dadc 
0056cba5  push esi 
0056cba6  push eax 
0056cba7  call edi 
0056cba9  mov eax, dword ptr [ebp - 0x30] 
0056cbac  mov edx, dword ptr [eax] 
0056cbae  push -1 
0056cbb0  push eax 
0056cbb1  mov esi, eax 
0056cbb3  call dword ptr [edx + 0x8c] 
0056cbb9  test eax, eax 
0056cbbb  jge 0x56cbcb 
0056cbbd  push 0x8c 
0056cbc2  push 0x40c980 
0056cbc7  push esi 
0056cbc8  push eax 
0056cbc9  call edi 
0056cbcb  lea eax, [ebp - 0x30] 
0056cbce  push eax 
0056cbcf  lea ecx, [ebp - 0x2c] 
0056cbd2  push ecx 
0056cbd3  push 2 
0056cbd5  call dword ptr [0x5ea300] __vbaFreeObjList
0056cbdb  mov eax, dword ptr [0x5e0614] 
0056cbe0  add esp, 0xc 
0056cbe3  test eax, eax 
0056cbe5  jne 0x56cbfc 
0056cbe7  push 0x5e0614 
0056cbec  push 0x4039a8 
0056cbf1  call dword ptr [0x5ea460] __vbaNew2
0056cbf7  mov eax, dword ptr [0x5e0614] 
0056cbfc  mov edx, dword ptr [eax] 
0056cbfe  push eax 
0056cbff  call dword ptr [edx + 0x2fc] 
0056cc05  push eax 
0056cc06  lea eax, [ebp - 0x2c] 
0056cc09  push eax 
0056cc0a  call ebx 
0056cc0c  mov ebx, eax 
0056cc0e  mov eax, dword ptr [0x5e136c] 
0056cc13  test eax, eax 
0056cc15  jne 0x56cc27 
0056cc17  push 0x5e136c 
0056cc1c  push 0x40c8e8 
0056cc21  call dword ptr [0x5ea460] __vbaNew2
0056cc27  mov esi, dword ptr [0x5e136c] 
0056cc2d  mov ecx, dword ptr [esi] 
0056cc2f  lea edx, [ebp - 0x28] 
0056cc32  push edx 
0056cc33  push 0x6d 
0056cc35  push esi 
0056cc36  call dword ptr [ecx + 0x30] 
0056cc39  test eax, eax 
0056cc3b  jge 0x56cc48 
0056cc3d  push 0x30 
0056cc3f  push 0x40c8d8 
0056cc44  push esi 
0056cc45  push eax 
0056cc46  call edi 
0056cc48  mov ecx, dword ptr [ebp - 0x28] 
0056cc4b  mov eax, dword ptr [ebx] 
0056cc4d  push ecx 
0056cc4e  push ebx 
0056cc4f  call dword ptr [eax + 0x54] 
0056cc52  test eax, eax 
0056cc54  jge 0x56cc61 
0056cc56  push 0x54 
0056cc58  push 0x40dec4 
0056cc5d  push ebx 
0056cc5e  push eax 
0056cc5f  call edi 
0056cc61  lea ecx, [ebp - 0x28] 
0056cc64  call dword ptr [0x5ea510] __vbaFreeStr
0056cc6a  lea ecx, [ebp - 0x2c] 
0056cc6d  call dword ptr [0x5ea514] __vbaFreeObj
0056cc73  mov eax, dword ptr [0x5e0614] 
0056cc78  test eax, eax 
0056cc7a  jne 0x56cc8c 
0056cc7c  push 0x5e0614 
0056cc81  push 0x4039a8 
0056cc86  call dword ptr [0x5ea460] __vbaNew2
0056cc8c  mov esi, dword ptr [0x5e0614] 
0056cc92  mov edx, dword ptr [esi] 
0056cc94  push 0x40e150 
0056cc99  push esi 
0056cc9a  call dword ptr [edx + 0x1c4] 
0056cca0  test eax, eax 
0056cca2  jge 0x56ccb2 
0056cca4  push 0x1c4 
0056cca9  push 0x40e15c 
0056ccae  push esi 
0056ccaf  push eax 
0056ccb0  call edi 
0056ccb2  mov eax, dword ptr [0x5e0614] 
0056ccb7  test eax, eax 
0056ccb9  jne 0x56cccb 
0056ccbb  push 0x5e0614 
0056ccc0  push 0x4039a8 
0056ccc5  call dword ptr [0x5ea460] __vbaNew2
0056cccb  mov esi, dword ptr [0x5e0614] 
0056ccd1  sub esp, 0x10 
0056ccd4  mov ecx, 0xa 
0056ccd9  mov dword ptr [ebp - 0x60], ecx 
0056ccdc  mov dword ptr [ebp - 0x70], ecx 
0056ccdf  mov ebx, esp 
0056cce1  mov dword ptr [ebx], ecx 
0056cce3  mov ecx, dword ptr [ebp - 0x6c] 
0056cce6  mov dword ptr [ebx + 4], ecx 
0056cce9  mov eax, 0x80020004 
0056ccee  mov dword ptr [ebx + 8], eax 
0056ccf1  mov edx, eax 
0056ccf3  mov dword ptr [ebp - 0x68], eax 
0056ccf6  mov eax, dword ptr [ebp - 0x64] 
0056ccf9  mov dword ptr [ebx + 0xc], eax 
0056ccfc  mov eax, dword ptr [ebp - 0x60] 
0056ccff  sub esp, 0x10 
0056cd02  mov ecx, esp 
0056cd04  mov dword ptr [ecx], eax 
0056cd06  mov eax, dword ptr [ebp - 0x5c] 
0056cd09  mov dword ptr [ecx + 4], eax 
0056cd0c  mov dword ptr [ebp - 0x58], edx 
0056cd0f  mov edi, dword ptr [esi] 
0056cd11  mov dword ptr [ecx + 8], edx 
0056cd14  mov edx, dword ptr [ebp - 0x54] 
0056cd17  push esi 
0056cd18  mov dword ptr [ecx + 0xc], edx 
0056cd1b  call dword ptr [edi + 0x2b0] 
0056cd21  test eax, eax 
0056cd23  jge 0x56d070 
0056cd29  push 0x2b0 
0056cd2e  push 0x40e15c 
0056cd33  push esi 
0056cd34  push eax 
0056cd35  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056cd3b  jmp 0x56d070 
0056cd40  test eax, eax 
0056cd42  jne 0x56cd54 
0056cd44  push 0x5e0574 
0056cd49  push 0x402f1c 
0056cd4e  call dword ptr [0x5ea460] __vbaNew2
0056cd54  mov esi, dword ptr [0x5e0574] 
0056cd5a  mov edx, 0x5e03a8 
0056cd5f  lea ecx, [ebp - 0x40] 
0056cd62  call dword ptr [0x5ea4d0] __vbaVarCopy
0056cd68  mov eax, dword ptr [esi] 
0056cd6a  lea ecx, [ebp - 0x40] 
0056cd6d  push ecx 
0056cd6e  push esi 
0056cd6f  call dword ptr [eax + 0x6fc] 
0056cd75  test eax, eax 
0056cd77  jge 0x56cd8b 
0056cd79  push 0x6fc 
0056cd7e  push 0x40cbb8 
0056cd83  push esi 
0056cd84  push eax 
0056cd85  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056cd8b  lea ecx, [ebp - 0x40] 
0056cd8e  call edi 
0056cd90  mov edi, dword ptr [0x5ea37c] 
0056cd96  push 0x5e03a8 
0056cd9b  call dword ptr [0x5ea4a0] __vbaI4Var
0056cda1  mov dword ptr [ebp - 0x58], eax 
0056cda4  mov eax, dword ptr [0x5e0574] 
0056cda9  test eax, eax 
0056cdab  mov dword ptr [ebp - 0x60], 3 
0056cdb2  jne 0x56cdc9 
0056cdb4  push 0x5e0574 
0056cdb9  push 0x402f1c 
0056cdbe  call dword ptr [0x5ea460] __vbaNew2
0056cdc4  mov eax, dword ptr [0x5e0574] 
0056cdc9  mov ecx, dword ptr [ebp - 0x60] 
0056cdcc  sub esp, 0x10 
0056cdcf  mov edx, esp 
0056cdd1  mov dword ptr [edx], ecx 
0056cdd3  mov ecx, dword ptr [ebp - 0x5c] 
0056cdd6  mov dword ptr [edx + 4], ecx 
0056cdd9  mov ecx, dword ptr [ebp - 0x58] 
0056cddc  mov dword ptr [edx + 8], ecx 
0056cddf  mov ecx, dword ptr [ebp - 0x54] 
0056cde2  push 1 
0056cde4  push 0x14 
0056cde6  mov dword ptr [edx + 0xc], ecx 
0056cde9  mov edx, dword ptr [eax] 
0056cdeb  push eax 
0056cdec  call dword ptr [edx + 0x2fc] 
0056cdf2  push eax 
0056cdf3  lea eax, [ebp - 0x2c] 
0056cdf6  push eax 
0056cdf7  call ebx 
0056cdf9  push eax 
0056cdfa  lea ecx, [ebp - 0x40] 
0056cdfd  push ecx 
0056cdfe  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056ce04  add esp, 0x20 
0056ce07  push eax 
0056ce08  call edi 
0056ce0a  lea ecx, [ebp - 0x2c] 
0056ce0d  mov si, ax 
0056ce10  call dword ptr [0x5ea514] __vbaFreeObj
0056ce16  lea ecx, [ebp - 0x40] 
0056ce19  call dword ptr [0x5ea2d8] __vbaFreeVar
0056ce1f  test si, si 
0056ce22  jne 0x56cd96 
0056ce28  mov eax, dword ptr [0x5e0628] 
0056ce2d  test eax, eax 
0056ce2f  jne 0x56ce46 
0056ce31  push 0x5e0628 
0056ce36  push 0x402d6c 
0056ce3b  call dword ptr [0x5ea460] __vbaNew2
0056ce41  mov eax, dword ptr [0x5e0628] 
0056ce46  mov edx, dword ptr [eax] 
0056ce48  push 0 
0056ce4a  push 8 
0056ce4c  push eax 
0056ce4d  call dword ptr [edx + 0x2fc] 
0056ce53  push eax 
0056ce54  lea eax, [ebp - 0x2c] 
0056ce57  push eax 
0056ce58  call ebx 
0056ce5a  mov esi, dword ptr [0x5ea2e4] 
0056ce60  push eax 
0056ce61  call esi 
0056ce63  mov edi, dword ptr [0x5ea514] 
0056ce69  add esp, 0xc 
0056ce6c  lea ecx, [ebp - 0x2c] 
0056ce6f  call edi 
0056ce71  mov eax, dword ptr [0x5e0574] 
0056ce76  test eax, eax 
0056ce78  jne 0x56ce8f 
0056ce7a  push 0x5e0574 
0056ce7f  push 0x402f1c 
0056ce84  call dword ptr [0x5ea460] __vbaNew2
0056ce8a  mov eax, dword ptr [0x5e0574] 
0056ce8f  mov ecx, dword ptr [eax] 
0056ce91  push 0 
0056ce93  push 8 
0056ce95  push eax 
0056ce96  call dword ptr [ecx + 0x2fc] 
0056ce9c  push eax 
0056ce9d  lea edx, [ebp - 0x2c] 
0056cea0  push edx 
0056cea1  call ebx 
0056cea3  push eax 
0056cea4  call esi 
0056cea6  add esp, 0xc 
0056cea9  lea ecx, [ebp - 0x2c] 
0056ceac  call edi 
0056ceae  mov eax, dword ptr [0x5e136c] 
0056ceb3  test eax, eax 
0056ceb5  mov ebx, 2 
0056ceba  mov dword ptr [ebp - 0x68], 0xffffffff 
0056cec1  mov dword ptr [ebp - 0x70], ebx 
0056cec4  mov dword ptr [ebp - 0x78], 0 
0056cecb  mov dword ptr [ebp - 0x80], ebx 
0056cece  jne 0x56cee0 
0056ced0  push 0x5e136c 
0056ced5  push 0x40c8e8 
0056ceda  call dword ptr [0x5ea460] __vbaNew2
0056cee0  mov esi, dword ptr [0x5e136c] 
0056cee6  mov eax, dword ptr [esi] 
0056cee8  lea ecx, [ebp - 0x2c] 
0056ceeb  push ecx 
0056ceec  push esi 
0056ceed  call dword ptr [eax + 0x28] 
0056cef0  test eax, eax 
0056cef2  jge 0x56cf03 
0056cef4  push 0x28 
0056cef6  push 0x40c8d8 
0056cefb  push esi 
0056cefc  push eax 
0056cefd  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056cf03  mov ecx, dword ptr [ebp - 0x2c] 
0056cf06  lea edx, [ebp - 0x70] 
0056cf09  push edx 
0056cf0a  lea eax, [ebp - 0x80] 
0056cf0d  push eax 
0056cf0e  push 0 
0056cf10  push 0x40e224 
0056cf15  push ecx 
0056cf16  lea edx, [ebp - 0x40] 
0056cf19  push edx 
0056cf1a  mov dword ptr [ebp - 0x58], 1 
0056cf21  mov dword ptr [ebp - 0x60], ebx 
0056cf24  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
0056cf2a  add esp, 0x10 
0056cf2d  push eax 
0056cf2e  lea eax, [ebp - 0x60] 
0056cf31  push eax 
0056cf32  lea ecx, [ebp - 0x50] 
0056cf35  push ecx 
0056cf36  call dword ptr [0x5ea2a8] __vbaVarSub
0056cf3c  push eax 
0056cf3d  lea edx, [ebp - 0xb0] 
0056cf43  push edx 
0056cf44  lea eax, [ebp - 0xa0] 
0056cf4a  push eax 
0056cf4b  lea ecx, [ebp - 0x24] 
0056cf4e  push ecx 
0056cf4f  call dword ptr [0x5ea340] __vbaVarForInit
0056cf55  lea ecx, [ebp - 0x2c] 
0056cf58  mov esi, eax 
0056cf5a  call edi 
0056cf5c  mov ebx, dword ptr [0x5ea2d8] 
0056cf62  lea ecx, [ebp - 0x40] 
0056cf65  call ebx 
0056cf67  test esi, esi 
0056cf69  je 0x56d062 
0056cf6f  mov eax, dword ptr [ebp - 0x24] 
0056cf72  test ah, 0x40 
0056cf75  mov dword ptr [ebp - 0x68], 0xb 
0056cf7c  mov dword ptr [ebp - 0x70], 2 
0056cf83  je 0x56cf8a 
0056cf85  lea esi, [ebp - 0x24] 
0056cf88  jmp 0x56cf9a 
0056cf8a  lea edx, [ebp - 0x24] 
0056cf8d  mov dword ptr [ebp - 0x58], edx 
0056cf90  mov dword ptr [ebp - 0x60], 0x400c 
0056cf97  lea esi, [ebp - 0x60] 
0056cf9a  mov eax, dword ptr [0x5e136c] 
0056cf9f  test eax, eax 
0056cfa1  jne 0x56cfb3 
0056cfa3  push 0x5e136c 
0056cfa8  push 0x40c8e8 
0056cfad  call dword ptr [0x5ea460] __vbaNew2
0056cfb3  mov edi, dword ptr [0x5e136c] 
0056cfb9  mov eax, dword ptr [edi] 
0056cfbb  lea ecx, [ebp - 0x2c] 
0056cfbe  push ecx 
0056cfbf  push edi 
0056cfc0  call dword ptr [eax + 0x28] 
0056cfc3  test eax, eax 
0056cfc5  jge 0x56cfd6 
0056cfc7  push 0x28 
0056cfc9  push 0x40c8d8 
0056cfce  push edi 
0056cfcf  push eax 
0056cfd0  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056cfd6  mov eax, dword ptr [ebp - 0x70] 
0056cfd9  mov ecx, dword ptr [ebp - 0x6c] 
0056cfdc  sub esp, 0x10 
0056cfdf  mov edx, esp 
0056cfe1  mov dword ptr [edx], eax 
0056cfe3  mov eax, dword ptr [ebp - 0x68] 
0056cfe6  mov dword ptr [edx + 4], ecx 
0056cfe9  mov ecx, dword ptr [ebp - 0x64] 
0056cfec  mov dword ptr [edx + 8], eax 
0056cfef  mov eax, dword ptr [esi] 
0056cff1  mov dword ptr [edx + 0xc], ecx 
0056cff4  mov ecx, dword ptr [esi + 4] 
0056cff7  push 0x40e230 
0056cffc  sub esp, 0x10 
0056cfff  mov edx, esp 
0056d001  mov dword ptr [edx], eax 
0056d003  mov eax, dword ptr [esi + 8] 
0056d006  mov dword ptr [edx + 4], ecx 
0056d009  mov ecx, dword ptr [esi + 0xc] 
0056d00c  mov dword ptr [edx + 8], eax 
0056d00f  push 1 
0056d011  mov dword ptr [edx + 0xc], ecx 
0056d014  mov edx, dword ptr [ebp - 0x2c] 
0056d017  push 0 
0056d019  push edx 
0056d01a  lea eax, [ebp - 0x50] 
0056d01d  push eax 
0056d01e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056d024  add esp, 0x20 
0056d027  push eax 
0056d028  call dword ptr [0x5ea3c4] __vbaObjVar
0056d02e  push eax 
0056d02f  call dword ptr [0x5ea334] __vbaLateMemSt
0056d035  lea ecx, [ebp - 0x2c] 
0056d038  call dword ptr [0x5ea514] __vbaFreeObj
0056d03e  lea ecx, [ebp - 0x50] 
0056d041  call ebx 
0056d043  lea ecx, [ebp - 0xb0] 
0056d049  push ecx 
0056d04a  lea edx, [ebp - 0xa0] 
0056d050  push edx 
0056d051  lea eax, [ebp - 0x24] 
0056d054  push eax 
0056d055  call dword ptr [0x5ea508] __vbaVarForNext
0056d05b  mov esi, eax 
0056d05d  jmp 0x56cf67 
0056d062  lea ecx, [ebp - 0x40] 
0056d065  push ecx 
0056d066  call 0x5aed50 
0056d06b  lea ecx, [ebp - 0x40] 
0056d06e  call ebx 
0056d070  xor edi, edi 
0056d072  mov dword ptr [ebp - 4], edi 
0056d075  push 0x56d0cf 
0056d07a  jmp 0x56d0ac 
0056d07c  lea ecx, [ebp - 0x28] 
0056d07f  call dword ptr [0x5ea510] __vbaFreeStr
0056d085  lea edx, [ebp - 0x30] 
0056d088  push edx 
0056d089  lea eax, [ebp - 0x2c] 
0056d08c  push eax 
0056d08d  push 2 
0056d08f  call dword ptr [0x5ea300] __vbaFreeObjList
0056d095  add esp, 0xc 
0056d098  lea ecx, [ebp - 0x50] 
0056d09b  push ecx 
0056d09c  lea edx, [ebp - 0x40] 
0056d09f  push edx 
0056d0a0  push 2 
0056d0a2  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056d0a8  add esp, 0xc 
0056d0ab  ret  
0056d0ac  lea eax, [ebp - 0xb0] 
0056d0b2  push eax 
0056d0b3  lea ecx, [ebp - 0xa0] 
0056d0b9  push ecx 
0056d0ba  push 2 
0056d0bc  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056d0c2  add esp, 0xc 
0056d0c5  lea ecx, [ebp - 0x24] 
0056d0c8  jmp dword ptr [0x5ea2d8] __vbaFreeVar
0056d0ce  ret  
0056d0cf  mov eax, dword ptr [ebp + 8] 
0056d0d2  mov edx, dword ptr [eax] 
0056d0d4  push eax 
0056d0d5  call dword ptr [edx + 8] 
0056d0d8  mov ecx, dword ptr [ebp - 0x14] 
0056d0db  mov eax, dword ptr [ebp - 4] 
0056d0de  pop edi 
0056d0df  pop esi 
0056d0e0  mov dword ptr fs:[0], ecx 
0056d0e7  pop ebx 
0056d0e8  mov esp, ebp 
0056d0ea  pop ebp 
0056d0eb  ret 4 
0056d0ee  nop  
0056d0ef  nop  
