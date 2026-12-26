005cce60  push ebp 
005cce61  mov ebp, esp 
005cce63  sub esp, 0xc 
005cce66  push 0x402376 
005cce6b  mov eax, dword ptr fs:[0] 
005cce71  push eax 
005cce72  mov dword ptr fs:[0], esp 
005cce79  sub esp, 0x11c 
005cce7f  mov eax, dword ptr [ebp + 8] 
005cce82  push ebx 
005cce83  push esi 
005cce84  push edi 
005cce85  mov ecx, eax 
005cce87  and eax, 0xfffffffe 
005cce8a  mov edx, dword ptr [eax] 
005cce8c  mov dword ptr [ebp - 0xc], esp 
005cce8f  and ecx, 1 
005cce92  mov dword ptr [ebp - 8], 0x402118 
005cce99  push eax 
005cce9a  mov dword ptr [ebp - 4], ecx 
005cce9d  mov dword ptr [ebp + 8], eax 
005ccea0  call dword ptr [edx + 4] 
005ccea3  mov eax, dword ptr [ebp + 0xc] 
005ccea6  xor ebx, ebx 
005ccea8  cmp eax, ebx 
005cceaa  mov dword ptr [ebp - 0x18], ebx 
005ccead  mov dword ptr [ebp - 0x1c], ebx 
005cceb0  mov dword ptr [ebp - 0x20], ebx 
005cceb3  mov dword ptr [ebp - 0x24], ebx 
005cceb6  mov dword ptr [ebp - 0x28], ebx 
005cceb9  mov dword ptr [ebp - 0x2c], ebx 
005ccebc  mov dword ptr [ebp - 0x30], ebx 
005ccebf  mov dword ptr [ebp - 0x34], ebx 
005ccec2  mov dword ptr [ebp - 0x44], ebx 
005ccec5  mov dword ptr [ebp - 0x54], ebx 
005ccec8  mov dword ptr [ebp - 0x64], ebx 
005ccecb  mov dword ptr [ebp - 0x74], ebx 
005ccece  mov dword ptr [ebp - 0x84], ebx 
005cced4  mov dword ptr [ebp - 0x94], ebx 
005cceda  mov dword ptr [ebp - 0x98], ebx 
005ccee0  mov dword ptr [ebp - 0x9c], ebx 
005ccee6  mov dword ptr [ebp - 0xa0], ebx 
005cceec  jne 0x5cd0c7 
005ccef2  cmp dword ptr [ebp + 0x10], ebx 
005ccef5  jne 0x5cd0c7 
005ccefb  mov eax, dword ptr [0x5e05b0] 
005ccf00  cmp eax, ebx 
005ccf02  jne 0x5ccf19 
005ccf04  push 0x5e05b0 
005ccf09  push 0x40802c 
005ccf0e  call dword ptr [0x5ea460] __vbaNew2
005ccf14  mov eax, dword ptr [0x5e05b0] 
005ccf19  mov ecx, dword ptr [eax] 
005ccf1b  push eax 
005ccf1c  call dword ptr [ecx + 0x318] 
005ccf22  mov edi, dword ptr [0x5ea358] 
005ccf28  push eax 
005ccf29  lea edx, [ebp - 0x1c] 
005ccf2c  push edx 
005ccf2d  call edi 
005ccf2f  mov esi, eax 
005ccf31  mov eax, dword ptr [esi] 
005ccf33  push 0x410274 
005ccf38  push esi 
005ccf39  call dword ptr [eax + 0x74] 
005ccf3c  cmp eax, ebx 
005ccf3e  jge 0x5ccf4f 
005ccf40  push 0x74 
005ccf42  push 0x40e0fc 
005ccf47  push esi 
005ccf48  push eax 
005ccf49  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ccf4f  mov ebx, dword ptr [0x5ea514] 
005ccf55  lea ecx, [ebp - 0x1c] 
005ccf58  call ebx 
005ccf5a  mov eax, dword ptr [0x5e05b0] 
005ccf5f  test eax, eax 
005ccf61  jne 0x5ccf78 
005ccf63  push 0x5e05b0 
005ccf68  push 0x40802c 
005ccf6d  call dword ptr [0x5ea460] __vbaNew2
005ccf73  mov eax, dword ptr [0x5e05b0] 
005ccf78  mov ecx, dword ptr [eax] 
005ccf7a  push eax 
005ccf7b  call dword ptr [ecx + 0x318] 
005ccf81  push eax 
005ccf82  lea edx, [ebp - 0x1c] 
005ccf85  push edx 
005ccf86  call edi 
005ccf88  mov esi, eax 
005ccf8a  mov eax, dword ptr [esi] 
005ccf8c  push 0 
005ccf8e  push esi 
005ccf8f  call dword ptr [eax + 0x5c] 
005ccf92  test eax, eax 
005ccf94  jge 0x5ccfa5 
005ccf96  push 0x5c 
005ccf98  push 0x40e0fc 
005ccf9d  push esi 
005ccf9e  push eax 
005ccf9f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ccfa5  lea ecx, [ebp - 0x1c] 
005ccfa8  call ebx 
005ccfaa  mov eax, dword ptr [0x5e05b0] 
005ccfaf  test eax, eax 
005ccfb1  jne 0x5ccfc8 
005ccfb3  push 0x5e05b0 
005ccfb8  push 0x40802c 
005ccfbd  call dword ptr [0x5ea460] __vbaNew2
005ccfc3  mov eax, dword ptr [0x5e05b0] 
005ccfc8  mov ecx, dword ptr [eax] 
005ccfca  push eax 
005ccfcb  call dword ptr [ecx + 0x324] 
005ccfd1  push eax 
005ccfd2  lea edx, [ebp - 0x28] 
005ccfd5  push edx 
005ccfd6  call edi 
005ccfd8  mov ebx, eax 
005ccfda  mov eax, dword ptr [0x5e05b0] 
005ccfdf  test eax, eax 
005ccfe1  jne 0x5ccff8 
005ccfe3  push 0x5e05b0 
005ccfe8  push 0x40802c 
005ccfed  call dword ptr [0x5ea460] __vbaNew2
005ccff3  mov eax, dword ptr [0x5e05b0] 
005ccff8  mov ecx, dword ptr [eax] 
005ccffa  push eax 
005ccffb  call dword ptr [ecx + 0x364] 
005cd001  push eax 
005cd002  lea edx, [ebp - 0x1c] 
005cd005  push edx 
005cd006  call edi 
005cd008  lea ecx, [ebp - 0x20] 
005cd00b  mov esi, eax 
005cd00d  mov eax, dword ptr [esi] 
005cd00f  push ecx 
005cd010  push esi 
005cd011  call dword ptr [eax + 0x58] 
005cd014  test eax, eax 
005cd016  jge 0x5cd027 
005cd018  push 0x58 
005cd01a  push 0x40c980 
005cd01f  push esi 
005cd020  push eax 
005cd021  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cd027  mov eax, dword ptr [ebp - 0x20] 
005cd02a  push eax 
005cd02b  lea edx, [ebp - 0x24] 
005cd02e  mov dword ptr [ebp - 0x20], 0 
005cd035  mov esi, dword ptr [ebx] 
005cd037  push edx 
005cd038  call edi 
005cd03a  push eax 
005cd03b  push ebx 
005cd03c  call dword ptr [esi + 0x64] 
005cd03f  test eax, eax 
005cd041  jge 0x5cd052 
005cd043  push 0x64 
005cd045  push 0x40d8e0 
005cd04a  push ebx 
005cd04b  push eax 
005cd04c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cd052  lea eax, [ebp - 0x28] 
005cd055  push eax 
005cd056  lea ecx, [ebp - 0x24] 
005cd059  push ecx 
005cd05a  lea edx, [ebp - 0x1c] 
005cd05d  push edx 
005cd05e  push 3 
005cd060  call dword ptr [0x5ea300] __vbaFreeObjList
005cd066  mov eax, dword ptr [0x5e05b0] 
005cd06b  add esp, 0x10 
005cd06e  test eax, eax 
005cd070  jne 0x5cd087 
005cd072  push 0x5e05b0 
005cd077  push 0x40802c 
005cd07c  call dword ptr [0x5ea460] __vbaNew2
005cd082  mov eax, dword ptr [0x5e05b0] 
005cd087  mov ecx, dword ptr [eax] 
005cd089  push eax 
005cd08a  call dword ptr [ecx + 0x324] 
005cd090  push eax 
005cd091  lea edx, [ebp - 0x1c] 
005cd094  push edx 
005cd095  call edi 
005cd097  mov esi, eax 
005cd099  mov eax, dword ptr [esi] 
005cd09b  push 0 
005cd09d  push esi 
005cd09e  call dword ptr [eax + 0x9c] 
005cd0a4  test eax, eax 
005cd0a6  jge 0x5cd0ba 
005cd0a8  push 0x9c 
005cd0ad  push 0x40d8e0 
005cd0b2  push esi 
005cd0b3  push eax 
005cd0b4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cd0ba  lea ecx, [ebp - 0x1c] 
005cd0bd  call dword ptr [0x5ea514] __vbaFreeObj
005cd0c3  xor ebx, ebx 
005cd0c5  jmp 0x5cd0cd 
005cd0c7  mov edi, dword ptr [0x5ea358] 
005cd0cd  cmp dword ptr [ebp + 0xc], 0x29a 
005cd0d4  jne 0x5cd15a 
005cd0da  sub esp, 0x10 
005cd0dd  mov ebx, esp 
005cd0df  mov ecx, 2 
005cd0e4  mov dword ptr [ebx], ecx 
005cd0e6  mov esi, ecx 
005cd0e8  mov dword ptr [ebp - 0x84], ecx 
005cd0ee  mov ecx, dword ptr [ebp - 0x80] 
005cd0f1  mov dword ptr [ebx + 4], ecx 
005cd0f4  xor eax, eax 
005cd0f6  mov dword ptr [ebx + 8], eax 
005cd0f9  sub esp, 0x10 
005cd0fc  mov dword ptr [ebp - 0x7c], eax 
005cd0ff  mov eax, dword ptr [ebp - 0x78] 
005cd102  mov dword ptr [ebx + 0xc], eax 
005cd105  mov eax, dword ptr [ebp - 0x90] 
005cd10b  mov ecx, esp 
005cd10d  mov dword ptr [ecx], esi 
005cd10f  mov dword ptr [ecx + 4], eax 
005cd112  mov eax, dword ptr [ebp + 8] 
005cd115  mov edx, 0xd 
005cd11a  mov dword ptr [ecx + 8], edx 
005cd11d  push esi 
005cd11e  mov dword ptr [ebp - 0x8c], edx 
005cd124  mov edx, dword ptr [ebp - 0x88] 
005cd12a  push 5 
005cd12c  mov dword ptr [ecx + 0xc], edx 
005cd12f  mov ecx, dword ptr [eax] 
005cd131  push eax 
005cd132  mov dword ptr [ebp - 0x94], esi 
005cd138  call dword ptr [ecx + 0x34c] 
005cd13e  push eax 
005cd13f  lea edx, [ebp - 0x1c] 
005cd142  push edx 
005cd143  call edi 
005cd145  push eax 
005cd146  call dword ptr [0x5ea2e4] __vbaLateIdCall
005cd14c  add esp, 0x2c 
005cd14f  lea ecx, [ebp - 0x1c] 
005cd152  call dword ptr [0x5ea514] __vbaFreeObj
005cd158  xor ebx, ebx 
005cd15a  cmp dword ptr [ebp + 0xc], ebx 
005cd15d  jne 0x5cd544 
005cd163  cmp dword ptr [ebp + 0x10], ebx 
005cd166  jle 0x5cd544 
005cd16c  mov edi, dword ptr [ebp + 8] 
005cd16f  mov esi, dword ptr [0x5ea2cc] 
005cd175  mov ebx, 3 
005cd17a  lea edx, [ebp - 0x84] 
005cd180  lea ecx, [edi + 0xb8] 
005cd186  mov dword ptr [ebp - 0x7c], 0 
005cd18d  mov dword ptr [ebp - 0x84], ebx 
005cd193  call esi 
005cd195  mov eax, dword ptr [ebp + 0x10] 
005cd198  add edi, 0xa8 
005cd19e  lea edx, [ebp - 0x84] 
005cd1a4  mov ecx, edi 
005cd1a6  mov dword ptr [ebp - 0x7c], eax 
005cd1a9  mov dword ptr [ebp - 0x84], ebx 
005cd1af  call esi 
005cd1b1  mov ebx, dword ptr [0x5e0588] 
005cd1b7  test ebx, ebx 
005cd1b9  jne 0x5cd1d1 
005cd1bb  push 0x5e0588 
005cd1c0  push 0x4090f8 
005cd1c5  call dword ptr [0x5ea460] __vbaNew2
005cd1cb  mov ebx, dword ptr [0x5e0588] 
005cd1d1  test ebx, ebx 
005cd1d3  mov esi, ebx 
005cd1d5  jne 0x5cd1ed 
005cd1d7  push 0x5e0588 
005cd1dc  push 0x4090f8 
005cd1e1  call dword ptr [0x5ea460] __vbaNew2
005cd1e7  mov ebx, dword ptr [0x5e0588] 
005cd1ed  mov ecx, dword ptr [ebx] 
005cd1ef  lea edx, [ebp - 0x44] 
005cd1f2  push edx 
005cd1f3  push ebx 
005cd1f4  call dword ptr [ecx + 0x754] 
005cd1fa  test eax, eax 
005cd1fc  jge 0x5cd210 
005cd1fe  push 0x754 
005cd203  push 0x40cc9c 
005cd208  push ebx 
005cd209  push eax 
005cd20a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cd210  mov ebx, dword ptr [0x5ea2e8] 
005cd216  lea eax, [ebp - 0x44] 
005cd219  push eax 
005cd21a  call ebx 
005cd21c  mov dword ptr [ebp - 0x4c], eax 
005cd21f  mov eax, 8 
005cd224  mov dword ptr [ebp - 0x54], eax 
005cd227  mov dword ptr [ebp - 0x84], eax 
005cd22d  mov eax, dword ptr [0x5e0588] 
005cd232  test eax, eax 
005cd234  mov dword ptr [ebp - 0x7c], 0x413208 
005cd23b  jne 0x5cd252 
005cd23d  push 0x5e0588 
005cd242  push 0x4090f8 
005cd247  call dword ptr [0x5ea460] __vbaNew2
005cd24d  mov eax, dword ptr [0x5e0588] 
005cd252  mov edx, dword ptr [ebp - 0x54] 
005cd255  sub esp, 0x10 
005cd258  mov ecx, esp 
005cd25a  mov dword ptr [ecx], edx 
005cd25c  mov edx, dword ptr [ebp - 0x50] 
005cd25f  mov dword ptr [ecx + 4], edx 
005cd262  mov edx, dword ptr [ebp - 0x4c] 
005cd265  mov dword ptr [ecx + 8], edx 
005cd268  mov edx, dword ptr [ebp - 0x48] 
005cd26b  mov dword ptr [ecx + 0xc], edx 
005cd26e  mov edx, dword ptr [ebp - 0x84] 
005cd274  sub esp, 0x10 
005cd277  mov ecx, esp 
005cd279  mov dword ptr [ecx], edx 
005cd27b  mov edx, dword ptr [ebp - 0x80] 
005cd27e  mov dword ptr [ecx + 4], edx 
005cd281  mov edx, dword ptr [ebp - 0x7c] 
005cd284  mov dword ptr [ecx + 8], edx 
005cd287  mov edx, dword ptr [ebp - 0x78] 
005cd28a  push 2 
005cd28c  push 0x20 
005cd28e  mov dword ptr [ecx + 0xc], edx 
005cd291  mov ecx, dword ptr [eax] 
005cd293  push eax 
005cd294  call dword ptr [ecx + 0x34c] 
005cd29a  push eax 
005cd29b  lea edx, [ebp - 0x1c] 
005cd29e  push edx 
005cd29f  call dword ptr [0x5ea358] __vbaObjSet
005cd2a5  push eax 
005cd2a6  lea eax, [ebp - 0x64] 
005cd2a9  push eax 
005cd2aa  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005cd2b0  add esp, 0x30 
005cd2b3  push eax 
005cd2b4  call ebx 
005cd2b6  lea edx, [ebp - 0x74] 
005cd2b9  push edx 
005cd2ba  mov dword ptr [ebp - 0x6c], eax 
005cd2bd  mov dword ptr [ebp - 0x74], 8 
005cd2c4  mov ecx, dword ptr [esi] 
005cd2c6  push esi 
005cd2c7  call dword ptr [ecx + 0x764] 
005cd2cd  test eax, eax 
005cd2cf  jge 0x5cd2e3 
005cd2d1  push 0x764 
005cd2d6  push 0x40cc9c 
005cd2db  push esi 
005cd2dc  push eax 
005cd2dd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cd2e3  mov ebx, dword ptr [0x5ea514] 
005cd2e9  lea ecx, [ebp - 0x1c] 
005cd2ec  call ebx 
005cd2ee  lea eax, [ebp - 0x74] 
005cd2f1  push eax 
005cd2f2  lea ecx, [ebp - 0x64] 
005cd2f5  push ecx 
005cd2f6  lea edx, [ebp - 0x54] 
005cd2f9  push edx 
005cd2fa  lea eax, [ebp - 0x44] 
005cd2fd  push eax 
005cd2fe  push 4 
005cd300  call dword ptr [0x5ea2f0] __vbaFreeVarList
005cd306  mov eax, dword ptr [0x5e05d8] 
005cd30b  add esp, 0x14 
005cd30e  test eax, eax 
005cd310  jne 0x5cd327 
005cd312  push 0x5e05d8 
005cd317  push 0x403f60 
005cd31c  call dword ptr [0x5ea460] __vbaNew2
005cd322  mov eax, dword ptr [0x5e05d8] 
005cd327  mov ecx, dword ptr [eax] 
005cd329  push eax 
005cd32a  call dword ptr [ecx + 0x304] 
005cd330  push eax 
005cd331  lea edx, [ebp - 0x1c] 
005cd334  push edx 
005cd335  call dword ptr [0x5ea358] __vbaObjSet
005cd33b  lea ecx, [ebp - 0x18] 
005cd33e  mov esi, eax 
005cd340  mov eax, dword ptr [esi] 
005cd342  push ecx 
005cd343  push esi 
005cd344  call dword ptr [eax + 0x1b8] 
005cd34a  test eax, eax 
005cd34c  jge 0x5cd360 
005cd34e  push 0x1b8 
005cd353  push 0x40d8e0 
005cd358  push esi 
005cd359  push eax 
005cd35a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cd360  mov edx, dword ptr [ebp - 0x18] 
005cd363  push edx 
005cd364  push 0x410dec 
005cd369  call dword ptr [0x5ea3bc] __vbaStrCmp
005cd36f  mov esi, eax 
005cd371  neg esi 
005cd373  sbb esi, esi 
005cd375  inc esi 
005cd376  lea ecx, [ebp - 0x18] 
005cd379  neg esi 
005cd37b  call dword ptr [0x5ea510] __vbaFreeStr
005cd381  lea ecx, [ebp - 0x1c] 
005cd384  call ebx 
005cd386  test si, si 
005cd389  je 0x5cd53c 
005cd38f  lea eax, [ebp - 0x94] 
005cd395  push eax 
005cd396  push edi 
005cd397  lea ecx, [ebp - 0x84] 
005cd39d  push ecx 
005cd39e  lea edx, [ebp - 0x44] 
005cd3a1  or ebx, 0xffffffff 
005cd3a4  push edx 
005cd3a5  mov word ptr [ebp - 0x8c], bx 
005cd3ac  mov dword ptr [ebp - 0x94], 0xb 
005cd3b6  mov dword ptr [ebp - 0x7c], 0 
005cd3bd  mov dword ptr [ebp - 0x84], 0x8002 
005cd3c7  call dword ptr [0x5ea4a8] __vbaVarCmpEq
005cd3cd  push eax 
005cd3ce  lea eax, [ebp - 0x54] 
005cd3d1  push eax 
005cd3d2  call dword ptr [0x5ea408] __vbaVarAnd
005cd3d8  push eax 
005cd3d9  call dword ptr [0x5ea38c] __vbaBoolVarNull
005cd3df  lea ecx, [ebp - 0x94] 
005cd3e5  mov si, ax 
005cd3e8  call dword ptr [0x5ea2d8] __vbaFreeVar
005cd3ee  test si, si 
005cd3f1  je 0x5cd40d 
005cd3f3  mov word ptr [0x5e006e], 0 
005cd3fc  mov dword ptr [ebp - 0x9c], ebx 
005cd402  mov dword ptr [ebp - 0x98], ebx 
005cd408  jmp 0x5cd529 
005cd40d  mov ebx, dword ptr [ebp + 8] 
005cd410  sub esp, 0x10 
005cd413  mov edx, esp 
005cd415  mov ecx, 2 
005cd41a  mov dword ptr [edx], ecx 
005cd41c  mov eax, 1 
005cd421  mov dword ptr [ebp - 0x84], ecx 
005cd427  mov dword ptr [ebp - 0x94], ecx 
005cd42d  mov ecx, dword ptr [ebp - 0x90] 
005cd433  mov dword ptr [edx + 4], ecx 
005cd436  mov ecx, dword ptr [ebp - 0x88] 
005cd43c  push eax 
005cd43d  mov dword ptr [edx + 8], eax 
005cd440  or edi, 0xffffffff 
005cd443  push 0x19 
005cd445  mov word ptr [0x5e006e], di 
005cd44c  mov dword ptr [edx + 0xc], ecx 
005cd44f  mov edx, dword ptr [ebx] 
005cd451  push ebx 
005cd452  mov dword ptr [ebp - 0x7c], eax 
005cd455  mov dword ptr [ebp - 0x8c], eax 
005cd45b  call dword ptr [edx + 0x34c] 
005cd461  push eax 
005cd462  lea eax, [ebp - 0x20] 
005cd465  push eax 
005cd466  call dword ptr [0x5ea358] __vbaObjSet
005cd46c  push eax 
005cd46d  lea ecx, [ebp - 0x54] 
005cd470  push ecx 
005cd471  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005cd477  mov esi, dword ptr [0x5ea450] 
005cd47d  add esp, 0x20 
005cd480  push eax 
005cd481  call esi 
005cd483  mov ecx, dword ptr [ebp - 0x84] 
005cd489  xor edx, edx 
005cd48b  cmp ax, 0x67 
005cd48f  setne dl 
005cd492  sub esp, 0x10 
005cd495  mov eax, esp 
005cd497  mov dword ptr [eax], ecx 
005cd499  mov ecx, dword ptr [ebp - 0x80] 
005cd49c  mov dword ptr [eax + 4], ecx 
005cd49f  mov ecx, dword ptr [ebp - 0x7c] 
005cd4a2  mov dword ptr [eax + 8], ecx 
005cd4a5  mov ecx, dword ptr [ebp - 0x78] 
005cd4a8  push 1 
005cd4aa  push 0x19 
005cd4ac  neg edx 
005cd4ae  mov dword ptr [eax + 0xc], ecx 
005cd4b1  mov eax, dword ptr [ebx] 
005cd4b3  push ebx 
005cd4b4  mov dword ptr [ebp - 0x130], edx 
005cd4ba  call dword ptr [eax + 0x34c] 
005cd4c0  push eax 
005cd4c1  lea ecx, [ebp - 0x1c] 
005cd4c4  push ecx 
005cd4c5  call dword ptr [0x5ea358] __vbaObjSet
005cd4cb  push eax 
005cd4cc  lea edx, [ebp - 0x44] 
005cd4cf  push edx 
005cd4d0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005cd4d6  add esp, 0x20 
005cd4d9  push eax 
005cd4da  call esi 
005cd4dc  mov edx, dword ptr [ebp - 0x130] 
005cd4e2  xor ecx, ecx 
005cd4e4  cmp ax, 3 
005cd4e8  setne cl 
005cd4eb  lea eax, [ebp - 0x20] 
005cd4ee  push eax 
005cd4ef  neg ecx 
005cd4f1  and edx, ecx 
005cd4f3  lea ecx, [ebp - 0x1c] 
005cd4f6  push ecx 
005cd4f7  push 2 
005cd4f9  mov si, dx 
005cd4fc  call dword ptr [0x5ea300] __vbaFreeObjList
005cd502  add esp, 0xc 
005cd505  lea edx, [ebp - 0x54] 
005cd508  push edx 
005cd509  lea eax, [ebp - 0x44] 
005cd50c  push eax 
005cd50d  push 2 
005cd50f  call dword ptr [0x5ea2f0] __vbaFreeVarList
005cd515  add esp, 0xc 
005cd518  test si, si 
005cd51b  je 0x5cd53c 
005cd51d  mov dword ptr [ebp - 0x9c], edi 
005cd523  mov dword ptr [ebp - 0x98], edi 
005cd529  lea ecx, [ebp - 0x9c] 
005cd52f  push ecx 
005cd530  lea edx, [ebp - 0x98] 
005cd536  push edx 
005cd537  call 0x5b0b60 
005cd53c  mov edi, dword ptr [0x5ea358] 
005cd542  xor ebx, ebx 
005cd544  mov esi, dword ptr [ebp + 0xc] 
005cd547  cmp esi, ebx 
005cd549  jne 0x5cd5b6 
005cd54b  cmp dword ptr [ebp + 0x10], -1 
005cd54f  jne 0x5cd57b 
005cd551  lea eax, [ebp - 0x9c] 
005cd557  push eax 
005cd558  lea ecx, [ebp - 0x98] 
005cd55e  push ecx 
005cd55f  mov word ptr [0x5e006e], bx 
005cd566  mov dword ptr [ebp - 0x9c], 0xffffffff 
005cd570  mov dword ptr [ebp - 0x98], ebx 
005cd576  call 0x5b0b60 
005cd57b  cmp esi, ebx 
005cd57d  jne 0x5cd5b6 
005cd57f  cmp dword ptr [ebp + 0x10], ebx 
005cd582  jne 0x5cd5b6 
005cd584  cmp word ptr [0x5e059c], bx 
005cd58b  mov word ptr [0x5e006e], bx 
005cd592  jne 0x5cd5b6 
005cd594  or eax, 0xffffffff 
005cd597  lea edx, [ebp - 0x9c] 
005cd59d  mov dword ptr [ebp - 0x9c], eax 
005cd5a3  mov dword ptr [ebp - 0x98], eax 
005cd5a9  push edx 
005cd5aa  lea eax, [ebp - 0x98] 
005cd5b0  push eax 
005cd5b1  call 0x5b0b60 
005cd5b6  cmp esi, 1 
005cd5b9  jne 0x5cd6b7 
005cd5bf  cmp dword ptr [ebp + 0x10], ebx 
005cd5c2  jne 0x5cd6b7 
005cd5c8  mov eax, dword ptr [0x5e0728] 
005cd5cd  dec eax 
005cd5ce  je 0x5cd611 
005cd5d0  dec eax 
005cd5d1  jne 0x5cd666 
005cd5d7  lea edx, [ebp - 0x84] 
005cd5dd  mov ecx, 0x5e014c 
005cd5e2  mov dword ptr [ebp - 0x7c], 0x4123e0 
005cd5e9  mov dword ptr [ebp - 0x84], 8 
005cd5f3  call dword ptr [0x5ea4d0] __vbaVarCopy
005cd5f9  mov edx, 0x4108f0 
005cd5fe  lea ecx, [ebp - 0x18] 
005cd601  call dword ptr [0x5ea474] __vbaStrCopy
005cd607  lea ecx, [ebp - 0x18] 
005cd60a  push ecx 
005cd60b  lea edx, [ebp - 0x44] 
005cd60e  push edx 
005cd60f  jmp 0x5cd649 
005cd611  lea edx, [ebp - 0x84] 
005cd617  mov ecx, 0x5e014c 
005cd61c  mov dword ptr [ebp - 0x7c], 0x410938 
005cd623  mov dword ptr [ebp - 0x84], 8 
005cd62d  call dword ptr [0x5ea4d0] __vbaVarCopy
005cd633  mov edx, 0x4108f0 
005cd638  lea ecx, [ebp - 0x18] 
005cd63b  call dword ptr [0x5ea474] __vbaStrCopy
005cd641  lea eax, [ebp - 0x18] 
005cd644  push eax 
005cd645  lea ecx, [ebp - 0x44] 
005cd648  push ecx 
005cd649  call 0x5b8ac0 
005cd64e  lea ecx, [ebp - 0x18] 
005cd651  call dword ptr [0x5ea510] __vbaFreeStr
005cd657  lea ecx, [ebp - 0x44] 
005cd65a  call dword ptr [0x5ea2d8] __vbaFreeVar
005cd660  mov dword ptr [0x5e0728], ebx 
005cd666  mov eax, dword ptr [ebp + 8] 
005cd669  lea edx, [ebp - 0x84] 
005cd66f  lea ecx, [eax + 0x54] 
005cd672  mov dword ptr [ebp - 0x7c], ebx 
005cd675  mov dword ptr [ebp - 0x84], 0xb 
005cd67f  call dword ptr [0x5ea2cc] __vbaVarMove
005cd685  lea ecx, [ebp - 0x98] 
005cd68b  push ecx 
005cd68c  mov dword ptr [ebp - 0x98], ebx 
005cd692  call 0x5b20f0 
005cd697  mov edx, 0x40d580 
005cd69c  lea ecx, [ebp - 0x18] 
005cd69f  call dword ptr [0x5ea474] __vbaStrCopy
005cd6a5  lea edx, [ebp - 0x18] 
005cd6a8  push edx 
005cd6a9  call 0x5b50f0 
005cd6ae  lea ecx, [ebp - 0x18] 
005cd6b1  call dword ptr [0x5ea510] __vbaFreeStr
005cd6b7  cmp esi, 2 
005cd6ba  jne 0x5cd6f8 
005cd6bc  cmp word ptr [0x5e0070], -1 
005cd6c4  jne 0x5cd6d8 
005cd6c6  lea eax, [ebp - 0x98] 
005cd6cc  push eax 
005cd6cd  mov dword ptr [ebp - 0x98], ebx 
005cd6d3  call 0x5b5b40 
005cd6d8  mov edx, 0x40d580 
005cd6dd  lea ecx, [ebp - 0x18] 
005cd6e0  call dword ptr [0x5ea474] __vbaStrCopy
005cd6e6  lea ecx, [ebp - 0x18] 
005cd6e9  push ecx 
005cd6ea  call 0x5b50f0 
005cd6ef  lea ecx, [ebp - 0x18] 
005cd6f2  call dword ptr [0x5ea510] __vbaFreeStr
005cd6f8  cmp esi, 3 
005cd6fb  jne 0x5cd79c 
005cd701  cmp dword ptr [ebp + 0x10], ebx 
005cd704  jle 0x5cd79c 
005cd70a  mov eax, dword ptr [0x5e07d4] 
005cd70f  cmp eax, ebx 
005cd711  jne 0x5cd728 
005cd713  push 0x5e07d4 
005cd718  push 0x4053c8 
005cd71d  call dword ptr [0x5ea460] __vbaNew2
005cd723  mov eax, dword ptr [0x5e07d4] 
005cd728  mov edx, dword ptr [eax] 
005cd72a  push eax 
005cd72b  call dword ptr [edx + 0x2fc] 
005cd731  push eax 
005cd732  lea eax, [ebp - 0x1c] 
005cd735  push eax 
005cd736  call edi 
005cd738  lea ecx, [ebp - 0x20] 
005cd73b  mov esi, eax 
005cd73d  mov ebx, dword ptr [esi] 
005cd73f  push ecx 
005cd740  mov ecx, dword ptr [ebp + 0x10] 
005cd743  call dword ptr [0x5ea3c8] __vbaI2I4
005cd749  push eax 
005cd74a  push esi 
005cd74b  call dword ptr [ebx + 0x40] 
005cd74e  test eax, eax 
005cd750  jge 0x5cd761 
005cd752  push 0x40 
005cd754  push 0x40dadc 
005cd759  push esi 
005cd75a  push eax 
005cd75b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cd761  mov eax, dword ptr [ebp - 0x20] 
005cd764  mov edx, dword ptr [eax] 
005cd766  push 0 
005cd768  push eax 
005cd769  mov esi, eax 
005cd76b  call dword ptr [edx + 0x9c] 
005cd771  test eax, eax 
005cd773  jge 0x5cd787 
005cd775  push 0x9c 
005cd77a  push 0x40d8e0 
005cd77f  push esi 
005cd780  push eax 
005cd781  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cd787  lea eax, [ebp - 0x20] 
005cd78a  push eax 
005cd78b  lea ecx, [ebp - 0x1c] 
005cd78e  push ecx 
005cd78f  push 2 
005cd791  call dword ptr [0x5ea300] __vbaFreeObjList
005cd797  add esp, 0xc 
005cd79a  xor ebx, ebx 
005cd79c  cmp dword ptr [ebp + 0xc], 4 
005cd7a0  jne 0x5d03ae 
005cd7a6  mov eax, dword ptr [0x5e0838] 
005cd7ab  cmp eax, ebx 
005cd7ad  jne 0x5cd7c4 
005cd7af  push 0x5e0838 
005cd7b4  push 0x406108 
005cd7b9  call dword ptr [0x5ea460] __vbaNew2
005cd7bf  mov eax, dword ptr [0x5e0838] 
005cd7c4  mov edx, dword ptr [eax] 
005cd7c6  push eax 
005cd7c7  call dword ptr [edx + 0x33c] 
005cd7cd  push eax 
005cd7ce  lea eax, [ebp - 0x2c] 
005cd7d1  push eax 
005cd7d2  call edi 
005cd7d4  lea edx, [ebp - 0x30] 
005cd7d7  push edx 
005cd7d8  mov esi, eax 
005cd7da  mov ecx, dword ptr [esi] 
005cd7dc  push 1 
005cd7de  push esi 
005cd7df  call dword ptr [ecx + 0x40] 
005cd7e2  cmp eax, ebx 
005cd7e4  jge 0x5cd7f5 
005cd7e6  push 0x40 
005cd7e8  push 0x40dadc 
005cd7ed  push esi 
005cd7ee  push eax 
005cd7ef  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cd7f5  mov eax, dword ptr [0x5e0838] 
005cd7fa  test eax, eax 
005cd7fc  mov ebx, dword ptr [ebp - 0x30] 
005cd7ff  jne 0x5cd816 
005cd801  push 0x5e0838 
005cd806  push 0x406108 
005cd80b  call dword ptr [0x5ea460] __vbaNew2
005cd811  mov eax, dword ptr [0x5e0838] 
005cd816  mov ecx, dword ptr [eax] 
005cd818  push 0x40c928 
005cd81d  push 0 
005cd81f  push 4 
005cd821  push eax 
005cd822  call dword ptr [ecx + 0x350] 
005cd828  push eax 
005cd829  lea edx, [ebp - 0x1c] 
005cd82c  push edx 
005cd82d  call edi 
005cd82f  push eax 
005cd830  lea eax, [ebp - 0x44] 
005cd833  push eax 
005cd834  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005cd83a  add esp, 0x10 
005cd83d  push eax 
005cd83e  call dword ptr [0x5ea3d4] __vbaCastObjVar
005cd844  push eax 
005cd845  lea ecx, [ebp - 0x20] 
005cd848  push ecx 
005cd849  call edi 
005cd84b  mov esi, eax 
005cd84d  mov eax, 2 
005cd852  mov dword ptr [ebp - 0x4c], eax 
005cd855  mov dword ptr [ebp - 0x54], eax 
005cd858  mov edx, dword ptr [esi] 
005cd85a  lea eax, [ebp - 0x24] 
005cd85d  push eax 
005cd85e  lea ecx, [ebp - 0x54] 
005cd861  push ecx 
005cd862  push esi 
005cd863  call dword ptr [edx + 0x24] 
005cd866  test eax, eax 
005cd868  jge 0x5cd879 
005cd86a  push 0x24 
005cd86c  push 0x40c928 
005cd871  push esi 
005cd872  push eax 
005cd873  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cd879  mov eax, dword ptr [ebp - 0x24] 
005cd87c  mov edx, dword ptr [eax] 
005cd87e  lea ecx, [ebp - 0x28] 
005cd881  push ecx 
005cd882  push eax 
005cd883  mov esi, eax 
005cd885  call dword ptr [edx + 0x34] 
005cd888  test eax, eax 
005cd88a  jge 0x5cd89b 
005cd88c  push 0x34 
005cd88e  push 0x40c970 
005cd893  push esi 
005cd894  push eax 
005cd895  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cd89b  mov eax, dword ptr [ebp - 0x28] 
005cd89e  push eax 
005cd89f  lea edx, [ebp - 0x34] 
005cd8a2  mov dword ptr [ebp - 0x28], 0 
005cd8a9  mov esi, dword ptr [ebx] 
005cd8ab  push edx 
005cd8ac  call edi 
005cd8ae  push eax 
005cd8af  push ebx 
005cd8b0  call dword ptr [esi + 0x5c] 
005cd8b3  test eax, eax 
005cd8b5  jge 0x5cd8c6 
005cd8b7  push 0x5c 
005cd8b9  push 0x40c980 
005cd8be  push ebx 
005cd8bf  push eax 
005cd8c0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cd8c6  lea eax, [ebp - 0x30] 
005cd8c9  push eax 
005cd8ca  lea ecx, [ebp - 0x34] 
005cd8cd  push ecx 
005cd8ce  lea edx, [ebp - 0x2c] 
005cd8d1  push edx 
005cd8d2  lea eax, [ebp - 0x24] 
005cd8d5  push eax 
005cd8d6  lea ecx, [ebp - 0x20] 
005cd8d9  push ecx 
005cd8da  lea edx, [ebp - 0x1c] 
005cd8dd  push edx 
005cd8de  push 6 
005cd8e0  call dword ptr [0x5ea300] __vbaFreeObjList
005cd8e6  add esp, 0x1c 
005cd8e9  lea eax, [ebp - 0x54] 
005cd8ec  push eax 
005cd8ed  lea ecx, [ebp - 0x44] 
005cd8f0  push ecx 
005cd8f1  push 2 
005cd8f3  call dword ptr [0x5ea2f0] __vbaFreeVarList
005cd8f9  mov eax, dword ptr [0x5e0838] 
005cd8fe  add esp, 0xc 
005cd901  test eax, eax 
005cd903  jne 0x5cd91a 
005cd905  push 0x5e0838 
005cd90a  push 0x406108 
005cd90f  call dword ptr [0x5ea460] __vbaNew2
005cd915  mov eax, dword ptr [0x5e0838] 
005cd91a  mov edx, dword ptr [eax] 
005cd91c  push eax 
005cd91d  call dword ptr [edx + 0x33c] 
005cd923  push eax 
005cd924  lea eax, [ebp - 0x2c] 
005cd927  push eax 
005cd928  call edi 
005cd92a  lea edx, [ebp - 0x30] 
005cd92d  push edx 
005cd92e  mov esi, eax 
005cd930  mov ecx, dword ptr [esi] 
005cd932  push 0 
005cd934  push esi 
005cd935  call dword ptr [ecx + 0x40] 
005cd938  test eax, eax 
005cd93a  jge 0x5cd94b 
005cd93c  push 0x40 
005cd93e  push 0x40dadc 
005cd943  push esi 
005cd944  push eax 
005cd945  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cd94b  mov eax, dword ptr [0x5e0838] 
005cd950  test eax, eax 
005cd952  mov ebx, dword ptr [ebp - 0x30] 
005cd955  jne 0x5cd96c 
005cd957  push 0x5e0838 
005cd95c  push 0x406108 
005cd961  call dword ptr [0x5ea460] __vbaNew2
005cd967  mov eax, dword ptr [0x5e0838] 
005cd96c  mov ecx, dword ptr [eax] 
005cd96e  push 0x40c928 
005cd973  push 0 
005cd975  push 4 
005cd977  push eax 
005cd978  call dword ptr [ecx + 0x350] 
005cd97e  push eax 
005cd97f  lea edx, [ebp - 0x1c] 
005cd982  push edx 
005cd983  call edi 
005cd985  push eax 
005cd986  lea eax, [ebp - 0x44] 
005cd989  push eax 
005cd98a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005cd990  add esp, 0x10 
005cd993  push eax 
005cd994  call dword ptr [0x5ea3d4] __vbaCastObjVar
005cd99a  push eax 
005cd99b  lea ecx, [ebp - 0x20] 
005cd99e  push ecx 
005cd99f  call edi 
005cd9a1  mov esi, eax 
005cd9a3  lea eax, [ebp - 0x24] 
005cd9a6  push eax 
005cd9a7  lea ecx, [ebp - 0x54] 
005cd9aa  push ecx 
005cd9ab  mov dword ptr [ebp - 0x4c], 3 
005cd9b2  mov dword ptr [ebp - 0x54], 2 
005cd9b9  mov edx, dword ptr [esi] 
005cd9bb  push esi 
005cd9bc  call dword ptr [edx + 0x24] 
005cd9bf  test eax, eax 
005cd9c1  jge 0x5cd9d2 
005cd9c3  push 0x24 
005cd9c5  push 0x40c928 
005cd9ca  push esi 
005cd9cb  push eax 
005cd9cc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cd9d2  mov eax, dword ptr [ebp - 0x24] 
005cd9d5  mov edx, dword ptr [eax] 
005cd9d7  lea ecx, [ebp - 0x28] 
005cd9da  push ecx 
005cd9db  push eax 
005cd9dc  mov esi, eax 
005cd9de  call dword ptr [edx + 0x34] 
005cd9e1  test eax, eax 
005cd9e3  jge 0x5cd9f4 
005cd9e5  push 0x34 
005cd9e7  push 0x40c970 
005cd9ec  push esi 
005cd9ed  push eax 
005cd9ee  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cd9f4  mov eax, dword ptr [ebp - 0x28] 
005cd9f7  push eax 
005cd9f8  lea edx, [ebp - 0x34] 
005cd9fb  mov dword ptr [ebp - 0x28], 0 
005cda02  mov esi, dword ptr [ebx] 
005cda04  push edx 
005cda05  call edi 
005cda07  push eax 
005cda08  push ebx 
005cda09  call dword ptr [esi + 0x5c] 
005cda0c  test eax, eax 
005cda0e  jge 0x5cda1f 
005cda10  push 0x5c 
005cda12  push 0x40c980 
005cda17  push ebx 
005cda18  push eax 
005cda19  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cda1f  lea eax, [ebp - 0x30] 
005cda22  push eax 
005cda23  lea ecx, [ebp - 0x34] 
005cda26  push ecx 
005cda27  lea edx, [ebp - 0x2c] 
005cda2a  push edx 
005cda2b  lea eax, [ebp - 0x24] 
005cda2e  push eax 
005cda2f  lea ecx, [ebp - 0x20] 
005cda32  push ecx 
005cda33  lea edx, [ebp - 0x1c] 
005cda36  push edx 
005cda37  push 6 
005cda39  call dword ptr [0x5ea300] __vbaFreeObjList
005cda3f  add esp, 0x1c 
005cda42  lea eax, [ebp - 0x54] 
005cda45  push eax 
005cda46  lea ecx, [ebp - 0x44] 
005cda49  push ecx 
005cda4a  push 2 
005cda4c  call dword ptr [0x5ea2f0] __vbaFreeVarList
005cda52  mov eax, dword ptr [0x5e0838] 
005cda57  add esp, 0xc 
005cda5a  test eax, eax 
005cda5c  jne 0x5cda73 
005cda5e  push 0x5e0838 
005cda63  push 0x406108 
005cda68  call dword ptr [0x5ea460] __vbaNew2
005cda6e  mov eax, dword ptr [0x5e0838] 
005cda73  mov edx, dword ptr [eax] 
005cda75  push eax 
005cda76  call dword ptr [edx + 0x33c] 
005cda7c  push eax 
005cda7d  lea eax, [ebp - 0x2c] 
005cda80  push eax 
005cda81  call edi 
005cda83  lea edx, [ebp - 0x30] 
005cda86  push edx 
005cda87  mov esi, eax 
005cda89  mov ecx, dword ptr [esi] 
005cda8b  push 2 
005cda8d  push esi 
005cda8e  call dword ptr [ecx + 0x40] 
005cda91  test eax, eax 
005cda93  jge 0x5cdaa4 
005cda95  push 0x40 
005cda97  push 0x40dadc 
005cda9c  push esi 
005cda9d  push eax 
005cda9e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cdaa4  mov eax, dword ptr [0x5e0838] 
005cdaa9  test eax, eax 
005cdaab  mov ebx, dword ptr [ebp - 0x30] 
005cdaae  jne 0x5cdac5 
005cdab0  push 0x5e0838 
005cdab5  push 0x406108 
005cdaba  call dword ptr [0x5ea460] __vbaNew2
005cdac0  mov eax, dword ptr [0x5e0838] 
005cdac5  mov ecx, dword ptr [eax] 
005cdac7  push 0x40c928 
005cdacc  push 0 
005cdace  push 4 
005cdad0  push eax 
005cdad1  call dword ptr [ecx + 0x350] 
005cdad7  push eax 
005cdad8  lea edx, [ebp - 0x1c] 
005cdadb  push edx 
005cdadc  call edi 
005cdade  push eax 
005cdadf  lea eax, [ebp - 0x44] 
005cdae2  push eax 
005cdae3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005cdae9  add esp, 0x10 
005cdaec  push eax 
005cdaed  call dword ptr [0x5ea3d4] __vbaCastObjVar
005cdaf3  push eax 
005cdaf4  lea ecx, [ebp - 0x20] 
005cdaf7  push ecx 
005cdaf8  call edi 
005cdafa  mov esi, eax 
005cdafc  lea eax, [ebp - 0x24] 
005cdaff  push eax 
005cdb00  lea ecx, [ebp - 0x54] 
005cdb03  push ecx 
005cdb04  mov dword ptr [ebp - 0x4c], 5 
005cdb0b  mov dword ptr [ebp - 0x54], 2 
005cdb12  mov edx, dword ptr [esi] 
005cdb14  push esi 
005cdb15  call dword ptr [edx + 0x24] 
005cdb18  test eax, eax 
005cdb1a  jge 0x5cdb2b 
005cdb1c  push 0x24 
005cdb1e  push 0x40c928 
005cdb23  push esi 
005cdb24  push eax 
005cdb25  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cdb2b  mov eax, dword ptr [ebp - 0x24] 
005cdb2e  mov edx, dword ptr [eax] 
005cdb30  lea ecx, [ebp - 0x28] 
005cdb33  push ecx 
005cdb34  push eax 
005cdb35  mov esi, eax 
005cdb37  call dword ptr [edx + 0x34] 
005cdb3a  test eax, eax 
005cdb3c  jge 0x5cdb4d 
005cdb3e  push 0x34 
005cdb40  push 0x40c970 
005cdb45  push esi 
005cdb46  push eax 
005cdb47  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cdb4d  mov eax, dword ptr [ebp - 0x28] 
005cdb50  push eax 
005cdb51  lea edx, [ebp - 0x34] 
005cdb54  mov dword ptr [ebp - 0x28], 0 
005cdb5b  mov esi, dword ptr [ebx] 
005cdb5d  push edx 
005cdb5e  call edi 
005cdb60  push eax 
005cdb61  push ebx 
005cdb62  call dword ptr [esi + 0x5c] 
005cdb65  test eax, eax 
005cdb67  jge 0x5cdb78 
005cdb69  push 0x5c 
005cdb6b  push 0x40c980 
005cdb70  push ebx 
005cdb71  push eax 
005cdb72  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cdb78  lea eax, [ebp - 0x30] 
005cdb7b  push eax 
005cdb7c  lea ecx, [ebp - 0x34] 
005cdb7f  push ecx 
005cdb80  lea edx, [ebp - 0x2c] 
005cdb83  push edx 
005cdb84  lea eax, [ebp - 0x24] 
005cdb87  push eax 
005cdb88  lea ecx, [ebp - 0x20] 
005cdb8b  push ecx 
005cdb8c  lea edx, [ebp - 0x1c] 
005cdb8f  push edx 
005cdb90  push 6 
005cdb92  call dword ptr [0x5ea300] __vbaFreeObjList
005cdb98  add esp, 0x1c 
005cdb9b  lea eax, [ebp - 0x54] 
005cdb9e  push eax 
005cdb9f  lea ecx, [ebp - 0x44] 
005cdba2  push ecx 
005cdba3  push 2 
005cdba5  call dword ptr [0x5ea2f0] __vbaFreeVarList
005cdbab  mov eax, dword ptr [0x5e0838] 
005cdbb0  add esp, 0xc 
005cdbb3  test eax, eax 
005cdbb5  jne 0x5cdbcc 
005cdbb7  push 0x5e0838 
005cdbbc  push 0x406108 
005cdbc1  call dword ptr [0x5ea460] __vbaNew2
005cdbc7  mov eax, dword ptr [0x5e0838] 
005cdbcc  mov edx, dword ptr [eax] 
005cdbce  push eax 
005cdbcf  call dword ptr [edx + 0x338] 
005cdbd5  push eax 
005cdbd6  lea eax, [ebp - 0x2c] 
005cdbd9  push eax 
005cdbda  call edi 
005cdbdc  lea edx, [ebp - 0x30] 
005cdbdf  push edx 
005cdbe0  mov esi, eax 
005cdbe2  mov ecx, dword ptr [esi] 
005cdbe4  push 0 
005cdbe6  push esi 
005cdbe7  call dword ptr [ecx + 0x40] 
005cdbea  test eax, eax 
005cdbec  jge 0x5cdbfd 
005cdbee  push 0x40 
005cdbf0  push 0x40dadc 
005cdbf5  push esi 
005cdbf6  push eax 
005cdbf7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cdbfd  mov eax, dword ptr [0x5e0838] 
005cdc02  test eax, eax 
005cdc04  mov ebx, dword ptr [ebp - 0x30] 
005cdc07  jne 0x5cdc1e 
005cdc09  push 0x5e0838 
005cdc0e  push 0x406108 
005cdc13  call dword ptr [0x5ea460] __vbaNew2
005cdc19  mov eax, dword ptr [0x5e0838] 
005cdc1e  mov ecx, dword ptr [eax] 
005cdc20  push 0x40c928 
005cdc25  push 0 
005cdc27  push 4 
005cdc29  push eax 
005cdc2a  call dword ptr [ecx + 0x350] 
005cdc30  push eax 
005cdc31  lea edx, [ebp - 0x1c] 
005cdc34  push edx 
005cdc35  call edi 
005cdc37  push eax 
005cdc38  lea eax, [ebp - 0x44] 
005cdc3b  push eax 
005cdc3c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005cdc42  add esp, 0x10 
005cdc45  push eax 
005cdc46  call dword ptr [0x5ea3d4] __vbaCastObjVar
005cdc4c  push eax 
005cdc4d  lea ecx, [ebp - 0x20] 
005cdc50  push ecx 
005cdc51  call edi 
005cdc53  mov esi, eax 
005cdc55  lea eax, [ebp - 0x24] 
005cdc58  push eax 
005cdc59  lea ecx, [ebp - 0x54] 
005cdc5c  push ecx 
005cdc5d  mov dword ptr [ebp - 0x4c], 8 
005cdc64  mov dword ptr [ebp - 0x54], 2 
005cdc6b  mov edx, dword ptr [esi] 
005cdc6d  push esi 
005cdc6e  call dword ptr [edx + 0x24] 
005cdc71  test eax, eax 
005cdc73  jge 0x5cdc84 
005cdc75  push 0x24 
005cdc77  push 0x40c928 
005cdc7c  push esi 
005cdc7d  push eax 
005cdc7e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cdc84  mov eax, dword ptr [ebp - 0x24] 
005cdc87  mov edx, dword ptr [eax] 
005cdc89  lea ecx, [ebp - 0x28] 
005cdc8c  push ecx 
005cdc8d  push eax 
005cdc8e  mov esi, eax 
005cdc90  call dword ptr [edx + 0x34] 
005cdc93  test eax, eax 
005cdc95  jge 0x5cdca6 
005cdc97  push 0x34 
005cdc99  push 0x40c970 
005cdc9e  push esi 
005cdc9f  push eax 
005cdca0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cdca6  mov eax, dword ptr [ebp - 0x28] 
005cdca9  sub esp, 0x10 
005cdcac  mov ecx, 9 
005cdcb1  mov esi, esp 
005cdcb3  mov dword ptr [esi], ecx 
005cdcb5  mov dword ptr [ebp - 0x64], ecx 
005cdcb8  mov ecx, dword ptr [ebp - 0x60] 
005cdcbb  mov dword ptr [esi + 4], ecx 
005cdcbe  mov dword ptr [ebp - 0x5c], eax 
005cdcc1  mov dword ptr [esi + 8], eax 
005cdcc4  mov eax, dword ptr [ebp - 0x58] 
005cdcc7  mov dword ptr [ebp - 0x28], 0 
005cdcce  mov edx, dword ptr [ebx] 
005cdcd0  push ebx 
005cdcd1  mov dword ptr [esi + 0xc], eax 
005cdcd4  call dword ptr [edx + 0x44] 
005cdcd7  test eax, eax 
005cdcd9  jge 0x5cdcea 
005cdcdb  push 0x44 
005cdcdd  push 0x40c980 
005cdce2  push ebx 
005cdce3  push eax 
005cdce4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cdcea  lea ecx, [ebp - 0x30] 
005cdced  push ecx 
005cdcee  lea edx, [ebp - 0x2c] 
005cdcf1  push edx 
005cdcf2  lea eax, [ebp - 0x24] 
005cdcf5  push eax 
005cdcf6  lea ecx, [ebp - 0x20] 
005cdcf9  push ecx 
005cdcfa  lea edx, [ebp - 0x1c] 
005cdcfd  push edx 
005cdcfe  push 5 
005cdd00  call dword ptr [0x5ea300] __vbaFreeObjList
005cdd06  add esp, 0x18 
005cdd09  lea eax, [ebp - 0x64] 
005cdd0c  push eax 
005cdd0d  lea ecx, [ebp - 0x54] 
005cdd10  push ecx 
005cdd11  lea edx, [ebp - 0x44] 
005cdd14  push edx 
005cdd15  push 3 
005cdd17  call dword ptr [0x5ea2f0] __vbaFreeVarList
005cdd1d  mov eax, dword ptr [0x5e0838] 
005cdd22  add esp, 0x10 
005cdd25  test eax, eax 
005cdd27  jne 0x5cdd3e 
005cdd29  push 0x5e0838 
005cdd2e  push 0x406108 
005cdd33  call dword ptr [0x5ea460] __vbaNew2
005cdd39  mov eax, dword ptr [0x5e0838] 
005cdd3e  mov ecx, dword ptr [eax] 
005cdd40  push eax 
005cdd41  call dword ptr [ecx + 0x338] 
005cdd47  push eax 
005cdd48  lea edx, [ebp - 0x2c] 
005cdd4b  push edx 
005cdd4c  call edi 
005cdd4e  lea ecx, [ebp - 0x30] 
005cdd51  push ecx 
005cdd52  mov esi, eax 
005cdd54  mov eax, dword ptr [esi] 
005cdd56  push 1 
005cdd58  push esi 
005cdd59  call dword ptr [eax + 0x40] 
005cdd5c  test eax, eax 
005cdd5e  jge 0x5cdd6f 
005cdd60  push 0x40 
005cdd62  push 0x40dadc 
005cdd67  push esi 
005cdd68  push eax 
005cdd69  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cdd6f  mov eax, dword ptr [0x5e0838] 
005cdd74  test eax, eax 
005cdd76  mov ebx, dword ptr [ebp - 0x30] 
005cdd79  jne 0x5cdd90 
005cdd7b  push 0x5e0838 
005cdd80  push 0x406108 
005cdd85  call dword ptr [0x5ea460] __vbaNew2
005cdd8b  mov eax, dword ptr [0x5e0838] 
005cdd90  mov edx, dword ptr [eax] 
005cdd92  push 0x40c928 
005cdd97  push 0 
005cdd99  push 4 
005cdd9b  push eax 
005cdd9c  call dword ptr [edx + 0x350] 
005cdda2  push eax 
005cdda3  lea eax, [ebp - 0x1c] 
005cdda6  push eax 
005cdda7  call edi 
005cdda9  push eax 
005cddaa  lea ecx, [ebp - 0x44] 
005cddad  push ecx 
005cddae  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005cddb4  add esp, 0x10 
005cddb7  push eax 
005cddb8  call dword ptr [0x5ea3d4] __vbaCastObjVar
005cddbe  push eax 
005cddbf  lea edx, [ebp - 0x20] 
005cddc2  push edx 
005cddc3  call edi 
005cddc5  lea ecx, [ebp - 0x24] 
005cddc8  push ecx 
005cddc9  lea edx, [ebp - 0x54] 
005cddcc  mov esi, eax 
005cddce  push edx 
005cddcf  mov dword ptr [ebp - 0x4c], 7 
005cddd6  mov dword ptr [ebp - 0x54], 2 
005cdddd  mov eax, dword ptr [esi] 
005cdddf  push esi 
005cdde0  call dword ptr [eax + 0x24] 
005cdde3  test eax, eax 
005cdde5  jge 0x5cddf6 
005cdde7  push 0x24 
005cdde9  push 0x40c928 
005cddee  push esi 
005cddef  push eax 
005cddf0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cddf6  mov eax, dword ptr [ebp - 0x24] 
005cddf9  mov ecx, dword ptr [eax] 
005cddfb  lea edx, [ebp - 0x28] 
005cddfe  push edx 
005cddff  push eax 
005cde00  mov esi, eax 
005cde02  call dword ptr [ecx + 0x34] 
005cde05  test eax, eax 
005cde07  jge 0x5cde18 
005cde09  push 0x34 
005cde0b  push 0x40c970 
005cde10  push esi 
005cde11  push eax 
005cde12  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cde18  mov eax, dword ptr [ebp - 0x28] 
005cde1b  sub esp, 0x10 
005cde1e  mov ecx, 9 
005cde23  mov esi, esp 
005cde25  mov dword ptr [esi], ecx 
005cde27  mov dword ptr [ebp - 0x64], ecx 
005cde2a  mov ecx, dword ptr [ebp - 0x60] 
005cde2d  mov dword ptr [esi + 4], ecx 
005cde30  mov dword ptr [ebp - 0x5c], eax 
005cde33  mov dword ptr [esi + 8], eax 
005cde36  mov eax, dword ptr [ebp - 0x58] 
005cde39  mov dword ptr [ebp - 0x28], 0 
005cde40  mov edx, dword ptr [ebx] 
005cde42  push ebx 
005cde43  mov dword ptr [esi + 0xc], eax 
005cde46  call dword ptr [edx + 0x44] 
005cde49  test eax, eax 
005cde4b  jge 0x5cde5c 
005cde4d  push 0x44 
005cde4f  push 0x40c980 
005cde54  push ebx 
005cde55  push eax 
005cde56  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cde5c  lea ecx, [ebp - 0x30] 
005cde5f  push ecx 
005cde60  lea edx, [ebp - 0x2c] 
005cde63  push edx 
005cde64  lea eax, [ebp - 0x24] 
005cde67  push eax 
005cde68  lea ecx, [ebp - 0x20] 
005cde6b  push ecx 
005cde6c  lea edx, [ebp - 0x1c] 
005cde6f  push edx 
005cde70  push 5 
005cde72  call dword ptr [0x5ea300] __vbaFreeObjList
005cde78  add esp, 0x18 
005cde7b  lea eax, [ebp - 0x64] 
005cde7e  push eax 
005cde7f  lea ecx, [ebp - 0x54] 
005cde82  push ecx 
005cde83  lea edx, [ebp - 0x44] 
005cde86  push edx 
005cde87  push 3 
005cde89  call dword ptr [0x5ea2f0] __vbaFreeVarList
005cde8f  mov eax, dword ptr [ebp + 0x10] 
005cde92  add esp, 0x10 
005cde95  cmp eax, 6 
005cde98  ja 0x5d036e 
005cde9e  jmp dword ptr [eax*4 + 0x5d24c4] 
005cdea5  mov eax, dword ptr [0x5e0838] 
005cdeaa  test eax, eax 
005cdeac  jne 0x5cdec3 
005cdeae  push 0x5e0838 
005cdeb3  push 0x406108 
005cdeb8  call dword ptr [0x5ea460] __vbaNew2
005cdebe  mov eax, dword ptr [0x5e0838] 
005cdec3  mov ecx, dword ptr [eax] 
005cdec5  push eax 
005cdec6  call dword ptr [ecx + 0x31c] 
005cdecc  push eax 
005cdecd  lea edx, [ebp - 0x1c] 
005cded0  push edx 
005cded1  call edi 
005cded3  mov esi, eax 
005cded5  mov eax, dword ptr [esi] 
005cded7  push 0 
005cded9  push esi 
005cdeda  call dword ptr [eax + 0x5c] 
005cdedd  test eax, eax 
005cdedf  jge 0x5cdef4 
005cdee1  mov ebx, dword ptr [0x5ea324] 
005cdee7  push 0x5c 
005cdee9  push 0x40e0fc 
005cdeee  push esi 
005cdeef  push eax 
005cdef0  call ebx 
005cdef2  jmp 0x5cdefa 
005cdef4  mov ebx, dword ptr [0x5ea324] 
005cdefa  lea ecx, [ebp - 0x1c] 
005cdefd  call dword ptr [0x5ea514] __vbaFreeObj
005cdf03  mov eax, dword ptr [0x5e0838] 
005cdf08  test eax, eax 
005cdf0a  jne 0x5cdf21 
005cdf0c  push 0x5e0838 
005cdf11  push 0x406108 
005cdf16  call dword ptr [0x5ea460] __vbaNew2
005cdf1c  mov eax, dword ptr [0x5e0838] 
005cdf21  mov ecx, dword ptr [eax] 
005cdf23  push eax 
005cdf24  call dword ptr [ecx + 0x32c] 
005cdf2a  push eax 
005cdf2b  lea edx, [ebp - 0x1c] 
005cdf2e  push edx 
005cdf2f  call edi 
005cdf31  mov esi, eax 
005cdf33  mov eax, dword ptr [esi] 
005cdf35  push 0 
005cdf37  push esi 
005cdf38  call dword ptr [eax + 0x5c] 
005cdf3b  test eax, eax 
005cdf3d  jge 0x5cdf4a 
005cdf3f  push 0x5c 
005cdf41  push 0x40e0fc 
005cdf46  push esi 
005cdf47  push eax 
005cdf48  call ebx 
005cdf4a  lea ecx, [ebp - 0x1c] 
005cdf4d  call dword ptr [0x5ea514] __vbaFreeObj
005cdf53  mov eax, dword ptr [0x5e0838] 
005cdf58  test eax, eax 
005cdf5a  jne 0x5cdf71 
005cdf5c  push 0x5e0838 
005cdf61  push 0x406108 
005cdf66  call dword ptr [0x5ea460] __vbaNew2
005cdf6c  mov eax, dword ptr [0x5e0838] 
005cdf71  mov ecx, dword ptr [eax] 
005cdf73  push eax 
005cdf74  call dword ptr [ecx + 0x308] 
005cdf7a  push eax 
005cdf7b  lea edx, [ebp - 0x1c] 
005cdf7e  push edx 
005cdf7f  call edi 
005cdf81  mov esi, eax 
005cdf83  mov eax, dword ptr [esi] 
005cdf85  push 0 
005cdf87  push esi 
005cdf88  call dword ptr [eax + 0x5c] 
005cdf8b  test eax, eax 
005cdf8d  jge 0x5cdf9a 
005cdf8f  push 0x5c 
005cdf91  push 0x40e0fc 
005cdf96  push esi 
005cdf97  push eax 
005cdf98  call ebx 
005cdf9a  lea ecx, [ebp - 0x1c] 
005cdf9d  call dword ptr [0x5ea514] __vbaFreeObj
005cdfa3  mov eax, dword ptr [0x5e0838] 
005cdfa8  test eax, eax 
005cdfaa  jne 0x5cdfbc 
005cdfac  push 0x5e0838 
005cdfb1  push 0x406108 
005cdfb6  call dword ptr [0x5ea460] __vbaNew2
005cdfbc  mov esi, dword ptr [0x5e0838] 
005cdfc2  mov ecx, dword ptr [esi] 
005cdfc4  push 0 
005cdfc6  push esi 
005cdfc7  call dword ptr [ecx + 0x94] 
005cdfcd  test eax, eax 
005cdfcf  jge 0x5cdfdf 
005cdfd1  push 0x94 
005cdfd6  push 0x411050 
005cdfdb  push esi 
005cdfdc  push eax 
005cdfdd  call ebx 
005cdfdf  mov eax, dword ptr [0x5e0838] 
005cdfe4  test eax, eax 
005cdfe6  jne 0x5cdff8 
005cdfe8  push 0x5e0838 
005cdfed  push 0x406108 
005cdff2  call dword ptr [0x5ea460] __vbaNew2
005cdff8  mov esi, dword ptr [0x5e0838] 
005cdffe  mov edx, dword ptr [esi] 
005ce000  push 0 
005ce002  push esi 
005ce003  call dword ptr [edx + 0x1bc] 
005ce009  test eax, eax 
005ce00b  jge 0x5d036e 
005ce011  push 0x1bc 
005ce016  push 0x411050 
005ce01b  push esi 
005ce01c  push eax 
005ce01d  call ebx 
005ce01f  jmp 0x5d036e 
005ce024  mov eax, dword ptr [0x5e0838] 
005ce029  test eax, eax 
005ce02b  jne 0x5ce03d 
005ce02d  push 0x5e0838 
005ce032  push 0x406108 
005ce037  call dword ptr [0x5ea460] __vbaNew2
005ce03d  mov esi, dword ptr [0x5e0838] 
005ce043  mov eax, dword ptr [esi] 
005ce045  push 0x411414 
005ce04a  push esi 
005ce04b  call dword ptr [eax + 0x6fc] 
005ce051  test eax, eax 
005ce053  jge 0x5ce06b 
005ce055  mov ebx, dword ptr [0x5ea324] 
005ce05b  push 0x6fc 
005ce060  push 0x411080 
005ce065  push esi 
005ce066  push eax 
005ce067  call ebx 
005ce069  jmp 0x5ce071 
005ce06b  mov ebx, dword ptr [0x5ea324] 
005ce071  mov eax, dword ptr [0x5e0838] 
005ce076  test eax, eax 
005ce078  jne 0x5ce08f 
005ce07a  push 0x5e0838 
005ce07f  push 0x406108 
005ce084  call dword ptr [0x5ea460] __vbaNew2
005ce08a  mov eax, dword ptr [0x5e0838] 
005ce08f  mov ecx, dword ptr [eax] 
005ce091  push eax 
005ce092  call dword ptr [ecx + 0x31c] 
005ce098  push eax 
005ce099  lea edx, [ebp - 0x1c] 
005ce09c  push edx 
005ce09d  call edi 
005ce09f  mov esi, eax 
005ce0a1  mov eax, dword ptr [esi] 
005ce0a3  push -1 
005ce0a5  push esi 
005ce0a6  call dword ptr [eax + 0x5c] 
005ce0a9  test eax, eax 
005ce0ab  jge 0x5ce0b8 
005ce0ad  push 0x5c 
005ce0af  push 0x40e0fc 
005ce0b4  push esi 
005ce0b5  push eax 
005ce0b6  call ebx 
005ce0b8  lea ecx, [ebp - 0x1c] 
005ce0bb  call dword ptr [0x5ea514] __vbaFreeObj
005ce0c1  mov eax, dword ptr [0x5e0838] 
005ce0c6  test eax, eax 
005ce0c8  jne 0x5ce0df 
005ce0ca  push 0x5e0838 
005ce0cf  push 0x406108 
005ce0d4  call dword ptr [0x5ea460] __vbaNew2
005ce0da  mov eax, dword ptr [0x5e0838] 
005ce0df  mov ecx, dword ptr [eax] 
005ce0e1  push eax 
005ce0e2  call dword ptr [ecx + 0x32c] 
005ce0e8  push eax 
005ce0e9  lea edx, [ebp - 0x1c] 
005ce0ec  push edx 
005ce0ed  call edi 
005ce0ef  mov esi, eax 
005ce0f1  mov eax, dword ptr [esi] 
005ce0f3  push 0 
005ce0f5  push esi 
005ce0f6  call dword ptr [eax + 0x5c] 
005ce0f9  test eax, eax 
005ce0fb  jge 0x5ce108 
005ce0fd  push 0x5c 
005ce0ff  push 0x40e0fc 
005ce104  push esi 
005ce105  push eax 
005ce106  call ebx 
005ce108  lea ecx, [ebp - 0x1c] 
005ce10b  call dword ptr [0x5ea514] __vbaFreeObj
005ce111  mov eax, dword ptr [0x5e0838] 
005ce116  test eax, eax 
005ce118  jne 0x5ce12f 
005ce11a  push 0x5e0838 
005ce11f  push 0x406108 
005ce124  call dword ptr [0x5ea460] __vbaNew2
005ce12a  mov eax, dword ptr [0x5e0838] 
005ce12f  mov ecx, dword ptr [eax] 
005ce131  push eax 
005ce132  call dword ptr [ecx + 0x308] 
005ce138  push eax 
005ce139  lea edx, [ebp - 0x1c] 
005ce13c  push edx 
005ce13d  call edi 
005ce13f  mov esi, eax 
005ce141  mov eax, dword ptr [esi] 
005ce143  push 0 
005ce145  push esi 
005ce146  call dword ptr [eax + 0x5c] 
005ce149  test eax, eax 
005ce14b  jge 0x5ce158 
005ce14d  push 0x5c 
005ce14f  push 0x40e0fc 
005ce154  push esi 
005ce155  push eax 
005ce156  call ebx 
005ce158  lea ecx, [ebp - 0x1c] 
005ce15b  call dword ptr [0x5ea514] __vbaFreeObj
005ce161  mov eax, dword ptr [0x5e0838] 
005ce166  test eax, eax 
005ce168  jne 0x5ce17f 
005ce16a  push 0x5e0838 
005ce16f  push 0x406108 
005ce174  call dword ptr [0x5ea460] __vbaNew2
005ce17a  mov eax, dword ptr [0x5e0838] 
005ce17f  mov ecx, dword ptr [eax] 
005ce181  push eax 
005ce182  call dword ptr [ecx + 0x340] 
005ce188  push eax 
005ce189  lea edx, [ebp - 0x1c] 
005ce18c  push edx 
005ce18d  call edi 
005ce18f  lea ecx, [ebp - 0x20] 
005ce192  push ecx 
005ce193  mov esi, eax 
005ce195  mov eax, dword ptr [esi] 
005ce197  push 0 
005ce199  push esi 
005ce19a  call dword ptr [eax + 0x40] 
005ce19d  test eax, eax 
005ce19f  jge 0x5ce1ac 
005ce1a1  push 0x40 
005ce1a3  push 0x40dadc 
005ce1a8  push esi 
005ce1a9  push eax 
005ce1aa  call ebx 
005ce1ac  mov eax, dword ptr [ebp - 0x20] 
005ce1af  mov edx, dword ptr [eax] 
005ce1b1  push -1 
005ce1b3  push eax 
005ce1b4  mov esi, eax 
005ce1b6  call dword ptr [edx + 0x8c] 
005ce1bc  test eax, eax 
005ce1be  jge 0x5ce1ce 
005ce1c0  push 0x8c 
005ce1c5  push 0x40c980 
005ce1ca  push esi 
005ce1cb  push eax 
005ce1cc  call ebx 
005ce1ce  lea eax, [ebp - 0x20] 
005ce1d1  push eax 
005ce1d2  lea ecx, [ebp - 0x1c] 
005ce1d5  push ecx 
005ce1d6  push 2 
005ce1d8  call dword ptr [0x5ea300] __vbaFreeObjList
005ce1de  mov eax, dword ptr [0x5e0838] 
005ce1e3  add esp, 0xc 
005ce1e6  test eax, eax 
005ce1e8  jne 0x5ce1ff 
005ce1ea  push 0x5e0838 
005ce1ef  push 0x406108 
005ce1f4  call dword ptr [0x5ea460] __vbaNew2
005ce1fa  mov eax, dword ptr [0x5e0838] 
005ce1ff  mov edx, dword ptr [eax] 
005ce201  push eax 
005ce202  call dword ptr [edx + 0x340] 
005ce208  push eax 
005ce209  lea eax, [ebp - 0x1c] 
005ce20c  push eax 
005ce20d  call edi 
005ce20f  lea edx, [ebp - 0x20] 
005ce212  push edx 
005ce213  mov esi, eax 
005ce215  mov ecx, dword ptr [esi] 
005ce217  push 1 
005ce219  push esi 
005ce21a  call dword ptr [ecx + 0x40] 
005ce21d  test eax, eax 
005ce21f  jge 0x5ce22c 
005ce221  push 0x40 
005ce223  push 0x40dadc 
005ce228  push esi 
005ce229  push eax 
005ce22a  call ebx 
005ce22c  mov eax, dword ptr [ebp - 0x20] 
005ce22f  mov ecx, dword ptr [eax] 
005ce231  push -1 
005ce233  push eax 
005ce234  mov esi, eax 
005ce236  call dword ptr [ecx + 0x8c] 
005ce23c  test eax, eax 
005ce23e  jge 0x5ce24e 
005ce240  push 0x8c 
005ce245  push 0x40c980 
005ce24a  push esi 
005ce24b  push eax 
005ce24c  call ebx 
005ce24e  lea edx, [ebp - 0x20] 
005ce251  push edx 
005ce252  lea eax, [ebp - 0x1c] 
005ce255  push eax 
005ce256  push 2 
005ce258  call dword ptr [0x5ea300] __vbaFreeObjList
005ce25e  mov eax, dword ptr [0x5e0838] 
005ce263  add esp, 0xc 
005ce266  test eax, eax 
005ce268  jne 0x5ce27f 
005ce26a  push 0x5e0838 
005ce26f  push 0x406108 
005ce274  call dword ptr [0x5ea460] __vbaNew2
005ce27a  mov eax, dword ptr [0x5e0838] 
005ce27f  mov ecx, dword ptr [eax] 
005ce281  push eax 
005ce282  call dword ptr [ecx + 0x318] 
005ce288  push eax 
005ce289  lea edx, [ebp - 0x1c] 
005ce28c  push edx 
005ce28d  call edi 
005ce28f  mov esi, eax 
005ce291  mov eax, dword ptr [esi] 
005ce293  push -1 
005ce295  push esi 
005ce296  call dword ptr [eax + 0x9c] 
005ce29c  test eax, eax 
005ce29e  jge 0x5ce2ae 
005ce2a0  push 0x9c 
005ce2a5  push 0x40d8e0 
005ce2aa  push esi 
005ce2ab  push eax 
005ce2ac  call ebx 
005ce2ae  lea ecx, [ebp - 0x1c] 
005ce2b1  call dword ptr [0x5ea514] __vbaFreeObj
005ce2b7  mov eax, dword ptr [0x5e0838] 
005ce2bc  test eax, eax 
005ce2be  jne 0x5ce2d5 
005ce2c0  push 0x5e0838 
005ce2c5  push 0x406108 
005ce2ca  call dword ptr [0x5ea460] __vbaNew2
005ce2d0  mov eax, dword ptr [0x5e0838] 
005ce2d5  mov ecx, dword ptr [eax] 
005ce2d7  push eax 
005ce2d8  call dword ptr [ecx + 0x318] 
005ce2de  push eax 
005ce2df  lea edx, [ebp - 0x1c] 
005ce2e2  push edx 
005ce2e3  call edi 
005ce2e5  mov esi, eax 
005ce2e7  mov eax, dword ptr [esi] 
005ce2e9  push -1 
005ce2eb  push esi 
005ce2ec  call dword ptr [eax + 0x94] 
005ce2f2  test eax, eax 
005ce2f4  jge 0x5ce304 
005ce2f6  push 0x94 
005ce2fb  push 0x40d8e0 
005ce300  push esi 
005ce301  push eax 
005ce302  call ebx 
005ce304  lea ecx, [ebp - 0x1c] 
005ce307  call dword ptr [0x5ea514] __vbaFreeObj
005ce30d  mov eax, dword ptr [0x5e0838] 
005ce312  test eax, eax 
005ce314  jne 0x5ce32b 
005ce316  push 0x5e0838 
005ce31b  push 0x406108 
005ce320  call dword ptr [0x5ea460] __vbaNew2
005ce326  mov eax, dword ptr [0x5e0838] 
005ce32b  mov ecx, dword ptr [eax] 
005ce32d  push eax 
005ce32e  call dword ptr [ecx + 0x304] 
005ce334  push eax 
005ce335  lea edx, [ebp - 0x1c] 
005ce338  push edx 
005ce339  call edi 
005ce33b  mov esi, eax 
005ce33d  mov eax, dword ptr [esi] 
005ce33f  push 0 
005ce341  push esi 
005ce342  call dword ptr [eax + 0x9c] 
005ce348  test eax, eax 
005ce34a  jge 0x5ce35a 
005ce34c  push 0x9c 
005ce351  push 0x40d8e0 
005ce356  push esi 
005ce357  push eax 
005ce358  call ebx 
005ce35a  lea ecx, [ebp - 0x1c] 
005ce35d  call dword ptr [0x5ea514] __vbaFreeObj
005ce363  mov eax, dword ptr [0x5e0838] 
005ce368  test eax, eax 
005ce36a  jne 0x5ce381 
005ce36c  push 0x5e0838 
005ce371  push 0x406108 
005ce376  call dword ptr [0x5ea460] __vbaNew2
005ce37c  mov eax, dword ptr [0x5e0838] 
005ce381  mov ecx, dword ptr [eax] 
005ce383  push eax 
005ce384  call dword ptr [ecx + 0x304] 
005ce38a  push eax 
005ce38b  lea edx, [ebp - 0x1c] 
005ce38e  push edx 
005ce38f  call edi 
005ce391  mov esi, eax 
005ce393  mov eax, dword ptr [esi] 
005ce395  push 0 
005ce397  push esi 
005ce398  call dword ptr [eax + 0x94] 
005ce39e  test eax, eax 
005ce3a0  jge 0x5ce9d1 
005ce3a6  push 0x94 
005ce3ab  push 0x40d8e0 
005ce3b0  push esi 
005ce3b1  push eax 
005ce3b2  call ebx 
005ce3b4  lea ecx, [ebp - 0x1c] 
005ce3b7  call dword ptr [0x5ea514] __vbaFreeObj
005ce3bd  mov eax, dword ptr [0x5e0838] 
005ce3c2  test eax, eax 
005ce3c4  jne 0x5ce9f8 
005ce3ca  push 0x5e0838 
005ce3cf  push 0x406108 
005ce3d4  call dword ptr [0x5ea460] __vbaNew2
005ce3da  mov eax, dword ptr [0x5e0838] 
005ce3df  mov ecx, dword ptr [eax] 
005ce3e1  push eax 
005ce3e2  call dword ptr [ecx + 0x324] 
005ce3e8  push eax 
005ce3e9  lea edx, [ebp - 0x1c] 
005ce3ec  push edx 
005ce3ed  call edi 
005ce3ef  mov esi, eax 
005ce3f1  mov eax, dword ptr [esi] 
005ce3f3  push 0 
005ce3f5  push esi 
005ce3f6  call dword ptr [eax + 0x9c] 
005ce3fc  test eax, eax 
005ce3fe  jge 0x5cea27 
005ce404  push 0x9c 
005ce409  push 0x40d8e0 
005ce40e  push esi 
005ce40f  push eax 
005ce410  call ebx 
005ce412  lea ecx, [ebp - 0x1c] 
005ce415  call dword ptr [0x5ea514] __vbaFreeObj
005ce41b  mov eax, dword ptr [0x5e0838] 
005ce420  test eax, eax 
005ce422  jne 0x5cea4e 
005ce428  push 0x5e0838 
005ce42d  push 0x406108 
005ce432  call dword ptr [0x5ea460] __vbaNew2
005ce438  mov eax, dword ptr [0x5e0838] 
005ce43d  mov ecx, dword ptr [eax] 
005ce43f  push eax 
005ce440  call dword ptr [ecx + 0x324] 
005ce446  push eax 
005ce447  lea edx, [ebp - 0x1c] 
005ce44a  push edx 
005ce44b  call edi 
005ce44d  mov esi, eax 
005ce44f  mov eax, dword ptr [esi] 
005ce451  push 0 
005ce453  push esi 
005ce454  call dword ptr [eax + 0x94] 
005ce45a  test eax, eax 
005ce45c  jge 0x5cf0de 
005ce462  push 0x94 
005ce467  push 0x40d8e0 
005ce46c  push esi 
005ce46d  push eax 
005ce46e  call ebx 
005ce470  lea ecx, [ebp - 0x1c] 
005ce473  call dword ptr [0x5ea514] __vbaFreeObj
005ce479  mov eax, dword ptr [0x5e0838] 
005ce47e  test eax, eax 
005ce480  jne 0x5cf105 
005ce486  push 0x5e0838 
005ce48b  push 0x406108 
005ce490  call dword ptr [0x5ea460] __vbaNew2
005ce496  mov eax, dword ptr [0x5e0838] 
005ce49b  mov ecx, dword ptr [eax] 
005ce49d  push eax 
005ce49e  call dword ptr [ecx + 0x334] 
005ce4a4  push eax 
005ce4a5  lea edx, [ebp - 0x1c] 
005ce4a8  push edx 
005ce4a9  call edi 
005ce4ab  mov esi, eax 
005ce4ad  mov eax, dword ptr [esi] 
005ce4af  push 0 
005ce4b1  push esi 
005ce4b2  call dword ptr [eax + 0x8c] 
005ce4b8  test eax, eax 
005ce4ba  jge 0x5cf134 
005ce4c0  push 0x8c 
005ce4c5  push 0x40c980 
005ce4ca  push esi 
005ce4cb  push eax 
005ce4cc  call ebx 
005ce4ce  lea ecx, [ebp - 0x1c] 
005ce4d1  call dword ptr [0x5ea514] __vbaFreeObj
005ce4d7  mov eax, dword ptr [0x5e0838] 
005ce4dc  test eax, eax 
005ce4de  jne 0x5cf15b 
005ce4e4  push 0x5e0838 
005ce4e9  push 0x406108 
005ce4ee  call dword ptr [0x5ea460] __vbaNew2
005ce4f4  mov eax, dword ptr [0x5e0838] 
005ce4f9  mov ecx, dword ptr [eax] 
005ce4fb  push eax 
005ce4fc  call dword ptr [ecx + 0x338] 
005ce502  push eax 
005ce503  lea edx, [ebp - 0x1c] 
005ce506  push edx 
005ce507  call edi 
005ce509  lea ecx, [ebp - 0x20] 
005ce50c  push ecx 
005ce50d  mov esi, eax 
005ce50f  mov eax, dword ptr [esi] 
005ce511  push 0 
005ce513  push esi 
005ce514  call dword ptr [eax + 0x40] 
005ce517  test eax, eax 
005ce519  jge 0x5cf188 
005ce51f  push 0x40 
005ce521  push 0x40dadc 
005ce526  push esi 
005ce527  push eax 
005ce528  call ebx 
005ce52a  mov eax, dword ptr [ebp - 0x20] 
005ce52d  mov edx, dword ptr [eax] 
005ce52f  push -1 
005ce531  push eax 
005ce532  mov esi, eax 
005ce534  call dword ptr [edx + 0x8c] 
005ce53a  test eax, eax 
005ce53c  jge 0x5cf1aa 
005ce542  push 0x8c 
005ce547  push 0x40c980 
005ce54c  push esi 
005ce54d  push eax 
005ce54e  call ebx 
005ce550  lea eax, [ebp - 0x20] 
005ce553  push eax 
005ce554  lea ecx, [ebp - 0x1c] 
005ce557  push ecx 
005ce558  push 2 
005ce55a  call dword ptr [0x5ea300] __vbaFreeObjList
005ce560  mov eax, dword ptr [0x5e0838] 
005ce565  add esp, 0xc 
005ce568  test eax, eax 
005ce56a  jne 0x5cf1db 
005ce570  push 0x5e0838 
005ce575  push 0x406108 
005ce57a  call dword ptr [0x5ea460] __vbaNew2
005ce580  mov eax, dword ptr [0x5e0838] 
005ce585  mov edx, dword ptr [eax] 
005ce587  push eax 
005ce588  call dword ptr [edx + 0x338] 
005ce58e  push eax 
005ce58f  lea eax, [ebp - 0x1c] 
005ce592  push eax 
005ce593  call edi 
005ce595  lea edx, [ebp - 0x20] 
005ce598  push edx 
005ce599  mov esi, eax 
005ce59b  mov ecx, dword ptr [esi] 
005ce59d  push 1 
005ce59f  push esi 
005ce5a0  call dword ptr [ecx + 0x40] 
005ce5a3  test eax, eax 
005ce5a5  jge 0x5cf208 
005ce5ab  push 0x40 
005ce5ad  push 0x40dadc 
005ce5b2  push esi 
005ce5b3  push eax 
005ce5b4  call ebx 
005ce5b6  mov eax, dword ptr [ebp - 0x20] 
005ce5b9  mov ecx, dword ptr [eax] 
005ce5bb  push -1 
005ce5bd  push eax 
005ce5be  mov esi, eax 
005ce5c0  call dword ptr [ecx + 0x8c] 
005ce5c6  test eax, eax 
005ce5c8  jge 0x5cf22a 
005ce5ce  push 0x8c 
005ce5d3  push 0x40c980 
005ce5d8  push esi 
005ce5d9  push eax 
005ce5da  call ebx 
005ce5dc  lea edx, [ebp - 0x20] 
005ce5df  push edx 
005ce5e0  lea eax, [ebp - 0x1c] 
005ce5e3  push eax 
005ce5e4  push 2 
005ce5e6  call dword ptr [0x5ea300] __vbaFreeObjList
005ce5ec  mov eax, dword ptr [0x5e0838] 
005ce5f1  add esp, 0xc 
005ce5f4  test eax, eax 
005ce5f6  jne 0x5cf256 
005ce5fc  push 0x5e0838 
005ce601  push 0x406108 
005ce606  call dword ptr [0x5ea460] __vbaNew2
005ce60c  mov esi, dword ptr [0x5e0838] 
005ce612  mov ecx, dword ptr [esi] 
005ce614  push -1 
005ce616  push esi 
005ce617  call dword ptr [ecx + 0x1bc] 
005ce61d  test eax, eax 
005ce61f  jge 0x5cf279 
005ce625  push 0x1bc 
005ce62a  push 0x411050 
005ce62f  push esi 
005ce630  push eax 
005ce631  call ebx 
005ce633  mov eax, dword ptr [0x5e0838] 
005ce638  test eax, eax 
005ce63a  jne 0x5cfef3 
005ce640  jmp 0x5cfee3 
005ce645  mov eax, dword ptr [0x5e0838] 
005ce64a  test eax, eax 
005ce64c  jne 0x5ce65e 
005ce64e  push 0x5e0838 
005ce653  push 0x406108 
005ce658  call dword ptr [0x5ea460] __vbaNew2
005ce65e  mov esi, dword ptr [0x5e0838] 
005ce664  mov eax, dword ptr [esi] 
005ce666  push 0x411438 
005ce66b  push esi 
005ce66c  call dword ptr [eax + 0x6fc] 
005ce672  test eax, eax 
005ce674  jge 0x5ce68c 
005ce676  mov ebx, dword ptr [0x5ea324] 
005ce67c  push 0x6fc 
005ce681  push 0x411080 
005ce686  push esi 
005ce687  push eax 
005ce688  call ebx 
005ce68a  jmp 0x5ce692 
005ce68c  mov ebx, dword ptr [0x5ea324] 
005ce692  mov eax, dword ptr [0x5e0838] 
005ce697  test eax, eax 
005ce699  jne 0x5ce6b0 
005ce69b  push 0x5e0838 
005ce6a0  push 0x406108 
005ce6a5  call dword ptr [0x5ea460] __vbaNew2
005ce6ab  mov eax, dword ptr [0x5e0838] 
005ce6b0  mov ecx, dword ptr [eax] 
005ce6b2  push eax 
005ce6b3  call dword ptr [ecx + 0x31c] 
005ce6b9  push eax 
005ce6ba  lea edx, [ebp - 0x1c] 
005ce6bd  push edx 
005ce6be  call edi 
005ce6c0  mov esi, eax 
005ce6c2  mov eax, dword ptr [esi] 
005ce6c4  push 0 
005ce6c6  push esi 
005ce6c7  call dword ptr [eax + 0x5c] 
005ce6ca  test eax, eax 
005ce6cc  jge 0x5ce6d9 
005ce6ce  push 0x5c 
005ce6d0  push 0x40e0fc 
005ce6d5  push esi 
005ce6d6  push eax 
005ce6d7  call ebx 
005ce6d9  lea ecx, [ebp - 0x1c] 
005ce6dc  call dword ptr [0x5ea514] __vbaFreeObj
005ce6e2  mov eax, dword ptr [0x5e0838] 
005ce6e7  test eax, eax 
005ce6e9  jne 0x5ce700 
005ce6eb  push 0x5e0838 
005ce6f0  push 0x406108 
005ce6f5  call dword ptr [0x5ea460] __vbaNew2
005ce6fb  mov eax, dword ptr [0x5e0838] 
005ce700  mov ecx, dword ptr [eax] 
005ce702  push eax 
005ce703  call dword ptr [ecx + 0x32c] 
005ce709  push eax 
005ce70a  lea edx, [ebp - 0x1c] 
005ce70d  push edx 
005ce70e  call edi 
005ce710  mov esi, eax 
005ce712  mov eax, dword ptr [esi] 
005ce714  push 0 
005ce716  push esi 
005ce717  call dword ptr [eax + 0x5c] 
005ce71a  test eax, eax 
005ce71c  jge 0x5ce729 
005ce71e  push 0x5c 
005ce720  push 0x40e0fc 
005ce725  push esi 
005ce726  push eax 
005ce727  call ebx 
005ce729  lea ecx, [ebp - 0x1c] 
005ce72c  call dword ptr [0x5ea514] __vbaFreeObj
005ce732  mov eax, dword ptr [0x5e0838] 
005ce737  test eax, eax 
005ce739  jne 0x5ce750 
005ce73b  push 0x5e0838 
005ce740  push 0x406108 
005ce745  call dword ptr [0x5ea460] __vbaNew2
005ce74b  mov eax, dword ptr [0x5e0838] 
005ce750  mov ecx, dword ptr [eax] 
005ce752  push eax 
005ce753  call dword ptr [ecx + 0x308] 
005ce759  push eax 
005ce75a  lea edx, [ebp - 0x1c] 
005ce75d  push edx 
005ce75e  call edi 
005ce760  mov esi, eax 
005ce762  mov eax, dword ptr [esi] 
005ce764  push -1 
005ce766  push esi 
005ce767  call dword ptr [eax + 0x5c] 
005ce76a  test eax, eax 
005ce76c  jge 0x5ce779 
005ce76e  push 0x5c 
005ce770  push 0x40e0fc 
005ce775  push esi 
005ce776  push eax 
005ce777  call ebx 
005ce779  lea ecx, [ebp - 0x1c] 
005ce77c  call dword ptr [0x5ea514] __vbaFreeObj
005ce782  mov eax, dword ptr [0x5e0838] 
005ce787  test eax, eax 
005ce789  jne 0x5ce7a0 
005ce78b  push 0x5e0838 
005ce790  push 0x406108 
005ce795  call dword ptr [0x5ea460] __vbaNew2
005ce79b  mov eax, dword ptr [0x5e0838] 
005ce7a0  mov ecx, dword ptr [eax] 
005ce7a2  push eax 
005ce7a3  call dword ptr [ecx + 0x340] 
005ce7a9  push eax 
005ce7aa  lea edx, [ebp - 0x1c] 
005ce7ad  push edx 
005ce7ae  call edi 
005ce7b0  lea ecx, [ebp - 0x20] 
005ce7b3  push ecx 
005ce7b4  mov esi, eax 
005ce7b6  mov eax, dword ptr [esi] 
005ce7b8  push 0 
005ce7ba  push esi 
005ce7bb  call dword ptr [eax + 0x40] 
005ce7be  test eax, eax 
005ce7c0  jge 0x5ce7cd 
005ce7c2  push 0x40 
005ce7c4  push 0x40dadc 
005ce7c9  push esi 
005ce7ca  push eax 
005ce7cb  call ebx 
005ce7cd  mov eax, dword ptr [ebp - 0x20] 
005ce7d0  mov edx, dword ptr [eax] 
005ce7d2  push -1 
005ce7d4  push eax 
005ce7d5  mov esi, eax 
005ce7d7  call dword ptr [edx + 0x8c] 
005ce7dd  test eax, eax 
005ce7df  jge 0x5ce7ef 
005ce7e1  push 0x8c 
005ce7e6  push 0x40c980 
005ce7eb  push esi 
005ce7ec  push eax 
005ce7ed  call ebx 
005ce7ef  lea eax, [ebp - 0x20] 
005ce7f2  push eax 
005ce7f3  lea ecx, [ebp - 0x1c] 
005ce7f6  push ecx 
005ce7f7  push 2 
005ce7f9  call dword ptr [0x5ea300] __vbaFreeObjList
005ce7ff  mov eax, dword ptr [0x5e0838] 
005ce804  add esp, 0xc 
005ce807  test eax, eax 
005ce809  jne 0x5ce820 
005ce80b  push 0x5e0838 
005ce810  push 0x406108 
005ce815  call dword ptr [0x5ea460] __vbaNew2
005ce81b  mov eax, dword ptr [0x5e0838] 
005ce820  mov edx, dword ptr [eax] 
005ce822  push eax 
005ce823  call dword ptr [edx + 0x340] 
005ce829  push eax 
005ce82a  lea eax, [ebp - 0x1c] 
005ce82d  push eax 
005ce82e  call edi 
005ce830  lea edx, [ebp - 0x20] 
005ce833  push edx 
005ce834  mov esi, eax 
005ce836  mov ecx, dword ptr [esi] 
005ce838  push 1 
005ce83a  push esi 
005ce83b  call dword ptr [ecx + 0x40] 
005ce83e  test eax, eax 
005ce840  jge 0x5ce84d 
005ce842  push 0x40 
005ce844  push 0x40dadc 
005ce849  push esi 
005ce84a  push eax 
005ce84b  call ebx 
005ce84d  mov eax, dword ptr [ebp - 0x20] 
005ce850  mov ecx, dword ptr [eax] 
005ce852  push -1 
005ce854  push eax 
005ce855  mov esi, eax 
005ce857  call dword ptr [ecx + 0x8c] 
005ce85d  test eax, eax 
005ce85f  jge 0x5ce86f 
005ce861  push 0x8c 
005ce866  push 0x40c980 
005ce86b  push esi 
005ce86c  push eax 
005ce86d  call ebx 
005ce86f  lea edx, [ebp - 0x20] 
005ce872  push edx 
005ce873  lea eax, [ebp - 0x1c] 
005ce876  push eax 
005ce877  push 2 
005ce879  call dword ptr [0x5ea300] __vbaFreeObjList
005ce87f  mov eax, dword ptr [0x5e0838] 
005ce884  add esp, 0xc 
005ce887  test eax, eax 
005ce889  jne 0x5ce8a0 
005ce88b  push 0x5e0838 
005ce890  push 0x406108 
005ce895  call dword ptr [0x5ea460] __vbaNew2
005ce89b  mov eax, dword ptr [0x5e0838] 
005ce8a0  mov ecx, dword ptr [eax] 
005ce8a2  push eax 
005ce8a3  call dword ptr [ecx + 0x318] 
005ce8a9  push eax 
005ce8aa  lea edx, [ebp - 0x1c] 
005ce8ad  push edx 
005ce8ae  call edi 
005ce8b0  mov esi, eax 
005ce8b2  mov eax, dword ptr [esi] 
005ce8b4  push 0 
005ce8b6  push esi 
005ce8b7  call dword ptr [eax + 0x9c] 
005ce8bd  test eax, eax 
005ce8bf  jge 0x5ce8cf 
005ce8c1  push 0x9c 
005ce8c6  push 0x40d8e0 
005ce8cb  push esi 
005ce8cc  push eax 
005ce8cd  call ebx 
005ce8cf  lea ecx, [ebp - 0x1c] 
005ce8d2  call dword ptr [0x5ea514] __vbaFreeObj
005ce8d8  mov eax, dword ptr [0x5e0838] 
005ce8dd  test eax, eax 
005ce8df  jne 0x5ce8f6 
005ce8e1  push 0x5e0838 
005ce8e6  push 0x406108 
005ce8eb  call dword ptr [0x5ea460] __vbaNew2
005ce8f1  mov eax, dword ptr [0x5e0838] 
005ce8f6  mov ecx, dword ptr [eax] 
005ce8f8  push eax 
005ce8f9  call dword ptr [ecx + 0x318] 
005ce8ff  push eax 
005ce900  lea edx, [ebp - 0x1c] 
005ce903  push edx 
005ce904  call edi 
005ce906  mov esi, eax 
005ce908  mov eax, dword ptr [esi] 
005ce90a  push 0 
005ce90c  push esi 
005ce90d  call dword ptr [eax + 0x94] 
005ce913  test eax, eax 
005ce915  jge 0x5ce925 
005ce917  push 0x94 
005ce91c  push 0x40d8e0 
005ce921  push esi 
005ce922  push eax 
005ce923  call ebx 
005ce925  lea ecx, [ebp - 0x1c] 
005ce928  call dword ptr [0x5ea514] __vbaFreeObj
005ce92e  mov eax, dword ptr [0x5e0838] 
005ce933  test eax, eax 
005ce935  jne 0x5ce94c 
005ce937  push 0x5e0838 
005ce93c  push 0x406108 
005ce941  call dword ptr [0x5ea460] __vbaNew2
005ce947  mov eax, dword ptr [0x5e0838] 
005ce94c  mov ecx, dword ptr [eax] 
005ce94e  push eax 
005ce94f  call dword ptr [ecx + 0x304] 
005ce955  push eax 
005ce956  lea edx, [ebp - 0x1c] 
005ce959  push edx 
005ce95a  call edi 
005ce95c  mov esi, eax 
005ce95e  mov eax, dword ptr [esi] 
005ce960  push -1 
005ce962  push esi 
005ce963  call dword ptr [eax + 0x9c] 
005ce969  test eax, eax 
005ce96b  jge 0x5ce97b 
005ce96d  push 0x9c 
005ce972  push 0x40d8e0 
005ce977  push esi 
005ce978  push eax 
005ce979  call ebx 
005ce97b  lea ecx, [ebp - 0x1c] 
005ce97e  call dword ptr [0x5ea514] __vbaFreeObj
005ce984  mov eax, dword ptr [0x5e0838] 
005ce989  test eax, eax 
005ce98b  jne 0x5ce9a2 
005ce98d  push 0x5e0838 
005ce992  push 0x406108 
005ce997  call dword ptr [0x5ea460] __vbaNew2
005ce99d  mov eax, dword ptr [0x5e0838] 
005ce9a2  mov ecx, dword ptr [eax] 
005ce9a4  push eax 
005ce9a5  call dword ptr [ecx + 0x304] 
005ce9ab  push eax 
005ce9ac  lea edx, [ebp - 0x1c] 
005ce9af  push edx 
005ce9b0  call edi 
005ce9b2  mov esi, eax 
005ce9b4  mov eax, dword ptr [esi] 
005ce9b6  push -1 
005ce9b8  push esi 
005ce9b9  call dword ptr [eax + 0x94] 
005ce9bf  test eax, eax 
005ce9c1  jge 0x5ce9d1 
005ce9c3  push 0x94 
005ce9c8  push 0x40d8e0 
005ce9cd  push esi 
005ce9ce  push eax 
005ce9cf  call ebx 
005ce9d1  lea ecx, [ebp - 0x1c] 
005ce9d4  call dword ptr [0x5ea514] __vbaFreeObj
005ce9da  mov eax, dword ptr [0x5e0838] 
005ce9df  test eax, eax 
005ce9e1  jne 0x5ce9f8 
005ce9e3  push 0x5e0838 
005ce9e8  push 0x406108 
005ce9ed  call dword ptr [0x5ea460] __vbaNew2
005ce9f3  mov eax, dword ptr [0x5e0838] 
005ce9f8  mov ecx, dword ptr [eax] 
005ce9fa  push eax 
005ce9fb  call dword ptr [ecx + 0x324] 
005cea01  push eax 
005cea02  lea edx, [ebp - 0x1c] 
005cea05  push edx 
005cea06  call edi 
005cea08  mov esi, eax 
005cea0a  mov eax, dword ptr [esi] 
005cea0c  push 0 
005cea0e  push esi 
005cea0f  call dword ptr [eax + 0x9c] 
005cea15  test eax, eax 
005cea17  jge 0x5cea27 
005cea19  push 0x9c 
005cea1e  push 0x40d8e0 
005cea23  push esi 
005cea24  push eax 
005cea25  call ebx 
005cea27  lea ecx, [ebp - 0x1c] 
005cea2a  call dword ptr [0x5ea514] __vbaFreeObj
005cea30  mov eax, dword ptr [0x5e0838] 
005cea35  test eax, eax 
005cea37  jne 0x5cea4e 
005cea39  push 0x5e0838 
005cea3e  push 0x406108 
005cea43  call dword ptr [0x5ea460] __vbaNew2
005cea49  mov eax, dword ptr [0x5e0838] 
005cea4e  mov ecx, dword ptr [eax] 
005cea50  push eax 
005cea51  call dword ptr [ecx + 0x324] 
005cea57  push eax 
005cea58  lea edx, [ebp - 0x1c] 
005cea5b  push edx 
005cea5c  call edi 
005cea5e  mov esi, eax 
005cea60  mov eax, dword ptr [esi] 
005cea62  push 0 
005cea64  push esi 
005cea65  call dword ptr [eax + 0x94] 
005cea6b  test eax, eax 
005cea6d  jge 0x5cf0de 
005cea73  push 0x94 
005cea78  push 0x40d8e0 
005cea7d  push esi 
005cea7e  push eax 
005cea7f  call ebx 
005cea81  lea ecx, [ebp - 0x1c] 
005cea84  call dword ptr [0x5ea514] __vbaFreeObj
005cea8a  mov eax, dword ptr [0x5e0838] 
005cea8f  test eax, eax 
005cea91  jne 0x5cf105 
005cea97  push 0x5e0838 
005cea9c  push 0x406108 
005ceaa1  call dword ptr [0x5ea460] __vbaNew2
005ceaa7  mov eax, dword ptr [0x5e0838] 
005ceaac  mov ecx, dword ptr [eax] 
005ceaae  push eax 
005ceaaf  call dword ptr [ecx + 0x334] 
005ceab5  push eax 
005ceab6  lea edx, [ebp - 0x1c] 
005ceab9  push edx 
005ceaba  call edi 
005ceabc  mov esi, eax 
005ceabe  mov eax, dword ptr [esi] 
005ceac0  push 0 
005ceac2  push esi 
005ceac3  call dword ptr [eax + 0x8c] 
005ceac9  test eax, eax 
005ceacb  jge 0x5cf134 
005cead1  push 0x8c 
005cead6  push 0x40c980 
005ceadb  push esi 
005ceadc  push eax 
005ceadd  call ebx 
005ceadf  lea ecx, [ebp - 0x1c] 
005ceae2  call dword ptr [0x5ea514] __vbaFreeObj
005ceae8  mov eax, dword ptr [0x5e0838] 
005ceaed  test eax, eax 
005ceaef  jne 0x5cf15b 
005ceaf5  push 0x5e0838 
005ceafa  push 0x406108 
005ceaff  call dword ptr [0x5ea460] __vbaNew2
005ceb05  mov eax, dword ptr [0x5e0838] 
005ceb0a  mov ecx, dword ptr [eax] 
005ceb0c  push eax 
005ceb0d  call dword ptr [ecx + 0x338] 
005ceb13  push eax 
005ceb14  lea edx, [ebp - 0x1c] 
005ceb17  push edx 
005ceb18  call edi 
005ceb1a  lea ecx, [ebp - 0x20] 
005ceb1d  push ecx 
005ceb1e  mov esi, eax 
005ceb20  mov eax, dword ptr [esi] 
005ceb22  push 0 
005ceb24  push esi 
005ceb25  call dword ptr [eax + 0x40] 
005ceb28  test eax, eax 
005ceb2a  jge 0x5cf188 
005ceb30  push 0x40 
005ceb32  push 0x40dadc 
005ceb37  push esi 
005ceb38  push eax 
005ceb39  call ebx 
005ceb3b  mov eax, dword ptr [ebp - 0x20] 
005ceb3e  mov edx, dword ptr [eax] 
005ceb40  push -1 
005ceb42  push eax 
005ceb43  mov esi, eax 
005ceb45  call dword ptr [edx + 0x8c] 
005ceb4b  test eax, eax 
005ceb4d  jge 0x5cf1aa 
005ceb53  push 0x8c 
005ceb58  push 0x40c980 
005ceb5d  push esi 
005ceb5e  push eax 
005ceb5f  call ebx 
005ceb61  lea eax, [ebp - 0x20] 
005ceb64  push eax 
005ceb65  lea ecx, [ebp - 0x1c] 
005ceb68  push ecx 
005ceb69  push 2 
005ceb6b  call dword ptr [0x5ea300] __vbaFreeObjList
005ceb71  mov eax, dword ptr [0x5e0838] 
005ceb76  add esp, 0xc 
005ceb79  test eax, eax 
005ceb7b  jne 0x5cf1db 
005ceb81  push 0x5e0838 
005ceb86  push 0x406108 
005ceb8b  call dword ptr [0x5ea460] __vbaNew2
005ceb91  mov eax, dword ptr [0x5e0838] 
005ceb96  mov edx, dword ptr [eax] 
005ceb98  push eax 
005ceb99  call dword ptr [edx + 0x338] 
005ceb9f  push eax 
005ceba0  lea eax, [ebp - 0x1c] 
005ceba3  push eax 
005ceba4  call edi 
005ceba6  lea edx, [ebp - 0x20] 
005ceba9  push edx 
005cebaa  mov esi, eax 
005cebac  mov ecx, dword ptr [esi] 
005cebae  push 1 
005cebb0  push esi 
005cebb1  call dword ptr [ecx + 0x40] 
005cebb4  test eax, eax 
005cebb6  jge 0x5cf208 
005cebbc  push 0x40 
005cebbe  push 0x40dadc 
005cebc3  push esi 
005cebc4  push eax 
005cebc5  call ebx 
005cebc7  mov eax, dword ptr [ebp - 0x20] 
005cebca  mov ecx, dword ptr [eax] 
005cebcc  push -1 
005cebce  push eax 
005cebcf  mov esi, eax 
005cebd1  call dword ptr [ecx + 0x8c] 
005cebd7  test eax, eax 
005cebd9  jge 0x5cf22a 
005cebdf  push 0x8c 
005cebe4  push 0x40c980 
005cebe9  push esi 
005cebea  push eax 
005cebeb  call ebx 
005cebed  lea edx, [ebp - 0x20] 
005cebf0  push edx 
005cebf1  lea eax, [ebp - 0x1c] 
005cebf4  push eax 
005cebf5  push 2 
005cebf7  call dword ptr [0x5ea300] __vbaFreeObjList
005cebfd  mov eax, dword ptr [0x5e0838] 
005cec02  add esp, 0xc 
005cec05  test eax, eax 
005cec07  jne 0x5cf256 
005cec0d  push 0x5e0838 
005cec12  push 0x406108 
005cec17  call dword ptr [0x5ea460] __vbaNew2
005cec1d  mov esi, dword ptr [0x5e0838] 
005cec23  mov ecx, dword ptr [esi] 
005cec25  push -1 
005cec27  push esi 
005cec28  call dword ptr [ecx + 0x1bc] 
005cec2e  test eax, eax 
005cec30  jge 0x5cf279 
005cec36  push 0x1bc 
005cec3b  push 0x411050 
005cec40  push esi 
005cec41  push eax 
005cec42  call ebx 
005cec44  mov eax, dword ptr [0x5e0838] 
005cec49  test eax, eax 
005cec4b  jne 0x5cfef3 
005cec51  jmp 0x5cfee3 
005cec56  mov eax, dword ptr [0x5e0838] 
005cec5b  test eax, eax 
005cec5d  jne 0x5cec6f 
005cec5f  push 0x5e0838 
005cec64  push 0x406108 
005cec69  call dword ptr [0x5ea460] __vbaNew2
005cec6f  mov esi, dword ptr [0x5e0838] 
005cec75  mov eax, dword ptr [esi] 
005cec77  push 0x41145c 
005cec7c  push esi 
005cec7d  call dword ptr [eax + 0x6fc] 
005cec83  test eax, eax 
005cec85  jge 0x5cec9d 
005cec87  mov ebx, dword ptr [0x5ea324] 
005cec8d  push 0x6fc 
005cec92  push 0x411080 
005cec97  push esi 
005cec98  push eax 
005cec99  call ebx 
005cec9b  jmp 0x5ceca3 
005cec9d  mov ebx, dword ptr [0x5ea324] 
005ceca3  mov eax, dword ptr [0x5e0838] 
005ceca8  test eax, eax 
005cecaa  jne 0x5cecc1 
005cecac  push 0x5e0838 
005cecb1  push 0x406108 
005cecb6  call dword ptr [0x5ea460] __vbaNew2
005cecbc  mov eax, dword ptr [0x5e0838] 
005cecc1  mov ecx, dword ptr [eax] 
005cecc3  push eax 
005cecc4  call dword ptr [ecx + 0x31c] 
005cecca  push eax 
005ceccb  lea edx, [ebp - 0x1c] 
005cecce  push edx 
005ceccf  call edi 
005cecd1  mov esi, eax 
005cecd3  mov eax, dword ptr [esi] 
005cecd5  push 0 
005cecd7  push esi 
005cecd8  call dword ptr [eax + 0x5c] 
005cecdb  test eax, eax 
005cecdd  jge 0x5cecea 
005cecdf  push 0x5c 
005cece1  push 0x40e0fc 
005cece6  push esi 
005cece7  push eax 
005cece8  call ebx 
005cecea  lea ecx, [ebp - 0x1c] 
005ceced  call dword ptr [0x5ea514] __vbaFreeObj
005cecf3  mov eax, dword ptr [0x5e0838] 
005cecf8  test eax, eax 
005cecfa  jne 0x5ced11 
005cecfc  push 0x5e0838 
005ced01  push 0x406108 
005ced06  call dword ptr [0x5ea460] __vbaNew2
005ced0c  mov eax, dword ptr [0x5e0838] 
005ced11  mov ecx, dword ptr [eax] 
005ced13  push eax 
005ced14  call dword ptr [ecx + 0x32c] 
005ced1a  push eax 
005ced1b  lea edx, [ebp - 0x1c] 
005ced1e  push edx 
005ced1f  call edi 
005ced21  mov esi, eax 
005ced23  mov eax, dword ptr [esi] 
005ced25  push -1 
005ced27  push esi 
005ced28  call dword ptr [eax + 0x5c] 
005ced2b  test eax, eax 
005ced2d  jge 0x5ced3a 
005ced2f  push 0x5c 
005ced31  push 0x40e0fc 
005ced36  push esi 
005ced37  push eax 
005ced38  call ebx 
005ced3a  lea ecx, [ebp - 0x1c] 
005ced3d  call dword ptr [0x5ea514] __vbaFreeObj
005ced43  mov eax, dword ptr [0x5e0838] 
005ced48  test eax, eax 
005ced4a  jne 0x5ced61 
005ced4c  push 0x5e0838 
005ced51  push 0x406108 
005ced56  call dword ptr [0x5ea460] __vbaNew2
005ced5c  mov eax, dword ptr [0x5e0838] 
005ced61  mov ecx, dword ptr [eax] 
005ced63  push eax 
005ced64  call dword ptr [ecx + 0x308] 
005ced6a  push eax 
005ced6b  lea edx, [ebp - 0x1c] 
005ced6e  push edx 
005ced6f  call edi 
005ced71  mov esi, eax 
005ced73  mov eax, dword ptr [esi] 
005ced75  push 0 
005ced77  push esi 
005ced78  call dword ptr [eax + 0x5c] 
005ced7b  test eax, eax 
005ced7d  jge 0x5ced8a 
005ced7f  push 0x5c 
005ced81  push 0x40e0fc 
005ced86  push esi 
005ced87  push eax 
005ced88  call ebx 
005ced8a  lea ecx, [ebp - 0x1c] 
005ced8d  call dword ptr [0x5ea514] __vbaFreeObj
005ced93  mov eax, dword ptr [0x5e0838] 
005ced98  test eax, eax 
005ced9a  jne 0x5cedb1 
005ced9c  push 0x5e0838 
005ceda1  push 0x406108 
005ceda6  call dword ptr [0x5ea460] __vbaNew2
005cedac  mov eax, dword ptr [0x5e0838] 
005cedb1  mov ecx, dword ptr [eax] 
005cedb3  push eax 
005cedb4  call dword ptr [ecx + 0x31c] 
005cedba  push eax 
005cedbb  lea edx, [ebp - 0x1c] 
005cedbe  push edx 
005cedbf  call edi 
005cedc1  mov esi, eax 
005cedc3  mov eax, dword ptr [esi] 
005cedc5  push -1 
005cedc7  push esi 
005cedc8  call dword ptr [eax + 0x5c] 
005cedcb  test eax, eax 
005cedcd  jge 0x5cedda 
005cedcf  push 0x5c 
005cedd1  push 0x40e0fc 
005cedd6  push esi 
005cedd7  push eax 
005cedd8  call ebx 
005cedda  lea ecx, [ebp - 0x1c] 
005ceddd  call dword ptr [0x5ea514] __vbaFreeObj
005cede3  mov eax, dword ptr [0x5e0838] 
005cede8  test eax, eax 
005cedea  jne 0x5cee01 
005cedec  push 0x5e0838 
005cedf1  push 0x406108 
005cedf6  call dword ptr [0x5ea460] __vbaNew2
005cedfc  mov eax, dword ptr [0x5e0838] 
005cee01  mov ecx, dword ptr [eax] 
005cee03  push eax 
005cee04  call dword ptr [ecx + 0x340] 
005cee0a  push eax 
005cee0b  lea edx, [ebp - 0x1c] 
005cee0e  push edx 
005cee0f  call edi 
005cee11  lea ecx, [ebp - 0x20] 
005cee14  push ecx 
005cee15  mov esi, eax 
005cee17  mov eax, dword ptr [esi] 
005cee19  push 0 
005cee1b  push esi 
005cee1c  call dword ptr [eax + 0x40] 
005cee1f  test eax, eax 
005cee21  jge 0x5cee2e 
005cee23  push 0x40 
005cee25  push 0x40dadc 
005cee2a  push esi 
005cee2b  push eax 
005cee2c  call ebx 
005cee2e  mov eax, dword ptr [ebp - 0x20] 
005cee31  mov edx, dword ptr [eax] 
005cee33  push -1 
005cee35  push eax 
005cee36  mov esi, eax 
005cee38  call dword ptr [edx + 0x8c] 
005cee3e  test eax, eax 
005cee40  jge 0x5cee50 
005cee42  push 0x8c 
005cee47  push 0x40c980 
005cee4c  push esi 
005cee4d  push eax 
005cee4e  call ebx 
005cee50  lea eax, [ebp - 0x20] 
005cee53  push eax 
005cee54  lea ecx, [ebp - 0x1c] 
005cee57  push ecx 
005cee58  push 2 
005cee5a  call dword ptr [0x5ea300] __vbaFreeObjList
005cee60  mov eax, dword ptr [0x5e0838] 
005cee65  add esp, 0xc 
005cee68  test eax, eax 
005cee6a  jne 0x5cee81 
005cee6c  push 0x5e0838 
005cee71  push 0x406108 
005cee76  call dword ptr [0x5ea460] __vbaNew2
005cee7c  mov eax, dword ptr [0x5e0838] 
005cee81  mov edx, dword ptr [eax] 
005cee83  push eax 
005cee84  call dword ptr [edx + 0x340] 
005cee8a  push eax 
005cee8b  lea eax, [ebp - 0x1c] 
005cee8e  push eax 
005cee8f  call edi 
005cee91  lea edx, [ebp - 0x20] 
005cee94  push edx 
005cee95  mov esi, eax 
005cee97  mov ecx, dword ptr [esi] 
005cee99  push 1 
005cee9b  push esi 
005cee9c  call dword ptr [ecx + 0x40] 
005cee9f  test eax, eax 
005ceea1  jge 0x5ceeae 
005ceea3  push 0x40 
005ceea5  push 0x40dadc 
005ceeaa  push esi 
005ceeab  push eax 
005ceeac  call ebx 
005ceeae  mov eax, dword ptr [ebp - 0x20] 
005ceeb1  mov ecx, dword ptr [eax] 
005ceeb3  push -1 
005ceeb5  push eax 
005ceeb6  mov esi, eax 
005ceeb8  call dword ptr [ecx + 0x8c] 
005ceebe  test eax, eax 
005ceec0  jge 0x5ceed0 
005ceec2  push 0x8c 
005ceec7  push 0x40c980 
005ceecc  push esi 
005ceecd  push eax 
005ceece  call ebx 
005ceed0  lea edx, [ebp - 0x20] 
005ceed3  push edx 
005ceed4  lea eax, [ebp - 0x1c] 
005ceed7  push eax 
005ceed8  push 2 
005ceeda  call dword ptr [0x5ea300] __vbaFreeObjList
005ceee0  mov eax, dword ptr [0x5e0838] 
005ceee5  add esp, 0xc 
005ceee8  test eax, eax 
005ceeea  jne 0x5cef01 
005ceeec  push 0x5e0838 
005ceef1  push 0x406108 
005ceef6  call dword ptr [0x5ea460] __vbaNew2
005ceefc  mov eax, dword ptr [0x5e0838] 
005cef01  mov ecx, dword ptr [eax] 
005cef03  push eax 
005cef04  call dword ptr [ecx + 0x318] 
005cef0a  push eax 
005cef0b  lea edx, [ebp - 0x1c] 
005cef0e  push edx 
005cef0f  call edi 
005cef11  mov esi, eax 
005cef13  mov eax, dword ptr [esi] 
005cef15  push 0 
005cef17  push esi 
005cef18  call dword ptr [eax + 0x9c] 
005cef1e  test eax, eax 
005cef20  jge 0x5cef30 
005cef22  push 0x9c 
005cef27  push 0x40d8e0 
005cef2c  push esi 
005cef2d  push eax 
005cef2e  call ebx 
005cef30  lea ecx, [ebp - 0x1c] 
005cef33  call dword ptr [0x5ea514] __vbaFreeObj
005cef39  mov eax, dword ptr [0x5e0838] 
005cef3e  test eax, eax 
005cef40  jne 0x5cef57 
005cef42  push 0x5e0838 
005cef47  push 0x406108 
005cef4c  call dword ptr [0x5ea460] __vbaNew2
005cef52  mov eax, dword ptr [0x5e0838] 
005cef57  mov ecx, dword ptr [eax] 
005cef59  push eax 
005cef5a  call dword ptr [ecx + 0x318] 
005cef60  push eax 
005cef61  lea edx, [ebp - 0x1c] 
005cef64  push edx 
005cef65  call edi 
005cef67  mov esi, eax 
005cef69  mov eax, dword ptr [esi] 
005cef6b  push 0 
005cef6d  push esi 
005cef6e  call dword ptr [eax + 0x94] 
005cef74  test eax, eax 
005cef76  jge 0x5cef86 
005cef78  push 0x94 
005cef7d  push 0x40d8e0 
005cef82  push esi 
005cef83  push eax 
005cef84  call ebx 
005cef86  lea ecx, [ebp - 0x1c] 
005cef89  call dword ptr [0x5ea514] __vbaFreeObj
005cef8f  mov eax, dword ptr [0x5e0838] 
005cef94  test eax, eax 
005cef96  jne 0x5cefad 
005cef98  push 0x5e0838 
005cef9d  push 0x406108 
005cefa2  call dword ptr [0x5ea460] __vbaNew2
005cefa8  mov eax, dword ptr [0x5e0838] 
005cefad  mov ecx, dword ptr [eax] 
005cefaf  push eax 
005cefb0  call dword ptr [ecx + 0x304] 
005cefb6  push eax 
005cefb7  lea edx, [ebp - 0x1c] 
005cefba  push edx 
005cefbb  call edi 
005cefbd  mov esi, eax 
005cefbf  mov eax, dword ptr [esi] 
005cefc1  push 0 
005cefc3  push esi 
005cefc4  call dword ptr [eax + 0x9c] 
005cefca  test eax, eax 
005cefcc  jge 0x5cefdc 
005cefce  push 0x9c 
005cefd3  push 0x40d8e0 
005cefd8  push esi 
005cefd9  push eax 
005cefda  call ebx 
005cefdc  lea ecx, [ebp - 0x1c] 
005cefdf  call dword ptr [0x5ea514] __vbaFreeObj
005cefe5  mov eax, dword ptr [0x5e0838] 
005cefea  test eax, eax 
005cefec  jne 0x5cf003 
005cefee  push 0x5e0838 
005ceff3  push 0x406108 
005ceff8  call dword ptr [0x5ea460] __vbaNew2
005ceffe  mov eax, dword ptr [0x5e0838] 
005cf003  mov ecx, dword ptr [eax] 
005cf005  push eax 
005cf006  call dword ptr [ecx + 0x304] 
005cf00c  push eax 
005cf00d  lea edx, [ebp - 0x1c] 
005cf010  push edx 
005cf011  call edi 
005cf013  mov esi, eax 
005cf015  mov eax, dword ptr [esi] 
005cf017  push 0 
005cf019  push esi 
005cf01a  call dword ptr [eax + 0x94] 
005cf020  test eax, eax 
005cf022  jge 0x5cf032 
005cf024  push 0x94 
005cf029  push 0x40d8e0 
005cf02e  push esi 
005cf02f  push eax 
005cf030  call ebx 
005cf032  lea ecx, [ebp - 0x1c] 
005cf035  call dword ptr [0x5ea514] __vbaFreeObj
005cf03b  mov eax, dword ptr [0x5e0838] 
005cf040  test eax, eax 
005cf042  jne 0x5cf059 
005cf044  push 0x5e0838 
005cf049  push 0x406108 
005cf04e  call dword ptr [0x5ea460] __vbaNew2
005cf054  mov eax, dword ptr [0x5e0838] 
005cf059  mov ecx, dword ptr [eax] 
005cf05b  push eax 
005cf05c  call dword ptr [ecx + 0x324] 
005cf062  push eax 
005cf063  lea edx, [ebp - 0x1c] 
005cf066  push edx 
005cf067  call edi 
005cf069  mov esi, eax 
005cf06b  mov eax, dword ptr [esi] 
005cf06d  push -1 
005cf06f  push esi 
005cf070  call dword ptr [eax + 0x9c] 
005cf076  test eax, eax 
005cf078  jge 0x5cf088 
005cf07a  push 0x9c 
005cf07f  push 0x40d8e0 
005cf084  push esi 
005cf085  push eax 
005cf086  call ebx 
005cf088  lea ecx, [ebp - 0x1c] 
005cf08b  call dword ptr [0x5ea514] __vbaFreeObj
005cf091  mov eax, dword ptr [0x5e0838] 
005cf096  test eax, eax 
005cf098  jne 0x5cf0af 
005cf09a  push 0x5e0838 
005cf09f  push 0x406108 
005cf0a4  call dword ptr [0x5ea460] __vbaNew2
005cf0aa  mov eax, dword ptr [0x5e0838] 
005cf0af  mov ecx, dword ptr [eax] 
005cf0b1  push eax 
005cf0b2  call dword ptr [ecx + 0x324] 
005cf0b8  push eax 
005cf0b9  lea edx, [ebp - 0x1c] 
005cf0bc  push edx 
005cf0bd  call edi 
005cf0bf  mov esi, eax 
005cf0c1  mov eax, dword ptr [esi] 
005cf0c3  push -1 
005cf0c5  push esi 
005cf0c6  call dword ptr [eax + 0x94] 
005cf0cc  test eax, eax 
005cf0ce  jge 0x5cf0de 
005cf0d0  push 0x94 
005cf0d5  push 0x40d8e0 
005cf0da  push esi 
005cf0db  push eax 
005cf0dc  call ebx 
005cf0de  lea ecx, [ebp - 0x1c] 
005cf0e1  call dword ptr [0x5ea514] __vbaFreeObj
005cf0e7  mov eax, dword ptr [0x5e0838] 
005cf0ec  test eax, eax 
005cf0ee  jne 0x5cf105 
005cf0f0  push 0x5e0838 
005cf0f5  push 0x406108 
005cf0fa  call dword ptr [0x5ea460] __vbaNew2
005cf100  mov eax, dword ptr [0x5e0838] 
005cf105  mov ecx, dword ptr [eax] 
005cf107  push eax 
005cf108  call dword ptr [ecx + 0x334] 
005cf10e  push eax 
005cf10f  lea edx, [ebp - 0x1c] 
005cf112  push edx 
005cf113  call edi 
005cf115  mov esi, eax 
005cf117  mov eax, dword ptr [esi] 
005cf119  push 0 
005cf11b  push esi 
005cf11c  call dword ptr [eax + 0x8c] 
005cf122  test eax, eax 
005cf124  jge 0x5cf134 
005cf126  push 0x8c 
005cf12b  push 0x40c980 
005cf130  push esi 
005cf131  push eax 
005cf132  call ebx 
005cf134  lea ecx, [ebp - 0x1c] 
005cf137  call dword ptr [0x5ea514] __vbaFreeObj
005cf13d  mov eax, dword ptr [0x5e0838] 
005cf142  test eax, eax 
005cf144  jne 0x5cf15b 
005cf146  push 0x5e0838 
005cf14b  push 0x406108 
005cf150  call dword ptr [0x5ea460] __vbaNew2
005cf156  mov eax, dword ptr [0x5e0838] 
005cf15b  mov ecx, dword ptr [eax] 
005cf15d  push eax 
005cf15e  call dword ptr [ecx + 0x338] 
005cf164  push eax 
005cf165  lea edx, [ebp - 0x1c] 
005cf168  push edx 
005cf169  call edi 
005cf16b  lea ecx, [ebp - 0x20] 
005cf16e  push ecx 
005cf16f  mov esi, eax 
005cf171  mov eax, dword ptr [esi] 
005cf173  push 0 
005cf175  push esi 
005cf176  call dword ptr [eax + 0x40] 
005cf179  test eax, eax 
005cf17b  jge 0x5cf188 
005cf17d  push 0x40 
005cf17f  push 0x40dadc 
005cf184  push esi 
005cf185  push eax 
005cf186  call ebx 
005cf188  mov eax, dword ptr [ebp - 0x20] 
005cf18b  mov edx, dword ptr [eax] 
005cf18d  push -1 
005cf18f  push eax 
005cf190  mov esi, eax 
005cf192  call dword ptr [edx + 0x8c] 
005cf198  test eax, eax 
005cf19a  jge 0x5cf1aa 
005cf19c  push 0x8c 
005cf1a1  push 0x40c980 
005cf1a6  push esi 
005cf1a7  push eax 
005cf1a8  call ebx 
005cf1aa  lea eax, [ebp - 0x20] 
005cf1ad  push eax 
005cf1ae  lea ecx, [ebp - 0x1c] 
005cf1b1  push ecx 
005cf1b2  push 2 
005cf1b4  call dword ptr [0x5ea300] __vbaFreeObjList
005cf1ba  mov eax, dword ptr [0x5e0838] 
005cf1bf  add esp, 0xc 
005cf1c2  test eax, eax 
005cf1c4  jne 0x5cf1db 
005cf1c6  push 0x5e0838 
005cf1cb  push 0x406108 
005cf1d0  call dword ptr [0x5ea460] __vbaNew2
005cf1d6  mov eax, dword ptr [0x5e0838] 
005cf1db  mov edx, dword ptr [eax] 
005cf1dd  push eax 
005cf1de  call dword ptr [edx + 0x338] 
005cf1e4  push eax 
005cf1e5  lea eax, [ebp - 0x1c] 
005cf1e8  push eax 
005cf1e9  call edi 
005cf1eb  lea edx, [ebp - 0x20] 
005cf1ee  push edx 
005cf1ef  mov esi, eax 
005cf1f1  mov ecx, dword ptr [esi] 
005cf1f3  push 1 
005cf1f5  push esi 
005cf1f6  call dword ptr [ecx + 0x40] 
005cf1f9  test eax, eax 
005cf1fb  jge 0x5cf208 
005cf1fd  push 0x40 
005cf1ff  push 0x40dadc 
005cf204  push esi 
005cf205  push eax 
005cf206  call ebx 
005cf208  mov eax, dword ptr [ebp - 0x20] 
005cf20b  mov ecx, dword ptr [eax] 
005cf20d  push -1 
005cf20f  push eax 
005cf210  mov esi, eax 
005cf212  call dword ptr [ecx + 0x8c] 
005cf218  test eax, eax 
005cf21a  jge 0x5cf22a 
005cf21c  push 0x8c 
005cf221  push 0x40c980 
005cf226  push esi 
005cf227  push eax 
005cf228  call ebx 
005cf22a  lea edx, [ebp - 0x20] 
005cf22d  push edx 
005cf22e  lea eax, [ebp - 0x1c] 
005cf231  push eax 
005cf232  push 2 
005cf234  call dword ptr [0x5ea300] __vbaFreeObjList
005cf23a  mov eax, dword ptr [0x5e0838] 
005cf23f  add esp, 0xc 
005cf242  test eax, eax 
005cf244  jne 0x5cf256 
005cf246  push 0x5e0838 
005cf24b  push 0x406108 
005cf250  call dword ptr [0x5ea460] __vbaNew2
005cf256  mov esi, dword ptr [0x5e0838] 
005cf25c  mov ecx, dword ptr [esi] 
005cf25e  push -1 
005cf260  push esi 
005cf261  call dword ptr [ecx + 0x1bc] 
005cf267  test eax, eax 
005cf269  jge 0x5cf279 
005cf26b  push 0x1bc 
005cf270  push 0x411050 
005cf275  push esi 
005cf276  push eax 
005cf277  call ebx 
005cf279  mov eax, dword ptr [0x5e0838] 
005cf27e  test eax, eax 
005cf280  jne 0x5cfef3 
005cf286  jmp 0x5cfee3 
005cf28b  mov eax, dword ptr [0x5e0838] 
005cf290  test eax, eax 
005cf292  jne 0x5cf2a4 
005cf294  push 0x5e0838 
005cf299  push 0x406108 
005cf29e  call dword ptr [0x5ea460] __vbaNew2
005cf2a4  mov esi, dword ptr [0x5e0838] 
005cf2aa  mov eax, dword ptr [esi] 
005cf2ac  push 0x411438 
005cf2b1  push esi 
005cf2b2  call dword ptr [eax + 0x6fc] 
005cf2b8  test eax, eax 
005cf2ba  jge 0x5cf2d2 
005cf2bc  mov ebx, dword ptr [0x5ea324] 
005cf2c2  push 0x6fc 
005cf2c7  push 0x411080 
005cf2cc  push esi 
005cf2cd  push eax 
005cf2ce  call ebx 
005cf2d0  jmp 0x5cf2d8 
005cf2d2  mov ebx, dword ptr [0x5ea324] 
005cf2d8  mov eax, dword ptr [0x5e0838] 
005cf2dd  test eax, eax 
005cf2df  jne 0x5cf2f6 
005cf2e1  push 0x5e0838 
005cf2e6  push 0x406108 
005cf2eb  call dword ptr [0x5ea460] __vbaNew2
005cf2f1  mov eax, dword ptr [0x5e0838] 
005cf2f6  mov ecx, dword ptr [eax] 
005cf2f8  push eax 
005cf2f9  call dword ptr [ecx + 0x31c] 
005cf2ff  push eax 
005cf300  lea edx, [ebp - 0x1c] 
005cf303  push edx 
005cf304  call edi 
005cf306  mov esi, eax 
005cf308  mov eax, dword ptr [esi] 
005cf30a  push -1 
005cf30c  push esi 
005cf30d  call dword ptr [eax + 0x5c] 
005cf310  test eax, eax 
005cf312  jge 0x5cf31f 
005cf314  push 0x5c 
005cf316  push 0x40e0fc 
005cf31b  push esi 
005cf31c  push eax 
005cf31d  call ebx 
005cf31f  lea ecx, [ebp - 0x1c] 
005cf322  call dword ptr [0x5ea514] __vbaFreeObj
005cf328  mov eax, dword ptr [0x5e0838] 
005cf32d  test eax, eax 
005cf32f  jne 0x5cf346 
005cf331  push 0x5e0838 
005cf336  push 0x406108 
005cf33b  call dword ptr [0x5ea460] __vbaNew2
005cf341  mov eax, dword ptr [0x5e0838] 
005cf346  mov ecx, dword ptr [eax] 
005cf348  push eax 
005cf349  call dword ptr [ecx + 0x31c] 
005cf34f  push eax 
005cf350  lea edx, [ebp - 0x1c] 
005cf353  push edx 
005cf354  call edi 
005cf356  mov esi, eax 
005cf358  mov eax, dword ptr [esi] 
005cf35a  push 0 
005cf35c  push esi 
005cf35d  call dword ptr [eax + 0x5c] 
005cf360  test eax, eax 
005cf362  jge 0x5cf36f 
005cf364  push 0x5c 
005cf366  push 0x40e0fc 
005cf36b  push esi 
005cf36c  push eax 
005cf36d  call ebx 
005cf36f  lea ecx, [ebp - 0x1c] 
005cf372  call dword ptr [0x5ea514] __vbaFreeObj
005cf378  mov eax, dword ptr [0x5e0838] 
005cf37d  test eax, eax 
005cf37f  jne 0x5cf396 
005cf381  push 0x5e0838 
005cf386  push 0x406108 
005cf38b  call dword ptr [0x5ea460] __vbaNew2
005cf391  mov eax, dword ptr [0x5e0838] 
005cf396  mov ecx, dword ptr [eax] 
005cf398  push eax 
005cf399  call dword ptr [ecx + 0x32c] 
005cf39f  push eax 
005cf3a0  lea edx, [ebp - 0x1c] 
005cf3a3  push edx 
005cf3a4  call edi 
005cf3a6  mov esi, eax 
005cf3a8  mov eax, dword ptr [esi] 
005cf3aa  push 0 
005cf3ac  push esi 
005cf3ad  call dword ptr [eax + 0x5c] 
005cf3b0  test eax, eax 
005cf3b2  jge 0x5cf3bf 
005cf3b4  push 0x5c 
005cf3b6  push 0x40e0fc 
005cf3bb  push esi 
005cf3bc  push eax 
005cf3bd  call ebx 
005cf3bf  lea ecx, [ebp - 0x1c] 
005cf3c2  call dword ptr [0x5ea514] __vbaFreeObj
005cf3c8  mov eax, dword ptr [0x5e0838] 
005cf3cd  test eax, eax 
005cf3cf  jne 0x5cf3e6 
005cf3d1  push 0x5e0838 
005cf3d6  push 0x406108 
005cf3db  call dword ptr [0x5ea460] __vbaNew2
005cf3e1  mov eax, dword ptr [0x5e0838] 
005cf3e6  mov ecx, dword ptr [eax] 
005cf3e8  push eax 
005cf3e9  call dword ptr [ecx + 0x308] 
005cf3ef  push eax 
005cf3f0  lea edx, [ebp - 0x1c] 
005cf3f3  push edx 
005cf3f4  call edi 
005cf3f6  mov esi, eax 
005cf3f8  mov eax, dword ptr [esi] 
005cf3fa  push -1 
005cf3fc  push esi 
005cf3fd  call dword ptr [eax + 0x5c] 
005cf400  test eax, eax 
005cf402  jge 0x5cf40f 
005cf404  push 0x5c 
005cf406  push 0x40e0fc 
005cf40b  push esi 
005cf40c  push eax 
005cf40d  call ebx 
005cf40f  lea ecx, [ebp - 0x1c] 
005cf412  call dword ptr [0x5ea514] __vbaFreeObj
005cf418  mov eax, dword ptr [0x5e0838] 
005cf41d  test eax, eax 
005cf41f  jne 0x5cf436 
005cf421  push 0x5e0838 
005cf426  push 0x406108 
005cf42b  call dword ptr [0x5ea460] __vbaNew2
005cf431  mov eax, dword ptr [0x5e0838] 
005cf436  mov ecx, dword ptr [eax] 
005cf438  push eax 
005cf439  call dword ptr [ecx + 0x340] 
005cf43f  push eax 
005cf440  lea edx, [ebp - 0x1c] 
005cf443  push edx 
005cf444  call edi 
005cf446  lea ecx, [ebp - 0x20] 
005cf449  push ecx 
005cf44a  mov esi, eax 
005cf44c  mov eax, dword ptr [esi] 
005cf44e  push 0 
005cf450  push esi 
005cf451  call dword ptr [eax + 0x40] 
005cf454  test eax, eax 
005cf456  jge 0x5cf463 
005cf458  push 0x40 
005cf45a  push 0x40dadc 
005cf45f  push esi 
005cf460  push eax 
005cf461  call ebx 
005cf463  mov eax, dword ptr [ebp - 0x20] 
005cf466  mov edx, dword ptr [eax] 
005cf468  push -1 
005cf46a  push eax 
005cf46b  mov esi, eax 
005cf46d  call dword ptr [edx + 0x8c] 
005cf473  test eax, eax 
005cf475  jge 0x5cf485 
005cf477  push 0x8c 
005cf47c  push 0x40c980 
005cf481  push esi 
005cf482  push eax 
005cf483  call ebx 
005cf485  lea eax, [ebp - 0x20] 
005cf488  push eax 
005cf489  lea ecx, [ebp - 0x1c] 
005cf48c  push ecx 
005cf48d  push 2 
005cf48f  call dword ptr [0x5ea300] __vbaFreeObjList
005cf495  mov eax, dword ptr [0x5e0838] 
005cf49a  add esp, 0xc 
005cf49d  test eax, eax 
005cf49f  jne 0x5cf4b6 
005cf4a1  push 0x5e0838 
005cf4a6  push 0x406108 
005cf4ab  call dword ptr [0x5ea460] __vbaNew2
005cf4b1  mov eax, dword ptr [0x5e0838] 
005cf4b6  mov edx, dword ptr [eax] 
005cf4b8  push eax 
005cf4b9  call dword ptr [edx + 0x340] 
005cf4bf  push eax 
005cf4c0  lea eax, [ebp - 0x1c] 
005cf4c3  push eax 
005cf4c4  call edi 
005cf4c6  lea edx, [ebp - 0x20] 
005cf4c9  push edx 
005cf4ca  mov esi, eax 
005cf4cc  mov ecx, dword ptr [esi] 
005cf4ce  push 1 
005cf4d0  push esi 
005cf4d1  call dword ptr [ecx + 0x40] 
005cf4d4  test eax, eax 
005cf4d6  jge 0x5cf4e3 
005cf4d8  push 0x40 
005cf4da  push 0x40dadc 
005cf4df  push esi 
005cf4e0  push eax 
005cf4e1  call ebx 
005cf4e3  mov eax, dword ptr [ebp - 0x20] 
005cf4e6  mov ecx, dword ptr [eax] 
005cf4e8  push -1 
005cf4ea  push eax 
005cf4eb  mov esi, eax 
005cf4ed  call dword ptr [ecx + 0x8c] 
005cf4f3  test eax, eax 
005cf4f5  jge 0x5cf505 
005cf4f7  push 0x8c 
005cf4fc  push 0x40c980 
005cf501  push esi 
005cf502  push eax 
005cf503  call ebx 
005cf505  lea edx, [ebp - 0x20] 
005cf508  push edx 
005cf509  lea eax, [ebp - 0x1c] 
005cf50c  push eax 
005cf50d  push 2 
005cf50f  call dword ptr [0x5ea300] __vbaFreeObjList
005cf515  mov eax, dword ptr [0x5e0838] 
005cf51a  add esp, 0xc 
005cf51d  test eax, eax 
005cf51f  jne 0x5cf536 
005cf521  push 0x5e0838 
005cf526  push 0x406108 
005cf52b  call dword ptr [0x5ea460] __vbaNew2
005cf531  mov eax, dword ptr [0x5e0838] 
005cf536  mov ecx, dword ptr [eax] 
005cf538  push eax 
005cf539  call dword ptr [ecx + 0x318] 
005cf53f  push eax 
005cf540  lea edx, [ebp - 0x1c] 
005cf543  push edx 
005cf544  call edi 
005cf546  mov esi, eax 
005cf548  mov eax, dword ptr [esi] 
005cf54a  push 0 
005cf54c  push esi 
005cf54d  call dword ptr [eax + 0x9c] 
005cf553  test eax, eax 
005cf555  jge 0x5cf565 
005cf557  push 0x9c 
005cf55c  push 0x40d8e0 
005cf561  push esi 
005cf562  push eax 
005cf563  call ebx 
005cf565  lea ecx, [ebp - 0x1c] 
005cf568  call dword ptr [0x5ea514] __vbaFreeObj
005cf56e  mov eax, dword ptr [0x5e0838] 
005cf573  test eax, eax 
005cf575  jne 0x5cf58c 
005cf577  push 0x5e0838 
005cf57c  push 0x406108 
005cf581  call dword ptr [0x5ea460] __vbaNew2
005cf587  mov eax, dword ptr [0x5e0838] 
005cf58c  mov ecx, dword ptr [eax] 
005cf58e  push eax 
005cf58f  call dword ptr [ecx + 0x318] 
005cf595  push eax 
005cf596  lea edx, [ebp - 0x1c] 
005cf599  push edx 
005cf59a  call edi 
005cf59c  mov esi, eax 
005cf59e  mov eax, dword ptr [esi] 
005cf5a0  push 0 
005cf5a2  push esi 
005cf5a3  call dword ptr [eax + 0x94] 
005cf5a9  test eax, eax 
005cf5ab  jge 0x5cf5bb 
005cf5ad  push 0x94 
005cf5b2  push 0x40d8e0 
005cf5b7  push esi 
005cf5b8  push eax 
005cf5b9  call ebx 
005cf5bb  lea ecx, [ebp - 0x1c] 
005cf5be  call dword ptr [0x5ea514] __vbaFreeObj
005cf5c4  mov eax, dword ptr [0x5e0838] 
005cf5c9  test eax, eax 
005cf5cb  jne 0x5cf5e2 
005cf5cd  push 0x5e0838 
005cf5d2  push 0x406108 
005cf5d7  call dword ptr [0x5ea460] __vbaNew2
005cf5dd  mov eax, dword ptr [0x5e0838] 
005cf5e2  mov ecx, dword ptr [eax] 
005cf5e4  push eax 
005cf5e5  call dword ptr [ecx + 0x304] 
005cf5eb  push eax 
005cf5ec  lea edx, [ebp - 0x1c] 
005cf5ef  push edx 
005cf5f0  call edi 
005cf5f2  mov esi, eax 
005cf5f4  mov eax, dword ptr [esi] 
005cf5f6  push -1 
005cf5f8  push esi 
005cf5f9  call dword ptr [eax + 0x9c] 
005cf5ff  test eax, eax 
005cf601  jge 0x5cf611 
005cf603  push 0x9c 
005cf608  push 0x40d8e0 
005cf60d  push esi 
005cf60e  push eax 
005cf60f  call ebx 
005cf611  lea ecx, [ebp - 0x1c] 
005cf614  call dword ptr [0x5ea514] __vbaFreeObj
005cf61a  mov eax, dword ptr [0x5e0838] 
005cf61f  test eax, eax 
005cf621  jne 0x5cf638 
005cf623  push 0x5e0838 
005cf628  push 0x406108 
005cf62d  call dword ptr [0x5ea460] __vbaNew2
005cf633  mov eax, dword ptr [0x5e0838] 
005cf638  mov ecx, dword ptr [eax] 
005cf63a  push eax 
005cf63b  call dword ptr [ecx + 0x304] 
005cf641  push eax 
005cf642  lea edx, [ebp - 0x1c] 
005cf645  push edx 
005cf646  call edi 
005cf648  mov esi, eax 
005cf64a  mov eax, dword ptr [esi] 
005cf64c  push -1 
005cf64e  push esi 
005cf64f  call dword ptr [eax + 0x94] 
005cf655  test eax, eax 
005cf657  jge 0x5cf667 
005cf659  push 0x94 
005cf65e  push 0x40d8e0 
005cf663  push esi 
005cf664  push eax 
005cf665  call ebx 
005cf667  lea ecx, [ebp - 0x1c] 
005cf66a  call dword ptr [0x5ea514] __vbaFreeObj
005cf670  mov eax, dword ptr [0x5e0838] 
005cf675  test eax, eax 
005cf677  jne 0x5cf68e 
005cf679  push 0x5e0838 
005cf67e  push 0x406108 
005cf683  call dword ptr [0x5ea460] __vbaNew2
005cf689  mov eax, dword ptr [0x5e0838] 
005cf68e  mov ecx, dword ptr [eax] 
005cf690  push eax 
005cf691  call dword ptr [ecx + 0x324] 
005cf697  push eax 
005cf698  lea edx, [ebp - 0x1c] 
005cf69b  push edx 
005cf69c  call edi 
005cf69e  mov esi, eax 
005cf6a0  mov eax, dword ptr [esi] 
005cf6a2  push 0 
005cf6a4  push esi 
005cf6a5  call dword ptr [eax + 0x9c] 
005cf6ab  test eax, eax 
005cf6ad  jge 0x5cf6bd 
005cf6af  push 0x9c 
005cf6b4  push 0x40d8e0 
005cf6b9  push esi 
005cf6ba  push eax 
005cf6bb  call ebx 
005cf6bd  lea ecx, [ebp - 0x1c] 
005cf6c0  call dword ptr [0x5ea514] __vbaFreeObj
005cf6c6  mov eax, dword ptr [0x5e0838] 
005cf6cb  test eax, eax 
005cf6cd  jne 0x5cf6e4 
005cf6cf  push 0x5e0838 
005cf6d4  push 0x406108 
005cf6d9  call dword ptr [0x5ea460] __vbaNew2
005cf6df  mov eax, dword ptr [0x5e0838] 
005cf6e4  mov ecx, dword ptr [eax] 
005cf6e6  push eax 
005cf6e7  call dword ptr [ecx + 0x324] 
005cf6ed  push eax 
005cf6ee  lea edx, [ebp - 0x1c] 
005cf6f1  push edx 
005cf6f2  call edi 
005cf6f4  mov esi, eax 
005cf6f6  mov eax, dword ptr [esi] 
005cf6f8  push 0 
005cf6fa  push esi 
005cf6fb  call dword ptr [eax + 0x94] 
005cf701  test eax, eax 
005cf703  jge 0x5cf713 
005cf705  push 0x94 
005cf70a  push 0x40d8e0 
005cf70f  push esi 
005cf710  push eax 
005cf711  call ebx 
005cf713  lea ecx, [ebp - 0x1c] 
005cf716  call dword ptr [0x5ea514] __vbaFreeObj
005cf71c  mov eax, dword ptr [0x5e0838] 
005cf721  test eax, eax 
005cf723  jne 0x5cf73a 
005cf725  push 0x5e0838 
005cf72a  push 0x406108 
005cf72f  call dword ptr [0x5ea460] __vbaNew2
005cf735  mov eax, dword ptr [0x5e0838] 
005cf73a  mov ecx, dword ptr [eax] 
005cf73c  push eax 
005cf73d  call dword ptr [ecx + 0x334] 
005cf743  push eax 
005cf744  lea edx, [ebp - 0x1c] 
005cf747  push edx 
005cf748  call edi 
005cf74a  mov esi, eax 
005cf74c  mov eax, dword ptr [esi] 
005cf74e  push 0 
005cf750  push esi 
005cf751  call dword ptr [eax + 0x8c] 
005cf757  test eax, eax 
005cf759  jge 0x5cf769 
005cf75b  push 0x8c 
005cf760  push 0x40c980 
005cf765  push esi 
005cf766  push eax 
005cf767  call ebx 
005cf769  lea ecx, [ebp - 0x1c] 
005cf76c  call dword ptr [0x5ea514] __vbaFreeObj
005cf772  mov eax, dword ptr [0x5e0838] 
005cf777  test eax, eax 
005cf779  jne 0x5cf790 
005cf77b  push 0x5e0838 
005cf780  push 0x406108 
005cf785  call dword ptr [0x5ea460] __vbaNew2
005cf78b  mov eax, dword ptr [0x5e0838] 
005cf790  mov ecx, dword ptr [eax] 
005cf792  push eax 
005cf793  call dword ptr [ecx + 0x338] 
005cf799  push eax 
005cf79a  lea edx, [ebp - 0x1c] 
005cf79d  push edx 
005cf79e  call edi 
005cf7a0  lea ecx, [ebp - 0x20] 
005cf7a3  push ecx 
005cf7a4  mov esi, eax 
005cf7a6  mov eax, dword ptr [esi] 
005cf7a8  push 0 
005cf7aa  push esi 
005cf7ab  call dword ptr [eax + 0x40] 
005cf7ae  test eax, eax 
005cf7b0  jge 0x5cf7bd 
005cf7b2  push 0x40 
005cf7b4  push 0x40dadc 
005cf7b9  push esi 
005cf7ba  push eax 
005cf7bb  call ebx 
005cf7bd  mov eax, dword ptr [ebp - 0x20] 
005cf7c0  mov edx, dword ptr [eax] 
005cf7c2  push -1 
005cf7c4  push eax 
005cf7c5  mov esi, eax 
005cf7c7  call dword ptr [edx + 0x8c] 
005cf7cd  test eax, eax 
005cf7cf  jge 0x5cf7df 
005cf7d1  push 0x8c 
005cf7d6  push 0x40c980 
005cf7db  push esi 
005cf7dc  push eax 
005cf7dd  call ebx 
005cf7df  lea eax, [ebp - 0x20] 
005cf7e2  push eax 
005cf7e3  lea ecx, [ebp - 0x1c] 
005cf7e6  push ecx 
005cf7e7  push 2 
005cf7e9  call dword ptr [0x5ea300] __vbaFreeObjList
005cf7ef  mov eax, dword ptr [0x5e0838] 
005cf7f4  add esp, 0xc 
005cf7f7  test eax, eax 
005cf7f9  jne 0x5cf810 
005cf7fb  push 0x5e0838 
005cf800  push 0x406108 
005cf805  call dword ptr [0x5ea460] __vbaNew2
005cf80b  mov eax, dword ptr [0x5e0838] 
005cf810  mov edx, dword ptr [eax] 
005cf812  push eax 
005cf813  call dword ptr [edx + 0x338] 
005cf819  push eax 
005cf81a  lea eax, [ebp - 0x1c] 
005cf81d  push eax 
005cf81e  call edi 
005cf820  lea edx, [ebp - 0x20] 
005cf823  push edx 
005cf824  mov esi, eax 
005cf826  mov ecx, dword ptr [esi] 
005cf828  push 1 
005cf82a  push esi 
005cf82b  call dword ptr [ecx + 0x40] 
005cf82e  test eax, eax 
005cf830  jge 0x5cf83d 
005cf832  push 0x40 
005cf834  push 0x40dadc 
005cf839  push esi 
005cf83a  push eax 
005cf83b  call ebx 
005cf83d  mov eax, dword ptr [ebp - 0x20] 
005cf840  mov ecx, dword ptr [eax] 
005cf842  push -1 
005cf844  push eax 
005cf845  mov esi, eax 
005cf847  call dword ptr [ecx + 0x8c] 
005cf84d  test eax, eax 
005cf84f  jge 0x5cfe8b 
005cf855  push 0x8c 
005cf85a  push 0x40c980 
005cf85f  push esi 
005cf860  push eax 
005cf861  call ebx 
005cf863  lea edx, [ebp - 0x20] 
005cf866  push edx 
005cf867  lea eax, [ebp - 0x1c] 
005cf86a  push eax 
005cf86b  push 2 
005cf86d  call dword ptr [0x5ea300] __vbaFreeObjList
005cf873  mov eax, dword ptr [0x5e0838] 
005cf878  add esp, 0xc 
005cf87b  test eax, eax 
005cf87d  jne 0x5cfeb7 
005cf883  push 0x5e0838 
005cf888  push 0x406108 
005cf88d  call dword ptr [0x5ea460] __vbaNew2
005cf893  mov esi, dword ptr [0x5e0838] 
005cf899  mov ecx, dword ptr [esi] 
005cf89b  push -1 
005cf89d  push esi 
005cf89e  call dword ptr [ecx + 0x1bc] 
005cf8a4  test eax, eax 
005cf8a6  jge 0x5cfeda 
005cf8ac  push 0x1bc 
005cf8b1  push 0x411050 
005cf8b6  push esi 
005cf8b7  push eax 
005cf8b8  call ebx 
005cf8ba  mov eax, dword ptr [0x5e0838] 
005cf8bf  test eax, eax 
005cf8c1  jne 0x5cfef3 
005cf8c7  push 0x5e0838 
005cf8cc  push 0x406108 
005cf8d1  call dword ptr [0x5ea460] __vbaNew2
005cf8d7  mov esi, dword ptr [0x5e0838] 
005cf8dd  mov edx, dword ptr [esi] 
005cf8df  push -1 
005cf8e1  push esi 
005cf8e2  call dword ptr [edx + 0x94] 
005cf8e8  test eax, eax 
005cf8ea  jge 0x5d036e 
005cf8f0  push 0x94 
005cf8f5  push 0x411050 
005cf8fa  push esi 
005cf8fb  push eax 
005cf8fc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cf902  jmp 0x5d036e 
005cf907  mov eax, dword ptr [0x5e0838] 
005cf90c  test eax, eax 
005cf90e  jne 0x5cf920 
005cf910  push 0x5e0838 
005cf915  push 0x406108 
005cf91a  call dword ptr [0x5ea460] __vbaNew2
005cf920  mov esi, dword ptr [0x5e0838] 
005cf926  mov eax, dword ptr [esi] 
005cf928  push 0x413224 
005cf92d  push esi 
005cf92e  call dword ptr [eax + 0x6fc] 
005cf934  test eax, eax 
005cf936  jge 0x5cf94e 
005cf938  mov ebx, dword ptr [0x5ea324] 
005cf93e  push 0x6fc 
005cf943  push 0x411080 
005cf948  push esi 
005cf949  push eax 
005cf94a  call ebx 
005cf94c  jmp 0x5cf954 
005cf94e  mov ebx, dword ptr [0x5ea324] 
005cf954  mov eax, dword ptr [0x5e0838] 
005cf959  test eax, eax 
005cf95b  jne 0x5cf972 
005cf95d  push 0x5e0838 
005cf962  push 0x406108 
005cf967  call dword ptr [0x5ea460] __vbaNew2
005cf96d  mov eax, dword ptr [0x5e0838] 
005cf972  mov ecx, dword ptr [eax] 
005cf974  push eax 
005cf975  call dword ptr [ecx + 0x31c] 
005cf97b  push eax 
005cf97c  lea edx, [ebp - 0x1c] 
005cf97f  push edx 
005cf980  call edi 
005cf982  mov esi, eax 
005cf984  mov eax, dword ptr [esi] 
005cf986  push 0 
005cf988  push esi 
005cf989  call dword ptr [eax + 0x5c] 
005cf98c  test eax, eax 
005cf98e  jge 0x5cf99b 
005cf990  push 0x5c 
005cf992  push 0x40e0fc 
005cf997  push esi 
005cf998  push eax 
005cf999  call ebx 
005cf99b  lea ecx, [ebp - 0x1c] 
005cf99e  call dword ptr [0x5ea514] __vbaFreeObj
005cf9a4  mov eax, dword ptr [0x5e0838] 
005cf9a9  test eax, eax 
005cf9ab  jne 0x5cf9c2 
005cf9ad  push 0x5e0838 
005cf9b2  push 0x406108 
005cf9b7  call dword ptr [0x5ea460] __vbaNew2
005cf9bd  mov eax, dword ptr [0x5e0838] 
005cf9c2  mov ecx, dword ptr [eax] 
005cf9c4  push eax 
005cf9c5  call dword ptr [ecx + 0x32c] 
005cf9cb  push eax 
005cf9cc  lea edx, [ebp - 0x1c] 
005cf9cf  push edx 
005cf9d0  call edi 
005cf9d2  mov esi, eax 
005cf9d4  mov eax, dword ptr [esi] 
005cf9d6  push 0 
005cf9d8  push esi 
005cf9d9  call dword ptr [eax + 0x5c] 
005cf9dc  test eax, eax 
005cf9de  jge 0x5cf9eb 
005cf9e0  push 0x5c 
005cf9e2  push 0x40e0fc 
005cf9e7  push esi 
005cf9e8  push eax 
005cf9e9  call ebx 
005cf9eb  lea ecx, [ebp - 0x1c] 
005cf9ee  call dword ptr [0x5ea514] __vbaFreeObj
005cf9f4  mov eax, dword ptr [0x5e0838] 
005cf9f9  test eax, eax 
005cf9fb  jne 0x5cfa12 
005cf9fd  push 0x5e0838 
005cfa02  push 0x406108 
005cfa07  call dword ptr [0x5ea460] __vbaNew2
005cfa0d  mov eax, dword ptr [0x5e0838] 
005cfa12  mov ecx, dword ptr [eax] 
005cfa14  push eax 
005cfa15  call dword ptr [ecx + 0x308] 
005cfa1b  push eax 
005cfa1c  lea edx, [ebp - 0x1c] 
005cfa1f  push edx 
005cfa20  call edi 
005cfa22  mov esi, eax 
005cfa24  mov eax, dword ptr [esi] 
005cfa26  push 0 
005cfa28  push esi 
005cfa29  call dword ptr [eax + 0x5c] 
005cfa2c  test eax, eax 
005cfa2e  jge 0x5cfa3b 
005cfa30  push 0x5c 
005cfa32  push 0x40e0fc 
005cfa37  push esi 
005cfa38  push eax 
005cfa39  call ebx 
005cfa3b  lea ecx, [ebp - 0x1c] 
005cfa3e  call dword ptr [0x5ea514] __vbaFreeObj
005cfa44  mov eax, dword ptr [0x5e0838] 
005cfa49  test eax, eax 
005cfa4b  jne 0x5cfa62 
005cfa4d  push 0x5e0838 
005cfa52  push 0x406108 
005cfa57  call dword ptr [0x5ea460] __vbaNew2
005cfa5d  mov eax, dword ptr [0x5e0838] 
005cfa62  mov ecx, dword ptr [eax] 
005cfa64  push eax 
005cfa65  call dword ptr [ecx + 0x318] 
005cfa6b  push eax 
005cfa6c  lea edx, [ebp - 0x1c] 
005cfa6f  push edx 
005cfa70  call edi 
005cfa72  mov esi, eax 
005cfa74  mov eax, dword ptr [esi] 
005cfa76  push 0 
005cfa78  push esi 
005cfa79  call dword ptr [eax + 0x9c] 
005cfa7f  test eax, eax 
005cfa81  jge 0x5cfa91 
005cfa83  push 0x9c 
005cfa88  push 0x40d8e0 
005cfa8d  push esi 
005cfa8e  push eax 
005cfa8f  call ebx 
005cfa91  lea ecx, [ebp - 0x1c] 
005cfa94  call dword ptr [0x5ea514] __vbaFreeObj
005cfa9a  mov eax, dword ptr [0x5e0838] 
005cfa9f  test eax, eax 
005cfaa1  jne 0x5cfab8 
005cfaa3  push 0x5e0838 
005cfaa8  push 0x406108 
005cfaad  call dword ptr [0x5ea460] __vbaNew2
005cfab3  mov eax, dword ptr [0x5e0838] 
005cfab8  mov ecx, dword ptr [eax] 
005cfaba  push eax 
005cfabb  call dword ptr [ecx + 0x318] 
005cfac1  push eax 
005cfac2  lea edx, [ebp - 0x1c] 
005cfac5  push edx 
005cfac6  call edi 
005cfac8  mov esi, eax 
005cfaca  mov eax, dword ptr [esi] 
005cfacc  push 0 
005cface  push esi 
005cfacf  call dword ptr [eax + 0x94] 
005cfad5  test eax, eax 
005cfad7  jge 0x5cfae7 
005cfad9  push 0x94 
005cfade  push 0x40d8e0 
005cfae3  push esi 
005cfae4  push eax 
005cfae5  call ebx 
005cfae7  lea ecx, [ebp - 0x1c] 
005cfaea  call dword ptr [0x5ea514] __vbaFreeObj
005cfaf0  mov eax, dword ptr [0x5e0838] 
005cfaf5  test eax, eax 
005cfaf7  jne 0x5cfb0e 
005cfaf9  push 0x5e0838 
005cfafe  push 0x406108 
005cfb03  call dword ptr [0x5ea460] __vbaNew2
005cfb09  mov eax, dword ptr [0x5e0838] 
005cfb0e  mov ecx, dword ptr [eax] 
005cfb10  push eax 
005cfb11  call dword ptr [ecx + 0x304] 
005cfb17  push eax 
005cfb18  lea edx, [ebp - 0x1c] 
005cfb1b  push edx 
005cfb1c  call edi 
005cfb1e  mov esi, eax 
005cfb20  mov eax, dword ptr [esi] 
005cfb22  push 0 
005cfb24  push esi 
005cfb25  call dword ptr [eax + 0x9c] 
005cfb2b  test eax, eax 
005cfb2d  jge 0x5cfb3d 
005cfb2f  push 0x9c 
005cfb34  push 0x40d8e0 
005cfb39  push esi 
005cfb3a  push eax 
005cfb3b  call ebx 
005cfb3d  lea ecx, [ebp - 0x1c] 
005cfb40  call dword ptr [0x5ea514] __vbaFreeObj
005cfb46  mov eax, dword ptr [0x5e0838] 
005cfb4b  test eax, eax 
005cfb4d  jne 0x5cfb64 
005cfb4f  push 0x5e0838 
005cfb54  push 0x406108 
005cfb59  call dword ptr [0x5ea460] __vbaNew2
005cfb5f  mov eax, dword ptr [0x5e0838] 
005cfb64  mov ecx, dword ptr [eax] 
005cfb66  push eax 
005cfb67  call dword ptr [ecx + 0x304] 
005cfb6d  push eax 
005cfb6e  lea edx, [ebp - 0x1c] 
005cfb71  push edx 
005cfb72  call edi 
005cfb74  mov esi, eax 
005cfb76  mov eax, dword ptr [esi] 
005cfb78  push 0 
005cfb7a  push esi 
005cfb7b  call dword ptr [eax + 0x94] 
005cfb81  test eax, eax 
005cfb83  jge 0x5cfb93 
005cfb85  push 0x94 
005cfb8a  push 0x40d8e0 
005cfb8f  push esi 
005cfb90  push eax 
005cfb91  call ebx 
005cfb93  lea ecx, [ebp - 0x1c] 
005cfb96  call dword ptr [0x5ea514] __vbaFreeObj
005cfb9c  mov eax, dword ptr [0x5e0838] 
005cfba1  test eax, eax 
005cfba3  jne 0x5cfbba 
005cfba5  push 0x5e0838 
005cfbaa  push 0x406108 
005cfbaf  call dword ptr [0x5ea460] __vbaNew2
005cfbb5  mov eax, dword ptr [0x5e0838] 
005cfbba  mov ecx, dword ptr [eax] 
005cfbbc  push eax 
005cfbbd  call dword ptr [ecx + 0x324] 
005cfbc3  push eax 
005cfbc4  lea edx, [ebp - 0x1c] 
005cfbc7  push edx 
005cfbc8  call edi 
005cfbca  mov esi, eax 
005cfbcc  mov eax, dword ptr [esi] 
005cfbce  push 0 
005cfbd0  push esi 
005cfbd1  call dword ptr [eax + 0x9c] 
005cfbd7  test eax, eax 
005cfbd9  jge 0x5cfbe9 
005cfbdb  push 0x9c 
005cfbe0  push 0x40d8e0 
005cfbe5  push esi 
005cfbe6  push eax 
005cfbe7  call ebx 
005cfbe9  lea ecx, [ebp - 0x1c] 
005cfbec  call dword ptr [0x5ea514] __vbaFreeObj
005cfbf2  mov eax, dword ptr [0x5e0838] 
005cfbf7  test eax, eax 
005cfbf9  jne 0x5cfc10 
005cfbfb  push 0x5e0838 
005cfc00  push 0x406108 
005cfc05  call dword ptr [0x5ea460] __vbaNew2
005cfc0b  mov eax, dword ptr [0x5e0838] 
005cfc10  mov ecx, dword ptr [eax] 
005cfc12  push eax 
005cfc13  call dword ptr [ecx + 0x324] 
005cfc19  push eax 
005cfc1a  lea edx, [ebp - 0x1c] 
005cfc1d  push edx 
005cfc1e  call edi 
005cfc20  mov esi, eax 
005cfc22  mov eax, dword ptr [esi] 
005cfc24  push 0 
005cfc26  push esi 
005cfc27  call dword ptr [eax + 0x94] 
005cfc2d  test eax, eax 
005cfc2f  jge 0x5cfc3f 
005cfc31  push 0x94 
005cfc36  push 0x40d8e0 
005cfc3b  push esi 
005cfc3c  push eax 
005cfc3d  call ebx 
005cfc3f  lea ecx, [ebp - 0x1c] 
005cfc42  call dword ptr [0x5ea514] __vbaFreeObj
005cfc48  mov eax, dword ptr [0x5e0838] 
005cfc4d  test eax, eax 
005cfc4f  jne 0x5cfc66 
005cfc51  push 0x5e0838 
005cfc56  push 0x406108 
005cfc5b  call dword ptr [0x5ea460] __vbaNew2
005cfc61  mov eax, dword ptr [0x5e0838] 
005cfc66  mov ecx, dword ptr [eax] 
005cfc68  push eax 
005cfc69  call dword ptr [ecx + 0x334] 
005cfc6f  push eax 
005cfc70  lea edx, [ebp - 0x1c] 
005cfc73  push edx 
005cfc74  call edi 
005cfc76  mov esi, eax 
005cfc78  mov eax, dword ptr [esi] 
005cfc7a  push -1 
005cfc7c  push esi 
005cfc7d  call dword ptr [eax + 0x8c] 
005cfc83  test eax, eax 
005cfc85  jge 0x5cfc95 
005cfc87  push 0x8c 
005cfc8c  push 0x40c980 
005cfc91  push esi 
005cfc92  push eax 
005cfc93  call ebx 
005cfc95  lea ecx, [ebp - 0x1c] 
005cfc98  call dword ptr [0x5ea514] __vbaFreeObj
005cfc9e  mov eax, dword ptr [0x5e0838] 
005cfca3  test eax, eax 
005cfca5  jne 0x5cfcbc 
005cfca7  push 0x5e0838 
005cfcac  push 0x406108 
005cfcb1  call dword ptr [0x5ea460] __vbaNew2
005cfcb7  mov eax, dword ptr [0x5e0838] 
005cfcbc  mov ecx, dword ptr [eax] 
005cfcbe  push eax 
005cfcbf  call dword ptr [ecx + 0x340] 
005cfcc5  push eax 
005cfcc6  lea edx, [ebp - 0x1c] 
005cfcc9  push edx 
005cfcca  call edi 
005cfccc  lea ecx, [ebp - 0x20] 
005cfccf  push ecx 
005cfcd0  mov esi, eax 
005cfcd2  mov eax, dword ptr [esi] 
005cfcd4  push 0 
005cfcd6  push esi 
005cfcd7  call dword ptr [eax + 0x40] 
005cfcda  test eax, eax 
005cfcdc  jge 0x5cfce9 
005cfcde  push 0x40 
005cfce0  push 0x40dadc 
005cfce5  push esi 
005cfce6  push eax 
005cfce7  call ebx 
005cfce9  mov eax, dword ptr [ebp - 0x20] 
005cfcec  mov edx, dword ptr [eax] 
005cfcee  push 0 
005cfcf0  push eax 
005cfcf1  mov esi, eax 
005cfcf3  call dword ptr [edx + 0x8c] 
005cfcf9  test eax, eax 
005cfcfb  jge 0x5cfd0b 
005cfcfd  push 0x8c 
005cfd02  push 0x40c980 
005cfd07  push esi 
005cfd08  push eax 
005cfd09  call ebx 
005cfd0b  lea eax, [ebp - 0x20] 
005cfd0e  push eax 
005cfd0f  lea ecx, [ebp - 0x1c] 
005cfd12  push ecx 
005cfd13  push 2 
005cfd15  call dword ptr [0x5ea300] __vbaFreeObjList
005cfd1b  mov eax, dword ptr [0x5e0838] 
005cfd20  add esp, 0xc 
005cfd23  test eax, eax 
005cfd25  jne 0x5cfd3c 
005cfd27  push 0x5e0838 
005cfd2c  push 0x406108 
005cfd31  call dword ptr [0x5ea460] __vbaNew2
005cfd37  mov eax, dword ptr [0x5e0838] 
005cfd3c  mov edx, dword ptr [eax] 
005cfd3e  push eax 
005cfd3f  call dword ptr [edx + 0x340] 
005cfd45  push eax 
005cfd46  lea eax, [ebp - 0x1c] 
005cfd49  push eax 
005cfd4a  call edi 
005cfd4c  lea edx, [ebp - 0x20] 
005cfd4f  push edx 
005cfd50  mov esi, eax 
005cfd52  mov ecx, dword ptr [esi] 
005cfd54  push 1 
005cfd56  push esi 
005cfd57  call dword ptr [ecx + 0x40] 
005cfd5a  test eax, eax 
005cfd5c  jge 0x5cfd69 
005cfd5e  push 0x40 
005cfd60  push 0x40dadc 
005cfd65  push esi 
005cfd66  push eax 
005cfd67  call ebx 
005cfd69  mov eax, dword ptr [ebp - 0x20] 
005cfd6c  mov ecx, dword ptr [eax] 
005cfd6e  push 0 
005cfd70  push eax 
005cfd71  mov esi, eax 
005cfd73  call dword ptr [ecx + 0x8c] 
005cfd79  test eax, eax 
005cfd7b  jge 0x5cfd8b 
005cfd7d  push 0x8c 
005cfd82  push 0x40c980 
005cfd87  push esi 
005cfd88  push eax 
005cfd89  call ebx 
005cfd8b  lea edx, [ebp - 0x20] 
005cfd8e  push edx 
005cfd8f  lea eax, [ebp - 0x1c] 
005cfd92  push eax 
005cfd93  push 2 
005cfd95  call dword ptr [0x5ea300] __vbaFreeObjList
005cfd9b  mov eax, dword ptr [0x5e0838] 
005cfda0  add esp, 0xc 
005cfda3  test eax, eax 
005cfda5  jne 0x5cfdbc 
005cfda7  push 0x5e0838 
005cfdac  push 0x406108 
005cfdb1  call dword ptr [0x5ea460] __vbaNew2
005cfdb7  mov eax, dword ptr [0x5e0838] 
005cfdbc  mov ecx, dword ptr [eax] 
005cfdbe  push eax 
005cfdbf  call dword ptr [ecx + 0x338] 
005cfdc5  push eax 
005cfdc6  lea edx, [ebp - 0x1c] 
005cfdc9  push edx 
005cfdca  call edi 
005cfdcc  lea ecx, [ebp - 0x20] 
005cfdcf  push ecx 
005cfdd0  mov esi, eax 
005cfdd2  mov eax, dword ptr [esi] 
005cfdd4  push 0 
005cfdd6  push esi 
005cfdd7  call dword ptr [eax + 0x40] 
005cfdda  test eax, eax 
005cfddc  jge 0x5cfde9 
005cfdde  push 0x40 
005cfde0  push 0x40dadc 
005cfde5  push esi 
005cfde6  push eax 
005cfde7  call ebx 
005cfde9  mov eax, dword ptr [ebp - 0x20] 
005cfdec  mov edx, dword ptr [eax] 
005cfdee  push 0 
005cfdf0  push eax 
005cfdf1  mov esi, eax 
005cfdf3  call dword ptr [edx + 0x8c] 
005cfdf9  test eax, eax 
005cfdfb  jge 0x5cfe0b 
005cfdfd  push 0x8c 
005cfe02  push 0x40c980 
005cfe07  push esi 
005cfe08  push eax 
005cfe09  call ebx 
005cfe0b  lea eax, [ebp - 0x20] 
005cfe0e  push eax 
005cfe0f  lea ecx, [ebp - 0x1c] 
005cfe12  push ecx 
005cfe13  push 2 
005cfe15  call dword ptr [0x5ea300] __vbaFreeObjList
005cfe1b  mov eax, dword ptr [0x5e0838] 
005cfe20  add esp, 0xc 
005cfe23  test eax, eax 
005cfe25  jne 0x5cfe3c 
005cfe27  push 0x5e0838 
005cfe2c  push 0x406108 
005cfe31  call dword ptr [0x5ea460] __vbaNew2
005cfe37  mov eax, dword ptr [0x5e0838] 
005cfe3c  mov edx, dword ptr [eax] 
005cfe3e  push eax 
005cfe3f  call dword ptr [edx + 0x338] 
005cfe45  push eax 
005cfe46  lea eax, [ebp - 0x1c] 
005cfe49  push eax 
005cfe4a  call edi 
005cfe4c  lea edx, [ebp - 0x20] 
005cfe4f  push edx 
005cfe50  mov esi, eax 
005cfe52  mov ecx, dword ptr [esi] 
005cfe54  push 1 
005cfe56  push esi 
005cfe57  call dword ptr [ecx + 0x40] 
005cfe5a  test eax, eax 
005cfe5c  jge 0x5cfe69 
005cfe5e  push 0x40 
005cfe60  push 0x40dadc 
005cfe65  push esi 
005cfe66  push eax 
005cfe67  call ebx 
005cfe69  mov eax, dword ptr [ebp - 0x20] 
005cfe6c  mov ecx, dword ptr [eax] 
005cfe6e  push 0 
005cfe70  push eax 
005cfe71  mov esi, eax 
005cfe73  call dword ptr [ecx + 0x8c] 
005cfe79  test eax, eax 
005cfe7b  jge 0x5cfe8b 
005cfe7d  push 0x8c 
005cfe82  push 0x40c980 
005cfe87  push esi 
005cfe88  push eax 
005cfe89  call ebx 
005cfe8b  lea edx, [ebp - 0x20] 
005cfe8e  push edx 
005cfe8f  lea eax, [ebp - 0x1c] 
005cfe92  push eax 
005cfe93  push 2 
005cfe95  call dword ptr [0x5ea300] __vbaFreeObjList
005cfe9b  mov eax, dword ptr [0x5e0838] 
005cfea0  add esp, 0xc 
005cfea3  test eax, eax 
005cfea5  jne 0x5cfeb7 
005cfea7  push 0x5e0838 
005cfeac  push 0x406108 
005cfeb1  call dword ptr [0x5ea460] __vbaNew2
005cfeb7  mov esi, dword ptr [0x5e0838] 
005cfebd  mov ecx, dword ptr [esi] 
005cfebf  push -1 
005cfec1  push esi 
005cfec2  call dword ptr [ecx + 0x1bc] 
005cfec8  test eax, eax 
005cfeca  jge 0x5cfeda 
005cfecc  push 0x1bc 
005cfed1  push 0x411050 
005cfed6  push esi 
005cfed7  push eax 
005cfed8  call ebx 
005cfeda  mov eax, dword ptr [0x5e0838] 
005cfedf  test eax, eax 
005cfee1  jne 0x5cfef3 
005cfee3  push 0x5e0838 
005cfee8  push 0x406108 
005cfeed  call dword ptr [0x5ea460] __vbaNew2
005cfef3  mov esi, dword ptr [0x5e0838] 
005cfef9  mov edx, dword ptr [esi] 
005cfefb  push -1 
005cfefd  push esi 
005cfefe  call dword ptr [edx + 0x94] 
005cff04  test eax, eax 
005cff06  jge 0x5d036e 
005cff0c  push 0x94 
005cff11  push 0x411050 
005cff16  push esi 
005cff17  push eax 
005cff18  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cff1e  jmp 0x5d036e 
005cff23  mov eax, dword ptr [0x5e0838] 
005cff28  test eax, eax 
005cff2a  jne 0x5cff3c 
005cff2c  push 0x5e0838 
005cff31  push 0x406108 
005cff36  call dword ptr [0x5ea460] __vbaNew2
005cff3c  mov esi, dword ptr [0x5e0838] 
005cff42  mov eax, dword ptr [esi] 
005cff44  push 0 
005cff46  push esi 
005cff47  call dword ptr [eax + 0x1bc] 
005cff4d  test eax, eax 
005cff4f  jge 0x5cff67 
005cff51  mov ebx, dword ptr [0x5ea324] 
005cff57  push 0x1bc 
005cff5c  push 0x411050 
005cff61  push esi 
005cff62  push eax 
005cff63  call ebx 
005cff65  jmp 0x5cff6d 
005cff67  mov ebx, dword ptr [0x5ea324] 
005cff6d  mov eax, dword ptr [0x5e0838] 
005cff72  test eax, eax 
005cff74  jne 0x5cff86 
005cff76  push 0x5e0838 
005cff7b  push 0x406108 
005cff80  call dword ptr [0x5ea460] __vbaNew2
005cff86  mov esi, dword ptr [0x5e0838] 
005cff8c  mov ecx, dword ptr [esi] 
005cff8e  push 0x40e250 
005cff93  push esi 
005cff94  call dword ptr [ecx + 0x6fc] 
005cff9a  test eax, eax 
005cff9c  jge 0x5cffac 
005cff9e  push 0x6fc 
005cffa3  push 0x411080 
005cffa8  push esi 
005cffa9  push eax 
005cffaa  call ebx 
005cffac  mov eax, dword ptr [0x5e0838] 
005cffb1  test eax, eax 
005cffb3  jne 0x5cffca 
005cffb5  push 0x5e0838 
005cffba  push 0x406108 
005cffbf  call dword ptr [0x5ea460] __vbaNew2
005cffc5  mov eax, dword ptr [0x5e0838] 
005cffca  mov edx, dword ptr [eax] 
005cffcc  push eax 
005cffcd  call dword ptr [edx + 0x31c] 
005cffd3  push eax 
005cffd4  lea eax, [ebp - 0x1c] 
005cffd7  push eax 
005cffd8  call edi 
005cffda  mov esi, eax 
005cffdc  mov ecx, dword ptr [esi] 
005cffde  push 0 
005cffe0  push esi 
005cffe1  call dword ptr [ecx + 0x5c] 
005cffe4  test eax, eax 
005cffe6  jge 0x5cfff3 
005cffe8  push 0x5c 
005cffea  push 0x40e0fc 
005cffef  push esi 
005cfff0  push eax 
005cfff1  call ebx 
005cfff3  lea ecx, [ebp - 0x1c] 
005cfff6  call dword ptr [0x5ea514] __vbaFreeObj
005cfffc  mov eax, dword ptr [0x5e0838] 
005d0001  test eax, eax 
005d0003  jne 0x5d001a 
005d0005  push 0x5e0838 
005d000a  push 0x406108 
005d000f  call dword ptr [0x5ea460] __vbaNew2
005d0015  mov eax, dword ptr [0x5e0838] 
005d001a  mov edx, dword ptr [eax] 
005d001c  push eax 
005d001d  call dword ptr [edx + 0x32c] 
005d0023  push eax 
005d0024  lea eax, [ebp - 0x1c] 
005d0027  push eax 
005d0028  call edi 
005d002a  mov esi, eax 
005d002c  mov ecx, dword ptr [esi] 
005d002e  push 0 
005d0030  push esi 
005d0031  call dword ptr [ecx + 0x5c] 
005d0034  test eax, eax 
005d0036  jge 0x5d0043 
005d0038  push 0x5c 
005d003a  push 0x40e0fc 
005d003f  push esi 
005d0040  push eax 
005d0041  call ebx 
005d0043  lea ecx, [ebp - 0x1c] 
005d0046  call dword ptr [0x5ea514] __vbaFreeObj
005d004c  mov eax, dword ptr [0x5e0838] 
005d0051  test eax, eax 
005d0053  jne 0x5d006a 
005d0055  push 0x5e0838 
005d005a  push 0x406108 
005d005f  call dword ptr [0x5ea460] __vbaNew2
005d0065  mov eax, dword ptr [0x5e0838] 
005d006a  mov edx, dword ptr [eax] 
005d006c  push eax 
005d006d  call dword ptr [edx + 0x308] 
005d0073  push eax 
005d0074  lea eax, [ebp - 0x1c] 
005d0077  push eax 
005d0078  call edi 
005d007a  mov esi, eax 
005d007c  mov ecx, dword ptr [esi] 
005d007e  push 0 
005d0080  push esi 
005d0081  call dword ptr [ecx + 0x5c] 
005d0084  test eax, eax 
005d0086  jge 0x5d0093 
005d0088  push 0x5c 
005d008a  push 0x40e0fc 
005d008f  push esi 
005d0090  push eax 
005d0091  call ebx 
005d0093  lea ecx, [ebp - 0x1c] 
005d0096  call dword ptr [0x5ea514] __vbaFreeObj
005d009c  mov eax, dword ptr [0x5e0838] 
005d00a1  test eax, eax 
005d00a3  jne 0x5d00b5 
005d00a5  push 0x5e0838 
005d00aa  push 0x406108 
005d00af  call dword ptr [0x5ea460] __vbaNew2
005d00b5  mov esi, dword ptr [0x5e0838] 
005d00bb  mov edx, dword ptr [esi] 
005d00bd  push 0 
005d00bf  push esi 
005d00c0  call dword ptr [edx + 0x1bc] 
005d00c6  test eax, eax 
005d00c8  jge 0x5d00d8 
005d00ca  push 0x1bc 
005d00cf  push 0x411050 
005d00d4  push esi 
005d00d5  push eax 
005d00d6  call ebx 
005d00d8  mov eax, dword ptr [0x5e0838] 
005d00dd  test eax, eax 
005d00df  jne 0x5d00f1 
005d00e1  push 0x5e0838 
005d00e6  push 0x406108 
005d00eb  call dword ptr [0x5ea460] __vbaNew2
005d00f1  mov esi, dword ptr [0x5e0838] 
005d00f7  mov eax, dword ptr [esi] 
005d00f9  push 0 
005d00fb  push esi 
005d00fc  call dword ptr [eax + 0x94] 
005d0102  test eax, eax 
005d0104  jge 0x5d0114 
005d0106  push 0x94 
005d010b  push 0x411050 
005d0110  push esi 
005d0111  push eax 
005d0112  call ebx 
005d0114  mov eax, dword ptr [0x5e0838] 
005d0119  test eax, eax 
005d011b  jne 0x5d0132 
005d011d  push 0x5e0838 
005d0122  push 0x406108 
005d0127  call dword ptr [0x5ea460] __vbaNew2
005d012d  mov eax, dword ptr [0x5e0838] 
005d0132  mov ecx, dword ptr [eax] 
005d0134  push eax 
005d0135  call dword ptr [ecx + 0x318] 
005d013b  push eax 
005d013c  lea edx, [ebp - 0x1c] 
005d013f  push edx 
005d0140  call edi 
005d0142  mov esi, eax 
005d0144  mov eax, dword ptr [esi] 
005d0146  push 0 
005d0148  push esi 
005d0149  call dword ptr [eax + 0x9c] 
005d014f  test eax, eax 
005d0151  jge 0x5d0161 
005d0153  push 0x9c 
005d0158  push 0x40d8e0 
005d015d  push esi 
005d015e  push eax 
005d015f  call ebx 
005d0161  lea ecx, [ebp - 0x1c] 
005d0164  call dword ptr [0x5ea514] __vbaFreeObj
005d016a  mov eax, dword ptr [0x5e0838] 
005d016f  test eax, eax 
005d0171  jne 0x5d0188 
005d0173  push 0x5e0838 
005d0178  push 0x406108 
005d017d  call dword ptr [0x5ea460] __vbaNew2
005d0183  mov eax, dword ptr [0x5e0838] 
005d0188  mov ecx, dword ptr [eax] 
005d018a  push eax 
005d018b  call dword ptr [ecx + 0x318] 
005d0191  push eax 
005d0192  lea edx, [ebp - 0x1c] 
005d0195  push edx 
005d0196  call edi 
005d0198  mov esi, eax 
005d019a  mov eax, dword ptr [esi] 
005d019c  push 0 
005d019e  push esi 
005d019f  call dword ptr [eax + 0x94] 
005d01a5  test eax, eax 
005d01a7  jge 0x5d01b7 
005d01a9  push 0x94 
005d01ae  push 0x40d8e0 
005d01b3  push esi 
005d01b4  push eax 
005d01b5  call ebx 
005d01b7  lea ecx, [ebp - 0x1c] 
005d01ba  call dword ptr [0x5ea514] __vbaFreeObj
005d01c0  mov eax, dword ptr [0x5e0838] 
005d01c5  test eax, eax 
005d01c7  jne 0x5d01de 
005d01c9  push 0x5e0838 
005d01ce  push 0x406108 
005d01d3  call dword ptr [0x5ea460] __vbaNew2
005d01d9  mov eax, dword ptr [0x5e0838] 
005d01de  mov ecx, dword ptr [eax] 
005d01e0  push eax 
005d01e1  call dword ptr [ecx + 0x304] 
005d01e7  push eax 
005d01e8  lea edx, [ebp - 0x1c] 
005d01eb  push edx 
005d01ec  call edi 
005d01ee  mov esi, eax 
005d01f0  mov eax, dword ptr [esi] 
005d01f2  push 0 
005d01f4  push esi 
005d01f5  call dword ptr [eax + 0x9c] 
005d01fb  test eax, eax 
005d01fd  jge 0x5d020d 
005d01ff  push 0x9c 
005d0204  push 0x40d8e0 
005d0209  push esi 
005d020a  push eax 
005d020b  call ebx 
005d020d  lea ecx, [ebp - 0x1c] 
005d0210  call dword ptr [0x5ea514] __vbaFreeObj
005d0216  mov eax, dword ptr [0x5e0838] 
005d021b  test eax, eax 
005d021d  jne 0x5d0234 
005d021f  push 0x5e0838 
005d0224  push 0x406108 
005d0229  call dword ptr [0x5ea460] __vbaNew2
005d022f  mov eax, dword ptr [0x5e0838] 
005d0234  mov ecx, dword ptr [eax] 
005d0236  push eax 
005d0237  call dword ptr [ecx + 0x304] 
005d023d  push eax 
005d023e  lea edx, [ebp - 0x1c] 
005d0241  push edx 
005d0242  call edi 
005d0244  mov esi, eax 
005d0246  mov eax, dword ptr [esi] 
005d0248  push 0 
005d024a  push esi 
005d024b  call dword ptr [eax + 0x94] 
005d0251  test eax, eax 
005d0253  jge 0x5d0263 
005d0255  push 0x94 
005d025a  push 0x40d8e0 
005d025f  push esi 
005d0260  push eax 
005d0261  call ebx 
005d0263  lea ecx, [ebp - 0x1c] 
005d0266  call dword ptr [0x5ea514] __vbaFreeObj
005d026c  mov eax, dword ptr [0x5e0838] 
005d0271  test eax, eax 
005d0273  jne 0x5d028a 
005d0275  push 0x5e0838 
005d027a  push 0x406108 
005d027f  call dword ptr [0x5ea460] __vbaNew2
005d0285  mov eax, dword ptr [0x5e0838] 
005d028a  mov ecx, dword ptr [eax] 
005d028c  push eax 
005d028d  call dword ptr [ecx + 0x324] 
005d0293  push eax 
005d0294  lea edx, [ebp - 0x1c] 
005d0297  push edx 
005d0298  call edi 
005d029a  mov esi, eax 
005d029c  mov eax, dword ptr [esi] 
005d029e  push 0 
005d02a0  push esi 
005d02a1  call dword ptr [eax + 0x9c] 
005d02a7  test eax, eax 
005d02a9  jge 0x5d02b9 
005d02ab  push 0x9c 
005d02b0  push 0x40d8e0 
005d02b5  push esi 
005d02b6  push eax 
005d02b7  call ebx 
005d02b9  lea ecx, [ebp - 0x1c] 
005d02bc  call dword ptr [0x5ea514] __vbaFreeObj
005d02c2  mov eax, dword ptr [0x5e0838] 
005d02c7  test eax, eax 
005d02c9  jne 0x5d02e0 
005d02cb  push 0x5e0838 
005d02d0  push 0x406108 
005d02d5  call dword ptr [0x5ea460] __vbaNew2
005d02db  mov eax, dword ptr [0x5e0838] 
005d02e0  mov ecx, dword ptr [eax] 
005d02e2  push eax 
005d02e3  call dword ptr [ecx + 0x324] 
005d02e9  push eax 
005d02ea  lea edx, [ebp - 0x1c] 
005d02ed  push edx 
005d02ee  call edi 
005d02f0  mov esi, eax 
005d02f2  mov eax, dword ptr [esi] 
005d02f4  push 0 
005d02f6  push esi 
005d02f7  call dword ptr [eax + 0x94] 
005d02fd  test eax, eax 
005d02ff  jge 0x5d030f 
005d0301  push 0x94 
005d0306  push 0x40d8e0 
005d030b  push esi 
005d030c  push eax 
005d030d  call ebx 
005d030f  lea ecx, [ebp - 0x1c] 
005d0312  call dword ptr [0x5ea514] __vbaFreeObj
005d0318  mov eax, dword ptr [0x5e0838] 
005d031d  test eax, eax 
005d031f  jne 0x5d0336 
005d0321  push 0x5e0838 
005d0326  push 0x406108 
005d032b  call dword ptr [0x5ea460] __vbaNew2
005d0331  mov eax, dword ptr [0x5e0838] 
005d0336  mov ecx, dword ptr [eax] 
005d0338  push eax 
005d0339  call dword ptr [ecx + 0x334] 
005d033f  push eax 
005d0340  lea edx, [ebp - 0x1c] 
005d0343  push edx 
005d0344  call edi 
005d0346  mov esi, eax 
005d0348  mov eax, dword ptr [esi] 
005d034a  push 0 
005d034c  push esi 
005d034d  call dword ptr [eax + 0x8c] 
005d0353  test eax, eax 
005d0355  jge 0x5d0365 
005d0357  push 0x8c 
005d035c  push 0x40c980 
005d0361  push esi 
005d0362  push eax 
005d0363  call ebx 
005d0365  lea ecx, [ebp - 0x1c] 
005d0368  call dword ptr [0x5ea514] __vbaFreeObj
005d036e  mov eax, dword ptr [0x5e05c4] 
005d0373  test eax, eax 
005d0375  jne 0x5d0387 
005d0377  push 0x5e05c4 
005d037c  push 0x4030dc 
005d0381  call dword ptr [0x5ea460] __vbaNew2
005d0387  mov esi, dword ptr [0x5e05c4] 
005d038d  mov ecx, dword ptr [esi] 
005d038f  push esi 
005d0390  call dword ptr [ecx + 0x2b4] 
005d0396  test eax, eax 
005d0398  jge 0x5d03ac 
005d039a  push 0x2b4 
005d039f  push 0x40d7d4 
005d03a4  push esi 
005d03a5  push eax 
005d03a6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d03ac  xor ebx, ebx 
005d03ae  mov esi, dword ptr [ebp + 0xc] 
005d03b1  cmp esi, 5 
005d03b4  jne 0x5d03db 
005d03b6  mov edx, dword ptr [ebp + 0x10] 
005d03b9  mov eax, dword ptr [ebp + 8] 
005d03bc  mov dword ptr [ebp - 0x7c], edx 
005d03bf  lea edx, [ebp - 0x84] 
005d03c5  lea ecx, [eax + 0xa8] 
005d03cb  mov dword ptr [ebp - 0x84], 3 
005d03d5  call dword ptr [0x5ea2cc] __vbaVarMove
005d03db  cmp esi, 6 
005d03de  jne 0x5d068c 
005d03e4  mov eax, dword ptr [ebp + 0x10] 
005d03e7  cmp eax, 0x11 
005d03ea  je 0x5d03f1 
005d03ec  cmp eax, 1 
005d03ef  jge 0x5d03f8 
005d03f1  mov dword ptr [ebp + 0x10], 1 
005d03f8  mov esi, dword ptr [ebp + 8] 
005d03fb  mov ecx, dword ptr [esi] 
005d03fd  push esi 
005d03fe  call dword ptr [ecx + 0x330] 
005d0404  push eax 
005d0405  lea edx, [ebp - 0x30] 
005d0408  push edx 
005d0409  call edi 
005d040b  push 0x40c928 
005d0410  push 0 
005d0412  push 4 
005d0414  mov ebx, eax 
005d0416  mov eax, dword ptr [esi] 
005d0418  push esi 
005d0419  call dword ptr [eax + 0x36c] 
005d041f  push eax 
005d0420  lea ecx, [ebp - 0x1c] 
005d0423  push ecx 
005d0424  call edi 
005d0426  push eax 
005d0427  lea edx, [ebp - 0x44] 
005d042a  push edx 
005d042b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d0431  add esp, 0x10 
005d0434  push eax 
005d0435  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d043b  push eax 
005d043c  lea eax, [ebp - 0x20] 
005d043f  push eax 
005d0440  call edi 
005d0442  mov esi, eax 
005d0444  lea ecx, [ebp + 0x10] 
005d0447  mov dword ptr [ebp - 0x7c], ecx 
005d044a  lea eax, [ebp - 0x24] 
005d044d  push eax 
005d044e  lea ecx, [ebp - 0x84] 
005d0454  push ecx 
005d0455  mov dword ptr [ebp - 0x84], 0x4003 
005d045f  mov edx, dword ptr [esi] 
005d0461  push esi 
005d0462  call dword ptr [edx + 0x24] 
005d0465  test eax, eax 
005d0467  jge 0x5d0478 
005d0469  push 0x24 
005d046b  push 0x40c928 
005d0470  push esi 
005d0471  push eax 
005d0472  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0478  mov eax, dword ptr [ebp - 0x24] 
005d047b  mov edx, dword ptr [eax] 
005d047d  lea ecx, [ebp - 0x28] 
005d0480  push ecx 
005d0481  push eax 
005d0482  mov esi, eax 
005d0484  call dword ptr [edx + 0x34] 
005d0487  test eax, eax 
005d0489  jge 0x5d049a 
005d048b  push 0x34 
005d048d  push 0x40c970 
005d0492  push esi 
005d0493  push eax 
005d0494  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d049a  mov eax, dword ptr [ebp - 0x28] 
005d049d  push eax 
005d049e  lea edx, [ebp - 0x2c] 
005d04a1  mov dword ptr [ebp - 0x28], 0 
005d04a8  mov esi, dword ptr [ebx] 
005d04aa  push edx 
005d04ab  call edi 
005d04ad  push eax 
005d04ae  push ebx 
005d04af  call dword ptr [esi + 0x64] 
005d04b2  test eax, eax 
005d04b4  jge 0x5d04c5 
005d04b6  push 0x64 
005d04b8  push 0x40d8e0 
005d04bd  push ebx 
005d04be  push eax 
005d04bf  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d04c5  lea eax, [ebp - 0x30] 
005d04c8  push eax 
005d04c9  lea ecx, [ebp - 0x2c] 
005d04cc  push ecx 
005d04cd  lea edx, [ebp - 0x24] 
005d04d0  push edx 
005d04d1  lea eax, [ebp - 0x20] 
005d04d4  push eax 
005d04d5  lea ecx, [ebp - 0x1c] 
005d04d8  push ecx 
005d04d9  push 5 
005d04db  call dword ptr [0x5ea300] __vbaFreeObjList
005d04e1  add esp, 0x18 
005d04e4  lea ecx, [ebp - 0x44] 
005d04e7  call dword ptr [0x5ea2d8] __vbaFreeVar
005d04ed  mov ecx, dword ptr [ebp + 0x10] 
005d04f0  call dword ptr [0x5ea3c8] __vbaI2I4
005d04f6  mov ecx, dword ptr [ebp + 8] 
005d04f9  mov edx, dword ptr [ecx] 
005d04fb  push ecx 
005d04fc  mov word ptr [ecx + 0xc8], ax 
005d0503  call dword ptr [edx + 0x310] 
005d0509  push eax 
005d050a  lea eax, [ebp - 0x1c] 
005d050d  push eax 
005d050e  call edi 
005d0510  mov esi, eax 
005d0512  mov ecx, dword ptr [esi] 
005d0514  push 0 
005d0516  push esi 
005d0517  call dword ptr [ecx + 0x5c] 
005d051a  test eax, eax 
005d051c  jge 0x5d052d 
005d051e  push 0x5c 
005d0520  push 0x40e0fc 
005d0525  push esi 
005d0526  push eax 
005d0527  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d052d  lea ecx, [ebp - 0x1c] 
005d0530  call dword ptr [0x5ea514] __vbaFreeObj
005d0536  mov esi, dword ptr [ebp + 8] 
005d0539  mov edx, dword ptr [esi] 
005d053b  push esi 
005d053c  call dword ptr [edx + 0x33c] 
005d0542  push eax 
005d0543  lea eax, [ebp - 0x30] 
005d0546  push eax 
005d0547  call edi 
005d0549  mov ecx, dword ptr [esi] 
005d054b  push 0x40c928 
005d0550  push 0 
005d0552  push 4 
005d0554  push esi 
005d0555  mov ebx, eax 
005d0557  call dword ptr [ecx + 0x36c] 
005d055d  push eax 
005d055e  lea edx, [ebp - 0x1c] 
005d0561  push edx 
005d0562  call edi 
005d0564  push eax 
005d0565  lea eax, [ebp - 0x44] 
005d0568  push eax 
005d0569  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d056f  add esp, 0x10 
005d0572  push eax 
005d0573  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d0579  push eax 
005d057a  lea ecx, [ebp - 0x20] 
005d057d  push ecx 
005d057e  call edi 
005d0580  mov esi, eax 
005d0582  lea eax, [ebp - 0x24] 
005d0585  push eax 
005d0586  lea ecx, [ebp - 0x54] 
005d0589  push ecx 
005d058a  mov dword ptr [ebp - 0x4c], 0x12 
005d0591  mov dword ptr [ebp - 0x54], 2 
005d0598  mov edx, dword ptr [esi] 
005d059a  push esi 
005d059b  call dword ptr [edx + 0x24] 
005d059e  test eax, eax 
005d05a0  jge 0x5d05b1 
005d05a2  push 0x24 
005d05a4  push 0x40c928 
005d05a9  push esi 
005d05aa  push eax 
005d05ab  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d05b1  mov eax, dword ptr [ebp - 0x24] 
005d05b4  mov edx, dword ptr [eax] 
005d05b6  lea ecx, [ebp - 0x28] 
005d05b9  push ecx 
005d05ba  push eax 
005d05bb  mov esi, eax 
005d05bd  call dword ptr [edx + 0x34] 
005d05c0  test eax, eax 
005d05c2  jge 0x5d05d3 
005d05c4  push 0x34 
005d05c6  push 0x40c970 
005d05cb  push esi 
005d05cc  push eax 
005d05cd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d05d3  mov eax, dword ptr [ebp - 0x28] 
005d05d6  push eax 
005d05d7  lea edx, [ebp - 0x2c] 
005d05da  mov dword ptr [ebp - 0x28], 0 
005d05e1  mov esi, dword ptr [ebx] 
005d05e3  push edx 
005d05e4  call edi 
005d05e6  push eax 
005d05e7  push ebx 
005d05e8  call dword ptr [esi + 0x5c] 
005d05eb  test eax, eax 
005d05ed  jge 0x5d05fe 
005d05ef  push 0x5c 
005d05f1  push 0x40c980 
005d05f6  push ebx 
005d05f7  push eax 
005d05f8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d05fe  lea eax, [ebp - 0x30] 
005d0601  push eax 
005d0602  lea ecx, [ebp - 0x2c] 
005d0605  push ecx 
005d0606  lea edx, [ebp - 0x24] 
005d0609  push edx 
005d060a  lea eax, [ebp - 0x20] 
005d060d  push eax 
005d060e  lea ecx, [ebp - 0x1c] 
005d0611  push ecx 
005d0612  push 5 
005d0614  call dword ptr [0x5ea300] __vbaFreeObjList
005d061a  add esp, 0x18 
005d061d  lea edx, [ebp - 0x54] 
005d0620  push edx 
005d0621  lea eax, [ebp - 0x44] 
005d0624  push eax 
005d0625  push 2 
005d0627  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d062d  mov eax, dword ptr [ebp + 8] 
005d0630  mov ecx, dword ptr [eax] 
005d0632  add esp, 0xc 
005d0635  push eax 
005d0636  call dword ptr [ecx + 0x33c] 
005d063c  push eax 
005d063d  lea edx, [ebp - 0x1c] 
005d0640  push edx 
005d0641  call edi 
005d0643  mov esi, eax 
005d0645  mov ebx, dword ptr [esi] 
005d0647  push 0 
005d0649  call dword ptr [0x5ea2b8] __vbaStrI2
005d064f  mov edx, eax 
005d0651  lea ecx, [ebp - 0x18] 
005d0654  call dword ptr [0x5ea4e8] __vbaStrMove
005d065a  push eax 
005d065b  push esi 
005d065c  call dword ptr [ebx + 0xbc] 
005d0662  test eax, eax 
005d0664  jge 0x5d0678 
005d0666  push 0xbc 
005d066b  push 0x40c980 
005d0670  push esi 
005d0671  push eax 
005d0672  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0678  lea ecx, [ebp - 0x18] 
005d067b  call dword ptr [0x5ea510] __vbaFreeStr
005d0681  lea ecx, [ebp - 0x1c] 
005d0684  call dword ptr [0x5ea514] __vbaFreeObj
005d068a  xor ebx, ebx 
005d068c  cmp dword ptr [ebp + 0xc], 7 
005d0690  jne 0x5d0a75 
005d0696  cmp dword ptr [0x5e07d4], ebx 
005d069c  jne 0x5d06ae 
005d069e  push 0x5e07d4 
005d06a3  push 0x4053c8 
005d06a8  call dword ptr [0x5ea460] __vbaNew2
005d06ae  mov eax, dword ptr [ebp + 0x10] 
005d06b1  mov esi, dword ptr [0x5e07d4] 
005d06b7  mov ebx, dword ptr [esi] 
005d06b9  push eax 
005d06ba  call dword ptr [0x5ea2c8] __vbaStrI4
005d06c0  mov edx, eax 
005d06c2  lea ecx, [ebp - 0x18] 
005d06c5  call dword ptr [0x5ea4e8] __vbaStrMove
005d06cb  push eax 
005d06cc  push esi 
005d06cd  call dword ptr [ebx + 0x1c4] 
005d06d3  test eax, eax 
005d06d5  jge 0x5d06e9 
005d06d7  push 0x1c4 
005d06dc  push 0x40ecb4 
005d06e1  push esi 
005d06e2  push eax 
005d06e3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d06e9  lea ecx, [ebp - 0x18] 
005d06ec  call dword ptr [0x5ea510] __vbaFreeStr
005d06f2  mov eax, dword ptr [0x5e07d4] 
005d06f7  test eax, eax 
005d06f9  jne 0x5d070f 
005d06fb  mov ebx, dword ptr [0x5ea460] 
005d0701  push 0x5e07d4 
005d0706  push 0x4053c8 
005d070b  call ebx 
005d070d  jmp 0x5d0715 
005d070f  mov ebx, dword ptr [0x5ea460] 
005d0715  mov esi, dword ptr [0x5e07d4] 
005d071b  mov ecx, dword ptr [esi] 
005d071d  lea edx, [ebp - 0x18] 
005d0720  push edx 
005d0721  push esi 
005d0722  call dword ptr [ecx + 0x1c0] 
005d0728  test eax, eax 
005d072a  jge 0x5d073e 
005d072c  push 0x1c0 
005d0731  push 0x40ecb4 
005d0736  push esi 
005d0737  push eax 
005d0738  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d073e  mov eax, dword ptr [ebp - 0x18] 
005d0741  push eax 
005d0742  call dword ptr [0x5ea518] rtcR8ValFromBstr
005d0748  call dword ptr [0x5ea384] __vbaFpR8
005d074e  fcomp qword ptr [0x402088] 
005d0754  fnstsw ax 
005d0756  test ah, 0x40 
005d0759  je 0x5d0762 
005d075b  mov esi, 1 
005d0760  jmp 0x5d0764 
005d0762  xor esi, esi 
005d0764  lea ecx, [ebp - 0x18] 
005d0767  call dword ptr [0x5ea510] __vbaFreeStr
005d076d  mov eax, dword ptr [0x5e0600] 
005d0772  neg esi 
005d0774  test si, si 
005d0777  je 0x5d08ef 
005d077d  test eax, eax 
005d077f  jne 0x5d0792 
005d0781  push 0x5e0600 
005d0786  push 0x40a204 
005d078b  call ebx 
005d078d  mov eax, dword ptr [0x5e0600] 
005d0792  mov ecx, dword ptr [eax] 
005d0794  push eax 
005d0795  call dword ptr [ecx + 0x390] 
005d079b  push eax 
005d079c  lea edx, [ebp - 0x30] 
005d079f  push edx 
005d07a0  call edi 
005d07a2  mov ebx, eax 
005d07a4  mov eax, dword ptr [0x5e0600] 
005d07a9  test eax, eax 
005d07ab  jne 0x5d07c2 
005d07ad  push 0x5e0600 
005d07b2  push 0x40a204 
005d07b7  call dword ptr [0x5ea460] __vbaNew2
005d07bd  mov eax, dword ptr [0x5e0600] 
005d07c2  mov ecx, dword ptr [eax] 
005d07c4  push 0x40c928 
005d07c9  push 0 
005d07cb  push 4 
005d07cd  push eax 
005d07ce  call dword ptr [ecx + 0x3cc] 
005d07d4  push eax 
005d07d5  lea edx, [ebp - 0x1c] 
005d07d8  push edx 
005d07d9  call edi 
005d07db  push eax 
005d07dc  lea eax, [ebp - 0x44] 
005d07df  push eax 
005d07e0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d07e6  add esp, 0x10 
005d07e9  push eax 
005d07ea  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d07f0  push eax 
005d07f1  lea ecx, [ebp - 0x20] 
005d07f4  push ecx 
005d07f5  call edi 
005d07f7  mov esi, eax 
005d07f9  lea eax, [ebp - 0x24] 
005d07fc  push eax 
005d07fd  lea ecx, [ebp - 0x54] 
005d0800  push ecx 
005d0801  mov dword ptr [ebp - 0x4c], 0xc 
005d0808  mov dword ptr [ebp - 0x54], 2 
005d080f  mov edx, dword ptr [esi] 
005d0811  push esi 
005d0812  call dword ptr [edx + 0x24] 
005d0815  test eax, eax 
005d0817  jge 0x5d0828 
005d0819  push 0x24 
005d081b  push 0x40c928 
005d0820  push esi 
005d0821  push eax 
005d0822  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0828  mov eax, dword ptr [ebp - 0x24] 
005d082b  mov edx, dword ptr [eax] 
005d082d  lea ecx, [ebp - 0x28] 
005d0830  push ecx 
005d0831  push eax 
005d0832  mov esi, eax 
005d0834  call dword ptr [edx + 0x34] 
005d0837  test eax, eax 
005d0839  jge 0x5d084a 
005d083b  push 0x34 
005d083d  push 0x40c970 
005d0842  push esi 
005d0843  push eax 
005d0844  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d084a  mov eax, dword ptr [ebp - 0x28] 
005d084d  push eax 
005d084e  lea edx, [ebp - 0x2c] 
005d0851  mov dword ptr [ebp - 0x28], 0 
005d0858  mov esi, dword ptr [ebx] 
005d085a  push edx 
005d085b  call edi 
005d085d  push eax 
005d085e  push ebx 
005d085f  call dword ptr [esi + 0x5c] 
005d0862  test eax, eax 
005d0864  jge 0x5d0875 
005d0866  push 0x5c 
005d0868  push 0x40c980 
005d086d  push ebx 
005d086e  push eax 
005d086f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0875  lea eax, [ebp - 0x30] 
005d0878  push eax 
005d0879  lea ecx, [ebp - 0x2c] 
005d087c  push ecx 
005d087d  lea edx, [ebp - 0x24] 
005d0880  push edx 
005d0881  lea eax, [ebp - 0x20] 
005d0884  push eax 
005d0885  lea ecx, [ebp - 0x1c] 
005d0888  push ecx 
005d0889  push 5 
005d088b  call dword ptr [0x5ea300] __vbaFreeObjList
005d0891  add esp, 0x18 
005d0894  lea edx, [ebp - 0x54] 
005d0897  push edx 
005d0898  lea eax, [ebp - 0x44] 
005d089b  push eax 
005d089c  push 2 
005d089e  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d08a4  mov eax, dword ptr [0x5e0600] 
005d08a9  add esp, 0xc 
005d08ac  test eax, eax 
005d08ae  jne 0x5d08c5 
005d08b0  push 0x5e0600 
005d08b5  push 0x40a204 
005d08ba  call dword ptr [0x5ea460] __vbaNew2
005d08c0  mov eax, dword ptr [0x5e0600] 
005d08c5  mov ecx, dword ptr [eax] 
005d08c7  push eax 
005d08c8  call dword ptr [ecx + 0x390] 
005d08ce  push eax 
005d08cf  lea edx, [ebp - 0x1c] 
005d08d2  push edx 
005d08d3  call edi 
005d08d5  mov esi, eax 
005d08d7  mov eax, dword ptr [esi] 
005d08d9  push 0 
005d08db  push esi 
005d08dc  call dword ptr [eax + 0x84] 
005d08e2  test eax, eax 
005d08e4  jge 0x5d0a6a 
005d08ea  jmp 0x5d0a58 
005d08ef  test eax, eax 
005d08f1  jne 0x5d0904 
005d08f3  push 0x5e0600 
005d08f8  push 0x40a204 
005d08fd  call ebx 
005d08ff  mov eax, dword ptr [0x5e0600] 
005d0904  mov ecx, dword ptr [eax] 
005d0906  push eax 
005d0907  call dword ptr [ecx + 0x390] 
005d090d  push eax 
005d090e  lea edx, [ebp - 0x30] 
005d0911  push edx 
005d0912  call edi 
005d0914  mov ebx, eax 
005d0916  mov eax, dword ptr [0x5e0600] 
005d091b  test eax, eax 
005d091d  jne 0x5d0934 
005d091f  push 0x5e0600 
005d0924  push 0x40a204 
005d0929  call dword ptr [0x5ea460] __vbaNew2
005d092f  mov eax, dword ptr [0x5e0600] 
005d0934  mov ecx, dword ptr [eax] 
005d0936  push 0x40c928 
005d093b  push 0 
005d093d  push 4 
005d093f  push eax 
005d0940  call dword ptr [ecx + 0x3cc] 
005d0946  push eax 
005d0947  lea edx, [ebp - 0x1c] 
005d094a  push edx 
005d094b  call edi 
005d094d  push eax 
005d094e  lea eax, [ebp - 0x44] 
005d0951  push eax 
005d0952  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d0958  add esp, 0x10 
005d095b  push eax 
005d095c  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d0962  push eax 
005d0963  lea ecx, [ebp - 0x20] 
005d0966  push ecx 
005d0967  call edi 
005d0969  mov esi, eax 
005d096b  lea eax, [ebp - 0x24] 
005d096e  push eax 
005d096f  lea ecx, [ebp - 0x54] 
005d0972  push ecx 
005d0973  mov dword ptr [ebp - 0x4c], 1 
005d097a  mov dword ptr [ebp - 0x54], 2 
005d0981  mov edx, dword ptr [esi] 
005d0983  push esi 
005d0984  call dword ptr [edx + 0x24] 
005d0987  test eax, eax 
005d0989  jge 0x5d099a 
005d098b  push 0x24 
005d098d  push 0x40c928 
005d0992  push esi 
005d0993  push eax 
005d0994  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d099a  mov eax, dword ptr [ebp - 0x24] 
005d099d  mov edx, dword ptr [eax] 
005d099f  lea ecx, [ebp - 0x28] 
005d09a2  push ecx 
005d09a3  push eax 
005d09a4  mov esi, eax 
005d09a6  call dword ptr [edx + 0x34] 
005d09a9  test eax, eax 
005d09ab  jge 0x5d09bc 
005d09ad  push 0x34 
005d09af  push 0x40c970 
005d09b4  push esi 
005d09b5  push eax 
005d09b6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d09bc  mov eax, dword ptr [ebp - 0x28] 
005d09bf  push eax 
005d09c0  lea edx, [ebp - 0x2c] 
005d09c3  mov dword ptr [ebp - 0x28], 0 
005d09ca  mov esi, dword ptr [ebx] 
005d09cc  push edx 
005d09cd  call edi 
005d09cf  push eax 
005d09d0  push ebx 
005d09d1  call dword ptr [esi + 0x5c] 
005d09d4  test eax, eax 
005d09d6  jge 0x5d09e7 
005d09d8  push 0x5c 
005d09da  push 0x40c980 
005d09df  push ebx 
005d09e0  push eax 
005d09e1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d09e7  lea eax, [ebp - 0x30] 
005d09ea  push eax 
005d09eb  lea ecx, [ebp - 0x2c] 
005d09ee  push ecx 
005d09ef  lea edx, [ebp - 0x24] 
005d09f2  push edx 
005d09f3  lea eax, [ebp - 0x20] 
005d09f6  push eax 
005d09f7  lea ecx, [ebp - 0x1c] 
005d09fa  push ecx 
005d09fb  push 5 
005d09fd  call dword ptr [0x5ea300] __vbaFreeObjList
005d0a03  add esp, 0x18 
005d0a06  lea edx, [ebp - 0x54] 
005d0a09  push edx 
005d0a0a  lea eax, [ebp - 0x44] 
005d0a0d  push eax 
005d0a0e  push 2 
005d0a10  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d0a16  mov eax, dword ptr [0x5e0600] 
005d0a1b  add esp, 0xc 
005d0a1e  test eax, eax 
005d0a20  jne 0x5d0a37 
005d0a22  push 0x5e0600 
005d0a27  push 0x40a204 
005d0a2c  call dword ptr [0x5ea460] __vbaNew2
005d0a32  mov eax, dword ptr [0x5e0600] 
005d0a37  mov ecx, dword ptr [eax] 
005d0a39  push eax 
005d0a3a  call dword ptr [ecx + 0x390] 
005d0a40  push eax 
005d0a41  lea edx, [ebp - 0x1c] 
005d0a44  push edx 
005d0a45  call edi 
005d0a47  mov esi, eax 
005d0a49  mov eax, dword ptr [esi] 
005d0a4b  push -1 
005d0a4d  push esi 
005d0a4e  call dword ptr [eax + 0x84] 
005d0a54  test eax, eax 
005d0a56  jge 0x5d0a6a 
005d0a58  push 0x84 
005d0a5d  push 0x40c980 
005d0a62  push esi 
005d0a63  push eax 
005d0a64  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0a6a  lea ecx, [ebp - 0x1c] 
005d0a6d  call dword ptr [0x5ea514] __vbaFreeObj
005d0a73  xor ebx, ebx 
005d0a75  cmp dword ptr [ebp + 0xc], 8 
005d0a79  jne 0x5d0d4a 
005d0a7f  mov eax, dword ptr [ebp + 0x10] 
005d0a82  sub eax, ebx 
005d0a84  je 0x5d0c4e 
005d0a8a  dec eax 
005d0a8b  je 0x5d0b5a 
005d0a91  dec eax 
005d0a92  jne 0x5d0d4a 
005d0a98  mov esi, dword ptr [ebp + 8] 
005d0a9b  mov ecx, dword ptr [esi] 
005d0a9d  push esi 
005d0a9e  call dword ptr [ecx + 0x328] 
005d0aa4  push eax 
005d0aa5  lea edx, [ebp - 0x30] 
005d0aa8  push edx 
005d0aa9  call edi 
005d0aab  push 0x40c928 
005d0ab0  push 0 
005d0ab2  push 4 
005d0ab4  mov ebx, eax 
005d0ab6  mov eax, dword ptr [esi] 
005d0ab8  push esi 
005d0ab9  call dword ptr [eax + 0x358] 
005d0abf  push eax 
005d0ac0  lea ecx, [ebp - 0x1c] 
005d0ac3  push ecx 
005d0ac4  call edi 
005d0ac6  push eax 
005d0ac7  lea edx, [ebp - 0x44] 
005d0aca  push edx 
005d0acb  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d0ad1  add esp, 0x10 
005d0ad4  push eax 
005d0ad5  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d0adb  push eax 
005d0adc  lea eax, [ebp - 0x20] 
005d0adf  push eax 
005d0ae0  call edi 
005d0ae2  mov esi, eax 
005d0ae4  lea edx, [ebp - 0x24] 
005d0ae7  push edx 
005d0ae8  lea eax, [ebp - 0x54] 
005d0aeb  push eax 
005d0aec  mov dword ptr [ebp - 0x4c], 6 
005d0af3  mov dword ptr [ebp - 0x54], 2 
005d0afa  mov ecx, dword ptr [esi] 
005d0afc  push esi 
005d0afd  call dword ptr [ecx + 0x24] 
005d0b00  test eax, eax 
005d0b02  jge 0x5d0b13 
005d0b04  push 0x24 
005d0b06  push 0x40c928 
005d0b0b  push esi 
005d0b0c  push eax 
005d0b0d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0b13  mov eax, dword ptr [ebp - 0x24] 
005d0b16  mov ecx, dword ptr [eax] 
005d0b18  lea edx, [ebp - 0x28] 
005d0b1b  push edx 
005d0b1c  push eax 
005d0b1d  mov esi, eax 
005d0b1f  call dword ptr [ecx + 0x34] 
005d0b22  test eax, eax 
005d0b24  jge 0x5d0b35 
005d0b26  push 0x34 
005d0b28  push 0x40c970 
005d0b2d  push esi 
005d0b2e  push eax 
005d0b2f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0b35  mov eax, dword ptr [ebp - 0x28] 
005d0b38  push eax 
005d0b39  lea eax, [ebp - 0x2c] 
005d0b3c  mov dword ptr [ebp - 0x28], 0 
005d0b43  mov esi, dword ptr [ebx] 
005d0b45  push eax 
005d0b46  call edi 
005d0b48  push eax 
005d0b49  push ebx 
005d0b4a  call dword ptr [esi + 0x5c] 
005d0b4d  test eax, eax 
005d0b4f  jge 0x5d0d16 
005d0b55  jmp 0x5d0d07 
005d0b5a  mov esi, dword ptr [ebp + 8] 
005d0b5d  mov edx, dword ptr [esi] 
005d0b5f  push esi 
005d0b60  call dword ptr [edx + 0x328] 
005d0b66  push eax 
005d0b67  lea eax, [ebp - 0x30] 
005d0b6a  push eax 
005d0b6b  call edi 
005d0b6d  mov ecx, dword ptr [esi] 
005d0b6f  push 0x40c928 
005d0b74  push 0 
005d0b76  push 4 
005d0b78  push esi 
005d0b79  mov ebx, eax 
005d0b7b  call dword ptr [ecx + 0x358] 
005d0b81  push eax 
005d0b82  lea edx, [ebp - 0x1c] 
005d0b85  push edx 
005d0b86  call edi 
005d0b88  push eax 
005d0b89  lea eax, [ebp - 0x44] 
005d0b8c  push eax 
005d0b8d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d0b93  add esp, 0x10 
005d0b96  push eax 
005d0b97  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d0b9d  push eax 
005d0b9e  lea ecx, [ebp - 0x20] 
005d0ba1  push ecx 
005d0ba2  call edi 
005d0ba4  mov esi, eax 
005d0ba6  lea eax, [ebp - 0x24] 
005d0ba9  push eax 
005d0baa  lea ecx, [ebp - 0x54] 
005d0bad  push ecx 
005d0bae  mov dword ptr [ebp - 0x4c], 7 
005d0bb5  mov dword ptr [ebp - 0x54], 2 
005d0bbc  mov edx, dword ptr [esi] 
005d0bbe  push esi 
005d0bbf  call dword ptr [edx + 0x24] 
005d0bc2  test eax, eax 
005d0bc4  jge 0x5d0bd5 
005d0bc6  push 0x24 
005d0bc8  push 0x40c928 
005d0bcd  push esi 
005d0bce  push eax 
005d0bcf  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0bd5  mov eax, dword ptr [ebp - 0x24] 
005d0bd8  mov edx, dword ptr [eax] 
005d0bda  lea ecx, [ebp - 0x28] 
005d0bdd  push ecx 
005d0bde  push eax 
005d0bdf  mov esi, eax 
005d0be1  call dword ptr [edx + 0x34] 
005d0be4  test eax, eax 
005d0be6  jge 0x5d0bf7 
005d0be8  push 0x34 
005d0bea  push 0x40c970 
005d0bef  push esi 
005d0bf0  push eax 
005d0bf1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0bf7  mov eax, dword ptr [ebp - 0x28] 
005d0bfa  push eax 
005d0bfb  lea edx, [ebp - 0x2c] 
005d0bfe  mov dword ptr [ebp - 0x28], 0 
005d0c05  mov esi, dword ptr [ebx] 
005d0c07  push edx 
005d0c08  call edi 
005d0c0a  push eax 
005d0c0b  push ebx 
005d0c0c  call dword ptr [esi + 0x5c] 
005d0c0f  test eax, eax 
005d0c11  jge 0x5d0c22 
005d0c13  push 0x5c 
005d0c15  push 0x40c980 
005d0c1a  push ebx 
005d0c1b  push eax 
005d0c1c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0c22  lea eax, [ebp - 0x30] 
005d0c25  push eax 
005d0c26  lea ecx, [ebp - 0x2c] 
005d0c29  push ecx 
005d0c2a  lea edx, [ebp - 0x24] 
005d0c2d  push edx 
005d0c2e  lea eax, [ebp - 0x20] 
005d0c31  push eax 
005d0c32  lea ecx, [ebp - 0x1c] 
005d0c35  push ecx 
005d0c36  push 5 
005d0c38  call dword ptr [0x5ea300] __vbaFreeObjList
005d0c3e  add esp, 0x18 
005d0c41  lea edx, [ebp - 0x54] 
005d0c44  push edx 
005d0c45  lea eax, [ebp - 0x44] 
005d0c48  push eax 
005d0c49  jmp 0x5d0d3d 
005d0c4e  mov esi, dword ptr [ebp + 8] 
005d0c51  mov ecx, dword ptr [esi] 
005d0c53  push esi 
005d0c54  call dword ptr [ecx + 0x328] 
005d0c5a  push eax 
005d0c5b  lea edx, [ebp - 0x30] 
005d0c5e  push edx 
005d0c5f  call edi 
005d0c61  push 0x40c928 
005d0c66  push 0 
005d0c68  push 4 
005d0c6a  mov ebx, eax 
005d0c6c  mov eax, dword ptr [esi] 
005d0c6e  push esi 
005d0c6f  call dword ptr [eax + 0x358] 
005d0c75  push eax 
005d0c76  lea ecx, [ebp - 0x1c] 
005d0c79  push ecx 
005d0c7a  call edi 
005d0c7c  push eax 
005d0c7d  lea edx, [ebp - 0x44] 
005d0c80  push edx 
005d0c81  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d0c87  add esp, 0x10 
005d0c8a  push eax 
005d0c8b  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d0c91  push eax 
005d0c92  lea eax, [ebp - 0x20] 
005d0c95  push eax 
005d0c96  call edi 
005d0c98  mov esi, eax 
005d0c9a  lea edx, [ebp - 0x24] 
005d0c9d  push edx 
005d0c9e  lea eax, [ebp - 0x54] 
005d0ca1  push eax 
005d0ca2  mov dword ptr [ebp - 0x4c], 6 
005d0ca9  mov dword ptr [ebp - 0x54], 2 
005d0cb0  mov ecx, dword ptr [esi] 
005d0cb2  push esi 
005d0cb3  call dword ptr [ecx + 0x24] 
005d0cb6  test eax, eax 
005d0cb8  jge 0x5d0cc9 
005d0cba  push 0x24 
005d0cbc  push 0x40c928 
005d0cc1  push esi 
005d0cc2  push eax 
005d0cc3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0cc9  mov eax, dword ptr [ebp - 0x24] 
005d0ccc  mov ecx, dword ptr [eax] 
005d0cce  lea edx, [ebp - 0x28] 
005d0cd1  push edx 
005d0cd2  push eax 
005d0cd3  mov esi, eax 
005d0cd5  call dword ptr [ecx + 0x34] 
005d0cd8  test eax, eax 
005d0cda  jge 0x5d0ceb 
005d0cdc  push 0x34 
005d0cde  push 0x40c970 
005d0ce3  push esi 
005d0ce4  push eax 
005d0ce5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0ceb  mov eax, dword ptr [ebp - 0x28] 
005d0cee  push eax 
005d0cef  lea eax, [ebp - 0x2c] 
005d0cf2  mov dword ptr [ebp - 0x28], 0 
005d0cf9  mov esi, dword ptr [ebx] 
005d0cfb  push eax 
005d0cfc  call edi 
005d0cfe  push eax 
005d0cff  push ebx 
005d0d00  call dword ptr [esi + 0x5c] 
005d0d03  test eax, eax 
005d0d05  jge 0x5d0d16 
005d0d07  push 0x5c 
005d0d09  push 0x40c980 
005d0d0e  push ebx 
005d0d0f  push eax 
005d0d10  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0d16  lea ecx, [ebp - 0x30] 
005d0d19  push ecx 
005d0d1a  lea edx, [ebp - 0x2c] 
005d0d1d  push edx 
005d0d1e  lea eax, [ebp - 0x24] 
005d0d21  push eax 
005d0d22  lea ecx, [ebp - 0x20] 
005d0d25  push ecx 
005d0d26  lea edx, [ebp - 0x1c] 
005d0d29  push edx 
005d0d2a  push 5 
005d0d2c  call dword ptr [0x5ea300] __vbaFreeObjList
005d0d32  add esp, 0x18 
005d0d35  lea eax, [ebp - 0x54] 
005d0d38  push eax 
005d0d39  lea ecx, [ebp - 0x44] 
005d0d3c  push ecx 
005d0d3d  push 2 
005d0d3f  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d0d45  add esp, 0xc 
005d0d48  xor ebx, ebx 
005d0d4a  cmp dword ptr [ebp + 0xc], 9 
005d0d4e  jne 0x5d1091 
005d0d54  cmp dword ptr [0x5e07fc], ebx 
005d0d5a  jne 0x5d0d6c 
005d0d5c  push 0x5e07fc 
005d0d61  push 0x4074c4 
005d0d66  call dword ptr [0x5ea460] __vbaNew2
005d0d6c  mov esi, dword ptr [0x5e07fc] 
005d0d72  mov edx, dword ptr [esi] 
005d0d74  lea eax, [ebp - 0x98] 
005d0d7a  push eax 
005d0d7b  push esi 
005d0d7c  call dword ptr [edx + 0x1b8] 
005d0d82  cmp eax, ebx 
005d0d84  jge 0x5d0d98 
005d0d86  push 0x1b8 
005d0d8b  push 0x40f668 
005d0d90  push esi 
005d0d91  push eax 
005d0d92  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0d98  cmp dword ptr [0x5e0010], ebx 
005d0d9e  jne 0x5d0db0 
005d0da0  push 0x5e0010 
005d0da5  push 0x403c38 
005d0daa  call dword ptr [0x5ea460] __vbaNew2
005d0db0  mov esi, dword ptr [0x5e0010] 
005d0db6  mov ecx, dword ptr [esi] 
005d0db8  lea edx, [ebp - 0x9c] 
005d0dbe  push edx 
005d0dbf  push esi 
005d0dc0  call dword ptr [ecx + 0x1b8] 
005d0dc6  cmp eax, ebx 
005d0dc8  jge 0x5d0ddc 
005d0dca  push 0x1b8 
005d0dcf  push 0x40c300 
005d0dd4  push esi 
005d0dd5  push eax 
005d0dd6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0ddc  cmp dword ptr [0x5e07e8], ebx 
005d0de2  jne 0x5d0df4 
005d0de4  push 0x5e07e8 
005d0de9  push 0x406978 
005d0dee  call dword ptr [0x5ea460] __vbaNew2
005d0df4  mov esi, dword ptr [0x5e07e8] 
005d0dfa  mov eax, dword ptr [esi] 
005d0dfc  lea ecx, [ebp - 0xa0] 
005d0e02  push ecx 
005d0e03  push esi 
005d0e04  call dword ptr [eax + 0x1b8] 
005d0e0a  cmp eax, ebx 
005d0e0c  jge 0x5d0e20 
005d0e0e  push 0x1b8 
005d0e13  push 0x40f124 
005d0e18  push esi 
005d0e19  push eax 
005d0e1a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0e20  xor edx, edx 
005d0e22  or esi, 0xffffffff 
005d0e25  cmp word ptr [ebp - 0x98], si 
005d0e2c  setne dl 
005d0e2f  xor eax, eax 
005d0e31  cmp word ptr [ebp - 0x9c], si 
005d0e38  setne al 
005d0e3b  and edx, eax 
005d0e3d  neg edx 
005d0e3f  sbb edx, edx 
005d0e41  xor ecx, ecx 
005d0e43  neg edx 
005d0e45  cmp word ptr [ebp - 0xa0], si 
005d0e4c  setne cl 
005d0e4f  test ecx, edx 
005d0e51  jne 0x5d1091 
005d0e57  cmp dword ptr [0x5e05b0], ebx 
005d0e5d  jne 0x5d0e6f 
005d0e5f  push 0x5e05b0 
005d0e64  push 0x40802c 
005d0e69  call dword ptr [0x5ea460] __vbaNew2
005d0e6f  mov esi, dword ptr [0x5e05b0] 
005d0e75  mov edx, dword ptr [esi] 
005d0e77  push -1 
005d0e79  push esi 
005d0e7a  call dword ptr [edx + 0x1bc] 
005d0e80  cmp eax, ebx 
005d0e82  jge 0x5d0e96 
005d0e84  push 0x1bc 
005d0e89  push 0x40d1d0 
005d0e8e  push esi 
005d0e8f  push eax 
005d0e90  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0e96  cmp dword ptr [0x5e0600], ebx 
005d0e9c  jne 0x5d0eae 
005d0e9e  push 0x5e0600 
005d0ea3  push 0x40a204 
005d0ea8  call dword ptr [0x5ea460] __vbaNew2
005d0eae  mov esi, dword ptr [0x5e0600] 
005d0eb4  mov eax, dword ptr [esi] 
005d0eb6  push -1 
005d0eb8  push esi 
005d0eb9  call dword ptr [eax + 0x94] 
005d0ebf  cmp eax, ebx 
005d0ec1  jge 0x5d0ed5 
005d0ec3  push 0x94 
005d0ec8  push 0x40dafc 
005d0ecd  push esi 
005d0ece  push eax 
005d0ecf  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0ed5  mov eax, dword ptr [0x5e05b0] 
005d0eda  cmp eax, ebx 
005d0edc  jne 0x5d0ef3 
005d0ede  push 0x5e05b0 
005d0ee3  push 0x40802c 
005d0ee8  call dword ptr [0x5ea460] __vbaNew2
005d0eee  mov eax, dword ptr [0x5e05b0] 
005d0ef3  mov ecx, dword ptr [eax] 
005d0ef5  push eax 
005d0ef6  call dword ptr [ecx + 0x368] 
005d0efc  push eax 
005d0efd  lea edx, [ebp - 0x1c] 
005d0f00  push edx 
005d0f01  call edi 
005d0f03  mov esi, eax 
005d0f05  mov eax, dword ptr [esi] 
005d0f07  push -1 
005d0f09  push esi 
005d0f0a  call dword ptr [eax + 0x84] 
005d0f10  cmp eax, ebx 
005d0f12  jge 0x5d0f26 
005d0f14  push 0x84 
005d0f19  push 0x40c980 
005d0f1e  push esi 
005d0f1f  push eax 
005d0f20  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0f26  lea ecx, [ebp - 0x1c] 
005d0f29  call dword ptr [0x5ea514] __vbaFreeObj
005d0f2f  mov eax, dword ptr [0x5e05d8] 
005d0f34  cmp eax, ebx 
005d0f36  jne 0x5d0f4d 
005d0f38  push 0x5e05d8 
005d0f3d  push 0x403f60 
005d0f42  call dword ptr [0x5ea460] __vbaNew2
005d0f48  mov eax, dword ptr [0x5e05d8] 
005d0f4d  mov ecx, dword ptr [eax] 
005d0f4f  push eax 
005d0f50  call dword ptr [ecx + 0x304] 
005d0f56  push eax 
005d0f57  lea edx, [ebp - 0x1c] 
005d0f5a  push edx 
005d0f5b  call edi 
005d0f5d  mov esi, eax 
005d0f5f  mov eax, dword ptr [esi] 
005d0f61  push -1 
005d0f63  push esi 
005d0f64  call dword ptr [eax + 0x94] 
005d0f6a  cmp eax, ebx 
005d0f6c  jge 0x5d0f80 
005d0f6e  push 0x94 
005d0f73  push 0x40d8e0 
005d0f78  push esi 
005d0f79  push eax 
005d0f7a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0f80  lea ecx, [ebp - 0x1c] 
005d0f83  call dword ptr [0x5ea514] __vbaFreeObj
005d0f89  cmp dword ptr [0x5e05b0], ebx 
005d0f8f  jne 0x5d0fa1 
005d0f91  push 0x5e05b0 
005d0f96  push 0x40802c 
005d0f9b  call dword ptr [0x5ea460] __vbaNew2
005d0fa1  mov esi, dword ptr [0x5e05b0] 
005d0fa7  mov ecx, dword ptr [esi] 
005d0fa9  push -1 
005d0fab  push esi 
005d0fac  call dword ptr [ecx + 0x94] 
005d0fb2  cmp eax, ebx 
005d0fb4  jge 0x5d0fc8 
005d0fb6  push 0x94 
005d0fbb  push 0x40d1d0 
005d0fc0  push esi 
005d0fc1  push eax 
005d0fc2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d0fc8  cmp dword ptr [0x5e07fc], ebx 
005d0fce  jne 0x5d0fe0 
005d0fd0  push 0x5e07fc 
005d0fd5  push 0x4074c4 
005d0fda  call dword ptr [0x5ea460] __vbaNew2
005d0fe0  mov esi, dword ptr [0x5e07fc] 
005d0fe6  mov edx, dword ptr [esi] 
005d0fe8  push esi 
005d0fe9  call dword ptr [edx + 0x2b4] 
005d0fef  cmp eax, ebx 
005d0ff1  jge 0x5d1005 
005d0ff3  push 0x2b4 
005d0ff8  push 0x40f668 
005d0ffd  push esi 
005d0ffe  push eax 
005d0fff  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d1005  cmp dword ptr [0x5e0010], ebx 
005d100b  jne 0x5d101d 
005d100d  push 0x5e0010 
005d1012  push 0x403c38 
005d1017  call dword ptr [0x5ea460] __vbaNew2
005d101d  mov esi, dword ptr [0x5e0010] 
005d1023  mov eax, dword ptr [esi] 
005d1025  push esi 
005d1026  call dword ptr [eax + 0x2b4] 
005d102c  cmp eax, ebx 
005d102e  jge 0x5d1042 
005d1030  push 0x2b4 
005d1035  push 0x40c300 
005d103a  push esi 
005d103b  push eax 
005d103c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d1042  cmp dword ptr [0x5e07e8], ebx 
005d1048  jne 0x5d105a 
005d104a  push 0x5e07e8 
005d104f  push 0x406978 
005d1054  call dword ptr [0x5ea460] __vbaNew2
005d105a  mov esi, dword ptr [0x5e07e8] 
005d1060  mov ecx, dword ptr [esi] 
005d1062  push esi 
005d1063  call dword ptr [ecx + 0x2b4] 
005d1069  cmp eax, ebx 
005d106b  jge 0x5d107f 
005d106d  push 0x2b4 
005d1072  push 0x40f124 
005d1077  push esi 
005d1078  push eax 
005d1079  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d107f  lea edx, [ebp - 0x98] 
005d1085  push edx 
005d1086  mov dword ptr [ebp - 0x98], ebx 
005d108c  call 0x5b20f0 
005d1091  cmp dword ptr [ebp + 0xc], 0xa 
005d1095  jne 0x5d1550 
005d109b  cmp dword ptr [ebp + 0x10], ebx 
005d109e  jne 0x5d1550 
005d10a4  push 0x411c68 
005d10a9  push ebx 
005d10aa  call dword ptr [0x5ea4ec] __vbaCastObj
005d10b0  push eax 
005d10b1  push 0x5e0024 
005d10b6  call edi 
005d10b8  cmp dword ptr [0x5e0600], ebx 
005d10be  mov word ptr [0x5e0072], 0xffff 
005d10c7  jne 0x5d10d9 
005d10c9  push 0x5e0600 
005d10ce  push 0x40a204 
005d10d3  call dword ptr [0x5ea460] __vbaNew2
005d10d9  mov esi, dword ptr [0x5e0600] 
005d10df  sub esp, 0x10 
005d10e2  mov ecx, 0xa 
005d10e7  mov dword ptr [ebp - 0x84], ecx 
005d10ed  mov dword ptr [ebp - 0x94], ecx 
005d10f3  mov ebx, esp 
005d10f5  mov dword ptr [ebx], ecx 
005d10f7  mov ecx, dword ptr [ebp - 0x90] 
005d10fd  mov dword ptr [ebx + 4], ecx 
005d1100  mov eax, 0x80020004 
005d1105  mov dword ptr [ebx + 8], eax 
005d1108  mov edx, eax 
005d110a  mov dword ptr [ebp - 0x8c], eax 
005d1110  mov eax, dword ptr [ebp - 0x88] 
005d1116  mov dword ptr [ebx + 0xc], eax 
005d1119  mov eax, dword ptr [ebp - 0x84] 
005d111f  sub esp, 0x10 
005d1122  mov ecx, esp 
005d1124  mov dword ptr [ecx], eax 
005d1126  mov eax, dword ptr [ebp - 0x80] 
005d1129  mov dword ptr [ecx + 4], eax 
005d112c  mov dword ptr [ebp - 0x7c], edx 
005d112f  mov edi, dword ptr [esi] 
005d1131  mov dword ptr [ecx + 8], edx 
005d1134  mov edx, dword ptr [ebp - 0x78] 
005d1137  push esi 
005d1138  mov dword ptr [ecx + 0xc], edx 
005d113b  call dword ptr [edi + 0x2b0] 
005d1141  test eax, eax 
005d1143  jge 0x5d1157 
005d1145  push 0x2b0 
005d114a  push 0x40dafc 
005d114f  push esi 
005d1150  push eax 
005d1151  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d1157  mov eax, dword ptr [0x5e05d8] 
005d115c  test eax, eax 
005d115e  jne 0x5d1170 
005d1160  push 0x5e05d8 
005d1165  push 0x403f60 
005d116a  call dword ptr [0x5ea460] __vbaNew2
005d1170  mov esi, dword ptr [0x5e05d8] 
005d1176  sub esp, 0x10 
005d1179  mov ecx, 0xa 
005d117e  mov dword ptr [ebp - 0x84], ecx 
005d1184  mov dword ptr [ebp - 0x94], ecx 
005d118a  mov ebx, esp 
005d118c  mov dword ptr [ebx], ecx 
005d118e  mov ecx, dword ptr [ebp - 0x90] 
005d1194  mov dword ptr [ebx + 4], ecx 
005d1197  mov eax, 0x80020004 
005d119c  mov dword ptr [ebx + 8], eax 
005d119f  mov edx, eax 
005d11a1  mov dword ptr [ebp - 0x8c], eax 
005d11a7  mov eax, dword ptr [ebp - 0x88] 
005d11ad  mov dword ptr [ebx + 0xc], eax 
005d11b0  mov eax, dword ptr [ebp - 0x84] 
005d11b6  sub esp, 0x10 
005d11b9  mov ecx, esp 
005d11bb  mov dword ptr [ecx], eax 
005d11bd  mov eax, dword ptr [ebp - 0x80] 
005d11c0  mov dword ptr [ecx + 4], eax 
005d11c3  mov dword ptr [ebp - 0x7c], edx 
005d11c6  mov edi, dword ptr [esi] 
005d11c8  mov dword ptr [ecx + 8], edx 
005d11cb  mov edx, dword ptr [ebp - 0x78] 
005d11ce  push esi 
005d11cf  mov dword ptr [ecx + 0xc], edx 
005d11d2  call dword ptr [edi + 0x2b0] 
005d11d8  test eax, eax 
005d11da  jge 0x5d11ee 
005d11dc  push 0x2b0 
005d11e1  push 0x40d840 
005d11e6  push esi 
005d11e7  push eax 
005d11e8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d11ee  mov eax, dword ptr [0x5e05b0] 
005d11f3  test eax, eax 
005d11f5  jne 0x5d1207 
005d11f7  push 0x5e05b0 
005d11fc  push 0x40802c 
005d1201  call dword ptr [0x5ea460] __vbaNew2
005d1207  mov esi, dword ptr [0x5e05b0] 
005d120d  sub esp, 0x10 
005d1210  mov ecx, 0xa 
005d1215  mov dword ptr [ebp - 0x84], ecx 
005d121b  mov dword ptr [ebp - 0x94], ecx 
005d1221  mov ebx, esp 
005d1223  mov dword ptr [ebx], ecx 
005d1225  mov ecx, dword ptr [ebp - 0x90] 
005d122b  mov dword ptr [ebx + 4], ecx 
005d122e  mov eax, 0x80020004 
005d1233  mov dword ptr [ebx + 8], eax 
005d1236  mov edx, eax 
005d1238  mov dword ptr [ebp - 0x8c], eax 
005d123e  mov eax, dword ptr [ebp - 0x88] 
005d1244  mov dword ptr [ebx + 0xc], eax 
005d1247  mov eax, dword ptr [ebp - 0x84] 
005d124d  sub esp, 0x10 
005d1250  mov ecx, esp 
005d1252  mov dword ptr [ecx], eax 
005d1254  mov eax, dword ptr [ebp - 0x80] 
005d1257  mov dword ptr [ecx + 4], eax 
005d125a  mov dword ptr [ebp - 0x7c], edx 
005d125d  mov edi, dword ptr [esi] 
005d125f  mov dword ptr [ecx + 8], edx 
005d1262  mov edx, dword ptr [ebp - 0x78] 
005d1265  push esi 
005d1266  mov dword ptr [ecx + 0xc], edx 
005d1269  call dword ptr [edi + 0x2b0] 
005d126f  test eax, eax 
005d1271  jge 0x5d1285 
005d1273  push 0x2b0 
005d1278  push 0x40d1d0 
005d127d  push esi 
005d127e  push eax 
005d127f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d1285  mov eax, dword ptr [0x5e05b0] 
005d128a  test eax, eax 
005d128c  jne 0x5d129e 
005d128e  push 0x5e05b0 
005d1293  push 0x40802c 
005d1298  call dword ptr [0x5ea460] __vbaNew2
005d129e  mov esi, dword ptr [0x5e05b0] 
005d12a4  sub esp, 0x10 
005d12a7  mov ecx, 0xa 
005d12ac  mov dword ptr [ebp - 0x84], ecx 
005d12b2  mov dword ptr [ebp - 0x94], ecx 
005d12b8  mov ebx, esp 
005d12ba  mov dword ptr [ebx], ecx 
005d12bc  mov ecx, dword ptr [ebp - 0x90] 
005d12c2  mov dword ptr [ebx + 4], ecx 
005d12c5  mov eax, 0x80020004 
005d12ca  mov dword ptr [ebx + 8], eax 
005d12cd  mov edx, eax 
005d12cf  mov dword ptr [ebp - 0x8c], eax 
005d12d5  mov eax, dword ptr [ebp - 0x88] 
005d12db  mov dword ptr [ebx + 0xc], eax 
005d12de  mov eax, dword ptr [ebp - 0x84] 
005d12e4  sub esp, 0x10 
005d12e7  mov ecx, esp 
005d12e9  mov dword ptr [ecx], eax 
005d12eb  mov eax, dword ptr [ebp - 0x80] 
005d12ee  mov dword ptr [ecx + 4], eax 
005d12f1  mov dword ptr [ebp - 0x7c], edx 
005d12f4  mov edi, dword ptr [esi] 
005d12f6  mov dword ptr [ecx + 8], edx 
005d12f9  mov edx, dword ptr [ebp - 0x78] 
005d12fc  push esi 
005d12fd  mov dword ptr [ecx + 0xc], edx 
005d1300  call dword ptr [edi + 0x2b0] 
005d1306  test eax, eax 
005d1308  jge 0x5d131c 
005d130a  push 0x2b0 
005d130f  push 0x40d1d0 
005d1314  push esi 
005d1315  push eax 
005d1316  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d131c  mov eax, dword ptr [0x5e0588] 
005d1321  test eax, eax 
005d1323  jne 0x5d1335 
005d1325  push 0x5e0588 
005d132a  push 0x4090f8 
005d132f  call dword ptr [0x5ea460] __vbaNew2
005d1335  mov esi, dword ptr [0x5e0588] 
005d133b  mov eax, dword ptr [esi] 
005d133d  push -1 
005d133f  push esi 
005d1340  call dword ptr [eax + 0x94] 
005d1346  test eax, eax 
005d1348  jge 0x5d135c 
005d134a  push 0x94 
005d134f  push 0x40cc6c 
005d1354  push esi 
005d1355  push eax 
005d1356  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d135c  mov eax, dword ptr [0x5e0588] 
005d1361  test eax, eax 
005d1363  jne 0x5d1375 
005d1365  push 0x5e0588 
005d136a  push 0x4090f8 
005d136f  call dword ptr [0x5ea460] __vbaNew2
005d1375  mov esi, dword ptr [0x5e0588] 
005d137b  sub esp, 0x10 
005d137e  mov ecx, 0xa 
005d1383  mov dword ptr [ebp - 0x84], ecx 
005d1389  mov dword ptr [ebp - 0x94], ecx 
005d138f  mov ebx, esp 
005d1391  mov dword ptr [ebx], ecx 
005d1393  mov ecx, dword ptr [ebp - 0x90] 
005d1399  mov dword ptr [ebx + 4], ecx 
005d139c  mov eax, 0x80020004 
005d13a1  mov dword ptr [ebx + 8], eax 
005d13a4  mov edx, eax 
005d13a6  mov dword ptr [ebp - 0x8c], eax 
005d13ac  mov eax, dword ptr [ebp - 0x88] 
005d13b2  mov dword ptr [ebx + 0xc], eax 
005d13b5  mov eax, dword ptr [ebp - 0x84] 
005d13bb  sub esp, 0x10 
005d13be  mov ecx, esp 
005d13c0  mov dword ptr [ecx], eax 
005d13c2  mov eax, dword ptr [ebp - 0x80] 
005d13c5  mov dword ptr [ecx + 4], eax 
005d13c8  mov dword ptr [ebp - 0x7c], edx 
005d13cb  mov edi, dword ptr [esi] 
005d13cd  mov dword ptr [ecx + 8], edx 
005d13d0  mov edx, dword ptr [ebp - 0x78] 
005d13d3  push esi 
005d13d4  mov dword ptr [ecx + 0xc], edx 
005d13d7  call dword ptr [edi + 0x2b0] 
005d13dd  test eax, eax 
005d13df  jge 0x5d13f7 
005d13e1  mov edi, dword ptr [0x5ea324] 
005d13e7  push 0x2b0 
005d13ec  push 0x40cc6c 
005d13f1  push esi 
005d13f2  push eax 
005d13f3  call edi 
005d13f5  jmp 0x5d13fd 
005d13f7  mov edi, dword ptr [0x5ea324] 
005d13fd  mov eax, dword ptr [0x5e0574] 
005d1402  test eax, eax 
005d1404  jne 0x5d1416 
005d1406  push 0x5e0574 
005d140b  push 0x402f1c 
005d1410  call dword ptr [0x5ea460] __vbaNew2
005d1416  mov esi, dword ptr [0x5e0574] 
005d141c  mov eax, dword ptr [esi] 
005d141e  push esi 
005d141f  call dword ptr [eax + 0x6f8] 
005d1425  test eax, eax 
005d1427  jge 0x5d1437 
005d1429  push 0x6f8 
005d142e  push 0x40cbb8 
005d1433  push esi 
005d1434  push eax 
005d1435  call edi 
005d1437  mov eax, dword ptr [0x5e05d8] 
005d143c  test eax, eax 
005d143e  jne 0x5d1455 
005d1440  push 0x5e05d8 
005d1445  push 0x403f60 
005d144a  call dword ptr [0x5ea460] __vbaNew2
005d1450  mov eax, dword ptr [0x5e05d8] 
005d1455  mov ecx, dword ptr [eax] 
005d1457  push eax 
005d1458  call dword ptr [ecx + 0x300] 
005d145e  mov ebx, dword ptr [0x5ea358] 
005d1464  push eax 
005d1465  lea edx, [ebp - 0x1c] 
005d1468  push edx 
005d1469  call ebx 
005d146b  mov esi, eax 
005d146d  mov eax, dword ptr [esi] 
005d146f  push -1 
005d1471  push esi 
005d1472  call dword ptr [eax + 0x5c] 
005d1475  test eax, eax 
005d1477  jge 0x5d1484 
005d1479  push 0x5c 
005d147b  push 0x40e0fc 
005d1480  push esi 
005d1481  push eax 
005d1482  call edi 
005d1484  mov edi, dword ptr [0x5ea514] 
005d148a  lea ecx, [ebp - 0x1c] 
005d148d  call edi 
005d148f  mov eax, dword ptr [0x5e05d8] 
005d1494  test eax, eax 
005d1496  jne 0x5d14ad 
005d1498  push 0x5e05d8 
005d149d  push 0x403f60 
005d14a2  call dword ptr [0x5ea460] __vbaNew2
005d14a8  mov eax, dword ptr [0x5e05d8] 
005d14ad  mov ecx, dword ptr [eax] 
005d14af  push eax 
005d14b0  call dword ptr [ecx + 0x304] 
005d14b6  push eax 
005d14b7  lea edx, [ebp - 0x1c] 
005d14ba  push edx 
005d14bb  call ebx 
005d14bd  mov esi, eax 
005d14bf  mov eax, dword ptr [esi] 
005d14c1  push -1 
005d14c3  push esi 
005d14c4  call dword ptr [eax + 0x94] 
005d14ca  test eax, eax 
005d14cc  jge 0x5d14e4 
005d14ce  mov ebx, dword ptr [0x5ea324] 
005d14d4  push 0x94 
005d14d9  push 0x40d8e0 
005d14de  push esi 
005d14df  push eax 
005d14e0  call ebx 
005d14e2  jmp 0x5d14ea 
005d14e4  mov ebx, dword ptr [0x5ea324] 
005d14ea  lea ecx, [ebp - 0x1c] 
005d14ed  call edi 
005d14ef  mov eax, dword ptr [0x5e136c] 
005d14f4  test eax, eax 
005d14f6  jne 0x5d1508 
005d14f8  push 0x5e136c 
005d14fd  push 0x40c8e8 
005d1502  call dword ptr [0x5ea460] __vbaNew2
005d1508  mov esi, dword ptr [0x5e136c] 
005d150e  mov ecx, dword ptr [esi] 
005d1510  lea edx, [ebp - 0x1c] 
005d1513  push edx 
005d1514  push esi 
005d1515  call dword ptr [ecx + 0x18] 
005d1518  test eax, eax 
005d151a  jge 0x5d1527 
005d151c  push 0x18 
005d151e  push 0x40c8d8 
005d1523  push esi 
005d1524  push eax 
005d1525  call ebx 
005d1527  mov eax, dword ptr [ebp - 0x1c] 
005d152a  mov ecx, dword ptr [eax] 
005d152c  push 0 
005d152e  push eax 
005d152f  mov esi, eax 
005d1531  call dword ptr [ecx + 0x7c] 
005d1534  test eax, eax 
005d1536  jge 0x5d1543 
005d1538  push 0x7c 
005d153a  push 0x40d900 
005d153f  push esi 
005d1540  push eax 
005d1541  call ebx 
005d1543  lea ecx, [ebp - 0x1c] 
005d1546  call edi 
005d1548  mov edi, dword ptr [0x5ea358] 
005d154e  xor ebx, ebx 
005d1550  cmp dword ptr [ebp + 0xc], 0xb 
005d1554  jne 0x5d16ae 
005d155a  cmp dword ptr [ebp + 0x10], 1 
005d155e  jne 0x5d163f 
005d1564  cmp dword ptr [0x5e05c4], ebx 
005d156a  jne 0x5d157c 
005d156c  push 0x5e05c4 
005d1571  push 0x4030dc 
005d1576  call dword ptr [0x5ea460] __vbaNew2
005d157c  mov esi, dword ptr [0x5e05c4] 
005d1582  sub esp, 0x10 
005d1585  mov ecx, 0xa 
005d158a  mov dword ptr [ebp - 0x84], ecx 
005d1590  mov dword ptr [ebp - 0x94], ecx 
005d1596  mov ebx, esp 
005d1598  mov dword ptr [ebx], ecx 
005d159a  mov ecx, dword ptr [ebp - 0x90] 
005d15a0  mov dword ptr [ebx + 4], ecx 
005d15a3  mov eax, 0x80020004 
005d15a8  mov dword ptr [ebx + 8], eax 
005d15ab  mov edx, eax 
005d15ad  mov dword ptr [ebp - 0x8c], eax 
005d15b3  mov eax, dword ptr [ebp - 0x88] 
005d15b9  mov dword ptr [ebx + 0xc], eax 
005d15bc  mov eax, dword ptr [ebp - 0x84] 
005d15c2  sub esp, 0x10 
005d15c5  mov ecx, esp 
005d15c7  mov dword ptr [ecx], eax 
005d15c9  mov eax, dword ptr [ebp - 0x80] 
005d15cc  mov dword ptr [ecx + 4], eax 
005d15cf  mov dword ptr [ebp - 0x7c], edx 
005d15d2  mov edi, dword ptr [esi] 
005d15d4  mov dword ptr [ecx + 8], edx 
005d15d7  mov edx, dword ptr [ebp - 0x78] 
005d15da  push esi 
005d15db  mov dword ptr [ecx + 0xc], edx 
005d15de  call dword ptr [edi + 0x2b0] 
005d15e4  xor ebx, ebx 
005d15e6  cmp eax, ebx 
005d15e8  jge 0x5d15fc 
005d15ea  push 0x2b0 
005d15ef  push 0x40d7d4 
005d15f4  push esi 
005d15f5  push eax 
005d15f6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d15fc  cmp dword ptr [0x5e0588], ebx 
005d1602  jne 0x5d1614 
005d1604  push 0x5e0588 
005d1609  push 0x4090f8 
005d160e  call dword ptr [0x5ea460] __vbaNew2
005d1614  mov esi, dword ptr [0x5e0588] 
005d161a  mov eax, dword ptr [esi] 
005d161c  push esi 
005d161d  call dword ptr [eax + 0x2a8] 
005d1623  cmp eax, ebx 
005d1625  jge 0x5d1639 
005d1627  push 0x2a8 
005d162c  push 0x40cc6c 
005d1631  push esi 
005d1632  push eax 
005d1633  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d1639  mov edi, dword ptr [0x5ea358] 
005d163f  cmp dword ptr [ebp + 0x10], ebx 
005d1642  jne 0x5d16ae 
005d1644  cmp dword ptr [0x5e136c], ebx 
005d164a  jne 0x5d165c 
005d164c  push 0x5e136c 
005d1651  push 0x40c8e8 
005d1656  call dword ptr [0x5ea460] __vbaNew2
005d165c  cmp dword ptr [0x5e05c4], ebx 
005d1662  mov esi, dword ptr [0x5e136c] 
005d1668  jne 0x5d167a 
005d166a  push 0x5e05c4 
005d166f  push 0x4030dc 
005d1674  call dword ptr [0x5ea460] __vbaNew2
005d167a  mov ecx, dword ptr [0x5e05c4] 
005d1680  mov ebx, dword ptr [esi] 
005d1682  push ecx 
005d1683  lea edx, [ebp - 0x1c] 
005d1686  push edx 
005d1687  call dword ptr [0x5ea364] __vbaObjSetAddref
005d168d  push eax 
005d168e  push esi 
005d168f  call dword ptr [ebx + 0x10] 
005d1692  test eax, eax 
005d1694  jge 0x5d16a5 
005d1696  push 0x10 
005d1698  push 0x40c8d8 
005d169d  push esi 
005d169e  push eax 
005d169f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d16a5  lea ecx, [ebp - 0x1c] 
005d16a8  call dword ptr [0x5ea514] __vbaFreeObj
005d16ae  cmp dword ptr [ebp + 0xc], 0xc 
005d16b2  jne 0x5d2446 
005d16b8  mov eax, dword ptr [ebp + 0x10] 
005d16bb  cmp eax, 3 
005d16be  ja 0x5d2446 
005d16c4  jmp dword ptr [eax*4 + 0x5d24e0] 
005d16cb  mov ebx, dword ptr [ebp + 8] 
005d16ce  mov esi, dword ptr [0x5ea2cc] 
005d16d4  lea edx, [ebp - 0x84] 
005d16da  lea ecx, [ebx + 0x34] 
005d16dd  mov dword ptr [ebp - 0x7c], 0xffffffff 
005d16e4  mov dword ptr [ebp - 0x84], 0xb 
005d16ee  call esi 
005d16f0  lea edx, [ebp - 0x84] 
005d16f6  lea ecx, [ebx + 0x44] 
005d16f9  mov dword ptr [ebp - 0x7c], 0xffffffff 
005d1700  mov dword ptr [ebp - 0x84], 0xb 
005d170a  call esi 
005d170c  mov eax, dword ptr [0x5e0600] 
005d1711  test eax, eax 
005d1713  jne 0x5d172a 
005d1715  push 0x5e0600 
005d171a  push 0x40a204 
005d171f  call dword ptr [0x5ea460] __vbaNew2
005d1725  mov eax, dword ptr [0x5e0600] 
005d172a  mov ecx, dword ptr [eax] 
005d172c  push eax 
005d172d  call dword ptr [ecx + 0x340] 
005d1733  push eax 
005d1734  lea edx, [ebp - 0x30] 
005d1737  push edx 
005d1738  call edi 
005d173a  mov ebx, eax 
005d173c  mov eax, dword ptr [0x5e0600] 
005d1741  test eax, eax 
005d1743  jne 0x5d175a 
005d1745  push 0x5e0600 
005d174a  push 0x40a204 
005d174f  call dword ptr [0x5ea460] __vbaNew2
005d1755  mov eax, dword ptr [0x5e0600] 
005d175a  mov ecx, dword ptr [eax] 
005d175c  push 0x40c928 
005d1761  push 0 
005d1763  push 4 
005d1765  push eax 
005d1766  call dword ptr [ecx + 0x3bc] 
005d176c  push eax 
005d176d  lea edx, [ebp - 0x1c] 
005d1770  push edx 
005d1771  call edi 
005d1773  push eax 
005d1774  lea eax, [ebp - 0x44] 
005d1777  push eax 
005d1778  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d177e  add esp, 0x10 
005d1781  push eax 
005d1782  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d1788  push eax 
005d1789  lea ecx, [ebp - 0x20] 
005d178c  push ecx 
005d178d  call edi 
005d178f  mov esi, eax 
005d1791  lea eax, [ebp - 0x24] 
005d1794  push eax 
005d1795  lea ecx, [ebp - 0x54] 
005d1798  push ecx 
005d1799  mov dword ptr [ebp - 0x4c], 8 
005d17a0  mov dword ptr [ebp - 0x54], 2 
005d17a7  mov edx, dword ptr [esi] 
005d17a9  push esi 
005d17aa  call dword ptr [edx + 0x24] 
005d17ad  test eax, eax 
005d17af  jge 0x5d17c0 
005d17b1  push 0x24 
005d17b3  push 0x40c928 
005d17b8  push esi 
005d17b9  push eax 
005d17ba  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d17c0  mov eax, dword ptr [ebp - 0x24] 
005d17c3  mov edx, dword ptr [eax] 
005d17c5  lea ecx, [ebp - 0x28] 
005d17c8  push ecx 
005d17c9  push eax 
005d17ca  mov esi, eax 
005d17cc  call dword ptr [edx + 0x34] 
005d17cf  test eax, eax 
005d17d1  jge 0x5d17e2 
005d17d3  push 0x34 
005d17d5  push 0x40c970 
005d17da  push esi 
005d17db  push eax 
005d17dc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d17e2  mov eax, dword ptr [ebp - 0x28] 
005d17e5  push eax 
005d17e6  lea edx, [ebp - 0x2c] 
005d17e9  mov dword ptr [ebp - 0x28], 0 
005d17f0  mov esi, dword ptr [ebx] 
005d17f2  push edx 
005d17f3  call edi 
005d17f5  push eax 
005d17f6  push ebx 
005d17f7  call dword ptr [esi + 0x5c] 
005d17fa  test eax, eax 
005d17fc  jge 0x5d180d 
005d17fe  push 0x5c 
005d1800  push 0x40c980 
005d1805  push ebx 
005d1806  push eax 
005d1807  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d180d  lea eax, [ebp - 0x30] 
005d1810  push eax 
005d1811  lea ecx, [ebp - 0x2c] 
005d1814  push ecx 
005d1815  lea edx, [ebp - 0x24] 
005d1818  push edx 
005d1819  lea eax, [ebp - 0x20] 
005d181c  push eax 
005d181d  lea ecx, [ebp - 0x1c] 
005d1820  push ecx 
005d1821  push 5 
005d1823  call dword ptr [0x5ea300] __vbaFreeObjList
005d1829  add esp, 0x18 
005d182c  lea edx, [ebp - 0x54] 
005d182f  push edx 
005d1830  lea eax, [ebp - 0x44] 
005d1833  push eax 
005d1834  push 2 
005d1836  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d183c  mov eax, dword ptr [0x5e0600] 
005d1841  add esp, 0xc 
005d1844  test eax, eax 
005d1846  jne 0x5d185d 
005d1848  push 0x5e0600 
005d184d  push 0x40a204 
005d1852  call dword ptr [0x5ea460] __vbaNew2
005d1858  mov eax, dword ptr [0x5e0600] 
005d185d  mov ecx, dword ptr [eax] 
005d185f  push eax 
005d1860  call dword ptr [ecx + 0x33c] 
005d1866  push eax 
005d1867  lea edx, [ebp - 0x30] 
005d186a  push edx 
005d186b  call edi 
005d186d  mov ebx, eax 
005d186f  mov eax, dword ptr [0x5e0600] 
005d1874  test eax, eax 
005d1876  jne 0x5d188d 
005d1878  push 0x5e0600 
005d187d  push 0x40a204 
005d1882  call dword ptr [0x5ea460] __vbaNew2
005d1888  mov eax, dword ptr [0x5e0600] 
005d188d  mov ecx, dword ptr [eax] 
005d188f  push 0x40c928 
005d1894  push 0 
005d1896  push 4 
005d1898  push eax 
005d1899  call dword ptr [ecx + 0x3b8] 
005d189f  push eax 
005d18a0  lea edx, [ebp - 0x1c] 
005d18a3  push edx 
005d18a4  call edi 
005d18a6  push eax 
005d18a7  lea eax, [ebp - 0x44] 
005d18aa  push eax 
005d18ab  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d18b1  add esp, 0x10 
005d18b4  push eax 
005d18b5  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d18bb  push eax 
005d18bc  lea ecx, [ebp - 0x20] 
005d18bf  push ecx 
005d18c0  call edi 
005d18c2  mov esi, eax 
005d18c4  lea eax, [ebp - 0x24] 
005d18c7  push eax 
005d18c8  lea ecx, [ebp - 0x54] 
005d18cb  push ecx 
005d18cc  mov dword ptr [ebp - 0x4c], 8 
005d18d3  mov dword ptr [ebp - 0x54], 2 
005d18da  mov edx, dword ptr [esi] 
005d18dc  push esi 
005d18dd  call dword ptr [edx + 0x24] 
005d18e0  test eax, eax 
005d18e2  jge 0x5d18f3 
005d18e4  push 0x24 
005d18e6  push 0x40c928 
005d18eb  push esi 
005d18ec  push eax 
005d18ed  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d18f3  mov eax, dword ptr [ebp - 0x24] 
005d18f6  mov edx, dword ptr [eax] 
005d18f8  lea ecx, [ebp - 0x28] 
005d18fb  push ecx 
005d18fc  push eax 
005d18fd  mov esi, eax 
005d18ff  call dword ptr [edx + 0x34] 
005d1902  test eax, eax 
005d1904  jge 0x5d1915 
005d1906  push 0x34 
005d1908  push 0x40c970 
005d190d  push esi 
005d190e  push eax 
005d190f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d1915  mov eax, dword ptr [ebp - 0x28] 
005d1918  push eax 
005d1919  lea edx, [ebp - 0x2c] 
005d191c  mov dword ptr [ebp - 0x28], 0 
005d1923  mov esi, dword ptr [ebx] 
005d1925  push edx 
005d1926  call edi 
005d1928  push eax 
005d1929  push ebx 
005d192a  call dword ptr [esi + 0x5c] 
005d192d  test eax, eax 
005d192f  jge 0x5d1940 
005d1931  push 0x5c 
005d1933  push 0x40c980 
005d1938  push ebx 
005d1939  push eax 
005d193a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d1940  lea eax, [ebp - 0x30] 
005d1943  push eax 
005d1944  lea ecx, [ebp - 0x2c] 
005d1947  push ecx 
005d1948  lea edx, [ebp - 0x24] 
005d194b  push edx 
005d194c  lea eax, [ebp - 0x20] 
005d194f  push eax 
005d1950  lea ecx, [ebp - 0x1c] 
005d1953  push ecx 
005d1954  push 5 
005d1956  call dword ptr [0x5ea300] __vbaFreeObjList
005d195c  add esp, 0x18 
005d195f  lea edx, [ebp - 0x54] 
005d1962  push edx 
005d1963  lea eax, [ebp - 0x44] 
005d1966  push eax 
005d1967  push 2 
005d1969  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d196f  mov eax, dword ptr [0x5e0600] 
005d1974  add esp, 0xc 
005d1977  test eax, eax 
005d1979  jne 0x5d1990 
005d197b  push 0x5e0600 
005d1980  push 0x40a204 
005d1985  call dword ptr [0x5ea460] __vbaNew2
005d198b  mov eax, dword ptr [0x5e0600] 
005d1990  mov ecx, dword ptr [eax] 
005d1992  push eax 
005d1993  call dword ptr [ecx + 0x340] 
005d1999  push eax 
005d199a  lea edx, [ebp - 0x1c] 
005d199d  push edx 
005d199e  call edi 
005d19a0  mov esi, eax 
005d19a2  mov eax, dword ptr [esi] 
005d19a4  push 0 
005d19a6  push esi 
005d19a7  call dword ptr [eax + 0x84] 
005d19ad  test eax, eax 
005d19af  jge 0x5d19c3 
005d19b1  push 0x84 
005d19b6  push 0x40c980 
005d19bb  push esi 
005d19bc  push eax 
005d19bd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d19c3  mov ebx, dword ptr [0x5ea514] 
005d19c9  lea ecx, [ebp - 0x1c] 
005d19cc  call ebx 
005d19ce  mov eax, dword ptr [0x5e0600] 
005d19d3  test eax, eax 
005d19d5  jne 0x5d19ec 
005d19d7  push 0x5e0600 
005d19dc  push 0x40a204 
005d19e1  call dword ptr [0x5ea460] __vbaNew2
005d19e7  mov eax, dword ptr [0x5e0600] 
005d19ec  mov ecx, dword ptr [eax] 
005d19ee  push eax 
005d19ef  call dword ptr [ecx + 0x33c] 
005d19f5  push eax 
005d19f6  lea edx, [ebp - 0x1c] 
005d19f9  push edx 
005d19fa  call edi 
005d19fc  mov esi, eax 
005d19fe  mov eax, dword ptr [esi] 
005d1a00  push 0 
005d1a02  push esi 
005d1a03  call dword ptr [eax + 0x84] 
005d1a09  test eax, eax 
005d1a0b  jge 0x5d1a1f 
005d1a0d  push 0x84 
005d1a12  push 0x40c980 
005d1a17  push esi 
005d1a18  push eax 
005d1a19  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d1a1f  lea ecx, [ebp - 0x1c] 
005d1a22  call ebx 
005d1a24  jmp 0x5d2446 
005d1a29  mov ebx, dword ptr [ebp + 8] 
005d1a2c  mov esi, dword ptr [0x5ea2cc] 
005d1a32  lea edx, [ebp - 0x84] 
005d1a38  lea ecx, [ebx + 0x34] 
005d1a3b  mov dword ptr [ebp - 0x7c], 0 
005d1a42  mov dword ptr [ebp - 0x84], 0xb 
005d1a4c  call esi 
005d1a4e  lea edx, [ebp - 0x84] 
005d1a54  lea ecx, [ebx + 0x44] 
005d1a57  mov dword ptr [ebp - 0x7c], 0xffffffff 
005d1a5e  mov dword ptr [ebp - 0x84], 0xb 
005d1a68  call esi 
005d1a6a  mov eax, dword ptr [0x5e0600] 
005d1a6f  test eax, eax 
005d1a71  jne 0x5d1a88 
005d1a73  push 0x5e0600 
005d1a78  push 0x40a204 
005d1a7d  call dword ptr [0x5ea460] __vbaNew2
005d1a83  mov eax, dword ptr [0x5e0600] 
005d1a88  mov ecx, dword ptr [eax] 
005d1a8a  push eax 
005d1a8b  call dword ptr [ecx + 0x340] 
005d1a91  push eax 
005d1a92  lea edx, [ebp - 0x1c] 
005d1a95  push edx 
005d1a96  call edi 
005d1a98  mov esi, eax 
005d1a9a  mov eax, dword ptr [esi] 
005d1a9c  push -1 
005d1a9e  push esi 
005d1a9f  call dword ptr [eax + 0x84] 
005d1aa5  test eax, eax 
005d1aa7  jge 0x5d1abb 
005d1aa9  push 0x84 
005d1aae  push 0x40c980 
005d1ab3  push esi 
005d1ab4  push eax 
005d1ab5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d1abb  lea ecx, [ebp - 0x1c] 
005d1abe  call dword ptr [0x5ea514] __vbaFreeObj
005d1ac4  mov eax, dword ptr [0x5e0600] 
005d1ac9  test eax, eax 
005d1acb  jne 0x5d1ae2 
005d1acd  push 0x5e0600 
005d1ad2  push 0x40a204 
005d1ad7  call dword ptr [0x5ea460] __vbaNew2
005d1add  mov eax, dword ptr [0x5e0600] 
005d1ae2  mov ecx, dword ptr [eax] 
005d1ae4  push eax 
005d1ae5  call dword ptr [ecx + 0x340] 
005d1aeb  push eax 
005d1aec  lea edx, [ebp - 0x30] 
005d1aef  push edx 
005d1af0  call edi 
005d1af2  mov ebx, eax 
005d1af4  mov eax, dword ptr [0x5e0600] 
005d1af9  test eax, eax 
005d1afb  jne 0x5d1b12 
005d1afd  push 0x5e0600 
005d1b02  push 0x40a204 
005d1b07  call dword ptr [0x5ea460] __vbaNew2
005d1b0d  mov eax, dword ptr [0x5e0600] 
005d1b12  mov ecx, dword ptr [eax] 
005d1b14  push 0x40c928 
005d1b19  push 0 
005d1b1b  push 4 
005d1b1d  push eax 
005d1b1e  call dword ptr [ecx + 0x3bc] 
005d1b24  push eax 
005d1b25  lea edx, [ebp - 0x1c] 
005d1b28  push edx 
005d1b29  call edi 
005d1b2b  push eax 
005d1b2c  lea eax, [ebp - 0x44] 
005d1b2f  push eax 
005d1b30  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d1b36  add esp, 0x10 
005d1b39  push eax 
005d1b3a  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d1b40  push eax 
005d1b41  lea ecx, [ebp - 0x20] 
005d1b44  push ecx 
005d1b45  call edi 
005d1b47  mov esi, eax 
005d1b49  lea eax, [ebp - 0x24] 
005d1b4c  push eax 
005d1b4d  lea ecx, [ebp - 0x54] 
005d1b50  push ecx 
005d1b51  mov dword ptr [ebp - 0x4c], 1 
005d1b58  mov dword ptr [ebp - 0x54], 2 
005d1b5f  mov edx, dword ptr [esi] 
005d1b61  push esi 
005d1b62  call dword ptr [edx + 0x24] 
005d1b65  test eax, eax 
005d1b67  jge 0x5d1b78 
005d1b69  push 0x24 
005d1b6b  push 0x40c928 
005d1b70  push esi 
005d1b71  push eax 
005d1b72  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d1b78  mov eax, dword ptr [ebp - 0x24] 
005d1b7b  mov edx, dword ptr [eax] 
005d1b7d  lea ecx, [ebp - 0x28] 
005d1b80  push ecx 
005d1b81  push eax 
005d1b82  mov esi, eax 
005d1b84  call dword ptr [edx + 0x34] 
005d1b87  test eax, eax 
005d1b89  jge 0x5d1b9a 
005d1b8b  push 0x34 
005d1b8d  push 0x40c970 
005d1b92  push esi 
005d1b93  push eax 
005d1b94  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d1b9a  mov eax, dword ptr [ebp - 0x28] 
005d1b9d  push eax 
005d1b9e  lea edx, [ebp - 0x2c] 
005d1ba1  mov dword ptr [ebp - 0x28], 0 
005d1ba8  mov esi, dword ptr [ebx] 
005d1baa  push edx 
005d1bab  call edi 
005d1bad  push eax 
005d1bae  push ebx 
005d1baf  call dword ptr [esi + 0x5c] 
005d1bb2  test eax, eax 
005d1bb4  jge 0x5d1bc5 
005d1bb6  push 0x5c 
005d1bb8  push 0x40c980 
005d1bbd  push ebx 
005d1bbe  push eax 
005d1bbf  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d1bc5  lea eax, [ebp - 0x30] 
005d1bc8  push eax 
005d1bc9  lea ecx, [ebp - 0x2c] 
005d1bcc  push ecx 
005d1bcd  lea edx, [ebp - 0x24] 
005d1bd0  push edx 
005d1bd1  lea eax, [ebp - 0x20] 
005d1bd4  push eax 
005d1bd5  lea ecx, [ebp - 0x1c] 
005d1bd8  push ecx 
005d1bd9  push 5 
005d1bdb  call dword ptr [0x5ea300] __vbaFreeObjList
005d1be1  add esp, 0x18 
005d1be4  lea edx, [ebp - 0x54] 
005d1be7  push edx 
005d1be8  lea eax, [ebp - 0x44] 
005d1beb  push eax 
005d1bec  push 2 
005d1bee  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d1bf4  mov eax, dword ptr [0x5e0600] 
005d1bf9  add esp, 0xc 
005d1bfc  test eax, eax 
005d1bfe  jne 0x5d1c15 
005d1c00  push 0x5e0600 
005d1c05  push 0x40a204 
005d1c0a  call dword ptr [0x5ea460] __vbaNew2
005d1c10  mov eax, dword ptr [0x5e0600] 
005d1c15  mov ecx, dword ptr [eax] 
005d1c17  push eax 
005d1c18  call dword ptr [ecx + 0x33c] 
005d1c1e  push eax 
005d1c1f  lea edx, [ebp - 0x30] 
005d1c22  push edx 
005d1c23  call edi 
005d1c25  mov ebx, eax 
005d1c27  mov eax, dword ptr [0x5e0600] 
005d1c2c  test eax, eax 
005d1c2e  jne 0x5d1c45 
005d1c30  push 0x5e0600 
005d1c35  push 0x40a204 
005d1c3a  call dword ptr [0x5ea460] __vbaNew2
005d1c40  mov eax, dword ptr [0x5e0600] 
005d1c45  mov ecx, dword ptr [eax] 
005d1c47  push 0x40c928 
005d1c4c  push 0 
005d1c4e  push 4 
005d1c50  push eax 
005d1c51  call dword ptr [ecx + 0x3b8] 
005d1c57  push eax 
005d1c58  lea edx, [ebp - 0x1c] 
005d1c5b  push edx 
005d1c5c  call edi 
005d1c5e  push eax 
005d1c5f  lea eax, [ebp - 0x44] 
005d1c62  push eax 
005d1c63  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d1c69  add esp, 0x10 
005d1c6c  push eax 
005d1c6d  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d1c73  push eax 
005d1c74  lea ecx, [ebp - 0x20] 
005d1c77  push ecx 
005d1c78  call edi 
005d1c7a  mov esi, eax 
005d1c7c  lea eax, [ebp - 0x24] 
005d1c7f  push eax 
005d1c80  lea ecx, [ebp - 0x54] 
005d1c83  push ecx 
005d1c84  mov dword ptr [ebp - 0x4c], 8 
005d1c8b  mov dword ptr [ebp - 0x54], 2 
005d1c92  mov edx, dword ptr [esi] 
005d1c94  push esi 
005d1c95  call dword ptr [edx + 0x24] 
005d1c98  test eax, eax 
005d1c9a  jge 0x5d1cab 
005d1c9c  push 0x24 
005d1c9e  push 0x40c928 
005d1ca3  push esi 
005d1ca4  push eax 
005d1ca5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d1cab  mov eax, dword ptr [ebp - 0x24] 
005d1cae  mov edx, dword ptr [eax] 
005d1cb0  lea ecx, [ebp - 0x28] 
005d1cb3  push ecx 
005d1cb4  push eax 
005d1cb5  mov esi, eax 
005d1cb7  call dword ptr [edx + 0x34] 
005d1cba  test eax, eax 
005d1cbc  jge 0x5d1ccd 
005d1cbe  push 0x34 
005d1cc0  push 0x40c970 
005d1cc5  push esi 
005d1cc6  push eax 
005d1cc7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d1ccd  mov eax, dword ptr [ebp - 0x28] 
005d1cd0  push eax 
005d1cd1  lea edx, [ebp - 0x2c] 
005d1cd4  mov dword ptr [ebp - 0x28], 0 
005d1cdb  mov esi, dword ptr [ebx] 
005d1cdd  push edx 
005d1cde  call edi 
005d1ce0  push eax 
005d1ce1  push ebx 
005d1ce2  call dword ptr [esi + 0x5c] 
005d1ce5  test eax, eax 
005d1ce7  jge 0x5d1cf8 
005d1ce9  push 0x5c 
005d1ceb  push 0x40c980 
005d1cf0  push ebx 
005d1cf1  push eax 
005d1cf2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d1cf8  lea eax, [ebp - 0x30] 
005d1cfb  push eax 
005d1cfc  lea ecx, [ebp - 0x2c] 
005d1cff  push ecx 
005d1d00  lea edx, [ebp - 0x24] 
005d1d03  push edx 
005d1d04  lea eax, [ebp - 0x20] 
005d1d07  push eax 
005d1d08  lea ecx, [ebp - 0x1c] 
005d1d0b  push ecx 
005d1d0c  push 5 
005d1d0e  call dword ptr [0x5ea300] __vbaFreeObjList
005d1d14  add esp, 0x18 
005d1d17  lea edx, [ebp - 0x54] 
005d1d1a  push edx 
005d1d1b  lea eax, [ebp - 0x44] 
005d1d1e  push eax 
005d1d1f  push 2 
005d1d21  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d1d27  mov eax, dword ptr [0x5e0600] 
005d1d2c  add esp, 0xc 
005d1d2f  test eax, eax 
005d1d31  jne 0x5d1d48 
005d1d33  push 0x5e0600 
005d1d38  push 0x40a204 
005d1d3d  call dword ptr [0x5ea460] __vbaNew2
005d1d43  mov eax, dword ptr [0x5e0600] 
005d1d48  mov ecx, dword ptr [eax] 
005d1d4a  push eax 
005d1d4b  call dword ptr [ecx + 0x33c] 
005d1d51  push eax 
005d1d52  lea edx, [ebp - 0x1c] 
005d1d55  push edx 
005d1d56  call edi 
005d1d58  mov esi, eax 
005d1d5a  mov eax, dword ptr [esi] 
005d1d5c  push 0 
005d1d5e  push esi 
005d1d5f  call dword ptr [eax + 0x84] 
005d1d65  test eax, eax 
005d1d67  jge 0x5d20df 
005d1d6d  push 0x84 
005d1d72  push 0x40c980 
005d1d77  push esi 
005d1d78  push eax 
005d1d79  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d1d7f  lea ecx, [ebp - 0x1c] 
005d1d82  call dword ptr [0x5ea514] __vbaFreeObj
005d1d88  jmp 0x5d2446 
005d1d8d  mov ebx, dword ptr [ebp + 8] 
005d1d90  mov esi, dword ptr [0x5ea2cc] 
005d1d96  lea edx, [ebp - 0x84] 
005d1d9c  lea ecx, [ebx + 0x34] 
005d1d9f  mov dword ptr [ebp - 0x7c], 0xffffffff 
005d1da6  mov dword ptr [ebp - 0x84], 0xb 
005d1db0  call esi 
005d1db2  lea edx, [ebp - 0x84] 
005d1db8  lea ecx, [ebx + 0x44] 
005d1dbb  mov dword ptr [ebp - 0x7c], 0 
005d1dc2  mov dword ptr [ebp - 0x84], 0xb 
005d1dcc  call esi 
005d1dce  mov eax, dword ptr [0x5e0600] 
005d1dd3  test eax, eax 
005d1dd5  jne 0x5d1dec 
005d1dd7  push 0x5e0600 
005d1ddc  push 0x40a204 
005d1de1  call dword ptr [0x5ea460] __vbaNew2
005d1de7  mov eax, dword ptr [0x5e0600] 
005d1dec  mov ecx, dword ptr [eax] 
005d1dee  push eax 
005d1def  call dword ptr [ecx + 0x33c] 
005d1df5  push eax 
005d1df6  lea edx, [ebp - 0x1c] 
005d1df9  push edx 
005d1dfa  call edi 
005d1dfc  mov esi, eax 
005d1dfe  mov eax, dword ptr [esi] 
005d1e00  push -1 
005d1e02  push esi 
005d1e03  call dword ptr [eax + 0x84] 
005d1e09  test eax, eax 
005d1e0b  jge 0x5d1e1f 
005d1e0d  push 0x84 
005d1e12  push 0x40c980 
005d1e17  push esi 
005d1e18  push eax 
005d1e19  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d1e1f  lea ecx, [ebp - 0x1c] 
005d1e22  call dword ptr [0x5ea514] __vbaFreeObj
005d1e28  mov eax, dword ptr [0x5e0600] 
005d1e2d  test eax, eax 
005d1e2f  jne 0x5d1e46 
005d1e31  push 0x5e0600 
005d1e36  push 0x40a204 
005d1e3b  call dword ptr [0x5ea460] __vbaNew2
005d1e41  mov eax, dword ptr [0x5e0600] 
005d1e46  mov ecx, dword ptr [eax] 
005d1e48  push eax 
005d1e49  call dword ptr [ecx + 0x340] 
005d1e4f  push eax 
005d1e50  lea edx, [ebp - 0x30] 
005d1e53  push edx 
005d1e54  call edi 
005d1e56  mov ebx, eax 
005d1e58  mov eax, dword ptr [0x5e0600] 
005d1e5d  test eax, eax 
005d1e5f  jne 0x5d1e76 
005d1e61  push 0x5e0600 
005d1e66  push 0x40a204 
005d1e6b  call dword ptr [0x5ea460] __vbaNew2
005d1e71  mov eax, dword ptr [0x5e0600] 
005d1e76  mov ecx, dword ptr [eax] 
005d1e78  push 0x40c928 
005d1e7d  push 0 
005d1e7f  push 4 
005d1e81  push eax 
005d1e82  call dword ptr [ecx + 0x3bc] 
005d1e88  push eax 
005d1e89  lea edx, [ebp - 0x1c] 
005d1e8c  push edx 
005d1e8d  call edi 
005d1e8f  push eax 
005d1e90  lea eax, [ebp - 0x44] 
005d1e93  push eax 
005d1e94  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d1e9a  add esp, 0x10 
005d1e9d  push eax 
005d1e9e  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d1ea4  push eax 
005d1ea5  lea ecx, [ebp - 0x20] 
005d1ea8  push ecx 
005d1ea9  call edi 
005d1eab  mov esi, eax 
005d1ead  lea eax, [ebp - 0x24] 
005d1eb0  push eax 
005d1eb1  lea ecx, [ebp - 0x54] 
005d1eb4  push ecx 
005d1eb5  mov dword ptr [ebp - 0x4c], 8 
005d1ebc  mov dword ptr [ebp - 0x54], 2 
005d1ec3  mov edx, dword ptr [esi] 
005d1ec5  push esi 
005d1ec6  call dword ptr [edx + 0x24] 
005d1ec9  test eax, eax 
005d1ecb  jge 0x5d1edc 
005d1ecd  push 0x24 
005d1ecf  push 0x40c928 
005d1ed4  push esi 
005d1ed5  push eax 
005d1ed6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d1edc  mov eax, dword ptr [ebp - 0x24] 
005d1edf  mov edx, dword ptr [eax] 
005d1ee1  lea ecx, [ebp - 0x28] 
005d1ee4  push ecx 
005d1ee5  push eax 
005d1ee6  mov esi, eax 
005d1ee8  call dword ptr [edx + 0x34] 
005d1eeb  test eax, eax 
005d1eed  jge 0x5d1efe 
005d1eef  push 0x34 
005d1ef1  push 0x40c970 
005d1ef6  push esi 
005d1ef7  push eax 
005d1ef8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d1efe  mov eax, dword ptr [ebp - 0x28] 
005d1f01  push eax 
005d1f02  lea edx, [ebp - 0x2c] 
005d1f05  mov dword ptr [ebp - 0x28], 0 
005d1f0c  mov esi, dword ptr [ebx] 
005d1f0e  push edx 
005d1f0f  call edi 
005d1f11  push eax 
005d1f12  push ebx 
005d1f13  call dword ptr [esi + 0x5c] 
005d1f16  test eax, eax 
005d1f18  jge 0x5d1f29 
005d1f1a  push 0x5c 
005d1f1c  push 0x40c980 
005d1f21  push ebx 
005d1f22  push eax 
005d1f23  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d1f29  lea eax, [ebp - 0x30] 
005d1f2c  push eax 
005d1f2d  lea ecx, [ebp - 0x2c] 
005d1f30  push ecx 
005d1f31  lea edx, [ebp - 0x24] 
005d1f34  push edx 
005d1f35  lea eax, [ebp - 0x20] 
005d1f38  push eax 
005d1f39  lea ecx, [ebp - 0x1c] 
005d1f3c  push ecx 
005d1f3d  push 5 
005d1f3f  call dword ptr [0x5ea300] __vbaFreeObjList
005d1f45  add esp, 0x18 
005d1f48  lea edx, [ebp - 0x54] 
005d1f4b  push edx 
005d1f4c  lea eax, [ebp - 0x44] 
005d1f4f  push eax 
005d1f50  push 2 
005d1f52  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d1f58  mov eax, dword ptr [0x5e0600] 
005d1f5d  add esp, 0xc 
005d1f60  test eax, eax 
005d1f62  jne 0x5d1f79 
005d1f64  push 0x5e0600 
005d1f69  push 0x40a204 
005d1f6e  call dword ptr [0x5ea460] __vbaNew2
005d1f74  mov eax, dword ptr [0x5e0600] 
005d1f79  mov ecx, dword ptr [eax] 
005d1f7b  push eax 
005d1f7c  call dword ptr [ecx + 0x33c] 
005d1f82  push eax 
005d1f83  lea edx, [ebp - 0x30] 
005d1f86  push edx 
005d1f87  call edi 
005d1f89  mov ebx, eax 
005d1f8b  mov eax, dword ptr [0x5e0600] 
005d1f90  test eax, eax 
005d1f92  jne 0x5d1fa9 
005d1f94  push 0x5e0600 
005d1f99  push 0x40a204 
005d1f9e  call dword ptr [0x5ea460] __vbaNew2
005d1fa4  mov eax, dword ptr [0x5e0600] 
005d1fa9  mov ecx, dword ptr [eax] 
005d1fab  push 0x40c928 
005d1fb0  push 0 
005d1fb2  push 4 
005d1fb4  push eax 
005d1fb5  call dword ptr [ecx + 0x3b8] 
005d1fbb  push eax 
005d1fbc  lea edx, [ebp - 0x1c] 
005d1fbf  push edx 
005d1fc0  call edi 
005d1fc2  push eax 
005d1fc3  lea eax, [ebp - 0x44] 
005d1fc6  push eax 
005d1fc7  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d1fcd  add esp, 0x10 
005d1fd0  push eax 
005d1fd1  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d1fd7  push eax 
005d1fd8  lea ecx, [ebp - 0x20] 
005d1fdb  push ecx 
005d1fdc  call edi 
005d1fde  mov esi, eax 
005d1fe0  lea eax, [ebp - 0x24] 
005d1fe3  push eax 
005d1fe4  lea ecx, [ebp - 0x54] 
005d1fe7  push ecx 
005d1fe8  mov dword ptr [ebp - 0x4c], 1 
005d1fef  mov dword ptr [ebp - 0x54], 2 
005d1ff6  mov edx, dword ptr [esi] 
005d1ff8  push esi 
005d1ff9  call dword ptr [edx + 0x24] 
005d1ffc  test eax, eax 
005d1ffe  jge 0x5d200f 
005d2000  push 0x24 
005d2002  push 0x40c928 
005d2007  push esi 
005d2008  push eax 
005d2009  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d200f  mov eax, dword ptr [ebp - 0x24] 
005d2012  mov edx, dword ptr [eax] 
005d2014  lea ecx, [ebp - 0x28] 
005d2017  push ecx 
005d2018  push eax 
005d2019  mov esi, eax 
005d201b  call dword ptr [edx + 0x34] 
005d201e  test eax, eax 
005d2020  jge 0x5d2031 
005d2022  push 0x34 
005d2024  push 0x40c970 
005d2029  push esi 
005d202a  push eax 
005d202b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d2031  mov eax, dword ptr [ebp - 0x28] 
005d2034  push eax 
005d2035  lea edx, [ebp - 0x2c] 
005d2038  mov dword ptr [ebp - 0x28], 0 
005d203f  mov esi, dword ptr [ebx] 
005d2041  push edx 
005d2042  call edi 
005d2044  push eax 
005d2045  push ebx 
005d2046  call dword ptr [esi + 0x5c] 
005d2049  test eax, eax 
005d204b  jge 0x5d205c 
005d204d  push 0x5c 
005d204f  push 0x40c980 
005d2054  push ebx 
005d2055  push eax 
005d2056  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d205c  lea eax, [ebp - 0x30] 
005d205f  push eax 
005d2060  lea ecx, [ebp - 0x2c] 
005d2063  push ecx 
005d2064  lea edx, [ebp - 0x24] 
005d2067  push edx 
005d2068  lea eax, [ebp - 0x20] 
005d206b  push eax 
005d206c  lea ecx, [ebp - 0x1c] 
005d206f  push ecx 
005d2070  push 5 
005d2072  call dword ptr [0x5ea300] __vbaFreeObjList
005d2078  add esp, 0x18 
005d207b  lea edx, [ebp - 0x54] 
005d207e  push edx 
005d207f  lea eax, [ebp - 0x44] 
005d2082  push eax 
005d2083  push 2 
005d2085  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d208b  mov eax, dword ptr [0x5e0600] 
005d2090  add esp, 0xc 
005d2093  test eax, eax 
005d2095  jne 0x5d20ac 
005d2097  push 0x5e0600 
005d209c  push 0x40a204 
005d20a1  call dword ptr [0x5ea460] __vbaNew2
005d20a7  mov eax, dword ptr [0x5e0600] 
005d20ac  mov ecx, dword ptr [eax] 
005d20ae  push eax 
005d20af  call dword ptr [ecx + 0x340] 
005d20b5  push eax 
005d20b6  lea edx, [ebp - 0x1c] 
005d20b9  push edx 
005d20ba  call edi 
005d20bc  mov esi, eax 
005d20be  mov eax, dword ptr [esi] 
005d20c0  push 0 
005d20c2  push esi 
005d20c3  call dword ptr [eax + 0x84] 
005d20c9  test eax, eax 
005d20cb  jge 0x5d20df 
005d20cd  push 0x84 
005d20d2  push 0x40c980 
005d20d7  push esi 
005d20d8  push eax 
005d20d9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d20df  lea ecx, [ebp - 0x1c] 
005d20e2  call dword ptr [0x5ea514] __vbaFreeObj
005d20e8  jmp 0x5d2446 
005d20ed  mov ebx, dword ptr [ebp + 8] 
005d20f0  mov esi, dword ptr [0x5ea2cc] 
005d20f6  lea edx, [ebp - 0x84] 
005d20fc  lea ecx, [ebx + 0x34] 
005d20ff  mov dword ptr [ebp - 0x7c], 0 
005d2106  mov dword ptr [ebp - 0x84], 0xb 
005d2110  call esi 
005d2112  lea edx, [ebp - 0x84] 
005d2118  lea ecx, [ebx + 0x44] 
005d211b  mov dword ptr [ebp - 0x7c], 0 
005d2122  mov dword ptr [ebp - 0x84], 0xb 
005d212c  call esi 
005d212e  mov eax, dword ptr [0x5e0600] 
005d2133  test eax, eax 
005d2135  jne 0x5d214c 
005d2137  push 0x5e0600 
005d213c  push 0x40a204 
005d2141  call dword ptr [0x5ea460] __vbaNew2
005d2147  mov eax, dword ptr [0x5e0600] 
005d214c  mov ecx, dword ptr [eax] 
005d214e  push eax 
005d214f  call dword ptr [ecx + 0x340] 
005d2155  push eax 
005d2156  lea edx, [ebp - 0x1c] 
005d2159  push edx 
005d215a  call edi 
005d215c  mov esi, eax 
005d215e  mov eax, dword ptr [esi] 
005d2160  push -1 
005d2162  push esi 
005d2163  call dword ptr [eax + 0x84] 
005d2169  test eax, eax 
005d216b  jge 0x5d217f 
005d216d  push 0x84 
005d2172  push 0x40c980 
005d2177  push esi 
005d2178  push eax 
005d2179  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d217f  mov ebx, dword ptr [0x5ea514] 
005d2185  lea ecx, [ebp - 0x1c] 
005d2188  call ebx 
005d218a  mov eax, dword ptr [0x5e0600] 
005d218f  test eax, eax 
005d2191  jne 0x5d21a8 
005d2193  push 0x5e0600 
005d2198  push 0x40a204 
005d219d  call dword ptr [0x5ea460] __vbaNew2
005d21a3  mov eax, dword ptr [0x5e0600] 
005d21a8  mov ecx, dword ptr [eax] 
005d21aa  push eax 
005d21ab  call dword ptr [ecx + 0x33c] 
005d21b1  push eax 
005d21b2  lea edx, [ebp - 0x1c] 
005d21b5  push edx 
005d21b6  call edi 
005d21b8  mov esi, eax 
005d21ba  mov eax, dword ptr [esi] 
005d21bc  push -1 
005d21be  push esi 
005d21bf  call dword ptr [eax + 0x84] 
005d21c5  test eax, eax 
005d21c7  jge 0x5d21db 
005d21c9  push 0x84 
005d21ce  push 0x40c980 
005d21d3  push esi 
005d21d4  push eax 
005d21d5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d21db  lea ecx, [ebp - 0x1c] 
005d21de  call ebx 
005d21e0  mov eax, dword ptr [0x5e0600] 
005d21e5  test eax, eax 
005d21e7  jne 0x5d21fe 
005d21e9  push 0x5e0600 
005d21ee  push 0x40a204 
005d21f3  call dword ptr [0x5ea460] __vbaNew2
005d21f9  mov eax, dword ptr [0x5e0600] 
005d21fe  mov ecx, dword ptr [eax] 
005d2200  push eax 
005d2201  call dword ptr [ecx + 0x340] 
005d2207  push eax 
005d2208  lea edx, [ebp - 0x30] 
005d220b  push edx 
005d220c  call edi 
005d220e  mov ebx, eax 
005d2210  mov eax, dword ptr [0x5e0600] 
005d2215  test eax, eax 
005d2217  jne 0x5d222e 
005d2219  push 0x5e0600 
005d221e  push 0x40a204 
005d2223  call dword ptr [0x5ea460] __vbaNew2
005d2229  mov eax, dword ptr [0x5e0600] 
005d222e  mov ecx, dword ptr [eax] 
005d2230  push 0x40c928 
005d2235  push 0 
005d2237  push 4 
005d2239  push eax 
005d223a  call dword ptr [ecx + 0x3bc] 
005d2240  push eax 
005d2241  lea edx, [ebp - 0x1c] 
005d2244  push edx 
005d2245  call edi 
005d2247  push eax 
005d2248  lea eax, [ebp - 0x44] 
005d224b  push eax 
005d224c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d2252  add esp, 0x10 
005d2255  push eax 
005d2256  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d225c  push eax 
005d225d  lea ecx, [ebp - 0x20] 
005d2260  push ecx 
005d2261  call edi 
005d2263  mov esi, eax 
005d2265  lea eax, [ebp - 0x24] 
005d2268  push eax 
005d2269  lea ecx, [ebp - 0x54] 
005d226c  push ecx 
005d226d  mov dword ptr [ebp - 0x4c], 1 
005d2274  mov dword ptr [ebp - 0x54], 2 
005d227b  mov edx, dword ptr [esi] 
005d227d  push esi 
005d227e  call dword ptr [edx + 0x24] 
005d2281  test eax, eax 
005d2283  jge 0x5d2294 
005d2285  push 0x24 
005d2287  push 0x40c928 
005d228c  push esi 
005d228d  push eax 
005d228e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d2294  mov eax, dword ptr [ebp - 0x24] 
005d2297  mov edx, dword ptr [eax] 
005d2299  lea ecx, [ebp - 0x28] 
005d229c  push ecx 
005d229d  push eax 
005d229e  mov esi, eax 
005d22a0  call dword ptr [edx + 0x34] 
005d22a3  test eax, eax 
005d22a5  jge 0x5d22b6 
005d22a7  push 0x34 
005d22a9  push 0x40c970 
005d22ae  push esi 
005d22af  push eax 
005d22b0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d22b6  mov eax, dword ptr [ebp - 0x28] 
005d22b9  push eax 
005d22ba  lea edx, [ebp - 0x2c] 
005d22bd  mov dword ptr [ebp - 0x28], 0 
005d22c4  mov esi, dword ptr [ebx] 
005d22c6  push edx 
005d22c7  call edi 
005d22c9  push eax 
005d22ca  push ebx 
005d22cb  call dword ptr [esi + 0x5c] 
005d22ce  test eax, eax 
005d22d0  jge 0x5d22e1 
005d22d2  push 0x5c 
005d22d4  push 0x40c980 
005d22d9  push ebx 
005d22da  push eax 
005d22db  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d22e1  lea eax, [ebp - 0x30] 
005d22e4  push eax 
005d22e5  lea ecx, [ebp - 0x2c] 
005d22e8  push ecx 
005d22e9  lea edx, [ebp - 0x24] 
005d22ec  push edx 
005d22ed  lea eax, [ebp - 0x20] 
005d22f0  push eax 
005d22f1  lea ecx, [ebp - 0x1c] 
005d22f4  push ecx 
005d22f5  push 5 
005d22f7  call dword ptr [0x5ea300] __vbaFreeObjList
005d22fd  add esp, 0x18 
005d2300  lea edx, [ebp - 0x54] 
005d2303  push edx 
005d2304  lea eax, [ebp - 0x44] 
005d2307  push eax 
005d2308  push 2 
005d230a  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d2310  mov eax, dword ptr [0x5e0600] 
005d2315  add esp, 0xc 
005d2318  test eax, eax 
005d231a  jne 0x5d2331 
005d231c  push 0x5e0600 
005d2321  push 0x40a204 
005d2326  call dword ptr [0x5ea460] __vbaNew2
005d232c  mov eax, dword ptr [0x5e0600] 
005d2331  mov ecx, dword ptr [eax] 
005d2333  push eax 
005d2334  call dword ptr [ecx + 0x33c] 
005d233a  push eax 
005d233b  lea edx, [ebp - 0x30] 
005d233e  push edx 
005d233f  call edi 
005d2341  mov ebx, eax 
005d2343  mov eax, dword ptr [0x5e0600] 
005d2348  test eax, eax 
005d234a  jne 0x5d2361 
005d234c  push 0x5e0600 
005d2351  push 0x40a204 
005d2356  call dword ptr [0x5ea460] __vbaNew2
005d235c  mov eax, dword ptr [0x5e0600] 
005d2361  mov ecx, dword ptr [eax] 
005d2363  push 0x40c928 
005d2368  push 0 
005d236a  push 4 
005d236c  push eax 
005d236d  call dword ptr [ecx + 0x3b8] 
005d2373  push eax 
005d2374  lea edx, [ebp - 0x1c] 
005d2377  push edx 
005d2378  call edi 
005d237a  push eax 
005d237b  lea eax, [ebp - 0x44] 
005d237e  push eax 
005d237f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d2385  add esp, 0x10 
005d2388  push eax 
005d2389  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d238f  push eax 
005d2390  lea ecx, [ebp - 0x20] 
005d2393  push ecx 
005d2394  call edi 
005d2396  mov esi, eax 
005d2398  lea eax, [ebp - 0x24] 
005d239b  push eax 
005d239c  lea ecx, [ebp - 0x54] 
005d239f  push ecx 
005d23a0  mov dword ptr [ebp - 0x4c], 1 
005d23a7  mov dword ptr [ebp - 0x54], 2 
005d23ae  mov edx, dword ptr [esi] 
005d23b0  push esi 
005d23b1  call dword ptr [edx + 0x24] 
005d23b4  test eax, eax 
005d23b6  jge 0x5d23c7 
005d23b8  push 0x24 
005d23ba  push 0x40c928 
005d23bf  push esi 
005d23c0  push eax 
005d23c1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d23c7  mov eax, dword ptr [ebp - 0x24] 
005d23ca  mov edx, dword ptr [eax] 
005d23cc  lea ecx, [ebp - 0x28] 
005d23cf  push ecx 
005d23d0  push eax 
005d23d1  mov esi, eax 
005d23d3  call dword ptr [edx + 0x34] 
005d23d6  test eax, eax 
005d23d8  jge 0x5d23e9 
005d23da  push 0x34 
005d23dc  push 0x40c970 
005d23e1  push esi 
005d23e2  push eax 
005d23e3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d23e9  mov eax, dword ptr [ebp - 0x28] 
005d23ec  push eax 
005d23ed  lea edx, [ebp - 0x2c] 
005d23f0  mov dword ptr [ebp - 0x28], 0 
005d23f7  mov esi, dword ptr [ebx] 
005d23f9  push edx 
005d23fa  call edi 
005d23fc  push eax 
005d23fd  push ebx 
005d23fe  call dword ptr [esi + 0x5c] 
005d2401  test eax, eax 
005d2403  jge 0x5d2414 
005d2405  push 0x5c 
005d2407  push 0x40c980 
005d240c  push ebx 
005d240d  push eax 
005d240e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d2414  lea eax, [ebp - 0x30] 
005d2417  push eax 
005d2418  lea ecx, [ebp - 0x2c] 
005d241b  push ecx 
005d241c  lea edx, [ebp - 0x24] 
005d241f  push edx 
005d2420  lea eax, [ebp - 0x20] 
005d2423  push eax 
005d2424  lea ecx, [ebp - 0x1c] 
005d2427  push ecx 
005d2428  push 5 
005d242a  call dword ptr [0x5ea300] __vbaFreeObjList
005d2430  add esp, 0x18 
005d2433  lea edx, [ebp - 0x54] 
005d2436  push edx 
005d2437  lea eax, [ebp - 0x44] 
005d243a  push eax 
005d243b  push 2 
005d243d  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d2443  add esp, 0xc 
005d2446  mov dword ptr [ebp - 4], 0 
005d244d  wait  
005d244e  push 0x5d24a2 
005d2453  jmp 0x5d24a1 
005d2455  lea ecx, [ebp - 0x18] 
005d2458  call dword ptr [0x5ea510] __vbaFreeStr
005d245e  lea ecx, [ebp - 0x34] 
005d2461  push ecx 
005d2462  lea edx, [ebp - 0x30] 
005d2465  push edx 
005d2466  lea eax, [ebp - 0x2c] 
005d2469  push eax 
005d246a  lea ecx, [ebp - 0x28] 
005d246d  push ecx 
005d246e  lea edx, [ebp - 0x24] 
005d2471  push edx 
005d2472  lea eax, [ebp - 0x20] 
005d2475  push eax 
005d2476  lea ecx, [ebp - 0x1c] 
005d2479  push ecx 
005d247a  push 7 
005d247c  call dword ptr [0x5ea300] __vbaFreeObjList
005d2482  add esp, 0x20 
005d2485  lea edx, [ebp - 0x74] 
005d2488  push edx 
005d2489  lea eax, [ebp - 0x64] 
005d248c  push eax 
005d248d  lea ecx, [ebp - 0x54] 
005d2490  push ecx 
005d2491  lea edx, [ebp - 0x44] 
005d2494  push edx 
005d2495  push 4 
005d2497  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d249d  add esp, 0x14 
005d24a0  ret  
005d24a1  ret  
005d24a2  mov eax, dword ptr [ebp + 8] 
005d24a5  mov ecx, dword ptr [eax] 
005d24a7  push eax 
005d24a8  call dword ptr [ecx + 8] 
005d24ab  mov ecx, dword ptr [ebp - 0x14] 
005d24ae  mov eax, dword ptr [ebp - 4] 
005d24b1  pop edi 
005d24b2  pop esi 
005d24b3  mov dword ptr fs:[0], ecx 
005d24ba  pop ebx 
005d24bb  mov esp, ebp 
005d24bd  pop ebp 
005d24be  ret 0xc 
005d24c1  lea ecx, [ecx] 
