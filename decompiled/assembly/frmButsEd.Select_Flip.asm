005658f0  push ebp 
005658f1  mov ebp, esp 
005658f3  sub esp, 0xc 
005658f6  push 0x402376 
005658fb  mov eax, dword ptr fs:[0] 
00565901  push eax 
00565902  mov dword ptr fs:[0], esp 
00565909  sub esp, 0xa0 
0056590f  push ebx 
00565910  push esi 
00565911  mov esi, dword ptr [ebp + 8] 
00565914  mov eax, dword ptr [esi] 
00565916  push edi 
00565917  mov dword ptr [ebp - 0xc], esp 
0056591a  xor ebx, ebx 
0056591c  mov dword ptr [ebp - 8], 0x4012a0 
00565923  push esi 
00565924  mov dword ptr [ebp - 4], ebx 
00565927  call dword ptr [eax + 4] 
0056592a  mov ecx, dword ptr [esi] 
0056592c  push esi 
0056592d  mov dword ptr [ebp - 0x18], ebx 
00565930  mov dword ptr [ebp - 0x1c], ebx 
00565933  mov dword ptr [ebp - 0x20], ebx 
00565936  mov dword ptr [ebp - 0x24], ebx 
00565939  mov dword ptr [ebp - 0x28], ebx 
0056593c  mov dword ptr [ebp - 0x2c], ebx 
0056593f  mov dword ptr [ebp - 0x30], ebx 
00565942  mov dword ptr [ebp - 0x40], ebx 
00565945  mov dword ptr [ebp - 0x50], ebx 
00565948  mov dword ptr [ebp - 0x60], ebx 
0056594b  call dword ptr [ecx + 0x3a4] 
00565951  mov edi, dword ptr [0x5ea358] 
00565957  push eax 
00565958  lea edx, [ebp - 0x1c] 
0056595b  push edx 
0056595c  call edi 
0056595e  mov ecx, dword ptr [eax] 
00565960  lea edx, [ebp - 0x18] 
00565963  push edx 
00565964  push eax 
00565965  mov dword ptr [ebp - 0x84], eax 
0056596b  call dword ptr [ecx + 0x130] 
00565971  cmp eax, ebx 
00565973  jge 0x56598d 
00565975  mov ecx, dword ptr [ebp - 0x84] 
0056597b  push 0x130 
00565980  push 0x40dec4 
00565985  push ecx 
00565986  push eax 
00565987  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056598d  mov edx, dword ptr [ebp - 0x18] 
00565990  push edx 
00565991  call dword ptr [0x5ea518] rtcR8ValFromBstr
00565997  call dword ptr [0x5ea384] __vbaFpR8
0056599d  fcomp qword ptr [0x401248] 
005659a3  mov dword ptr [ebp - 0xac], 1 
005659ad  fnstsw ax 
005659af  test ah, 0x40 
005659b2  jne 0x5659ba 
005659b4  mov dword ptr [ebp - 0xac], ebx 
005659ba  lea ecx, [ebp - 0x18] 
005659bd  call dword ptr [0x5ea510] __vbaFreeStr
005659c3  lea ecx, [ebp - 0x1c] 
005659c6  call dword ptr [0x5ea514] __vbaFreeObj
005659cc  mov eax, dword ptr [ebp - 0xac] 
005659d2  neg eax 
005659d4  test ax, ax 
005659d7  je 0x565c3b 
005659dd  lea edx, [ebp - 0x60] 
005659e0  mov ecx, 0x5e0224 
005659e5  mov dword ptr [ebp - 0x58], 5 
005659ec  mov dword ptr [ebp - 0x60], 2 
005659f3  call dword ptr [0x5ea2cc] __vbaVarMove
005659f9  mov eax, dword ptr [esi] 
005659fb  push esi 
005659fc  call dword ptr [eax + 0x3a4] 
00565a02  push eax 
00565a03  lea ecx, [ebp - 0x1c] 
00565a06  push ecx 
00565a07  call edi 
00565a09  mov ebx, dword ptr [eax] 
00565a0b  push 5 
00565a0d  mov dword ptr [ebp - 0x84], eax 
00565a13  call dword ptr [0x5ea2b8] __vbaStrI2
00565a19  mov edx, eax 
00565a1b  lea ecx, [ebp - 0x18] 
00565a1e  call dword ptr [0x5ea4e8] __vbaStrMove
00565a24  mov dword ptr [ebp - 0xb0], ebx 
00565a2a  mov ebx, dword ptr [ebp - 0x84] 
00565a30  mov edx, dword ptr [ebp - 0xb0] 
00565a36  push eax 
00565a37  push ebx 
00565a38  call dword ptr [edx + 0x134] 
00565a3e  test eax, eax 
00565a40  jge 0x565a54 
00565a42  push 0x134 
00565a47  push 0x40dec4 
00565a4c  push ebx 
00565a4d  push eax 
00565a4e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00565a54  lea ecx, [ebp - 0x18] 
00565a57  call dword ptr [0x5ea510] __vbaFreeStr
00565a5d  lea ecx, [ebp - 0x1c] 
00565a60  call dword ptr [0x5ea514] __vbaFreeObj
00565a66  mov eax, dword ptr [esi] 
00565a68  push esi 
00565a69  call dword ptr [eax + 0x34c] 
00565a6f  push eax 
00565a70  lea ecx, [ebp - 0x30] 
00565a73  push ecx 
00565a74  call edi 
00565a76  mov edx, dword ptr [esi] 
00565a78  push 0x40c928 
00565a7d  push 0 
00565a7f  push 4 
00565a81  push esi 
00565a82  mov ebx, eax 
00565a84  call dword ptr [edx + 0x3c4] 
00565a8a  push eax 
00565a8b  lea eax, [ebp - 0x1c] 
00565a8e  push eax 
00565a8f  call edi 
00565a91  push eax 
00565a92  lea ecx, [ebp - 0x40] 
00565a95  push ecx 
00565a96  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00565a9c  add esp, 0x10 
00565a9f  push eax 
00565aa0  call dword ptr [0x5ea3d4] __vbaCastObjVar
00565aa6  push eax 
00565aa7  lea edx, [ebp - 0x20] 
00565aaa  push edx 
00565aab  call edi 
00565aad  lea ecx, [ebp - 0x24] 
00565ab0  push ecx 
00565ab1  lea edx, [ebp - 0x50] 
00565ab4  mov esi, eax 
00565ab6  push edx 
00565ab7  mov dword ptr [ebp - 0x48], 0xb 
00565abe  mov dword ptr [ebp - 0x50], 2 
00565ac5  mov eax, dword ptr [esi] 
00565ac7  push esi 
00565ac8  call dword ptr [eax + 0x24] 
00565acb  test eax, eax 
00565acd  jge 0x565ade 
00565acf  push 0x24 
00565ad1  push 0x40c928 
00565ad6  push esi 
00565ad7  push eax 
00565ad8  call dword ptr [0x5ea324] __vbaHresultCheckObj
00565ade  mov eax, dword ptr [ebp - 0x24] 
00565ae1  mov ecx, dword ptr [eax] 
00565ae3  lea edx, [ebp - 0x28] 
00565ae6  push edx 
00565ae7  push eax 
00565ae8  mov esi, eax 
00565aea  call dword ptr [ecx + 0x34] 
00565aed  test eax, eax 
00565aef  jge 0x565b00 
00565af1  push 0x34 
00565af3  push 0x40c970 
00565af8  push esi 
00565af9  push eax 
00565afa  call dword ptr [0x5ea324] __vbaHresultCheckObj
00565b00  mov eax, dword ptr [ebp - 0x28] 
00565b03  push eax 
00565b04  lea eax, [ebp - 0x2c] 
00565b07  mov dword ptr [ebp - 0x28], 0 
00565b0e  mov esi, dword ptr [ebx] 
00565b10  push eax 
00565b11  call edi 
00565b13  push eax 
00565b14  push ebx 
00565b15  call dword ptr [esi + 0x5c] 
00565b18  test eax, eax 
00565b1a  jge 0x565b2b 
00565b1c  push 0x5c 
00565b1e  push 0x40c980 
00565b23  push ebx 
00565b24  push eax 
00565b25  call dword ptr [0x5ea324] __vbaHresultCheckObj
00565b2b  lea ecx, [ebp - 0x30] 
00565b2e  push ecx 
00565b2f  lea edx, [ebp - 0x2c] 
00565b32  push edx 
00565b33  lea eax, [ebp - 0x24] 
00565b36  push eax 
00565b37  lea ecx, [ebp - 0x20] 
00565b3a  push ecx 
00565b3b  lea edx, [ebp - 0x1c] 
00565b3e  push edx 
00565b3f  push 5 
00565b41  call dword ptr [0x5ea300] __vbaFreeObjList
00565b47  add esp, 0x18 
00565b4a  lea eax, [ebp - 0x50] 
00565b4d  push eax 
00565b4e  lea ecx, [ebp - 0x40] 
00565b51  push ecx 
00565b52  push 2 
00565b54  call dword ptr [0x5ea2f0] __vbaFreeVarList
00565b5a  add esp, 0xc 
00565b5d  mov esi, 8 
00565b62  push 0x5e0224 
00565b67  mov dword ptr [ebp - 0x58], 0x40e8c4 
00565b6e  mov dword ptr [ebp - 0x60], esi 
00565b71  mov ebx, 0x40e8f4 
00565b76  call dword ptr [0x5ea4a0] __vbaI4Var
00565b7c  mov dword ptr [ebp - 0x78], eax 
00565b7f  mov eax, dword ptr [0x5e0588] 
00565b84  test eax, eax 
00565b86  jne 0x565b9d 
00565b88  push 0x5e0588 
00565b8d  push 0x4090f8 
00565b92  call dword ptr [0x5ea460] __vbaNew2
00565b98  mov eax, dword ptr [0x5e0588] 
00565b9d  mov ecx, dword ptr [ebp - 0x60] 
00565ba0  sub esp, 0x10 
00565ba3  mov edx, esp 
00565ba5  mov dword ptr [edx], ecx 
00565ba7  mov ecx, dword ptr [ebp - 0x5c] 
00565baa  mov dword ptr [edx + 4], ecx 
00565bad  mov ecx, dword ptr [ebp - 0x58] 
00565bb0  mov dword ptr [edx + 8], ecx 
00565bb3  mov ecx, dword ptr [ebp - 0x54] 
00565bb6  mov dword ptr [edx + 0xc], ecx 
00565bb9  sub esp, 0x10 
00565bbc  mov edx, esp 
00565bbe  mov dword ptr [edx], esi 
00565bc0  mov esi, dword ptr [ebp - 0x6c] 
00565bc3  mov dword ptr [edx + 4], esi 
00565bc6  mov dword ptr [edx + 8], ebx 
00565bc9  mov ebx, dword ptr [ebp - 0x64] 
00565bcc  mov dword ptr [edx + 0xc], ebx 
00565bcf  sub esp, 0x10 
00565bd2  mov edx, esp 
00565bd4  mov ecx, 3 
00565bd9  mov dword ptr [edx], ecx 
00565bdb  mov ecx, dword ptr [ebp - 0x7c] 
00565bde  mov dword ptr [edx + 4], ecx 
00565be1  mov ecx, dword ptr [ebp - 0x78] 
00565be4  mov dword ptr [edx + 8], ecx 
00565be7  mov ecx, dword ptr [ebp - 0x74] 
00565bea  push 3 
00565bec  push 0x1d 
00565bee  mov dword ptr [edx + 0xc], ecx 
00565bf1  mov edx, dword ptr [eax] 
00565bf3  push eax 
00565bf4  call dword ptr [edx + 0x34c] 
00565bfa  push eax 
00565bfb  lea eax, [ebp - 0x1c] 
00565bfe  push eax 
00565bff  call edi 
00565c01  push eax 
00565c02  call dword ptr [0x5ea2e4] __vbaLateIdCall
00565c08  add esp, 0x3c 
00565c0b  lea ecx, [ebp - 0x1c] 
00565c0e  call dword ptr [0x5ea514] __vbaFreeObj
00565c14  mov eax, dword ptr [0x5e0588] 
00565c19  test eax, eax 
00565c1b  mov dword ptr [ebp - 0x58], 0 
00565c22  mov dword ptr [ebp - 0x60], 2 
00565c29  mov dword ptr [ebp - 0x68], 4 
00565c30  jne 0x565ea0 
00565c36  jmp 0x565e8b 
00565c3b  lea edx, [ebp - 0x60] 
00565c3e  mov ecx, 0x5e0224 
00565c43  mov dword ptr [ebp - 0x58], ebx 
00565c46  mov dword ptr [ebp - 0x60], 2 
00565c4d  call dword ptr [0x5ea2cc] __vbaVarMove
00565c53  mov ecx, dword ptr [esi] 
00565c55  push esi 
00565c56  call dword ptr [ecx + 0x3a4] 
00565c5c  push eax 
00565c5d  lea edx, [ebp - 0x1c] 
00565c60  push edx 
00565c61  call edi 
00565c63  mov edx, dword ptr [eax] 
00565c65  push ebx 
00565c66  mov dword ptr [ebp - 0x84], eax 
00565c6c  mov dword ptr [ebp - 0xb4], edx 
00565c72  call dword ptr [0x5ea2b8] __vbaStrI2
00565c78  mov edx, eax 
00565c7a  lea ecx, [ebp - 0x18] 
00565c7d  call dword ptr [0x5ea4e8] __vbaStrMove
00565c83  mov ebx, dword ptr [ebp - 0x84] 
00565c89  push eax 
00565c8a  mov eax, dword ptr [ebp - 0xb4] 
00565c90  push ebx 
00565c91  call dword ptr [eax + 0x134] 
00565c97  test eax, eax 
00565c99  jge 0x565cad 
00565c9b  push 0x134 
00565ca0  push 0x40dec4 
00565ca5  push ebx 
00565ca6  push eax 
00565ca7  call dword ptr [0x5ea324] __vbaHresultCheckObj
00565cad  lea ecx, [ebp - 0x18] 
00565cb0  call dword ptr [0x5ea510] __vbaFreeStr
00565cb6  lea ecx, [ebp - 0x1c] 
00565cb9  call dword ptr [0x5ea514] __vbaFreeObj
00565cbf  mov ecx, dword ptr [esi] 
00565cc1  push esi 
00565cc2  call dword ptr [ecx + 0x34c] 
00565cc8  push eax 
00565cc9  lea edx, [ebp - 0x30] 
00565ccc  push edx 
00565ccd  call edi 
00565ccf  push 0x40c928 
00565cd4  push 0 
00565cd6  push 4 
00565cd8  mov ebx, eax 
00565cda  mov eax, dword ptr [esi] 
00565cdc  push esi 
00565cdd  call dword ptr [eax + 0x3c4] 
00565ce3  push eax 
00565ce4  lea ecx, [ebp - 0x1c] 
00565ce7  push ecx 
00565ce8  call edi 
00565cea  push eax 
00565ceb  lea edx, [ebp - 0x40] 
00565cee  push edx 
00565cef  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00565cf5  add esp, 0x10 
00565cf8  push eax 
00565cf9  call dword ptr [0x5ea3d4] __vbaCastObjVar
00565cff  push eax 
00565d00  lea eax, [ebp - 0x20] 
00565d03  push eax 
00565d04  call edi 
00565d06  mov esi, eax 
00565d08  lea edx, [ebp - 0x24] 
00565d0b  push edx 
00565d0c  lea eax, [ebp - 0x50] 
00565d0f  push eax 
00565d10  mov dword ptr [ebp - 0x48], 5 
00565d17  mov dword ptr [ebp - 0x50], 2 
00565d1e  mov ecx, dword ptr [esi] 
00565d20  push esi 
00565d21  call dword ptr [ecx + 0x24] 
00565d24  test eax, eax 
00565d26  jge 0x565d37 
00565d28  push 0x24 
00565d2a  push 0x40c928 
00565d2f  push esi 
00565d30  push eax 
00565d31  call dword ptr [0x5ea324] __vbaHresultCheckObj
00565d37  mov eax, dword ptr [ebp - 0x24] 
00565d3a  mov ecx, dword ptr [eax] 
00565d3c  lea edx, [ebp - 0x28] 
00565d3f  push edx 
00565d40  push eax 
00565d41  mov esi, eax 
00565d43  call dword ptr [ecx + 0x34] 
00565d46  test eax, eax 
00565d48  jge 0x565d59 
00565d4a  push 0x34 
00565d4c  push 0x40c970 
00565d51  push esi 
00565d52  push eax 
00565d53  call dword ptr [0x5ea324] __vbaHresultCheckObj
00565d59  mov eax, dword ptr [ebp - 0x28] 
00565d5c  push eax 
00565d5d  lea eax, [ebp - 0x2c] 
00565d60  mov dword ptr [ebp - 0x28], 0 
00565d67  mov esi, dword ptr [ebx] 
00565d69  push eax 
00565d6a  call edi 
00565d6c  push eax 
00565d6d  push ebx 
00565d6e  call dword ptr [esi + 0x5c] 
00565d71  test eax, eax 
00565d73  jge 0x565d84 
00565d75  push 0x5c 
00565d77  push 0x40c980 
00565d7c  push ebx 
00565d7d  push eax 
00565d7e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00565d84  lea ecx, [ebp - 0x30] 
00565d87  push ecx 
00565d88  lea edx, [ebp - 0x2c] 
00565d8b  push edx 
00565d8c  lea eax, [ebp - 0x24] 
00565d8f  push eax 
00565d90  lea ecx, [ebp - 0x20] 
00565d93  push ecx 
00565d94  lea edx, [ebp - 0x1c] 
00565d97  push edx 
00565d98  push 5 
00565d9a  call dword ptr [0x5ea300] __vbaFreeObjList
00565da0  add esp, 0x18 
00565da3  lea eax, [ebp - 0x50] 
00565da6  push eax 
00565da7  lea ecx, [ebp - 0x40] 
00565daa  push ecx 
00565dab  push 2 
00565dad  call dword ptr [0x5ea2f0] __vbaFreeVarList
00565db3  add esp, 0xc 
00565db6  mov esi, 8 
00565dbb  push 0x5e0224 
00565dc0  mov dword ptr [ebp - 0x58], 0x40e8c4 
00565dc7  mov dword ptr [ebp - 0x60], esi 
00565dca  mov ebx, 0x40e8f4 
00565dcf  call dword ptr [0x5ea4a0] __vbaI4Var
00565dd5  mov dword ptr [ebp - 0x78], eax 
00565dd8  mov eax, dword ptr [0x5e0588] 
00565ddd  test eax, eax 
00565ddf  jne 0x565df6 
00565de1  push 0x5e0588 
00565de6  push 0x4090f8 
00565deb  call dword ptr [0x5ea460] __vbaNew2
00565df1  mov eax, dword ptr [0x5e0588] 
00565df6  mov ecx, dword ptr [ebp - 0x60] 
00565df9  sub esp, 0x10 
00565dfc  mov edx, esp 
00565dfe  mov dword ptr [edx], ecx 
00565e00  mov ecx, dword ptr [ebp - 0x5c] 
00565e03  mov dword ptr [edx + 4], ecx 
00565e06  mov ecx, dword ptr [ebp - 0x58] 
00565e09  mov dword ptr [edx + 8], ecx 
00565e0c  mov ecx, dword ptr [ebp - 0x54] 
00565e0f  mov dword ptr [edx + 0xc], ecx 
00565e12  sub esp, 0x10 
00565e15  mov edx, esp 
00565e17  mov dword ptr [edx], esi 
00565e19  mov esi, dword ptr [ebp - 0x6c] 
00565e1c  mov dword ptr [edx + 4], esi 
00565e1f  mov dword ptr [edx + 8], ebx 
00565e22  mov ebx, dword ptr [ebp - 0x64] 
00565e25  mov dword ptr [edx + 0xc], ebx 
00565e28  sub esp, 0x10 
00565e2b  mov edx, esp 
00565e2d  mov ecx, 3 
00565e32  mov dword ptr [edx], ecx 
00565e34  mov ecx, dword ptr [ebp - 0x7c] 
00565e37  mov dword ptr [edx + 4], ecx 
00565e3a  mov ecx, dword ptr [ebp - 0x78] 
00565e3d  mov dword ptr [edx + 8], ecx 
00565e40  mov ecx, dword ptr [ebp - 0x74] 
00565e43  push 3 
00565e45  push 0x1d 
00565e47  mov dword ptr [edx + 0xc], ecx 
00565e4a  mov edx, dword ptr [eax] 
00565e4c  push eax 
00565e4d  call dword ptr [edx + 0x34c] 
00565e53  push eax 
00565e54  lea eax, [ebp - 0x1c] 
00565e57  push eax 
00565e58  call edi 
00565e5a  push eax 
00565e5b  call dword ptr [0x5ea2e4] __vbaLateIdCall
00565e61  add esp, 0x3c 
00565e64  lea ecx, [ebp - 0x1c] 
00565e67  call dword ptr [0x5ea514] __vbaFreeObj
00565e6d  mov eax, dword ptr [0x5e0588] 
00565e72  test eax, eax 
00565e74  mov dword ptr [ebp - 0x58], 0 
00565e7b  mov dword ptr [ebp - 0x60], 2 
00565e82  mov dword ptr [ebp - 0x68], 4 
00565e89  jne 0x565ea0 
00565e8b  push 0x5e0588 
00565e90  push 0x4090f8 
00565e95  call dword ptr [0x5ea460] __vbaNew2
00565e9b  mov eax, dword ptr [0x5e0588] 
00565ea0  mov edx, dword ptr [ebp - 0x60] 
00565ea3  sub esp, 0x10 
00565ea6  mov ecx, esp 
00565ea8  mov dword ptr [ecx], edx 
00565eaa  mov edx, dword ptr [ebp - 0x5c] 
00565ead  mov dword ptr [ecx + 4], edx 
00565eb0  mov edx, dword ptr [ebp - 0x58] 
00565eb3  mov dword ptr [ecx + 8], edx 
00565eb6  mov edx, dword ptr [ebp - 0x54] 
00565eb9  mov dword ptr [ecx + 0xc], edx 
00565ebc  sub esp, 0x10 
00565ebf  mov edx, esp 
00565ec1  mov ecx, 2 
00565ec6  mov dword ptr [edx], ecx 
00565ec8  mov ecx, dword ptr [ebp - 0x68] 
00565ecb  mov dword ptr [edx + 4], esi 
00565ece  push 2 
00565ed0  mov dword ptr [edx + 8], ecx 
00565ed3  push 5 
00565ed5  mov dword ptr [edx + 0xc], ebx 
00565ed8  mov edx, dword ptr [eax] 
00565eda  push eax 
00565edb  call dword ptr [edx + 0x34c] 
00565ee1  push eax 
00565ee2  lea eax, [ebp - 0x1c] 
00565ee5  push eax 
00565ee6  call edi 
00565ee8  push eax 
00565ee9  call dword ptr [0x5ea2e4] __vbaLateIdCall
00565eef  add esp, 0x2c 
00565ef2  lea ecx, [ebp - 0x1c] 
00565ef5  call dword ptr [0x5ea514] __vbaFreeObj
00565efb  wait  
00565efc  push 0x565f44 
00565f01  jmp 0x565f43 
00565f03  lea ecx, [ebp - 0x18] 
00565f06  call dword ptr [0x5ea510] __vbaFreeStr
00565f0c  lea ecx, [ebp - 0x30] 
00565f0f  push ecx 
00565f10  lea edx, [ebp - 0x2c] 
00565f13  push edx 
00565f14  lea eax, [ebp - 0x28] 
00565f17  push eax 
00565f18  lea ecx, [ebp - 0x24] 
00565f1b  push ecx 
00565f1c  lea edx, [ebp - 0x20] 
00565f1f  push edx 
00565f20  lea eax, [ebp - 0x1c] 
00565f23  push eax 
00565f24  push 6 
00565f26  call dword ptr [0x5ea300] __vbaFreeObjList
00565f2c  add esp, 0x1c 
00565f2f  lea ecx, [ebp - 0x50] 
00565f32  push ecx 
00565f33  lea edx, [ebp - 0x40] 
00565f36  push edx 
00565f37  push 2 
00565f39  call dword ptr [0x5ea2f0] __vbaFreeVarList
00565f3f  add esp, 0xc 
00565f42  ret  
00565f43  ret  
00565f44  mov eax, dword ptr [ebp + 8] 
00565f47  mov ecx, dword ptr [eax] 
00565f49  push eax 
00565f4a  call dword ptr [ecx + 8] 
00565f4d  mov ecx, dword ptr [ebp - 0x14] 
00565f50  mov eax, dword ptr [ebp - 4] 
00565f53  pop edi 
00565f54  pop esi 
00565f55  mov dword ptr fs:[0], ecx 
00565f5c  pop ebx 
00565f5d  mov esp, ebp 
00565f5f  pop ebp 
00565f60  ret 4 
00565f63  nop  
00565f64  nop  
00565f65  nop  
00565f66  nop  
00565f67  nop  
00565f68  nop  
00565f69  nop  
00565f6a  nop  
00565f6b  nop  
00565f6c  nop  
00565f6d  nop  
00565f6e  nop  
00565f6f  nop  
