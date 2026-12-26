005dcd10  push ebp 
005dcd11  mov ebp, esp 
005dcd13  sub esp, 0xc 
005dcd16  push 0x402376 
005dcd1b  mov eax, dword ptr fs:[0] 
005dcd21  push eax 
005dcd22  mov dword ptr fs:[0], esp 
005dcd29  sub esp, 0x94 
005dcd2f  push ebx 
005dcd30  push esi 
005dcd31  mov esi, dword ptr [ebp + 8] 
005dcd34  push edi 
005dcd35  mov eax, esi 
005dcd37  and esi, 0xfffffffe 
005dcd3a  mov ecx, dword ptr [esi] 
005dcd3c  mov dword ptr [ebp - 0xc], esp 
005dcd3f  and eax, 1 
005dcd42  mov dword ptr [ebp - 8], 0x402320 
005dcd49  push esi 
005dcd4a  mov dword ptr [ebp - 4], eax 
005dcd4d  mov dword ptr [ebp + 8], esi 
005dcd50  call dword ptr [ecx + 4] 
005dcd53  xor edi, edi 
005dcd55  push 0x5e017c 
005dcd5a  lea edx, [ebp - 0x64] 
005dcd5d  mov dword ptr [ebp - 0x64], edi 
005dcd60  push edx 
005dcd61  mov dword ptr [ebp - 0x18], edi 
005dcd64  mov dword ptr [ebp - 0x1c], edi 
005dcd67  mov dword ptr [ebp - 0x20], edi 
005dcd6a  mov dword ptr [ebp - 0x24], edi 
005dcd6d  mov dword ptr [ebp - 0x28], edi 
005dcd70  mov dword ptr [ebp - 0x2c], edi 
005dcd73  mov dword ptr [ebp - 0x30], edi 
005dcd76  mov dword ptr [ebp - 0x34], edi 
005dcd79  mov dword ptr [ebp - 0x44], edi 
005dcd7c  mov dword ptr [ebp - 0x54], edi 
005dcd7f  mov dword ptr [ebp - 0x5c], 1 
005dcd86  mov dword ptr [ebp - 0x64], 0x8002 
005dcd8d  call dword ptr [0x5ea3c0] __vbaVarTstEq
005dcd93  test ax, ax 
005dcd96  je 0x5dcdbd 
005dcd98  mov edx, 0x413434 
005dcd9d  lea ecx, [ebp - 0x18] 
005dcda0  call dword ptr [0x5ea474] __vbaStrCopy
005dcda6  lea eax, [ebp - 0x18] 
005dcda9  push eax 
005dcdaa  call 0x5b0550 
005dcdaf  lea ecx, [ebp - 0x18] 
005dcdb2  call dword ptr [0x5ea510] __vbaFreeStr
005dcdb8  jmp 0x5dd29a 
005dcdbd  cmp dword ptr [0x5e0574], edi 
005dcdc3  jne 0x5dcdd5 
005dcdc5  push 0x5e0574 
005dcdca  push 0x402f1c 
005dcdcf  call dword ptr [0x5ea460] __vbaNew2
005dcdd5  mov ebx, dword ptr [0x5e0574] 
005dcddb  mov edx, 0x5e04a8 
005dcde0  lea ecx, [ebp - 0x44] 
005dcde3  call dword ptr [0x5ea4d0] __vbaVarCopy
005dcde9  mov ecx, dword ptr [ebx] 
005dcdeb  lea edx, [ebp - 0x44] 
005dcdee  push edx 
005dcdef  push ebx 
005dcdf0  call dword ptr [ecx + 0x6fc] 
005dcdf6  cmp eax, edi 
005dcdf8  jge 0x5dce0c 
005dcdfa  push 0x6fc 
005dcdff  push 0x40cbb8 
005dce04  push ebx 
005dce05  push eax 
005dce06  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dce0c  lea ecx, [ebp - 0x44] 
005dce0f  call dword ptr [0x5ea2d8] __vbaFreeVar
005dce15  mov eax, dword ptr [esi] 
005dce17  push esi 
005dce18  call dword ptr [eax + 0x308] 
005dce1e  mov edi, dword ptr [0x5ea358] 
005dce24  push eax 
005dce25  lea ecx, [ebp - 0x2c] 
005dce28  push ecx 
005dce29  call edi 
005dce2b  mov ecx, dword ptr [ebp + 0xc] 
005dce2e  mov ebx, eax 
005dce30  mov edx, dword ptr [ebx] 
005dce32  lea eax, [ebp - 0x30] 
005dce35  push eax 
005dce36  xor eax, eax 
005dce38  mov ax, word ptr [ecx] 
005dce3b  push eax 
005dce3c  push ebx 
005dce3d  call dword ptr [edx + 0x40] 
005dce40  test eax, eax 
005dce42  jge 0x5dce53 
005dce44  push 0x40 
005dce46  push 0x40dadc 
005dce4b  push ebx 
005dce4c  push eax 
005dce4d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dce53  mov ecx, dword ptr [ebp - 0x30] 
005dce56  mov edx, dword ptr [esi] 
005dce58  push 0x40c928 
005dce5d  push 0 
005dce5f  push 4 
005dce61  push esi 
005dce62  mov dword ptr [ebp - 0x80], ecx 
005dce65  call dword ptr [edx + 0x320] 
005dce6b  push eax 
005dce6c  lea eax, [ebp - 0x1c] 
005dce6f  push eax 
005dce70  call edi 
005dce72  push eax 
005dce73  lea ecx, [ebp - 0x44] 
005dce76  push ecx 
005dce77  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005dce7d  add esp, 0x10 
005dce80  push eax 
005dce81  call dword ptr [0x5ea3d4] __vbaCastObjVar
005dce87  push eax 
005dce88  lea edx, [ebp - 0x20] 
005dce8b  push edx 
005dce8c  call edi 
005dce8e  lea ecx, [ebp - 0x24] 
005dce91  push ecx 
005dce92  lea edx, [ebp - 0x54] 
005dce95  mov ebx, eax 
005dce97  push edx 
005dce98  mov dword ptr [ebp - 0x4c], 6 
005dce9f  mov dword ptr [ebp - 0x54], 2 
005dcea6  mov eax, dword ptr [ebx] 
005dcea8  push ebx 
005dcea9  call dword ptr [eax + 0x24] 
005dceac  test eax, eax 
005dceae  jge 0x5dcebf 
005dceb0  push 0x24 
005dceb2  push 0x40c928 
005dceb7  push ebx 
005dceb8  push eax 
005dceb9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dcebf  mov eax, dword ptr [ebp - 0x24] 
005dcec2  mov ecx, dword ptr [eax] 
005dcec4  lea edx, [ebp - 0x28] 
005dcec7  push edx 
005dcec8  push eax 
005dcec9  mov ebx, eax 
005dcecb  call dword ptr [ecx + 0x34] 
005dcece  test eax, eax 
005dced0  jge 0x5dcee1 
005dced2  push 0x34 
005dced4  push 0x40c970 
005dced9  push ebx 
005dceda  push eax 
005dcedb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dcee1  mov eax, dword ptr [ebp - 0x28] 
005dcee4  mov ecx, dword ptr [ebp - 0x80] 
005dcee7  push eax 
005dcee8  lea edx, [ebp - 0x34] 
005dceeb  mov dword ptr [ebp - 0x28], 0 
005dcef2  mov ebx, dword ptr [ecx] 
005dcef4  push edx 
005dcef5  call edi 
005dcef7  push eax 
005dcef8  mov dword ptr [ebp - 0x9c], ebx 
005dcefe  mov ebx, dword ptr [ebp - 0x80] 
005dcf01  mov eax, dword ptr [ebp - 0x9c] 
005dcf07  push ebx 
005dcf08  call dword ptr [eax + 0x5c] 
005dcf0b  test eax, eax 
005dcf0d  jge 0x5dcf1e 
005dcf0f  push 0x5c 
005dcf11  push 0x40c980 
005dcf16  push ebx 
005dcf17  push eax 
005dcf18  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dcf1e  lea ecx, [ebp - 0x30] 
005dcf21  push ecx 
005dcf22  lea edx, [ebp - 0x34] 
005dcf25  push edx 
005dcf26  lea eax, [ebp - 0x2c] 
005dcf29  push eax 
005dcf2a  lea ecx, [ebp - 0x24] 
005dcf2d  push ecx 
005dcf2e  lea edx, [ebp - 0x20] 
005dcf31  push edx 
005dcf32  lea eax, [ebp - 0x1c] 
005dcf35  push eax 
005dcf36  push 6 
005dcf38  call dword ptr [0x5ea300] __vbaFreeObjList
005dcf3e  add esp, 0x1c 
005dcf41  lea ecx, [ebp - 0x54] 
005dcf44  push ecx 
005dcf45  lea edx, [ebp - 0x44] 
005dcf48  push edx 
005dcf49  push 2 
005dcf4b  call dword ptr [0x5ea2f0] __vbaFreeVarList
005dcf51  mov eax, dword ptr [esi] 
005dcf53  add esp, 0xc 
005dcf56  push esi 
005dcf57  call dword ptr [eax + 0x304] 
005dcf5d  push eax 
005dcf5e  lea ecx, [ebp - 0x2c] 
005dcf61  push ecx 
005dcf62  call edi 
005dcf64  mov ecx, dword ptr [ebp + 0xc] 
005dcf67  mov ebx, eax 
005dcf69  mov edx, dword ptr [ebx] 
005dcf6b  lea eax, [ebp - 0x30] 
005dcf6e  push eax 
005dcf6f  xor eax, eax 
005dcf71  mov ax, word ptr [ecx] 
005dcf74  push eax 
005dcf75  push ebx 
005dcf76  call dword ptr [edx + 0x40] 
005dcf79  test eax, eax 
005dcf7b  jge 0x5dcf8c 
005dcf7d  push 0x40 
005dcf7f  push 0x40dadc 
005dcf84  push ebx 
005dcf85  push eax 
005dcf86  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dcf8c  mov ecx, dword ptr [ebp - 0x30] 
005dcf8f  mov edx, dword ptr [esi] 
005dcf91  push 0x40c928 
005dcf96  push 0 
005dcf98  push 4 
005dcf9a  push esi 
005dcf9b  mov dword ptr [ebp - 0x80], ecx 
005dcf9e  call dword ptr [edx + 0x320] 
005dcfa4  push eax 
005dcfa5  lea eax, [ebp - 0x1c] 
005dcfa8  push eax 
005dcfa9  call edi 
005dcfab  push eax 
005dcfac  lea ecx, [ebp - 0x44] 
005dcfaf  push ecx 
005dcfb0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005dcfb6  add esp, 0x10 
005dcfb9  push eax 
005dcfba  call dword ptr [0x5ea3d4] __vbaCastObjVar
005dcfc0  push eax 
005dcfc1  lea edx, [ebp - 0x20] 
005dcfc4  push edx 
005dcfc5  call edi 
005dcfc7  lea ecx, [ebp - 0x24] 
005dcfca  push ecx 
005dcfcb  lea edx, [ebp - 0x54] 
005dcfce  mov ebx, eax 
005dcfd0  push edx 
005dcfd1  mov dword ptr [ebp - 0x4c], 3 
005dcfd8  mov dword ptr [ebp - 0x54], 2 
005dcfdf  mov eax, dword ptr [ebx] 
005dcfe1  push ebx 
005dcfe2  call dword ptr [eax + 0x24] 
005dcfe5  test eax, eax 
005dcfe7  jge 0x5dcff8 
005dcfe9  push 0x24 
005dcfeb  push 0x40c928 
005dcff0  push ebx 
005dcff1  push eax 
005dcff2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dcff8  mov eax, dword ptr [ebp - 0x24] 
005dcffb  mov ecx, dword ptr [eax] 
005dcffd  lea edx, [ebp - 0x28] 
005dd000  push edx 
005dd001  push eax 
005dd002  mov ebx, eax 
005dd004  call dword ptr [ecx + 0x34] 
005dd007  test eax, eax 
005dd009  jge 0x5dd01a 
005dd00b  push 0x34 
005dd00d  push 0x40c970 
005dd012  push ebx 
005dd013  push eax 
005dd014  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd01a  mov eax, dword ptr [ebp - 0x28] 
005dd01d  mov ecx, dword ptr [ebp - 0x80] 
005dd020  push eax 
005dd021  lea edx, [ebp - 0x34] 
005dd024  mov dword ptr [ebp - 0x28], 0 
005dd02b  mov ebx, dword ptr [ecx] 
005dd02d  push edx 
005dd02e  call edi 
005dd030  push eax 
005dd031  mov dword ptr [ebp - 0xa0], ebx 
005dd037  mov ebx, dword ptr [ebp - 0x80] 
005dd03a  mov eax, dword ptr [ebp - 0xa0] 
005dd040  push ebx 
005dd041  call dword ptr [eax + 0x5c] 
005dd044  test eax, eax 
005dd046  jge 0x5dd057 
005dd048  push 0x5c 
005dd04a  push 0x40c980 
005dd04f  push ebx 
005dd050  push eax 
005dd051  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd057  lea ecx, [ebp - 0x30] 
005dd05a  push ecx 
005dd05b  lea edx, [ebp - 0x34] 
005dd05e  push edx 
005dd05f  lea eax, [ebp - 0x2c] 
005dd062  push eax 
005dd063  lea ecx, [ebp - 0x24] 
005dd066  push ecx 
005dd067  lea edx, [ebp - 0x20] 
005dd06a  push edx 
005dd06b  lea eax, [ebp - 0x1c] 
005dd06e  push eax 
005dd06f  push 6 
005dd071  call dword ptr [0x5ea300] __vbaFreeObjList
005dd077  add esp, 0x1c 
005dd07a  lea ecx, [ebp - 0x54] 
005dd07d  push ecx 
005dd07e  lea edx, [ebp - 0x44] 
005dd081  push edx 
005dd082  push 2 
005dd084  call dword ptr [0x5ea2f0] __vbaFreeVarList
005dd08a  mov eax, dword ptr [esi] 
005dd08c  add esp, 0xc 
005dd08f  push esi 
005dd090  call dword ptr [eax + 0x30c] 
005dd096  push eax 
005dd097  lea ecx, [ebp - 0x2c] 
005dd09a  push ecx 
005dd09b  call edi 
005dd09d  mov ecx, dword ptr [ebp + 0xc] 
005dd0a0  mov ebx, eax 
005dd0a2  mov edx, dword ptr [ebx] 
005dd0a4  lea eax, [ebp - 0x30] 
005dd0a7  push eax 
005dd0a8  xor eax, eax 
005dd0aa  mov ax, word ptr [ecx] 
005dd0ad  push eax 
005dd0ae  push ebx 
005dd0af  call dword ptr [edx + 0x40] 
005dd0b2  test eax, eax 
005dd0b4  jge 0x5dd0c5 
005dd0b6  push 0x40 
005dd0b8  push 0x40dadc 
005dd0bd  push ebx 
005dd0be  push eax 
005dd0bf  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd0c5  mov ecx, dword ptr [ebp - 0x30] 
005dd0c8  mov edx, dword ptr [esi] 
005dd0ca  push 0x40c928 
005dd0cf  push 0 
005dd0d1  push 4 
005dd0d3  push esi 
005dd0d4  mov dword ptr [ebp - 0x80], ecx 
005dd0d7  call dword ptr [edx + 0x320] 
005dd0dd  push eax 
005dd0de  lea eax, [ebp - 0x1c] 
005dd0e1  push eax 
005dd0e2  call edi 
005dd0e4  push eax 
005dd0e5  lea ecx, [ebp - 0x44] 
005dd0e8  push ecx 
005dd0e9  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005dd0ef  add esp, 0x10 
005dd0f2  push eax 
005dd0f3  call dword ptr [0x5ea3d4] __vbaCastObjVar
005dd0f9  push eax 
005dd0fa  lea edx, [ebp - 0x20] 
005dd0fd  push edx 
005dd0fe  call edi 
005dd100  lea ecx, [ebp - 0x24] 
005dd103  push ecx 
005dd104  lea edx, [ebp - 0x54] 
005dd107  mov ebx, eax 
005dd109  push edx 
005dd10a  mov dword ptr [ebp - 0x4c], 1 
005dd111  mov dword ptr [ebp - 0x54], 2 
005dd118  mov eax, dword ptr [ebx] 
005dd11a  push ebx 
005dd11b  call dword ptr [eax + 0x24] 
005dd11e  test eax, eax 
005dd120  jge 0x5dd131 
005dd122  push 0x24 
005dd124  push 0x40c928 
005dd129  push ebx 
005dd12a  push eax 
005dd12b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd131  mov eax, dword ptr [ebp - 0x24] 
005dd134  mov ecx, dword ptr [eax] 
005dd136  lea edx, [ebp - 0x28] 
005dd139  push edx 
005dd13a  push eax 
005dd13b  mov ebx, eax 
005dd13d  call dword ptr [ecx + 0x34] 
005dd140  test eax, eax 
005dd142  jge 0x5dd153 
005dd144  push 0x34 
005dd146  push 0x40c970 
005dd14b  push ebx 
005dd14c  push eax 
005dd14d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd153  mov eax, dword ptr [ebp - 0x28] 
005dd156  mov ecx, dword ptr [ebp - 0x80] 
005dd159  push eax 
005dd15a  lea edx, [ebp - 0x34] 
005dd15d  mov dword ptr [ebp - 0x28], 0 
005dd164  mov ebx, dword ptr [ecx] 
005dd166  push edx 
005dd167  call edi 
005dd169  push eax 
005dd16a  mov dword ptr [ebp - 0xa4], ebx 
005dd170  mov ebx, dword ptr [ebp - 0x80] 
005dd173  mov eax, dword ptr [ebp - 0xa4] 
005dd179  push ebx 
005dd17a  call dword ptr [eax + 0x5c] 
005dd17d  test eax, eax 
005dd17f  jge 0x5dd190 
005dd181  push 0x5c 
005dd183  push 0x40c980 
005dd188  push ebx 
005dd189  push eax 
005dd18a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd190  lea ecx, [ebp - 0x30] 
005dd193  push ecx 
005dd194  lea edx, [ebp - 0x34] 
005dd197  push edx 
005dd198  lea eax, [ebp - 0x2c] 
005dd19b  push eax 
005dd19c  lea ecx, [ebp - 0x24] 
005dd19f  push ecx 
005dd1a0  lea edx, [ebp - 0x20] 
005dd1a3  push edx 
005dd1a4  lea eax, [ebp - 0x1c] 
005dd1a7  push eax 
005dd1a8  push 6 
005dd1aa  call dword ptr [0x5ea300] __vbaFreeObjList
005dd1b0  add esp, 0x1c 
005dd1b3  lea ecx, [ebp - 0x54] 
005dd1b6  push ecx 
005dd1b7  lea edx, [ebp - 0x44] 
005dd1ba  push edx 
005dd1bb  push 2 
005dd1bd  call dword ptr [0x5ea2f0] __vbaFreeVarList
005dd1c3  mov eax, dword ptr [esi] 
005dd1c5  add esp, 0xc 
005dd1c8  push esi 
005dd1c9  call dword ptr [eax + 0x308] 
005dd1cf  push eax 
005dd1d0  lea ecx, [ebp - 0x1c] 
005dd1d3  push ecx 
005dd1d4  call edi 
005dd1d6  mov ecx, dword ptr [ebp + 0xc] 
005dd1d9  mov ebx, eax 
005dd1db  mov edx, dword ptr [ebx] 
005dd1dd  lea eax, [ebp - 0x20] 
005dd1e0  push eax 
005dd1e1  xor eax, eax 
005dd1e3  mov ax, word ptr [ecx] 
005dd1e6  push eax 
005dd1e7  push ebx 
005dd1e8  call dword ptr [edx + 0x40] 
005dd1eb  test eax, eax 
005dd1ed  jge 0x5dd1fe 
005dd1ef  push 0x40 
005dd1f1  push 0x40dadc 
005dd1f6  push ebx 
005dd1f7  push eax 
005dd1f8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd1fe  mov eax, dword ptr [ebp - 0x20] 
005dd201  mov ebx, dword ptr [eax] 
005dd203  push 0x64 
005dd205  mov dword ptr [ebp - 0x70], eax 
005dd208  call dword ptr [0x5ea2b8] __vbaStrI2
005dd20e  mov edx, eax 
005dd210  lea ecx, [ebp - 0x18] 
005dd213  call dword ptr [0x5ea4e8] __vbaStrMove
005dd219  mov dword ptr [ebp - 0xa8], ebx 
005dd21f  mov ebx, dword ptr [ebp - 0x70] 
005dd222  mov ecx, dword ptr [ebp - 0xa8] 
005dd228  push eax 
005dd229  push ebx 
005dd22a  call dword ptr [ecx + 0xbc] 
005dd230  test eax, eax 
005dd232  jge 0x5dd246 
005dd234  push 0xbc 
005dd239  push 0x40c980 
005dd23e  push ebx 
005dd23f  push eax 
005dd240  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd246  lea ecx, [ebp - 0x18] 
005dd249  call dword ptr [0x5ea510] __vbaFreeStr
005dd24f  lea edx, [ebp - 0x20] 
005dd252  push edx 
005dd253  lea eax, [ebp - 0x1c] 
005dd256  push eax 
005dd257  push 2 
005dd259  call dword ptr [0x5ea300] __vbaFreeObjList
005dd25f  mov ecx, dword ptr [esi] 
005dd261  add esp, 0xc 
005dd264  push esi 
005dd265  call dword ptr [ecx + 0x310] 
005dd26b  push eax 
005dd26c  lea edx, [ebp - 0x1c] 
005dd26f  push edx 
005dd270  call edi 
005dd272  mov esi, eax 
005dd274  mov eax, dword ptr [esi] 
005dd276  push -1 
005dd278  push esi 
005dd279  call dword ptr [eax + 0x5c] 
005dd27c  test eax, eax 
005dd27e  jge 0x5dd28f 
005dd280  push 0x5c 
005dd282  push 0x40e0fc 
005dd287  push esi 
005dd288  push eax 
005dd289  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd28f  lea ecx, [ebp - 0x1c] 
005dd292  call dword ptr [0x5ea514] __vbaFreeObj
005dd298  xor edi, edi 
005dd29a  mov dword ptr [ebp - 4], edi 
005dd29d  push 0x5dd2e9 
005dd2a2  jmp 0x5dd2e8 
005dd2a4  lea ecx, [ebp - 0x18] 
005dd2a7  call dword ptr [0x5ea510] __vbaFreeStr
005dd2ad  lea ecx, [ebp - 0x34] 
005dd2b0  push ecx 
005dd2b1  lea edx, [ebp - 0x30] 
005dd2b4  push edx 
005dd2b5  lea eax, [ebp - 0x2c] 
005dd2b8  push eax 
005dd2b9  lea ecx, [ebp - 0x28] 
005dd2bc  push ecx 
005dd2bd  lea edx, [ebp - 0x24] 
005dd2c0  push edx 
005dd2c1  lea eax, [ebp - 0x20] 
005dd2c4  push eax 
005dd2c5  lea ecx, [ebp - 0x1c] 
005dd2c8  push ecx 
005dd2c9  push 7 
005dd2cb  call dword ptr [0x5ea300] __vbaFreeObjList
005dd2d1  add esp, 0x20 
005dd2d4  lea edx, [ebp - 0x54] 
005dd2d7  push edx 
005dd2d8  lea eax, [ebp - 0x44] 
005dd2db  push eax 
005dd2dc  push 2 
005dd2de  call dword ptr [0x5ea2f0] __vbaFreeVarList
005dd2e4  add esp, 0xc 
005dd2e7  ret  
005dd2e8  ret  
005dd2e9  mov eax, dword ptr [ebp + 8] 
005dd2ec  mov ecx, dword ptr [eax] 
005dd2ee  push eax 
005dd2ef  call dword ptr [ecx + 8] 
005dd2f2  mov ecx, dword ptr [ebp - 0x14] 
005dd2f5  mov eax, dword ptr [ebp - 4] 
005dd2f8  pop edi 
005dd2f9  pop esi 
005dd2fa  mov dword ptr fs:[0], ecx 
005dd301  pop ebx 
005dd302  mov esp, ebp 
005dd304  pop ebp 
005dd305  ret 8 
005dd308  nop  
005dd309  nop  
005dd30a  nop  
005dd30b  nop  
005dd30c  nop  
005dd30d  nop  
005dd30e  nop  
005dd30f  nop  
