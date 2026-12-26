0056a0a0  push ebp 
0056a0a1  mov ebp, esp 
0056a0a3  sub esp, 0xc 
0056a0a6  push 0x402376 
0056a0ab  mov eax, dword ptr fs:[0] 
0056a0b1  push eax 
0056a0b2  mov dword ptr fs:[0], esp 
0056a0b9  sub esp, 0xc8 
0056a0bf  push ebx 
0056a0c0  push esi 
0056a0c1  mov esi, dword ptr [ebp + 8] 
0056a0c4  push edi 
0056a0c5  mov eax, esi 
0056a0c7  and esi, 0xfffffffe 
0056a0ca  mov ecx, dword ptr [esi] 
0056a0cc  mov dword ptr [ebp - 0xc], esp 
0056a0cf  and eax, 1 
0056a0d2  mov dword ptr [ebp - 8], 0x401398 
0056a0d9  push esi 
0056a0da  mov dword ptr [ebp - 4], eax 
0056a0dd  mov dword ptr [ebp + 8], esi 
0056a0e0  call dword ptr [ecx + 4] 
0056a0e3  mov edx, dword ptr [esi + 0xf0] 
0056a0e9  xor eax, eax 
0056a0eb  mov dword ptr [ebp - 0x18], eax 
0056a0ee  mov dword ptr [ebp - 0x1c], eax 
0056a0f1  mov dword ptr [ebp - 0x20], eax 
0056a0f4  mov dword ptr [ebp - 0x24], eax 
0056a0f7  mov dword ptr [ebp - 0x28], eax 
0056a0fa  mov dword ptr [ebp - 0x2c], eax 
0056a0fd  mov dword ptr [ebp - 0x30], eax 
0056a100  mov dword ptr [ebp - 0x34], eax 
0056a103  mov dword ptr [ebp - 0x38], eax 
0056a106  mov dword ptr [ebp - 0x48], eax 
0056a109  mov dword ptr [ebp - 0x58], eax 
0056a10c  mov dword ptr [ebp - 0x68], eax 
0056a10f  mov dword ptr [ebp - 0x78], eax 
0056a112  mov eax, dword ptr [edx + 0xc] 
0056a115  mov word ptr [eax + 2], 6 
0056a11b  mov ecx, dword ptr [esi + 0xf0] 
0056a121  mov edx, dword ptr [ecx + 0xc] 
0056a124  mov word ptr [edx + 4], 1 
0056a12a  mov eax, dword ptr [esi + 0xf0] 
0056a130  mov ecx, dword ptr [eax + 0xc] 
0056a133  mov word ptr [ecx + 6], 2 
0056a139  mov edx, dword ptr [esi + 0xf0] 
0056a13f  mov eax, dword ptr [edx + 0xc] 
0056a142  mov word ptr [eax + 8], 3 
0056a148  mov ecx, dword ptr [esi + 0xf0] 
0056a14e  mov edx, dword ptr [ecx + 0xc] 
0056a151  mov word ptr [edx + 0xa], 4 
0056a157  mov eax, dword ptr [esi + 0xf0] 
0056a15d  mov ecx, dword ptr [eax + 0xc] 
0056a160  mov word ptr [ecx + 0xc], 5 
0056a166  mov edx, dword ptr [esi] 
0056a168  push esi 
0056a169  call dword ptr [edx + 0x328] 
0056a16f  mov edi, dword ptr [0x5ea358] 
0056a175  push eax 
0056a176  lea eax, [ebp - 0x20] 
0056a179  push eax 
0056a17a  call edi 
0056a17c  lea edx, [ebp - 0x18] 
0056a17f  mov ebx, eax 
0056a181  mov ecx, dword ptr [ebx] 
0056a183  push edx 
0056a184  push ebx 
0056a185  call dword ptr [ecx + 0x70] 
0056a188  test eax, eax 
0056a18a  jge 0x56a19b 
0056a18c  push 0x70 
0056a18e  push 0x40e0fc 
0056a193  push ebx 
0056a194  push eax 
0056a195  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056a19b  mov eax, dword ptr [ebp - 0x18] 
0056a19e  push eax 
0056a19f  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056a1a5  call dword ptr [0x5ea384] __vbaFpR8
0056a1ab  fcomp qword ptr [0x401248] 
0056a1b1  mov dword ptr [ebp - 0xc0], 1 
0056a1bb  fnstsw ax 
0056a1bd  test ah, 0x40 
0056a1c0  jne 0x56a1cc 
0056a1c2  mov dword ptr [ebp - 0xc0], 0 
0056a1cc  lea ecx, [ebp - 0x18] 
0056a1cf  call dword ptr [0x5ea510] __vbaFreeStr
0056a1d5  mov ebx, dword ptr [0x5ea514] 
0056a1db  lea ecx, [ebp - 0x20] 
0056a1de  call ebx 
0056a1e0  mov eax, dword ptr [ebp - 0xc0] 
0056a1e6  neg eax 
0056a1e8  test ax, ax 
0056a1eb  je 0x56a3f8 
0056a1f1  mov ecx, dword ptr [esi] 
0056a1f3  push esi 
0056a1f4  call dword ptr [ecx + 0x360] 
0056a1fa  push eax 
0056a1fb  lea edx, [ebp - 0x34] 
0056a1fe  push edx 
0056a1ff  call edi 
0056a201  push 0x40c928 
0056a206  push 0 
0056a208  push 4 
0056a20a  mov dword ptr [ebp - 0x94], eax 
0056a210  mov eax, dword ptr [esi] 
0056a212  push esi 
0056a213  call dword ptr [eax + 0x3c8] 
0056a219  push eax 
0056a21a  lea ecx, [ebp - 0x20] 
0056a21d  push ecx 
0056a21e  call edi 
0056a220  push eax 
0056a221  lea edx, [ebp - 0x48] 
0056a224  push edx 
0056a225  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056a22b  add esp, 0x10 
0056a22e  push eax 
0056a22f  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056a235  push eax 
0056a236  lea eax, [ebp - 0x24] 
0056a239  push eax 
0056a23a  call edi 
0056a23c  mov ebx, eax 
0056a23e  lea edx, [ebp - 0x28] 
0056a241  push edx 
0056a242  lea eax, [ebp - 0x58] 
0056a245  push eax 
0056a246  mov dword ptr [ebp - 0x50], 8 
0056a24d  mov dword ptr [ebp - 0x58], 2 
0056a254  mov ecx, dword ptr [ebx] 
0056a256  push ebx 
0056a257  call dword ptr [ecx + 0x24] 
0056a25a  test eax, eax 
0056a25c  jge 0x56a26d 
0056a25e  push 0x24 
0056a260  push 0x40c928 
0056a265  push ebx 
0056a266  push eax 
0056a267  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056a26d  mov eax, dword ptr [ebp - 0x28] 
0056a270  mov ecx, dword ptr [eax] 
0056a272  lea edx, [ebp - 0x2c] 
0056a275  push edx 
0056a276  push eax 
0056a277  mov ebx, eax 
0056a279  call dword ptr [ecx + 0x34] 
0056a27c  test eax, eax 
0056a27e  jge 0x56a28f 
0056a280  push 0x34 
0056a282  push 0x40c970 
0056a287  push ebx 
0056a288  push eax 
0056a289  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056a28f  mov eax, dword ptr [ebp - 0x2c] 
0056a292  mov ecx, dword ptr [ebp - 0x94] 
0056a298  push eax 
0056a299  lea edx, [ebp - 0x30] 
0056a29c  mov dword ptr [ebp - 0x2c], 0 
0056a2a3  mov ebx, dword ptr [ecx] 
0056a2a5  push edx 
0056a2a6  call edi 
0056a2a8  push eax 
0056a2a9  mov dword ptr [ebp - 0xc4], ebx 
0056a2af  mov ebx, dword ptr [ebp - 0x94] 
0056a2b5  mov eax, dword ptr [ebp - 0xc4] 
0056a2bb  push ebx 
0056a2bc  call dword ptr [eax + 0x5c] 
0056a2bf  test eax, eax 
0056a2c1  jge 0x56a2d2 
0056a2c3  push 0x5c 
0056a2c5  push 0x40c980 
0056a2ca  push ebx 
0056a2cb  push eax 
0056a2cc  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056a2d2  lea ecx, [ebp - 0x34] 
0056a2d5  push ecx 
0056a2d6  lea edx, [ebp - 0x30] 
0056a2d9  push edx 
0056a2da  lea eax, [ebp - 0x28] 
0056a2dd  push eax 
0056a2de  lea ecx, [ebp - 0x24] 
0056a2e1  push ecx 
0056a2e2  lea edx, [ebp - 0x20] 
0056a2e5  push edx 
0056a2e6  push 5 
0056a2e8  call dword ptr [0x5ea300] __vbaFreeObjList
0056a2ee  add esp, 0x18 
0056a2f1  lea eax, [ebp - 0x58] 
0056a2f4  push eax 
0056a2f5  lea ecx, [ebp - 0x48] 
0056a2f8  push ecx 
0056a2f9  push 2 
0056a2fb  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056a301  mov edx, dword ptr [esi] 
0056a303  add esp, 0xc 
0056a306  push esi 
0056a307  call dword ptr [edx + 0x328] 
0056a30d  push eax 
0056a30e  lea eax, [ebp - 0x20] 
0056a311  push eax 
0056a312  call edi 
0056a314  mov ebx, dword ptr [eax] 
0056a316  push 1 
0056a318  mov dword ptr [ebp - 0x84], eax 
0056a31e  call dword ptr [0x5ea2b8] __vbaStrI2
0056a324  mov edx, eax 
0056a326  lea ecx, [ebp - 0x18] 
0056a329  call dword ptr [0x5ea4e8] __vbaStrMove
0056a32f  mov dword ptr [ebp - 0xc8], ebx 
0056a335  mov ebx, dword ptr [ebp - 0x84] 
0056a33b  mov ecx, dword ptr [ebp - 0xc8] 
0056a341  push eax 
0056a342  push ebx 
0056a343  call dword ptr [ecx + 0x74] 
0056a346  test eax, eax 
0056a348  jge 0x56a359 
0056a34a  push 0x74 
0056a34c  push 0x40e0fc 
0056a351  push ebx 
0056a352  push eax 
0056a353  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056a359  lea ecx, [ebp - 0x18] 
0056a35c  call dword ptr [0x5ea510] __vbaFreeStr
0056a362  mov ebx, dword ptr [0x5ea514] 
0056a368  lea ecx, [ebp - 0x20] 
0056a36b  call ebx 
0056a36d  mov eax, dword ptr [0x5e0588] 
0056a372  test eax, eax 
0056a374  mov dword ptr [ebp - 0x60], 0 
0056a37b  mov dword ptr [ebp - 0x68], 2 
0056a382  jne 0x56a399 
0056a384  push 0x5e0588 
0056a389  push 0x4090f8 
0056a38e  call dword ptr [0x5ea460] __vbaNew2
0056a394  mov eax, dword ptr [0x5e0588] 
0056a399  mov ecx, dword ptr [ebp - 0x68] 
0056a39c  sub esp, 0x10 
0056a39f  mov edx, esp 
0056a3a1  mov dword ptr [edx], ecx 
0056a3a3  mov ecx, dword ptr [ebp - 0x64] 
0056a3a6  mov dword ptr [edx + 4], ecx 
0056a3a9  mov ecx, dword ptr [ebp - 0x60] 
0056a3ac  mov dword ptr [edx + 8], ecx 
0056a3af  mov ecx, dword ptr [ebp - 0x5c] 
0056a3b2  mov dword ptr [edx + 0xc], ecx 
0056a3b5  sub esp, 0x10 
0056a3b8  mov edx, esp 
0056a3ba  mov ecx, 2 
0056a3bf  mov dword ptr [edx], ecx 
0056a3c1  mov ecx, dword ptr [ebp - 0x74] 
0056a3c4  mov dword ptr [edx + 4], ecx 
0056a3c7  mov ecx, 1 
0056a3cc  mov dword ptr [edx + 8], ecx 
0056a3cf  mov ecx, dword ptr [ebp - 0x6c] 
0056a3d2  push 2 
0056a3d4  push 5 
0056a3d6  mov dword ptr [edx + 0xc], ecx 
0056a3d9  mov edx, dword ptr [eax] 
0056a3db  push eax 
0056a3dc  call dword ptr [edx + 0x34c] 
0056a3e2  push eax 
0056a3e3  lea eax, [ebp - 0x20] 
0056a3e6  push eax 
0056a3e7  call edi 
0056a3e9  push eax 
0056a3ea  call dword ptr [0x5ea2e4] __vbaLateIdCall
0056a3f0  add esp, 0x2c 
0056a3f3  lea ecx, [ebp - 0x20] 
0056a3f6  call ebx 
0056a3f8  mov ecx, dword ptr [esi] 
0056a3fa  push esi 
0056a3fb  call dword ptr [ecx + 0x328] 
0056a401  push eax 
0056a402  lea edx, [ebp - 0x20] 
0056a405  push edx 
0056a406  call edi 
0056a408  mov ecx, dword ptr [eax] 
0056a40a  lea edx, [ebp - 0x18] 
0056a40d  push edx 
0056a40e  push eax 
0056a40f  mov dword ptr [ebp - 0x84], eax 
0056a415  call dword ptr [ecx + 0x70] 
0056a418  test eax, eax 
0056a41a  jge 0x56a431 
0056a41c  mov ecx, dword ptr [ebp - 0x84] 
0056a422  push 0x70 
0056a424  push 0x40e0fc 
0056a429  push ecx 
0056a42a  push eax 
0056a42b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056a431  mov edx, dword ptr [ebp - 0x18] 
0056a434  push edx 
0056a435  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056a43b  call dword ptr [0x5ea384] __vbaFpR8
0056a441  fcomp qword ptr [0x401268] 
0056a447  mov dword ptr [ebp - 0xcc], 1 
0056a451  fnstsw ax 
0056a453  test ah, 0x40 
0056a456  jne 0x56a462 
0056a458  mov dword ptr [ebp - 0xcc], 0 
0056a462  lea ecx, [ebp - 0x18] 
0056a465  call dword ptr [0x5ea510] __vbaFreeStr
0056a46b  lea ecx, [ebp - 0x20] 
0056a46e  call ebx 
0056a470  mov eax, dword ptr [ebp - 0xcc] 
0056a476  neg eax 
0056a478  test ax, ax 
0056a47b  mov eax, dword ptr [esi] 
0056a47d  push esi 
0056a47e  je 0x56a749 
0056a484  call dword ptr [eax + 0x328] 
0056a48a  push eax 
0056a48b  lea ecx, [ebp - 0x20] 
0056a48e  push ecx 
0056a48f  call edi 
0056a491  mov ebx, dword ptr [eax] 
0056a493  push 0 
0056a495  mov dword ptr [ebp - 0x84], eax 
0056a49b  call dword ptr [0x5ea2b8] __vbaStrI2
0056a4a1  mov edx, eax 
0056a4a3  lea ecx, [ebp - 0x18] 
0056a4a6  call dword ptr [0x5ea4e8] __vbaStrMove
0056a4ac  mov dword ptr [ebp - 0xd0], ebx 
0056a4b2  mov ebx, dword ptr [ebp - 0x84] 
0056a4b8  mov edx, dword ptr [ebp - 0xd0] 
0056a4be  push eax 
0056a4bf  push ebx 
0056a4c0  call dword ptr [edx + 0x74] 
0056a4c3  test eax, eax 
0056a4c5  jge 0x56a4d6 
0056a4c7  push 0x74 
0056a4c9  push 0x40e0fc 
0056a4ce  push ebx 
0056a4cf  push eax 
0056a4d0  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056a4d6  lea ecx, [ebp - 0x18] 
0056a4d9  call dword ptr [0x5ea510] __vbaFreeStr
0056a4df  lea ecx, [ebp - 0x20] 
0056a4e2  call dword ptr [0x5ea514] __vbaFreeObj
0056a4e8  mov eax, dword ptr [esi] 
0056a4ea  push esi 
0056a4eb  call dword ptr [eax + 0x348] 
0056a4f1  push eax 
0056a4f2  lea ecx, [ebp - 0x34] 
0056a4f5  push ecx 
0056a4f6  call edi 
0056a4f8  mov edx, dword ptr [esi] 
0056a4fa  push 0x40c928 
0056a4ff  push 0 
0056a501  push 4 
0056a503  push esi 
0056a504  mov dword ptr [ebp - 0x94], eax 
0056a50a  call dword ptr [edx + 0x3c8] 
0056a510  push eax 
0056a511  lea eax, [ebp - 0x20] 
0056a514  push eax 
0056a515  call edi 
0056a517  push eax 
0056a518  lea ecx, [ebp - 0x48] 
0056a51b  push ecx 
0056a51c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056a522  add esp, 0x10 
0056a525  push eax 
0056a526  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056a52c  push eax 
0056a52d  lea edx, [ebp - 0x24] 
0056a530  push edx 
0056a531  call edi 
0056a533  lea ecx, [ebp - 0x28] 
0056a536  push ecx 
0056a537  lea edx, [ebp - 0x58] 
0056a53a  mov ebx, eax 
0056a53c  push edx 
0056a53d  mov dword ptr [ebp - 0x50], 1 
0056a544  mov dword ptr [ebp - 0x58], 2 
0056a54b  mov eax, dword ptr [ebx] 
0056a54d  push ebx 
0056a54e  call dword ptr [eax + 0x24] 
0056a551  test eax, eax 
0056a553  jge 0x56a564 
0056a555  push 0x24 
0056a557  push 0x40c928 
0056a55c  push ebx 
0056a55d  push eax 
0056a55e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056a564  mov eax, dword ptr [ebp - 0x28] 
0056a567  mov ecx, dword ptr [eax] 
0056a569  lea edx, [ebp - 0x2c] 
0056a56c  push edx 
0056a56d  push eax 
0056a56e  mov ebx, eax 
0056a570  call dword ptr [ecx + 0x34] 
0056a573  test eax, eax 
0056a575  jge 0x56a586 
0056a577  push 0x34 
0056a579  push 0x40c970 
0056a57e  push ebx 
0056a57f  push eax 
0056a580  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056a586  mov eax, dword ptr [ebp - 0x2c] 
0056a589  mov ecx, dword ptr [ebp - 0x94] 
0056a58f  push eax 
0056a590  lea edx, [ebp - 0x30] 
0056a593  mov dword ptr [ebp - 0x2c], 0 
0056a59a  mov ebx, dword ptr [ecx] 
0056a59c  push edx 
0056a59d  call edi 
0056a59f  push eax 
0056a5a0  mov dword ptr [ebp - 0xd4], ebx 
0056a5a6  mov ebx, dword ptr [ebp - 0x94] 
0056a5ac  mov eax, dword ptr [ebp - 0xd4] 
0056a5b2  push ebx 
0056a5b3  call dword ptr [eax + 0x5c] 
0056a5b6  test eax, eax 
0056a5b8  jge 0x56a5c9 
0056a5ba  push 0x5c 
0056a5bc  push 0x40c980 
0056a5c1  push ebx 
0056a5c2  push eax 
0056a5c3  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056a5c9  lea ecx, [ebp - 0x34] 
0056a5cc  push ecx 
0056a5cd  lea edx, [ebp - 0x30] 
0056a5d0  push edx 
0056a5d1  lea eax, [ebp - 0x28] 
0056a5d4  push eax 
0056a5d5  lea ecx, [ebp - 0x24] 
0056a5d8  push ecx 
0056a5d9  lea edx, [ebp - 0x20] 
0056a5dc  push edx 
0056a5dd  push 5 
0056a5df  call dword ptr [0x5ea300] __vbaFreeObjList
0056a5e5  add esp, 0x18 
0056a5e8  lea eax, [ebp - 0x58] 
0056a5eb  push eax 
0056a5ec  lea ecx, [ebp - 0x48] 
0056a5ef  push ecx 
0056a5f0  push 2 
0056a5f2  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056a5f8  mov edx, dword ptr [esi] 
0056a5fa  add esp, 0xc 
0056a5fd  push esi 
0056a5fe  call dword ptr [edx + 0x360] 
0056a604  push eax 
0056a605  lea eax, [ebp - 0x34] 
0056a608  push eax 
0056a609  call edi 
0056a60b  mov ecx, dword ptr [esi] 
0056a60d  push 0x40c928 
0056a612  push 0 
0056a614  push 4 
0056a616  push esi 
0056a617  mov dword ptr [ebp - 0x94], eax 
0056a61d  call dword ptr [ecx + 0x3c8] 
0056a623  push eax 
0056a624  lea edx, [ebp - 0x20] 
0056a627  push edx 
0056a628  call edi 
0056a62a  push eax 
0056a62b  lea eax, [ebp - 0x48] 
0056a62e  push eax 
0056a62f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056a635  add esp, 0x10 
0056a638  push eax 
0056a639  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056a63f  push eax 
0056a640  lea ecx, [ebp - 0x24] 
0056a643  push ecx 
0056a644  call edi 
0056a646  mov ebx, eax 
0056a648  lea eax, [ebp - 0x28] 
0056a64b  push eax 
0056a64c  lea ecx, [ebp - 0x58] 
0056a64f  push ecx 
0056a650  mov dword ptr [ebp - 0x50], 7 
0056a657  mov dword ptr [ebp - 0x58], 2 
0056a65e  mov edx, dword ptr [ebx] 
0056a660  push ebx 
0056a661  call dword ptr [edx + 0x24] 
0056a664  test eax, eax 
0056a666  jge 0x56a677 
0056a668  push 0x24 
0056a66a  push 0x40c928 
0056a66f  push ebx 
0056a670  push eax 
0056a671  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056a677  mov eax, dword ptr [ebp - 0x28] 
0056a67a  mov edx, dword ptr [eax] 
0056a67c  lea ecx, [ebp - 0x2c] 
0056a67f  push ecx 
0056a680  push eax 
0056a681  mov ebx, eax 
0056a683  call dword ptr [edx + 0x34] 
0056a686  test eax, eax 
0056a688  jge 0x56a699 
0056a68a  push 0x34 
0056a68c  push 0x40c970 
0056a691  push ebx 
0056a692  push eax 
0056a693  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056a699  mov eax, dword ptr [ebp - 0x2c] 
0056a69c  mov edx, dword ptr [ebp - 0x94] 
0056a6a2  push eax 
0056a6a3  lea eax, [ebp - 0x30] 
0056a6a6  mov dword ptr [ebp - 0x2c], 0 
0056a6ad  mov ebx, dword ptr [edx] 
0056a6af  push eax 
0056a6b0  call edi 
0056a6b2  mov dword ptr [ebp - 0xd8], ebx 
0056a6b8  mov ebx, dword ptr [ebp - 0x94] 
0056a6be  mov ecx, dword ptr [ebp - 0xd8] 
0056a6c4  push eax 
0056a6c5  push ebx 
0056a6c6  call dword ptr [ecx + 0x5c] 
0056a6c9  test eax, eax 
0056a6cb  jge 0x56a6dc 
0056a6cd  push 0x5c 
0056a6cf  push 0x40c980 
0056a6d4  push ebx 
0056a6d5  push eax 
0056a6d6  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056a6dc  lea edx, [ebp - 0x34] 
0056a6df  push edx 
0056a6e0  lea eax, [ebp - 0x30] 
0056a6e3  push eax 
0056a6e4  lea ecx, [ebp - 0x28] 
0056a6e7  push ecx 
0056a6e8  lea edx, [ebp - 0x24] 
0056a6eb  push edx 
0056a6ec  lea eax, [ebp - 0x20] 
0056a6ef  push eax 
0056a6f0  push 5 
0056a6f2  call dword ptr [0x5ea300] __vbaFreeObjList
0056a6f8  add esp, 0x18 
0056a6fb  lea ecx, [ebp - 0x58] 
0056a6fe  push ecx 
0056a6ff  lea edx, [ebp - 0x48] 
0056a702  push edx 
0056a703  push 2 
0056a705  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056a70b  mov eax, dword ptr [esi] 
0056a70d  add esp, 0xc 
0056a710  push esi 
0056a711  call dword ptr [eax + 0x328] 
0056a717  push eax 
0056a718  lea ecx, [ebp - 0x20] 
0056a71b  push ecx 
0056a71c  call edi 
0056a71e  mov esi, eax 
0056a720  mov edx, dword ptr [esi] 
0056a722  push 0 
0056a724  push esi 
0056a725  call dword ptr [edx + 0x5c] 
0056a728  test eax, eax 
0056a72a  jge 0x56a73b 
0056a72c  push 0x5c 
0056a72e  push 0x40e0fc 
0056a733  push esi 
0056a734  push eax 
0056a735  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056a73b  lea ecx, [ebp - 0x20] 
0056a73e  call dword ptr [0x5ea514] __vbaFreeObj
0056a744  jmp 0x56a972 
0056a749  call dword ptr [eax + 0x328] 
0056a74f  push eax 
0056a750  lea ecx, [ebp - 0x20] 
0056a753  push ecx 
0056a754  call edi 
0056a756  mov ebx, eax 
0056a758  mov edx, dword ptr [ebx] 
0056a75a  lea eax, [ebp - 0x18] 
0056a75d  push eax 
0056a75e  push ebx 
0056a75f  call dword ptr [edx + 0x70] 
0056a762  test eax, eax 
0056a764  jge 0x56a775 
0056a766  push 0x70 
0056a768  push 0x40e0fc 
0056a76d  push ebx 
0056a76e  push eax 
0056a76f  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056a775  mov ecx, dword ptr [ebp - 0x18] 
0056a778  push ecx 
0056a779  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056a77f  fstp qword ptr [ebp - 0x80] 
0056a782  mov edx, dword ptr [esi] 
0056a784  push esi 
0056a785  call dword ptr [edx + 0x348] 
0056a78b  push eax 
0056a78c  lea eax, [ebp - 0x38] 
0056a78f  push eax 
0056a790  call edi 
0056a792  mov ecx, dword ptr [esi] 
0056a794  push 0x40c928 
0056a799  push 0 
0056a79b  push 4 
0056a79d  push esi 
0056a79e  mov dword ptr [ebp - 0xa0], eax 
0056a7a4  call dword ptr [ecx + 0x3c8] 
0056a7aa  push eax 
0056a7ab  lea edx, [ebp - 0x24] 
0056a7ae  push edx 
0056a7af  call edi 
0056a7b1  push eax 
0056a7b2  lea eax, [ebp - 0x48] 
0056a7b5  push eax 
0056a7b6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056a7bc  add esp, 0x10 
0056a7bf  push eax 
0056a7c0  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056a7c6  push eax 
0056a7c7  lea ecx, [ebp - 0x28] 
0056a7ca  push ecx 
0056a7cb  call edi 
0056a7cd  fld qword ptr [ebp - 0x80] 
0056a7d0  mov dword ptr [ebp - 0x90], eax 
0056a7d6  call dword ptr [0x5ea4cc] __vbaFpI4
0056a7dc  mov ebx, eax 
0056a7de  cmp ebx, 8 
0056a7e1  jb 0x56a7e9 
0056a7e3  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
0056a7e9  mov edx, dword ptr [esi + 0xf0] 
0056a7ef  mov eax, dword ptr [edx + 0xc] 
0056a7f2  lea ecx, [eax + ebx*2] 
0056a7f5  mov ebx, dword ptr [ebp - 0x90] 
0056a7fb  mov dword ptr [ebp - 0x60], ecx 
0056a7fe  lea eax, [ebp - 0x2c] 
0056a801  push eax 
0056a802  lea ecx, [ebp - 0x68] 
0056a805  push ecx 
0056a806  mov dword ptr [ebp - 0x68], 0x4002 
0056a80d  mov edx, dword ptr [ebx] 
0056a80f  push ebx 
0056a810  call dword ptr [edx + 0x24] 
0056a813  test eax, eax 
0056a815  jge 0x56a826 
0056a817  push 0x24 
0056a819  push 0x40c928 
0056a81e  push ebx 
0056a81f  push eax 
0056a820  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056a826  mov eax, dword ptr [ebp - 0x2c] 
0056a829  mov edx, dword ptr [eax] 
0056a82b  lea ecx, [ebp - 0x30] 
0056a82e  push ecx 
0056a82f  push eax 
0056a830  mov ebx, eax 
0056a832  call dword ptr [edx + 0x34] 
0056a835  test eax, eax 
0056a837  jge 0x56a848 
0056a839  push 0x34 
0056a83b  push 0x40c970 
0056a840  push ebx 
0056a841  push eax 
0056a842  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056a848  mov eax, dword ptr [ebp - 0x30] 
0056a84b  mov edx, dword ptr [ebp - 0xa0] 
0056a851  push eax 
0056a852  lea eax, [ebp - 0x34] 
0056a855  mov dword ptr [ebp - 0x30], 0 
0056a85c  mov ebx, dword ptr [edx] 
0056a85e  push eax 
0056a85f  call edi 
0056a861  mov dword ptr [ebp - 0xdc], ebx 
0056a867  mov ebx, dword ptr [ebp - 0xa0] 
0056a86d  mov ecx, dword ptr [ebp - 0xdc] 
0056a873  push eax 
0056a874  push ebx 
0056a875  call dword ptr [ecx + 0x5c] 
0056a878  test eax, eax 
0056a87a  jge 0x56a88b 
0056a87c  push 0x5c 
0056a87e  push 0x40c980 
0056a883  push ebx 
0056a884  push eax 
0056a885  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056a88b  lea ecx, [ebp - 0x18] 
0056a88e  call dword ptr [0x5ea510] __vbaFreeStr
0056a894  lea edx, [ebp - 0x38] 
0056a897  push edx 
0056a898  lea eax, [ebp - 0x34] 
0056a89b  push eax 
0056a89c  lea ecx, [ebp - 0x2c] 
0056a89f  push ecx 
0056a8a0  lea edx, [ebp - 0x28] 
0056a8a3  push edx 
0056a8a4  lea eax, [ebp - 0x24] 
0056a8a7  push eax 
0056a8a8  lea ecx, [ebp - 0x20] 
0056a8ab  push ecx 
0056a8ac  push 6 
0056a8ae  call dword ptr [0x5ea300] __vbaFreeObjList
0056a8b4  add esp, 0x1c 
0056a8b7  lea ecx, [ebp - 0x48] 
0056a8ba  call dword ptr [0x5ea2d8] __vbaFreeVar
0056a8c0  mov edx, dword ptr [esi] 
0056a8c2  push esi 
0056a8c3  call dword ptr [edx + 0x328] 
0056a8c9  push eax 
0056a8ca  lea eax, [ebp - 0x24] 
0056a8cd  push eax 
0056a8ce  call edi 
0056a8d0  mov ecx, dword ptr [esi] 
0056a8d2  push esi 
0056a8d3  mov ebx, eax 
0056a8d5  call dword ptr [ecx + 0x328] 
0056a8db  push eax 
0056a8dc  lea edx, [ebp - 0x20] 
0056a8df  push edx 
0056a8e0  call edi 
0056a8e2  lea ecx, [ebp - 0x18] 
0056a8e5  mov esi, eax 
0056a8e7  mov eax, dword ptr [esi] 
0056a8e9  push ecx 
0056a8ea  push esi 
0056a8eb  call dword ptr [eax + 0x70] 
0056a8ee  test eax, eax 
0056a8f0  jge 0x56a901 
0056a8f2  push 0x70 
0056a8f4  push 0x40e0fc 
0056a8f9  push esi 
0056a8fa  push eax 
0056a8fb  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056a901  mov edx, dword ptr [ebp - 0x18] 
0056a904  mov esi, dword ptr [ebx] 
0056a906  push edx 
0056a907  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056a90d  fsub qword ptr [0x401258] 
0056a913  sub esp, 8 
0056a916  fnstsw ax 
0056a918  test al, 0xd 
0056a91a  jne 0x56a9ef 
0056a920  fstp qword ptr [esp] 
0056a923  call dword ptr [0x5ea3ec] __vbaStrR8
0056a929  mov edx, eax 
0056a92b  lea ecx, [ebp - 0x1c] 
0056a92e  call dword ptr [0x5ea4e8] __vbaStrMove
0056a934  push eax 
0056a935  push ebx 
0056a936  call dword ptr [esi + 0x74] 
0056a939  test eax, eax 
0056a93b  jge 0x56a94c 
0056a93d  push 0x74 
0056a93f  push 0x40e0fc 
0056a944  push ebx 
0056a945  push eax 
0056a946  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056a94c  lea eax, [ebp - 0x1c] 
0056a94f  push eax 
0056a950  lea ecx, [ebp - 0x18] 
0056a953  push ecx 
0056a954  push 2 
0056a956  call dword ptr [0x5ea484] __vbaFreeStrList
0056a95c  add esp, 0xc 
0056a95f  lea edx, [ebp - 0x24] 
0056a962  push edx 
0056a963  lea eax, [ebp - 0x20] 
0056a966  push eax 
0056a967  push 2 
0056a969  call dword ptr [0x5ea300] __vbaFreeObjList
0056a96f  add esp, 0xc 
0056a972  mov dword ptr [ebp - 4], 0 
0056a979  wait  
0056a97a  push 0x56a9d0 
0056a97f  jmp 0x56a9cf 
0056a981  lea ecx, [ebp - 0x1c] 
0056a984  push ecx 
0056a985  lea edx, [ebp - 0x18] 
0056a988  push edx 
0056a989  push 2 
0056a98b  call dword ptr [0x5ea484] __vbaFreeStrList
0056a991  add esp, 0xc 
0056a994  lea eax, [ebp - 0x38] 
0056a997  push eax 
0056a998  lea ecx, [ebp - 0x34] 
0056a99b  push ecx 
0056a99c  lea edx, [ebp - 0x30] 
0056a99f  push edx 
0056a9a0  lea eax, [ebp - 0x2c] 
0056a9a3  push eax 
0056a9a4  lea ecx, [ebp - 0x28] 
0056a9a7  push ecx 
0056a9a8  lea edx, [ebp - 0x24] 
0056a9ab  push edx 
0056a9ac  lea eax, [ebp - 0x20] 
0056a9af  push eax 
0056a9b0  push 7 
0056a9b2  call dword ptr [0x5ea300] __vbaFreeObjList
0056a9b8  add esp, 0x20 
0056a9bb  lea ecx, [ebp - 0x58] 
0056a9be  push ecx 
0056a9bf  lea edx, [ebp - 0x48] 
0056a9c2  push edx 
0056a9c3  push 2 
0056a9c5  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056a9cb  add esp, 0xc 
0056a9ce  ret  
0056a9cf  ret  
0056a9d0  mov eax, dword ptr [ebp + 8] 
0056a9d3  mov ecx, dword ptr [eax] 
0056a9d5  push eax 
0056a9d6  call dword ptr [ecx + 8] 
0056a9d9  mov ecx, dword ptr [ebp - 0x14] 
0056a9dc  mov eax, dword ptr [ebp - 4] 
0056a9df  pop edi 
0056a9e0  pop esi 
0056a9e1  mov dword ptr fs:[0], ecx 
0056a9e8  pop ebx 
0056a9e9  mov esp, ebp 
0056a9eb  pop ebp 
0056a9ec  ret 4 
0056a9ef  jmp 0x40237c 
0056a9f4  nop  
0056a9f5  nop  
0056a9f6  nop  
0056a9f7  nop  
0056a9f8  nop  
0056a9f9  nop  
0056a9fa  nop  
0056a9fb  nop  
0056a9fc  nop  
0056a9fd  nop  
0056a9fe  nop  
0056a9ff  nop  
