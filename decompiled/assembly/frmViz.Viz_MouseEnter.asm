005cc930  push ebp 
005cc931  mov ebp, esp 
005cc933  sub esp, 0xc 
005cc936  push 0x402376 
005cc93b  mov eax, dword ptr fs:[0] 
005cc941  push eax 
005cc942  mov dword ptr fs:[0], esp 
005cc949  sub esp, 0x5c 
005cc94c  push ebx 
005cc94d  push esi 
005cc94e  mov esi, dword ptr [ebp + 8] 
005cc951  push edi 
005cc952  mov eax, esi 
005cc954  and esi, 0xfffffffe 
005cc957  mov ecx, dword ptr [esi] 
005cc959  mov dword ptr [ebp - 0xc], esp 
005cc95c  and eax, 1 
005cc95f  mov dword ptr [ebp - 8], 0x402108 
005cc966  push esi 
005cc967  mov dword ptr [ebp - 4], eax 
005cc96a  mov dword ptr [ebp + 8], esi 
005cc96d  call dword ptr [ecx + 4] 
005cc970  xor edi, edi 
005cc972  mov edx, 0x5e063c 
005cc977  lea ecx, [ebp - 0x68] 
005cc97a  mov dword ptr [ebp - 0x18], edi 
005cc97d  mov dword ptr [ebp - 0x1c], edi 
005cc980  mov dword ptr [ebp - 0x2c], edi 
005cc983  mov dword ptr [ebp - 0x3c], edi 
005cc986  mov dword ptr [ebp - 0x4c], edi 
005cc989  mov dword ptr [ebp - 0x50], edi 
005cc98c  mov dword ptr [ebp - 0x68], edi 
005cc98f  call dword ptr [0x5ea4d0] __vbaVarCopy
005cc995  mov ebx, dword ptr [0x5ea3c0] 
005cc99b  lea edx, [ebp - 0x68] 
005cc99e  push edx 
005cc99f  lea eax, [ebp - 0x3c] 
005cc9a2  push eax 
005cc9a3  mov dword ptr [ebp - 0x34], 1 
005cc9aa  mov dword ptr [ebp - 0x3c], 0x8002 
005cc9b1  call ebx 
005cc9b3  test ax, ax 
005cc9b6  je 0x5ccac9 
005cc9bc  sub esp, 0x10 
005cc9bf  mov ebx, esp 
005cc9c1  mov ecx, 2 
005cc9c6  mov dword ptr [ebx], ecx 
005cc9c8  mov edi, ecx 
005cc9ca  mov dword ptr [ebp - 0x3c], ecx 
005cc9cd  mov ecx, dword ptr [ebp - 0x38] 
005cc9d0  mov dword ptr [ebx + 4], ecx 
005cc9d3  mov eax, 0xf 
005cc9d8  mov dword ptr [ebx + 8], eax 
005cc9db  sub esp, 0x10 
005cc9de  mov ecx, esp 
005cc9e0  mov dword ptr [ebp - 0x34], eax 
005cc9e3  mov eax, dword ptr [ebp - 0x30] 
005cc9e6  mov dword ptr [ebx + 0xc], eax 
005cc9e9  mov ebx, dword ptr [ebp - 0x40] 
005cc9ec  mov dword ptr [ecx], edi 
005cc9ee  mov edi, dword ptr [ebp - 0x48] 
005cc9f1  push 2 
005cc9f3  xor edx, edx 
005cc9f5  mov dword ptr [ecx + 4], edi 
005cc9f8  mov dword ptr [ecx + 8], edx 
005cc9fb  mov edx, dword ptr [esi] 
005cc9fd  push 5 
005cc9ff  push esi 
005cca00  mov dword ptr [ecx + 0xc], ebx 
005cca03  call dword ptr [edx + 0x34c] 
005cca09  push eax 
005cca0a  lea eax, [ebp - 0x1c] 
005cca0d  push eax 
005cca0e  call dword ptr [0x5ea358] __vbaObjSet
005cca14  push eax 
005cca15  call dword ptr [0x5ea2e4] __vbaLateIdCall
005cca1b  add esp, 0x2c 
005cca1e  lea ecx, [ebp - 0x1c] 
005cca21  call dword ptr [0x5ea514] __vbaFreeObj
005cca27  lea edx, [ebp - 0x3c] 
005cca2a  mov ecx, 0x5e063c 
005cca2f  mov dword ptr [ebp - 0x34], 0 
005cca36  mov dword ptr [ebp - 0x3c], 2 
005cca3d  call dword ptr [0x5ea2cc] __vbaVarMove
005cca43  sub esp, 0x10 
005cca46  mov edx, esp 
005cca48  mov ecx, 2 
005cca4d  mov dword ptr [edx], ecx 
005cca4f  mov dword ptr [ebp - 0x3c], ecx 
005cca52  mov ecx, dword ptr [ebp - 0x38] 
005cca55  mov dword ptr [edx + 4], ecx 
005cca58  xor eax, eax 
005cca5a  mov dword ptr [edx + 8], eax 
005cca5d  mov dword ptr [ebp - 0x34], eax 
005cca60  mov eax, dword ptr [ebp - 0x30] 
005cca63  mov dword ptr [edx + 0xc], eax 
005cca66  mov edx, dword ptr [esi] 
005cca68  sub esp, 0x10 
005cca6b  mov ecx, esp 
005cca6d  mov eax, 2 
005cca72  mov dword ptr [ecx], eax 
005cca74  push 2 
005cca76  mov dword ptr [ecx + 4], edi 
005cca79  mov eax, 7 
005cca7e  push 5 
005cca80  mov dword ptr [ecx + 8], eax 
005cca83  push esi 
005cca84  mov dword ptr [ecx + 0xc], ebx 
005cca87  call dword ptr [edx + 0x34c] 
005cca8d  push eax 
005cca8e  lea eax, [ebp - 0x1c] 
005cca91  push eax 
005cca92  call dword ptr [0x5ea358] __vbaObjSet
005cca98  push eax 
005cca99  call dword ptr [0x5ea2e4] __vbaLateIdCall
005cca9f  add esp, 0x2c 
005ccaa2  lea ecx, [ebp - 0x1c] 
005ccaa5  call dword ptr [0x5ea514] __vbaFreeObj
005ccaab  lea ecx, [ebp - 0x50] 
005ccaae  push ecx 
005ccaaf  mov dword ptr [ebp - 0x50], 0xffffffff 
005ccab6  call 0x5b5b40 
005ccabb  mov word ptr [0x5e0072], 0 
005ccac4  jmp 0x5cce02 
005ccac9  lea edx, [ebp - 0x68] 
005ccacc  push edx 
005ccacd  lea eax, [ebp - 0x3c] 
005ccad0  push eax 
005ccad1  mov dword ptr [ebp - 0x34], 2 
005ccad8  mov dword ptr [ebp - 0x3c], 0x8002 
005ccadf  call ebx 
005ccae1  test ax, ax 
005ccae4  je 0x5cce04 
005ccaea  sub esp, 0x10 
005ccaed  mov edi, esp 
005ccaef  mov ecx, 2 
005ccaf4  mov dword ptr [edi], ecx 
005ccaf6  mov ebx, ecx 
005ccaf8  mov dword ptr [ebp - 0x3c], ecx 
005ccafb  mov ecx, dword ptr [ebp - 0x38] 
005ccafe  mov dword ptr [edi + 4], ecx 
005ccb01  mov eax, 0xf 
005ccb06  mov dword ptr [edi + 8], eax 
005ccb09  sub esp, 0x10 
005ccb0c  mov dword ptr [ebp - 0x34], eax 
005ccb0f  mov eax, dword ptr [ebp - 0x30] 
005ccb12  mov dword ptr [edi + 0xc], eax 
005ccb15  mov eax, dword ptr [ebp - 0x48] 
005ccb18  mov ecx, esp 
005ccb1a  mov dword ptr [ecx], ebx 
005ccb1c  mov dword ptr [ecx + 4], eax 
005ccb1f  mov eax, dword ptr [esi] 
005ccb21  xor edx, edx 
005ccb23  push ebx 
005ccb24  mov dword ptr [ecx + 8], edx 
005ccb27  mov edx, dword ptr [ebp - 0x40] 
005ccb2a  push 5 
005ccb2c  push esi 
005ccb2d  mov dword ptr [ecx + 0xc], edx 
005ccb30  call dword ptr [eax + 0x34c] 
005ccb36  mov ebx, dword ptr [0x5ea358] 
005ccb3c  push eax 
005ccb3d  lea ecx, [ebp - 0x1c] 
005ccb40  push ecx 
005ccb41  call ebx 
005ccb43  push eax 
005ccb44  call dword ptr [0x5ea2e4] __vbaLateIdCall
005ccb4a  add esp, 0x2c 
005ccb4d  lea ecx, [ebp - 0x1c] 
005ccb50  call dword ptr [0x5ea514] __vbaFreeObj
005ccb56  mov eax, dword ptr [0x5e05b0] 
005ccb5b  test eax, eax 
005ccb5d  jne 0x5ccb6f 
005ccb5f  push 0x5e05b0 
005ccb64  push 0x40802c 
005ccb69  call dword ptr [0x5ea460] __vbaNew2
005ccb6f  mov edi, dword ptr [0x5e05b0] 
005ccb75  mov edx, dword ptr [edi] 
005ccb77  push 0 
005ccb79  push edi 
005ccb7a  call dword ptr [edx + 0xa4] 
005ccb80  test eax, eax 
005ccb82  jge 0x5ccb96 
005ccb84  push 0xa4 
005ccb89  push 0x40d1d0 
005ccb8e  push edi 
005ccb8f  push eax 
005ccb90  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ccb96  lea edx, [ebp - 0x3c] 
005ccb99  mov ecx, 0x5e063c 
005ccb9e  mov dword ptr [ebp - 0x34], 0 
005ccba5  mov dword ptr [ebp - 0x3c], 2 
005ccbac  call dword ptr [0x5ea2cc] __vbaVarMove
005ccbb2  sub esp, 0x10 
005ccbb5  mov edx, esp 
005ccbb7  mov ecx, 2 
005ccbbc  mov dword ptr [edx], ecx 
005ccbbe  mov dword ptr [ebp - 0x3c], ecx 
005ccbc1  mov ecx, dword ptr [ebp - 0x38] 
005ccbc4  mov dword ptr [edx + 4], ecx 
005ccbc7  mov ecx, dword ptr [esi] 
005ccbc9  mov eax, 0xd 
005ccbce  push 1 
005ccbd0  mov dword ptr [edx + 8], eax 
005ccbd3  mov dword ptr [ebp - 0x34], eax 
005ccbd6  mov eax, dword ptr [ebp - 0x30] 
005ccbd9  push 0x19 
005ccbdb  push esi 
005ccbdc  mov dword ptr [edx + 0xc], eax 
005ccbdf  call dword ptr [ecx + 0x34c] 
005ccbe5  push eax 
005ccbe6  lea edx, [ebp - 0x1c] 
005ccbe9  push edx 
005ccbea  call ebx 
005ccbec  push eax 
005ccbed  lea eax, [ebp - 0x2c] 
005ccbf0  push eax 
005ccbf1  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005ccbf7  add esp, 0x20 
005ccbfa  push eax 
005ccbfb  call dword ptr [0x5ea450] __vbaI2Var
005ccc01  xor edi, edi 
005ccc03  mov di, ax 
005ccc06  dec di 
005ccc08  neg di 
005ccc0b  sbb edi, edi 
005ccc0d  xor ecx, ecx 
005ccc0f  inc edi 
005ccc10  neg edi 
005ccc12  cmp word ptr [0x5e0072], cx 
005ccc19  sete cl 
005ccc1c  neg ecx 
005ccc1e  or edi, ecx 
005ccc20  lea ecx, [ebp - 0x1c] 
005ccc23  call dword ptr [0x5ea514] __vbaFreeObj
005ccc29  lea ecx, [ebp - 0x2c] 
005ccc2c  call dword ptr [0x5ea2d8] __vbaFreeVar
005ccc32  test di, di 
005ccc35  je 0x5ccd7f 
005ccc3b  mov eax, dword ptr [0x5e0614] 
005ccc40  test eax, eax 
005ccc42  jne 0x5ccc5d 
005ccc44  mov edi, dword ptr [0x5ea460] 
005ccc4a  push 0x5e0614 
005ccc4f  push 0x4039a8 
005ccc54  call edi 
005ccc56  mov eax, dword ptr [0x5e0614] 
005ccc5b  jmp 0x5ccc63 
005ccc5d  mov edi, dword ptr [0x5ea460] 
005ccc63  mov edx, dword ptr [eax] 
005ccc65  push eax 
005ccc66  call dword ptr [edx + 0x2fc] 
005ccc6c  push eax 
005ccc6d  lea eax, [ebp - 0x1c] 
005ccc70  push eax 
005ccc71  call ebx 
005ccc73  mov esi, eax 
005ccc75  mov ecx, dword ptr [esi] 
005ccc77  push 0x4131a8 
005ccc7c  push esi 
005ccc7d  call dword ptr [ecx + 0x54] 
005ccc80  test eax, eax 
005ccc82  jge 0x5ccc93 
005ccc84  push 0x54 
005ccc86  push 0x40dec4 
005ccc8b  push esi 
005ccc8c  push eax 
005ccc8d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ccc93  lea ecx, [ebp - 0x1c] 
005ccc96  call dword ptr [0x5ea514] __vbaFreeObj
005ccc9c  mov eax, dword ptr [0x5e0614] 
005ccca1  test eax, eax 
005ccca3  jne 0x5cccb1 
005ccca5  push 0x5e0614 
005cccaa  push 0x4039a8 
005cccaf  call edi 
005cccb1  mov esi, dword ptr [0x5e0614] 
005cccb7  mov edx, dword ptr [esi] 
005cccb9  push 0x40f0a8 
005cccbe  push esi 
005cccbf  call dword ptr [edx + 0x1c4] 
005cccc5  test eax, eax 
005cccc7  jge 0x5cccdb 
005cccc9  push 0x1c4 
005cccce  push 0x40e15c 
005cccd3  push esi 
005cccd4  push eax 
005cccd5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cccdb  mov edx, 0x40d580 
005ccce0  lea ecx, [ebp - 0x18] 
005ccce3  call dword ptr [0x5ea474] __vbaStrCopy
005ccce9  lea eax, [ebp - 0x18] 
005cccec  push eax 
005ccced  call 0x5b50f0 
005cccf2  lea ecx, [ebp - 0x18] 
005cccf5  call dword ptr [0x5ea510] __vbaFreeStr
005cccfb  mov eax, dword ptr [0x5e0614] 
005ccd00  test eax, eax 
005ccd02  jne 0x5ccd10 
005ccd04  push 0x5e0614 
005ccd09  push 0x4039a8 
005ccd0e  call edi 
005ccd10  mov esi, dword ptr [0x5e0614] 
005ccd16  sub esp, 0x10 
005ccd19  mov ebx, esp 
005ccd1b  mov ecx, 0xa 
005ccd20  mov dword ptr [ebx], ecx 
005ccd22  mov dword ptr [ebp - 0x3c], ecx 
005ccd25  mov ecx, dword ptr [ebp - 0x48] 
005ccd28  mov dword ptr [ebx + 4], ecx 
005ccd2b  mov eax, 0x80020004 
005ccd30  mov dword ptr [ebx + 8], eax 
005ccd33  mov edx, eax 
005ccd35  mov eax, dword ptr [ebp - 0x40] 
005ccd38  mov dword ptr [ebx + 0xc], eax 
005ccd3b  mov eax, dword ptr [ebp - 0x3c] 
005ccd3e  sub esp, 0x10 
005ccd41  mov ecx, esp 
005ccd43  mov dword ptr [ecx], eax 
005ccd45  mov eax, dword ptr [ebp - 0x38] 
005ccd48  mov dword ptr [ecx + 4], eax 
005ccd4b  mov dword ptr [ebp - 0x34], edx 
005ccd4e  mov edi, dword ptr [esi] 
005ccd50  mov dword ptr [ecx + 8], edx 
005ccd53  mov edx, dword ptr [ebp - 0x30] 
005ccd56  push esi 
005ccd57  mov dword ptr [ecx + 0xc], edx 
005ccd5a  call dword ptr [edi + 0x2b0] 
005ccd60  test eax, eax 
005ccd62  jge 0x5cce02 
005ccd68  push 0x2b0 
005ccd6d  push 0x40e15c 
005ccd72  push esi 
005ccd73  push eax 
005ccd74  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ccd7a  jmp 0x5cce02 
005ccd7f  lea eax, [ebp - 0x50] 
005ccd82  push eax 
005ccd83  mov dword ptr [ebp - 0x50], 0xffffffff 
005ccd8a  call 0x5b5b40 
005ccd8f  sub esp, 0x10 
005ccd92  mov edi, esp 
005ccd94  mov ecx, 2 
005ccd99  mov dword ptr [edi], ecx 
005ccd9b  mov dword ptr [ebp - 0x3c], ecx 
005ccd9e  mov ecx, dword ptr [ebp - 0x38] 
005ccda1  mov dword ptr [edi + 4], ecx 
005ccda4  xor eax, eax 
005ccda6  mov dword ptr [edi + 8], eax 
005ccda9  mov dword ptr [ebp - 0x34], eax 
005ccdac  mov eax, dword ptr [ebp - 0x30] 
005ccdaf  mov dword ptr [edi + 0xc], eax 
005ccdb2  sub esp, 0x10 
005ccdb5  mov ecx, esp 
005ccdb7  mov eax, 2 
005ccdbc  mov dword ptr [ecx], eax 
005ccdbe  mov eax, dword ptr [ebp - 0x48] 
005ccdc1  mov dword ptr [ecx + 4], eax 
005ccdc4  mov eax, dword ptr [esi] 
005ccdc6  push 2 
005ccdc8  mov edx, 0xd 
005ccdcd  mov dword ptr [ecx + 8], edx 
005ccdd0  mov edx, dword ptr [ebp - 0x40] 
005ccdd3  push 5 
005ccdd5  push esi 
005ccdd6  mov dword ptr [ecx + 0xc], edx 
005ccdd9  call dword ptr [eax + 0x34c] 
005ccddf  push eax 
005ccde0  lea ecx, [ebp - 0x1c] 
005ccde3  push ecx 
005ccde4  call ebx 
005ccde6  push eax 
005ccde7  call dword ptr [0x5ea2e4] __vbaLateIdCall
005ccded  add esp, 0x2c 
005ccdf0  lea ecx, [ebp - 0x1c] 
005ccdf3  call dword ptr [0x5ea514] __vbaFreeObj
005ccdf9  mov word ptr [0x5e0072], 0xffff 
005cce02  xor edi, edi 
005cce04  mov dword ptr [ebp - 4], edi 
005cce07  push 0x5cce34 
005cce0c  jmp 0x5cce2a 
005cce0e  lea ecx, [ebp - 0x18] 
005cce11  call dword ptr [0x5ea510] __vbaFreeStr
005cce17  lea ecx, [ebp - 0x1c] 
005cce1a  call dword ptr [0x5ea514] __vbaFreeObj
005cce20  lea ecx, [ebp - 0x2c] 
005cce23  call dword ptr [0x5ea2d8] __vbaFreeVar
005cce29  ret  
005cce2a  lea ecx, [ebp - 0x68] 
005cce2d  jmp dword ptr [0x5ea2d8] __vbaFreeVar
005cce33  ret  
005cce34  mov eax, dword ptr [ebp + 8] 
005cce37  mov edx, dword ptr [eax] 
005cce39  push eax 
005cce3a  call dword ptr [edx + 8] 
005cce3d  mov ecx, dword ptr [ebp - 0x14] 
005cce40  mov eax, dword ptr [ebp - 4] 
005cce43  pop edi 
005cce44  pop esi 
005cce45  mov dword ptr fs:[0], ecx 
005cce4c  pop ebx 
005cce4d  mov esp, ebp 
005cce4f  pop ebp 
005cce50  ret 4 
005cce53  nop  
005cce54  nop  
005cce55  nop  
005cce56  nop  
005cce57  nop  
005cce58  nop  
005cce59  nop  
005cce5a  nop  
005cce5b  nop  
005cce5c  nop  
005cce5d  nop  
005cce5e  nop  
005cce5f  nop  
