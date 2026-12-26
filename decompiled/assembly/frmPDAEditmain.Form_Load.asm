0058fb30  push ebp 
0058fb31  mov ebp, esp 
0058fb33  sub esp, 0xc 
0058fb36  push 0x402376 
0058fb3b  mov eax, dword ptr fs:[0] 
0058fb41  push eax 
0058fb42  mov dword ptr fs:[0], esp 
0058fb49  sub esp, 0x38c 
0058fb4f  push ebx 
0058fb50  push esi 
0058fb51  mov esi, dword ptr [ebp + 8] 
0058fb54  push edi 
0058fb55  mov eax, esi 
0058fb57  and esi, 0xfffffffe 
0058fb5a  mov ecx, dword ptr [esi] 
0058fb5c  mov dword ptr [ebp - 0xc], esp 
0058fb5f  and eax, 1 
0058fb62  mov dword ptr [ebp - 8], 0x4018e8 
0058fb69  push esi 
0058fb6a  mov dword ptr [ebp - 4], eax 
0058fb6d  mov dword ptr [ebp + 8], esi 
0058fb70  call dword ptr [ecx + 4] 
0058fb73  mov ecx, dword ptr [0x5e0088] 
0058fb79  xor ebx, ebx 
0058fb7b  xor eax, eax 
0058fb7d  xor edi, edi 
0058fb7f  cmp cx, 0x400 
0058fb84  mov dword ptr [ebp - 0x1c], ebx 
0058fb87  mov dword ptr [ebp - 0x24], ebx 
0058fb8a  mov dword ptr [ebp - 0x34], ebx 
0058fb8d  mov dword ptr [ebp - 0x44], ebx 
0058fb90  mov dword ptr [ebp - 0x58], ebx 
0058fb93  mov dword ptr [ebp - 0x68], ebx 
0058fb96  mov dword ptr [ebp - 0x6c], ebx 
0058fb99  mov dword ptr [ebp - 0x70], ebx 
0058fb9c  mov dword ptr [ebp - 0x74], ebx 
0058fb9f  mov dword ptr [ebp - 0x78], ebx 
0058fba2  mov dword ptr [ebp - 0x7c], ebx 
0058fba5  mov dword ptr [ebp - 0x80], ebx 
0058fba8  mov dword ptr [ebp - 0x84], ebx 
0058fbae  mov dword ptr [ebp - 0x88], ebx 
0058fbb4  mov dword ptr [ebp - 0x8c], ebx 
0058fbba  mov dword ptr [ebp - 0x9c], ebx 
0058fbc0  mov dword ptr [ebp - 0xac], ebx 
0058fbc6  mov dword ptr [ebp - 0xbc], ebx 
0058fbcc  mov dword ptr [ebp - 0xcc], ebx 
0058fbd2  mov dword ptr [ebp - 0xdc], ebx 
0058fbd8  mov dword ptr [ebp - 0xec], ebx 
0058fbde  mov dword ptr [ebp - 0xfc], ebx 
0058fbe4  mov dword ptr [ebp - 0x10c], ebx 
0058fbea  mov dword ptr [ebp - 0x110], ebx 
0058fbf0  mov dword ptr [ebp - 0x140], ebx 
0058fbf6  mov dword ptr [ebp - 0x150], ebx 
0058fbfc  jl 0x58fecf 
0058fc02  lea edi, [ebp - 0x110] 
0058fc08  push edi 
0058fc09  sub esp, 0x10 
0058fc0c  mov ecx, 3 
0058fc11  mov dword ptr [ebp - 0xe4], ecx 
0058fc17  mov dword ptr [ebp - 0xec], ecx 
0058fc1d  mov dword ptr [ebp - 0xfc], ecx 
0058fc23  mov edi, esp 
0058fc25  mov dword ptr [edi], ecx 
0058fc27  mov ecx, dword ptr [ebp - 0xf8] 
0058fc2d  mov dword ptr [edi + 4], ecx 
0058fc30  mov eax, 1 
0058fc35  mov dword ptr [edi + 8], eax 
0058fc38  mov dword ptr [ebp - 0xf4], eax 
0058fc3e  mov eax, dword ptr [ebp - 0xf0] 
0058fc44  mov dword ptr [edi + 0xc], eax 
0058fc47  mov eax, dword ptr [ebp - 0xec] 
0058fc4d  sub esp, 0x10 
0058fc50  mov edx, dword ptr [esi] 
0058fc52  mov ecx, esp 
0058fc54  mov dword ptr [ecx], eax 
0058fc56  mov eax, dword ptr [ebp - 0xe8] 
0058fc5c  mov dword ptr [ecx + 4], eax 
0058fc5f  mov eax, dword ptr [ebp - 0xe4] 
0058fc65  mov dword ptr [ecx + 8], eax 
0058fc68  mov eax, dword ptr [ebp - 0xe0] 
0058fc6e  mov dword ptr [ecx + 0xc], eax 
0058fc71  mov ecx, dword ptr [0x5e01b0] 
0058fc77  add ecx, 0xb4 
0058fc7d  jo 0x595cdb 
0058fc83  mov dword ptr [ebp - 0x280], ecx 
0058fc89  fild dword ptr [ebp - 0x280] 
0058fc8f  fstp dword ptr [ebp - 0x284] 
0058fc95  mov eax, dword ptr [ebp - 0x284] 
0058fc9b  push eax 
0058fc9c  push esi 
0058fc9d  call dword ptr [edx + 0x2e0] 
0058fca3  cmp eax, ebx 
0058fca5  jge 0x58fcb9 
0058fca7  push 0x2e0 
0058fcac  push 0x40d1d0 
0058fcb1  push esi 
0058fcb2  push eax 
0058fcb3  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058fcb9  fld dword ptr [ebp - 0x110] 
0058fcbf  call dword ptr [0x5ea4c0] __vbaFpI2
0058fcc5  lea edx, [ebp - 0x110] 
0058fccb  push edx 
0058fccc  sub esp, 0x10 
0058fccf  mov edi, dword ptr [esi] 
0058fcd1  mov edx, esp 
0058fcd3  mov ecx, 3 
0058fcd8  mov dword ptr [edx], ecx 
0058fcda  mov dword ptr [ebp - 0xf4], ecx 
0058fce0  mov dword ptr [ebp - 0xfc], ecx 
0058fce6  mov dword ptr [ebp - 0x10c], ecx 
0058fcec  mov ecx, dword ptr [ebp - 0x108] 
0058fcf2  mov dword ptr [edx + 4], ecx 
0058fcf5  mov dword ptr [ebp - 0x1c], eax 
0058fcf8  mov eax, 1 
0058fcfd  mov dword ptr [edx + 8], eax 
0058fd00  mov dword ptr [ebp - 0x104], eax 
0058fd06  mov eax, dword ptr [ebp - 0x100] 
0058fd0c  mov dword ptr [edx + 0xc], eax 
0058fd0f  mov edx, dword ptr [ebp - 0xfc] 
0058fd15  mov eax, dword ptr [ebp - 0xf8] 
0058fd1b  sub esp, 0x10 
0058fd1e  mov ecx, esp 
0058fd20  mov dword ptr [ecx], edx 
0058fd22  mov edx, dword ptr [ebp - 0xf4] 
0058fd28  mov dword ptr [ecx + 4], eax 
0058fd2b  mov eax, dword ptr [ebp - 0xf0] 
0058fd31  mov dword ptr [ecx + 8], edx 
0058fd34  mov dword ptr [ecx + 0xc], eax 
0058fd37  lea ecx, [ebp - 0xec] 
0058fd3d  push ecx 
0058fd3e  push 0x5e01a0 
0058fd43  lea edx, [ebp - 0x9c] 
0058fd49  push edx 
0058fd4a  mov dword ptr [ebp - 0xe4], ebx 
0058fd50  mov dword ptr [ebp - 0xec], 2 
0058fd5a  call dword ptr [0x5ea4b0] __vbaVarAdd
0058fd60  push eax 
0058fd61  call dword ptr [0x5ea3e0] __vbaR4Var
0058fd67  push ecx 
0058fd68  fstp dword ptr [esp] 
0058fd6b  push esi 
0058fd6c  call dword ptr [edi + 0x2dc] 
0058fd72  cmp eax, ebx 
0058fd74  jge 0x58fd88 
0058fd76  push 0x2dc 
0058fd7b  push 0x40d1d0 
0058fd80  push esi 
0058fd81  push eax 
0058fd82  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058fd88  fld dword ptr [ebp - 0x110] 
0058fd8e  call dword ptr [0x5ea4c0] __vbaFpI2
0058fd94  lea ecx, [ebp - 0x9c] 
0058fd9a  mov dword ptr [ebp - 0x24], eax 
0058fd9d  call dword ptr [0x5ea2d8] __vbaFreeVar
0058fda3  mov edx, dword ptr [esi] 
0058fda5  lea edi, [ebp - 0x110] 
0058fdab  push edi 
0058fdac  sub esp, 0x10 
0058fdaf  mov ecx, 3 
0058fdb4  mov dword ptr [ebp - 0xe4], ecx 
0058fdba  mov dword ptr [ebp - 0xec], ecx 
0058fdc0  mov edi, esp 
0058fdc2  mov dword ptr [edi], ecx 
0058fdc4  mov dword ptr [ebp - 0xfc], ecx 
0058fdca  mov ecx, dword ptr [ebp - 0xf8] 
0058fdd0  mov dword ptr [edi + 4], ecx 
0058fdd3  mov eax, 1 
0058fdd8  mov dword ptr [edi + 8], eax 
0058fddb  mov dword ptr [ebp - 0xf4], eax 
0058fde1  mov eax, dword ptr [ebp - 0xf0] 
0058fde7  mov dword ptr [edi + 0xc], eax 
0058fdea  mov eax, dword ptr [ebp - 0xec] 
0058fdf0  sub esp, 0x10 
0058fdf3  mov ecx, esp 
0058fdf5  mov dword ptr [ecx], eax 
0058fdf7  mov eax, dword ptr [ebp - 0xe8] 
0058fdfd  mov dword ptr [ecx + 4], eax 
0058fe00  mov eax, dword ptr [ebp - 0xe4] 
0058fe06  mov dword ptr [ecx + 8], eax 
0058fe09  mov eax, dword ptr [ebp - 0xe0] 
0058fe0f  push 0x43af0000 
0058fe14  push esi 
0058fe15  mov dword ptr [ecx + 0xc], eax 
0058fe18  call dword ptr [edx + 0x2dc] 
0058fe1e  cmp eax, ebx 
0058fe20  jge 0x58fe34 
0058fe22  push 0x2dc 
0058fe27  push 0x40d1d0 
0058fe2c  push esi 
0058fe2d  push eax 
0058fe2e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058fe34  fld dword ptr [ebp - 0x110] 
0058fe3a  call dword ptr [0x5ea4c0] __vbaFpI2
0058fe40  mov ecx, dword ptr [esi] 
0058fe42  lea edx, [ebp - 0x110] 
0058fe48  push edx 
0058fe49  sub esp, 0x10 
0058fe4c  mov edx, esp 
0058fe4e  mov edi, eax 
0058fe50  mov eax, 3 
0058fe55  mov dword ptr [edx], eax 
0058fe57  mov dword ptr [ebp - 0xfc], eax 
0058fe5d  mov dword ptr [ebp - 0xe4], eax 
0058fe63  mov dword ptr [ebp - 0xec], eax 
0058fe69  mov eax, dword ptr [ebp - 0xf8] 
0058fe6f  mov dword ptr [edx + 4], eax 
0058fe72  mov dword ptr [ebp - 0xf4], 1 
0058fe7c  mov eax, dword ptr [ebp - 0xf4] 
0058fe82  mov dword ptr [edx + 8], eax 
0058fe85  mov eax, dword ptr [ebp - 0xf0] 
0058fe8b  mov dword ptr [edx + 0xc], eax 
0058fe8e  mov eax, dword ptr [ebp - 0xec] 
0058fe94  sub esp, 0x10 
0058fe97  mov edx, esp 
0058fe99  mov dword ptr [edx], eax 
0058fe9b  mov eax, dword ptr [ebp - 0xe8] 
0058fea1  mov dword ptr [edx + 4], eax 
0058fea4  mov eax, dword ptr [ebp - 0xe4] 
0058feaa  mov dword ptr [edx + 8], eax 
0058fead  mov eax, dword ptr [ebp - 0xe0] 
0058feb3  push 0x43e58000 
0058feb8  push esi 
0058feb9  mov dword ptr [edx + 0xc], eax 
0058febc  call dword ptr [ecx + 0x2e0] 
0058fec2  cmp eax, ebx 
0058fec4  jge 0x5901b0 
0058feca  jmp 0x59019e 
0058fecf  cmp cx, 0x320 
0058fed4  jne 0x5901bc 
0058feda  lea edi, [ebp - 0x110] 
0058fee0  push edi 
0058fee1  sub esp, 0x10 
0058fee4  mov ecx, 3 
0058fee9  mov dword ptr [ebp - 0xe4], ecx 
0058feef  mov dword ptr [ebp - 0xec], ecx 
0058fef5  mov dword ptr [ebp - 0xfc], ecx 
0058fefb  mov edi, esp 
0058fefd  mov dword ptr [edi], ecx 
0058feff  mov ecx, dword ptr [ebp - 0xf8] 
0058ff05  mov dword ptr [edi + 4], ecx 
0058ff08  mov eax, 1 
0058ff0d  mov dword ptr [edi + 8], eax 
0058ff10  mov dword ptr [ebp - 0xf4], eax 
0058ff16  mov eax, dword ptr [ebp - 0xf0] 
0058ff1c  mov dword ptr [edi + 0xc], eax 
0058ff1f  mov eax, dword ptr [ebp - 0xec] 
0058ff25  sub esp, 0x10 
0058ff28  mov edx, dword ptr [esi] 
0058ff2a  mov ecx, esp 
0058ff2c  mov dword ptr [ecx], eax 
0058ff2e  mov eax, dword ptr [ebp - 0xe8] 
0058ff34  mov dword ptr [ecx + 4], eax 
0058ff37  mov eax, dword ptr [ebp - 0xe4] 
0058ff3d  mov dword ptr [ecx + 8], eax 
0058ff40  mov eax, dword ptr [ebp - 0xe0] 
0058ff46  mov dword ptr [ecx + 0xc], eax 
0058ff49  mov ecx, dword ptr [0x5e01b0] 
0058ff4f  add ecx, 0x8c 
0058ff55  jo 0x595cdb 
0058ff5b  mov dword ptr [ebp - 0x288], ecx 
0058ff61  fild dword ptr [ebp - 0x288] 
0058ff67  fstp dword ptr [ebp - 0x28c] 
0058ff6d  mov eax, dword ptr [ebp - 0x28c] 
0058ff73  push eax 
0058ff74  push esi 
0058ff75  call dword ptr [edx + 0x2e0] 
0058ff7b  cmp eax, ebx 
0058ff7d  jge 0x58ff91 
0058ff7f  push 0x2e0 
0058ff84  push 0x40d1d0 
0058ff89  push esi 
0058ff8a  push eax 
0058ff8b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058ff91  fld dword ptr [ebp - 0x110] 
0058ff97  call dword ptr [0x5ea4c0] __vbaFpI2
0058ff9d  lea edx, [ebp - 0x110] 
0058ffa3  push edx 
0058ffa4  sub esp, 0x10 
0058ffa7  mov edi, dword ptr [esi] 
0058ffa9  mov edx, esp 
0058ffab  mov ecx, 3 
0058ffb0  mov dword ptr [edx], ecx 
0058ffb2  mov dword ptr [ebp - 0xf4], ecx 
0058ffb8  mov dword ptr [ebp - 0xfc], ecx 
0058ffbe  mov dword ptr [ebp - 0x10c], ecx 
0058ffc4  mov ecx, dword ptr [ebp - 0x108] 
0058ffca  mov dword ptr [edx + 4], ecx 
0058ffcd  mov dword ptr [ebp - 0x1c], eax 
0058ffd0  mov eax, 1 
0058ffd5  mov dword ptr [edx + 8], eax 
0058ffd8  mov dword ptr [ebp - 0x104], eax 
0058ffde  mov eax, dword ptr [ebp - 0x100] 
0058ffe4  mov dword ptr [edx + 0xc], eax 
0058ffe7  mov edx, dword ptr [ebp - 0xfc] 
0058ffed  mov eax, dword ptr [ebp - 0xf8] 
0058fff3  sub esp, 0x10 
0058fff6  mov ecx, esp 
0058fff8  mov dword ptr [ecx], edx 
0058fffa  mov edx, dword ptr [ebp - 0xf4] 
00590000  mov dword ptr [ecx + 4], eax 
00590003  mov eax, dword ptr [ebp - 0xf0] 
00590009  mov dword ptr [ecx + 8], edx 
0059000c  mov dword ptr [ecx + 0xc], eax 
0059000f  lea ecx, [ebp - 0xec] 
00590015  push ecx 
00590016  push 0x5e01a0 
0059001b  lea edx, [ebp - 0x9c] 
00590021  push edx 
00590022  mov dword ptr [ebp - 0xe4], ebx 
00590028  mov dword ptr [ebp - 0xec], 2 
00590032  call dword ptr [0x5ea4b0] __vbaVarAdd
00590038  push eax 
00590039  call dword ptr [0x5ea3e0] __vbaR4Var
0059003f  push ecx 
00590040  fstp dword ptr [esp] 
00590043  push esi 
00590044  call dword ptr [edi + 0x2dc] 
0059004a  cmp eax, ebx 
0059004c  jge 0x590060 
0059004e  push 0x2dc 
00590053  push 0x40d1d0 
00590058  push esi 
00590059  push eax 
0059005a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00590060  fld dword ptr [ebp - 0x110] 
00590066  call dword ptr [0x5ea4c0] __vbaFpI2
0059006c  lea ecx, [ebp - 0x9c] 
00590072  mov dword ptr [ebp - 0x24], eax 
00590075  call dword ptr [0x5ea2d8] __vbaFreeVar
0059007b  mov edx, dword ptr [esi] 
0059007d  lea edi, [ebp - 0x110] 
00590083  push edi 
00590084  sub esp, 0x10 
00590087  mov ecx, 3 
0059008c  mov dword ptr [ebp - 0xe4], ecx 
00590092  mov dword ptr [ebp - 0xec], ecx 
00590098  mov edi, esp 
0059009a  mov dword ptr [edi], ecx 
0059009c  mov dword ptr [ebp - 0xfc], ecx 
005900a2  mov ecx, dword ptr [ebp - 0xf8] 
005900a8  mov dword ptr [edi + 4], ecx 
005900ab  mov eax, 1 
005900b0  mov dword ptr [edi + 8], eax 
005900b3  mov dword ptr [ebp - 0xf4], eax 
005900b9  mov eax, dword ptr [ebp - 0xf0] 
005900bf  mov dword ptr [edi + 0xc], eax 
005900c2  mov eax, dword ptr [ebp - 0xec] 
005900c8  sub esp, 0x10 
005900cb  mov ecx, esp 
005900cd  mov dword ptr [ecx], eax 
005900cf  mov eax, dword ptr [ebp - 0xe8] 
005900d5  mov dword ptr [ecx + 4], eax 
005900d8  mov eax, dword ptr [ebp - 0xe4] 
005900de  mov dword ptr [ecx + 8], eax 
005900e1  mov eax, dword ptr [ebp - 0xe0] 
005900e7  push 0x43888000 
005900ec  push esi 
005900ed  mov dword ptr [ecx + 0xc], eax 
005900f0  call dword ptr [edx + 0x2dc] 
005900f6  cmp eax, ebx 
005900f8  jge 0x59010c 
005900fa  push 0x2dc 
005900ff  push 0x40d1d0 
00590104  push esi 
00590105  push eax 
00590106  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059010c  fld dword ptr [ebp - 0x110] 
00590112  call dword ptr [0x5ea4c0] __vbaFpI2
00590118  mov ecx, dword ptr [esi] 
0059011a  lea edx, [ebp - 0x110] 
00590120  push edx 
00590121  sub esp, 0x10 
00590124  mov edx, esp 
00590126  mov edi, eax 
00590128  mov eax, 3 
0059012d  mov dword ptr [edx], eax 
0059012f  mov dword ptr [ebp - 0xfc], eax 
00590135  mov dword ptr [ebp - 0xe4], eax 
0059013b  mov dword ptr [ebp - 0xec], eax 
00590141  mov eax, dword ptr [ebp - 0xf8] 
00590147  mov dword ptr [edx + 4], eax 
0059014a  mov dword ptr [ebp - 0xf4], 1 
00590154  mov eax, dword ptr [ebp - 0xf4] 
0059015a  mov dword ptr [edx + 8], eax 
0059015d  mov eax, dword ptr [ebp - 0xf0] 
00590163  mov dword ptr [edx + 0xc], eax 
00590166  mov eax, dword ptr [ebp - 0xec] 
0059016c  sub esp, 0x10 
0059016f  mov edx, esp 
00590171  mov dword ptr [edx], eax 
00590173  mov eax, dword ptr [ebp - 0xe8] 
00590179  mov dword ptr [edx + 4], eax 
0059017c  mov eax, dword ptr [ebp - 0xe4] 
00590182  mov dword ptr [edx + 8], eax 
00590185  mov eax, dword ptr [ebp - 0xe0] 
0059018b  push 0x43b38000 
00590190  push esi 
00590191  mov dword ptr [edx + 0xc], eax 
00590194  call dword ptr [ecx + 0x2e0] 
0059019a  cmp eax, ebx 
0059019c  jge 0x5901b0 
0059019e  push 0x2e0 
005901a3  push 0x40d1d0 
005901a8  push esi 
005901a9  push eax 
005901aa  call dword ptr [0x5ea324] __vbaHresultCheckObj
005901b0  fld dword ptr [ebp - 0x110] 
005901b6  call dword ptr [0x5ea4c0] __vbaFpI2
005901bc  mov word ptr [ebp - 0x104], ax 
005901c3  sub esp, 0x10 
005901c6  mov ecx, 2 
005901cb  mov eax, ecx 
005901cd  mov dword ptr [ebp - 0x10c], eax 
005901d3  mov word ptr [ebp - 0xf4], di 
005901da  mov dx, word ptr [ebp - 0x1c] 
005901de  mov edi, esp 
005901e0  mov dword ptr [edi], eax 
005901e2  mov eax, dword ptr [ebp - 0x108] 
005901e8  mov dword ptr [edi + 4], eax 
005901eb  mov eax, dword ptr [ebp - 0x104] 
005901f1  mov dword ptr [edi + 8], eax 
005901f4  mov eax, dword ptr [ebp - 0x100] 
005901fa  mov dword ptr [edi + 0xc], eax 
005901fd  mov dword ptr [ebp - 0xfc], ecx 
00590203  mov dword ptr [ebp - 0xec], ecx 
00590209  sub esp, 0x10 
0059020c  mov eax, esp 
0059020e  mov dword ptr [eax], ecx 
00590210  mov ecx, dword ptr [ebp - 0xf8] 
00590216  mov dword ptr [eax + 4], ecx 
00590219  mov ecx, dword ptr [ebp - 0xf4] 
0059021f  mov dword ptr [eax + 8], ecx 
00590222  mov ecx, dword ptr [ebp - 0xf0] 
00590228  mov dword ptr [eax + 0xc], ecx 
0059022b  mov ecx, dword ptr [ebp - 0xec] 
00590231  sub esp, 0x10 
00590234  mov eax, esp 
00590236  mov dword ptr [eax], ecx 
00590238  mov ecx, dword ptr [ebp - 0xe8] 
0059023e  mov dword ptr [eax + 4], ecx 
00590241  mov word ptr [ebp - 0xe4], dx 
00590248  mov ecx, dword ptr [ebp - 0xe4] 
0059024e  mov edx, dword ptr [esi] 
00590250  mov dword ptr [eax + 8], ecx 
00590253  mov ecx, dword ptr [ebp - 0xe0] 
00590259  mov dword ptr [eax + 0xc], ecx 
0059025c  movsx eax, word ptr [ebp - 0x24] 
00590260  mov dword ptr [ebp - 0x290], eax 
00590266  fild dword ptr [ebp - 0x290] 
0059026c  fstp dword ptr [ebp - 0x294] 
00590272  mov ecx, dword ptr [ebp - 0x294] 
00590278  push ecx 
00590279  push esi 
0059027a  call dword ptr [edx + 0x2a4] 
00590280  cmp eax, ebx 
00590282  jge 0x590296 
00590284  push 0x2a4 
00590289  push 0x40d1d0 
0059028e  push esi 
0059028f  push eax 
00590290  call dword ptr [0x5ea324] __vbaHresultCheckObj
00590296  push 0x40c8f8 
0059029b  push esi 
0059029c  call dword ptr [0x5ea4ec] __vbaCastObj
005902a2  mov edi, dword ptr [0x5ea358] 
005902a8  push eax 
005902a9  lea edx, [ebp - 0x74] 
005902ac  push edx 
005902ad  call edi 
005902af  lea eax, [ebp - 0x74] 
005902b2  push eax 
005902b3  lea ecx, [ebp - 0x9c] 
005902b9  push ecx 
005902ba  call 0x5acab0 
005902bf  lea ecx, [ebp - 0x74] 
005902c2  call dword ptr [0x5ea514] __vbaFreeObj
005902c8  lea ecx, [ebp - 0x9c] 
005902ce  call dword ptr [0x5ea2d8] __vbaFreeVar
005902d4  cmp dword ptr [0x5e136c], ebx 
005902da  jne 0x5902ec 
005902dc  push 0x5e136c 
005902e1  push 0x40c8e8 
005902e6  call dword ptr [0x5ea460] __vbaNew2
005902ec  mov ebx, dword ptr [0x5e136c] 
005902f2  xor edx, edx 
005902f4  mov dx, word ptr [0x5e0088] 
005902fb  push 0x40c8a4 
00590300  mov dword ptr [ebp - 0x114], ebx 
00590306  push edx 
00590307  call dword ptr [0x5ea2b8] __vbaStrI2
0059030d  mov edx, eax 
0059030f  lea ecx, [ebp - 0x6c] 
00590312  call dword ptr [0x5ea4e8] __vbaStrMove
00590318  push eax 
00590319  call dword ptr [0x5ea318] __vbaStrCat
0059031f  mov dword ptr [ebp - 0x94], eax 
00590325  lea eax, [ebp - 0x74] 
00590328  push eax 
00590329  lea ecx, [ebp - 0x34] 
0059032c  mov dword ptr [ebp - 0x9c], 8 
00590336  mov ebx, dword ptr [ebx] 
00590338  push ecx 
00590339  call dword ptr [0x5ea450] __vbaI2Var
0059033f  mov ecx, dword ptr [ebp - 0x98] 
00590345  mov dword ptr [ebp - 0x298], ebx 
0059034b  mov ebx, dword ptr [ebp - 0x114] 
00590351  push eax 
00590352  mov eax, dword ptr [ebp - 0x9c] 
00590358  sub esp, 0x10 
0059035b  mov edx, esp 
0059035d  mov dword ptr [edx], eax 
0059035f  mov eax, dword ptr [ebp - 0x94] 
00590365  mov dword ptr [edx + 4], ecx 
00590368  mov ecx, dword ptr [ebp - 0x90] 
0059036e  mov dword ptr [edx + 8], eax 
00590371  mov dword ptr [edx + 0xc], ecx 
00590374  mov edx, dword ptr [ebp - 0x298] 
0059037a  push ebx 
0059037b  call dword ptr [edx + 0x34] 
0059037e  test eax, eax 
00590380  jge 0x590391 
00590382  push 0x34 
00590384  push 0x40c8d8 
00590389  push ebx 
0059038a  push eax 
0059038b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00590391  mov eax, dword ptr [ebp - 0x74] 
00590394  mov ebx, dword ptr [esi] 
00590396  push eax 
00590397  lea eax, [ebp - 0x78] 
0059039a  push eax 
0059039b  mov dword ptr [ebp - 0x74], 0 
005903a2  call edi 
005903a4  push eax 
005903a5  push esi 
005903a6  call dword ptr [ebx + 0x154] 
005903ac  test eax, eax 
005903ae  jge 0x5903c2 
005903b0  push 0x154 
005903b5  push 0x40d1d0 
005903ba  push esi 
005903bb  push eax 
005903bc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005903c2  lea ecx, [ebp - 0x6c] 
005903c5  call dword ptr [0x5ea510] __vbaFreeStr
005903cb  lea ecx, [ebp - 0x78] 
005903ce  call dword ptr [0x5ea514] __vbaFreeObj
005903d4  lea ecx, [ebp - 0x9c] 
005903da  call dword ptr [0x5ea2d8] __vbaFreeVar
005903e0  mov ecx, dword ptr [esi] 
005903e2  push esi 
005903e3  call dword ptr [ecx + 0x30c] 
005903e9  push eax 
005903ea  lea edx, [ebp - 0x78] 
005903ed  push edx 
005903ee  call edi 
005903f0  mov dword ptr [ebp - 0x11c], eax 
005903f6  mov eax, dword ptr [0x5e136c] 
005903fb  test eax, eax 
005903fd  jne 0x59040f 
005903ff  push 0x5e136c 
00590404  push 0x40c8e8 
00590409  call dword ptr [0x5ea460] __vbaNew2
0059040f  mov ebx, dword ptr [0x5e136c] 
00590415  xor eax, eax 
00590417  mov ax, word ptr [0x5e0088] 
0059041d  push 0x40f394 
00590422  mov dword ptr [ebp - 0x114], ebx 
00590428  push eax 
00590429  call dword ptr [0x5ea2b8] __vbaStrI2
0059042f  mov edx, eax 
00590431  lea ecx, [ebp - 0x6c] 
00590434  call dword ptr [0x5ea4e8] __vbaStrMove
0059043a  push eax 
0059043b  call dword ptr [0x5ea318] __vbaStrCat
00590441  lea ecx, [ebp - 0x74] 
00590444  push ecx 
00590445  lea edx, [ebp - 0x34] 
00590448  mov dword ptr [ebp - 0x94], eax 
0059044e  mov dword ptr [ebp - 0x9c], 8 
00590458  mov ebx, dword ptr [ebx] 
0059045a  push edx 
0059045b  call dword ptr [0x5ea450] __vbaI2Var
00590461  mov ecx, dword ptr [ebp - 0x9c] 
00590467  mov edx, dword ptr [ebp - 0x98] 
0059046d  mov dword ptr [ebp - 0x29c], ebx 
00590473  mov ebx, dword ptr [ebp - 0x114] 
00590479  push eax 
0059047a  sub esp, 0x10 
0059047d  mov eax, esp 
0059047f  mov dword ptr [eax], ecx 
00590481  mov ecx, dword ptr [ebp - 0x94] 
00590487  mov dword ptr [eax + 4], edx 
0059048a  mov edx, dword ptr [ebp - 0x90] 
00590490  mov dword ptr [eax + 8], ecx 
00590493  mov dword ptr [eax + 0xc], edx 
00590496  mov eax, dword ptr [ebp - 0x29c] 
0059049c  push ebx 
0059049d  call dword ptr [eax + 0x34] 
005904a0  test eax, eax 
005904a2  jge 0x5904b3 
005904a4  push 0x34 
005904a6  push 0x40c8d8 
005904ab  push ebx 
005904ac  push eax 
005904ad  call dword ptr [0x5ea324] __vbaHresultCheckObj
005904b3  mov eax, dword ptr [ebp - 0x74] 
005904b6  mov ebx, dword ptr [ebp - 0x11c] 
005904bc  mov dword ptr [ebp - 0xa4], eax 
005904c2  sub esp, 0x10 
005904c5  mov eax, 9 
005904ca  mov dword ptr [ebp - 0xac], eax 
005904d0  mov edx, esp 
005904d2  mov dword ptr [edx], eax 
005904d4  mov eax, dword ptr [ebp - 0xa8] 
005904da  mov dword ptr [edx + 4], eax 
005904dd  mov eax, dword ptr [ebp - 0xa4] 
005904e3  mov dword ptr [edx + 8], eax 
005904e6  mov eax, dword ptr [ebp - 0xa0] 
005904ec  mov dword ptr [ebp - 0x74], 0 
005904f3  mov ecx, dword ptr [ebx] 
005904f5  push ebx 
005904f6  mov dword ptr [edx + 0xc], eax 
005904f9  call dword ptr [ecx + 0x44] 
005904fc  test eax, eax 
005904fe  jge 0x59050f 
00590500  push 0x44 
00590502  push 0x40d8e0 
00590507  push ebx 
00590508  push eax 
00590509  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059050f  lea ecx, [ebp - 0x6c] 
00590512  call dword ptr [0x5ea510] __vbaFreeStr
00590518  lea ecx, [ebp - 0x78] 
0059051b  call dword ptr [0x5ea514] __vbaFreeObj
00590521  lea ecx, [ebp - 0xac] 
00590527  push ecx 
00590528  lea edx, [ebp - 0x9c] 
0059052e  push edx 
0059052f  push 2 
00590531  call dword ptr [0x5ea2f0] __vbaFreeVarList
00590537  mov eax, dword ptr [esi] 
00590539  add esp, 0xc 
0059053c  push esi 
0059053d  call dword ptr [eax + 0x300] 
00590543  push eax 
00590544  lea ecx, [ebp - 0x7c] 
00590547  push ecx 
00590548  call edi 
0059054a  mov dword ptr [ebp - 0x11c], eax 
00590550  mov eax, dword ptr [0x5e136c] 
00590555  test eax, eax 
00590557  jne 0x590569 
00590559  push 0x5e136c 
0059055e  push 0x40c8e8 
00590563  call dword ptr [0x5ea460] __vbaNew2
00590569  mov ebx, dword ptr [0x5e136c] 
0059056f  xor edx, edx 
00590571  mov dx, word ptr [0x5e0088] 
00590578  push 0x410434 
0059057d  mov dword ptr [ebp - 0x114], ebx 
00590583  push edx 
00590584  call dword ptr [0x5ea2b8] __vbaStrI2
0059058a  mov edx, eax 
0059058c  lea ecx, [ebp - 0x6c] 
0059058f  call dword ptr [0x5ea4e8] __vbaStrMove
00590595  push eax 
00590596  call dword ptr [0x5ea318] __vbaStrCat
0059059c  mov edx, eax 
0059059e  lea ecx, [ebp - 0x70] 
005905a1  call dword ptr [0x5ea4e8] __vbaStrMove
005905a7  push eax 
005905a8  push 0x410448 
005905ad  call dword ptr [0x5ea318] __vbaStrCat
005905b3  mov dword ptr [ebp - 0x94], eax 
005905b9  lea eax, [ebp - 0x74] 
005905bc  push eax 
005905bd  lea ecx, [ebp - 0x34] 
005905c0  mov dword ptr [ebp - 0x9c], 8 
005905ca  mov ebx, dword ptr [ebx] 
005905cc  push ecx 
005905cd  call dword ptr [0x5ea450] __vbaI2Var
005905d3  mov ecx, dword ptr [ebp - 0x98] 
005905d9  mov dword ptr [ebp - 0x2a0], ebx 
005905df  mov ebx, dword ptr [ebp - 0x114] 
005905e5  push eax 
005905e6  mov eax, dword ptr [ebp - 0x9c] 
005905ec  sub esp, 0x10 
005905ef  mov edx, esp 
005905f1  mov dword ptr [edx], eax 
005905f3  mov eax, dword ptr [ebp - 0x94] 
005905f9  mov dword ptr [edx + 4], ecx 
005905fc  mov ecx, dword ptr [ebp - 0x90] 
00590602  mov dword ptr [edx + 8], eax 
00590605  mov dword ptr [edx + 0xc], ecx 
00590608  mov edx, dword ptr [ebp - 0x2a0] 
0059060e  push ebx 
0059060f  call dword ptr [edx + 0x34] 
00590612  test eax, eax 
00590614  jge 0x590625 
00590616  push 0x34 
00590618  push 0x40c8d8 
0059061d  push ebx 
0059061e  push eax 
0059061f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00590625  mov eax, dword ptr [ebp - 0x74] 
00590628  mov ecx, dword ptr [ebp - 0x11c] 
0059062e  push eax 
0059062f  lea edx, [ebp - 0x78] 
00590632  mov dword ptr [ebp - 0x74], 0 
00590639  mov ebx, dword ptr [ecx] 
0059063b  push edx 
0059063c  call edi 
0059063e  push eax 
0059063f  mov dword ptr [ebp - 0x2a4], ebx 
00590645  mov ebx, dword ptr [ebp - 0x11c] 
0059064b  mov eax, dword ptr [ebp - 0x2a4] 
00590651  push ebx 
00590652  call dword ptr [eax + 0x64] 
00590655  test eax, eax 
00590657  jge 0x590668 
00590659  push 0x64 
0059065b  push 0x40d8e0 
00590660  push ebx 
00590661  push eax 
00590662  call dword ptr [0x5ea324] __vbaHresultCheckObj
00590668  lea ecx, [ebp - 0x70] 
0059066b  push ecx 
0059066c  lea edx, [ebp - 0x6c] 
0059066f  push edx 
00590670  push 2 
00590672  call dword ptr [0x5ea484] __vbaFreeStrList
00590678  add esp, 0xc 
0059067b  lea eax, [ebp - 0x7c] 
0059067e  push eax 
0059067f  lea ecx, [ebp - 0x78] 
00590682  push ecx 
00590683  push 2 
00590685  call dword ptr [0x5ea300] __vbaFreeObjList
0059068b  add esp, 0xc 
0059068e  lea ecx, [ebp - 0x9c] 
00590694  call dword ptr [0x5ea2d8] __vbaFreeVar
0059069a  mov edx, dword ptr [esi] 
0059069c  push esi 
0059069d  call dword ptr [edx + 0x304] 
005906a3  push eax 
005906a4  lea eax, [ebp - 0x78] 
005906a7  push eax 
005906a8  call edi 
005906aa  lea edx, [ebp - 0x7c] 
005906ad  push edx 
005906ae  mov ebx, eax 
005906b0  mov ecx, dword ptr [ebx] 
005906b2  push 0 
005906b4  push ebx 
005906b5  call dword ptr [ecx + 0x40] 
005906b8  test eax, eax 
005906ba  jge 0x5906cb 
005906bc  push 0x40 
005906be  push 0x40dadc 
005906c3  push ebx 
005906c4  push eax 
005906c5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005906cb  mov eax, dword ptr [ebp - 0x7c] 
005906ce  mov dword ptr [ebp - 0x124], eax 
005906d4  mov eax, dword ptr [0x5e136c] 
005906d9  test eax, eax 
005906db  jne 0x5906ed 
005906dd  push 0x5e136c 
005906e2  push 0x40c8e8 
005906e7  call dword ptr [0x5ea460] __vbaNew2
005906ed  mov ebx, dword ptr [0x5e136c] 
005906f3  xor ecx, ecx 
005906f5  mov cx, word ptr [0x5e0088] 
005906fc  push 0x40c93c 
00590701  mov dword ptr [ebp - 0x114], ebx 
00590707  push ecx 
00590708  call dword ptr [0x5ea2b8] __vbaStrI2
0059070e  mov edx, eax 
00590710  lea ecx, [ebp - 0x6c] 
00590713  call dword ptr [0x5ea4e8] __vbaStrMove
00590719  push eax 
0059071a  call dword ptr [0x5ea318] __vbaStrCat
00590720  mov edx, eax 
00590722  lea ecx, [ebp - 0x70] 
00590725  call dword ptr [0x5ea4e8] __vbaStrMove
0059072b  push eax 
0059072c  push 0x410458 
00590731  call dword ptr [0x5ea318] __vbaStrCat
00590737  mov dword ptr [ebp - 0x94], eax 
0059073d  lea edx, [ebp - 0x74] 
00590740  push edx 
00590741  lea eax, [ebp - 0x34] 
00590744  mov dword ptr [ebp - 0x9c], 8 
0059074e  mov ebx, dword ptr [ebx] 
00590750  push eax 
00590751  call dword ptr [0x5ea450] __vbaI2Var
00590757  mov edx, dword ptr [ebp - 0x9c] 
0059075d  mov dword ptr [ebp - 0x2a8], ebx 
00590763  mov ebx, dword ptr [ebp - 0x114] 
00590769  push eax 
0059076a  mov eax, dword ptr [ebp - 0x98] 
00590770  sub esp, 0x10 
00590773  mov ecx, esp 
00590775  mov dword ptr [ecx], edx 
00590777  mov edx, dword ptr [ebp - 0x94] 
0059077d  mov dword ptr [ecx + 4], eax 
00590780  mov eax, dword ptr [ebp - 0x90] 
00590786  mov dword ptr [ecx + 8], edx 
00590789  mov dword ptr [ecx + 0xc], eax 
0059078c  mov ecx, dword ptr [ebp - 0x2a8] 
00590792  push ebx 
00590793  call dword ptr [ecx + 0x34] 
00590796  test eax, eax 
00590798  jge 0x5907a9 
0059079a  push 0x34 
0059079c  push 0x40c8d8 
005907a1  push ebx 
005907a2  push eax 
005907a3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005907a9  mov eax, dword ptr [ebp - 0x74] 
005907ac  mov edx, dword ptr [ebp - 0x124] 
005907b2  push eax 
005907b3  lea eax, [ebp - 0x80] 
005907b6  mov dword ptr [ebp - 0x74], 0 
005907bd  mov ebx, dword ptr [edx] 
005907bf  push eax 
005907c0  call edi 
005907c2  mov dword ptr [ebp - 0x2ac], ebx 
005907c8  mov ebx, dword ptr [ebp - 0x124] 
005907ce  mov ecx, dword ptr [ebp - 0x2ac] 
005907d4  push eax 
005907d5  push ebx 
005907d6  call dword ptr [ecx + 0x5c] 
005907d9  test eax, eax 
005907db  jge 0x5907ec 
005907dd  push 0x5c 
005907df  push 0x40c980 
005907e4  push ebx 
005907e5  push eax 
005907e6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005907ec  lea edx, [ebp - 0x70] 
005907ef  push edx 
005907f0  lea eax, [ebp - 0x6c] 
005907f3  push eax 
005907f4  push 2 
005907f6  call dword ptr [0x5ea484] __vbaFreeStrList
005907fc  add esp, 0xc 
005907ff  lea ecx, [ebp - 0x7c] 
00590802  push ecx 
00590803  lea edx, [ebp - 0x80] 
00590806  push edx 
00590807  lea eax, [ebp - 0x78] 
0059080a  push eax 
0059080b  push 3 
0059080d  call dword ptr [0x5ea300] __vbaFreeObjList
00590813  add esp, 0x10 
00590816  lea ecx, [ebp - 0x9c] 
0059081c  call dword ptr [0x5ea2d8] __vbaFreeVar
00590822  mov ecx, dword ptr [esi] 
00590824  push esi 
00590825  call dword ptr [ecx + 0x304] 
0059082b  push eax 
0059082c  lea edx, [ebp - 0x78] 
0059082f  push edx 
00590830  call edi 
00590832  lea ecx, [ebp - 0x7c] 
00590835  push ecx 
00590836  mov ebx, eax 
00590838  mov eax, dword ptr [ebx] 
0059083a  push 1 
0059083c  push ebx 
0059083d  call dword ptr [eax + 0x40] 
00590840  test eax, eax 
00590842  jge 0x590853 
00590844  push 0x40 
00590846  push 0x40dadc 
0059084b  push ebx 
0059084c  push eax 
0059084d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00590853  mov eax, dword ptr [0x5e136c] 
00590858  test eax, eax 
0059085a  mov edx, dword ptr [ebp - 0x7c] 
0059085d  mov dword ptr [ebp - 0x124], edx 
00590863  jne 0x590875 
00590865  push 0x5e136c 
0059086a  push 0x40c8e8 
0059086f  call dword ptr [0x5ea460] __vbaNew2
00590875  mov ebx, dword ptr [0x5e136c] 
0059087b  xor eax, eax 
0059087d  mov ax, word ptr [0x5e0088] 
00590883  push 0x40c93c 
00590888  mov dword ptr [ebp - 0x114], ebx 
0059088e  push eax 
0059088f  call dword ptr [0x5ea2b8] __vbaStrI2
00590895  mov edx, eax 
00590897  lea ecx, [ebp - 0x6c] 
0059089a  call dword ptr [0x5ea4e8] __vbaStrMove
005908a0  push eax 
005908a1  call dword ptr [0x5ea318] __vbaStrCat
005908a7  mov edx, eax 
005908a9  lea ecx, [ebp - 0x70] 
005908ac  call dword ptr [0x5ea4e8] __vbaStrMove
005908b2  push eax 
005908b3  push 0x41046c 
005908b8  call dword ptr [0x5ea318] __vbaStrCat
005908be  lea ecx, [ebp - 0x74] 
005908c1  push ecx 
005908c2  lea edx, [ebp - 0x34] 
005908c5  mov dword ptr [ebp - 0x94], eax 
005908cb  mov dword ptr [ebp - 0x9c], 8 
005908d5  mov ebx, dword ptr [ebx] 
005908d7  push edx 
005908d8  call dword ptr [0x5ea450] __vbaI2Var
005908de  mov ecx, dword ptr [ebp - 0x9c] 
005908e4  mov edx, dword ptr [ebp - 0x98] 
005908ea  mov dword ptr [ebp - 0x2b0], ebx 
005908f0  mov ebx, dword ptr [ebp - 0x114] 
005908f6  push eax 
005908f7  sub esp, 0x10 
005908fa  mov eax, esp 
005908fc  mov dword ptr [eax], ecx 
005908fe  mov ecx, dword ptr [ebp - 0x94] 
00590904  mov dword ptr [eax + 4], edx 
00590907  mov edx, dword ptr [ebp - 0x90] 
0059090d  mov dword ptr [eax + 8], ecx 
00590910  mov dword ptr [eax + 0xc], edx 
00590913  mov eax, dword ptr [ebp - 0x2b0] 
00590919  push ebx 
0059091a  call dword ptr [eax + 0x34] 
0059091d  test eax, eax 
0059091f  jge 0x590930 
00590921  push 0x34 
00590923  push 0x40c8d8 
00590928  push ebx 
00590929  push eax 
0059092a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00590930  mov eax, dword ptr [ebp - 0x74] 
00590933  mov ecx, dword ptr [ebp - 0x124] 
00590939  push eax 
0059093a  lea edx, [ebp - 0x80] 
0059093d  mov dword ptr [ebp - 0x74], 0 
00590944  mov ebx, dword ptr [ecx] 
00590946  push edx 
00590947  call edi 
00590949  push eax 
0059094a  mov dword ptr [ebp - 0x2b4], ebx 
00590950  mov ebx, dword ptr [ebp - 0x124] 
00590956  mov eax, dword ptr [ebp - 0x2b4] 
0059095c  push ebx 
0059095d  call dword ptr [eax + 0x5c] 
00590960  test eax, eax 
00590962  jge 0x590973 
00590964  push 0x5c 
00590966  push 0x40c980 
0059096b  push ebx 
0059096c  push eax 
0059096d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00590973  lea ecx, [ebp - 0x70] 
00590976  push ecx 
00590977  lea edx, [ebp - 0x6c] 
0059097a  push edx 
0059097b  push 2 
0059097d  call dword ptr [0x5ea484] __vbaFreeStrList
00590983  add esp, 0xc 
00590986  lea eax, [ebp - 0x7c] 
00590989  push eax 
0059098a  lea ecx, [ebp - 0x80] 
0059098d  push ecx 
0059098e  lea edx, [ebp - 0x78] 
00590991  push edx 
00590992  push 3 
00590994  call dword ptr [0x5ea300] __vbaFreeObjList
0059099a  add esp, 0x10 
0059099d  lea ecx, [ebp - 0x9c] 
005909a3  call dword ptr [0x5ea2d8] __vbaFreeVar
005909a9  mov eax, dword ptr [esi] 
005909ab  push esi 
005909ac  call dword ptr [eax + 0x304] 
005909b2  push eax 
005909b3  lea ecx, [ebp - 0x78] 
005909b6  push ecx 
005909b7  call edi 
005909b9  mov ebx, eax 
005909bb  mov edx, dword ptr [ebx] 
005909bd  lea eax, [ebp - 0x7c] 
005909c0  push eax 
005909c1  push 2 
005909c3  push ebx 
005909c4  call dword ptr [edx + 0x40] 
005909c7  test eax, eax 
005909c9  jge 0x5909da 
005909cb  push 0x40 
005909cd  push 0x40dadc 
005909d2  push ebx 
005909d3  push eax 
005909d4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005909da  mov eax, dword ptr [0x5e136c] 
005909df  test eax, eax 
005909e1  mov ecx, dword ptr [ebp - 0x7c] 
005909e4  mov dword ptr [ebp - 0x124], ecx 
005909ea  jne 0x5909fc 
005909ec  push 0x5e136c 
005909f1  push 0x40c8e8 
005909f6  call dword ptr [0x5ea460] __vbaNew2
005909fc  mov ebx, dword ptr [0x5e136c] 
00590a02  xor edx, edx 
00590a04  mov dx, word ptr [0x5e0088] 
00590a0b  push 0x40c93c 
00590a10  mov dword ptr [ebp - 0x114], ebx 
00590a16  push edx 
00590a17  call dword ptr [0x5ea2b8] __vbaStrI2
00590a1d  mov edx, eax 
00590a1f  lea ecx, [ebp - 0x6c] 
00590a22  call dword ptr [0x5ea4e8] __vbaStrMove
00590a28  push eax 
00590a29  call dword ptr [0x5ea318] __vbaStrCat
00590a2f  mov edx, eax 
00590a31  lea ecx, [ebp - 0x70] 
00590a34  call dword ptr [0x5ea4e8] __vbaStrMove
00590a3a  push eax 
00590a3b  push 0x410484 
00590a40  call dword ptr [0x5ea318] __vbaStrCat
00590a46  mov dword ptr [ebp - 0x94], eax 
00590a4c  lea eax, [ebp - 0x74] 
00590a4f  push eax 
00590a50  lea ecx, [ebp - 0x34] 
00590a53  mov dword ptr [ebp - 0x9c], 8 
00590a5d  mov ebx, dword ptr [ebx] 
00590a5f  push ecx 
00590a60  call dword ptr [0x5ea450] __vbaI2Var
00590a66  mov ecx, dword ptr [ebp - 0x98] 
00590a6c  mov dword ptr [ebp - 0x2b8], ebx 
00590a72  mov ebx, dword ptr [ebp - 0x114] 
00590a78  push eax 
00590a79  mov eax, dword ptr [ebp - 0x9c] 
00590a7f  sub esp, 0x10 
00590a82  mov edx, esp 
00590a84  mov dword ptr [edx], eax 
00590a86  mov eax, dword ptr [ebp - 0x94] 
00590a8c  mov dword ptr [edx + 4], ecx 
00590a8f  mov ecx, dword ptr [ebp - 0x90] 
00590a95  mov dword ptr [edx + 8], eax 
00590a98  mov dword ptr [edx + 0xc], ecx 
00590a9b  mov edx, dword ptr [ebp - 0x2b8] 
00590aa1  push ebx 
00590aa2  call dword ptr [edx + 0x34] 
00590aa5  test eax, eax 
00590aa7  jge 0x590ab8 
00590aa9  push 0x34 
00590aab  push 0x40c8d8 
00590ab0  push ebx 
00590ab1  push eax 
00590ab2  call dword ptr [0x5ea324] __vbaHresultCheckObj
00590ab8  mov eax, dword ptr [ebp - 0x74] 
00590abb  mov ecx, dword ptr [ebp - 0x124] 
00590ac1  push eax 
00590ac2  lea edx, [ebp - 0x80] 
00590ac5  mov dword ptr [ebp - 0x74], 0 
00590acc  mov ebx, dword ptr [ecx] 
00590ace  push edx 
00590acf  call edi 
00590ad1  push eax 
00590ad2  mov dword ptr [ebp - 0x2bc], ebx 
00590ad8  mov ebx, dword ptr [ebp - 0x124] 
00590ade  mov eax, dword ptr [ebp - 0x2bc] 
00590ae4  push ebx 
00590ae5  call dword ptr [eax + 0x5c] 
00590ae8  test eax, eax 
00590aea  jge 0x590afb 
00590aec  push 0x5c 
00590aee  push 0x40c980 
00590af3  push ebx 
00590af4  push eax 
00590af5  call dword ptr [0x5ea324] __vbaHresultCheckObj
00590afb  lea ecx, [ebp - 0x70] 
00590afe  push ecx 
00590aff  lea edx, [ebp - 0x6c] 
00590b02  push edx 
00590b03  push 2 
00590b05  call dword ptr [0x5ea484] __vbaFreeStrList
00590b0b  add esp, 0xc 
00590b0e  lea eax, [ebp - 0x7c] 
00590b11  push eax 
00590b12  lea ecx, [ebp - 0x80] 
00590b15  push ecx 
00590b16  lea edx, [ebp - 0x78] 
00590b19  push edx 
00590b1a  push 3 
00590b1c  call dword ptr [0x5ea300] __vbaFreeObjList
00590b22  add esp, 0x10 
00590b25  lea ecx, [ebp - 0x9c] 
00590b2b  call dword ptr [0x5ea2d8] __vbaFreeVar
00590b31  mov eax, dword ptr [esi] 
00590b33  push esi 
00590b34  call dword ptr [eax + 0x368] 
00590b3a  push eax 
00590b3b  lea ecx, [ebp - 0x7c] 
00590b3e  push ecx 
00590b3f  call edi 
00590b41  mov dword ptr [ebp - 0x11c], eax 
00590b47  mov eax, dword ptr [0x5e136c] 
00590b4c  test eax, eax 
00590b4e  jne 0x590b60 
00590b50  push 0x5e136c 
00590b55  push 0x40c8e8 
00590b5a  call dword ptr [0x5ea460] __vbaNew2
00590b60  mov ebx, dword ptr [0x5e136c] 
00590b66  xor edx, edx 
00590b68  mov dx, word ptr [0x5e0088] 
00590b6f  push 0x410434 
00590b74  mov dword ptr [ebp - 0x114], ebx 
00590b7a  push edx 
00590b7b  call dword ptr [0x5ea2b8] __vbaStrI2
00590b81  mov edx, eax 
00590b83  lea ecx, [ebp - 0x6c] 
00590b86  call dword ptr [0x5ea4e8] __vbaStrMove
00590b8c  push eax 
00590b8d  call dword ptr [0x5ea318] __vbaStrCat
00590b93  mov edx, eax 
00590b95  lea ecx, [ebp - 0x70] 
00590b98  call dword ptr [0x5ea4e8] __vbaStrMove
00590b9e  push eax 
00590b9f  push 0x41049c 
00590ba4  call dword ptr [0x5ea318] __vbaStrCat
00590baa  mov dword ptr [ebp - 0x94], eax 
00590bb0  lea eax, [ebp - 0x74] 
00590bb3  push eax 
00590bb4  lea ecx, [ebp - 0x34] 
00590bb7  mov dword ptr [ebp - 0x9c], 8 
00590bc1  mov ebx, dword ptr [ebx] 
00590bc3  push ecx 
00590bc4  call dword ptr [0x5ea450] __vbaI2Var
00590bca  mov ecx, dword ptr [ebp - 0x98] 
00590bd0  mov dword ptr [ebp - 0x2c0], ebx 
00590bd6  mov ebx, dword ptr [ebp - 0x114] 
00590bdc  push eax 
00590bdd  mov eax, dword ptr [ebp - 0x9c] 
00590be3  sub esp, 0x10 
00590be6  mov edx, esp 
00590be8  mov dword ptr [edx], eax 
00590bea  mov eax, dword ptr [ebp - 0x94] 
00590bf0  mov dword ptr [edx + 4], ecx 
00590bf3  mov ecx, dword ptr [ebp - 0x90] 
00590bf9  mov dword ptr [edx + 8], eax 
00590bfc  mov dword ptr [edx + 0xc], ecx 
00590bff  mov edx, dword ptr [ebp - 0x2c0] 
00590c05  push ebx 
00590c06  call dword ptr [edx + 0x34] 
00590c09  test eax, eax 
00590c0b  jge 0x590c1c 
00590c0d  push 0x34 
00590c0f  push 0x40c8d8 
00590c14  push ebx 
00590c15  push eax 
00590c16  call dword ptr [0x5ea324] __vbaHresultCheckObj
00590c1c  mov eax, dword ptr [ebp - 0x74] 
00590c1f  mov ecx, dword ptr [ebp - 0x11c] 
00590c25  push eax 
00590c26  lea edx, [ebp - 0x78] 
00590c29  mov dword ptr [ebp - 0x74], 0 
00590c30  mov ebx, dword ptr [ecx] 
00590c32  push edx 
00590c33  call edi 
00590c35  push eax 
00590c36  mov dword ptr [ebp - 0x2c4], ebx 
00590c3c  mov ebx, dword ptr [ebp - 0x11c] 
00590c42  mov eax, dword ptr [ebp - 0x2c4] 
00590c48  push ebx 
00590c49  call dword ptr [eax + 0x5c] 
00590c4c  test eax, eax 
00590c4e  jge 0x590c5f 
00590c50  push 0x5c 
00590c52  push 0x40c980 
00590c57  push ebx 
00590c58  push eax 
00590c59  call dword ptr [0x5ea324] __vbaHresultCheckObj
00590c5f  lea ecx, [ebp - 0x70] 
00590c62  push ecx 
00590c63  lea edx, [ebp - 0x6c] 
00590c66  push edx 
00590c67  push 2 
00590c69  call dword ptr [0x5ea484] __vbaFreeStrList
00590c6f  add esp, 0xc 
00590c72  lea eax, [ebp - 0x7c] 
00590c75  push eax 
00590c76  lea ecx, [ebp - 0x78] 
00590c79  push ecx 
00590c7a  push 2 
00590c7c  call dword ptr [0x5ea300] __vbaFreeObjList
00590c82  add esp, 0xc 
00590c85  lea ecx, [ebp - 0x9c] 
00590c8b  call dword ptr [0x5ea2d8] __vbaFreeVar
00590c91  mov edx, dword ptr [esi] 
00590c93  push esi 
00590c94  call dword ptr [edx + 0x350] 
00590c9a  push eax 
00590c9b  lea eax, [ebp - 0x7c] 
00590c9e  push eax 
00590c9f  call edi 
00590ca1  mov dword ptr [ebp - 0x11c], eax 
00590ca7  mov eax, dword ptr [0x5e136c] 
00590cac  test eax, eax 
00590cae  jne 0x590cc0 
00590cb0  push 0x5e136c 
00590cb5  push 0x40c8e8 
00590cba  call dword ptr [0x5ea460] __vbaNew2
00590cc0  mov ebx, dword ptr [0x5e136c] 
00590cc6  xor ecx, ecx 
00590cc8  mov cx, word ptr [0x5e0088] 
00590ccf  push 0x40c93c 
00590cd4  mov dword ptr [ebp - 0x114], ebx 
00590cda  push ecx 
00590cdb  call dword ptr [0x5ea2b8] __vbaStrI2
00590ce1  mov edx, eax 
00590ce3  lea ecx, [ebp - 0x6c] 
00590ce6  call dword ptr [0x5ea4e8] __vbaStrMove
00590cec  push eax 
00590ced  call dword ptr [0x5ea318] __vbaStrCat
00590cf3  mov edx, eax 
00590cf5  lea ecx, [ebp - 0x70] 
00590cf8  call dword ptr [0x5ea4e8] __vbaStrMove
00590cfe  push eax 
00590cff  push 0x4104b0 
00590d04  call dword ptr [0x5ea318] __vbaStrCat
00590d0a  mov dword ptr [ebp - 0x94], eax 
00590d10  lea edx, [ebp - 0x74] 
00590d13  push edx 
00590d14  lea eax, [ebp - 0x34] 
00590d17  mov dword ptr [ebp - 0x9c], 8 
00590d21  mov ebx, dword ptr [ebx] 
00590d23  push eax 
00590d24  call dword ptr [0x5ea450] __vbaI2Var
00590d2a  mov edx, dword ptr [ebp - 0x9c] 
00590d30  mov dword ptr [ebp - 0x2c8], ebx 
00590d36  mov ebx, dword ptr [ebp - 0x114] 
00590d3c  push eax 
00590d3d  mov eax, dword ptr [ebp - 0x98] 
00590d43  sub esp, 0x10 
00590d46  mov ecx, esp 
00590d48  mov dword ptr [ecx], edx 
00590d4a  mov edx, dword ptr [ebp - 0x94] 
00590d50  mov dword ptr [ecx + 4], eax 
00590d53  mov eax, dword ptr [ebp - 0x90] 
00590d59  mov dword ptr [ecx + 8], edx 
00590d5c  mov dword ptr [ecx + 0xc], eax 
00590d5f  mov ecx, dword ptr [ebp - 0x2c8] 
00590d65  push ebx 
00590d66  call dword ptr [ecx + 0x34] 
00590d69  test eax, eax 
00590d6b  jge 0x590d7c 
00590d6d  push 0x34 
00590d6f  push 0x40c8d8 
00590d74  push ebx 
00590d75  push eax 
00590d76  call dword ptr [0x5ea324] __vbaHresultCheckObj
00590d7c  mov eax, dword ptr [ebp - 0x74] 
00590d7f  mov edx, dword ptr [ebp - 0x11c] 
00590d85  push eax 
00590d86  lea eax, [ebp - 0x78] 
00590d89  mov dword ptr [ebp - 0x74], 0 
00590d90  mov ebx, dword ptr [edx] 
00590d92  push eax 
00590d93  call edi 
00590d95  mov dword ptr [ebp - 0x2cc], ebx 
00590d9b  mov ebx, dword ptr [ebp - 0x11c] 
00590da1  mov ecx, dword ptr [ebp - 0x2cc] 
00590da7  push eax 
00590da8  push ebx 
00590da9  call dword ptr [ecx + 0x5c] 
00590dac  test eax, eax 
00590dae  jge 0x590dbf 
00590db0  push 0x5c 
00590db2  push 0x40c980 
00590db7  push ebx 
00590db8  push eax 
00590db9  call dword ptr [0x5ea324] __vbaHresultCheckObj
00590dbf  lea edx, [ebp - 0x70] 
00590dc2  push edx 
00590dc3  lea eax, [ebp - 0x6c] 
00590dc6  push eax 
00590dc7  push 2 
00590dc9  call dword ptr [0x5ea484] __vbaFreeStrList
00590dcf  add esp, 0xc 
00590dd2  lea ecx, [ebp - 0x7c] 
00590dd5  push ecx 
00590dd6  lea edx, [ebp - 0x78] 
00590dd9  push edx 
00590dda  push 2 
00590ddc  call dword ptr [0x5ea300] __vbaFreeObjList
00590de2  add esp, 0xc 
00590de5  lea ecx, [ebp - 0x9c] 
00590deb  call dword ptr [0x5ea2d8] __vbaFreeVar
00590df1  mov eax, dword ptr [esi] 
00590df3  push esi 
00590df4  call dword ptr [eax + 0x34c] 
00590dfa  push eax 
00590dfb  lea ecx, [ebp - 0x7c] 
00590dfe  push ecx 
00590dff  call edi 
00590e01  mov dword ptr [ebp - 0x11c], eax 
00590e07  mov eax, dword ptr [0x5e136c] 
00590e0c  test eax, eax 
00590e0e  jne 0x590e20 
00590e10  push 0x5e136c 
00590e15  push 0x40c8e8 
00590e1a  call dword ptr [0x5ea460] __vbaNew2
00590e20  mov ebx, dword ptr [0x5e136c] 
00590e26  xor edx, edx 
00590e28  mov dx, word ptr [0x5e0088] 
00590e2f  push 0x40c93c 
00590e34  mov dword ptr [ebp - 0x114], ebx 
00590e3a  push edx 
00590e3b  call dword ptr [0x5ea2b8] __vbaStrI2
00590e41  mov edx, eax 
00590e43  lea ecx, [ebp - 0x6c] 
00590e46  call dword ptr [0x5ea4e8] __vbaStrMove
00590e4c  push eax 
00590e4d  call dword ptr [0x5ea318] __vbaStrCat
00590e53  mov edx, eax 
00590e55  lea ecx, [ebp - 0x70] 
00590e58  call dword ptr [0x5ea4e8] __vbaStrMove
00590e5e  push eax 
00590e5f  push 0x4104c8 
00590e64  call dword ptr [0x5ea318] __vbaStrCat
00590e6a  mov dword ptr [ebp - 0x94], eax 
00590e70  lea eax, [ebp - 0x74] 
00590e73  push eax 
00590e74  lea ecx, [ebp - 0x34] 
00590e77  mov dword ptr [ebp - 0x9c], 8 
00590e81  mov ebx, dword ptr [ebx] 
00590e83  push ecx 
00590e84  call dword ptr [0x5ea450] __vbaI2Var
00590e8a  mov ecx, dword ptr [ebp - 0x98] 
00590e90  mov dword ptr [ebp - 0x2d0], ebx 
00590e96  mov ebx, dword ptr [ebp - 0x114] 
00590e9c  push eax 
00590e9d  mov eax, dword ptr [ebp - 0x9c] 
00590ea3  sub esp, 0x10 
00590ea6  mov edx, esp 
00590ea8  mov dword ptr [edx], eax 
00590eaa  mov eax, dword ptr [ebp - 0x94] 
00590eb0  mov dword ptr [edx + 4], ecx 
00590eb3  mov ecx, dword ptr [ebp - 0x90] 
00590eb9  mov dword ptr [edx + 8], eax 
00590ebc  mov dword ptr [edx + 0xc], ecx 
00590ebf  mov edx, dword ptr [ebp - 0x2d0] 
00590ec5  push ebx 
00590ec6  call dword ptr [edx + 0x34] 
00590ec9  test eax, eax 
00590ecb  jge 0x590edc 
00590ecd  push 0x34 
00590ecf  push 0x40c8d8 
00590ed4  push ebx 
00590ed5  push eax 
00590ed6  call dword ptr [0x5ea324] __vbaHresultCheckObj
00590edc  mov eax, dword ptr [ebp - 0x74] 
00590edf  mov ecx, dword ptr [ebp - 0x11c] 
00590ee5  push eax 
00590ee6  lea edx, [ebp - 0x78] 
00590ee9  mov dword ptr [ebp - 0x74], 0 
00590ef0  mov ebx, dword ptr [ecx] 
00590ef2  push edx 
00590ef3  call edi 
00590ef5  push eax 
00590ef6  mov dword ptr [ebp - 0x2d4], ebx 
00590efc  mov ebx, dword ptr [ebp - 0x11c] 
00590f02  mov eax, dword ptr [ebp - 0x2d4] 
00590f08  push ebx 
00590f09  call dword ptr [eax + 0x5c] 
00590f0c  test eax, eax 
00590f0e  jge 0x590f1f 
00590f10  push 0x5c 
00590f12  push 0x40c980 
00590f17  push ebx 
00590f18  push eax 
00590f19  call dword ptr [0x5ea324] __vbaHresultCheckObj
00590f1f  lea ecx, [ebp - 0x70] 
00590f22  push ecx 
00590f23  lea edx, [ebp - 0x6c] 
00590f26  push edx 
00590f27  push 2 
00590f29  call dword ptr [0x5ea484] __vbaFreeStrList
00590f2f  add esp, 0xc 
00590f32  lea eax, [ebp - 0x7c] 
00590f35  push eax 
00590f36  lea ecx, [ebp - 0x78] 
00590f39  push ecx 
00590f3a  push 2 
00590f3c  call dword ptr [0x5ea300] __vbaFreeObjList
00590f42  add esp, 0xc 
00590f45  lea ecx, [ebp - 0x9c] 
00590f4b  call dword ptr [0x5ea2d8] __vbaFreeVar
00590f51  mov edx, dword ptr [esi] 
00590f53  push esi 
00590f54  call dword ptr [edx + 0x354] 
00590f5a  push eax 
00590f5b  lea eax, [ebp - 0x7c] 
00590f5e  push eax 
00590f5f  call edi 
00590f61  mov dword ptr [ebp - 0x11c], eax 
00590f67  mov eax, dword ptr [0x5e136c] 
00590f6c  test eax, eax 
00590f6e  jne 0x590f80 
00590f70  push 0x5e136c 
00590f75  push 0x40c8e8 
00590f7a  call dword ptr [0x5ea460] __vbaNew2
00590f80  mov ebx, dword ptr [0x5e136c] 
00590f86  xor ecx, ecx 
00590f88  mov cx, word ptr [0x5e0088] 
00590f8f  push 0x40c93c 
00590f94  mov dword ptr [ebp - 0x114], ebx 
00590f9a  push ecx 
00590f9b  call dword ptr [0x5ea2b8] __vbaStrI2
00590fa1  mov edx, eax 
00590fa3  lea ecx, [ebp - 0x6c] 
00590fa6  call dword ptr [0x5ea4e8] __vbaStrMove
00590fac  push eax 
00590fad  call dword ptr [0x5ea318] __vbaStrCat
00590fb3  mov edx, eax 
00590fb5  lea ecx, [ebp - 0x70] 
00590fb8  call dword ptr [0x5ea4e8] __vbaStrMove
00590fbe  push eax 
00590fbf  push 0x41046c 
00590fc4  call dword ptr [0x5ea318] __vbaStrCat
00590fca  mov dword ptr [ebp - 0x94], eax 
00590fd0  lea edx, [ebp - 0x74] 
00590fd3  push edx 
00590fd4  lea eax, [ebp - 0x34] 
00590fd7  mov dword ptr [ebp - 0x9c], 8 
00590fe1  mov ebx, dword ptr [ebx] 
00590fe3  push eax 
00590fe4  call dword ptr [0x5ea450] __vbaI2Var
00590fea  mov edx, dword ptr [ebp - 0x9c] 
00590ff0  mov dword ptr [ebp - 0x2d8], ebx 
00590ff6  mov ebx, dword ptr [ebp - 0x114] 
00590ffc  push eax 
00590ffd  mov eax, dword ptr [ebp - 0x98] 
00591003  sub esp, 0x10 
00591006  mov ecx, esp 
00591008  mov dword ptr [ecx], edx 
0059100a  mov edx, dword ptr [ebp - 0x94] 
00591010  mov dword ptr [ecx + 4], eax 
00591013  mov eax, dword ptr [ebp - 0x90] 
00591019  mov dword ptr [ecx + 8], edx 
0059101c  mov dword ptr [ecx + 0xc], eax 
0059101f  mov ecx, dword ptr [ebp - 0x2d8] 
00591025  push ebx 
00591026  call dword ptr [ecx + 0x34] 
00591029  test eax, eax 
0059102b  jge 0x59103c 
0059102d  push 0x34 
0059102f  push 0x40c8d8 
00591034  push ebx 
00591035  push eax 
00591036  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059103c  mov eax, dword ptr [ebp - 0x74] 
0059103f  mov edx, dword ptr [ebp - 0x11c] 
00591045  push eax 
00591046  lea eax, [ebp - 0x78] 
00591049  mov dword ptr [ebp - 0x74], 0 
00591050  mov ebx, dword ptr [edx] 
00591052  push eax 
00591053  call edi 
00591055  mov dword ptr [ebp - 0x2dc], ebx 
0059105b  mov ebx, dword ptr [ebp - 0x11c] 
00591061  mov ecx, dword ptr [ebp - 0x2dc] 
00591067  push eax 
00591068  push ebx 
00591069  call dword ptr [ecx + 0x5c] 
0059106c  test eax, eax 
0059106e  jge 0x59107f 
00591070  push 0x5c 
00591072  push 0x40c980 
00591077  push ebx 
00591078  push eax 
00591079  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059107f  lea edx, [ebp - 0x70] 
00591082  push edx 
00591083  lea eax, [ebp - 0x6c] 
00591086  push eax 
00591087  push 2 
00591089  call dword ptr [0x5ea484] __vbaFreeStrList
0059108f  add esp, 0xc 
00591092  lea ecx, [ebp - 0x7c] 
00591095  push ecx 
00591096  lea edx, [ebp - 0x78] 
00591099  push edx 
0059109a  push 2 
0059109c  call dword ptr [0x5ea300] __vbaFreeObjList
005910a2  add esp, 0xc 
005910a5  lea ecx, [ebp - 0x9c] 
005910ab  call dword ptr [0x5ea2d8] __vbaFreeVar
005910b1  mov eax, dword ptr [esi] 
005910b3  push esi 
005910b4  call dword ptr [eax + 0x358] 
005910ba  push eax 
005910bb  lea ecx, [ebp - 0x7c] 
005910be  push ecx 
005910bf  call edi 
005910c1  mov dword ptr [ebp - 0x11c], eax 
005910c7  mov eax, dword ptr [0x5e136c] 
005910cc  test eax, eax 
005910ce  jne 0x5910e0 
005910d0  push 0x5e136c 
005910d5  push 0x40c8e8 
005910da  call dword ptr [0x5ea460] __vbaNew2
005910e0  mov ebx, dword ptr [0x5e136c] 
005910e6  xor edx, edx 
005910e8  mov dx, word ptr [0x5e0088] 
005910ef  push 0x40c93c 
005910f4  mov dword ptr [ebp - 0x114], ebx 
005910fa  push edx 
005910fb  call dword ptr [0x5ea2b8] __vbaStrI2
00591101  mov edx, eax 
00591103  lea ecx, [ebp - 0x6c] 
00591106  call dword ptr [0x5ea4e8] __vbaStrMove
0059110c  push eax 
0059110d  call dword ptr [0x5ea318] __vbaStrCat
00591113  mov edx, eax 
00591115  lea ecx, [ebp - 0x70] 
00591118  call dword ptr [0x5ea4e8] __vbaStrMove
0059111e  push eax 
0059111f  push 0x410484 
00591124  call dword ptr [0x5ea318] __vbaStrCat
0059112a  mov dword ptr [ebp - 0x94], eax 
00591130  lea eax, [ebp - 0x74] 
00591133  push eax 
00591134  lea ecx, [ebp - 0x34] 
00591137  mov dword ptr [ebp - 0x9c], 8 
00591141  mov ebx, dword ptr [ebx] 
00591143  push ecx 
00591144  call dword ptr [0x5ea450] __vbaI2Var
0059114a  mov ecx, dword ptr [ebp - 0x98] 
00591150  mov dword ptr [ebp - 0x2e0], ebx 
00591156  mov ebx, dword ptr [ebp - 0x114] 
0059115c  push eax 
0059115d  mov eax, dword ptr [ebp - 0x9c] 
00591163  sub esp, 0x10 
00591166  mov edx, esp 
00591168  mov dword ptr [edx], eax 
0059116a  mov eax, dword ptr [ebp - 0x94] 
00591170  mov dword ptr [edx + 4], ecx 
00591173  mov ecx, dword ptr [ebp - 0x90] 
00591179  mov dword ptr [edx + 8], eax 
0059117c  mov dword ptr [edx + 0xc], ecx 
0059117f  mov edx, dword ptr [ebp - 0x2e0] 
00591185  push ebx 
00591186  call dword ptr [edx + 0x34] 
00591189  test eax, eax 
0059118b  jge 0x59119c 
0059118d  push 0x34 
0059118f  push 0x40c8d8 
00591194  push ebx 
00591195  push eax 
00591196  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059119c  mov eax, dword ptr [ebp - 0x74] 
0059119f  mov ecx, dword ptr [ebp - 0x11c] 
005911a5  push eax 
005911a6  lea edx, [ebp - 0x78] 
005911a9  mov dword ptr [ebp - 0x74], 0 
005911b0  mov ebx, dword ptr [ecx] 
005911b2  push edx 
005911b3  call edi 
005911b5  push eax 
005911b6  mov dword ptr [ebp - 0x2e4], ebx 
005911bc  mov ebx, dword ptr [ebp - 0x11c] 
005911c2  mov eax, dword ptr [ebp - 0x2e4] 
005911c8  push ebx 
005911c9  call dword ptr [eax + 0x5c] 
005911cc  test eax, eax 
005911ce  jge 0x5911df 
005911d0  push 0x5c 
005911d2  push 0x40c980 
005911d7  push ebx 
005911d8  push eax 
005911d9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005911df  lea ecx, [ebp - 0x70] 
005911e2  push ecx 
005911e3  lea edx, [ebp - 0x6c] 
005911e6  push edx 
005911e7  push 2 
005911e9  call dword ptr [0x5ea484] __vbaFreeStrList
005911ef  add esp, 0xc 
005911f2  lea eax, [ebp - 0x7c] 
005911f5  push eax 
005911f6  lea ecx, [ebp - 0x78] 
005911f9  push ecx 
005911fa  push 2 
005911fc  call dword ptr [0x5ea300] __vbaFreeObjList
00591202  add esp, 0xc 
00591205  lea ecx, [ebp - 0x9c] 
0059120b  call dword ptr [0x5ea2d8] __vbaFreeVar
00591211  mov edx, dword ptr [esi] 
00591213  push esi 
00591214  call dword ptr [edx + 0x330] 
0059121a  push eax 
0059121b  lea eax, [ebp - 0x78] 
0059121e  push eax 
0059121f  call edi 
00591221  lea edx, [ebp - 0x7c] 
00591224  push edx 
00591225  mov ebx, eax 
00591227  mov ecx, dword ptr [ebx] 
00591229  push 0 
0059122b  push ebx 
0059122c  call dword ptr [ecx + 0x40] 
0059122f  test eax, eax 
00591231  jge 0x591242 
00591233  push 0x40 
00591235  push 0x40dadc 
0059123a  push ebx 
0059123b  push eax 
0059123c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00591242  mov eax, dword ptr [ebp - 0x7c] 
00591245  mov dword ptr [ebp - 0x124], eax 
0059124b  mov eax, dword ptr [0x5e136c] 
00591250  test eax, eax 
00591252  jne 0x591264 
00591254  push 0x5e136c 
00591259  push 0x40c8e8 
0059125e  call dword ptr [0x5ea460] __vbaNew2
00591264  mov ebx, dword ptr [0x5e136c] 
0059126a  xor ecx, ecx 
0059126c  mov cx, word ptr [0x5e0088] 
00591273  push 0x4104dc 
00591278  mov dword ptr [ebp - 0x114], ebx 
0059127e  push ecx 
0059127f  call dword ptr [0x5ea2b8] __vbaStrI2
00591285  mov edx, eax 
00591287  lea ecx, [ebp - 0x6c] 
0059128a  call dword ptr [0x5ea4e8] __vbaStrMove
00591290  push eax 
00591291  call dword ptr [0x5ea318] __vbaStrCat
00591297  mov edx, eax 
00591299  lea ecx, [ebp - 0x70] 
0059129c  call dword ptr [0x5ea4e8] __vbaStrMove
005912a2  push eax 
005912a3  push 0x4104ec 
005912a8  call dword ptr [0x5ea318] __vbaStrCat
005912ae  mov dword ptr [ebp - 0x94], eax 
005912b4  lea edx, [ebp - 0x74] 
005912b7  push edx 
005912b8  lea eax, [ebp - 0x34] 
005912bb  mov dword ptr [ebp - 0x9c], 8 
005912c5  mov ebx, dword ptr [ebx] 
005912c7  push eax 
005912c8  call dword ptr [0x5ea450] __vbaI2Var
005912ce  mov edx, dword ptr [ebp - 0x9c] 
005912d4  mov dword ptr [ebp - 0x2e8], ebx 
005912da  mov ebx, dword ptr [ebp - 0x114] 
005912e0  push eax 
005912e1  mov eax, dword ptr [ebp - 0x98] 
005912e7  sub esp, 0x10 
005912ea  mov ecx, esp 
005912ec  mov dword ptr [ecx], edx 
005912ee  mov edx, dword ptr [ebp - 0x94] 
005912f4  mov dword ptr [ecx + 4], eax 
005912f7  mov eax, dword ptr [ebp - 0x90] 
005912fd  mov dword ptr [ecx + 8], edx 
00591300  mov dword ptr [ecx + 0xc], eax 
00591303  mov ecx, dword ptr [ebp - 0x2e8] 
00591309  push ebx 
0059130a  call dword ptr [ecx + 0x34] 
0059130d  test eax, eax 
0059130f  jge 0x591320 
00591311  push 0x34 
00591313  push 0x40c8d8 
00591318  push ebx 
00591319  push eax 
0059131a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00591320  mov eax, dword ptr [ebp - 0x74] 
00591323  mov edx, dword ptr [ebp - 0x124] 
00591329  push eax 
0059132a  lea eax, [ebp - 0x80] 
0059132d  mov dword ptr [ebp - 0x74], 0 
00591334  mov ebx, dword ptr [edx] 
00591336  push eax 
00591337  call edi 
00591339  mov dword ptr [ebp - 0x2ec], ebx 
0059133f  mov ebx, dword ptr [ebp - 0x124] 
00591345  mov ecx, dword ptr [ebp - 0x2ec] 
0059134b  push eax 
0059134c  push ebx 
0059134d  call dword ptr [ecx + 0x64] 
00591350  test eax, eax 
00591352  jge 0x591363 
00591354  push 0x64 
00591356  push 0x40d8e0 
0059135b  push ebx 
0059135c  push eax 
0059135d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00591363  lea edx, [ebp - 0x70] 
00591366  push edx 
00591367  lea eax, [ebp - 0x6c] 
0059136a  push eax 
0059136b  push 2 
0059136d  call dword ptr [0x5ea484] __vbaFreeStrList
00591373  add esp, 0xc 
00591376  lea ecx, [ebp - 0x7c] 
00591379  push ecx 
0059137a  lea edx, [ebp - 0x80] 
0059137d  push edx 
0059137e  lea eax, [ebp - 0x78] 
00591381  push eax 
00591382  push 3 
00591384  call dword ptr [0x5ea300] __vbaFreeObjList
0059138a  add esp, 0x10 
0059138d  lea ecx, [ebp - 0x9c] 
00591393  call dword ptr [0x5ea2d8] __vbaFreeVar
00591399  mov ecx, dword ptr [esi] 
0059139b  push esi 
0059139c  call dword ptr [ecx + 0x330] 
005913a2  push eax 
005913a3  lea edx, [ebp - 0x78] 
005913a6  push edx 
005913a7  call edi 
005913a9  lea ecx, [ebp - 0x7c] 
005913ac  push ecx 
005913ad  mov ebx, eax 
005913af  mov eax, dword ptr [ebx] 
005913b1  push 1 
005913b3  push ebx 
005913b4  call dword ptr [eax + 0x40] 
005913b7  test eax, eax 
005913b9  jge 0x5913ca 
005913bb  push 0x40 
005913bd  push 0x40dadc 
005913c2  push ebx 
005913c3  push eax 
005913c4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005913ca  mov eax, dword ptr [0x5e136c] 
005913cf  test eax, eax 
005913d1  mov edx, dword ptr [ebp - 0x7c] 
005913d4  mov dword ptr [ebp - 0x124], edx 
005913da  jne 0x5913ec 
005913dc  push 0x5e136c 
005913e1  push 0x40c8e8 
005913e6  call dword ptr [0x5ea460] __vbaNew2
005913ec  mov ebx, dword ptr [0x5e136c] 
005913f2  xor eax, eax 
005913f4  mov ax, word ptr [0x5e0088] 
005913fa  push 0x4104dc 
005913ff  mov dword ptr [ebp - 0x114], ebx 
00591405  push eax 
00591406  call dword ptr [0x5ea2b8] __vbaStrI2
0059140c  mov edx, eax 
0059140e  lea ecx, [ebp - 0x6c] 
00591411  call dword ptr [0x5ea4e8] __vbaStrMove
00591417  push eax 
00591418  call dword ptr [0x5ea318] __vbaStrCat
0059141e  mov edx, eax 
00591420  lea ecx, [ebp - 0x70] 
00591423  call dword ptr [0x5ea4e8] __vbaStrMove
00591429  push eax 
0059142a  push 0x410504 
0059142f  call dword ptr [0x5ea318] __vbaStrCat
00591435  lea ecx, [ebp - 0x74] 
00591438  push ecx 
00591439  lea edx, [ebp - 0x34] 
0059143c  mov dword ptr [ebp - 0x94], eax 
00591442  mov dword ptr [ebp - 0x9c], 8 
0059144c  mov ebx, dword ptr [ebx] 
0059144e  push edx 
0059144f  call dword ptr [0x5ea450] __vbaI2Var
00591455  mov ecx, dword ptr [ebp - 0x9c] 
0059145b  mov edx, dword ptr [ebp - 0x98] 
00591461  mov dword ptr [ebp - 0x2f0], ebx 
00591467  mov ebx, dword ptr [ebp - 0x114] 
0059146d  push eax 
0059146e  sub esp, 0x10 
00591471  mov eax, esp 
00591473  mov dword ptr [eax], ecx 
00591475  mov ecx, dword ptr [ebp - 0x94] 
0059147b  mov dword ptr [eax + 4], edx 
0059147e  mov edx, dword ptr [ebp - 0x90] 
00591484  mov dword ptr [eax + 8], ecx 
00591487  mov dword ptr [eax + 0xc], edx 
0059148a  mov eax, dword ptr [ebp - 0x2f0] 
00591490  push ebx 
00591491  call dword ptr [eax + 0x34] 
00591494  test eax, eax 
00591496  jge 0x5914a7 
00591498  push 0x34 
0059149a  push 0x40c8d8 
0059149f  push ebx 
005914a0  push eax 
005914a1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005914a7  mov eax, dword ptr [ebp - 0x74] 
005914aa  mov ecx, dword ptr [ebp - 0x124] 
005914b0  push eax 
005914b1  lea edx, [ebp - 0x80] 
005914b4  mov dword ptr [ebp - 0x74], 0 
005914bb  mov ebx, dword ptr [ecx] 
005914bd  push edx 
005914be  call edi 
005914c0  push eax 
005914c1  mov dword ptr [ebp - 0x2f4], ebx 
005914c7  mov ebx, dword ptr [ebp - 0x124] 
005914cd  mov eax, dword ptr [ebp - 0x2f4] 
005914d3  push ebx 
005914d4  call dword ptr [eax + 0x64] 
005914d7  test eax, eax 
005914d9  jge 0x5914ea 
005914db  push 0x64 
005914dd  push 0x40d8e0 
005914e2  push ebx 
005914e3  push eax 
005914e4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005914ea  lea ecx, [ebp - 0x70] 
005914ed  push ecx 
005914ee  lea edx, [ebp - 0x6c] 
005914f1  push edx 
005914f2  push 2 
005914f4  call dword ptr [0x5ea484] __vbaFreeStrList
005914fa  add esp, 0xc 
005914fd  lea eax, [ebp - 0x7c] 
00591500  push eax 
00591501  lea ecx, [ebp - 0x80] 
00591504  push ecx 
00591505  lea edx, [ebp - 0x78] 
00591508  push edx 
00591509  push 3 
0059150b  call dword ptr [0x5ea300] __vbaFreeObjList
00591511  add esp, 0x10 
00591514  lea ecx, [ebp - 0x9c] 
0059151a  call dword ptr [0x5ea2d8] __vbaFreeVar
00591520  mov eax, dword ptr [esi] 
00591522  push esi 
00591523  call dword ptr [eax + 0x328] 
00591529  push eax 
0059152a  lea ecx, [ebp - 0x7c] 
0059152d  push ecx 
0059152e  call edi 
00591530  mov dword ptr [ebp - 0x11c], eax 
00591536  mov eax, dword ptr [0x5e136c] 
0059153b  test eax, eax 
0059153d  jne 0x59154f 
0059153f  push 0x5e136c 
00591544  push 0x40c8e8 
00591549  call dword ptr [0x5ea460] __vbaNew2
0059154f  mov ebx, dword ptr [0x5e136c] 
00591555  xor edx, edx 
00591557  mov dx, word ptr [0x5e0088] 
0059155e  push 0x4104dc 
00591563  mov dword ptr [ebp - 0x114], ebx 
00591569  push edx 
0059156a  call dword ptr [0x5ea2b8] __vbaStrI2
00591570  mov edx, eax 
00591572  lea ecx, [ebp - 0x6c] 
00591575  call dword ptr [0x5ea4e8] __vbaStrMove
0059157b  push eax 
0059157c  call dword ptr [0x5ea318] __vbaStrCat
00591582  mov edx, eax 
00591584  lea ecx, [ebp - 0x70] 
00591587  call dword ptr [0x5ea4e8] __vbaStrMove
0059158d  push eax 
0059158e  push 0x41051c 
00591593  call dword ptr [0x5ea318] __vbaStrCat
00591599  mov dword ptr [ebp - 0x94], eax 
0059159f  lea eax, [ebp - 0x74] 
005915a2  push eax 
005915a3  lea ecx, [ebp - 0x34] 
005915a6  mov dword ptr [ebp - 0x9c], 8 
005915b0  mov ebx, dword ptr [ebx] 
005915b2  push ecx 
005915b3  call dword ptr [0x5ea450] __vbaI2Var
005915b9  mov ecx, dword ptr [ebp - 0x98] 
005915bf  mov dword ptr [ebp - 0x2f8], ebx 
005915c5  mov ebx, dword ptr [ebp - 0x114] 
005915cb  push eax 
005915cc  mov eax, dword ptr [ebp - 0x9c] 
005915d2  sub esp, 0x10 
005915d5  mov edx, esp 
005915d7  mov dword ptr [edx], eax 
005915d9  mov eax, dword ptr [ebp - 0x94] 
005915df  mov dword ptr [edx + 4], ecx 
005915e2  mov ecx, dword ptr [ebp - 0x90] 
005915e8  mov dword ptr [edx + 8], eax 
005915eb  mov dword ptr [edx + 0xc], ecx 
005915ee  mov edx, dword ptr [ebp - 0x2f8] 
005915f4  push ebx 
005915f5  call dword ptr [edx + 0x34] 
005915f8  test eax, eax 
005915fa  jge 0x59160b 
005915fc  push 0x34 
005915fe  push 0x40c8d8 
00591603  push ebx 
00591604  push eax 
00591605  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059160b  mov eax, dword ptr [ebp - 0x74] 
0059160e  mov ecx, dword ptr [ebp - 0x11c] 
00591614  push eax 
00591615  lea edx, [ebp - 0x78] 
00591618  mov dword ptr [ebp - 0x74], 0 
0059161f  mov ebx, dword ptr [ecx] 
00591621  push edx 
00591622  call edi 
00591624  push eax 
00591625  mov dword ptr [ebp - 0x2fc], ebx 
0059162b  mov ebx, dword ptr [ebp - 0x11c] 
00591631  mov eax, dword ptr [ebp - 0x2fc] 
00591637  push ebx 
00591638  call dword ptr [eax + 0x64] 
0059163b  test eax, eax 
0059163d  jge 0x59164e 
0059163f  push 0x64 
00591641  push 0x40d8e0 
00591646  push ebx 
00591647  push eax 
00591648  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059164e  lea ecx, [ebp - 0x70] 
00591651  push ecx 
00591652  lea edx, [ebp - 0x6c] 
00591655  push edx 
00591656  push 2 
00591658  call dword ptr [0x5ea484] __vbaFreeStrList
0059165e  add esp, 0xc 
00591661  lea eax, [ebp - 0x7c] 
00591664  push eax 
00591665  lea ecx, [ebp - 0x78] 
00591668  push ecx 
00591669  push 2 
0059166b  call dword ptr [0x5ea300] __vbaFreeObjList
00591671  add esp, 0xc 
00591674  lea ecx, [ebp - 0x9c] 
0059167a  call dword ptr [0x5ea2d8] __vbaFreeVar
00591680  mov eax, dword ptr [0x5e136c] 
00591685  test eax, eax 
00591687  jne 0x591699 
00591689  push 0x5e136c 
0059168e  push 0x40c8e8 
00591693  call dword ptr [0x5ea460] __vbaNew2
00591699  mov ebx, dword ptr [0x5e136c] 
0059169f  xor edx, edx 
005916a1  mov dx, word ptr [0x5e0088] 
005916a8  push 0x4104dc 
005916ad  mov dword ptr [ebp - 0x114], ebx 
005916b3  push edx 
005916b4  call dword ptr [0x5ea2b8] __vbaStrI2
005916ba  mov edx, eax 
005916bc  lea ecx, [ebp - 0x6c] 
005916bf  call dword ptr [0x5ea4e8] __vbaStrMove
005916c5  push eax 
005916c6  call dword ptr [0x5ea318] __vbaStrCat
005916cc  mov edx, eax 
005916ce  lea ecx, [ebp - 0x70] 
005916d1  call dword ptr [0x5ea4e8] __vbaStrMove
005916d7  push eax 
005916d8  push 0x410544 
005916dd  call dword ptr [0x5ea318] __vbaStrCat
005916e3  mov dword ptr [ebp - 0x94], eax 
005916e9  lea eax, [ebp - 0x74] 
005916ec  push eax 
005916ed  lea ecx, [ebp - 0x34] 
005916f0  mov dword ptr [ebp - 0x9c], 8 
005916fa  mov ebx, dword ptr [ebx] 
005916fc  push ecx 
005916fd  call dword ptr [0x5ea450] __vbaI2Var
00591703  mov ecx, dword ptr [ebp - 0x98] 
00591709  mov dword ptr [ebp - 0x300], ebx 
0059170f  mov ebx, dword ptr [ebp - 0x114] 
00591715  push eax 
00591716  mov eax, dword ptr [ebp - 0x9c] 
0059171c  sub esp, 0x10 
0059171f  mov edx, esp 
00591721  mov dword ptr [edx], eax 
00591723  mov eax, dword ptr [ebp - 0x94] 
00591729  mov dword ptr [edx + 4], ecx 
0059172c  mov ecx, dword ptr [ebp - 0x90] 
00591732  mov dword ptr [edx + 8], eax 
00591735  mov dword ptr [edx + 0xc], ecx 
00591738  mov edx, dword ptr [ebp - 0x300] 
0059173e  push ebx 
0059173f  call dword ptr [edx + 0x34] 
00591742  test eax, eax 
00591744  jge 0x591755 
00591746  push 0x34 
00591748  push 0x40c8d8 
0059174d  push ebx 
0059174e  push eax 
0059174f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00591755  mov eax, dword ptr [ebp - 0x74] 
00591758  sub esp, 0x10 
0059175b  mov edx, esp 
0059175d  mov ecx, 9 
00591762  mov dword ptr [edx], ecx 
00591764  mov dword ptr [ebp - 0xac], ecx 
0059176a  mov ecx, dword ptr [ebp - 0xa8] 
00591770  mov dword ptr [edx + 4], ecx 
00591773  mov ecx, dword ptr [esi] 
00591775  mov dword ptr [edx + 8], eax 
00591778  mov dword ptr [ebp - 0xa4], eax 
0059177e  mov eax, dword ptr [ebp - 0xa0] 
00591784  push 1 
00591786  push esi 
00591787  mov dword ptr [ebp - 0x74], 0 
0059178e  mov dword ptr [edx + 0xc], eax 
00591791  call dword ptr [ecx + 0x370] 
00591797  push eax 
00591798  lea edx, [ebp - 0x78] 
0059179b  push edx 
0059179c  call edi 
0059179e  push eax 
0059179f  call dword ptr [0x5ea4fc] __vbaLateIdSt
005917a5  lea eax, [ebp - 0x70] 
005917a8  push eax 
005917a9  lea ecx, [ebp - 0x6c] 
005917ac  push ecx 
005917ad  push 2 
005917af  call dword ptr [0x5ea484] __vbaFreeStrList
005917b5  add esp, 0xc 
005917b8  lea ecx, [ebp - 0x78] 
005917bb  call dword ptr [0x5ea514] __vbaFreeObj
005917c1  lea edx, [ebp - 0xac] 
005917c7  push edx 
005917c8  lea eax, [ebp - 0x9c] 
005917ce  push eax 
005917cf  push 2 
005917d1  call dword ptr [0x5ea2f0] __vbaFreeVarList
005917d7  mov ecx, dword ptr [esi] 
005917d9  add esp, 0xc 
005917dc  push esi 
005917dd  call dword ptr [ecx + 0x33c] 
005917e3  push eax 
005917e4  lea edx, [ebp - 0x7c] 
005917e7  push edx 
005917e8  call edi 
005917ea  mov dword ptr [ebp - 0x11c], eax 
005917f0  mov eax, dword ptr [0x5e136c] 
005917f5  test eax, eax 
005917f7  jne 0x591809 
005917f9  push 0x5e136c 
005917fe  push 0x40c8e8 
00591803  call dword ptr [0x5ea460] __vbaNew2
00591809  mov ebx, dword ptr [0x5e136c] 
0059180f  xor eax, eax 
00591811  mov ax, word ptr [0x5e0088] 
00591817  push 0x410558 
0059181c  mov dword ptr [ebp - 0x114], ebx 
00591822  push eax 
00591823  call dword ptr [0x5ea2b8] __vbaStrI2
00591829  mov edx, eax 
0059182b  lea ecx, [ebp - 0x6c] 
0059182e  call dword ptr [0x5ea4e8] __vbaStrMove
00591834  push eax 
00591835  call dword ptr [0x5ea318] __vbaStrCat
0059183b  mov edx, eax 
0059183d  lea ecx, [ebp - 0x70] 
00591840  call dword ptr [0x5ea4e8] __vbaStrMove
00591846  push eax 
00591847  push 0x410568 
0059184c  call dword ptr [0x5ea318] __vbaStrCat
00591852  lea ecx, [ebp - 0x74] 
00591855  push ecx 
00591856  lea edx, [ebp - 0x34] 
00591859  mov dword ptr [ebp - 0x94], eax 
0059185f  mov dword ptr [ebp - 0x9c], 8 
00591869  mov ebx, dword ptr [ebx] 
0059186b  push edx 
0059186c  call dword ptr [0x5ea450] __vbaI2Var
00591872  mov ecx, dword ptr [ebp - 0x9c] 
00591878  mov edx, dword ptr [ebp - 0x98] 
0059187e  mov dword ptr [ebp - 0x304], ebx 
00591884  mov ebx, dword ptr [ebp - 0x114] 
0059188a  push eax 
0059188b  sub esp, 0x10 
0059188e  mov eax, esp 
00591890  mov dword ptr [eax], ecx 
00591892  mov ecx, dword ptr [ebp - 0x94] 
00591898  mov dword ptr [eax + 4], edx 
0059189b  mov edx, dword ptr [ebp - 0x90] 
005918a1  mov dword ptr [eax + 8], ecx 
005918a4  mov dword ptr [eax + 0xc], edx 
005918a7  mov eax, dword ptr [ebp - 0x304] 
005918ad  push ebx 
005918ae  call dword ptr [eax + 0x34] 
005918b1  test eax, eax 
005918b3  jge 0x5918c4 
005918b5  push 0x34 
005918b7  push 0x40c8d8 
005918bc  push ebx 
005918bd  push eax 
005918be  call dword ptr [0x5ea324] __vbaHresultCheckObj
005918c4  mov eax, dword ptr [ebp - 0x74] 
005918c7  mov ecx, dword ptr [ebp - 0x11c] 
005918cd  push eax 
005918ce  lea edx, [ebp - 0x78] 
005918d1  mov dword ptr [ebp - 0x74], 0 
005918d8  mov ebx, dword ptr [ecx] 
005918da  push edx 
005918db  call edi 
005918dd  push eax 
005918de  mov dword ptr [ebp - 0x308], ebx 
005918e4  mov ebx, dword ptr [ebp - 0x11c] 
005918ea  mov eax, dword ptr [ebp - 0x308] 
005918f0  push ebx 
005918f1  call dword ptr [eax + 0x5c] 
005918f4  test eax, eax 
005918f6  jge 0x591907 
005918f8  push 0x5c 
005918fa  push 0x40c980 
005918ff  push ebx 
00591900  push eax 
00591901  call dword ptr [0x5ea324] __vbaHresultCheckObj
00591907  lea ecx, [ebp - 0x70] 
0059190a  push ecx 
0059190b  lea edx, [ebp - 0x6c] 
0059190e  push edx 
0059190f  push 2 
00591911  call dword ptr [0x5ea484] __vbaFreeStrList
00591917  add esp, 0xc 
0059191a  lea eax, [ebp - 0x7c] 
0059191d  push eax 
0059191e  lea ecx, [ebp - 0x78] 
00591921  push ecx 
00591922  push 2 
00591924  call dword ptr [0x5ea300] __vbaFreeObjList
0059192a  add esp, 0xc 
0059192d  lea ecx, [ebp - 0x9c] 
00591933  call dword ptr [0x5ea2d8] __vbaFreeVar
00591939  mov edx, dword ptr [esi] 
0059193b  push esi 
0059193c  call dword ptr [edx + 0x340] 
00591942  push eax 
00591943  lea eax, [ebp - 0x78] 
00591946  push eax 
00591947  call edi 
00591949  lea edx, [ebp - 0x7c] 
0059194c  push edx 
0059194d  mov ebx, eax 
0059194f  mov ecx, dword ptr [ebx] 
00591951  push 0 
00591953  push ebx 
00591954  call dword ptr [ecx + 0x40] 
00591957  test eax, eax 
00591959  jge 0x59196a 
0059195b  push 0x40 
0059195d  push 0x40dadc 
00591962  push ebx 
00591963  push eax 
00591964  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059196a  mov eax, dword ptr [ebp - 0x7c] 
0059196d  mov dword ptr [ebp - 0x124], eax 
00591973  mov eax, dword ptr [0x5e136c] 
00591978  test eax, eax 
0059197a  jne 0x59198c 
0059197c  push 0x5e136c 
00591981  push 0x40c8e8 
00591986  call dword ptr [0x5ea460] __vbaNew2
0059198c  mov ebx, dword ptr [0x5e136c] 
00591992  xor ecx, ecx 
00591994  mov cx, word ptr [0x5e0088] 
0059199b  push 0x4104dc 
005919a0  mov dword ptr [ebp - 0x114], ebx 
005919a6  push ecx 
005919a7  call dword ptr [0x5ea2b8] __vbaStrI2
005919ad  mov edx, eax 
005919af  lea ecx, [ebp - 0x6c] 
005919b2  call dword ptr [0x5ea4e8] __vbaStrMove
005919b8  push eax 
005919b9  call dword ptr [0x5ea318] __vbaStrCat
005919bf  mov edx, eax 
005919c1  lea ecx, [ebp - 0x70] 
005919c4  call dword ptr [0x5ea4e8] __vbaStrMove
005919ca  push eax 
005919cb  push 0x410584 
005919d0  call dword ptr [0x5ea318] __vbaStrCat
005919d6  mov dword ptr [ebp - 0x94], eax 
005919dc  lea edx, [ebp - 0x74] 
005919df  push edx 
005919e0  lea eax, [ebp - 0x34] 
005919e3  mov dword ptr [ebp - 0x9c], 8 
005919ed  mov ebx, dword ptr [ebx] 
005919ef  push eax 
005919f0  call dword ptr [0x5ea450] __vbaI2Var
005919f6  mov edx, dword ptr [ebp - 0x9c] 
005919fc  mov dword ptr [ebp - 0x30c], ebx 
00591a02  mov ebx, dword ptr [ebp - 0x114] 
00591a08  push eax 
00591a09  mov eax, dword ptr [ebp - 0x98] 
00591a0f  sub esp, 0x10 
00591a12  mov ecx, esp 
00591a14  mov dword ptr [ecx], edx 
00591a16  mov edx, dword ptr [ebp - 0x94] 
00591a1c  mov dword ptr [ecx + 4], eax 
00591a1f  mov eax, dword ptr [ebp - 0x90] 
00591a25  mov dword ptr [ecx + 8], edx 
00591a28  mov dword ptr [ecx + 0xc], eax 
00591a2b  mov ecx, dword ptr [ebp - 0x30c] 
00591a31  push ebx 
00591a32  call dword ptr [ecx + 0x34] 
00591a35  test eax, eax 
00591a37  jge 0x591a48 
00591a39  push 0x34 
00591a3b  push 0x40c8d8 
00591a40  push ebx 
00591a41  push eax 
00591a42  call dword ptr [0x5ea324] __vbaHresultCheckObj
00591a48  mov eax, dword ptr [ebp - 0x74] 
00591a4b  mov edx, dword ptr [ebp - 0x124] 
00591a51  push eax 
00591a52  lea eax, [ebp - 0x80] 
00591a55  mov dword ptr [ebp - 0x74], 0 
00591a5c  mov ebx, dword ptr [edx] 
00591a5e  push eax 
00591a5f  call edi 
00591a61  mov dword ptr [ebp - 0x310], ebx 
00591a67  mov ebx, dword ptr [ebp - 0x124] 
00591a6d  mov ecx, dword ptr [ebp - 0x310] 
00591a73  push eax 
00591a74  push ebx 
00591a75  call dword ptr [ecx + 0x5c] 
00591a78  test eax, eax 
00591a7a  jge 0x591a8b 
00591a7c  push 0x5c 
00591a7e  push 0x40c980 
00591a83  push ebx 
00591a84  push eax 
00591a85  call dword ptr [0x5ea324] __vbaHresultCheckObj
00591a8b  lea edx, [ebp - 0x70] 
00591a8e  push edx 
00591a8f  lea eax, [ebp - 0x6c] 
00591a92  push eax 
00591a93  push 2 
00591a95  call dword ptr [0x5ea484] __vbaFreeStrList
00591a9b  add esp, 0xc 
00591a9e  lea ecx, [ebp - 0x7c] 
00591aa1  push ecx 
00591aa2  lea edx, [ebp - 0x80] 
00591aa5  push edx 
00591aa6  lea eax, [ebp - 0x78] 
00591aa9  push eax 
00591aaa  push 3 
00591aac  call dword ptr [0x5ea300] __vbaFreeObjList
00591ab2  add esp, 0x10 
00591ab5  lea ecx, [ebp - 0x9c] 
00591abb  call dword ptr [0x5ea2d8] __vbaFreeVar
00591ac1  mov ecx, dword ptr [esi] 
00591ac3  push esi 
00591ac4  call dword ptr [ecx + 0x340] 
00591aca  push eax 
00591acb  lea edx, [ebp - 0x78] 
00591ace  push edx 
00591acf  call edi 
00591ad1  lea ecx, [ebp - 0x7c] 
00591ad4  push ecx 
00591ad5  mov ebx, eax 
00591ad7  mov eax, dword ptr [ebx] 
00591ad9  push 1 
00591adb  push ebx 
00591adc  call dword ptr [eax + 0x40] 
00591adf  test eax, eax 
00591ae1  jge 0x591af2 
00591ae3  push 0x40 
00591ae5  push 0x40dadc 
00591aea  push ebx 
00591aeb  push eax 
00591aec  call dword ptr [0x5ea324] __vbaHresultCheckObj
00591af2  mov eax, dword ptr [0x5e136c] 
00591af7  test eax, eax 
00591af9  mov edx, dword ptr [ebp - 0x7c] 
00591afc  mov dword ptr [ebp - 0x124], edx 
00591b02  jne 0x591b14 
00591b04  push 0x5e136c 
00591b09  push 0x40c8e8 
00591b0e  call dword ptr [0x5ea460] __vbaNew2
00591b14  mov ebx, dword ptr [0x5e136c] 
00591b1a  xor eax, eax 
00591b1c  mov ax, word ptr [0x5e0088] 
00591b22  push 0x4104dc 
00591b27  mov dword ptr [ebp - 0x114], ebx 
00591b2d  push eax 
00591b2e  call dword ptr [0x5ea2b8] __vbaStrI2
00591b34  mov edx, eax 
00591b36  lea ecx, [ebp - 0x6c] 
00591b39  call dword ptr [0x5ea4e8] __vbaStrMove
00591b3f  push eax 
00591b40  call dword ptr [0x5ea318] __vbaStrCat
00591b46  mov edx, eax 
00591b48  lea ecx, [ebp - 0x70] 
00591b4b  call dword ptr [0x5ea4e8] __vbaStrMove
00591b51  push eax 
00591b52  push 0x41059c 
00591b57  call dword ptr [0x5ea318] __vbaStrCat
00591b5d  lea ecx, [ebp - 0x74] 
00591b60  push ecx 
00591b61  lea edx, [ebp - 0x34] 
00591b64  mov dword ptr [ebp - 0x94], eax 
00591b6a  mov dword ptr [ebp - 0x9c], 8 
00591b74  mov ebx, dword ptr [ebx] 
00591b76  push edx 
00591b77  call dword ptr [0x5ea450] __vbaI2Var
00591b7d  mov ecx, dword ptr [ebp - 0x9c] 
00591b83  mov edx, dword ptr [ebp - 0x98] 
00591b89  mov dword ptr [ebp - 0x314], ebx 
00591b8f  mov ebx, dword ptr [ebp - 0x114] 
00591b95  push eax 
00591b96  sub esp, 0x10 
00591b99  mov eax, esp 
00591b9b  mov dword ptr [eax], ecx 
00591b9d  mov ecx, dword ptr [ebp - 0x94] 
00591ba3  mov dword ptr [eax + 4], edx 
00591ba6  mov edx, dword ptr [ebp - 0x90] 
00591bac  mov dword ptr [eax + 8], ecx 
00591baf  mov dword ptr [eax + 0xc], edx 
00591bb2  mov eax, dword ptr [ebp - 0x314] 
00591bb8  push ebx 
00591bb9  call dword ptr [eax + 0x34] 
00591bbc  test eax, eax 
00591bbe  jge 0x591bcf 
00591bc0  push 0x34 
00591bc2  push 0x40c8d8 
00591bc7  push ebx 
00591bc8  push eax 
00591bc9  call dword ptr [0x5ea324] __vbaHresultCheckObj
00591bcf  mov eax, dword ptr [ebp - 0x74] 
00591bd2  mov ecx, dword ptr [ebp - 0x124] 
00591bd8  push eax 
00591bd9  lea edx, [ebp - 0x80] 
00591bdc  mov dword ptr [ebp - 0x74], 0 
00591be3  mov ebx, dword ptr [ecx] 
00591be5  push edx 
00591be6  call edi 
00591be8  push eax 
00591be9  mov dword ptr [ebp - 0x318], ebx 
00591bef  mov ebx, dword ptr [ebp - 0x124] 
00591bf5  mov eax, dword ptr [ebp - 0x318] 
00591bfb  push ebx 
00591bfc  call dword ptr [eax + 0x5c] 
00591bff  test eax, eax 
00591c01  jge 0x591c12 
00591c03  push 0x5c 
00591c05  push 0x40c980 
00591c0a  push ebx 
00591c0b  push eax 
00591c0c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00591c12  lea ecx, [ebp - 0x70] 
00591c15  push ecx 
00591c16  lea edx, [ebp - 0x6c] 
00591c19  push edx 
00591c1a  push 2 
00591c1c  call dword ptr [0x5ea484] __vbaFreeStrList
00591c22  add esp, 0xc 
00591c25  lea eax, [ebp - 0x7c] 
00591c28  push eax 
00591c29  lea ecx, [ebp - 0x80] 
00591c2c  push ecx 
00591c2d  lea edx, [ebp - 0x78] 
00591c30  push edx 
00591c31  push 3 
00591c33  call dword ptr [0x5ea300] __vbaFreeObjList
00591c39  add esp, 0x10 
00591c3c  lea ecx, [ebp - 0x9c] 
00591c42  call dword ptr [0x5ea2d8] __vbaFreeVar
00591c48  mov eax, dword ptr [0x5e136c] 
00591c4d  test eax, eax 
00591c4f  jne 0x591c61 
00591c51  push 0x5e136c 
00591c56  push 0x40c8e8 
00591c5b  call dword ptr [0x5ea460] __vbaNew2
00591c61  mov ebx, dword ptr [0x5e136c] 
00591c67  xor eax, eax 
00591c69  mov ax, word ptr [0x5e0088] 
00591c6f  push 0x40c93c 
00591c74  mov dword ptr [ebp - 0x114], ebx 
00591c7a  push eax 
00591c7b  call dword ptr [0x5ea2b8] __vbaStrI2
00591c81  mov edx, eax 
00591c83  lea ecx, [ebp - 0x6c] 
00591c86  call dword ptr [0x5ea4e8] __vbaStrMove
00591c8c  push eax 
00591c8d  call dword ptr [0x5ea318] __vbaStrCat
00591c93  mov edx, eax 
00591c95  lea ecx, [ebp - 0x70] 
00591c98  call dword ptr [0x5ea4e8] __vbaStrMove
00591c9e  push eax 
00591c9f  push 0x4105b4 
00591ca4  call dword ptr [0x5ea318] __vbaStrCat
00591caa  lea ecx, [ebp - 0x74] 
00591cad  push ecx 
00591cae  lea edx, [ebp - 0x34] 
00591cb1  mov dword ptr [ebp - 0x94], eax 
00591cb7  mov dword ptr [ebp - 0x9c], 8 
00591cc1  mov ebx, dword ptr [ebx] 
00591cc3  push edx 
00591cc4  call dword ptr [0x5ea450] __vbaI2Var
00591cca  mov ecx, dword ptr [ebp - 0x9c] 
00591cd0  mov edx, dword ptr [ebp - 0x98] 
00591cd6  mov dword ptr [ebp - 0x31c], ebx 
00591cdc  mov ebx, dword ptr [ebp - 0x114] 
00591ce2  push eax 
00591ce3  sub esp, 0x10 
00591ce6  mov eax, esp 
00591ce8  mov dword ptr [eax], ecx 
00591cea  mov ecx, dword ptr [ebp - 0x94] 
00591cf0  mov dword ptr [eax + 4], edx 
00591cf3  mov edx, dword ptr [ebp - 0x90] 
00591cf9  mov dword ptr [eax + 8], ecx 
00591cfc  mov dword ptr [eax + 0xc], edx 
00591cff  mov eax, dword ptr [ebp - 0x31c] 
00591d05  push ebx 
00591d06  call dword ptr [eax + 0x34] 
00591d09  test eax, eax 
00591d0b  jge 0x591d1c 
00591d0d  push 0x34 
00591d0f  push 0x40c8d8 
00591d14  push ebx 
00591d15  push eax 
00591d16  call dword ptr [0x5ea324] __vbaHresultCheckObj
00591d1c  mov ecx, dword ptr [esi] 
00591d1e  push 0x40c928 
00591d23  push 0 
00591d25  push 4 
00591d27  push esi 
00591d28  call dword ptr [ecx + 0x36c] 
00591d2e  push eax 
00591d2f  lea edx, [ebp - 0x78] 
00591d32  push edx 
00591d33  call edi 
00591d35  push eax 
00591d36  lea eax, [ebp - 0xac] 
00591d3c  push eax 
00591d3d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00591d43  add esp, 0x10 
00591d46  push eax 
00591d47  call dword ptr [0x5ea3d4] __vbaCastObjVar
00591d4d  push eax 
00591d4e  lea ecx, [ebp - 0x7c] 
00591d51  push ecx 
00591d52  call edi 
00591d54  mov ebx, eax 
00591d56  mov eax, dword ptr [ebp - 0x74] 
00591d59  mov dword ptr [ebp - 0xd4], eax 
00591d5f  lea eax, [ebp - 0x80] 
00591d62  push eax 
00591d63  lea ecx, [ebp - 0xdc] 
00591d69  push ecx 
00591d6a  lea eax, [ebp - 0xcc] 
00591d70  push eax 
00591d71  lea ecx, [ebp - 0xbc] 
00591d77  push ecx 
00591d78  mov dword ptr [ebp - 0x74], 0 
00591d7f  mov dword ptr [ebp - 0xdc], 9 
00591d89  mov dword ptr [ebp - 0xc4], 0x80020004 
00591d93  mov dword ptr [ebp - 0xcc], 0xa 
00591d9d  mov dword ptr [ebp - 0xb4], 1 
00591da7  mov dword ptr [ebp - 0xbc], 2 
00591db1  mov edx, dword ptr [ebx] 
00591db3  push ebx 
00591db4  call dword ptr [edx + 0x2c] 
00591db7  test eax, eax 
00591db9  jge 0x591dca 
00591dbb  push 0x2c 
00591dbd  push 0x40c928 
00591dc2  push ebx 
00591dc3  push eax 
00591dc4  call dword ptr [0x5ea324] __vbaHresultCheckObj
00591dca  mov eax, dword ptr [ebp - 0x80] 
00591dcd  push eax 
00591dce  lea edx, [ebp - 0x68] 
00591dd1  push edx 
00591dd2  mov dword ptr [ebp - 0x80], 0 
00591dd9  call dword ptr [0x5ea478] __vbaVarSetObj
00591ddf  lea eax, [ebp - 0x70] 
00591de2  push eax 
00591de3  lea ecx, [ebp - 0x6c] 
00591de6  push ecx 
00591de7  push 2 
00591de9  call dword ptr [0x5ea484] __vbaFreeStrList
00591def  add esp, 0xc 
00591df2  lea edx, [ebp - 0x7c] 
00591df5  push edx 
00591df6  lea eax, [ebp - 0x78] 
00591df9  push eax 
00591dfa  push 2 
00591dfc  call dword ptr [0x5ea300] __vbaFreeObjList
00591e02  add esp, 0xc 
00591e05  lea ecx, [ebp - 0xdc] 
00591e0b  push ecx 
00591e0c  lea edx, [ebp - 0xcc] 
00591e12  push edx 
00591e13  lea eax, [ebp - 0xbc] 
00591e19  push eax 
00591e1a  lea ecx, [ebp - 0xac] 
00591e20  push ecx 
00591e21  lea edx, [ebp - 0x9c] 
00591e27  push edx 
00591e28  push 5 
00591e2a  call dword ptr [0x5ea2f0] __vbaFreeVarList
00591e30  mov eax, dword ptr [0x5e136c] 
00591e35  add esp, 0x18 
00591e38  test eax, eax 
00591e3a  jne 0x591e4c 
00591e3c  push 0x5e136c 
00591e41  push 0x40c8e8 
00591e46  call dword ptr [0x5ea460] __vbaNew2
00591e4c  mov ebx, dword ptr [0x5e136c] 
00591e52  xor eax, eax 
00591e54  mov ax, word ptr [0x5e0088] 
00591e5a  push 0x40c93c 
00591e5f  mov dword ptr [ebp - 0x114], ebx 
00591e65  push eax 
00591e66  call dword ptr [0x5ea2b8] __vbaStrI2
00591e6c  mov edx, eax 
00591e6e  lea ecx, [ebp - 0x6c] 
00591e71  call dword ptr [0x5ea4e8] __vbaStrMove
00591e77  push eax 
00591e78  call dword ptr [0x5ea318] __vbaStrCat
00591e7e  mov edx, eax 
00591e80  lea ecx, [ebp - 0x70] 
00591e83  call dword ptr [0x5ea4e8] __vbaStrMove
00591e89  push eax 
00591e8a  push 0x4105d0 
00591e8f  call dword ptr [0x5ea318] __vbaStrCat
00591e95  lea ecx, [ebp - 0x74] 
00591e98  push ecx 
00591e99  lea edx, [ebp - 0x34] 
00591e9c  mov dword ptr [ebp - 0x94], eax 
00591ea2  mov dword ptr [ebp - 0x9c], 8 
00591eac  mov ebx, dword ptr [ebx] 
00591eae  push edx 
00591eaf  call dword ptr [0x5ea450] __vbaI2Var
00591eb5  mov ecx, dword ptr [ebp - 0x9c] 
00591ebb  mov edx, dword ptr [ebp - 0x98] 
00591ec1  mov dword ptr [ebp - 0x320], ebx 
00591ec7  mov ebx, dword ptr [ebp - 0x114] 
00591ecd  push eax 
00591ece  sub esp, 0x10 
00591ed1  mov eax, esp 
00591ed3  mov dword ptr [eax], ecx 
00591ed5  mov ecx, dword ptr [ebp - 0x94] 
00591edb  mov dword ptr [eax + 4], edx 
00591ede  mov edx, dword ptr [ebp - 0x90] 
00591ee4  mov dword ptr [eax + 8], ecx 
00591ee7  mov dword ptr [eax + 0xc], edx 
00591eea  mov eax, dword ptr [ebp - 0x320] 
00591ef0  push ebx 
00591ef1  call dword ptr [eax + 0x34] 
00591ef4  test eax, eax 
00591ef6  jge 0x591f07 
00591ef8  push 0x34 
00591efa  push 0x40c8d8 
00591eff  push ebx 
00591f00  push eax 
00591f01  call dword ptr [0x5ea324] __vbaHresultCheckObj
00591f07  mov ecx, dword ptr [esi] 
00591f09  push 0x40c928 
00591f0e  push 0 
00591f10  push 4 
00591f12  push esi 
00591f13  call dword ptr [ecx + 0x36c] 
00591f19  push eax 
00591f1a  lea edx, [ebp - 0x78] 
00591f1d  push edx 
00591f1e  call edi 
00591f20  push eax 
00591f21  lea eax, [ebp - 0xac] 
00591f27  push eax 
00591f28  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00591f2e  add esp, 0x10 
00591f31  push eax 
00591f32  call dword ptr [0x5ea3d4] __vbaCastObjVar
00591f38  push eax 
00591f39  lea ecx, [ebp - 0x7c] 
00591f3c  push ecx 
00591f3d  call edi 
00591f3f  mov ebx, eax 
00591f41  mov eax, dword ptr [ebp - 0x74] 
00591f44  mov dword ptr [ebp - 0xd4], eax 
00591f4a  mov eax, 2 
00591f4f  mov dword ptr [ebp - 0xb4], eax 
00591f55  mov dword ptr [ebp - 0xbc], eax 
00591f5b  lea eax, [ebp - 0x80] 
00591f5e  push eax 
00591f5f  lea ecx, [ebp - 0xdc] 
00591f65  push ecx 
00591f66  lea eax, [ebp - 0xcc] 
00591f6c  push eax 
00591f6d  lea ecx, [ebp - 0xbc] 
00591f73  push ecx 
00591f74  mov dword ptr [ebp - 0x74], 0 
00591f7b  mov dword ptr [ebp - 0xdc], 9 
00591f85  mov dword ptr [ebp - 0xc4], 0x80020004 
00591f8f  mov dword ptr [ebp - 0xcc], 0xa 
00591f99  mov edx, dword ptr [ebx] 
00591f9b  push ebx 
00591f9c  call dword ptr [edx + 0x2c] 
00591f9f  test eax, eax 
00591fa1  jge 0x591fb2 
00591fa3  push 0x2c 
00591fa5  push 0x40c928 
00591faa  push ebx 
00591fab  push eax 
00591fac  call dword ptr [0x5ea324] __vbaHresultCheckObj
00591fb2  mov eax, dword ptr [ebp - 0x80] 
00591fb5  push eax 
00591fb6  lea edx, [ebp - 0x68] 
00591fb9  push edx 
00591fba  mov dword ptr [ebp - 0x80], 0 
00591fc1  call dword ptr [0x5ea478] __vbaVarSetObj
00591fc7  lea eax, [ebp - 0x70] 
00591fca  push eax 
00591fcb  lea ecx, [ebp - 0x6c] 
00591fce  push ecx 
00591fcf  push 2 
00591fd1  call dword ptr [0x5ea484] __vbaFreeStrList
00591fd7  add esp, 0xc 
00591fda  lea edx, [ebp - 0x7c] 
00591fdd  push edx 
00591fde  lea eax, [ebp - 0x78] 
00591fe1  push eax 
00591fe2  push 2 
00591fe4  call dword ptr [0x5ea300] __vbaFreeObjList
00591fea  add esp, 0xc 
00591fed  lea ecx, [ebp - 0xdc] 
00591ff3  push ecx 
00591ff4  lea edx, [ebp - 0xcc] 
00591ffa  push edx 
00591ffb  lea eax, [ebp - 0xbc] 
00592001  push eax 
00592002  lea ecx, [ebp - 0xac] 
00592008  push ecx 
00592009  lea edx, [ebp - 0x9c] 
0059200f  push edx 
00592010  push 5 
00592012  call dword ptr [0x5ea2f0] __vbaFreeVarList
00592018  mov eax, dword ptr [0x5e136c] 
0059201d  add esp, 0x18 
00592020  test eax, eax 
00592022  jne 0x592034 
00592024  push 0x5e136c 
00592029  push 0x40c8e8 
0059202e  call dword ptr [0x5ea460] __vbaNew2
00592034  mov ebx, dword ptr [0x5e136c] 
0059203a  xor eax, eax 
0059203c  mov ax, word ptr [0x5e0088] 
00592042  push 0x40c93c 
00592047  mov dword ptr [ebp - 0x114], ebx 
0059204d  push eax 
0059204e  call dword ptr [0x5ea2b8] __vbaStrI2
00592054  mov edx, eax 
00592056  lea ecx, [ebp - 0x6c] 
00592059  call dword ptr [0x5ea4e8] __vbaStrMove
0059205f  push eax 
00592060  call dword ptr [0x5ea318] __vbaStrCat
00592066  mov edx, eax 
00592068  lea ecx, [ebp - 0x70] 
0059206b  call dword ptr [0x5ea4e8] __vbaStrMove
00592071  push eax 
00592072  push 0x4105ec 
00592077  call dword ptr [0x5ea318] __vbaStrCat
0059207d  lea ecx, [ebp - 0x74] 
00592080  push ecx 
00592081  lea edx, [ebp - 0x34] 
00592084  mov dword ptr [ebp - 0x94], eax 
0059208a  mov dword ptr [ebp - 0x9c], 8 
00592094  mov ebx, dword ptr [ebx] 
00592096  push edx 
00592097  call dword ptr [0x5ea450] __vbaI2Var
0059209d  mov ecx, dword ptr [ebp - 0x9c] 
005920a3  mov edx, dword ptr [ebp - 0x98] 
005920a9  mov dword ptr [ebp - 0x324], ebx 
005920af  mov ebx, dword ptr [ebp - 0x114] 
005920b5  push eax 
005920b6  sub esp, 0x10 
005920b9  mov eax, esp 
005920bb  mov dword ptr [eax], ecx 
005920bd  mov ecx, dword ptr [ebp - 0x94] 
005920c3  mov dword ptr [eax + 4], edx 
005920c6  mov edx, dword ptr [ebp - 0x90] 
005920cc  mov dword ptr [eax + 8], ecx 
005920cf  mov dword ptr [eax + 0xc], edx 
005920d2  mov eax, dword ptr [ebp - 0x324] 
005920d8  push ebx 
005920d9  call dword ptr [eax + 0x34] 
005920dc  test eax, eax 
005920de  jge 0x5920ef 
005920e0  push 0x34 
005920e2  push 0x40c8d8 
005920e7  push ebx 
005920e8  push eax 
005920e9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005920ef  mov ecx, dword ptr [esi] 
005920f1  push 0x40c928 
005920f6  push 0 
005920f8  push 4 
005920fa  push esi 
005920fb  call dword ptr [ecx + 0x36c] 
00592101  push eax 
00592102  lea edx, [ebp - 0x78] 
00592105  push edx 
00592106  call edi 
00592108  push eax 
00592109  lea eax, [ebp - 0xac] 
0059210f  push eax 
00592110  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00592116  add esp, 0x10 
00592119  push eax 
0059211a  call dword ptr [0x5ea3d4] __vbaCastObjVar
00592120  push eax 
00592121  lea ecx, [ebp - 0x7c] 
00592124  push ecx 
00592125  call edi 
00592127  mov ebx, eax 
00592129  mov eax, dword ptr [ebp - 0x74] 
0059212c  mov dword ptr [ebp - 0xd4], eax 
00592132  lea eax, [ebp - 0x80] 
00592135  push eax 
00592136  lea ecx, [ebp - 0xdc] 
0059213c  push ecx 
0059213d  lea eax, [ebp - 0xcc] 
00592143  push eax 
00592144  lea ecx, [ebp - 0xbc] 
0059214a  push ecx 
0059214b  mov dword ptr [ebp - 0x74], 0 
00592152  mov dword ptr [ebp - 0xdc], 9 
0059215c  mov dword ptr [ebp - 0xc4], 0x80020004 
00592166  mov dword ptr [ebp - 0xcc], 0xa 
00592170  mov dword ptr [ebp - 0xb4], 3 
0059217a  mov dword ptr [ebp - 0xbc], 2 
00592184  mov edx, dword ptr [ebx] 
00592186  push ebx 
00592187  call dword ptr [edx + 0x2c] 
0059218a  test eax, eax 
0059218c  jge 0x59219d 
0059218e  push 0x2c 
00592190  push 0x40c928 
00592195  push ebx 
00592196  push eax 
00592197  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059219d  mov eax, dword ptr [ebp - 0x80] 
005921a0  push eax 
005921a1  lea edx, [ebp - 0x68] 
005921a4  push edx 
005921a5  mov dword ptr [ebp - 0x80], 0 
005921ac  call dword ptr [0x5ea478] __vbaVarSetObj
005921b2  lea eax, [ebp - 0x70] 
005921b5  push eax 
005921b6  lea ecx, [ebp - 0x6c] 
005921b9  push ecx 
005921ba  push 2 
005921bc  call dword ptr [0x5ea484] __vbaFreeStrList
005921c2  add esp, 0xc 
005921c5  lea edx, [ebp - 0x7c] 
005921c8  push edx 
005921c9  lea eax, [ebp - 0x78] 
005921cc  push eax 
005921cd  push 2 
005921cf  call dword ptr [0x5ea300] __vbaFreeObjList
005921d5  add esp, 0xc 
005921d8  lea ecx, [ebp - 0xdc] 
005921de  push ecx 
005921df  lea edx, [ebp - 0xcc] 
005921e5  push edx 
005921e6  lea eax, [ebp - 0xbc] 
005921ec  push eax 
005921ed  lea ecx, [ebp - 0xac] 
005921f3  push ecx 
005921f4  lea edx, [ebp - 0x9c] 
005921fa  push edx 
005921fb  push 5 
005921fd  call dword ptr [0x5ea2f0] __vbaFreeVarList
00592203  mov eax, dword ptr [0x5e136c] 
00592208  add esp, 0x18 
0059220b  test eax, eax 
0059220d  jne 0x59221f 
0059220f  push 0x5e136c 
00592214  push 0x40c8e8 
00592219  call dword ptr [0x5ea460] __vbaNew2
0059221f  mov ebx, dword ptr [0x5e136c] 
00592225  xor eax, eax 
00592227  mov ax, word ptr [0x5e0088] 
0059222d  push 0x40c93c 
00592232  mov dword ptr [ebp - 0x114], ebx 
00592238  push eax 
00592239  call dword ptr [0x5ea2b8] __vbaStrI2
0059223f  mov edx, eax 
00592241  lea ecx, [ebp - 0x6c] 
00592244  call dword ptr [0x5ea4e8] __vbaStrMove
0059224a  push eax 
0059224b  call dword ptr [0x5ea318] __vbaStrCat
00592251  mov edx, eax 
00592253  lea ecx, [ebp - 0x70] 
00592256  call dword ptr [0x5ea4e8] __vbaStrMove
0059225c  push eax 
0059225d  push 0x410608 
00592262  call dword ptr [0x5ea318] __vbaStrCat
00592268  lea ecx, [ebp - 0x74] 
0059226b  push ecx 
0059226c  lea edx, [ebp - 0x34] 
0059226f  mov dword ptr [ebp - 0x94], eax 
00592275  mov dword ptr [ebp - 0x9c], 8 
0059227f  mov ebx, dword ptr [ebx] 
00592281  push edx 
00592282  call dword ptr [0x5ea450] __vbaI2Var
00592288  mov ecx, dword ptr [ebp - 0x9c] 
0059228e  mov edx, dword ptr [ebp - 0x98] 
00592294  mov dword ptr [ebp - 0x328], ebx 
0059229a  mov ebx, dword ptr [ebp - 0x114] 
005922a0  push eax 
005922a1  sub esp, 0x10 
005922a4  mov eax, esp 
005922a6  mov dword ptr [eax], ecx 
005922a8  mov ecx, dword ptr [ebp - 0x94] 
005922ae  mov dword ptr [eax + 4], edx 
005922b1  mov edx, dword ptr [ebp - 0x90] 
005922b7  mov dword ptr [eax + 8], ecx 
005922ba  mov dword ptr [eax + 0xc], edx 
005922bd  mov eax, dword ptr [ebp - 0x328] 
005922c3  push ebx 
005922c4  call dword ptr [eax + 0x34] 
005922c7  test eax, eax 
005922c9  jge 0x5922da 
005922cb  push 0x34 
005922cd  push 0x40c8d8 
005922d2  push ebx 
005922d3  push eax 
005922d4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005922da  mov ecx, dword ptr [esi] 
005922dc  push 0x40c928 
005922e1  push 0 
005922e3  push 4 
005922e5  push esi 
005922e6  call dword ptr [ecx + 0x36c] 
005922ec  push eax 
005922ed  lea edx, [ebp - 0x78] 
005922f0  push edx 
005922f1  call edi 
005922f3  push eax 
005922f4  lea eax, [ebp - 0xac] 
005922fa  push eax 
005922fb  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00592301  add esp, 0x10 
00592304  push eax 
00592305  call dword ptr [0x5ea3d4] __vbaCastObjVar
0059230b  push eax 
0059230c  lea ecx, [ebp - 0x7c] 
0059230f  push ecx 
00592310  call edi 
00592312  mov ebx, eax 
00592314  mov eax, dword ptr [ebp - 0x74] 
00592317  mov dword ptr [ebp - 0xd4], eax 
0059231d  lea eax, [ebp - 0x80] 
00592320  push eax 
00592321  lea ecx, [ebp - 0xdc] 
00592327  push ecx 
00592328  lea eax, [ebp - 0xcc] 
0059232e  push eax 
0059232f  lea ecx, [ebp - 0xbc] 
00592335  push ecx 
00592336  mov dword ptr [ebp - 0x74], 0 
0059233d  mov dword ptr [ebp - 0xdc], 9 
00592347  mov dword ptr [ebp - 0xc4], 0x80020004 
00592351  mov dword ptr [ebp - 0xcc], 0xa 
0059235b  mov dword ptr [ebp - 0xb4], 4 
00592365  mov dword ptr [ebp - 0xbc], 2 
0059236f  mov edx, dword ptr [ebx] 
00592371  push ebx 
00592372  call dword ptr [edx + 0x2c] 
00592375  test eax, eax 
00592377  jge 0x592388 
00592379  push 0x2c 
0059237b  push 0x40c928 
00592380  push ebx 
00592381  push eax 
00592382  call dword ptr [0x5ea324] __vbaHresultCheckObj
00592388  mov eax, dword ptr [ebp - 0x80] 
0059238b  push eax 
0059238c  lea edx, [ebp - 0x68] 
0059238f  push edx 
00592390  mov dword ptr [ebp - 0x80], 0 
00592397  call dword ptr [0x5ea478] __vbaVarSetObj
0059239d  lea eax, [ebp - 0x70] 
005923a0  push eax 
005923a1  lea ecx, [ebp - 0x6c] 
005923a4  push ecx 
005923a5  push 2 
005923a7  call dword ptr [0x5ea484] __vbaFreeStrList
005923ad  add esp, 0xc 
005923b0  lea edx, [ebp - 0x7c] 
005923b3  push edx 
005923b4  lea eax, [ebp - 0x78] 
005923b7  push eax 
005923b8  push 2 
005923ba  call dword ptr [0x5ea300] __vbaFreeObjList
005923c0  add esp, 0xc 
005923c3  lea ecx, [ebp - 0xdc] 
005923c9  push ecx 
005923ca  lea edx, [ebp - 0xcc] 
005923d0  push edx 
005923d1  lea eax, [ebp - 0xbc] 
005923d7  push eax 
005923d8  lea ecx, [ebp - 0xac] 
005923de  push ecx 
005923df  lea edx, [ebp - 0x9c] 
005923e5  push edx 
005923e6  push 5 
005923e8  call dword ptr [0x5ea2f0] __vbaFreeVarList
005923ee  mov eax, dword ptr [0x5e136c] 
005923f3  add esp, 0x18 
005923f6  test eax, eax 
005923f8  jne 0x59240a 
005923fa  push 0x5e136c 
005923ff  push 0x40c8e8 
00592404  call dword ptr [0x5ea460] __vbaNew2
0059240a  mov ebx, dword ptr [0x5e136c] 
00592410  xor eax, eax 
00592412  mov ax, word ptr [0x5e0088] 
00592418  push 0x40c93c 
0059241d  mov dword ptr [ebp - 0x114], ebx 
00592423  push eax 
00592424  call dword ptr [0x5ea2b8] __vbaStrI2
0059242a  mov edx, eax 
0059242c  lea ecx, [ebp - 0x6c] 
0059242f  call dword ptr [0x5ea4e8] __vbaStrMove
00592435  push eax 
00592436  call dword ptr [0x5ea318] __vbaStrCat
0059243c  mov edx, eax 
0059243e  lea ecx, [ebp - 0x70] 
00592441  call dword ptr [0x5ea4e8] __vbaStrMove
00592447  push eax 
00592448  push 0x410628 
0059244d  call dword ptr [0x5ea318] __vbaStrCat
00592453  lea ecx, [ebp - 0x74] 
00592456  push ecx 
00592457  lea edx, [ebp - 0x34] 
0059245a  mov dword ptr [ebp - 0x94], eax 
00592460  mov dword ptr [ebp - 0x9c], 8 
0059246a  mov ebx, dword ptr [ebx] 
0059246c  push edx 
0059246d  call dword ptr [0x5ea450] __vbaI2Var
00592473  mov ecx, dword ptr [ebp - 0x9c] 
00592479  mov edx, dword ptr [ebp - 0x98] 
0059247f  mov dword ptr [ebp - 0x32c], ebx 
00592485  mov ebx, dword ptr [ebp - 0x114] 
0059248b  push eax 
0059248c  sub esp, 0x10 
0059248f  mov eax, esp 
00592491  mov dword ptr [eax], ecx 
00592493  mov ecx, dword ptr [ebp - 0x94] 
00592499  mov dword ptr [eax + 4], edx 
0059249c  mov edx, dword ptr [ebp - 0x90] 
005924a2  mov dword ptr [eax + 8], ecx 
005924a5  mov dword ptr [eax + 0xc], edx 
005924a8  mov eax, dword ptr [ebp - 0x32c] 
005924ae  push ebx 
005924af  call dword ptr [eax + 0x34] 
005924b2  test eax, eax 
005924b4  jge 0x5924c5 
005924b6  push 0x34 
005924b8  push 0x40c8d8 
005924bd  push ebx 
005924be  push eax 
005924bf  call dword ptr [0x5ea324] __vbaHresultCheckObj
005924c5  mov ecx, dword ptr [esi] 
005924c7  push 0x40c928 
005924cc  push 0 
005924ce  push 4 
005924d0  push esi 
005924d1  call dword ptr [ecx + 0x36c] 
005924d7  push eax 
005924d8  lea edx, [ebp - 0x78] 
005924db  push edx 
005924dc  call edi 
005924de  push eax 
005924df  lea eax, [ebp - 0xac] 
005924e5  push eax 
005924e6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005924ec  add esp, 0x10 
005924ef  push eax 
005924f0  call dword ptr [0x5ea3d4] __vbaCastObjVar
005924f6  push eax 
005924f7  lea ecx, [ebp - 0x7c] 
005924fa  push ecx 
005924fb  call edi 
005924fd  mov ebx, eax 
005924ff  mov eax, dword ptr [ebp - 0x74] 
00592502  mov dword ptr [ebp - 0xd4], eax 
00592508  lea eax, [ebp - 0x80] 
0059250b  push eax 
0059250c  lea ecx, [ebp - 0xdc] 
00592512  push ecx 
00592513  lea eax, [ebp - 0xcc] 
00592519  push eax 
0059251a  lea ecx, [ebp - 0xbc] 
00592520  push ecx 
00592521  mov dword ptr [ebp - 0x74], 0 
00592528  mov dword ptr [ebp - 0xdc], 9 
00592532  mov dword ptr [ebp - 0xc4], 0x80020004 
0059253c  mov dword ptr [ebp - 0xcc], 0xa 
00592546  mov dword ptr [ebp - 0xb4], 5 
00592550  mov dword ptr [ebp - 0xbc], 2 
0059255a  mov edx, dword ptr [ebx] 
0059255c  push ebx 
0059255d  call dword ptr [edx + 0x2c] 
00592560  test eax, eax 
00592562  jge 0x592573 
00592564  push 0x2c 
00592566  push 0x40c928 
0059256b  push ebx 
0059256c  push eax 
0059256d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00592573  mov eax, dword ptr [ebp - 0x80] 
00592576  push eax 
00592577  lea edx, [ebp - 0x68] 
0059257a  push edx 
0059257b  mov dword ptr [ebp - 0x80], 0 
00592582  call dword ptr [0x5ea478] __vbaVarSetObj
00592588  lea eax, [ebp - 0x70] 
0059258b  push eax 
0059258c  lea ecx, [ebp - 0x6c] 
0059258f  push ecx 
00592590  push 2 
00592592  call dword ptr [0x5ea484] __vbaFreeStrList
00592598  add esp, 0xc 
0059259b  lea edx, [ebp - 0x7c] 
0059259e  push edx 
0059259f  lea eax, [ebp - 0x78] 
005925a2  push eax 
005925a3  push 2 
005925a5  call dword ptr [0x5ea300] __vbaFreeObjList
005925ab  add esp, 0xc 
005925ae  lea ecx, [ebp - 0xdc] 
005925b4  push ecx 
005925b5  lea edx, [ebp - 0xcc] 
005925bb  push edx 
005925bc  lea eax, [ebp - 0xbc] 
005925c2  push eax 
005925c3  lea ecx, [ebp - 0xac] 
005925c9  push ecx 
005925ca  lea edx, [ebp - 0x9c] 
005925d0  push edx 
005925d1  push 5 
005925d3  call dword ptr [0x5ea2f0] __vbaFreeVarList
005925d9  mov eax, dword ptr [0x5e136c] 
005925de  add esp, 0x18 
005925e1  test eax, eax 
005925e3  jne 0x5925f5 
005925e5  push 0x5e136c 
005925ea  push 0x40c8e8 
005925ef  call dword ptr [0x5ea460] __vbaNew2
005925f5  mov ebx, dword ptr [0x5e136c] 
005925fb  xor eax, eax 
005925fd  mov ax, word ptr [0x5e0088] 
00592603  push 0x40c93c 
00592608  mov dword ptr [ebp - 0x114], ebx 
0059260e  push eax 
0059260f  call dword ptr [0x5ea2b8] __vbaStrI2
00592615  mov edx, eax 
00592617  lea ecx, [ebp - 0x6c] 
0059261a  call dword ptr [0x5ea4e8] __vbaStrMove
00592620  push eax 
00592621  call dword ptr [0x5ea318] __vbaStrCat
00592627  mov edx, eax 
00592629  lea ecx, [ebp - 0x70] 
0059262c  call dword ptr [0x5ea4e8] __vbaStrMove
00592632  push eax 
00592633  push 0x41064c 
00592638  call dword ptr [0x5ea318] __vbaStrCat
0059263e  lea ecx, [ebp - 0x74] 
00592641  push ecx 
00592642  lea edx, [ebp - 0x34] 
00592645  mov dword ptr [ebp - 0x94], eax 
0059264b  mov dword ptr [ebp - 0x9c], 8 
00592655  mov ebx, dword ptr [ebx] 
00592657  push edx 
00592658  call dword ptr [0x5ea450] __vbaI2Var
0059265e  mov ecx, dword ptr [ebp - 0x9c] 
00592664  mov edx, dword ptr [ebp - 0x98] 
0059266a  mov dword ptr [ebp - 0x330], ebx 
00592670  mov ebx, dword ptr [ebp - 0x114] 
00592676  push eax 
00592677  sub esp, 0x10 
0059267a  mov eax, esp 
0059267c  mov dword ptr [eax], ecx 
0059267e  mov ecx, dword ptr [ebp - 0x94] 
00592684  mov dword ptr [eax + 4], edx 
00592687  mov edx, dword ptr [ebp - 0x90] 
0059268d  mov dword ptr [eax + 8], ecx 
00592690  mov dword ptr [eax + 0xc], edx 
00592693  mov eax, dword ptr [ebp - 0x330] 
00592699  push ebx 
0059269a  call dword ptr [eax + 0x34] 
0059269d  test eax, eax 
0059269f  jge 0x5926b0 
005926a1  push 0x34 
005926a3  push 0x40c8d8 
005926a8  push ebx 
005926a9  push eax 
005926aa  call dword ptr [0x5ea324] __vbaHresultCheckObj
005926b0  mov ecx, dword ptr [esi] 
005926b2  push 0x40c928 
005926b7  push 0 
005926b9  push 4 
005926bb  push esi 
005926bc  call dword ptr [ecx + 0x36c] 
005926c2  push eax 
005926c3  lea edx, [ebp - 0x78] 
005926c6  push edx 
005926c7  call edi 
005926c9  push eax 
005926ca  lea eax, [ebp - 0xac] 
005926d0  push eax 
005926d1  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005926d7  add esp, 0x10 
005926da  push eax 
005926db  call dword ptr [0x5ea3d4] __vbaCastObjVar
005926e1  push eax 
005926e2  lea ecx, [ebp - 0x7c] 
005926e5  push ecx 
005926e6  call edi 
005926e8  mov ebx, eax 
005926ea  mov eax, dword ptr [ebp - 0x74] 
005926ed  mov dword ptr [ebp - 0xd4], eax 
005926f3  lea eax, [ebp - 0x80] 
005926f6  push eax 
005926f7  lea ecx, [ebp - 0xdc] 
005926fd  push ecx 
005926fe  lea eax, [ebp - 0xcc] 
00592704  push eax 
00592705  lea ecx, [ebp - 0xbc] 
0059270b  push ecx 
0059270c  mov dword ptr [ebp - 0x74], 0 
00592713  mov dword ptr [ebp - 0xdc], 9 
0059271d  mov dword ptr [ebp - 0xc4], 0x80020004 
00592727  mov dword ptr [ebp - 0xcc], 0xa 
00592731  mov dword ptr [ebp - 0xb4], 6 
0059273b  mov dword ptr [ebp - 0xbc], 2 
00592745  mov edx, dword ptr [ebx] 
00592747  push ebx 
00592748  call dword ptr [edx + 0x2c] 
0059274b  test eax, eax 
0059274d  jge 0x59275e 
0059274f  push 0x2c 
00592751  push 0x40c928 
00592756  push ebx 
00592757  push eax 
00592758  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059275e  mov eax, dword ptr [ebp - 0x80] 
00592761  push eax 
00592762  lea edx, [ebp - 0x68] 
00592765  push edx 
00592766  mov dword ptr [ebp - 0x80], 0 
0059276d  call dword ptr [0x5ea478] __vbaVarSetObj
00592773  lea eax, [ebp - 0x70] 
00592776  push eax 
00592777  lea ecx, [ebp - 0x6c] 
0059277a  push ecx 
0059277b  push 2 
0059277d  call dword ptr [0x5ea484] __vbaFreeStrList
00592783  add esp, 0xc 
00592786  lea edx, [ebp - 0x7c] 
00592789  push edx 
0059278a  lea eax, [ebp - 0x78] 
0059278d  push eax 
0059278e  push 2 
00592790  call dword ptr [0x5ea300] __vbaFreeObjList
00592796  add esp, 0xc 
00592799  lea ecx, [ebp - 0xdc] 
0059279f  push ecx 
005927a0  lea edx, [ebp - 0xcc] 
005927a6  push edx 
005927a7  lea eax, [ebp - 0xbc] 
005927ad  push eax 
005927ae  lea ecx, [ebp - 0xac] 
005927b4  push ecx 
005927b5  lea edx, [ebp - 0x9c] 
005927bb  push edx 
005927bc  push 5 
005927be  call dword ptr [0x5ea2f0] __vbaFreeVarList
005927c4  mov eax, dword ptr [0x5e136c] 
005927c9  add esp, 0x18 
005927cc  test eax, eax 
005927ce  jne 0x5927e0 
005927d0  push 0x5e136c 
005927d5  push 0x40c8e8 
005927da  call dword ptr [0x5ea460] __vbaNew2
005927e0  mov ebx, dword ptr [0x5e136c] 
005927e6  xor eax, eax 
005927e8  mov ax, word ptr [0x5e0088] 
005927ee  push 0x40c93c 
005927f3  mov dword ptr [ebp - 0x114], ebx 
005927f9  push eax 
005927fa  call dword ptr [0x5ea2b8] __vbaStrI2
00592800  mov edx, eax 
00592802  lea ecx, [ebp - 0x6c] 
00592805  call dword ptr [0x5ea4e8] __vbaStrMove
0059280b  push eax 
0059280c  call dword ptr [0x5ea318] __vbaStrCat
00592812  mov edx, eax 
00592814  lea ecx, [ebp - 0x70] 
00592817  call dword ptr [0x5ea4e8] __vbaStrMove
0059281d  push eax 
0059281e  push 0x410670 
00592823  call dword ptr [0x5ea318] __vbaStrCat
00592829  lea ecx, [ebp - 0x74] 
0059282c  push ecx 
0059282d  lea edx, [ebp - 0x34] 
00592830  mov dword ptr [ebp - 0x94], eax 
00592836  mov dword ptr [ebp - 0x9c], 8 
00592840  mov ebx, dword ptr [ebx] 
00592842  push edx 
00592843  call dword ptr [0x5ea450] __vbaI2Var
00592849  mov ecx, dword ptr [ebp - 0x9c] 
0059284f  mov edx, dword ptr [ebp - 0x98] 
00592855  mov dword ptr [ebp - 0x334], ebx 
0059285b  mov ebx, dword ptr [ebp - 0x114] 
00592861  push eax 
00592862  sub esp, 0x10 
00592865  mov eax, esp 
00592867  mov dword ptr [eax], ecx 
00592869  mov ecx, dword ptr [ebp - 0x94] 
0059286f  mov dword ptr [eax + 4], edx 
00592872  mov edx, dword ptr [ebp - 0x90] 
00592878  mov dword ptr [eax + 8], ecx 
0059287b  mov dword ptr [eax + 0xc], edx 
0059287e  mov eax, dword ptr [ebp - 0x334] 
00592884  push ebx 
00592885  call dword ptr [eax + 0x34] 
00592888  test eax, eax 
0059288a  jge 0x59289b 
0059288c  push 0x34 
0059288e  push 0x40c8d8 
00592893  push ebx 
00592894  push eax 
00592895  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059289b  mov ecx, dword ptr [esi] 
0059289d  push 0x40c928 
005928a2  push 0 
005928a4  push 4 
005928a6  push esi 
005928a7  call dword ptr [ecx + 0x36c] 
005928ad  push eax 
005928ae  lea edx, [ebp - 0x78] 
005928b1  push edx 
005928b2  call edi 
005928b4  push eax 
005928b5  lea eax, [ebp - 0xac] 
005928bb  push eax 
005928bc  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005928c2  add esp, 0x10 
005928c5  push eax 
005928c6  call dword ptr [0x5ea3d4] __vbaCastObjVar
005928cc  push eax 
005928cd  lea ecx, [ebp - 0x7c] 
005928d0  push ecx 
005928d1  call edi 
005928d3  mov ebx, eax 
005928d5  mov eax, dword ptr [ebp - 0x74] 
005928d8  mov dword ptr [ebp - 0xd4], eax 
005928de  lea eax, [ebp - 0x80] 
005928e1  push eax 
005928e2  lea ecx, [ebp - 0xdc] 
005928e8  push ecx 
005928e9  lea eax, [ebp - 0xcc] 
005928ef  push eax 
005928f0  lea ecx, [ebp - 0xbc] 
005928f6  push ecx 
005928f7  mov dword ptr [ebp - 0x74], 0 
005928fe  mov dword ptr [ebp - 0xdc], 9 
00592908  mov dword ptr [ebp - 0xc4], 0x80020004 
00592912  mov dword ptr [ebp - 0xcc], 0xa 
0059291c  mov dword ptr [ebp - 0xb4], 7 
00592926  mov dword ptr [ebp - 0xbc], 2 
00592930  mov edx, dword ptr [ebx] 
00592932  push ebx 
00592933  call dword ptr [edx + 0x2c] 
00592936  test eax, eax 
00592938  jge 0x592949 
0059293a  push 0x2c 
0059293c  push 0x40c928 
00592941  push ebx 
00592942  push eax 
00592943  call dword ptr [0x5ea324] __vbaHresultCheckObj
00592949  mov eax, dword ptr [ebp - 0x80] 
0059294c  push eax 
0059294d  lea edx, [ebp - 0x68] 
00592950  push edx 
00592951  mov dword ptr [ebp - 0x80], 0 
00592958  call dword ptr [0x5ea478] __vbaVarSetObj
0059295e  lea eax, [ebp - 0x70] 
00592961  push eax 
00592962  lea ecx, [ebp - 0x6c] 
00592965  push ecx 
00592966  push 2 
00592968  call dword ptr [0x5ea484] __vbaFreeStrList
0059296e  add esp, 0xc 
00592971  lea edx, [ebp - 0x7c] 
00592974  push edx 
00592975  lea eax, [ebp - 0x78] 
00592978  push eax 
00592979  push 2 
0059297b  call dword ptr [0x5ea300] __vbaFreeObjList
00592981  add esp, 0xc 
00592984  lea ecx, [ebp - 0xdc] 
0059298a  push ecx 
0059298b  lea edx, [ebp - 0xcc] 
00592991  push edx 
00592992  lea eax, [ebp - 0xbc] 
00592998  push eax 
00592999  lea ecx, [ebp - 0xac] 
0059299f  push ecx 
005929a0  lea edx, [ebp - 0x9c] 
005929a6  push edx 
005929a7  push 5 
005929a9  call dword ptr [0x5ea2f0] __vbaFreeVarList
005929af  mov eax, dword ptr [0x5e136c] 
005929b4  add esp, 0x18 
005929b7  test eax, eax 
005929b9  jne 0x5929cb 
005929bb  push 0x5e136c 
005929c0  push 0x40c8e8 
005929c5  call dword ptr [0x5ea460] __vbaNew2
005929cb  mov ebx, dword ptr [0x5e136c] 
005929d1  xor eax, eax 
005929d3  mov ax, word ptr [0x5e0088] 
005929d9  push 0x40c93c 
005929de  mov dword ptr [ebp - 0x114], ebx 
005929e4  push eax 
005929e5  call dword ptr [0x5ea2b8] __vbaStrI2
005929eb  mov edx, eax 
005929ed  lea ecx, [ebp - 0x6c] 
005929f0  call dword ptr [0x5ea4e8] __vbaStrMove
005929f6  push eax 
005929f7  call dword ptr [0x5ea318] __vbaStrCat
005929fd  mov edx, eax 
005929ff  lea ecx, [ebp - 0x70] 
00592a02  call dword ptr [0x5ea4e8] __vbaStrMove
00592a08  push eax 
00592a09  push 0x410694 
00592a0e  call dword ptr [0x5ea318] __vbaStrCat
00592a14  lea ecx, [ebp - 0x74] 
00592a17  push ecx 
00592a18  lea edx, [ebp - 0x34] 
00592a1b  mov dword ptr [ebp - 0x94], eax 
00592a21  mov dword ptr [ebp - 0x9c], 8 
00592a2b  mov ebx, dword ptr [ebx] 
00592a2d  push edx 
00592a2e  call dword ptr [0x5ea450] __vbaI2Var
00592a34  mov ecx, dword ptr [ebp - 0x9c] 
00592a3a  mov edx, dword ptr [ebp - 0x98] 
00592a40  mov dword ptr [ebp - 0x338], ebx 
00592a46  mov ebx, dword ptr [ebp - 0x114] 
00592a4c  push eax 
00592a4d  sub esp, 0x10 
00592a50  mov eax, esp 
00592a52  mov dword ptr [eax], ecx 
00592a54  mov ecx, dword ptr [ebp - 0x94] 
00592a5a  mov dword ptr [eax + 4], edx 
00592a5d  mov edx, dword ptr [ebp - 0x90] 
00592a63  mov dword ptr [eax + 8], ecx 
00592a66  mov dword ptr [eax + 0xc], edx 
00592a69  mov eax, dword ptr [ebp - 0x338] 
00592a6f  push ebx 
00592a70  call dword ptr [eax + 0x34] 
00592a73  test eax, eax 
00592a75  jge 0x592a86 
00592a77  push 0x34 
00592a79  push 0x40c8d8 
00592a7e  push ebx 
00592a7f  push eax 
00592a80  call dword ptr [0x5ea324] __vbaHresultCheckObj
00592a86  mov ecx, dword ptr [esi] 
00592a88  push 0x40c928 
00592a8d  push 0 
00592a8f  push 4 
00592a91  push esi 
00592a92  call dword ptr [ecx + 0x36c] 
00592a98  push eax 
00592a99  lea edx, [ebp - 0x78] 
00592a9c  push edx 
00592a9d  call edi 
00592a9f  push eax 
00592aa0  lea eax, [ebp - 0xac] 
00592aa6  push eax 
00592aa7  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00592aad  add esp, 0x10 
00592ab0  push eax 
00592ab1  call dword ptr [0x5ea3d4] __vbaCastObjVar
00592ab7  push eax 
00592ab8  lea ecx, [ebp - 0x7c] 
00592abb  push ecx 
00592abc  call edi 
00592abe  mov ebx, eax 
00592ac0  mov eax, dword ptr [ebp - 0x74] 
00592ac3  mov dword ptr [ebp - 0xd4], eax 
00592ac9  lea eax, [ebp - 0x80] 
00592acc  push eax 
00592acd  lea ecx, [ebp - 0xdc] 
00592ad3  push ecx 
00592ad4  lea eax, [ebp - 0xcc] 
00592ada  push eax 
00592adb  lea ecx, [ebp - 0xbc] 
00592ae1  push ecx 
00592ae2  mov dword ptr [ebp - 0x74], 0 
00592ae9  mov dword ptr [ebp - 0xdc], 9 
00592af3  mov dword ptr [ebp - 0xc4], 0x80020004 
00592afd  mov dword ptr [ebp - 0xcc], 0xa 
00592b07  mov dword ptr [ebp - 0xb4], 8 
00592b11  mov dword ptr [ebp - 0xbc], 2 
00592b1b  mov edx, dword ptr [ebx] 
00592b1d  push ebx 
00592b1e  call dword ptr [edx + 0x2c] 
00592b21  test eax, eax 
00592b23  jge 0x592b34 
00592b25  push 0x2c 
00592b27  push 0x40c928 
00592b2c  push ebx 
00592b2d  push eax 
00592b2e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00592b34  mov eax, dword ptr [ebp - 0x80] 
00592b37  push eax 
00592b38  lea edx, [ebp - 0x68] 
00592b3b  push edx 
00592b3c  mov dword ptr [ebp - 0x80], 0 
00592b43  call dword ptr [0x5ea478] __vbaVarSetObj
00592b49  lea eax, [ebp - 0x70] 
00592b4c  push eax 
00592b4d  lea ecx, [ebp - 0x6c] 
00592b50  push ecx 
00592b51  push 2 
00592b53  call dword ptr [0x5ea484] __vbaFreeStrList
00592b59  add esp, 0xc 
00592b5c  lea edx, [ebp - 0x7c] 
00592b5f  push edx 
00592b60  lea eax, [ebp - 0x78] 
00592b63  push eax 
00592b64  push 2 
00592b66  call dword ptr [0x5ea300] __vbaFreeObjList
00592b6c  add esp, 0xc 
00592b6f  lea ecx, [ebp - 0xdc] 
00592b75  push ecx 
00592b76  lea edx, [ebp - 0xcc] 
00592b7c  push edx 
00592b7d  lea eax, [ebp - 0xbc] 
00592b83  push eax 
00592b84  lea ecx, [ebp - 0xac] 
00592b8a  push ecx 
00592b8b  lea edx, [ebp - 0x9c] 
00592b91  push edx 
00592b92  push 5 
00592b94  call dword ptr [0x5ea2f0] __vbaFreeVarList
00592b9a  mov eax, dword ptr [0x5e136c] 
00592b9f  add esp, 0x18 
00592ba2  test eax, eax 
00592ba4  jne 0x592bb6 
00592ba6  push 0x5e136c 
00592bab  push 0x40c8e8 
00592bb0  call dword ptr [0x5ea460] __vbaNew2
00592bb6  mov ebx, dword ptr [0x5e136c] 
00592bbc  xor eax, eax 
00592bbe  mov ax, word ptr [0x5e0088] 
00592bc4  push 0x40c93c 
00592bc9  mov dword ptr [ebp - 0x114], ebx 
00592bcf  push eax 
00592bd0  call dword ptr [0x5ea2b8] __vbaStrI2
00592bd6  mov edx, eax 
00592bd8  lea ecx, [ebp - 0x6c] 
00592bdb  call dword ptr [0x5ea4e8] __vbaStrMove
00592be1  push eax 
00592be2  call dword ptr [0x5ea318] __vbaStrCat
00592be8  mov edx, eax 
00592bea  lea ecx, [ebp - 0x70] 
00592bed  call dword ptr [0x5ea4e8] __vbaStrMove
00592bf3  push eax 
00592bf4  push 0x4106bc 
00592bf9  call dword ptr [0x5ea318] __vbaStrCat
00592bff  lea ecx, [ebp - 0x74] 
00592c02  push ecx 
00592c03  lea edx, [ebp - 0x34] 
00592c06  mov dword ptr [ebp - 0x94], eax 
00592c0c  mov dword ptr [ebp - 0x9c], 8 
00592c16  mov ebx, dword ptr [ebx] 
00592c18  push edx 
00592c19  call dword ptr [0x5ea450] __vbaI2Var
00592c1f  mov ecx, dword ptr [ebp - 0x9c] 
00592c25  mov edx, dword ptr [ebp - 0x98] 
00592c2b  mov dword ptr [ebp - 0x33c], ebx 
00592c31  mov ebx, dword ptr [ebp - 0x114] 
00592c37  push eax 
00592c38  sub esp, 0x10 
00592c3b  mov eax, esp 
00592c3d  mov dword ptr [eax], ecx 
00592c3f  mov ecx, dword ptr [ebp - 0x94] 
00592c45  mov dword ptr [eax + 4], edx 
00592c48  mov edx, dword ptr [ebp - 0x90] 
00592c4e  mov dword ptr [eax + 8], ecx 
00592c51  mov dword ptr [eax + 0xc], edx 
00592c54  mov eax, dword ptr [ebp - 0x33c] 
00592c5a  push ebx 
00592c5b  call dword ptr [eax + 0x34] 
00592c5e  test eax, eax 
00592c60  jge 0x592c71 
00592c62  push 0x34 
00592c64  push 0x40c8d8 
00592c69  push ebx 
00592c6a  push eax 
00592c6b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00592c71  mov ecx, dword ptr [esi] 
00592c73  push 0x40c928 
00592c78  push 0 
00592c7a  push 4 
00592c7c  push esi 
00592c7d  call dword ptr [ecx + 0x36c] 
00592c83  push eax 
00592c84  lea edx, [ebp - 0x78] 
00592c87  push edx 
00592c88  call edi 
00592c8a  push eax 
00592c8b  lea eax, [ebp - 0xac] 
00592c91  push eax 
00592c92  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00592c98  add esp, 0x10 
00592c9b  push eax 
00592c9c  call dword ptr [0x5ea3d4] __vbaCastObjVar
00592ca2  push eax 
00592ca3  lea ecx, [ebp - 0x7c] 
00592ca6  push ecx 
00592ca7  call edi 
00592ca9  mov ebx, eax 
00592cab  mov eax, dword ptr [ebp - 0x74] 
00592cae  mov dword ptr [ebp - 0xd4], eax 
00592cb4  mov eax, 9 
00592cb9  mov dword ptr [ebp - 0xdc], eax 
00592cbf  mov dword ptr [ebp - 0xb4], eax 
00592cc5  lea eax, [ebp - 0x80] 
00592cc8  push eax 
00592cc9  lea ecx, [ebp - 0xdc] 
00592ccf  push ecx 
00592cd0  lea eax, [ebp - 0xcc] 
00592cd6  push eax 
00592cd7  lea ecx, [ebp - 0xbc] 
00592cdd  push ecx 
00592cde  mov dword ptr [ebp - 0x74], 0 
00592ce5  mov dword ptr [ebp - 0xc4], 0x80020004 
00592cef  mov dword ptr [ebp - 0xcc], 0xa 
00592cf9  mov dword ptr [ebp - 0xbc], 2 
00592d03  mov edx, dword ptr [ebx] 
00592d05  push ebx 
00592d06  call dword ptr [edx + 0x2c] 
00592d09  test eax, eax 
00592d0b  jge 0x592d1c 
00592d0d  push 0x2c 
00592d0f  push 0x40c928 
00592d14  push ebx 
00592d15  push eax 
00592d16  call dword ptr [0x5ea324] __vbaHresultCheckObj
00592d1c  mov eax, dword ptr [ebp - 0x80] 
00592d1f  push eax 
00592d20  lea edx, [ebp - 0x68] 
00592d23  push edx 
00592d24  mov dword ptr [ebp - 0x80], 0 
00592d2b  call dword ptr [0x5ea478] __vbaVarSetObj
00592d31  lea eax, [ebp - 0x70] 
00592d34  push eax 
00592d35  lea ecx, [ebp - 0x6c] 
00592d38  push ecx 
00592d39  push 2 
00592d3b  call dword ptr [0x5ea484] __vbaFreeStrList
00592d41  add esp, 0xc 
00592d44  lea edx, [ebp - 0x7c] 
00592d47  push edx 
00592d48  lea eax, [ebp - 0x78] 
00592d4b  push eax 
00592d4c  push 2 
00592d4e  call dword ptr [0x5ea300] __vbaFreeObjList
00592d54  add esp, 0xc 
00592d57  lea ecx, [ebp - 0xdc] 
00592d5d  push ecx 
00592d5e  lea edx, [ebp - 0xcc] 
00592d64  push edx 
00592d65  lea eax, [ebp - 0xbc] 
00592d6b  push eax 
00592d6c  lea ecx, [ebp - 0xac] 
00592d72  push ecx 
00592d73  lea edx, [ebp - 0x9c] 
00592d79  push edx 
00592d7a  push 5 
00592d7c  call dword ptr [0x5ea2f0] __vbaFreeVarList
00592d82  mov eax, dword ptr [0x5e136c] 
00592d87  add esp, 0x18 
00592d8a  test eax, eax 
00592d8c  jne 0x592d9e 
00592d8e  push 0x5e136c 
00592d93  push 0x40c8e8 
00592d98  call dword ptr [0x5ea460] __vbaNew2
00592d9e  mov ebx, dword ptr [0x5e136c] 
00592da4  xor eax, eax 
00592da6  mov ax, word ptr [0x5e0088] 
00592dac  push 0x40c93c 
00592db1  mov dword ptr [ebp - 0x114], ebx 
00592db7  push eax 
00592db8  call dword ptr [0x5ea2b8] __vbaStrI2
00592dbe  mov edx, eax 
00592dc0  lea ecx, [ebp - 0x6c] 
00592dc3  call dword ptr [0x5ea4e8] __vbaStrMove
00592dc9  push eax 
00592dca  call dword ptr [0x5ea318] __vbaStrCat
00592dd0  mov edx, eax 
00592dd2  lea ecx, [ebp - 0x70] 
00592dd5  call dword ptr [0x5ea4e8] __vbaStrMove
00592ddb  push eax 
00592ddc  push 0x4106dc 
00592de1  call dword ptr [0x5ea318] __vbaStrCat
00592de7  lea ecx, [ebp - 0x74] 
00592dea  push ecx 
00592deb  lea edx, [ebp - 0x34] 
00592dee  mov dword ptr [ebp - 0x94], eax 
00592df4  mov dword ptr [ebp - 0x9c], 8 
00592dfe  mov ebx, dword ptr [ebx] 
00592e00  push edx 
00592e01  call dword ptr [0x5ea450] __vbaI2Var
00592e07  mov ecx, dword ptr [ebp - 0x9c] 
00592e0d  mov edx, dword ptr [ebp - 0x98] 
00592e13  mov dword ptr [ebp - 0x340], ebx 
00592e19  mov ebx, dword ptr [ebp - 0x114] 
00592e1f  push eax 
00592e20  sub esp, 0x10 
00592e23  mov eax, esp 
00592e25  mov dword ptr [eax], ecx 
00592e27  mov ecx, dword ptr [ebp - 0x94] 
00592e2d  mov dword ptr [eax + 4], edx 
00592e30  mov edx, dword ptr [ebp - 0x90] 
00592e36  mov dword ptr [eax + 8], ecx 
00592e39  mov dword ptr [eax + 0xc], edx 
00592e3c  mov eax, dword ptr [ebp - 0x340] 
00592e42  push ebx 
00592e43  call dword ptr [eax + 0x34] 
00592e46  test eax, eax 
00592e48  jge 0x592e59 
00592e4a  push 0x34 
00592e4c  push 0x40c8d8 
00592e51  push ebx 
00592e52  push eax 
00592e53  call dword ptr [0x5ea324] __vbaHresultCheckObj
00592e59  mov ecx, dword ptr [esi] 
00592e5b  push 0x40c928 
00592e60  push 0 
00592e62  push 4 
00592e64  push esi 
00592e65  call dword ptr [ecx + 0x36c] 
00592e6b  push eax 
00592e6c  lea edx, [ebp - 0x78] 
00592e6f  push edx 
00592e70  call edi 
00592e72  push eax 
00592e73  lea eax, [ebp - 0xac] 
00592e79  push eax 
00592e7a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00592e80  add esp, 0x10 
00592e83  push eax 
00592e84  call dword ptr [0x5ea3d4] __vbaCastObjVar
00592e8a  push eax 
00592e8b  lea ecx, [ebp - 0x7c] 
00592e8e  push ecx 
00592e8f  call edi 
00592e91  mov ebx, eax 
00592e93  mov eax, dword ptr [ebp - 0x74] 
00592e96  mov dword ptr [ebp - 0xd4], eax 
00592e9c  mov eax, 0xa 
00592ea1  mov dword ptr [ebp - 0xcc], eax 
00592ea7  mov dword ptr [ebp - 0xb4], eax 
00592ead  lea eax, [ebp - 0x80] 
00592eb0  push eax 
00592eb1  lea ecx, [ebp - 0xdc] 
00592eb7  push ecx 
00592eb8  lea eax, [ebp - 0xcc] 
00592ebe  push eax 
00592ebf  lea ecx, [ebp - 0xbc] 
00592ec5  push ecx 
00592ec6  mov dword ptr [ebp - 0x74], 0 
00592ecd  mov dword ptr [ebp - 0xdc], 9 
00592ed7  mov dword ptr [ebp - 0xc4], 0x80020004 
00592ee1  mov dword ptr [ebp - 0xbc], 2 
00592eeb  mov edx, dword ptr [ebx] 
00592eed  push ebx 
00592eee  call dword ptr [edx + 0x2c] 
00592ef1  test eax, eax 
00592ef3  jge 0x592f04 
00592ef5  push 0x2c 
00592ef7  push 0x40c928 
00592efc  push ebx 
00592efd  push eax 
00592efe  call dword ptr [0x5ea324] __vbaHresultCheckObj
00592f04  mov eax, dword ptr [ebp - 0x80] 
00592f07  push eax 
00592f08  lea edx, [ebp - 0x68] 
00592f0b  push edx 
00592f0c  mov dword ptr [ebp - 0x80], 0 
00592f13  call dword ptr [0x5ea478] __vbaVarSetObj
00592f19  lea eax, [ebp - 0x70] 
00592f1c  push eax 
00592f1d  lea ecx, [ebp - 0x6c] 
00592f20  push ecx 
00592f21  push 2 
00592f23  call dword ptr [0x5ea484] __vbaFreeStrList
00592f29  add esp, 0xc 
00592f2c  lea edx, [ebp - 0x7c] 
00592f2f  push edx 
00592f30  lea eax, [ebp - 0x78] 
00592f33  push eax 
00592f34  push 2 
00592f36  call dword ptr [0x5ea300] __vbaFreeObjList
00592f3c  add esp, 0xc 
00592f3f  lea ecx, [ebp - 0xdc] 
00592f45  push ecx 
00592f46  lea edx, [ebp - 0xcc] 
00592f4c  push edx 
00592f4d  lea eax, [ebp - 0xbc] 
00592f53  push eax 
00592f54  lea ecx, [ebp - 0xac] 
00592f5a  push ecx 
00592f5b  lea edx, [ebp - 0x9c] 
00592f61  push edx 
00592f62  push 5 
00592f64  call dword ptr [0x5ea2f0] __vbaFreeVarList
00592f6a  mov eax, dword ptr [0x5e136c] 
00592f6f  add esp, 0x18 
00592f72  test eax, eax 
00592f74  jne 0x592f86 
00592f76  push 0x5e136c 
00592f7b  push 0x40c8e8 
00592f80  call dword ptr [0x5ea460] __vbaNew2
00592f86  mov ebx, dword ptr [0x5e136c] 
00592f8c  xor eax, eax 
00592f8e  mov ax, word ptr [0x5e0088] 
00592f94  push 0x40c93c 
00592f99  mov dword ptr [ebp - 0x114], ebx 
00592f9f  push eax 
00592fa0  call dword ptr [0x5ea2b8] __vbaStrI2
00592fa6  mov edx, eax 
00592fa8  lea ecx, [ebp - 0x6c] 
00592fab  call dword ptr [0x5ea4e8] __vbaStrMove
00592fb1  push eax 
00592fb2  call dword ptr [0x5ea318] __vbaStrCat
00592fb8  mov edx, eax 
00592fba  lea ecx, [ebp - 0x70] 
00592fbd  call dword ptr [0x5ea4e8] __vbaStrMove
00592fc3  push eax 
00592fc4  push 0x410700 
00592fc9  call dword ptr [0x5ea318] __vbaStrCat
00592fcf  lea ecx, [ebp - 0x74] 
00592fd2  push ecx 
00592fd3  lea edx, [ebp - 0x34] 
00592fd6  mov dword ptr [ebp - 0x94], eax 
00592fdc  mov dword ptr [ebp - 0x9c], 8 
00592fe6  mov ebx, dword ptr [ebx] 
00592fe8  push edx 
00592fe9  call dword ptr [0x5ea450] __vbaI2Var
00592fef  mov ecx, dword ptr [ebp - 0x9c] 
00592ff5  mov edx, dword ptr [ebp - 0x98] 
00592ffb  mov dword ptr [ebp - 0x344], ebx 
00593001  mov ebx, dword ptr [ebp - 0x114] 
00593007  push eax 
00593008  sub esp, 0x10 
0059300b  mov eax, esp 
0059300d  mov dword ptr [eax], ecx 
0059300f  mov ecx, dword ptr [ebp - 0x94] 
00593015  mov dword ptr [eax + 4], edx 
00593018  mov edx, dword ptr [ebp - 0x90] 
0059301e  mov dword ptr [eax + 8], ecx 
00593021  mov dword ptr [eax + 0xc], edx 
00593024  mov eax, dword ptr [ebp - 0x344] 
0059302a  push ebx 
0059302b  call dword ptr [eax + 0x34] 
0059302e  test eax, eax 
00593030  jge 0x593041 
00593032  push 0x34 
00593034  push 0x40c8d8 
00593039  push ebx 
0059303a  push eax 
0059303b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00593041  mov ecx, dword ptr [esi] 
00593043  push 0x40c928 
00593048  push 0 
0059304a  push 4 
0059304c  push esi 
0059304d  call dword ptr [ecx + 0x36c] 
00593053  push eax 
00593054  lea edx, [ebp - 0x78] 
00593057  push edx 
00593058  call edi 
0059305a  push eax 
0059305b  lea eax, [ebp - 0xac] 
00593061  push eax 
00593062  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00593068  add esp, 0x10 
0059306b  push eax 
0059306c  call dword ptr [0x5ea3d4] __vbaCastObjVar
00593072  push eax 
00593073  lea ecx, [ebp - 0x7c] 
00593076  push ecx 
00593077  call edi 
00593079  mov ebx, eax 
0059307b  mov eax, dword ptr [ebp - 0x74] 
0059307e  mov dword ptr [ebp - 0xd4], eax 
00593084  lea eax, [ebp - 0x80] 
00593087  push eax 
00593088  lea ecx, [ebp - 0xdc] 
0059308e  push ecx 
0059308f  lea eax, [ebp - 0xcc] 
00593095  push eax 
00593096  lea ecx, [ebp - 0xbc] 
0059309c  push ecx 
0059309d  mov dword ptr [ebp - 0x74], 0 
005930a4  mov dword ptr [ebp - 0xdc], 9 
005930ae  mov dword ptr [ebp - 0xc4], 0x80020004 
005930b8  mov dword ptr [ebp - 0xcc], 0xa 
005930c2  mov dword ptr [ebp - 0xb4], 0xb 
005930cc  mov dword ptr [ebp - 0xbc], 2 
005930d6  mov edx, dword ptr [ebx] 
005930d8  push ebx 
005930d9  call dword ptr [edx + 0x2c] 
005930dc  test eax, eax 
005930de  jge 0x5930ef 
005930e0  push 0x2c 
005930e2  push 0x40c928 
005930e7  push ebx 
005930e8  push eax 
005930e9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005930ef  mov eax, dword ptr [ebp - 0x80] 
005930f2  push eax 
005930f3  lea edx, [ebp - 0x68] 
005930f6  push edx 
005930f7  mov dword ptr [ebp - 0x80], 0 
005930fe  call dword ptr [0x5ea478] __vbaVarSetObj
00593104  lea eax, [ebp - 0x70] 
00593107  push eax 
00593108  lea ecx, [ebp - 0x6c] 
0059310b  push ecx 
0059310c  push 2 
0059310e  call dword ptr [0x5ea484] __vbaFreeStrList
00593114  add esp, 0xc 
00593117  lea edx, [ebp - 0x7c] 
0059311a  push edx 
0059311b  lea eax, [ebp - 0x78] 
0059311e  push eax 
0059311f  push 2 
00593121  call dword ptr [0x5ea300] __vbaFreeObjList
00593127  add esp, 0xc 
0059312a  lea ecx, [ebp - 0xdc] 
00593130  push ecx 
00593131  lea edx, [ebp - 0xcc] 
00593137  push edx 
00593138  lea eax, [ebp - 0xbc] 
0059313e  push eax 
0059313f  lea ecx, [ebp - 0xac] 
00593145  push ecx 
00593146  lea edx, [ebp - 0x9c] 
0059314c  push edx 
0059314d  push 5 
0059314f  call dword ptr [0x5ea2f0] __vbaFreeVarList
00593155  mov eax, dword ptr [0x5e136c] 
0059315a  add esp, 0x18 
0059315d  test eax, eax 
0059315f  jne 0x593171 
00593161  push 0x5e136c 
00593166  push 0x40c8e8 
0059316b  call dword ptr [0x5ea460] __vbaNew2
00593171  mov ebx, dword ptr [0x5e136c] 
00593177  xor eax, eax 
00593179  mov ax, word ptr [0x5e0088] 
0059317f  push 0x40c93c 
00593184  mov dword ptr [ebp - 0x114], ebx 
0059318a  push eax 
0059318b  call dword ptr [0x5ea2b8] __vbaStrI2
00593191  mov edx, eax 
00593193  lea ecx, [ebp - 0x6c] 
00593196  call dword ptr [0x5ea4e8] __vbaStrMove
0059319c  push eax 
0059319d  call dword ptr [0x5ea318] __vbaStrCat
005931a3  mov edx, eax 
005931a5  lea ecx, [ebp - 0x70] 
005931a8  call dword ptr [0x5ea4e8] __vbaStrMove
005931ae  push eax 
005931af  push 0x410728 
005931b4  call dword ptr [0x5ea318] __vbaStrCat
005931ba  lea ecx, [ebp - 0x74] 
005931bd  push ecx 
005931be  lea edx, [ebp - 0x34] 
005931c1  mov dword ptr [ebp - 0x94], eax 
005931c7  mov dword ptr [ebp - 0x9c], 8 
005931d1  mov ebx, dword ptr [ebx] 
005931d3  push edx 
005931d4  call dword ptr [0x5ea450] __vbaI2Var
005931da  mov ecx, dword ptr [ebp - 0x9c] 
005931e0  mov edx, dword ptr [ebp - 0x98] 
005931e6  mov dword ptr [ebp - 0x348], ebx 
005931ec  mov ebx, dword ptr [ebp - 0x114] 
005931f2  push eax 
005931f3  sub esp, 0x10 
005931f6  mov eax, esp 
005931f8  mov dword ptr [eax], ecx 
005931fa  mov ecx, dword ptr [ebp - 0x94] 
00593200  mov dword ptr [eax + 4], edx 
00593203  mov edx, dword ptr [ebp - 0x90] 
00593209  mov dword ptr [eax + 8], ecx 
0059320c  mov dword ptr [eax + 0xc], edx 
0059320f  mov eax, dword ptr [ebp - 0x348] 
00593215  push ebx 
00593216  call dword ptr [eax + 0x34] 
00593219  test eax, eax 
0059321b  jge 0x59322c 
0059321d  push 0x34 
0059321f  push 0x40c8d8 
00593224  push ebx 
00593225  push eax 
00593226  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059322c  mov ecx, dword ptr [esi] 
0059322e  push 0x40c928 
00593233  push 0 
00593235  push 4 
00593237  push esi 
00593238  call dword ptr [ecx + 0x36c] 
0059323e  push eax 
0059323f  lea edx, [ebp - 0x78] 
00593242  push edx 
00593243  call edi 
00593245  push eax 
00593246  lea eax, [ebp - 0xac] 
0059324c  push eax 
0059324d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00593253  add esp, 0x10 
00593256  push eax 
00593257  call dword ptr [0x5ea3d4] __vbaCastObjVar
0059325d  push eax 
0059325e  lea ecx, [ebp - 0x7c] 
00593261  push ecx 
00593262  call edi 
00593264  mov ebx, eax 
00593266  mov eax, dword ptr [ebp - 0x74] 
00593269  mov dword ptr [ebp - 0xd4], eax 
0059326f  lea eax, [ebp - 0x80] 
00593272  push eax 
00593273  lea ecx, [ebp - 0xdc] 
00593279  push ecx 
0059327a  lea eax, [ebp - 0xcc] 
00593280  push eax 
00593281  lea ecx, [ebp - 0xbc] 
00593287  push ecx 
00593288  mov dword ptr [ebp - 0x74], 0 
0059328f  mov dword ptr [ebp - 0xdc], 9 
00593299  mov dword ptr [ebp - 0xc4], 0x80020004 
005932a3  mov dword ptr [ebp - 0xcc], 0xa 
005932ad  mov dword ptr [ebp - 0xb4], 0xc 
005932b7  mov dword ptr [ebp - 0xbc], 2 
005932c1  mov edx, dword ptr [ebx] 
005932c3  push ebx 
005932c4  call dword ptr [edx + 0x2c] 
005932c7  test eax, eax 
005932c9  jge 0x5932da 
005932cb  push 0x2c 
005932cd  push 0x40c928 
005932d2  push ebx 
005932d3  push eax 
005932d4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005932da  mov eax, dword ptr [ebp - 0x80] 
005932dd  push eax 
005932de  lea edx, [ebp - 0x68] 
005932e1  push edx 
005932e2  mov dword ptr [ebp - 0x80], 0 
005932e9  call dword ptr [0x5ea478] __vbaVarSetObj
005932ef  lea eax, [ebp - 0x70] 
005932f2  push eax 
005932f3  lea ecx, [ebp - 0x6c] 
005932f6  push ecx 
005932f7  push 2 
005932f9  call dword ptr [0x5ea484] __vbaFreeStrList
005932ff  add esp, 0xc 
00593302  lea edx, [ebp - 0x7c] 
00593305  push edx 
00593306  lea eax, [ebp - 0x78] 
00593309  push eax 
0059330a  push 2 
0059330c  call dword ptr [0x5ea300] __vbaFreeObjList
00593312  add esp, 0xc 
00593315  lea ecx, [ebp - 0xdc] 
0059331b  push ecx 
0059331c  lea edx, [ebp - 0xcc] 
00593322  push edx 
00593323  lea eax, [ebp - 0xbc] 
00593329  push eax 
0059332a  lea ecx, [ebp - 0xac] 
00593330  push ecx 
00593331  lea edx, [ebp - 0x9c] 
00593337  push edx 
00593338  push 5 
0059333a  call dword ptr [0x5ea2f0] __vbaFreeVarList
00593340  mov eax, dword ptr [0x5e136c] 
00593345  add esp, 0x18 
00593348  test eax, eax 
0059334a  jne 0x59335c 
0059334c  push 0x5e136c 
00593351  push 0x40c8e8 
00593356  call dword ptr [0x5ea460] __vbaNew2
0059335c  mov ebx, dword ptr [0x5e136c] 
00593362  xor eax, eax 
00593364  mov ax, word ptr [0x5e0088] 
0059336a  push 0x40c93c 
0059336f  mov dword ptr [ebp - 0x114], ebx 
00593375  push eax 
00593376  call dword ptr [0x5ea2b8] __vbaStrI2
0059337c  mov edx, eax 
0059337e  lea ecx, [ebp - 0x6c] 
00593381  call dword ptr [0x5ea4e8] __vbaStrMove
00593387  push eax 
00593388  call dword ptr [0x5ea318] __vbaStrCat
0059338e  mov edx, eax 
00593390  lea ecx, [ebp - 0x70] 
00593393  call dword ptr [0x5ea4e8] __vbaStrMove
00593399  push eax 
0059339a  push 0x410748 
0059339f  call dword ptr [0x5ea318] __vbaStrCat
005933a5  lea ecx, [ebp - 0x74] 
005933a8  push ecx 
005933a9  lea edx, [ebp - 0x34] 
005933ac  mov dword ptr [ebp - 0x94], eax 
005933b2  mov dword ptr [ebp - 0x9c], 8 
005933bc  mov ebx, dword ptr [ebx] 
005933be  push edx 
005933bf  call dword ptr [0x5ea450] __vbaI2Var
005933c5  mov ecx, dword ptr [ebp - 0x9c] 
005933cb  mov edx, dword ptr [ebp - 0x98] 
005933d1  mov dword ptr [ebp - 0x34c], ebx 
005933d7  mov ebx, dword ptr [ebp - 0x114] 
005933dd  push eax 
005933de  sub esp, 0x10 
005933e1  mov eax, esp 
005933e3  mov dword ptr [eax], ecx 
005933e5  mov ecx, dword ptr [ebp - 0x94] 
005933eb  mov dword ptr [eax + 4], edx 
005933ee  mov edx, dword ptr [ebp - 0x90] 
005933f4  mov dword ptr [eax + 8], ecx 
005933f7  mov dword ptr [eax + 0xc], edx 
005933fa  mov eax, dword ptr [ebp - 0x34c] 
00593400  push ebx 
00593401  call dword ptr [eax + 0x34] 
00593404  test eax, eax 
00593406  jge 0x593417 
00593408  push 0x34 
0059340a  push 0x40c8d8 
0059340f  push ebx 
00593410  push eax 
00593411  call dword ptr [0x5ea324] __vbaHresultCheckObj
00593417  mov ecx, dword ptr [esi] 
00593419  push 0x40c928 
0059341e  push 0 
00593420  push 4 
00593422  push esi 
00593423  call dword ptr [ecx + 0x36c] 
00593429  push eax 
0059342a  lea edx, [ebp - 0x78] 
0059342d  push edx 
0059342e  call edi 
00593430  push eax 
00593431  lea eax, [ebp - 0xac] 
00593437  push eax 
00593438  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0059343e  add esp, 0x10 
00593441  push eax 
00593442  call dword ptr [0x5ea3d4] __vbaCastObjVar
00593448  push eax 
00593449  lea ecx, [ebp - 0x7c] 
0059344c  push ecx 
0059344d  call edi 
0059344f  mov ebx, eax 
00593451  mov eax, dword ptr [ebp - 0x74] 
00593454  mov dword ptr [ebp - 0xd4], eax 
0059345a  lea eax, [ebp - 0x80] 
0059345d  push eax 
0059345e  lea ecx, [ebp - 0xdc] 
00593464  push ecx 
00593465  lea eax, [ebp - 0xcc] 
0059346b  push eax 
0059346c  lea ecx, [ebp - 0xbc] 
00593472  push ecx 
00593473  mov dword ptr [ebp - 0x74], 0 
0059347a  mov dword ptr [ebp - 0xdc], 9 
00593484  mov dword ptr [ebp - 0xc4], 0x80020004 
0059348e  mov dword ptr [ebp - 0xcc], 0xa 
00593498  mov dword ptr [ebp - 0xb4], 0xd 
005934a2  mov dword ptr [ebp - 0xbc], 2 
005934ac  mov edx, dword ptr [ebx] 
005934ae  push ebx 
005934af  call dword ptr [edx + 0x2c] 
005934b2  test eax, eax 
005934b4  jge 0x5934c5 
005934b6  push 0x2c 
005934b8  push 0x40c928 
005934bd  push ebx 
005934be  push eax 
005934bf  call dword ptr [0x5ea324] __vbaHresultCheckObj
005934c5  mov eax, dword ptr [ebp - 0x80] 
005934c8  push eax 
005934c9  lea edx, [ebp - 0x68] 
005934cc  push edx 
005934cd  mov dword ptr [ebp - 0x80], 0 
005934d4  call dword ptr [0x5ea478] __vbaVarSetObj
005934da  lea eax, [ebp - 0x70] 
005934dd  push eax 
005934de  lea ecx, [ebp - 0x6c] 
005934e1  push ecx 
005934e2  push 2 
005934e4  call dword ptr [0x5ea484] __vbaFreeStrList
005934ea  add esp, 0xc 
005934ed  lea edx, [ebp - 0x7c] 
005934f0  push edx 
005934f1  lea eax, [ebp - 0x78] 
005934f4  push eax 
005934f5  push 2 
005934f7  call dword ptr [0x5ea300] __vbaFreeObjList
005934fd  add esp, 0xc 
00593500  lea ecx, [ebp - 0xdc] 
00593506  push ecx 
00593507  lea edx, [ebp - 0xcc] 
0059350d  push edx 
0059350e  lea eax, [ebp - 0xbc] 
00593514  push eax 
00593515  lea ecx, [ebp - 0xac] 
0059351b  push ecx 
0059351c  lea edx, [ebp - 0x9c] 
00593522  push edx 
00593523  push 5 
00593525  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059352b  mov eax, dword ptr [0x5e136c] 
00593530  add esp, 0x18 
00593533  test eax, eax 
00593535  jne 0x593547 
00593537  push 0x5e136c 
0059353c  push 0x40c8e8 
00593541  call dword ptr [0x5ea460] __vbaNew2
00593547  mov ebx, dword ptr [0x5e136c] 
0059354d  xor eax, eax 
0059354f  mov ax, word ptr [0x5e0088] 
00593555  push 0x40c93c 
0059355a  mov dword ptr [ebp - 0x114], ebx 
00593560  push eax 
00593561  call dword ptr [0x5ea2b8] __vbaStrI2
00593567  mov edx, eax 
00593569  lea ecx, [ebp - 0x6c] 
0059356c  call dword ptr [0x5ea4e8] __vbaStrMove
00593572  push eax 
00593573  call dword ptr [0x5ea318] __vbaStrCat
00593579  mov edx, eax 
0059357b  lea ecx, [ebp - 0x70] 
0059357e  call dword ptr [0x5ea4e8] __vbaStrMove
00593584  push eax 
00593585  push 0x410770 
0059358a  call dword ptr [0x5ea318] __vbaStrCat
00593590  lea ecx, [ebp - 0x74] 
00593593  push ecx 
00593594  lea edx, [ebp - 0x34] 
00593597  mov dword ptr [ebp - 0x94], eax 
0059359d  mov dword ptr [ebp - 0x9c], 8 
005935a7  mov ebx, dword ptr [ebx] 
005935a9  push edx 
005935aa  call dword ptr [0x5ea450] __vbaI2Var
005935b0  mov ecx, dword ptr [ebp - 0x9c] 
005935b6  mov edx, dword ptr [ebp - 0x98] 
005935bc  mov dword ptr [ebp - 0x350], ebx 
005935c2  mov ebx, dword ptr [ebp - 0x114] 
005935c8  push eax 
005935c9  sub esp, 0x10 
005935cc  mov eax, esp 
005935ce  mov dword ptr [eax], ecx 
005935d0  mov ecx, dword ptr [ebp - 0x94] 
005935d6  mov dword ptr [eax + 4], edx 
005935d9  mov edx, dword ptr [ebp - 0x90] 
005935df  mov dword ptr [eax + 8], ecx 
005935e2  mov dword ptr [eax + 0xc], edx 
005935e5  mov eax, dword ptr [ebp - 0x350] 
005935eb  push ebx 
005935ec  call dword ptr [eax + 0x34] 
005935ef  test eax, eax 
005935f1  jge 0x593602 
005935f3  push 0x34 
005935f5  push 0x40c8d8 
005935fa  push ebx 
005935fb  push eax 
005935fc  call dword ptr [0x5ea324] __vbaHresultCheckObj
00593602  mov ecx, dword ptr [esi] 
00593604  push 0x40c928 
00593609  push 0 
0059360b  push 4 
0059360d  push esi 
0059360e  call dword ptr [ecx + 0x36c] 
00593614  push eax 
00593615  lea edx, [ebp - 0x78] 
00593618  push edx 
00593619  call edi 
0059361b  push eax 
0059361c  lea eax, [ebp - 0xac] 
00593622  push eax 
00593623  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00593629  add esp, 0x10 
0059362c  push eax 
0059362d  call dword ptr [0x5ea3d4] __vbaCastObjVar
00593633  push eax 
00593634  lea ecx, [ebp - 0x7c] 
00593637  push ecx 
00593638  call edi 
0059363a  mov ebx, eax 
0059363c  mov eax, dword ptr [ebp - 0x74] 
0059363f  mov dword ptr [ebp - 0xd4], eax 
00593645  lea eax, [ebp - 0x80] 
00593648  push eax 
00593649  lea ecx, [ebp - 0xdc] 
0059364f  push ecx 
00593650  lea eax, [ebp - 0xcc] 
00593656  push eax 
00593657  lea ecx, [ebp - 0xbc] 
0059365d  push ecx 
0059365e  mov dword ptr [ebp - 0x74], 0 
00593665  mov dword ptr [ebp - 0xdc], 9 
0059366f  mov dword ptr [ebp - 0xc4], 0x80020004 
00593679  mov dword ptr [ebp - 0xcc], 0xa 
00593683  mov dword ptr [ebp - 0xb4], 0xe 
0059368d  mov dword ptr [ebp - 0xbc], 2 
00593697  mov edx, dword ptr [ebx] 
00593699  push ebx 
0059369a  call dword ptr [edx + 0x2c] 
0059369d  test eax, eax 
0059369f  jge 0x5936b0 
005936a1  push 0x2c 
005936a3  push 0x40c928 
005936a8  push ebx 
005936a9  push eax 
005936aa  call dword ptr [0x5ea324] __vbaHresultCheckObj
005936b0  mov eax, dword ptr [ebp - 0x80] 
005936b3  push eax 
005936b4  lea edx, [ebp - 0x68] 
005936b7  push edx 
005936b8  mov dword ptr [ebp - 0x80], 0 
005936bf  call dword ptr [0x5ea478] __vbaVarSetObj
005936c5  lea eax, [ebp - 0x70] 
005936c8  push eax 
005936c9  lea ecx, [ebp - 0x6c] 
005936cc  push ecx 
005936cd  push 2 
005936cf  call dword ptr [0x5ea484] __vbaFreeStrList
005936d5  add esp, 0xc 
005936d8  lea edx, [ebp - 0x7c] 
005936db  push edx 
005936dc  lea eax, [ebp - 0x78] 
005936df  push eax 
005936e0  push 2 
005936e2  call dword ptr [0x5ea300] __vbaFreeObjList
005936e8  add esp, 0xc 
005936eb  lea ecx, [ebp - 0xdc] 
005936f1  push ecx 
005936f2  lea edx, [ebp - 0xcc] 
005936f8  push edx 
005936f9  lea eax, [ebp - 0xbc] 
005936ff  push eax 
00593700  lea ecx, [ebp - 0xac] 
00593706  push ecx 
00593707  lea edx, [ebp - 0x9c] 
0059370d  push edx 
0059370e  push 5 
00593710  call dword ptr [0x5ea2f0] __vbaFreeVarList
00593716  mov eax, dword ptr [0x5e136c] 
0059371b  add esp, 0x18 
0059371e  test eax, eax 
00593720  jne 0x593732 
00593722  push 0x5e136c 
00593727  push 0x40c8e8 
0059372c  call dword ptr [0x5ea460] __vbaNew2
00593732  mov ebx, dword ptr [0x5e136c] 
00593738  xor eax, eax 
0059373a  mov ax, word ptr [0x5e0088] 
00593740  push 0x40c93c 
00593745  mov dword ptr [ebp - 0x114], ebx 
0059374b  push eax 
0059374c  call dword ptr [0x5ea2b8] __vbaStrI2
00593752  mov edx, eax 
00593754  lea ecx, [ebp - 0x6c] 
00593757  call dword ptr [0x5ea4e8] __vbaStrMove
0059375d  push eax 
0059375e  call dword ptr [0x5ea318] __vbaStrCat
00593764  mov edx, eax 
00593766  lea ecx, [ebp - 0x70] 
00593769  call dword ptr [0x5ea4e8] __vbaStrMove
0059376f  push eax 
00593770  push 0x410798 
00593775  call dword ptr [0x5ea318] __vbaStrCat
0059377b  lea ecx, [ebp - 0x74] 
0059377e  push ecx 
0059377f  lea edx, [ebp - 0x34] 
00593782  mov dword ptr [ebp - 0x94], eax 
00593788  mov dword ptr [ebp - 0x9c], 8 
00593792  mov ebx, dword ptr [ebx] 
00593794  push edx 
00593795  call dword ptr [0x5ea450] __vbaI2Var
0059379b  mov ecx, dword ptr [ebp - 0x9c] 
005937a1  mov edx, dword ptr [ebp - 0x98] 
005937a7  mov dword ptr [ebp - 0x354], ebx 
005937ad  mov ebx, dword ptr [ebp - 0x114] 
005937b3  push eax 
005937b4  sub esp, 0x10 
005937b7  mov eax, esp 
005937b9  mov dword ptr [eax], ecx 
005937bb  mov ecx, dword ptr [ebp - 0x94] 
005937c1  mov dword ptr [eax + 4], edx 
005937c4  mov edx, dword ptr [ebp - 0x90] 
005937ca  mov dword ptr [eax + 8], ecx 
005937cd  mov dword ptr [eax + 0xc], edx 
005937d0  mov eax, dword ptr [ebp - 0x354] 
005937d6  push ebx 
005937d7  call dword ptr [eax + 0x34] 
005937da  test eax, eax 
005937dc  jge 0x5937ed 
005937de  push 0x34 
005937e0  push 0x40c8d8 
005937e5  push ebx 
005937e6  push eax 
005937e7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005937ed  mov ecx, dword ptr [esi] 
005937ef  push 0x40c928 
005937f4  push 0 
005937f6  push 4 
005937f8  push esi 
005937f9  call dword ptr [ecx + 0x36c] 
005937ff  push eax 
00593800  lea edx, [ebp - 0x78] 
00593803  push edx 
00593804  call edi 
00593806  push eax 
00593807  lea eax, [ebp - 0xac] 
0059380d  push eax 
0059380e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00593814  add esp, 0x10 
00593817  push eax 
00593818  call dword ptr [0x5ea3d4] __vbaCastObjVar
0059381e  push eax 
0059381f  lea ecx, [ebp - 0x7c] 
00593822  push ecx 
00593823  call edi 
00593825  mov ebx, eax 
00593827  mov eax, dword ptr [ebp - 0x74] 
0059382a  mov dword ptr [ebp - 0xd4], eax 
00593830  lea eax, [ebp - 0x80] 
00593833  push eax 
00593834  lea ecx, [ebp - 0xdc] 
0059383a  push ecx 
0059383b  lea eax, [ebp - 0xcc] 
00593841  push eax 
00593842  lea ecx, [ebp - 0xbc] 
00593848  push ecx 
00593849  mov dword ptr [ebp - 0x74], 0 
00593850  mov dword ptr [ebp - 0xdc], 9 
0059385a  mov dword ptr [ebp - 0xc4], 0x80020004 
00593864  mov dword ptr [ebp - 0xcc], 0xa 
0059386e  mov dword ptr [ebp - 0xb4], 0xf 
00593878  mov dword ptr [ebp - 0xbc], 2 
00593882  mov edx, dword ptr [ebx] 
00593884  push ebx 
00593885  call dword ptr [edx + 0x2c] 
00593888  test eax, eax 
0059388a  jge 0x59389b 
0059388c  push 0x2c 
0059388e  push 0x40c928 
00593893  push ebx 
00593894  push eax 
00593895  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059389b  mov eax, dword ptr [ebp - 0x80] 
0059389e  push eax 
0059389f  lea edx, [ebp - 0x68] 
005938a2  push edx 
005938a3  mov dword ptr [ebp - 0x80], 0 
005938aa  call dword ptr [0x5ea478] __vbaVarSetObj
005938b0  lea eax, [ebp - 0x70] 
005938b3  push eax 
005938b4  lea ecx, [ebp - 0x6c] 
005938b7  push ecx 
005938b8  push 2 
005938ba  call dword ptr [0x5ea484] __vbaFreeStrList
005938c0  add esp, 0xc 
005938c3  lea edx, [ebp - 0x7c] 
005938c6  push edx 
005938c7  lea eax, [ebp - 0x78] 
005938ca  push eax 
005938cb  push 2 
005938cd  call dword ptr [0x5ea300] __vbaFreeObjList
005938d3  add esp, 0xc 
005938d6  lea ecx, [ebp - 0xdc] 
005938dc  push ecx 
005938dd  lea edx, [ebp - 0xcc] 
005938e3  push edx 
005938e4  lea eax, [ebp - 0xbc] 
005938ea  push eax 
005938eb  lea ecx, [ebp - 0xac] 
005938f1  push ecx 
005938f2  lea edx, [ebp - 0x9c] 
005938f8  push edx 
005938f9  push 5 
005938fb  call dword ptr [0x5ea2f0] __vbaFreeVarList
00593901  mov eax, dword ptr [0x5e136c] 
00593906  add esp, 0x18 
00593909  test eax, eax 
0059390b  jne 0x59391d 
0059390d  push 0x5e136c 
00593912  push 0x40c8e8 
00593917  call dword ptr [0x5ea460] __vbaNew2
0059391d  mov ebx, dword ptr [0x5e136c] 
00593923  xor eax, eax 
00593925  mov ax, word ptr [0x5e0088] 
0059392b  push 0x40c93c 
00593930  mov dword ptr [ebp - 0x114], ebx 
00593936  push eax 
00593937  call dword ptr [0x5ea2b8] __vbaStrI2
0059393d  mov edx, eax 
0059393f  lea ecx, [ebp - 0x6c] 
00593942  call dword ptr [0x5ea4e8] __vbaStrMove
00593948  push eax 
00593949  call dword ptr [0x5ea318] __vbaStrCat
0059394f  mov edx, eax 
00593951  lea ecx, [ebp - 0x70] 
00593954  call dword ptr [0x5ea4e8] __vbaStrMove
0059395a  push eax 
0059395b  push 0x4107c8 
00593960  call dword ptr [0x5ea318] __vbaStrCat
00593966  lea ecx, [ebp - 0x74] 
00593969  push ecx 
0059396a  lea edx, [ebp - 0x34] 
0059396d  mov dword ptr [ebp - 0x94], eax 
00593973  mov dword ptr [ebp - 0x9c], 8 
0059397d  mov ebx, dword ptr [ebx] 
0059397f  push edx 
00593980  call dword ptr [0x5ea450] __vbaI2Var
00593986  mov ecx, dword ptr [ebp - 0x9c] 
0059398c  mov edx, dword ptr [ebp - 0x98] 
00593992  mov dword ptr [ebp - 0x358], ebx 
00593998  mov ebx, dword ptr [ebp - 0x114] 
0059399e  push eax 
0059399f  sub esp, 0x10 
005939a2  mov eax, esp 
005939a4  mov dword ptr [eax], ecx 
005939a6  mov ecx, dword ptr [ebp - 0x94] 
005939ac  mov dword ptr [eax + 4], edx 
005939af  mov edx, dword ptr [ebp - 0x90] 
005939b5  mov dword ptr [eax + 8], ecx 
005939b8  mov dword ptr [eax + 0xc], edx 
005939bb  mov eax, dword ptr [ebp - 0x358] 
005939c1  push ebx 
005939c2  call dword ptr [eax + 0x34] 
005939c5  test eax, eax 
005939c7  jge 0x5939d8 
005939c9  push 0x34 
005939cb  push 0x40c8d8 
005939d0  push ebx 
005939d1  push eax 
005939d2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005939d8  mov ecx, dword ptr [esi] 
005939da  push 0x40c928 
005939df  push 0 
005939e1  push 4 
005939e3  push esi 
005939e4  call dword ptr [ecx + 0x36c] 
005939ea  push eax 
005939eb  lea edx, [ebp - 0x78] 
005939ee  push edx 
005939ef  call edi 
005939f1  push eax 
005939f2  lea eax, [ebp - 0xac] 
005939f8  push eax 
005939f9  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005939ff  add esp, 0x10 
00593a02  push eax 
00593a03  call dword ptr [0x5ea3d4] __vbaCastObjVar
00593a09  push eax 
00593a0a  lea ecx, [ebp - 0x7c] 
00593a0d  push ecx 
00593a0e  call edi 
00593a10  mov ebx, eax 
00593a12  mov eax, dword ptr [ebp - 0x74] 
00593a15  mov dword ptr [ebp - 0xd4], eax 
00593a1b  lea eax, [ebp - 0x80] 
00593a1e  push eax 
00593a1f  lea ecx, [ebp - 0xdc] 
00593a25  push ecx 
00593a26  lea eax, [ebp - 0xcc] 
00593a2c  push eax 
00593a2d  lea ecx, [ebp - 0xbc] 
00593a33  push ecx 
00593a34  mov dword ptr [ebp - 0x74], 0 
00593a3b  mov dword ptr [ebp - 0xdc], 9 
00593a45  mov dword ptr [ebp - 0xc4], 0x80020004 
00593a4f  mov dword ptr [ebp - 0xcc], 0xa 
00593a59  mov dword ptr [ebp - 0xb4], 0x10 
00593a63  mov dword ptr [ebp - 0xbc], 2 
00593a6d  mov edx, dword ptr [ebx] 
00593a6f  push ebx 
00593a70  call dword ptr [edx + 0x2c] 
00593a73  test eax, eax 
00593a75  jge 0x593a86 
00593a77  push 0x2c 
00593a79  push 0x40c928 
00593a7e  push ebx 
00593a7f  push eax 
00593a80  call dword ptr [0x5ea324] __vbaHresultCheckObj
00593a86  mov eax, dword ptr [ebp - 0x80] 
00593a89  push eax 
00593a8a  lea edx, [ebp - 0x68] 
00593a8d  push edx 
00593a8e  mov dword ptr [ebp - 0x80], 0 
00593a95  call dword ptr [0x5ea478] __vbaVarSetObj
00593a9b  lea eax, [ebp - 0x70] 
00593a9e  push eax 
00593a9f  lea ecx, [ebp - 0x6c] 
00593aa2  push ecx 
00593aa3  push 2 
00593aa5  call dword ptr [0x5ea484] __vbaFreeStrList
00593aab  add esp, 0xc 
00593aae  lea edx, [ebp - 0x7c] 
00593ab1  push edx 
00593ab2  lea eax, [ebp - 0x78] 
00593ab5  push eax 
00593ab6  push 2 
00593ab8  call dword ptr [0x5ea300] __vbaFreeObjList
00593abe  add esp, 0xc 
00593ac1  lea ecx, [ebp - 0xdc] 
00593ac7  push ecx 
00593ac8  lea edx, [ebp - 0xcc] 
00593ace  push edx 
00593acf  lea eax, [ebp - 0xbc] 
00593ad5  push eax 
00593ad6  lea ecx, [ebp - 0xac] 
00593adc  push ecx 
00593add  lea edx, [ebp - 0x9c] 
00593ae3  push edx 
00593ae4  push 5 
00593ae6  call dword ptr [0x5ea2f0] __vbaFreeVarList
00593aec  mov eax, dword ptr [0x5e136c] 
00593af1  add esp, 0x18 
00593af4  test eax, eax 
00593af6  jne 0x593b08 
00593af8  push 0x5e136c 
00593afd  push 0x40c8e8 
00593b02  call dword ptr [0x5ea460] __vbaNew2
00593b08  mov ebx, dword ptr [0x5e136c] 
00593b0e  xor eax, eax 
00593b10  mov ax, word ptr [0x5e0088] 
00593b16  push 0x40c93c 
00593b1b  mov dword ptr [ebp - 0x114], ebx 
00593b21  push eax 
00593b22  call dword ptr [0x5ea2b8] __vbaStrI2
00593b28  mov edx, eax 
00593b2a  lea ecx, [ebp - 0x6c] 
00593b2d  call dword ptr [0x5ea4e8] __vbaStrMove
00593b33  push eax 
00593b34  call dword ptr [0x5ea318] __vbaStrCat
00593b3a  mov edx, eax 
00593b3c  lea ecx, [ebp - 0x70] 
00593b3f  call dword ptr [0x5ea4e8] __vbaStrMove
00593b45  push eax 
00593b46  push 0x4105b4 
00593b4b  call dword ptr [0x5ea318] __vbaStrCat
00593b51  lea ecx, [ebp - 0x74] 
00593b54  push ecx 
00593b55  lea edx, [ebp - 0x34] 
00593b58  mov dword ptr [ebp - 0x94], eax 
00593b5e  mov dword ptr [ebp - 0x9c], 8 
00593b68  mov ebx, dword ptr [ebx] 
00593b6a  push edx 
00593b6b  call dword ptr [0x5ea450] __vbaI2Var
00593b71  mov ecx, dword ptr [ebp - 0x9c] 
00593b77  mov edx, dword ptr [ebp - 0x98] 
00593b7d  mov dword ptr [ebp - 0x35c], ebx 
00593b83  mov ebx, dword ptr [ebp - 0x114] 
00593b89  push eax 
00593b8a  sub esp, 0x10 
00593b8d  mov eax, esp 
00593b8f  mov dword ptr [eax], ecx 
00593b91  mov ecx, dword ptr [ebp - 0x94] 
00593b97  mov dword ptr [eax + 4], edx 
00593b9a  mov edx, dword ptr [ebp - 0x90] 
00593ba0  mov dword ptr [eax + 8], ecx 
00593ba3  mov dword ptr [eax + 0xc], edx 
00593ba6  mov eax, dword ptr [ebp - 0x35c] 
00593bac  push ebx 
00593bad  call dword ptr [eax + 0x34] 
00593bb0  test eax, eax 
00593bb2  jge 0x593bc3 
00593bb4  push 0x34 
00593bb6  push 0x40c8d8 
00593bbb  push ebx 
00593bbc  push eax 
00593bbd  call dword ptr [0x5ea324] __vbaHresultCheckObj
00593bc3  mov ecx, dword ptr [esi] 
00593bc5  push 0x40c928 
00593bca  push 0 
00593bcc  push 4 
00593bce  push esi 
00593bcf  call dword ptr [ecx + 0x36c] 
00593bd5  push eax 
00593bd6  lea edx, [ebp - 0x78] 
00593bd9  push edx 
00593bda  call edi 
00593bdc  push eax 
00593bdd  lea eax, [ebp - 0xac] 
00593be3  push eax 
00593be4  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00593bea  add esp, 0x10 
00593bed  push eax 
00593bee  call dword ptr [0x5ea3d4] __vbaCastObjVar
00593bf4  push eax 
00593bf5  lea ecx, [ebp - 0x7c] 
00593bf8  push ecx 
00593bf9  call edi 
00593bfb  mov ebx, eax 
00593bfd  mov eax, dword ptr [ebp - 0x74] 
00593c00  mov dword ptr [ebp - 0xd4], eax 
00593c06  lea eax, [ebp - 0x80] 
00593c09  push eax 
00593c0a  lea ecx, [ebp - 0xdc] 
00593c10  push ecx 
00593c11  lea eax, [ebp - 0xcc] 
00593c17  push eax 
00593c18  lea ecx, [ebp - 0xbc] 
00593c1e  push ecx 
00593c1f  mov dword ptr [ebp - 0x74], 0 
00593c26  mov dword ptr [ebp - 0xdc], 9 
00593c30  mov dword ptr [ebp - 0xc4], 0x80020004 
00593c3a  mov dword ptr [ebp - 0xcc], 0xa 
00593c44  mov dword ptr [ebp - 0xb4], 0x11 
00593c4e  mov dword ptr [ebp - 0xbc], 2 
00593c58  mov edx, dword ptr [ebx] 
00593c5a  push ebx 
00593c5b  call dword ptr [edx + 0x2c] 
00593c5e  test eax, eax 
00593c60  jge 0x593c71 
00593c62  push 0x2c 
00593c64  push 0x40c928 
00593c69  push ebx 
00593c6a  push eax 
00593c6b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00593c71  mov eax, dword ptr [ebp - 0x80] 
00593c74  push eax 
00593c75  lea edx, [ebp - 0x68] 
00593c78  push edx 
00593c79  mov dword ptr [ebp - 0x80], 0 
00593c80  call dword ptr [0x5ea478] __vbaVarSetObj
00593c86  lea eax, [ebp - 0x70] 
00593c89  push eax 
00593c8a  lea ecx, [ebp - 0x6c] 
00593c8d  push ecx 
00593c8e  push 2 
00593c90  call dword ptr [0x5ea484] __vbaFreeStrList
00593c96  add esp, 0xc 
00593c99  lea edx, [ebp - 0x7c] 
00593c9c  push edx 
00593c9d  lea eax, [ebp - 0x78] 
00593ca0  push eax 
00593ca1  push 2 
00593ca3  call dword ptr [0x5ea300] __vbaFreeObjList
00593ca9  add esp, 0xc 
00593cac  lea ecx, [ebp - 0xdc] 
00593cb2  push ecx 
00593cb3  lea edx, [ebp - 0xcc] 
00593cb9  push edx 
00593cba  lea eax, [ebp - 0xbc] 
00593cc0  push eax 
00593cc1  lea ecx, [ebp - 0xac] 
00593cc7  push ecx 
00593cc8  lea edx, [ebp - 0x9c] 
00593cce  push edx 
00593ccf  push 5 
00593cd1  call dword ptr [0x5ea2f0] __vbaFreeVarList
00593cd7  mov eax, dword ptr [0x5e136c] 
00593cdc  add esp, 0x18 
00593cdf  test eax, eax 
00593ce1  jne 0x593cf3 
00593ce3  push 0x5e136c 
00593ce8  push 0x40c8e8 
00593ced  call dword ptr [0x5ea460] __vbaNew2
00593cf3  mov ebx, dword ptr [0x5e136c] 
00593cf9  xor eax, eax 
00593cfb  mov ax, word ptr [0x5e0088] 
00593d01  push 0x40c93c 
00593d06  mov dword ptr [ebp - 0x114], ebx 
00593d0c  push eax 
00593d0d  call dword ptr [0x5ea2b8] __vbaStrI2
00593d13  mov edx, eax 
00593d15  lea ecx, [ebp - 0x6c] 
00593d18  call dword ptr [0x5ea4e8] __vbaStrMove
00593d1e  push eax 
00593d1f  call dword ptr [0x5ea318] __vbaStrCat
00593d25  mov edx, eax 
00593d27  lea ecx, [ebp - 0x70] 
00593d2a  call dword ptr [0x5ea4e8] __vbaStrMove
00593d30  push eax 
00593d31  push 0x4106dc 
00593d36  call dword ptr [0x5ea318] __vbaStrCat
00593d3c  lea ecx, [ebp - 0x74] 
00593d3f  push ecx 
00593d40  lea edx, [ebp - 0x34] 
00593d43  mov dword ptr [ebp - 0x94], eax 
00593d49  mov dword ptr [ebp - 0x9c], 8 
00593d53  mov ebx, dword ptr [ebx] 
00593d55  push edx 
00593d56  call dword ptr [0x5ea450] __vbaI2Var
00593d5c  mov ecx, dword ptr [ebp - 0x9c] 
00593d62  mov edx, dword ptr [ebp - 0x98] 
00593d68  mov dword ptr [ebp - 0x360], ebx 
00593d6e  mov ebx, dword ptr [ebp - 0x114] 
00593d74  push eax 
00593d75  sub esp, 0x10 
00593d78  mov eax, esp 
00593d7a  mov dword ptr [eax], ecx 
00593d7c  mov ecx, dword ptr [ebp - 0x94] 
00593d82  mov dword ptr [eax + 4], edx 
00593d85  mov edx, dword ptr [ebp - 0x90] 
00593d8b  mov dword ptr [eax + 8], ecx 
00593d8e  mov dword ptr [eax + 0xc], edx 
00593d91  mov eax, dword ptr [ebp - 0x360] 
00593d97  push ebx 
00593d98  call dword ptr [eax + 0x34] 
00593d9b  test eax, eax 
00593d9d  jge 0x593dae 
00593d9f  push 0x34 
00593da1  push 0x40c8d8 
00593da6  push ebx 
00593da7  push eax 
00593da8  call dword ptr [0x5ea324] __vbaHresultCheckObj
00593dae  mov ecx, dword ptr [esi] 
00593db0  push 0x40c928 
00593db5  push 0 
00593db7  push 4 
00593db9  push esi 
00593dba  call dword ptr [ecx + 0x36c] 
00593dc0  push eax 
00593dc1  lea edx, [ebp - 0x78] 
00593dc4  push edx 
00593dc5  call edi 
00593dc7  push eax 
00593dc8  lea eax, [ebp - 0xac] 
00593dce  push eax 
00593dcf  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00593dd5  add esp, 0x10 
00593dd8  push eax 
00593dd9  call dword ptr [0x5ea3d4] __vbaCastObjVar
00593ddf  push eax 
00593de0  lea ecx, [ebp - 0x7c] 
00593de3  push ecx 
00593de4  call edi 
00593de6  mov ebx, eax 
00593de8  mov eax, dword ptr [ebp - 0x74] 
00593deb  mov dword ptr [ebp - 0xd4], eax 
00593df1  lea eax, [ebp - 0x80] 
00593df4  push eax 
00593df5  lea ecx, [ebp - 0xdc] 
00593dfb  push ecx 
00593dfc  lea eax, [ebp - 0xcc] 
00593e02  push eax 
00593e03  lea ecx, [ebp - 0xbc] 
00593e09  push ecx 
00593e0a  mov dword ptr [ebp - 0x74], 0 
00593e11  mov dword ptr [ebp - 0xdc], 9 
00593e1b  mov dword ptr [ebp - 0xc4], 0x80020004 
00593e25  mov dword ptr [ebp - 0xcc], 0xa 
00593e2f  mov dword ptr [ebp - 0xb4], 0x12 
00593e39  mov dword ptr [ebp - 0xbc], 2 
00593e43  mov edx, dword ptr [ebx] 
00593e45  push ebx 
00593e46  call dword ptr [edx + 0x2c] 
00593e49  test eax, eax 
00593e4b  jge 0x593e5c 
00593e4d  push 0x2c 
00593e4f  push 0x40c928 
00593e54  push ebx 
00593e55  push eax 
00593e56  call dword ptr [0x5ea324] __vbaHresultCheckObj
00593e5c  mov eax, dword ptr [ebp - 0x80] 
00593e5f  push eax 
00593e60  lea edx, [ebp - 0x68] 
00593e63  push edx 
00593e64  mov dword ptr [ebp - 0x80], 0 
00593e6b  call dword ptr [0x5ea478] __vbaVarSetObj
00593e71  lea eax, [ebp - 0x70] 
00593e74  push eax 
00593e75  lea ecx, [ebp - 0x6c] 
00593e78  push ecx 
00593e79  push 2 
00593e7b  call dword ptr [0x5ea484] __vbaFreeStrList
00593e81  add esp, 0xc 
00593e84  lea edx, [ebp - 0x7c] 
00593e87  push edx 
00593e88  lea eax, [ebp - 0x78] 
00593e8b  push eax 
00593e8c  push 2 
00593e8e  call dword ptr [0x5ea300] __vbaFreeObjList
00593e94  add esp, 0xc 
00593e97  lea ecx, [ebp - 0xdc] 
00593e9d  push ecx 
00593e9e  lea edx, [ebp - 0xcc] 
00593ea4  push edx 
00593ea5  lea eax, [ebp - 0xbc] 
00593eab  push eax 
00593eac  lea ecx, [ebp - 0xac] 
00593eb2  push ecx 
00593eb3  lea edx, [ebp - 0x9c] 
00593eb9  push edx 
00593eba  push 5 
00593ebc  call dword ptr [0x5ea2f0] __vbaFreeVarList
00593ec2  mov eax, dword ptr [0x5e136c] 
00593ec7  add esp, 0x18 
00593eca  test eax, eax 
00593ecc  jne 0x593ede 
00593ece  push 0x5e136c 
00593ed3  push 0x40c8e8 
00593ed8  call dword ptr [0x5ea460] __vbaNew2
00593ede  mov ebx, dword ptr [0x5e136c] 
00593ee4  xor eax, eax 
00593ee6  mov ax, word ptr [0x5e0088] 
00593eec  push 0x40c93c 
00593ef1  mov dword ptr [ebp - 0x114], ebx 
00593ef7  push eax 
00593ef8  call dword ptr [0x5ea2b8] __vbaStrI2
00593efe  mov edx, eax 
00593f00  lea ecx, [ebp - 0x6c] 
00593f03  call dword ptr [0x5ea4e8] __vbaStrMove
00593f09  push eax 
00593f0a  call dword ptr [0x5ea318] __vbaStrCat
00593f10  mov edx, eax 
00593f12  lea ecx, [ebp - 0x70] 
00593f15  call dword ptr [0x5ea4e8] __vbaStrMove
00593f1b  push eax 
00593f1c  push 0x4107f0 
00593f21  call dword ptr [0x5ea318] __vbaStrCat
00593f27  lea ecx, [ebp - 0x74] 
00593f2a  push ecx 
00593f2b  lea edx, [ebp - 0x34] 
00593f2e  mov dword ptr [ebp - 0x94], eax 
00593f34  mov dword ptr [ebp - 0x9c], 8 
00593f3e  mov ebx, dword ptr [ebx] 
00593f40  push edx 
00593f41  call dword ptr [0x5ea450] __vbaI2Var
00593f47  mov ecx, dword ptr [ebp - 0x9c] 
00593f4d  mov edx, dword ptr [ebp - 0x98] 
00593f53  mov dword ptr [ebp - 0x364], ebx 
00593f59  mov ebx, dword ptr [ebp - 0x114] 
00593f5f  push eax 
00593f60  sub esp, 0x10 
00593f63  mov eax, esp 
00593f65  mov dword ptr [eax], ecx 
00593f67  mov ecx, dword ptr [ebp - 0x94] 
00593f6d  mov dword ptr [eax + 4], edx 
00593f70  mov edx, dword ptr [ebp - 0x90] 
00593f76  mov dword ptr [eax + 8], ecx 
00593f79  mov dword ptr [eax + 0xc], edx 
00593f7c  mov eax, dword ptr [ebp - 0x364] 
00593f82  push ebx 
00593f83  call dword ptr [eax + 0x34] 
00593f86  test eax, eax 
00593f88  jge 0x593f99 
00593f8a  push 0x34 
00593f8c  push 0x40c8d8 
00593f91  push ebx 
00593f92  push eax 
00593f93  call dword ptr [0x5ea324] __vbaHresultCheckObj
00593f99  mov ecx, dword ptr [esi] 
00593f9b  push 0x40c928 
00593fa0  push 0 
00593fa2  push 4 
00593fa4  push esi 
00593fa5  call dword ptr [ecx + 0x36c] 
00593fab  push eax 
00593fac  lea edx, [ebp - 0x78] 
00593faf  push edx 
00593fb0  call edi 
00593fb2  push eax 
00593fb3  lea eax, [ebp - 0xac] 
00593fb9  push eax 
00593fba  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00593fc0  add esp, 0x10 
00593fc3  push eax 
00593fc4  call dword ptr [0x5ea3d4] __vbaCastObjVar
00593fca  push eax 
00593fcb  lea ecx, [ebp - 0x7c] 
00593fce  push ecx 
00593fcf  call edi 
00593fd1  mov ebx, eax 
00593fd3  mov eax, dword ptr [ebp - 0x74] 
00593fd6  mov dword ptr [ebp - 0xd4], eax 
00593fdc  lea eax, [ebp - 0x80] 
00593fdf  push eax 
00593fe0  lea ecx, [ebp - 0xdc] 
00593fe6  push ecx 
00593fe7  lea eax, [ebp - 0xcc] 
00593fed  push eax 
00593fee  lea ecx, [ebp - 0xbc] 
00593ff4  push ecx 
00593ff5  mov dword ptr [ebp - 0x74], 0 
00593ffc  mov dword ptr [ebp - 0xdc], 9 
00594006  mov dword ptr [ebp - 0xc4], 0x80020004 
00594010  mov dword ptr [ebp - 0xcc], 0xa 
0059401a  mov dword ptr [ebp - 0xb4], 0x13 
00594024  mov dword ptr [ebp - 0xbc], 2 
0059402e  mov edx, dword ptr [ebx] 
00594030  push ebx 
00594031  call dword ptr [edx + 0x2c] 
00594034  test eax, eax 
00594036  jge 0x594047 
00594038  push 0x2c 
0059403a  push 0x40c928 
0059403f  push ebx 
00594040  push eax 
00594041  call dword ptr [0x5ea324] __vbaHresultCheckObj
00594047  mov eax, dword ptr [ebp - 0x80] 
0059404a  push eax 
0059404b  lea edx, [ebp - 0x68] 
0059404e  push edx 
0059404f  mov dword ptr [ebp - 0x80], 0 
00594056  call dword ptr [0x5ea478] __vbaVarSetObj
0059405c  lea eax, [ebp - 0x70] 
0059405f  push eax 
00594060  lea ecx, [ebp - 0x6c] 
00594063  push ecx 
00594064  push 2 
00594066  call dword ptr [0x5ea484] __vbaFreeStrList
0059406c  add esp, 0xc 
0059406f  lea edx, [ebp - 0x7c] 
00594072  push edx 
00594073  lea eax, [ebp - 0x78] 
00594076  push eax 
00594077  push 2 
00594079  call dword ptr [0x5ea300] __vbaFreeObjList
0059407f  add esp, 0xc 
00594082  lea ecx, [ebp - 0xdc] 
00594088  push ecx 
00594089  lea edx, [ebp - 0xcc] 
0059408f  push edx 
00594090  lea eax, [ebp - 0xbc] 
00594096  push eax 
00594097  lea ecx, [ebp - 0xac] 
0059409d  push ecx 
0059409e  lea edx, [ebp - 0x9c] 
005940a4  push edx 
005940a5  push 5 
005940a7  call dword ptr [0x5ea2f0] __vbaFreeVarList
005940ad  mov eax, dword ptr [0x5e136c] 
005940b2  add esp, 0x18 
005940b5  test eax, eax 
005940b7  jne 0x5940c9 
005940b9  push 0x5e136c 
005940be  push 0x40c8e8 
005940c3  call dword ptr [0x5ea460] __vbaNew2
005940c9  mov ebx, dword ptr [0x5e136c] 
005940cf  xor eax, eax 
005940d1  mov ax, word ptr [0x5e0088] 
005940d7  push 0x40c93c 
005940dc  mov dword ptr [ebp - 0x114], ebx 
005940e2  push eax 
005940e3  call dword ptr [0x5ea2b8] __vbaStrI2
005940e9  mov edx, eax 
005940eb  lea ecx, [ebp - 0x6c] 
005940ee  call dword ptr [0x5ea4e8] __vbaStrMove
005940f4  push eax 
005940f5  call dword ptr [0x5ea318] __vbaStrCat
005940fb  mov edx, eax 
005940fd  lea ecx, [ebp - 0x70] 
00594100  call dword ptr [0x5ea4e8] __vbaStrMove
00594106  push eax 
00594107  push 0x41080c 
0059410c  call dword ptr [0x5ea318] __vbaStrCat
00594112  lea ecx, [ebp - 0x74] 
00594115  push ecx 
00594116  lea edx, [ebp - 0x34] 
00594119  mov dword ptr [ebp - 0x94], eax 
0059411f  mov dword ptr [ebp - 0x9c], 8 
00594129  mov ebx, dword ptr [ebx] 
0059412b  push edx 
0059412c  call dword ptr [0x5ea450] __vbaI2Var
00594132  mov ecx, dword ptr [ebp - 0x9c] 
00594138  mov edx, dword ptr [ebp - 0x98] 
0059413e  mov dword ptr [ebp - 0x368], ebx 
00594144  mov ebx, dword ptr [ebp - 0x114] 
0059414a  push eax 
0059414b  sub esp, 0x10 
0059414e  mov eax, esp 
00594150  mov dword ptr [eax], ecx 
00594152  mov ecx, dword ptr [ebp - 0x94] 
00594158  mov dword ptr [eax + 4], edx 
0059415b  mov edx, dword ptr [ebp - 0x90] 
00594161  mov dword ptr [eax + 8], ecx 
00594164  mov dword ptr [eax + 0xc], edx 
00594167  mov eax, dword ptr [ebp - 0x368] 
0059416d  push ebx 
0059416e  call dword ptr [eax + 0x34] 
00594171  test eax, eax 
00594173  jge 0x594184 
00594175  push 0x34 
00594177  push 0x40c8d8 
0059417c  push ebx 
0059417d  push eax 
0059417e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00594184  mov ecx, dword ptr [esi] 
00594186  push 0x40c928 
0059418b  push 0 
0059418d  push 4 
0059418f  push esi 
00594190  call dword ptr [ecx + 0x36c] 
00594196  push eax 
00594197  lea edx, [ebp - 0x78] 
0059419a  push edx 
0059419b  call edi 
0059419d  push eax 
0059419e  lea eax, [ebp - 0xac] 
005941a4  push eax 
005941a5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005941ab  add esp, 0x10 
005941ae  push eax 
005941af  call dword ptr [0x5ea3d4] __vbaCastObjVar
005941b5  push eax 
005941b6  lea ecx, [ebp - 0x7c] 
005941b9  push ecx 
005941ba  call edi 
005941bc  mov ebx, eax 
005941be  mov eax, dword ptr [ebp - 0x74] 
005941c1  mov dword ptr [ebp - 0xd4], eax 
005941c7  lea eax, [ebp - 0x80] 
005941ca  push eax 
005941cb  lea ecx, [ebp - 0xdc] 
005941d1  push ecx 
005941d2  lea eax, [ebp - 0xcc] 
005941d8  push eax 
005941d9  lea ecx, [ebp - 0xbc] 
005941df  push ecx 
005941e0  mov dword ptr [ebp - 0x74], 0 
005941e7  mov dword ptr [ebp - 0xdc], 9 
005941f1  mov dword ptr [ebp - 0xc4], 0x80020004 
005941fb  mov dword ptr [ebp - 0xcc], 0xa 
00594205  mov dword ptr [ebp - 0xb4], 0x14 
0059420f  mov dword ptr [ebp - 0xbc], 2 
00594219  mov edx, dword ptr [ebx] 
0059421b  push ebx 
0059421c  call dword ptr [edx + 0x2c] 
0059421f  test eax, eax 
00594221  jge 0x594232 
00594223  push 0x2c 
00594225  push 0x40c928 
0059422a  push ebx 
0059422b  push eax 
0059422c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00594232  mov eax, dword ptr [ebp - 0x80] 
00594235  push eax 
00594236  lea edx, [ebp - 0x68] 
00594239  push edx 
0059423a  mov dword ptr [ebp - 0x80], 0 
00594241  call dword ptr [0x5ea478] __vbaVarSetObj
00594247  lea eax, [ebp - 0x70] 
0059424a  push eax 
0059424b  lea ecx, [ebp - 0x6c] 
0059424e  push ecx 
0059424f  push 2 
00594251  call dword ptr [0x5ea484] __vbaFreeStrList
00594257  add esp, 0xc 
0059425a  lea edx, [ebp - 0x7c] 
0059425d  push edx 
0059425e  lea eax, [ebp - 0x78] 
00594261  push eax 
00594262  push 2 
00594264  call dword ptr [0x5ea300] __vbaFreeObjList
0059426a  add esp, 0xc 
0059426d  lea ecx, [ebp - 0xdc] 
00594273  push ecx 
00594274  lea edx, [ebp - 0xcc] 
0059427a  push edx 
0059427b  lea eax, [ebp - 0xbc] 
00594281  push eax 
00594282  lea ecx, [ebp - 0xac] 
00594288  push ecx 
00594289  lea edx, [ebp - 0x9c] 
0059428f  push edx 
00594290  push 5 
00594292  call dword ptr [0x5ea2f0] __vbaFreeVarList
00594298  mov eax, dword ptr [0x5e136c] 
0059429d  add esp, 0x18 
005942a0  test eax, eax 
005942a2  jne 0x5942b4 
005942a4  push 0x5e136c 
005942a9  push 0x40c8e8 
005942ae  call dword ptr [0x5ea460] __vbaNew2
005942b4  mov ebx, dword ptr [0x5e136c] 
005942ba  xor eax, eax 
005942bc  mov ax, word ptr [0x5e0088] 
005942c2  push 0x40c93c 
005942c7  mov dword ptr [ebp - 0x114], ebx 
005942cd  push eax 
005942ce  call dword ptr [0x5ea2b8] __vbaStrI2
005942d4  mov edx, eax 
005942d6  lea ecx, [ebp - 0x6c] 
005942d9  call dword ptr [0x5ea4e8] __vbaStrMove
005942df  push eax 
005942e0  call dword ptr [0x5ea318] __vbaStrCat
005942e6  mov edx, eax 
005942e8  lea ecx, [ebp - 0x70] 
005942eb  call dword ptr [0x5ea4e8] __vbaStrMove
005942f1  push eax 
005942f2  push 0x410628 
005942f7  call dword ptr [0x5ea318] __vbaStrCat
005942fd  lea ecx, [ebp - 0x74] 
00594300  push ecx 
00594301  lea edx, [ebp - 0x34] 
00594304  mov dword ptr [ebp - 0x94], eax 
0059430a  mov dword ptr [ebp - 0x9c], 8 
00594314  mov ebx, dword ptr [ebx] 
00594316  push edx 
00594317  call dword ptr [0x5ea450] __vbaI2Var
0059431d  mov ecx, dword ptr [ebp - 0x9c] 
00594323  mov edx, dword ptr [ebp - 0x98] 
00594329  mov dword ptr [ebp - 0x36c], ebx 
0059432f  mov ebx, dword ptr [ebp - 0x114] 
00594335  push eax 
00594336  sub esp, 0x10 
00594339  mov eax, esp 
0059433b  mov dword ptr [eax], ecx 
0059433d  mov ecx, dword ptr [ebp - 0x94] 
00594343  mov dword ptr [eax + 4], edx 
00594346  mov edx, dword ptr [ebp - 0x90] 
0059434c  mov dword ptr [eax + 8], ecx 
0059434f  mov dword ptr [eax + 0xc], edx 
00594352  mov eax, dword ptr [ebp - 0x36c] 
00594358  push ebx 
00594359  call dword ptr [eax + 0x34] 
0059435c  test eax, eax 
0059435e  jge 0x59436f 
00594360  push 0x34 
00594362  push 0x40c8d8 
00594367  push ebx 
00594368  push eax 
00594369  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059436f  mov ecx, dword ptr [esi] 
00594371  push 0x40c928 
00594376  push 0 
00594378  push 4 
0059437a  push esi 
0059437b  call dword ptr [ecx + 0x36c] 
00594381  push eax 
00594382  lea edx, [ebp - 0x78] 
00594385  push edx 
00594386  call edi 
00594388  push eax 
00594389  lea eax, [ebp - 0xac] 
0059438f  push eax 
00594390  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00594396  add esp, 0x10 
00594399  push eax 
0059439a  call dword ptr [0x5ea3d4] __vbaCastObjVar
005943a0  push eax 
005943a1  lea ecx, [ebp - 0x7c] 
005943a4  push ecx 
005943a5  call edi 
005943a7  mov ebx, eax 
005943a9  mov eax, dword ptr [ebp - 0x74] 
005943ac  mov dword ptr [ebp - 0xd4], eax 
005943b2  lea eax, [ebp - 0x80] 
005943b5  push eax 
005943b6  lea ecx, [ebp - 0xdc] 
005943bc  push ecx 
005943bd  lea eax, [ebp - 0xcc] 
005943c3  push eax 
005943c4  lea ecx, [ebp - 0xbc] 
005943ca  push ecx 
005943cb  mov dword ptr [ebp - 0x74], 0 
005943d2  mov dword ptr [ebp - 0xdc], 9 
005943dc  mov dword ptr [ebp - 0xc4], 0x80020004 
005943e6  mov dword ptr [ebp - 0xcc], 0xa 
005943f0  mov dword ptr [ebp - 0xb4], 0x15 
005943fa  mov dword ptr [ebp - 0xbc], 2 
00594404  mov edx, dword ptr [ebx] 
00594406  push ebx 
00594407  call dword ptr [edx + 0x2c] 
0059440a  test eax, eax 
0059440c  jge 0x59441d 
0059440e  push 0x2c 
00594410  push 0x40c928 
00594415  push ebx 
00594416  push eax 
00594417  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059441d  mov eax, dword ptr [ebp - 0x80] 
00594420  push eax 
00594421  lea edx, [ebp - 0x68] 
00594424  push edx 
00594425  mov dword ptr [ebp - 0x80], 0 
0059442c  call dword ptr [0x5ea478] __vbaVarSetObj
00594432  lea eax, [ebp - 0x70] 
00594435  push eax 
00594436  lea ecx, [ebp - 0x6c] 
00594439  push ecx 
0059443a  push 2 
0059443c  call dword ptr [0x5ea484] __vbaFreeStrList
00594442  add esp, 0xc 
00594445  lea edx, [ebp - 0x7c] 
00594448  push edx 
00594449  lea eax, [ebp - 0x78] 
0059444c  push eax 
0059444d  push 2 
0059444f  call dword ptr [0x5ea300] __vbaFreeObjList
00594455  add esp, 0xc 
00594458  lea ecx, [ebp - 0xdc] 
0059445e  push ecx 
0059445f  lea edx, [ebp - 0xcc] 
00594465  push edx 
00594466  lea eax, [ebp - 0xbc] 
0059446c  push eax 
0059446d  lea ecx, [ebp - 0xac] 
00594473  push ecx 
00594474  lea edx, [ebp - 0x9c] 
0059447a  push edx 
0059447b  push 5 
0059447d  call dword ptr [0x5ea2f0] __vbaFreeVarList
00594483  mov eax, dword ptr [0x5e136c] 
00594488  add esp, 0x18 
0059448b  test eax, eax 
0059448d  jne 0x59449f 
0059448f  push 0x5e136c 
00594494  push 0x40c8e8 
00594499  call dword ptr [0x5ea460] __vbaNew2
0059449f  mov ebx, dword ptr [0x5e136c] 
005944a5  xor eax, eax 
005944a7  mov ax, word ptr [0x5e0088] 
005944ad  push 0x40c93c 
005944b2  mov dword ptr [ebp - 0x114], ebx 
005944b8  push eax 
005944b9  call dword ptr [0x5ea2b8] __vbaStrI2
005944bf  mov edx, eax 
005944c1  lea ecx, [ebp - 0x6c] 
005944c4  call dword ptr [0x5ea4e8] __vbaStrMove
005944ca  push eax 
005944cb  call dword ptr [0x5ea318] __vbaStrCat
005944d1  mov edx, eax 
005944d3  lea ecx, [ebp - 0x70] 
005944d6  call dword ptr [0x5ea4e8] __vbaStrMove
005944dc  push eax 
005944dd  push 0x410770 
005944e2  call dword ptr [0x5ea318] __vbaStrCat
005944e8  lea ecx, [ebp - 0x74] 
005944eb  push ecx 
005944ec  lea edx, [ebp - 0x34] 
005944ef  mov dword ptr [ebp - 0x94], eax 
005944f5  mov dword ptr [ebp - 0x9c], 8 
005944ff  mov ebx, dword ptr [ebx] 
00594501  push edx 
00594502  call dword ptr [0x5ea450] __vbaI2Var
00594508  mov ecx, dword ptr [ebp - 0x9c] 
0059450e  mov edx, dword ptr [ebp - 0x98] 
00594514  mov dword ptr [ebp - 0x370], ebx 
0059451a  mov ebx, dword ptr [ebp - 0x114] 
00594520  push eax 
00594521  sub esp, 0x10 
00594524  mov eax, esp 
00594526  mov dword ptr [eax], ecx 
00594528  mov ecx, dword ptr [ebp - 0x94] 
0059452e  mov dword ptr [eax + 4], edx 
00594531  mov edx, dword ptr [ebp - 0x90] 
00594537  mov dword ptr [eax + 8], ecx 
0059453a  mov dword ptr [eax + 0xc], edx 
0059453d  mov eax, dword ptr [ebp - 0x370] 
00594543  push ebx 
00594544  call dword ptr [eax + 0x34] 
00594547  test eax, eax 
00594549  jge 0x59455a 
0059454b  push 0x34 
0059454d  push 0x40c8d8 
00594552  push ebx 
00594553  push eax 
00594554  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059455a  mov ecx, dword ptr [esi] 
0059455c  push 0x40c928 
00594561  push 0 
00594563  push 4 
00594565  push esi 
00594566  call dword ptr [ecx + 0x36c] 
0059456c  push eax 
0059456d  lea edx, [ebp - 0x78] 
00594570  push edx 
00594571  call edi 
00594573  push eax 
00594574  lea eax, [ebp - 0xac] 
0059457a  push eax 
0059457b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00594581  add esp, 0x10 
00594584  push eax 
00594585  call dword ptr [0x5ea3d4] __vbaCastObjVar
0059458b  push eax 
0059458c  lea ecx, [ebp - 0x7c] 
0059458f  push ecx 
00594590  call edi 
00594592  mov ebx, eax 
00594594  mov eax, dword ptr [ebp - 0x74] 
00594597  mov dword ptr [ebp - 0xd4], eax 
0059459d  lea eax, [ebp - 0x80] 
005945a0  push eax 
005945a1  lea ecx, [ebp - 0xdc] 
005945a7  push ecx 
005945a8  lea eax, [ebp - 0xcc] 
005945ae  push eax 
005945af  lea ecx, [ebp - 0xbc] 
005945b5  push ecx 
005945b6  mov dword ptr [ebp - 0x74], 0 
005945bd  mov dword ptr [ebp - 0xdc], 9 
005945c7  mov dword ptr [ebp - 0xc4], 0x80020004 
005945d1  mov dword ptr [ebp - 0xcc], 0xa 
005945db  mov dword ptr [ebp - 0xb4], 0x16 
005945e5  mov dword ptr [ebp - 0xbc], 2 
005945ef  mov edx, dword ptr [ebx] 
005945f1  push ebx 
005945f2  call dword ptr [edx + 0x2c] 
005945f5  test eax, eax 
005945f7  jge 0x594608 
005945f9  push 0x2c 
005945fb  push 0x40c928 
00594600  push ebx 
00594601  push eax 
00594602  call dword ptr [0x5ea324] __vbaHresultCheckObj
00594608  mov eax, dword ptr [ebp - 0x80] 
0059460b  push eax 
0059460c  lea edx, [ebp - 0x68] 
0059460f  push edx 
00594610  mov dword ptr [ebp - 0x80], 0 
00594617  call dword ptr [0x5ea478] __vbaVarSetObj
0059461d  lea eax, [ebp - 0x70] 
00594620  push eax 
00594621  lea ecx, [ebp - 0x6c] 
00594624  push ecx 
00594625  push 2 
00594627  call dword ptr [0x5ea484] __vbaFreeStrList
0059462d  add esp, 0xc 
00594630  lea edx, [ebp - 0x7c] 
00594633  push edx 
00594634  lea eax, [ebp - 0x78] 
00594637  push eax 
00594638  push 2 
0059463a  call dword ptr [0x5ea300] __vbaFreeObjList
00594640  add esp, 0xc 
00594643  lea ecx, [ebp - 0xdc] 
00594649  push ecx 
0059464a  lea edx, [ebp - 0xcc] 
00594650  push edx 
00594651  lea eax, [ebp - 0xbc] 
00594657  push eax 
00594658  lea ecx, [ebp - 0xac] 
0059465e  push ecx 
0059465f  lea edx, [ebp - 0x9c] 
00594665  push edx 
00594666  push 5 
00594668  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059466e  mov eax, dword ptr [0x5e136c] 
00594673  add esp, 0x18 
00594676  test eax, eax 
00594678  jne 0x59468a 
0059467a  push 0x5e136c 
0059467f  push 0x40c8e8 
00594684  call dword ptr [0x5ea460] __vbaNew2
0059468a  mov ebx, dword ptr [0x5e136c] 
00594690  xor eax, eax 
00594692  mov ax, word ptr [0x5e0088] 
00594698  push 0x40c93c 
0059469d  mov dword ptr [ebp - 0x114], ebx 
005946a3  push eax 
005946a4  call dword ptr [0x5ea2b8] __vbaStrI2
005946aa  mov edx, eax 
005946ac  lea ecx, [ebp - 0x6c] 
005946af  call dword ptr [0x5ea4e8] __vbaStrMove
005946b5  push eax 
005946b6  call dword ptr [0x5ea318] __vbaStrCat
005946bc  mov edx, eax 
005946be  lea ecx, [ebp - 0x70] 
005946c1  call dword ptr [0x5ea4e8] __vbaStrMove
005946c7  push eax 
005946c8  push 0x410824 
005946cd  call dword ptr [0x5ea318] __vbaStrCat
005946d3  lea ecx, [ebp - 0x74] 
005946d6  push ecx 
005946d7  lea edx, [ebp - 0x34] 
005946da  mov dword ptr [ebp - 0x94], eax 
005946e0  mov dword ptr [ebp - 0x9c], 8 
005946ea  mov ebx, dword ptr [ebx] 
005946ec  push edx 
005946ed  call dword ptr [0x5ea450] __vbaI2Var
005946f3  mov ecx, dword ptr [ebp - 0x9c] 
005946f9  mov edx, dword ptr [ebp - 0x98] 
005946ff  mov dword ptr [ebp - 0x374], ebx 
00594705  mov ebx, dword ptr [ebp - 0x114] 
0059470b  push eax 
0059470c  sub esp, 0x10 
0059470f  mov eax, esp 
00594711  mov dword ptr [eax], ecx 
00594713  mov ecx, dword ptr [ebp - 0x94] 
00594719  mov dword ptr [eax + 4], edx 
0059471c  mov edx, dword ptr [ebp - 0x90] 
00594722  mov dword ptr [eax + 8], ecx 
00594725  mov dword ptr [eax + 0xc], edx 
00594728  mov eax, dword ptr [ebp - 0x374] 
0059472e  push ebx 
0059472f  call dword ptr [eax + 0x34] 
00594732  test eax, eax 
00594734  jge 0x594745 
00594736  push 0x34 
00594738  push 0x40c8d8 
0059473d  push ebx 
0059473e  push eax 
0059473f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00594745  mov ecx, dword ptr [esi] 
00594747  push 0x40c928 
0059474c  push 0 
0059474e  push 4 
00594750  push esi 
00594751  call dword ptr [ecx + 0x36c] 
00594757  push eax 
00594758  lea edx, [ebp - 0x78] 
0059475b  push edx 
0059475c  call edi 
0059475e  push eax 
0059475f  lea eax, [ebp - 0xac] 
00594765  push eax 
00594766  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0059476c  add esp, 0x10 
0059476f  push eax 
00594770  call dword ptr [0x5ea3d4] __vbaCastObjVar
00594776  push eax 
00594777  lea ecx, [ebp - 0x7c] 
0059477a  push ecx 
0059477b  call edi 
0059477d  mov ebx, eax 
0059477f  mov eax, dword ptr [ebp - 0x74] 
00594782  mov dword ptr [ebp - 0xd4], eax 
00594788  lea eax, [ebp - 0x80] 
0059478b  push eax 
0059478c  lea ecx, [ebp - 0xdc] 
00594792  push ecx 
00594793  lea eax, [ebp - 0xcc] 
00594799  push eax 
0059479a  lea ecx, [ebp - 0xbc] 
005947a0  push ecx 
005947a1  mov dword ptr [ebp - 0x74], 0 
005947a8  mov dword ptr [ebp - 0xdc], 9 
005947b2  mov dword ptr [ebp - 0xc4], 0x80020004 
005947bc  mov dword ptr [ebp - 0xcc], 0xa 
005947c6  mov dword ptr [ebp - 0xb4], 0x17 
005947d0  mov dword ptr [ebp - 0xbc], 2 
005947da  mov edx, dword ptr [ebx] 
005947dc  push ebx 
005947dd  call dword ptr [edx + 0x2c] 
005947e0  test eax, eax 
005947e2  jge 0x5947f3 
005947e4  push 0x2c 
005947e6  push 0x40c928 
005947eb  push ebx 
005947ec  push eax 
005947ed  call dword ptr [0x5ea324] __vbaHresultCheckObj
005947f3  mov eax, dword ptr [ebp - 0x80] 
005947f6  push eax 
005947f7  lea edx, [ebp - 0x68] 
005947fa  push edx 
005947fb  mov dword ptr [ebp - 0x80], 0 
00594802  call dword ptr [0x5ea478] __vbaVarSetObj
00594808  lea eax, [ebp - 0x70] 
0059480b  push eax 
0059480c  lea ecx, [ebp - 0x6c] 
0059480f  push ecx 
00594810  push 2 
00594812  call dword ptr [0x5ea484] __vbaFreeStrList
00594818  add esp, 0xc 
0059481b  lea edx, [ebp - 0x7c] 
0059481e  push edx 
0059481f  lea eax, [ebp - 0x78] 
00594822  push eax 
00594823  push 2 
00594825  call dword ptr [0x5ea300] __vbaFreeObjList
0059482b  add esp, 0xc 
0059482e  lea ecx, [ebp - 0xdc] 
00594834  push ecx 
00594835  lea edx, [ebp - 0xcc] 
0059483b  push edx 
0059483c  lea eax, [ebp - 0xbc] 
00594842  push eax 
00594843  lea ecx, [ebp - 0xac] 
00594849  push ecx 
0059484a  lea edx, [ebp - 0x9c] 
00594850  push edx 
00594851  push 5 
00594853  call dword ptr [0x5ea2f0] __vbaFreeVarList
00594859  mov eax, dword ptr [0x5e136c] 
0059485e  add esp, 0x18 
00594861  test eax, eax 
00594863  jne 0x594875 
00594865  push 0x5e136c 
0059486a  push 0x40c8e8 
0059486f  call dword ptr [0x5ea460] __vbaNew2
00594875  mov ebx, dword ptr [0x5e136c] 
0059487b  xor eax, eax 
0059487d  mov ax, word ptr [0x5e0088] 
00594883  push 0x40c93c 
00594888  mov dword ptr [ebp - 0x114], ebx 
0059488e  push eax 
0059488f  call dword ptr [0x5ea2b8] __vbaStrI2
00594895  mov edx, eax 
00594897  lea ecx, [ebp - 0x6c] 
0059489a  call dword ptr [0x5ea4e8] __vbaStrMove
005948a0  push eax 
005948a1  call dword ptr [0x5ea318] __vbaStrCat
005948a7  mov edx, eax 
005948a9  lea ecx, [ebp - 0x70] 
005948ac  call dword ptr [0x5ea4e8] __vbaStrMove
005948b2  push eax 
005948b3  push 0x410844 
005948b8  call dword ptr [0x5ea318] __vbaStrCat
005948be  lea ecx, [ebp - 0x74] 
005948c1  push ecx 
005948c2  lea edx, [ebp - 0x34] 
005948c5  mov dword ptr [ebp - 0x94], eax 
005948cb  mov dword ptr [ebp - 0x9c], 8 
005948d5  mov ebx, dword ptr [ebx] 
005948d7  push edx 
005948d8  call dword ptr [0x5ea450] __vbaI2Var
005948de  mov ecx, dword ptr [ebp - 0x9c] 
005948e4  mov edx, dword ptr [ebp - 0x98] 
005948ea  mov dword ptr [ebp - 0x378], ebx 
005948f0  mov ebx, dword ptr [ebp - 0x114] 
005948f6  push eax 
005948f7  sub esp, 0x10 
005948fa  mov eax, esp 
005948fc  mov dword ptr [eax], ecx 
005948fe  mov ecx, dword ptr [ebp - 0x94] 
00594904  mov dword ptr [eax + 4], edx 
00594907  mov edx, dword ptr [ebp - 0x90] 
0059490d  mov dword ptr [eax + 8], ecx 
00594910  mov dword ptr [eax + 0xc], edx 
00594913  mov eax, dword ptr [ebp - 0x378] 
00594919  push ebx 
0059491a  call dword ptr [eax + 0x34] 
0059491d  test eax, eax 
0059491f  jge 0x594930 
00594921  push 0x34 
00594923  push 0x40c8d8 
00594928  push ebx 
00594929  push eax 
0059492a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00594930  mov ecx, dword ptr [esi] 
00594932  push 0x40c928 
00594937  push 0 
00594939  push 4 
0059493b  push esi 
0059493c  call dword ptr [ecx + 0x36c] 
00594942  push eax 
00594943  lea edx, [ebp - 0x78] 
00594946  push edx 
00594947  call edi 
00594949  push eax 
0059494a  lea eax, [ebp - 0xac] 
00594950  push eax 
00594951  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00594957  add esp, 0x10 
0059495a  push eax 
0059495b  call dword ptr [0x5ea3d4] __vbaCastObjVar
00594961  push eax 
00594962  lea ecx, [ebp - 0x7c] 
00594965  push ecx 
00594966  call edi 
00594968  mov ebx, eax 
0059496a  mov eax, dword ptr [ebp - 0x74] 
0059496d  mov dword ptr [ebp - 0xd4], eax 
00594973  lea eax, [ebp - 0x80] 
00594976  push eax 
00594977  lea ecx, [ebp - 0xdc] 
0059497d  push ecx 
0059497e  lea eax, [ebp - 0xcc] 
00594984  push eax 
00594985  lea ecx, [ebp - 0xbc] 
0059498b  push ecx 
0059498c  mov dword ptr [ebp - 0x74], 0 
00594993  mov dword ptr [ebp - 0xdc], 9 
0059499d  mov dword ptr [ebp - 0xc4], 0x80020004 
005949a7  mov dword ptr [ebp - 0xcc], 0xa 
005949b1  mov dword ptr [ebp - 0xb4], 0x18 
005949bb  mov dword ptr [ebp - 0xbc], 2 
005949c5  mov edx, dword ptr [ebx] 
005949c7  push ebx 
005949c8  call dword ptr [edx + 0x2c] 
005949cb  test eax, eax 
005949cd  jge 0x5949de 
005949cf  push 0x2c 
005949d1  push 0x40c928 
005949d6  push ebx 
005949d7  push eax 
005949d8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005949de  mov eax, dword ptr [ebp - 0x80] 
005949e1  push eax 
005949e2  lea edx, [ebp - 0x68] 
005949e5  push edx 
005949e6  mov dword ptr [ebp - 0x80], 0 
005949ed  call dword ptr [0x5ea478] __vbaVarSetObj
005949f3  lea eax, [ebp - 0x70] 
005949f6  push eax 
005949f7  lea ecx, [ebp - 0x6c] 
005949fa  push ecx 
005949fb  mov ebx, 2 
00594a00  push ebx 
00594a01  call dword ptr [0x5ea484] __vbaFreeStrList
00594a07  add esp, 0xc 
00594a0a  lea edx, [ebp - 0x7c] 
00594a0d  push edx 
00594a0e  lea eax, [ebp - 0x78] 
00594a11  push eax 
00594a12  push ebx 
00594a13  call dword ptr [0x5ea300] __vbaFreeObjList
00594a19  add esp, 0xc 
00594a1c  lea ecx, [ebp - 0xdc] 
00594a22  push ecx 
00594a23  lea edx, [ebp - 0xcc] 
00594a29  push edx 
00594a2a  lea eax, [ebp - 0xbc] 
00594a30  push eax 
00594a31  lea ecx, [ebp - 0xac] 
00594a37  push ecx 
00594a38  lea edx, [ebp - 0x9c] 
00594a3e  push edx 
00594a3f  push 5 
00594a41  call dword ptr [0x5ea2f0] __vbaFreeVarList
00594a47  add esp, 0x18 
00594a4a  lea eax, [ebp - 0xec] 
00594a50  push eax 
00594a51  lea ecx, [ebp - 0xfc] 
00594a57  push ecx 
00594a58  lea edx, [ebp - 0x10c] 
00594a5e  push edx 
00594a5f  lea eax, [ebp - 0x150] 
00594a65  push eax 
00594a66  lea ecx, [ebp - 0x140] 
00594a6c  push ecx 
00594a6d  lea edx, [ebp - 0x44] 
00594a70  push edx 
00594a71  mov dword ptr [ebp - 0xe4], 1 
00594a7b  mov dword ptr [ebp - 0xec], ebx 
00594a81  mov dword ptr [ebp - 0xf4], 3 
00594a8b  mov dword ptr [ebp - 0xfc], ebx 
00594a91  mov dword ptr [ebp - 0x104], 0 
00594a9b  mov dword ptr [ebp - 0x10c], ebx 
00594aa1  call dword ptr [0x5ea340] __vbaVarForInit
00594aa7  test eax, eax 
00594aa9  mov eax, dword ptr [esi] 
00594aab  push esi 
00594aac  je 0x594c75 
00594ab2  call dword ptr [eax + 0x320] 
00594ab8  push eax 
00594ab9  lea ecx, [ebp - 0x84] 
00594abf  push ecx 
00594ac0  call edi 
00594ac2  mov ebx, dword ptr [eax] 
00594ac4  lea edx, [ebp - 0x88] 
00594aca  mov dword ptr [ebp - 0x124], eax 
00594ad0  push edx 
00594ad1  lea eax, [ebp - 0x44] 
00594ad4  push eax 
00594ad5  call dword ptr [0x5ea450] __vbaI2Var
00594adb  mov dword ptr [ebp - 0x37c], ebx 
00594ae1  mov ebx, dword ptr [ebp - 0x124] 
00594ae7  mov ecx, dword ptr [ebp - 0x37c] 
00594aed  push eax 
00594aee  push ebx 
00594aef  call dword ptr [ecx + 0x40] 
00594af2  test eax, eax 
00594af4  jge 0x594b05 
00594af6  push 0x40 
00594af8  push 0x40dadc 
00594afd  push ebx 
00594afe  push eax 
00594aff  call dword ptr [0x5ea324] __vbaHresultCheckObj
00594b05  mov edx, dword ptr [ebp - 0x88] 
00594b0b  mov eax, dword ptr [esi] 
00594b0d  push 0x40c928 
00594b12  push 0 
00594b14  push 4 
00594b16  push esi 
00594b17  mov dword ptr [ebp - 0x12c], edx 
00594b1d  call dword ptr [eax + 0x36c] 
00594b23  push eax 
00594b24  lea ecx, [ebp - 0x74] 
00594b27  push ecx 
00594b28  call edi 
00594b2a  push eax 
00594b2b  lea edx, [ebp - 0xac] 
00594b31  push edx 
00594b32  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00594b38  add esp, 0x10 
00594b3b  push eax 
00594b3c  call dword ptr [0x5ea3d4] __vbaCastObjVar
00594b42  push eax 
00594b43  lea eax, [ebp - 0x78] 
00594b46  push eax 
00594b47  call edi 
00594b49  lea ecx, [ebp - 0x7c] 
00594b4c  push ecx 
00594b4d  mov dword ptr [ebp - 0xe4], 1 
00594b57  mov dword ptr [ebp - 0xec], 2 
00594b61  mov ebx, dword ptr [eax] 
00594b63  lea edx, [ebp - 0x44] 
00594b66  mov dword ptr [ebp - 0x114], eax 
00594b6c  push edx 
00594b6d  lea eax, [ebp - 0xec] 
00594b73  push eax 
00594b74  lea ecx, [ebp - 0x9c] 
00594b7a  push ecx 
00594b7b  call dword ptr [0x5ea4b0] __vbaVarAdd
00594b81  mov dword ptr [ebp - 0x380], ebx 
00594b87  mov ebx, dword ptr [ebp - 0x114] 
00594b8d  mov edx, dword ptr [ebp - 0x380] 
00594b93  push eax 
00594b94  push ebx 
00594b95  call dword ptr [edx + 0x24] 
00594b98  test eax, eax 
00594b9a  jge 0x594bab 
00594b9c  push 0x24 
00594b9e  push 0x40c928 
00594ba3  push ebx 
00594ba4  push eax 
00594ba5  call dword ptr [0x5ea324] __vbaHresultCheckObj
00594bab  mov eax, dword ptr [ebp - 0x7c] 
00594bae  mov ecx, dword ptr [eax] 
00594bb0  lea edx, [ebp - 0x80] 
00594bb3  push edx 
00594bb4  push eax 
00594bb5  mov ebx, eax 
00594bb7  call dword ptr [ecx + 0x34] 
00594bba  test eax, eax 
00594bbc  jge 0x594bcd 
00594bbe  push 0x34 
00594bc0  push 0x40c970 
00594bc5  push ebx 
00594bc6  push eax 
00594bc7  call dword ptr [0x5ea324] __vbaHresultCheckObj
00594bcd  mov eax, dword ptr [ebp - 0x80] 
00594bd0  mov ecx, dword ptr [ebp - 0x12c] 
00594bd6  push eax 
00594bd7  lea edx, [ebp - 0x8c] 
00594bdd  mov dword ptr [ebp - 0x80], 0 
00594be4  mov ebx, dword ptr [ecx] 
00594be6  push edx 
00594be7  call edi 
00594be9  push eax 
00594bea  mov dword ptr [ebp - 0x384], ebx 
00594bf0  mov ebx, dword ptr [ebp - 0x12c] 
00594bf6  mov eax, dword ptr [ebp - 0x384] 
00594bfc  push ebx 
00594bfd  call dword ptr [eax + 0x64] 
00594c00  test eax, eax 
00594c02  jge 0x594c13 
00594c04  push 0x64 
00594c06  push 0x40d8e0 
00594c0b  push ebx 
00594c0c  push eax 
00594c0d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00594c13  lea ecx, [ebp - 0x88] 
00594c19  push ecx 
00594c1a  lea edx, [ebp - 0x8c] 
00594c20  push edx 
00594c21  lea eax, [ebp - 0x84] 
00594c27  push eax 
00594c28  lea ecx, [ebp - 0x7c] 
00594c2b  push ecx 
00594c2c  lea edx, [ebp - 0x78] 
00594c2f  push edx 
00594c30  lea eax, [ebp - 0x74] 
00594c33  push eax 
00594c34  push 6 
00594c36  call dword ptr [0x5ea300] __vbaFreeObjList
00594c3c  add esp, 0x1c 
00594c3f  lea ecx, [ebp - 0x9c] 
00594c45  push ecx 
00594c46  lea edx, [ebp - 0xac] 
00594c4c  push edx 
00594c4d  push 2 
00594c4f  call dword ptr [0x5ea2f0] __vbaFreeVarList
00594c55  add esp, 0xc 
00594c58  lea eax, [ebp - 0x150] 
00594c5e  push eax 
00594c5f  lea ecx, [ebp - 0x140] 
00594c65  push ecx 
00594c66  lea edx, [ebp - 0x44] 
00594c69  push edx 
00594c6a  call dword ptr [0x5ea508] __vbaVarForNext
00594c70  jmp 0x594aa7 
00594c75  call dword ptr [eax + 0x364] 
00594c7b  push eax 
00594c7c  lea ecx, [ebp - 0x7c] 
00594c7f  push ecx 
00594c80  call edi 
00594c82  mov dword ptr [ebp - 0x11c], eax 
00594c88  mov eax, dword ptr [0x5e136c] 
00594c8d  test eax, eax 
00594c8f  jne 0x594ca1 
00594c91  push 0x5e136c 
00594c96  push 0x40c8e8 
00594c9b  call dword ptr [0x5ea460] __vbaNew2
00594ca1  mov ebx, dword ptr [0x5e136c] 
00594ca7  xor edx, edx 
00594ca9  mov dx, word ptr [0x5e0088] 
00594cb0  push 0x40c93c 
00594cb5  mov dword ptr [ebp - 0x114], ebx 
00594cbb  push edx 
00594cbc  call dword ptr [0x5ea2b8] __vbaStrI2
00594cc2  mov edx, eax 
00594cc4  lea ecx, [ebp - 0x6c] 
00594cc7  call dword ptr [0x5ea4e8] __vbaStrMove
00594ccd  push eax 
00594cce  call dword ptr [0x5ea318] __vbaStrCat
00594cd4  mov edx, eax 
00594cd6  lea ecx, [ebp - 0x70] 
00594cd9  call dword ptr [0x5ea4e8] __vbaStrMove
00594cdf  push eax 
00594ce0  push 0x410864 
00594ce5  call dword ptr [0x5ea318] __vbaStrCat
00594ceb  mov dword ptr [ebp - 0x94], eax 
00594cf1  lea eax, [ebp - 0x74] 
00594cf4  push eax 
00594cf5  lea ecx, [ebp - 0x34] 
00594cf8  mov dword ptr [ebp - 0x9c], 8 
00594d02  mov ebx, dword ptr [ebx] 
00594d04  push ecx 
00594d05  call dword ptr [0x5ea450] __vbaI2Var
00594d0b  mov ecx, dword ptr [ebp - 0x98] 
00594d11  mov dword ptr [ebp - 0x388], ebx 
00594d17  mov ebx, dword ptr [ebp - 0x114] 
00594d1d  push eax 
00594d1e  mov eax, dword ptr [ebp - 0x9c] 
00594d24  sub esp, 0x10 
00594d27  mov edx, esp 
00594d29  mov dword ptr [edx], eax 
00594d2b  mov eax, dword ptr [ebp - 0x94] 
00594d31  mov dword ptr [edx + 4], ecx 
00594d34  mov ecx, dword ptr [ebp - 0x90] 
00594d3a  mov dword ptr [edx + 8], eax 
00594d3d  mov dword ptr [edx + 0xc], ecx 
00594d40  mov edx, dword ptr [ebp - 0x388] 
00594d46  push ebx 
00594d47  call dword ptr [edx + 0x34] 
00594d4a  test eax, eax 
00594d4c  jge 0x594d5d 
00594d4e  push 0x34 
00594d50  push 0x40c8d8 
00594d55  push ebx 
00594d56  push eax 
00594d57  call dword ptr [0x5ea324] __vbaHresultCheckObj
00594d5d  mov eax, dword ptr [ebp - 0x74] 
00594d60  mov ecx, dword ptr [ebp - 0x11c] 
00594d66  push eax 
00594d67  lea edx, [ebp - 0x78] 
00594d6a  mov dword ptr [ebp - 0x74], 0 
00594d71  mov ebx, dword ptr [ecx] 
00594d73  push edx 
00594d74  call edi 
00594d76  push eax 
00594d77  mov dword ptr [ebp - 0x38c], ebx 
00594d7d  mov ebx, dword ptr [ebp - 0x11c] 
00594d83  mov eax, dword ptr [ebp - 0x38c] 
00594d89  push ebx 
00594d8a  call dword ptr [eax + 0x5c] 
00594d8d  test eax, eax 
00594d8f  jge 0x594da0 
00594d91  push 0x5c 
00594d93  push 0x40c980 
00594d98  push ebx 
00594d99  push eax 
00594d9a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00594da0  lea ecx, [ebp - 0x70] 
00594da3  push ecx 
00594da4  lea edx, [ebp - 0x6c] 
00594da7  push edx 
00594da8  push 2 
00594daa  call dword ptr [0x5ea484] __vbaFreeStrList
00594db0  add esp, 0xc 
00594db3  lea eax, [ebp - 0x7c] 
00594db6  push eax 
00594db7  lea ecx, [ebp - 0x78] 
00594dba  push ecx 
00594dbb  push 2 
00594dbd  call dword ptr [0x5ea300] __vbaFreeObjList
00594dc3  add esp, 0xc 
00594dc6  lea ecx, [ebp - 0x9c] 
00594dcc  call dword ptr [0x5ea2d8] __vbaFreeVar
00594dd2  mov edx, dword ptr [esi] 
00594dd4  push esi 
00594dd5  call dword ptr [edx + 0x360] 
00594ddb  push eax 
00594ddc  lea eax, [ebp - 0x7c] 
00594ddf  push eax 
00594de0  call edi 
00594de2  mov dword ptr [ebp - 0x11c], eax 
00594de8  mov eax, dword ptr [0x5e136c] 
00594ded  test eax, eax 
00594def  jne 0x594e01 
00594df1  push 0x5e136c 
00594df6  push 0x40c8e8 
00594dfb  call dword ptr [0x5ea460] __vbaNew2
00594e01  mov ebx, dword ptr [0x5e136c] 
00594e07  xor ecx, ecx 
00594e09  mov cx, word ptr [0x5e0088] 
00594e10  push 0x40c93c 
00594e15  mov dword ptr [ebp - 0x114], ebx 
00594e1b  push ecx 
00594e1c  call dword ptr [0x5ea2b8] __vbaStrI2
00594e22  mov edx, eax 
00594e24  lea ecx, [ebp - 0x6c] 
00594e27  call dword ptr [0x5ea4e8] __vbaStrMove
00594e2d  push eax 
00594e2e  call dword ptr [0x5ea318] __vbaStrCat
00594e34  mov edx, eax 
00594e36  lea ecx, [ebp - 0x70] 
00594e39  call dword ptr [0x5ea4e8] __vbaStrMove
00594e3f  push eax 
00594e40  push 0x410884 
00594e45  call dword ptr [0x5ea318] __vbaStrCat
00594e4b  mov dword ptr [ebp - 0x94], eax 
00594e51  lea edx, [ebp - 0x74] 
00594e54  push edx 
00594e55  lea eax, [ebp - 0x34] 
00594e58  mov dword ptr [ebp - 0x9c], 8 
00594e62  mov ebx, dword ptr [ebx] 
00594e64  push eax 
00594e65  call dword ptr [0x5ea450] __vbaI2Var
00594e6b  mov edx, dword ptr [ebp - 0x9c] 
00594e71  mov dword ptr [ebp - 0x390], ebx 
00594e77  mov ebx, dword ptr [ebp - 0x114] 
00594e7d  push eax 
00594e7e  mov eax, dword ptr [ebp - 0x98] 
00594e84  sub esp, 0x10 
00594e87  mov ecx, esp 
00594e89  mov dword ptr [ecx], edx 
00594e8b  mov edx, dword ptr [ebp - 0x94] 
00594e91  mov dword ptr [ecx + 4], eax 
00594e94  mov eax, dword ptr [ebp - 0x90] 
00594e9a  mov dword ptr [ecx + 8], edx 
00594e9d  mov dword ptr [ecx + 0xc], eax 
00594ea0  mov ecx, dword ptr [ebp - 0x390] 
00594ea6  push ebx 
00594ea7  call dword ptr [ecx + 0x34] 
00594eaa  test eax, eax 
00594eac  jge 0x594ebd 
00594eae  push 0x34 
00594eb0  push 0x40c8d8 
00594eb5  push ebx 
00594eb6  push eax 
00594eb7  call dword ptr [0x5ea324] __vbaHresultCheckObj
00594ebd  mov eax, dword ptr [ebp - 0x74] 
00594ec0  mov edx, dword ptr [ebp - 0x11c] 
00594ec6  push eax 
00594ec7  lea eax, [ebp - 0x78] 
00594eca  mov dword ptr [ebp - 0x74], 0 
00594ed1  mov ebx, dword ptr [edx] 
00594ed3  push eax 
00594ed4  call edi 
00594ed6  mov dword ptr [ebp - 0x394], ebx 
00594edc  mov ebx, dword ptr [ebp - 0x11c] 
00594ee2  mov ecx, dword ptr [ebp - 0x394] 
00594ee8  push eax 
00594ee9  push ebx 
00594eea  call dword ptr [ecx + 0x5c] 
00594eed  test eax, eax 
00594eef  jge 0x594f00 
00594ef1  push 0x5c 
00594ef3  push 0x40c980 
00594ef8  push ebx 
00594ef9  push eax 
00594efa  call dword ptr [0x5ea324] __vbaHresultCheckObj
00594f00  lea edx, [ebp - 0x70] 
00594f03  push edx 
00594f04  lea eax, [ebp - 0x6c] 
00594f07  push eax 
00594f08  push 2 
00594f0a  call dword ptr [0x5ea484] __vbaFreeStrList
00594f10  add esp, 0xc 
00594f13  lea ecx, [ebp - 0x7c] 
00594f16  push ecx 
00594f17  lea edx, [ebp - 0x78] 
00594f1a  push edx 
00594f1b  push 2 
00594f1d  call dword ptr [0x5ea300] __vbaFreeObjList
00594f23  add esp, 0xc 
00594f26  lea ecx, [ebp - 0x9c] 
00594f2c  call dword ptr [0x5ea2d8] __vbaFreeVar
00594f32  mov eax, dword ptr [esi] 
00594f34  push esi 
00594f35  call dword ptr [eax + 0x324] 
00594f3b  push eax 
00594f3c  lea ecx, [ebp - 0x80] 
00594f3f  push ecx 
00594f40  call edi 
00594f42  mov edx, dword ptr [esi] 
00594f44  push esi 
00594f45  mov dword ptr [ebp - 0x11c], eax 
00594f4b  call dword ptr [edx + 0x364] 
00594f51  push eax 
00594f52  lea eax, [ebp - 0x74] 
00594f55  push eax 
00594f56  call edi 
00594f58  lea edx, [ebp - 0x78] 
00594f5b  mov ebx, eax 
00594f5d  mov ecx, dword ptr [ebx] 
00594f5f  push edx 
00594f60  push ebx 
00594f61  call dword ptr [ecx + 0x58] 
00594f64  test eax, eax 
00594f66  jge 0x594f77 
00594f68  push 0x58 
00594f6a  push 0x40c980 
00594f6f  push ebx 
00594f70  push eax 
00594f71  call dword ptr [0x5ea324] __vbaHresultCheckObj
00594f77  mov eax, dword ptr [ebp - 0x78] 
00594f7a  mov ecx, dword ptr [ebp - 0x11c] 
00594f80  push eax 
00594f81  lea edx, [ebp - 0x7c] 
00594f84  mov dword ptr [ebp - 0x78], 0 
00594f8b  mov ebx, dword ptr [ecx] 
00594f8d  push edx 
00594f8e  call edi 
00594f90  push eax 
00594f91  mov dword ptr [ebp - 0x398], ebx 
00594f97  mov ebx, dword ptr [ebp - 0x11c] 
00594f9d  mov eax, dword ptr [ebp - 0x398] 
00594fa3  push ebx 
00594fa4  call dword ptr [eax + 0x64] 
00594fa7  test eax, eax 
00594fa9  jge 0x594fba 
00594fab  push 0x64 
00594fad  push 0x40d8e0 
00594fb2  push ebx 
00594fb3  push eax 
00594fb4  call dword ptr [0x5ea324] __vbaHresultCheckObj
00594fba  lea ecx, [ebp - 0x80] 
00594fbd  push ecx 
00594fbe  lea edx, [ebp - 0x7c] 
00594fc1  push edx 
00594fc2  lea eax, [ebp - 0x74] 
00594fc5  push eax 
00594fc6  push 3 
00594fc8  call dword ptr [0x5ea300] __vbaFreeObjList
00594fce  mov ecx, dword ptr [esi] 
00594fd0  add esp, 0x10 
00594fd3  push esi 
00594fd4  call dword ptr [ecx + 0x368] 
00594fda  push eax 
00594fdb  lea edx, [ebp - 0x74] 
00594fde  push edx 
00594fdf  call edi 
00594fe1  mov ebx, eax 
00594fe3  mov eax, dword ptr [ebx] 
00594fe5  push 0 
00594fe7  push ebx 
00594fe8  call dword ptr [eax + 0x84] 
00594fee  test eax, eax 
00594ff0  jge 0x595004 
00594ff2  push 0x84 
00594ff7  push 0x40c980 
00594ffc  push ebx 
00594ffd  push eax 
00594ffe  call dword ptr [0x5ea324] __vbaHresultCheckObj
00595004  lea ecx, [ebp - 0x74] 
00595007  call dword ptr [0x5ea514] __vbaFreeObj
0059500d  mov ecx, dword ptr [esi] 
0059500f  push esi 
00595010  call dword ptr [ecx + 0x30c] 
00595016  push eax 
00595017  lea edx, [ebp - 0x74] 
0059501a  push edx 
0059501b  call edi 
0059501d  mov ebx, eax 
0059501f  mov eax, dword ptr [ebx] 
00595021  push 0 
00595023  push ebx 
00595024  call dword ptr [eax + 0x7c] 
00595027  test eax, eax 
00595029  jge 0x59503a 
0059502b  push 0x7c 
0059502d  push 0x40d8e0 
00595032  push ebx 
00595033  push eax 
00595034  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059503a  lea ecx, [ebp - 0x74] 
0059503d  call dword ptr [0x5ea514] __vbaFreeObj
00595043  mov ecx, dword ptr [esi] 
00595045  push esi 
00595046  call dword ptr [ecx + 0x30c] 
0059504c  push eax 
0059504d  lea edx, [ebp - 0x74] 
00595050  push edx 
00595051  call edi 
00595053  mov ebx, eax 
00595055  mov eax, dword ptr [ebx] 
00595057  push 0 
00595059  push ebx 
0059505a  call dword ptr [eax + 0x74] 
0059505d  test eax, eax 
0059505f  jge 0x595070 
00595061  push 0x74 
00595063  push 0x40d8e0 
00595068  push ebx 
00595069  push eax 
0059506a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00595070  lea ecx, [ebp - 0x74] 
00595073  call dword ptr [0x5ea514] __vbaFreeObj
00595079  mov ecx, dword ptr [esi] 
0059507b  push esi 
0059507c  call dword ptr [ecx + 0x344] 
00595082  push eax 
00595083  lea edx, [ebp - 0x7c] 
00595086  push edx 
00595087  call edi 
00595089  mov dword ptr [ebp - 0x11c], eax 
0059508f  mov eax, dword ptr [0x5e136c] 
00595094  test eax, eax 
00595096  jne 0x5950a8 
00595098  push 0x5e136c 
0059509d  push 0x40c8e8 
005950a2  call dword ptr [0x5ea460] __vbaNew2
005950a8  mov ebx, dword ptr [0x5e136c] 
005950ae  xor eax, eax 
005950b0  mov ax, word ptr [0x5e0088] 
005950b6  push 0x4108a4 
005950bb  mov dword ptr [ebp - 0x114], ebx 
005950c1  push eax 
005950c2  call dword ptr [0x5ea2b8] __vbaStrI2
005950c8  mov edx, eax 
005950ca  lea ecx, [ebp - 0x6c] 
005950cd  call dword ptr [0x5ea4e8] __vbaStrMove
005950d3  push eax 
005950d4  call dword ptr [0x5ea318] __vbaStrCat
005950da  lea ecx, [ebp - 0x74] 
005950dd  push ecx 
005950de  lea edx, [ebp - 0x34] 
005950e1  mov dword ptr [ebp - 0x94], eax 
005950e7  mov dword ptr [ebp - 0x9c], 8 
005950f1  mov ebx, dword ptr [ebx] 
005950f3  push edx 
005950f4  call dword ptr [0x5ea450] __vbaI2Var
005950fa  mov ecx, dword ptr [ebp - 0x9c] 
00595100  mov edx, dword ptr [ebp - 0x98] 
00595106  mov dword ptr [ebp - 0x39c], ebx 
0059510c  mov ebx, dword ptr [ebp - 0x114] 
00595112  push eax 
00595113  sub esp, 0x10 
00595116  mov eax, esp 
00595118  mov dword ptr [eax], ecx 
0059511a  mov ecx, dword ptr [ebp - 0x94] 
00595120  mov dword ptr [eax + 4], edx 
00595123  mov edx, dword ptr [ebp - 0x90] 
00595129  mov dword ptr [eax + 8], ecx 
0059512c  mov dword ptr [eax + 0xc], edx 
0059512f  mov eax, dword ptr [ebp - 0x39c] 
00595135  push ebx 
00595136  call dword ptr [eax + 0x34] 
00595139  test eax, eax 
0059513b  jge 0x59514c 
0059513d  push 0x34 
0059513f  push 0x40c8d8 
00595144  push ebx 
00595145  push eax 
00595146  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059514c  mov eax, dword ptr [ebp - 0x74] 
0059514f  mov ecx, dword ptr [ebp - 0x11c] 
00595155  push eax 
00595156  lea edx, [ebp - 0x78] 
00595159  mov dword ptr [ebp - 0x74], 0 
00595160  mov ebx, dword ptr [ecx] 
00595162  push edx 
00595163  call edi 
00595165  push eax 
00595166  mov dword ptr [ebp - 0x3a0], ebx 
0059516c  mov ebx, dword ptr [ebp - 0x11c] 
00595172  mov eax, dword ptr [ebp - 0x3a0] 
00595178  push ebx 
00595179  call dword ptr [eax + 0x5c] 
0059517c  test eax, eax 
0059517e  jge 0x59518f 
00595180  push 0x5c 
00595182  push 0x40c980 
00595187  push ebx 
00595188  push eax 
00595189  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059518f  lea ecx, [ebp - 0x6c] 
00595192  call dword ptr [0x5ea510] __vbaFreeStr
00595198  lea ecx, [ebp - 0x7c] 
0059519b  push ecx 
0059519c  lea edx, [ebp - 0x78] 
0059519f  push edx 
005951a0  push 2 
005951a2  call dword ptr [0x5ea300] __vbaFreeObjList
005951a8  add esp, 0xc 
005951ab  lea ecx, [ebp - 0x9c] 
005951b1  call dword ptr [0x5ea2d8] __vbaFreeVar
005951b7  movsx eax, word ptr [0x5e0088] 
005951be  cmp eax, 0x320 
005951c3  je 0x5956d4 
005951c9  cmp eax, 0x400 
005951ce  jne 0x595bdf 
005951d4  mov eax, dword ptr [esi] 
005951d6  push esi 
005951d7  call dword ptr [eax + 0x31c] 
005951dd  push eax 
005951de  lea ecx, [ebp - 0x74] 
005951e1  push ecx 
005951e2  call edi 
005951e4  mov ebx, eax 
005951e6  mov edx, dword ptr [ebx] 
005951e8  lea eax, [ebp - 0x78] 
005951eb  push eax 
005951ec  push 0 
005951ee  push ebx 
005951ef  call dword ptr [edx + 0x40] 
005951f2  test eax, eax 
005951f4  jge 0x595205 
005951f6  push 0x40 
005951f8  push 0x40dadc 
005951fd  push ebx 
005951fe  push eax 
005951ff  call dword ptr [0x5ea324] __vbaHresultCheckObj
00595205  sub esp, 0x10 
00595208  mov ebx, esp 
0059520a  mov ecx, 2 
0059520f  mov dword ptr [ebx], ecx 
00595211  mov dword ptr [ebp - 0xfc], ecx 
00595217  mov dword ptr [ebp - 0xec], ecx 
0059521d  mov dword ptr [ebp - 0x10c], ecx 
00595223  mov ecx, dword ptr [ebp - 0x108] 
00595229  mov dword ptr [ebx + 4], ecx 
0059522c  mov eax, dword ptr [ebp - 0x78] 
0059522f  mov dword ptr [ebp - 0x104], 0x44 
00595239  mov ecx, dword ptr [ebp - 0x104] 
0059523f  mov dword ptr [ebx + 8], ecx 
00595242  mov ecx, dword ptr [ebp - 0x100] 
00595248  mov dword ptr [ebx + 0xc], ecx 
0059524b  mov ebx, dword ptr [ebp - 0xfc] 
00595251  sub esp, 0x10 
00595254  mov ecx, esp 
00595256  mov dword ptr [ecx], ebx 
00595258  mov ebx, dword ptr [ebp - 0xf8] 
0059525e  mov dword ptr [ecx + 4], ebx 
00595261  mov dword ptr [ebp - 0xf4], 0x61 
0059526b  mov ebx, dword ptr [ebp - 0xf4] 
00595271  mov dword ptr [ecx + 8], ebx 
00595274  mov ebx, dword ptr [ebp - 0xf0] 
0059527a  mov dword ptr [ecx + 0xc], ebx 
0059527d  mov ebx, dword ptr [ebp - 0xec] 
00595283  sub esp, 0x10 
00595286  mov ecx, esp 
00595288  mov dword ptr [ecx], ebx 
0059528a  mov ebx, dword ptr [ebp - 0xe8] 
00595290  mov dword ptr [ecx + 4], ebx 
00595293  mov dword ptr [ebp - 0xe4], 0x42 
0059529d  mov ebx, dword ptr [ebp - 0xe4] 
005952a3  mov edx, dword ptr [eax] 
005952a5  mov dword ptr [ecx + 8], ebx 
005952a8  mov ebx, dword ptr [ebp - 0xe0] 
005952ae  push 0x43210000 
005952b3  push eax 
005952b4  mov dword ptr [ebp - 0x11c], eax 
005952ba  mov dword ptr [ecx + 0xc], ebx 
005952bd  call dword ptr [edx + 0x268] 
005952c3  test eax, eax 
005952c5  jge 0x5952df 
005952c7  mov edx, dword ptr [ebp - 0x11c] 
005952cd  push 0x268 
005952d2  push 0x40d8e0 
005952d7  push edx 
005952d8  push eax 
005952d9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005952df  lea eax, [ebp - 0x78] 
005952e2  push eax 
005952e3  lea ecx, [ebp - 0x74] 
005952e6  push ecx 
005952e7  push 2 
005952e9  call dword ptr [0x5ea300] __vbaFreeObjList
005952ef  mov edx, dword ptr [esi] 
005952f1  add esp, 0xc 
005952f4  push esi 
005952f5  call dword ptr [edx + 0x31c] 
005952fb  push eax 
005952fc  lea eax, [ebp - 0x74] 
005952ff  push eax 
00595300  call edi 
00595302  lea edx, [ebp - 0x78] 
00595305  push edx 
00595306  mov ebx, eax 
00595308  mov ecx, dword ptr [ebx] 
0059530a  push 1 
0059530c  push ebx 
0059530d  call dword ptr [ecx + 0x40] 
00595310  test eax, eax 
00595312  jge 0x595323 
00595314  push 0x40 
00595316  push 0x40dadc 
0059531b  push ebx 
0059531c  push eax 
0059531d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00595323  sub esp, 0x10 
00595326  mov ebx, esp 
00595328  mov ecx, 2 
0059532d  mov dword ptr [ebx], ecx 
0059532f  mov dword ptr [ebp - 0xfc], ecx 
00595335  mov dword ptr [ebp - 0xec], ecx 
0059533b  mov dword ptr [ebp - 0x10c], ecx 
00595341  mov ecx, dword ptr [ebp - 0x108] 
00595347  mov dword ptr [ebx + 4], ecx 
0059534a  mov eax, dword ptr [ebp - 0x78] 
0059534d  mov dword ptr [ebp - 0x104], 0x44 
00595357  mov ecx, dword ptr [ebp - 0x104] 
0059535d  mov dword ptr [ebx + 8], ecx 
00595360  mov ecx, dword ptr [ebp - 0x100] 
00595366  mov dword ptr [ebx + 0xc], ecx 
00595369  mov ebx, dword ptr [ebp - 0xfc] 
0059536f  sub esp, 0x10 
00595372  mov ecx, esp 
00595374  mov dword ptr [ecx], ebx 
00595376  mov ebx, dword ptr [ebp - 0xf8] 
0059537c  mov dword ptr [ecx + 4], ebx 
0059537f  mov dword ptr [ebp - 0xf4], 0x61 
00595389  mov ebx, dword ptr [ebp - 0xf4] 
0059538f  mov dword ptr [ecx + 8], ebx 
00595392  mov ebx, dword ptr [ebp - 0xf0] 
00595398  mov dword ptr [ecx + 0xc], ebx 
0059539b  mov ebx, dword ptr [ebp - 0xec] 
005953a1  sub esp, 0x10 
005953a4  mov ecx, esp 
005953a6  mov dword ptr [ecx], ebx 
005953a8  mov ebx, dword ptr [ebp - 0xe8] 
005953ae  mov dword ptr [ecx + 4], ebx 
005953b1  mov dword ptr [ebp - 0xe4], 0x94 
005953bb  mov ebx, dword ptr [ebp - 0xe4] 
005953c1  mov edx, dword ptr [eax] 
005953c3  mov dword ptr [ecx + 8], ebx 
005953c6  mov ebx, dword ptr [ebp - 0xe0] 
005953cc  push 0x43210000 
005953d1  push eax 
005953d2  mov dword ptr [ebp - 0x11c], eax 
005953d8  mov dword ptr [ecx + 0xc], ebx 
005953db  call dword ptr [edx + 0x268] 
005953e1  test eax, eax 
005953e3  jge 0x5953fd 
005953e5  mov edx, dword ptr [ebp - 0x11c] 
005953eb  push 0x268 
005953f0  push 0x40d8e0 
005953f5  push edx 
005953f6  push eax 
005953f7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005953fd  lea eax, [ebp - 0x78] 
00595400  push eax 
00595401  lea ecx, [ebp - 0x74] 
00595404  push ecx 
00595405  push 2 
00595407  call dword ptr [0x5ea300] __vbaFreeObjList
0059540d  mov edx, dword ptr [esi] 
0059540f  add esp, 0xc 
00595412  push esi 
00595413  call dword ptr [edx + 0x31c] 
00595419  push eax 
0059541a  lea eax, [ebp - 0x74] 
0059541d  push eax 
0059541e  call edi 
00595420  lea edx, [ebp - 0x78] 
00595423  push edx 
00595424  mov ebx, eax 
00595426  mov ecx, dword ptr [ebx] 
00595428  push 2 
0059542a  push ebx 
0059542b  call dword ptr [ecx + 0x40] 
0059542e  test eax, eax 
00595430  jge 0x595441 
00595432  push 0x40 
00595434  push 0x40dadc 
00595439  push ebx 
0059543a  push eax 
0059543b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00595441  sub esp, 0x10 
00595444  mov ebx, esp 
00595446  mov ecx, 2 
0059544b  mov dword ptr [ebx], ecx 
0059544d  mov dword ptr [ebp - 0xfc], ecx 
00595453  mov dword ptr [ebp - 0xec], ecx 
00595459  mov dword ptr [ebp - 0x10c], ecx 
0059545f  mov ecx, dword ptr [ebp - 0x108] 
00595465  mov dword ptr [ebx + 4], ecx 
00595468  mov eax, dword ptr [ebp - 0x78] 
0059546b  mov dword ptr [ebp - 0x104], 0x44 
00595475  mov ecx, dword ptr [ebp - 0x104] 
0059547b  mov dword ptr [ebx + 8], ecx 
0059547e  mov ecx, dword ptr [ebp - 0x100] 
00595484  mov dword ptr [ebx + 0xc], ecx 
00595487  mov ebx, dword ptr [ebp - 0xfc] 
0059548d  sub esp, 0x10 
00595490  mov ecx, esp 
00595492  mov dword ptr [ecx], ebx 
00595494  mov ebx, dword ptr [ebp - 0xf8] 
0059549a  mov dword ptr [ecx + 4], ebx 
0059549d  mov dword ptr [ebp - 0xf4], 0x61 
005954a7  mov ebx, dword ptr [ebp - 0xf4] 
005954ad  mov dword ptr [ecx + 8], ebx 
005954b0  mov ebx, dword ptr [ebp - 0xf0] 
005954b6  mov dword ptr [ecx + 0xc], ebx 
005954b9  mov ebx, dword ptr [ebp - 0xec] 
005954bf  sub esp, 0x10 
005954c2  mov ecx, esp 
005954c4  mov dword ptr [ecx], ebx 
005954c6  mov ebx, dword ptr [ebp - 0xe8] 
005954cc  mov dword ptr [ecx + 4], ebx 
005954cf  mov dword ptr [ebp - 0xe4], 0xe4 
005954d9  mov ebx, dword ptr [ebp - 0xe4] 
005954df  mov edx, dword ptr [eax] 
005954e1  mov dword ptr [ecx + 8], ebx 
005954e4  mov ebx, dword ptr [ebp - 0xe0] 
005954ea  push 0x43210000 
005954ef  push eax 
005954f0  mov dword ptr [ebp - 0x11c], eax 
005954f6  mov dword ptr [ecx + 0xc], ebx 
005954f9  call dword ptr [edx + 0x268] 
005954ff  test eax, eax 
00595501  jge 0x59551b 
00595503  mov edx, dword ptr [ebp - 0x11c] 
00595509  push 0x268 
0059550e  push 0x40d8e0 
00595513  push edx 
00595514  push eax 
00595515  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059551b  lea eax, [ebp - 0x78] 
0059551e  push eax 
0059551f  lea ecx, [ebp - 0x74] 
00595522  push ecx 
00595523  push 2 
00595525  call dword ptr [0x5ea300] __vbaFreeObjList
0059552b  add esp, 0xc 
0059552e  lea edx, [ebp - 0xec] 
00595534  lea ecx, [ebp - 0x58] 
00595537  mov dword ptr [ebp - 0xe4], 0xe4 
00595541  mov dword ptr [ebp - 0xec], 2 
0059554b  call dword ptr [0x5ea2cc] __vbaVarMove
00595551  mov edx, dword ptr [esi] 
00595553  push esi 
00595554  call dword ptr [edx + 0x31c] 
0059555a  push eax 
0059555b  lea eax, [ebp - 0x74] 
0059555e  push eax 
0059555f  call edi 
00595561  lea edx, [ebp - 0x78] 
00595564  push edx 
00595565  mov ebx, eax 
00595567  mov ecx, dword ptr [ebx] 
00595569  push 3 
0059556b  push ebx 
0059556c  call dword ptr [ecx + 0x40] 
0059556f  test eax, eax 
00595571  jge 0x595582 
00595573  push 0x40 
00595575  push 0x40dadc 
0059557a  push ebx 
0059557b  push eax 
0059557c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00595582  sub esp, 0x10 
00595585  mov ebx, esp 
00595587  mov ecx, 2 
0059558c  mov dword ptr [ebx], ecx 
0059558e  mov dword ptr [ebp - 0xfc], ecx 
00595594  mov dword ptr [ebp - 0xec], ecx 
0059559a  mov dword ptr [ebp - 0x10c], ecx 
005955a0  mov ecx, dword ptr [ebp - 0x108] 
005955a6  mov dword ptr [ebx + 4], ecx 
005955a9  mov eax, dword ptr [ebp - 0x78] 
005955ac  mov dword ptr [ebp - 0x104], 0x44 
005955b6  mov ecx, dword ptr [ebp - 0x104] 
005955bc  mov dword ptr [ebx + 8], ecx 
005955bf  mov ecx, dword ptr [ebp - 0x100] 
005955c5  mov dword ptr [ebx + 0xc], ecx 
005955c8  mov ebx, dword ptr [ebp - 0xfc] 
005955ce  sub esp, 0x10 
005955d1  mov ecx, esp 
005955d3  mov dword ptr [ecx], ebx 
005955d5  mov ebx, dword ptr [ebp - 0xf8] 
005955db  mov dword ptr [ecx + 4], ebx 
005955de  mov dword ptr [ebp - 0xf4], 0x61 
005955e8  mov ebx, dword ptr [ebp - 0xf4] 
005955ee  mov dword ptr [ecx + 8], ebx 
005955f1  mov ebx, dword ptr [ebp - 0xf0] 
005955f7  mov dword ptr [ecx + 0xc], ebx 
005955fa  mov ebx, dword ptr [ebp - 0xec] 
00595600  sub esp, 0x10 
00595603  mov ecx, esp 
00595605  mov dword ptr [ecx], ebx 
00595607  mov ebx, dword ptr [ebp - 0xe8] 
0059560d  mov dword ptr [ecx + 4], ebx 
00595610  mov dword ptr [ebp - 0xe4], 0x135 
0059561a  mov ebx, dword ptr [ebp - 0xe4] 
00595620  mov edx, dword ptr [eax] 
00595622  mov dword ptr [ecx + 8], ebx 
00595625  mov ebx, dword ptr [ebp - 0xe0] 
0059562b  push 0x43210000 
00595630  push eax 
00595631  mov dword ptr [ebp - 0x11c], eax 
00595637  mov dword ptr [ecx + 0xc], ebx 
0059563a  call dword ptr [edx + 0x268] 
00595640  test eax, eax 
00595642  jge 0x59565c 
00595644  mov edx, dword ptr [ebp - 0x11c] 
0059564a  push 0x268 
0059564f  push 0x40d8e0 
00595654  push edx 
00595655  push eax 
00595656  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059565c  lea eax, [ebp - 0x78] 
0059565f  push eax 
00595660  lea ecx, [ebp - 0x74] 
00595663  push ecx 
00595664  push 2 
00595666  call dword ptr [0x5ea300] __vbaFreeObjList
0059566c  mov edx, dword ptr [esi] 
0059566e  add esp, 0xc 
00595671  push esi 
00595672  call dword ptr [edx + 0x344] 
00595678  push eax 
00595679  lea eax, [ebp - 0x74] 
0059567c  push eax 
0059567d  call edi 
0059567f  mov ebx, eax 
00595681  mov ecx, dword ptr [ebx] 
00595683  push 0x42840000 
00595688  push ebx 
00595689  call dword ptr [ecx + 0x6c] 
0059568c  test eax, eax 
0059568e  jge 0x59569f 
00595690  push 0x6c 
00595692  push 0x40c980 
00595697  push ebx 
00595698  push eax 
00595699  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059569f  mov ebx, dword ptr [0x5ea514] 
005956a5  lea ecx, [ebp - 0x74] 
005956a8  call ebx 
005956aa  mov edx, dword ptr [esi] 
005956ac  push esi 
005956ad  call dword ptr [edx + 0x344] 
005956b3  push eax 
005956b4  lea eax, [ebp - 0x74] 
005956b7  push eax 
005956b8  call edi 
005956ba  mov esi, eax 
005956bc  mov ecx, dword ptr [esi] 
005956be  push 0x43210000 
005956c3  push esi 
005956c4  call dword ptr [ecx + 0x64] 
005956c7  test eax, eax 
005956c9  jge 0x595bda 
005956cf  jmp 0x595bcb 
005956d4  mov edx, dword ptr [esi] 
005956d6  push esi 
005956d7  call dword ptr [edx + 0x31c] 
005956dd  push eax 
005956de  lea eax, [ebp - 0x74] 
005956e1  push eax 
005956e2  call edi 
005956e4  lea edx, [ebp - 0x78] 
005956e7  push edx 
005956e8  mov ebx, eax 
005956ea  mov ecx, dword ptr [ebx] 
005956ec  push 0 
005956ee  push ebx 
005956ef  call dword ptr [ecx + 0x40] 
005956f2  test eax, eax 
005956f4  jge 0x595705 
005956f6  push 0x40 
005956f8  push 0x40dadc 
005956fd  push ebx 
005956fe  push eax 
005956ff  call dword ptr [0x5ea324] __vbaHresultCheckObj
00595705  sub esp, 0x10 
00595708  mov ebx, esp 
0059570a  mov ecx, 2 
0059570f  mov dword ptr [ebx], ecx 
00595711  mov dword ptr [ebp - 0xfc], ecx 
00595717  mov dword ptr [ebp - 0xec], ecx 
0059571d  mov dword ptr [ebp - 0x10c], ecx 
00595723  mov ecx, dword ptr [ebp - 0x108] 
00595729  mov dword ptr [ebx + 4], ecx 
0059572c  mov eax, dword ptr [ebp - 0x78] 
0059572f  mov dword ptr [ebp - 0x104], 0x44 
00595739  mov ecx, dword ptr [ebp - 0x104] 
0059573f  mov dword ptr [ebx + 8], ecx 
00595742  mov ecx, dword ptr [ebp - 0x100] 
00595748  mov dword ptr [ebx + 0xc], ecx 
0059574b  mov ebx, dword ptr [ebp - 0xfc] 
00595751  sub esp, 0x10 
00595754  mov ecx, esp 
00595756  mov dword ptr [ecx], ebx 
00595758  mov ebx, dword ptr [ebp - 0xf8] 
0059575e  mov dword ptr [ecx + 4], ebx 
00595761  mov dword ptr [ebp - 0xf4], 0x61 
0059576b  mov ebx, dword ptr [ebp - 0xf4] 
00595771  mov dword ptr [ecx + 8], ebx 
00595774  mov ebx, dword ptr [ebp - 0xf0] 
0059577a  mov dword ptr [ecx + 0xc], ebx 
0059577d  mov ebx, dword ptr [ebp - 0xec] 
00595783  sub esp, 0x10 
00595786  mov ecx, esp 
00595788  mov dword ptr [ecx], ebx 
0059578a  mov ebx, dword ptr [ebp - 0xe8] 
00595790  mov dword ptr [ecx + 4], ebx 
00595793  mov dword ptr [ebp - 0xe4], 0x16 
0059579d  mov ebx, dword ptr [ebp - 0xe4] 
005957a3  mov edx, dword ptr [eax] 
005957a5  mov dword ptr [ecx + 8], ebx 
005957a8  mov ebx, dword ptr [ebp - 0xe0] 
005957ae  push 0x42de0000 
005957b3  push eax 
005957b4  mov dword ptr [ebp - 0x11c], eax 
005957ba  mov dword ptr [ecx + 0xc], ebx 
005957bd  call dword ptr [edx + 0x268] 
005957c3  test eax, eax 
005957c5  jge 0x5957df 
005957c7  mov edx, dword ptr [ebp - 0x11c] 
005957cd  push 0x268 
005957d2  push 0x40d8e0 
005957d7  push edx 
005957d8  push eax 
005957d9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005957df  lea eax, [ebp - 0x78] 
005957e2  push eax 
005957e3  lea ecx, [ebp - 0x74] 
005957e6  push ecx 
005957e7  push 2 
005957e9  call dword ptr [0x5ea300] __vbaFreeObjList
005957ef  mov edx, dword ptr [esi] 
005957f1  add esp, 0xc 
005957f4  push esi 
005957f5  call dword ptr [edx + 0x31c] 
005957fb  push eax 
005957fc  lea eax, [ebp - 0x74] 
005957ff  push eax 
00595800  call edi 
00595802  lea edx, [ebp - 0x78] 
00595805  push edx 
00595806  mov ebx, eax 
00595808  mov ecx, dword ptr [ebx] 
0059580a  push 1 
0059580c  push ebx 
0059580d  call dword ptr [ecx + 0x40] 
00595810  test eax, eax 
00595812  jge 0x595823 
00595814  push 0x40 
00595816  push 0x40dadc 
0059581b  push ebx 
0059581c  push eax 
0059581d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00595823  sub esp, 0x10 
00595826  mov ebx, esp 
00595828  mov ecx, 2 
0059582d  mov dword ptr [ebx], ecx 
0059582f  mov dword ptr [ebp - 0xfc], ecx 
00595835  mov dword ptr [ebp - 0xec], ecx 
0059583b  mov dword ptr [ebp - 0x10c], ecx 
00595841  mov ecx, dword ptr [ebp - 0x108] 
00595847  mov dword ptr [ebx + 4], ecx 
0059584a  mov eax, dword ptr [ebp - 0x78] 
0059584d  mov dword ptr [ebp - 0x104], 0x44 
00595857  mov ecx, dword ptr [ebp - 0x104] 
0059585d  mov dword ptr [ebx + 8], ecx 
00595860  mov ecx, dword ptr [ebp - 0x100] 
00595866  mov dword ptr [ebx + 0xc], ecx 
00595869  mov ebx, dword ptr [ebp - 0xfc] 
0059586f  sub esp, 0x10 
00595872  mov ecx, esp 
00595874  mov dword ptr [ecx], ebx 
00595876  mov ebx, dword ptr [ebp - 0xf8] 
0059587c  mov dword ptr [ecx + 4], ebx 
0059587f  mov dword ptr [ebp - 0xf4], 0x61 
00595889  mov ebx, dword ptr [ebp - 0xf4] 
0059588f  mov dword ptr [ecx + 8], ebx 
00595892  mov ebx, dword ptr [ebp - 0xf0] 
00595898  mov dword ptr [ecx + 0xc], ebx 
0059589b  mov ebx, dword ptr [ebp - 0xec] 
005958a1  sub esp, 0x10 
005958a4  mov ecx, esp 
005958a6  mov dword ptr [ecx], ebx 
005958a8  mov ebx, dword ptr [ebp - 0xe8] 
005958ae  mov dword ptr [ecx + 4], ebx 
005958b1  mov dword ptr [ebp - 0xe4], 0x66 
005958bb  mov ebx, dword ptr [ebp - 0xe4] 
005958c1  mov edx, dword ptr [eax] 
005958c3  mov dword ptr [ecx + 8], ebx 
005958c6  mov ebx, dword ptr [ebp - 0xe0] 
005958cc  push 0x42de0000 
005958d1  push eax 
005958d2  mov dword ptr [ebp - 0x11c], eax 
005958d8  mov dword ptr [ecx + 0xc], ebx 
005958db  call dword ptr [edx + 0x268] 
005958e1  test eax, eax 
005958e3  jge 0x5958fd 
005958e5  mov edx, dword ptr [ebp - 0x11c] 
005958eb  push 0x268 
005958f0  push 0x40d8e0 
005958f5  push edx 
005958f6  push eax 
005958f7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005958fd  lea eax, [ebp - 0x78] 
00595900  push eax 
00595901  lea ecx, [ebp - 0x74] 
00595904  push ecx 
00595905  push 2 
00595907  call dword ptr [0x5ea300] __vbaFreeObjList
0059590d  mov edx, dword ptr [esi] 
0059590f  add esp, 0xc 
00595912  push esi 
00595913  call dword ptr [edx + 0x31c] 
00595919  push eax 
0059591a  lea eax, [ebp - 0x74] 
0059591d  push eax 
0059591e  call edi 
00595920  lea edx, [ebp - 0x78] 
00595923  push edx 
00595924  mov ebx, eax 
00595926  mov ecx, dword ptr [ebx] 
00595928  push 2 
0059592a  push ebx 
0059592b  call dword ptr [ecx + 0x40] 
0059592e  test eax, eax 
00595930  jge 0x595941 
00595932  push 0x40 
00595934  push 0x40dadc 
00595939  push ebx 
0059593a  push eax 
0059593b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00595941  sub esp, 0x10 
00595944  mov ebx, esp 
00595946  mov ecx, 2 
0059594b  mov dword ptr [ebx], ecx 
0059594d  mov dword ptr [ebp - 0xfc], ecx 
00595953  mov dword ptr [ebp - 0xec], ecx 
00595959  mov dword ptr [ebp - 0x10c], ecx 
0059595f  mov ecx, dword ptr [ebp - 0x108] 
00595965  mov dword ptr [ebx + 4], ecx 
00595968  mov eax, dword ptr [ebp - 0x78] 
0059596b  mov dword ptr [ebp - 0x104], 0x44 
00595975  mov ecx, dword ptr [ebp - 0x104] 
0059597b  mov dword ptr [ebx + 8], ecx 
0059597e  mov ecx, dword ptr [ebp - 0x100] 
00595984  mov dword ptr [ebx + 0xc], ecx 
00595987  mov ebx, dword ptr [ebp - 0xfc] 
0059598d  sub esp, 0x10 
00595990  mov ecx, esp 
00595992  mov dword ptr [ecx], ebx 
00595994  mov ebx, dword ptr [ebp - 0xf8] 
0059599a  mov dword ptr [ecx + 4], ebx 
0059599d  mov dword ptr [ebp - 0xf4], 0x61 
005959a7  mov ebx, dword ptr [ebp - 0xf4] 
005959ad  mov dword ptr [ecx + 8], ebx 
005959b0  mov ebx, dword ptr [ebp - 0xf0] 
005959b6  mov dword ptr [ecx + 0xc], ebx 
005959b9  mov ebx, dword ptr [ebp - 0xec] 
005959bf  sub esp, 0x10 
005959c2  mov ecx, esp 
005959c4  mov dword ptr [ecx], ebx 
005959c6  mov ebx, dword ptr [ebp - 0xe8] 
005959cc  mov dword ptr [ecx + 4], ebx 
005959cf  mov dword ptr [ebp - 0xe4], 0xb6 
005959d9  mov ebx, dword ptr [ebp - 0xe4] 
005959df  mov edx, dword ptr [eax] 
005959e1  mov dword ptr [ecx + 8], ebx 
005959e4  mov ebx, dword ptr [ebp - 0xe0] 
005959ea  push 0x42de0000 
005959ef  push eax 
005959f0  mov dword ptr [ebp - 0x11c], eax 
005959f6  mov dword ptr [ecx + 0xc], ebx 
005959f9  call dword ptr [edx + 0x268] 
005959ff  test eax, eax 
00595a01  jge 0x595a1b 
00595a03  mov edx, dword ptr [ebp - 0x11c] 
00595a09  push 0x268 
00595a0e  push 0x40d8e0 
00595a13  push edx 
00595a14  push eax 
00595a15  call dword ptr [0x5ea324] __vbaHresultCheckObj
00595a1b  lea eax, [ebp - 0x78] 
00595a1e  push eax 
00595a1f  lea ecx, [ebp - 0x74] 
00595a22  push ecx 
00595a23  push 2 
00595a25  call dword ptr [0x5ea300] __vbaFreeObjList
00595a2b  add esp, 0xc 
00595a2e  lea edx, [ebp - 0xec] 
00595a34  lea ecx, [ebp - 0x58] 
00595a37  mov dword ptr [ebp - 0xe4], 0xb6 
00595a41  mov dword ptr [ebp - 0xec], 2 
00595a4b  call dword ptr [0x5ea2cc] __vbaVarMove
00595a51  mov edx, dword ptr [esi] 
00595a53  push esi 
00595a54  call dword ptr [edx + 0x31c] 
00595a5a  push eax 
00595a5b  lea eax, [ebp - 0x74] 
00595a5e  push eax 
00595a5f  call edi 
00595a61  lea edx, [ebp - 0x78] 
00595a64  push edx 
00595a65  mov ebx, eax 
00595a67  mov ecx, dword ptr [ebx] 
00595a69  push 3 
00595a6b  push ebx 
00595a6c  call dword ptr [ecx + 0x40] 
00595a6f  test eax, eax 
00595a71  jge 0x595a82 
00595a73  push 0x40 
00595a75  push 0x40dadc 
00595a7a  push ebx 
00595a7b  push eax 
00595a7c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00595a82  sub esp, 0x10 
00595a85  mov ebx, esp 
00595a87  mov ecx, 2 
00595a8c  mov dword ptr [ebx], ecx 
00595a8e  mov dword ptr [ebp - 0xfc], ecx 
00595a94  mov dword ptr [ebp - 0xec], ecx 
00595a9a  mov dword ptr [ebp - 0x10c], ecx 
00595aa0  mov ecx, dword ptr [ebp - 0x108] 
00595aa6  mov dword ptr [ebx + 4], ecx 
00595aa9  mov eax, dword ptr [ebp - 0x78] 
00595aac  mov dword ptr [ebp - 0x104], 0x44 
00595ab6  mov ecx, dword ptr [ebp - 0x104] 
00595abc  mov dword ptr [ebx + 8], ecx 
00595abf  mov ecx, dword ptr [ebp - 0x100] 
00595ac5  mov dword ptr [ebx + 0xc], ecx 
00595ac8  mov ebx, dword ptr [ebp - 0xfc] 
00595ace  sub esp, 0x10 
00595ad1  mov ecx, esp 
00595ad3  mov dword ptr [ecx], ebx 
00595ad5  mov ebx, dword ptr [ebp - 0xf8] 
00595adb  mov dword ptr [ecx + 4], ebx 
00595ade  mov dword ptr [ebp - 0xf4], 0x61 
00595ae8  mov ebx, dword ptr [ebp - 0xf4] 
00595aee  mov dword ptr [ecx + 8], ebx 
00595af1  mov ebx, dword ptr [ebp - 0xf0] 
00595af7  mov dword ptr [ecx + 0xc], ebx 
00595afa  mov ebx, dword ptr [ebp - 0xec] 
00595b00  sub esp, 0x10 
00595b03  mov ecx, esp 
00595b05  mov dword ptr [ecx], ebx 
00595b07  mov ebx, dword ptr [ebp - 0xe8] 
00595b0d  mov dword ptr [ecx + 4], ebx 
00595b10  mov dword ptr [ebp - 0xe4], 0x106 
00595b1a  mov ebx, dword ptr [ebp - 0xe4] 
00595b20  mov edx, dword ptr [eax] 
00595b22  mov dword ptr [ecx + 8], ebx 
00595b25  mov ebx, dword ptr [ebp - 0xe0] 
00595b2b  push 0x42de0000 
00595b30  push eax 
00595b31  mov dword ptr [ebp - 0x11c], eax 
00595b37  mov dword ptr [ecx + 0xc], ebx 
00595b3a  call dword ptr [edx + 0x268] 
00595b40  test eax, eax 
00595b42  jge 0x595b5c 
00595b44  mov edx, dword ptr [ebp - 0x11c] 
00595b4a  push 0x268 
00595b4f  push 0x40d8e0 
00595b54  push edx 
00595b55  push eax 
00595b56  call dword ptr [0x5ea324] __vbaHresultCheckObj
00595b5c  lea eax, [ebp - 0x78] 
00595b5f  push eax 
00595b60  lea ecx, [ebp - 0x74] 
00595b63  push ecx 
00595b64  push 2 
00595b66  call dword ptr [0x5ea300] __vbaFreeObjList
00595b6c  mov edx, dword ptr [esi] 
00595b6e  add esp, 0xc 
00595b71  push esi 
00595b72  call dword ptr [edx + 0x344] 
00595b78  push eax 
00595b79  lea eax, [ebp - 0x74] 
00595b7c  push eax 
00595b7d  call edi 
00595b7f  mov ebx, eax 
00595b81  mov ecx, dword ptr [ebx] 
00595b83  push 0x41b00000 
00595b88  push ebx 
00595b89  call dword ptr [ecx + 0x6c] 
00595b8c  test eax, eax 
00595b8e  jge 0x595b9f 
00595b90  push 0x6c 
00595b92  push 0x40c980 
00595b97  push ebx 
00595b98  push eax 
00595b99  call dword ptr [0x5ea324] __vbaHresultCheckObj
00595b9f  mov ebx, dword ptr [0x5ea514] 
00595ba5  lea ecx, [ebp - 0x74] 
00595ba8  call ebx 
00595baa  mov edx, dword ptr [esi] 
00595bac  push esi 
00595bad  call dword ptr [edx + 0x344] 
00595bb3  push eax 
00595bb4  lea eax, [ebp - 0x74] 
00595bb7  push eax 
00595bb8  call edi 
00595bba  mov esi, eax 
00595bbc  mov ecx, dword ptr [esi] 
00595bbe  push 0x42de0000 
00595bc3  push esi 
00595bc4  call dword ptr [ecx + 0x64] 
00595bc7  test eax, eax 
00595bc9  jge 0x595bda 
00595bcb  push 0x64 
00595bcd  push 0x40c980 
00595bd2  push esi 
00595bd3  push eax 
00595bd4  call dword ptr [0x5ea324] __vbaHresultCheckObj
00595bda  lea ecx, [ebp - 0x74] 
00595bdd  call ebx 
00595bdf  mov edx, 0x4108c4 
00595be4  mov ecx, 0x5e0730 
00595be9  call dword ptr [0x5ea474] __vbaStrCopy
00595bef  lea edx, [ebp - 0x9c] 
00595bf5  push edx 
00595bf6  call 0x5b83c0 
00595bfb  lea ecx, [ebp - 0x9c] 
00595c01  call dword ptr [0x5ea2d8] __vbaFreeVar
00595c07  mov dword ptr [ebp - 4], 0 
00595c0e  wait  
00595c0f  push 0x595cbc 
00595c14  jmp 0x595c88 
00595c16  lea eax, [ebp - 0x70] 
00595c19  push eax 
00595c1a  lea ecx, [ebp - 0x6c] 
00595c1d  push ecx 
00595c1e  push 2 
00595c20  call dword ptr [0x5ea484] __vbaFreeStrList
00595c26  add esp, 0xc 
00595c29  lea edx, [ebp - 0x8c] 
00595c2f  push edx 
00595c30  lea eax, [ebp - 0x88] 
00595c36  push eax 
00595c37  lea ecx, [ebp - 0x84] 
00595c3d  push ecx 
00595c3e  lea edx, [ebp - 0x80] 
00595c41  push edx 
00595c42  lea eax, [ebp - 0x7c] 
00595c45  push eax 
00595c46  lea ecx, [ebp - 0x78] 
00595c49  push ecx 
00595c4a  lea edx, [ebp - 0x74] 
00595c4d  push edx 
00595c4e  push 7 
00595c50  call dword ptr [0x5ea300] __vbaFreeObjList
00595c56  add esp, 0x20 
00595c59  lea eax, [ebp - 0xdc] 
00595c5f  push eax 
00595c60  lea ecx, [ebp - 0xcc] 
00595c66  push ecx 
00595c67  lea edx, [ebp - 0xbc] 
00595c6d  push edx 
00595c6e  lea eax, [ebp - 0xac] 
00595c74  push eax 
00595c75  lea ecx, [ebp - 0x9c] 
00595c7b  push ecx 
00595c7c  push 5 
00595c7e  call dword ptr [0x5ea2f0] __vbaFreeVarList
00595c84  add esp, 0x18 
00595c87  ret  
00595c88  lea edx, [ebp - 0x150] 
00595c8e  push edx 
00595c8f  lea eax, [ebp - 0x140] 
00595c95  push eax 
00595c96  push 2 
00595c98  call dword ptr [0x5ea2f0] __vbaFreeVarList
00595c9e  mov esi, dword ptr [0x5ea2d8] 
00595ca4  add esp, 0xc 
00595ca7  lea ecx, [ebp - 0x34] 
00595caa  call esi 
00595cac  lea ecx, [ebp - 0x44] 
00595caf  call esi 
00595cb1  lea ecx, [ebp - 0x58] 
00595cb4  call esi 
00595cb6  lea ecx, [ebp - 0x68] 
00595cb9  jmp esi 
00595cbb  ret  
00595cbc  mov eax, dword ptr [ebp + 8] 
00595cbf  mov ecx, dword ptr [eax] 
00595cc1  push eax 
00595cc2  call dword ptr [ecx + 8] 
00595cc5  mov ecx, dword ptr [ebp - 0x14] 
00595cc8  mov eax, dword ptr [ebp - 4] 
00595ccb  pop edi 
00595ccc  pop esi 
00595ccd  mov dword ptr fs:[0], ecx 
00595cd4  pop ebx 
00595cd5  mov esp, ebp 
00595cd7  pop ebp 
00595cd8  ret 4 
00595cdb  call dword ptr [0x5ea458] __vbaErrorOverflow
00595ce1  nop  
00595ce2  nop  
00595ce3  nop  
00595ce4  nop  
00595ce5  nop  
00595ce6  nop  
00595ce7  nop  
00595ce8  nop  
00595ce9  nop  
00595cea  nop  
00595ceb  nop  
00595cec  nop  
00595ced  nop  
00595cee  nop  
00595cef  nop  
