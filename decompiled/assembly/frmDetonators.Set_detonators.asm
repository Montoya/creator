005db1c0  push ebp 
005db1c1  mov ebp, esp 
005db1c3  sub esp, 0xc 
005db1c6  push 0x402376 
005db1cb  mov eax, dword ptr fs:[0] 
005db1d1  push eax 
005db1d2  mov dword ptr fs:[0], esp 
005db1d9  sub esp, 0x120 
005db1df  push ebx 
005db1e0  push esi 
005db1e1  mov esi, dword ptr [ebp + 8] 
005db1e4  mov eax, dword ptr [esi] 
005db1e6  push edi 
005db1e7  mov dword ptr [ebp - 0xc], esp 
005db1ea  xor ebx, ebx 
005db1ec  mov dword ptr [ebp - 8], 0x4022a8 
005db1f3  push esi 
005db1f4  mov dword ptr [ebp - 4], ebx 
005db1f7  call dword ptr [eax + 4] 
005db1fa  mov ecx, dword ptr [esi] 
005db1fc  lea edx, [ebp - 0x2c] 
005db1ff  push edx 
005db200  push esi 
005db201  mov dword ptr [ebp - 0x28], ebx 
005db204  mov dword ptr [ebp - 0x2c], ebx 
005db207  mov dword ptr [ebp - 0x30], ebx 
005db20a  mov dword ptr [ebp - 0x34], ebx 
005db20d  mov dword ptr [ebp - 0x38], ebx 
005db210  mov dword ptr [ebp - 0x3c], ebx 
005db213  mov dword ptr [ebp - 0x40], ebx 
005db216  mov dword ptr [ebp - 0x44], ebx 
005db219  mov dword ptr [ebp - 0x48], ebx 
005db21c  mov dword ptr [ebp - 0x58], ebx 
005db21f  mov dword ptr [ebp - 0x68], ebx 
005db222  mov dword ptr [ebp - 0x78], ebx 
005db225  mov dword ptr [ebp - 0x88], ebx 
005db22b  mov dword ptr [ebp - 0x98], ebx 
005db231  mov dword ptr [ebp - 0xa8], ebx 
005db237  mov dword ptr [ebp - 0xd8], ebx 
005db23d  mov dword ptr [ebp - 0xe8], ebx 
005db243  call dword ptr [ecx + 0x1c0] 
005db249  cmp eax, ebx 
005db24b  jge 0x5db25f 
005db24d  push 0x1c0 
005db252  push 0x40ecb4 
005db257  push esi 
005db258  push eax 
005db259  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db25f  mov eax, dword ptr [ebp - 0x2c] 
005db262  push eax 
005db263  call dword ptr [0x5ea518] rtcR8ValFromBstr
005db269  call dword ptr [0x5ea4c0] __vbaFpI2
005db26f  lea ecx, [ebp - 0x2c] 
005db272  mov dword ptr [ebp - 0x18], eax 
005db275  call dword ptr [0x5ea510] __vbaFreeStr
005db27b  mov ecx, 1 
005db280  mov dword ptr [ebp - 0x80], ecx 
005db283  mov dword ptr [ebp - 0xa0], ecx 
005db289  mov eax, 2 
005db28e  lea ecx, [ebp - 0x88] 
005db294  push ecx 
005db295  mov dword ptr [ebp - 0x88], eax 
005db29b  mov dword ptr [ebp - 0x98], eax 
005db2a1  mov dword ptr [ebp - 0xa8], eax 
005db2a7  lea edx, [ebp - 0x98] 
005db2ad  push edx 
005db2ae  lea eax, [ebp - 0xa8] 
005db2b4  push eax 
005db2b5  lea ecx, [ebp - 0xe8] 
005db2bb  push ecx 
005db2bc  lea edx, [ebp - 0xd8] 
005db2c2  push edx 
005db2c3  lea eax, [ebp - 0x28] 
005db2c6  push eax 
005db2c7  mov dword ptr [ebp - 0x90], 8 
005db2d1  call dword ptr [0x5ea340] __vbaVarForInit
005db2d7  mov edi, dword ptr [0x5ea358] 
005db2dd  cmp eax, ebx 
005db2df  je 0x5dbaee 
005db2e5  mov ecx, dword ptr [esi] 
005db2e7  push esi 
005db2e8  call dword ptr [ecx + 0x308] 
005db2ee  push eax 
005db2ef  lea edx, [ebp - 0x40] 
005db2f2  push edx 
005db2f3  call edi 
005db2f5  mov ebx, dword ptr [eax] 
005db2f7  mov dword ptr [ebp - 0xbc], eax 
005db2fd  lea eax, [ebp - 0x44] 
005db300  push eax 
005db301  lea ecx, [ebp - 0x28] 
005db304  push ecx 
005db305  call dword ptr [0x5ea450] __vbaI2Var
005db30b  mov dword ptr [ebp - 0x108], ebx 
005db311  mov ebx, dword ptr [ebp - 0xbc] 
005db317  mov edx, dword ptr [ebp - 0x108] 
005db31d  push eax 
005db31e  push ebx 
005db31f  call dword ptr [edx + 0x40] 
005db322  test eax, eax 
005db324  jge 0x5db335 
005db326  push 0x40 
005db328  push 0x40dadc 
005db32d  push ebx 
005db32e  push eax 
005db32f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db335  mov eax, dword ptr [ebp - 0x44] 
005db338  mov ecx, dword ptr [esi] 
005db33a  push 0x40c928 
005db33f  push 0 
005db341  push 4 
005db343  push esi 
005db344  mov dword ptr [ebp - 0xc4], eax 
005db34a  call dword ptr [ecx + 0x320] 
005db350  push eax 
005db351  lea edx, [ebp - 0x30] 
005db354  push edx 
005db355  call edi 
005db357  push eax 
005db358  lea eax, [ebp - 0x58] 
005db35b  push eax 
005db35c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005db362  add esp, 0x10 
005db365  push eax 
005db366  call dword ptr [0x5ea3d4] __vbaCastObjVar
005db36c  push eax 
005db36d  lea ecx, [ebp - 0x34] 
005db370  push ecx 
005db371  call edi 
005db373  mov ebx, eax 
005db375  lea eax, [ebp - 0x38] 
005db378  push eax 
005db379  lea ecx, [ebp - 0x68] 
005db37c  push ecx 
005db37d  mov dword ptr [ebp - 0x60], 5 
005db384  mov dword ptr [ebp - 0x68], 2 
005db38b  mov edx, dword ptr [ebx] 
005db38d  push ebx 
005db38e  call dword ptr [edx + 0x24] 
005db391  test eax, eax 
005db393  jge 0x5db3a4 
005db395  push 0x24 
005db397  push 0x40c928 
005db39c  push ebx 
005db39d  push eax 
005db39e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db3a4  mov eax, dword ptr [ebp - 0x38] 
005db3a7  mov edx, dword ptr [eax] 
005db3a9  lea ecx, [ebp - 0x3c] 
005db3ac  push ecx 
005db3ad  push eax 
005db3ae  mov ebx, eax 
005db3b0  call dword ptr [edx + 0x34] 
005db3b3  test eax, eax 
005db3b5  jge 0x5db3c6 
005db3b7  push 0x34 
005db3b9  push 0x40c970 
005db3be  push ebx 
005db3bf  push eax 
005db3c0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db3c6  mov eax, dword ptr [ebp - 0x3c] 
005db3c9  mov edx, dword ptr [ebp - 0xc4] 
005db3cf  push eax 
005db3d0  lea eax, [ebp - 0x48] 
005db3d3  mov dword ptr [ebp - 0x3c], 0 
005db3da  mov ebx, dword ptr [edx] 
005db3dc  push eax 
005db3dd  call edi 
005db3df  mov dword ptr [ebp - 0x10c], ebx 
005db3e5  mov ebx, dword ptr [ebp - 0xc4] 
005db3eb  mov ecx, dword ptr [ebp - 0x10c] 
005db3f1  push eax 
005db3f2  push ebx 
005db3f3  call dword ptr [ecx + 0x5c] 
005db3f6  test eax, eax 
005db3f8  jge 0x5db409 
005db3fa  push 0x5c 
005db3fc  push 0x40c980 
005db401  push ebx 
005db402  push eax 
005db403  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db409  lea edx, [ebp - 0x44] 
005db40c  push edx 
005db40d  lea eax, [ebp - 0x48] 
005db410  push eax 
005db411  lea ecx, [ebp - 0x40] 
005db414  push ecx 
005db415  lea edx, [ebp - 0x38] 
005db418  push edx 
005db419  lea eax, [ebp - 0x34] 
005db41c  push eax 
005db41d  lea ecx, [ebp - 0x30] 
005db420  push ecx 
005db421  push 6 
005db423  call dword ptr [0x5ea300] __vbaFreeObjList
005db429  add esp, 0x1c 
005db42c  lea edx, [ebp - 0x68] 
005db42f  push edx 
005db430  lea eax, [ebp - 0x58] 
005db433  push eax 
005db434  push 2 
005db436  call dword ptr [0x5ea2f0] __vbaFreeVarList
005db43c  mov ecx, dword ptr [esi] 
005db43e  add esp, 0xc 
005db441  push esi 
005db442  call dword ptr [ecx + 0x308] 
005db448  push eax 
005db449  lea edx, [ebp - 0x30] 
005db44c  push edx 
005db44d  call edi 
005db44f  mov ebx, dword ptr [eax] 
005db451  mov dword ptr [ebp - 0xac], eax 
005db457  lea eax, [ebp - 0x34] 
005db45a  push eax 
005db45b  lea ecx, [ebp - 0x28] 
005db45e  push ecx 
005db45f  call dword ptr [0x5ea450] __vbaI2Var
005db465  mov dword ptr [ebp - 0x110], ebx 
005db46b  mov ebx, dword ptr [ebp - 0xac] 
005db471  mov edx, dword ptr [ebp - 0x110] 
005db477  push eax 
005db478  push ebx 
005db479  call dword ptr [edx + 0x40] 
005db47c  test eax, eax 
005db47e  jge 0x5db48f 
005db480  push 0x40 
005db482  push 0x40dadc 
005db487  push ebx 
005db488  push eax 
005db489  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db48f  mov eax, dword ptr [ebp - 0x34] 
005db492  mov ecx, dword ptr [eax] 
005db494  push 0x4133e4 
005db499  push eax 
005db49a  mov ebx, eax 
005db49c  call dword ptr [ecx + 0xbc] 
005db4a2  test eax, eax 
005db4a4  jge 0x5db4b8 
005db4a6  push 0xbc 
005db4ab  push 0x40c980 
005db4b0  push ebx 
005db4b1  push eax 
005db4b2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db4b8  lea edx, [ebp - 0x34] 
005db4bb  push edx 
005db4bc  lea eax, [ebp - 0x30] 
005db4bf  push eax 
005db4c0  push 2 
005db4c2  call dword ptr [0x5ea300] __vbaFreeObjList
005db4c8  mov ecx, dword ptr [esi] 
005db4ca  add esp, 0xc 
005db4cd  push esi 
005db4ce  call dword ptr [ecx + 0x304] 
005db4d4  push eax 
005db4d5  lea edx, [ebp - 0x40] 
005db4d8  push edx 
005db4d9  call edi 
005db4db  mov ebx, dword ptr [eax] 
005db4dd  mov dword ptr [ebp - 0xbc], eax 
005db4e3  lea eax, [ebp - 0x44] 
005db4e6  push eax 
005db4e7  lea ecx, [ebp - 0x28] 
005db4ea  push ecx 
005db4eb  call dword ptr [0x5ea450] __vbaI2Var
005db4f1  mov dword ptr [ebp - 0x114], ebx 
005db4f7  mov ebx, dword ptr [ebp - 0xbc] 
005db4fd  mov edx, dword ptr [ebp - 0x114] 
005db503  push eax 
005db504  push ebx 
005db505  call dword ptr [edx + 0x40] 
005db508  test eax, eax 
005db50a  jge 0x5db51b 
005db50c  push 0x40 
005db50e  push 0x40dadc 
005db513  push ebx 
005db514  push eax 
005db515  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db51b  mov eax, dword ptr [ebp - 0x44] 
005db51e  mov ecx, dword ptr [esi] 
005db520  push 0x40c928 
005db525  push 0 
005db527  push 4 
005db529  push esi 
005db52a  mov dword ptr [ebp - 0xc4], eax 
005db530  call dword ptr [ecx + 0x320] 
005db536  push eax 
005db537  lea edx, [ebp - 0x30] 
005db53a  push edx 
005db53b  call edi 
005db53d  push eax 
005db53e  lea eax, [ebp - 0x58] 
005db541  push eax 
005db542  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005db548  add esp, 0x10 
005db54b  push eax 
005db54c  call dword ptr [0x5ea3d4] __vbaCastObjVar
005db552  push eax 
005db553  lea ecx, [ebp - 0x34] 
005db556  push ecx 
005db557  call edi 
005db559  mov ebx, eax 
005db55b  lea eax, [ebp - 0x38] 
005db55e  push eax 
005db55f  lea ecx, [ebp - 0x68] 
005db562  push ecx 
005db563  mov dword ptr [ebp - 0x60], 3 
005db56a  mov dword ptr [ebp - 0x68], 2 
005db571  mov edx, dword ptr [ebx] 
005db573  push ebx 
005db574  call dword ptr [edx + 0x24] 
005db577  test eax, eax 
005db579  jge 0x5db58a 
005db57b  push 0x24 
005db57d  push 0x40c928 
005db582  push ebx 
005db583  push eax 
005db584  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db58a  mov eax, dword ptr [ebp - 0x38] 
005db58d  mov edx, dword ptr [eax] 
005db58f  lea ecx, [ebp - 0x3c] 
005db592  push ecx 
005db593  push eax 
005db594  mov ebx, eax 
005db596  call dword ptr [edx + 0x34] 
005db599  test eax, eax 
005db59b  jge 0x5db5ac 
005db59d  push 0x34 
005db59f  push 0x40c970 
005db5a4  push ebx 
005db5a5  push eax 
005db5a6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db5ac  mov eax, dword ptr [ebp - 0x3c] 
005db5af  mov edx, dword ptr [ebp - 0xc4] 
005db5b5  push eax 
005db5b6  lea eax, [ebp - 0x48] 
005db5b9  mov dword ptr [ebp - 0x3c], 0 
005db5c0  mov ebx, dword ptr [edx] 
005db5c2  push eax 
005db5c3  call edi 
005db5c5  mov dword ptr [ebp - 0x118], ebx 
005db5cb  mov ebx, dword ptr [ebp - 0xc4] 
005db5d1  mov ecx, dword ptr [ebp - 0x118] 
005db5d7  push eax 
005db5d8  push ebx 
005db5d9  call dword ptr [ecx + 0x5c] 
005db5dc  test eax, eax 
005db5de  jge 0x5db5ef 
005db5e0  push 0x5c 
005db5e2  push 0x40c980 
005db5e7  push ebx 
005db5e8  push eax 
005db5e9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db5ef  lea edx, [ebp - 0x44] 
005db5f2  push edx 
005db5f3  lea eax, [ebp - 0x48] 
005db5f6  push eax 
005db5f7  lea ecx, [ebp - 0x40] 
005db5fa  push ecx 
005db5fb  lea edx, [ebp - 0x38] 
005db5fe  push edx 
005db5ff  lea eax, [ebp - 0x34] 
005db602  push eax 
005db603  lea ecx, [ebp - 0x30] 
005db606  push ecx 
005db607  push 6 
005db609  call dword ptr [0x5ea300] __vbaFreeObjList
005db60f  add esp, 0x1c 
005db612  lea edx, [ebp - 0x68] 
005db615  push edx 
005db616  lea eax, [ebp - 0x58] 
005db619  push eax 
005db61a  push 2 
005db61c  call dword ptr [0x5ea2f0] __vbaFreeVarList
005db622  mov ecx, dword ptr [esi] 
005db624  add esp, 0xc 
005db627  push esi 
005db628  call dword ptr [ecx + 0x304] 
005db62e  push eax 
005db62f  lea edx, [ebp - 0x30] 
005db632  push edx 
005db633  call edi 
005db635  mov ebx, dword ptr [eax] 
005db637  mov dword ptr [ebp - 0xac], eax 
005db63d  lea eax, [ebp - 0x34] 
005db640  push eax 
005db641  lea ecx, [ebp - 0x28] 
005db644  push ecx 
005db645  call dword ptr [0x5ea450] __vbaI2Var
005db64b  mov dword ptr [ebp - 0x11c], ebx 
005db651  mov ebx, dword ptr [ebp - 0xac] 
005db657  mov edx, dword ptr [ebp - 0x11c] 
005db65d  push eax 
005db65e  push ebx 
005db65f  call dword ptr [edx + 0x40] 
005db662  test eax, eax 
005db664  jge 0x5db675 
005db666  push 0x40 
005db668  push 0x40dadc 
005db66d  push ebx 
005db66e  push eax 
005db66f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db675  mov eax, dword ptr [ebp - 0x34] 
005db678  mov ecx, dword ptr [eax] 
005db67a  push 0x4133e4 
005db67f  push eax 
005db680  mov ebx, eax 
005db682  call dword ptr [ecx + 0xbc] 
005db688  test eax, eax 
005db68a  jge 0x5db69e 
005db68c  push 0xbc 
005db691  push 0x40c980 
005db696  push ebx 
005db697  push eax 
005db698  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db69e  lea edx, [ebp - 0x34] 
005db6a1  push edx 
005db6a2  lea eax, [ebp - 0x30] 
005db6a5  push eax 
005db6a6  mov ebx, 2 
005db6ab  push ebx 
005db6ac  call dword ptr [0x5ea300] __vbaFreeObjList
005db6b2  mov cx, word ptr [ebp - 0x18] 
005db6b6  add esp, 0xc 
005db6b9  lea edx, [ebp - 0xa8] 
005db6bf  push edx 
005db6c0  lea eax, [ebp - 0x98] 
005db6c6  push eax 
005db6c7  mov word ptr [ebp - 0xa0], cx 
005db6ce  lea ecx, [ebp - 0x28] 
005db6d1  push ecx 
005db6d2  lea edx, [ebp - 0x88] 
005db6d8  push edx 
005db6d9  lea eax, [ebp - 0x58] 
005db6dc  push eax 
005db6dd  mov dword ptr [ebp - 0xa8], ebx 
005db6e3  mov dword ptr [ebp - 0x90], ebx 
005db6e9  mov dword ptr [ebp - 0x98], ebx 
005db6ef  mov dword ptr [ebp - 0x80], 1 
005db6f6  mov dword ptr [ebp - 0x88], ebx 
005db6fc  call dword ptr [0x5ea2a8] __vbaVarSub
005db702  push eax 
005db703  lea ecx, [ebp - 0x68] 
005db706  push ecx 
005db707  call dword ptr [0x5ea338] __vbaVarPow
005db70d  push eax 
005db70e  lea edx, [ebp - 0x78] 
005db711  push edx 
005db712  call dword ptr [0x5ea408] __vbaVarAnd
005db718  push eax 
005db719  call dword ptr [0x5ea38c] __vbaBoolVarNull
005db71f  test ax, ax 
005db722  je 0x5db8ec 
005db728  mov eax, dword ptr [esi] 
005db72a  push esi 
005db72b  call dword ptr [eax + 0x30c] 
005db731  push eax 
005db732  lea ecx, [ebp - 0x40] 
005db735  push ecx 
005db736  call edi 
005db738  mov ebx, dword ptr [eax] 
005db73a  lea edx, [ebp - 0x44] 
005db73d  mov dword ptr [ebp - 0xbc], eax 
005db743  push edx 
005db744  lea eax, [ebp - 0x28] 
005db747  push eax 
005db748  call dword ptr [0x5ea450] __vbaI2Var
005db74e  mov dword ptr [ebp - 0x120], ebx 
005db754  mov ebx, dword ptr [ebp - 0xbc] 
005db75a  mov ecx, dword ptr [ebp - 0x120] 
005db760  push eax 
005db761  push ebx 
005db762  call dword ptr [ecx + 0x40] 
005db765  test eax, eax 
005db767  jge 0x5db778 
005db769  push 0x40 
005db76b  push 0x40dadc 
005db770  push ebx 
005db771  push eax 
005db772  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db778  mov edx, dword ptr [ebp - 0x44] 
005db77b  mov eax, dword ptr [esi] 
005db77d  push 0x40c928 
005db782  push 0 
005db784  push 4 
005db786  push esi 
005db787  mov dword ptr [ebp - 0xc4], edx 
005db78d  call dword ptr [eax + 0x320] 
005db793  push eax 
005db794  lea ecx, [ebp - 0x30] 
005db797  push ecx 
005db798  call edi 
005db79a  push eax 
005db79b  lea edx, [ebp - 0x58] 
005db79e  push edx 
005db79f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005db7a5  add esp, 0x10 
005db7a8  push eax 
005db7a9  call dword ptr [0x5ea3d4] __vbaCastObjVar
005db7af  push eax 
005db7b0  lea eax, [ebp - 0x34] 
005db7b3  push eax 
005db7b4  call edi 
005db7b6  mov ebx, eax 
005db7b8  mov eax, 2 
005db7bd  mov dword ptr [ebp - 0x60], eax 
005db7c0  mov dword ptr [ebp - 0x68], eax 
005db7c3  mov ecx, dword ptr [ebx] 
005db7c5  lea edx, [ebp - 0x38] 
005db7c8  push edx 
005db7c9  lea eax, [ebp - 0x68] 
005db7cc  push eax 
005db7cd  push ebx 
005db7ce  call dword ptr [ecx + 0x24] 
005db7d1  test eax, eax 
005db7d3  jge 0x5db7e4 
005db7d5  push 0x24 
005db7d7  push 0x40c928 
005db7dc  push ebx 
005db7dd  push eax 
005db7de  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db7e4  mov eax, dword ptr [ebp - 0x38] 
005db7e7  mov ecx, dword ptr [eax] 
005db7e9  lea edx, [ebp - 0x3c] 
005db7ec  push edx 
005db7ed  push eax 
005db7ee  mov ebx, eax 
005db7f0  call dword ptr [ecx + 0x34] 
005db7f3  test eax, eax 
005db7f5  jge 0x5db806 
005db7f7  push 0x34 
005db7f9  push 0x40c970 
005db7fe  push ebx 
005db7ff  push eax 
005db800  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db806  mov eax, dword ptr [ebp - 0x3c] 
005db809  mov ecx, dword ptr [ebp - 0xc4] 
005db80f  push eax 
005db810  lea edx, [ebp - 0x48] 
005db813  mov dword ptr [ebp - 0x3c], 0 
005db81a  mov ebx, dword ptr [ecx] 
005db81c  push edx 
005db81d  call edi 
005db81f  push eax 
005db820  mov dword ptr [ebp - 0x124], ebx 
005db826  mov ebx, dword ptr [ebp - 0xc4] 
005db82c  mov eax, dword ptr [ebp - 0x124] 
005db832  push ebx 
005db833  call dword ptr [eax + 0x5c] 
005db836  test eax, eax 
005db838  jge 0x5db849 
005db83a  push 0x5c 
005db83c  push 0x40c980 
005db841  push ebx 
005db842  push eax 
005db843  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db849  lea ecx, [ebp - 0x44] 
005db84c  push ecx 
005db84d  lea edx, [ebp - 0x48] 
005db850  push edx 
005db851  lea eax, [ebp - 0x40] 
005db854  push eax 
005db855  lea ecx, [ebp - 0x38] 
005db858  push ecx 
005db859  lea edx, [ebp - 0x34] 
005db85c  push edx 
005db85d  lea eax, [ebp - 0x30] 
005db860  push eax 
005db861  push 6 
005db863  call dword ptr [0x5ea300] __vbaFreeObjList
005db869  add esp, 0x1c 
005db86c  lea ecx, [ebp - 0x68] 
005db86f  push ecx 
005db870  lea edx, [ebp - 0x58] 
005db873  push edx 
005db874  push 2 
005db876  call dword ptr [0x5ea2f0] __vbaFreeVarList
005db87c  mov eax, dword ptr [esi] 
005db87e  add esp, 0xc 
005db881  push esi 
005db882  call dword ptr [eax + 0x2fc] 
005db888  push eax 
005db889  lea ecx, [ebp - 0x30] 
005db88c  push ecx 
005db88d  call edi 
005db88f  mov ebx, dword ptr [eax] 
005db891  lea edx, [ebp - 0x34] 
005db894  mov dword ptr [ebp - 0xac], eax 
005db89a  push edx 
005db89b  lea eax, [ebp - 0x28] 
005db89e  push eax 
005db89f  call dword ptr [0x5ea450] __vbaI2Var
005db8a5  mov dword ptr [ebp - 0x128], ebx 
005db8ab  mov ebx, dword ptr [ebp - 0xac] 
005db8b1  mov ecx, dword ptr [ebp - 0x128] 
005db8b7  push eax 
005db8b8  push ebx 
005db8b9  call dword ptr [ecx + 0x40] 
005db8bc  test eax, eax 
005db8be  jge 0x5db8cf 
005db8c0  push 0x40 
005db8c2  push 0x40dadc 
005db8c7  push ebx 
005db8c8  push eax 
005db8c9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db8cf  mov eax, dword ptr [ebp - 0x34] 
005db8d2  mov edx, dword ptr [eax] 
005db8d4  push -1 
005db8d6  push eax 
005db8d7  mov ebx, eax 
005db8d9  call dword ptr [edx + 0x94] 
005db8df  test eax, eax 
005db8e1  jge 0x5dbabc 
005db8e7  jmp 0x5dbaaa 
005db8ec  mov edx, dword ptr [esi] 
005db8ee  push esi 
005db8ef  call dword ptr [edx + 0x30c] 
005db8f5  push eax 
005db8f6  lea eax, [ebp - 0x40] 
005db8f9  push eax 
005db8fa  call edi 
005db8fc  mov ebx, dword ptr [eax] 
005db8fe  lea ecx, [ebp - 0x44] 
005db901  push ecx 
005db902  lea edx, [ebp - 0x28] 
005db905  push edx 
005db906  mov dword ptr [ebp - 0xbc], eax 
005db90c  call dword ptr [0x5ea450] __vbaI2Var
005db912  mov dword ptr [ebp - 0x12c], ebx 
005db918  mov ebx, dword ptr [ebp - 0xbc] 
005db91e  push eax 
005db91f  mov eax, dword ptr [ebp - 0x12c] 
005db925  push ebx 
005db926  call dword ptr [eax + 0x40] 
005db929  test eax, eax 
005db92b  jge 0x5db93c 
005db92d  push 0x40 
005db92f  push 0x40dadc 
005db934  push ebx 
005db935  push eax 
005db936  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db93c  mov ecx, dword ptr [ebp - 0x44] 
005db93f  mov edx, dword ptr [esi] 
005db941  push 0x40c928 
005db946  push 0 
005db948  push 4 
005db94a  push esi 
005db94b  mov dword ptr [ebp - 0xc4], ecx 
005db951  call dword ptr [edx + 0x320] 
005db957  push eax 
005db958  lea eax, [ebp - 0x30] 
005db95b  push eax 
005db95c  call edi 
005db95e  push eax 
005db95f  lea ecx, [ebp - 0x58] 
005db962  push ecx 
005db963  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005db969  add esp, 0x10 
005db96c  push eax 
005db96d  call dword ptr [0x5ea3d4] __vbaCastObjVar
005db973  push eax 
005db974  lea edx, [ebp - 0x34] 
005db977  push edx 
005db978  call edi 
005db97a  lea ecx, [ebp - 0x38] 
005db97d  push ecx 
005db97e  lea edx, [ebp - 0x68] 
005db981  mov ebx, eax 
005db983  push edx 
005db984  mov dword ptr [ebp - 0x60], 1 
005db98b  mov dword ptr [ebp - 0x68], 2 
005db992  mov eax, dword ptr [ebx] 
005db994  push ebx 
005db995  call dword ptr [eax + 0x24] 
005db998  test eax, eax 
005db99a  jge 0x5db9ab 
005db99c  push 0x24 
005db99e  push 0x40c928 
005db9a3  push ebx 
005db9a4  push eax 
005db9a5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db9ab  mov eax, dword ptr [ebp - 0x38] 
005db9ae  mov ecx, dword ptr [eax] 
005db9b0  lea edx, [ebp - 0x3c] 
005db9b3  push edx 
005db9b4  push eax 
005db9b5  mov ebx, eax 
005db9b7  call dword ptr [ecx + 0x34] 
005db9ba  test eax, eax 
005db9bc  jge 0x5db9cd 
005db9be  push 0x34 
005db9c0  push 0x40c970 
005db9c5  push ebx 
005db9c6  push eax 
005db9c7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db9cd  mov eax, dword ptr [ebp - 0x3c] 
005db9d0  mov ecx, dword ptr [ebp - 0xc4] 
005db9d6  push eax 
005db9d7  lea edx, [ebp - 0x48] 
005db9da  mov dword ptr [ebp - 0x3c], 0 
005db9e1  mov ebx, dword ptr [ecx] 
005db9e3  push edx 
005db9e4  call edi 
005db9e6  push eax 
005db9e7  mov dword ptr [ebp - 0x130], ebx 
005db9ed  mov ebx, dword ptr [ebp - 0xc4] 
005db9f3  mov eax, dword ptr [ebp - 0x130] 
005db9f9  push ebx 
005db9fa  call dword ptr [eax + 0x5c] 
005db9fd  test eax, eax 
005db9ff  jge 0x5dba10 
005dba01  push 0x5c 
005dba03  push 0x40c980 
005dba08  push ebx 
005dba09  push eax 
005dba0a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dba10  lea ecx, [ebp - 0x44] 
005dba13  push ecx 
005dba14  lea edx, [ebp - 0x48] 
005dba17  push edx 
005dba18  lea eax, [ebp - 0x40] 
005dba1b  push eax 
005dba1c  lea ecx, [ebp - 0x38] 
005dba1f  push ecx 
005dba20  lea edx, [ebp - 0x34] 
005dba23  push edx 
005dba24  lea eax, [ebp - 0x30] 
005dba27  push eax 
005dba28  push 6 
005dba2a  call dword ptr [0x5ea300] __vbaFreeObjList
005dba30  add esp, 0x1c 
005dba33  lea ecx, [ebp - 0x68] 
005dba36  push ecx 
005dba37  lea edx, [ebp - 0x58] 
005dba3a  push edx 
005dba3b  push 2 
005dba3d  call dword ptr [0x5ea2f0] __vbaFreeVarList
005dba43  mov eax, dword ptr [esi] 
005dba45  add esp, 0xc 
005dba48  push esi 
005dba49  call dword ptr [eax + 0x2fc] 
005dba4f  push eax 
005dba50  lea ecx, [ebp - 0x30] 
005dba53  push ecx 
005dba54  call edi 
005dba56  mov ebx, dword ptr [eax] 
005dba58  lea edx, [ebp - 0x34] 
005dba5b  mov dword ptr [ebp - 0xac], eax 
005dba61  push edx 
005dba62  lea eax, [ebp - 0x28] 
005dba65  push eax 
005dba66  call dword ptr [0x5ea450] __vbaI2Var
005dba6c  mov dword ptr [ebp - 0x134], ebx 
005dba72  mov ebx, dword ptr [ebp - 0xac] 
005dba78  mov ecx, dword ptr [ebp - 0x134] 
005dba7e  push eax 
005dba7f  push ebx 
005dba80  call dword ptr [ecx + 0x40] 
005dba83  test eax, eax 
005dba85  jge 0x5dba96 
005dba87  push 0x40 
005dba89  push 0x40dadc 
005dba8e  push ebx 
005dba8f  push eax 
005dba90  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dba96  mov eax, dword ptr [ebp - 0x34] 
005dba99  mov edx, dword ptr [eax] 
005dba9b  push 0 
005dba9d  push eax 
005dba9e  mov ebx, eax 
005dbaa0  call dword ptr [edx + 0x94] 
005dbaa6  test eax, eax 
005dbaa8  jge 0x5dbabc 
005dbaaa  push 0x94 
005dbaaf  push 0x40d8e0 
005dbab4  push ebx 
005dbab5  push eax 
005dbab6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dbabc  lea eax, [ebp - 0x34] 
005dbabf  push eax 
005dbac0  lea ecx, [ebp - 0x30] 
005dbac3  push ecx 
005dbac4  push 2 
005dbac6  call dword ptr [0x5ea300] __vbaFreeObjList
005dbacc  add esp, 0xc 
005dbacf  lea edx, [ebp - 0xe8] 
005dbad5  push edx 
005dbad6  lea eax, [ebp - 0xd8] 
005dbadc  push eax 
005dbadd  lea ecx, [ebp - 0x28] 
005dbae0  push ecx 
005dbae1  call dword ptr [0x5ea508] __vbaVarForNext
005dbae7  xor ebx, ebx 
005dbae9  jmp 0x5db2dd 
005dbaee  wait  
005dbaef  push 0x5dbb61 
005dbaf4  jmp 0x5dbb3e 
005dbaf6  lea ecx, [ebp - 0x2c] 
005dbaf9  call dword ptr [0x5ea510] __vbaFreeStr
005dbaff  lea edx, [ebp - 0x48] 
005dbb02  push edx 
005dbb03  lea eax, [ebp - 0x44] 
005dbb06  push eax 
005dbb07  lea ecx, [ebp - 0x40] 
005dbb0a  push ecx 
005dbb0b  lea edx, [ebp - 0x3c] 
005dbb0e  push edx 
005dbb0f  lea eax, [ebp - 0x38] 
005dbb12  push eax 
005dbb13  lea ecx, [ebp - 0x34] 
005dbb16  push ecx 
005dbb17  lea edx, [ebp - 0x30] 
005dbb1a  push edx 
005dbb1b  push 7 
005dbb1d  call dword ptr [0x5ea300] __vbaFreeObjList
005dbb23  add esp, 0x20 
005dbb26  lea eax, [ebp - 0x78] 
005dbb29  push eax 
005dbb2a  lea ecx, [ebp - 0x68] 
005dbb2d  push ecx 
005dbb2e  lea edx, [ebp - 0x58] 
005dbb31  push edx 
005dbb32  push 3 
005dbb34  call dword ptr [0x5ea2f0] __vbaFreeVarList
005dbb3a  add esp, 0x10 
005dbb3d  ret  
005dbb3e  lea eax, [ebp - 0xe8] 
005dbb44  push eax 
005dbb45  lea ecx, [ebp - 0xd8] 
005dbb4b  push ecx 
005dbb4c  push 2 
005dbb4e  call dword ptr [0x5ea2f0] __vbaFreeVarList
005dbb54  add esp, 0xc 
005dbb57  lea ecx, [ebp - 0x28] 
005dbb5a  jmp dword ptr [0x5ea2d8] __vbaFreeVar
005dbb60  ret  
005dbb61  mov eax, dword ptr [ebp + 8] 
005dbb64  mov edx, dword ptr [eax] 
005dbb66  push eax 
005dbb67  call dword ptr [edx + 8] 
005dbb6a  mov ecx, dword ptr [ebp - 0x14] 
005dbb6d  mov eax, dword ptr [ebp - 4] 
005dbb70  pop edi 
005dbb71  pop esi 
005dbb72  mov dword ptr fs:[0], ecx 
005dbb79  pop ebx 
005dbb7a  mov esp, ebp 
005dbb7c  pop ebp 
005dbb7d  ret 4 
