005595a0  push ebp 
005595a1  mov ebp, esp 
005595a3  sub esp, 0xc 
005595a6  push 0x402376 
005595ab  mov eax, dword ptr fs:[0] 
005595b1  push eax 
005595b2  mov dword ptr fs:[0], esp 
005595b9  sub esp, 0x80 
005595bf  push ebx 
005595c0  push esi 
005595c1  mov esi, dword ptr [ebp + 8] 
005595c4  push edi 
005595c5  mov eax, esi 
005595c7  and esi, 0xfffffffe 
005595ca  mov ecx, dword ptr [esi] 
005595cc  mov dword ptr [ebp - 0xc], esp 
005595cf  and eax, 1 
005595d2  mov dword ptr [ebp - 8], 0x401110 
005595d9  push esi 
005595da  mov dword ptr [ebp - 4], eax 
005595dd  mov dword ptr [ebp + 8], esi 
005595e0  call dword ptr [ecx + 4] 
005595e3  mov edx, dword ptr [ebp + 0x10] 
005595e6  xor eax, eax 
005595e8  cmp word ptr [edx], 1 
005595ec  mov dword ptr [ebp - 0x18], eax 
005595ef  mov dword ptr [ebp - 0x1c], eax 
005595f2  mov dword ptr [ebp - 0x20], eax 
005595f5  mov dword ptr [ebp - 0x24], eax 
005595f8  mov dword ptr [ebp - 0x28], eax 
005595fb  mov dword ptr [ebp - 0x2c], eax 
005595fe  mov dword ptr [ebp - 0x30], eax 
00559601  mov dword ptr [ebp - 0x40], eax 
00559604  mov dword ptr [ebp - 0x50], eax 
00559607  jne 0x5598d0 
0055960d  mov ecx, dword ptr [ebp + 0xc] 
00559610  movsx ecx, word ptr [ecx] 
00559613  sub ecx, eax 
00559615  je 0x559775 
0055961b  dec ecx 
0055961c  jne 0x5598d0 
00559622  mov edx, dword ptr [esi] 
00559624  push esi 
00559625  call dword ptr [edx + 0x2fc] 
0055962b  mov edi, dword ptr [0x5ea358] 
00559631  push eax 
00559632  lea eax, [ebp - 0x18] 
00559635  push eax 
00559636  call edi 
00559638  mov ebx, eax 
0055963a  mov ecx, dword ptr [ebx] 
0055963c  push 0 
0055963e  push ebx 
0055963f  call dword ptr [ecx + 0x5c] 
00559642  test eax, eax 
00559644  jge 0x559655 
00559646  push 0x5c 
00559648  push 0x40e0fc 
0055964d  push ebx 
0055964e  push eax 
0055964f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00559655  lea ecx, [ebp - 0x18] 
00559658  call dword ptr [0x5ea514] __vbaFreeObj
0055965e  mov edx, dword ptr [esi] 
00559660  push esi 
00559661  call dword ptr [edx + 0x304] 
00559667  push eax 
00559668  lea eax, [ebp - 0x28] 
0055966b  push eax 
0055966c  call edi 
0055966e  lea edx, [ebp - 0x2c] 
00559671  push edx 
00559672  mov ebx, eax 
00559674  mov ecx, dword ptr [ebx] 
00559676  push 1 
00559678  push ebx 
00559679  call dword ptr [ecx + 0x40] 
0055967c  test eax, eax 
0055967e  jge 0x55968f 
00559680  push 0x40 
00559682  push 0x40dadc 
00559687  push ebx 
00559688  push eax 
00559689  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055968f  mov eax, dword ptr [esi] 
00559691  mov ebx, dword ptr [ebp - 0x2c] 
00559694  push 0x40c928 
00559699  push 0 
0055969b  push 4 
0055969d  push esi 
0055969e  call dword ptr [eax + 0x314] 
005596a4  push eax 
005596a5  lea ecx, [ebp - 0x18] 
005596a8  push ecx 
005596a9  call edi 
005596ab  push eax 
005596ac  lea edx, [ebp - 0x40] 
005596af  push edx 
005596b0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005596b6  add esp, 0x10 
005596b9  push eax 
005596ba  call dword ptr [0x5ea3d4] __vbaCastObjVar
005596c0  push eax 
005596c1  lea eax, [ebp - 0x1c] 
005596c4  push eax 
005596c5  call edi 
005596c7  mov esi, eax 
005596c9  lea edx, [ebp - 0x20] 
005596cc  push edx 
005596cd  lea eax, [ebp - 0x50] 
005596d0  push eax 
005596d1  mov dword ptr [ebp - 0x48], 3 
005596d8  mov dword ptr [ebp - 0x50], 2 
005596df  mov ecx, dword ptr [esi] 
005596e1  push esi 
005596e2  call dword ptr [ecx + 0x24] 
005596e5  test eax, eax 
005596e7  jge 0x5596f8 
005596e9  push 0x24 
005596eb  push 0x40c928 
005596f0  push esi 
005596f1  push eax 
005596f2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005596f8  mov eax, dword ptr [ebp - 0x20] 
005596fb  mov ecx, dword ptr [eax] 
005596fd  lea edx, [ebp - 0x24] 
00559700  push edx 
00559701  push eax 
00559702  mov esi, eax 
00559704  call dword ptr [ecx + 0x34] 
00559707  test eax, eax 
00559709  jge 0x55971a 
0055970b  push 0x34 
0055970d  push 0x40c970 
00559712  push esi 
00559713  push eax 
00559714  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055971a  mov eax, dword ptr [ebp - 0x24] 
0055971d  push eax 
0055971e  lea eax, [ebp - 0x30] 
00559721  mov dword ptr [ebp - 0x24], 0 
00559728  mov esi, dword ptr [ebx] 
0055972a  push eax 
0055972b  call edi 
0055972d  push eax 
0055972e  push ebx 
0055972f  call dword ptr [esi + 0x64] 
00559732  test eax, eax 
00559734  jge 0x559745 
00559736  push 0x64 
00559738  push 0x40d8e0 
0055973d  push ebx 
0055973e  push eax 
0055973f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00559745  lea ecx, [ebp - 0x2c] 
00559748  push ecx 
00559749  lea edx, [ebp - 0x30] 
0055974c  push edx 
0055974d  lea eax, [ebp - 0x28] 
00559750  push eax 
00559751  lea ecx, [ebp - 0x20] 
00559754  push ecx 
00559755  lea edx, [ebp - 0x1c] 
00559758  push edx 
00559759  lea eax, [ebp - 0x18] 
0055975c  push eax 
0055975d  push 6 
0055975f  call dword ptr [0x5ea300] __vbaFreeObjList
00559765  add esp, 0x1c 
00559768  lea ecx, [ebp - 0x50] 
0055976b  push ecx 
0055976c  lea edx, [ebp - 0x40] 
0055976f  push edx 
00559770  jmp 0x5598c3 
00559775  mov eax, dword ptr [esi] 
00559777  push esi 
00559778  call dword ptr [eax + 0x300] 
0055977e  mov edi, dword ptr [0x5ea358] 
00559784  push eax 
00559785  lea ecx, [ebp - 0x18] 
00559788  push ecx 
00559789  call edi 
0055978b  mov ebx, eax 
0055978d  mov edx, dword ptr [ebx] 
0055978f  push 0 
00559791  push ebx 
00559792  call dword ptr [edx + 0x5c] 
00559795  test eax, eax 
00559797  jge 0x5597a8 
00559799  push 0x5c 
0055979b  push 0x40e0fc 
005597a0  push ebx 
005597a1  push eax 
005597a2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005597a8  lea ecx, [ebp - 0x18] 
005597ab  call dword ptr [0x5ea514] __vbaFreeObj
005597b1  mov eax, dword ptr [esi] 
005597b3  push esi 
005597b4  call dword ptr [eax + 0x304] 
005597ba  push eax 
005597bb  lea ecx, [ebp - 0x28] 
005597be  push ecx 
005597bf  call edi 
005597c1  mov ebx, eax 
005597c3  mov edx, dword ptr [ebx] 
005597c5  lea eax, [ebp - 0x2c] 
005597c8  push eax 
005597c9  push 0 
005597cb  push ebx 
005597cc  call dword ptr [edx + 0x40] 
005597cf  test eax, eax 
005597d1  jge 0x5597e2 
005597d3  push 0x40 
005597d5  push 0x40dadc 
005597da  push ebx 
005597db  push eax 
005597dc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005597e2  mov ecx, dword ptr [esi] 
005597e4  mov ebx, dword ptr [ebp - 0x2c] 
005597e7  push 0x40c928 
005597ec  push 0 
005597ee  push 4 
005597f0  push esi 
005597f1  call dword ptr [ecx + 0x314] 
005597f7  push eax 
005597f8  lea edx, [ebp - 0x18] 
005597fb  push edx 
005597fc  call edi 
005597fe  push eax 
005597ff  lea eax, [ebp - 0x40] 
00559802  push eax 
00559803  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00559809  add esp, 0x10 
0055980c  push eax 
0055980d  call dword ptr [0x5ea3d4] __vbaCastObjVar
00559813  push eax 
00559814  lea ecx, [ebp - 0x1c] 
00559817  push ecx 
00559818  call edi 
0055981a  mov esi, eax 
0055981c  lea eax, [ebp - 0x20] 
0055981f  push eax 
00559820  lea ecx, [ebp - 0x50] 
00559823  push ecx 
00559824  mov dword ptr [ebp - 0x48], 1 
0055982b  mov dword ptr [ebp - 0x50], 2 
00559832  mov edx, dword ptr [esi] 
00559834  push esi 
00559835  call dword ptr [edx + 0x24] 
00559838  test eax, eax 
0055983a  jge 0x55984b 
0055983c  push 0x24 
0055983e  push 0x40c928 
00559843  push esi 
00559844  push eax 
00559845  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055984b  mov eax, dword ptr [ebp - 0x20] 
0055984e  mov edx, dword ptr [eax] 
00559850  lea ecx, [ebp - 0x24] 
00559853  push ecx 
00559854  push eax 
00559855  mov esi, eax 
00559857  call dword ptr [edx + 0x34] 
0055985a  test eax, eax 
0055985c  jge 0x55986d 
0055985e  push 0x34 
00559860  push 0x40c970 
00559865  push esi 
00559866  push eax 
00559867  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055986d  mov eax, dword ptr [ebp - 0x24] 
00559870  push eax 
00559871  lea edx, [ebp - 0x30] 
00559874  mov dword ptr [ebp - 0x24], 0 
0055987b  mov esi, dword ptr [ebx] 
0055987d  push edx 
0055987e  call edi 
00559880  push eax 
00559881  push ebx 
00559882  call dword ptr [esi + 0x64] 
00559885  test eax, eax 
00559887  jge 0x559898 
00559889  push 0x64 
0055988b  push 0x40d8e0 
00559890  push ebx 
00559891  push eax 
00559892  call dword ptr [0x5ea324] __vbaHresultCheckObj
00559898  lea eax, [ebp - 0x2c] 
0055989b  push eax 
0055989c  lea ecx, [ebp - 0x30] 
0055989f  push ecx 
005598a0  lea edx, [ebp - 0x28] 
005598a3  push edx 
005598a4  lea eax, [ebp - 0x20] 
005598a7  push eax 
005598a8  lea ecx, [ebp - 0x1c] 
005598ab  push ecx 
005598ac  lea edx, [ebp - 0x18] 
005598af  push edx 
005598b0  push 6 
005598b2  call dword ptr [0x5ea300] __vbaFreeObjList
005598b8  add esp, 0x1c 
005598bb  lea eax, [ebp - 0x50] 
005598be  push eax 
005598bf  lea ecx, [ebp - 0x40] 
005598c2  push ecx 
005598c3  push 2 
005598c5  call dword ptr [0x5ea2f0] __vbaFreeVarList
005598cb  add esp, 0xc 
005598ce  xor eax, eax 
005598d0  mov dword ptr [ebp - 4], eax 
005598d3  push 0x559916 
005598d8  jmp 0x559915 
005598da  lea edx, [ebp - 0x30] 
005598dd  push edx 
005598de  lea eax, [ebp - 0x2c] 
005598e1  push eax 
005598e2  lea ecx, [ebp - 0x28] 
005598e5  push ecx 
005598e6  lea edx, [ebp - 0x24] 
005598e9  push edx 
005598ea  lea eax, [ebp - 0x20] 
005598ed  push eax 
005598ee  lea ecx, [ebp - 0x1c] 
005598f1  push ecx 
005598f2  lea edx, [ebp - 0x18] 
005598f5  push edx 
005598f6  push 7 
005598f8  call dword ptr [0x5ea300] __vbaFreeObjList
005598fe  add esp, 0x20 
00559901  lea eax, [ebp - 0x50] 
00559904  push eax 
00559905  lea ecx, [ebp - 0x40] 
00559908  push ecx 
00559909  push 2 
0055990b  call dword ptr [0x5ea2f0] __vbaFreeVarList
00559911  add esp, 0xc 
00559914  ret  
00559915  ret  
00559916  mov eax, dword ptr [ebp + 8] 
00559919  mov edx, dword ptr [eax] 
0055991b  push eax 
0055991c  call dword ptr [edx + 8] 
0055991f  mov ecx, dword ptr [ebp - 0x14] 
00559922  mov eax, dword ptr [ebp - 4] 
00559925  pop edi 
00559926  pop esi 
00559927  mov dword ptr fs:[0], ecx 
0055992e  pop ebx 
0055992f  mov esp, ebp 
00559931  pop ebp 
00559932  ret 0x18 
00559935  nop  
00559936  nop  
00559937  nop  
00559938  nop  
00559939  nop  
0055993a  nop  
0055993b  nop  
0055993c  nop  
0055993d  nop  
0055993e  nop  
0055993f  nop  
