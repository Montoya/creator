005b83c0  push ebp 
005b83c1  mov ebp, esp 
005b83c3  sub esp, 0xc 
005b83c6  push 0x402376 
005b83cb  mov eax, dword ptr fs:[0] 
005b83d1  push eax 
005b83d2  mov dword ptr fs:[0], esp 
005b83d9  sub esp, 0x84 
005b83df  push ebx 
005b83e0  mov ebx, dword ptr [0x5ea2cc] 
005b83e6  push esi 
005b83e7  xor esi, esi 
005b83e9  push edi 
005b83ea  mov edi, 2 
005b83ef  lea edx, [ebp - 0x80] 
005b83f2  lea ecx, [ebp - 0x44] 
005b83f5  mov dword ptr [ebp - 0xc], esp 
005b83f8  mov dword ptr [ebp - 8], 0x401ee0 
005b83ff  mov dword ptr [ebp - 0x24], esi 
005b8402  mov dword ptr [ebp - 0x34], esi 
005b8405  mov dword ptr [ebp - 0x44], esi 
005b8408  mov dword ptr [ebp - 0x54], esi 
005b840b  mov dword ptr [ebp - 0x58], esi 
005b840e  mov dword ptr [ebp - 0x5c], esi 
005b8411  mov dword ptr [ebp - 0x60], esi 
005b8414  mov dword ptr [ebp - 0x70], esi 
005b8417  mov dword ptr [ebp - 0x84], esi 
005b841d  mov dword ptr [ebp - 0x78], 4 
005b8424  mov dword ptr [ebp - 0x80], edi 
005b8427  call ebx 
005b8429  lea edx, [ebp - 0x80] 
005b842c  lea ecx, [ebp - 0x54] 
005b842f  mov dword ptr [ebp - 0x78], 1 
005b8436  mov dword ptr [ebp - 0x80], edi 
005b8439  call ebx 
005b843b  mov eax, dword ptr [0x5e05b0] 
005b8440  cmp eax, esi 
005b8442  mov dword ptr [ebp - 0x78], esi 
005b8445  mov dword ptr [ebp - 0x80], edi 
005b8448  jne 0x5b845f 
005b844a  push 0x5e05b0 
005b844f  push 0x40802c 
005b8454  call dword ptr [0x5ea460] __vbaNew2
005b845a  mov eax, dword ptr [0x5e05b0] 
005b845f  mov edx, dword ptr [ebp - 0x80] 
005b8462  sub esp, 0x10 
005b8465  mov ecx, esp 
005b8467  mov dword ptr [ecx], edx 
005b8469  mov edx, dword ptr [ebp - 0x7c] 
005b846c  mov dword ptr [ecx + 4], edx 
005b846f  mov edx, dword ptr [ebp - 0x78] 
005b8472  mov dword ptr [ecx + 8], edx 
005b8475  mov edx, dword ptr [ebp - 0x74] 
005b8478  push 4 
005b847a  mov dword ptr [ecx + 0xc], edx 
005b847d  mov ecx, dword ptr [eax] 
005b847f  push eax 
005b8480  call dword ptr [ecx + 0x370] 
005b8486  mov esi, dword ptr [0x5ea358] 
005b848c  push eax 
005b848d  lea edx, [ebp - 0x58] 
005b8490  push edx 
005b8491  call esi 
005b8493  push eax 
005b8494  call dword ptr [0x5ea4fc] __vbaLateIdSt
005b849a  mov edi, dword ptr [0x5ea514] 
005b84a0  lea ecx, [ebp - 0x58] 
005b84a3  call edi 
005b84a5  movsx eax, word ptr [0x5e0088] 
005b84ac  cmp eax, 0x320 
005b84b1  je 0x5b86b8 
005b84b7  cmp eax, 0x400 
005b84bc  jne 0x5b8908 
005b84c2  lea edx, [ebp - 0x80] 
005b84c5  lea ecx, [ebp - 0x34] 
005b84c8  mov dword ptr [ebp - 0x78], 0x259 
005b84cf  mov dword ptr [ebp - 0x80], 2 
005b84d6  call ebx 
005b84d8  mov eax, dword ptr [0x5e05b0] 
005b84dd  test eax, eax 
005b84df  jne 0x5b84f6 
005b84e1  push 0x5e05b0 
005b84e6  push 0x40802c 
005b84eb  call dword ptr [0x5ea460] __vbaNew2
005b84f1  mov eax, dword ptr [0x5e05b0] 
005b84f6  mov ecx, dword ptr [eax] 
005b84f8  push eax 
005b84f9  call dword ptr [ecx + 0x328] 
005b84ff  push eax 
005b8500  lea edx, [ebp - 0x58] 
005b8503  push edx 
005b8504  call esi 
005b8506  mov ecx, dword ptr [eax] 
005b8508  push 0x42740000 
005b850d  push eax 
005b850e  mov dword ptr [ebp - 0x88], eax 
005b8514  call dword ptr [ecx + 0x84] 
005b851a  test eax, eax 
005b851c  jge 0x5b8536 
005b851e  mov edx, dword ptr [ebp - 0x88] 
005b8524  push 0x84 
005b8529  push 0x40d8e0 
005b852e  push edx 
005b852f  push eax 
005b8530  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b8536  lea ecx, [ebp - 0x58] 
005b8539  call edi 
005b853b  mov eax, dword ptr [0x5e05b0] 
005b8540  test eax, eax 
005b8542  jne 0x5b8559 
005b8544  push 0x5e05b0 
005b8549  push 0x40802c 
005b854e  call dword ptr [0x5ea460] __vbaNew2
005b8554  mov eax, dword ptr [0x5e05b0] 
005b8559  mov ecx, dword ptr [eax] 
005b855b  push eax 
005b855c  call dword ptr [ecx + 0x328] 
005b8562  push eax 
005b8563  lea edx, [ebp - 0x58] 
005b8566  push edx 
005b8567  call esi 
005b8569  mov ecx, dword ptr [eax] 
005b856b  push 0x439d8000 
005b8570  push eax 
005b8571  mov dword ptr [ebp - 0x88], eax 
005b8577  call dword ptr [ecx + 0x8c] 
005b857d  test eax, eax 
005b857f  jge 0x5b8599 
005b8581  mov edx, dword ptr [ebp - 0x88] 
005b8587  push 0x8c 
005b858c  push 0x40d8e0 
005b8591  push edx 
005b8592  push eax 
005b8593  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b8599  lea ecx, [ebp - 0x58] 
005b859c  call edi 
005b859e  lea edx, [ebp - 0x80] 
005b85a1  mov ecx, 0x5e0774 
005b85a6  mov dword ptr [ebp - 0x78], 0x32 
005b85ad  mov dword ptr [ebp - 0x80], 2 
005b85b4  call ebx 
005b85b6  lea edx, [ebp - 0x80] 
005b85b9  mov ecx, 0x5e0794 
005b85be  mov dword ptr [ebp - 0x78], 0xeb 
005b85c5  mov dword ptr [ebp - 0x80], 2 
005b85cc  call ebx 
005b85ce  mov eax, dword ptr [0x5e05b0] 
005b85d3  test eax, eax 
005b85d5  mov dword ptr [ebp - 0x78], 0x113 
005b85dc  mov dword ptr [ebp - 0x80], 2 
005b85e3  jne 0x5b85fa 
005b85e5  push 0x5e05b0 
005b85ea  push 0x40802c 
005b85ef  call dword ptr [0x5ea460] __vbaNew2
005b85f5  mov eax, dword ptr [0x5e05b0] 
005b85fa  mov edx, dword ptr [ebp - 0x80] 
005b85fd  sub esp, 0x10 
005b8600  mov ecx, esp 
005b8602  mov dword ptr [ecx], edx 
005b8604  mov edx, dword ptr [ebp - 0x7c] 
005b8607  mov dword ptr [ecx + 4], edx 
005b860a  mov edx, dword ptr [ebp - 0x78] 
005b860d  mov dword ptr [ecx + 8], edx 
005b8610  mov edx, dword ptr [ebp - 0x74] 
005b8613  push 5 
005b8615  mov dword ptr [ecx + 0xc], edx 
005b8618  mov ecx, dword ptr [eax] 
005b861a  push eax 
005b861b  call dword ptr [ecx + 0x370] 
005b8621  push eax 
005b8622  lea edx, [ebp - 0x58] 
005b8625  push edx 
005b8626  call esi 
005b8628  mov ebx, dword ptr [0x5ea4fc] 
005b862e  push eax 
005b862f  call ebx 
005b8631  lea ecx, [ebp - 0x58] 
005b8634  call edi 
005b8636  mov eax, dword ptr [0x5e05b0] 
005b863b  test eax, eax 
005b863d  mov dword ptr [ebp - 0x78], 0x3d 
005b8644  mov dword ptr [ebp - 0x80], 2 
005b864b  jne 0x5b8662 
005b864d  push 0x5e05b0 
005b8652  push 0x40802c 
005b8657  call dword ptr [0x5ea460] __vbaNew2
005b865d  mov eax, dword ptr [0x5e05b0] 
005b8662  mov edx, dword ptr [ebp - 0x80] 
005b8665  sub esp, 0x10 
005b8668  mov ecx, esp 
005b866a  mov dword ptr [ecx], edx 
005b866c  mov edx, dword ptr [ebp - 0x7c] 
005b866f  mov dword ptr [ecx + 4], edx 
005b8672  mov edx, dword ptr [ebp - 0x78] 
005b8675  mov dword ptr [ecx + 8], edx 
005b8678  mov edx, dword ptr [ebp - 0x74] 
005b867b  push 6 
005b867d  mov dword ptr [ecx + 0xc], edx 
005b8680  mov ecx, dword ptr [eax] 
005b8682  push eax 
005b8683  call dword ptr [ecx + 0x370] 
005b8689  push eax 
005b868a  lea edx, [ebp - 0x58] 
005b868d  push edx 
005b868e  call esi 
005b8690  push eax 
005b8691  call ebx 
005b8693  lea ecx, [ebp - 0x58] 
005b8696  call edi 
005b8698  mov eax, dword ptr [0x5e05b0] 
005b869d  test eax, eax 
005b869f  mov dword ptr [ebp - 0x78], 0xeb 
005b86a6  mov dword ptr [ebp - 0x80], 2 
005b86ad  jne 0x5b88d2 
005b86b3  jmp 0x5b88bd 
005b86b8  lea edx, [ebp - 0x80] 
005b86bb  lea ecx, [ebp - 0x34] 
005b86be  mov dword ptr [ebp - 0x78], 0x1d4 
005b86c5  mov dword ptr [ebp - 0x80], 2 
005b86cc  call ebx 
005b86ce  lea edx, [ebp - 0x80] 
005b86d1  mov ecx, 0x5e0784 
005b86d6  mov dword ptr [ebp - 0x78], 0x2f 
005b86dd  mov dword ptr [ebp - 0x80], 2 
005b86e4  call ebx 
005b86e6  mov eax, dword ptr [0x5e05b0] 
005b86eb  test eax, eax 
005b86ed  jne 0x5b8704 
005b86ef  push 0x5e05b0 
005b86f4  push 0x40802c 
005b86f9  call dword ptr [0x5ea460] __vbaNew2
005b86ff  mov eax, dword ptr [0x5e05b0] 
005b8704  mov ecx, dword ptr [eax] 
005b8706  push eax 
005b8707  call dword ptr [ecx + 0x328] 
005b870d  push eax 
005b870e  lea edx, [ebp - 0x58] 
005b8711  push edx 
005b8712  call esi 
005b8714  mov ecx, dword ptr [eax] 
005b8716  push 0x423c0000 
005b871b  push eax 
005b871c  mov dword ptr [ebp - 0x88], eax 
005b8722  call dword ptr [ecx + 0x84] 
005b8728  test eax, eax 
005b872a  jge 0x5b8744 
005b872c  mov edx, dword ptr [ebp - 0x88] 
005b8732  push 0x84 
005b8737  push 0x40d8e0 
005b873c  push edx 
005b873d  push eax 
005b873e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b8744  lea ecx, [ebp - 0x58] 
005b8747  call edi 
005b8749  mov eax, dword ptr [0x5e05b0] 
005b874e  test eax, eax 
005b8750  jne 0x5b8767 
005b8752  push 0x5e05b0 
005b8757  push 0x40802c 
005b875c  call dword ptr [0x5ea460] __vbaNew2
005b8762  mov eax, dword ptr [0x5e05b0] 
005b8767  mov ecx, dword ptr [eax] 
005b8769  push eax 
005b876a  call dword ptr [ecx + 0x328] 
005b8770  push eax 
005b8771  lea edx, [ebp - 0x58] 
005b8774  push edx 
005b8775  call esi 
005b8777  mov ecx, dword ptr [eax] 
005b8779  push 0x43760000 
005b877e  push eax 
005b877f  mov dword ptr [ebp - 0x88], eax 
005b8785  call dword ptr [ecx + 0x8c] 
005b878b  test eax, eax 
005b878d  jge 0x5b87a7 
005b878f  mov edx, dword ptr [ebp - 0x88] 
005b8795  push 0x8c 
005b879a  push 0x40d8e0 
005b879f  push edx 
005b87a0  push eax 
005b87a1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b87a7  lea ecx, [ebp - 0x58] 
005b87aa  call edi 
005b87ac  lea edx, [ebp - 0x80] 
005b87af  mov ecx, 0x5e0774 
005b87b4  mov dword ptr [ebp - 0x78], 0x2b 
005b87bb  mov dword ptr [ebp - 0x80], 2 
005b87c2  call ebx 
005b87c4  lea edx, [ebp - 0x80] 
005b87c7  mov ecx, 0x5e0794 
005b87cc  mov dword ptr [ebp - 0x78], 0xb9 
005b87d3  mov dword ptr [ebp - 0x80], 2 
005b87da  call ebx 
005b87dc  mov eax, dword ptr [0x5e05b0] 
005b87e1  test eax, eax 
005b87e3  mov dword ptr [ebp - 0x78], 0xd6 
005b87ea  mov dword ptr [ebp - 0x80], 2 
005b87f1  jne 0x5b8808 
005b87f3  push 0x5e05b0 
005b87f8  push 0x40802c 
005b87fd  call dword ptr [0x5ea460] __vbaNew2
005b8803  mov eax, dword ptr [0x5e05b0] 
005b8808  mov edx, dword ptr [ebp - 0x80] 
005b880b  sub esp, 0x10 
005b880e  mov ecx, esp 
005b8810  mov dword ptr [ecx], edx 
005b8812  mov edx, dword ptr [ebp - 0x7c] 
005b8815  mov dword ptr [ecx + 4], edx 
005b8818  mov edx, dword ptr [ebp - 0x78] 
005b881b  mov dword ptr [ecx + 8], edx 
005b881e  mov edx, dword ptr [ebp - 0x74] 
005b8821  push 5 
005b8823  mov dword ptr [ecx + 0xc], edx 
005b8826  mov ecx, dword ptr [eax] 
005b8828  push eax 
005b8829  call dword ptr [ecx + 0x370] 
005b882f  push eax 
005b8830  lea edx, [ebp - 0x58] 
005b8833  push edx 
005b8834  call esi 
005b8836  mov ebx, dword ptr [0x5ea4fc] 
005b883c  push eax 
005b883d  call ebx 
005b883f  lea ecx, [ebp - 0x58] 
005b8842  call edi 
005b8844  mov eax, dword ptr [0x5e05b0] 
005b8849  test eax, eax 
005b884b  mov dword ptr [ebp - 0x78], 0x2f 
005b8852  mov dword ptr [ebp - 0x80], 2 
005b8859  jne 0x5b8870 
005b885b  push 0x5e05b0 
005b8860  push 0x40802c 
005b8865  call dword ptr [0x5ea460] __vbaNew2
005b886b  mov eax, dword ptr [0x5e05b0] 
005b8870  mov edx, dword ptr [ebp - 0x80] 
005b8873  sub esp, 0x10 
005b8876  mov ecx, esp 
005b8878  mov dword ptr [ecx], edx 
005b887a  mov edx, dword ptr [ebp - 0x7c] 
005b887d  mov dword ptr [ecx + 4], edx 
005b8880  mov edx, dword ptr [ebp - 0x78] 
005b8883  mov dword ptr [ecx + 8], edx 
005b8886  mov edx, dword ptr [ebp - 0x74] 
005b8889  push 6 
005b888b  mov dword ptr [ecx + 0xc], edx 
005b888e  mov ecx, dword ptr [eax] 
005b8890  push eax 
005b8891  call dword ptr [ecx + 0x370] 
005b8897  push eax 
005b8898  lea edx, [ebp - 0x58] 
005b889b  push edx 
005b889c  call esi 
005b889e  push eax 
005b889f  call ebx 
005b88a1  lea ecx, [ebp - 0x58] 
005b88a4  call edi 
005b88a6  mov eax, dword ptr [0x5e05b0] 
005b88ab  test eax, eax 
005b88ad  mov dword ptr [ebp - 0x78], 0xb9 
005b88b4  mov dword ptr [ebp - 0x80], 2 
005b88bb  jne 0x5b88d2 
005b88bd  push 0x5e05b0 
005b88c2  push 0x40802c 
005b88c7  call dword ptr [0x5ea460] __vbaNew2
005b88cd  mov eax, dword ptr [0x5e05b0] 
005b88d2  mov edx, dword ptr [ebp - 0x80] 
005b88d5  sub esp, 0x10 
005b88d8  mov ecx, esp 
005b88da  mov dword ptr [ecx], edx 
005b88dc  mov edx, dword ptr [ebp - 0x7c] 
005b88df  mov dword ptr [ecx + 4], edx 
005b88e2  mov edx, dword ptr [ebp - 0x78] 
005b88e5  mov dword ptr [ecx + 8], edx 
005b88e8  mov edx, dword ptr [ebp - 0x74] 
005b88eb  push 7 
005b88ed  mov dword ptr [ecx + 0xc], edx 
005b88f0  mov ecx, dword ptr [eax] 
005b88f2  push eax 
005b88f3  call dword ptr [ecx + 0x370] 
005b88f9  push eax 
005b88fa  lea edx, [ebp - 0x58] 
005b88fd  push edx 
005b88fe  call esi 
005b8900  push eax 
005b8901  call ebx 
005b8903  lea ecx, [ebp - 0x58] 
005b8906  call edi 
005b8908  mov eax, dword ptr [0x5e05b0] 
005b890d  test eax, eax 
005b890f  jne 0x5b8926 
005b8911  push 0x5e05b0 
005b8916  push 0x40802c 
005b891b  call dword ptr [0x5ea460] __vbaNew2
005b8921  mov eax, dword ptr [0x5e05b0] 
005b8926  mov ecx, dword ptr [eax] 
005b8928  push eax 
005b8929  call dword ptr [ecx + 0x328] 
005b892f  push eax 
005b8930  lea edx, [ebp - 0x58] 
005b8933  push edx 
005b8934  call esi 
005b8936  lea ecx, [ebp - 0x84] 
005b893c  mov ebx, eax 
005b893e  mov eax, dword ptr [ebx] 
005b8940  push ecx 
005b8941  push ebx 
005b8942  call dword ptr [eax + 0x80] 
005b8948  test eax, eax 
005b894a  jge 0x5b895e 
005b894c  push 0x80 
005b8951  push 0x40d8e0 
005b8956  push ebx 
005b8957  push eax 
005b8958  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b895e  mov edx, dword ptr [ebp - 0x84] 
005b8964  mov dword ptr [ebp - 0x78], edx 
005b8967  lea edx, [ebp - 0x80] 
005b896a  mov ecx, 0x5e0784 
005b896f  mov dword ptr [ebp - 0x80], 4 
005b8976  call dword ptr [0x5ea2cc] __vbaVarMove
005b897c  lea ecx, [ebp - 0x58] 
005b897f  call edi 
005b8981  mov eax, dword ptr [0x5e05b0] 
005b8986  test eax, eax 
005b8988  jne 0x5b899f 
005b898a  push 0x5e05b0 
005b898f  push 0x40802c 
005b8994  call dword ptr [0x5ea460] __vbaNew2
005b899a  mov eax, dword ptr [0x5e05b0] 
005b899f  mov ecx, dword ptr [eax] 
005b89a1  push eax 
005b89a2  call dword ptr [ecx + 0x32c] 
005b89a8  push eax 
005b89a9  lea edx, [ebp - 0x60] 
005b89ac  push edx 
005b89ad  call esi 
005b89af  mov edi, eax 
005b89b1  mov eax, dword ptr [0x5e05b0] 
005b89b6  test eax, eax 
005b89b8  jne 0x5b89cf 
005b89ba  push 0x5e05b0 
005b89bf  push 0x40802c 
005b89c4  call dword ptr [0x5ea460] __vbaNew2
005b89ca  mov eax, dword ptr [0x5e05b0] 
005b89cf  mov ecx, dword ptr [eax] 
005b89d1  mov ebx, dword ptr [edi] 
005b89d3  push 0x41138c 
005b89d8  push 0 
005b89da  push 0xe 
005b89dc  push eax 
005b89dd  call dword ptr [ecx + 0x370] 
005b89e3  push eax 
005b89e4  lea edx, [ebp - 0x58] 
005b89e7  push edx 
005b89e8  call esi 
005b89ea  push eax 
005b89eb  lea eax, [ebp - 0x70] 
005b89ee  push eax 
005b89ef  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b89f5  add esp, 0x10 
005b89f8  push eax 
005b89f9  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b89ff  push eax 
005b8a00  lea ecx, [ebp - 0x5c] 
005b8a03  push ecx 
005b8a04  call esi 
005b8a06  push eax 
005b8a07  push edi 
005b8a08  call dword ptr [ebx + 0x64] 
005b8a0b  test eax, eax 
005b8a0d  jge 0x5b8a1e 
005b8a0f  push 0x64 
005b8a11  push 0x40d8e0 
005b8a16  push edi 
005b8a17  push eax 
005b8a18  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b8a1e  lea edx, [ebp - 0x60] 
005b8a21  push edx 
005b8a22  lea eax, [ebp - 0x5c] 
005b8a25  push eax 
005b8a26  lea ecx, [ebp - 0x58] 
005b8a29  push ecx 
005b8a2a  push 3 
005b8a2c  call dword ptr [0x5ea300] __vbaFreeObjList
005b8a32  add esp, 0x10 
005b8a35  lea ecx, [ebp - 0x70] 
005b8a38  call dword ptr [0x5ea2d8] __vbaFreeVar
005b8a3e  wait  
005b8a3f  push 0x5b8a8c 
005b8a44  jmp 0x5b8a76 
005b8a46  test byte ptr [ebp - 4], 4 
005b8a4a  je 0x5b8a55 
005b8a4c  lea ecx, [ebp - 0x24] 
005b8a4f  call dword ptr [0x5ea2d8] __vbaFreeVar
005b8a55  lea edx, [ebp - 0x60] 
005b8a58  push edx 
005b8a59  lea eax, [ebp - 0x5c] 
005b8a5c  push eax 
005b8a5d  lea ecx, [ebp - 0x58] 
005b8a60  push ecx 
005b8a61  push 3 
005b8a63  call dword ptr [0x5ea300] __vbaFreeObjList
005b8a69  add esp, 0x10 
005b8a6c  lea ecx, [ebp - 0x70] 
005b8a6f  call dword ptr [0x5ea2d8] __vbaFreeVar
005b8a75  ret  
005b8a76  mov esi, dword ptr [0x5ea2d8] 
005b8a7c  lea ecx, [ebp - 0x34] 
005b8a7f  call esi 
005b8a81  lea ecx, [ebp - 0x44] 
005b8a84  call esi 
005b8a86  lea ecx, [ebp - 0x54] 
005b8a89  jmp esi 
005b8a8b  ret  
005b8a8c  mov eax, dword ptr [ebp + 8] 
005b8a8f  mov ecx, dword ptr [ebp - 0x24] 
005b8a92  mov edx, eax 
005b8a94  mov dword ptr [edx], ecx 
005b8a96  mov ecx, dword ptr [ebp - 0x20] 
005b8a99  mov dword ptr [edx + 4], ecx 
005b8a9c  mov ecx, dword ptr [ebp - 0x1c] 
005b8a9f  mov dword ptr [edx + 8], ecx 
005b8aa2  mov ecx, dword ptr [ebp - 0x18] 
005b8aa5  pop edi 
005b8aa6  mov dword ptr [edx + 0xc], ecx 
005b8aa9  mov ecx, dword ptr [ebp - 0x14] 
005b8aac  pop esi 
005b8aad  mov dword ptr fs:[0], ecx 
005b8ab4  pop ebx 
005b8ab5  mov esp, ebp 
005b8ab7  pop ebp 
005b8ab8  ret 4 
005b8abb  nop  
005b8abc  nop  
005b8abd  nop  
005b8abe  nop  
005b8abf  nop  
