005bc4d0  push ebp 
005bc4d1  mov ebp, esp 
005bc4d3  sub esp, 0xc 
005bc4d6  push 0x402376 
005bc4db  mov eax, dword ptr fs:[0] 
005bc4e1  push eax 
005bc4e2  mov dword ptr fs:[0], esp 
005bc4e9  sub esp, 0x180 
005bc4ef  mov eax, dword ptr [ebp + 0xc] 
005bc4f2  mov cx, word ptr [eax] 
005bc4f5  push ebx 
005bc4f6  xor ebx, ebx 
005bc4f8  push esi 
005bc4f9  push edi 
005bc4fa  mov word ptr [ebp - 0xb8], cx 
005bc501  mov esi, 2 
005bc506  lea edx, [ebp - 0xc0] 
005bc50c  lea ecx, [ebp - 0x44] 
005bc50f  mov dword ptr [ebp - 0xc], esp 
005bc512  mov dword ptr [ebp - 8], 0x401f58 
005bc519  mov dword ptr [ebp - 0x24], ebx 
005bc51c  mov dword ptr [ebp - 0x34], ebx 
005bc51f  mov dword ptr [ebp - 0x44], ebx 
005bc522  mov dword ptr [ebp - 0x48], ebx 
005bc525  mov dword ptr [ebp - 0x4c], ebx 
005bc528  mov dword ptr [ebp - 0x50], ebx 
005bc52b  mov dword ptr [ebp - 0x54], ebx 
005bc52e  mov dword ptr [ebp - 0x58], ebx 
005bc531  mov dword ptr [ebp - 0x5c], ebx 
005bc534  mov dword ptr [ebp - 0x60], ebx 
005bc537  mov dword ptr [ebp - 0x70], ebx 
005bc53a  mov dword ptr [ebp - 0x80], ebx 
005bc53d  mov dword ptr [ebp - 0x90], ebx 
005bc543  mov dword ptr [ebp - 0xa0], ebx 
005bc549  mov dword ptr [ebp - 0xb0], ebx 
005bc54f  mov dword ptr [ebp - 0xd0], ebx 
005bc555  mov dword ptr [ebp - 0xe0], ebx 
005bc55b  mov dword ptr [ebp - 0x110], ebx 
005bc561  mov dword ptr [ebp - 0x120], ebx 
005bc567  mov dword ptr [ebp - 0x130], ebx 
005bc56d  mov dword ptr [ebp - 0x140], ebx 
005bc573  mov dword ptr [ebp - 0x150], ebx 
005bc579  mov dword ptr [ebp - 0x160], ebx 
005bc57f  mov dword ptr [ebp - 0x170], ebx 
005bc585  mov dword ptr [ebp - 0xc0], esi 
005bc58b  call dword ptr [0x5ea2cc] __vbaVarMove
005bc591  lea edx, [ebp - 0xc0] 
005bc597  push edx 
005bc598  lea eax, [ebp - 0xd0] 
005bc59e  push eax 
005bc59f  lea ecx, [ebp - 0xe0] 
005bc5a5  push ecx 
005bc5a6  lea edx, [ebp - 0x120] 
005bc5ac  push edx 
005bc5ad  lea eax, [ebp - 0x110] 
005bc5b3  push eax 
005bc5b4  lea ecx, [ebp - 0x24] 
005bc5b7  push ecx 
005bc5b8  mov dword ptr [ebp - 0xb8], 1 
005bc5c2  mov dword ptr [ebp - 0xc0], esi 
005bc5c8  mov dword ptr [ebp - 0xc8], 3 
005bc5d2  mov dword ptr [ebp - 0xd0], esi 
005bc5d8  mov dword ptr [ebp - 0xd8], ebx 
005bc5de  mov dword ptr [ebp - 0xe0], esi 
005bc5e4  call dword ptr [0x5ea340] __vbaVarForInit
005bc5ea  mov edi, dword ptr [0x5ea358] 
005bc5f0  cmp eax, ebx 
005bc5f2  je 0x5bc6ab 
005bc5f8  mov eax, dword ptr [0x5e05b0] 
005bc5fd  cmp eax, ebx 
005bc5ff  jne 0x5bc616 
005bc601  push 0x5e05b0 
005bc606  push 0x40802c 
005bc60b  call dword ptr [0x5ea460] __vbaNew2
005bc611  mov eax, dword ptr [0x5e05b0] 
005bc616  mov edx, dword ptr [eax] 
005bc618  push eax 
005bc619  call dword ptr [edx + 0x320] 
005bc61f  push eax 
005bc620  lea eax, [ebp - 0x48] 
005bc623  push eax 
005bc624  call edi 
005bc626  lea ecx, [ebp - 0x4c] 
005bc629  push ecx 
005bc62a  lea edx, [ebp - 0x24] 
005bc62d  mov esi, eax 
005bc62f  mov ebx, dword ptr [esi] 
005bc631  push edx 
005bc632  call dword ptr [0x5ea450] __vbaI2Var
005bc638  push eax 
005bc639  push esi 
005bc63a  call dword ptr [ebx + 0x40] 
005bc63d  xor ebx, ebx 
005bc63f  cmp eax, ebx 
005bc641  jge 0x5bc652 
005bc643  push 0x40 
005bc645  push 0x40dadc 
005bc64a  push esi 
005bc64b  push eax 
005bc64c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bc652  mov eax, dword ptr [ebp - 0x4c] 
005bc655  mov ecx, dword ptr [eax] 
005bc657  push ebx 
005bc658  push eax 
005bc659  mov esi, eax 
005bc65b  call dword ptr [ecx + 0x9c] 
005bc661  cmp eax, ebx 
005bc663  jge 0x5bc677 
005bc665  push 0x9c 
005bc66a  push 0x40d8e0 
005bc66f  push esi 
005bc670  push eax 
005bc671  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bc677  lea edx, [ebp - 0x4c] 
005bc67a  push edx 
005bc67b  lea eax, [ebp - 0x48] 
005bc67e  push eax 
005bc67f  mov esi, 2 
005bc684  push esi 
005bc685  call dword ptr [0x5ea300] __vbaFreeObjList
005bc68b  add esp, 0xc 
005bc68e  lea ecx, [ebp - 0x120] 
005bc694  push ecx 
005bc695  lea edx, [ebp - 0x110] 
005bc69b  push edx 
005bc69c  lea eax, [ebp - 0x24] 
005bc69f  push eax 
005bc6a0  call dword ptr [0x5ea508] __vbaVarForNext
005bc6a6  jmp 0x5bc5f0 
005bc6ab  mov eax, 1 
005bc6b0  lea ecx, [ebp - 0xc0] 
005bc6b6  push ecx 
005bc6b7  mov dword ptr [ebp - 0xb8], eax 
005bc6bd  mov dword ptr [ebp - 0xd8], eax 
005bc6c3  lea edx, [ebp - 0xd0] 
005bc6c9  push edx 
005bc6ca  lea eax, [ebp - 0xe0] 
005bc6d0  push eax 
005bc6d1  lea ecx, [ebp - 0x140] 
005bc6d7  push ecx 
005bc6d8  lea edx, [ebp - 0x130] 
005bc6de  push edx 
005bc6df  lea eax, [ebp - 0x24] 
005bc6e2  push eax 
005bc6e3  mov dword ptr [ebp - 0xc0], esi 
005bc6e9  mov dword ptr [ebp - 0xc8], 4 
005bc6f3  mov dword ptr [ebp - 0xd0], esi 
005bc6f9  mov dword ptr [ebp - 0xe0], esi 
005bc6ff  call dword ptr [0x5ea340] __vbaVarForInit
005bc705  cmp eax, ebx 
005bc707  je 0x5bcee0 
005bc70d  mov eax, dword ptr [0x5e05b0] 
005bc712  cmp eax, ebx 
005bc714  jne 0x5bc72b 
005bc716  push 0x5e05b0 
005bc71b  push 0x40802c 
005bc720  call dword ptr [0x5ea460] __vbaNew2
005bc726  mov eax, dword ptr [0x5e05b0] 
005bc72b  mov ecx, dword ptr [eax] 
005bc72d  push eax 
005bc72e  call dword ptr [ecx + 0x320] 
005bc734  push eax 
005bc735  lea edx, [ebp - 0x58] 
005bc738  push edx 
005bc739  call edi 
005bc73b  mov esi, eax 
005bc73d  lea eax, [ebp - 0x5c] 
005bc740  push eax 
005bc741  lea ecx, [ebp - 0x24] 
005bc744  push ecx 
005bc745  lea edx, [ebp - 0xe0] 
005bc74b  push edx 
005bc74c  lea eax, [ebp - 0xb0] 
005bc752  mov dword ptr [ebp - 0xd8], 1 
005bc75c  mov dword ptr [ebp - 0xe0], 2 
005bc766  mov ebx, dword ptr [esi] 
005bc768  push eax 
005bc769  call dword ptr [0x5ea2a8] __vbaVarSub
005bc76f  push eax 
005bc770  call dword ptr [0x5ea450] __vbaI2Var
005bc776  push eax 
005bc777  push esi 
005bc778  call dword ptr [ebx + 0x40] 
005bc77b  test eax, eax 
005bc77d  jge 0x5bc78e 
005bc77f  push 0x40 
005bc781  push 0x40dadc 
005bc786  push esi 
005bc787  push eax 
005bc788  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bc78e  mov eax, dword ptr [0x5e05b0] 
005bc793  test eax, eax 
005bc795  mov ecx, dword ptr [ebp - 0x5c] 
005bc798  mov dword ptr [ebp - 0xfc], ecx 
005bc79e  jne 0x5bc7b5 
005bc7a0  push 0x5e05b0 
005bc7a5  push 0x40802c 
005bc7aa  call dword ptr [0x5ea460] __vbaNew2
005bc7b0  mov eax, dword ptr [0x5e05b0] 
005bc7b5  mov edx, dword ptr [eax] 
005bc7b7  push 0x40c928 
005bc7bc  push 0 
005bc7be  push 4 
005bc7c0  push eax 
005bc7c1  call dword ptr [edx + 0x36c] 
005bc7c7  push eax 
005bc7c8  lea eax, [ebp - 0x48] 
005bc7cb  push eax 
005bc7cc  call edi 
005bc7ce  push eax 
005bc7cf  lea ecx, [ebp - 0xa0] 
005bc7d5  push ecx 
005bc7d6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005bc7dc  add esp, 0x10 
005bc7df  push eax 
005bc7e0  call dword ptr [0x5ea3d4] __vbaCastObjVar
005bc7e6  push eax 
005bc7e7  lea edx, [ebp - 0x4c] 
005bc7ea  push edx 
005bc7eb  call edi 
005bc7ed  mov esi, eax 
005bc7ef  mov eax, 2 
005bc7f4  mov dword ptr [ebp - 0xc0], eax 
005bc7fa  mov dword ptr [ebp - 0xd0], eax 
005bc800  lea eax, [ebp - 0x50] 
005bc803  push eax 
005bc804  lea ecx, [ebp - 0x44] 
005bc807  push ecx 
005bc808  lea edx, [ebp - 0xc0] 
005bc80e  push edx 
005bc80f  lea eax, [ebp - 0x70] 
005bc812  mov dword ptr [ebp - 0xb8], 1 
005bc81c  mov dword ptr [ebp - 0xc8], 8 
005bc826  mov ebx, dword ptr [esi] 
005bc828  push eax 
005bc829  call dword ptr [0x5ea2a8] __vbaVarSub
005bc82f  push eax 
005bc830  lea ecx, [ebp - 0xd0] 
005bc836  push ecx 
005bc837  lea edx, [ebp - 0x80] 
005bc83a  push edx 
005bc83b  call dword ptr [0x5ea414] __vbaVarMul
005bc841  push eax 
005bc842  lea eax, [ebp - 0x24] 
005bc845  push eax 
005bc846  lea ecx, [ebp - 0x90] 
005bc84c  push ecx 
005bc84d  call dword ptr [0x5ea4b0] __vbaVarAdd
005bc853  push eax 
005bc854  push esi 
005bc855  call dword ptr [ebx + 0x24] 
005bc858  test eax, eax 
005bc85a  jge 0x5bc86b 
005bc85c  push 0x24 
005bc85e  push 0x40c928 
005bc863  push esi 
005bc864  push eax 
005bc865  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bc86b  mov eax, dword ptr [ebp - 0x50] 
005bc86e  mov edx, dword ptr [eax] 
005bc870  lea ecx, [ebp - 0x54] 
005bc873  push ecx 
005bc874  push eax 
005bc875  mov esi, eax 
005bc877  call dword ptr [edx + 0x34] 
005bc87a  test eax, eax 
005bc87c  jge 0x5bc88d 
005bc87e  push 0x34 
005bc880  push 0x40c970 
005bc885  push esi 
005bc886  push eax 
005bc887  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bc88d  mov eax, dword ptr [ebp - 0x54] 
005bc890  mov esi, dword ptr [ebp - 0xfc] 
005bc896  push eax 
005bc897  lea edx, [ebp - 0x60] 
005bc89a  mov dword ptr [ebp - 0x54], 0 
005bc8a1  mov ebx, dword ptr [esi] 
005bc8a3  push edx 
005bc8a4  call edi 
005bc8a6  push eax 
005bc8a7  push esi 
005bc8a8  call dword ptr [ebx + 0x64] 
005bc8ab  test eax, eax 
005bc8ad  jge 0x5bc8be 
005bc8af  push 0x64 
005bc8b1  push 0x40d8e0 
005bc8b6  push esi 
005bc8b7  push eax 
005bc8b8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bc8be  lea eax, [ebp - 0x5c] 
005bc8c1  push eax 
005bc8c2  lea ecx, [ebp - 0x60] 
005bc8c5  push ecx 
005bc8c6  lea edx, [ebp - 0x58] 
005bc8c9  push edx 
005bc8ca  lea eax, [ebp - 0x50] 
005bc8cd  push eax 
005bc8ce  lea ecx, [ebp - 0x4c] 
005bc8d1  push ecx 
005bc8d2  lea edx, [ebp - 0x48] 
005bc8d5  push edx 
005bc8d6  push 6 
005bc8d8  call dword ptr [0x5ea300] __vbaFreeObjList
005bc8de  add esp, 0x1c 
005bc8e1  lea eax, [ebp - 0x90] 
005bc8e7  push eax 
005bc8e8  lea ecx, [ebp - 0xa0] 
005bc8ee  push ecx 
005bc8ef  push 2 
005bc8f1  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bc8f7  mov eax, dword ptr [0x5e05b0] 
005bc8fc  add esp, 0xc 
005bc8ff  test eax, eax 
005bc901  jne 0x5bc918 
005bc903  push 0x5e05b0 
005bc908  push 0x40802c 
005bc90d  call dword ptr [0x5ea460] __vbaNew2
005bc913  mov eax, dword ptr [0x5e05b0] 
005bc918  mov edx, dword ptr [eax] 
005bc91a  push eax 
005bc91b  call dword ptr [edx + 0x320] 
005bc921  push eax 
005bc922  lea eax, [ebp - 0x58] 
005bc925  push eax 
005bc926  call edi 
005bc928  lea ecx, [ebp - 0x5c] 
005bc92b  push ecx 
005bc92c  mov esi, eax 
005bc92e  lea edx, [ebp - 0x24] 
005bc931  push edx 
005bc932  lea eax, [ebp - 0xe0] 
005bc938  push eax 
005bc939  lea ecx, [ebp - 0xb0] 
005bc93f  mov dword ptr [ebp - 0xd8], 1 
005bc949  mov dword ptr [ebp - 0xe0], 2 
005bc953  mov ebx, dword ptr [esi] 
005bc955  push ecx 
005bc956  call dword ptr [0x5ea2a8] __vbaVarSub
005bc95c  push eax 
005bc95d  call dword ptr [0x5ea450] __vbaI2Var
005bc963  push eax 
005bc964  push esi 
005bc965  call dword ptr [ebx + 0x40] 
005bc968  test eax, eax 
005bc96a  jge 0x5bc97b 
005bc96c  push 0x40 
005bc96e  push 0x40dadc 
005bc973  push esi 
005bc974  push eax 
005bc975  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bc97b  mov eax, dword ptr [0x5e05b0] 
005bc980  test eax, eax 
005bc982  mov edx, dword ptr [ebp - 0x5c] 
005bc985  mov dword ptr [ebp - 0xfc], edx 
005bc98b  jne 0x5bc9a2 
005bc98d  push 0x5e05b0 
005bc992  push 0x40802c 
005bc997  call dword ptr [0x5ea460] __vbaNew2
005bc99d  mov eax, dword ptr [0x5e05b0] 
005bc9a2  mov ecx, dword ptr [eax] 
005bc9a4  push 0x40c928 
005bc9a9  push 0 
005bc9ab  push 4 
005bc9ad  push eax 
005bc9ae  call dword ptr [ecx + 0x36c] 
005bc9b4  push eax 
005bc9b5  lea edx, [ebp - 0x48] 
005bc9b8  push edx 
005bc9b9  call edi 
005bc9bb  push eax 
005bc9bc  lea eax, [ebp - 0xa0] 
005bc9c2  push eax 
005bc9c3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005bc9c9  add esp, 0x10 
005bc9cc  push eax 
005bc9cd  call dword ptr [0x5ea3d4] __vbaCastObjVar
005bc9d3  push eax 
005bc9d4  lea ecx, [ebp - 0x4c] 
005bc9d7  push ecx 
005bc9d8  call edi 
005bc9da  mov esi, eax 
005bc9dc  mov eax, 2 
005bc9e1  mov dword ptr [ebp - 0xc0], eax 
005bc9e7  mov dword ptr [ebp - 0xd0], eax 
005bc9ed  lea edx, [ebp - 0x50] 
005bc9f0  push edx 
005bc9f1  lea eax, [ebp - 0x44] 
005bc9f4  push eax 
005bc9f5  lea ecx, [ebp - 0xc0] 
005bc9fb  push ecx 
005bc9fc  lea edx, [ebp - 0x70] 
005bc9ff  mov dword ptr [ebp - 0xb8], 1 
005bca09  mov dword ptr [ebp - 0xc8], 8 
005bca13  mov ebx, dword ptr [esi] 
005bca15  push edx 
005bca16  call dword ptr [0x5ea2a8] __vbaVarSub
005bca1c  push eax 
005bca1d  lea eax, [ebp - 0xd0] 
005bca23  push eax 
005bca24  lea ecx, [ebp - 0x80] 
005bca27  push ecx 
005bca28  call dword ptr [0x5ea414] __vbaVarMul
005bca2e  push eax 
005bca2f  lea edx, [ebp - 0x24] 
005bca32  push edx 
005bca33  lea eax, [ebp - 0x90] 
005bca39  push eax 
005bca3a  call dword ptr [0x5ea4b0] __vbaVarAdd
005bca40  push eax 
005bca41  push esi 
005bca42  call dword ptr [ebx + 0x24] 
005bca45  test eax, eax 
005bca47  jge 0x5bca58 
005bca49  push 0x24 
005bca4b  push 0x40c928 
005bca50  push esi 
005bca51  push eax 
005bca52  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bca58  mov eax, dword ptr [ebp - 0x50] 
005bca5b  mov ecx, dword ptr [eax] 
005bca5d  lea edx, [ebp - 0x54] 
005bca60  push edx 
005bca61  push eax 
005bca62  mov esi, eax 
005bca64  call dword ptr [ecx + 0x34] 
005bca67  test eax, eax 
005bca69  jge 0x5bca7a 
005bca6b  push 0x34 
005bca6d  push 0x40c970 
005bca72  push esi 
005bca73  push eax 
005bca74  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bca7a  mov eax, dword ptr [ebp - 0x54] 
005bca7d  mov esi, dword ptr [ebp - 0xfc] 
005bca83  push eax 
005bca84  lea eax, [ebp - 0x60] 
005bca87  mov dword ptr [ebp - 0x54], 0 
005bca8e  mov ebx, dword ptr [esi] 
005bca90  push eax 
005bca91  call edi 
005bca93  push eax 
005bca94  push esi 
005bca95  call dword ptr [ebx + 0x64] 
005bca98  test eax, eax 
005bca9a  jge 0x5bcaab 
005bca9c  push 0x64 
005bca9e  push 0x40d8e0 
005bcaa3  push esi 
005bcaa4  push eax 
005bcaa5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bcaab  lea ecx, [ebp - 0x5c] 
005bcaae  push ecx 
005bcaaf  lea edx, [ebp - 0x60] 
005bcab2  push edx 
005bcab3  lea eax, [ebp - 0x58] 
005bcab6  push eax 
005bcab7  lea ecx, [ebp - 0x50] 
005bcaba  push ecx 
005bcabb  lea edx, [ebp - 0x4c] 
005bcabe  push edx 
005bcabf  lea eax, [ebp - 0x48] 
005bcac2  push eax 
005bcac3  push 6 
005bcac5  call dword ptr [0x5ea300] __vbaFreeObjList
005bcacb  add esp, 0x1c 
005bcace  lea ecx, [ebp - 0x90] 
005bcad4  push ecx 
005bcad5  lea edx, [ebp - 0xa0] 
005bcadb  push edx 
005bcadc  push 2 
005bcade  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bcae4  mov eax, dword ptr [0x5e05b0] 
005bcae9  add esp, 0xc 
005bcaec  test eax, eax 
005bcaee  jne 0x5bcb05 
005bcaf0  push 0x5e05b0 
005bcaf5  push 0x40802c 
005bcafa  call dword ptr [0x5ea460] __vbaNew2
005bcb00  mov eax, dword ptr [0x5e05b0] 
005bcb05  mov ecx, dword ptr [eax] 
005bcb07  push eax 
005bcb08  call dword ptr [ecx + 0x320] 
005bcb0e  push eax 
005bcb0f  lea edx, [ebp - 0x58] 
005bcb12  push edx 
005bcb13  call edi 
005bcb15  mov esi, eax 
005bcb17  lea eax, [ebp - 0x5c] 
005bcb1a  push eax 
005bcb1b  lea ecx, [ebp - 0x24] 
005bcb1e  push ecx 
005bcb1f  lea edx, [ebp - 0xe0] 
005bcb25  push edx 
005bcb26  lea eax, [ebp - 0xb0] 
005bcb2c  mov dword ptr [ebp - 0xd8], 1 
005bcb36  mov dword ptr [ebp - 0xe0], 2 
005bcb40  mov ebx, dword ptr [esi] 
005bcb42  push eax 
005bcb43  call dword ptr [0x5ea2a8] __vbaVarSub
005bcb49  push eax 
005bcb4a  call dword ptr [0x5ea450] __vbaI2Var
005bcb50  push eax 
005bcb51  push esi 
005bcb52  call dword ptr [ebx + 0x40] 
005bcb55  test eax, eax 
005bcb57  jge 0x5bcb68 
005bcb59  push 0x40 
005bcb5b  push 0x40dadc 
005bcb60  push esi 
005bcb61  push eax 
005bcb62  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bcb68  mov eax, dword ptr [0x5e05b0] 
005bcb6d  test eax, eax 
005bcb6f  mov ecx, dword ptr [ebp - 0x5c] 
005bcb72  mov dword ptr [ebp - 0xfc], ecx 
005bcb78  jne 0x5bcb8f 
005bcb7a  push 0x5e05b0 
005bcb7f  push 0x40802c 
005bcb84  call dword ptr [0x5ea460] __vbaNew2
005bcb8a  mov eax, dword ptr [0x5e05b0] 
005bcb8f  mov edx, dword ptr [eax] 
005bcb91  push 0x40c928 
005bcb96  push 0 
005bcb98  push 4 
005bcb9a  push eax 
005bcb9b  call dword ptr [edx + 0x36c] 
005bcba1  push eax 
005bcba2  lea eax, [ebp - 0x48] 
005bcba5  push eax 
005bcba6  call edi 
005bcba8  push eax 
005bcba9  lea ecx, [ebp - 0xa0] 
005bcbaf  push ecx 
005bcbb0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005bcbb6  add esp, 0x10 
005bcbb9  push eax 
005bcbba  call dword ptr [0x5ea3d4] __vbaCastObjVar
005bcbc0  push eax 
005bcbc1  lea edx, [ebp - 0x4c] 
005bcbc4  push edx 
005bcbc5  call edi 
005bcbc7  mov esi, eax 
005bcbc9  mov eax, 2 
005bcbce  mov dword ptr [ebp - 0xc0], eax 
005bcbd4  mov dword ptr [ebp - 0xd0], eax 
005bcbda  lea eax, [ebp - 0x50] 
005bcbdd  push eax 
005bcbde  lea ecx, [ebp - 0x44] 
005bcbe1  push ecx 
005bcbe2  lea edx, [ebp - 0xc0] 
005bcbe8  push edx 
005bcbe9  lea eax, [ebp - 0x70] 
005bcbec  mov dword ptr [ebp - 0xb8], 1 
005bcbf6  mov dword ptr [ebp - 0xc8], 8 
005bcc00  mov ebx, dword ptr [esi] 
005bcc02  push eax 
005bcc03  call dword ptr [0x5ea2a8] __vbaVarSub
005bcc09  push eax 
005bcc0a  lea ecx, [ebp - 0xd0] 
005bcc10  push ecx 
005bcc11  lea edx, [ebp - 0x80] 
005bcc14  push edx 
005bcc15  call dword ptr [0x5ea414] __vbaVarMul
005bcc1b  push eax 
005bcc1c  lea eax, [ebp - 0x24] 
005bcc1f  push eax 
005bcc20  lea ecx, [ebp - 0x90] 
005bcc26  push ecx 
005bcc27  call dword ptr [0x5ea4b0] __vbaVarAdd
005bcc2d  push eax 
005bcc2e  push esi 
005bcc2f  call dword ptr [ebx + 0x24] 
005bcc32  test eax, eax 
005bcc34  jge 0x5bcc45 
005bcc36  push 0x24 
005bcc38  push 0x40c928 
005bcc3d  push esi 
005bcc3e  push eax 
005bcc3f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bcc45  mov eax, dword ptr [ebp - 0x50] 
005bcc48  mov edx, dword ptr [eax] 
005bcc4a  lea ecx, [ebp - 0x54] 
005bcc4d  push ecx 
005bcc4e  push eax 
005bcc4f  mov esi, eax 
005bcc51  call dword ptr [edx + 0x34] 
005bcc54  test eax, eax 
005bcc56  jge 0x5bcc67 
005bcc58  push 0x34 
005bcc5a  push 0x40c970 
005bcc5f  push esi 
005bcc60  push eax 
005bcc61  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bcc67  mov eax, dword ptr [ebp - 0x54] 
005bcc6a  mov esi, dword ptr [ebp - 0xfc] 
005bcc70  push eax 
005bcc71  lea edx, [ebp - 0x60] 
005bcc74  mov dword ptr [ebp - 0x54], 0 
005bcc7b  mov ebx, dword ptr [esi] 
005bcc7d  push edx 
005bcc7e  call edi 
005bcc80  push eax 
005bcc81  push esi 
005bcc82  call dword ptr [ebx + 0x64] 
005bcc85  test eax, eax 
005bcc87  jge 0x5bcc98 
005bcc89  push 0x64 
005bcc8b  push 0x40d8e0 
005bcc90  push esi 
005bcc91  push eax 
005bcc92  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bcc98  lea eax, [ebp - 0x5c] 
005bcc9b  push eax 
005bcc9c  lea ecx, [ebp - 0x60] 
005bcc9f  push ecx 
005bcca0  lea edx, [ebp - 0x58] 
005bcca3  push edx 
005bcca4  lea eax, [ebp - 0x50] 
005bcca7  push eax 
005bcca8  lea ecx, [ebp - 0x4c] 
005bccab  push ecx 
005bccac  lea edx, [ebp - 0x48] 
005bccaf  push edx 
005bccb0  push 6 
005bccb2  call dword ptr [0x5ea300] __vbaFreeObjList
005bccb8  add esp, 0x1c 
005bccbb  lea eax, [ebp - 0x90] 
005bccc1  push eax 
005bccc2  lea ecx, [ebp - 0xa0] 
005bccc8  push ecx 
005bccc9  push 2 
005bcccb  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bccd1  mov eax, dword ptr [0x5e05b0] 
005bccd6  add esp, 0xc 
005bccd9  test eax, eax 
005bccdb  jne 0x5bccf2 
005bccdd  push 0x5e05b0 
005bcce2  push 0x40802c 
005bcce7  call dword ptr [0x5ea460] __vbaNew2
005bcced  mov eax, dword ptr [0x5e05b0] 
005bccf2  mov edx, dword ptr [eax] 
005bccf4  push eax 
005bccf5  call dword ptr [edx + 0x320] 
005bccfb  push eax 
005bccfc  lea eax, [ebp - 0x58] 
005bccff  push eax 
005bcd00  call edi 
005bcd02  lea ecx, [ebp - 0x5c] 
005bcd05  push ecx 
005bcd06  mov esi, eax 
005bcd08  lea edx, [ebp - 0x24] 
005bcd0b  push edx 
005bcd0c  lea eax, [ebp - 0xe0] 
005bcd12  push eax 
005bcd13  lea ecx, [ebp - 0xb0] 
005bcd19  mov dword ptr [ebp - 0xd8], 1 
005bcd23  mov dword ptr [ebp - 0xe0], 2 
005bcd2d  mov ebx, dword ptr [esi] 
005bcd2f  push ecx 
005bcd30  call dword ptr [0x5ea2a8] __vbaVarSub
005bcd36  push eax 
005bcd37  call dword ptr [0x5ea450] __vbaI2Var
005bcd3d  push eax 
005bcd3e  push esi 
005bcd3f  call dword ptr [ebx + 0x40] 
005bcd42  test eax, eax 
005bcd44  jge 0x5bcd55 
005bcd46  push 0x40 
005bcd48  push 0x40dadc 
005bcd4d  push esi 
005bcd4e  push eax 
005bcd4f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bcd55  mov eax, dword ptr [0x5e05b0] 
005bcd5a  test eax, eax 
005bcd5c  mov edx, dword ptr [ebp - 0x5c] 
005bcd5f  mov dword ptr [ebp - 0xfc], edx 
005bcd65  jne 0x5bcd7c 
005bcd67  push 0x5e05b0 
005bcd6c  push 0x40802c 
005bcd71  call dword ptr [0x5ea460] __vbaNew2
005bcd77  mov eax, dword ptr [0x5e05b0] 
005bcd7c  mov ecx, dword ptr [eax] 
005bcd7e  push 0x40c928 
005bcd83  push 0 
005bcd85  push 4 
005bcd87  push eax 
005bcd88  call dword ptr [ecx + 0x36c] 
005bcd8e  push eax 
005bcd8f  lea edx, [ebp - 0x48] 
005bcd92  push edx 
005bcd93  call edi 
005bcd95  push eax 
005bcd96  lea eax, [ebp - 0xa0] 
005bcd9c  push eax 
005bcd9d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005bcda3  add esp, 0x10 
005bcda6  push eax 
005bcda7  call dword ptr [0x5ea3d4] __vbaCastObjVar
005bcdad  push eax 
005bcdae  lea ecx, [ebp - 0x4c] 
005bcdb1  push ecx 
005bcdb2  call edi 
005bcdb4  mov esi, eax 
005bcdb6  mov eax, 2 
005bcdbb  mov dword ptr [ebp - 0xc0], eax 
005bcdc1  mov dword ptr [ebp - 0xd0], eax 
005bcdc7  lea edx, [ebp - 0x50] 
005bcdca  push edx 
005bcdcb  lea eax, [ebp - 0x44] 
005bcdce  push eax 
005bcdcf  lea ecx, [ebp - 0xc0] 
005bcdd5  push ecx 
005bcdd6  lea edx, [ebp - 0x70] 
005bcdd9  mov dword ptr [ebp - 0xb8], 1 
005bcde3  mov dword ptr [ebp - 0xc8], 8 
005bcded  mov ebx, dword ptr [esi] 
005bcdef  push edx 
005bcdf0  call dword ptr [0x5ea2a8] __vbaVarSub
005bcdf6  push eax 
005bcdf7  lea eax, [ebp - 0xd0] 
005bcdfd  push eax 
005bcdfe  lea ecx, [ebp - 0x80] 
005bce01  push ecx 
005bce02  call dword ptr [0x5ea414] __vbaVarMul
005bce08  push eax 
005bce09  lea edx, [ebp - 0x24] 
005bce0c  push edx 
005bce0d  lea eax, [ebp - 0x90] 
005bce13  push eax 
005bce14  call dword ptr [0x5ea4b0] __vbaVarAdd
005bce1a  push eax 
005bce1b  push esi 
005bce1c  call dword ptr [ebx + 0x24] 
005bce1f  test eax, eax 
005bce21  jge 0x5bce32 
005bce23  push 0x24 
005bce25  push 0x40c928 
005bce2a  push esi 
005bce2b  push eax 
005bce2c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bce32  mov eax, dword ptr [ebp - 0x50] 
005bce35  mov ecx, dword ptr [eax] 
005bce37  lea edx, [ebp - 0x54] 
005bce3a  push edx 
005bce3b  push eax 
005bce3c  mov esi, eax 
005bce3e  call dword ptr [ecx + 0x34] 
005bce41  test eax, eax 
005bce43  jge 0x5bce54 
005bce45  push 0x34 
005bce47  push 0x40c970 
005bce4c  push esi 
005bce4d  push eax 
005bce4e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bce54  mov eax, dword ptr [ebp - 0x54] 
005bce57  mov esi, dword ptr [ebp - 0xfc] 
005bce5d  push eax 
005bce5e  lea eax, [ebp - 0x60] 
005bce61  mov dword ptr [ebp - 0x54], 0 
005bce68  mov ebx, dword ptr [esi] 
005bce6a  push eax 
005bce6b  call edi 
005bce6d  push eax 
005bce6e  push esi 
005bce6f  call dword ptr [ebx + 0x64] 
005bce72  test eax, eax 
005bce74  jge 0x5bce85 
005bce76  push 0x64 
005bce78  push 0x40d8e0 
005bce7d  push esi 
005bce7e  push eax 
005bce7f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bce85  lea ecx, [ebp - 0x5c] 
005bce88  push ecx 
005bce89  lea edx, [ebp - 0x60] 
005bce8c  push edx 
005bce8d  lea eax, [ebp - 0x58] 
005bce90  push eax 
005bce91  lea ecx, [ebp - 0x50] 
005bce94  push ecx 
005bce95  lea edx, [ebp - 0x4c] 
005bce98  push edx 
005bce99  lea eax, [ebp - 0x48] 
005bce9c  push eax 
005bce9d  push 6 
005bce9f  call dword ptr [0x5ea300] __vbaFreeObjList
005bcea5  add esp, 0x1c 
005bcea8  lea ecx, [ebp - 0x90] 
005bceae  push ecx 
005bceaf  lea edx, [ebp - 0xa0] 
005bceb5  push edx 
005bceb6  push 2 
005bceb8  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bcebe  add esp, 0xc 
005bcec1  lea eax, [ebp - 0x140] 
005bcec7  push eax 
005bcec8  lea ecx, [ebp - 0x130] 
005bcece  push ecx 
005bcecf  lea edx, [ebp - 0x24] 
005bced2  push edx 
005bced3  call dword ptr [0x5ea508] __vbaVarForNext
005bced9  xor ebx, ebx 
005bcedb  jmp 0x5bc705 
005bcee0  lea edx, [ebp - 0x44] 
005bcee3  lea ecx, [ebp - 0x150] 
005bcee9  call dword ptr [0x5ea4d0] __vbaVarCopy
005bceef  mov esi, dword ptr [0x5ea3c0] 
005bcef5  lea eax, [ebp - 0x150] 
005bcefb  push eax 
005bcefc  lea ecx, [ebp - 0xc0] 
005bcf02  mov ebx, 0x8002 
005bcf07  push ecx 
005bcf08  mov dword ptr [ebp - 0xb8], 1 
005bcf12  mov dword ptr [ebp - 0xc0], ebx 
005bcf18  call esi 
005bcf1a  test ax, ax 
005bcf1d  je 0x5bd2a4 
005bcf23  mov eax, dword ptr [0x5e05b0] 
005bcf28  test eax, eax 
005bcf2a  jne 0x5bcf41 
005bcf2c  push 0x5e05b0 
005bcf31  push 0x40802c 
005bcf36  call dword ptr [0x5ea460] __vbaNew2
005bcf3c  mov eax, dword ptr [0x5e05b0] 
005bcf41  mov edx, dword ptr [eax] 
005bcf43  push eax 
005bcf44  call dword ptr [edx + 0x308] 
005bcf4a  push eax 
005bcf4b  lea eax, [ebp - 0x48] 
005bcf4e  push eax 
005bcf4f  call edi 
005bcf51  mov esi, eax 
005bcf53  mov ecx, dword ptr [esi] 
005bcf55  push 0x410af4 
005bcf5a  push esi 
005bcf5b  call dword ptr [ecx + 0xfc] 
005bcf61  test eax, eax 
005bcf63  jge 0x5bcf7b 
005bcf65  mov ebx, dword ptr [0x5ea324] 
005bcf6b  push 0xfc 
005bcf70  push 0x4108fc 
005bcf75  push esi 
005bcf76  push eax 
005bcf77  call ebx 
005bcf79  jmp 0x5bcf81 
005bcf7b  mov ebx, dword ptr [0x5ea324] 
005bcf81  lea ecx, [ebp - 0x48] 
005bcf84  call dword ptr [0x5ea514] __vbaFreeObj
005bcf8a  mov eax, dword ptr [0x5e05b0] 
005bcf8f  test eax, eax 
005bcf91  jne 0x5bcfa8 
005bcf93  push 0x5e05b0 
005bcf98  push 0x40802c 
005bcf9d  call dword ptr [0x5ea460] __vbaNew2
005bcfa3  mov eax, dword ptr [0x5e05b0] 
005bcfa8  mov edx, dword ptr [eax] 
005bcfaa  push eax 
005bcfab  call dword ptr [edx + 0x320] 
005bcfb1  push eax 
005bcfb2  lea eax, [ebp - 0x48] 
005bcfb5  push eax 
005bcfb6  call edi 
005bcfb8  lea edx, [ebp - 0x4c] 
005bcfbb  push edx 
005bcfbc  mov esi, eax 
005bcfbe  mov ecx, dword ptr [esi] 
005bcfc0  push 0 
005bcfc2  push esi 
005bcfc3  call dword ptr [ecx + 0x40] 
005bcfc6  test eax, eax 
005bcfc8  jge 0x5bcfd5 
005bcfca  push 0x40 
005bcfcc  push 0x40dadc 
005bcfd1  push esi 
005bcfd2  push eax 
005bcfd3  call ebx 
005bcfd5  mov eax, dword ptr [ebp - 0x4c] 
005bcfd8  mov ecx, dword ptr [eax] 
005bcfda  push 0x4108c4 
005bcfdf  push eax 
005bcfe0  mov esi, eax 
005bcfe2  call dword ptr [ecx + 0x1bc] 
005bcfe8  test eax, eax 
005bcfea  jge 0x5bcffa 
005bcfec  push 0x1bc 
005bcff1  push 0x40d8e0 
005bcff6  push esi 
005bcff7  push eax 
005bcff8  call ebx 
005bcffa  lea edx, [ebp - 0x4c] 
005bcffd  push edx 
005bcffe  lea eax, [ebp - 0x48] 
005bd001  push eax 
005bd002  push 2 
005bd004  call dword ptr [0x5ea300] __vbaFreeObjList
005bd00a  mov eax, dword ptr [0x5e05b0] 
005bd00f  add esp, 0xc 
005bd012  test eax, eax 
005bd014  jne 0x5bd02b 
005bd016  push 0x5e05b0 
005bd01b  push 0x40802c 
005bd020  call dword ptr [0x5ea460] __vbaNew2
005bd026  mov eax, dword ptr [0x5e05b0] 
005bd02b  mov ecx, dword ptr [eax] 
005bd02d  push eax 
005bd02e  call dword ptr [ecx + 0x320] 
005bd034  push eax 
005bd035  lea edx, [ebp - 0x48] 
005bd038  push edx 
005bd039  call edi 
005bd03b  lea ecx, [ebp - 0x4c] 
005bd03e  push ecx 
005bd03f  mov esi, eax 
005bd041  mov eax, dword ptr [esi] 
005bd043  push 1 
005bd045  push esi 
005bd046  call dword ptr [eax + 0x40] 
005bd049  test eax, eax 
005bd04b  jge 0x5bd058 
005bd04d  push 0x40 
005bd04f  push 0x40dadc 
005bd054  push esi 
005bd055  push eax 
005bd056  call ebx 
005bd058  mov eax, dword ptr [ebp - 0x4c] 
005bd05b  mov edx, dword ptr [eax] 
005bd05d  push 0x4120d4 
005bd062  push eax 
005bd063  mov esi, eax 
005bd065  call dword ptr [edx + 0x1bc] 
005bd06b  test eax, eax 
005bd06d  jge 0x5bd07d 
005bd06f  push 0x1bc 
005bd074  push 0x40d8e0 
005bd079  push esi 
005bd07a  push eax 
005bd07b  call ebx 
005bd07d  lea eax, [ebp - 0x4c] 
005bd080  push eax 
005bd081  lea ecx, [ebp - 0x48] 
005bd084  push ecx 
005bd085  push 2 
005bd087  call dword ptr [0x5ea300] __vbaFreeObjList
005bd08d  mov eax, dword ptr [0x5e05b0] 
005bd092  add esp, 0xc 
005bd095  test eax, eax 
005bd097  jne 0x5bd0ae 
005bd099  push 0x5e05b0 
005bd09e  push 0x40802c 
005bd0a3  call dword ptr [0x5ea460] __vbaNew2
005bd0a9  mov eax, dword ptr [0x5e05b0] 
005bd0ae  mov edx, dword ptr [eax] 
005bd0b0  push eax 
005bd0b1  call dword ptr [edx + 0x320] 
005bd0b7  push eax 
005bd0b8  lea eax, [ebp - 0x48] 
005bd0bb  push eax 
005bd0bc  call edi 
005bd0be  lea edx, [ebp - 0x4c] 
005bd0c1  push edx 
005bd0c2  mov esi, eax 
005bd0c4  mov ecx, dword ptr [esi] 
005bd0c6  push 2 
005bd0c8  push esi 
005bd0c9  call dword ptr [ecx + 0x40] 
005bd0cc  test eax, eax 
005bd0ce  jge 0x5bd0db 
005bd0d0  push 0x40 
005bd0d2  push 0x40dadc 
005bd0d7  push esi 
005bd0d8  push eax 
005bd0d9  call ebx 
005bd0db  mov eax, dword ptr [ebp - 0x4c] 
005bd0de  mov ecx, dword ptr [eax] 
005bd0e0  push 0x412348 
005bd0e5  push eax 
005bd0e6  mov esi, eax 
005bd0e8  call dword ptr [ecx + 0x1bc] 
005bd0ee  test eax, eax 
005bd0f0  jge 0x5bd100 
005bd0f2  push 0x1bc 
005bd0f7  push 0x40d8e0 
005bd0fc  push esi 
005bd0fd  push eax 
005bd0fe  call ebx 
005bd100  lea edx, [ebp - 0x4c] 
005bd103  push edx 
005bd104  lea eax, [ebp - 0x48] 
005bd107  push eax 
005bd108  push 2 
005bd10a  call dword ptr [0x5ea300] __vbaFreeObjList
005bd110  mov eax, dword ptr [0x5e05b0] 
005bd115  add esp, 0xc 
005bd118  test eax, eax 
005bd11a  jne 0x5bd131 
005bd11c  push 0x5e05b0 
005bd121  push 0x40802c 
005bd126  call dword ptr [0x5ea460] __vbaNew2
005bd12c  mov eax, dword ptr [0x5e05b0] 
005bd131  mov ecx, dword ptr [eax] 
005bd133  push eax 
005bd134  call dword ptr [ecx + 0x320] 
005bd13a  push eax 
005bd13b  lea edx, [ebp - 0x48] 
005bd13e  push edx 
005bd13f  call edi 
005bd141  lea ecx, [ebp - 0x4c] 
005bd144  push ecx 
005bd145  mov esi, eax 
005bd147  mov eax, dword ptr [esi] 
005bd149  push 3 
005bd14b  push esi 
005bd14c  call dword ptr [eax + 0x40] 
005bd14f  test eax, eax 
005bd151  jge 0x5bd15e 
005bd153  push 0x40 
005bd155  push 0x40dadc 
005bd15a  push esi 
005bd15b  push eax 
005bd15c  call ebx 
005bd15e  mov eax, dword ptr [ebp - 0x4c] 
005bd161  mov edx, dword ptr [eax] 
005bd163  push 0x412304 
005bd168  push eax 
005bd169  mov esi, eax 
005bd16b  call dword ptr [edx + 0x1bc] 
005bd171  test eax, eax 
005bd173  jge 0x5bd183 
005bd175  push 0x1bc 
005bd17a  push 0x40d8e0 
005bd17f  push esi 
005bd180  push eax 
005bd181  call ebx 
005bd183  lea eax, [ebp - 0x4c] 
005bd186  push eax 
005bd187  lea ecx, [ebp - 0x48] 
005bd18a  push ecx 
005bd18b  push 2 
005bd18d  call dword ptr [0x5ea300] __vbaFreeObjList
005bd193  mov eax, dword ptr [0x5e05b0] 
005bd198  add esp, 0xc 
005bd19b  test eax, eax 
005bd19d  jne 0x5bd1b4 
005bd19f  push 0x5e05b0 
005bd1a4  push 0x40802c 
005bd1a9  call dword ptr [0x5ea460] __vbaNew2
005bd1af  mov eax, dword ptr [0x5e05b0] 
005bd1b4  mov edx, dword ptr [eax] 
005bd1b6  push eax 
005bd1b7  call dword ptr [edx + 0x340] 
005bd1bd  push eax 
005bd1be  lea eax, [ebp - 0x48] 
005bd1c1  push eax 
005bd1c2  call edi 
005bd1c4  lea edx, [ebp - 0x4c] 
005bd1c7  push edx 
005bd1c8  mov esi, eax 
005bd1ca  mov ecx, dword ptr [esi] 
005bd1cc  push 0 
005bd1ce  push esi 
005bd1cf  call dword ptr [ecx + 0x40] 
005bd1d2  test eax, eax 
005bd1d4  jge 0x5bd1e1 
005bd1d6  push 0x40 
005bd1d8  push 0x40dadc 
005bd1dd  push esi 
005bd1de  push eax 
005bd1df  call ebx 
005bd1e1  mov eax, dword ptr [ebp - 0x4c] 
005bd1e4  mov ecx, dword ptr [eax] 
005bd1e6  push -1 
005bd1e8  push eax 
005bd1e9  mov esi, eax 
005bd1eb  call dword ptr [ecx + 0x8c] 
005bd1f1  test eax, eax 
005bd1f3  jge 0x5bd203 
005bd1f5  push 0x8c 
005bd1fa  push 0x40c980 
005bd1ff  push esi 
005bd200  push eax 
005bd201  call ebx 
005bd203  lea edx, [ebp - 0x4c] 
005bd206  push edx 
005bd207  lea eax, [ebp - 0x48] 
005bd20a  push eax 
005bd20b  push 2 
005bd20d  call dword ptr [0x5ea300] __vbaFreeObjList
005bd213  mov eax, dword ptr [0x5e05b0] 
005bd218  add esp, 0xc 
005bd21b  test eax, eax 
005bd21d  jne 0x5bd234 
005bd21f  push 0x5e05b0 
005bd224  push 0x40802c 
005bd229  call dword ptr [0x5ea460] __vbaNew2
005bd22f  mov eax, dword ptr [0x5e05b0] 
005bd234  mov ecx, dword ptr [eax] 
005bd236  push eax 
005bd237  call dword ptr [ecx + 0x340] 
005bd23d  push eax 
005bd23e  lea edx, [ebp - 0x48] 
005bd241  push edx 
005bd242  call edi 
005bd244  lea ecx, [ebp - 0x4c] 
005bd247  push ecx 
005bd248  mov esi, eax 
005bd24a  mov eax, dword ptr [esi] 
005bd24c  push 1 
005bd24e  push esi 
005bd24f  call dword ptr [eax + 0x40] 
005bd252  test eax, eax 
005bd254  jge 0x5bd261 
005bd256  push 0x40 
005bd258  push 0x40dadc 
005bd25d  push esi 
005bd25e  push eax 
005bd25f  call ebx 
005bd261  mov eax, dword ptr [ebp - 0x4c] 
005bd264  mov edx, dword ptr [eax] 
005bd266  push -1 
005bd268  push eax 
005bd269  mov esi, eax 
005bd26b  call dword ptr [edx + 0x8c] 
005bd271  test eax, eax 
005bd273  jge 0x5bd283 
005bd275  push 0x8c 
005bd27a  push 0x40c980 
005bd27f  push esi 
005bd280  push eax 
005bd281  call ebx 
005bd283  lea eax, [ebp - 0x4c] 
005bd286  push eax 
005bd287  lea ecx, [ebp - 0x48] 
005bd28a  push ecx 
005bd28b  push 2 
005bd28d  call dword ptr [0x5ea300] __vbaFreeObjList
005bd293  add esp, 0xc 
005bd296  mov word ptr [0x5e072c], 1 
005bd29f  jmp 0x5bd9ea 
005bd2a4  lea edx, [ebp - 0x150] 
005bd2aa  push edx 
005bd2ab  lea eax, [ebp - 0xc0] 
005bd2b1  push eax 
005bd2b2  mov dword ptr [ebp - 0xb8], 2 
005bd2bc  mov dword ptr [ebp - 0xc0], ebx 
005bd2c2  call esi 
005bd2c4  test ax, ax 
005bd2c7  je 0x5bd64e 
005bd2cd  mov eax, dword ptr [0x5e05b0] 
005bd2d2  test eax, eax 
005bd2d4  jne 0x5bd2eb 
005bd2d6  push 0x5e05b0 
005bd2db  push 0x40802c 
005bd2e0  call dword ptr [0x5ea460] __vbaNew2
005bd2e6  mov eax, dword ptr [0x5e05b0] 
005bd2eb  mov ecx, dword ptr [eax] 
005bd2ed  push eax 
005bd2ee  call dword ptr [ecx + 0x308] 
005bd2f4  push eax 
005bd2f5  lea edx, [ebp - 0x48] 
005bd2f8  push edx 
005bd2f9  call edi 
005bd2fb  mov esi, eax 
005bd2fd  mov eax, dword ptr [esi] 
005bd2ff  push 0x410b50 
005bd304  push esi 
005bd305  call dword ptr [eax + 0xfc] 
005bd30b  test eax, eax 
005bd30d  jge 0x5bd325 
005bd30f  mov ebx, dword ptr [0x5ea324] 
005bd315  push 0xfc 
005bd31a  push 0x4108fc 
005bd31f  push esi 
005bd320  push eax 
005bd321  call ebx 
005bd323  jmp 0x5bd32b 
005bd325  mov ebx, dword ptr [0x5ea324] 
005bd32b  lea ecx, [ebp - 0x48] 
005bd32e  call dword ptr [0x5ea514] __vbaFreeObj
005bd334  mov eax, dword ptr [0x5e05b0] 
005bd339  test eax, eax 
005bd33b  jne 0x5bd352 
005bd33d  push 0x5e05b0 
005bd342  push 0x40802c 
005bd347  call dword ptr [0x5ea460] __vbaNew2
005bd34d  mov eax, dword ptr [0x5e05b0] 
005bd352  mov ecx, dword ptr [eax] 
005bd354  push eax 
005bd355  call dword ptr [ecx + 0x320] 
005bd35b  push eax 
005bd35c  lea edx, [ebp - 0x48] 
005bd35f  push edx 
005bd360  call edi 
005bd362  lea ecx, [ebp - 0x4c] 
005bd365  push ecx 
005bd366  mov esi, eax 
005bd368  mov eax, dword ptr [esi] 
005bd36a  push 0 
005bd36c  push esi 
005bd36d  call dword ptr [eax + 0x40] 
005bd370  test eax, eax 
005bd372  jge 0x5bd37f 
005bd374  push 0x40 
005bd376  push 0x40dadc 
005bd37b  push esi 
005bd37c  push eax 
005bd37d  call ebx 
005bd37f  mov eax, dword ptr [ebp - 0x4c] 
005bd382  mov edx, dword ptr [eax] 
005bd384  push 0x412394 
005bd389  push eax 
005bd38a  mov esi, eax 
005bd38c  call dword ptr [edx + 0x1bc] 
005bd392  test eax, eax 
005bd394  jge 0x5bd3a4 
005bd396  push 0x1bc 
005bd39b  push 0x40d8e0 
005bd3a0  push esi 
005bd3a1  push eax 
005bd3a2  call ebx 
005bd3a4  lea eax, [ebp - 0x4c] 
005bd3a7  push eax 
005bd3a8  lea ecx, [ebp - 0x48] 
005bd3ab  push ecx 
005bd3ac  push 2 
005bd3ae  call dword ptr [0x5ea300] __vbaFreeObjList
005bd3b4  mov eax, dword ptr [0x5e05b0] 
005bd3b9  add esp, 0xc 
005bd3bc  test eax, eax 
005bd3be  jne 0x5bd3d5 
005bd3c0  push 0x5e05b0 
005bd3c5  push 0x40802c 
005bd3ca  call dword ptr [0x5ea460] __vbaNew2
005bd3d0  mov eax, dword ptr [0x5e05b0] 
005bd3d5  mov edx, dword ptr [eax] 
005bd3d7  push eax 
005bd3d8  call dword ptr [edx + 0x320] 
005bd3de  push eax 
005bd3df  lea eax, [ebp - 0x48] 
005bd3e2  push eax 
005bd3e3  call edi 
005bd3e5  lea edx, [ebp - 0x4c] 
005bd3e8  push edx 
005bd3e9  mov esi, eax 
005bd3eb  mov ecx, dword ptr [esi] 
005bd3ed  push 1 
005bd3ef  push esi 
005bd3f0  call dword ptr [ecx + 0x40] 
005bd3f3  test eax, eax 
005bd3f5  jge 0x5bd402 
005bd3f7  push 0x40 
005bd3f9  push 0x40dadc 
005bd3fe  push esi 
005bd3ff  push eax 
005bd400  call ebx 
005bd402  mov eax, dword ptr [ebp - 0x4c] 
005bd405  mov ecx, dword ptr [eax] 
005bd407  push 0x41206c 
005bd40c  push eax 
005bd40d  mov esi, eax 
005bd40f  call dword ptr [ecx + 0x1bc] 
005bd415  test eax, eax 
005bd417  jge 0x5bd427 
005bd419  push 0x1bc 
005bd41e  push 0x40d8e0 
005bd423  push esi 
005bd424  push eax 
005bd425  call ebx 
005bd427  lea edx, [ebp - 0x4c] 
005bd42a  push edx 
005bd42b  lea eax, [ebp - 0x48] 
005bd42e  push eax 
005bd42f  push 2 
005bd431  call dword ptr [0x5ea300] __vbaFreeObjList
005bd437  mov eax, dword ptr [0x5e05b0] 
005bd43c  add esp, 0xc 
005bd43f  test eax, eax 
005bd441  jne 0x5bd458 
005bd443  push 0x5e05b0 
005bd448  push 0x40802c 
005bd44d  call dword ptr [0x5ea460] __vbaNew2
005bd453  mov eax, dword ptr [0x5e05b0] 
005bd458  mov ecx, dword ptr [eax] 
005bd45a  push eax 
005bd45b  call dword ptr [ecx + 0x320] 
005bd461  push eax 
005bd462  lea edx, [ebp - 0x48] 
005bd465  push edx 
005bd466  call edi 
005bd468  lea ecx, [ebp - 0x4c] 
005bd46b  push ecx 
005bd46c  mov esi, eax 
005bd46e  mov eax, dword ptr [esi] 
005bd470  push 2 
005bd472  push esi 
005bd473  call dword ptr [eax + 0x40] 
005bd476  test eax, eax 
005bd478  jge 0x5bd485 
005bd47a  push 0x40 
005bd47c  push 0x40dadc 
005bd481  push esi 
005bd482  push eax 
005bd483  call ebx 
005bd485  mov eax, dword ptr [ebp - 0x4c] 
005bd488  mov edx, dword ptr [eax] 
005bd48a  push 0x412374 
005bd48f  push eax 
005bd490  mov esi, eax 
005bd492  call dword ptr [edx + 0x1bc] 
005bd498  test eax, eax 
005bd49a  jge 0x5bd4aa 
005bd49c  push 0x1bc 
005bd4a1  push 0x40d8e0 
005bd4a6  push esi 
005bd4a7  push eax 
005bd4a8  call ebx 
005bd4aa  lea eax, [ebp - 0x4c] 
005bd4ad  push eax 
005bd4ae  lea ecx, [ebp - 0x48] 
005bd4b1  push ecx 
005bd4b2  push 2 
005bd4b4  call dword ptr [0x5ea300] __vbaFreeObjList
005bd4ba  mov eax, dword ptr [0x5e05b0] 
005bd4bf  add esp, 0xc 
005bd4c2  test eax, eax 
005bd4c4  jne 0x5bd4db 
005bd4c6  push 0x5e05b0 
005bd4cb  push 0x40802c 
005bd4d0  call dword ptr [0x5ea460] __vbaNew2
005bd4d6  mov eax, dword ptr [0x5e05b0] 
005bd4db  mov edx, dword ptr [eax] 
005bd4dd  push eax 
005bd4de  call dword ptr [edx + 0x320] 
005bd4e4  push eax 
005bd4e5  lea eax, [ebp - 0x48] 
005bd4e8  push eax 
005bd4e9  call edi 
005bd4eb  lea edx, [ebp - 0x4c] 
005bd4ee  push edx 
005bd4ef  mov esi, eax 
005bd4f1  mov ecx, dword ptr [esi] 
005bd4f3  push 3 
005bd4f5  push esi 
005bd4f6  call dword ptr [ecx + 0x40] 
005bd4f9  test eax, eax 
005bd4fb  jge 0x5bd508 
005bd4fd  push 0x40 
005bd4ff  push 0x40dadc 
005bd504  push esi 
005bd505  push eax 
005bd506  call ebx 
005bd508  mov eax, dword ptr [ebp - 0x4c] 
005bd50b  mov ecx, dword ptr [eax] 
005bd50d  push 0x4123a8 
005bd512  push eax 
005bd513  mov esi, eax 
005bd515  call dword ptr [ecx + 0x1bc] 
005bd51b  test eax, eax 
005bd51d  jge 0x5bd52d 
005bd51f  push 0x1bc 
005bd524  push 0x40d8e0 
005bd529  push esi 
005bd52a  push eax 
005bd52b  call ebx 
005bd52d  lea edx, [ebp - 0x4c] 
005bd530  push edx 
005bd531  lea eax, [ebp - 0x48] 
005bd534  push eax 
005bd535  push 2 
005bd537  call dword ptr [0x5ea300] __vbaFreeObjList
005bd53d  mov eax, dword ptr [0x5e05b0] 
005bd542  add esp, 0xc 
005bd545  test eax, eax 
005bd547  jne 0x5bd55e 
005bd549  push 0x5e05b0 
005bd54e  push 0x40802c 
005bd553  call dword ptr [0x5ea460] __vbaNew2
005bd559  mov eax, dword ptr [0x5e05b0] 
005bd55e  mov ecx, dword ptr [eax] 
005bd560  push eax 
005bd561  call dword ptr [ecx + 0x340] 
005bd567  push eax 
005bd568  lea edx, [ebp - 0x48] 
005bd56b  push edx 
005bd56c  call edi 
005bd56e  lea ecx, [ebp - 0x4c] 
005bd571  push ecx 
005bd572  mov esi, eax 
005bd574  mov eax, dword ptr [esi] 
005bd576  push 0 
005bd578  push esi 
005bd579  call dword ptr [eax + 0x40] 
005bd57c  test eax, eax 
005bd57e  jge 0x5bd58b 
005bd580  push 0x40 
005bd582  push 0x40dadc 
005bd587  push esi 
005bd588  push eax 
005bd589  call ebx 
005bd58b  mov eax, dword ptr [ebp - 0x4c] 
005bd58e  mov edx, dword ptr [eax] 
005bd590  push -1 
005bd592  push eax 
005bd593  mov esi, eax 
005bd595  call dword ptr [edx + 0x8c] 
005bd59b  test eax, eax 
005bd59d  jge 0x5bd5ad 
005bd59f  push 0x8c 
005bd5a4  push 0x40c980 
005bd5a9  push esi 
005bd5aa  push eax 
005bd5ab  call ebx 
005bd5ad  lea eax, [ebp - 0x4c] 
005bd5b0  push eax 
005bd5b1  lea ecx, [ebp - 0x48] 
005bd5b4  push ecx 
005bd5b5  push 2 
005bd5b7  call dword ptr [0x5ea300] __vbaFreeObjList
005bd5bd  mov eax, dword ptr [0x5e05b0] 
005bd5c2  add esp, 0xc 
005bd5c5  test eax, eax 
005bd5c7  jne 0x5bd5de 
005bd5c9  push 0x5e05b0 
005bd5ce  push 0x40802c 
005bd5d3  call dword ptr [0x5ea460] __vbaNew2
005bd5d9  mov eax, dword ptr [0x5e05b0] 
005bd5de  mov edx, dword ptr [eax] 
005bd5e0  push eax 
005bd5e1  call dword ptr [edx + 0x340] 
005bd5e7  push eax 
005bd5e8  lea eax, [ebp - 0x48] 
005bd5eb  push eax 
005bd5ec  call edi 
005bd5ee  lea edx, [ebp - 0x4c] 
005bd5f1  push edx 
005bd5f2  mov esi, eax 
005bd5f4  mov ecx, dword ptr [esi] 
005bd5f6  push 1 
005bd5f8  push esi 
005bd5f9  call dword ptr [ecx + 0x40] 
005bd5fc  test eax, eax 
005bd5fe  jge 0x5bd60b 
005bd600  push 0x40 
005bd602  push 0x40dadc 
005bd607  push esi 
005bd608  push eax 
005bd609  call ebx 
005bd60b  mov eax, dword ptr [ebp - 0x4c] 
005bd60e  mov ecx, dword ptr [eax] 
005bd610  push -1 
005bd612  push eax 
005bd613  mov esi, eax 
005bd615  call dword ptr [ecx + 0x8c] 
005bd61b  test eax, eax 
005bd61d  jge 0x5bd62d 
005bd61f  push 0x8c 
005bd624  push 0x40c980 
005bd629  push esi 
005bd62a  push eax 
005bd62b  call ebx 
005bd62d  lea edx, [ebp - 0x4c] 
005bd630  push edx 
005bd631  lea eax, [ebp - 0x48] 
005bd634  push eax 
005bd635  push 2 
005bd637  call dword ptr [0x5ea300] __vbaFreeObjList
005bd63d  add esp, 0xc 
005bd640  mov word ptr [0x5e072c], 2 
005bd649  jmp 0x5bd9ea 
005bd64e  lea ecx, [ebp - 0x150] 
005bd654  push ecx 
005bd655  lea edx, [ebp - 0xc0] 
005bd65b  push edx 
005bd65c  mov dword ptr [ebp - 0xb8], 3 
005bd666  mov dword ptr [ebp - 0xc0], ebx 
005bd66c  call esi 
005bd66e  test ax, ax 
005bd671  je 0x5bd9ea 
005bd677  mov eax, dword ptr [0x5e05b0] 
005bd67c  test eax, eax 
005bd67e  jne 0x5bd695 
005bd680  push 0x5e05b0 
005bd685  push 0x40802c 
005bd68a  call dword ptr [0x5ea460] __vbaNew2
005bd690  mov eax, dword ptr [0x5e05b0] 
005bd695  mov ecx, dword ptr [eax] 
005bd697  push eax 
005bd698  call dword ptr [ecx + 0x308] 
005bd69e  push eax 
005bd69f  lea edx, [ebp - 0x48] 
005bd6a2  push edx 
005bd6a3  call edi 
005bd6a5  mov esi, eax 
005bd6a7  mov eax, dword ptr [esi] 
005bd6a9  push 0x410ad8 
005bd6ae  push esi 
005bd6af  call dword ptr [eax + 0xfc] 
005bd6b5  test eax, eax 
005bd6b7  jge 0x5bd6cf 
005bd6b9  mov ebx, dword ptr [0x5ea324] 
005bd6bf  push 0xfc 
005bd6c4  push 0x4108fc 
005bd6c9  push esi 
005bd6ca  push eax 
005bd6cb  call ebx 
005bd6cd  jmp 0x5bd6d5 
005bd6cf  mov ebx, dword ptr [0x5ea324] 
005bd6d5  lea ecx, [ebp - 0x48] 
005bd6d8  call dword ptr [0x5ea514] __vbaFreeObj
005bd6de  mov eax, dword ptr [0x5e05b0] 
005bd6e3  test eax, eax 
005bd6e5  jne 0x5bd6fc 
005bd6e7  push 0x5e05b0 
005bd6ec  push 0x40802c 
005bd6f1  call dword ptr [0x5ea460] __vbaNew2
005bd6f7  mov eax, dword ptr [0x5e05b0] 
005bd6fc  mov ecx, dword ptr [eax] 
005bd6fe  push eax 
005bd6ff  call dword ptr [ecx + 0x320] 
005bd705  push eax 
005bd706  lea edx, [ebp - 0x48] 
005bd709  push edx 
005bd70a  call edi 
005bd70c  lea ecx, [ebp - 0x4c] 
005bd70f  push ecx 
005bd710  mov esi, eax 
005bd712  mov eax, dword ptr [esi] 
005bd714  push 0 
005bd716  push esi 
005bd717  call dword ptr [eax + 0x40] 
005bd71a  test eax, eax 
005bd71c  jge 0x5bd729 
005bd71e  push 0x40 
005bd720  push 0x40dadc 
005bd725  push esi 
005bd726  push eax 
005bd727  call ebx 
005bd729  mov eax, dword ptr [ebp - 0x4c] 
005bd72c  mov edx, dword ptr [eax] 
005bd72e  push 0x410938 
005bd733  push eax 
005bd734  mov esi, eax 
005bd736  call dword ptr [edx + 0x1bc] 
005bd73c  test eax, eax 
005bd73e  jge 0x5bd74e 
005bd740  push 0x1bc 
005bd745  push 0x40d8e0 
005bd74a  push esi 
005bd74b  push eax 
005bd74c  call ebx 
005bd74e  lea eax, [ebp - 0x4c] 
005bd751  push eax 
005bd752  lea ecx, [ebp - 0x48] 
005bd755  push ecx 
005bd756  push 2 
005bd758  call dword ptr [0x5ea300] __vbaFreeObjList
005bd75e  mov eax, dword ptr [0x5e05b0] 
005bd763  add esp, 0xc 
005bd766  test eax, eax 
005bd768  jne 0x5bd77f 
005bd76a  push 0x5e05b0 
005bd76f  push 0x40802c 
005bd774  call dword ptr [0x5ea460] __vbaNew2
005bd77a  mov eax, dword ptr [0x5e05b0] 
005bd77f  mov edx, dword ptr [eax] 
005bd781  push eax 
005bd782  call dword ptr [edx + 0x320] 
005bd788  push eax 
005bd789  lea eax, [ebp - 0x48] 
005bd78c  push eax 
005bd78d  call edi 
005bd78f  lea edx, [ebp - 0x4c] 
005bd792  push edx 
005bd793  mov esi, eax 
005bd795  mov ecx, dword ptr [esi] 
005bd797  push 1 
005bd799  push esi 
005bd79a  call dword ptr [ecx + 0x40] 
005bd79d  test eax, eax 
005bd79f  jge 0x5bd7ac 
005bd7a1  push 0x40 
005bd7a3  push 0x40dadc 
005bd7a8  push esi 
005bd7a9  push eax 
005bd7aa  call ebx 
005bd7ac  mov eax, dword ptr [ebp - 0x4c] 
005bd7af  mov ecx, dword ptr [eax] 
005bd7b1  push 0x4123e0 
005bd7b6  push eax 
005bd7b7  mov esi, eax 
005bd7b9  call dword ptr [ecx + 0x1bc] 
005bd7bf  test eax, eax 
005bd7c1  jge 0x5bd7d1 
005bd7c3  push 0x1bc 
005bd7c8  push 0x40d8e0 
005bd7cd  push esi 
005bd7ce  push eax 
005bd7cf  call ebx 
005bd7d1  lea edx, [ebp - 0x4c] 
005bd7d4  push edx 
005bd7d5  lea eax, [ebp - 0x48] 
005bd7d8  push eax 
005bd7d9  push 2 
005bd7db  call dword ptr [0x5ea300] __vbaFreeObjList
005bd7e1  mov eax, dword ptr [0x5e05b0] 
005bd7e6  add esp, 0xc 
005bd7e9  test eax, eax 
005bd7eb  jne 0x5bd802 
005bd7ed  push 0x5e05b0 
005bd7f2  push 0x40802c 
005bd7f7  call dword ptr [0x5ea460] __vbaNew2
005bd7fd  mov eax, dword ptr [0x5e05b0] 
005bd802  mov ecx, dword ptr [eax] 
005bd804  push eax 
005bd805  call dword ptr [ecx + 0x320] 
005bd80b  push eax 
005bd80c  lea edx, [ebp - 0x48] 
005bd80f  push edx 
005bd810  call edi 
005bd812  lea ecx, [ebp - 0x4c] 
005bd815  push ecx 
005bd816  mov esi, eax 
005bd818  mov eax, dword ptr [esi] 
005bd81a  push 2 
005bd81c  push esi 
005bd81d  call dword ptr [eax + 0x40] 
005bd820  test eax, eax 
005bd822  jge 0x5bd82f 
005bd824  push 0x40 
005bd826  push 0x40dadc 
005bd82b  push esi 
005bd82c  push eax 
005bd82d  call ebx 
005bd82f  mov eax, dword ptr [ebp - 0x4c] 
005bd832  mov edx, dword ptr [eax] 
005bd834  push 0x410c44 
005bd839  push eax 
005bd83a  mov esi, eax 
005bd83c  call dword ptr [edx + 0x1bc] 
005bd842  test eax, eax 
005bd844  jge 0x5bd854 
005bd846  push 0x1bc 
005bd84b  push 0x40d8e0 
005bd850  push esi 
005bd851  push eax 
005bd852  call ebx 
005bd854  lea eax, [ebp - 0x4c] 
005bd857  push eax 
005bd858  lea ecx, [ebp - 0x48] 
005bd85b  push ecx 
005bd85c  push 2 
005bd85e  call dword ptr [0x5ea300] __vbaFreeObjList
005bd864  mov eax, dword ptr [0x5e05b0] 
005bd869  add esp, 0xc 
005bd86c  test eax, eax 
005bd86e  jne 0x5bd885 
005bd870  push 0x5e05b0 
005bd875  push 0x40802c 
005bd87a  call dword ptr [0x5ea460] __vbaNew2
005bd880  mov eax, dword ptr [0x5e05b0] 
005bd885  mov edx, dword ptr [eax] 
005bd887  push eax 
005bd888  call dword ptr [edx + 0x320] 
005bd88e  push eax 
005bd88f  lea eax, [ebp - 0x48] 
005bd892  push eax 
005bd893  call edi 
005bd895  lea edx, [ebp - 0x4c] 
005bd898  push edx 
005bd899  mov esi, eax 
005bd89b  mov ecx, dword ptr [esi] 
005bd89d  push 3 
005bd89f  push esi 
005bd8a0  call dword ptr [ecx + 0x40] 
005bd8a3  test eax, eax 
005bd8a5  jge 0x5bd8b2 
005bd8a7  push 0x40 
005bd8a9  push 0x40dadc 
005bd8ae  push esi 
005bd8af  push eax 
005bd8b0  call ebx 
005bd8b2  mov eax, dword ptr [ebp - 0x4c] 
005bd8b5  mov ecx, dword ptr [eax] 
005bd8b7  push 0x410c54 
005bd8bc  push eax 
005bd8bd  mov esi, eax 
005bd8bf  call dword ptr [ecx + 0x1bc] 
005bd8c5  test eax, eax 
005bd8c7  jge 0x5bd8d7 
005bd8c9  push 0x1bc 
005bd8ce  push 0x40d8e0 
005bd8d3  push esi 
005bd8d4  push eax 
005bd8d5  call ebx 
005bd8d7  lea edx, [ebp - 0x4c] 
005bd8da  push edx 
005bd8db  lea eax, [ebp - 0x48] 
005bd8de  push eax 
005bd8df  push 2 
005bd8e1  call dword ptr [0x5ea300] __vbaFreeObjList
005bd8e7  mov eax, dword ptr [0x5e05b0] 
005bd8ec  add esp, 0xc 
005bd8ef  test eax, eax 
005bd8f1  jne 0x5bd908 
005bd8f3  push 0x5e05b0 
005bd8f8  push 0x40802c 
005bd8fd  call dword ptr [0x5ea460] __vbaNew2
005bd903  mov eax, dword ptr [0x5e05b0] 
005bd908  mov ecx, dword ptr [eax] 
005bd90a  push eax 
005bd90b  call dword ptr [ecx + 0x340] 
005bd911  push eax 
005bd912  lea edx, [ebp - 0x48] 
005bd915  push edx 
005bd916  call edi 
005bd918  lea ecx, [ebp - 0x4c] 
005bd91b  push ecx 
005bd91c  mov esi, eax 
005bd91e  mov eax, dword ptr [esi] 
005bd920  push 0 
005bd922  push esi 
005bd923  call dword ptr [eax + 0x40] 
005bd926  test eax, eax 
005bd928  jge 0x5bd935 
005bd92a  push 0x40 
005bd92c  push 0x40dadc 
005bd931  push esi 
005bd932  push eax 
005bd933  call ebx 
005bd935  mov eax, dword ptr [ebp - 0x4c] 
005bd938  mov edx, dword ptr [eax] 
005bd93a  push 0 
005bd93c  push eax 
005bd93d  mov esi, eax 
005bd93f  call dword ptr [edx + 0x8c] 
005bd945  test eax, eax 
005bd947  jge 0x5bd957 
005bd949  push 0x8c 
005bd94e  push 0x40c980 
005bd953  push esi 
005bd954  push eax 
005bd955  call ebx 
005bd957  lea eax, [ebp - 0x4c] 
005bd95a  push eax 
005bd95b  lea ecx, [ebp - 0x48] 
005bd95e  push ecx 
005bd95f  push 2 
005bd961  call dword ptr [0x5ea300] __vbaFreeObjList
005bd967  mov eax, dword ptr [0x5e05b0] 
005bd96c  add esp, 0xc 
005bd96f  test eax, eax 
005bd971  jne 0x5bd988 
005bd973  push 0x5e05b0 
005bd978  push 0x40802c 
005bd97d  call dword ptr [0x5ea460] __vbaNew2
005bd983  mov eax, dword ptr [0x5e05b0] 
005bd988  mov edx, dword ptr [eax] 
005bd98a  push eax 
005bd98b  call dword ptr [edx + 0x340] 
005bd991  push eax 
005bd992  lea eax, [ebp - 0x48] 
005bd995  push eax 
005bd996  call edi 
005bd998  lea edx, [ebp - 0x4c] 
005bd99b  push edx 
005bd99c  mov esi, eax 
005bd99e  mov ecx, dword ptr [esi] 
005bd9a0  push 1 
005bd9a2  push esi 
005bd9a3  call dword ptr [ecx + 0x40] 
005bd9a6  test eax, eax 
005bd9a8  jge 0x5bd9b5 
005bd9aa  push 0x40 
005bd9ac  push 0x40dadc 
005bd9b1  push esi 
005bd9b2  push eax 
005bd9b3  call ebx 
005bd9b5  mov eax, dword ptr [ebp - 0x4c] 
005bd9b8  mov ecx, dword ptr [eax] 
005bd9ba  push 0 
005bd9bc  push eax 
005bd9bd  mov esi, eax 
005bd9bf  call dword ptr [ecx + 0x8c] 
005bd9c5  test eax, eax 
005bd9c7  jge 0x5bd9d7 
005bd9c9  push 0x8c 
005bd9ce  push 0x40c980 
005bd9d3  push esi 
005bd9d4  push eax 
005bd9d5  call ebx 
005bd9d7  lea edx, [ebp - 0x4c] 
005bd9da  push edx 
005bd9db  lea eax, [ebp - 0x48] 
005bd9de  push eax 
005bd9df  push 2 
005bd9e1  call dword ptr [0x5ea300] __vbaFreeObjList
005bd9e7  add esp, 0xc 
005bd9ea  mov eax, 2 
005bd9ef  lea ecx, [ebp - 0xc0] 
005bd9f5  push ecx 
005bd9f6  mov dword ptr [ebp - 0xc0], eax 
005bd9fc  mov dword ptr [ebp - 0xd0], eax 
005bda02  mov dword ptr [ebp - 0xe0], eax 
005bda08  lea edx, [ebp - 0xd0] 
005bda0e  push edx 
005bda0f  lea eax, [ebp - 0xe0] 
005bda15  push eax 
005bda16  lea ecx, [ebp - 0x170] 
005bda1c  push ecx 
005bda1d  lea edx, [ebp - 0x160] 
005bda23  push edx 
005bda24  lea eax, [ebp - 0x24] 
005bda27  push eax 
005bda28  mov dword ptr [ebp - 0xb8], 1 
005bda32  mov dword ptr [ebp - 0xc8], 3 
005bda3c  mov dword ptr [ebp - 0xd8], 0 
005bda46  call dword ptr [0x5ea340] __vbaVarForInit
005bda4c  mov ebx, dword ptr [0x5ea460] 
005bda52  test eax, eax 
005bda54  mov eax, dword ptr [0x5e05b0] 
005bda59  je 0x5bdb04 
005bda5f  test eax, eax 
005bda61  jne 0x5bda74 
005bda63  push 0x5e05b0 
005bda68  push 0x40802c 
005bda6d  call ebx 
005bda6f  mov eax, dword ptr [0x5e05b0] 
005bda74  mov ecx, dword ptr [eax] 
005bda76  push eax 
005bda77  call dword ptr [ecx + 0x320] 
005bda7d  push eax 
005bda7e  lea edx, [ebp - 0x48] 
005bda81  push edx 
005bda82  call edi 
005bda84  mov esi, eax 
005bda86  mov ebx, dword ptr [esi] 
005bda88  lea eax, [ebp - 0x4c] 
005bda8b  push eax 
005bda8c  lea ecx, [ebp - 0x24] 
005bda8f  push ecx 
005bda90  call dword ptr [0x5ea450] __vbaI2Var
005bda96  push eax 
005bda97  push esi 
005bda98  call dword ptr [ebx + 0x40] 
005bda9b  test eax, eax 
005bda9d  jge 0x5bdaae 
005bda9f  push 0x40 
005bdaa1  push 0x40dadc 
005bdaa6  push esi 
005bdaa7  push eax 
005bdaa8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bdaae  mov eax, dword ptr [ebp - 0x4c] 
005bdab1  mov edx, dword ptr [eax] 
005bdab3  push -1 
005bdab5  push eax 
005bdab6  mov esi, eax 
005bdab8  call dword ptr [edx + 0x9c] 
005bdabe  test eax, eax 
005bdac0  jge 0x5bdad4 
005bdac2  push 0x9c 
005bdac7  push 0x40d8e0 
005bdacc  push esi 
005bdacd  push eax 
005bdace  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bdad4  lea eax, [ebp - 0x4c] 
005bdad7  push eax 
005bdad8  lea ecx, [ebp - 0x48] 
005bdadb  push ecx 
005bdadc  push 2 
005bdade  call dword ptr [0x5ea300] __vbaFreeObjList
005bdae4  add esp, 0xc 
005bdae7  lea edx, [ebp - 0x170] 
005bdaed  push edx 
005bdaee  lea eax, [ebp - 0x160] 
005bdaf4  push eax 
005bdaf5  lea ecx, [ebp - 0x24] 
005bdaf8  push ecx 
005bdaf9  call dword ptr [0x5ea508] __vbaVarForNext
005bdaff  jmp 0x5bda4c 
005bdb04  test eax, eax 
005bdb06  jne 0x5bdb19 
005bdb08  push 0x5e05b0 
005bdb0d  push 0x40802c 
005bdb12  call ebx 
005bdb14  mov eax, dword ptr [0x5e05b0] 
005bdb19  mov edx, dword ptr [eax] 
005bdb1b  push eax 
005bdb1c  call dword ptr [edx + 0x308] 
005bdb22  push eax 
005bdb23  lea eax, [ebp - 0x48] 
005bdb26  push eax 
005bdb27  call edi 
005bdb29  mov esi, eax 
005bdb2b  mov ecx, dword ptr [esi] 
005bdb2d  push -1 
005bdb2f  push esi 
005bdb30  call dword ptr [ecx + 0x9c] 
005bdb36  test eax, eax 
005bdb38  jge 0x5bdb4c 
005bdb3a  push 0x9c 
005bdb3f  push 0x4108fc 
005bdb44  push esi 
005bdb45  push eax 
005bdb46  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bdb4c  lea ecx, [ebp - 0x48] 
005bdb4f  call dword ptr [0x5ea514] __vbaFreeObj
005bdb55  mov eax, dword ptr [0x5e05b0] 
005bdb5a  test eax, eax 
005bdb5c  jne 0x5bdb6f 
005bdb5e  push 0x5e05b0 
005bdb63  push 0x40802c 
005bdb68  call ebx 
005bdb6a  mov eax, dword ptr [0x5e05b0] 
005bdb6f  mov edx, dword ptr [eax] 
005bdb71  push eax 
005bdb72  call dword ptr [edx + 0x30c] 
005bdb78  push eax 
005bdb79  lea eax, [ebp - 0x48] 
005bdb7c  push eax 
005bdb7d  call edi 
005bdb7f  mov esi, eax 
005bdb81  mov ecx, dword ptr [esi] 
005bdb83  push -1 
005bdb85  push esi 
005bdb86  call dword ptr [ecx + 0x9c] 
005bdb8c  test eax, eax 
005bdb8e  jge 0x5bdba2 
005bdb90  push 0x9c 
005bdb95  push 0x40d8e0 
005bdb9a  push esi 
005bdb9b  push eax 
005bdb9c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bdba2  lea ecx, [ebp - 0x48] 
005bdba5  call dword ptr [0x5ea514] __vbaFreeObj
005bdbab  mov eax, dword ptr [0x5e05b0] 
005bdbb0  test eax, eax 
005bdbb2  jne 0x5bdbc5 
005bdbb4  push 0x5e05b0 
005bdbb9  push 0x40802c 
005bdbbe  call ebx 
005bdbc0  mov eax, dword ptr [0x5e05b0] 
005bdbc5  mov edx, dword ptr [eax] 
005bdbc7  push eax 
005bdbc8  call dword ptr [edx + 0x368] 
005bdbce  push eax 
005bdbcf  lea eax, [ebp - 0x48] 
005bdbd2  push eax 
005bdbd3  call edi 
005bdbd5  mov esi, eax 
005bdbd7  mov ecx, dword ptr [esi] 
005bdbd9  push 0 
005bdbdb  push esi 
005bdbdc  call dword ptr [ecx + 0x8c] 
005bdbe2  test eax, eax 
005bdbe4  jge 0x5bdbf8 
005bdbe6  push 0x8c 
005bdbeb  push 0x40c980 
005bdbf0  push esi 
005bdbf1  push eax 
005bdbf2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005bdbf8  lea ecx, [ebp - 0x48] 
005bdbfb  call dword ptr [0x5ea514] __vbaFreeObj
005bdc01  push 0x5bdcb4 
005bdc06  jmp 0x5bdc67 
005bdc08  test byte ptr [ebp - 4], 4 
005bdc0c  je 0x5bdc17 
005bdc0e  lea ecx, [ebp - 0x34] 
005bdc11  call dword ptr [0x5ea2d8] __vbaFreeVar
005bdc17  lea edx, [ebp - 0x60] 
005bdc1a  push edx 
005bdc1b  lea eax, [ebp - 0x5c] 
005bdc1e  push eax 
005bdc1f  lea ecx, [ebp - 0x58] 
005bdc22  push ecx 
005bdc23  lea edx, [ebp - 0x54] 
005bdc26  push edx 
005bdc27  lea eax, [ebp - 0x50] 
005bdc2a  push eax 
005bdc2b  lea ecx, [ebp - 0x4c] 
005bdc2e  push ecx 
005bdc2f  lea edx, [ebp - 0x48] 
005bdc32  push edx 
005bdc33  push 7 
005bdc35  call dword ptr [0x5ea300] __vbaFreeObjList
005bdc3b  add esp, 0x20 
005bdc3e  lea eax, [ebp - 0xb0] 
005bdc44  push eax 
005bdc45  lea ecx, [ebp - 0xa0] 
005bdc4b  push ecx 
005bdc4c  lea edx, [ebp - 0x90] 
005bdc52  push edx 
005bdc53  lea eax, [ebp - 0x80] 
005bdc56  push eax 
005bdc57  lea ecx, [ebp - 0x70] 
005bdc5a  push ecx 
005bdc5b  push 5 
005bdc5d  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bdc63  add esp, 0x18 
005bdc66  ret  
005bdc67  lea edx, [ebp - 0x170] 
005bdc6d  push edx 
005bdc6e  lea eax, [ebp - 0x160] 
005bdc74  push eax 
005bdc75  lea ecx, [ebp - 0x150] 
005bdc7b  push ecx 
005bdc7c  lea edx, [ebp - 0x140] 
005bdc82  push edx 
005bdc83  lea eax, [ebp - 0x130] 
005bdc89  push eax 
005bdc8a  lea ecx, [ebp - 0x120] 
005bdc90  push ecx 
005bdc91  lea edx, [ebp - 0x110] 
005bdc97  push edx 
005bdc98  push 7 
005bdc9a  call dword ptr [0x5ea2f0] __vbaFreeVarList
005bdca0  mov esi, dword ptr [0x5ea2d8] 
005bdca6  add esp, 0x20 
005bdca9  lea ecx, [ebp - 0x24] 
005bdcac  call esi 
005bdcae  lea ecx, [ebp - 0x44] 
005bdcb1  jmp esi 
005bdcb3  ret  
005bdcb4  mov eax, dword ptr [ebp + 8] 
005bdcb7  mov edx, dword ptr [ebp - 0x34] 
005bdcba  mov ecx, eax 
005bdcbc  mov dword ptr [ecx], edx 
005bdcbe  mov edx, dword ptr [ebp - 0x30] 
005bdcc1  mov dword ptr [ecx + 4], edx 
005bdcc4  mov edx, dword ptr [ebp - 0x2c] 
005bdcc7  mov dword ptr [ecx + 8], edx 
005bdcca  mov edx, dword ptr [ebp - 0x28] 
005bdccd  pop edi 
005bdcce  mov dword ptr [ecx + 0xc], edx 
005bdcd1  mov ecx, dword ptr [ebp - 0x14] 
005bdcd4  pop esi 
005bdcd5  mov dword ptr fs:[0], ecx 
005bdcdc  pop ebx 
005bdcdd  mov esp, ebp 
005bdcdf  pop ebp 
005bdce0  ret 8 
005bdce3  nop  
005bdce4  nop  
005bdce5  nop  
005bdce6  nop  
005bdce7  nop  
005bdce8  nop  
005bdce9  nop  
005bdcea  nop  
005bdceb  nop  
005bdcec  nop  
005bdced  nop  
005bdcee  nop  
005bdcef  nop  
