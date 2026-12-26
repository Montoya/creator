0058cdc0  push ebp 
0058cdc1  mov ebp, esp 
0058cdc3  sub esp, 0xc 
0058cdc6  push 0x402376 
0058cdcb  mov eax, dword ptr fs:[0] 
0058cdd1  push eax 
0058cdd2  mov dword ptr fs:[0], esp 
0058cdd9  sub esp, 0x8c 
0058cddf  mov eax, dword ptr [ebp + 8] 
0058cde2  mov ecx, dword ptr [eax] 
0058cde4  push ebx 
0058cde5  push esi 
0058cde6  push edi 
0058cde7  mov dword ptr [ebp - 0xc], esp 
0058cdea  xor edi, edi 
0058cdec  mov dword ptr [ebp - 8], 0x4018a0 
0058cdf3  push eax 
0058cdf4  mov dword ptr [ebp - 4], edi 
0058cdf7  call dword ptr [ecx + 4] 
0058cdfa  cmp dword ptr [0x5e0588], edi 
0058ce00  mov dword ptr [ebp - 0x24], edi 
0058ce03  mov dword ptr [ebp - 0x28], edi 
0058ce06  mov dword ptr [ebp - 0x2c], edi 
0058ce09  mov dword ptr [ebp - 0x30], edi 
0058ce0c  mov dword ptr [ebp - 0x40], edi 
0058ce0f  mov dword ptr [ebp - 0x50], edi 
0058ce12  mov dword ptr [ebp - 0x60], edi 
0058ce15  mov dword ptr [ebp - 0x70], edi 
0058ce18  mov dword ptr [ebp - 0x80], edi 
0058ce1b  jne 0x58ce2d 
0058ce1d  push 0x5e0588 
0058ce22  push 0x4090f8 
0058ce27  call dword ptr [0x5ea460] __vbaNew2
0058ce2d  mov esi, dword ptr [0x5e0588] 
0058ce33  mov edx, dword ptr [esi] 
0058ce35  lea eax, [ebp - 0x40] 
0058ce38  push eax 
0058ce39  push esi 
0058ce3a  call dword ptr [edx + 0x754] 
0058ce40  cmp eax, edi 
0058ce42  jge 0x58ce56 
0058ce44  push 0x754 
0058ce49  push 0x40cc9c 
0058ce4e  push esi 
0058ce4f  push eax 
0058ce50  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058ce56  lea ecx, [ebp - 0x40] 
0058ce59  push ecx 
0058ce5a  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058ce60  mov dword ptr [ebp - 0x48], eax 
0058ce63  mov eax, 8 
0058ce68  mov dword ptr [ebp - 0x50], eax 
0058ce6b  mov dword ptr [ebp - 0x70], eax 
0058ce6e  mov eax, dword ptr [0x5e0588] 
0058ce73  cmp eax, edi 
0058ce75  mov dword ptr [ebp - 0x68], 0x410294 
0058ce7c  jne 0x58ce93 
0058ce7e  push 0x5e0588 
0058ce83  push 0x4090f8 
0058ce88  call dword ptr [0x5ea460] __vbaNew2
0058ce8e  mov eax, dword ptr [0x5e0588] 
0058ce93  mov ecx, dword ptr [ebp - 0x50] 
0058ce96  sub esp, 0x10 
0058ce99  mov edx, esp 
0058ce9b  mov dword ptr [edx], ecx 
0058ce9d  mov ecx, dword ptr [ebp - 0x4c] 
0058cea0  mov dword ptr [edx + 4], ecx 
0058cea3  mov ecx, dword ptr [ebp - 0x48] 
0058cea6  mov dword ptr [edx + 8], ecx 
0058cea9  mov ecx, dword ptr [ebp - 0x44] 
0058ceac  mov dword ptr [edx + 0xc], ecx 
0058ceaf  mov ecx, dword ptr [ebp - 0x70] 
0058ceb2  sub esp, 0x10 
0058ceb5  mov edx, esp 
0058ceb7  mov dword ptr [edx], ecx 
0058ceb9  mov ecx, dword ptr [ebp - 0x6c] 
0058cebc  mov dword ptr [edx + 4], ecx 
0058cebf  mov ecx, dword ptr [ebp - 0x68] 
0058cec2  mov dword ptr [edx + 8], ecx 
0058cec5  mov ecx, dword ptr [ebp - 0x64] 
0058cec8  push 2 
0058ceca  push 0x1c 
0058cecc  mov dword ptr [edx + 0xc], ecx 
0058cecf  mov edx, dword ptr [eax] 
0058ced1  push eax 
0058ced2  call dword ptr [edx + 0x34c] 
0058ced8  mov ebx, dword ptr [0x5ea358] 
0058cede  push eax 
0058cedf  lea eax, [ebp - 0x2c] 
0058cee2  push eax 
0058cee3  call ebx 
0058cee5  push eax 
0058cee6  lea ecx, [ebp - 0x60] 
0058cee9  push ecx 
0058ceea  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058cef0  add esp, 0x30 
0058cef3  push eax 
0058cef4  call dword ptr [0x5ea4a0] __vbaI4Var
0058cefa  lea edx, [ebp - 0x80] 
0058cefd  lea ecx, [ebp - 0x24] 
0058cf00  mov dword ptr [ebp - 0x78], eax 
0058cf03  mov dword ptr [ebp - 0x80], 3 
0058cf0a  call dword ptr [0x5ea2cc] __vbaVarMove
0058cf10  lea ecx, [ebp - 0x2c] 
0058cf13  call dword ptr [0x5ea514] __vbaFreeObj
0058cf19  lea edx, [ebp - 0x60] 
0058cf1c  push edx 
0058cf1d  lea eax, [ebp - 0x50] 
0058cf20  push eax 
0058cf21  lea ecx, [ebp - 0x40] 
0058cf24  push ecx 
0058cf25  push 3 
0058cf27  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058cf2d  mov esi, dword ptr [0x5ea4a8] 
0058cf33  add esp, 0x10 
0058cf36  mov eax, 0x8002 
0058cf3b  lea edx, [ebp - 0x24] 
0058cf3e  mov dword ptr [ebp - 0x70], eax 
0058cf41  mov dword ptr [ebp - 0x80], eax 
0058cf44  push edx 
0058cf45  lea eax, [ebp - 0x70] 
0058cf48  push eax 
0058cf49  lea ecx, [ebp - 0x40] 
0058cf4c  push ecx 
0058cf4d  mov dword ptr [ebp - 0x68], 6 
0058cf54  mov dword ptr [ebp - 0x78], edi 
0058cf57  call esi 
0058cf59  push eax 
0058cf5a  lea edx, [ebp - 0x24] 
0058cf5d  push edx 
0058cf5e  lea eax, [ebp - 0x80] 
0058cf61  push eax 
0058cf62  lea ecx, [ebp - 0x50] 
0058cf65  push ecx 
0058cf66  call esi 
0058cf68  push eax 
0058cf69  lea edx, [ebp - 0x60] 
0058cf6c  push edx 
0058cf6d  call dword ptr [0x5ea3d0] __vbaVarOr
0058cf73  push eax 
0058cf74  call dword ptr [0x5ea38c] __vbaBoolVarNull
0058cf7a  test ax, ax 
0058cf7d  mov eax, dword ptr [ebp + 8] 
0058cf80  je 0x58cfe3 
0058cf82  mov ecx, dword ptr [eax] 
0058cf84  push eax 
0058cf85  call dword ptr [ecx + 0x304] 
0058cf8b  push eax 
0058cf8c  lea edx, [ebp - 0x2c] 
0058cf8f  push edx 
0058cf90  call ebx 
0058cf92  lea ecx, [ebp - 0x30] 
0058cf95  push ecx 
0058cf96  mov edi, eax 
0058cf98  mov eax, dword ptr [edi] 
0058cf9a  push 0 
0058cf9c  push edi 
0058cf9d  call dword ptr [eax + 0x40] 
0058cfa0  test eax, eax 
0058cfa2  jge 0x58cfb3 
0058cfa4  push 0x40 
0058cfa6  push 0x40dadc 
0058cfab  push edi 
0058cfac  push eax 
0058cfad  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058cfb3  mov eax, dword ptr [ebp - 0x30] 
0058cfb6  mov edx, dword ptr [eax] 
0058cfb8  push 0x410234 
0058cfbd  push eax 
0058cfbe  mov edi, eax 
0058cfc0  call dword ptr [edx + 0x54] 
0058cfc3  test eax, eax 
0058cfc5  jge 0x58cfd6 
0058cfc7  push 0x54 
0058cfc9  push 0x40dec4 
0058cfce  push edi 
0058cfcf  push eax 
0058cfd0  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058cfd6  lea eax, [ebp - 0x30] 
0058cfd9  push eax 
0058cfda  lea ecx, [ebp - 0x2c] 
0058cfdd  push ecx 
0058cfde  jmp 0x58d06f 
0058cfe3  mov edx, dword ptr [eax] 
0058cfe5  push eax 
0058cfe6  call dword ptr [edx + 0x304] 
0058cfec  push eax 
0058cfed  lea eax, [ebp - 0x2c] 
0058cff0  push eax 
0058cff1  call ebx 
0058cff3  lea edx, [ebp - 0x30] 
0058cff6  push edx 
0058cff7  mov edi, eax 
0058cff9  mov ecx, dword ptr [edi] 
0058cffb  push 0 
0058cffd  push edi 
0058cffe  call dword ptr [ecx + 0x40] 
0058d001  test eax, eax 
0058d003  jge 0x58d014 
0058d005  push 0x40 
0058d007  push 0x40dadc 
0058d00c  push edi 
0058d00d  push eax 
0058d00e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058d014  mov eax, dword ptr [ebp - 0x30] 
0058d017  mov edi, dword ptr [eax] 
0058d019  mov dword ptr [ebp - 0x8c], eax 
0058d01f  lea eax, [ebp - 0x24] 
0058d022  push eax 
0058d023  call dword ptr [0x5ea308] __vbaStrErrVarCopy
0058d029  mov edx, eax 
0058d02b  lea ecx, [ebp - 0x28] 
0058d02e  call dword ptr [0x5ea4e8] __vbaStrMove
0058d034  mov dword ptr [ebp - 0x9c], edi 
0058d03a  mov edi, dword ptr [ebp - 0x8c] 
0058d040  mov ecx, dword ptr [ebp - 0x9c] 
0058d046  push eax 
0058d047  push edi 
0058d048  call dword ptr [ecx + 0x54] 
0058d04b  test eax, eax 
0058d04d  jge 0x58d05e 
0058d04f  push 0x54 
0058d051  push 0x40dec4 
0058d056  push edi 
0058d057  push eax 
0058d058  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058d05e  lea ecx, [ebp - 0x28] 
0058d061  call dword ptr [0x5ea510] __vbaFreeStr
0058d067  lea edx, [ebp - 0x30] 
0058d06a  push edx 
0058d06b  lea eax, [ebp - 0x2c] 
0058d06e  push eax 
0058d06f  push 2 
0058d071  call dword ptr [0x5ea300] __vbaFreeObjList
0058d077  mov eax, dword ptr [0x5e0588] 
0058d07c  add esp, 0xc 
0058d07f  test eax, eax 
0058d081  jne 0x58d093 
0058d083  push 0x5e0588 
0058d088  push 0x4090f8 
0058d08d  call dword ptr [0x5ea460] __vbaNew2
0058d093  mov edi, dword ptr [0x5e0588] 
0058d099  mov ecx, dword ptr [edi] 
0058d09b  lea edx, [ebp - 0x40] 
0058d09e  push edx 
0058d09f  push edi 
0058d0a0  call dword ptr [ecx + 0x754] 
0058d0a6  test eax, eax 
0058d0a8  jge 0x58d0bc 
0058d0aa  push 0x754 
0058d0af  push 0x40cc9c 
0058d0b4  push edi 
0058d0b5  push eax 
0058d0b6  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058d0bc  lea eax, [ebp - 0x40] 
0058d0bf  push eax 
0058d0c0  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058d0c6  mov dword ptr [ebp - 0x48], eax 
0058d0c9  mov eax, 8 
0058d0ce  mov dword ptr [ebp - 0x50], eax 
0058d0d1  mov dword ptr [ebp - 0x70], eax 
0058d0d4  mov eax, dword ptr [0x5e0588] 
0058d0d9  test eax, eax 
0058d0db  mov dword ptr [ebp - 0x68], 0x4102b8 
0058d0e2  jne 0x58d0f9 
0058d0e4  push 0x5e0588 
0058d0e9  push 0x4090f8 
0058d0ee  call dword ptr [0x5ea460] __vbaNew2
0058d0f4  mov eax, dword ptr [0x5e0588] 
0058d0f9  mov edx, dword ptr [ebp - 0x50] 
0058d0fc  sub esp, 0x10 
0058d0ff  mov ecx, esp 
0058d101  mov dword ptr [ecx], edx 
0058d103  mov edx, dword ptr [ebp - 0x4c] 
0058d106  mov dword ptr [ecx + 4], edx 
0058d109  mov edx, dword ptr [ebp - 0x48] 
0058d10c  mov dword ptr [ecx + 8], edx 
0058d10f  mov edx, dword ptr [ebp - 0x44] 
0058d112  mov dword ptr [ecx + 0xc], edx 
0058d115  mov edx, dword ptr [ebp - 0x70] 
0058d118  sub esp, 0x10 
0058d11b  mov ecx, esp 
0058d11d  mov dword ptr [ecx], edx 
0058d11f  mov edx, dword ptr [ebp - 0x6c] 
0058d122  mov dword ptr [ecx + 4], edx 
0058d125  mov edx, dword ptr [ebp - 0x68] 
0058d128  mov dword ptr [ecx + 8], edx 
0058d12b  mov edx, dword ptr [ebp - 0x64] 
0058d12e  push 2 
0058d130  push 0x1c 
0058d132  mov dword ptr [ecx + 0xc], edx 
0058d135  mov ecx, dword ptr [eax] 
0058d137  push eax 
0058d138  call dword ptr [ecx + 0x34c] 
0058d13e  push eax 
0058d13f  lea edx, [ebp - 0x2c] 
0058d142  push edx 
0058d143  call ebx 
0058d145  push eax 
0058d146  lea eax, [ebp - 0x60] 
0058d149  push eax 
0058d14a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058d150  add esp, 0x30 
0058d153  push eax 
0058d154  call dword ptr [0x5ea4a0] __vbaI4Var
0058d15a  lea edx, [ebp - 0x80] 
0058d15d  lea ecx, [ebp - 0x24] 
0058d160  mov dword ptr [ebp - 0x78], eax 
0058d163  mov dword ptr [ebp - 0x80], 3 
0058d16a  call dword ptr [0x5ea2cc] __vbaVarMove
0058d170  lea ecx, [ebp - 0x2c] 
0058d173  call dword ptr [0x5ea514] __vbaFreeObj
0058d179  lea ecx, [ebp - 0x60] 
0058d17c  push ecx 
0058d17d  lea edx, [ebp - 0x50] 
0058d180  push edx 
0058d181  lea eax, [ebp - 0x40] 
0058d184  push eax 
0058d185  push 3 
0058d187  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058d18d  add esp, 0x10 
0058d190  mov eax, 0x8002 
0058d195  lea ecx, [ebp - 0x24] 
0058d198  push ecx 
0058d199  lea edx, [ebp - 0x70] 
0058d19c  mov dword ptr [ebp - 0x70], eax 
0058d19f  mov dword ptr [ebp - 0x80], eax 
0058d1a2  push edx 
0058d1a3  lea eax, [ebp - 0x40] 
0058d1a6  push eax 
0058d1a7  mov dword ptr [ebp - 0x68], 6 
0058d1ae  mov dword ptr [ebp - 0x78], 0 
0058d1b5  call esi 
0058d1b7  push eax 
0058d1b8  lea ecx, [ebp - 0x24] 
0058d1bb  push ecx 
0058d1bc  lea edx, [ebp - 0x80] 
0058d1bf  push edx 
0058d1c0  lea eax, [ebp - 0x50] 
0058d1c3  push eax 
0058d1c4  call esi 
0058d1c6  push eax 
0058d1c7  lea ecx, [ebp - 0x60] 
0058d1ca  push ecx 
0058d1cb  call dword ptr [0x5ea3d0] __vbaVarOr
0058d1d1  push eax 
0058d1d2  call dword ptr [0x5ea38c] __vbaBoolVarNull
0058d1d8  test ax, ax 
0058d1db  mov eax, dword ptr [ebp + 8] 
0058d1de  je 0x58d241 
0058d1e0  mov edx, dword ptr [eax] 
0058d1e2  push eax 
0058d1e3  call dword ptr [edx + 0x304] 
0058d1e9  push eax 
0058d1ea  lea eax, [ebp - 0x2c] 
0058d1ed  push eax 
0058d1ee  call ebx 
0058d1f0  lea edx, [ebp - 0x30] 
0058d1f3  push edx 
0058d1f4  mov edi, eax 
0058d1f6  mov ecx, dword ptr [edi] 
0058d1f8  push 1 
0058d1fa  push edi 
0058d1fb  call dword ptr [ecx + 0x40] 
0058d1fe  test eax, eax 
0058d200  jge 0x58d211 
0058d202  push 0x40 
0058d204  push 0x40dadc 
0058d209  push edi 
0058d20a  push eax 
0058d20b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058d211  mov eax, dword ptr [ebp - 0x30] 
0058d214  mov ecx, dword ptr [eax] 
0058d216  push 0x410234 
0058d21b  push eax 
0058d21c  mov edi, eax 
0058d21e  call dword ptr [ecx + 0x54] 
0058d221  test eax, eax 
0058d223  jge 0x58d234 
0058d225  push 0x54 
0058d227  push 0x40dec4 
0058d22c  push edi 
0058d22d  push eax 
0058d22e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058d234  lea edx, [ebp - 0x30] 
0058d237  push edx 
0058d238  lea eax, [ebp - 0x2c] 
0058d23b  push eax 
0058d23c  jmp 0x58d2cd 
0058d241  mov ecx, dword ptr [eax] 
0058d243  push eax 
0058d244  call dword ptr [ecx + 0x304] 
0058d24a  push eax 
0058d24b  lea edx, [ebp - 0x2c] 
0058d24e  push edx 
0058d24f  call ebx 
0058d251  lea ecx, [ebp - 0x30] 
0058d254  push ecx 
0058d255  mov edi, eax 
0058d257  mov eax, dword ptr [edi] 
0058d259  push 1 
0058d25b  push edi 
0058d25c  call dword ptr [eax + 0x40] 
0058d25f  test eax, eax 
0058d261  jge 0x58d272 
0058d263  push 0x40 
0058d265  push 0x40dadc 
0058d26a  push edi 
0058d26b  push eax 
0058d26c  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058d272  mov eax, dword ptr [ebp - 0x30] 
0058d275  mov edi, dword ptr [eax] 
0058d277  lea edx, [ebp - 0x24] 
0058d27a  push edx 
0058d27b  mov dword ptr [ebp - 0x8c], eax 
0058d281  call dword ptr [0x5ea308] __vbaStrErrVarCopy
0058d287  mov edx, eax 
0058d289  lea ecx, [ebp - 0x28] 
0058d28c  call dword ptr [0x5ea4e8] __vbaStrMove
0058d292  push eax 
0058d293  mov dword ptr [ebp - 0xa0], edi 
0058d299  mov edi, dword ptr [ebp - 0x8c] 
0058d29f  mov eax, dword ptr [ebp - 0xa0] 
0058d2a5  push edi 
0058d2a6  call dword ptr [eax + 0x54] 
0058d2a9  test eax, eax 
0058d2ab  jge 0x58d2bc 
0058d2ad  push 0x54 
0058d2af  push 0x40dec4 
0058d2b4  push edi 
0058d2b5  push eax 
0058d2b6  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058d2bc  lea ecx, [ebp - 0x28] 
0058d2bf  call dword ptr [0x5ea510] __vbaFreeStr
0058d2c5  lea ecx, [ebp - 0x30] 
0058d2c8  push ecx 
0058d2c9  lea edx, [ebp - 0x2c] 
0058d2cc  push edx 
0058d2cd  push 2 
0058d2cf  call dword ptr [0x5ea300] __vbaFreeObjList
0058d2d5  mov eax, dword ptr [0x5e0588] 
0058d2da  add esp, 0xc 
0058d2dd  test eax, eax 
0058d2df  jne 0x58d2f1 
0058d2e1  push 0x5e0588 
0058d2e6  push 0x4090f8 
0058d2eb  call dword ptr [0x5ea460] __vbaNew2
0058d2f1  mov edi, dword ptr [0x5e0588] 
0058d2f7  mov eax, dword ptr [edi] 
0058d2f9  lea ecx, [ebp - 0x40] 
0058d2fc  push ecx 
0058d2fd  push edi 
0058d2fe  call dword ptr [eax + 0x754] 
0058d304  test eax, eax 
0058d306  jge 0x58d31e 
0058d308  push 0x754 
0058d30d  push 0x40cc9c 
0058d312  push edi 
0058d313  mov edi, dword ptr [0x5ea324] 
0058d319  push eax 
0058d31a  call edi 
0058d31c  jmp 0x58d324 
0058d31e  mov edi, dword ptr [0x5ea324] 
0058d324  lea edx, [ebp - 0x40] 
0058d327  push edx 
0058d328  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058d32e  mov dword ptr [ebp - 0x48], eax 
0058d331  mov eax, 8 
0058d336  mov dword ptr [ebp - 0x50], eax 
0058d339  mov dword ptr [ebp - 0x70], eax 
0058d33c  mov eax, dword ptr [0x5e0588] 
0058d341  test eax, eax 
0058d343  mov dword ptr [ebp - 0x68], 0x4102dc 
0058d34a  jne 0x58d361 
0058d34c  push 0x5e0588 
0058d351  push 0x4090f8 
0058d356  call dword ptr [0x5ea460] __vbaNew2
0058d35c  mov eax, dword ptr [0x5e0588] 
0058d361  mov edx, dword ptr [ebp - 0x50] 
0058d364  sub esp, 0x10 
0058d367  mov ecx, esp 
0058d369  mov dword ptr [ecx], edx 
0058d36b  mov edx, dword ptr [ebp - 0x4c] 
0058d36e  mov dword ptr [ecx + 4], edx 
0058d371  mov edx, dword ptr [ebp - 0x48] 
0058d374  mov dword ptr [ecx + 8], edx 
0058d377  mov edx, dword ptr [ebp - 0x44] 
0058d37a  mov dword ptr [ecx + 0xc], edx 
0058d37d  mov edx, dword ptr [ebp - 0x70] 
0058d380  sub esp, 0x10 
0058d383  mov ecx, esp 
0058d385  mov dword ptr [ecx], edx 
0058d387  mov edx, dword ptr [ebp - 0x6c] 
0058d38a  mov dword ptr [ecx + 4], edx 
0058d38d  mov edx, dword ptr [ebp - 0x68] 
0058d390  mov dword ptr [ecx + 8], edx 
0058d393  mov edx, dword ptr [ebp - 0x64] 
0058d396  push 2 
0058d398  push 0x1c 
0058d39a  mov dword ptr [ecx + 0xc], edx 
0058d39d  mov ecx, dword ptr [eax] 
0058d39f  push eax 
0058d3a0  call dword ptr [ecx + 0x34c] 
0058d3a6  push eax 
0058d3a7  lea edx, [ebp - 0x2c] 
0058d3aa  push edx 
0058d3ab  call ebx 
0058d3ad  push eax 
0058d3ae  lea eax, [ebp - 0x60] 
0058d3b1  push eax 
0058d3b2  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058d3b8  add esp, 0x30 
0058d3bb  push eax 
0058d3bc  call dword ptr [0x5ea4a0] __vbaI4Var
0058d3c2  lea edx, [ebp - 0x80] 
0058d3c5  lea ecx, [ebp - 0x24] 
0058d3c8  mov dword ptr [ebp - 0x78], eax 
0058d3cb  mov dword ptr [ebp - 0x80], 3 
0058d3d2  call dword ptr [0x5ea2cc] __vbaVarMove
0058d3d8  lea ecx, [ebp - 0x2c] 
0058d3db  call dword ptr [0x5ea514] __vbaFreeObj
0058d3e1  lea ecx, [ebp - 0x60] 
0058d3e4  push ecx 
0058d3e5  lea edx, [ebp - 0x50] 
0058d3e8  push edx 
0058d3e9  lea eax, [ebp - 0x40] 
0058d3ec  push eax 
0058d3ed  push 3 
0058d3ef  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058d3f5  add esp, 0x10 
0058d3f8  mov eax, 0x8002 
0058d3fd  lea ecx, [ebp - 0x24] 
0058d400  push ecx 
0058d401  lea edx, [ebp - 0x70] 
0058d404  mov dword ptr [ebp - 0x70], eax 
0058d407  mov dword ptr [ebp - 0x80], eax 
0058d40a  push edx 
0058d40b  lea eax, [ebp - 0x40] 
0058d40e  push eax 
0058d40f  mov dword ptr [ebp - 0x68], 6 
0058d416  mov dword ptr [ebp - 0x78], 0 
0058d41d  call esi 
0058d41f  push eax 
0058d420  lea ecx, [ebp - 0x24] 
0058d423  push ecx 
0058d424  lea edx, [ebp - 0x80] 
0058d427  push edx 
0058d428  lea eax, [ebp - 0x50] 
0058d42b  push eax 
0058d42c  call esi 
0058d42e  push eax 
0058d42f  lea ecx, [ebp - 0x60] 
0058d432  push ecx 
0058d433  call dword ptr [0x5ea3d0] __vbaVarOr
0058d439  push eax 
0058d43a  call dword ptr [0x5ea38c] __vbaBoolVarNull
0058d440  test ax, ax 
0058d443  mov eax, dword ptr [ebp + 8] 
0058d446  je 0x58d49e 
0058d448  mov edx, dword ptr [eax] 
0058d44a  push eax 
0058d44b  call dword ptr [edx + 0x304] 
0058d451  push eax 
0058d452  lea eax, [ebp - 0x2c] 
0058d455  push eax 
0058d456  call ebx 
0058d458  lea edx, [ebp - 0x30] 
0058d45b  push edx 
0058d45c  mov esi, eax 
0058d45e  mov ecx, dword ptr [esi] 
0058d460  push 2 
0058d462  push esi 
0058d463  call dword ptr [ecx + 0x40] 
0058d466  test eax, eax 
0058d468  jge 0x58d475 
0058d46a  push 0x40 
0058d46c  push 0x40dadc 
0058d471  push esi 
0058d472  push eax 
0058d473  call edi 
0058d475  mov eax, dword ptr [ebp - 0x30] 
0058d478  mov ecx, dword ptr [eax] 
0058d47a  push 0x410234 
0058d47f  push eax 
0058d480  mov esi, eax 
0058d482  call dword ptr [ecx + 0x54] 
0058d485  test eax, eax 
0058d487  jge 0x58d494 
0058d489  push 0x54 
0058d48b  push 0x40dec4 
0058d490  push esi 
0058d491  push eax 
0058d492  call edi 
0058d494  lea edx, [ebp - 0x30] 
0058d497  push edx 
0058d498  lea eax, [ebp - 0x2c] 
0058d49b  push eax 
0058d49c  jmp 0x58d50a 
0058d49e  mov ecx, dword ptr [eax] 
0058d4a0  push eax 
0058d4a1  call dword ptr [ecx + 0x304] 
0058d4a7  push eax 
0058d4a8  lea edx, [ebp - 0x2c] 
0058d4ab  push edx 
0058d4ac  call ebx 
0058d4ae  lea ecx, [ebp - 0x30] 
0058d4b1  push ecx 
0058d4b2  mov esi, eax 
0058d4b4  mov eax, dword ptr [esi] 
0058d4b6  push 2 
0058d4b8  push esi 
0058d4b9  call dword ptr [eax + 0x40] 
0058d4bc  test eax, eax 
0058d4be  jge 0x58d4cb 
0058d4c0  push 0x40 
0058d4c2  push 0x40dadc 
0058d4c7  push esi 
0058d4c8  push eax 
0058d4c9  call edi 
0058d4cb  mov esi, dword ptr [ebp - 0x30] 
0058d4ce  mov ebx, dword ptr [esi] 
0058d4d0  lea edx, [ebp - 0x24] 
0058d4d3  push edx 
0058d4d4  call dword ptr [0x5ea308] __vbaStrErrVarCopy
0058d4da  mov edx, eax 
0058d4dc  lea ecx, [ebp - 0x28] 
0058d4df  call dword ptr [0x5ea4e8] __vbaStrMove
0058d4e5  push eax 
0058d4e6  push esi 
0058d4e7  call dword ptr [ebx + 0x54] 
0058d4ea  test eax, eax 
0058d4ec  jge 0x58d4f9 
0058d4ee  push 0x54 
0058d4f0  push 0x40dec4 
0058d4f5  push esi 
0058d4f6  push eax 
0058d4f7  call edi 
0058d4f9  lea ecx, [ebp - 0x28] 
0058d4fc  call dword ptr [0x5ea510] __vbaFreeStr
0058d502  lea eax, [ebp - 0x30] 
0058d505  push eax 
0058d506  lea ecx, [ebp - 0x2c] 
0058d509  push ecx 
0058d50a  push 2 
0058d50c  call dword ptr [0x5ea300] __vbaFreeObjList
0058d512  add esp, 0xc 
0058d515  push 0x58d55a 
0058d51a  jmp 0x58d550 
0058d51c  lea ecx, [ebp - 0x28] 
0058d51f  call dword ptr [0x5ea510] __vbaFreeStr
0058d525  lea edx, [ebp - 0x30] 
0058d528  push edx 
0058d529  lea eax, [ebp - 0x2c] 
0058d52c  push eax 
0058d52d  push 2 
0058d52f  call dword ptr [0x5ea300] __vbaFreeObjList
0058d535  add esp, 0xc 
0058d538  lea ecx, [ebp - 0x60] 
0058d53b  push ecx 
0058d53c  lea edx, [ebp - 0x50] 
0058d53f  push edx 
0058d540  lea eax, [ebp - 0x40] 
0058d543  push eax 
0058d544  push 3 
0058d546  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058d54c  add esp, 0x10 
0058d54f  ret  
0058d550  lea ecx, [ebp - 0x24] 
0058d553  jmp dword ptr [0x5ea2d8] __vbaFreeVar
0058d559  ret  
0058d55a  mov eax, dword ptr [ebp + 8] 
0058d55d  mov ecx, dword ptr [eax] 
0058d55f  push eax 
0058d560  call dword ptr [ecx + 8] 
0058d563  mov ecx, dword ptr [ebp - 0x14] 
0058d566  mov eax, dword ptr [ebp - 4] 
0058d569  pop edi 
0058d56a  pop esi 
0058d56b  mov dword ptr fs:[0], ecx 
0058d572  pop ebx 
0058d573  mov esp, ebp 
0058d575  pop ebp 
0058d576  ret 4 
0058d579  nop  
0058d57a  nop  
0058d57b  nop  
0058d57c  nop  
0058d57d  nop  
0058d57e  nop  
0058d57f  nop  
