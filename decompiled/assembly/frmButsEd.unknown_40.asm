0056d230  push ebp 
0056d231  mov ebp, esp 
0056d233  sub esp, 8 
0056d236  push 0x402376 
0056d23b  mov eax, dword ptr fs:[0] 
0056d241  push eax 
0056d242  mov dword ptr fs:[0], esp 
0056d249  sub esp, 0x90 
0056d24f  push ebx 
0056d250  push esi 
0056d251  xor esi, esi 
0056d253  push edi 
0056d254  mov edx, 0x5e0224 
0056d259  lea ecx, [ebp - 0x80] 
0056d25c  mov dword ptr [ebp - 8], esp 
0056d25f  mov dword ptr [ebp - 4], 0x4013f8 
0056d266  mov dword ptr [ebp - 0x14], esi 
0056d269  mov dword ptr [ebp - 0x18], esi 
0056d26c  mov dword ptr [ebp - 0x1c], esi 
0056d26f  mov dword ptr [ebp - 0x20], esi 
0056d272  mov dword ptr [ebp - 0x24], esi 
0056d275  mov dword ptr [ebp - 0x28], esi 
0056d278  mov dword ptr [ebp - 0x38], esi 
0056d27b  mov dword ptr [ebp - 0x48], esi 
0056d27e  mov dword ptr [ebp - 0x58], esi 
0056d281  mov dword ptr [ebp - 0x80], esi 
0056d284  call dword ptr [0x5ea4d0] __vbaVarCopy
0056d28a  lea eax, [ebp - 0x80] 
0056d28d  push eax 
0056d28e  lea ecx, [ebp - 0x58] 
0056d291  mov dword ptr [ebp - 0x50], esi 
0056d294  mov esi, dword ptr [0x5ea3c0] 
0056d29a  mov edi, 0x8002 
0056d29f  push ecx 
0056d2a0  mov dword ptr [ebp - 0x58], edi 
0056d2a3  call esi 
0056d2a5  test ax, ax 
0056d2a8  je 0x56d3a8 
0056d2ae  mov esi, dword ptr [ebp + 8] 
0056d2b1  mov edx, dword ptr [esi] 
0056d2b3  push esi 
0056d2b4  call dword ptr [edx + 0x34c] 
0056d2ba  mov edi, dword ptr [0x5ea358] 
0056d2c0  push eax 
0056d2c1  lea eax, [ebp - 0x28] 
0056d2c4  push eax 
0056d2c5  call edi 
0056d2c7  mov ecx, dword ptr [esi] 
0056d2c9  push 0x40c928 
0056d2ce  push 0 
0056d2d0  push 4 
0056d2d2  push esi 
0056d2d3  mov ebx, eax 
0056d2d5  call dword ptr [ecx + 0x3c4] 
0056d2db  push eax 
0056d2dc  lea edx, [ebp - 0x14] 
0056d2df  push edx 
0056d2e0  call edi 
0056d2e2  push eax 
0056d2e3  lea eax, [ebp - 0x38] 
0056d2e6  push eax 
0056d2e7  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056d2ed  add esp, 0x10 
0056d2f0  push eax 
0056d2f1  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056d2f7  push eax 
0056d2f8  lea ecx, [ebp - 0x18] 
0056d2fb  push ecx 
0056d2fc  call edi 
0056d2fe  mov esi, eax 
0056d300  lea eax, [ebp - 0x1c] 
0056d303  push eax 
0056d304  lea ecx, [ebp - 0x48] 
0056d307  push ecx 
0056d308  mov dword ptr [ebp - 0x40], 5 
0056d30f  mov dword ptr [ebp - 0x48], 2 
0056d316  mov edx, dword ptr [esi] 
0056d318  push esi 
0056d319  call dword ptr [edx + 0x24] 
0056d31c  test eax, eax 
0056d31e  jge 0x56d32f 
0056d320  push 0x24 
0056d322  push 0x40c928 
0056d327  push esi 
0056d328  push eax 
0056d329  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056d32f  mov eax, dword ptr [ebp - 0x1c] 
0056d332  mov edx, dword ptr [eax] 
0056d334  lea ecx, [ebp - 0x20] 
0056d337  push ecx 
0056d338  push eax 
0056d339  mov esi, eax 
0056d33b  call dword ptr [edx + 0x34] 
0056d33e  test eax, eax 
0056d340  jge 0x56d351 
0056d342  push 0x34 
0056d344  push 0x40c970 
0056d349  push esi 
0056d34a  push eax 
0056d34b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056d351  mov eax, dword ptr [ebp - 0x20] 
0056d354  push eax 
0056d355  lea edx, [ebp - 0x24] 
0056d358  mov dword ptr [ebp - 0x20], 0 
0056d35f  mov esi, dword ptr [ebx] 
0056d361  push edx 
0056d362  call edi 
0056d364  push eax 
0056d365  push ebx 
0056d366  call dword ptr [esi + 0x5c] 
0056d369  test eax, eax 
0056d36b  jge 0x56d37c 
0056d36d  push 0x5c 
0056d36f  push 0x40c980 
0056d374  push ebx 
0056d375  push eax 
0056d376  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056d37c  lea eax, [ebp - 0x28] 
0056d37f  push eax 
0056d380  lea ecx, [ebp - 0x24] 
0056d383  push ecx 
0056d384  lea edx, [ebp - 0x1c] 
0056d387  push edx 
0056d388  lea eax, [ebp - 0x18] 
0056d38b  push eax 
0056d38c  lea ecx, [ebp - 0x14] 
0056d38f  push ecx 
0056d390  push 5 
0056d392  call dword ptr [0x5ea300] __vbaFreeObjList
0056d398  add esp, 0x18 
0056d39b  lea edx, [ebp - 0x48] 
0056d39e  push edx 
0056d39f  lea eax, [ebp - 0x38] 
0056d3a2  push eax 
0056d3a3  jmp 0x56d78d 
0056d3a8  lea ecx, [ebp - 0x80] 
0056d3ab  push ecx 
0056d3ac  lea edx, [ebp - 0x58] 
0056d3af  push edx 
0056d3b0  mov dword ptr [ebp - 0x50], 1 
0056d3b7  mov dword ptr [ebp - 0x58], edi 
0056d3ba  call esi 
0056d3bc  test ax, ax 
0056d3bf  je 0x56d434 
0056d3c1  mov esi, dword ptr [ebp + 8] 
0056d3c4  mov eax, dword ptr [esi] 
0056d3c6  push esi 
0056d3c7  call dword ptr [eax + 0x34c] 
0056d3cd  mov edi, dword ptr [0x5ea358] 
0056d3d3  push eax 
0056d3d4  lea ecx, [ebp - 0x28] 
0056d3d7  push ecx 
0056d3d8  call edi 
0056d3da  mov edx, dword ptr [esi] 
0056d3dc  push 0x40c928 
0056d3e1  push 0 
0056d3e3  push 4 
0056d3e5  push esi 
0056d3e6  mov ebx, eax 
0056d3e8  call dword ptr [edx + 0x3c4] 
0056d3ee  push eax 
0056d3ef  lea eax, [ebp - 0x14] 
0056d3f2  push eax 
0056d3f3  call edi 
0056d3f5  push eax 
0056d3f6  lea ecx, [ebp - 0x38] 
0056d3f9  push ecx 
0056d3fa  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056d400  add esp, 0x10 
0056d403  push eax 
0056d404  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056d40a  push eax 
0056d40b  lea edx, [ebp - 0x18] 
0056d40e  push edx 
0056d40f  call edi 
0056d411  lea ecx, [ebp - 0x1c] 
0056d414  push ecx 
0056d415  lea edx, [ebp - 0x48] 
0056d418  mov esi, eax 
0056d41a  push edx 
0056d41b  mov dword ptr [ebp - 0x40], 8 
0056d422  mov dword ptr [ebp - 0x48], 2 
0056d429  mov eax, dword ptr [esi] 
0056d42b  push esi 
0056d42c  call dword ptr [eax + 0x24] 
0056d42f  jmp 0x56d621 
0056d434  lea edx, [ebp - 0x80] 
0056d437  push edx 
0056d438  lea eax, [ebp - 0x58] 
0056d43b  push eax 
0056d43c  mov dword ptr [ebp - 0x50], 2 
0056d443  mov dword ptr [ebp - 0x58], edi 
0056d446  call esi 
0056d448  test ax, ax 
0056d44b  je 0x56d4ab 
0056d44d  mov esi, dword ptr [ebp + 8] 
0056d450  mov ecx, dword ptr [esi] 
0056d452  push esi 
0056d453  call dword ptr [ecx + 0x34c] 
0056d459  mov edi, dword ptr [0x5ea358] 
0056d45f  push eax 
0056d460  lea edx, [ebp - 0x28] 
0056d463  push edx 
0056d464  call edi 
0056d466  push 0x40c928 
0056d46b  push 0 
0056d46d  push 4 
0056d46f  mov ebx, eax 
0056d471  mov eax, dword ptr [esi] 
0056d473  push esi 
0056d474  call dword ptr [eax + 0x3c4] 
0056d47a  push eax 
0056d47b  lea ecx, [ebp - 0x14] 
0056d47e  push ecx 
0056d47f  call edi 
0056d481  push eax 
0056d482  lea edx, [ebp - 0x38] 
0056d485  push edx 
0056d486  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056d48c  add esp, 0x10 
0056d48f  push eax 
0056d490  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056d496  push eax 
0056d497  lea eax, [ebp - 0x18] 
0056d49a  push eax 
0056d49b  call edi 
0056d49d  mov esi, eax 
0056d49f  mov dword ptr [ebp - 0x40], 9 
0056d4a6  jmp 0x56d60c 
0056d4ab  lea edx, [ebp - 0x80] 
0056d4ae  push edx 
0056d4af  lea eax, [ebp - 0x58] 
0056d4b2  push eax 
0056d4b3  mov dword ptr [ebp - 0x50], 3 
0056d4ba  mov dword ptr [ebp - 0x58], edi 
0056d4bd  call esi 
0056d4bf  test ax, ax 
0056d4c2  je 0x56d522 
0056d4c4  mov esi, dword ptr [ebp + 8] 
0056d4c7  mov ecx, dword ptr [esi] 
0056d4c9  push esi 
0056d4ca  call dword ptr [ecx + 0x34c] 
0056d4d0  mov edi, dword ptr [0x5ea358] 
0056d4d6  push eax 
0056d4d7  lea edx, [ebp - 0x28] 
0056d4da  push edx 
0056d4db  call edi 
0056d4dd  push 0x40c928 
0056d4e2  push 0 
0056d4e4  push 4 
0056d4e6  mov ebx, eax 
0056d4e8  mov eax, dword ptr [esi] 
0056d4ea  push esi 
0056d4eb  call dword ptr [eax + 0x3c4] 
0056d4f1  push eax 
0056d4f2  lea ecx, [ebp - 0x14] 
0056d4f5  push ecx 
0056d4f6  call edi 
0056d4f8  push eax 
0056d4f9  lea edx, [ebp - 0x38] 
0056d4fc  push edx 
0056d4fd  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056d503  add esp, 0x10 
0056d506  push eax 
0056d507  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056d50d  push eax 
0056d50e  lea eax, [ebp - 0x18] 
0056d511  push eax 
0056d512  call edi 
0056d514  mov esi, eax 
0056d516  mov dword ptr [ebp - 0x40], 6 
0056d51d  jmp 0x56d60c 
0056d522  lea edx, [ebp - 0x80] 
0056d525  push edx 
0056d526  lea eax, [ebp - 0x58] 
0056d529  push eax 
0056d52a  mov dword ptr [ebp - 0x50], 4 
0056d531  mov dword ptr [ebp - 0x58], edi 
0056d534  call esi 
0056d536  test ax, ax 
0056d539  je 0x56d596 
0056d53b  mov esi, dword ptr [ebp + 8] 
0056d53e  mov ecx, dword ptr [esi] 
0056d540  push esi 
0056d541  call dword ptr [ecx + 0x34c] 
0056d547  mov edi, dword ptr [0x5ea358] 
0056d54d  push eax 
0056d54e  lea edx, [ebp - 0x28] 
0056d551  push edx 
0056d552  call edi 
0056d554  push 0x40c928 
0056d559  push 0 
0056d55b  push 4 
0056d55d  mov ebx, eax 
0056d55f  mov eax, dword ptr [esi] 
0056d561  push esi 
0056d562  call dword ptr [eax + 0x3c4] 
0056d568  push eax 
0056d569  lea ecx, [ebp - 0x14] 
0056d56c  push ecx 
0056d56d  call edi 
0056d56f  push eax 
0056d570  lea edx, [ebp - 0x38] 
0056d573  push edx 
0056d574  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056d57a  add esp, 0x10 
0056d57d  push eax 
0056d57e  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056d584  push eax 
0056d585  lea eax, [ebp - 0x18] 
0056d588  push eax 
0056d589  call edi 
0056d58b  mov esi, eax 
0056d58d  mov dword ptr [ebp - 0x40], 7 
0056d594  jmp 0x56d60c 
0056d596  lea edx, [ebp - 0x80] 
0056d599  push edx 
0056d59a  lea eax, [ebp - 0x58] 
0056d59d  push eax 
0056d59e  mov dword ptr [ebp - 0x50], 5 
0056d5a5  mov dword ptr [ebp - 0x58], edi 
0056d5a8  call esi 
0056d5aa  test ax, ax 
0056d5ad  je 0x56d67b 
0056d5b3  mov esi, dword ptr [ebp + 8] 
0056d5b6  mov ecx, dword ptr [esi] 
0056d5b8  push esi 
0056d5b9  call dword ptr [ecx + 0x34c] 
0056d5bf  mov edi, dword ptr [0x5ea358] 
0056d5c5  push eax 
0056d5c6  lea edx, [ebp - 0x28] 
0056d5c9  push edx 
0056d5ca  call edi 
0056d5cc  push 0x40c928 
0056d5d1  push 0 
0056d5d3  push 4 
0056d5d5  mov ebx, eax 
0056d5d7  mov eax, dword ptr [esi] 
0056d5d9  push esi 
0056d5da  call dword ptr [eax + 0x3c4] 
0056d5e0  push eax 
0056d5e1  lea ecx, [ebp - 0x14] 
0056d5e4  push ecx 
0056d5e5  call edi 
0056d5e7  push eax 
0056d5e8  lea edx, [ebp - 0x38] 
0056d5eb  push edx 
0056d5ec  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056d5f2  add esp, 0x10 
0056d5f5  push eax 
0056d5f6  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056d5fc  push eax 
0056d5fd  lea eax, [ebp - 0x18] 
0056d600  push eax 
0056d601  call edi 
0056d603  mov esi, eax 
0056d605  mov dword ptr [ebp - 0x40], 0xb 
0056d60c  lea edx, [ebp - 0x1c] 
0056d60f  push edx 
0056d610  lea eax, [ebp - 0x48] 
0056d613  push eax 
0056d614  mov dword ptr [ebp - 0x48], 2 
0056d61b  mov ecx, dword ptr [esi] 
0056d61d  push esi 
0056d61e  call dword ptr [ecx + 0x24] 
0056d621  test eax, eax 
0056d623  jge 0x56d634 
0056d625  push 0x24 
0056d627  push 0x40c928 
0056d62c  push esi 
0056d62d  push eax 
0056d62e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056d634  mov eax, dword ptr [ebp - 0x1c] 
0056d637  mov ecx, dword ptr [eax] 
0056d639  lea edx, [ebp - 0x20] 
0056d63c  push edx 
0056d63d  push eax 
0056d63e  mov esi, eax 
0056d640  call dword ptr [ecx + 0x34] 
0056d643  test eax, eax 
0056d645  jge 0x56d656 
0056d647  push 0x34 
0056d649  push 0x40c970 
0056d64e  push esi 
0056d64f  push eax 
0056d650  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056d656  mov eax, dword ptr [ebp - 0x20] 
0056d659  push eax 
0056d65a  lea eax, [ebp - 0x24] 
0056d65d  mov dword ptr [ebp - 0x20], 0 
0056d664  mov esi, dword ptr [ebx] 
0056d666  push eax 
0056d667  call edi 
0056d669  push eax 
0056d66a  push ebx 
0056d66b  call dword ptr [esi + 0x5c] 
0056d66e  test eax, eax 
0056d670  jge 0x56d766 
0056d676  jmp 0x56d757 
0056d67b  lea edx, [ebp - 0x80] 
0056d67e  push edx 
0056d67f  lea eax, [ebp - 0x58] 
0056d682  push eax 
0056d683  mov dword ptr [ebp - 0x50], 6 
0056d68a  mov dword ptr [ebp - 0x58], edi 
0056d68d  call esi 
0056d68f  test ax, ax 
0056d692  je 0x56d798 
0056d698  mov esi, dword ptr [ebp + 8] 
0056d69b  mov ecx, dword ptr [esi] 
0056d69d  push esi 
0056d69e  call dword ptr [ecx + 0x34c] 
0056d6a4  mov edi, dword ptr [0x5ea358] 
0056d6aa  push eax 
0056d6ab  lea edx, [ebp - 0x28] 
0056d6ae  push edx 
0056d6af  call edi 
0056d6b1  push 0x40c928 
0056d6b6  push 0 
0056d6b8  push 4 
0056d6ba  mov ebx, eax 
0056d6bc  mov eax, dword ptr [esi] 
0056d6be  push esi 
0056d6bf  call dword ptr [eax + 0x3c4] 
0056d6c5  push eax 
0056d6c6  lea ecx, [ebp - 0x14] 
0056d6c9  push ecx 
0056d6ca  call edi 
0056d6cc  push eax 
0056d6cd  lea edx, [ebp - 0x38] 
0056d6d0  push edx 
0056d6d1  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056d6d7  add esp, 0x10 
0056d6da  push eax 
0056d6db  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056d6e1  push eax 
0056d6e2  lea eax, [ebp - 0x18] 
0056d6e5  push eax 
0056d6e6  call edi 
0056d6e8  mov esi, eax 
0056d6ea  lea edx, [ebp - 0x1c] 
0056d6ed  push edx 
0056d6ee  lea eax, [ebp - 0x48] 
0056d6f1  push eax 
0056d6f2  mov dword ptr [ebp - 0x40], 0xa 
0056d6f9  mov dword ptr [ebp - 0x48], 2 
0056d700  mov ecx, dword ptr [esi] 
0056d702  push esi 
0056d703  call dword ptr [ecx + 0x24] 
0056d706  test eax, eax 
0056d708  jge 0x56d719 
0056d70a  push 0x24 
0056d70c  push 0x40c928 
0056d711  push esi 
0056d712  push eax 
0056d713  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056d719  mov eax, dword ptr [ebp - 0x1c] 
0056d71c  mov ecx, dword ptr [eax] 
0056d71e  lea edx, [ebp - 0x20] 
0056d721  push edx 
0056d722  push eax 
0056d723  mov esi, eax 
0056d725  call dword ptr [ecx + 0x34] 
0056d728  test eax, eax 
0056d72a  jge 0x56d73b 
0056d72c  push 0x34 
0056d72e  push 0x40c970 
0056d733  push esi 
0056d734  push eax 
0056d735  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056d73b  mov eax, dword ptr [ebp - 0x20] 
0056d73e  push eax 
0056d73f  lea eax, [ebp - 0x24] 
0056d742  mov dword ptr [ebp - 0x20], 0 
0056d749  mov esi, dword ptr [ebx] 
0056d74b  push eax 
0056d74c  call edi 
0056d74e  push eax 
0056d74f  push ebx 
0056d750  call dword ptr [esi + 0x5c] 
0056d753  test eax, eax 
0056d755  jge 0x56d766 
0056d757  push 0x5c 
0056d759  push 0x40c980 
0056d75e  push ebx 
0056d75f  push eax 
0056d760  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056d766  lea ecx, [ebp - 0x28] 
0056d769  push ecx 
0056d76a  lea edx, [ebp - 0x24] 
0056d76d  push edx 
0056d76e  lea eax, [ebp - 0x1c] 
0056d771  push eax 
0056d772  lea ecx, [ebp - 0x18] 
0056d775  push ecx 
0056d776  lea edx, [ebp - 0x14] 
0056d779  push edx 
0056d77a  push 5 
0056d77c  call dword ptr [0x5ea300] __vbaFreeObjList
0056d782  add esp, 0x18 
0056d785  lea eax, [ebp - 0x48] 
0056d788  push eax 
0056d789  lea ecx, [ebp - 0x38] 
0056d78c  push ecx 
0056d78d  push 2 
0056d78f  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056d795  add esp, 0xc 
0056d798  push 0x56d7e0 
0056d79d  jmp 0x56d7d6 
0056d79f  lea edx, [ebp - 0x28] 
0056d7a2  push edx 
0056d7a3  lea eax, [ebp - 0x24] 
0056d7a6  push eax 
0056d7a7  lea ecx, [ebp - 0x20] 
0056d7aa  push ecx 
0056d7ab  lea edx, [ebp - 0x1c] 
0056d7ae  push edx 
0056d7af  lea eax, [ebp - 0x18] 
0056d7b2  push eax 
0056d7b3  lea ecx, [ebp - 0x14] 
0056d7b6  push ecx 
0056d7b7  push 6 
0056d7b9  call dword ptr [0x5ea300] __vbaFreeObjList
0056d7bf  add esp, 0x1c 
0056d7c2  lea edx, [ebp - 0x48] 
0056d7c5  push edx 
0056d7c6  lea eax, [ebp - 0x38] 
0056d7c9  push eax 
0056d7ca  push 2 
0056d7cc  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056d7d2  add esp, 0xc 
0056d7d5  ret  
0056d7d6  lea ecx, [ebp - 0x80] 
0056d7d9  jmp dword ptr [0x5ea2d8] __vbaFreeVar
0056d7df  ret  
0056d7e0  mov ecx, dword ptr [ebp - 0x10] 
0056d7e3  pop edi 
0056d7e4  pop esi 
0056d7e5  xor eax, eax 
0056d7e7  mov dword ptr fs:[0], ecx 
0056d7ee  pop ebx 
0056d7ef  mov esp, ebp 
0056d7f1  pop ebp 
0056d7f2  ret 4 
0056d7f5  nop  
0056d7f6  nop  
0056d7f7  nop  
0056d7f8  nop  
0056d7f9  nop  
0056d7fa  nop  
0056d7fb  nop  
0056d7fc  nop  
0056d7fd  nop  
0056d7fe  nop  
0056d7ff  nop  
