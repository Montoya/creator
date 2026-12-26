0056f080  push ebp 
0056f081  mov ebp, esp 
0056f083  sub esp, 0xc 
0056f086  push 0x402376 
0056f08b  mov eax, dword ptr fs:[0] 
0056f091  push eax 
0056f092  mov dword ptr fs:[0], esp 
0056f099  sub esp, 0xdc 
0056f09f  push ebx 
0056f0a0  push esi 
0056f0a1  mov esi, dword ptr [ebp + 8] 
0056f0a4  push edi 
0056f0a5  mov eax, esi 
0056f0a7  and esi, 0xfffffffe 
0056f0aa  mov ecx, dword ptr [esi] 
0056f0ac  mov dword ptr [ebp - 0xc], esp 
0056f0af  and eax, 1 
0056f0b2  mov dword ptr [ebp - 8], 0x401468 
0056f0b9  push esi 
0056f0ba  mov dword ptr [ebp - 4], eax 
0056f0bd  mov dword ptr [ebp + 8], esi 
0056f0c0  call dword ptr [ecx + 4] 
0056f0c3  xor eax, eax 
0056f0c5  push 0x40ebe8 
0056f0ca  lea edx, [ebp - 0x2c] 
0056f0cd  push edx 
0056f0ce  mov dword ptr [ebp - 0x30], eax 
0056f0d1  mov dword ptr [ebp - 0x34], eax 
0056f0d4  mov dword ptr [ebp - 0x38], eax 
0056f0d7  mov dword ptr [ebp - 0x3c], eax 
0056f0da  mov dword ptr [ebp - 0x40], eax 
0056f0dd  mov dword ptr [ebp - 0x44], eax 
0056f0e0  mov dword ptr [ebp - 0x48], eax 
0056f0e3  mov dword ptr [ebp - 0x4c], eax 
0056f0e6  mov dword ptr [ebp - 0x50], eax 
0056f0e9  mov dword ptr [ebp - 0x60], eax 
0056f0ec  mov dword ptr [ebp - 0x70], eax 
0056f0ef  mov dword ptr [ebp - 0x80], eax 
0056f0f2  mov dword ptr [ebp - 0x90], eax 
0056f0f8  mov dword ptr [ebp - 0x94], eax 
0056f0fe  call dword ptr [0x5ea3d8] __vbaAryConstruct
0056f104  mov eax, dword ptr [ebp - 0x20] 
0056f107  mov edi, dword ptr [0x5ea2cc] 
0056f10d  mov ebx, 2 
0056f112  lea edx, [ebp - 0x80] 
0056f115  lea ecx, [eax + 0x10] 
0056f118  mov dword ptr [ebp - 0x78], ebx 
0056f11b  mov dword ptr [ebp - 0x80], ebx 
0056f11e  call edi 
0056f120  mov ecx, dword ptr [ebp - 0x20] 
0056f123  lea edx, [ebp - 0x80] 
0056f126  add ecx, 0x20 
0056f129  mov dword ptr [ebp - 0x78], 3 
0056f130  mov dword ptr [ebp - 0x80], ebx 
0056f133  call edi 
0056f135  mov eax, dword ptr [ebp - 0x20] 
0056f138  lea edx, [ebp - 0x80] 
0056f13b  lea ecx, [eax + 0x30] 
0056f13e  mov dword ptr [ebp - 0x78], 4 
0056f145  mov dword ptr [ebp - 0x80], ebx 
0056f148  call edi 
0056f14a  mov ecx, dword ptr [ebp - 0x20] 
0056f14d  lea edx, [ebp - 0x80] 
0056f150  add ecx, 0x40 
0056f153  mov dword ptr [ebp - 0x78], 5 
0056f15a  mov dword ptr [ebp - 0x80], ebx 
0056f15d  call edi 
0056f15f  mov eax, dword ptr [ebp - 0x20] 
0056f162  lea edx, [ebp - 0x80] 
0056f165  lea ecx, [eax + 0x50] 
0056f168  mov dword ptr [ebp - 0x78], 6 
0056f16f  mov dword ptr [ebp - 0x80], ebx 
0056f172  call edi 
0056f174  mov ecx, dword ptr [ebp - 0x20] 
0056f177  lea edx, [ebp - 0x80] 
0056f17a  add ecx, 0x60 
0056f17d  mov dword ptr [ebp - 0x78], 7 
0056f184  mov dword ptr [ebp - 0x80], ebx 
0056f187  call edi 
0056f189  mov eax, dword ptr [ebp - 0x20] 
0056f18c  lea edx, [ebp - 0x80] 
0056f18f  lea ecx, [eax + 0x70] 
0056f192  mov dword ptr [ebp - 0x78], 8 
0056f199  mov dword ptr [ebp - 0x80], ebx 
0056f19c  call edi 
0056f19e  mov ecx, dword ptr [ebp - 0x20] 
0056f1a1  mov dword ptr [ebp - 0x78], 9 
0056f1a8  mov dword ptr [ebp - 0x80], ebx 
0056f1ab  lea edx, [ebp - 0x80] 
0056f1ae  add ecx, 0x80 
0056f1b4  call edi 
0056f1b6  mov edx, dword ptr [esi] 
0056f1b8  push esi 
0056f1b9  call dword ptr [edx + 0x378] 
0056f1bf  mov edi, dword ptr [0x5ea358] 
0056f1c5  push eax 
0056f1c6  lea eax, [ebp - 0x38] 
0056f1c9  push eax 
0056f1ca  call edi 
0056f1cc  lea edx, [ebp - 0x30] 
0056f1cf  mov ebx, eax 
0056f1d1  mov ecx, dword ptr [ebx] 
0056f1d3  push edx 
0056f1d4  push ebx 
0056f1d5  call dword ptr [ecx + 0x70] 
0056f1d8  test eax, eax 
0056f1da  jge 0x56f1eb 
0056f1dc  push 0x70 
0056f1de  push 0x40e0fc 
0056f1e3  push ebx 
0056f1e4  push eax 
0056f1e5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f1eb  mov eax, dword ptr [ebp - 0x30] 
0056f1ee  push eax 
0056f1ef  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056f1f5  call dword ptr [0x5ea384] __vbaFpR8
0056f1fb  fcomp qword ptr [0x401248] 
0056f201  fnstsw ax 
0056f203  test ah, 0x40 
0056f206  je 0x56f20f 
0056f208  mov ebx, 1 
0056f20d  jmp 0x56f211 
0056f20f  xor ebx, ebx 
0056f211  lea ecx, [ebp - 0x30] 
0056f214  call dword ptr [0x5ea510] __vbaFreeStr
0056f21a  lea ecx, [ebp - 0x38] 
0056f21d  call dword ptr [0x5ea514] __vbaFreeObj
0056f223  neg ebx 
0056f225  test bx, bx 
0056f228  je 0x56f4cc 
0056f22e  mov ecx, dword ptr [esi] 
0056f230  push esi 
0056f231  call dword ptr [ecx + 0x384] 
0056f237  push eax 
0056f238  lea edx, [ebp - 0x4c] 
0056f23b  push edx 
0056f23c  call edi 
0056f23e  push 0x40c928 
0056f243  push 0 
0056f245  push 4 
0056f247  mov dword ptr [ebp - 0xb0], eax 
0056f24d  mov eax, dword ptr [esi] 
0056f24f  push esi 
0056f250  call dword ptr [eax + 0x3cc] 
0056f256  push eax 
0056f257  lea ecx, [ebp - 0x38] 
0056f25a  push ecx 
0056f25b  call edi 
0056f25d  push eax 
0056f25e  lea edx, [ebp - 0x60] 
0056f261  push edx 
0056f262  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056f268  add esp, 0x10 
0056f26b  push eax 
0056f26c  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056f272  push eax 
0056f273  lea eax, [ebp - 0x3c] 
0056f276  push eax 
0056f277  call edi 
0056f279  mov ebx, eax 
0056f27b  lea edx, [ebp - 0x40] 
0056f27e  push edx 
0056f27f  lea eax, [ebp - 0x70] 
0056f282  push eax 
0056f283  mov dword ptr [ebp - 0x68], 0xb 
0056f28a  mov dword ptr [ebp - 0x70], 2 
0056f291  mov ecx, dword ptr [ebx] 
0056f293  push ebx 
0056f294  call dword ptr [ecx + 0x24] 
0056f297  test eax, eax 
0056f299  jge 0x56f2aa 
0056f29b  push 0x24 
0056f29d  push 0x40c928 
0056f2a2  push ebx 
0056f2a3  push eax 
0056f2a4  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f2aa  mov eax, dword ptr [ebp - 0x40] 
0056f2ad  mov ecx, dword ptr [eax] 
0056f2af  lea edx, [ebp - 0x44] 
0056f2b2  push edx 
0056f2b3  push eax 
0056f2b4  mov ebx, eax 
0056f2b6  call dword ptr [ecx + 0x34] 
0056f2b9  test eax, eax 
0056f2bb  jge 0x56f2cc 
0056f2bd  push 0x34 
0056f2bf  push 0x40c970 
0056f2c4  push ebx 
0056f2c5  push eax 
0056f2c6  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f2cc  mov eax, dword ptr [ebp - 0x44] 
0056f2cf  mov ecx, dword ptr [ebp - 0xb0] 
0056f2d5  push eax 
0056f2d6  lea edx, [ebp - 0x48] 
0056f2d9  mov dword ptr [ebp - 0x44], 0 
0056f2e0  mov ebx, dword ptr [ecx] 
0056f2e2  push edx 
0056f2e3  call edi 
0056f2e5  push eax 
0056f2e6  mov dword ptr [ebp - 0xdc], ebx 
0056f2ec  mov ebx, dword ptr [ebp - 0xb0] 
0056f2f2  mov eax, dword ptr [ebp - 0xdc] 
0056f2f8  push ebx 
0056f2f9  call dword ptr [eax + 0x5c] 
0056f2fc  test eax, eax 
0056f2fe  jge 0x56f30f 
0056f300  push 0x5c 
0056f302  push 0x40c980 
0056f307  push ebx 
0056f308  push eax 
0056f309  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f30f  lea ecx, [ebp - 0x4c] 
0056f312  push ecx 
0056f313  lea edx, [ebp - 0x48] 
0056f316  push edx 
0056f317  lea eax, [ebp - 0x40] 
0056f31a  push eax 
0056f31b  lea ecx, [ebp - 0x3c] 
0056f31e  push ecx 
0056f31f  lea edx, [ebp - 0x38] 
0056f322  push edx 
0056f323  push 5 
0056f325  call dword ptr [0x5ea300] __vbaFreeObjList
0056f32b  add esp, 0x18 
0056f32e  lea eax, [ebp - 0x70] 
0056f331  push eax 
0056f332  lea ecx, [ebp - 0x60] 
0056f335  push ecx 
0056f336  push 2 
0056f338  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056f33e  mov edx, dword ptr [esi] 
0056f340  add esp, 0xc 
0056f343  push esi 
0056f344  call dword ptr [edx + 0x378] 
0056f34a  push eax 
0056f34b  lea eax, [ebp - 0x38] 
0056f34e  push eax 
0056f34f  call edi 
0056f351  mov ebx, dword ptr [eax] 
0056f353  push 1 
0056f355  mov dword ptr [ebp - 0xa0], eax 
0056f35b  call dword ptr [0x5ea2b8] __vbaStrI2
0056f361  mov edx, eax 
0056f363  lea ecx, [ebp - 0x30] 
0056f366  call dword ptr [0x5ea4e8] __vbaStrMove
0056f36c  mov dword ptr [ebp - 0xe0], ebx 
0056f372  mov ebx, dword ptr [ebp - 0xa0] 
0056f378  mov ecx, dword ptr [ebp - 0xe0] 
0056f37e  push eax 
0056f37f  push ebx 
0056f380  call dword ptr [ecx + 0x74] 
0056f383  test eax, eax 
0056f385  jge 0x56f396 
0056f387  push 0x74 
0056f389  push 0x40e0fc 
0056f38e  push ebx 
0056f38f  push eax 
0056f390  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f396  lea ecx, [ebp - 0x30] 
0056f399  call dword ptr [0x5ea510] __vbaFreeStr
0056f39f  lea ecx, [ebp - 0x38] 
0056f3a2  call dword ptr [0x5ea514] __vbaFreeObj
0056f3a8  mov eax, dword ptr [0x5e07d4] 
0056f3ad  test eax, eax 
0056f3af  jne 0x56f3c1 
0056f3b1  push 0x5e07d4 
0056f3b6  push 0x4053c8 
0056f3bb  call dword ptr [0x5ea460] __vbaNew2
0056f3c1  mov ebx, dword ptr [0x5e07d4] 
0056f3c7  sub esp, 0x10 
0056f3ca  mov ecx, esp 
0056f3cc  mov eax, 0xa 
0056f3d1  mov dword ptr [ecx], eax 
0056f3d3  mov dword ptr [ebp - 0x80], eax 
0056f3d6  mov eax, dword ptr [ebp - 0x8c] 
0056f3dc  mov dword ptr [ecx + 4], eax 
0056f3df  mov eax, 0x80020004 
0056f3e4  mov dword ptr [ecx + 8], eax 
0056f3e7  mov eax, dword ptr [ebp - 0x84] 
0056f3ed  mov dword ptr [ecx + 0xc], eax 
0056f3f0  mov eax, dword ptr [ebp - 0x80] 
0056f3f3  sub esp, 0x10 
0056f3f6  mov ecx, esp 
0056f3f8  mov dword ptr [ecx], eax 
0056f3fa  mov eax, dword ptr [ebp - 0x7c] 
0056f3fd  mov dword ptr [ecx + 4], eax 
0056f400  mov dword ptr [ebp - 0x78], 0x80020004 
0056f407  mov eax, dword ptr [ebp - 0x78] 
0056f40a  mov edx, dword ptr [ebx] 
0056f40c  mov dword ptr [ecx + 8], eax 
0056f40f  mov eax, dword ptr [ebp - 0x74] 
0056f412  push ebx 
0056f413  mov dword ptr [ecx + 0xc], eax 
0056f416  call dword ptr [edx + 0x2b0] 
0056f41c  test eax, eax 
0056f41e  jge 0x56f432 
0056f420  push 0x2b0 
0056f425  push 0x40ecb4 
0056f42a  push ebx 
0056f42b  push eax 
0056f42c  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f432  mov eax, dword ptr [0x5e07d4] 
0056f437  test eax, eax 
0056f439  jne 0x56f44b 
0056f43b  push 0x5e07d4 
0056f440  push 0x4053c8 
0056f445  call dword ptr [0x5ea460] __vbaNew2
0056f44b  mov ebx, dword ptr [0x5e07d4] 
0056f451  mov ecx, dword ptr [ebx] 
0056f453  push -1 
0056f455  push ebx 
0056f456  call dword ptr [ecx + 0x94] 
0056f45c  test eax, eax 
0056f45e  jge 0x56f472 
0056f460  push 0x94 
0056f465  push 0x40ecb4 
0056f46a  push ebx 
0056f46b  push eax 
0056f46c  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f472  mov eax, dword ptr [0x5e05d8] 
0056f477  test eax, eax 
0056f479  jne 0x56f490 
0056f47b  push 0x5e05d8 
0056f480  push 0x403f60 
0056f485  call dword ptr [0x5ea460] __vbaNew2
0056f48b  mov eax, dword ptr [0x5e05d8] 
0056f490  mov edx, dword ptr [eax] 
0056f492  push eax 
0056f493  call dword ptr [edx + 0x304] 
0056f499  push eax 
0056f49a  lea eax, [ebp - 0x38] 
0056f49d  push eax 
0056f49e  call edi 
0056f4a0  mov ebx, eax 
0056f4a2  mov ecx, dword ptr [ebx] 
0056f4a4  push 0 
0056f4a6  push ebx 
0056f4a7  call dword ptr [ecx + 0x94] 
0056f4ad  test eax, eax 
0056f4af  jge 0x56f4c3 
0056f4b1  push 0x94 
0056f4b6  push 0x40d8e0 
0056f4bb  push ebx 
0056f4bc  push eax 
0056f4bd  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f4c3  lea ecx, [ebp - 0x38] 
0056f4c6  call dword ptr [0x5ea514] __vbaFreeObj
0056f4cc  mov edx, dword ptr [esi] 
0056f4ce  push esi 
0056f4cf  call dword ptr [edx + 0x378] 
0056f4d5  push eax 
0056f4d6  lea eax, [ebp - 0x38] 
0056f4d9  push eax 
0056f4da  call edi 
0056f4dc  lea edx, [ebp - 0x30] 
0056f4df  mov ebx, eax 
0056f4e1  mov ecx, dword ptr [ebx] 
0056f4e3  push edx 
0056f4e4  push ebx 
0056f4e5  call dword ptr [ecx + 0x70] 
0056f4e8  test eax, eax 
0056f4ea  jge 0x56f4fb 
0056f4ec  push 0x70 
0056f4ee  push 0x40e0fc 
0056f4f3  push ebx 
0056f4f4  push eax 
0056f4f5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f4fb  mov eax, dword ptr [ebp - 0x30] 
0056f4fe  push eax 
0056f4ff  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056f505  call dword ptr [0x5ea384] __vbaFpR8
0056f50b  fcomp qword ptr [0x401290] 
0056f511  fnstsw ax 
0056f513  test ah, 0x40 
0056f516  je 0x56f51f 
0056f518  mov ebx, 1 
0056f51d  jmp 0x56f521 
0056f51f  xor ebx, ebx 
0056f521  lea ecx, [ebp - 0x30] 
0056f524  call dword ptr [0x5ea510] __vbaFreeStr
0056f52a  lea ecx, [ebp - 0x38] 
0056f52d  call dword ptr [0x5ea514] __vbaFreeObj
0056f533  neg ebx 
0056f535  test bx, bx 
0056f538  je 0x56f806 
0056f53e  mov ecx, dword ptr [esi] 
0056f540  push esi 
0056f541  call dword ptr [ecx + 0x378] 
0056f547  push eax 
0056f548  lea edx, [ebp - 0x38] 
0056f54b  push edx 
0056f54c  call edi 
0056f54e  mov ebx, dword ptr [eax] 
0056f550  push 0 
0056f552  mov dword ptr [ebp - 0xa0], eax 
0056f558  call dword ptr [0x5ea2b8] __vbaStrI2
0056f55e  mov edx, eax 
0056f560  lea ecx, [ebp - 0x30] 
0056f563  call dword ptr [0x5ea4e8] __vbaStrMove
0056f569  push eax 
0056f56a  mov dword ptr [ebp - 0xe4], ebx 
0056f570  mov ebx, dword ptr [ebp - 0xa0] 
0056f576  mov eax, dword ptr [ebp - 0xe4] 
0056f57c  push ebx 
0056f57d  call dword ptr [eax + 0x74] 
0056f580  test eax, eax 
0056f582  jge 0x56f593 
0056f584  push 0x74 
0056f586  push 0x40e0fc 
0056f58b  push ebx 
0056f58c  push eax 
0056f58d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f593  lea ecx, [ebp - 0x30] 
0056f596  call dword ptr [0x5ea510] __vbaFreeStr
0056f59c  lea ecx, [ebp - 0x38] 
0056f59f  call dword ptr [0x5ea514] __vbaFreeObj
0056f5a5  mov ecx, dword ptr [esi] 
0056f5a7  push esi 
0056f5a8  call dword ptr [ecx + 0x390] 
0056f5ae  push eax 
0056f5af  lea edx, [ebp - 0x4c] 
0056f5b2  push edx 
0056f5b3  call edi 
0056f5b5  push 0x40c928 
0056f5ba  push 0 
0056f5bc  push 4 
0056f5be  mov dword ptr [ebp - 0xb0], eax 
0056f5c4  mov eax, dword ptr [esi] 
0056f5c6  push esi 
0056f5c7  call dword ptr [eax + 0x3cc] 
0056f5cd  push eax 
0056f5ce  lea ecx, [ebp - 0x38] 
0056f5d1  push ecx 
0056f5d2  call edi 
0056f5d4  push eax 
0056f5d5  lea edx, [ebp - 0x60] 
0056f5d8  push edx 
0056f5d9  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056f5df  add esp, 0x10 
0056f5e2  push eax 
0056f5e3  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056f5e9  push eax 
0056f5ea  lea eax, [ebp - 0x3c] 
0056f5ed  push eax 
0056f5ee  call edi 
0056f5f0  mov ebx, eax 
0056f5f2  lea edx, [ebp - 0x40] 
0056f5f5  push edx 
0056f5f6  lea eax, [ebp - 0x70] 
0056f5f9  push eax 
0056f5fa  mov dword ptr [ebp - 0x68], 1 
0056f601  mov dword ptr [ebp - 0x70], 2 
0056f608  mov ecx, dword ptr [ebx] 
0056f60a  push ebx 
0056f60b  call dword ptr [ecx + 0x24] 
0056f60e  test eax, eax 
0056f610  jge 0x56f621 
0056f612  push 0x24 
0056f614  push 0x40c928 
0056f619  push ebx 
0056f61a  push eax 
0056f61b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f621  mov eax, dword ptr [ebp - 0x40] 
0056f624  mov ecx, dword ptr [eax] 
0056f626  lea edx, [ebp - 0x44] 
0056f629  push edx 
0056f62a  push eax 
0056f62b  mov ebx, eax 
0056f62d  call dword ptr [ecx + 0x34] 
0056f630  test eax, eax 
0056f632  jge 0x56f643 
0056f634  push 0x34 
0056f636  push 0x40c970 
0056f63b  push ebx 
0056f63c  push eax 
0056f63d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f643  mov eax, dword ptr [ebp - 0x44] 
0056f646  mov ecx, dword ptr [ebp - 0xb0] 
0056f64c  push eax 
0056f64d  lea edx, [ebp - 0x48] 
0056f650  mov dword ptr [ebp - 0x44], 0 
0056f657  mov ebx, dword ptr [ecx] 
0056f659  push edx 
0056f65a  call edi 
0056f65c  push eax 
0056f65d  mov dword ptr [ebp - 0xe8], ebx 
0056f663  mov ebx, dword ptr [ebp - 0xb0] 
0056f669  mov eax, dword ptr [ebp - 0xe8] 
0056f66f  push ebx 
0056f670  call dword ptr [eax + 0x5c] 
0056f673  test eax, eax 
0056f675  jge 0x56f686 
0056f677  push 0x5c 
0056f679  push 0x40c980 
0056f67e  push ebx 
0056f67f  push eax 
0056f680  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f686  lea ecx, [ebp - 0x4c] 
0056f689  push ecx 
0056f68a  lea edx, [ebp - 0x48] 
0056f68d  push edx 
0056f68e  lea eax, [ebp - 0x40] 
0056f691  push eax 
0056f692  lea ecx, [ebp - 0x3c] 
0056f695  push ecx 
0056f696  lea edx, [ebp - 0x38] 
0056f699  push edx 
0056f69a  push 5 
0056f69c  call dword ptr [0x5ea300] __vbaFreeObjList
0056f6a2  add esp, 0x18 
0056f6a5  lea eax, [ebp - 0x70] 
0056f6a8  push eax 
0056f6a9  lea ecx, [ebp - 0x60] 
0056f6ac  push ecx 
0056f6ad  push 2 
0056f6af  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056f6b5  mov edx, dword ptr [esi] 
0056f6b7  add esp, 0xc 
0056f6ba  push esi 
0056f6bb  call dword ptr [edx + 0x384] 
0056f6c1  push eax 
0056f6c2  lea eax, [ebp - 0x4c] 
0056f6c5  push eax 
0056f6c6  call edi 
0056f6c8  mov ecx, dword ptr [esi] 
0056f6ca  push 0x40c928 
0056f6cf  push 0 
0056f6d1  push 4 
0056f6d3  push esi 
0056f6d4  mov dword ptr [ebp - 0xb0], eax 
0056f6da  call dword ptr [ecx + 0x3cc] 
0056f6e0  push eax 
0056f6e1  lea edx, [ebp - 0x38] 
0056f6e4  push edx 
0056f6e5  call edi 
0056f6e7  push eax 
0056f6e8  lea eax, [ebp - 0x60] 
0056f6eb  push eax 
0056f6ec  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056f6f2  add esp, 0x10 
0056f6f5  push eax 
0056f6f6  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056f6fc  push eax 
0056f6fd  lea ecx, [ebp - 0x3c] 
0056f700  push ecx 
0056f701  call edi 
0056f703  mov ebx, eax 
0056f705  lea eax, [ebp - 0x40] 
0056f708  push eax 
0056f709  lea ecx, [ebp - 0x70] 
0056f70c  push ecx 
0056f70d  mov dword ptr [ebp - 0x68], 0xa 
0056f714  mov dword ptr [ebp - 0x70], 2 
0056f71b  mov edx, dword ptr [ebx] 
0056f71d  push ebx 
0056f71e  call dword ptr [edx + 0x24] 
0056f721  test eax, eax 
0056f723  jge 0x56f734 
0056f725  push 0x24 
0056f727  push 0x40c928 
0056f72c  push ebx 
0056f72d  push eax 
0056f72e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f734  mov eax, dword ptr [ebp - 0x40] 
0056f737  mov edx, dword ptr [eax] 
0056f739  lea ecx, [ebp - 0x44] 
0056f73c  push ecx 
0056f73d  push eax 
0056f73e  mov ebx, eax 
0056f740  call dword ptr [edx + 0x34] 
0056f743  test eax, eax 
0056f745  jge 0x56f756 
0056f747  push 0x34 
0056f749  push 0x40c970 
0056f74e  push ebx 
0056f74f  push eax 
0056f750  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f756  mov eax, dword ptr [ebp - 0x44] 
0056f759  mov edx, dword ptr [ebp - 0xb0] 
0056f75f  push eax 
0056f760  lea eax, [ebp - 0x48] 
0056f763  mov dword ptr [ebp - 0x44], 0 
0056f76a  mov ebx, dword ptr [edx] 
0056f76c  push eax 
0056f76d  call edi 
0056f76f  mov dword ptr [ebp - 0xec], ebx 
0056f775  mov ebx, dword ptr [ebp - 0xb0] 
0056f77b  mov ecx, dword ptr [ebp - 0xec] 
0056f781  push eax 
0056f782  push ebx 
0056f783  call dword ptr [ecx + 0x5c] 
0056f786  test eax, eax 
0056f788  jge 0x56f799 
0056f78a  push 0x5c 
0056f78c  push 0x40c980 
0056f791  push ebx 
0056f792  push eax 
0056f793  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f799  lea edx, [ebp - 0x4c] 
0056f79c  push edx 
0056f79d  lea eax, [ebp - 0x48] 
0056f7a0  push eax 
0056f7a1  lea ecx, [ebp - 0x40] 
0056f7a4  push ecx 
0056f7a5  lea edx, [ebp - 0x3c] 
0056f7a8  push edx 
0056f7a9  lea eax, [ebp - 0x38] 
0056f7ac  push eax 
0056f7ad  push 5 
0056f7af  call dword ptr [0x5ea300] __vbaFreeObjList
0056f7b5  add esp, 0x18 
0056f7b8  lea ecx, [ebp - 0x70] 
0056f7bb  push ecx 
0056f7bc  lea edx, [ebp - 0x60] 
0056f7bf  push edx 
0056f7c0  push 2 
0056f7c2  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056f7c8  mov eax, dword ptr [esi] 
0056f7ca  add esp, 0xc 
0056f7cd  push esi 
0056f7ce  call dword ptr [eax + 0x378] 
0056f7d4  push eax 
0056f7d5  lea ecx, [ebp - 0x38] 
0056f7d8  push ecx 
0056f7d9  call edi 
0056f7db  mov esi, eax 
0056f7dd  mov edx, dword ptr [esi] 
0056f7df  push 0 
0056f7e1  push esi 
0056f7e2  call dword ptr [edx + 0x5c] 
0056f7e5  test eax, eax 
0056f7e7  jge 0x56f7f8 
0056f7e9  push 0x5c 
0056f7eb  push 0x40e0fc 
0056f7f0  push esi 
0056f7f1  push eax 
0056f7f2  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f7f8  lea ecx, [ebp - 0x38] 
0056f7fb  call dword ptr [0x5ea514] __vbaFreeObj
0056f801  jmp 0x56fa2d 
0056f806  mov eax, dword ptr [esi] 
0056f808  push esi 
0056f809  call dword ptr [eax + 0x378] 
0056f80f  push eax 
0056f810  lea ecx, [ebp - 0x38] 
0056f813  push ecx 
0056f814  call edi 
0056f816  mov ebx, eax 
0056f818  mov edx, dword ptr [ebx] 
0056f81a  lea eax, [ebp - 0x30] 
0056f81d  push eax 
0056f81e  push ebx 
0056f81f  call dword ptr [edx + 0x70] 
0056f822  test eax, eax 
0056f824  jge 0x56f835 
0056f826  push 0x70 
0056f828  push 0x40e0fc 
0056f82d  push ebx 
0056f82e  push eax 
0056f82f  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f835  mov ecx, dword ptr [ebp - 0x30] 
0056f838  push ecx 
0056f839  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056f83f  fstp qword ptr [ebp - 0x9c] 
0056f845  mov edx, dword ptr [esi] 
0056f847  push esi 
0056f848  call dword ptr [edx + 0x390] 
0056f84e  push eax 
0056f84f  lea eax, [ebp - 0x50] 
0056f852  push eax 
0056f853  call edi 
0056f855  mov ecx, dword ptr [esi] 
0056f857  push 0x40c928 
0056f85c  push 0 
0056f85e  push 4 
0056f860  push esi 
0056f861  mov dword ptr [ebp - 0xbc], eax 
0056f867  call dword ptr [ecx + 0x3cc] 
0056f86d  push eax 
0056f86e  lea edx, [ebp - 0x3c] 
0056f871  push edx 
0056f872  call edi 
0056f874  push eax 
0056f875  lea eax, [ebp - 0x60] 
0056f878  push eax 
0056f879  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056f87f  add esp, 0x10 
0056f882  push eax 
0056f883  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056f889  push eax 
0056f88a  lea ecx, [ebp - 0x40] 
0056f88d  push ecx 
0056f88e  call edi 
0056f890  fld qword ptr [ebp - 0x9c] 
0056f896  mov dword ptr [ebp - 0xac], eax 
0056f89c  call dword ptr [0x5ea4cc] __vbaFpI4
0056f8a2  mov ebx, eax 
0056f8a4  cmp ebx, 0xa 
0056f8a7  jb 0x56f8af 
0056f8a9  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
0056f8af  mov eax, dword ptr [ebp - 0xac] 
0056f8b5  mov edx, dword ptr [eax] 
0056f8b7  lea ecx, [ebp - 0x44] 
0056f8ba  push ecx 
0056f8bb  mov ecx, dword ptr [ebp - 0x20] 
0056f8be  shl ebx, 4 
0056f8c1  add ebx, ecx 
0056f8c3  push ebx 
0056f8c4  push eax 
0056f8c5  call dword ptr [edx + 0x24] 
0056f8c8  test eax, eax 
0056f8ca  jge 0x56f8e1 
0056f8cc  mov edx, dword ptr [ebp - 0xac] 
0056f8d2  push 0x24 
0056f8d4  push 0x40c928 
0056f8d9  push edx 
0056f8da  push eax 
0056f8db  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f8e1  mov eax, dword ptr [ebp - 0x44] 
0056f8e4  mov ecx, dword ptr [eax] 
0056f8e6  lea edx, [ebp - 0x48] 
0056f8e9  push edx 
0056f8ea  push eax 
0056f8eb  mov ebx, eax 
0056f8ed  call dword ptr [ecx + 0x34] 
0056f8f0  test eax, eax 
0056f8f2  jge 0x56f903 
0056f8f4  push 0x34 
0056f8f6  push 0x40c970 
0056f8fb  push ebx 
0056f8fc  push eax 
0056f8fd  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f903  mov eax, dword ptr [ebp - 0x48] 
0056f906  mov ecx, dword ptr [ebp - 0xbc] 
0056f90c  push eax 
0056f90d  lea edx, [ebp - 0x4c] 
0056f910  mov dword ptr [ebp - 0x48], 0 
0056f917  mov ebx, dword ptr [ecx] 
0056f919  push edx 
0056f91a  call edi 
0056f91c  push eax 
0056f91d  mov dword ptr [ebp - 0xf0], ebx 
0056f923  mov ebx, dword ptr [ebp - 0xbc] 
0056f929  mov eax, dword ptr [ebp - 0xf0] 
0056f92f  push ebx 
0056f930  call dword ptr [eax + 0x5c] 
0056f933  test eax, eax 
0056f935  jge 0x56f946 
0056f937  push 0x5c 
0056f939  push 0x40c980 
0056f93e  push ebx 
0056f93f  push eax 
0056f940  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f946  lea ecx, [ebp - 0x30] 
0056f949  call dword ptr [0x5ea510] __vbaFreeStr
0056f94f  lea ecx, [ebp - 0x50] 
0056f952  push ecx 
0056f953  lea edx, [ebp - 0x4c] 
0056f956  push edx 
0056f957  lea eax, [ebp - 0x44] 
0056f95a  push eax 
0056f95b  lea ecx, [ebp - 0x40] 
0056f95e  push ecx 
0056f95f  lea edx, [ebp - 0x3c] 
0056f962  push edx 
0056f963  lea eax, [ebp - 0x38] 
0056f966  push eax 
0056f967  push 6 
0056f969  call dword ptr [0x5ea300] __vbaFreeObjList
0056f96f  add esp, 0x1c 
0056f972  lea ecx, [ebp - 0x60] 
0056f975  call dword ptr [0x5ea2d8] __vbaFreeVar
0056f97b  mov ecx, dword ptr [esi] 
0056f97d  push esi 
0056f97e  call dword ptr [ecx + 0x378] 
0056f984  push eax 
0056f985  lea edx, [ebp - 0x3c] 
0056f988  push edx 
0056f989  call edi 
0056f98b  mov ebx, eax 
0056f98d  mov eax, dword ptr [esi] 
0056f98f  push esi 
0056f990  call dword ptr [eax + 0x378] 
0056f996  push eax 
0056f997  lea ecx, [ebp - 0x38] 
0056f99a  push ecx 
0056f99b  call edi 
0056f99d  mov esi, eax 
0056f99f  mov edx, dword ptr [esi] 
0056f9a1  lea eax, [ebp - 0x30] 
0056f9a4  push eax 
0056f9a5  push esi 
0056f9a6  call dword ptr [edx + 0x70] 
0056f9a9  test eax, eax 
0056f9ab  jge 0x56f9bc 
0056f9ad  push 0x70 
0056f9af  push 0x40e0fc 
0056f9b4  push esi 
0056f9b5  push eax 
0056f9b6  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f9bc  mov ecx, dword ptr [ebp - 0x30] 
0056f9bf  mov esi, dword ptr [ebx] 
0056f9c1  push ecx 
0056f9c2  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056f9c8  fsub qword ptr [0x401258] 
0056f9ce  sub esp, 8 
0056f9d1  fnstsw ax 
0056f9d3  test al, 0xd 
0056f9d5  jne 0x56fac2 
0056f9db  fstp qword ptr [esp] 
0056f9de  call dword ptr [0x5ea3ec] __vbaStrR8
0056f9e4  mov edx, eax 
0056f9e6  lea ecx, [ebp - 0x34] 
0056f9e9  call dword ptr [0x5ea4e8] __vbaStrMove
0056f9ef  push eax 
0056f9f0  push ebx 
0056f9f1  call dword ptr [esi + 0x74] 
0056f9f4  test eax, eax 
0056f9f6  jge 0x56fa07 
0056f9f8  push 0x74 
0056f9fa  push 0x40e0fc 
0056f9ff  push ebx 
0056fa00  push eax 
0056fa01  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056fa07  lea edx, [ebp - 0x34] 
0056fa0a  push edx 
0056fa0b  lea eax, [ebp - 0x30] 
0056fa0e  push eax 
0056fa0f  push 2 
0056fa11  call dword ptr [0x5ea484] __vbaFreeStrList
0056fa17  add esp, 0xc 
0056fa1a  lea ecx, [ebp - 0x3c] 
0056fa1d  push ecx 
0056fa1e  lea edx, [ebp - 0x38] 
0056fa21  push edx 
0056fa22  push 2 
0056fa24  call dword ptr [0x5ea300] __vbaFreeObjList
0056fa2a  add esp, 0xc 
0056fa2d  mov dword ptr [ebp - 4], 0 
0056fa34  wait  
0056fa35  push 0x56faa3 
0056fa3a  jmp 0x56fa8a 
0056fa3c  lea eax, [ebp - 0x34] 
0056fa3f  push eax 
0056fa40  lea ecx, [ebp - 0x30] 
0056fa43  push ecx 
0056fa44  push 2 
0056fa46  call dword ptr [0x5ea484] __vbaFreeStrList
0056fa4c  add esp, 0xc 
0056fa4f  lea edx, [ebp - 0x50] 
0056fa52  push edx 
0056fa53  lea eax, [ebp - 0x4c] 
0056fa56  push eax 
0056fa57  lea ecx, [ebp - 0x48] 
0056fa5a  push ecx 
0056fa5b  lea edx, [ebp - 0x44] 
0056fa5e  push edx 
0056fa5f  lea eax, [ebp - 0x40] 
0056fa62  push eax 
0056fa63  lea ecx, [ebp - 0x3c] 
0056fa66  push ecx 
0056fa67  lea edx, [ebp - 0x38] 
0056fa6a  push edx 
0056fa6b  push 7 
0056fa6d  call dword ptr [0x5ea300] __vbaFreeObjList
0056fa73  add esp, 0x20 
0056fa76  lea eax, [ebp - 0x70] 
0056fa79  push eax 
0056fa7a  lea ecx, [ebp - 0x60] 
0056fa7d  push ecx 
0056fa7e  push 2 
0056fa80  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056fa86  add esp, 0xc 
0056fa89  ret  
0056fa8a  lea eax, [ebp - 0x94] 
0056fa90  push eax 
0056fa91  lea edx, [ebp - 0x2c] 
0056fa94  push 0 
0056fa96  mov dword ptr [ebp - 0x94], edx 
0056fa9c  call dword ptr [0x5ea330] __vbaAryDestruct
0056faa2  ret  
0056faa3  mov eax, dword ptr [ebp + 8] 
0056faa6  mov ecx, dword ptr [eax] 
0056faa8  push eax 
0056faa9  call dword ptr [ecx + 8] 
0056faac  mov ecx, dword ptr [ebp - 0x14] 
0056faaf  mov eax, dword ptr [ebp - 4] 
0056fab2  pop edi 
0056fab3  pop esi 
0056fab4  mov dword ptr fs:[0], ecx 
0056fabb  pop ebx 
0056fabc  mov esp, ebp 
0056fabe  pop ebp 
0056fabf  ret 4 
0056fac2  jmp 0x40237c 
0056fac7  nop  
0056fac8  nop  
0056fac9  nop  
0056faca  nop  
0056facb  nop  
0056facc  nop  
0056facd  nop  
0056face  nop  
0056facf  nop  
