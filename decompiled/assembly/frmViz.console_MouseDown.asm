005d5860  push ebp 
005d5861  mov ebp, esp 
005d5863  sub esp, 0xc 
005d5866  push 0x402376 
005d586b  mov eax, dword ptr fs:[0] 
005d5871  push eax 
005d5872  mov dword ptr fs:[0], esp 
005d5879  sub esp, 0xa4 
005d587f  push ebx 
005d5880  push esi 
005d5881  mov esi, dword ptr [ebp + 8] 
005d5884  push edi 
005d5885  mov eax, esi 
005d5887  and esi, 0xfffffffe 
005d588a  mov ecx, dword ptr [esi] 
005d588c  mov dword ptr [ebp - 0xc], esp 
005d588f  and eax, 1 
005d5892  mov dword ptr [ebp - 8], 0x4021d8 
005d5899  push esi 
005d589a  mov dword ptr [ebp - 4], eax 
005d589d  mov dword ptr [ebp + 8], esi 
005d58a0  call dword ptr [ecx + 4] 
005d58a3  xor edi, edi 
005d58a5  push 0x5e017c 
005d58aa  lea edx, [ebp - 0x8c] 
005d58b0  mov dword ptr [ebp - 0x8c], edi 
005d58b6  push edx 
005d58b7  mov dword ptr [ebp - 0x24], edi 
005d58ba  mov dword ptr [ebp - 0x34], edi 
005d58bd  mov dword ptr [ebp - 0x3c], edi 
005d58c0  mov dword ptr [ebp - 0x40], edi 
005d58c3  mov dword ptr [ebp - 0x44], edi 
005d58c6  mov dword ptr [ebp - 0x48], edi 
005d58c9  mov dword ptr [ebp - 0x4c], edi 
005d58cc  mov dword ptr [ebp - 0x5c], edi 
005d58cf  mov dword ptr [ebp - 0x6c], edi 
005d58d2  mov dword ptr [ebp - 0x7c], edi 
005d58d5  mov dword ptr [ebp - 0x90], edi 
005d58db  mov dword ptr [ebp - 0x94], edi 
005d58e1  mov dword ptr [ebp - 0x84], 1 
005d58eb  mov dword ptr [ebp - 0x8c], 0x8002 
005d58f5  call dword ptr [0x5ea3c0] __vbaVarTstEq
005d58fb  test ax, ax 
005d58fe  jne 0x5d60a2 
005d5904  lea ebx, [esi + 0x84] 
005d590a  push ebx 
005d590b  lea eax, [ebp - 0x8c] 
005d5911  push eax 
005d5912  mov dword ptr [ebp - 0x84], 0xffffffff 
005d591c  mov dword ptr [ebp - 0x8c], 0x800b 
005d5926  call dword ptr [0x5ea3c0] __vbaVarTstEq
005d592c  test ax, ax 
005d592f  je 0x5d5959 
005d5931  mov ecx, dword ptr [esi] 
005d5933  push esi 
005d5934  call dword ptr [ecx + 0x774] 
005d593a  cmp eax, edi 
005d593c  jge 0x5d60a2 
005d5942  push 0x774 
005d5947  push 0x40cc9c 
005d594c  push esi 
005d594d  push eax 
005d594e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d5954  jmp 0x5d60a2 
005d5959  mov ecx, ebx 
005d595b  mov ebx, dword ptr [0x5ea2cc] 
005d5961  lea edx, [ebp - 0x8c] 
005d5967  mov dword ptr [ebp - 0x84], 0xffffffff 
005d5971  mov dword ptr [ebp - 0x8c], 0xb 
005d597b  call ebx 
005d597d  lea edx, [ebp - 0x8c] 
005d5983  lea ecx, [ebp - 0x24] 
005d5986  mov dword ptr [ebp - 0x84], 0xf 
005d5990  mov dword ptr [ebp - 0x8c], 2 
005d599a  call ebx 
005d599c  mov edx, dword ptr [esi] 
005d599e  push esi 
005d599f  call dword ptr [edx + 0x308] 
005d59a5  mov edi, dword ptr [0x5ea358] 
005d59ab  push eax 
005d59ac  lea eax, [ebp - 0x3c] 
005d59af  push eax 
005d59b0  call edi 
005d59b2  mov ecx, dword ptr [eax] 
005d59b4  lea edx, [ebp - 0x90] 
005d59ba  push edx 
005d59bb  push eax 
005d59bc  mov dword ptr [ebp - 0x98], eax 
005d59c2  call dword ptr [ecx + 0x80] 
005d59c8  test eax, eax 
005d59ca  jge 0x5d59e4 
005d59cc  mov ecx, dword ptr [ebp - 0x98] 
005d59d2  push 0x80 
005d59d7  push 0x40d8e0 
005d59dc  push ecx 
005d59dd  push eax 
005d59de  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d59e4  fld dword ptr [ebp - 0x90] 
005d59ea  mov edx, dword ptr [ebp + 0x14] 
005d59ed  cmp dword ptr [0x5e0000], 0 
005d59f4  jne 0x5d59fe 
005d59f6  fdiv dword ptr [0x402078] 
005d59fc  jmp 0x5d5a09 
005d59fe  push dword ptr [0x402078] 
005d5a04  call 0x402388 
005d5a09  lea ecx, [ebp - 0x24] 
005d5a0c  mov dword ptr [ebp - 0x8c], 0x8004 
005d5a16  fsubr dword ptr [edx] 
005d5a18  fnstsw ax 
005d5a1a  test al, 0xd 
005d5a1c  jne 0x5d6114 
005d5a22  fabs  
005d5a24  fstp dword ptr [ebp - 0x84] 
005d5a2a  fnstsw ax 
005d5a2c  test al, 0xd 
005d5a2e  jne 0x5d6114 
005d5a34  lea eax, [ebp - 0x8c] 
005d5a3a  push eax 
005d5a3b  push ecx 
005d5a3c  call dword ptr [0x5ea388] __vbaVarTstLt
005d5a42  lea ecx, [ebp - 0x3c] 
005d5a45  mov word ptr [ebp - 0xa0], ax 
005d5a4c  call dword ptr [0x5ea514] __vbaFreeObj
005d5a52  cmp word ptr [ebp - 0xa0], 0 
005d5a5a  je 0x5d6060 
005d5a60  mov edx, dword ptr [ebp + 0xc] 
005d5a63  movsx eax, word ptr [edx] 
005d5a66  dec eax 
005d5a67  je 0x5d5dec 
005d5a6d  dec eax 
005d5a6e  jne 0x5d60a0 
005d5a74  mov eax, 2 
005d5a79  lea edx, [ebp - 0x8c] 
005d5a7f  mov ecx, 0x5e011c 
005d5a84  mov dword ptr [ebp - 0x84], eax 
005d5a8a  mov dword ptr [ebp - 0x8c], eax 
005d5a90  call ebx 
005d5a92  mov eax, dword ptr [esi] 
005d5a94  push 0x40c928 
005d5a99  push 0 
005d5a9b  push 4 
005d5a9d  push esi 
005d5a9e  call dword ptr [eax + 0x368] 
005d5aa4  push eax 
005d5aa5  lea ecx, [ebp - 0x3c] 
005d5aa8  push ecx 
005d5aa9  call edi 
005d5aab  push eax 
005d5aac  lea edx, [ebp - 0x5c] 
005d5aaf  push edx 
005d5ab0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d5ab6  add esp, 0x10 
005d5ab9  push eax 
005d5aba  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d5ac0  push eax 
005d5ac1  lea eax, [ebp - 0x40] 
005d5ac4  push eax 
005d5ac5  call edi 
005d5ac7  mov ebx, eax 
005d5ac9  mov eax, 2 
005d5ace  mov dword ptr [ebp - 0x64], eax 
005d5ad1  mov dword ptr [ebp - 0x6c], eax 
005d5ad4  mov ecx, dword ptr [ebx] 
005d5ad6  lea edx, [ebp - 0x44] 
005d5ad9  push edx 
005d5ada  lea eax, [ebp - 0x6c] 
005d5add  push eax 
005d5ade  push ebx 
005d5adf  call dword ptr [ecx + 0x24] 
005d5ae2  test eax, eax 
005d5ae4  jge 0x5d5af5 
005d5ae6  push 0x24 
005d5ae8  push 0x40c928 
005d5aed  push ebx 
005d5aee  push eax 
005d5aef  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d5af5  mov eax, dword ptr [ebp - 0x44] 
005d5af8  mov ecx, dword ptr [eax] 
005d5afa  lea edx, [ebp - 0x48] 
005d5afd  push edx 
005d5afe  push eax 
005d5aff  mov ebx, eax 
005d5b01  call dword ptr [ecx + 0x34] 
005d5b04  test eax, eax 
005d5b06  jge 0x5d5b17 
005d5b08  push 0x34 
005d5b0a  push 0x40c970 
005d5b0f  push ebx 
005d5b10  push eax 
005d5b11  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d5b17  mov eax, dword ptr [ebp - 0x48] 
005d5b1a  sub esp, 0x10 
005d5b1d  mov edx, esp 
005d5b1f  mov ecx, 9 
005d5b24  mov dword ptr [edx], ecx 
005d5b26  mov dword ptr [ebp - 0x7c], ecx 
005d5b29  mov ecx, dword ptr [ebp - 0x78] 
005d5b2c  mov dword ptr [edx + 4], ecx 
005d5b2f  mov ecx, dword ptr [esi] 
005d5b31  mov dword ptr [edx + 8], eax 
005d5b34  mov dword ptr [ebp - 0x74], eax 
005d5b37  mov eax, dword ptr [ebp - 0x70] 
005d5b3a  push 1 
005d5b3c  push esi 
005d5b3d  mov dword ptr [ebp - 0x48], 0 
005d5b44  mov dword ptr [edx + 0xc], eax 
005d5b47  call dword ptr [ecx + 0x35c] 
005d5b4d  push eax 
005d5b4e  lea edx, [ebp - 0x4c] 
005d5b51  push edx 
005d5b52  call edi 
005d5b54  mov ebx, dword ptr [0x5ea4fc] 
005d5b5a  push eax 
005d5b5b  call ebx 
005d5b5d  lea eax, [ebp - 0x4c] 
005d5b60  push eax 
005d5b61  lea ecx, [ebp - 0x44] 
005d5b64  push ecx 
005d5b65  lea edx, [ebp - 0x40] 
005d5b68  push edx 
005d5b69  lea eax, [ebp - 0x3c] 
005d5b6c  push eax 
005d5b6d  push 4 
005d5b6f  call dword ptr [0x5ea300] __vbaFreeObjList
005d5b75  add esp, 0x14 
005d5b78  lea ecx, [ebp - 0x7c] 
005d5b7b  push ecx 
005d5b7c  lea edx, [ebp - 0x6c] 
005d5b7f  push edx 
005d5b80  lea eax, [ebp - 0x5c] 
005d5b83  push eax 
005d5b84  push 3 
005d5b86  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d5b8c  mov ecx, dword ptr [esi] 
005d5b8e  add esp, 0x10 
005d5b91  push esi 
005d5b92  call dword ptr [ecx + 0x308] 
005d5b98  push eax 
005d5b99  lea edx, [ebp - 0x3c] 
005d5b9c  push edx 
005d5b9d  call edi 
005d5b9f  mov ecx, dword ptr [eax] 
005d5ba1  lea edx, [ebp - 0x90] 
005d5ba7  push edx 
005d5ba8  push eax 
005d5ba9  mov dword ptr [ebp - 0x98], eax 
005d5baf  call dword ptr [ecx + 0x80] 
005d5bb5  test eax, eax 
005d5bb7  jge 0x5d5bd1 
005d5bb9  mov ecx, dword ptr [ebp - 0x98] 
005d5bbf  push 0x80 
005d5bc4  push 0x40d8e0 
005d5bc9  push ecx 
005d5bca  push eax 
005d5bcb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d5bd1  fld dword ptr [ebp - 0x90] 
005d5bd7  call dword ptr [0x5ea4c0] __vbaFpI2
005d5bdd  mov word ptr [ebp - 0x84], ax 
005d5be4  mov ecx, dword ptr [ebp - 0x84] 
005d5bea  sub esp, 0x10 
005d5bed  mov edx, esp 
005d5bef  mov eax, 2 
005d5bf4  mov dword ptr [edx], eax 
005d5bf6  mov dword ptr [ebp - 0x8c], eax 
005d5bfc  mov eax, dword ptr [ebp - 0x88] 
005d5c02  mov dword ptr [edx + 4], eax 
005d5c05  mov eax, dword ptr [ebp - 0x80] 
005d5c08  mov dword ptr [edx + 8], ecx 
005d5c0b  mov ecx, dword ptr [esi] 
005d5c0d  push 6 
005d5c0f  push esi 
005d5c10  mov dword ptr [edx + 0xc], eax 
005d5c13  call dword ptr [ecx + 0x35c] 
005d5c19  push eax 
005d5c1a  lea edx, [ebp - 0x40] 
005d5c1d  push edx 
005d5c1e  call edi 
005d5c20  push eax 
005d5c21  call ebx 
005d5c23  lea eax, [ebp - 0x40] 
005d5c26  push eax 
005d5c27  lea ecx, [ebp - 0x3c] 
005d5c2a  push ecx 
005d5c2b  push 2 
005d5c2d  call dword ptr [0x5ea300] __vbaFreeObjList
005d5c33  mov edx, dword ptr [esi] 
005d5c35  add esp, 0xc 
005d5c38  push esi 
005d5c39  call dword ptr [edx + 0x308] 
005d5c3f  push eax 
005d5c40  lea eax, [ebp - 0x3c] 
005d5c43  push eax 
005d5c44  call edi 
005d5c46  mov ecx, dword ptr [eax] 
005d5c48  lea edx, [ebp - 0x90] 
005d5c4e  push edx 
005d5c4f  push eax 
005d5c50  mov dword ptr [ebp - 0x98], eax 
005d5c56  call dword ptr [ecx + 0x80] 
005d5c5c  test eax, eax 
005d5c5e  jge 0x5d5c78 
005d5c60  mov ecx, dword ptr [ebp - 0x98] 
005d5c66  push 0x80 
005d5c6b  push 0x40d8e0 
005d5c70  push ecx 
005d5c71  push eax 
005d5c72  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d5c78  fld dword ptr [ebp - 0x90] 
005d5c7e  call dword ptr [0x5ea4c0] __vbaFpI2
005d5c84  mov word ptr [ebp - 0x84], ax 
005d5c8b  mov ecx, dword ptr [ebp - 0x84] 
005d5c91  sub esp, 0x10 
005d5c94  mov edx, esp 
005d5c96  mov eax, 2 
005d5c9b  mov dword ptr [edx], eax 
005d5c9d  mov dword ptr [ebp - 0x8c], eax 
005d5ca3  mov eax, dword ptr [ebp - 0x88] 
005d5ca9  mov dword ptr [edx + 4], eax 
005d5cac  mov eax, dword ptr [ebp - 0x80] 
005d5caf  mov dword ptr [edx + 8], ecx 
005d5cb2  mov ecx, dword ptr [esi] 
005d5cb4  push 7 
005d5cb6  push esi 
005d5cb7  mov dword ptr [edx + 0xc], eax 
005d5cba  call dword ptr [ecx + 0x35c] 
005d5cc0  push eax 
005d5cc1  lea edx, [ebp - 0x40] 
005d5cc4  push edx 
005d5cc5  call edi 
005d5cc7  push eax 
005d5cc8  call ebx 
005d5cca  lea eax, [ebp - 0x40] 
005d5ccd  push eax 
005d5cce  lea ecx, [ebp - 0x3c] 
005d5cd1  push ecx 
005d5cd2  push 2 
005d5cd4  call dword ptr [0x5ea300] __vbaFreeObjList
005d5cda  add esp, 0xc 
005d5cdd  lea edx, [esi + 0x124] 
005d5ce3  push edx 
005d5ce4  call dword ptr [0x5ea450] __vbaI2Var
005d5cea  mov edx, dword ptr [ebp - 0x88] 
005d5cf0  sub esp, 0x10 
005d5cf3  mov word ptr [ebp - 0x84], ax 
005d5cfa  mov ecx, esp 
005d5cfc  mov eax, 2 
005d5d01  mov dword ptr [ecx], eax 
005d5d03  mov dword ptr [ebp - 0x8c], eax 
005d5d09  mov eax, dword ptr [ebp - 0x84] 
005d5d0f  mov dword ptr [ecx + 4], edx 
005d5d12  mov edx, dword ptr [ebp - 0x80] 
005d5d15  mov dword ptr [ecx + 8], eax 
005d5d18  mov eax, dword ptr [esi] 
005d5d1a  push 4 
005d5d1c  push esi 
005d5d1d  mov dword ptr [ecx + 0xc], edx 
005d5d20  call dword ptr [eax + 0x35c] 
005d5d26  push eax 
005d5d27  lea ecx, [ebp - 0x3c] 
005d5d2a  push ecx 
005d5d2b  call edi 
005d5d2d  push eax 
005d5d2e  call ebx 
005d5d30  lea ecx, [ebp - 0x3c] 
005d5d33  call dword ptr [0x5ea514] __vbaFreeObj
005d5d39  lea edx, [esi + 0x134] 
005d5d3f  push edx 
005d5d40  call dword ptr [0x5ea450] __vbaI2Var
005d5d46  mov edx, dword ptr [ebp - 0x88] 
005d5d4c  sub esp, 0x10 
005d5d4f  mov word ptr [ebp - 0x84], ax 
005d5d56  mov ecx, esp 
005d5d58  mov eax, 2 
005d5d5d  mov dword ptr [ecx], eax 
005d5d5f  mov dword ptr [ebp - 0x8c], eax 
005d5d65  mov eax, dword ptr [ebp - 0x84] 
005d5d6b  mov dword ptr [ecx + 4], edx 
005d5d6e  mov edx, dword ptr [ebp - 0x80] 
005d5d71  mov dword ptr [ecx + 8], eax 
005d5d74  mov eax, dword ptr [esi] 
005d5d76  push 5 
005d5d78  push esi 
005d5d79  mov dword ptr [ecx + 0xc], edx 
005d5d7c  call dword ptr [eax + 0x35c] 
005d5d82  push eax 
005d5d83  lea ecx, [ebp - 0x3c] 
005d5d86  push ecx 
005d5d87  call edi 
005d5d89  push eax 
005d5d8a  call ebx 
005d5d8c  lea ecx, [ebp - 0x3c] 
005d5d8f  call dword ptr [0x5ea514] __vbaFreeObj
005d5d95  mov edx, dword ptr [ebp + 0x14] 
005d5d98  mov eax, dword ptr [edx] 
005d5d9a  mov edi, dword ptr [0x5ea2cc] 
005d5da0  mov ebx, 4 
005d5da5  lea edx, [ebp - 0x8c] 
005d5dab  lea ecx, [esi + 0xcc] 
005d5db1  mov dword ptr [ebp - 0x84], eax 
005d5db7  mov dword ptr [ebp - 0x8c], ebx 
005d5dbd  call edi 
005d5dbf  mov ecx, dword ptr [ebp + 0x18] 
005d5dc2  mov edx, dword ptr [ecx] 
005d5dc4  mov dword ptr [ebp - 0x84], edx 
005d5dca  lea edx, [ebp - 0x8c] 
005d5dd0  lea ecx, [esi + 0xdc] 
005d5dd6  mov dword ptr [ebp - 0x8c], ebx 
005d5ddc  call edi 
005d5dde  mov eax, dword ptr [esi] 
005d5de0  push esi 
005d5de1  call dword ptr [eax + 0x800] 
005d5de7  jmp 0x5d60a0 
005d5dec  lea edx, [ebp - 0x8c] 
005d5df2  mov ecx, 0x5e011c 
005d5df7  mov dword ptr [ebp - 0x84], 1 
005d5e01  mov dword ptr [ebp - 0x8c], 2 
005d5e0b  call ebx 
005d5e0d  mov ecx, dword ptr [esi] 
005d5e0f  push 0x40c928 
005d5e14  push 0 
005d5e16  push 4 
005d5e18  push esi 
005d5e19  call dword ptr [ecx + 0x368] 
005d5e1f  push eax 
005d5e20  lea edx, [ebp - 0x3c] 
005d5e23  push edx 
005d5e24  call edi 
005d5e26  push eax 
005d5e27  lea eax, [ebp - 0x5c] 
005d5e2a  push eax 
005d5e2b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d5e31  add esp, 0x10 
005d5e34  push eax 
005d5e35  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d5e3b  push eax 
005d5e3c  lea ecx, [ebp - 0x40] 
005d5e3f  push ecx 
005d5e40  call edi 
005d5e42  mov ebx, eax 
005d5e44  lea eax, [ebp - 0x44] 
005d5e47  push eax 
005d5e48  lea ecx, [ebp - 0x6c] 
005d5e4b  push ecx 
005d5e4c  mov dword ptr [ebp - 0x64], 1 
005d5e53  mov dword ptr [ebp - 0x6c], 2 
005d5e5a  mov edx, dword ptr [ebx] 
005d5e5c  push ebx 
005d5e5d  call dword ptr [edx + 0x24] 
005d5e60  test eax, eax 
005d5e62  jge 0x5d5e73 
005d5e64  push 0x24 
005d5e66  push 0x40c928 
005d5e6b  push ebx 
005d5e6c  push eax 
005d5e6d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d5e73  mov eax, dword ptr [ebp - 0x44] 
005d5e76  mov edx, dword ptr [eax] 
005d5e78  lea ecx, [ebp - 0x48] 
005d5e7b  push ecx 
005d5e7c  push eax 
005d5e7d  mov ebx, eax 
005d5e7f  call dword ptr [edx + 0x34] 
005d5e82  test eax, eax 
005d5e84  jge 0x5d5e95 
005d5e86  push 0x34 
005d5e88  push 0x40c970 
005d5e8d  push ebx 
005d5e8e  push eax 
005d5e8f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d5e95  mov eax, dword ptr [ebp - 0x48] 
005d5e98  sub esp, 0x10 
005d5e9b  mov edx, esp 
005d5e9d  mov ecx, 9 
005d5ea2  mov dword ptr [edx], ecx 
005d5ea4  mov dword ptr [ebp - 0x7c], ecx 
005d5ea7  mov ecx, dword ptr [ebp - 0x78] 
005d5eaa  mov dword ptr [edx + 4], ecx 
005d5ead  mov ecx, dword ptr [esi] 
005d5eaf  mov dword ptr [edx + 8], eax 
005d5eb2  mov dword ptr [ebp - 0x74], eax 
005d5eb5  mov eax, dword ptr [ebp - 0x70] 
005d5eb8  push 1 
005d5eba  push esi 
005d5ebb  mov dword ptr [ebp - 0x48], 0 
005d5ec2  mov dword ptr [edx + 0xc], eax 
005d5ec5  call dword ptr [ecx + 0x35c] 
005d5ecb  push eax 
005d5ecc  lea edx, [ebp - 0x4c] 
005d5ecf  push edx 
005d5ed0  call edi 
005d5ed2  push eax 
005d5ed3  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d5ed9  lea eax, [ebp - 0x4c] 
005d5edc  push eax 
005d5edd  lea ecx, [ebp - 0x44] 
005d5ee0  push ecx 
005d5ee1  lea edx, [ebp - 0x40] 
005d5ee4  push edx 
005d5ee5  lea eax, [ebp - 0x3c] 
005d5ee8  push eax 
005d5ee9  push 4 
005d5eeb  call dword ptr [0x5ea300] __vbaFreeObjList
005d5ef1  add esp, 0x14 
005d5ef4  lea ecx, [ebp - 0x7c] 
005d5ef7  push ecx 
005d5ef8  lea edx, [ebp - 0x6c] 
005d5efb  push edx 
005d5efc  lea eax, [ebp - 0x5c] 
005d5eff  push eax 
005d5f00  push 3 
005d5f02  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d5f08  mov ecx, dword ptr [esi] 
005d5f0a  add esp, 0x10 
005d5f0d  push esi 
005d5f0e  call dword ptr [ecx + 0x308] 
005d5f14  push eax 
005d5f15  lea edx, [ebp - 0x3c] 
005d5f18  push edx 
005d5f19  call edi 
005d5f1b  lea ecx, [ebp - 0x90] 
005d5f21  mov ebx, eax 
005d5f23  mov eax, dword ptr [ebx] 
005d5f25  push ecx 
005d5f26  push ebx 
005d5f27  call dword ptr [eax + 0x88] 
005d5f2d  test eax, eax 
005d5f2f  jge 0x5d5f43 
005d5f31  push 0x88 
005d5f36  push 0x40d8e0 
005d5f3b  push ebx 
005d5f3c  push eax 
005d5f3d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d5f43  mov edx, dword ptr [esi] 
005d5f45  push esi 
005d5f46  call dword ptr [edx + 0x308] 
005d5f4c  push eax 
005d5f4d  lea eax, [ebp - 0x40] 
005d5f50  push eax 
005d5f51  call edi 
005d5f53  lea edx, [ebp - 0x94] 
005d5f59  mov edi, eax 
005d5f5b  mov ecx, dword ptr [edi] 
005d5f5d  push edx 
005d5f5e  push edi 
005d5f5f  call dword ptr [ecx + 0x88] 
005d5f65  test eax, eax 
005d5f67  jge 0x5d5f7b 
005d5f69  push 0x88 
005d5f6e  push 0x40d8e0 
005d5f73  push edi 
005d5f74  push eax 
005d5f75  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d5f7b  mov ebx, dword ptr [ebp + 0x18] 
005d5f7e  fld dword ptr [ebx] 
005d5f80  fadd dword ptr [ebp - 0x90] 
005d5f86  cmp dword ptr [0x5e0000], 0 
005d5f8d  jne 0x5d5f97 
005d5f8f  fdiv dword ptr [0x402078] 
005d5f95  jmp 0x5d5fa2 
005d5f97  push dword ptr [0x402078] 
005d5f9d  call 0x402388 
005d5fa2  cmp dword ptr [0x5e0000], 0 
005d5fa9  jne 0x5d5fb3 
005d5fab  fdiv dword ptr [ebp - 0x94] 
005d5fb1  jmp 0x5d5fbe 
005d5fb3  push dword ptr [ebp - 0x94] 
005d5fb9  call 0x402388 
005d5fbe  fnstsw ax 
005d5fc0  test al, 0xd 
005d5fc2  jne 0x5d6114 
005d5fc8  call dword ptr [0x5ea504] __vbaFPInt
005d5fce  fmul dword ptr [0x402068] 
005d5fd4  mov edi, dword ptr [0x5ea2cc] 
005d5fda  lea edx, [ebp - 0x8c] 
005d5fe0  fstp dword ptr [ebp - 0x84] 
005d5fe6  fnstsw ax 
005d5fe8  test al, 0xd 
005d5fea  jne 0x5d6114 
005d5ff0  lea ecx, [ebp - 0x34] 
005d5ff3  mov dword ptr [ebp - 0x8c], 4 
005d5ffd  call edi 
005d5fff  lea eax, [ebp - 0x40] 
005d6002  push eax 
005d6003  lea ecx, [ebp - 0x3c] 
005d6006  push ecx 
005d6007  push 2 
005d6009  call dword ptr [0x5ea300] __vbaFreeObjList
005d600f  mov edx, dword ptr [ebp + 0x14] 
005d6012  mov eax, dword ptr [edx] 
005d6014  add esp, 0xc 
005d6017  lea edx, [ebp - 0x8c] 
005d601d  lea ecx, [esi + 0xcc] 
005d6023  mov dword ptr [ebp - 0x84], eax 
005d6029  mov dword ptr [ebp - 0x8c], 4 
005d6033  call edi 
005d6035  mov ecx, dword ptr [ebx] 
005d6037  mov dword ptr [ebp - 0x84], ecx 
005d603d  lea edx, [ebp - 0x8c] 
005d6043  lea ecx, [esi + 0xdc] 
005d6049  mov dword ptr [ebp - 0x8c], 4 
005d6053  call edi 
005d6055  mov edx, dword ptr [esi] 
005d6057  push esi 
005d6058  call dword ptr [edx + 0x804] 
005d605e  jmp 0x5d60a0 
005d6060  lea edx, [ebp - 0x8c] 
005d6066  mov ecx, 0x5e011c 
005d606b  mov dword ptr [ebp - 0x84], 0 
005d6075  mov dword ptr [ebp - 0x8c], 2 
005d607f  call ebx 
005d6081  mov eax, dword ptr [esi] 
005d6083  push esi 
005d6084  call dword ptr [eax + 0x774] 
005d608a  test eax, eax 
005d608c  jge 0x5d60a0 
005d608e  push 0x774 
005d6093  push 0x40cc9c 
005d6098  push esi 
005d6099  push eax 
005d609a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d60a0  xor edi, edi 
005d60a2  mov dword ptr [ebp - 4], edi 
005d60a5  wait  
005d60a6  push 0x5d60f5 
005d60ab  jmp 0x5d60e4 
005d60ad  lea ecx, [ebp - 0x4c] 
005d60b0  push ecx 
005d60b1  lea edx, [ebp - 0x48] 
005d60b4  push edx 
005d60b5  lea eax, [ebp - 0x44] 
005d60b8  push eax 
005d60b9  lea ecx, [ebp - 0x40] 
005d60bc  push ecx 
005d60bd  lea edx, [ebp - 0x3c] 
005d60c0  push edx 
005d60c1  push 5 
005d60c3  call dword ptr [0x5ea300] __vbaFreeObjList
005d60c9  add esp, 0x18 
005d60cc  lea eax, [ebp - 0x7c] 
005d60cf  push eax 
005d60d0  lea ecx, [ebp - 0x6c] 
005d60d3  push ecx 
005d60d4  lea edx, [ebp - 0x5c] 
005d60d7  push edx 
005d60d8  push 3 
005d60da  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d60e0  add esp, 0x10 
005d60e3  ret  
005d60e4  mov esi, dword ptr [0x5ea2d8] 
005d60ea  lea ecx, [ebp - 0x24] 
005d60ed  call esi 
005d60ef  lea ecx, [ebp - 0x34] 
005d60f2  jmp esi 
005d60f4  ret  
005d60f5  mov eax, dword ptr [ebp + 8] 
005d60f8  mov ecx, dword ptr [eax] 
005d60fa  push eax 
005d60fb  call dword ptr [ecx + 8] 
005d60fe  mov ecx, dword ptr [ebp - 0x14] 
005d6101  mov eax, dword ptr [ebp - 4] 
005d6104  pop edi 
005d6105  pop esi 
005d6106  mov dword ptr fs:[0], ecx 
005d610d  pop ebx 
005d610e  mov esp, ebp 
005d6110  pop ebp 
005d6111  ret 0x14 
005d6114  jmp 0x40237c 
005d6119  nop  
005d611a  nop  
005d611b  nop  
005d611c  nop  
005d611d  nop  
005d611e  nop  
005d611f  nop  
