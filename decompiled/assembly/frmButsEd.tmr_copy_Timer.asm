00568000  push ebp 
00568001  mov ebp, esp 
00568003  sub esp, 0xc 
00568006  push 0x402376 
0056800b  mov eax, dword ptr fs:[0] 
00568011  push eax 
00568012  mov dword ptr fs:[0], esp 
00568019  sub esp, 0xe4 
0056801f  push ebx 
00568020  push esi 
00568021  mov esi, dword ptr [ebp + 8] 
00568024  push edi 
00568025  mov eax, esi 
00568027  and esi, 0xfffffffe 
0056802a  mov ecx, dword ptr [esi] 
0056802c  mov dword ptr [ebp - 0xc], esp 
0056802f  and eax, 1 
00568032  mov dword ptr [ebp - 8], 0x401368 
00568039  push esi 
0056803a  mov dword ptr [ebp - 4], eax 
0056803d  mov dword ptr [ebp + 8], esi 
00568040  call dword ptr [ecx + 4] 
00568043  xor eax, eax 
00568045  push 0x40eb5c 
0056804a  lea edx, [ebp - 0x2c] 
0056804d  push edx 
0056804e  mov dword ptr [ebp - 0x30], eax 
00568051  mov dword ptr [ebp - 0x34], eax 
00568054  mov dword ptr [ebp - 0x38], eax 
00568057  mov dword ptr [ebp - 0x3c], eax 
0056805a  mov dword ptr [ebp - 0x40], eax 
0056805d  mov dword ptr [ebp - 0x44], eax 
00568060  mov dword ptr [ebp - 0x48], eax 
00568063  mov dword ptr [ebp - 0x4c], eax 
00568066  mov dword ptr [ebp - 0x50], eax 
00568069  mov dword ptr [ebp - 0x60], eax 
0056806c  mov dword ptr [ebp - 0x70], eax 
0056806f  mov dword ptr [ebp - 0x80], eax 
00568072  mov dword ptr [ebp - 0x90], eax 
00568078  mov dword ptr [ebp - 0x94], eax 
0056807e  call dword ptr [0x5ea3d8] __vbaAryConstruct
00568084  mov eax, dword ptr [ebp - 0x20] 
00568087  mov edi, dword ptr [0x5ea2cc] 
0056808d  mov ebx, 2 
00568092  lea edx, [ebp - 0x80] 
00568095  lea ecx, [eax + 0x10] 
00568098  mov dword ptr [ebp - 0x78], 1 
0056809f  mov dword ptr [ebp - 0x80], ebx 
005680a2  call edi 
005680a4  mov ecx, dword ptr [ebp - 0x20] 
005680a7  lea edx, [ebp - 0x80] 
005680aa  add ecx, 0x20 
005680ad  mov dword ptr [ebp - 0x78], ebx 
005680b0  mov dword ptr [ebp - 0x80], ebx 
005680b3  call edi 
005680b5  mov eax, dword ptr [ebp - 0x20] 
005680b8  lea edx, [ebp - 0x80] 
005680bb  lea ecx, [eax + 0x30] 
005680be  mov dword ptr [ebp - 0x78], 3 
005680c5  mov dword ptr [ebp - 0x80], ebx 
005680c8  call edi 
005680ca  mov ecx, dword ptr [ebp - 0x20] 
005680cd  lea edx, [ebp - 0x80] 
005680d0  add ecx, 0x40 
005680d3  mov dword ptr [ebp - 0x78], 4 
005680da  mov dword ptr [ebp - 0x80], ebx 
005680dd  call edi 
005680df  mov eax, dword ptr [ebp - 0x20] 
005680e2  lea edx, [ebp - 0x80] 
005680e5  lea ecx, [eax + 0x50] 
005680e8  mov dword ptr [ebp - 0x78], 5 
005680ef  mov dword ptr [ebp - 0x80], ebx 
005680f2  call edi 
005680f4  mov ecx, dword ptr [ebp - 0x20] 
005680f7  lea edx, [ebp - 0x80] 
005680fa  add ecx, 0x60 
005680fd  mov dword ptr [ebp - 0x78], 4 
00568104  mov dword ptr [ebp - 0x80], ebx 
00568107  call edi 
00568109  mov eax, dword ptr [ebp - 0x20] 
0056810c  lea edx, [ebp - 0x80] 
0056810f  lea ecx, [eax + 0x70] 
00568112  mov dword ptr [ebp - 0x78], 3 
00568119  mov dword ptr [ebp - 0x80], ebx 
0056811c  call edi 
0056811e  mov ecx, dword ptr [ebp - 0x20] 
00568121  mov dword ptr [ebp - 0x78], ebx 
00568124  mov dword ptr [ebp - 0x80], ebx 
00568127  lea edx, [ebp - 0x80] 
0056812a  add ecx, 0x80 
00568130  call edi 
00568132  mov eax, dword ptr [ebp - 0x20] 
00568135  lea edx, [ebp - 0x80] 
00568138  lea ecx, [eax + 0x90] 
0056813e  mov dword ptr [ebp - 0x78], 1 
00568145  mov dword ptr [ebp - 0x80], ebx 
00568148  call edi 
0056814a  mov ecx, dword ptr [esi] 
0056814c  push esi 
0056814d  call dword ptr [ecx + 0x320] 
00568153  mov edi, dword ptr [0x5ea358] 
00568159  push eax 
0056815a  lea edx, [ebp - 0x38] 
0056815d  push edx 
0056815e  call edi 
00568160  lea ecx, [ebp - 0x30] 
00568163  mov ebx, eax 
00568165  mov eax, dword ptr [ebx] 
00568167  push ecx 
00568168  push ebx 
00568169  call dword ptr [eax + 0x70] 
0056816c  test eax, eax 
0056816e  jge 0x56817f 
00568170  push 0x70 
00568172  push 0x40e0fc 
00568177  push ebx 
00568178  push eax 
00568179  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056817f  mov edx, dword ptr [ebp - 0x30] 
00568182  push edx 
00568183  call dword ptr [0x5ea518] rtcR8ValFromBstr
00568189  call dword ptr [0x5ea384] __vbaFpR8
0056818f  fcomp qword ptr [0x401248] 
00568195  mov dword ptr [ebp - 0xdc], 1 
0056819f  fnstsw ax 
005681a1  test ah, 0x40 
005681a4  jne 0x5681b0 
005681a6  mov dword ptr [ebp - 0xdc], 0 
005681b0  lea ecx, [ebp - 0x30] 
005681b3  call dword ptr [0x5ea510] __vbaFreeStr
005681b9  mov ebx, dword ptr [0x5ea514] 
005681bf  lea ecx, [ebp - 0x38] 
005681c2  call ebx 
005681c4  mov eax, dword ptr [ebp - 0xdc] 
005681ca  neg eax 
005681cc  test ax, ax 
005681cf  je 0x5683e2 
005681d5  mov eax, dword ptr [esi] 
005681d7  push esi 
005681d8  call dword ptr [eax + 0x35c] 
005681de  push eax 
005681df  lea ecx, [ebp - 0x4c] 
005681e2  push ecx 
005681e3  call edi 
005681e5  mov edx, dword ptr [esi] 
005681e7  push 0x40c928 
005681ec  push 0 
005681ee  push 4 
005681f0  push esi 
005681f1  mov dword ptr [ebp - 0xb0], eax 
005681f7  call dword ptr [edx + 0x3c0] 
005681fd  push eax 
005681fe  lea eax, [ebp - 0x38] 
00568201  push eax 
00568202  call edi 
00568204  push eax 
00568205  lea ecx, [ebp - 0x60] 
00568208  push ecx 
00568209  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056820f  add esp, 0x10 
00568212  push eax 
00568213  call dword ptr [0x5ea3d4] __vbaCastObjVar
00568219  push eax 
0056821a  lea edx, [ebp - 0x3c] 
0056821d  push edx 
0056821e  call edi 
00568220  lea ecx, [ebp - 0x40] 
00568223  push ecx 
00568224  lea edx, [ebp - 0x70] 
00568227  mov ebx, eax 
00568229  push edx 
0056822a  mov dword ptr [ebp - 0x68], 7 
00568231  mov dword ptr [ebp - 0x70], 2 
00568238  mov eax, dword ptr [ebx] 
0056823a  push ebx 
0056823b  call dword ptr [eax + 0x24] 
0056823e  test eax, eax 
00568240  jge 0x568251 
00568242  push 0x24 
00568244  push 0x40c928 
00568249  push ebx 
0056824a  push eax 
0056824b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00568251  mov eax, dword ptr [ebp - 0x40] 
00568254  mov ecx, dword ptr [eax] 
00568256  lea edx, [ebp - 0x44] 
00568259  push edx 
0056825a  push eax 
0056825b  mov ebx, eax 
0056825d  call dword ptr [ecx + 0x34] 
00568260  test eax, eax 
00568262  jge 0x568273 
00568264  push 0x34 
00568266  push 0x40c970 
0056826b  push ebx 
0056826c  push eax 
0056826d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00568273  mov eax, dword ptr [ebp - 0x44] 
00568276  mov ecx, dword ptr [ebp - 0xb0] 
0056827c  push eax 
0056827d  lea edx, [ebp - 0x48] 
00568280  mov dword ptr [ebp - 0x44], 0 
00568287  mov ebx, dword ptr [ecx] 
00568289  push edx 
0056828a  call edi 
0056828c  push eax 
0056828d  mov dword ptr [ebp - 0xe0], ebx 
00568293  mov ebx, dword ptr [ebp - 0xb0] 
00568299  mov eax, dword ptr [ebp - 0xe0] 
0056829f  push ebx 
005682a0  call dword ptr [eax + 0x5c] 
005682a3  test eax, eax 
005682a5  jge 0x5682b6 
005682a7  push 0x5c 
005682a9  push 0x40c980 
005682ae  push ebx 
005682af  push eax 
005682b0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005682b6  lea ecx, [ebp - 0x4c] 
005682b9  push ecx 
005682ba  lea edx, [ebp - 0x48] 
005682bd  push edx 
005682be  lea eax, [ebp - 0x40] 
005682c1  push eax 
005682c2  lea ecx, [ebp - 0x3c] 
005682c5  push ecx 
005682c6  lea edx, [ebp - 0x38] 
005682c9  push edx 
005682ca  push 5 
005682cc  call dword ptr [0x5ea300] __vbaFreeObjList
005682d2  add esp, 0x18 
005682d5  lea eax, [ebp - 0x70] 
005682d8  push eax 
005682d9  lea ecx, [ebp - 0x60] 
005682dc  push ecx 
005682dd  push 2 
005682df  call dword ptr [0x5ea2f0] __vbaFreeVarList
005682e5  mov edx, dword ptr [esi] 
005682e7  add esp, 0xc 
005682ea  push esi 
005682eb  call dword ptr [edx + 0x320] 
005682f1  push eax 
005682f2  lea eax, [ebp - 0x38] 
005682f5  push eax 
005682f6  call edi 
005682f8  mov ebx, dword ptr [eax] 
005682fa  push 1 
005682fc  mov dword ptr [ebp - 0xa0], eax 
00568302  call dword ptr [0x5ea2b8] __vbaStrI2
00568308  mov edx, eax 
0056830a  lea ecx, [ebp - 0x30] 
0056830d  call dword ptr [0x5ea4e8] __vbaStrMove
00568313  mov dword ptr [ebp - 0xe4], ebx 
00568319  mov ebx, dword ptr [ebp - 0xa0] 
0056831f  mov ecx, dword ptr [ebp - 0xe4] 
00568325  push eax 
00568326  push ebx 
00568327  call dword ptr [ecx + 0x74] 
0056832a  test eax, eax 
0056832c  jge 0x56833d 
0056832e  push 0x74 
00568330  push 0x40e0fc 
00568335  push ebx 
00568336  push eax 
00568337  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056833d  lea ecx, [ebp - 0x30] 
00568340  call dword ptr [0x5ea510] __vbaFreeStr
00568346  mov ebx, dword ptr [0x5ea514] 
0056834c  lea ecx, [ebp - 0x38] 
0056834f  call ebx 
00568351  mov eax, dword ptr [0x5e0588] 
00568356  test eax, eax 
00568358  mov dword ptr [ebp - 0x78], 0 
0056835f  mov dword ptr [ebp - 0x80], 2 
00568366  jne 0x56837d 
00568368  push 0x5e0588 
0056836d  push 0x4090f8 
00568372  call dword ptr [0x5ea460] __vbaNew2
00568378  mov eax, dword ptr [0x5e0588] 
0056837d  mov ecx, dword ptr [ebp - 0x80] 
00568380  sub esp, 0x10 
00568383  mov edx, esp 
00568385  mov dword ptr [edx], ecx 
00568387  mov ecx, dword ptr [ebp - 0x7c] 
0056838a  mov dword ptr [edx + 4], ecx 
0056838d  mov ecx, dword ptr [ebp - 0x78] 
00568390  mov dword ptr [edx + 8], ecx 
00568393  mov ecx, dword ptr [ebp - 0x74] 
00568396  mov dword ptr [edx + 0xc], ecx 
00568399  sub esp, 0x10 
0056839c  mov edx, esp 
0056839e  mov ecx, 2 
005683a3  mov dword ptr [edx], ecx 
005683a5  mov ecx, dword ptr [ebp - 0x8c] 
005683ab  mov dword ptr [edx + 4], ecx 
005683ae  mov ecx, 8 
005683b3  mov dword ptr [edx + 8], ecx 
005683b6  mov ecx, dword ptr [ebp - 0x84] 
005683bc  push 2 
005683be  push 5 
005683c0  mov dword ptr [edx + 0xc], ecx 
005683c3  mov edx, dword ptr [eax] 
005683c5  push eax 
005683c6  call dword ptr [edx + 0x34c] 
005683cc  push eax 
005683cd  lea eax, [ebp - 0x38] 
005683d0  push eax 
005683d1  call edi 
005683d3  push eax 
005683d4  call dword ptr [0x5ea2e4] __vbaLateIdCall
005683da  add esp, 0x2c 
005683dd  lea ecx, [ebp - 0x38] 
005683e0  call ebx 
005683e2  mov ecx, dword ptr [esi] 
005683e4  push esi 
005683e5  call dword ptr [ecx + 0x320] 
005683eb  push eax 
005683ec  lea edx, [ebp - 0x38] 
005683ef  push edx 
005683f0  call edi 
005683f2  mov ecx, dword ptr [eax] 
005683f4  lea edx, [ebp - 0x30] 
005683f7  push edx 
005683f8  push eax 
005683f9  mov dword ptr [ebp - 0xa0], eax 
005683ff  call dword ptr [ecx + 0x70] 
00568402  test eax, eax 
00568404  jge 0x56841b 
00568406  mov ecx, dword ptr [ebp - 0xa0] 
0056840c  push 0x70 
0056840e  push 0x40e0fc 
00568413  push ecx 
00568414  push eax 
00568415  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056841b  mov edx, dword ptr [ebp - 0x30] 
0056841e  push edx 
0056841f  call dword ptr [0x5ea518] rtcR8ValFromBstr
00568425  call dword ptr [0x5ea384] __vbaFpR8
0056842b  fcomp qword ptr [0x401250] 
00568431  mov dword ptr [ebp - 0xe8], 1 
0056843b  fnstsw ax 
0056843d  test ah, 0x40 
00568440  jne 0x56844c 
00568442  mov dword ptr [ebp - 0xe8], 0 
0056844c  lea ecx, [ebp - 0x30] 
0056844f  call dword ptr [0x5ea510] __vbaFreeStr
00568455  lea ecx, [ebp - 0x38] 
00568458  call ebx 
0056845a  mov eax, dword ptr [ebp - 0xe8] 
00568460  neg eax 
00568462  test ax, ax 
00568465  mov eax, dword ptr [esi] 
00568467  push esi 
00568468  je 0x568733 
0056846e  call dword ptr [eax + 0x320] 
00568474  push eax 
00568475  lea ecx, [ebp - 0x38] 
00568478  push ecx 
00568479  call edi 
0056847b  mov ebx, dword ptr [eax] 
0056847d  push 0 
0056847f  mov dword ptr [ebp - 0xa0], eax 
00568485  call dword ptr [0x5ea2b8] __vbaStrI2
0056848b  mov edx, eax 
0056848d  lea ecx, [ebp - 0x30] 
00568490  call dword ptr [0x5ea4e8] __vbaStrMove
00568496  mov dword ptr [ebp - 0xec], ebx 
0056849c  mov ebx, dword ptr [ebp - 0xa0] 
005684a2  mov edx, dword ptr [ebp - 0xec] 
005684a8  push eax 
005684a9  push ebx 
005684aa  call dword ptr [edx + 0x74] 
005684ad  test eax, eax 
005684af  jge 0x5684c0 
005684b1  push 0x74 
005684b3  push 0x40e0fc 
005684b8  push ebx 
005684b9  push eax 
005684ba  call dword ptr [0x5ea324] __vbaHresultCheckObj
005684c0  lea ecx, [ebp - 0x30] 
005684c3  call dword ptr [0x5ea510] __vbaFreeStr
005684c9  lea ecx, [ebp - 0x38] 
005684cc  call dword ptr [0x5ea514] __vbaFreeObj
005684d2  mov eax, dword ptr [esi] 
005684d4  push esi 
005684d5  call dword ptr [eax + 0x344] 
005684db  push eax 
005684dc  lea ecx, [ebp - 0x4c] 
005684df  push ecx 
005684e0  call edi 
005684e2  mov edx, dword ptr [esi] 
005684e4  push 0x40c928 
005684e9  push 0 
005684eb  push 4 
005684ed  push esi 
005684ee  mov dword ptr [ebp - 0xb0], eax 
005684f4  call dword ptr [edx + 0x3c0] 
005684fa  push eax 
005684fb  lea eax, [ebp - 0x38] 
005684fe  push eax 
005684ff  call edi 
00568501  push eax 
00568502  lea ecx, [ebp - 0x60] 
00568505  push ecx 
00568506  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056850c  add esp, 0x10 
0056850f  push eax 
00568510  call dword ptr [0x5ea3d4] __vbaCastObjVar
00568516  push eax 
00568517  lea edx, [ebp - 0x3c] 
0056851a  push edx 
0056851b  call edi 
0056851d  lea ecx, [ebp - 0x40] 
00568520  push ecx 
00568521  lea edx, [ebp - 0x70] 
00568524  mov ebx, eax 
00568526  push edx 
00568527  mov dword ptr [ebp - 0x68], 5 
0056852e  mov dword ptr [ebp - 0x70], 2 
00568535  mov eax, dword ptr [ebx] 
00568537  push ebx 
00568538  call dword ptr [eax + 0x24] 
0056853b  test eax, eax 
0056853d  jge 0x56854e 
0056853f  push 0x24 
00568541  push 0x40c928 
00568546  push ebx 
00568547  push eax 
00568548  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056854e  mov eax, dword ptr [ebp - 0x40] 
00568551  mov ecx, dword ptr [eax] 
00568553  lea edx, [ebp - 0x44] 
00568556  push edx 
00568557  push eax 
00568558  mov ebx, eax 
0056855a  call dword ptr [ecx + 0x34] 
0056855d  test eax, eax 
0056855f  jge 0x568570 
00568561  push 0x34 
00568563  push 0x40c970 
00568568  push ebx 
00568569  push eax 
0056856a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00568570  mov eax, dword ptr [ebp - 0x44] 
00568573  mov ecx, dword ptr [ebp - 0xb0] 
00568579  push eax 
0056857a  lea edx, [ebp - 0x48] 
0056857d  mov dword ptr [ebp - 0x44], 0 
00568584  mov ebx, dword ptr [ecx] 
00568586  push edx 
00568587  call edi 
00568589  push eax 
0056858a  mov dword ptr [ebp - 0xf0], ebx 
00568590  mov ebx, dword ptr [ebp - 0xb0] 
00568596  mov eax, dword ptr [ebp - 0xf0] 
0056859c  push ebx 
0056859d  call dword ptr [eax + 0x5c] 
005685a0  test eax, eax 
005685a2  jge 0x5685b3 
005685a4  push 0x5c 
005685a6  push 0x40c980 
005685ab  push ebx 
005685ac  push eax 
005685ad  call dword ptr [0x5ea324] __vbaHresultCheckObj
005685b3  lea ecx, [ebp - 0x4c] 
005685b6  push ecx 
005685b7  lea edx, [ebp - 0x48] 
005685ba  push edx 
005685bb  lea eax, [ebp - 0x40] 
005685be  push eax 
005685bf  lea ecx, [ebp - 0x3c] 
005685c2  push ecx 
005685c3  lea edx, [ebp - 0x38] 
005685c6  push edx 
005685c7  push 5 
005685c9  call dword ptr [0x5ea300] __vbaFreeObjList
005685cf  add esp, 0x18 
005685d2  lea eax, [ebp - 0x70] 
005685d5  push eax 
005685d6  lea ecx, [ebp - 0x60] 
005685d9  push ecx 
005685da  push 2 
005685dc  call dword ptr [0x5ea2f0] __vbaFreeVarList
005685e2  mov edx, dword ptr [esi] 
005685e4  add esp, 0xc 
005685e7  push esi 
005685e8  call dword ptr [edx + 0x35c] 
005685ee  push eax 
005685ef  lea eax, [ebp - 0x4c] 
005685f2  push eax 
005685f3  call edi 
005685f5  mov ecx, dword ptr [esi] 
005685f7  push 0x40c928 
005685fc  push 0 
005685fe  push 4 
00568600  push esi 
00568601  mov dword ptr [ebp - 0xb0], eax 
00568607  call dword ptr [ecx + 0x3c0] 
0056860d  push eax 
0056860e  lea edx, [ebp - 0x38] 
00568611  push edx 
00568612  call edi 
00568614  push eax 
00568615  lea eax, [ebp - 0x60] 
00568618  push eax 
00568619  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056861f  add esp, 0x10 
00568622  push eax 
00568623  call dword ptr [0x5ea3d4] __vbaCastObjVar
00568629  push eax 
0056862a  lea ecx, [ebp - 0x3c] 
0056862d  push ecx 
0056862e  call edi 
00568630  mov ebx, eax 
00568632  lea eax, [ebp - 0x40] 
00568635  push eax 
00568636  lea ecx, [ebp - 0x70] 
00568639  push ecx 
0056863a  mov dword ptr [ebp - 0x68], 6 
00568641  mov dword ptr [ebp - 0x70], 2 
00568648  mov edx, dword ptr [ebx] 
0056864a  push ebx 
0056864b  call dword ptr [edx + 0x24] 
0056864e  test eax, eax 
00568650  jge 0x568661 
00568652  push 0x24 
00568654  push 0x40c928 
00568659  push ebx 
0056865a  push eax 
0056865b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00568661  mov eax, dword ptr [ebp - 0x40] 
00568664  mov edx, dword ptr [eax] 
00568666  lea ecx, [ebp - 0x44] 
00568669  push ecx 
0056866a  push eax 
0056866b  mov ebx, eax 
0056866d  call dword ptr [edx + 0x34] 
00568670  test eax, eax 
00568672  jge 0x568683 
00568674  push 0x34 
00568676  push 0x40c970 
0056867b  push ebx 
0056867c  push eax 
0056867d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00568683  mov eax, dword ptr [ebp - 0x44] 
00568686  mov edx, dword ptr [ebp - 0xb0] 
0056868c  push eax 
0056868d  lea eax, [ebp - 0x48] 
00568690  mov dword ptr [ebp - 0x44], 0 
00568697  mov ebx, dword ptr [edx] 
00568699  push eax 
0056869a  call edi 
0056869c  mov dword ptr [ebp - 0xf4], ebx 
005686a2  mov ebx, dword ptr [ebp - 0xb0] 
005686a8  mov ecx, dword ptr [ebp - 0xf4] 
005686ae  push eax 
005686af  push ebx 
005686b0  call dword ptr [ecx + 0x5c] 
005686b3  test eax, eax 
005686b5  jge 0x5686c6 
005686b7  push 0x5c 
005686b9  push 0x40c980 
005686be  push ebx 
005686bf  push eax 
005686c0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005686c6  lea edx, [ebp - 0x4c] 
005686c9  push edx 
005686ca  lea eax, [ebp - 0x48] 
005686cd  push eax 
005686ce  lea ecx, [ebp - 0x40] 
005686d1  push ecx 
005686d2  lea edx, [ebp - 0x3c] 
005686d5  push edx 
005686d6  lea eax, [ebp - 0x38] 
005686d9  push eax 
005686da  push 5 
005686dc  call dword ptr [0x5ea300] __vbaFreeObjList
005686e2  add esp, 0x18 
005686e5  lea ecx, [ebp - 0x70] 
005686e8  push ecx 
005686e9  lea edx, [ebp - 0x60] 
005686ec  push edx 
005686ed  push 2 
005686ef  call dword ptr [0x5ea2f0] __vbaFreeVarList
005686f5  mov eax, dword ptr [esi] 
005686f7  add esp, 0xc 
005686fa  push esi 
005686fb  call dword ptr [eax + 0x320] 
00568701  push eax 
00568702  lea ecx, [ebp - 0x38] 
00568705  push ecx 
00568706  call edi 
00568708  mov esi, eax 
0056870a  mov edx, dword ptr [esi] 
0056870c  push 0 
0056870e  push esi 
0056870f  call dword ptr [edx + 0x5c] 
00568712  test eax, eax 
00568714  jge 0x568725 
00568716  push 0x5c 
00568718  push 0x40e0fc 
0056871d  push esi 
0056871e  push eax 
0056871f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00568725  lea ecx, [ebp - 0x38] 
00568728  call dword ptr [0x5ea514] __vbaFreeObj
0056872e  jmp 0x568957 
00568733  call dword ptr [eax + 0x320] 
00568739  push eax 
0056873a  lea ecx, [ebp - 0x38] 
0056873d  push ecx 
0056873e  call edi 
00568740  mov ebx, eax 
00568742  mov edx, dword ptr [ebx] 
00568744  lea eax, [ebp - 0x30] 
00568747  push eax 
00568748  push ebx 
00568749  call dword ptr [edx + 0x70] 
0056874c  test eax, eax 
0056874e  jge 0x56875f 
00568750  push 0x70 
00568752  push 0x40e0fc 
00568757  push ebx 
00568758  push eax 
00568759  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056875f  mov ecx, dword ptr [ebp - 0x30] 
00568762  push ecx 
00568763  call dword ptr [0x5ea518] rtcR8ValFromBstr
00568769  fstp qword ptr [ebp - 0x9c] 
0056876f  mov edx, dword ptr [esi] 
00568771  push esi 
00568772  call dword ptr [edx + 0x344] 
00568778  push eax 
00568779  lea eax, [ebp - 0x50] 
0056877c  push eax 
0056877d  call edi 
0056877f  mov ecx, dword ptr [esi] 
00568781  push 0x40c928 
00568786  push 0 
00568788  push 4 
0056878a  push esi 
0056878b  mov dword ptr [ebp - 0xbc], eax 
00568791  call dword ptr [ecx + 0x3c0] 
00568797  push eax 
00568798  lea edx, [ebp - 0x3c] 
0056879b  push edx 
0056879c  call edi 
0056879e  push eax 
0056879f  lea eax, [ebp - 0x60] 
005687a2  push eax 
005687a3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005687a9  add esp, 0x10 
005687ac  push eax 
005687ad  call dword ptr [0x5ea3d4] __vbaCastObjVar
005687b3  push eax 
005687b4  lea ecx, [ebp - 0x40] 
005687b7  push ecx 
005687b8  call edi 
005687ba  fld qword ptr [ebp - 0x9c] 
005687c0  mov dword ptr [ebp - 0xac], eax 
005687c6  call dword ptr [0x5ea4cc] __vbaFpI4
005687cc  mov ebx, eax 
005687ce  cmp ebx, 0xc 
005687d1  jb 0x5687d9 
005687d3  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
005687d9  mov eax, dword ptr [ebp - 0xac] 
005687df  mov edx, dword ptr [eax] 
005687e1  lea ecx, [ebp - 0x44] 
005687e4  push ecx 
005687e5  mov ecx, dword ptr [ebp - 0x20] 
005687e8  shl ebx, 4 
005687eb  add ebx, ecx 
005687ed  push ebx 
005687ee  push eax 
005687ef  call dword ptr [edx + 0x24] 
005687f2  test eax, eax 
005687f4  jge 0x56880b 
005687f6  mov edx, dword ptr [ebp - 0xac] 
005687fc  push 0x24 
005687fe  push 0x40c928 
00568803  push edx 
00568804  push eax 
00568805  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056880b  mov eax, dword ptr [ebp - 0x44] 
0056880e  mov ecx, dword ptr [eax] 
00568810  lea edx, [ebp - 0x48] 
00568813  push edx 
00568814  push eax 
00568815  mov ebx, eax 
00568817  call dword ptr [ecx + 0x34] 
0056881a  test eax, eax 
0056881c  jge 0x56882d 
0056881e  push 0x34 
00568820  push 0x40c970 
00568825  push ebx 
00568826  push eax 
00568827  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056882d  mov eax, dword ptr [ebp - 0x48] 
00568830  mov ecx, dword ptr [ebp - 0xbc] 
00568836  push eax 
00568837  lea edx, [ebp - 0x4c] 
0056883a  mov dword ptr [ebp - 0x48], 0 
00568841  mov ebx, dword ptr [ecx] 
00568843  push edx 
00568844  call edi 
00568846  push eax 
00568847  mov dword ptr [ebp - 0xf8], ebx 
0056884d  mov ebx, dword ptr [ebp - 0xbc] 
00568853  mov eax, dword ptr [ebp - 0xf8] 
00568859  push ebx 
0056885a  call dword ptr [eax + 0x5c] 
0056885d  test eax, eax 
0056885f  jge 0x568870 
00568861  push 0x5c 
00568863  push 0x40c980 
00568868  push ebx 
00568869  push eax 
0056886a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00568870  lea ecx, [ebp - 0x30] 
00568873  call dword ptr [0x5ea510] __vbaFreeStr
00568879  lea ecx, [ebp - 0x50] 
0056887c  push ecx 
0056887d  lea edx, [ebp - 0x4c] 
00568880  push edx 
00568881  lea eax, [ebp - 0x44] 
00568884  push eax 
00568885  lea ecx, [ebp - 0x40] 
00568888  push ecx 
00568889  lea edx, [ebp - 0x3c] 
0056888c  push edx 
0056888d  lea eax, [ebp - 0x38] 
00568890  push eax 
00568891  push 6 
00568893  call dword ptr [0x5ea300] __vbaFreeObjList
00568899  add esp, 0x1c 
0056889c  lea ecx, [ebp - 0x60] 
0056889f  call dword ptr [0x5ea2d8] __vbaFreeVar
005688a5  mov ecx, dword ptr [esi] 
005688a7  push esi 
005688a8  call dword ptr [ecx + 0x320] 
005688ae  push eax 
005688af  lea edx, [ebp - 0x3c] 
005688b2  push edx 
005688b3  call edi 
005688b5  mov ebx, eax 
005688b7  mov eax, dword ptr [esi] 
005688b9  push esi 
005688ba  call dword ptr [eax + 0x320] 
005688c0  push eax 
005688c1  lea ecx, [ebp - 0x38] 
005688c4  push ecx 
005688c5  call edi 
005688c7  mov esi, eax 
005688c9  mov edx, dword ptr [esi] 
005688cb  lea eax, [ebp - 0x30] 
005688ce  push eax 
005688cf  push esi 
005688d0  call dword ptr [edx + 0x70] 
005688d3  test eax, eax 
005688d5  jge 0x5688e6 
005688d7  push 0x70 
005688d9  push 0x40e0fc 
005688de  push esi 
005688df  push eax 
005688e0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005688e6  mov ecx, dword ptr [ebp - 0x30] 
005688e9  mov esi, dword ptr [ebx] 
005688eb  push ecx 
005688ec  call dword ptr [0x5ea518] rtcR8ValFromBstr
005688f2  fsub qword ptr [0x401258] 
005688f8  sub esp, 8 
005688fb  fnstsw ax 
005688fd  test al, 0xd 
005688ff  jne 0x5689ec 
00568905  fstp qword ptr [esp] 
00568908  call dword ptr [0x5ea3ec] __vbaStrR8
0056890e  mov edx, eax 
00568910  lea ecx, [ebp - 0x34] 
00568913  call dword ptr [0x5ea4e8] __vbaStrMove
00568919  push eax 
0056891a  push ebx 
0056891b  call dword ptr [esi + 0x74] 
0056891e  test eax, eax 
00568920  jge 0x568931 
00568922  push 0x74 
00568924  push 0x40e0fc 
00568929  push ebx 
0056892a  push eax 
0056892b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00568931  lea edx, [ebp - 0x34] 
00568934  push edx 
00568935  lea eax, [ebp - 0x30] 
00568938  push eax 
00568939  push 2 
0056893b  call dword ptr [0x5ea484] __vbaFreeStrList
00568941  add esp, 0xc 
00568944  lea ecx, [ebp - 0x3c] 
00568947  push ecx 
00568948  lea edx, [ebp - 0x38] 
0056894b  push edx 
0056894c  push 2 
0056894e  call dword ptr [0x5ea300] __vbaFreeObjList
00568954  add esp, 0xc 
00568957  mov dword ptr [ebp - 4], 0 
0056895e  wait  
0056895f  push 0x5689cd 
00568964  jmp 0x5689b4 
00568966  lea eax, [ebp - 0x34] 
00568969  push eax 
0056896a  lea ecx, [ebp - 0x30] 
0056896d  push ecx 
0056896e  push 2 
00568970  call dword ptr [0x5ea484] __vbaFreeStrList
00568976  add esp, 0xc 
00568979  lea edx, [ebp - 0x50] 
0056897c  push edx 
0056897d  lea eax, [ebp - 0x4c] 
00568980  push eax 
00568981  lea ecx, [ebp - 0x48] 
00568984  push ecx 
00568985  lea edx, [ebp - 0x44] 
00568988  push edx 
00568989  lea eax, [ebp - 0x40] 
0056898c  push eax 
0056898d  lea ecx, [ebp - 0x3c] 
00568990  push ecx 
00568991  lea edx, [ebp - 0x38] 
00568994  push edx 
00568995  push 7 
00568997  call dword ptr [0x5ea300] __vbaFreeObjList
0056899d  add esp, 0x20 
005689a0  lea eax, [ebp - 0x70] 
005689a3  push eax 
005689a4  lea ecx, [ebp - 0x60] 
005689a7  push ecx 
005689a8  push 2 
005689aa  call dword ptr [0x5ea2f0] __vbaFreeVarList
005689b0  add esp, 0xc 
005689b3  ret  
005689b4  lea eax, [ebp - 0x94] 
005689ba  push eax 
005689bb  lea edx, [ebp - 0x2c] 
005689be  push 0 
005689c0  mov dword ptr [ebp - 0x94], edx 
005689c6  call dword ptr [0x5ea330] __vbaAryDestruct
005689cc  ret  
005689cd  mov eax, dword ptr [ebp + 8] 
005689d0  mov ecx, dword ptr [eax] 
005689d2  push eax 
005689d3  call dword ptr [ecx + 8] 
005689d6  mov ecx, dword ptr [ebp - 0x14] 
005689d9  mov eax, dword ptr [ebp - 4] 
005689dc  pop edi 
005689dd  pop esi 
005689de  mov dword ptr fs:[0], ecx 
005689e5  pop ebx 
005689e6  mov esp, ebp 
005689e8  pop ebp 
005689e9  ret 4 
005689ec  jmp 0x40237c 
005689f1  nop  
005689f2  nop  
005689f3  nop  
005689f4  nop  
005689f5  nop  
005689f6  nop  
005689f7  nop  
005689f8  nop  
005689f9  nop  
005689fa  nop  
005689fb  nop  
005689fc  nop  
005689fd  nop  
005689fe  nop  
005689ff  nop  
