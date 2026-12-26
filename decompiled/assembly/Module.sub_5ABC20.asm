005abc20  push ebp 
005abc21  mov ebp, esp 
005abc23  sub esp, 8 
005abc26  push 0x402376 
005abc2b  mov eax, dword ptr fs:[0] 
005abc31  push eax 
005abc32  mov dword ptr fs:[0], esp 
005abc39  sub esp, 0x34 
005abc3c  mov eax, dword ptr [0x5e0600] 
005abc41  test eax, eax 
005abc43  push ebx 
005abc44  push esi 
005abc45  push edi 
005abc46  mov dword ptr [ebp - 8], esp 
005abc49  mov dword ptr [ebp - 4], 0x401d98 
005abc50  mov dword ptr [ebp - 0x14], 0 
005abc57  jne 0x5abc6d 
005abc59  mov edi, dword ptr [0x5ea460] 
005abc5f  push 0x5e0600 
005abc64  push 0x40a204 
005abc69  call edi 
005abc6b  jmp 0x5abc73 
005abc6d  mov edi, dword ptr [0x5ea460] 
005abc73  mov esi, dword ptr [0x5e0600] 
005abc79  mov eax, dword ptr [esi] 
005abc7b  push -1 
005abc7d  push esi 
005abc7e  call dword ptr [eax + 0x94] 
005abc84  test eax, eax 
005abc86  jge 0x5abc9e 
005abc88  mov ebx, dword ptr [0x5ea324] 
005abc8e  push 0x94 
005abc93  push 0x40dafc 
005abc98  push esi 
005abc99  push eax 
005abc9a  call ebx 
005abc9c  jmp 0x5abca4 
005abc9e  mov ebx, dword ptr [0x5ea324] 
005abca4  mov eax, dword ptr [0x5e05b0] 
005abca9  test eax, eax 
005abcab  jne 0x5abcb9 
005abcad  push 0x5e05b0 
005abcb2  push 0x40802c 
005abcb7  call edi 
005abcb9  mov esi, dword ptr [0x5e05b0] 
005abcbf  mov ecx, dword ptr [esi] 
005abcc1  push -1 
005abcc3  push esi 
005abcc4  call dword ptr [ecx + 0x94] 
005abcca  test eax, eax 
005abccc  jge 0x5abcdc 
005abcce  push 0x94 
005abcd3  push 0x40d1d0 
005abcd8  push esi 
005abcd9  push eax 
005abcda  call ebx 
005abcdc  mov eax, dword ptr [0x5e05b0] 
005abce1  test eax, eax 
005abce3  jne 0x5abcf6 
005abce5  push 0x5e05b0 
005abcea  push 0x40802c 
005abcef  call edi 
005abcf1  mov eax, dword ptr [0x5e05b0] 
005abcf6  mov edx, dword ptr [eax] 
005abcf8  push eax 
005abcf9  call dword ptr [edx + 0x300] 
005abcff  mov edi, dword ptr [0x5ea358] 
005abd05  push eax 
005abd06  lea eax, [ebp - 0x14] 
005abd09  push eax 
005abd0a  call edi 
005abd0c  mov esi, eax 
005abd0e  mov ecx, dword ptr [esi] 
005abd10  push -1 
005abd12  push esi 
005abd13  call dword ptr [ecx + 0x94] 
005abd19  test eax, eax 
005abd1b  jge 0x5abd2b 
005abd1d  push 0x94 
005abd22  push 0x40d8e0 
005abd27  push esi 
005abd28  push eax 
005abd29  call ebx 
005abd2b  lea ecx, [ebp - 0x14] 
005abd2e  call dword ptr [0x5ea514] __vbaFreeObj
005abd34  mov eax, dword ptr [0x5e05d8] 
005abd39  test eax, eax 
005abd3b  jne 0x5abd4d 
005abd3d  push 0x5e05d8 
005abd42  push 0x403f60 
005abd47  call dword ptr [0x5ea460] __vbaNew2
005abd4d  mov esi, dword ptr [0x5e05d8] 
005abd53  mov edx, dword ptr [esi] 
005abd55  push -1 
005abd57  push esi 
005abd58  call dword ptr [edx + 0x94] 
005abd5e  test eax, eax 
005abd60  jge 0x5abd70 
005abd62  push 0x94 
005abd67  push 0x40d840 
005abd6c  push esi 
005abd6d  push eax 
005abd6e  call ebx 
005abd70  mov eax, dword ptr [0x5e05b0] 
005abd75  test eax, eax 
005abd77  jne 0x5abd8e 
005abd79  push 0x5e05b0 
005abd7e  push 0x40802c 
005abd83  call dword ptr [0x5ea460] __vbaNew2
005abd89  mov eax, dword ptr [0x5e05b0] 
005abd8e  mov ecx, dword ptr [eax] 
005abd90  push eax 
005abd91  call dword ptr [ecx + 0x358] 
005abd97  push eax 
005abd98  lea edx, [ebp - 0x14] 
005abd9b  push edx 
005abd9c  call edi 
005abd9e  mov esi, eax 
005abda0  mov eax, dword ptr [esi] 
005abda2  push -1 
005abda4  push esi 
005abda5  call dword ptr [eax + 0x84] 
005abdab  test eax, eax 
005abdad  jge 0x5abdbd 
005abdaf  push 0x84 
005abdb4  push 0x40c980 
005abdb9  push esi 
005abdba  push eax 
005abdbb  call ebx 
005abdbd  lea ecx, [ebp - 0x14] 
005abdc0  call dword ptr [0x5ea514] __vbaFreeObj
005abdc6  mov eax, dword ptr [0x5e05b0] 
005abdcb  test eax, eax 
005abdcd  jne 0x5abde4 
005abdcf  push 0x5e05b0 
005abdd4  push 0x40802c 
005abdd9  call dword ptr [0x5ea460] __vbaNew2
005abddf  mov eax, dword ptr [0x5e05b0] 
005abde4  mov ecx, dword ptr [eax] 
005abde6  push eax 
005abde7  call dword ptr [ecx + 0x350] 
005abded  push eax 
005abdee  lea edx, [ebp - 0x14] 
005abdf1  push edx 
005abdf2  call edi 
005abdf4  mov esi, eax 
005abdf6  mov eax, dword ptr [esi] 
005abdf8  push -1 
005abdfa  push esi 
005abdfb  call dword ptr [eax + 0x84] 
005abe01  test eax, eax 
005abe03  jge 0x5abe13 
005abe05  push 0x84 
005abe0a  push 0x40c980 
005abe0f  push esi 
005abe10  push eax 
005abe11  call ebx 
005abe13  lea ecx, [ebp - 0x14] 
005abe16  call dword ptr [0x5ea514] __vbaFreeObj
005abe1c  mov eax, dword ptr [0x5e05b0] 
005abe21  test eax, eax 
005abe23  jne 0x5abe3a 
005abe25  push 0x5e05b0 
005abe2a  push 0x40802c 
005abe2f  call dword ptr [0x5ea460] __vbaNew2
005abe35  mov eax, dword ptr [0x5e05b0] 
005abe3a  mov ecx, dword ptr [eax] 
005abe3c  push eax 
005abe3d  call dword ptr [ecx + 0x34c] 
005abe43  push eax 
005abe44  lea edx, [ebp - 0x14] 
005abe47  push edx 
005abe48  call edi 
005abe4a  mov esi, eax 
005abe4c  mov eax, dword ptr [esi] 
005abe4e  push -1 
005abe50  push esi 
005abe51  call dword ptr [eax + 0x84] 
005abe57  test eax, eax 
005abe59  jge 0x5abe69 
005abe5b  push 0x84 
005abe60  push 0x40c980 
005abe65  push esi 
005abe66  push eax 
005abe67  call ebx 
005abe69  lea ecx, [ebp - 0x14] 
005abe6c  call dword ptr [0x5ea514] __vbaFreeObj
005abe72  mov eax, dword ptr [0x5e05d8] 
005abe77  test eax, eax 
005abe79  jne 0x5abe90 
005abe7b  push 0x5e05d8 
005abe80  push 0x403f60 
005abe85  call dword ptr [0x5ea460] __vbaNew2
005abe8b  mov eax, dword ptr [0x5e05d8] 
005abe90  mov ecx, dword ptr [eax] 
005abe92  push eax 
005abe93  call dword ptr [ecx + 0x300] 
005abe99  push eax 
005abe9a  lea edx, [ebp - 0x14] 
005abe9d  push edx 
005abe9e  call edi 
005abea0  mov esi, eax 
005abea2  mov eax, dword ptr [esi] 
005abea4  push 0 
005abea6  push esi 
005abea7  call dword ptr [eax + 0x5c] 
005abeaa  test eax, eax 
005abeac  jge 0x5abeb9 
005abeae  push 0x5c 
005abeb0  push 0x40e0fc 
005abeb5  push esi 
005abeb6  push eax 
005abeb7  call ebx 
005abeb9  lea ecx, [ebp - 0x14] 
005abebc  call dword ptr [0x5ea514] __vbaFreeObj
005abec2  mov eax, dword ptr [0x5e136c] 
005abec7  test eax, eax 
005abec9  jne 0x5abedb 
005abecb  push 0x5e136c 
005abed0  push 0x40c8e8 
005abed5  call dword ptr [0x5ea460] __vbaNew2
005abedb  mov eax, dword ptr [0x5e0628] 
005abee0  test eax, eax 
005abee2  mov esi, dword ptr [0x5e136c] 
005abee8  jne 0x5abefa 
005abeea  push 0x5e0628 
005abeef  push 0x402d6c 
005abef4  call dword ptr [0x5ea460] __vbaNew2
005abefa  mov ecx, dword ptr [0x5e0628] 
005abf00  mov edi, dword ptr [0x5ea364] 
005abf06  mov ebx, dword ptr [esi] 
005abf08  push ecx 
005abf09  lea edx, [ebp - 0x14] 
005abf0c  push edx 
005abf0d  call edi 
005abf0f  push eax 
005abf10  push esi 
005abf11  call dword ptr [ebx + 0xc] 
005abf14  test eax, eax 
005abf16  jge 0x5abf27 
005abf18  push 0xc 
005abf1a  push 0x40c8d8 
005abf1f  push esi 
005abf20  push eax 
005abf21  call dword ptr [0x5ea324] __vbaHresultCheckObj
005abf27  lea ecx, [ebp - 0x14] 
005abf2a  call dword ptr [0x5ea514] __vbaFreeObj
005abf30  mov eax, dword ptr [0x5e136c] 
005abf35  test eax, eax 
005abf37  jne 0x5abf4d 
005abf39  mov ebx, dword ptr [0x5ea460] 
005abf3f  push 0x5e136c 
005abf44  push 0x40c8e8 
005abf49  call ebx 
005abf4b  jmp 0x5abf53 
005abf4d  mov ebx, dword ptr [0x5ea460] 
005abf53  mov eax, dword ptr [0x5e0574] 
005abf58  test eax, eax 
005abf5a  mov esi, dword ptr [0x5e136c] 
005abf60  jne 0x5abf6e 
005abf62  push 0x5e0574 
005abf67  push 0x402f1c 
005abf6c  call ebx 
005abf6e  mov eax, dword ptr [0x5e0574] 
005abf73  mov edx, dword ptr [esi] 
005abf75  push eax 
005abf76  lea ecx, [ebp - 0x14] 
005abf79  push ecx 
005abf7a  mov dword ptr [ebp - 0x44], edx 
005abf7d  call edi 
005abf7f  mov edx, dword ptr [ebp - 0x44] 
005abf82  push eax 
005abf83  push esi 
005abf84  call dword ptr [edx + 0xc] 
005abf87  test eax, eax 
005abf89  jge 0x5abf9a 
005abf8b  push 0xc 
005abf8d  push 0x40c8d8 
005abf92  push esi 
005abf93  push eax 
005abf94  call dword ptr [0x5ea324] __vbaHresultCheckObj
005abf9a  lea ecx, [ebp - 0x14] 
005abf9d  call dword ptr [0x5ea514] __vbaFreeObj
005abfa3  mov eax, dword ptr [0x5e0588] 
005abfa8  test eax, eax 
005abfaa  jne 0x5abfbd 
005abfac  push 0x5e0588 
005abfb1  push 0x4090f8 
005abfb6  call ebx 
005abfb8  mov eax, dword ptr [0x5e0588] 
005abfbd  mov ecx, dword ptr [eax] 
005abfbf  push eax 
005abfc0  call dword ptr [ecx + 0x308] 
005abfc6  mov ebx, dword ptr [0x5ea358] 
005abfcc  push eax 
005abfcd  lea edx, [ebp - 0x14] 
005abfd0  push edx 
005abfd1  call ebx 
005abfd3  mov esi, eax 
005abfd5  mov eax, dword ptr [esi] 
005abfd7  push -1 
005abfd9  push esi 
005abfda  call dword ptr [eax + 0x94] 
005abfe0  test eax, eax 
005abfe2  jge 0x5abffa 
005abfe4  mov edi, dword ptr [0x5ea324] 
005abfea  push 0x94 
005abfef  push 0x40d8e0 
005abff4  push esi 
005abff5  push eax 
005abff6  call edi 
005abff8  jmp 0x5ac000 
005abffa  mov edi, dword ptr [0x5ea324] 
005ac000  lea ecx, [ebp - 0x14] 
005ac003  call dword ptr [0x5ea514] __vbaFreeObj
005ac009  mov eax, dword ptr [0x5e0588] 
005ac00e  test eax, eax 
005ac010  jne 0x5ac027 
005ac012  push 0x5e0588 
005ac017  push 0x4090f8 
005ac01c  call dword ptr [0x5ea460] __vbaNew2
005ac022  mov eax, dword ptr [0x5e0588] 
005ac027  mov ecx, dword ptr [eax] 
005ac029  push eax 
005ac02a  call dword ptr [ecx + 0x304] 
005ac030  push eax 
005ac031  lea edx, [ebp - 0x14] 
005ac034  push edx 
005ac035  call ebx 
005ac037  mov esi, eax 
005ac039  mov eax, dword ptr [esi] 
005ac03b  push -1 
005ac03d  push esi 
005ac03e  call dword ptr [eax + 0x94] 
005ac044  test eax, eax 
005ac046  jge 0x5ac056 
005ac048  push 0x94 
005ac04d  push 0x40d8e0 
005ac052  push esi 
005ac053  push eax 
005ac054  call edi 
005ac056  lea ecx, [ebp - 0x14] 
005ac059  call dword ptr [0x5ea514] __vbaFreeObj
005ac05f  mov eax, dword ptr [0x5e0588] 
005ac064  test eax, eax 
005ac066  jne 0x5ac07d 
005ac068  push 0x5e0588 
005ac06d  push 0x4090f8 
005ac072  call dword ptr [0x5ea460] __vbaNew2
005ac078  mov eax, dword ptr [0x5e0588] 
005ac07d  mov ecx, dword ptr [eax] 
005ac07f  push eax 
005ac080  call dword ptr [ecx + 0x330] 
005ac086  push eax 
005ac087  lea edx, [ebp - 0x14] 
005ac08a  push edx 
005ac08b  call ebx 
005ac08d  mov esi, eax 
005ac08f  mov eax, dword ptr [esi] 
005ac091  push -1 
005ac093  push esi 
005ac094  call dword ptr [eax + 0x94] 
005ac09a  test eax, eax 
005ac09c  jge 0x5ac0ac 
005ac09e  push 0x94 
005ac0a3  push 0x40d8e0 
005ac0a8  push esi 
005ac0a9  push eax 
005ac0aa  call edi 
005ac0ac  lea ecx, [ebp - 0x14] 
005ac0af  call dword ptr [0x5ea514] __vbaFreeObj
005ac0b5  mov eax, dword ptr [0x5e0588] 
005ac0ba  test eax, eax 
005ac0bc  jne 0x5ac0d3 
005ac0be  push 0x5e0588 
005ac0c3  push 0x4090f8 
005ac0c8  call dword ptr [0x5ea460] __vbaNew2
005ac0ce  mov eax, dword ptr [0x5e0588] 
005ac0d3  mov ecx, dword ptr [eax] 
005ac0d5  push eax 
005ac0d6  call dword ptr [ecx + 0x334] 
005ac0dc  push eax 
005ac0dd  lea edx, [ebp - 0x14] 
005ac0e0  push edx 
005ac0e1  call ebx 
005ac0e3  mov esi, eax 
005ac0e5  mov eax, dword ptr [esi] 
005ac0e7  push -1 
005ac0e9  push esi 
005ac0ea  call dword ptr [eax + 0x84] 
005ac0f0  test eax, eax 
005ac0f2  jge 0x5ac102 
005ac0f4  push 0x84 
005ac0f9  push 0x40c980 
005ac0fe  push esi 
005ac0ff  push eax 
005ac100  call edi 
005ac102  lea ecx, [ebp - 0x14] 
005ac105  call dword ptr [0x5ea514] __vbaFreeObj
005ac10b  mov eax, dword ptr [0x5e0588] 
005ac110  test eax, eax 
005ac112  jne 0x5ac129 
005ac114  push 0x5e0588 
005ac119  push 0x4090f8 
005ac11e  call dword ptr [0x5ea460] __vbaNew2
005ac124  mov eax, dword ptr [0x5e0588] 
005ac129  mov ecx, dword ptr [eax] 
005ac12b  push eax 
005ac12c  call dword ptr [ecx + 0x33c] 
005ac132  push eax 
005ac133  lea edx, [ebp - 0x14] 
005ac136  push edx 
005ac137  call ebx 
005ac139  mov esi, eax 
005ac13b  mov eax, dword ptr [esi] 
005ac13d  push -1 
005ac13f  push esi 
005ac140  call dword ptr [eax + 0x84] 
005ac146  test eax, eax 
005ac148  jge 0x5ac158 
005ac14a  push 0x84 
005ac14f  push 0x40c980 
005ac154  push esi 
005ac155  push eax 
005ac156  call edi 
005ac158  lea ecx, [ebp - 0x14] 
005ac15b  call dword ptr [0x5ea514] __vbaFreeObj
005ac161  mov eax, dword ptr [0x5e0588] 
005ac166  or esi, 0xffffffff 
005ac169  test eax, eax 
005ac16b  mov edi, 0xb 
005ac170  jne 0x5ac187 
005ac172  push 0x5e0588 
005ac177  push 0x4090f8 
005ac17c  call dword ptr [0x5ea460] __vbaNew2
005ac182  mov eax, dword ptr [0x5e0588] 
005ac187  mov edx, dword ptr [ebp - 0x20] 
005ac18a  sub esp, 0x10 
005ac18d  mov ecx, esp 
005ac18f  mov dword ptr [ecx], edi 
005ac191  mov dword ptr [ecx + 4], edx 
005ac194  mov edx, dword ptr [ebp - 0x18] 
005ac197  mov dword ptr [ecx + 8], esi 
005ac19a  push 0x80010007 
005ac19f  mov dword ptr [ecx + 0xc], edx 
005ac1a2  mov ecx, dword ptr [eax] 
005ac1a4  push eax 
005ac1a5  call dword ptr [ecx + 0x34c] 
005ac1ab  push eax 
005ac1ac  lea edx, [ebp - 0x14] 
005ac1af  push edx 
005ac1b0  call ebx 
005ac1b2  push eax 
005ac1b3  call dword ptr [0x5ea4fc] __vbaLateIdSt
005ac1b9  mov edi, dword ptr [0x5ea514] 
005ac1bf  lea ecx, [ebp - 0x14] 
005ac1c2  call edi 
005ac1c4  mov eax, dword ptr [0x5e0588] 
005ac1c9  test eax, eax 
005ac1cb  jne 0x5ac1dd 
005ac1cd  push 0x5e0588 
005ac1d2  push 0x4090f8 
005ac1d7  call dword ptr [0x5ea460] __vbaNew2
005ac1dd  mov esi, dword ptr [0x5e0588] 
005ac1e3  mov eax, dword ptr [esi] 
005ac1e5  push -1 
005ac1e7  push esi 
005ac1e8  call dword ptr [eax + 0x94] 
005ac1ee  test eax, eax 
005ac1f0  jge 0x5ac204 
005ac1f2  push 0x94 
005ac1f7  push 0x40cc6c 
005ac1fc  push esi 
005ac1fd  push eax 
005ac1fe  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ac204  mov eax, dword ptr [0x5e0588] 
005ac209  test eax, eax 
005ac20b  jne 0x5ac222 
005ac20d  push 0x5e0588 
005ac212  push 0x4090f8 
005ac217  call dword ptr [0x5ea460] __vbaNew2
005ac21d  mov eax, dword ptr [0x5e0588] 
005ac222  mov ecx, dword ptr [eax] 
005ac224  push eax 
005ac225  call dword ptr [ecx + 0x2fc] 
005ac22b  push eax 
005ac22c  lea edx, [ebp - 0x14] 
005ac22f  push edx 
005ac230  call ebx 
005ac232  mov esi, eax 
005ac234  mov eax, dword ptr [esi] 
005ac236  push 0 
005ac238  push esi 
005ac239  call dword ptr [eax + 0x9c] 
005ac23f  test eax, eax 
005ac241  jge 0x5ac255 
005ac243  push 0x9c 
005ac248  push 0x40d8e0 
005ac24d  push esi 
005ac24e  push eax 
005ac24f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ac255  lea ecx, [ebp - 0x14] 
005ac258  call edi 
005ac25a  mov eax, dword ptr [0x5e0588] 
005ac25f  xor esi, esi 
005ac261  test eax, eax 
005ac263  mov edi, 2 
005ac268  mov ebx, 0x60 
005ac26d  jne 0x5ac284 
005ac26f  push 0x5e0588 
005ac274  push 0x4090f8 
005ac279  call dword ptr [0x5ea460] __vbaNew2
005ac27f  mov eax, dword ptr [0x5e0588] 
005ac284  mov edx, dword ptr [ebp - 0x20] 
005ac287  sub esp, 0x10 
005ac28a  mov ecx, esp 
005ac28c  mov dword ptr [ecx], edi 
005ac28e  mov dword ptr [ecx + 4], edx 
005ac291  mov edx, dword ptr [ebp - 0x18] 
005ac294  mov dword ptr [ecx + 8], esi 
005ac297  mov dword ptr [ecx + 0xc], edx 
005ac29a  sub esp, 0x10 
005ac29d  mov edx, esp 
005ac29f  mov ecx, 2 
005ac2a4  mov dword ptr [edx], ecx 
005ac2a6  mov ecx, dword ptr [ebp - 0x30] 
005ac2a9  mov dword ptr [edx + 4], ecx 
005ac2ac  mov ecx, dword ptr [ebp - 0x28] 
005ac2af  push 2 
005ac2b1  mov dword ptr [edx + 8], ebx 
005ac2b4  push 5 
005ac2b6  mov dword ptr [edx + 0xc], ecx 
005ac2b9  mov edx, dword ptr [eax] 
005ac2bb  push eax 
005ac2bc  call dword ptr [edx + 0x34c] 
005ac2c2  push eax 
005ac2c3  lea eax, [ebp - 0x14] 
005ac2c6  push eax 
005ac2c7  call dword ptr [0x5ea358] __vbaObjSet
005ac2cd  push eax 
005ac2ce  call dword ptr [0x5ea2e4] __vbaLateIdCall
005ac2d4  add esp, 0x2c 
005ac2d7  lea ecx, [ebp - 0x14] 
005ac2da  call dword ptr [0x5ea514] __vbaFreeObj
005ac2e0  push 0x5ac2f2 
005ac2e5  jmp 0x5ac2f1 
005ac2e7  lea ecx, [ebp - 0x14] 
005ac2ea  call dword ptr [0x5ea514] __vbaFreeObj
005ac2f0  ret  
005ac2f1  ret  
005ac2f2  mov ecx, dword ptr [ebp - 0x10] 
005ac2f5  pop edi 
005ac2f6  pop esi 
005ac2f7  mov dword ptr fs:[0], ecx 
005ac2fe  pop ebx 
005ac2ff  mov esp, ebp 
005ac301  pop ebp 
005ac302  ret  
005ac303  nop  
005ac304  nop  
005ac305  nop  
005ac306  nop  
005ac307  nop  
005ac308  nop  
005ac309  nop  
005ac30a  nop  
005ac30b  nop  
005ac30c  nop  
005ac30d  nop  
005ac30e  nop  
005ac30f  nop  
