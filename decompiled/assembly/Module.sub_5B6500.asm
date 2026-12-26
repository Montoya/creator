005b6500  push ebp 
005b6501  mov ebp, esp 
005b6503  sub esp, 8 
005b6506  push 0x402376 
005b650b  mov eax, dword ptr fs:[0] 
005b6511  push eax 
005b6512  mov dword ptr fs:[0], esp 
005b6519  sub esp, 0x18 
005b651c  mov eax, dword ptr [ebp + 8] 
005b651f  push ebx 
005b6520  push esi 
005b6521  push edi 
005b6522  xor edi, edi 
005b6524  cmp word ptr [eax], -1 
005b6528  mov dword ptr [ebp - 8], esp 
005b652b  mov dword ptr [ebp - 4], 0x401ec0 
005b6532  mov dword ptr [ebp - 0x14], edi 
005b6535  mov dword ptr [ebp - 0x18], edi 
005b6538  mov dword ptr [ebp - 0x1c], edi 
005b653b  jne 0x5b66f9 
005b6541  cmp dword ptr [0x5e0810], edi 
005b6547  jne 0x5b655d 
005b6549  mov ebx, dword ptr [0x5ea460] 
005b654f  push 0x5e0810 
005b6554  push 0x404834 
005b6559  call ebx 
005b655b  jmp 0x5b6563 
005b655d  mov ebx, dword ptr [0x5ea460] 
005b6563  mov esi, dword ptr [0x5e0810] 
005b6569  mov ecx, dword ptr [esi] 
005b656b  lea edx, [ebp - 0x1c] 
005b656e  push edx 
005b656f  push esi 
005b6570  call dword ptr [ecx + 0x1b8] 
005b6576  cmp eax, edi 
005b6578  jge 0x5b6590 
005b657a  mov edi, dword ptr [0x5ea324] 
005b6580  push 0x1b8 
005b6585  push 0x4109a4 
005b658a  push esi 
005b658b  push eax 
005b658c  call edi 
005b658e  jmp 0x5b6596 
005b6590  mov edi, dword ptr [0x5ea324] 
005b6596  cmp word ptr [ebp - 0x1c], 0 
005b659b  jne 0x5b660b 
005b659d  mov eax, dword ptr [0x5e05c4] 
005b65a2  test eax, eax 
005b65a4  jne 0x5b65b2 
005b65a6  push 0x5e05c4 
005b65ab  push 0x4030dc 
005b65b0  call ebx 
005b65b2  mov esi, dword ptr [0x5e05c4] 
005b65b8  mov eax, dword ptr [esi] 
005b65ba  push -1 
005b65bc  push esi 
005b65bd  call dword ptr [eax + 0x1bc] 
005b65c3  test eax, eax 
005b65c5  jge 0x5b65d5 
005b65c7  push 0x1bc 
005b65cc  push 0x40d7d4 
005b65d1  push esi 
005b65d2  push eax 
005b65d3  call edi 
005b65d5  mov eax, dword ptr [0x5e05c4] 
005b65da  test eax, eax 
005b65dc  jne 0x5b65ea 
005b65de  push 0x5e05c4 
005b65e3  push 0x4030dc 
005b65e8  call ebx 
005b65ea  mov esi, dword ptr [0x5e05c4] 
005b65f0  mov ecx, dword ptr [esi] 
005b65f2  push esi 
005b65f3  call dword ptr [ecx + 0x2a0] 
005b65f9  test eax, eax 
005b65fb  jge 0x5b660b 
005b65fd  push 0x2a0 
005b6602  push 0x40d7d4 
005b6607  push esi 
005b6608  push eax 
005b6609  call edi 
005b660b  mov eax, dword ptr [0x5e05b0] 
005b6610  test eax, eax 
005b6612  jne 0x5b6620 
005b6614  push 0x5e05b0 
005b6619  push 0x40802c 
005b661e  call ebx 
005b6620  mov esi, dword ptr [0x5e05b0] 
005b6626  mov edx, dword ptr [esi] 
005b6628  push 0 
005b662a  push esi 
005b662b  call dword ptr [edx + 0x1bc] 
005b6631  test eax, eax 
005b6633  jge 0x5b6643 
005b6635  push 0x1bc 
005b663a  push 0x40d1d0 
005b663f  push esi 
005b6640  push eax 
005b6641  call edi 
005b6643  mov eax, dword ptr [0x5e0600] 
005b6648  test eax, eax 
005b664a  jne 0x5b6658 
005b664c  push 0x5e0600 
005b6651  push 0x40a204 
005b6656  call ebx 
005b6658  mov esi, dword ptr [0x5e0600] 
005b665e  mov eax, dword ptr [esi] 
005b6660  push 0 
005b6662  push esi 
005b6663  call dword ptr [eax + 0x1bc] 
005b6669  test eax, eax 
005b666b  jge 0x5b667b 
005b666d  push 0x1bc 
005b6672  push 0x40dafc 
005b6677  push esi 
005b6678  push eax 
005b6679  call edi 
005b667b  mov eax, dword ptr [0x5e05d8] 
005b6680  test eax, eax 
005b6682  jne 0x5b6690 
005b6684  push 0x5e05d8 
005b6689  push 0x403f60 
005b668e  call ebx 
005b6690  mov esi, dword ptr [0x5e05d8] 
005b6696  mov ecx, dword ptr [esi] 
005b6698  push 0 
005b669a  push esi 
005b669b  call dword ptr [ecx + 0x1bc] 
005b66a1  test eax, eax 
005b66a3  jge 0x5b66b3 
005b66a5  push 0x1bc 
005b66aa  push 0x40d840 
005b66af  push esi 
005b66b0  push eax 
005b66b1  call edi 
005b66b3  mov eax, dword ptr [0x5e0588] 
005b66b8  test eax, eax 
005b66ba  jne 0x5b66c8 
005b66bc  push 0x5e0588 
005b66c1  push 0x4090f8 
005b66c6  call ebx 
005b66c8  mov esi, dword ptr [0x5e0588] 
005b66ce  mov edx, dword ptr [esi] 
005b66d0  push 0 
005b66d2  push esi 
005b66d3  call dword ptr [edx + 0x1bc] 
005b66d9  test eax, eax 
005b66db  jge 0x5b690b 
005b66e1  push 0x1bc 
005b66e6  push 0x40cc6c 
005b66eb  push esi 
005b66ec  push eax 
005b66ed  call edi 
005b66ef  push 0x5b6927 
005b66f4  jmp 0x5b6926 
005b66f9  cmp dword ptr [0x5e05b0], edi 
005b66ff  jne 0x5b6715 
005b6701  mov ebx, dword ptr [0x5ea460] 
005b6707  push 0x5e05b0 
005b670c  push 0x40802c 
005b6711  call ebx 
005b6713  jmp 0x5b671b 
005b6715  mov ebx, dword ptr [0x5ea460] 
005b671b  mov esi, dword ptr [0x5e05b0] 
005b6721  mov eax, dword ptr [esi] 
005b6723  push -1 
005b6725  push esi 
005b6726  call dword ptr [eax + 0x1bc] 
005b672c  cmp eax, edi 
005b672e  jge 0x5b6746 
005b6730  mov edi, dword ptr [0x5ea324] 
005b6736  push 0x1bc 
005b673b  push 0x40d1d0 
005b6740  push esi 
005b6741  push eax 
005b6742  call edi 
005b6744  jmp 0x5b674c 
005b6746  mov edi, dword ptr [0x5ea324] 
005b674c  mov eax, dword ptr [0x5e0600] 
005b6751  test eax, eax 
005b6753  jne 0x5b6761 
005b6755  push 0x5e0600 
005b675a  push 0x40a204 
005b675f  call ebx 
005b6761  mov esi, dword ptr [0x5e0600] 
005b6767  mov ecx, dword ptr [esi] 
005b6769  push -1 
005b676b  push esi 
005b676c  call dword ptr [ecx + 0x1bc] 
005b6772  test eax, eax 
005b6774  jge 0x5b6784 
005b6776  push 0x1bc 
005b677b  push 0x40dafc 
005b6780  push esi 
005b6781  push eax 
005b6782  call edi 
005b6784  mov eax, dword ptr [0x5e05d8] 
005b6789  test eax, eax 
005b678b  jne 0x5b6799 
005b678d  push 0x5e05d8 
005b6792  push 0x403f60 
005b6797  call ebx 
005b6799  mov esi, dword ptr [0x5e05d8] 
005b679f  mov edx, dword ptr [esi] 
005b67a1  push -1 
005b67a3  push esi 
005b67a4  call dword ptr [edx + 0x1bc] 
005b67aa  test eax, eax 
005b67ac  jge 0x5b67bc 
005b67ae  push 0x1bc 
005b67b3  push 0x40d840 
005b67b8  push esi 
005b67b9  push eax 
005b67ba  call edi 
005b67bc  mov eax, dword ptr [0x5e0588] 
005b67c1  test eax, eax 
005b67c3  jne 0x5b67d1 
005b67c5  push 0x5e0588 
005b67ca  push 0x4090f8 
005b67cf  call ebx 
005b67d1  mov esi, dword ptr [0x5e0588] 
005b67d7  mov eax, dword ptr [esi] 
005b67d9  push -1 
005b67db  push esi 
005b67dc  call dword ptr [eax + 0x1bc] 
005b67e2  test eax, eax 
005b67e4  jge 0x5b67f4 
005b67e6  push 0x1bc 
005b67eb  push 0x40cc6c 
005b67f0  push esi 
005b67f1  push eax 
005b67f2  call edi 
005b67f4  mov eax, dword ptr [0x5e05c4] 
005b67f9  test eax, eax 
005b67fb  jne 0x5b6809 
005b67fd  push 0x5e05c4 
005b6802  push 0x4030dc 
005b6807  call ebx 
005b6809  mov esi, dword ptr [0x5e05c4] 
005b680f  mov ecx, dword ptr [esi] 
005b6811  push 0 
005b6813  push esi 
005b6814  call dword ptr [ecx + 0x1bc] 
005b681a  test eax, eax 
005b681c  jge 0x5b682c 
005b681e  push 0x1bc 
005b6823  push 0x40d7d4 
005b6828  push esi 
005b6829  push eax 
005b682a  call edi 
005b682c  mov eax, dword ptr [0x5e05c4] 
005b6831  test eax, eax 
005b6833  jne 0x5b6846 
005b6835  push 0x5e05c4 
005b683a  push 0x4030dc 
005b683f  call ebx 
005b6841  mov eax, dword ptr [0x5e05c4] 
005b6846  mov edx, dword ptr [eax] 
005b6848  push eax 
005b6849  call dword ptr [edx + 0x2fc] 
005b684f  mov edi, dword ptr [0x5ea358] 
005b6855  push eax 
005b6856  lea eax, [ebp - 0x18] 
005b6859  push eax 
005b685a  call edi 
005b685c  push 0x41138c 
005b6861  mov esi, eax 
005b6863  mov ebx, dword ptr [esi] 
005b6865  push 0 
005b6867  call dword ptr [0x5ea4ec] __vbaCastObj
005b686d  push eax 
005b686e  lea ecx, [ebp - 0x14] 
005b6871  push ecx 
005b6872  call edi 
005b6874  push eax 
005b6875  push esi 
005b6876  call dword ptr [ebx + 0x5c] 
005b6879  test eax, eax 
005b687b  jge 0x5b688c 
005b687d  push 0x5c 
005b687f  push 0x40c980 
005b6884  push esi 
005b6885  push eax 
005b6886  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b688c  lea edx, [ebp - 0x18] 
005b688f  push edx 
005b6890  lea eax, [ebp - 0x14] 
005b6893  push eax 
005b6894  push 2 
005b6896  call dword ptr [0x5ea300] __vbaFreeObjList
005b689c  mov eax, dword ptr [0x5e136c] 
005b68a1  add esp, 0xc 
005b68a4  test eax, eax 
005b68a6  jne 0x5b68b8 
005b68a8  push 0x5e136c 
005b68ad  push 0x40c8e8 
005b68b2  call dword ptr [0x5ea460] __vbaNew2
005b68b8  mov eax, dword ptr [0x5e05c4] 
005b68bd  test eax, eax 
005b68bf  mov esi, dword ptr [0x5e136c] 
005b68c5  jne 0x5b68d7 
005b68c7  push 0x5e05c4 
005b68cc  push 0x4030dc 
005b68d1  call dword ptr [0x5ea460] __vbaNew2
005b68d7  mov ecx, dword ptr [0x5e05c4] 
005b68dd  mov edi, dword ptr [esi] 
005b68df  push ecx 
005b68e0  lea edx, [ebp - 0x14] 
005b68e3  push edx 
005b68e4  call dword ptr [0x5ea364] __vbaObjSetAddref
005b68ea  push eax 
005b68eb  push esi 
005b68ec  call dword ptr [edi + 0x10] 
005b68ef  test eax, eax 
005b68f1  jge 0x5b6902 
005b68f3  push 0x10 
005b68f5  push 0x40c8d8 
005b68fa  push esi 
005b68fb  push eax 
005b68fc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b6902  lea ecx, [ebp - 0x14] 
005b6905  call dword ptr [0x5ea514] __vbaFreeObj
005b690b  push 0x5b6927 
005b6910  jmp 0x5b6926 
005b6912  lea eax, [ebp - 0x18] 
005b6915  push eax 
005b6916  lea ecx, [ebp - 0x14] 
005b6919  push ecx 
005b691a  push 2 
005b691c  call dword ptr [0x5ea300] __vbaFreeObjList
005b6922  add esp, 0xc 
005b6925  ret  
005b6926  ret  
005b6927  mov ecx, dword ptr [ebp - 0x10] 
005b692a  pop edi 
005b692b  pop esi 
005b692c  mov dword ptr fs:[0], ecx 
005b6933  pop ebx 
005b6934  mov esp, ebp 
005b6936  pop ebp 
005b6937  ret 4 
005b693a  nop  
005b693b  nop  
005b693c  nop  
005b693d  nop  
005b693e  nop  
005b693f  nop  
