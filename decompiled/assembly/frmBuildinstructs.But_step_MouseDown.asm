00559090  push ebp 
00559091  mov ebp, esp 
00559093  sub esp, 0xc 
00559096  push 0x402376 
0055909b  mov eax, dword ptr fs:[0] 
005590a1  push eax 
005590a2  mov dword ptr fs:[0], esp 
005590a9  sub esp, 0x84 
005590af  push ebx 
005590b0  push esi 
005590b1  push edi 
005590b2  mov edi, dword ptr [ebp + 8] 
005590b5  mov eax, edi 
005590b7  and edi, 0xfffffffe 
005590ba  mov ecx, dword ptr [edi] 
005590bc  mov dword ptr [ebp - 0xc], esp 
005590bf  and eax, 1 
005590c2  mov dword ptr [ebp - 8], 0x401100 
005590c9  push edi 
005590ca  mov dword ptr [ebp - 4], eax 
005590cd  mov dword ptr [ebp + 8], edi 
005590d0  call dword ptr [ecx + 4] 
005590d3  mov edx, dword ptr [ebp + 0x10] 
005590d6  xor esi, esi 
005590d8  cmp word ptr [edx], 1 
005590dc  mov dword ptr [ebp - 0x18], esi 
005590df  mov dword ptr [ebp - 0x1c], esi 
005590e2  mov dword ptr [ebp - 0x20], esi 
005590e5  mov dword ptr [ebp - 0x24], esi 
005590e8  mov dword ptr [ebp - 0x28], esi 
005590eb  mov dword ptr [ebp - 0x2c], esi 
005590ee  mov dword ptr [ebp - 0x30], esi 
005590f1  mov dword ptr [ebp - 0x34], esi 
005590f4  mov dword ptr [ebp - 0x44], esi 
005590f7  mov dword ptr [ebp - 0x54], esi 
005590fa  mov dword ptr [ebp - 0x64], esi 
005590fd  jne 0x55952c 
00559103  push 0x5e017c 
00559108  lea eax, [ebp - 0x64] 
0055910b  push eax 
0055910c  mov dword ptr [ebp - 0x5c], 1 
00559113  mov dword ptr [ebp - 0x64], 0x8002 
0055911a  call dword ptr [0x5ea3c0] __vbaVarTstEq
00559120  test ax, ax 
00559123  je 0x55917c 
00559125  mov edi, dword ptr [ebp + 0xc] 
00559128  cmp word ptr [edi], si 
0055912b  jne 0x55914d 
0055912d  mov edx, 0x40e0e0 
00559132  lea ecx, [ebp - 0x18] 
00559135  call dword ptr [0x5ea474] __vbaStrCopy
0055913b  lea ecx, [ebp - 0x18] 
0055913e  push ecx 
0055913f  call 0x5b0550 
00559144  lea ecx, [ebp - 0x18] 
00559147  call dword ptr [0x5ea510] __vbaFreeStr
0055914d  cmp word ptr [edi], 1 
00559151  jne 0x55952c 
00559157  mov edx, 0x40e0f0 
0055915c  lea ecx, [ebp - 0x18] 
0055915f  call dword ptr [0x5ea474] __vbaStrCopy
00559165  lea edx, [ebp - 0x18] 
00559168  push edx 
00559169  call 0x5b0550 
0055916e  lea ecx, [ebp - 0x18] 
00559171  call dword ptr [0x5ea510] __vbaFreeStr
00559177  jmp 0x55952c 
0055917c  push 0x5e0368 
00559181  call dword ptr [0x5ea4a0] __vbaI4Var
00559187  mov dword ptr [ebp - 0x5c], eax 
0055918a  mov eax, dword ptr [0x5e0574] 
0055918f  cmp eax, esi 
00559191  mov dword ptr [ebp - 0x64], 3 
00559198  jne 0x5591af 
0055919a  push 0x5e0574 
0055919f  push 0x402f1c 
005591a4  call dword ptr [0x5ea460] __vbaNew2
005591aa  mov eax, dword ptr [0x5e0574] 
005591af  mov edx, dword ptr [ebp - 0x64] 
005591b2  sub esp, 0x10 
005591b5  mov ecx, esp 
005591b7  mov dword ptr [ecx], edx 
005591b9  mov edx, dword ptr [ebp - 0x60] 
005591bc  mov dword ptr [ecx + 4], edx 
005591bf  mov edx, dword ptr [ebp - 0x5c] 
005591c2  mov dword ptr [ecx + 8], edx 
005591c5  mov edx, dword ptr [ebp - 0x58] 
005591c8  push 1 
005591ca  push 0x14 
005591cc  mov dword ptr [ecx + 0xc], edx 
005591cf  mov ecx, dword ptr [eax] 
005591d1  push eax 
005591d2  call dword ptr [ecx + 0x2fc] 
005591d8  mov ebx, dword ptr [0x5ea358] 
005591de  push eax 
005591df  lea edx, [ebp - 0x1c] 
005591e2  push edx 
005591e3  call ebx 
005591e5  push eax 
005591e6  lea eax, [ebp - 0x44] 
005591e9  push eax 
005591ea  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005591f0  add esp, 0x20 
005591f3  push eax 
005591f4  call dword ptr [0x5ea37c] __vbaBoolVar
005591fa  xor esi, esi 
005591fc  mov si, ax 
005591ff  neg si 
00559202  lea ecx, [ebp - 0x1c] 
00559205  sbb esi, esi 
00559207  inc esi 
00559208  neg esi 
0055920a  call dword ptr [0x5ea514] __vbaFreeObj
00559210  lea ecx, [ebp - 0x44] 
00559213  call dword ptr [0x5ea2d8] __vbaFreeVar
00559219  test si, si 
0055921c  je 0x559277 
0055921e  mov eax, dword ptr [0x5e0574] 
00559223  test eax, eax 
00559225  jne 0x559237 
00559227  push 0x5e0574 
0055922c  push 0x402f1c 
00559231  call dword ptr [0x5ea460] __vbaNew2
00559237  mov esi, dword ptr [0x5e0574] 
0055923d  mov edx, 0x5e0368 
00559242  lea ecx, [ebp - 0x44] 
00559245  call dword ptr [0x5ea4d0] __vbaVarCopy
0055924b  mov ecx, dword ptr [esi] 
0055924d  lea edx, [ebp - 0x44] 
00559250  push edx 
00559251  push esi 
00559252  call dword ptr [ecx + 0x6fc] 
00559258  test eax, eax 
0055925a  jge 0x55926e 
0055925c  push 0x6fc 
00559261  push 0x40cbb8 
00559266  push esi 
00559267  push eax 
00559268  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055926e  lea ecx, [ebp - 0x44] 
00559271  call dword ptr [0x5ea2d8] __vbaFreeVar
00559277  mov eax, dword ptr [ebp + 0xc] 
0055927a  movsx eax, word ptr [eax] 
0055927d  sub eax, 0 
00559280  je 0x5593da 
00559286  dec eax 
00559287  jne 0x55952a 
0055928d  mov ecx, dword ptr [edi] 
0055928f  push edi 
00559290  call dword ptr [ecx + 0x2fc] 
00559296  push eax 
00559297  lea edx, [ebp - 0x1c] 
0055929a  push edx 
0055929b  call ebx 
0055929d  mov esi, eax 
0055929f  mov eax, dword ptr [esi] 
005592a1  push -1 
005592a3  push esi 
005592a4  call dword ptr [eax + 0x5c] 
005592a7  test eax, eax 
005592a9  jge 0x5592ba 
005592ab  push 0x5c 
005592ad  push 0x40e0fc 
005592b2  push esi 
005592b3  push eax 
005592b4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005592ba  lea ecx, [ebp - 0x1c] 
005592bd  call dword ptr [0x5ea514] __vbaFreeObj
005592c3  mov ecx, dword ptr [edi] 
005592c5  push edi 
005592c6  call dword ptr [ecx + 0x304] 
005592cc  push eax 
005592cd  lea edx, [ebp - 0x2c] 
005592d0  push edx 
005592d1  call ebx 
005592d3  lea ecx, [ebp - 0x30] 
005592d6  push ecx 
005592d7  mov esi, eax 
005592d9  mov eax, dword ptr [esi] 
005592db  push 1 
005592dd  push esi 
005592de  call dword ptr [eax + 0x40] 
005592e1  test eax, eax 
005592e3  jge 0x5592f4 
005592e5  push 0x40 
005592e7  push 0x40dadc 
005592ec  push esi 
005592ed  push eax 
005592ee  call dword ptr [0x5ea324] __vbaHresultCheckObj
005592f4  mov edx, dword ptr [edi] 
005592f6  mov esi, dword ptr [ebp - 0x30] 
005592f9  push 0x40c928 
005592fe  push 0 
00559300  push 4 
00559302  push edi 
00559303  call dword ptr [edx + 0x314] 
00559309  push eax 
0055930a  lea eax, [ebp - 0x1c] 
0055930d  push eax 
0055930e  call ebx 
00559310  push eax 
00559311  lea ecx, [ebp - 0x44] 
00559314  push ecx 
00559315  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055931b  add esp, 0x10 
0055931e  push eax 
0055931f  call dword ptr [0x5ea3d4] __vbaCastObjVar
00559325  push eax 
00559326  lea edx, [ebp - 0x20] 
00559329  push edx 
0055932a  call ebx 
0055932c  lea ecx, [ebp - 0x24] 
0055932f  push ecx 
00559330  lea edx, [ebp - 0x54] 
00559333  mov edi, eax 
00559335  push edx 
00559336  mov dword ptr [ebp - 0x4c], 4 
0055933d  mov dword ptr [ebp - 0x54], 2 
00559344  mov eax, dword ptr [edi] 
00559346  push edi 
00559347  call dword ptr [eax + 0x24] 
0055934a  test eax, eax 
0055934c  jge 0x55935d 
0055934e  push 0x24 
00559350  push 0x40c928 
00559355  push edi 
00559356  push eax 
00559357  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055935d  mov eax, dword ptr [ebp - 0x24] 
00559360  mov ecx, dword ptr [eax] 
00559362  lea edx, [ebp - 0x28] 
00559365  push edx 
00559366  push eax 
00559367  mov edi, eax 
00559369  call dword ptr [ecx + 0x34] 
0055936c  test eax, eax 
0055936e  jge 0x55937f 
00559370  push 0x34 
00559372  push 0x40c970 
00559377  push edi 
00559378  push eax 
00559379  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055937f  mov eax, dword ptr [ebp - 0x28] 
00559382  push eax 
00559383  lea eax, [ebp - 0x34] 
00559386  mov dword ptr [ebp - 0x28], 0 
0055938d  mov edi, dword ptr [esi] 
0055938f  push eax 
00559390  call ebx 
00559392  push eax 
00559393  push esi 
00559394  call dword ptr [edi + 0x64] 
00559397  test eax, eax 
00559399  jge 0x5593aa 
0055939b  push 0x64 
0055939d  push 0x40d8e0 
005593a2  push esi 
005593a3  push eax 
005593a4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005593aa  lea ecx, [ebp - 0x30] 
005593ad  push ecx 
005593ae  lea edx, [ebp - 0x34] 
005593b1  push edx 
005593b2  lea eax, [ebp - 0x2c] 
005593b5  push eax 
005593b6  lea ecx, [ebp - 0x24] 
005593b9  push ecx 
005593ba  lea edx, [ebp - 0x20] 
005593bd  push edx 
005593be  lea eax, [ebp - 0x1c] 
005593c1  push eax 
005593c2  push 6 
005593c4  call dword ptr [0x5ea300] __vbaFreeObjList
005593ca  add esp, 0x1c 
005593cd  lea ecx, [ebp - 0x54] 
005593d0  push ecx 
005593d1  lea edx, [ebp - 0x44] 
005593d4  push edx 
005593d5  jmp 0x55951f 
005593da  mov eax, dword ptr [edi] 
005593dc  push edi 
005593dd  call dword ptr [eax + 0x300] 
005593e3  push eax 
005593e4  lea ecx, [ebp - 0x1c] 
005593e7  push ecx 
005593e8  call ebx 
005593ea  mov esi, eax 
005593ec  mov edx, dword ptr [esi] 
005593ee  push -1 
005593f0  push esi 
005593f1  call dword ptr [edx + 0x5c] 
005593f4  test eax, eax 
005593f6  jge 0x559407 
005593f8  push 0x5c 
005593fa  push 0x40e0fc 
005593ff  push esi 
00559400  push eax 
00559401  call dword ptr [0x5ea324] __vbaHresultCheckObj
00559407  lea ecx, [ebp - 0x1c] 
0055940a  call dword ptr [0x5ea514] __vbaFreeObj
00559410  mov eax, dword ptr [edi] 
00559412  push edi 
00559413  call dword ptr [eax + 0x304] 
00559419  push eax 
0055941a  lea ecx, [ebp - 0x2c] 
0055941d  push ecx 
0055941e  call ebx 
00559420  mov esi, eax 
00559422  mov edx, dword ptr [esi] 
00559424  lea eax, [ebp - 0x30] 
00559427  push eax 
00559428  push 0 
0055942a  push esi 
0055942b  call dword ptr [edx + 0x40] 
0055942e  test eax, eax 
00559430  jge 0x559441 
00559432  push 0x40 
00559434  push 0x40dadc 
00559439  push esi 
0055943a  push eax 
0055943b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00559441  mov ecx, dword ptr [edi] 
00559443  mov esi, dword ptr [ebp - 0x30] 
00559446  push 0x40c928 
0055944b  push 0 
0055944d  push 4 
0055944f  push edi 
00559450  call dword ptr [ecx + 0x314] 
00559456  push eax 
00559457  lea edx, [ebp - 0x1c] 
0055945a  push edx 
0055945b  call ebx 
0055945d  push eax 
0055945e  lea eax, [ebp - 0x44] 
00559461  push eax 
00559462  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00559468  add esp, 0x10 
0055946b  push eax 
0055946c  call dword ptr [0x5ea3d4] __vbaCastObjVar
00559472  push eax 
00559473  lea ecx, [ebp - 0x20] 
00559476  push ecx 
00559477  call ebx 
00559479  mov edi, eax 
0055947b  mov eax, 2 
00559480  mov dword ptr [ebp - 0x4c], eax 
00559483  mov dword ptr [ebp - 0x54], eax 
00559486  mov edx, dword ptr [edi] 
00559488  lea eax, [ebp - 0x24] 
0055948b  push eax 
0055948c  lea ecx, [ebp - 0x54] 
0055948f  push ecx 
00559490  push edi 
00559491  call dword ptr [edx + 0x24] 
00559494  test eax, eax 
00559496  jge 0x5594a7 
00559498  push 0x24 
0055949a  push 0x40c928 
0055949f  push edi 
005594a0  push eax 
005594a1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005594a7  mov eax, dword ptr [ebp - 0x24] 
005594aa  mov edx, dword ptr [eax] 
005594ac  lea ecx, [ebp - 0x28] 
005594af  push ecx 
005594b0  push eax 
005594b1  mov edi, eax 
005594b3  call dword ptr [edx + 0x34] 
005594b6  test eax, eax 
005594b8  jge 0x5594c9 
005594ba  push 0x34 
005594bc  push 0x40c970 
005594c1  push edi 
005594c2  push eax 
005594c3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005594c9  mov eax, dword ptr [ebp - 0x28] 
005594cc  push eax 
005594cd  lea edx, [ebp - 0x34] 
005594d0  mov dword ptr [ebp - 0x28], 0 
005594d7  mov edi, dword ptr [esi] 
005594d9  push edx 
005594da  call ebx 
005594dc  push eax 
005594dd  push esi 
005594de  call dword ptr [edi + 0x64] 
005594e1  test eax, eax 
005594e3  jge 0x5594f4 
005594e5  push 0x64 
005594e7  push 0x40d8e0 
005594ec  push esi 
005594ed  push eax 
005594ee  call dword ptr [0x5ea324] __vbaHresultCheckObj
005594f4  lea eax, [ebp - 0x30] 
005594f7  push eax 
005594f8  lea ecx, [ebp - 0x34] 
005594fb  push ecx 
005594fc  lea edx, [ebp - 0x2c] 
005594ff  push edx 
00559500  lea eax, [ebp - 0x24] 
00559503  push eax 
00559504  lea ecx, [ebp - 0x20] 
00559507  push ecx 
00559508  lea edx, [ebp - 0x1c] 
0055950b  push edx 
0055950c  push 6 
0055950e  call dword ptr [0x5ea300] __vbaFreeObjList
00559514  add esp, 0x1c 
00559517  lea eax, [ebp - 0x54] 
0055951a  push eax 
0055951b  lea ecx, [ebp - 0x44] 
0055951e  push ecx 
0055951f  push 2 
00559521  call dword ptr [0x5ea2f0] __vbaFreeVarList
00559527  add esp, 0xc 
0055952a  xor esi, esi 
0055952c  mov dword ptr [ebp - 4], esi 
0055952f  push 0x55957b 
00559534  jmp 0x55957a 
00559536  lea ecx, [ebp - 0x18] 
00559539  call dword ptr [0x5ea510] __vbaFreeStr
0055953f  lea edx, [ebp - 0x34] 
00559542  push edx 
00559543  lea eax, [ebp - 0x30] 
00559546  push eax 
00559547  lea ecx, [ebp - 0x2c] 
0055954a  push ecx 
0055954b  lea edx, [ebp - 0x28] 
0055954e  push edx 
0055954f  lea eax, [ebp - 0x24] 
00559552  push eax 
00559553  lea ecx, [ebp - 0x20] 
00559556  push ecx 
00559557  lea edx, [ebp - 0x1c] 
0055955a  push edx 
0055955b  push 7 
0055955d  call dword ptr [0x5ea300] __vbaFreeObjList
00559563  add esp, 0x20 
00559566  lea eax, [ebp - 0x54] 
00559569  push eax 
0055956a  lea ecx, [ebp - 0x44] 
0055956d  push ecx 
0055956e  push 2 
00559570  call dword ptr [0x5ea2f0] __vbaFreeVarList
00559576  add esp, 0xc 
00559579  ret  
0055957a  ret  
0055957b  mov eax, dword ptr [ebp + 8] 
0055957e  mov edx, dword ptr [eax] 
00559580  push eax 
00559581  call dword ptr [edx + 8] 
00559584  mov ecx, dword ptr [ebp - 0x14] 
00559587  mov eax, dword ptr [ebp - 4] 
0055958a  pop edi 
0055958b  pop esi 
0055958c  mov dword ptr fs:[0], ecx 
00559593  pop ebx 
00559594  mov esp, ebp 
00559596  pop ebp 
00559597  ret 0x18 
0055959a  nop  
0055959b  nop  
0055959c  nop  
0055959d  nop  
0055959e  nop  
0055959f  nop  
