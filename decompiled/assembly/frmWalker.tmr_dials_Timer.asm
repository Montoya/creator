005a6150  push ebp 
005a6151  mov ebp, esp 
005a6153  sub esp, 0xc 
005a6156  push 0x402376 
005a615b  mov eax, dword ptr fs:[0] 
005a6161  push eax 
005a6162  mov dword ptr fs:[0], esp 
005a6169  sub esp, 0xec 
005a616f  push ebx 
005a6170  push esi 
005a6171  mov esi, dword ptr [ebp + 8] 
005a6174  push edi 
005a6175  mov eax, esi 
005a6177  and esi, 0xfffffffe 
005a617a  mov ecx, dword ptr [esi] 
005a617c  mov dword ptr [ebp - 0xc], esp 
005a617f  and eax, 1 
005a6182  mov dword ptr [ebp - 8], 0x401cc8 
005a6189  push esi 
005a618a  mov dword ptr [ebp - 4], eax 
005a618d  mov dword ptr [ebp + 8], esi 
005a6190  call dword ptr [ecx + 4] 
005a6193  mov eax, dword ptr [0x5e05d8] 
005a6198  xor edi, edi 
005a619a  cmp eax, edi 
005a619c  mov dword ptr [ebp - 0x24], edi 
005a619f  mov dword ptr [ebp - 0x34], edi 
005a61a2  mov dword ptr [ebp - 0x44], edi 
005a61a5  mov dword ptr [ebp - 0x54], edi 
005a61a8  mov dword ptr [ebp - 0x58], edi 
005a61ab  mov dword ptr [ebp - 0x5c], edi 
005a61ae  mov dword ptr [ebp - 0x60], edi 
005a61b1  mov dword ptr [ebp - 0x64], edi 
005a61b4  mov dword ptr [ebp - 0x68], edi 
005a61b7  mov dword ptr [ebp - 0x78], edi 
005a61ba  mov dword ptr [ebp - 0x88], edi 
005a61c0  mov dword ptr [ebp - 0x98], edi 
005a61c6  mov dword ptr [ebp - 0xa8], edi 
005a61cc  mov dword ptr [ebp - 0xb8], edi 
005a61d2  mov dword ptr [ebp - 0xbc], edi 
005a61d8  jne 0x5a61ef 
005a61da  push 0x5e05d8 
005a61df  push 0x403f60 
005a61e4  call dword ptr [0x5ea460] __vbaNew2
005a61ea  mov eax, dword ptr [0x5e05d8] 
005a61ef  mov edx, dword ptr [eax] 
005a61f1  push eax 
005a61f2  call dword ptr [edx + 0x304] 
005a61f8  push eax 
005a61f9  lea eax, [ebp - 0x5c] 
005a61fc  push eax 
005a61fd  call dword ptr [0x5ea358] __vbaObjSet
005a6203  lea edx, [ebp - 0x58] 
005a6206  mov ebx, eax 
005a6208  mov ecx, dword ptr [ebx] 
005a620a  push edx 
005a620b  push ebx 
005a620c  call dword ptr [ecx + 0x1b8] 
005a6212  cmp eax, edi 
005a6214  jge 0x5a6228 
005a6216  push 0x1b8 
005a621b  push 0x40d8e0 
005a6220  push ebx 
005a6221  push eax 
005a6222  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a6228  mov eax, dword ptr [ebp - 0x58] 
005a622b  push eax 
005a622c  push 0x411004 
005a6231  call dword ptr [0x5ea3bc] __vbaStrCmp
005a6237  mov ebx, eax 
005a6239  neg ebx 
005a623b  sbb ebx, ebx 
005a623d  neg ebx 
005a623f  lea ecx, [ebp - 0x58] 
005a6242  neg ebx 
005a6244  call dword ptr [0x5ea510] __vbaFreeStr
005a624a  lea ecx, [ebp - 0x5c] 
005a624d  call dword ptr [0x5ea514] __vbaFreeObj
005a6253  cmp bx, di 
005a6256  je 0x5a6291 
005a6258  mov ecx, dword ptr [esi] 
005a625a  push esi 
005a625b  call dword ptr [ecx + 0x308] 
005a6261  push eax 
005a6262  lea edx, [ebp - 0x5c] 
005a6265  push edx 
005a6266  call dword ptr [0x5ea358] __vbaObjSet
005a626c  mov ebx, eax 
005a626e  mov eax, dword ptr [ebx] 
005a6270  push edi 
005a6271  push ebx 
005a6272  call dword ptr [eax + 0x5c] 
005a6275  cmp eax, edi 
005a6277  jge 0x5a6288 
005a6279  push 0x5c 
005a627b  push 0x40e0fc 
005a6280  push ebx 
005a6281  push eax 
005a6282  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a6288  lea ecx, [ebp - 0x5c] 
005a628b  call dword ptr [0x5ea514] __vbaFreeObj
005a6291  mov ecx, dword ptr [esi + 0x64] 
005a6294  add ecx, 0x10 
005a6297  push ecx 
005a6298  lea edx, [ebp - 0xa8] 
005a629e  push edx 
005a629f  lea eax, [ebp - 0x78] 
005a62a2  push eax 
005a62a3  mov dword ptr [ebp - 0xa0], 0x9999999a 
005a62ad  mov dword ptr [ebp - 0x9c], 0x3fc99999 
005a62b7  mov dword ptr [ebp - 0xa8], 5 
005a62c1  call dword ptr [0x5ea4b0] __vbaVarAdd
005a62c7  mov ecx, dword ptr [esi + 0x64] 
005a62ca  mov ebx, dword ptr [0x5ea2cc] 
005a62d0  mov edx, eax 
005a62d2  add ecx, 0x10 
005a62d5  call ebx 
005a62d7  lea ecx, [ebp - 0x78] 
005a62da  call dword ptr [0x5ea2d8] __vbaFreeVar
005a62e0  mov ecx, dword ptr [esi + 0x64] 
005a62e3  add ecx, 0x10 
005a62e6  push ecx 
005a62e7  lea edx, [ebp - 0xa8] 
005a62ed  push edx 
005a62ee  mov dword ptr [ebp - 0xa0], 0x168 
005a62f8  mov dword ptr [ebp - 0xa8], 0x8002 
005a6302  call dword ptr [0x5ea2ac] __vbaVarTstGt
005a6308  test ax, ax 
005a630b  je 0x5a632b 
005a630d  mov ecx, dword ptr [esi + 0x64] 
005a6310  lea edx, [ebp - 0xa8] 
005a6316  add ecx, 0x10 
005a6319  mov dword ptr [ebp - 0xa0], edi 
005a631f  mov dword ptr [ebp - 0xa8], 2 
005a6329  call ebx 
005a632b  lea ecx, [esi + 0xc0] 
005a6331  lea edx, [ebp - 0xa8] 
005a6337  mov dword ptr [ebp - 0xa0], 0x32 
005a6341  mov dword ptr [ebp - 0xa8], 2 
005a634b  call ebx 
005a634d  cmp dword ptr [0x5e0588], edi 
005a6353  jne 0x5a6365 
005a6355  push 0x5e0588 
005a635a  push 0x4090f8 
005a635f  call dword ptr [0x5ea460] __vbaNew2
005a6365  mov edi, dword ptr [0x5e0588] 
005a636b  mov eax, dword ptr [edi] 
005a636d  lea ecx, [ebp - 0x78] 
005a6370  push ecx 
005a6371  push edi 
005a6372  call dword ptr [eax + 0x754] 
005a6378  test eax, eax 
005a637a  jge 0x5a638e 
005a637c  push 0x754 
005a6381  push 0x40cc9c 
005a6386  push edi 
005a6387  push eax 
005a6388  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a638e  lea edx, [ebp - 0x78] 
005a6391  push edx 
005a6392  call dword ptr [0x5ea2e8] __vbaStrVarMove
005a6398  mov dword ptr [ebp - 0x80], eax 
005a639b  mov eax, 8 
005a63a0  mov dword ptr [ebp - 0x88], eax 
005a63a6  mov dword ptr [ebp - 0xa8], eax 
005a63ac  mov eax, dword ptr [0x5e0588] 
005a63b1  test eax, eax 
005a63b3  mov dword ptr [ebp - 0xa0], 0x411520 
005a63bd  jne 0x5a63d4 
005a63bf  push 0x5e0588 
005a63c4  push 0x4090f8 
005a63c9  call dword ptr [0x5ea460] __vbaNew2
005a63cf  mov eax, dword ptr [0x5e0588] 
005a63d4  mov edx, dword ptr [ebp - 0x88] 
005a63da  sub esp, 0x10 
005a63dd  mov ecx, esp 
005a63df  mov dword ptr [ecx], edx 
005a63e1  mov edx, dword ptr [ebp - 0x84] 
005a63e7  mov dword ptr [ecx + 4], edx 
005a63ea  mov edx, dword ptr [ebp - 0x80] 
005a63ed  mov dword ptr [ecx + 8], edx 
005a63f0  mov edx, dword ptr [ebp - 0x7c] 
005a63f3  mov dword ptr [ecx + 0xc], edx 
005a63f6  mov edx, dword ptr [ebp - 0xa8] 
005a63fc  sub esp, 0x10 
005a63ff  mov ecx, esp 
005a6401  mov dword ptr [ecx], edx 
005a6403  mov edx, dword ptr [ebp - 0xa4] 
005a6409  mov dword ptr [ecx + 4], edx 
005a640c  mov edx, dword ptr [ebp - 0xa0] 
005a6412  mov dword ptr [ecx + 8], edx 
005a6415  mov edx, dword ptr [ebp - 0x9c] 
005a641b  push 2 
005a641d  push 0x1e 
005a641f  mov dword ptr [ecx + 0xc], edx 
005a6422  mov ecx, dword ptr [eax] 
005a6424  push eax 
005a6425  call dword ptr [ecx + 0x34c] 
005a642b  push eax 
005a642c  lea edx, [ebp - 0x5c] 
005a642f  push edx 
005a6430  call dword ptr [0x5ea358] __vbaObjSet
005a6436  push eax 
005a6437  lea eax, [ebp - 0x98] 
005a643d  push eax 
005a643e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a6444  add esp, 0x30 
005a6447  push eax 
005a6448  call dword ptr [0x5ea3e0] __vbaR4Var
005a644e  fstp dword ptr [ebp - 0xb0] 
005a6454  lea edi, [esi + 0xb0] 
005a645a  lea edx, [ebp - 0xb8] 
005a6460  mov ecx, edi 
005a6462  mov dword ptr [ebp - 0xb8], 4 
005a646c  call ebx 
005a646e  lea ecx, [ebp - 0x5c] 
005a6471  call dword ptr [0x5ea514] __vbaFreeObj
005a6477  lea ecx, [ebp - 0x98] 
005a647d  push ecx 
005a647e  lea edx, [ebp - 0x88] 
005a6484  push edx 
005a6485  lea eax, [ebp - 0x78] 
005a6488  push eax 
005a6489  push 3 
005a648b  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a6491  add esp, 0x10 
005a6494  push edi 
005a6495  lea eax, [esi + 0xc0] 
005a649b  push eax 
005a649c  lea ecx, [ebp - 0x78] 
005a649f  push ecx 
005a64a0  mov dword ptr [ebp - 0xa0], 0xe5604189 
005a64aa  mov dword ptr [ebp - 0x9c], 0x400922d0 
005a64b4  mov dword ptr [ebp - 0xa8], 5 
005a64be  call dword ptr [0x5ea434] __vbaVarDiv
005a64c4  push eax 
005a64c5  lea edx, [ebp - 0xa8] 
005a64cb  push edx 
005a64cc  lea eax, [ebp - 0x88] 
005a64d2  push eax 
005a64d3  call dword ptr [0x5ea414] __vbaVarMul
005a64d9  push eax 
005a64da  lea ecx, [ebp - 0x98] 
005a64e0  push ecx 
005a64e1  call dword ptr [0x5ea3b0] __vbaVarAbs
005a64e7  mov edx, eax 
005a64e9  mov ecx, edi 
005a64eb  call ebx 
005a64ed  push edi 
005a64ee  call dword ptr [0x5ea48c] __vbaR8Var
005a64f4  sub esp, 8 
005a64f7  fstp qword ptr [esp] 
005a64fa  call dword ptr [0x5ea2b4] rtcCos
005a6500  fstp qword ptr [ebp - 0xc4] 
005a6506  mov edx, dword ptr [esi] 
005a6508  push esi 
005a6509  call dword ptr [edx + 0x30c] 
005a650f  push eax 
005a6510  lea eax, [ebp - 0x64] 
005a6513  push eax 
005a6514  call dword ptr [0x5ea358] __vbaObjSet
005a651a  lea edx, [ebp - 0x68] 
005a651d  push edx 
005a651e  mov ebx, eax 
005a6520  mov ecx, dword ptr [ebx] 
005a6522  push 2 
005a6524  push ebx 
005a6525  call dword ptr [ecx + 0x40] 
005a6528  test eax, eax 
005a652a  jge 0x5a653b 
005a652c  push 0x40 
005a652e  push 0x40dadc 
005a6533  push ebx 
005a6534  push eax 
005a6535  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a653b  mov eax, dword ptr [ebp - 0x68] 
005a653e  mov ecx, dword ptr [esi] 
005a6540  push esi 
005a6541  mov dword ptr [ebp - 0xe0], eax 
005a6547  call dword ptr [ecx + 0x30c] 
005a654d  push eax 
005a654e  lea edx, [ebp - 0x5c] 
005a6551  push edx 
005a6552  call dword ptr [0x5ea358] __vbaObjSet
005a6558  lea ecx, [ebp - 0x60] 
005a655b  push ecx 
005a655c  mov ebx, eax 
005a655e  mov eax, dword ptr [ebx] 
005a6560  push 2 
005a6562  push ebx 
005a6563  call dword ptr [eax + 0x40] 
005a6566  test eax, eax 
005a6568  jge 0x5a6579 
005a656a  push 0x40 
005a656c  push 0x40dadc 
005a6571  push ebx 
005a6572  push eax 
005a6573  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a6579  mov eax, dword ptr [ebp - 0x60] 
005a657c  mov edx, dword ptr [eax] 
005a657e  lea ecx, [ebp - 0xbc] 
005a6584  push ecx 
005a6585  push eax 
005a6586  mov ebx, eax 
005a6588  call dword ptr [edx + 0x60] 
005a658b  test eax, eax 
005a658d  jge 0x5a659e 
005a658f  push 0x60 
005a6591  push 0x4113c0 
005a6596  push ebx 
005a6597  push eax 
005a6598  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a659e  fld dword ptr [ebp - 0xbc] 
005a65a4  mov ebx, dword ptr [ebp - 0xe0] 
005a65aa  fld qword ptr [ebp - 0xc4] 
005a65b0  mov edx, dword ptr [ebx] 
005a65b2  fmul qword ptr [0x401c18] 
005a65b8  push ecx 
005a65b9  fsubp st(1) 
005a65bb  fnstsw ax 
005a65bd  test al, 0xd 
005a65bf  jne 0x5a6f3e 
005a65c5  fstp dword ptr [ebp - 0xf0] 
005a65cb  fld dword ptr [ebp - 0xf0] 
005a65d1  fstp dword ptr [esp] 
005a65d4  push ebx 
005a65d5  call dword ptr [edx + 0x74] 
005a65d8  test eax, eax 
005a65da  jge 0x5a65eb 
005a65dc  push 0x74 
005a65de  push 0x4113c0 
005a65e3  push ebx 
005a65e4  push eax 
005a65e5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a65eb  lea eax, [ebp - 0x68] 
005a65ee  push eax 
005a65ef  lea ecx, [ebp - 0x64] 
005a65f2  push ecx 
005a65f3  lea edx, [ebp - 0x60] 
005a65f6  push edx 
005a65f7  lea eax, [ebp - 0x5c] 
005a65fa  push eax 
005a65fb  push 4 
005a65fd  call dword ptr [0x5ea300] __vbaFreeObjList
005a6603  add esp, 0x14 
005a6606  push edi 
005a6607  call dword ptr [0x5ea48c] __vbaR8Var
005a660d  sub esp, 8 
005a6610  fstp qword ptr [esp] 
005a6613  call dword ptr [0x5ea2a4] rtcSin
005a6619  mov ecx, dword ptr [esi] 
005a661b  fstp qword ptr [ebp - 0xc4] 
005a6621  push esi 
005a6622  call dword ptr [ecx + 0x30c] 
005a6628  push eax 
005a6629  lea edx, [ebp - 0x64] 
005a662c  push edx 
005a662d  call dword ptr [0x5ea358] __vbaObjSet
005a6633  lea ecx, [ebp - 0x68] 
005a6636  push ecx 
005a6637  mov edi, eax 
005a6639  mov eax, dword ptr [edi] 
005a663b  push 2 
005a663d  push edi 
005a663e  call dword ptr [eax + 0x40] 
005a6641  test eax, eax 
005a6643  jge 0x5a6654 
005a6645  push 0x40 
005a6647  push 0x40dadc 
005a664c  push edi 
005a664d  push eax 
005a664e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a6654  mov edx, dword ptr [esi] 
005a6656  mov ebx, dword ptr [ebp - 0x68] 
005a6659  push esi 
005a665a  call dword ptr [edx + 0x30c] 
005a6660  push eax 
005a6661  lea eax, [ebp - 0x5c] 
005a6664  push eax 
005a6665  call dword ptr [0x5ea358] __vbaObjSet
005a666b  lea edx, [ebp - 0x60] 
005a666e  push edx 
005a666f  mov edi, eax 
005a6671  mov ecx, dword ptr [edi] 
005a6673  push 2 
005a6675  push edi 
005a6676  call dword ptr [ecx + 0x40] 
005a6679  test eax, eax 
005a667b  jge 0x5a668c 
005a667d  push 0x40 
005a667f  push 0x40dadc 
005a6684  push edi 
005a6685  push eax 
005a6686  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a668c  mov eax, dword ptr [ebp - 0x60] 
005a668f  mov ecx, dword ptr [eax] 
005a6691  lea edx, [ebp - 0xbc] 
005a6697  push edx 
005a6698  push eax 
005a6699  mov edi, eax 
005a669b  call dword ptr [ecx + 0x68] 
005a669e  test eax, eax 
005a66a0  jge 0x5a66b1 
005a66a2  push 0x68 
005a66a4  push 0x4113c0 
005a66a9  push edi 
005a66aa  push eax 
005a66ab  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a66b1  fld dword ptr [ebp - 0xbc] 
005a66b7  mov ecx, dword ptr [ebx] 
005a66b9  fld qword ptr [ebp - 0xc4] 
005a66bf  push ecx 
005a66c0  fmul qword ptr [0x401c18] 
005a66c6  fsubp st(1) 
005a66c8  fnstsw ax 
005a66ca  test al, 0xd 
005a66cc  jne 0x5a6f3e 
005a66d2  fstp dword ptr [ebp - 0xf4] 
005a66d8  fld dword ptr [ebp - 0xf4] 
005a66de  fstp dword ptr [esp] 
005a66e1  push ebx 
005a66e2  call dword ptr [ecx + 0x7c] 
005a66e5  test eax, eax 
005a66e7  jge 0x5a66f8 
005a66e9  push 0x7c 
005a66eb  push 0x4113c0 
005a66f0  push ebx 
005a66f1  push eax 
005a66f2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a66f8  lea edx, [ebp - 0x68] 
005a66fb  push edx 
005a66fc  lea eax, [ebp - 0x64] 
005a66ff  push eax 
005a6700  lea ecx, [ebp - 0x60] 
005a6703  push ecx 
005a6704  lea edx, [ebp - 0x5c] 
005a6707  push edx 
005a6708  push 4 
005a670a  call dword ptr [0x5ea300] __vbaFreeObjList
005a6710  mov eax, dword ptr [0x5e0588] 
005a6715  add esp, 0x14 
005a6718  test eax, eax 
005a671a  jne 0x5a6730 
005a671c  mov ebx, dword ptr [0x5ea460] 
005a6722  push 0x5e0588 
005a6727  push 0x4090f8 
005a672c  call ebx 
005a672e  jmp 0x5a6736 
005a6730  mov ebx, dword ptr [0x5ea460] 
005a6736  mov edi, dword ptr [0x5e0588] 
005a673c  mov eax, dword ptr [edi] 
005a673e  lea ecx, [ebp - 0x78] 
005a6741  push ecx 
005a6742  push edi 
005a6743  call dword ptr [eax + 0x754] 
005a6749  test eax, eax 
005a674b  jge 0x5a675f 
005a674d  push 0x754 
005a6752  push 0x40cc9c 
005a6757  push edi 
005a6758  push eax 
005a6759  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a675f  lea edx, [ebp - 0x78] 
005a6762  push edx 
005a6763  call dword ptr [0x5ea2e8] __vbaStrVarMove
005a6769  mov dword ptr [ebp - 0x80], eax 
005a676c  mov eax, 8 
005a6771  mov dword ptr [ebp - 0x88], eax 
005a6777  mov dword ptr [ebp - 0xa8], eax 
005a677d  mov eax, dword ptr [0x5e0588] 
005a6782  test eax, eax 
005a6784  mov dword ptr [ebp - 0xa0], 0x411530 
005a678e  jne 0x5a67a1 
005a6790  push 0x5e0588 
005a6795  push 0x4090f8 
005a679a  call ebx 
005a679c  mov eax, dword ptr [0x5e0588] 
005a67a1  mov edx, dword ptr [ebp - 0x88] 
005a67a7  sub esp, 0x10 
005a67aa  mov ecx, esp 
005a67ac  mov dword ptr [ecx], edx 
005a67ae  mov edx, dword ptr [ebp - 0x84] 
005a67b4  mov dword ptr [ecx + 4], edx 
005a67b7  mov edx, dword ptr [ebp - 0x80] 
005a67ba  mov dword ptr [ecx + 8], edx 
005a67bd  mov edx, dword ptr [ebp - 0x7c] 
005a67c0  mov dword ptr [ecx + 0xc], edx 
005a67c3  mov edx, dword ptr [ebp - 0xa8] 
005a67c9  sub esp, 0x10 
005a67cc  mov ecx, esp 
005a67ce  mov dword ptr [ecx], edx 
005a67d0  mov edx, dword ptr [ebp - 0xa4] 
005a67d6  mov dword ptr [ecx + 4], edx 
005a67d9  mov edx, dword ptr [ebp - 0xa0] 
005a67df  mov dword ptr [ecx + 8], edx 
005a67e2  mov edx, dword ptr [ebp - 0x9c] 
005a67e8  push 2 
005a67ea  push 0x1e 
005a67ec  mov dword ptr [ecx + 0xc], edx 
005a67ef  mov ecx, dword ptr [eax] 
005a67f1  push eax 
005a67f2  call dword ptr [ecx + 0x34c] 
005a67f8  push eax 
005a67f9  lea edx, [ebp - 0x5c] 
005a67fc  push edx 
005a67fd  call dword ptr [0x5ea358] __vbaObjSet
005a6803  push eax 
005a6804  lea eax, [ebp - 0x98] 
005a680a  push eax 
005a680b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a6811  add esp, 0x30 
005a6814  push eax 
005a6815  call dword ptr [0x5ea3e0] __vbaR4Var
005a681b  fstp dword ptr [ebp - 0xb0] 
005a6821  mov edi, dword ptr [0x5ea2cc] 
005a6827  lea edx, [ebp - 0xb8] 
005a682d  lea ecx, [ebp - 0x24] 
005a6830  mov dword ptr [ebp - 0xb8], 4 
005a683a  call edi 
005a683c  lea ecx, [ebp - 0x5c] 
005a683f  call dword ptr [0x5ea514] __vbaFreeObj
005a6845  lea ecx, [ebp - 0x98] 
005a684b  push ecx 
005a684c  lea edx, [ebp - 0x88] 
005a6852  push edx 
005a6853  lea eax, [ebp - 0x78] 
005a6856  push eax 
005a6857  push 3 
005a6859  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a685f  mov eax, dword ptr [0x5e0588] 
005a6864  add esp, 0x10 
005a6867  test eax, eax 
005a6869  jne 0x5a6877 
005a686b  push 0x5e0588 
005a6870  push 0x4090f8 
005a6875  call ebx 
005a6877  mov ebx, dword ptr [0x5e0588] 
005a687d  mov ecx, dword ptr [ebx] 
005a687f  lea edx, [ebp - 0x78] 
005a6882  push edx 
005a6883  push ebx 
005a6884  call dword ptr [ecx + 0x754] 
005a688a  test eax, eax 
005a688c  jge 0x5a68a0 
005a688e  push 0x754 
005a6893  push 0x40cc9c 
005a6898  push ebx 
005a6899  push eax 
005a689a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a68a0  lea eax, [ebp - 0x78] 
005a68a3  push eax 
005a68a4  call dword ptr [0x5ea2e8] __vbaStrVarMove
005a68aa  mov dword ptr [ebp - 0x80], eax 
005a68ad  mov eax, 8 
005a68b2  mov dword ptr [ebp - 0x88], eax 
005a68b8  mov dword ptr [ebp - 0xa8], eax 
005a68be  mov eax, dword ptr [0x5e0588] 
005a68c3  test eax, eax 
005a68c5  mov dword ptr [ebp - 0xa0], 0x411548 
005a68cf  jne 0x5a68e6 
005a68d1  push 0x5e0588 
005a68d6  push 0x4090f8 
005a68db  call dword ptr [0x5ea460] __vbaNew2
005a68e1  mov eax, dword ptr [0x5e0588] 
005a68e6  mov edx, dword ptr [ebp - 0x88] 
005a68ec  sub esp, 0x10 
005a68ef  mov ecx, esp 
005a68f1  mov dword ptr [ecx], edx 
005a68f3  mov edx, dword ptr [ebp - 0x84] 
005a68f9  mov dword ptr [ecx + 4], edx 
005a68fc  mov edx, dword ptr [ebp - 0x80] 
005a68ff  mov dword ptr [ecx + 8], edx 
005a6902  mov edx, dword ptr [ebp - 0x7c] 
005a6905  mov dword ptr [ecx + 0xc], edx 
005a6908  mov edx, dword ptr [ebp - 0xa8] 
005a690e  sub esp, 0x10 
005a6911  mov ecx, esp 
005a6913  mov dword ptr [ecx], edx 
005a6915  mov edx, dword ptr [ebp - 0xa4] 
005a691b  mov dword ptr [ecx + 4], edx 
005a691e  mov edx, dword ptr [ebp - 0xa0] 
005a6924  mov dword ptr [ecx + 8], edx 
005a6927  mov edx, dword ptr [ebp - 0x9c] 
005a692d  push 2 
005a692f  push 0x1c 
005a6931  mov dword ptr [ecx + 0xc], edx 
005a6934  mov ecx, dword ptr [eax] 
005a6936  push eax 
005a6937  call dword ptr [ecx + 0x34c] 
005a693d  push eax 
005a693e  lea edx, [ebp - 0x5c] 
005a6941  push edx 
005a6942  call dword ptr [0x5ea358] __vbaObjSet
005a6948  push eax 
005a6949  lea eax, [ebp - 0x98] 
005a694f  push eax 
005a6950  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a6956  add esp, 0x30 
005a6959  push eax 
005a695a  call dword ptr [0x5ea4a0] __vbaI4Var
005a6960  lea ebx, [esi + 0xc0] 
005a6966  lea edx, [ebp - 0xb8] 
005a696c  mov ecx, ebx 
005a696e  mov dword ptr [ebp - 0xb0], eax 
005a6974  mov dword ptr [ebp - 0xb8], 3 
005a697e  call edi 
005a6980  lea ecx, [ebp - 0x5c] 
005a6983  call dword ptr [0x5ea514] __vbaFreeObj
005a6989  lea ecx, [ebp - 0x98] 
005a698f  push ecx 
005a6990  lea edx, [ebp - 0x88] 
005a6996  push edx 
005a6997  lea eax, [ebp - 0x78] 
005a699a  push eax 
005a699b  push 3 
005a699d  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a69a3  add esp, 0x10 
005a69a6  lea ecx, [ebp - 0x24] 
005a69a9  push ecx 
005a69aa  push ebx 
005a69ab  mov ebx, dword ptr [0x5ea414] 
005a69b1  lea edx, [ebp - 0x78] 
005a69b4  push edx 
005a69b5  mov dword ptr [ebp - 0xa0], 0xa 
005a69bf  mov dword ptr [ebp - 0xa8], 2 
005a69c9  call ebx 
005a69cb  push eax 
005a69cc  lea eax, [ebp - 0xa8] 
005a69d2  push eax 
005a69d3  lea ecx, [ebp - 0x88] 
005a69d9  push ecx 
005a69da  call ebx 
005a69dc  mov edx, eax 
005a69de  lea ecx, [ebp - 0x34] 
005a69e1  call edi 
005a69e3  lea edx, [ebp - 0xa8] 
005a69e9  lea ecx, [ebp - 0x54] 
005a69ec  mov dword ptr [ebp - 0xa0], 0x14 
005a69f6  mov dword ptr [ebp - 0xa8], 2 
005a6a00  call edi 
005a6a02  mov eax, dword ptr [0x5e0588] 
005a6a07  test eax, eax 
005a6a09  mov dword ptr [ebp - 0xa0], 0xa 
005a6a13  mov dword ptr [ebp - 0xa8], 2 
005a6a1d  jne 0x5a6a34 
005a6a1f  push 0x5e0588 
005a6a24  push 0x4090f8 
005a6a29  call dword ptr [0x5ea460] __vbaNew2
005a6a2f  mov eax, dword ptr [0x5e0588] 
005a6a34  mov ecx, dword ptr [ebp - 0xa8] 
005a6a3a  sub esp, 0x10 
005a6a3d  mov edx, esp 
005a6a3f  mov dword ptr [edx], ecx 
005a6a41  mov ecx, dword ptr [ebp - 0xa4] 
005a6a47  mov dword ptr [edx + 4], ecx 
005a6a4a  mov ecx, dword ptr [ebp - 0xa0] 
005a6a50  mov dword ptr [edx + 8], ecx 
005a6a53  mov ecx, dword ptr [ebp - 0x9c] 
005a6a59  push 1 
005a6a5b  push 0x18 
005a6a5d  mov dword ptr [edx + 0xc], ecx 
005a6a60  mov edx, dword ptr [eax] 
005a6a62  push eax 
005a6a63  call dword ptr [edx + 0x34c] 
005a6a69  push eax 
005a6a6a  lea eax, [ebp - 0x5c] 
005a6a6d  push eax 
005a6a6e  call dword ptr [0x5ea358] __vbaObjSet
005a6a74  push eax 
005a6a75  lea ecx, [ebp - 0x78] 
005a6a78  push ecx 
005a6a79  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a6a7f  add esp, 0x20 
005a6a82  push eax 
005a6a83  call dword ptr [0x5ea4a0] __vbaI4Var
005a6a89  lea edx, [ebp - 0xb8] 
005a6a8f  lea ecx, [ebp - 0x44] 
005a6a92  mov dword ptr [ebp - 0xb0], eax 
005a6a98  mov dword ptr [ebp - 0xb8], 3 
005a6aa2  call edi 
005a6aa4  lea ecx, [ebp - 0x5c] 
005a6aa7  call dword ptr [0x5ea514] __vbaFreeObj
005a6aad  lea ecx, [ebp - 0x78] 
005a6ab0  call dword ptr [0x5ea2d8] __vbaFreeVar
005a6ab6  lea edx, [ebp - 0x34] 
005a6ab9  push edx 
005a6aba  lea eax, [ebp - 0xa8] 
005a6ac0  push eax 
005a6ac1  mov dword ptr [ebp - 0xa0], 0 
005a6acb  mov dword ptr [ebp - 0xa8], 0x8002 
005a6ad5  call dword ptr [0x5ea2ac] __vbaVarTstGt
005a6adb  test ax, ax 
005a6ade  je 0x5a6eb3 
005a6ae4  lea ecx, [ebp - 0x44] 
005a6ae7  push ecx 
005a6ae8  lea edx, [ebp - 0x34] 
005a6aeb  push edx 
005a6aec  lea eax, [ebp - 0x78] 
005a6aef  push eax 
005a6af0  call dword ptr [0x5ea434] __vbaVarDiv
005a6af6  push eax 
005a6af7  lea ecx, [ebp - 0x54] 
005a6afa  push ecx 
005a6afb  lea edx, [ebp - 0x88] 
005a6b01  push edx 
005a6b02  call ebx 
005a6b04  push eax 
005a6b05  lea eax, [ebp - 0x98] 
005a6b0b  push eax 
005a6b0c  call dword ptr [0x5ea468] __vbaVarInt
005a6b12  mov edx, eax 
005a6b14  lea ecx, [ebp - 0x44] 
005a6b17  call edi 
005a6b19  lea ecx, [ebp - 0x44] 
005a6b1c  push ecx 
005a6b1d  lea edx, [ebp - 0x78] 
005a6b20  push edx 
005a6b21  call dword ptr [0x5ea3b0] __vbaVarAbs
005a6b27  push eax 
005a6b28  lea eax, [ebp - 0x54] 
005a6b2b  push eax 
005a6b2c  call dword ptr [0x5ea2ac] __vbaVarTstGt
005a6b32  test ax, ax 
005a6b35  je 0x5a6b76 
005a6b37  lea ecx, [ebp - 0x54] 
005a6b3a  push ecx 
005a6b3b  call dword ptr [0x5ea48c] __vbaR8Var
005a6b41  sub esp, 8 
005a6b44  fstp qword ptr [esp] 
005a6b47  call dword ptr [0x5ea304] __vbaR8Sgn
005a6b4d  lea edx, [ebp - 0x54] 
005a6b50  mov word ptr [ebp - 0xa0], ax 
005a6b57  push edx 
005a6b58  lea eax, [ebp - 0xa8] 
005a6b5e  push eax 
005a6b5f  lea ecx, [ebp - 0x78] 
005a6b62  push ecx 
005a6b63  mov dword ptr [ebp - 0xa8], 2 
005a6b6d  call ebx 
005a6b6f  mov edx, eax 
005a6b71  lea ecx, [ebp - 0x44] 
005a6b74  call edi 
005a6b76  lea edx, [ebp - 0x44] 
005a6b79  push edx 
005a6b7a  lea eax, [ebp - 0xa8] 
005a6b80  push eax 
005a6b81  mov dword ptr [ebp - 0xa0], 0 
005a6b8b  mov dword ptr [ebp - 0xa8], 0x8002 
005a6b95  call dword ptr [0x5ea2ac] __vbaVarTstGt
005a6b9b  test ax, ax 
005a6b9e  je 0x5a6cc4 
005a6ba4  mov ecx, dword ptr [esi] 
005a6ba6  push esi 
005a6ba7  call dword ptr [ecx + 0x310] 
005a6bad  mov edi, dword ptr [0x5ea358] 
005a6bb3  push eax 
005a6bb4  lea edx, [ebp - 0x5c] 
005a6bb7  push edx 
005a6bb8  call edi 
005a6bba  mov ebx, eax 
005a6bbc  mov eax, dword ptr [ebx] 
005a6bbe  push 0 
005a6bc0  push ebx 
005a6bc1  call dword ptr [eax + 0x84] 
005a6bc7  test eax, eax 
005a6bc9  jge 0x5a6bdd 
005a6bcb  push 0x84 
005a6bd0  push 0x410a68 
005a6bd5  push ebx 
005a6bd6  push eax 
005a6bd7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a6bdd  lea ecx, [ebp - 0x5c] 
005a6be0  call dword ptr [0x5ea514] __vbaFreeObj
005a6be6  mov ecx, dword ptr [esi] 
005a6be8  push esi 
005a6be9  call dword ptr [ecx + 0x314] 
005a6bef  push eax 
005a6bf0  lea edx, [ebp - 0x5c] 
005a6bf3  push edx 
005a6bf4  call edi 
005a6bf6  mov dword ptr [ebp - 0xa0], 0x7e 
005a6c00  mov dword ptr [ebp - 0xa8], 2 
005a6c0a  mov ebx, dword ptr [eax] 
005a6c0c  mov dword ptr [ebp - 0xc8], eax 
005a6c12  lea eax, [ebp - 0xa8] 
005a6c18  push eax 
005a6c19  lea ecx, [ebp - 0x44] 
005a6c1c  push ecx 
005a6c1d  lea edx, [ebp - 0x78] 
005a6c20  push edx 
005a6c21  call dword ptr [0x5ea2a8] __vbaVarSub
005a6c27  push eax 
005a6c28  call dword ptr [0x5ea3e0] __vbaR4Var
005a6c2e  push ecx 
005a6c2f  mov dword ptr [ebp - 0xf8], ebx 
005a6c35  fstp dword ptr [esp] 
005a6c38  mov ebx, dword ptr [ebp - 0xc8] 
005a6c3e  mov eax, dword ptr [ebp - 0xf8] 
005a6c44  push ebx 
005a6c45  call dword ptr [eax + 0x74] 
005a6c48  test eax, eax 
005a6c4a  jge 0x5a6c5b 
005a6c4c  push 0x74 
005a6c4e  push 0x410a68 
005a6c53  push ebx 
005a6c54  push eax 
005a6c55  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a6c5b  lea ecx, [ebp - 0x5c] 
005a6c5e  call dword ptr [0x5ea514] __vbaFreeObj
005a6c64  mov ecx, dword ptr [esi] 
005a6c66  push esi 
005a6c67  call dword ptr [ecx + 0x314] 
005a6c6d  push eax 
005a6c6e  lea edx, [ebp - 0x5c] 
005a6c71  push edx 
005a6c72  call edi 
005a6c74  mov ebx, dword ptr [eax] 
005a6c76  mov dword ptr [ebp - 0xc8], eax 
005a6c7c  lea eax, [ebp - 0x44] 
005a6c7f  push eax 
005a6c80  call dword ptr [0x5ea3e0] __vbaR4Var
005a6c86  push ecx 
005a6c87  mov dword ptr [ebp - 0xfc], ebx 
005a6c8d  fstp dword ptr [esp] 
005a6c90  mov ebx, dword ptr [ebp - 0xc8] 
005a6c96  mov ecx, dword ptr [ebp - 0xfc] 
005a6c9c  push ebx 
005a6c9d  call dword ptr [ecx + 0x84] 
005a6ca3  test eax, eax 
005a6ca5  jge 0x5a6cb9 
005a6ca7  push 0x84 
005a6cac  push 0x410a68 
005a6cb1  push ebx 
005a6cb2  push eax 
005a6cb3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a6cb9  lea ecx, [ebp - 0x5c] 
005a6cbc  call dword ptr [0x5ea514] __vbaFreeObj
005a6cc2  jmp 0x5a6cca 
005a6cc4  mov edi, dword ptr [0x5ea358] 
005a6cca  lea edx, [ebp - 0x44] 
005a6ccd  push edx 
005a6cce  lea eax, [ebp - 0xa8] 
005a6cd4  push eax 
005a6cd5  mov dword ptr [ebp - 0xa0], 0 
005a6cdf  mov dword ptr [ebp - 0xa8], 0x8002 
005a6ce9  call dword ptr [0x5ea388] __vbaVarTstLt
005a6cef  test ax, ax 
005a6cf2  je 0x5a6dd6 
005a6cf8  mov ecx, dword ptr [esi] 
005a6cfa  push esi 
005a6cfb  call dword ptr [ecx + 0x314] 
005a6d01  push eax 
005a6d02  lea edx, [ebp - 0x5c] 
005a6d05  push edx 
005a6d06  call edi 
005a6d08  mov ebx, eax 
005a6d0a  mov eax, dword ptr [ebx] 
005a6d0c  push 0 
005a6d0e  push ebx 
005a6d0f  call dword ptr [eax + 0x84] 
005a6d15  test eax, eax 
005a6d17  jge 0x5a6d2b 
005a6d19  push 0x84 
005a6d1e  push 0x410a68 
005a6d23  push ebx 
005a6d24  push eax 
005a6d25  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a6d2b  lea ecx, [ebp - 0x5c] 
005a6d2e  call dword ptr [0x5ea514] __vbaFreeObj
005a6d34  mov ecx, dword ptr [esi] 
005a6d36  push esi 
005a6d37  call dword ptr [ecx + 0x314] 
005a6d3d  push eax 
005a6d3e  lea edx, [ebp - 0x5c] 
005a6d41  push edx 
005a6d42  call edi 
005a6d44  mov ebx, eax 
005a6d46  mov eax, dword ptr [ebx] 
005a6d48  push 0x42fc0000 
005a6d4d  push ebx 
005a6d4e  call dword ptr [eax + 0x74] 
005a6d51  test eax, eax 
005a6d53  jge 0x5a6d64 
005a6d55  push 0x74 
005a6d57  push 0x410a68 
005a6d5c  push ebx 
005a6d5d  push eax 
005a6d5e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a6d64  lea ecx, [ebp - 0x5c] 
005a6d67  call dword ptr [0x5ea514] __vbaFreeObj
005a6d6d  mov ecx, dword ptr [esi] 
005a6d6f  push esi 
005a6d70  call dword ptr [ecx + 0x310] 
005a6d76  push eax 
005a6d77  lea edx, [ebp - 0x5c] 
005a6d7a  push edx 
005a6d7b  call edi 
005a6d7d  mov ebx, dword ptr [eax] 
005a6d7f  mov dword ptr [ebp - 0xc8], eax 
005a6d85  lea eax, [ebp - 0x44] 
005a6d88  push eax 
005a6d89  lea ecx, [ebp - 0x78] 
005a6d8c  push ecx 
005a6d8d  call dword ptr [0x5ea3b0] __vbaVarAbs
005a6d93  push eax 
005a6d94  call dword ptr [0x5ea3e0] __vbaR4Var
005a6d9a  push ecx 
005a6d9b  mov dword ptr [ebp - 0x100], ebx 
005a6da1  fstp dword ptr [esp] 
005a6da4  mov ebx, dword ptr [ebp - 0xc8] 
005a6daa  mov edx, dword ptr [ebp - 0x100] 
005a6db0  push ebx 
005a6db1  call dword ptr [edx + 0x84] 
005a6db7  test eax, eax 
005a6db9  jge 0x5a6dcd 
005a6dbb  push 0x84 
005a6dc0  push 0x410a68 
005a6dc5  push ebx 
005a6dc6  push eax 
005a6dc7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a6dcd  lea ecx, [ebp - 0x5c] 
005a6dd0  call dword ptr [0x5ea514] __vbaFreeObj
005a6dd6  lea eax, [ebp - 0x44] 
005a6dd9  push eax 
005a6dda  lea ecx, [ebp - 0xa8] 
005a6de0  push ecx 
005a6de1  mov dword ptr [ebp - 0xa0], 0 
005a6deb  mov dword ptr [ebp - 0xa8], 0x8002 
005a6df5  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a6dfb  test ax, ax 
005a6dfe  je 0x5a6eb3 
005a6e04  mov edx, dword ptr [esi] 
005a6e06  push esi 
005a6e07  call dword ptr [edx + 0x314] 
005a6e0d  push eax 
005a6e0e  lea eax, [ebp - 0x5c] 
005a6e11  push eax 
005a6e12  call edi 
005a6e14  mov ebx, eax 
005a6e16  mov ecx, dword ptr [ebx] 
005a6e18  push 0 
005a6e1a  push ebx 
005a6e1b  call dword ptr [ecx + 0x84] 
005a6e21  test eax, eax 
005a6e23  jge 0x5a6e37 
005a6e25  push 0x84 
005a6e2a  push 0x410a68 
005a6e2f  push ebx 
005a6e30  push eax 
005a6e31  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a6e37  lea ecx, [ebp - 0x5c] 
005a6e3a  call dword ptr [0x5ea514] __vbaFreeObj
005a6e40  mov edx, dword ptr [esi] 
005a6e42  push esi 
005a6e43  call dword ptr [edx + 0x314] 
005a6e49  push eax 
005a6e4a  lea eax, [ebp - 0x5c] 
005a6e4d  push eax 
005a6e4e  call edi 
005a6e50  mov ebx, eax 
005a6e52  mov ecx, dword ptr [ebx] 
005a6e54  push 0x42fc0000 
005a6e59  push ebx 
005a6e5a  call dword ptr [ecx + 0x74] 
005a6e5d  test eax, eax 
005a6e5f  jge 0x5a6e70 
005a6e61  push 0x74 
005a6e63  push 0x410a68 
005a6e68  push ebx 
005a6e69  push eax 
005a6e6a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a6e70  mov ebx, dword ptr [0x5ea514] 
005a6e76  lea ecx, [ebp - 0x5c] 
005a6e79  call ebx 
005a6e7b  mov edx, dword ptr [esi] 
005a6e7d  push esi 
005a6e7e  call dword ptr [edx + 0x310] 
005a6e84  push eax 
005a6e85  lea eax, [ebp - 0x5c] 
005a6e88  push eax 
005a6e89  call edi 
005a6e8b  mov esi, eax 
005a6e8d  mov ecx, dword ptr [esi] 
005a6e8f  push 0 
005a6e91  push esi 
005a6e92  call dword ptr [ecx + 0x84] 
005a6e98  test eax, eax 
005a6e9a  jge 0x5a6eae 
005a6e9c  push 0x84 
005a6ea1  push 0x410a68 
005a6ea6  push esi 
005a6ea7  push eax 
005a6ea8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a6eae  lea ecx, [ebp - 0x5c] 
005a6eb1  call ebx 
005a6eb3  mov dword ptr [ebp - 4], 0 
005a6eba  wait  
005a6ebb  push 0x5a6f1f 
005a6ec0  jmp 0x5a6f04 
005a6ec2  lea ecx, [ebp - 0x58] 
005a6ec5  call dword ptr [0x5ea510] __vbaFreeStr
005a6ecb  lea edx, [ebp - 0x68] 
005a6ece  push edx 
005a6ecf  lea eax, [ebp - 0x64] 
005a6ed2  push eax 
005a6ed3  lea ecx, [ebp - 0x60] 
005a6ed6  push ecx 
005a6ed7  lea edx, [ebp - 0x5c] 
005a6eda  push edx 
005a6edb  push 4 
005a6edd  call dword ptr [0x5ea300] __vbaFreeObjList
005a6ee3  add esp, 0x14 
005a6ee6  lea eax, [ebp - 0x98] 
005a6eec  push eax 
005a6eed  lea ecx, [ebp - 0x88] 
005a6ef3  push ecx 
005a6ef4  lea edx, [ebp - 0x78] 
005a6ef7  push edx 
005a6ef8  push 3 
005a6efa  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a6f00  add esp, 0x10 
005a6f03  ret  
005a6f04  mov esi, dword ptr [0x5ea2d8] 
005a6f0a  lea ecx, [ebp - 0x24] 
005a6f0d  call esi 
005a6f0f  lea ecx, [ebp - 0x34] 
005a6f12  call esi 
005a6f14  lea ecx, [ebp - 0x44] 
005a6f17  call esi 
005a6f19  lea ecx, [ebp - 0x54] 
005a6f1c  jmp esi 
005a6f1e  ret  
005a6f1f  mov eax, dword ptr [ebp + 8] 
005a6f22  mov ecx, dword ptr [eax] 
005a6f24  push eax 
005a6f25  call dword ptr [ecx + 8] 
005a6f28  mov ecx, dword ptr [ebp - 0x14] 
005a6f2b  mov eax, dword ptr [ebp - 4] 
005a6f2e  pop edi 
005a6f2f  pop esi 
005a6f30  mov dword ptr fs:[0], ecx 
005a6f37  pop ebx 
005a6f38  mov esp, ebp 
005a6f3a  pop ebp 
005a6f3b  ret 4 
005a6f3e  jmp 0x40237c 
005a6f43  nop  
005a6f44  nop  
005a6f45  nop  
005a6f46  nop  
005a6f47  nop  
005a6f48  nop  
005a6f49  nop  
005a6f4a  nop  
005a6f4b  nop  
005a6f4c  nop  
005a6f4d  nop  
005a6f4e  nop  
005a6f4f  nop  
