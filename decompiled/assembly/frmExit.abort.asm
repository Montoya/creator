00574580  push ebp 
00574581  mov ebp, esp 
00574583  sub esp, 0xc 
00574586  push 0x402376 
0057458b  mov eax, dword ptr fs:[0] 
00574591  push eax 
00574592  mov dword ptr fs:[0], esp 
00574599  sub esp, 0x68 
0057459c  push ebx 
0057459d  push esi 
0057459e  push edi 
0057459f  mov edi, dword ptr [ebp + 8] 
005745a2  mov eax, dword ptr [edi] 
005745a4  mov dword ptr [ebp - 0xc], esp 
005745a7  xor esi, esi 
005745a9  mov dword ptr [ebp - 8], 0x401568 
005745b0  push edi 
005745b1  mov dword ptr [ebp - 4], esi 
005745b4  call dword ptr [eax + 4] 
005745b7  mov ecx, dword ptr [edi] 
005745b9  lea edx, [ebp - 0x48] 
005745bc  push edx 
005745bd  push edi 
005745be  mov dword ptr [ebp - 0x18], esi 
005745c1  mov dword ptr [ebp - 0x1c], esi 
005745c4  mov dword ptr [ebp - 0x20], esi 
005745c7  mov dword ptr [ebp - 0x44], esi 
005745ca  mov dword ptr [ebp - 0x48], esi 
005745cd  call dword ptr [ecx + 0x80] 
005745d3  cmp eax, esi 
005745d5  jge 0x5745e9 
005745d7  push 0x80 
005745dc  push 0x40e15c 
005745e1  push edi 
005745e2  push eax 
005745e3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005745e9  cmp dword ptr [0x5e0614], esi 
005745ef  jne 0x574601 
005745f1  push 0x5e0614 
005745f6  push 0x4039a8 
005745fb  call dword ptr [0x5ea460] __vbaNew2
00574601  cmp dword ptr [0x5e136c], esi 
00574607  mov ebx, dword ptr [0x5e0614] 
0057460d  jne 0x57461f 
0057460f  push 0x5e136c 
00574614  push 0x40c8e8 
00574619  call dword ptr [0x5ea460] __vbaNew2
0057461f  mov esi, dword ptr [0x5e136c] 
00574625  mov eax, dword ptr [esi] 
00574627  lea ecx, [ebp - 0x1c] 
0057462a  push ecx 
0057462b  push esi 
0057462c  call dword ptr [eax + 0x18] 
0057462f  test eax, eax 
00574631  jge 0x574642 
00574633  push 0x18 
00574635  push 0x40c8d8 
0057463a  push esi 
0057463b  push eax 
0057463c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00574642  mov eax, dword ptr [ebp - 0x1c] 
00574645  mov edx, dword ptr [eax] 
00574647  lea ecx, [ebp - 0x44] 
0057464a  push ecx 
0057464b  push eax 
0057464c  mov esi, eax 
0057464e  call dword ptr [edx + 0x98] 
00574654  test eax, eax 
00574656  jge 0x57466a 
00574658  push 0x98 
0057465d  push 0x40d900 
00574662  push esi 
00574663  push eax 
00574664  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057466a  fld dword ptr [ebp - 0x44] 
0057466d  mov esi, dword ptr [ebx] 
0057466f  fsub dword ptr [ebp - 0x48] 
00574672  cmp dword ptr [0x5e0000], 0 
00574679  jne 0x574683 
0057467b  fdiv dword ptr [0x401548] 
00574681  jmp 0x57468e 
00574683  push dword ptr [0x401548] 
00574689  call 0x402388 
0057468e  fnstsw ax 
00574690  test al, 0xd 
00574692  jne 0x574a37 
00574698  call dword ptr [0x5ea4c0] __vbaFpI2
0057469e  movsx edx, ax 
005746a1  mov dword ptr [ebp - 0x70], edx 
005746a4  fild dword ptr [ebp - 0x70] 
005746a7  fstp dword ptr [ebp - 0x74] 
005746aa  mov eax, dword ptr [ebp - 0x74] 
005746ad  push eax 
005746ae  push ebx 
005746af  call dword ptr [esi + 0x74] 
005746b2  test eax, eax 
005746b4  jge 0x5746c9 
005746b6  push 0x74 
005746b8  push 0x40e15c 
005746bd  push ebx 
005746be  mov ebx, dword ptr [0x5ea324] 
005746c4  push eax 
005746c5  call ebx 
005746c7  jmp 0x5746cf 
005746c9  mov ebx, dword ptr [0x5ea324] 
005746cf  lea ecx, [ebp - 0x1c] 
005746d2  call dword ptr [0x5ea514] __vbaFreeObj
005746d8  mov ecx, dword ptr [edi] 
005746da  lea edx, [ebp - 0x48] 
005746dd  push edx 
005746de  push edi 
005746df  call dword ptr [ecx + 0x88] 
005746e5  test eax, eax 
005746e7  jge 0x5746f7 
005746e9  push 0x88 
005746ee  push 0x40e15c 
005746f3  push edi 
005746f4  push eax 
005746f5  call ebx 
005746f7  mov eax, dword ptr [0x5e0614] 
005746fc  test eax, eax 
005746fe  jne 0x574710 
00574700  push 0x5e0614 
00574705  push 0x4039a8 
0057470a  call dword ptr [0x5ea460] __vbaNew2
00574710  mov eax, dword ptr [0x5e136c] 
00574715  test eax, eax 
00574717  mov edi, dword ptr [0x5e0614] 
0057471d  jne 0x57472f 
0057471f  push 0x5e136c 
00574724  push 0x40c8e8 
00574729  call dword ptr [0x5ea460] __vbaNew2
0057472f  mov esi, dword ptr [0x5e136c] 
00574735  mov eax, dword ptr [esi] 
00574737  lea ecx, [ebp - 0x1c] 
0057473a  push ecx 
0057473b  push esi 
0057473c  call dword ptr [eax + 0x18] 
0057473f  test eax, eax 
00574741  jge 0x57474e 
00574743  push 0x18 
00574745  push 0x40c8d8 
0057474a  push esi 
0057474b  push eax 
0057474c  call ebx 
0057474e  mov eax, dword ptr [ebp - 0x1c] 
00574751  mov edx, dword ptr [eax] 
00574753  lea ecx, [ebp - 0x44] 
00574756  push ecx 
00574757  push eax 
00574758  mov esi, eax 
0057475a  call dword ptr [edx + 0x50] 
0057475d  test eax, eax 
0057475f  jge 0x57476c 
00574761  push 0x50 
00574763  push 0x40d900 
00574768  push esi 
00574769  push eax 
0057476a  call ebx 
0057476c  fld dword ptr [ebp - 0x44] 
0057476f  mov esi, dword ptr [edi] 
00574771  fsub dword ptr [ebp - 0x48] 
00574774  cmp dword ptr [0x5e0000], 0 
0057477b  jne 0x574785 
0057477d  fdiv dword ptr [0x401548] 
00574783  jmp 0x574790 
00574785  push dword ptr [0x401548] 
0057478b  call 0x402388 
00574790  fnstsw ax 
00574792  test al, 0xd 
00574794  jne 0x574a37 
0057479a  call dword ptr [0x5ea4c0] __vbaFpI2
005747a0  movsx edx, ax 
005747a3  mov dword ptr [ebp - 0x78], edx 
005747a6  fild dword ptr [ebp - 0x78] 
005747a9  fstp dword ptr [ebp - 0x7c] 
005747ac  mov eax, dword ptr [ebp - 0x7c] 
005747af  push eax 
005747b0  push edi 
005747b1  call dword ptr [esi + 0x7c] 
005747b4  test eax, eax 
005747b6  jge 0x5747c3 
005747b8  push 0x7c 
005747ba  push 0x40e15c 
005747bf  push edi 
005747c0  push eax 
005747c1  call ebx 
005747c3  lea ecx, [ebp - 0x1c] 
005747c6  call dword ptr [0x5ea514] __vbaFreeObj
005747cc  mov eax, dword ptr [0x5e0614] 
005747d1  test eax, eax 
005747d3  jne 0x5747ea 
005747d5  push 0x5e0614 
005747da  push 0x4039a8 
005747df  call dword ptr [0x5ea460] __vbaNew2
005747e5  mov eax, dword ptr [0x5e0614] 
005747ea  mov ecx, dword ptr [eax] 
005747ec  push eax 
005747ed  call dword ptr [ecx + 0x2fc] 
005747f3  mov ebx, dword ptr [0x5ea358] 
005747f9  push eax 
005747fa  lea edx, [ebp - 0x1c] 
005747fd  push edx 
005747fe  call ebx 
00574800  mov edi, eax 
00574802  mov eax, dword ptr [0x5e136c] 
00574807  test eax, eax 
00574809  jne 0x57481b 
0057480b  push 0x5e136c 
00574810  push 0x40c8e8 
00574815  call dword ptr [0x5ea460] __vbaNew2
0057481b  mov esi, dword ptr [0x5e136c] 
00574821  mov eax, dword ptr [esi] 
00574823  lea ecx, [ebp - 0x18] 
00574826  push ecx 
00574827  push 0x69 
00574829  push esi 
0057482a  call dword ptr [eax + 0x30] 
0057482d  test eax, eax 
0057482f  jge 0x574840 
00574831  push 0x30 
00574833  push 0x40c8d8 
00574838  push esi 
00574839  push eax 
0057483a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00574840  mov eax, dword ptr [ebp - 0x18] 
00574843  mov edx, dword ptr [edi] 
00574845  push eax 
00574846  push edi 
00574847  call dword ptr [edx + 0x54] 
0057484a  test eax, eax 
0057484c  jge 0x57485d 
0057484e  push 0x54 
00574850  push 0x40dec4 
00574855  push edi 
00574856  push eax 
00574857  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057485d  lea ecx, [ebp - 0x18] 
00574860  call dword ptr [0x5ea510] __vbaFreeStr
00574866  lea ecx, [ebp - 0x1c] 
00574869  call dword ptr [0x5ea514] __vbaFreeObj
0057486f  mov eax, dword ptr [0x5e0614] 
00574874  test eax, eax 
00574876  jne 0x574891 
00574878  mov edi, dword ptr [0x5ea460] 
0057487e  push 0x5e0614 
00574883  push 0x4039a8 
00574888  call edi 
0057488a  mov eax, dword ptr [0x5e0614] 
0057488f  jmp 0x574897 
00574891  mov edi, dword ptr [0x5ea460] 
00574897  mov ecx, dword ptr [eax] 
00574899  push eax 
0057489a  call dword ptr [ecx + 0x300] 
005748a0  push eax 
005748a1  lea edx, [ebp - 0x1c] 
005748a4  push edx 
005748a5  call ebx 
005748a7  lea ecx, [ebp - 0x20] 
005748aa  push ecx 
005748ab  mov esi, eax 
005748ad  mov eax, dword ptr [esi] 
005748af  push 1 
005748b1  push esi 
005748b2  call dword ptr [eax + 0x40] 
005748b5  test eax, eax 
005748b7  jge 0x5748cc 
005748b9  mov ebx, dword ptr [0x5ea324] 
005748bf  push 0x40 
005748c1  push 0x40dadc 
005748c6  push esi 
005748c7  push eax 
005748c8  call ebx 
005748ca  jmp 0x5748d2 
005748cc  mov ebx, dword ptr [0x5ea324] 
005748d2  mov eax, dword ptr [ebp - 0x20] 
005748d5  mov edx, dword ptr [eax] 
005748d7  push 0 
005748d9  push eax 
005748da  mov esi, eax 
005748dc  call dword ptr [edx + 0x8c] 
005748e2  test eax, eax 
005748e4  jge 0x5748f4 
005748e6  push 0x8c 
005748eb  push 0x40c980 
005748f0  push esi 
005748f1  push eax 
005748f2  call ebx 
005748f4  lea eax, [ebp - 0x20] 
005748f7  push eax 
005748f8  lea ecx, [ebp - 0x1c] 
005748fb  push ecx 
005748fc  push 2 
005748fe  call dword ptr [0x5ea300] __vbaFreeObjList
00574904  mov eax, dword ptr [0x5e0614] 
00574909  add esp, 0xc 
0057490c  test eax, eax 
0057490e  jne 0x57491c 
00574910  push 0x5e0614 
00574915  push 0x4039a8 
0057491a  call edi 
0057491c  mov esi, dword ptr [0x5e0614] 
00574922  mov edx, dword ptr [esi] 
00574924  push 0x40f098 
00574929  push esi 
0057492a  call dword ptr [edx + 0x1c4] 
00574930  test eax, eax 
00574932  jge 0x574942 
00574934  push 0x1c4 
00574939  push 0x40e15c 
0057493e  push esi 
0057493f  push eax 
00574940  call ebx 
00574942  mov eax, dword ptr [0x5e0614] 
00574947  test eax, eax 
00574949  jne 0x574957 
0057494b  push 0x5e0614 
00574950  push 0x4039a8 
00574955  call edi 
00574957  mov esi, dword ptr [0x5e0614] 
0057495d  mov eax, dword ptr [esi] 
0057495f  push -1 
00574961  push esi 
00574962  call dword ptr [eax + 0x94] 
00574968  test eax, eax 
0057496a  jge 0x57497a 
0057496c  push 0x94 
00574971  push 0x40e15c 
00574976  push esi 
00574977  push eax 
00574978  call ebx 
0057497a  mov eax, dword ptr [0x5e0614] 
0057497f  test eax, eax 
00574981  jne 0x57498f 
00574983  push 0x5e0614 
00574988  push 0x4039a8 
0057498d  call edi 
0057498f  mov esi, dword ptr [0x5e0614] 
00574995  mov edi, dword ptr [esi] 
00574997  sub esp, 0x10 
0057499a  mov ebx, esp 
0057499c  mov ecx, 0xa 
005749a1  mov dword ptr [ebx], ecx 
005749a3  mov dword ptr [ebp - 0x30], ecx 
005749a6  mov ecx, dword ptr [ebp - 0x3c] 
005749a9  mov dword ptr [ebx + 4], ecx 
005749ac  mov eax, 0x80020004 
005749b1  mov dword ptr [ebx + 8], eax 
005749b4  mov edx, eax 
005749b6  mov eax, dword ptr [ebp - 0x34] 
005749b9  mov dword ptr [ebx + 0xc], eax 
005749bc  mov eax, dword ptr [ebp - 0x30] 
005749bf  sub esp, 0x10 
005749c2  mov ecx, esp 
005749c4  mov dword ptr [ecx], eax 
005749c6  mov eax, dword ptr [ebp - 0x2c] 
005749c9  mov dword ptr [ecx + 4], eax 
005749cc  mov dword ptr [ecx + 8], edx 
005749cf  mov edx, dword ptr [ebp - 0x24] 
005749d2  push esi 
005749d3  mov dword ptr [ecx + 0xc], edx 
005749d6  call dword ptr [edi + 0x2b0] 
005749dc  test eax, eax 
005749de  jge 0x5749f2 
005749e0  push 0x2b0 
005749e5  push 0x40e15c 
005749ea  push esi 
005749eb  push eax 
005749ec  call dword ptr [0x5ea324] __vbaHresultCheckObj
005749f2  wait  
005749f3  push 0x574a18 
005749f8  jmp 0x574a17 
005749fa  lea ecx, [ebp - 0x18] 
005749fd  call dword ptr [0x5ea510] __vbaFreeStr
00574a03  lea eax, [ebp - 0x20] 
00574a06  push eax 
00574a07  lea ecx, [ebp - 0x1c] 
00574a0a  push ecx 
00574a0b  push 2 
00574a0d  call dword ptr [0x5ea300] __vbaFreeObjList
00574a13  add esp, 0xc 
00574a16  ret  
00574a17  ret  
00574a18  mov eax, dword ptr [ebp + 8] 
00574a1b  mov edx, dword ptr [eax] 
00574a1d  push eax 
00574a1e  call dword ptr [edx + 8] 
00574a21  mov ecx, dword ptr [ebp - 0x14] 
00574a24  mov eax, dword ptr [ebp - 4] 
00574a27  pop edi 
00574a28  pop esi 
00574a29  mov dword ptr fs:[0], ecx 
00574a30  pop ebx 
00574a31  mov esp, ebp 
00574a33  pop ebp 
00574a34  ret 4 
00574a37  jmp 0x40237c 
00574a3c  nop  
00574a3d  nop  
00574a3e  nop  
00574a3f  nop  
