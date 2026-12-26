005d88e0  push ebp 
005d88e1  mov ebp, esp 
005d88e3  sub esp, 0xc 
005d88e6  push 0x402376 
005d88eb  mov eax, dword ptr fs:[0] 
005d88f1  push eax 
005d88f2  mov dword ptr fs:[0], esp 
005d88f9  sub esp, 0x80 
005d88ff  push ebx 
005d8900  push esi 
005d8901  mov esi, dword ptr [ebp + 8] 
005d8904  mov eax, dword ptr [esi] 
005d8906  push edi 
005d8907  mov dword ptr [ebp - 0xc], esp 
005d890a  xor ebx, ebx 
005d890c  mov dword ptr [ebp - 8], 0x402268 
005d8913  push esi 
005d8914  mov dword ptr [ebp - 4], ebx 
005d8917  call dword ptr [eax + 4] 
005d891a  mov ecx, dword ptr [esi] 
005d891c  push esi 
005d891d  mov dword ptr [ebp - 0x24], ebx 
005d8920  mov dword ptr [ebp - 0x28], ebx 
005d8923  mov dword ptr [ebp - 0x2c], ebx 
005d8926  mov dword ptr [ebp - 0x30], ebx 
005d8929  mov dword ptr [ebp - 0x34], ebx 
005d892c  mov dword ptr [ebp - 0x38], ebx 
005d892f  mov dword ptr [ebp - 0x48], ebx 
005d8932  mov dword ptr [ebp - 0x58], ebx 
005d8935  call dword ptr [ecx + 0x300] 
005d893b  mov edi, dword ptr [0x5ea358] 
005d8941  push eax 
005d8942  lea edx, [ebp - 0x38] 
005d8945  push edx 
005d8946  call edi 
005d8948  mov dword ptr [ebp - 0x74], eax 
005d894b  cmp dword ptr [0x5e136c], ebx 
005d8951  jne 0x5d8963 
005d8953  push 0x5e136c 
005d8958  push 0x40c8e8 
005d895d  call dword ptr [0x5ea460] __vbaNew2
005d8963  mov ebx, dword ptr [0x5e136c] 
005d8969  xor eax, eax 
005d896b  mov ax, word ptr [0x5e0088] 
005d8971  push 0x412e0c 
005d8976  mov dword ptr [ebp - 0x6c], ebx 
005d8979  push eax 
005d897a  call dword ptr [0x5ea2b8] __vbaStrI2
005d8980  mov edx, eax 
005d8982  lea ecx, [ebp - 0x28] 
005d8985  call dword ptr [0x5ea4e8] __vbaStrMove
005d898b  push eax 
005d898c  call dword ptr [0x5ea318] __vbaStrCat
005d8992  mov edx, eax 
005d8994  lea ecx, [ebp - 0x2c] 
005d8997  call dword ptr [0x5ea4e8] __vbaStrMove
005d899d  push eax 
005d899e  push 0x4132c0 
005d89a3  call dword ptr [0x5ea318] __vbaStrCat
005d89a9  lea ecx, [ebp - 0x30] 
005d89ac  push ecx 
005d89ad  lea edx, [ebp - 0x24] 
005d89b0  mov dword ptr [ebp - 0x40], eax 
005d89b3  mov dword ptr [ebp - 0x48], 8 
005d89ba  mov ebx, dword ptr [ebx] 
005d89bc  push edx 
005d89bd  call dword ptr [0x5ea450] __vbaI2Var
005d89c3  mov ecx, dword ptr [ebp - 0x48] 
005d89c6  mov edx, dword ptr [ebp - 0x44] 
005d89c9  mov dword ptr [ebp - 0x8c], ebx 
005d89cf  mov ebx, dword ptr [ebp - 0x6c] 
005d89d2  push eax 
005d89d3  sub esp, 0x10 
005d89d6  mov eax, esp 
005d89d8  mov dword ptr [eax], ecx 
005d89da  mov ecx, dword ptr [ebp - 0x40] 
005d89dd  mov dword ptr [eax + 4], edx 
005d89e0  mov edx, dword ptr [ebp - 0x3c] 
005d89e3  mov dword ptr [eax + 8], ecx 
005d89e6  mov dword ptr [eax + 0xc], edx 
005d89e9  mov eax, dword ptr [ebp - 0x8c] 
005d89ef  push ebx 
005d89f0  call dword ptr [eax + 0x34] 
005d89f3  test eax, eax 
005d89f5  jge 0x5d8a06 
005d89f7  push 0x34 
005d89f9  push 0x40c8d8 
005d89fe  push ebx 
005d89ff  push eax 
005d8a00  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d8a06  mov eax, dword ptr [ebp - 0x30] 
005d8a09  mov ecx, dword ptr [ebp - 0x74] 
005d8a0c  push eax 
005d8a0d  lea edx, [ebp - 0x34] 
005d8a10  mov dword ptr [ebp - 0x30], 0 
005d8a17  mov ebx, dword ptr [ecx] 
005d8a19  push edx 
005d8a1a  call edi 
005d8a1c  push eax 
005d8a1d  mov dword ptr [ebp - 0x90], ebx 
005d8a23  mov ebx, dword ptr [ebp - 0x74] 
005d8a26  mov eax, dword ptr [ebp - 0x90] 
005d8a2c  push ebx 
005d8a2d  call dword ptr [eax + 0x64] 
005d8a30  test eax, eax 
005d8a32  jge 0x5d8a43 
005d8a34  push 0x64 
005d8a36  push 0x40d8e0 
005d8a3b  push ebx 
005d8a3c  push eax 
005d8a3d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d8a43  lea ecx, [ebp - 0x2c] 
005d8a46  push ecx 
005d8a47  lea edx, [ebp - 0x28] 
005d8a4a  push edx 
005d8a4b  push 2 
005d8a4d  call dword ptr [0x5ea484] __vbaFreeStrList
005d8a53  add esp, 0xc 
005d8a56  lea eax, [ebp - 0x38] 
005d8a59  push eax 
005d8a5a  lea ecx, [ebp - 0x34] 
005d8a5d  push ecx 
005d8a5e  push 2 
005d8a60  call dword ptr [0x5ea300] __vbaFreeObjList
005d8a66  add esp, 0xc 
005d8a69  lea ecx, [ebp - 0x48] 
005d8a6c  call dword ptr [0x5ea2d8] __vbaFreeVar
005d8a72  mov eax, dword ptr [0x5e136c] 
005d8a77  test eax, eax 
005d8a79  jne 0x5d8a8b 
005d8a7b  push 0x5e136c 
005d8a80  push 0x40c8e8 
005d8a85  call dword ptr [0x5ea460] __vbaNew2
005d8a8b  mov ebx, dword ptr [0x5e136c] 
005d8a91  xor edx, edx 
005d8a93  mov dx, word ptr [0x5e0088] 
005d8a9a  push 0x412e0c 
005d8a9f  mov dword ptr [ebp - 0x6c], ebx 
005d8aa2  push edx 
005d8aa3  call dword ptr [0x5ea2b8] __vbaStrI2
005d8aa9  mov edx, eax 
005d8aab  lea ecx, [ebp - 0x28] 
005d8aae  call dword ptr [0x5ea4e8] __vbaStrMove
005d8ab4  push eax 
005d8ab5  call dword ptr [0x5ea318] __vbaStrCat
005d8abb  mov edx, eax 
005d8abd  lea ecx, [ebp - 0x2c] 
005d8ac0  call dword ptr [0x5ea4e8] __vbaStrMove
005d8ac6  push eax 
005d8ac7  push 0x4132d0 
005d8acc  call dword ptr [0x5ea318] __vbaStrCat
005d8ad2  mov dword ptr [ebp - 0x40], eax 
005d8ad5  lea eax, [ebp - 0x30] 
005d8ad8  push eax 
005d8ad9  lea ecx, [ebp - 0x24] 
005d8adc  mov dword ptr [ebp - 0x48], 8 
005d8ae3  mov ebx, dword ptr [ebx] 
005d8ae5  push ecx 
005d8ae6  call dword ptr [0x5ea450] __vbaI2Var
005d8aec  mov ecx, dword ptr [ebp - 0x44] 
005d8aef  mov dword ptr [ebp - 0x94], ebx 
005d8af5  mov ebx, dword ptr [ebp - 0x6c] 
005d8af8  push eax 
005d8af9  mov eax, dword ptr [ebp - 0x48] 
005d8afc  sub esp, 0x10 
005d8aff  mov edx, esp 
005d8b01  mov dword ptr [edx], eax 
005d8b03  mov eax, dword ptr [ebp - 0x40] 
005d8b06  mov dword ptr [edx + 4], ecx 
005d8b09  mov ecx, dword ptr [ebp - 0x3c] 
005d8b0c  mov dword ptr [edx + 8], eax 
005d8b0f  mov dword ptr [edx + 0xc], ecx 
005d8b12  mov edx, dword ptr [ebp - 0x94] 
005d8b18  push ebx 
005d8b19  call dword ptr [edx + 0x34] 
005d8b1c  test eax, eax 
005d8b1e  jge 0x5d8b2f 
005d8b20  push 0x34 
005d8b22  push 0x40c8d8 
005d8b27  push ebx 
005d8b28  push eax 
005d8b29  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d8b2f  mov eax, dword ptr [ebp - 0x30] 
005d8b32  sub esp, 0x10 
005d8b35  mov edx, esp 
005d8b37  mov ecx, 9 
005d8b3c  mov dword ptr [edx], ecx 
005d8b3e  mov dword ptr [ebp - 0x58], ecx 
005d8b41  mov ecx, dword ptr [ebp - 0x54] 
005d8b44  mov dword ptr [edx + 4], ecx 
005d8b47  mov ecx, dword ptr [esi] 
005d8b49  mov dword ptr [edx + 8], eax 
005d8b4c  mov dword ptr [ebp - 0x50], eax 
005d8b4f  mov eax, dword ptr [ebp - 0x4c] 
005d8b52  push 1 
005d8b54  push esi 
005d8b55  mov dword ptr [ebp - 0x30], 0 
005d8b5c  mov dword ptr [edx + 0xc], eax 
005d8b5f  call dword ptr [ecx + 0x360] 
005d8b65  push eax 
005d8b66  lea edx, [ebp - 0x34] 
005d8b69  push edx 
005d8b6a  call edi 
005d8b6c  push eax 
005d8b6d  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d8b73  lea eax, [ebp - 0x2c] 
005d8b76  push eax 
005d8b77  lea ecx, [ebp - 0x28] 
005d8b7a  push ecx 
005d8b7b  push 2 
005d8b7d  call dword ptr [0x5ea484] __vbaFreeStrList
005d8b83  mov ebx, dword ptr [0x5ea514] 
005d8b89  add esp, 0xc 
005d8b8c  lea ecx, [ebp - 0x34] 
005d8b8f  call ebx 
005d8b91  lea edx, [ebp - 0x58] 
005d8b94  push edx 
005d8b95  lea eax, [ebp - 0x48] 
005d8b98  push eax 
005d8b99  push 2 
005d8b9b  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d8ba1  add esp, 0xc 
005d8ba4  sub esp, 0x10 
005d8ba7  mov edx, esp 
005d8ba9  mov ecx, 2 
005d8bae  mov dword ptr [edx], ecx 
005d8bb0  mov ecx, dword ptr [ebp - 0x64] 
005d8bb3  mov dword ptr [edx + 4], ecx 
005d8bb6  mov ecx, dword ptr [esi] 
005d8bb8  xor eax, eax 
005d8bba  mov dword ptr [edx + 8], eax 
005d8bbd  mov eax, dword ptr [ebp - 0x5c] 
005d8bc0  push 4 
005d8bc2  push esi 
005d8bc3  mov dword ptr [edx + 0xc], eax 
005d8bc6  call dword ptr [ecx + 0x360] 
005d8bcc  push eax 
005d8bcd  lea edx, [ebp - 0x30] 
005d8bd0  push edx 
005d8bd1  call edi 
005d8bd3  push eax 
005d8bd4  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d8bda  lea ecx, [ebp - 0x30] 
005d8bdd  call ebx 
005d8bdf  sub esp, 0x10 
005d8be2  mov edx, esp 
005d8be4  mov ecx, 2 
005d8be9  mov dword ptr [edx], ecx 
005d8beb  mov ecx, dword ptr [ebp - 0x64] 
005d8bee  xor eax, eax 
005d8bf0  mov dword ptr [edx + 4], ecx 
005d8bf3  mov ecx, dword ptr [esi] 
005d8bf5  mov dword ptr [edx + 8], eax 
005d8bf8  mov dword ptr [ebp - 0x60], eax 
005d8bfb  mov eax, dword ptr [ebp - 0x5c] 
005d8bfe  push 5 
005d8c00  push esi 
005d8c01  mov dword ptr [edx + 0xc], eax 
005d8c04  call dword ptr [ecx + 0x360] 
005d8c0a  push eax 
005d8c0b  lea edx, [ebp - 0x30] 
005d8c0e  push edx 
005d8c0f  call edi 
005d8c11  push eax 
005d8c12  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d8c18  lea ecx, [ebp - 0x30] 
005d8c1b  call ebx 
005d8c1d  mov eax, dword ptr [esi] 
005d8c1f  push 0 
005d8c21  push 0xc 
005d8c23  push esi 
005d8c24  call dword ptr [eax + 0x360] 
005d8c2a  push eax 
005d8c2b  lea ecx, [ebp - 0x30] 
005d8c2e  push ecx 
005d8c2f  call edi 
005d8c31  push eax 
005d8c32  lea edx, [ebp - 0x48] 
005d8c35  push edx 
005d8c36  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d8c3c  add esp, 0x10 
005d8c3f  push eax 
005d8c40  call dword ptr [0x5ea450] __vbaI2Var
005d8c46  mov edx, dword ptr [ebp - 0x64] 
005d8c49  sub esp, 0x10 
005d8c4c  mov word ptr [ebp - 0x60], ax 
005d8c50  mov ecx, esp 
005d8c52  mov eax, 2 
005d8c57  mov dword ptr [ecx], eax 
005d8c59  mov eax, dword ptr [ebp - 0x60] 
005d8c5c  mov dword ptr [ecx + 4], edx 
005d8c5f  mov edx, dword ptr [ebp - 0x5c] 
005d8c62  mov dword ptr [ecx + 8], eax 
005d8c65  mov eax, dword ptr [esi] 
005d8c67  push 6 
005d8c69  push esi 
005d8c6a  mov dword ptr [ecx + 0xc], edx 
005d8c6d  call dword ptr [eax + 0x360] 
005d8c73  push eax 
005d8c74  lea ecx, [ebp - 0x34] 
005d8c77  push ecx 
005d8c78  call edi 
005d8c7a  push eax 
005d8c7b  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d8c81  lea edx, [ebp - 0x34] 
005d8c84  push edx 
005d8c85  lea eax, [ebp - 0x30] 
005d8c88  push eax 
005d8c89  push 2 
005d8c8b  call dword ptr [0x5ea300] __vbaFreeObjList
005d8c91  add esp, 0xc 
005d8c94  lea ecx, [ebp - 0x48] 
005d8c97  call dword ptr [0x5ea2d8] __vbaFreeVar
005d8c9d  cmp word ptr [0x5e0088], 0x400 
005d8ca6  jne 0x5d8e1e 
005d8cac  mov ecx, dword ptr [esi] 
005d8cae  push esi 
005d8caf  call dword ptr [ecx + 0x300] 
005d8cb5  push eax 
005d8cb6  lea edx, [ebp - 0x30] 
005d8cb9  push edx 
005d8cba  call edi 
005d8cbc  mov ecx, dword ptr [eax] 
005d8cbe  push 0x41d80000 
005d8cc3  push eax 
005d8cc4  mov dword ptr [ebp - 0x6c], eax 
005d8cc7  call dword ptr [ecx + 0x84] 
005d8ccd  test eax, eax 
005d8ccf  jge 0x5d8ce6 
005d8cd1  mov edx, dword ptr [ebp - 0x6c] 
005d8cd4  push 0x84 
005d8cd9  push 0x40d8e0 
005d8cde  push edx 
005d8cdf  push eax 
005d8ce0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d8ce6  lea ecx, [ebp - 0x30] 
005d8ce9  call ebx 
005d8ceb  mov eax, dword ptr [esi] 
005d8ced  push esi 
005d8cee  call dword ptr [eax + 0x300] 
005d8cf4  push eax 
005d8cf5  lea ecx, [ebp - 0x30] 
005d8cf8  push ecx 
005d8cf9  call edi 
005d8cfb  mov edx, dword ptr [eax] 
005d8cfd  push 0x42e60000 
005d8d02  push eax 
005d8d03  mov dword ptr [ebp - 0x6c], eax 
005d8d06  call dword ptr [edx + 0x8c] 
005d8d0c  test eax, eax 
005d8d0e  jge 0x5d8d25 
005d8d10  mov ecx, dword ptr [ebp - 0x6c] 
005d8d13  push 0x8c 
005d8d18  push 0x40d8e0 
005d8d1d  push ecx 
005d8d1e  push eax 
005d8d1f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d8d25  lea ecx, [ebp - 0x30] 
005d8d28  call ebx 
005d8d2a  sub esp, 0x10 
005d8d2d  mov edx, esp 
005d8d2f  mov ecx, 2 
005d8d34  mov dword ptr [edx], ecx 
005d8d36  mov ecx, dword ptr [ebp - 0x64] 
005d8d39  mov dword ptr [edx + 4], ecx 
005d8d3c  mov ecx, dword ptr [esi] 
005d8d3e  mov eax, 0x5a 
005d8d43  mov dword ptr [edx + 8], eax 
005d8d46  mov eax, dword ptr [ebp - 0x5c] 
005d8d49  push 7 
005d8d4b  push esi 
005d8d4c  mov dword ptr [edx + 0xc], eax 
005d8d4f  call dword ptr [ecx + 0x360] 
005d8d55  push eax 
005d8d56  lea edx, [ebp - 0x30] 
005d8d59  push edx 
005d8d5a  call edi 
005d8d5c  push eax 
005d8d5d  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d8d63  lea ecx, [ebp - 0x30] 
005d8d66  call ebx 
005d8d68  sub esp, 0x10 
005d8d6b  mov edx, esp 
005d8d6d  mov ecx, 2 
005d8d72  mov dword ptr [edx], ecx 
005d8d74  mov ecx, dword ptr [ebp - 0x64] 
005d8d77  mov dword ptr [edx + 4], ecx 
005d8d7a  mov ecx, dword ptr [esi] 
005d8d7c  mov eax, 0x37 
005d8d81  mov dword ptr [edx + 8], eax 
005d8d84  mov eax, dword ptr [ebp - 0x5c] 
005d8d87  push 5 
005d8d89  push esi 
005d8d8a  mov dword ptr [edx + 0xc], eax 
005d8d8d  call dword ptr [ecx + 0x360] 
005d8d93  push eax 
005d8d94  lea edx, [ebp - 0x30] 
005d8d97  push edx 
005d8d98  call edi 
005d8d9a  push eax 
005d8d9b  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d8da1  lea ecx, [ebp - 0x30] 
005d8da4  call ebx 
005d8da6  mov eax, dword ptr [esi] 
005d8da8  push esi 
005d8da9  call dword ptr [eax + 0x304] 
005d8daf  push eax 
005d8db0  lea ecx, [ebp - 0x30] 
005d8db3  push ecx 
005d8db4  call edi 
005d8db6  mov edx, dword ptr [eax] 
005d8db8  push 0x41600000 
005d8dbd  push eax 
005d8dbe  mov dword ptr [ebp - 0x6c], eax 
005d8dc1  call dword ptr [edx + 0x7c] 
005d8dc4  test eax, eax 
005d8dc6  jge 0x5d8dda 
005d8dc8  mov ecx, dword ptr [ebp - 0x6c] 
005d8dcb  push 0x7c 
005d8dcd  push 0x40d8e0 
005d8dd2  push ecx 
005d8dd3  push eax 
005d8dd4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d8dda  lea ecx, [ebp - 0x30] 
005d8ddd  call ebx 
005d8ddf  mov edx, dword ptr [esi] 
005d8de1  push esi 
005d8de2  call dword ptr [edx + 0x304] 
005d8de8  push eax 
005d8de9  lea eax, [ebp - 0x30] 
005d8dec  push eax 
005d8ded  call edi 
005d8def  mov esi, eax 
005d8df1  mov ecx, dword ptr [esi] 
005d8df3  push 0x42ac0000 
005d8df8  push esi 
005d8df9  call dword ptr [ecx + 0x8c] 
005d8dff  test eax, eax 
005d8e01  jge 0x5d8f8b 
005d8e07  push 0x8c 
005d8e0c  push 0x40d8e0 
005d8e11  push esi 
005d8e12  push eax 
005d8e13  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d8e19  jmp 0x5d8f8b 
005d8e1e  mov edx, dword ptr [esi] 
005d8e20  push esi 
005d8e21  call dword ptr [edx + 0x300] 
005d8e27  push eax 
005d8e28  lea eax, [ebp - 0x30] 
005d8e2b  push eax 
005d8e2c  call edi 
005d8e2e  mov ecx, dword ptr [eax] 
005d8e30  push 0x41a80000 
005d8e35  push eax 
005d8e36  mov dword ptr [ebp - 0x6c], eax 
005d8e39  call dword ptr [ecx + 0x84] 
005d8e3f  test eax, eax 
005d8e41  jge 0x5d8e58 
005d8e43  mov edx, dword ptr [ebp - 0x6c] 
005d8e46  push 0x84 
005d8e4b  push 0x40d8e0 
005d8e50  push edx 
005d8e51  push eax 
005d8e52  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d8e58  lea ecx, [ebp - 0x30] 
005d8e5b  call ebx 
005d8e5d  mov eax, dword ptr [esi] 
005d8e5f  push esi 
005d8e60  call dword ptr [eax + 0x300] 
005d8e66  push eax 
005d8e67  lea ecx, [ebp - 0x30] 
005d8e6a  push ecx 
005d8e6b  call edi 
005d8e6d  mov edx, dword ptr [eax] 
005d8e6f  push 0x42b20000 
005d8e74  push eax 
005d8e75  mov dword ptr [ebp - 0x6c], eax 
005d8e78  call dword ptr [edx + 0x8c] 
005d8e7e  test eax, eax 
005d8e80  jge 0x5d8e97 
005d8e82  mov ecx, dword ptr [ebp - 0x6c] 
005d8e85  push 0x8c 
005d8e8a  push 0x40d8e0 
005d8e8f  push ecx 
005d8e90  push eax 
005d8e91  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d8e97  lea ecx, [ebp - 0x30] 
005d8e9a  call ebx 
005d8e9c  mov edx, dword ptr [esi] 
005d8e9e  push esi 
005d8e9f  call dword ptr [edx + 0x304] 
005d8ea5  push eax 
005d8ea6  lea eax, [ebp - 0x30] 
005d8ea9  push eax 
005d8eaa  call edi 
005d8eac  mov ecx, dword ptr [eax] 
005d8eae  push 0x41300000 
005d8eb3  push eax 
005d8eb4  mov dword ptr [ebp - 0x6c], eax 
005d8eb7  call dword ptr [ecx + 0x7c] 
005d8eba  test eax, eax 
005d8ebc  jge 0x5d8ed0 
005d8ebe  mov edx, dword ptr [ebp - 0x6c] 
005d8ec1  push 0x7c 
005d8ec3  push 0x40d8e0 
005d8ec8  push edx 
005d8ec9  push eax 
005d8eca  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d8ed0  lea ecx, [ebp - 0x30] 
005d8ed3  call ebx 
005d8ed5  mov eax, dword ptr [esi] 
005d8ed7  push esi 
005d8ed8  call dword ptr [eax + 0x304] 
005d8ede  push eax 
005d8edf  lea ecx, [ebp - 0x30] 
005d8ee2  push ecx 
005d8ee3  call edi 
005d8ee5  mov edx, dword ptr [eax] 
005d8ee7  push 0x42860000 
005d8eec  push eax 
005d8eed  mov dword ptr [ebp - 0x6c], eax 
005d8ef0  call dword ptr [edx + 0x8c] 
005d8ef6  test eax, eax 
005d8ef8  jge 0x5d8f0f 
005d8efa  mov ecx, dword ptr [ebp - 0x6c] 
005d8efd  push 0x8c 
005d8f02  push 0x40d8e0 
005d8f07  push ecx 
005d8f08  push eax 
005d8f09  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d8f0f  lea ecx, [ebp - 0x30] 
005d8f12  call ebx 
005d8f14  sub esp, 0x10 
005d8f17  mov edx, esp 
005d8f19  mov ecx, 2 
005d8f1e  mov dword ptr [edx], ecx 
005d8f20  mov ecx, dword ptr [ebp - 0x64] 
005d8f23  mov dword ptr [edx + 4], ecx 
005d8f26  mov ecx, dword ptr [esi] 
005d8f28  mov eax, 0x46 
005d8f2d  mov dword ptr [edx + 8], eax 
005d8f30  mov eax, dword ptr [ebp - 0x5c] 
005d8f33  push 7 
005d8f35  push esi 
005d8f36  mov dword ptr [edx + 0xc], eax 
005d8f39  call dword ptr [ecx + 0x360] 
005d8f3f  push eax 
005d8f40  lea edx, [ebp - 0x30] 
005d8f43  push edx 
005d8f44  call edi 
005d8f46  push eax 
005d8f47  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d8f4d  lea ecx, [ebp - 0x30] 
005d8f50  call ebx 
005d8f52  sub esp, 0x10 
005d8f55  mov edx, esp 
005d8f57  mov ecx, 2 
005d8f5c  mov dword ptr [edx], ecx 
005d8f5e  mov ecx, dword ptr [ebp - 0x64] 
005d8f61  mov dword ptr [edx + 4], ecx 
005d8f64  mov ecx, dword ptr [esi] 
005d8f66  mov eax, 0x2b 
005d8f6b  mov dword ptr [edx + 8], eax 
005d8f6e  mov eax, dword ptr [ebp - 0x5c] 
005d8f71  push 5 
005d8f73  push esi 
005d8f74  mov dword ptr [edx + 0xc], eax 
005d8f77  call dword ptr [ecx + 0x360] 
005d8f7d  push eax 
005d8f7e  lea edx, [ebp - 0x30] 
005d8f81  push edx 
005d8f82  call edi 
005d8f84  push eax 
005d8f85  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d8f8b  lea ecx, [ebp - 0x30] 
005d8f8e  call ebx 
005d8f90  wait  
005d8f91  push 0x5d8fe0 
005d8f96  jmp 0x5d8fd6 
005d8f98  lea eax, [ebp - 0x2c] 
005d8f9b  push eax 
005d8f9c  lea ecx, [ebp - 0x28] 
005d8f9f  push ecx 
005d8fa0  push 2 
005d8fa2  call dword ptr [0x5ea484] __vbaFreeStrList
005d8fa8  add esp, 0xc 
005d8fab  lea edx, [ebp - 0x38] 
005d8fae  push edx 
005d8faf  lea eax, [ebp - 0x34] 
005d8fb2  push eax 
005d8fb3  lea ecx, [ebp - 0x30] 
005d8fb6  push ecx 
005d8fb7  push 3 
005d8fb9  call dword ptr [0x5ea300] __vbaFreeObjList
005d8fbf  add esp, 0x10 
005d8fc2  lea edx, [ebp - 0x58] 
005d8fc5  push edx 
005d8fc6  lea eax, [ebp - 0x48] 
005d8fc9  push eax 
005d8fca  push 2 
005d8fcc  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d8fd2  add esp, 0xc 
005d8fd5  ret  
005d8fd6  lea ecx, [ebp - 0x24] 
005d8fd9  jmp dword ptr [0x5ea2d8] __vbaFreeVar
005d8fdf  ret  
005d8fe0  mov eax, dword ptr [ebp + 8] 
005d8fe3  mov ecx, dword ptr [eax] 
005d8fe5  push eax 
005d8fe6  call dword ptr [ecx + 8] 
005d8fe9  mov ecx, dword ptr [ebp - 0x14] 
005d8fec  mov eax, dword ptr [ebp - 4] 
005d8fef  pop edi 
005d8ff0  pop esi 
005d8ff1  mov dword ptr fs:[0], ecx 
005d8ff8  pop ebx 
005d8ff9  mov esp, ebp 
005d8ffb  pop ebp 
005d8ffc  ret 4 
005d8fff  nop  
