005aed50  push ebp 
005aed51  mov ebp, esp 
005aed53  sub esp, 0xc 
005aed56  push 0x402376 
005aed5b  mov eax, dword ptr fs:[0] 
005aed61  push eax 
005aed62  mov dword ptr fs:[0], esp 
005aed69  sub esp, 0xb0 
005aed6f  push ebx 
005aed70  push esi 
005aed71  xor esi, esi 
005aed73  push edi 
005aed74  mov edx, 0x41019c 
005aed79  lea ecx, [ebp - 0x3c] 
005aed7c  mov dword ptr [ebp - 0xc], esp 
005aed7f  mov dword ptr [ebp - 8], 0x401e10 
005aed86  mov dword ptr [ebp - 0x24], esi 
005aed89  mov dword ptr [ebp - 0x28], esi 
005aed8c  mov dword ptr [ebp - 0x38], esi 
005aed8f  mov dword ptr [ebp - 0x3c], esi 
005aed92  mov dword ptr [ebp - 0x40], esi 
005aed95  mov dword ptr [ebp - 0x50], esi 
005aed98  mov dword ptr [ebp - 0x60], esi 
005aed9b  mov dword ptr [ebp - 0x70], esi 
005aed9e  mov dword ptr [ebp - 0x80], esi 
005aeda1  mov dword ptr [ebp - 0x90], esi 
005aeda7  mov dword ptr [ebp - 0xa8], esi 
005aedad  mov dword ptr [ebp - 0xb8], esi 
005aedb3  call dword ptr [0x5ea474] __vbaStrCopy
005aedb9  lea eax, [ebp - 0x3c] 
005aedbc  push eax 
005aedbd  call 0x5b50f0 
005aedc2  lea ecx, [ebp - 0x3c] 
005aedc5  call dword ptr [0x5ea510] __vbaFreeStr
005aedcb  mov eax, dword ptr [0x5e0588] 
005aedd0  cmp eax, esi 
005aedd2  mov edi, 2 
005aedd7  mov dword ptr [ebp - 0x68], 0xf 
005aedde  mov dword ptr [ebp - 0x70], edi 
005aede1  mov dword ptr [ebp - 0x78], 1 
005aede8  mov dword ptr [ebp - 0x80], edi 
005aedeb  jne 0x5aee02 
005aeded  push 0x5e0588 
005aedf2  push 0x4090f8 
005aedf7  call dword ptr [0x5ea460] __vbaNew2
005aedfd  mov eax, dword ptr [0x5e0588] 
005aee02  mov edx, dword ptr [ebp - 0x70] 
005aee05  sub esp, 0x10 
005aee08  mov ecx, esp 
005aee0a  mov dword ptr [ecx], edx 
005aee0c  mov edx, dword ptr [ebp - 0x6c] 
005aee0f  mov dword ptr [ecx + 4], edx 
005aee12  mov edx, dword ptr [ebp - 0x68] 
005aee15  mov dword ptr [ecx + 8], edx 
005aee18  mov edx, dword ptr [ebp - 0x64] 
005aee1b  mov dword ptr [ecx + 0xc], edx 
005aee1e  mov edx, dword ptr [ebp - 0x80] 
005aee21  sub esp, 0x10 
005aee24  mov ecx, esp 
005aee26  mov dword ptr [ecx], edx 
005aee28  mov edx, dword ptr [ebp - 0x7c] 
005aee2b  mov dword ptr [ecx + 4], edx 
005aee2e  mov edx, dword ptr [ebp - 0x78] 
005aee31  mov dword ptr [ecx + 8], edx 
005aee34  mov edx, dword ptr [ebp - 0x74] 
005aee37  push edi 
005aee38  push 5 
005aee3a  mov dword ptr [ecx + 0xc], edx 
005aee3d  mov ecx, dword ptr [eax] 
005aee3f  push eax 
005aee40  call dword ptr [ecx + 0x34c] 
005aee46  push eax 
005aee47  lea edx, [ebp - 0x40] 
005aee4a  push edx 
005aee4b  call dword ptr [0x5ea358] __vbaObjSet
005aee51  push eax 
005aee52  call dword ptr [0x5ea2e4] __vbaLateIdCall
005aee58  add esp, 0x2c 
005aee5b  lea ecx, [ebp - 0x40] 
005aee5e  call dword ptr [0x5ea514] __vbaFreeObj
005aee64  cmp dword ptr [0x5e05c4], esi 
005aee6a  jne 0x5aee7c 
005aee6c  push 0x5e05c4 
005aee71  push 0x4030dc 
005aee76  call dword ptr [0x5ea460] __vbaNew2
005aee7c  mov esi, dword ptr [0x5e05c4] 
005aee82  sub esp, 0x10 
005aee85  mov ecx, 0xa 
005aee8a  mov dword ptr [ebp - 0x70], ecx 
005aee8d  mov dword ptr [ebp - 0x80], ecx 
005aee90  mov ebx, esp 
005aee92  mov dword ptr [ebx], ecx 
005aee94  mov ecx, dword ptr [ebp - 0x7c] 
005aee97  mov dword ptr [ebx + 4], ecx 
005aee9a  mov eax, 0x80020004 
005aee9f  mov dword ptr [ebx + 8], eax 
005aeea2  mov edx, eax 
005aeea4  mov dword ptr [ebp - 0x78], eax 
005aeea7  mov eax, dword ptr [ebp - 0x74] 
005aeeaa  mov dword ptr [ebx + 0xc], eax 
005aeead  mov eax, dword ptr [ebp - 0x70] 
005aeeb0  sub esp, 0x10 
005aeeb3  mov ecx, esp 
005aeeb5  mov dword ptr [ecx], eax 
005aeeb7  mov eax, dword ptr [ebp - 0x6c] 
005aeeba  mov dword ptr [ecx + 4], eax 
005aeebd  mov dword ptr [ebp - 0x68], edx 
005aeec0  mov edi, dword ptr [esi] 
005aeec2  mov dword ptr [ecx + 8], edx 
005aeec5  mov edx, dword ptr [ebp - 0x64] 
005aeec8  push esi 
005aeec9  mov dword ptr [ecx + 0xc], edx 
005aeecc  call dword ptr [edi + 0x2b0] 
005aeed2  test eax, eax 
005aeed4  jge 0x5aeeec 
005aeed6  mov edi, dword ptr [0x5ea324] 
005aeedc  push 0x2b0 
005aeee1  push 0x40d7d4 
005aeee6  push esi 
005aeee7  push eax 
005aeee8  call edi 
005aeeea  jmp 0x5aeef2 
005aeeec  mov edi, dword ptr [0x5ea324] 
005aeef2  mov eax, dword ptr [0x5e05b0] 
005aeef7  test eax, eax 
005aeef9  jne 0x5aef0f 
005aeefb  mov ebx, dword ptr [0x5ea460] 
005aef01  push 0x5e05b0 
005aef06  push 0x40802c 
005aef0b  call ebx 
005aef0d  jmp 0x5aef15 
005aef0f  mov ebx, dword ptr [0x5ea460] 
005aef15  mov esi, dword ptr [0x5e05b0] 
005aef1b  mov eax, dword ptr [esi] 
005aef1d  push esi 
005aef1e  call dword ptr [eax + 0x2b4] 
005aef24  test eax, eax 
005aef26  jge 0x5aef36 
005aef28  push 0x2b4 
005aef2d  push 0x40d1d0 
005aef32  push esi 
005aef33  push eax 
005aef34  call edi 
005aef36  mov eax, dword ptr [0x5e0600] 
005aef3b  test eax, eax 
005aef3d  jne 0x5aef4b 
005aef3f  push 0x5e0600 
005aef44  push 0x40a204 
005aef49  call ebx 
005aef4b  mov esi, dword ptr [0x5e0600] 
005aef51  mov ecx, dword ptr [esi] 
005aef53  push esi 
005aef54  call dword ptr [ecx + 0x2b4] 
005aef5a  test eax, eax 
005aef5c  jge 0x5aef6c 
005aef5e  push 0x2b4 
005aef63  push 0x40dafc 
005aef68  push esi 
005aef69  push eax 
005aef6a  call edi 
005aef6c  mov eax, dword ptr [0x5e05c4] 
005aef71  test eax, eax 
005aef73  jne 0x5aef81 
005aef75  push 0x5e05c4 
005aef7a  push 0x4030dc 
005aef7f  call ebx 
005aef81  mov esi, dword ptr [0x5e05c4] 
005aef87  mov edx, dword ptr [esi] 
005aef89  push esi 
005aef8a  call dword ptr [edx + 0x2a0] 
005aef90  test eax, eax 
005aef92  jge 0x5aefa2 
005aef94  push 0x2a0 
005aef99  push 0x40d7d4 
005aef9e  push esi 
005aef9f  push eax 
005aefa0  call edi 
005aefa2  mov eax, dword ptr [0x5e0068] 
005aefa7  mov esi, dword ptr [0x5ea2b0] 
005aefad  push eax 
005aefae  push 0x411fe8 
005aefb3  push 0x410d70 
005aefb8  push 0x410d54 
005aefbd  call esi 
005aefbf  mov eax, dword ptr [0x5e0588] 
005aefc4  test eax, eax 
005aefc6  jne 0x5aefd9 
005aefc8  push 0x5e0588 
005aefcd  push 0x4090f8 
005aefd2  call ebx 
005aefd4  mov eax, dword ptr [0x5e0588] 
005aefd9  mov ecx, dword ptr [eax] 
005aefdb  push 0 
005aefdd  push 0x68030000 
005aefe2  push eax 
005aefe3  call dword ptr [ecx + 0x350] 
005aefe9  push eax 
005aefea  lea edx, [ebp - 0x40] 
005aefed  push edx 
005aefee  call dword ptr [0x5ea358] __vbaObjSet
005aeff4  push eax 
005aeff5  lea eax, [ebp - 0x50] 
005aeff8  push eax 
005aeff9  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005aefff  mov edi, dword ptr [0x5ea450] 
005af005  add esp, 0x10 
005af008  push eax 
005af009  call edi 
005af00b  mov ebx, dword ptr [0x5ea2b8] 
005af011  push eax 
005af012  call ebx 
005af014  mov edx, eax 
005af016  lea ecx, [ebp - 0x3c] 
005af019  call dword ptr [0x5ea4e8] __vbaStrMove
005af01f  push eax 
005af020  push 0x412000 
005af025  push 0x410d70 
005af02a  push 0x410d54 
005af02f  call esi 
005af031  lea ecx, [ebp - 0x3c] 
005af034  call dword ptr [0x5ea510] __vbaFreeStr
005af03a  lea ecx, [ebp - 0x40] 
005af03d  call dword ptr [0x5ea514] __vbaFreeObj
005af043  lea ecx, [ebp - 0x50] 
005af046  call dword ptr [0x5ea2d8] __vbaFreeVar
005af04c  mov eax, dword ptr [0x5e0588] 
005af051  test eax, eax 
005af053  jne 0x5af06a 
005af055  push 0x5e0588 
005af05a  push 0x4090f8 
005af05f  call dword ptr [0x5ea460] __vbaNew2
005af065  mov eax, dword ptr [0x5e0588] 
005af06a  mov ecx, dword ptr [eax] 
005af06c  push 0 
005af06e  push 0x68030000 
005af073  push eax 
005af074  call dword ptr [ecx + 0x354] 
005af07a  push eax 
005af07b  lea edx, [ebp - 0x40] 
005af07e  push edx 
005af07f  call dword ptr [0x5ea358] __vbaObjSet
005af085  push eax 
005af086  lea eax, [ebp - 0x50] 
005af089  push eax 
005af08a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005af090  add esp, 0x10 
005af093  push eax 
005af094  call edi 
005af096  push eax 
005af097  call ebx 
005af099  mov edx, eax 
005af09b  lea ecx, [ebp - 0x3c] 
005af09e  call dword ptr [0x5ea4e8] __vbaStrMove
005af0a4  push eax 
005af0a5  push 0x412014 
005af0aa  push 0x410d70 
005af0af  push 0x410d54 
005af0b4  call esi 
005af0b6  lea ecx, [ebp - 0x3c] 
005af0b9  call dword ptr [0x5ea510] __vbaFreeStr
005af0bf  mov ebx, dword ptr [0x5ea514] 
005af0c5  lea ecx, [ebp - 0x40] 
005af0c8  call ebx 
005af0ca  lea ecx, [ebp - 0x50] 
005af0cd  call dword ptr [0x5ea2d8] __vbaFreeVar
005af0d3  mov eax, dword ptr [0x5e0628] 
005af0d8  test eax, eax 
005af0da  jne 0x5af0f1 
005af0dc  push 0x5e0628 
005af0e1  push 0x402d6c 
005af0e6  call dword ptr [0x5ea460] __vbaNew2
005af0ec  mov eax, dword ptr [0x5e0628] 
005af0f1  mov ecx, dword ptr [eax] 
005af0f3  push 0 
005af0f5  push 8 
005af0f7  push eax 
005af0f8  call dword ptr [ecx + 0x2fc] 
005af0fe  mov edi, dword ptr [0x5ea358] 
005af104  push eax 
005af105  lea edx, [ebp - 0x40] 
005af108  push edx 
005af109  call edi 
005af10b  mov esi, dword ptr [0x5ea2e4] 
005af111  push eax 
005af112  call esi 
005af114  add esp, 0xc 
005af117  lea ecx, [ebp - 0x40] 
005af11a  call ebx 
005af11c  mov eax, dword ptr [0x5e0574] 
005af121  test eax, eax 
005af123  jne 0x5af13a 
005af125  push 0x5e0574 
005af12a  push 0x402f1c 
005af12f  call dword ptr [0x5ea460] __vbaNew2
005af135  mov eax, dword ptr [0x5e0574] 
005af13a  mov ecx, dword ptr [eax] 
005af13c  push 0 
005af13e  push 8 
005af140  push eax 
005af141  call dword ptr [ecx + 0x2fc] 
005af147  push eax 
005af148  lea edx, [ebp - 0x40] 
005af14b  push edx 
005af14c  call edi 
005af14e  push eax 
005af14f  call esi 
005af151  add esp, 0xc 
005af154  lea ecx, [ebp - 0x40] 
005af157  call ebx 
005af159  mov eax, dword ptr [0x5e136c] 
005af15e  test eax, eax 
005af160  mov edi, 2 
005af165  mov dword ptr [ebp - 0x78], 0xffffffff 
005af16c  mov dword ptr [ebp - 0x80], edi 
005af16f  mov dword ptr [ebp - 0x88], 0 
005af179  mov dword ptr [ebp - 0x90], edi 
005af17f  jne 0x5af191 
005af181  push 0x5e136c 
005af186  push 0x40c8e8 
005af18b  call dword ptr [0x5ea460] __vbaNew2
005af191  mov esi, dword ptr [0x5e136c] 
005af197  mov eax, dword ptr [esi] 
005af199  lea ecx, [ebp - 0x40] 
005af19c  push ecx 
005af19d  push esi 
005af19e  call dword ptr [eax + 0x28] 
005af1a1  test eax, eax 
005af1a3  jge 0x5af1b4 
005af1a5  push 0x28 
005af1a7  push 0x40c8d8 
005af1ac  push esi 
005af1ad  push eax 
005af1ae  call dword ptr [0x5ea324] __vbaHresultCheckObj
005af1b4  mov ecx, dword ptr [ebp - 0x40] 
005af1b7  lea edx, [ebp - 0x80] 
005af1ba  push edx 
005af1bb  lea eax, [ebp - 0x90] 
005af1c1  push eax 
005af1c2  push 0 
005af1c4  push 0x40e224 
005af1c9  push ecx 
005af1ca  lea edx, [ebp - 0x50] 
005af1cd  push edx 
005af1ce  mov dword ptr [ebp - 0x68], 1 
005af1d5  mov dword ptr [ebp - 0x70], edi 
005af1d8  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005af1de  add esp, 0x10 
005af1e1  push eax 
005af1e2  lea eax, [ebp - 0x70] 
005af1e5  push eax 
005af1e6  lea ecx, [ebp - 0x60] 
005af1e9  push ecx 
005af1ea  call dword ptr [0x5ea2a8] __vbaVarSub
005af1f0  push eax 
005af1f1  lea edx, [ebp - 0xb8] 
005af1f7  push edx 
005af1f8  lea eax, [ebp - 0xa8] 
005af1fe  push eax 
005af1ff  lea ecx, [ebp - 0x24] 
005af202  push ecx 
005af203  call dword ptr [0x5ea340] __vbaVarForInit
005af209  lea ecx, [ebp - 0x40] 
005af20c  mov esi, eax 
005af20e  call ebx 
005af210  lea ecx, [ebp - 0x50] 
005af213  call dword ptr [0x5ea2d8] __vbaFreeVar
005af219  test esi, esi 
005af21b  je 0x5af352 
005af221  mov eax, dword ptr [ebp - 0x24] 
005af224  test ah, 0x40 
005af227  je 0x5af22e 
005af229  lea esi, [ebp - 0x24] 
005af22c  jmp 0x5af23e 
005af22e  lea edx, [ebp - 0x24] 
005af231  mov dword ptr [ebp - 0x68], edx 
005af234  mov dword ptr [ebp - 0x70], 0x400c 
005af23b  lea esi, [ebp - 0x70] 
005af23e  mov eax, dword ptr [0x5e136c] 
005af243  test eax, eax 
005af245  jne 0x5af257 
005af247  push 0x5e136c 
005af24c  push 0x40c8e8 
005af251  call dword ptr [0x5ea460] __vbaNew2
005af257  mov edi, dword ptr [0x5e136c] 
005af25d  mov eax, dword ptr [edi] 
005af25f  lea ecx, [ebp - 0x40] 
005af262  push ecx 
005af263  push edi 
005af264  call dword ptr [eax + 0x28] 
005af267  test eax, eax 
005af269  jge 0x5af27a 
005af26b  push 0x28 
005af26d  push 0x40c8d8 
005af272  push edi 
005af273  push eax 
005af274  call dword ptr [0x5ea324] __vbaHresultCheckObj
005af27a  mov eax, dword ptr [esi] 
005af27c  mov ecx, dword ptr [esi + 4] 
005af27f  push 0x40c8f8 
005af284  sub esp, 0x10 
005af287  mov edx, esp 
005af289  mov dword ptr [edx], eax 
005af28b  mov eax, dword ptr [esi + 8] 
005af28e  mov dword ptr [edx + 4], ecx 
005af291  mov ecx, dword ptr [esi + 0xc] 
005af294  mov dword ptr [edx + 8], eax 
005af297  push 1 
005af299  mov dword ptr [edx + 0xc], ecx 
005af29c  mov edx, dword ptr [ebp - 0x40] 
005af29f  push 0 
005af2a1  push edx 
005af2a2  lea eax, [ebp - 0x50] 
005af2a5  push eax 
005af2a6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005af2ac  add esp, 0x20 
005af2af  push eax 
005af2b0  call dword ptr [0x5ea3d4] __vbaCastObjVar
005af2b6  push eax 
005af2b7  lea ecx, [ebp - 0x28] 
005af2ba  push ecx 
005af2bb  call dword ptr [0x5ea358] __vbaObjSet
005af2c1  lea ecx, [ebp - 0x40] 
005af2c4  call ebx 
005af2c6  lea ecx, [ebp - 0x50] 
005af2c9  call dword ptr [0x5ea2d8] __vbaFreeVar
005af2cf  mov eax, dword ptr [0x5e136c] 
005af2d4  test eax, eax 
005af2d6  jne 0x5af2e8 
005af2d8  push 0x5e136c 
005af2dd  push 0x40c8e8 
005af2e2  call dword ptr [0x5ea460] __vbaNew2
005af2e8  mov edx, dword ptr [ebp - 0x28] 
005af2eb  mov esi, dword ptr [0x5e136c] 
005af2f1  mov edi, dword ptr [esi] 
005af2f3  push edx 
005af2f4  lea eax, [ebp - 0x40] 
005af2f7  push eax 
005af2f8  call dword ptr [0x5ea364] __vbaObjSetAddref
005af2fe  push eax 
005af2ff  push esi 
005af300  call dword ptr [edi + 0x10] 
005af303  test eax, eax 
005af305  jge 0x5af316 
005af307  push 0x10 
005af309  push 0x40c8d8 
005af30e  push esi 
005af30f  push eax 
005af310  call dword ptr [0x5ea324] __vbaHresultCheckObj
005af316  lea ecx, [ebp - 0x40] 
005af319  call ebx 
005af31b  push 0x40c8f8 
005af320  push 0 
005af322  call dword ptr [0x5ea4ec] __vbaCastObj
005af328  push eax 
005af329  lea ecx, [ebp - 0x28] 
005af32c  push ecx 
005af32d  call dword ptr [0x5ea358] __vbaObjSet
005af333  lea edx, [ebp - 0xb8] 
005af339  push edx 
005af33a  lea eax, [ebp - 0xa8] 
005af340  push eax 
005af341  lea ecx, [ebp - 0x24] 
005af344  push ecx 
005af345  call dword ptr [0x5ea508] __vbaVarForNext
005af34b  mov esi, eax 
005af34d  jmp 0x5af219 
005af352  call 0x5b0530 
005af357  push 0x5af3bf 
005af35c  jmp 0x5af393 
005af35e  test byte ptr [ebp - 4], 4 
005af362  je 0x5af36d 
005af364  lea ecx, [ebp - 0x38] 
005af367  call dword ptr [0x5ea2d8] __vbaFreeVar
005af36d  lea ecx, [ebp - 0x3c] 
005af370  call dword ptr [0x5ea510] __vbaFreeStr
005af376  lea ecx, [ebp - 0x40] 
005af379  call dword ptr [0x5ea514] __vbaFreeObj
005af37f  lea edx, [ebp - 0x60] 
005af382  push edx 
005af383  lea eax, [ebp - 0x50] 
005af386  push eax 
005af387  push 2 
005af389  call dword ptr [0x5ea2f0] __vbaFreeVarList
005af38f  add esp, 0xc 
005af392  ret  
005af393  lea ecx, [ebp - 0xb8] 
005af399  push ecx 
005af39a  lea edx, [ebp - 0xa8] 
005af3a0  push edx 
005af3a1  push 2 
005af3a3  call dword ptr [0x5ea2f0] __vbaFreeVarList
005af3a9  add esp, 0xc 
005af3ac  lea ecx, [ebp - 0x24] 
005af3af  call dword ptr [0x5ea2d8] __vbaFreeVar
005af3b5  lea ecx, [ebp - 0x28] 
005af3b8  jmp dword ptr [0x5ea514] __vbaFreeObj
005af3be  ret  
005af3bf  mov eax, dword ptr [ebp + 8] 
005af3c2  mov edx, dword ptr [ebp - 0x38] 
005af3c5  mov ecx, eax 
005af3c7  mov dword ptr [ecx], edx 
005af3c9  mov edx, dword ptr [ebp - 0x34] 
005af3cc  mov dword ptr [ecx + 4], edx 
005af3cf  mov edx, dword ptr [ebp - 0x30] 
005af3d2  mov dword ptr [ecx + 8], edx 
005af3d5  mov edx, dword ptr [ebp - 0x2c] 
005af3d8  pop edi 
005af3d9  mov dword ptr [ecx + 0xc], edx 
005af3dc  mov ecx, dword ptr [ebp - 0x14] 
005af3df  pop esi 
005af3e0  mov dword ptr fs:[0], ecx 
005af3e7  pop ebx 
005af3e8  mov esp, ebp 
005af3ea  pop ebp 
005af3eb  ret 4 
005af3ee  nop  
005af3ef  nop  
