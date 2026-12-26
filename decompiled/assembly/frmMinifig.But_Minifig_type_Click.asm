00583770  push ebp 
00583771  mov ebp, esp 
00583773  sub esp, 0xc 
00583776  push 0x402376 
0058377b  mov eax, dword ptr fs:[0] 
00583781  push eax 
00583782  mov dword ptr fs:[0], esp 
00583789  sub esp, 0x100 
0058378f  push ebx 
00583790  push esi 
00583791  mov esi, dword ptr [ebp + 8] 
00583794  push edi 
00583795  mov eax, esi 
00583797  and esi, 0xfffffffe 
0058379a  mov ecx, dword ptr [esi] 
0058379c  mov dword ptr [ebp - 0xc], esp 
0058379f  and eax, 1 
005837a2  mov dword ptr [ebp - 8], 0x401768 
005837a9  push esi 
005837aa  mov dword ptr [ebp - 4], eax 
005837ad  mov dword ptr [ebp + 8], esi 
005837b0  call dword ptr [ecx + 4] 
005837b3  mov eax, dword ptr [0x5e0588] 
005837b8  xor ebx, ebx 
005837ba  cmp eax, ebx 
005837bc  mov dword ptr [ebp - 0x18], ebx 
005837bf  mov dword ptr [ebp - 0x1c], ebx 
005837c2  mov dword ptr [ebp - 0x20], ebx 
005837c5  mov dword ptr [ebp - 0x24], ebx 
005837c8  mov dword ptr [ebp - 0x28], ebx 
005837cb  mov dword ptr [ebp - 0x2c], ebx 
005837ce  mov dword ptr [ebp - 0x30], ebx 
005837d1  mov dword ptr [ebp - 0x34], ebx 
005837d4  mov dword ptr [ebp - 0x44], ebx 
005837d7  mov dword ptr [ebp - 0x54], ebx 
005837da  mov dword ptr [ebp - 0x64], ebx 
005837dd  mov dword ptr [ebp - 0x74], ebx 
005837e0  mov dword ptr [ebp - 0x84], ebx 
005837e6  jne 0x5837f8 
005837e8  push 0x5e0588 
005837ed  push 0x4090f8 
005837f2  call dword ptr [0x5ea460] __vbaNew2
005837f8  mov edi, dword ptr [0x5e0588] 
005837fe  mov edx, dword ptr [edi] 
00583800  lea eax, [ebp - 0x44] 
00583803  push eax 
00583804  push edi 
00583805  call dword ptr [edx + 0x754] 
0058380b  cmp eax, ebx 
0058380d  jge 0x583821 
0058380f  push 0x754 
00583814  push 0x40cc9c 
00583819  push edi 
0058381a  push eax 
0058381b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583821  lea ecx, [ebp - 0x44] 
00583824  push ecx 
00583825  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058382b  mov dword ptr [ebp - 0x4c], eax 
0058382e  mov eax, 8 
00583833  mov dword ptr [ebp - 0x54], eax 
00583836  mov dword ptr [ebp - 0x74], eax 
00583839  mov eax, dword ptr [0x5e0588] 
0058383e  cmp eax, ebx 
00583840  mov dword ptr [ebp - 0x6c], 0x40ff38 
00583847  jne 0x58385e 
00583849  push 0x5e0588 
0058384e  push 0x4090f8 
00583853  call dword ptr [0x5ea460] __vbaNew2
00583859  mov eax, dword ptr [0x5e0588] 
0058385e  mov ecx, dword ptr [ebp - 0x54] 
00583861  sub esp, 0x10 
00583864  mov edx, esp 
00583866  mov dword ptr [edx], ecx 
00583868  mov ecx, dword ptr [ebp - 0x50] 
0058386b  mov dword ptr [edx + 4], ecx 
0058386e  mov ecx, dword ptr [ebp - 0x4c] 
00583871  mov dword ptr [edx + 8], ecx 
00583874  mov ecx, dword ptr [ebp - 0x48] 
00583877  mov dword ptr [edx + 0xc], ecx 
0058387a  mov ecx, dword ptr [ebp - 0x74] 
0058387d  sub esp, 0x10 
00583880  mov edx, esp 
00583882  mov dword ptr [edx], ecx 
00583884  mov ecx, dword ptr [ebp - 0x70] 
00583887  mov dword ptr [edx + 4], ecx 
0058388a  mov ecx, dword ptr [ebp - 0x6c] 
0058388d  mov dword ptr [edx + 8], ecx 
00583890  mov ecx, dword ptr [ebp - 0x68] 
00583893  push 2 
00583895  push 0x1c 
00583897  mov dword ptr [edx + 0xc], ecx 
0058389a  mov edx, dword ptr [eax] 
0058389c  push eax 
0058389d  call dword ptr [edx + 0x34c] 
005838a3  mov edi, dword ptr [0x5ea358] 
005838a9  push eax 
005838aa  lea eax, [ebp - 0x1c] 
005838ad  push eax 
005838ae  call edi 
005838b0  push eax 
005838b1  lea ecx, [ebp - 0x64] 
005838b4  push ecx 
005838b5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005838bb  add esp, 0x30 
005838be  push eax 
005838bf  call dword ptr [0x5ea4a0] __vbaI4Var
005838c5  mov ecx, eax 
005838c7  call dword ptr [0x5ea3c8] __vbaI2I4
005838cd  lea ecx, [ebp - 0x1c] 
005838d0  mov word ptr [esi + 0xce], ax 
005838d7  call dword ptr [0x5ea514] __vbaFreeObj
005838dd  lea edx, [ebp - 0x64] 
005838e0  push edx 
005838e1  lea eax, [ebp - 0x54] 
005838e4  push eax 
005838e5  lea ecx, [ebp - 0x44] 
005838e8  push ecx 
005838e9  push 3 
005838eb  call dword ptr [0x5ea2f0] __vbaFreeVarList
005838f1  mov edx, dword ptr [ebp + 0xc] 
005838f4  movsx eax, word ptr [edx] 
005838f7  add esp, 0x10 
005838fa  dec eax 
005838fb  je 0x584b57 
00583901  dec eax 
00583902  je 0x584220 
00583908  dec eax 
00583909  jne 0x58541d 
0058390f  push 0x5e017c 
00583914  lea eax, [ebp - 0x74] 
00583917  push eax 
00583918  mov dword ptr [ebp - 0x6c], 1 
0058391f  mov dword ptr [ebp - 0x74], 0x8002 
00583926  call dword ptr [0x5ea3c0] __vbaVarTstEq
0058392c  test ax, ax 
0058392f  je 0x583956 
00583931  mov edx, 0x40ff7c 
00583936  lea ecx, [ebp - 0x18] 
00583939  call dword ptr [0x5ea474] __vbaStrCopy
0058393f  lea ecx, [ebp - 0x18] 
00583942  push ecx 
00583943  call 0x5b0550 
00583948  lea ecx, [ebp - 0x18] 
0058394b  call dword ptr [0x5ea510] __vbaFreeStr
00583951  jmp 0x58541d 
00583956  mov edx, dword ptr [esi] 
00583958  push esi 
00583959  call dword ptr [edx + 0x320] 
0058395f  push eax 
00583960  lea eax, [ebp - 0x1c] 
00583963  push eax 
00583964  call edi 
00583966  lea edx, [ebp - 0x20] 
00583969  push edx 
0058396a  mov ebx, eax 
0058396c  mov ecx, dword ptr [ebx] 
0058396e  push 2 
00583970  push ebx 
00583971  call dword ptr [ecx + 0x40] 
00583974  test eax, eax 
00583976  jge 0x583987 
00583978  push 0x40 
0058397a  push 0x40dadc 
0058397f  push ebx 
00583980  push eax 
00583981  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583987  mov eax, dword ptr [ebp - 0x20] 
0058398a  mov ecx, dword ptr [eax] 
0058398c  push 0 
0058398e  push eax 
0058398f  mov ebx, eax 
00583991  call dword ptr [ecx + 0x8c] 
00583997  test eax, eax 
00583999  jge 0x5839ad 
0058399b  push 0x8c 
005839a0  push 0x40c980 
005839a5  push ebx 
005839a6  push eax 
005839a7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005839ad  lea edx, [ebp - 0x20] 
005839b0  push edx 
005839b1  lea eax, [ebp - 0x1c] 
005839b4  push eax 
005839b5  push 2 
005839b7  call dword ptr [0x5ea300] __vbaFreeObjList
005839bd  mov ecx, dword ptr [esi] 
005839bf  add esp, 0xc 
005839c2  push esi 
005839c3  call dword ptr [ecx + 0x318] 
005839c9  push eax 
005839ca  lea edx, [ebp - 0x1c] 
005839cd  push edx 
005839ce  call edi 
005839d0  lea ecx, [ebp - 0x20] 
005839d3  push ecx 
005839d4  mov ebx, eax 
005839d6  mov eax, dword ptr [ebx] 
005839d8  push 7 
005839da  push ebx 
005839db  call dword ptr [eax + 0x40] 
005839de  test eax, eax 
005839e0  jge 0x5839f1 
005839e2  push 0x40 
005839e4  push 0x40dadc 
005839e9  push ebx 
005839ea  push eax 
005839eb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005839f1  mov eax, dword ptr [ebp - 0x20] 
005839f4  mov edx, dword ptr [eax] 
005839f6  push 0 
005839f8  push eax 
005839f9  mov ebx, eax 
005839fb  call dword ptr [edx + 0x8c] 
00583a01  test eax, eax 
00583a03  jge 0x583a17 
00583a05  push 0x8c 
00583a0a  push 0x40c980 
00583a0f  push ebx 
00583a10  push eax 
00583a11  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583a17  lea eax, [ebp - 0x20] 
00583a1a  push eax 
00583a1b  lea ecx, [ebp - 0x1c] 
00583a1e  push ecx 
00583a1f  push 2 
00583a21  call dword ptr [0x5ea300] __vbaFreeObjList
00583a27  mov eax, dword ptr [0x5e0574] 
00583a2c  add esp, 0xc 
00583a2f  test eax, eax 
00583a31  jne 0x583a43 
00583a33  push 0x5e0574 
00583a38  push 0x402f1c 
00583a3d  call dword ptr [0x5ea460] __vbaNew2
00583a43  mov ebx, dword ptr [0x5e0574] 
00583a49  mov edx, 0x5e0438 
00583a4e  lea ecx, [ebp - 0x44] 
00583a51  call dword ptr [0x5ea4d0] __vbaVarCopy
00583a57  mov edx, dword ptr [ebx] 
00583a59  lea eax, [ebp - 0x44] 
00583a5c  push eax 
00583a5d  push ebx 
00583a5e  call dword ptr [edx + 0x6fc] 
00583a64  test eax, eax 
00583a66  jge 0x583a7a 
00583a68  push 0x6fc 
00583a6d  push 0x40cbb8 
00583a72  push ebx 
00583a73  push eax 
00583a74  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583a7a  lea ecx, [ebp - 0x44] 
00583a7d  call dword ptr [0x5ea2d8] __vbaFreeVar
00583a83  cmp word ptr [esi + 0xce], 1 
00583a8b  jne 0x583bc9 
00583a91  mov ecx, dword ptr [esi] 
00583a93  push esi 
00583a94  call dword ptr [ecx + 0x318] 
00583a9a  push eax 
00583a9b  lea edx, [ebp - 0x2c] 
00583a9e  push edx 
00583a9f  call edi 
00583aa1  lea ecx, [ebp - 0x30] 
00583aa4  push ecx 
00583aa5  mov ebx, eax 
00583aa7  mov eax, dword ptr [ebx] 
00583aa9  push 0 
00583aab  push ebx 
00583aac  call dword ptr [eax + 0x40] 
00583aaf  test eax, eax 
00583ab1  jge 0x583ac2 
00583ab3  push 0x40 
00583ab5  push 0x40dadc 
00583aba  push ebx 
00583abb  push eax 
00583abc  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583ac2  mov edx, dword ptr [ebp - 0x30] 
00583ac5  mov eax, dword ptr [esi] 
00583ac7  push 0x40c928 
00583acc  push 0 
00583ace  push 4 
00583ad0  push esi 
00583ad1  mov dword ptr [ebp - 0xa0], edx 
00583ad7  call dword ptr [eax + 0x344] 
00583add  push eax 
00583ade  lea ecx, [ebp - 0x1c] 
00583ae1  push ecx 
00583ae2  call edi 
00583ae4  push eax 
00583ae5  lea edx, [ebp - 0x44] 
00583ae8  push edx 
00583ae9  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00583aef  add esp, 0x10 
00583af2  push eax 
00583af3  call dword ptr [0x5ea3d4] __vbaCastObjVar
00583af9  push eax 
00583afa  lea eax, [ebp - 0x20] 
00583afd  push eax 
00583afe  call edi 
00583b00  mov ebx, eax 
00583b02  mov eax, 2 
00583b07  mov dword ptr [ebp - 0x4c], eax 
00583b0a  mov dword ptr [ebp - 0x54], eax 
00583b0d  mov ecx, dword ptr [ebx] 
00583b0f  lea edx, [ebp - 0x24] 
00583b12  push edx 
00583b13  lea eax, [ebp - 0x54] 
00583b16  push eax 
00583b17  push ebx 
00583b18  call dword ptr [ecx + 0x24] 
00583b1b  test eax, eax 
00583b1d  jge 0x583b2e 
00583b1f  push 0x24 
00583b21  push 0x40c928 
00583b26  push ebx 
00583b27  push eax 
00583b28  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583b2e  mov eax, dword ptr [ebp - 0x24] 
00583b31  mov ecx, dword ptr [eax] 
00583b33  lea edx, [ebp - 0x28] 
00583b36  push edx 
00583b37  push eax 
00583b38  mov ebx, eax 
00583b3a  call dword ptr [ecx + 0x34] 
00583b3d  test eax, eax 
00583b3f  jge 0x583b50 
00583b41  push 0x34 
00583b43  push 0x40c970 
00583b48  push ebx 
00583b49  push eax 
00583b4a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583b50  mov eax, dword ptr [ebp - 0x28] 
00583b53  mov ecx, dword ptr [ebp - 0xa0] 
00583b59  push eax 
00583b5a  lea edx, [ebp - 0x34] 
00583b5d  mov dword ptr [ebp - 0x28], 0 
00583b64  mov ebx, dword ptr [ecx] 
00583b66  push edx 
00583b67  call edi 
00583b69  push eax 
00583b6a  mov dword ptr [ebp - 0xf0], ebx 
00583b70  mov ebx, dword ptr [ebp - 0xa0] 
00583b76  mov eax, dword ptr [ebp - 0xf0] 
00583b7c  push ebx 
00583b7d  call dword ptr [eax + 0x5c] 
00583b80  test eax, eax 
00583b82  jge 0x583b93 
00583b84  push 0x5c 
00583b86  push 0x40c980 
00583b8b  push ebx 
00583b8c  push eax 
00583b8d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583b93  lea ecx, [ebp - 0x30] 
00583b96  push ecx 
00583b97  lea edx, [ebp - 0x34] 
00583b9a  push edx 
00583b9b  lea eax, [ebp - 0x2c] 
00583b9e  push eax 
00583b9f  lea ecx, [ebp - 0x24] 
00583ba2  push ecx 
00583ba3  lea edx, [ebp - 0x20] 
00583ba6  push edx 
00583ba7  lea eax, [ebp - 0x1c] 
00583baa  push eax 
00583bab  push 6 
00583bad  call dword ptr [0x5ea300] __vbaFreeObjList
00583bb3  add esp, 0x1c 
00583bb6  lea ecx, [ebp - 0x54] 
00583bb9  push ecx 
00583bba  lea edx, [ebp - 0x44] 
00583bbd  push edx 
00583bbe  push 2 
00583bc0  call dword ptr [0x5ea2f0] __vbaFreeVarList
00583bc6  add esp, 0xc 
00583bc9  cmp word ptr [esi + 0xce], 3 
00583bd1  jne 0x583e17 
00583bd7  mov eax, dword ptr [esi] 
00583bd9  push esi 
00583bda  call dword ptr [eax + 0x318] 
00583be0  push eax 
00583be1  lea ecx, [ebp - 0x2c] 
00583be4  push ecx 
00583be5  call edi 
00583be7  mov ebx, eax 
00583be9  mov edx, dword ptr [ebx] 
00583beb  lea eax, [ebp - 0x30] 
00583bee  push eax 
00583bef  push 4 
00583bf1  push ebx 
00583bf2  call dword ptr [edx + 0x40] 
00583bf5  test eax, eax 
00583bf7  jge 0x5844fe 
00583bfd  push 0x40 
00583bff  push 0x40dadc 
00583c04  push ebx 
00583c05  push eax 
00583c06  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583c0c  mov ecx, dword ptr [esi] 
00583c0e  mov ebx, dword ptr [ebp - 0x30] 
00583c11  push 0x40c928 
00583c16  push 0 
00583c18  push 4 
00583c1a  push esi 
00583c1b  call dword ptr [ecx + 0x344] 
00583c21  push eax 
00583c22  lea edx, [ebp - 0x1c] 
00583c25  push edx 
00583c26  call edi 
00583c28  push eax 
00583c29  lea eax, [ebp - 0x44] 
00583c2c  push eax 
00583c2d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00583c33  add esp, 0x10 
00583c36  push eax 
00583c37  call dword ptr [0x5ea3d4] __vbaCastObjVar
00583c3d  push eax 
00583c3e  lea ecx, [ebp - 0x20] 
00583c41  push ecx 
00583c42  call edi 
00583c44  mov esi, eax 
00583c46  lea eax, [ebp - 0x24] 
00583c49  push eax 
00583c4a  lea ecx, [ebp - 0x54] 
00583c4d  push ecx 
00583c4e  mov dword ptr [ebp - 0x4c], 1 
00583c55  mov dword ptr [ebp - 0x54], 2 
00583c5c  mov edx, dword ptr [esi] 
00583c5e  push esi 
00583c5f  call dword ptr [edx + 0x24] 
00583c62  test eax, eax 
00583c64  jge 0x584567 
00583c6a  push 0x24 
00583c6c  push 0x40c928 
00583c71  push esi 
00583c72  push eax 
00583c73  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583c79  mov eax, dword ptr [ebp - 0x24] 
00583c7c  mov edx, dword ptr [eax] 
00583c7e  lea ecx, [ebp - 0x28] 
00583c81  push ecx 
00583c82  push eax 
00583c83  mov esi, eax 
00583c85  call dword ptr [edx + 0x34] 
00583c88  test eax, eax 
00583c8a  jge 0x584589 
00583c90  push 0x34 
00583c92  push 0x40c970 
00583c97  push esi 
00583c98  push eax 
00583c99  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583c9f  mov eax, dword ptr [ebp - 0x28] 
00583ca2  push eax 
00583ca3  lea edx, [ebp - 0x34] 
00583ca6  mov dword ptr [ebp - 0x28], 0 
00583cad  mov esi, dword ptr [ebx] 
00583caf  push edx 
00583cb0  call edi 
00583cb2  push eax 
00583cb3  push ebx 
00583cb4  call dword ptr [esi + 0x5c] 
00583cb7  test eax, eax 
00583cb9  jge 0x5845b4 
00583cbf  push 0x5c 
00583cc1  push 0x40c980 
00583cc6  push ebx 
00583cc7  push eax 
00583cc8  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583cce  lea eax, [ebp - 0x30] 
00583cd1  push eax 
00583cd2  lea ecx, [ebp - 0x34] 
00583cd5  push ecx 
00583cd6  lea edx, [ebp - 0x2c] 
00583cd9  push edx 
00583cda  lea eax, [ebp - 0x24] 
00583cdd  push eax 
00583cde  lea ecx, [ebp - 0x20] 
00583ce1  push ecx 
00583ce2  lea edx, [ebp - 0x1c] 
00583ce5  push edx 
00583ce6  push 6 
00583ce8  call dword ptr [0x5ea300] __vbaFreeObjList
00583cee  add esp, 0x1c 
00583cf1  lea eax, [ebp - 0x54] 
00583cf4  push eax 
00583cf5  lea ecx, [ebp - 0x44] 
00583cf8  push ecx 
00583cf9  push 2 
00583cfb  call dword ptr [0x5ea2f0] __vbaFreeVarList
00583d01  mov eax, dword ptr [0x5e0588] 
00583d06  add esp, 0xc 
00583d09  test eax, eax 
00583d0b  jne 0x584603 
00583d11  push 0x5e0588 
00583d16  push 0x4090f8 
00583d1b  call dword ptr [0x5ea460] __vbaNew2
00583d21  mov esi, dword ptr [0x5e0588] 
00583d27  mov edx, dword ptr [esi] 
00583d29  lea eax, [ebp - 0x44] 
00583d2c  push eax 
00583d2d  push esi 
00583d2e  call dword ptr [edx + 0x754] 
00583d34  test eax, eax 
00583d36  jge 0x58462c 
00583d3c  push 0x754 
00583d41  push 0x40cc9c 
00583d46  push esi 
00583d47  push eax 
00583d48  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583d4e  lea ecx, [ebp - 0x44] 
00583d51  push ecx 
00583d52  call dword ptr [0x5ea2e8] __vbaStrVarMove
00583d58  mov dword ptr [ebp - 0x4c], eax 
00583d5b  mov eax, 8 
00583d60  mov dword ptr [ebp - 0x54], eax 
00583d63  mov dword ptr [ebp - 0x74], eax 
00583d66  mov eax, dword ptr [0x5e0588] 
00583d6b  xor esi, esi 
00583d6d  test eax, eax 
00583d6f  mov dword ptr [ebp - 0x6c], 0x40ff38 
00583d76  mov ebx, 3 
00583d7b  jne 0x584670 
00583d81  push 0x5e0588 
00583d86  push 0x4090f8 
00583d8b  call dword ptr [0x5ea460] __vbaNew2
00583d91  mov ecx, dword ptr [ebp - 0x54] 
00583d94  sub esp, 0x10 
00583d97  mov edx, esp 
00583d99  mov dword ptr [edx], ecx 
00583d9b  mov ecx, dword ptr [ebp - 0x50] 
00583d9e  mov dword ptr [edx + 4], ecx 
00583da1  mov ecx, dword ptr [ebp - 0x4c] 
00583da4  mov dword ptr [edx + 8], ecx 
00583da7  mov ecx, dword ptr [ebp - 0x48] 
00583daa  mov dword ptr [edx + 0xc], ecx 
00583dad  mov ecx, dword ptr [ebp - 0x74] 
00583db0  mov eax, dword ptr [0x5e0588] 
00583db5  sub esp, 0x10 
00583db8  mov edx, esp 
00583dba  mov dword ptr [edx], ecx 
00583dbc  mov ecx, dword ptr [ebp - 0x70] 
00583dbf  mov dword ptr [edx + 4], ecx 
00583dc2  mov ecx, dword ptr [ebp - 0x6c] 
00583dc5  mov dword ptr [edx + 8], ecx 
00583dc8  mov ecx, dword ptr [ebp - 0x68] 
00583dcb  mov dword ptr [edx + 0xc], ecx 
00583dce  mov ecx, dword ptr [ebp - 0x80] 
00583dd1  sub esp, 0x10 
00583dd4  mov edx, esp 
00583dd6  mov dword ptr [edx], ebx 
00583dd8  mov dword ptr [edx + 4], ecx 
00583ddb  mov ecx, dword ptr [ebp - 0x78] 
00583dde  push ebx 
00583ddf  mov dword ptr [edx + 8], esi 
00583de2  push 0x1d 
00583de4  mov dword ptr [edx + 0xc], ecx 
00583de7  mov edx, dword ptr [eax] 
00583de9  push eax 
00583dea  call dword ptr [edx + 0x34c] 
00583df0  push eax 
00583df1  lea eax, [ebp - 0x1c] 
00583df4  push eax 
00583df5  call edi 
00583df7  push eax 
00583df8  call dword ptr [0x5ea2e4] __vbaLateIdCall
00583dfe  add esp, 0x3c 
00583e01  lea ecx, [ebp - 0x1c] 
00583e04  call dword ptr [0x5ea514] __vbaFreeObj
00583e0a  lea ecx, [ebp - 0x54] 
00583e0d  push ecx 
00583e0e  lea edx, [ebp - 0x44] 
00583e11  push edx 
00583e12  jmp 0x585410 
00583e17  mov eax, dword ptr [0x5e0588] 
00583e1c  test eax, eax 
00583e1e  jne 0x583e30 
00583e20  push 0x5e0588 
00583e25  push 0x4090f8 
00583e2a  call dword ptr [0x5ea460] __vbaNew2
00583e30  mov ebx, dword ptr [0x5e0588] 
00583e36  mov eax, dword ptr [ebx] 
00583e38  lea ecx, [ebp - 0x44] 
00583e3b  push ecx 
00583e3c  push ebx 
00583e3d  call dword ptr [eax + 0x754] 
00583e43  test eax, eax 
00583e45  jge 0x583e59 
00583e47  push 0x754 
00583e4c  push 0x40cc9c 
00583e51  push ebx 
00583e52  push eax 
00583e53  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583e59  lea edx, [ebp - 0x44] 
00583e5c  push edx 
00583e5d  call dword ptr [0x5ea2e8] __vbaStrVarMove
00583e63  mov dword ptr [ebp - 0x4c], eax 
00583e66  mov eax, 8 
00583e6b  mov dword ptr [ebp - 0x54], eax 
00583e6e  mov dword ptr [ebp - 0x74], eax 
00583e71  mov eax, dword ptr [0x5e0588] 
00583e76  test eax, eax 
00583e78  mov ebx, 3 
00583e7d  mov dword ptr [ebp - 0x6c], 0x40ff38 
00583e84  mov dword ptr [ebp - 0x84], ebx 
00583e8a  jne 0x583ea1 
00583e8c  push 0x5e0588 
00583e91  push 0x4090f8 
00583e96  call dword ptr [0x5ea460] __vbaNew2
00583e9c  mov eax, dword ptr [0x5e0588] 
00583ea1  mov edx, dword ptr [ebp - 0x54] 
00583ea4  sub esp, 0x10 
00583ea7  mov ecx, esp 
00583ea9  mov dword ptr [ecx], edx 
00583eab  mov edx, dword ptr [ebp - 0x50] 
00583eae  mov dword ptr [ecx + 4], edx 
00583eb1  mov edx, dword ptr [ebp - 0x4c] 
00583eb4  mov dword ptr [ecx + 8], edx 
00583eb7  mov edx, dword ptr [ebp - 0x48] 
00583eba  mov dword ptr [ecx + 0xc], edx 
00583ebd  mov edx, dword ptr [ebp - 0x74] 
00583ec0  sub esp, 0x10 
00583ec3  mov ecx, esp 
00583ec5  mov dword ptr [ecx], edx 
00583ec7  mov edx, dword ptr [ebp - 0x70] 
00583eca  mov dword ptr [ecx + 4], edx 
00583ecd  mov edx, dword ptr [ebp - 0x6c] 
00583ed0  mov dword ptr [ecx + 8], edx 
00583ed3  mov edx, dword ptr [ebp - 0x68] 
00583ed6  mov dword ptr [ecx + 0xc], edx 
00583ed9  mov edx, dword ptr [ebp - 0x84] 
00583edf  sub esp, 0x10 
00583ee2  mov ecx, esp 
00583ee4  mov dword ptr [ecx], edx 
00583ee6  mov edx, dword ptr [ebp - 0x80] 
00583ee9  mov dword ptr [ecx + 4], edx 
00583eec  mov edx, dword ptr [ebp - 0x78] 
00583eef  push 3 
00583ef1  mov dword ptr [ecx + 8], ebx 
00583ef4  push 0x1d 
00583ef6  mov dword ptr [ecx + 0xc], edx 
00583ef9  mov ecx, dword ptr [eax] 
00583efb  push eax 
00583efc  call dword ptr [ecx + 0x34c] 
00583f02  push eax 
00583f03  lea edx, [ebp - 0x1c] 
00583f06  push edx 
00583f07  call edi 
00583f09  push eax 
00583f0a  call dword ptr [0x5ea2e4] __vbaLateIdCall
00583f10  add esp, 0x3c 
00583f13  lea ecx, [ebp - 0x1c] 
00583f16  call dword ptr [0x5ea514] __vbaFreeObj
00583f1c  lea eax, [ebp - 0x54] 
00583f1f  push eax 
00583f20  lea ecx, [ebp - 0x44] 
00583f23  push ecx 
00583f24  push 2 
00583f26  call dword ptr [0x5ea2f0] __vbaFreeVarList
00583f2c  mov edx, dword ptr [esi] 
00583f2e  add esp, 0xc 
00583f31  push esi 
00583f32  call dword ptr [edx + 0x318] 
00583f38  push eax 
00583f39  lea eax, [ebp - 0x2c] 
00583f3c  push eax 
00583f3d  call edi 
00583f3f  lea edx, [ebp - 0x30] 
00583f42  push edx 
00583f43  mov ebx, eax 
00583f45  mov ecx, dword ptr [ebx] 
00583f47  push 2 
00583f49  push ebx 
00583f4a  call dword ptr [ecx + 0x40] 
00583f4d  test eax, eax 
00583f4f  jge 0x583f60 
00583f51  push 0x40 
00583f53  push 0x40dadc 
00583f58  push ebx 
00583f59  push eax 
00583f5a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583f60  mov eax, dword ptr [ebp - 0x30] 
00583f63  mov ecx, dword ptr [esi] 
00583f65  push 0x40c928 
00583f6a  push 0 
00583f6c  push 4 
00583f6e  push esi 
00583f6f  mov dword ptr [ebp - 0xa0], eax 
00583f75  call dword ptr [ecx + 0x344] 
00583f7b  push eax 
00583f7c  lea edx, [ebp - 0x1c] 
00583f7f  push edx 
00583f80  call edi 
00583f82  push eax 
00583f83  lea eax, [ebp - 0x44] 
00583f86  push eax 
00583f87  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00583f8d  add esp, 0x10 
00583f90  push eax 
00583f91  call dword ptr [0x5ea3d4] __vbaCastObjVar
00583f97  push eax 
00583f98  lea ecx, [ebp - 0x20] 
00583f9b  push ecx 
00583f9c  call edi 
00583f9e  mov ebx, eax 
00583fa0  lea eax, [ebp - 0x24] 
00583fa3  push eax 
00583fa4  lea ecx, [ebp - 0x54] 
00583fa7  push ecx 
00583fa8  mov dword ptr [ebp - 0x4c], 1 
00583faf  mov dword ptr [ebp - 0x54], 2 
00583fb6  mov edx, dword ptr [ebx] 
00583fb8  push ebx 
00583fb9  call dword ptr [edx + 0x24] 
00583fbc  test eax, eax 
00583fbe  jge 0x583fcf 
00583fc0  push 0x24 
00583fc2  push 0x40c928 
00583fc7  push ebx 
00583fc8  push eax 
00583fc9  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583fcf  mov eax, dword ptr [ebp - 0x24] 
00583fd2  mov edx, dword ptr [eax] 
00583fd4  lea ecx, [ebp - 0x28] 
00583fd7  push ecx 
00583fd8  push eax 
00583fd9  mov ebx, eax 
00583fdb  call dword ptr [edx + 0x34] 
00583fde  test eax, eax 
00583fe0  jge 0x583ff1 
00583fe2  push 0x34 
00583fe4  push 0x40c970 
00583fe9  push ebx 
00583fea  push eax 
00583feb  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583ff1  mov eax, dword ptr [ebp - 0x28] 
00583ff4  mov edx, dword ptr [ebp - 0xa0] 
00583ffa  push eax 
00583ffb  lea eax, [ebp - 0x34] 
00583ffe  mov dword ptr [ebp - 0x28], 0 
00584005  mov ebx, dword ptr [edx] 
00584007  push eax 
00584008  call edi 
0058400a  mov dword ptr [ebp - 0xf4], ebx 
00584010  mov ebx, dword ptr [ebp - 0xa0] 
00584016  mov ecx, dword ptr [ebp - 0xf4] 
0058401c  push eax 
0058401d  push ebx 
0058401e  call dword ptr [ecx + 0x5c] 
00584021  test eax, eax 
00584023  jge 0x584034 
00584025  push 0x5c 
00584027  push 0x40c980 
0058402c  push ebx 
0058402d  push eax 
0058402e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584034  lea edx, [ebp - 0x30] 
00584037  push edx 
00584038  lea eax, [ebp - 0x34] 
0058403b  push eax 
0058403c  lea ecx, [ebp - 0x2c] 
0058403f  push ecx 
00584040  lea edx, [ebp - 0x24] 
00584043  push edx 
00584044  lea eax, [ebp - 0x20] 
00584047  push eax 
00584048  lea ecx, [ebp - 0x1c] 
0058404b  push ecx 
0058404c  push 6 
0058404e  call dword ptr [0x5ea300] __vbaFreeObjList
00584054  add esp, 0x1c 
00584057  lea edx, [ebp - 0x54] 
0058405a  push edx 
0058405b  lea eax, [ebp - 0x44] 
0058405e  push eax 
0058405f  push 2 
00584061  call dword ptr [0x5ea2f0] __vbaFreeVarList
00584067  mov ecx, dword ptr [esi] 
00584069  add esp, 0xc 
0058406c  push esi 
0058406d  call dword ptr [ecx + 0x318] 
00584073  push eax 
00584074  lea edx, [ebp - 0x2c] 
00584077  push edx 
00584078  call edi 
0058407a  lea ecx, [ebp - 0x30] 
0058407d  push ecx 
0058407e  mov ebx, eax 
00584080  mov eax, dword ptr [ebx] 
00584082  push 3 
00584084  push ebx 
00584085  call dword ptr [eax + 0x40] 
00584088  test eax, eax 
0058408a  jge 0x58409b 
0058408c  push 0x40 
0058408e  push 0x40dadc 
00584093  push ebx 
00584094  push eax 
00584095  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058409b  mov edx, dword ptr [ebp - 0x30] 
0058409e  mov eax, dword ptr [esi] 
005840a0  push 0x40c928 
005840a5  push 0 
005840a7  push 4 
005840a9  push esi 
005840aa  mov dword ptr [ebp - 0xa0], edx 
005840b0  call dword ptr [eax + 0x344] 
005840b6  push eax 
005840b7  lea ecx, [ebp - 0x1c] 
005840ba  push ecx 
005840bb  call edi 
005840bd  push eax 
005840be  lea edx, [ebp - 0x44] 
005840c1  push edx 
005840c2  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005840c8  add esp, 0x10 
005840cb  push eax 
005840cc  call dword ptr [0x5ea3d4] __vbaCastObjVar
005840d2  push eax 
005840d3  lea eax, [ebp - 0x20] 
005840d6  push eax 
005840d7  call edi 
005840d9  mov ebx, eax 
005840db  lea edx, [ebp - 0x24] 
005840de  push edx 
005840df  lea eax, [ebp - 0x54] 
005840e2  push eax 
005840e3  mov dword ptr [ebp - 0x4c], 1 
005840ea  mov dword ptr [ebp - 0x54], 2 
005840f1  mov ecx, dword ptr [ebx] 
005840f3  push ebx 
005840f4  call dword ptr [ecx + 0x24] 
005840f7  test eax, eax 
005840f9  jge 0x58410a 
005840fb  push 0x24 
005840fd  push 0x40c928 
00584102  push ebx 
00584103  push eax 
00584104  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058410a  mov eax, dword ptr [ebp - 0x24] 
0058410d  mov ecx, dword ptr [eax] 
0058410f  lea edx, [ebp - 0x28] 
00584112  push edx 
00584113  push eax 
00584114  mov ebx, eax 
00584116  call dword ptr [ecx + 0x34] 
00584119  test eax, eax 
0058411b  jge 0x58412c 
0058411d  push 0x34 
0058411f  push 0x40c970 
00584124  push ebx 
00584125  push eax 
00584126  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058412c  mov eax, dword ptr [ebp - 0x28] 
0058412f  mov ecx, dword ptr [ebp - 0xa0] 
00584135  push eax 
00584136  lea edx, [ebp - 0x34] 
00584139  mov dword ptr [ebp - 0x28], 0 
00584140  mov ebx, dword ptr [ecx] 
00584142  push edx 
00584143  call edi 
00584145  push eax 
00584146  mov dword ptr [ebp - 0xf8], ebx 
0058414c  mov ebx, dword ptr [ebp - 0xa0] 
00584152  mov eax, dword ptr [ebp - 0xf8] 
00584158  push ebx 
00584159  call dword ptr [eax + 0x5c] 
0058415c  test eax, eax 
0058415e  jge 0x58416f 
00584160  push 0x5c 
00584162  push 0x40c980 
00584167  push ebx 
00584168  push eax 
00584169  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058416f  lea ecx, [ebp - 0x30] 
00584172  push ecx 
00584173  lea edx, [ebp - 0x34] 
00584176  push edx 
00584177  lea eax, [ebp - 0x2c] 
0058417a  push eax 
0058417b  lea ecx, [ebp - 0x24] 
0058417e  push ecx 
0058417f  lea edx, [ebp - 0x20] 
00584182  push edx 
00584183  lea eax, [ebp - 0x1c] 
00584186  push eax 
00584187  push 6 
00584189  call dword ptr [0x5ea300] __vbaFreeObjList
0058418f  add esp, 0x1c 
00584192  lea ecx, [ebp - 0x54] 
00584195  push ecx 
00584196  lea edx, [ebp - 0x44] 
00584199  push edx 
0058419a  push 2 
0058419c  call dword ptr [0x5ea2f0] __vbaFreeVarList
005841a2  mov eax, dword ptr [esi] 
005841a4  add esp, 0xc 
005841a7  push esi 
005841a8  call dword ptr [eax + 0x318] 
005841ae  push eax 
005841af  lea ecx, [ebp - 0x2c] 
005841b2  push ecx 
005841b3  call edi 
005841b5  mov ebx, eax 
005841b7  mov edx, dword ptr [ebx] 
005841b9  lea eax, [ebp - 0x30] 
005841bc  push eax 
005841bd  push 4 
005841bf  push ebx 
005841c0  call dword ptr [edx + 0x40] 
005841c3  test eax, eax 
005841c5  jge 0x5841d6 
005841c7  push 0x40 
005841c9  push 0x40dadc 
005841ce  push ebx 
005841cf  push eax 
005841d0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005841d6  mov ecx, dword ptr [esi] 
005841d8  mov ebx, dword ptr [ebp - 0x30] 
005841db  push 0x40c928 
005841e0  push 0 
005841e2  push 4 
005841e4  push esi 
005841e5  call dword ptr [ecx + 0x344] 
005841eb  push eax 
005841ec  lea edx, [ebp - 0x1c] 
005841ef  push edx 
005841f0  call edi 
005841f2  push eax 
005841f3  lea eax, [ebp - 0x44] 
005841f6  push eax 
005841f7  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005841fd  add esp, 0x10 
00584200  push eax 
00584201  call dword ptr [0x5ea3d4] __vbaCastObjVar
00584207  push eax 
00584208  lea ecx, [ebp - 0x20] 
0058420b  push ecx 
0058420c  call edi 
0058420e  mov esi, eax 
00584210  mov eax, 2 
00584215  mov dword ptr [ebp - 0x4c], eax 
00584218  mov dword ptr [ebp - 0x54], eax 
0058421b  jmp 0x584aef 
00584220  push 0x5e017c 
00584225  lea edx, [ebp - 0x74] 
00584228  push edx 
00584229  mov dword ptr [ebp - 0x6c], 1 
00584230  mov dword ptr [ebp - 0x74], 0x8002 
00584237  call dword ptr [0x5ea3c0] __vbaVarTstEq
0058423d  test ax, ax 
00584240  je 0x58424c 
00584242  mov edx, 0x40ff6c 
00584247  jmp 0x584b7e 
0058424c  mov ecx, dword ptr [esi] 
0058424e  push esi 
0058424f  call dword ptr [ecx + 0x320] 
00584255  push eax 
00584256  lea edx, [ebp - 0x1c] 
00584259  push edx 
0058425a  call edi 
0058425c  lea ecx, [ebp - 0x20] 
0058425f  push ecx 
00584260  mov ebx, eax 
00584262  mov eax, dword ptr [ebx] 
00584264  push 2 
00584266  push ebx 
00584267  call dword ptr [eax + 0x40] 
0058426a  test eax, eax 
0058426c  jge 0x58427d 
0058426e  push 0x40 
00584270  push 0x40dadc 
00584275  push ebx 
00584276  push eax 
00584277  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058427d  mov eax, dword ptr [ebp - 0x20] 
00584280  mov edx, dword ptr [eax] 
00584282  push -1 
00584284  push eax 
00584285  mov ebx, eax 
00584287  call dword ptr [edx + 0x8c] 
0058428d  test eax, eax 
0058428f  jge 0x5842a3 
00584291  push 0x8c 
00584296  push 0x40c980 
0058429b  push ebx 
0058429c  push eax 
0058429d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005842a3  lea eax, [ebp - 0x20] 
005842a6  push eax 
005842a7  lea ecx, [ebp - 0x1c] 
005842aa  push ecx 
005842ab  push 2 
005842ad  call dword ptr [0x5ea300] __vbaFreeObjList
005842b3  mov edx, dword ptr [esi] 
005842b5  add esp, 0xc 
005842b8  push esi 
005842b9  call dword ptr [edx + 0x318] 
005842bf  push eax 
005842c0  lea eax, [ebp - 0x1c] 
005842c3  push eax 
005842c4  call edi 
005842c6  lea edx, [ebp - 0x20] 
005842c9  push edx 
005842ca  mov ebx, eax 
005842cc  mov ecx, dword ptr [ebx] 
005842ce  push 7 
005842d0  push ebx 
005842d1  call dword ptr [ecx + 0x40] 
005842d4  test eax, eax 
005842d6  jge 0x5842e7 
005842d8  push 0x40 
005842da  push 0x40dadc 
005842df  push ebx 
005842e0  push eax 
005842e1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005842e7  mov eax, dword ptr [ebp - 0x20] 
005842ea  mov ecx, dword ptr [eax] 
005842ec  push -1 
005842ee  push eax 
005842ef  mov ebx, eax 
005842f1  call dword ptr [ecx + 0x8c] 
005842f7  test eax, eax 
005842f9  jge 0x58430d 
005842fb  push 0x8c 
00584300  push 0x40c980 
00584305  push ebx 
00584306  push eax 
00584307  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058430d  lea edx, [ebp - 0x20] 
00584310  push edx 
00584311  lea eax, [ebp - 0x1c] 
00584314  push eax 
00584315  push 2 
00584317  call dword ptr [0x5ea300] __vbaFreeObjList
0058431d  mov eax, dword ptr [0x5e0574] 
00584322  add esp, 0xc 
00584325  test eax, eax 
00584327  jne 0x584339 
00584329  push 0x5e0574 
0058432e  push 0x402f1c 
00584333  call dword ptr [0x5ea460] __vbaNew2
00584339  mov ebx, dword ptr [0x5e0574] 
0058433f  mov edx, 0x5e0438 
00584344  lea ecx, [ebp - 0x44] 
00584347  call dword ptr [0x5ea4d0] __vbaVarCopy
0058434d  mov ecx, dword ptr [ebx] 
0058434f  lea edx, [ebp - 0x44] 
00584352  push edx 
00584353  push ebx 
00584354  call dword ptr [ecx + 0x6fc] 
0058435a  test eax, eax 
0058435c  jge 0x584370 
0058435e  push 0x6fc 
00584363  push 0x40cbb8 
00584368  push ebx 
00584369  push eax 
0058436a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584370  lea ecx, [ebp - 0x44] 
00584373  call dword ptr [0x5ea2d8] __vbaFreeVar
00584379  cmp word ptr [esi + 0xce], 1 
00584381  jne 0x5844bf 
00584387  mov eax, dword ptr [esi] 
00584389  push esi 
0058438a  call dword ptr [eax + 0x318] 
00584390  push eax 
00584391  lea ecx, [ebp - 0x2c] 
00584394  push ecx 
00584395  call edi 
00584397  mov ebx, eax 
00584399  mov edx, dword ptr [ebx] 
0058439b  lea eax, [ebp - 0x30] 
0058439e  push eax 
0058439f  push 0 
005843a1  push ebx 
005843a2  call dword ptr [edx + 0x40] 
005843a5  test eax, eax 
005843a7  jge 0x5843b8 
005843a9  push 0x40 
005843ab  push 0x40dadc 
005843b0  push ebx 
005843b1  push eax 
005843b2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005843b8  mov ecx, dword ptr [ebp - 0x30] 
005843bb  mov edx, dword ptr [esi] 
005843bd  push 0x40c928 
005843c2  push 0 
005843c4  push 4 
005843c6  push esi 
005843c7  mov dword ptr [ebp - 0xa0], ecx 
005843cd  call dword ptr [edx + 0x344] 
005843d3  push eax 
005843d4  lea eax, [ebp - 0x1c] 
005843d7  push eax 
005843d8  call edi 
005843da  push eax 
005843db  lea ecx, [ebp - 0x44] 
005843de  push ecx 
005843df  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005843e5  add esp, 0x10 
005843e8  push eax 
005843e9  call dword ptr [0x5ea3d4] __vbaCastObjVar
005843ef  push eax 
005843f0  lea edx, [ebp - 0x20] 
005843f3  push edx 
005843f4  call edi 
005843f6  mov ebx, eax 
005843f8  lea ecx, [ebp - 0x24] 
005843fb  push ecx 
005843fc  mov eax, 2 
00584401  lea edx, [ebp - 0x54] 
00584404  push edx 
00584405  mov dword ptr [ebp - 0x4c], eax 
00584408  mov dword ptr [ebp - 0x54], eax 
0058440b  mov eax, dword ptr [ebx] 
0058440d  push ebx 
0058440e  call dword ptr [eax + 0x24] 
00584411  test eax, eax 
00584413  jge 0x584424 
00584415  push 0x24 
00584417  push 0x40c928 
0058441c  push ebx 
0058441d  push eax 
0058441e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584424  mov eax, dword ptr [ebp - 0x24] 
00584427  mov ecx, dword ptr [eax] 
00584429  lea edx, [ebp - 0x28] 
0058442c  push edx 
0058442d  push eax 
0058442e  mov ebx, eax 
00584430  call dword ptr [ecx + 0x34] 
00584433  test eax, eax 
00584435  jge 0x584446 
00584437  push 0x34 
00584439  push 0x40c970 
0058443e  push ebx 
0058443f  push eax 
00584440  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584446  mov eax, dword ptr [ebp - 0x28] 
00584449  mov ecx, dword ptr [ebp - 0xa0] 
0058444f  push eax 
00584450  lea edx, [ebp - 0x34] 
00584453  mov dword ptr [ebp - 0x28], 0 
0058445a  mov ebx, dword ptr [ecx] 
0058445c  push edx 
0058445d  call edi 
0058445f  push eax 
00584460  mov dword ptr [ebp - 0xfc], ebx 
00584466  mov ebx, dword ptr [ebp - 0xa0] 
0058446c  mov eax, dword ptr [ebp - 0xfc] 
00584472  push ebx 
00584473  call dword ptr [eax + 0x5c] 
00584476  test eax, eax 
00584478  jge 0x584489 
0058447a  push 0x5c 
0058447c  push 0x40c980 
00584481  push ebx 
00584482  push eax 
00584483  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584489  lea ecx, [ebp - 0x30] 
0058448c  push ecx 
0058448d  lea edx, [ebp - 0x34] 
00584490  push edx 
00584491  lea eax, [ebp - 0x2c] 
00584494  push eax 
00584495  lea ecx, [ebp - 0x24] 
00584498  push ecx 
00584499  lea edx, [ebp - 0x20] 
0058449c  push edx 
0058449d  lea eax, [ebp - 0x1c] 
005844a0  push eax 
005844a1  push 6 
005844a3  call dword ptr [0x5ea300] __vbaFreeObjList
005844a9  add esp, 0x1c 
005844ac  lea ecx, [ebp - 0x54] 
005844af  push ecx 
005844b0  lea edx, [ebp - 0x44] 
005844b3  push edx 
005844b4  push 2 
005844b6  call dword ptr [0x5ea2f0] __vbaFreeVarList
005844bc  add esp, 0xc 
005844bf  cmp word ptr [esi + 0xce], 2 
005844c7  jne 0x5846f2 
005844cd  mov eax, dword ptr [esi] 
005844cf  push esi 
005844d0  call dword ptr [eax + 0x318] 
005844d6  push eax 
005844d7  lea ecx, [ebp - 0x2c] 
005844da  push ecx 
005844db  call edi 
005844dd  mov ebx, eax 
005844df  mov edx, dword ptr [ebx] 
005844e1  lea eax, [ebp - 0x30] 
005844e4  push eax 
005844e5  push 3 
005844e7  push ebx 
005844e8  call dword ptr [edx + 0x40] 
005844eb  test eax, eax 
005844ed  jge 0x5844fe 
005844ef  push 0x40 
005844f1  push 0x40dadc 
005844f6  push ebx 
005844f7  push eax 
005844f8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005844fe  mov ecx, dword ptr [esi] 
00584500  mov ebx, dword ptr [ebp - 0x30] 
00584503  push 0x40c928 
00584508  push 0 
0058450a  push 4 
0058450c  push esi 
0058450d  call dword ptr [ecx + 0x344] 
00584513  push eax 
00584514  lea edx, [ebp - 0x1c] 
00584517  push edx 
00584518  call edi 
0058451a  push eax 
0058451b  lea eax, [ebp - 0x44] 
0058451e  push eax 
0058451f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00584525  add esp, 0x10 
00584528  push eax 
00584529  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058452f  push eax 
00584530  lea ecx, [ebp - 0x20] 
00584533  push ecx 
00584534  call edi 
00584536  mov esi, eax 
00584538  lea eax, [ebp - 0x24] 
0058453b  push eax 
0058453c  lea ecx, [ebp - 0x54] 
0058453f  push ecx 
00584540  mov dword ptr [ebp - 0x4c], 1 
00584547  mov dword ptr [ebp - 0x54], 2 
0058454e  mov edx, dword ptr [esi] 
00584550  push esi 
00584551  call dword ptr [edx + 0x24] 
00584554  test eax, eax 
00584556  jge 0x584567 
00584558  push 0x24 
0058455a  push 0x40c928 
0058455f  push esi 
00584560  push eax 
00584561  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584567  mov eax, dword ptr [ebp - 0x24] 
0058456a  mov edx, dword ptr [eax] 
0058456c  lea ecx, [ebp - 0x28] 
0058456f  push ecx 
00584570  push eax 
00584571  mov esi, eax 
00584573  call dword ptr [edx + 0x34] 
00584576  test eax, eax 
00584578  jge 0x584589 
0058457a  push 0x34 
0058457c  push 0x40c970 
00584581  push esi 
00584582  push eax 
00584583  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584589  mov eax, dword ptr [ebp - 0x28] 
0058458c  push eax 
0058458d  lea edx, [ebp - 0x34] 
00584590  mov dword ptr [ebp - 0x28], 0 
00584597  mov esi, dword ptr [ebx] 
00584599  push edx 
0058459a  call edi 
0058459c  push eax 
0058459d  push ebx 
0058459e  call dword ptr [esi + 0x5c] 
005845a1  test eax, eax 
005845a3  jge 0x5845b4 
005845a5  push 0x5c 
005845a7  push 0x40c980 
005845ac  push ebx 
005845ad  push eax 
005845ae  call dword ptr [0x5ea324] __vbaHresultCheckObj
005845b4  lea eax, [ebp - 0x30] 
005845b7  push eax 
005845b8  lea ecx, [ebp - 0x34] 
005845bb  push ecx 
005845bc  lea edx, [ebp - 0x2c] 
005845bf  push edx 
005845c0  lea eax, [ebp - 0x24] 
005845c3  push eax 
005845c4  lea ecx, [ebp - 0x20] 
005845c7  push ecx 
005845c8  lea edx, [ebp - 0x1c] 
005845cb  push edx 
005845cc  push 6 
005845ce  call dword ptr [0x5ea300] __vbaFreeObjList
005845d4  add esp, 0x1c 
005845d7  lea eax, [ebp - 0x54] 
005845da  push eax 
005845db  lea ecx, [ebp - 0x44] 
005845de  push ecx 
005845df  push 2 
005845e1  call dword ptr [0x5ea2f0] __vbaFreeVarList
005845e7  mov eax, dword ptr [0x5e0588] 
005845ec  add esp, 0xc 
005845ef  test eax, eax 
005845f1  jne 0x584603 
005845f3  push 0x5e0588 
005845f8  push 0x4090f8 
005845fd  call dword ptr [0x5ea460] __vbaNew2
00584603  mov esi, dword ptr [0x5e0588] 
00584609  mov edx, dword ptr [esi] 
0058460b  lea eax, [ebp - 0x44] 
0058460e  push eax 
0058460f  push esi 
00584610  call dword ptr [edx + 0x754] 
00584616  test eax, eax 
00584618  jge 0x58462c 
0058461a  push 0x754 
0058461f  push 0x40cc9c 
00584624  push esi 
00584625  push eax 
00584626  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058462c  lea ecx, [ebp - 0x44] 
0058462f  push ecx 
00584630  call dword ptr [0x5ea2e8] __vbaStrVarMove
00584636  mov dword ptr [ebp - 0x4c], eax 
00584639  mov eax, 8 
0058463e  mov dword ptr [ebp - 0x54], eax 
00584641  mov dword ptr [ebp - 0x74], eax 
00584644  mov eax, dword ptr [0x5e0588] 
00584649  xor esi, esi 
0058464b  test eax, eax 
0058464d  mov dword ptr [ebp - 0x6c], 0x40ff38 
00584654  mov ebx, 3 
00584659  jne 0x584670 
0058465b  push 0x5e0588 
00584660  push 0x4090f8 
00584665  call dword ptr [0x5ea460] __vbaNew2
0058466b  mov eax, dword ptr [0x5e0588] 
00584670  mov ecx, dword ptr [ebp - 0x54] 
00584673  sub esp, 0x10 
00584676  mov edx, esp 
00584678  mov dword ptr [edx], ecx 
0058467a  mov ecx, dword ptr [ebp - 0x50] 
0058467d  mov dword ptr [edx + 4], ecx 
00584680  mov ecx, dword ptr [ebp - 0x4c] 
00584683  mov dword ptr [edx + 8], ecx 
00584686  mov ecx, dword ptr [ebp - 0x48] 
00584689  mov dword ptr [edx + 0xc], ecx 
0058468c  mov ecx, dword ptr [ebp - 0x74] 
0058468f  sub esp, 0x10 
00584692  mov edx, esp 
00584694  mov dword ptr [edx], ecx 
00584696  mov ecx, dword ptr [ebp - 0x70] 
00584699  mov dword ptr [edx + 4], ecx 
0058469c  mov ecx, dword ptr [ebp - 0x6c] 
0058469f  mov dword ptr [edx + 8], ecx 
005846a2  mov ecx, dword ptr [ebp - 0x68] 
005846a5  mov dword ptr [edx + 0xc], ecx 
005846a8  mov ecx, dword ptr [ebp - 0x80] 
005846ab  sub esp, 0x10 
005846ae  mov edx, esp 
005846b0  mov dword ptr [edx], ebx 
005846b2  mov dword ptr [edx + 4], ecx 
005846b5  mov ecx, dword ptr [ebp - 0x78] 
005846b8  push 3 
005846ba  mov dword ptr [edx + 8], esi 
005846bd  push 0x1d 
005846bf  mov dword ptr [edx + 0xc], ecx 
005846c2  mov edx, dword ptr [eax] 
005846c4  push eax 
005846c5  call dword ptr [edx + 0x34c] 
005846cb  push eax 
005846cc  lea eax, [ebp - 0x1c] 
005846cf  push eax 
005846d0  call edi 
005846d2  push eax 
005846d3  call dword ptr [0x5ea2e4] __vbaLateIdCall
005846d9  add esp, 0x3c 
005846dc  lea ecx, [ebp - 0x1c] 
005846df  call dword ptr [0x5ea514] __vbaFreeObj
005846e5  lea ecx, [ebp - 0x54] 
005846e8  push ecx 
005846e9  lea edx, [ebp - 0x44] 
005846ec  push edx 
005846ed  jmp 0x585410 
005846f2  mov eax, dword ptr [0x5e0588] 
005846f7  test eax, eax 
005846f9  jne 0x58470b 
005846fb  push 0x5e0588 
00584700  push 0x4090f8 
00584705  call dword ptr [0x5ea460] __vbaNew2
0058470b  mov ebx, dword ptr [0x5e0588] 
00584711  mov eax, dword ptr [ebx] 
00584713  lea ecx, [ebp - 0x44] 
00584716  push ecx 
00584717  push ebx 
00584718  call dword ptr [eax + 0x754] 
0058471e  test eax, eax 
00584720  jge 0x584734 
00584722  push 0x754 
00584727  push 0x40cc9c 
0058472c  push ebx 
0058472d  push eax 
0058472e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584734  lea edx, [ebp - 0x44] 
00584737  push edx 
00584738  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058473e  mov dword ptr [ebp - 0x4c], eax 
00584741  mov eax, 8 
00584746  mov dword ptr [ebp - 0x54], eax 
00584749  mov dword ptr [ebp - 0x74], eax 
0058474c  mov eax, dword ptr [0x5e0588] 
00584751  test eax, eax 
00584753  mov dword ptr [ebp - 0x6c], 0x40ff38 
0058475a  mov ebx, 2 
0058475f  jne 0x584776 
00584761  push 0x5e0588 
00584766  push 0x4090f8 
0058476b  call dword ptr [0x5ea460] __vbaNew2
00584771  mov eax, dword ptr [0x5e0588] 
00584776  mov edx, dword ptr [ebp - 0x54] 
00584779  sub esp, 0x10 
0058477c  mov ecx, esp 
0058477e  mov dword ptr [ecx], edx 
00584780  mov edx, dword ptr [ebp - 0x50] 
00584783  mov dword ptr [ecx + 4], edx 
00584786  mov edx, dword ptr [ebp - 0x4c] 
00584789  mov dword ptr [ecx + 8], edx 
0058478c  mov edx, dword ptr [ebp - 0x48] 
0058478f  mov dword ptr [ecx + 0xc], edx 
00584792  mov edx, dword ptr [ebp - 0x74] 
00584795  sub esp, 0x10 
00584798  mov ecx, esp 
0058479a  mov dword ptr [ecx], edx 
0058479c  mov edx, dword ptr [ebp - 0x70] 
0058479f  mov dword ptr [ecx + 4], edx 
005847a2  mov edx, dword ptr [ebp - 0x6c] 
005847a5  mov dword ptr [ecx + 8], edx 
005847a8  mov edx, dword ptr [ebp - 0x68] 
005847ab  mov dword ptr [ecx + 0xc], edx 
005847ae  sub esp, 0x10 
005847b1  mov edx, esp 
005847b3  mov ecx, 3 
005847b8  mov dword ptr [edx], ecx 
005847ba  mov ecx, dword ptr [ebp - 0x80] 
005847bd  mov dword ptr [edx + 4], ecx 
005847c0  mov ecx, dword ptr [ebp - 0x78] 
005847c3  push 3 
005847c5  mov dword ptr [edx + 8], ebx 
005847c8  push 0x1d 
005847ca  mov dword ptr [edx + 0xc], ecx 
005847cd  mov edx, dword ptr [eax] 
005847cf  push eax 
005847d0  call dword ptr [edx + 0x34c] 
005847d6  push eax 
005847d7  lea eax, [ebp - 0x1c] 
005847da  push eax 
005847db  call edi 
005847dd  push eax 
005847de  call dword ptr [0x5ea2e4] __vbaLateIdCall
005847e4  add esp, 0x3c 
005847e7  lea ecx, [ebp - 0x1c] 
005847ea  call dword ptr [0x5ea514] __vbaFreeObj
005847f0  lea ecx, [ebp - 0x54] 
005847f3  push ecx 
005847f4  lea edx, [ebp - 0x44] 
005847f7  push edx 
005847f8  push 2 
005847fa  call dword ptr [0x5ea2f0] __vbaFreeVarList
00584800  mov eax, dword ptr [esi] 
00584802  add esp, 0xc 
00584805  push esi 
00584806  call dword ptr [eax + 0x318] 
0058480c  push eax 
0058480d  lea ecx, [ebp - 0x2c] 
00584810  push ecx 
00584811  call edi 
00584813  mov ebx, eax 
00584815  mov edx, dword ptr [ebx] 
00584817  lea eax, [ebp - 0x30] 
0058481a  push eax 
0058481b  push 2 
0058481d  push ebx 
0058481e  call dword ptr [edx + 0x40] 
00584821  test eax, eax 
00584823  jge 0x584834 
00584825  push 0x40 
00584827  push 0x40dadc 
0058482c  push ebx 
0058482d  push eax 
0058482e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584834  mov ecx, dword ptr [ebp - 0x30] 
00584837  mov edx, dword ptr [esi] 
00584839  push 0x40c928 
0058483e  push 0 
00584840  push 4 
00584842  push esi 
00584843  mov dword ptr [ebp - 0xa0], ecx 
00584849  call dword ptr [edx + 0x344] 
0058484f  push eax 
00584850  lea eax, [ebp - 0x1c] 
00584853  push eax 
00584854  call edi 
00584856  push eax 
00584857  lea ecx, [ebp - 0x44] 
0058485a  push ecx 
0058485b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00584861  add esp, 0x10 
00584864  push eax 
00584865  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058486b  push eax 
0058486c  lea edx, [ebp - 0x20] 
0058486f  push edx 
00584870  call edi 
00584872  lea ecx, [ebp - 0x24] 
00584875  push ecx 
00584876  lea edx, [ebp - 0x54] 
00584879  mov ebx, eax 
0058487b  push edx 
0058487c  mov dword ptr [ebp - 0x4c], 1 
00584883  mov dword ptr [ebp - 0x54], 2 
0058488a  mov eax, dword ptr [ebx] 
0058488c  push ebx 
0058488d  call dword ptr [eax + 0x24] 
00584890  test eax, eax 
00584892  jge 0x5848a3 
00584894  push 0x24 
00584896  push 0x40c928 
0058489b  push ebx 
0058489c  push eax 
0058489d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005848a3  mov eax, dword ptr [ebp - 0x24] 
005848a6  mov ecx, dword ptr [eax] 
005848a8  lea edx, [ebp - 0x28] 
005848ab  push edx 
005848ac  push eax 
005848ad  mov ebx, eax 
005848af  call dword ptr [ecx + 0x34] 
005848b2  test eax, eax 
005848b4  jge 0x5848c5 
005848b6  push 0x34 
005848b8  push 0x40c970 
005848bd  push ebx 
005848be  push eax 
005848bf  call dword ptr [0x5ea324] __vbaHresultCheckObj
005848c5  mov eax, dword ptr [ebp - 0x28] 
005848c8  mov ecx, dword ptr [ebp - 0xa0] 
005848ce  push eax 
005848cf  lea edx, [ebp - 0x34] 
005848d2  mov dword ptr [ebp - 0x28], 0 
005848d9  mov ebx, dword ptr [ecx] 
005848db  push edx 
005848dc  call edi 
005848de  push eax 
005848df  mov dword ptr [ebp - 0x100], ebx 
005848e5  mov ebx, dword ptr [ebp - 0xa0] 
005848eb  mov eax, dword ptr [ebp - 0x100] 
005848f1  push ebx 
005848f2  call dword ptr [eax + 0x5c] 
005848f5  test eax, eax 
005848f7  jge 0x584908 
005848f9  push 0x5c 
005848fb  push 0x40c980 
00584900  push ebx 
00584901  push eax 
00584902  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584908  lea ecx, [ebp - 0x30] 
0058490b  push ecx 
0058490c  lea edx, [ebp - 0x34] 
0058490f  push edx 
00584910  lea eax, [ebp - 0x2c] 
00584913  push eax 
00584914  lea ecx, [ebp - 0x24] 
00584917  push ecx 
00584918  lea edx, [ebp - 0x20] 
0058491b  push edx 
0058491c  lea eax, [ebp - 0x1c] 
0058491f  push eax 
00584920  push 6 
00584922  call dword ptr [0x5ea300] __vbaFreeObjList
00584928  add esp, 0x1c 
0058492b  lea ecx, [ebp - 0x54] 
0058492e  push ecx 
0058492f  lea edx, [ebp - 0x44] 
00584932  push edx 
00584933  push 2 
00584935  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058493b  mov eax, dword ptr [esi] 
0058493d  add esp, 0xc 
00584940  push esi 
00584941  call dword ptr [eax + 0x318] 
00584947  push eax 
00584948  lea ecx, [ebp - 0x2c] 
0058494b  push ecx 
0058494c  call edi 
0058494e  mov ebx, eax 
00584950  mov edx, dword ptr [ebx] 
00584952  lea eax, [ebp - 0x30] 
00584955  push eax 
00584956  push 3 
00584958  push ebx 
00584959  call dword ptr [edx + 0x40] 
0058495c  test eax, eax 
0058495e  jge 0x58496f 
00584960  push 0x40 
00584962  push 0x40dadc 
00584967  push ebx 
00584968  push eax 
00584969  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058496f  mov ecx, dword ptr [ebp - 0x30] 
00584972  mov edx, dword ptr [esi] 
00584974  push 0x40c928 
00584979  push 0 
0058497b  push 4 
0058497d  push esi 
0058497e  mov dword ptr [ebp - 0xa0], ecx 
00584984  call dword ptr [edx + 0x344] 
0058498a  push eax 
0058498b  lea eax, [ebp - 0x1c] 
0058498e  push eax 
0058498f  call edi 
00584991  push eax 
00584992  lea ecx, [ebp - 0x44] 
00584995  push ecx 
00584996  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058499c  add esp, 0x10 
0058499f  push eax 
005849a0  call dword ptr [0x5ea3d4] __vbaCastObjVar
005849a6  push eax 
005849a7  lea edx, [ebp - 0x20] 
005849aa  push edx 
005849ab  call edi 
005849ad  mov ebx, eax 
005849af  lea ecx, [ebp - 0x24] 
005849b2  push ecx 
005849b3  mov eax, 2 
005849b8  lea edx, [ebp - 0x54] 
005849bb  push edx 
005849bc  mov dword ptr [ebp - 0x4c], eax 
005849bf  mov dword ptr [ebp - 0x54], eax 
005849c2  mov eax, dword ptr [ebx] 
005849c4  push ebx 
005849c5  call dword ptr [eax + 0x24] 
005849c8  test eax, eax 
005849ca  jge 0x5849db 
005849cc  push 0x24 
005849ce  push 0x40c928 
005849d3  push ebx 
005849d4  push eax 
005849d5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005849db  mov eax, dword ptr [ebp - 0x24] 
005849de  mov ecx, dword ptr [eax] 
005849e0  lea edx, [ebp - 0x28] 
005849e3  push edx 
005849e4  push eax 
005849e5  mov ebx, eax 
005849e7  call dword ptr [ecx + 0x34] 
005849ea  test eax, eax 
005849ec  jge 0x5849fd 
005849ee  push 0x34 
005849f0  push 0x40c970 
005849f5  push ebx 
005849f6  push eax 
005849f7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005849fd  mov eax, dword ptr [ebp - 0x28] 
00584a00  mov ecx, dword ptr [ebp - 0xa0] 
00584a06  push eax 
00584a07  lea edx, [ebp - 0x34] 
00584a0a  mov dword ptr [ebp - 0x28], 0 
00584a11  mov ebx, dword ptr [ecx] 
00584a13  push edx 
00584a14  call edi 
00584a16  push eax 
00584a17  mov dword ptr [ebp - 0x104], ebx 
00584a1d  mov ebx, dword ptr [ebp - 0xa0] 
00584a23  mov eax, dword ptr [ebp - 0x104] 
00584a29  push ebx 
00584a2a  call dword ptr [eax + 0x5c] 
00584a2d  test eax, eax 
00584a2f  jge 0x584a40 
00584a31  push 0x5c 
00584a33  push 0x40c980 
00584a38  push ebx 
00584a39  push eax 
00584a3a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584a40  lea ecx, [ebp - 0x30] 
00584a43  push ecx 
00584a44  lea edx, [ebp - 0x34] 
00584a47  push edx 
00584a48  lea eax, [ebp - 0x2c] 
00584a4b  push eax 
00584a4c  lea ecx, [ebp - 0x24] 
00584a4f  push ecx 
00584a50  lea edx, [ebp - 0x20] 
00584a53  push edx 
00584a54  lea eax, [ebp - 0x1c] 
00584a57  push eax 
00584a58  push 6 
00584a5a  call dword ptr [0x5ea300] __vbaFreeObjList
00584a60  add esp, 0x1c 
00584a63  lea ecx, [ebp - 0x54] 
00584a66  push ecx 
00584a67  lea edx, [ebp - 0x44] 
00584a6a  push edx 
00584a6b  push 2 
00584a6d  call dword ptr [0x5ea2f0] __vbaFreeVarList
00584a73  mov eax, dword ptr [esi] 
00584a75  add esp, 0xc 
00584a78  push esi 
00584a79  call dword ptr [eax + 0x318] 
00584a7f  push eax 
00584a80  lea ecx, [ebp - 0x2c] 
00584a83  push ecx 
00584a84  call edi 
00584a86  mov ebx, eax 
00584a88  mov edx, dword ptr [ebx] 
00584a8a  lea eax, [ebp - 0x30] 
00584a8d  push eax 
00584a8e  push 4 
00584a90  push ebx 
00584a91  call dword ptr [edx + 0x40] 
00584a94  test eax, eax 
00584a96  jge 0x584aa7 
00584a98  push 0x40 
00584a9a  push 0x40dadc 
00584a9f  push ebx 
00584aa0  push eax 
00584aa1  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584aa7  mov ecx, dword ptr [esi] 
00584aa9  mov ebx, dword ptr [ebp - 0x30] 
00584aac  push 0x40c928 
00584ab1  push 0 
00584ab3  push 4 
00584ab5  push esi 
00584ab6  call dword ptr [ecx + 0x344] 
00584abc  push eax 
00584abd  lea edx, [ebp - 0x1c] 
00584ac0  push edx 
00584ac1  call edi 
00584ac3  push eax 
00584ac4  lea eax, [ebp - 0x44] 
00584ac7  push eax 
00584ac8  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00584ace  add esp, 0x10 
00584ad1  push eax 
00584ad2  call dword ptr [0x5ea3d4] __vbaCastObjVar
00584ad8  push eax 
00584ad9  lea ecx, [ebp - 0x20] 
00584adc  push ecx 
00584add  call edi 
00584adf  mov esi, eax 
00584ae1  mov dword ptr [ebp - 0x4c], 1 
00584ae8  mov dword ptr [ebp - 0x54], 2 
00584aef  mov edx, dword ptr [esi] 
00584af1  lea eax, [ebp - 0x24] 
00584af4  push eax 
00584af5  lea ecx, [ebp - 0x54] 
00584af8  push ecx 
00584af9  push esi 
00584afa  call dword ptr [edx + 0x24] 
00584afd  test eax, eax 
00584aff  jge 0x584b10 
00584b01  push 0x24 
00584b03  push 0x40c928 
00584b08  push esi 
00584b09  push eax 
00584b0a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584b10  mov eax, dword ptr [ebp - 0x24] 
00584b13  mov edx, dword ptr [eax] 
00584b15  lea ecx, [ebp - 0x28] 
00584b18  push ecx 
00584b19  push eax 
00584b1a  mov esi, eax 
00584b1c  call dword ptr [edx + 0x34] 
00584b1f  test eax, eax 
00584b21  jge 0x584b32 
00584b23  push 0x34 
00584b25  push 0x40c970 
00584b2a  push esi 
00584b2b  push eax 
00584b2c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584b32  mov eax, dword ptr [ebp - 0x28] 
00584b35  push eax 
00584b36  lea edx, [ebp - 0x34] 
00584b39  mov dword ptr [ebp - 0x28], 0 
00584b40  mov esi, dword ptr [ebx] 
00584b42  push edx 
00584b43  call edi 
00584b45  push eax 
00584b46  push ebx 
00584b47  call dword ptr [esi + 0x5c] 
00584b4a  test eax, eax 
00584b4c  jge 0x5853e5 
00584b52  jmp 0x5853d6 
00584b57  push 0x5e017c 
00584b5c  lea edx, [ebp - 0x74] 
00584b5f  push edx 
00584b60  mov dword ptr [ebp - 0x6c], 1 
00584b67  mov dword ptr [ebp - 0x74], 0x8002 
00584b6e  call dword ptr [0x5ea3c0] __vbaVarTstEq
00584b74  test ax, ax 
00584b77  je 0x584b9e 
00584b79  mov edx, 0x40ff48 
00584b7e  lea ecx, [ebp - 0x18] 
00584b81  call dword ptr [0x5ea474] __vbaStrCopy
00584b87  lea eax, [ebp - 0x18] 
00584b8a  push eax 
00584b8b  call 0x5b0550 
00584b90  lea ecx, [ebp - 0x18] 
00584b93  call dword ptr [0x5ea510] __vbaFreeStr
00584b99  jmp 0x58541d 
00584b9e  cmp dword ptr [0x5e0574], ebx 
00584ba4  jne 0x584bb6 
00584ba6  push 0x5e0574 
00584bab  push 0x402f1c 
00584bb0  call dword ptr [0x5ea460] __vbaNew2
00584bb6  mov ebx, dword ptr [0x5e0574] 
00584bbc  mov edx, 0x5e0438 
00584bc1  lea ecx, [ebp - 0x44] 
00584bc4  call dword ptr [0x5ea4d0] __vbaVarCopy
00584bca  mov ecx, dword ptr [ebx] 
00584bcc  lea edx, [ebp - 0x44] 
00584bcf  push edx 
00584bd0  push ebx 
00584bd1  call dword ptr [ecx + 0x6fc] 
00584bd7  test eax, eax 
00584bd9  jge 0x584bed 
00584bdb  push 0x6fc 
00584be0  push 0x40cbb8 
00584be5  push ebx 
00584be6  push eax 
00584be7  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584bed  lea ecx, [ebp - 0x44] 
00584bf0  call dword ptr [0x5ea2d8] __vbaFreeVar
00584bf6  mov eax, dword ptr [0x5e0588] 
00584bfb  test eax, eax 
00584bfd  jne 0x584c0f 
00584bff  push 0x5e0588 
00584c04  push 0x4090f8 
00584c09  call dword ptr [0x5ea460] __vbaNew2
00584c0f  mov ebx, dword ptr [0x5e0588] 
00584c15  mov eax, dword ptr [ebx] 
00584c17  lea ecx, [ebp - 0x44] 
00584c1a  push ecx 
00584c1b  push ebx 
00584c1c  call dword ptr [eax + 0x754] 
00584c22  test eax, eax 
00584c24  jge 0x584c38 
00584c26  push 0x754 
00584c2b  push 0x40cc9c 
00584c30  push ebx 
00584c31  push eax 
00584c32  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584c38  lea edx, [ebp - 0x44] 
00584c3b  push edx 
00584c3c  call dword ptr [0x5ea2e8] __vbaStrVarMove
00584c42  mov dword ptr [ebp - 0x4c], eax 
00584c45  mov eax, 8 
00584c4a  mov dword ptr [ebp - 0x54], eax 
00584c4d  mov dword ptr [ebp - 0x74], eax 
00584c50  mov eax, dword ptr [0x5e0588] 
00584c55  xor ebx, ebx 
00584c57  test eax, eax 
00584c59  mov dword ptr [ebp - 0x6c], 0x40ff58 
00584c60  jne 0x584c77 
00584c62  push 0x5e0588 
00584c67  push 0x4090f8 
00584c6c  call dword ptr [0x5ea460] __vbaNew2
00584c72  mov eax, dword ptr [0x5e0588] 
00584c77  mov edx, dword ptr [ebp - 0x54] 
00584c7a  sub esp, 0x10 
00584c7d  mov ecx, esp 
00584c7f  mov dword ptr [ecx], edx 
00584c81  mov edx, dword ptr [ebp - 0x50] 
00584c84  mov dword ptr [ecx + 4], edx 
00584c87  mov edx, dword ptr [ebp - 0x4c] 
00584c8a  mov dword ptr [ecx + 8], edx 
00584c8d  mov edx, dword ptr [ebp - 0x48] 
00584c90  mov dword ptr [ecx + 0xc], edx 
00584c93  mov edx, dword ptr [ebp - 0x74] 
00584c96  sub esp, 0x10 
00584c99  mov ecx, esp 
00584c9b  mov dword ptr [ecx], edx 
00584c9d  mov edx, dword ptr [ebp - 0x70] 
00584ca0  mov dword ptr [ecx + 4], edx 
00584ca3  mov edx, dword ptr [ebp - 0x6c] 
00584ca6  mov dword ptr [ecx + 8], edx 
00584ca9  mov edx, dword ptr [ebp - 0x68] 
00584cac  mov dword ptr [ecx + 0xc], edx 
00584caf  sub esp, 0x10 
00584cb2  mov edx, esp 
00584cb4  mov ecx, 0xb 
00584cb9  mov dword ptr [edx], ecx 
00584cbb  mov ecx, dword ptr [ebp - 0x80] 
00584cbe  mov dword ptr [edx + 4], ecx 
00584cc1  mov ecx, dword ptr [ebp - 0x78] 
00584cc4  push 3 
00584cc6  mov dword ptr [edx + 8], ebx 
00584cc9  push 0x23 
00584ccb  mov dword ptr [edx + 0xc], ecx 
00584cce  mov edx, dword ptr [eax] 
00584cd0  push eax 
00584cd1  call dword ptr [edx + 0x34c] 
00584cd7  push eax 
00584cd8  lea eax, [ebp - 0x1c] 
00584cdb  push eax 
00584cdc  call edi 
00584cde  push eax 
00584cdf  call dword ptr [0x5ea2e4] __vbaLateIdCall
00584ce5  add esp, 0x3c 
00584ce8  lea ecx, [ebp - 0x1c] 
00584ceb  call dword ptr [0x5ea514] __vbaFreeObj
00584cf1  lea ecx, [ebp - 0x54] 
00584cf4  push ecx 
00584cf5  lea edx, [ebp - 0x44] 
00584cf8  push edx 
00584cf9  push 2 
00584cfb  call dword ptr [0x5ea2f0] __vbaFreeVarList
00584d01  mov eax, dword ptr [esi] 
00584d03  add esp, 0xc 
00584d06  push esi 
00584d07  call dword ptr [eax + 0x318] 
00584d0d  push eax 
00584d0e  lea ecx, [ebp - 0x2c] 
00584d11  push ecx 
00584d12  call edi 
00584d14  mov ebx, eax 
00584d16  mov edx, dword ptr [ebx] 
00584d18  lea eax, [ebp - 0x30] 
00584d1b  push eax 
00584d1c  push 0 
00584d1e  push ebx 
00584d1f  call dword ptr [edx + 0x40] 
00584d22  test eax, eax 
00584d24  jge 0x584d35 
00584d26  push 0x40 
00584d28  push 0x40dadc 
00584d2d  push ebx 
00584d2e  push eax 
00584d2f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584d35  mov ecx, dword ptr [ebp - 0x30] 
00584d38  mov edx, dword ptr [esi] 
00584d3a  push 0x40c928 
00584d3f  push 0 
00584d41  push 4 
00584d43  push esi 
00584d44  mov dword ptr [ebp - 0xa0], ecx 
00584d4a  call dword ptr [edx + 0x344] 
00584d50  push eax 
00584d51  lea eax, [ebp - 0x1c] 
00584d54  push eax 
00584d55  call edi 
00584d57  push eax 
00584d58  lea ecx, [ebp - 0x44] 
00584d5b  push ecx 
00584d5c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00584d62  add esp, 0x10 
00584d65  push eax 
00584d66  call dword ptr [0x5ea3d4] __vbaCastObjVar
00584d6c  push eax 
00584d6d  lea edx, [ebp - 0x20] 
00584d70  push edx 
00584d71  call edi 
00584d73  lea ecx, [ebp - 0x24] 
00584d76  push ecx 
00584d77  lea edx, [ebp - 0x54] 
00584d7a  mov ebx, eax 
00584d7c  push edx 
00584d7d  mov dword ptr [ebp - 0x4c], 1 
00584d84  mov dword ptr [ebp - 0x54], 2 
00584d8b  mov eax, dword ptr [ebx] 
00584d8d  push ebx 
00584d8e  call dword ptr [eax + 0x24] 
00584d91  test eax, eax 
00584d93  jge 0x584da4 
00584d95  push 0x24 
00584d97  push 0x40c928 
00584d9c  push ebx 
00584d9d  push eax 
00584d9e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584da4  mov eax, dword ptr [ebp - 0x24] 
00584da7  mov ecx, dword ptr [eax] 
00584da9  lea edx, [ebp - 0x28] 
00584dac  push edx 
00584dad  push eax 
00584dae  mov ebx, eax 
00584db0  call dword ptr [ecx + 0x34] 
00584db3  test eax, eax 
00584db5  jge 0x584dc6 
00584db7  push 0x34 
00584db9  push 0x40c970 
00584dbe  push ebx 
00584dbf  push eax 
00584dc0  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584dc6  mov eax, dword ptr [ebp - 0x28] 
00584dc9  mov ecx, dword ptr [ebp - 0xa0] 
00584dcf  push eax 
00584dd0  lea edx, [ebp - 0x34] 
00584dd3  mov dword ptr [ebp - 0x28], 0 
00584dda  mov ebx, dword ptr [ecx] 
00584ddc  push edx 
00584ddd  call edi 
00584ddf  push eax 
00584de0  mov dword ptr [ebp - 0x108], ebx 
00584de6  mov ebx, dword ptr [ebp - 0xa0] 
00584dec  mov eax, dword ptr [ebp - 0x108] 
00584df2  push ebx 
00584df3  call dword ptr [eax + 0x5c] 
00584df6  test eax, eax 
00584df8  jge 0x584e09 
00584dfa  push 0x5c 
00584dfc  push 0x40c980 
00584e01  push ebx 
00584e02  push eax 
00584e03  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584e09  lea ecx, [ebp - 0x30] 
00584e0c  push ecx 
00584e0d  lea edx, [ebp - 0x34] 
00584e10  push edx 
00584e11  lea eax, [ebp - 0x2c] 
00584e14  push eax 
00584e15  lea ecx, [ebp - 0x24] 
00584e18  push ecx 
00584e19  lea edx, [ebp - 0x20] 
00584e1c  push edx 
00584e1d  lea eax, [ebp - 0x1c] 
00584e20  push eax 
00584e21  push 6 
00584e23  call dword ptr [0x5ea300] __vbaFreeObjList
00584e29  add esp, 0x1c 
00584e2c  lea ecx, [ebp - 0x54] 
00584e2f  push ecx 
00584e30  lea edx, [ebp - 0x44] 
00584e33  push edx 
00584e34  push 2 
00584e36  call dword ptr [0x5ea2f0] __vbaFreeVarList
00584e3c  mov eax, dword ptr [esi] 
00584e3e  add esp, 0xc 
00584e41  push esi 
00584e42  call dword ptr [eax + 0x318] 
00584e48  push eax 
00584e49  lea ecx, [ebp - 0x2c] 
00584e4c  push ecx 
00584e4d  call edi 
00584e4f  mov ebx, eax 
00584e51  mov edx, dword ptr [ebx] 
00584e53  lea eax, [ebp - 0x30] 
00584e56  push eax 
00584e57  push 1 
00584e59  push ebx 
00584e5a  call dword ptr [edx + 0x40] 
00584e5d  test eax, eax 
00584e5f  jge 0x584e70 
00584e61  push 0x40 
00584e63  push 0x40dadc 
00584e68  push ebx 
00584e69  push eax 
00584e6a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584e70  mov ecx, dword ptr [ebp - 0x30] 
00584e73  mov edx, dword ptr [esi] 
00584e75  push 0x40c928 
00584e7a  push 0 
00584e7c  push 4 
00584e7e  push esi 
00584e7f  mov dword ptr [ebp - 0xa0], ecx 
00584e85  call dword ptr [edx + 0x344] 
00584e8b  push eax 
00584e8c  lea eax, [ebp - 0x1c] 
00584e8f  push eax 
00584e90  call edi 
00584e92  push eax 
00584e93  lea ecx, [ebp - 0x44] 
00584e96  push ecx 
00584e97  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00584e9d  add esp, 0x10 
00584ea0  push eax 
00584ea1  call dword ptr [0x5ea3d4] __vbaCastObjVar
00584ea7  push eax 
00584ea8  lea edx, [ebp - 0x20] 
00584eab  push edx 
00584eac  call edi 
00584eae  lea ecx, [ebp - 0x24] 
00584eb1  push ecx 
00584eb2  lea edx, [ebp - 0x54] 
00584eb5  mov ebx, eax 
00584eb7  push edx 
00584eb8  mov dword ptr [ebp - 0x4c], 1 
00584ebf  mov dword ptr [ebp - 0x54], 2 
00584ec6  mov eax, dword ptr [ebx] 
00584ec8  push ebx 
00584ec9  call dword ptr [eax + 0x24] 
00584ecc  test eax, eax 
00584ece  jge 0x584edf 
00584ed0  push 0x24 
00584ed2  push 0x40c928 
00584ed7  push ebx 
00584ed8  push eax 
00584ed9  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584edf  mov eax, dword ptr [ebp - 0x24] 
00584ee2  mov ecx, dword ptr [eax] 
00584ee4  lea edx, [ebp - 0x28] 
00584ee7  push edx 
00584ee8  push eax 
00584ee9  mov ebx, eax 
00584eeb  call dword ptr [ecx + 0x34] 
00584eee  test eax, eax 
00584ef0  jge 0x584f01 
00584ef2  push 0x34 
00584ef4  push 0x40c970 
00584ef9  push ebx 
00584efa  push eax 
00584efb  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584f01  mov eax, dword ptr [ebp - 0x28] 
00584f04  mov ecx, dword ptr [ebp - 0xa0] 
00584f0a  push eax 
00584f0b  lea edx, [ebp - 0x34] 
00584f0e  mov dword ptr [ebp - 0x28], 0 
00584f15  mov ebx, dword ptr [ecx] 
00584f17  push edx 
00584f18  call edi 
00584f1a  push eax 
00584f1b  mov dword ptr [ebp - 0x10c], ebx 
00584f21  mov ebx, dword ptr [ebp - 0xa0] 
00584f27  mov eax, dword ptr [ebp - 0x10c] 
00584f2d  push ebx 
00584f2e  call dword ptr [eax + 0x5c] 
00584f31  test eax, eax 
00584f33  jge 0x584f44 
00584f35  push 0x5c 
00584f37  push 0x40c980 
00584f3c  push ebx 
00584f3d  push eax 
00584f3e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584f44  lea ecx, [ebp - 0x30] 
00584f47  push ecx 
00584f48  lea edx, [ebp - 0x34] 
00584f4b  push edx 
00584f4c  lea eax, [ebp - 0x2c] 
00584f4f  push eax 
00584f50  lea ecx, [ebp - 0x24] 
00584f53  push ecx 
00584f54  lea edx, [ebp - 0x20] 
00584f57  push edx 
00584f58  lea eax, [ebp - 0x1c] 
00584f5b  push eax 
00584f5c  push 6 
00584f5e  call dword ptr [0x5ea300] __vbaFreeObjList
00584f64  add esp, 0x1c 
00584f67  lea ecx, [ebp - 0x54] 
00584f6a  push ecx 
00584f6b  lea edx, [ebp - 0x44] 
00584f6e  push edx 
00584f6f  push 2 
00584f71  call dword ptr [0x5ea2f0] __vbaFreeVarList
00584f77  mov eax, dword ptr [0x5e0588] 
00584f7c  add esp, 0xc 
00584f7f  test eax, eax 
00584f81  jne 0x584f93 
00584f83  push 0x5e0588 
00584f88  push 0x4090f8 
00584f8d  call dword ptr [0x5ea460] __vbaNew2
00584f93  mov ebx, dword ptr [0x5e0588] 
00584f99  mov eax, dword ptr [ebx] 
00584f9b  lea ecx, [ebp - 0x44] 
00584f9e  push ecx 
00584f9f  push ebx 
00584fa0  call dword ptr [eax + 0x754] 
00584fa6  test eax, eax 
00584fa8  jge 0x584fbc 
00584faa  push 0x754 
00584faf  push 0x40cc9c 
00584fb4  push ebx 
00584fb5  push eax 
00584fb6  call dword ptr [0x5ea324] __vbaHresultCheckObj
00584fbc  lea edx, [ebp - 0x44] 
00584fbf  push edx 
00584fc0  call dword ptr [0x5ea2e8] __vbaStrVarMove
00584fc6  mov dword ptr [ebp - 0x4c], eax 
00584fc9  mov eax, 8 
00584fce  mov dword ptr [ebp - 0x54], eax 
00584fd1  mov dword ptr [ebp - 0x74], eax 
00584fd4  mov eax, dword ptr [0x5e0588] 
00584fd9  test eax, eax 
00584fdb  mov dword ptr [ebp - 0x6c], 0x40ff38 
00584fe2  mov ebx, 1 
00584fe7  jne 0x584ffe 
00584fe9  push 0x5e0588 
00584fee  push 0x4090f8 
00584ff3  call dword ptr [0x5ea460] __vbaNew2
00584ff9  mov eax, dword ptr [0x5e0588] 
00584ffe  mov edx, dword ptr [ebp - 0x54] 
00585001  sub esp, 0x10 
00585004  mov ecx, esp 
00585006  mov dword ptr [ecx], edx 
00585008  mov edx, dword ptr [ebp - 0x50] 
0058500b  mov dword ptr [ecx + 4], edx 
0058500e  mov edx, dword ptr [ebp - 0x4c] 
00585011  mov dword ptr [ecx + 8], edx 
00585014  mov edx, dword ptr [ebp - 0x48] 
00585017  mov dword ptr [ecx + 0xc], edx 
0058501a  mov edx, dword ptr [ebp - 0x74] 
0058501d  sub esp, 0x10 
00585020  mov ecx, esp 
00585022  mov dword ptr [ecx], edx 
00585024  mov edx, dword ptr [ebp - 0x70] 
00585027  mov dword ptr [ecx + 4], edx 
0058502a  mov edx, dword ptr [ebp - 0x6c] 
0058502d  mov dword ptr [ecx + 8], edx 
00585030  mov edx, dword ptr [ebp - 0x68] 
00585033  mov dword ptr [ecx + 0xc], edx 
00585036  sub esp, 0x10 
00585039  mov edx, esp 
0058503b  mov ecx, 3 
00585040  mov dword ptr [edx], ecx 
00585042  mov ecx, dword ptr [ebp - 0x80] 
00585045  mov dword ptr [edx + 4], ecx 
00585048  mov ecx, dword ptr [ebp - 0x78] 
0058504b  push 3 
0058504d  mov dword ptr [edx + 8], ebx 
00585050  push 0x1d 
00585052  mov dword ptr [edx + 0xc], ecx 
00585055  mov edx, dword ptr [eax] 
00585057  push eax 
00585058  call dword ptr [edx + 0x34c] 
0058505e  push eax 
0058505f  lea eax, [ebp - 0x1c] 
00585062  push eax 
00585063  call edi 
00585065  push eax 
00585066  call dword ptr [0x5ea2e4] __vbaLateIdCall
0058506c  add esp, 0x3c 
0058506f  lea ecx, [ebp - 0x1c] 
00585072  call dword ptr [0x5ea514] __vbaFreeObj
00585078  lea ecx, [ebp - 0x54] 
0058507b  push ecx 
0058507c  lea edx, [ebp - 0x44] 
0058507f  push edx 
00585080  push 2 
00585082  call dword ptr [0x5ea2f0] __vbaFreeVarList
00585088  mov eax, dword ptr [esi] 
0058508a  add esp, 0xc 
0058508d  push esi 
0058508e  call dword ptr [eax + 0x318] 
00585094  push eax 
00585095  lea ecx, [ebp - 0x2c] 
00585098  push ecx 
00585099  call edi 
0058509b  mov ebx, eax 
0058509d  mov edx, dword ptr [ebx] 
0058509f  lea eax, [ebp - 0x30] 
005850a2  push eax 
005850a3  push 2 
005850a5  push ebx 
005850a6  call dword ptr [edx + 0x40] 
005850a9  test eax, eax 
005850ab  jge 0x5850bc 
005850ad  push 0x40 
005850af  push 0x40dadc 
005850b4  push ebx 
005850b5  push eax 
005850b6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005850bc  mov ecx, dword ptr [ebp - 0x30] 
005850bf  mov edx, dword ptr [esi] 
005850c1  push 0x40c928 
005850c6  push 0 
005850c8  push 4 
005850ca  push esi 
005850cb  mov dword ptr [ebp - 0xa0], ecx 
005850d1  call dword ptr [edx + 0x344] 
005850d7  push eax 
005850d8  lea eax, [ebp - 0x1c] 
005850db  push eax 
005850dc  call edi 
005850de  push eax 
005850df  lea ecx, [ebp - 0x44] 
005850e2  push ecx 
005850e3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005850e9  add esp, 0x10 
005850ec  push eax 
005850ed  call dword ptr [0x5ea3d4] __vbaCastObjVar
005850f3  push eax 
005850f4  lea edx, [ebp - 0x20] 
005850f7  push edx 
005850f8  call edi 
005850fa  mov ebx, eax 
005850fc  lea ecx, [ebp - 0x24] 
005850ff  push ecx 
00585100  mov eax, 2 
00585105  lea edx, [ebp - 0x54] 
00585108  push edx 
00585109  mov dword ptr [ebp - 0x4c], eax 
0058510c  mov dword ptr [ebp - 0x54], eax 
0058510f  mov eax, dword ptr [ebx] 
00585111  push ebx 
00585112  call dword ptr [eax + 0x24] 
00585115  test eax, eax 
00585117  jge 0x585128 
00585119  push 0x24 
0058511b  push 0x40c928 
00585120  push ebx 
00585121  push eax 
00585122  call dword ptr [0x5ea324] __vbaHresultCheckObj
00585128  mov eax, dword ptr [ebp - 0x24] 
0058512b  mov ecx, dword ptr [eax] 
0058512d  lea edx, [ebp - 0x28] 
00585130  push edx 
00585131  push eax 
00585132  mov ebx, eax 
00585134  call dword ptr [ecx + 0x34] 
00585137  test eax, eax 
00585139  jge 0x58514a 
0058513b  push 0x34 
0058513d  push 0x40c970 
00585142  push ebx 
00585143  push eax 
00585144  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058514a  mov eax, dword ptr [ebp - 0x28] 
0058514d  mov ecx, dword ptr [ebp - 0xa0] 
00585153  push eax 
00585154  lea edx, [ebp - 0x34] 
00585157  mov dword ptr [ebp - 0x28], 0 
0058515e  mov ebx, dword ptr [ecx] 
00585160  push edx 
00585161  call edi 
00585163  push eax 
00585164  mov dword ptr [ebp - 0x110], ebx 
0058516a  mov ebx, dword ptr [ebp - 0xa0] 
00585170  mov eax, dword ptr [ebp - 0x110] 
00585176  push ebx 
00585177  call dword ptr [eax + 0x5c] 
0058517a  test eax, eax 
0058517c  jge 0x58518d 
0058517e  push 0x5c 
00585180  push 0x40c980 
00585185  push ebx 
00585186  push eax 
00585187  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058518d  lea ecx, [ebp - 0x30] 
00585190  push ecx 
00585191  lea edx, [ebp - 0x34] 
00585194  push edx 
00585195  lea eax, [ebp - 0x2c] 
00585198  push eax 
00585199  lea ecx, [ebp - 0x24] 
0058519c  push ecx 
0058519d  lea edx, [ebp - 0x20] 
005851a0  push edx 
005851a1  lea eax, [ebp - 0x1c] 
005851a4  push eax 
005851a5  push 6 
005851a7  call dword ptr [0x5ea300] __vbaFreeObjList
005851ad  add esp, 0x1c 
005851b0  lea ecx, [ebp - 0x54] 
005851b3  push ecx 
005851b4  lea edx, [ebp - 0x44] 
005851b7  push edx 
005851b8  push 2 
005851ba  call dword ptr [0x5ea2f0] __vbaFreeVarList
005851c0  mov eax, dword ptr [esi] 
005851c2  add esp, 0xc 
005851c5  push esi 
005851c6  call dword ptr [eax + 0x318] 
005851cc  push eax 
005851cd  lea ecx, [ebp - 0x2c] 
005851d0  push ecx 
005851d1  call edi 
005851d3  mov ebx, eax 
005851d5  mov edx, dword ptr [ebx] 
005851d7  lea eax, [ebp - 0x30] 
005851da  push eax 
005851db  push 3 
005851dd  push ebx 
005851de  call dword ptr [edx + 0x40] 
005851e1  test eax, eax 
005851e3  jge 0x5851f4 
005851e5  push 0x40 
005851e7  push 0x40dadc 
005851ec  push ebx 
005851ed  push eax 
005851ee  call dword ptr [0x5ea324] __vbaHresultCheckObj
005851f4  mov ecx, dword ptr [ebp - 0x30] 
005851f7  mov edx, dword ptr [esi] 
005851f9  push 0x40c928 
005851fe  push 0 
00585200  push 4 
00585202  push esi 
00585203  mov dword ptr [ebp - 0xa0], ecx 
00585209  call dword ptr [edx + 0x344] 
0058520f  push eax 
00585210  lea eax, [ebp - 0x1c] 
00585213  push eax 
00585214  call edi 
00585216  push eax 
00585217  lea ecx, [ebp - 0x44] 
0058521a  push ecx 
0058521b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00585221  add esp, 0x10 
00585224  push eax 
00585225  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058522b  push eax 
0058522c  lea edx, [ebp - 0x20] 
0058522f  push edx 
00585230  call edi 
00585232  lea ecx, [ebp - 0x24] 
00585235  push ecx 
00585236  lea edx, [ebp - 0x54] 
00585239  mov ebx, eax 
0058523b  push edx 
0058523c  mov dword ptr [ebp - 0x4c], 1 
00585243  mov dword ptr [ebp - 0x54], 2 
0058524a  mov eax, dword ptr [ebx] 
0058524c  push ebx 
0058524d  call dword ptr [eax + 0x24] 
00585250  test eax, eax 
00585252  jge 0x585263 
00585254  push 0x24 
00585256  push 0x40c928 
0058525b  push ebx 
0058525c  push eax 
0058525d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00585263  mov eax, dword ptr [ebp - 0x24] 
00585266  mov ecx, dword ptr [eax] 
00585268  lea edx, [ebp - 0x28] 
0058526b  push edx 
0058526c  push eax 
0058526d  mov ebx, eax 
0058526f  call dword ptr [ecx + 0x34] 
00585272  test eax, eax 
00585274  jge 0x585285 
00585276  push 0x34 
00585278  push 0x40c970 
0058527d  push ebx 
0058527e  push eax 
0058527f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00585285  mov eax, dword ptr [ebp - 0x28] 
00585288  mov ecx, dword ptr [ebp - 0xa0] 
0058528e  push eax 
0058528f  lea edx, [ebp - 0x34] 
00585292  mov dword ptr [ebp - 0x28], 0 
00585299  mov ebx, dword ptr [ecx] 
0058529b  push edx 
0058529c  call edi 
0058529e  push eax 
0058529f  mov dword ptr [ebp - 0x114], ebx 
005852a5  mov ebx, dword ptr [ebp - 0xa0] 
005852ab  mov eax, dword ptr [ebp - 0x114] 
005852b1  push ebx 
005852b2  call dword ptr [eax + 0x5c] 
005852b5  test eax, eax 
005852b7  jge 0x5852c8 
005852b9  push 0x5c 
005852bb  push 0x40c980 
005852c0  push ebx 
005852c1  push eax 
005852c2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005852c8  lea ecx, [ebp - 0x30] 
005852cb  push ecx 
005852cc  lea edx, [ebp - 0x34] 
005852cf  push edx 
005852d0  lea eax, [ebp - 0x2c] 
005852d3  push eax 
005852d4  lea ecx, [ebp - 0x24] 
005852d7  push ecx 
005852d8  lea edx, [ebp - 0x20] 
005852db  push edx 
005852dc  lea eax, [ebp - 0x1c] 
005852df  push eax 
005852e0  push 6 
005852e2  call dword ptr [0x5ea300] __vbaFreeObjList
005852e8  add esp, 0x1c 
005852eb  lea ecx, [ebp - 0x54] 
005852ee  push ecx 
005852ef  lea edx, [ebp - 0x44] 
005852f2  push edx 
005852f3  push 2 
005852f5  call dword ptr [0x5ea2f0] __vbaFreeVarList
005852fb  mov eax, dword ptr [esi] 
005852fd  add esp, 0xc 
00585300  push esi 
00585301  call dword ptr [eax + 0x318] 
00585307  push eax 
00585308  lea ecx, [ebp - 0x2c] 
0058530b  push ecx 
0058530c  call edi 
0058530e  mov ebx, eax 
00585310  mov edx, dword ptr [ebx] 
00585312  lea eax, [ebp - 0x30] 
00585315  push eax 
00585316  push 4 
00585318  push ebx 
00585319  call dword ptr [edx + 0x40] 
0058531c  test eax, eax 
0058531e  jge 0x58532f 
00585320  push 0x40 
00585322  push 0x40dadc 
00585327  push ebx 
00585328  push eax 
00585329  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058532f  mov ecx, dword ptr [esi] 
00585331  mov ebx, dword ptr [ebp - 0x30] 
00585334  push 0x40c928 
00585339  push 0 
0058533b  push 4 
0058533d  push esi 
0058533e  call dword ptr [ecx + 0x344] 
00585344  push eax 
00585345  lea edx, [ebp - 0x1c] 
00585348  push edx 
00585349  call edi 
0058534b  push eax 
0058534c  lea eax, [ebp - 0x44] 
0058534f  push eax 
00585350  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00585356  add esp, 0x10 
00585359  push eax 
0058535a  call dword ptr [0x5ea3d4] __vbaCastObjVar
00585360  push eax 
00585361  lea ecx, [ebp - 0x20] 
00585364  push ecx 
00585365  call edi 
00585367  mov esi, eax 
00585369  lea eax, [ebp - 0x24] 
0058536c  push eax 
0058536d  lea ecx, [ebp - 0x54] 
00585370  push ecx 
00585371  mov dword ptr [ebp - 0x4c], 1 
00585378  mov dword ptr [ebp - 0x54], 2 
0058537f  mov edx, dword ptr [esi] 
00585381  push esi 
00585382  call dword ptr [edx + 0x24] 
00585385  test eax, eax 
00585387  jge 0x585398 
00585389  push 0x24 
0058538b  push 0x40c928 
00585390  push esi 
00585391  push eax 
00585392  call dword ptr [0x5ea324] __vbaHresultCheckObj
00585398  mov eax, dword ptr [ebp - 0x24] 
0058539b  mov edx, dword ptr [eax] 
0058539d  lea ecx, [ebp - 0x28] 
005853a0  push ecx 
005853a1  push eax 
005853a2  mov esi, eax 
005853a4  call dword ptr [edx + 0x34] 
005853a7  test eax, eax 
005853a9  jge 0x5853ba 
005853ab  push 0x34 
005853ad  push 0x40c970 
005853b2  push esi 
005853b3  push eax 
005853b4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005853ba  mov eax, dword ptr [ebp - 0x28] 
005853bd  push eax 
005853be  lea edx, [ebp - 0x34] 
005853c1  mov dword ptr [ebp - 0x28], 0 
005853c8  mov esi, dword ptr [ebx] 
005853ca  push edx 
005853cb  call edi 
005853cd  push eax 
005853ce  push ebx 
005853cf  call dword ptr [esi + 0x5c] 
005853d2  test eax, eax 
005853d4  jge 0x5853e5 
005853d6  push 0x5c 
005853d8  push 0x40c980 
005853dd  push ebx 
005853de  push eax 
005853df  call dword ptr [0x5ea324] __vbaHresultCheckObj
005853e5  lea eax, [ebp - 0x30] 
005853e8  push eax 
005853e9  lea ecx, [ebp - 0x34] 
005853ec  push ecx 
005853ed  lea edx, [ebp - 0x2c] 
005853f0  push edx 
005853f1  lea eax, [ebp - 0x24] 
005853f4  push eax 
005853f5  lea ecx, [ebp - 0x20] 
005853f8  push ecx 
005853f9  lea edx, [ebp - 0x1c] 
005853fc  push edx 
005853fd  push 6 
005853ff  call dword ptr [0x5ea300] __vbaFreeObjList
00585405  add esp, 0x1c 
00585408  lea eax, [ebp - 0x54] 
0058540b  push eax 
0058540c  lea ecx, [ebp - 0x44] 
0058540f  push ecx 
00585410  push 2 
00585412  call dword ptr [0x5ea2f0] __vbaFreeVarList
00585418  add esp, 0xc 
0058541b  xor ebx, ebx 
0058541d  mov dword ptr [ebp - 4], ebx 
00585420  push 0x585470 
00585425  jmp 0x58546f 
00585427  lea ecx, [ebp - 0x18] 
0058542a  call dword ptr [0x5ea510] __vbaFreeStr
00585430  lea edx, [ebp - 0x34] 
00585433  push edx 
00585434  lea eax, [ebp - 0x30] 
00585437  push eax 
00585438  lea ecx, [ebp - 0x2c] 
0058543b  push ecx 
0058543c  lea edx, [ebp - 0x28] 
0058543f  push edx 
00585440  lea eax, [ebp - 0x24] 
00585443  push eax 
00585444  lea ecx, [ebp - 0x20] 
00585447  push ecx 
00585448  lea edx, [ebp - 0x1c] 
0058544b  push edx 
0058544c  push 7 
0058544e  call dword ptr [0x5ea300] __vbaFreeObjList
00585454  add esp, 0x20 
00585457  lea eax, [ebp - 0x64] 
0058545a  push eax 
0058545b  lea ecx, [ebp - 0x54] 
0058545e  push ecx 
0058545f  lea edx, [ebp - 0x44] 
00585462  push edx 
00585463  push 3 
00585465  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058546b  add esp, 0x10 
0058546e  ret  
0058546f  ret  
00585470  mov eax, dword ptr [ebp + 8] 
00585473  mov ecx, dword ptr [eax] 
00585475  push eax 
00585476  call dword ptr [ecx + 8] 
00585479  mov ecx, dword ptr [ebp - 0x14] 
0058547c  mov eax, dword ptr [ebp - 4] 
0058547f  pop edi 
00585480  pop esi 
00585481  mov dword ptr fs:[0], ecx 
00585488  pop ebx 
00585489  mov esp, ebp 
0058548b  pop ebp 
0058548c  ret 8 
0058548f  nop  
