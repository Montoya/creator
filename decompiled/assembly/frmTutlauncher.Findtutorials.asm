0059b580  push ebp 
0059b581  mov ebp, esp 
0059b583  sub esp, 0x18 
0059b586  push 0x402376 
0059b58b  mov eax, dword ptr fs:[0] 
0059b591  push eax 
0059b592  mov dword ptr fs:[0], esp 
0059b599  mov eax, 0x2c4 
0059b59e  call 0x402370 
0059b5a3  push ebx 
0059b5a4  push esi 
0059b5a5  push edi 
0059b5a6  mov dword ptr [ebp - 0x18], esp 
0059b5a9  mov dword ptr [ebp - 0x14], 0x401aa0 
0059b5b0  mov dword ptr [ebp - 0x10], 0 
0059b5b7  mov dword ptr [ebp - 0xc], 0 
0059b5be  mov eax, dword ptr [ebp + 8] 
0059b5c1  mov ecx, dword ptr [eax] 
0059b5c3  mov edx, dword ptr [ebp + 8] 
0059b5c6  push edx 
0059b5c7  call dword ptr [ecx + 4] 
0059b5ca  mov dword ptr [ebp - 4], 1 
0059b5d1  mov dword ptr [ebp - 4], 2 
0059b5d8  mov dword ptr [ebp - 0x154], 0xf 
0059b5e2  mov dword ptr [ebp - 0x15c], 2 
0059b5ec  mov dword ptr [ebp - 0x164], 1 
0059b5f6  mov dword ptr [ebp - 0x16c], 2 
0059b600  cmp dword ptr [0x5e0588], 0 
0059b607  jne 0x59b625 
0059b609  push 0x5e0588 
0059b60e  push 0x4090f8 
0059b613  call dword ptr [0x5ea460] __vbaNew2
0059b619  mov dword ptr [ebp - 0x22c], 0x5e0588 
0059b623  jmp 0x59b62f 
0059b625  mov dword ptr [ebp - 0x22c], 0x5e0588 
0059b62f  mov eax, 0x10 
0059b634  call 0x402370 
0059b639  mov eax, esp 
0059b63b  mov ecx, dword ptr [ebp - 0x15c] 
0059b641  mov dword ptr [eax], ecx 
0059b643  mov edx, dword ptr [ebp - 0x158] 
0059b649  mov dword ptr [eax + 4], edx 
0059b64c  mov ecx, dword ptr [ebp - 0x154] 
0059b652  mov dword ptr [eax + 8], ecx 
0059b655  mov edx, dword ptr [ebp - 0x150] 
0059b65b  mov dword ptr [eax + 0xc], edx 
0059b65e  mov eax, 0x10 
0059b663  call 0x402370 
0059b668  mov eax, esp 
0059b66a  mov ecx, dword ptr [ebp - 0x16c] 
0059b670  mov dword ptr [eax], ecx 
0059b672  mov edx, dword ptr [ebp - 0x168] 
0059b678  mov dword ptr [eax + 4], edx 
0059b67b  mov ecx, dword ptr [ebp - 0x164] 
0059b681  mov dword ptr [eax + 8], ecx 
0059b684  mov edx, dword ptr [ebp - 0x160] 
0059b68a  mov dword ptr [eax + 0xc], edx 
0059b68d  push 2 
0059b68f  push 5 
0059b691  mov eax, dword ptr [ebp - 0x22c] 
0059b697  mov ecx, dword ptr [eax] 
0059b699  mov edx, dword ptr [ebp - 0x22c] 
0059b69f  mov eax, dword ptr [edx] 
0059b6a1  mov edx, dword ptr [eax] 
0059b6a3  push ecx 
0059b6a4  call dword ptr [edx + 0x34c] 
0059b6aa  push eax 
0059b6ab  lea eax, [ebp - 0xf8] 
0059b6b1  push eax 
0059b6b2  call dword ptr [0x5ea358] __vbaObjSet
0059b6b8  push eax 
0059b6b9  call dword ptr [0x5ea2e4] __vbaLateIdCall
0059b6bf  add esp, 0x2c 
0059b6c2  lea ecx, [ebp - 0xf8] 
0059b6c8  call dword ptr [0x5ea514] __vbaFreeObj
0059b6ce  mov dword ptr [ebp - 4], 3 
0059b6d5  mov ecx, dword ptr [ebp + 8] 
0059b6d8  mov edx, dword ptr [ecx] 
0059b6da  mov eax, dword ptr [ebp + 8] 
0059b6dd  push eax 
0059b6de  call dword ptr [edx + 0x304] 
0059b6e4  push eax 
0059b6e5  lea ecx, [ebp - 0xf8] 
0059b6eb  push ecx 
0059b6ec  call dword ptr [0x5ea358] __vbaObjSet
0059b6f2  mov dword ptr [ebp - 0x188], eax 
0059b6f8  push 0 
0059b6fa  mov edx, dword ptr [ebp - 0x188] 
0059b700  mov eax, dword ptr [edx] 
0059b702  mov ecx, dword ptr [ebp - 0x188] 
0059b708  push ecx 
0059b709  call dword ptr [eax + 0x9c] 
0059b70f  mov dword ptr [ebp - 0x18c], eax 
0059b715  cmp dword ptr [ebp - 0x18c], 0 
0059b71c  jge 0x59b744 
0059b71e  push 0x9c 
0059b723  push 0x40d8e0 
0059b728  mov edx, dword ptr [ebp - 0x188] 
0059b72e  push edx 
0059b72f  mov eax, dword ptr [ebp - 0x18c] 
0059b735  push eax 
0059b736  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059b73c  mov dword ptr [ebp - 0x230], eax 
0059b742  jmp 0x59b74e 
0059b744  mov dword ptr [ebp - 0x230], 0 
0059b74e  lea ecx, [ebp - 0xf8] 
0059b754  call dword ptr [0x5ea514] __vbaFreeObj
0059b75a  mov dword ptr [ebp - 4], 4 
0059b761  mov ecx, dword ptr [ebp + 8] 
0059b764  mov edx, dword ptr [ecx] 
0059b766  mov eax, dword ptr [ebp + 8] 
0059b769  push eax 
0059b76a  call dword ptr [edx + 0x314] 
0059b770  push eax 
0059b771  lea ecx, [ebp - 0xf8] 
0059b777  push ecx 
0059b778  call dword ptr [0x5ea358] __vbaObjSet
0059b77e  mov dword ptr [ebp - 0x188], eax 
0059b784  push 0 
0059b786  mov edx, dword ptr [ebp - 0x188] 
0059b78c  mov eax, dword ptr [edx] 
0059b78e  mov ecx, dword ptr [ebp - 0x188] 
0059b794  push ecx 
0059b795  call dword ptr [eax + 0x94] 
0059b79b  mov dword ptr [ebp - 0x18c], eax 
0059b7a1  cmp dword ptr [ebp - 0x18c], 0 
0059b7a8  jge 0x59b7d0 
0059b7aa  push 0x94 
0059b7af  push 0x410d30 
0059b7b4  mov edx, dword ptr [ebp - 0x188] 
0059b7ba  push edx 
0059b7bb  mov eax, dword ptr [ebp - 0x18c] 
0059b7c1  push eax 
0059b7c2  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059b7c8  mov dword ptr [ebp - 0x234], eax 
0059b7ce  jmp 0x59b7da 
0059b7d0  mov dword ptr [ebp - 0x234], 0 
0059b7da  lea ecx, [ebp - 0xf8] 
0059b7e0  call dword ptr [0x5ea514] __vbaFreeObj
0059b7e6  mov dword ptr [ebp - 4], 5 
0059b7ed  mov ecx, dword ptr [ebp + 8] 
0059b7f0  mov edx, dword ptr [ecx] 
0059b7f2  mov eax, dword ptr [ebp + 8] 
0059b7f5  push eax 
0059b7f6  call dword ptr [edx + 0x318] 
0059b7fc  push eax 
0059b7fd  lea ecx, [ebp - 0xf8] 
0059b803  push ecx 
0059b804  call dword ptr [0x5ea358] __vbaObjSet
0059b80a  mov dword ptr [ebp - 0x188], eax 
0059b810  push 0 
0059b812  mov edx, dword ptr [ebp - 0x188] 
0059b818  mov eax, dword ptr [edx] 
0059b81a  mov ecx, dword ptr [ebp - 0x188] 
0059b820  push ecx 
0059b821  call dword ptr [eax + 0x94] 
0059b827  mov dword ptr [ebp - 0x18c], eax 
0059b82d  cmp dword ptr [ebp - 0x18c], 0 
0059b834  jge 0x59b85c 
0059b836  push 0x94 
0059b83b  push 0x410d40 
0059b840  mov edx, dword ptr [ebp - 0x188] 
0059b846  push edx 
0059b847  mov eax, dword ptr [ebp - 0x18c] 
0059b84d  push eax 
0059b84e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059b854  mov dword ptr [ebp - 0x238], eax 
0059b85a  jmp 0x59b866 
0059b85c  mov dword ptr [ebp - 0x238], 0 
0059b866  lea ecx, [ebp - 0xf8] 
0059b86c  call dword ptr [0x5ea514] __vbaFreeObj
0059b872  mov dword ptr [ebp - 4], 6 
0059b879  mov ecx, dword ptr [ebp + 8] 
0059b87c  mov edx, dword ptr [ecx] 
0059b87e  mov eax, dword ptr [ebp + 8] 
0059b881  push eax 
0059b882  call dword ptr [edx + 0x310] 
0059b888  push eax 
0059b889  lea ecx, [ebp - 0xf8] 
0059b88f  push ecx 
0059b890  call dword ptr [0x5ea358] __vbaObjSet
0059b896  mov dword ptr [ebp - 0x188], eax 
0059b89c  push 0 
0059b89e  mov edx, dword ptr [ebp - 0x188] 
0059b8a4  mov eax, dword ptr [edx] 
0059b8a6  mov ecx, dword ptr [ebp - 0x188] 
0059b8ac  push ecx 
0059b8ad  call dword ptr [eax + 0x94] 
0059b8b3  mov dword ptr [ebp - 0x18c], eax 
0059b8b9  cmp dword ptr [ebp - 0x18c], 0 
0059b8c0  jge 0x59b8e8 
0059b8c2  push 0x94 
0059b8c7  push 0x40f0ec 
0059b8cc  mov edx, dword ptr [ebp - 0x188] 
0059b8d2  push edx 
0059b8d3  mov eax, dword ptr [ebp - 0x18c] 
0059b8d9  push eax 
0059b8da  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059b8e0  mov dword ptr [ebp - 0x23c], eax 
0059b8e6  jmp 0x59b8f2 
0059b8e8  mov dword ptr [ebp - 0x23c], 0 
0059b8f2  lea ecx, [ebp - 0xf8] 
0059b8f8  call dword ptr [0x5ea514] __vbaFreeObj
0059b8fe  mov dword ptr [ebp - 4], 7 
0059b905  mov dword ptr [ebp - 0x154], 0x410db0 
0059b90f  mov dword ptr [ebp - 0x15c], 8 
0059b919  mov eax, 0x10 
0059b91e  call 0x402370 
0059b923  mov ecx, esp 
0059b925  mov edx, dword ptr [ebp - 0x15c] 
0059b92b  mov dword ptr [ecx], edx 
0059b92d  mov eax, dword ptr [ebp - 0x158] 
0059b933  mov dword ptr [ecx + 4], eax 
0059b936  mov edx, dword ptr [ebp - 0x154] 
0059b93c  mov dword ptr [ecx + 8], edx 
0059b93f  mov eax, dword ptr [ebp - 0x150] 
0059b945  mov dword ptr [ecx + 0xc], eax 
0059b948  push 0x410d90 
0059b94d  push 0x410d70 
0059b952  push 0x410d54 
0059b957  call dword ptr [0x5ea4a4] rtcGetSetting
0059b95d  mov dword ptr [ebp - 0x104], eax 
0059b963  mov dword ptr [ebp - 0x10c], 8 
0059b96d  lea edx, [ebp - 0x10c] 
0059b973  lea ecx, [ebp - 0x50] 
0059b976  call dword ptr [0x5ea2cc] __vbaVarMove
0059b97c  mov dword ptr [ebp - 4], 8 
0059b983  cmp dword ptr [0x5e0588], 0 
0059b98a  jne 0x59b9a8 
0059b98c  push 0x5e0588 
0059b991  push 0x4090f8 
0059b996  call dword ptr [0x5ea460] __vbaNew2
0059b99c  mov dword ptr [ebp - 0x240], 0x5e0588 
0059b9a6  jmp 0x59b9b2 
0059b9a8  mov dword ptr [ebp - 0x240], 0x5e0588 
0059b9b2  mov ecx, dword ptr [ebp - 0x240] 
0059b9b8  mov edx, dword ptr [ecx] 
0059b9ba  mov dword ptr [ebp - 0x188], edx 
0059b9c0  push 0 
0059b9c2  mov eax, dword ptr [ebp - 0x188] 
0059b9c8  mov ecx, dword ptr [eax] 
0059b9ca  mov edx, dword ptr [ebp - 0x188] 
0059b9d0  push edx 
0059b9d1  call dword ptr [ecx + 0x1bc] 
0059b9d7  mov dword ptr [ebp - 0x18c], eax 
0059b9dd  cmp dword ptr [ebp - 0x18c], 0 
0059b9e4  jge 0x59ba0c 
0059b9e6  push 0x1bc 
0059b9eb  push 0x40cc6c 
0059b9f0  mov eax, dword ptr [ebp - 0x188] 
0059b9f6  push eax 
0059b9f7  mov ecx, dword ptr [ebp - 0x18c] 
0059b9fd  push ecx 
0059b9fe  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059ba04  mov dword ptr [ebp - 0x244], eax 
0059ba0a  jmp 0x59ba16 
0059ba0c  mov dword ptr [ebp - 0x244], 0 
0059ba16  mov dword ptr [ebp - 4], 9 
0059ba1d  mov dword ptr [ebp - 0x154], 0 
0059ba27  mov dword ptr [ebp - 0x15c], 0xb 
0059ba31  lea edx, [ebp - 0x15c] 
0059ba37  lea ecx, [ebp - 0x90] 
0059ba3d  call dword ptr [0x5ea2cc] __vbaVarMove
0059ba43  mov dword ptr [ebp - 4], 0xa 
0059ba4a  mov edx, dword ptr [ebp + 8] 
0059ba4d  mov eax, dword ptr [edx] 
0059ba4f  mov ecx, dword ptr [ebp + 8] 
0059ba52  push ecx 
0059ba53  call dword ptr [eax + 0x318] 
0059ba59  push eax 
0059ba5a  lea edx, [ebp - 0xf8] 
0059ba60  push edx 
0059ba61  call dword ptr [0x5ea358] __vbaObjSet
0059ba67  mov dword ptr [ebp - 0x188], eax 
0059ba6d  lea eax, [ebp - 0x50] 
0059ba70  push eax 
0059ba71  lea ecx, [ebp - 0xe4] 
0059ba77  push ecx 
0059ba78  call dword ptr [0x5ea444] __vbaStrVarVal
0059ba7e  push eax 
0059ba7f  mov edx, dword ptr [ebp - 0x188] 
0059ba85  mov eax, dword ptr [edx] 
0059ba87  mov ecx, dword ptr [ebp - 0x188] 
0059ba8d  push ecx 
0059ba8e  call dword ptr [eax + 0xac] 
0059ba94  mov dword ptr [ebp - 0x18c], eax 
0059ba9a  cmp dword ptr [ebp - 0x18c], 0 
0059baa1  jge 0x59bac9 
0059baa3  push 0xac 
0059baa8  push 0x410d40 
0059baad  mov edx, dword ptr [ebp - 0x188] 
0059bab3  push edx 
0059bab4  mov eax, dword ptr [ebp - 0x18c] 
0059baba  push eax 
0059babb  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059bac1  mov dword ptr [ebp - 0x248], eax 
0059bac7  jmp 0x59bad3 
0059bac9  mov dword ptr [ebp - 0x248], 0 
0059bad3  lea ecx, [ebp - 0xe4] 
0059bad9  call dword ptr [0x5ea510] __vbaFreeStr
0059badf  lea ecx, [ebp - 0xf8] 
0059bae5  call dword ptr [0x5ea514] __vbaFreeObj
0059baeb  mov dword ptr [ebp - 4], 0xb 
0059baf2  mov ecx, dword ptr [ebp + 8] 
0059baf5  mov edx, dword ptr [ecx] 
0059baf7  mov eax, dword ptr [ebp + 8] 
0059bafa  push eax 
0059bafb  call dword ptr [edx + 0x318] 
0059bb01  push eax 
0059bb02  lea ecx, [ebp - 0xf8] 
0059bb08  push ecx 
0059bb09  call dword ptr [0x5ea358] __vbaObjSet
0059bb0f  mov dword ptr [ebp - 0x188], eax 
0059bb15  mov edx, dword ptr [ebp - 0x188] 
0059bb1b  mov eax, dword ptr [edx] 
0059bb1d  mov ecx, dword ptr [ebp - 0x188] 
0059bb23  push ecx 
0059bb24  call dword ptr [eax + 0x194] 
0059bb2a  mov dword ptr [ebp - 0x18c], eax 
0059bb30  cmp dword ptr [ebp - 0x18c], 0 
0059bb37  jge 0x59bb5f 
0059bb39  push 0x194 
0059bb3e  push 0x410d40 
0059bb43  mov edx, dword ptr [ebp - 0x188] 
0059bb49  push edx 
0059bb4a  mov eax, dword ptr [ebp - 0x18c] 
0059bb50  push eax 
0059bb51  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059bb57  mov dword ptr [ebp - 0x24c], eax 
0059bb5d  jmp 0x59bb69 
0059bb5f  mov dword ptr [ebp - 0x24c], 0 
0059bb69  lea ecx, [ebp - 0xf8] 
0059bb6f  call dword ptr [0x5ea514] __vbaFreeObj
0059bb75  mov dword ptr [ebp - 4], 0xc 
0059bb7c  mov dword ptr [ebp - 0x154], 1 
0059bb86  mov dword ptr [ebp - 0x15c], 2 
0059bb90  mov ecx, dword ptr [ebp + 8] 
0059bb93  mov edx, dword ptr [ecx] 
0059bb95  mov eax, dword ptr [ebp + 8] 
0059bb98  push eax 
0059bb99  call dword ptr [edx + 0x318] 
0059bb9f  push eax 
0059bba0  lea ecx, [ebp - 0xf8] 
0059bba6  push ecx 
0059bba7  call dword ptr [0x5ea358] __vbaObjSet
0059bbad  mov dword ptr [ebp - 0x188], eax 
0059bbb3  lea edx, [ebp - 0x180] 
0059bbb9  push edx 
0059bbba  mov eax, dword ptr [ebp - 0x188] 
0059bbc0  mov ecx, dword ptr [eax] 
0059bbc2  mov edx, dword ptr [ebp - 0x188] 
0059bbc8  push edx 
0059bbc9  call dword ptr [ecx + 0xb0] 
0059bbcf  mov dword ptr [ebp - 0x18c], eax 
0059bbd5  cmp dword ptr [ebp - 0x18c], 0 
0059bbdc  jge 0x59bc04 
0059bbde  push 0xb0 
0059bbe3  push 0x410d40 
0059bbe8  mov eax, dword ptr [ebp - 0x188] 
0059bbee  push eax 
0059bbef  mov ecx, dword ptr [ebp - 0x18c] 
0059bbf5  push ecx 
0059bbf6  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059bbfc  mov dword ptr [ebp - 0x250], eax 
0059bc02  jmp 0x59bc0e 
0059bc04  mov dword ptr [ebp - 0x250], 0 
0059bc0e  mov dx, word ptr [ebp - 0x180] 
0059bc15  sub dx, 1 
0059bc19  jo 0x59d968 
0059bc1f  mov word ptr [ebp - 0x164], dx 
0059bc26  mov dword ptr [ebp - 0x16c], 2 
0059bc30  mov dword ptr [ebp - 0x174], 0 
0059bc3a  mov dword ptr [ebp - 0x17c], 2 
0059bc44  lea eax, [ebp - 0x15c] 
0059bc4a  push eax 
0059bc4b  lea ecx, [ebp - 0x16c] 
0059bc51  push ecx 
0059bc52  lea edx, [ebp - 0x17c] 
0059bc58  push edx 
0059bc59  lea eax, [ebp - 0x1b8] 
0059bc5f  push eax 
0059bc60  lea ecx, [ebp - 0x1a8] 
0059bc66  push ecx 
0059bc67  lea edx, [ebp - 0x80] 
0059bc6a  push edx 
0059bc6b  call dword ptr [0x5ea340] __vbaVarForInit
0059bc71  mov dword ptr [ebp - 0x210], eax 
0059bc77  lea ecx, [ebp - 0xf8] 
0059bc7d  call dword ptr [0x5ea514] __vbaFreeObj
0059bc83  jmp 0x59c24f 
0059bc88  mov dword ptr [ebp - 4], 0xd 
0059bc8f  mov eax, dword ptr [ebp + 8] 
0059bc92  mov ecx, dword ptr [eax] 
0059bc94  mov edx, dword ptr [ebp + 8] 
0059bc97  push edx 
0059bc98  call dword ptr [ecx + 0x318] 
0059bc9e  push eax 
0059bc9f  lea eax, [ebp - 0xf8] 
0059bca5  push eax 
0059bca6  call dword ptr [0x5ea358] __vbaObjSet
0059bcac  mov dword ptr [ebp - 0x188], eax 
0059bcb2  lea ecx, [ebp - 0xe4] 
0059bcb8  push ecx 
0059bcb9  lea edx, [ebp - 0x80] 
0059bcbc  push edx 
0059bcbd  call dword ptr [0x5ea450] __vbaI2Var
0059bcc3  push eax 
0059bcc4  mov eax, dword ptr [ebp - 0x188] 
0059bcca  mov ecx, dword ptr [eax] 
0059bccc  mov edx, dword ptr [ebp - 0x188] 
0059bcd2  push edx 
0059bcd3  call dword ptr [ecx + 0xc0] 
0059bcd9  mov dword ptr [ebp - 0x18c], eax 
0059bcdf  cmp dword ptr [ebp - 0x18c], 0 
0059bce6  jge 0x59bd0e 
0059bce8  push 0xc0 
0059bced  push 0x410d40 
0059bcf2  mov eax, dword ptr [ebp - 0x188] 
0059bcf8  push eax 
0059bcf9  mov ecx, dword ptr [ebp - 0x18c] 
0059bcff  push ecx 
0059bd00  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059bd06  mov dword ptr [ebp - 0x254], eax 
0059bd0c  jmp 0x59bd18 
0059bd0e  mov dword ptr [ebp - 0x254], 0 
0059bd18  mov edx, dword ptr [ebp - 0xe4] 
0059bd1e  mov dword ptr [ebp - 0x214], edx 
0059bd24  mov dword ptr [ebp - 0xe4], 0 
0059bd2e  mov eax, dword ptr [ebp - 0x214] 
0059bd34  mov dword ptr [ebp - 0x114], eax 
0059bd3a  mov dword ptr [ebp - 0x11c], 0x8008 
0059bd44  mov dword ptr [ebp - 0x154], 0x410dd4 
0059bd4e  mov dword ptr [ebp - 0x15c], 8 
0059bd58  lea ecx, [ebp - 0x11c] 
0059bd5e  push ecx 
0059bd5f  lea edx, [ebp - 0x50] 
0059bd62  push edx 
0059bd63  lea eax, [ebp - 0x15c] 
0059bd69  push eax 
0059bd6a  lea ecx, [ebp - 0x10c] 
0059bd70  push ecx 
0059bd71  call dword ptr [0x5ea4b0] __vbaVarAdd
0059bd77  push eax 
0059bd78  call dword ptr [0x5ea3c0] __vbaVarTstEq
0059bd7e  mov word ptr [ebp - 0x190], ax 
0059bd85  lea ecx, [ebp - 0xf8] 
0059bd8b  call dword ptr [0x5ea514] __vbaFreeObj
0059bd91  lea edx, [ebp - 0x10c] 
0059bd97  push edx 
0059bd98  lea eax, [ebp - 0x11c] 
0059bd9e  push eax 
0059bd9f  push 2 
0059bda1  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059bda7  add esp, 0xc 
0059bdaa  movsx ecx, word ptr [ebp - 0x190] 
0059bdb1  test ecx, ecx 
0059bdb3  je 0x59c22a 
0059bdb9  mov dword ptr [ebp - 4], 0xe 
0059bdc0  mov edx, dword ptr [ebp + 8] 
0059bdc3  mov word ptr [edx + 0x34], 0xffff 
0059bdc9  mov dword ptr [ebp - 4], 0xf 
0059bdd0  mov edx, 0x410dec 
0059bdd5  lea ecx, [ebp - 0xe4] 
0059bddb  call dword ptr [0x5ea474] __vbaStrCopy
0059bde1  lea eax, [ebp - 0xe4] 
0059bde7  push eax 
0059bde8  call 0x5b6940 
0059bded  lea ecx, [ebp - 0xe4] 
0059bdf3  call dword ptr [0x5ea510] __vbaFreeStr
0059bdf9  mov dword ptr [ebp - 4], 0x10 
0059be00  mov dword ptr [ebp - 0x154], 1 
0059be0a  mov dword ptr [ebp - 0x15c], 2 
0059be14  cmp dword ptr [0x5e0588], 0 
0059be1b  jne 0x59be39 
0059be1d  push 0x5e0588 
0059be22  push 0x4090f8 
0059be27  call dword ptr [0x5ea460] __vbaNew2
0059be2d  mov dword ptr [ebp - 0x258], 0x5e0588 
0059be37  jmp 0x59be43 
0059be39  mov dword ptr [ebp - 0x258], 0x5e0588 
0059be43  mov eax, 0x10 
0059be48  call 0x402370 
0059be4d  mov ecx, esp 
0059be4f  mov edx, dword ptr [ebp - 0x15c] 
0059be55  mov dword ptr [ecx], edx 
0059be57  mov eax, dword ptr [ebp - 0x158] 
0059be5d  mov dword ptr [ecx + 4], eax 
0059be60  mov edx, dword ptr [ebp - 0x154] 
0059be66  mov dword ptr [ecx + 8], edx 
0059be69  mov eax, dword ptr [ebp - 0x150] 
0059be6f  mov dword ptr [ecx + 0xc], eax 
0059be72  push 1 
0059be74  push 0x19 
0059be76  mov ecx, dword ptr [ebp - 0x258] 
0059be7c  mov edx, dword ptr [ecx] 
0059be7e  mov eax, dword ptr [ebp - 0x258] 
0059be84  mov ecx, dword ptr [eax] 
0059be86  mov eax, dword ptr [ecx] 
0059be88  push edx 
0059be89  call dword ptr [eax + 0x34c] 
0059be8f  push eax 
0059be90  lea ecx, [ebp - 0xf8] 
0059be96  push ecx 
0059be97  call dword ptr [0x5ea358] __vbaObjSet
0059be9d  push eax 
0059be9e  lea edx, [ebp - 0x10c] 
0059bea4  push edx 
0059bea5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0059beab  add esp, 0x20 
0059beae  push eax 
0059beaf  call dword ptr [0x5ea450] __vbaI2Var
0059beb5  sub ax, 1 
0059beb9  neg ax 
0059bebc  sbb eax, eax 
0059bebe  inc eax 
0059bebf  neg eax 
0059bec1  mov word ptr [ebp - 0x188], ax 
0059bec8  lea ecx, [ebp - 0xf8] 
0059bece  call dword ptr [0x5ea514] __vbaFreeObj
0059bed4  lea ecx, [ebp - 0x10c] 
0059beda  call dword ptr [0x5ea2d8] __vbaFreeVar
0059bee0  movsx eax, word ptr [ebp - 0x188] 
0059bee7  test eax, eax 
0059bee9  je 0x59bef0 
0059beeb  jmp 0x59bdf9 
0059bef0  mov dword ptr [ebp - 4], 0x12 
0059bef7  cmp dword ptr [0x5e0588], 0 
0059befe  jne 0x59bf1c 
0059bf00  push 0x5e0588 
0059bf05  push 0x4090f8 
0059bf0a  call dword ptr [0x5ea460] __vbaNew2
0059bf10  mov dword ptr [ebp - 0x25c], 0x5e0588 
0059bf1a  jmp 0x59bf26 
0059bf1c  mov dword ptr [ebp - 0x25c], 0x5e0588 
0059bf26  mov ecx, dword ptr [ebp - 0x25c] 
0059bf2c  mov edx, dword ptr [ecx] 
0059bf2e  mov dword ptr [ebp - 0x188], edx 
0059bf34  push 0 
0059bf36  mov eax, dword ptr [ebp - 0x188] 
0059bf3c  mov ecx, dword ptr [eax] 
0059bf3e  mov edx, dword ptr [ebp - 0x188] 
0059bf44  push edx 
0059bf45  call dword ptr [ecx + 0x94] 
0059bf4b  mov dword ptr [ebp - 0x18c], eax 
0059bf51  cmp dword ptr [ebp - 0x18c], 0 
0059bf58  jge 0x59bf80 
0059bf5a  push 0x94 
0059bf5f  push 0x40cc6c 
0059bf64  mov eax, dword ptr [ebp - 0x188] 
0059bf6a  push eax 
0059bf6b  mov ecx, dword ptr [ebp - 0x18c] 
0059bf71  push ecx 
0059bf72  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059bf78  mov dword ptr [ebp - 0x260], eax 
0059bf7e  jmp 0x59bf8a 
0059bf80  mov dword ptr [ebp - 0x260], 0 
0059bf8a  mov dword ptr [ebp - 4], 0x13 
0059bf91  mov edx, dword ptr [0x5e0074] 
0059bf97  push edx 
0059bf98  push 0x410dfc 
0059bf9d  call dword ptr [0x5ea318] __vbaStrCat
0059bfa3  mov edx, eax 
0059bfa5  lea ecx, [ebp - 0xe4] 
0059bfab  call dword ptr [0x5ea4e8] __vbaStrMove
0059bfb1  push eax 
0059bfb2  mov eax, dword ptr [0x5e0048] 
0059bfb7  push eax 
0059bfb8  call dword ptr [0x5ea318] __vbaStrCat
0059bfbe  mov edx, eax 
0059bfc0  lea ecx, [ebp - 0xe8] 
0059bfc6  call dword ptr [0x5ea4e8] __vbaStrMove
0059bfcc  push eax 
0059bfcd  push 0x410e3c 
0059bfd2  call dword ptr [0x5ea318] __vbaStrCat
0059bfd8  mov edx, eax 
0059bfda  lea ecx, [ebp - 0xec] 
0059bfe0  call dword ptr [0x5ea4e8] __vbaStrMove
0059bfe6  push eax 
0059bfe7  mov ecx, dword ptr [0x5e004c] 
0059bfed  push ecx 
0059bfee  call dword ptr [0x5ea318] __vbaStrCat
0059bff4  mov edx, eax 
0059bff6  lea ecx, [ebp - 0xf0] 
0059bffc  call dword ptr [0x5ea4e8] __vbaStrMove
0059c002  push eax 
0059c003  push 0x410e48 
0059c008  call dword ptr [0x5ea318] __vbaStrCat
0059c00e  mov dword ptr [ebp - 0x104], eax 
0059c014  mov dword ptr [ebp - 0x10c], 8 
0059c01e  push 1 
0059c020  lea edx, [ebp - 0x10c] 
0059c026  push edx 
0059c027  call dword ptr [0x5ea3f8] rtcShell
0059c02d  fstp qword ptr [ebp - 0x154] 
0059c033  mov dword ptr [ebp - 0x15c], 5 
0059c03d  lea edx, [ebp - 0x15c] 
0059c043  lea ecx, [ebp - 0xa0] 
0059c049  call dword ptr [0x5ea2cc] __vbaVarMove
0059c04f  lea eax, [ebp - 0xf0] 
0059c055  push eax 
0059c056  lea ecx, [ebp - 0xec] 
0059c05c  push ecx 
0059c05d  lea edx, [ebp - 0xe8] 
0059c063  push edx 
0059c064  lea eax, [ebp - 0xe4] 
0059c06a  push eax 
0059c06b  push 4 
0059c06d  call dword ptr [0x5ea484] __vbaFreeStrList
0059c073  add esp, 0x14 
0059c076  lea ecx, [ebp - 0x10c] 
0059c07c  call dword ptr [0x5ea2d8] __vbaFreeVar
0059c082  mov dword ptr [ebp - 4], 0x14 
0059c089  cmp dword ptr [0x5e136c], 0 
0059c090  jne 0x59c0ae 
0059c092  push 0x5e136c 
0059c097  push 0x40c8e8 
0059c09c  call dword ptr [0x5ea460] __vbaNew2
0059c0a2  mov dword ptr [ebp - 0x264], 0x5e136c 
0059c0ac  jmp 0x59c0b8 
0059c0ae  mov dword ptr [ebp - 0x264], 0x5e136c 
0059c0b8  mov ecx, dword ptr [ebp - 0x264] 
0059c0be  mov edx, dword ptr [ecx] 
0059c0c0  mov dword ptr [ebp - 0x188], edx 
0059c0c6  cmp dword ptr [0x5e0824], 0 
0059c0cd  jne 0x59c0eb 
0059c0cf  push 0x5e0824 
0059c0d4  push 0x4034dc 
0059c0d9  call dword ptr [0x5ea460] __vbaNew2
0059c0df  mov dword ptr [ebp - 0x268], 0x5e0824 
0059c0e9  jmp 0x59c0f5 
0059c0eb  mov dword ptr [ebp - 0x268], 0x5e0824 
0059c0f5  mov eax, dword ptr [ebp - 0x268] 
0059c0fb  mov ecx, dword ptr [eax] 
0059c0fd  push ecx 
0059c0fe  lea edx, [ebp - 0xf8] 
0059c104  push edx 
0059c105  call dword ptr [0x5ea364] __vbaObjSetAddref
0059c10b  push eax 
0059c10c  mov eax, dword ptr [ebp - 0x188] 
0059c112  mov ecx, dword ptr [eax] 
0059c114  mov edx, dword ptr [ebp - 0x188] 
0059c11a  push edx 
0059c11b  call dword ptr [ecx + 0xc] 
0059c11e  mov dword ptr [ebp - 0x18c], eax 
0059c124  cmp dword ptr [ebp - 0x18c], 0 
0059c12b  jge 0x59c150 
0059c12d  push 0xc 
0059c12f  push 0x40c8d8 
0059c134  mov eax, dword ptr [ebp - 0x188] 
0059c13a  push eax 
0059c13b  mov ecx, dword ptr [ebp - 0x18c] 
0059c141  push ecx 
0059c142  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059c148  mov dword ptr [ebp - 0x26c], eax 
0059c14e  jmp 0x59c15a 
0059c150  mov dword ptr [ebp - 0x26c], 0 
0059c15a  lea ecx, [ebp - 0xf8] 
0059c160  call dword ptr [0x5ea514] __vbaFreeObj
0059c166  mov dword ptr [ebp - 4], 0x15 
0059c16d  cmp dword ptr [0x5e0824], 0 
0059c174  jne 0x59c192 
0059c176  push 0x5e0824 
0059c17b  push 0x4034dc 
0059c180  call dword ptr [0x5ea460] __vbaNew2
0059c186  mov dword ptr [ebp - 0x270], 0x5e0824 
0059c190  jmp 0x59c19c 
0059c192  mov dword ptr [ebp - 0x270], 0x5e0824 
0059c19c  mov edx, dword ptr [ebp - 0x270] 
0059c1a2  mov eax, dword ptr [edx] 
0059c1a4  mov ecx, dword ptr [ebp - 0x270] 
0059c1aa  mov edx, dword ptr [ecx] 
0059c1ac  mov ecx, dword ptr [edx] 
0059c1ae  push eax 
0059c1af  call dword ptr [ecx + 0x300] 
0059c1b5  push eax 
0059c1b6  lea edx, [ebp - 0xf8] 
0059c1bc  push edx 
0059c1bd  call dword ptr [0x5ea358] __vbaObjSet
0059c1c3  mov dword ptr [ebp - 0x188], eax 
0059c1c9  push -1 
0059c1cb  mov eax, dword ptr [ebp - 0x188] 
0059c1d1  mov ecx, dword ptr [eax] 
0059c1d3  mov edx, dword ptr [ebp - 0x188] 
0059c1d9  push edx 
0059c1da  call dword ptr [ecx + 0x5c] 
0059c1dd  mov dword ptr [ebp - 0x18c], eax 
0059c1e3  cmp dword ptr [ebp - 0x18c], 0 
0059c1ea  jge 0x59c20f 
0059c1ec  push 0x5c 
0059c1ee  push 0x40e0fc 
0059c1f3  mov eax, dword ptr [ebp - 0x188] 
0059c1f9  push eax 
0059c1fa  mov ecx, dword ptr [ebp - 0x18c] 
0059c200  push ecx 
0059c201  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059c207  mov dword ptr [ebp - 0x274], eax 
0059c20d  jmp 0x59c219 
0059c20f  mov dword ptr [ebp - 0x274], 0 
0059c219  lea ecx, [ebp - 0xf8] 
0059c21f  call dword ptr [0x5ea514] __vbaFreeObj
0059c225  jmp 0x59d814 
0059c22a  mov dword ptr [ebp - 4], 0x18 
0059c231  lea edx, [ebp - 0x1b8] 
0059c237  push edx 
0059c238  lea eax, [ebp - 0x1a8] 
0059c23e  push eax 
0059c23f  lea ecx, [ebp - 0x80] 
0059c242  push ecx 
0059c243  call dword ptr [0x5ea508] __vbaVarForNext
0059c249  mov dword ptr [ebp - 0x210], eax 
0059c24f  cmp dword ptr [ebp - 0x210], 0 
0059c256  jne 0x59bc88 
0059c25c  mov dword ptr [ebp - 4], 0x19 
0059c263  mov edx, dword ptr [ebp + 8] 
0059c266  mov eax, dword ptr [edx] 
0059c268  mov ecx, dword ptr [ebp + 8] 
0059c26b  push ecx 
0059c26c  call dword ptr [eax + 0x318] 
0059c272  push eax 
0059c273  lea edx, [ebp - 0xf8] 
0059c279  push edx 
0059c27a  call dword ptr [0x5ea358] __vbaObjSet
0059c280  mov dword ptr [ebp - 0x188], eax 
0059c286  push 0x410eec 
0059c28b  mov eax, dword ptr [ebp - 0x188] 
0059c291  mov ecx, dword ptr [eax] 
0059c293  mov edx, dword ptr [ebp - 0x188] 
0059c299  push edx 
0059c29a  call dword ptr [ecx + 0xac] 
0059c2a0  mov dword ptr [ebp - 0x18c], eax 
0059c2a6  cmp dword ptr [ebp - 0x18c], 0 
0059c2ad  jge 0x59c2d5 
0059c2af  push 0xac 
0059c2b4  push 0x410d40 
0059c2b9  mov eax, dword ptr [ebp - 0x188] 
0059c2bf  push eax 
0059c2c0  mov ecx, dword ptr [ebp - 0x18c] 
0059c2c6  push ecx 
0059c2c7  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059c2cd  mov dword ptr [ebp - 0x278], eax 
0059c2d3  jmp 0x59c2df 
0059c2d5  mov dword ptr [ebp - 0x278], 0 
0059c2df  lea ecx, [ebp - 0xf8] 
0059c2e5  call dword ptr [0x5ea514] __vbaFreeObj
0059c2eb  mov dword ptr [ebp - 4], 0x1a 
0059c2f2  mov dword ptr [ebp - 0x154], 0x40e250 
0059c2fc  mov dword ptr [ebp - 0x15c], 8 
0059c306  lea edx, [ebp - 0x15c] 
0059c30c  lea ecx, [ebp - 0xe0] 
0059c312  call dword ptr [0x5ea4d0] __vbaVarCopy
0059c318  mov dword ptr [ebp - 4], 0x1b 
0059c31f  mov dword ptr [ebp - 0x154], 1 
0059c329  mov dword ptr [ebp - 0x15c], 2 
0059c333  mov edx, dword ptr [ebp + 8] 
0059c336  mov eax, dword ptr [edx] 
0059c338  mov ecx, dword ptr [ebp + 8] 
0059c33b  push ecx 
0059c33c  call dword ptr [eax + 0x314] 
0059c342  push eax 
0059c343  lea edx, [ebp - 0xf8] 
0059c349  push edx 
0059c34a  call dword ptr [0x5ea358] __vbaObjSet
0059c350  mov dword ptr [ebp - 0x188], eax 
0059c356  lea eax, [ebp - 0x180] 
0059c35c  push eax 
0059c35d  mov ecx, dword ptr [ebp - 0x188] 
0059c363  mov edx, dword ptr [ecx] 
0059c365  mov eax, dword ptr [ebp - 0x188] 
0059c36b  push eax 
0059c36c  call dword ptr [edx + 0xb0] 
0059c372  mov dword ptr [ebp - 0x18c], eax 
0059c378  cmp dword ptr [ebp - 0x18c], 0 
0059c37f  jge 0x59c3a7 
0059c381  push 0xb0 
0059c386  push 0x410d30 
0059c38b  mov ecx, dword ptr [ebp - 0x188] 
0059c391  push ecx 
0059c392  mov edx, dword ptr [ebp - 0x18c] 
0059c398  push edx 
0059c399  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059c39f  mov dword ptr [ebp - 0x27c], eax 
0059c3a5  jmp 0x59c3b1 
0059c3a7  mov dword ptr [ebp - 0x27c], 0 
0059c3b1  mov ax, word ptr [ebp - 0x180] 
0059c3b8  sub ax, 1 
0059c3bc  jo 0x59d968 
0059c3c2  mov word ptr [ebp - 0x164], ax 
0059c3c9  mov dword ptr [ebp - 0x16c], 2 
0059c3d3  mov dword ptr [ebp - 0x174], 0 
0059c3dd  mov dword ptr [ebp - 0x17c], 2 
0059c3e7  lea ecx, [ebp - 0x15c] 
0059c3ed  push ecx 
0059c3ee  lea edx, [ebp - 0x16c] 
0059c3f4  push edx 
0059c3f5  lea eax, [ebp - 0x17c] 
0059c3fb  push eax 
0059c3fc  lea ecx, [ebp - 0x1d8] 
0059c402  push ecx 
0059c403  lea edx, [ebp - 0x1c8] 
0059c409  push edx 
0059c40a  lea eax, [ebp - 0x80] 
0059c40d  push eax 
0059c40e  call dword ptr [0x5ea340] __vbaVarForInit
0059c414  mov dword ptr [ebp - 0x218], eax 
0059c41a  lea ecx, [ebp - 0xf8] 
0059c420  call dword ptr [0x5ea514] __vbaFreeObj
0059c426  jmp 0x59c6ad 
0059c42b  mov dword ptr [ebp - 4], 0x1c 
0059c432  mov ecx, dword ptr [ebp + 8] 
0059c435  mov edx, dword ptr [ecx] 
0059c437  mov eax, dword ptr [ebp + 8] 
0059c43a  push eax 
0059c43b  call dword ptr [edx + 0x314] 
0059c441  push eax 
0059c442  lea ecx, [ebp - 0xf8] 
0059c448  push ecx 
0059c449  call dword ptr [0x5ea358] __vbaObjSet
0059c44f  mov dword ptr [ebp - 0x188], eax 
0059c455  lea edx, [ebp - 0xe4] 
0059c45b  push edx 
0059c45c  lea eax, [ebp - 0x80] 
0059c45f  push eax 
0059c460  call dword ptr [0x5ea450] __vbaI2Var
0059c466  push eax 
0059c467  mov ecx, dword ptr [ebp - 0x188] 
0059c46d  mov edx, dword ptr [ecx] 
0059c46f  mov eax, dword ptr [ebp - 0x188] 
0059c475  push eax 
0059c476  call dword ptr [edx + 0xc0] 
0059c47c  mov dword ptr [ebp - 0x18c], eax 
0059c482  cmp dword ptr [ebp - 0x18c], 0 
0059c489  jge 0x59c4b1 
0059c48b  push 0xc0 
0059c490  push 0x410d30 
0059c495  mov ecx, dword ptr [ebp - 0x188] 
0059c49b  push ecx 
0059c49c  mov edx, dword ptr [ebp - 0x18c] 
0059c4a2  push edx 
0059c4a3  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059c4a9  mov dword ptr [ebp - 0x280], eax 
0059c4af  jmp 0x59c4bb 
0059c4b1  mov dword ptr [ebp - 0x280], 0 
0059c4bb  mov eax, dword ptr [ebp - 0xe4] 
0059c4c1  push eax 
0059c4c2  lea ecx, [ebp - 0xe8] 
0059c4c8  push ecx 
0059c4c9  call dword ptr [0x5ea4b8] __vbaStrToAnsi
0059c4cf  push eax 
0059c4d0  call 0x40c720 
0059c4d5  mov dword ptr [ebp - 0x184], eax 
0059c4db  call dword ptr [0x5ea320] __vbaSetSystemError
0059c4e1  mov edx, dword ptr [ebp - 0x184] 
0059c4e7  mov dword ptr [ebp - 0x154], edx 
0059c4ed  mov dword ptr [ebp - 0x15c], 3 
0059c4f7  lea edx, [ebp - 0x15c] 
0059c4fd  lea ecx, [ebp - 0xd0] 
0059c503  call dword ptr [0x5ea2cc] __vbaVarMove
0059c509  lea eax, [ebp - 0xe8] 
0059c50f  push eax 
0059c510  lea ecx, [ebp - 0xe4] 
0059c516  push ecx 
0059c517  push 2 
0059c519  call dword ptr [0x5ea484] __vbaFreeStrList
0059c51f  add esp, 0xc 
0059c522  lea ecx, [ebp - 0xf8] 
0059c528  call dword ptr [0x5ea514] __vbaFreeObj
0059c52e  mov dword ptr [ebp - 4], 0x1d 
0059c535  mov dword ptr [ebp - 0x154], 5 
0059c53f  mov dword ptr [ebp - 0x15c], 0x8002 
0059c549  lea edx, [ebp - 0xd0] 
0059c54f  push edx 
0059c550  lea eax, [ebp - 0x15c] 
0059c556  push eax 
0059c557  call dword ptr [0x5ea3c0] __vbaVarTstEq
0059c55d  movsx ecx, ax 
0059c560  test ecx, ecx 
0059c562  je 0x59c688 
0059c568  mov dword ptr [ebp - 4], 0x1e 
0059c56f  mov edx, dword ptr [ebp + 8] 
0059c572  mov eax, dword ptr [edx] 
0059c574  mov ecx, dword ptr [ebp + 8] 
0059c577  push ecx 
0059c578  call dword ptr [eax + 0x314] 
0059c57e  push eax 
0059c57f  lea edx, [ebp - 0xf8] 
0059c585  push edx 
0059c586  call dword ptr [0x5ea358] __vbaObjSet
0059c58c  mov dword ptr [ebp - 0x188], eax 
0059c592  lea eax, [ebp - 0xe4] 
0059c598  push eax 
0059c599  lea ecx, [ebp - 0x80] 
0059c59c  push ecx 
0059c59d  call dword ptr [0x5ea450] __vbaI2Var
0059c5a3  push eax 
0059c5a4  mov edx, dword ptr [ebp - 0x188] 
0059c5aa  mov eax, dword ptr [edx] 
0059c5ac  mov ecx, dword ptr [ebp - 0x188] 
0059c5b2  push ecx 
0059c5b3  call dword ptr [eax + 0xc0] 
0059c5b9  mov dword ptr [ebp - 0x18c], eax 
0059c5bf  cmp dword ptr [ebp - 0x18c], 0 
0059c5c6  jge 0x59c5ee 
0059c5c8  push 0xc0 
0059c5cd  push 0x410d30 
0059c5d2  mov edx, dword ptr [ebp - 0x188] 
0059c5d8  push edx 
0059c5d9  mov eax, dword ptr [ebp - 0x18c] 
0059c5df  push eax 
0059c5e0  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059c5e6  mov dword ptr [ebp - 0x284], eax 
0059c5ec  jmp 0x59c5f8 
0059c5ee  mov dword ptr [ebp - 0x284], 0 
0059c5f8  mov ecx, dword ptr [ebp - 0xe4] 
0059c5fe  mov dword ptr [ebp - 0x21c], ecx 
0059c604  mov dword ptr [ebp - 0xe4], 0 
0059c60e  mov edx, dword ptr [ebp - 0x21c] 
0059c614  mov dword ptr [ebp - 0x104], edx 
0059c61a  mov dword ptr [ebp - 0x10c], 8 
0059c624  push 2 
0059c626  lea eax, [ebp - 0x10c] 
0059c62c  push eax 
0059c62d  lea ecx, [ebp - 0x11c] 
0059c633  push ecx 
0059c634  call dword ptr [0x5ea4d8] rtcLeftCharVar
0059c63a  lea edx, [ebp - 0xe0] 
0059c640  push edx 
0059c641  lea eax, [ebp - 0x11c] 
0059c647  push eax 
0059c648  lea ecx, [ebp - 0x12c] 
0059c64e  push ecx 
0059c64f  call dword ptr [0x5ea4b0] __vbaVarAdd
0059c655  mov edx, eax 
0059c657  lea ecx, [ebp - 0xe0] 
0059c65d  call dword ptr [0x5ea2cc] __vbaVarMove
0059c663  lea ecx, [ebp - 0xf8] 
0059c669  call dword ptr [0x5ea514] __vbaFreeObj
0059c66f  lea edx, [ebp - 0x11c] 
0059c675  push edx 
0059c676  lea eax, [ebp - 0x10c] 
0059c67c  push eax 
0059c67d  push 2 
0059c67f  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059c685  add esp, 0xc 
0059c688  mov dword ptr [ebp - 4], 0x20 
0059c68f  lea ecx, [ebp - 0x1d8] 
0059c695  push ecx 
0059c696  lea edx, [ebp - 0x1c8] 
0059c69c  push edx 
0059c69d  lea eax, [ebp - 0x80] 
0059c6a0  push eax 
0059c6a1  call dword ptr [0x5ea508] __vbaVarForNext
0059c6a7  mov dword ptr [ebp - 0x218], eax 
0059c6ad  cmp dword ptr [ebp - 0x218], 0 
0059c6b4  jne 0x59c42b 
0059c6ba  mov dword ptr [ebp - 4], 0x21 
0059c6c1  mov dword ptr [ebp - 0x154], 0x40e250 
0059c6cb  mov dword ptr [ebp - 0x15c], 8 
0059c6d5  lea edx, [ebp - 0x15c] 
0059c6db  lea ecx, [ebp - 0x30] 
0059c6de  call dword ptr [0x5ea4d0] __vbaVarCopy
0059c6e4  mov dword ptr [ebp - 4], 0x22 
0059c6eb  mov dword ptr [ebp - 0x154], 1 
0059c6f5  mov dword ptr [ebp - 0x15c], 2 
0059c6ff  lea edx, [ebp - 0x15c] 
0059c705  lea ecx, [ebp - 0x60] 
0059c708  call dword ptr [0x5ea2cc] __vbaVarMove
0059c70e  mov dword ptr [ebp - 4], 0x25 
0059c715  push -1 
0059c717  call dword ptr [0x5ea354] __vbaOnError
0059c71d  mov dword ptr [ebp - 4], 0x26 
0059c724  mov ecx, dword ptr [ebp + 8] 
0059c727  mov edx, dword ptr [ecx] 
0059c729  mov eax, dword ptr [ebp + 8] 
0059c72c  push eax 
0059c72d  call dword ptr [edx + 0x318] 
0059c733  push eax 
0059c734  lea ecx, [ebp - 0xf8] 
0059c73a  push ecx 
0059c73b  call dword ptr [0x5ea358] __vbaObjSet
0059c741  mov dword ptr [ebp - 0x188], eax 
0059c747  lea edx, [ebp - 0xe4] 
0059c74d  push edx 
0059c74e  mov eax, dword ptr [ebp - 0x188] 
0059c754  mov ecx, dword ptr [eax] 
0059c756  mov edx, dword ptr [ebp - 0x188] 
0059c75c  push edx 
0059c75d  call dword ptr [ecx + 0xa8] 
0059c763  mov dword ptr [ebp - 0x18c], eax 
0059c769  cmp dword ptr [ebp - 0x18c], 0 
0059c770  jge 0x59c798 
0059c772  push 0xa8 
0059c777  push 0x410d40 
0059c77c  mov eax, dword ptr [ebp - 0x188] 
0059c782  push eax 
0059c783  mov ecx, dword ptr [ebp - 0x18c] 
0059c789  push ecx 
0059c78a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059c790  mov dword ptr [ebp - 0x288], eax 
0059c796  jmp 0x59c7a2 
0059c798  mov dword ptr [ebp - 0x288], 0 
0059c7a2  mov edx, dword ptr [ebp - 0xe4] 
0059c7a8  mov dword ptr [ebp - 0x220], edx 
0059c7ae  mov dword ptr [ebp - 0xe4], 0 
0059c7b8  mov eax, dword ptr [ebp - 0x220] 
0059c7be  mov dword ptr [ebp - 0x104], eax 
0059c7c4  mov dword ptr [ebp - 0x10c], 8 
0059c7ce  lea edx, [ebp - 0x10c] 
0059c7d4  lea ecx, [ebp - 0xb0] 
0059c7da  call dword ptr [0x5ea2cc] __vbaVarMove
0059c7e0  lea ecx, [ebp - 0xf8] 
0059c7e6  call dword ptr [0x5ea514] __vbaFreeObj
0059c7ec  mov dword ptr [ebp - 4], 0x27 
0059c7f3  mov ecx, dword ptr [ebp + 8] 
0059c7f6  mov edx, dword ptr [ecx] 
0059c7f8  mov eax, dword ptr [ebp + 8] 
0059c7fb  push eax 
0059c7fc  call dword ptr [edx + 0x318] 
0059c802  push eax 
0059c803  lea ecx, [ebp - 0xf8] 
0059c809  push ecx 
0059c80a  call dword ptr [0x5ea358] __vbaObjSet
0059c810  mov dword ptr [ebp - 0x188], eax 
0059c816  mov dword ptr [ebp - 0x104], 2 
0059c820  mov dword ptr [ebp - 0x10c], 2 
0059c82a  lea edx, [ebp - 0x10c] 
0059c830  push edx 
0059c831  lea eax, [ebp - 0x60] 
0059c834  push eax 
0059c835  call dword ptr [0x5ea4a0] __vbaI4Var
0059c83b  push eax 
0059c83c  lea ecx, [ebp - 0xe0] 
0059c842  push ecx 
0059c843  lea edx, [ebp - 0x11c] 
0059c849  push edx 
0059c84a  call dword ptr [0x5ea394] rtcMidCharVar
0059c850  mov dword ptr [ebp - 0x164], 0x410eec 
0059c85a  mov dword ptr [ebp - 0x16c], 8 
0059c864  lea eax, [ebp - 0x11c] 
0059c86a  push eax 
0059c86b  lea ecx, [ebp - 0x16c] 
0059c871  push ecx 
0059c872  lea edx, [ebp - 0x12c] 
0059c878  push edx 
0059c879  call dword ptr [0x5ea4b0] __vbaVarAdd
0059c87f  push eax 
0059c880  lea eax, [ebp - 0xe4] 
0059c886  push eax 
0059c887  call dword ptr [0x5ea444] __vbaStrVarVal
0059c88d  push eax 
0059c88e  mov ecx, dword ptr [ebp - 0x188] 
0059c894  mov edx, dword ptr [ecx] 
0059c896  mov eax, dword ptr [ebp - 0x188] 
0059c89c  push eax 
0059c89d  call dword ptr [edx + 0xac] 
0059c8a3  mov dword ptr [ebp - 0x18c], eax 
0059c8a9  cmp dword ptr [ebp - 0x18c], 0 
0059c8b0  jge 0x59c8d8 
0059c8b2  push 0xac 
0059c8b7  push 0x410d40 
0059c8bc  mov ecx, dword ptr [ebp - 0x188] 
0059c8c2  push ecx 
0059c8c3  mov edx, dword ptr [ebp - 0x18c] 
0059c8c9  push edx 
0059c8ca  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059c8d0  mov dword ptr [ebp - 0x28c], eax 
0059c8d6  jmp 0x59c8e2 
0059c8d8  mov dword ptr [ebp - 0x28c], 0 
0059c8e2  lea ecx, [ebp - 0xe4] 
0059c8e8  call dword ptr [0x5ea510] __vbaFreeStr
0059c8ee  lea ecx, [ebp - 0xf8] 
0059c8f4  call dword ptr [0x5ea514] __vbaFreeObj
0059c8fa  lea eax, [ebp - 0x12c] 
0059c900  push eax 
0059c901  lea ecx, [ebp - 0x11c] 
0059c907  push ecx 
0059c908  lea edx, [ebp - 0x10c] 
0059c90e  push edx 
0059c90f  push 3 
0059c911  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059c917  add esp, 0x10 
0059c91a  mov dword ptr [ebp - 4], 0x28 
0059c921  mov eax, dword ptr [ebp + 8] 
0059c924  mov ecx, dword ptr [eax] 
0059c926  mov edx, dword ptr [ebp + 8] 
0059c929  push edx 
0059c92a  call dword ptr [ecx + 0x318] 
0059c930  push eax 
0059c931  lea eax, [ebp - 0xf8] 
0059c937  push eax 
0059c938  call dword ptr [0x5ea358] __vbaObjSet
0059c93e  mov dword ptr [ebp - 0x188], eax 
0059c944  lea ecx, [ebp - 0xe4] 
0059c94a  push ecx 
0059c94b  mov edx, dword ptr [ebp - 0x188] 
0059c951  mov eax, dword ptr [edx] 
0059c953  mov ecx, dword ptr [ebp - 0x188] 
0059c959  push ecx 
0059c95a  call dword ptr [eax + 0xa8] 
0059c960  mov dword ptr [ebp - 0x18c], eax 
0059c966  cmp dword ptr [ebp - 0x18c], 0 
0059c96d  jge 0x59c995 
0059c96f  push 0xa8 
0059c974  push 0x410d40 
0059c979  mov edx, dword ptr [ebp - 0x188] 
0059c97f  push edx 
0059c980  mov eax, dword ptr [ebp - 0x18c] 
0059c986  push eax 
0059c987  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059c98d  mov dword ptr [ebp - 0x290], eax 
0059c993  jmp 0x59c99f 
0059c995  mov dword ptr [ebp - 0x290], 0 
0059c99f  mov ecx, dword ptr [ebp - 0xe4] 
0059c9a5  mov dword ptr [ebp - 0x224], ecx 
0059c9ab  mov dword ptr [ebp - 0xe4], 0 
0059c9b5  mov edx, dword ptr [ebp - 0x224] 
0059c9bb  mov dword ptr [ebp - 0x104], edx 
0059c9c1  mov dword ptr [ebp - 0x10c], 0x8008 
0059c9cb  lea eax, [ebp - 0xb0] 
0059c9d1  push eax 
0059c9d2  lea ecx, [ebp - 0x10c] 
0059c9d8  push ecx 
0059c9d9  call dword ptr [0x5ea49c] __vbaVarTstNe
0059c9df  mov word ptr [ebp - 0x190], ax 
0059c9e6  lea ecx, [ebp - 0xf8] 
0059c9ec  call dword ptr [0x5ea514] __vbaFreeObj
0059c9f2  lea ecx, [ebp - 0x10c] 
0059c9f8  call dword ptr [0x5ea2d8] __vbaFreeVar
0059c9fe  movsx edx, word ptr [ebp - 0x190] 
0059ca05  test edx, edx 
0059ca07  je 0x59d52c 
0059ca0d  mov dword ptr [ebp - 4], 0x29 
0059ca14  mov eax, dword ptr [ebp + 8] 
0059ca17  mov ecx, dword ptr [eax] 
0059ca19  mov edx, dword ptr [ebp + 8] 
0059ca1c  push edx 
0059ca1d  call dword ptr [ecx + 0x318] 
0059ca23  push eax 
0059ca24  lea eax, [ebp - 0xf8] 
0059ca2a  push eax 
0059ca2b  call dword ptr [0x5ea358] __vbaObjSet
0059ca31  mov dword ptr [ebp - 0x188], eax 
0059ca37  mov ecx, dword ptr [ebp - 0x188] 
0059ca3d  mov edx, dword ptr [ecx] 
0059ca3f  mov eax, dword ptr [ebp - 0x188] 
0059ca45  push eax 
0059ca46  call dword ptr [edx + 0x194] 
0059ca4c  mov dword ptr [ebp - 0x18c], eax 
0059ca52  cmp dword ptr [ebp - 0x18c], 0 
0059ca59  jge 0x59ca81 
0059ca5b  push 0x194 
0059ca60  push 0x410d40 
0059ca65  mov ecx, dword ptr [ebp - 0x188] 
0059ca6b  push ecx 
0059ca6c  mov edx, dword ptr [ebp - 0x18c] 
0059ca72  push edx 
0059ca73  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059ca79  mov dword ptr [ebp - 0x294], eax 
0059ca7f  jmp 0x59ca8b 
0059ca81  mov dword ptr [ebp - 0x294], 0 
0059ca8b  lea ecx, [ebp - 0xf8] 
0059ca91  call dword ptr [0x5ea514] __vbaFreeObj
0059ca97  mov dword ptr [ebp - 4], 0x2a 
0059ca9e  mov dword ptr [ebp - 0x154], 0x40e250 
0059caa8  mov dword ptr [ebp - 0x15c], 8 
0059cab2  lea edx, [ebp - 0x15c] 
0059cab8  lea ecx, [ebp - 0xc0] 
0059cabe  call dword ptr [0x5ea4d0] __vbaVarCopy
0059cac4  mov dword ptr [ebp - 4], 0x2b 
0059cacb  mov dword ptr [ebp - 0x154], 1 
0059cad5  mov dword ptr [ebp - 0x15c], 2 
0059cadf  mov eax, dword ptr [ebp + 8] 
0059cae2  mov ecx, dword ptr [eax] 
0059cae4  mov edx, dword ptr [ebp + 8] 
0059cae7  push edx 
0059cae8  call dword ptr [ecx + 0x318] 
0059caee  push eax 
0059caef  lea eax, [ebp - 0xf8] 
0059caf5  push eax 
0059caf6  call dword ptr [0x5ea358] __vbaObjSet
0059cafc  mov dword ptr [ebp - 0x188], eax 
0059cb02  lea ecx, [ebp - 0x180] 
0059cb08  push ecx 
0059cb09  mov edx, dword ptr [ebp - 0x188] 
0059cb0f  mov eax, dword ptr [edx] 
0059cb11  mov ecx, dword ptr [ebp - 0x188] 
0059cb17  push ecx 
0059cb18  call dword ptr [eax + 0xb0] 
0059cb1e  mov dword ptr [ebp - 0x18c], eax 
0059cb24  cmp dword ptr [ebp - 0x18c], 0 
0059cb2b  jge 0x59cb53 
0059cb2d  push 0xb0 
0059cb32  push 0x410d40 
0059cb37  mov edx, dword ptr [ebp - 0x188] 
0059cb3d  push edx 
0059cb3e  mov eax, dword ptr [ebp - 0x18c] 
0059cb44  push eax 
0059cb45  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059cb4b  mov dword ptr [ebp - 0x298], eax 
0059cb51  jmp 0x59cb5d 
0059cb53  mov dword ptr [ebp - 0x298], 0 
0059cb5d  mov cx, word ptr [ebp - 0x180] 
0059cb64  mov word ptr [ebp - 0x164], cx 
0059cb6b  mov dword ptr [ebp - 0x16c], 2 
0059cb75  mov dword ptr [ebp - 0x174], 0 
0059cb7f  mov dword ptr [ebp - 0x17c], 2 
0059cb89  lea edx, [ebp - 0x15c] 
0059cb8f  push edx 
0059cb90  lea eax, [ebp - 0x16c] 
0059cb96  push eax 
0059cb97  lea ecx, [ebp - 0x17c] 
0059cb9d  push ecx 
0059cb9e  lea edx, [ebp - 0x1f8] 
0059cba4  push edx 
0059cba5  lea eax, [ebp - 0x1e8] 
0059cbab  push eax 
0059cbac  lea ecx, [ebp - 0x70] 
0059cbaf  push ecx 
0059cbb0  call dword ptr [0x5ea340] __vbaVarForInit
0059cbb6  mov dword ptr [ebp - 0x228], eax 
0059cbbc  lea ecx, [ebp - 0xf8] 
0059cbc2  call dword ptr [0x5ea514] __vbaFreeObj
0059cbc8  jmp 0x59d51f 
0059cbcd  mov dword ptr [ebp - 4], 0x2c 
0059cbd4  mov edx, dword ptr [ebp + 8] 
0059cbd7  mov eax, dword ptr [edx] 
0059cbd9  mov ecx, dword ptr [ebp + 8] 
0059cbdc  push ecx 
0059cbdd  call dword ptr [eax + 0x318] 
0059cbe3  push eax 
0059cbe4  lea edx, [ebp - 0xf8] 
0059cbea  push edx 
0059cbeb  call dword ptr [0x5ea358] __vbaObjSet
0059cbf1  mov dword ptr [ebp - 0x188], eax 
0059cbf7  lea eax, [ebp - 0xe4] 
0059cbfd  push eax 
0059cbfe  lea ecx, [ebp - 0x70] 
0059cc01  push ecx 
0059cc02  call dword ptr [0x5ea450] __vbaI2Var
0059cc08  push eax 
0059cc09  mov edx, dword ptr [ebp - 0x188] 
0059cc0f  mov eax, dword ptr [edx] 
0059cc11  mov ecx, dword ptr [ebp - 0x188] 
0059cc17  push ecx 
0059cc18  call dword ptr [eax + 0xc0] 
0059cc1e  mov dword ptr [ebp - 0x18c], eax 
0059cc24  cmp dword ptr [ebp - 0x18c], 0 
0059cc2b  jge 0x59cc53 
0059cc2d  push 0xc0 
0059cc32  push 0x410d40 
0059cc37  mov edx, dword ptr [ebp - 0x188] 
0059cc3d  push edx 
0059cc3e  mov eax, dword ptr [ebp - 0x18c] 
0059cc44  push eax 
0059cc45  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059cc4b  mov dword ptr [ebp - 0x29c], eax 
0059cc51  jmp 0x59cc5d 
0059cc53  mov dword ptr [ebp - 0x29c], 0 
0059cc5d  mov ecx, dword ptr [ebp + 8] 
0059cc60  mov edx, dword ptr [ecx] 
0059cc62  mov eax, dword ptr [ebp + 8] 
0059cc65  push eax 
0059cc66  call dword ptr [edx + 0x318] 
0059cc6c  push eax 
0059cc6d  lea ecx, [ebp - 0xfc] 
0059cc73  push ecx 
0059cc74  call dword ptr [0x5ea358] __vbaObjSet
0059cc7a  mov dword ptr [ebp - 0x190], eax 
0059cc80  lea edx, [ebp - 0xe8] 
0059cc86  push edx 
0059cc87  mov eax, dword ptr [ebp - 0x190] 
0059cc8d  mov ecx, dword ptr [eax] 
0059cc8f  mov edx, dword ptr [ebp - 0x190] 
0059cc95  push edx 
0059cc96  call dword ptr [ecx + 0xa8] 
0059cc9c  mov dword ptr [ebp - 0x194], eax 
0059cca2  cmp dword ptr [ebp - 0x194], 0 
0059cca9  jge 0x59ccd1 
0059ccab  push 0xa8 
0059ccb0  push 0x410d40 
0059ccb5  mov eax, dword ptr [ebp - 0x190] 
0059ccbb  push eax 
0059ccbc  mov ecx, dword ptr [ebp - 0x194] 
0059ccc2  push ecx 
0059ccc3  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059ccc9  mov dword ptr [ebp - 0x2a0], eax 
0059cccf  jmp 0x59ccdb 
0059ccd1  mov dword ptr [ebp - 0x2a0], 0 
0059ccdb  mov edx, dword ptr [ebp - 0xe4] 
0059cce1  push edx 
0059cce2  mov eax, dword ptr [ebp - 0xe8] 
0059cce8  push eax 
0059cce9  push 0x410ef4 
0059ccee  call dword ptr [0x5ea318] __vbaStrCat
0059ccf4  mov edx, eax 
0059ccf6  lea ecx, [ebp - 0xec] 
0059ccfc  call dword ptr [0x5ea4e8] __vbaStrMove
0059cd02  push eax 
0059cd03  call dword ptr [0x5ea3bc] __vbaStrCmp
0059cd09  neg eax 
0059cd0b  sbb eax, eax 
0059cd0d  inc eax 
0059cd0e  neg eax 
0059cd10  mov word ptr [ebp - 0x198], ax 
0059cd17  lea ecx, [ebp - 0xec] 
0059cd1d  push ecx 
0059cd1e  lea edx, [ebp - 0xe4] 
0059cd24  push edx 
0059cd25  lea eax, [ebp - 0xe8] 
0059cd2b  push eax 
0059cd2c  push 3 
0059cd2e  call dword ptr [0x5ea484] __vbaFreeStrList
0059cd34  add esp, 0x10 
0059cd37  lea ecx, [ebp - 0xfc] 
0059cd3d  push ecx 
0059cd3e  lea edx, [ebp - 0xf8] 
0059cd44  push edx 
0059cd45  push 2 
0059cd47  call dword ptr [0x5ea300] __vbaFreeObjList
0059cd4d  add esp, 0xc 
0059cd50  movsx eax, word ptr [ebp - 0x198] 
0059cd57  test eax, eax 
0059cd59  je 0x59d4fa 
0059cd5f  mov dword ptr [ebp - 4], 0x2d 
0059cd66  mov ecx, dword ptr [ebp + 8] 
0059cd69  mov edx, dword ptr [ecx] 
0059cd6b  mov eax, dword ptr [ebp + 8] 
0059cd6e  push eax 
0059cd6f  call dword ptr [edx + 0x310] 
0059cd75  push eax 
0059cd76  lea ecx, [ebp - 0xfc] 
0059cd7c  push ecx 
0059cd7d  call dword ptr [0x5ea358] __vbaObjSet
0059cd83  mov dword ptr [ebp - 0x190], eax 
0059cd89  mov edx, dword ptr [ebp + 8] 
0059cd8c  mov eax, dword ptr [edx] 
0059cd8e  mov ecx, dword ptr [ebp + 8] 
0059cd91  push ecx 
0059cd92  call dword ptr [eax + 0x318] 
0059cd98  push eax 
0059cd99  lea edx, [ebp - 0xf8] 
0059cd9f  push edx 
0059cda0  call dword ptr [0x5ea358] __vbaObjSet
0059cda6  mov dword ptr [ebp - 0x188], eax 
0059cdac  lea eax, [ebp - 0xe4] 
0059cdb2  push eax 
0059cdb3  lea ecx, [ebp - 0x70] 
0059cdb6  push ecx 
0059cdb7  call dword ptr [0x5ea450] __vbaI2Var
0059cdbd  push eax 
0059cdbe  mov edx, dword ptr [ebp - 0x188] 
0059cdc4  mov eax, dword ptr [edx] 
0059cdc6  mov ecx, dword ptr [ebp - 0x188] 
0059cdcc  push ecx 
0059cdcd  call dword ptr [eax + 0xc0] 
0059cdd3  mov dword ptr [ebp - 0x18c], eax 
0059cdd9  cmp dword ptr [ebp - 0x18c], 0 
0059cde0  jge 0x59ce08 
0059cde2  push 0xc0 
0059cde7  push 0x410d40 
0059cdec  mov edx, dword ptr [ebp - 0x188] 
0059cdf2  push edx 
0059cdf3  mov eax, dword ptr [ebp - 0x18c] 
0059cdf9  push eax 
0059cdfa  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059ce00  mov dword ptr [ebp - 0x2a4], eax 
0059ce06  jmp 0x59ce12 
0059ce08  mov dword ptr [ebp - 0x2a4], 0 
0059ce12  mov ecx, dword ptr [ebp - 0xe4] 
0059ce18  push ecx 
0059ce19  mov edx, dword ptr [ebp - 0x190] 
0059ce1f  mov eax, dword ptr [edx] 
0059ce21  mov ecx, dword ptr [ebp - 0x190] 
0059ce27  push ecx 
0059ce28  call dword ptr [eax + 0xac] 
0059ce2e  mov dword ptr [ebp - 0x194], eax 
0059ce34  cmp dword ptr [ebp - 0x194], 0 
0059ce3b  jge 0x59ce63 
0059ce3d  push 0xac 
0059ce42  push 0x40f0ec 
0059ce47  mov edx, dword ptr [ebp - 0x190] 
0059ce4d  push edx 
0059ce4e  mov eax, dword ptr [ebp - 0x194] 
0059ce54  push eax 
0059ce55  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059ce5b  mov dword ptr [ebp - 0x2a8], eax 
0059ce61  jmp 0x59ce6d 
0059ce63  mov dword ptr [ebp - 0x2a8], 0 
0059ce6d  lea ecx, [ebp - 0xe4] 
0059ce73  call dword ptr [0x5ea510] __vbaFreeStr
0059ce79  lea ecx, [ebp - 0xfc] 
0059ce7f  push ecx 
0059ce80  lea edx, [ebp - 0xf8] 
0059ce86  push edx 
0059ce87  push 2 
0059ce89  call dword ptr [0x5ea300] __vbaFreeObjList
0059ce8f  add esp, 0xc 
0059ce92  mov dword ptr [ebp - 4], 0x2e 
0059ce99  mov eax, dword ptr [ebp + 8] 
0059ce9c  mov ecx, dword ptr [eax] 
0059ce9e  mov edx, dword ptr [ebp + 8] 
0059cea1  push edx 
0059cea2  call dword ptr [ecx + 0x310] 
0059cea8  push eax 
0059cea9  lea eax, [ebp - 0xf8] 
0059ceaf  push eax 
0059ceb0  call dword ptr [0x5ea358] __vbaObjSet
0059ceb6  mov dword ptr [ebp - 0x188], eax 
0059cebc  push 0x410f0c 
0059cec1  mov ecx, dword ptr [ebp - 0x188] 
0059cec7  mov edx, dword ptr [ecx] 
0059cec9  mov eax, dword ptr [ebp - 0x188] 
0059cecf  push eax 
0059ced0  call dword ptr [edx + 0xbc] 
0059ced6  mov dword ptr [ebp - 0x18c], eax 
0059cedc  cmp dword ptr [ebp - 0x18c], 0 
0059cee3  jge 0x59cf0b 
0059cee5  push 0xbc 
0059ceea  push 0x40f0ec 
0059ceef  mov ecx, dword ptr [ebp - 0x188] 
0059cef5  push ecx 
0059cef6  mov edx, dword ptr [ebp - 0x18c] 
0059cefc  push edx 
0059cefd  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059cf03  mov dword ptr [ebp - 0x2ac], eax 
0059cf09  jmp 0x59cf15 
0059cf0b  mov dword ptr [ebp - 0x2ac], 0 
0059cf15  lea ecx, [ebp - 0xf8] 
0059cf1b  call dword ptr [0x5ea514] __vbaFreeObj
0059cf21  mov dword ptr [ebp - 4], 0x2f 
0059cf28  mov eax, dword ptr [ebp + 8] 
0059cf2b  mov ecx, dword ptr [eax] 
0059cf2d  mov edx, dword ptr [ebp + 8] 
0059cf30  push edx 
0059cf31  call dword ptr [ecx + 0x310] 
0059cf37  push eax 
0059cf38  lea eax, [ebp - 0xf8] 
0059cf3e  push eax 
0059cf3f  call dword ptr [0x5ea358] __vbaObjSet
0059cf45  mov dword ptr [ebp - 0x188], eax 
0059cf4b  lea ecx, [ebp - 0x180] 
0059cf51  push ecx 
0059cf52  mov edx, dword ptr [ebp - 0x188] 
0059cf58  mov eax, dword ptr [edx] 
0059cf5a  mov ecx, dword ptr [ebp - 0x188] 
0059cf60  push ecx 
0059cf61  call dword ptr [eax + 0xe8] 
0059cf67  mov dword ptr [ebp - 0x18c], eax 
0059cf6d  cmp dword ptr [ebp - 0x18c], 0 
0059cf74  jge 0x59cf9c 
0059cf76  push 0xe8 
0059cf7b  push 0x40f0ec 
0059cf80  mov edx, dword ptr [ebp - 0x188] 
0059cf86  push edx 
0059cf87  mov eax, dword ptr [ebp - 0x18c] 
0059cf8d  push eax 
0059cf8e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059cf94  mov dword ptr [ebp - 0x2b0], eax 
0059cf9a  jmp 0x59cfa6 
0059cf9c  mov dword ptr [ebp - 0x2b0], 0 
0059cfa6  xor ecx, ecx 
0059cfa8  cmp word ptr [ebp - 0x180], 1 
0059cfb0  sete cl 
0059cfb3  neg ecx 
0059cfb5  mov word ptr [ebp - 0x190], cx 
0059cfbc  lea ecx, [ebp - 0xf8] 
0059cfc2  call dword ptr [0x5ea514] __vbaFreeObj
0059cfc8  movsx edx, word ptr [ebp - 0x190] 
0059cfcf  test edx, edx 
0059cfd1  je 0x59d4fa 
0059cfd7  mov dword ptr [ebp - 4], 0x30 
0059cfde  mov eax, dword ptr [ebp + 8] 
0059cfe1  mov word ptr [eax + 0x34], 0xffff 
0059cfe7  mov dword ptr [ebp - 4], 0x31 
0059cfee  mov edx, 0x410dec 
0059cff3  lea ecx, [ebp - 0xe4] 
0059cff9  call dword ptr [0x5ea474] __vbaStrCopy
0059cfff  lea ecx, [ebp - 0xe4] 
0059d005  push ecx 
0059d006  call 0x5b6940 
0059d00b  lea ecx, [ebp - 0xe4] 
0059d011  call dword ptr [0x5ea510] __vbaFreeStr
0059d017  mov dword ptr [ebp - 4], 0x32 
0059d01e  mov dword ptr [ebp - 0x154], 1 
0059d028  mov dword ptr [ebp - 0x15c], 2 
0059d032  cmp dword ptr [0x5e0588], 0 
0059d039  jne 0x59d057 
0059d03b  push 0x5e0588 
0059d040  push 0x4090f8 
0059d045  call dword ptr [0x5ea460] __vbaNew2
0059d04b  mov dword ptr [ebp - 0x2b4], 0x5e0588 
0059d055  jmp 0x59d061 
0059d057  mov dword ptr [ebp - 0x2b4], 0x5e0588 
0059d061  mov eax, 0x10 
0059d066  call 0x402370 
0059d06b  mov edx, esp 
0059d06d  mov eax, dword ptr [ebp - 0x15c] 
0059d073  mov dword ptr [edx], eax 
0059d075  mov ecx, dword ptr [ebp - 0x158] 
0059d07b  mov dword ptr [edx + 4], ecx 
0059d07e  mov eax, dword ptr [ebp - 0x154] 
0059d084  mov dword ptr [edx + 8], eax 
0059d087  mov ecx, dword ptr [ebp - 0x150] 
0059d08d  mov dword ptr [edx + 0xc], ecx 
0059d090  push 1 
0059d092  push 0x19 
0059d094  mov edx, dword ptr [ebp - 0x2b4] 
0059d09a  mov eax, dword ptr [edx] 
0059d09c  mov ecx, dword ptr [ebp - 0x2b4] 
0059d0a2  mov edx, dword ptr [ecx] 
0059d0a4  mov ecx, dword ptr [edx] 
0059d0a6  push eax 
0059d0a7  call dword ptr [ecx + 0x34c] 
0059d0ad  push eax 
0059d0ae  lea edx, [ebp - 0xf8] 
0059d0b4  push edx 
0059d0b5  call dword ptr [0x5ea358] __vbaObjSet
0059d0bb  push eax 
0059d0bc  lea eax, [ebp - 0x10c] 
0059d0c2  push eax 
0059d0c3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0059d0c9  add esp, 0x20 
0059d0cc  push eax 
0059d0cd  call dword ptr [0x5ea450] __vbaI2Var
0059d0d3  sub ax, 1 
0059d0d7  neg ax 
0059d0da  sbb eax, eax 
0059d0dc  inc eax 
0059d0dd  neg eax 
0059d0df  mov word ptr [ebp - 0x188], ax 
0059d0e6  lea ecx, [ebp - 0xf8] 
0059d0ec  call dword ptr [0x5ea514] __vbaFreeObj
0059d0f2  lea ecx, [ebp - 0x10c] 
0059d0f8  call dword ptr [0x5ea2d8] __vbaFreeVar
0059d0fe  movsx ecx, word ptr [ebp - 0x188] 
0059d105  test ecx, ecx 
0059d107  je 0x59d10e 
0059d109  jmp 0x59d017 
0059d10e  mov dword ptr [ebp - 4], 0x34 
0059d115  mov edx, dword ptr [ebp + 8] 
0059d118  mov eax, dword ptr [edx] 
0059d11a  mov ecx, dword ptr [ebp + 8] 
0059d11d  push ecx 
0059d11e  call dword ptr [eax + 0x2fc] 
0059d124  push eax 
0059d125  lea edx, [ebp - 0xf8] 
0059d12b  push edx 
0059d12c  call dword ptr [0x5ea358] __vbaObjSet
0059d132  mov dword ptr [ebp - 0x188], eax 
0059d138  push 0 
0059d13a  mov eax, dword ptr [ebp - 0x188] 
0059d140  mov ecx, dword ptr [eax] 
0059d142  mov edx, dword ptr [ebp - 0x188] 
0059d148  push edx 
0059d149  call dword ptr [ecx + 0x5c] 
0059d14c  mov dword ptr [ebp - 0x18c], eax 
0059d152  cmp dword ptr [ebp - 0x18c], 0 
0059d159  jge 0x59d17e 
0059d15b  push 0x5c 
0059d15d  push 0x40e0fc 
0059d162  mov eax, dword ptr [ebp - 0x188] 
0059d168  push eax 
0059d169  mov ecx, dword ptr [ebp - 0x18c] 
0059d16f  push ecx 
0059d170  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059d176  mov dword ptr [ebp - 0x2b8], eax 
0059d17c  jmp 0x59d188 
0059d17e  mov dword ptr [ebp - 0x2b8], 0 
0059d188  lea ecx, [ebp - 0xf8] 
0059d18e  call dword ptr [0x5ea514] __vbaFreeObj
0059d194  mov dword ptr [ebp - 4], 0x35 
0059d19b  mov dword ptr [ebp - 0x154], 0 
0059d1a5  mov dword ptr [ebp - 0x15c], 2 
0059d1af  lea edx, [ebp - 0x15c] 
0059d1b5  lea ecx, [ebp - 0x40] 
0059d1b8  call dword ptr [0x5ea2cc] __vbaVarMove
0059d1be  mov dword ptr [ebp - 4], 0x36 
0059d1c5  mov edx, dword ptr [ebp + 8] 
0059d1c8  mov eax, dword ptr [edx] 
0059d1ca  mov ecx, dword ptr [ebp + 8] 
0059d1cd  push ecx 
0059d1ce  call dword ptr [eax + 0x318] 
0059d1d4  push eax 
0059d1d5  lea edx, [ebp - 0xf8] 
0059d1db  push edx 
0059d1dc  call dword ptr [0x5ea358] __vbaObjSet
0059d1e2  mov dword ptr [ebp - 0x188], eax 
0059d1e8  lea eax, [ebp - 0xe4] 
0059d1ee  push eax 
0059d1ef  lea ecx, [ebp - 0x70] 
0059d1f2  push ecx 
0059d1f3  call dword ptr [0x5ea450] __vbaI2Var
0059d1f9  push eax 
0059d1fa  mov edx, dword ptr [ebp - 0x188] 
0059d200  mov eax, dword ptr [edx] 
0059d202  mov ecx, dword ptr [ebp - 0x188] 
0059d208  push ecx 
0059d209  call dword ptr [eax + 0xc0] 
0059d20f  mov dword ptr [ebp - 0x18c], eax 
0059d215  cmp dword ptr [ebp - 0x18c], 0 
0059d21c  jge 0x59d244 
0059d21e  push 0xc0 
0059d223  push 0x410d40 
0059d228  mov edx, dword ptr [ebp - 0x188] 
0059d22e  push edx 
0059d22f  mov eax, dword ptr [ebp - 0x18c] 
0059d235  push eax 
0059d236  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059d23c  mov dword ptr [ebp - 0x2bc], eax 
0059d242  jmp 0x59d24e 
0059d244  mov dword ptr [ebp - 0x2bc], 0 
0059d24e  mov ecx, dword ptr [ebp - 0xe4] 
0059d254  push ecx 
0059d255  push 0x410f28 
0059d25a  call dword ptr [0x5ea318] __vbaStrCat
0059d260  mov edx, eax 
0059d262  lea ecx, [ebp - 0xe8] 
0059d268  call dword ptr [0x5ea4e8] __vbaStrMove
0059d26e  push eax 
0059d26f  mov edx, dword ptr [0x5e0048] 
0059d275  push edx 
0059d276  call dword ptr [0x5ea318] __vbaStrCat
0059d27c  mov edx, eax 
0059d27e  lea ecx, [ebp - 0xec] 
0059d284  call dword ptr [0x5ea4e8] __vbaStrMove
0059d28a  push eax 
0059d28b  push 0x410e3c 
0059d290  call dword ptr [0x5ea318] __vbaStrCat
0059d296  mov edx, eax 
0059d298  lea ecx, [ebp - 0xf0] 
0059d29e  call dword ptr [0x5ea4e8] __vbaStrMove
0059d2a4  push eax 
0059d2a5  mov eax, dword ptr [0x5e004c] 
0059d2aa  push eax 
0059d2ab  call dword ptr [0x5ea318] __vbaStrCat
0059d2b1  mov edx, eax 
0059d2b3  lea ecx, [ebp - 0xf4] 
0059d2b9  call dword ptr [0x5ea4e8] __vbaStrMove
0059d2bf  push eax 
0059d2c0  push 0x410e48 
0059d2c5  call dword ptr [0x5ea318] __vbaStrCat
0059d2cb  mov dword ptr [ebp - 0x104], eax 
0059d2d1  mov dword ptr [ebp - 0x10c], 8 
0059d2db  push 1 
0059d2dd  lea ecx, [ebp - 0x10c] 
0059d2e3  push ecx 
0059d2e4  call dword ptr [0x5ea3f8] rtcShell
0059d2ea  fstp qword ptr [ebp - 0x154] 
0059d2f0  mov dword ptr [ebp - 0x15c], 5 
0059d2fa  lea edx, [ebp - 0x15c] 
0059d300  lea ecx, [ebp - 0xa0] 
0059d306  call dword ptr [0x5ea2cc] __vbaVarMove
0059d30c  lea edx, [ebp - 0xf4] 
0059d312  push edx 
0059d313  lea eax, [ebp - 0xf0] 
0059d319  push eax 
0059d31a  lea ecx, [ebp - 0xec] 
0059d320  push ecx 
0059d321  lea edx, [ebp - 0xe8] 
0059d327  push edx 
0059d328  lea eax, [ebp - 0xe4] 
0059d32e  push eax 
0059d32f  push 5 
0059d331  call dword ptr [0x5ea484] __vbaFreeStrList
0059d337  add esp, 0x18 
0059d33a  lea ecx, [ebp - 0xf8] 
0059d340  call dword ptr [0x5ea514] __vbaFreeObj
0059d346  lea ecx, [ebp - 0x10c] 
0059d34c  call dword ptr [0x5ea2d8] __vbaFreeVar
0059d352  mov dword ptr [ebp - 4], 0x37 
0059d359  cmp dword ptr [0x5e136c], 0 
0059d360  jne 0x59d37e 
0059d362  push 0x5e136c 
0059d367  push 0x40c8e8 
0059d36c  call dword ptr [0x5ea460] __vbaNew2
0059d372  mov dword ptr [ebp - 0x2c0], 0x5e136c 
0059d37c  jmp 0x59d388 
0059d37e  mov dword ptr [ebp - 0x2c0], 0x5e136c 
0059d388  mov ecx, dword ptr [ebp - 0x2c0] 
0059d38e  mov edx, dword ptr [ecx] 
0059d390  mov dword ptr [ebp - 0x188], edx 
0059d396  cmp dword ptr [0x5e0824], 0 
0059d39d  jne 0x59d3bb 
0059d39f  push 0x5e0824 
0059d3a4  push 0x4034dc 
0059d3a9  call dword ptr [0x5ea460] __vbaNew2
0059d3af  mov dword ptr [ebp - 0x2c4], 0x5e0824 
0059d3b9  jmp 0x59d3c5 
0059d3bb  mov dword ptr [ebp - 0x2c4], 0x5e0824 
0059d3c5  mov eax, dword ptr [ebp - 0x2c4] 
0059d3cb  mov ecx, dword ptr [eax] 
0059d3cd  push ecx 
0059d3ce  lea edx, [ebp - 0xf8] 
0059d3d4  push edx 
0059d3d5  call dword ptr [0x5ea364] __vbaObjSetAddref
0059d3db  push eax 
0059d3dc  mov eax, dword ptr [ebp - 0x188] 
0059d3e2  mov ecx, dword ptr [eax] 
0059d3e4  mov edx, dword ptr [ebp - 0x188] 
0059d3ea  push edx 
0059d3eb  call dword ptr [ecx + 0xc] 
0059d3ee  mov dword ptr [ebp - 0x18c], eax 
0059d3f4  cmp dword ptr [ebp - 0x18c], 0 
0059d3fb  jge 0x59d420 
0059d3fd  push 0xc 
0059d3ff  push 0x40c8d8 
0059d404  mov eax, dword ptr [ebp - 0x188] 
0059d40a  push eax 
0059d40b  mov ecx, dword ptr [ebp - 0x18c] 
0059d411  push ecx 
0059d412  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059d418  mov dword ptr [ebp - 0x2c8], eax 
0059d41e  jmp 0x59d42a 
0059d420  mov dword ptr [ebp - 0x2c8], 0 
0059d42a  lea ecx, [ebp - 0xf8] 
0059d430  call dword ptr [0x5ea514] __vbaFreeObj
0059d436  mov dword ptr [ebp - 4], 0x38 
0059d43d  cmp dword ptr [0x5e0824], 0 
0059d444  jne 0x59d462 
0059d446  push 0x5e0824 
0059d44b  push 0x4034dc 
0059d450  call dword ptr [0x5ea460] __vbaNew2
0059d456  mov dword ptr [ebp - 0x2cc], 0x5e0824 
0059d460  jmp 0x59d46c 
0059d462  mov dword ptr [ebp - 0x2cc], 0x5e0824 
0059d46c  mov edx, dword ptr [ebp - 0x2cc] 
0059d472  mov eax, dword ptr [edx] 
0059d474  mov ecx, dword ptr [ebp - 0x2cc] 
0059d47a  mov edx, dword ptr [ecx] 
0059d47c  mov ecx, dword ptr [edx] 
0059d47e  push eax 
0059d47f  call dword ptr [ecx + 0x300] 
0059d485  push eax 
0059d486  lea edx, [ebp - 0xf8] 
0059d48c  push edx 
0059d48d  call dword ptr [0x5ea358] __vbaObjSet
0059d493  mov dword ptr [ebp - 0x188], eax 
0059d499  push -1 
0059d49b  mov eax, dword ptr [ebp - 0x188] 
0059d4a1  mov ecx, dword ptr [eax] 
0059d4a3  mov edx, dword ptr [ebp - 0x188] 
0059d4a9  push edx 
0059d4aa  call dword ptr [ecx + 0x5c] 
0059d4ad  mov dword ptr [ebp - 0x18c], eax 
0059d4b3  cmp dword ptr [ebp - 0x18c], 0 
0059d4ba  jge 0x59d4df 
0059d4bc  push 0x5c 
0059d4be  push 0x40e0fc 
0059d4c3  mov eax, dword ptr [ebp - 0x188] 
0059d4c9  push eax 
0059d4ca  mov ecx, dword ptr [ebp - 0x18c] 
0059d4d0  push ecx 
0059d4d1  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059d4d7  mov dword ptr [ebp - 0x2d0], eax 
0059d4dd  jmp 0x59d4e9 
0059d4df  mov dword ptr [ebp - 0x2d0], 0 
0059d4e9  lea ecx, [ebp - 0xf8] 
0059d4ef  call dword ptr [0x5ea514] __vbaFreeObj
0059d4f5  jmp 0x59d814 
0059d4fa  mov dword ptr [ebp - 4], 0x3c 
0059d501  lea edx, [ebp - 0x1f8] 
0059d507  push edx 
0059d508  lea eax, [ebp - 0x1e8] 
0059d50e  push eax 
0059d50f  lea ecx, [ebp - 0x70] 
0059d512  push ecx 
0059d513  call dword ptr [0x5ea508] __vbaVarForNext
0059d519  mov dword ptr [ebp - 0x228], eax 
0059d51f  cmp dword ptr [ebp - 0x228], 0 
0059d526  jne 0x59cbcd 
0059d52c  mov dword ptr [ebp - 4], 0x3e 
0059d533  mov dword ptr [ebp - 0x154], 2 
0059d53d  mov dword ptr [ebp - 0x15c], 2 
0059d547  lea edx, [ebp - 0x60] 
0059d54a  push edx 
0059d54b  lea eax, [ebp - 0x15c] 
0059d551  push eax 
0059d552  lea ecx, [ebp - 0x10c] 
0059d558  push ecx 
0059d559  call dword ptr [0x5ea4b0] __vbaVarAdd
0059d55f  mov edx, eax 
0059d561  lea ecx, [ebp - 0x60] 
0059d564  call dword ptr [0x5ea2cc] __vbaVarMove
0059d56a  mov dword ptr [ebp - 4], 0x3f 
0059d571  mov dword ptr [ebp - 0x154], 1 
0059d57b  mov dword ptr [ebp - 0x15c], 2 
0059d585  mov dword ptr [ebp - 0x164], 0xc 
0059d58f  mov dword ptr [ebp - 0x16c], 0x8002 
0059d599  lea edx, [ebp - 0x60] 
0059d59c  push edx 
0059d59d  lea eax, [ebp - 0x15c] 
0059d5a3  push eax 
0059d5a4  lea ecx, [ebp - 0x10c] 
0059d5aa  push ecx 
0059d5ab  call dword ptr [0x5ea4b0] __vbaVarAdd
0059d5b1  push eax 
0059d5b2  lea edx, [ebp - 0xe0] 
0059d5b8  push edx 
0059d5b9  lea eax, [ebp - 0x11c] 
0059d5bf  push eax 
0059d5c0  call dword ptr [0x5ea328] __vbaLenVar
0059d5c6  push eax 
0059d5c7  lea ecx, [ebp - 0x12c] 
0059d5cd  push ecx 
0059d5ce  call dword ptr [0x5ea398] __vbaVarCmpGt
0059d5d4  push eax 
0059d5d5  lea edx, [ebp - 0x40] 
0059d5d8  push edx 
0059d5d9  lea eax, [ebp - 0x16c] 
0059d5df  push eax 
0059d5e0  lea ecx, [ebp - 0x13c] 
0059d5e6  push ecx 
0059d5e7  call dword ptr [0x5ea398] __vbaVarCmpGt
0059d5ed  push eax 
0059d5ee  lea edx, [ebp - 0x14c] 
0059d5f4  push edx 
0059d5f5  call dword ptr [0x5ea3d0] __vbaVarOr
0059d5fb  push eax 
0059d5fc  call dword ptr [0x5ea38c] __vbaBoolVarNull
0059d602  mov word ptr [ebp - 0x188], ax 
0059d609  lea ecx, [ebp - 0x10c] 
0059d60f  call dword ptr [0x5ea2d8] __vbaFreeVar
0059d615  movsx eax, word ptr [ebp - 0x188] 
0059d61c  test eax, eax 
0059d61e  je 0x59d624 
0059d620  jmp 0x59d62e 
0059d622  jmp 0x59d629 
0059d624  jmp 0x59c70e 
0059d629  jmp 0x59d814 
0059d62e  mov dword ptr [ebp - 4], 0x46 
0059d635  cmp dword ptr [0x5e0810], 0 
0059d63c  jne 0x59d65a 
0059d63e  push 0x5e0810 
0059d643  push 0x404834 
0059d648  call dword ptr [0x5ea460] __vbaNew2
0059d64e  mov dword ptr [ebp - 0x2d4], 0x5e0810 
0059d658  jmp 0x59d664 
0059d65a  mov dword ptr [ebp - 0x2d4], 0x5e0810 
0059d664  mov ecx, dword ptr [ebp - 0x2d4] 
0059d66a  mov edx, dword ptr [ecx] 
0059d66c  mov eax, dword ptr [ebp - 0x2d4] 
0059d672  mov ecx, dword ptr [eax] 
0059d674  mov eax, dword ptr [ecx] 
0059d676  push edx 
0059d677  call dword ptr [eax + 0x30c] 
0059d67d  push eax 
0059d67e  lea ecx, [ebp - 0xf8] 
0059d684  push ecx 
0059d685  call dword ptr [0x5ea358] __vbaObjSet
0059d68b  mov dword ptr [ebp - 0x188], eax 
0059d691  push 0x410f58 
0059d696  mov edx, dword ptr [ebp - 0x188] 
0059d69c  mov eax, dword ptr [edx] 
0059d69e  mov ecx, dword ptr [ebp - 0x188] 
0059d6a4  push ecx 
0059d6a5  call dword ptr [eax + 0x54] 
0059d6a8  mov dword ptr [ebp - 0x18c], eax 
0059d6ae  cmp dword ptr [ebp - 0x18c], 0 
0059d6b5  jge 0x59d6da 
0059d6b7  push 0x54 
0059d6b9  push 0x40dec4 
0059d6be  mov edx, dword ptr [ebp - 0x188] 
0059d6c4  push edx 
0059d6c5  mov eax, dword ptr [ebp - 0x18c] 
0059d6cb  push eax 
0059d6cc  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059d6d2  mov dword ptr [ebp - 0x2d8], eax 
0059d6d8  jmp 0x59d6e4 
0059d6da  mov dword ptr [ebp - 0x2d8], 0 
0059d6e4  lea ecx, [ebp - 0xf8] 
0059d6ea  call dword ptr [0x5ea514] __vbaFreeObj
0059d6f0  mov dword ptr [ebp - 4], 0x47 
0059d6f7  mov ecx, dword ptr [ebp + 8] 
0059d6fa  mov edx, dword ptr [ecx] 
0059d6fc  mov eax, dword ptr [ebp + 8] 
0059d6ff  push eax 
0059d700  call dword ptr [edx + 0x304] 
0059d706  push eax 
0059d707  lea ecx, [ebp - 0xf8] 
0059d70d  push ecx 
0059d70e  call dword ptr [0x5ea358] __vbaObjSet
0059d714  mov dword ptr [ebp - 0x188], eax 
0059d71a  push -1 
0059d71c  mov edx, dword ptr [ebp - 0x188] 
0059d722  mov eax, dword ptr [edx] 
0059d724  mov ecx, dword ptr [ebp - 0x188] 
0059d72a  push ecx 
0059d72b  call dword ptr [eax + 0x9c] 
0059d731  mov dword ptr [ebp - 0x18c], eax 
0059d737  cmp dword ptr [ebp - 0x18c], 0 
0059d73e  jge 0x59d766 
0059d740  push 0x9c 
0059d745  push 0x40d8e0 
0059d74a  mov edx, dword ptr [ebp - 0x188] 
0059d750  push edx 
0059d751  mov eax, dword ptr [ebp - 0x18c] 
0059d757  push eax 
0059d758  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059d75e  mov dword ptr [ebp - 0x2dc], eax 
0059d764  jmp 0x59d770 
0059d766  mov dword ptr [ebp - 0x2dc], 0 
0059d770  lea ecx, [ebp - 0xf8] 
0059d776  call dword ptr [0x5ea514] __vbaFreeObj
0059d77c  mov dword ptr [ebp - 4], 0x48 
0059d783  cmp dword ptr [0x5e0810], 0 
0059d78a  jne 0x59d7a8 
0059d78c  push 0x5e0810 
0059d791  push 0x404834 
0059d796  call dword ptr [0x5ea460] __vbaNew2
0059d79c  mov dword ptr [ebp - 0x2e0], 0x5e0810 
0059d7a6  jmp 0x59d7b2 
0059d7a8  mov dword ptr [ebp - 0x2e0], 0x5e0810 
0059d7b2  mov ecx, dword ptr [ebp - 0x2e0] 
0059d7b8  mov edx, dword ptr [ecx] 
0059d7ba  mov dword ptr [ebp - 0x188], edx 
0059d7c0  mov eax, dword ptr [ebp - 0x188] 
0059d7c6  mov ecx, dword ptr [eax] 
0059d7c8  mov edx, dword ptr [ebp - 0x188] 
0059d7ce  push edx 
0059d7cf  call dword ptr [ecx + 0x2a8] 
0059d7d5  mov dword ptr [ebp - 0x18c], eax 
0059d7db  cmp dword ptr [ebp - 0x18c], 0 
0059d7e2  jge 0x59d80a 
0059d7e4  push 0x2a8 
0059d7e9  push 0x4109a4 
0059d7ee  mov eax, dword ptr [ebp - 0x188] 
0059d7f4  push eax 
0059d7f5  mov ecx, dword ptr [ebp - 0x18c] 
0059d7fb  push ecx 
0059d7fc  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059d802  mov dword ptr [ebp - 0x2e4], eax 
0059d808  jmp 0x59d814 
0059d80a  mov dword ptr [ebp - 0x2e4], 0 
0059d814  wait  
0059d815  push 0x59d946 
0059d81a  jmp 0x59d892 
0059d81c  lea edx, [ebp - 0xf4] 
0059d822  push edx 
0059d823  lea eax, [ebp - 0xf0] 
0059d829  push eax 
0059d82a  lea ecx, [ebp - 0xec] 
0059d830  push ecx 
0059d831  lea edx, [ebp - 0xe8] 
0059d837  push edx 
0059d838  lea eax, [ebp - 0xe4] 
0059d83e  push eax 
0059d83f  push 5 
0059d841  call dword ptr [0x5ea484] __vbaFreeStrList
0059d847  add esp, 0x18 
0059d84a  lea ecx, [ebp - 0xfc] 
0059d850  push ecx 
0059d851  lea edx, [ebp - 0xf8] 
0059d857  push edx 
0059d858  push 2 
0059d85a  call dword ptr [0x5ea300] __vbaFreeObjList
0059d860  add esp, 0xc 
0059d863  lea eax, [ebp - 0x14c] 
0059d869  push eax 
0059d86a  lea ecx, [ebp - 0x13c] 
0059d870  push ecx 
0059d871  lea edx, [ebp - 0x12c] 
0059d877  push edx 
0059d878  lea eax, [ebp - 0x11c] 
0059d87e  push eax 
0059d87f  lea ecx, [ebp - 0x10c] 
0059d885  push ecx 
0059d886  push 5 
0059d888  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059d88e  add esp, 0x18 
0059d891  ret  
0059d892  lea edx, [ebp - 0x1f8] 
0059d898  push edx 
0059d899  lea eax, [ebp - 0x1e8] 
0059d89f  push eax 
0059d8a0  lea ecx, [ebp - 0x1d8] 
0059d8a6  push ecx 
0059d8a7  lea edx, [ebp - 0x1c8] 
0059d8ad  push edx 
0059d8ae  lea eax, [ebp - 0x1b8] 
0059d8b4  push eax 
0059d8b5  lea ecx, [ebp - 0x1a8] 
0059d8bb  push ecx 
0059d8bc  push 6 
0059d8be  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059d8c4  add esp, 0x1c 
0059d8c7  lea ecx, [ebp - 0x30] 
0059d8ca  call dword ptr [0x5ea2d8] __vbaFreeVar
0059d8d0  lea ecx, [ebp - 0x40] 
0059d8d3  call dword ptr [0x5ea2d8] __vbaFreeVar
0059d8d9  lea ecx, [ebp - 0x50] 
0059d8dc  call dword ptr [0x5ea2d8] __vbaFreeVar
0059d8e2  lea ecx, [ebp - 0x60] 
0059d8e5  call dword ptr [0x5ea2d8] __vbaFreeVar
0059d8eb  lea ecx, [ebp - 0x70] 
0059d8ee  call dword ptr [0x5ea2d8] __vbaFreeVar
0059d8f4  lea ecx, [ebp - 0x80] 
0059d8f7  call dword ptr [0x5ea2d8] __vbaFreeVar
0059d8fd  lea ecx, [ebp - 0x90] 
0059d903  call dword ptr [0x5ea2d8] __vbaFreeVar
0059d909  lea ecx, [ebp - 0xa0] 
0059d90f  call dword ptr [0x5ea2d8] __vbaFreeVar
0059d915  lea ecx, [ebp - 0xb0] 
0059d91b  call dword ptr [0x5ea2d8] __vbaFreeVar
0059d921  lea ecx, [ebp - 0xc0] 
0059d927  call dword ptr [0x5ea2d8] __vbaFreeVar
0059d92d  lea ecx, [ebp - 0xd0] 
0059d933  call dword ptr [0x5ea2d8] __vbaFreeVar
0059d939  lea ecx, [ebp - 0xe0] 
0059d93f  call dword ptr [0x5ea2d8] __vbaFreeVar
0059d945  ret  
0059d946  mov edx, dword ptr [ebp + 8] 
0059d949  mov eax, dword ptr [edx] 
0059d94b  mov ecx, dword ptr [ebp + 8] 
0059d94e  push ecx 
0059d94f  call dword ptr [eax + 8] 
0059d952  mov eax, dword ptr [ebp - 0x10] 
0059d955  mov ecx, dword ptr [ebp - 0x20] 
0059d958  mov dword ptr fs:[0], ecx 
0059d95f  pop edi 
0059d960  pop esi 
0059d961  pop ebx 
0059d962  mov esp, ebp 
0059d964  pop ebp 
0059d965  ret 4 
0059d968  call dword ptr [0x5ea458] __vbaErrorOverflow
0059d96e  int3  
0059d96f  int3  
