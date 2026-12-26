004b80b0  push ebp 
004b80b1  mov ebp, esp 
004b80b3  sub esp, 0xc 
004b80b6  push 0x401096 
004b80bb  mov eax, dword ptr fs:[0] 
004b80c1  push eax 
004b80c2  mov dword ptr fs:[0], esp 
004b80c9  sub esp, 0x70 
004b80cc  push ebx 
004b80cd  push esi 
004b80ce  mov esi, dword ptr [ebp + 8] 
004b80d1  push edi 
004b80d2  mov eax, esi 
004b80d4  and esi, 0xfffffffe 
004b80d7  mov ecx, dword ptr [esi] 
004b80d9  mov dword ptr [ebp - 0xc], esp 
004b80dc  and eax, 1 
004b80df  mov dword ptr [ebp - 8], 0x401038 
004b80e6  push esi 
004b80e7  mov dword ptr [ebp - 4], eax 
004b80ea  mov dword ptr [ebp + 8], esi 
004b80ed  call dword ptr [ecx + 4] 
004b80f0  mov edx, dword ptr [esi] 
004b80f2  xor edi, edi 
004b80f4  push esi 
004b80f5  mov dword ptr [ebp - 0x18], edi 
004b80f8  mov dword ptr [ebp - 0x1c], edi 
004b80fb  mov dword ptr [ebp - 0x20], edi 
004b80fe  mov dword ptr [ebp - 0x24], edi 
004b8101  mov dword ptr [ebp - 0x28], edi 
004b8104  mov dword ptr [ebp - 0x2c], edi 
004b8107  mov dword ptr [ebp - 0x3c], edi 
004b810a  mov dword ptr [ebp - 0x4c], edi 
004b810d  call dword ptr [edx + 0x300] 
004b8113  mov ebx, dword ptr [0x4ba120] 
004b8119  push eax 
004b811a  lea eax, [ebp - 0x2c] 
004b811d  push eax 
004b811e  call ebx 
004b8120  mov ecx, dword ptr [esi] 
004b8122  push 0x4022f4 
004b8127  push edi 
004b8128  push 4 
004b812a  push esi 
004b812b  mov dword ptr [ebp - 0x70], eax 
004b812e  call dword ptr [ecx + 0x314] 
004b8134  push eax 
004b8135  lea edx, [ebp - 0x18] 
004b8138  push edx 
004b8139  call ebx 
004b813b  push eax 
004b813c  lea eax, [ebp - 0x3c] 
004b813f  push eax 
004b8140  call dword ptr [0x4ba144] __vbaLateIdCallLd
004b8146  add esp, 0x10 
004b8149  push eax 
004b814a  call dword ptr [0x4ba13c] __vbaCastObjVar
004b8150  push eax 
004b8151  lea ecx, [ebp - 0x1c] 
004b8154  push ecx 
004b8155  call ebx 
004b8157  mov dx, word ptr [esi + 0x3e] 
004b815b  add dx, 1 
004b815f  jo 0x4b82de 
004b8165  mov word ptr [ebp - 0x44], dx 
004b8169  lea ecx, [ebp - 0x20] 
004b816c  push ecx 
004b816d  lea edx, [ebp - 0x4c] 
004b8170  mov ebx, eax 
004b8172  push edx 
004b8173  mov dword ptr [ebp - 0x4c], 2 
004b817a  mov eax, dword ptr [ebx] 
004b817c  push ebx 
004b817d  call dword ptr [eax + 0x24] 
004b8180  cmp eax, edi 
004b8182  jge 0x4b8193 
004b8184  push 0x24 
004b8186  push 0x4022f4 
004b818b  push ebx 
004b818c  push eax 
004b818d  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b8193  mov eax, dword ptr [ebp - 0x20] 
004b8196  mov ecx, dword ptr [eax] 
004b8198  lea edx, [ebp - 0x24] 
004b819b  push edx 
004b819c  push eax 
004b819d  mov ebx, eax 
004b819f  call dword ptr [ecx + 0x34] 
004b81a2  cmp eax, edi 
004b81a4  jge 0x4b81b5 
004b81a6  push 0x34 
004b81a8  push 0x402304 
004b81ad  push ebx 
004b81ae  push eax 
004b81af  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b81b5  mov eax, dword ptr [ebp - 0x24] 
004b81b8  mov ecx, dword ptr [ebp - 0x70] 
004b81bb  push eax 
004b81bc  lea edx, [ebp - 0x28] 
004b81bf  mov dword ptr [ebp - 0x24], edi 
004b81c2  mov ebx, dword ptr [ecx] 
004b81c4  push edx 
004b81c5  call dword ptr [0x4ba120] __vbaObjSet
004b81cb  push eax 
004b81cc  mov dword ptr [ebp - 0x84], ebx 
004b81d2  mov ebx, dword ptr [ebp - 0x70] 
004b81d5  mov eax, dword ptr [ebp - 0x84] 
004b81db  push ebx 
004b81dc  call dword ptr [eax + 0x64] 
004b81df  cmp eax, edi 
004b81e1  jge 0x4b81f2 
004b81e3  push 0x64 
004b81e5  push 0x4022dc 
004b81ea  push ebx 
004b81eb  push eax 
004b81ec  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b81f2  lea ecx, [ebp - 0x2c] 
004b81f5  push ecx 
004b81f6  lea edx, [ebp - 0x28] 
004b81f9  push edx 
004b81fa  lea eax, [ebp - 0x20] 
004b81fd  push eax 
004b81fe  lea ecx, [ebp - 0x1c] 
004b8201  push ecx 
004b8202  lea edx, [ebp - 0x18] 
004b8205  push edx 
004b8206  push 5 
004b8208  call dword ptr [0x4ba10c] __vbaFreeObjList
004b820e  add esp, 0x18 
004b8211  lea eax, [ebp - 0x4c] 
004b8214  push eax 
004b8215  lea ecx, [ebp - 0x3c] 
004b8218  push ecx 
004b8219  push 2 
004b821b  call dword ptr [0x4ba104] __vbaFreeVarList
004b8221  mov ax, word ptr [esi + 0x3e] 
004b8225  add esp, 0xc 
004b8228  add ax, 1 
004b822c  jo 0x4b82de 
004b8232  cmp ax, 0xc 
004b8236  mov word ptr [esi + 0x3e], ax 
004b823a  jne 0x4b827d 
004b823c  mov edx, dword ptr [esi] 
004b823e  push esi 
004b823f  mov word ptr [esi + 0x3e], di 
004b8243  call dword ptr [edx + 0x304] 
004b8249  push eax 
004b824a  lea eax, [ebp - 0x18] 
004b824d  push eax 
004b824e  call dword ptr [0x4ba120] __vbaObjSet
004b8254  mov esi, eax 
004b8256  mov ecx, dword ptr [esi] 
004b8258  push 0x402318 
004b825d  push esi 
004b825e  call dword ptr [ecx + 0x74] 
004b8261  cmp eax, edi 
004b8263  jge 0x4b8274 
004b8265  push 0x74 
004b8267  push 0x402328 
004b826c  push esi 
004b826d  push eax 
004b826e  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b8274  lea ecx, [ebp - 0x18] 
004b8277  call dword ptr [0x4ba1a8] __vbaFreeObj
004b827d  mov dword ptr [ebp - 4], edi 
004b8280  push 0x4b82bf 
004b8285  jmp 0x4b82be 
004b8287  lea edx, [ebp - 0x2c] 
004b828a  push edx 
004b828b  lea eax, [ebp - 0x28] 
004b828e  push eax 
004b828f  lea ecx, [ebp - 0x24] 
004b8292  push ecx 
004b8293  lea edx, [ebp - 0x20] 
004b8296  push edx 
004b8297  lea eax, [ebp - 0x1c] 
004b829a  push eax 
004b829b  lea ecx, [ebp - 0x18] 
004b829e  push ecx 
004b829f  push 6 
004b82a1  call dword ptr [0x4ba10c] __vbaFreeObjList
004b82a7  add esp, 0x1c 
004b82aa  lea edx, [ebp - 0x4c] 
004b82ad  push edx 
004b82ae  lea eax, [ebp - 0x3c] 
004b82b1  push eax 
004b82b2  push 2 
004b82b4  call dword ptr [0x4ba104] __vbaFreeVarList
004b82ba  add esp, 0xc 
004b82bd  ret  
004b82be  ret  
004b82bf  mov eax, dword ptr [ebp + 8] 
004b82c2  mov ecx, dword ptr [eax] 
004b82c4  push eax 
004b82c5  call dword ptr [ecx + 8] 
004b82c8  mov ecx, dword ptr [ebp - 0x14] 
004b82cb  mov eax, dword ptr [ebp - 4] 
004b82ce  pop edi 
004b82cf  pop esi 
004b82d0  mov dword ptr fs:[0], ecx 
004b82d7  pop ebx 
004b82d8  mov esp, ebp 
004b82da  pop ebp 
004b82db  ret 4 
004b82de  call dword ptr [0x4ba168] __vbaErrorOverflow
004b82e4  nop  
004b82e5  nop  
004b82e6  nop  
004b82e7  nop  
004b82e8  nop  
004b82e9  nop  
004b82ea  nop  
004b82eb  nop  
004b82ec  nop  
004b82ed  nop  
004b82ee  nop  
004b82ef  nop  
