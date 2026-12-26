0057b620  push ebp 
0057b621  mov ebp, esp 
0057b623  sub esp, 0xc 
0057b626  push 0x402376 
0057b62b  mov eax, dword ptr fs:[0] 
0057b631  push eax 
0057b632  mov dword ptr fs:[0], esp 
0057b639  sub esp, 0x14 
0057b63c  push ebx 
0057b63d  push esi 
0057b63e  mov esi, dword ptr [ebp + 8] 
0057b641  mov eax, dword ptr [esi] 
0057b643  push edi 
0057b644  mov dword ptr [ebp - 0xc], esp 
0057b647  xor edi, edi 
0057b649  mov dword ptr [ebp - 8], 0x401698 
0057b650  push esi 
0057b651  mov dword ptr [ebp - 4], edi 
0057b654  call dword ptr [eax + 4] 
0057b657  mov ecx, dword ptr [ebp + 0xc] 
0057b65a  cmp word ptr [ecx], -1 
0057b65e  mov edx, dword ptr [esi] 
0057b660  mov dword ptr [ebp - 0x18], edi 
0057b663  push esi 
0057b664  jne 0x57b74d 
0057b66a  call dword ptr [edx + 0x30c] 
0057b670  mov ebx, dword ptr [0x5ea358] 
0057b676  push eax 
0057b677  lea eax, [ebp - 0x18] 
0057b67a  push eax 
0057b67b  call ebx 
0057b67d  mov edi, eax 
0057b67f  mov ecx, dword ptr [edi] 
0057b681  push -1 
0057b683  push edi 
0057b684  call dword ptr [ecx + 0x9c] 
0057b68a  test eax, eax 
0057b68c  jge 0x57b6a0 
0057b68e  push 0x9c 
0057b693  push 0x40dec4 
0057b698  push edi 
0057b699  push eax 
0057b69a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057b6a0  lea ecx, [ebp - 0x18] 
0057b6a3  call dword ptr [0x5ea514] __vbaFreeObj
0057b6a9  mov edx, dword ptr [esi] 
0057b6ab  push esi 
0057b6ac  call dword ptr [edx + 0x310] 
0057b6b2  push eax 
0057b6b3  lea eax, [ebp - 0x18] 
0057b6b6  push eax 
0057b6b7  call ebx 
0057b6b9  mov edi, eax 
0057b6bb  mov ecx, dword ptr [edi] 
0057b6bd  push -1 
0057b6bf  push edi 
0057b6c0  call dword ptr [ecx + 0x9c] 
0057b6c6  test eax, eax 
0057b6c8  jge 0x57b6dc 
0057b6ca  push 0x9c 
0057b6cf  push 0x40dec4 
0057b6d4  push edi 
0057b6d5  push eax 
0057b6d6  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057b6dc  lea ecx, [ebp - 0x18] 
0057b6df  call dword ptr [0x5ea514] __vbaFreeObj
0057b6e5  mov edx, dword ptr [esi] 
0057b6e7  push esi 
0057b6e8  call dword ptr [edx + 0x314] 
0057b6ee  push eax 
0057b6ef  lea eax, [ebp - 0x18] 
0057b6f2  push eax 
0057b6f3  call ebx 
0057b6f5  mov edi, eax 
0057b6f7  mov ecx, dword ptr [edi] 
0057b6f9  push -1 
0057b6fb  push edi 
0057b6fc  call dword ptr [ecx + 0x9c] 
0057b702  test eax, eax 
0057b704  jge 0x57b718 
0057b706  push 0x9c 
0057b70b  push 0x40dec4 
0057b710  push edi 
0057b711  push eax 
0057b712  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057b718  mov edi, dword ptr [0x5ea514] 
0057b71e  lea ecx, [ebp - 0x18] 
0057b721  call edi 
0057b723  mov edx, dword ptr [esi] 
0057b725  push esi 
0057b726  call dword ptr [edx + 0x318] 
0057b72c  push eax 
0057b72d  lea eax, [ebp - 0x18] 
0057b730  push eax 
0057b731  call ebx 
0057b733  mov esi, eax 
0057b735  mov ecx, dword ptr [esi] 
0057b737  push -1 
0057b739  push esi 
0057b73a  call dword ptr [ecx + 0x9c] 
0057b740  test eax, eax 
0057b742  jge 0x57b839 
0057b748  jmp 0x57b827 
0057b74d  call dword ptr [edx + 0x30c] 
0057b753  mov ebx, dword ptr [0x5ea358] 
0057b759  push eax 
0057b75a  lea eax, [ebp - 0x18] 
0057b75d  push eax 
0057b75e  call ebx 
0057b760  mov edi, eax 
0057b762  mov ecx, dword ptr [edi] 
0057b764  push -1 
0057b766  push edi 
0057b767  call dword ptr [ecx + 0x9c] 
0057b76d  test eax, eax 
0057b76f  jge 0x57b783 
0057b771  push 0x9c 
0057b776  push 0x40dec4 
0057b77b  push edi 
0057b77c  push eax 
0057b77d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057b783  lea ecx, [ebp - 0x18] 
0057b786  call dword ptr [0x5ea514] __vbaFreeObj
0057b78c  mov edx, dword ptr [esi] 
0057b78e  push esi 
0057b78f  call dword ptr [edx + 0x310] 
0057b795  push eax 
0057b796  lea eax, [ebp - 0x18] 
0057b799  push eax 
0057b79a  call ebx 
0057b79c  mov edi, eax 
0057b79e  mov ecx, dword ptr [edi] 
0057b7a0  push 0 
0057b7a2  push edi 
0057b7a3  call dword ptr [ecx + 0x9c] 
0057b7a9  test eax, eax 
0057b7ab  jge 0x57b7bf 
0057b7ad  push 0x9c 
0057b7b2  push 0x40dec4 
0057b7b7  push edi 
0057b7b8  push eax 
0057b7b9  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057b7bf  lea ecx, [ebp - 0x18] 
0057b7c2  call dword ptr [0x5ea514] __vbaFreeObj
0057b7c8  mov edx, dword ptr [esi] 
0057b7ca  push esi 
0057b7cb  call dword ptr [edx + 0x314] 
0057b7d1  push eax 
0057b7d2  lea eax, [ebp - 0x18] 
0057b7d5  push eax 
0057b7d6  call ebx 
0057b7d8  mov edi, eax 
0057b7da  mov ecx, dword ptr [edi] 
0057b7dc  push 0 
0057b7de  push edi 
0057b7df  call dword ptr [ecx + 0x9c] 
0057b7e5  test eax, eax 
0057b7e7  jge 0x57b7fb 
0057b7e9  push 0x9c 
0057b7ee  push 0x40dec4 
0057b7f3  push edi 
0057b7f4  push eax 
0057b7f5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057b7fb  mov edi, dword ptr [0x5ea514] 
0057b801  lea ecx, [ebp - 0x18] 
0057b804  call edi 
0057b806  mov edx, dword ptr [esi] 
0057b808  push esi 
0057b809  call dword ptr [edx + 0x318] 
0057b80f  push eax 
0057b810  lea eax, [ebp - 0x18] 
0057b813  push eax 
0057b814  call ebx 
0057b816  mov esi, eax 
0057b818  mov ecx, dword ptr [esi] 
0057b81a  push -1 
0057b81c  push esi 
0057b81d  call dword ptr [ecx + 0x9c] 
0057b823  test eax, eax 
0057b825  jge 0x57b839 
0057b827  push 0x9c 
0057b82c  push 0x40dec4 
0057b831  push esi 
0057b832  push eax 
0057b833  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057b839  lea ecx, [ebp - 0x18] 
0057b83c  call edi 
0057b83e  push 0x57b850 
0057b843  jmp 0x57b84f 
0057b845  lea ecx, [ebp - 0x18] 
0057b848  call dword ptr [0x5ea514] __vbaFreeObj
0057b84e  ret  
0057b84f  ret  
0057b850  mov eax, dword ptr [ebp + 8] 
0057b853  mov edx, dword ptr [eax] 
0057b855  push eax 
0057b856  call dword ptr [edx + 8] 
0057b859  mov ecx, dword ptr [ebp - 0x14] 
0057b85c  mov eax, dword ptr [ebp - 4] 
0057b85f  pop edi 
0057b860  pop esi 
0057b861  mov dword ptr fs:[0], ecx 
0057b868  pop ebx 
0057b869  mov esp, ebp 
0057b86b  pop ebp 
0057b86c  ret 8 
0057b86f  nop  
