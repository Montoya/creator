005d5540  push ebp 
005d5541  mov ebp, esp 
005d5543  sub esp, 0xc 
005d5546  push 0x402376 
005d554b  mov eax, dword ptr fs:[0] 
005d5551  push eax 
005d5552  mov dword ptr fs:[0], esp 
005d5559  sub esp, 0x80 
005d555f  push ebx 
005d5560  push esi 
005d5561  mov esi, dword ptr [ebp + 8] 
005d5564  push edi 
005d5565  mov eax, esi 
005d5567  and esi, 0xfffffffe 
005d556a  mov ecx, dword ptr [esi] 
005d556c  mov dword ptr [ebp - 0xc], esp 
005d556f  and eax, 1 
005d5572  mov dword ptr [ebp - 8], 0x4021c8 
005d5579  push esi 
005d557a  mov dword ptr [ebp - 4], eax 
005d557d  mov dword ptr [ebp + 8], esi 
005d5580  call dword ptr [ecx + 4] 
005d5583  mov edx, dword ptr [esi] 
005d5585  xor ebx, ebx 
005d5587  push esi 
005d5588  mov dword ptr [ebp - 0x18], ebx 
005d558b  mov dword ptr [ebp - 0x1c], ebx 
005d558e  mov dword ptr [ebp - 0x20], ebx 
005d5591  mov dword ptr [ebp - 0x24], ebx 
005d5594  mov dword ptr [ebp - 0x28], ebx 
005d5597  mov dword ptr [ebp - 0x2c], ebx 
005d559a  mov dword ptr [ebp - 0x30], ebx 
005d559d  mov dword ptr [ebp - 0x40], ebx 
005d55a0  mov dword ptr [ebp - 0x50], ebx 
005d55a3  call dword ptr [edx + 0x344] 
005d55a9  mov edi, dword ptr [0x5ea358] 
005d55af  push eax 
005d55b0  lea eax, [ebp - 0x28] 
005d55b3  push eax 
005d55b4  call edi 
005d55b6  mov ecx, dword ptr [eax] 
005d55b8  lea edx, [ebp - 0x2c] 
005d55bb  push edx 
005d55bc  push ebx 
005d55bd  push eax 
005d55be  mov dword ptr [ebp - 0x74], eax 
005d55c1  call dword ptr [ecx + 0x40] 
005d55c4  cmp eax, ebx 
005d55c6  jge 0x5d55da 
005d55c8  mov ecx, dword ptr [ebp - 0x74] 
005d55cb  push 0x40 
005d55cd  push 0x40dadc 
005d55d2  push ecx 
005d55d3  push eax 
005d55d4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d55da  mov edx, dword ptr [ebp - 0x2c] 
005d55dd  mov eax, dword ptr [esi] 
005d55df  push 0x40c928 
005d55e4  push ebx 
005d55e5  push 4 
005d55e7  push esi 
005d55e8  mov dword ptr [ebp - 0x7c], edx 
005d55eb  call dword ptr [eax + 0x36c] 
005d55f1  push eax 
005d55f2  lea ecx, [ebp - 0x18] 
005d55f5  push ecx 
005d55f6  call edi 
005d55f8  push eax 
005d55f9  lea edx, [ebp - 0x40] 
005d55fc  push edx 
005d55fd  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d5603  add esp, 0x10 
005d5606  push eax 
005d5607  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d560d  push eax 
005d560e  lea eax, [ebp - 0x1c] 
005d5611  push eax 
005d5612  call edi 
005d5614  mov ebx, eax 
005d5616  lea edx, [ebp - 0x20] 
005d5619  push edx 
005d561a  lea eax, [ebp - 0x50] 
005d561d  push eax 
005d561e  mov dword ptr [ebp - 0x48], 0x1f 
005d5625  mov dword ptr [ebp - 0x50], 2 
005d562c  mov ecx, dword ptr [ebx] 
005d562e  push ebx 
005d562f  call dword ptr [ecx + 0x24] 
005d5632  test eax, eax 
005d5634  jge 0x5d5645 
005d5636  push 0x24 
005d5638  push 0x40c928 
005d563d  push ebx 
005d563e  push eax 
005d563f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d5645  mov eax, dword ptr [ebp - 0x20] 
005d5648  mov ecx, dword ptr [eax] 
005d564a  lea edx, [ebp - 0x24] 
005d564d  push edx 
005d564e  push eax 
005d564f  mov ebx, eax 
005d5651  call dword ptr [ecx + 0x34] 
005d5654  test eax, eax 
005d5656  jge 0x5d5667 
005d5658  push 0x34 
005d565a  push 0x40c970 
005d565f  push ebx 
005d5660  push eax 
005d5661  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d5667  mov eax, dword ptr [ebp - 0x24] 
005d566a  mov ecx, dword ptr [ebp - 0x7c] 
005d566d  push eax 
005d566e  lea edx, [ebp - 0x30] 
005d5671  mov dword ptr [ebp - 0x24], 0 
005d5678  mov ebx, dword ptr [ecx] 
005d567a  push edx 
005d567b  call edi 
005d567d  push eax 
005d567e  mov dword ptr [ebp - 0x94], ebx 
005d5684  mov ebx, dword ptr [ebp - 0x7c] 
005d5687  mov eax, dword ptr [ebp - 0x94] 
005d568d  push ebx 
005d568e  call dword ptr [eax + 0x5c] 
005d5691  test eax, eax 
005d5693  jge 0x5d56a4 
005d5695  push 0x5c 
005d5697  push 0x40c980 
005d569c  push ebx 
005d569d  push eax 
005d569e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d56a4  lea ecx, [ebp - 0x2c] 
005d56a7  push ecx 
005d56a8  lea edx, [ebp - 0x30] 
005d56ab  push edx 
005d56ac  lea eax, [ebp - 0x28] 
005d56af  push eax 
005d56b0  lea ecx, [ebp - 0x20] 
005d56b3  push ecx 
005d56b4  lea edx, [ebp - 0x1c] 
005d56b7  push edx 
005d56b8  lea eax, [ebp - 0x18] 
005d56bb  push eax 
005d56bc  push 6 
005d56be  call dword ptr [0x5ea300] __vbaFreeObjList
005d56c4  add esp, 0x1c 
005d56c7  lea ecx, [ebp - 0x50] 
005d56ca  push ecx 
005d56cb  lea edx, [ebp - 0x40] 
005d56ce  push edx 
005d56cf  push 2 
005d56d1  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d56d7  mov eax, dword ptr [esi] 
005d56d9  add esp, 0xc 
005d56dc  push esi 
005d56dd  call dword ptr [eax + 0x344] 
005d56e3  push eax 
005d56e4  lea ecx, [ebp - 0x28] 
005d56e7  push ecx 
005d56e8  call edi 
005d56ea  mov ebx, eax 
005d56ec  mov edx, dword ptr [ebx] 
005d56ee  lea eax, [ebp - 0x2c] 
005d56f1  push eax 
005d56f2  push 1 
005d56f4  push ebx 
005d56f5  call dword ptr [edx + 0x40] 
005d56f8  test eax, eax 
005d56fa  jge 0x5d570b 
005d56fc  push 0x40 
005d56fe  push 0x40dadc 
005d5703  push ebx 
005d5704  push eax 
005d5705  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d570b  mov ecx, dword ptr [esi] 
005d570d  mov ebx, dword ptr [ebp - 0x2c] 
005d5710  push 0x40c928 
005d5715  push 0 
005d5717  push 4 
005d5719  push esi 
005d571a  call dword ptr [ecx + 0x36c] 
005d5720  push eax 
005d5721  lea edx, [ebp - 0x18] 
005d5724  push edx 
005d5725  call edi 
005d5727  push eax 
005d5728  lea eax, [ebp - 0x40] 
005d572b  push eax 
005d572c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d5732  add esp, 0x10 
005d5735  push eax 
005d5736  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d573c  push eax 
005d573d  lea ecx, [ebp - 0x1c] 
005d5740  push ecx 
005d5741  call edi 
005d5743  mov esi, eax 
005d5745  lea eax, [ebp - 0x20] 
005d5748  push eax 
005d5749  lea ecx, [ebp - 0x50] 
005d574c  push ecx 
005d574d  mov dword ptr [ebp - 0x48], 0x1d 
005d5754  mov dword ptr [ebp - 0x50], 2 
005d575b  mov edx, dword ptr [esi] 
005d575d  push esi 
005d575e  call dword ptr [edx + 0x24] 
005d5761  test eax, eax 
005d5763  jge 0x5d5774 
005d5765  push 0x24 
005d5767  push 0x40c928 
005d576c  push esi 
005d576d  push eax 
005d576e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d5774  mov eax, dword ptr [ebp - 0x20] 
005d5777  mov edx, dword ptr [eax] 
005d5779  lea ecx, [ebp - 0x24] 
005d577c  push ecx 
005d577d  push eax 
005d577e  mov esi, eax 
005d5780  call dword ptr [edx + 0x34] 
005d5783  test eax, eax 
005d5785  jge 0x5d5796 
005d5787  push 0x34 
005d5789  push 0x40c970 
005d578e  push esi 
005d578f  push eax 
005d5790  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d5796  mov eax, dword ptr [ebp - 0x24] 
005d5799  push eax 
005d579a  lea edx, [ebp - 0x30] 
005d579d  mov dword ptr [ebp - 0x24], 0 
005d57a4  mov esi, dword ptr [ebx] 
005d57a6  push edx 
005d57a7  call edi 
005d57a9  push eax 
005d57aa  push ebx 
005d57ab  call dword ptr [esi + 0x5c] 
005d57ae  test eax, eax 
005d57b0  jge 0x5d57c1 
005d57b2  push 0x5c 
005d57b4  push 0x40c980 
005d57b9  push ebx 
005d57ba  push eax 
005d57bb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d57c1  lea eax, [ebp - 0x2c] 
005d57c4  push eax 
005d57c5  lea ecx, [ebp - 0x30] 
005d57c8  push ecx 
005d57c9  lea edx, [ebp - 0x28] 
005d57cc  push edx 
005d57cd  lea eax, [ebp - 0x20] 
005d57d0  push eax 
005d57d1  lea ecx, [ebp - 0x1c] 
005d57d4  push ecx 
005d57d5  lea edx, [ebp - 0x18] 
005d57d8  push edx 
005d57d9  push 6 
005d57db  call dword ptr [0x5ea300] __vbaFreeObjList
005d57e1  add esp, 0x1c 
005d57e4  lea eax, [ebp - 0x50] 
005d57e7  push eax 
005d57e8  lea ecx, [ebp - 0x40] 
005d57eb  push ecx 
005d57ec  push 2 
005d57ee  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d57f4  add esp, 0xc 
005d57f7  mov dword ptr [ebp - 4], 0 
005d57fe  push 0x5d5841 
005d5803  jmp 0x5d5840 
005d5805  lea edx, [ebp - 0x30] 
005d5808  push edx 
005d5809  lea eax, [ebp - 0x2c] 
005d580c  push eax 
005d580d  lea ecx, [ebp - 0x28] 
005d5810  push ecx 
005d5811  lea edx, [ebp - 0x24] 
005d5814  push edx 
005d5815  lea eax, [ebp - 0x20] 
005d5818  push eax 
005d5819  lea ecx, [ebp - 0x1c] 
005d581c  push ecx 
005d581d  lea edx, [ebp - 0x18] 
005d5820  push edx 
005d5821  push 7 
005d5823  call dword ptr [0x5ea300] __vbaFreeObjList
005d5829  add esp, 0x20 
005d582c  lea eax, [ebp - 0x50] 
005d582f  push eax 
005d5830  lea ecx, [ebp - 0x40] 
005d5833  push ecx 
005d5834  push 2 
005d5836  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d583c  add esp, 0xc 
005d583f  ret  
005d5840  ret  
005d5841  mov eax, dword ptr [ebp + 8] 
005d5844  mov edx, dword ptr [eax] 
005d5846  push eax 
005d5847  call dword ptr [edx + 8] 
005d584a  mov ecx, dword ptr [ebp - 0x14] 
005d584d  mov eax, dword ptr [ebp - 4] 
005d5850  pop edi 
005d5851  pop esi 
005d5852  mov dword ptr fs:[0], ecx 
005d5859  pop ebx 
005d585a  mov esp, ebp 
005d585c  pop ebp 
005d585d  ret 0x18 
