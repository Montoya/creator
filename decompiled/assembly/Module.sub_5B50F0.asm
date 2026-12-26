005b50f0  push ebp 
005b50f1  mov ebp, esp 
005b50f3  sub esp, 8 
005b50f6  push 0x402376 
005b50fb  mov eax, dword ptr fs:[0] 
005b5101  push eax 
005b5102  mov dword ptr fs:[0], esp 
005b5109  sub esp, 0xa4 
005b510f  mov eax, dword ptr [ebp + 8] 
005b5112  mov edx, dword ptr [eax] 
005b5114  push ebx 
005b5115  push esi 
005b5116  push edi 
005b5117  xor edi, edi 
005b5119  lea ecx, [ebp - 0x84] 
005b511f  mov dword ptr [ebp - 8], esp 
005b5122  mov dword ptr [ebp - 4], 0x401e90 
005b5129  mov dword ptr [ebp - 0x14], edi 
005b512c  mov dword ptr [ebp - 0x18], edi 
005b512f  mov dword ptr [ebp - 0x1c], edi 
005b5132  mov dword ptr [ebp - 0x20], edi 
005b5135  mov dword ptr [ebp - 0x30], edi 
005b5138  mov dword ptr [ebp - 0x40], edi 
005b513b  mov dword ptr [ebp - 0x50], edi 
005b513e  mov dword ptr [ebp - 0x60], edi 
005b5141  mov dword ptr [ebp - 0x70], edi 
005b5144  mov dword ptr [ebp - 0x84], edi 
005b514a  call dword ptr [0x5ea474] __vbaStrCopy
005b5150  mov ecx, dword ptr [ebp - 0x84] 
005b5156  mov esi, dword ptr [0x5ea3bc] 
005b515c  push ecx 
005b515d  push 0x41019c 
005b5162  call esi 
005b5164  test eax, eax 
005b5166  jne 0x5b52e9 
005b516c  cmp dword ptr [0x5e136c], edi 
005b5172  jne 0x5b5184 
005b5174  push 0x5e136c 
005b5179  push 0x40c8e8 
005b517e  call dword ptr [0x5ea460] __vbaNew2
005b5184  mov esi, dword ptr [0x5e136c] 
005b518a  mov edx, dword ptr [esi] 
005b518c  lea eax, [ebp - 0x18] 
005b518f  push eax 
005b5190  push esi 
005b5191  call dword ptr [edx + 0x28] 
005b5194  cmp eax, edi 
005b5196  jge 0x5b51a7 
005b5198  push 0x28 
005b519a  push 0x40c8d8 
005b519f  push esi 
005b51a0  push eax 
005b51a1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b51a7  mov ecx, dword ptr [ebp - 0x18] 
005b51aa  push edi 
005b51ab  push 0x40e224 
005b51b0  push ecx 
005b51b1  lea edx, [ebp - 0x30] 
005b51b4  push edx 
005b51b5  mov dword ptr [ebp - 0x58], 1 
005b51bc  mov dword ptr [ebp - 0x60], 2 
005b51c3  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005b51c9  add esp, 0x10 
005b51cc  push eax 
005b51cd  lea eax, [ebp - 0x60] 
005b51d0  push eax 
005b51d1  lea ecx, [ebp - 0x40] 
005b51d4  push ecx 
005b51d5  call dword ptr [0x5ea2a8] __vbaVarSub
005b51db  push eax 
005b51dc  call dword ptr [0x5ea450] __vbaI2Var
005b51e2  lea ecx, [ebp - 0x18] 
005b51e5  mov dword ptr [ebp - 0x14], eax 
005b51e8  call dword ptr [0x5ea514] __vbaFreeObj
005b51ee  lea ecx, [ebp - 0x30] 
005b51f1  call dword ptr [0x5ea2d8] __vbaFreeVar
005b51f7  mov eax, dword ptr [ebp - 0x14] 
005b51fa  xor ecx, ecx 
005b51fc  cmp ax, cx 
005b51ff  jl 0x5b5747 
005b5205  mov eax, dword ptr [0x5e136c] 
005b520a  test eax, eax 
005b520c  lea edx, [ebp - 0x14] 
005b520f  mov esi, 0xb 
005b5214  mov edi, 2 
005b5219  mov dword ptr [ebp - 0x58], edx 
005b521c  mov dword ptr [ebp - 0x60], 0x4002 
005b5223  jne 0x5b5235 
005b5225  push 0x5e136c 
005b522a  push 0x40c8e8 
005b522f  call dword ptr [0x5ea460] __vbaNew2
005b5235  mov ebx, dword ptr [0x5e136c] 
005b523b  mov eax, dword ptr [ebx] 
005b523d  lea ecx, [ebp - 0x18] 
005b5240  push ecx 
005b5241  push ebx 
005b5242  call dword ptr [eax + 0x28] 
005b5245  test eax, eax 
005b5247  jge 0x5b5258 
005b5249  push 0x28 
005b524b  push 0x40c8d8 
005b5250  push ebx 
005b5251  push eax 
005b5252  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b5258  mov eax, dword ptr [ebp - 0x6c] 
005b525b  mov ecx, dword ptr [ebp - 0x64] 
005b525e  sub esp, 0x10 
005b5261  mov edx, esp 
005b5263  mov dword ptr [edx], edi 
005b5265  mov dword ptr [edx + 4], eax 
005b5268  mov eax, dword ptr [ebp - 0x60] 
005b526b  mov dword ptr [edx + 8], esi 
005b526e  mov dword ptr [edx + 0xc], ecx 
005b5271  mov ecx, dword ptr [ebp - 0x5c] 
005b5274  push 0x40e230 
005b5279  sub esp, 0x10 
005b527c  mov edx, esp 
005b527e  mov dword ptr [edx], eax 
005b5280  mov eax, dword ptr [ebp - 0x58] 
005b5283  mov dword ptr [edx + 4], ecx 
005b5286  mov ecx, dword ptr [ebp - 0x54] 
005b5289  mov dword ptr [edx + 8], eax 
005b528c  push 1 
005b528e  mov dword ptr [edx + 0xc], ecx 
005b5291  mov edx, dword ptr [ebp - 0x18] 
005b5294  push 0 
005b5296  push edx 
005b5297  lea eax, [ebp - 0x40] 
005b529a  push eax 
005b529b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b52a1  add esp, 0x20 
005b52a4  push eax 
005b52a5  call dword ptr [0x5ea3c4] __vbaObjVar
005b52ab  push eax 
005b52ac  call dword ptr [0x5ea334] __vbaLateMemSt
005b52b2  lea ecx, [ebp - 0x18] 
005b52b5  call dword ptr [0x5ea514] __vbaFreeObj
005b52bb  lea ecx, [ebp - 0x40] 
005b52be  call dword ptr [0x5ea2d8] __vbaFreeVar
005b52c4  mov edx, 0x41019c 
005b52c9  mov ecx, 0x5e05a0 
005b52ce  call dword ptr [0x5ea474] __vbaStrCopy
005b52d4  or eax, 0xffffffff 
005b52d7  add ax, word ptr [ebp - 0x14] 
005b52db  jo 0x5b5b34 
005b52e1  mov dword ptr [ebp - 0x14], eax 
005b52e4  jmp 0x5b51fa 
005b52e9  mov ecx, dword ptr [ebp - 0x84] 
005b52ef  push ecx 
005b52f0  push 0x412294 
005b52f5  call esi 
005b52f7  test eax, eax 
005b52f9  jne 0x5b55b7 
005b52ff  cmp dword ptr [0x5e136c], edi 
005b5305  jne 0x5b531b 
005b5307  mov ebx, dword ptr [0x5ea460] 
005b530d  push 0x5e136c 
005b5312  push 0x40c8e8 
005b5317  call ebx 
005b5319  jmp 0x5b5321 
005b531b  mov ebx, dword ptr [0x5ea460] 
005b5321  mov esi, dword ptr [0x5e136c] 
005b5327  mov edx, dword ptr [esi] 
005b5329  lea eax, [ebp - 0x18] 
005b532c  push eax 
005b532d  push esi 
005b532e  call dword ptr [edx + 0x28] 
005b5331  cmp eax, edi 
005b5333  jge 0x5b5344 
005b5335  push 0x28 
005b5337  push 0x40c8d8 
005b533c  push esi 
005b533d  push eax 
005b533e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b5344  mov ecx, dword ptr [ebp - 0x18] 
005b5347  push edi 
005b5348  push 0x40e224 
005b534d  push ecx 
005b534e  lea edx, [ebp - 0x30] 
005b5351  push edx 
005b5352  mov dword ptr [ebp - 0x58], 1 
005b5359  mov dword ptr [ebp - 0x60], 2 
005b5360  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005b5366  add esp, 0x10 
005b5369  push eax 
005b536a  lea eax, [ebp - 0x60] 
005b536d  push eax 
005b536e  lea ecx, [ebp - 0x40] 
005b5371  push ecx 
005b5372  call dword ptr [0x5ea2a8] __vbaVarSub
005b5378  push eax 
005b5379  call dword ptr [0x5ea450] __vbaI2Var
005b537f  lea ecx, [ebp - 0x18] 
005b5382  mov dword ptr [ebp - 0x14], eax 
005b5385  call dword ptr [0x5ea514] __vbaFreeObj
005b538b  lea ecx, [ebp - 0x30] 
005b538e  call dword ptr [0x5ea2d8] __vbaFreeVar
005b5394  mov eax, dword ptr [ebp - 0x14] 
005b5397  xor ecx, ecx 
005b5399  cmp ax, cx 
005b539c  jl 0x5b5747 
005b53a2  mov edx, 0x412294 
005b53a7  mov ecx, 0x5e05a0 
005b53ac  call dword ptr [0x5ea474] __vbaStrCopy
005b53b2  cmp dword ptr [0x5e136c], edi 
005b53b8  jne 0x5b53c6 
005b53ba  push 0x5e136c 
005b53bf  push 0x40c8e8 
005b53c4  call ebx 
005b53c6  mov esi, dword ptr [0x5e136c] 
005b53cc  lea edi, [ebp - 0x18] 
005b53cf  push edi 
005b53d0  push 1 
005b53d2  sub esp, 0x10 
005b53d5  mov ecx, 8 
005b53da  mov edi, esp 
005b53dc  mov dword ptr [edi], ecx 
005b53de  mov dword ptr [ebp - 0x60], ecx 
005b53e1  mov ecx, dword ptr [ebp - 0x5c] 
005b53e4  mov eax, 0x4122a4 
005b53e9  mov dword ptr [edi + 4], ecx 
005b53ec  mov dword ptr [ebp - 0x58], eax 
005b53ef  mov edx, dword ptr [esi] 
005b53f1  mov dword ptr [edi + 8], eax 
005b53f4  mov eax, dword ptr [ebp - 0x54] 
005b53f7  push esi 
005b53f8  mov dword ptr [edi + 0xc], eax 
005b53fb  call dword ptr [edx + 0x34] 
005b53fe  test eax, eax 
005b5400  jge 0x5b5411 
005b5402  push 0x34 
005b5404  push 0x40c8d8 
005b5409  push esi 
005b540a  push eax 
005b540b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b5411  mov eax, dword ptr [ebp - 0x18] 
005b5414  mov dword ptr [ebp - 0x28], eax 
005b5417  mov eax, dword ptr [0x5e136c] 
005b541c  test eax, eax 
005b541e  mov dword ptr [ebp - 0x18], 0 
005b5425  mov dword ptr [ebp - 0x30], 9 
005b542c  lea esi, [ebp - 0x14] 
005b542f  mov edi, 0x4002 
005b5434  jne 0x5b5442 
005b5436  push 0x5e136c 
005b543b  push 0x40c8e8 
005b5440  call ebx 
005b5442  mov ebx, dword ptr [0x5e136c] 
005b5448  mov ecx, dword ptr [ebx] 
005b544a  lea edx, [ebp - 0x1c] 
005b544d  push edx 
005b544e  push ebx 
005b544f  call dword ptr [ecx + 0x28] 
005b5452  test eax, eax 
005b5454  jge 0x5b5465 
005b5456  push 0x28 
005b5458  push 0x40c8d8 
005b545d  push ebx 
005b545e  push eax 
005b545f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b5465  mov ecx, dword ptr [ebp - 0x30] 
005b5468  mov edx, dword ptr [ebp - 0x2c] 
005b546b  sub esp, 0x10 
005b546e  mov eax, esp 
005b5470  mov dword ptr [eax], ecx 
005b5472  mov ecx, dword ptr [ebp - 0x28] 
005b5475  mov dword ptr [eax + 4], edx 
005b5478  mov edx, dword ptr [ebp - 0x24] 
005b547b  mov dword ptr [eax + 8], ecx 
005b547e  mov ecx, dword ptr [ebp - 0x6c] 
005b5481  mov dword ptr [eax + 0xc], edx 
005b5484  mov edx, dword ptr [ebp - 0x64] 
005b5487  push 0x4122b4 
005b548c  sub esp, 0x10 
005b548f  mov eax, esp 
005b5491  mov dword ptr [eax], edi 
005b5493  mov dword ptr [eax + 4], ecx 
005b5496  mov dword ptr [eax + 8], esi 
005b5499  push 1 
005b549b  mov dword ptr [eax + 0xc], edx 
005b549e  mov eax, dword ptr [ebp - 0x1c] 
005b54a1  push 0 
005b54a3  push eax 
005b54a4  lea ecx, [ebp - 0x50] 
005b54a7  push ecx 
005b54a8  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b54ae  add esp, 0x20 
005b54b1  push eax 
005b54b2  call dword ptr [0x5ea3c4] __vbaObjVar
005b54b8  push eax 
005b54b9  call dword ptr [0x5ea334] __vbaLateMemSt
005b54bf  lea ecx, [ebp - 0x1c] 
005b54c2  call dword ptr [0x5ea514] __vbaFreeObj
005b54c8  lea edx, [ebp - 0x50] 
005b54cb  push edx 
005b54cc  lea eax, [ebp - 0x30] 
005b54cf  push eax 
005b54d0  push 2 
005b54d2  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b54d8  mov eax, dword ptr [0x5e136c] 
005b54dd  add esp, 0xc 
005b54e0  test eax, eax 
005b54e2  lea ecx, [ebp - 0x14] 
005b54e5  mov esi, 0x63 
005b54ea  mov edi, 2 
005b54ef  mov dword ptr [ebp - 0x58], ecx 
005b54f2  mov dword ptr [ebp - 0x60], 0x4002 
005b54f9  jne 0x5b550b 
005b54fb  push 0x5e136c 
005b5500  push 0x40c8e8 
005b5505  call dword ptr [0x5ea460] __vbaNew2
005b550b  mov ebx, dword ptr [0x5e136c] 
005b5511  mov edx, dword ptr [ebx] 
005b5513  lea eax, [ebp - 0x18] 
005b5516  push eax 
005b5517  push ebx 
005b5518  call dword ptr [edx + 0x28] 
005b551b  test eax, eax 
005b551d  jge 0x5b552e 
005b551f  push 0x28 
005b5521  push 0x40c8d8 
005b5526  push ebx 
005b5527  push eax 
005b5528  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b552e  mov edx, dword ptr [ebp - 0x6c] 
005b5531  mov eax, dword ptr [ebp - 0x64] 
005b5534  sub esp, 0x10 
005b5537  mov ecx, esp 
005b5539  mov dword ptr [ecx], edi 
005b553b  mov dword ptr [ecx + 4], edx 
005b553e  mov edx, dword ptr [ebp - 0x60] 
005b5541  mov dword ptr [ecx + 8], esi 
005b5544  mov dword ptr [ecx + 0xc], eax 
005b5547  mov eax, dword ptr [ebp - 0x5c] 
005b554a  push 0x40e230 
005b554f  sub esp, 0x10 
005b5552  mov ecx, esp 
005b5554  mov dword ptr [ecx], edx 
005b5556  mov edx, dword ptr [ebp - 0x58] 
005b5559  mov dword ptr [ecx + 4], eax 
005b555c  mov eax, dword ptr [ebp - 0x54] 
005b555f  mov dword ptr [ecx + 8], edx 
005b5562  push 1 
005b5564  mov dword ptr [ecx + 0xc], eax 
005b5567  mov ecx, dword ptr [ebp - 0x18] 
005b556a  push 0 
005b556c  push ecx 
005b556d  lea edx, [ebp - 0x40] 
005b5570  push edx 
005b5571  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b5577  add esp, 0x20 
005b557a  push eax 
005b557b  call dword ptr [0x5ea3c4] __vbaObjVar
005b5581  push eax 
005b5582  call dword ptr [0x5ea334] __vbaLateMemSt
005b5588  lea ecx, [ebp - 0x18] 
005b558b  call dword ptr [0x5ea514] __vbaFreeObj
005b5591  lea ecx, [ebp - 0x40] 
005b5594  call dword ptr [0x5ea2d8] __vbaFreeVar
005b559a  mov ebx, dword ptr [0x5ea460] 
005b55a0  or eax, 0xffffffff 
005b55a3  add ax, word ptr [ebp - 0x14] 
005b55a7  jo 0x5b5b34 
005b55ad  xor edi, edi 
005b55af  mov dword ptr [ebp - 0x14], eax 
005b55b2  jmp 0x5b5397 
005b55b7  mov eax, dword ptr [ebp - 0x84] 
005b55bd  push eax 
005b55be  push 0x40d580 
005b55c3  call esi 
005b55c5  test eax, eax 
005b55c7  jne 0x5b5751 
005b55cd  cmp dword ptr [0x5e136c], edi 
005b55d3  jne 0x5b55e5 
005b55d5  push 0x5e136c 
005b55da  push 0x40c8e8 
005b55df  call dword ptr [0x5ea460] __vbaNew2
005b55e5  mov esi, dword ptr [0x5e136c] 
005b55eb  mov ecx, dword ptr [esi] 
005b55ed  lea edx, [ebp - 0x18] 
005b55f0  push edx 
005b55f1  push esi 
005b55f2  call dword ptr [ecx + 0x28] 
005b55f5  cmp eax, edi 
005b55f7  jge 0x5b5608 
005b55f9  push 0x28 
005b55fb  push 0x40c8d8 
005b5600  push esi 
005b5601  push eax 
005b5602  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b5608  mov eax, dword ptr [ebp - 0x18] 
005b560b  push edi 
005b560c  push 0x40e224 
005b5611  push eax 
005b5612  lea ecx, [ebp - 0x30] 
005b5615  push ecx 
005b5616  mov dword ptr [ebp - 0x58], 1 
005b561d  mov dword ptr [ebp - 0x60], 2 
005b5624  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005b562a  add esp, 0x10 
005b562d  push eax 
005b562e  lea edx, [ebp - 0x60] 
005b5631  push edx 
005b5632  lea eax, [ebp - 0x40] 
005b5635  push eax 
005b5636  call dword ptr [0x5ea2a8] __vbaVarSub
005b563c  push eax 
005b563d  call dword ptr [0x5ea450] __vbaI2Var
005b5643  lea ecx, [ebp - 0x18] 
005b5646  mov dword ptr [ebp - 0x14], eax 
005b5649  call dword ptr [0x5ea514] __vbaFreeObj
005b564f  lea ecx, [ebp - 0x30] 
005b5652  call dword ptr [0x5ea2d8] __vbaFreeVar
005b5658  mov eax, dword ptr [ebp - 0x14] 
005b565b  xor ecx, ecx 
005b565d  cmp ax, cx 
005b5660  jl 0x5b5737 
005b5666  mov eax, dword ptr [0x5e136c] 
005b566b  test eax, eax 
005b566d  lea ecx, [ebp - 0x14] 
005b5670  mov ebx, 2 
005b5675  mov dword ptr [ebp - 0x58], ecx 
005b5678  mov dword ptr [ebp - 0x60], 0x4002 
005b567f  jne 0x5b5691 
005b5681  push 0x5e136c 
005b5686  push 0x40c8e8 
005b568b  call dword ptr [0x5ea460] __vbaNew2
005b5691  mov esi, dword ptr [0x5e136c] 
005b5697  mov edx, dword ptr [esi] 
005b5699  lea eax, [ebp - 0x18] 
005b569c  push eax 
005b569d  push esi 
005b569e  call dword ptr [edx + 0x28] 
005b56a1  test eax, eax 
005b56a3  jge 0x5b56b4 
005b56a5  push 0x28 
005b56a7  push 0x40c8d8 
005b56ac  push esi 
005b56ad  push eax 
005b56ae  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b56b4  mov edx, dword ptr [ebp - 0x6c] 
005b56b7  mov eax, dword ptr [ebp - 0x64] 
005b56ba  sub esp, 0x10 
005b56bd  mov ecx, esp 
005b56bf  mov dword ptr [ecx], ebx 
005b56c1  mov dword ptr [ecx + 4], edx 
005b56c4  mov edx, dword ptr [ebp - 0x60] 
005b56c7  mov dword ptr [ecx + 8], edi 
005b56ca  mov dword ptr [ecx + 0xc], eax 
005b56cd  mov eax, dword ptr [ebp - 0x5c] 
005b56d0  push 0x40e230 
005b56d5  sub esp, 0x10 
005b56d8  mov ecx, esp 
005b56da  mov dword ptr [ecx], edx 
005b56dc  mov edx, dword ptr [ebp - 0x58] 
005b56df  mov dword ptr [ecx + 4], eax 
005b56e2  mov eax, dword ptr [ebp - 0x54] 
005b56e5  mov dword ptr [ecx + 8], edx 
005b56e8  push 1 
005b56ea  mov dword ptr [ecx + 0xc], eax 
005b56ed  mov ecx, dword ptr [ebp - 0x18] 
005b56f0  push 0 
005b56f2  push ecx 
005b56f3  lea edx, [ebp - 0x40] 
005b56f6  push edx 
005b56f7  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b56fd  add esp, 0x20 
005b5700  push eax 
005b5701  call dword ptr [0x5ea3c4] __vbaObjVar
005b5707  push eax 
005b5708  call dword ptr [0x5ea334] __vbaLateMemSt
005b570e  lea ecx, [ebp - 0x18] 
005b5711  call dword ptr [0x5ea514] __vbaFreeObj
005b5717  lea ecx, [ebp - 0x40] 
005b571a  call dword ptr [0x5ea2d8] __vbaFreeVar
005b5720  or eax, 0xffffffff 
005b5723  add ax, word ptr [ebp - 0x14] 
005b5727  jo 0x5b5b34 
005b572d  xor edi, edi 
005b572f  mov dword ptr [ebp - 0x14], eax 
005b5732  jmp 0x5b565b 
005b5737  mov edx, 0x40d580 
005b573c  mov ecx, 0x5e05a0 
005b5741  call dword ptr [0x5ea474] __vbaStrCopy
005b5747  push 0x5b5b21 
005b574c  jmp 0x5b5b14 
005b5751  mov eax, dword ptr [ebp - 0x84] 
005b5757  push eax 
005b5758  push 0x411748 
005b575d  call esi 
005b575f  test eax, eax 
005b5761  jne 0x5b5747 
005b5763  mov eax, dword ptr [0x5e05d8] 
005b5768  cmp eax, edi 
005b576a  jne 0x5b5781 
005b576c  push 0x5e05d8 
005b5771  push 0x403f60 
005b5776  call dword ptr [0x5ea460] __vbaNew2
005b577c  mov eax, dword ptr [0x5e05d8] 
005b5781  mov ecx, dword ptr [eax] 
005b5783  push eax 
005b5784  call dword ptr [ecx + 0x308] 
005b578a  push eax 
005b578b  lea edx, [ebp - 0x20] 
005b578e  push edx 
005b578f  call dword ptr [0x5ea358] __vbaObjSet
005b5795  mov edi, eax 
005b5797  mov eax, dword ptr [0x5e136c] 
005b579c  test eax, eax 
005b579e  jne 0x5b57b0 
005b57a0  push 0x5e136c 
005b57a5  push 0x40c8e8 
005b57aa  call dword ptr [0x5ea460] __vbaNew2
005b57b0  mov esi, dword ptr [0x5e136c] 
005b57b6  lea ebx, [ebp - 0x18] 
005b57b9  push ebx 
005b57ba  push 2 
005b57bc  sub esp, 0x10 
005b57bf  mov ecx, 8 
005b57c4  mov ebx, esp 
005b57c6  mov dword ptr [ebx], ecx 
005b57c8  mov dword ptr [ebp - 0x60], ecx 
005b57cb  mov ecx, dword ptr [ebp - 0x5c] 
005b57ce  mov eax, 0x4122cc 
005b57d3  mov dword ptr [ebx + 4], ecx 
005b57d6  mov dword ptr [ebp - 0x58], eax 
005b57d9  mov edx, dword ptr [esi] 
005b57db  mov dword ptr [ebx + 8], eax 
005b57de  mov eax, dword ptr [ebp - 0x54] 
005b57e1  push esi 
005b57e2  mov dword ptr [ebx + 0xc], eax 
005b57e5  call dword ptr [edx + 0x34] 
005b57e8  test eax, eax 
005b57ea  jge 0x5b57ff 
005b57ec  mov ebx, dword ptr [0x5ea324] 
005b57f2  push 0x34 
005b57f4  push 0x40c8d8 
005b57f9  push esi 
005b57fa  push eax 
005b57fb  call ebx 
005b57fd  jmp 0x5b5805 
005b57ff  mov ebx, dword ptr [0x5ea324] 
005b5805  mov eax, dword ptr [ebp - 0x18] 
005b5808  push eax 
005b5809  lea ecx, [ebp - 0x1c] 
005b580c  mov dword ptr [ebp - 0x18], 0 
005b5813  mov esi, dword ptr [edi] 
005b5815  push ecx 
005b5816  call dword ptr [0x5ea358] __vbaObjSet
005b581c  push eax 
005b581d  push edi 
005b581e  call dword ptr [esi + 0x5c] 
005b5821  test eax, eax 
005b5823  jge 0x5b5830 
005b5825  push 0x5c 
005b5827  push 0x40c980 
005b582c  push edi 
005b582d  push eax 
005b582e  call ebx 
005b5830  lea edx, [ebp - 0x20] 
005b5833  push edx 
005b5834  lea eax, [ebp - 0x1c] 
005b5837  push eax 
005b5838  push 2 
005b583a  call dword ptr [0x5ea300] __vbaFreeObjList
005b5840  mov eax, dword ptr [0x5e136c] 
005b5845  add esp, 0xc 
005b5848  test eax, eax 
005b584a  jne 0x5b5860 
005b584c  mov edi, dword ptr [0x5ea460] 
005b5852  push 0x5e136c 
005b5857  push 0x40c8e8 
005b585c  call edi 
005b585e  jmp 0x5b5866 
005b5860  mov edi, dword ptr [0x5ea460] 
005b5866  mov esi, dword ptr [0x5e136c] 
005b586c  mov ecx, dword ptr [esi] 
005b586e  lea edx, [ebp - 0x18] 
005b5871  push edx 
005b5872  push esi 
005b5873  call dword ptr [ecx + 0x28] 
005b5876  test eax, eax 
005b5878  jge 0x5b5885 
005b587a  push 0x28 
005b587c  push 0x40c8d8 
005b5881  push esi 
005b5882  push eax 
005b5883  call ebx 
005b5885  mov eax, dword ptr [ebp - 0x18] 
005b5888  push 0 
005b588a  push 0x40e224 
005b588f  push eax 
005b5890  lea ecx, [ebp - 0x30] 
005b5893  push ecx 
005b5894  mov dword ptr [ebp - 0x58], 1 
005b589b  mov dword ptr [ebp - 0x60], 2 
005b58a2  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005b58a8  add esp, 0x10 
005b58ab  push eax 
005b58ac  lea edx, [ebp - 0x60] 
005b58af  push edx 
005b58b0  lea eax, [ebp - 0x40] 
005b58b3  push eax 
005b58b4  call dword ptr [0x5ea2a8] __vbaVarSub
005b58ba  push eax 
005b58bb  call dword ptr [0x5ea450] __vbaI2Var
005b58c1  lea ecx, [ebp - 0x18] 
005b58c4  mov dword ptr [ebp - 0x14], eax 
005b58c7  call dword ptr [0x5ea514] __vbaFreeObj
005b58cd  lea ecx, [ebp - 0x30] 
005b58d0  call dword ptr [0x5ea2d8] __vbaFreeVar
005b58d6  mov eax, dword ptr [ebp - 0x14] 
005b58d9  xor ecx, ecx 
005b58db  cmp ax, cx 
005b58de  jl 0x5b5747 
005b58e4  mov eax, dword ptr [0x5e05d8] 
005b58e9  test eax, eax 
005b58eb  jne 0x5b58fe 
005b58ed  push 0x5e05d8 
005b58f2  push 0x403f60 
005b58f7  call edi 
005b58f9  mov eax, dword ptr [0x5e05d8] 
005b58fe  mov ecx, dword ptr [eax] 
005b5900  push eax 
005b5901  call dword ptr [ecx + 0x308] 
005b5907  push eax 
005b5908  lea edx, [ebp - 0x18] 
005b590b  push edx 
005b590c  call dword ptr [0x5ea358] __vbaObjSet
005b5912  lea ecx, [ebp - 0x1c] 
005b5915  mov esi, eax 
005b5917  mov eax, dword ptr [esi] 
005b5919  push ecx 
005b591a  push esi 
005b591b  call dword ptr [eax + 0x58] 
005b591e  test eax, eax 
005b5920  jge 0x5b592d 
005b5922  push 0x58 
005b5924  push 0x40c980 
005b5929  push esi 
005b592a  push eax 
005b592b  call ebx 
005b592d  mov eax, dword ptr [ebp - 0x1c] 
005b5930  mov dword ptr [ebp - 0x28], eax 
005b5933  mov eax, dword ptr [0x5e136c] 
005b5938  test eax, eax 
005b593a  lea edx, [ebp - 0x14] 
005b593d  mov ebx, 0x4002 
005b5942  mov dword ptr [ebp - 0x1c], 0 
005b5949  mov dword ptr [ebp - 0x30], 9 
005b5950  mov dword ptr [ebp - 0x58], edx 
005b5953  mov dword ptr [ebp - 0x60], ebx 
005b5956  jne 0x5b5964 
005b5958  push 0x5e136c 
005b595d  push 0x40c8e8 
005b5962  call edi 
005b5964  mov esi, dword ptr [0x5e136c] 
005b596a  mov eax, dword ptr [esi] 
005b596c  lea ecx, [ebp - 0x20] 
005b596f  push ecx 
005b5970  push esi 
005b5971  call dword ptr [eax + 0x28] 
005b5974  test eax, eax 
005b5976  jge 0x5b5987 
005b5978  push 0x28 
005b597a  push 0x40c8d8 
005b597f  push esi 
005b5980  push eax 
005b5981  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b5987  mov eax, dword ptr [ebp - 0x30] 
005b598a  mov ecx, dword ptr [ebp - 0x2c] 
005b598d  sub esp, 0x10 
005b5990  mov edx, esp 
005b5992  mov dword ptr [edx], eax 
005b5994  mov eax, dword ptr [ebp - 0x28] 
005b5997  mov dword ptr [edx + 4], ecx 
005b599a  mov ecx, dword ptr [ebp - 0x24] 
005b599d  mov dword ptr [edx + 8], eax 
005b59a0  mov eax, dword ptr [ebp - 0x60] 
005b59a3  mov dword ptr [edx + 0xc], ecx 
005b59a6  mov ecx, dword ptr [ebp - 0x5c] 
005b59a9  push 0x4122b4 
005b59ae  sub esp, 0x10 
005b59b1  mov edx, esp 
005b59b3  mov dword ptr [edx], eax 
005b59b5  mov eax, dword ptr [ebp - 0x58] 
005b59b8  mov dword ptr [edx + 4], ecx 
005b59bb  mov ecx, dword ptr [ebp - 0x54] 
005b59be  mov dword ptr [edx + 8], eax 
005b59c1  push 1 
005b59c3  mov dword ptr [edx + 0xc], ecx 
005b59c6  mov edx, dword ptr [ebp - 0x20] 
005b59c9  push 0 
005b59cb  push edx 
005b59cc  lea eax, [ebp - 0x50] 
005b59cf  push eax 
005b59d0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b59d6  add esp, 0x20 
005b59d9  push eax 
005b59da  call dword ptr [0x5ea3c4] __vbaObjVar
005b59e0  push eax 
005b59e1  call dword ptr [0x5ea334] __vbaLateMemSt
005b59e7  lea ecx, [ebp - 0x20] 
005b59ea  push ecx 
005b59eb  lea edx, [ebp - 0x18] 
005b59ee  push edx 
005b59ef  push 2 
005b59f1  call dword ptr [0x5ea300] __vbaFreeObjList
005b59f7  add esp, 0xc 
005b59fa  lea eax, [ebp - 0x50] 
005b59fd  push eax 
005b59fe  lea ecx, [ebp - 0x30] 
005b5a01  push ecx 
005b5a02  push 2 
005b5a04  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b5a0a  mov eax, dword ptr [0x5e136c] 
005b5a0f  add esp, 0xc 
005b5a12  test eax, eax 
005b5a14  lea edx, [ebp - 0x14] 
005b5a17  mov esi, 0x63 
005b5a1c  mov edi, 2 
005b5a21  mov dword ptr [ebp - 0x58], edx 
005b5a24  mov dword ptr [ebp - 0x60], ebx 
005b5a27  jne 0x5b5a39 
005b5a29  push 0x5e136c 
005b5a2e  push 0x40c8e8 
005b5a33  call dword ptr [0x5ea460] __vbaNew2
005b5a39  mov ebx, dword ptr [0x5e136c] 
005b5a3f  mov eax, dword ptr [ebx] 
005b5a41  lea ecx, [ebp - 0x18] 
005b5a44  push ecx 
005b5a45  push ebx 
005b5a46  call dword ptr [eax + 0x28] 
005b5a49  test eax, eax 
005b5a4b  jge 0x5b5a5c 
005b5a4d  push 0x28 
005b5a4f  push 0x40c8d8 
005b5a54  push ebx 
005b5a55  push eax 
005b5a56  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b5a5c  mov eax, dword ptr [ebp - 0x6c] 
005b5a5f  mov ecx, dword ptr [ebp - 0x64] 
005b5a62  sub esp, 0x10 
005b5a65  mov edx, esp 
005b5a67  mov dword ptr [edx], edi 
005b5a69  mov dword ptr [edx + 4], eax 
005b5a6c  mov eax, dword ptr [ebp - 0x60] 
005b5a6f  mov dword ptr [edx + 8], esi 
005b5a72  mov dword ptr [edx + 0xc], ecx 
005b5a75  mov ecx, dword ptr [ebp - 0x5c] 
005b5a78  push 0x40e230 
005b5a7d  sub esp, 0x10 
005b5a80  mov edx, esp 
005b5a82  mov dword ptr [edx], eax 
005b5a84  mov eax, dword ptr [ebp - 0x58] 
005b5a87  mov dword ptr [edx + 4], ecx 
005b5a8a  mov ecx, dword ptr [ebp - 0x54] 
005b5a8d  mov dword ptr [edx + 8], eax 
005b5a90  push 1 
005b5a92  mov dword ptr [edx + 0xc], ecx 
005b5a95  mov edx, dword ptr [ebp - 0x18] 
005b5a98  push 0 
005b5a9a  push edx 
005b5a9b  lea eax, [ebp - 0x40] 
005b5a9e  push eax 
005b5a9f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b5aa5  add esp, 0x20 
005b5aa8  push eax 
005b5aa9  call dword ptr [0x5ea3c4] __vbaObjVar
005b5aaf  push eax 
005b5ab0  call dword ptr [0x5ea334] __vbaLateMemSt
005b5ab6  lea ecx, [ebp - 0x18] 
005b5ab9  call dword ptr [0x5ea514] __vbaFreeObj
005b5abf  lea ecx, [ebp - 0x40] 
005b5ac2  call dword ptr [0x5ea2d8] __vbaFreeVar
005b5ac8  mov ebx, dword ptr [0x5ea324] 
005b5ace  mov edi, dword ptr [0x5ea460] 
005b5ad4  or eax, 0xffffffff 
005b5ad7  add ax, word ptr [ebp - 0x14] 
005b5adb  jo 0x5b5b34 
005b5add  mov dword ptr [ebp - 0x14], eax 
005b5ae0  jmp 0x5b58d9 
005b5ae5  lea ecx, [ebp - 0x20] 
005b5ae8  push ecx 
005b5ae9  lea edx, [ebp - 0x1c] 
005b5aec  push edx 
005b5aed  lea eax, [ebp - 0x18] 
005b5af0  push eax 
005b5af1  push 3 
005b5af3  call dword ptr [0x5ea300] __vbaFreeObjList
005b5af9  add esp, 0x10 
005b5afc  lea ecx, [ebp - 0x50] 
005b5aff  push ecx 
005b5b00  lea edx, [ebp - 0x40] 
005b5b03  push edx 
005b5b04  lea eax, [ebp - 0x30] 
005b5b07  push eax 
005b5b08  push 3 
005b5b0a  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b5b10  add esp, 0x10 
005b5b13  ret  
005b5b14  lea ecx, [ebp - 0x84] 
005b5b1a  jmp dword ptr [0x5ea510] __vbaFreeStr
005b5b20  ret  
005b5b21  mov ecx, dword ptr [ebp - 0x10] 
005b5b24  pop edi 
005b5b25  pop esi 
005b5b26  mov dword ptr fs:[0], ecx 
005b5b2d  pop ebx 
005b5b2e  mov esp, ebp 
005b5b30  pop ebp 
005b5b31  ret 4 
005b5b34  call dword ptr [0x5ea458] __vbaErrorOverflow
005b5b3a  nop  
005b5b3b  nop  
005b5b3c  nop  
005b5b3d  nop  
005b5b3e  nop  
005b5b3f  nop  
