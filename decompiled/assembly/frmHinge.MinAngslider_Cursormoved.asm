00579fe0  push ebp 
00579fe1  mov ebp, esp 
00579fe3  sub esp, 0xc 
00579fe6  push 0x402376 
00579feb  mov eax, dword ptr fs:[0] 
00579ff1  push eax 
00579ff2  mov dword ptr fs:[0], esp 
00579ff9  sub esp, 0x84 
00579fff  push ebx 
0057a000  push esi 
0057a001  mov esi, dword ptr [ebp + 8] 
0057a004  push edi 
0057a005  mov eax, esi 
0057a007  and esi, 0xfffffffe 
0057a00a  mov ecx, dword ptr [esi] 
0057a00c  mov dword ptr [ebp - 0xc], esp 
0057a00f  and eax, 1 
0057a012  mov dword ptr [ebp - 8], 0x401608 
0057a019  push esi 
0057a01a  mov dword ptr [ebp - 4], eax 
0057a01d  mov dword ptr [ebp + 8], esi 
0057a020  call dword ptr [ecx + 4] 
0057a023  xor ebx, ebx 
0057a025  push 0x5e017c 
0057a02a  lea edx, [ebp - 0x6c] 
0057a02d  mov dword ptr [ebp - 0x6c], ebx 
0057a030  push edx 
0057a031  mov dword ptr [ebp - 0x18], ebx 
0057a034  mov dword ptr [ebp - 0x1c], ebx 
0057a037  mov dword ptr [ebp - 0x2c], ebx 
0057a03a  mov dword ptr [ebp - 0x3c], ebx 
0057a03d  mov dword ptr [ebp - 0x4c], ebx 
0057a040  mov dword ptr [ebp - 0x5c], ebx 
0057a043  mov dword ptr [ebp - 0x7c], ebx 
0057a046  mov dword ptr [ebp - 0x64], 1 
0057a04d  mov dword ptr [ebp - 0x6c], 0x8002 
0057a054  call dword ptr [0x5ea49c] __vbaVarTstNe
0057a05a  test ax, ax 
0057a05d  je 0x57a5ac 
0057a063  cmp word ptr [esi + 0x90], bx 
0057a06a  jne 0x57a5ac 
0057a070  mov eax, dword ptr [esi] 
0057a072  push ebx 
0057a073  push 0x68030000 
0057a078  push esi 
0057a079  call dword ptr [eax + 0x338] 
0057a07f  mov edi, dword ptr [0x5ea358] 
0057a085  push eax 
0057a086  lea ecx, [ebp - 0x18] 
0057a089  push ecx 
0057a08a  call edi 
0057a08c  push eax 
0057a08d  lea edx, [ebp - 0x2c] 
0057a090  push edx 
0057a091  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057a097  add esp, 0x10 
0057a09a  push eax 
0057a09b  call dword ptr [0x5ea450] __vbaI2Var
0057a0a1  push ebx 
0057a0a2  mov dx, ax 
0057a0a5  mov eax, dword ptr [esi] 
0057a0a7  push 0x68030000 
0057a0ac  push esi 
0057a0ad  mov word ptr [ebp - 0x8e], dx 
0057a0b4  call dword ptr [eax + 0x33c] 
0057a0ba  push eax 
0057a0bb  lea ecx, [ebp - 0x1c] 
0057a0be  push ecx 
0057a0bf  call edi 
0057a0c1  push eax 
0057a0c2  lea edx, [ebp - 0x3c] 
0057a0c5  push edx 
0057a0c6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057a0cc  add esp, 0x10 
0057a0cf  push eax 
0057a0d0  call dword ptr [0x5ea450] __vbaI2Var
0057a0d6  mov dx, word ptr [ebp - 0x8e] 
0057a0dd  xor ecx, ecx 
0057a0df  cmp dx, ax 
0057a0e2  setl cl 
0057a0e5  lea eax, [esi + 0x64] 
0057a0e8  lea edx, [ebp - 0x6c] 
0057a0eb  mov dword ptr [ebp - 0x94], eax 
0057a0f1  mov dword ptr [ebp - 0x7c], 0xb 
0057a0f8  mov dword ptr [ebp - 0x64], 0x168 
0057a0ff  mov dword ptr [ebp - 0x6c], 0x8002 
0057a106  neg ecx 
0057a108  mov word ptr [ebp - 0x74], cx 
0057a10c  lea ecx, [ebp - 0x7c] 
0057a10f  push ecx 
0057a110  push eax 
0057a111  push edx 
0057a112  lea eax, [ebp - 0x4c] 
0057a115  push eax 
0057a116  call dword ptr [0x5ea480] __vbaVarCmpLt
0057a11c  push eax 
0057a11d  lea ecx, [ebp - 0x5c] 
0057a120  push ecx 
0057a121  call dword ptr [0x5ea408] __vbaVarAnd
0057a127  push eax 
0057a128  call dword ptr [0x5ea38c] __vbaBoolVarNull
0057a12e  lea edx, [ebp - 0x1c] 
0057a131  mov bx, ax 
0057a134  push edx 
0057a135  lea eax, [ebp - 0x18] 
0057a138  push eax 
0057a139  push 2 
0057a13b  call dword ptr [0x5ea300] __vbaFreeObjList
0057a141  add esp, 0xc 
0057a144  lea ecx, [ebp - 0x7c] 
0057a147  push ecx 
0057a148  lea edx, [ebp - 0x3c] 
0057a14b  push edx 
0057a14c  lea eax, [ebp - 0x2c] 
0057a14f  push eax 
0057a150  push 3 
0057a152  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057a158  add esp, 0x10 
0057a15b  test bx, bx 
0057a15e  je 0x57a1f1 
0057a164  mov ecx, dword ptr [esi] 
0057a166  push 0 
0057a168  push 0x68030000 
0057a16d  push esi 
0057a16e  call dword ptr [ecx + 0x33c] 
0057a174  push eax 
0057a175  lea edx, [ebp - 0x18] 
0057a178  push edx 
0057a179  call edi 
0057a17b  mov ebx, dword ptr [0x5ea3e4] 
0057a181  push eax 
0057a182  lea eax, [ebp - 0x2c] 
0057a185  push eax 
0057a186  call ebx 
0057a188  add esp, 0x10 
0057a18b  push eax 
0057a18c  call dword ptr [0x5ea450] __vbaI2Var
0057a192  mov edx, dword ptr [ebp - 0x68] 
0057a195  sub esp, 0x10 
0057a198  mov word ptr [ebp - 0x64], ax 
0057a19c  mov ecx, esp 
0057a19e  mov eax, 2 
0057a1a3  mov dword ptr [ecx], eax 
0057a1a5  mov dword ptr [ebp - 0x6c], eax 
0057a1a8  mov eax, dword ptr [ebp - 0x64] 
0057a1ab  mov dword ptr [ecx + 4], edx 
0057a1ae  mov edx, dword ptr [ebp - 0x60] 
0057a1b1  mov dword ptr [ecx + 8], eax 
0057a1b4  mov eax, dword ptr [esi] 
0057a1b6  push 0x68030000 
0057a1bb  push esi 
0057a1bc  mov dword ptr [ecx + 0xc], edx 
0057a1bf  call dword ptr [eax + 0x338] 
0057a1c5  push eax 
0057a1c6  lea ecx, [ebp - 0x1c] 
0057a1c9  push ecx 
0057a1ca  call edi 
0057a1cc  push eax 
0057a1cd  call dword ptr [0x5ea4fc] __vbaLateIdSt
0057a1d3  lea edx, [ebp - 0x1c] 
0057a1d6  push edx 
0057a1d7  lea eax, [ebp - 0x18] 
0057a1da  push eax 
0057a1db  push 2 
0057a1dd  call dword ptr [0x5ea300] __vbaFreeObjList
0057a1e3  add esp, 0xc 
0057a1e6  lea ecx, [ebp - 0x2c] 
0057a1e9  call dword ptr [0x5ea2d8] __vbaFreeVar
0057a1ef  jmp 0x57a1f7 
0057a1f1  mov ebx, dword ptr [0x5ea3e4] 
0057a1f7  mov ecx, dword ptr [esi] 
0057a1f9  push 0 
0057a1fb  push 0x68030000 
0057a200  push esi 
0057a201  call dword ptr [ecx + 0x33c] 
0057a207  push eax 
0057a208  lea edx, [ebp - 0x18] 
0057a20b  push edx 
0057a20c  call edi 
0057a20e  push eax 
0057a20f  lea eax, [ebp - 0x2c] 
0057a212  push eax 
0057a213  call ebx 
0057a215  add esp, 0x10 
0057a218  push eax 
0057a219  call dword ptr [0x5ea450] __vbaI2Var
0057a21f  mov word ptr [ebp - 0x64], ax 
0057a223  mov eax, 2 
0057a228  lea edx, [esi + 0x54] 
0057a22b  push edx 
0057a22c  mov dword ptr [ebp - 0x6c], eax 
0057a22f  mov dword ptr [ebp - 0x7c], eax 
0057a232  lea ecx, [esi + 0x44] 
0057a235  lea eax, [ebp - 0x6c] 
0057a238  mov dword ptr [ebp - 0x98], ecx 
0057a23e  mov ecx, dword ptr [ebp - 0x94] 
0057a244  push eax 
0057a245  push ecx 
0057a246  lea edx, [ebp - 0x3c] 
0057a249  push edx 
0057a24a  mov dword ptr [ebp - 0x74], 0x64 
0057a251  call dword ptr [0x5ea414] __vbaVarMul
0057a257  push eax 
0057a258  lea eax, [ebp - 0x7c] 
0057a25b  push eax 
0057a25c  lea ecx, [ebp - 0x4c] 
0057a25f  push ecx 
0057a260  call dword ptr [0x5ea434] __vbaVarDiv
0057a266  push eax 
0057a267  lea edx, [ebp - 0x5c] 
0057a26a  push edx 
0057a26b  call dword ptr [0x5ea4b0] __vbaVarAdd
0057a271  mov ecx, dword ptr [ebp - 0x98] 
0057a277  mov edx, eax 
0057a279  call dword ptr [0x5ea2cc] __vbaVarMove
0057a27f  lea ecx, [ebp - 0x18] 
0057a282  call dword ptr [0x5ea514] __vbaFreeObj
0057a288  lea eax, [ebp - 0x5c] 
0057a28b  push eax 
0057a28c  lea ecx, [ebp - 0x2c] 
0057a28f  push ecx 
0057a290  push 2 
0057a292  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057a298  mov edx, dword ptr [esi] 
0057a29a  add esp, 0xc 
0057a29d  push 0 
0057a29f  push 0x68030000 
0057a2a4  push esi 
0057a2a5  call dword ptr [edx + 0x338] 
0057a2ab  push eax 
0057a2ac  lea eax, [ebp - 0x18] 
0057a2af  push eax 
0057a2b0  call edi 
0057a2b2  push eax 
0057a2b3  lea ecx, [ebp - 0x2c] 
0057a2b6  push ecx 
0057a2b7  call ebx 
0057a2b9  add esp, 0x10 
0057a2bc  push eax 
0057a2bd  call dword ptr [0x5ea450] __vbaI2Var
0057a2c3  mov edx, dword ptr [esi] 
0057a2c5  push 0 
0057a2c7  push 0x68030000 
0057a2cc  push esi 
0057a2cd  mov bx, ax 
0057a2d0  call dword ptr [edx + 0x33c] 
0057a2d6  push eax 
0057a2d7  lea eax, [ebp - 0x1c] 
0057a2da  push eax 
0057a2db  call edi 
0057a2dd  push eax 
0057a2de  lea ecx, [ebp - 0x3c] 
0057a2e1  push ecx 
0057a2e2  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057a2e8  add esp, 0x10 
0057a2eb  push eax 
0057a2ec  call dword ptr [0x5ea450] __vbaI2Var
0057a2f2  sub bx, ax 
0057a2f5  mov eax, 2 
0057a2fa  lea edx, [ebp - 0x6c] 
0057a2fd  mov dword ptr [ebp - 0x6c], eax 
0057a300  mov dword ptr [ebp - 0x7c], eax 
0057a303  mov eax, dword ptr [ebp - 0x94] 
0057a309  push edx 
0057a30a  jo 0x57a605 
0057a310  push eax 
0057a311  lea ecx, [ebp - 0x4c] 
0057a314  mov word ptr [ebp - 0x64], bx 
0057a318  push ecx 
0057a319  mov dword ptr [ebp - 0x74], 0x64 
0057a320  lea ebx, [esi + 0x74] 
0057a323  call dword ptr [0x5ea414] __vbaVarMul
0057a329  push eax 
0057a32a  lea edx, [ebp - 0x7c] 
0057a32d  push edx 
0057a32e  lea eax, [ebp - 0x5c] 
0057a331  push eax 
0057a332  call dword ptr [0x5ea434] __vbaVarDiv
0057a338  mov edx, eax 
0057a33a  mov ecx, ebx 
0057a33c  call dword ptr [0x5ea2cc] __vbaVarMove
0057a342  lea ecx, [ebp - 0x1c] 
0057a345  push ecx 
0057a346  lea edx, [ebp - 0x18] 
0057a349  push edx 
0057a34a  push 2 
0057a34c  call dword ptr [0x5ea300] __vbaFreeObjList
0057a352  add esp, 0xc 
0057a355  lea eax, [ebp - 0x3c] 
0057a358  push eax 
0057a359  lea ecx, [ebp - 0x2c] 
0057a35c  push ecx 
0057a35d  push 2 
0057a35f  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057a365  mov eax, dword ptr [0x5e0588] 
0057a36a  add esp, 0xc 
0057a36d  test eax, eax 
0057a36f  jne 0x57a381 
0057a371  push 0x5e0588 
0057a376  push 0x4090f8 
0057a37b  call dword ptr [0x5ea460] __vbaNew2
0057a381  mov esi, dword ptr [0x5e0588] 
0057a387  mov edx, dword ptr [esi] 
0057a389  lea eax, [ebp - 0x2c] 
0057a38c  push eax 
0057a38d  push esi 
0057a38e  call dword ptr [edx + 0x754] 
0057a394  test eax, eax 
0057a396  jge 0x57a3aa 
0057a398  push 0x754 
0057a39d  push 0x40cc9c 
0057a3a2  push esi 
0057a3a3  push eax 
0057a3a4  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057a3aa  lea ecx, [ebp - 0x2c] 
0057a3ad  push ecx 
0057a3ae  call dword ptr [0x5ea2e8] __vbaStrVarMove
0057a3b4  mov edx, dword ptr [ebp - 0x98] 
0057a3ba  mov dword ptr [ebp - 0x34], eax 
0057a3bd  mov eax, 8 
0057a3c2  push edx 
0057a3c3  mov dword ptr [ebp - 0x3c], eax 
0057a3c6  mov dword ptr [ebp - 0x64], 0x40f550 
0057a3cd  mov dword ptr [ebp - 0x6c], eax 
0057a3d0  call dword ptr [0x5ea4a0] __vbaI4Var
0057a3d6  mov dword ptr [ebp - 0x74], eax 
0057a3d9  mov eax, dword ptr [0x5e0588] 
0057a3de  test eax, eax 
0057a3e0  mov dword ptr [ebp - 0x7c], 3 
0057a3e7  jne 0x57a3fe 
0057a3e9  push 0x5e0588 
0057a3ee  push 0x4090f8 
0057a3f3  call dword ptr [0x5ea460] __vbaNew2
0057a3f9  mov eax, dword ptr [0x5e0588] 
0057a3fe  mov edx, dword ptr [ebp - 0x3c] 
0057a401  sub esp, 0x10 
0057a404  mov ecx, esp 
0057a406  mov dword ptr [ecx], edx 
0057a408  mov edx, dword ptr [ebp - 0x38] 
0057a40b  mov dword ptr [ecx + 4], edx 
0057a40e  mov edx, dword ptr [ebp - 0x34] 
0057a411  mov dword ptr [ecx + 8], edx 
0057a414  mov edx, dword ptr [ebp - 0x30] 
0057a417  mov dword ptr [ecx + 0xc], edx 
0057a41a  mov edx, dword ptr [ebp - 0x6c] 
0057a41d  sub esp, 0x10 
0057a420  mov ecx, esp 
0057a422  mov dword ptr [ecx], edx 
0057a424  mov edx, dword ptr [ebp - 0x68] 
0057a427  mov dword ptr [ecx + 4], edx 
0057a42a  mov edx, dword ptr [ebp - 0x64] 
0057a42d  mov dword ptr [ecx + 8], edx 
0057a430  mov edx, dword ptr [ebp - 0x60] 
0057a433  mov dword ptr [ecx + 0xc], edx 
0057a436  mov edx, dword ptr [ebp - 0x7c] 
0057a439  sub esp, 0x10 
0057a43c  mov ecx, esp 
0057a43e  mov dword ptr [ecx], edx 
0057a440  mov edx, dword ptr [ebp - 0x78] 
0057a443  mov dword ptr [ecx + 4], edx 
0057a446  mov edx, dword ptr [ebp - 0x74] 
0057a449  mov dword ptr [ecx + 8], edx 
0057a44c  mov edx, dword ptr [ebp - 0x70] 
0057a44f  push 3 
0057a451  push 0x1d 
0057a453  mov dword ptr [ecx + 0xc], edx 
0057a456  mov ecx, dword ptr [eax] 
0057a458  push eax 
0057a459  call dword ptr [ecx + 0x34c] 
0057a45f  push eax 
0057a460  lea edx, [ebp - 0x18] 
0057a463  push edx 
0057a464  call edi 
0057a466  push eax 
0057a467  call dword ptr [0x5ea2e4] __vbaLateIdCall
0057a46d  add esp, 0x3c 
0057a470  lea ecx, [ebp - 0x18] 
0057a473  call dword ptr [0x5ea514] __vbaFreeObj
0057a479  lea eax, [ebp - 0x3c] 
0057a47c  push eax 
0057a47d  lea ecx, [ebp - 0x2c] 
0057a480  push ecx 
0057a481  push 2 
0057a483  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057a489  mov eax, dword ptr [0x5e0588] 
0057a48e  add esp, 0xc 
0057a491  test eax, eax 
0057a493  jne 0x57a4a5 
0057a495  push 0x5e0588 
0057a49a  push 0x4090f8 
0057a49f  call dword ptr [0x5ea460] __vbaNew2
0057a4a5  mov esi, dword ptr [0x5e0588] 
0057a4ab  mov edx, dword ptr [esi] 
0057a4ad  lea eax, [ebp - 0x2c] 
0057a4b0  push eax 
0057a4b1  push esi 
0057a4b2  call dword ptr [edx + 0x754] 
0057a4b8  test eax, eax 
0057a4ba  jge 0x57a4ce 
0057a4bc  push 0x754 
0057a4c1  push 0x40cc9c 
0057a4c6  push esi 
0057a4c7  push eax 
0057a4c8  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057a4ce  lea ecx, [ebp - 0x2c] 
0057a4d1  push ecx 
0057a4d2  call dword ptr [0x5ea2e8] __vbaStrVarMove
0057a4d8  mov dword ptr [ebp - 0x34], eax 
0057a4db  mov eax, 8 
0057a4e0  push ebx 
0057a4e1  mov dword ptr [ebp - 0x3c], eax 
0057a4e4  mov dword ptr [ebp - 0x64], 0x40f568 
0057a4eb  mov dword ptr [ebp - 0x6c], eax 
0057a4ee  call dword ptr [0x5ea4a0] __vbaI4Var
0057a4f4  mov dword ptr [ebp - 0x74], eax 
0057a4f7  mov eax, dword ptr [0x5e0588] 
0057a4fc  test eax, eax 
0057a4fe  mov dword ptr [ebp - 0x7c], 3 
0057a505  jne 0x57a51c 
0057a507  push 0x5e0588 
0057a50c  push 0x4090f8 
0057a511  call dword ptr [0x5ea460] __vbaNew2
0057a517  mov eax, dword ptr [0x5e0588] 
0057a51c  mov ecx, dword ptr [ebp - 0x3c] 
0057a51f  sub esp, 0x10 
0057a522  mov edx, esp 
0057a524  mov dword ptr [edx], ecx 
0057a526  mov ecx, dword ptr [ebp - 0x38] 
0057a529  mov dword ptr [edx + 4], ecx 
0057a52c  mov ecx, dword ptr [ebp - 0x34] 
0057a52f  mov dword ptr [edx + 8], ecx 
0057a532  mov ecx, dword ptr [ebp - 0x30] 
0057a535  mov dword ptr [edx + 0xc], ecx 
0057a538  mov ecx, dword ptr [ebp - 0x6c] 
0057a53b  sub esp, 0x10 
0057a53e  mov edx, esp 
0057a540  mov dword ptr [edx], ecx 
0057a542  mov ecx, dword ptr [ebp - 0x68] 
0057a545  mov dword ptr [edx + 4], ecx 
0057a548  mov ecx, dword ptr [ebp - 0x64] 
0057a54b  mov dword ptr [edx + 8], ecx 
0057a54e  mov ecx, dword ptr [ebp - 0x60] 
0057a551  mov dword ptr [edx + 0xc], ecx 
0057a554  mov ecx, dword ptr [ebp - 0x7c] 
0057a557  sub esp, 0x10 
0057a55a  mov edx, esp 
0057a55c  mov dword ptr [edx], ecx 
0057a55e  mov ecx, dword ptr [ebp - 0x78] 
0057a561  mov dword ptr [edx + 4], ecx 
0057a564  mov ecx, dword ptr [ebp - 0x74] 
0057a567  mov dword ptr [edx + 8], ecx 
0057a56a  mov ecx, dword ptr [ebp - 0x70] 
0057a56d  push 3 
0057a56f  push 0x1d 
0057a571  mov dword ptr [edx + 0xc], ecx 
0057a574  mov edx, dword ptr [eax] 
0057a576  push eax 
0057a577  call dword ptr [edx + 0x34c] 
0057a57d  push eax 
0057a57e  lea eax, [ebp - 0x18] 
0057a581  push eax 
0057a582  call edi 
0057a584  push eax 
0057a585  call dword ptr [0x5ea2e4] __vbaLateIdCall
0057a58b  add esp, 0x3c 
0057a58e  lea ecx, [ebp - 0x18] 
0057a591  call dword ptr [0x5ea514] __vbaFreeObj
0057a597  lea ecx, [ebp - 0x3c] 
0057a59a  push ecx 
0057a59b  lea edx, [ebp - 0x2c] 
0057a59e  push edx 
0057a59f  push 2 
0057a5a1  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057a5a7  add esp, 0xc 
0057a5aa  xor ebx, ebx 
0057a5ac  mov dword ptr [ebp - 4], ebx 
0057a5af  push 0x57a5e6 
0057a5b4  jmp 0x57a5e5 
0057a5b6  lea eax, [ebp - 0x1c] 
0057a5b9  push eax 
0057a5ba  lea ecx, [ebp - 0x18] 
0057a5bd  push ecx 
0057a5be  push 2 
0057a5c0  call dword ptr [0x5ea300] __vbaFreeObjList
0057a5c6  add esp, 0xc 
0057a5c9  lea edx, [ebp - 0x5c] 
0057a5cc  push edx 
0057a5cd  lea eax, [ebp - 0x4c] 
0057a5d0  push eax 
0057a5d1  lea ecx, [ebp - 0x3c] 
0057a5d4  push ecx 
0057a5d5  lea edx, [ebp - 0x2c] 
0057a5d8  push edx 
0057a5d9  push 4 
0057a5db  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057a5e1  add esp, 0x14 
0057a5e4  ret  
0057a5e5  ret  
0057a5e6  mov eax, dword ptr [ebp + 8] 
0057a5e9  mov ecx, dword ptr [eax] 
0057a5eb  push eax 
0057a5ec  call dword ptr [ecx + 8] 
0057a5ef  mov ecx, dword ptr [ebp - 0x14] 
0057a5f2  mov eax, dword ptr [ebp - 4] 
0057a5f5  pop edi 
0057a5f6  pop esi 
0057a5f7  mov dword ptr fs:[0], ecx 
0057a5fe  pop ebx 
0057a5ff  mov esp, ebp 
0057a601  pop ebp 
0057a602  ret 4 
0057a605  call dword ptr [0x5ea458] __vbaErrorOverflow
0057a60b  nop  
0057a60c  nop  
0057a60d  nop  
0057a60e  nop  
0057a60f  nop  
