0059d970  push ebp 
0059d971  mov ebp, esp 
0059d973  sub esp, 0xc 
0059d976  push 0x402376 
0059d97b  mov eax, dword ptr fs:[0] 
0059d981  push eax 
0059d982  mov dword ptr fs:[0], esp 
0059d989  sub esp, 0xec 
0059d98f  push ebx 
0059d990  mov ebx, dword ptr [ebp + 8] 
0059d993  push esi 
0059d994  push edi 
0059d995  mov eax, ebx 
0059d997  and ebx, 0xfffffffe 
0059d99a  mov ecx, dword ptr [ebx] 
0059d99c  mov dword ptr [ebp - 0xc], esp 
0059d99f  and eax, 1 
0059d9a2  mov dword ptr [ebp - 8], 0x401be8 
0059d9a9  push ebx 
0059d9aa  mov dword ptr [ebp - 4], eax 
0059d9ad  mov dword ptr [ebp + 8], ebx 
0059d9b0  call dword ptr [ecx + 4] 
0059d9b3  xor edi, edi 
0059d9b5  push 0x411014 
0059d9ba  lea edx, [ebp - 0x30] 
0059d9bd  push edx 
0059d9be  mov dword ptr [ebp - 0x34], edi 
0059d9c1  mov dword ptr [ebp - 0x44], edi 
0059d9c4  mov dword ptr [ebp - 0x48], edi 
0059d9c7  mov dword ptr [ebp - 0x4c], edi 
0059d9ca  mov dword ptr [ebp - 0x50], edi 
0059d9cd  mov dword ptr [ebp - 0x54], edi 
0059d9d0  mov dword ptr [ebp - 0x64], edi 
0059d9d3  mov dword ptr [ebp - 0x74], edi 
0059d9d6  mov dword ptr [ebp - 0x84], edi 
0059d9dc  mov dword ptr [ebp - 0x94], edi 
0059d9e2  mov dword ptr [ebp - 0x98], edi 
0059d9e8  mov dword ptr [ebp - 0x9c], edi 
0059d9ee  mov dword ptr [ebp - 0xbc], edi 
0059d9f4  mov dword ptr [ebp - 0xcc], edi 
0059d9fa  mov dword ptr [ebp - 0xdc], edi 
0059da00  mov dword ptr [ebp - 0xec], edi 
0059da06  call dword ptr [0x5ea3d8] __vbaAryConstruct
0059da0c  push 0x5e02a0 
0059da11  lea eax, [ebp - 0x74] 
0059da14  push eax 
0059da15  lea ecx, [ebp - 0x64] 
0059da18  push ecx 
0059da19  mov dword ptr [ebp - 0x6c], 0x410fb4 
0059da20  mov dword ptr [ebp - 0x74], 8 
0059da27  call dword ptr [0x5ea4b0] __vbaVarAdd
0059da2d  push eax 
0059da2e  call dword ptr [0x5ea2e8] __vbaStrVarMove
0059da34  mov edx, eax 
0059da36  lea ecx, [ebp - 0x48] 
0059da39  call dword ptr [0x5ea4e8] __vbaStrMove
0059da3f  push eax 
0059da40  push 1 
0059da42  push -1 
0059da44  push 1 
0059da46  call dword ptr [0x5ea45c] __vbaFileOpen
0059da4c  lea ecx, [ebp - 0x48] 
0059da4f  call dword ptr [0x5ea510] __vbaFreeStr
0059da55  lea ecx, [ebp - 0x64] 
0059da58  call dword ptr [0x5ea2d8] __vbaFreeVar
0059da5e  mov edx, dword ptr [ebp - 0x24] 
0059da61  mov esi, dword ptr [0x5ea2e0] 
0059da67  push 1 
0059da69  push edx 
0059da6a  call esi 
0059da6c  mov eax, dword ptr [ebp - 0x24] 
0059da6f  push 1 
0059da71  add eax, 4 
0059da74  push eax 
0059da75  call esi 
0059da77  mov ecx, dword ptr [ebp - 0x24] 
0059da7a  push 1 
0059da7c  add ecx, 8 
0059da7f  push ecx 
0059da80  call esi 
0059da82  mov edx, dword ptr [ebp - 0x24] 
0059da85  push 1 
0059da87  add edx, 0xc 
0059da8a  push edx 
0059da8b  call esi 
0059da8d  mov eax, dword ptr [ebp - 0x24] 
0059da90  push 1 
0059da92  add eax, 0x10 
0059da95  push eax 
0059da96  call esi 
0059da98  mov ecx, dword ptr [ebp - 0x24] 
0059da9b  push 1 
0059da9d  add ecx, 0x14 
0059daa0  push ecx 
0059daa1  call esi 
0059daa3  mov edx, dword ptr [ebp - 0x24] 
0059daa6  push 1 
0059daa8  add edx, 0x18 
0059daab  push edx 
0059daac  call esi 
0059daae  mov eax, dword ptr [ebp - 0x24] 
0059dab1  push 1 
0059dab3  add eax, 0x1c 
0059dab6  push eax 
0059dab7  call esi 
0059dab9  mov eax, dword ptr [ebx + 0x44] 
0059dabc  mov cx, word ptr [eax] 
0059dabf  add cx, 1 
0059dac3  jo 0x59e0f1 
0059dac9  mov word ptr [eax], cx 
0059dacc  mov ebx, dword ptr [ebx + 0x44] 
0059dacf  cmp word ptr [ebx], 0x64 
0059dad3  jle 0x59dad8 
0059dad5  mov word ptr [ebx], di 
0059dad8  push 1 
0059dada  call dword ptr [0x5ea3a4] __vbaFileClose
0059dae0  mov edx, dword ptr [ebp - 0x24] 
0059dae3  mov eax, dword ptr [edx + 8] 
0059dae6  push eax 
0059dae7  push 0x410fd4 
0059daec  call dword ptr [0x5ea3bc] __vbaStrCmp
0059daf2  test eax, eax 
0059daf4  jne 0x59e04c 
0059dafa  push 0x5e02a0 
0059daff  lea ecx, [ebp - 0x74] 
0059db02  push ecx 
0059db03  lea edx, [ebp - 0x64] 
0059db06  push edx 
0059db07  mov dword ptr [ebp - 0x6c], 0x410fb4 
0059db0e  mov dword ptr [ebp - 0x74], 8 
0059db15  call dword ptr [0x5ea4b0] __vbaVarAdd
0059db1b  push eax 
0059db1c  call dword ptr [0x5ea2e8] __vbaStrVarMove
0059db22  mov edx, eax 
0059db24  lea ecx, [ebp - 0x48] 
0059db27  call dword ptr [0x5ea4e8] __vbaStrMove
0059db2d  push eax 
0059db2e  push 1 
0059db30  push -1 
0059db32  push 1 
0059db34  call dword ptr [0x5ea45c] __vbaFileOpen
0059db3a  lea ecx, [ebp - 0x48] 
0059db3d  call dword ptr [0x5ea510] __vbaFreeStr
0059db43  lea ecx, [ebp - 0x64] 
0059db46  call dword ptr [0x5ea2d8] __vbaFreeVar
0059db4c  lea eax, [ebp - 0x74] 
0059db4f  push eax 
0059db50  lea ecx, [ebp - 0x84] 
0059db56  push ecx 
0059db57  lea edx, [ebp - 0x94] 
0059db5d  push edx 
0059db5e  lea eax, [ebp - 0xcc] 
0059db64  push eax 
0059db65  lea ecx, [ebp - 0xbc] 
0059db6b  mov ebx, 2 
0059db70  push ecx 
0059db71  lea edx, [ebp - 0x44] 
0059db74  push edx 
0059db75  mov dword ptr [ebp - 0x6c], 1 
0059db7c  mov dword ptr [ebp - 0x74], ebx 
0059db7f  mov dword ptr [ebp - 0x7c], 0x16 
0059db86  mov dword ptr [ebp - 0x84], ebx 
0059db8c  mov dword ptr [ebp - 0x8c], edi 
0059db92  mov dword ptr [ebp - 0x94], ebx 
0059db98  call dword ptr [0x5ea340] __vbaVarForInit
0059db9e  cmp eax, edi 
0059dba0  je 0x59dbe3 
0059dba2  lea eax, [ebp - 0x44] 
0059dba5  push eax 
0059dba6  call dword ptr [0x5ea4a0] __vbaI4Var
0059dbac  mov ebx, eax 
0059dbae  cmp ebx, 0x18 
0059dbb1  jb 0x59dbb9 
0059dbb3  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
0059dbb9  mov ecx, dword ptr [ebp - 0x24] 
0059dbbc  push 1 
0059dbbe  lea edx, [ecx + ebx*4] 
0059dbc1  push edx 
0059dbc2  call esi 
0059dbc4  lea eax, [ebp - 0xcc] 
0059dbca  push eax 
0059dbcb  lea ecx, [ebp - 0xbc] 
0059dbd1  push ecx 
0059dbd2  lea edx, [ebp - 0x44] 
0059dbd5  push edx 
0059dbd6  call dword ptr [0x5ea508] __vbaVarForNext
0059dbdc  mov ebx, 2 
0059dbe1  jmp 0x59db9e 
0059dbe3  push 1 
0059dbe5  call dword ptr [0x5ea3a4] __vbaFileClose
0059dbeb  push 0x5e02a0 
0059dbf0  lea eax, [ebp - 0x74] 
0059dbf3  push eax 
0059dbf4  lea ecx, [ebp - 0x64] 
0059dbf7  push ecx 
0059dbf8  mov dword ptr [ebp - 0x6c], 0x410fb4 
0059dbff  mov dword ptr [ebp - 0x74], 8 
0059dc06  call dword ptr [0x5ea4b0] __vbaVarAdd
0059dc0c  push eax 
0059dc0d  call dword ptr [0x5ea2e8] __vbaStrVarMove
0059dc13  mov edx, eax 
0059dc15  lea ecx, [ebp - 0x48] 
0059dc18  call dword ptr [0x5ea4e8] __vbaStrMove
0059dc1e  push eax 
0059dc1f  push 1 
0059dc21  push -1 
0059dc23  push ebx 
0059dc24  call dword ptr [0x5ea45c] __vbaFileOpen
0059dc2a  lea ecx, [ebp - 0x48] 
0059dc2d  call dword ptr [0x5ea510] __vbaFreeStr
0059dc33  lea ecx, [ebp - 0x64] 
0059dc36  call dword ptr [0x5ea2d8] __vbaFreeVar
0059dc3c  mov edx, dword ptr [ebp - 0x24] 
0059dc3f  mov eax, dword ptr [edx] 
0059dc41  mov esi, dword ptr [0x5ea424] 
0059dc47  push eax 
0059dc48  push 1 
0059dc4a  push 0x410fe8 
0059dc4f  call esi 
0059dc51  mov ecx, dword ptr [ebp - 0x24] 
0059dc54  mov edx, dword ptr [ecx + 4] 
0059dc57  add esp, 0xc 
0059dc5a  push edx 
0059dc5b  push 1 
0059dc5d  push 0x410fe8 
0059dc62  call esi 
0059dc64  add esp, 0xc 
0059dc67  push 0x410ff0 
0059dc6c  push 1 
0059dc6e  push 0x410fe8 
0059dc73  call esi 
0059dc75  add esp, 0xc 
0059dc78  lea eax, [ebp - 0x74] 
0059dc7b  push eax 
0059dc7c  lea ecx, [ebp - 0x84] 
0059dc82  push ecx 
0059dc83  lea edx, [ebp - 0x94] 
0059dc89  push edx 
0059dc8a  lea eax, [ebp - 0xec] 
0059dc90  push eax 
0059dc91  lea ecx, [ebp - 0xdc] 
0059dc97  push ecx 
0059dc98  lea edx, [ebp - 0x44] 
0059dc9b  push edx 
0059dc9c  mov dword ptr [ebp - 0x6c], 1 
0059dca3  mov dword ptr [ebp - 0x74], ebx 
0059dca6  mov dword ptr [ebp - 0x7c], 0x16 
0059dcad  mov dword ptr [ebp - 0x84], ebx 
0059dcb3  mov dword ptr [ebp - 0x8c], 3 
0059dcbd  mov dword ptr [ebp - 0x94], ebx 
0059dcc3  call dword ptr [0x5ea340] __vbaVarForInit
0059dcc9  cmp eax, edi 
0059dccb  je 0x59dd11 
0059dccd  lea eax, [ebp - 0x44] 
0059dcd0  push eax 
0059dcd1  call dword ptr [0x5ea4a0] __vbaI4Var
0059dcd7  mov ebx, eax 
0059dcd9  cmp ebx, 0x18 
0059dcdc  jb 0x59dce4 
0059dcde  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
0059dce4  mov ecx, dword ptr [ebp - 0x24] 
0059dce7  mov edx, dword ptr [ecx + ebx*4] 
0059dcea  push edx 
0059dceb  push 1 
0059dced  push 0x410fe8 
0059dcf2  call esi 
0059dcf4  add esp, 0xc 
0059dcf7  lea eax, [ebp - 0xec] 
0059dcfd  push eax 
0059dcfe  lea ecx, [ebp - 0xdc] 
0059dd04  push ecx 
0059dd05  lea edx, [ebp - 0x44] 
0059dd08  push edx 
0059dd09  call dword ptr [0x5ea508] __vbaVarForNext
0059dd0f  jmp 0x59dcc9 
0059dd11  push 1 
0059dd13  call dword ptr [0x5ea3a4] __vbaFileClose
0059dd19  cmp dword ptr [0x5e0574], edi 
0059dd1f  jne 0x59dd31 
0059dd21  push 0x5e0574 
0059dd26  push 0x402f1c 
0059dd2b  call dword ptr [0x5ea460] __vbaNew2
0059dd31  mov esi, dword ptr [0x5e0574] 
0059dd37  mov eax, dword ptr [esi] 
0059dd39  push esi 
0059dd3a  call dword ptr [eax + 0x6f8] 
0059dd40  cmp eax, edi 
0059dd42  jge 0x59dd5a 
0059dd44  mov ebx, dword ptr [0x5ea324] 
0059dd4a  push 0x6f8 
0059dd4f  push 0x40cbb8 
0059dd54  push esi 
0059dd55  push eax 
0059dd56  call ebx 
0059dd58  jmp 0x59dd60 
0059dd5a  mov ebx, dword ptr [0x5ea324] 
0059dd60  cmp dword ptr [0x5e05b0], edi 
0059dd66  jne 0x59dd78 
0059dd68  push 0x5e05b0 
0059dd6d  push 0x40802c 
0059dd72  call dword ptr [0x5ea460] __vbaNew2
0059dd78  mov esi, dword ptr [0x5e05b0] 
0059dd7e  mov ecx, dword ptr [esi] 
0059dd80  lea edx, [ebp - 0x98] 
0059dd86  push edx 
0059dd87  push esi 
0059dd88  call dword ptr [ecx + 0x6f8] 
0059dd8e  cmp eax, edi 
0059dd90  jge 0x59dda0 
0059dd92  push 0x6f8 
0059dd97  push 0x40d200 
0059dd9c  push esi 
0059dd9d  push eax 
0059dd9e  call ebx 
0059dda0  cmp word ptr [ebp - 0x98], -1 
0059dda8  jne 0x59ddca 
0059ddaa  mov edx, 0x411004 
0059ddaf  lea ecx, [ebp - 0x48] 
0059ddb2  call dword ptr [0x5ea474] __vbaStrCopy
0059ddb8  lea eax, [ebp - 0x48] 
0059ddbb  push eax 
0059ddbc  call 0x5b6940 
0059ddc1  lea ecx, [ebp - 0x48] 
0059ddc4  call dword ptr [0x5ea510] __vbaFreeStr
0059ddca  call 0x5abc20 
0059ddcf  mov eax, dword ptr [0x5e05d8] 
0059ddd4  cmp eax, edi 
0059ddd6  jne 0x59dded 
0059ddd8  push 0x5e05d8 
0059dddd  push 0x403f60 
0059dde2  call dword ptr [0x5ea460] __vbaNew2
0059dde8  mov eax, dword ptr [0x5e05d8] 
0059dded  mov ecx, dword ptr [eax] 
0059ddef  push eax 
0059ddf0  call dword ptr [ecx + 0x304] 
0059ddf6  push eax 
0059ddf7  lea edx, [ebp - 0x4c] 
0059ddfa  push edx 
0059ddfb  call dword ptr [0x5ea358] __vbaObjSet
0059de01  lea ecx, [ebp - 0x48] 
0059de04  mov esi, eax 
0059de06  mov eax, dword ptr [esi] 
0059de08  push ecx 
0059de09  push esi 
0059de0a  call dword ptr [eax + 0x1b8] 
0059de10  cmp eax, edi 
0059de12  jge 0x59de22 
0059de14  push 0x1b8 
0059de19  push 0x40d8e0 
0059de1e  push esi 
0059de1f  push eax 
0059de20  call ebx 
0059de22  mov edx, dword ptr [ebp - 0x48] 
0059de25  push edx 
0059de26  push 0x411004 
0059de2b  call dword ptr [0x5ea3bc] __vbaStrCmp
0059de31  mov esi, eax 
0059de33  neg esi 
0059de35  sbb esi, esi 
0059de37  inc esi 
0059de38  lea ecx, [ebp - 0x48] 
0059de3b  neg esi 
0059de3d  call dword ptr [0x5ea510] __vbaFreeStr
0059de43  mov ebx, dword ptr [0x5ea514] 
0059de49  lea ecx, [ebp - 0x4c] 
0059de4c  call ebx 
0059de4e  cmp si, di 
0059de51  je 0x59def2 
0059de57  mov eax, dword ptr [0x5e0588] 
0059de5c  cmp eax, edi 
0059de5e  mov esi, 2 
0059de63  mov dword ptr [ebp - 0x6c], 1 
0059de6a  mov dword ptr [ebp - 0x74], esi 
0059de6d  mov dword ptr [ebp - 0x7c], 0x65 
0059de74  mov dword ptr [ebp - 0x84], esi 
0059de7a  jne 0x59de91 
0059de7c  push 0x5e0588 
0059de81  push 0x4090f8 
0059de86  call dword ptr [0x5ea460] __vbaNew2
0059de8c  mov eax, dword ptr [0x5e0588] 
0059de91  mov edx, dword ptr [ebp - 0x74] 
0059de94  sub esp, 0x10 
0059de97  mov ecx, esp 
0059de99  mov dword ptr [ecx], edx 
0059de9b  mov edx, dword ptr [ebp - 0x70] 
0059de9e  mov dword ptr [ecx + 4], edx 
0059dea1  mov edx, dword ptr [ebp - 0x6c] 
0059dea4  mov dword ptr [ecx + 8], edx 
0059dea7  mov edx, dword ptr [ebp - 0x68] 
0059deaa  mov dword ptr [ecx + 0xc], edx 
0059dead  mov edx, dword ptr [ebp - 0x84] 
0059deb3  sub esp, 0x10 
0059deb6  mov ecx, esp 
0059deb8  mov dword ptr [ecx], edx 
0059deba  mov edx, dword ptr [ebp - 0x80] 
0059debd  mov dword ptr [ecx + 4], edx 
0059dec0  mov edx, dword ptr [ebp - 0x7c] 
0059dec3  mov dword ptr [ecx + 8], edx 
0059dec6  mov edx, dword ptr [ebp - 0x78] 
0059dec9  push esi 
0059deca  push 5 
0059decc  mov dword ptr [ecx + 0xc], edx 
0059decf  mov ecx, dword ptr [eax] 
0059ded1  push eax 
0059ded2  call dword ptr [ecx + 0x34c] 
0059ded8  push eax 
0059ded9  lea edx, [ebp - 0x4c] 
0059dedc  push edx 
0059dedd  call dword ptr [0x5ea358] __vbaObjSet
0059dee3  push eax 
0059dee4  call dword ptr [0x5ea2e4] __vbaLateIdCall
0059deea  add esp, 0x2c 
0059deed  lea ecx, [ebp - 0x4c] 
0059def0  call ebx 
0059def2  lea eax, [ebp - 0x98] 
0059def8  push eax 
0059def9  mov dword ptr [ebp - 0x98], edi 
0059deff  call 0x5b6500 
0059df04  mov eax, dword ptr [0x5e0810] 
0059df09  cmp eax, edi 
0059df0b  jne 0x59df22 
0059df0d  push 0x5e0810 
0059df12  push 0x404834 
0059df17  call dword ptr [0x5ea460] __vbaNew2
0059df1d  mov eax, dword ptr [0x5e0810] 
0059df22  mov ecx, dword ptr [eax] 
0059df24  push eax 
0059df25  call dword ptr [ecx + 0x300] 
0059df2b  push eax 
0059df2c  lea edx, [ebp - 0x54] 
0059df2f  push edx 
0059df30  call dword ptr [0x5ea358] __vbaObjSet
0059df36  mov dword ptr [ebp - 0xa8], eax 
0059df3c  cmp dword ptr [0x5e136c], edi 
0059df42  jne 0x59df54 
0059df44  push 0x5e136c 
0059df49  push 0x40c8e8 
0059df4e  call dword ptr [0x5ea460] __vbaNew2
0059df54  mov esi, dword ptr [0x5e136c] 
0059df5a  lea ebx, [ebp - 0x4c] 
0059df5d  push ebx 
0059df5e  sub esp, 0x10 
0059df61  mov ecx, 8 
0059df66  mov ebx, esp 
0059df68  mov dword ptr [ebx], ecx 
0059df6a  mov dword ptr [ebp - 0x74], ecx 
0059df6d  mov ecx, dword ptr [ebp - 0x70] 
0059df70  mov eax, 0x40e250 
0059df75  mov dword ptr [ebx + 4], ecx 
0059df78  mov dword ptr [ebp - 0x6c], eax 
0059df7b  mov edx, dword ptr [esi] 
0059df7d  mov dword ptr [ebx + 8], eax 
0059df80  mov eax, dword ptr [ebp - 0x68] 
0059df83  push esi 
0059df84  mov dword ptr [ebx + 0xc], eax 
0059df87  call dword ptr [edx + 0x3c] 
0059df8a  cmp eax, edi 
0059df8c  jge 0x59df9d 
0059df8e  push 0x3c 
0059df90  push 0x40c8d8 
0059df95  push esi 
0059df96  push eax 
0059df97  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059df9d  mov eax, dword ptr [ebp - 0x4c] 
0059dfa0  mov esi, dword ptr [ebp - 0xa8] 
0059dfa6  push eax 
0059dfa7  lea ecx, [ebp - 0x50] 
0059dfaa  mov dword ptr [ebp - 0x4c], edi 
0059dfad  mov ebx, dword ptr [esi] 
0059dfaf  push ecx 
0059dfb0  call dword ptr [0x5ea358] __vbaObjSet
0059dfb6  push eax 
0059dfb7  push esi 
0059dfb8  call dword ptr [ebx + 0x64] 
0059dfbb  cmp eax, edi 
0059dfbd  jge 0x59dfce 
0059dfbf  push 0x64 
0059dfc1  push 0x40d8e0 
0059dfc6  push esi 
0059dfc7  push eax 
0059dfc8  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059dfce  lea edx, [ebp - 0x54] 
0059dfd1  push edx 
0059dfd2  lea eax, [ebp - 0x50] 
0059dfd5  push eax 
0059dfd6  push 2 
0059dfd8  call dword ptr [0x5ea300] __vbaFreeObjList
0059dfde  mov eax, dword ptr [0x5e136c] 
0059dfe3  add esp, 0xc 
0059dfe6  cmp eax, edi 
0059dfe8  jne 0x59dffa 
0059dfea  push 0x5e136c 
0059dfef  push 0x40c8e8 
0059dff4  call dword ptr [0x5ea460] __vbaNew2
0059dffa  cmp dword ptr [0x5e0810], edi 
0059e000  mov esi, dword ptr [0x5e136c] 
0059e006  jne 0x59e018 
0059e008  push 0x5e0810 
0059e00d  push 0x404834 
0059e012  call dword ptr [0x5ea460] __vbaNew2
0059e018  mov ecx, dword ptr [0x5e0810] 
0059e01e  mov ebx, dword ptr [esi] 
0059e020  push ecx 
0059e021  lea edx, [ebp - 0x4c] 
0059e024  push edx 
0059e025  call dword ptr [0x5ea364] __vbaObjSetAddref
0059e02b  push eax 
0059e02c  push esi 
0059e02d  call dword ptr [ebx + 0x10] 
0059e030  cmp eax, edi 
0059e032  jge 0x59e043 
0059e034  push 0x10 
0059e036  push 0x40c8d8 
0059e03b  push esi 
0059e03c  push eax 
0059e03d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059e043  lea ecx, [ebp - 0x4c] 
0059e046  call dword ptr [0x5ea514] __vbaFreeObj
0059e04c  mov dword ptr [ebp - 4], edi 
0059e04f  push 0x59e0d2 
0059e054  jmp 0x59e080 
0059e056  lea ecx, [ebp - 0x48] 
0059e059  call dword ptr [0x5ea510] __vbaFreeStr
0059e05f  lea eax, [ebp - 0x54] 
0059e062  push eax 
0059e063  lea ecx, [ebp - 0x50] 
0059e066  push ecx 
0059e067  lea edx, [ebp - 0x4c] 
0059e06a  push edx 
0059e06b  push 3 
0059e06d  call dword ptr [0x5ea300] __vbaFreeObjList
0059e073  add esp, 0x10 
0059e076  lea ecx, [ebp - 0x64] 
0059e079  call dword ptr [0x5ea2d8] __vbaFreeVar
0059e07f  ret  
0059e080  lea eax, [ebp - 0xec] 
0059e086  push eax 
0059e087  lea ecx, [ebp - 0xdc] 
0059e08d  push ecx 
0059e08e  lea edx, [ebp - 0xcc] 
0059e094  push edx 
0059e095  lea eax, [ebp - 0xbc] 
0059e09b  push eax 
0059e09c  push 4 
0059e09e  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059e0a4  add esp, 0x14 
0059e0a7  lea edx, [ebp - 0x9c] 
0059e0ad  push edx 
0059e0ae  lea ecx, [ebp - 0x30] 
0059e0b1  push 0 
0059e0b3  mov dword ptr [ebp - 0x9c], ecx 
0059e0b9  call dword ptr [0x5ea330] __vbaAryDestruct
0059e0bf  lea ecx, [ebp - 0x34] 
0059e0c2  call dword ptr [0x5ea510] __vbaFreeStr
0059e0c8  lea ecx, [ebp - 0x44] 
0059e0cb  jmp dword ptr [0x5ea2d8] __vbaFreeVar
0059e0d1  ret  
0059e0d2  mov eax, dword ptr [ebp + 8] 
0059e0d5  mov ecx, dword ptr [eax] 
0059e0d7  push eax 
0059e0d8  call dword ptr [ecx + 8] 
0059e0db  mov ecx, dword ptr [ebp - 0x14] 
0059e0de  mov eax, dword ptr [ebp - 4] 
0059e0e1  pop edi 
0059e0e2  pop esi 
0059e0e3  mov dword ptr fs:[0], ecx 
0059e0ea  pop ebx 
0059e0eb  mov esp, ebp 
0059e0ed  pop ebp 
0059e0ee  ret 4 
0059e0f1  call dword ptr [0x5ea458] __vbaErrorOverflow
0059e0f7  nop  
0059e0f8  nop  
0059e0f9  nop  
0059e0fa  nop  
0059e0fb  nop  
0059e0fc  nop  
0059e0fd  nop  
0059e0fe  nop  
0059e0ff  nop  
