005acab0  push ebp 
005acab1  mov ebp, esp 
005acab3  sub esp, 0xc 
005acab6  push 0x402376 
005acabb  mov eax, dword ptr fs:[0] 
005acac1  push eax 
005acac2  mov dword ptr fs:[0], esp 
005acac9  sub esp, 0x1a8 
005acacf  mov eax, dword ptr [0x5e136c] 
005acad4  push ebx 
005acad5  xor ebx, ebx 
005acad7  cmp eax, ebx 
005acad9  push esi 
005acada  push edi 
005acadb  mov dword ptr [ebp - 0xc], esp 
005acade  mov dword ptr [ebp - 8], 0x401de0 
005acae5  mov dword ptr [ebp - 0x18], ebx 
005acae8  mov dword ptr [ebp - 0x1c], ebx 
005acaeb  mov dword ptr [ebp - 0x20], ebx 
005acaee  mov dword ptr [ebp - 0x24], ebx 
005acaf1  mov dword ptr [ebp - 0x28], ebx 
005acaf4  mov dword ptr [ebp - 0x38], ebx 
005acaf7  mov dword ptr [ebp - 0x3c], ebx 
005acafa  mov dword ptr [ebp - 0x40], ebx 
005acafd  mov dword ptr [ebp - 0x44], ebx 
005acb00  mov dword ptr [ebp - 0x48], ebx 
005acb03  mov dword ptr [ebp - 0x4c], ebx 
005acb06  mov dword ptr [ebp - 0x50], ebx 
005acb09  mov dword ptr [ebp - 0x54], ebx 
005acb0c  mov dword ptr [ebp - 0x64], ebx 
005acb0f  mov dword ptr [ebp - 0x74], ebx 
005acb12  mov dword ptr [ebp - 0x84], ebx 
005acb18  mov dword ptr [ebp - 0x94], ebx 
005acb1e  mov dword ptr [ebp - 0xa4], ebx 
005acb24  mov dword ptr [ebp - 0xb4], ebx 
005acb2a  mov dword ptr [ebp - 0xc4], ebx 
005acb30  mov dword ptr [ebp - 0xd4], ebx 
005acb36  mov dword ptr [ebp - 0xe4], ebx 
005acb3c  mov dword ptr [ebp - 0xf4], ebx 
005acb42  mov dword ptr [ebp - 0x104], ebx 
005acb48  mov dword ptr [ebp - 0x114], ebx 
005acb4e  mov dword ptr [ebp - 0x124], ebx 
005acb54  mov dword ptr [ebp - 0x134], ebx 
005acb5a  mov dword ptr [ebp - 0x138], ebx 
005acb60  mov dword ptr [ebp - 0x13c], ebx 
005acb66  jne 0x5acb78 
005acb68  push 0x5e136c 
005acb6d  push 0x40c8e8 
005acb72  call dword ptr [0x5ea460] __vbaNew2
005acb78  mov esi, dword ptr [0x5e136c] 
005acb7e  mov eax, dword ptr [esi] 
005acb80  lea ecx, [ebp - 0x3c] 
005acb83  push ecx 
005acb84  push esi 
005acb85  call dword ptr [eax + 0x18] 
005acb88  cmp eax, ebx 
005acb8a  jge 0x5acb9b 
005acb8c  push 0x18 
005acb8e  push 0x40c8d8 
005acb93  push esi 
005acb94  push eax 
005acb95  call dword ptr [0x5ea324] __vbaHresultCheckObj
005acb9b  mov eax, dword ptr [ebp - 0x3c] 
005acb9e  mov edx, dword ptr [eax] 
005acba0  lea ecx, [ebp - 0x138] 
005acba6  push ecx 
005acba7  push eax 
005acba8  mov esi, eax 
005acbaa  call dword ptr [edx + 0x80] 
005acbb0  cmp eax, ebx 
005acbb2  jge 0x5acbc6 
005acbb4  push 0x80 
005acbb9  push 0x40d900 
005acbbe  push esi 
005acbbf  push eax 
005acbc0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005acbc6  cmp dword ptr [ebp - 0x138], 0x41700000 
005acbd0  je 0x5acbd9 
005acbd2  mov edi, 1 
005acbd7  jmp 0x5acbdb 
005acbd9  xor edi, edi 
005acbdb  cmp dword ptr [0x5e136c], ebx 
005acbe1  jne 0x5acbf3 
005acbe3  push 0x5e136c 
005acbe8  push 0x40c8e8 
005acbed  call dword ptr [0x5ea460] __vbaNew2
005acbf3  mov esi, dword ptr [0x5e136c] 
005acbf9  mov edx, dword ptr [esi] 
005acbfb  lea eax, [ebp - 0x40] 
005acbfe  push eax 
005acbff  push esi 
005acc00  call dword ptr [edx + 0x18] 
005acc03  cmp eax, ebx 
005acc05  jge 0x5acc16 
005acc07  push 0x18 
005acc09  push 0x40c8d8 
005acc0e  push esi 
005acc0f  push eax 
005acc10  call dword ptr [0x5ea324] __vbaHresultCheckObj
005acc16  mov eax, dword ptr [ebp - 0x40] 
005acc19  mov ecx, dword ptr [eax] 
005acc1b  lea edx, [ebp - 0x13c] 
005acc21  push edx 
005acc22  push eax 
005acc23  mov esi, eax 
005acc25  call dword ptr [ecx + 0x88] 
005acc2b  cmp eax, ebx 
005acc2d  jge 0x5acc41 
005acc2f  push 0x88 
005acc34  push 0x40d900 
005acc39  push esi 
005acc3a  push eax 
005acc3b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005acc41  cmp dword ptr [ebp - 0x13c], 0x41700000 
005acc4b  je 0x5acc54 
005acc4d  mov eax, 1 
005acc52  jmp 0x5acc56 
005acc54  xor eax, eax 
005acc56  xor ecx, ecx 
005acc58  cmp word ptr [0x5e0088], 0x400 
005acc61  lea edx, [ebp - 0x40] 
005acc64  setne cl 
005acc67  neg edi 
005acc69  neg eax 
005acc6b  push edx 
005acc6c  neg ecx 
005acc6e  or ecx, edi 
005acc70  or ecx, eax 
005acc72  lea eax, [ebp - 0x3c] 
005acc75  push eax 
005acc76  push 2 
005acc78  mov esi, ecx 
005acc7a  call dword ptr [0x5ea300] __vbaFreeObjList
005acc80  add esp, 0xc 
005acc83  cmp si, bx 
005acc86  je 0x5addea 
005acc8c  mov esi, dword ptr [ebp + 0xc] 
005acc8f  mov edi, dword ptr [esi] 
005acc91  mov ecx, dword ptr [edi] 
005acc93  lea edx, [ebp - 0x3c] 
005acc96  push edx 
005acc97  push edi 
005acc98  call dword ptr [ecx + 0x218] 
005acc9e  cmp eax, ebx 
005acca0  jge 0x5accb4 
005acca2  push 0x218 
005acca7  push 0x40c8f8 
005accac  push edi 
005accad  push eax 
005accae  call dword ptr [0x5ea324] __vbaHresultCheckObj
005accb4  mov eax, dword ptr [ebp - 0x3c] 
005accb7  push ebx 
005accb8  push 0x40e224 
005accbd  push eax 
005accbe  lea ecx, [ebp - 0x64] 
005accc1  push ecx 
005accc2  mov dword ptr [ebp - 0xcc], 1 
005acccc  mov dword ptr [ebp - 0xd4], 2 
005accd6  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005accdc  add esp, 0x10 
005accdf  push eax 
005acce0  lea edx, [ebp - 0xd4] 
005acce6  push edx 
005acce7  lea eax, [ebp - 0x74] 
005accea  push eax 
005acceb  call dword ptr [0x5ea2a8] __vbaVarSub
005accf1  push eax 
005accf2  call dword ptr [0x5ea450] __vbaI2Var
005accf8  lea ecx, [ebp - 0x3c] 
005accfb  mov dword ptr [ebp - 0x18], ebx 
005accfe  mov dword ptr [ebp - 0x180], eax 
005acd04  call dword ptr [0x5ea514] __vbaFreeObj
005acd0a  lea ecx, [ebp - 0x64] 
005acd0d  call dword ptr [0x5ea2d8] __vbaFreeVar
005acd13  mov edi, dword ptr [0x5ea3e4] 
005acd19  mov eax, dword ptr [ebp - 0x18] 
005acd1c  cmp ax, word ptr [ebp - 0x180] 
005acd23  jg 0x5addea 
005acd29  mov ebx, dword ptr [esi] 
005acd2b  lea eax, [ebp - 0x3c] 
005acd2e  lea ecx, [ebp - 0x18] 
005acd31  push eax 
005acd32  mov dword ptr [ebp - 0xcc], ecx 
005acd38  mov dword ptr [ebp - 0xd4], 0x4002 
005acd42  mov edx, dword ptr [ebx] 
005acd44  push ebx 
005acd45  call dword ptr [edx + 0x218] 
005acd4b  test eax, eax 
005acd4d  jge 0x5acd61 
005acd4f  push 0x218 
005acd54  push 0x40c8f8 
005acd59  push ebx 
005acd5a  push eax 
005acd5b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005acd61  mov ebx, dword ptr [esi] 
005acd63  lea eax, [ebp - 0x40] 
005acd66  lea ecx, [ebp - 0x18] 
005acd69  push eax 
005acd6a  mov dword ptr [ebp - 0xdc], ecx 
005acd70  mov dword ptr [ebp - 0xe4], 0x4002 
005acd7a  mov edx, dword ptr [ebx] 
005acd7c  push ebx 
005acd7d  call dword ptr [edx + 0x218] 
005acd83  test eax, eax 
005acd85  jge 0x5acd99 
005acd87  push 0x218 
005acd8c  push 0x40c8f8 
005acd91  push ebx 
005acd92  push eax 
005acd93  call dword ptr [0x5ea324] __vbaHresultCheckObj
005acd99  mov ebx, dword ptr [esi] 
005acd9b  mov ecx, dword ptr [ebx] 
005acd9d  lea edx, [ebp - 0x44] 
005acda0  push edx 
005acda1  push ebx 
005acda2  call dword ptr [ecx + 0x218] 
005acda8  test eax, eax 
005acdaa  jge 0x5acdbe 
005acdac  push 0x218 
005acdb1  push 0x40c8f8 
005acdb6  push ebx 
005acdb7  push eax 
005acdb8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005acdbe  mov ebx, dword ptr [esi] 
005acdc0  mov eax, dword ptr [ebx] 
005acdc2  lea ecx, [ebp - 0x48] 
005acdc5  push ecx 
005acdc6  push ebx 
005acdc7  mov dword ptr [ebp - 0x104], 0x4002 
005acdd1  call dword ptr [eax + 0x218] 
005acdd7  test eax, eax 
005acdd9  jge 0x5acded 
005acddb  push 0x218 
005acde0  push 0x40c8f8 
005acde5  push ebx 
005acde6  push eax 
005acde7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005acded  mov ebx, dword ptr [esi] 
005acdef  mov edx, dword ptr [ebx] 
005acdf1  lea eax, [ebp - 0x4c] 
005acdf4  push eax 
005acdf5  push ebx 
005acdf6  call dword ptr [edx + 0x218] 
005acdfc  test eax, eax 
005acdfe  jge 0x5ace12 
005ace00  push 0x218 
005ace05  push 0x40c8f8 
005ace0a  push ebx 
005ace0b  push eax 
005ace0c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ace12  mov ebx, dword ptr [esi] 
005ace14  mov ecx, dword ptr [ebx] 
005ace16  lea edx, [ebp - 0x50] 
005ace19  push edx 
005ace1a  push ebx 
005ace1b  call dword ptr [ecx + 0x218] 
005ace21  test eax, eax 
005ace23  jge 0x5ace37 
005ace25  push 0x218 
005ace2a  push 0x40c8f8 
005ace2f  push ebx 
005ace30  push eax 
005ace31  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ace37  mov esi, dword ptr [esi] 
005ace39  mov eax, dword ptr [esi] 
005ace3b  lea ecx, [ebp - 0x54] 
005ace3e  push ecx 
005ace3f  push esi 
005ace40  lea ebx, [ebp - 0x18] 
005ace43  call dword ptr [eax + 0x218] 
005ace49  test eax, eax 
005ace4b  jge 0x5ace5f 
005ace4d  push 0x218 
005ace52  push 0x40c8f8 
005ace57  push esi 
005ace58  push eax 
005ace59  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ace5f  mov eax, dword ptr [ebp - 0x104] 
005ace65  mov ecx, dword ptr [ebp - 0x100] 
005ace6b  push 0x40dec4 
005ace70  sub esp, 0x10 
005ace73  mov edx, esp 
005ace75  mov dword ptr [edx], eax 
005ace77  mov dword ptr [edx + 4], ecx 
005ace7a  mov ecx, dword ptr [ebp - 0x48] 
005ace7d  lea eax, [ebp - 0x18] 
005ace80  mov dword ptr [edx + 8], eax 
005ace83  mov eax, dword ptr [ebp - 0xf8] 
005ace89  push 1 
005ace8b  push 0 
005ace8d  mov dword ptr [edx + 0xc], eax 
005ace90  push ecx 
005ace91  lea edx, [ebp - 0x94] 
005ace97  push edx 
005ace98  call edi 
005ace9a  add esp, 0x20 
005ace9d  push eax 
005ace9e  call dword ptr [0x5ea4c4] __vbaCheckTypeVar
005acea4  mov ecx, dword ptr [ebp - 0xe4] 
005aceaa  mov edx, dword ptr [ebp - 0xe0] 
005aceb0  push 0x40c980 
005aceb5  mov si, ax 
005aceb8  sub esp, 0x10 
005acebb  mov eax, esp 
005acebd  mov dword ptr [eax], ecx 
005acebf  mov ecx, dword ptr [ebp - 0xdc] 
005acec5  mov dword ptr [eax + 4], edx 
005acec8  mov edx, dword ptr [ebp - 0xd8] 
005acece  mov dword ptr [eax + 8], ecx 
005aced1  push 1 
005aced3  mov dword ptr [eax + 0xc], edx 
005aced6  mov eax, dword ptr [ebp - 0x40] 
005aced9  push 0 
005acedb  push eax 
005acedc  lea ecx, [ebp - 0x74] 
005acedf  push ecx 
005acee0  call edi 
005acee2  add esp, 0x20 
005acee5  push eax 
005acee6  call dword ptr [0x5ea4c4] __vbaCheckTypeVar
005aceec  mov ecx, dword ptr [ebp - 0xd0] 
005acef2  push 0x40d8e0 
005acef7  sub esp, 0x10 
005acefa  mov edx, esp 
005acefc  push 1 
005acefe  or esi, eax 
005acf00  mov eax, dword ptr [ebp - 0xd4] 
005acf06  mov dword ptr [edx], eax 
005acf08  mov eax, dword ptr [ebp - 0xcc] 
005acf0e  mov dword ptr [edx + 4], ecx 
005acf11  mov ecx, dword ptr [ebp - 0xc8] 
005acf17  mov dword ptr [edx + 8], eax 
005acf1a  mov dword ptr [edx + 0xc], ecx 
005acf1d  mov edx, dword ptr [ebp - 0x3c] 
005acf20  push 0 
005acf22  push edx 
005acf23  lea eax, [ebp - 0x64] 
005acf26  push eax 
005acf27  call edi 
005acf29  add esp, 0x20 
005acf2c  push eax 
005acf2d  call dword ptr [0x5ea4c4] __vbaCheckTypeVar
005acf33  mov edx, dword ptr [ebp - 0xf0] 
005acf39  push 0x411b70 
005acf3e  or esi, eax 
005acf40  sub esp, 0x10 
005acf43  mov ecx, esp 
005acf45  mov eax, 0x4002 
005acf4a  mov dword ptr [ecx], eax 
005acf4c  mov dword ptr [ecx + 4], edx 
005acf4f  lea eax, [ebp - 0x18] 
005acf52  mov dword ptr [ecx + 8], eax 
005acf55  mov eax, dword ptr [ebp - 0xe8] 
005acf5b  push 1 
005acf5d  mov dword ptr [ecx + 0xc], eax 
005acf60  mov ecx, dword ptr [ebp - 0x44] 
005acf63  push 0 
005acf65  push ecx 
005acf66  lea edx, [ebp - 0x84] 
005acf6c  push edx 
005acf6d  call edi 
005acf6f  add esp, 0x20 
005acf72  push eax 
005acf73  call dword ptr [0x5ea4c4] __vbaCheckTypeVar
005acf79  mov edx, dword ptr [ebp - 0x130] 
005acf7f  push 0x411ba0 
005acf84  sub esp, 0x10 
005acf87  mov ecx, esp 
005acf89  push 1 
005acf8b  or esi, eax 
005acf8d  mov eax, 0x4002 
005acf92  mov dword ptr [ecx], eax 
005acf94  mov eax, dword ptr [ebp - 0x128] 
005acf9a  mov dword ptr [ecx + 4], edx 
005acf9d  mov dword ptr [ecx + 8], ebx 
005acfa0  mov dword ptr [ecx + 0xc], eax 
005acfa3  mov ecx, dword ptr [ebp - 0x54] 
005acfa6  push 0 
005acfa8  push ecx 
005acfa9  lea edx, [ebp - 0xc4] 
005acfaf  push edx 
005acfb0  call edi 
005acfb2  mov ebx, dword ptr [0x5ea4c4] 
005acfb8  add esp, 0x20 
005acfbb  push eax 
005acfbc  call ebx 
005acfbe  mov edx, dword ptr [ebp - 0x110] 
005acfc4  push 0x411b80 
005acfc9  sub esp, 0x10 
005acfcc  mov ecx, esp 
005acfce  push 1 
005acfd0  or esi, eax 
005acfd2  mov eax, 0x4002 
005acfd7  mov dword ptr [ecx], eax 
005acfd9  mov dword ptr [ecx + 4], edx 
005acfdc  lea eax, [ebp - 0x18] 
005acfdf  mov dword ptr [ecx + 8], eax 
005acfe2  mov eax, dword ptr [ebp - 0x108] 
005acfe8  mov dword ptr [ecx + 0xc], eax 
005acfeb  mov ecx, dword ptr [ebp - 0x4c] 
005acfee  push 0 
005acff0  push ecx 
005acff1  lea edx, [ebp - 0xa4] 
005acff7  push edx 
005acff8  call edi 
005acffa  add esp, 0x20 
005acffd  push eax 
005acffe  call ebx 
005ad000  mov edx, dword ptr [ebp - 0x120] 
005ad006  push 0x411b90 
005ad00b  sub esp, 0x10 
005ad00e  mov ecx, esp 
005ad010  push 1 
005ad012  or esi, eax 
005ad014  mov eax, 0x4002 
005ad019  mov dword ptr [ecx], eax 
005ad01b  mov dword ptr [ecx + 4], edx 
005ad01e  lea eax, [ebp - 0x18] 
005ad021  mov dword ptr [ecx + 8], eax 
005ad024  mov eax, dword ptr [ebp - 0x118] 
005ad02a  mov dword ptr [ecx + 0xc], eax 
005ad02d  mov ecx, dword ptr [ebp - 0x50] 
005ad030  push 0 
005ad032  push ecx 
005ad033  lea edx, [ebp - 0xb4] 
005ad039  push edx 
005ad03a  call edi 
005ad03c  add esp, 0x20 
005ad03f  push eax 
005ad040  call ebx 
005ad042  lea ecx, [ebp - 0x50] 
005ad045  lea edx, [ebp - 0x4c] 
005ad048  or esi, eax 
005ad04a  lea eax, [ebp - 0x54] 
005ad04d  push eax 
005ad04e  push ecx 
005ad04f  push edx 
005ad050  lea eax, [ebp - 0x48] 
005ad053  push eax 
005ad054  lea ecx, [ebp - 0x44] 
005ad057  push ecx 
005ad058  lea edx, [ebp - 0x40] 
005ad05b  push edx 
005ad05c  lea eax, [ebp - 0x3c] 
005ad05f  push eax 
005ad060  push 7 
005ad062  call dword ptr [0x5ea300] __vbaFreeObjList
005ad068  add esp, 0x20 
005ad06b  lea ecx, [ebp - 0xc4] 
005ad071  push ecx 
005ad072  lea edx, [ebp - 0xb4] 
005ad078  push edx 
005ad079  lea eax, [ebp - 0xa4] 
005ad07f  push eax 
005ad080  lea ecx, [ebp - 0x94] 
005ad086  push ecx 
005ad087  lea edx, [ebp - 0x84] 
005ad08d  push edx 
005ad08e  lea eax, [ebp - 0x74] 
005ad091  push eax 
005ad092  lea ecx, [ebp - 0x64] 
005ad095  push ecx 
005ad096  push 7 
005ad098  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ad09e  add esp, 0x20 
005ad0a1  test si, si 
005ad0a4  je 0x5addd0 
005ad0aa  mov eax, dword ptr [0x5e136c] 
005ad0af  test eax, eax 
005ad0b1  jne 0x5ad0c3 
005ad0b3  push 0x5e136c 
005ad0b8  push 0x40c8e8 
005ad0bd  call dword ptr [0x5ea460] __vbaNew2
005ad0c3  mov esi, dword ptr [0x5e136c] 
005ad0c9  mov edx, dword ptr [esi] 
005ad0cb  lea eax, [ebp - 0x3c] 
005ad0ce  push eax 
005ad0cf  push esi 
005ad0d0  call dword ptr [edx + 0x18] 
005ad0d3  test eax, eax 
005ad0d5  jge 0x5ad0ea 
005ad0d7  mov ebx, dword ptr [0x5ea324] 
005ad0dd  push 0x18 
005ad0df  push 0x40c8d8 
005ad0e4  push esi 
005ad0e5  push eax 
005ad0e6  call ebx 
005ad0e8  jmp 0x5ad0f0 
005ad0ea  mov ebx, dword ptr [0x5ea324] 
005ad0f0  mov eax, dword ptr [ebp - 0x3c] 
005ad0f3  mov ecx, dword ptr [eax] 
005ad0f5  lea edx, [ebp - 0x138] 
005ad0fb  push edx 
005ad0fc  push eax 
005ad0fd  mov esi, eax 
005ad0ff  call dword ptr [ecx + 0x80] 
005ad105  test eax, eax 
005ad107  jge 0x5ad117 
005ad109  push 0x80 
005ad10e  push 0x40d900 
005ad113  push esi 
005ad114  push eax 
005ad115  call ebx 
005ad117  cmp dword ptr [ebp - 0x138], 0x41700000 
005ad121  mov dword ptr [ebp - 0x18c], 1 
005ad12b  jne 0x5ad137 
005ad12d  mov dword ptr [ebp - 0x18c], 0 
005ad137  mov eax, dword ptr [0x5e136c] 
005ad13c  test eax, eax 
005ad13e  jne 0x5ad150 
005ad140  push 0x5e136c 
005ad145  push 0x40c8e8 
005ad14a  call dword ptr [0x5ea460] __vbaNew2
005ad150  mov esi, dword ptr [0x5e136c] 
005ad156  mov eax, dword ptr [esi] 
005ad158  lea ecx, [ebp - 0x40] 
005ad15b  push ecx 
005ad15c  push esi 
005ad15d  call dword ptr [eax + 0x18] 
005ad160  test eax, eax 
005ad162  jge 0x5ad16f 
005ad164  push 0x18 
005ad166  push 0x40c8d8 
005ad16b  push esi 
005ad16c  push eax 
005ad16d  call ebx 
005ad16f  mov eax, dword ptr [ebp - 0x40] 
005ad172  mov edx, dword ptr [eax] 
005ad174  lea ecx, [ebp - 0x13c] 
005ad17a  push ecx 
005ad17b  push eax 
005ad17c  mov esi, eax 
005ad17e  call dword ptr [edx + 0x88] 
005ad184  test eax, eax 
005ad186  jge 0x5ad196 
005ad188  push 0x88 
005ad18d  push 0x40d900 
005ad192  push esi 
005ad193  push eax 
005ad194  call ebx 
005ad196  cmp dword ptr [ebp - 0x13c], 0x41700000 
005ad1a0  je 0x5ad1a9 
005ad1a2  mov esi, 1 
005ad1a7  jmp 0x5ad1ab 
005ad1a9  xor esi, esi 
005ad1ab  lea edx, [ebp - 0x40] 
005ad1ae  push edx 
005ad1af  lea eax, [ebp - 0x3c] 
005ad1b2  push eax 
005ad1b3  push 2 
005ad1b5  call dword ptr [0x5ea300] __vbaFreeObjList
005ad1bb  mov eax, dword ptr [ebp - 0x18c] 
005ad1c1  neg eax 
005ad1c3  neg esi 
005ad1c5  or eax, esi 
005ad1c7  add esp, 0xc 
005ad1ca  test ax, ax 
005ad1cd  je 0x5ad7a4 
005ad1d3  mov edx, dword ptr [ebp + 0xc] 
005ad1d6  mov esi, dword ptr [edx] 
005ad1d8  lea ecx, [ebp - 0x18] 
005ad1db  mov dword ptr [ebp - 0xcc], ecx 
005ad1e1  lea ecx, [ebp - 0x3c] 
005ad1e4  push ecx 
005ad1e5  mov dword ptr [ebp - 0xd4], 0x4002 
005ad1ef  mov eax, dword ptr [esi] 
005ad1f1  push esi 
005ad1f2  call dword ptr [eax + 0x218] 
005ad1f8  test eax, eax 
005ad1fa  jge 0x5ad20a 
005ad1fc  push 0x218 
005ad201  push 0x40c8f8 
005ad206  push esi 
005ad207  push eax 
005ad208  call ebx 
005ad20a  mov eax, dword ptr [0x5e136c] 
005ad20f  test eax, eax 
005ad211  jne 0x5ad223 
005ad213  push 0x5e136c 
005ad218  push 0x40c8e8 
005ad21d  call dword ptr [0x5ea460] __vbaNew2
005ad223  mov esi, dword ptr [0x5e136c] 
005ad229  mov edx, dword ptr [esi] 
005ad22b  lea eax, [ebp - 0x40] 
005ad22e  push eax 
005ad22f  push esi 
005ad230  call dword ptr [edx + 0x18] 
005ad233  test eax, eax 
005ad235  jge 0x5ad242 
005ad237  push 0x18 
005ad239  push 0x40c8d8 
005ad23e  push esi 
005ad23f  push eax 
005ad240  call ebx 
005ad242  mov eax, dword ptr [ebp - 0x40] 
005ad245  mov ecx, dword ptr [eax] 
005ad247  lea edx, [ebp - 0x138] 
005ad24d  push edx 
005ad24e  push eax 
005ad24f  mov esi, eax 
005ad251  call dword ptr [ecx + 0x88] 
005ad257  test eax, eax 
005ad259  jge 0x5ad269 
005ad25b  push 0x88 
005ad260  push 0x40d900 
005ad265  push esi 
005ad266  push eax 
005ad267  call ebx 
005ad269  fld dword ptr [ebp - 0x138] 
005ad26f  mov ecx, dword ptr [ebp - 0xd4] 
005ad275  cmp dword ptr [0x5e0000], 0 
005ad27c  jne 0x5ad286 
005ad27e  fdiv dword ptr [0x401dcc] 
005ad284  jmp 0x5ad291 
005ad286  push dword ptr [0x401dcc] 
005ad28c  call 0x402388 
005ad291  mov edx, dword ptr [ebp - 0xd0] 
005ad297  push 0 
005ad299  push 0x411b50 
005ad29e  mov dword ptr [ebp - 0xe4], 4 
005ad2a8  fstp dword ptr [ebp - 0xdc] 
005ad2ae  fnstsw ax 
005ad2b0  test al, 0xd 
005ad2b2  jne 0x5ade8f 
005ad2b8  sub esp, 0x10 
005ad2bb  mov eax, esp 
005ad2bd  mov dword ptr [eax], ecx 
005ad2bf  mov ecx, dword ptr [ebp - 0xcc] 
005ad2c5  mov dword ptr [eax + 4], edx 
005ad2c8  mov edx, dword ptr [ebp - 0xc8] 
005ad2ce  mov dword ptr [eax + 8], ecx 
005ad2d1  push 1 
005ad2d3  mov dword ptr [eax + 0xc], edx 
005ad2d6  mov eax, dword ptr [ebp - 0x3c] 
005ad2d9  push 0 
005ad2db  push eax 
005ad2dc  lea ecx, [ebp - 0x74] 
005ad2df  push ecx 
005ad2e0  call edi 
005ad2e2  mov ebx, dword ptr [0x5ea3c4] 
005ad2e8  add esp, 0x20 
005ad2eb  push eax 
005ad2ec  call ebx 
005ad2ee  push eax 
005ad2ef  lea edx, [ebp - 0x84] 
005ad2f5  push edx 
005ad2f6  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005ad2fc  add esp, 0x10 
005ad2ff  push eax 
005ad300  lea eax, [ebp - 0xe4] 
005ad306  push eax 
005ad307  lea ecx, [ebp - 0x94] 
005ad30d  push ecx 
005ad30e  call dword ptr [0x5ea414] __vbaVarMul
005ad314  push eax 
005ad315  call dword ptr [0x5ea450] __vbaI2Var
005ad31b  lea edx, [ebp - 0x40] 
005ad31e  push edx 
005ad31f  mov dword ptr [ebp - 0x28], eax 
005ad322  lea eax, [ebp - 0x3c] 
005ad325  push eax 
005ad326  push 2 
005ad328  call dword ptr [0x5ea300] __vbaFreeObjList
005ad32e  add esp, 0xc 
005ad331  lea ecx, [ebp - 0x84] 
005ad337  push ecx 
005ad338  lea edx, [ebp - 0x74] 
005ad33b  push edx 
005ad33c  push 2 
005ad33e  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ad344  mov ecx, dword ptr [ebp + 0xc] 
005ad347  mov esi, dword ptr [ecx] 
005ad349  lea eax, [ebp - 0x18] 
005ad34c  mov dword ptr [ebp - 0xcc], eax 
005ad352  add esp, 0xc 
005ad355  lea eax, [ebp - 0x3c] 
005ad358  push eax 
005ad359  mov dword ptr [ebp - 0xd4], 0x4002 
005ad363  mov edx, dword ptr [esi] 
005ad365  push esi 
005ad366  call dword ptr [edx + 0x218] 
005ad36c  test eax, eax 
005ad36e  jge 0x5ad382 
005ad370  push 0x218 
005ad375  push 0x40c8f8 
005ad37a  push esi 
005ad37b  push eax 
005ad37c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ad382  mov eax, dword ptr [0x5e136c] 
005ad387  test eax, eax 
005ad389  jne 0x5ad39b 
005ad38b  push 0x5e136c 
005ad390  push 0x40c8e8 
005ad395  call dword ptr [0x5ea460] __vbaNew2
005ad39b  mov esi, dword ptr [0x5e136c] 
005ad3a1  mov ecx, dword ptr [esi] 
005ad3a3  lea edx, [ebp - 0x40] 
005ad3a6  push edx 
005ad3a7  push esi 
005ad3a8  call dword ptr [ecx + 0x18] 
005ad3ab  test eax, eax 
005ad3ad  jge 0x5ad3be 
005ad3af  push 0x18 
005ad3b1  push 0x40c8d8 
005ad3b6  push esi 
005ad3b7  push eax 
005ad3b8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ad3be  mov eax, dword ptr [ebp - 0x40] 
005ad3c1  mov ecx, dword ptr [eax] 
005ad3c3  lea edx, [ebp - 0x138] 
005ad3c9  push edx 
005ad3ca  push eax 
005ad3cb  mov esi, eax 
005ad3cd  call dword ptr [ecx + 0x80] 
005ad3d3  test eax, eax 
005ad3d5  jge 0x5ad3e9 
005ad3d7  push 0x80 
005ad3dc  push 0x40d900 
005ad3e1  push esi 
005ad3e2  push eax 
005ad3e3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ad3e9  fld dword ptr [ebp - 0x138] 
005ad3ef  mov ecx, dword ptr [ebp - 0xd4] 
005ad3f5  cmp dword ptr [0x5e0000], 0 
005ad3fc  jne 0x5ad406 
005ad3fe  fdiv dword ptr [0x401dcc] 
005ad404  jmp 0x5ad411 
005ad406  push dword ptr [0x401dcc] 
005ad40c  call 0x402388 
005ad411  mov edx, dword ptr [ebp - 0xd0] 
005ad417  push 0 
005ad419  push 0x4119d0 
005ad41e  mov dword ptr [ebp - 0xe4], 4 
005ad428  fstp dword ptr [ebp - 0xdc] 
005ad42e  fnstsw ax 
005ad430  test al, 0xd 
005ad432  jne 0x5ade8f 
005ad438  sub esp, 0x10 
005ad43b  mov eax, esp 
005ad43d  mov dword ptr [eax], ecx 
005ad43f  mov ecx, dword ptr [ebp - 0xcc] 
005ad445  mov dword ptr [eax + 4], edx 
005ad448  mov edx, dword ptr [ebp - 0xc8] 
005ad44e  mov dword ptr [eax + 8], ecx 
005ad451  push 1 
005ad453  mov dword ptr [eax + 0xc], edx 
005ad456  mov eax, dword ptr [ebp - 0x3c] 
005ad459  push 0 
005ad45b  push eax 
005ad45c  lea ecx, [ebp - 0x74] 
005ad45f  push ecx 
005ad460  call edi 
005ad462  add esp, 0x20 
005ad465  push eax 
005ad466  call ebx 
005ad468  push eax 
005ad469  lea edx, [ebp - 0x84] 
005ad46f  push edx 
005ad470  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005ad476  add esp, 0x10 
005ad479  push eax 
005ad47a  lea eax, [ebp - 0xe4] 
005ad480  push eax 
005ad481  lea ecx, [ebp - 0x94] 
005ad487  push ecx 
005ad488  call dword ptr [0x5ea414] __vbaVarMul
005ad48e  push eax 
005ad48f  call dword ptr [0x5ea450] __vbaI2Var
005ad495  lea edx, [ebp - 0x40] 
005ad498  push edx 
005ad499  mov dword ptr [ebp - 0x20], eax 
005ad49c  lea eax, [ebp - 0x3c] 
005ad49f  push eax 
005ad4a0  push 2 
005ad4a2  call dword ptr [0x5ea300] __vbaFreeObjList
005ad4a8  add esp, 0xc 
005ad4ab  lea ecx, [ebp - 0x84] 
005ad4b1  push ecx 
005ad4b2  lea edx, [ebp - 0x74] 
005ad4b5  push edx 
005ad4b6  push 2 
005ad4b8  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ad4be  mov ecx, dword ptr [ebp + 0xc] 
005ad4c1  mov esi, dword ptr [ecx] 
005ad4c3  lea eax, [ebp - 0x18] 
005ad4c6  mov dword ptr [ebp - 0xcc], eax 
005ad4cc  add esp, 0xc 
005ad4cf  lea eax, [ebp - 0x3c] 
005ad4d2  push eax 
005ad4d3  mov dword ptr [ebp - 0xd4], 0x4002 
005ad4dd  mov edx, dword ptr [esi] 
005ad4df  push esi 
005ad4e0  call dword ptr [edx + 0x218] 
005ad4e6  test eax, eax 
005ad4e8  jge 0x5ad4fc 
005ad4ea  push 0x218 
005ad4ef  push 0x40c8f8 
005ad4f4  push esi 
005ad4f5  push eax 
005ad4f6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ad4fc  mov eax, dword ptr [0x5e136c] 
005ad501  test eax, eax 
005ad503  jne 0x5ad515 
005ad505  push 0x5e136c 
005ad50a  push 0x40c8e8 
005ad50f  call dword ptr [0x5ea460] __vbaNew2
005ad515  mov esi, dword ptr [0x5e136c] 
005ad51b  mov ecx, dword ptr [esi] 
005ad51d  lea edx, [ebp - 0x40] 
005ad520  push edx 
005ad521  push esi 
005ad522  call dword ptr [ecx + 0x18] 
005ad525  test eax, eax 
005ad527  jge 0x5ad538 
005ad529  push 0x18 
005ad52b  push 0x40c8d8 
005ad530  push esi 
005ad531  push eax 
005ad532  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ad538  mov eax, dword ptr [ebp - 0x40] 
005ad53b  mov ecx, dword ptr [eax] 
005ad53d  lea edx, [ebp - 0x138] 
005ad543  push edx 
005ad544  push eax 
005ad545  mov esi, eax 
005ad547  call dword ptr [ecx + 0x80] 
005ad54d  test eax, eax 
005ad54f  jge 0x5ad563 
005ad551  push 0x80 
005ad556  push 0x40d900 
005ad55b  push esi 
005ad55c  push eax 
005ad55d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ad563  fld dword ptr [ebp - 0x138] 
005ad569  mov ecx, dword ptr [ebp - 0xd4] 
005ad56f  cmp dword ptr [0x5e0000], 0 
005ad576  jne 0x5ad580 
005ad578  fdiv dword ptr [0x401dcc] 
005ad57e  jmp 0x5ad58b 
005ad580  push dword ptr [0x401dcc] 
005ad586  call 0x402388 
005ad58b  mov edx, dword ptr [ebp - 0xd0] 
005ad591  push 0 
005ad593  push 0x411b5c 
005ad598  mov dword ptr [ebp - 0xe4], 4 
005ad5a2  fstp dword ptr [ebp - 0xdc] 
005ad5a8  fnstsw ax 
005ad5aa  test al, 0xd 
005ad5ac  jne 0x5ade8f 
005ad5b2  sub esp, 0x10 
005ad5b5  mov eax, esp 
005ad5b7  mov dword ptr [eax], ecx 
005ad5b9  mov ecx, dword ptr [ebp - 0xcc] 
005ad5bf  mov dword ptr [eax + 4], edx 
005ad5c2  mov edx, dword ptr [ebp - 0xc8] 
005ad5c8  mov dword ptr [eax + 8], ecx 
005ad5cb  push 1 
005ad5cd  mov dword ptr [eax + 0xc], edx 
005ad5d0  mov eax, dword ptr [ebp - 0x3c] 
005ad5d3  push 0 
005ad5d5  push eax 
005ad5d6  lea ecx, [ebp - 0x74] 
005ad5d9  push ecx 
005ad5da  call edi 
005ad5dc  add esp, 0x20 
005ad5df  push eax 
005ad5e0  call ebx 
005ad5e2  push eax 
005ad5e3  lea edx, [ebp - 0x84] 
005ad5e9  push edx 
005ad5ea  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005ad5f0  add esp, 0x10 
005ad5f3  push eax 
005ad5f4  lea eax, [ebp - 0xe4] 
005ad5fa  push eax 
005ad5fb  lea ecx, [ebp - 0x94] 
005ad601  push ecx 
005ad602  call dword ptr [0x5ea414] __vbaVarMul
005ad608  push eax 
005ad609  call dword ptr [0x5ea450] __vbaI2Var
005ad60f  lea edx, [ebp - 0x40] 
005ad612  push edx 
005ad613  mov dword ptr [ebp - 0x24], eax 
005ad616  lea eax, [ebp - 0x3c] 
005ad619  push eax 
005ad61a  push 2 
005ad61c  call dword ptr [0x5ea300] __vbaFreeObjList
005ad622  add esp, 0xc 
005ad625  lea ecx, [ebp - 0x84] 
005ad62b  push ecx 
005ad62c  lea edx, [ebp - 0x74] 
005ad62f  push edx 
005ad630  push 2 
005ad632  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ad638  mov ecx, dword ptr [ebp + 0xc] 
005ad63b  mov esi, dword ptr [ecx] 
005ad63d  lea eax, [ebp - 0x18] 
005ad640  mov dword ptr [ebp - 0xcc], eax 
005ad646  add esp, 0xc 
005ad649  lea eax, [ebp - 0x3c] 
005ad64c  push eax 
005ad64d  mov dword ptr [ebp - 0xd4], 0x4002 
005ad657  mov edx, dword ptr [esi] 
005ad659  push esi 
005ad65a  call dword ptr [edx + 0x218] 
005ad660  test eax, eax 
005ad662  jge 0x5ad676 
005ad664  push 0x218 
005ad669  push 0x40c8f8 
005ad66e  push esi 
005ad66f  push eax 
005ad670  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ad676  mov eax, dword ptr [0x5e136c] 
005ad67b  test eax, eax 
005ad67d  jne 0x5ad68f 
005ad67f  push 0x5e136c 
005ad684  push 0x40c8e8 
005ad689  call dword ptr [0x5ea460] __vbaNew2
005ad68f  mov esi, dword ptr [0x5e136c] 
005ad695  mov ecx, dword ptr [esi] 
005ad697  lea edx, [ebp - 0x40] 
005ad69a  push edx 
005ad69b  push esi 
005ad69c  call dword ptr [ecx + 0x18] 
005ad69f  test eax, eax 
005ad6a1  jge 0x5ad6b2 
005ad6a3  push 0x18 
005ad6a5  push 0x40c8d8 
005ad6aa  push esi 
005ad6ab  push eax 
005ad6ac  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ad6b2  mov eax, dword ptr [ebp - 0x40] 
005ad6b5  mov ecx, dword ptr [eax] 
005ad6b7  lea edx, [ebp - 0x138] 
005ad6bd  push edx 
005ad6be  push eax 
005ad6bf  mov esi, eax 
005ad6c1  call dword ptr [ecx + 0x88] 
005ad6c7  test eax, eax 
005ad6c9  jge 0x5ad6dd 
005ad6cb  push 0x88 
005ad6d0  push 0x40d900 
005ad6d5  push esi 
005ad6d6  push eax 
005ad6d7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ad6dd  fld dword ptr [ebp - 0x138] 
005ad6e3  mov ecx, dword ptr [ebp - 0xd4] 
005ad6e9  cmp dword ptr [0x5e0000], 0 
005ad6f0  jne 0x5ad6fa 
005ad6f2  fdiv dword ptr [0x401dcc] 
005ad6f8  jmp 0x5ad705 
005ad6fa  push dword ptr [0x401dcc] 
005ad700  call 0x402388 
005ad705  mov edx, dword ptr [ebp - 0xd0] 
005ad70b  push 0 
005ad70d  push 0x411b68 
005ad712  mov dword ptr [ebp - 0xe4], 4 
005ad71c  fstp dword ptr [ebp - 0xdc] 
005ad722  fnstsw ax 
005ad724  test al, 0xd 
005ad726  jne 0x5ade8f 
005ad72c  sub esp, 0x10 
005ad72f  mov eax, esp 
005ad731  mov dword ptr [eax], ecx 
005ad733  mov ecx, dword ptr [ebp - 0xcc] 
005ad739  mov dword ptr [eax + 4], edx 
005ad73c  mov edx, dword ptr [ebp - 0xc8] 
005ad742  mov dword ptr [eax + 8], ecx 
005ad745  push 1 
005ad747  mov dword ptr [eax + 0xc], edx 
005ad74a  mov eax, dword ptr [ebp - 0x3c] 
005ad74d  push 0 
005ad74f  push eax 
005ad750  lea ecx, [ebp - 0x74] 
005ad753  push ecx 
005ad754  call edi 
005ad756  add esp, 0x20 
005ad759  push eax 
005ad75a  call ebx 
005ad75c  push eax 
005ad75d  lea edx, [ebp - 0x84] 
005ad763  push edx 
005ad764  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005ad76a  add esp, 0x10 
005ad76d  push eax 
005ad76e  lea eax, [ebp - 0xe4] 
005ad774  push eax 
005ad775  lea ecx, [ebp - 0x94] 
005ad77b  push ecx 
005ad77c  call dword ptr [0x5ea414] __vbaVarMul
005ad782  push eax 
005ad783  call dword ptr [0x5ea450] __vbaI2Var
005ad789  lea edx, [ebp - 0x40] 
005ad78c  push edx 
005ad78d  mov dword ptr [ebp - 0x1c], eax 
005ad790  lea eax, [ebp - 0x3c] 
005ad793  push eax 
005ad794  push 2 
005ad796  call dword ptr [0x5ea300] __vbaFreeObjList
005ad79c  add esp, 0xc 
005ad79f  jmp 0x5ada70 
005ad7a4  mov ecx, dword ptr [ebp + 0xc] 
005ad7a7  mov esi, dword ptr [ecx] 
005ad7a9  lea eax, [ebp - 0x18] 
005ad7ac  mov dword ptr [ebp - 0xcc], eax 
005ad7b2  lea eax, [ebp - 0x3c] 
005ad7b5  push eax 
005ad7b6  mov dword ptr [ebp - 0xd4], 0x4002 
005ad7c0  mov edx, dword ptr [esi] 
005ad7c2  push esi 
005ad7c3  call dword ptr [edx + 0x218] 
005ad7c9  test eax, eax 
005ad7cb  jge 0x5ad7db 
005ad7cd  push 0x218 
005ad7d2  push 0x40c8f8 
005ad7d7  push esi 
005ad7d8  push eax 
005ad7d9  call ebx 
005ad7db  mov edx, dword ptr [ebp - 0xd4] 
005ad7e1  mov eax, dword ptr [ebp - 0xd0] 
005ad7e7  push 0 
005ad7e9  push 0x411b50 
005ad7ee  sub esp, 0x10 
005ad7f1  mov ecx, esp 
005ad7f3  mov dword ptr [ecx], edx 
005ad7f5  mov edx, dword ptr [ebp - 0xcc] 
005ad7fb  mov dword ptr [ecx + 4], eax 
005ad7fe  mov eax, dword ptr [ebp - 0xc8] 
005ad804  mov dword ptr [ecx + 8], edx 
005ad807  push 1 
005ad809  mov dword ptr [ecx + 0xc], eax 
005ad80c  mov ecx, dword ptr [ebp - 0x3c] 
005ad80f  push 0 
005ad811  push ecx 
005ad812  lea edx, [ebp - 0x74] 
005ad815  push edx 
005ad816  call edi 
005ad818  mov ebx, dword ptr [0x5ea3c4] 
005ad81e  add esp, 0x20 
005ad821  push eax 
005ad822  call ebx 
005ad824  push eax 
005ad825  lea eax, [ebp - 0x84] 
005ad82b  push eax 
005ad82c  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005ad832  add esp, 0x10 
005ad835  push eax 
005ad836  call dword ptr [0x5ea450] __vbaI2Var
005ad83c  lea ecx, [ebp - 0x3c] 
005ad83f  mov dword ptr [ebp - 0x28], eax 
005ad842  call dword ptr [0x5ea514] __vbaFreeObj
005ad848  lea ecx, [ebp - 0x84] 
005ad84e  push ecx 
005ad84f  lea edx, [ebp - 0x74] 
005ad852  push edx 
005ad853  push 2 
005ad855  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ad85b  mov ecx, dword ptr [ebp + 0xc] 
005ad85e  mov esi, dword ptr [ecx] 
005ad860  lea eax, [ebp - 0x18] 
005ad863  mov dword ptr [ebp - 0xcc], eax 
005ad869  add esp, 0xc 
005ad86c  lea eax, [ebp - 0x3c] 
005ad86f  push eax 
005ad870  mov dword ptr [ebp - 0xd4], 0x4002 
005ad87a  mov edx, dword ptr [esi] 
005ad87c  push esi 
005ad87d  call dword ptr [edx + 0x218] 
005ad883  test eax, eax 
005ad885  jge 0x5ad899 
005ad887  push 0x218 
005ad88c  push 0x40c8f8 
005ad891  push esi 
005ad892  push eax 
005ad893  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ad899  mov edx, dword ptr [ebp - 0xd4] 
005ad89f  mov eax, dword ptr [ebp - 0xd0] 
005ad8a5  push 0 
005ad8a7  push 0x4119d0 
005ad8ac  sub esp, 0x10 
005ad8af  mov ecx, esp 
005ad8b1  mov dword ptr [ecx], edx 
005ad8b3  mov edx, dword ptr [ebp - 0xcc] 
005ad8b9  mov dword ptr [ecx + 4], eax 
005ad8bc  mov eax, dword ptr [ebp - 0xc8] 
005ad8c2  mov dword ptr [ecx + 8], edx 
005ad8c5  push 1 
005ad8c7  mov dword ptr [ecx + 0xc], eax 
005ad8ca  mov ecx, dword ptr [ebp - 0x3c] 
005ad8cd  push 0 
005ad8cf  push ecx 
005ad8d0  lea edx, [ebp - 0x74] 
005ad8d3  push edx 
005ad8d4  call edi 
005ad8d6  add esp, 0x20 
005ad8d9  push eax 
005ad8da  call ebx 
005ad8dc  push eax 
005ad8dd  lea eax, [ebp - 0x84] 
005ad8e3  push eax 
005ad8e4  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005ad8ea  add esp, 0x10 
005ad8ed  push eax 
005ad8ee  call dword ptr [0x5ea450] __vbaI2Var
005ad8f4  lea ecx, [ebp - 0x3c] 
005ad8f7  mov dword ptr [ebp - 0x20], eax 
005ad8fa  call dword ptr [0x5ea514] __vbaFreeObj
005ad900  lea ecx, [ebp - 0x84] 
005ad906  push ecx 
005ad907  lea edx, [ebp - 0x74] 
005ad90a  push edx 
005ad90b  push 2 
005ad90d  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ad913  mov ecx, dword ptr [ebp + 0xc] 
005ad916  mov esi, dword ptr [ecx] 
005ad918  lea eax, [ebp - 0x18] 
005ad91b  mov dword ptr [ebp - 0xcc], eax 
005ad921  add esp, 0xc 
005ad924  lea eax, [ebp - 0x3c] 
005ad927  push eax 
005ad928  mov dword ptr [ebp - 0xd4], 0x4002 
005ad932  mov edx, dword ptr [esi] 
005ad934  push esi 
005ad935  call dword ptr [edx + 0x218] 
005ad93b  test eax, eax 
005ad93d  jge 0x5ad951 
005ad93f  push 0x218 
005ad944  push 0x40c8f8 
005ad949  push esi 
005ad94a  push eax 
005ad94b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ad951  mov edx, dword ptr [ebp - 0xd4] 
005ad957  mov eax, dword ptr [ebp - 0xd0] 
005ad95d  push 0 
005ad95f  push 0x411b5c 
005ad964  sub esp, 0x10 
005ad967  mov ecx, esp 
005ad969  mov dword ptr [ecx], edx 
005ad96b  mov edx, dword ptr [ebp - 0xcc] 
005ad971  mov dword ptr [ecx + 4], eax 
005ad974  mov eax, dword ptr [ebp - 0xc8] 
005ad97a  mov dword ptr [ecx + 8], edx 
005ad97d  push 1 
005ad97f  mov dword ptr [ecx + 0xc], eax 
005ad982  mov ecx, dword ptr [ebp - 0x3c] 
005ad985  push 0 
005ad987  push ecx 
005ad988  lea edx, [ebp - 0x74] 
005ad98b  push edx 
005ad98c  call edi 
005ad98e  add esp, 0x20 
005ad991  push eax 
005ad992  call ebx 
005ad994  push eax 
005ad995  lea eax, [ebp - 0x84] 
005ad99b  push eax 
005ad99c  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005ad9a2  add esp, 0x10 
005ad9a5  push eax 
005ad9a6  call dword ptr [0x5ea450] __vbaI2Var
005ad9ac  lea ecx, [ebp - 0x3c] 
005ad9af  mov dword ptr [ebp - 0x24], eax 
005ad9b2  call dword ptr [0x5ea514] __vbaFreeObj
005ad9b8  lea ecx, [ebp - 0x84] 
005ad9be  push ecx 
005ad9bf  lea edx, [ebp - 0x74] 
005ad9c2  push edx 
005ad9c3  push 2 
005ad9c5  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ad9cb  mov ecx, dword ptr [ebp + 0xc] 
005ad9ce  mov esi, dword ptr [ecx] 
005ad9d0  lea eax, [ebp - 0x18] 
005ad9d3  mov dword ptr [ebp - 0xcc], eax 
005ad9d9  add esp, 0xc 
005ad9dc  lea eax, [ebp - 0x3c] 
005ad9df  push eax 
005ad9e0  mov dword ptr [ebp - 0xd4], 0x4002 
005ad9ea  mov edx, dword ptr [esi] 
005ad9ec  push esi 
005ad9ed  call dword ptr [edx + 0x218] 
005ad9f3  test eax, eax 
005ad9f5  jge 0x5ada09 
005ad9f7  push 0x218 
005ad9fc  push 0x40c8f8 
005ada01  push esi 
005ada02  push eax 
005ada03  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ada09  mov edx, dword ptr [ebp - 0xd4] 
005ada0f  mov eax, dword ptr [ebp - 0xd0] 
005ada15  push 0 
005ada17  push 0x411b68 
005ada1c  sub esp, 0x10 
005ada1f  mov ecx, esp 
005ada21  mov dword ptr [ecx], edx 
005ada23  mov edx, dword ptr [ebp - 0xcc] 
005ada29  mov dword ptr [ecx + 4], eax 
005ada2c  mov eax, dword ptr [ebp - 0xc8] 
005ada32  mov dword ptr [ecx + 8], edx 
005ada35  push 1 
005ada37  mov dword ptr [ecx + 0xc], eax 
005ada3a  mov ecx, dword ptr [ebp - 0x3c] 
005ada3d  push 0 
005ada3f  push ecx 
005ada40  lea edx, [ebp - 0x74] 
005ada43  push edx 
005ada44  call edi 
005ada46  add esp, 0x20 
005ada49  push eax 
005ada4a  call ebx 
005ada4c  push eax 
005ada4d  lea eax, [ebp - 0x84] 
005ada53  push eax 
005ada54  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005ada5a  add esp, 0x10 
005ada5d  push eax 
005ada5e  call dword ptr [0x5ea450] __vbaI2Var
005ada64  lea ecx, [ebp - 0x3c] 
005ada67  mov dword ptr [ebp - 0x1c], eax 
005ada6a  call dword ptr [0x5ea514] __vbaFreeObj
005ada70  lea ecx, [ebp - 0x84] 
005ada76  push ecx 
005ada77  lea edx, [ebp - 0x74] 
005ada7a  push edx 
005ada7b  push 2 
005ada7d  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ada83  mov ax, word ptr [0x5e0088] 
005ada89  add esp, 0xc 
005ada8c  cmp ax, 0x400 
005ada90  jne 0x5adbb5 
005ada96  mov edx, dword ptr [ebp + 0xc] 
005ada99  mov esi, dword ptr [edx] 
005ada9b  lea ecx, [ebp - 0x18] 
005ada9e  lea eax, [ebp - 0x24] 
005adaa1  mov dword ptr [ebp - 0xcc], ecx 
005adaa7  mov dword ptr [ebp - 0xdc], eax 
005adaad  mov eax, 0x4002 
005adab2  lea ecx, [ebp - 0x3c] 
005adab5  push ecx 
005adab6  mov dword ptr [ebp - 0xe4], eax 
005adabc  mov dword ptr [ebp - 0xd4], eax 
005adac2  mov eax, dword ptr [esi] 
005adac4  push esi 
005adac5  call dword ptr [eax + 0x218] 
005adacb  test eax, eax 
005adacd  jge 0x5adae1 
005adacf  push 0x218 
005adad4  push 0x40c8f8 
005adad9  push esi 
005adada  push eax 
005adadb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005adae1  mov eax, dword ptr [ebp - 0xe4] 
005adae7  mov ecx, dword ptr [ebp - 0xe0] 
005adaed  sub esp, 0x10 
005adaf0  mov edx, esp 
005adaf2  mov dword ptr [edx], eax 
005adaf4  mov eax, dword ptr [ebp - 0xdc] 
005adafa  mov dword ptr [edx + 4], ecx 
005adafd  mov dword ptr [edx + 8], eax 
005adb00  mov ecx, dword ptr [ebp - 0xd8] 
005adb06  mov dword ptr [edx + 0xc], ecx 
005adb09  mov ecx, dword ptr [ebp - 0xe8] 
005adb0f  sub esp, 0x10 
005adb12  mov edx, esp 
005adb14  mov eax, 0x4002 
005adb19  mov dword ptr [edx], eax 
005adb1b  mov eax, dword ptr [ebp - 0xf0] 
005adb21  mov dword ptr [edx + 4], eax 
005adb24  sub esp, 0x10 
005adb27  lea eax, [ebp - 0x1c] 
005adb2a  mov dword ptr [edx + 8], eax 
005adb2d  mov dword ptr [edx + 0xc], ecx 
005adb30  mov ecx, dword ptr [ebp - 0xf8] 
005adb36  mov edx, esp 
005adb38  mov eax, 0x4002 
005adb3d  mov dword ptr [edx], eax 
005adb3f  mov eax, dword ptr [ebp - 0x100] 
005adb45  mov dword ptr [edx + 4], eax 
005adb48  sub esp, 0x10 
005adb4b  lea eax, [ebp - 0x28] 
005adb4e  mov dword ptr [edx + 8], eax 
005adb51  mov dword ptr [edx + 0xc], ecx 
005adb54  mov ecx, dword ptr [ebp - 0x108] 
005adb5a  mov edx, esp 
005adb5c  mov eax, 0x4002 
005adb61  mov dword ptr [edx], eax 
005adb63  mov eax, dword ptr [ebp - 0x110] 
005adb69  mov dword ptr [edx + 4], eax 
005adb6c  push 4 
005adb6e  push 0x4119e0 
005adb73  lea eax, [ebp - 0x20] 
005adb76  mov dword ptr [edx + 8], eax 
005adb79  mov eax, dword ptr [ebp - 0xd4] 
005adb7f  mov dword ptr [edx + 0xc], ecx 
005adb82  mov ecx, dword ptr [ebp - 0xd0] 
005adb88  sub esp, 0x10 
005adb8b  mov edx, esp 
005adb8d  mov dword ptr [edx], eax 
005adb8f  mov eax, dword ptr [ebp - 0xcc] 
005adb95  mov dword ptr [edx + 4], ecx 
005adb98  mov ecx, dword ptr [ebp - 0xc8] 
005adb9e  mov dword ptr [edx + 8], eax 
005adba1  push 1 
005adba3  mov dword ptr [edx + 0xc], ecx 
005adba6  mov edx, dword ptr [ebp - 0x3c] 
005adba9  push 0 
005adbab  push edx 
005adbac  lea eax, [ebp - 0x74] 
005adbaf  push eax 
005adbb0  jmp 0x5addac 
005adbb5  cmp ax, 0x320 
005adbb9  jne 0x5addd0 
005adbbf  movsx ecx, word ptr [ebp - 0x24] 
005adbc3  movsx edx, word ptr [ebp - 0x1c] 
005adbc7  mov dword ptr [ebp - 0x190], ecx 
005adbcd  mov dword ptr [ebp - 0x19c], edx 
005adbd3  movsx edx, word ptr [ebp - 0x20] 
005adbd7  fild dword ptr [ebp - 0x190] 
005adbdd  mov dword ptr [ebp - 0x1b4], edx 
005adbe3  fstp qword ptr [ebp - 0x198] 
005adbe9  mov ecx, 5 
005adbee  fld qword ptr [ebp - 0x198] 
005adbf4  mov dword ptr [ebp - 0xe4], ecx 
005adbfa  fmul qword ptr [0x401dd0] 
005adc00  mov dword ptr [ebp - 0x114], ecx 
005adc06  fstp qword ptr [ebp - 0xdc] 
005adc0c  fnstsw ax 
005adc0e  test al, 0xd 
005adc10  jne 0x5ade8f 
005adc16  fild dword ptr [ebp - 0x19c] 
005adc1c  mov ecx, dword ptr [ebp + 0xc] 
005adc1f  mov esi, dword ptr [ecx] 
005adc21  mov dword ptr [ebp - 0xd4], 0x4002 
005adc2b  fstp qword ptr [ebp - 0x1a4] 
005adc31  fld qword ptr [ebp - 0x1a4] 
005adc37  fmul qword ptr [0x401dd0] 
005adc3d  fstp qword ptr [ebp - 0xec] 
005adc43  fnstsw ax 
005adc45  test al, 0xd 
005adc47  jne 0x5ade8f 
005adc4d  movsx eax, word ptr [ebp - 0x28] 
005adc51  mov dword ptr [ebp - 0x1a8], eax 
005adc57  fild dword ptr [ebp - 0x1a8] 
005adc5d  fstp qword ptr [ebp - 0x1b0] 
005adc63  fld qword ptr [ebp - 0x1b0] 
005adc69  fmul qword ptr [0x401dd0] 
005adc6f  fstp qword ptr [ebp - 0xfc] 
005adc75  fnstsw ax 
005adc77  test al, 0xd 
005adc79  jne 0x5ade8f 
005adc7f  fild dword ptr [ebp - 0x1b4] 
005adc85  fstp qword ptr [ebp - 0x1bc] 
005adc8b  fld qword ptr [ebp - 0x1bc] 
005adc91  fmul qword ptr [0x401dd0] 
005adc97  fstp qword ptr [ebp - 0x10c] 
005adc9d  fnstsw ax 
005adc9f  test al, 0xd 
005adca1  jne 0x5ade8f 
005adca7  lea eax, [ebp - 0x18] 
005adcaa  mov dword ptr [ebp - 0xcc], eax 
005adcb0  mov edx, dword ptr [esi] 
005adcb2  lea eax, [ebp - 0x3c] 
005adcb5  push eax 
005adcb6  push esi 
005adcb7  call dword ptr [edx + 0x218] 
005adcbd  test eax, eax 
005adcbf  jge 0x5adcd3 
005adcc1  push 0x218 
005adcc6  push 0x40c8f8 
005adccb  push esi 
005adccc  push eax 
005adccd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005adcd3  mov edx, dword ptr [ebp - 0xe4] 
005adcd9  mov eax, dword ptr [ebp - 0xe0] 
005adcdf  sub esp, 0x10 
005adce2  mov ecx, esp 
005adce4  mov dword ptr [ecx], edx 
005adce6  mov edx, dword ptr [ebp - 0xdc] 
005adcec  mov dword ptr [ecx + 4], eax 
005adcef  mov eax, dword ptr [ebp - 0xd8] 
005adcf5  mov dword ptr [ecx + 8], edx 
005adcf8  mov edx, dword ptr [ebp - 0xf0] 
005adcfe  mov dword ptr [ecx + 0xc], eax 
005add01  sub esp, 0x10 
005add04  mov ecx, esp 
005add06  mov eax, 5 
005add0b  mov dword ptr [ecx], eax 
005add0d  mov eax, dword ptr [ebp - 0xec] 
005add13  mov dword ptr [ecx + 4], edx 
005add16  mov edx, dword ptr [ebp - 0xe8] 
005add1c  mov dword ptr [ecx + 8], eax 
005add1f  mov dword ptr [ecx + 0xc], edx 
005add22  mov edx, dword ptr [ebp - 0x100] 
005add28  sub esp, 0x10 
005add2b  mov ecx, esp 
005add2d  mov eax, 5 
005add32  mov dword ptr [ecx], eax 
005add34  mov eax, dword ptr [ebp - 0xfc] 
005add3a  mov dword ptr [ecx + 4], edx 
005add3d  mov edx, dword ptr [ebp - 0xf8] 
005add43  mov dword ptr [ecx + 8], eax 
005add46  mov dword ptr [ecx + 0xc], edx 
005add49  mov ecx, dword ptr [ebp - 0x114] 
005add4f  mov edx, dword ptr [ebp - 0x110] 
005add55  sub esp, 0x10 
005add58  mov eax, esp 
005add5a  mov dword ptr [eax], ecx 
005add5c  mov ecx, dword ptr [ebp - 0x10c] 
005add62  mov dword ptr [eax + 4], edx 
005add65  mov edx, dword ptr [ebp - 0x108] 
005add6b  mov dword ptr [eax + 8], ecx 
005add6e  mov ecx, dword ptr [ebp - 0xd4] 
005add74  push 4 
005add76  mov dword ptr [eax + 0xc], edx 
005add79  mov edx, dword ptr [ebp - 0xd0] 
005add7f  push 0x4119e0 
005add84  sub esp, 0x10 
005add87  mov eax, esp 
005add89  mov dword ptr [eax], ecx 
005add8b  mov ecx, dword ptr [ebp - 0xcc] 
005add91  mov dword ptr [eax + 4], edx 
005add94  mov edx, dword ptr [ebp - 0xc8] 
005add9a  mov dword ptr [eax + 8], ecx 
005add9d  push 1 
005add9f  mov dword ptr [eax + 0xc], edx 
005adda2  mov eax, dword ptr [ebp - 0x3c] 
005adda5  push 0 
005adda7  push eax 
005adda8  lea ecx, [ebp - 0x74] 
005addab  push ecx 
005addac  call edi 
005addae  add esp, 0x20 
005addb1  push eax 
005addb2  call ebx 
005addb4  push eax 
005addb5  call dword ptr [0x5ea4ac] __vbaLateMemCall
005addbb  add esp, 0x4c 
005addbe  lea ecx, [ebp - 0x3c] 
005addc1  call dword ptr [0x5ea514] __vbaFreeObj
005addc7  lea ecx, [ebp - 0x74] 
005addca  call dword ptr [0x5ea2d8] __vbaFreeVar
005addd0  mov esi, dword ptr [ebp + 0xc] 
005addd3  mov eax, 1 
005addd8  add ax, word ptr [ebp - 0x18] 
005adddc  jo 0x5ade94 
005adde2  mov dword ptr [ebp - 0x18], eax 
005adde5  jmp 0x5acd1c 
005addea  wait  
005addeb  push 0x5ade60 
005addf0  jmp 0x5ade5f 
005addf2  test byte ptr [ebp - 4], 4 
005addf6  je 0x5ade01 
005addf8  lea ecx, [ebp - 0x38] 
005addfb  call dword ptr [0x5ea2d8] __vbaFreeVar
005ade01  lea edx, [ebp - 0x54] 
005ade04  push edx 
005ade05  lea eax, [ebp - 0x50] 
005ade08  push eax 
005ade09  lea ecx, [ebp - 0x4c] 
005ade0c  push ecx 
005ade0d  lea edx, [ebp - 0x48] 
005ade10  push edx 
005ade11  lea eax, [ebp - 0x44] 
005ade14  push eax 
005ade15  lea ecx, [ebp - 0x40] 
005ade18  push ecx 
005ade19  lea edx, [ebp - 0x3c] 
005ade1c  push edx 
005ade1d  push 7 
005ade1f  call dword ptr [0x5ea300] __vbaFreeObjList
005ade25  add esp, 0x20 
005ade28  lea eax, [ebp - 0xc4] 
005ade2e  push eax 
005ade2f  lea ecx, [ebp - 0xb4] 
005ade35  push ecx 
005ade36  lea edx, [ebp - 0xa4] 
005ade3c  push edx 
005ade3d  lea eax, [ebp - 0x94] 
005ade43  push eax 
005ade44  lea ecx, [ebp - 0x84] 
005ade4a  push ecx 
005ade4b  lea edx, [ebp - 0x74] 
005ade4e  push edx 
005ade4f  lea eax, [ebp - 0x64] 
005ade52  push eax 
005ade53  push 7 
005ade55  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ade5b  add esp, 0x20 
005ade5e  ret  
005ade5f  ret  
005ade60  mov eax, dword ptr [ebp + 8] 
005ade63  mov edx, dword ptr [ebp - 0x38] 
005ade66  mov ecx, eax 
005ade68  mov dword ptr [ecx], edx 
005ade6a  mov edx, dword ptr [ebp - 0x34] 
005ade6d  mov dword ptr [ecx + 4], edx 
005ade70  mov edx, dword ptr [ebp - 0x30] 
005ade73  mov dword ptr [ecx + 8], edx 
005ade76  mov edx, dword ptr [ebp - 0x2c] 
005ade79  pop edi 
005ade7a  mov dword ptr [ecx + 0xc], edx 
005ade7d  mov ecx, dword ptr [ebp - 0x14] 
005ade80  pop esi 
005ade81  mov dword ptr fs:[0], ecx 
005ade88  pop ebx 
005ade89  mov esp, ebp 
005ade8b  pop ebp 
005ade8c  ret 8 
005ade8f  jmp 0x40237c 
005ade94  call dword ptr [0x5ea458] __vbaErrorOverflow
005ade9a  nop  
005ade9b  nop  
005ade9c  nop  
005ade9d  nop  
005ade9e  nop  
005ade9f  nop  
