005dc610  push ebp 
005dc611  mov ebp, esp 
005dc613  sub esp, 0xc 
005dc616  push 0x402376 
005dc61b  mov eax, dword ptr fs:[0] 
005dc621  push eax 
005dc622  mov dword ptr fs:[0], esp 
005dc629  sub esp, 0xa0 
005dc62f  push ebx 
005dc630  push esi 
005dc631  push edi 
005dc632  mov edi, dword ptr [ebp + 8] 
005dc635  mov eax, edi 
005dc637  and edi, 0xfffffffe 
005dc63a  mov ecx, dword ptr [edi] 
005dc63c  mov dword ptr [ebp - 0xc], esp 
005dc63f  and eax, 1 
005dc642  mov dword ptr [ebp - 8], 0x402310 
005dc649  push edi 
005dc64a  mov dword ptr [ebp - 4], eax 
005dc64d  mov dword ptr [ebp + 8], edi 
005dc650  call dword ptr [ecx + 4] 
005dc653  xor esi, esi 
005dc655  push 0x5e017c 
005dc65a  lea edx, [ebp - 0x64] 
005dc65d  mov dword ptr [ebp - 0x64], esi 
005dc660  push edx 
005dc661  mov dword ptr [ebp - 0x18], esi 
005dc664  mov dword ptr [ebp - 0x1c], esi 
005dc667  mov dword ptr [ebp - 0x20], esi 
005dc66a  mov dword ptr [ebp - 0x24], esi 
005dc66d  mov dword ptr [ebp - 0x28], esi 
005dc670  mov dword ptr [ebp - 0x2c], esi 
005dc673  mov dword ptr [ebp - 0x30], esi 
005dc676  mov dword ptr [ebp - 0x34], esi 
005dc679  mov dword ptr [ebp - 0x44], esi 
005dc67c  mov dword ptr [ebp - 0x54], esi 
005dc67f  mov dword ptr [ebp - 0x74], esi 
005dc682  mov dword ptr [ebp - 0x5c], 1 
005dc689  mov dword ptr [ebp - 0x64], 0x8002 
005dc690  call dword ptr [0x5ea3c0] __vbaVarTstEq
005dc696  test ax, ax 
005dc699  je 0x5dc6c0 
005dc69b  mov edx, 0x413410 
005dc6a0  lea ecx, [ebp - 0x18] 
005dc6a3  call dword ptr [0x5ea474] __vbaStrCopy
005dc6a9  lea eax, [ebp - 0x18] 
005dc6ac  push eax 
005dc6ad  call 0x5b0550 
005dc6b2  lea ecx, [ebp - 0x18] 
005dc6b5  call dword ptr [0x5ea510] __vbaFreeStr
005dc6bb  jmp 0x5dcca2 
005dc6c0  cmp dword ptr [0x5e0574], esi 
005dc6c6  jne 0x5dc6d8 
005dc6c8  push 0x5e0574 
005dc6cd  push 0x402f1c 
005dc6d2  call dword ptr [0x5ea460] __vbaNew2
005dc6d8  mov ebx, dword ptr [0x5e0574] 
005dc6de  mov edx, 0x5e04a8 
005dc6e3  lea ecx, [ebp - 0x44] 
005dc6e6  call dword ptr [0x5ea4d0] __vbaVarCopy
005dc6ec  mov ecx, dword ptr [ebx] 
005dc6ee  lea edx, [ebp - 0x44] 
005dc6f1  push edx 
005dc6f2  push ebx 
005dc6f3  call dword ptr [ecx + 0x6fc] 
005dc6f9  cmp eax, esi 
005dc6fb  jge 0x5dc70f 
005dc6fd  push 0x6fc 
005dc702  push 0x40cbb8 
005dc707  push ebx 
005dc708  push eax 
005dc709  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dc70f  lea ecx, [ebp - 0x44] 
005dc712  call dword ptr [0x5ea2d8] __vbaFreeVar
005dc718  mov eax, dword ptr [edi] 
005dc71a  push edi 
005dc71b  call dword ptr [eax + 0x308] 
005dc721  mov esi, dword ptr [0x5ea358] 
005dc727  push eax 
005dc728  lea ecx, [ebp - 0x2c] 
005dc72b  push ecx 
005dc72c  call esi 
005dc72e  mov ecx, dword ptr [ebp + 0xc] 
005dc731  mov ebx, eax 
005dc733  mov edx, dword ptr [ebx] 
005dc735  lea eax, [ebp - 0x30] 
005dc738  push eax 
005dc739  xor eax, eax 
005dc73b  mov ax, word ptr [ecx] 
005dc73e  push eax 
005dc73f  push ebx 
005dc740  call dword ptr [edx + 0x40] 
005dc743  test eax, eax 
005dc745  jge 0x5dc756 
005dc747  push 0x40 
005dc749  push 0x40dadc 
005dc74e  push ebx 
005dc74f  push eax 
005dc750  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dc756  mov ecx, dword ptr [ebp - 0x30] 
005dc759  mov edx, dword ptr [edi] 
005dc75b  push 0x40c928 
005dc760  push 0 
005dc762  push 4 
005dc764  push edi 
005dc765  mov dword ptr [ebp - 0x90], ecx 
005dc76b  call dword ptr [edx + 0x320] 
005dc771  push eax 
005dc772  lea eax, [ebp - 0x1c] 
005dc775  push eax 
005dc776  call esi 
005dc778  push eax 
005dc779  lea ecx, [ebp - 0x44] 
005dc77c  push ecx 
005dc77d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005dc783  add esp, 0x10 
005dc786  push eax 
005dc787  call dword ptr [0x5ea3d4] __vbaCastObjVar
005dc78d  push eax 
005dc78e  lea edx, [ebp - 0x20] 
005dc791  push edx 
005dc792  call esi 
005dc794  lea ecx, [ebp - 0x24] 
005dc797  push ecx 
005dc798  lea edx, [ebp - 0x54] 
005dc79b  mov ebx, eax 
005dc79d  push edx 
005dc79e  mov dword ptr [ebp - 0x4c], 5 
005dc7a5  mov dword ptr [ebp - 0x54], 2 
005dc7ac  mov eax, dword ptr [ebx] 
005dc7ae  push ebx 
005dc7af  call dword ptr [eax + 0x24] 
005dc7b2  test eax, eax 
005dc7b4  jge 0x5dc7c5 
005dc7b6  push 0x24 
005dc7b8  push 0x40c928 
005dc7bd  push ebx 
005dc7be  push eax 
005dc7bf  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dc7c5  mov eax, dword ptr [ebp - 0x24] 
005dc7c8  mov ecx, dword ptr [eax] 
005dc7ca  lea edx, [ebp - 0x28] 
005dc7cd  push edx 
005dc7ce  push eax 
005dc7cf  mov ebx, eax 
005dc7d1  call dword ptr [ecx + 0x34] 
005dc7d4  test eax, eax 
005dc7d6  jge 0x5dc7e7 
005dc7d8  push 0x34 
005dc7da  push 0x40c970 
005dc7df  push ebx 
005dc7e0  push eax 
005dc7e1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dc7e7  mov eax, dword ptr [ebp - 0x28] 
005dc7ea  mov ecx, dword ptr [ebp - 0x90] 
005dc7f0  push eax 
005dc7f1  lea edx, [ebp - 0x34] 
005dc7f4  mov dword ptr [ebp - 0x28], 0 
005dc7fb  mov ebx, dword ptr [ecx] 
005dc7fd  push edx 
005dc7fe  call esi 
005dc800  push eax 
005dc801  mov dword ptr [ebp - 0xac], ebx 
005dc807  mov ebx, dword ptr [ebp - 0x90] 
005dc80d  mov eax, dword ptr [ebp - 0xac] 
005dc813  push ebx 
005dc814  call dword ptr [eax + 0x5c] 
005dc817  test eax, eax 
005dc819  jge 0x5dc82a 
005dc81b  push 0x5c 
005dc81d  push 0x40c980 
005dc822  push ebx 
005dc823  push eax 
005dc824  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dc82a  lea ecx, [ebp - 0x30] 
005dc82d  push ecx 
005dc82e  lea edx, [ebp - 0x34] 
005dc831  push edx 
005dc832  lea eax, [ebp - 0x2c] 
005dc835  push eax 
005dc836  lea ecx, [ebp - 0x24] 
005dc839  push ecx 
005dc83a  lea edx, [ebp - 0x20] 
005dc83d  push edx 
005dc83e  lea eax, [ebp - 0x1c] 
005dc841  push eax 
005dc842  push 6 
005dc844  call dword ptr [0x5ea300] __vbaFreeObjList
005dc84a  add esp, 0x1c 
005dc84d  lea ecx, [ebp - 0x54] 
005dc850  push ecx 
005dc851  lea edx, [ebp - 0x44] 
005dc854  push edx 
005dc855  push 2 
005dc857  call dword ptr [0x5ea2f0] __vbaFreeVarList
005dc85d  mov eax, dword ptr [edi] 
005dc85f  add esp, 0xc 
005dc862  push edi 
005dc863  call dword ptr [eax + 0x304] 
005dc869  push eax 
005dc86a  lea ecx, [ebp - 0x2c] 
005dc86d  push ecx 
005dc86e  call esi 
005dc870  mov ecx, dword ptr [ebp + 0xc] 
005dc873  mov ebx, eax 
005dc875  mov edx, dword ptr [ebx] 
005dc877  lea eax, [ebp - 0x30] 
005dc87a  push eax 
005dc87b  xor eax, eax 
005dc87d  mov ax, word ptr [ecx] 
005dc880  push eax 
005dc881  push ebx 
005dc882  call dword ptr [edx + 0x40] 
005dc885  test eax, eax 
005dc887  jge 0x5dc898 
005dc889  push 0x40 
005dc88b  push 0x40dadc 
005dc890  push ebx 
005dc891  push eax 
005dc892  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dc898  mov ecx, dword ptr [ebp - 0x30] 
005dc89b  mov edx, dword ptr [edi] 
005dc89d  push 0x40c928 
005dc8a2  push 0 
005dc8a4  push 4 
005dc8a6  push edi 
005dc8a7  mov dword ptr [ebp - 0x90], ecx 
005dc8ad  call dword ptr [edx + 0x320] 
005dc8b3  push eax 
005dc8b4  lea eax, [ebp - 0x1c] 
005dc8b7  push eax 
005dc8b8  call esi 
005dc8ba  push eax 
005dc8bb  lea ecx, [ebp - 0x44] 
005dc8be  push ecx 
005dc8bf  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005dc8c5  add esp, 0x10 
005dc8c8  push eax 
005dc8c9  call dword ptr [0x5ea3d4] __vbaCastObjVar
005dc8cf  push eax 
005dc8d0  lea edx, [ebp - 0x20] 
005dc8d3  push edx 
005dc8d4  call esi 
005dc8d6  lea ecx, [ebp - 0x24] 
005dc8d9  push ecx 
005dc8da  lea edx, [ebp - 0x54] 
005dc8dd  mov ebx, eax 
005dc8df  push edx 
005dc8e0  mov dword ptr [ebp - 0x4c], 4 
005dc8e7  mov dword ptr [ebp - 0x54], 2 
005dc8ee  mov eax, dword ptr [ebx] 
005dc8f0  push ebx 
005dc8f1  call dword ptr [eax + 0x24] 
005dc8f4  test eax, eax 
005dc8f6  jge 0x5dc907 
005dc8f8  push 0x24 
005dc8fa  push 0x40c928 
005dc8ff  push ebx 
005dc900  push eax 
005dc901  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dc907  mov eax, dword ptr [ebp - 0x24] 
005dc90a  mov ecx, dword ptr [eax] 
005dc90c  lea edx, [ebp - 0x28] 
005dc90f  push edx 
005dc910  push eax 
005dc911  mov ebx, eax 
005dc913  call dword ptr [ecx + 0x34] 
005dc916  test eax, eax 
005dc918  jge 0x5dc929 
005dc91a  push 0x34 
005dc91c  push 0x40c970 
005dc921  push ebx 
005dc922  push eax 
005dc923  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dc929  mov eax, dword ptr [ebp - 0x28] 
005dc92c  mov ecx, dword ptr [ebp - 0x90] 
005dc932  push eax 
005dc933  lea edx, [ebp - 0x34] 
005dc936  mov dword ptr [ebp - 0x28], 0 
005dc93d  mov ebx, dword ptr [ecx] 
005dc93f  push edx 
005dc940  call esi 
005dc942  push eax 
005dc943  mov dword ptr [ebp - 0xb0], ebx 
005dc949  mov ebx, dword ptr [ebp - 0x90] 
005dc94f  mov eax, dword ptr [ebp - 0xb0] 
005dc955  push ebx 
005dc956  call dword ptr [eax + 0x5c] 
005dc959  test eax, eax 
005dc95b  jge 0x5dc96c 
005dc95d  push 0x5c 
005dc95f  push 0x40c980 
005dc964  push ebx 
005dc965  push eax 
005dc966  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dc96c  lea ecx, [ebp - 0x30] 
005dc96f  push ecx 
005dc970  lea edx, [ebp - 0x34] 
005dc973  push edx 
005dc974  lea eax, [ebp - 0x2c] 
005dc977  push eax 
005dc978  lea ecx, [ebp - 0x24] 
005dc97b  push ecx 
005dc97c  lea edx, [ebp - 0x20] 
005dc97f  push edx 
005dc980  lea eax, [ebp - 0x1c] 
005dc983  push eax 
005dc984  push 6 
005dc986  call dword ptr [0x5ea300] __vbaFreeObjList
005dc98c  add esp, 0x1c 
005dc98f  lea ecx, [ebp - 0x54] 
005dc992  push ecx 
005dc993  lea edx, [ebp - 0x44] 
005dc996  push edx 
005dc997  push 2 
005dc999  call dword ptr [0x5ea2f0] __vbaFreeVarList
005dc99f  mov eax, dword ptr [edi] 
005dc9a1  add esp, 0xc 
005dc9a4  push edi 
005dc9a5  call dword ptr [eax + 0x30c] 
005dc9ab  push eax 
005dc9ac  lea ecx, [ebp - 0x2c] 
005dc9af  push ecx 
005dc9b0  call esi 
005dc9b2  mov ecx, dword ptr [ebp + 0xc] 
005dc9b5  mov ebx, eax 
005dc9b7  mov edx, dword ptr [ebx] 
005dc9b9  lea eax, [ebp - 0x30] 
005dc9bc  push eax 
005dc9bd  xor eax, eax 
005dc9bf  mov ax, word ptr [ecx] 
005dc9c2  push eax 
005dc9c3  push ebx 
005dc9c4  call dword ptr [edx + 0x40] 
005dc9c7  test eax, eax 
005dc9c9  jge 0x5dc9da 
005dc9cb  push 0x40 
005dc9cd  push 0x40dadc 
005dc9d2  push ebx 
005dc9d3  push eax 
005dc9d4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dc9da  mov ecx, dword ptr [ebp - 0x30] 
005dc9dd  mov edx, dword ptr [edi] 
005dc9df  push 0x40c928 
005dc9e4  push 0 
005dc9e6  push 4 
005dc9e8  push edi 
005dc9e9  mov dword ptr [ebp - 0x90], ecx 
005dc9ef  call dword ptr [edx + 0x320] 
005dc9f5  push eax 
005dc9f6  lea eax, [ebp - 0x1c] 
005dc9f9  push eax 
005dc9fa  call esi 
005dc9fc  push eax 
005dc9fd  lea ecx, [ebp - 0x44] 
005dca00  push ecx 
005dca01  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005dca07  add esp, 0x10 
005dca0a  push eax 
005dca0b  call dword ptr [0x5ea3d4] __vbaCastObjVar
005dca11  push eax 
005dca12  lea edx, [ebp - 0x20] 
005dca15  push edx 
005dca16  call esi 
005dca18  lea ecx, [ebp - 0x24] 
005dca1b  push ecx 
005dca1c  lea edx, [ebp - 0x54] 
005dca1f  mov ebx, eax 
005dca21  push edx 
005dca22  mov dword ptr [ebp - 0x4c], 1 
005dca29  mov dword ptr [ebp - 0x54], 2 
005dca30  mov eax, dword ptr [ebx] 
005dca32  push ebx 
005dca33  call dword ptr [eax + 0x24] 
005dca36  test eax, eax 
005dca38  jge 0x5dca49 
005dca3a  push 0x24 
005dca3c  push 0x40c928 
005dca41  push ebx 
005dca42  push eax 
005dca43  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dca49  mov eax, dword ptr [ebp - 0x24] 
005dca4c  mov ecx, dword ptr [eax] 
005dca4e  lea edx, [ebp - 0x28] 
005dca51  push edx 
005dca52  push eax 
005dca53  mov ebx, eax 
005dca55  call dword ptr [ecx + 0x34] 
005dca58  test eax, eax 
005dca5a  jge 0x5dca6b 
005dca5c  push 0x34 
005dca5e  push 0x40c970 
005dca63  push ebx 
005dca64  push eax 
005dca65  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dca6b  mov eax, dword ptr [ebp - 0x28] 
005dca6e  mov ecx, dword ptr [ebp - 0x90] 
005dca74  push eax 
005dca75  lea edx, [ebp - 0x34] 
005dca78  mov dword ptr [ebp - 0x28], 0 
005dca7f  mov ebx, dword ptr [ecx] 
005dca81  push edx 
005dca82  call esi 
005dca84  push eax 
005dca85  mov dword ptr [ebp - 0xb4], ebx 
005dca8b  mov ebx, dword ptr [ebp - 0x90] 
005dca91  mov eax, dword ptr [ebp - 0xb4] 
005dca97  push ebx 
005dca98  call dword ptr [eax + 0x5c] 
005dca9b  test eax, eax 
005dca9d  jge 0x5dcaae 
005dca9f  push 0x5c 
005dcaa1  push 0x40c980 
005dcaa6  push ebx 
005dcaa7  push eax 
005dcaa8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dcaae  lea ecx, [ebp - 0x30] 
005dcab1  push ecx 
005dcab2  lea edx, [ebp - 0x34] 
005dcab5  push edx 
005dcab6  lea eax, [ebp - 0x2c] 
005dcab9  push eax 
005dcaba  lea ecx, [ebp - 0x24] 
005dcabd  push ecx 
005dcabe  lea edx, [ebp - 0x20] 
005dcac1  push edx 
005dcac2  lea eax, [ebp - 0x1c] 
005dcac5  push eax 
005dcac6  push 6 
005dcac8  call dword ptr [0x5ea300] __vbaFreeObjList
005dcace  add esp, 0x1c 
005dcad1  lea ecx, [ebp - 0x54] 
005dcad4  push ecx 
005dcad5  lea edx, [ebp - 0x44] 
005dcad8  push edx 
005dcad9  push 2 
005dcadb  call dword ptr [0x5ea2f0] __vbaFreeVarList
005dcae1  mov eax, dword ptr [edi] 
005dcae3  add esp, 0xc 
005dcae6  push edi 
005dcae7  call dword ptr [eax + 0x304] 
005dcaed  push eax 
005dcaee  lea ecx, [ebp - 0x1c] 
005dcaf1  push ecx 
005dcaf2  call esi 
005dcaf4  mov ecx, dword ptr [ebp + 0xc] 
005dcaf7  mov ebx, eax 
005dcaf9  mov edx, dword ptr [ebx] 
005dcafb  lea eax, [ebp - 0x20] 
005dcafe  push eax 
005dcaff  xor eax, eax 
005dcb01  mov ax, word ptr [ecx] 
005dcb04  push eax 
005dcb05  push ebx 
005dcb06  call dword ptr [edx + 0x40] 
005dcb09  test eax, eax 
005dcb0b  jge 0x5dcb1c 
005dcb0d  push 0x40 
005dcb0f  push 0x40dadc 
005dcb14  push ebx 
005dcb15  push eax 
005dcb16  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dcb1c  mov eax, dword ptr [ebp - 0x20] 
005dcb1f  mov ecx, dword ptr [eax] 
005dcb21  push 0x413420 
005dcb26  push eax 
005dcb27  mov ebx, eax 
005dcb29  call dword ptr [ecx + 0xbc] 
005dcb2f  test eax, eax 
005dcb31  jge 0x5dcb45 
005dcb33  push 0xbc 
005dcb38  push 0x40c980 
005dcb3d  push ebx 
005dcb3e  push eax 
005dcb3f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dcb45  lea edx, [ebp - 0x20] 
005dcb48  push edx 
005dcb49  lea eax, [ebp - 0x1c] 
005dcb4c  push eax 
005dcb4d  push 2 
005dcb4f  call dword ptr [0x5ea300] __vbaFreeObjList
005dcb55  mov eax, dword ptr [0x5e0588] 
005dcb5a  add esp, 0xc 
005dcb5d  test eax, eax 
005dcb5f  mov dword ptr [ebp - 0x5c], 4 
005dcb66  mov dword ptr [ebp - 0x64], 2 
005dcb6d  mov ebx, 0x4002 
005dcb72  jne 0x5dcb89 
005dcb74  push 0x5e0588 
005dcb79  push 0x4090f8 
005dcb7e  call dword ptr [0x5ea460] __vbaNew2
005dcb84  mov eax, dword ptr [0x5e0588] 
005dcb89  mov edx, dword ptr [ebp - 0x64] 
005dcb8c  sub esp, 0x10 
005dcb8f  mov ecx, esp 
005dcb91  mov dword ptr [ecx], edx 
005dcb93  mov edx, dword ptr [ebp - 0x60] 
005dcb96  mov dword ptr [ecx + 4], edx 
005dcb99  mov edx, dword ptr [ebp - 0x5c] 
005dcb9c  mov dword ptr [ecx + 8], edx 
005dcb9f  mov edx, dword ptr [ebp - 0x58] 
005dcba2  mov dword ptr [ecx + 0xc], edx 
005dcba5  mov edx, dword ptr [ebp + 0xc] 
005dcba8  sub esp, 0x10 
005dcbab  mov ecx, esp 
005dcbad  mov dword ptr [ecx], ebx 
005dcbaf  mov ebx, dword ptr [ebp - 0x70] 
005dcbb2  mov dword ptr [ecx + 4], ebx 
005dcbb5  mov dword ptr [ecx + 8], edx 
005dcbb8  mov edx, dword ptr [ebp - 0x68] 
005dcbbb  push 2 
005dcbbd  push 5 
005dcbbf  mov dword ptr [ecx + 0xc], edx 
005dcbc2  mov ecx, dword ptr [eax] 
005dcbc4  push eax 
005dcbc5  call dword ptr [ecx + 0x34c] 
005dcbcb  push eax 
005dcbcc  lea edx, [ebp - 0x1c] 
005dcbcf  push edx 
005dcbd0  call esi 
005dcbd2  push eax 
005dcbd3  call dword ptr [0x5ea2e4] __vbaLateIdCall
005dcbd9  add esp, 0x2c 
005dcbdc  lea ecx, [ebp - 0x1c] 
005dcbdf  call dword ptr [0x5ea514] __vbaFreeObj
005dcbe5  mov eax, dword ptr [0x5e0588] 
005dcbea  test eax, eax 
005dcbec  mov dword ptr [ebp - 0x5c], 5 
005dcbf3  mov dword ptr [ebp - 0x64], 2 
005dcbfa  jne 0x5dcc11 
005dcbfc  push 0x5e0588 
005dcc01  push 0x4090f8 
005dcc06  call dword ptr [0x5ea460] __vbaNew2
005dcc0c  mov eax, dword ptr [0x5e0588] 
005dcc11  mov edx, dword ptr [ebp - 0x64] 
005dcc14  sub esp, 0x10 
005dcc17  mov ecx, esp 
005dcc19  mov dword ptr [ecx], edx 
005dcc1b  mov edx, dword ptr [ebp - 0x60] 
005dcc1e  mov dword ptr [ecx + 4], edx 
005dcc21  mov edx, dword ptr [ebp - 0x5c] 
005dcc24  mov dword ptr [ecx + 8], edx 
005dcc27  mov edx, dword ptr [ebp - 0x58] 
005dcc2a  mov dword ptr [ecx + 0xc], edx 
005dcc2d  sub esp, 0x10 
005dcc30  mov edx, esp 
005dcc32  mov ecx, 2 
005dcc37  mov dword ptr [edx], ecx 
005dcc39  mov dword ptr [edx + 4], ebx 
005dcc3c  mov dword ptr [edx + 8], ecx 
005dcc3f  mov ecx, dword ptr [ebp - 0x68] 
005dcc42  push 2 
005dcc44  push 5 
005dcc46  mov dword ptr [edx + 0xc], ecx 
005dcc49  mov edx, dword ptr [eax] 
005dcc4b  push eax 
005dcc4c  call dword ptr [edx + 0x34c] 
005dcc52  push eax 
005dcc53  lea eax, [ebp - 0x1c] 
005dcc56  push eax 
005dcc57  call esi 
005dcc59  push eax 
005dcc5a  call dword ptr [0x5ea2e4] __vbaLateIdCall
005dcc60  mov ebx, dword ptr [0x5ea514] 
005dcc66  add esp, 0x2c 
005dcc69  lea ecx, [ebp - 0x1c] 
005dcc6c  call ebx 
005dcc6e  mov ecx, dword ptr [edi] 
005dcc70  push edi 
005dcc71  call dword ptr [ecx + 0x314] 
005dcc77  push eax 
005dcc78  lea edx, [ebp - 0x1c] 
005dcc7b  push edx 
005dcc7c  call esi 
005dcc7e  mov esi, eax 
005dcc80  mov eax, dword ptr [esi] 
005dcc82  push -1 
005dcc84  push esi 
005dcc85  call dword ptr [eax + 0x5c] 
005dcc88  test eax, eax 
005dcc8a  jge 0x5dcc9b 
005dcc8c  push 0x5c 
005dcc8e  push 0x40e0fc 
005dcc93  push esi 
005dcc94  push eax 
005dcc95  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dcc9b  lea ecx, [ebp - 0x1c] 
005dcc9e  call ebx 
005dcca0  xor esi, esi 
005dcca2  mov dword ptr [ebp - 4], esi 
005dcca5  push 0x5dccf1 
005dccaa  jmp 0x5dccf0 
005dccac  lea ecx, [ebp - 0x18] 
005dccaf  call dword ptr [0x5ea510] __vbaFreeStr
005dccb5  lea ecx, [ebp - 0x34] 
005dccb8  push ecx 
005dccb9  lea edx, [ebp - 0x30] 
005dccbc  push edx 
005dccbd  lea eax, [ebp - 0x2c] 
005dccc0  push eax 
005dccc1  lea ecx, [ebp - 0x28] 
005dccc4  push ecx 
005dccc5  lea edx, [ebp - 0x24] 
005dccc8  push edx 
005dccc9  lea eax, [ebp - 0x20] 
005dcccc  push eax 
005dcccd  lea ecx, [ebp - 0x1c] 
005dccd0  push ecx 
005dccd1  push 7 
005dccd3  call dword ptr [0x5ea300] __vbaFreeObjList
005dccd9  add esp, 0x20 
005dccdc  lea edx, [ebp - 0x54] 
005dccdf  push edx 
005dcce0  lea eax, [ebp - 0x44] 
005dcce3  push eax 
005dcce4  push 2 
005dcce6  call dword ptr [0x5ea2f0] __vbaFreeVarList
005dccec  add esp, 0xc 
005dccef  ret  
005dccf0  ret  
005dccf1  mov eax, dword ptr [ebp + 8] 
005dccf4  mov ecx, dword ptr [eax] 
005dccf6  push eax 
005dccf7  call dword ptr [ecx + 8] 
005dccfa  mov ecx, dword ptr [ebp - 0x14] 
005dccfd  mov eax, dword ptr [ebp - 4] 
005dcd00  pop edi 
005dcd01  pop esi 
005dcd02  mov dword ptr fs:[0], ecx 
005dcd09  pop ebx 
005dcd0a  mov esp, ebp 
005dcd0c  pop ebp 
005dcd0d  ret 8 
