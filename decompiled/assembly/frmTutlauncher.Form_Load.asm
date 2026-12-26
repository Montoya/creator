0059a270  push ebp 
0059a271  mov ebp, esp 
0059a273  sub esp, 0xc 
0059a276  push 0x402376 
0059a27b  mov eax, dword ptr fs:[0] 
0059a281  push eax 
0059a282  mov dword ptr fs:[0], esp 
0059a289  sub esp, 0xd0 
0059a28f  push ebx 
0059a290  push esi 
0059a291  mov esi, dword ptr [ebp + 8] 
0059a294  push edi 
0059a295  mov eax, esi 
0059a297  and esi, 0xfffffffe 
0059a29a  mov ecx, dword ptr [esi] 
0059a29c  mov dword ptr [ebp - 0xc], esp 
0059a29f  and eax, 1 
0059a2a2  mov dword ptr [ebp - 8], 0x401a70 
0059a2a9  push esi 
0059a2aa  mov dword ptr [ebp - 4], eax 
0059a2ad  mov dword ptr [ebp + 8], esi 
0059a2b0  call dword ptr [ecx + 4] 
0059a2b3  mov edx, dword ptr [esi] 
0059a2b5  xor edi, edi 
0059a2b7  push 3 
0059a2b9  push esi 
0059a2ba  mov dword ptr [ebp - 0x30], edi 
0059a2bd  mov dword ptr [ebp - 0x34], edi 
0059a2c0  mov dword ptr [ebp - 0x38], edi 
0059a2c3  mov dword ptr [ebp - 0x3c], edi 
0059a2c6  mov dword ptr [ebp - 0x40], edi 
0059a2c9  mov dword ptr [ebp - 0x44], edi 
0059a2cc  mov dword ptr [ebp - 0x48], edi 
0059a2cf  mov dword ptr [ebp - 0x4c], edi 
0059a2d2  mov dword ptr [ebp - 0x50], edi 
0059a2d5  mov dword ptr [ebp - 0x54], edi 
0059a2d8  mov dword ptr [ebp - 0x58], edi 
0059a2db  mov dword ptr [ebp - 0x68], edi 
0059a2de  mov dword ptr [ebp - 0x78], edi 
0059a2e1  mov dword ptr [ebp - 0x88], edi 
0059a2e7  mov dword ptr [ebp - 0x98], edi 
0059a2ed  mov dword ptr [ebp - 0xac], edi 
0059a2f3  call dword ptr [edx + 0x114] 
0059a2f9  cmp eax, edi 
0059a2fb  jge 0x59a30f 
0059a2fd  push 0x114 
0059a302  push 0x4109a4 
0059a307  push esi 
0059a308  push eax 
0059a309  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059a30f  mov eax, dword ptr [esi] 
0059a311  push esi 
0059a312  call dword ptr [eax + 0x304] 
0059a318  push eax 
0059a319  lea ecx, [ebp - 0x48] 
0059a31c  push ecx 
0059a31d  call dword ptr [0x5ea358] __vbaObjSet
0059a323  mov edi, eax 
0059a325  sub esp, 0x10 
0059a328  mov ebx, esp 
0059a32a  mov ecx, 2 
0059a32f  mov dword ptr [ebx], ecx 
0059a331  mov dword ptr [ebp - 0x98], ecx 
0059a337  mov dword ptr [ebp - 0x88], ecx 
0059a33d  mov ecx, dword ptr [ebp - 0xa4] 
0059a343  mov dword ptr [ebx + 4], ecx 
0059a346  mov eax, 0xc8 
0059a34b  mov dword ptr [ebx + 8], eax 
0059a34e  mov eax, dword ptr [ebp - 0x9c] 
0059a354  mov dword ptr [ebx + 0xc], eax 
0059a357  mov eax, dword ptr [ebp - 0x98] 
0059a35d  sub esp, 0x10 
0059a360  mov ecx, esp 
0059a362  mov dword ptr [ecx], eax 
0059a364  mov eax, dword ptr [ebp - 0x94] 
0059a36a  mov dword ptr [ecx + 4], eax 
0059a36d  mov dword ptr [ebp - 0x90], 0xfa 
0059a377  mov eax, dword ptr [ebp - 0x90] 
0059a37d  mov dword ptr [ecx + 8], eax 
0059a380  mov eax, dword ptr [ebp - 0x8c] 
0059a386  mov dword ptr [ecx + 0xc], eax 
0059a389  mov eax, dword ptr [ebp - 0x88] 
0059a38f  sub esp, 0x10 
0059a392  mov ecx, esp 
0059a394  mov dword ptr [ecx], eax 
0059a396  mov eax, dword ptr [ebp - 0x84] 
0059a39c  mov dword ptr [ecx + 4], eax 
0059a39f  mov dword ptr [ebp - 0x80], 0xa3 
0059a3a6  mov eax, dword ptr [ebp - 0x80] 
0059a3a9  mov edx, dword ptr [edi] 
0059a3ab  mov dword ptr [ecx + 8], eax 
0059a3ae  mov eax, dword ptr [ebp - 0x7c] 
0059a3b1  push 0x440b4000 
0059a3b6  push edi 
0059a3b7  mov dword ptr [ecx + 0xc], eax 
0059a3ba  call dword ptr [edx + 0x268] 
0059a3c0  test eax, eax 
0059a3c2  jge 0x59a3d6 
0059a3c4  push 0x268 
0059a3c9  push 0x40d8e0 
0059a3ce  push edi 
0059a3cf  push eax 
0059a3d0  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059a3d6  lea ecx, [ebp - 0x48] 
0059a3d9  call dword ptr [0x5ea514] __vbaFreeObj
0059a3df  mov ecx, dword ptr [esi] 
0059a3e1  push esi 
0059a3e2  call dword ptr [ecx + 0x300] 
0059a3e8  mov edi, dword ptr [0x5ea358] 
0059a3ee  push eax 
0059a3ef  lea edx, [ebp - 0x54] 
0059a3f2  push edx 
0059a3f3  call edi 
0059a3f5  mov dword ptr [ebp - 0xc0], eax 
0059a3fb  mov eax, dword ptr [0x5e136c] 
0059a400  test eax, eax 
0059a402  jne 0x59a414 
0059a404  push 0x5e136c 
0059a409  push 0x40c8e8 
0059a40e  call dword ptr [0x5ea460] __vbaNew2
0059a414  mov eax, dword ptr [0x5e136c] 
0059a419  mov dword ptr [ebp - 0xb8], eax 
0059a41f  mov eax, dword ptr [0x5e05d8] 
0059a424  test eax, eax 
0059a426  jne 0x59a43d 
0059a428  push 0x5e05d8 
0059a42d  push 0x403f60 
0059a432  call dword ptr [0x5ea460] __vbaNew2
0059a438  mov eax, dword ptr [0x5e05d8] 
0059a43d  mov ecx, dword ptr [eax] 
0059a43f  push eax 
0059a440  call dword ptr [ecx + 0x304] 
0059a446  push eax 
0059a447  lea edx, [ebp - 0x48] 
0059a44a  push edx 
0059a44b  call edi 
0059a44d  lea ecx, [ebp - 0x34] 
0059a450  mov edi, eax 
0059a452  mov eax, dword ptr [edi] 
0059a454  push ecx 
0059a455  push edi 
0059a456  call dword ptr [eax + 0x1b8] 
0059a45c  test eax, eax 
0059a45e  jge 0x59a472 
0059a460  push 0x1b8 
0059a465  push 0x40d8e0 
0059a46a  push edi 
0059a46b  push eax 
0059a46c  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059a472  mov edx, dword ptr [0x5e0074] 
0059a478  mov edi, dword ptr [0x5ea318] 
0059a47e  push edx 
0059a47f  push 0x40d824 
0059a484  call edi 
0059a486  mov ebx, dword ptr [0x5ea4e8] 
0059a48c  mov edx, eax 
0059a48e  lea ecx, [ebp - 0x38] 
0059a491  call ebx 
0059a493  push eax 
0059a494  mov eax, dword ptr [ebp - 0x34] 
0059a497  push eax 
0059a498  call edi 
0059a49a  mov edx, eax 
0059a49c  lea ecx, [ebp - 0x3c] 
0059a49f  call ebx 
0059a4a1  xor ecx, ecx 
0059a4a3  mov cx, word ptr [0x5e0088] 
0059a4aa  push eax 
0059a4ab  push ecx 
0059a4ac  call dword ptr [0x5ea2b8] __vbaStrI2
0059a4b2  mov edx, eax 
0059a4b4  lea ecx, [ebp - 0x40] 
0059a4b7  call ebx 
0059a4b9  push eax 
0059a4ba  call edi 
0059a4bc  mov edx, eax 
0059a4be  lea ecx, [ebp - 0x44] 
0059a4c1  call ebx 
0059a4c3  push eax 
0059a4c4  push 0x40d8f4 
0059a4c9  call edi 
0059a4cb  mov edx, dword ptr [ebp - 0xb8] 
0059a4d1  lea ebx, [ebp - 0x4c] 
0059a4d4  push ebx 
0059a4d5  sub esp, 0x10 
0059a4d8  mov ecx, 8 
0059a4dd  mov ebx, esp 
0059a4df  mov dword ptr [ebx], ecx 
0059a4e1  mov dword ptr [ebp - 0x68], ecx 
0059a4e4  mov ecx, dword ptr [ebp - 0x64] 
0059a4e7  mov dword ptr [ebx + 4], ecx 
0059a4ea  mov dword ptr [ebp - 0x60], eax 
0059a4ed  mov edi, dword ptr [edx] 
0059a4ef  mov dword ptr [ebx + 8], eax 
0059a4f2  mov eax, dword ptr [ebp - 0x5c] 
0059a4f5  push edx 
0059a4f6  mov dword ptr [ebx + 0xc], eax 
0059a4f9  call dword ptr [edi + 0x3c] 
0059a4fc  test eax, eax 
0059a4fe  jge 0x59a515 
0059a500  mov ecx, dword ptr [ebp - 0xb8] 
0059a506  push 0x3c 
0059a508  push 0x40c8d8 
0059a50d  push ecx 
0059a50e  push eax 
0059a50f  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059a515  mov eax, dword ptr [ebp - 0x4c] 
0059a518  mov edi, dword ptr [ebp - 0xc0] 
0059a51e  push eax 
0059a51f  lea edx, [ebp - 0x50] 
0059a522  mov dword ptr [ebp - 0x4c], 0 
0059a529  mov ebx, dword ptr [edi] 
0059a52b  push edx 
0059a52c  call dword ptr [0x5ea358] __vbaObjSet
0059a532  push eax 
0059a533  push edi 
0059a534  call dword ptr [ebx + 0x64] 
0059a537  test eax, eax 
0059a539  jge 0x59a54a 
0059a53b  push 0x64 
0059a53d  push 0x40d8e0 
0059a542  push edi 
0059a543  push eax 
0059a544  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059a54a  lea eax, [ebp - 0x44] 
0059a54d  push eax 
0059a54e  lea ecx, [ebp - 0x40] 
0059a551  push ecx 
0059a552  lea edx, [ebp - 0x3c] 
0059a555  push edx 
0059a556  lea eax, [ebp - 0x34] 
0059a559  push eax 
0059a55a  lea ecx, [ebp - 0x38] 
0059a55d  push ecx 
0059a55e  push 5 
0059a560  call dword ptr [0x5ea484] __vbaFreeStrList
0059a566  add esp, 0x18 
0059a569  lea edx, [ebp - 0x54] 
0059a56c  push edx 
0059a56d  lea eax, [ebp - 0x50] 
0059a570  push eax 
0059a571  lea ecx, [ebp - 0x48] 
0059a574  push ecx 
0059a575  push 3 
0059a577  call dword ptr [0x5ea300] __vbaFreeObjList
0059a57d  add esp, 0x10 
0059a580  lea ecx, [ebp - 0x68] 
0059a583  call dword ptr [0x5ea2d8] __vbaFreeVar
0059a589  mov edx, dword ptr [esi] 
0059a58b  push esi 
0059a58c  call dword ptr [edx + 0x300] 
0059a592  mov ebx, dword ptr [0x5ea358] 
0059a598  push eax 
0059a599  lea eax, [ebp - 0x48] 
0059a59c  push eax 
0059a59d  call ebx 
0059a59f  fild dword ptr [0x5e01b0] 
0059a5a5  mov edi, eax 
0059a5a7  mov ecx, dword ptr [edi] 
0059a5a9  fstp dword ptr [ebp - 0xe0] 
0059a5af  mov edx, dword ptr [ebp - 0xe0] 
0059a5b5  push edx 
0059a5b6  push edi 
0059a5b7  call dword ptr [ecx + 0x7c] 
0059a5ba  test eax, eax 
0059a5bc  jge 0x59a5cd 
0059a5be  push 0x7c 
0059a5c0  push 0x40d8e0 
0059a5c5  push edi 
0059a5c6  push eax 
0059a5c7  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059a5cd  lea ecx, [ebp - 0x48] 
0059a5d0  call dword ptr [0x5ea514] __vbaFreeObj
0059a5d6  mov eax, dword ptr [esi] 
0059a5d8  push esi 
0059a5d9  call dword ptr [eax + 0x300] 
0059a5df  push eax 
0059a5e0  lea ecx, [ebp - 0x48] 
0059a5e3  push ecx 
0059a5e4  call ebx 
0059a5e6  mov edi, eax 
0059a5e8  mov ebx, dword ptr [edi] 
0059a5ea  push 0x5e01a0 
0059a5ef  call dword ptr [0x5ea3e0] __vbaR4Var
0059a5f5  push ecx 
0059a5f6  fstp dword ptr [esp] 
0059a5f9  push edi 
0059a5fa  call dword ptr [ebx + 0x74] 
0059a5fd  test eax, eax 
0059a5ff  jge 0x59a614 
0059a601  mov ebx, dword ptr [0x5ea324] 
0059a607  push 0x74 
0059a609  push 0x40d8e0 
0059a60e  push edi 
0059a60f  push eax 
0059a610  call ebx 
0059a612  jmp 0x59a61a 
0059a614  mov ebx, dword ptr [0x5ea324] 
0059a61a  lea ecx, [ebp - 0x48] 
0059a61d  call dword ptr [0x5ea514] __vbaFreeObj
0059a623  mov edx, dword ptr [esi] 
0059a625  push esi 
0059a626  call dword ptr [edx + 0x300] 
0059a62c  push eax 
0059a62d  lea eax, [ebp - 0x48] 
0059a630  push eax 
0059a631  call dword ptr [0x5ea358] __vbaObjSet
0059a637  mov edi, eax 
0059a639  mov ecx, dword ptr [edi] 
0059a63b  push -1 
0059a63d  push edi 
0059a63e  call dword ptr [ecx + 0x9c] 
0059a644  test eax, eax 
0059a646  jge 0x59a656 
0059a648  push 0x9c 
0059a64d  push 0x40d8e0 
0059a652  push edi 
0059a653  push eax 
0059a654  call ebx 
0059a656  lea ecx, [ebp - 0x48] 
0059a659  call dword ptr [0x5ea514] __vbaFreeObj
0059a65f  cmp word ptr [0x5e0088], 0x400 
0059a668  jne 0x59a6f3 
0059a66e  mov edi, dword ptr [0x5ea4b0] 
0059a674  mov eax, 2 
0059a679  push 0x5e01a0 
0059a67e  lea edx, [ebp - 0x88] 
0059a684  mov dword ptr [ebp - 0x88], eax 
0059a68a  mov dword ptr [ebp - 0x98], eax 
0059a690  push edx 
0059a691  lea eax, [ebp - 0x68] 
0059a694  push eax 
0059a695  mov dword ptr [ebp - 0x80], 0x16a 
0059a69c  mov dword ptr [ebp - 0x90], 0x42 
0059a6a6  call edi 
0059a6a8  push eax 
0059a6a9  lea ecx, [ebp - 0x98] 
0059a6af  push ecx 
0059a6b0  lea edx, [ebp - 0x78] 
0059a6b3  push edx 
0059a6b4  call edi 
0059a6b6  push eax 
0059a6b7  call dword ptr [0x5ea2e8] __vbaStrVarMove
0059a6bd  mov edi, dword ptr [0x5ea4e8] 
0059a6c3  mov edx, eax 
0059a6c5  mov ecx, 0x5e0048 
0059a6ca  call edi 
0059a6cc  lea eax, [ebp - 0x78] 
0059a6cf  push eax 
0059a6d0  lea ecx, [ebp - 0x68] 
0059a6d3  push ecx 
0059a6d4  push 2 
0059a6d6  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059a6dc  mov edx, dword ptr [0x5e01b0] 
0059a6e2  add esp, 0xc 
0059a6e5  add edx, 0x28 
0059a6e8  jo 0x59af1e 
0059a6ee  add edx, 0x32 
0059a6f1  jmp 0x59a742 
0059a6f3  push 0x5e01a0 
0059a6f8  lea eax, [ebp - 0x88] 
0059a6fe  push eax 
0059a6ff  lea ecx, [ebp - 0x68] 
0059a702  push ecx 
0059a703  mov dword ptr [ebp - 0x80], 0x116 
0059a70a  mov dword ptr [ebp - 0x88], 2 
0059a714  call dword ptr [0x5ea4b0] __vbaVarAdd
0059a71a  push eax 
0059a71b  call dword ptr [0x5ea2e8] __vbaStrVarMove
0059a721  mov edi, dword ptr [0x5ea4e8] 
0059a727  mov edx, eax 
0059a729  mov ecx, 0x5e0048 
0059a72e  call edi 
0059a730  lea ecx, [ebp - 0x68] 
0059a733  call dword ptr [0x5ea2d8] __vbaFreeVar
0059a739  mov edx, dword ptr [0x5e01b0] 
0059a73f  add edx, 0x1f 
0059a742  jo 0x59af1e 
0059a748  push edx 
0059a749  call dword ptr [0x5ea2c8] __vbaStrI4
0059a74f  mov edx, eax 
0059a751  mov ecx, 0x5e004c 
0059a756  call edi 
0059a758  mov eax, dword ptr [0x5e136c] 
0059a75d  test eax, eax 
0059a75f  jne 0x59a771 
0059a761  push 0x5e136c 
0059a766  push 0x40c8e8 
0059a76b  call dword ptr [0x5ea460] __vbaNew2
0059a771  mov edi, dword ptr [0x5e136c] 
0059a777  mov eax, dword ptr [edi] 
0059a779  lea ecx, [ebp - 0x48] 
0059a77c  push ecx 
0059a77d  push edi 
0059a77e  call dword ptr [eax + 0x18] 
0059a781  test eax, eax 
0059a783  jge 0x59a790 
0059a785  push 0x18 
0059a787  push 0x40c8d8 
0059a78c  push edi 
0059a78d  push eax 
0059a78e  call ebx 
0059a790  mov eax, dword ptr [ebp - 0x48] 
0059a793  mov edx, dword ptr [eax] 
0059a795  lea ecx, [ebp - 0xac] 
0059a79b  push ecx 
0059a79c  push eax 
0059a79d  mov edi, eax 
0059a79f  call dword ptr [edx + 0x80] 
0059a7a5  test eax, eax 
0059a7a7  jge 0x59a7b7 
0059a7a9  push 0x80 
0059a7ae  push 0x40d900 
0059a7b3  push edi 
0059a7b4  push eax 
0059a7b5  call ebx 
0059a7b7  cmp dword ptr [ebp - 0xac], 0x41700000 
0059a7c1  je 0x59a7ca 
0059a7c3  mov edi, 1 
0059a7c8  jmp 0x59a7cc 
0059a7ca  xor edi, edi 
0059a7cc  lea ecx, [ebp - 0x48] 
0059a7cf  call dword ptr [0x5ea514] __vbaFreeObj
0059a7d5  neg edi 
0059a7d7  test di, di 
0059a7da  je 0x59a969 
0059a7e0  mov eax, dword ptr [0x5e136c] 
0059a7e5  test eax, eax 
0059a7e7  jne 0x59a7f9 
0059a7e9  push 0x5e136c 
0059a7ee  push 0x40c8e8 
0059a7f3  call dword ptr [0x5ea460] __vbaNew2
0059a7f9  mov edi, dword ptr [0x5e136c] 
0059a7ff  mov edx, dword ptr [edi] 
0059a801  lea eax, [ebp - 0x50] 
0059a804  push eax 
0059a805  push edi 
0059a806  call dword ptr [edx + 0x18] 
0059a809  test eax, eax 
0059a80b  jge 0x59a818 
0059a80d  push 0x18 
0059a80f  push 0x40c8d8 
0059a814  push edi 
0059a815  push eax 
0059a816  call ebx 
0059a818  mov eax, dword ptr [ebp - 0x50] 
0059a81b  mov ecx, dword ptr [eax] 
0059a81d  lea edx, [ebp - 0xac] 
0059a823  push edx 
0059a824  push eax 
0059a825  mov edi, eax 
0059a827  call dword ptr [ecx + 0x80] 
0059a82d  test eax, eax 
0059a82f  jge 0x59a83f 
0059a831  push 0x80 
0059a836  push 0x40d900 
0059a83b  push edi 
0059a83c  push eax 
0059a83d  call ebx 
0059a83f  mov eax, dword ptr [esi] 
0059a841  push esi 
0059a842  call dword ptr [eax + 0x30c] 
0059a848  push eax 
0059a849  lea ecx, [ebp - 0x48] 
0059a84c  push ecx 
0059a84d  call dword ptr [0x5ea358] __vbaObjSet
0059a853  mov edi, eax 
0059a855  mov edx, dword ptr [edi] 
0059a857  lea eax, [ebp - 0x4c] 
0059a85a  push eax 
0059a85b  push edi 
0059a85c  call dword ptr [edx + 0x170] 
0059a862  test eax, eax 
0059a864  jge 0x59a874 
0059a866  push 0x170 
0059a86b  push 0x40dec4 
0059a870  push edi 
0059a871  push eax 
0059a872  call ebx 
0059a874  mov ecx, dword ptr [ebp - 0x4c] 
0059a877  push 0 
0059a879  push 2 
0059a87b  push ecx 
0059a87c  lea edx, [ebp - 0x68] 
0059a87f  push edx 
0059a880  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0059a886  add esp, 0x10 
0059a889  push eax 
0059a88a  call dword ptr [0x5ea3a8] __vbaCyVar
0059a890  push edx 
0059a891  push eax 
0059a892  call dword ptr [0x5ea3e8] __vbaR8Cy
0059a898  fmul dword ptr [ebp - 0xac] 
0059a89e  cmp dword ptr [0x5e0000], 0 
0059a8a5  jne 0x59a8af 
0059a8a7  fdiv qword ptr [0x401a68] 
0059a8ad  jmp 0x59a8c0 
0059a8af  push dword ptr [0x401a6c] 
0059a8b5  push dword ptr [0x401a68] 
0059a8bb  call 0x402394 
0059a8c0  fnstsw ax 
0059a8c2  test al, 0xd 
0059a8c4  jne 0x59af19 
0059a8ca  call dword ptr [0x5ea4c0] __vbaFpI2
0059a8d0  mov word ptr [ebp - 0x80], ax 
0059a8d4  mov eax, dword ptr [esi] 
0059a8d6  push esi 
0059a8d7  mov dword ptr [ebp - 0x88], 2 
0059a8e1  call dword ptr [eax + 0x30c] 
0059a8e7  push eax 
0059a8e8  lea ecx, [ebp - 0x54] 
0059a8eb  push ecx 
0059a8ec  call dword ptr [0x5ea358] __vbaObjSet
0059a8f2  mov edi, eax 
0059a8f4  mov edx, dword ptr [edi] 
0059a8f6  lea eax, [ebp - 0x58] 
0059a8f9  push eax 
0059a8fa  push edi 
0059a8fb  call dword ptr [edx + 0x170] 
0059a901  test eax, eax 
0059a903  jge 0x59a913 
0059a905  push 0x170 
0059a90a  push 0x40dec4 
0059a90f  push edi 
0059a910  push eax 
0059a911  call ebx 
0059a913  mov edx, dword ptr [ebp - 0x88] 
0059a919  mov eax, dword ptr [ebp - 0x84] 
0059a91f  sub esp, 0x10 
0059a922  mov ecx, esp 
0059a924  mov dword ptr [ecx], edx 
0059a926  mov edx, dword ptr [ebp - 0x80] 
0059a929  mov dword ptr [ecx + 4], eax 
0059a92c  mov eax, dword ptr [ebp - 0x7c] 
0059a92f  mov dword ptr [ecx + 8], edx 
0059a932  mov dword ptr [ecx + 0xc], eax 
0059a935  mov ecx, dword ptr [ebp - 0x58] 
0059a938  push 2 
0059a93a  push ecx 
0059a93b  call dword ptr [0x5ea4fc] __vbaLateIdSt
0059a941  lea edx, [ebp - 0x58] 
0059a944  push edx 
0059a945  lea eax, [ebp - 0x54] 
0059a948  push eax 
0059a949  lea ecx, [ebp - 0x50] 
0059a94c  push ecx 
0059a94d  lea edx, [ebp - 0x4c] 
0059a950  push edx 
0059a951  lea eax, [ebp - 0x48] 
0059a954  push eax 
0059a955  push 5 
0059a957  call dword ptr [0x5ea300] __vbaFreeObjList
0059a95d  add esp, 0x18 
0059a960  lea ecx, [ebp - 0x68] 
0059a963  call dword ptr [0x5ea2d8] __vbaFreeVar
0059a969  mov ecx, dword ptr [esi] 
0059a96b  push esi 
0059a96c  call dword ptr [ecx + 0x304] 
0059a972  push eax 
0059a973  lea edx, [ebp - 0x50] 
0059a976  push edx 
0059a977  call dword ptr [0x5ea358] __vbaObjSet
0059a97d  mov dword ptr [ebp - 0xb8], eax 
0059a983  mov eax, dword ptr [0x5e136c] 
0059a988  test eax, eax 
0059a98a  jne 0x59a99c 
0059a98c  push 0x5e136c 
0059a991  push 0x40c8e8 
0059a996  call dword ptr [0x5ea460] __vbaNew2
0059a99c  mov edi, dword ptr [0x5e136c] 
0059a9a2  lea eax, [ebp - 0x48] 
0059a9a5  push eax 
0059a9a6  lea ecx, [ebp - 0x30] 
0059a9a9  mov dword ptr [ebp - 0x80], 0x40f058 
0059a9b0  mov dword ptr [ebp - 0x88], 8 
0059a9ba  mov ebx, dword ptr [edi] 
0059a9bc  push ecx 
0059a9bd  call dword ptr [0x5ea450] __vbaI2Var
0059a9c3  mov ecx, dword ptr [ebp - 0x84] 
0059a9c9  push eax 
0059a9ca  mov eax, dword ptr [ebp - 0x88] 
0059a9d0  sub esp, 0x10 
0059a9d3  mov edx, esp 
0059a9d5  mov dword ptr [edx], eax 
0059a9d7  mov eax, dword ptr [ebp - 0x80] 
0059a9da  mov dword ptr [edx + 4], ecx 
0059a9dd  mov ecx, dword ptr [ebp - 0x7c] 
0059a9e0  mov dword ptr [edx + 8], eax 
0059a9e3  push edi 
0059a9e4  mov dword ptr [edx + 0xc], ecx 
0059a9e7  call dword ptr [ebx + 0x34] 
0059a9ea  test eax, eax 
0059a9ec  jge 0x59a9fd 
0059a9ee  push 0x34 
0059a9f0  push 0x40c8d8 
0059a9f5  push edi 
0059a9f6  push eax 
0059a9f7  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059a9fd  mov eax, dword ptr [ebp - 0x48] 
0059aa00  mov edx, dword ptr [ebp - 0xb8] 
0059aa06  mov edi, dword ptr [0x5ea358] 
0059aa0c  push eax 
0059aa0d  lea eax, [ebp - 0x4c] 
0059aa10  mov dword ptr [ebp - 0x48], 0 
0059aa17  mov ebx, dword ptr [edx] 
0059aa19  push eax 
0059aa1a  call edi 
0059aa1c  mov dword ptr [ebp - 0xe4], ebx 
0059aa22  mov ebx, dword ptr [ebp - 0xb8] 
0059aa28  mov ecx, dword ptr [ebp - 0xe4] 
0059aa2e  push eax 
0059aa2f  push ebx 
0059aa30  call dword ptr [ecx + 0x64] 
0059aa33  test eax, eax 
0059aa35  jge 0x59aa46 
0059aa37  push 0x64 
0059aa39  push 0x40d8e0 
0059aa3e  push ebx 
0059aa3f  push eax 
0059aa40  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059aa46  lea edx, [ebp - 0x50] 
0059aa49  push edx 
0059aa4a  lea eax, [ebp - 0x4c] 
0059aa4d  push eax 
0059aa4e  mov ebx, 2 
0059aa53  push ebx 
0059aa54  call dword ptr [0x5ea300] __vbaFreeObjList
0059aa5a  mov ecx, dword ptr [esi] 
0059aa5c  add esp, 0xc 
0059aa5f  cmp word ptr [0x5e0088], 0x400 
0059aa68  push esi 
0059aa69  jne 0x59ab23 
0059aa6f  call dword ptr [ecx + 0x304] 
0059aa75  push eax 
0059aa76  lea edx, [ebp - 0x48] 
0059aa79  push edx 
0059aa7a  call edi 
0059aa7c  mov edi, eax 
0059aa7e  mov dword ptr [ebp - 0x98], ebx 
0059aa84  mov dword ptr [ebp - 0x88], ebx 
0059aa8a  sub esp, 0x10 
0059aa8d  mov ecx, ebx 
0059aa8f  mov ebx, esp 
0059aa91  mov dword ptr [ebx], ecx 
0059aa93  mov ecx, dword ptr [ebp - 0xa4] 
0059aa99  mov dword ptr [ebx + 4], ecx 
0059aa9c  mov eax, 0xc8 
0059aaa1  mov dword ptr [ebx + 8], eax 
0059aaa4  mov eax, dword ptr [ebp - 0x9c] 
0059aaaa  mov dword ptr [ebx + 0xc], eax 
0059aaad  mov eax, dword ptr [ebp - 0x98] 
0059aab3  sub esp, 0x10 
0059aab6  mov ecx, esp 
0059aab8  mov dword ptr [ecx], eax 
0059aaba  mov eax, dword ptr [ebp - 0x94] 
0059aac0  mov dword ptr [ecx + 4], eax 
0059aac3  mov dword ptr [ebp - 0x90], 0xfa 
0059aacd  mov eax, dword ptr [ebp - 0x90] 
0059aad3  mov dword ptr [ecx + 8], eax 
0059aad6  mov eax, dword ptr [ebp - 0x8c] 
0059aadc  mov dword ptr [ecx + 0xc], eax 
0059aadf  mov eax, dword ptr [ebp - 0x88] 
0059aae5  sub esp, 0x10 
0059aae8  mov ecx, esp 
0059aaea  mov dword ptr [ecx], eax 
0059aaec  mov eax, dword ptr [ebp - 0x84] 
0059aaf2  mov dword ptr [ecx + 4], eax 
0059aaf5  mov dword ptr [ebp - 0x80], 0xa3 
0059aafc  mov eax, dword ptr [ebp - 0x80] 
0059aaff  mov edx, dword ptr [edi] 
0059ab01  mov dword ptr [ecx + 8], eax 
0059ab04  mov eax, dword ptr [ebp - 0x7c] 
0059ab07  push 0x440b4000 
0059ab0c  push edi 
0059ab0d  mov dword ptr [ecx + 0xc], eax 
0059ab10  call dword ptr [edx + 0x268] 
0059ab16  test eax, eax 
0059ab18  jge 0x59abe4 
0059ab1e  jmp 0x59abce 
0059ab23  call dword ptr [ecx + 0x304] 
0059ab29  push eax 
0059ab2a  lea edx, [ebp - 0x48] 
0059ab2d  push edx 
0059ab2e  call edi 
0059ab30  mov edi, eax 
0059ab32  mov dword ptr [ebp - 0x98], ebx 
0059ab38  mov dword ptr [ebp - 0x88], ebx 
0059ab3e  sub esp, 0x10 
0059ab41  mov ecx, ebx 
0059ab43  mov ebx, esp 
0059ab45  mov dword ptr [ebx], ecx 
0059ab47  mov ecx, dword ptr [ebp - 0xa4] 
0059ab4d  mov dword ptr [ebx + 4], ecx 
0059ab50  mov eax, 0xc8 
0059ab55  mov dword ptr [ebx + 8], eax 
0059ab58  mov eax, dword ptr [ebp - 0x9c] 
0059ab5e  mov dword ptr [ebx + 0xc], eax 
0059ab61  mov eax, dword ptr [ebp - 0x98] 
0059ab67  sub esp, 0x10 
0059ab6a  mov ecx, esp 
0059ab6c  mov dword ptr [ecx], eax 
0059ab6e  mov eax, dword ptr [ebp - 0x94] 
0059ab74  mov dword ptr [ecx + 4], eax 
0059ab77  mov dword ptr [ebp - 0x90], 0xfa 
0059ab81  mov eax, dword ptr [ebp - 0x90] 
0059ab87  mov dword ptr [ecx + 8], eax 
0059ab8a  mov eax, dword ptr [ebp - 0x8c] 
0059ab90  mov dword ptr [ecx + 0xc], eax 
0059ab93  mov eax, dword ptr [ebp - 0x88] 
0059ab99  sub esp, 0x10 
0059ab9c  mov ecx, esp 
0059ab9e  mov dword ptr [ecx], eax 
0059aba0  mov eax, dword ptr [ebp - 0x84] 
0059aba6  mov dword ptr [ecx + 4], eax 
0059aba9  mov dword ptr [ebp - 0x80], 0x6c 
0059abb0  mov eax, dword ptr [ebp - 0x80] 
0059abb3  mov edx, dword ptr [edi] 
0059abb5  mov dword ptr [ecx + 8], eax 
0059abb8  mov eax, dword ptr [ebp - 0x7c] 
0059abbb  push 0x43c90000 
0059abc0  push edi 
0059abc1  mov dword ptr [ecx + 0xc], eax 
0059abc4  call dword ptr [edx + 0x268] 
0059abca  test eax, eax 
0059abcc  jge 0x59abe4 
0059abce  mov ebx, dword ptr [0x5ea324] 
0059abd4  push 0x268 
0059abd9  push 0x40d8e0 
0059abde  push edi 
0059abdf  push eax 
0059abe0  call ebx 
0059abe2  jmp 0x59abea 
0059abe4  mov ebx, dword ptr [0x5ea324] 
0059abea  lea ecx, [ebp - 0x48] 
0059abed  call dword ptr [0x5ea514] __vbaFreeObj
0059abf3  mov ecx, dword ptr [esi] 
0059abf5  push esi 
0059abf6  call dword ptr [ecx + 0x308] 
0059abfc  push eax 
0059abfd  lea edx, [ebp - 0x48] 
0059ac00  push edx 
0059ac01  call dword ptr [0x5ea358] __vbaObjSet
0059ac07  lea ecx, [ebp - 0x4c] 
0059ac0a  push ecx 
0059ac0b  mov edi, eax 
0059ac0d  mov eax, dword ptr [edi] 
0059ac0f  push 0 
0059ac11  push edi 
0059ac12  call dword ptr [eax + 0x40] 
0059ac15  test eax, eax 
0059ac17  jge 0x59ac24 
0059ac19  push 0x40 
0059ac1b  push 0x40dadc 
0059ac20  push edi 
0059ac21  push eax 
0059ac22  call ebx 
0059ac24  mov eax, dword ptr [ebp - 0x4c] 
0059ac27  mov edx, dword ptr [eax] 
0059ac29  push 0x43070000 
0059ac2e  push eax 
0059ac2f  mov edi, eax 
0059ac31  call dword ptr [edx + 0x64] 
0059ac34  test eax, eax 
0059ac36  jge 0x59ac43 
0059ac38  push 0x64 
0059ac3a  push 0x40c980 
0059ac3f  push edi 
0059ac40  push eax 
0059ac41  call ebx 
0059ac43  lea eax, [ebp - 0x4c] 
0059ac46  push eax 
0059ac47  lea ecx, [ebp - 0x48] 
0059ac4a  push ecx 
0059ac4b  push 2 
0059ac4d  call dword ptr [0x5ea300] __vbaFreeObjList
0059ac53  mov edx, dword ptr [esi] 
0059ac55  add esp, 0xc 
0059ac58  push esi 
0059ac59  call dword ptr [edx + 0x308] 
0059ac5f  push eax 
0059ac60  lea eax, [ebp - 0x48] 
0059ac63  push eax 
0059ac64  call dword ptr [0x5ea358] __vbaObjSet
0059ac6a  lea edx, [ebp - 0x4c] 
0059ac6d  push edx 
0059ac6e  mov edi, eax 
0059ac70  mov ecx, dword ptr [edi] 
0059ac72  push 0 
0059ac74  push edi 
0059ac75  call dword ptr [ecx + 0x40] 
0059ac78  test eax, eax 
0059ac7a  jge 0x59ac87 
0059ac7c  push 0x40 
0059ac7e  push 0x40dadc 
0059ac83  push edi 
0059ac84  push eax 
0059ac85  call ebx 
0059ac87  mov eax, dword ptr [ebp - 0x4c] 
0059ac8a  mov ecx, dword ptr [eax] 
0059ac8c  push 0x42e40000 
0059ac91  push eax 
0059ac92  mov edi, eax 
0059ac94  call dword ptr [ecx + 0x6c] 
0059ac97  test eax, eax 
0059ac99  jge 0x59aca6 
0059ac9b  push 0x6c 
0059ac9d  push 0x40c980 
0059aca2  push edi 
0059aca3  push eax 
0059aca4  call ebx 
0059aca6  lea edx, [ebp - 0x4c] 
0059aca9  push edx 
0059acaa  lea eax, [ebp - 0x48] 
0059acad  push eax 
0059acae  push 2 
0059acb0  call dword ptr [0x5ea300] __vbaFreeObjList
0059acb6  mov ecx, dword ptr [esi] 
0059acb8  add esp, 0xc 
0059acbb  push esi 
0059acbc  call dword ptr [ecx + 0x308] 
0059acc2  push eax 
0059acc3  lea edx, [ebp - 0x48] 
0059acc6  push edx 
0059acc7  call dword ptr [0x5ea358] __vbaObjSet
0059accd  lea ecx, [ebp - 0x4c] 
0059acd0  push ecx 
0059acd1  mov edi, eax 
0059acd3  mov eax, dword ptr [edi] 
0059acd5  push 1 
0059acd7  push edi 
0059acd8  call dword ptr [eax + 0x40] 
0059acdb  test eax, eax 
0059acdd  jge 0x59acea 
0059acdf  push 0x40 
0059ace1  push 0x40dadc 
0059ace6  push edi 
0059ace7  push eax 
0059ace8  call ebx 
0059acea  mov eax, dword ptr [ebp - 0x4c] 
0059aced  mov edx, dword ptr [eax] 
0059acef  push 0x42640000 
0059acf4  push eax 
0059acf5  mov edi, eax 
0059acf7  call dword ptr [edx + 0x64] 
0059acfa  test eax, eax 
0059acfc  jge 0x59ad09 
0059acfe  push 0x64 
0059ad00  push 0x40c980 
0059ad05  push edi 
0059ad06  push eax 
0059ad07  call ebx 
0059ad09  lea eax, [ebp - 0x4c] 
0059ad0c  push eax 
0059ad0d  lea ecx, [ebp - 0x48] 
0059ad10  push ecx 
0059ad11  push 2 
0059ad13  call dword ptr [0x5ea300] __vbaFreeObjList
0059ad19  mov edx, dword ptr [esi] 
0059ad1b  add esp, 0xc 
0059ad1e  push esi 
0059ad1f  call dword ptr [edx + 0x308] 
0059ad25  push eax 
0059ad26  lea eax, [ebp - 0x48] 
0059ad29  push eax 
0059ad2a  call dword ptr [0x5ea358] __vbaObjSet
0059ad30  lea edx, [ebp - 0x4c] 
0059ad33  push edx 
0059ad34  mov edi, eax 
0059ad36  mov ecx, dword ptr [edi] 
0059ad38  push 1 
0059ad3a  push edi 
0059ad3b  call dword ptr [ecx + 0x40] 
0059ad3e  test eax, eax 
0059ad40  jge 0x59ad4d 
0059ad42  push 0x40 
0059ad44  push 0x40dadc 
0059ad49  push edi 
0059ad4a  push eax 
0059ad4b  call ebx 
0059ad4d  mov eax, dword ptr [ebp - 0x4c] 
0059ad50  mov ecx, dword ptr [eax] 
0059ad52  push 0x42e40000 
0059ad57  push eax 
0059ad58  mov edi, eax 
0059ad5a  call dword ptr [ecx + 0x6c] 
0059ad5d  test eax, eax 
0059ad5f  jge 0x59ad6c 
0059ad61  push 0x6c 
0059ad63  push 0x40c980 
0059ad68  push edi 
0059ad69  push eax 
0059ad6a  call ebx 
0059ad6c  lea edx, [ebp - 0x4c] 
0059ad6f  push edx 
0059ad70  lea eax, [ebp - 0x48] 
0059ad73  push eax 
0059ad74  push 2 
0059ad76  call dword ptr [0x5ea300] __vbaFreeObjList
0059ad7c  mov eax, dword ptr [0x5e136c] 
0059ad81  add esp, 0xc 
0059ad84  test eax, eax 
0059ad86  jne 0x59ad98 
0059ad88  push 0x5e136c 
0059ad8d  push 0x40c8e8 
0059ad92  call dword ptr [0x5ea460] __vbaNew2
0059ad98  mov edi, dword ptr [0x5e136c] 
0059ad9e  mov ecx, dword ptr [edi] 
0059ada0  lea edx, [ebp - 0x48] 
0059ada3  push edx 
0059ada4  push edi 
0059ada5  call dword ptr [ecx + 0x18] 
0059ada8  test eax, eax 
0059adaa  jge 0x59adb7 
0059adac  push 0x18 
0059adae  push 0x40c8d8 
0059adb3  push edi 
0059adb4  push eax 
0059adb5  call ebx 
0059adb7  mov eax, dword ptr [ebp - 0x48] 
0059adba  mov ecx, dword ptr [eax] 
0059adbc  lea edx, [ebp - 0xac] 
0059adc2  push edx 
0059adc3  push eax 
0059adc4  mov edi, eax 
0059adc6  call dword ptr [ecx + 0x98] 
0059adcc  test eax, eax 
0059adce  jge 0x59adde 
0059add0  push 0x98 
0059add5  push 0x40d900 
0059adda  push edi 
0059addb  push eax 
0059addc  call ebx 
0059adde  mov ecx, dword ptr [ebp - 0xac] 
0059ade4  mov eax, dword ptr [esi] 
0059ade6  push ecx 
0059ade7  push esi 
0059ade8  call dword ptr [eax + 0x84] 
0059adee  test eax, eax 
0059adf0  jge 0x59ae00 
0059adf2  push 0x84 
0059adf7  push 0x4109a4 
0059adfc  push esi 
0059adfd  push eax 
0059adfe  call ebx 
0059ae00  lea ecx, [ebp - 0x48] 
0059ae03  call dword ptr [0x5ea514] __vbaFreeObj
0059ae09  mov eax, dword ptr [0x5e136c] 
0059ae0e  test eax, eax 
0059ae10  jne 0x59ae22 
0059ae12  push 0x5e136c 
0059ae17  push 0x40c8e8 
0059ae1c  call dword ptr [0x5ea460] __vbaNew2
0059ae22  mov edi, dword ptr [0x5e136c] 
0059ae28  mov edx, dword ptr [edi] 
0059ae2a  lea eax, [ebp - 0x48] 
0059ae2d  push eax 
0059ae2e  push edi 
0059ae2f  call dword ptr [edx + 0x18] 
0059ae32  test eax, eax 
0059ae34  jge 0x59ae41 
0059ae36  push 0x18 
0059ae38  push 0x40c8d8 
0059ae3d  push edi 
0059ae3e  push eax 
0059ae3f  call ebx 
0059ae41  mov eax, dword ptr [ebp - 0x48] 
0059ae44  mov ecx, dword ptr [eax] 
0059ae46  lea edx, [ebp - 0xac] 
0059ae4c  push edx 
0059ae4d  push eax 
0059ae4e  mov edi, eax 
0059ae50  call dword ptr [ecx + 0x50] 
0059ae53  test eax, eax 
0059ae55  jge 0x59ae62 
0059ae57  push 0x50 
0059ae59  push 0x40d900 
0059ae5e  push edi 
0059ae5f  push eax 
0059ae60  call ebx 
0059ae62  mov ecx, dword ptr [ebp - 0xac] 
0059ae68  mov eax, dword ptr [esi] 
0059ae6a  push ecx 
0059ae6b  push esi 
0059ae6c  call dword ptr [eax + 0x8c] 
0059ae72  xor edi, edi 
0059ae74  cmp eax, edi 
0059ae76  jge 0x59ae86 
0059ae78  push 0x8c 
0059ae7d  push 0x4109a4 
0059ae82  push esi 
0059ae83  push eax 
0059ae84  call ebx 
0059ae86  lea ecx, [ebp - 0x48] 
0059ae89  call dword ptr [0x5ea514] __vbaFreeObj
0059ae8f  mov word ptr [esi + 0x34], di 
0059ae93  mov dword ptr [ebp - 4], edi 
0059ae96  wait  
0059ae97  push 0x59aefa 
0059ae9c  jmp 0x59aef0 
0059ae9e  lea edx, [ebp - 0x44] 
0059aea1  push edx 
0059aea2  lea eax, [ebp - 0x40] 
0059aea5  push eax 
0059aea6  lea ecx, [ebp - 0x3c] 
0059aea9  push ecx 
0059aeaa  lea edx, [ebp - 0x38] 
0059aead  push edx 
0059aeae  lea eax, [ebp - 0x34] 
0059aeb1  push eax 
0059aeb2  push 5 
0059aeb4  call dword ptr [0x5ea484] __vbaFreeStrList
0059aeba  add esp, 0x18 
0059aebd  lea ecx, [ebp - 0x58] 
0059aec0  push ecx 
0059aec1  lea edx, [ebp - 0x54] 
0059aec4  push edx 
0059aec5  lea eax, [ebp - 0x50] 
0059aec8  push eax 
0059aec9  lea ecx, [ebp - 0x4c] 
0059aecc  push ecx 
0059aecd  lea edx, [ebp - 0x48] 
0059aed0  push edx 
0059aed1  push 5 
0059aed3  call dword ptr [0x5ea300] __vbaFreeObjList
0059aed9  add esp, 0x18 
0059aedc  lea eax, [ebp - 0x78] 
0059aedf  push eax 
0059aee0  lea ecx, [ebp - 0x68] 
0059aee3  push ecx 
0059aee4  push 2 
0059aee6  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059aeec  add esp, 0xc 
0059aeef  ret  
0059aef0  lea ecx, [ebp - 0x30] 
0059aef3  jmp dword ptr [0x5ea2d8] __vbaFreeVar
0059aef9  ret  
0059aefa  mov eax, dword ptr [ebp + 8] 
0059aefd  mov edx, dword ptr [eax] 
0059aeff  push eax 
0059af00  call dword ptr [edx + 8] 
0059af03  mov ecx, dword ptr [ebp - 0x14] 
0059af06  mov eax, dword ptr [ebp - 4] 
0059af09  pop edi 
0059af0a  pop esi 
0059af0b  mov dword ptr fs:[0], ecx 
0059af12  pop ebx 
0059af13  mov esp, ebp 
0059af15  pop ebp 
0059af16  ret 4 
0059af19  jmp 0x40237c 
0059af1e  call dword ptr [0x5ea458] __vbaErrorOverflow
0059af24  nop  
0059af25  nop  
0059af26  nop  
0059af27  nop  
0059af28  nop  
0059af29  nop  
0059af2a  nop  
0059af2b  nop  
0059af2c  nop  
0059af2d  nop  
0059af2e  nop  
0059af2f  nop  
