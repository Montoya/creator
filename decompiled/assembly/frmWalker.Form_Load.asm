0059e170  push ebp 
0059e171  mov ebp, esp 
0059e173  sub esp, 0xc 
0059e176  push 0x402376 
0059e17b  mov eax, dword ptr fs:[0] 
0059e181  push eax 
0059e182  mov dword ptr fs:[0], esp 
0059e189  sub esp, 0x314 
0059e18f  push ebx 
0059e190  push esi 
0059e191  mov esi, dword ptr [ebp + 8] 
0059e194  push edi 
0059e195  mov eax, esi 
0059e197  and esi, 0xfffffffe 
0059e19a  mov ecx, dword ptr [esi] 
0059e19c  mov dword ptr [ebp - 0xc], esp 
0059e19f  and eax, 1 
0059e1a2  mov dword ptr [ebp - 8], 0x401c68 
0059e1a9  push esi 
0059e1aa  mov dword ptr [ebp - 4], eax 
0059e1ad  mov dword ptr [ebp + 8], esi 
0059e1b0  call dword ptr [ecx + 4] 
0059e1b3  mov ecx, dword ptr [0x5e0088] 
0059e1b9  xor ebx, ebx 
0059e1bb  xor eax, eax 
0059e1bd  xor edi, edi 
0059e1bf  cmp cx, 0x400 
0059e1c4  mov dword ptr [ebp - 0x1c], ebx 
0059e1c7  mov dword ptr [ebp - 0x24], ebx 
0059e1ca  mov dword ptr [ebp - 0x34], ebx 
0059e1cd  mov dword ptr [ebp - 0x44], ebx 
0059e1d0  mov dword ptr [ebp - 0x58], ebx 
0059e1d3  mov dword ptr [ebp - 0x68], ebx 
0059e1d6  mov dword ptr [ebp - 0x6c], ebx 
0059e1d9  mov dword ptr [ebp - 0x70], ebx 
0059e1dc  mov dword ptr [ebp - 0x74], ebx 
0059e1df  mov dword ptr [ebp - 0x78], ebx 
0059e1e2  mov dword ptr [ebp - 0x7c], ebx 
0059e1e5  mov dword ptr [ebp - 0x80], ebx 
0059e1e8  mov dword ptr [ebp - 0x84], ebx 
0059e1ee  mov dword ptr [ebp - 0x88], ebx 
0059e1f4  mov dword ptr [ebp - 0x8c], ebx 
0059e1fa  mov dword ptr [ebp - 0x90], ebx 
0059e200  mov dword ptr [ebp - 0x94], ebx 
0059e206  mov dword ptr [ebp - 0xa4], ebx 
0059e20c  mov dword ptr [ebp - 0xb4], ebx 
0059e212  mov dword ptr [ebp - 0xc4], ebx 
0059e218  mov dword ptr [ebp - 0xd4], ebx 
0059e21e  mov dword ptr [ebp - 0xe4], ebx 
0059e224  mov dword ptr [ebp - 0xf4], ebx 
0059e22a  mov dword ptr [ebp - 0x104], ebx 
0059e230  mov dword ptr [ebp - 0x114], ebx 
0059e236  mov dword ptr [ebp - 0x118], ebx 
0059e23c  mov dword ptr [ebp - 0x148], ebx 
0059e242  mov dword ptr [ebp - 0x158], ebx 
0059e248  mov dword ptr [ebp - 0x168], ebx 
0059e24e  mov dword ptr [ebp - 0x178], ebx 
0059e254  jl 0x59e527 
0059e25a  lea edi, [ebp - 0x118] 
0059e260  push edi 
0059e261  sub esp, 0x10 
0059e264  mov ecx, 3 
0059e269  mov dword ptr [ebp - 0xec], ecx 
0059e26f  mov dword ptr [ebp - 0xf4], ecx 
0059e275  mov dword ptr [ebp - 0x104], ecx 
0059e27b  mov edi, esp 
0059e27d  mov dword ptr [edi], ecx 
0059e27f  mov ecx, dword ptr [ebp - 0x100] 
0059e285  mov dword ptr [edi + 4], ecx 
0059e288  mov eax, 1 
0059e28d  mov dword ptr [edi + 8], eax 
0059e290  mov dword ptr [ebp - 0xfc], eax 
0059e296  mov eax, dword ptr [ebp - 0xf8] 
0059e29c  mov dword ptr [edi + 0xc], eax 
0059e29f  mov eax, dword ptr [ebp - 0xf4] 
0059e2a5  sub esp, 0x10 
0059e2a8  mov edx, dword ptr [esi] 
0059e2aa  mov ecx, esp 
0059e2ac  mov dword ptr [ecx], eax 
0059e2ae  mov eax, dword ptr [ebp - 0xf0] 
0059e2b4  mov dword ptr [ecx + 4], eax 
0059e2b7  mov eax, dword ptr [ebp - 0xec] 
0059e2bd  mov dword ptr [ecx + 8], eax 
0059e2c0  mov eax, dword ptr [ebp - 0xe8] 
0059e2c6  mov dword ptr [ecx + 0xc], eax 
0059e2c9  mov ecx, dword ptr [0x5e01b0] 
0059e2cf  add ecx, 0xb4 
0059e2d5  jo 0x5a28db 
0059e2db  mov dword ptr [ebp - 0x1f4], ecx 
0059e2e1  fild dword ptr [ebp - 0x1f4] 
0059e2e7  fstp dword ptr [ebp - 0x1f8] 
0059e2ed  mov eax, dword ptr [ebp - 0x1f8] 
0059e2f3  push eax 
0059e2f4  push esi 
0059e2f5  call dword ptr [edx + 0x2e0] 
0059e2fb  cmp eax, ebx 
0059e2fd  jge 0x59e311 
0059e2ff  push 0x2e0 
0059e304  push 0x411050 
0059e309  push esi 
0059e30a  push eax 
0059e30b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059e311  fld dword ptr [ebp - 0x118] 
0059e317  call dword ptr [0x5ea4c0] __vbaFpI2
0059e31d  lea edx, [ebp - 0x118] 
0059e323  push edx 
0059e324  sub esp, 0x10 
0059e327  mov edi, dword ptr [esi] 
0059e329  mov edx, esp 
0059e32b  mov ecx, 3 
0059e330  mov dword ptr [edx], ecx 
0059e332  mov dword ptr [ebp - 0xfc], ecx 
0059e338  mov dword ptr [ebp - 0x104], ecx 
0059e33e  mov dword ptr [ebp - 0x114], ecx 
0059e344  mov ecx, dword ptr [ebp - 0x110] 
0059e34a  mov dword ptr [edx + 4], ecx 
0059e34d  mov dword ptr [ebp - 0x1c], eax 
0059e350  mov eax, 1 
0059e355  mov dword ptr [edx + 8], eax 
0059e358  mov dword ptr [ebp - 0x10c], eax 
0059e35e  mov eax, dword ptr [ebp - 0x108] 
0059e364  mov dword ptr [edx + 0xc], eax 
0059e367  mov edx, dword ptr [ebp - 0x104] 
0059e36d  mov eax, dword ptr [ebp - 0x100] 
0059e373  sub esp, 0x10 
0059e376  mov ecx, esp 
0059e378  mov dword ptr [ecx], edx 
0059e37a  mov edx, dword ptr [ebp - 0xfc] 
0059e380  mov dword ptr [ecx + 4], eax 
0059e383  mov eax, dword ptr [ebp - 0xf8] 
0059e389  mov dword ptr [ecx + 8], edx 
0059e38c  mov dword ptr [ecx + 0xc], eax 
0059e38f  lea ecx, [ebp - 0xf4] 
0059e395  push ecx 
0059e396  push 0x5e01a0 
0059e39b  lea edx, [ebp - 0xa4] 
0059e3a1  push edx 
0059e3a2  mov dword ptr [ebp - 0xec], ebx 
0059e3a8  mov dword ptr [ebp - 0xf4], 2 
0059e3b2  call dword ptr [0x5ea4b0] __vbaVarAdd
0059e3b8  push eax 
0059e3b9  call dword ptr [0x5ea3e0] __vbaR4Var
0059e3bf  push ecx 
0059e3c0  fstp dword ptr [esp] 
0059e3c3  push esi 
0059e3c4  call dword ptr [edi + 0x2dc] 
0059e3ca  cmp eax, ebx 
0059e3cc  jge 0x59e3e0 
0059e3ce  push 0x2dc 
0059e3d3  push 0x411050 
0059e3d8  push esi 
0059e3d9  push eax 
0059e3da  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059e3e0  fld dword ptr [ebp - 0x118] 
0059e3e6  call dword ptr [0x5ea4c0] __vbaFpI2
0059e3ec  lea ecx, [ebp - 0xa4] 
0059e3f2  mov dword ptr [ebp - 0x24], eax 
0059e3f5  call dword ptr [0x5ea2d8] __vbaFreeVar
0059e3fb  mov edx, dword ptr [esi] 
0059e3fd  lea edi, [ebp - 0x118] 
0059e403  push edi 
0059e404  sub esp, 0x10 
0059e407  mov ecx, 3 
0059e40c  mov dword ptr [ebp - 0xec], ecx 
0059e412  mov dword ptr [ebp - 0xf4], ecx 
0059e418  mov edi, esp 
0059e41a  mov dword ptr [edi], ecx 
0059e41c  mov dword ptr [ebp - 0x104], ecx 
0059e422  mov ecx, dword ptr [ebp - 0x100] 
0059e428  mov dword ptr [edi + 4], ecx 
0059e42b  mov eax, 1 
0059e430  mov dword ptr [edi + 8], eax 
0059e433  mov dword ptr [ebp - 0xfc], eax 
0059e439  mov eax, dword ptr [ebp - 0xf8] 
0059e43f  mov dword ptr [edi + 0xc], eax 
0059e442  mov eax, dword ptr [ebp - 0xf4] 
0059e448  sub esp, 0x10 
0059e44b  mov ecx, esp 
0059e44d  mov dword ptr [ecx], eax 
0059e44f  mov eax, dword ptr [ebp - 0xf0] 
0059e455  mov dword ptr [ecx + 4], eax 
0059e458  mov eax, dword ptr [ebp - 0xec] 
0059e45e  mov dword ptr [ecx + 8], eax 
0059e461  mov eax, dword ptr [ebp - 0xe8] 
0059e467  push 0x43af0000 
0059e46c  push esi 
0059e46d  mov dword ptr [ecx + 0xc], eax 
0059e470  call dword ptr [edx + 0x2dc] 
0059e476  cmp eax, ebx 
0059e478  jge 0x59e48c 
0059e47a  push 0x2dc 
0059e47f  push 0x411050 
0059e484  push esi 
0059e485  push eax 
0059e486  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059e48c  fld dword ptr [ebp - 0x118] 
0059e492  call dword ptr [0x5ea4c0] __vbaFpI2
0059e498  mov ecx, dword ptr [esi] 
0059e49a  lea edx, [ebp - 0x118] 
0059e4a0  push edx 
0059e4a1  sub esp, 0x10 
0059e4a4  mov edx, esp 
0059e4a6  mov edi, eax 
0059e4a8  mov eax, 3 
0059e4ad  mov dword ptr [edx], eax 
0059e4af  mov dword ptr [ebp - 0x104], eax 
0059e4b5  mov dword ptr [ebp - 0xec], eax 
0059e4bb  mov dword ptr [ebp - 0xf4], eax 
0059e4c1  mov eax, dword ptr [ebp - 0x100] 
0059e4c7  mov dword ptr [edx + 4], eax 
0059e4ca  mov dword ptr [ebp - 0xfc], 1 
0059e4d4  mov eax, dword ptr [ebp - 0xfc] 
0059e4da  mov dword ptr [edx + 8], eax 
0059e4dd  mov eax, dword ptr [ebp - 0xf8] 
0059e4e3  mov dword ptr [edx + 0xc], eax 
0059e4e6  mov eax, dword ptr [ebp - 0xf4] 
0059e4ec  sub esp, 0x10 
0059e4ef  mov edx, esp 
0059e4f1  mov dword ptr [edx], eax 
0059e4f3  mov eax, dword ptr [ebp - 0xf0] 
0059e4f9  mov dword ptr [edx + 4], eax 
0059e4fc  mov eax, dword ptr [ebp - 0xec] 
0059e502  mov dword ptr [edx + 8], eax 
0059e505  mov eax, dword ptr [ebp - 0xe8] 
0059e50b  push 0x43e58000 
0059e510  push esi 
0059e511  mov dword ptr [edx + 0xc], eax 
0059e514  call dword ptr [ecx + 0x2e0] 
0059e51a  cmp eax, ebx 
0059e51c  jge 0x59e808 
0059e522  jmp 0x59e7f6 
0059e527  cmp cx, 0x320 
0059e52c  jne 0x59e814 
0059e532  lea edi, [ebp - 0x118] 
0059e538  push edi 
0059e539  sub esp, 0x10 
0059e53c  mov ecx, 3 
0059e541  mov dword ptr [ebp - 0xec], ecx 
0059e547  mov dword ptr [ebp - 0xf4], ecx 
0059e54d  mov dword ptr [ebp - 0x104], ecx 
0059e553  mov edi, esp 
0059e555  mov dword ptr [edi], ecx 
0059e557  mov ecx, dword ptr [ebp - 0x100] 
0059e55d  mov dword ptr [edi + 4], ecx 
0059e560  mov eax, 1 
0059e565  mov dword ptr [edi + 8], eax 
0059e568  mov dword ptr [ebp - 0xfc], eax 
0059e56e  mov eax, dword ptr [ebp - 0xf8] 
0059e574  mov dword ptr [edi + 0xc], eax 
0059e577  mov eax, dword ptr [ebp - 0xf4] 
0059e57d  sub esp, 0x10 
0059e580  mov edx, dword ptr [esi] 
0059e582  mov ecx, esp 
0059e584  mov dword ptr [ecx], eax 
0059e586  mov eax, dword ptr [ebp - 0xf0] 
0059e58c  mov dword ptr [ecx + 4], eax 
0059e58f  mov eax, dword ptr [ebp - 0xec] 
0059e595  mov dword ptr [ecx + 8], eax 
0059e598  mov eax, dword ptr [ebp - 0xe8] 
0059e59e  mov dword ptr [ecx + 0xc], eax 
0059e5a1  mov ecx, dword ptr [0x5e01b0] 
0059e5a7  add ecx, 0x8c 
0059e5ad  jo 0x5a28db 
0059e5b3  mov dword ptr [ebp - 0x1fc], ecx 
0059e5b9  fild dword ptr [ebp - 0x1fc] 
0059e5bf  fstp dword ptr [ebp - 0x200] 
0059e5c5  mov eax, dword ptr [ebp - 0x200] 
0059e5cb  push eax 
0059e5cc  push esi 
0059e5cd  call dword ptr [edx + 0x2e0] 
0059e5d3  cmp eax, ebx 
0059e5d5  jge 0x59e5e9 
0059e5d7  push 0x2e0 
0059e5dc  push 0x411050 
0059e5e1  push esi 
0059e5e2  push eax 
0059e5e3  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059e5e9  fld dword ptr [ebp - 0x118] 
0059e5ef  call dword ptr [0x5ea4c0] __vbaFpI2
0059e5f5  lea edx, [ebp - 0x118] 
0059e5fb  push edx 
0059e5fc  sub esp, 0x10 
0059e5ff  mov edi, dword ptr [esi] 
0059e601  mov edx, esp 
0059e603  mov ecx, 3 
0059e608  mov dword ptr [edx], ecx 
0059e60a  mov dword ptr [ebp - 0xfc], ecx 
0059e610  mov dword ptr [ebp - 0x104], ecx 
0059e616  mov dword ptr [ebp - 0x114], ecx 
0059e61c  mov ecx, dword ptr [ebp - 0x110] 
0059e622  mov dword ptr [edx + 4], ecx 
0059e625  mov dword ptr [ebp - 0x1c], eax 
0059e628  mov eax, 1 
0059e62d  mov dword ptr [edx + 8], eax 
0059e630  mov dword ptr [ebp - 0x10c], eax 
0059e636  mov eax, dword ptr [ebp - 0x108] 
0059e63c  mov dword ptr [edx + 0xc], eax 
0059e63f  mov edx, dword ptr [ebp - 0x104] 
0059e645  mov eax, dword ptr [ebp - 0x100] 
0059e64b  sub esp, 0x10 
0059e64e  mov ecx, esp 
0059e650  mov dword ptr [ecx], edx 
0059e652  mov edx, dword ptr [ebp - 0xfc] 
0059e658  mov dword ptr [ecx + 4], eax 
0059e65b  mov eax, dword ptr [ebp - 0xf8] 
0059e661  mov dword ptr [ecx + 8], edx 
0059e664  mov dword ptr [ecx + 0xc], eax 
0059e667  lea ecx, [ebp - 0xf4] 
0059e66d  push ecx 
0059e66e  push 0x5e01a0 
0059e673  lea edx, [ebp - 0xa4] 
0059e679  push edx 
0059e67a  mov dword ptr [ebp - 0xec], ebx 
0059e680  mov dword ptr [ebp - 0xf4], 2 
0059e68a  call dword ptr [0x5ea4b0] __vbaVarAdd
0059e690  push eax 
0059e691  call dword ptr [0x5ea3e0] __vbaR4Var
0059e697  push ecx 
0059e698  fstp dword ptr [esp] 
0059e69b  push esi 
0059e69c  call dword ptr [edi + 0x2dc] 
0059e6a2  cmp eax, ebx 
0059e6a4  jge 0x59e6b8 
0059e6a6  push 0x2dc 
0059e6ab  push 0x411050 
0059e6b0  push esi 
0059e6b1  push eax 
0059e6b2  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059e6b8  fld dword ptr [ebp - 0x118] 
0059e6be  call dword ptr [0x5ea4c0] __vbaFpI2
0059e6c4  lea ecx, [ebp - 0xa4] 
0059e6ca  mov dword ptr [ebp - 0x24], eax 
0059e6cd  call dword ptr [0x5ea2d8] __vbaFreeVar
0059e6d3  mov edx, dword ptr [esi] 
0059e6d5  lea edi, [ebp - 0x118] 
0059e6db  push edi 
0059e6dc  sub esp, 0x10 
0059e6df  mov ecx, 3 
0059e6e4  mov dword ptr [ebp - 0xec], ecx 
0059e6ea  mov dword ptr [ebp - 0xf4], ecx 
0059e6f0  mov edi, esp 
0059e6f2  mov dword ptr [edi], ecx 
0059e6f4  mov dword ptr [ebp - 0x104], ecx 
0059e6fa  mov ecx, dword ptr [ebp - 0x100] 
0059e700  mov dword ptr [edi + 4], ecx 
0059e703  mov eax, 1 
0059e708  mov dword ptr [edi + 8], eax 
0059e70b  mov dword ptr [ebp - 0xfc], eax 
0059e711  mov eax, dword ptr [ebp - 0xf8] 
0059e717  mov dword ptr [edi + 0xc], eax 
0059e71a  mov eax, dword ptr [ebp - 0xf4] 
0059e720  sub esp, 0x10 
0059e723  mov ecx, esp 
0059e725  mov dword ptr [ecx], eax 
0059e727  mov eax, dword ptr [ebp - 0xf0] 
0059e72d  mov dword ptr [ecx + 4], eax 
0059e730  mov eax, dword ptr [ebp - 0xec] 
0059e736  mov dword ptr [ecx + 8], eax 
0059e739  mov eax, dword ptr [ebp - 0xe8] 
0059e73f  push 0x43888000 
0059e744  push esi 
0059e745  mov dword ptr [ecx + 0xc], eax 
0059e748  call dword ptr [edx + 0x2dc] 
0059e74e  cmp eax, ebx 
0059e750  jge 0x59e764 
0059e752  push 0x2dc 
0059e757  push 0x411050 
0059e75c  push esi 
0059e75d  push eax 
0059e75e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059e764  fld dword ptr [ebp - 0x118] 
0059e76a  call dword ptr [0x5ea4c0] __vbaFpI2
0059e770  mov ecx, dword ptr [esi] 
0059e772  lea edx, [ebp - 0x118] 
0059e778  push edx 
0059e779  sub esp, 0x10 
0059e77c  mov edx, esp 
0059e77e  mov edi, eax 
0059e780  mov eax, 3 
0059e785  mov dword ptr [edx], eax 
0059e787  mov dword ptr [ebp - 0x104], eax 
0059e78d  mov dword ptr [ebp - 0xec], eax 
0059e793  mov dword ptr [ebp - 0xf4], eax 
0059e799  mov eax, dword ptr [ebp - 0x100] 
0059e79f  mov dword ptr [edx + 4], eax 
0059e7a2  mov dword ptr [ebp - 0xfc], 1 
0059e7ac  mov eax, dword ptr [ebp - 0xfc] 
0059e7b2  mov dword ptr [edx + 8], eax 
0059e7b5  mov eax, dword ptr [ebp - 0xf8] 
0059e7bb  mov dword ptr [edx + 0xc], eax 
0059e7be  mov eax, dword ptr [ebp - 0xf4] 
0059e7c4  sub esp, 0x10 
0059e7c7  mov edx, esp 
0059e7c9  mov dword ptr [edx], eax 
0059e7cb  mov eax, dword ptr [ebp - 0xf0] 
0059e7d1  mov dword ptr [edx + 4], eax 
0059e7d4  mov eax, dword ptr [ebp - 0xec] 
0059e7da  mov dword ptr [edx + 8], eax 
0059e7dd  mov eax, dword ptr [ebp - 0xe8] 
0059e7e3  push 0x43b38000 
0059e7e8  push esi 
0059e7e9  mov dword ptr [edx + 0xc], eax 
0059e7ec  call dword ptr [ecx + 0x2e0] 
0059e7f2  cmp eax, ebx 
0059e7f4  jge 0x59e808 
0059e7f6  push 0x2e0 
0059e7fb  push 0x411050 
0059e800  push esi 
0059e801  push eax 
0059e802  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059e808  fld dword ptr [ebp - 0x118] 
0059e80e  call dword ptr [0x5ea4c0] __vbaFpI2
0059e814  mov word ptr [ebp - 0x10c], ax 
0059e81b  sub esp, 0x10 
0059e81e  mov ecx, 2 
0059e823  mov eax, ecx 
0059e825  mov dword ptr [ebp - 0x114], eax 
0059e82b  mov word ptr [ebp - 0xfc], di 
0059e832  mov dx, word ptr [ebp - 0x1c] 
0059e836  mov edi, esp 
0059e838  mov dword ptr [edi], eax 
0059e83a  mov eax, dword ptr [ebp - 0x110] 
0059e840  mov dword ptr [edi + 4], eax 
0059e843  mov eax, dword ptr [ebp - 0x10c] 
0059e849  mov dword ptr [edi + 8], eax 
0059e84c  mov eax, dword ptr [ebp - 0x108] 
0059e852  mov dword ptr [edi + 0xc], eax 
0059e855  mov dword ptr [ebp - 0x104], ecx 
0059e85b  mov dword ptr [ebp - 0xf4], ecx 
0059e861  sub esp, 0x10 
0059e864  mov eax, esp 
0059e866  mov dword ptr [eax], ecx 
0059e868  mov ecx, dword ptr [ebp - 0x100] 
0059e86e  mov dword ptr [eax + 4], ecx 
0059e871  mov ecx, dword ptr [ebp - 0xfc] 
0059e877  mov dword ptr [eax + 8], ecx 
0059e87a  mov ecx, dword ptr [ebp - 0xf8] 
0059e880  mov dword ptr [eax + 0xc], ecx 
0059e883  mov ecx, dword ptr [ebp - 0xf4] 
0059e889  sub esp, 0x10 
0059e88c  mov eax, esp 
0059e88e  mov dword ptr [eax], ecx 
0059e890  mov ecx, dword ptr [ebp - 0xf0] 
0059e896  mov dword ptr [eax + 4], ecx 
0059e899  mov word ptr [ebp - 0xec], dx 
0059e8a0  mov ecx, dword ptr [ebp - 0xec] 
0059e8a6  mov edx, dword ptr [esi] 
0059e8a8  mov dword ptr [eax + 8], ecx 
0059e8ab  mov ecx, dword ptr [ebp - 0xe8] 
0059e8b1  mov dword ptr [eax + 0xc], ecx 
0059e8b4  movsx eax, word ptr [ebp - 0x24] 
0059e8b8  mov dword ptr [ebp - 0x204], eax 
0059e8be  fild dword ptr [ebp - 0x204] 
0059e8c4  fstp dword ptr [ebp - 0x208] 
0059e8ca  mov ecx, dword ptr [ebp - 0x208] 
0059e8d0  push ecx 
0059e8d1  push esi 
0059e8d2  call dword ptr [edx + 0x2a4] 
0059e8d8  cmp eax, ebx 
0059e8da  jge 0x59e8ee 
0059e8dc  push 0x2a4 
0059e8e1  push 0x411050 
0059e8e6  push esi 
0059e8e7  push eax 
0059e8e8  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059e8ee  push 0x40c8f8 
0059e8f3  push esi 
0059e8f4  call dword ptr [0x5ea4ec] __vbaCastObj
0059e8fa  mov edi, dword ptr [0x5ea358] 
0059e900  push eax 
0059e901  lea edx, [ebp - 0x7c] 
0059e904  push edx 
0059e905  call edi 
0059e907  lea eax, [ebp - 0x7c] 
0059e90a  push eax 
0059e90b  lea ecx, [ebp - 0xa4] 
0059e911  push ecx 
0059e912  call 0x5acab0 
0059e917  lea ecx, [ebp - 0x7c] 
0059e91a  call dword ptr [0x5ea514] __vbaFreeObj
0059e920  lea ecx, [ebp - 0xa4] 
0059e926  call dword ptr [0x5ea2d8] __vbaFreeVar
0059e92c  mov edx, dword ptr [esi] 
0059e92e  push esi 
0059e92f  call dword ptr [edx + 0x300] 
0059e935  push eax 
0059e936  lea eax, [ebp - 0x84] 
0059e93c  push eax 
0059e93d  call edi 
0059e93f  mov dword ptr [ebp - 0x124], eax 
0059e945  cmp dword ptr [0x5e136c], ebx 
0059e94b  jne 0x59e95d 
0059e94d  push 0x5e136c 
0059e952  push 0x40c8e8 
0059e957  call dword ptr [0x5ea460] __vbaNew2
0059e95d  mov ebx, dword ptr [0x5e136c] 
0059e963  xor ecx, ecx 
0059e965  mov cx, word ptr [0x5e0088] 
0059e96c  push 0x40c93c 
0059e971  mov dword ptr [ebp - 0x11c], ebx 
0059e977  push ecx 
0059e978  call dword ptr [0x5ea2b8] __vbaStrI2
0059e97e  mov edx, eax 
0059e980  lea ecx, [ebp - 0x6c] 
0059e983  call dword ptr [0x5ea4e8] __vbaStrMove
0059e989  push eax 
0059e98a  call dword ptr [0x5ea318] __vbaStrCat
0059e990  mov edx, eax 
0059e992  lea ecx, [ebp - 0x70] 
0059e995  call dword ptr [0x5ea4e8] __vbaStrMove
0059e99b  push eax 
0059e99c  push 0x411210 
0059e9a1  call dword ptr [0x5ea318] __vbaStrCat
0059e9a7  mov dword ptr [ebp - 0x9c], eax 
0059e9ad  lea edx, [ebp - 0x7c] 
0059e9b0  push edx 
0059e9b1  lea eax, [ebp - 0x34] 
0059e9b4  mov dword ptr [ebp - 0xa4], 8 
0059e9be  mov ebx, dword ptr [ebx] 
0059e9c0  push eax 
0059e9c1  call dword ptr [0x5ea450] __vbaI2Var
0059e9c7  mov edx, dword ptr [ebp - 0xa4] 
0059e9cd  mov dword ptr [ebp - 0x20c], ebx 
0059e9d3  mov ebx, dword ptr [ebp - 0x11c] 
0059e9d9  push eax 
0059e9da  mov eax, dword ptr [ebp - 0xa0] 
0059e9e0  sub esp, 0x10 
0059e9e3  mov ecx, esp 
0059e9e5  mov dword ptr [ecx], edx 
0059e9e7  mov edx, dword ptr [ebp - 0x9c] 
0059e9ed  mov dword ptr [ecx + 4], eax 
0059e9f0  mov eax, dword ptr [ebp - 0x98] 
0059e9f6  mov dword ptr [ecx + 8], edx 
0059e9f9  mov dword ptr [ecx + 0xc], eax 
0059e9fc  mov ecx, dword ptr [ebp - 0x20c] 
0059ea02  push ebx 
0059ea03  call dword ptr [ecx + 0x34] 
0059ea06  test eax, eax 
0059ea08  jge 0x59ea19 
0059ea0a  push 0x34 
0059ea0c  push 0x40c8d8 
0059ea11  push ebx 
0059ea12  push eax 
0059ea13  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059ea19  mov eax, dword ptr [ebp - 0x7c] 
0059ea1c  mov edx, dword ptr [ebp - 0x124] 
0059ea22  push eax 
0059ea23  lea eax, [ebp - 0x80] 
0059ea26  mov dword ptr [ebp - 0x7c], 0 
0059ea2d  mov ebx, dword ptr [edx] 
0059ea2f  push eax 
0059ea30  call edi 
0059ea32  mov dword ptr [ebp - 0x210], ebx 
0059ea38  mov ebx, dword ptr [ebp - 0x124] 
0059ea3e  mov ecx, dword ptr [ebp - 0x210] 
0059ea44  push eax 
0059ea45  push ebx 
0059ea46  call dword ptr [ecx + 0x64] 
0059ea49  test eax, eax 
0059ea4b  jge 0x59ea5c 
0059ea4d  push 0x64 
0059ea4f  push 0x40d8e0 
0059ea54  push ebx 
0059ea55  push eax 
0059ea56  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059ea5c  lea edx, [ebp - 0x70] 
0059ea5f  push edx 
0059ea60  lea eax, [ebp - 0x6c] 
0059ea63  push eax 
0059ea64  push 2 
0059ea66  call dword ptr [0x5ea484] __vbaFreeStrList
0059ea6c  add esp, 0xc 
0059ea6f  lea ecx, [ebp - 0x84] 
0059ea75  push ecx 
0059ea76  lea edx, [ebp - 0x80] 
0059ea79  push edx 
0059ea7a  push 2 
0059ea7c  call dword ptr [0x5ea300] __vbaFreeObjList
0059ea82  add esp, 0xc 
0059ea85  lea ecx, [ebp - 0xa4] 
0059ea8b  call dword ptr [0x5ea2d8] __vbaFreeVar
0059ea91  mov eax, dword ptr [esi] 
0059ea93  push esi 
0059ea94  call dword ptr [eax + 0x318] 
0059ea9a  push eax 
0059ea9b  lea ecx, [ebp - 0x84] 
0059eaa1  push ecx 
0059eaa2  call edi 
0059eaa4  mov dword ptr [ebp - 0x124], eax 
0059eaaa  mov eax, dword ptr [0x5e136c] 
0059eaaf  test eax, eax 
0059eab1  jne 0x59eac3 
0059eab3  push 0x5e136c 
0059eab8  push 0x40c8e8 
0059eabd  call dword ptr [0x5ea460] __vbaNew2
0059eac3  mov ebx, dword ptr [0x5e136c] 
0059eac9  xor edx, edx 
0059eacb  mov dx, word ptr [0x5e0088] 
0059ead2  push 0x411228 
0059ead7  mov dword ptr [ebp - 0x11c], ebx 
0059eadd  push edx 
0059eade  call dword ptr [0x5ea2b8] __vbaStrI2
0059eae4  mov edx, eax 
0059eae6  lea ecx, [ebp - 0x6c] 
0059eae9  call dword ptr [0x5ea4e8] __vbaStrMove
0059eaef  push eax 
0059eaf0  call dword ptr [0x5ea318] __vbaStrCat
0059eaf6  mov dword ptr [ebp - 0x9c], eax 
0059eafc  lea eax, [ebp - 0x7c] 
0059eaff  push eax 
0059eb00  lea ecx, [ebp - 0x34] 
0059eb03  mov dword ptr [ebp - 0xa4], 8 
0059eb0d  mov ebx, dword ptr [ebx] 
0059eb0f  push ecx 
0059eb10  call dword ptr [0x5ea450] __vbaI2Var
0059eb16  mov ecx, dword ptr [ebp - 0xa0] 
0059eb1c  mov dword ptr [ebp - 0x214], ebx 
0059eb22  mov ebx, dword ptr [ebp - 0x11c] 
0059eb28  push eax 
0059eb29  mov eax, dword ptr [ebp - 0xa4] 
0059eb2f  sub esp, 0x10 
0059eb32  mov edx, esp 
0059eb34  mov dword ptr [edx], eax 
0059eb36  mov eax, dword ptr [ebp - 0x9c] 
0059eb3c  mov dword ptr [edx + 4], ecx 
0059eb3f  mov ecx, dword ptr [ebp - 0x98] 
0059eb45  mov dword ptr [edx + 8], eax 
0059eb48  mov dword ptr [edx + 0xc], ecx 
0059eb4b  mov edx, dword ptr [ebp - 0x214] 
0059eb51  push ebx 
0059eb52  call dword ptr [edx + 0x34] 
0059eb55  test eax, eax 
0059eb57  jge 0x59eb68 
0059eb59  push 0x34 
0059eb5b  push 0x40c8d8 
0059eb60  push ebx 
0059eb61  push eax 
0059eb62  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059eb68  mov eax, dword ptr [ebp - 0x7c] 
0059eb6b  mov ecx, dword ptr [ebp - 0x124] 
0059eb71  push eax 
0059eb72  lea edx, [ebp - 0x80] 
0059eb75  mov dword ptr [ebp - 0x7c], 0 
0059eb7c  mov ebx, dword ptr [ecx] 
0059eb7e  push edx 
0059eb7f  call edi 
0059eb81  push eax 
0059eb82  mov dword ptr [ebp - 0x218], ebx 
0059eb88  mov ebx, dword ptr [ebp - 0x124] 
0059eb8e  mov eax, dword ptr [ebp - 0x218] 
0059eb94  push ebx 
0059eb95  call dword ptr [eax + 0x64] 
0059eb98  test eax, eax 
0059eb9a  jge 0x59ebab 
0059eb9c  push 0x64 
0059eb9e  push 0x40d8e0 
0059eba3  push ebx 
0059eba4  push eax 
0059eba5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059ebab  lea ecx, [ebp - 0x6c] 
0059ebae  call dword ptr [0x5ea510] __vbaFreeStr
0059ebb4  lea ecx, [ebp - 0x84] 
0059ebba  push ecx 
0059ebbb  lea edx, [ebp - 0x80] 
0059ebbe  push edx 
0059ebbf  push 2 
0059ebc1  call dword ptr [0x5ea300] __vbaFreeObjList
0059ebc7  add esp, 0xc 
0059ebca  lea ecx, [ebp - 0xa4] 
0059ebd0  call dword ptr [0x5ea2d8] __vbaFreeVar
0059ebd6  mov eax, dword ptr [esi] 
0059ebd8  push esi 
0059ebd9  call dword ptr [eax + 0x304] 
0059ebdf  push eax 
0059ebe0  lea ecx, [ebp - 0x84] 
0059ebe6  push ecx 
0059ebe7  call edi 
0059ebe9  mov dword ptr [ebp - 0x124], eax 
0059ebef  mov eax, dword ptr [0x5e136c] 
0059ebf4  test eax, eax 
0059ebf6  jne 0x59ec08 
0059ebf8  push 0x5e136c 
0059ebfd  push 0x40c8e8 
0059ec02  call dword ptr [0x5ea460] __vbaNew2
0059ec08  mov ebx, dword ptr [0x5e136c] 
0059ec0e  xor edx, edx 
0059ec10  mov dx, word ptr [0x5e0088] 
0059ec17  push 0x411254 
0059ec1c  mov dword ptr [ebp - 0x11c], ebx 
0059ec22  push edx 
0059ec23  call dword ptr [0x5ea2b8] __vbaStrI2
0059ec29  mov edx, eax 
0059ec2b  lea ecx, [ebp - 0x6c] 
0059ec2e  call dword ptr [0x5ea4e8] __vbaStrMove
0059ec34  push eax 
0059ec35  call dword ptr [0x5ea318] __vbaStrCat
0059ec3b  mov dword ptr [ebp - 0x9c], eax 
0059ec41  lea eax, [ebp - 0x7c] 
0059ec44  push eax 
0059ec45  lea ecx, [ebp - 0x34] 
0059ec48  mov dword ptr [ebp - 0xa4], 8 
0059ec52  mov ebx, dword ptr [ebx] 
0059ec54  push ecx 
0059ec55  call dword ptr [0x5ea450] __vbaI2Var
0059ec5b  mov ecx, dword ptr [ebp - 0xa0] 
0059ec61  mov dword ptr [ebp - 0x21c], ebx 
0059ec67  mov ebx, dword ptr [ebp - 0x11c] 
0059ec6d  push eax 
0059ec6e  mov eax, dword ptr [ebp - 0xa4] 
0059ec74  sub esp, 0x10 
0059ec77  mov edx, esp 
0059ec79  mov dword ptr [edx], eax 
0059ec7b  mov eax, dword ptr [ebp - 0x9c] 
0059ec81  mov dword ptr [edx + 4], ecx 
0059ec84  mov ecx, dword ptr [ebp - 0x98] 
0059ec8a  mov dword ptr [edx + 8], eax 
0059ec8d  mov dword ptr [edx + 0xc], ecx 
0059ec90  mov edx, dword ptr [ebp - 0x21c] 
0059ec96  push ebx 
0059ec97  call dword ptr [edx + 0x34] 
0059ec9a  test eax, eax 
0059ec9c  jge 0x59ecad 
0059ec9e  push 0x34 
0059eca0  push 0x40c8d8 
0059eca5  push ebx 
0059eca6  push eax 
0059eca7  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059ecad  mov eax, dword ptr [ebp - 0x7c] 
0059ecb0  mov ecx, dword ptr [ebp - 0x124] 
0059ecb6  push eax 
0059ecb7  lea edx, [ebp - 0x80] 
0059ecba  mov dword ptr [ebp - 0x7c], 0 
0059ecc1  mov ebx, dword ptr [ecx] 
0059ecc3  push edx 
0059ecc4  call edi 
0059ecc6  push eax 
0059ecc7  mov dword ptr [ebp - 0x220], ebx 
0059eccd  mov ebx, dword ptr [ebp - 0x124] 
0059ecd3  mov eax, dword ptr [ebp - 0x220] 
0059ecd9  push ebx 
0059ecda  call dword ptr [eax + 0x64] 
0059ecdd  test eax, eax 
0059ecdf  jge 0x59ecf0 
0059ece1  push 0x64 
0059ece3  push 0x40d8e0 
0059ece8  push ebx 
0059ece9  push eax 
0059ecea  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059ecf0  lea ecx, [ebp - 0x6c] 
0059ecf3  call dword ptr [0x5ea510] __vbaFreeStr
0059ecf9  lea ecx, [ebp - 0x84] 
0059ecff  push ecx 
0059ed00  lea edx, [ebp - 0x80] 
0059ed03  push edx 
0059ed04  push 2 
0059ed06  call dword ptr [0x5ea300] __vbaFreeObjList
0059ed0c  add esp, 0xc 
0059ed0f  lea ecx, [ebp - 0xa4] 
0059ed15  call dword ptr [0x5ea2d8] __vbaFreeVar
0059ed1b  mov eax, dword ptr [esi] 
0059ed1d  push esi 
0059ed1e  call dword ptr [eax + 0x324] 
0059ed24  push eax 
0059ed25  lea ecx, [ebp - 0x84] 
0059ed2b  push ecx 
0059ed2c  call edi 
0059ed2e  mov dword ptr [ebp - 0x124], eax 
0059ed34  mov eax, dword ptr [0x5e136c] 
0059ed39  test eax, eax 
0059ed3b  jne 0x59ed4d 
0059ed3d  push 0x5e136c 
0059ed42  push 0x40c8e8 
0059ed47  call dword ptr [0x5ea460] __vbaNew2
0059ed4d  mov ebx, dword ptr [0x5e136c] 
0059ed53  xor edx, edx 
0059ed55  mov dx, word ptr [0x5e0088] 
0059ed5c  push 0x411284 
0059ed61  mov dword ptr [ebp - 0x11c], ebx 
0059ed67  push edx 
0059ed68  call dword ptr [0x5ea2b8] __vbaStrI2
0059ed6e  mov edx, eax 
0059ed70  lea ecx, [ebp - 0x6c] 
0059ed73  call dword ptr [0x5ea4e8] __vbaStrMove
0059ed79  push eax 
0059ed7a  call dword ptr [0x5ea318] __vbaStrCat
0059ed80  mov dword ptr [ebp - 0x9c], eax 
0059ed86  lea eax, [ebp - 0x7c] 
0059ed89  push eax 
0059ed8a  lea ecx, [ebp - 0x34] 
0059ed8d  mov dword ptr [ebp - 0xa4], 8 
0059ed97  mov ebx, dword ptr [ebx] 
0059ed99  push ecx 
0059ed9a  call dword ptr [0x5ea450] __vbaI2Var
0059eda0  mov ecx, dword ptr [ebp - 0xa0] 
0059eda6  mov dword ptr [ebp - 0x224], ebx 
0059edac  mov ebx, dword ptr [ebp - 0x11c] 
0059edb2  push eax 
0059edb3  mov eax, dword ptr [ebp - 0xa4] 
0059edb9  sub esp, 0x10 
0059edbc  mov edx, esp 
0059edbe  mov dword ptr [edx], eax 
0059edc0  mov eax, dword ptr [ebp - 0x9c] 
0059edc6  mov dword ptr [edx + 4], ecx 
0059edc9  mov ecx, dword ptr [ebp - 0x98] 
0059edcf  mov dword ptr [edx + 8], eax 
0059edd2  mov dword ptr [edx + 0xc], ecx 
0059edd5  mov edx, dword ptr [ebp - 0x224] 
0059eddb  push ebx 
0059eddc  call dword ptr [edx + 0x34] 
0059eddf  test eax, eax 
0059ede1  jge 0x59edf2 
0059ede3  push 0x34 
0059ede5  push 0x40c8d8 
0059edea  push ebx 
0059edeb  push eax 
0059edec  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059edf2  mov eax, dword ptr [ebp - 0x7c] 
0059edf5  mov ecx, dword ptr [ebp - 0x124] 
0059edfb  push eax 
0059edfc  lea edx, [ebp - 0x80] 
0059edff  mov dword ptr [ebp - 0x7c], 0 
0059ee06  mov ebx, dword ptr [ecx] 
0059ee08  push edx 
0059ee09  call edi 
0059ee0b  push eax 
0059ee0c  mov dword ptr [ebp - 0x228], ebx 
0059ee12  mov ebx, dword ptr [ebp - 0x124] 
0059ee18  mov eax, dword ptr [ebp - 0x228] 
0059ee1e  push ebx 
0059ee1f  call dword ptr [eax + 0x64] 
0059ee22  test eax, eax 
0059ee24  jge 0x59ee35 
0059ee26  push 0x64 
0059ee28  push 0x40d8e0 
0059ee2d  push ebx 
0059ee2e  push eax 
0059ee2f  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059ee35  lea ecx, [ebp - 0x6c] 
0059ee38  call dword ptr [0x5ea510] __vbaFreeStr
0059ee3e  lea ecx, [ebp - 0x84] 
0059ee44  push ecx 
0059ee45  lea edx, [ebp - 0x80] 
0059ee48  push edx 
0059ee49  push 2 
0059ee4b  call dword ptr [0x5ea300] __vbaFreeObjList
0059ee51  add esp, 0xc 
0059ee54  lea ecx, [ebp - 0xa4] 
0059ee5a  call dword ptr [0x5ea2d8] __vbaFreeVar
0059ee60  mov eax, dword ptr [0x5e136c] 
0059ee65  test eax, eax 
0059ee67  jne 0x59ee79 
0059ee69  push 0x5e136c 
0059ee6e  push 0x40c8e8 
0059ee73  call dword ptr [0x5ea460] __vbaNew2
0059ee79  mov ebx, dword ptr [0x5e136c] 
0059ee7f  xor eax, eax 
0059ee81  mov ax, word ptr [0x5e0088] 
0059ee87  push 0x4112b8 
0059ee8c  mov dword ptr [ebp - 0x11c], ebx 
0059ee92  push eax 
0059ee93  call dword ptr [0x5ea2b8] __vbaStrI2
0059ee99  mov edx, eax 
0059ee9b  lea ecx, [ebp - 0x6c] 
0059ee9e  call dword ptr [0x5ea4e8] __vbaStrMove
0059eea4  push eax 
0059eea5  call dword ptr [0x5ea318] __vbaStrCat
0059eeab  lea ecx, [ebp - 0x7c] 
0059eeae  push ecx 
0059eeaf  lea edx, [ebp - 0x34] 
0059eeb2  mov dword ptr [ebp - 0x9c], eax 
0059eeb8  mov dword ptr [ebp - 0xa4], 8 
0059eec2  mov ebx, dword ptr [ebx] 
0059eec4  push edx 
0059eec5  call dword ptr [0x5ea450] __vbaI2Var
0059eecb  mov ecx, dword ptr [ebp - 0xa4] 
0059eed1  mov edx, dword ptr [ebp - 0xa0] 
0059eed7  mov dword ptr [ebp - 0x22c], ebx 
0059eedd  mov ebx, dword ptr [ebp - 0x11c] 
0059eee3  push eax 
0059eee4  sub esp, 0x10 
0059eee7  mov eax, esp 
0059eee9  mov dword ptr [eax], ecx 
0059eeeb  mov ecx, dword ptr [ebp - 0x9c] 
0059eef1  mov dword ptr [eax + 4], edx 
0059eef4  mov edx, dword ptr [ebp - 0x98] 
0059eefa  mov dword ptr [eax + 8], ecx 
0059eefd  mov dword ptr [eax + 0xc], edx 
0059ef00  mov eax, dword ptr [ebp - 0x22c] 
0059ef06  push ebx 
0059ef07  call dword ptr [eax + 0x34] 
0059ef0a  test eax, eax 
0059ef0c  jge 0x59ef1d 
0059ef0e  push 0x34 
0059ef10  push 0x40c8d8 
0059ef15  push ebx 
0059ef16  push eax 
0059ef17  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059ef1d  mov eax, dword ptr [ebp - 0x7c] 
0059ef20  mov ebx, dword ptr [esi] 
0059ef22  push eax 
0059ef23  lea ecx, [ebp - 0x80] 
0059ef26  push ecx 
0059ef27  mov dword ptr [ebp - 0x7c], 0 
0059ef2e  call edi 
0059ef30  push eax 
0059ef31  push esi 
0059ef32  call dword ptr [ebx + 0x154] 
0059ef38  test eax, eax 
0059ef3a  jge 0x59ef4e 
0059ef3c  push 0x154 
0059ef41  push 0x411050 
0059ef46  push esi 
0059ef47  push eax 
0059ef48  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059ef4e  lea ecx, [ebp - 0x6c] 
0059ef51  call dword ptr [0x5ea510] __vbaFreeStr
0059ef57  lea ecx, [ebp - 0x80] 
0059ef5a  call dword ptr [0x5ea514] __vbaFreeObj
0059ef60  lea ecx, [ebp - 0xa4] 
0059ef66  call dword ptr [0x5ea2d8] __vbaFreeVar
0059ef6c  mov edx, dword ptr [esi] 
0059ef6e  push esi 
0059ef6f  call dword ptr [edx + 0x334] 
0059ef75  push eax 
0059ef76  lea eax, [ebp - 0x84] 
0059ef7c  push eax 
0059ef7d  call edi 
0059ef7f  mov dword ptr [ebp - 0x124], eax 
0059ef85  mov eax, dword ptr [0x5e136c] 
0059ef8a  test eax, eax 
0059ef8c  jne 0x59ef9e 
0059ef8e  push 0x5e136c 
0059ef93  push 0x40c8e8 
0059ef98  call dword ptr [0x5ea460] __vbaNew2
0059ef9e  mov ebx, dword ptr [0x5e136c] 
0059efa4  xor ecx, ecx 
0059efa6  mov cx, word ptr [0x5e0088] 
0059efad  push 0x4112e0 
0059efb2  mov dword ptr [ebp - 0x11c], ebx 
0059efb8  push ecx 
0059efb9  call dword ptr [0x5ea2b8] __vbaStrI2
0059efbf  mov edx, eax 
0059efc1  lea ecx, [ebp - 0x6c] 
0059efc4  call dword ptr [0x5ea4e8] __vbaStrMove
0059efca  push eax 
0059efcb  call dword ptr [0x5ea318] __vbaStrCat
0059efd1  mov edx, eax 
0059efd3  lea ecx, [ebp - 0x70] 
0059efd6  call dword ptr [0x5ea4e8] __vbaStrMove
0059efdc  push eax 
0059efdd  push 0x4112fc 
0059efe2  call dword ptr [0x5ea318] __vbaStrCat
0059efe8  mov dword ptr [ebp - 0x9c], eax 
0059efee  lea edx, [ebp - 0x7c] 
0059eff1  push edx 
0059eff2  lea eax, [ebp - 0x34] 
0059eff5  mov dword ptr [ebp - 0xa4], 8 
0059efff  mov ebx, dword ptr [ebx] 
0059f001  push eax 
0059f002  call dword ptr [0x5ea450] __vbaI2Var
0059f008  mov edx, dword ptr [ebp - 0xa4] 
0059f00e  mov dword ptr [ebp - 0x230], ebx 
0059f014  mov ebx, dword ptr [ebp - 0x11c] 
0059f01a  push eax 
0059f01b  mov eax, dword ptr [ebp - 0xa0] 
0059f021  sub esp, 0x10 
0059f024  mov ecx, esp 
0059f026  mov dword ptr [ecx], edx 
0059f028  mov edx, dword ptr [ebp - 0x9c] 
0059f02e  mov dword ptr [ecx + 4], eax 
0059f031  mov eax, dword ptr [ebp - 0x98] 
0059f037  mov dword ptr [ecx + 8], edx 
0059f03a  mov dword ptr [ecx + 0xc], eax 
0059f03d  mov ecx, dword ptr [ebp - 0x230] 
0059f043  push ebx 
0059f044  call dword ptr [ecx + 0x34] 
0059f047  test eax, eax 
0059f049  jge 0x59f05a 
0059f04b  push 0x34 
0059f04d  push 0x40c8d8 
0059f052  push ebx 
0059f053  push eax 
0059f054  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059f05a  mov eax, dword ptr [ebp - 0x7c] 
0059f05d  mov edx, dword ptr [ebp - 0x124] 
0059f063  push eax 
0059f064  lea eax, [ebp - 0x80] 
0059f067  mov dword ptr [ebp - 0x7c], 0 
0059f06e  mov ebx, dword ptr [edx] 
0059f070  push eax 
0059f071  call edi 
0059f073  mov dword ptr [ebp - 0x234], ebx 
0059f079  mov ebx, dword ptr [ebp - 0x124] 
0059f07f  mov ecx, dword ptr [ebp - 0x234] 
0059f085  push eax 
0059f086  push ebx 
0059f087  call dword ptr [ecx + 0x5c] 
0059f08a  test eax, eax 
0059f08c  jge 0x59f09d 
0059f08e  push 0x5c 
0059f090  push 0x40c980 
0059f095  push ebx 
0059f096  push eax 
0059f097  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059f09d  lea edx, [ebp - 0x70] 
0059f0a0  push edx 
0059f0a1  lea eax, [ebp - 0x6c] 
0059f0a4  push eax 
0059f0a5  mov ebx, 2 
0059f0aa  push ebx 
0059f0ab  call dword ptr [0x5ea484] __vbaFreeStrList
0059f0b1  add esp, 0xc 
0059f0b4  lea ecx, [ebp - 0x84] 
0059f0ba  push ecx 
0059f0bb  lea edx, [ebp - 0x80] 
0059f0be  push edx 
0059f0bf  push ebx 
0059f0c0  call dword ptr [0x5ea300] __vbaFreeObjList
0059f0c6  add esp, 0xc 
0059f0c9  lea ecx, [ebp - 0xa4] 
0059f0cf  call dword ptr [0x5ea2d8] __vbaFreeVar
0059f0d5  mov eax, 1 
0059f0da  mov dword ptr [ebp - 0xec], eax 
0059f0e0  mov dword ptr [ebp - 0x10c], eax 
0059f0e6  lea eax, [ebp - 0xf4] 
0059f0ec  push eax 
0059f0ed  lea ecx, [ebp - 0x104] 
0059f0f3  push ecx 
0059f0f4  lea edx, [ebp - 0x114] 
0059f0fa  push edx 
0059f0fb  lea eax, [ebp - 0x158] 
0059f101  push eax 
0059f102  lea ecx, [ebp - 0x148] 
0059f108  push ecx 
0059f109  lea edx, [ebp - 0x44] 
0059f10c  push edx 
0059f10d  mov dword ptr [ebp - 0xf4], ebx 
0059f113  mov dword ptr [ebp - 0xfc], 6 
0059f11d  mov dword ptr [ebp - 0x104], ebx 
0059f123  mov dword ptr [ebp - 0x114], ebx 
0059f129  call dword ptr [0x5ea340] __vbaVarForInit
0059f12f  test eax, eax 
0059f131  mov eax, dword ptr [0x5e136c] 
0059f136  je 0x59f35c 
0059f13c  test eax, eax 
0059f13e  jne 0x59f150 
0059f140  push 0x5e136c 
0059f145  push 0x40c8e8 
0059f14a  call dword ptr [0x5ea460] __vbaNew2
0059f150  mov eax, dword ptr [0x5e136c] 
0059f155  xor ecx, ecx 
0059f157  mov cx, word ptr [0x5e0088] 
0059f15e  push 0x40c93c 
0059f163  mov dword ptr [ebp - 0x11c], eax 
0059f169  push ecx 
0059f16a  call dword ptr [0x5ea2b8] __vbaStrI2
0059f170  mov ebx, dword ptr [0x5ea4e8] 
0059f176  mov edx, eax 
0059f178  lea ecx, [ebp - 0x6c] 
0059f17b  call ebx 
0059f17d  push eax 
0059f17e  call dword ptr [0x5ea318] __vbaStrCat
0059f184  mov edx, eax 
0059f186  lea ecx, [ebp - 0x70] 
0059f189  call ebx 
0059f18b  push eax 
0059f18c  push 0x411314 
0059f191  call dword ptr [0x5ea318] __vbaStrCat
0059f197  mov edx, eax 
0059f199  lea ecx, [ebp - 0x74] 
0059f19c  call ebx 
0059f19e  push eax 
0059f19f  lea edx, [ebp - 0x44] 
0059f1a2  push edx 
0059f1a3  call dword ptr [0x5ea308] __vbaStrErrVarCopy
0059f1a9  mov edx, eax 
0059f1ab  lea ecx, [ebp - 0x78] 
0059f1ae  call ebx 
0059f1b0  push eax 
0059f1b1  call dword ptr [0x5ea318] __vbaStrCat
0059f1b7  lea ecx, [ebp - 0x7c] 
0059f1ba  mov dword ptr [ebp - 0x9c], eax 
0059f1c0  mov eax, dword ptr [ebp - 0x11c] 
0059f1c6  push ecx 
0059f1c7  lea edx, [ebp - 0x34] 
0059f1ca  mov dword ptr [ebp - 0xa4], 8 
0059f1d4  mov ebx, dword ptr [eax] 
0059f1d6  push edx 
0059f1d7  call dword ptr [0x5ea450] __vbaI2Var
0059f1dd  mov ecx, dword ptr [ebp - 0xa4] 
0059f1e3  mov edx, dword ptr [ebp - 0xa0] 
0059f1e9  mov dword ptr [ebp - 0x238], ebx 
0059f1ef  mov ebx, dword ptr [ebp - 0x11c] 
0059f1f5  push eax 
0059f1f6  sub esp, 0x10 
0059f1f9  mov eax, esp 
0059f1fb  mov dword ptr [eax], ecx 
0059f1fd  mov ecx, dword ptr [ebp - 0x9c] 
0059f203  mov dword ptr [eax + 4], edx 
0059f206  mov edx, dword ptr [ebp - 0x98] 
0059f20c  mov dword ptr [eax + 8], ecx 
0059f20f  mov dword ptr [eax + 0xc], edx 
0059f212  mov eax, dword ptr [ebp - 0x238] 
0059f218  push ebx 
0059f219  call dword ptr [eax + 0x34] 
0059f21c  test eax, eax 
0059f21e  jge 0x59f22f 
0059f220  push 0x34 
0059f222  push 0x40c8d8 
0059f227  push ebx 
0059f228  push eax 
0059f229  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059f22f  mov ecx, dword ptr [esi] 
0059f231  push 0x40c928 
0059f236  push 0 
0059f238  push 4 
0059f23a  push esi 
0059f23b  call dword ptr [ecx + 0x350] 
0059f241  push eax 
0059f242  lea edx, [ebp - 0x80] 
0059f245  push edx 
0059f246  call edi 
0059f248  push eax 
0059f249  lea eax, [ebp - 0xb4] 
0059f24f  push eax 
0059f250  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0059f256  add esp, 0x10 
0059f259  push eax 
0059f25a  call dword ptr [0x5ea3d4] __vbaCastObjVar
0059f260  push eax 
0059f261  lea ecx, [ebp - 0x84] 
0059f267  push ecx 
0059f268  call edi 
0059f26a  mov ebx, eax 
0059f26c  mov eax, dword ptr [ebp - 0x7c] 
0059f26f  mov dword ptr [ebp - 0xcc], eax 
0059f275  lea eax, [ebp - 0x88] 
0059f27b  push eax 
0059f27c  lea ecx, [ebp - 0xd4] 
0059f282  push ecx 
0059f283  lea eax, [ebp - 0xc4] 
0059f289  push eax 
0059f28a  lea ecx, [ebp - 0x44] 
0059f28d  push ecx 
0059f28e  mov dword ptr [ebp - 0x7c], 0 
0059f295  mov dword ptr [ebp - 0xd4], 9 
0059f29f  mov dword ptr [ebp - 0xbc], 0x80020004 
0059f2a9  mov dword ptr [ebp - 0xc4], 0xa 
0059f2b3  mov edx, dword ptr [ebx] 
0059f2b5  push ebx 
0059f2b6  call dword ptr [edx + 0x2c] 
0059f2b9  test eax, eax 
0059f2bb  jge 0x59f2cc 
0059f2bd  push 0x2c 
0059f2bf  push 0x40c928 
0059f2c4  push ebx 
0059f2c5  push eax 
0059f2c6  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059f2cc  mov eax, dword ptr [ebp - 0x88] 
0059f2d2  push eax 
0059f2d3  lea edx, [ebp - 0x58] 
0059f2d6  push edx 
0059f2d7  mov dword ptr [ebp - 0x88], 0 
0059f2e1  call dword ptr [0x5ea478] __vbaVarSetObj
0059f2e7  lea eax, [ebp - 0x78] 
0059f2ea  push eax 
0059f2eb  lea ecx, [ebp - 0x74] 
0059f2ee  push ecx 
0059f2ef  lea edx, [ebp - 0x70] 
0059f2f2  push edx 
0059f2f3  lea eax, [ebp - 0x6c] 
0059f2f6  push eax 
0059f2f7  push 4 
0059f2f9  call dword ptr [0x5ea484] __vbaFreeStrList
0059f2ff  add esp, 0x14 
0059f302  lea ecx, [ebp - 0x84] 
0059f308  push ecx 
0059f309  lea edx, [ebp - 0x80] 
0059f30c  push edx 
0059f30d  push 2 
0059f30f  call dword ptr [0x5ea300] __vbaFreeObjList
0059f315  add esp, 0xc 
0059f318  lea eax, [ebp - 0xd4] 
0059f31e  push eax 
0059f31f  lea ecx, [ebp - 0xc4] 
0059f325  push ecx 
0059f326  lea edx, [ebp - 0xb4] 
0059f32c  push edx 
0059f32d  lea eax, [ebp - 0xa4] 
0059f333  push eax 
0059f334  push 4 
0059f336  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059f33c  add esp, 0x14 
0059f33f  lea ecx, [ebp - 0x158] 
0059f345  push ecx 
0059f346  lea edx, [ebp - 0x148] 
0059f34c  push edx 
0059f34d  lea eax, [ebp - 0x44] 
0059f350  push eax 
0059f351  call dword ptr [0x5ea508] __vbaVarForNext
0059f357  jmp 0x59f12f 
0059f35c  test eax, eax 
0059f35e  jne 0x59f370 
0059f360  push 0x5e136c 
0059f365  push 0x40c8e8 
0059f36a  call dword ptr [0x5ea460] __vbaNew2
0059f370  mov ebx, dword ptr [0x5e136c] 
0059f376  xor ecx, ecx 
0059f378  mov cx, word ptr [0x5e0088] 
0059f37f  push 0x40e3e0 
0059f384  mov dword ptr [ebp - 0x11c], ebx 
0059f38a  push ecx 
0059f38b  call dword ptr [0x5ea2b8] __vbaStrI2
0059f391  mov edx, eax 
0059f393  lea ecx, [ebp - 0x6c] 
0059f396  call dword ptr [0x5ea4e8] __vbaStrMove
0059f39c  push eax 
0059f39d  call dword ptr [0x5ea318] __vbaStrCat
0059f3a3  mov edx, eax 
0059f3a5  lea ecx, [ebp - 0x70] 
0059f3a8  call dword ptr [0x5ea4e8] __vbaStrMove
0059f3ae  push eax 
0059f3af  push 0x40f3bc 
0059f3b4  call dword ptr [0x5ea318] __vbaStrCat
0059f3ba  mov dword ptr [ebp - 0x9c], eax 
0059f3c0  lea edx, [ebp - 0x7c] 
0059f3c3  push edx 
0059f3c4  lea eax, [ebp - 0x34] 
0059f3c7  mov dword ptr [ebp - 0xa4], 8 
0059f3d1  mov ebx, dword ptr [ebx] 
0059f3d3  push eax 
0059f3d4  call dword ptr [0x5ea450] __vbaI2Var
0059f3da  mov edx, dword ptr [ebp - 0xa4] 
0059f3e0  mov dword ptr [ebp - 0x23c], ebx 
0059f3e6  mov ebx, dword ptr [ebp - 0x11c] 
0059f3ec  push eax 
0059f3ed  mov eax, dword ptr [ebp - 0xa0] 
0059f3f3  sub esp, 0x10 
0059f3f6  mov ecx, esp 
0059f3f8  mov dword ptr [ecx], edx 
0059f3fa  mov edx, dword ptr [ebp - 0x9c] 
0059f400  mov dword ptr [ecx + 4], eax 
0059f403  mov eax, dword ptr [ebp - 0x98] 
0059f409  mov dword ptr [ecx + 8], edx 
0059f40c  mov dword ptr [ecx + 0xc], eax 
0059f40f  mov ecx, dword ptr [ebp - 0x23c] 
0059f415  push ebx 
0059f416  call dword ptr [ecx + 0x34] 
0059f419  test eax, eax 
0059f41b  jge 0x59f42c 
0059f41d  push 0x34 
0059f41f  push 0x40c8d8 
0059f424  push ebx 
0059f425  push eax 
0059f426  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059f42c  mov edx, dword ptr [esi] 
0059f42e  push 0x40c928 
0059f433  push 0 
0059f435  push 4 
0059f437  push esi 
0059f438  call dword ptr [edx + 0x350] 
0059f43e  push eax 
0059f43f  lea eax, [ebp - 0x80] 
0059f442  push eax 
0059f443  call edi 
0059f445  push eax 
0059f446  lea ecx, [ebp - 0xb4] 
0059f44c  push ecx 
0059f44d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0059f453  add esp, 0x10 
0059f456  push eax 
0059f457  call dword ptr [0x5ea3d4] __vbaCastObjVar
0059f45d  push eax 
0059f45e  lea edx, [ebp - 0x84] 
0059f464  push edx 
0059f465  call edi 
0059f467  lea ecx, [ebp - 0x88] 
0059f46d  push ecx 
0059f46e  lea edx, [ebp - 0xe4] 
0059f474  push edx 
0059f475  mov ebx, eax 
0059f477  mov eax, dword ptr [ebp - 0x7c] 
0059f47a  lea ecx, [ebp - 0xd4] 
0059f480  push ecx 
0059f481  lea edx, [ebp - 0xc4] 
0059f487  push edx 
0059f488  mov dword ptr [ebp - 0x7c], 0 
0059f48f  mov dword ptr [ebp - 0xdc], eax 
0059f495  mov dword ptr [ebp - 0xe4], 9 
0059f49f  mov dword ptr [ebp - 0xcc], 0x80020004 
0059f4a9  mov dword ptr [ebp - 0xd4], 0xa 
0059f4b3  mov dword ptr [ebp - 0xbc], 7 
0059f4bd  mov dword ptr [ebp - 0xc4], 2 
0059f4c7  mov eax, dword ptr [ebx] 
0059f4c9  push ebx 
0059f4ca  call dword ptr [eax + 0x2c] 
0059f4cd  test eax, eax 
0059f4cf  jge 0x59f4e0 
0059f4d1  push 0x2c 
0059f4d3  push 0x40c928 
0059f4d8  push ebx 
0059f4d9  push eax 
0059f4da  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059f4e0  mov eax, dword ptr [ebp - 0x88] 
0059f4e6  push eax 
0059f4e7  lea eax, [ebp - 0x58] 
0059f4ea  push eax 
0059f4eb  mov dword ptr [ebp - 0x88], 0 
0059f4f5  call dword ptr [0x5ea478] __vbaVarSetObj
0059f4fb  lea ecx, [ebp - 0x70] 
0059f4fe  push ecx 
0059f4ff  lea edx, [ebp - 0x6c] 
0059f502  push edx 
0059f503  push 2 
0059f505  call dword ptr [0x5ea484] __vbaFreeStrList
0059f50b  add esp, 0xc 
0059f50e  lea eax, [ebp - 0x84] 
0059f514  push eax 
0059f515  lea ecx, [ebp - 0x80] 
0059f518  push ecx 
0059f519  push 2 
0059f51b  call dword ptr [0x5ea300] __vbaFreeObjList
0059f521  add esp, 0xc 
0059f524  lea edx, [ebp - 0xe4] 
0059f52a  push edx 
0059f52b  lea eax, [ebp - 0xd4] 
0059f531  push eax 
0059f532  lea ecx, [ebp - 0xc4] 
0059f538  push ecx 
0059f539  lea edx, [ebp - 0xb4] 
0059f53f  push edx 
0059f540  lea eax, [ebp - 0xa4] 
0059f546  push eax 
0059f547  push 5 
0059f549  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059f54f  mov eax, dword ptr [0x5e136c] 
0059f554  add esp, 0x18 
0059f557  test eax, eax 
0059f559  jne 0x59f56b 
0059f55b  push 0x5e136c 
0059f560  push 0x40c8e8 
0059f565  call dword ptr [0x5ea460] __vbaNew2
0059f56b  mov ebx, dword ptr [0x5e136c] 
0059f571  xor ecx, ecx 
0059f573  mov cx, word ptr [0x5e0088] 
0059f57a  push 0x40e3e0 
0059f57f  mov dword ptr [ebp - 0x11c], ebx 
0059f585  push ecx 
0059f586  call dword ptr [0x5ea2b8] __vbaStrI2
0059f58c  mov edx, eax 
0059f58e  lea ecx, [ebp - 0x6c] 
0059f591  call dword ptr [0x5ea4e8] __vbaStrMove
0059f597  push eax 
0059f598  call dword ptr [0x5ea318] __vbaStrCat
0059f59e  mov edx, eax 
0059f5a0  lea ecx, [ebp - 0x70] 
0059f5a3  call dword ptr [0x5ea4e8] __vbaStrMove
0059f5a9  push eax 
0059f5aa  push 0x40f3e0 
0059f5af  call dword ptr [0x5ea318] __vbaStrCat
0059f5b5  mov dword ptr [ebp - 0x9c], eax 
0059f5bb  lea edx, [ebp - 0x7c] 
0059f5be  push edx 
0059f5bf  lea eax, [ebp - 0x34] 
0059f5c2  mov dword ptr [ebp - 0xa4], 8 
0059f5cc  mov ebx, dword ptr [ebx] 
0059f5ce  push eax 
0059f5cf  call dword ptr [0x5ea450] __vbaI2Var
0059f5d5  mov edx, dword ptr [ebp - 0xa4] 
0059f5db  mov dword ptr [ebp - 0x240], ebx 
0059f5e1  mov ebx, dword ptr [ebp - 0x11c] 
0059f5e7  push eax 
0059f5e8  mov eax, dword ptr [ebp - 0xa0] 
0059f5ee  sub esp, 0x10 
0059f5f1  mov ecx, esp 
0059f5f3  mov dword ptr [ecx], edx 
0059f5f5  mov edx, dword ptr [ebp - 0x9c] 
0059f5fb  mov dword ptr [ecx + 4], eax 
0059f5fe  mov eax, dword ptr [ebp - 0x98] 
0059f604  mov dword ptr [ecx + 8], edx 
0059f607  mov dword ptr [ecx + 0xc], eax 
0059f60a  mov ecx, dword ptr [ebp - 0x240] 
0059f610  push ebx 
0059f611  call dword ptr [ecx + 0x34] 
0059f614  test eax, eax 
0059f616  jge 0x59f627 
0059f618  push 0x34 
0059f61a  push 0x40c8d8 
0059f61f  push ebx 
0059f620  push eax 
0059f621  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059f627  mov edx, dword ptr [esi] 
0059f629  push 0x40c928 
0059f62e  push 0 
0059f630  push 4 
0059f632  push esi 
0059f633  call dword ptr [edx + 0x350] 
0059f639  push eax 
0059f63a  lea eax, [ebp - 0x80] 
0059f63d  push eax 
0059f63e  call edi 
0059f640  push eax 
0059f641  lea ecx, [ebp - 0xb4] 
0059f647  push ecx 
0059f648  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0059f64e  add esp, 0x10 
0059f651  push eax 
0059f652  call dword ptr [0x5ea3d4] __vbaCastObjVar
0059f658  push eax 
0059f659  lea edx, [ebp - 0x84] 
0059f65f  push edx 
0059f660  call edi 
0059f662  lea ecx, [ebp - 0x88] 
0059f668  push ecx 
0059f669  lea edx, [ebp - 0xe4] 
0059f66f  push edx 
0059f670  mov ebx, eax 
0059f672  mov eax, dword ptr [ebp - 0x7c] 
0059f675  lea ecx, [ebp - 0xd4] 
0059f67b  push ecx 
0059f67c  lea edx, [ebp - 0xc4] 
0059f682  push edx 
0059f683  mov dword ptr [ebp - 0x7c], 0 
0059f68a  mov dword ptr [ebp - 0xdc], eax 
0059f690  mov dword ptr [ebp - 0xe4], 9 
0059f69a  mov dword ptr [ebp - 0xcc], 0x80020004 
0059f6a4  mov dword ptr [ebp - 0xd4], 0xa 
0059f6ae  mov dword ptr [ebp - 0xbc], 8 
0059f6b8  mov dword ptr [ebp - 0xc4], 2 
0059f6c2  mov eax, dword ptr [ebx] 
0059f6c4  push ebx 
0059f6c5  call dword ptr [eax + 0x2c] 
0059f6c8  test eax, eax 
0059f6ca  jge 0x59f6db 
0059f6cc  push 0x2c 
0059f6ce  push 0x40c928 
0059f6d3  push ebx 
0059f6d4  push eax 
0059f6d5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059f6db  mov eax, dword ptr [ebp - 0x88] 
0059f6e1  push eax 
0059f6e2  lea eax, [ebp - 0x58] 
0059f6e5  push eax 
0059f6e6  mov dword ptr [ebp - 0x88], 0 
0059f6f0  call dword ptr [0x5ea478] __vbaVarSetObj
0059f6f6  lea ecx, [ebp - 0x70] 
0059f6f9  push ecx 
0059f6fa  lea edx, [ebp - 0x6c] 
0059f6fd  push edx 
0059f6fe  push 2 
0059f700  call dword ptr [0x5ea484] __vbaFreeStrList
0059f706  add esp, 0xc 
0059f709  lea eax, [ebp - 0x84] 
0059f70f  push eax 
0059f710  lea ecx, [ebp - 0x80] 
0059f713  push ecx 
0059f714  push 2 
0059f716  call dword ptr [0x5ea300] __vbaFreeObjList
0059f71c  add esp, 0xc 
0059f71f  lea edx, [ebp - 0xe4] 
0059f725  push edx 
0059f726  lea eax, [ebp - 0xd4] 
0059f72c  push eax 
0059f72d  lea ecx, [ebp - 0xc4] 
0059f733  push ecx 
0059f734  lea edx, [ebp - 0xb4] 
0059f73a  push edx 
0059f73b  lea eax, [ebp - 0xa4] 
0059f741  push eax 
0059f742  push 5 
0059f744  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059f74a  mov eax, dword ptr [0x5e136c] 
0059f74f  add esp, 0x18 
0059f752  test eax, eax 
0059f754  jne 0x59f766 
0059f756  push 0x5e136c 
0059f75b  push 0x40c8e8 
0059f760  call dword ptr [0x5ea460] __vbaNew2
0059f766  mov ebx, dword ptr [0x5e136c] 
0059f76c  xor ecx, ecx 
0059f76e  mov cx, word ptr [0x5e0088] 
0059f775  push 0x411328 
0059f77a  mov dword ptr [ebp - 0x11c], ebx 
0059f780  push ecx 
0059f781  call dword ptr [0x5ea2b8] __vbaStrI2
0059f787  mov edx, eax 
0059f789  lea ecx, [ebp - 0x6c] 
0059f78c  call dword ptr [0x5ea4e8] __vbaStrMove
0059f792  push eax 
0059f793  call dword ptr [0x5ea318] __vbaStrCat
0059f799  mov edx, eax 
0059f79b  lea ecx, [ebp - 0x70] 
0059f79e  call dword ptr [0x5ea4e8] __vbaStrMove
0059f7a4  push eax 
0059f7a5  push 0x4112fc 
0059f7aa  call dword ptr [0x5ea318] __vbaStrCat
0059f7b0  mov dword ptr [ebp - 0x9c], eax 
0059f7b6  lea edx, [ebp - 0x7c] 
0059f7b9  push edx 
0059f7ba  lea eax, [ebp - 0x34] 
0059f7bd  mov dword ptr [ebp - 0xa4], 8 
0059f7c7  mov ebx, dword ptr [ebx] 
0059f7c9  push eax 
0059f7ca  call dword ptr [0x5ea450] __vbaI2Var
0059f7d0  mov edx, dword ptr [ebp - 0xa4] 
0059f7d6  mov dword ptr [ebp - 0x244], ebx 
0059f7dc  mov ebx, dword ptr [ebp - 0x11c] 
0059f7e2  push eax 
0059f7e3  mov eax, dword ptr [ebp - 0xa0] 
0059f7e9  sub esp, 0x10 
0059f7ec  mov ecx, esp 
0059f7ee  mov dword ptr [ecx], edx 
0059f7f0  mov edx, dword ptr [ebp - 0x9c] 
0059f7f6  mov dword ptr [ecx + 4], eax 
0059f7f9  mov eax, dword ptr [ebp - 0x98] 
0059f7ff  mov dword ptr [ecx + 8], edx 
0059f802  mov dword ptr [ecx + 0xc], eax 
0059f805  mov ecx, dword ptr [ebp - 0x244] 
0059f80b  push ebx 
0059f80c  call dword ptr [ecx + 0x34] 
0059f80f  test eax, eax 
0059f811  jge 0x59f822 
0059f813  push 0x34 
0059f815  push 0x40c8d8 
0059f81a  push ebx 
0059f81b  push eax 
0059f81c  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059f822  mov edx, dword ptr [esi] 
0059f824  push 0x40c928 
0059f829  push 0 
0059f82b  push 4 
0059f82d  push esi 
0059f82e  call dword ptr [edx + 0x350] 
0059f834  push eax 
0059f835  lea eax, [ebp - 0x80] 
0059f838  push eax 
0059f839  call edi 
0059f83b  push eax 
0059f83c  lea ecx, [ebp - 0xb4] 
0059f842  push ecx 
0059f843  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0059f849  add esp, 0x10 
0059f84c  push eax 
0059f84d  call dword ptr [0x5ea3d4] __vbaCastObjVar
0059f853  push eax 
0059f854  lea edx, [ebp - 0x84] 
0059f85a  push edx 
0059f85b  call edi 
0059f85d  mov ebx, eax 
0059f85f  mov eax, dword ptr [ebp - 0x7c] 
0059f862  lea ecx, [ebp - 0x88] 
0059f868  push ecx 
0059f869  lea edx, [ebp - 0xe4] 
0059f86f  push edx 
0059f870  lea ecx, [ebp - 0xd4] 
0059f876  mov dword ptr [ebp - 0xdc], eax 
0059f87c  push ecx 
0059f87d  mov eax, 9 
0059f882  lea edx, [ebp - 0xc4] 
0059f888  push edx 
0059f889  mov dword ptr [ebp - 0x7c], 0 
0059f890  mov dword ptr [ebp - 0xe4], eax 
0059f896  mov dword ptr [ebp - 0xcc], 0x80020004 
0059f8a0  mov dword ptr [ebp - 0xd4], 0xa 
0059f8aa  mov dword ptr [ebp - 0xbc], eax 
0059f8b0  mov dword ptr [ebp - 0xc4], 2 
0059f8ba  mov eax, dword ptr [ebx] 
0059f8bc  push ebx 
0059f8bd  call dword ptr [eax + 0x2c] 
0059f8c0  test eax, eax 
0059f8c2  jge 0x59f8d3 
0059f8c4  push 0x2c 
0059f8c6  push 0x40c928 
0059f8cb  push ebx 
0059f8cc  push eax 
0059f8cd  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059f8d3  mov eax, dword ptr [ebp - 0x88] 
0059f8d9  push eax 
0059f8da  lea eax, [ebp - 0x58] 
0059f8dd  push eax 
0059f8de  mov dword ptr [ebp - 0x88], 0 
0059f8e8  call dword ptr [0x5ea478] __vbaVarSetObj
0059f8ee  lea ecx, [ebp - 0x70] 
0059f8f1  push ecx 
0059f8f2  lea edx, [ebp - 0x6c] 
0059f8f5  push edx 
0059f8f6  mov ebx, 2 
0059f8fb  push ebx 
0059f8fc  call dword ptr [0x5ea484] __vbaFreeStrList
0059f902  add esp, 0xc 
0059f905  lea eax, [ebp - 0x84] 
0059f90b  push eax 
0059f90c  lea ecx, [ebp - 0x80] 
0059f90f  push ecx 
0059f910  push ebx 
0059f911  call dword ptr [0x5ea300] __vbaFreeObjList
0059f917  add esp, 0xc 
0059f91a  lea edx, [ebp - 0xe4] 
0059f920  push edx 
0059f921  lea eax, [ebp - 0xd4] 
0059f927  push eax 
0059f928  lea ecx, [ebp - 0xc4] 
0059f92e  push ecx 
0059f92f  lea edx, [ebp - 0xb4] 
0059f935  push edx 
0059f936  lea eax, [ebp - 0xa4] 
0059f93c  push eax 
0059f93d  push 5 
0059f93f  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059f945  add esp, 0x18 
0059f948  mov eax, 1 
0059f94d  lea ecx, [ebp - 0xf4] 
0059f953  push ecx 
0059f954  mov dword ptr [ebp - 0xec], eax 
0059f95a  mov dword ptr [ebp - 0x10c], eax 
0059f960  lea edx, [ebp - 0x104] 
0059f966  push edx 
0059f967  lea eax, [ebp - 0x114] 
0059f96d  push eax 
0059f96e  lea ecx, [ebp - 0x178] 
0059f974  push ecx 
0059f975  lea edx, [ebp - 0x168] 
0059f97b  push edx 
0059f97c  lea eax, [ebp - 0x44] 
0059f97f  push eax 
0059f980  mov dword ptr [ebp - 0xf4], ebx 
0059f986  mov dword ptr [ebp - 0xfc], 0x13 
0059f990  mov dword ptr [ebp - 0x104], ebx 
0059f996  mov dword ptr [ebp - 0x114], ebx 
0059f99c  call dword ptr [0x5ea340] __vbaVarForInit
0059f9a2  test eax, eax 
0059f9a4  je 0x59fbd0 
0059f9aa  mov eax, dword ptr [0x5e136c] 
0059f9af  test eax, eax 
0059f9b1  jne 0x59f9c3 
0059f9b3  push 0x5e136c 
0059f9b8  push 0x40c8e8 
0059f9bd  call dword ptr [0x5ea460] __vbaNew2
0059f9c3  mov ecx, dword ptr [0x5e136c] 
0059f9c9  xor edx, edx 
0059f9cb  mov dx, word ptr [0x5e0088] 
0059f9d2  push 0x411344 
0059f9d7  mov dword ptr [ebp - 0x11c], ecx 
0059f9dd  push edx 
0059f9de  call dword ptr [0x5ea2b8] __vbaStrI2
0059f9e4  mov ebx, dword ptr [0x5ea4e8] 
0059f9ea  mov edx, eax 
0059f9ec  lea ecx, [ebp - 0x6c] 
0059f9ef  call ebx 
0059f9f1  push eax 
0059f9f2  call dword ptr [0x5ea318] __vbaStrCat
0059f9f8  mov edx, eax 
0059f9fa  lea ecx, [ebp - 0x70] 
0059f9fd  call ebx 
0059f9ff  push eax 
0059fa00  push 0x40c924 
0059fa05  call dword ptr [0x5ea318] __vbaStrCat
0059fa0b  mov edx, eax 
0059fa0d  lea ecx, [ebp - 0x74] 
0059fa10  call ebx 
0059fa12  push eax 
0059fa13  lea eax, [ebp - 0x44] 
0059fa16  push eax 
0059fa17  call dword ptr [0x5ea308] __vbaStrErrVarCopy
0059fa1d  mov edx, eax 
0059fa1f  lea ecx, [ebp - 0x78] 
0059fa22  call ebx 
0059fa24  push eax 
0059fa25  call dword ptr [0x5ea318] __vbaStrCat
0059fa2b  mov ecx, dword ptr [ebp - 0x11c] 
0059fa31  mov dword ptr [ebp - 0x9c], eax 
0059fa37  lea edx, [ebp - 0x7c] 
0059fa3a  push edx 
0059fa3b  lea eax, [ebp - 0x34] 
0059fa3e  mov dword ptr [ebp - 0xa4], 8 
0059fa48  mov ebx, dword ptr [ecx] 
0059fa4a  push eax 
0059fa4b  call dword ptr [0x5ea450] __vbaI2Var
0059fa51  mov edx, dword ptr [ebp - 0xa4] 
0059fa57  mov dword ptr [ebp - 0x248], ebx 
0059fa5d  mov ebx, dword ptr [ebp - 0x11c] 
0059fa63  push eax 
0059fa64  mov eax, dword ptr [ebp - 0xa0] 
0059fa6a  sub esp, 0x10 
0059fa6d  mov ecx, esp 
0059fa6f  mov dword ptr [ecx], edx 
0059fa71  mov edx, dword ptr [ebp - 0x9c] 
0059fa77  mov dword ptr [ecx + 4], eax 
0059fa7a  mov eax, dword ptr [ebp - 0x98] 
0059fa80  mov dword ptr [ecx + 8], edx 
0059fa83  mov dword ptr [ecx + 0xc], eax 
0059fa86  mov ecx, dword ptr [ebp - 0x248] 
0059fa8c  push ebx 
0059fa8d  call dword ptr [ecx + 0x34] 
0059fa90  test eax, eax 
0059fa92  jge 0x59faa3 
0059fa94  push 0x34 
0059fa96  push 0x40c8d8 
0059fa9b  push ebx 
0059fa9c  push eax 
0059fa9d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059faa3  mov edx, dword ptr [esi] 
0059faa5  push 0x40c928 
0059faaa  push 0 
0059faac  push 4 
0059faae  push esi 
0059faaf  call dword ptr [edx + 0x34c] 
0059fab5  push eax 
0059fab6  lea eax, [ebp - 0x80] 
0059fab9  push eax 
0059faba  call edi 
0059fabc  push eax 
0059fabd  lea ecx, [ebp - 0xb4] 
0059fac3  push ecx 
0059fac4  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0059faca  add esp, 0x10 
0059facd  push eax 
0059face  call dword ptr [0x5ea3d4] __vbaCastObjVar
0059fad4  push eax 
0059fad5  lea edx, [ebp - 0x84] 
0059fadb  push edx 
0059fadc  call edi 
0059fade  lea ecx, [ebp - 0x88] 
0059fae4  push ecx 
0059fae5  lea edx, [ebp - 0xd4] 
0059faeb  push edx 
0059faec  mov ebx, eax 
0059faee  mov eax, dword ptr [ebp - 0x7c] 
0059faf1  lea ecx, [ebp - 0xc4] 
0059faf7  push ecx 
0059faf8  lea edx, [ebp - 0x44] 
0059fafb  push edx 
0059fafc  mov dword ptr [ebp - 0x7c], 0 
0059fb03  mov dword ptr [ebp - 0xcc], eax 
0059fb09  mov dword ptr [ebp - 0xd4], 9 
0059fb13  mov dword ptr [ebp - 0xbc], 0x80020004 
0059fb1d  mov dword ptr [ebp - 0xc4], 0xa 
0059fb27  mov eax, dword ptr [ebx] 
0059fb29  push ebx 
0059fb2a  call dword ptr [eax + 0x2c] 
0059fb2d  test eax, eax 
0059fb2f  jge 0x59fb40 
0059fb31  push 0x2c 
0059fb33  push 0x40c928 
0059fb38  push ebx 
0059fb39  push eax 
0059fb3a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059fb40  mov eax, dword ptr [ebp - 0x88] 
0059fb46  push eax 
0059fb47  lea eax, [ebp - 0x58] 
0059fb4a  push eax 
0059fb4b  mov dword ptr [ebp - 0x88], 0 
0059fb55  call dword ptr [0x5ea478] __vbaVarSetObj
0059fb5b  lea ecx, [ebp - 0x78] 
0059fb5e  push ecx 
0059fb5f  lea edx, [ebp - 0x74] 
0059fb62  push edx 
0059fb63  lea eax, [ebp - 0x70] 
0059fb66  push eax 
0059fb67  lea ecx, [ebp - 0x6c] 
0059fb6a  push ecx 
0059fb6b  push 4 
0059fb6d  call dword ptr [0x5ea484] __vbaFreeStrList
0059fb73  add esp, 0x14 
0059fb76  lea edx, [ebp - 0x84] 
0059fb7c  push edx 
0059fb7d  lea eax, [ebp - 0x80] 
0059fb80  push eax 
0059fb81  push 2 
0059fb83  call dword ptr [0x5ea300] __vbaFreeObjList
0059fb89  add esp, 0xc 
0059fb8c  lea ecx, [ebp - 0xd4] 
0059fb92  push ecx 
0059fb93  lea edx, [ebp - 0xc4] 
0059fb99  push edx 
0059fb9a  lea eax, [ebp - 0xb4] 
0059fba0  push eax 
0059fba1  lea ecx, [ebp - 0xa4] 
0059fba7  push ecx 
0059fba8  push 4 
0059fbaa  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059fbb0  add esp, 0x14 
0059fbb3  lea edx, [ebp - 0x178] 
0059fbb9  push edx 
0059fbba  lea eax, [ebp - 0x168] 
0059fbc0  push eax 
0059fbc1  lea ecx, [ebp - 0x44] 
0059fbc4  push ecx 
0059fbc5  call dword ptr [0x5ea508] __vbaVarForNext
0059fbcb  jmp 0x59f9a2 
0059fbd0  mov edx, dword ptr [esi] 
0059fbd2  push esi 
0059fbd3  call dword ptr [edx + 0x33c] 
0059fbd9  push eax 
0059fbda  lea eax, [ebp - 0x8c] 
0059fbe0  push eax 
0059fbe1  call edi 
0059fbe3  lea edx, [ebp - 0x90] 
0059fbe9  push edx 
0059fbea  mov ebx, eax 
0059fbec  mov ecx, dword ptr [ebx] 
0059fbee  push 1 
0059fbf0  push ebx 
0059fbf1  call dword ptr [ecx + 0x40] 
0059fbf4  test eax, eax 
0059fbf6  jge 0x59fc07 
0059fbf8  push 0x40 
0059fbfa  push 0x40dadc 
0059fbff  push ebx 
0059fc00  push eax 
0059fc01  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059fc07  mov eax, dword ptr [ebp - 0x90] 
0059fc0d  mov ecx, dword ptr [esi] 
0059fc0f  push 0x40c928 
0059fc14  push 0 
0059fc16  push 4 
0059fc18  push esi 
0059fc19  mov dword ptr [ebp - 0x134], eax 
0059fc1f  call dword ptr [ecx + 0x350] 
0059fc25  push eax 
0059fc26  lea edx, [ebp - 0x7c] 
0059fc29  push edx 
0059fc2a  call edi 
0059fc2c  push eax 
0059fc2d  lea eax, [ebp - 0xa4] 
0059fc33  push eax 
0059fc34  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0059fc3a  add esp, 0x10 
0059fc3d  push eax 
0059fc3e  call dword ptr [0x5ea3d4] __vbaCastObjVar
0059fc44  push eax 
0059fc45  lea ecx, [ebp - 0x80] 
0059fc48  push ecx 
0059fc49  call edi 
0059fc4b  mov ebx, eax 
0059fc4d  mov eax, 2 
0059fc52  mov dword ptr [ebp - 0xac], eax 
0059fc58  mov dword ptr [ebp - 0xb4], eax 
0059fc5e  mov edx, dword ptr [ebx] 
0059fc60  lea eax, [ebp - 0x84] 
0059fc66  push eax 
0059fc67  lea ecx, [ebp - 0xb4] 
0059fc6d  push ecx 
0059fc6e  push ebx 
0059fc6f  call dword ptr [edx + 0x24] 
0059fc72  test eax, eax 
0059fc74  jge 0x59fc85 
0059fc76  push 0x24 
0059fc78  push 0x40c928 
0059fc7d  push ebx 
0059fc7e  push eax 
0059fc7f  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059fc85  mov eax, dword ptr [ebp - 0x84] 
0059fc8b  mov edx, dword ptr [eax] 
0059fc8d  lea ecx, [ebp - 0x88] 
0059fc93  push ecx 
0059fc94  push eax 
0059fc95  mov ebx, eax 
0059fc97  call dword ptr [edx + 0x34] 
0059fc9a  test eax, eax 
0059fc9c  jge 0x59fcad 
0059fc9e  push 0x34 
0059fca0  push 0x40c970 
0059fca5  push ebx 
0059fca6  push eax 
0059fca7  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059fcad  mov eax, dword ptr [ebp - 0x88] 
0059fcb3  mov edx, dword ptr [ebp - 0x134] 
0059fcb9  push eax 
0059fcba  lea eax, [ebp - 0x94] 
0059fcc0  mov dword ptr [ebp - 0x88], 0 
0059fcca  mov ebx, dword ptr [edx] 
0059fccc  push eax 
0059fccd  call edi 
0059fccf  mov dword ptr [ebp - 0x24c], ebx 
0059fcd5  mov ebx, dword ptr [ebp - 0x134] 
0059fcdb  mov ecx, dword ptr [ebp - 0x24c] 
0059fce1  push eax 
0059fce2  push ebx 
0059fce3  call dword ptr [ecx + 0x5c] 
0059fce6  test eax, eax 
0059fce8  jge 0x59fcf9 
0059fcea  push 0x5c 
0059fcec  push 0x40c980 
0059fcf1  push ebx 
0059fcf2  push eax 
0059fcf3  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059fcf9  lea edx, [ebp - 0x90] 
0059fcff  push edx 
0059fd00  lea eax, [ebp - 0x94] 
0059fd06  push eax 
0059fd07  lea ecx, [ebp - 0x8c] 
0059fd0d  push ecx 
0059fd0e  lea edx, [ebp - 0x84] 
0059fd14  push edx 
0059fd15  lea eax, [ebp - 0x80] 
0059fd18  push eax 
0059fd19  lea ecx, [ebp - 0x7c] 
0059fd1c  push ecx 
0059fd1d  push 6 
0059fd1f  call dword ptr [0x5ea300] __vbaFreeObjList
0059fd25  add esp, 0x1c 
0059fd28  lea edx, [ebp - 0xb4] 
0059fd2e  push edx 
0059fd2f  lea eax, [ebp - 0xa4] 
0059fd35  push eax 
0059fd36  push 2 
0059fd38  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059fd3e  mov ecx, dword ptr [esi] 
0059fd40  add esp, 0xc 
0059fd43  push esi 
0059fd44  call dword ptr [ecx + 0x33c] 
0059fd4a  push eax 
0059fd4b  lea edx, [ebp - 0x8c] 
0059fd51  push edx 
0059fd52  call edi 
0059fd54  lea ecx, [ebp - 0x90] 
0059fd5a  push ecx 
0059fd5b  mov ebx, eax 
0059fd5d  mov eax, dword ptr [ebx] 
0059fd5f  push 0 
0059fd61  push ebx 
0059fd62  call dword ptr [eax + 0x40] 
0059fd65  test eax, eax 
0059fd67  jge 0x59fd78 
0059fd69  push 0x40 
0059fd6b  push 0x40dadc 
0059fd70  push ebx 
0059fd71  push eax 
0059fd72  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059fd78  mov edx, dword ptr [ebp - 0x90] 
0059fd7e  mov eax, dword ptr [esi] 
0059fd80  push 0x40c928 
0059fd85  push 0 
0059fd87  push 4 
0059fd89  push esi 
0059fd8a  mov dword ptr [ebp - 0x134], edx 
0059fd90  call dword ptr [eax + 0x350] 
0059fd96  push eax 
0059fd97  lea ecx, [ebp - 0x7c] 
0059fd9a  push ecx 
0059fd9b  call edi 
0059fd9d  push eax 
0059fd9e  lea edx, [ebp - 0xa4] 
0059fda4  push edx 
0059fda5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0059fdab  add esp, 0x10 
0059fdae  push eax 
0059fdaf  call dword ptr [0x5ea3d4] __vbaCastObjVar
0059fdb5  push eax 
0059fdb6  lea eax, [ebp - 0x80] 
0059fdb9  push eax 
0059fdba  call edi 
0059fdbc  mov ebx, eax 
0059fdbe  lea edx, [ebp - 0x84] 
0059fdc4  push edx 
0059fdc5  lea eax, [ebp - 0xb4] 
0059fdcb  push eax 
0059fdcc  mov dword ptr [ebp - 0xac], 3 
0059fdd6  mov dword ptr [ebp - 0xb4], 2 
0059fde0  mov ecx, dword ptr [ebx] 
0059fde2  push ebx 
0059fde3  call dword ptr [ecx + 0x24] 
0059fde6  test eax, eax 
0059fde8  jge 0x59fdf9 
0059fdea  push 0x24 
0059fdec  push 0x40c928 
0059fdf1  push ebx 
0059fdf2  push eax 
0059fdf3  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059fdf9  mov eax, dword ptr [ebp - 0x84] 
0059fdff  mov ecx, dword ptr [eax] 
0059fe01  lea edx, [ebp - 0x88] 
0059fe07  push edx 
0059fe08  push eax 
0059fe09  mov ebx, eax 
0059fe0b  call dword ptr [ecx + 0x34] 
0059fe0e  test eax, eax 
0059fe10  jge 0x59fe21 
0059fe12  push 0x34 
0059fe14  push 0x40c970 
0059fe19  push ebx 
0059fe1a  push eax 
0059fe1b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059fe21  mov eax, dword ptr [ebp - 0x88] 
0059fe27  mov ecx, dword ptr [ebp - 0x134] 
0059fe2d  push eax 
0059fe2e  lea edx, [ebp - 0x94] 
0059fe34  mov dword ptr [ebp - 0x88], 0 
0059fe3e  mov ebx, dword ptr [ecx] 
0059fe40  push edx 
0059fe41  call edi 
0059fe43  push eax 
0059fe44  mov dword ptr [ebp - 0x250], ebx 
0059fe4a  mov ebx, dword ptr [ebp - 0x134] 
0059fe50  mov eax, dword ptr [ebp - 0x250] 
0059fe56  push ebx 
0059fe57  call dword ptr [eax + 0x5c] 
0059fe5a  test eax, eax 
0059fe5c  jge 0x59fe6d 
0059fe5e  push 0x5c 
0059fe60  push 0x40c980 
0059fe65  push ebx 
0059fe66  push eax 
0059fe67  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059fe6d  lea ecx, [ebp - 0x90] 
0059fe73  push ecx 
0059fe74  lea edx, [ebp - 0x94] 
0059fe7a  push edx 
0059fe7b  lea eax, [ebp - 0x8c] 
0059fe81  push eax 
0059fe82  lea ecx, [ebp - 0x84] 
0059fe88  push ecx 
0059fe89  lea edx, [ebp - 0x80] 
0059fe8c  push edx 
0059fe8d  lea eax, [ebp - 0x7c] 
0059fe90  push eax 
0059fe91  push 6 
0059fe93  call dword ptr [0x5ea300] __vbaFreeObjList
0059fe99  add esp, 0x1c 
0059fe9c  lea ecx, [ebp - 0xb4] 
0059fea2  push ecx 
0059fea3  lea edx, [ebp - 0xa4] 
0059fea9  push edx 
0059feaa  push 2 
0059feac  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059feb2  mov eax, dword ptr [esi] 
0059feb4  add esp, 0xc 
0059feb7  push esi 
0059feb8  call dword ptr [eax + 0x33c] 
0059febe  push eax 
0059febf  lea ecx, [ebp - 0x8c] 
0059fec5  push ecx 
0059fec6  call edi 
0059fec8  mov ebx, eax 
0059feca  mov edx, dword ptr [ebx] 
0059fecc  lea eax, [ebp - 0x90] 
0059fed2  push eax 
0059fed3  push 2 
0059fed5  push ebx 
0059fed6  call dword ptr [edx + 0x40] 
0059fed9  test eax, eax 
0059fedb  jge 0x59feec 
0059fedd  push 0x40 
0059fedf  push 0x40dadc 
0059fee4  push ebx 
0059fee5  push eax 
0059fee6  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059feec  mov ecx, dword ptr [ebp - 0x90] 
0059fef2  mov edx, dword ptr [esi] 
0059fef4  push 0x40c928 
0059fef9  push 0 
0059fefb  push 4 
0059fefd  push esi 
0059fefe  mov dword ptr [ebp - 0x134], ecx 
0059ff04  call dword ptr [edx + 0x350] 
0059ff0a  push eax 
0059ff0b  lea eax, [ebp - 0x7c] 
0059ff0e  push eax 
0059ff0f  call edi 
0059ff11  push eax 
0059ff12  lea ecx, [ebp - 0xa4] 
0059ff18  push ecx 
0059ff19  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0059ff1f  add esp, 0x10 
0059ff22  push eax 
0059ff23  call dword ptr [0x5ea3d4] __vbaCastObjVar
0059ff29  push eax 
0059ff2a  lea edx, [ebp - 0x80] 
0059ff2d  push edx 
0059ff2e  call edi 
0059ff30  lea ecx, [ebp - 0x84] 
0059ff36  push ecx 
0059ff37  lea edx, [ebp - 0xb4] 
0059ff3d  mov ebx, eax 
0059ff3f  push edx 
0059ff40  mov dword ptr [ebp - 0xac], 5 
0059ff4a  mov dword ptr [ebp - 0xb4], 2 
0059ff54  mov eax, dword ptr [ebx] 
0059ff56  push ebx 
0059ff57  call dword ptr [eax + 0x24] 
0059ff5a  test eax, eax 
0059ff5c  jge 0x59ff6d 
0059ff5e  push 0x24 
0059ff60  push 0x40c928 
0059ff65  push ebx 
0059ff66  push eax 
0059ff67  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059ff6d  mov eax, dword ptr [ebp - 0x84] 
0059ff73  mov ecx, dword ptr [eax] 
0059ff75  lea edx, [ebp - 0x88] 
0059ff7b  push edx 
0059ff7c  push eax 
0059ff7d  mov ebx, eax 
0059ff7f  call dword ptr [ecx + 0x34] 
0059ff82  test eax, eax 
0059ff84  jge 0x59ff95 
0059ff86  push 0x34 
0059ff88  push 0x40c970 
0059ff8d  push ebx 
0059ff8e  push eax 
0059ff8f  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059ff95  mov eax, dword ptr [ebp - 0x88] 
0059ff9b  mov ecx, dword ptr [ebp - 0x134] 
0059ffa1  push eax 
0059ffa2  lea edx, [ebp - 0x94] 
0059ffa8  mov dword ptr [ebp - 0x88], 0 
0059ffb2  mov ebx, dword ptr [ecx] 
0059ffb4  push edx 
0059ffb5  call edi 
0059ffb7  push eax 
0059ffb8  mov dword ptr [ebp - 0x254], ebx 
0059ffbe  mov ebx, dword ptr [ebp - 0x134] 
0059ffc4  mov eax, dword ptr [ebp - 0x254] 
0059ffca  push ebx 
0059ffcb  call dword ptr [eax + 0x5c] 
0059ffce  test eax, eax 
0059ffd0  jge 0x59ffe5 
0059ffd2  push 0x5c 
0059ffd4  push 0x40c980 
0059ffd9  push ebx 
0059ffda  mov ebx, dword ptr [0x5ea324] 
0059ffe0  push eax 
0059ffe1  call ebx 
0059ffe3  jmp 0x59ffeb 
0059ffe5  mov ebx, dword ptr [0x5ea324] 
0059ffeb  lea ecx, [ebp - 0x90] 
0059fff1  push ecx 
0059fff2  lea edx, [ebp - 0x94] 
0059fff8  push edx 
0059fff9  lea eax, [ebp - 0x8c] 
0059ffff  push eax 
005a0000  lea ecx, [ebp - 0x84] 
005a0006  push ecx 
005a0007  lea edx, [ebp - 0x80] 
005a000a  push edx 
005a000b  lea eax, [ebp - 0x7c] 
005a000e  push eax 
005a000f  push 6 
005a0011  call dword ptr [0x5ea300] __vbaFreeObjList
005a0017  add esp, 0x1c 
005a001a  lea ecx, [ebp - 0xb4] 
005a0020  push ecx 
005a0021  lea edx, [ebp - 0xa4] 
005a0027  push edx 
005a0028  push 2 
005a002a  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a0030  add esp, 0xc 
005a0033  cmp word ptr [0x5e0088], 0x320 
005a003c  jne 0x5a066c 
005a0042  mov eax, dword ptr [esi] 
005a0044  push esi 
005a0045  call dword ptr [eax + 0x33c] 
005a004b  push eax 
005a004c  lea ecx, [ebp - 0x84] 
005a0052  push ecx 
005a0053  call edi 
005a0055  mov edx, dword ptr [eax] 
005a0057  lea ecx, [ebp - 0x88] 
005a005d  push ecx 
005a005e  push 0 
005a0060  push eax 
005a0061  mov dword ptr [ebp - 0x12c], eax 
005a0067  call dword ptr [edx + 0x40] 
005a006a  test eax, eax 
005a006c  jge 0x5a007f 
005a006e  mov edx, dword ptr [ebp - 0x12c] 
005a0074  push 0x40 
005a0076  push 0x40dadc 
005a007b  push edx 
005a007c  push eax 
005a007d  call ebx 
005a007f  mov eax, dword ptr [ebp - 0x88] 
005a0085  mov ecx, dword ptr [esi] 
005a0087  push esi 
005a0088  mov dword ptr [ebp - 0x134], eax 
005a008e  call dword ptr [ecx + 0x33c] 
005a0094  push eax 
005a0095  lea edx, [ebp - 0x7c] 
005a0098  push edx 
005a0099  call edi 
005a009b  mov ecx, dword ptr [eax] 
005a009d  lea edx, [ebp - 0x80] 
005a00a0  push edx 
005a00a1  push 0 
005a00a3  push eax 
005a00a4  mov dword ptr [ebp - 0x11c], eax 
005a00aa  call dword ptr [ecx + 0x40] 
005a00ad  test eax, eax 
005a00af  jge 0x5a00c2 
005a00b1  mov ecx, dword ptr [ebp - 0x11c] 
005a00b7  push 0x40 
005a00b9  push 0x40dadc 
005a00be  push ecx 
005a00bf  push eax 
005a00c0  call ebx 
005a00c2  mov eax, dword ptr [ebp - 0x80] 
005a00c5  mov edx, dword ptr [eax] 
005a00c7  lea ecx, [ebp - 0x118] 
005a00cd  push ecx 
005a00ce  push eax 
005a00cf  mov dword ptr [ebp - 0x124], eax 
005a00d5  call dword ptr [edx + 0x60] 
005a00d8  test eax, eax 
005a00da  jge 0x5a00ed 
005a00dc  mov edx, dword ptr [ebp - 0x124] 
005a00e2  push 0x60 
005a00e4  push 0x40c980 
005a00e9  push edx 
005a00ea  push eax 
005a00eb  call ebx 
005a00ed  fld dword ptr [ebp - 0x118] 
005a00f3  mov ecx, dword ptr [ebp - 0x134] 
005a00f9  fsub dword ptr [0x401c00] 
005a00ff  mov edx, dword ptr [ecx] 
005a0101  push ecx 
005a0102  fnstsw ax 
005a0104  test al, 0xd 
005a0106  jne 0x5a28d6 
005a010c  fstp dword ptr [esp] 
005a010f  push ecx 
005a0110  call dword ptr [edx + 0x64] 
005a0113  test eax, eax 
005a0115  jge 0x5a0128 
005a0117  mov ecx, dword ptr [ebp - 0x134] 
005a011d  push 0x64 
005a011f  push 0x40c980 
005a0124  push ecx 
005a0125  push eax 
005a0126  call ebx 
005a0128  lea edx, [ebp - 0x88] 
005a012e  push edx 
005a012f  lea eax, [ebp - 0x84] 
005a0135  push eax 
005a0136  lea ecx, [ebp - 0x80] 
005a0139  push ecx 
005a013a  lea edx, [ebp - 0x7c] 
005a013d  push edx 
005a013e  push 4 
005a0140  call dword ptr [0x5ea300] __vbaFreeObjList
005a0146  mov eax, dword ptr [esi] 
005a0148  add esp, 0x14 
005a014b  push esi 
005a014c  call dword ptr [eax + 0x33c] 
005a0152  push eax 
005a0153  lea ecx, [ebp - 0x84] 
005a0159  push ecx 
005a015a  call edi 
005a015c  mov edx, dword ptr [eax] 
005a015e  lea ecx, [ebp - 0x88] 
005a0164  push ecx 
005a0165  push 1 
005a0167  push eax 
005a0168  mov dword ptr [ebp - 0x12c], eax 
005a016e  call dword ptr [edx + 0x40] 
005a0171  test eax, eax 
005a0173  jge 0x5a0186 
005a0175  mov edx, dword ptr [ebp - 0x12c] 
005a017b  push 0x40 
005a017d  push 0x40dadc 
005a0182  push edx 
005a0183  push eax 
005a0184  call ebx 
005a0186  mov eax, dword ptr [ebp - 0x88] 
005a018c  mov ecx, dword ptr [esi] 
005a018e  push esi 
005a018f  mov dword ptr [ebp - 0x134], eax 
005a0195  call dword ptr [ecx + 0x33c] 
005a019b  push eax 
005a019c  lea edx, [ebp - 0x7c] 
005a019f  push edx 
005a01a0  call edi 
005a01a2  mov ecx, dword ptr [eax] 
005a01a4  lea edx, [ebp - 0x80] 
005a01a7  push edx 
005a01a8  push 1 
005a01aa  push eax 
005a01ab  mov dword ptr [ebp - 0x11c], eax 
005a01b1  call dword ptr [ecx + 0x40] 
005a01b4  test eax, eax 
005a01b6  jge 0x5a01c9 
005a01b8  mov ecx, dword ptr [ebp - 0x11c] 
005a01be  push 0x40 
005a01c0  push 0x40dadc 
005a01c5  push ecx 
005a01c6  push eax 
005a01c7  call ebx 
005a01c9  mov eax, dword ptr [ebp - 0x80] 
005a01cc  mov edx, dword ptr [eax] 
005a01ce  lea ecx, [ebp - 0x118] 
005a01d4  push ecx 
005a01d5  push eax 
005a01d6  mov dword ptr [ebp - 0x124], eax 
005a01dc  call dword ptr [edx + 0x60] 
005a01df  test eax, eax 
005a01e1  jge 0x5a01f4 
005a01e3  mov edx, dword ptr [ebp - 0x124] 
005a01e9  push 0x60 
005a01eb  push 0x40c980 
005a01f0  push edx 
005a01f1  push eax 
005a01f2  call ebx 
005a01f4  fld dword ptr [ebp - 0x118] 
005a01fa  mov ecx, dword ptr [ebp - 0x134] 
005a0200  fsub dword ptr [0x401c00] 
005a0206  mov edx, dword ptr [ecx] 
005a0208  push ecx 
005a0209  fnstsw ax 
005a020b  test al, 0xd 
005a020d  jne 0x5a28d6 
005a0213  fstp dword ptr [esp] 
005a0216  push ecx 
005a0217  call dword ptr [edx + 0x64] 
005a021a  test eax, eax 
005a021c  jge 0x5a022f 
005a021e  mov ecx, dword ptr [ebp - 0x134] 
005a0224  push 0x64 
005a0226  push 0x40c980 
005a022b  push ecx 
005a022c  push eax 
005a022d  call ebx 
005a022f  lea edx, [ebp - 0x88] 
005a0235  push edx 
005a0236  lea eax, [ebp - 0x84] 
005a023c  push eax 
005a023d  lea ecx, [ebp - 0x80] 
005a0240  push ecx 
005a0241  lea edx, [ebp - 0x7c] 
005a0244  push edx 
005a0245  push 4 
005a0247  call dword ptr [0x5ea300] __vbaFreeObjList
005a024d  mov eax, dword ptr [esi] 
005a024f  add esp, 0x14 
005a0252  push esi 
005a0253  call dword ptr [eax + 0x33c] 
005a0259  push eax 
005a025a  lea ecx, [ebp - 0x84] 
005a0260  push ecx 
005a0261  call edi 
005a0263  mov edx, dword ptr [eax] 
005a0265  lea ecx, [ebp - 0x88] 
005a026b  push ecx 
005a026c  push 2 
005a026e  push eax 
005a026f  mov dword ptr [ebp - 0x12c], eax 
005a0275  call dword ptr [edx + 0x40] 
005a0278  test eax, eax 
005a027a  jge 0x5a028d 
005a027c  mov edx, dword ptr [ebp - 0x12c] 
005a0282  push 0x40 
005a0284  push 0x40dadc 
005a0289  push edx 
005a028a  push eax 
005a028b  call ebx 
005a028d  mov eax, dword ptr [ebp - 0x88] 
005a0293  mov ecx, dword ptr [esi] 
005a0295  push esi 
005a0296  mov dword ptr [ebp - 0x134], eax 
005a029c  call dword ptr [ecx + 0x33c] 
005a02a2  push eax 
005a02a3  lea edx, [ebp - 0x7c] 
005a02a6  push edx 
005a02a7  call edi 
005a02a9  mov ecx, dword ptr [eax] 
005a02ab  lea edx, [ebp - 0x80] 
005a02ae  push edx 
005a02af  push 2 
005a02b1  push eax 
005a02b2  mov dword ptr [ebp - 0x11c], eax 
005a02b8  call dword ptr [ecx + 0x40] 
005a02bb  test eax, eax 
005a02bd  jge 0x5a02d0 
005a02bf  mov ecx, dword ptr [ebp - 0x11c] 
005a02c5  push 0x40 
005a02c7  push 0x40dadc 
005a02cc  push ecx 
005a02cd  push eax 
005a02ce  call ebx 
005a02d0  mov eax, dword ptr [ebp - 0x80] 
005a02d3  mov edx, dword ptr [eax] 
005a02d5  lea ecx, [ebp - 0x118] 
005a02db  push ecx 
005a02dc  push eax 
005a02dd  mov dword ptr [ebp - 0x124], eax 
005a02e3  call dword ptr [edx + 0x60] 
005a02e6  test eax, eax 
005a02e8  jge 0x5a02fb 
005a02ea  mov edx, dword ptr [ebp - 0x124] 
005a02f0  push 0x60 
005a02f2  push 0x40c980 
005a02f7  push edx 
005a02f8  push eax 
005a02f9  call ebx 
005a02fb  fld dword ptr [ebp - 0x118] 
005a0301  mov ecx, dword ptr [ebp - 0x134] 
005a0307  fsub dword ptr [0x401c00] 
005a030d  mov edx, dword ptr [ecx] 
005a030f  push ecx 
005a0310  fnstsw ax 
005a0312  test al, 0xd 
005a0314  jne 0x5a28d6 
005a031a  fstp dword ptr [esp] 
005a031d  push ecx 
005a031e  call dword ptr [edx + 0x64] 
005a0321  test eax, eax 
005a0323  jge 0x5a0336 
005a0325  mov ecx, dword ptr [ebp - 0x134] 
005a032b  push 0x64 
005a032d  push 0x40c980 
005a0332  push ecx 
005a0333  push eax 
005a0334  call ebx 
005a0336  lea edx, [ebp - 0x88] 
005a033c  push edx 
005a033d  lea eax, [ebp - 0x84] 
005a0343  push eax 
005a0344  lea ecx, [ebp - 0x80] 
005a0347  push ecx 
005a0348  lea edx, [ebp - 0x7c] 
005a034b  push edx 
005a034c  push 4 
005a034e  call dword ptr [0x5ea300] __vbaFreeObjList
005a0354  mov eax, dword ptr [esi] 
005a0356  add esp, 0x14 
005a0359  push esi 
005a035a  call dword ptr [eax + 0x33c] 
005a0360  push eax 
005a0361  lea ecx, [ebp - 0x84] 
005a0367  push ecx 
005a0368  call edi 
005a036a  mov edx, dword ptr [eax] 
005a036c  lea ecx, [ebp - 0x88] 
005a0372  push ecx 
005a0373  push 0 
005a0375  push eax 
005a0376  mov dword ptr [ebp - 0x12c], eax 
005a037c  call dword ptr [edx + 0x40] 
005a037f  test eax, eax 
005a0381  jge 0x5a0394 
005a0383  mov edx, dword ptr [ebp - 0x12c] 
005a0389  push 0x40 
005a038b  push 0x40dadc 
005a0390  push edx 
005a0391  push eax 
005a0392  call ebx 
005a0394  mov eax, dword ptr [ebp - 0x88] 
005a039a  mov ecx, dword ptr [esi] 
005a039c  push esi 
005a039d  mov dword ptr [ebp - 0x134], eax 
005a03a3  call dword ptr [ecx + 0x33c] 
005a03a9  push eax 
005a03aa  lea edx, [ebp - 0x7c] 
005a03ad  push edx 
005a03ae  call edi 
005a03b0  mov ecx, dword ptr [eax] 
005a03b2  lea edx, [ebp - 0x80] 
005a03b5  push edx 
005a03b6  push 0 
005a03b8  push eax 
005a03b9  mov dword ptr [ebp - 0x11c], eax 
005a03bf  call dword ptr [ecx + 0x40] 
005a03c2  test eax, eax 
005a03c4  jge 0x5a03d7 
005a03c6  mov ecx, dword ptr [ebp - 0x11c] 
005a03cc  push 0x40 
005a03ce  push 0x40dadc 
005a03d3  push ecx 
005a03d4  push eax 
005a03d5  call ebx 
005a03d7  mov eax, dword ptr [ebp - 0x80] 
005a03da  mov edx, dword ptr [eax] 
005a03dc  lea ecx, [ebp - 0x118] 
005a03e2  push ecx 
005a03e3  push eax 
005a03e4  mov dword ptr [ebp - 0x124], eax 
005a03ea  call dword ptr [edx + 0x68] 
005a03ed  test eax, eax 
005a03ef  jge 0x5a0402 
005a03f1  mov edx, dword ptr [ebp - 0x124] 
005a03f7  push 0x68 
005a03f9  push 0x40c980 
005a03fe  push edx 
005a03ff  push eax 
005a0400  call ebx 
005a0402  fld dword ptr [ebp - 0x118] 
005a0408  mov ecx, dword ptr [ebp - 0x134] 
005a040e  fsub dword ptr [0x401c04] 
005a0414  mov edx, dword ptr [ecx] 
005a0416  push ecx 
005a0417  fnstsw ax 
005a0419  test al, 0xd 
005a041b  jne 0x5a28d6 
005a0421  fstp dword ptr [esp] 
005a0424  push ecx 
005a0425  call dword ptr [edx + 0x6c] 
005a0428  test eax, eax 
005a042a  jge 0x5a043d 
005a042c  mov ecx, dword ptr [ebp - 0x134] 
005a0432  push 0x6c 
005a0434  push 0x40c980 
005a0439  push ecx 
005a043a  push eax 
005a043b  call ebx 
005a043d  lea edx, [ebp - 0x88] 
005a0443  push edx 
005a0444  lea eax, [ebp - 0x84] 
005a044a  push eax 
005a044b  lea ecx, [ebp - 0x80] 
005a044e  push ecx 
005a044f  lea edx, [ebp - 0x7c] 
005a0452  push edx 
005a0453  push 4 
005a0455  call dword ptr [0x5ea300] __vbaFreeObjList
005a045b  mov eax, dword ptr [esi] 
005a045d  add esp, 0x14 
005a0460  push esi 
005a0461  call dword ptr [eax + 0x33c] 
005a0467  push eax 
005a0468  lea ecx, [ebp - 0x84] 
005a046e  push ecx 
005a046f  call edi 
005a0471  mov edx, dword ptr [eax] 
005a0473  lea ecx, [ebp - 0x88] 
005a0479  push ecx 
005a047a  push 1 
005a047c  push eax 
005a047d  mov dword ptr [ebp - 0x12c], eax 
005a0483  call dword ptr [edx + 0x40] 
005a0486  test eax, eax 
005a0488  jge 0x5a049b 
005a048a  mov edx, dword ptr [ebp - 0x12c] 
005a0490  push 0x40 
005a0492  push 0x40dadc 
005a0497  push edx 
005a0498  push eax 
005a0499  call ebx 
005a049b  mov eax, dword ptr [ebp - 0x88] 
005a04a1  mov ecx, dword ptr [esi] 
005a04a3  push esi 
005a04a4  mov dword ptr [ebp - 0x134], eax 
005a04aa  call dword ptr [ecx + 0x33c] 
005a04b0  push eax 
005a04b1  lea edx, [ebp - 0x7c] 
005a04b4  push edx 
005a04b5  call edi 
005a04b7  mov ecx, dword ptr [eax] 
005a04b9  lea edx, [ebp - 0x80] 
005a04bc  push edx 
005a04bd  push 1 
005a04bf  push eax 
005a04c0  mov dword ptr [ebp - 0x11c], eax 
005a04c6  call dword ptr [ecx + 0x40] 
005a04c9  test eax, eax 
005a04cb  jge 0x5a04de 
005a04cd  mov ecx, dword ptr [ebp - 0x11c] 
005a04d3  push 0x40 
005a04d5  push 0x40dadc 
005a04da  push ecx 
005a04db  push eax 
005a04dc  call ebx 
005a04de  mov eax, dword ptr [ebp - 0x80] 
005a04e1  mov edx, dword ptr [eax] 
005a04e3  lea ecx, [ebp - 0x118] 
005a04e9  push ecx 
005a04ea  push eax 
005a04eb  mov dword ptr [ebp - 0x124], eax 
005a04f1  call dword ptr [edx + 0x68] 
005a04f4  test eax, eax 
005a04f6  jge 0x5a0509 
005a04f8  mov edx, dword ptr [ebp - 0x124] 
005a04fe  push 0x68 
005a0500  push 0x40c980 
005a0505  push edx 
005a0506  push eax 
005a0507  call ebx 
005a0509  fld dword ptr [ebp - 0x118] 
005a050f  mov ecx, dword ptr [ebp - 0x134] 
005a0515  fsub dword ptr [0x401c04] 
005a051b  mov edx, dword ptr [ecx] 
005a051d  push ecx 
005a051e  fnstsw ax 
005a0520  test al, 0xd 
005a0522  jne 0x5a28d6 
005a0528  fstp dword ptr [esp] 
005a052b  push ecx 
005a052c  call dword ptr [edx + 0x6c] 
005a052f  test eax, eax 
005a0531  jge 0x5a0544 
005a0533  mov ecx, dword ptr [ebp - 0x134] 
005a0539  push 0x6c 
005a053b  push 0x40c980 
005a0540  push ecx 
005a0541  push eax 
005a0542  call ebx 
005a0544  lea edx, [ebp - 0x88] 
005a054a  push edx 
005a054b  lea eax, [ebp - 0x84] 
005a0551  push eax 
005a0552  lea ecx, [ebp - 0x80] 
005a0555  push ecx 
005a0556  lea edx, [ebp - 0x7c] 
005a0559  push edx 
005a055a  push 4 
005a055c  call dword ptr [0x5ea300] __vbaFreeObjList
005a0562  mov eax, dword ptr [esi] 
005a0564  add esp, 0x14 
005a0567  push esi 
005a0568  call dword ptr [eax + 0x33c] 
005a056e  push eax 
005a056f  lea ecx, [ebp - 0x84] 
005a0575  push ecx 
005a0576  call edi 
005a0578  mov edx, dword ptr [eax] 
005a057a  lea ecx, [ebp - 0x88] 
005a0580  push ecx 
005a0581  push 2 
005a0583  push eax 
005a0584  mov dword ptr [ebp - 0x12c], eax 
005a058a  call dword ptr [edx + 0x40] 
005a058d  test eax, eax 
005a058f  jge 0x5a05a2 
005a0591  mov edx, dword ptr [ebp - 0x12c] 
005a0597  push 0x40 
005a0599  push 0x40dadc 
005a059e  push edx 
005a059f  push eax 
005a05a0  call ebx 
005a05a2  mov eax, dword ptr [ebp - 0x88] 
005a05a8  mov ecx, dword ptr [esi] 
005a05aa  push esi 
005a05ab  mov dword ptr [ebp - 0x134], eax 
005a05b1  call dword ptr [ecx + 0x33c] 
005a05b7  push eax 
005a05b8  lea edx, [ebp - 0x7c] 
005a05bb  push edx 
005a05bc  call edi 
005a05be  mov ecx, dword ptr [eax] 
005a05c0  lea edx, [ebp - 0x80] 
005a05c3  push edx 
005a05c4  push 2 
005a05c6  push eax 
005a05c7  mov dword ptr [ebp - 0x11c], eax 
005a05cd  call dword ptr [ecx + 0x40] 
005a05d0  test eax, eax 
005a05d2  jge 0x5a05e5 
005a05d4  mov ecx, dword ptr [ebp - 0x11c] 
005a05da  push 0x40 
005a05dc  push 0x40dadc 
005a05e1  push ecx 
005a05e2  push eax 
005a05e3  call ebx 
005a05e5  mov eax, dword ptr [ebp - 0x80] 
005a05e8  mov edx, dword ptr [eax] 
005a05ea  lea ecx, [ebp - 0x118] 
005a05f0  push ecx 
005a05f1  push eax 
005a05f2  mov dword ptr [ebp - 0x124], eax 
005a05f8  call dword ptr [edx + 0x68] 
005a05fb  test eax, eax 
005a05fd  jge 0x5a0610 
005a05ff  mov edx, dword ptr [ebp - 0x124] 
005a0605  push 0x68 
005a0607  push 0x40c980 
005a060c  push edx 
005a060d  push eax 
005a060e  call ebx 
005a0610  fld dword ptr [ebp - 0x118] 
005a0616  mov ecx, dword ptr [ebp - 0x134] 
005a061c  fsub dword ptr [0x401c04] 
005a0622  mov edx, dword ptr [ecx] 
005a0624  push ecx 
005a0625  fnstsw ax 
005a0627  test al, 0xd 
005a0629  jne 0x5a28d6 
005a062f  fstp dword ptr [esp] 
005a0632  push ecx 
005a0633  call dword ptr [edx + 0x6c] 
005a0636  test eax, eax 
005a0638  jge 0x5a064b 
005a063a  mov ecx, dword ptr [ebp - 0x134] 
005a0640  push 0x6c 
005a0642  push 0x40c980 
005a0647  push ecx 
005a0648  push eax 
005a0649  call ebx 
005a064b  lea edx, [ebp - 0x88] 
005a0651  push edx 
005a0652  lea eax, [ebp - 0x84] 
005a0658  push eax 
005a0659  lea ecx, [ebp - 0x80] 
005a065c  push ecx 
005a065d  lea edx, [ebp - 0x7c] 
005a0660  push edx 
005a0661  push 4 
005a0663  call dword ptr [0x5ea300] __vbaFreeObjList
005a0669  add esp, 0x14 
005a066c  mov eax, dword ptr [esi] 
005a066e  push esi 
005a066f  call dword ptr [eax + 0x340] 
005a0675  push eax 
005a0676  lea ecx, [ebp - 0x80] 
005a0679  push ecx 
005a067a  call edi 
005a067c  mov edx, dword ptr [eax] 
005a067e  lea ecx, [ebp - 0x84] 
005a0684  push ecx 
005a0685  push 0 
005a0687  push eax 
005a0688  mov dword ptr [ebp - 0x124], eax 
005a068e  call dword ptr [edx + 0x40] 
005a0691  test eax, eax 
005a0693  jge 0x5a06a6 
005a0695  mov edx, dword ptr [ebp - 0x124] 
005a069b  push 0x40 
005a069d  push 0x40dadc 
005a06a2  push edx 
005a06a3  push eax 
005a06a4  call ebx 
005a06a6  mov eax, dword ptr [ebp - 0x84] 
005a06ac  mov dword ptr [ebp - 0x12c], eax 
005a06b2  mov eax, dword ptr [0x5e136c] 
005a06b7  test eax, eax 
005a06b9  jne 0x5a06cb 
005a06bb  push 0x5e136c 
005a06c0  push 0x40c8e8 
005a06c5  call dword ptr [0x5ea460] __vbaNew2
005a06cb  mov ebx, dword ptr [0x5e136c] 
005a06d1  xor ecx, ecx 
005a06d3  mov cx, word ptr [0x5e0088] 
005a06da  push 0x40c93c 
005a06df  mov dword ptr [ebp - 0x11c], ebx 
005a06e5  push ecx 
005a06e6  call dword ptr [0x5ea2b8] __vbaStrI2
005a06ec  mov edx, eax 
005a06ee  lea ecx, [ebp - 0x6c] 
005a06f1  call dword ptr [0x5ea4e8] __vbaStrMove
005a06f7  push eax 
005a06f8  call dword ptr [0x5ea318] __vbaStrCat
005a06fe  mov edx, eax 
005a0700  lea ecx, [ebp - 0x70] 
005a0703  call dword ptr [0x5ea4e8] __vbaStrMove
005a0709  push eax 
005a070a  push 0x411350 
005a070f  call dword ptr [0x5ea318] __vbaStrCat
005a0715  mov dword ptr [ebp - 0x9c], eax 
005a071b  lea edx, [ebp - 0x7c] 
005a071e  push edx 
005a071f  lea eax, [ebp - 0x34] 
005a0722  mov dword ptr [ebp - 0xa4], 8 
005a072c  mov ebx, dword ptr [ebx] 
005a072e  push eax 
005a072f  call dword ptr [0x5ea450] __vbaI2Var
005a0735  mov edx, dword ptr [ebp - 0xa4] 
005a073b  mov dword ptr [ebp - 0x258], ebx 
005a0741  mov ebx, dword ptr [ebp - 0x11c] 
005a0747  push eax 
005a0748  mov eax, dword ptr [ebp - 0xa0] 
005a074e  sub esp, 0x10 
005a0751  mov ecx, esp 
005a0753  mov dword ptr [ecx], edx 
005a0755  mov edx, dword ptr [ebp - 0x9c] 
005a075b  mov dword ptr [ecx + 4], eax 
005a075e  mov eax, dword ptr [ebp - 0x98] 
005a0764  mov dword ptr [ecx + 8], edx 
005a0767  mov dword ptr [ecx + 0xc], eax 
005a076a  mov ecx, dword ptr [ebp - 0x258] 
005a0770  push ebx 
005a0771  call dword ptr [ecx + 0x34] 
005a0774  test eax, eax 
005a0776  jge 0x5a0787 
005a0778  push 0x34 
005a077a  push 0x40c8d8 
005a077f  push ebx 
005a0780  push eax 
005a0781  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a0787  mov eax, dword ptr [ebp - 0x7c] 
005a078a  mov edx, dword ptr [ebp - 0x12c] 
005a0790  push eax 
005a0791  lea eax, [ebp - 0x88] 
005a0797  mov dword ptr [ebp - 0x7c], 0 
005a079e  mov ebx, dword ptr [edx] 
005a07a0  push eax 
005a07a1  call edi 
005a07a3  mov dword ptr [ebp - 0x25c], ebx 
005a07a9  mov ebx, dword ptr [ebp - 0x12c] 
005a07af  mov ecx, dword ptr [ebp - 0x25c] 
005a07b5  push eax 
005a07b6  push ebx 
005a07b7  call dword ptr [ecx + 0x5c] 
005a07ba  test eax, eax 
005a07bc  jge 0x5a07cd 
005a07be  push 0x5c 
005a07c0  push 0x40c980 
005a07c5  push ebx 
005a07c6  push eax 
005a07c7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a07cd  lea edx, [ebp - 0x70] 
005a07d0  push edx 
005a07d1  lea eax, [ebp - 0x6c] 
005a07d4  push eax 
005a07d5  push 2 
005a07d7  call dword ptr [0x5ea484] __vbaFreeStrList
005a07dd  add esp, 0xc 
005a07e0  lea ecx, [ebp - 0x84] 
005a07e6  push ecx 
005a07e7  lea edx, [ebp - 0x88] 
005a07ed  push edx 
005a07ee  lea eax, [ebp - 0x80] 
005a07f1  push eax 
005a07f2  push 3 
005a07f4  call dword ptr [0x5ea300] __vbaFreeObjList
005a07fa  add esp, 0x10 
005a07fd  lea ecx, [ebp - 0xa4] 
005a0803  call dword ptr [0x5ea2d8] __vbaFreeVar
005a0809  mov ecx, dword ptr [esi] 
005a080b  push esi 
005a080c  call dword ptr [ecx + 0x340] 
005a0812  push eax 
005a0813  lea edx, [ebp - 0x80] 
005a0816  push edx 
005a0817  call edi 
005a0819  lea ecx, [ebp - 0x84] 
005a081f  push ecx 
005a0820  mov ebx, eax 
005a0822  mov eax, dword ptr [ebx] 
005a0824  push 1 
005a0826  push ebx 
005a0827  call dword ptr [eax + 0x40] 
005a082a  test eax, eax 
005a082c  jge 0x5a083d 
005a082e  push 0x40 
005a0830  push 0x40dadc 
005a0835  push ebx 
005a0836  push eax 
005a0837  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a083d  mov eax, dword ptr [0x5e136c] 
005a0842  test eax, eax 
005a0844  mov edx, dword ptr [ebp - 0x84] 
005a084a  mov dword ptr [ebp - 0x12c], edx 
005a0850  jne 0x5a0862 
005a0852  push 0x5e136c 
005a0857  push 0x40c8e8 
005a085c  call dword ptr [0x5ea460] __vbaNew2
005a0862  mov ebx, dword ptr [0x5e136c] 
005a0868  xor eax, eax 
005a086a  mov ax, word ptr [0x5e0088] 
005a0870  push 0x40c93c 
005a0875  mov dword ptr [ebp - 0x11c], ebx 
005a087b  push eax 
005a087c  call dword ptr [0x5ea2b8] __vbaStrI2
005a0882  mov edx, eax 
005a0884  lea ecx, [ebp - 0x6c] 
005a0887  call dword ptr [0x5ea4e8] __vbaStrMove
005a088d  push eax 
005a088e  call dword ptr [0x5ea318] __vbaStrCat
005a0894  mov edx, eax 
005a0896  lea ecx, [ebp - 0x70] 
005a0899  call dword ptr [0x5ea4e8] __vbaStrMove
005a089f  push eax 
005a08a0  push 0x411370 
005a08a5  call dword ptr [0x5ea318] __vbaStrCat
005a08ab  lea ecx, [ebp - 0x7c] 
005a08ae  push ecx 
005a08af  lea edx, [ebp - 0x34] 
005a08b2  mov dword ptr [ebp - 0x9c], eax 
005a08b8  mov dword ptr [ebp - 0xa4], 8 
005a08c2  mov ebx, dword ptr [ebx] 
005a08c4  push edx 
005a08c5  call dword ptr [0x5ea450] __vbaI2Var
005a08cb  mov ecx, dword ptr [ebp - 0xa4] 
005a08d1  mov edx, dword ptr [ebp - 0xa0] 
005a08d7  mov dword ptr [ebp - 0x260], ebx 
005a08dd  mov ebx, dword ptr [ebp - 0x11c] 
005a08e3  push eax 
005a08e4  sub esp, 0x10 
005a08e7  mov eax, esp 
005a08e9  mov dword ptr [eax], ecx 
005a08eb  mov ecx, dword ptr [ebp - 0x9c] 
005a08f1  mov dword ptr [eax + 4], edx 
005a08f4  mov edx, dword ptr [ebp - 0x98] 
005a08fa  mov dword ptr [eax + 8], ecx 
005a08fd  mov dword ptr [eax + 0xc], edx 
005a0900  mov eax, dword ptr [ebp - 0x260] 
005a0906  push ebx 
005a0907  call dword ptr [eax + 0x34] 
005a090a  test eax, eax 
005a090c  jge 0x5a091d 
005a090e  push 0x34 
005a0910  push 0x40c8d8 
005a0915  push ebx 
005a0916  push eax 
005a0917  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a091d  mov eax, dword ptr [ebp - 0x7c] 
005a0920  mov ecx, dword ptr [ebp - 0x12c] 
005a0926  push eax 
005a0927  lea edx, [ebp - 0x88] 
005a092d  mov dword ptr [ebp - 0x7c], 0 
005a0934  mov ebx, dword ptr [ecx] 
005a0936  push edx 
005a0937  call edi 
005a0939  push eax 
005a093a  mov dword ptr [ebp - 0x264], ebx 
005a0940  mov ebx, dword ptr [ebp - 0x12c] 
005a0946  mov eax, dword ptr [ebp - 0x264] 
005a094c  push ebx 
005a094d  call dword ptr [eax + 0x5c] 
005a0950  test eax, eax 
005a0952  jge 0x5a0963 
005a0954  push 0x5c 
005a0956  push 0x40c980 
005a095b  push ebx 
005a095c  push eax 
005a095d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a0963  lea ecx, [ebp - 0x70] 
005a0966  push ecx 
005a0967  lea edx, [ebp - 0x6c] 
005a096a  push edx 
005a096b  push 2 
005a096d  call dword ptr [0x5ea484] __vbaFreeStrList
005a0973  add esp, 0xc 
005a0976  lea eax, [ebp - 0x84] 
005a097c  push eax 
005a097d  lea ecx, [ebp - 0x88] 
005a0983  push ecx 
005a0984  lea edx, [ebp - 0x80] 
005a0987  push edx 
005a0988  push 3 
005a098a  call dword ptr [0x5ea300] __vbaFreeObjList
005a0990  add esp, 0x10 
005a0993  lea ecx, [ebp - 0xa4] 
005a0999  call dword ptr [0x5ea2d8] __vbaFreeVar
005a099f  lea edx, [ebp - 0xf4] 
005a09a5  lea ecx, [esi + 0x90] 
005a09ab  mov dword ptr [ebp - 0xec], 0x64 
005a09b5  mov dword ptr [ebp - 0xf4], 2 
005a09bf  call dword ptr [0x5ea2cc] __vbaVarMove
005a09c5  mov eax, dword ptr [esi] 
005a09c7  push 0x40c928 
005a09cc  push 0 
005a09ce  push 4 
005a09d0  push esi 
005a09d1  call dword ptr [eax + 0x34c] 
005a09d7  push eax 
005a09d8  lea ecx, [ebp - 0x7c] 
005a09db  push ecx 
005a09dc  call edi 
005a09de  push eax 
005a09df  lea edx, [ebp - 0xa4] 
005a09e5  push edx 
005a09e6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a09ec  add esp, 0x10 
005a09ef  push eax 
005a09f0  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a09f6  push eax 
005a09f7  lea eax, [ebp - 0x80] 
005a09fa  push eax 
005a09fb  call edi 
005a09fd  mov ebx, eax 
005a09ff  lea edx, [ebp - 0x84] 
005a0a05  push edx 
005a0a06  lea eax, [ebp - 0xb4] 
005a0a0c  push eax 
005a0a0d  mov dword ptr [ebp - 0xac], 1 
005a0a17  mov dword ptr [ebp - 0xb4], 2 
005a0a21  mov ecx, dword ptr [ebx] 
005a0a23  push ebx 
005a0a24  call dword ptr [ecx + 0x24] 
005a0a27  test eax, eax 
005a0a29  jge 0x5a0a3a 
005a0a2b  push 0x24 
005a0a2d  push 0x40c928 
005a0a32  push ebx 
005a0a33  push eax 
005a0a34  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a0a3a  mov eax, dword ptr [ebp - 0x84] 
005a0a40  mov ecx, dword ptr [eax] 
005a0a42  lea edx, [ebp - 0x88] 
005a0a48  push edx 
005a0a49  push eax 
005a0a4a  mov ebx, eax 
005a0a4c  call dword ptr [ecx + 0x34] 
005a0a4f  test eax, eax 
005a0a51  jge 0x5a0a62 
005a0a53  push 0x34 
005a0a55  push 0x40c970 
005a0a5a  push ebx 
005a0a5b  push eax 
005a0a5c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a0a62  mov eax, dword ptr [ebp - 0x88] 
005a0a68  sub esp, 0x10 
005a0a6b  mov edx, esp 
005a0a6d  mov ecx, 9 
005a0a72  mov dword ptr [edx], ecx 
005a0a74  mov dword ptr [ebp - 0xc4], ecx 
005a0a7a  mov ecx, dword ptr [ebp - 0xc0] 
005a0a80  mov dword ptr [edx + 4], ecx 
005a0a83  mov ecx, dword ptr [esi] 
005a0a85  mov dword ptr [edx + 8], eax 
005a0a88  mov dword ptr [ebp - 0xbc], eax 
005a0a8e  mov eax, dword ptr [ebp - 0xb8] 
005a0a94  push 1 
005a0a96  push esi 
005a0a97  mov dword ptr [ebp - 0x88], 0 
005a0aa1  mov dword ptr [edx + 0xc], eax 
005a0aa4  call dword ptr [ecx + 0x344] 
005a0aaa  push eax 
005a0aab  lea edx, [ebp - 0x8c] 
005a0ab1  push edx 
005a0ab2  call edi 
005a0ab4  mov ebx, dword ptr [0x5ea4fc] 
005a0aba  push eax 
005a0abb  call ebx 
005a0abd  lea eax, [ebp - 0x8c] 
005a0ac3  push eax 
005a0ac4  lea ecx, [ebp - 0x84] 
005a0aca  push ecx 
005a0acb  lea edx, [ebp - 0x80] 
005a0ace  push edx 
005a0acf  lea eax, [ebp - 0x7c] 
005a0ad2  push eax 
005a0ad3  push 4 
005a0ad5  call dword ptr [0x5ea300] __vbaFreeObjList
005a0adb  add esp, 0x14 
005a0ade  lea ecx, [ebp - 0xc4] 
005a0ae4  push ecx 
005a0ae5  lea edx, [ebp - 0xb4] 
005a0aeb  push edx 
005a0aec  lea eax, [ebp - 0xa4] 
005a0af2  push eax 
005a0af3  push 3 
005a0af5  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a0afb  movsx eax, word ptr [0x5e0088] 
005a0b02  add esp, 0x10 
005a0b05  cmp eax, 0x320 
005a0b0a  je 0x5a0c12 
005a0b10  cmp eax, 0x400 
005a0b15  jne 0x5a0d02 
005a0b1b  sub esp, 0x10 
005a0b1e  mov edx, esp 
005a0b20  mov ecx, 2 
005a0b25  mov dword ptr [edx], ecx 
005a0b27  mov dword ptr [ebp - 0xf4], ecx 
005a0b2d  mov ecx, dword ptr [ebp - 0xf0] 
005a0b33  xor eax, eax 
005a0b35  mov dword ptr [edx + 4], ecx 
005a0b38  mov ecx, dword ptr [esi] 
005a0b3a  mov dword ptr [edx + 8], eax 
005a0b3d  mov dword ptr [ebp - 0xec], eax 
005a0b43  mov eax, dword ptr [ebp - 0xe8] 
005a0b49  push 4 
005a0b4b  push esi 
005a0b4c  mov dword ptr [edx + 0xc], eax 
005a0b4f  call dword ptr [ecx + 0x344] 
005a0b55  push eax 
005a0b56  lea edx, [ebp - 0x7c] 
005a0b59  push edx 
005a0b5a  call edi 
005a0b5c  push eax 
005a0b5d  call ebx 
005a0b5f  lea ecx, [ebp - 0x7c] 
005a0b62  call dword ptr [0x5ea514] __vbaFreeObj
005a0b68  sub esp, 0x10 
005a0b6b  mov edx, esp 
005a0b6d  mov ecx, 2 
005a0b72  mov dword ptr [edx], ecx 
005a0b74  mov dword ptr [ebp - 0xf4], ecx 
005a0b7a  mov ecx, dword ptr [ebp - 0xf0] 
005a0b80  mov dword ptr [edx + 4], ecx 
005a0b83  mov ecx, dword ptr [esi] 
005a0b85  mov eax, 0x79 
005a0b8a  mov dword ptr [edx + 8], eax 
005a0b8d  mov dword ptr [ebp - 0xec], eax 
005a0b93  mov eax, dword ptr [ebp - 0xe8] 
005a0b99  push 5 
005a0b9b  push esi 
005a0b9c  mov dword ptr [edx + 0xc], eax 
005a0b9f  call dword ptr [ecx + 0x344] 
005a0ba5  push eax 
005a0ba6  lea edx, [ebp - 0x7c] 
005a0ba9  push edx 
005a0baa  call edi 
005a0bac  push eax 
005a0bad  call ebx 
005a0baf  lea ecx, [ebp - 0x7c] 
005a0bb2  call dword ptr [0x5ea514] __vbaFreeObj
005a0bb8  sub esp, 0x10 
005a0bbb  mov edx, esp 
005a0bbd  mov ecx, 2 
005a0bc2  mov dword ptr [edx], ecx 
005a0bc4  mov dword ptr [ebp - 0xf4], ecx 
005a0bca  mov ecx, dword ptr [ebp - 0xf0] 
005a0bd0  mov dword ptr [edx + 4], ecx 
005a0bd3  mov ecx, dword ptr [esi] 
005a0bd5  mov eax, 0x6c 
005a0bda  mov dword ptr [edx + 8], eax 
005a0bdd  mov dword ptr [ebp - 0xec], eax 
005a0be3  mov eax, dword ptr [ebp - 0xe8] 
005a0be9  push 7 
005a0beb  push esi 
005a0bec  mov dword ptr [edx + 0xc], eax 
005a0bef  call dword ptr [ecx + 0x344] 
005a0bf5  push eax 
005a0bf6  lea edx, [ebp - 0x7c] 
005a0bf9  push edx 
005a0bfa  call edi 
005a0bfc  push eax 
005a0bfd  call ebx 
005a0bff  lea ecx, [ebp - 0x7c] 
005a0c02  call dword ptr [0x5ea514] __vbaFreeObj
005a0c08  mov eax, 0x6c 
005a0c0d  jmp 0x5a0cb7 
005a0c12  sub esp, 0x10 
005a0c15  mov edx, esp 
005a0c17  mov ecx, 2 
005a0c1c  mov dword ptr [edx], ecx 
005a0c1e  mov dword ptr [ebp - 0xf4], ecx 
005a0c24  mov ecx, dword ptr [ebp - 0xf0] 
005a0c2a  mov dword ptr [edx + 4], ecx 
005a0c2d  mov ecx, dword ptr [esi] 
005a0c2f  mov eax, 0x5e 
005a0c34  mov dword ptr [edx + 8], eax 
005a0c37  mov dword ptr [ebp - 0xec], eax 
005a0c3d  mov eax, dword ptr [ebp - 0xe8] 
005a0c43  push 5 
005a0c45  push esi 
005a0c46  mov dword ptr [edx + 0xc], eax 
005a0c49  call dword ptr [ecx + 0x344] 
005a0c4f  push eax 
005a0c50  lea edx, [ebp - 0x7c] 
005a0c53  push edx 
005a0c54  call edi 
005a0c56  push eax 
005a0c57  call ebx 
005a0c59  lea ecx, [ebp - 0x7c] 
005a0c5c  call dword ptr [0x5ea514] __vbaFreeObj
005a0c62  sub esp, 0x10 
005a0c65  mov edx, esp 
005a0c67  mov ecx, 2 
005a0c6c  mov dword ptr [edx], ecx 
005a0c6e  mov dword ptr [ebp - 0xf4], ecx 
005a0c74  mov ecx, dword ptr [ebp - 0xf0] 
005a0c7a  mov dword ptr [edx + 4], ecx 
005a0c7d  mov ecx, dword ptr [esi] 
005a0c7f  mov eax, 0x54 
005a0c84  mov dword ptr [edx + 8], eax 
005a0c87  mov dword ptr [ebp - 0xec], eax 
005a0c8d  mov eax, dword ptr [ebp - 0xe8] 
005a0c93  push 7 
005a0c95  push esi 
005a0c96  mov dword ptr [edx + 0xc], eax 
005a0c99  call dword ptr [ecx + 0x344] 
005a0c9f  push eax 
005a0ca0  lea edx, [ebp - 0x7c] 
005a0ca3  push edx 
005a0ca4  call edi 
005a0ca6  push eax 
005a0ca7  call ebx 
005a0ca9  lea ecx, [ebp - 0x7c] 
005a0cac  call dword ptr [0x5ea514] __vbaFreeObj
005a0cb2  mov eax, 0x54 
005a0cb7  sub esp, 0x10 
005a0cba  mov edx, esp 
005a0cbc  mov ecx, 2 
005a0cc1  mov dword ptr [edx], ecx 
005a0cc3  mov dword ptr [ebp - 0xf4], ecx 
005a0cc9  mov ecx, dword ptr [ebp - 0xf0] 
005a0ccf  mov dword ptr [edx + 4], ecx 
005a0cd2  mov ecx, dword ptr [esi] 
005a0cd4  mov dword ptr [edx + 8], eax 
005a0cd7  mov dword ptr [ebp - 0xec], eax 
005a0cdd  mov eax, dword ptr [ebp - 0xe8] 
005a0ce3  push 6 
005a0ce5  push esi 
005a0ce6  mov dword ptr [edx + 0xc], eax 
005a0ce9  call dword ptr [ecx + 0x344] 
005a0cef  push eax 
005a0cf0  lea edx, [ebp - 0x7c] 
005a0cf3  push edx 
005a0cf4  call edi 
005a0cf6  push eax 
005a0cf7  call ebx 
005a0cf9  lea ecx, [ebp - 0x7c] 
005a0cfc  call dword ptr [0x5ea514] __vbaFreeObj
005a0d02  lea edx, [ebp - 0xf4] 
005a0d08  lea ecx, [esi + 0x48] 
005a0d0b  mov dword ptr [ebp - 0xec], 0xa 
005a0d15  mov dword ptr [ebp - 0xf4], 2 
005a0d1f  call dword ptr [0x5ea2cc] __vbaVarMove
005a0d25  mov eax, dword ptr [esi] 
005a0d27  push 0 
005a0d29  push 0xe 
005a0d2b  push esi 
005a0d2c  call dword ptr [eax + 0x344] 
005a0d32  push eax 
005a0d33  lea ecx, [ebp - 0x7c] 
005a0d36  push ecx 
005a0d37  call edi 
005a0d39  mov ebx, dword ptr [0x5ea3e4] 
005a0d3f  push eax 
005a0d40  lea edx, [ebp - 0xa4] 
005a0d46  push edx 
005a0d47  call ebx 
005a0d49  mov eax, dword ptr [esi] 
005a0d4b  add esp, 0x10 
005a0d4e  push 0x40c928 
005a0d53  push 0 
005a0d55  push 4 
005a0d57  push esi 
005a0d58  call dword ptr [eax + 0x348] 
005a0d5e  push eax 
005a0d5f  lea ecx, [ebp - 0x80] 
005a0d62  push ecx 
005a0d63  call edi 
005a0d65  push eax 
005a0d66  lea edx, [ebp - 0xb4] 
005a0d6c  push edx 
005a0d6d  call ebx 
005a0d6f  add esp, 0x10 
005a0d72  push eax 
005a0d73  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a0d79  push eax 
005a0d7a  lea eax, [ebp - 0x84] 
005a0d80  push eax 
005a0d81  call edi 
005a0d83  push 0x41138c 
005a0d88  lea ecx, [ebp - 0xa4] 
005a0d8e  push ecx 
005a0d8f  mov ebx, eax 
005a0d91  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a0d97  lea edx, [ebp - 0x104] 
005a0d9d  lea ecx, [ebp - 0xd4] 
005a0da3  mov dword ptr [ebp - 0xdc], eax 
005a0da9  mov dword ptr [ebp - 0xe4], 9 
005a0db3  mov dword ptr [ebp - 0xfc], 0x40e250 
005a0dbd  mov dword ptr [ebp - 0x104], 8 
005a0dc7  call dword ptr [0x5ea4b4] __vbaVarDup
005a0dcd  lea eax, [ebp - 0x88] 
005a0dd3  push eax 
005a0dd4  lea ecx, [ebp - 0xe4] 
005a0dda  push ecx 
005a0ddb  lea eax, [ebp - 0xd4] 
005a0de1  push eax 
005a0de2  lea ecx, [ebp - 0xc4] 
005a0de8  push ecx 
005a0de9  mov dword ptr [ebp - 0xbc], 1 
005a0df3  mov dword ptr [ebp - 0xc4], 2 
005a0dfd  mov edx, dword ptr [ebx] 
005a0dff  push ebx 
005a0e00  call dword ptr [edx + 0x2c] 
005a0e03  test eax, eax 
005a0e05  jge 0x5a0e16 
005a0e07  push 0x2c 
005a0e09  push 0x40c928 
005a0e0e  push ebx 
005a0e0f  push eax 
005a0e10  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a0e16  mov eax, dword ptr [ebp - 0x88] 
005a0e1c  push eax 
005a0e1d  lea edx, [ebp - 0x68] 
005a0e20  push edx 
005a0e21  mov dword ptr [ebp - 0x88], 0 
005a0e2b  call dword ptr [0x5ea478] __vbaVarSetObj
005a0e31  lea eax, [ebp - 0x84] 
005a0e37  push eax 
005a0e38  lea ecx, [ebp - 0x80] 
005a0e3b  push ecx 
005a0e3c  lea edx, [ebp - 0x7c] 
005a0e3f  push edx 
005a0e40  push 3 
005a0e42  call dword ptr [0x5ea300] __vbaFreeObjList
005a0e48  add esp, 0x10 
005a0e4b  lea eax, [ebp - 0xe4] 
005a0e51  push eax 
005a0e52  lea ecx, [ebp - 0xd4] 
005a0e58  push ecx 
005a0e59  lea edx, [ebp - 0xc4] 
005a0e5f  push edx 
005a0e60  lea eax, [ebp - 0xb4] 
005a0e66  push eax 
005a0e67  lea ecx, [ebp - 0xa4] 
005a0e6d  push ecx 
005a0e6e  push 5 
005a0e70  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a0e76  mov eax, dword ptr [0x5e136c] 
005a0e7b  add esp, 0x18 
005a0e7e  test eax, eax 
005a0e80  jne 0x5a0e92 
005a0e82  push 0x5e136c 
005a0e87  push 0x40c8e8 
005a0e8c  call dword ptr [0x5ea460] __vbaNew2
005a0e92  mov ebx, dword ptr [0x5e136c] 
005a0e98  xor edx, edx 
005a0e9a  mov dx, word ptr [0x5e0088] 
005a0ea1  push 0x4113ac 
005a0ea6  mov dword ptr [ebp - 0x11c], ebx 
005a0eac  push edx 
005a0ead  call dword ptr [0x5ea2b8] __vbaStrI2
005a0eb3  mov edx, eax 
005a0eb5  lea ecx, [ebp - 0x6c] 
005a0eb8  call dword ptr [0x5ea4e8] __vbaStrMove
005a0ebe  push eax 
005a0ebf  call dword ptr [0x5ea318] __vbaStrCat
005a0ec5  mov dword ptr [ebp - 0x9c], eax 
005a0ecb  lea eax, [ebp - 0x7c] 
005a0ece  push eax 
005a0ecf  lea ecx, [ebp - 0x34] 
005a0ed2  mov dword ptr [ebp - 0xa4], 8 
005a0edc  mov ebx, dword ptr [ebx] 
005a0ede  push ecx 
005a0edf  call dword ptr [0x5ea450] __vbaI2Var
005a0ee5  mov ecx, dword ptr [ebp - 0xa0] 
005a0eeb  mov dword ptr [ebp - 0x268], ebx 
005a0ef1  mov ebx, dword ptr [ebp - 0x11c] 
005a0ef7  push eax 
005a0ef8  mov eax, dword ptr [ebp - 0xa4] 
005a0efe  sub esp, 0x10 
005a0f01  mov edx, esp 
005a0f03  mov dword ptr [edx], eax 
005a0f05  mov eax, dword ptr [ebp - 0x9c] 
005a0f0b  mov dword ptr [edx + 4], ecx 
005a0f0e  mov ecx, dword ptr [ebp - 0x98] 
005a0f14  mov dword ptr [edx + 8], eax 
005a0f17  mov dword ptr [edx + 0xc], ecx 
005a0f1a  mov edx, dword ptr [ebp - 0x268] 
005a0f20  push ebx 
005a0f21  call dword ptr [edx + 0x34] 
005a0f24  test eax, eax 
005a0f26  jge 0x5a0f37 
005a0f28  push 0x34 
005a0f2a  push 0x40c8d8 
005a0f2f  push ebx 
005a0f30  push eax 
005a0f31  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a0f37  mov eax, dword ptr [esi] 
005a0f39  push 0x40c928 
005a0f3e  push 0 
005a0f40  push 4 
005a0f42  push esi 
005a0f43  call dword ptr [eax + 0x348] 
005a0f49  push eax 
005a0f4a  lea ecx, [ebp - 0x80] 
005a0f4d  push ecx 
005a0f4e  call edi 
005a0f50  push eax 
005a0f51  lea edx, [ebp - 0xb4] 
005a0f57  push edx 
005a0f58  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a0f5e  add esp, 0x10 
005a0f61  push eax 
005a0f62  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a0f68  push eax 
005a0f69  lea eax, [ebp - 0x84] 
005a0f6f  push eax 
005a0f70  call edi 
005a0f72  mov ebx, eax 
005a0f74  mov eax, dword ptr [ebp - 0x7c] 
005a0f77  lea edx, [ebp - 0x104] 
005a0f7d  lea ecx, [ebp - 0xd4] 
005a0f83  mov dword ptr [ebp - 0x7c], 0 
005a0f8a  mov dword ptr [ebp - 0xdc], eax 
005a0f90  mov dword ptr [ebp - 0xe4], 9 
005a0f9a  mov dword ptr [ebp - 0xfc], 0x4113a0 
005a0fa4  mov dword ptr [ebp - 0x104], 8 
005a0fae  call dword ptr [0x5ea4b4] __vbaVarDup
005a0fb4  mov eax, 2 
005a0fb9  mov dword ptr [ebp - 0xbc], eax 
005a0fbf  mov dword ptr [ebp - 0xc4], eax 
005a0fc5  mov ecx, dword ptr [ebx] 
005a0fc7  lea edx, [ebp - 0x88] 
005a0fcd  push edx 
005a0fce  lea eax, [ebp - 0xe4] 
005a0fd4  push eax 
005a0fd5  lea edx, [ebp - 0xd4] 
005a0fdb  push edx 
005a0fdc  lea eax, [ebp - 0xc4] 
005a0fe2  push eax 
005a0fe3  push ebx 
005a0fe4  call dword ptr [ecx + 0x2c] 
005a0fe7  test eax, eax 
005a0fe9  jge 0x5a0ffa 
005a0feb  push 0x2c 
005a0fed  push 0x40c928 
005a0ff2  push ebx 
005a0ff3  push eax 
005a0ff4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a0ffa  mov eax, dword ptr [ebp - 0x88] 
005a1000  push eax 
005a1001  lea ecx, [ebp - 0x68] 
005a1004  push ecx 
005a1005  mov dword ptr [ebp - 0x88], 0 
005a100f  call dword ptr [0x5ea478] __vbaVarSetObj
005a1015  lea ecx, [ebp - 0x6c] 
005a1018  call dword ptr [0x5ea510] __vbaFreeStr
005a101e  lea edx, [ebp - 0x84] 
005a1024  push edx 
005a1025  lea eax, [ebp - 0x80] 
005a1028  push eax 
005a1029  mov ebx, 2 
005a102e  push ebx 
005a102f  call dword ptr [0x5ea300] __vbaFreeObjList
005a1035  add esp, 0xc 
005a1038  lea ecx, [ebp - 0xe4] 
005a103e  push ecx 
005a103f  lea edx, [ebp - 0xd4] 
005a1045  push edx 
005a1046  lea eax, [ebp - 0xc4] 
005a104c  push eax 
005a104d  lea ecx, [ebp - 0xb4] 
005a1053  push ecx 
005a1054  lea edx, [ebp - 0xa4] 
005a105a  push edx 
005a105b  push 5 
005a105d  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a1063  mov eax, dword ptr [esi] 
005a1065  add esp, 0x18 
005a1068  push esi 
005a1069  call dword ptr [eax + 0x328] 
005a106f  push eax 
005a1070  lea ecx, [ebp - 0x84] 
005a1076  push ecx 
005a1077  call edi 
005a1079  push 0x41138c 
005a107e  mov dword ptr [ebp - 0x11c], eax 
005a1084  mov edx, ebx 
005a1086  mov dword ptr [ebp - 0xf4], edx 
005a108c  sub esp, 0x10 
005a108f  mov ecx, 1 
005a1094  mov dword ptr [ebp - 0xec], ecx 
005a109a  mov dword ptr [ebp - 0xfc], ebx 
005a10a0  mov dword ptr [ebp - 0x104], ebx 
005a10a6  mov ebx, dword ptr [eax] 
005a10a8  mov eax, esp 
005a10aa  mov dword ptr [eax], edx 
005a10ac  mov edx, dword ptr [ebp - 0xf0] 
005a10b2  mov dword ptr [eax + 4], edx 
005a10b5  mov dword ptr [eax + 8], ecx 
005a10b8  mov ecx, dword ptr [ebp - 0xe8] 
005a10be  mov dword ptr [eax + 0xc], ecx 
005a10c1  mov eax, dword ptr [ebp - 0x104] 
005a10c7  mov ecx, dword ptr [ebp - 0x100] 
005a10cd  sub esp, 0x10 
005a10d0  mov edx, esp 
005a10d2  mov dword ptr [edx], eax 
005a10d4  mov eax, dword ptr [ebp - 0xfc] 
005a10da  mov dword ptr [edx + 4], ecx 
005a10dd  mov ecx, dword ptr [ebp - 0xf8] 
005a10e3  push 2 
005a10e5  mov dword ptr [edx + 8], eax 
005a10e8  push 6 
005a10ea  mov dword ptr [edx + 0xc], ecx 
005a10ed  mov edx, dword ptr [esi] 
005a10ef  push esi 
005a10f0  call dword ptr [edx + 0x348] 
005a10f6  push eax 
005a10f7  lea eax, [ebp - 0x7c] 
005a10fa  push eax 
005a10fb  call edi 
005a10fd  push eax 
005a10fe  lea ecx, [ebp - 0xa4] 
005a1104  push ecx 
005a1105  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a110b  add esp, 0x30 
005a110e  push eax 
005a110f  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a1115  push eax 
005a1116  lea edx, [ebp - 0x80] 
005a1119  push edx 
005a111a  call edi 
005a111c  push eax 
005a111d  mov dword ptr [ebp - 0x26c], ebx 
005a1123  mov ebx, dword ptr [ebp - 0x11c] 
005a1129  mov eax, dword ptr [ebp - 0x26c] 
005a112f  push ebx 
005a1130  call dword ptr [eax + 0x64] 
005a1133  test eax, eax 
005a1135  jge 0x5a1146 
005a1137  push 0x64 
005a1139  push 0x40d8e0 
005a113e  push ebx 
005a113f  push eax 
005a1140  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1146  lea ecx, [ebp - 0x84] 
005a114c  push ecx 
005a114d  lea edx, [ebp - 0x80] 
005a1150  push edx 
005a1151  lea eax, [ebp - 0x7c] 
005a1154  push eax 
005a1155  push 3 
005a1157  call dword ptr [0x5ea300] __vbaFreeObjList
005a115d  add esp, 0x10 
005a1160  lea ecx, [ebp - 0xa4] 
005a1166  call dword ptr [0x5ea2d8] __vbaFreeVar
005a116c  cmp word ptr [0x5e0088], 0x320 
005a1175  jne 0x5a27e3 
005a117b  mov ecx, dword ptr [esi] 
005a117d  push esi 
005a117e  call dword ptr [ecx + 0x320] 
005a1184  push eax 
005a1185  lea edx, [ebp - 0x84] 
005a118b  push edx 
005a118c  call edi 
005a118e  mov dword ptr [ebp - 0x12c], eax 
005a1194  mov eax, dword ptr [esi] 
005a1196  push esi 
005a1197  call dword ptr [eax + 0x30c] 
005a119d  push eax 
005a119e  lea ecx, [ebp - 0x7c] 
005a11a1  push ecx 
005a11a2  call edi 
005a11a4  mov ebx, eax 
005a11a6  mov edx, dword ptr [ebx] 
005a11a8  lea eax, [ebp - 0x80] 
005a11ab  push eax 
005a11ac  push 0 
005a11ae  push ebx 
005a11af  call dword ptr [edx + 0x40] 
005a11b2  test eax, eax 
005a11b4  jge 0x5a11c5 
005a11b6  push 0x40 
005a11b8  push 0x40dadc 
005a11bd  push ebx 
005a11be  push eax 
005a11bf  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a11c5  mov eax, dword ptr [ebp - 0x80] 
005a11c8  mov ecx, dword ptr [eax] 
005a11ca  lea edx, [ebp - 0x118] 
005a11d0  push edx 
005a11d1  push eax 
005a11d2  mov ebx, eax 
005a11d4  call dword ptr [ecx + 0x60] 
005a11d7  test eax, eax 
005a11d9  jge 0x5a11ea 
005a11db  push 0x60 
005a11dd  push 0x4113c0 
005a11e2  push ebx 
005a11e3  push eax 
005a11e4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a11ea  fld dword ptr [ebp - 0x118] 
005a11f0  mov eax, dword ptr [ebp - 0x12c] 
005a11f6  fmul qword ptr [0x401c08] 
005a11fc  mov ebx, dword ptr [eax] 
005a11fe  fnstsw ax 
005a1200  test al, 0xd 
005a1202  jne 0x5a28d6 
005a1208  call dword ptr [0x5ea504] __vbaFPInt
005a120e  fstp dword ptr [ebp - 0x270] 
005a1214  fld dword ptr [ebp - 0x270] 
005a121a  push ecx 
005a121b  mov dword ptr [ebp - 0x274], ebx 
005a1221  fstp dword ptr [esp] 
005a1224  mov ebx, dword ptr [ebp - 0x12c] 
005a122a  mov ecx, dword ptr [ebp - 0x274] 
005a1230  push ebx 
005a1231  call dword ptr [ecx + 0x64] 
005a1234  test eax, eax 
005a1236  jge 0x5a1247 
005a1238  push 0x64 
005a123a  push 0x4113c0 
005a123f  push ebx 
005a1240  push eax 
005a1241  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1247  lea edx, [ebp - 0x84] 
005a124d  push edx 
005a124e  lea eax, [ebp - 0x80] 
005a1251  push eax 
005a1252  lea ecx, [ebp - 0x7c] 
005a1255  push ecx 
005a1256  push 3 
005a1258  call dword ptr [0x5ea300] __vbaFreeObjList
005a125e  mov edx, dword ptr [esi] 
005a1260  add esp, 0x10 
005a1263  push esi 
005a1264  call dword ptr [edx + 0x320] 
005a126a  push eax 
005a126b  lea eax, [ebp - 0x84] 
005a1271  push eax 
005a1272  call edi 
005a1274  mov ecx, dword ptr [esi] 
005a1276  push esi 
005a1277  mov dword ptr [ebp - 0x12c], eax 
005a127d  call dword ptr [ecx + 0x30c] 
005a1283  push eax 
005a1284  lea edx, [ebp - 0x7c] 
005a1287  push edx 
005a1288  call edi 
005a128a  lea ecx, [ebp - 0x80] 
005a128d  push ecx 
005a128e  mov ebx, eax 
005a1290  mov eax, dword ptr [ebx] 
005a1292  push 0 
005a1294  push ebx 
005a1295  call dword ptr [eax + 0x40] 
005a1298  test eax, eax 
005a129a  jge 0x5a12ab 
005a129c  push 0x40 
005a129e  push 0x40dadc 
005a12a3  push ebx 
005a12a4  push eax 
005a12a5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a12ab  mov eax, dword ptr [ebp - 0x80] 
005a12ae  mov edx, dword ptr [eax] 
005a12b0  lea ecx, [ebp - 0x118] 
005a12b6  push ecx 
005a12b7  push eax 
005a12b8  mov ebx, eax 
005a12ba  call dword ptr [edx + 0x70] 
005a12bd  test eax, eax 
005a12bf  jge 0x5a12d0 
005a12c1  push 0x70 
005a12c3  push 0x4113c0 
005a12c8  push ebx 
005a12c9  push eax 
005a12ca  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a12d0  fld dword ptr [ebp - 0x118] 
005a12d6  mov edx, dword ptr [ebp - 0x12c] 
005a12dc  fmul qword ptr [0x401c08] 
005a12e2  mov ebx, dword ptr [edx] 
005a12e4  fnstsw ax 
005a12e6  test al, 0xd 
005a12e8  jne 0x5a28d6 
005a12ee  call dword ptr [0x5ea504] __vbaFPInt
005a12f4  fstp dword ptr [ebp - 0x278] 
005a12fa  fld dword ptr [ebp - 0x278] 
005a1300  push ecx 
005a1301  mov dword ptr [ebp - 0x27c], ebx 
005a1307  fstp dword ptr [esp] 
005a130a  mov ebx, dword ptr [ebp - 0x12c] 
005a1310  mov eax, dword ptr [ebp - 0x27c] 
005a1316  push ebx 
005a1317  call dword ptr [eax + 0x74] 
005a131a  test eax, eax 
005a131c  jge 0x5a132d 
005a131e  push 0x74 
005a1320  push 0x4113c0 
005a1325  push ebx 
005a1326  push eax 
005a1327  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a132d  lea ecx, [ebp - 0x84] 
005a1333  push ecx 
005a1334  lea edx, [ebp - 0x80] 
005a1337  push edx 
005a1338  lea eax, [ebp - 0x7c] 
005a133b  push eax 
005a133c  push 3 
005a133e  call dword ptr [0x5ea300] __vbaFreeObjList
005a1344  mov ecx, dword ptr [esi] 
005a1346  add esp, 0x10 
005a1349  push esi 
005a134a  call dword ptr [ecx + 0x320] 
005a1350  push eax 
005a1351  lea edx, [ebp - 0x84] 
005a1357  push edx 
005a1358  call edi 
005a135a  mov dword ptr [ebp - 0x12c], eax 
005a1360  mov eax, dword ptr [esi] 
005a1362  push esi 
005a1363  call dword ptr [eax + 0x30c] 
005a1369  push eax 
005a136a  lea ecx, [ebp - 0x7c] 
005a136d  push ecx 
005a136e  call edi 
005a1370  mov ebx, eax 
005a1372  mov edx, dword ptr [ebx] 
005a1374  lea eax, [ebp - 0x80] 
005a1377  push eax 
005a1378  push 0 
005a137a  push ebx 
005a137b  call dword ptr [edx + 0x40] 
005a137e  test eax, eax 
005a1380  jge 0x5a1391 
005a1382  push 0x40 
005a1384  push 0x40dadc 
005a1389  push ebx 
005a138a  push eax 
005a138b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1391  mov eax, dword ptr [ebp - 0x80] 
005a1394  mov ecx, dword ptr [eax] 
005a1396  lea edx, [ebp - 0x118] 
005a139c  push edx 
005a139d  push eax 
005a139e  mov ebx, eax 
005a13a0  call dword ptr [ecx + 0x68] 
005a13a3  test eax, eax 
005a13a5  jge 0x5a13b6 
005a13a7  push 0x68 
005a13a9  push 0x4113c0 
005a13ae  push ebx 
005a13af  push eax 
005a13b0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a13b6  fld dword ptr [ebp - 0x118] 
005a13bc  mov eax, dword ptr [ebp - 0x12c] 
005a13c2  fmul qword ptr [0x401c08] 
005a13c8  mov ebx, dword ptr [eax] 
005a13ca  fnstsw ax 
005a13cc  test al, 0xd 
005a13ce  jne 0x5a28d6 
005a13d4  call dword ptr [0x5ea504] __vbaFPInt
005a13da  fstp dword ptr [ebp - 0x280] 
005a13e0  fld dword ptr [ebp - 0x280] 
005a13e6  push ecx 
005a13e7  mov dword ptr [ebp - 0x284], ebx 
005a13ed  fstp dword ptr [esp] 
005a13f0  mov ebx, dword ptr [ebp - 0x12c] 
005a13f6  mov ecx, dword ptr [ebp - 0x284] 
005a13fc  push ebx 
005a13fd  call dword ptr [ecx + 0x6c] 
005a1400  test eax, eax 
005a1402  jge 0x5a1413 
005a1404  push 0x6c 
005a1406  push 0x4113c0 
005a140b  push ebx 
005a140c  push eax 
005a140d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1413  lea edx, [ebp - 0x84] 
005a1419  push edx 
005a141a  lea eax, [ebp - 0x80] 
005a141d  push eax 
005a141e  lea ecx, [ebp - 0x7c] 
005a1421  push ecx 
005a1422  push 3 
005a1424  call dword ptr [0x5ea300] __vbaFreeObjList
005a142a  mov edx, dword ptr [esi] 
005a142c  add esp, 0x10 
005a142f  push esi 
005a1430  call dword ptr [edx + 0x320] 
005a1436  push eax 
005a1437  lea eax, [ebp - 0x84] 
005a143d  push eax 
005a143e  call edi 
005a1440  mov ecx, dword ptr [esi] 
005a1442  push esi 
005a1443  mov dword ptr [ebp - 0x12c], eax 
005a1449  call dword ptr [ecx + 0x30c] 
005a144f  push eax 
005a1450  lea edx, [ebp - 0x7c] 
005a1453  push edx 
005a1454  call edi 
005a1456  lea ecx, [ebp - 0x80] 
005a1459  push ecx 
005a145a  mov ebx, eax 
005a145c  mov eax, dword ptr [ebx] 
005a145e  push 0 
005a1460  push ebx 
005a1461  call dword ptr [eax + 0x40] 
005a1464  test eax, eax 
005a1466  jge 0x5a1477 
005a1468  push 0x40 
005a146a  push 0x40dadc 
005a146f  push ebx 
005a1470  push eax 
005a1471  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1477  mov eax, dword ptr [ebp - 0x80] 
005a147a  mov edx, dword ptr [eax] 
005a147c  lea ecx, [ebp - 0x118] 
005a1482  push ecx 
005a1483  push eax 
005a1484  mov ebx, eax 
005a1486  call dword ptr [edx + 0x78] 
005a1489  test eax, eax 
005a148b  jge 0x5a149c 
005a148d  push 0x78 
005a148f  push 0x4113c0 
005a1494  push ebx 
005a1495  push eax 
005a1496  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a149c  fld dword ptr [ebp - 0x118] 
005a14a2  mov edx, dword ptr [ebp - 0x12c] 
005a14a8  fmul qword ptr [0x401c08] 
005a14ae  mov ebx, dword ptr [edx] 
005a14b0  fnstsw ax 
005a14b2  test al, 0xd 
005a14b4  jne 0x5a28d6 
005a14ba  call dword ptr [0x5ea504] __vbaFPInt
005a14c0  fstp dword ptr [ebp - 0x288] 
005a14c6  fld dword ptr [ebp - 0x288] 
005a14cc  push ecx 
005a14cd  mov dword ptr [ebp - 0x28c], ebx 
005a14d3  fstp dword ptr [esp] 
005a14d6  mov ebx, dword ptr [ebp - 0x12c] 
005a14dc  mov eax, dword ptr [ebp - 0x28c] 
005a14e2  push ebx 
005a14e3  call dword ptr [eax + 0x7c] 
005a14e6  test eax, eax 
005a14e8  jge 0x5a14f9 
005a14ea  push 0x7c 
005a14ec  push 0x4113c0 
005a14f1  push ebx 
005a14f2  push eax 
005a14f3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a14f9  lea ecx, [ebp - 0x84] 
005a14ff  push ecx 
005a1500  lea edx, [ebp - 0x80] 
005a1503  push edx 
005a1504  lea eax, [ebp - 0x7c] 
005a1507  push eax 
005a1508  push 3 
005a150a  call dword ptr [0x5ea300] __vbaFreeObjList
005a1510  mov ecx, dword ptr [esi] 
005a1512  add esp, 0x10 
005a1515  push esi 
005a1516  call dword ptr [ecx + 0x30c] 
005a151c  push eax 
005a151d  lea edx, [ebp - 0x84] 
005a1523  push edx 
005a1524  call edi 
005a1526  lea ecx, [ebp - 0x88] 
005a152c  push ecx 
005a152d  mov ebx, eax 
005a152f  mov eax, dword ptr [ebx] 
005a1531  push 0 
005a1533  push ebx 
005a1534  call dword ptr [eax + 0x40] 
005a1537  test eax, eax 
005a1539  jge 0x5a154a 
005a153b  push 0x40 
005a153d  push 0x40dadc 
005a1542  push ebx 
005a1543  push eax 
005a1544  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a154a  mov edx, dword ptr [ebp - 0x88] 
005a1550  mov eax, dword ptr [esi] 
005a1552  push esi 
005a1553  mov dword ptr [ebp - 0x134], edx 
005a1559  call dword ptr [eax + 0x30c] 
005a155f  push eax 
005a1560  lea ecx, [ebp - 0x7c] 
005a1563  push ecx 
005a1564  call edi 
005a1566  mov ebx, eax 
005a1568  mov edx, dword ptr [ebx] 
005a156a  lea eax, [ebp - 0x80] 
005a156d  push eax 
005a156e  push 0 
005a1570  push ebx 
005a1571  call dword ptr [edx + 0x40] 
005a1574  test eax, eax 
005a1576  jge 0x5a1587 
005a1578  push 0x40 
005a157a  push 0x40dadc 
005a157f  push ebx 
005a1580  push eax 
005a1581  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1587  mov eax, dword ptr [ebp - 0x80] 
005a158a  mov ecx, dword ptr [eax] 
005a158c  lea edx, [ebp - 0x118] 
005a1592  push edx 
005a1593  push eax 
005a1594  mov ebx, eax 
005a1596  call dword ptr [ecx + 0x60] 
005a1599  test eax, eax 
005a159b  jge 0x5a15ac 
005a159d  push 0x60 
005a159f  push 0x4113c0 
005a15a4  push ebx 
005a15a5  push eax 
005a15a6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a15ac  fld dword ptr [ebp - 0x118] 
005a15b2  mov eax, dword ptr [ebp - 0x134] 
005a15b8  fmul qword ptr [0x401c08] 
005a15be  mov ebx, dword ptr [eax] 
005a15c0  fnstsw ax 
005a15c2  test al, 0xd 
005a15c4  jne 0x5a28d6 
005a15ca  call dword ptr [0x5ea504] __vbaFPInt
005a15d0  fstp dword ptr [ebp - 0x290] 
005a15d6  fld dword ptr [ebp - 0x290] 
005a15dc  push ecx 
005a15dd  mov dword ptr [ebp - 0x294], ebx 
005a15e3  fstp dword ptr [esp] 
005a15e6  mov ebx, dword ptr [ebp - 0x134] 
005a15ec  mov ecx, dword ptr [ebp - 0x294] 
005a15f2  push ebx 
005a15f3  call dword ptr [ecx + 0x64] 
005a15f6  test eax, eax 
005a15f8  jge 0x5a1609 
005a15fa  push 0x64 
005a15fc  push 0x4113c0 
005a1601  push ebx 
005a1602  push eax 
005a1603  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1609  lea edx, [ebp - 0x88] 
005a160f  push edx 
005a1610  lea eax, [ebp - 0x84] 
005a1616  push eax 
005a1617  lea ecx, [ebp - 0x80] 
005a161a  push ecx 
005a161b  lea edx, [ebp - 0x7c] 
005a161e  push edx 
005a161f  push 4 
005a1621  call dword ptr [0x5ea300] __vbaFreeObjList
005a1627  mov eax, dword ptr [esi] 
005a1629  add esp, 0x14 
005a162c  push esi 
005a162d  call dword ptr [eax + 0x30c] 
005a1633  push eax 
005a1634  lea ecx, [ebp - 0x84] 
005a163a  push ecx 
005a163b  call edi 
005a163d  mov ebx, eax 
005a163f  mov edx, dword ptr [ebx] 
005a1641  lea eax, [ebp - 0x88] 
005a1647  push eax 
005a1648  push 0 
005a164a  push ebx 
005a164b  call dword ptr [edx + 0x40] 
005a164e  test eax, eax 
005a1650  jge 0x5a1661 
005a1652  push 0x40 
005a1654  push 0x40dadc 
005a1659  push ebx 
005a165a  push eax 
005a165b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1661  mov ecx, dword ptr [ebp - 0x88] 
005a1667  mov edx, dword ptr [esi] 
005a1669  push esi 
005a166a  mov dword ptr [ebp - 0x134], ecx 
005a1670  call dword ptr [edx + 0x30c] 
005a1676  push eax 
005a1677  lea eax, [ebp - 0x7c] 
005a167a  push eax 
005a167b  call edi 
005a167d  lea edx, [ebp - 0x80] 
005a1680  push edx 
005a1681  mov ebx, eax 
005a1683  mov ecx, dword ptr [ebx] 
005a1685  push 0 
005a1687  push ebx 
005a1688  call dword ptr [ecx + 0x40] 
005a168b  test eax, eax 
005a168d  jge 0x5a169e 
005a168f  push 0x40 
005a1691  push 0x40dadc 
005a1696  push ebx 
005a1697  push eax 
005a1698  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a169e  mov eax, dword ptr [ebp - 0x80] 
005a16a1  mov ecx, dword ptr [eax] 
005a16a3  lea edx, [ebp - 0x118] 
005a16a9  push edx 
005a16aa  push eax 
005a16ab  mov ebx, eax 
005a16ad  call dword ptr [ecx + 0x70] 
005a16b0  test eax, eax 
005a16b2  jge 0x5a16c3 
005a16b4  push 0x70 
005a16b6  push 0x4113c0 
005a16bb  push ebx 
005a16bc  push eax 
005a16bd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a16c3  fld dword ptr [ebp - 0x118] 
005a16c9  mov eax, dword ptr [ebp - 0x134] 
005a16cf  fmul qword ptr [0x401c08] 
005a16d5  mov ebx, dword ptr [eax] 
005a16d7  fnstsw ax 
005a16d9  test al, 0xd 
005a16db  jne 0x5a28d6 
005a16e1  call dword ptr [0x5ea504] __vbaFPInt
005a16e7  fstp dword ptr [ebp - 0x298] 
005a16ed  fld dword ptr [ebp - 0x298] 
005a16f3  push ecx 
005a16f4  mov dword ptr [ebp - 0x29c], ebx 
005a16fa  fstp dword ptr [esp] 
005a16fd  mov ebx, dword ptr [ebp - 0x134] 
005a1703  mov ecx, dword ptr [ebp - 0x29c] 
005a1709  push ebx 
005a170a  call dword ptr [ecx + 0x74] 
005a170d  test eax, eax 
005a170f  jge 0x5a1720 
005a1711  push 0x74 
005a1713  push 0x4113c0 
005a1718  push ebx 
005a1719  push eax 
005a171a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1720  lea edx, [ebp - 0x88] 
005a1726  push edx 
005a1727  lea eax, [ebp - 0x84] 
005a172d  push eax 
005a172e  lea ecx, [ebp - 0x80] 
005a1731  push ecx 
005a1732  lea edx, [ebp - 0x7c] 
005a1735  push edx 
005a1736  push 4 
005a1738  call dword ptr [0x5ea300] __vbaFreeObjList
005a173e  mov eax, dword ptr [esi] 
005a1740  add esp, 0x14 
005a1743  push esi 
005a1744  call dword ptr [eax + 0x30c] 
005a174a  push eax 
005a174b  lea ecx, [ebp - 0x84] 
005a1751  push ecx 
005a1752  call edi 
005a1754  mov ebx, eax 
005a1756  mov edx, dword ptr [ebx] 
005a1758  lea eax, [ebp - 0x88] 
005a175e  push eax 
005a175f  push 0 
005a1761  push ebx 
005a1762  call dword ptr [edx + 0x40] 
005a1765  test eax, eax 
005a1767  jge 0x5a1778 
005a1769  push 0x40 
005a176b  push 0x40dadc 
005a1770  push ebx 
005a1771  push eax 
005a1772  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1778  mov ecx, dword ptr [ebp - 0x88] 
005a177e  mov edx, dword ptr [esi] 
005a1780  push esi 
005a1781  mov dword ptr [ebp - 0x134], ecx 
005a1787  call dword ptr [edx + 0x30c] 
005a178d  push eax 
005a178e  lea eax, [ebp - 0x7c] 
005a1791  push eax 
005a1792  call edi 
005a1794  lea edx, [ebp - 0x80] 
005a1797  push edx 
005a1798  mov ebx, eax 
005a179a  mov ecx, dword ptr [ebx] 
005a179c  push 0 
005a179e  push ebx 
005a179f  call dword ptr [ecx + 0x40] 
005a17a2  test eax, eax 
005a17a4  jge 0x5a17b5 
005a17a6  push 0x40 
005a17a8  push 0x40dadc 
005a17ad  push ebx 
005a17ae  push eax 
005a17af  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a17b5  mov eax, dword ptr [ebp - 0x80] 
005a17b8  mov ecx, dword ptr [eax] 
005a17ba  lea edx, [ebp - 0x118] 
005a17c0  push edx 
005a17c1  push eax 
005a17c2  mov ebx, eax 
005a17c4  call dword ptr [ecx + 0x68] 
005a17c7  test eax, eax 
005a17c9  jge 0x5a17da 
005a17cb  push 0x68 
005a17cd  push 0x4113c0 
005a17d2  push ebx 
005a17d3  push eax 
005a17d4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a17da  fld dword ptr [ebp - 0x118] 
005a17e0  mov eax, dword ptr [ebp - 0x134] 
005a17e6  fmul qword ptr [0x401c08] 
005a17ec  mov ebx, dword ptr [eax] 
005a17ee  fnstsw ax 
005a17f0  test al, 0xd 
005a17f2  jne 0x5a28d6 
005a17f8  call dword ptr [0x5ea504] __vbaFPInt
005a17fe  fstp dword ptr [ebp - 0x2a0] 
005a1804  fld dword ptr [ebp - 0x2a0] 
005a180a  push ecx 
005a180b  mov dword ptr [ebp - 0x2a4], ebx 
005a1811  fstp dword ptr [esp] 
005a1814  mov ebx, dword ptr [ebp - 0x134] 
005a181a  mov ecx, dword ptr [ebp - 0x2a4] 
005a1820  push ebx 
005a1821  call dword ptr [ecx + 0x6c] 
005a1824  test eax, eax 
005a1826  jge 0x5a1837 
005a1828  push 0x6c 
005a182a  push 0x4113c0 
005a182f  push ebx 
005a1830  push eax 
005a1831  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1837  lea edx, [ebp - 0x88] 
005a183d  push edx 
005a183e  lea eax, [ebp - 0x84] 
005a1844  push eax 
005a1845  lea ecx, [ebp - 0x80] 
005a1848  push ecx 
005a1849  lea edx, [ebp - 0x7c] 
005a184c  push edx 
005a184d  push 4 
005a184f  call dword ptr [0x5ea300] __vbaFreeObjList
005a1855  mov eax, dword ptr [esi] 
005a1857  add esp, 0x14 
005a185a  push esi 
005a185b  call dword ptr [eax + 0x30c] 
005a1861  push eax 
005a1862  lea ecx, [ebp - 0x84] 
005a1868  push ecx 
005a1869  call edi 
005a186b  mov ebx, eax 
005a186d  mov edx, dword ptr [ebx] 
005a186f  lea eax, [ebp - 0x88] 
005a1875  push eax 
005a1876  push 0 
005a1878  push ebx 
005a1879  call dword ptr [edx + 0x40] 
005a187c  test eax, eax 
005a187e  jge 0x5a188f 
005a1880  push 0x40 
005a1882  push 0x40dadc 
005a1887  push ebx 
005a1888  push eax 
005a1889  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a188f  mov ecx, dword ptr [ebp - 0x88] 
005a1895  mov edx, dword ptr [esi] 
005a1897  push esi 
005a1898  mov dword ptr [ebp - 0x134], ecx 
005a189e  call dword ptr [edx + 0x30c] 
005a18a4  push eax 
005a18a5  lea eax, [ebp - 0x7c] 
005a18a8  push eax 
005a18a9  call edi 
005a18ab  lea edx, [ebp - 0x80] 
005a18ae  push edx 
005a18af  mov ebx, eax 
005a18b1  mov ecx, dword ptr [ebx] 
005a18b3  push 0 
005a18b5  push ebx 
005a18b6  call dword ptr [ecx + 0x40] 
005a18b9  test eax, eax 
005a18bb  jge 0x5a18cc 
005a18bd  push 0x40 
005a18bf  push 0x40dadc 
005a18c4  push ebx 
005a18c5  push eax 
005a18c6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a18cc  mov eax, dword ptr [ebp - 0x80] 
005a18cf  mov ecx, dword ptr [eax] 
005a18d1  lea edx, [ebp - 0x118] 
005a18d7  push edx 
005a18d8  push eax 
005a18d9  mov ebx, eax 
005a18db  call dword ptr [ecx + 0x78] 
005a18de  test eax, eax 
005a18e0  jge 0x5a18f1 
005a18e2  push 0x78 
005a18e4  push 0x4113c0 
005a18e9  push ebx 
005a18ea  push eax 
005a18eb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a18f1  fld dword ptr [ebp - 0x118] 
005a18f7  mov eax, dword ptr [ebp - 0x134] 
005a18fd  fmul qword ptr [0x401c08] 
005a1903  mov ebx, dword ptr [eax] 
005a1905  fnstsw ax 
005a1907  test al, 0xd 
005a1909  jne 0x5a28d6 
005a190f  call dword ptr [0x5ea504] __vbaFPInt
005a1915  fstp dword ptr [ebp - 0x2a8] 
005a191b  fld dword ptr [ebp - 0x2a8] 
005a1921  push ecx 
005a1922  mov dword ptr [ebp - 0x2ac], ebx 
005a1928  fstp dword ptr [esp] 
005a192b  mov ebx, dword ptr [ebp - 0x134] 
005a1931  mov ecx, dword ptr [ebp - 0x2ac] 
005a1937  push ebx 
005a1938  call dword ptr [ecx + 0x7c] 
005a193b  test eax, eax 
005a193d  jge 0x5a194e 
005a193f  push 0x7c 
005a1941  push 0x4113c0 
005a1946  push ebx 
005a1947  push eax 
005a1948  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a194e  lea edx, [ebp - 0x88] 
005a1954  push edx 
005a1955  lea eax, [ebp - 0x84] 
005a195b  push eax 
005a195c  lea ecx, [ebp - 0x80] 
005a195f  push ecx 
005a1960  lea edx, [ebp - 0x7c] 
005a1963  push edx 
005a1964  push 4 
005a1966  call dword ptr [0x5ea300] __vbaFreeObjList
005a196c  mov eax, dword ptr [esi] 
005a196e  add esp, 0x14 
005a1971  push esi 
005a1972  call dword ptr [eax + 0x30c] 
005a1978  push eax 
005a1979  lea ecx, [ebp - 0x84] 
005a197f  push ecx 
005a1980  call edi 
005a1982  mov ebx, eax 
005a1984  mov edx, dword ptr [ebx] 
005a1986  lea eax, [ebp - 0x88] 
005a198c  push eax 
005a198d  push 2 
005a198f  push ebx 
005a1990  call dword ptr [edx + 0x40] 
005a1993  test eax, eax 
005a1995  jge 0x5a19a6 
005a1997  push 0x40 
005a1999  push 0x40dadc 
005a199e  push ebx 
005a199f  push eax 
005a19a0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a19a6  mov ecx, dword ptr [ebp - 0x88] 
005a19ac  mov edx, dword ptr [esi] 
005a19ae  push esi 
005a19af  mov dword ptr [ebp - 0x134], ecx 
005a19b5  call dword ptr [edx + 0x30c] 
005a19bb  push eax 
005a19bc  lea eax, [ebp - 0x7c] 
005a19bf  push eax 
005a19c0  call edi 
005a19c2  lea edx, [ebp - 0x80] 
005a19c5  push edx 
005a19c6  mov ebx, eax 
005a19c8  mov ecx, dword ptr [ebx] 
005a19ca  push 2 
005a19cc  push ebx 
005a19cd  call dword ptr [ecx + 0x40] 
005a19d0  test eax, eax 
005a19d2  jge 0x5a19e3 
005a19d4  push 0x40 
005a19d6  push 0x40dadc 
005a19db  push ebx 
005a19dc  push eax 
005a19dd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a19e3  mov eax, dword ptr [ebp - 0x80] 
005a19e6  mov ecx, dword ptr [eax] 
005a19e8  lea edx, [ebp - 0x118] 
005a19ee  push edx 
005a19ef  push eax 
005a19f0  mov ebx, eax 
005a19f2  call dword ptr [ecx + 0x60] 
005a19f5  test eax, eax 
005a19f7  jge 0x5a1a08 
005a19f9  push 0x60 
005a19fb  push 0x4113c0 
005a1a00  push ebx 
005a1a01  push eax 
005a1a02  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1a08  fld dword ptr [ebp - 0x118] 
005a1a0e  mov eax, dword ptr [ebp - 0x134] 
005a1a14  fmul qword ptr [0x401c08] 
005a1a1a  mov ebx, dword ptr [eax] 
005a1a1c  fnstsw ax 
005a1a1e  test al, 0xd 
005a1a20  jne 0x5a28d6 
005a1a26  call dword ptr [0x5ea504] __vbaFPInt
005a1a2c  fstp dword ptr [ebp - 0x2b0] 
005a1a32  fld dword ptr [ebp - 0x2b0] 
005a1a38  push ecx 
005a1a39  mov dword ptr [ebp - 0x2b4], ebx 
005a1a3f  fstp dword ptr [esp] 
005a1a42  mov ebx, dword ptr [ebp - 0x134] 
005a1a48  mov ecx, dword ptr [ebp - 0x2b4] 
005a1a4e  push ebx 
005a1a4f  call dword ptr [ecx + 0x64] 
005a1a52  test eax, eax 
005a1a54  jge 0x5a1a65 
005a1a56  push 0x64 
005a1a58  push 0x4113c0 
005a1a5d  push ebx 
005a1a5e  push eax 
005a1a5f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1a65  lea edx, [ebp - 0x88] 
005a1a6b  push edx 
005a1a6c  lea eax, [ebp - 0x84] 
005a1a72  push eax 
005a1a73  lea ecx, [ebp - 0x80] 
005a1a76  push ecx 
005a1a77  lea edx, [ebp - 0x7c] 
005a1a7a  push edx 
005a1a7b  push 4 
005a1a7d  call dword ptr [0x5ea300] __vbaFreeObjList
005a1a83  mov eax, dword ptr [esi] 
005a1a85  add esp, 0x14 
005a1a88  push esi 
005a1a89  call dword ptr [eax + 0x30c] 
005a1a8f  push eax 
005a1a90  lea ecx, [ebp - 0x84] 
005a1a96  push ecx 
005a1a97  call edi 
005a1a99  mov ebx, eax 
005a1a9b  mov edx, dword ptr [ebx] 
005a1a9d  lea eax, [ebp - 0x88] 
005a1aa3  push eax 
005a1aa4  push 2 
005a1aa6  push ebx 
005a1aa7  call dword ptr [edx + 0x40] 
005a1aaa  test eax, eax 
005a1aac  jge 0x5a1abd 
005a1aae  push 0x40 
005a1ab0  push 0x40dadc 
005a1ab5  push ebx 
005a1ab6  push eax 
005a1ab7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1abd  mov ecx, dword ptr [ebp - 0x88] 
005a1ac3  mov edx, dword ptr [esi] 
005a1ac5  push esi 
005a1ac6  mov dword ptr [ebp - 0x134], ecx 
005a1acc  call dword ptr [edx + 0x30c] 
005a1ad2  push eax 
005a1ad3  lea eax, [ebp - 0x7c] 
005a1ad6  push eax 
005a1ad7  call edi 
005a1ad9  lea edx, [ebp - 0x80] 
005a1adc  push edx 
005a1add  mov ebx, eax 
005a1adf  mov ecx, dword ptr [ebx] 
005a1ae1  push 2 
005a1ae3  push ebx 
005a1ae4  call dword ptr [ecx + 0x40] 
005a1ae7  test eax, eax 
005a1ae9  jge 0x5a1afa 
005a1aeb  push 0x40 
005a1aed  push 0x40dadc 
005a1af2  push ebx 
005a1af3  push eax 
005a1af4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1afa  mov eax, dword ptr [ebp - 0x80] 
005a1afd  mov ecx, dword ptr [eax] 
005a1aff  lea edx, [ebp - 0x118] 
005a1b05  push edx 
005a1b06  push eax 
005a1b07  mov ebx, eax 
005a1b09  call dword ptr [ecx + 0x70] 
005a1b0c  test eax, eax 
005a1b0e  jge 0x5a1b1f 
005a1b10  push 0x70 
005a1b12  push 0x4113c0 
005a1b17  push ebx 
005a1b18  push eax 
005a1b19  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1b1f  fld dword ptr [ebp - 0x118] 
005a1b25  mov eax, dword ptr [ebp - 0x134] 
005a1b2b  fmul qword ptr [0x401c08] 
005a1b31  mov ebx, dword ptr [eax] 
005a1b33  fnstsw ax 
005a1b35  test al, 0xd 
005a1b37  jne 0x5a28d6 
005a1b3d  call dword ptr [0x5ea504] __vbaFPInt
005a1b43  fstp dword ptr [ebp - 0x2b8] 
005a1b49  fld dword ptr [ebp - 0x2b8] 
005a1b4f  push ecx 
005a1b50  mov dword ptr [ebp - 0x2bc], ebx 
005a1b56  fstp dword ptr [esp] 
005a1b59  mov ebx, dword ptr [ebp - 0x134] 
005a1b5f  mov ecx, dword ptr [ebp - 0x2bc] 
005a1b65  push ebx 
005a1b66  call dword ptr [ecx + 0x74] 
005a1b69  test eax, eax 
005a1b6b  jge 0x5a1b7c 
005a1b6d  push 0x74 
005a1b6f  push 0x4113c0 
005a1b74  push ebx 
005a1b75  push eax 
005a1b76  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1b7c  lea edx, [ebp - 0x88] 
005a1b82  push edx 
005a1b83  lea eax, [ebp - 0x84] 
005a1b89  push eax 
005a1b8a  lea ecx, [ebp - 0x80] 
005a1b8d  push ecx 
005a1b8e  lea edx, [ebp - 0x7c] 
005a1b91  push edx 
005a1b92  push 4 
005a1b94  call dword ptr [0x5ea300] __vbaFreeObjList
005a1b9a  mov eax, dword ptr [esi] 
005a1b9c  add esp, 0x14 
005a1b9f  push esi 
005a1ba0  call dword ptr [eax + 0x30c] 
005a1ba6  push eax 
005a1ba7  lea ecx, [ebp - 0x84] 
005a1bad  push ecx 
005a1bae  call edi 
005a1bb0  mov ebx, eax 
005a1bb2  mov edx, dword ptr [ebx] 
005a1bb4  lea eax, [ebp - 0x88] 
005a1bba  push eax 
005a1bbb  push 2 
005a1bbd  push ebx 
005a1bbe  call dword ptr [edx + 0x40] 
005a1bc1  test eax, eax 
005a1bc3  jge 0x5a1bd4 
005a1bc5  push 0x40 
005a1bc7  push 0x40dadc 
005a1bcc  push ebx 
005a1bcd  push eax 
005a1bce  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1bd4  mov ecx, dword ptr [ebp - 0x88] 
005a1bda  mov edx, dword ptr [esi] 
005a1bdc  push esi 
005a1bdd  mov dword ptr [ebp - 0x134], ecx 
005a1be3  call dword ptr [edx + 0x30c] 
005a1be9  push eax 
005a1bea  lea eax, [ebp - 0x7c] 
005a1bed  push eax 
005a1bee  call edi 
005a1bf0  lea edx, [ebp - 0x80] 
005a1bf3  push edx 
005a1bf4  mov ebx, eax 
005a1bf6  mov ecx, dword ptr [ebx] 
005a1bf8  push 2 
005a1bfa  push ebx 
005a1bfb  call dword ptr [ecx + 0x40] 
005a1bfe  test eax, eax 
005a1c00  jge 0x5a1c11 
005a1c02  push 0x40 
005a1c04  push 0x40dadc 
005a1c09  push ebx 
005a1c0a  push eax 
005a1c0b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1c11  mov eax, dword ptr [ebp - 0x80] 
005a1c14  mov ecx, dword ptr [eax] 
005a1c16  lea edx, [ebp - 0x118] 
005a1c1c  push edx 
005a1c1d  push eax 
005a1c1e  mov ebx, eax 
005a1c20  call dword ptr [ecx + 0x68] 
005a1c23  test eax, eax 
005a1c25  jge 0x5a1c36 
005a1c27  push 0x68 
005a1c29  push 0x4113c0 
005a1c2e  push ebx 
005a1c2f  push eax 
005a1c30  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1c36  fld dword ptr [ebp - 0x118] 
005a1c3c  mov eax, dword ptr [ebp - 0x134] 
005a1c42  fmul qword ptr [0x401c08] 
005a1c48  mov ebx, dword ptr [eax] 
005a1c4a  fnstsw ax 
005a1c4c  test al, 0xd 
005a1c4e  jne 0x5a28d6 
005a1c54  call dword ptr [0x5ea504] __vbaFPInt
005a1c5a  fstp dword ptr [ebp - 0x2c0] 
005a1c60  fld dword ptr [ebp - 0x2c0] 
005a1c66  push ecx 
005a1c67  mov dword ptr [ebp - 0x2c4], ebx 
005a1c6d  fstp dword ptr [esp] 
005a1c70  mov ebx, dword ptr [ebp - 0x134] 
005a1c76  mov ecx, dword ptr [ebp - 0x2c4] 
005a1c7c  push ebx 
005a1c7d  call dword ptr [ecx + 0x6c] 
005a1c80  test eax, eax 
005a1c82  jge 0x5a1c93 
005a1c84  push 0x6c 
005a1c86  push 0x4113c0 
005a1c8b  push ebx 
005a1c8c  push eax 
005a1c8d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1c93  lea edx, [ebp - 0x88] 
005a1c99  push edx 
005a1c9a  lea eax, [ebp - 0x84] 
005a1ca0  push eax 
005a1ca1  lea ecx, [ebp - 0x80] 
005a1ca4  push ecx 
005a1ca5  lea edx, [ebp - 0x7c] 
005a1ca8  push edx 
005a1ca9  push 4 
005a1cab  call dword ptr [0x5ea300] __vbaFreeObjList
005a1cb1  mov eax, dword ptr [esi] 
005a1cb3  add esp, 0x14 
005a1cb6  push esi 
005a1cb7  call dword ptr [eax + 0x30c] 
005a1cbd  push eax 
005a1cbe  lea ecx, [ebp - 0x84] 
005a1cc4  push ecx 
005a1cc5  call edi 
005a1cc7  mov ebx, eax 
005a1cc9  mov edx, dword ptr [ebx] 
005a1ccb  lea eax, [ebp - 0x88] 
005a1cd1  push eax 
005a1cd2  push 2 
005a1cd4  push ebx 
005a1cd5  call dword ptr [edx + 0x40] 
005a1cd8  test eax, eax 
005a1cda  jge 0x5a1ceb 
005a1cdc  push 0x40 
005a1cde  push 0x40dadc 
005a1ce3  push ebx 
005a1ce4  push eax 
005a1ce5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1ceb  mov ecx, dword ptr [ebp - 0x88] 
005a1cf1  mov edx, dword ptr [esi] 
005a1cf3  push esi 
005a1cf4  mov dword ptr [ebp - 0x134], ecx 
005a1cfa  call dword ptr [edx + 0x30c] 
005a1d00  push eax 
005a1d01  lea eax, [ebp - 0x7c] 
005a1d04  push eax 
005a1d05  call edi 
005a1d07  lea edx, [ebp - 0x80] 
005a1d0a  push edx 
005a1d0b  mov ebx, eax 
005a1d0d  mov ecx, dword ptr [ebx] 
005a1d0f  push 2 
005a1d11  push ebx 
005a1d12  call dword ptr [ecx + 0x40] 
005a1d15  test eax, eax 
005a1d17  jge 0x5a1d28 
005a1d19  push 0x40 
005a1d1b  push 0x40dadc 
005a1d20  push ebx 
005a1d21  push eax 
005a1d22  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1d28  mov eax, dword ptr [ebp - 0x80] 
005a1d2b  mov ecx, dword ptr [eax] 
005a1d2d  lea edx, [ebp - 0x118] 
005a1d33  push edx 
005a1d34  push eax 
005a1d35  mov ebx, eax 
005a1d37  call dword ptr [ecx + 0x78] 
005a1d3a  test eax, eax 
005a1d3c  jge 0x5a1d4d 
005a1d3e  push 0x78 
005a1d40  push 0x4113c0 
005a1d45  push ebx 
005a1d46  push eax 
005a1d47  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1d4d  fld dword ptr [ebp - 0x118] 
005a1d53  mov eax, dword ptr [ebp - 0x134] 
005a1d59  fmul qword ptr [0x401c08] 
005a1d5f  mov ebx, dword ptr [eax] 
005a1d61  fnstsw ax 
005a1d63  test al, 0xd 
005a1d65  jne 0x5a28d6 
005a1d6b  call dword ptr [0x5ea504] __vbaFPInt
005a1d71  fstp dword ptr [ebp - 0x2c8] 
005a1d77  fld dword ptr [ebp - 0x2c8] 
005a1d7d  push ecx 
005a1d7e  mov dword ptr [ebp - 0x2cc], ebx 
005a1d84  fstp dword ptr [esp] 
005a1d87  mov ebx, dword ptr [ebp - 0x134] 
005a1d8d  mov ecx, dword ptr [ebp - 0x2cc] 
005a1d93  push ebx 
005a1d94  call dword ptr [ecx + 0x7c] 
005a1d97  test eax, eax 
005a1d99  jge 0x5a1daa 
005a1d9b  push 0x7c 
005a1d9d  push 0x4113c0 
005a1da2  push ebx 
005a1da3  push eax 
005a1da4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1daa  lea edx, [ebp - 0x88] 
005a1db0  push edx 
005a1db1  lea eax, [ebp - 0x84] 
005a1db7  push eax 
005a1db8  lea ecx, [ebp - 0x80] 
005a1dbb  push ecx 
005a1dbc  lea edx, [ebp - 0x7c] 
005a1dbf  push edx 
005a1dc0  push 4 
005a1dc2  call dword ptr [0x5ea300] __vbaFreeObjList
005a1dc8  mov eax, dword ptr [esi] 
005a1dca  add esp, 0x14 
005a1dcd  push esi 
005a1dce  call dword ptr [eax + 0x30c] 
005a1dd4  push eax 
005a1dd5  lea ecx, [ebp - 0x84] 
005a1ddb  push ecx 
005a1ddc  call edi 
005a1dde  mov ebx, eax 
005a1de0  mov edx, dword ptr [ebx] 
005a1de2  lea eax, [ebp - 0x88] 
005a1de8  push eax 
005a1de9  push 3 
005a1deb  push ebx 
005a1dec  call dword ptr [edx + 0x40] 
005a1def  test eax, eax 
005a1df1  jge 0x5a1e02 
005a1df3  push 0x40 
005a1df5  push 0x40dadc 
005a1dfa  push ebx 
005a1dfb  push eax 
005a1dfc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1e02  mov ecx, dword ptr [ebp - 0x88] 
005a1e08  mov edx, dword ptr [esi] 
005a1e0a  push esi 
005a1e0b  mov dword ptr [ebp - 0x134], ecx 
005a1e11  call dword ptr [edx + 0x30c] 
005a1e17  push eax 
005a1e18  lea eax, [ebp - 0x7c] 
005a1e1b  push eax 
005a1e1c  call edi 
005a1e1e  lea edx, [ebp - 0x80] 
005a1e21  push edx 
005a1e22  mov ebx, eax 
005a1e24  mov ecx, dword ptr [ebx] 
005a1e26  push 3 
005a1e28  push ebx 
005a1e29  call dword ptr [ecx + 0x40] 
005a1e2c  test eax, eax 
005a1e2e  jge 0x5a1e3f 
005a1e30  push 0x40 
005a1e32  push 0x40dadc 
005a1e37  push ebx 
005a1e38  push eax 
005a1e39  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1e3f  mov eax, dword ptr [ebp - 0x80] 
005a1e42  mov ecx, dword ptr [eax] 
005a1e44  lea edx, [ebp - 0x118] 
005a1e4a  push edx 
005a1e4b  push eax 
005a1e4c  mov ebx, eax 
005a1e4e  call dword ptr [ecx + 0x60] 
005a1e51  test eax, eax 
005a1e53  jge 0x5a1e64 
005a1e55  push 0x60 
005a1e57  push 0x4113c0 
005a1e5c  push ebx 
005a1e5d  push eax 
005a1e5e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1e64  fld dword ptr [ebp - 0x118] 
005a1e6a  mov eax, dword ptr [ebp - 0x134] 
005a1e70  fmul qword ptr [0x401c08] 
005a1e76  mov ebx, dword ptr [eax] 
005a1e78  fnstsw ax 
005a1e7a  test al, 0xd 
005a1e7c  jne 0x5a28d6 
005a1e82  call dword ptr [0x5ea504] __vbaFPInt
005a1e88  fstp dword ptr [ebp - 0x2d0] 
005a1e8e  fld dword ptr [ebp - 0x2d0] 
005a1e94  push ecx 
005a1e95  mov dword ptr [ebp - 0x2d4], ebx 
005a1e9b  fstp dword ptr [esp] 
005a1e9e  mov ebx, dword ptr [ebp - 0x134] 
005a1ea4  mov ecx, dword ptr [ebp - 0x2d4] 
005a1eaa  push ebx 
005a1eab  call dword ptr [ecx + 0x64] 
005a1eae  test eax, eax 
005a1eb0  jge 0x5a1ec1 
005a1eb2  push 0x64 
005a1eb4  push 0x4113c0 
005a1eb9  push ebx 
005a1eba  push eax 
005a1ebb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1ec1  lea edx, [ebp - 0x88] 
005a1ec7  push edx 
005a1ec8  lea eax, [ebp - 0x84] 
005a1ece  push eax 
005a1ecf  lea ecx, [ebp - 0x80] 
005a1ed2  push ecx 
005a1ed3  lea edx, [ebp - 0x7c] 
005a1ed6  push edx 
005a1ed7  push 4 
005a1ed9  call dword ptr [0x5ea300] __vbaFreeObjList
005a1edf  mov eax, dword ptr [esi] 
005a1ee1  add esp, 0x14 
005a1ee4  push esi 
005a1ee5  call dword ptr [eax + 0x30c] 
005a1eeb  push eax 
005a1eec  lea ecx, [ebp - 0x84] 
005a1ef2  push ecx 
005a1ef3  call edi 
005a1ef5  mov ebx, eax 
005a1ef7  mov edx, dword ptr [ebx] 
005a1ef9  lea eax, [ebp - 0x88] 
005a1eff  push eax 
005a1f00  push 3 
005a1f02  push ebx 
005a1f03  call dword ptr [edx + 0x40] 
005a1f06  test eax, eax 
005a1f08  jge 0x5a1f19 
005a1f0a  push 0x40 
005a1f0c  push 0x40dadc 
005a1f11  push ebx 
005a1f12  push eax 
005a1f13  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1f19  mov ecx, dword ptr [ebp - 0x88] 
005a1f1f  mov edx, dword ptr [esi] 
005a1f21  push esi 
005a1f22  mov dword ptr [ebp - 0x134], ecx 
005a1f28  call dword ptr [edx + 0x30c] 
005a1f2e  push eax 
005a1f2f  lea eax, [ebp - 0x7c] 
005a1f32  push eax 
005a1f33  call edi 
005a1f35  lea edx, [ebp - 0x80] 
005a1f38  push edx 
005a1f39  mov ebx, eax 
005a1f3b  mov ecx, dword ptr [ebx] 
005a1f3d  push 3 
005a1f3f  push ebx 
005a1f40  call dword ptr [ecx + 0x40] 
005a1f43  test eax, eax 
005a1f45  jge 0x5a1f56 
005a1f47  push 0x40 
005a1f49  push 0x40dadc 
005a1f4e  push ebx 
005a1f4f  push eax 
005a1f50  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1f56  mov eax, dword ptr [ebp - 0x80] 
005a1f59  mov ecx, dword ptr [eax] 
005a1f5b  lea edx, [ebp - 0x118] 
005a1f61  push edx 
005a1f62  push eax 
005a1f63  mov ebx, eax 
005a1f65  call dword ptr [ecx + 0x70] 
005a1f68  test eax, eax 
005a1f6a  jge 0x5a1f7b 
005a1f6c  push 0x70 
005a1f6e  push 0x4113c0 
005a1f73  push ebx 
005a1f74  push eax 
005a1f75  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1f7b  fld dword ptr [ebp - 0x118] 
005a1f81  mov eax, dword ptr [ebp - 0x134] 
005a1f87  fmul qword ptr [0x401c08] 
005a1f8d  mov ebx, dword ptr [eax] 
005a1f8f  fnstsw ax 
005a1f91  test al, 0xd 
005a1f93  jne 0x5a28d6 
005a1f99  call dword ptr [0x5ea504] __vbaFPInt
005a1f9f  fstp dword ptr [ebp - 0x2d8] 
005a1fa5  fld dword ptr [ebp - 0x2d8] 
005a1fab  push ecx 
005a1fac  mov dword ptr [ebp - 0x2dc], ebx 
005a1fb2  fstp dword ptr [esp] 
005a1fb5  mov ebx, dword ptr [ebp - 0x134] 
005a1fbb  mov ecx, dword ptr [ebp - 0x2dc] 
005a1fc1  push ebx 
005a1fc2  call dword ptr [ecx + 0x74] 
005a1fc5  test eax, eax 
005a1fc7  jge 0x5a1fd8 
005a1fc9  push 0x74 
005a1fcb  push 0x4113c0 
005a1fd0  push ebx 
005a1fd1  push eax 
005a1fd2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a1fd8  lea edx, [ebp - 0x88] 
005a1fde  push edx 
005a1fdf  lea eax, [ebp - 0x84] 
005a1fe5  push eax 
005a1fe6  lea ecx, [ebp - 0x80] 
005a1fe9  push ecx 
005a1fea  lea edx, [ebp - 0x7c] 
005a1fed  push edx 
005a1fee  push 4 
005a1ff0  call dword ptr [0x5ea300] __vbaFreeObjList
005a1ff6  mov eax, dword ptr [esi] 
005a1ff8  add esp, 0x14 
005a1ffb  push esi 
005a1ffc  call dword ptr [eax + 0x30c] 
005a2002  push eax 
005a2003  lea ecx, [ebp - 0x84] 
005a2009  push ecx 
005a200a  call edi 
005a200c  mov ebx, eax 
005a200e  mov edx, dword ptr [ebx] 
005a2010  lea eax, [ebp - 0x88] 
005a2016  push eax 
005a2017  push 3 
005a2019  push ebx 
005a201a  call dword ptr [edx + 0x40] 
005a201d  test eax, eax 
005a201f  jge 0x5a2030 
005a2021  push 0x40 
005a2023  push 0x40dadc 
005a2028  push ebx 
005a2029  push eax 
005a202a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a2030  mov ecx, dword ptr [ebp - 0x88] 
005a2036  mov edx, dword ptr [esi] 
005a2038  push esi 
005a2039  mov dword ptr [ebp - 0x134], ecx 
005a203f  call dword ptr [edx + 0x30c] 
005a2045  push eax 
005a2046  lea eax, [ebp - 0x7c] 
005a2049  push eax 
005a204a  call edi 
005a204c  lea edx, [ebp - 0x80] 
005a204f  push edx 
005a2050  mov ebx, eax 
005a2052  mov ecx, dword ptr [ebx] 
005a2054  push 3 
005a2056  push ebx 
005a2057  call dword ptr [ecx + 0x40] 
005a205a  test eax, eax 
005a205c  jge 0x5a206d 
005a205e  push 0x40 
005a2060  push 0x40dadc 
005a2065  push ebx 
005a2066  push eax 
005a2067  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a206d  mov eax, dword ptr [ebp - 0x80] 
005a2070  mov ecx, dword ptr [eax] 
005a2072  lea edx, [ebp - 0x118] 
005a2078  push edx 
005a2079  push eax 
005a207a  mov ebx, eax 
005a207c  call dword ptr [ecx + 0x68] 
005a207f  test eax, eax 
005a2081  jge 0x5a2092 
005a2083  push 0x68 
005a2085  push 0x4113c0 
005a208a  push ebx 
005a208b  push eax 
005a208c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a2092  fld dword ptr [ebp - 0x118] 
005a2098  mov eax, dword ptr [ebp - 0x134] 
005a209e  fmul qword ptr [0x401c08] 
005a20a4  mov ebx, dword ptr [eax] 
005a20a6  fnstsw ax 
005a20a8  test al, 0xd 
005a20aa  jne 0x5a28d6 
005a20b0  call dword ptr [0x5ea504] __vbaFPInt
005a20b6  fstp dword ptr [ebp - 0x2e0] 
005a20bc  fld dword ptr [ebp - 0x2e0] 
005a20c2  push ecx 
005a20c3  mov dword ptr [ebp - 0x2e4], ebx 
005a20c9  fstp dword ptr [esp] 
005a20cc  mov ebx, dword ptr [ebp - 0x134] 
005a20d2  mov ecx, dword ptr [ebp - 0x2e4] 
005a20d8  push ebx 
005a20d9  call dword ptr [ecx + 0x6c] 
005a20dc  test eax, eax 
005a20de  jge 0x5a20ef 
005a20e0  push 0x6c 
005a20e2  push 0x4113c0 
005a20e7  push ebx 
005a20e8  push eax 
005a20e9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a20ef  lea edx, [ebp - 0x88] 
005a20f5  push edx 
005a20f6  lea eax, [ebp - 0x84] 
005a20fc  push eax 
005a20fd  lea ecx, [ebp - 0x80] 
005a2100  push ecx 
005a2101  lea edx, [ebp - 0x7c] 
005a2104  push edx 
005a2105  push 4 
005a2107  call dword ptr [0x5ea300] __vbaFreeObjList
005a210d  mov eax, dword ptr [esi] 
005a210f  add esp, 0x14 
005a2112  push esi 
005a2113  call dword ptr [eax + 0x30c] 
005a2119  push eax 
005a211a  lea ecx, [ebp - 0x84] 
005a2120  push ecx 
005a2121  call edi 
005a2123  mov ebx, eax 
005a2125  mov edx, dword ptr [ebx] 
005a2127  lea eax, [ebp - 0x88] 
005a212d  push eax 
005a212e  push 3 
005a2130  push ebx 
005a2131  call dword ptr [edx + 0x40] 
005a2134  test eax, eax 
005a2136  jge 0x5a2147 
005a2138  push 0x40 
005a213a  push 0x40dadc 
005a213f  push ebx 
005a2140  push eax 
005a2141  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a2147  mov ecx, dword ptr [ebp - 0x88] 
005a214d  mov edx, dword ptr [esi] 
005a214f  push esi 
005a2150  mov dword ptr [ebp - 0x134], ecx 
005a2156  call dword ptr [edx + 0x30c] 
005a215c  push eax 
005a215d  lea eax, [ebp - 0x7c] 
005a2160  push eax 
005a2161  call edi 
005a2163  lea edx, [ebp - 0x80] 
005a2166  push edx 
005a2167  mov ebx, eax 
005a2169  mov ecx, dword ptr [ebx] 
005a216b  push 3 
005a216d  push ebx 
005a216e  call dword ptr [ecx + 0x40] 
005a2171  test eax, eax 
005a2173  jge 0x5a2184 
005a2175  push 0x40 
005a2177  push 0x40dadc 
005a217c  push ebx 
005a217d  push eax 
005a217e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a2184  mov eax, dword ptr [ebp - 0x80] 
005a2187  mov ecx, dword ptr [eax] 
005a2189  lea edx, [ebp - 0x118] 
005a218f  push edx 
005a2190  push eax 
005a2191  mov ebx, eax 
005a2193  call dword ptr [ecx + 0x78] 
005a2196  test eax, eax 
005a2198  jge 0x5a21a9 
005a219a  push 0x78 
005a219c  push 0x4113c0 
005a21a1  push ebx 
005a21a2  push eax 
005a21a3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a21a9  fld dword ptr [ebp - 0x118] 
005a21af  mov eax, dword ptr [ebp - 0x134] 
005a21b5  fmul qword ptr [0x401c08] 
005a21bb  mov ebx, dword ptr [eax] 
005a21bd  fnstsw ax 
005a21bf  test al, 0xd 
005a21c1  jne 0x5a28d6 
005a21c7  call dword ptr [0x5ea504] __vbaFPInt
005a21cd  fstp dword ptr [ebp - 0x2e8] 
005a21d3  fld dword ptr [ebp - 0x2e8] 
005a21d9  push ecx 
005a21da  mov dword ptr [ebp - 0x2ec], ebx 
005a21e0  fstp dword ptr [esp] 
005a21e3  mov ebx, dword ptr [ebp - 0x134] 
005a21e9  mov ecx, dword ptr [ebp - 0x2ec] 
005a21ef  push ebx 
005a21f0  call dword ptr [ecx + 0x7c] 
005a21f3  test eax, eax 
005a21f5  jge 0x5a2206 
005a21f7  push 0x7c 
005a21f9  push 0x4113c0 
005a21fe  push ebx 
005a21ff  push eax 
005a2200  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a2206  lea edx, [ebp - 0x88] 
005a220c  push edx 
005a220d  lea eax, [ebp - 0x84] 
005a2213  push eax 
005a2214  lea ecx, [ebp - 0x80] 
005a2217  push ecx 
005a2218  lea edx, [ebp - 0x7c] 
005a221b  push edx 
005a221c  push 4 
005a221e  call dword ptr [0x5ea300] __vbaFreeObjList
005a2224  mov eax, dword ptr [esi] 
005a2226  add esp, 0x14 
005a2229  push esi 
005a222a  call dword ptr [eax + 0x310] 
005a2230  push eax 
005a2231  lea ecx, [ebp - 0x80] 
005a2234  push ecx 
005a2235  call edi 
005a2237  mov edx, dword ptr [esi] 
005a2239  push esi 
005a223a  mov dword ptr [ebp - 0x124], eax 
005a2240  call dword ptr [edx + 0x310] 
005a2246  push eax 
005a2247  lea eax, [ebp - 0x7c] 
005a224a  push eax 
005a224b  call edi 
005a224d  lea edx, [ebp - 0x118] 
005a2253  mov ebx, eax 
005a2255  mov ecx, dword ptr [ebx] 
005a2257  push edx 
005a2258  push ebx 
005a2259  call dword ptr [ecx + 0x70] 
005a225c  test eax, eax 
005a225e  jge 0x5a226f 
005a2260  push 0x70 
005a2262  push 0x410a68 
005a2267  push ebx 
005a2268  push eax 
005a2269  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a226f  fld dword ptr [ebp - 0x118] 
005a2275  mov eax, dword ptr [ebp - 0x124] 
005a227b  fmul qword ptr [0x401c08] 
005a2281  mov ebx, dword ptr [eax] 
005a2283  fnstsw ax 
005a2285  test al, 0xd 
005a2287  jne 0x5a28d6 
005a228d  call dword ptr [0x5ea504] __vbaFPInt
005a2293  fstp dword ptr [ebp - 0x2f0] 
005a2299  fld dword ptr [ebp - 0x2f0] 
005a229f  push ecx 
005a22a0  mov dword ptr [ebp - 0x2f4], ebx 
005a22a6  fstp dword ptr [esp] 
005a22a9  mov ebx, dword ptr [ebp - 0x124] 
005a22af  mov ecx, dword ptr [ebp - 0x2f4] 
005a22b5  push ebx 
005a22b6  call dword ptr [ecx + 0x74] 
005a22b9  test eax, eax 
005a22bb  jge 0x5a22cc 
005a22bd  push 0x74 
005a22bf  push 0x410a68 
005a22c4  push ebx 
005a22c5  push eax 
005a22c6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a22cc  lea edx, [ebp - 0x80] 
005a22cf  push edx 
005a22d0  lea eax, [ebp - 0x7c] 
005a22d3  push eax 
005a22d4  push 2 
005a22d6  call dword ptr [0x5ea300] __vbaFreeObjList
005a22dc  mov ecx, dword ptr [esi] 
005a22de  add esp, 0xc 
005a22e1  push esi 
005a22e2  call dword ptr [ecx + 0x310] 
005a22e8  push eax 
005a22e9  lea edx, [ebp - 0x80] 
005a22ec  push edx 
005a22ed  call edi 
005a22ef  mov dword ptr [ebp - 0x124], eax 
005a22f5  mov eax, dword ptr [esi] 
005a22f7  push esi 
005a22f8  call dword ptr [eax + 0x310] 
005a22fe  push eax 
005a22ff  lea ecx, [ebp - 0x7c] 
005a2302  push ecx 
005a2303  call edi 
005a2305  mov ebx, eax 
005a2307  mov edx, dword ptr [ebx] 
005a2309  lea eax, [ebp - 0x118] 
005a230f  push eax 
005a2310  push ebx 
005a2311  call dword ptr [edx + 0x68] 
005a2314  test eax, eax 
005a2316  jge 0x5a2327 
005a2318  push 0x68 
005a231a  push 0x410a68 
005a231f  push ebx 
005a2320  push eax 
005a2321  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a2327  fld dword ptr [ebp - 0x118] 
005a232d  mov ecx, dword ptr [ebp - 0x124] 
005a2333  fmul qword ptr [0x401c08] 
005a2339  mov ebx, dword ptr [ecx] 
005a233b  fnstsw ax 
005a233d  test al, 0xd 
005a233f  jne 0x5a28d6 
005a2345  call dword ptr [0x5ea504] __vbaFPInt
005a234b  fstp dword ptr [ebp - 0x2f8] 
005a2351  fld dword ptr [ebp - 0x2f8] 
005a2357  push ecx 
005a2358  mov dword ptr [ebp - 0x2fc], ebx 
005a235e  fstp dword ptr [esp] 
005a2361  mov ebx, dword ptr [ebp - 0x124] 
005a2367  mov edx, dword ptr [ebp - 0x2fc] 
005a236d  push ebx 
005a236e  call dword ptr [edx + 0x6c] 
005a2371  test eax, eax 
005a2373  jge 0x5a2384 
005a2375  push 0x6c 
005a2377  push 0x410a68 
005a237c  push ebx 
005a237d  push eax 
005a237e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a2384  lea eax, [ebp - 0x80] 
005a2387  push eax 
005a2388  lea ecx, [ebp - 0x7c] 
005a238b  push ecx 
005a238c  push 2 
005a238e  call dword ptr [0x5ea300] __vbaFreeObjList
005a2394  mov edx, dword ptr [esi] 
005a2396  add esp, 0xc 
005a2399  push esi 
005a239a  call dword ptr [edx + 0x310] 
005a23a0  push eax 
005a23a1  lea eax, [ebp - 0x80] 
005a23a4  push eax 
005a23a5  call edi 
005a23a7  mov ecx, dword ptr [esi] 
005a23a9  push esi 
005a23aa  mov dword ptr [ebp - 0x124], eax 
005a23b0  call dword ptr [ecx + 0x310] 
005a23b6  push eax 
005a23b7  lea edx, [ebp - 0x7c] 
005a23ba  push edx 
005a23bb  call edi 
005a23bd  lea ecx, [ebp - 0x118] 
005a23c3  mov ebx, eax 
005a23c5  mov eax, dword ptr [ebx] 
005a23c7  push ecx 
005a23c8  push ebx 
005a23c9  call dword ptr [eax + 0x78] 
005a23cc  test eax, eax 
005a23ce  jge 0x5a23df 
005a23d0  push 0x78 
005a23d2  push 0x410a68 
005a23d7  push ebx 
005a23d8  push eax 
005a23d9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a23df  fld dword ptr [ebp - 0x118] 
005a23e5  mov edx, dword ptr [ebp - 0x124] 
005a23eb  fmul qword ptr [0x401c08] 
005a23f1  mov ebx, dword ptr [edx] 
005a23f3  fnstsw ax 
005a23f5  test al, 0xd 
005a23f7  jne 0x5a28d6 
005a23fd  call dword ptr [0x5ea504] __vbaFPInt
005a2403  fstp dword ptr [ebp - 0x300] 
005a2409  fld dword ptr [ebp - 0x300] 
005a240f  push ecx 
005a2410  mov dword ptr [ebp - 0x304], ebx 
005a2416  fstp dword ptr [esp] 
005a2419  mov ebx, dword ptr [ebp - 0x124] 
005a241f  mov eax, dword ptr [ebp - 0x304] 
005a2425  push ebx 
005a2426  call dword ptr [eax + 0x7c] 
005a2429  test eax, eax 
005a242b  jge 0x5a243c 
005a242d  push 0x7c 
005a242f  push 0x410a68 
005a2434  push ebx 
005a2435  push eax 
005a2436  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a243c  lea ecx, [ebp - 0x80] 
005a243f  push ecx 
005a2440  lea edx, [ebp - 0x7c] 
005a2443  push edx 
005a2444  push 2 
005a2446  call dword ptr [0x5ea300] __vbaFreeObjList
005a244c  mov eax, dword ptr [esi] 
005a244e  add esp, 0xc 
005a2451  push esi 
005a2452  call dword ptr [eax + 0x310] 
005a2458  push eax 
005a2459  lea ecx, [ebp - 0x80] 
005a245c  push ecx 
005a245d  call edi 
005a245f  mov edx, dword ptr [esi] 
005a2461  push esi 
005a2462  mov dword ptr [ebp - 0x124], eax 
005a2468  call dword ptr [edx + 0x310] 
005a246e  push eax 
005a246f  lea eax, [ebp - 0x7c] 
005a2472  push eax 
005a2473  call edi 
005a2475  lea edx, [ebp - 0x118] 
005a247b  mov ebx, eax 
005a247d  mov ecx, dword ptr [ebx] 
005a247f  push edx 
005a2480  push ebx 
005a2481  call dword ptr [ecx + 0x80] 
005a2487  test eax, eax 
005a2489  jge 0x5a249d 
005a248b  push 0x80 
005a2490  push 0x410a68 
005a2495  push ebx 
005a2496  push eax 
005a2497  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a249d  fld dword ptr [ebp - 0x118] 
005a24a3  mov eax, dword ptr [ebp - 0x124] 
005a24a9  fmul qword ptr [0x401c08] 
005a24af  mov ebx, dword ptr [eax] 
005a24b1  fnstsw ax 
005a24b3  test al, 0xd 
005a24b5  jne 0x5a28d6 
005a24bb  call dword ptr [0x5ea504] __vbaFPInt
005a24c1  fstp dword ptr [ebp - 0x308] 
005a24c7  fld dword ptr [ebp - 0x308] 
005a24cd  push ecx 
005a24ce  mov dword ptr [ebp - 0x30c], ebx 
005a24d4  fstp dword ptr [esp] 
005a24d7  mov ebx, dword ptr [ebp - 0x124] 
005a24dd  mov ecx, dword ptr [ebp - 0x30c] 
005a24e3  push ebx 
005a24e4  call dword ptr [ecx + 0x84] 
005a24ea  test eax, eax 
005a24ec  jge 0x5a2500 
005a24ee  push 0x84 
005a24f3  push 0x410a68 
005a24f8  push ebx 
005a24f9  push eax 
005a24fa  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a2500  lea edx, [ebp - 0x80] 
005a2503  push edx 
005a2504  lea eax, [ebp - 0x7c] 
005a2507  push eax 
005a2508  push 2 
005a250a  call dword ptr [0x5ea300] __vbaFreeObjList
005a2510  mov ecx, dword ptr [esi] 
005a2512  add esp, 0xc 
005a2515  push esi 
005a2516  call dword ptr [ecx + 0x314] 
005a251c  push eax 
005a251d  lea edx, [ebp - 0x80] 
005a2520  push edx 
005a2521  call edi 
005a2523  mov dword ptr [ebp - 0x124], eax 
005a2529  mov eax, dword ptr [esi] 
005a252b  push esi 
005a252c  call dword ptr [eax + 0x314] 
005a2532  push eax 
005a2533  lea ecx, [ebp - 0x7c] 
005a2536  push ecx 
005a2537  call edi 
005a2539  mov ebx, eax 
005a253b  mov edx, dword ptr [ebx] 
005a253d  lea eax, [ebp - 0x118] 
005a2543  push eax 
005a2544  push ebx 
005a2545  call dword ptr [edx + 0x70] 
005a2548  test eax, eax 
005a254a  jge 0x5a255b 
005a254c  push 0x70 
005a254e  push 0x410a68 
005a2553  push ebx 
005a2554  push eax 
005a2555  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a255b  fld dword ptr [ebp - 0x118] 
005a2561  mov ecx, dword ptr [ebp - 0x124] 
005a2567  fmul qword ptr [0x401c08] 
005a256d  mov ebx, dword ptr [ecx] 
005a256f  fnstsw ax 
005a2571  test al, 0xd 
005a2573  jne 0x5a28d6 
005a2579  call dword ptr [0x5ea504] __vbaFPInt
005a257f  fstp dword ptr [ebp - 0x310] 
005a2585  fld dword ptr [ebp - 0x310] 
005a258b  push ecx 
005a258c  mov dword ptr [ebp - 0x314], ebx 
005a2592  fstp dword ptr [esp] 
005a2595  mov ebx, dword ptr [ebp - 0x124] 
005a259b  mov edx, dword ptr [ebp - 0x314] 
005a25a1  push ebx 
005a25a2  call dword ptr [edx + 0x74] 
005a25a5  test eax, eax 
005a25a7  jge 0x5a25b8 
005a25a9  push 0x74 
005a25ab  push 0x410a68 
005a25b0  push ebx 
005a25b1  push eax 
005a25b2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a25b8  lea eax, [ebp - 0x80] 
005a25bb  push eax 
005a25bc  lea ecx, [ebp - 0x7c] 
005a25bf  push ecx 
005a25c0  push 2 
005a25c2  call dword ptr [0x5ea300] __vbaFreeObjList
005a25c8  mov edx, dword ptr [esi] 
005a25ca  add esp, 0xc 
005a25cd  push esi 
005a25ce  call dword ptr [edx + 0x314] 
005a25d4  push eax 
005a25d5  lea eax, [ebp - 0x80] 
005a25d8  push eax 
005a25d9  call edi 
005a25db  mov ecx, dword ptr [esi] 
005a25dd  push esi 
005a25de  mov dword ptr [ebp - 0x124], eax 
005a25e4  call dword ptr [ecx + 0x314] 
005a25ea  push eax 
005a25eb  lea edx, [ebp - 0x7c] 
005a25ee  push edx 
005a25ef  call edi 
005a25f1  lea ecx, [ebp - 0x118] 
005a25f7  mov ebx, eax 
005a25f9  mov eax, dword ptr [ebx] 
005a25fb  push ecx 
005a25fc  push ebx 
005a25fd  call dword ptr [eax + 0x68] 
005a2600  test eax, eax 
005a2602  jge 0x5a2613 
005a2604  push 0x68 
005a2606  push 0x410a68 
005a260b  push ebx 
005a260c  push eax 
005a260d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a2613  fld dword ptr [ebp - 0x118] 
005a2619  mov edx, dword ptr [ebp - 0x124] 
005a261f  fmul qword ptr [0x401c08] 
005a2625  mov ebx, dword ptr [edx] 
005a2627  fnstsw ax 
005a2629  test al, 0xd 
005a262b  jne 0x5a28d6 
005a2631  call dword ptr [0x5ea504] __vbaFPInt
005a2637  fstp dword ptr [ebp - 0x318] 
005a263d  fld dword ptr [ebp - 0x318] 
005a2643  push ecx 
005a2644  mov dword ptr [ebp - 0x31c], ebx 
005a264a  fstp dword ptr [esp] 
005a264d  mov ebx, dword ptr [ebp - 0x124] 
005a2653  mov eax, dword ptr [ebp - 0x31c] 
005a2659  push ebx 
005a265a  call dword ptr [eax + 0x6c] 
005a265d  test eax, eax 
005a265f  jge 0x5a2670 
005a2661  push 0x6c 
005a2663  push 0x410a68 
005a2668  push ebx 
005a2669  push eax 
005a266a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a2670  lea ecx, [ebp - 0x80] 
005a2673  push ecx 
005a2674  lea edx, [ebp - 0x7c] 
005a2677  push edx 
005a2678  push 2 
005a267a  call dword ptr [0x5ea300] __vbaFreeObjList
005a2680  mov eax, dword ptr [esi] 
005a2682  add esp, 0xc 
005a2685  push esi 
005a2686  call dword ptr [eax + 0x314] 
005a268c  push eax 
005a268d  lea ecx, [ebp - 0x80] 
005a2690  push ecx 
005a2691  call edi 
005a2693  mov edx, dword ptr [esi] 
005a2695  push esi 
005a2696  mov dword ptr [ebp - 0x124], eax 
005a269c  call dword ptr [edx + 0x314] 
005a26a2  push eax 
005a26a3  lea eax, [ebp - 0x7c] 
005a26a6  push eax 
005a26a7  call edi 
005a26a9  lea edx, [ebp - 0x118] 
005a26af  mov ebx, eax 
005a26b1  mov ecx, dword ptr [ebx] 
005a26b3  push edx 
005a26b4  push ebx 
005a26b5  call dword ptr [ecx + 0x78] 
005a26b8  test eax, eax 
005a26ba  jge 0x5a26cb 
005a26bc  push 0x78 
005a26be  push 0x410a68 
005a26c3  push ebx 
005a26c4  push eax 
005a26c5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a26cb  fld dword ptr [ebp - 0x118] 
005a26d1  mov eax, dword ptr [ebp - 0x124] 
005a26d7  fmul qword ptr [0x401c08] 
005a26dd  mov ebx, dword ptr [eax] 
005a26df  fnstsw ax 
005a26e1  test al, 0xd 
005a26e3  jne 0x5a28d6 
005a26e9  call dword ptr [0x5ea504] __vbaFPInt
005a26ef  fstp dword ptr [ebp - 0x320] 
005a26f5  fld dword ptr [ebp - 0x320] 
005a26fb  push ecx 
005a26fc  mov dword ptr [ebp - 0x324], ebx 
005a2702  fstp dword ptr [esp] 
005a2705  mov ebx, dword ptr [ebp - 0x124] 
005a270b  mov ecx, dword ptr [ebp - 0x324] 
005a2711  push ebx 
005a2712  call dword ptr [ecx + 0x7c] 
005a2715  test eax, eax 
005a2717  jge 0x5a2728 
005a2719  push 0x7c 
005a271b  push 0x410a68 
005a2720  push ebx 
005a2721  push eax 
005a2722  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a2728  lea edx, [ebp - 0x80] 
005a272b  push edx 
005a272c  lea eax, [ebp - 0x7c] 
005a272f  push eax 
005a2730  push 2 
005a2732  call dword ptr [0x5ea300] __vbaFreeObjList
005a2738  mov ecx, dword ptr [esi] 
005a273a  add esp, 0xc 
005a273d  push esi 
005a273e  call dword ptr [ecx + 0x314] 
005a2744  push eax 
005a2745  lea edx, [ebp - 0x80] 
005a2748  push edx 
005a2749  call edi 
005a274b  mov ebx, eax 
005a274d  mov eax, dword ptr [esi] 
005a274f  push esi 
005a2750  call dword ptr [eax + 0x314] 
005a2756  push eax 
005a2757  lea ecx, [ebp - 0x7c] 
005a275a  push ecx 
005a275b  call edi 
005a275d  mov esi, eax 
005a275f  mov edx, dword ptr [esi] 
005a2761  lea eax, [ebp - 0x118] 
005a2767  push eax 
005a2768  push esi 
005a2769  call dword ptr [edx + 0x80] 
005a276f  test eax, eax 
005a2771  jge 0x5a2785 
005a2773  push 0x80 
005a2778  push 0x410a68 
005a277d  push esi 
005a277e  push eax 
005a277f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a2785  fld dword ptr [ebp - 0x118] 
005a278b  mov esi, dword ptr [ebx] 
005a278d  fmul qword ptr [0x401c08] 
005a2793  fnstsw ax 
005a2795  test al, 0xd 
005a2797  jne 0x5a28d6 
005a279d  call dword ptr [0x5ea504] __vbaFPInt
005a27a3  fstp dword ptr [ebp - 0x328] 
005a27a9  fld dword ptr [ebp - 0x328] 
005a27af  push ecx 
005a27b0  fstp dword ptr [esp] 
005a27b3  push ebx 
005a27b4  call dword ptr [esi + 0x84] 
005a27ba  test eax, eax 
005a27bc  jge 0x5a27d0 
005a27be  push 0x84 
005a27c3  push 0x410a68 
005a27c8  push ebx 
005a27c9  push eax 
005a27ca  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a27d0  lea ecx, [ebp - 0x80] 
005a27d3  push ecx 
005a27d4  lea edx, [ebp - 0x7c] 
005a27d7  push edx 
005a27d8  push 2 
005a27da  call dword ptr [0x5ea300] __vbaFreeObjList
005a27e0  add esp, 0xc 
005a27e3  mov dword ptr [ebp - 4], 0 
005a27ea  wait  
005a27eb  push 0x5a28b7 
005a27f0  jmp 0x5a2875 
005a27f5  lea eax, [ebp - 0x78] 
005a27f8  push eax 
005a27f9  lea ecx, [ebp - 0x74] 
005a27fc  push ecx 
005a27fd  lea edx, [ebp - 0x70] 
005a2800  push edx 
005a2801  lea eax, [ebp - 0x6c] 
005a2804  push eax 
005a2805  push 4 
005a2807  call dword ptr [0x5ea484] __vbaFreeStrList
005a280d  add esp, 0x14 
005a2810  lea ecx, [ebp - 0x94] 
005a2816  push ecx 
005a2817  lea edx, [ebp - 0x90] 
005a281d  push edx 
005a281e  lea eax, [ebp - 0x8c] 
005a2824  push eax 
005a2825  lea ecx, [ebp - 0x88] 
005a282b  push ecx 
005a282c  lea edx, [ebp - 0x84] 
005a2832  push edx 
005a2833  lea eax, [ebp - 0x80] 
005a2836  push eax 
005a2837  lea ecx, [ebp - 0x7c] 
005a283a  push ecx 
005a283b  push 7 
005a283d  call dword ptr [0x5ea300] __vbaFreeObjList
005a2843  add esp, 0x20 
005a2846  lea edx, [ebp - 0xe4] 
005a284c  push edx 
005a284d  lea eax, [ebp - 0xd4] 
005a2853  push eax 
005a2854  lea ecx, [ebp - 0xc4] 
005a285a  push ecx 
005a285b  lea edx, [ebp - 0xb4] 
005a2861  push edx 
005a2862  lea eax, [ebp - 0xa4] 
005a2868  push eax 
005a2869  push 5 
005a286b  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a2871  add esp, 0x18 
005a2874  ret  
005a2875  lea ecx, [ebp - 0x178] 
005a287b  push ecx 
005a287c  lea edx, [ebp - 0x168] 
005a2882  push edx 
005a2883  lea eax, [ebp - 0x158] 
005a2889  push eax 
005a288a  lea ecx, [ebp - 0x148] 
005a2890  push ecx 
005a2891  push 4 
005a2893  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a2899  mov esi, dword ptr [0x5ea2d8] 
005a289f  add esp, 0x14 
005a28a2  lea ecx, [ebp - 0x34] 
005a28a5  call esi 
005a28a7  lea ecx, [ebp - 0x44] 
005a28aa  call esi 
005a28ac  lea ecx, [ebp - 0x58] 
005a28af  call esi 
005a28b1  lea ecx, [ebp - 0x68] 
005a28b4  jmp esi 
005a28b6  ret  
005a28b7  mov eax, dword ptr [ebp + 8] 
005a28ba  mov edx, dword ptr [eax] 
005a28bc  push eax 
005a28bd  call dword ptr [edx + 8] 
005a28c0  mov ecx, dword ptr [ebp - 0x14] 
005a28c3  mov eax, dword ptr [ebp - 4] 
005a28c6  pop edi 
005a28c7  pop esi 
005a28c8  mov dword ptr fs:[0], ecx 
005a28cf  pop ebx 
005a28d0  mov esp, ebp 
005a28d2  pop ebp 
005a28d3  ret 4 
005a28d6  jmp 0x40237c 
005a28db  call dword ptr [0x5ea458] __vbaErrorOverflow
005a28e1  nop  
005a28e2  nop  
005a28e3  nop  
005a28e4  nop  
005a28e5  nop  
005a28e6  nop  
005a28e7  nop  
005a28e8  nop  
005a28e9  nop  
005a28ea  nop  
005a28eb  nop  
005a28ec  nop  
005a28ed  nop  
005a28ee  nop  
005a28ef  nop  
