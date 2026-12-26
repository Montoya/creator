00585490  push ebp 
00585491  mov ebp, esp 
00585493  sub esp, 0xc 
00585496  push 0x402376 
0058549b  mov eax, dword ptr fs:[0] 
005854a1  push eax 
005854a2  mov dword ptr fs:[0], esp 
005854a9  sub esp, 0x8c 
005854af  push ebx 
005854b0  push esi 
005854b1  push edi 
005854b2  mov edi, dword ptr [ebp + 8] 
005854b5  mov eax, edi 
005854b7  and edi, 0xfffffffe 
005854ba  mov ecx, dword ptr [edi] 
005854bc  mov dword ptr [ebp - 0xc], esp 
005854bf  and eax, 1 
005854c2  mov dword ptr [ebp - 8], 0x401778 
005854c9  push edi 
005854ca  mov dword ptr [ebp - 4], eax 
005854cd  mov dword ptr [ebp + 8], edi 
005854d0  call dword ptr [ecx + 4] 
005854d3  xor esi, esi 
005854d5  push 0x5e017c 
005854da  lea edx, [ebp - 0x64] 
005854dd  mov dword ptr [ebp - 0x64], esi 
005854e0  push edx 
005854e1  mov dword ptr [ebp - 0x1c], esi 
005854e4  mov dword ptr [ebp - 0x20], esi 
005854e7  mov dword ptr [ebp - 0x24], esi 
005854ea  mov dword ptr [ebp - 0x34], esi 
005854ed  mov dword ptr [ebp - 0x44], esi 
005854f0  mov dword ptr [ebp - 0x54], esi 
005854f3  mov dword ptr [ebp - 0x74], esi 
005854f6  mov dword ptr [ebp - 0x84], esi 
005854fc  mov dword ptr [ebp - 0x5c], 1 
00585503  mov dword ptr [ebp - 0x64], 0x8002 
0058550a  call dword ptr [0x5ea3c0] __vbaVarTstEq
00585510  test ax, ax 
00585513  je 0x5855ba 
00585519  mov eax, dword ptr [ebp + 0xc] 
0058551c  movsx eax, word ptr [eax] 
0058551f  cmp eax, 6 
00585522  ja 0x586827 
00585528  jmp dword ptr [eax*4 + 0x586880] 
0058552f  mov edx, 0x40ff8c 
00585534  jmp 0x58559a 
00585536  mov edx, 0x40ff9c 
0058553b  jmp 0x585550 
0058553d  mov edx, 0x40ffac 
00585542  jmp 0x585575 
00585544  mov edx, 0x40ffbc 
00585549  jmp 0x58559a 
0058554b  mov edx, 0x40ffbc 
00585550  lea ecx, [ebp - 0x20] 
00585553  call dword ptr [0x5ea474] __vbaStrCopy
00585559  lea edx, [ebp - 0x20] 
0058555c  push edx 
0058555d  call 0x5b0550 
00585562  lea ecx, [ebp - 0x20] 
00585565  call dword ptr [0x5ea510] __vbaFreeStr
0058556b  jmp 0x586827 
00585570  mov edx, 0x40fc60 
00585575  lea ecx, [ebp - 0x20] 
00585578  call dword ptr [0x5ea474] __vbaStrCopy
0058557e  lea eax, [ebp - 0x20] 
00585581  push eax 
00585582  call 0x5b0550 
00585587  lea ecx, [ebp - 0x20] 
0058558a  call dword ptr [0x5ea510] __vbaFreeStr
00585590  jmp 0x586827 
00585595  mov edx, 0x40ffcc 
0058559a  lea ecx, [ebp - 0x20] 
0058559d  call dword ptr [0x5ea474] __vbaStrCopy
005855a3  lea ecx, [ebp - 0x20] 
005855a6  push ecx 
005855a7  call 0x5b0550 
005855ac  lea ecx, [ebp - 0x20] 
005855af  call dword ptr [0x5ea510] __vbaFreeStr
005855b5  jmp 0x586827 
005855ba  cmp dword ptr [0x5e0574], esi 
005855c0  jne 0x5855d6 
005855c2  mov ebx, dword ptr [0x5ea460] 
005855c8  push 0x5e0574 
005855cd  push 0x402f1c 
005855d2  call ebx 
005855d4  jmp 0x5855dc 
005855d6  mov ebx, dword ptr [0x5ea460] 
005855dc  mov esi, dword ptr [0x5e0574] 
005855e2  mov edx, 0x5e03e8 
005855e7  lea ecx, [ebp - 0x34] 
005855ea  call dword ptr [0x5ea4d0] __vbaVarCopy
005855f0  mov edx, dword ptr [esi] 
005855f2  lea eax, [ebp - 0x34] 
005855f5  push eax 
005855f6  push esi 
005855f7  call dword ptr [edx + 0x6fc] 
005855fd  test eax, eax 
005855ff  jge 0x585613 
00585601  push 0x6fc 
00585606  push 0x40cbb8 
0058560b  push esi 
0058560c  push eax 
0058560d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00585613  lea ecx, [ebp - 0x34] 
00585616  call dword ptr [0x5ea2d8] __vbaFreeVar
0058561c  mov ecx, dword ptr [ebp + 0xc] 
0058561f  movsx eax, word ptr [ecx] 
00585622  cmp eax, 6 
00585625  ja 0x586827 
0058562b  jmp dword ptr [eax*4 + 0x58689c] 
00585632  mov eax, dword ptr [0x5e0588] 
00585637  test eax, eax 
00585639  jne 0x585647 
0058563b  push 0x5e0588 
00585640  push 0x4090f8 
00585645  call ebx 
00585647  mov esi, dword ptr [0x5e0588] 
0058564d  mov edx, dword ptr [esi] 
0058564f  lea eax, [ebp - 0x34] 
00585652  push eax 
00585653  push esi 
00585654  call dword ptr [edx + 0x754] 
0058565a  test eax, eax 
0058565c  jge 0x585670 
0058565e  push 0x754 
00585663  push 0x40cc9c 
00585668  push esi 
00585669  push eax 
0058566a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00585670  lea ecx, [ebp - 0x34] 
00585673  push ecx 
00585674  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058567a  mov dword ptr [ebp - 0x3c], eax 
0058567d  mov eax, 8 
00585682  mov dword ptr [ebp - 0x44], eax 
00585685  mov dword ptr [ebp - 0x64], eax 
00585688  mov eax, dword ptr [0x5e0588] 
0058568d  test eax, eax 
0058568f  mov dword ptr [ebp - 0x5c], 0x40ffdc 
00585696  jne 0x5856a9 
00585698  push 0x5e0588 
0058569d  push 0x4090f8 
005856a2  call ebx 
005856a4  mov eax, dword ptr [0x5e0588] 
005856a9  mov ecx, dword ptr [ebp - 0x44] 
005856ac  sub esp, 0x10 
005856af  mov edx, esp 
005856b1  mov dword ptr [edx], ecx 
005856b3  mov ecx, dword ptr [ebp - 0x40] 
005856b6  mov dword ptr [edx + 4], ecx 
005856b9  mov ecx, dword ptr [ebp - 0x3c] 
005856bc  mov dword ptr [edx + 8], ecx 
005856bf  mov ecx, dword ptr [ebp - 0x38] 
005856c2  mov dword ptr [edx + 0xc], ecx 
005856c5  mov ecx, dword ptr [ebp - 0x64] 
005856c8  sub esp, 0x10 
005856cb  mov edx, esp 
005856cd  mov dword ptr [edx], ecx 
005856cf  mov ecx, dword ptr [ebp - 0x60] 
005856d2  mov dword ptr [edx + 4], ecx 
005856d5  mov ecx, dword ptr [ebp - 0x5c] 
005856d8  mov dword ptr [edx + 8], ecx 
005856db  mov ecx, dword ptr [ebp - 0x58] 
005856de  push 2 
005856e0  push 0x1c 
005856e2  mov dword ptr [edx + 0xc], ecx 
005856e5  mov edx, dword ptr [eax] 
005856e7  push eax 
005856e8  call dword ptr [edx + 0x34c] 
005856ee  mov ebx, dword ptr [0x5ea358] 
005856f4  push eax 
005856f5  lea eax, [ebp - 0x24] 
005856f8  push eax 
005856f9  call ebx 
005856fb  push eax 
005856fc  lea ecx, [ebp - 0x54] 
005856ff  push ecx 
00585700  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00585706  add esp, 0x30 
00585709  push eax 
0058570a  call dword ptr [0x5ea4a0] __vbaI4Var
00585710  mov ecx, eax 
00585712  call dword ptr [0x5ea3c8] __vbaI2I4
00585718  mov edx, dword ptr [edi + 0x11c] 
0058571e  lea ecx, [ebp - 0x24] 
00585721  mov word ptr [edx], ax 
00585724  call dword ptr [0x5ea514] __vbaFreeObj
0058572a  lea eax, [ebp - 0x54] 
0058572d  push eax 
0058572e  lea ecx, [ebp - 0x44] 
00585731  push ecx 
00585732  lea edx, [ebp - 0x34] 
00585735  push edx 
00585736  push 3 
00585738  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058573e  mov eax, dword ptr [edi + 0x11c] 
00585744  mov cx, word ptr [eax] 
00585747  add esp, 0x10 
0058574a  add cx, 1 
0058574e  jo 0x5868b8 
00585754  mov word ptr [eax], cx 
00585757  mov edx, dword ptr [edi + 0x11c] 
0058575d  mov ax, word ptr [edx] 
00585760  lea ecx, [ebp - 0x64] 
00585763  push ecx 
00585764  lea edx, [edi + 0x8c] 
0058576a  push edx 
0058576b  mov word ptr [ebp - 0x5c], ax 
0058576f  mov dword ptr [ebp - 0x64], 0x8002 
00585776  call dword ptr [0x5ea2ac] __vbaVarTstGt
0058577c  test ax, ax 
0058577f  je 0x58578c 
00585781  mov eax, dword ptr [edi + 0x11c] 
00585787  mov word ptr [eax], 0 
0058578c  mov eax, dword ptr [0x5e0588] 
00585791  test eax, eax 
00585793  jne 0x5857a5 
00585795  push 0x5e0588 
0058579a  push 0x4090f8 
0058579f  call dword ptr [0x5ea460] __vbaNew2
005857a5  mov esi, dword ptr [0x5e0588] 
005857ab  mov ecx, dword ptr [esi] 
005857ad  lea edx, [ebp - 0x34] 
005857b0  push edx 
005857b1  push esi 
005857b2  call dword ptr [ecx + 0x754] 
005857b8  test eax, eax 
005857ba  jge 0x5857ce 
005857bc  push 0x754 
005857c1  push 0x40cc9c 
005857c6  push esi 
005857c7  push eax 
005857c8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005857ce  lea eax, [ebp - 0x34] 
005857d1  push eax 
005857d2  call dword ptr [0x5ea2e8] __vbaStrVarMove
005857d8  mov ecx, dword ptr [edi + 0x11c] 
005857de  mov dword ptr [ebp - 0x3c], eax 
005857e1  mov eax, 8 
005857e6  mov dword ptr [ebp - 0x44], eax 
005857e9  mov dword ptr [ebp - 0x5c], 0x40ffdc 
005857f0  mov dword ptr [ebp - 0x64], eax 
005857f3  movsx esi, word ptr [ecx] 
005857f6  mov edi, 3 
005857fb  jmp 0x586300 
00585800  mov eax, dword ptr [0x5e0588] 
00585805  test eax, eax 
00585807  jne 0x585815 
00585809  push 0x5e0588 
0058580e  push 0x4090f8 
00585813  call ebx 
00585815  mov esi, dword ptr [0x5e0588] 
0058581b  mov eax, dword ptr [esi] 
0058581d  lea ecx, [ebp - 0x34] 
00585820  push ecx 
00585821  push esi 
00585822  call dword ptr [eax + 0x754] 
00585828  test eax, eax 
0058582a  jge 0x58583e 
0058582c  push 0x754 
00585831  push 0x40cc9c 
00585836  push esi 
00585837  push eax 
00585838  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058583e  lea edx, [ebp - 0x34] 
00585841  push edx 
00585842  call dword ptr [0x5ea2e8] __vbaStrVarMove
00585848  mov dword ptr [ebp - 0x3c], eax 
0058584b  mov eax, 8 
00585850  mov dword ptr [ebp - 0x44], eax 
00585853  mov dword ptr [ebp - 0x64], eax 
00585856  mov eax, dword ptr [0x5e0588] 
0058585b  test eax, eax 
0058585d  mov dword ptr [ebp - 0x5c], 0x40ffec 
00585864  jne 0x585877 
00585866  push 0x5e0588 
0058586b  push 0x4090f8 
00585870  call ebx 
00585872  mov eax, dword ptr [0x5e0588] 
00585877  mov edx, dword ptr [ebp - 0x44] 
0058587a  sub esp, 0x10 
0058587d  mov ecx, esp 
0058587f  mov dword ptr [ecx], edx 
00585881  mov edx, dword ptr [ebp - 0x40] 
00585884  mov dword ptr [ecx + 4], edx 
00585887  mov edx, dword ptr [ebp - 0x3c] 
0058588a  mov dword ptr [ecx + 8], edx 
0058588d  mov edx, dword ptr [ebp - 0x38] 
00585890  mov dword ptr [ecx + 0xc], edx 
00585893  mov edx, dword ptr [ebp - 0x64] 
00585896  sub esp, 0x10 
00585899  mov ecx, esp 
0058589b  mov dword ptr [ecx], edx 
0058589d  mov edx, dword ptr [ebp - 0x60] 
005858a0  mov dword ptr [ecx + 4], edx 
005858a3  mov edx, dword ptr [ebp - 0x5c] 
005858a6  mov dword ptr [ecx + 8], edx 
005858a9  mov edx, dword ptr [ebp - 0x58] 
005858ac  push 2 
005858ae  push 0x1c 
005858b0  mov dword ptr [ecx + 0xc], edx 
005858b3  mov ecx, dword ptr [eax] 
005858b5  push eax 
005858b6  call dword ptr [ecx + 0x34c] 
005858bc  push eax 
005858bd  lea edx, [ebp - 0x24] 
005858c0  push edx 
005858c1  call dword ptr [0x5ea358] __vbaObjSet
005858c7  push eax 
005858c8  lea eax, [ebp - 0x54] 
005858cb  push eax 
005858cc  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005858d2  add esp, 0x30 
005858d5  push eax 
005858d6  call dword ptr [0x5ea4a0] __vbaI4Var
005858dc  lea ecx, [ebp - 0x24] 
005858df  mov dword ptr [ebp - 0x1c], eax 
005858e2  call dword ptr [0x5ea514] __vbaFreeObj
005858e8  lea ecx, [ebp - 0x54] 
005858eb  push ecx 
005858ec  lea edx, [ebp - 0x44] 
005858ef  push edx 
005858f0  lea eax, [ebp - 0x34] 
005858f3  push eax 
005858f4  push 3 
005858f6  call dword ptr [0x5ea2f0] __vbaFreeVarList
005858fc  mov ecx, dword ptr [ebp - 0x1c] 
005858ff  add esp, 0x10 
00585902  lea edx, [ebp - 0x64] 
00585905  push edx 
00585906  add edi, 0xbc 
0058590c  push edi 
0058590d  mov dword ptr [ebp - 0x5c], ecx 
00585910  mov dword ptr [ebp - 0x64], 0x8003 
00585917  call dword ptr [0x5ea3c0] __vbaVarTstEq
0058591d  test ax, ax 
00585920  je 0x58592b 
00585922  mov dword ptr [ebp - 0x1c], 0 
00585929  jmp 0x58593a 
0058592b  mov eax, dword ptr [ebp - 0x1c] 
0058592e  add eax, 1 
00585931  jo 0x5868b8 
00585937  mov dword ptr [ebp - 0x1c], eax 
0058593a  mov eax, dword ptr [0x5e0588] 
0058593f  test eax, eax 
00585941  jne 0x58594f 
00585943  push 0x5e0588 
00585948  push 0x4090f8 
0058594d  call ebx 
0058594f  mov esi, dword ptr [0x5e0588] 
00585955  mov ecx, dword ptr [esi] 
00585957  lea edx, [ebp - 0x34] 
0058595a  push edx 
0058595b  push esi 
0058595c  call dword ptr [ecx + 0x754] 
00585962  test eax, eax 
00585964  jge 0x585978 
00585966  push 0x754 
0058596b  push 0x40cc9c 
00585970  push esi 
00585971  push eax 
00585972  call dword ptr [0x5ea324] __vbaHresultCheckObj
00585978  lea eax, [ebp - 0x34] 
0058597b  push eax 
0058597c  call dword ptr [0x5ea2e8] __vbaStrVarMove
00585982  mov esi, dword ptr [ebp - 0x1c] 
00585985  cmp esi, 0x29 
00585988  mov dword ptr [ebp - 0x4c], eax 
0058598b  mov dword ptr [ebp - 0x54], 8 
00585992  mov ebx, 0x40ffec 
00585997  jb 0x58599f 
00585999  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
0058599f  mov ecx, dword ptr [ebp + 8] 
005859a2  mov edx, dword ptr [ecx + 0x58] 
005859a5  push 2 
005859a7  lea eax, [edx + esi*4] 
005859aa  lea ecx, [ebp - 0x64] 
005859ad  push ecx 
005859ae  lea edx, [ebp - 0x44] 
005859b1  push edx 
005859b2  mov dword ptr [ebp - 0x5c], eax 
005859b5  mov dword ptr [ebp - 0x64], 0x4008 
005859bc  call dword ptr [0x5ea4d8] rtcLeftCharVar
005859c2  lea eax, [ebp - 0x44] 
005859c5  push eax 
005859c6  lea ecx, [ebp - 0x20] 
005859c9  push ecx 
005859ca  call dword ptr [0x5ea444] __vbaStrVarVal
005859d0  push eax 
005859d1  call dword ptr [0x5ea518] rtcR8ValFromBstr
005859d7  call dword ptr [0x5ea4cc] __vbaFpI4
005859dd  mov esi, eax 
005859df  mov eax, dword ptr [0x5e0588] 
005859e4  test eax, eax 
005859e6  mov edi, 3 
005859eb  jne 0x585a02 
005859ed  push 0x5e0588 
005859f2  push 0x4090f8 
005859f7  call dword ptr [0x5ea460] __vbaNew2
005859fd  mov eax, dword ptr [0x5e0588] 
00585a02  mov ecx, dword ptr [ebp - 0x54] 
00585a05  sub esp, 0x10 
00585a08  mov edx, esp 
00585a0a  mov dword ptr [edx], ecx 
00585a0c  mov ecx, dword ptr [ebp - 0x50] 
00585a0f  mov dword ptr [edx + 4], ecx 
00585a12  mov ecx, dword ptr [ebp - 0x4c] 
00585a15  mov dword ptr [edx + 8], ecx 
00585a18  mov ecx, dword ptr [ebp - 0x48] 
00585a1b  mov dword ptr [edx + 0xc], ecx 
00585a1e  sub esp, 0x10 
00585a21  mov edx, esp 
00585a23  mov ecx, 8 
00585a28  mov dword ptr [edx], ecx 
00585a2a  mov ecx, dword ptr [ebp - 0x70] 
00585a2d  mov dword ptr [edx + 4], ecx 
00585a30  mov ecx, dword ptr [ebp - 0x80] 
00585a33  mov dword ptr [edx + 8], ebx 
00585a36  mov ebx, dword ptr [ebp - 0x68] 
00585a39  mov dword ptr [edx + 0xc], ebx 
00585a3c  sub esp, 0x10 
00585a3f  mov edx, esp 
00585a41  mov dword ptr [edx], edi 
00585a43  mov dword ptr [edx + 4], ecx 
00585a46  mov ecx, dword ptr [ebp - 0x78] 
00585a49  push 3 
00585a4b  mov dword ptr [edx + 8], esi 
00585a4e  push 0x1d 
00585a50  mov dword ptr [edx + 0xc], ecx 
00585a53  mov edx, dword ptr [eax] 
00585a55  push eax 
00585a56  call dword ptr [edx + 0x34c] 
00585a5c  push eax 
00585a5d  lea eax, [ebp - 0x24] 
00585a60  push eax 
00585a61  call dword ptr [0x5ea358] __vbaObjSet
00585a67  push eax 
00585a68  call dword ptr [0x5ea2e4] __vbaLateIdCall
00585a6e  add esp, 0x3c 
00585a71  lea ecx, [ebp - 0x20] 
00585a74  call dword ptr [0x5ea510] __vbaFreeStr
00585a7a  lea ecx, [ebp - 0x24] 
00585a7d  call dword ptr [0x5ea514] __vbaFreeObj
00585a83  lea ecx, [ebp - 0x54] 
00585a86  push ecx 
00585a87  lea edx, [ebp - 0x34] 
00585a8a  push edx 
00585a8b  lea eax, [ebp - 0x44] 
00585a8e  push eax 
00585a8f  push 3 
00585a91  call dword ptr [0x5ea2f0] __vbaFreeVarList
00585a97  mov eax, dword ptr [0x5e0588] 
00585a9c  add esp, 0x10 
00585a9f  test eax, eax 
00585aa1  jne 0x585ab3 
00585aa3  push 0x5e0588 
00585aa8  push 0x4090f8 
00585aad  call dword ptr [0x5ea460] __vbaNew2
00585ab3  mov esi, dword ptr [0x5e0588] 
00585ab9  mov ecx, dword ptr [esi] 
00585abb  lea edx, [ebp - 0x34] 
00585abe  push edx 
00585abf  push esi 
00585ac0  call dword ptr [ecx + 0x754] 
00585ac6  test eax, eax 
00585ac8  jge 0x585adc 
00585aca  push 0x754 
00585acf  push 0x40cc9c 
00585ad4  push esi 
00585ad5  push eax 
00585ad6  call dword ptr [0x5ea324] __vbaHresultCheckObj
00585adc  lea eax, [ebp - 0x34] 
00585adf  push eax 
00585ae0  call dword ptr [0x5ea2e8] __vbaStrVarMove
00585ae6  mov esi, dword ptr [ebp - 0x1c] 
00585ae9  cmp esi, 0x29 
00585aec  mov dword ptr [ebp - 0x4c], eax 
00585aef  mov eax, 8 
00585af4  mov dword ptr [ebp - 0x54], eax 
00585af7  mov dword ptr [ebp - 0x74], eax 
00585afa  jb 0x585b02 
00585afc  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
00585b02  mov ecx, dword ptr [ebp + 8] 
00585b05  mov edx, dword ptr [ecx + 0x58] 
00585b08  push 2 
00585b0a  lea eax, [edx + esi*4] 
00585b0d  lea ecx, [ebp - 0x64] 
00585b10  push ecx 
00585b11  lea edx, [ebp - 0x44] 
00585b14  push edx 
00585b15  mov dword ptr [ebp - 0x5c], eax 
00585b18  mov dword ptr [ebp - 0x64], 0x4008 
00585b1f  call dword ptr [0x5ea4f4] rtcRightCharVar
00585b25  lea eax, [ebp - 0x44] 
00585b28  push eax 
00585b29  lea ecx, [ebp - 0x20] 
00585b2c  push ecx 
00585b2d  call dword ptr [0x5ea444] __vbaStrVarVal
00585b33  push eax 
00585b34  call dword ptr [0x5ea518] rtcR8ValFromBstr
00585b3a  call dword ptr [0x5ea4cc] __vbaFpI4
00585b40  mov esi, eax 
00585b42  mov eax, dword ptr [0x5e0588] 
00585b47  test eax, eax 
00585b49  mov edi, 3 
00585b4e  jne 0x585b65 
00585b50  push 0x5e0588 
00585b55  push 0x4090f8 
00585b5a  call dword ptr [0x5ea460] __vbaNew2
00585b60  mov eax, dword ptr [0x5e0588] 
00585b65  mov ecx, dword ptr [ebp - 0x54] 
00585b68  sub esp, 0x10 
00585b6b  mov edx, esp 
00585b6d  mov dword ptr [edx], ecx 
00585b6f  mov ecx, dword ptr [ebp - 0x50] 
00585b72  mov dword ptr [edx + 4], ecx 
00585b75  mov ecx, dword ptr [ebp - 0x4c] 
00585b78  mov dword ptr [edx + 8], ecx 
00585b7b  mov ecx, dword ptr [ebp - 0x48] 
00585b7e  mov dword ptr [edx + 0xc], ecx 
00585b81  mov ecx, dword ptr [ebp - 0x74] 
00585b84  sub esp, 0x10 
00585b87  mov edx, esp 
00585b89  mov dword ptr [edx], ecx 
00585b8b  mov ecx, dword ptr [ebp - 0x70] 
00585b8e  mov dword ptr [edx + 4], ecx 
00585b91  mov ecx, 0x41000c 
00585b96  jmp 0x585f31 
00585b9b  mov eax, dword ptr [0x5e0588] 
00585ba0  test eax, eax 
00585ba2  jne 0x585bb0 
00585ba4  push 0x5e0588 
00585ba9  push 0x4090f8 
00585bae  call ebx 
00585bb0  mov esi, dword ptr [0x5e0588] 
00585bb6  mov ecx, dword ptr [esi] 
00585bb8  lea edx, [ebp - 0x34] 
00585bbb  push edx 
00585bbc  push esi 
00585bbd  call dword ptr [ecx + 0x754] 
00585bc3  test eax, eax 
00585bc5  jge 0x585bd9 
00585bc7  push 0x754 
00585bcc  push 0x40cc9c 
00585bd1  push esi 
00585bd2  push eax 
00585bd3  call dword ptr [0x5ea324] __vbaHresultCheckObj
00585bd9  lea eax, [ebp - 0x34] 
00585bdc  push eax 
00585bdd  call dword ptr [0x5ea2e8] __vbaStrVarMove
00585be3  mov dword ptr [ebp - 0x3c], eax 
00585be6  mov eax, 8 
00585beb  mov dword ptr [ebp - 0x44], eax 
00585bee  mov dword ptr [ebp - 0x64], eax 
00585bf1  mov eax, dword ptr [0x5e0588] 
00585bf6  test eax, eax 
00585bf8  mov dword ptr [ebp - 0x5c], 0x410028 
00585bff  jne 0x585c12 
00585c01  push 0x5e0588 
00585c06  push 0x4090f8 
00585c0b  call ebx 
00585c0d  mov eax, dword ptr [0x5e0588] 
00585c12  mov edx, dword ptr [ebp - 0x44] 
00585c15  sub esp, 0x10 
00585c18  mov ecx, esp 
00585c1a  mov dword ptr [ecx], edx 
00585c1c  mov edx, dword ptr [ebp - 0x40] 
00585c1f  mov dword ptr [ecx + 4], edx 
00585c22  mov edx, dword ptr [ebp - 0x3c] 
00585c25  mov dword ptr [ecx + 8], edx 
00585c28  mov edx, dword ptr [ebp - 0x38] 
00585c2b  mov dword ptr [ecx + 0xc], edx 
00585c2e  mov edx, dword ptr [ebp - 0x64] 
00585c31  sub esp, 0x10 
00585c34  mov ecx, esp 
00585c36  mov dword ptr [ecx], edx 
00585c38  mov edx, dword ptr [ebp - 0x60] 
00585c3b  mov dword ptr [ecx + 4], edx 
00585c3e  mov edx, dword ptr [ebp - 0x5c] 
00585c41  mov dword ptr [ecx + 8], edx 
00585c44  mov edx, dword ptr [ebp - 0x58] 
00585c47  push 2 
00585c49  push 0x1c 
00585c4b  mov dword ptr [ecx + 0xc], edx 
00585c4e  mov ecx, dword ptr [eax] 
00585c50  push eax 
00585c51  call dword ptr [ecx + 0x34c] 
00585c57  push eax 
00585c58  lea edx, [ebp - 0x24] 
00585c5b  push edx 
00585c5c  call dword ptr [0x5ea358] __vbaObjSet
00585c62  push eax 
00585c63  lea eax, [ebp - 0x54] 
00585c66  push eax 
00585c67  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00585c6d  add esp, 0x30 
00585c70  push eax 
00585c71  call dword ptr [0x5ea4a0] __vbaI4Var
00585c77  lea ecx, [ebp - 0x24] 
00585c7a  mov dword ptr [ebp - 0x1c], eax 
00585c7d  call dword ptr [0x5ea514] __vbaFreeObj
00585c83  lea ecx, [ebp - 0x54] 
00585c86  push ecx 
00585c87  lea edx, [ebp - 0x44] 
00585c8a  push edx 
00585c8b  lea eax, [ebp - 0x34] 
00585c8e  push eax 
00585c8f  push 3 
00585c91  call dword ptr [0x5ea2f0] __vbaFreeVarList
00585c97  mov ecx, dword ptr [ebp - 0x1c] 
00585c9a  add esp, 0x10 
00585c9d  lea edx, [ebp - 0x64] 
00585ca0  push edx 
00585ca1  add edi, 0xac 
00585ca7  push edi 
00585ca8  mov dword ptr [ebp - 0x5c], ecx 
00585cab  mov dword ptr [ebp - 0x64], 0x8003 
00585cb2  call dword ptr [0x5ea3c0] __vbaVarTstEq
00585cb8  test ax, ax 
00585cbb  je 0x585cc6 
00585cbd  mov dword ptr [ebp - 0x1c], 0 
00585cc4  jmp 0x585cd5 
00585cc6  mov eax, dword ptr [ebp - 0x1c] 
00585cc9  add eax, 1 
00585ccc  jo 0x5868b8 
00585cd2  mov dword ptr [ebp - 0x1c], eax 
00585cd5  mov eax, dword ptr [0x5e0588] 
00585cda  test eax, eax 
00585cdc  jne 0x585cea 
00585cde  push 0x5e0588 
00585ce3  push 0x4090f8 
00585ce8  call ebx 
00585cea  mov esi, dword ptr [0x5e0588] 
00585cf0  mov ecx, dword ptr [esi] 
00585cf2  lea edx, [ebp - 0x34] 
00585cf5  push edx 
00585cf6  push esi 
00585cf7  call dword ptr [ecx + 0x754] 
00585cfd  test eax, eax 
00585cff  jge 0x585d13 
00585d01  push 0x754 
00585d06  push 0x40cc9c 
00585d0b  push esi 
00585d0c  push eax 
00585d0d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00585d13  lea eax, [ebp - 0x34] 
00585d16  push eax 
00585d17  call dword ptr [0x5ea2e8] __vbaStrVarMove
00585d1d  mov esi, dword ptr [ebp - 0x1c] 
00585d20  cmp esi, 0x1f 
00585d23  mov dword ptr [ebp - 0x4c], eax 
00585d26  mov dword ptr [ebp - 0x54], 8 
00585d2d  mov ebx, 0x410028 
00585d32  jb 0x585d3a 
00585d34  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
00585d3a  mov ecx, dword ptr [ebp + 8] 
00585d3d  mov edx, dword ptr [ecx + 0x40] 
00585d40  push 2 
00585d42  lea eax, [edx + esi*4] 
00585d45  lea ecx, [ebp - 0x64] 
00585d48  push ecx 
00585d49  lea edx, [ebp - 0x44] 
00585d4c  push edx 
00585d4d  mov dword ptr [ebp - 0x5c], eax 
00585d50  mov dword ptr [ebp - 0x64], 0x4008 
00585d57  call dword ptr [0x5ea4d8] rtcLeftCharVar
00585d5d  lea eax, [ebp - 0x44] 
00585d60  push eax 
00585d61  lea ecx, [ebp - 0x20] 
00585d64  push ecx 
00585d65  call dword ptr [0x5ea444] __vbaStrVarVal
00585d6b  push eax 
00585d6c  call dword ptr [0x5ea518] rtcR8ValFromBstr
00585d72  call dword ptr [0x5ea4cc] __vbaFpI4
00585d78  mov esi, eax 
00585d7a  mov eax, dword ptr [0x5e0588] 
00585d7f  test eax, eax 
00585d81  mov edi, 3 
00585d86  jne 0x585d9d 
00585d88  push 0x5e0588 
00585d8d  push 0x4090f8 
00585d92  call dword ptr [0x5ea460] __vbaNew2
00585d98  mov eax, dword ptr [0x5e0588] 
00585d9d  mov ecx, dword ptr [ebp - 0x54] 
00585da0  sub esp, 0x10 
00585da3  mov edx, esp 
00585da5  mov dword ptr [edx], ecx 
00585da7  mov ecx, dword ptr [ebp - 0x50] 
00585daa  mov dword ptr [edx + 4], ecx 
00585dad  mov ecx, dword ptr [ebp - 0x4c] 
00585db0  mov dword ptr [edx + 8], ecx 
00585db3  mov ecx, dword ptr [ebp - 0x48] 
00585db6  mov dword ptr [edx + 0xc], ecx 
00585db9  sub esp, 0x10 
00585dbc  mov edx, esp 
00585dbe  mov ecx, 8 
00585dc3  mov dword ptr [edx], ecx 
00585dc5  mov ecx, dword ptr [ebp - 0x70] 
00585dc8  mov dword ptr [edx + 4], ecx 
00585dcb  mov ecx, dword ptr [ebp - 0x80] 
00585dce  mov dword ptr [edx + 8], ebx 
00585dd1  mov ebx, dword ptr [ebp - 0x68] 
00585dd4  mov dword ptr [edx + 0xc], ebx 
00585dd7  sub esp, 0x10 
00585dda  mov edx, esp 
00585ddc  mov dword ptr [edx], edi 
00585dde  mov dword ptr [edx + 4], ecx 
00585de1  mov ecx, dword ptr [ebp - 0x78] 
00585de4  push 3 
00585de6  mov dword ptr [edx + 8], esi 
00585de9  push 0x1d 
00585deb  mov dword ptr [edx + 0xc], ecx 
00585dee  mov edx, dword ptr [eax] 
00585df0  push eax 
00585df1  call dword ptr [edx + 0x34c] 
00585df7  push eax 
00585df8  lea eax, [ebp - 0x24] 
00585dfb  push eax 
00585dfc  call dword ptr [0x5ea358] __vbaObjSet
00585e02  push eax 
00585e03  call dword ptr [0x5ea2e4] __vbaLateIdCall
00585e09  add esp, 0x3c 
00585e0c  lea ecx, [ebp - 0x20] 
00585e0f  call dword ptr [0x5ea510] __vbaFreeStr
00585e15  lea ecx, [ebp - 0x24] 
00585e18  call dword ptr [0x5ea514] __vbaFreeObj
00585e1e  lea ecx, [ebp - 0x54] 
00585e21  push ecx 
00585e22  lea edx, [ebp - 0x34] 
00585e25  push edx 
00585e26  lea eax, [ebp - 0x44] 
00585e29  push eax 
00585e2a  push 3 
00585e2c  call dword ptr [0x5ea2f0] __vbaFreeVarList
00585e32  mov eax, dword ptr [0x5e0588] 
00585e37  add esp, 0x10 
00585e3a  test eax, eax 
00585e3c  jne 0x585e4e 
00585e3e  push 0x5e0588 
00585e43  push 0x4090f8 
00585e48  call dword ptr [0x5ea460] __vbaNew2
00585e4e  mov esi, dword ptr [0x5e0588] 
00585e54  mov ecx, dword ptr [esi] 
00585e56  lea edx, [ebp - 0x34] 
00585e59  push edx 
00585e5a  push esi 
00585e5b  call dword ptr [ecx + 0x754] 
00585e61  test eax, eax 
00585e63  jge 0x585e77 
00585e65  push 0x754 
00585e6a  push 0x40cc9c 
00585e6f  push esi 
00585e70  push eax 
00585e71  call dword ptr [0x5ea324] __vbaHresultCheckObj
00585e77  lea eax, [ebp - 0x34] 
00585e7a  push eax 
00585e7b  call dword ptr [0x5ea2e8] __vbaStrVarMove
00585e81  mov esi, dword ptr [ebp - 0x1c] 
00585e84  cmp esi, 0x1f 
00585e87  mov dword ptr [ebp - 0x4c], eax 
00585e8a  mov eax, 8 
00585e8f  mov dword ptr [ebp - 0x54], eax 
00585e92  mov dword ptr [ebp - 0x74], eax 
00585e95  jb 0x585e9d 
00585e97  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
00585e9d  mov ecx, dword ptr [ebp + 8] 
00585ea0  mov edx, dword ptr [ecx + 0x40] 
00585ea3  push 2 
00585ea5  lea eax, [edx + esi*4] 
00585ea8  lea ecx, [ebp - 0x64] 
00585eab  push ecx 
00585eac  lea edx, [ebp - 0x44] 
00585eaf  push edx 
00585eb0  mov dword ptr [ebp - 0x5c], eax 
00585eb3  mov dword ptr [ebp - 0x64], 0x4008 
00585eba  call dword ptr [0x5ea4f4] rtcRightCharVar
00585ec0  lea eax, [ebp - 0x44] 
00585ec3  push eax 
00585ec4  lea ecx, [ebp - 0x20] 
00585ec7  push ecx 
00585ec8  call dword ptr [0x5ea444] __vbaStrVarVal
00585ece  push eax 
00585ecf  call dword ptr [0x5ea518] rtcR8ValFromBstr
00585ed5  call dword ptr [0x5ea4cc] __vbaFpI4
00585edb  mov esi, eax 
00585edd  mov eax, dword ptr [0x5e0588] 
00585ee2  test eax, eax 
00585ee4  mov edi, 3 
00585ee9  jne 0x585f00 
00585eeb  push 0x5e0588 
00585ef0  push 0x4090f8 
00585ef5  call dword ptr [0x5ea460] __vbaNew2
00585efb  mov eax, dword ptr [0x5e0588] 
00585f00  mov ecx, dword ptr [ebp - 0x54] 
00585f03  sub esp, 0x10 
00585f06  mov edx, esp 
00585f08  mov dword ptr [edx], ecx 
00585f0a  mov ecx, dword ptr [ebp - 0x50] 
00585f0d  mov dword ptr [edx + 4], ecx 
00585f10  mov ecx, dword ptr [ebp - 0x4c] 
00585f13  mov dword ptr [edx + 8], ecx 
00585f16  mov ecx, dword ptr [ebp - 0x48] 
00585f19  mov dword ptr [edx + 0xc], ecx 
00585f1c  mov ecx, dword ptr [ebp - 0x74] 
00585f1f  sub esp, 0x10 
00585f22  mov edx, esp 
00585f24  mov dword ptr [edx], ecx 
00585f26  mov ecx, dword ptr [ebp - 0x70] 
00585f29  mov dword ptr [edx + 4], ecx 
00585f2c  mov ecx, 0x410044 
00585f31  mov dword ptr [edx + 8], ecx 
00585f34  mov ecx, dword ptr [ebp - 0x80] 
00585f37  mov dword ptr [edx + 0xc], ebx 
00585f3a  sub esp, 0x10 
00585f3d  mov edx, esp 
00585f3f  mov dword ptr [edx], edi 
00585f41  mov dword ptr [edx + 4], ecx 
00585f44  mov ecx, dword ptr [ebp - 0x78] 
00585f47  push 3 
00585f49  mov dword ptr [edx + 8], esi 
00585f4c  push 0x1d 
00585f4e  mov dword ptr [edx + 0xc], ecx 
00585f51  mov edx, dword ptr [eax] 
00585f53  push eax 
00585f54  call dword ptr [edx + 0x34c] 
00585f5a  push eax 
00585f5b  lea eax, [ebp - 0x24] 
00585f5e  push eax 
00585f5f  call dword ptr [0x5ea358] __vbaObjSet
00585f65  push eax 
00585f66  call dword ptr [0x5ea2e4] __vbaLateIdCall
00585f6c  add esp, 0x3c 
00585f6f  lea ecx, [ebp - 0x20] 
00585f72  call dword ptr [0x5ea510] __vbaFreeStr
00585f78  lea ecx, [ebp - 0x24] 
00585f7b  call dword ptr [0x5ea514] __vbaFreeObj
00585f81  lea ecx, [ebp - 0x54] 
00585f84  push ecx 
00585f85  lea edx, [ebp - 0x34] 
00585f88  push edx 
00585f89  lea eax, [ebp - 0x44] 
00585f8c  push eax 
00585f8d  push 3 
00585f8f  call dword ptr [0x5ea2f0] __vbaFreeVarList
00585f95  add esp, 0x10 
00585f98  mov dword ptr [ebp - 0x1c], 0 
00585f9f  jmp 0x586827 
00585fa4  mov eax, dword ptr [0x5e0588] 
00585fa9  test eax, eax 
00585fab  jne 0x585fb9 
00585fad  push 0x5e0588 
00585fb2  push 0x4090f8 
00585fb7  call ebx 
00585fb9  mov esi, dword ptr [0x5e0588] 
00585fbf  mov ecx, dword ptr [esi] 
00585fc1  lea edx, [ebp - 0x34] 
00585fc4  push edx 
00585fc5  push esi 
00585fc6  call dword ptr [ecx + 0x754] 
00585fcc  test eax, eax 
00585fce  jge 0x585fe2 
00585fd0  push 0x754 
00585fd5  push 0x40cc9c 
00585fda  push esi 
00585fdb  push eax 
00585fdc  call dword ptr [0x5ea324] __vbaHresultCheckObj
00585fe2  lea eax, [ebp - 0x34] 
00585fe5  push eax 
00585fe6  call dword ptr [0x5ea2e8] __vbaStrVarMove
00585fec  mov dword ptr [ebp - 0x3c], eax 
00585fef  mov eax, 8 
00585ff4  mov dword ptr [ebp - 0x44], eax 
00585ff7  mov dword ptr [ebp - 0x64], eax 
00585ffa  mov eax, dword ptr [0x5e0588] 
00585fff  test eax, eax 
00586001  mov dword ptr [ebp - 0x5c], 0x410060 
00586008  jne 0x58601b 
0058600a  push 0x5e0588 
0058600f  push 0x4090f8 
00586014  call ebx 
00586016  mov eax, dword ptr [0x5e0588] 
0058601b  mov edx, dword ptr [ebp - 0x44] 
0058601e  sub esp, 0x10 
00586021  mov ecx, esp 
00586023  mov dword ptr [ecx], edx 
00586025  mov edx, dword ptr [ebp - 0x40] 
00586028  mov dword ptr [ecx + 4], edx 
0058602b  mov edx, dword ptr [ebp - 0x3c] 
0058602e  mov dword ptr [ecx + 8], edx 
00586031  mov edx, dword ptr [ebp - 0x38] 
00586034  mov dword ptr [ecx + 0xc], edx 
00586037  mov edx, dword ptr [ebp - 0x64] 
0058603a  sub esp, 0x10 
0058603d  mov ecx, esp 
0058603f  mov dword ptr [ecx], edx 
00586041  mov edx, dword ptr [ebp - 0x60] 
00586044  mov dword ptr [ecx + 4], edx 
00586047  mov edx, dword ptr [ebp - 0x5c] 
0058604a  mov dword ptr [ecx + 8], edx 
0058604d  mov edx, dword ptr [ebp - 0x58] 
00586050  push 2 
00586052  push 0x1c 
00586054  mov dword ptr [ecx + 0xc], edx 
00586057  mov ecx, dword ptr [eax] 
00586059  push eax 
0058605a  call dword ptr [ecx + 0x34c] 
00586060  mov ebx, dword ptr [0x5ea358] 
00586066  push eax 
00586067  lea edx, [ebp - 0x24] 
0058606a  push edx 
0058606b  call ebx 
0058606d  push eax 
0058606e  lea eax, [ebp - 0x54] 
00586071  push eax 
00586072  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00586078  add esp, 0x30 
0058607b  push eax 
0058607c  call dword ptr [0x5ea4a0] __vbaI4Var
00586082  lea ecx, [ebp - 0x24] 
00586085  mov dword ptr [ebp - 0x1c], eax 
00586088  call dword ptr [0x5ea514] __vbaFreeObj
0058608e  lea ecx, [ebp - 0x54] 
00586091  push ecx 
00586092  lea edx, [ebp - 0x44] 
00586095  push edx 
00586096  lea eax, [ebp - 0x34] 
00586099  push eax 
0058609a  push 3 
0058609c  call dword ptr [0x5ea2f0] __vbaFreeVarList
005860a2  mov ecx, dword ptr [ebp - 0x1c] 
005860a5  add esp, 0x10 
005860a8  lea edx, [ebp - 0x64] 
005860ab  push edx 
005860ac  add edi, 0x9c 
005860b2  push edi 
005860b3  mov dword ptr [ebp - 0x5c], ecx 
005860b6  mov dword ptr [ebp - 0x64], 0x8003 
005860bd  call dword ptr [0x5ea3c0] __vbaVarTstEq
005860c3  test ax, ax 
005860c6  je 0x5860d1 
005860c8  mov dword ptr [ebp - 0x1c], 0 
005860cf  jmp 0x5860e0 
005860d1  mov eax, dword ptr [ebp - 0x1c] 
005860d4  add eax, 1 
005860d7  jo 0x5868b8 
005860dd  mov dword ptr [ebp - 0x1c], eax 
005860e0  mov eax, dword ptr [0x5e0588] 
005860e5  test eax, eax 
005860e7  jne 0x5860f9 
005860e9  push 0x5e0588 
005860ee  push 0x4090f8 
005860f3  call dword ptr [0x5ea460] __vbaNew2
005860f9  mov esi, dword ptr [0x5e0588] 
005860ff  mov ecx, dword ptr [esi] 
00586101  lea edx, [ebp - 0x34] 
00586104  push edx 
00586105  push esi 
00586106  call dword ptr [ecx + 0x754] 
0058610c  test eax, eax 
0058610e  jge 0x586122 
00586110  push 0x754 
00586115  push 0x40cc9c 
0058611a  push esi 
0058611b  push eax 
0058611c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00586122  lea eax, [ebp - 0x34] 
00586125  push eax 
00586126  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058612c  mov dword ptr [ebp - 0x3c], eax 
0058612f  mov eax, 8 
00586134  mov dword ptr [ebp - 0x44], eax 
00586137  mov dword ptr [ebp - 0x64], eax 
0058613a  mov eax, dword ptr [0x5e0588] 
0058613f  test eax, eax 
00586141  mov dword ptr [ebp - 0x5c], 0x410060 
00586148  lea esi, [ebp - 0x1c] 
0058614b  mov edi, 0x4003 
00586150  jne 0x58679f 
00586156  jmp 0x58678a 
0058615b  mov eax, dword ptr [0x5e0588] 
00586160  test eax, eax 
00586162  jne 0x586170 
00586164  push 0x5e0588 
00586169  push 0x4090f8 
0058616e  call ebx 
00586170  mov esi, dword ptr [0x5e0588] 
00586176  mov edx, dword ptr [esi] 
00586178  lea eax, [ebp - 0x34] 
0058617b  push eax 
0058617c  push esi 
0058617d  call dword ptr [edx + 0x754] 
00586183  test eax, eax 
00586185  jge 0x586199 
00586187  push 0x754 
0058618c  push 0x40cc9c 
00586191  push esi 
00586192  push eax 
00586193  call dword ptr [0x5ea324] __vbaHresultCheckObj
00586199  lea ecx, [ebp - 0x34] 
0058619c  push ecx 
0058619d  call dword ptr [0x5ea2e8] __vbaStrVarMove
005861a3  mov dword ptr [ebp - 0x3c], eax 
005861a6  mov eax, 8 
005861ab  mov dword ptr [ebp - 0x44], eax 
005861ae  mov dword ptr [ebp - 0x64], eax 
005861b1  mov eax, dword ptr [0x5e0588] 
005861b6  test eax, eax 
005861b8  mov dword ptr [ebp - 0x5c], 0x410084 
005861bf  jne 0x5861d2 
005861c1  push 0x5e0588 
005861c6  push 0x4090f8 
005861cb  call ebx 
005861cd  mov eax, dword ptr [0x5e0588] 
005861d2  mov ecx, dword ptr [ebp - 0x44] 
005861d5  sub esp, 0x10 
005861d8  mov edx, esp 
005861da  mov dword ptr [edx], ecx 
005861dc  mov ecx, dword ptr [ebp - 0x40] 
005861df  mov dword ptr [edx + 4], ecx 
005861e2  mov ecx, dword ptr [ebp - 0x3c] 
005861e5  mov dword ptr [edx + 8], ecx 
005861e8  mov ecx, dword ptr [ebp - 0x38] 
005861eb  mov dword ptr [edx + 0xc], ecx 
005861ee  mov ecx, dword ptr [ebp - 0x64] 
005861f1  sub esp, 0x10 
005861f4  mov edx, esp 
005861f6  mov dword ptr [edx], ecx 
005861f8  mov ecx, dword ptr [ebp - 0x60] 
005861fb  mov dword ptr [edx + 4], ecx 
005861fe  mov ecx, dword ptr [ebp - 0x5c] 
00586201  mov dword ptr [edx + 8], ecx 
00586204  mov ecx, dword ptr [ebp - 0x58] 
00586207  push 2 
00586209  push 0x1c 
0058620b  mov dword ptr [edx + 0xc], ecx 
0058620e  mov edx, dword ptr [eax] 
00586210  push eax 
00586211  call dword ptr [edx + 0x34c] 
00586217  mov ebx, dword ptr [0x5ea358] 
0058621d  push eax 
0058621e  lea eax, [ebp - 0x24] 
00586221  push eax 
00586222  call ebx 
00586224  push eax 
00586225  lea ecx, [ebp - 0x54] 
00586228  push ecx 
00586229  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058622f  add esp, 0x30 
00586232  push eax 
00586233  call dword ptr [0x5ea4a0] __vbaI4Var
00586239  lea ecx, [ebp - 0x24] 
0058623c  mov dword ptr [ebp - 0x1c], eax 
0058623f  call dword ptr [0x5ea514] __vbaFreeObj
00586245  lea edx, [ebp - 0x54] 
00586248  push edx 
00586249  lea eax, [ebp - 0x44] 
0058624c  push eax 
0058624d  lea ecx, [ebp - 0x34] 
00586250  push ecx 
00586251  push 3 
00586253  call dword ptr [0x5ea2f0] __vbaFreeVarList
00586259  mov edx, dword ptr [ebp - 0x1c] 
0058625c  add esp, 0x10 
0058625f  lea eax, [ebp - 0x64] 
00586262  push eax 
00586263  add edi, 0x9c 
00586269  push edi 
0058626a  mov dword ptr [ebp - 0x5c], edx 
0058626d  mov dword ptr [ebp - 0x64], 0x8003 
00586274  call dword ptr [0x5ea3c0] __vbaVarTstEq
0058627a  test ax, ax 
0058627d  je 0x586288 
0058627f  mov dword ptr [ebp - 0x1c], 0 
00586286  jmp 0x586297 
00586288  mov ecx, dword ptr [ebp - 0x1c] 
0058628b  add ecx, 1 
0058628e  jo 0x5868b8 
00586294  mov dword ptr [ebp - 0x1c], ecx 
00586297  mov eax, dword ptr [0x5e0588] 
0058629c  test eax, eax 
0058629e  jne 0x5862b0 
005862a0  push 0x5e0588 
005862a5  push 0x4090f8 
005862aa  call dword ptr [0x5ea460] __vbaNew2
005862b0  mov esi, dword ptr [0x5e0588] 
005862b6  mov edx, dword ptr [esi] 
005862b8  lea eax, [ebp - 0x34] 
005862bb  push eax 
005862bc  push esi 
005862bd  call dword ptr [edx + 0x754] 
005862c3  test eax, eax 
005862c5  jge 0x5862d9 
005862c7  push 0x754 
005862cc  push 0x40cc9c 
005862d1  push esi 
005862d2  push eax 
005862d3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005862d9  lea ecx, [ebp - 0x34] 
005862dc  push ecx 
005862dd  call dword ptr [0x5ea2e8] __vbaStrVarMove
005862e3  mov dword ptr [ebp - 0x3c], eax 
005862e6  mov eax, 8 
005862eb  mov dword ptr [ebp - 0x44], eax 
005862ee  mov dword ptr [ebp - 0x5c], 0x410084 
005862f5  mov dword ptr [ebp - 0x64], eax 
005862f8  lea esi, [ebp - 0x1c] 
005862fb  mov edi, 0x4003 
00586300  mov eax, dword ptr [0x5e0588] 
00586305  test eax, eax 
00586307  jne 0x58631e 
00586309  push 0x5e0588 
0058630e  push 0x4090f8 
00586313  call dword ptr [0x5ea460] __vbaNew2
00586319  mov eax, dword ptr [0x5e0588] 
0058631e  mov ecx, dword ptr [ebp - 0x44] 
00586321  sub esp, 0x10 
00586324  mov edx, esp 
00586326  mov dword ptr [edx], ecx 
00586328  mov ecx, dword ptr [ebp - 0x40] 
0058632b  mov dword ptr [edx + 4], ecx 
0058632e  mov ecx, dword ptr [ebp - 0x3c] 
00586331  mov dword ptr [edx + 8], ecx 
00586334  mov ecx, dword ptr [ebp - 0x38] 
00586337  mov dword ptr [edx + 0xc], ecx 
0058633a  mov ecx, dword ptr [ebp - 0x64] 
0058633d  sub esp, 0x10 
00586340  mov edx, esp 
00586342  mov dword ptr [edx], ecx 
00586344  mov ecx, dword ptr [ebp - 0x60] 
00586347  mov dword ptr [edx + 4], ecx 
0058634a  mov ecx, dword ptr [ebp - 0x5c] 
0058634d  mov dword ptr [edx + 8], ecx 
00586350  mov ecx, dword ptr [ebp - 0x58] 
00586353  mov dword ptr [edx + 0xc], ecx 
00586356  mov ecx, dword ptr [ebp - 0x70] 
00586359  sub esp, 0x10 
0058635c  mov edx, esp 
0058635e  mov dword ptr [edx], edi 
00586360  mov dword ptr [edx + 4], ecx 
00586363  mov ecx, dword ptr [ebp - 0x68] 
00586366  push 3 
00586368  mov dword ptr [edx + 8], esi 
0058636b  push 0x1d 
0058636d  mov dword ptr [edx + 0xc], ecx 
00586370  mov edx, dword ptr [eax] 
00586372  push eax 
00586373  call dword ptr [edx + 0x34c] 
00586379  push eax 
0058637a  lea eax, [ebp - 0x24] 
0058637d  push eax 
0058637e  call ebx 
00586380  push eax 
00586381  call dword ptr [0x5ea2e4] __vbaLateIdCall
00586387  add esp, 0x3c 
0058638a  lea ecx, [ebp - 0x24] 
0058638d  call dword ptr [0x5ea514] __vbaFreeObj
00586393  lea ecx, [ebp - 0x44] 
00586396  push ecx 
00586397  lea edx, [ebp - 0x34] 
0058639a  push edx 
0058639b  jmp 0x58681c 
005863a0  mov eax, dword ptr [0x5e0588] 
005863a5  test eax, eax 
005863a7  jne 0x5863b5 
005863a9  push 0x5e0588 
005863ae  push 0x4090f8 
005863b3  call ebx 
005863b5  mov esi, dword ptr [0x5e0588] 
005863bb  mov eax, dword ptr [esi] 
005863bd  lea ecx, [ebp - 0x34] 
005863c0  push ecx 
005863c1  push esi 
005863c2  call dword ptr [eax + 0x754] 
005863c8  test eax, eax 
005863ca  jge 0x5863de 
005863cc  push 0x754 
005863d1  push 0x40cc9c 
005863d6  push esi 
005863d7  push eax 
005863d8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005863de  lea edx, [ebp - 0x34] 
005863e1  push edx 
005863e2  call dword ptr [0x5ea2e8] __vbaStrVarMove
005863e8  mov dword ptr [ebp - 0x3c], eax 
005863eb  mov eax, 8 
005863f0  mov dword ptr [ebp - 0x44], eax 
005863f3  mov dword ptr [ebp - 0x64], eax 
005863f6  mov eax, dword ptr [0x5e0588] 
005863fb  test eax, eax 
005863fd  mov dword ptr [ebp - 0x5c], 0x4100a8 
00586404  jne 0x586417 
00586406  push 0x5e0588 
0058640b  push 0x4090f8 
00586410  call ebx 
00586412  mov eax, dword ptr [0x5e0588] 
00586417  mov edx, dword ptr [ebp - 0x44] 
0058641a  sub esp, 0x10 
0058641d  mov ecx, esp 
0058641f  mov dword ptr [ecx], edx 
00586421  mov edx, dword ptr [ebp - 0x40] 
00586424  mov dword ptr [ecx + 4], edx 
00586427  mov edx, dword ptr [ebp - 0x3c] 
0058642a  mov dword ptr [ecx + 8], edx 
0058642d  mov edx, dword ptr [ebp - 0x38] 
00586430  mov dword ptr [ecx + 0xc], edx 
00586433  mov edx, dword ptr [ebp - 0x64] 
00586436  sub esp, 0x10 
00586439  mov ecx, esp 
0058643b  mov dword ptr [ecx], edx 
0058643d  mov edx, dword ptr [ebp - 0x60] 
00586440  mov dword ptr [ecx + 4], edx 
00586443  mov edx, dword ptr [ebp - 0x5c] 
00586446  mov dword ptr [ecx + 8], edx 
00586449  mov edx, dword ptr [ebp - 0x58] 
0058644c  push 2 
0058644e  push 0x1c 
00586450  mov dword ptr [ecx + 0xc], edx 
00586453  mov ecx, dword ptr [eax] 
00586455  push eax 
00586456  call dword ptr [ecx + 0x34c] 
0058645c  mov ebx, dword ptr [0x5ea358] 
00586462  push eax 
00586463  lea edx, [ebp - 0x24] 
00586466  push edx 
00586467  call ebx 
00586469  push eax 
0058646a  lea eax, [ebp - 0x54] 
0058646d  push eax 
0058646e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00586474  add esp, 0x30 
00586477  push eax 
00586478  call dword ptr [0x5ea4a0] __vbaI4Var
0058647e  lea ecx, [ebp - 0x24] 
00586481  mov dword ptr [ebp - 0x1c], eax 
00586484  call dword ptr [0x5ea514] __vbaFreeObj
0058648a  lea ecx, [ebp - 0x54] 
0058648d  push ecx 
0058648e  lea edx, [ebp - 0x44] 
00586491  push edx 
00586492  lea eax, [ebp - 0x34] 
00586495  push eax 
00586496  push 3 
00586498  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058649e  movsx ecx, word ptr [edi + 0xcc] 
005864a5  mov eax, dword ptr [ebp - 0x1c] 
005864a8  add esp, 0x10 
005864ab  cmp eax, ecx 
005864ad  jne 0x5864b8 
005864af  mov dword ptr [ebp - 0x1c], 0 
005864b6  jmp 0x5864c4 
005864b8  add eax, 1 
005864bb  jo 0x5868b8 
005864c1  mov dword ptr [ebp - 0x1c], eax 
005864c4  mov eax, dword ptr [0x5e0588] 
005864c9  test eax, eax 
005864cb  jne 0x5864dd 
005864cd  push 0x5e0588 
005864d2  push 0x4090f8 
005864d7  call dword ptr [0x5ea460] __vbaNew2
005864dd  mov esi, dword ptr [0x5e0588] 
005864e3  mov edx, dword ptr [esi] 
005864e5  lea eax, [ebp - 0x34] 
005864e8  push eax 
005864e9  push esi 
005864ea  call dword ptr [edx + 0x754] 
005864f0  test eax, eax 
005864f2  jge 0x586506 
005864f4  push 0x754 
005864f9  push 0x40cc9c 
005864fe  push esi 
005864ff  push eax 
00586500  call dword ptr [0x5ea324] __vbaHresultCheckObj
00586506  lea ecx, [ebp - 0x34] 
00586509  push ecx 
0058650a  call dword ptr [0x5ea2e8] __vbaStrVarMove
00586510  mov dword ptr [ebp - 0x3c], eax 
00586513  mov eax, 8 
00586518  mov dword ptr [ebp - 0x44], eax 
0058651b  mov dword ptr [ebp - 0x64], eax 
0058651e  mov eax, dword ptr [0x5e0588] 
00586523  test eax, eax 
00586525  mov dword ptr [ebp - 0x5c], 0x4100a8 
0058652c  lea esi, [ebp - 0x1c] 
0058652f  mov edi, 0x4003 
00586534  jne 0x58654b 
00586536  push 0x5e0588 
0058653b  push 0x4090f8 
00586540  call dword ptr [0x5ea460] __vbaNew2
00586546  mov eax, dword ptr [0x5e0588] 
0058654b  mov ecx, dword ptr [ebp - 0x44] 
0058654e  sub esp, 0x10 
00586551  mov edx, esp 
00586553  mov dword ptr [edx], ecx 
00586555  mov ecx, dword ptr [ebp - 0x40] 
00586558  mov dword ptr [edx + 4], ecx 
0058655b  mov ecx, dword ptr [ebp - 0x3c] 
0058655e  mov dword ptr [edx + 8], ecx 
00586561  mov ecx, dword ptr [ebp - 0x38] 
00586564  mov dword ptr [edx + 0xc], ecx 
00586567  mov ecx, dword ptr [ebp - 0x64] 
0058656a  sub esp, 0x10 
0058656d  mov edx, esp 
0058656f  mov dword ptr [edx], ecx 
00586571  mov ecx, dword ptr [ebp - 0x60] 
00586574  mov dword ptr [edx + 4], ecx 
00586577  mov ecx, dword ptr [ebp - 0x5c] 
0058657a  mov dword ptr [edx + 8], ecx 
0058657d  mov ecx, dword ptr [ebp - 0x58] 
00586580  mov dword ptr [edx + 0xc], ecx 
00586583  mov ecx, dword ptr [ebp - 0x70] 
00586586  sub esp, 0x10 
00586589  mov edx, esp 
0058658b  mov dword ptr [edx], edi 
0058658d  mov dword ptr [edx + 4], ecx 
00586590  mov ecx, dword ptr [ebp - 0x68] 
00586593  push 3 
00586595  mov dword ptr [edx + 8], esi 
00586598  push 0x1d 
0058659a  mov dword ptr [edx + 0xc], ecx 
0058659d  mov edx, dword ptr [eax] 
0058659f  push eax 
005865a0  call dword ptr [edx + 0x34c] 
005865a6  push eax 
005865a7  lea eax, [ebp - 0x24] 
005865aa  push eax 
005865ab  call ebx 
005865ad  push eax 
005865ae  call dword ptr [0x5ea2e4] __vbaLateIdCall
005865b4  add esp, 0x3c 
005865b7  lea ecx, [ebp - 0x24] 
005865ba  call dword ptr [0x5ea514] __vbaFreeObj
005865c0  lea ecx, [ebp - 0x44] 
005865c3  push ecx 
005865c4  lea edx, [ebp - 0x34] 
005865c7  push edx 
005865c8  push 2 
005865ca  call dword ptr [0x5ea2f0] __vbaFreeVarList
005865d0  add esp, 0xc 
005865d3  mov dword ptr [ebp - 0x1c], 0 
005865da  jmp 0x586827 
005865df  mov eax, dword ptr [0x5e0588] 
005865e4  test eax, eax 
005865e6  jne 0x5865f4 
005865e8  push 0x5e0588 
005865ed  push 0x4090f8 
005865f2  call ebx 
005865f4  mov esi, dword ptr [0x5e0588] 
005865fa  mov eax, dword ptr [esi] 
005865fc  lea ecx, [ebp - 0x34] 
005865ff  push ecx 
00586600  push esi 
00586601  call dword ptr [eax + 0x754] 
00586607  test eax, eax 
00586609  jge 0x58661d 
0058660b  push 0x754 
00586610  push 0x40cc9c 
00586615  push esi 
00586616  push eax 
00586617  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058661d  lea edx, [ebp - 0x34] 
00586620  push edx 
00586621  call dword ptr [0x5ea2e8] __vbaStrVarMove
00586627  mov dword ptr [ebp - 0x3c], eax 
0058662a  mov eax, 8 
0058662f  mov dword ptr [ebp - 0x44], eax 
00586632  mov dword ptr [ebp - 0x64], eax 
00586635  mov eax, dword ptr [0x5e0588] 
0058663a  test eax, eax 
0058663c  mov dword ptr [ebp - 0x5c], 0x4100c0 
00586643  jne 0x586656 
00586645  push 0x5e0588 
0058664a  push 0x4090f8 
0058664f  call ebx 
00586651  mov eax, dword ptr [0x5e0588] 
00586656  mov edx, dword ptr [ebp - 0x44] 
00586659  sub esp, 0x10 
0058665c  mov ecx, esp 
0058665e  mov dword ptr [ecx], edx 
00586660  mov edx, dword ptr [ebp - 0x40] 
00586663  mov dword ptr [ecx + 4], edx 
00586666  mov edx, dword ptr [ebp - 0x3c] 
00586669  mov dword ptr [ecx + 8], edx 
0058666c  mov edx, dword ptr [ebp - 0x38] 
0058666f  mov dword ptr [ecx + 0xc], edx 
00586672  mov edx, dword ptr [ebp - 0x64] 
00586675  sub esp, 0x10 
00586678  mov ecx, esp 
0058667a  mov dword ptr [ecx], edx 
0058667c  mov edx, dword ptr [ebp - 0x60] 
0058667f  mov dword ptr [ecx + 4], edx 
00586682  mov edx, dword ptr [ebp - 0x5c] 
00586685  mov dword ptr [ecx + 8], edx 
00586688  mov edx, dword ptr [ebp - 0x58] 
0058668b  push 2 
0058668d  push 0x1c 
0058668f  mov dword ptr [ecx + 0xc], edx 
00586692  mov ecx, dword ptr [eax] 
00586694  push eax 
00586695  call dword ptr [ecx + 0x34c] 
0058669b  mov ebx, dword ptr [0x5ea358] 
005866a1  push eax 
005866a2  lea edx, [ebp - 0x24] 
005866a5  push edx 
005866a6  call ebx 
005866a8  push eax 
005866a9  lea eax, [ebp - 0x54] 
005866ac  push eax 
005866ad  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005866b3  add esp, 0x30 
005866b6  push eax 
005866b7  call dword ptr [0x5ea4a0] __vbaI4Var
005866bd  lea ecx, [ebp - 0x24] 
005866c0  mov dword ptr [ebp - 0x1c], eax 
005866c3  call dword ptr [0x5ea514] __vbaFreeObj
005866c9  lea ecx, [ebp - 0x54] 
005866cc  push ecx 
005866cd  lea edx, [ebp - 0x44] 
005866d0  push edx 
005866d1  lea eax, [ebp - 0x34] 
005866d4  push eax 
005866d5  push 3 
005866d7  call dword ptr [0x5ea2f0] __vbaFreeVarList
005866dd  mov ecx, dword ptr [ebp - 0x1c] 
005866e0  add esp, 0x10 
005866e3  lea edx, [ebp - 0x64] 
005866e6  push edx 
005866e7  add edi, 0x7c 
005866ea  push edi 
005866eb  mov dword ptr [ebp - 0x5c], ecx 
005866ee  mov dword ptr [ebp - 0x64], 0x8003 
005866f5  call dword ptr [0x5ea3c0] __vbaVarTstEq
005866fb  test ax, ax 
005866fe  je 0x586709 
00586700  mov dword ptr [ebp - 0x1c], 0 
00586707  jmp 0x586718 
00586709  mov eax, dword ptr [ebp - 0x1c] 
0058670c  add eax, 1 
0058670f  jo 0x5868b8 
00586715  mov dword ptr [ebp - 0x1c], eax 
00586718  mov eax, dword ptr [0x5e0588] 
0058671d  test eax, eax 
0058671f  jne 0x586731 
00586721  push 0x5e0588 
00586726  push 0x4090f8 
0058672b  call dword ptr [0x5ea460] __vbaNew2
00586731  mov esi, dword ptr [0x5e0588] 
00586737  mov ecx, dword ptr [esi] 
00586739  lea edx, [ebp - 0x34] 
0058673c  push edx 
0058673d  push esi 
0058673e  call dword ptr [ecx + 0x754] 
00586744  test eax, eax 
00586746  jge 0x58675a 
00586748  push 0x754 
0058674d  push 0x40cc9c 
00586752  push esi 
00586753  push eax 
00586754  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058675a  lea eax, [ebp - 0x34] 
0058675d  push eax 
0058675e  call dword ptr [0x5ea2e8] __vbaStrVarMove
00586764  mov dword ptr [ebp - 0x3c], eax 
00586767  mov eax, 8 
0058676c  mov dword ptr [ebp - 0x44], eax 
0058676f  mov dword ptr [ebp - 0x64], eax 
00586772  mov eax, dword ptr [0x5e0588] 
00586777  test eax, eax 
00586779  mov dword ptr [ebp - 0x5c], 0x4100c0 
00586780  lea esi, [ebp - 0x1c] 
00586783  mov edi, 0x4003 
00586788  jne 0x58679f 
0058678a  push 0x5e0588 
0058678f  push 0x4090f8 
00586794  call dword ptr [0x5ea460] __vbaNew2
0058679a  mov eax, dword ptr [0x5e0588] 
0058679f  mov edx, dword ptr [ebp - 0x44] 
005867a2  sub esp, 0x10 
005867a5  mov ecx, esp 
005867a7  mov dword ptr [ecx], edx 
005867a9  mov edx, dword ptr [ebp - 0x40] 
005867ac  mov dword ptr [ecx + 4], edx 
005867af  mov edx, dword ptr [ebp - 0x3c] 
005867b2  mov dword ptr [ecx + 8], edx 
005867b5  mov edx, dword ptr [ebp - 0x38] 
005867b8  mov dword ptr [ecx + 0xc], edx 
005867bb  mov edx, dword ptr [ebp - 0x64] 
005867be  sub esp, 0x10 
005867c1  mov ecx, esp 
005867c3  mov dword ptr [ecx], edx 
005867c5  mov edx, dword ptr [ebp - 0x60] 
005867c8  mov dword ptr [ecx + 4], edx 
005867cb  mov edx, dword ptr [ebp - 0x5c] 
005867ce  mov dword ptr [ecx + 8], edx 
005867d1  mov edx, dword ptr [ebp - 0x58] 
005867d4  mov dword ptr [ecx + 0xc], edx 
005867d7  mov edx, dword ptr [ebp - 0x70] 
005867da  sub esp, 0x10 
005867dd  mov ecx, esp 
005867df  mov dword ptr [ecx], edi 
005867e1  mov dword ptr [ecx + 4], edx 
005867e4  mov edx, dword ptr [ebp - 0x68] 
005867e7  push 3 
005867e9  mov dword ptr [ecx + 8], esi 
005867ec  push 0x1d 
005867ee  mov dword ptr [ecx + 0xc], edx 
005867f1  mov ecx, dword ptr [eax] 
005867f3  push eax 
005867f4  call dword ptr [ecx + 0x34c] 
005867fa  push eax 
005867fb  lea edx, [ebp - 0x24] 
005867fe  push edx 
005867ff  call ebx 
00586801  push eax 
00586802  call dword ptr [0x5ea2e4] __vbaLateIdCall
00586808  add esp, 0x3c 
0058680b  lea ecx, [ebp - 0x24] 
0058680e  call dword ptr [0x5ea514] __vbaFreeObj
00586814  lea eax, [ebp - 0x44] 
00586817  push eax 
00586818  lea ecx, [ebp - 0x34] 
0058681b  push ecx 
0058681c  push 2 
0058681e  call dword ptr [0x5ea2f0] __vbaFreeVarList
00586824  add esp, 0xc 
00586827  mov dword ptr [ebp - 4], 0 
0058682e  wait  
0058682f  push 0x586861 
00586834  jmp 0x586860 
00586836  lea ecx, [ebp - 0x20] 
00586839  call dword ptr [0x5ea510] __vbaFreeStr
0058683f  lea ecx, [ebp - 0x24] 
00586842  call dword ptr [0x5ea514] __vbaFreeObj
00586848  lea edx, [ebp - 0x54] 
0058684b  push edx 
0058684c  lea eax, [ebp - 0x44] 
0058684f  push eax 
00586850  lea ecx, [ebp - 0x34] 
00586853  push ecx 
00586854  push 3 
00586856  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058685c  add esp, 0x10 
0058685f  ret  
00586860  ret  
00586861  mov eax, dword ptr [ebp + 8] 
00586864  mov edx, dword ptr [eax] 
00586866  push eax 
00586867  call dword ptr [edx + 8] 
0058686a  mov ecx, dword ptr [ebp - 0x14] 
0058686d  mov eax, dword ptr [ebp - 4] 
00586870  pop edi 
00586871  pop esi 
00586872  mov dword ptr fs:[0], ecx 
00586879  pop ebx 
0058687a  mov esp, ebp 
0058687c  pop ebp 
0058687d  ret 8 
005868b8  call dword ptr [0x5ea458] __vbaErrorOverflow
005868be  nop  
005868bf  nop  
