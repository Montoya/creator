00559f60  push ebp 
00559f61  mov ebp, esp 
00559f63  sub esp, 0xc 
00559f66  push 0x402376 
00559f6b  mov eax, dword ptr fs:[0] 
00559f71  push eax 
00559f72  mov dword ptr fs:[0], esp 
00559f79  sub esp, 0xac 
00559f7f  mov eax, dword ptr [ebp + 8] 
00559f82  push ebx 
00559f83  push esi 
00559f84  push edi 
00559f85  mov ecx, eax 
00559f87  and eax, 0xfffffffe 
00559f8a  mov edx, dword ptr [eax] 
00559f8c  mov dword ptr [ebp - 0xc], esp 
00559f8f  and ecx, 1 
00559f92  mov dword ptr [ebp - 8], 0x401160 
00559f99  push eax 
00559f9a  mov dword ptr [ebp - 4], ecx 
00559f9d  mov dword ptr [ebp + 8], eax 
00559fa0  call dword ptr [edx + 4] 
00559fa3  xor esi, esi 
00559fa5  push 0x5e017c 
00559faa  lea eax, [ebp - 0x60] 
00559fad  mov dword ptr [ebp - 0x60], esi 
00559fb0  push eax 
00559fb1  mov dword ptr [ebp - 0x24], esi 
00559fb4  mov dword ptr [ebp - 0x28], esi 
00559fb7  mov dword ptr [ebp - 0x2c], esi 
00559fba  mov dword ptr [ebp - 0x30], esi 
00559fbd  mov dword ptr [ebp - 0x40], esi 
00559fc0  mov dword ptr [ebp - 0x50], esi 
00559fc3  mov dword ptr [ebp - 0x70], esi 
00559fc6  mov dword ptr [ebp - 0x80], esi 
00559fc9  mov dword ptr [ebp - 0x84], esi 
00559fcf  mov dword ptr [ebp - 0xa4], esi 
00559fd5  mov dword ptr [ebp - 0xb4], esi 
00559fdb  mov dword ptr [ebp - 0x58], 1 
00559fe2  mov dword ptr [ebp - 0x60], 0x8002 
00559fe9  call dword ptr [0x5ea3c0] __vbaVarTstEq
00559fef  test ax, ax 
00559ff2  je 0x55a019 
00559ff4  mov edx, 0x40e140 
00559ff9  lea ecx, [ebp - 0x28] 
00559ffc  call dword ptr [0x5ea474] __vbaStrCopy
0055a002  lea ecx, [ebp - 0x28] 
0055a005  push ecx 
0055a006  call 0x5b0550 
0055a00b  lea ecx, [ebp - 0x28] 
0055a00e  call dword ptr [0x5ea510] __vbaFreeStr
0055a014  jmp 0x55a7a3 
0055a019  mov eax, dword ptr [0x5e0588] 
0055a01e  cmp eax, esi 
0055a020  mov dword ptr [ebp - 0x58], 0xd 
0055a027  mov dword ptr [ebp - 0x60], 2 
0055a02e  jne 0x55a049 
0055a030  mov edi, dword ptr [0x5ea460] 
0055a036  push 0x5e0588 
0055a03b  push 0x4090f8 
0055a040  call edi 
0055a042  mov eax, dword ptr [0x5e0588] 
0055a047  jmp 0x55a04f 
0055a049  mov edi, dword ptr [0x5ea460] 
0055a04f  mov ecx, dword ptr [ebp - 0x60] 
0055a052  sub esp, 0x10 
0055a055  mov edx, esp 
0055a057  mov dword ptr [edx], ecx 
0055a059  mov ecx, dword ptr [ebp - 0x5c] 
0055a05c  mov dword ptr [edx + 4], ecx 
0055a05f  mov ecx, dword ptr [ebp - 0x58] 
0055a062  mov dword ptr [edx + 8], ecx 
0055a065  mov ecx, dword ptr [ebp - 0x54] 
0055a068  push 1 
0055a06a  push 0x19 
0055a06c  mov dword ptr [edx + 0xc], ecx 
0055a06f  mov edx, dword ptr [eax] 
0055a071  push eax 
0055a072  call dword ptr [edx + 0x34c] 
0055a078  mov ebx, dword ptr [0x5ea358] 
0055a07e  push eax 
0055a07f  lea eax, [ebp - 0x2c] 
0055a082  push eax 
0055a083  call ebx 
0055a085  push eax 
0055a086  lea ecx, [ebp - 0x40] 
0055a089  push ecx 
0055a08a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055a090  add esp, 0x20 
0055a093  push eax 
0055a094  call dword ptr [0x5ea450] __vbaI2Var
0055a09a  xor esi, esi 
0055a09c  mov si, ax 
0055a09f  dec si 
0055a0a1  neg si 
0055a0a4  lea ecx, [ebp - 0x2c] 
0055a0a7  sbb esi, esi 
0055a0a9  inc esi 
0055a0aa  xor edx, edx 
0055a0ac  neg esi 
0055a0ae  cmp word ptr [0x5e0072], dx 
0055a0b5  sete dl 
0055a0b8  neg edx 
0055a0ba  or esi, edx 
0055a0bc  call dword ptr [0x5ea514] __vbaFreeObj
0055a0c2  lea ecx, [ebp - 0x40] 
0055a0c5  call dword ptr [0x5ea2d8] __vbaFreeVar
0055a0cb  test si, si 
0055a0ce  je 0x55a348 
0055a0d4  mov eax, dword ptr [0x5e0614] 
0055a0d9  test eax, eax 
0055a0db  jne 0x55a0e9 
0055a0dd  push 0x5e0614 
0055a0e2  push 0x4039a8 
0055a0e7  call edi 
0055a0e9  mov esi, dword ptr [0x5e0614] 
0055a0ef  mov eax, dword ptr [esi] 
0055a0f1  push 0x40e150 
0055a0f6  push esi 
0055a0f7  call dword ptr [eax + 0x1c4] 
0055a0fd  test eax, eax 
0055a0ff  jge 0x55a113 
0055a101  push 0x1c4 
0055a106  push 0x40e15c 
0055a10b  push esi 
0055a10c  push eax 
0055a10d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055a113  mov eax, dword ptr [0x5e0614] 
0055a118  test eax, eax 
0055a11a  jne 0x55a12d 
0055a11c  push 0x5e0614 
0055a121  push 0x4039a8 
0055a126  call edi 
0055a128  mov eax, dword ptr [0x5e0614] 
0055a12d  mov ecx, dword ptr [eax] 
0055a12f  push eax 
0055a130  call dword ptr [ecx + 0x2fc] 
0055a136  push eax 
0055a137  lea edx, [ebp - 0x2c] 
0055a13a  push edx 
0055a13b  call ebx 
0055a13d  mov edi, eax 
0055a13f  mov eax, dword ptr [0x5e136c] 
0055a144  test eax, eax 
0055a146  jne 0x55a158 
0055a148  push 0x5e136c 
0055a14d  push 0x40c8e8 
0055a152  call dword ptr [0x5ea460] __vbaNew2
0055a158  mov esi, dword ptr [0x5e136c] 
0055a15e  mov eax, dword ptr [esi] 
0055a160  lea ecx, [ebp - 0x28] 
0055a163  push ecx 
0055a164  push 0x6d 
0055a166  push esi 
0055a167  call dword ptr [eax + 0x30] 
0055a16a  test eax, eax 
0055a16c  jge 0x55a17d 
0055a16e  push 0x30 
0055a170  push 0x40c8d8 
0055a175  push esi 
0055a176  push eax 
0055a177  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055a17d  mov eax, dword ptr [ebp - 0x28] 
0055a180  mov edx, dword ptr [edi] 
0055a182  push eax 
0055a183  push edi 
0055a184  call dword ptr [edx + 0x54] 
0055a187  test eax, eax 
0055a189  jge 0x55a19a 
0055a18b  push 0x54 
0055a18d  push 0x40dec4 
0055a192  push edi 
0055a193  push eax 
0055a194  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055a19a  lea ecx, [ebp - 0x28] 
0055a19d  call dword ptr [0x5ea510] __vbaFreeStr
0055a1a3  lea ecx, [ebp - 0x2c] 
0055a1a6  call dword ptr [0x5ea514] __vbaFreeObj
0055a1ac  mov eax, dword ptr [0x5e0614] 
0055a1b1  test eax, eax 
0055a1b3  jne 0x55a1ca 
0055a1b5  push 0x5e0614 
0055a1ba  push 0x4039a8 
0055a1bf  call dword ptr [0x5ea460] __vbaNew2
0055a1c5  mov eax, dword ptr [0x5e0614] 
0055a1ca  mov ecx, dword ptr [eax] 
0055a1cc  push eax 
0055a1cd  call dword ptr [ecx + 0x300] 
0055a1d3  push eax 
0055a1d4  lea edx, [ebp - 0x2c] 
0055a1d7  push edx 
0055a1d8  call ebx 
0055a1da  lea ecx, [ebp - 0x30] 
0055a1dd  push ecx 
0055a1de  mov esi, eax 
0055a1e0  mov eax, dword ptr [esi] 
0055a1e2  push 0 
0055a1e4  push esi 
0055a1e5  call dword ptr [eax + 0x40] 
0055a1e8  test eax, eax 
0055a1ea  jge 0x55a1ff 
0055a1ec  mov edi, dword ptr [0x5ea324] 
0055a1f2  push 0x40 
0055a1f4  push 0x40dadc 
0055a1f9  push esi 
0055a1fa  push eax 
0055a1fb  call edi 
0055a1fd  jmp 0x55a205 
0055a1ff  mov edi, dword ptr [0x5ea324] 
0055a205  mov eax, dword ptr [ebp - 0x30] 
0055a208  mov edx, dword ptr [eax] 
0055a20a  push -1 
0055a20c  push eax 
0055a20d  mov esi, eax 
0055a20f  call dword ptr [edx + 0x8c] 
0055a215  test eax, eax 
0055a217  jge 0x55a227 
0055a219  push 0x8c 
0055a21e  push 0x40c980 
0055a223  push esi 
0055a224  push eax 
0055a225  call edi 
0055a227  lea eax, [ebp - 0x30] 
0055a22a  push eax 
0055a22b  lea ecx, [ebp - 0x2c] 
0055a22e  push ecx 
0055a22f  push 2 
0055a231  call dword ptr [0x5ea300] __vbaFreeObjList
0055a237  mov eax, dword ptr [0x5e0614] 
0055a23c  add esp, 0xc 
0055a23f  test eax, eax 
0055a241  jne 0x55a258 
0055a243  push 0x5e0614 
0055a248  push 0x4039a8 
0055a24d  call dword ptr [0x5ea460] __vbaNew2
0055a253  mov eax, dword ptr [0x5e0614] 
0055a258  mov edx, dword ptr [eax] 
0055a25a  push eax 
0055a25b  call dword ptr [edx + 0x300] 
0055a261  push eax 
0055a262  lea eax, [ebp - 0x2c] 
0055a265  push eax 
0055a266  call ebx 
0055a268  lea edx, [ebp - 0x30] 
0055a26b  push edx 
0055a26c  mov esi, eax 
0055a26e  mov ecx, dword ptr [esi] 
0055a270  push 1 
0055a272  push esi 
0055a273  call dword ptr [ecx + 0x40] 
0055a276  test eax, eax 
0055a278  jge 0x55a285 
0055a27a  push 0x40 
0055a27c  push 0x40dadc 
0055a281  push esi 
0055a282  push eax 
0055a283  call edi 
0055a285  mov eax, dword ptr [ebp - 0x30] 
0055a288  mov ecx, dword ptr [eax] 
0055a28a  push -1 
0055a28c  push eax 
0055a28d  mov esi, eax 
0055a28f  call dword ptr [ecx + 0x8c] 
0055a295  test eax, eax 
0055a297  jge 0x55a2a7 
0055a299  push 0x8c 
0055a29e  push 0x40c980 
0055a2a3  push esi 
0055a2a4  push eax 
0055a2a5  call edi 
0055a2a7  lea edx, [ebp - 0x30] 
0055a2aa  push edx 
0055a2ab  lea eax, [ebp - 0x2c] 
0055a2ae  push eax 
0055a2af  push 2 
0055a2b1  call dword ptr [0x5ea300] __vbaFreeObjList
0055a2b7  mov eax, dword ptr [0x5e0614] 
0055a2bc  add esp, 0xc 
0055a2bf  test eax, eax 
0055a2c1  jne 0x55a2d3 
0055a2c3  push 0x5e0614 
0055a2c8  push 0x4039a8 
0055a2cd  call dword ptr [0x5ea460] __vbaNew2
0055a2d3  mov esi, dword ptr [0x5e0614] 
0055a2d9  sub esp, 0x10 
0055a2dc  mov ecx, 0xa 
0055a2e1  mov dword ptr [ebp - 0x60], ecx 
0055a2e4  mov dword ptr [ebp - 0x70], ecx 
0055a2e7  mov ebx, esp 
0055a2e9  mov dword ptr [ebx], ecx 
0055a2eb  mov ecx, dword ptr [ebp - 0x6c] 
0055a2ee  mov dword ptr [ebx + 4], ecx 
0055a2f1  mov eax, 0x80020004 
0055a2f6  mov dword ptr [ebx + 8], eax 
0055a2f9  mov edx, eax 
0055a2fb  mov dword ptr [ebp - 0x68], eax 
0055a2fe  mov eax, dword ptr [ebp - 0x64] 
0055a301  mov dword ptr [ebx + 0xc], eax 
0055a304  mov eax, dword ptr [ebp - 0x60] 
0055a307  sub esp, 0x10 
0055a30a  mov ecx, esp 
0055a30c  mov dword ptr [ecx], eax 
0055a30e  mov eax, dword ptr [ebp - 0x5c] 
0055a311  mov dword ptr [ecx + 4], eax 
0055a314  mov dword ptr [ebp - 0x58], edx 
0055a317  mov edi, dword ptr [esi] 
0055a319  mov dword ptr [ecx + 8], edx 
0055a31c  mov edx, dword ptr [ebp - 0x54] 
0055a31f  push esi 
0055a320  mov dword ptr [ecx + 0xc], edx 
0055a323  call dword ptr [edi + 0x2b0] 
0055a329  test eax, eax 
0055a32b  jge 0x55a7a1 
0055a331  push 0x2b0 
0055a336  push 0x40e15c 
0055a33b  push esi 
0055a33c  push eax 
0055a33d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055a343  jmp 0x55a7a1 
0055a348  lea eax, [ebp - 0x84] 
0055a34e  push eax 
0055a34f  mov dword ptr [ebp - 0x84], 0xffffffff 
0055a359  call 0x5b6500 
0055a35e  mov eax, dword ptr [0x5e0574] 
0055a363  test eax, eax 
0055a365  jne 0x55a378 
0055a367  push 0x5e0574 
0055a36c  push 0x402f1c 
0055a371  call edi 
0055a373  mov eax, dword ptr [0x5e0574] 
0055a378  mov ecx, dword ptr [eax] 
0055a37a  push 0 
0055a37c  push 8 
0055a37e  push eax 
0055a37f  call dword ptr [ecx + 0x2fc] 
0055a385  push eax 
0055a386  lea edx, [ebp - 0x2c] 
0055a389  push edx 
0055a38a  call ebx 
0055a38c  push eax 
0055a38d  call dword ptr [0x5ea2e4] __vbaLateIdCall
0055a393  add esp, 0xc 
0055a396  lea ecx, [ebp - 0x2c] 
0055a399  call dword ptr [0x5ea514] __vbaFreeObj
0055a39f  mov eax, dword ptr [0x5e0574] 
0055a3a4  test eax, eax 
0055a3a6  jne 0x55a3b4 
0055a3a8  push 0x5e0574 
0055a3ad  push 0x402f1c 
0055a3b2  call edi 
0055a3b4  mov esi, dword ptr [0x5e0574] 
0055a3ba  mov edx, 0x5e03a8 
0055a3bf  lea ecx, [ebp - 0x40] 
0055a3c2  call dword ptr [0x5ea4d0] __vbaVarCopy
0055a3c8  mov eax, dword ptr [esi] 
0055a3ca  lea ecx, [ebp - 0x40] 
0055a3cd  push ecx 
0055a3ce  push esi 
0055a3cf  call dword ptr [eax + 0x6fc] 
0055a3d5  test eax, eax 
0055a3d7  jge 0x55a3eb 
0055a3d9  push 0x6fc 
0055a3de  push 0x40cbb8 
0055a3e3  push esi 
0055a3e4  push eax 
0055a3e5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055a3eb  lea ecx, [ebp - 0x40] 
0055a3ee  call dword ptr [0x5ea2d8] __vbaFreeVar
0055a3f4  mov eax, dword ptr [0x5e0588] 
0055a3f9  test eax, eax 
0055a3fb  jne 0x55a409 
0055a3fd  push 0x5e0588 
0055a402  push 0x4090f8 
0055a407  call edi 
0055a409  mov esi, dword ptr [0x5e0588] 
0055a40f  mov edx, dword ptr [esi] 
0055a411  push 0 
0055a413  push esi 
0055a414  call dword ptr [edx + 0x1bc] 
0055a41a  test eax, eax 
0055a41c  jge 0x55a430 
0055a41e  push 0x1bc 
0055a423  push 0x40cc6c 
0055a428  push esi 
0055a429  push eax 
0055a42a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055a430  mov eax, dword ptr [0x5e0588] 
0055a435  test eax, eax 
0055a437  mov esi, 2 
0055a43c  mov dword ptr [ebp - 0x58], 1 
0055a443  mov dword ptr [ebp - 0x60], esi 
0055a446  mov dword ptr [ebp - 0x68], 0x64 
0055a44d  mov dword ptr [ebp - 0x70], esi 
0055a450  jne 0x55a463 
0055a452  push 0x5e0588 
0055a457  push 0x4090f8 
0055a45c  call edi 
0055a45e  mov eax, dword ptr [0x5e0588] 
0055a463  mov edx, dword ptr [ebp - 0x60] 
0055a466  sub esp, 0x10 
0055a469  mov ecx, esp 
0055a46b  mov dword ptr [ecx], edx 
0055a46d  mov edx, dword ptr [ebp - 0x5c] 
0055a470  mov dword ptr [ecx + 4], edx 
0055a473  mov edx, dword ptr [ebp - 0x58] 
0055a476  mov dword ptr [ecx + 8], edx 
0055a479  mov edx, dword ptr [ebp - 0x54] 
0055a47c  mov dword ptr [ecx + 0xc], edx 
0055a47f  mov edx, dword ptr [ebp - 0x70] 
0055a482  sub esp, 0x10 
0055a485  mov ecx, esp 
0055a487  mov dword ptr [ecx], edx 
0055a489  mov edx, dword ptr [ebp - 0x6c] 
0055a48c  mov dword ptr [ecx + 4], edx 
0055a48f  mov edx, dword ptr [ebp - 0x68] 
0055a492  mov dword ptr [ecx + 8], edx 
0055a495  mov edx, dword ptr [ebp - 0x64] 
0055a498  push esi 
0055a499  push 5 
0055a49b  mov dword ptr [ecx + 0xc], edx 
0055a49e  mov ecx, dword ptr [eax] 
0055a4a0  push eax 
0055a4a1  call dword ptr [ecx + 0x34c] 
0055a4a7  push eax 
0055a4a8  lea edx, [ebp - 0x2c] 
0055a4ab  push edx 
0055a4ac  call ebx 
0055a4ae  push eax 
0055a4af  call dword ptr [0x5ea2e4] __vbaLateIdCall
0055a4b5  add esp, 0x2c 
0055a4b8  lea ecx, [ebp - 0x2c] 
0055a4bb  call dword ptr [0x5ea514] __vbaFreeObj
0055a4c1  mov edi, dword ptr [0x5ea37c] 
0055a4c7  push 0x5e03a8 
0055a4cc  call dword ptr [0x5ea4a0] __vbaI4Var
0055a4d2  mov dword ptr [ebp - 0x58], eax 
0055a4d5  mov eax, dword ptr [0x5e0574] 
0055a4da  test eax, eax 
0055a4dc  mov dword ptr [ebp - 0x60], 3 
0055a4e3  jne 0x55a4fa 
0055a4e5  push 0x5e0574 
0055a4ea  push 0x402f1c 
0055a4ef  call dword ptr [0x5ea460] __vbaNew2
0055a4f5  mov eax, dword ptr [0x5e0574] 
0055a4fa  mov edx, dword ptr [ebp - 0x60] 
0055a4fd  sub esp, 0x10 
0055a500  mov ecx, esp 
0055a502  mov dword ptr [ecx], edx 
0055a504  mov edx, dword ptr [ebp - 0x5c] 
0055a507  mov dword ptr [ecx + 4], edx 
0055a50a  mov edx, dword ptr [ebp - 0x58] 
0055a50d  mov dword ptr [ecx + 8], edx 
0055a510  mov edx, dword ptr [ebp - 0x54] 
0055a513  push 1 
0055a515  push 0x14 
0055a517  mov dword ptr [ecx + 0xc], edx 
0055a51a  mov ecx, dword ptr [eax] 
0055a51c  push eax 
0055a51d  call dword ptr [ecx + 0x2fc] 
0055a523  push eax 
0055a524  lea edx, [ebp - 0x2c] 
0055a527  push edx 
0055a528  call ebx 
0055a52a  push eax 
0055a52b  lea eax, [ebp - 0x40] 
0055a52e  push eax 
0055a52f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055a535  add esp, 0x20 
0055a538  push eax 
0055a539  call edi 
0055a53b  lea ecx, [ebp - 0x2c] 
0055a53e  mov si, ax 
0055a541  call dword ptr [0x5ea514] __vbaFreeObj
0055a547  lea ecx, [ebp - 0x40] 
0055a54a  call dword ptr [0x5ea2d8] __vbaFreeVar
0055a550  test si, si 
0055a553  jne 0x55a4c7 
0055a559  mov eax, dword ptr [0x5e0574] 
0055a55e  test eax, eax 
0055a560  jne 0x55a577 
0055a562  push 0x5e0574 
0055a567  push 0x402f1c 
0055a56c  call dword ptr [0x5ea460] __vbaNew2
0055a572  mov eax, dword ptr [0x5e0574] 
0055a577  mov ecx, dword ptr [eax] 
0055a579  push 0 
0055a57b  push 8 
0055a57d  push eax 
0055a57e  call dword ptr [ecx + 0x2fc] 
0055a584  push eax 
0055a585  lea edx, [ebp - 0x2c] 
0055a588  push edx 
0055a589  call ebx 
0055a58b  mov esi, dword ptr [0x5ea2e4] 
0055a591  push eax 
0055a592  call esi 
0055a594  mov edi, dword ptr [0x5ea514] 
0055a59a  add esp, 0xc 
0055a59d  lea ecx, [ebp - 0x2c] 
0055a5a0  call edi 
0055a5a2  mov eax, dword ptr [0x5e0628] 
0055a5a7  test eax, eax 
0055a5a9  jne 0x55a5c0 
0055a5ab  push 0x5e0628 
0055a5b0  push 0x402d6c 
0055a5b5  call dword ptr [0x5ea460] __vbaNew2
0055a5bb  mov eax, dword ptr [0x5e0628] 
0055a5c0  mov ecx, dword ptr [eax] 
0055a5c2  push 0 
0055a5c4  push 8 
0055a5c6  push eax 
0055a5c7  call dword ptr [ecx + 0x2fc] 
0055a5cd  push eax 
0055a5ce  lea edx, [ebp - 0x2c] 
0055a5d1  push edx 
0055a5d2  call ebx 
0055a5d4  push eax 
0055a5d5  call esi 
0055a5d7  add esp, 0xc 
0055a5da  lea ecx, [ebp - 0x2c] 
0055a5dd  call edi 
0055a5df  mov eax, dword ptr [0x5e136c] 
0055a5e4  test eax, eax 
0055a5e6  mov ebx, 2 
0055a5eb  mov dword ptr [ebp - 0x68], 0xffffffff 
0055a5f2  mov dword ptr [ebp - 0x70], ebx 
0055a5f5  mov dword ptr [ebp - 0x78], 0 
0055a5fc  mov dword ptr [ebp - 0x80], ebx 
0055a5ff  jne 0x55a611 
0055a601  push 0x5e136c 
0055a606  push 0x40c8e8 
0055a60b  call dword ptr [0x5ea460] __vbaNew2
0055a611  mov esi, dword ptr [0x5e136c] 
0055a617  mov eax, dword ptr [esi] 
0055a619  lea ecx, [ebp - 0x2c] 
0055a61c  push ecx 
0055a61d  push esi 
0055a61e  call dword ptr [eax + 0x28] 
0055a621  test eax, eax 
0055a623  jge 0x55a634 
0055a625  push 0x28 
0055a627  push 0x40c8d8 
0055a62c  push esi 
0055a62d  push eax 
0055a62e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055a634  mov ecx, dword ptr [ebp - 0x2c] 
0055a637  lea edx, [ebp - 0x70] 
0055a63a  push edx 
0055a63b  lea eax, [ebp - 0x80] 
0055a63e  push eax 
0055a63f  push 0 
0055a641  push 0x40e224 
0055a646  push ecx 
0055a647  lea edx, [ebp - 0x40] 
0055a64a  push edx 
0055a64b  mov dword ptr [ebp - 0x58], 1 
0055a652  mov dword ptr [ebp - 0x60], ebx 
0055a655  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
0055a65b  add esp, 0x10 
0055a65e  push eax 
0055a65f  lea eax, [ebp - 0x60] 
0055a662  push eax 
0055a663  lea ecx, [ebp - 0x50] 
0055a666  push ecx 
0055a667  call dword ptr [0x5ea2a8] __vbaVarSub
0055a66d  push eax 
0055a66e  lea edx, [ebp - 0xb4] 
0055a674  push edx 
0055a675  lea eax, [ebp - 0xa4] 
0055a67b  push eax 
0055a67c  lea ecx, [ebp - 0x24] 
0055a67f  push ecx 
0055a680  call dword ptr [0x5ea340] __vbaVarForInit
0055a686  lea ecx, [ebp - 0x2c] 
0055a689  mov esi, eax 
0055a68b  call edi 
0055a68d  mov ebx, dword ptr [0x5ea2d8] 
0055a693  lea ecx, [ebp - 0x40] 
0055a696  call ebx 
0055a698  test esi, esi 
0055a69a  je 0x55a793 
0055a6a0  mov eax, dword ptr [ebp - 0x24] 
0055a6a3  test ah, 0x40 
0055a6a6  mov dword ptr [ebp - 0x68], 0xb 
0055a6ad  mov dword ptr [ebp - 0x70], 2 
0055a6b4  je 0x55a6bb 
0055a6b6  lea esi, [ebp - 0x24] 
0055a6b9  jmp 0x55a6cb 
0055a6bb  lea edx, [ebp - 0x24] 
0055a6be  mov dword ptr [ebp - 0x58], edx 
0055a6c1  mov dword ptr [ebp - 0x60], 0x400c 
0055a6c8  lea esi, [ebp - 0x60] 
0055a6cb  mov eax, dword ptr [0x5e136c] 
0055a6d0  test eax, eax 
0055a6d2  jne 0x55a6e4 
0055a6d4  push 0x5e136c 
0055a6d9  push 0x40c8e8 
0055a6de  call dword ptr [0x5ea460] __vbaNew2
0055a6e4  mov edi, dword ptr [0x5e136c] 
0055a6ea  mov eax, dword ptr [edi] 
0055a6ec  lea ecx, [ebp - 0x2c] 
0055a6ef  push ecx 
0055a6f0  push edi 
0055a6f1  call dword ptr [eax + 0x28] 
0055a6f4  test eax, eax 
0055a6f6  jge 0x55a707 
0055a6f8  push 0x28 
0055a6fa  push 0x40c8d8 
0055a6ff  push edi 
0055a700  push eax 
0055a701  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055a707  mov eax, dword ptr [ebp - 0x70] 
0055a70a  mov ecx, dword ptr [ebp - 0x6c] 
0055a70d  sub esp, 0x10 
0055a710  mov edx, esp 
0055a712  mov dword ptr [edx], eax 
0055a714  mov eax, dword ptr [ebp - 0x68] 
0055a717  mov dword ptr [edx + 4], ecx 
0055a71a  mov ecx, dword ptr [ebp - 0x64] 
0055a71d  mov dword ptr [edx + 8], eax 
0055a720  mov eax, dword ptr [esi] 
0055a722  mov dword ptr [edx + 0xc], ecx 
0055a725  mov ecx, dword ptr [esi + 4] 
0055a728  push 0x40e230 
0055a72d  sub esp, 0x10 
0055a730  mov edx, esp 
0055a732  mov dword ptr [edx], eax 
0055a734  mov eax, dword ptr [esi + 8] 
0055a737  mov dword ptr [edx + 4], ecx 
0055a73a  mov ecx, dword ptr [esi + 0xc] 
0055a73d  mov dword ptr [edx + 8], eax 
0055a740  push 1 
0055a742  mov dword ptr [edx + 0xc], ecx 
0055a745  mov edx, dword ptr [ebp - 0x2c] 
0055a748  push 0 
0055a74a  push edx 
0055a74b  lea eax, [ebp - 0x50] 
0055a74e  push eax 
0055a74f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055a755  add esp, 0x20 
0055a758  push eax 
0055a759  call dword ptr [0x5ea3c4] __vbaObjVar
0055a75f  push eax 
0055a760  call dword ptr [0x5ea334] __vbaLateMemSt
0055a766  lea ecx, [ebp - 0x2c] 
0055a769  call dword ptr [0x5ea514] __vbaFreeObj
0055a76f  lea ecx, [ebp - 0x50] 
0055a772  call ebx 
0055a774  lea ecx, [ebp - 0xb4] 
0055a77a  push ecx 
0055a77b  lea edx, [ebp - 0xa4] 
0055a781  push edx 
0055a782  lea eax, [ebp - 0x24] 
0055a785  push eax 
0055a786  call dword ptr [0x5ea508] __vbaVarForNext
0055a78c  mov esi, eax 
0055a78e  jmp 0x55a698 
0055a793  lea ecx, [ebp - 0x40] 
0055a796  push ecx 
0055a797  call 0x5aed50 
0055a79c  lea ecx, [ebp - 0x40] 
0055a79f  call ebx 
0055a7a1  xor esi, esi 
0055a7a3  mov dword ptr [ebp - 4], esi 
0055a7a6  push 0x55a800 
0055a7ab  jmp 0x55a7dd 
0055a7ad  lea ecx, [ebp - 0x28] 
0055a7b0  call dword ptr [0x5ea510] __vbaFreeStr
0055a7b6  lea edx, [ebp - 0x30] 
0055a7b9  push edx 
0055a7ba  lea eax, [ebp - 0x2c] 
0055a7bd  push eax 
0055a7be  push 2 
0055a7c0  call dword ptr [0x5ea300] __vbaFreeObjList
0055a7c6  add esp, 0xc 
0055a7c9  lea ecx, [ebp - 0x50] 
0055a7cc  push ecx 
0055a7cd  lea edx, [ebp - 0x40] 
0055a7d0  push edx 
0055a7d1  push 2 
0055a7d3  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055a7d9  add esp, 0xc 
0055a7dc  ret  
0055a7dd  lea eax, [ebp - 0xb4] 
0055a7e3  push eax 
0055a7e4  lea ecx, [ebp - 0xa4] 
0055a7ea  push ecx 
0055a7eb  push 2 
0055a7ed  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055a7f3  add esp, 0xc 
0055a7f6  lea ecx, [ebp - 0x24] 
0055a7f9  jmp dword ptr [0x5ea2d8] __vbaFreeVar
0055a7ff  ret  
0055a800  mov eax, dword ptr [ebp + 8] 
0055a803  mov edx, dword ptr [eax] 
0055a805  push eax 
0055a806  call dword ptr [edx + 8] 
0055a809  mov ecx, dword ptr [ebp - 0x14] 
0055a80c  mov eax, dword ptr [ebp - 4] 
0055a80f  pop edi 
0055a810  pop esi 
0055a811  mov dword ptr fs:[0], ecx 
0055a818  pop ebx 
0055a819  mov esp, ebp 
0055a81b  pop ebp 
0055a81c  ret 4 
0055a81f  nop  
