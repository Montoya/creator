005a7710  push ebp 
005a7711  mov ebp, esp 
005a7713  sub esp, 0xc 
005a7716  push 0x402376 
005a771b  mov eax, dword ptr fs:[0] 
005a7721  push eax 
005a7722  mov dword ptr fs:[0], esp 
005a7729  sub esp, 0x18c 
005a772f  push ebx 
005a7730  push esi 
005a7731  mov esi, dword ptr [ebp + 8] 
005a7734  push edi 
005a7735  mov eax, esi 
005a7737  and esi, 0xfffffffe 
005a773a  mov ecx, dword ptr [esi] 
005a773c  mov dword ptr [ebp - 0xc], esp 
005a773f  and eax, 1 
005a7742  mov dword ptr [ebp - 8], 0x401cf0 
005a7749  push esi 
005a774a  mov dword ptr [ebp - 4], eax 
005a774d  mov dword ptr [ebp + 8], esi 
005a7750  call dword ptr [ecx + 4] 
005a7753  mov eax, dword ptr [0x5e136c] 
005a7758  xor ebx, ebx 
005a775a  cmp eax, ebx 
005a775c  mov dword ptr [ebp - 0x1c], ebx 
005a775f  mov dword ptr [ebp - 0x20], ebx 
005a7762  mov dword ptr [ebp - 0x24], ebx 
005a7765  mov dword ptr [ebp - 0x34], ebx 
005a7768  mov dword ptr [ebp - 0x44], ebx 
005a776b  mov dword ptr [ebp - 0x48], ebx 
005a776e  mov dword ptr [ebp - 0x58], ebx 
005a7771  mov dword ptr [ebp - 0x5c], ebx 
005a7774  mov dword ptr [ebp - 0x60], ebx 
005a7777  mov dword ptr [ebp - 0x64], ebx 
005a777a  mov dword ptr [ebp - 0x68], ebx 
005a777d  mov dword ptr [ebp - 0x6c], ebx 
005a7780  mov dword ptr [ebp - 0x70], ebx 
005a7783  mov dword ptr [ebp - 0x74], ebx 
005a7786  mov dword ptr [ebp - 0x78], ebx 
005a7789  mov dword ptr [ebp - 0x7c], ebx 
005a778c  mov dword ptr [ebp - 0x8c], ebx 
005a7792  mov dword ptr [ebp - 0x9c], ebx 
005a7798  mov dword ptr [ebp - 0xac], ebx 
005a779e  mov dword ptr [ebp - 0xbc], ebx 
005a77a4  mov dword ptr [ebp - 0xcc], ebx 
005a77aa  mov dword ptr [ebp - 0xdc], ebx 
005a77b0  mov dword ptr [ebp - 0xec], ebx 
005a77b6  mov dword ptr [ebp - 0xfc], ebx 
005a77bc  mov dword ptr [ebp - 0x100], ebx 
005a77c2  mov dword ptr [ebp - 0x128], ebx 
005a77c8  mov dword ptr [ebp - 0x138], ebx 
005a77ce  jne 0x5a77e0 
005a77d0  push 0x5e136c 
005a77d5  push 0x40c8e8 
005a77da  call dword ptr [0x5ea460] __vbaNew2
005a77e0  mov edi, dword ptr [0x5e136c] 
005a77e6  xor edx, edx 
005a77e8  mov dx, word ptr [0x5e0088] 
005a77ef  push 0x4115c4 
005a77f4  mov dword ptr [ebp - 0x104], edi 
005a77fa  push edx 
005a77fb  call dword ptr [0x5ea2b8] __vbaStrI2
005a7801  mov edx, eax 
005a7803  lea ecx, [ebp - 0x5c] 
005a7806  call dword ptr [0x5ea4e8] __vbaStrMove
005a780c  push eax 
005a780d  call dword ptr [0x5ea318] __vbaStrCat
005a7813  mov dword ptr [ebp - 0x84], eax 
005a7819  lea eax, [ebp - 0x68] 
005a781c  push eax 
005a781d  lea ecx, [ebp - 0x34] 
005a7820  mov dword ptr [ebp - 0x8c], 8 
005a782a  mov edi, dword ptr [edi] 
005a782c  push ecx 
005a782d  call dword ptr [0x5ea450] __vbaI2Var
005a7833  mov ecx, dword ptr [ebp - 0x88] 
005a7839  mov dword ptr [ebp - 0x17c], edi 
005a783f  mov edi, dword ptr [ebp - 0x104] 
005a7845  push eax 
005a7846  mov eax, dword ptr [ebp - 0x8c] 
005a784c  sub esp, 0x10 
005a784f  mov edx, esp 
005a7851  mov dword ptr [edx], eax 
005a7853  mov eax, dword ptr [ebp - 0x84] 
005a7859  mov dword ptr [edx + 4], ecx 
005a785c  mov ecx, dword ptr [ebp - 0x80] 
005a785f  mov dword ptr [edx + 8], eax 
005a7862  mov dword ptr [edx + 0xc], ecx 
005a7865  mov edx, dword ptr [ebp - 0x17c] 
005a786b  push edi 
005a786c  call dword ptr [edx + 0x34] 
005a786f  cmp eax, ebx 
005a7871  jge 0x5a7882 
005a7873  push 0x34 
005a7875  push 0x40c8d8 
005a787a  push edi 
005a787b  push eax 
005a787c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a7882  mov eax, dword ptr [ebp - 0x68] 
005a7885  mov edi, dword ptr [esi] 
005a7887  push eax 
005a7888  lea eax, [ebp - 0x6c] 
005a788b  push eax 
005a788c  mov dword ptr [ebp - 0x68], ebx 
005a788f  call dword ptr [0x5ea358] __vbaObjSet
005a7895  push eax 
005a7896  push esi 
005a7897  call dword ptr [edi + 0x154] 
005a789d  cmp eax, ebx 
005a789f  jge 0x5a78b3 
005a78a1  push 0x154 
005a78a6  push 0x40d840 
005a78ab  push esi 
005a78ac  push eax 
005a78ad  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a78b3  lea ecx, [ebp - 0x5c] 
005a78b6  call dword ptr [0x5ea510] __vbaFreeStr
005a78bc  lea ecx, [ebp - 0x6c] 
005a78bf  call dword ptr [0x5ea514] __vbaFreeObj
005a78c5  lea ecx, [ebp - 0x8c] 
005a78cb  call dword ptr [0x5ea2d8] __vbaFreeVar
005a78d1  cmp dword ptr [0x5e136c], ebx 
005a78d7  jne 0x5a78e9 
005a78d9  push 0x5e136c 
005a78de  push 0x40c8e8 
005a78e3  call dword ptr [0x5ea460] __vbaNew2
005a78e9  mov edi, dword ptr [0x5e136c] 
005a78ef  xor ecx, ecx 
005a78f1  mov cx, word ptr [0x5e0088] 
005a78f8  push 0x40c93c 
005a78fd  mov dword ptr [ebp - 0x104], edi 
005a7903  push ecx 
005a7904  call dword ptr [0x5ea2b8] __vbaStrI2
005a790a  mov edx, eax 
005a790c  lea ecx, [ebp - 0x5c] 
005a790f  call dword ptr [0x5ea4e8] __vbaStrMove
005a7915  push eax 
005a7916  call dword ptr [0x5ea318] __vbaStrCat
005a791c  mov edx, eax 
005a791e  lea ecx, [ebp - 0x60] 
005a7921  call dword ptr [0x5ea4e8] __vbaStrMove
005a7927  push eax 
005a7928  push 0x4115e8 
005a792d  call dword ptr [0x5ea318] __vbaStrCat
005a7933  mov dword ptr [ebp - 0x84], eax 
005a7939  lea edx, [ebp - 0x68] 
005a793c  push edx 
005a793d  lea eax, [ebp - 0x34] 
005a7940  mov dword ptr [ebp - 0x8c], 8 
005a794a  mov edi, dword ptr [edi] 
005a794c  push eax 
005a794d  call dword ptr [0x5ea450] __vbaI2Var
005a7953  mov edx, dword ptr [ebp - 0x8c] 
005a7959  mov dword ptr [ebp - 0x180], edi 
005a795f  mov edi, dword ptr [ebp - 0x104] 
005a7965  push eax 
005a7966  mov eax, dword ptr [ebp - 0x88] 
005a796c  sub esp, 0x10 
005a796f  mov ecx, esp 
005a7971  mov dword ptr [ecx], edx 
005a7973  mov edx, dword ptr [ebp - 0x84] 
005a7979  mov dword ptr [ecx + 4], eax 
005a797c  mov eax, dword ptr [ebp - 0x80] 
005a797f  mov dword ptr [ecx + 8], edx 
005a7982  mov dword ptr [ecx + 0xc], eax 
005a7985  mov ecx, dword ptr [ebp - 0x180] 
005a798b  push edi 
005a798c  call dword ptr [ecx + 0x34] 
005a798f  cmp eax, ebx 
005a7991  jge 0x5a79a2 
005a7993  push 0x34 
005a7995  push 0x40c8d8 
005a799a  push edi 
005a799b  push eax 
005a799c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a79a2  mov edx, dword ptr [esi] 
005a79a4  push 0x40c928 
005a79a9  push ebx 
005a79aa  push 4 
005a79ac  push esi 
005a79ad  call dword ptr [edx + 0x314] 
005a79b3  mov edi, dword ptr [0x5ea358] 
005a79b9  push eax 
005a79ba  lea eax, [ebp - 0x6c] 
005a79bd  push eax 
005a79be  call edi 
005a79c0  push eax 
005a79c1  lea ecx, [ebp - 0x9c] 
005a79c7  push ecx 
005a79c8  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a79ce  add esp, 0x10 
005a79d1  push eax 
005a79d2  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a79d8  push eax 
005a79d9  lea edx, [ebp - 0x70] 
005a79dc  push edx 
005a79dd  call edi 
005a79df  mov edi, eax 
005a79e1  mov eax, dword ptr [ebp - 0x68] 
005a79e4  lea edx, [ebp - 0xec] 
005a79ea  lea ecx, [ebp - 0xbc] 
005a79f0  mov dword ptr [ebp - 0x68], ebx 
005a79f3  mov dword ptr [ebp - 0xc4], eax 
005a79f9  mov dword ptr [ebp - 0xcc], 9 
005a7a03  mov dword ptr [ebp - 0xe4], 0x410dec 
005a7a0d  mov dword ptr [ebp - 0xec], 8 
005a7a17  call dword ptr [0x5ea4b4] __vbaVarDup
005a7a1d  lea ecx, [ebp - 0x74] 
005a7a20  push ecx 
005a7a21  lea edx, [ebp - 0xcc] 
005a7a27  push edx 
005a7a28  lea ecx, [ebp - 0xbc] 
005a7a2e  push ecx 
005a7a2f  lea edx, [ebp - 0xac] 
005a7a35  push edx 
005a7a36  mov dword ptr [ebp - 0xa4], 1 
005a7a40  mov dword ptr [ebp - 0xac], 2 
005a7a4a  mov eax, dword ptr [edi] 
005a7a4c  push edi 
005a7a4d  call dword ptr [eax + 0x2c] 
005a7a50  cmp eax, ebx 
005a7a52  jge 0x5a7a63 
005a7a54  push 0x2c 
005a7a56  push 0x40c928 
005a7a5b  push edi 
005a7a5c  push eax 
005a7a5d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a7a63  mov eax, dword ptr [ebp - 0x74] 
005a7a66  push eax 
005a7a67  lea eax, [ebp - 0x58] 
005a7a6a  push eax 
005a7a6b  mov dword ptr [ebp - 0x74], ebx 
005a7a6e  call dword ptr [0x5ea478] __vbaVarSetObj
005a7a74  lea ecx, [ebp - 0x60] 
005a7a77  push ecx 
005a7a78  lea edx, [ebp - 0x5c] 
005a7a7b  push edx 
005a7a7c  push 2 
005a7a7e  call dword ptr [0x5ea484] __vbaFreeStrList
005a7a84  add esp, 0xc 
005a7a87  lea eax, [ebp - 0x70] 
005a7a8a  push eax 
005a7a8b  lea ecx, [ebp - 0x6c] 
005a7a8e  push ecx 
005a7a8f  push 2 
005a7a91  call dword ptr [0x5ea300] __vbaFreeObjList
005a7a97  add esp, 0xc 
005a7a9a  lea edx, [ebp - 0xcc] 
005a7aa0  push edx 
005a7aa1  lea eax, [ebp - 0xbc] 
005a7aa7  push eax 
005a7aa8  lea ecx, [ebp - 0xac] 
005a7aae  push ecx 
005a7aaf  lea edx, [ebp - 0x9c] 
005a7ab5  push edx 
005a7ab6  lea eax, [ebp - 0x8c] 
005a7abc  push eax 
005a7abd  push 5 
005a7abf  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a7ac5  mov eax, dword ptr [0x5e136c] 
005a7aca  add esp, 0x18 
005a7acd  cmp eax, ebx 
005a7acf  jne 0x5a7ae1 
005a7ad1  push 0x5e136c 
005a7ad6  push 0x40c8e8 
005a7adb  call dword ptr [0x5ea460] __vbaNew2
005a7ae1  mov edi, dword ptr [0x5e136c] 
005a7ae7  xor ecx, ecx 
005a7ae9  mov cx, word ptr [0x5e0088] 
005a7af0  push 0x40c93c 
005a7af5  mov dword ptr [ebp - 0x104], edi 
005a7afb  push ecx 
005a7afc  call dword ptr [0x5ea2b8] __vbaStrI2
005a7b02  mov edx, eax 
005a7b04  lea ecx, [ebp - 0x5c] 
005a7b07  call dword ptr [0x5ea4e8] __vbaStrMove
005a7b0d  push eax 
005a7b0e  call dword ptr [0x5ea318] __vbaStrCat
005a7b14  mov edx, eax 
005a7b16  lea ecx, [ebp - 0x60] 
005a7b19  call dword ptr [0x5ea4e8] __vbaStrMove
005a7b1f  push eax 
005a7b20  push 0x411608 
005a7b25  call dword ptr [0x5ea318] __vbaStrCat
005a7b2b  mov dword ptr [ebp - 0x84], eax 
005a7b31  lea edx, [ebp - 0x68] 
005a7b34  push edx 
005a7b35  lea eax, [ebp - 0x34] 
005a7b38  mov dword ptr [ebp - 0x8c], 8 
005a7b42  mov edi, dword ptr [edi] 
005a7b44  push eax 
005a7b45  call dword ptr [0x5ea450] __vbaI2Var
005a7b4b  mov edx, dword ptr [ebp - 0x8c] 
005a7b51  mov dword ptr [ebp - 0x184], edi 
005a7b57  mov edi, dword ptr [ebp - 0x104] 
005a7b5d  push eax 
005a7b5e  mov eax, dword ptr [ebp - 0x88] 
005a7b64  sub esp, 0x10 
005a7b67  mov ecx, esp 
005a7b69  mov dword ptr [ecx], edx 
005a7b6b  mov edx, dword ptr [ebp - 0x84] 
005a7b71  mov dword ptr [ecx + 4], eax 
005a7b74  mov eax, dword ptr [ebp - 0x80] 
005a7b77  mov dword ptr [ecx + 8], edx 
005a7b7a  mov dword ptr [ecx + 0xc], eax 
005a7b7d  mov ecx, dword ptr [ebp - 0x184] 
005a7b83  push edi 
005a7b84  call dword ptr [ecx + 0x34] 
005a7b87  cmp eax, ebx 
005a7b89  jge 0x5a7b9a 
005a7b8b  push 0x34 
005a7b8d  push 0x40c8d8 
005a7b92  push edi 
005a7b93  push eax 
005a7b94  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a7b9a  mov edx, dword ptr [esi] 
005a7b9c  push 0x40c928 
005a7ba1  push ebx 
005a7ba2  push 4 
005a7ba4  push esi 
005a7ba5  call dword ptr [edx + 0x314] 
005a7bab  mov edi, dword ptr [0x5ea358] 
005a7bb1  push eax 
005a7bb2  lea eax, [ebp - 0x6c] 
005a7bb5  push eax 
005a7bb6  call edi 
005a7bb8  push eax 
005a7bb9  lea ecx, [ebp - 0x9c] 
005a7bbf  push ecx 
005a7bc0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a7bc6  add esp, 0x10 
005a7bc9  push eax 
005a7bca  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a7bd0  push eax 
005a7bd1  lea edx, [ebp - 0x70] 
005a7bd4  push edx 
005a7bd5  call edi 
005a7bd7  mov edi, eax 
005a7bd9  mov eax, dword ptr [ebp - 0x68] 
005a7bdc  lea edx, [ebp - 0xec] 
005a7be2  lea ecx, [ebp - 0xbc] 
005a7be8  mov dword ptr [ebp - 0x68], ebx 
005a7beb  mov dword ptr [ebp - 0xc4], eax 
005a7bf1  mov dword ptr [ebp - 0xcc], 9 
005a7bfb  mov dword ptr [ebp - 0xe4], 0x411004 
005a7c05  mov dword ptr [ebp - 0xec], 8 
005a7c0f  call dword ptr [0x5ea4b4] __vbaVarDup
005a7c15  lea ecx, [ebp - 0x74] 
005a7c18  push ecx 
005a7c19  lea edx, [ebp - 0xcc] 
005a7c1f  push edx 
005a7c20  lea ecx, [ebp - 0xbc] 
005a7c26  push ecx 
005a7c27  mov eax, 2 
005a7c2c  lea edx, [ebp - 0xac] 
005a7c32  push edx 
005a7c33  mov dword ptr [ebp - 0xa4], eax 
005a7c39  mov dword ptr [ebp - 0xac], eax 
005a7c3f  mov eax, dword ptr [edi] 
005a7c41  push edi 
005a7c42  call dword ptr [eax + 0x2c] 
005a7c45  cmp eax, ebx 
005a7c47  jge 0x5a7c58 
005a7c49  push 0x2c 
005a7c4b  push 0x40c928 
005a7c50  push edi 
005a7c51  push eax 
005a7c52  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a7c58  mov eax, dword ptr [ebp - 0x74] 
005a7c5b  push eax 
005a7c5c  lea eax, [ebp - 0x58] 
005a7c5f  push eax 
005a7c60  mov dword ptr [ebp - 0x74], ebx 
005a7c63  call dword ptr [0x5ea478] __vbaVarSetObj
005a7c69  lea ecx, [ebp - 0x60] 
005a7c6c  push ecx 
005a7c6d  lea edx, [ebp - 0x5c] 
005a7c70  push edx 
005a7c71  push 2 
005a7c73  call dword ptr [0x5ea484] __vbaFreeStrList
005a7c79  add esp, 0xc 
005a7c7c  lea eax, [ebp - 0x70] 
005a7c7f  push eax 
005a7c80  lea ecx, [ebp - 0x6c] 
005a7c83  push ecx 
005a7c84  push 2 
005a7c86  call dword ptr [0x5ea300] __vbaFreeObjList
005a7c8c  add esp, 0xc 
005a7c8f  lea edx, [ebp - 0xcc] 
005a7c95  push edx 
005a7c96  lea eax, [ebp - 0xbc] 
005a7c9c  push eax 
005a7c9d  lea ecx, [ebp - 0xac] 
005a7ca3  push ecx 
005a7ca4  lea edx, [ebp - 0x9c] 
005a7caa  push edx 
005a7cab  lea eax, [ebp - 0x8c] 
005a7cb1  push eax 
005a7cb2  push 5 
005a7cb4  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a7cba  mov eax, dword ptr [0x5e136c] 
005a7cbf  add esp, 0x18 
005a7cc2  cmp eax, ebx 
005a7cc4  jne 0x5a7cd6 
005a7cc6  push 0x5e136c 
005a7ccb  push 0x40c8e8 
005a7cd0  call dword ptr [0x5ea460] __vbaNew2
005a7cd6  mov edi, dword ptr [0x5e136c] 
005a7cdc  xor ecx, ecx 
005a7cde  mov cx, word ptr [0x5e0088] 
005a7ce5  push 0x411640 
005a7cea  mov dword ptr [ebp - 0x104], edi 
005a7cf0  push ecx 
005a7cf1  call dword ptr [0x5ea2b8] __vbaStrI2
005a7cf7  mov edx, eax 
005a7cf9  lea ecx, [ebp - 0x5c] 
005a7cfc  call dword ptr [0x5ea4e8] __vbaStrMove
005a7d02  push eax 
005a7d03  call dword ptr [0x5ea318] __vbaStrCat
005a7d09  mov dword ptr [ebp - 0x84], eax 
005a7d0f  lea edx, [ebp - 0x68] 
005a7d12  push edx 
005a7d13  lea eax, [ebp - 0x34] 
005a7d16  mov dword ptr [ebp - 0x8c], 8 
005a7d20  mov edi, dword ptr [edi] 
005a7d22  push eax 
005a7d23  call dword ptr [0x5ea450] __vbaI2Var
005a7d29  mov edx, dword ptr [ebp - 0x8c] 
005a7d2f  mov dword ptr [ebp - 0x188], edi 
005a7d35  mov edi, dword ptr [ebp - 0x104] 
005a7d3b  push eax 
005a7d3c  mov eax, dword ptr [ebp - 0x88] 
005a7d42  sub esp, 0x10 
005a7d45  mov ecx, esp 
005a7d47  mov dword ptr [ecx], edx 
005a7d49  mov edx, dword ptr [ebp - 0x84] 
005a7d4f  mov dword ptr [ecx + 4], eax 
005a7d52  mov eax, dword ptr [ebp - 0x80] 
005a7d55  mov dword ptr [ecx + 8], edx 
005a7d58  mov dword ptr [ecx + 0xc], eax 
005a7d5b  mov ecx, dword ptr [ebp - 0x188] 
005a7d61  push edi 
005a7d62  call dword ptr [ecx + 0x34] 
005a7d65  cmp eax, ebx 
005a7d67  jge 0x5a7d78 
005a7d69  push 0x34 
005a7d6b  push 0x40c8d8 
005a7d70  push edi 
005a7d71  push eax 
005a7d72  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a7d78  mov edx, dword ptr [esi] 
005a7d7a  push 0x40c928 
005a7d7f  push ebx 
005a7d80  push 4 
005a7d82  push esi 
005a7d83  call dword ptr [edx + 0x314] 
005a7d89  mov edi, dword ptr [0x5ea358] 
005a7d8f  push eax 
005a7d90  lea eax, [ebp - 0x6c] 
005a7d93  push eax 
005a7d94  call edi 
005a7d96  push eax 
005a7d97  lea ecx, [ebp - 0x9c] 
005a7d9d  push ecx 
005a7d9e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a7da4  add esp, 0x10 
005a7da7  push eax 
005a7da8  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a7dae  push eax 
005a7daf  lea edx, [ebp - 0x70] 
005a7db2  push edx 
005a7db3  call edi 
005a7db5  mov edi, eax 
005a7db7  mov eax, dword ptr [ebp - 0x68] 
005a7dba  lea edx, [ebp - 0xec] 
005a7dc0  lea ecx, [ebp - 0xbc] 
005a7dc6  mov dword ptr [ebp - 0x68], ebx 
005a7dc9  mov dword ptr [ebp - 0xc4], eax 
005a7dcf  mov dword ptr [ebp - 0xcc], 9 
005a7dd9  mov dword ptr [ebp - 0xe4], 0x411628 
005a7de3  mov dword ptr [ebp - 0xec], 8 
005a7ded  call dword ptr [0x5ea4b4] __vbaVarDup
005a7df3  lea ecx, [ebp - 0x74] 
005a7df6  push ecx 
005a7df7  lea edx, [ebp - 0xcc] 
005a7dfd  push edx 
005a7dfe  lea ecx, [ebp - 0xbc] 
005a7e04  push ecx 
005a7e05  lea edx, [ebp - 0xac] 
005a7e0b  push edx 
005a7e0c  mov dword ptr [ebp - 0xa4], 3 
005a7e16  mov dword ptr [ebp - 0xac], 2 
005a7e20  mov eax, dword ptr [edi] 
005a7e22  push edi 
005a7e23  call dword ptr [eax + 0x2c] 
005a7e26  cmp eax, ebx 
005a7e28  jge 0x5a7e39 
005a7e2a  push 0x2c 
005a7e2c  push 0x40c928 
005a7e31  push edi 
005a7e32  push eax 
005a7e33  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a7e39  mov eax, dword ptr [ebp - 0x74] 
005a7e3c  push eax 
005a7e3d  lea eax, [ebp - 0x58] 
005a7e40  push eax 
005a7e41  mov dword ptr [ebp - 0x74], ebx 
005a7e44  call dword ptr [0x5ea478] __vbaVarSetObj
005a7e4a  lea ecx, [ebp - 0x5c] 
005a7e4d  call dword ptr [0x5ea510] __vbaFreeStr
005a7e53  lea ecx, [ebp - 0x70] 
005a7e56  push ecx 
005a7e57  lea edx, [ebp - 0x6c] 
005a7e5a  push edx 
005a7e5b  push 2 
005a7e5d  call dword ptr [0x5ea300] __vbaFreeObjList
005a7e63  add esp, 0xc 
005a7e66  lea eax, [ebp - 0xcc] 
005a7e6c  push eax 
005a7e6d  lea ecx, [ebp - 0xbc] 
005a7e73  push ecx 
005a7e74  lea edx, [ebp - 0xac] 
005a7e7a  push edx 
005a7e7b  lea eax, [ebp - 0x9c] 
005a7e81  push eax 
005a7e82  lea ecx, [ebp - 0x8c] 
005a7e88  push ecx 
005a7e89  push 5 
005a7e8b  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a7e91  mov eax, dword ptr [0x5e136c] 
005a7e96  add esp, 0x18 
005a7e99  cmp eax, ebx 
005a7e9b  jne 0x5a7ead 
005a7e9d  push 0x5e136c 
005a7ea2  push 0x40c8e8 
005a7ea7  call dword ptr [0x5ea460] __vbaNew2
005a7ead  mov edi, dword ptr [0x5e136c] 
005a7eb3  xor edx, edx 
005a7eb5  mov dx, word ptr [0x5e0088] 
005a7ebc  push 0x411680 
005a7ec1  mov dword ptr [ebp - 0x104], edi 
005a7ec7  push edx 
005a7ec8  call dword ptr [0x5ea2b8] __vbaStrI2
005a7ece  mov edx, eax 
005a7ed0  lea ecx, [ebp - 0x5c] 
005a7ed3  call dword ptr [0x5ea4e8] __vbaStrMove
005a7ed9  push eax 
005a7eda  call dword ptr [0x5ea318] __vbaStrCat
005a7ee0  mov dword ptr [ebp - 0x84], eax 
005a7ee6  lea eax, [ebp - 0x68] 
005a7ee9  push eax 
005a7eea  lea ecx, [ebp - 0x34] 
005a7eed  mov dword ptr [ebp - 0x8c], 8 
005a7ef7  mov edi, dword ptr [edi] 
005a7ef9  push ecx 
005a7efa  call dword ptr [0x5ea450] __vbaI2Var
005a7f00  mov ecx, dword ptr [ebp - 0x88] 
005a7f06  mov dword ptr [ebp - 0x18c], edi 
005a7f0c  mov edi, dword ptr [ebp - 0x104] 
005a7f12  push eax 
005a7f13  mov eax, dword ptr [ebp - 0x8c] 
005a7f19  sub esp, 0x10 
005a7f1c  mov edx, esp 
005a7f1e  mov dword ptr [edx], eax 
005a7f20  mov eax, dword ptr [ebp - 0x84] 
005a7f26  mov dword ptr [edx + 4], ecx 
005a7f29  mov ecx, dword ptr [ebp - 0x80] 
005a7f2c  mov dword ptr [edx + 8], eax 
005a7f2f  mov dword ptr [edx + 0xc], ecx 
005a7f32  mov edx, dword ptr [ebp - 0x18c] 
005a7f38  push edi 
005a7f39  call dword ptr [edx + 0x34] 
005a7f3c  cmp eax, ebx 
005a7f3e  jge 0x5a7f4f 
005a7f40  push 0x34 
005a7f42  push 0x40c8d8 
005a7f47  push edi 
005a7f48  push eax 
005a7f49  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a7f4f  mov eax, dword ptr [esi] 
005a7f51  push 0x40c928 
005a7f56  push ebx 
005a7f57  push 4 
005a7f59  push esi 
005a7f5a  call dword ptr [eax + 0x314] 
005a7f60  mov edi, dword ptr [0x5ea358] 
005a7f66  push eax 
005a7f67  lea ecx, [ebp - 0x6c] 
005a7f6a  push ecx 
005a7f6b  call edi 
005a7f6d  push eax 
005a7f6e  lea edx, [ebp - 0x9c] 
005a7f74  push edx 
005a7f75  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a7f7b  add esp, 0x10 
005a7f7e  push eax 
005a7f7f  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a7f85  push eax 
005a7f86  lea eax, [ebp - 0x70] 
005a7f89  push eax 
005a7f8a  call edi 
005a7f8c  mov dword ptr [ebp - 0x10c], eax 
005a7f92  mov eax, dword ptr [ebp - 0x68] 
005a7f95  lea edx, [ebp - 0xec] 
005a7f9b  lea ecx, [ebp - 0xbc] 
005a7fa1  mov dword ptr [ebp - 0x68], ebx 
005a7fa4  mov dword ptr [ebp - 0xc4], eax 
005a7faa  mov dword ptr [ebp - 0xcc], 9 
005a7fb4  mov dword ptr [ebp - 0xe4], 0x411668 
005a7fbe  mov dword ptr [ebp - 0xec], 8 
005a7fc8  call dword ptr [0x5ea4b4] __vbaVarDup
005a7fce  mov eax, dword ptr [ebp - 0x10c] 
005a7fd4  lea edx, [ebp - 0x74] 
005a7fd7  push edx 
005a7fd8  lea edx, [ebp - 0xcc] 
005a7fde  push edx 
005a7fdf  lea edx, [ebp - 0xbc] 
005a7fe5  push edx 
005a7fe6  lea edx, [ebp - 0xac] 
005a7fec  push edx 
005a7fed  mov dword ptr [ebp - 0xa4], 4 
005a7ff7  mov dword ptr [ebp - 0xac], 2 
005a8001  mov ecx, dword ptr [eax] 
005a8003  push eax 
005a8004  call dword ptr [ecx + 0x2c] 
005a8007  cmp eax, ebx 
005a8009  jge 0x5a8020 
005a800b  mov ecx, dword ptr [ebp - 0x10c] 
005a8011  push 0x2c 
005a8013  push 0x40c928 
005a8018  push ecx 
005a8019  push eax 
005a801a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a8020  mov eax, dword ptr [ebp - 0x74] 
005a8023  push eax 
005a8024  lea edx, [ebp - 0x58] 
005a8027  push edx 
005a8028  mov dword ptr [ebp - 0x74], ebx 
005a802b  call dword ptr [0x5ea478] __vbaVarSetObj
005a8031  lea ecx, [ebp - 0x5c] 
005a8034  call dword ptr [0x5ea510] __vbaFreeStr
005a803a  lea eax, [ebp - 0x70] 
005a803d  push eax 
005a803e  lea ecx, [ebp - 0x6c] 
005a8041  push ecx 
005a8042  push 2 
005a8044  call dword ptr [0x5ea300] __vbaFreeObjList
005a804a  add esp, 0xc 
005a804d  lea edx, [ebp - 0xcc] 
005a8053  push edx 
005a8054  lea eax, [ebp - 0xbc] 
005a805a  push eax 
005a805b  lea ecx, [ebp - 0xac] 
005a8061  push ecx 
005a8062  lea edx, [ebp - 0x9c] 
005a8068  push edx 
005a8069  lea eax, [ebp - 0x8c] 
005a806f  push eax 
005a8070  push 5 
005a8072  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a8078  add esp, 0x18 
005a807b  mov ecx, 1 
005a8080  mov dword ptr [ebp - 0xd4], ecx 
005a8086  mov dword ptr [ebp - 0xf4], ecx 
005a808c  mov eax, 2 
005a8091  lea ecx, [ebp - 0xdc] 
005a8097  push ecx 
005a8098  mov dword ptr [ebp - 0xdc], eax 
005a809e  mov dword ptr [ebp - 0xec], eax 
005a80a4  mov dword ptr [ebp - 0xfc], eax 
005a80aa  lea edx, [ebp - 0xec] 
005a80b0  push edx 
005a80b1  lea eax, [ebp - 0xfc] 
005a80b7  push eax 
005a80b8  lea ecx, [ebp - 0x138] 
005a80be  push ecx 
005a80bf  lea edx, [ebp - 0x128] 
005a80c5  push edx 
005a80c6  lea eax, [ebp - 0x44] 
005a80c9  push eax 
005a80ca  mov dword ptr [ebp - 0xe4], 0x1c 
005a80d4  call dword ptr [0x5ea340] __vbaVarForInit
005a80da  cmp eax, ebx 
005a80dc  je 0x5a82c5 
005a80e2  cmp dword ptr [0x5e136c], ebx 
005a80e8  jne 0x5a80fa 
005a80ea  push 0x5e136c 
005a80ef  push 0x40c8e8 
005a80f4  call dword ptr [0x5ea460] __vbaNew2
005a80fa  mov edi, dword ptr [0x5e136c] 
005a8100  push 0x4116a8 
005a8105  push 0x4116b8 
005a810a  call dword ptr [0x5ea318] __vbaStrCat
005a8110  mov ebx, dword ptr [0x5ea4e8] 
005a8116  mov edx, eax 
005a8118  lea ecx, [ebp - 0x5c] 
005a811b  call ebx 
005a811d  push eax 
005a811e  push 0x40c924 
005a8123  call dword ptr [0x5ea318] __vbaStrCat
005a8129  mov edx, eax 
005a812b  lea ecx, [ebp - 0x60] 
005a812e  call ebx 
005a8130  push eax 
005a8131  lea ecx, [ebp - 0x44] 
005a8134  push ecx 
005a8135  call dword ptr [0x5ea308] __vbaStrErrVarCopy
005a813b  mov edx, eax 
005a813d  lea ecx, [ebp - 0x64] 
005a8140  call ebx 
005a8142  push eax 
005a8143  call dword ptr [0x5ea318] __vbaStrCat
005a8149  mov dword ptr [ebp - 0x84], eax 
005a814f  lea edx, [ebp - 0x68] 
005a8152  push edx 
005a8153  lea eax, [ebp - 0x34] 
005a8156  mov dword ptr [ebp - 0x8c], 8 
005a8160  mov ebx, dword ptr [edi] 
005a8162  push eax 
005a8163  call dword ptr [0x5ea450] __vbaI2Var
005a8169  mov edx, dword ptr [ebp - 0x8c] 
005a816f  push eax 
005a8170  mov eax, dword ptr [ebp - 0x88] 
005a8176  sub esp, 0x10 
005a8179  mov ecx, esp 
005a817b  mov dword ptr [ecx], edx 
005a817d  mov edx, dword ptr [ebp - 0x84] 
005a8183  mov dword ptr [ecx + 4], eax 
005a8186  mov eax, dword ptr [ebp - 0x80] 
005a8189  mov dword ptr [ecx + 8], edx 
005a818c  push edi 
005a818d  mov dword ptr [ecx + 0xc], eax 
005a8190  call dword ptr [ebx + 0x34] 
005a8193  xor ebx, ebx 
005a8195  cmp eax, ebx 
005a8197  jge 0x5a81a8 
005a8199  push 0x34 
005a819b  push 0x40c8d8 
005a81a0  push edi 
005a81a1  push eax 
005a81a2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a81a8  mov ecx, dword ptr [esi] 
005a81aa  push 0x40c928 
005a81af  push ebx 
005a81b0  push 4 
005a81b2  push esi 
005a81b3  call dword ptr [ecx + 0x310] 
005a81b9  mov edi, dword ptr [0x5ea358] 
005a81bf  push eax 
005a81c0  lea edx, [ebp - 0x6c] 
005a81c3  push edx 
005a81c4  call edi 
005a81c6  push eax 
005a81c7  lea eax, [ebp - 0x9c] 
005a81cd  push eax 
005a81ce  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a81d4  add esp, 0x10 
005a81d7  push eax 
005a81d8  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a81de  push eax 
005a81df  lea ecx, [ebp - 0x70] 
005a81e2  push ecx 
005a81e3  call edi 
005a81e5  mov edi, eax 
005a81e7  mov eax, dword ptr [ebp - 0x68] 
005a81ea  mov dword ptr [ebp - 0xb4], eax 
005a81f0  lea eax, [ebp - 0x74] 
005a81f3  push eax 
005a81f4  lea ecx, [ebp - 0xbc] 
005a81fa  push ecx 
005a81fb  lea eax, [ebp - 0xac] 
005a8201  push eax 
005a8202  lea ecx, [ebp - 0x44] 
005a8205  push ecx 
005a8206  mov dword ptr [ebp - 0x68], ebx 
005a8209  mov dword ptr [ebp - 0xbc], 9 
005a8213  mov dword ptr [ebp - 0xa4], 0x80020004 
005a821d  mov dword ptr [ebp - 0xac], 0xa 
005a8227  mov edx, dword ptr [edi] 
005a8229  push edi 
005a822a  call dword ptr [edx + 0x2c] 
005a822d  cmp eax, ebx 
005a822f  jge 0x5a8240 
005a8231  push 0x2c 
005a8233  push 0x40c928 
005a8238  push edi 
005a8239  push eax 
005a823a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a8240  mov eax, dword ptr [ebp - 0x74] 
005a8243  push eax 
005a8244  lea edx, [ebp - 0x58] 
005a8247  push edx 
005a8248  mov dword ptr [ebp - 0x74], ebx 
005a824b  call dword ptr [0x5ea478] __vbaVarSetObj
005a8251  lea eax, [ebp - 0x64] 
005a8254  push eax 
005a8255  lea ecx, [ebp - 0x60] 
005a8258  push ecx 
005a8259  lea edx, [ebp - 0x5c] 
005a825c  push edx 
005a825d  push 3 
005a825f  call dword ptr [0x5ea484] __vbaFreeStrList
005a8265  add esp, 0x10 
005a8268  lea eax, [ebp - 0x70] 
005a826b  push eax 
005a826c  lea ecx, [ebp - 0x6c] 
005a826f  push ecx 
005a8270  push 2 
005a8272  call dword ptr [0x5ea300] __vbaFreeObjList
005a8278  add esp, 0xc 
005a827b  lea edx, [ebp - 0xbc] 
005a8281  push edx 
005a8282  lea eax, [ebp - 0xac] 
005a8288  push eax 
005a8289  lea ecx, [ebp - 0x9c] 
005a828f  push ecx 
005a8290  lea edx, [ebp - 0x8c] 
005a8296  push edx 
005a8297  push 4 
005a8299  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a829f  add esp, 0x14 
005a82a2  lea eax, [ebp - 0x138] 
005a82a8  push eax 
005a82a9  lea ecx, [ebp - 0x128] 
005a82af  push ecx 
005a82b0  lea edx, [ebp - 0x44] 
005a82b3  push edx 
005a82b4  call dword ptr [0x5ea508] __vbaVarForNext
005a82ba  mov edi, dword ptr [0x5ea358] 
005a82c0  jmp 0x5a80da 
005a82c5  mov eax, dword ptr [esi] 
005a82c7  push esi 
005a82c8  call dword ptr [eax + 0x30c] 
005a82ce  push eax 
005a82cf  lea ecx, [ebp - 0x68] 
005a82d2  push ecx 
005a82d3  call edi 
005a82d5  mov edx, dword ptr [eax] 
005a82d7  push -1 
005a82d9  push eax 
005a82da  mov dword ptr [ebp - 0x104], eax 
005a82e0  call dword ptr [edx + 0x9c] 
005a82e6  cmp eax, ebx 
005a82e8  jge 0x5a8302 
005a82ea  mov ecx, dword ptr [ebp - 0x104] 
005a82f0  push 0x9c 
005a82f5  push 0x40c980 
005a82fa  push ecx 
005a82fb  push eax 
005a82fc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a8302  lea ecx, [ebp - 0x68] 
005a8305  call dword ptr [0x5ea514] __vbaFreeObj
005a830b  mov eax, dword ptr [0x5e0088] 
005a8310  cmp ax, 0x400 
005a8314  jl 0x5a8642 
005a831a  lea edx, [ebp - 0x100] 
005a8320  push edx 
005a8321  sub esp, 0x10 
005a8324  mov edi, dword ptr [esi] 
005a8326  mov edx, esp 
005a8328  mov ecx, 3 
005a832d  mov dword ptr [edx], ecx 
005a832f  mov dword ptr [ebp - 0xe4], ecx 
005a8335  mov dword ptr [ebp - 0xec], ecx 
005a833b  mov dword ptr [ebp - 0xfc], ecx 
005a8341  mov ecx, dword ptr [ebp - 0xf8] 
005a8347  mov dword ptr [edx + 4], ecx 
005a834a  mov eax, 1 
005a834f  mov dword ptr [edx + 8], eax 
005a8352  mov dword ptr [ebp - 0xf4], eax 
005a8358  mov eax, dword ptr [ebp - 0xf0] 
005a835e  mov dword ptr [edx + 0xc], eax 
005a8361  mov edx, dword ptr [ebp - 0xec] 
005a8367  mov eax, dword ptr [ebp - 0xe8] 
005a836d  sub esp, 0x10 
005a8370  mov ecx, esp 
005a8372  mov dword ptr [ecx], edx 
005a8374  mov edx, dword ptr [ebp - 0xe4] 
005a837a  mov dword ptr [ecx + 4], eax 
005a837d  mov eax, dword ptr [ebp - 0xe0] 
005a8383  mov dword ptr [ecx + 8], edx 
005a8386  mov dword ptr [ecx + 0xc], eax 
005a8389  lea ecx, [ebp - 0xdc] 
005a838f  push ecx 
005a8390  push 0x5e01a0 
005a8395  lea edx, [ebp - 0x8c] 
005a839b  push edx 
005a839c  mov dword ptr [ebp - 0xd4], ebx 
005a83a2  mov dword ptr [ebp - 0xdc], 2 
005a83ac  call dword ptr [0x5ea4b0] __vbaVarAdd
005a83b2  push eax 
005a83b3  call dword ptr [0x5ea3e0] __vbaR4Var
005a83b9  push ecx 
005a83ba  fstp dword ptr [esp] 
005a83bd  push esi 
005a83be  call dword ptr [edi + 0x2dc] 
005a83c4  cmp eax, ebx 
005a83c6  jge 0x5a83da 
005a83c8  push 0x2dc 
005a83cd  push 0x40d840 
005a83d2  push esi 
005a83d3  push eax 
005a83d4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a83da  fld dword ptr [ebp - 0x100] 
005a83e0  mov edi, dword ptr [0x5ea4c0] 
005a83e6  call edi 
005a83e8  lea ecx, [ebp - 0x8c] 
005a83ee  mov dword ptr [ebp - 0x24], eax 
005a83f1  call dword ptr [0x5ea2d8] __vbaFreeVar
005a83f7  fild dword ptr [0x5e01b0] 
005a83fd  lea edx, [ebp - 0x100] 
005a8403  push edx 
005a8404  sub esp, 0x10 
005a8407  fstp dword ptr [ebp - 0x190] 
005a840d  mov eax, 3 
005a8412  mov dword ptr [ebp - 0xec], eax 
005a8418  mov dword ptr [ebp - 0xd4], eax 
005a841e  mov dword ptr [ebp - 0xdc], eax 
005a8424  mov ecx, dword ptr [esi] 
005a8426  mov edx, esp 
005a8428  mov dword ptr [edx], eax 
005a842a  mov eax, dword ptr [ebp - 0xe8] 
005a8430  mov dword ptr [edx + 4], eax 
005a8433  mov dword ptr [ebp - 0xe4], 1 
005a843d  mov eax, dword ptr [ebp - 0xe4] 
005a8443  mov dword ptr [edx + 8], eax 
005a8446  mov eax, dword ptr [ebp - 0xe0] 
005a844c  mov dword ptr [edx + 0xc], eax 
005a844f  mov eax, dword ptr [ebp - 0xdc] 
005a8455  sub esp, 0x10 
005a8458  mov edx, esp 
005a845a  mov dword ptr [edx], eax 
005a845c  mov eax, dword ptr [ebp - 0xd8] 
005a8462  mov dword ptr [edx + 4], eax 
005a8465  mov eax, dword ptr [ebp - 0xd4] 
005a846b  mov dword ptr [edx + 8], eax 
005a846e  mov eax, dword ptr [ebp - 0xd0] 
005a8474  mov dword ptr [edx + 0xc], eax 
005a8477  mov edx, dword ptr [ebp - 0x190] 
005a847d  push edx 
005a847e  push esi 
005a847f  call dword ptr [ecx + 0x2e0] 
005a8485  cmp eax, ebx 
005a8487  jge 0x5a849b 
005a8489  push 0x2e0 
005a848e  push 0x40d840 
005a8493  push esi 
005a8494  push eax 
005a8495  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a849b  fld dword ptr [ebp - 0x100] 
005a84a1  fnstsw ax 
005a84a3  test al, 0xd 
005a84a5  jne 0x5a8d2d 
005a84ab  call edi 
005a84ad  mov ecx, dword ptr [esi] 
005a84af  lea edx, [ebp - 0x100] 
005a84b5  push edx 
005a84b6  sub esp, 0x10 
005a84b9  mov edx, esp 
005a84bb  mov dword ptr [ebp - 0x1c], eax 
005a84be  mov eax, 3 
005a84c3  mov dword ptr [edx], eax 
005a84c5  mov dword ptr [ebp - 0xec], eax 
005a84cb  mov dword ptr [ebp - 0xd4], eax 
005a84d1  mov dword ptr [ebp - 0xdc], eax 
005a84d7  mov eax, dword ptr [ebp - 0xe8] 
005a84dd  mov dword ptr [edx + 4], eax 
005a84e0  mov dword ptr [ebp - 0xe4], 1 
005a84ea  mov eax, dword ptr [ebp - 0xe4] 
005a84f0  mov dword ptr [edx + 8], eax 
005a84f3  mov eax, dword ptr [ebp - 0xe0] 
005a84f9  mov dword ptr [edx + 0xc], eax 
005a84fc  mov eax, dword ptr [ebp - 0xdc] 
005a8502  sub esp, 0x10 
005a8505  mov edx, esp 
005a8507  mov dword ptr [edx], eax 
005a8509  mov eax, dword ptr [ebp - 0xd8] 
005a850f  mov dword ptr [edx + 4], eax 
005a8512  mov eax, dword ptr [ebp - 0xd4] 
005a8518  mov dword ptr [edx + 8], eax 
005a851b  mov eax, dword ptr [ebp - 0xd0] 
005a8521  push 0x43af0000 
005a8526  push esi 
005a8527  mov dword ptr [edx + 0xc], eax 
005a852a  call dword ptr [ecx + 0x2dc] 
005a8530  cmp eax, ebx 
005a8532  jge 0x5a8546 
005a8534  push 0x2dc 
005a8539  push 0x40d840 
005a853e  push esi 
005a853f  push eax 
005a8540  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a8546  fld dword ptr [ebp - 0x100] 
005a854c  call edi 
005a854e  mov ecx, dword ptr [esi] 
005a8550  lea edx, [ebp - 0x100] 
005a8556  push edx 
005a8557  sub esp, 0x10 
005a855a  mov edx, esp 
005a855c  mov dword ptr [ebp - 0x48], eax 
005a855f  mov eax, 3 
005a8564  mov dword ptr [edx], eax 
005a8566  mov dword ptr [ebp - 0xec], eax 
005a856c  mov dword ptr [ebp - 0xd4], eax 
005a8572  mov dword ptr [ebp - 0xdc], eax 
005a8578  mov eax, dword ptr [ebp - 0xe8] 
005a857e  mov dword ptr [edx + 4], eax 
005a8581  mov dword ptr [ebp - 0xe4], 1 
005a858b  mov eax, dword ptr [ebp - 0xe4] 
005a8591  mov dword ptr [edx + 8], eax 
005a8594  mov eax, dword ptr [ebp - 0xe0] 
005a859a  mov dword ptr [edx + 0xc], eax 
005a859d  mov eax, dword ptr [ebp - 0xdc] 
005a85a3  sub esp, 0x10 
005a85a6  mov edx, esp 
005a85a8  mov dword ptr [edx], eax 
005a85aa  mov eax, dword ptr [ebp - 0xd8] 
005a85b0  mov dword ptr [edx + 4], eax 
005a85b3  mov eax, dword ptr [ebp - 0xd4] 
005a85b9  mov dword ptr [edx + 8], eax 
005a85bc  mov eax, dword ptr [ebp - 0xd0] 
005a85c2  push 0x43340000 
005a85c7  push esi 
005a85c8  mov dword ptr [edx + 0xc], eax 
005a85cb  call dword ptr [ecx + 0x2e0] 
005a85d1  cmp eax, ebx 
005a85d3  jge 0x5a85e7 
005a85d5  push 0x2e0 
005a85da  push 0x40d840 
005a85df  push esi 
005a85e0  push eax 
005a85e1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a85e7  fld dword ptr [ebp - 0x100] 
005a85ed  call edi 
005a85ef  mov ecx, dword ptr [esi] 
005a85f1  push esi 
005a85f2  mov dword ptr [ebp - 0x20], eax 
005a85f5  call dword ptr [ecx + 0x30c] 
005a85fb  mov edi, dword ptr [0x5ea358] 
005a8601  push eax 
005a8602  lea edx, [ebp - 0x68] 
005a8605  push edx 
005a8606  call edi 
005a8608  mov ecx, dword ptr [eax] 
005a860a  push ebx 
005a860b  push eax 
005a860c  mov dword ptr [ebp - 0x104], eax 
005a8612  call dword ptr [ecx + 0x9c] 
005a8618  cmp eax, ebx 
005a861a  jge 0x5a8634 
005a861c  mov edx, dword ptr [ebp - 0x104] 
005a8622  push 0x9c 
005a8627  push 0x40c980 
005a862c  push edx 
005a862d  push eax 
005a862e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a8634  lea ecx, [ebp - 0x68] 
005a8637  call dword ptr [0x5ea514] __vbaFreeObj
005a863d  jmp 0x5a892a 
005a8642  cmp ax, 0x320 
005a8646  jne 0x5a892a 
005a864c  lea edx, [ebp - 0x100] 
005a8652  push edx 
005a8653  sub esp, 0x10 
005a8656  mov edi, dword ptr [esi] 
005a8658  mov edx, esp 
005a865a  mov ecx, 3 
005a865f  mov dword ptr [edx], ecx 
005a8661  mov dword ptr [ebp - 0xe4], ecx 
005a8667  mov dword ptr [ebp - 0xec], ecx 
005a866d  mov dword ptr [ebp - 0xfc], ecx 
005a8673  mov ecx, dword ptr [ebp - 0xf8] 
005a8679  mov dword ptr [edx + 4], ecx 
005a867c  mov eax, 1 
005a8681  mov dword ptr [edx + 8], eax 
005a8684  mov dword ptr [ebp - 0xf4], eax 
005a868a  mov eax, dword ptr [ebp - 0xf0] 
005a8690  mov dword ptr [edx + 0xc], eax 
005a8693  mov edx, dword ptr [ebp - 0xec] 
005a8699  mov eax, dword ptr [ebp - 0xe8] 
005a869f  sub esp, 0x10 
005a86a2  mov ecx, esp 
005a86a4  mov dword ptr [ecx], edx 
005a86a6  mov edx, dword ptr [ebp - 0xe4] 
005a86ac  mov dword ptr [ecx + 4], eax 
005a86af  mov eax, dword ptr [ebp - 0xe0] 
005a86b5  mov dword ptr [ecx + 8], edx 
005a86b8  mov dword ptr [ecx + 0xc], eax 
005a86bb  lea ecx, [ebp - 0xdc] 
005a86c1  push ecx 
005a86c2  push 0x5e01a0 
005a86c7  lea edx, [ebp - 0x8c] 
005a86cd  push edx 
005a86ce  mov dword ptr [ebp - 0xd4], ebx 
005a86d4  mov dword ptr [ebp - 0xdc], 2 
005a86de  call dword ptr [0x5ea4b0] __vbaVarAdd
005a86e4  push eax 
005a86e5  call dword ptr [0x5ea3e0] __vbaR4Var
005a86eb  push ecx 
005a86ec  fstp dword ptr [esp] 
005a86ef  push esi 
005a86f0  call dword ptr [edi + 0x2dc] 
005a86f6  cmp eax, ebx 
005a86f8  jge 0x5a870c 
005a86fa  push 0x2dc 
005a86ff  push 0x40d840 
005a8704  push esi 
005a8705  push eax 
005a8706  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a870c  fld dword ptr [ebp - 0x100] 
005a8712  mov edi, dword ptr [0x5ea4c0] 
005a8718  call edi 
005a871a  lea ecx, [ebp - 0x8c] 
005a8720  mov dword ptr [ebp - 0x24], eax 
005a8723  call dword ptr [0x5ea2d8] __vbaFreeVar
005a8729  fild dword ptr [0x5e01b0] 
005a872f  lea edx, [ebp - 0x100] 
005a8735  push edx 
005a8736  sub esp, 0x10 
005a8739  fstp dword ptr [ebp - 0x194] 
005a873f  mov eax, 3 
005a8744  mov dword ptr [ebp - 0xec], eax 
005a874a  mov dword ptr [ebp - 0xd4], eax 
005a8750  mov dword ptr [ebp - 0xdc], eax 
005a8756  mov ecx, dword ptr [esi] 
005a8758  mov edx, esp 
005a875a  mov dword ptr [edx], eax 
005a875c  mov eax, dword ptr [ebp - 0xe8] 
005a8762  mov dword ptr [edx + 4], eax 
005a8765  mov dword ptr [ebp - 0xe4], 1 
005a876f  mov eax, dword ptr [ebp - 0xe4] 
005a8775  mov dword ptr [edx + 8], eax 
005a8778  mov eax, dword ptr [ebp - 0xe0] 
005a877e  mov dword ptr [edx + 0xc], eax 
005a8781  mov eax, dword ptr [ebp - 0xdc] 
005a8787  sub esp, 0x10 
005a878a  mov edx, esp 
005a878c  mov dword ptr [edx], eax 
005a878e  mov eax, dword ptr [ebp - 0xd8] 
005a8794  mov dword ptr [edx + 4], eax 
005a8797  mov eax, dword ptr [ebp - 0xd4] 
005a879d  mov dword ptr [edx + 8], eax 
005a87a0  mov eax, dword ptr [ebp - 0xd0] 
005a87a6  mov dword ptr [edx + 0xc], eax 
005a87a9  mov edx, dword ptr [ebp - 0x194] 
005a87af  push edx 
005a87b0  push esi 
005a87b1  call dword ptr [ecx + 0x2e0] 
005a87b7  cmp eax, ebx 
005a87b9  jge 0x5a87cd 
005a87bb  push 0x2e0 
005a87c0  push 0x40d840 
005a87c5  push esi 
005a87c6  push eax 
005a87c7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a87cd  fld dword ptr [ebp - 0x100] 
005a87d3  fnstsw ax 
005a87d5  test al, 0xd 
005a87d7  jne 0x5a8d2d 
005a87dd  call edi 
005a87df  mov ecx, dword ptr [esi] 
005a87e1  lea edx, [ebp - 0x100] 
005a87e7  push edx 
005a87e8  sub esp, 0x10 
005a87eb  mov edx, esp 
005a87ed  mov dword ptr [ebp - 0x1c], eax 
005a87f0  mov eax, 3 
005a87f5  mov dword ptr [edx], eax 
005a87f7  mov dword ptr [ebp - 0xec], eax 
005a87fd  mov dword ptr [ebp - 0xd4], eax 
005a8803  mov dword ptr [ebp - 0xdc], eax 
005a8809  mov eax, dword ptr [ebp - 0xe8] 
005a880f  mov dword ptr [edx + 4], eax 
005a8812  mov dword ptr [ebp - 0xe4], 1 
005a881c  mov eax, dword ptr [ebp - 0xe4] 
005a8822  mov dword ptr [edx + 8], eax 
005a8825  mov eax, dword ptr [ebp - 0xe0] 
005a882b  mov dword ptr [edx + 0xc], eax 
005a882e  mov eax, dword ptr [ebp - 0xdc] 
005a8834  sub esp, 0x10 
005a8837  mov edx, esp 
005a8839  mov dword ptr [edx], eax 
005a883b  mov eax, dword ptr [ebp - 0xd8] 
005a8841  mov dword ptr [edx + 4], eax 
005a8844  mov eax, dword ptr [ebp - 0xd4] 
005a884a  mov dword ptr [edx + 8], eax 
005a884d  mov eax, dword ptr [ebp - 0xd0] 
005a8853  push 0x43888000 
005a8858  push esi 
005a8859  mov dword ptr [edx + 0xc], eax 
005a885c  call dword ptr [ecx + 0x2dc] 
005a8862  cmp eax, ebx 
005a8864  jge 0x5a8878 
005a8866  push 0x2dc 
005a886b  push 0x40d840 
005a8870  push esi 
005a8871  push eax 
005a8872  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a8878  fld dword ptr [ebp - 0x100] 
005a887e  call edi 
005a8880  mov ecx, dword ptr [esi] 
005a8882  lea edx, [ebp - 0x100] 
005a8888  push edx 
005a8889  sub esp, 0x10 
005a888c  mov edx, esp 
005a888e  mov dword ptr [ebp - 0x48], eax 
005a8891  mov eax, 3 
005a8896  mov dword ptr [edx], eax 
005a8898  mov dword ptr [ebp - 0xec], eax 
005a889e  mov dword ptr [ebp - 0xd4], eax 
005a88a4  mov dword ptr [ebp - 0xdc], eax 
005a88aa  mov eax, dword ptr [ebp - 0xe8] 
005a88b0  mov dword ptr [edx + 4], eax 
005a88b3  mov dword ptr [ebp - 0xe4], 1 
005a88bd  mov eax, dword ptr [ebp - 0xe4] 
005a88c3  mov dword ptr [edx + 8], eax 
005a88c6  mov eax, dword ptr [ebp - 0xe0] 
005a88cc  mov dword ptr [edx + 0xc], eax 
005a88cf  mov eax, dword ptr [ebp - 0xdc] 
005a88d5  sub esp, 0x10 
005a88d8  mov edx, esp 
005a88da  mov dword ptr [edx], eax 
005a88dc  mov eax, dword ptr [ebp - 0xd8] 
005a88e2  mov dword ptr [edx + 4], eax 
005a88e5  mov eax, dword ptr [ebp - 0xd4] 
005a88eb  mov dword ptr [edx + 8], eax 
005a88ee  mov eax, dword ptr [ebp - 0xd0] 
005a88f4  push 0x430c0000 
005a88f9  push esi 
005a88fa  mov dword ptr [edx + 0xc], eax 
005a88fd  call dword ptr [ecx + 0x2e0] 
005a8903  cmp eax, ebx 
005a8905  jge 0x5a8919 
005a8907  push 0x2e0 
005a890c  push 0x40d840 
005a8911  push esi 
005a8912  push eax 
005a8913  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a8919  fld dword ptr [ebp - 0x100] 
005a891f  call edi 
005a8921  mov edi, dword ptr [0x5ea358] 
005a8927  mov dword ptr [ebp - 0x20], eax 
005a892a  mov cx, word ptr [ebp - 0x20] 
005a892e  mov word ptr [ebp - 0xf4], cx 
005a8935  mov cx, word ptr [ebp - 0x1c] 
005a8939  mov dx, word ptr [ebp - 0x48] 
005a893d  mov word ptr [ebp - 0xd4], cx 
005a8944  sub esp, 0x10 
005a8947  mov ecx, esp 
005a8949  mov eax, 2 
005a894e  mov dword ptr [ecx], eax 
005a8950  mov dword ptr [ebp - 0xfc], eax 
005a8956  mov dword ptr [ebp - 0xec], eax 
005a895c  mov dword ptr [ebp - 0xdc], eax 
005a8962  mov eax, dword ptr [ebp - 0xf8] 
005a8968  mov dword ptr [ecx + 4], eax 
005a896b  mov eax, dword ptr [ebp - 0xf4] 
005a8971  mov dword ptr [ecx + 8], eax 
005a8974  mov eax, dword ptr [ebp - 0xf0] 
005a897a  mov dword ptr [ecx + 0xc], eax 
005a897d  mov eax, dword ptr [ebp - 0xec] 
005a8983  sub esp, 0x10 
005a8986  mov ecx, esp 
005a8988  mov dword ptr [ecx], eax 
005a898a  mov eax, dword ptr [ebp - 0xe8] 
005a8990  mov dword ptr [ecx + 4], eax 
005a8993  mov word ptr [ebp - 0xe4], dx 
005a899a  mov eax, dword ptr [ebp - 0xe4] 
005a89a0  mov dword ptr [ecx + 8], eax 
005a89a3  mov eax, dword ptr [ebp - 0xe0] 
005a89a9  mov dword ptr [ecx + 0xc], eax 
005a89ac  mov eax, dword ptr [ebp - 0xdc] 
005a89b2  sub esp, 0x10 
005a89b5  mov edx, dword ptr [esi] 
005a89b7  mov ecx, esp 
005a89b9  mov dword ptr [ecx], eax 
005a89bb  mov eax, dword ptr [ebp - 0xd8] 
005a89c1  mov dword ptr [ecx + 4], eax 
005a89c4  mov eax, dword ptr [ebp - 0xd4] 
005a89ca  mov dword ptr [ecx + 8], eax 
005a89cd  mov eax, dword ptr [ebp - 0xd0] 
005a89d3  mov dword ptr [ecx + 0xc], eax 
005a89d6  movsx ecx, word ptr [ebp - 0x24] 
005a89da  mov dword ptr [ebp - 0x198], ecx 
005a89e0  fild dword ptr [ebp - 0x198] 
005a89e6  fstp dword ptr [ebp - 0x19c] 
005a89ec  mov eax, dword ptr [ebp - 0x19c] 
005a89f2  push eax 
005a89f3  push esi 
005a89f4  call dword ptr [edx + 0x2a4] 
005a89fa  cmp eax, ebx 
005a89fc  jge 0x5a8a10 
005a89fe  push 0x2a4 
005a8a03  push 0x40d840 
005a8a08  push esi 
005a8a09  push eax 
005a8a0a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a8a10  push 0x40c8f8 
005a8a15  push esi 
005a8a16  call dword ptr [0x5ea4ec] __vbaCastObj
005a8a1c  push eax 
005a8a1d  lea ecx, [ebp - 0x68] 
005a8a20  push ecx 
005a8a21  call edi 
005a8a23  lea edx, [ebp - 0x68] 
005a8a26  push edx 
005a8a27  lea eax, [ebp - 0x8c] 
005a8a2d  push eax 
005a8a2e  call 0x5acab0 
005a8a33  lea ecx, [ebp - 0x68] 
005a8a36  call dword ptr [0x5ea514] __vbaFreeObj
005a8a3c  lea ecx, [ebp - 0x8c] 
005a8a42  call dword ptr [0x5ea2d8] __vbaFreeVar
005a8a48  movsx eax, word ptr [0x5e0088] 
005a8a4f  cmp eax, 0x320 
005a8a54  je 0x5a8acb 
005a8a56  cmp eax, 0x400 
005a8a5b  jne 0x5a8b51 
005a8a61  mov ecx, dword ptr [esi] 
005a8a63  push esi 
005a8a64  call dword ptr [ecx + 0x30c] 
005a8a6a  push eax 
005a8a6b  lea edx, [ebp - 0x68] 
005a8a6e  push edx 
005a8a6f  call edi 
005a8a71  mov ecx, dword ptr [eax] 
005a8a73  push 0x42fe0000 
005a8a78  push eax 
005a8a79  mov dword ptr [ebp - 0x104], eax 
005a8a7f  call dword ptr [ecx + 0x74] 
005a8a82  cmp eax, ebx 
005a8a84  jge 0x5a8a9b 
005a8a86  mov edx, dword ptr [ebp - 0x104] 
005a8a8c  push 0x74 
005a8a8e  push 0x40c980 
005a8a93  push edx 
005a8a94  push eax 
005a8a95  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a8a9b  lea ecx, [ebp - 0x68] 
005a8a9e  call dword ptr [0x5ea514] __vbaFreeObj
005a8aa4  mov eax, dword ptr [esi] 
005a8aa6  push esi 
005a8aa7  call dword ptr [eax + 0x30c] 
005a8aad  push eax 
005a8aae  lea ecx, [ebp - 0x68] 
005a8ab1  push ecx 
005a8ab2  call edi 
005a8ab4  mov edx, dword ptr [eax] 
005a8ab6  push 0x42fe0000 
005a8abb  push eax 
005a8abc  mov dword ptr [ebp - 0x104], eax 
005a8ac2  call dword ptr [edx + 0x7c] 
005a8ac5  cmp eax, ebx 
005a8ac7  jge 0x5a8b48 
005a8ac9  jmp 0x5a8b33 
005a8acb  mov edx, dword ptr [esi] 
005a8acd  push esi 
005a8ace  call dword ptr [edx + 0x30c] 
005a8ad4  push eax 
005a8ad5  lea eax, [ebp - 0x68] 
005a8ad8  push eax 
005a8ad9  call edi 
005a8adb  mov ecx, dword ptr [eax] 
005a8add  push 0x42c80000 
005a8ae2  push eax 
005a8ae3  mov dword ptr [ebp - 0x104], eax 
005a8ae9  call dword ptr [ecx + 0x74] 
005a8aec  cmp eax, ebx 
005a8aee  jge 0x5a8b05 
005a8af0  mov edx, dword ptr [ebp - 0x104] 
005a8af6  push 0x74 
005a8af8  push 0x40c980 
005a8afd  push edx 
005a8afe  push eax 
005a8aff  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a8b05  lea ecx, [ebp - 0x68] 
005a8b08  call dword ptr [0x5ea514] __vbaFreeObj
005a8b0e  mov eax, dword ptr [esi] 
005a8b10  push esi 
005a8b11  call dword ptr [eax + 0x30c] 
005a8b17  push eax 
005a8b18  lea ecx, [ebp - 0x68] 
005a8b1b  push ecx 
005a8b1c  call edi 
005a8b1e  mov edx, dword ptr [eax] 
005a8b20  push 0x42c80000 
005a8b25  push eax 
005a8b26  mov dword ptr [ebp - 0x104], eax 
005a8b2c  call dword ptr [edx + 0x7c] 
005a8b2f  cmp eax, ebx 
005a8b31  jge 0x5a8b48 
005a8b33  mov ecx, dword ptr [ebp - 0x104] 
005a8b39  push 0x7c 
005a8b3b  push 0x40c980 
005a8b40  push ecx 
005a8b41  push eax 
005a8b42  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a8b48  lea ecx, [ebp - 0x68] 
005a8b4b  call dword ptr [0x5ea514] __vbaFreeObj
005a8b51  mov edx, dword ptr [esi] 
005a8b53  push esi 
005a8b54  call dword ptr [edx + 0x304] 
005a8b5a  push eax 
005a8b5b  lea eax, [ebp - 0x7c] 
005a8b5e  push eax 
005a8b5f  call edi 
005a8b61  mov ecx, dword ptr [esi] 
005a8b63  push 0x40c928 
005a8b68  push ebx 
005a8b69  push 4 
005a8b6b  push esi 
005a8b6c  mov dword ptr [ebp - 0x114], eax 
005a8b72  call dword ptr [ecx + 0x314] 
005a8b78  push eax 
005a8b79  lea edx, [ebp - 0x68] 
005a8b7c  push edx 
005a8b7d  call edi 
005a8b7f  push eax 
005a8b80  lea eax, [ebp - 0x8c] 
005a8b86  push eax 
005a8b87  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a8b8d  add esp, 0x10 
005a8b90  push eax 
005a8b91  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a8b97  push eax 
005a8b98  lea ecx, [ebp - 0x6c] 
005a8b9b  push ecx 
005a8b9c  call edi 
005a8b9e  mov esi, eax 
005a8ba0  lea eax, [ebp - 0x70] 
005a8ba3  push eax 
005a8ba4  lea ecx, [ebp - 0x9c] 
005a8baa  push ecx 
005a8bab  mov dword ptr [ebp - 0x94], 1 
005a8bb5  mov dword ptr [ebp - 0x9c], 2 
005a8bbf  mov edx, dword ptr [esi] 
005a8bc1  push esi 
005a8bc2  call dword ptr [edx + 0x24] 
005a8bc5  cmp eax, ebx 
005a8bc7  jge 0x5a8bd8 
005a8bc9  push 0x24 
005a8bcb  push 0x40c928 
005a8bd0  push esi 
005a8bd1  push eax 
005a8bd2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a8bd8  mov eax, dword ptr [ebp - 0x70] 
005a8bdb  mov edx, dword ptr [eax] 
005a8bdd  lea ecx, [ebp - 0x74] 
005a8be0  push ecx 
005a8be1  push eax 
005a8be2  mov esi, eax 
005a8be4  call dword ptr [edx + 0x34] 
005a8be7  cmp eax, ebx 
005a8be9  jge 0x5a8bfa 
005a8beb  push 0x34 
005a8bed  push 0x40c970 
005a8bf2  push esi 
005a8bf3  push eax 
005a8bf4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a8bfa  mov eax, dword ptr [ebp - 0x74] 
005a8bfd  mov esi, dword ptr [ebp - 0x114] 
005a8c03  push eax 
005a8c04  mov dword ptr [ebp - 0x74], ebx 
005a8c07  mov edx, dword ptr [esi] 
005a8c09  lea eax, [ebp - 0x78] 
005a8c0c  push eax 
005a8c0d  mov dword ptr [ebp - 0x1a0], edx 
005a8c13  call edi 
005a8c15  mov ecx, dword ptr [ebp - 0x1a0] 
005a8c1b  push eax 
005a8c1c  push esi 
005a8c1d  call dword ptr [ecx + 0x64] 
005a8c20  cmp eax, ebx 
005a8c22  jge 0x5a8c33 
005a8c24  push 0x64 
005a8c26  push 0x40d8e0 
005a8c2b  push esi 
005a8c2c  push eax 
005a8c2d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a8c33  lea edx, [ebp - 0x7c] 
005a8c36  push edx 
005a8c37  lea eax, [ebp - 0x78] 
005a8c3a  push eax 
005a8c3b  lea ecx, [ebp - 0x70] 
005a8c3e  push ecx 
005a8c3f  lea edx, [ebp - 0x6c] 
005a8c42  push edx 
005a8c43  lea eax, [ebp - 0x68] 
005a8c46  push eax 
005a8c47  push 5 
005a8c49  call dword ptr [0x5ea300] __vbaFreeObjList
005a8c4f  add esp, 0x18 
005a8c52  lea ecx, [ebp - 0x9c] 
005a8c58  push ecx 
005a8c59  lea edx, [ebp - 0x8c] 
005a8c5f  push edx 
005a8c60  push 2 
005a8c62  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a8c68  add esp, 0xc 
005a8c6b  mov dword ptr [ebp - 4], ebx 
005a8c6e  wait  
005a8c6f  push 0x5a8d0e 
005a8c74  jmp 0x5a8cdf 
005a8c76  lea eax, [ebp - 0x64] 
005a8c79  push eax 
005a8c7a  lea ecx, [ebp - 0x60] 
005a8c7d  push ecx 
005a8c7e  lea edx, [ebp - 0x5c] 
005a8c81  push edx 
005a8c82  push 3 
005a8c84  call dword ptr [0x5ea484] __vbaFreeStrList
005a8c8a  add esp, 0x10 
005a8c8d  lea eax, [ebp - 0x7c] 
005a8c90  push eax 
005a8c91  lea ecx, [ebp - 0x78] 
005a8c94  push ecx 
005a8c95  lea edx, [ebp - 0x74] 
005a8c98  push edx 
005a8c99  lea eax, [ebp - 0x70] 
005a8c9c  push eax 
005a8c9d  lea ecx, [ebp - 0x6c] 
005a8ca0  push ecx 
005a8ca1  lea edx, [ebp - 0x68] 
005a8ca4  push edx 
005a8ca5  push 6 
005a8ca7  call dword ptr [0x5ea300] __vbaFreeObjList
005a8cad  add esp, 0x1c 
005a8cb0  lea eax, [ebp - 0xcc] 
005a8cb6  push eax 
005a8cb7  lea ecx, [ebp - 0xbc] 
005a8cbd  push ecx 
005a8cbe  lea edx, [ebp - 0xac] 
005a8cc4  push edx 
005a8cc5  lea eax, [ebp - 0x9c] 
005a8ccb  push eax 
005a8ccc  lea ecx, [ebp - 0x8c] 
005a8cd2  push ecx 
005a8cd3  push 5 
005a8cd5  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a8cdb  add esp, 0x18 
005a8cde  ret  
005a8cdf  lea edx, [ebp - 0x138] 
005a8ce5  push edx 
005a8ce6  lea eax, [ebp - 0x128] 
005a8cec  push eax 
005a8ced  push 2 
005a8cef  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a8cf5  mov esi, dword ptr [0x5ea2d8] 
005a8cfb  add esp, 0xc 
005a8cfe  lea ecx, [ebp - 0x34] 
005a8d01  call esi 
005a8d03  lea ecx, [ebp - 0x44] 
005a8d06  call esi 
005a8d08  lea ecx, [ebp - 0x58] 
005a8d0b  jmp esi 
005a8d0d  ret  
005a8d0e  mov eax, dword ptr [ebp + 8] 
005a8d11  mov ecx, dword ptr [eax] 
005a8d13  push eax 
005a8d14  call dword ptr [ecx + 8] 
005a8d17  mov ecx, dword ptr [ebp - 0x14] 
005a8d1a  mov eax, dword ptr [ebp - 4] 
005a8d1d  pop edi 
005a8d1e  pop esi 
005a8d1f  mov dword ptr fs:[0], ecx 
005a8d26  pop ebx 
005a8d27  mov esp, ebp 
005a8d29  pop ebp 
005a8d2a  ret 4 
005a8d2d  jmp 0x40237c 
005a8d32  nop  
005a8d33  nop  
005a8d34  nop  
005a8d35  nop  
005a8d36  nop  
005a8d37  nop  
005a8d38  nop  
005a8d39  nop  
005a8d3a  nop  
005a8d3b  nop  
005a8d3c  nop  
005a8d3d  nop  
005a8d3e  nop  
005a8d3f  nop  
