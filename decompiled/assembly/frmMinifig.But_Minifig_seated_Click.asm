00587ea0  push ebp 
00587ea1  mov ebp, esp 
00587ea3  sub esp, 0xc 
00587ea6  push 0x402376 
00587eab  mov eax, dword ptr fs:[0] 
00587eb1  push eax 
00587eb2  mov dword ptr fs:[0], esp 
00587eb9  sub esp, 0xd4 
00587ebf  push ebx 
00587ec0  push esi 
00587ec1  mov esi, dword ptr [ebp + 8] 
00587ec4  push edi 
00587ec5  mov eax, esi 
00587ec7  and esi, 0xfffffffe 
00587eca  mov ecx, dword ptr [esi] 
00587ecc  mov edi, 1 
00587ed1  mov dword ptr [ebp - 0xc], esp 
00587ed4  and eax, edi 
00587ed6  mov dword ptr [ebp - 8], 0x4017a8 
00587edd  push esi 
00587ede  mov dword ptr [ebp - 4], eax 
00587ee1  mov dword ptr [ebp + 8], esi 
00587ee4  call dword ptr [ecx + 4] 
00587ee7  mov edx, dword ptr [ebp + 0xc] 
00587eea  movsx eax, word ptr [edx] 
00587eed  xor ebx, ebx 
00587eef  sub eax, ebx 
00587ef1  mov dword ptr [ebp - 0x18], ebx 
00587ef4  mov dword ptr [ebp - 0x1c], ebx 
00587ef7  mov dword ptr [ebp - 0x20], ebx 
00587efa  mov dword ptr [ebp - 0x24], ebx 
00587efd  mov dword ptr [ebp - 0x28], ebx 
00587f00  mov dword ptr [ebp - 0x2c], ebx 
00587f03  mov dword ptr [ebp - 0x30], ebx 
00587f06  mov dword ptr [ebp - 0x34], ebx 
00587f09  mov dword ptr [ebp - 0x44], ebx 
00587f0c  mov dword ptr [ebp - 0x54], ebx 
00587f0f  mov dword ptr [ebp - 0x64], ebx 
00587f12  mov dword ptr [ebp - 0x74], ebx 
00587f15  mov dword ptr [ebp - 0x84], ebx 
00587f1b  je 0x588784 
00587f21  dec eax 
00587f22  jne 0x589020 
00587f28  push 0x5e017c 
00587f2d  lea eax, [ebp - 0x74] 
00587f30  push eax 
00587f31  mov dword ptr [ebp - 0x6c], edi 
00587f34  mov dword ptr [ebp - 0x74], 0x8002 
00587f3b  call dword ptr [0x5ea3c0] __vbaVarTstEq
00587f41  test ax, ax 
00587f44  je 0x587f6b 
00587f46  mov edx, 0x41017c 
00587f4b  lea ecx, [ebp - 0x18] 
00587f4e  call dword ptr [0x5ea474] __vbaStrCopy
00587f54  lea ecx, [ebp - 0x18] 
00587f57  push ecx 
00587f58  call 0x5b0550 
00587f5d  lea ecx, [ebp - 0x18] 
00587f60  call dword ptr [0x5ea510] __vbaFreeStr
00587f66  jmp 0x589020 
00587f6b  cmp dword ptr [0x5e0574], ebx 
00587f71  jne 0x587f83 
00587f73  push 0x5e0574 
00587f78  push 0x402f1c 
00587f7d  call dword ptr [0x5ea460] __vbaNew2
00587f83  mov edi, dword ptr [0x5e0574] 
00587f89  mov edx, 0x5e0438 
00587f8e  lea ecx, [ebp - 0x44] 
00587f91  call dword ptr [0x5ea4d0] __vbaVarCopy
00587f97  mov edx, dword ptr [edi] 
00587f99  lea eax, [ebp - 0x44] 
00587f9c  push eax 
00587f9d  push edi 
00587f9e  call dword ptr [edx + 0x6fc] 
00587fa4  cmp eax, ebx 
00587fa6  jge 0x587fba 
00587fa8  push 0x6fc 
00587fad  push 0x40cbb8 
00587fb2  push edi 
00587fb3  push eax 
00587fb4  call dword ptr [0x5ea324] __vbaHresultCheckObj
00587fba  lea ecx, [ebp - 0x44] 
00587fbd  call dword ptr [0x5ea2d8] __vbaFreeVar
00587fc3  cmp dword ptr [0x5e0588], ebx 
00587fc9  jne 0x587fdb 
00587fcb  push 0x5e0588 
00587fd0  push 0x4090f8 
00587fd5  call dword ptr [0x5ea460] __vbaNew2
00587fdb  mov edi, dword ptr [0x5e0588] 
00587fe1  mov ecx, dword ptr [edi] 
00587fe3  lea edx, [ebp - 0x44] 
00587fe6  push edx 
00587fe7  push edi 
00587fe8  call dword ptr [ecx + 0x754] 
00587fee  cmp eax, ebx 
00587ff0  jge 0x588004 
00587ff2  push 0x754 
00587ff7  push 0x40cc9c 
00587ffc  push edi 
00587ffd  push eax 
00587ffe  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588004  lea eax, [ebp - 0x44] 
00588007  push eax 
00588008  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058800e  mov dword ptr [ebp - 0x4c], eax 
00588011  mov eax, 8 
00588016  mov dword ptr [ebp - 0x54], eax 
00588019  mov dword ptr [ebp - 0x74], eax 
0058801c  mov eax, dword ptr [0x5e0588] 
00588021  cmp eax, ebx 
00588023  mov dword ptr [ebp - 0x6c], 0x40ff38 
0058802a  jne 0x588041 
0058802c  push 0x5e0588 
00588031  push 0x4090f8 
00588036  call dword ptr [0x5ea460] __vbaNew2
0058803c  mov eax, dword ptr [0x5e0588] 
00588041  mov edx, dword ptr [ebp - 0x54] 
00588044  sub esp, 0x10 
00588047  mov ecx, esp 
00588049  mov dword ptr [ecx], edx 
0058804b  mov edx, dword ptr [ebp - 0x50] 
0058804e  mov dword ptr [ecx + 4], edx 
00588051  mov edx, dword ptr [ebp - 0x4c] 
00588054  mov dword ptr [ecx + 8], edx 
00588057  mov edx, dword ptr [ebp - 0x48] 
0058805a  mov dword ptr [ecx + 0xc], edx 
0058805d  mov edx, dword ptr [ebp - 0x74] 
00588060  sub esp, 0x10 
00588063  mov ecx, esp 
00588065  mov dword ptr [ecx], edx 
00588067  mov edx, dword ptr [ebp - 0x70] 
0058806a  mov dword ptr [ecx + 4], edx 
0058806d  mov edx, dword ptr [ebp - 0x6c] 
00588070  mov dword ptr [ecx + 8], edx 
00588073  mov edx, dword ptr [ebp - 0x68] 
00588076  push 2 
00588078  push 0x1c 
0058807a  mov dword ptr [ecx + 0xc], edx 
0058807d  mov ecx, dword ptr [eax] 
0058807f  push eax 
00588080  call dword ptr [ecx + 0x34c] 
00588086  mov edi, dword ptr [0x5ea358] 
0058808c  push eax 
0058808d  lea edx, [ebp - 0x1c] 
00588090  push edx 
00588091  call edi 
00588093  push eax 
00588094  lea eax, [ebp - 0x64] 
00588097  push eax 
00588098  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058809e  add esp, 0x30 
005880a1  push eax 
005880a2  call dword ptr [0x5ea4a0] __vbaI4Var
005880a8  mov ebx, eax 
005880aa  dec ebx 
005880ab  neg ebx 
005880ad  sbb ebx, ebx 
005880af  inc ebx 
005880b0  lea ecx, [ebp - 0x1c] 
005880b3  neg ebx 
005880b5  call dword ptr [0x5ea514] __vbaFreeObj
005880bb  lea ecx, [ebp - 0x64] 
005880be  push ecx 
005880bf  lea edx, [ebp - 0x54] 
005880c2  push edx 
005880c3  lea eax, [ebp - 0x44] 
005880c6  push eax 
005880c7  push 3 
005880c9  call dword ptr [0x5ea2f0] __vbaFreeVarList
005880cf  add esp, 0x10 
005880d2  test bx, bx 
005880d5  je 0x588321 
005880db  mov eax, dword ptr [0x5e0588] 
005880e0  test eax, eax 
005880e2  jne 0x5880f4 
005880e4  push 0x5e0588 
005880e9  push 0x4090f8 
005880ee  call dword ptr [0x5ea460] __vbaNew2
005880f4  mov ebx, dword ptr [0x5e0588] 
005880fa  mov ecx, dword ptr [ebx] 
005880fc  lea edx, [ebp - 0x44] 
005880ff  push edx 
00588100  push ebx 
00588101  call dword ptr [ecx + 0x754] 
00588107  test eax, eax 
00588109  jge 0x58811d 
0058810b  push 0x754 
00588110  push 0x40cc9c 
00588115  push ebx 
00588116  push eax 
00588117  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058811d  lea eax, [ebp - 0x44] 
00588120  push eax 
00588121  call dword ptr [0x5ea2e8] __vbaStrVarMove
00588127  mov dword ptr [ebp - 0x4c], eax 
0058812a  mov eax, 8 
0058812f  mov dword ptr [ebp - 0x54], eax 
00588132  mov dword ptr [ebp - 0x74], eax 
00588135  mov eax, dword ptr [0x5e0588] 
0058813a  xor ebx, ebx 
0058813c  test eax, eax 
0058813e  mov dword ptr [ebp - 0x6c], 0x40ff38 
00588145  jne 0x58815c 
00588147  push 0x5e0588 
0058814c  push 0x4090f8 
00588151  call dword ptr [0x5ea460] __vbaNew2
00588157  mov eax, dword ptr [0x5e0588] 
0058815c  mov edx, dword ptr [ebp - 0x54] 
0058815f  sub esp, 0x10 
00588162  mov ecx, esp 
00588164  mov dword ptr [ecx], edx 
00588166  mov edx, dword ptr [ebp - 0x50] 
00588169  mov dword ptr [ecx + 4], edx 
0058816c  mov edx, dword ptr [ebp - 0x4c] 
0058816f  mov dword ptr [ecx + 8], edx 
00588172  mov edx, dword ptr [ebp - 0x48] 
00588175  mov dword ptr [ecx + 0xc], edx 
00588178  mov edx, dword ptr [ebp - 0x74] 
0058817b  sub esp, 0x10 
0058817e  mov ecx, esp 
00588180  mov dword ptr [ecx], edx 
00588182  mov edx, dword ptr [ebp - 0x70] 
00588185  mov dword ptr [ecx + 4], edx 
00588188  mov edx, dword ptr [ebp - 0x6c] 
0058818b  mov dword ptr [ecx + 8], edx 
0058818e  mov edx, dword ptr [ebp - 0x68] 
00588191  mov dword ptr [ecx + 0xc], edx 
00588194  sub esp, 0x10 
00588197  mov edx, esp 
00588199  mov ecx, 3 
0058819e  mov dword ptr [edx], ecx 
005881a0  mov ecx, dword ptr [ebp - 0x80] 
005881a3  mov dword ptr [edx + 4], ecx 
005881a6  mov ecx, dword ptr [ebp - 0x78] 
005881a9  push 3 
005881ab  mov dword ptr [edx + 8], ebx 
005881ae  push 0x1d 
005881b0  mov dword ptr [edx + 0xc], ecx 
005881b3  mov edx, dword ptr [eax] 
005881b5  push eax 
005881b6  call dword ptr [edx + 0x34c] 
005881bc  push eax 
005881bd  lea eax, [ebp - 0x1c] 
005881c0  push eax 
005881c1  call edi 
005881c3  push eax 
005881c4  call dword ptr [0x5ea2e4] __vbaLateIdCall
005881ca  add esp, 0x3c 
005881cd  lea ecx, [ebp - 0x1c] 
005881d0  call dword ptr [0x5ea514] __vbaFreeObj
005881d6  lea ecx, [ebp - 0x54] 
005881d9  push ecx 
005881da  lea edx, [ebp - 0x44] 
005881dd  push edx 
005881de  push 2 
005881e0  call dword ptr [0x5ea2f0] __vbaFreeVarList
005881e6  mov eax, dword ptr [esi] 
005881e8  add esp, 0xc 
005881eb  push esi 
005881ec  call dword ptr [eax + 0x318] 
005881f2  push eax 
005881f3  lea ecx, [ebp - 0x2c] 
005881f6  push ecx 
005881f7  call edi 
005881f9  mov ebx, eax 
005881fb  mov edx, dword ptr [ebx] 
005881fd  lea eax, [ebp - 0x30] 
00588200  push eax 
00588201  push 2 
00588203  push ebx 
00588204  call dword ptr [edx + 0x40] 
00588207  test eax, eax 
00588209  jge 0x58821a 
0058820b  push 0x40 
0058820d  push 0x40dadc 
00588212  push ebx 
00588213  push eax 
00588214  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058821a  mov ecx, dword ptr [ebp - 0x30] 
0058821d  mov edx, dword ptr [esi] 
0058821f  push 0x40c928 
00588224  push 0 
00588226  push 4 
00588228  push esi 
00588229  mov dword ptr [ebp - 0xa0], ecx 
0058822f  call dword ptr [edx + 0x344] 
00588235  push eax 
00588236  lea eax, [ebp - 0x1c] 
00588239  push eax 
0058823a  call edi 
0058823c  push eax 
0058823d  lea ecx, [ebp - 0x44] 
00588240  push ecx 
00588241  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00588247  add esp, 0x10 
0058824a  push eax 
0058824b  call dword ptr [0x5ea3d4] __vbaCastObjVar
00588251  push eax 
00588252  lea edx, [ebp - 0x20] 
00588255  push edx 
00588256  call edi 
00588258  mov ebx, eax 
0058825a  lea ecx, [ebp - 0x24] 
0058825d  push ecx 
0058825e  mov eax, 2 
00588263  lea edx, [ebp - 0x54] 
00588266  push edx 
00588267  mov dword ptr [ebp - 0x4c], eax 
0058826a  mov dword ptr [ebp - 0x54], eax 
0058826d  mov eax, dword ptr [ebx] 
0058826f  push ebx 
00588270  call dword ptr [eax + 0x24] 
00588273  test eax, eax 
00588275  jge 0x588286 
00588277  push 0x24 
00588279  push 0x40c928 
0058827e  push ebx 
0058827f  push eax 
00588280  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588286  mov eax, dword ptr [ebp - 0x24] 
00588289  mov ecx, dword ptr [eax] 
0058828b  lea edx, [ebp - 0x28] 
0058828e  push edx 
0058828f  push eax 
00588290  mov ebx, eax 
00588292  call dword ptr [ecx + 0x34] 
00588295  test eax, eax 
00588297  jge 0x5882a8 
00588299  push 0x34 
0058829b  push 0x40c970 
005882a0  push ebx 
005882a1  push eax 
005882a2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005882a8  mov eax, dword ptr [ebp - 0x28] 
005882ab  mov ecx, dword ptr [ebp - 0xa0] 
005882b1  push eax 
005882b2  lea edx, [ebp - 0x34] 
005882b5  mov dword ptr [ebp - 0x28], 0 
005882bc  mov ebx, dword ptr [ecx] 
005882be  push edx 
005882bf  call edi 
005882c1  push eax 
005882c2  mov dword ptr [ebp - 0xd4], ebx 
005882c8  mov ebx, dword ptr [ebp - 0xa0] 
005882ce  mov eax, dword ptr [ebp - 0xd4] 
005882d4  push ebx 
005882d5  call dword ptr [eax + 0x5c] 
005882d8  test eax, eax 
005882da  jge 0x5882eb 
005882dc  push 0x5c 
005882de  push 0x40c980 
005882e3  push ebx 
005882e4  push eax 
005882e5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005882eb  lea ecx, [ebp - 0x30] 
005882ee  push ecx 
005882ef  lea edx, [ebp - 0x34] 
005882f2  push edx 
005882f3  lea eax, [ebp - 0x2c] 
005882f6  push eax 
005882f7  lea ecx, [ebp - 0x24] 
005882fa  push ecx 
005882fb  lea edx, [ebp - 0x20] 
005882fe  push edx 
005882ff  lea eax, [ebp - 0x1c] 
00588302  push eax 
00588303  push 6 
00588305  call dword ptr [0x5ea300] __vbaFreeObjList
0058830b  add esp, 0x1c 
0058830e  lea ecx, [ebp - 0x54] 
00588311  push ecx 
00588312  lea edx, [ebp - 0x44] 
00588315  push edx 
00588316  push 2 
00588318  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058831e  add esp, 0xc 
00588321  mov eax, dword ptr [0x5e0588] 
00588326  test eax, eax 
00588328  jne 0x58833a 
0058832a  push 0x5e0588 
0058832f  push 0x4090f8 
00588334  call dword ptr [0x5ea460] __vbaNew2
0058833a  mov ebx, dword ptr [0x5e0588] 
00588340  mov eax, dword ptr [ebx] 
00588342  lea ecx, [ebp - 0x44] 
00588345  push ecx 
00588346  push ebx 
00588347  call dword ptr [eax + 0x754] 
0058834d  test eax, eax 
0058834f  jge 0x588363 
00588351  push 0x754 
00588356  push 0x40cc9c 
0058835b  push ebx 
0058835c  push eax 
0058835d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588363  lea edx, [ebp - 0x44] 
00588366  push edx 
00588367  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058836d  mov dword ptr [ebp - 0x4c], eax 
00588370  mov eax, 8 
00588375  mov dword ptr [ebp - 0x54], eax 
00588378  mov dword ptr [ebp - 0x74], eax 
0058837b  mov eax, dword ptr [0x5e0588] 
00588380  or ebx, 0xffffffff 
00588383  test eax, eax 
00588385  mov dword ptr [ebp - 0x6c], 0x40ff58 
0058838c  jne 0x5883a3 
0058838e  push 0x5e0588 
00588393  push 0x4090f8 
00588398  call dword ptr [0x5ea460] __vbaNew2
0058839e  mov eax, dword ptr [0x5e0588] 
005883a3  mov edx, dword ptr [ebp - 0x54] 
005883a6  sub esp, 0x10 
005883a9  mov ecx, esp 
005883ab  mov dword ptr [ecx], edx 
005883ad  mov edx, dword ptr [ebp - 0x50] 
005883b0  mov dword ptr [ecx + 4], edx 
005883b3  mov edx, dword ptr [ebp - 0x4c] 
005883b6  mov dword ptr [ecx + 8], edx 
005883b9  mov edx, dword ptr [ebp - 0x48] 
005883bc  mov dword ptr [ecx + 0xc], edx 
005883bf  mov edx, dword ptr [ebp - 0x74] 
005883c2  sub esp, 0x10 
005883c5  mov ecx, esp 
005883c7  mov dword ptr [ecx], edx 
005883c9  mov edx, dword ptr [ebp - 0x70] 
005883cc  mov dword ptr [ecx + 4], edx 
005883cf  mov edx, dword ptr [ebp - 0x6c] 
005883d2  mov dword ptr [ecx + 8], edx 
005883d5  mov edx, dword ptr [ebp - 0x68] 
005883d8  mov dword ptr [ecx + 0xc], edx 
005883db  sub esp, 0x10 
005883de  mov edx, esp 
005883e0  mov ecx, 0xb 
005883e5  mov dword ptr [edx], ecx 
005883e7  mov ecx, dword ptr [ebp - 0x80] 
005883ea  mov dword ptr [edx + 4], ecx 
005883ed  mov ecx, dword ptr [ebp - 0x78] 
005883f0  push 3 
005883f2  mov dword ptr [edx + 8], ebx 
005883f5  push 0x23 
005883f7  mov dword ptr [edx + 0xc], ecx 
005883fa  mov edx, dword ptr [eax] 
005883fc  push eax 
005883fd  call dword ptr [edx + 0x34c] 
00588403  push eax 
00588404  lea eax, [ebp - 0x1c] 
00588407  push eax 
00588408  call edi 
0058840a  push eax 
0058840b  call dword ptr [0x5ea2e4] __vbaLateIdCall
00588411  add esp, 0x3c 
00588414  lea ecx, [ebp - 0x1c] 
00588417  call dword ptr [0x5ea514] __vbaFreeObj
0058841d  lea ecx, [ebp - 0x54] 
00588420  push ecx 
00588421  lea edx, [ebp - 0x44] 
00588424  push edx 
00588425  push 2 
00588427  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058842d  mov eax, dword ptr [esi] 
0058842f  add esp, 0xc 
00588432  push esi 
00588433  call dword ptr [eax + 0x318] 
00588439  push eax 
0058843a  lea ecx, [ebp - 0x2c] 
0058843d  push ecx 
0058843e  call edi 
00588440  mov ebx, eax 
00588442  mov edx, dword ptr [ebx] 
00588444  lea eax, [ebp - 0x30] 
00588447  push eax 
00588448  push 0 
0058844a  push ebx 
0058844b  call dword ptr [edx + 0x40] 
0058844e  test eax, eax 
00588450  jge 0x588461 
00588452  push 0x40 
00588454  push 0x40dadc 
00588459  push ebx 
0058845a  push eax 
0058845b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588461  mov ecx, dword ptr [ebp - 0x30] 
00588464  mov edx, dword ptr [esi] 
00588466  push 0x40c928 
0058846b  push 0 
0058846d  push 4 
0058846f  push esi 
00588470  mov dword ptr [ebp - 0xa0], ecx 
00588476  call dword ptr [edx + 0x344] 
0058847c  push eax 
0058847d  lea eax, [ebp - 0x1c] 
00588480  push eax 
00588481  call edi 
00588483  push eax 
00588484  lea ecx, [ebp - 0x44] 
00588487  push ecx 
00588488  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058848e  add esp, 0x10 
00588491  push eax 
00588492  call dword ptr [0x5ea3d4] __vbaCastObjVar
00588498  push eax 
00588499  lea edx, [ebp - 0x20] 
0058849c  push edx 
0058849d  call edi 
0058849f  lea ecx, [ebp - 0x24] 
005884a2  push ecx 
005884a3  lea edx, [ebp - 0x54] 
005884a6  mov ebx, eax 
005884a8  push edx 
005884a9  mov dword ptr [ebp - 0x4c], 1 
005884b0  mov dword ptr [ebp - 0x54], 2 
005884b7  mov eax, dword ptr [ebx] 
005884b9  push ebx 
005884ba  call dword ptr [eax + 0x24] 
005884bd  test eax, eax 
005884bf  jge 0x5884d0 
005884c1  push 0x24 
005884c3  push 0x40c928 
005884c8  push ebx 
005884c9  push eax 
005884ca  call dword ptr [0x5ea324] __vbaHresultCheckObj
005884d0  mov eax, dword ptr [ebp - 0x24] 
005884d3  mov ecx, dword ptr [eax] 
005884d5  lea edx, [ebp - 0x28] 
005884d8  push edx 
005884d9  push eax 
005884da  mov ebx, eax 
005884dc  call dword ptr [ecx + 0x34] 
005884df  test eax, eax 
005884e1  jge 0x5884f2 
005884e3  push 0x34 
005884e5  push 0x40c970 
005884ea  push ebx 
005884eb  push eax 
005884ec  call dword ptr [0x5ea324] __vbaHresultCheckObj
005884f2  mov eax, dword ptr [ebp - 0x28] 
005884f5  mov ecx, dword ptr [ebp - 0xa0] 
005884fb  push eax 
005884fc  lea edx, [ebp - 0x34] 
005884ff  mov dword ptr [ebp - 0x28], 0 
00588506  mov ebx, dword ptr [ecx] 
00588508  push edx 
00588509  call edi 
0058850b  push eax 
0058850c  mov dword ptr [ebp - 0xd8], ebx 
00588512  mov ebx, dword ptr [ebp - 0xa0] 
00588518  mov eax, dword ptr [ebp - 0xd8] 
0058851e  push ebx 
0058851f  call dword ptr [eax + 0x5c] 
00588522  test eax, eax 
00588524  jge 0x588535 
00588526  push 0x5c 
00588528  push 0x40c980 
0058852d  push ebx 
0058852e  push eax 
0058852f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588535  lea ecx, [ebp - 0x30] 
00588538  push ecx 
00588539  lea edx, [ebp - 0x34] 
0058853c  push edx 
0058853d  lea eax, [ebp - 0x2c] 
00588540  push eax 
00588541  lea ecx, [ebp - 0x24] 
00588544  push ecx 
00588545  lea edx, [ebp - 0x20] 
00588548  push edx 
00588549  lea eax, [ebp - 0x1c] 
0058854c  push eax 
0058854d  push 6 
0058854f  call dword ptr [0x5ea300] __vbaFreeObjList
00588555  add esp, 0x1c 
00588558  lea ecx, [ebp - 0x54] 
0058855b  push ecx 
0058855c  lea edx, [ebp - 0x44] 
0058855f  push edx 
00588560  push 2 
00588562  call dword ptr [0x5ea2f0] __vbaFreeVarList
00588568  mov eax, dword ptr [esi] 
0058856a  add esp, 0xc 
0058856d  push esi 
0058856e  call dword ptr [eax + 0x318] 
00588574  push eax 
00588575  lea ecx, [ebp - 0x2c] 
00588578  push ecx 
00588579  call edi 
0058857b  mov ebx, eax 
0058857d  mov edx, dword ptr [ebx] 
0058857f  lea eax, [ebp - 0x30] 
00588582  push eax 
00588583  push 1 
00588585  push ebx 
00588586  call dword ptr [edx + 0x40] 
00588589  test eax, eax 
0058858b  jge 0x58859c 
0058858d  push 0x40 
0058858f  push 0x40dadc 
00588594  push ebx 
00588595  push eax 
00588596  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058859c  mov ecx, dword ptr [ebp - 0x30] 
0058859f  mov edx, dword ptr [esi] 
005885a1  push 0x40c928 
005885a6  push 0 
005885a8  push 4 
005885aa  push esi 
005885ab  mov dword ptr [ebp - 0xa0], ecx 
005885b1  call dword ptr [edx + 0x344] 
005885b7  push eax 
005885b8  lea eax, [ebp - 0x1c] 
005885bb  push eax 
005885bc  call edi 
005885be  push eax 
005885bf  lea ecx, [ebp - 0x44] 
005885c2  push ecx 
005885c3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005885c9  add esp, 0x10 
005885cc  push eax 
005885cd  call dword ptr [0x5ea3d4] __vbaCastObjVar
005885d3  push eax 
005885d4  lea edx, [ebp - 0x20] 
005885d7  push edx 
005885d8  call edi 
005885da  mov ebx, eax 
005885dc  lea ecx, [ebp - 0x24] 
005885df  push ecx 
005885e0  mov eax, 2 
005885e5  lea edx, [ebp - 0x54] 
005885e8  push edx 
005885e9  mov dword ptr [ebp - 0x4c], eax 
005885ec  mov dword ptr [ebp - 0x54], eax 
005885ef  mov eax, dword ptr [ebx] 
005885f1  push ebx 
005885f2  call dword ptr [eax + 0x24] 
005885f5  test eax, eax 
005885f7  jge 0x588608 
005885f9  push 0x24 
005885fb  push 0x40c928 
00588600  push ebx 
00588601  push eax 
00588602  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588608  mov eax, dword ptr [ebp - 0x24] 
0058860b  mov ecx, dword ptr [eax] 
0058860d  lea edx, [ebp - 0x28] 
00588610  push edx 
00588611  push eax 
00588612  mov ebx, eax 
00588614  call dword ptr [ecx + 0x34] 
00588617  test eax, eax 
00588619  jge 0x58862a 
0058861b  push 0x34 
0058861d  push 0x40c970 
00588622  push ebx 
00588623  push eax 
00588624  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058862a  mov eax, dword ptr [ebp - 0x28] 
0058862d  mov ecx, dword ptr [ebp - 0xa0] 
00588633  push eax 
00588634  lea edx, [ebp - 0x34] 
00588637  mov dword ptr [ebp - 0x28], 0 
0058863e  mov ebx, dword ptr [ecx] 
00588640  push edx 
00588641  call edi 
00588643  push eax 
00588644  mov dword ptr [ebp - 0xdc], ebx 
0058864a  mov ebx, dword ptr [ebp - 0xa0] 
00588650  mov eax, dword ptr [ebp - 0xdc] 
00588656  push ebx 
00588657  call dword ptr [eax + 0x5c] 
0058865a  test eax, eax 
0058865c  jge 0x58866d 
0058865e  push 0x5c 
00588660  push 0x40c980 
00588665  push ebx 
00588666  push eax 
00588667  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058866d  lea ecx, [ebp - 0x30] 
00588670  push ecx 
00588671  lea edx, [ebp - 0x34] 
00588674  push edx 
00588675  lea eax, [ebp - 0x2c] 
00588678  push eax 
00588679  lea ecx, [ebp - 0x24] 
0058867c  push ecx 
0058867d  lea edx, [ebp - 0x20] 
00588680  push edx 
00588681  lea eax, [ebp - 0x1c] 
00588684  push eax 
00588685  push 6 
00588687  call dword ptr [0x5ea300] __vbaFreeObjList
0058868d  add esp, 0x1c 
00588690  lea ecx, [ebp - 0x54] 
00588693  push ecx 
00588694  lea edx, [ebp - 0x44] 
00588697  push edx 
00588698  push 2 
0058869a  call dword ptr [0x5ea2f0] __vbaFreeVarList
005886a0  mov eax, dword ptr [esi] 
005886a2  add esp, 0xc 
005886a5  push esi 
005886a6  call dword ptr [eax + 0x318] 
005886ac  push eax 
005886ad  lea ecx, [ebp - 0x2c] 
005886b0  push ecx 
005886b1  call edi 
005886b3  mov ebx, eax 
005886b5  mov edx, dword ptr [ebx] 
005886b7  lea eax, [ebp - 0x30] 
005886ba  push eax 
005886bb  push 2 
005886bd  push ebx 
005886be  call dword ptr [edx + 0x40] 
005886c1  test eax, eax 
005886c3  jge 0x5886d4 
005886c5  push 0x40 
005886c7  push 0x40dadc 
005886cc  push ebx 
005886cd  push eax 
005886ce  call dword ptr [0x5ea324] __vbaHresultCheckObj
005886d4  mov ecx, dword ptr [esi] 
005886d6  mov ebx, dword ptr [ebp - 0x30] 
005886d9  push 0x40c928 
005886de  push 0 
005886e0  push 4 
005886e2  push esi 
005886e3  call dword ptr [ecx + 0x344] 
005886e9  push eax 
005886ea  lea edx, [ebp - 0x1c] 
005886ed  push edx 
005886ee  call edi 
005886f0  push eax 
005886f1  lea eax, [ebp - 0x44] 
005886f4  push eax 
005886f5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005886fb  add esp, 0x10 
005886fe  push eax 
005886ff  call dword ptr [0x5ea3d4] __vbaCastObjVar
00588705  push eax 
00588706  lea ecx, [ebp - 0x20] 
00588709  push ecx 
0058870a  call edi 
0058870c  mov esi, eax 
0058870e  lea eax, [ebp - 0x24] 
00588711  push eax 
00588712  lea ecx, [ebp - 0x54] 
00588715  push ecx 
00588716  mov dword ptr [ebp - 0x4c], 1 
0058871d  mov dword ptr [ebp - 0x54], 2 
00588724  mov edx, dword ptr [esi] 
00588726  push esi 
00588727  call dword ptr [edx + 0x24] 
0058872a  test eax, eax 
0058872c  jge 0x58873d 
0058872e  push 0x24 
00588730  push 0x40c928 
00588735  push esi 
00588736  push eax 
00588737  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058873d  mov eax, dword ptr [ebp - 0x24] 
00588740  mov edx, dword ptr [eax] 
00588742  lea ecx, [ebp - 0x28] 
00588745  push ecx 
00588746  push eax 
00588747  mov esi, eax 
00588749  call dword ptr [edx + 0x34] 
0058874c  test eax, eax 
0058874e  jge 0x58875f 
00588750  push 0x34 
00588752  push 0x40c970 
00588757  push esi 
00588758  push eax 
00588759  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058875f  mov eax, dword ptr [ebp - 0x28] 
00588762  push eax 
00588763  lea edx, [ebp - 0x34] 
00588766  mov dword ptr [ebp - 0x28], 0 
0058876d  mov esi, dword ptr [ebx] 
0058876f  push edx 
00588770  call edi 
00588772  push eax 
00588773  push ebx 
00588774  call dword ptr [esi + 0x5c] 
00588777  test eax, eax 
00588779  jge 0x588fe8 
0058877f  jmp 0x588fd9 
00588784  push 0x5e017c 
00588789  lea edx, [ebp - 0x74] 
0058878c  push edx 
0058878d  mov dword ptr [ebp - 0x6c], edi 
00588790  mov dword ptr [ebp - 0x74], 0x8002 
00588797  call dword ptr [0x5ea3c0] __vbaVarTstEq
0058879d  test ax, ax 
005887a0  je 0x5887c7 
005887a2  mov edx, 0x41018c 
005887a7  lea ecx, [ebp - 0x18] 
005887aa  call dword ptr [0x5ea474] __vbaStrCopy
005887b0  lea eax, [ebp - 0x18] 
005887b3  push eax 
005887b4  call 0x5b0550 
005887b9  lea ecx, [ebp - 0x18] 
005887bc  call dword ptr [0x5ea510] __vbaFreeStr
005887c2  jmp 0x589020 
005887c7  cmp dword ptr [0x5e0574], ebx 
005887cd  jne 0x5887df 
005887cf  push 0x5e0574 
005887d4  push 0x402f1c 
005887d9  call dword ptr [0x5ea460] __vbaNew2
005887df  mov edi, dword ptr [0x5e0574] 
005887e5  mov edx, 0x5e0438 
005887ea  lea ecx, [ebp - 0x44] 
005887ed  call dword ptr [0x5ea4d0] __vbaVarCopy
005887f3  mov ecx, dword ptr [edi] 
005887f5  lea edx, [ebp - 0x44] 
005887f8  push edx 
005887f9  push edi 
005887fa  call dword ptr [ecx + 0x6fc] 
00588800  cmp eax, ebx 
00588802  jge 0x588816 
00588804  push 0x6fc 
00588809  push 0x40cbb8 
0058880e  push edi 
0058880f  push eax 
00588810  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588816  lea ecx, [ebp - 0x44] 
00588819  call dword ptr [0x5ea2d8] __vbaFreeVar
0058881f  cmp dword ptr [0x5e0588], ebx 
00588825  jne 0x588837 
00588827  push 0x5e0588 
0058882c  push 0x4090f8 
00588831  call dword ptr [0x5ea460] __vbaNew2
00588837  mov edi, dword ptr [0x5e0588] 
0058883d  mov eax, dword ptr [edi] 
0058883f  lea ecx, [ebp - 0x44] 
00588842  push ecx 
00588843  push edi 
00588844  call dword ptr [eax + 0x754] 
0058884a  cmp eax, ebx 
0058884c  jge 0x588860 
0058884e  push 0x754 
00588853  push 0x40cc9c 
00588858  push edi 
00588859  push eax 
0058885a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588860  lea edx, [ebp - 0x44] 
00588863  push edx 
00588864  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058886a  mov dword ptr [ebp - 0x4c], eax 
0058886d  mov eax, 8 
00588872  mov dword ptr [ebp - 0x54], eax 
00588875  mov dword ptr [ebp - 0x74], eax 
00588878  mov eax, dword ptr [0x5e0588] 
0058887d  cmp eax, ebx 
0058887f  mov dword ptr [ebp - 0x6c], 0x40ff38 
00588886  jne 0x58889d 
00588888  push 0x5e0588 
0058888d  push 0x4090f8 
00588892  call dword ptr [0x5ea460] __vbaNew2
00588898  mov eax, dword ptr [0x5e0588] 
0058889d  mov edx, dword ptr [ebp - 0x54] 
005888a0  sub esp, 0x10 
005888a3  mov ecx, esp 
005888a5  mov dword ptr [ecx], edx 
005888a7  mov edx, dword ptr [ebp - 0x50] 
005888aa  mov dword ptr [ecx + 4], edx 
005888ad  mov edx, dword ptr [ebp - 0x4c] 
005888b0  mov dword ptr [ecx + 8], edx 
005888b3  mov edx, dword ptr [ebp - 0x48] 
005888b6  mov dword ptr [ecx + 0xc], edx 
005888b9  mov edx, dword ptr [ebp - 0x74] 
005888bc  sub esp, 0x10 
005888bf  mov ecx, esp 
005888c1  mov dword ptr [ecx], edx 
005888c3  mov edx, dword ptr [ebp - 0x70] 
005888c6  mov dword ptr [ecx + 4], edx 
005888c9  mov edx, dword ptr [ebp - 0x6c] 
005888cc  mov dword ptr [ecx + 8], edx 
005888cf  mov edx, dword ptr [ebp - 0x68] 
005888d2  push 2 
005888d4  push 0x1c 
005888d6  mov dword ptr [ecx + 0xc], edx 
005888d9  mov ecx, dword ptr [eax] 
005888db  push eax 
005888dc  call dword ptr [ecx + 0x34c] 
005888e2  mov edi, dword ptr [0x5ea358] 
005888e8  push eax 
005888e9  lea edx, [ebp - 0x1c] 
005888ec  push edx 
005888ed  call edi 
005888ef  push eax 
005888f0  lea eax, [ebp - 0x64] 
005888f3  push eax 
005888f4  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005888fa  add esp, 0x30 
005888fd  push eax 
005888fe  call dword ptr [0x5ea4a0] __vbaI4Var
00588904  mov ebx, eax 
00588906  dec ebx 
00588907  neg ebx 
00588909  sbb ebx, ebx 
0058890b  inc ebx 
0058890c  lea ecx, [ebp - 0x1c] 
0058890f  neg ebx 
00588911  call dword ptr [0x5ea514] __vbaFreeObj
00588917  lea ecx, [ebp - 0x64] 
0058891a  push ecx 
0058891b  lea edx, [ebp - 0x54] 
0058891e  push edx 
0058891f  lea eax, [ebp - 0x44] 
00588922  push eax 
00588923  push 3 
00588925  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058892b  add esp, 0x10 
0058892e  test bx, bx 
00588931  je 0x588b80 
00588937  mov eax, dword ptr [0x5e0588] 
0058893c  test eax, eax 
0058893e  jne 0x588950 
00588940  push 0x5e0588 
00588945  push 0x4090f8 
0058894a  call dword ptr [0x5ea460] __vbaNew2
00588950  mov ebx, dword ptr [0x5e0588] 
00588956  mov ecx, dword ptr [ebx] 
00588958  lea edx, [ebp - 0x44] 
0058895b  push edx 
0058895c  push ebx 
0058895d  call dword ptr [ecx + 0x754] 
00588963  test eax, eax 
00588965  jge 0x588979 
00588967  push 0x754 
0058896c  push 0x40cc9c 
00588971  push ebx 
00588972  push eax 
00588973  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588979  lea eax, [ebp - 0x44] 
0058897c  push eax 
0058897d  call dword ptr [0x5ea2e8] __vbaStrVarMove
00588983  mov dword ptr [ebp - 0x4c], eax 
00588986  mov eax, 8 
0058898b  mov dword ptr [ebp - 0x54], eax 
0058898e  mov dword ptr [ebp - 0x74], eax 
00588991  mov eax, dword ptr [0x5e0588] 
00588996  xor ebx, ebx 
00588998  test eax, eax 
0058899a  mov dword ptr [ebp - 0x6c], 0x40ff38 
005889a1  jne 0x5889b8 
005889a3  push 0x5e0588 
005889a8  push 0x4090f8 
005889ad  call dword ptr [0x5ea460] __vbaNew2
005889b3  mov eax, dword ptr [0x5e0588] 
005889b8  mov edx, dword ptr [ebp - 0x54] 
005889bb  sub esp, 0x10 
005889be  mov ecx, esp 
005889c0  mov dword ptr [ecx], edx 
005889c2  mov edx, dword ptr [ebp - 0x50] 
005889c5  mov dword ptr [ecx + 4], edx 
005889c8  mov edx, dword ptr [ebp - 0x4c] 
005889cb  mov dword ptr [ecx + 8], edx 
005889ce  mov edx, dword ptr [ebp - 0x48] 
005889d1  mov dword ptr [ecx + 0xc], edx 
005889d4  mov edx, dword ptr [ebp - 0x74] 
005889d7  sub esp, 0x10 
005889da  mov ecx, esp 
005889dc  mov dword ptr [ecx], edx 
005889de  mov edx, dword ptr [ebp - 0x70] 
005889e1  mov dword ptr [ecx + 4], edx 
005889e4  mov edx, dword ptr [ebp - 0x6c] 
005889e7  mov dword ptr [ecx + 8], edx 
005889ea  mov edx, dword ptr [ebp - 0x68] 
005889ed  mov dword ptr [ecx + 0xc], edx 
005889f0  sub esp, 0x10 
005889f3  mov edx, esp 
005889f5  mov ecx, 3 
005889fa  mov dword ptr [edx], ecx 
005889fc  mov ecx, dword ptr [ebp - 0x80] 
005889ff  mov dword ptr [edx + 4], ecx 
00588a02  mov ecx, dword ptr [ebp - 0x78] 
00588a05  push 3 
00588a07  mov dword ptr [edx + 8], ebx 
00588a0a  push 0x1d 
00588a0c  mov dword ptr [edx + 0xc], ecx 
00588a0f  mov edx, dword ptr [eax] 
00588a11  push eax 
00588a12  call dword ptr [edx + 0x34c] 
00588a18  push eax 
00588a19  lea eax, [ebp - 0x1c] 
00588a1c  push eax 
00588a1d  call edi 
00588a1f  push eax 
00588a20  call dword ptr [0x5ea2e4] __vbaLateIdCall
00588a26  add esp, 0x3c 
00588a29  lea ecx, [ebp - 0x1c] 
00588a2c  call dword ptr [0x5ea514] __vbaFreeObj
00588a32  lea ecx, [ebp - 0x54] 
00588a35  push ecx 
00588a36  lea edx, [ebp - 0x44] 
00588a39  push edx 
00588a3a  push 2 
00588a3c  call dword ptr [0x5ea2f0] __vbaFreeVarList
00588a42  mov eax, dword ptr [esi] 
00588a44  add esp, 0xc 
00588a47  push esi 
00588a48  call dword ptr [eax + 0x318] 
00588a4e  push eax 
00588a4f  lea ecx, [ebp - 0x2c] 
00588a52  push ecx 
00588a53  call edi 
00588a55  mov ebx, eax 
00588a57  mov edx, dword ptr [ebx] 
00588a59  lea eax, [ebp - 0x30] 
00588a5c  push eax 
00588a5d  push 2 
00588a5f  push ebx 
00588a60  call dword ptr [edx + 0x40] 
00588a63  test eax, eax 
00588a65  jge 0x588a76 
00588a67  push 0x40 
00588a69  push 0x40dadc 
00588a6e  push ebx 
00588a6f  push eax 
00588a70  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588a76  mov ecx, dword ptr [ebp - 0x30] 
00588a79  mov edx, dword ptr [esi] 
00588a7b  push 0x40c928 
00588a80  push 0 
00588a82  push 4 
00588a84  push esi 
00588a85  mov dword ptr [ebp - 0xa0], ecx 
00588a8b  call dword ptr [edx + 0x344] 
00588a91  push eax 
00588a92  lea eax, [ebp - 0x1c] 
00588a95  push eax 
00588a96  call edi 
00588a98  push eax 
00588a99  lea ecx, [ebp - 0x44] 
00588a9c  push ecx 
00588a9d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00588aa3  add esp, 0x10 
00588aa6  push eax 
00588aa7  call dword ptr [0x5ea3d4] __vbaCastObjVar
00588aad  push eax 
00588aae  lea edx, [ebp - 0x20] 
00588ab1  push edx 
00588ab2  call edi 
00588ab4  lea ecx, [ebp - 0x24] 
00588ab7  push ecx 
00588ab8  lea edx, [ebp - 0x54] 
00588abb  mov ebx, eax 
00588abd  push edx 
00588abe  mov dword ptr [ebp - 0x4c], 1 
00588ac5  mov dword ptr [ebp - 0x54], 2 
00588acc  mov eax, dword ptr [ebx] 
00588ace  push ebx 
00588acf  call dword ptr [eax + 0x24] 
00588ad2  test eax, eax 
00588ad4  jge 0x588ae5 
00588ad6  push 0x24 
00588ad8  push 0x40c928 
00588add  push ebx 
00588ade  push eax 
00588adf  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588ae5  mov eax, dword ptr [ebp - 0x24] 
00588ae8  mov ecx, dword ptr [eax] 
00588aea  lea edx, [ebp - 0x28] 
00588aed  push edx 
00588aee  push eax 
00588aef  mov ebx, eax 
00588af1  call dword ptr [ecx + 0x34] 
00588af4  test eax, eax 
00588af6  jge 0x588b07 
00588af8  push 0x34 
00588afa  push 0x40c970 
00588aff  push ebx 
00588b00  push eax 
00588b01  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588b07  mov eax, dword ptr [ebp - 0x28] 
00588b0a  mov ecx, dword ptr [ebp - 0xa0] 
00588b10  push eax 
00588b11  lea edx, [ebp - 0x34] 
00588b14  mov dword ptr [ebp - 0x28], 0 
00588b1b  mov ebx, dword ptr [ecx] 
00588b1d  push edx 
00588b1e  call edi 
00588b20  push eax 
00588b21  mov dword ptr [ebp - 0xe0], ebx 
00588b27  mov ebx, dword ptr [ebp - 0xa0] 
00588b2d  mov eax, dword ptr [ebp - 0xe0] 
00588b33  push ebx 
00588b34  call dword ptr [eax + 0x5c] 
00588b37  test eax, eax 
00588b39  jge 0x588b4a 
00588b3b  push 0x5c 
00588b3d  push 0x40c980 
00588b42  push ebx 
00588b43  push eax 
00588b44  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588b4a  lea ecx, [ebp - 0x30] 
00588b4d  push ecx 
00588b4e  lea edx, [ebp - 0x34] 
00588b51  push edx 
00588b52  lea eax, [ebp - 0x2c] 
00588b55  push eax 
00588b56  lea ecx, [ebp - 0x24] 
00588b59  push ecx 
00588b5a  lea edx, [ebp - 0x20] 
00588b5d  push edx 
00588b5e  lea eax, [ebp - 0x1c] 
00588b61  push eax 
00588b62  push 6 
00588b64  call dword ptr [0x5ea300] __vbaFreeObjList
00588b6a  add esp, 0x1c 
00588b6d  lea ecx, [ebp - 0x54] 
00588b70  push ecx 
00588b71  lea edx, [ebp - 0x44] 
00588b74  push edx 
00588b75  push 2 
00588b77  call dword ptr [0x5ea2f0] __vbaFreeVarList
00588b7d  add esp, 0xc 
00588b80  mov eax, dword ptr [0x5e0588] 
00588b85  test eax, eax 
00588b87  jne 0x588b99 
00588b89  push 0x5e0588 
00588b8e  push 0x4090f8 
00588b93  call dword ptr [0x5ea460] __vbaNew2
00588b99  mov ebx, dword ptr [0x5e0588] 
00588b9f  mov eax, dword ptr [ebx] 
00588ba1  lea ecx, [ebp - 0x44] 
00588ba4  push ecx 
00588ba5  push ebx 
00588ba6  call dword ptr [eax + 0x754] 
00588bac  test eax, eax 
00588bae  jge 0x588bc2 
00588bb0  push 0x754 
00588bb5  push 0x40cc9c 
00588bba  push ebx 
00588bbb  push eax 
00588bbc  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588bc2  lea edx, [ebp - 0x44] 
00588bc5  push edx 
00588bc6  call dword ptr [0x5ea2e8] __vbaStrVarMove
00588bcc  mov dword ptr [ebp - 0x4c], eax 
00588bcf  mov eax, 8 
00588bd4  mov dword ptr [ebp - 0x54], eax 
00588bd7  mov dword ptr [ebp - 0x74], eax 
00588bda  mov eax, dword ptr [0x5e0588] 
00588bdf  xor ebx, ebx 
00588be1  test eax, eax 
00588be3  mov dword ptr [ebp - 0x6c], 0x40ff58 
00588bea  jne 0x588c01 
00588bec  push 0x5e0588 
00588bf1  push 0x4090f8 
00588bf6  call dword ptr [0x5ea460] __vbaNew2
00588bfc  mov eax, dword ptr [0x5e0588] 
00588c01  mov edx, dword ptr [ebp - 0x54] 
00588c04  sub esp, 0x10 
00588c07  mov ecx, esp 
00588c09  mov dword ptr [ecx], edx 
00588c0b  mov edx, dword ptr [ebp - 0x50] 
00588c0e  mov dword ptr [ecx + 4], edx 
00588c11  mov edx, dword ptr [ebp - 0x4c] 
00588c14  mov dword ptr [ecx + 8], edx 
00588c17  mov edx, dword ptr [ebp - 0x48] 
00588c1a  mov dword ptr [ecx + 0xc], edx 
00588c1d  mov edx, dword ptr [ebp - 0x74] 
00588c20  sub esp, 0x10 
00588c23  mov ecx, esp 
00588c25  mov dword ptr [ecx], edx 
00588c27  mov edx, dword ptr [ebp - 0x70] 
00588c2a  mov dword ptr [ecx + 4], edx 
00588c2d  mov edx, dword ptr [ebp - 0x6c] 
00588c30  mov dword ptr [ecx + 8], edx 
00588c33  mov edx, dword ptr [ebp - 0x68] 
00588c36  mov dword ptr [ecx + 0xc], edx 
00588c39  sub esp, 0x10 
00588c3c  mov edx, esp 
00588c3e  mov ecx, 0xb 
00588c43  mov dword ptr [edx], ecx 
00588c45  mov ecx, dword ptr [ebp - 0x80] 
00588c48  mov dword ptr [edx + 4], ecx 
00588c4b  mov ecx, dword ptr [ebp - 0x78] 
00588c4e  push 3 
00588c50  mov dword ptr [edx + 8], ebx 
00588c53  push 0x23 
00588c55  mov dword ptr [edx + 0xc], ecx 
00588c58  mov edx, dword ptr [eax] 
00588c5a  push eax 
00588c5b  call dword ptr [edx + 0x34c] 
00588c61  push eax 
00588c62  lea eax, [ebp - 0x1c] 
00588c65  push eax 
00588c66  call edi 
00588c68  push eax 
00588c69  call dword ptr [0x5ea2e4] __vbaLateIdCall
00588c6f  add esp, 0x3c 
00588c72  lea ecx, [ebp - 0x1c] 
00588c75  call dword ptr [0x5ea514] __vbaFreeObj
00588c7b  lea ecx, [ebp - 0x54] 
00588c7e  push ecx 
00588c7f  lea edx, [ebp - 0x44] 
00588c82  push edx 
00588c83  push 2 
00588c85  call dword ptr [0x5ea2f0] __vbaFreeVarList
00588c8b  mov eax, dword ptr [esi] 
00588c8d  add esp, 0xc 
00588c90  push esi 
00588c91  call dword ptr [eax + 0x318] 
00588c97  push eax 
00588c98  lea ecx, [ebp - 0x2c] 
00588c9b  push ecx 
00588c9c  call edi 
00588c9e  mov ebx, eax 
00588ca0  mov edx, dword ptr [ebx] 
00588ca2  lea eax, [ebp - 0x30] 
00588ca5  push eax 
00588ca6  push 0 
00588ca8  push ebx 
00588ca9  call dword ptr [edx + 0x40] 
00588cac  test eax, eax 
00588cae  jge 0x588cbf 
00588cb0  push 0x40 
00588cb2  push 0x40dadc 
00588cb7  push ebx 
00588cb8  push eax 
00588cb9  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588cbf  mov ecx, dword ptr [ebp - 0x30] 
00588cc2  mov edx, dword ptr [esi] 
00588cc4  push 0x40c928 
00588cc9  push 0 
00588ccb  push 4 
00588ccd  push esi 
00588cce  mov dword ptr [ebp - 0xa0], ecx 
00588cd4  call dword ptr [edx + 0x344] 
00588cda  push eax 
00588cdb  lea eax, [ebp - 0x1c] 
00588cde  push eax 
00588cdf  call edi 
00588ce1  push eax 
00588ce2  lea ecx, [ebp - 0x44] 
00588ce5  push ecx 
00588ce6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00588cec  add esp, 0x10 
00588cef  push eax 
00588cf0  call dword ptr [0x5ea3d4] __vbaCastObjVar
00588cf6  push eax 
00588cf7  lea edx, [ebp - 0x20] 
00588cfa  push edx 
00588cfb  call edi 
00588cfd  mov ebx, eax 
00588cff  lea ecx, [ebp - 0x24] 
00588d02  push ecx 
00588d03  mov eax, 2 
00588d08  lea edx, [ebp - 0x54] 
00588d0b  push edx 
00588d0c  mov dword ptr [ebp - 0x4c], eax 
00588d0f  mov dword ptr [ebp - 0x54], eax 
00588d12  mov eax, dword ptr [ebx] 
00588d14  push ebx 
00588d15  call dword ptr [eax + 0x24] 
00588d18  test eax, eax 
00588d1a  jge 0x588d2b 
00588d1c  push 0x24 
00588d1e  push 0x40c928 
00588d23  push ebx 
00588d24  push eax 
00588d25  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588d2b  mov eax, dword ptr [ebp - 0x24] 
00588d2e  mov ecx, dword ptr [eax] 
00588d30  lea edx, [ebp - 0x28] 
00588d33  push edx 
00588d34  push eax 
00588d35  mov ebx, eax 
00588d37  call dword ptr [ecx + 0x34] 
00588d3a  test eax, eax 
00588d3c  jge 0x588d4d 
00588d3e  push 0x34 
00588d40  push 0x40c970 
00588d45  push ebx 
00588d46  push eax 
00588d47  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588d4d  mov eax, dword ptr [ebp - 0x28] 
00588d50  mov ecx, dword ptr [ebp - 0xa0] 
00588d56  push eax 
00588d57  lea edx, [ebp - 0x34] 
00588d5a  mov dword ptr [ebp - 0x28], 0 
00588d61  mov ebx, dword ptr [ecx] 
00588d63  push edx 
00588d64  call edi 
00588d66  push eax 
00588d67  mov dword ptr [ebp - 0xe4], ebx 
00588d6d  mov ebx, dword ptr [ebp - 0xa0] 
00588d73  mov eax, dword ptr [ebp - 0xe4] 
00588d79  push ebx 
00588d7a  call dword ptr [eax + 0x5c] 
00588d7d  test eax, eax 
00588d7f  jge 0x588d90 
00588d81  push 0x5c 
00588d83  push 0x40c980 
00588d88  push ebx 
00588d89  push eax 
00588d8a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588d90  lea ecx, [ebp - 0x30] 
00588d93  push ecx 
00588d94  lea edx, [ebp - 0x34] 
00588d97  push edx 
00588d98  lea eax, [ebp - 0x2c] 
00588d9b  push eax 
00588d9c  lea ecx, [ebp - 0x24] 
00588d9f  push ecx 
00588da0  lea edx, [ebp - 0x20] 
00588da3  push edx 
00588da4  lea eax, [ebp - 0x1c] 
00588da7  push eax 
00588da8  push 6 
00588daa  call dword ptr [0x5ea300] __vbaFreeObjList
00588db0  add esp, 0x1c 
00588db3  lea ecx, [ebp - 0x54] 
00588db6  push ecx 
00588db7  lea edx, [ebp - 0x44] 
00588dba  push edx 
00588dbb  push 2 
00588dbd  call dword ptr [0x5ea2f0] __vbaFreeVarList
00588dc3  mov eax, dword ptr [esi] 
00588dc5  add esp, 0xc 
00588dc8  push esi 
00588dc9  call dword ptr [eax + 0x318] 
00588dcf  push eax 
00588dd0  lea ecx, [ebp - 0x2c] 
00588dd3  push ecx 
00588dd4  call edi 
00588dd6  mov ebx, eax 
00588dd8  mov edx, dword ptr [ebx] 
00588dda  lea eax, [ebp - 0x30] 
00588ddd  push eax 
00588dde  push 1 
00588de0  push ebx 
00588de1  call dword ptr [edx + 0x40] 
00588de4  test eax, eax 
00588de6  jge 0x588df7 
00588de8  push 0x40 
00588dea  push 0x40dadc 
00588def  push ebx 
00588df0  push eax 
00588df1  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588df7  mov ecx, dword ptr [ebp - 0x30] 
00588dfa  mov edx, dword ptr [esi] 
00588dfc  push 0x40c928 
00588e01  push 0 
00588e03  push 4 
00588e05  push esi 
00588e06  mov dword ptr [ebp - 0xa0], ecx 
00588e0c  call dword ptr [edx + 0x344] 
00588e12  push eax 
00588e13  lea eax, [ebp - 0x1c] 
00588e16  push eax 
00588e17  call edi 
00588e19  push eax 
00588e1a  lea ecx, [ebp - 0x44] 
00588e1d  push ecx 
00588e1e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00588e24  add esp, 0x10 
00588e27  push eax 
00588e28  call dword ptr [0x5ea3d4] __vbaCastObjVar
00588e2e  push eax 
00588e2f  lea edx, [ebp - 0x20] 
00588e32  push edx 
00588e33  call edi 
00588e35  lea ecx, [ebp - 0x24] 
00588e38  push ecx 
00588e39  lea edx, [ebp - 0x54] 
00588e3c  mov ebx, eax 
00588e3e  push edx 
00588e3f  mov dword ptr [ebp - 0x4c], 1 
00588e46  mov dword ptr [ebp - 0x54], 2 
00588e4d  mov eax, dword ptr [ebx] 
00588e4f  push ebx 
00588e50  call dword ptr [eax + 0x24] 
00588e53  test eax, eax 
00588e55  jge 0x588e66 
00588e57  push 0x24 
00588e59  push 0x40c928 
00588e5e  push ebx 
00588e5f  push eax 
00588e60  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588e66  mov eax, dword ptr [ebp - 0x24] 
00588e69  mov ecx, dword ptr [eax] 
00588e6b  lea edx, [ebp - 0x28] 
00588e6e  push edx 
00588e6f  push eax 
00588e70  mov ebx, eax 
00588e72  call dword ptr [ecx + 0x34] 
00588e75  test eax, eax 
00588e77  jge 0x588e88 
00588e79  push 0x34 
00588e7b  push 0x40c970 
00588e80  push ebx 
00588e81  push eax 
00588e82  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588e88  mov eax, dword ptr [ebp - 0x28] 
00588e8b  mov ecx, dword ptr [ebp - 0xa0] 
00588e91  push eax 
00588e92  lea edx, [ebp - 0x34] 
00588e95  mov dword ptr [ebp - 0x28], 0 
00588e9c  mov ebx, dword ptr [ecx] 
00588e9e  push edx 
00588e9f  call edi 
00588ea1  push eax 
00588ea2  mov dword ptr [ebp - 0xe8], ebx 
00588ea8  mov ebx, dword ptr [ebp - 0xa0] 
00588eae  mov eax, dword ptr [ebp - 0xe8] 
00588eb4  push ebx 
00588eb5  call dword ptr [eax + 0x5c] 
00588eb8  test eax, eax 
00588eba  jge 0x588ecb 
00588ebc  push 0x5c 
00588ebe  push 0x40c980 
00588ec3  push ebx 
00588ec4  push eax 
00588ec5  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588ecb  lea ecx, [ebp - 0x30] 
00588ece  push ecx 
00588ecf  lea edx, [ebp - 0x34] 
00588ed2  push edx 
00588ed3  lea eax, [ebp - 0x2c] 
00588ed6  push eax 
00588ed7  lea ecx, [ebp - 0x24] 
00588eda  push ecx 
00588edb  lea edx, [ebp - 0x20] 
00588ede  push edx 
00588edf  lea eax, [ebp - 0x1c] 
00588ee2  push eax 
00588ee3  push 6 
00588ee5  call dword ptr [0x5ea300] __vbaFreeObjList
00588eeb  add esp, 0x1c 
00588eee  lea ecx, [ebp - 0x54] 
00588ef1  push ecx 
00588ef2  lea edx, [ebp - 0x44] 
00588ef5  push edx 
00588ef6  push 2 
00588ef8  call dword ptr [0x5ea2f0] __vbaFreeVarList
00588efe  mov eax, dword ptr [esi] 
00588f00  add esp, 0xc 
00588f03  push esi 
00588f04  call dword ptr [eax + 0x318] 
00588f0a  push eax 
00588f0b  lea ecx, [ebp - 0x2c] 
00588f0e  push ecx 
00588f0f  call edi 
00588f11  mov ebx, eax 
00588f13  mov edx, dword ptr [ebx] 
00588f15  lea eax, [ebp - 0x30] 
00588f18  push eax 
00588f19  push 2 
00588f1b  push ebx 
00588f1c  call dword ptr [edx + 0x40] 
00588f1f  test eax, eax 
00588f21  jge 0x588f32 
00588f23  push 0x40 
00588f25  push 0x40dadc 
00588f2a  push ebx 
00588f2b  push eax 
00588f2c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588f32  mov ecx, dword ptr [esi] 
00588f34  mov ebx, dword ptr [ebp - 0x30] 
00588f37  push 0x40c928 
00588f3c  push 0 
00588f3e  push 4 
00588f40  push esi 
00588f41  call dword ptr [ecx + 0x344] 
00588f47  push eax 
00588f48  lea edx, [ebp - 0x1c] 
00588f4b  push edx 
00588f4c  call edi 
00588f4e  push eax 
00588f4f  lea eax, [ebp - 0x44] 
00588f52  push eax 
00588f53  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00588f59  add esp, 0x10 
00588f5c  push eax 
00588f5d  call dword ptr [0x5ea3d4] __vbaCastObjVar
00588f63  push eax 
00588f64  lea ecx, [ebp - 0x20] 
00588f67  push ecx 
00588f68  call edi 
00588f6a  mov esi, eax 
00588f6c  lea eax, [ebp - 0x24] 
00588f6f  push eax 
00588f70  lea ecx, [ebp - 0x54] 
00588f73  push ecx 
00588f74  mov dword ptr [ebp - 0x4c], 1 
00588f7b  mov dword ptr [ebp - 0x54], 2 
00588f82  mov edx, dword ptr [esi] 
00588f84  push esi 
00588f85  call dword ptr [edx + 0x24] 
00588f88  test eax, eax 
00588f8a  jge 0x588f9b 
00588f8c  push 0x24 
00588f8e  push 0x40c928 
00588f93  push esi 
00588f94  push eax 
00588f95  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588f9b  mov eax, dword ptr [ebp - 0x24] 
00588f9e  mov edx, dword ptr [eax] 
00588fa0  lea ecx, [ebp - 0x28] 
00588fa3  push ecx 
00588fa4  push eax 
00588fa5  mov esi, eax 
00588fa7  call dword ptr [edx + 0x34] 
00588faa  test eax, eax 
00588fac  jge 0x588fbd 
00588fae  push 0x34 
00588fb0  push 0x40c970 
00588fb5  push esi 
00588fb6  push eax 
00588fb7  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588fbd  mov eax, dword ptr [ebp - 0x28] 
00588fc0  push eax 
00588fc1  lea edx, [ebp - 0x34] 
00588fc4  mov dword ptr [ebp - 0x28], 0 
00588fcb  mov esi, dword ptr [ebx] 
00588fcd  push edx 
00588fce  call edi 
00588fd0  push eax 
00588fd1  push ebx 
00588fd2  call dword ptr [esi + 0x5c] 
00588fd5  test eax, eax 
00588fd7  jge 0x588fe8 
00588fd9  push 0x5c 
00588fdb  push 0x40c980 
00588fe0  push ebx 
00588fe1  push eax 
00588fe2  call dword ptr [0x5ea324] __vbaHresultCheckObj
00588fe8  lea eax, [ebp - 0x30] 
00588feb  push eax 
00588fec  lea ecx, [ebp - 0x34] 
00588fef  push ecx 
00588ff0  lea edx, [ebp - 0x2c] 
00588ff3  push edx 
00588ff4  lea eax, [ebp - 0x24] 
00588ff7  push eax 
00588ff8  lea ecx, [ebp - 0x20] 
00588ffb  push ecx 
00588ffc  lea edx, [ebp - 0x1c] 
00588fff  push edx 
00589000  push 6 
00589002  call dword ptr [0x5ea300] __vbaFreeObjList
00589008  add esp, 0x1c 
0058900b  lea eax, [ebp - 0x54] 
0058900e  push eax 
0058900f  lea ecx, [ebp - 0x44] 
00589012  push ecx 
00589013  push 2 
00589015  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058901b  add esp, 0xc 
0058901e  xor ebx, ebx 
00589020  mov dword ptr [ebp - 4], ebx 
00589023  push 0x589073 
00589028  jmp 0x589072 
0058902a  lea ecx, [ebp - 0x18] 
0058902d  call dword ptr [0x5ea510] __vbaFreeStr
00589033  lea edx, [ebp - 0x34] 
00589036  push edx 
00589037  lea eax, [ebp - 0x30] 
0058903a  push eax 
0058903b  lea ecx, [ebp - 0x2c] 
0058903e  push ecx 
0058903f  lea edx, [ebp - 0x28] 
00589042  push edx 
00589043  lea eax, [ebp - 0x24] 
00589046  push eax 
00589047  lea ecx, [ebp - 0x20] 
0058904a  push ecx 
0058904b  lea edx, [ebp - 0x1c] 
0058904e  push edx 
0058904f  push 7 
00589051  call dword ptr [0x5ea300] __vbaFreeObjList
00589057  add esp, 0x20 
0058905a  lea eax, [ebp - 0x64] 
0058905d  push eax 
0058905e  lea ecx, [ebp - 0x54] 
00589061  push ecx 
00589062  lea edx, [ebp - 0x44] 
00589065  push edx 
00589066  push 3 
00589068  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058906e  add esp, 0x10 
00589071  ret  
00589072  ret  
00589073  mov eax, dword ptr [ebp + 8] 
00589076  mov ecx, dword ptr [eax] 
00589078  push eax 
00589079  call dword ptr [ecx + 8] 
0058907c  mov ecx, dword ptr [ebp - 0x14] 
0058907f  mov eax, dword ptr [ebp - 4] 
00589082  pop edi 
00589083  pop esi 
00589084  mov dword ptr fs:[0], ecx 
0058908b  pop ebx 
0058908c  mov esp, ebp 
0058908e  pop ebp 
0058908f  ret 8 
00589092  nop  
00589093  nop  
00589094  nop  
00589095  nop  
00589096  nop  
00589097  nop  
00589098  nop  
00589099  nop  
0058909a  nop  
0058909b  nop  
0058909c  nop  
0058909d  nop  
0058909e  nop  
0058909f  nop  
