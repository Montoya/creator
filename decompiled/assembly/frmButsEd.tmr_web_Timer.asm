00571030  push ebp 
00571031  mov ebp, esp 
00571033  sub esp, 0xc 
00571036  push 0x402376 
0057103b  mov eax, dword ptr fs:[0] 
00571041  push eax 
00571042  mov dword ptr fs:[0], esp 
00571049  sub esp, 0xb0 
0057104f  push ebx 
00571050  push esi 
00571051  mov esi, dword ptr [ebp + 8] 
00571054  push edi 
00571055  mov eax, esi 
00571057  and esi, 0xfffffffe 
0057105a  mov ecx, dword ptr [esi] 
0057105c  mov dword ptr [ebp - 0xc], esp 
0057105f  and eax, 1 
00571062  mov dword ptr [ebp - 8], 0x401498 
00571069  push esi 
0057106a  mov dword ptr [ebp - 4], eax 
0057106d  mov dword ptr [ebp + 8], esi 
00571070  call dword ptr [ecx + 4] 
00571073  mov edx, dword ptr [esi + 0xf0] 
00571079  xor ebx, ebx 
0057107b  mov dword ptr [ebp - 0x18], ebx 
0057107e  mov dword ptr [ebp - 0x1c], ebx 
00571081  mov dword ptr [ebp - 0x20], ebx 
00571084  mov dword ptr [ebp - 0x24], ebx 
00571087  mov dword ptr [ebp - 0x28], ebx 
0057108a  mov dword ptr [ebp - 0x2c], ebx 
0057108d  mov dword ptr [ebp - 0x30], ebx 
00571090  mov dword ptr [ebp - 0x34], ebx 
00571093  mov dword ptr [ebp - 0x38], ebx 
00571096  mov dword ptr [ebp - 0x48], ebx 
00571099  mov dword ptr [ebp - 0x58], ebx 
0057109c  mov dword ptr [ebp - 0x68], ebx 
0057109f  mov eax, dword ptr [edx + 0x24] 
005710a2  mov word ptr [eax + 2], 2 
005710a8  mov ecx, dword ptr [esi + 0xf0] 
005710ae  mov edx, dword ptr [ecx + 0x24] 
005710b1  mov word ptr [edx + 4], 3 
005710b7  mov eax, dword ptr [esi + 0xf0] 
005710bd  mov ecx, dword ptr [eax + 0x24] 
005710c0  mov word ptr [ecx + 6], 4 
005710c6  mov edx, dword ptr [esi + 0xf0] 
005710cc  mov eax, dword ptr [edx + 0x24] 
005710cf  mov word ptr [eax + 8], 5 
005710d5  mov ecx, dword ptr [esi + 0xf0] 
005710db  mov edx, dword ptr [ecx + 0x24] 
005710de  mov word ptr [edx + 0xa], 6 
005710e4  mov eax, dword ptr [esi + 0xf0] 
005710ea  mov ecx, dword ptr [eax + 0x24] 
005710ed  mov word ptr [ecx + 0xc], 7 
005710f3  mov edx, dword ptr [esi + 0xf0] 
005710f9  mov eax, dword ptr [edx + 0x24] 
005710fc  mov word ptr [eax + 0xe], 8 
00571102  mov ecx, dword ptr [esi + 0xf0] 
00571108  mov edx, dword ptr [ecx + 0x24] 
0057110b  mov word ptr [edx + 0x10], 9 
00571111  mov eax, dword ptr [esi + 0xf0] 
00571117  mov ecx, dword ptr [eax + 0x24] 
0057111a  mov word ptr [ecx + 0x12], 0xa 
00571120  mov edx, dword ptr [esi + 0xf0] 
00571126  mov eax, dword ptr [edx + 0x24] 
00571129  mov word ptr [eax + 0x14], 0xb 
0057112f  mov ecx, dword ptr [esi + 0xf0] 
00571135  mov edx, dword ptr [ecx + 0x24] 
00571138  mov word ptr [edx + 0x16], 0xc 
0057113e  mov eax, dword ptr [esi] 
00571140  push esi 
00571141  call dword ptr [eax + 0x310] 
00571147  mov edi, dword ptr [0x5ea358] 
0057114d  push eax 
0057114e  lea ecx, [ebp - 0x20] 
00571151  push ecx 
00571152  call edi 
00571154  mov edx, dword ptr [eax] 
00571156  lea ecx, [ebp - 0x18] 
00571159  push ecx 
0057115a  push eax 
0057115b  mov dword ptr [ebp - 0x74], eax 
0057115e  call dword ptr [edx + 0x70] 
00571161  cmp eax, ebx 
00571163  jge 0x571177 
00571165  mov edx, dword ptr [ebp - 0x74] 
00571168  push 0x70 
0057116a  push 0x40e0fc 
0057116f  push edx 
00571170  push eax 
00571171  call dword ptr [0x5ea324] __vbaHresultCheckObj
00571177  mov eax, dword ptr [ebp - 0x18] 
0057117a  push eax 
0057117b  call dword ptr [0x5ea518] rtcR8ValFromBstr
00571181  call dword ptr [0x5ea384] __vbaFpR8
00571187  fcomp qword ptr [0x401298] 
0057118d  mov dword ptr [ebp - 0xb0], 1 
00571197  fnstsw ax 
00571199  test ah, 1 
0057119c  jne 0x5711a4 
0057119e  mov dword ptr [ebp - 0xb0], ebx 
005711a4  lea ecx, [ebp - 0x18] 
005711a7  call dword ptr [0x5ea510] __vbaFreeStr
005711ad  lea ecx, [ebp - 0x20] 
005711b0  call dword ptr [0x5ea514] __vbaFreeObj
005711b6  mov eax, dword ptr [ebp - 0xb0] 
005711bc  neg eax 
005711be  test ax, ax 
005711c1  je 0x571576 
005711c7  mov ecx, dword ptr [esi] 
005711c9  push esi 
005711ca  call dword ptr [ecx + 0x310] 
005711d0  push eax 
005711d1  lea edx, [ebp - 0x20] 
005711d4  push edx 
005711d5  call edi 
005711d7  mov ecx, dword ptr [eax] 
005711d9  lea edx, [ebp - 0x18] 
005711dc  push edx 
005711dd  push eax 
005711de  mov dword ptr [ebp - 0x74], eax 
005711e1  call dword ptr [ecx + 0x70] 
005711e4  cmp eax, ebx 
005711e6  jge 0x5711fa 
005711e8  mov ecx, dword ptr [ebp - 0x74] 
005711eb  push 0x70 
005711ed  push 0x40e0fc 
005711f2  push ecx 
005711f3  push eax 
005711f4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005711fa  mov edx, dword ptr [ebp - 0x18] 
005711fd  push edx 
005711fe  call dword ptr [0x5ea518] rtcR8ValFromBstr
00571204  fstp qword ptr [ebp - 0x70] 
00571207  mov eax, dword ptr [esi] 
00571209  push esi 
0057120a  call dword ptr [eax + 0x334] 
00571210  push eax 
00571211  lea ecx, [ebp - 0x38] 
00571214  push ecx 
00571215  call edi 
00571217  mov edx, dword ptr [esi] 
00571219  push 0x40c928 
0057121e  push ebx 
0057121f  push 4 
00571221  push esi 
00571222  mov dword ptr [ebp - 0x90], eax 
00571228  call dword ptr [edx + 0x3ac] 
0057122e  push eax 
0057122f  lea eax, [ebp - 0x24] 
00571232  push eax 
00571233  call edi 
00571235  push eax 
00571236  lea ecx, [ebp - 0x48] 
00571239  push ecx 
0057123a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00571240  add esp, 0x10 
00571243  push eax 
00571244  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057124a  push eax 
0057124b  lea edx, [ebp - 0x28] 
0057124e  push edx 
0057124f  call edi 
00571251  fld qword ptr [ebp - 0x70] 
00571254  mov dword ptr [ebp - 0x80], eax 
00571257  call dword ptr [0x5ea4cc] __vbaFpI4
0057125d  cmp eax, 0xd 
00571260  mov dword ptr [ebp - 0x7c], eax 
00571263  jb 0x57126e 
00571265  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
0057126b  mov eax, dword ptr [ebp - 0x7c] 
0057126e  mov ecx, dword ptr [esi + 0xf0] 
00571274  mov edx, dword ptr [ecx + 0x24] 
00571277  lea eax, [edx + eax*2] 
0057127a  lea edx, [ebp - 0x2c] 
0057127d  push edx 
0057127e  mov dword ptr [ebp - 0x60], eax 
00571281  mov eax, dword ptr [ebp - 0x80] 
00571284  lea edx, [ebp - 0x68] 
00571287  push edx 
00571288  mov dword ptr [ebp - 0x68], 0x4002 
0057128f  mov ecx, dword ptr [eax] 
00571291  push eax 
00571292  call dword ptr [ecx + 0x24] 
00571295  cmp eax, ebx 
00571297  jge 0x5712ab 
00571299  mov ecx, dword ptr [ebp - 0x80] 
0057129c  push 0x24 
0057129e  push 0x40c928 
005712a3  push ecx 
005712a4  push eax 
005712a5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005712ab  mov eax, dword ptr [ebp - 0x2c] 
005712ae  mov edx, dword ptr [eax] 
005712b0  lea ecx, [ebp - 0x30] 
005712b3  push ecx 
005712b4  push eax 
005712b5  mov dword ptr [ebp - 0x88], eax 
005712bb  call dword ptr [edx + 0x34] 
005712be  cmp eax, ebx 
005712c0  jge 0x5712d7 
005712c2  mov edx, dword ptr [ebp - 0x88] 
005712c8  push 0x34 
005712ca  push 0x40c970 
005712cf  push edx 
005712d0  push eax 
005712d1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005712d7  mov eax, dword ptr [ebp - 0x30] 
005712da  mov ecx, dword ptr [ebp - 0x90] 
005712e0  push eax 
005712e1  lea edx, [ebp - 0x34] 
005712e4  mov dword ptr [ebp - 0x30], ebx 
005712e7  mov ebx, dword ptr [ecx] 
005712e9  push edx 
005712ea  call edi 
005712ec  push eax 
005712ed  mov dword ptr [ebp - 0xb4], ebx 
005712f3  mov ebx, dword ptr [ebp - 0x90] 
005712f9  mov eax, dword ptr [ebp - 0xb4] 
005712ff  push ebx 
00571300  call dword ptr [eax + 0x5c] 
00571303  test eax, eax 
00571305  jge 0x571316 
00571307  push 0x5c 
00571309  push 0x40c980 
0057130e  push ebx 
0057130f  push eax 
00571310  call dword ptr [0x5ea324] __vbaHresultCheckObj
00571316  lea ecx, [ebp - 0x18] 
00571319  call dword ptr [0x5ea510] __vbaFreeStr
0057131f  lea ecx, [ebp - 0x38] 
00571322  push ecx 
00571323  lea edx, [ebp - 0x34] 
00571326  push edx 
00571327  lea eax, [ebp - 0x2c] 
0057132a  push eax 
0057132b  lea ecx, [ebp - 0x28] 
0057132e  push ecx 
0057132f  lea edx, [ebp - 0x24] 
00571332  push edx 
00571333  lea eax, [ebp - 0x20] 
00571336  push eax 
00571337  push 6 
00571339  call dword ptr [0x5ea300] __vbaFreeObjList
0057133f  add esp, 0x1c 
00571342  lea ecx, [ebp - 0x48] 
00571345  call dword ptr [0x5ea2d8] __vbaFreeVar
0057134b  mov ecx, dword ptr [esi] 
0057134d  push esi 
0057134e  call dword ptr [ecx + 0x310] 
00571354  push eax 
00571355  lea edx, [ebp - 0x20] 
00571358  push edx 
00571359  call edi 
0057135b  lea ecx, [ebp - 0x18] 
0057135e  mov ebx, eax 
00571360  mov eax, dword ptr [ebx] 
00571362  push ecx 
00571363  push ebx 
00571364  call dword ptr [eax + 0x70] 
00571367  test eax, eax 
00571369  jge 0x57137a 
0057136b  push 0x70 
0057136d  push 0x40e0fc 
00571372  push ebx 
00571373  push eax 
00571374  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057137a  mov edx, dword ptr [ebp - 0x18] 
0057137d  push edx 
0057137e  call dword ptr [0x5ea518] rtcR8ValFromBstr
00571384  fstp qword ptr [ebp - 0x70] 
00571387  mov eax, dword ptr [esi] 
00571389  push esi 
0057138a  call dword ptr [eax + 0x380] 
00571390  push eax 
00571391  lea ecx, [ebp - 0x38] 
00571394  push ecx 
00571395  call edi 
00571397  mov edx, dword ptr [esi] 
00571399  push 0x40c928 
0057139e  push 0 
005713a0  push 4 
005713a2  push esi 
005713a3  mov dword ptr [ebp - 0x90], eax 
005713a9  call dword ptr [edx + 0x3ac] 
005713af  push eax 
005713b0  lea eax, [ebp - 0x24] 
005713b3  push eax 
005713b4  call edi 
005713b6  push eax 
005713b7  lea ecx, [ebp - 0x48] 
005713ba  push ecx 
005713bb  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005713c1  add esp, 0x10 
005713c4  push eax 
005713c5  call dword ptr [0x5ea3d4] __vbaCastObjVar
005713cb  push eax 
005713cc  lea edx, [ebp - 0x28] 
005713cf  push edx 
005713d0  call edi 
005713d2  fld qword ptr [ebp - 0x70] 
005713d5  mov dword ptr [ebp - 0x80], eax 
005713d8  call dword ptr [0x5ea4cc] __vbaFpI4
005713de  mov ebx, eax 
005713e0  cmp ebx, 0xd 
005713e3  jb 0x5713eb 
005713e5  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
005713eb  mov eax, dword ptr [esi + 0xf0] 
005713f1  mov ecx, dword ptr [eax + 0x24] 
005713f4  lea edx, [ecx + ebx*2] 
005713f7  mov ebx, dword ptr [ebp - 0x80] 
005713fa  mov dword ptr [ebp - 0x60], edx 
005713fd  lea ecx, [ebp - 0x2c] 
00571400  push ecx 
00571401  lea edx, [ebp - 0x68] 
00571404  push edx 
00571405  mov dword ptr [ebp - 0x68], 0x4002 
0057140c  mov eax, dword ptr [ebx] 
0057140e  push ebx 
0057140f  call dword ptr [eax + 0x24] 
00571412  test eax, eax 
00571414  jge 0x571425 
00571416  push 0x24 
00571418  push 0x40c928 
0057141d  push ebx 
0057141e  push eax 
0057141f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00571425  mov eax, dword ptr [ebp - 0x2c] 
00571428  mov ecx, dword ptr [eax] 
0057142a  lea edx, [ebp - 0x30] 
0057142d  push edx 
0057142e  push eax 
0057142f  mov ebx, eax 
00571431  call dword ptr [ecx + 0x34] 
00571434  test eax, eax 
00571436  jge 0x571447 
00571438  push 0x34 
0057143a  push 0x40c970 
0057143f  push ebx 
00571440  push eax 
00571441  call dword ptr [0x5ea324] __vbaHresultCheckObj
00571447  mov eax, dword ptr [ebp - 0x30] 
0057144a  mov ecx, dword ptr [ebp - 0x90] 
00571450  push eax 
00571451  lea edx, [ebp - 0x34] 
00571454  mov dword ptr [ebp - 0x30], 0 
0057145b  mov ebx, dword ptr [ecx] 
0057145d  push edx 
0057145e  call edi 
00571460  push eax 
00571461  mov dword ptr [ebp - 0xb8], ebx 
00571467  mov ebx, dword ptr [ebp - 0x90] 
0057146d  mov eax, dword ptr [ebp - 0xb8] 
00571473  push ebx 
00571474  call dword ptr [eax + 0x5c] 
00571477  test eax, eax 
00571479  jge 0x57148a 
0057147b  push 0x5c 
0057147d  push 0x40c980 
00571482  push ebx 
00571483  push eax 
00571484  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057148a  lea ecx, [ebp - 0x18] 
0057148d  call dword ptr [0x5ea510] __vbaFreeStr
00571493  lea ecx, [ebp - 0x38] 
00571496  push ecx 
00571497  lea edx, [ebp - 0x34] 
0057149a  push edx 
0057149b  lea eax, [ebp - 0x2c] 
0057149e  push eax 
0057149f  lea ecx, [ebp - 0x28] 
005714a2  push ecx 
005714a3  lea edx, [ebp - 0x24] 
005714a6  push edx 
005714a7  lea eax, [ebp - 0x20] 
005714aa  push eax 
005714ab  push 6 
005714ad  call dword ptr [0x5ea300] __vbaFreeObjList
005714b3  add esp, 0x1c 
005714b6  lea ecx, [ebp - 0x48] 
005714b9  call dword ptr [0x5ea2d8] __vbaFreeVar
005714bf  mov ecx, dword ptr [esi] 
005714c1  push esi 
005714c2  call dword ptr [ecx + 0x310] 
005714c8  push eax 
005714c9  lea edx, [ebp - 0x24] 
005714cc  push edx 
005714cd  call edi 
005714cf  mov ebx, eax 
005714d1  mov eax, dword ptr [esi] 
005714d3  push esi 
005714d4  call dword ptr [eax + 0x310] 
005714da  push eax 
005714db  lea ecx, [ebp - 0x20] 
005714de  push ecx 
005714df  call edi 
005714e1  mov esi, eax 
005714e3  mov edx, dword ptr [esi] 
005714e5  lea eax, [ebp - 0x18] 
005714e8  push eax 
005714e9  push esi 
005714ea  call dword ptr [edx + 0x70] 
005714ed  test eax, eax 
005714ef  jge 0x571500 
005714f1  push 0x70 
005714f3  push 0x40e0fc 
005714f8  push esi 
005714f9  push eax 
005714fa  call dword ptr [0x5ea324] __vbaHresultCheckObj
00571500  mov ecx, dword ptr [ebp - 0x18] 
00571503  mov esi, dword ptr [ebx] 
00571505  push ecx 
00571506  call dword ptr [0x5ea518] rtcR8ValFromBstr
0057150c  fsub qword ptr [0x401258] 
00571512  sub esp, 8 
00571515  fnstsw ax 
00571517  test al, 0xd 
00571519  jne 0x5718af 
0057151f  fstp qword ptr [esp] 
00571522  call dword ptr [0x5ea3ec] __vbaStrR8
00571528  mov edx, eax 
0057152a  lea ecx, [ebp - 0x1c] 
0057152d  call dword ptr [0x5ea4e8] __vbaStrMove
00571533  push eax 
00571534  push ebx 
00571535  call dword ptr [esi + 0x74] 
00571538  test eax, eax 
0057153a  jge 0x57154b 
0057153c  push 0x74 
0057153e  push 0x40e0fc 
00571543  push ebx 
00571544  push eax 
00571545  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057154b  lea edx, [ebp - 0x1c] 
0057154e  push edx 
0057154f  lea eax, [ebp - 0x18] 
00571552  push eax 
00571553  push 2 
00571555  call dword ptr [0x5ea484] __vbaFreeStrList
0057155b  add esp, 0xc 
0057155e  lea ecx, [ebp - 0x24] 
00571561  push ecx 
00571562  lea edx, [ebp - 0x20] 
00571565  push edx 
00571566  push 2 
00571568  call dword ptr [0x5ea300] __vbaFreeObjList
0057156e  add esp, 0xc 
00571571  jmp 0x571832 
00571576  mov eax, dword ptr [esi] 
00571578  push esi 
00571579  call dword ptr [eax + 0x310] 
0057157f  push eax 
00571580  lea ecx, [ebp - 0x20] 
00571583  push ecx 
00571584  call edi 
00571586  mov edx, dword ptr [eax] 
00571588  push ebx 
00571589  mov dword ptr [ebp - 0x74], eax 
0057158c  mov dword ptr [ebp - 0xbc], edx 
00571592  call dword ptr [0x5ea2b8] __vbaStrI2
00571598  mov edx, eax 
0057159a  lea ecx, [ebp - 0x18] 
0057159d  call dword ptr [0x5ea4e8] __vbaStrMove
005715a3  mov ebx, dword ptr [ebp - 0x74] 
005715a6  mov edx, dword ptr [ebp - 0xbc] 
005715ac  push eax 
005715ad  push ebx 
005715ae  call dword ptr [edx + 0x74] 
005715b1  test eax, eax 
005715b3  jge 0x5715c4 
005715b5  push 0x74 
005715b7  push 0x40e0fc 
005715bc  push ebx 
005715bd  push eax 
005715be  call dword ptr [0x5ea324] __vbaHresultCheckObj
005715c4  lea ecx, [ebp - 0x18] 
005715c7  call dword ptr [0x5ea510] __vbaFreeStr
005715cd  lea ecx, [ebp - 0x20] 
005715d0  call dword ptr [0x5ea514] __vbaFreeObj
005715d6  mov eax, dword ptr [esi] 
005715d8  push esi 
005715d9  call dword ptr [eax + 0x334] 
005715df  push eax 
005715e0  lea ecx, [ebp - 0x34] 
005715e3  push ecx 
005715e4  call edi 
005715e6  mov edx, dword ptr [esi] 
005715e8  push 0x40c928 
005715ed  push 0 
005715ef  push 4 
005715f1  push esi 
005715f2  mov dword ptr [ebp - 0x84], eax 
005715f8  call dword ptr [edx + 0x3ac] 
005715fe  push eax 
005715ff  lea eax, [ebp - 0x20] 
00571602  push eax 
00571603  call edi 
00571605  push eax 
00571606  lea ecx, [ebp - 0x48] 
00571609  push ecx 
0057160a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00571610  add esp, 0x10 
00571613  push eax 
00571614  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057161a  push eax 
0057161b  lea edx, [ebp - 0x24] 
0057161e  push edx 
0057161f  call edi 
00571621  lea ecx, [ebp - 0x28] 
00571624  push ecx 
00571625  lea edx, [ebp - 0x58] 
00571628  mov ebx, eax 
0057162a  push edx 
0057162b  mov dword ptr [ebp - 0x50], 1 
00571632  mov dword ptr [ebp - 0x58], 2 
00571639  mov eax, dword ptr [ebx] 
0057163b  push ebx 
0057163c  call dword ptr [eax + 0x24] 
0057163f  test eax, eax 
00571641  jge 0x571652 
00571643  push 0x24 
00571645  push 0x40c928 
0057164a  push ebx 
0057164b  push eax 
0057164c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00571652  mov eax, dword ptr [ebp - 0x28] 
00571655  mov ecx, dword ptr [eax] 
00571657  lea edx, [ebp - 0x2c] 
0057165a  push edx 
0057165b  push eax 
0057165c  mov ebx, eax 
0057165e  call dword ptr [ecx + 0x34] 
00571661  test eax, eax 
00571663  jge 0x571674 
00571665  push 0x34 
00571667  push 0x40c970 
0057166c  push ebx 
0057166d  push eax 
0057166e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00571674  mov eax, dword ptr [ebp - 0x2c] 
00571677  mov ecx, dword ptr [ebp - 0x84] 
0057167d  push eax 
0057167e  lea edx, [ebp - 0x30] 
00571681  mov dword ptr [ebp - 0x2c], 0 
00571688  mov ebx, dword ptr [ecx] 
0057168a  push edx 
0057168b  call edi 
0057168d  push eax 
0057168e  mov dword ptr [ebp - 0xc0], ebx 
00571694  mov ebx, dword ptr [ebp - 0x84] 
0057169a  mov eax, dword ptr [ebp - 0xc0] 
005716a0  push ebx 
005716a1  call dword ptr [eax + 0x5c] 
005716a4  test eax, eax 
005716a6  jge 0x5716b7 
005716a8  push 0x5c 
005716aa  push 0x40c980 
005716af  push ebx 
005716b0  push eax 
005716b1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005716b7  lea ecx, [ebp - 0x34] 
005716ba  push ecx 
005716bb  lea edx, [ebp - 0x30] 
005716be  push edx 
005716bf  lea eax, [ebp - 0x28] 
005716c2  push eax 
005716c3  lea ecx, [ebp - 0x24] 
005716c6  push ecx 
005716c7  lea edx, [ebp - 0x20] 
005716ca  push edx 
005716cb  push 5 
005716cd  call dword ptr [0x5ea300] __vbaFreeObjList
005716d3  add esp, 0x18 
005716d6  lea eax, [ebp - 0x58] 
005716d9  push eax 
005716da  lea ecx, [ebp - 0x48] 
005716dd  push ecx 
005716de  push 2 
005716e0  call dword ptr [0x5ea2f0] __vbaFreeVarList
005716e6  mov edx, dword ptr [esi] 
005716e8  add esp, 0xc 
005716eb  push esi 
005716ec  call dword ptr [edx + 0x380] 
005716f2  push eax 
005716f3  lea eax, [ebp - 0x34] 
005716f6  push eax 
005716f7  call edi 
005716f9  mov ecx, dword ptr [esi] 
005716fb  push 0x40c928 
00571700  push 0 
00571702  push 4 
00571704  push esi 
00571705  mov dword ptr [ebp - 0x84], eax 
0057170b  call dword ptr [ecx + 0x3ac] 
00571711  push eax 
00571712  lea edx, [ebp - 0x20] 
00571715  push edx 
00571716  call edi 
00571718  push eax 
00571719  lea eax, [ebp - 0x48] 
0057171c  push eax 
0057171d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00571723  add esp, 0x10 
00571726  push eax 
00571727  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057172d  push eax 
0057172e  lea ecx, [ebp - 0x24] 
00571731  push ecx 
00571732  call edi 
00571734  mov ebx, eax 
00571736  lea eax, [ebp - 0x28] 
00571739  push eax 
0057173a  lea ecx, [ebp - 0x58] 
0057173d  push ecx 
0057173e  mov dword ptr [ebp - 0x50], 1 
00571745  mov dword ptr [ebp - 0x58], 2 
0057174c  mov edx, dword ptr [ebx] 
0057174e  push ebx 
0057174f  call dword ptr [edx + 0x24] 
00571752  test eax, eax 
00571754  jge 0x571765 
00571756  push 0x24 
00571758  push 0x40c928 
0057175d  push ebx 
0057175e  push eax 
0057175f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00571765  mov eax, dword ptr [ebp - 0x28] 
00571768  mov edx, dword ptr [eax] 
0057176a  lea ecx, [ebp - 0x2c] 
0057176d  push ecx 
0057176e  push eax 
0057176f  mov ebx, eax 
00571771  call dword ptr [edx + 0x34] 
00571774  test eax, eax 
00571776  jge 0x571787 
00571778  push 0x34 
0057177a  push 0x40c970 
0057177f  push ebx 
00571780  push eax 
00571781  call dword ptr [0x5ea324] __vbaHresultCheckObj
00571787  mov eax, dword ptr [ebp - 0x2c] 
0057178a  mov edx, dword ptr [ebp - 0x84] 
00571790  push eax 
00571791  lea eax, [ebp - 0x30] 
00571794  mov dword ptr [ebp - 0x2c], 0 
0057179b  mov ebx, dword ptr [edx] 
0057179d  push eax 
0057179e  call edi 
005717a0  mov dword ptr [ebp - 0xc4], ebx 
005717a6  mov ebx, dword ptr [ebp - 0x84] 
005717ac  mov ecx, dword ptr [ebp - 0xc4] 
005717b2  push eax 
005717b3  push ebx 
005717b4  call dword ptr [ecx + 0x5c] 
005717b7  test eax, eax 
005717b9  jge 0x5717ca 
005717bb  push 0x5c 
005717bd  push 0x40c980 
005717c2  push ebx 
005717c3  push eax 
005717c4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005717ca  lea edx, [ebp - 0x34] 
005717cd  push edx 
005717ce  lea eax, [ebp - 0x30] 
005717d1  push eax 
005717d2  lea ecx, [ebp - 0x28] 
005717d5  push ecx 
005717d6  lea edx, [ebp - 0x24] 
005717d9  push edx 
005717da  lea eax, [ebp - 0x20] 
005717dd  push eax 
005717de  push 5 
005717e0  call dword ptr [0x5ea300] __vbaFreeObjList
005717e6  add esp, 0x18 
005717e9  lea ecx, [ebp - 0x58] 
005717ec  push ecx 
005717ed  lea edx, [ebp - 0x48] 
005717f0  push edx 
005717f1  push 2 
005717f3  call dword ptr [0x5ea2f0] __vbaFreeVarList
005717f9  mov eax, dword ptr [esi] 
005717fb  add esp, 0xc 
005717fe  push esi 
005717ff  call dword ptr [eax + 0x310] 
00571805  push eax 
00571806  lea ecx, [ebp - 0x20] 
00571809  push ecx 
0057180a  call edi 
0057180c  mov esi, eax 
0057180e  mov edx, dword ptr [esi] 
00571810  push 0 
00571812  push esi 
00571813  call dword ptr [edx + 0x5c] 
00571816  test eax, eax 
00571818  jge 0x571829 
0057181a  push 0x5c 
0057181c  push 0x40e0fc 
00571821  push esi 
00571822  push eax 
00571823  call dword ptr [0x5ea324] __vbaHresultCheckObj
00571829  lea ecx, [ebp - 0x20] 
0057182c  call dword ptr [0x5ea514] __vbaFreeObj
00571832  mov dword ptr [ebp - 4], 0 
00571839  wait  
0057183a  push 0x571890 
0057183f  jmp 0x57188f 
00571841  lea eax, [ebp - 0x1c] 
00571844  push eax 
00571845  lea ecx, [ebp - 0x18] 
00571848  push ecx 
00571849  push 2 
0057184b  call dword ptr [0x5ea484] __vbaFreeStrList
00571851  add esp, 0xc 
00571854  lea edx, [ebp - 0x38] 
00571857  push edx 
00571858  lea eax, [ebp - 0x34] 
0057185b  push eax 
0057185c  lea ecx, [ebp - 0x30] 
0057185f  push ecx 
00571860  lea edx, [ebp - 0x2c] 
00571863  push edx 
00571864  lea eax, [ebp - 0x28] 
00571867  push eax 
00571868  lea ecx, [ebp - 0x24] 
0057186b  push ecx 
0057186c  lea edx, [ebp - 0x20] 
0057186f  push edx 
00571870  push 7 
00571872  call dword ptr [0x5ea300] __vbaFreeObjList
00571878  add esp, 0x20 
0057187b  lea eax, [ebp - 0x58] 
0057187e  push eax 
0057187f  lea ecx, [ebp - 0x48] 
00571882  push ecx 
00571883  push 2 
00571885  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057188b  add esp, 0xc 
0057188e  ret  
0057188f  ret  
00571890  mov eax, dword ptr [ebp + 8] 
00571893  mov edx, dword ptr [eax] 
00571895  push eax 
00571896  call dword ptr [edx + 8] 
00571899  mov ecx, dword ptr [ebp - 0x14] 
0057189c  mov eax, dword ptr [ebp - 4] 
0057189f  pop edi 
005718a0  pop esi 
005718a1  mov dword ptr fs:[0], ecx 
005718a8  pop ebx 
005718a9  mov esp, ebp 
005718ab  pop ebp 
005718ac  ret 4 
005718af  jmp 0x40237c 
005718b4  nop  
005718b5  nop  
005718b6  nop  
005718b7  nop  
005718b8  nop  
005718b9  nop  
005718ba  nop  
005718bb  nop  
005718bc  nop  
005718bd  nop  
005718be  nop  
005718bf  nop  
