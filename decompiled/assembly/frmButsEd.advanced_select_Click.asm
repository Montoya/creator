00563e90  push ebp 
00563e91  mov ebp, esp 
00563e93  sub esp, 0xc 
00563e96  push 0x402376 
00563e9b  mov eax, dword ptr fs:[0] 
00563ea1  push eax 
00563ea2  mov dword ptr fs:[0], esp 
00563ea9  sub esp, 0xdc 
00563eaf  push ebx 
00563eb0  push esi 
00563eb1  push edi 
00563eb2  mov edi, dword ptr [ebp + 8] 
00563eb5  mov eax, edi 
00563eb7  and edi, 0xfffffffe 
00563eba  mov ecx, dword ptr [edi] 
00563ebc  mov dword ptr [ebp - 0xc], esp 
00563ebf  and eax, 1 
00563ec2  mov dword ptr [ebp - 8], 0x4011a8 
00563ec9  push edi 
00563eca  mov dword ptr [ebp - 4], eax 
00563ecd  mov dword ptr [ebp + 8], edi 
00563ed0  call dword ptr [ecx + 4] 
00563ed3  xor esi, esi 
00563ed5  push 0x5e017c 
00563eda  lea edx, [ebp - 0x80] 
00563edd  mov dword ptr [ebp - 0x80], esi 
00563ee0  push edx 
00563ee1  mov dword ptr [ebp - 0x24], esi 
00563ee4  mov dword ptr [ebp - 0x34], esi 
00563ee7  mov dword ptr [ebp - 0x38], esi 
00563eea  mov dword ptr [ebp - 0x3c], esi 
00563eed  mov dword ptr [ebp - 0x40], esi 
00563ef0  mov dword ptr [ebp - 0x44], esi 
00563ef3  mov dword ptr [ebp - 0x48], esi 
00563ef6  mov dword ptr [ebp - 0x4c], esi 
00563ef9  mov dword ptr [ebp - 0x50], esi 
00563efc  mov dword ptr [ebp - 0x60], esi 
00563eff  mov dword ptr [ebp - 0x70], esi 
00563f02  mov dword ptr [ebp - 0x90], esi 
00563f08  mov dword ptr [ebp - 0xa0], esi 
00563f0e  mov dword ptr [ebp - 0x78], 1 
00563f15  mov dword ptr [ebp - 0x80], 0x8002 
00563f1c  call dword ptr [0x5ea3c0] __vbaVarTstEq
00563f22  test ax, ax 
00563f25  je 0x563f4c 
00563f27  mov edx, 0x40e89c 
00563f2c  lea ecx, [ebp - 0x38] 
00563f2f  call dword ptr [0x5ea474] __vbaStrCopy
00563f35  lea eax, [ebp - 0x38] 
00563f38  push eax 
00563f39  call 0x5b0550 
00563f3e  lea ecx, [ebp - 0x38] 
00563f41  call dword ptr [0x5ea510] __vbaFreeStr
00563f47  jmp 0x564852 
00563f4c  lea ecx, [ebp - 0x34] 
00563f4f  push ecx 
00563f50  call dword ptr [0x5ea4a0] __vbaI4Var
00563f56  mov dword ptr [ebp - 0x78], eax 
00563f59  mov eax, dword ptr [0x5e0574] 
00563f5e  or esi, 0xffffffff 
00563f61  test eax, eax 
00563f63  mov ebx, 3 
00563f68  mov dword ptr [ebp - 0x80], ebx 
00563f6b  mov dword ptr [ebp - 0x98], esi 
00563f71  jne 0x563f88 
00563f73  push 0x5e0574 
00563f78  push 0x402f1c 
00563f7d  call dword ptr [0x5ea460] __vbaNew2
00563f83  mov eax, dword ptr [0x5e0574] 
00563f88  mov ecx, dword ptr [ebp - 0x80] 
00563f8b  sub esp, 0x10 
00563f8e  mov edx, esp 
00563f90  mov dword ptr [edx], ecx 
00563f92  mov ecx, dword ptr [ebp - 0x7c] 
00563f95  mov dword ptr [edx + 4], ecx 
00563f98  mov ecx, dword ptr [ebp - 0x78] 
00563f9b  mov dword ptr [edx + 8], ecx 
00563f9e  mov ecx, dword ptr [ebp - 0x74] 
00563fa1  mov dword ptr [edx + 0xc], ecx 
00563fa4  mov ecx, dword ptr [ebp - 0x8c] 
00563faa  sub esp, 0x10 
00563fad  mov edx, esp 
00563faf  mov dword ptr [edx], ebx 
00563fb1  mov dword ptr [edx + 4], ecx 
00563fb4  mov ecx, dword ptr [ebp - 0x84] 
00563fba  mov dword ptr [edx + 8], esi 
00563fbd  mov dword ptr [edx + 0xc], ecx 
00563fc0  sub esp, 0x10 
00563fc3  mov edx, esp 
00563fc5  mov ecx, 3 
00563fca  mov dword ptr [edx], ecx 
00563fcc  mov ecx, dword ptr [ebp - 0x9c] 
00563fd2  mov dword ptr [edx + 4], ecx 
00563fd5  mov ecx, dword ptr [ebp - 0x98] 
00563fdb  mov dword ptr [edx + 8], ecx 
00563fde  mov ecx, dword ptr [ebp - 0x94] 
00563fe4  push 3 
00563fe6  push 0xa 
00563fe8  mov dword ptr [edx + 0xc], ecx 
00563feb  mov edx, dword ptr [eax] 
00563fed  push eax 
00563fee  call dword ptr [edx + 0x2fc] 
00563ff4  mov esi, dword ptr [0x5ea358] 
00563ffa  push eax 
00563ffb  lea eax, [ebp - 0x3c] 
00563ffe  push eax 
00563fff  call esi 
00564001  push eax 
00564002  call dword ptr [0x5ea2e4] __vbaLateIdCall
00564008  mov ebx, dword ptr [0x5ea514] 
0056400e  add esp, 0x3c 
00564011  lea ecx, [ebp - 0x3c] 
00564014  call ebx 
00564016  mov ecx, dword ptr [ebp + 0xc] 
00564019  movsx eax, word ptr [ecx] 
0056401c  dec eax 
0056401d  cmp eax, 5 
00564020  ja 0x564721 
00564026  jmp dword ptr [eax*4 + 0x5648cc] 
0056402d  mov edx, dword ptr [edi] 
0056402f  push edi 
00564030  call dword ptr [edx + 0x34c] 
00564036  push eax 
00564037  lea eax, [ebp - 0x50] 
0056403a  push eax 
0056403b  call esi 
0056403d  mov ecx, dword ptr [edi] 
0056403f  push 0x40c928 
00564044  push 0 
00564046  push 4 
00564048  push edi 
00564049  mov dword ptr [ebp - 0xb4], eax 
0056404f  call dword ptr [ecx + 0x3c4] 
00564055  push eax 
00564056  lea edx, [ebp - 0x3c] 
00564059  push edx 
0056405a  call esi 
0056405c  push eax 
0056405d  lea eax, [ebp - 0x60] 
00564060  push eax 
00564061  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00564067  add esp, 0x10 
0056406a  push eax 
0056406b  call dword ptr [0x5ea3d4] __vbaCastObjVar
00564071  push eax 
00564072  lea ecx, [ebp - 0x40] 
00564075  push ecx 
00564076  call esi 
00564078  mov ebx, eax 
0056407a  lea eax, [ebp - 0x44] 
0056407d  push eax 
0056407e  lea ecx, [ebp - 0x70] 
00564081  push ecx 
00564082  mov dword ptr [ebp - 0x68], 6 
00564089  mov dword ptr [ebp - 0x70], 2 
00564090  mov edx, dword ptr [ebx] 
00564092  push ebx 
00564093  call dword ptr [edx + 0x24] 
00564096  test eax, eax 
00564098  jge 0x5640a9 
0056409a  push 0x24 
0056409c  push 0x40c928 
005640a1  push ebx 
005640a2  push eax 
005640a3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005640a9  mov eax, dword ptr [ebp - 0x44] 
005640ac  mov edx, dword ptr [eax] 
005640ae  lea ecx, [ebp - 0x48] 
005640b1  push ecx 
005640b2  push eax 
005640b3  mov ebx, eax 
005640b5  call dword ptr [edx + 0x34] 
005640b8  test eax, eax 
005640ba  jge 0x5640cb 
005640bc  push 0x34 
005640be  push 0x40c970 
005640c3  push ebx 
005640c4  push eax 
005640c5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005640cb  mov eax, dword ptr [ebp - 0x48] 
005640ce  mov edx, dword ptr [ebp - 0xb4] 
005640d4  push eax 
005640d5  lea eax, [ebp - 0x4c] 
005640d8  mov dword ptr [ebp - 0x48], 0 
005640df  mov ebx, dword ptr [edx] 
005640e1  push eax 
005640e2  call esi 
005640e4  mov dword ptr [ebp - 0xdc], ebx 
005640ea  mov ebx, dword ptr [ebp - 0xb4] 
005640f0  mov ecx, dword ptr [ebp - 0xdc] 
005640f6  push eax 
005640f7  push ebx 
005640f8  call dword ptr [ecx + 0x5c] 
005640fb  test eax, eax 
005640fd  jge 0x56410e 
005640ff  push 0x5c 
00564101  push 0x40c980 
00564106  push ebx 
00564107  push eax 
00564108  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056410e  lea edx, [ebp - 0x50] 
00564111  push edx 
00564112  lea eax, [ebp - 0x4c] 
00564115  push eax 
00564116  lea ecx, [ebp - 0x44] 
00564119  push ecx 
0056411a  lea edx, [ebp - 0x40] 
0056411d  push edx 
0056411e  lea eax, [ebp - 0x3c] 
00564121  push eax 
00564122  push 5 
00564124  call dword ptr [0x5ea300] __vbaFreeObjList
0056412a  add esp, 0x18 
0056412d  lea ecx, [ebp - 0x70] 
00564130  push ecx 
00564131  lea edx, [ebp - 0x60] 
00564134  push edx 
00564135  push 2 
00564137  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056413d  mov eax, 8 
00564142  mov dword ptr [ebp - 0x80], eax 
00564145  mov dword ptr [ebp - 0x90], eax 
0056414b  mov eax, dword ptr [ebp + 0xc] 
0056414e  movsx ecx, word ptr [eax] 
00564151  mov eax, dword ptr [0x5e0588] 
00564156  add esp, 0xc 
00564159  test eax, eax 
0056415b  mov dword ptr [ebp - 0x78], 0x40e8c4 
00564162  mov ebx, 0x40e8f4 
00564167  mov dword ptr [ebp - 0x98], ecx 
0056416d  jne 0x564184 
0056416f  push 0x5e0588 
00564174  push 0x4090f8 
00564179  call dword ptr [0x5ea460] __vbaNew2
0056417f  mov eax, dword ptr [0x5e0588] 
00564184  mov ecx, dword ptr [ebp - 0x80] 
00564187  sub esp, 0x10 
0056418a  mov edx, esp 
0056418c  mov dword ptr [edx], ecx 
0056418e  mov ecx, dword ptr [ebp - 0x7c] 
00564191  mov dword ptr [edx + 4], ecx 
00564194  mov ecx, dword ptr [ebp - 0x78] 
00564197  mov dword ptr [edx + 8], ecx 
0056419a  mov ecx, dword ptr [ebp - 0x74] 
0056419d  mov dword ptr [edx + 0xc], ecx 
005641a0  mov ecx, dword ptr [ebp - 0x90] 
005641a6  sub esp, 0x10 
005641a9  mov edx, esp 
005641ab  mov dword ptr [edx], ecx 
005641ad  mov ecx, dword ptr [ebp - 0x8c] 
005641b3  mov dword ptr [edx + 4], ecx 
005641b6  mov ecx, dword ptr [ebp - 0x84] 
005641bc  mov dword ptr [edx + 8], ebx 
005641bf  mov dword ptr [edx + 0xc], ecx 
005641c2  jmp 0x5646d1 
005641c7  mov ecx, dword ptr [edi] 
005641c9  push edi 
005641ca  call dword ptr [ecx + 0x34c] 
005641d0  push eax 
005641d1  lea edx, [ebp - 0x50] 
005641d4  push edx 
005641d5  call esi 
005641d7  push 0x40c928 
005641dc  push 0 
005641de  push 4 
005641e0  mov dword ptr [ebp - 0xb4], eax 
005641e6  mov eax, dword ptr [edi] 
005641e8  push edi 
005641e9  call dword ptr [eax + 0x3c4] 
005641ef  push eax 
005641f0  lea ecx, [ebp - 0x3c] 
005641f3  push ecx 
005641f4  call esi 
005641f6  push eax 
005641f7  lea edx, [ebp - 0x60] 
005641fa  push edx 
005641fb  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00564201  add esp, 0x10 
00564204  push eax 
00564205  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056420b  push eax 
0056420c  lea eax, [ebp - 0x40] 
0056420f  push eax 
00564210  call esi 
00564212  mov ebx, eax 
00564214  lea edx, [ebp - 0x44] 
00564217  push edx 
00564218  lea eax, [ebp - 0x70] 
0056421b  push eax 
0056421c  mov dword ptr [ebp - 0x68], 7 
00564223  mov dword ptr [ebp - 0x70], 2 
0056422a  mov ecx, dword ptr [ebx] 
0056422c  push ebx 
0056422d  call dword ptr [ecx + 0x24] 
00564230  test eax, eax 
00564232  jge 0x564243 
00564234  push 0x24 
00564236  push 0x40c928 
0056423b  push ebx 
0056423c  push eax 
0056423d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00564243  mov eax, dword ptr [ebp - 0x44] 
00564246  mov ecx, dword ptr [eax] 
00564248  lea edx, [ebp - 0x48] 
0056424b  push edx 
0056424c  push eax 
0056424d  mov ebx, eax 
0056424f  call dword ptr [ecx + 0x34] 
00564252  test eax, eax 
00564254  jge 0x564265 
00564256  push 0x34 
00564258  push 0x40c970 
0056425d  push ebx 
0056425e  push eax 
0056425f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00564265  mov eax, dword ptr [ebp - 0x48] 
00564268  mov ecx, dword ptr [ebp - 0xb4] 
0056426e  push eax 
0056426f  lea edx, [ebp - 0x4c] 
00564272  mov dword ptr [ebp - 0x48], 0 
00564279  mov ebx, dword ptr [ecx] 
0056427b  push edx 
0056427c  call esi 
0056427e  push eax 
0056427f  mov dword ptr [ebp - 0xe0], ebx 
00564285  mov ebx, dword ptr [ebp - 0xb4] 
0056428b  mov eax, dword ptr [ebp - 0xe0] 
00564291  push ebx 
00564292  call dword ptr [eax + 0x5c] 
00564295  test eax, eax 
00564297  jge 0x5644d2 
0056429d  jmp 0x5644c3 
005642a2  mov ecx, dword ptr [edi] 
005642a4  push edi 
005642a5  call dword ptr [ecx + 0x34c] 
005642ab  push eax 
005642ac  lea edx, [ebp - 0x50] 
005642af  push edx 
005642b0  call esi 
005642b2  push 0x40c928 
005642b7  push 0 
005642b9  push 4 
005642bb  mov dword ptr [ebp - 0xb4], eax 
005642c1  mov eax, dword ptr [edi] 
005642c3  push edi 
005642c4  call dword ptr [eax + 0x3c4] 
005642ca  push eax 
005642cb  lea ecx, [ebp - 0x3c] 
005642ce  push ecx 
005642cf  call esi 
005642d1  push eax 
005642d2  lea edx, [ebp - 0x60] 
005642d5  push edx 
005642d6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005642dc  add esp, 0x10 
005642df  push eax 
005642e0  call dword ptr [0x5ea3d4] __vbaCastObjVar
005642e6  push eax 
005642e7  lea eax, [ebp - 0x40] 
005642ea  push eax 
005642eb  call esi 
005642ed  mov ebx, eax 
005642ef  lea edx, [ebp - 0x44] 
005642f2  push edx 
005642f3  lea eax, [ebp - 0x70] 
005642f6  push eax 
005642f7  mov dword ptr [ebp - 0x68], 8 
005642fe  mov dword ptr [ebp - 0x70], 2 
00564305  mov ecx, dword ptr [ebx] 
00564307  push ebx 
00564308  call dword ptr [ecx + 0x24] 
0056430b  test eax, eax 
0056430d  jge 0x56431e 
0056430f  push 0x24 
00564311  push 0x40c928 
00564316  push ebx 
00564317  push eax 
00564318  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056431e  mov eax, dword ptr [ebp - 0x44] 
00564321  mov ecx, dword ptr [eax] 
00564323  lea edx, [ebp - 0x48] 
00564326  push edx 
00564327  push eax 
00564328  mov ebx, eax 
0056432a  call dword ptr [ecx + 0x34] 
0056432d  test eax, eax 
0056432f  jge 0x564340 
00564331  push 0x34 
00564333  push 0x40c970 
00564338  push ebx 
00564339  push eax 
0056433a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00564340  mov eax, dword ptr [ebp - 0x48] 
00564343  mov ecx, dword ptr [ebp - 0xb4] 
00564349  push eax 
0056434a  lea edx, [ebp - 0x4c] 
0056434d  mov dword ptr [ebp - 0x48], 0 
00564354  mov ebx, dword ptr [ecx] 
00564356  push edx 
00564357  call esi 
00564359  push eax 
0056435a  mov dword ptr [ebp - 0xe4], ebx 
00564360  mov ebx, dword ptr [ebp - 0xb4] 
00564366  mov eax, dword ptr [ebp - 0xe4] 
0056436c  push ebx 
0056436d  call dword ptr [eax + 0x5c] 
00564370  test eax, eax 
00564372  jge 0x5644d2 
00564378  push 0x5c 
0056437a  push 0x40c980 
0056437f  push ebx 
00564380  push eax 
00564381  call dword ptr [0x5ea324] __vbaHresultCheckObj
00564387  lea ecx, [ebp - 0x50] 
0056438a  push ecx 
0056438b  lea edx, [ebp - 0x4c] 
0056438e  push edx 
0056438f  lea eax, [ebp - 0x44] 
00564392  push eax 
00564393  lea ecx, [ebp - 0x40] 
00564396  push ecx 
00564397  lea edx, [ebp - 0x3c] 
0056439a  push edx 
0056439b  push 5 
0056439d  call dword ptr [0x5ea300] __vbaFreeObjList
005643a3  add esp, 0x18 
005643a6  lea eax, [ebp - 0x70] 
005643a9  push eax 
005643aa  lea ecx, [ebp - 0x60] 
005643ad  push ecx 
005643ae  push 2 
005643b0  call dword ptr [0x5ea2f0] __vbaFreeVarList
005643b6  mov edx, dword ptr [ebp + 0xc] 
005643b9  mov eax, 8 
005643be  mov dword ptr [ebp - 0x80], eax 
005643c1  mov dword ptr [ebp - 0x90], eax 
005643c7  movsx eax, word ptr [edx] 
005643ca  mov dword ptr [ebp - 0x98], eax 
005643d0  mov eax, dword ptr [0x5e0588] 
005643d5  add esp, 0xc 
005643d8  test eax, eax 
005643da  mov dword ptr [ebp - 0x78], 0x40e8c4 
005643e1  mov ebx, 0x40e8f4 
005643e6  jne 0x564693 
005643ec  jmp 0x56467e 
005643f1  mov ecx, dword ptr [edi] 
005643f3  push edi 
005643f4  call dword ptr [ecx + 0x34c] 
005643fa  push eax 
005643fb  lea edx, [ebp - 0x50] 
005643fe  push edx 
005643ff  call esi 
00564401  push 0x40c928 
00564406  push 0 
00564408  push 4 
0056440a  mov dword ptr [ebp - 0xb4], eax 
00564410  mov eax, dword ptr [edi] 
00564412  push edi 
00564413  call dword ptr [eax + 0x3c4] 
00564419  push eax 
0056441a  lea ecx, [ebp - 0x3c] 
0056441d  push ecx 
0056441e  call esi 
00564420  push eax 
00564421  lea edx, [ebp - 0x60] 
00564424  push edx 
00564425  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056442b  add esp, 0x10 
0056442e  push eax 
0056442f  call dword ptr [0x5ea3d4] __vbaCastObjVar
00564435  push eax 
00564436  lea eax, [ebp - 0x40] 
00564439  push eax 
0056443a  call esi 
0056443c  mov ebx, eax 
0056443e  lea edx, [ebp - 0x44] 
00564441  push edx 
00564442  lea eax, [ebp - 0x70] 
00564445  push eax 
00564446  mov dword ptr [ebp - 0x68], 9 
0056444d  mov dword ptr [ebp - 0x70], 2 
00564454  mov ecx, dword ptr [ebx] 
00564456  push ebx 
00564457  call dword ptr [ecx + 0x24] 
0056445a  test eax, eax 
0056445c  jge 0x56446d 
0056445e  push 0x24 
00564460  push 0x40c928 
00564465  push ebx 
00564466  push eax 
00564467  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056446d  mov eax, dword ptr [ebp - 0x44] 
00564470  mov ecx, dword ptr [eax] 
00564472  lea edx, [ebp - 0x48] 
00564475  push edx 
00564476  push eax 
00564477  mov ebx, eax 
00564479  call dword ptr [ecx + 0x34] 
0056447c  test eax, eax 
0056447e  jge 0x56448f 
00564480  push 0x34 
00564482  push 0x40c970 
00564487  push ebx 
00564488  push eax 
00564489  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056448f  mov eax, dword ptr [ebp - 0x48] 
00564492  mov ecx, dword ptr [ebp - 0xb4] 
00564498  push eax 
00564499  lea edx, [ebp - 0x4c] 
0056449c  mov dword ptr [ebp - 0x48], 0 
005644a3  mov ebx, dword ptr [ecx] 
005644a5  push edx 
005644a6  call esi 
005644a8  push eax 
005644a9  mov dword ptr [ebp - 0xe8], ebx 
005644af  mov ebx, dword ptr [ebp - 0xb4] 
005644b5  mov eax, dword ptr [ebp - 0xe8] 
005644bb  push ebx 
005644bc  call dword ptr [eax + 0x5c] 
005644bf  test eax, eax 
005644c1  jge 0x5644d2 
005644c3  push 0x5c 
005644c5  push 0x40c980 
005644ca  push ebx 
005644cb  push eax 
005644cc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005644d2  lea ecx, [ebp - 0x50] 
005644d5  push ecx 
005644d6  lea edx, [ebp - 0x4c] 
005644d9  push edx 
005644da  lea eax, [ebp - 0x44] 
005644dd  push eax 
005644de  lea ecx, [ebp - 0x40] 
005644e1  push ecx 
005644e2  lea edx, [ebp - 0x3c] 
005644e5  push edx 
005644e6  push 5 
005644e8  call dword ptr [0x5ea300] __vbaFreeObjList
005644ee  add esp, 0x18 
005644f1  lea eax, [ebp - 0x70] 
005644f4  push eax 
005644f5  lea ecx, [ebp - 0x60] 
005644f8  push ecx 
005644f9  push 2 
005644fb  call dword ptr [0x5ea2f0] __vbaFreeVarList
00564501  mov edx, dword ptr [ebp + 0xc] 
00564504  mov eax, 8 
00564509  mov dword ptr [ebp - 0x80], eax 
0056450c  mov dword ptr [ebp - 0x90], eax 
00564512  movsx eax, word ptr [edx] 
00564515  mov dword ptr [ebp - 0x98], eax 
0056451b  mov eax, dword ptr [0x5e0588] 
00564520  add esp, 0xc 
00564523  test eax, eax 
00564525  mov dword ptr [ebp - 0x78], 0x40e8c4 
0056452c  mov ebx, 0x40e8f4 
00564531  jne 0x564693 
00564537  jmp 0x56467e 
0056453c  mov ecx, dword ptr [edi] 
0056453e  push edi 
0056453f  call dword ptr [ecx + 0x34c] 
00564545  push eax 
00564546  lea edx, [ebp - 0x50] 
00564549  push edx 
0056454a  call esi 
0056454c  push 0x40c928 
00564551  push 0 
00564553  push 4 
00564555  mov dword ptr [ebp - 0xb4], eax 
0056455b  mov eax, dword ptr [edi] 
0056455d  push edi 
0056455e  call dword ptr [eax + 0x3c4] 
00564564  push eax 
00564565  lea ecx, [ebp - 0x3c] 
00564568  push ecx 
00564569  call esi 
0056456b  push eax 
0056456c  lea edx, [ebp - 0x60] 
0056456f  push edx 
00564570  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00564576  add esp, 0x10 
00564579  push eax 
0056457a  call dword ptr [0x5ea3d4] __vbaCastObjVar
00564580  push eax 
00564581  lea eax, [ebp - 0x40] 
00564584  push eax 
00564585  call esi 
00564587  mov ebx, eax 
00564589  lea edx, [ebp - 0x44] 
0056458c  push edx 
0056458d  lea eax, [ebp - 0x70] 
00564590  push eax 
00564591  mov dword ptr [ebp - 0x68], 0xa 
00564598  mov dword ptr [ebp - 0x70], 2 
0056459f  mov ecx, dword ptr [ebx] 
005645a1  push ebx 
005645a2  call dword ptr [ecx + 0x24] 
005645a5  test eax, eax 
005645a7  jge 0x5645b8 
005645a9  push 0x24 
005645ab  push 0x40c928 
005645b0  push ebx 
005645b1  push eax 
005645b2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005645b8  mov eax, dword ptr [ebp - 0x44] 
005645bb  mov ecx, dword ptr [eax] 
005645bd  lea edx, [ebp - 0x48] 
005645c0  push edx 
005645c1  push eax 
005645c2  mov ebx, eax 
005645c4  call dword ptr [ecx + 0x34] 
005645c7  test eax, eax 
005645c9  jge 0x5645da 
005645cb  push 0x34 
005645cd  push 0x40c970 
005645d2  push ebx 
005645d3  push eax 
005645d4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005645da  mov eax, dword ptr [ebp - 0x48] 
005645dd  mov ecx, dword ptr [ebp - 0xb4] 
005645e3  push eax 
005645e4  lea edx, [ebp - 0x4c] 
005645e7  mov dword ptr [ebp - 0x48], 0 
005645ee  mov ebx, dword ptr [ecx] 
005645f0  push edx 
005645f1  call esi 
005645f3  push eax 
005645f4  mov dword ptr [ebp - 0xec], ebx 
005645fa  mov ebx, dword ptr [ebp - 0xb4] 
00564600  mov eax, dword ptr [ebp - 0xec] 
00564606  push ebx 
00564607  call dword ptr [eax + 0x5c] 
0056460a  test eax, eax 
0056460c  jge 0x56461d 
0056460e  push 0x5c 
00564610  push 0x40c980 
00564615  push ebx 
00564616  push eax 
00564617  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056461d  lea ecx, [ebp - 0x50] 
00564620  push ecx 
00564621  lea edx, [ebp - 0x4c] 
00564624  push edx 
00564625  lea eax, [ebp - 0x44] 
00564628  push eax 
00564629  lea ecx, [ebp - 0x40] 
0056462c  push ecx 
0056462d  lea edx, [ebp - 0x3c] 
00564630  push edx 
00564631  push 5 
00564633  call dword ptr [0x5ea300] __vbaFreeObjList
00564639  add esp, 0x18 
0056463c  lea eax, [ebp - 0x70] 
0056463f  push eax 
00564640  lea ecx, [ebp - 0x60] 
00564643  push ecx 
00564644  push 2 
00564646  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056464c  mov edx, dword ptr [ebp + 0xc] 
0056464f  mov eax, 8 
00564654  mov dword ptr [ebp - 0x80], eax 
00564657  mov dword ptr [ebp - 0x90], eax 
0056465d  movsx eax, word ptr [edx] 
00564660  mov dword ptr [ebp - 0x98], eax 
00564666  mov eax, dword ptr [0x5e0588] 
0056466b  add esp, 0xc 
0056466e  test eax, eax 
00564670  mov dword ptr [ebp - 0x78], 0x40e8c4 
00564677  mov ebx, 0x40e8f4 
0056467c  jne 0x564693 
0056467e  push 0x5e0588 
00564683  push 0x4090f8 
00564688  call dword ptr [0x5ea460] __vbaNew2
0056468e  mov eax, dword ptr [0x5e0588] 
00564693  mov edx, dword ptr [ebp - 0x80] 
00564696  sub esp, 0x10 
00564699  mov ecx, esp 
0056469b  mov dword ptr [ecx], edx 
0056469d  mov edx, dword ptr [ebp - 0x7c] 
005646a0  mov dword ptr [ecx + 4], edx 
005646a3  mov edx, dword ptr [ebp - 0x78] 
005646a6  mov dword ptr [ecx + 8], edx 
005646a9  mov edx, dword ptr [ebp - 0x74] 
005646ac  mov dword ptr [ecx + 0xc], edx 
005646af  mov edx, dword ptr [ebp - 0x90] 
005646b5  sub esp, 0x10 
005646b8  mov ecx, esp 
005646ba  mov dword ptr [ecx], edx 
005646bc  mov edx, dword ptr [ebp - 0x8c] 
005646c2  mov dword ptr [ecx + 4], edx 
005646c5  mov edx, dword ptr [ebp - 0x84] 
005646cb  mov dword ptr [ecx + 8], ebx 
005646ce  mov dword ptr [ecx + 0xc], edx 
005646d1  sub esp, 0x10 
005646d4  mov edx, esp 
005646d6  mov ecx, 3 
005646db  mov dword ptr [edx], ecx 
005646dd  mov ecx, dword ptr [ebp - 0x9c] 
005646e3  mov dword ptr [edx + 4], ecx 
005646e6  mov ecx, dword ptr [ebp - 0x98] 
005646ec  mov dword ptr [edx + 8], ecx 
005646ef  mov ecx, dword ptr [ebp - 0x94] 
005646f5  push 3 
005646f7  push 0x1d 
005646f9  mov dword ptr [edx + 0xc], ecx 
005646fc  mov edx, dword ptr [eax] 
005646fe  push eax 
005646ff  call dword ptr [edx + 0x34c] 
00564705  push eax 
00564706  lea eax, [ebp - 0x3c] 
00564709  push eax 
0056470a  call esi 
0056470c  push eax 
0056470d  call dword ptr [0x5ea2e4] __vbaLateIdCall
00564713  mov ebx, dword ptr [0x5ea514] 
00564719  add esp, 0x3c 
0056471c  lea ecx, [ebp - 0x3c] 
0056471f  call ebx 
00564721  mov ecx, dword ptr [ebp + 0xc] 
00564724  mov dx, word ptr [ecx] 
00564727  mov word ptr [ebp - 0x78], dx 
0056472b  lea edx, [ebp - 0x80] 
0056472e  mov ecx, 0x5e0224 
00564733  mov dword ptr [ebp - 0x80], 2 
0056473a  call dword ptr [0x5ea2cc] __vbaVarMove
00564740  mov eax, dword ptr [edi] 
00564742  push edi 
00564743  call dword ptr [eax + 0x3a0] 
00564749  push eax 
0056474a  lea ecx, [ebp - 0x3c] 
0056474d  push ecx 
0056474e  call esi 
00564750  mov edi, dword ptr [eax] 
00564752  push 0x5e0224 
00564757  lea edx, [ebp - 0x38] 
0056475a  push edx 
0056475b  mov dword ptr [ebp - 0xa4], eax 
00564761  call dword ptr [0x5ea444] __vbaStrVarVal
00564767  push eax 
00564768  mov dword ptr [ebp - 0xf0], edi 
0056476e  mov edi, dword ptr [ebp - 0xa4] 
00564774  mov eax, dword ptr [ebp - 0xf0] 
0056477a  push edi 
0056477b  call dword ptr [eax + 0x134] 
00564781  test eax, eax 
00564783  jge 0x564797 
00564785  push 0x134 
0056478a  push 0x40dec4 
0056478f  push edi 
00564790  push eax 
00564791  call dword ptr [0x5ea324] __vbaHresultCheckObj
00564797  lea ecx, [ebp - 0x38] 
0056479a  call dword ptr [0x5ea510] __vbaFreeStr
005647a0  lea ecx, [ebp - 0x3c] 
005647a3  call ebx 
005647a5  mov eax, dword ptr [0x5e0588] 
005647aa  test eax, eax 
005647ac  mov dword ptr [ebp - 0x78], 0 
005647b3  mov dword ptr [ebp - 0x80], 2 
005647ba  mov edi, 4 
005647bf  jne 0x5647d6 
005647c1  push 0x5e0588 
005647c6  push 0x4090f8 
005647cb  call dword ptr [0x5ea460] __vbaNew2
005647d1  mov eax, dword ptr [0x5e0588] 
005647d6  mov edx, dword ptr [ebp - 0x80] 
005647d9  sub esp, 0x10 
005647dc  mov ecx, esp 
005647de  mov dword ptr [ecx], edx 
005647e0  mov edx, dword ptr [ebp - 0x7c] 
005647e3  mov dword ptr [ecx + 4], edx 
005647e6  mov edx, dword ptr [ebp - 0x78] 
005647e9  mov dword ptr [ecx + 8], edx 
005647ec  mov edx, dword ptr [ebp - 0x74] 
005647ef  mov dword ptr [ecx + 0xc], edx 
005647f2  sub esp, 0x10 
005647f5  mov edx, esp 
005647f7  mov ecx, 2 
005647fc  mov dword ptr [edx], ecx 
005647fe  mov ecx, dword ptr [ebp - 0x8c] 
00564804  mov dword ptr [edx + 4], ecx 
00564807  mov ecx, dword ptr [ebp - 0x84] 
0056480d  push 2 
0056480f  mov dword ptr [edx + 8], edi 
00564812  push 5 
00564814  mov dword ptr [edx + 0xc], ecx 
00564817  mov edx, dword ptr [eax] 
00564819  push eax 
0056481a  call dword ptr [edx + 0x34c] 
00564820  push eax 
00564821  lea eax, [ebp - 0x3c] 
00564824  push eax 
00564825  call esi 
00564827  push eax 
00564828  call dword ptr [0x5ea2e4] __vbaLateIdCall
0056482e  add esp, 0x2c 
00564831  lea ecx, [ebp - 0x3c] 
00564834  call ebx 
00564836  lea edx, [ebp - 0x80] 
00564839  lea ecx, [ebp - 0x24] 
0056483c  mov dword ptr [ebp - 0x78], 0 
00564843  mov dword ptr [ebp - 0x80], 0xb 
0056484a  call dword ptr [0x5ea2cc] __vbaVarMove
00564850  xor esi, esi 
00564852  mov dword ptr [ebp - 4], esi 
00564855  push 0x5648ad 
0056485a  jmp 0x56489c 
0056485c  lea ecx, [ebp - 0x38] 
0056485f  call dword ptr [0x5ea510] __vbaFreeStr
00564865  lea ecx, [ebp - 0x50] 
00564868  push ecx 
00564869  lea edx, [ebp - 0x4c] 
0056486c  push edx 
0056486d  lea eax, [ebp - 0x48] 
00564870  push eax 
00564871  lea ecx, [ebp - 0x44] 
00564874  push ecx 
00564875  lea edx, [ebp - 0x40] 
00564878  push edx 
00564879  lea eax, [ebp - 0x3c] 
0056487c  push eax 
0056487d  push 6 
0056487f  call dword ptr [0x5ea300] __vbaFreeObjList
00564885  add esp, 0x1c 
00564888  lea ecx, [ebp - 0x70] 
0056488b  push ecx 
0056488c  lea edx, [ebp - 0x60] 
0056488f  push edx 
00564890  push 2 
00564892  call dword ptr [0x5ea2f0] __vbaFreeVarList
00564898  add esp, 0xc 
0056489b  ret  
0056489c  mov esi, dword ptr [0x5ea2d8] 
005648a2  lea ecx, [ebp - 0x24] 
005648a5  call esi 
005648a7  lea ecx, [ebp - 0x34] 
005648aa  jmp esi 
005648ac  ret  
005648ad  mov eax, dword ptr [ebp + 8] 
005648b0  mov ecx, dword ptr [eax] 
005648b2  push eax 
005648b3  call dword ptr [ecx + 8] 
005648b6  mov ecx, dword ptr [ebp - 0x14] 
005648b9  mov eax, dword ptr [ebp - 4] 
005648bc  pop edi 
005648bd  pop esi 
005648be  mov dword ptr fs:[0], ecx 
005648c5  pop ebx 
005648c6  mov esp, ebp 
005648c8  pop ebp 
005648c9  ret 8 
005648e4  nop  
005648e5  nop  
005648e6  nop  
005648e7  nop  
005648e8  nop  
005648e9  nop  
005648ea  nop  
005648eb  nop  
005648ec  nop  
005648ed  nop  
005648ee  nop  
005648ef  nop  
