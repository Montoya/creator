0056b220  push ebp 
0056b221  mov ebp, esp 
0056b223  sub esp, 0xc 
0056b226  push 0x402376 
0056b22b  mov eax, dword ptr fs:[0] 
0056b231  push eax 
0056b232  mov dword ptr fs:[0], esp 
0056b239  sub esp, 0xe4 
0056b23f  push ebx 
0056b240  push esi 
0056b241  mov esi, dword ptr [ebp + 8] 
0056b244  push edi 
0056b245  mov eax, esi 
0056b247  and esi, 0xfffffffe 
0056b24a  mov ecx, dword ptr [esi] 
0056b24c  mov dword ptr [ebp - 0xc], esp 
0056b24f  and eax, 1 
0056b252  mov dword ptr [ebp - 8], 0x4013b8 
0056b259  push esi 
0056b25a  mov dword ptr [ebp - 4], eax 
0056b25d  mov dword ptr [ebp + 8], esi 
0056b260  call dword ptr [ecx + 4] 
0056b263  xor eax, eax 
0056b265  push 0x40ebe8 
0056b26a  lea edx, [ebp - 0x2c] 
0056b26d  push edx 
0056b26e  mov dword ptr [ebp - 0x30], eax 
0056b271  mov dword ptr [ebp - 0x34], eax 
0056b274  mov dword ptr [ebp - 0x38], eax 
0056b277  mov dword ptr [ebp - 0x3c], eax 
0056b27a  mov dword ptr [ebp - 0x40], eax 
0056b27d  mov dword ptr [ebp - 0x44], eax 
0056b280  mov dword ptr [ebp - 0x48], eax 
0056b283  mov dword ptr [ebp - 0x4c], eax 
0056b286  mov dword ptr [ebp - 0x50], eax 
0056b289  mov dword ptr [ebp - 0x60], eax 
0056b28c  mov dword ptr [ebp - 0x70], eax 
0056b28f  mov dword ptr [ebp - 0x80], eax 
0056b292  mov dword ptr [ebp - 0x90], eax 
0056b298  mov dword ptr [ebp - 0x94], eax 
0056b29e  mov dword ptr [ebp - 0x98], eax 
0056b2a4  call dword ptr [0x5ea3d8] __vbaAryConstruct
0056b2aa  mov eax, dword ptr [ebp - 0x20] 
0056b2ad  mov edi, dword ptr [0x5ea2cc] 
0056b2b3  mov ebx, 2 
0056b2b8  lea edx, [ebp - 0x80] 
0056b2bb  lea ecx, [eax + 0x10] 
0056b2be  mov dword ptr [ebp - 0x78], ebx 
0056b2c1  mov dword ptr [ebp - 0x80], ebx 
0056b2c4  call edi 
0056b2c6  mov ecx, dword ptr [ebp - 0x20] 
0056b2c9  lea edx, [ebp - 0x80] 
0056b2cc  add ecx, 0x20 
0056b2cf  mov dword ptr [ebp - 0x78], 3 
0056b2d6  mov dword ptr [ebp - 0x80], ebx 
0056b2d9  call edi 
0056b2db  mov eax, dword ptr [ebp - 0x20] 
0056b2de  lea edx, [ebp - 0x80] 
0056b2e1  lea ecx, [eax + 0x30] 
0056b2e4  mov dword ptr [ebp - 0x78], 4 
0056b2eb  mov dword ptr [ebp - 0x80], ebx 
0056b2ee  call edi 
0056b2f0  mov ecx, dword ptr [ebp - 0x20] 
0056b2f3  lea edx, [ebp - 0x80] 
0056b2f6  add ecx, 0x40 
0056b2f9  mov dword ptr [ebp - 0x78], 5 
0056b300  mov dword ptr [ebp - 0x80], ebx 
0056b303  call edi 
0056b305  mov eax, dword ptr [ebp - 0x20] 
0056b308  lea edx, [ebp - 0x80] 
0056b30b  lea ecx, [eax + 0x50] 
0056b30e  mov dword ptr [ebp - 0x78], 6 
0056b315  mov dword ptr [ebp - 0x80], ebx 
0056b318  call edi 
0056b31a  mov ecx, dword ptr [ebp - 0x20] 
0056b31d  lea edx, [ebp - 0x80] 
0056b320  add ecx, 0x60 
0056b323  mov dword ptr [ebp - 0x78], 7 
0056b32a  mov dword ptr [ebp - 0x80], ebx 
0056b32d  call edi 
0056b32f  mov eax, dword ptr [ebp - 0x20] 
0056b332  lea edx, [ebp - 0x80] 
0056b335  lea ecx, [eax + 0x70] 
0056b338  mov dword ptr [ebp - 0x78], 8 
0056b33f  mov dword ptr [ebp - 0x80], ebx 
0056b342  call edi 
0056b344  mov dword ptr [ebp - 0x78], 9 
0056b34b  mov dword ptr [ebp - 0x80], ebx 
0056b34e  lea edx, [ebp - 0x80] 
0056b351  mov ecx, dword ptr [ebp - 0x20] 
0056b354  add ecx, 0x80 
0056b35a  call edi 
0056b35c  mov edx, dword ptr [esi] 
0056b35e  push esi 
0056b35f  call dword ptr [edx + 0x30c] 
0056b365  mov edi, dword ptr [0x5ea358] 
0056b36b  push eax 
0056b36c  lea eax, [ebp - 0x38] 
0056b36f  push eax 
0056b370  call edi 
0056b372  lea edx, [ebp - 0x30] 
0056b375  mov ebx, eax 
0056b377  mov ecx, dword ptr [ebx] 
0056b379  push edx 
0056b37a  push ebx 
0056b37b  call dword ptr [ecx + 0x70] 
0056b37e  test eax, eax 
0056b380  jge 0x56b391 
0056b382  push 0x70 
0056b384  push 0x40e0fc 
0056b389  push ebx 
0056b38a  push eax 
0056b38b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b391  mov eax, dword ptr [ebp - 0x30] 
0056b394  push eax 
0056b395  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056b39b  call dword ptr [0x5ea384] __vbaFpR8
0056b3a1  fcomp qword ptr [0x401248] 
0056b3a7  fnstsw ax 
0056b3a9  test ah, 0x40 
0056b3ac  je 0x56b3b5 
0056b3ae  mov ebx, 1 
0056b3b3  jmp 0x56b3b7 
0056b3b5  xor ebx, ebx 
0056b3b7  lea ecx, [ebp - 0x30] 
0056b3ba  call dword ptr [0x5ea510] __vbaFreeStr
0056b3c0  lea ecx, [ebp - 0x38] 
0056b3c3  call dword ptr [0x5ea514] __vbaFreeObj
0056b3c9  neg ebx 
0056b3cb  test bx, bx 
0056b3ce  je 0x56b6c1 
0056b3d4  mov ecx, dword ptr [esi] 
0056b3d6  push esi 
0056b3d7  call dword ptr [ecx + 0x32c] 
0056b3dd  push eax 
0056b3de  lea edx, [ebp - 0x4c] 
0056b3e1  push edx 
0056b3e2  call edi 
0056b3e4  push 0x40c928 
0056b3e9  push 0 
0056b3eb  push 4 
0056b3ed  mov dword ptr [ebp - 0xb4], eax 
0056b3f3  mov eax, dword ptr [esi] 
0056b3f5  push esi 
0056b3f6  call dword ptr [eax + 0x3a8] 
0056b3fc  push eax 
0056b3fd  lea ecx, [ebp - 0x38] 
0056b400  push ecx 
0056b401  call edi 
0056b403  push eax 
0056b404  lea edx, [ebp - 0x60] 
0056b407  push edx 
0056b408  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056b40e  add esp, 0x10 
0056b411  push eax 
0056b412  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056b418  push eax 
0056b419  lea eax, [ebp - 0x3c] 
0056b41c  push eax 
0056b41d  call edi 
0056b41f  mov ebx, eax 
0056b421  lea edx, [ebp - 0x40] 
0056b424  push edx 
0056b425  lea eax, [ebp - 0x70] 
0056b428  push eax 
0056b429  mov dword ptr [ebp - 0x68], 0xb 
0056b430  mov dword ptr [ebp - 0x70], 2 
0056b437  mov ecx, dword ptr [ebx] 
0056b439  push ebx 
0056b43a  call dword ptr [ecx + 0x24] 
0056b43d  test eax, eax 
0056b43f  jge 0x56b450 
0056b441  push 0x24 
0056b443  push 0x40c928 
0056b448  push ebx 
0056b449  push eax 
0056b44a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b450  mov eax, dword ptr [ebp - 0x40] 
0056b453  mov ecx, dword ptr [eax] 
0056b455  lea edx, [ebp - 0x44] 
0056b458  push edx 
0056b459  push eax 
0056b45a  mov ebx, eax 
0056b45c  call dword ptr [ecx + 0x34] 
0056b45f  test eax, eax 
0056b461  jge 0x56b472 
0056b463  push 0x34 
0056b465  push 0x40c970 
0056b46a  push ebx 
0056b46b  push eax 
0056b46c  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b472  mov eax, dword ptr [ebp - 0x44] 
0056b475  mov ecx, dword ptr [ebp - 0xb4] 
0056b47b  push eax 
0056b47c  lea edx, [ebp - 0x48] 
0056b47f  mov dword ptr [ebp - 0x44], 0 
0056b486  mov ebx, dword ptr [ecx] 
0056b488  push edx 
0056b489  call edi 
0056b48b  push eax 
0056b48c  mov dword ptr [ebp - 0xe4], ebx 
0056b492  mov ebx, dword ptr [ebp - 0xb4] 
0056b498  mov eax, dword ptr [ebp - 0xe4] 
0056b49e  push ebx 
0056b49f  call dword ptr [eax + 0x5c] 
0056b4a2  test eax, eax 
0056b4a4  jge 0x56b4b5 
0056b4a6  push 0x5c 
0056b4a8  push 0x40c980 
0056b4ad  push ebx 
0056b4ae  push eax 
0056b4af  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b4b5  lea ecx, [ebp - 0x4c] 
0056b4b8  push ecx 
0056b4b9  lea edx, [ebp - 0x48] 
0056b4bc  push edx 
0056b4bd  lea eax, [ebp - 0x40] 
0056b4c0  push eax 
0056b4c1  lea ecx, [ebp - 0x3c] 
0056b4c4  push ecx 
0056b4c5  lea edx, [ebp - 0x38] 
0056b4c8  push edx 
0056b4c9  push 5 
0056b4cb  call dword ptr [0x5ea300] __vbaFreeObjList
0056b4d1  add esp, 0x18 
0056b4d4  lea eax, [ebp - 0x70] 
0056b4d7  push eax 
0056b4d8  lea ecx, [ebp - 0x60] 
0056b4db  push ecx 
0056b4dc  push 2 
0056b4de  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056b4e4  mov edx, dword ptr [esi] 
0056b4e6  add esp, 0xc 
0056b4e9  push esi 
0056b4ea  call dword ptr [edx + 0x30c] 
0056b4f0  push eax 
0056b4f1  lea eax, [ebp - 0x38] 
0056b4f4  push eax 
0056b4f5  call edi 
0056b4f7  mov ebx, dword ptr [eax] 
0056b4f9  push 1 
0056b4fb  mov dword ptr [ebp - 0xa4], eax 
0056b501  call dword ptr [0x5ea2b8] __vbaStrI2
0056b507  mov edx, eax 
0056b509  lea ecx, [ebp - 0x30] 
0056b50c  call dword ptr [0x5ea4e8] __vbaStrMove
0056b512  mov dword ptr [ebp - 0xe8], ebx 
0056b518  mov ebx, dword ptr [ebp - 0xa4] 
0056b51e  mov ecx, dword ptr [ebp - 0xe8] 
0056b524  push eax 
0056b525  push ebx 
0056b526  call dword ptr [ecx + 0x74] 
0056b529  test eax, eax 
0056b52b  jge 0x56b53c 
0056b52d  push 0x74 
0056b52f  push 0x40e0fc 
0056b534  push ebx 
0056b535  push eax 
0056b536  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b53c  lea ecx, [ebp - 0x30] 
0056b53f  call dword ptr [0x5ea510] __vbaFreeStr
0056b545  lea ecx, [ebp - 0x38] 
0056b548  call dword ptr [0x5ea514] __vbaFreeObj
0056b54e  mov eax, dword ptr [0x5e0588] 
0056b553  test eax, eax 
0056b555  mov dword ptr [ebp - 0x78], 1 
0056b55c  mov dword ptr [ebp - 0x80], 2 
0056b563  mov ebx, 0x67 
0056b568  jne 0x56b57f 
0056b56a  push 0x5e0588 
0056b56f  push 0x4090f8 
0056b574  call dword ptr [0x5ea460] __vbaNew2
0056b57a  mov eax, dword ptr [0x5e0588] 
0056b57f  mov ecx, dword ptr [ebp - 0x80] 
0056b582  sub esp, 0x10 
0056b585  mov edx, esp 
0056b587  mov dword ptr [edx], ecx 
0056b589  mov ecx, dword ptr [ebp - 0x7c] 
0056b58c  mov dword ptr [edx + 4], ecx 
0056b58f  mov ecx, dword ptr [ebp - 0x78] 
0056b592  mov dword ptr [edx + 8], ecx 
0056b595  mov ecx, dword ptr [ebp - 0x74] 
0056b598  mov dword ptr [edx + 0xc], ecx 
0056b59b  sub esp, 0x10 
0056b59e  mov edx, esp 
0056b5a0  mov ecx, 2 
0056b5a5  mov dword ptr [edx], ecx 
0056b5a7  mov ecx, dword ptr [ebp - 0x8c] 
0056b5ad  mov dword ptr [edx + 4], ecx 
0056b5b0  mov ecx, dword ptr [ebp - 0x84] 
0056b5b6  push 2 
0056b5b8  mov dword ptr [edx + 8], ebx 
0056b5bb  push 5 
0056b5bd  mov dword ptr [edx + 0xc], ecx 
0056b5c0  mov edx, dword ptr [eax] 
0056b5c2  push eax 
0056b5c3  call dword ptr [edx + 0x34c] 
0056b5c9  push eax 
0056b5ca  lea eax, [ebp - 0x38] 
0056b5cd  push eax 
0056b5ce  call edi 
0056b5d0  push eax 
0056b5d1  call dword ptr [0x5ea2e4] __vbaLateIdCall
0056b5d7  add esp, 0x2c 
0056b5da  lea ecx, [ebp - 0x38] 
0056b5dd  call dword ptr [0x5ea514] __vbaFreeObj
0056b5e3  mov eax, dword ptr [0x5e05ec] 
0056b5e8  test eax, eax 
0056b5ea  jne 0x56b5fc 
0056b5ec  push 0x5e05ec 
0056b5f1  push 0x404364 
0056b5f6  call dword ptr [0x5ea460] __vbaNew2
0056b5fc  mov ebx, dword ptr [0x5e05ec] 
0056b602  sub esp, 0x10 
0056b605  mov edx, esp 
0056b607  mov eax, 0xa 
0056b60c  mov dword ptr [edx], eax 
0056b60e  mov dword ptr [ebp - 0x80], eax 
0056b611  mov eax, dword ptr [ebp - 0x8c] 
0056b617  mov dword ptr [edx + 4], eax 
0056b61a  mov eax, 0x80020004 
0056b61f  mov dword ptr [edx + 8], eax 
0056b622  mov eax, dword ptr [ebp - 0x84] 
0056b628  mov dword ptr [edx + 0xc], eax 
0056b62b  mov eax, dword ptr [ebp - 0x80] 
0056b62e  sub esp, 0x10 
0056b631  mov edx, esp 
0056b633  mov dword ptr [edx], eax 
0056b635  mov eax, dword ptr [ebp - 0x7c] 
0056b638  mov dword ptr [edx + 4], eax 
0056b63b  mov dword ptr [ebp - 0x78], 0x80020004 
0056b642  mov eax, dword ptr [ebp - 0x78] 
0056b645  mov ecx, dword ptr [ebx] 
0056b647  mov dword ptr [edx + 8], eax 
0056b64a  mov eax, dword ptr [ebp - 0x74] 
0056b64d  push ebx 
0056b64e  mov dword ptr [edx + 0xc], eax 
0056b651  call dword ptr [ecx + 0x2b0] 
0056b657  test eax, eax 
0056b659  jge 0x56b66d 
0056b65b  push 0x2b0 
0056b660  push 0x40d91c 
0056b665  push ebx 
0056b666  push eax 
0056b667  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b66d  mov eax, dword ptr [0x5e05ec] 
0056b672  test eax, eax 
0056b674  jne 0x56b686 
0056b676  push 0x5e05ec 
0056b67b  push 0x404364 
0056b680  call dword ptr [0x5ea460] __vbaNew2
0056b686  mov ebx, dword ptr [0x5e05ec] 
0056b68c  mov ecx, dword ptr [ebx] 
0056b68e  push ebx 
0056b68f  call dword ptr [ecx + 0x2a0] 
0056b695  test eax, eax 
0056b697  jge 0x56b6ab 
0056b699  push 0x2a0 
0056b69e  push 0x40d91c 
0056b6a3  push ebx 
0056b6a4  push eax 
0056b6a5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b6ab  lea edx, [ebp - 0x94] 
0056b6b1  push edx 
0056b6b2  mov dword ptr [ebp - 0x94], 0xffffffff 
0056b6bc  call 0x5b20f0 
0056b6c1  mov eax, dword ptr [esi] 
0056b6c3  push esi 
0056b6c4  call dword ptr [eax + 0x30c] 
0056b6ca  push eax 
0056b6cb  lea ecx, [ebp - 0x38] 
0056b6ce  push ecx 
0056b6cf  call edi 
0056b6d1  mov ebx, eax 
0056b6d3  mov edx, dword ptr [ebx] 
0056b6d5  lea eax, [ebp - 0x30] 
0056b6d8  push eax 
0056b6d9  push ebx 
0056b6da  call dword ptr [edx + 0x70] 
0056b6dd  test eax, eax 
0056b6df  jge 0x56b6f0 
0056b6e1  push 0x70 
0056b6e3  push 0x40e0fc 
0056b6e8  push ebx 
0056b6e9  push eax 
0056b6ea  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b6f0  mov ecx, dword ptr [ebp - 0x30] 
0056b6f3  push ecx 
0056b6f4  push 0x40ebd8 
0056b6f9  call dword ptr [0x5ea3bc] __vbaStrCmp
0056b6ff  mov ebx, eax 
0056b701  neg ebx 
0056b703  sbb ebx, ebx 
0056b705  inc ebx 
0056b706  lea ecx, [ebp - 0x30] 
0056b709  neg ebx 
0056b70b  call dword ptr [0x5ea510] __vbaFreeStr
0056b711  lea ecx, [ebp - 0x38] 
0056b714  call dword ptr [0x5ea514] __vbaFreeObj
0056b71a  test bx, bx 
0056b71d  mov edx, dword ptr [esi] 
0056b71f  push esi 
0056b720  je 0x56bb41 
0056b726  call dword ptr [edx + 0x30c] 
0056b72c  push eax 
0056b72d  lea eax, [ebp - 0x38] 
0056b730  push eax 
0056b731  call edi 
0056b733  mov ebx, eax 
0056b735  mov ecx, dword ptr [ebx] 
0056b737  push 0x40ebe0 
0056b73c  push ebx 
0056b73d  call dword ptr [ecx + 0x74] 
0056b740  test eax, eax 
0056b742  jge 0x56b753 
0056b744  push 0x74 
0056b746  push 0x40e0fc 
0056b74b  push ebx 
0056b74c  push eax 
0056b74d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b753  lea ecx, [ebp - 0x38] 
0056b756  call dword ptr [0x5ea514] __vbaFreeObj
0056b75c  mov edx, dword ptr [esi] 
0056b75e  push esi 
0056b75f  call dword ptr [edx + 0x330] 
0056b765  push eax 
0056b766  lea eax, [ebp - 0x38] 
0056b769  push eax 
0056b76a  call edi 
0056b76c  lea edx, [ebp - 0x94] 
0056b772  mov ebx, eax 
0056b774  mov ecx, dword ptr [ebx] 
0056b776  push edx 
0056b777  push ebx 
0056b778  call dword ptr [ecx + 0x80] 
0056b77e  test eax, eax 
0056b780  jge 0x56b794 
0056b782  push 0x80 
0056b787  push 0x40c980 
0056b78c  push ebx 
0056b78d  push eax 
0056b78e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b794  xor ebx, ebx 
0056b796  cmp word ptr [ebp - 0x94], -1 
0056b79e  lea ecx, [ebp - 0x38] 
0056b7a1  sete bl 
0056b7a4  neg ebx 
0056b7a6  call dword ptr [0x5ea514] __vbaFreeObj
0056b7ac  test bx, bx 
0056b7af  je 0x56b8c2 
0056b7b5  mov eax, dword ptr [esi] 
0056b7b7  push esi 
0056b7b8  call dword ptr [eax + 0x330] 
0056b7be  push eax 
0056b7bf  lea ecx, [ebp - 0x4c] 
0056b7c2  push ecx 
0056b7c3  call edi 
0056b7c5  mov edx, dword ptr [esi] 
0056b7c7  push 0x40c928 
0056b7cc  push 0 
0056b7ce  push 4 
0056b7d0  push esi 
0056b7d1  mov dword ptr [ebp - 0xb4], eax 
0056b7d7  call dword ptr [edx + 0x3a8] 
0056b7dd  push eax 
0056b7de  lea eax, [ebp - 0x38] 
0056b7e1  push eax 
0056b7e2  call edi 
0056b7e4  push eax 
0056b7e5  lea ecx, [ebp - 0x60] 
0056b7e8  push ecx 
0056b7e9  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056b7ef  add esp, 0x10 
0056b7f2  push eax 
0056b7f3  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056b7f9  push eax 
0056b7fa  lea edx, [ebp - 0x3c] 
0056b7fd  push edx 
0056b7fe  call edi 
0056b800  lea ecx, [ebp - 0x40] 
0056b803  push ecx 
0056b804  lea edx, [ebp - 0x70] 
0056b807  mov ebx, eax 
0056b809  push edx 
0056b80a  mov dword ptr [ebp - 0x68], 1 
0056b811  mov dword ptr [ebp - 0x70], 2 
0056b818  mov eax, dword ptr [ebx] 
0056b81a  push ebx 
0056b81b  call dword ptr [eax + 0x24] 
0056b81e  test eax, eax 
0056b820  jge 0x56b831 
0056b822  push 0x24 
0056b824  push 0x40c928 
0056b829  push ebx 
0056b82a  push eax 
0056b82b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b831  mov eax, dword ptr [ebp - 0x40] 
0056b834  mov ecx, dword ptr [eax] 
0056b836  lea edx, [ebp - 0x44] 
0056b839  push edx 
0056b83a  push eax 
0056b83b  mov ebx, eax 
0056b83d  call dword ptr [ecx + 0x34] 
0056b840  test eax, eax 
0056b842  jge 0x56b853 
0056b844  push 0x34 
0056b846  push 0x40c970 
0056b84b  push ebx 
0056b84c  push eax 
0056b84d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b853  mov eax, dword ptr [ebp - 0x44] 
0056b856  mov ecx, dword ptr [ebp - 0xb4] 
0056b85c  push eax 
0056b85d  lea edx, [ebp - 0x48] 
0056b860  mov dword ptr [ebp - 0x44], 0 
0056b867  mov ebx, dword ptr [ecx] 
0056b869  push edx 
0056b86a  call edi 
0056b86c  push eax 
0056b86d  mov dword ptr [ebp - 0xec], ebx 
0056b873  mov ebx, dword ptr [ebp - 0xb4] 
0056b879  mov eax, dword ptr [ebp - 0xec] 
0056b87f  push ebx 
0056b880  call dword ptr [eax + 0x5c] 
0056b883  test eax, eax 
0056b885  jge 0x56b896 
0056b887  push 0x5c 
0056b889  push 0x40c980 
0056b88e  push ebx 
0056b88f  push eax 
0056b890  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b896  lea ecx, [ebp - 0x4c] 
0056b899  push ecx 
0056b89a  lea edx, [ebp - 0x48] 
0056b89d  push edx 
0056b89e  lea eax, [ebp - 0x40] 
0056b8a1  push eax 
0056b8a2  lea ecx, [ebp - 0x3c] 
0056b8a5  push ecx 
0056b8a6  lea edx, [ebp - 0x38] 
0056b8a9  push edx 
0056b8aa  push 5 
0056b8ac  call dword ptr [0x5ea300] __vbaFreeObjList
0056b8b2  add esp, 0x18 
0056b8b5  lea eax, [ebp - 0x70] 
0056b8b8  push eax 
0056b8b9  lea ecx, [ebp - 0x60] 
0056b8bc  push ecx 
0056b8bd  jmp 0x56b9ca 
0056b8c2  mov edx, dword ptr [esi] 
0056b8c4  push esi 
0056b8c5  call dword ptr [edx + 0x330] 
0056b8cb  push eax 
0056b8cc  lea eax, [ebp - 0x4c] 
0056b8cf  push eax 
0056b8d0  call edi 
0056b8d2  mov ecx, dword ptr [esi] 
0056b8d4  push 0x40c928 
0056b8d9  push 0 
0056b8db  push 4 
0056b8dd  push esi 
0056b8de  mov dword ptr [ebp - 0xb4], eax 
0056b8e4  call dword ptr [ecx + 0x3a8] 
0056b8ea  push eax 
0056b8eb  lea edx, [ebp - 0x38] 
0056b8ee  push edx 
0056b8ef  call edi 
0056b8f1  push eax 
0056b8f2  lea eax, [ebp - 0x60] 
0056b8f5  push eax 
0056b8f6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056b8fc  add esp, 0x10 
0056b8ff  push eax 
0056b900  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056b906  push eax 
0056b907  lea ecx, [ebp - 0x3c] 
0056b90a  push ecx 
0056b90b  call edi 
0056b90d  mov ebx, eax 
0056b90f  lea eax, [ebp - 0x40] 
0056b912  push eax 
0056b913  lea ecx, [ebp - 0x70] 
0056b916  push ecx 
0056b917  mov dword ptr [ebp - 0x68], 0xc 
0056b91e  mov dword ptr [ebp - 0x70], 2 
0056b925  mov edx, dword ptr [ebx] 
0056b927  push ebx 
0056b928  call dword ptr [edx + 0x24] 
0056b92b  test eax, eax 
0056b92d  jge 0x56b93e 
0056b92f  push 0x24 
0056b931  push 0x40c928 
0056b936  push ebx 
0056b937  push eax 
0056b938  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b93e  mov eax, dword ptr [ebp - 0x40] 
0056b941  mov edx, dword ptr [eax] 
0056b943  lea ecx, [ebp - 0x44] 
0056b946  push ecx 
0056b947  push eax 
0056b948  mov ebx, eax 
0056b94a  call dword ptr [edx + 0x34] 
0056b94d  test eax, eax 
0056b94f  jge 0x56b960 
0056b951  push 0x34 
0056b953  push 0x40c970 
0056b958  push ebx 
0056b959  push eax 
0056b95a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b960  mov eax, dword ptr [ebp - 0x44] 
0056b963  mov edx, dword ptr [ebp - 0xb4] 
0056b969  push eax 
0056b96a  lea eax, [ebp - 0x48] 
0056b96d  mov dword ptr [ebp - 0x44], 0 
0056b974  mov ebx, dword ptr [edx] 
0056b976  push eax 
0056b977  call edi 
0056b979  mov dword ptr [ebp - 0xf0], ebx 
0056b97f  mov ebx, dword ptr [ebp - 0xb4] 
0056b985  mov ecx, dword ptr [ebp - 0xf0] 
0056b98b  push eax 
0056b98c  push ebx 
0056b98d  call dword ptr [ecx + 0x5c] 
0056b990  test eax, eax 
0056b992  jge 0x56b9a3 
0056b994  push 0x5c 
0056b996  push 0x40c980 
0056b99b  push ebx 
0056b99c  push eax 
0056b99d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b9a3  lea edx, [ebp - 0x4c] 
0056b9a6  push edx 
0056b9a7  lea eax, [ebp - 0x48] 
0056b9aa  push eax 
0056b9ab  lea ecx, [ebp - 0x40] 
0056b9ae  push ecx 
0056b9af  lea edx, [ebp - 0x3c] 
0056b9b2  push edx 
0056b9b3  lea eax, [ebp - 0x38] 
0056b9b6  push eax 
0056b9b7  push 5 
0056b9b9  call dword ptr [0x5ea300] __vbaFreeObjList
0056b9bf  add esp, 0x18 
0056b9c2  lea ecx, [ebp - 0x70] 
0056b9c5  push ecx 
0056b9c6  lea edx, [ebp - 0x60] 
0056b9c9  push edx 
0056b9ca  push 2 
0056b9cc  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056b9d2  mov eax, dword ptr [0x5e0600] 
0056b9d7  add esp, 0xc 
0056b9da  test eax, eax 
0056b9dc  jne 0x56b9f3 
0056b9de  push 0x5e0600 
0056b9e3  push 0x40a204 
0056b9e8  call dword ptr [0x5ea460] __vbaNew2
0056b9ee  mov eax, dword ptr [0x5e0600] 
0056b9f3  mov ecx, dword ptr [eax] 
0056b9f5  push eax 
0056b9f6  call dword ptr [ecx + 0x32c] 
0056b9fc  push eax 
0056b9fd  lea edx, [ebp - 0x4c] 
0056ba00  push edx 
0056ba01  call edi 
0056ba03  push 0x40c928 
0056ba08  push 0 
0056ba0a  push 4 
0056ba0c  mov dword ptr [ebp - 0xb4], eax 
0056ba12  mov eax, dword ptr [esi] 
0056ba14  push esi 
0056ba15  call dword ptr [eax + 0x3a8] 
0056ba1b  push eax 
0056ba1c  lea ecx, [ebp - 0x38] 
0056ba1f  push ecx 
0056ba20  call edi 
0056ba22  push eax 
0056ba23  lea edx, [ebp - 0x60] 
0056ba26  push edx 
0056ba27  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056ba2d  add esp, 0x10 
0056ba30  push eax 
0056ba31  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056ba37  push eax 
0056ba38  lea eax, [ebp - 0x3c] 
0056ba3b  push eax 
0056ba3c  call edi 
0056ba3e  mov ebx, eax 
0056ba40  lea edx, [ebp - 0x40] 
0056ba43  push edx 
0056ba44  lea eax, [ebp - 0x70] 
0056ba47  push eax 
0056ba48  mov dword ptr [ebp - 0x68], 0xa 
0056ba4f  mov dword ptr [ebp - 0x70], 2 
0056ba56  mov ecx, dword ptr [ebx] 
0056ba58  push ebx 
0056ba59  call dword ptr [ecx + 0x24] 
0056ba5c  test eax, eax 
0056ba5e  jge 0x56ba6f 
0056ba60  push 0x24 
0056ba62  push 0x40c928 
0056ba67  push ebx 
0056ba68  push eax 
0056ba69  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056ba6f  mov eax, dword ptr [ebp - 0x40] 
0056ba72  mov ecx, dword ptr [eax] 
0056ba74  lea edx, [ebp - 0x44] 
0056ba77  push edx 
0056ba78  push eax 
0056ba79  mov ebx, eax 
0056ba7b  call dword ptr [ecx + 0x34] 
0056ba7e  test eax, eax 
0056ba80  jge 0x56ba91 
0056ba82  push 0x34 
0056ba84  push 0x40c970 
0056ba89  push ebx 
0056ba8a  push eax 
0056ba8b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056ba91  mov eax, dword ptr [ebp - 0x44] 
0056ba94  mov ecx, dword ptr [ebp - 0xb4] 
0056ba9a  push eax 
0056ba9b  lea edx, [ebp - 0x48] 
0056ba9e  mov dword ptr [ebp - 0x44], 0 
0056baa5  mov ebx, dword ptr [ecx] 
0056baa7  push edx 
0056baa8  call edi 
0056baaa  push eax 
0056baab  mov dword ptr [ebp - 0xf4], ebx 
0056bab1  mov ebx, dword ptr [ebp - 0xb4] 
0056bab7  mov eax, dword ptr [ebp - 0xf4] 
0056babd  push ebx 
0056babe  call dword ptr [eax + 0x5c] 
0056bac1  test eax, eax 
0056bac3  jge 0x56bad4 
0056bac5  push 0x5c 
0056bac7  push 0x40c980 
0056bacc  push ebx 
0056bacd  push eax 
0056bace  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056bad4  lea ecx, [ebp - 0x4c] 
0056bad7  push ecx 
0056bad8  lea edx, [ebp - 0x48] 
0056badb  push edx 
0056badc  lea eax, [ebp - 0x40] 
0056badf  push eax 
0056bae0  lea ecx, [ebp - 0x3c] 
0056bae3  push ecx 
0056bae4  lea edx, [ebp - 0x38] 
0056bae7  push edx 
0056bae8  push 5 
0056baea  call dword ptr [0x5ea300] __vbaFreeObjList
0056baf0  add esp, 0x18 
0056baf3  lea eax, [ebp - 0x70] 
0056baf6  push eax 
0056baf7  lea ecx, [ebp - 0x60] 
0056bafa  push ecx 
0056bafb  push 2 
0056bafd  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056bb03  mov edx, dword ptr [esi] 
0056bb05  add esp, 0xc 
0056bb08  push esi 
0056bb09  call dword ptr [edx + 0x30c] 
0056bb0f  push eax 
0056bb10  lea eax, [ebp - 0x38] 
0056bb13  push eax 
0056bb14  call edi 
0056bb16  mov esi, eax 
0056bb18  mov ecx, dword ptr [esi] 
0056bb1a  push 0 
0056bb1c  push esi 
0056bb1d  call dword ptr [ecx + 0x5c] 
0056bb20  test eax, eax 
0056bb22  jge 0x56bb33 
0056bb24  push 0x5c 
0056bb26  push 0x40e0fc 
0056bb2b  push esi 
0056bb2c  push eax 
0056bb2d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056bb33  lea ecx, [ebp - 0x38] 
0056bb36  call dword ptr [0x5ea514] __vbaFreeObj
0056bb3c  jmp 0x56bd65 
0056bb41  call dword ptr [edx + 0x30c] 
0056bb47  push eax 
0056bb48  lea eax, [ebp - 0x38] 
0056bb4b  push eax 
0056bb4c  call edi 
0056bb4e  lea edx, [ebp - 0x30] 
0056bb51  mov ebx, eax 
0056bb53  mov ecx, dword ptr [ebx] 
0056bb55  push edx 
0056bb56  push ebx 
0056bb57  call dword ptr [ecx + 0x70] 
0056bb5a  test eax, eax 
0056bb5c  jge 0x56bb6d 
0056bb5e  push 0x70 
0056bb60  push 0x40e0fc 
0056bb65  push ebx 
0056bb66  push eax 
0056bb67  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056bb6d  mov eax, dword ptr [ebp - 0x30] 
0056bb70  push eax 
0056bb71  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056bb77  fstp qword ptr [ebp - 0xa0] 
0056bb7d  mov ecx, dword ptr [esi] 
0056bb7f  push esi 
0056bb80  call dword ptr [ecx + 0x330] 
0056bb86  push eax 
0056bb87  lea edx, [ebp - 0x50] 
0056bb8a  push edx 
0056bb8b  call edi 
0056bb8d  push 0x40c928 
0056bb92  push 0 
0056bb94  push 4 
0056bb96  mov dword ptr [ebp - 0xc0], eax 
0056bb9c  mov eax, dword ptr [esi] 
0056bb9e  push esi 
0056bb9f  call dword ptr [eax + 0x3a8] 
0056bba5  push eax 
0056bba6  lea ecx, [ebp - 0x3c] 
0056bba9  push ecx 
0056bbaa  call edi 
0056bbac  push eax 
0056bbad  lea edx, [ebp - 0x60] 
0056bbb0  push edx 
0056bbb1  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056bbb7  add esp, 0x10 
0056bbba  push eax 
0056bbbb  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056bbc1  push eax 
0056bbc2  lea eax, [ebp - 0x40] 
0056bbc5  push eax 
0056bbc6  call edi 
0056bbc8  fld qword ptr [ebp - 0xa0] 
0056bbce  mov dword ptr [ebp - 0xb0], eax 
0056bbd4  call dword ptr [0x5ea4cc] __vbaFpI4
0056bbda  mov ebx, eax 
0056bbdc  cmp ebx, 0xa 
0056bbdf  jb 0x56bbe7 
0056bbe1  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
0056bbe7  mov eax, dword ptr [ebp - 0xb0] 
0056bbed  mov ecx, dword ptr [eax] 
0056bbef  lea edx, [ebp - 0x44] 
0056bbf2  push edx 
0056bbf3  mov edx, dword ptr [ebp - 0x20] 
0056bbf6  shl ebx, 4 
0056bbf9  add ebx, edx 
0056bbfb  push ebx 
0056bbfc  push eax 
0056bbfd  call dword ptr [ecx + 0x24] 
0056bc00  test eax, eax 
0056bc02  jge 0x56bc19 
0056bc04  mov ecx, dword ptr [ebp - 0xb0] 
0056bc0a  push 0x24 
0056bc0c  push 0x40c928 
0056bc11  push ecx 
0056bc12  push eax 
0056bc13  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056bc19  mov eax, dword ptr [ebp - 0x44] 
0056bc1c  mov edx, dword ptr [eax] 
0056bc1e  lea ecx, [ebp - 0x48] 
0056bc21  push ecx 
0056bc22  push eax 
0056bc23  mov ebx, eax 
0056bc25  call dword ptr [edx + 0x34] 
0056bc28  test eax, eax 
0056bc2a  jge 0x56bc3b 
0056bc2c  push 0x34 
0056bc2e  push 0x40c970 
0056bc33  push ebx 
0056bc34  push eax 
0056bc35  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056bc3b  mov eax, dword ptr [ebp - 0x48] 
0056bc3e  mov edx, dword ptr [ebp - 0xc0] 
0056bc44  push eax 
0056bc45  lea eax, [ebp - 0x4c] 
0056bc48  mov dword ptr [ebp - 0x48], 0 
0056bc4f  mov ebx, dword ptr [edx] 
0056bc51  push eax 
0056bc52  call edi 
0056bc54  mov dword ptr [ebp - 0xf8], ebx 
0056bc5a  mov ebx, dword ptr [ebp - 0xc0] 
0056bc60  mov ecx, dword ptr [ebp - 0xf8] 
0056bc66  push eax 
0056bc67  push ebx 
0056bc68  call dword ptr [ecx + 0x5c] 
0056bc6b  test eax, eax 
0056bc6d  jge 0x56bc7e 
0056bc6f  push 0x5c 
0056bc71  push 0x40c980 
0056bc76  push ebx 
0056bc77  push eax 
0056bc78  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056bc7e  lea ecx, [ebp - 0x30] 
0056bc81  call dword ptr [0x5ea510] __vbaFreeStr
0056bc87  lea edx, [ebp - 0x50] 
0056bc8a  push edx 
0056bc8b  lea eax, [ebp - 0x4c] 
0056bc8e  push eax 
0056bc8f  lea ecx, [ebp - 0x44] 
0056bc92  push ecx 
0056bc93  lea edx, [ebp - 0x40] 
0056bc96  push edx 
0056bc97  lea eax, [ebp - 0x3c] 
0056bc9a  push eax 
0056bc9b  lea ecx, [ebp - 0x38] 
0056bc9e  push ecx 
0056bc9f  push 6 
0056bca1  call dword ptr [0x5ea300] __vbaFreeObjList
0056bca7  add esp, 0x1c 
0056bcaa  lea ecx, [ebp - 0x60] 
0056bcad  call dword ptr [0x5ea2d8] __vbaFreeVar
0056bcb3  mov edx, dword ptr [esi] 
0056bcb5  push esi 
0056bcb6  call dword ptr [edx + 0x30c] 
0056bcbc  push eax 
0056bcbd  lea eax, [ebp - 0x3c] 
0056bcc0  push eax 
0056bcc1  call edi 
0056bcc3  mov ecx, dword ptr [esi] 
0056bcc5  push esi 
0056bcc6  mov ebx, eax 
0056bcc8  call dword ptr [ecx + 0x30c] 
0056bcce  push eax 
0056bccf  lea edx, [ebp - 0x38] 
0056bcd2  push edx 
0056bcd3  call edi 
0056bcd5  lea ecx, [ebp - 0x30] 
0056bcd8  mov esi, eax 
0056bcda  mov eax, dword ptr [esi] 
0056bcdc  push ecx 
0056bcdd  push esi 
0056bcde  call dword ptr [eax + 0x70] 
0056bce1  test eax, eax 
0056bce3  jge 0x56bcf4 
0056bce5  push 0x70 
0056bce7  push 0x40e0fc 
0056bcec  push esi 
0056bced  push eax 
0056bcee  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056bcf4  mov edx, dword ptr [ebp - 0x30] 
0056bcf7  mov esi, dword ptr [ebx] 
0056bcf9  push edx 
0056bcfa  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056bd00  fsub qword ptr [0x401258] 
0056bd06  sub esp, 8 
0056bd09  fnstsw ax 
0056bd0b  test al, 0xd 
0056bd0d  jne 0x56bdfa 
0056bd13  fstp qword ptr [esp] 
0056bd16  call dword ptr [0x5ea3ec] __vbaStrR8
0056bd1c  mov edx, eax 
0056bd1e  lea ecx, [ebp - 0x34] 
0056bd21  call dword ptr [0x5ea4e8] __vbaStrMove
0056bd27  push eax 
0056bd28  push ebx 
0056bd29  call dword ptr [esi + 0x74] 
0056bd2c  test eax, eax 
0056bd2e  jge 0x56bd3f 
0056bd30  push 0x74 
0056bd32  push 0x40e0fc 
0056bd37  push ebx 
0056bd38  push eax 
0056bd39  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056bd3f  lea eax, [ebp - 0x34] 
0056bd42  push eax 
0056bd43  lea ecx, [ebp - 0x30] 
0056bd46  push ecx 
0056bd47  push 2 
0056bd49  call dword ptr [0x5ea484] __vbaFreeStrList
0056bd4f  add esp, 0xc 
0056bd52  lea edx, [ebp - 0x3c] 
0056bd55  push edx 
0056bd56  lea eax, [ebp - 0x38] 
0056bd59  push eax 
0056bd5a  push 2 
0056bd5c  call dword ptr [0x5ea300] __vbaFreeObjList
0056bd62  add esp, 0xc 
0056bd65  mov dword ptr [ebp - 4], 0 
0056bd6c  wait  
0056bd6d  push 0x56bddb 
0056bd72  jmp 0x56bdc2 
0056bd74  lea ecx, [ebp - 0x34] 
0056bd77  push ecx 
0056bd78  lea edx, [ebp - 0x30] 
0056bd7b  push edx 
0056bd7c  push 2 
0056bd7e  call dword ptr [0x5ea484] __vbaFreeStrList
0056bd84  add esp, 0xc 
0056bd87  lea eax, [ebp - 0x50] 
0056bd8a  push eax 
0056bd8b  lea ecx, [ebp - 0x4c] 
0056bd8e  push ecx 
0056bd8f  lea edx, [ebp - 0x48] 
0056bd92  push edx 
0056bd93  lea eax, [ebp - 0x44] 
0056bd96  push eax 
0056bd97  lea ecx, [ebp - 0x40] 
0056bd9a  push ecx 
0056bd9b  lea edx, [ebp - 0x3c] 
0056bd9e  push edx 
0056bd9f  lea eax, [ebp - 0x38] 
0056bda2  push eax 
0056bda3  push 7 
0056bda5  call dword ptr [0x5ea300] __vbaFreeObjList
0056bdab  add esp, 0x20 
0056bdae  lea ecx, [ebp - 0x70] 
0056bdb1  push ecx 
0056bdb2  lea edx, [ebp - 0x60] 
0056bdb5  push edx 
0056bdb6  push 2 
0056bdb8  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056bdbe  add esp, 0xc 
0056bdc1  ret  
0056bdc2  lea ecx, [ebp - 0x98] 
0056bdc8  push ecx 
0056bdc9  lea eax, [ebp - 0x2c] 
0056bdcc  push 0 
0056bdce  mov dword ptr [ebp - 0x98], eax 
0056bdd4  call dword ptr [0x5ea330] __vbaAryDestruct
0056bdda  ret  
0056bddb  mov eax, dword ptr [ebp + 8] 
0056bdde  mov edx, dword ptr [eax] 
0056bde0  push eax 
0056bde1  call dword ptr [edx + 8] 
0056bde4  mov ecx, dword ptr [ebp - 0x14] 
0056bde7  mov eax, dword ptr [ebp - 4] 
0056bdea  pop edi 
0056bdeb  pop esi 
0056bdec  mov dword ptr fs:[0], ecx 
0056bdf3  pop ebx 
0056bdf4  mov esp, ebp 
0056bdf6  pop ebp 
0056bdf7  ret 4 
0056bdfa  jmp 0x40237c 
0056bdff  nop  
