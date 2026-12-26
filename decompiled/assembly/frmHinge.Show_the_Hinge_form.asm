0057b8e0  push ebp 
0057b8e1  mov ebp, esp 
0057b8e3  sub esp, 0xc 
0057b8e6  push 0x402376 
0057b8eb  mov eax, dword ptr fs:[0] 
0057b8f1  push eax 
0057b8f2  mov dword ptr fs:[0], esp 
0057b8f9  sub esp, 0xf8 
0057b8ff  push ebx 
0057b900  push esi 
0057b901  mov esi, dword ptr [ebp + 8] 
0057b904  mov eax, dword ptr [esi] 
0057b906  push edi 
0057b907  mov dword ptr [ebp - 0xc], esp 
0057b90a  xor ebx, ebx 
0057b90c  mov dword ptr [ebp - 8], 0x4016b0 
0057b913  push esi 
0057b914  mov dword ptr [ebp - 4], ebx 
0057b917  call dword ptr [eax + 4] 
0057b91a  cmp dword ptr [0x5e07e8], ebx 
0057b920  mov dword ptr [ebp - 0x24], ebx 
0057b923  mov dword ptr [ebp - 0x28], ebx 
0057b926  mov dword ptr [ebp - 0x2c], ebx 
0057b929  mov dword ptr [ebp - 0x30], ebx 
0057b92c  mov dword ptr [ebp - 0x40], ebx 
0057b92f  mov dword ptr [ebp - 0x50], ebx 
0057b932  mov dword ptr [ebp - 0x60], ebx 
0057b935  mov dword ptr [ebp - 0x70], ebx 
0057b938  mov dword ptr [ebp - 0x80], ebx 
0057b93b  mov dword ptr [ebp - 0x90], ebx 
0057b941  mov dword ptr [ebp - 0xa0], ebx 
0057b947  mov dword ptr [ebp - 0xb4], ebx 
0057b94d  jne 0x57b95f 
0057b94f  push 0x5e07e8 
0057b954  push 0x406978 
0057b959  call dword ptr [0x5ea460] __vbaNew2
0057b95f  mov edi, dword ptr [0x5e07e8] 
0057b965  mov ecx, dword ptr [edi] 
0057b967  push -1 
0057b969  push edi 
0057b96a  call dword ptr [ecx + 0x94] 
0057b970  cmp eax, ebx 
0057b972  jge 0x57b986 
0057b974  push 0x94 
0057b979  push 0x40f124 
0057b97e  push edi 
0057b97f  push eax 
0057b980  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057b986  cmp dword ptr [0x5e0588], ebx 
0057b98c  jne 0x57b99e 
0057b98e  push 0x5e0588 
0057b993  push 0x4090f8 
0057b998  call dword ptr [0x5ea460] __vbaNew2
0057b99e  mov edi, dword ptr [0x5e0588] 
0057b9a4  mov edx, dword ptr [edi] 
0057b9a6  lea eax, [ebp - 0x40] 
0057b9a9  push eax 
0057b9aa  push edi 
0057b9ab  call dword ptr [edx + 0x754] 
0057b9b1  cmp eax, ebx 
0057b9b3  jge 0x57b9c7 
0057b9b5  push 0x754 
0057b9ba  push 0x40cc9c 
0057b9bf  push edi 
0057b9c0  push eax 
0057b9c1  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057b9c7  lea ecx, [ebp - 0x40] 
0057b9ca  push ecx 
0057b9cb  call dword ptr [0x5ea2e8] __vbaStrVarMove
0057b9d1  mov dword ptr [ebp - 0x48], eax 
0057b9d4  mov eax, 8 
0057b9d9  mov dword ptr [ebp - 0x50], eax 
0057b9dc  mov dword ptr [ebp - 0x90], eax 
0057b9e2  mov eax, dword ptr [0x5e0588] 
0057b9e7  cmp eax, ebx 
0057b9e9  mov dword ptr [ebp - 0x88], 0x40f500 
0057b9f3  jne 0x57ba0a 
0057b9f5  push 0x5e0588 
0057b9fa  push 0x4090f8 
0057b9ff  call dword ptr [0x5ea460] __vbaNew2
0057ba05  mov eax, dword ptr [0x5e0588] 
0057ba0a  mov ecx, dword ptr [ebp - 0x50] 
0057ba0d  sub esp, 0x10 
0057ba10  mov edx, esp 
0057ba12  mov dword ptr [edx], ecx 
0057ba14  mov ecx, dword ptr [ebp - 0x4c] 
0057ba17  mov dword ptr [edx + 4], ecx 
0057ba1a  mov ecx, dword ptr [ebp - 0x48] 
0057ba1d  mov dword ptr [edx + 8], ecx 
0057ba20  mov ecx, dword ptr [ebp - 0x44] 
0057ba23  mov dword ptr [edx + 0xc], ecx 
0057ba26  mov ecx, dword ptr [ebp - 0x90] 
0057ba2c  sub esp, 0x10 
0057ba2f  mov edx, esp 
0057ba31  mov dword ptr [edx], ecx 
0057ba33  mov ecx, dword ptr [ebp - 0x8c] 
0057ba39  mov dword ptr [edx + 4], ecx 
0057ba3c  mov ecx, dword ptr [ebp - 0x88] 
0057ba42  mov dword ptr [edx + 8], ecx 
0057ba45  mov ecx, dword ptr [ebp - 0x84] 
0057ba4b  push 2 
0057ba4d  push 0x1c 
0057ba4f  mov dword ptr [edx + 0xc], ecx 
0057ba52  mov edx, dword ptr [eax] 
0057ba54  push eax 
0057ba55  call dword ptr [edx + 0x34c] 
0057ba5b  mov edi, dword ptr [0x5ea358] 
0057ba61  push eax 
0057ba62  lea eax, [ebp - 0x2c] 
0057ba65  push eax 
0057ba66  call edi 
0057ba68  mov ebx, dword ptr [0x5ea3e4] 
0057ba6e  push eax 
0057ba6f  lea ecx, [ebp - 0x60] 
0057ba72  push ecx 
0057ba73  call ebx 
0057ba75  add esp, 0x30 
0057ba78  push eax 
0057ba79  call dword ptr [0x5ea4a0] __vbaI4Var
0057ba7f  lea ecx, [esi + 0x34] 
0057ba82  lea edx, [ebp - 0xa0] 
0057ba88  mov dword ptr [ebp - 0x98], eax 
0057ba8e  mov dword ptr [ebp - 0xa0], 3 
0057ba98  call dword ptr [0x5ea2cc] __vbaVarMove
0057ba9e  lea ecx, [ebp - 0x2c] 
0057baa1  call dword ptr [0x5ea514] __vbaFreeObj
0057baa7  lea edx, [ebp - 0x60] 
0057baaa  push edx 
0057baab  lea eax, [ebp - 0x50] 
0057baae  push eax 
0057baaf  lea ecx, [ebp - 0x40] 
0057bab2  push ecx 
0057bab3  push 3 
0057bab5  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057babb  mov eax, dword ptr [0x5e0588] 
0057bac0  add esp, 0x10 
0057bac3  test eax, eax 
0057bac5  jne 0x57bad7 
0057bac7  push 0x5e0588 
0057bacc  push 0x4090f8 
0057bad1  call dword ptr [0x5ea460] __vbaNew2
0057bad7  mov eax, dword ptr [0x5e0588] 
0057badc  mov edx, dword ptr [eax] 
0057bade  lea ecx, [ebp - 0x40] 
0057bae1  push ecx 
0057bae2  push eax 
0057bae3  mov dword ptr [ebp - 0xb8], eax 
0057bae9  call dword ptr [edx + 0x754] 
0057baef  test eax, eax 
0057baf1  jge 0x57bb0b 
0057baf3  mov edx, dword ptr [ebp - 0xb8] 
0057baf9  push 0x754 
0057bafe  push 0x40cc9c 
0057bb03  push edx 
0057bb04  push eax 
0057bb05  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057bb0b  lea eax, [ebp - 0x40] 
0057bb0e  push eax 
0057bb0f  call dword ptr [0x5ea2e8] __vbaStrVarMove
0057bb15  mov dword ptr [ebp - 0x48], eax 
0057bb18  mov eax, 8 
0057bb1d  mov dword ptr [ebp - 0x50], eax 
0057bb20  mov dword ptr [ebp - 0x90], eax 
0057bb26  mov eax, dword ptr [0x5e0588] 
0057bb2b  test eax, eax 
0057bb2d  mov dword ptr [ebp - 0x88], 0x40f5c8 
0057bb37  jne 0x57bb4e 
0057bb39  push 0x5e0588 
0057bb3e  push 0x4090f8 
0057bb43  call dword ptr [0x5ea460] __vbaNew2
0057bb49  mov eax, dword ptr [0x5e0588] 
0057bb4e  mov edx, dword ptr [ebp - 0x50] 
0057bb51  sub esp, 0x10 
0057bb54  mov ecx, esp 
0057bb56  mov dword ptr [ecx], edx 
0057bb58  mov edx, dword ptr [ebp - 0x4c] 
0057bb5b  mov dword ptr [ecx + 4], edx 
0057bb5e  mov edx, dword ptr [ebp - 0x48] 
0057bb61  mov dword ptr [ecx + 8], edx 
0057bb64  mov edx, dword ptr [ebp - 0x44] 
0057bb67  mov dword ptr [ecx + 0xc], edx 
0057bb6a  mov edx, dword ptr [ebp - 0x90] 
0057bb70  sub esp, 0x10 
0057bb73  mov ecx, esp 
0057bb75  mov dword ptr [ecx], edx 
0057bb77  mov edx, dword ptr [ebp - 0x8c] 
0057bb7d  mov dword ptr [ecx + 4], edx 
0057bb80  mov edx, dword ptr [ebp - 0x88] 
0057bb86  mov dword ptr [ecx + 8], edx 
0057bb89  mov edx, dword ptr [ebp - 0x84] 
0057bb8f  push 2 
0057bb91  push 0x1c 
0057bb93  mov dword ptr [ecx + 0xc], edx 
0057bb96  mov ecx, dword ptr [eax] 
0057bb98  push eax 
0057bb99  call dword ptr [ecx + 0x34c] 
0057bb9f  push eax 
0057bba0  lea edx, [ebp - 0x2c] 
0057bba3  push edx 
0057bba4  call edi 
0057bba6  push eax 
0057bba7  lea eax, [ebp - 0x60] 
0057bbaa  push eax 
0057bbab  call ebx 
0057bbad  add esp, 0x30 
0057bbb0  push eax 
0057bbb1  call dword ptr [0x5ea4a0] __vbaI4Var
0057bbb7  lea ecx, [esi + 0x54] 
0057bbba  lea edx, [ebp - 0xa0] 
0057bbc0  mov dword ptr [ebp - 0x98], eax 
0057bbc6  mov dword ptr [ebp - 0xa0], 3 
0057bbd0  call dword ptr [0x5ea2cc] __vbaVarMove
0057bbd6  lea ecx, [ebp - 0x2c] 
0057bbd9  call dword ptr [0x5ea514] __vbaFreeObj
0057bbdf  lea ecx, [ebp - 0x60] 
0057bbe2  push ecx 
0057bbe3  lea edx, [ebp - 0x50] 
0057bbe6  push edx 
0057bbe7  lea eax, [ebp - 0x40] 
0057bbea  push eax 
0057bbeb  push 3 
0057bbed  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057bbf3  mov eax, dword ptr [0x5e0588] 
0057bbf8  add esp, 0x10 
0057bbfb  test eax, eax 
0057bbfd  jne 0x57bc0f 
0057bbff  push 0x5e0588 
0057bc04  push 0x4090f8 
0057bc09  call dword ptr [0x5ea460] __vbaNew2
0057bc0f  mov eax, dword ptr [0x5e0588] 
0057bc14  mov ecx, dword ptr [eax] 
0057bc16  lea edx, [ebp - 0x40] 
0057bc19  push edx 
0057bc1a  push eax 
0057bc1b  mov dword ptr [ebp - 0xb8], eax 
0057bc21  call dword ptr [ecx + 0x754] 
0057bc27  test eax, eax 
0057bc29  jge 0x57bc43 
0057bc2b  mov ecx, dword ptr [ebp - 0xb8] 
0057bc31  push 0x754 
0057bc36  push 0x40cc9c 
0057bc3b  push ecx 
0057bc3c  push eax 
0057bc3d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057bc43  lea edx, [ebp - 0x40] 
0057bc46  push edx 
0057bc47  call dword ptr [0x5ea2e8] __vbaStrVarMove
0057bc4d  mov dword ptr [ebp - 0x48], eax 
0057bc50  mov eax, 8 
0057bc55  mov dword ptr [ebp - 0x50], eax 
0057bc58  mov dword ptr [ebp - 0x90], eax 
0057bc5e  mov eax, dword ptr [0x5e0588] 
0057bc63  test eax, eax 
0057bc65  mov dword ptr [ebp - 0x88], 0x40f5e0 
0057bc6f  jne 0x57bc86 
0057bc71  push 0x5e0588 
0057bc76  push 0x4090f8 
0057bc7b  call dword ptr [0x5ea460] __vbaNew2
0057bc81  mov eax, dword ptr [0x5e0588] 
0057bc86  mov edx, dword ptr [ebp - 0x50] 
0057bc89  sub esp, 0x10 
0057bc8c  mov ecx, esp 
0057bc8e  mov dword ptr [ecx], edx 
0057bc90  mov edx, dword ptr [ebp - 0x4c] 
0057bc93  mov dword ptr [ecx + 4], edx 
0057bc96  mov edx, dword ptr [ebp - 0x48] 
0057bc99  mov dword ptr [ecx + 8], edx 
0057bc9c  mov edx, dword ptr [ebp - 0x44] 
0057bc9f  mov dword ptr [ecx + 0xc], edx 
0057bca2  mov edx, dword ptr [ebp - 0x90] 
0057bca8  sub esp, 0x10 
0057bcab  mov ecx, esp 
0057bcad  mov dword ptr [ecx], edx 
0057bcaf  mov edx, dword ptr [ebp - 0x8c] 
0057bcb5  mov dword ptr [ecx + 4], edx 
0057bcb8  mov edx, dword ptr [ebp - 0x88] 
0057bcbe  mov dword ptr [ecx + 8], edx 
0057bcc1  mov edx, dword ptr [ebp - 0x84] 
0057bcc7  push 2 
0057bcc9  push 0x1c 
0057bccb  mov dword ptr [ecx + 0xc], edx 
0057bcce  mov ecx, dword ptr [eax] 
0057bcd0  push eax 
0057bcd1  call dword ptr [ecx + 0x34c] 
0057bcd7  push eax 
0057bcd8  lea edx, [ebp - 0x2c] 
0057bcdb  push edx 
0057bcdc  call edi 
0057bcde  push eax 
0057bcdf  lea eax, [ebp - 0x60] 
0057bce2  push eax 
0057bce3  call ebx 
0057bce5  add esp, 0x30 
0057bce8  push eax 
0057bce9  call dword ptr [0x5ea4a0] __vbaI4Var
0057bcef  lea ecx, [esi + 0x64] 
0057bcf2  lea edx, [ebp - 0xa0] 
0057bcf8  mov dword ptr [ebp - 0x98], eax 
0057bcfe  mov dword ptr [ebp - 0xa0], 3 
0057bd08  call dword ptr [0x5ea2cc] __vbaVarMove
0057bd0e  lea ecx, [ebp - 0x2c] 
0057bd11  call dword ptr [0x5ea514] __vbaFreeObj
0057bd17  lea ecx, [ebp - 0x60] 
0057bd1a  push ecx 
0057bd1b  lea edx, [ebp - 0x50] 
0057bd1e  push edx 
0057bd1f  lea eax, [ebp - 0x40] 
0057bd22  push eax 
0057bd23  push 3 
0057bd25  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057bd2b  mov eax, dword ptr [0x5e0588] 
0057bd30  add esp, 0x10 
0057bd33  test eax, eax 
0057bd35  jne 0x57bd47 
0057bd37  push 0x5e0588 
0057bd3c  push 0x4090f8 
0057bd41  call dword ptr [0x5ea460] __vbaNew2
0057bd47  mov eax, dword ptr [0x5e0588] 
0057bd4c  mov ecx, dword ptr [eax] 
0057bd4e  lea edx, [ebp - 0x40] 
0057bd51  push edx 
0057bd52  push eax 
0057bd53  mov dword ptr [ebp - 0xb8], eax 
0057bd59  call dword ptr [ecx + 0x754] 
0057bd5f  test eax, eax 
0057bd61  jge 0x57bd7b 
0057bd63  mov ecx, dword ptr [ebp - 0xb8] 
0057bd69  push 0x754 
0057bd6e  push 0x40cc9c 
0057bd73  push ecx 
0057bd74  push eax 
0057bd75  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057bd7b  lea edx, [ebp - 0x40] 
0057bd7e  push edx 
0057bd7f  call dword ptr [0x5ea2e8] __vbaStrVarMove
0057bd85  mov dword ptr [ebp - 0x48], eax 
0057bd88  mov eax, 8 
0057bd8d  mov dword ptr [ebp - 0x50], eax 
0057bd90  mov dword ptr [ebp - 0x90], eax 
0057bd96  mov eax, dword ptr [0x5e0588] 
0057bd9b  test eax, eax 
0057bd9d  mov dword ptr [ebp - 0x88], 0x40f568 
0057bda7  jne 0x57bdbe 
0057bda9  push 0x5e0588 
0057bdae  push 0x4090f8 
0057bdb3  call dword ptr [0x5ea460] __vbaNew2
0057bdb9  mov eax, dword ptr [0x5e0588] 
0057bdbe  mov edx, dword ptr [ebp - 0x50] 
0057bdc1  sub esp, 0x10 
0057bdc4  mov ecx, esp 
0057bdc6  mov dword ptr [ecx], edx 
0057bdc8  mov edx, dword ptr [ebp - 0x4c] 
0057bdcb  mov dword ptr [ecx + 4], edx 
0057bdce  mov edx, dword ptr [ebp - 0x48] 
0057bdd1  mov dword ptr [ecx + 8], edx 
0057bdd4  mov edx, dword ptr [ebp - 0x44] 
0057bdd7  mov dword ptr [ecx + 0xc], edx 
0057bdda  mov edx, dword ptr [ebp - 0x90] 
0057bde0  sub esp, 0x10 
0057bde3  mov ecx, esp 
0057bde5  mov dword ptr [ecx], edx 
0057bde7  mov edx, dword ptr [ebp - 0x8c] 
0057bded  mov dword ptr [ecx + 4], edx 
0057bdf0  mov edx, dword ptr [ebp - 0x88] 
0057bdf6  mov dword ptr [ecx + 8], edx 
0057bdf9  mov edx, dword ptr [ebp - 0x84] 
0057bdff  push 2 
0057be01  push 0x1c 
0057be03  mov dword ptr [ecx + 0xc], edx 
0057be06  mov ecx, dword ptr [eax] 
0057be08  push eax 
0057be09  call dword ptr [ecx + 0x34c] 
0057be0f  push eax 
0057be10  lea edx, [ebp - 0x2c] 
0057be13  push edx 
0057be14  call edi 
0057be16  push eax 
0057be17  lea eax, [ebp - 0x60] 
0057be1a  push eax 
0057be1b  call ebx 
0057be1d  add esp, 0x30 
0057be20  push eax 
0057be21  call dword ptr [0x5ea4a0] __vbaI4Var
0057be27  lea ecx, [esi + 0x74] 
0057be2a  lea edx, [ebp - 0xa0] 
0057be30  mov dword ptr [ebp - 0x98], eax 
0057be36  mov dword ptr [ebp - 0xa0], 3 
0057be40  call dword ptr [0x5ea2cc] __vbaVarMove
0057be46  lea ecx, [ebp - 0x2c] 
0057be49  call dword ptr [0x5ea514] __vbaFreeObj
0057be4f  lea ecx, [ebp - 0x60] 
0057be52  push ecx 
0057be53  lea edx, [ebp - 0x50] 
0057be56  push edx 
0057be57  lea eax, [ebp - 0x40] 
0057be5a  push eax 
0057be5b  push 3 
0057be5d  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057be63  mov eax, dword ptr [0x5e0588] 
0057be68  add esp, 0x10 
0057be6b  test eax, eax 
0057be6d  jne 0x57be7f 
0057be6f  push 0x5e0588 
0057be74  push 0x4090f8 
0057be79  call dword ptr [0x5ea460] __vbaNew2
0057be7f  mov eax, dword ptr [0x5e0588] 
0057be84  mov ecx, dword ptr [eax] 
0057be86  lea edx, [ebp - 0x40] 
0057be89  push edx 
0057be8a  push eax 
0057be8b  mov dword ptr [ebp - 0xb8], eax 
0057be91  call dword ptr [ecx + 0x754] 
0057be97  test eax, eax 
0057be99  jge 0x57beb3 
0057be9b  mov ecx, dword ptr [ebp - 0xb8] 
0057bea1  push 0x754 
0057bea6  push 0x40cc9c 
0057beab  push ecx 
0057beac  push eax 
0057bead  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057beb3  lea edx, [ebp - 0x40] 
0057beb6  push edx 
0057beb7  call dword ptr [0x5ea2e8] __vbaStrVarMove
0057bebd  mov dword ptr [ebp - 0x48], eax 
0057bec0  mov eax, 8 
0057bec5  mov dword ptr [ebp - 0x50], eax 
0057bec8  mov dword ptr [ebp - 0x90], eax 
0057bece  mov eax, dword ptr [0x5e0588] 
0057bed3  test eax, eax 
0057bed5  mov dword ptr [ebp - 0x88], 0x40f5b8 
0057bedf  jne 0x57bef6 
0057bee1  push 0x5e0588 
0057bee6  push 0x4090f8 
0057beeb  call dword ptr [0x5ea460] __vbaNew2
0057bef1  mov eax, dword ptr [0x5e0588] 
0057bef6  mov edx, dword ptr [ebp - 0x50] 
0057bef9  sub esp, 0x10 
0057befc  mov ecx, esp 
0057befe  mov dword ptr [ecx], edx 
0057bf00  mov edx, dword ptr [ebp - 0x4c] 
0057bf03  mov dword ptr [ecx + 4], edx 
0057bf06  mov edx, dword ptr [ebp - 0x48] 
0057bf09  mov dword ptr [ecx + 8], edx 
0057bf0c  mov edx, dword ptr [ebp - 0x44] 
0057bf0f  mov dword ptr [ecx + 0xc], edx 
0057bf12  mov edx, dword ptr [ebp - 0x90] 
0057bf18  sub esp, 0x10 
0057bf1b  mov ecx, esp 
0057bf1d  mov dword ptr [ecx], edx 
0057bf1f  mov edx, dword ptr [ebp - 0x8c] 
0057bf25  mov dword ptr [ecx + 4], edx 
0057bf28  mov edx, dword ptr [ebp - 0x88] 
0057bf2e  mov dword ptr [ecx + 8], edx 
0057bf31  mov edx, dword ptr [ebp - 0x84] 
0057bf37  push 2 
0057bf39  push 0x1e 
0057bf3b  mov dword ptr [ecx + 0xc], edx 
0057bf3e  mov ecx, dword ptr [eax] 
0057bf40  push eax 
0057bf41  call dword ptr [ecx + 0x34c] 
0057bf47  push eax 
0057bf48  lea edx, [ebp - 0x2c] 
0057bf4b  push edx 
0057bf4c  call edi 
0057bf4e  push eax 
0057bf4f  lea eax, [ebp - 0x60] 
0057bf52  push eax 
0057bf53  call ebx 
0057bf55  add esp, 0x30 
0057bf58  push eax 
0057bf59  call dword ptr [0x5ea3e0] __vbaR4Var
0057bf5f  fstp qword ptr [esi + 0x88] 
0057bf65  lea ecx, [ebp - 0x2c] 
0057bf68  call dword ptr [0x5ea514] __vbaFreeObj
0057bf6e  lea ecx, [ebp - 0x60] 
0057bf71  push ecx 
0057bf72  lea edx, [ebp - 0x50] 
0057bf75  push edx 
0057bf76  lea eax, [ebp - 0x40] 
0057bf79  push eax 
0057bf7a  push 3 
0057bf7c  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057bf82  mov eax, dword ptr [0x5e0588] 
0057bf87  add esp, 0x10 
0057bf8a  test eax, eax 
0057bf8c  jne 0x57bf9e 
0057bf8e  push 0x5e0588 
0057bf93  push 0x4090f8 
0057bf98  call dword ptr [0x5ea460] __vbaNew2
0057bf9e  mov eax, dword ptr [0x5e0588] 
0057bfa3  mov ecx, dword ptr [eax] 
0057bfa5  lea edx, [ebp - 0x40] 
0057bfa8  push edx 
0057bfa9  push eax 
0057bfaa  mov dword ptr [ebp - 0xb8], eax 
0057bfb0  call dword ptr [ecx + 0x754] 
0057bfb6  test eax, eax 
0057bfb8  jge 0x57bfd2 
0057bfba  mov ecx, dword ptr [ebp - 0xb8] 
0057bfc0  push 0x754 
0057bfc5  push 0x40cc9c 
0057bfca  push ecx 
0057bfcb  push eax 
0057bfcc  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057bfd2  lea edx, [ebp - 0x40] 
0057bfd5  push edx 
0057bfd6  call dword ptr [0x5ea2e8] __vbaStrVarMove
0057bfdc  mov dword ptr [ebp - 0x48], eax 
0057bfdf  mov eax, 8 
0057bfe4  mov dword ptr [ebp - 0x50], eax 
0057bfe7  mov dword ptr [ebp - 0x90], eax 
0057bfed  mov eax, dword ptr [0x5e0588] 
0057bff2  test eax, eax 
0057bff4  mov dword ptr [ebp - 0x88], 0x40f594 
0057bffe  jne 0x57c015 
0057c000  push 0x5e0588 
0057c005  push 0x4090f8 
0057c00a  call dword ptr [0x5ea460] __vbaNew2
0057c010  mov eax, dword ptr [0x5e0588] 
0057c015  mov edx, dword ptr [ebp - 0x50] 
0057c018  sub esp, 0x10 
0057c01b  mov ecx, esp 
0057c01d  mov dword ptr [ecx], edx 
0057c01f  mov edx, dword ptr [ebp - 0x4c] 
0057c022  mov dword ptr [ecx + 4], edx 
0057c025  mov edx, dword ptr [ebp - 0x48] 
0057c028  mov dword ptr [ecx + 8], edx 
0057c02b  mov edx, dword ptr [ebp - 0x44] 
0057c02e  mov dword ptr [ecx + 0xc], edx 
0057c031  mov edx, dword ptr [ebp - 0x90] 
0057c037  sub esp, 0x10 
0057c03a  mov ecx, esp 
0057c03c  mov dword ptr [ecx], edx 
0057c03e  mov edx, dword ptr [ebp - 0x8c] 
0057c044  mov dword ptr [ecx + 4], edx 
0057c047  mov edx, dword ptr [ebp - 0x88] 
0057c04d  mov dword ptr [ecx + 8], edx 
0057c050  mov edx, dword ptr [ebp - 0x84] 
0057c056  push 2 
0057c058  push 0x1e 
0057c05a  mov dword ptr [ecx + 0xc], edx 
0057c05d  mov ecx, dword ptr [eax] 
0057c05f  push eax 
0057c060  call dword ptr [ecx + 0x34c] 
0057c066  push eax 
0057c067  lea edx, [ebp - 0x2c] 
0057c06a  push edx 
0057c06b  call edi 
0057c06d  push eax 
0057c06e  lea eax, [ebp - 0x60] 
0057c071  push eax 
0057c072  call ebx 
0057c074  add esp, 0x30 
0057c077  push eax 
0057c078  call dword ptr [0x5ea3e0] __vbaR4Var
0057c07e  call dword ptr [0x5ea4cc] __vbaFpI4
0057c084  lea ecx, [ebp - 0x2c] 
0057c087  mov dword ptr [esi + 0x84], eax 
0057c08d  call dword ptr [0x5ea514] __vbaFreeObj
0057c093  lea ecx, [ebp - 0x60] 
0057c096  push ecx 
0057c097  lea edx, [ebp - 0x50] 
0057c09a  push edx 
0057c09b  lea eax, [ebp - 0x40] 
0057c09e  push eax 
0057c09f  push 3 
0057c0a1  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057c0a7  mov eax, dword ptr [0x5e0588] 
0057c0ac  add esp, 0x10 
0057c0af  test eax, eax 
0057c0b1  jne 0x57c0c3 
0057c0b3  push 0x5e0588 
0057c0b8  push 0x4090f8 
0057c0bd  call dword ptr [0x5ea460] __vbaNew2
0057c0c3  mov eax, dword ptr [0x5e0588] 
0057c0c8  mov ecx, dword ptr [eax] 
0057c0ca  lea edx, [ebp - 0x40] 
0057c0cd  push edx 
0057c0ce  push eax 
0057c0cf  mov dword ptr [ebp - 0xb8], eax 
0057c0d5  call dword ptr [ecx + 0x754] 
0057c0db  test eax, eax 
0057c0dd  jge 0x57c0f7 
0057c0df  mov ecx, dword ptr [ebp - 0xb8] 
0057c0e5  push 0x754 
0057c0ea  push 0x40cc9c 
0057c0ef  push ecx 
0057c0f0  push eax 
0057c0f1  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057c0f7  lea edx, [ebp - 0x40] 
0057c0fa  push edx 
0057c0fb  call dword ptr [0x5ea2e8] __vbaStrVarMove
0057c101  mov dword ptr [ebp - 0x48], eax 
0057c104  mov eax, 8 
0057c109  mov dword ptr [ebp - 0x50], eax 
0057c10c  mov dword ptr [ebp - 0x90], eax 
0057c112  mov eax, dword ptr [0x5e0588] 
0057c117  test eax, eax 
0057c119  mov dword ptr [ebp - 0x88], 0x40f550 
0057c123  jne 0x57c13a 
0057c125  push 0x5e0588 
0057c12a  push 0x4090f8 
0057c12f  call dword ptr [0x5ea460] __vbaNew2
0057c135  mov eax, dword ptr [0x5e0588] 
0057c13a  mov edx, dword ptr [ebp - 0x50] 
0057c13d  sub esp, 0x10 
0057c140  mov ecx, esp 
0057c142  mov dword ptr [ecx], edx 
0057c144  mov edx, dword ptr [ebp - 0x4c] 
0057c147  mov dword ptr [ecx + 4], edx 
0057c14a  mov edx, dword ptr [ebp - 0x48] 
0057c14d  mov dword ptr [ecx + 8], edx 
0057c150  mov edx, dword ptr [ebp - 0x44] 
0057c153  mov dword ptr [ecx + 0xc], edx 
0057c156  mov edx, dword ptr [ebp - 0x90] 
0057c15c  sub esp, 0x10 
0057c15f  mov ecx, esp 
0057c161  mov dword ptr [ecx], edx 
0057c163  mov edx, dword ptr [ebp - 0x8c] 
0057c169  mov dword ptr [ecx + 4], edx 
0057c16c  mov edx, dword ptr [ebp - 0x88] 
0057c172  mov dword ptr [ecx + 8], edx 
0057c175  mov edx, dword ptr [ebp - 0x84] 
0057c17b  push 2 
0057c17d  push 0x1c 
0057c17f  mov dword ptr [ecx + 0xc], edx 
0057c182  mov ecx, dword ptr [eax] 
0057c184  push eax 
0057c185  call dword ptr [ecx + 0x34c] 
0057c18b  push eax 
0057c18c  lea edx, [ebp - 0x2c] 
0057c18f  push edx 
0057c190  call edi 
0057c192  push eax 
0057c193  lea eax, [ebp - 0x60] 
0057c196  push eax 
0057c197  call ebx 
0057c199  add esp, 0x30 
0057c19c  push eax 
0057c19d  call dword ptr [0x5ea4a0] __vbaI4Var
0057c1a3  lea ebx, [esi + 0x44] 
0057c1a6  lea edx, [ebp - 0xa0] 
0057c1ac  mov ecx, ebx 
0057c1ae  mov dword ptr [ebp - 0x98], eax 
0057c1b4  mov dword ptr [ebp - 0xa0], 3 
0057c1be  call dword ptr [0x5ea2cc] __vbaVarMove
0057c1c4  lea ecx, [ebp - 0x2c] 
0057c1c7  call dword ptr [0x5ea514] __vbaFreeObj
0057c1cd  lea ecx, [ebp - 0x60] 
0057c1d0  push ecx 
0057c1d1  lea edx, [ebp - 0x50] 
0057c1d4  push edx 
0057c1d5  lea eax, [ebp - 0x40] 
0057c1d8  push eax 
0057c1d9  push 3 
0057c1db  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057c1e1  add esp, 0x10 
0057c1e4  lea eax, [esi + 0x64] 
0057c1e7  push eax 
0057c1e8  lea ecx, [ebp - 0x90] 
0057c1ee  push ecx 
0057c1ef  mov word ptr [esi + 0x90], 0xffff 
0057c1f8  mov dword ptr [ebp - 0x88], 0 
0057c202  mov dword ptr [ebp - 0x90], 0x8002 
0057c20c  call dword ptr [0x5ea2ac] __vbaVarTstGt
0057c212  test ax, ax 
0057c215  je 0x57c3de 
0057c21b  lea edx, [ebp - 0x90] 
0057c221  push edx 
0057c222  push ebx 
0057c223  lea eax, [esi + 0x54] 
0057c226  push eax 
0057c227  lea eax, [ebp - 0x40] 
0057c22a  push eax 
0057c22b  mov word ptr [esi + 0x92], 0xffff 
0057c234  mov dword ptr [ebp - 0x88], 0x64 
0057c23e  mov dword ptr [ebp - 0x90], 2 
0057c248  call dword ptr [0x5ea2a8] __vbaVarSub
0057c24e  push eax 
0057c24f  lea ecx, [ebp - 0x50] 
0057c252  push ecx 
0057c253  call dword ptr [0x5ea414] __vbaVarMul
0057c259  push eax 
0057c25a  lea eax, [esi + 0x64] 
0057c25d  push eax 
0057c25e  lea edx, [ebp - 0x60] 
0057c261  push edx 
0057c262  call dword ptr [0x5ea434] __vbaVarDiv
0057c268  push eax 
0057c269  lea eax, [ebp - 0x70] 
0057c26c  push eax 
0057c26d  call dword ptr [0x5ea468] __vbaVarInt
0057c273  mov ebx, dword ptr [0x5ea450] 
0057c279  push eax 
0057c27a  call ebx 
0057c27c  mov edx, dword ptr [ebp - 0x9c] 
0057c282  sub esp, 0x10 
0057c285  mov word ptr [ebp - 0x98], ax 
0057c28c  mov ecx, esp 
0057c28e  mov eax, 2 
0057c293  mov dword ptr [ecx], eax 
0057c295  mov dword ptr [ebp - 0xa0], eax 
0057c29b  mov eax, dword ptr [ebp - 0x98] 
0057c2a1  mov dword ptr [ecx + 4], edx 
0057c2a4  mov edx, dword ptr [ebp - 0x94] 
0057c2aa  mov dword ptr [ecx + 8], eax 
0057c2ad  mov eax, dword ptr [esi] 
0057c2af  push 0x68030000 
0057c2b4  push esi 
0057c2b5  mov dword ptr [ecx + 0xc], edx 
0057c2b8  call dword ptr [eax + 0x33c] 
0057c2be  push eax 
0057c2bf  lea ecx, [ebp - 0x2c] 
0057c2c2  push ecx 
0057c2c3  call edi 
0057c2c5  push eax 
0057c2c6  call dword ptr [0x5ea4fc] __vbaLateIdSt
0057c2cc  lea ecx, [ebp - 0x2c] 
0057c2cf  call dword ptr [0x5ea514] __vbaFreeObj
0057c2d5  mov edx, dword ptr [esi] 
0057c2d7  push 0 
0057c2d9  push 0x68030000 
0057c2de  push esi 
0057c2df  mov word ptr [esi + 0x92], 0xffff 
0057c2e8  call dword ptr [edx + 0x33c] 
0057c2ee  push eax 
0057c2ef  lea eax, [ebp - 0x2c] 
0057c2f2  push eax 
0057c2f3  call edi 
0057c2f5  push eax 
0057c2f6  lea ecx, [ebp - 0x40] 
0057c2f9  push ecx 
0057c2fa  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057c300  add esp, 0x10 
0057c303  push eax 
0057c304  call ebx 
0057c306  mov word ptr [ebp - 0x98], ax 
0057c30d  mov eax, 2 
0057c312  mov dword ptr [ebp - 0xa0], eax 
0057c318  mov dword ptr [ebp - 0x90], eax 
0057c31e  lea edx, [ebp - 0xa0] 
0057c324  push edx 
0057c325  lea eax, [ebp - 0x90] 
0057c32b  push eax 
0057c32c  lea eax, [esi + 0x74] 
0057c32f  mov dword ptr [ebp - 0x88], 0x64 
0057c339  push eax 
0057c33a  lea ecx, [ebp - 0x50] 
0057c33d  push ecx 
0057c33e  call dword ptr [0x5ea414] __vbaVarMul
0057c344  push eax 
0057c345  lea eax, [esi + 0x64] 
0057c348  push eax 
0057c349  lea edx, [ebp - 0x60] 
0057c34c  push edx 
0057c34d  call dword ptr [0x5ea434] __vbaVarDiv
0057c353  push eax 
0057c354  lea eax, [ebp - 0x70] 
0057c357  push eax 
0057c358  call dword ptr [0x5ea4b0] __vbaVarAdd
0057c35e  push eax 
0057c35f  lea ecx, [ebp - 0x80] 
0057c362  push ecx 
0057c363  call dword ptr [0x5ea468] __vbaVarInt
0057c369  push eax 
0057c36a  call ebx 
0057c36c  mov word ptr [ebp - 0xa8], ax 
0057c373  mov ecx, dword ptr [ebp - 0xa8] 
0057c379  sub esp, 0x10 
0057c37c  mov edx, esp 
0057c37e  mov eax, 2 
0057c383  mov dword ptr [edx], eax 
0057c385  mov eax, dword ptr [ebp - 0xac] 
0057c38b  mov dword ptr [edx + 4], eax 
0057c38e  mov eax, dword ptr [ebp - 0xa4] 
0057c394  mov dword ptr [edx + 8], ecx 
0057c397  mov ecx, dword ptr [esi] 
0057c399  push 0x68030000 
0057c39e  push esi 
0057c39f  mov dword ptr [edx + 0xc], eax 
0057c3a2  call dword ptr [ecx + 0x338] 
0057c3a8  push eax 
0057c3a9  lea edx, [ebp - 0x30] 
0057c3ac  push edx 
0057c3ad  call edi 
0057c3af  push eax 
0057c3b0  call dword ptr [0x5ea4fc] __vbaLateIdSt
0057c3b6  lea eax, [ebp - 0x30] 
0057c3b9  push eax 
0057c3ba  lea ecx, [ebp - 0x2c] 
0057c3bd  push ecx 
0057c3be  push 2 
0057c3c0  call dword ptr [0x5ea300] __vbaFreeObjList
0057c3c6  add esp, 0xc 
0057c3c9  lea edx, [ebp - 0x70] 
0057c3cc  push edx 
0057c3cd  lea eax, [ebp - 0x40] 
0057c3d0  push eax 
0057c3d1  push 2 
0057c3d3  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057c3d9  add esp, 0xc 
0057c3dc  jmp 0x57c3e4 
0057c3de  mov ebx, dword ptr [0x5ea450] 
0057c3e4  fld qword ptr [esi + 0x88] 
0057c3ea  mov word ptr [esi + 0x92], 0xffff 
0057c3f3  fmul qword ptr [0x401670] 
0057c3f9  fnstsw ax 
0057c3fb  test al, 0xd 
0057c3fd  jne 0x57c9e8 
0057c403  call dword ptr [0x5ea4c0] __vbaFpI2
0057c409  mov edx, dword ptr [ebp - 0x8c] 
0057c40f  sub esp, 0x10 
0057c412  mov word ptr [ebp - 0x88], ax 
0057c419  mov ecx, esp 
0057c41b  mov eax, 2 
0057c420  mov dword ptr [ecx], eax 
0057c422  mov dword ptr [ebp - 0x90], eax 
0057c428  mov eax, dword ptr [ebp - 0x88] 
0057c42e  mov dword ptr [ecx + 4], edx 
0057c431  mov edx, dword ptr [ebp - 0x84] 
0057c437  mov dword ptr [ecx + 8], eax 
0057c43a  mov eax, dword ptr [esi] 
0057c43c  push 0x68030000 
0057c441  push esi 
0057c442  mov dword ptr [ecx + 0xc], edx 
0057c445  call dword ptr [eax + 0x334] 
0057c44b  push eax 
0057c44c  lea ecx, [ebp - 0x2c] 
0057c44f  push ecx 
0057c450  call edi 
0057c452  push eax 
0057c453  call dword ptr [0x5ea4fc] __vbaLateIdSt
0057c459  lea ecx, [ebp - 0x2c] 
0057c45c  call dword ptr [0x5ea514] __vbaFreeObj
0057c462  mov ecx, dword ptr [esi + 0x84] 
0057c468  mov word ptr [esi + 0x92], 0xffff 
0057c471  call dword ptr [0x5ea350] __vbaI4Abs
0057c477  mov edx, 0x280a 
0057c47c  sub edx, eax 
0057c47e  jo 0x57c9ed 
0057c484  mov dword ptr [ebp - 0xd0], edx 
0057c48a  fild dword ptr [ebp - 0xd0] 
0057c490  mov ecx, dword ptr [esi + 0x84] 
0057c496  fstp qword ptr [ebp - 0xd8] 
0057c49c  fld qword ptr [ebp - 0xd8] 
0057c4a2  cmp dword ptr [0x5e0000], 0 
0057c4a9  jne 0x57c4b3 
0057c4ab  fdiv qword ptr [0x401670] 
0057c4b1  jmp 0x57c4c4 
0057c4b3  push dword ptr [0x401674] 
0057c4b9  push dword ptr [0x401670] 
0057c4bf  call 0x402394 
0057c4c4  fnstsw ax 
0057c4c6  test al, 0xd 
0057c4c8  jne 0x57c9e8 
0057c4ce  fstp qword ptr [ebp - 0xe0] 
0057c4d4  call dword ptr [0x5ea310] __vbaI4Sgn
0057c4da  movsx eax, ax 
0057c4dd  mov dword ptr [ebp - 0xe4], eax 
0057c4e3  fild dword ptr [ebp - 0xe4] 
0057c4e9  fstp qword ptr [ebp - 0xec] 
0057c4ef  fld qword ptr [ebp - 0xe0] 
0057c4f5  fmul qword ptr [ebp - 0xec] 
0057c4fb  fnstsw ax 
0057c4fd  test al, 0xd 
0057c4ff  jne 0x57c9e8 
0057c505  call dword ptr [0x5ea4c0] __vbaFpI2
0057c50b  mov edx, dword ptr [ebp - 0x8c] 
0057c511  sub esp, 0x10 
0057c514  mov word ptr [ebp - 0x88], ax 
0057c51b  mov ecx, esp 
0057c51d  mov eax, 2 
0057c522  mov dword ptr [ecx], eax 
0057c524  mov dword ptr [ebp - 0x90], eax 
0057c52a  mov eax, dword ptr [ebp - 0x88] 
0057c530  mov dword ptr [ecx + 4], edx 
0057c533  mov edx, dword ptr [ebp - 0x84] 
0057c539  mov dword ptr [ecx + 8], eax 
0057c53c  mov eax, dword ptr [esi] 
0057c53e  push 0x68030000 
0057c543  push esi 
0057c544  mov dword ptr [ecx + 0xc], edx 
0057c547  call dword ptr [eax + 0x334] 
0057c54d  push eax 
0057c54e  lea ecx, [ebp - 0x2c] 
0057c551  push ecx 
0057c552  call edi 
0057c554  push eax 
0057c555  call dword ptr [0x5ea4fc] __vbaLateIdSt
0057c55b  lea ecx, [ebp - 0x2c] 
0057c55e  call dword ptr [0x5ea514] __vbaFreeObj
0057c564  mov ecx, dword ptr [esi + 0x84] 
0057c56a  call dword ptr [0x5ea350] __vbaI4Abs
0057c570  mov edx, 0x280a 
0057c575  sub edx, eax 
0057c577  jo 0x57c9ed 
0057c57d  mov dword ptr [ebp - 0xf0], edx 
0057c583  fild dword ptr [ebp - 0xf0] 
0057c589  mov ecx, dword ptr [esi + 0x84] 
0057c58f  fstp qword ptr [ebp - 0xf8] 
0057c595  fld qword ptr [ebp - 0xf8] 
0057c59b  cmp dword ptr [0x5e0000], 0 
0057c5a2  jne 0x57c5ac 
0057c5a4  fdiv qword ptr [0x401670] 
0057c5aa  jmp 0x57c5bd 
0057c5ac  push dword ptr [0x401674] 
0057c5b2  push dword ptr [0x401670] 
0057c5b8  call 0x402394 
0057c5bd  fnstsw ax 
0057c5bf  test al, 0xd 
0057c5c1  jne 0x57c9e8 
0057c5c7  fstp qword ptr [ebp - 0x100] 
0057c5cd  call dword ptr [0x5ea310] __vbaI4Sgn
0057c5d3  movsx eax, ax 
0057c5d6  mov dword ptr [ebp - 0x104], eax 
0057c5dc  lea edx, [ebp - 0x90] 
0057c5e2  lea ecx, [ebp - 0x24] 
0057c5e5  fild dword ptr [ebp - 0x104] 
0057c5eb  mov dword ptr [ebp - 0x90], 5 
0057c5f5  fstp qword ptr [ebp - 0x10c] 
0057c5fb  fld qword ptr [ebp - 0x100] 
0057c601  fmul qword ptr [ebp - 0x10c] 
0057c607  fstp qword ptr [ebp - 0x88] 
0057c60d  fnstsw ax 
0057c60f  test al, 0xd 
0057c611  jne 0x57c9e8 
0057c617  call dword ptr [0x5ea2cc] __vbaVarMove
0057c61d  mov eax, 2 
0057c622  lea ecx, [ebp - 0x24] 
0057c625  push ecx 
0057c626  lea edx, [ebp - 0x90] 
0057c62c  mov dword ptr [ebp - 0x90], eax 
0057c632  mov dword ptr [ebp - 0x98], eax 
0057c638  mov dword ptr [ebp - 0xa0], eax 
0057c63e  push edx 
0057c63f  lea eax, [ebp - 0x40] 
0057c642  push eax 
0057c643  mov word ptr [esi + 0x92], 0xffff 
0057c64c  mov dword ptr [ebp - 0x88], 0x64 
0057c656  call dword ptr [0x5ea4b0] __vbaVarAdd
0057c65c  push eax 
0057c65d  lea ecx, [ebp - 0xa0] 
0057c663  push ecx 
0057c664  lea edx, [ebp - 0x50] 
0057c667  push edx 
0057c668  call dword ptr [0x5ea434] __vbaVarDiv
0057c66e  push eax 
0057c66f  call ebx 
0057c671  mov edx, dword ptr [ebp - 0xac] 
0057c677  sub esp, 0x10 
0057c67a  mov word ptr [ebp - 0xa8], ax 
0057c681  mov ecx, esp 
0057c683  mov eax, 2 
0057c688  mov dword ptr [ecx], eax 
0057c68a  mov eax, dword ptr [ebp - 0xa8] 
0057c690  mov dword ptr [ecx + 4], edx 
0057c693  mov edx, dword ptr [ebp - 0xa4] 
0057c699  mov dword ptr [ecx + 8], eax 
0057c69c  mov eax, dword ptr [esi] 
0057c69e  push 0x68030000 
0057c6a3  push esi 
0057c6a4  mov dword ptr [ecx + 0xc], edx 
0057c6a7  call dword ptr [eax + 0x340] 
0057c6ad  push eax 
0057c6ae  lea ecx, [ebp - 0x2c] 
0057c6b1  push ecx 
0057c6b2  call edi 
0057c6b4  push eax 
0057c6b5  call dword ptr [0x5ea4fc] __vbaLateIdSt
0057c6bb  lea ecx, [ebp - 0x2c] 
0057c6be  call dword ptr [0x5ea514] __vbaFreeObj
0057c6c4  lea ecx, [ebp - 0x40] 
0057c6c7  call dword ptr [0x5ea2d8] __vbaFreeVar
0057c6cd  lea eax, [esi + 0x34] 
0057c6d0  push eax 
0057c6d1  call ebx 
0057c6d3  mov edx, dword ptr [esi] 
0057c6d5  mov dword ptr [ebp - 0xb4], eax 
0057c6db  lea eax, [ebp - 0xb4] 
0057c6e1  push eax 
0057c6e2  push esi 
0057c6e3  call dword ptr [edx + 0x710] 
0057c6e9  test eax, eax 
0057c6eb  jge 0x57c6ff 
0057c6ed  push 0x710 
0057c6f2  push 0x40f154 
0057c6f7  push esi 
0057c6f8  push eax 
0057c6f9  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057c6ff  lea eax, [esi + 0x64] 
0057c702  push eax 
0057c703  lea ecx, [ebp - 0x90] 
0057c709  push ecx 
0057c70a  mov dword ptr [ebp - 0x88], 0x168 
0057c714  mov dword ptr [ebp - 0x90], 0x8002 
0057c71e  call dword ptr [0x5ea49c] __vbaVarTstNe
0057c724  test ax, ax 
0057c727  je 0x57c7c1 
0057c72d  mov edx, dword ptr [esi] 
0057c72f  push esi 
0057c730  call dword ptr [edx + 0x324] 
0057c736  push eax 
0057c737  lea eax, [ebp - 0x2c] 
0057c73a  push eax 
0057c73b  call edi 
0057c73d  lea edx, [ebp - 0x30] 
0057c740  push edx 
0057c741  mov ebx, eax 
0057c743  mov ecx, dword ptr [ebx] 
0057c745  push 3 
0057c747  push ebx 
0057c748  call dword ptr [ecx + 0x40] 
0057c74b  test eax, eax 
0057c74d  jge 0x57c75e 
0057c74f  push 0x40 
0057c751  push 0x40dadc 
0057c756  push ebx 
0057c757  push eax 
0057c758  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057c75e  mov eax, dword ptr [ebp - 0x30] 
0057c761  mov ecx, dword ptr [eax] 
0057c763  push 0 
0057c765  push eax 
0057c766  mov ebx, eax 
0057c768  call dword ptr [ecx + 0x8c] 
0057c76e  test eax, eax 
0057c770  jge 0x57c784 
0057c772  push 0x8c 
0057c777  push 0x40c980 
0057c77c  push ebx 
0057c77d  push eax 
0057c77e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057c784  lea edx, [ebp - 0x30] 
0057c787  push edx 
0057c788  lea eax, [ebp - 0x2c] 
0057c78b  push eax 
0057c78c  push 2 
0057c78e  call dword ptr [0x5ea300] __vbaFreeObjList
0057c794  mov ecx, dword ptr [esi] 
0057c796  add esp, 0xc 
0057c799  push esi 
0057c79a  call dword ptr [ecx + 0x320] 
0057c7a0  push eax 
0057c7a1  lea edx, [ebp - 0x2c] 
0057c7a4  push edx 
0057c7a5  call edi 
0057c7a7  mov edi, eax 
0057c7a9  mov eax, dword ptr [edi] 
0057c7ab  push 0 
0057c7ad  push edi 
0057c7ae  call dword ptr [eax + 0x8c] 
0057c7b4  test eax, eax 
0057c7b6  jge 0x57c85e 
0057c7bc  jmp 0x57c84c 
0057c7c1  mov ecx, dword ptr [esi] 
0057c7c3  push esi 
0057c7c4  call dword ptr [ecx + 0x324] 
0057c7ca  push eax 
0057c7cb  lea edx, [ebp - 0x2c] 
0057c7ce  push edx 
0057c7cf  call edi 
0057c7d1  lea ecx, [ebp - 0x30] 
0057c7d4  push ecx 
0057c7d5  mov ebx, eax 
0057c7d7  mov eax, dword ptr [ebx] 
0057c7d9  push 3 
0057c7db  push ebx 
0057c7dc  call dword ptr [eax + 0x40] 
0057c7df  test eax, eax 
0057c7e1  jge 0x57c7f2 
0057c7e3  push 0x40 
0057c7e5  push 0x40dadc 
0057c7ea  push ebx 
0057c7eb  push eax 
0057c7ec  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057c7f2  mov eax, dword ptr [ebp - 0x30] 
0057c7f5  mov edx, dword ptr [eax] 
0057c7f7  push -1 
0057c7f9  push eax 
0057c7fa  mov ebx, eax 
0057c7fc  call dword ptr [edx + 0x8c] 
0057c802  test eax, eax 
0057c804  jge 0x57c818 
0057c806  push 0x8c 
0057c80b  push 0x40c980 
0057c810  push ebx 
0057c811  push eax 
0057c812  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057c818  lea eax, [ebp - 0x30] 
0057c81b  push eax 
0057c81c  lea ecx, [ebp - 0x2c] 
0057c81f  push ecx 
0057c820  push 2 
0057c822  call dword ptr [0x5ea300] __vbaFreeObjList
0057c828  mov edx, dword ptr [esi] 
0057c82a  add esp, 0xc 
0057c82d  push esi 
0057c82e  call dword ptr [edx + 0x320] 
0057c834  push eax 
0057c835  lea eax, [ebp - 0x2c] 
0057c838  push eax 
0057c839  call edi 
0057c83b  mov edi, eax 
0057c83d  mov ecx, dword ptr [edi] 
0057c83f  push -1 
0057c841  push edi 
0057c842  call dword ptr [ecx + 0x8c] 
0057c848  test eax, eax 
0057c84a  jge 0x57c85e 
0057c84c  push 0x8c 
0057c851  push 0x40c980 
0057c856  push edi 
0057c857  push eax 
0057c858  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057c85e  lea ecx, [ebp - 0x2c] 
0057c861  call dword ptr [0x5ea514] __vbaFreeObj
0057c867  mov word ptr [esi + 0x90], 0 
0057c870  mov eax, dword ptr [0x5e07e8] 
0057c875  test eax, eax 
0057c877  jne 0x57c889 
0057c879  push 0x5e07e8 
0057c87e  push 0x406978 
0057c883  call dword ptr [0x5ea460] __vbaNew2
0057c889  mov edi, dword ptr [0x5e07e8] 
0057c88f  sub esp, 0x10 
0057c892  mov ecx, 0xa 
0057c897  mov dword ptr [ebp - 0x90], ecx 
0057c89d  mov dword ptr [ebp - 0xa0], ecx 
0057c8a3  mov ebx, esp 
0057c8a5  mov dword ptr [ebx], ecx 
0057c8a7  mov ecx, dword ptr [ebp - 0x9c] 
0057c8ad  mov dword ptr [ebx + 4], ecx 
0057c8b0  mov eax, 0x80020004 
0057c8b5  mov dword ptr [ebx + 8], eax 
0057c8b8  mov dword ptr [ebp - 0x98], eax 
0057c8be  mov dword ptr [ebp - 0x88], eax 
0057c8c4  mov eax, dword ptr [ebp - 0x94] 
0057c8ca  mov edx, dword ptr [edi] 
0057c8cc  mov dword ptr [ebx + 0xc], eax 
0057c8cf  mov eax, dword ptr [ebp - 0x90] 
0057c8d5  sub esp, 0x10 
0057c8d8  mov ecx, esp 
0057c8da  mov dword ptr [ecx], eax 
0057c8dc  mov eax, dword ptr [ebp - 0x8c] 
0057c8e2  mov dword ptr [ecx + 4], eax 
0057c8e5  mov eax, dword ptr [ebp - 0x88] 
0057c8eb  mov dword ptr [ecx + 8], eax 
0057c8ee  mov eax, dword ptr [ebp - 0x84] 
0057c8f4  push edi 
0057c8f5  mov dword ptr [ecx + 0xc], eax 
0057c8f8  call dword ptr [edx + 0x2b0] 
0057c8fe  test eax, eax 
0057c900  jge 0x57c914 
0057c902  push 0x2b0 
0057c907  push 0x40f124 
0057c90c  push edi 
0057c90d  push eax 
0057c90e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057c914  mov word ptr [esi + 0x92], 0 
0057c91d  mov eax, dword ptr [0x5e05b0] 
0057c922  test eax, eax 
0057c924  jne 0x57c936 
0057c926  push 0x5e05b0 
0057c92b  push 0x40802c 
0057c930  call dword ptr [0x5ea460] __vbaNew2
0057c936  mov esi, dword ptr [0x5e05b0] 
0057c93c  mov ecx, dword ptr [esi] 
0057c93e  push esi 
0057c93f  call dword ptr [ecx + 0x2b4] 
0057c945  test eax, eax 
0057c947  jge 0x57c95b 
0057c949  push 0x2b4 
0057c94e  push 0x40d1d0 
0057c953  push esi 
0057c954  push eax 
0057c955  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057c95b  mov edx, 0x40d580 
0057c960  lea ecx, [ebp - 0x28] 
0057c963  call dword ptr [0x5ea474] __vbaStrCopy
0057c969  lea edx, [ebp - 0x28] 
0057c96c  push edx 
0057c96d  call 0x5b50f0 
0057c972  lea ecx, [ebp - 0x28] 
0057c975  call dword ptr [0x5ea510] __vbaFreeStr
0057c97b  wait  
0057c97c  push 0x57c9c9 
0057c981  jmp 0x57c9bf 
0057c983  lea ecx, [ebp - 0x28] 
0057c986  call dword ptr [0x5ea510] __vbaFreeStr
0057c98c  lea eax, [ebp - 0x30] 
0057c98f  push eax 
0057c990  lea ecx, [ebp - 0x2c] 
0057c993  push ecx 
0057c994  push 2 
0057c996  call dword ptr [0x5ea300] __vbaFreeObjList
0057c99c  add esp, 0xc 
0057c99f  lea edx, [ebp - 0x80] 
0057c9a2  push edx 
0057c9a3  lea eax, [ebp - 0x70] 
0057c9a6  push eax 
0057c9a7  lea ecx, [ebp - 0x60] 
0057c9aa  push ecx 
0057c9ab  lea edx, [ebp - 0x50] 
0057c9ae  push edx 
0057c9af  lea eax, [ebp - 0x40] 
0057c9b2  push eax 
0057c9b3  push 5 
0057c9b5  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057c9bb  add esp, 0x18 
0057c9be  ret  
0057c9bf  lea ecx, [ebp - 0x24] 
0057c9c2  jmp dword ptr [0x5ea2d8] __vbaFreeVar
0057c9c8  ret  
0057c9c9  mov eax, dword ptr [ebp + 8] 
0057c9cc  mov ecx, dword ptr [eax] 
0057c9ce  push eax 
0057c9cf  call dword ptr [ecx + 8] 
0057c9d2  mov ecx, dword ptr [ebp - 0x14] 
0057c9d5  mov eax, dword ptr [ebp - 4] 
0057c9d8  pop edi 
0057c9d9  pop esi 
0057c9da  mov dword ptr fs:[0], ecx 
0057c9e1  pop ebx 
0057c9e2  mov esp, ebp 
0057c9e4  pop ebp 
0057c9e5  ret 4 
0057c9e8  jmp 0x40237c 
0057c9ed  call dword ptr [0x5ea458] __vbaErrorOverflow
0057c9f3  nop  
0057c9f4  nop  
0057c9f5  nop  
0057c9f6  nop  
0057c9f7  nop  
0057c9f8  nop  
0057c9f9  nop  
0057c9fa  nop  
0057c9fb  nop  
0057c9fc  nop  
0057c9fd  nop  
0057c9fe  nop  
0057c9ff  nop  
