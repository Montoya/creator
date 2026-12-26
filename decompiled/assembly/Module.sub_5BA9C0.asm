005ba9c0  push ebp 
005ba9c1  mov ebp, esp 
005ba9c3  sub esp, 0xc 
005ba9c6  push 0x402376 
005ba9cb  mov eax, dword ptr fs:[0] 
005ba9d1  push eax 
005ba9d2  mov dword ptr fs:[0], esp 
005ba9d9  sub esp, 0xdc 
005ba9df  mov ecx, dword ptr [0x5e05b0] 
005ba9e5  xor eax, eax 
005ba9e7  cmp ecx, eax 
005ba9e9  push ebx 
005ba9ea  push esi 
005ba9eb  push edi 
005ba9ec  mov dword ptr [ebp - 0xc], esp 
005ba9ef  mov dword ptr [ebp - 8], 0x401f38 
005ba9f6  mov dword ptr [ebp - 0x24], eax 
005ba9f9  mov dword ptr [ebp - 0x34], eax 
005ba9fc  mov dword ptr [ebp - 0x44], eax 
005ba9ff  mov dword ptr [ebp - 0x48], eax 
005baa02  mov dword ptr [ebp - 0x4c], eax 
005baa05  mov dword ptr [ebp - 0x5c], eax 
005baa08  mov dword ptr [ebp - 0x6c], eax 
005baa0b  mov dword ptr [ebp - 0x7c], eax 
005baa0e  mov dword ptr [ebp - 0x8c], eax 
005baa14  mov dword ptr [ebp - 0x9c], eax 
005baa1a  mov dword ptr [ebp - 0xac], eax 
005baa20  mov dword ptr [ebp - 0xbc], eax 
005baa26  mov dword ptr [ebp - 0xcc], eax 
005baa2c  mov dword ptr [ebp - 0xe4], eax 
005baa32  jne 0x5baa4a 
005baa34  push 0x5e05b0 
005baa39  push 0x40802c 
005baa3e  call dword ptr [0x5ea460] __vbaNew2
005baa44  mov ecx, dword ptr [0x5e05b0] 
005baa4a  mov eax, dword ptr [ecx] 
005baa4c  push ecx 
005baa4d  call dword ptr [eax + 0x348] 
005baa53  push eax 
005baa54  lea ecx, [ebp - 0x4c] 
005baa57  push ecx 
005baa58  call dword ptr [0x5ea358] __vbaObjSet
005baa5e  lea edx, [ebp - 0x48] 
005baa61  push edx 
005baa62  mov edx, dword ptr [ebp + 0xc] 
005baa65  mov esi, eax 
005baa67  mov ebx, dword ptr [esi] 
005baa69  push 0x5e06e4 
005baa6e  lea ecx, [ebp - 0xac] 
005baa74  call dword ptr [0x5ea2d0] __vbaVarVargNofree
005baa7a  mov edi, dword ptr [0x5ea4b0] 
005baa80  push eax 
005baa81  lea eax, [ebp - 0x5c] 
005baa84  push eax 
005baa85  call edi 
005baa87  push eax 
005baa88  call dword ptr [0x5ea450] __vbaI2Var
005baa8e  push eax 
005baa8f  push esi 
005baa90  call dword ptr [ebx + 0xf8] 
005baa96  test eax, eax 
005baa98  jge 0x5baaac 
005baa9a  push 0xf8 
005baa9f  push 0x40f0ec 
005baaa4  push esi 
005baaa5  push eax 
005baaa6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005baaac  mov eax, dword ptr [ebp - 0x48] 
005baaaf  mov esi, 8 
005baab4  lea edx, [ebp - 0x6c] 
005baab7  mov ecx, 0x5e0670 
005baabc  mov dword ptr [ebp - 0x48], 0 
005baac3  mov dword ptr [ebp - 0x64], eax 
005baac6  mov dword ptr [ebp - 0x6c], esi 
005baac9  call dword ptr [0x5ea2cc] __vbaVarMove
005baacf  mov ebx, dword ptr [0x5ea514] 
005baad5  lea ecx, [ebp - 0x4c] 
005baad8  call ebx 
005baada  lea ecx, [ebp - 0x5c] 
005baadd  call dword ptr [0x5ea2d8] __vbaFreeVar
005baae3  mov edx, 0x5e014c 
005baae8  lea ecx, [ebp - 0xe4] 
005baaee  call dword ptr [0x5ea4d0] __vbaVarCopy
005baaf4  lea ecx, [ebp - 0xe4] 
005baafa  push ecx 
005baafb  lea edx, [ebp - 0xac] 
005bab01  push edx 
005bab02  mov dword ptr [ebp - 0xa4], 0x412348 
005bab0c  mov dword ptr [ebp - 0xac], 0x8008 
005bab16  call dword ptr [0x5ea3c0] __vbaVarTstEq
005bab1c  test ax, ax 
005bab1f  je 0x5bac1a 
005bab25  mov eax, dword ptr [0x5e0094] 
005bab2a  push 0x5e0670 
005bab2f  lea ecx, [ebp - 0x5c] 
005bab32  push ecx 
005bab33  mov dword ptr [ebp - 0xb4], eax 
005bab39  mov dword ptr [ebp - 0xbc], esi 
005bab3f  mov dword ptr [ebp - 0xa4], 3 
005bab49  mov dword ptr [ebp - 0xac], 2 
005bab53  call dword ptr [0x5ea328] __vbaLenVar
005bab59  push eax 
005bab5a  lea edx, [ebp - 0xac] 
005bab60  push edx 
005bab61  lea eax, [ebp - 0x6c] 
005bab64  push eax 
005bab65  call dword ptr [0x5ea2a8] __vbaVarSub
005bab6b  push eax 
005bab6c  call dword ptr [0x5ea4a0] __vbaI4Var
005bab72  push eax 
005bab73  push 0x5e0670 
005bab78  lea ecx, [ebp - 0x7c] 
005bab7b  push ecx 
005bab7c  call dword ptr [0x5ea4d8] rtcLeftCharVar
005bab82  lea edx, [ebp - 0xbc] 
005bab88  push edx 
005bab89  lea eax, [ebp - 0x7c] 
005bab8c  push eax 
005bab8d  lea ecx, [ebp - 0x8c] 
005bab93  push ecx 
005bab94  mov dword ptr [ebp - 0xc4], 0x40f0d8 
005bab9e  mov dword ptr [ebp - 0xcc], esi 
005baba4  call edi 
005baba6  push eax 
005baba7  lea edx, [ebp - 0xcc] 
005babad  push edx 
005babae  lea eax, [ebp - 0x9c] 
005babb4  push eax 
005babb5  call edi 
005babb7  mov edx, eax 
005babb9  lea ecx, [ebp - 0x24] 
005babbc  call dword ptr [0x5ea2cc] __vbaVarMove
005babc2  lea ecx, [ebp - 0x8c] 
005babc8  push ecx 
005babc9  lea edx, [ebp - 0x7c] 
005babcc  push edx 
005babcd  push 2 
005babcf  call dword ptr [0x5ea2f0] __vbaFreeVarList
005babd5  add esp, 0xc 
005babd8  lea eax, [ebp - 0x24] 
005babdb  push eax 
005babdc  mov dword ptr [ebp - 0xa4], 0x40e8c4 
005babe6  mov dword ptr [ebp - 0xac], esi 
005babec  mov dword ptr [ebp - 0xb4], 0x41235c 
005babf6  mov dword ptr [ebp - 0xbc], esi 
005babfc  call dword ptr [0x5ea4f0] __vbaStrVarCopy
005bac02  mov dword ptr [ebp - 0x54], eax 
005bac05  mov eax, dword ptr [0x5e0588] 
005bac0a  test eax, eax 
005bac0c  mov dword ptr [ebp - 0x5c], esi 
005bac0f  jne 0x5baf59 
005bac15  jmp 0x5baf44 
005bac1a  lea ecx, [ebp - 0xe4] 
005bac20  push ecx 
005bac21  lea edx, [ebp - 0xac] 
005bac27  push edx 
005bac28  mov dword ptr [ebp - 0xa4], 0x412374 
005bac32  mov dword ptr [ebp - 0xac], 0x8008 
005bac3c  call dword ptr [0x5ea3c0] __vbaVarTstEq
005bac42  test ax, ax 
005bac45  je 0x5bae27 
005bac4b  mov eax, dword ptr [0x5e0098] 
005bac50  push 0x5e0670 
005bac55  lea ecx, [ebp - 0x5c] 
005bac58  push ecx 
005bac59  mov dword ptr [ebp - 0xb4], eax 
005bac5f  mov dword ptr [ebp - 0xbc], esi 
005bac65  mov dword ptr [ebp - 0xa4], 3 
005bac6f  mov dword ptr [ebp - 0xac], 2 
005bac79  call dword ptr [0x5ea328] __vbaLenVar
005bac7f  push eax 
005bac80  lea edx, [ebp - 0xac] 
005bac86  push edx 
005bac87  lea eax, [ebp - 0x6c] 
005bac8a  push eax 
005bac8b  call dword ptr [0x5ea2a8] __vbaVarSub
005bac91  push eax 
005bac92  call dword ptr [0x5ea4a0] __vbaI4Var
005bac98  push eax 
005bac99  push 0x5e0670 
005bac9e  lea ecx, [ebp - 0x7c] 
005baca1  push ecx 
005baca2  call dword ptr [0x5ea4d8] rtcLeftCharVar
005baca8  lea edx, [ebp - 0xbc] 
005bacae  push edx 
005bacaf  lea eax, [ebp - 0x7c] 
005bacb2  push eax 
005bacb3  lea ecx, [ebp - 0x8c] 
005bacb9  push ecx 
005bacba  mov dword ptr [ebp - 0xc4], 0x40f0d8 
005bacc4  mov dword ptr [ebp - 0xcc], esi 
005bacca  call edi 
005baccc  push eax 
005baccd  lea edx, [ebp - 0xcc] 
005bacd3  push edx 
005bacd4  lea eax, [ebp - 0x9c] 
005bacda  push eax 
005bacdb  call edi 
005bacdd  mov edx, eax 
005bacdf  lea ecx, [ebp - 0x24] 
005bace2  call dword ptr [0x5ea2cc] __vbaVarMove
005bace8  lea ecx, [ebp - 0x8c] 
005bacee  push ecx 
005bacef  lea edx, [ebp - 0x7c] 
005bacf2  push edx 
005bacf3  push 2 
005bacf5  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bacfb  add esp, 0xc 
005bacfe  lea eax, [ebp - 0x24] 
005bad01  push eax 
005bad02  mov dword ptr [ebp - 0xa4], 0x40e8c4 
005bad0c  mov dword ptr [ebp - 0xac], esi 
005bad12  mov dword ptr [ebp - 0xb4], 0x41235c 
005bad1c  mov dword ptr [ebp - 0xbc], esi 
005bad22  call dword ptr [0x5ea4f0] __vbaStrVarCopy
005bad28  mov dword ptr [ebp - 0x54], eax 
005bad2b  mov eax, dword ptr [0x5e0588] 
005bad30  test eax, eax 
005bad32  mov dword ptr [ebp - 0x5c], esi 
005bad35  jne 0x5baf59 
005bad3b  push 0x5e0588 
005bad40  push 0x4090f8 
005bad45  call dword ptr [0x5ea460] __vbaNew2
005bad4b  mov edx, dword ptr [ebp - 0xac] 
005bad51  sub esp, 0x10 
005bad54  mov ecx, esp 
005bad56  mov dword ptr [ecx], edx 
005bad58  mov edx, dword ptr [ebp - 0xa8] 
005bad5e  mov dword ptr [ecx + 4], edx 
005bad61  mov edx, dword ptr [ebp - 0xa4] 
005bad67  mov dword ptr [ecx + 8], edx 
005bad6a  mov edx, dword ptr [ebp - 0xa0] 
005bad70  mov dword ptr [ecx + 0xc], edx 
005bad73  mov edx, dword ptr [ebp - 0xbc] 
005bad79  mov eax, dword ptr [0x5e0588] 
005bad7e  sub esp, 0x10 
005bad81  mov ecx, esp 
005bad83  mov dword ptr [ecx], edx 
005bad85  mov edx, dword ptr [ebp - 0xb8] 
005bad8b  mov dword ptr [ecx + 4], edx 
005bad8e  mov edx, dword ptr [ebp - 0xb4] 
005bad94  mov dword ptr [ecx + 8], edx 
005bad97  mov edx, dword ptr [ebp - 0xb0] 
005bad9d  mov dword ptr [ecx + 0xc], edx 
005bada0  mov edx, dword ptr [ebp - 0x5c] 
005bada3  sub esp, 0x10 
005bada6  mov ecx, esp 
005bada8  mov dword ptr [ecx], edx 
005badaa  mov edx, dword ptr [ebp - 0x58] 
005badad  mov dword ptr [ecx + 4], edx 
005badb0  mov edx, dword ptr [ebp - 0x54] 
005badb3  mov dword ptr [ecx + 8], edx 
005badb6  mov edx, dword ptr [ebp - 0x50] 
005badb9  push 3 
005badbb  push 0x21 
005badbd  mov dword ptr [ecx + 0xc], edx 
005badc0  mov ecx, dword ptr [eax] 
005badc2  push eax 
005badc3  call dword ptr [ecx + 0x34c] 
005badc9  mov edi, dword ptr [0x5ea358] 
005badcf  push eax 
005badd0  lea edx, [ebp - 0x4c] 
005badd3  push edx 
005badd4  call edi 
005badd6  mov esi, dword ptr [0x5ea2e4] 
005baddc  push eax 
005baddd  call esi 
005baddf  add esp, 0x3c 
005bade2  lea ecx, [ebp - 0x4c] 
005bade5  call ebx 
005bade7  lea ecx, [ebp - 0x5c] 
005badea  call dword ptr [0x5ea2d8] __vbaFreeVar
005badf0  mov eax, 2 
005badf5  mov dword ptr [ebp - 0xac], eax 
005badfb  mov dword ptr [ebp - 0xbc], eax 
005bae01  mov eax, dword ptr [0x5e0588] 
005bae06  test eax, eax 
005bae08  mov dword ptr [ebp - 0xa4], 0xf 
005bae12  mov dword ptr [ebp - 0xb4], 1 
005bae1c  jne 0x5bc153 
005bae22  jmp 0x5bc13e 
005bae27  lea ecx, [ebp - 0xe4] 
005bae2d  push ecx 
005bae2e  lea edx, [ebp - 0xac] 
005bae34  push edx 
005bae35  mov dword ptr [ebp - 0xa4], 0x412394 
005bae3f  mov dword ptr [ebp - 0xac], 0x8008 
005bae49  call dword ptr [0x5ea3c0] __vbaVarTstEq
005bae4f  test ax, ax 
005bae52  je 0x5bb030 
005bae58  mov eax, dword ptr [0x5e009c] 
005bae5d  push 0x5e0670 
005bae62  lea ecx, [ebp - 0x5c] 
005bae65  push ecx 
005bae66  mov dword ptr [ebp - 0xb4], eax 
005bae6c  mov dword ptr [ebp - 0xbc], esi 
005bae72  mov dword ptr [ebp - 0xa4], 3 
005bae7c  mov dword ptr [ebp - 0xac], 2 
005bae86  call dword ptr [0x5ea328] __vbaLenVar
005bae8c  push eax 
005bae8d  lea edx, [ebp - 0xac] 
005bae93  push edx 
005bae94  lea eax, [ebp - 0x6c] 
005bae97  push eax 
005bae98  call dword ptr [0x5ea2a8] __vbaVarSub
005bae9e  push eax 
005bae9f  call dword ptr [0x5ea4a0] __vbaI4Var
005baea5  push eax 
005baea6  push 0x5e0670 
005baeab  lea ecx, [ebp - 0x7c] 
005baeae  push ecx 
005baeaf  call dword ptr [0x5ea4d8] rtcLeftCharVar
005baeb5  lea edx, [ebp - 0xbc] 
005baebb  push edx 
005baebc  lea eax, [ebp - 0x7c] 
005baebf  push eax 
005baec0  lea ecx, [ebp - 0x8c] 
005baec6  push ecx 
005baec7  mov dword ptr [ebp - 0xc4], 0x40f0d8 
005baed1  mov dword ptr [ebp - 0xcc], esi 
005baed7  call edi 
005baed9  push eax 
005baeda  lea edx, [ebp - 0xcc] 
005baee0  push edx 
005baee1  lea eax, [ebp - 0x9c] 
005baee7  push eax 
005baee8  call edi 
005baeea  mov edx, eax 
005baeec  lea ecx, [ebp - 0x24] 
005baeef  call dword ptr [0x5ea2cc] __vbaVarMove
005baef5  lea ecx, [ebp - 0x8c] 
005baefb  push ecx 
005baefc  lea edx, [ebp - 0x7c] 
005baeff  push edx 
005baf00  push 2 
005baf02  call dword ptr [0x5ea2f0] __vbaFreeVarList
005baf08  add esp, 0xc 
005baf0b  lea eax, [ebp - 0x24] 
005baf0e  push eax 
005baf0f  mov dword ptr [ebp - 0xa4], 0x40e8c4 
005baf19  mov dword ptr [ebp - 0xac], esi 
005baf1f  mov dword ptr [ebp - 0xb4], 0x41235c 
005baf29  mov dword ptr [ebp - 0xbc], esi 
005baf2f  call dword ptr [0x5ea4f0] __vbaStrVarCopy
005baf35  mov dword ptr [ebp - 0x54], eax 
005baf38  mov eax, dword ptr [0x5e0588] 
005baf3d  test eax, eax 
005baf3f  mov dword ptr [ebp - 0x5c], esi 
005baf42  jne 0x5baf59 
005baf44  push 0x5e0588 
005baf49  push 0x4090f8 
005baf4e  call dword ptr [0x5ea460] __vbaNew2
005baf54  mov eax, dword ptr [0x5e0588] 
005baf59  mov edx, dword ptr [ebp - 0xac] 
005baf5f  sub esp, 0x10 
005baf62  mov ecx, esp 
005baf64  mov dword ptr [ecx], edx 
005baf66  mov edx, dword ptr [ebp - 0xa8] 
005baf6c  mov dword ptr [ecx + 4], edx 
005baf6f  mov edx, dword ptr [ebp - 0xa4] 
005baf75  mov dword ptr [ecx + 8], edx 
005baf78  mov edx, dword ptr [ebp - 0xa0] 
005baf7e  mov dword ptr [ecx + 0xc], edx 
005baf81  mov edx, dword ptr [ebp - 0xbc] 
005baf87  sub esp, 0x10 
005baf8a  mov ecx, esp 
005baf8c  mov dword ptr [ecx], edx 
005baf8e  mov edx, dword ptr [ebp - 0xb8] 
005baf94  mov dword ptr [ecx + 4], edx 
005baf97  mov edx, dword ptr [ebp - 0xb4] 
005baf9d  mov dword ptr [ecx + 8], edx 
005bafa0  mov edx, dword ptr [ebp - 0xb0] 
005bafa6  mov dword ptr [ecx + 0xc], edx 
005bafa9  mov edx, dword ptr [ebp - 0x5c] 
005bafac  sub esp, 0x10 
005bafaf  mov ecx, esp 
005bafb1  mov dword ptr [ecx], edx 
005bafb3  mov edx, dword ptr [ebp - 0x58] 
005bafb6  mov dword ptr [ecx + 4], edx 
005bafb9  mov edx, dword ptr [ebp - 0x54] 
005bafbc  mov dword ptr [ecx + 8], edx 
005bafbf  mov edx, dword ptr [ebp - 0x50] 
005bafc2  push 3 
005bafc4  push 0x21 
005bafc6  mov dword ptr [ecx + 0xc], edx 
005bafc9  mov ecx, dword ptr [eax] 
005bafcb  push eax 
005bafcc  call dword ptr [ecx + 0x34c] 
005bafd2  mov edi, dword ptr [0x5ea358] 
005bafd8  push eax 
005bafd9  lea edx, [ebp - 0x4c] 
005bafdc  push edx 
005bafdd  call edi 
005bafdf  mov esi, dword ptr [0x5ea2e4] 
005bafe5  push eax 
005bafe6  call esi 
005bafe8  add esp, 0x3c 
005bafeb  lea ecx, [ebp - 0x4c] 
005bafee  call ebx 
005baff0  lea ecx, [ebp - 0x5c] 
005baff3  call dword ptr [0x5ea2d8] __vbaFreeVar
005baff9  mov eax, 2 
005baffe  mov dword ptr [ebp - 0xac], eax 
005bb004  mov dword ptr [ebp - 0xbc], eax 
005bb00a  mov eax, dword ptr [0x5e0588] 
005bb00f  test eax, eax 
005bb011  mov dword ptr [ebp - 0xa4], 0xf 
005bb01b  mov dword ptr [ebp - 0xb4], 1 
005bb025  jne 0x5bc153 
005bb02b  jmp 0x5bc13e 
005bb030  lea ecx, [ebp - 0xe4] 
005bb036  push ecx 
005bb037  lea edx, [ebp - 0xac] 
005bb03d  push edx 
005bb03e  mov dword ptr [ebp - 0xa4], 0x4120d4 
005bb048  mov dword ptr [ebp - 0xac], 0x8008 
005bb052  call dword ptr [0x5ea3c0] __vbaVarTstEq
005bb058  test ax, ax 
005bb05b  je 0x5bb25e 
005bb061  mov edx, 0x41019c 
005bb066  lea ecx, [ebp - 0x48] 
005bb069  call dword ptr [0x5ea474] __vbaStrCopy
005bb06f  lea eax, [ebp - 0x48] 
005bb072  push eax 
005bb073  call 0x5b50f0 
005bb078  lea ecx, [ebp - 0x48] 
005bb07b  call dword ptr [0x5ea510] __vbaFreeStr
005bb081  mov ecx, dword ptr [0x5e0090] 
005bb087  push 0x5e0670 
005bb08c  lea edx, [ebp - 0x5c] 
005bb08f  push edx 
005bb090  mov dword ptr [ebp - 0xb4], ecx 
005bb096  mov dword ptr [ebp - 0xbc], esi 
005bb09c  mov dword ptr [ebp - 0xa4], 3 
005bb0a6  mov dword ptr [ebp - 0xac], 2 
005bb0b0  call dword ptr [0x5ea328] __vbaLenVar
005bb0b6  push eax 
005bb0b7  lea eax, [ebp - 0xac] 
005bb0bd  push eax 
005bb0be  lea ecx, [ebp - 0x6c] 
005bb0c1  push ecx 
005bb0c2  call dword ptr [0x5ea2a8] __vbaVarSub
005bb0c8  push eax 
005bb0c9  call dword ptr [0x5ea4a0] __vbaI4Var
005bb0cf  push eax 
005bb0d0  push 0x5e0670 
005bb0d5  lea edx, [ebp - 0x7c] 
005bb0d8  push edx 
005bb0d9  call dword ptr [0x5ea4d8] rtcLeftCharVar
005bb0df  lea eax, [ebp - 0xbc] 
005bb0e5  push eax 
005bb0e6  lea ecx, [ebp - 0x7c] 
005bb0e9  push ecx 
005bb0ea  lea edx, [ebp - 0x8c] 
005bb0f0  push edx 
005bb0f1  mov dword ptr [ebp - 0xc4], 0x40f0d8 
005bb0fb  mov dword ptr [ebp - 0xcc], esi 
005bb101  call edi 
005bb103  push eax 
005bb104  lea eax, [ebp - 0xcc] 
005bb10a  push eax 
005bb10b  lea ecx, [ebp - 0x9c] 
005bb111  push ecx 
005bb112  call edi 
005bb114  mov edx, eax 
005bb116  lea ecx, [ebp - 0x24] 
005bb119  call dword ptr [0x5ea2cc] __vbaVarMove
005bb11f  lea edx, [ebp - 0x8c] 
005bb125  push edx 
005bb126  lea eax, [ebp - 0x7c] 
005bb129  push eax 
005bb12a  push 2 
005bb12c  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bb132  add esp, 0xc 
005bb135  lea ecx, [ebp - 0x24] 
005bb138  push ecx 
005bb139  mov dword ptr [ebp - 0xa4], 0x40e8c4 
005bb143  mov dword ptr [ebp - 0xac], esi 
005bb149  mov dword ptr [ebp - 0xb4], 0x41235c 
005bb153  mov dword ptr [ebp - 0xbc], esi 
005bb159  call dword ptr [0x5ea4f0] __vbaStrVarCopy
005bb15f  mov dword ptr [ebp - 0x54], eax 
005bb162  mov eax, dword ptr [0x5e0588] 
005bb167  test eax, eax 
005bb169  mov dword ptr [ebp - 0x5c], esi 
005bb16c  jne 0x5bb3b1 
005bb172  push 0x5e0588 
005bb177  push 0x4090f8 
005bb17c  call dword ptr [0x5ea460] __vbaNew2
005bb182  mov ecx, dword ptr [ebp - 0xac] 
005bb188  sub esp, 0x10 
005bb18b  mov edx, esp 
005bb18d  mov dword ptr [edx], ecx 
005bb18f  mov ecx, dword ptr [ebp - 0xa8] 
005bb195  mov dword ptr [edx + 4], ecx 
005bb198  mov ecx, dword ptr [ebp - 0xa4] 
005bb19e  mov dword ptr [edx + 8], ecx 
005bb1a1  mov ecx, dword ptr [ebp - 0xa0] 
005bb1a7  mov dword ptr [edx + 0xc], ecx 
005bb1aa  mov ecx, dword ptr [ebp - 0xbc] 
005bb1b0  mov eax, dword ptr [0x5e0588] 
005bb1b5  sub esp, 0x10 
005bb1b8  mov edx, esp 
005bb1ba  mov dword ptr [edx], ecx 
005bb1bc  mov ecx, dword ptr [ebp - 0xb8] 
005bb1c2  mov dword ptr [edx + 4], ecx 
005bb1c5  mov ecx, dword ptr [ebp - 0xb4] 
005bb1cb  mov dword ptr [edx + 8], ecx 
005bb1ce  mov ecx, dword ptr [ebp - 0xb0] 
005bb1d4  mov dword ptr [edx + 0xc], ecx 
005bb1d7  mov ecx, dword ptr [ebp - 0x5c] 
005bb1da  sub esp, 0x10 
005bb1dd  mov edx, esp 
005bb1df  mov dword ptr [edx], ecx 
005bb1e1  mov ecx, dword ptr [ebp - 0x58] 
005bb1e4  mov dword ptr [edx + 4], ecx 
005bb1e7  mov ecx, dword ptr [ebp - 0x54] 
005bb1ea  mov dword ptr [edx + 8], ecx 
005bb1ed  mov ecx, dword ptr [ebp - 0x50] 
005bb1f0  push 3 
005bb1f2  push 0x21 
005bb1f4  mov dword ptr [edx + 0xc], ecx 
005bb1f7  mov edx, dword ptr [eax] 
005bb1f9  push eax 
005bb1fa  call dword ptr [edx + 0x34c] 
005bb200  mov edi, dword ptr [0x5ea358] 
005bb206  push eax 
005bb207  lea eax, [ebp - 0x4c] 
005bb20a  push eax 
005bb20b  call edi 
005bb20d  mov esi, dword ptr [0x5ea2e4] 
005bb213  push eax 
005bb214  call esi 
005bb216  add esp, 0x3c 
005bb219  lea ecx, [ebp - 0x4c] 
005bb21c  call ebx 
005bb21e  lea ecx, [ebp - 0x5c] 
005bb221  call dword ptr [0x5ea2d8] __vbaFreeVar
005bb227  mov eax, 2 
005bb22c  mov dword ptr [ebp - 0xac], eax 
005bb232  mov dword ptr [ebp - 0xbc], eax 
005bb238  mov eax, dword ptr [0x5e0588] 
005bb23d  test eax, eax 
005bb23f  mov dword ptr [ebp - 0xa4], 0xf 
005bb249  mov dword ptr [ebp - 0xb4], 1 
005bb253  jne 0x5bc153 
005bb259  jmp 0x5bc13e 
005bb25e  lea ecx, [ebp - 0xe4] 
005bb264  push ecx 
005bb265  lea edx, [ebp - 0xac] 
005bb26b  push edx 
005bb26c  mov dword ptr [ebp - 0xa4], 0x41206c 
005bb276  mov dword ptr [ebp - 0xac], 0x8008 
005bb280  call dword ptr [0x5ea3c0] __vbaVarTstEq
005bb286  test ax, ax 
005bb289  je 0x5bb488 
005bb28f  mov edx, 0x41019c 
005bb294  lea ecx, [ebp - 0x48] 
005bb297  call dword ptr [0x5ea474] __vbaStrCopy
005bb29d  lea eax, [ebp - 0x48] 
005bb2a0  push eax 
005bb2a1  call 0x5b50f0 
005bb2a6  lea ecx, [ebp - 0x48] 
005bb2a9  call dword ptr [0x5ea510] __vbaFreeStr
005bb2af  mov ecx, dword ptr [0x5e00a8] 
005bb2b5  push 0x5e0670 
005bb2ba  lea edx, [ebp - 0x5c] 
005bb2bd  push edx 
005bb2be  mov dword ptr [ebp - 0xb4], ecx 
005bb2c4  mov dword ptr [ebp - 0xbc], esi 
005bb2ca  mov dword ptr [ebp - 0xa4], 3 
005bb2d4  mov dword ptr [ebp - 0xac], 2 
005bb2de  call dword ptr [0x5ea328] __vbaLenVar
005bb2e4  push eax 
005bb2e5  lea eax, [ebp - 0xac] 
005bb2eb  push eax 
005bb2ec  lea ecx, [ebp - 0x6c] 
005bb2ef  push ecx 
005bb2f0  call dword ptr [0x5ea2a8] __vbaVarSub
005bb2f6  push eax 
005bb2f7  call dword ptr [0x5ea4a0] __vbaI4Var
005bb2fd  push eax 
005bb2fe  push 0x5e0670 
005bb303  lea edx, [ebp - 0x7c] 
005bb306  push edx 
005bb307  call dword ptr [0x5ea4d8] rtcLeftCharVar
005bb30d  lea eax, [ebp - 0xbc] 
005bb313  push eax 
005bb314  lea ecx, [ebp - 0x7c] 
005bb317  push ecx 
005bb318  lea edx, [ebp - 0x8c] 
005bb31e  push edx 
005bb31f  mov dword ptr [ebp - 0xc4], 0x40f0d8 
005bb329  mov dword ptr [ebp - 0xcc], esi 
005bb32f  call edi 
005bb331  push eax 
005bb332  lea eax, [ebp - 0xcc] 
005bb338  push eax 
005bb339  lea ecx, [ebp - 0x9c] 
005bb33f  push ecx 
005bb340  call edi 
005bb342  mov edx, eax 
005bb344  lea ecx, [ebp - 0x24] 
005bb347  call dword ptr [0x5ea2cc] __vbaVarMove
005bb34d  lea edx, [ebp - 0x8c] 
005bb353  push edx 
005bb354  lea eax, [ebp - 0x7c] 
005bb357  push eax 
005bb358  push 2 
005bb35a  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bb360  add esp, 0xc 
005bb363  lea ecx, [ebp - 0x24] 
005bb366  push ecx 
005bb367  mov dword ptr [ebp - 0xa4], 0x40e8c4 
005bb371  mov dword ptr [ebp - 0xac], esi 
005bb377  mov dword ptr [ebp - 0xb4], 0x41235c 
005bb381  mov dword ptr [ebp - 0xbc], esi 
005bb387  call dword ptr [0x5ea4f0] __vbaStrVarCopy
005bb38d  mov dword ptr [ebp - 0x54], eax 
005bb390  mov eax, dword ptr [0x5e0588] 
005bb395  test eax, eax 
005bb397  mov dword ptr [ebp - 0x5c], esi 
005bb39a  jne 0x5bb3b1 
005bb39c  push 0x5e0588 
005bb3a1  push 0x4090f8 
005bb3a6  call dword ptr [0x5ea460] __vbaNew2
005bb3ac  mov eax, dword ptr [0x5e0588] 
005bb3b1  mov ecx, dword ptr [ebp - 0xac] 
005bb3b7  sub esp, 0x10 
005bb3ba  mov edx, esp 
005bb3bc  mov dword ptr [edx], ecx 
005bb3be  mov ecx, dword ptr [ebp - 0xa8] 
005bb3c4  mov dword ptr [edx + 4], ecx 
005bb3c7  mov ecx, dword ptr [ebp - 0xa4] 
005bb3cd  mov dword ptr [edx + 8], ecx 
005bb3d0  mov ecx, dword ptr [ebp - 0xa0] 
005bb3d6  mov dword ptr [edx + 0xc], ecx 
005bb3d9  mov ecx, dword ptr [ebp - 0xbc] 
005bb3df  sub esp, 0x10 
005bb3e2  mov edx, esp 
005bb3e4  mov dword ptr [edx], ecx 
005bb3e6  mov ecx, dword ptr [ebp - 0xb8] 
005bb3ec  mov dword ptr [edx + 4], ecx 
005bb3ef  mov ecx, dword ptr [ebp - 0xb4] 
005bb3f5  mov dword ptr [edx + 8], ecx 
005bb3f8  mov ecx, dword ptr [ebp - 0xb0] 
005bb3fe  mov dword ptr [edx + 0xc], ecx 
005bb401  mov ecx, dword ptr [ebp - 0x5c] 
005bb404  sub esp, 0x10 
005bb407  mov edx, esp 
005bb409  mov dword ptr [edx], ecx 
005bb40b  mov ecx, dword ptr [ebp - 0x58] 
005bb40e  mov dword ptr [edx + 4], ecx 
005bb411  mov ecx, dword ptr [ebp - 0x54] 
005bb414  mov dword ptr [edx + 8], ecx 
005bb417  mov ecx, dword ptr [ebp - 0x50] 
005bb41a  push 3 
005bb41c  push 0x21 
005bb41e  mov dword ptr [edx + 0xc], ecx 
005bb421  mov edx, dword ptr [eax] 
005bb423  push eax 
005bb424  call dword ptr [edx + 0x34c] 
005bb42a  mov edi, dword ptr [0x5ea358] 
005bb430  push eax 
005bb431  lea eax, [ebp - 0x4c] 
005bb434  push eax 
005bb435  call edi 
005bb437  mov esi, dword ptr [0x5ea2e4] 
005bb43d  push eax 
005bb43e  call esi 
005bb440  add esp, 0x3c 
005bb443  lea ecx, [ebp - 0x4c] 
005bb446  call ebx 
005bb448  lea ecx, [ebp - 0x5c] 
005bb44b  call dword ptr [0x5ea2d8] __vbaFreeVar
005bb451  mov eax, 2 
005bb456  mov dword ptr [ebp - 0xac], eax 
005bb45c  mov dword ptr [ebp - 0xbc], eax 
005bb462  mov eax, dword ptr [0x5e0588] 
005bb467  test eax, eax 
005bb469  mov dword ptr [ebp - 0xa4], 0xf 
005bb473  mov dword ptr [ebp - 0xb4], 1 
005bb47d  jne 0x5bc153 
005bb483  jmp 0x5bc13e 
005bb488  lea ecx, [ebp - 0xe4] 
005bb48e  push ecx 
005bb48f  lea edx, [ebp - 0xac] 
005bb495  push edx 
005bb496  mov dword ptr [ebp - 0xa4], 0x4108c4 
005bb4a0  mov dword ptr [ebp - 0xac], 0x8008 
005bb4aa  call dword ptr [0x5ea3c0] __vbaVarTstEq
005bb4b0  test ax, ax 
005bb4b3  je 0x5bb767 
005bb4b9  mov edx, 0x41019c 
005bb4be  lea ecx, [ebp - 0x48] 
005bb4c1  call dword ptr [0x5ea474] __vbaStrCopy
005bb4c7  lea eax, [ebp - 0x48] 
005bb4ca  push eax 
005bb4cb  call 0x5b50f0 
005bb4d0  lea ecx, [ebp - 0x48] 
005bb4d3  call dword ptr [0x5ea510] __vbaFreeStr
005bb4d9  mov ecx, dword ptr [0x5e008c] 
005bb4df  push 0x5e0670 
005bb4e4  lea edx, [ebp - 0x5c] 
005bb4e7  push edx 
005bb4e8  mov dword ptr [ebp - 0xb4], ecx 
005bb4ee  mov dword ptr [ebp - 0xbc], esi 
005bb4f4  mov dword ptr [ebp - 0xa4], 3 
005bb4fe  mov dword ptr [ebp - 0xac], 2 
005bb508  call dword ptr [0x5ea328] __vbaLenVar
005bb50e  push eax 
005bb50f  lea eax, [ebp - 0xac] 
005bb515  push eax 
005bb516  lea ecx, [ebp - 0x6c] 
005bb519  push ecx 
005bb51a  call dword ptr [0x5ea2a8] __vbaVarSub
005bb520  push eax 
005bb521  call dword ptr [0x5ea4a0] __vbaI4Var
005bb527  push eax 
005bb528  push 0x5e0670 
005bb52d  lea edx, [ebp - 0x7c] 
005bb530  push edx 
005bb531  call dword ptr [0x5ea4d8] rtcLeftCharVar
005bb537  lea eax, [ebp - 0xbc] 
005bb53d  push eax 
005bb53e  lea ecx, [ebp - 0x7c] 
005bb541  push ecx 
005bb542  lea edx, [ebp - 0x8c] 
005bb548  push edx 
005bb549  mov dword ptr [ebp - 0xc4], 0x40f0d8 
005bb553  mov dword ptr [ebp - 0xcc], esi 
005bb559  call edi 
005bb55b  push eax 
005bb55c  lea eax, [ebp - 0xcc] 
005bb562  push eax 
005bb563  lea ecx, [ebp - 0x9c] 
005bb569  push ecx 
005bb56a  call edi 
005bb56c  mov edx, eax 
005bb56e  lea ecx, [ebp - 0x24] 
005bb571  call dword ptr [0x5ea2cc] __vbaVarMove
005bb577  lea edx, [ebp - 0x8c] 
005bb57d  push edx 
005bb57e  lea eax, [ebp - 0x7c] 
005bb581  push eax 
005bb582  push 2 
005bb584  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bb58a  add esp, 0xc 
005bb58d  lea ecx, [ebp - 0x24] 
005bb590  push ecx 
005bb591  mov dword ptr [ebp - 0xa4], 0x40e8c4 
005bb59b  mov dword ptr [ebp - 0xac], esi 
005bb5a1  mov dword ptr [ebp - 0xb4], 0x411d4c 
005bb5ab  mov dword ptr [ebp - 0xbc], esi 
005bb5b1  call dword ptr [0x5ea4f0] __vbaStrVarCopy
005bb5b7  mov dword ptr [ebp - 0x54], eax 
005bb5ba  mov eax, dword ptr [0x5e0588] 
005bb5bf  test eax, eax 
005bb5c1  mov dword ptr [ebp - 0x5c], esi 
005bb5c4  jne 0x5bb5db 
005bb5c6  push 0x5e0588 
005bb5cb  push 0x4090f8 
005bb5d0  call dword ptr [0x5ea460] __vbaNew2
005bb5d6  mov eax, dword ptr [0x5e0588] 
005bb5db  mov ecx, dword ptr [ebp - 0xac] 
005bb5e1  sub esp, 0x10 
005bb5e4  mov edx, esp 
005bb5e6  mov dword ptr [edx], ecx 
005bb5e8  mov ecx, dword ptr [ebp - 0xa8] 
005bb5ee  mov dword ptr [edx + 4], ecx 
005bb5f1  mov ecx, dword ptr [ebp - 0xa4] 
005bb5f7  mov dword ptr [edx + 8], ecx 
005bb5fa  mov ecx, dword ptr [ebp - 0xa0] 
005bb600  mov dword ptr [edx + 0xc], ecx 
005bb603  mov ecx, dword ptr [ebp - 0xbc] 
005bb609  sub esp, 0x10 
005bb60c  mov edx, esp 
005bb60e  mov dword ptr [edx], ecx 
005bb610  mov ecx, dword ptr [ebp - 0xb8] 
005bb616  mov dword ptr [edx + 4], ecx 
005bb619  mov ecx, dword ptr [ebp - 0xb4] 
005bb61f  mov dword ptr [edx + 8], ecx 
005bb622  mov ecx, dword ptr [ebp - 0xb0] 
005bb628  mov dword ptr [edx + 0xc], ecx 
005bb62b  mov ecx, dword ptr [ebp - 0x5c] 
005bb62e  sub esp, 0x10 
005bb631  mov edx, esp 
005bb633  mov dword ptr [edx], ecx 
005bb635  mov ecx, dword ptr [ebp - 0x58] 
005bb638  mov dword ptr [edx + 4], ecx 
005bb63b  mov ecx, dword ptr [ebp - 0x54] 
005bb63e  mov dword ptr [edx + 8], ecx 
005bb641  mov ecx, dword ptr [ebp - 0x50] 
005bb644  push 3 
005bb646  push 0x21 
005bb648  mov dword ptr [edx + 0xc], ecx 
005bb64b  mov edx, dword ptr [eax] 
005bb64d  push eax 
005bb64e  call dword ptr [edx + 0x34c] 
005bb654  mov edi, dword ptr [0x5ea358] 
005bb65a  push eax 
005bb65b  lea eax, [ebp - 0x4c] 
005bb65e  push eax 
005bb65f  call edi 
005bb661  mov esi, dword ptr [0x5ea2e4] 
005bb667  push eax 
005bb668  call esi 
005bb66a  add esp, 0x3c 
005bb66d  lea ecx, [ebp - 0x4c] 
005bb670  call ebx 
005bb672  lea ecx, [ebp - 0x5c] 
005bb675  call dword ptr [0x5ea2d8] __vbaFreeVar
005bb67b  mov eax, 2 
005bb680  mov dword ptr [ebp - 0xac], eax 
005bb686  mov dword ptr [ebp - 0xbc], eax 
005bb68c  mov eax, dword ptr [0x5e0588] 
005bb691  test eax, eax 
005bb693  mov dword ptr [ebp - 0xa4], 0xf 
005bb69d  mov dword ptr [ebp - 0xb4], 1 
005bb6a7  jne 0x5bbe78 
005bb6ad  push 0x5e0588 
005bb6b2  push 0x4090f8 
005bb6b7  call dword ptr [0x5ea460] __vbaNew2
005bb6bd  mov edx, dword ptr [ebp - 0xac] 
005bb6c3  mov eax, dword ptr [0x5e0588] 
005bb6c8  sub esp, 0x10 
005bb6cb  mov ecx, esp 
005bb6cd  mov dword ptr [ecx], edx 
005bb6cf  mov edx, dword ptr [ebp - 0xa8] 
005bb6d5  mov dword ptr [ecx + 4], edx 
005bb6d8  mov edx, dword ptr [ebp - 0xa4] 
005bb6de  mov dword ptr [ecx + 8], edx 
005bb6e1  mov edx, dword ptr [ebp - 0xa0] 
005bb6e7  mov dword ptr [ecx + 0xc], edx 
005bb6ea  mov edx, dword ptr [ebp - 0xbc] 
005bb6f0  sub esp, 0x10 
005bb6f3  mov ecx, esp 
005bb6f5  mov dword ptr [ecx], edx 
005bb6f7  mov edx, dword ptr [ebp - 0xb8] 
005bb6fd  mov dword ptr [ecx + 4], edx 
005bb700  mov edx, dword ptr [ebp - 0xb4] 
005bb706  mov dword ptr [ecx + 8], edx 
005bb709  mov edx, dword ptr [ebp - 0xb0] 
005bb70f  push 2 
005bb711  push 5 
005bb713  mov dword ptr [ecx + 0xc], edx 
005bb716  mov ecx, dword ptr [eax] 
005bb718  push eax 
005bb719  call dword ptr [ecx + 0x34c] 
005bb71f  push eax 
005bb720  lea edx, [ebp - 0x4c] 
005bb723  push edx 
005bb724  call edi 
005bb726  push eax 
005bb727  call esi 
005bb729  add esp, 0x2c 
005bb72c  lea ecx, [ebp - 0x4c] 
005bb72f  call ebx 
005bb731  mov edx, 0x412294 
005bb736  lea ecx, [ebp - 0x48] 
005bb739  call dword ptr [0x5ea474] __vbaStrCopy
005bb73f  lea eax, [ebp - 0x48] 
005bb742  push eax 
005bb743  call 0x5b50f0 
005bb748  lea ecx, [ebp - 0x48] 
005bb74b  call dword ptr [0x5ea510] __vbaFreeStr
005bb751  mov eax, 2 
005bb756  mov dword ptr [ebp - 0xa4], eax 
005bb75c  mov dword ptr [ebp - 0xac], eax 
005bb762  jmp 0x5bc1f6 
005bb767  lea ecx, [ebp - 0xe4] 
005bb76d  push ecx 
005bb76e  lea edx, [ebp - 0xac] 
005bb774  push edx 
005bb775  mov dword ptr [ebp - 0xa4], 0x4123a8 
005bb77f  mov dword ptr [ebp - 0xac], 0x8008 
005bb789  call dword ptr [0x5ea3c0] __vbaVarTstEq
005bb78f  test ax, ax 
005bb792  je 0x5bba10 
005bb798  mov eax, dword ptr [0x5e00a4] 
005bb79d  push 0x5e0670 
005bb7a2  lea ecx, [ebp - 0x5c] 
005bb7a5  push ecx 
005bb7a6  mov dword ptr [ebp - 0xb4], eax 
005bb7ac  mov dword ptr [ebp - 0xbc], esi 
005bb7b2  mov dword ptr [ebp - 0xa4], 3 
005bb7bc  mov dword ptr [ebp - 0xac], 2 
005bb7c6  call dword ptr [0x5ea328] __vbaLenVar
005bb7cc  push eax 
005bb7cd  lea edx, [ebp - 0xac] 
005bb7d3  push edx 
005bb7d4  lea eax, [ebp - 0x6c] 
005bb7d7  push eax 
005bb7d8  call dword ptr [0x5ea2a8] __vbaVarSub
005bb7de  push eax 
005bb7df  call dword ptr [0x5ea4a0] __vbaI4Var
005bb7e5  push eax 
005bb7e6  push 0x5e0670 
005bb7eb  lea ecx, [ebp - 0x7c] 
005bb7ee  push ecx 
005bb7ef  call dword ptr [0x5ea4d8] rtcLeftCharVar
005bb7f5  lea edx, [ebp - 0xbc] 
005bb7fb  push edx 
005bb7fc  lea eax, [ebp - 0x7c] 
005bb7ff  push eax 
005bb800  lea ecx, [ebp - 0x8c] 
005bb806  push ecx 
005bb807  mov dword ptr [ebp - 0xc4], 0x40f0d8 
005bb811  mov dword ptr [ebp - 0xcc], esi 
005bb817  call edi 
005bb819  push eax 
005bb81a  lea edx, [ebp - 0xcc] 
005bb820  push edx 
005bb821  lea eax, [ebp - 0x9c] 
005bb827  push eax 
005bb828  call edi 
005bb82a  mov edx, eax 
005bb82c  lea ecx, [ebp - 0x24] 
005bb82f  call dword ptr [0x5ea2cc] __vbaVarMove
005bb835  lea ecx, [ebp - 0x8c] 
005bb83b  push ecx 
005bb83c  lea edx, [ebp - 0x7c] 
005bb83f  push edx 
005bb840  mov edi, 2 
005bb845  push edi 
005bb846  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bb84c  mov eax, dword ptr [0x5e0588] 
005bb851  add esp, 0xc 
005bb854  test eax, eax 
005bb856  mov dword ptr [ebp - 0xa4], 0xf 
005bb860  mov dword ptr [ebp - 0xac], edi 
005bb866  mov dword ptr [ebp - 0xb4], 1 
005bb870  mov dword ptr [ebp - 0xbc], edi 
005bb876  jne 0x5bb88d 
005bb878  push 0x5e0588 
005bb87d  push 0x4090f8 
005bb882  call dword ptr [0x5ea460] __vbaNew2
005bb888  mov eax, dword ptr [0x5e0588] 
005bb88d  mov edx, dword ptr [ebp - 0xac] 
005bb893  sub esp, 0x10 
005bb896  mov ecx, esp 
005bb898  mov dword ptr [ecx], edx 
005bb89a  mov edx, dword ptr [ebp - 0xa8] 
005bb8a0  mov dword ptr [ecx + 4], edx 
005bb8a3  mov edx, dword ptr [ebp - 0xa4] 
005bb8a9  mov dword ptr [ecx + 8], edx 
005bb8ac  mov edx, dword ptr [ebp - 0xa0] 
005bb8b2  mov dword ptr [ecx + 0xc], edx 
005bb8b5  mov edx, dword ptr [ebp - 0xbc] 
005bb8bb  sub esp, 0x10 
005bb8be  mov ecx, esp 
005bb8c0  mov dword ptr [ecx], edx 
005bb8c2  mov edx, dword ptr [ebp - 0xb8] 
005bb8c8  mov dword ptr [ecx + 4], edx 
005bb8cb  mov edx, dword ptr [ebp - 0xb4] 
005bb8d1  mov dword ptr [ecx + 8], edx 
005bb8d4  mov edx, dword ptr [ebp - 0xb0] 
005bb8da  push edi 
005bb8db  push 5 
005bb8dd  mov dword ptr [ecx + 0xc], edx 
005bb8e0  mov ecx, dword ptr [eax] 
005bb8e2  push eax 
005bb8e3  call dword ptr [ecx + 0x34c] 
005bb8e9  push eax 
005bb8ea  lea edx, [ebp - 0x4c] 
005bb8ed  push edx 
005bb8ee  call dword ptr [0x5ea358] __vbaObjSet
005bb8f4  mov edi, dword ptr [0x5ea2e4] 
005bb8fa  push eax 
005bb8fb  call edi 
005bb8fd  add esp, 0x2c 
005bb900  lea ecx, [ebp - 0x4c] 
005bb903  call ebx 
005bb905  mov edx, 0x412294 
005bb90a  lea ecx, [ebp - 0x48] 
005bb90d  call dword ptr [0x5ea474] __vbaStrCopy
005bb913  lea eax, [ebp - 0x48] 
005bb916  push eax 
005bb917  call 0x5b50f0 
005bb91c  lea ecx, [ebp - 0x48] 
005bb91f  call dword ptr [0x5ea510] __vbaFreeStr
005bb925  lea ecx, [ebp - 0x24] 
005bb928  push ecx 
005bb929  mov dword ptr [ebp - 0xa4], 0x40e8c4 
005bb933  mov dword ptr [ebp - 0xac], esi 
005bb939  mov dword ptr [ebp - 0xb4], 0x41235c 
005bb943  mov dword ptr [ebp - 0xbc], esi 
005bb949  call dword ptr [0x5ea4f0] __vbaStrVarCopy
005bb94f  mov dword ptr [ebp - 0x54], eax 
005bb952  mov eax, dword ptr [0x5e0588] 
005bb957  test eax, eax 
005bb959  mov dword ptr [ebp - 0x5c], esi 
005bb95c  jne 0x5bb973 
005bb95e  push 0x5e0588 
005bb963  push 0x4090f8 
005bb968  call dword ptr [0x5ea460] __vbaNew2
005bb96e  mov eax, dword ptr [0x5e0588] 
005bb973  mov ecx, dword ptr [ebp - 0xac] 
005bb979  sub esp, 0x10 
005bb97c  mov edx, esp 
005bb97e  mov dword ptr [edx], ecx 
005bb980  mov ecx, dword ptr [ebp - 0xa8] 
005bb986  mov dword ptr [edx + 4], ecx 
005bb989  mov ecx, dword ptr [ebp - 0xa4] 
005bb98f  mov dword ptr [edx + 8], ecx 
005bb992  mov ecx, dword ptr [ebp - 0xa0] 
005bb998  mov dword ptr [edx + 0xc], ecx 
005bb99b  mov ecx, dword ptr [ebp - 0xbc] 
005bb9a1  sub esp, 0x10 
005bb9a4  mov edx, esp 
005bb9a6  mov dword ptr [edx], ecx 
005bb9a8  mov ecx, dword ptr [ebp - 0xb8] 
005bb9ae  mov dword ptr [edx + 4], ecx 
005bb9b1  mov ecx, dword ptr [ebp - 0xb4] 
005bb9b7  mov dword ptr [edx + 8], ecx 
005bb9ba  mov ecx, dword ptr [ebp - 0xb0] 
005bb9c0  mov dword ptr [edx + 0xc], ecx 
005bb9c3  mov ecx, dword ptr [ebp - 0x5c] 
005bb9c6  sub esp, 0x10 
005bb9c9  mov edx, esp 
005bb9cb  mov dword ptr [edx], ecx 
005bb9cd  mov ecx, dword ptr [ebp - 0x58] 
005bb9d0  mov dword ptr [edx + 4], ecx 
005bb9d3  mov ecx, dword ptr [ebp - 0x54] 
005bb9d6  mov dword ptr [edx + 8], ecx 
005bb9d9  mov ecx, dword ptr [ebp - 0x50] 
005bb9dc  push 3 
005bb9de  push 0x21 
005bb9e0  mov dword ptr [edx + 0xc], ecx 
005bb9e3  mov edx, dword ptr [eax] 
005bb9e5  push eax 
005bb9e6  call dword ptr [edx + 0x34c] 
005bb9ec  push eax 
005bb9ed  lea eax, [ebp - 0x4c] 
005bb9f0  push eax 
005bb9f1  call dword ptr [0x5ea358] __vbaObjSet
005bb9f7  push eax 
005bb9f8  call edi 
005bb9fa  add esp, 0x3c 
005bb9fd  lea ecx, [ebp - 0x4c] 
005bba00  call ebx 
005bba02  lea ecx, [ebp - 0x5c] 
005bba05  call dword ptr [0x5ea2d8] __vbaFreeVar
005bba0b  jmp 0x5bc1e2 
005bba10  lea ecx, [ebp - 0xe4] 
005bba16  push ecx 
005bba17  lea edx, [ebp - 0xac] 
005bba1d  push edx 
005bba1e  mov dword ptr [ebp - 0xa4], 0x412304 
005bba28  mov dword ptr [ebp - 0xac], 0x8008 
005bba32  call dword ptr [0x5ea3c0] __vbaVarTstEq
005bba38  test ax, ax 
005bba3b  je 0x5bbc43 
005bba41  push 0x5e0670 
005bba46  lea eax, [ebp - 0x48] 
005bba49  push eax 
005bba4a  call dword ptr [0x5ea444] __vbaStrVarVal
005bba50  push eax 
005bba51  call dword ptr [0x5ea518] rtcR8ValFromBstr
005bba57  fsub qword ptr [0x401f10] 
005bba5d  lea edx, [ebp - 0xac] 
005bba63  lea ecx, [ebp - 0x34] 
005bba66  fstp qword ptr [ebp - 0xa4] 
005bba6c  fnstsw ax 
005bba6e  test al, 0xd 
005bba70  jne 0x5bc29e 
005bba76  mov dword ptr [ebp - 0xac], 5 
005bba80  call dword ptr [0x5ea2cc] __vbaVarMove
005bba86  lea ecx, [ebp - 0x48] 
005bba89  call dword ptr [0x5ea510] __vbaFreeStr
005bba8f  lea ecx, [ebp - 0x34] 
005bba92  push ecx 
005bba93  mov dword ptr [ebp - 0xa4], 0x40e8c4 
005bba9d  mov dword ptr [ebp - 0xac], esi 
005bbaa3  mov dword ptr [ebp - 0xb4], 0x4123c0 
005bbaad  mov dword ptr [ebp - 0xbc], esi 
005bbab3  call dword ptr [0x5ea4a0] __vbaI4Var
005bbab9  mov dword ptr [ebp - 0xc4], eax 
005bbabf  mov eax, dword ptr [0x5e0588] 
005bbac4  test eax, eax 
005bbac6  mov dword ptr [ebp - 0xcc], 3 
005bbad0  jne 0x5bbae7 
005bbad2  push 0x5e0588 
005bbad7  push 0x4090f8 
005bbadc  call dword ptr [0x5ea460] __vbaNew2
005bbae2  mov eax, dword ptr [0x5e0588] 
005bbae7  mov ecx, dword ptr [ebp - 0xac] 
005bbaed  sub esp, 0x10 
005bbaf0  mov edx, esp 
005bbaf2  mov dword ptr [edx], ecx 
005bbaf4  mov ecx, dword ptr [ebp - 0xa8] 
005bbafa  mov dword ptr [edx + 4], ecx 
005bbafd  mov ecx, dword ptr [ebp - 0xa4] 
005bbb03  mov dword ptr [edx + 8], ecx 
005bbb06  mov ecx, dword ptr [ebp - 0xa0] 
005bbb0c  mov dword ptr [edx + 0xc], ecx 
005bbb0f  mov ecx, dword ptr [ebp - 0xbc] 
005bbb15  sub esp, 0x10 
005bbb18  mov edx, esp 
005bbb1a  mov dword ptr [edx], ecx 
005bbb1c  mov ecx, dword ptr [ebp - 0xb8] 
005bbb22  mov dword ptr [edx + 4], ecx 
005bbb25  mov ecx, dword ptr [ebp - 0xb4] 
005bbb2b  mov dword ptr [edx + 8], ecx 
005bbb2e  mov ecx, dword ptr [ebp - 0xb0] 
005bbb34  mov dword ptr [edx + 0xc], ecx 
005bbb37  mov ecx, dword ptr [ebp - 0xcc] 
005bbb3d  sub esp, 0x10 
005bbb40  mov edx, esp 
005bbb42  mov dword ptr [edx], ecx 
005bbb44  mov ecx, dword ptr [ebp - 0xc8] 
005bbb4a  mov dword ptr [edx + 4], ecx 
005bbb4d  mov ecx, dword ptr [ebp - 0xc4] 
005bbb53  mov dword ptr [edx + 8], ecx 
005bbb56  mov ecx, dword ptr [ebp - 0xc0] 
005bbb5c  push 3 
005bbb5e  push 0x1d 
005bbb60  mov dword ptr [edx + 0xc], ecx 
005bbb63  mov edx, dword ptr [eax] 
005bbb65  push eax 
005bbb66  call dword ptr [edx + 0x34c] 
005bbb6c  mov edi, dword ptr [0x5ea358] 
005bbb72  push eax 
005bbb73  lea eax, [ebp - 0x4c] 
005bbb76  push eax 
005bbb77  call edi 
005bbb79  mov esi, dword ptr [0x5ea2e4] 
005bbb7f  push eax 
005bbb80  call esi 
005bbb82  add esp, 0x3c 
005bbb85  lea ecx, [ebp - 0x4c] 
005bbb88  call ebx 
005bbb8a  mov eax, 2 
005bbb8f  mov dword ptr [ebp - 0xac], eax 
005bbb95  mov dword ptr [ebp - 0xb4], eax 
005bbb9b  mov dword ptr [ebp - 0xbc], eax 
005bbba1  mov eax, dword ptr [0x5e0588] 
005bbba6  test eax, eax 
005bbba8  mov dword ptr [ebp - 0xa4], 0 
005bbbb2  jne 0x5bbbc9 
005bbbb4  push 0x5e0588 
005bbbb9  push 0x4090f8 
005bbbbe  call dword ptr [0x5ea460] __vbaNew2
005bbbc4  mov eax, dword ptr [0x5e0588] 
005bbbc9  mov edx, dword ptr [ebp - 0xac] 
005bbbcf  sub esp, 0x10 
005bbbd2  mov ecx, esp 
005bbbd4  mov dword ptr [ecx], edx 
005bbbd6  mov edx, dword ptr [ebp - 0xa8] 
005bbbdc  mov dword ptr [ecx + 4], edx 
005bbbdf  mov edx, dword ptr [ebp - 0xa4] 
005bbbe5  mov dword ptr [ecx + 8], edx 
005bbbe8  mov edx, dword ptr [ebp - 0xa0] 
005bbbee  mov dword ptr [ecx + 0xc], edx 
005bbbf1  mov edx, dword ptr [ebp - 0xbc] 
005bbbf7  sub esp, 0x10 
005bbbfa  mov ecx, esp 
005bbbfc  mov dword ptr [ecx], edx 
005bbbfe  mov edx, dword ptr [ebp - 0xb8] 
005bbc04  mov dword ptr [ecx + 4], edx 
005bbc07  mov edx, dword ptr [ebp - 0xb4] 
005bbc0d  mov dword ptr [ecx + 8], edx 
005bbc10  mov edx, dword ptr [ebp - 0xb0] 
005bbc16  push 2 
005bbc18  push 5 
005bbc1a  mov dword ptr [ecx + 0xc], edx 
005bbc1d  mov ecx, dword ptr [eax] 
005bbc1f  push eax 
005bbc20  call dword ptr [ecx + 0x34c] 
005bbc26  push eax 
005bbc27  lea edx, [ebp - 0x4c] 
005bbc2a  push edx 
005bbc2b  call edi 
005bbc2d  push eax 
005bbc2e  call esi 
005bbc30  add esp, 0x2c 
005bbc33  lea ecx, [ebp - 0x4c] 
005bbc36  call ebx 
005bbc38  wait  
005bbc39  push 0x5bc26f 
005bbc3e  jmp 0x5bc256 
005bbc43  lea eax, [ebp - 0xe4] 
005bbc49  push eax 
005bbc4a  lea ecx, [ebp - 0xac] 
005bbc50  push ecx 
005bbc51  mov dword ptr [ebp - 0xa4], 0x410938 
005bbc5b  mov dword ptr [ebp - 0xac], 0x8008 
005bbc65  call dword ptr [0x5ea3c0] __vbaVarTstEq
005bbc6b  test ax, ax 
005bbc6e  je 0x5bbf1d 
005bbc74  mov edx, 0x41019c 
005bbc79  lea ecx, [ebp - 0x48] 
005bbc7c  call dword ptr [0x5ea474] __vbaStrCopy
005bbc82  lea edx, [ebp - 0x48] 
005bbc85  push edx 
005bbc86  call 0x5b50f0 
005bbc8b  lea ecx, [ebp - 0x48] 
005bbc8e  call dword ptr [0x5ea510] __vbaFreeStr
005bbc94  mov eax, dword ptr [0x5e00ac] 
005bbc99  push 0x5e0670 
005bbc9e  lea ecx, [ebp - 0x5c] 
005bbca1  push ecx 
005bbca2  mov dword ptr [ebp - 0xb4], eax 
005bbca8  mov dword ptr [ebp - 0xbc], esi 
005bbcae  mov dword ptr [ebp - 0xa4], 3 
005bbcb8  mov dword ptr [ebp - 0xac], 2 
005bbcc2  call dword ptr [0x5ea328] __vbaLenVar
005bbcc8  push eax 
005bbcc9  lea edx, [ebp - 0xac] 
005bbccf  push edx 
005bbcd0  lea eax, [ebp - 0x6c] 
005bbcd3  push eax 
005bbcd4  call dword ptr [0x5ea2a8] __vbaVarSub
005bbcda  push eax 
005bbcdb  call dword ptr [0x5ea4a0] __vbaI4Var
005bbce1  push eax 
005bbce2  push 0x5e0670 
005bbce7  lea ecx, [ebp - 0x7c] 
005bbcea  push ecx 
005bbceb  call dword ptr [0x5ea4d8] rtcLeftCharVar
005bbcf1  lea edx, [ebp - 0xbc] 
005bbcf7  push edx 
005bbcf8  lea eax, [ebp - 0x7c] 
005bbcfb  push eax 
005bbcfc  lea ecx, [ebp - 0x8c] 
005bbd02  push ecx 
005bbd03  mov dword ptr [ebp - 0xc4], 0x40f0d8 
005bbd0d  mov dword ptr [ebp - 0xcc], esi 
005bbd13  call edi 
005bbd15  push eax 
005bbd16  lea edx, [ebp - 0xcc] 
005bbd1c  push edx 
005bbd1d  lea eax, [ebp - 0x9c] 
005bbd23  push eax 
005bbd24  call edi 
005bbd26  mov edx, eax 
005bbd28  lea ecx, [ebp - 0x24] 
005bbd2b  call dword ptr [0x5ea2cc] __vbaVarMove
005bbd31  lea ecx, [ebp - 0x8c] 
005bbd37  push ecx 
005bbd38  lea edx, [ebp - 0x7c] 
005bbd3b  push edx 
005bbd3c  push 2 
005bbd3e  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bbd44  add esp, 0xc 
005bbd47  lea eax, [ebp - 0x24] 
005bbd4a  push eax 
005bbd4b  mov dword ptr [ebp - 0xa4], 0x40e8c4 
005bbd55  mov dword ptr [ebp - 0xac], esi 
005bbd5b  mov dword ptr [ebp - 0xb4], 0x411d4c 
005bbd65  mov dword ptr [ebp - 0xbc], esi 
005bbd6b  call dword ptr [0x5ea4f0] __vbaStrVarCopy
005bbd71  mov dword ptr [ebp - 0x54], eax 
005bbd74  mov eax, dword ptr [0x5e0588] 
005bbd79  test eax, eax 
005bbd7b  mov dword ptr [ebp - 0x5c], esi 
005bbd7e  jne 0x5bbd95 
005bbd80  push 0x5e0588 
005bbd85  push 0x4090f8 
005bbd8a  call dword ptr [0x5ea460] __vbaNew2
005bbd90  mov eax, dword ptr [0x5e0588] 
005bbd95  mov edx, dword ptr [ebp - 0xac] 
005bbd9b  sub esp, 0x10 
005bbd9e  mov ecx, esp 
005bbda0  mov dword ptr [ecx], edx 
005bbda2  mov edx, dword ptr [ebp - 0xa8] 
005bbda8  mov dword ptr [ecx + 4], edx 
005bbdab  mov edx, dword ptr [ebp - 0xa4] 
005bbdb1  mov dword ptr [ecx + 8], edx 
005bbdb4  mov edx, dword ptr [ebp - 0xa0] 
005bbdba  mov dword ptr [ecx + 0xc], edx 
005bbdbd  mov edx, dword ptr [ebp - 0xbc] 
005bbdc3  sub esp, 0x10 
005bbdc6  mov ecx, esp 
005bbdc8  mov dword ptr [ecx], edx 
005bbdca  mov edx, dword ptr [ebp - 0xb8] 
005bbdd0  mov dword ptr [ecx + 4], edx 
005bbdd3  mov edx, dword ptr [ebp - 0xb4] 
005bbdd9  mov dword ptr [ecx + 8], edx 
005bbddc  mov edx, dword ptr [ebp - 0xb0] 
005bbde2  mov dword ptr [ecx + 0xc], edx 
005bbde5  mov edx, dword ptr [ebp - 0x5c] 
005bbde8  sub esp, 0x10 
005bbdeb  mov ecx, esp 
005bbded  mov dword ptr [ecx], edx 
005bbdef  mov edx, dword ptr [ebp - 0x58] 
005bbdf2  mov dword ptr [ecx + 4], edx 
005bbdf5  mov edx, dword ptr [ebp - 0x54] 
005bbdf8  mov dword ptr [ecx + 8], edx 
005bbdfb  mov edx, dword ptr [ebp - 0x50] 
005bbdfe  push 3 
005bbe00  push 0x21 
005bbe02  mov dword ptr [ecx + 0xc], edx 
005bbe05  mov ecx, dword ptr [eax] 
005bbe07  push eax 
005bbe08  call dword ptr [ecx + 0x34c] 
005bbe0e  mov edi, dword ptr [0x5ea358] 
005bbe14  push eax 
005bbe15  lea edx, [ebp - 0x4c] 
005bbe18  push edx 
005bbe19  call edi 
005bbe1b  mov esi, dword ptr [0x5ea2e4] 
005bbe21  push eax 
005bbe22  call esi 
005bbe24  add esp, 0x3c 
005bbe27  lea ecx, [ebp - 0x4c] 
005bbe2a  call ebx 
005bbe2c  lea ecx, [ebp - 0x5c] 
005bbe2f  call dword ptr [0x5ea2d8] __vbaFreeVar
005bbe35  mov eax, 2 
005bbe3a  mov dword ptr [ebp - 0xac], eax 
005bbe40  mov dword ptr [ebp - 0xbc], eax 
005bbe46  mov eax, dword ptr [0x5e0588] 
005bbe4b  test eax, eax 
005bbe4d  mov dword ptr [ebp - 0xa4], 0xf 
005bbe57  mov dword ptr [ebp - 0xb4], 1 
005bbe61  jne 0x5bbe78 
005bbe63  push 0x5e0588 
005bbe68  push 0x4090f8 
005bbe6d  call dword ptr [0x5ea460] __vbaNew2
005bbe73  mov eax, dword ptr [0x5e0588] 
005bbe78  mov edx, dword ptr [ebp - 0xac] 
005bbe7e  sub esp, 0x10 
005bbe81  mov ecx, esp 
005bbe83  mov dword ptr [ecx], edx 
005bbe85  mov edx, dword ptr [ebp - 0xa8] 
005bbe8b  mov dword ptr [ecx + 4], edx 
005bbe8e  mov edx, dword ptr [ebp - 0xa4] 
005bbe94  mov dword ptr [ecx + 8], edx 
005bbe97  mov edx, dword ptr [ebp - 0xa0] 
005bbe9d  mov dword ptr [ecx + 0xc], edx 
005bbea0  mov edx, dword ptr [ebp - 0xbc] 
005bbea6  sub esp, 0x10 
005bbea9  mov ecx, esp 
005bbeab  mov dword ptr [ecx], edx 
005bbead  mov edx, dword ptr [ebp - 0xb8] 
005bbeb3  mov dword ptr [ecx + 4], edx 
005bbeb6  mov edx, dword ptr [ebp - 0xb4] 
005bbebc  mov dword ptr [ecx + 8], edx 
005bbebf  mov edx, dword ptr [ebp - 0xb0] 
005bbec5  push 2 
005bbec7  push 5 
005bbec9  mov dword ptr [ecx + 0xc], edx 
005bbecc  mov ecx, dword ptr [eax] 
005bbece  push eax 
005bbecf  call dword ptr [ecx + 0x34c] 
005bbed5  push eax 
005bbed6  lea edx, [ebp - 0x4c] 
005bbed9  push edx 
005bbeda  call edi 
005bbedc  push eax 
005bbedd  call esi 
005bbedf  add esp, 0x2c 
005bbee2  lea ecx, [ebp - 0x4c] 
005bbee5  call ebx 
005bbee7  mov edx, 0x412294 
005bbeec  lea ecx, [ebp - 0x48] 
005bbeef  call dword ptr [0x5ea474] __vbaStrCopy
005bbef5  lea eax, [ebp - 0x48] 
005bbef8  push eax 
005bbef9  call 0x5b50f0 
005bbefe  lea ecx, [ebp - 0x48] 
005bbf01  call dword ptr [0x5ea510] __vbaFreeStr
005bbf07  mov eax, 2 
005bbf0c  mov dword ptr [ebp - 0xa4], eax 
005bbf12  mov dword ptr [ebp - 0xac], eax 
005bbf18  jmp 0x5bc1f6 
005bbf1d  lea ecx, [ebp - 0xe4] 
005bbf23  push ecx 
005bbf24  lea edx, [ebp - 0xac] 
005bbf2a  push edx 
005bbf2b  mov dword ptr [ebp - 0xa4], 0x4123e0 
005bbf35  mov dword ptr [ebp - 0xac], 0x8008 
005bbf3f  call dword ptr [0x5ea3c0] __vbaVarTstEq
005bbf45  test ax, ax 
005bbf48  je 0x5bc207 
005bbf4e  mov edx, 0x41019c 
005bbf53  lea ecx, [ebp - 0x48] 
005bbf56  call dword ptr [0x5ea474] __vbaStrCopy
005bbf5c  lea eax, [ebp - 0x48] 
005bbf5f  push eax 
005bbf60  call 0x5b50f0 
005bbf65  lea ecx, [ebp - 0x48] 
005bbf68  call dword ptr [0x5ea510] __vbaFreeStr
005bbf6e  mov ecx, dword ptr [0x5e00b0] 
005bbf74  push 0x5e0670 
005bbf79  lea edx, [ebp - 0x5c] 
005bbf7c  push edx 
005bbf7d  mov dword ptr [ebp - 0xb4], ecx 
005bbf83  mov dword ptr [ebp - 0xbc], esi 
005bbf89  mov dword ptr [ebp - 0xa4], 3 
005bbf93  mov dword ptr [ebp - 0xac], 2 
005bbf9d  call dword ptr [0x5ea328] __vbaLenVar
005bbfa3  push eax 
005bbfa4  lea eax, [ebp - 0xac] 
005bbfaa  push eax 
005bbfab  lea ecx, [ebp - 0x6c] 
005bbfae  push ecx 
005bbfaf  call dword ptr [0x5ea2a8] __vbaVarSub
005bbfb5  push eax 
005bbfb6  call dword ptr [0x5ea4a0] __vbaI4Var
005bbfbc  push eax 
005bbfbd  push 0x5e0670 
005bbfc2  lea edx, [ebp - 0x7c] 
005bbfc5  push edx 
005bbfc6  call dword ptr [0x5ea4d8] rtcLeftCharVar
005bbfcc  lea eax, [ebp - 0xbc] 
005bbfd2  push eax 
005bbfd3  lea ecx, [ebp - 0x7c] 
005bbfd6  push ecx 
005bbfd7  lea edx, [ebp - 0x8c] 
005bbfdd  push edx 
005bbfde  mov dword ptr [ebp - 0xc4], 0x40f0d8 
005bbfe8  mov dword ptr [ebp - 0xcc], esi 
005bbfee  call edi 
005bbff0  push eax 
005bbff1  lea eax, [ebp - 0xcc] 
005bbff7  push eax 
005bbff8  lea ecx, [ebp - 0x9c] 
005bbffe  push ecx 
005bbfff  call edi 
005bc001  mov edx, eax 
005bc003  lea ecx, [ebp - 0x24] 
005bc006  call dword ptr [0x5ea2cc] __vbaVarMove
005bc00c  lea edx, [ebp - 0x8c] 
005bc012  push edx 
005bc013  lea eax, [ebp - 0x7c] 
005bc016  push eax 
005bc017  push 2 
005bc019  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bc01f  add esp, 0xc 
005bc022  lea ecx, [ebp - 0x24] 
005bc025  push ecx 
005bc026  mov dword ptr [ebp - 0xa4], 0x40e8c4 
005bc030  mov dword ptr [ebp - 0xac], esi 
005bc036  mov dword ptr [ebp - 0xb4], 0x41235c 
005bc040  mov dword ptr [ebp - 0xbc], esi 
005bc046  call dword ptr [0x5ea4f0] __vbaStrVarCopy
005bc04c  mov dword ptr [ebp - 0x54], eax 
005bc04f  mov eax, dword ptr [0x5e0588] 
005bc054  test eax, eax 
005bc056  mov dword ptr [ebp - 0x5c], esi 
005bc059  jne 0x5bc070 
005bc05b  push 0x5e0588 
005bc060  push 0x4090f8 
005bc065  call dword ptr [0x5ea460] __vbaNew2
005bc06b  mov eax, dword ptr [0x5e0588] 
005bc070  mov ecx, dword ptr [ebp - 0xac] 
005bc076  sub esp, 0x10 
005bc079  mov edx, esp 
005bc07b  mov dword ptr [edx], ecx 
005bc07d  mov ecx, dword ptr [ebp - 0xa8] 
005bc083  mov dword ptr [edx + 4], ecx 
005bc086  mov ecx, dword ptr [ebp - 0xa4] 
005bc08c  mov dword ptr [edx + 8], ecx 
005bc08f  mov ecx, dword ptr [ebp - 0xa0] 
005bc095  mov dword ptr [edx + 0xc], ecx 
005bc098  mov ecx, dword ptr [ebp - 0xbc] 
005bc09e  sub esp, 0x10 
005bc0a1  mov edx, esp 
005bc0a3  mov dword ptr [edx], ecx 
005bc0a5  mov ecx, dword ptr [ebp - 0xb8] 
005bc0ab  mov dword ptr [edx + 4], ecx 
005bc0ae  mov ecx, dword ptr [ebp - 0xb4] 
005bc0b4  mov dword ptr [edx + 8], ecx 
005bc0b7  mov ecx, dword ptr [ebp - 0xb0] 
005bc0bd  mov dword ptr [edx + 0xc], ecx 
005bc0c0  mov ecx, dword ptr [ebp - 0x5c] 
005bc0c3  sub esp, 0x10 
005bc0c6  mov edx, esp 
005bc0c8  mov dword ptr [edx], ecx 
005bc0ca  mov ecx, dword ptr [ebp - 0x58] 
005bc0cd  mov dword ptr [edx + 4], ecx 
005bc0d0  mov ecx, dword ptr [ebp - 0x54] 
005bc0d3  mov dword ptr [edx + 8], ecx 
005bc0d6  mov ecx, dword ptr [ebp - 0x50] 
005bc0d9  push 3 
005bc0db  push 0x21 
005bc0dd  mov dword ptr [edx + 0xc], ecx 
005bc0e0  mov edx, dword ptr [eax] 
005bc0e2  push eax 
005bc0e3  call dword ptr [edx + 0x34c] 
005bc0e9  mov edi, dword ptr [0x5ea358] 
005bc0ef  push eax 
005bc0f0  lea eax, [ebp - 0x4c] 
005bc0f3  push eax 
005bc0f4  call edi 
005bc0f6  mov esi, dword ptr [0x5ea2e4] 
005bc0fc  push eax 
005bc0fd  call esi 
005bc0ff  add esp, 0x3c 
005bc102  lea ecx, [ebp - 0x4c] 
005bc105  call ebx 
005bc107  lea ecx, [ebp - 0x5c] 
005bc10a  call dword ptr [0x5ea2d8] __vbaFreeVar
005bc110  mov eax, 2 
005bc115  mov dword ptr [ebp - 0xac], eax 
005bc11b  mov dword ptr [ebp - 0xbc], eax 
005bc121  mov eax, dword ptr [0x5e0588] 
005bc126  test eax, eax 
005bc128  mov dword ptr [ebp - 0xa4], 0xf 
005bc132  mov dword ptr [ebp - 0xb4], 1 
005bc13c  jne 0x5bc153 
005bc13e  push 0x5e0588 
005bc143  push 0x4090f8 
005bc148  call dword ptr [0x5ea460] __vbaNew2
005bc14e  mov eax, dword ptr [0x5e0588] 
005bc153  mov edx, dword ptr [ebp - 0xac] 
005bc159  sub esp, 0x10 
005bc15c  mov ecx, esp 
005bc15e  mov dword ptr [ecx], edx 
005bc160  mov edx, dword ptr [ebp - 0xa8] 
005bc166  mov dword ptr [ecx + 4], edx 
005bc169  mov edx, dword ptr [ebp - 0xa4] 
005bc16f  mov dword ptr [ecx + 8], edx 
005bc172  mov edx, dword ptr [ebp - 0xa0] 
005bc178  mov dword ptr [ecx + 0xc], edx 
005bc17b  mov edx, dword ptr [ebp - 0xbc] 
005bc181  sub esp, 0x10 
005bc184  mov ecx, esp 
005bc186  mov dword ptr [ecx], edx 
005bc188  mov edx, dword ptr [ebp - 0xb8] 
005bc18e  mov dword ptr [ecx + 4], edx 
005bc191  mov edx, dword ptr [ebp - 0xb4] 
005bc197  mov dword ptr [ecx + 8], edx 
005bc19a  mov edx, dword ptr [ebp - 0xb0] 
005bc1a0  push 2 
005bc1a2  push 5 
005bc1a4  mov dword ptr [ecx + 0xc], edx 
005bc1a7  mov ecx, dword ptr [eax] 
005bc1a9  push eax 
005bc1aa  call dword ptr [ecx + 0x34c] 
005bc1b0  push eax 
005bc1b1  lea edx, [ebp - 0x4c] 
005bc1b4  push edx 
005bc1b5  call edi 
005bc1b7  push eax 
005bc1b8  call esi 
005bc1ba  add esp, 0x2c 
005bc1bd  lea ecx, [ebp - 0x4c] 
005bc1c0  call ebx 
005bc1c2  mov edx, 0x412294 
005bc1c7  lea ecx, [ebp - 0x48] 
005bc1ca  call dword ptr [0x5ea474] __vbaStrCopy
005bc1d0  lea eax, [ebp - 0x48] 
005bc1d3  push eax 
005bc1d4  call 0x5b50f0 
005bc1d9  lea ecx, [ebp - 0x48] 
005bc1dc  call dword ptr [0x5ea510] __vbaFreeStr
005bc1e2  mov dword ptr [ebp - 0xa4], 1 
005bc1ec  mov dword ptr [ebp - 0xac], 2 
005bc1f6  lea edx, [ebp - 0xac] 
005bc1fc  mov ecx, 0x5e063c 
005bc201  call dword ptr [0x5ea2cc] __vbaVarMove
005bc207  wait  
005bc208  push 0x5bc26f 
005bc20d  jmp 0x5bc256 
005bc20f  test byte ptr [ebp - 4], 4 
005bc213  je 0x5bc21e 
005bc215  lea ecx, [ebp - 0x44] 
005bc218  call dword ptr [0x5ea2d8] __vbaFreeVar
005bc21e  lea ecx, [ebp - 0x48] 
005bc221  call dword ptr [0x5ea510] __vbaFreeStr
005bc227  lea ecx, [ebp - 0x4c] 
005bc22a  call dword ptr [0x5ea514] __vbaFreeObj
005bc230  lea ecx, [ebp - 0x9c] 
005bc236  push ecx 
005bc237  lea edx, [ebp - 0x8c] 
005bc23d  push edx 
005bc23e  lea eax, [ebp - 0x7c] 
005bc241  push eax 
005bc242  lea ecx, [ebp - 0x6c] 
005bc245  push ecx 
005bc246  lea edx, [ebp - 0x5c] 
005bc249  push edx 
005bc24a  push 5 
005bc24c  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bc252  add esp, 0x18 
005bc255  ret  
005bc256  mov esi, dword ptr [0x5ea2d8] 
005bc25c  lea ecx, [ebp - 0xe4] 
005bc262  call esi 
005bc264  lea ecx, [ebp - 0x24] 
005bc267  call esi 
005bc269  lea ecx, [ebp - 0x34] 
005bc26c  jmp esi 
005bc26e  ret  
005bc26f  mov eax, dword ptr [ebp + 8] 
005bc272  mov edx, dword ptr [ebp - 0x44] 
005bc275  mov ecx, eax 
005bc277  mov dword ptr [ecx], edx 
005bc279  mov edx, dword ptr [ebp - 0x40] 
005bc27c  mov dword ptr [ecx + 4], edx 
005bc27f  mov edx, dword ptr [ebp - 0x3c] 
005bc282  mov dword ptr [ecx + 8], edx 
005bc285  mov edx, dword ptr [ebp - 0x38] 
005bc288  pop edi 
005bc289  mov dword ptr [ecx + 0xc], edx 
005bc28c  mov ecx, dword ptr [ebp - 0x14] 
005bc28f  pop esi 
005bc290  mov dword ptr fs:[0], ecx 
005bc297  pop ebx 
005bc298  mov esp, ebp 
005bc29a  pop ebp 
005bc29b  ret 8 
005bc29e  jmp 0x40237c 
005bc2a3  nop  
005bc2a4  nop  
005bc2a5  nop  
005bc2a6  nop  
005bc2a7  nop  
005bc2a8  nop  
005bc2a9  nop  
005bc2aa  nop  
005bc2ab  nop  
005bc2ac  nop  
005bc2ad  nop  
005bc2ae  nop  
005bc2af  nop  
