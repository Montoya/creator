005d67d0  push ebp 
005d67d1  mov ebp, esp 
005d67d3  sub esp, 8 
005d67d6  push 0x402376 
005d67db  mov eax, dword ptr fs:[0] 
005d67e1  push eax 
005d67e2  mov dword ptr fs:[0], esp 
005d67e9  sub esp, 0xc4 
005d67ef  push ebx 
005d67f0  xor ebx, ebx 
005d67f2  push esi 
005d67f3  mov esi, dword ptr [ebp + 8] 
005d67f6  mov eax, dword ptr [esi] 
005d67f8  push edi 
005d67f9  mov dword ptr [ebp - 8], esp 
005d67fc  push esi 
005d67fd  mov dword ptr [ebp - 4], 0x402208 
005d6804  mov dword ptr [ebp - 0x20], ebx 
005d6807  mov dword ptr [ebp - 0x24], ebx 
005d680a  mov dword ptr [ebp - 0x28], ebx 
005d680d  mov dword ptr [ebp - 0x2c], ebx 
005d6810  mov dword ptr [ebp - 0x30], ebx 
005d6813  mov dword ptr [ebp - 0x40], ebx 
005d6816  mov dword ptr [ebp - 0x50], ebx 
005d6819  mov dword ptr [ebp - 0x60], ebx 
005d681c  mov dword ptr [ebp - 0x70], ebx 
005d681f  mov dword ptr [ebp - 0x80], ebx 
005d6822  mov dword ptr [ebp - 0x90], ebx 
005d6828  mov dword ptr [ebp - 0xa0], ebx 
005d682e  mov dword ptr [ebp - 0xa4], ebx 
005d6834  call dword ptr [eax + 0x308] 
005d683a  mov edi, dword ptr [0x5ea358] 
005d6840  push eax 
005d6841  lea ecx, [ebp - 0x24] 
005d6844  push ecx 
005d6845  call edi 
005d6847  mov edx, dword ptr [eax] 
005d6849  lea ecx, [ebp - 0xa4] 
005d684f  push ecx 
005d6850  push eax 
005d6851  mov dword ptr [ebp - 0xa8], eax 
005d6857  call dword ptr [edx + 0x80] 
005d685d  cmp eax, ebx 
005d685f  jge 0x5d6879 
005d6861  mov edx, dword ptr [ebp - 0xa8] 
005d6867  push 0x80 
005d686c  push 0x40d8e0 
005d6871  push edx 
005d6872  push eax 
005d6873  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d6879  fld dword ptr [ebp - 0xa4] 
005d687f  mov dword ptr [ebp - 0x90], 0x8004 
005d6889  cmp dword ptr [0x5e0000], 0 
005d6890  jne 0x5d689a 
005d6892  fdiv dword ptr [0x402078] 
005d6898  jmp 0x5d68a5 
005d689a  push dword ptr [0x402078] 
005d68a0  call 0x402388 
005d68a5  fstp dword ptr [ebp - 0x88] 
005d68ab  fnstsw ax 
005d68ad  test al, 0xd 
005d68af  jne 0x5d6f69 
005d68b5  lea eax, [esi + 0xec] 
005d68bb  push eax 
005d68bc  lea eax, [ebp - 0x40] 
005d68bf  push eax 
005d68c0  call dword ptr [0x5ea3b0] __vbaVarAbs
005d68c6  push eax 
005d68c7  lea ecx, [ebp - 0x90] 
005d68cd  push ecx 
005d68ce  call dword ptr [0x5ea2ac] __vbaVarTstGt
005d68d4  lea ecx, [ebp - 0x24] 
005d68d7  mov dword ptr [ebp - 0xb0], eax 
005d68dd  call dword ptr [0x5ea514] __vbaFreeObj
005d68e3  cmp word ptr [ebp - 0xb0], bx 
005d68ea  je 0x5d69b9 
005d68f0  mov edx, dword ptr [esi] 
005d68f2  push esi 
005d68f3  call dword ptr [edx + 0x308] 
005d68f9  push eax 
005d68fa  lea eax, [ebp - 0x24] 
005d68fd  push eax 
005d68fe  call edi 
005d6900  mov ecx, dword ptr [eax] 
005d6902  lea edx, [ebp - 0xa4] 
005d6908  push edx 
005d6909  push eax 
005d690a  mov dword ptr [ebp - 0xa8], eax 
005d6910  call dword ptr [ecx + 0x80] 
005d6916  cmp eax, ebx 
005d6918  jge 0x5d6932 
005d691a  mov ecx, dword ptr [ebp - 0xa8] 
005d6920  push 0x80 
005d6925  push 0x40d8e0 
005d692a  push ecx 
005d692b  push eax 
005d692c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d6932  lea ebx, [esi + 0xec] 
005d6938  push ebx 
005d6939  call dword ptr [0x5ea48c] __vbaR8Var
005d693f  sub esp, 8 
005d6942  fstp qword ptr [esp] 
005d6945  call dword ptr [0x5ea304] __vbaR8Sgn
005d694b  movsx edx, ax 
005d694e  mov dword ptr [ebp - 0xbc], edx 
005d6954  lea edx, [ebp - 0x90] 
005d695a  mov ecx, ebx 
005d695c  fild dword ptr [ebp - 0xbc] 
005d6962  mov dword ptr [ebp - 0x90], 4 
005d696c  fstp dword ptr [ebp - 0xc0] 
005d6972  fld dword ptr [ebp - 0xa4] 
005d6978  cmp dword ptr [0x5e0000], 0 
005d697f  jne 0x5d6989 
005d6981  fdiv dword ptr [0x402078] 
005d6987  jmp 0x5d6994 
005d6989  push dword ptr [0x402078] 
005d698f  call 0x402388 
005d6994  fmul dword ptr [ebp - 0xc0] 
005d699a  fstp dword ptr [ebp - 0x88] 
005d69a0  fnstsw ax 
005d69a2  test al, 0xd 
005d69a4  jne 0x5d6f69 
005d69aa  call dword ptr [0x5ea2cc] __vbaVarMove
005d69b0  lea ecx, [ebp - 0x24] 
005d69b3  call dword ptr [0x5ea514] __vbaFreeObj
005d69b9  mov eax, dword ptr [esi] 
005d69bb  push esi 
005d69bc  call dword ptr [eax + 0x308] 
005d69c2  push eax 
005d69c3  lea ecx, [ebp - 0x24] 
005d69c6  push ecx 
005d69c7  call edi 
005d69c9  mov ebx, eax 
005d69cb  mov edx, dword ptr [ebx] 
005d69cd  lea eax, [ebp - 0xa4] 
005d69d3  push eax 
005d69d4  push ebx 
005d69d5  call dword ptr [edx + 0x88] 
005d69db  test eax, eax 
005d69dd  jge 0x5d69f1 
005d69df  push 0x88 
005d69e4  push 0x40d8e0 
005d69e9  push ebx 
005d69ea  push eax 
005d69eb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d69f1  mov ecx, dword ptr [esi + 0xfc] 
005d69f7  call dword ptr [0x5ea350] __vbaI4Abs
005d69fd  mov dword ptr [ebp - 0xc4], eax 
005d6a03  fild dword ptr [ebp - 0xc4] 
005d6a09  fstp qword ptr [ebp - 0xcc] 
005d6a0f  fld dword ptr [ebp - 0xa4] 
005d6a15  cmp dword ptr [0x5e0000], 0 
005d6a1c  jne 0x5d6a26 
005d6a1e  fdiv dword ptr [0x402078] 
005d6a24  jmp 0x5d6a31 
005d6a26  push dword ptr [0x402078] 
005d6a2c  call 0x402388 
005d6a31  fnstsw ax 
005d6a33  test al, 0xd 
005d6a35  jne 0x5d6f69 
005d6a3b  call dword ptr [0x5ea384] __vbaFpR8
005d6a41  fcomp qword ptr [ebp - 0xcc] 
005d6a47  fnstsw ax 
005d6a49  test ah, 1 
005d6a4c  je 0x5d6a55 
005d6a4e  mov ebx, 1 
005d6a53  jmp 0x5d6a57 
005d6a55  xor ebx, ebx 
005d6a57  lea ecx, [ebp - 0x24] 
005d6a5a  call dword ptr [0x5ea514] __vbaFreeObj
005d6a60  neg ebx 
005d6a62  test bx, bx 
005d6a65  je 0x5d6b0b 
005d6a6b  mov ecx, dword ptr [esi] 
005d6a6d  push esi 
005d6a6e  call dword ptr [ecx + 0x308] 
005d6a74  push eax 
005d6a75  lea edx, [ebp - 0x24] 
005d6a78  push edx 
005d6a79  call edi 
005d6a7b  lea ecx, [ebp - 0xa4] 
005d6a81  mov ebx, eax 
005d6a83  mov eax, dword ptr [ebx] 
005d6a85  push ecx 
005d6a86  push ebx 
005d6a87  call dword ptr [eax + 0x88] 
005d6a8d  test eax, eax 
005d6a8f  jge 0x5d6aa3 
005d6a91  push 0x88 
005d6a96  push 0x40d8e0 
005d6a9b  push ebx 
005d6a9c  push eax 
005d6a9d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d6aa3  mov ecx, dword ptr [esi + 0xfc] 
005d6aa9  call dword ptr [0x5ea310] __vbaI4Sgn
005d6aaf  movsx edx, ax 
005d6ab2  mov dword ptr [ebp - 0xd0], edx 
005d6ab8  fild dword ptr [ebp - 0xd0] 
005d6abe  fstp dword ptr [ebp - 0xd4] 
005d6ac4  fld dword ptr [ebp - 0xa4] 
005d6aca  cmp dword ptr [0x5e0000], 0 
005d6ad1  jne 0x5d6adb 
005d6ad3  fdiv dword ptr [0x402078] 
005d6ad9  jmp 0x5d6ae6 
005d6adb  push dword ptr [0x402078] 
005d6ae1  call 0x402388 
005d6ae6  fmul dword ptr [ebp - 0xd4] 
005d6aec  fnstsw ax 
005d6aee  test al, 0xd 
005d6af0  jne 0x5d6f69 
005d6af6  call dword ptr [0x5ea4cc] __vbaFpI4
005d6afc  lea ecx, [ebp - 0x24] 
005d6aff  mov dword ptr [esi + 0xfc], eax 
005d6b05  call dword ptr [0x5ea514] __vbaFreeObj
005d6b0b  mov eax, dword ptr [esi] 
005d6b0d  push 0x40c928 
005d6b12  push 0 
005d6b14  push 4 
005d6b16  push esi 
005d6b17  call dword ptr [eax + 0x364] 
005d6b1d  push eax 
005d6b1e  lea ecx, [ebp - 0x24] 
005d6b21  push ecx 
005d6b22  call edi 
005d6b24  mov ebx, dword ptr [0x5ea3e4] 
005d6b2a  push eax 
005d6b2b  lea edx, [ebp - 0x40] 
005d6b2e  push edx 
005d6b2f  call ebx 
005d6b31  add esp, 0x10 
005d6b34  push eax 
005d6b35  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d6b3b  push eax 
005d6b3c  lea eax, [ebp - 0x28] 
005d6b3f  push eax 
005d6b40  call edi 
005d6b42  lea edx, [ebp - 0x50] 
005d6b45  push edx 
005d6b46  mov dword ptr [ebp - 0x48], 3 
005d6b4d  mov dword ptr [ebp - 0x50], 2 
005d6b54  mov ecx, dword ptr [eax] 
005d6b56  push eax 
005d6b57  mov dword ptr [ebp - 0xa8], eax 
005d6b5d  call dword ptr [ecx + 0x3c] 
005d6b60  test eax, eax 
005d6b62  jge 0x5d6b79 
005d6b64  mov ecx, dword ptr [ebp - 0xa8] 
005d6b6a  push 0x3c 
005d6b6c  push 0x40c928 
005d6b71  push ecx 
005d6b72  push eax 
005d6b73  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d6b79  lea edx, [ebp - 0x28] 
005d6b7c  push edx 
005d6b7d  lea eax, [ebp - 0x24] 
005d6b80  push eax 
005d6b81  push 2 
005d6b83  call dword ptr [0x5ea300] __vbaFreeObjList
005d6b89  add esp, 0xc 
005d6b8c  lea ecx, [ebp - 0x50] 
005d6b8f  push ecx 
005d6b90  lea edx, [ebp - 0x40] 
005d6b93  push edx 
005d6b94  push 2 
005d6b96  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d6b9c  add esp, 0xc 
005d6b9f  lea eax, [esi + 0x124] 
005d6ba5  push eax 
005d6ba6  lea eax, [esi + 0xec] 
005d6bac  push eax 
005d6bad  lea ecx, [ebp - 0x40] 
005d6bb0  push ecx 
005d6bb1  call dword ptr [0x5ea2a8] __vbaVarSub
005d6bb7  push eax 
005d6bb8  call dword ptr [0x5ea450] __vbaI2Var
005d6bbe  mov word ptr [ebp - 0x88], ax 
005d6bc5  mov ecx, dword ptr [ebp - 0x88] 
005d6bcb  sub esp, 0x10 
005d6bce  mov edx, esp 
005d6bd0  mov eax, 2 
005d6bd5  mov dword ptr [edx], eax 
005d6bd7  mov dword ptr [ebp - 0x90], eax 
005d6bdd  mov eax, dword ptr [ebp - 0x8c] 
005d6be3  mov dword ptr [edx + 4], eax 
005d6be6  mov eax, dword ptr [ebp - 0x84] 
005d6bec  mov dword ptr [edx + 8], ecx 
005d6bef  mov ecx, dword ptr [esi] 
005d6bf1  push 4 
005d6bf3  push esi 
005d6bf4  mov dword ptr [edx + 0xc], eax 
005d6bf7  call dword ptr [ecx + 0x35c] 
005d6bfd  push eax 
005d6bfe  lea edx, [ebp - 0x24] 
005d6c01  push edx 
005d6c02  call edi 
005d6c04  push eax 
005d6c05  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d6c0b  lea ecx, [ebp - 0x24] 
005d6c0e  call dword ptr [0x5ea514] __vbaFreeObj
005d6c14  mov eax, dword ptr [esi + 0xfc] 
005d6c1a  lea ecx, [esi + 0x134] 
005d6c20  push ecx 
005d6c21  lea edx, [ebp - 0x90] 
005d6c27  mov dword ptr [ebp - 0x88], eax 
005d6c2d  push edx 
005d6c2e  lea eax, [ebp - 0x40] 
005d6c31  push eax 
005d6c32  mov dword ptr [ebp - 0x90], 3 
005d6c3c  call dword ptr [0x5ea2a8] __vbaVarSub
005d6c42  push eax 
005d6c43  call dword ptr [0x5ea450] __vbaI2Var
005d6c49  mov edx, dword ptr [ebp - 0x9c] 
005d6c4f  sub esp, 0x10 
005d6c52  mov word ptr [ebp - 0x98], ax 
005d6c59  mov ecx, esp 
005d6c5b  mov eax, 2 
005d6c60  mov dword ptr [ecx], eax 
005d6c62  mov dword ptr [ebp - 0xa0], eax 
005d6c68  mov eax, dword ptr [ebp - 0x98] 
005d6c6e  mov dword ptr [ecx + 4], edx 
005d6c71  mov edx, dword ptr [ebp - 0x94] 
005d6c77  mov dword ptr [ecx + 8], eax 
005d6c7a  mov eax, dword ptr [esi] 
005d6c7c  push 5 
005d6c7e  push esi 
005d6c7f  mov dword ptr [ecx + 0xc], edx 
005d6c82  call dword ptr [eax + 0x35c] 
005d6c88  push eax 
005d6c89  lea ecx, [ebp - 0x24] 
005d6c8c  push ecx 
005d6c8d  call edi 
005d6c8f  push eax 
005d6c90  call dword ptr [0x5ea4fc] __vbaLateIdSt
005d6c96  lea ecx, [ebp - 0x24] 
005d6c99  call dword ptr [0x5ea514] __vbaFreeObj
005d6c9f  mov edx, dword ptr [esi] 
005d6ca1  push 0 
005d6ca3  push 0xe 
005d6ca5  push esi 
005d6ca6  call dword ptr [edx + 0x35c] 
005d6cac  push eax 
005d6cad  lea eax, [ebp - 0x24] 
005d6cb0  push eax 
005d6cb1  call edi 
005d6cb3  push eax 
005d6cb4  lea ecx, [ebp - 0x40] 
005d6cb7  push ecx 
005d6cb8  call ebx 
005d6cba  mov edx, dword ptr [esi] 
005d6cbc  add esp, 0x10 
005d6cbf  push 0x40c928 
005d6cc4  push 0 
005d6cc6  push 4 
005d6cc8  push esi 
005d6cc9  call dword ptr [edx + 0x364] 
005d6ccf  push eax 
005d6cd0  lea eax, [ebp - 0x28] 
005d6cd3  push eax 
005d6cd4  call edi 
005d6cd6  push eax 
005d6cd7  lea ecx, [ebp - 0x50] 
005d6cda  push ecx 
005d6cdb  call ebx 
005d6cdd  add esp, 0x10 
005d6ce0  push eax 
005d6ce1  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d6ce7  push eax 
005d6ce8  lea edx, [ebp - 0x2c] 
005d6ceb  push edx 
005d6cec  call edi 
005d6cee  mov ebx, eax 
005d6cf0  push 0x41138c 
005d6cf5  lea eax, [ebp - 0x40] 
005d6cf8  push eax 
005d6cf9  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d6cff  mov dword ptr [ebp - 0x78], eax 
005d6d02  lea edx, [ebp - 0x30] 
005d6d05  push edx 
005d6d06  lea eax, [ebp - 0x80] 
005d6d09  push eax 
005d6d0a  lea edx, [ebp - 0x70] 
005d6d0d  push edx 
005d6d0e  lea eax, [ebp - 0x60] 
005d6d11  push eax 
005d6d12  mov dword ptr [ebp - 0x80], 9 
005d6d19  mov dword ptr [ebp - 0x68], 0x80020004 
005d6d20  mov dword ptr [ebp - 0x70], 0xa 
005d6d27  mov dword ptr [ebp - 0x58], 3 
005d6d2e  mov dword ptr [ebp - 0x60], 2 
005d6d35  mov ecx, dword ptr [ebx] 
005d6d37  push ebx 
005d6d38  call dword ptr [ecx + 0x2c] 
005d6d3b  test eax, eax 
005d6d3d  jge 0x5d6d4e 
005d6d3f  push 0x2c 
005d6d41  push 0x40c928 
005d6d46  push ebx 
005d6d47  push eax 
005d6d48  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d6d4e  mov eax, dword ptr [ebp - 0x30] 
005d6d51  push eax 
005d6d52  lea ecx, [ebp - 0x20] 
005d6d55  push ecx 
005d6d56  mov dword ptr [ebp - 0x30], 0 
005d6d5d  call dword ptr [0x5ea478] __vbaVarSetObj
005d6d63  lea edx, [ebp - 0x2c] 
005d6d66  push edx 
005d6d67  lea eax, [ebp - 0x28] 
005d6d6a  push eax 
005d6d6b  lea ecx, [ebp - 0x24] 
005d6d6e  push ecx 
005d6d6f  push 3 
005d6d71  call dword ptr [0x5ea300] __vbaFreeObjList
005d6d77  add esp, 0x10 
005d6d7a  lea edx, [ebp - 0x80] 
005d6d7d  push edx 
005d6d7e  lea eax, [ebp - 0x70] 
005d6d81  push eax 
005d6d82  lea ecx, [ebp - 0x60] 
005d6d85  push ecx 
005d6d86  lea edx, [ebp - 0x50] 
005d6d89  push edx 
005d6d8a  lea eax, [ebp - 0x40] 
005d6d8d  push eax 
005d6d8e  push 5 
005d6d90  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d6d96  mov ecx, dword ptr [esi] 
005d6d98  add esp, 0x18 
005d6d9b  push esi 
005d6d9c  call dword ptr [ecx + 0x308] 
005d6da2  push eax 
005d6da3  lea edx, [ebp - 0x2c] 
005d6da6  push edx 
005d6da7  call edi 
005d6da9  mov edx, 2 
005d6dae  mov ecx, edx 
005d6db0  mov dword ptr [ebp - 0xa0], edx 
005d6db6  mov dword ptr [ebp - 0x90], edx 
005d6dbc  push 0x41138c 
005d6dc1  mov dword ptr [ebp - 0xa8], eax 
005d6dc7  sub esp, 0x10 
005d6dca  mov dword ptr [ebp - 0x88], ecx 
005d6dd0  mov dword ptr [ebp - 0x98], 3 
005d6dda  mov ebx, dword ptr [eax] 
005d6ddc  mov eax, esp 
005d6dde  mov dword ptr [eax], edx 
005d6de0  mov edx, dword ptr [ebp - 0x8c] 
005d6de6  mov dword ptr [eax + 4], edx 
005d6de9  mov dword ptr [eax + 8], ecx 
005d6dec  mov ecx, dword ptr [ebp - 0x84] 
005d6df2  mov dword ptr [eax + 0xc], ecx 
005d6df5  mov eax, dword ptr [ebp - 0xa0] 
005d6dfb  mov ecx, dword ptr [ebp - 0x9c] 
005d6e01  sub esp, 0x10 
005d6e04  mov edx, esp 
005d6e06  mov dword ptr [edx], eax 
005d6e08  mov eax, dword ptr [ebp - 0x98] 
005d6e0e  mov dword ptr [edx + 4], ecx 
005d6e11  mov ecx, dword ptr [ebp - 0x94] 
005d6e17  push 2 
005d6e19  mov dword ptr [edx + 8], eax 
005d6e1c  push 6 
005d6e1e  mov dword ptr [edx + 0xc], ecx 
005d6e21  mov edx, dword ptr [esi] 
005d6e23  push esi 
005d6e24  call dword ptr [edx + 0x364] 
005d6e2a  push eax 
005d6e2b  lea eax, [ebp - 0x24] 
005d6e2e  push eax 
005d6e2f  call edi 
005d6e31  push eax 
005d6e32  lea ecx, [ebp - 0x40] 
005d6e35  push ecx 
005d6e36  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d6e3c  add esp, 0x30 
005d6e3f  push eax 
005d6e40  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d6e46  push eax 
005d6e47  lea edx, [ebp - 0x28] 
005d6e4a  push edx 
005d6e4b  call edi 
005d6e4d  mov edi, dword ptr [ebp - 0xa8] 
005d6e53  push eax 
005d6e54  push edi 
005d6e55  call dword ptr [ebx + 0x64] 
005d6e58  test eax, eax 
005d6e5a  jge 0x5d6e6b 
005d6e5c  push 0x64 
005d6e5e  push 0x40d8e0 
005d6e63  push edi 
005d6e64  push eax 
005d6e65  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d6e6b  lea eax, [ebp - 0x2c] 
005d6e6e  push eax 
005d6e6f  lea ecx, [ebp - 0x28] 
005d6e72  push ecx 
005d6e73  lea edx, [ebp - 0x24] 
005d6e76  push edx 
005d6e77  push 3 
005d6e79  call dword ptr [0x5ea300] __vbaFreeObjList
005d6e7f  add esp, 0x10 
005d6e82  lea ecx, [ebp - 0x40] 
005d6e85  call dword ptr [0x5ea2d8] __vbaFreeVar
005d6e8b  mov edi, dword ptr [0x5ea414] 
005d6e91  lea eax, [esi + 0xec] 
005d6e97  push eax 
005d6e98  push 0x5e00bc 
005d6e9d  lea eax, [ebp - 0x40] 
005d6ea0  push eax 
005d6ea1  call edi 
005d6ea3  mov ebx, dword ptr [0x5ea2cc] 
005d6ea9  mov edx, eax 
005d6eab  lea ecx, [esi + 0x158] 
005d6eb1  call ebx 
005d6eb3  mov ecx, dword ptr [esi + 0xfc] 
005d6eb9  lea edx, [ebp - 0x90] 
005d6ebf  push edx 
005d6ec0  push 0x5e00bc 
005d6ec5  lea eax, [ebp - 0x40] 
005d6ec8  push eax 
005d6ec9  mov dword ptr [ebp - 0x88], ecx 
005d6ecf  mov dword ptr [ebp - 0x90], 3 
005d6ed9  mov dword ptr [ebp - 0x98], 0xffffffff 
005d6ee3  mov dword ptr [ebp - 0xa0], 2 
005d6eed  call edi 
005d6eef  push eax 
005d6ef0  lea ecx, [ebp - 0xa0] 
005d6ef6  push ecx 
005d6ef7  lea edx, [ebp - 0x50] 
005d6efa  push edx 
005d6efb  call edi 
005d6efd  mov edx, eax 
005d6eff  lea ecx, [esi + 0x168] 
005d6f05  call ebx 
005d6f07  wait  
005d6f08  push 0x5d6f54 
005d6f0d  jmp 0x5d6f4a 
005d6f0f  lea eax, [ebp - 0x30] 
005d6f12  push eax 
005d6f13  lea ecx, [ebp - 0x2c] 
005d6f16  push ecx 
005d6f17  lea edx, [ebp - 0x28] 
005d6f1a  push edx 
005d6f1b  lea eax, [ebp - 0x24] 
005d6f1e  push eax 
005d6f1f  push 4 
005d6f21  call dword ptr [0x5ea300] __vbaFreeObjList
005d6f27  add esp, 0x14 
005d6f2a  lea ecx, [ebp - 0x80] 
005d6f2d  push ecx 
005d6f2e  lea edx, [ebp - 0x70] 
005d6f31  push edx 
005d6f32  lea eax, [ebp - 0x60] 
005d6f35  push eax 
005d6f36  lea ecx, [ebp - 0x50] 
005d6f39  push ecx 
005d6f3a  lea edx, [ebp - 0x40] 
005d6f3d  push edx 
005d6f3e  push 5 
005d6f40  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d6f46  add esp, 0x18 
005d6f49  ret  
005d6f4a  lea ecx, [ebp - 0x20] 
005d6f4d  jmp dword ptr [0x5ea2d8] __vbaFreeVar
005d6f53  ret  
005d6f54  mov ecx, dword ptr [ebp - 0x10] 
005d6f57  pop edi 
005d6f58  pop esi 
005d6f59  xor eax, eax 
005d6f5b  mov dword ptr fs:[0], ecx 
005d6f62  pop ebx 
005d6f63  mov esp, ebp 
005d6f65  pop ebp 
005d6f66  ret 4 
005d6f69  jmp 0x40237c 
005d6f6e  nop  
005d6f6f  nop  
