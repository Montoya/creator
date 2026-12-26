005754f0  push ebp 
005754f1  mov ebp, esp 
005754f3  sub esp, 0xc 
005754f6  push 0x402376 
005754fb  mov eax, dword ptr fs:[0] 
00575501  push eax 
00575502  mov dword ptr fs:[0], esp 
00575509  sub esp, 0x1cc 
0057550f  push ebx 
00575510  push esi 
00575511  mov esi, dword ptr [ebp + 8] 
00575514  push edi 
00575515  mov eax, esi 
00575517  and esi, 0xfffffffe 
0057551a  mov ecx, dword ptr [esi] 
0057551c  mov dword ptr [ebp - 0xc], esp 
0057551f  and eax, 1 
00575522  mov dword ptr [ebp - 8], 0x4015b0 
00575529  push esi 
0057552a  mov dword ptr [ebp - 4], eax 
0057552d  mov dword ptr [ebp + 8], esi 
00575530  call dword ptr [ecx + 4] 
00575533  xor ebx, ebx 
00575535  cmp word ptr [0x5e0088], -1 
0057553d  mov dword ptr [ebp - 0x1c], ebx 
00575540  mov dword ptr [ebp - 0x20], ebx 
00575543  mov dword ptr [ebp - 0x24], ebx 
00575546  mov dword ptr [ebp - 0x34], ebx 
00575549  mov dword ptr [ebp - 0x38], ebx 
0057554c  mov dword ptr [ebp - 0x48], ebx 
0057554f  mov dword ptr [ebp - 0x4c], ebx 
00575552  mov dword ptr [ebp - 0x50], ebx 
00575555  mov dword ptr [ebp - 0x54], ebx 
00575558  mov dword ptr [ebp - 0x58], ebx 
0057555b  mov dword ptr [ebp - 0x5c], ebx 
0057555e  mov dword ptr [ebp - 0x60], ebx 
00575561  mov dword ptr [ebp - 0x64], ebx 
00575564  mov dword ptr [ebp - 0x74], ebx 
00575567  mov dword ptr [ebp - 0x84], ebx 
0057556d  mov dword ptr [ebp - 0x94], ebx 
00575573  mov dword ptr [ebp - 0xa4], ebx 
00575579  mov dword ptr [ebp - 0xb4], ebx 
0057557f  mov dword ptr [ebp - 0xc4], ebx 
00575585  mov dword ptr [ebp - 0xd4], ebx 
0057558b  mov dword ptr [ebp - 0xe4], ebx 
00575591  mov dword ptr [ebp - 0xe8], ebx 
00575597  je 0x5779ee 
0057559d  mov edx, dword ptr [esi] 
0057559f  push esi 
005755a0  call dword ptr [edx + 0x30c] 
005755a6  push eax 
005755a7  lea eax, [ebp - 0x54] 
005755aa  push eax 
005755ab  call dword ptr [0x5ea358] __vbaObjSet
005755b1  mov dword ptr [ebp - 0xf4], eax 
005755b7  cmp dword ptr [0x5e136c], ebx 
005755bd  jne 0x5755cf 
005755bf  push 0x5e136c 
005755c4  push 0x40c8e8 
005755c9  call dword ptr [0x5ea460] __vbaNew2
005755cf  mov edi, dword ptr [0x5e136c] 
005755d5  mov ecx, dword ptr [edi] 
005755d7  lea edx, [ebp - 0x4c] 
005755da  push edx 
005755db  push 0x67 
005755dd  push edi 
005755de  call dword ptr [ecx + 0x30] 
005755e1  cmp eax, ebx 
005755e3  jge 0x5755f4 
005755e5  push 0x30 
005755e7  push 0x40c8d8 
005755ec  push edi 
005755ed  push eax 
005755ee  call dword ptr [0x5ea324] __vbaHresultCheckObj
005755f4  mov ecx, dword ptr [ebp - 0x4c] 
005755f7  mov edi, dword ptr [ebp - 0xf4] 
005755fd  mov eax, dword ptr [edi] 
005755ff  push ecx 
00575600  push edi 
00575601  call dword ptr [eax + 0x54] 
00575604  cmp eax, ebx 
00575606  jge 0x575617 
00575608  push 0x54 
0057560a  push 0x40dec4 
0057560f  push edi 
00575610  push eax 
00575611  call dword ptr [0x5ea324] __vbaHresultCheckObj
00575617  lea ecx, [ebp - 0x4c] 
0057561a  call dword ptr [0x5ea510] __vbaFreeStr
00575620  lea ecx, [ebp - 0x54] 
00575623  call dword ptr [0x5ea514] __vbaFreeObj
00575629  mov edx, dword ptr [esi] 
0057562b  push esi 
0057562c  call dword ptr [edx + 0x310] 
00575632  push eax 
00575633  lea eax, [ebp - 0x54] 
00575636  push eax 
00575637  call dword ptr [0x5ea358] __vbaObjSet
0057563d  mov ebx, eax 
0057563f  mov eax, dword ptr [0x5e136c] 
00575644  test eax, eax 
00575646  jne 0x575658 
00575648  push 0x5e136c 
0057564d  push 0x40c8e8 
00575652  call dword ptr [0x5ea460] __vbaNew2
00575658  mov edi, dword ptr [0x5e136c] 
0057565e  mov ecx, dword ptr [edi] 
00575660  lea edx, [ebp - 0x4c] 
00575663  push edx 
00575664  push 0x66 
00575666  push edi 
00575667  call dword ptr [ecx + 0x30] 
0057566a  test eax, eax 
0057566c  jge 0x57567d 
0057566e  push 0x30 
00575670  push 0x40c8d8 
00575675  push edi 
00575676  push eax 
00575677  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057567d  mov ecx, dword ptr [ebp - 0x4c] 
00575680  mov eax, dword ptr [ebx] 
00575682  push ecx 
00575683  push ebx 
00575684  call dword ptr [eax + 0x54] 
00575687  test eax, eax 
00575689  jge 0x57569a 
0057568b  push 0x54 
0057568d  push 0x40dec4 
00575692  push ebx 
00575693  push eax 
00575694  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057569a  lea ecx, [ebp - 0x4c] 
0057569d  call dword ptr [0x5ea510] __vbaFreeStr
005756a3  lea ecx, [ebp - 0x54] 
005756a6  call dword ptr [0x5ea514] __vbaFreeObj
005756ac  mov edx, dword ptr [esi] 
005756ae  push esi 
005756af  call dword ptr [edx + 0x314] 
005756b5  push eax 
005756b6  lea eax, [ebp - 0x54] 
005756b9  push eax 
005756ba  call dword ptr [0x5ea358] __vbaObjSet
005756c0  mov ebx, eax 
005756c2  mov eax, dword ptr [0x5e136c] 
005756c7  test eax, eax 
005756c9  jne 0x5756db 
005756cb  push 0x5e136c 
005756d0  push 0x40c8e8 
005756d5  call dword ptr [0x5ea460] __vbaNew2
005756db  mov edi, dword ptr [0x5e136c] 
005756e1  mov ecx, dword ptr [edi] 
005756e3  lea edx, [ebp - 0x4c] 
005756e6  push edx 
005756e7  push 0x65 
005756e9  push edi 
005756ea  call dword ptr [ecx + 0x30] 
005756ed  test eax, eax 
005756ef  jge 0x575700 
005756f1  push 0x30 
005756f3  push 0x40c8d8 
005756f8  push edi 
005756f9  push eax 
005756fa  call dword ptr [0x5ea324] __vbaHresultCheckObj
00575700  mov ecx, dword ptr [ebp - 0x4c] 
00575703  mov eax, dword ptr [ebx] 
00575705  push ecx 
00575706  push ebx 
00575707  call dword ptr [eax + 0x54] 
0057570a  test eax, eax 
0057570c  jge 0x57571d 
0057570e  push 0x54 
00575710  push 0x40dec4 
00575715  push ebx 
00575716  push eax 
00575717  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057571d  lea ecx, [ebp - 0x4c] 
00575720  call dword ptr [0x5ea510] __vbaFreeStr
00575726  lea ecx, [ebp - 0x54] 
00575729  call dword ptr [0x5ea514] __vbaFreeObj
0057572f  mov edx, dword ptr [esi] 
00575731  push esi 
00575732  call dword ptr [edx + 0x318] 
00575738  push eax 
00575739  lea eax, [ebp - 0x54] 
0057573c  push eax 
0057573d  call dword ptr [0x5ea358] __vbaObjSet
00575743  mov ebx, eax 
00575745  mov eax, dword ptr [0x5e136c] 
0057574a  test eax, eax 
0057574c  jne 0x57575e 
0057574e  push 0x5e136c 
00575753  push 0x40c8e8 
00575758  call dword ptr [0x5ea460] __vbaNew2
0057575e  mov edi, dword ptr [0x5e136c] 
00575764  mov ecx, dword ptr [edi] 
00575766  lea edx, [ebp - 0x4c] 
00575769  push edx 
0057576a  push 0x68 
0057576c  push edi 
0057576d  call dword ptr [ecx + 0x30] 
00575770  test eax, eax 
00575772  jge 0x575783 
00575774  push 0x30 
00575776  push 0x40c8d8 
0057577b  push edi 
0057577c  push eax 
0057577d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00575783  mov ecx, dword ptr [ebp - 0x4c] 
00575786  mov eax, dword ptr [ebx] 
00575788  push ecx 
00575789  push ebx 
0057578a  call dword ptr [eax + 0x54] 
0057578d  test eax, eax 
0057578f  jge 0x5757a0 
00575791  push 0x54 
00575793  push 0x40dec4 
00575798  push ebx 
00575799  push eax 
0057579a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005757a0  lea ecx, [ebp - 0x4c] 
005757a3  call dword ptr [0x5ea510] __vbaFreeStr
005757a9  lea ecx, [ebp - 0x54] 
005757ac  call dword ptr [0x5ea514] __vbaFreeObj
005757b2  mov ax, word ptr [0x5e0088] 
005757b8  cmp ax, 0x400 
005757bc  jl 0x575a6e 
005757c2  mov ebx, dword ptr [esi] 
005757c4  mov edx, 3 
005757c9  lea edi, [ebp - 0xe8] 
005757cf  push edi 
005757d0  mov edi, dword ptr [ebp - 0xc8] 
005757d6  sub esp, 0x10 
005757d9  mov dword ptr [ebp - 0x158], ebx 
005757df  mov ecx, edx 
005757e1  mov ebx, esp 
005757e3  mov dword ptr [ebx], ecx 
005757e5  mov ecx, dword ptr [ebp - 0xd0] 
005757eb  mov dword ptr [ebx + 4], ecx 
005757ee  sub esp, 0x10 
005757f1  mov eax, 1 
005757f6  mov dword ptr [ebx + 8], eax 
005757f9  mov ecx, edx 
005757fb  mov dword ptr [ebx + 0xc], edi 
005757fe  mov eax, esp 
00575800  mov dword ptr [eax], ecx 
00575802  mov ecx, dword ptr [ebp - 0xc0] 
00575808  mov dword ptr [eax + 4], ecx 
0057580b  mov dword ptr [eax + 8], edx 
0057580e  mov dword ptr [ebp - 0xbc], edx 
00575814  mov dword ptr [ebp - 0xc4], edx 
0057581a  mov edx, dword ptr [ebp - 0xb8] 
00575820  mov dword ptr [eax + 0xc], edx 
00575823  mov eax, dword ptr [0x5e01b0] 
00575828  mov edx, dword ptr [ebp - 0x158] 
0057582e  add eax, 0xb4 
00575833  jo 0x577a8c 
00575839  mov dword ptr [ebp - 0x15c], eax 
0057583f  fild dword ptr [ebp - 0x15c] 
00575845  fstp dword ptr [ebp - 0x160] 
0057584b  mov ecx, dword ptr [ebp - 0x160] 
00575851  push ecx 
00575852  push esi 
00575853  call dword ptr [edx + 0x2e0] 
00575859  test eax, eax 
0057585b  jge 0x57586f 
0057585d  push 0x2e0 
00575862  push 0x40f124 
00575867  push esi 
00575868  push eax 
00575869  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057586f  fld dword ptr [ebp - 0xe8] 
00575875  call dword ptr [0x5ea4c0] __vbaFpI2
0057587b  lea edx, [ebp - 0xe8] 
00575881  push edx 
00575882  sub esp, 0x10 
00575885  mov edx, esp 
00575887  mov ebx, dword ptr [esi] 
00575889  mov ecx, 3 
0057588e  mov dword ptr [edx], ecx 
00575890  mov dword ptr [ebp - 0xd4], ecx 
00575896  mov ecx, dword ptr [ebp - 0xe0] 
0057589c  mov dword ptr [edx + 4], ecx 
0057589f  mov dword ptr [ebp - 0x1c], eax 
005758a2  mov eax, 1 
005758a7  mov dword ptr [edx + 8], eax 
005758aa  mov dword ptr [ebp - 0xdc], eax 
005758b0  mov eax, dword ptr [ebp - 0xd8] 
005758b6  mov dword ptr [edx + 0xc], eax 
005758b9  mov edx, dword ptr [ebp - 0xd4] 
005758bf  mov eax, dword ptr [ebp - 0xd0] 
005758c5  sub esp, 0x10 
005758c8  mov ecx, esp 
005758ca  mov dword ptr [ecx], edx 
005758cc  mov dword ptr [ecx + 4], eax 
005758cf  mov eax, 3 
005758d4  mov dword ptr [ecx + 8], eax 
005758d7  mov dword ptr [ecx + 0xc], edi 
005758da  lea ecx, [ebp - 0xc4] 
005758e0  push ecx 
005758e1  push 0x5e01a0 
005758e6  lea edx, [ebp - 0x74] 
005758e9  push edx 
005758ea  mov dword ptr [ebp - 0xbc], 0 
005758f4  mov dword ptr [ebp - 0xc4], 2 
005758fe  call dword ptr [0x5ea4b0] __vbaVarAdd
00575904  push eax 
00575905  call dword ptr [0x5ea3e0] __vbaR4Var
0057590b  push ecx 
0057590c  fstp dword ptr [esp] 
0057590f  push esi 
00575910  call dword ptr [ebx + 0x2dc] 
00575916  test eax, eax 
00575918  jge 0x57592c 
0057591a  push 0x2dc 
0057591f  push 0x40f124 
00575924  push esi 
00575925  push eax 
00575926  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057592c  fld dword ptr [ebp - 0xe8] 
00575932  call dword ptr [0x5ea4c0] __vbaFpI2
00575938  lea ecx, [ebp - 0x74] 
0057593b  mov dword ptr [ebp - 0x24], eax 
0057593e  call dword ptr [0x5ea2d8] __vbaFreeVar
00575944  mov edx, dword ptr [esi] 
00575946  mov dword ptr [ebp - 0x164], edx 
0057594c  lea ebx, [ebp - 0xe8] 
00575952  push ebx 
00575953  mov ebx, dword ptr [ebp - 0xd0] 
00575959  sub esp, 0x10 
0057595c  mov ecx, 3 
00575961  mov edx, esp 
00575963  mov dword ptr [edx], ecx 
00575965  mov dword ptr [edx + 4], ebx 
00575968  sub esp, 0x10 
0057596b  mov eax, 1 
00575970  mov dword ptr [edx + 8], eax 
00575973  mov dword ptr [edx + 0xc], edi 
00575976  mov edx, dword ptr [ebp - 0xc0] 
0057597c  mov eax, esp 
0057597e  mov dword ptr [eax], ecx 
00575980  mov dword ptr [eax + 4], edx 
00575983  mov edx, dword ptr [ebp - 0xb8] 
00575989  mov dword ptr [eax + 8], ecx 
0057598c  push 0x43af0000 
00575991  mov dword ptr [eax + 0xc], edx 
00575994  mov eax, dword ptr [ebp - 0x164] 
0057599a  push esi 
0057599b  mov dword ptr [ebp - 0xbc], ecx 
005759a1  mov dword ptr [ebp - 0xc4], ecx 
005759a7  call dword ptr [eax + 0x2dc] 
005759ad  test eax, eax 
005759af  jge 0x5759c3 
005759b1  push 0x2dc 
005759b6  push 0x40f124 
005759bb  push esi 
005759bc  push eax 
005759bd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005759c3  fld dword ptr [ebp - 0xe8] 
005759c9  call dword ptr [0x5ea4c0] __vbaFpI2
005759cf  mov ecx, dword ptr [esi] 
005759d1  lea edx, [ebp - 0xe8] 
005759d7  push edx 
005759d8  sub esp, 0x10 
005759db  mov edx, esp 
005759dd  mov dword ptr [ebp - 0x38], eax 
005759e0  mov eax, 3 
005759e5  mov dword ptr [edx], eax 
005759e7  mov dword ptr [edx + 4], ebx 
005759ea  mov dword ptr [ebp - 0xbc], eax 
005759f0  mov dword ptr [ebp - 0xc4], eax 
005759f6  mov dword ptr [ebp - 0xcc], 1 
00575a00  mov eax, dword ptr [ebp - 0xcc] 
00575a06  mov dword ptr [edx + 8], eax 
00575a09  mov eax, dword ptr [ebp - 0xc4] 
00575a0f  mov dword ptr [edx + 0xc], edi 
00575a12  sub esp, 0x10 
00575a15  mov edx, esp 
00575a17  mov dword ptr [edx], eax 
00575a19  mov eax, dword ptr [ebp - 0xc0] 
00575a1f  mov dword ptr [edx + 4], eax 
00575a22  mov eax, dword ptr [ebp - 0xbc] 
00575a28  mov dword ptr [edx + 8], eax 
00575a2b  mov eax, dword ptr [ebp - 0xb8] 
00575a31  push 0x43e58000 
00575a36  push esi 
00575a37  mov dword ptr [edx + 0xc], eax 
00575a3a  call dword ptr [ecx + 0x2e0] 
00575a40  test eax, eax 
00575a42  jge 0x575d0c 
00575a48  push 0x2e0 
00575a4d  push 0x40f124 
00575a52  push esi 
00575a53  push eax 
00575a54  call dword ptr [0x5ea324] __vbaHresultCheckObj
00575a5a  fld dword ptr [ebp - 0xe8] 
00575a60  call dword ptr [0x5ea4c0] __vbaFpI2
00575a66  mov dword ptr [ebp - 0x20], eax 
00575a69  jmp 0x575d29 
00575a6e  cmp ax, 0x320 
00575a72  jne 0x575d1d 
00575a78  mov ebx, dword ptr [esi] 
00575a7a  mov edx, 3 
00575a7f  lea edi, [ebp - 0xe8] 
00575a85  push edi 
00575a86  mov edi, dword ptr [ebp - 0xc8] 
00575a8c  sub esp, 0x10 
00575a8f  mov dword ptr [ebp - 0x168], ebx 
00575a95  mov ecx, edx 
00575a97  mov ebx, esp 
00575a99  mov dword ptr [ebx], ecx 
00575a9b  mov ecx, dword ptr [ebp - 0xd0] 
00575aa1  mov dword ptr [ebx + 4], ecx 
00575aa4  sub esp, 0x10 
00575aa7  mov eax, 1 
00575aac  mov dword ptr [ebx + 8], eax 
00575aaf  mov ecx, edx 
00575ab1  mov dword ptr [ebx + 0xc], edi 
00575ab4  mov eax, esp 
00575ab6  mov dword ptr [eax], ecx 
00575ab8  mov ecx, dword ptr [ebp - 0xc0] 
00575abe  mov dword ptr [eax + 4], ecx 
00575ac1  mov dword ptr [eax + 8], edx 
00575ac4  mov dword ptr [ebp - 0xbc], edx 
00575aca  mov dword ptr [ebp - 0xc4], edx 
00575ad0  mov edx, dword ptr [ebp - 0xb8] 
00575ad6  mov dword ptr [eax + 0xc], edx 
00575ad9  mov eax, dword ptr [0x5e01b0] 
00575ade  mov edx, dword ptr [ebp - 0x168] 
00575ae4  add eax, 0x8c 
00575ae9  jo 0x577a8c 
00575aef  mov dword ptr [ebp - 0x16c], eax 
00575af5  fild dword ptr [ebp - 0x16c] 
00575afb  fstp dword ptr [ebp - 0x170] 
00575b01  mov ecx, dword ptr [ebp - 0x170] 
00575b07  push ecx 
00575b08  push esi 
00575b09  call dword ptr [edx + 0x2e0] 
00575b0f  test eax, eax 
00575b11  jge 0x575b25 
00575b13  push 0x2e0 
00575b18  push 0x40f124 
00575b1d  push esi 
00575b1e  push eax 
00575b1f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00575b25  fld dword ptr [ebp - 0xe8] 
00575b2b  call dword ptr [0x5ea4c0] __vbaFpI2
00575b31  lea edx, [ebp - 0xe8] 
00575b37  push edx 
00575b38  sub esp, 0x10 
00575b3b  mov edx, esp 
00575b3d  mov ebx, dword ptr [esi] 
00575b3f  mov ecx, 3 
00575b44  mov dword ptr [edx], ecx 
00575b46  mov dword ptr [ebp - 0xd4], ecx 
00575b4c  mov ecx, dword ptr [ebp - 0xe0] 
00575b52  mov dword ptr [edx + 4], ecx 
00575b55  mov dword ptr [ebp - 0x1c], eax 
00575b58  mov eax, 1 
00575b5d  mov dword ptr [edx + 8], eax 
00575b60  mov dword ptr [ebp - 0xdc], eax 
00575b66  mov eax, dword ptr [ebp - 0xd8] 
00575b6c  mov dword ptr [edx + 0xc], eax 
00575b6f  mov edx, dword ptr [ebp - 0xd4] 
00575b75  mov eax, dword ptr [ebp - 0xd0] 
00575b7b  sub esp, 0x10 
00575b7e  mov ecx, esp 
00575b80  mov dword ptr [ecx], edx 
00575b82  mov dword ptr [ecx + 4], eax 
00575b85  mov eax, 3 
00575b8a  mov dword ptr [ecx + 8], eax 
00575b8d  mov dword ptr [ecx + 0xc], edi 
00575b90  lea ecx, [ebp - 0xc4] 
00575b96  push ecx 
00575b97  push 0x5e01a0 
00575b9c  lea edx, [ebp - 0x74] 
00575b9f  push edx 
00575ba0  mov dword ptr [ebp - 0xbc], 0 
00575baa  mov dword ptr [ebp - 0xc4], 2 
00575bb4  call dword ptr [0x5ea4b0] __vbaVarAdd
00575bba  push eax 
00575bbb  call dword ptr [0x5ea3e0] __vbaR4Var
00575bc1  push ecx 
00575bc2  fstp dword ptr [esp] 
00575bc5  push esi 
00575bc6  call dword ptr [ebx + 0x2dc] 
00575bcc  test eax, eax 
00575bce  jge 0x575be2 
00575bd0  push 0x2dc 
00575bd5  push 0x40f124 
00575bda  push esi 
00575bdb  push eax 
00575bdc  call dword ptr [0x5ea324] __vbaHresultCheckObj
00575be2  fld dword ptr [ebp - 0xe8] 
00575be8  call dword ptr [0x5ea4c0] __vbaFpI2
00575bee  lea ecx, [ebp - 0x74] 
00575bf1  mov dword ptr [ebp - 0x24], eax 
00575bf4  call dword ptr [0x5ea2d8] __vbaFreeVar
00575bfa  mov edx, dword ptr [esi] 
00575bfc  mov dword ptr [ebp - 0x174], edx 
00575c02  lea ebx, [ebp - 0xe8] 
00575c08  push ebx 
00575c09  mov ebx, dword ptr [ebp - 0xd0] 
00575c0f  sub esp, 0x10 
00575c12  mov ecx, 3 
00575c17  mov edx, esp 
00575c19  mov dword ptr [edx], ecx 
00575c1b  mov dword ptr [edx + 4], ebx 
00575c1e  sub esp, 0x10 
00575c21  mov eax, 1 
00575c26  mov dword ptr [edx + 8], eax 
00575c29  mov dword ptr [edx + 0xc], edi 
00575c2c  mov edx, dword ptr [ebp - 0xc0] 
00575c32  mov eax, esp 
00575c34  mov dword ptr [eax], ecx 
00575c36  mov dword ptr [eax + 4], edx 
00575c39  mov edx, dword ptr [ebp - 0xb8] 
00575c3f  mov dword ptr [eax + 8], ecx 
00575c42  push 0x43888000 
00575c47  mov dword ptr [eax + 0xc], edx 
00575c4a  mov eax, dword ptr [ebp - 0x174] 
00575c50  push esi 
00575c51  mov dword ptr [ebp - 0xbc], ecx 
00575c57  mov dword ptr [ebp - 0xc4], ecx 
00575c5d  call dword ptr [eax + 0x2dc] 
00575c63  test eax, eax 
00575c65  jge 0x575c79 
00575c67  push 0x2dc 
00575c6c  push 0x40f124 
00575c71  push esi 
00575c72  push eax 
00575c73  call dword ptr [0x5ea324] __vbaHresultCheckObj
00575c79  fld dword ptr [ebp - 0xe8] 
00575c7f  call dword ptr [0x5ea4c0] __vbaFpI2
00575c85  mov ecx, dword ptr [esi] 
00575c87  lea edx, [ebp - 0xe8] 
00575c8d  push edx 
00575c8e  sub esp, 0x10 
00575c91  mov edx, esp 
00575c93  mov dword ptr [ebp - 0x38], eax 
00575c96  mov eax, 3 
00575c9b  mov dword ptr [edx], eax 
00575c9d  mov dword ptr [edx + 4], ebx 
00575ca0  mov dword ptr [ebp - 0xbc], eax 
00575ca6  mov dword ptr [ebp - 0xc4], eax 
00575cac  mov dword ptr [ebp - 0xcc], 1 
00575cb6  mov eax, dword ptr [ebp - 0xcc] 
00575cbc  mov dword ptr [edx + 8], eax 
00575cbf  mov eax, dword ptr [ebp - 0xc4] 
00575cc5  mov dword ptr [edx + 0xc], edi 
00575cc8  sub esp, 0x10 
00575ccb  mov edx, esp 
00575ccd  mov dword ptr [edx], eax 
00575ccf  mov eax, dword ptr [ebp - 0xc0] 
00575cd5  mov dword ptr [edx + 4], eax 
00575cd8  mov eax, dword ptr [ebp - 0xbc] 
00575cde  mov dword ptr [edx + 8], eax 
00575ce1  mov eax, dword ptr [ebp - 0xb8] 
00575ce7  push 0x43b38000 
00575cec  push esi 
00575ced  mov dword ptr [edx + 0xc], eax 
00575cf0  call dword ptr [ecx + 0x2e0] 
00575cf6  test eax, eax 
00575cf8  jge 0x575d0c 
00575cfa  push 0x2e0 
00575cff  push 0x40f124 
00575d04  push esi 
00575d05  push eax 
00575d06  call dword ptr [0x5ea324] __vbaHresultCheckObj
00575d0c  fld dword ptr [ebp - 0xe8] 
00575d12  call dword ptr [0x5ea4c0] __vbaFpI2
00575d18  mov dword ptr [ebp - 0x20], eax 
00575d1b  jmp 0x575d29 
00575d1d  mov edi, dword ptr [ebp - 0xc8] 
00575d23  mov ebx, dword ptr [ebp - 0xd0] 
00575d29  mov cx, word ptr [ebp - 0x20] 
00575d2d  mov dx, word ptr [ebp - 0x38] 
00575d31  mov word ptr [ebp - 0xdc], cx 
00575d38  mov cx, word ptr [ebp - 0x1c] 
00575d3c  mov word ptr [ebp - 0xbc], cx 
00575d43  sub esp, 0x10 
00575d46  mov ecx, esp 
00575d48  mov eax, 2 
00575d4d  mov dword ptr [ecx], eax 
00575d4f  mov dword ptr [ebp - 0xc4], eax 
00575d55  mov eax, dword ptr [ebp - 0xe0] 
00575d5b  mov dword ptr [ecx + 4], eax 
00575d5e  mov eax, dword ptr [ebp - 0xdc] 
00575d64  mov dword ptr [ecx + 8], eax 
00575d67  mov eax, dword ptr [ebp - 0xd8] 
00575d6d  mov dword ptr [ecx + 0xc], eax 
00575d70  sub esp, 0x10 
00575d73  mov ecx, esp 
00575d75  mov eax, 2 
00575d7a  mov dword ptr [ecx], eax 
00575d7c  mov dword ptr [ecx + 4], ebx 
00575d7f  mov word ptr [ebp - 0xcc], dx 
00575d86  mov eax, dword ptr [ebp - 0xcc] 
00575d8c  mov dword ptr [ecx + 8], eax 
00575d8f  mov eax, dword ptr [ebp - 0xc4] 
00575d95  mov dword ptr [ecx + 0xc], edi 
00575d98  sub esp, 0x10 
00575d9b  mov edx, dword ptr [esi] 
00575d9d  mov ecx, esp 
00575d9f  mov dword ptr [ecx], eax 
00575da1  mov eax, dword ptr [ebp - 0xc0] 
00575da7  mov dword ptr [ecx + 4], eax 
00575daa  mov eax, dword ptr [ebp - 0xbc] 
00575db0  mov dword ptr [ecx + 8], eax 
00575db3  mov eax, dword ptr [ebp - 0xb8] 
00575db9  mov dword ptr [ecx + 0xc], eax 
00575dbc  movsx ecx, word ptr [ebp - 0x24] 
00575dc0  mov dword ptr [ebp - 0x178], ecx 
00575dc6  fild dword ptr [ebp - 0x178] 
00575dcc  fstp dword ptr [ebp - 0x17c] 
00575dd2  mov eax, dword ptr [ebp - 0x17c] 
00575dd8  push eax 
00575dd9  push esi 
00575dda  call dword ptr [edx + 0x2a4] 
00575de0  test eax, eax 
00575de2  jge 0x575dfa 
00575de4  mov ebx, dword ptr [0x5ea324] 
00575dea  push 0x2a4 
00575def  push 0x40f124 
00575df4  push esi 
00575df5  push eax 
00575df6  call ebx 
00575df8  jmp 0x575e00 
00575dfa  mov ebx, dword ptr [0x5ea324] 
00575e00  push 0x40c8f8 
00575e05  push esi 
00575e06  call dword ptr [0x5ea4ec] __vbaCastObj
00575e0c  push eax 
00575e0d  lea ecx, [ebp - 0x54] 
00575e10  push ecx 
00575e11  call dword ptr [0x5ea358] __vbaObjSet
00575e17  lea edx, [ebp - 0x54] 
00575e1a  push edx 
00575e1b  lea eax, [ebp - 0x74] 
00575e1e  push eax 
00575e1f  call 0x5acab0 
00575e24  lea ecx, [ebp - 0x54] 
00575e27  call dword ptr [0x5ea514] __vbaFreeObj
00575e2d  lea ecx, [ebp - 0x74] 
00575e30  call dword ptr [0x5ea2d8] __vbaFreeVar
00575e36  mov eax, dword ptr [0x5e136c] 
00575e3b  test eax, eax 
00575e3d  jne 0x575e4f 
00575e3f  push 0x5e136c 
00575e44  push 0x40c8e8 
00575e49  call dword ptr [0x5ea460] __vbaNew2
00575e4f  mov edi, dword ptr [0x5e136c] 
00575e55  mov ecx, dword ptr [edi] 
00575e57  lea edx, [ebp - 0x54] 
00575e5a  push edx 
00575e5b  push edi 
00575e5c  call dword ptr [ecx + 0x18] 
00575e5f  test eax, eax 
00575e61  jge 0x575e6e 
00575e63  push 0x18 
00575e65  push 0x40c8d8 
00575e6a  push edi 
00575e6b  push eax 
00575e6c  call ebx 
00575e6e  mov eax, dword ptr [ebp - 0x54] 
00575e71  mov ecx, dword ptr [eax] 
00575e73  lea edx, [ebp - 0xe8] 
00575e79  push edx 
00575e7a  push eax 
00575e7b  mov edi, eax 
00575e7d  call dword ptr [ecx + 0x80] 
00575e83  test eax, eax 
00575e85  jge 0x575e95 
00575e87  push 0x80 
00575e8c  push 0x40d900 
00575e91  push edi 
00575e92  push eax 
00575e93  call ebx 
00575e95  cmp dword ptr [ebp - 0xe8], 0x41700000 
00575e9f  je 0x575ea8 
00575ea1  mov edi, 1 
00575ea6  jmp 0x575eaa 
00575ea8  xor edi, edi 
00575eaa  lea ecx, [ebp - 0x54] 
00575ead  call dword ptr [0x5ea514] __vbaFreeObj
00575eb3  neg edi 
00575eb5  test di, di 
00575eb8  je 0x5764fe 
00575ebe  mov eax, dword ptr [0x5e136c] 
00575ec3  test eax, eax 
00575ec5  jne 0x575ed7 
00575ec7  push 0x5e136c 
00575ecc  push 0x40c8e8 
00575ed1  call dword ptr [0x5ea460] __vbaNew2
00575ed7  mov edi, dword ptr [0x5e136c] 
00575edd  mov eax, dword ptr [edi] 
00575edf  lea ecx, [ebp - 0x5c] 
00575ee2  push ecx 
00575ee3  push edi 
00575ee4  call dword ptr [eax + 0x18] 
00575ee7  test eax, eax 
00575ee9  jge 0x575ef6 
00575eeb  push 0x18 
00575eed  push 0x40c8d8 
00575ef2  push edi 
00575ef3  push eax 
00575ef4  call ebx 
00575ef6  mov eax, dword ptr [ebp - 0x5c] 
00575ef9  mov edx, dword ptr [eax] 
00575efb  lea ecx, [ebp - 0xe8] 
00575f01  push ecx 
00575f02  push eax 
00575f03  mov edi, eax 
00575f05  call dword ptr [edx + 0x80] 
00575f0b  test eax, eax 
00575f0d  jge 0x575f1d 
00575f0f  push 0x80 
00575f14  push 0x40d900 
00575f19  push edi 
00575f1a  push eax 
00575f1b  call ebx 
00575f1d  mov edx, dword ptr [esi] 
00575f1f  push esi 
00575f20  call dword ptr [edx + 0x30c] 
00575f26  push eax 
00575f27  lea eax, [ebp - 0x54] 
00575f2a  push eax 
00575f2b  call dword ptr [0x5ea358] __vbaObjSet
00575f31  lea edx, [ebp - 0x58] 
00575f34  mov edi, eax 
00575f36  mov ecx, dword ptr [edi] 
00575f38  push edx 
00575f39  push edi 
00575f3a  call dword ptr [ecx + 0x170] 
00575f40  test eax, eax 
00575f42  jge 0x575f52 
00575f44  push 0x170 
00575f49  push 0x40dec4 
00575f4e  push edi 
00575f4f  push eax 
00575f50  call ebx 
00575f52  mov eax, dword ptr [ebp - 0x58] 
00575f55  push 0 
00575f57  push 2 
00575f59  push eax 
00575f5a  lea ecx, [ebp - 0x74] 
00575f5d  push ecx 
00575f5e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00575f64  add esp, 0x10 
00575f67  push eax 
00575f68  call dword ptr [0x5ea3a8] __vbaCyVar
00575f6e  push edx 
00575f6f  push eax 
00575f70  push 0xc 
00575f72  call dword ptr [0x5ea464] __vbaCyMulI2
00575f78  push edx 
00575f79  push eax 
00575f7a  call dword ptr [0x5ea3e8] __vbaR8Cy
00575f80  cmp dword ptr [0x5e0000], 0 
00575f87  jne 0x575f91 
00575f89  fdiv dword ptr [ebp - 0xe8] 
00575f8f  jmp 0x575f9c 
00575f91  push dword ptr [ebp - 0xe8] 
00575f97  call 0x402388 
00575f9c  fnstsw ax 
00575f9e  test al, 0xd 
00575fa0  jne 0x577a87 
00575fa6  call dword ptr [0x5ea4c0] __vbaFpI2
00575fac  mov edx, dword ptr [esi] 
00575fae  push esi 
00575faf  mov word ptr [ebp - 0xbc], ax 
00575fb6  mov dword ptr [ebp - 0xc4], 2 
00575fc0  call dword ptr [edx + 0x30c] 
00575fc6  push eax 
00575fc7  lea eax, [ebp - 0x60] 
00575fca  push eax 
00575fcb  call dword ptr [0x5ea358] __vbaObjSet
00575fd1  lea edx, [ebp - 0x64] 
00575fd4  mov edi, eax 
00575fd6  mov ecx, dword ptr [edi] 
00575fd8  push edx 
00575fd9  push edi 
00575fda  call dword ptr [ecx + 0x170] 
00575fe0  test eax, eax 
00575fe2  jge 0x575ff2 
00575fe4  push 0x170 
00575fe9  push 0x40dec4 
00575fee  push edi 
00575fef  push eax 
00575ff0  call ebx 
00575ff2  mov ecx, dword ptr [ebp - 0xc4] 
00575ff8  mov edx, dword ptr [ebp - 0xc0] 
00575ffe  sub esp, 0x10 
00576001  mov eax, esp 
00576003  mov dword ptr [eax], ecx 
00576005  mov ecx, dword ptr [ebp - 0xbc] 
0057600b  mov dword ptr [eax + 4], edx 
0057600e  mov edx, dword ptr [ebp - 0xb8] 
00576014  mov dword ptr [eax + 8], ecx 
00576017  mov dword ptr [eax + 0xc], edx 
0057601a  mov eax, dword ptr [ebp - 0x64] 
0057601d  push 2 
0057601f  push eax 
00576020  call dword ptr [0x5ea4fc] __vbaLateIdSt
00576026  lea ecx, [ebp - 0x64] 
00576029  push ecx 
0057602a  lea edx, [ebp - 0x60] 
0057602d  push edx 
0057602e  lea eax, [ebp - 0x5c] 
00576031  push eax 
00576032  lea ecx, [ebp - 0x58] 
00576035  push ecx 
00576036  lea edx, [ebp - 0x54] 
00576039  push edx 
0057603a  push 5 
0057603c  call dword ptr [0x5ea300] __vbaFreeObjList
00576042  add esp, 0x18 
00576045  lea ecx, [ebp - 0x74] 
00576048  call dword ptr [0x5ea2d8] __vbaFreeVar
0057604e  mov eax, dword ptr [0x5e136c] 
00576053  test eax, eax 
00576055  jne 0x576067 
00576057  push 0x5e136c 
0057605c  push 0x40c8e8 
00576061  call dword ptr [0x5ea460] __vbaNew2
00576067  mov edi, dword ptr [0x5e136c] 
0057606d  mov eax, dword ptr [edi] 
0057606f  lea ecx, [ebp - 0x5c] 
00576072  push ecx 
00576073  push edi 
00576074  call dword ptr [eax + 0x18] 
00576077  test eax, eax 
00576079  jge 0x576086 
0057607b  push 0x18 
0057607d  push 0x40c8d8 
00576082  push edi 
00576083  push eax 
00576084  call ebx 
00576086  mov eax, dword ptr [ebp - 0x5c] 
00576089  mov edx, dword ptr [eax] 
0057608b  lea ecx, [ebp - 0xe8] 
00576091  push ecx 
00576092  push eax 
00576093  mov edi, eax 
00576095  call dword ptr [edx + 0x80] 
0057609b  test eax, eax 
0057609d  jge 0x5760ad 
0057609f  push 0x80 
005760a4  push 0x40d900 
005760a9  push edi 
005760aa  push eax 
005760ab  call ebx 
005760ad  mov edx, dword ptr [esi] 
005760af  push esi 
005760b0  call dword ptr [edx + 0x310] 
005760b6  push eax 
005760b7  lea eax, [ebp - 0x54] 
005760ba  push eax 
005760bb  call dword ptr [0x5ea358] __vbaObjSet
005760c1  lea edx, [ebp - 0x58] 
005760c4  mov edi, eax 
005760c6  mov ecx, dword ptr [edi] 
005760c8  push edx 
005760c9  push edi 
005760ca  call dword ptr [ecx + 0x170] 
005760d0  test eax, eax 
005760d2  jge 0x5760e2 
005760d4  push 0x170 
005760d9  push 0x40dec4 
005760de  push edi 
005760df  push eax 
005760e0  call ebx 
005760e2  mov eax, dword ptr [ebp - 0x58] 
005760e5  push 0 
005760e7  push 2 
005760e9  push eax 
005760ea  lea ecx, [ebp - 0x74] 
005760ed  push ecx 
005760ee  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005760f4  add esp, 0x10 
005760f7  push eax 
005760f8  call dword ptr [0x5ea3a8] __vbaCyVar
005760fe  push edx 
005760ff  push eax 
00576100  push 0xc 
00576102  call dword ptr [0x5ea464] __vbaCyMulI2
00576108  push edx 
00576109  push eax 
0057610a  call dword ptr [0x5ea3e8] __vbaR8Cy
00576110  cmp dword ptr [0x5e0000], 0 
00576117  jne 0x576121 
00576119  fdiv dword ptr [ebp - 0xe8] 
0057611f  jmp 0x57612c 
00576121  push dword ptr [ebp - 0xe8] 
00576127  call 0x402388 
0057612c  fnstsw ax 
0057612e  test al, 0xd 
00576130  jne 0x577a87 
00576136  call dword ptr [0x5ea4c0] __vbaFpI2
0057613c  mov edx, dword ptr [esi] 
0057613e  push esi 
0057613f  mov word ptr [ebp - 0xbc], ax 
00576146  mov dword ptr [ebp - 0xc4], 2 
00576150  call dword ptr [edx + 0x310] 
00576156  push eax 
00576157  lea eax, [ebp - 0x60] 
0057615a  push eax 
0057615b  call dword ptr [0x5ea358] __vbaObjSet
00576161  lea edx, [ebp - 0x64] 
00576164  mov edi, eax 
00576166  mov ecx, dword ptr [edi] 
00576168  push edx 
00576169  push edi 
0057616a  call dword ptr [ecx + 0x170] 
00576170  test eax, eax 
00576172  jge 0x576182 
00576174  push 0x170 
00576179  push 0x40dec4 
0057617e  push edi 
0057617f  push eax 
00576180  call ebx 
00576182  mov ecx, dword ptr [ebp - 0xc4] 
00576188  mov edx, dword ptr [ebp - 0xc0] 
0057618e  sub esp, 0x10 
00576191  mov eax, esp 
00576193  mov dword ptr [eax], ecx 
00576195  mov ecx, dword ptr [ebp - 0xbc] 
0057619b  mov dword ptr [eax + 4], edx 
0057619e  mov edx, dword ptr [ebp - 0xb8] 
005761a4  mov dword ptr [eax + 8], ecx 
005761a7  mov dword ptr [eax + 0xc], edx 
005761aa  mov eax, dword ptr [ebp - 0x64] 
005761ad  push 2 
005761af  push eax 
005761b0  call dword ptr [0x5ea4fc] __vbaLateIdSt
005761b6  lea ecx, [ebp - 0x64] 
005761b9  push ecx 
005761ba  lea edx, [ebp - 0x60] 
005761bd  push edx 
005761be  lea eax, [ebp - 0x5c] 
005761c1  push eax 
005761c2  lea ecx, [ebp - 0x58] 
005761c5  push ecx 
005761c6  lea edx, [ebp - 0x54] 
005761c9  push edx 
005761ca  push 5 
005761cc  call dword ptr [0x5ea300] __vbaFreeObjList
005761d2  add esp, 0x18 
005761d5  lea ecx, [ebp - 0x74] 
005761d8  call dword ptr [0x5ea2d8] __vbaFreeVar
005761de  mov eax, dword ptr [0x5e136c] 
005761e3  test eax, eax 
005761e5  jne 0x5761f7 
005761e7  push 0x5e136c 
005761ec  push 0x40c8e8 
005761f1  call dword ptr [0x5ea460] __vbaNew2
005761f7  mov edi, dword ptr [0x5e136c] 
005761fd  mov eax, dword ptr [edi] 
005761ff  lea ecx, [ebp - 0x5c] 
00576202  push ecx 
00576203  push edi 
00576204  call dword ptr [eax + 0x18] 
00576207  test eax, eax 
00576209  jge 0x576216 
0057620b  push 0x18 
0057620d  push 0x40c8d8 
00576212  push edi 
00576213  push eax 
00576214  call ebx 
00576216  mov eax, dword ptr [ebp - 0x5c] 
00576219  mov edx, dword ptr [eax] 
0057621b  lea ecx, [ebp - 0xe8] 
00576221  push ecx 
00576222  push eax 
00576223  mov edi, eax 
00576225  call dword ptr [edx + 0x80] 
0057622b  test eax, eax 
0057622d  jge 0x57623d 
0057622f  push 0x80 
00576234  push 0x40d900 
00576239  push edi 
0057623a  push eax 
0057623b  call ebx 
0057623d  mov edx, dword ptr [esi] 
0057623f  push esi 
00576240  call dword ptr [edx + 0x314] 
00576246  push eax 
00576247  lea eax, [ebp - 0x54] 
0057624a  push eax 
0057624b  call dword ptr [0x5ea358] __vbaObjSet
00576251  lea edx, [ebp - 0x58] 
00576254  mov edi, eax 
00576256  mov ecx, dword ptr [edi] 
00576258  push edx 
00576259  push edi 
0057625a  call dword ptr [ecx + 0x170] 
00576260  test eax, eax 
00576262  jge 0x576272 
00576264  push 0x170 
00576269  push 0x40dec4 
0057626e  push edi 
0057626f  push eax 
00576270  call ebx 
00576272  mov eax, dword ptr [ebp - 0x58] 
00576275  push 0 
00576277  push 2 
00576279  push eax 
0057627a  lea ecx, [ebp - 0x74] 
0057627d  push ecx 
0057627e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00576284  add esp, 0x10 
00576287  push eax 
00576288  call dword ptr [0x5ea3a8] __vbaCyVar
0057628e  push edx 
0057628f  push eax 
00576290  push 0xc 
00576292  call dword ptr [0x5ea464] __vbaCyMulI2
00576298  push edx 
00576299  push eax 
0057629a  call dword ptr [0x5ea3e8] __vbaR8Cy
005762a0  cmp dword ptr [0x5e0000], 0 
005762a7  jne 0x5762b1 
005762a9  fdiv dword ptr [ebp - 0xe8] 
005762af  jmp 0x5762bc 
005762b1  push dword ptr [ebp - 0xe8] 
005762b7  call 0x402388 
005762bc  fnstsw ax 
005762be  test al, 0xd 
005762c0  jne 0x577a87 
005762c6  call dword ptr [0x5ea4c0] __vbaFpI2
005762cc  mov edx, dword ptr [esi] 
005762ce  push esi 
005762cf  mov word ptr [ebp - 0xbc], ax 
005762d6  mov dword ptr [ebp - 0xc4], 2 
005762e0  call dword ptr [edx + 0x314] 
005762e6  push eax 
005762e7  lea eax, [ebp - 0x60] 
005762ea  push eax 
005762eb  call dword ptr [0x5ea358] __vbaObjSet
005762f1  lea edx, [ebp - 0x64] 
005762f4  mov edi, eax 
005762f6  mov ecx, dword ptr [edi] 
005762f8  push edx 
005762f9  push edi 
005762fa  call dword ptr [ecx + 0x170] 
00576300  test eax, eax 
00576302  jge 0x576312 
00576304  push 0x170 
00576309  push 0x40dec4 
0057630e  push edi 
0057630f  push eax 
00576310  call ebx 
00576312  mov ecx, dword ptr [ebp - 0xc4] 
00576318  mov edx, dword ptr [ebp - 0xc0] 
0057631e  sub esp, 0x10 
00576321  mov eax, esp 
00576323  mov dword ptr [eax], ecx 
00576325  mov ecx, dword ptr [ebp - 0xbc] 
0057632b  mov dword ptr [eax + 4], edx 
0057632e  mov edx, dword ptr [ebp - 0xb8] 
00576334  mov dword ptr [eax + 8], ecx 
00576337  mov dword ptr [eax + 0xc], edx 
0057633a  mov eax, dword ptr [ebp - 0x64] 
0057633d  push 2 
0057633f  push eax 
00576340  call dword ptr [0x5ea4fc] __vbaLateIdSt
00576346  lea ecx, [ebp - 0x64] 
00576349  push ecx 
0057634a  lea edx, [ebp - 0x60] 
0057634d  push edx 
0057634e  lea eax, [ebp - 0x5c] 
00576351  push eax 
00576352  lea ecx, [ebp - 0x58] 
00576355  push ecx 
00576356  lea edx, [ebp - 0x54] 
00576359  push edx 
0057635a  push 5 
0057635c  call dword ptr [0x5ea300] __vbaFreeObjList
00576362  add esp, 0x18 
00576365  lea ecx, [ebp - 0x74] 
00576368  call dword ptr [0x5ea2d8] __vbaFreeVar
0057636e  mov eax, dword ptr [0x5e136c] 
00576373  test eax, eax 
00576375  jne 0x576387 
00576377  push 0x5e136c 
0057637c  push 0x40c8e8 
00576381  call dword ptr [0x5ea460] __vbaNew2
00576387  mov edi, dword ptr [0x5e136c] 
0057638d  mov eax, dword ptr [edi] 
0057638f  lea ecx, [ebp - 0x5c] 
00576392  push ecx 
00576393  push edi 
00576394  call dword ptr [eax + 0x18] 
00576397  test eax, eax 
00576399  jge 0x5763a6 
0057639b  push 0x18 
0057639d  push 0x40c8d8 
005763a2  push edi 
005763a3  push eax 
005763a4  call ebx 
005763a6  mov eax, dword ptr [ebp - 0x5c] 
005763a9  mov edx, dword ptr [eax] 
005763ab  lea ecx, [ebp - 0xe8] 
005763b1  push ecx 
005763b2  push eax 
005763b3  mov edi, eax 
005763b5  call dword ptr [edx + 0x80] 
005763bb  test eax, eax 
005763bd  jge 0x5763cd 
005763bf  push 0x80 
005763c4  push 0x40d900 
005763c9  push edi 
005763ca  push eax 
005763cb  call ebx 
005763cd  mov edx, dword ptr [esi] 
005763cf  push esi 
005763d0  call dword ptr [edx + 0x318] 
005763d6  push eax 
005763d7  lea eax, [ebp - 0x54] 
005763da  push eax 
005763db  call dword ptr [0x5ea358] __vbaObjSet
005763e1  lea edx, [ebp - 0x58] 
005763e4  mov edi, eax 
005763e6  mov ecx, dword ptr [edi] 
005763e8  push edx 
005763e9  push edi 
005763ea  call dword ptr [ecx + 0x170] 
005763f0  test eax, eax 
005763f2  jge 0x576402 
005763f4  push 0x170 
005763f9  push 0x40dec4 
005763fe  push edi 
005763ff  push eax 
00576400  call ebx 
00576402  mov eax, dword ptr [ebp - 0x58] 
00576405  push 0 
00576407  push 2 
00576409  push eax 
0057640a  lea ecx, [ebp - 0x74] 
0057640d  push ecx 
0057640e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00576414  add esp, 0x10 
00576417  push eax 
00576418  call dword ptr [0x5ea3a8] __vbaCyVar
0057641e  push edx 
0057641f  push eax 
00576420  push 0xc 
00576422  call dword ptr [0x5ea464] __vbaCyMulI2
00576428  push edx 
00576429  push eax 
0057642a  call dword ptr [0x5ea3e8] __vbaR8Cy
00576430  cmp dword ptr [0x5e0000], 0 
00576437  jne 0x576441 
00576439  fdiv dword ptr [ebp - 0xe8] 
0057643f  jmp 0x57644c 
00576441  push dword ptr [ebp - 0xe8] 
00576447  call 0x402388 
0057644c  fnstsw ax 
0057644e  test al, 0xd 
00576450  jne 0x577a87 
00576456  call dword ptr [0x5ea4c0] __vbaFpI2
0057645c  mov edx, dword ptr [esi] 
0057645e  push esi 
0057645f  mov word ptr [ebp - 0xbc], ax 
00576466  mov dword ptr [ebp - 0xc4], 2 
00576470  call dword ptr [edx + 0x318] 
00576476  push eax 
00576477  lea eax, [ebp - 0x60] 
0057647a  push eax 
0057647b  call dword ptr [0x5ea358] __vbaObjSet
00576481  lea edx, [ebp - 0x64] 
00576484  mov edi, eax 
00576486  mov ecx, dword ptr [edi] 
00576488  push edx 
00576489  push edi 
0057648a  call dword ptr [ecx + 0x170] 
00576490  test eax, eax 
00576492  jge 0x5764a2 
00576494  push 0x170 
00576499  push 0x40dec4 
0057649e  push edi 
0057649f  push eax 
005764a0  call ebx 
005764a2  mov ecx, dword ptr [ebp - 0xc4] 
005764a8  mov edx, dword ptr [ebp - 0xc0] 
005764ae  sub esp, 0x10 
005764b1  mov eax, esp 
005764b3  mov dword ptr [eax], ecx 
005764b5  mov ecx, dword ptr [ebp - 0xbc] 
005764bb  mov dword ptr [eax + 4], edx 
005764be  mov edx, dword ptr [ebp - 0xb8] 
005764c4  mov dword ptr [eax + 8], ecx 
005764c7  mov dword ptr [eax + 0xc], edx 
005764ca  mov eax, dword ptr [ebp - 0x64] 
005764cd  push 2 
005764cf  push eax 
005764d0  call dword ptr [0x5ea4fc] __vbaLateIdSt
005764d6  lea ecx, [ebp - 0x64] 
005764d9  push ecx 
005764da  lea edx, [ebp - 0x60] 
005764dd  push edx 
005764de  lea eax, [ebp - 0x5c] 
005764e1  push eax 
005764e2  lea ecx, [ebp - 0x58] 
005764e5  push ecx 
005764e6  lea edx, [ebp - 0x54] 
005764e9  push edx 
005764ea  push 5 
005764ec  call dword ptr [0x5ea300] __vbaFreeObjList
005764f2  add esp, 0x18 
005764f5  lea ecx, [ebp - 0x74] 
005764f8  call dword ptr [0x5ea2d8] __vbaFreeVar
005764fe  mov eax, dword ptr [0x5e136c] 
00576503  test eax, eax 
00576505  jne 0x576517 
00576507  push 0x5e136c 
0057650c  push 0x40c8e8 
00576511  call dword ptr [0x5ea460] __vbaNew2
00576517  mov ebx, dword ptr [0x5e136c] 
0057651d  xor eax, eax 
0057651f  mov ax, word ptr [0x5e0088] 
00576525  push 0x40f394 
0057652a  mov dword ptr [ebp - 0xec], ebx 
00576530  push eax 
00576531  call dword ptr [0x5ea2b8] __vbaStrI2
00576537  mov edi, dword ptr [0x5ea4e8] 
0057653d  mov edx, eax 
0057653f  lea ecx, [ebp - 0x4c] 
00576542  call edi 
00576544  push eax 
00576545  call dword ptr [0x5ea318] __vbaStrCat
0057654b  lea ecx, [ebp - 0x54] 
0057654e  push ecx 
0057654f  lea edx, [ebp - 0x34] 
00576552  mov dword ptr [ebp - 0x6c], eax 
00576555  mov dword ptr [ebp - 0x74], 8 
0057655c  mov ebx, dword ptr [ebx] 
0057655e  push edx 
0057655f  call dword ptr [0x5ea450] __vbaI2Var
00576565  mov ecx, dword ptr [ebp - 0x74] 
00576568  mov edx, dword ptr [ebp - 0x70] 
0057656b  mov dword ptr [ebp - 0x180], ebx 
00576571  mov ebx, dword ptr [ebp - 0xec] 
00576577  push eax 
00576578  sub esp, 0x10 
0057657b  mov eax, esp 
0057657d  mov dword ptr [eax], ecx 
0057657f  mov ecx, dword ptr [ebp - 0x6c] 
00576582  mov dword ptr [eax + 4], edx 
00576585  mov edx, dword ptr [ebp - 0x68] 
00576588  mov dword ptr [eax + 8], ecx 
0057658b  mov dword ptr [eax + 0xc], edx 
0057658e  mov eax, dword ptr [ebp - 0x180] 
00576594  push ebx 
00576595  call dword ptr [eax + 0x34] 
00576598  test eax, eax 
0057659a  jge 0x5765ab 
0057659c  push 0x34 
0057659e  push 0x40c8d8 
005765a3  push ebx 
005765a4  push eax 
005765a5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005765ab  mov eax, dword ptr [ebp - 0x54] 
005765ae  mov ebx, dword ptr [esi] 
005765b0  push eax 
005765b1  lea ecx, [ebp - 0x58] 
005765b4  push ecx 
005765b5  mov dword ptr [ebp - 0x54], 0 
005765bc  call dword ptr [0x5ea358] __vbaObjSet
005765c2  push eax 
005765c3  push esi 
005765c4  call dword ptr [ebx + 0x154] 
005765ca  test eax, eax 
005765cc  jge 0x5765e0 
005765ce  push 0x154 
005765d3  push 0x40f124 
005765d8  push esi 
005765d9  push eax 
005765da  call dword ptr [0x5ea324] __vbaHresultCheckObj
005765e0  lea ecx, [ebp - 0x4c] 
005765e3  call dword ptr [0x5ea510] __vbaFreeStr
005765e9  lea ecx, [ebp - 0x58] 
005765ec  call dword ptr [0x5ea514] __vbaFreeObj
005765f2  lea ecx, [ebp - 0x74] 
005765f5  call dword ptr [0x5ea2d8] __vbaFreeVar
005765fb  mov eax, dword ptr [0x5e136c] 
00576600  test eax, eax 
00576602  jne 0x576614 
00576604  push 0x5e136c 
00576609  push 0x40c8e8 
0057660e  call dword ptr [0x5ea460] __vbaNew2
00576614  mov ebx, dword ptr [0x5e136c] 
0057661a  xor edx, edx 
0057661c  mov dx, word ptr [0x5e0088] 
00576623  push 0x40e3e0 
00576628  mov dword ptr [ebp - 0xec], ebx 
0057662e  push edx 
0057662f  call dword ptr [0x5ea2b8] __vbaStrI2
00576635  mov edx, eax 
00576637  lea ecx, [ebp - 0x4c] 
0057663a  call edi 
0057663c  push eax 
0057663d  call dword ptr [0x5ea318] __vbaStrCat
00576643  mov edx, eax 
00576645  lea ecx, [ebp - 0x50] 
00576648  call edi 
0057664a  push eax 
0057664b  push 0x40f3bc 
00576650  call dword ptr [0x5ea318] __vbaStrCat
00576656  mov dword ptr [ebp - 0x6c], eax 
00576659  lea eax, [ebp - 0x54] 
0057665c  push eax 
0057665d  lea ecx, [ebp - 0x34] 
00576660  mov dword ptr [ebp - 0x74], 8 
00576667  mov ebx, dword ptr [ebx] 
00576669  push ecx 
0057666a  call dword ptr [0x5ea450] __vbaI2Var
00576670  mov ecx, dword ptr [ebp - 0x70] 
00576673  mov dword ptr [ebp - 0x184], ebx 
00576679  mov ebx, dword ptr [ebp - 0xec] 
0057667f  push eax 
00576680  mov eax, dword ptr [ebp - 0x74] 
00576683  sub esp, 0x10 
00576686  mov edx, esp 
00576688  mov dword ptr [edx], eax 
0057668a  mov eax, dword ptr [ebp - 0x6c] 
0057668d  mov dword ptr [edx + 4], ecx 
00576690  mov ecx, dword ptr [ebp - 0x68] 
00576693  mov dword ptr [edx + 8], eax 
00576696  mov dword ptr [edx + 0xc], ecx 
00576699  mov edx, dword ptr [ebp - 0x184] 
0057669f  push ebx 
005766a0  call dword ptr [edx + 0x34] 
005766a3  test eax, eax 
005766a5  jge 0x5766b6 
005766a7  push 0x34 
005766a9  push 0x40c8d8 
005766ae  push ebx 
005766af  push eax 
005766b0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005766b6  mov eax, dword ptr [esi] 
005766b8  push 0x40c928 
005766bd  push 0 
005766bf  push 4 
005766c1  push esi 
005766c2  call dword ptr [eax + 0x344] 
005766c8  mov ebx, dword ptr [0x5ea358] 
005766ce  push eax 
005766cf  lea ecx, [ebp - 0x58] 
005766d2  push ecx 
005766d3  call ebx 
005766d5  push eax 
005766d6  lea edx, [ebp - 0x84] 
005766dc  push edx 
005766dd  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005766e3  add esp, 0x10 
005766e6  push eax 
005766e7  call dword ptr [0x5ea3d4] __vbaCastObjVar
005766ed  push eax 
005766ee  lea eax, [ebp - 0x5c] 
005766f1  push eax 
005766f2  call ebx 
005766f4  mov ebx, eax 
005766f6  mov eax, dword ptr [ebp - 0x54] 
005766f9  mov dword ptr [ebp - 0xac], eax 
005766ff  lea edx, [ebp - 0x60] 
00576702  push edx 
00576703  lea eax, [ebp - 0xb4] 
00576709  push eax 
0057670a  lea edx, [ebp - 0xa4] 
00576710  push edx 
00576711  lea eax, [ebp - 0x94] 
00576717  push eax 
00576718  mov dword ptr [ebp - 0x54], 0 
0057671f  mov dword ptr [ebp - 0xb4], 9 
00576729  mov dword ptr [ebp - 0x9c], 0x80020004 
00576733  mov dword ptr [ebp - 0xa4], 0xa 
0057673d  mov dword ptr [ebp - 0x8c], 1 
00576747  mov dword ptr [ebp - 0x94], 2 
00576751  mov ecx, dword ptr [ebx] 
00576753  push ebx 
00576754  call dword ptr [ecx + 0x2c] 
00576757  test eax, eax 
00576759  jge 0x57676a 
0057675b  push 0x2c 
0057675d  push 0x40c928 
00576762  push ebx 
00576763  push eax 
00576764  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057676a  mov eax, dword ptr [ebp - 0x60] 
0057676d  push eax 
0057676e  lea ecx, [ebp - 0x48] 
00576771  push ecx 
00576772  mov dword ptr [ebp - 0x60], 0 
00576779  call dword ptr [0x5ea478] __vbaVarSetObj
0057677f  lea edx, [ebp - 0x50] 
00576782  push edx 
00576783  lea eax, [ebp - 0x4c] 
00576786  push eax 
00576787  push 2 
00576789  call dword ptr [0x5ea484] __vbaFreeStrList
0057678f  add esp, 0xc 
00576792  lea ecx, [ebp - 0x5c] 
00576795  push ecx 
00576796  lea edx, [ebp - 0x58] 
00576799  push edx 
0057679a  push 2 
0057679c  call dword ptr [0x5ea300] __vbaFreeObjList
005767a2  add esp, 0xc 
005767a5  lea eax, [ebp - 0xb4] 
005767ab  push eax 
005767ac  lea ecx, [ebp - 0xa4] 
005767b2  push ecx 
005767b3  lea edx, [ebp - 0x94] 
005767b9  push edx 
005767ba  lea eax, [ebp - 0x84] 
005767c0  push eax 
005767c1  lea ecx, [ebp - 0x74] 
005767c4  push ecx 
005767c5  push 5 
005767c7  call dword ptr [0x5ea2f0] __vbaFreeVarList
005767cd  mov eax, dword ptr [0x5e136c] 
005767d2  add esp, 0x18 
005767d5  test eax, eax 
005767d7  jne 0x5767e9 
005767d9  push 0x5e136c 
005767de  push 0x40c8e8 
005767e3  call dword ptr [0x5ea460] __vbaNew2
005767e9  mov ebx, dword ptr [0x5e136c] 
005767ef  xor edx, edx 
005767f1  mov dx, word ptr [0x5e0088] 
005767f8  push 0x40e3e0 
005767fd  mov dword ptr [ebp - 0xec], ebx 
00576803  push edx 
00576804  call dword ptr [0x5ea2b8] __vbaStrI2
0057680a  mov edx, eax 
0057680c  lea ecx, [ebp - 0x4c] 
0057680f  call edi 
00576811  push eax 
00576812  call dword ptr [0x5ea318] __vbaStrCat
00576818  mov edx, eax 
0057681a  lea ecx, [ebp - 0x50] 
0057681d  call edi 
0057681f  push eax 
00576820  push 0x40f3e0 
00576825  call dword ptr [0x5ea318] __vbaStrCat
0057682b  mov dword ptr [ebp - 0x6c], eax 
0057682e  lea eax, [ebp - 0x54] 
00576831  push eax 
00576832  lea ecx, [ebp - 0x34] 
00576835  mov dword ptr [ebp - 0x74], 8 
0057683c  mov ebx, dword ptr [ebx] 
0057683e  push ecx 
0057683f  call dword ptr [0x5ea450] __vbaI2Var
00576845  mov ecx, dword ptr [ebp - 0x70] 
00576848  mov dword ptr [ebp - 0x188], ebx 
0057684e  mov ebx, dword ptr [ebp - 0xec] 
00576854  push eax 
00576855  mov eax, dword ptr [ebp - 0x74] 
00576858  sub esp, 0x10 
0057685b  mov edx, esp 
0057685d  mov dword ptr [edx], eax 
0057685f  mov eax, dword ptr [ebp - 0x6c] 
00576862  mov dword ptr [edx + 4], ecx 
00576865  mov ecx, dword ptr [ebp - 0x68] 
00576868  mov dword ptr [edx + 8], eax 
0057686b  mov dword ptr [edx + 0xc], ecx 
0057686e  mov edx, dword ptr [ebp - 0x188] 
00576874  push ebx 
00576875  call dword ptr [edx + 0x34] 
00576878  test eax, eax 
0057687a  jge 0x57688b 
0057687c  push 0x34 
0057687e  push 0x40c8d8 
00576883  push ebx 
00576884  push eax 
00576885  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057688b  mov eax, dword ptr [esi] 
0057688d  push 0x40c928 
00576892  push 0 
00576894  push 4 
00576896  push esi 
00576897  call dword ptr [eax + 0x344] 
0057689d  mov ebx, dword ptr [0x5ea358] 
005768a3  push eax 
005768a4  lea ecx, [ebp - 0x58] 
005768a7  push ecx 
005768a8  call ebx 
005768aa  push eax 
005768ab  lea edx, [ebp - 0x84] 
005768b1  push edx 
005768b2  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005768b8  add esp, 0x10 
005768bb  push eax 
005768bc  call dword ptr [0x5ea3d4] __vbaCastObjVar
005768c2  push eax 
005768c3  lea eax, [ebp - 0x5c] 
005768c6  push eax 
005768c7  call ebx 
005768c9  mov ebx, eax 
005768cb  mov eax, dword ptr [ebp - 0x54] 
005768ce  mov dword ptr [ebp - 0xac], eax 
005768d4  mov eax, 2 
005768d9  mov dword ptr [ebp - 0x8c], eax 
005768df  mov dword ptr [ebp - 0x94], eax 
005768e5  lea edx, [ebp - 0x60] 
005768e8  push edx 
005768e9  lea eax, [ebp - 0xb4] 
005768ef  push eax 
005768f0  lea edx, [ebp - 0xa4] 
005768f6  push edx 
005768f7  lea eax, [ebp - 0x94] 
005768fd  push eax 
005768fe  mov dword ptr [ebp - 0x54], 0 
00576905  mov dword ptr [ebp - 0xb4], 9 
0057690f  mov dword ptr [ebp - 0x9c], 0x80020004 
00576919  mov dword ptr [ebp - 0xa4], 0xa 
00576923  mov ecx, dword ptr [ebx] 
00576925  push ebx 
00576926  call dword ptr [ecx + 0x2c] 
00576929  test eax, eax 
0057692b  jge 0x57693c 
0057692d  push 0x2c 
0057692f  push 0x40c928 
00576934  push ebx 
00576935  push eax 
00576936  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057693c  mov eax, dword ptr [ebp - 0x60] 
0057693f  push eax 
00576940  lea ecx, [ebp - 0x48] 
00576943  push ecx 
00576944  mov dword ptr [ebp - 0x60], 0 
0057694b  call dword ptr [0x5ea478] __vbaVarSetObj
00576951  lea edx, [ebp - 0x50] 
00576954  push edx 
00576955  lea eax, [ebp - 0x4c] 
00576958  push eax 
00576959  push 2 
0057695b  call dword ptr [0x5ea484] __vbaFreeStrList
00576961  add esp, 0xc 
00576964  lea ecx, [ebp - 0x5c] 
00576967  push ecx 
00576968  lea edx, [ebp - 0x58] 
0057696b  push edx 
0057696c  push 2 
0057696e  call dword ptr [0x5ea300] __vbaFreeObjList
00576974  add esp, 0xc 
00576977  lea eax, [ebp - 0xb4] 
0057697d  push eax 
0057697e  lea ecx, [ebp - 0xa4] 
00576984  push ecx 
00576985  lea edx, [ebp - 0x94] 
0057698b  push edx 
0057698c  lea eax, [ebp - 0x84] 
00576992  push eax 
00576993  lea ecx, [ebp - 0x74] 
00576996  push ecx 
00576997  push 5 
00576999  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057699f  mov edx, dword ptr [esi] 
005769a1  add esp, 0x18 
005769a4  push esi 
005769a5  call dword ptr [edx + 0x324] 
005769ab  push eax 
005769ac  lea eax, [ebp - 0x58] 
005769af  push eax 
005769b0  call dword ptr [0x5ea358] __vbaObjSet
005769b6  lea edx, [ebp - 0x5c] 
005769b9  push edx 
005769ba  mov ebx, eax 
005769bc  mov ecx, dword ptr [ebx] 
005769be  push 0 
005769c0  push ebx 
005769c1  call dword ptr [ecx + 0x40] 
005769c4  test eax, eax 
005769c6  jge 0x5769d7 
005769c8  push 0x40 
005769ca  push 0x40dadc 
005769cf  push ebx 
005769d0  push eax 
005769d1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005769d7  mov eax, dword ptr [ebp - 0x5c] 
005769da  mov dword ptr [ebp - 0xfc], eax 
005769e0  mov eax, dword ptr [0x5e136c] 
005769e5  test eax, eax 
005769e7  jne 0x5769f9 
005769e9  push 0x5e136c 
005769ee  push 0x40c8e8 
005769f3  call dword ptr [0x5ea460] __vbaNew2
005769f9  mov ebx, dword ptr [0x5e136c] 
005769ff  xor ecx, ecx 
00576a01  mov cx, word ptr [0x5e0088] 
00576a08  push 0x40c93c 
00576a0d  mov dword ptr [ebp - 0xec], ebx 
00576a13  push ecx 
00576a14  call dword ptr [0x5ea2b8] __vbaStrI2
00576a1a  mov edx, eax 
00576a1c  lea ecx, [ebp - 0x4c] 
00576a1f  call edi 
00576a21  push eax 
00576a22  call dword ptr [0x5ea318] __vbaStrCat
00576a28  mov edx, eax 
00576a2a  lea ecx, [ebp - 0x50] 
00576a2d  call edi 
00576a2f  push eax 
00576a30  push 0x40f400 
00576a35  call dword ptr [0x5ea318] __vbaStrCat
00576a3b  mov dword ptr [ebp - 0x6c], eax 
00576a3e  lea edx, [ebp - 0x54] 
00576a41  push edx 
00576a42  lea eax, [ebp - 0x34] 
00576a45  mov dword ptr [ebp - 0x74], 8 
00576a4c  mov ebx, dword ptr [ebx] 
00576a4e  push eax 
00576a4f  call dword ptr [0x5ea450] __vbaI2Var
00576a55  mov edx, dword ptr [ebp - 0x74] 
00576a58  mov dword ptr [ebp - 0x18c], ebx 
00576a5e  mov ebx, dword ptr [ebp - 0xec] 
00576a64  push eax 
00576a65  mov eax, dword ptr [ebp - 0x70] 
00576a68  sub esp, 0x10 
00576a6b  mov ecx, esp 
00576a6d  mov dword ptr [ecx], edx 
00576a6f  mov edx, dword ptr [ebp - 0x6c] 
00576a72  mov dword ptr [ecx + 4], eax 
00576a75  mov eax, dword ptr [ebp - 0x68] 
00576a78  mov dword ptr [ecx + 8], edx 
00576a7b  mov dword ptr [ecx + 0xc], eax 
00576a7e  mov ecx, dword ptr [ebp - 0x18c] 
00576a84  push ebx 
00576a85  call dword ptr [ecx + 0x34] 
00576a88  test eax, eax 
00576a8a  jge 0x576a9b 
00576a8c  push 0x34 
00576a8e  push 0x40c8d8 
00576a93  push ebx 
00576a94  push eax 
00576a95  call dword ptr [0x5ea324] __vbaHresultCheckObj
00576a9b  mov eax, dword ptr [ebp - 0x54] 
00576a9e  mov edx, dword ptr [ebp - 0xfc] 
00576aa4  push eax 
00576aa5  lea eax, [ebp - 0x60] 
00576aa8  mov dword ptr [ebp - 0x54], 0 
00576aaf  mov ebx, dword ptr [edx] 
00576ab1  push eax 
00576ab2  call dword ptr [0x5ea358] __vbaObjSet
00576ab8  mov dword ptr [ebp - 0x190], ebx 
00576abe  mov ebx, dword ptr [ebp - 0xfc] 
00576ac4  mov ecx, dword ptr [ebp - 0x190] 
00576aca  push eax 
00576acb  push ebx 
00576acc  call dword ptr [ecx + 0x5c] 
00576acf  test eax, eax 
00576ad1  jge 0x576ae2 
00576ad3  push 0x5c 
00576ad5  push 0x40c980 
00576ada  push ebx 
00576adb  push eax 
00576adc  call dword ptr [0x5ea324] __vbaHresultCheckObj
00576ae2  lea edx, [ebp - 0x50] 
00576ae5  push edx 
00576ae6  lea eax, [ebp - 0x4c] 
00576ae9  push eax 
00576aea  push 2 
00576aec  call dword ptr [0x5ea484] __vbaFreeStrList
00576af2  add esp, 0xc 
00576af5  lea ecx, [ebp - 0x5c] 
00576af8  push ecx 
00576af9  lea edx, [ebp - 0x60] 
00576afc  push edx 
00576afd  lea eax, [ebp - 0x58] 
00576b00  push eax 
00576b01  push 3 
00576b03  call dword ptr [0x5ea300] __vbaFreeObjList
00576b09  add esp, 0x10 
00576b0c  lea ecx, [ebp - 0x74] 
00576b0f  call dword ptr [0x5ea2d8] __vbaFreeVar
00576b15  mov ecx, dword ptr [esi] 
00576b17  push esi 
00576b18  call dword ptr [ecx + 0x324] 
00576b1e  push eax 
00576b1f  lea edx, [ebp - 0x58] 
00576b22  push edx 
00576b23  call dword ptr [0x5ea358] __vbaObjSet
00576b29  lea ecx, [ebp - 0x5c] 
00576b2c  push ecx 
00576b2d  mov ebx, eax 
00576b2f  mov eax, dword ptr [ebx] 
00576b31  push 2 
00576b33  push ebx 
00576b34  call dword ptr [eax + 0x40] 
00576b37  test eax, eax 
00576b39  jge 0x576b4a 
00576b3b  push 0x40 
00576b3d  push 0x40dadc 
00576b42  push ebx 
00576b43  push eax 
00576b44  call dword ptr [0x5ea324] __vbaHresultCheckObj
00576b4a  mov eax, dword ptr [0x5e136c] 
00576b4f  test eax, eax 
00576b51  mov edx, dword ptr [ebp - 0x5c] 
00576b54  mov dword ptr [ebp - 0xfc], edx 
00576b5a  jne 0x576b6c 
00576b5c  push 0x5e136c 
00576b61  push 0x40c8e8 
00576b66  call dword ptr [0x5ea460] __vbaNew2
00576b6c  mov ebx, dword ptr [0x5e136c] 
00576b72  xor eax, eax 
00576b74  mov ax, word ptr [0x5e0088] 
00576b7a  push 0x40c93c 
00576b7f  mov dword ptr [ebp - 0xec], ebx 
00576b85  push eax 
00576b86  call dword ptr [0x5ea2b8] __vbaStrI2
00576b8c  mov edx, eax 
00576b8e  lea ecx, [ebp - 0x4c] 
00576b91  call edi 
00576b93  push eax 
00576b94  call dword ptr [0x5ea318] __vbaStrCat
00576b9a  mov edx, eax 
00576b9c  lea ecx, [ebp - 0x50] 
00576b9f  call edi 
00576ba1  push eax 
00576ba2  push 0x40f420 
00576ba7  call dword ptr [0x5ea318] __vbaStrCat
00576bad  lea ecx, [ebp - 0x54] 
00576bb0  push ecx 
00576bb1  lea edx, [ebp - 0x34] 
00576bb4  mov dword ptr [ebp - 0x6c], eax 
00576bb7  mov dword ptr [ebp - 0x74], 8 
00576bbe  mov ebx, dword ptr [ebx] 
00576bc0  push edx 
00576bc1  call dword ptr [0x5ea450] __vbaI2Var
00576bc7  mov ecx, dword ptr [ebp - 0x74] 
00576bca  mov edx, dword ptr [ebp - 0x70] 
00576bcd  mov dword ptr [ebp - 0x194], ebx 
00576bd3  mov ebx, dword ptr [ebp - 0xec] 
00576bd9  push eax 
00576bda  sub esp, 0x10 
00576bdd  mov eax, esp 
00576bdf  mov dword ptr [eax], ecx 
00576be1  mov ecx, dword ptr [ebp - 0x6c] 
00576be4  mov dword ptr [eax + 4], edx 
00576be7  mov edx, dword ptr [ebp - 0x68] 
00576bea  mov dword ptr [eax + 8], ecx 
00576bed  mov dword ptr [eax + 0xc], edx 
00576bf0  mov eax, dword ptr [ebp - 0x194] 
00576bf6  push ebx 
00576bf7  call dword ptr [eax + 0x34] 
00576bfa  test eax, eax 
00576bfc  jge 0x576c0d 
00576bfe  push 0x34 
00576c00  push 0x40c8d8 
00576c05  push ebx 
00576c06  push eax 
00576c07  call dword ptr [0x5ea324] __vbaHresultCheckObj
00576c0d  mov eax, dword ptr [ebp - 0x54] 
00576c10  mov ecx, dword ptr [ebp - 0xfc] 
00576c16  push eax 
00576c17  lea edx, [ebp - 0x60] 
00576c1a  mov dword ptr [ebp - 0x54], 0 
00576c21  mov ebx, dword ptr [ecx] 
00576c23  push edx 
00576c24  call dword ptr [0x5ea358] __vbaObjSet
00576c2a  push eax 
00576c2b  mov dword ptr [ebp - 0x198], ebx 
00576c31  mov ebx, dword ptr [ebp - 0xfc] 
00576c37  mov eax, dword ptr [ebp - 0x198] 
00576c3d  push ebx 
00576c3e  call dword ptr [eax + 0x5c] 
00576c41  test eax, eax 
00576c43  jge 0x576c54 
00576c45  push 0x5c 
00576c47  push 0x40c980 
00576c4c  push ebx 
00576c4d  push eax 
00576c4e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00576c54  lea ecx, [ebp - 0x50] 
00576c57  push ecx 
00576c58  lea edx, [ebp - 0x4c] 
00576c5b  push edx 
00576c5c  push 2 
00576c5e  call dword ptr [0x5ea484] __vbaFreeStrList
00576c64  add esp, 0xc 
00576c67  lea eax, [ebp - 0x5c] 
00576c6a  push eax 
00576c6b  lea ecx, [ebp - 0x60] 
00576c6e  push ecx 
00576c6f  lea edx, [ebp - 0x58] 
00576c72  push edx 
00576c73  push 3 
00576c75  call dword ptr [0x5ea300] __vbaFreeObjList
00576c7b  add esp, 0x10 
00576c7e  lea ecx, [ebp - 0x74] 
00576c81  call dword ptr [0x5ea2d8] __vbaFreeVar
00576c87  mov eax, dword ptr [esi] 
00576c89  push esi 
00576c8a  call dword ptr [eax + 0x324] 
00576c90  push eax 
00576c91  lea ecx, [ebp - 0x58] 
00576c94  push ecx 
00576c95  call dword ptr [0x5ea358] __vbaObjSet
00576c9b  mov ebx, eax 
00576c9d  mov edx, dword ptr [ebx] 
00576c9f  lea eax, [ebp - 0x5c] 
00576ca2  push eax 
00576ca3  push 3 
00576ca5  push ebx 
00576ca6  call dword ptr [edx + 0x40] 
00576ca9  test eax, eax 
00576cab  jge 0x576cbc 
00576cad  push 0x40 
00576caf  push 0x40dadc 
00576cb4  push ebx 
00576cb5  push eax 
00576cb6  call dword ptr [0x5ea324] __vbaHresultCheckObj
00576cbc  mov eax, dword ptr [0x5e136c] 
00576cc1  test eax, eax 
00576cc3  mov ecx, dword ptr [ebp - 0x5c] 
00576cc6  mov dword ptr [ebp - 0xfc], ecx 
00576ccc  jne 0x576cde 
00576cce  push 0x5e136c 
00576cd3  push 0x40c8e8 
00576cd8  call dword ptr [0x5ea460] __vbaNew2
00576cde  mov ebx, dword ptr [0x5e136c] 
00576ce4  xor edx, edx 
00576ce6  mov dx, word ptr [0x5e0088] 
00576ced  push 0x40c93c 
00576cf2  mov dword ptr [ebp - 0xec], ebx 
00576cf8  push edx 
00576cf9  call dword ptr [0x5ea2b8] __vbaStrI2
00576cff  mov edx, eax 
00576d01  lea ecx, [ebp - 0x4c] 
00576d04  call edi 
00576d06  push eax 
00576d07  call dword ptr [0x5ea318] __vbaStrCat
00576d0d  mov edx, eax 
00576d0f  lea ecx, [ebp - 0x50] 
00576d12  call edi 
00576d14  push eax 
00576d15  push 0x40f43c 
00576d1a  call dword ptr [0x5ea318] __vbaStrCat
00576d20  mov dword ptr [ebp - 0x6c], eax 
00576d23  lea eax, [ebp - 0x54] 
00576d26  push eax 
00576d27  lea ecx, [ebp - 0x34] 
00576d2a  mov dword ptr [ebp - 0x74], 8 
00576d31  mov ebx, dword ptr [ebx] 
00576d33  push ecx 
00576d34  call dword ptr [0x5ea450] __vbaI2Var
00576d3a  mov ecx, dword ptr [ebp - 0x70] 
00576d3d  mov dword ptr [ebp - 0x19c], ebx 
00576d43  mov ebx, dword ptr [ebp - 0xec] 
00576d49  push eax 
00576d4a  mov eax, dword ptr [ebp - 0x74] 
00576d4d  sub esp, 0x10 
00576d50  mov edx, esp 
00576d52  mov dword ptr [edx], eax 
00576d54  mov eax, dword ptr [ebp - 0x6c] 
00576d57  mov dword ptr [edx + 4], ecx 
00576d5a  mov ecx, dword ptr [ebp - 0x68] 
00576d5d  mov dword ptr [edx + 8], eax 
00576d60  mov dword ptr [edx + 0xc], ecx 
00576d63  mov edx, dword ptr [ebp - 0x19c] 
00576d69  push ebx 
00576d6a  call dword ptr [edx + 0x34] 
00576d6d  test eax, eax 
00576d6f  jge 0x576d80 
00576d71  push 0x34 
00576d73  push 0x40c8d8 
00576d78  push ebx 
00576d79  push eax 
00576d7a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00576d80  mov eax, dword ptr [ebp - 0x54] 
00576d83  mov ecx, dword ptr [ebp - 0xfc] 
00576d89  push eax 
00576d8a  lea edx, [ebp - 0x60] 
00576d8d  mov dword ptr [ebp - 0x54], 0 
00576d94  mov ebx, dword ptr [ecx] 
00576d96  push edx 
00576d97  call dword ptr [0x5ea358] __vbaObjSet
00576d9d  push eax 
00576d9e  mov dword ptr [ebp - 0x1a0], ebx 
00576da4  mov ebx, dword ptr [ebp - 0xfc] 
00576daa  mov eax, dword ptr [ebp - 0x1a0] 
00576db0  push ebx 
00576db1  call dword ptr [eax + 0x5c] 
00576db4  test eax, eax 
00576db6  jge 0x576dc7 
00576db8  push 0x5c 
00576dba  push 0x40c980 
00576dbf  push ebx 
00576dc0  push eax 
00576dc1  call dword ptr [0x5ea324] __vbaHresultCheckObj
00576dc7  lea ecx, [ebp - 0x50] 
00576dca  push ecx 
00576dcb  lea edx, [ebp - 0x4c] 
00576dce  push edx 
00576dcf  push 2 
00576dd1  call dword ptr [0x5ea484] __vbaFreeStrList
00576dd7  add esp, 0xc 
00576dda  lea eax, [ebp - 0x5c] 
00576ddd  push eax 
00576dde  lea ecx, [ebp - 0x60] 
00576de1  push ecx 
00576de2  lea edx, [ebp - 0x58] 
00576de5  push edx 
00576de6  push 3 
00576de8  call dword ptr [0x5ea300] __vbaFreeObjList
00576dee  add esp, 0x10 
00576df1  lea ecx, [ebp - 0x74] 
00576df4  call dword ptr [0x5ea2d8] __vbaFreeVar
00576dfa  mov eax, dword ptr [esi] 
00576dfc  push esi 
00576dfd  call dword ptr [eax + 0x330] 
00576e03  push eax 
00576e04  lea ecx, [ebp - 0x5c] 
00576e07  push ecx 
00576e08  call dword ptr [0x5ea358] __vbaObjSet
00576e0e  mov dword ptr [ebp - 0xf4], eax 
00576e14  mov eax, dword ptr [0x5e136c] 
00576e19  test eax, eax 
00576e1b  jne 0x576e2d 
00576e1d  push 0x5e136c 
00576e22  push 0x40c8e8 
00576e27  call dword ptr [0x5ea460] __vbaNew2
00576e2d  mov ebx, dword ptr [0x5e136c] 
00576e33  xor edx, edx 
00576e35  mov dx, word ptr [0x5e0088] 
00576e3c  push 0x40c93c 
00576e41  mov dword ptr [ebp - 0xec], ebx 
00576e47  push edx 
00576e48  call dword ptr [0x5ea2b8] __vbaStrI2
00576e4e  mov edx, eax 
00576e50  lea ecx, [ebp - 0x4c] 
00576e53  call edi 
00576e55  push eax 
00576e56  call dword ptr [0x5ea318] __vbaStrCat
00576e5c  mov edx, eax 
00576e5e  lea ecx, [ebp - 0x50] 
00576e61  call edi 
00576e63  push eax 
00576e64  push 0x40c94c 
00576e69  call dword ptr [0x5ea318] __vbaStrCat
00576e6f  mov dword ptr [ebp - 0x6c], eax 
00576e72  lea eax, [ebp - 0x54] 
00576e75  push eax 
00576e76  lea ecx, [ebp - 0x34] 
00576e79  mov dword ptr [ebp - 0x74], 8 
00576e80  mov ebx, dword ptr [ebx] 
00576e82  push ecx 
00576e83  call dword ptr [0x5ea450] __vbaI2Var
00576e89  mov ecx, dword ptr [ebp - 0x70] 
00576e8c  mov dword ptr [ebp - 0x1a4], ebx 
00576e92  mov ebx, dword ptr [ebp - 0xec] 
00576e98  push eax 
00576e99  mov eax, dword ptr [ebp - 0x74] 
00576e9c  sub esp, 0x10 
00576e9f  mov edx, esp 
00576ea1  mov dword ptr [edx], eax 
00576ea3  mov eax, dword ptr [ebp - 0x6c] 
00576ea6  mov dword ptr [edx + 4], ecx 
00576ea9  mov ecx, dword ptr [ebp - 0x68] 
00576eac  mov dword ptr [edx + 8], eax 
00576eaf  mov dword ptr [edx + 0xc], ecx 
00576eb2  mov edx, dword ptr [ebp - 0x1a4] 
00576eb8  push ebx 
00576eb9  call dword ptr [edx + 0x34] 
00576ebc  test eax, eax 
00576ebe  jge 0x576ecf 
00576ec0  push 0x34 
00576ec2  push 0x40c8d8 
00576ec7  push ebx 
00576ec8  push eax 
00576ec9  call dword ptr [0x5ea324] __vbaHresultCheckObj
00576ecf  mov eax, dword ptr [ebp - 0x54] 
00576ed2  mov ecx, dword ptr [ebp - 0xf4] 
00576ed8  push eax 
00576ed9  lea edx, [ebp - 0x58] 
00576edc  mov dword ptr [ebp - 0x54], 0 
00576ee3  mov ebx, dword ptr [ecx] 
00576ee5  push edx 
00576ee6  call dword ptr [0x5ea358] __vbaObjSet
00576eec  push eax 
00576eed  mov dword ptr [ebp - 0x1a8], ebx 
00576ef3  mov ebx, dword ptr [ebp - 0xf4] 
00576ef9  mov eax, dword ptr [ebp - 0x1a8] 
00576eff  push ebx 
00576f00  call dword ptr [eax + 0x5c] 
00576f03  test eax, eax 
00576f05  jge 0x576f16 
00576f07  push 0x5c 
00576f09  push 0x40c980 
00576f0e  push ebx 
00576f0f  push eax 
00576f10  call dword ptr [0x5ea324] __vbaHresultCheckObj
00576f16  lea ecx, [ebp - 0x50] 
00576f19  push ecx 
00576f1a  lea edx, [ebp - 0x4c] 
00576f1d  push edx 
00576f1e  push 2 
00576f20  call dword ptr [0x5ea484] __vbaFreeStrList
00576f26  add esp, 0xc 
00576f29  lea eax, [ebp - 0x5c] 
00576f2c  push eax 
00576f2d  lea ecx, [ebp - 0x58] 
00576f30  push ecx 
00576f31  push 2 
00576f33  call dword ptr [0x5ea300] __vbaFreeObjList
00576f39  add esp, 0xc 
00576f3c  lea ecx, [ebp - 0x74] 
00576f3f  call dword ptr [0x5ea2d8] __vbaFreeVar
00576f45  mov edx, dword ptr [esi] 
00576f47  push esi 
00576f48  call dword ptr [edx + 0x32c] 
00576f4e  push eax 
00576f4f  lea eax, [ebp - 0x5c] 
00576f52  push eax 
00576f53  call dword ptr [0x5ea358] __vbaObjSet
00576f59  mov dword ptr [ebp - 0xf4], eax 
00576f5f  mov eax, dword ptr [0x5e136c] 
00576f64  test eax, eax 
00576f66  jne 0x576f78 
00576f68  push 0x5e136c 
00576f6d  push 0x40c8e8 
00576f72  call dword ptr [0x5ea460] __vbaNew2
00576f78  mov ebx, dword ptr [0x5e136c] 
00576f7e  xor ecx, ecx 
00576f80  mov cx, word ptr [0x5e0088] 
00576f87  push 0x40f458 
00576f8c  mov dword ptr [ebp - 0xec], ebx 
00576f92  push ecx 
00576f93  call dword ptr [0x5ea2b8] __vbaStrI2
00576f99  mov edx, eax 
00576f9b  lea ecx, [ebp - 0x4c] 
00576f9e  call edi 
00576fa0  push eax 
00576fa1  call dword ptr [0x5ea318] __vbaStrCat
00576fa7  mov edx, eax 
00576fa9  lea ecx, [ebp - 0x50] 
00576fac  call edi 
00576fae  push eax 
00576faf  push 0x40f3e0 
00576fb4  call dword ptr [0x5ea318] __vbaStrCat
00576fba  mov dword ptr [ebp - 0x6c], eax 
00576fbd  lea edx, [ebp - 0x54] 
00576fc0  push edx 
00576fc1  lea eax, [ebp - 0x34] 
00576fc4  mov dword ptr [ebp - 0x74], 8 
00576fcb  mov ebx, dword ptr [ebx] 
00576fcd  push eax 
00576fce  call dword ptr [0x5ea450] __vbaI2Var
00576fd4  mov edx, dword ptr [ebp - 0x74] 
00576fd7  mov dword ptr [ebp - 0x1ac], ebx 
00576fdd  mov ebx, dword ptr [ebp - 0xec] 
00576fe3  push eax 
00576fe4  mov eax, dword ptr [ebp - 0x70] 
00576fe7  sub esp, 0x10 
00576fea  mov ecx, esp 
00576fec  mov dword ptr [ecx], edx 
00576fee  mov edx, dword ptr [ebp - 0x6c] 
00576ff1  mov dword ptr [ecx + 4], eax 
00576ff4  mov eax, dword ptr [ebp - 0x68] 
00576ff7  mov dword ptr [ecx + 8], edx 
00576ffa  mov dword ptr [ecx + 0xc], eax 
00576ffd  mov ecx, dword ptr [ebp - 0x1ac] 
00577003  push ebx 
00577004  call dword ptr [ecx + 0x34] 
00577007  test eax, eax 
00577009  jge 0x57701a 
0057700b  push 0x34 
0057700d  push 0x40c8d8 
00577012  push ebx 
00577013  push eax 
00577014  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057701a  mov eax, dword ptr [ebp - 0x54] 
0057701d  mov edx, dword ptr [ebp - 0xf4] 
00577023  push eax 
00577024  lea eax, [ebp - 0x58] 
00577027  mov dword ptr [ebp - 0x54], 0 
0057702e  mov ebx, dword ptr [edx] 
00577030  push eax 
00577031  call dword ptr [0x5ea358] __vbaObjSet
00577037  mov dword ptr [ebp - 0x1b0], ebx 
0057703d  mov ebx, dword ptr [ebp - 0xf4] 
00577043  mov ecx, dword ptr [ebp - 0x1b0] 
00577049  push eax 
0057704a  push ebx 
0057704b  call dword ptr [ecx + 0x5c] 
0057704e  test eax, eax 
00577050  jge 0x577061 
00577052  push 0x5c 
00577054  push 0x40c980 
00577059  push ebx 
0057705a  push eax 
0057705b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00577061  lea edx, [ebp - 0x50] 
00577064  push edx 
00577065  lea eax, [ebp - 0x4c] 
00577068  push eax 
00577069  push 2 
0057706b  call dword ptr [0x5ea484] __vbaFreeStrList
00577071  add esp, 0xc 
00577074  lea ecx, [ebp - 0x5c] 
00577077  push ecx 
00577078  lea edx, [ebp - 0x58] 
0057707b  push edx 
0057707c  push 2 
0057707e  call dword ptr [0x5ea300] __vbaFreeObjList
00577084  add esp, 0xc 
00577087  lea ecx, [ebp - 0x74] 
0057708a  call dword ptr [0x5ea2d8] __vbaFreeVar
00577090  mov eax, dword ptr [esi] 
00577092  push esi 
00577093  call dword ptr [eax + 0x328] 
00577099  push eax 
0057709a  lea ecx, [ebp - 0x5c] 
0057709d  push ecx 
0057709e  call dword ptr [0x5ea358] __vbaObjSet
005770a4  mov dword ptr [ebp - 0xf4], eax 
005770aa  mov eax, dword ptr [0x5e136c] 
005770af  test eax, eax 
005770b1  jne 0x5770c3 
005770b3  push 0x5e136c 
005770b8  push 0x40c8e8 
005770bd  call dword ptr [0x5ea460] __vbaNew2
005770c3  mov ebx, dword ptr [0x5e136c] 
005770c9  xor edx, edx 
005770cb  mov dx, word ptr [0x5e0088] 
005770d2  push 0x40f458 
005770d7  mov dword ptr [ebp - 0xec], ebx 
005770dd  push edx 
005770de  call dword ptr [0x5ea2b8] __vbaStrI2
005770e4  mov edx, eax 
005770e6  lea ecx, [ebp - 0x4c] 
005770e9  call edi 
005770eb  push eax 
005770ec  call dword ptr [0x5ea318] __vbaStrCat
005770f2  mov edx, eax 
005770f4  lea ecx, [ebp - 0x50] 
005770f7  call edi 
005770f9  push eax 
005770fa  push 0x40f3bc 
005770ff  call dword ptr [0x5ea318] __vbaStrCat
00577105  mov dword ptr [ebp - 0x6c], eax 
00577108  lea eax, [ebp - 0x54] 
0057710b  push eax 
0057710c  lea ecx, [ebp - 0x34] 
0057710f  mov dword ptr [ebp - 0x74], 8 
00577116  mov ebx, dword ptr [ebx] 
00577118  push ecx 
00577119  call dword ptr [0x5ea450] __vbaI2Var
0057711f  mov ecx, dword ptr [ebp - 0x70] 
00577122  mov dword ptr [ebp - 0x1b4], ebx 
00577128  mov ebx, dword ptr [ebp - 0xec] 
0057712e  push eax 
0057712f  mov eax, dword ptr [ebp - 0x74] 
00577132  sub esp, 0x10 
00577135  mov edx, esp 
00577137  mov dword ptr [edx], eax 
00577139  mov eax, dword ptr [ebp - 0x6c] 
0057713c  mov dword ptr [edx + 4], ecx 
0057713f  mov ecx, dword ptr [ebp - 0x68] 
00577142  mov dword ptr [edx + 8], eax 
00577145  mov dword ptr [edx + 0xc], ecx 
00577148  mov edx, dword ptr [ebp - 0x1b4] 
0057714e  push ebx 
0057714f  call dword ptr [edx + 0x34] 
00577152  test eax, eax 
00577154  jge 0x577165 
00577156  push 0x34 
00577158  push 0x40c8d8 
0057715d  push ebx 
0057715e  push eax 
0057715f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00577165  mov eax, dword ptr [ebp - 0x54] 
00577168  mov ecx, dword ptr [ebp - 0xf4] 
0057716e  push eax 
0057716f  lea edx, [ebp - 0x58] 
00577172  mov dword ptr [ebp - 0x54], 0 
00577179  mov ebx, dword ptr [ecx] 
0057717b  push edx 
0057717c  call dword ptr [0x5ea358] __vbaObjSet
00577182  push eax 
00577183  mov dword ptr [ebp - 0x1b8], ebx 
00577189  mov ebx, dword ptr [ebp - 0xf4] 
0057718f  mov eax, dword ptr [ebp - 0x1b8] 
00577195  push ebx 
00577196  call dword ptr [eax + 0x5c] 
00577199  test eax, eax 
0057719b  jge 0x5771ac 
0057719d  push 0x5c 
0057719f  push 0x40c980 
005771a4  push ebx 
005771a5  push eax 
005771a6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005771ac  lea ecx, [ebp - 0x50] 
005771af  push ecx 
005771b0  lea edx, [ebp - 0x4c] 
005771b3  push edx 
005771b4  push 2 
005771b6  call dword ptr [0x5ea484] __vbaFreeStrList
005771bc  add esp, 0xc 
005771bf  lea eax, [ebp - 0x5c] 
005771c2  push eax 
005771c3  lea ecx, [ebp - 0x58] 
005771c6  push ecx 
005771c7  push 2 
005771c9  call dword ptr [0x5ea300] __vbaFreeObjList
005771cf  add esp, 0xc 
005771d2  lea ecx, [ebp - 0x74] 
005771d5  call dword ptr [0x5ea2d8] __vbaFreeVar
005771db  mov edx, dword ptr [esi] 
005771dd  push esi 
005771de  call dword ptr [edx + 0x320] 
005771e4  push eax 
005771e5  lea eax, [ebp - 0x5c] 
005771e8  push eax 
005771e9  call dword ptr [0x5ea358] __vbaObjSet
005771ef  mov dword ptr [ebp - 0xf4], eax 
005771f5  mov eax, dword ptr [0x5e136c] 
005771fa  test eax, eax 
005771fc  jne 0x57720e 
005771fe  push 0x5e136c 
00577203  push 0x40c8e8 
00577208  call dword ptr [0x5ea460] __vbaNew2
0057720e  mov ebx, dword ptr [0x5e136c] 
00577214  xor ecx, ecx 
00577216  mov cx, word ptr [0x5e0088] 
0057721d  push 0x40f458 
00577222  mov dword ptr [ebp - 0xec], ebx 
00577228  push ecx 
00577229  call dword ptr [0x5ea2b8] __vbaStrI2
0057722f  mov edx, eax 
00577231  lea ecx, [ebp - 0x4c] 
00577234  call edi 
00577236  push eax 
00577237  call dword ptr [0x5ea318] __vbaStrCat
0057723d  mov edx, eax 
0057723f  lea ecx, [ebp - 0x50] 
00577242  call edi 
00577244  push eax 
00577245  push 0x40f3bc 
0057724a  call dword ptr [0x5ea318] __vbaStrCat
00577250  mov dword ptr [ebp - 0x6c], eax 
00577253  lea edx, [ebp - 0x54] 
00577256  push edx 
00577257  lea eax, [ebp - 0x34] 
0057725a  mov dword ptr [ebp - 0x74], 8 
00577261  mov ebx, dword ptr [ebx] 
00577263  push eax 
00577264  call dword ptr [0x5ea450] __vbaI2Var
0057726a  mov edx, dword ptr [ebp - 0x74] 
0057726d  mov dword ptr [ebp - 0x1bc], ebx 
00577273  mov ebx, dword ptr [ebp - 0xec] 
00577279  push eax 
0057727a  mov eax, dword ptr [ebp - 0x70] 
0057727d  sub esp, 0x10 
00577280  mov ecx, esp 
00577282  mov dword ptr [ecx], edx 
00577284  mov edx, dword ptr [ebp - 0x6c] 
00577287  mov dword ptr [ecx + 4], eax 
0057728a  mov eax, dword ptr [ebp - 0x68] 
0057728d  mov dword ptr [ecx + 8], edx 
00577290  mov dword ptr [ecx + 0xc], eax 
00577293  mov ecx, dword ptr [ebp - 0x1bc] 
00577299  push ebx 
0057729a  call dword ptr [ecx + 0x34] 
0057729d  test eax, eax 
0057729f  jge 0x5772b0 
005772a1  push 0x34 
005772a3  push 0x40c8d8 
005772a8  push ebx 
005772a9  push eax 
005772aa  call dword ptr [0x5ea324] __vbaHresultCheckObj
005772b0  mov eax, dword ptr [ebp - 0x54] 
005772b3  mov edx, dword ptr [ebp - 0xf4] 
005772b9  push eax 
005772ba  lea eax, [ebp - 0x58] 
005772bd  mov dword ptr [ebp - 0x54], 0 
005772c4  mov ebx, dword ptr [edx] 
005772c6  push eax 
005772c7  call dword ptr [0x5ea358] __vbaObjSet
005772cd  mov dword ptr [ebp - 0x1c0], ebx 
005772d3  mov ebx, dword ptr [ebp - 0xf4] 
005772d9  mov ecx, dword ptr [ebp - 0x1c0] 
005772df  push eax 
005772e0  push ebx 
005772e1  call dword ptr [ecx + 0x5c] 
005772e4  test eax, eax 
005772e6  jge 0x5772f7 
005772e8  push 0x5c 
005772ea  push 0x40c980 
005772ef  push ebx 
005772f0  push eax 
005772f1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005772f7  lea edx, [ebp - 0x50] 
005772fa  push edx 
005772fb  lea eax, [ebp - 0x4c] 
005772fe  push eax 
005772ff  push 2 
00577301  call dword ptr [0x5ea484] __vbaFreeStrList
00577307  add esp, 0xc 
0057730a  lea ecx, [ebp - 0x5c] 
0057730d  push ecx 
0057730e  lea edx, [ebp - 0x58] 
00577311  push edx 
00577312  push 2 
00577314  call dword ptr [0x5ea300] __vbaFreeObjList
0057731a  add esp, 0xc 
0057731d  lea ecx, [ebp - 0x74] 
00577320  call dword ptr [0x5ea2d8] __vbaFreeVar
00577326  mov eax, dword ptr [esi] 
00577328  push esi 
00577329  call dword ptr [eax + 0x300] 
0057732f  push eax 
00577330  lea ecx, [ebp - 0x58] 
00577333  push ecx 
00577334  call dword ptr [0x5ea358] __vbaObjSet
0057733a  mov ebx, eax 
0057733c  mov edx, dword ptr [ebx] 
0057733e  lea eax, [ebp - 0x5c] 
00577341  push eax 
00577342  push 1 
00577344  push ebx 
00577345  call dword ptr [edx + 0x40] 
00577348  test eax, eax 
0057734a  jge 0x57735b 
0057734c  push 0x40 
0057734e  push 0x40dadc 
00577353  push ebx 
00577354  push eax 
00577355  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057735b  mov eax, dword ptr [0x5e136c] 
00577360  test eax, eax 
00577362  mov ecx, dword ptr [ebp - 0x5c] 
00577365  mov dword ptr [ebp - 0xfc], ecx 
0057736b  jne 0x57737d 
0057736d  push 0x5e136c 
00577372  push 0x40c8e8 
00577377  call dword ptr [0x5ea460] __vbaNew2
0057737d  mov ebx, dword ptr [0x5e136c] 
00577383  xor edx, edx 
00577385  mov dx, word ptr [0x5e0088] 
0057738c  push 0x40f458 
00577391  mov dword ptr [ebp - 0xec], ebx 
00577397  push edx 
00577398  call dword ptr [0x5ea2b8] __vbaStrI2
0057739e  mov edx, eax 
005773a0  lea ecx, [ebp - 0x4c] 
005773a3  call edi 
005773a5  push eax 
005773a6  call dword ptr [0x5ea318] __vbaStrCat
005773ac  mov edx, eax 
005773ae  lea ecx, [ebp - 0x50] 
005773b1  call edi 
005773b3  push eax 
005773b4  push 0x40f3e0 
005773b9  call dword ptr [0x5ea318] __vbaStrCat
005773bf  mov dword ptr [ebp - 0x6c], eax 
005773c2  lea eax, [ebp - 0x54] 
005773c5  push eax 
005773c6  lea ecx, [ebp - 0x34] 
005773c9  mov dword ptr [ebp - 0x74], 8 
005773d0  mov ebx, dword ptr [ebx] 
005773d2  push ecx 
005773d3  call dword ptr [0x5ea450] __vbaI2Var
005773d9  mov ecx, dword ptr [ebp - 0x70] 
005773dc  mov dword ptr [ebp - 0x1c4], ebx 
005773e2  mov ebx, dword ptr [ebp - 0xec] 
005773e8  push eax 
005773e9  mov eax, dword ptr [ebp - 0x74] 
005773ec  sub esp, 0x10 
005773ef  mov edx, esp 
005773f1  mov dword ptr [edx], eax 
005773f3  mov eax, dword ptr [ebp - 0x6c] 
005773f6  mov dword ptr [edx + 4], ecx 
005773f9  mov ecx, dword ptr [ebp - 0x68] 
005773fc  mov dword ptr [edx + 8], eax 
005773ff  mov dword ptr [edx + 0xc], ecx 
00577402  mov edx, dword ptr [ebp - 0x1c4] 
00577408  push ebx 
00577409  call dword ptr [edx + 0x34] 
0057740c  test eax, eax 
0057740e  jge 0x57741f 
00577410  push 0x34 
00577412  push 0x40c8d8 
00577417  push ebx 
00577418  push eax 
00577419  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057741f  mov eax, dword ptr [ebp - 0x54] 
00577422  mov ecx, dword ptr [ebp - 0xfc] 
00577428  push eax 
00577429  lea edx, [ebp - 0x60] 
0057742c  mov dword ptr [ebp - 0x54], 0 
00577433  mov ebx, dword ptr [ecx] 
00577435  push edx 
00577436  call dword ptr [0x5ea358] __vbaObjSet
0057743c  push eax 
0057743d  mov dword ptr [ebp - 0x1c8], ebx 
00577443  mov ebx, dword ptr [ebp - 0xfc] 
00577449  mov eax, dword ptr [ebp - 0x1c8] 
0057744f  push ebx 
00577450  call dword ptr [eax + 0x5c] 
00577453  test eax, eax 
00577455  jge 0x577466 
00577457  push 0x5c 
00577459  push 0x40c980 
0057745e  push ebx 
0057745f  push eax 
00577460  call dword ptr [0x5ea324] __vbaHresultCheckObj
00577466  lea ecx, [ebp - 0x50] 
00577469  push ecx 
0057746a  lea edx, [ebp - 0x4c] 
0057746d  push edx 
0057746e  push 2 
00577470  call dword ptr [0x5ea484] __vbaFreeStrList
00577476  add esp, 0xc 
00577479  lea eax, [ebp - 0x5c] 
0057747c  push eax 
0057747d  lea ecx, [ebp - 0x60] 
00577480  push ecx 
00577481  lea edx, [ebp - 0x58] 
00577484  push edx 
00577485  push 3 
00577487  call dword ptr [0x5ea300] __vbaFreeObjList
0057748d  add esp, 0x10 
00577490  lea ecx, [ebp - 0x74] 
00577493  call dword ptr [0x5ea2d8] __vbaFreeVar
00577499  mov eax, dword ptr [esi] 
0057749b  push esi 
0057749c  call dword ptr [eax + 0x300] 
005774a2  push eax 
005774a3  lea ecx, [ebp - 0x58] 
005774a6  push ecx 
005774a7  call dword ptr [0x5ea358] __vbaObjSet
005774ad  mov ebx, eax 
005774af  mov edx, dword ptr [ebx] 
005774b1  lea eax, [ebp - 0x5c] 
005774b4  push eax 
005774b5  push 0 
005774b7  push ebx 
005774b8  call dword ptr [edx + 0x40] 
005774bb  test eax, eax 
005774bd  jge 0x5774ce 
005774bf  push 0x40 
005774c1  push 0x40dadc 
005774c6  push ebx 
005774c7  push eax 
005774c8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005774ce  mov eax, dword ptr [0x5e136c] 
005774d3  test eax, eax 
005774d5  mov ecx, dword ptr [ebp - 0x5c] 
005774d8  mov dword ptr [ebp - 0xfc], ecx 
005774de  jne 0x5774f0 
005774e0  push 0x5e136c 
005774e5  push 0x40c8e8 
005774ea  call dword ptr [0x5ea460] __vbaNew2
005774f0  mov ebx, dword ptr [0x5e136c] 
005774f6  xor edx, edx 
005774f8  mov dx, word ptr [0x5e0088] 
005774ff  push 0x40f458 
00577504  mov dword ptr [ebp - 0xec], ebx 
0057750a  push edx 
0057750b  call dword ptr [0x5ea2b8] __vbaStrI2
00577511  mov edx, eax 
00577513  lea ecx, [ebp - 0x4c] 
00577516  call edi 
00577518  push eax 
00577519  call dword ptr [0x5ea318] __vbaStrCat
0057751f  mov edx, eax 
00577521  lea ecx, [ebp - 0x50] 
00577524  call edi 
00577526  push eax 
00577527  push 0x40f3bc 
0057752c  call dword ptr [0x5ea318] __vbaStrCat
00577532  mov dword ptr [ebp - 0x6c], eax 
00577535  lea eax, [ebp - 0x54] 
00577538  push eax 
00577539  lea ecx, [ebp - 0x34] 
0057753c  mov dword ptr [ebp - 0x74], 8 
00577543  mov ebx, dword ptr [ebx] 
00577545  push ecx 
00577546  call dword ptr [0x5ea450] __vbaI2Var
0057754c  mov ecx, dword ptr [ebp - 0x70] 
0057754f  mov dword ptr [ebp - 0x1cc], ebx 
00577555  mov ebx, dword ptr [ebp - 0xec] 
0057755b  push eax 
0057755c  mov eax, dword ptr [ebp - 0x74] 
0057755f  sub esp, 0x10 
00577562  mov edx, esp 
00577564  mov dword ptr [edx], eax 
00577566  mov eax, dword ptr [ebp - 0x6c] 
00577569  mov dword ptr [edx + 4], ecx 
0057756c  mov ecx, dword ptr [ebp - 0x68] 
0057756f  mov dword ptr [edx + 8], eax 
00577572  mov dword ptr [edx + 0xc], ecx 
00577575  mov edx, dword ptr [ebp - 0x1cc] 
0057757b  push ebx 
0057757c  call dword ptr [edx + 0x34] 
0057757f  test eax, eax 
00577581  jge 0x577592 
00577583  push 0x34 
00577585  push 0x40c8d8 
0057758a  push ebx 
0057758b  push eax 
0057758c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00577592  mov eax, dword ptr [ebp - 0x54] 
00577595  mov ecx, dword ptr [ebp - 0xfc] 
0057759b  push eax 
0057759c  lea edx, [ebp - 0x60] 
0057759f  mov dword ptr [ebp - 0x54], 0 
005775a6  mov ebx, dword ptr [ecx] 
005775a8  push edx 
005775a9  call dword ptr [0x5ea358] __vbaObjSet
005775af  push eax 
005775b0  mov dword ptr [ebp - 0x1d0], ebx 
005775b6  mov ebx, dword ptr [ebp - 0xfc] 
005775bc  mov eax, dword ptr [ebp - 0x1d0] 
005775c2  push ebx 
005775c3  call dword ptr [eax + 0x5c] 
005775c6  test eax, eax 
005775c8  jge 0x5775d9 
005775ca  push 0x5c 
005775cc  push 0x40c980 
005775d1  push ebx 
005775d2  push eax 
005775d3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005775d9  lea ecx, [ebp - 0x50] 
005775dc  push ecx 
005775dd  lea edx, [ebp - 0x4c] 
005775e0  push edx 
005775e1  push 2 
005775e3  call dword ptr [0x5ea484] __vbaFreeStrList
005775e9  add esp, 0xc 
005775ec  lea eax, [ebp - 0x5c] 
005775ef  push eax 
005775f0  lea ecx, [ebp - 0x60] 
005775f3  push ecx 
005775f4  lea edx, [ebp - 0x58] 
005775f7  push edx 
005775f8  push 3 
005775fa  call dword ptr [0x5ea300] __vbaFreeObjList
00577600  add esp, 0x10 
00577603  lea ecx, [ebp - 0x74] 
00577606  call dword ptr [0x5ea2d8] __vbaFreeVar
0057760c  mov eax, dword ptr [esi] 
0057760e  push esi 
0057760f  call dword ptr [eax + 0x304] 
00577615  push eax 
00577616  lea ecx, [ebp - 0x58] 
00577619  push ecx 
0057761a  call dword ptr [0x5ea358] __vbaObjSet
00577620  mov ebx, eax 
00577622  mov edx, dword ptr [ebx] 
00577624  lea eax, [ebp - 0x5c] 
00577627  push eax 
00577628  push 1 
0057762a  push ebx 
0057762b  call dword ptr [edx + 0x40] 
0057762e  test eax, eax 
00577630  jge 0x577641 
00577632  push 0x40 
00577634  push 0x40dadc 
00577639  push ebx 
0057763a  push eax 
0057763b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00577641  mov eax, dword ptr [0x5e136c] 
00577646  test eax, eax 
00577648  mov ecx, dword ptr [ebp - 0x5c] 
0057764b  mov dword ptr [ebp - 0xfc], ecx 
00577651  jne 0x577663 
00577653  push 0x5e136c 
00577658  push 0x40c8e8 
0057765d  call dword ptr [0x5ea460] __vbaNew2
00577663  mov ebx, dword ptr [0x5e136c] 
00577669  xor edx, edx 
0057766b  mov dx, word ptr [0x5e0088] 
00577672  push 0x40c93c 
00577677  mov dword ptr [ebp - 0xec], ebx 
0057767d  push edx 
0057767e  call dword ptr [0x5ea2b8] __vbaStrI2
00577684  mov edx, eax 
00577686  lea ecx, [ebp - 0x4c] 
00577689  call edi 
0057768b  push eax 
0057768c  call dword ptr [0x5ea318] __vbaStrCat
00577692  mov edx, eax 
00577694  lea ecx, [ebp - 0x50] 
00577697  call edi 
00577699  push eax 
0057769a  push 0x40f468 
0057769f  call dword ptr [0x5ea318] __vbaStrCat
005776a5  mov dword ptr [ebp - 0x6c], eax 
005776a8  lea eax, [ebp - 0x54] 
005776ab  push eax 
005776ac  lea ecx, [ebp - 0x34] 
005776af  mov dword ptr [ebp - 0x74], 8 
005776b6  mov ebx, dword ptr [ebx] 
005776b8  push ecx 
005776b9  call dword ptr [0x5ea450] __vbaI2Var
005776bf  mov ecx, dword ptr [ebp - 0x70] 
005776c2  mov dword ptr [ebp - 0x1d4], ebx 
005776c8  mov ebx, dword ptr [ebp - 0xec] 
005776ce  push eax 
005776cf  mov eax, dword ptr [ebp - 0x74] 
005776d2  sub esp, 0x10 
005776d5  mov edx, esp 
005776d7  mov dword ptr [edx], eax 
005776d9  mov eax, dword ptr [ebp - 0x6c] 
005776dc  mov dword ptr [edx + 4], ecx 
005776df  mov ecx, dword ptr [ebp - 0x68] 
005776e2  mov dword ptr [edx + 8], eax 
005776e5  mov dword ptr [edx + 0xc], ecx 
005776e8  mov edx, dword ptr [ebp - 0x1d4] 
005776ee  push ebx 
005776ef  call dword ptr [edx + 0x34] 
005776f2  test eax, eax 
005776f4  jge 0x577705 
005776f6  push 0x34 
005776f8  push 0x40c8d8 
005776fd  push ebx 
005776fe  push eax 
005776ff  call dword ptr [0x5ea324] __vbaHresultCheckObj
00577705  mov eax, dword ptr [ebp - 0x54] 
00577708  mov ecx, dword ptr [ebp - 0xfc] 
0057770e  push eax 
0057770f  lea edx, [ebp - 0x60] 
00577712  mov dword ptr [ebp - 0x54], 0 
00577719  mov ebx, dword ptr [ecx] 
0057771b  push edx 
0057771c  call dword ptr [0x5ea358] __vbaObjSet
00577722  push eax 
00577723  mov dword ptr [ebp - 0x1d8], ebx 
00577729  mov ebx, dword ptr [ebp - 0xfc] 
0057772f  mov eax, dword ptr [ebp - 0x1d8] 
00577735  push ebx 
00577736  call dword ptr [eax + 0x5c] 
00577739  test eax, eax 
0057773b  jge 0x57774c 
0057773d  push 0x5c 
0057773f  push 0x40c980 
00577744  push ebx 
00577745  push eax 
00577746  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057774c  lea ecx, [ebp - 0x50] 
0057774f  push ecx 
00577750  lea edx, [ebp - 0x4c] 
00577753  push edx 
00577754  push 2 
00577756  call dword ptr [0x5ea484] __vbaFreeStrList
0057775c  add esp, 0xc 
0057775f  lea eax, [ebp - 0x5c] 
00577762  push eax 
00577763  lea ecx, [ebp - 0x60] 
00577766  push ecx 
00577767  lea edx, [ebp - 0x58] 
0057776a  push edx 
0057776b  push 3 
0057776d  call dword ptr [0x5ea300] __vbaFreeObjList
00577773  add esp, 0x10 
00577776  lea ecx, [ebp - 0x74] 
00577779  call dword ptr [0x5ea2d8] __vbaFreeVar
0057777f  mov eax, dword ptr [esi] 
00577781  push esi 
00577782  call dword ptr [eax + 0x304] 
00577788  push eax 
00577789  lea ecx, [ebp - 0x58] 
0057778c  push ecx 
0057778d  call dword ptr [0x5ea358] __vbaObjSet
00577793  mov ebx, eax 
00577795  mov edx, dword ptr [ebx] 
00577797  lea eax, [ebp - 0x5c] 
0057779a  push eax 
0057779b  push 0 
0057779d  push ebx 
0057779e  call dword ptr [edx + 0x40] 
005777a1  test eax, eax 
005777a3  jge 0x5777b4 
005777a5  push 0x40 
005777a7  push 0x40dadc 
005777ac  push ebx 
005777ad  push eax 
005777ae  call dword ptr [0x5ea324] __vbaHresultCheckObj
005777b4  mov eax, dword ptr [0x5e136c] 
005777b9  test eax, eax 
005777bb  mov ecx, dword ptr [ebp - 0x5c] 
005777be  mov dword ptr [ebp - 0xfc], ecx 
005777c4  jne 0x5777d6 
005777c6  push 0x5e136c 
005777cb  push 0x40c8e8 
005777d0  call dword ptr [0x5ea460] __vbaNew2
005777d6  mov ebx, dword ptr [0x5e136c] 
005777dc  xor edx, edx 
005777de  mov dx, word ptr [0x5e0088] 
005777e5  push 0x40c93c 
005777ea  mov dword ptr [ebp - 0xec], ebx 
005777f0  push edx 
005777f1  call dword ptr [0x5ea2b8] __vbaStrI2
005777f7  mov edx, eax 
005777f9  lea ecx, [ebp - 0x4c] 
005777fc  call edi 
005777fe  push eax 
005777ff  call dword ptr [0x5ea318] __vbaStrCat
00577805  mov edx, eax 
00577807  lea ecx, [ebp - 0x50] 
0057780a  call edi 
0057780c  push eax 
0057780d  push 0x40f490 
00577812  call dword ptr [0x5ea318] __vbaStrCat
00577818  mov dword ptr [ebp - 0x6c], eax 
0057781b  lea eax, [ebp - 0x54] 
0057781e  push eax 
0057781f  lea ecx, [ebp - 0x34] 
00577822  mov dword ptr [ebp - 0x74], 8 
00577829  mov ebx, dword ptr [ebx] 
0057782b  push ecx 
0057782c  call dword ptr [0x5ea450] __vbaI2Var
00577832  mov ecx, dword ptr [ebp - 0x70] 
00577835  mov dword ptr [ebp - 0x1dc], ebx 
0057783b  mov ebx, dword ptr [ebp - 0xec] 
00577841  push eax 
00577842  mov eax, dword ptr [ebp - 0x74] 
00577845  sub esp, 0x10 
00577848  mov edx, esp 
0057784a  mov dword ptr [edx], eax 
0057784c  mov eax, dword ptr [ebp - 0x6c] 
0057784f  mov dword ptr [edx + 4], ecx 
00577852  mov ecx, dword ptr [ebp - 0x68] 
00577855  mov dword ptr [edx + 8], eax 
00577858  mov dword ptr [edx + 0xc], ecx 
0057785b  mov edx, dword ptr [ebp - 0x1dc] 
00577861  push ebx 
00577862  call dword ptr [edx + 0x34] 
00577865  test eax, eax 
00577867  jge 0x577878 
00577869  push 0x34 
0057786b  push 0x40c8d8 
00577870  push ebx 
00577871  push eax 
00577872  call dword ptr [0x5ea324] __vbaHresultCheckObj
00577878  mov eax, dword ptr [ebp - 0x54] 
0057787b  mov ecx, dword ptr [ebp - 0xfc] 
00577881  push eax 
00577882  lea edx, [ebp - 0x60] 
00577885  mov dword ptr [ebp - 0x54], 0 
0057788c  mov ebx, dword ptr [ecx] 
0057788e  push edx 
0057788f  call dword ptr [0x5ea358] __vbaObjSet
00577895  push eax 
00577896  mov dword ptr [ebp - 0x1e0], ebx 
0057789c  mov ebx, dword ptr [ebp - 0xfc] 
005778a2  mov eax, dword ptr [ebp - 0x1e0] 
005778a8  push ebx 
005778a9  call dword ptr [eax + 0x5c] 
005778ac  test eax, eax 
005778ae  jge 0x5778bf 
005778b0  push 0x5c 
005778b2  push 0x40c980 
005778b7  push ebx 
005778b8  push eax 
005778b9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005778bf  lea ecx, [ebp - 0x50] 
005778c2  push ecx 
005778c3  lea edx, [ebp - 0x4c] 
005778c6  push edx 
005778c7  push 2 
005778c9  call dword ptr [0x5ea484] __vbaFreeStrList
005778cf  add esp, 0xc 
005778d2  lea eax, [ebp - 0x5c] 
005778d5  push eax 
005778d6  lea ecx, [ebp - 0x60] 
005778d9  push ecx 
005778da  lea edx, [ebp - 0x58] 
005778dd  push edx 
005778de  push 3 
005778e0  call dword ptr [0x5ea300] __vbaFreeObjList
005778e6  add esp, 0x10 
005778e9  lea ecx, [ebp - 0x74] 
005778ec  call dword ptr [0x5ea2d8] __vbaFreeVar
005778f2  mov eax, dword ptr [esi] 
005778f4  push esi 
005778f5  call dword ptr [eax + 0x31c] 
005778fb  push eax 
005778fc  lea ecx, [ebp - 0x5c] 
005778ff  push ecx 
00577900  call dword ptr [0x5ea358] __vbaObjSet
00577906  mov ebx, eax 
00577908  mov eax, dword ptr [0x5e136c] 
0057790d  test eax, eax 
0057790f  jne 0x577921 
00577911  push 0x5e136c 
00577916  push 0x40c8e8 
0057791b  call dword ptr [0x5ea460] __vbaNew2
00577921  mov esi, dword ptr [0x5e136c] 
00577927  xor edx, edx 
00577929  mov dx, word ptr [0x5e0088] 
00577930  push 0x40f4b4 
00577935  push edx 
00577936  call dword ptr [0x5ea2b8] __vbaStrI2
0057793c  mov edx, eax 
0057793e  lea ecx, [ebp - 0x4c] 
00577941  call edi 
00577943  push eax 
00577944  call dword ptr [0x5ea318] __vbaStrCat
0057794a  mov dword ptr [ebp - 0x6c], eax 
0057794d  lea eax, [ebp - 0x54] 
00577950  push eax 
00577951  lea ecx, [ebp - 0x34] 
00577954  mov dword ptr [ebp - 0x74], 8 
0057795b  mov edi, dword ptr [esi] 
0057795d  push ecx 
0057795e  call dword ptr [0x5ea450] __vbaI2Var
00577964  mov ecx, dword ptr [ebp - 0x70] 
00577967  push eax 
00577968  mov eax, dword ptr [ebp - 0x74] 
0057796b  sub esp, 0x10 
0057796e  mov edx, esp 
00577970  mov dword ptr [edx], eax 
00577972  mov eax, dword ptr [ebp - 0x6c] 
00577975  mov dword ptr [edx + 4], ecx 
00577978  mov ecx, dword ptr [ebp - 0x68] 
0057797b  mov dword ptr [edx + 8], eax 
0057797e  push esi 
0057797f  mov dword ptr [edx + 0xc], ecx 
00577982  call dword ptr [edi + 0x34] 
00577985  test eax, eax 
00577987  jge 0x577998 
00577989  push 0x34 
0057798b  push 0x40c8d8 
00577990  push esi 
00577991  push eax 
00577992  call dword ptr [0x5ea324] __vbaHresultCheckObj
00577998  mov eax, dword ptr [ebp - 0x54] 
0057799b  push eax 
0057799c  lea edx, [ebp - 0x58] 
0057799f  mov dword ptr [ebp - 0x54], 0 
005779a6  mov esi, dword ptr [ebx] 
005779a8  push edx 
005779a9  call dword ptr [0x5ea358] __vbaObjSet
005779af  push eax 
005779b0  push ebx 
005779b1  call dword ptr [esi + 0x5c] 
005779b4  test eax, eax 
005779b6  jge 0x5779c7 
005779b8  push 0x5c 
005779ba  push 0x40c980 
005779bf  push ebx 
005779c0  push eax 
005779c1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005779c7  lea ecx, [ebp - 0x4c] 
005779ca  call dword ptr [0x5ea510] __vbaFreeStr
005779d0  lea eax, [ebp - 0x5c] 
005779d3  push eax 
005779d4  lea ecx, [ebp - 0x58] 
005779d7  push ecx 
005779d8  push 2 
005779da  call dword ptr [0x5ea300] __vbaFreeObjList
005779e0  add esp, 0xc 
005779e3  lea ecx, [ebp - 0x74] 
005779e6  call dword ptr [0x5ea2d8] __vbaFreeVar
005779ec  xor ebx, ebx 
005779ee  mov dword ptr [ebp - 4], ebx 
005779f1  wait  
005779f2  push 0x577a68 
005779f7  jmp 0x577a57 
005779f9  lea edx, [ebp - 0x50] 
005779fc  push edx 
005779fd  lea eax, [ebp - 0x4c] 
00577a00  push eax 
00577a01  push 2 
00577a03  call dword ptr [0x5ea484] __vbaFreeStrList
00577a09  add esp, 0xc 
00577a0c  lea ecx, [ebp - 0x64] 
00577a0f  push ecx 
00577a10  lea edx, [ebp - 0x60] 
00577a13  push edx 
00577a14  lea eax, [ebp - 0x5c] 
00577a17  push eax 
00577a18  lea ecx, [ebp - 0x58] 
00577a1b  push ecx 
00577a1c  lea edx, [ebp - 0x54] 
00577a1f  push edx 
00577a20  push 5 
00577a22  call dword ptr [0x5ea300] __vbaFreeObjList
00577a28  add esp, 0x18 
00577a2b  lea eax, [ebp - 0xb4] 
00577a31  push eax 
00577a32  lea ecx, [ebp - 0xa4] 
00577a38  push ecx 
00577a39  lea edx, [ebp - 0x94] 
00577a3f  push edx 
00577a40  lea eax, [ebp - 0x84] 
00577a46  push eax 
00577a47  lea ecx, [ebp - 0x74] 
00577a4a  push ecx 
00577a4b  push 5 
00577a4d  call dword ptr [0x5ea2f0] __vbaFreeVarList
00577a53  add esp, 0x18 
00577a56  ret  
00577a57  mov esi, dword ptr [0x5ea2d8] 
00577a5d  lea ecx, [ebp - 0x34] 
00577a60  call esi 
00577a62  lea ecx, [ebp - 0x48] 
00577a65  jmp esi 
00577a67  ret  
00577a68  mov eax, dword ptr [ebp + 8] 
00577a6b  mov edx, dword ptr [eax] 
00577a6d  push eax 
00577a6e  call dword ptr [edx + 8] 
00577a71  mov ecx, dword ptr [ebp - 0x14] 
00577a74  mov eax, dword ptr [ebp - 4] 
00577a77  pop edi 
00577a78  pop esi 
00577a79  mov dword ptr fs:[0], ecx 
00577a80  pop ebx 
00577a81  mov esp, ebp 
00577a83  pop ebp 
00577a84  ret 4 
00577a87  jmp 0x40237c 
00577a8c  call dword ptr [0x5ea458] __vbaErrorOverflow
00577a92  nop  
00577a93  nop  
00577a94  nop  
00577a95  nop  
00577a96  nop  
00577a97  nop  
00577a98  nop  
00577a99  nop  
00577a9a  nop  
00577a9b  nop  
00577a9c  nop  
00577a9d  nop  
00577a9e  nop  
00577a9f  nop  
