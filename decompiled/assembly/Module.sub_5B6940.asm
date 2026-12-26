005b6940  push ebp 
005b6941  mov ebp, esp 
005b6943  sub esp, 8 
005b6946  push 0x402376 
005b694b  mov eax, dword ptr fs:[0] 
005b6951  push eax 
005b6952  mov dword ptr fs:[0], esp 
005b6959  sub esp, 0x14c 
005b695f  mov eax, dword ptr [ebp + 8] 
005b6962  mov edx, dword ptr [eax] 
005b6964  push ebx 
005b6965  xor ebx, ebx 
005b6967  push esi 
005b6968  push edi 
005b6969  lea ecx, [ebp - 0xf0] 
005b696f  mov dword ptr [ebp - 8], esp 
005b6972  mov dword ptr [ebp - 4], 0x401ed0 
005b6979  mov dword ptr [ebp - 0x20], ebx 
005b697c  mov dword ptr [ebp - 0x30], ebx 
005b697f  mov dword ptr [ebp - 0x40], ebx 
005b6982  mov dword ptr [ebp - 0x50], ebx 
005b6985  mov dword ptr [ebp - 0x54], ebx 
005b6988  mov dword ptr [ebp - 0x58], ebx 
005b698b  mov dword ptr [ebp - 0x5c], ebx 
005b698e  mov dword ptr [ebp - 0x60], ebx 
005b6991  mov dword ptr [ebp - 0x64], ebx 
005b6994  mov dword ptr [ebp - 0x68], ebx 
005b6997  mov dword ptr [ebp - 0x6c], ebx 
005b699a  mov dword ptr [ebp - 0x70], ebx 
005b699d  mov dword ptr [ebp - 0x74], ebx 
005b69a0  mov dword ptr [ebp - 0x84], ebx 
005b69a6  mov dword ptr [ebp - 0x94], ebx 
005b69ac  mov dword ptr [ebp - 0xa4], ebx 
005b69b2  mov dword ptr [ebp - 0xb4], ebx 
005b69b8  mov dword ptr [ebp - 0xc4], ebx 
005b69be  mov dword ptr [ebp - 0xc8], ebx 
005b69c4  mov dword ptr [ebp - 0xcc], ebx 
005b69ca  mov dword ptr [ebp - 0xf0], ebx 
005b69d0  mov dword ptr [ebp - 0x100], ebx 
005b69d6  mov dword ptr [ebp - 0x110], ebx 
005b69dc  mov dword ptr [ebp - 0x120], ebx 
005b69e2  mov dword ptr [ebp - 0x130], ebx 
005b69e8  call dword ptr [0x5ea474] __vbaStrCopy
005b69ee  mov ecx, dword ptr [ebp - 0xf0] 
005b69f4  mov esi, dword ptr [0x5ea3bc] 
005b69fa  push ecx 
005b69fb  push 0x410dec 
005b6a00  call esi 
005b6a02  test eax, eax 
005b6a04  jne 0x5b7190 
005b6a0a  cmp dword ptr [0x5e0838], ebx 
005b6a10  jne 0x5b6a26 
005b6a12  mov edi, dword ptr [0x5ea460] 
005b6a18  push 0x5e0838 
005b6a1d  push 0x406108 
005b6a22  call edi 
005b6a24  jmp 0x5b6a2c 
005b6a26  mov edi, dword ptr [0x5ea460] 
005b6a2c  mov esi, dword ptr [0x5e0838] 
005b6a32  mov edx, dword ptr [esi] 
005b6a34  push ebx 
005b6a35  push esi 
005b6a36  call dword ptr [edx + 0x94] 
005b6a3c  cmp eax, ebx 
005b6a3e  jge 0x5b6a52 
005b6a40  push 0x94 
005b6a45  push 0x411050 
005b6a4a  push esi 
005b6a4b  push eax 
005b6a4c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b6a52  cmp dword ptr [0x5e0838], ebx 
005b6a58  jne 0x5b6a66 
005b6a5a  push 0x5e0838 
005b6a5f  push 0x406108 
005b6a64  call edi 
005b6a66  mov esi, dword ptr [0x5e0838] 
005b6a6c  mov eax, dword ptr [esi] 
005b6a6e  push ebx 
005b6a6f  push esi 
005b6a70  call dword ptr [eax + 0x1bc] 
005b6a76  cmp eax, ebx 
005b6a78  jge 0x5b6a8c 
005b6a7a  push 0x1bc 
005b6a7f  push 0x411050 
005b6a84  push esi 
005b6a85  push eax 
005b6a86  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b6a8c  lea ecx, [ebp - 0x30] 
005b6a8f  mov esi, 2 
005b6a94  push ecx 
005b6a95  mov dword ptr [ebp - 0x9c], 1 
005b6a9f  mov dword ptr [ebp - 0xa4], esi 
005b6aa5  call dword ptr [0x5ea450] __vbaI2Var
005b6aab  mov word ptr [ebp - 0xac], ax 
005b6ab2  mov eax, dword ptr [0x5e0588] 
005b6ab7  cmp eax, ebx 
005b6ab9  mov dword ptr [ebp - 0xb4], esi 
005b6abf  jne 0x5b6ad2 
005b6ac1  push 0x5e0588 
005b6ac6  push 0x4090f8 
005b6acb  call edi 
005b6acd  mov eax, dword ptr [0x5e0588] 
005b6ad2  mov ecx, dword ptr [ebp - 0xa4] 
005b6ad8  sub esp, 0x10 
005b6adb  mov edx, esp 
005b6add  mov dword ptr [edx], ecx 
005b6adf  mov ecx, dword ptr [ebp - 0xa0] 
005b6ae5  mov dword ptr [edx + 4], ecx 
005b6ae8  mov ecx, dword ptr [ebp - 0x9c] 
005b6aee  mov dword ptr [edx + 8], ecx 
005b6af1  mov ecx, dword ptr [ebp - 0x98] 
005b6af7  mov dword ptr [edx + 0xc], ecx 
005b6afa  mov ecx, dword ptr [ebp - 0xb4] 
005b6b00  sub esp, 0x10 
005b6b03  mov edx, esp 
005b6b05  mov dword ptr [edx], ecx 
005b6b07  mov ecx, dword ptr [ebp - 0xb0] 
005b6b0d  mov dword ptr [edx + 4], ecx 
005b6b10  mov ecx, dword ptr [ebp - 0xac] 
005b6b16  mov dword ptr [edx + 8], ecx 
005b6b19  mov ecx, dword ptr [ebp - 0xa8] 
005b6b1f  push 2 
005b6b21  push 5 
005b6b23  mov dword ptr [edx + 0xc], ecx 
005b6b26  mov edx, dword ptr [eax] 
005b6b28  push eax 
005b6b29  call dword ptr [edx + 0x34c] 
005b6b2f  mov edi, dword ptr [0x5ea358] 
005b6b35  push eax 
005b6b36  lea eax, [ebp - 0x5c] 
005b6b39  push eax 
005b6b3a  call edi 
005b6b3c  push eax 
005b6b3d  call dword ptr [0x5ea2e4] __vbaLateIdCall
005b6b43  mov ebx, dword ptr [0x5ea514] 
005b6b49  add esp, 0x2c 
005b6b4c  lea ecx, [ebp - 0x5c] 
005b6b4f  call ebx 
005b6b51  mov eax, dword ptr [0x5e07d4] 
005b6b56  test eax, eax 
005b6b58  jne 0x5b6b6a 
005b6b5a  push 0x5e07d4 
005b6b5f  push 0x4053c8 
005b6b64  call dword ptr [0x5ea460] __vbaNew2
005b6b6a  mov esi, dword ptr [0x5e07d4] 
005b6b70  mov ecx, dword ptr [esi] 
005b6b72  push 0 
005b6b74  push esi 
005b6b75  call dword ptr [ecx + 0x94] 
005b6b7b  test eax, eax 
005b6b7d  jge 0x5b6b91 
005b6b7f  push 0x94 
005b6b84  push 0x40ecb4 
005b6b89  push esi 
005b6b8a  push eax 
005b6b8b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b6b91  mov eax, dword ptr [0x5e0600] 
005b6b96  test eax, eax 
005b6b98  jne 0x5b6baf 
005b6b9a  push 0x5e0600 
005b6b9f  push 0x40a204 
005b6ba4  call dword ptr [0x5ea460] __vbaNew2
005b6baa  mov eax, dword ptr [0x5e0600] 
005b6baf  mov edx, dword ptr [eax] 
005b6bb1  push eax 
005b6bb2  call dword ptr [edx + 0x304] 
005b6bb8  push eax 
005b6bb9  lea eax, [ebp - 0x5c] 
005b6bbc  push eax 
005b6bbd  call edi 
005b6bbf  mov esi, eax 
005b6bc1  mov ecx, dword ptr [esi] 
005b6bc3  push -1 
005b6bc5  push esi 
005b6bc6  call dword ptr [ecx + 0x9c] 
005b6bcc  test eax, eax 
005b6bce  jge 0x5b6be2 
005b6bd0  push 0x9c 
005b6bd5  push 0x40d8e0 
005b6bda  push esi 
005b6bdb  push eax 
005b6bdc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b6be2  lea ecx, [ebp - 0x5c] 
005b6be5  call ebx 
005b6be7  mov eax, dword ptr [0x5e0600] 
005b6bec  test eax, eax 
005b6bee  jne 0x5b6c05 
005b6bf0  push 0x5e0600 
005b6bf5  push 0x40a204 
005b6bfa  call dword ptr [0x5ea460] __vbaNew2
005b6c00  mov eax, dword ptr [0x5e0600] 
005b6c05  mov edx, dword ptr [eax] 
005b6c07  push eax 
005b6c08  call dword ptr [edx + 0x368] 
005b6c0e  push eax 
005b6c0f  lea eax, [ebp - 0x5c] 
005b6c12  push eax 
005b6c13  call edi 
005b6c15  mov esi, eax 
005b6c17  mov ecx, dword ptr [esi] 
005b6c19  push 0 
005b6c1b  push esi 
005b6c1c  call dword ptr [ecx + 0x9c] 
005b6c22  test eax, eax 
005b6c24  jge 0x5b6c38 
005b6c26  push 0x9c 
005b6c2b  push 0x40d8e0 
005b6c30  push esi 
005b6c31  push eax 
005b6c32  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b6c38  lea ecx, [ebp - 0x5c] 
005b6c3b  call ebx 
005b6c3d  mov eax, dword ptr [0x5e05b0] 
005b6c42  test eax, eax 
005b6c44  jne 0x5b6c5b 
005b6c46  push 0x5e05b0 
005b6c4b  push 0x40802c 
005b6c50  call dword ptr [0x5ea460] __vbaNew2
005b6c56  mov eax, dword ptr [0x5e05b0] 
005b6c5b  mov edx, dword ptr [eax] 
005b6c5d  push eax 
005b6c5e  call dword ptr [edx + 0x2fc] 
005b6c64  push eax 
005b6c65  lea eax, [ebp - 0x5c] 
005b6c68  push eax 
005b6c69  call edi 
005b6c6b  mov esi, eax 
005b6c6d  mov ecx, dword ptr [esi] 
005b6c6f  push 0 
005b6c71  push esi 
005b6c72  call dword ptr [ecx + 0x9c] 
005b6c78  test eax, eax 
005b6c7a  jge 0x5b6c8e 
005b6c7c  push 0x9c 
005b6c81  push 0x40d8e0 
005b6c86  push esi 
005b6c87  push eax 
005b6c88  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b6c8e  lea ecx, [ebp - 0x5c] 
005b6c91  call ebx 
005b6c93  mov eax, dword ptr [0x5e05b0] 
005b6c98  test eax, eax 
005b6c9a  jne 0x5b6cac 
005b6c9c  push 0x5e05b0 
005b6ca1  push 0x40802c 
005b6ca6  call dword ptr [0x5ea460] __vbaNew2
005b6cac  mov esi, dword ptr [0x5e05b0] 
005b6cb2  mov edx, dword ptr [esi] 
005b6cb4  lea eax, [ebp - 0xc8] 
005b6cba  push eax 
005b6cbb  push esi 
005b6cbc  call dword ptr [edx + 0x80] 
005b6cc2  test eax, eax 
005b6cc4  jge 0x5b6cd8 
005b6cc6  push 0x80 
005b6ccb  push 0x40d1d0 
005b6cd0  push esi 
005b6cd1  push eax 
005b6cd2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b6cd8  mov eax, dword ptr [0x5e05b0] 
005b6cdd  test eax, eax 
005b6cdf  jne 0x5b6cf6 
005b6ce1  push 0x5e05b0 
005b6ce6  push 0x40802c 
005b6ceb  call dword ptr [0x5ea460] __vbaNew2
005b6cf1  mov eax, dword ptr [0x5e05b0] 
005b6cf6  mov ecx, dword ptr [eax] 
005b6cf8  push eax 
005b6cf9  call dword ptr [ecx + 0x30c] 
005b6cff  push eax 
005b6d00  lea edx, [ebp - 0x60] 
005b6d03  push edx 
005b6d04  call edi 
005b6d06  mov esi, eax 
005b6d08  mov eax, dword ptr [0x5e05b0] 
005b6d0d  test eax, eax 
005b6d0f  jne 0x5b6d26 
005b6d11  push 0x5e05b0 
005b6d16  push 0x40802c 
005b6d1b  call dword ptr [0x5ea460] __vbaNew2
005b6d21  mov eax, dword ptr [0x5e05b0] 
005b6d26  mov ecx, dword ptr [eax] 
005b6d28  push eax 
005b6d29  call dword ptr [ecx + 0x30c] 
005b6d2f  push eax 
005b6d30  lea edx, [ebp - 0x5c] 
005b6d33  push edx 
005b6d34  call edi 
005b6d36  lea ecx, [ebp - 0xcc] 
005b6d3c  mov edi, eax 
005b6d3e  mov eax, dword ptr [edi] 
005b6d40  push ecx 
005b6d41  push edi 
005b6d42  call dword ptr [eax + 0x88] 
005b6d48  test eax, eax 
005b6d4a  jge 0x5b6d5e 
005b6d4c  push 0x88 
005b6d51  push 0x40d8e0 
005b6d56  push edi 
005b6d57  push eax 
005b6d58  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b6d5e  mov eax, dword ptr [ebp - 0xcc] 
005b6d64  mov edx, dword ptr [ebp - 0xc8] 
005b6d6a  sub esp, 0x10 
005b6d6d  mov ebx, esp 
005b6d6f  mov ecx, 4 
005b6d74  mov dword ptr [ebx], ecx 
005b6d76  mov dword ptr [ebp - 0xb4], ecx 
005b6d7c  mov dword ptr [ebp - 0xc4], ecx 
005b6d82  mov ecx, dword ptr [ebp - 0xc0] 
005b6d88  mov dword ptr [ebx + 4], ecx 
005b6d8b  mov dword ptr [ebx + 8], eax 
005b6d8e  mov dword ptr [ebp - 0xbc], eax 
005b6d94  mov eax, dword ptr [ebp - 0xb8] 
005b6d9a  mov dword ptr [ebx + 0xc], eax 
005b6d9d  mov eax, dword ptr [ebp - 0xb4] 
005b6da3  sub esp, 0x10 
005b6da6  mov ecx, esp 
005b6da8  mov dword ptr [ecx], eax 
005b6daa  mov eax, dword ptr [ebp - 0xb0] 
005b6db0  mov dword ptr [ecx + 4], eax 
005b6db3  mov dword ptr [ecx + 8], edx 
005b6db6  mov dword ptr [ebp - 0xac], edx 
005b6dbc  mov edx, dword ptr [ebp - 0xa8] 
005b6dc2  mov dword ptr [ecx + 0xc], edx 
005b6dc5  mov edx, dword ptr [ebp - 0xa0] 
005b6dcb  sub esp, 0x10 
005b6dce  mov dword ptr [ebp - 0xa4], 2 
005b6dd8  mov ecx, dword ptr [ebp - 0xa4] 
005b6dde  mov eax, esp 
005b6de0  mov dword ptr [eax], ecx 
005b6de2  mov dword ptr [ebp - 0x9c], 0 
005b6dec  mov ecx, dword ptr [ebp - 0x9c] 
005b6df2  mov edi, dword ptr [esi] 
005b6df4  mov dword ptr [eax + 4], edx 
005b6df7  mov edx, dword ptr [ebp - 0x98] 
005b6dfd  push 0 
005b6dff  mov dword ptr [eax + 8], ecx 
005b6e02  push esi 
005b6e03  mov dword ptr [eax + 0xc], edx 
005b6e06  call dword ptr [edi + 0x268] 
005b6e0c  test eax, eax 
005b6e0e  jge 0x5b6e22 
005b6e10  push 0x268 
005b6e15  push 0x40d8e0 
005b6e1a  push esi 
005b6e1b  push eax 
005b6e1c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b6e22  lea eax, [ebp - 0x60] 
005b6e25  push eax 
005b6e26  lea ecx, [ebp - 0x5c] 
005b6e29  push ecx 
005b6e2a  push 2 
005b6e2c  call dword ptr [0x5ea300] __vbaFreeObjList
005b6e32  mov eax, dword ptr [0x5e05d8] 
005b6e37  add esp, 0xc 
005b6e3a  test eax, eax 
005b6e3c  jne 0x5b6e53 
005b6e3e  push 0x5e05d8 
005b6e43  push 0x403f60 
005b6e48  call dword ptr [0x5ea460] __vbaNew2
005b6e4e  mov eax, dword ptr [0x5e05d8] 
005b6e53  mov edx, dword ptr [eax] 
005b6e55  push eax 
005b6e56  call dword ptr [edx + 0x304] 
005b6e5c  mov edi, dword ptr [0x5ea358] 
005b6e62  push eax 
005b6e63  lea eax, [ebp - 0x70] 
005b6e66  push eax 
005b6e67  call edi 
005b6e69  mov ebx, eax 
005b6e6b  mov eax, dword ptr [0x5e05d8] 
005b6e70  test eax, eax 
005b6e72  jne 0x5b6e89 
005b6e74  push 0x5e05d8 
005b6e79  push 0x403f60 
005b6e7e  call dword ptr [0x5ea460] __vbaNew2
005b6e84  mov eax, dword ptr [0x5e05d8] 
005b6e89  mov ecx, dword ptr [eax] 
005b6e8b  push 0x40c928 
005b6e90  push 0 
005b6e92  push 4 
005b6e94  push eax 
005b6e95  call dword ptr [ecx + 0x314] 
005b6e9b  push eax 
005b6e9c  lea edx, [ebp - 0x5c] 
005b6e9f  push edx 
005b6ea0  call edi 
005b6ea2  push eax 
005b6ea3  lea eax, [ebp - 0x84] 
005b6ea9  push eax 
005b6eaa  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b6eb0  add esp, 0x10 
005b6eb3  push eax 
005b6eb4  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b6eba  push eax 
005b6ebb  lea ecx, [ebp - 0x60] 
005b6ebe  push ecx 
005b6ebf  call edi 
005b6ec1  mov esi, eax 
005b6ec3  lea eax, [ebp - 0x64] 
005b6ec6  push eax 
005b6ec7  lea ecx, [ebp - 0x94] 
005b6ecd  push ecx 
005b6ece  mov dword ptr [ebp - 0x8c], 1 
005b6ed8  mov dword ptr [ebp - 0x94], 2 
005b6ee2  mov edx, dword ptr [esi] 
005b6ee4  push esi 
005b6ee5  call dword ptr [edx + 0x24] 
005b6ee8  test eax, eax 
005b6eea  jge 0x5b6efb 
005b6eec  push 0x24 
005b6eee  push 0x40c928 
005b6ef3  push esi 
005b6ef4  push eax 
005b6ef5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b6efb  mov eax, dword ptr [ebp - 0x64] 
005b6efe  mov edx, dword ptr [eax] 
005b6f00  lea ecx, [ebp - 0x68] 
005b6f03  push ecx 
005b6f04  push eax 
005b6f05  mov esi, eax 
005b6f07  call dword ptr [edx + 0x34] 
005b6f0a  test eax, eax 
005b6f0c  jge 0x5b6f1d 
005b6f0e  push 0x34 
005b6f10  push 0x40c970 
005b6f15  push esi 
005b6f16  push eax 
005b6f17  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b6f1d  mov eax, dword ptr [ebp - 0x68] 
005b6f20  push eax 
005b6f21  lea edx, [ebp - 0x6c] 
005b6f24  mov dword ptr [ebp - 0x68], 0 
005b6f2b  mov esi, dword ptr [ebx] 
005b6f2d  push edx 
005b6f2e  call edi 
005b6f30  push eax 
005b6f31  push ebx 
005b6f32  call dword ptr [esi + 0x64] 
005b6f35  test eax, eax 
005b6f37  jge 0x5b6f48 
005b6f39  push 0x64 
005b6f3b  push 0x40d8e0 
005b6f40  push ebx 
005b6f41  push eax 
005b6f42  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b6f48  lea eax, [ebp - 0x70] 
005b6f4b  push eax 
005b6f4c  lea ecx, [ebp - 0x6c] 
005b6f4f  push ecx 
005b6f50  lea edx, [ebp - 0x64] 
005b6f53  push edx 
005b6f54  lea eax, [ebp - 0x60] 
005b6f57  push eax 
005b6f58  lea ecx, [ebp - 0x5c] 
005b6f5b  push ecx 
005b6f5c  push 5 
005b6f5e  call dword ptr [0x5ea300] __vbaFreeObjList
005b6f64  add esp, 0x18 
005b6f67  lea edx, [ebp - 0x94] 
005b6f6d  push edx 
005b6f6e  lea eax, [ebp - 0x84] 
005b6f74  push eax 
005b6f75  push 2 
005b6f77  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b6f7d  mov eax, dword ptr [0x5e05d8] 
005b6f82  add esp, 0xc 
005b6f85  test eax, eax 
005b6f87  jne 0x5b6f9e 
005b6f89  push 0x5e05d8 
005b6f8e  push 0x403f60 
005b6f93  call dword ptr [0x5ea460] __vbaNew2
005b6f99  mov eax, dword ptr [0x5e05d8] 
005b6f9e  mov ecx, dword ptr [eax] 
005b6fa0  push eax 
005b6fa1  call dword ptr [ecx + 0x304] 
005b6fa7  push eax 
005b6fa8  lea edx, [ebp - 0x5c] 
005b6fab  push edx 
005b6fac  call edi 
005b6fae  mov esi, eax 
005b6fb0  mov eax, dword ptr [esi] 
005b6fb2  push 0x410dec 
005b6fb7  push esi 
005b6fb8  call dword ptr [eax + 0x1bc] 
005b6fbe  test eax, eax 
005b6fc0  jge 0x5b6fd4 
005b6fc2  push 0x1bc 
005b6fc7  push 0x40d8e0 
005b6fcc  push esi 
005b6fcd  push eax 
005b6fce  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b6fd4  mov esi, dword ptr [0x5ea514] 
005b6fda  lea ecx, [ebp - 0x5c] 
005b6fdd  call esi 
005b6fdf  mov eax, 2 
005b6fe4  mov dword ptr [ebp - 0xa4], eax 
005b6fea  mov dword ptr [ebp - 0xb4], eax 
005b6ff0  mov eax, dword ptr [0x5e0588] 
005b6ff5  test eax, eax 
005b6ff7  mov dword ptr [ebp - 0x9c], 4 
005b7001  mov dword ptr [ebp - 0xac], 0 
005b700b  jne 0x5b7022 
005b700d  push 0x5e0588 
005b7012  push 0x4090f8 
005b7017  call dword ptr [0x5ea460] __vbaNew2
005b701d  mov eax, dword ptr [0x5e0588] 
005b7022  mov edx, dword ptr [ebp - 0xa4] 
005b7028  sub esp, 0x10 
005b702b  mov ecx, esp 
005b702d  mov dword ptr [ecx], edx 
005b702f  mov edx, dword ptr [ebp - 0xa0] 
005b7035  mov dword ptr [ecx + 4], edx 
005b7038  mov edx, dword ptr [ebp - 0x9c] 
005b703e  mov dword ptr [ecx + 8], edx 
005b7041  mov edx, dword ptr [ebp - 0x98] 
005b7047  mov dword ptr [ecx + 0xc], edx 
005b704a  mov edx, dword ptr [ebp - 0xb4] 
005b7050  sub esp, 0x10 
005b7053  mov ecx, esp 
005b7055  mov dword ptr [ecx], edx 
005b7057  mov edx, dword ptr [ebp - 0xb0] 
005b705d  mov dword ptr [ecx + 4], edx 
005b7060  mov edx, dword ptr [ebp - 0xac] 
005b7066  mov dword ptr [ecx + 8], edx 
005b7069  mov edx, dword ptr [ebp - 0xa8] 
005b706f  push 2 
005b7071  push 5 
005b7073  mov dword ptr [ecx + 0xc], edx 
005b7076  mov ecx, dword ptr [eax] 
005b7078  push eax 
005b7079  call dword ptr [ecx + 0x34c] 
005b707f  push eax 
005b7080  lea edx, [ebp - 0x5c] 
005b7083  push edx 
005b7084  call edi 
005b7086  mov ebx, dword ptr [0x5ea2e4] 
005b708c  push eax 
005b708d  call ebx 
005b708f  add esp, 0x2c 
005b7092  lea ecx, [ebp - 0x5c] 
005b7095  call esi 
005b7097  mov eax, 8 
005b709c  mov dword ptr [ebp - 0xa4], eax 
005b70a2  mov dword ptr [ebp - 0xb4], eax 
005b70a8  mov eax, dword ptr [0x5e0588] 
005b70ad  test eax, eax 
005b70af  mov dword ptr [ebp - 0x9c], 0x410d14 
005b70b9  mov dword ptr [ebp - 0xac], 0x4122ec 
005b70c3  mov dword ptr [ebp - 0xbc], 0 
005b70cd  mov dword ptr [ebp - 0xc4], 0xb 
005b70d7  jne 0x5b70ee 
005b70d9  push 0x5e0588 
005b70de  push 0x4090f8 
005b70e3  call dword ptr [0x5ea460] __vbaNew2
005b70e9  mov eax, dword ptr [0x5e0588] 
005b70ee  mov edx, dword ptr [ebp - 0xa4] 
005b70f4  sub esp, 0x10 
005b70f7  mov ecx, esp 
005b70f9  mov dword ptr [ecx], edx 
005b70fb  mov edx, dword ptr [ebp - 0xa0] 
005b7101  mov dword ptr [ecx + 4], edx 
005b7104  mov edx, dword ptr [ebp - 0x9c] 
005b710a  mov dword ptr [ecx + 8], edx 
005b710d  mov edx, dword ptr [ebp - 0x98] 
005b7113  mov dword ptr [ecx + 0xc], edx 
005b7116  mov edx, dword ptr [ebp - 0xb4] 
005b711c  sub esp, 0x10 
005b711f  mov ecx, esp 
005b7121  mov dword ptr [ecx], edx 
005b7123  mov edx, dword ptr [ebp - 0xb0] 
005b7129  mov dword ptr [ecx + 4], edx 
005b712c  mov edx, dword ptr [ebp - 0xac] 
005b7132  mov dword ptr [ecx + 8], edx 
005b7135  mov edx, dword ptr [ebp - 0xa8] 
005b713b  mov dword ptr [ecx + 0xc], edx 
005b713e  mov edx, dword ptr [ebp - 0xc4] 
005b7144  sub esp, 0x10 
005b7147  mov ecx, esp 
005b7149  mov dword ptr [ecx], edx 
005b714b  mov edx, dword ptr [ebp - 0xc0] 
005b7151  mov dword ptr [ecx + 4], edx 
005b7154  mov edx, dword ptr [ebp - 0xbc] 
005b715a  mov dword ptr [ecx + 8], edx 
005b715d  mov edx, dword ptr [ebp - 0xb8] 
005b7163  push 3 
005b7165  push 0x23 
005b7167  mov dword ptr [ecx + 0xc], edx 
005b716a  mov ecx, dword ptr [eax] 
005b716c  push eax 
005b716d  call dword ptr [ecx + 0x34c] 
005b7173  push eax 
005b7174  lea edx, [ebp - 0x5c] 
005b7177  push edx 
005b7178  call edi 
005b717a  push eax 
005b717b  call ebx 
005b717d  add esp, 0x3c 
005b7180  lea ecx, [ebp - 0x5c] 
005b7183  call esi 
005b7185  wait  
005b7186  push 0x5b8399 
005b718b  jmp 0x5b834b 
005b7190  mov eax, dword ptr [ebp - 0xf0] 
005b7196  push eax 
005b7197  push 0x411004 
005b719c  call esi 
005b719e  test eax, eax 
005b71a0  jne 0x5b7185 
005b71a2  mov eax, dword ptr [0x5e05d8] 
005b71a7  cmp eax, ebx 
005b71a9  jne 0x5b71c0 
005b71ab  push 0x5e05d8 
005b71b0  push 0x403f60 
005b71b5  call dword ptr [0x5ea460] __vbaNew2
005b71bb  mov eax, dword ptr [0x5e05d8] 
005b71c0  mov ecx, dword ptr [eax] 
005b71c2  push eax 
005b71c3  call dword ptr [ecx + 0x304] 
005b71c9  mov edi, dword ptr [0x5ea358] 
005b71cf  push eax 
005b71d0  lea edx, [ebp - 0x5c] 
005b71d3  push edx 
005b71d4  call edi 
005b71d6  mov esi, eax 
005b71d8  mov eax, dword ptr [esi] 
005b71da  push 0x411004 
005b71df  push esi 
005b71e0  call dword ptr [eax + 0x1bc] 
005b71e6  cmp eax, ebx 
005b71e8  jge 0x5b71fc 
005b71ea  push 0x1bc 
005b71ef  push 0x40d8e0 
005b71f4  push esi 
005b71f5  push eax 
005b71f6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b71fc  mov ebx, dword ptr [0x5ea514] 
005b7202  lea ecx, [ebp - 0x5c] 
005b7205  call ebx 
005b7207  mov eax, dword ptr [0x5e0600] 
005b720c  test eax, eax 
005b720e  jne 0x5b7225 
005b7210  push 0x5e0600 
005b7215  push 0x40a204 
005b721a  call dword ptr [0x5ea460] __vbaNew2
005b7220  mov eax, dword ptr [0x5e0600] 
005b7225  mov ecx, dword ptr [eax] 
005b7227  push eax 
005b7228  call dword ptr [ecx + 0x368] 
005b722e  push eax 
005b722f  lea edx, [ebp - 0x5c] 
005b7232  push edx 
005b7233  call edi 
005b7235  mov esi, eax 
005b7237  mov eax, dword ptr [esi] 
005b7239  push -1 
005b723b  push esi 
005b723c  call dword ptr [eax + 0x9c] 
005b7242  test eax, eax 
005b7244  jge 0x5b7258 
005b7246  push 0x9c 
005b724b  push 0x40d8e0 
005b7250  push esi 
005b7251  push eax 
005b7252  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7258  lea ecx, [ebp - 0x5c] 
005b725b  call ebx 
005b725d  mov eax, dword ptr [0x5e0600] 
005b7262  test eax, eax 
005b7264  jne 0x5b727b 
005b7266  push 0x5e0600 
005b726b  push 0x40a204 
005b7270  call dword ptr [0x5ea460] __vbaNew2
005b7276  mov eax, dword ptr [0x5e0600] 
005b727b  mov ecx, dword ptr [eax] 
005b727d  push eax 
005b727e  call dword ptr [ecx + 0x304] 
005b7284  push eax 
005b7285  lea edx, [ebp - 0x5c] 
005b7288  push edx 
005b7289  call edi 
005b728b  mov esi, eax 
005b728d  mov eax, dword ptr [esi] 
005b728f  push 0 
005b7291  push esi 
005b7292  call dword ptr [eax + 0x9c] 
005b7298  test eax, eax 
005b729a  jge 0x5b72ae 
005b729c  push 0x9c 
005b72a1  push 0x40d8e0 
005b72a6  push esi 
005b72a7  push eax 
005b72a8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b72ae  lea ecx, [ebp - 0x5c] 
005b72b1  call ebx 
005b72b3  mov eax, dword ptr [0x5e05b0] 
005b72b8  test eax, eax 
005b72ba  jne 0x5b72d1 
005b72bc  push 0x5e05b0 
005b72c1  push 0x40802c 
005b72c6  call dword ptr [0x5ea460] __vbaNew2
005b72cc  mov eax, dword ptr [0x5e05b0] 
005b72d1  mov ecx, dword ptr [eax] 
005b72d3  push eax 
005b72d4  call dword ptr [ecx + 0x2fc] 
005b72da  push eax 
005b72db  lea edx, [ebp - 0x5c] 
005b72de  push edx 
005b72df  call edi 
005b72e1  mov esi, eax 
005b72e3  mov eax, dword ptr [esi] 
005b72e5  push -1 
005b72e7  push esi 
005b72e8  call dword ptr [eax + 0x9c] 
005b72ee  test eax, eax 
005b72f0  jge 0x5b7304 
005b72f2  push 0x9c 
005b72f7  push 0x40d8e0 
005b72fc  push esi 
005b72fd  push eax 
005b72fe  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7304  lea ecx, [ebp - 0x5c] 
005b7307  call ebx 
005b7309  mov eax, dword ptr [0x5e0588] 
005b730e  test eax, eax 
005b7310  mov esi, 2 
005b7315  mov dword ptr [ebp - 0x9c], 1 
005b731f  mov dword ptr [ebp - 0xa4], esi 
005b7325  jne 0x5b733c 
005b7327  push 0x5e0588 
005b732c  push 0x4090f8 
005b7331  call dword ptr [0x5ea460] __vbaNew2
005b7337  mov eax, dword ptr [0x5e0588] 
005b733c  mov edx, dword ptr [ebp - 0xa4] 
005b7342  sub esp, 0x10 
005b7345  mov ecx, esp 
005b7347  mov dword ptr [ecx], edx 
005b7349  mov edx, dword ptr [ebp - 0xa0] 
005b734f  mov dword ptr [ecx + 4], edx 
005b7352  mov edx, dword ptr [ebp - 0x9c] 
005b7358  mov dword ptr [ecx + 8], edx 
005b735b  mov edx, dword ptr [ebp - 0x98] 
005b7361  push 1 
005b7363  push 0x19 
005b7365  mov dword ptr [ecx + 0xc], edx 
005b7368  mov ecx, dword ptr [eax] 
005b736a  push eax 
005b736b  call dword ptr [ecx + 0x34c] 
005b7371  push eax 
005b7372  lea edx, [ebp - 0x5c] 
005b7375  push edx 
005b7376  call edi 
005b7378  push eax 
005b7379  lea eax, [ebp - 0x84] 
005b737f  push eax 
005b7380  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b7386  add esp, 0x20 
005b7389  push eax 
005b738a  call dword ptr [0x5ea450] __vbaI2Var
005b7390  add ax, 0x64 
005b7394  jo 0x5b83ac 
005b739a  lea edx, [ebp - 0xb4] 
005b73a0  lea ecx, [ebp - 0x30] 
005b73a3  mov word ptr [ebp - 0xac], ax 
005b73aa  mov dword ptr [ebp - 0xb4], esi 
005b73b0  call dword ptr [0x5ea2cc] __vbaVarMove
005b73b6  lea ecx, [ebp - 0x5c] 
005b73b9  call ebx 
005b73bb  lea ecx, [ebp - 0x84] 
005b73c1  call dword ptr [0x5ea2d8] __vbaFreeVar
005b73c7  mov eax, dword ptr [0x5e05b0] 
005b73cc  test eax, eax 
005b73ce  jne 0x5b73e0 
005b73d0  push 0x5e05b0 
005b73d5  push 0x40802c 
005b73da  call dword ptr [0x5ea460] __vbaNew2
005b73e0  mov esi, dword ptr [0x5e05b0] 
005b73e6  mov ecx, dword ptr [esi] 
005b73e8  lea edx, [ebp - 0xc8] 
005b73ee  push edx 
005b73ef  push esi 
005b73f0  call dword ptr [ecx + 0x80] 
005b73f6  test eax, eax 
005b73f8  jge 0x5b740c 
005b73fa  push 0x80 
005b73ff  push 0x40d1d0 
005b7404  push esi 
005b7405  push eax 
005b7406  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b740c  mov eax, dword ptr [0x5e05b0] 
005b7411  test eax, eax 
005b7413  jne 0x5b742a 
005b7415  push 0x5e05b0 
005b741a  push 0x40802c 
005b741f  call dword ptr [0x5ea460] __vbaNew2
005b7425  mov eax, dword ptr [0x5e05b0] 
005b742a  mov ecx, dword ptr [eax] 
005b742c  push eax 
005b742d  call dword ptr [ecx + 0x30c] 
005b7433  push eax 
005b7434  lea edx, [ebp - 0x60] 
005b7437  push edx 
005b7438  call edi 
005b743a  mov esi, eax 
005b743c  mov eax, dword ptr [0x5e05b0] 
005b7441  test eax, eax 
005b7443  jne 0x5b745a 
005b7445  push 0x5e05b0 
005b744a  push 0x40802c 
005b744f  call dword ptr [0x5ea460] __vbaNew2
005b7455  mov eax, dword ptr [0x5e05b0] 
005b745a  mov ecx, dword ptr [eax] 
005b745c  push eax 
005b745d  call dword ptr [ecx + 0x30c] 
005b7463  push eax 
005b7464  lea edx, [ebp - 0x5c] 
005b7467  push edx 
005b7468  call edi 
005b746a  lea ecx, [ebp - 0xcc] 
005b7470  mov edi, eax 
005b7472  mov eax, dword ptr [edi] 
005b7474  push ecx 
005b7475  push edi 
005b7476  call dword ptr [eax + 0x88] 
005b747c  test eax, eax 
005b747e  jge 0x5b7492 
005b7480  push 0x88 
005b7485  push 0x40d8e0 
005b748a  push edi 
005b748b  push eax 
005b748c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7492  mov eax, dword ptr [ebp - 0xcc] 
005b7498  mov edx, dword ptr [ebp - 0xc8] 
005b749e  sub esp, 0x10 
005b74a1  mov ebx, esp 
005b74a3  mov ecx, 4 
005b74a8  mov dword ptr [ebx], ecx 
005b74aa  mov dword ptr [ebp - 0xb4], ecx 
005b74b0  mov dword ptr [ebp - 0xc4], ecx 
005b74b6  mov ecx, dword ptr [ebp - 0xc0] 
005b74bc  mov dword ptr [ebx + 4], ecx 
005b74bf  mov dword ptr [ebx + 8], eax 
005b74c2  mov dword ptr [ebp - 0xbc], eax 
005b74c8  mov eax, dword ptr [ebp - 0xb8] 
005b74ce  mov dword ptr [ebx + 0xc], eax 
005b74d1  mov eax, dword ptr [ebp - 0xb4] 
005b74d7  sub esp, 0x10 
005b74da  mov ecx, esp 
005b74dc  mov dword ptr [ecx], eax 
005b74de  mov eax, dword ptr [ebp - 0xb0] 
005b74e4  mov dword ptr [ecx + 4], eax 
005b74e7  mov dword ptr [ecx + 8], edx 
005b74ea  mov dword ptr [ebp - 0xac], edx 
005b74f0  mov edx, dword ptr [ebp - 0xa8] 
005b74f6  mov dword ptr [ecx + 0xc], edx 
005b74f9  mov edx, dword ptr [ebp - 0xa0] 
005b74ff  sub esp, 0x10 
005b7502  mov dword ptr [ebp - 0xa4], 2 
005b750c  mov ecx, dword ptr [ebp - 0xa4] 
005b7512  mov eax, esp 
005b7514  mov dword ptr [eax], ecx 
005b7516  mov dword ptr [ebp - 0x9c], 0 
005b7520  mov ecx, dword ptr [ebp - 0x9c] 
005b7526  mov edi, dword ptr [esi] 
005b7528  mov dword ptr [eax + 4], edx 
005b752b  mov edx, dword ptr [ebp - 0x98] 
005b7531  push 0x43af0000 
005b7536  mov dword ptr [eax + 8], ecx 
005b7539  push esi 
005b753a  mov dword ptr [eax + 0xc], edx 
005b753d  call dword ptr [edi + 0x268] 
005b7543  test eax, eax 
005b7545  jge 0x5b7559 
005b7547  push 0x268 
005b754c  push 0x40d8e0 
005b7551  push esi 
005b7552  push eax 
005b7553  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7559  lea eax, [ebp - 0x60] 
005b755c  push eax 
005b755d  lea ecx, [ebp - 0x5c] 
005b7560  push ecx 
005b7561  push 2 
005b7563  call dword ptr [0x5ea300] __vbaFreeObjList
005b7569  mov eax, dword ptr [0x5e05d8] 
005b756e  add esp, 0xc 
005b7571  test eax, eax 
005b7573  jne 0x5b758a 
005b7575  push 0x5e05d8 
005b757a  push 0x403f60 
005b757f  call dword ptr [0x5ea460] __vbaNew2
005b7585  mov eax, dword ptr [0x5e05d8] 
005b758a  mov edx, dword ptr [eax] 
005b758c  push eax 
005b758d  call dword ptr [edx + 0x304] 
005b7593  mov edi, dword ptr [0x5ea358] 
005b7599  push eax 
005b759a  lea eax, [ebp - 0x70] 
005b759d  push eax 
005b759e  call edi 
005b75a0  mov ebx, eax 
005b75a2  mov eax, dword ptr [0x5e05d8] 
005b75a7  test eax, eax 
005b75a9  jne 0x5b75c0 
005b75ab  push 0x5e05d8 
005b75b0  push 0x403f60 
005b75b5  call dword ptr [0x5ea460] __vbaNew2
005b75bb  mov eax, dword ptr [0x5e05d8] 
005b75c0  mov ecx, dword ptr [eax] 
005b75c2  push 0x40c928 
005b75c7  push 0 
005b75c9  push 4 
005b75cb  push eax 
005b75cc  call dword ptr [ecx + 0x314] 
005b75d2  push eax 
005b75d3  lea edx, [ebp - 0x5c] 
005b75d6  push edx 
005b75d7  call edi 
005b75d9  push eax 
005b75da  lea eax, [ebp - 0x84] 
005b75e0  push eax 
005b75e1  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b75e7  add esp, 0x10 
005b75ea  push eax 
005b75eb  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b75f1  push eax 
005b75f2  lea ecx, [ebp - 0x60] 
005b75f5  push ecx 
005b75f6  call edi 
005b75f8  mov esi, eax 
005b75fa  mov eax, 2 
005b75ff  mov dword ptr [ebp - 0x8c], eax 
005b7605  mov dword ptr [ebp - 0x94], eax 
005b760b  mov edx, dword ptr [esi] 
005b760d  lea eax, [ebp - 0x64] 
005b7610  push eax 
005b7611  lea ecx, [ebp - 0x94] 
005b7617  push ecx 
005b7618  push esi 
005b7619  call dword ptr [edx + 0x24] 
005b761c  test eax, eax 
005b761e  jge 0x5b762f 
005b7620  push 0x24 
005b7622  push 0x40c928 
005b7627  push esi 
005b7628  push eax 
005b7629  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b762f  mov eax, dword ptr [ebp - 0x64] 
005b7632  mov edx, dword ptr [eax] 
005b7634  lea ecx, [ebp - 0x68] 
005b7637  push ecx 
005b7638  push eax 
005b7639  mov esi, eax 
005b763b  call dword ptr [edx + 0x34] 
005b763e  test eax, eax 
005b7640  jge 0x5b7651 
005b7642  push 0x34 
005b7644  push 0x40c970 
005b7649  push esi 
005b764a  push eax 
005b764b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7651  mov eax, dword ptr [ebp - 0x68] 
005b7654  push eax 
005b7655  lea edx, [ebp - 0x6c] 
005b7658  mov dword ptr [ebp - 0x68], 0 
005b765f  mov esi, dword ptr [ebx] 
005b7661  push edx 
005b7662  call edi 
005b7664  push eax 
005b7665  push ebx 
005b7666  call dword ptr [esi + 0x64] 
005b7669  test eax, eax 
005b766b  jge 0x5b767c 
005b766d  push 0x64 
005b766f  push 0x40d8e0 
005b7674  push ebx 
005b7675  push eax 
005b7676  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b767c  lea eax, [ebp - 0x70] 
005b767f  push eax 
005b7680  lea ecx, [ebp - 0x6c] 
005b7683  push ecx 
005b7684  lea edx, [ebp - 0x64] 
005b7687  push edx 
005b7688  lea eax, [ebp - 0x60] 
005b768b  push eax 
005b768c  lea ecx, [ebp - 0x5c] 
005b768f  push ecx 
005b7690  push 5 
005b7692  call dword ptr [0x5ea300] __vbaFreeObjList
005b7698  add esp, 0x18 
005b769b  lea edx, [ebp - 0x94] 
005b76a1  push edx 
005b76a2  lea eax, [ebp - 0x84] 
005b76a8  push eax 
005b76a9  push 2 
005b76ab  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b76b1  mov eax, dword ptr [0x5e0838] 
005b76b6  add esp, 0xc 
005b76b9  test eax, eax 
005b76bb  jne 0x5b76d2 
005b76bd  push 0x5e0838 
005b76c2  push 0x406108 
005b76c7  call dword ptr [0x5ea460] __vbaNew2
005b76cd  mov eax, dword ptr [0x5e0838] 
005b76d2  mov ecx, dword ptr [eax] 
005b76d4  push eax 
005b76d5  call dword ptr [ecx + 0x338] 
005b76db  push eax 
005b76dc  lea edx, [ebp - 0x60] 
005b76df  push edx 
005b76e0  call edi 
005b76e2  lea ecx, [ebp - 0x64] 
005b76e5  push ecx 
005b76e6  mov esi, eax 
005b76e8  mov eax, dword ptr [esi] 
005b76ea  push 0 
005b76ec  push esi 
005b76ed  call dword ptr [eax + 0x40] 
005b76f0  test eax, eax 
005b76f2  jge 0x5b7703 
005b76f4  push 0x40 
005b76f6  push 0x40dadc 
005b76fb  push esi 
005b76fc  push eax 
005b76fd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7703  mov eax, dword ptr [0x5e136c] 
005b7708  test eax, eax 
005b770a  mov edx, dword ptr [ebp - 0x64] 
005b770d  mov dword ptr [ebp - 0xe0], edx 
005b7713  jne 0x5b7725 
005b7715  push 0x5e136c 
005b771a  push 0x40c8e8 
005b771f  call dword ptr [0x5ea460] __vbaNew2
005b7725  mov esi, dword ptr [0x5e136c] 
005b772b  xor eax, eax 
005b772d  mov ax, word ptr [0x5e0088] 
005b7733  push 0x40f458 
005b7738  push eax 
005b7739  call dword ptr [0x5ea2b8] __vbaStrI2
005b773f  mov edi, dword ptr [0x5ea4e8] 
005b7745  mov edx, eax 
005b7747  lea ecx, [ebp - 0x54] 
005b774a  call edi 
005b774c  mov ebx, dword ptr [0x5ea318] 
005b7752  push eax 
005b7753  call ebx 
005b7755  mov edx, eax 
005b7757  lea ecx, [ebp - 0x58] 
005b775a  call edi 
005b775c  push eax 
005b775d  push 0x40f3e0 
005b7762  call ebx 
005b7764  lea ecx, [ebp - 0x5c] 
005b7767  push ecx 
005b7768  lea edx, [ebp - 0x40] 
005b776b  mov dword ptr [ebp - 0x7c], eax 
005b776e  mov dword ptr [ebp - 0x84], 8 
005b7778  mov ebx, dword ptr [esi] 
005b777a  push edx 
005b777b  call dword ptr [0x5ea450] __vbaI2Var
005b7781  mov ecx, dword ptr [ebp - 0x84] 
005b7787  mov edx, dword ptr [ebp - 0x80] 
005b778a  push eax 
005b778b  sub esp, 0x10 
005b778e  mov eax, esp 
005b7790  mov dword ptr [eax], ecx 
005b7792  mov ecx, dword ptr [ebp - 0x7c] 
005b7795  mov dword ptr [eax + 4], edx 
005b7798  mov edx, dword ptr [ebp - 0x78] 
005b779b  mov dword ptr [eax + 8], ecx 
005b779e  push esi 
005b779f  mov dword ptr [eax + 0xc], edx 
005b77a2  call dword ptr [ebx + 0x34] 
005b77a5  test eax, eax 
005b77a7  jge 0x5b77b8 
005b77a9  push 0x34 
005b77ab  push 0x40c8d8 
005b77b0  push esi 
005b77b1  push eax 
005b77b2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b77b8  mov eax, dword ptr [ebp - 0x5c] 
005b77bb  mov esi, dword ptr [ebp - 0xe0] 
005b77c1  sub esp, 0x10 
005b77c4  mov ecx, 9 
005b77c9  mov ebx, esp 
005b77cb  mov dword ptr [ebx], ecx 
005b77cd  mov dword ptr [ebp - 0x94], ecx 
005b77d3  mov ecx, dword ptr [ebp - 0x90] 
005b77d9  mov dword ptr [ebx + 4], ecx 
005b77dc  mov dword ptr [ebp - 0x8c], eax 
005b77e2  mov dword ptr [ebx + 8], eax 
005b77e5  mov eax, dword ptr [ebp - 0x88] 
005b77eb  mov dword ptr [ebp - 0x5c], 0 
005b77f2  mov edx, dword ptr [esi] 
005b77f4  push esi 
005b77f5  mov dword ptr [ebx + 0xc], eax 
005b77f8  call dword ptr [edx + 0x44] 
005b77fb  test eax, eax 
005b77fd  jge 0x5b780e 
005b77ff  push 0x44 
005b7801  push 0x40c980 
005b7806  push esi 
005b7807  push eax 
005b7808  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b780e  lea ecx, [ebp - 0x58] 
005b7811  push ecx 
005b7812  lea edx, [ebp - 0x54] 
005b7815  push edx 
005b7816  push 2 
005b7818  call dword ptr [0x5ea484] __vbaFreeStrList
005b781e  add esp, 0xc 
005b7821  lea eax, [ebp - 0x64] 
005b7824  push eax 
005b7825  lea ecx, [ebp - 0x60] 
005b7828  push ecx 
005b7829  push 2 
005b782b  call dword ptr [0x5ea300] __vbaFreeObjList
005b7831  add esp, 0xc 
005b7834  lea edx, [ebp - 0x94] 
005b783a  push edx 
005b783b  lea eax, [ebp - 0x84] 
005b7841  push eax 
005b7842  push 2 
005b7844  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b784a  mov eax, dword ptr [0x5e0838] 
005b784f  add esp, 0xc 
005b7852  test eax, eax 
005b7854  jne 0x5b786b 
005b7856  push 0x5e0838 
005b785b  push 0x406108 
005b7860  call dword ptr [0x5ea460] __vbaNew2
005b7866  mov eax, dword ptr [0x5e0838] 
005b786b  mov ecx, dword ptr [eax] 
005b786d  push eax 
005b786e  call dword ptr [ecx + 0x338] 
005b7874  mov ebx, dword ptr [0x5ea358] 
005b787a  push eax 
005b787b  lea edx, [ebp - 0x60] 
005b787e  push edx 
005b787f  call ebx 
005b7881  lea ecx, [ebp - 0x64] 
005b7884  push ecx 
005b7885  mov esi, eax 
005b7887  mov eax, dword ptr [esi] 
005b7889  push 1 
005b788b  push esi 
005b788c  call dword ptr [eax + 0x40] 
005b788f  test eax, eax 
005b7891  jge 0x5b78a2 
005b7893  push 0x40 
005b7895  push 0x40dadc 
005b789a  push esi 
005b789b  push eax 
005b789c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b78a2  mov eax, dword ptr [0x5e136c] 
005b78a7  test eax, eax 
005b78a9  mov edx, dword ptr [ebp - 0x64] 
005b78ac  mov dword ptr [ebp - 0xe0], edx 
005b78b2  jne 0x5b78c4 
005b78b4  push 0x5e136c 
005b78b9  push 0x40c8e8 
005b78be  call dword ptr [0x5ea460] __vbaNew2
005b78c4  mov esi, dword ptr [0x5e136c] 
005b78ca  xor eax, eax 
005b78cc  mov ax, word ptr [0x5e0088] 
005b78d2  push 0x40f458 
005b78d7  push eax 
005b78d8  call dword ptr [0x5ea2b8] __vbaStrI2
005b78de  mov edx, eax 
005b78e0  lea ecx, [ebp - 0x54] 
005b78e3  call edi 
005b78e5  push eax 
005b78e6  call dword ptr [0x5ea318] __vbaStrCat
005b78ec  mov edx, eax 
005b78ee  lea ecx, [ebp - 0x58] 
005b78f1  call edi 
005b78f3  push eax 
005b78f4  push 0x40f3bc 
005b78f9  call dword ptr [0x5ea318] __vbaStrCat
005b78ff  lea ecx, [ebp - 0x5c] 
005b7902  push ecx 
005b7903  lea edx, [ebp - 0x40] 
005b7906  mov dword ptr [ebp - 0x7c], eax 
005b7909  mov dword ptr [ebp - 0x84], 8 
005b7913  mov edi, dword ptr [esi] 
005b7915  push edx 
005b7916  call dword ptr [0x5ea450] __vbaI2Var
005b791c  mov ecx, dword ptr [ebp - 0x84] 
005b7922  mov edx, dword ptr [ebp - 0x80] 
005b7925  push eax 
005b7926  sub esp, 0x10 
005b7929  mov eax, esp 
005b792b  mov dword ptr [eax], ecx 
005b792d  mov ecx, dword ptr [ebp - 0x7c] 
005b7930  mov dword ptr [eax + 4], edx 
005b7933  mov edx, dword ptr [ebp - 0x78] 
005b7936  mov dword ptr [eax + 8], ecx 
005b7939  push esi 
005b793a  mov dword ptr [eax + 0xc], edx 
005b793d  call dword ptr [edi + 0x34] 
005b7940  test eax, eax 
005b7942  jge 0x5b7953 
005b7944  push 0x34 
005b7946  push 0x40c8d8 
005b794b  push esi 
005b794c  push eax 
005b794d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7953  mov eax, dword ptr [ebp - 0x5c] 
005b7956  mov esi, dword ptr [ebp - 0xe0] 
005b795c  sub esp, 0x10 
005b795f  mov ecx, 9 
005b7964  mov edi, esp 
005b7966  mov dword ptr [edi], ecx 
005b7968  mov dword ptr [ebp - 0x94], ecx 
005b796e  mov ecx, dword ptr [ebp - 0x90] 
005b7974  mov dword ptr [edi + 4], ecx 
005b7977  mov dword ptr [ebp - 0x8c], eax 
005b797d  mov dword ptr [edi + 8], eax 
005b7980  mov eax, dword ptr [ebp - 0x88] 
005b7986  mov dword ptr [ebp - 0x5c], 0 
005b798d  mov edx, dword ptr [esi] 
005b798f  push esi 
005b7990  mov dword ptr [edi + 0xc], eax 
005b7993  call dword ptr [edx + 0x44] 
005b7996  test eax, eax 
005b7998  jge 0x5b79a9 
005b799a  push 0x44 
005b799c  push 0x40c980 
005b79a1  push esi 
005b79a2  push eax 
005b79a3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b79a9  lea ecx, [ebp - 0x58] 
005b79ac  push ecx 
005b79ad  lea edx, [ebp - 0x54] 
005b79b0  push edx 
005b79b1  push 2 
005b79b3  call dword ptr [0x5ea484] __vbaFreeStrList
005b79b9  add esp, 0xc 
005b79bc  lea eax, [ebp - 0x64] 
005b79bf  push eax 
005b79c0  lea ecx, [ebp - 0x60] 
005b79c3  push ecx 
005b79c4  push 2 
005b79c6  call dword ptr [0x5ea300] __vbaFreeObjList
005b79cc  add esp, 0xc 
005b79cf  lea edx, [ebp - 0x94] 
005b79d5  push edx 
005b79d6  lea eax, [ebp - 0x84] 
005b79dc  push eax 
005b79dd  push 2 
005b79df  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b79e5  mov eax, dword ptr [0x5e0838] 
005b79ea  add esp, 0xc 
005b79ed  test eax, eax 
005b79ef  jne 0x5b7a06 
005b79f1  push 0x5e0838 
005b79f6  push 0x406108 
005b79fb  call dword ptr [0x5ea460] __vbaNew2
005b7a01  mov eax, dword ptr [0x5e0838] 
005b7a06  mov ecx, dword ptr [eax] 
005b7a08  push eax 
005b7a09  call dword ptr [ecx + 0x33c] 
005b7a0f  push eax 
005b7a10  lea edx, [ebp - 0x6c] 
005b7a13  push edx 
005b7a14  call ebx 
005b7a16  lea ecx, [ebp - 0x70] 
005b7a19  push ecx 
005b7a1a  mov esi, eax 
005b7a1c  mov eax, dword ptr [esi] 
005b7a1e  push 1 
005b7a20  push esi 
005b7a21  call dword ptr [eax + 0x40] 
005b7a24  test eax, eax 
005b7a26  jge 0x5b7a37 
005b7a28  push 0x40 
005b7a2a  push 0x40dadc 
005b7a2f  push esi 
005b7a30  push eax 
005b7a31  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7a37  mov eax, dword ptr [0x5e0838] 
005b7a3c  test eax, eax 
005b7a3e  mov edi, dword ptr [ebp - 0x70] 
005b7a41  jne 0x5b7a58 
005b7a43  push 0x5e0838 
005b7a48  push 0x406108 
005b7a4d  call dword ptr [0x5ea460] __vbaNew2
005b7a53  mov eax, dword ptr [0x5e0838] 
005b7a58  mov edx, dword ptr [eax] 
005b7a5a  push 0x40c928 
005b7a5f  push 0 
005b7a61  push 4 
005b7a63  push eax 
005b7a64  call dword ptr [edx + 0x350] 
005b7a6a  push eax 
005b7a6b  lea eax, [ebp - 0x5c] 
005b7a6e  push eax 
005b7a6f  call ebx 
005b7a71  push eax 
005b7a72  lea ecx, [ebp - 0x84] 
005b7a78  push ecx 
005b7a79  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b7a7f  add esp, 0x10 
005b7a82  push eax 
005b7a83  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b7a89  push eax 
005b7a8a  lea edx, [ebp - 0x60] 
005b7a8d  push edx 
005b7a8e  call ebx 
005b7a90  mov esi, eax 
005b7a92  lea ecx, [ebp - 0x64] 
005b7a95  push ecx 
005b7a96  mov eax, 2 
005b7a9b  lea edx, [ebp - 0x94] 
005b7aa1  push edx 
005b7aa2  mov dword ptr [ebp - 0x8c], eax 
005b7aa8  mov dword ptr [ebp - 0x94], eax 
005b7aae  mov eax, dword ptr [esi] 
005b7ab0  push esi 
005b7ab1  call dword ptr [eax + 0x24] 
005b7ab4  test eax, eax 
005b7ab6  jge 0x5b7ac7 
005b7ab8  push 0x24 
005b7aba  push 0x40c928 
005b7abf  push esi 
005b7ac0  push eax 
005b7ac1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7ac7  mov eax, dword ptr [ebp - 0x64] 
005b7aca  mov ecx, dword ptr [eax] 
005b7acc  lea edx, [ebp - 0x68] 
005b7acf  push edx 
005b7ad0  push eax 
005b7ad1  mov esi, eax 
005b7ad3  call dword ptr [ecx + 0x34] 
005b7ad6  test eax, eax 
005b7ad8  jge 0x5b7ae9 
005b7ada  push 0x34 
005b7adc  push 0x40c970 
005b7ae1  push esi 
005b7ae2  push eax 
005b7ae3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7ae9  mov eax, dword ptr [ebp - 0x68] 
005b7aec  push eax 
005b7aed  lea eax, [ebp - 0x74] 
005b7af0  mov dword ptr [ebp - 0x68], 0 
005b7af7  mov esi, dword ptr [edi] 
005b7af9  push eax 
005b7afa  call ebx 
005b7afc  push eax 
005b7afd  push edi 
005b7afe  call dword ptr [esi + 0x5c] 
005b7b01  test eax, eax 
005b7b03  jge 0x5b7b14 
005b7b05  push 0x5c 
005b7b07  push 0x40c980 
005b7b0c  push edi 
005b7b0d  push eax 
005b7b0e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7b14  lea ecx, [ebp - 0x70] 
005b7b17  push ecx 
005b7b18  lea edx, [ebp - 0x74] 
005b7b1b  push edx 
005b7b1c  lea eax, [ebp - 0x6c] 
005b7b1f  push eax 
005b7b20  lea ecx, [ebp - 0x64] 
005b7b23  push ecx 
005b7b24  lea edx, [ebp - 0x60] 
005b7b27  push edx 
005b7b28  lea eax, [ebp - 0x5c] 
005b7b2b  push eax 
005b7b2c  push 6 
005b7b2e  call dword ptr [0x5ea300] __vbaFreeObjList
005b7b34  add esp, 0x1c 
005b7b37  lea ecx, [ebp - 0x94] 
005b7b3d  push ecx 
005b7b3e  lea edx, [ebp - 0x84] 
005b7b44  push edx 
005b7b45  push 2 
005b7b47  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b7b4d  mov eax, dword ptr [0x5e0838] 
005b7b52  add esp, 0xc 
005b7b55  test eax, eax 
005b7b57  jne 0x5b7b6e 
005b7b59  push 0x5e0838 
005b7b5e  push 0x406108 
005b7b63  call dword ptr [0x5ea460] __vbaNew2
005b7b69  mov eax, dword ptr [0x5e0838] 
005b7b6e  mov ecx, dword ptr [eax] 
005b7b70  push eax 
005b7b71  call dword ptr [ecx + 0x33c] 
005b7b77  push eax 
005b7b78  lea edx, [ebp - 0x6c] 
005b7b7b  push edx 
005b7b7c  call ebx 
005b7b7e  lea ecx, [ebp - 0x70] 
005b7b81  push ecx 
005b7b82  mov esi, eax 
005b7b84  mov eax, dword ptr [esi] 
005b7b86  push 0 
005b7b88  push esi 
005b7b89  call dword ptr [eax + 0x40] 
005b7b8c  test eax, eax 
005b7b8e  jge 0x5b7b9f 
005b7b90  push 0x40 
005b7b92  push 0x40dadc 
005b7b97  push esi 
005b7b98  push eax 
005b7b99  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7b9f  mov eax, dword ptr [0x5e0838] 
005b7ba4  test eax, eax 
005b7ba6  mov edi, dword ptr [ebp - 0x70] 
005b7ba9  jne 0x5b7bc0 
005b7bab  push 0x5e0838 
005b7bb0  push 0x406108 
005b7bb5  call dword ptr [0x5ea460] __vbaNew2
005b7bbb  mov eax, dword ptr [0x5e0838] 
005b7bc0  mov edx, dword ptr [eax] 
005b7bc2  push 0x40c928 
005b7bc7  push 0 
005b7bc9  push 4 
005b7bcb  push eax 
005b7bcc  call dword ptr [edx + 0x350] 
005b7bd2  push eax 
005b7bd3  lea eax, [ebp - 0x5c] 
005b7bd6  push eax 
005b7bd7  call ebx 
005b7bd9  push eax 
005b7bda  lea ecx, [ebp - 0x84] 
005b7be0  push ecx 
005b7be1  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b7be7  add esp, 0x10 
005b7bea  push eax 
005b7beb  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b7bf1  push eax 
005b7bf2  lea edx, [ebp - 0x60] 
005b7bf5  push edx 
005b7bf6  call ebx 
005b7bf8  lea ecx, [ebp - 0x64] 
005b7bfb  push ecx 
005b7bfc  lea edx, [ebp - 0x94] 
005b7c02  mov esi, eax 
005b7c04  push edx 
005b7c05  mov dword ptr [ebp - 0x8c], 3 
005b7c0f  mov dword ptr [ebp - 0x94], 2 
005b7c19  mov eax, dword ptr [esi] 
005b7c1b  push esi 
005b7c1c  call dword ptr [eax + 0x24] 
005b7c1f  test eax, eax 
005b7c21  jge 0x5b7c32 
005b7c23  push 0x24 
005b7c25  push 0x40c928 
005b7c2a  push esi 
005b7c2b  push eax 
005b7c2c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7c32  mov eax, dword ptr [ebp - 0x64] 
005b7c35  mov ecx, dword ptr [eax] 
005b7c37  lea edx, [ebp - 0x68] 
005b7c3a  push edx 
005b7c3b  push eax 
005b7c3c  mov esi, eax 
005b7c3e  call dword ptr [ecx + 0x34] 
005b7c41  test eax, eax 
005b7c43  jge 0x5b7c54 
005b7c45  push 0x34 
005b7c47  push 0x40c970 
005b7c4c  push esi 
005b7c4d  push eax 
005b7c4e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7c54  mov eax, dword ptr [ebp - 0x68] 
005b7c57  push eax 
005b7c58  lea eax, [ebp - 0x74] 
005b7c5b  mov dword ptr [ebp - 0x68], 0 
005b7c62  mov esi, dword ptr [edi] 
005b7c64  push eax 
005b7c65  call ebx 
005b7c67  push eax 
005b7c68  push edi 
005b7c69  call dword ptr [esi + 0x5c] 
005b7c6c  test eax, eax 
005b7c6e  jge 0x5b7c7f 
005b7c70  push 0x5c 
005b7c72  push 0x40c980 
005b7c77  push edi 
005b7c78  push eax 
005b7c79  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7c7f  lea ecx, [ebp - 0x70] 
005b7c82  push ecx 
005b7c83  lea edx, [ebp - 0x74] 
005b7c86  push edx 
005b7c87  lea eax, [ebp - 0x6c] 
005b7c8a  push eax 
005b7c8b  lea ecx, [ebp - 0x64] 
005b7c8e  push ecx 
005b7c8f  lea edx, [ebp - 0x60] 
005b7c92  push edx 
005b7c93  lea eax, [ebp - 0x5c] 
005b7c96  push eax 
005b7c97  push 6 
005b7c99  call dword ptr [0x5ea300] __vbaFreeObjList
005b7c9f  add esp, 0x1c 
005b7ca2  lea ecx, [ebp - 0x94] 
005b7ca8  push ecx 
005b7ca9  lea edx, [ebp - 0x84] 
005b7caf  push edx 
005b7cb0  push 2 
005b7cb2  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b7cb8  mov eax, dword ptr [0x5e0838] 
005b7cbd  add esp, 0xc 
005b7cc0  test eax, eax 
005b7cc2  jne 0x5b7cd9 
005b7cc4  push 0x5e0838 
005b7cc9  push 0x406108 
005b7cce  call dword ptr [0x5ea460] __vbaNew2
005b7cd4  mov eax, dword ptr [0x5e0838] 
005b7cd9  mov ecx, dword ptr [eax] 
005b7cdb  push eax 
005b7cdc  call dword ptr [ecx + 0x33c] 
005b7ce2  push eax 
005b7ce3  lea edx, [ebp - 0x6c] 
005b7ce6  push edx 
005b7ce7  call ebx 
005b7ce9  lea ecx, [ebp - 0x70] 
005b7cec  push ecx 
005b7ced  mov esi, eax 
005b7cef  mov eax, dword ptr [esi] 
005b7cf1  push 2 
005b7cf3  push esi 
005b7cf4  call dword ptr [eax + 0x40] 
005b7cf7  test eax, eax 
005b7cf9  jge 0x5b7d0a 
005b7cfb  push 0x40 
005b7cfd  push 0x40dadc 
005b7d02  push esi 
005b7d03  push eax 
005b7d04  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7d0a  mov eax, dword ptr [0x5e0838] 
005b7d0f  test eax, eax 
005b7d11  mov edi, dword ptr [ebp - 0x70] 
005b7d14  jne 0x5b7d2b 
005b7d16  push 0x5e0838 
005b7d1b  push 0x406108 
005b7d20  call dword ptr [0x5ea460] __vbaNew2
005b7d26  mov eax, dword ptr [0x5e0838] 
005b7d2b  mov edx, dword ptr [eax] 
005b7d2d  push 0x40c928 
005b7d32  push 0 
005b7d34  push 4 
005b7d36  push eax 
005b7d37  call dword ptr [edx + 0x350] 
005b7d3d  push eax 
005b7d3e  lea eax, [ebp - 0x5c] 
005b7d41  push eax 
005b7d42  call ebx 
005b7d44  push eax 
005b7d45  lea ecx, [ebp - 0x84] 
005b7d4b  push ecx 
005b7d4c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b7d52  add esp, 0x10 
005b7d55  push eax 
005b7d56  call dword ptr [0x5ea3d4] __vbaCastObjVar
005b7d5c  push eax 
005b7d5d  lea edx, [ebp - 0x60] 
005b7d60  push edx 
005b7d61  call ebx 
005b7d63  lea ecx, [ebp - 0x64] 
005b7d66  push ecx 
005b7d67  lea edx, [ebp - 0x94] 
005b7d6d  mov esi, eax 
005b7d6f  push edx 
005b7d70  mov dword ptr [ebp - 0x8c], 5 
005b7d7a  mov dword ptr [ebp - 0x94], 2 
005b7d84  mov eax, dword ptr [esi] 
005b7d86  push esi 
005b7d87  call dword ptr [eax + 0x24] 
005b7d8a  test eax, eax 
005b7d8c  jge 0x5b7d9d 
005b7d8e  push 0x24 
005b7d90  push 0x40c928 
005b7d95  push esi 
005b7d96  push eax 
005b7d97  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7d9d  mov eax, dword ptr [ebp - 0x64] 
005b7da0  mov ecx, dword ptr [eax] 
005b7da2  lea edx, [ebp - 0x68] 
005b7da5  push edx 
005b7da6  push eax 
005b7da7  mov esi, eax 
005b7da9  call dword ptr [ecx + 0x34] 
005b7dac  test eax, eax 
005b7dae  jge 0x5b7dbf 
005b7db0  push 0x34 
005b7db2  push 0x40c970 
005b7db7  push esi 
005b7db8  push eax 
005b7db9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7dbf  mov eax, dword ptr [ebp - 0x68] 
005b7dc2  push eax 
005b7dc3  xor esi, esi 
005b7dc5  mov dword ptr [ebp - 0x68], esi 
005b7dc8  mov edx, dword ptr [edi] 
005b7dca  lea eax, [ebp - 0x74] 
005b7dcd  push eax 
005b7dce  mov dword ptr [ebp - 0x15c], edx 
005b7dd4  call ebx 
005b7dd6  mov ecx, dword ptr [ebp - 0x15c] 
005b7ddc  push eax 
005b7ddd  push edi 
005b7dde  call dword ptr [ecx + 0x5c] 
005b7de1  cmp eax, esi 
005b7de3  jge 0x5b7df4 
005b7de5  push 0x5c 
005b7de7  push 0x40c980 
005b7dec  push edi 
005b7ded  push eax 
005b7dee  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7df4  lea edx, [ebp - 0x70] 
005b7df7  push edx 
005b7df8  lea eax, [ebp - 0x74] 
005b7dfb  push eax 
005b7dfc  lea ecx, [ebp - 0x6c] 
005b7dff  push ecx 
005b7e00  lea edx, [ebp - 0x64] 
005b7e03  push edx 
005b7e04  lea eax, [ebp - 0x60] 
005b7e07  push eax 
005b7e08  lea ecx, [ebp - 0x5c] 
005b7e0b  push ecx 
005b7e0c  push 6 
005b7e0e  call dword ptr [0x5ea300] __vbaFreeObjList
005b7e14  add esp, 0x1c 
005b7e17  lea edx, [ebp - 0x94] 
005b7e1d  push edx 
005b7e1e  lea eax, [ebp - 0x84] 
005b7e24  push eax 
005b7e25  mov edi, 2 
005b7e2a  push edi 
005b7e2b  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b7e31  mov eax, dword ptr [0x5e136c] 
005b7e36  add esp, 0xc 
005b7e39  cmp eax, esi 
005b7e3b  mov dword ptr [ebp - 0xac], 0xffffffff 
005b7e45  mov dword ptr [ebp - 0xb4], edi 
005b7e4b  mov dword ptr [ebp - 0xbc], esi 
005b7e51  mov dword ptr [ebp - 0xc4], edi 
005b7e57  jne 0x5b7e69 
005b7e59  push 0x5e136c 
005b7e5e  push 0x40c8e8 
005b7e63  call dword ptr [0x5ea460] __vbaNew2
005b7e69  mov esi, dword ptr [0x5e136c] 
005b7e6f  mov ecx, dword ptr [esi] 
005b7e71  lea edx, [ebp - 0x5c] 
005b7e74  push edx 
005b7e75  push esi 
005b7e76  call dword ptr [ecx + 0x28] 
005b7e79  test eax, eax 
005b7e7b  jge 0x5b7e8c 
005b7e7d  push 0x28 
005b7e7f  push 0x40c8d8 
005b7e84  push esi 
005b7e85  push eax 
005b7e86  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7e8c  mov edx, dword ptr [ebp - 0x5c] 
005b7e8f  lea eax, [ebp - 0xb4] 
005b7e95  push eax 
005b7e96  lea ecx, [ebp - 0xc4] 
005b7e9c  push ecx 
005b7e9d  push 0 
005b7e9f  push 0x40e224 
005b7ea4  push edx 
005b7ea5  lea eax, [ebp - 0x84] 
005b7eab  push eax 
005b7eac  mov dword ptr [ebp - 0x9c], 1 
005b7eb6  mov dword ptr [ebp - 0xa4], 2 
005b7ec0  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005b7ec6  add esp, 0x10 
005b7ec9  push eax 
005b7eca  lea ecx, [ebp - 0xa4] 
005b7ed0  push ecx 
005b7ed1  lea edx, [ebp - 0x94] 
005b7ed7  push edx 
005b7ed8  call dword ptr [0x5ea2a8] __vbaVarSub
005b7ede  push eax 
005b7edf  lea eax, [ebp - 0x110] 
005b7ee5  push eax 
005b7ee6  lea ecx, [ebp - 0x100] 
005b7eec  push ecx 
005b7eed  lea edx, [ebp - 0x20] 
005b7ef0  push edx 
005b7ef1  call dword ptr [0x5ea340] __vbaVarForInit
005b7ef7  mov ebx, dword ptr [0x5ea514] 
005b7efd  lea ecx, [ebp - 0x5c] 
005b7f00  mov esi, eax 
005b7f02  call ebx 
005b7f04  lea ecx, [ebp - 0x84] 
005b7f0a  call dword ptr [0x5ea2d8] __vbaFreeVar
005b7f10  mov edi, dword ptr [0x5ea508] 
005b7f16  test esi, esi 
005b7f18  je 0x5b8034 
005b7f1e  mov eax, dword ptr [ebp - 0x20] 
005b7f21  test ah, 0x40 
005b7f24  mov dword ptr [ebp - 0xac], 0 
005b7f2e  mov dword ptr [ebp - 0xb4], 2 
005b7f38  je 0x5b7f3f 
005b7f3a  lea esi, [ebp - 0x20] 
005b7f3d  jmp 0x5b7f58 
005b7f3f  lea eax, [ebp - 0x20] 
005b7f42  mov dword ptr [ebp - 0x9c], eax 
005b7f48  mov dword ptr [ebp - 0xa4], 0x400c 
005b7f52  lea esi, [ebp - 0xa4] 
005b7f58  mov eax, dword ptr [0x5e136c] 
005b7f5d  test eax, eax 
005b7f5f  jne 0x5b7f71 
005b7f61  push 0x5e136c 
005b7f66  push 0x40c8e8 
005b7f6b  call dword ptr [0x5ea460] __vbaNew2
005b7f71  mov edi, dword ptr [0x5e136c] 
005b7f77  mov ecx, dword ptr [edi] 
005b7f79  lea edx, [ebp - 0x5c] 
005b7f7c  push edx 
005b7f7d  push edi 
005b7f7e  call dword ptr [ecx + 0x28] 
005b7f81  test eax, eax 
005b7f83  jge 0x5b7f94 
005b7f85  push 0x28 
005b7f87  push 0x40c8d8 
005b7f8c  push edi 
005b7f8d  push eax 
005b7f8e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b7f94  mov ecx, dword ptr [ebp - 0xb4] 
005b7f9a  mov edx, dword ptr [ebp - 0xb0] 
005b7fa0  sub esp, 0x10 
005b7fa3  mov eax, esp 
005b7fa5  mov dword ptr [eax], ecx 
005b7fa7  mov ecx, dword ptr [ebp - 0xac] 
005b7fad  mov dword ptr [eax + 4], edx 
005b7fb0  mov edx, dword ptr [ebp - 0xa8] 
005b7fb6  mov dword ptr [eax + 8], ecx 
005b7fb9  mov ecx, dword ptr [esi] 
005b7fbb  mov dword ptr [eax + 0xc], edx 
005b7fbe  mov edx, dword ptr [esi + 4] 
005b7fc1  push 0x40e230 
005b7fc6  sub esp, 0x10 
005b7fc9  mov eax, esp 
005b7fcb  mov dword ptr [eax], ecx 
005b7fcd  mov ecx, dword ptr [esi + 8] 
005b7fd0  mov dword ptr [eax + 4], edx 
005b7fd3  mov edx, dword ptr [esi + 0xc] 
005b7fd6  mov dword ptr [eax + 8], ecx 
005b7fd9  push 1 
005b7fdb  mov dword ptr [eax + 0xc], edx 
005b7fde  mov eax, dword ptr [ebp - 0x5c] 
005b7fe1  push 0 
005b7fe3  push eax 
005b7fe4  lea ecx, [ebp - 0x94] 
005b7fea  push ecx 
005b7feb  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b7ff1  add esp, 0x20 
005b7ff4  push eax 
005b7ff5  call dword ptr [0x5ea3c4] __vbaObjVar
005b7ffb  push eax 
005b7ffc  call dword ptr [0x5ea334] __vbaLateMemSt
005b8002  lea ecx, [ebp - 0x5c] 
005b8005  call ebx 
005b8007  lea ecx, [ebp - 0x94] 
005b800d  call dword ptr [0x5ea2d8] __vbaFreeVar
005b8013  mov edi, dword ptr [0x5ea508] 
005b8019  lea edx, [ebp - 0x110] 
005b801f  push edx 
005b8020  lea eax, [ebp - 0x100] 
005b8026  push eax 
005b8027  lea ecx, [ebp - 0x20] 
005b802a  push ecx 
005b802b  call edi 
005b802d  mov esi, eax 
005b802f  jmp 0x5b7f16 
005b8034  mov eax, 2 
005b8039  mov dword ptr [ebp - 0xa4], eax 
005b803f  mov dword ptr [ebp - 0xb4], eax 
005b8045  mov eax, dword ptr [0x5e0588] 
005b804a  test eax, eax 
005b804c  mov dword ptr [ebp - 0x9c], 1 
005b8056  mov dword ptr [ebp - 0xac], 0x65 
005b8060  jne 0x5b8077 
005b8062  push 0x5e0588 
005b8067  push 0x4090f8 
005b806c  call dword ptr [0x5ea460] __vbaNew2
005b8072  mov eax, dword ptr [0x5e0588] 
005b8077  mov ecx, dword ptr [ebp - 0xa4] 
005b807d  sub esp, 0x10 
005b8080  mov edx, esp 
005b8082  mov dword ptr [edx], ecx 
005b8084  mov ecx, dword ptr [ebp - 0xa0] 
005b808a  mov dword ptr [edx + 4], ecx 
005b808d  mov ecx, dword ptr [ebp - 0x9c] 
005b8093  mov dword ptr [edx + 8], ecx 
005b8096  mov ecx, dword ptr [ebp - 0x98] 
005b809c  mov dword ptr [edx + 0xc], ecx 
005b809f  mov ecx, dword ptr [ebp - 0xb4] 
005b80a5  sub esp, 0x10 
005b80a8  mov edx, esp 
005b80aa  mov dword ptr [edx], ecx 
005b80ac  mov ecx, dword ptr [ebp - 0xb0] 
005b80b2  mov dword ptr [edx + 4], ecx 
005b80b5  mov ecx, dword ptr [ebp - 0xac] 
005b80bb  mov dword ptr [edx + 8], ecx 
005b80be  mov ecx, dword ptr [ebp - 0xa8] 
005b80c4  push 2 
005b80c6  push 5 
005b80c8  mov dword ptr [edx + 0xc], ecx 
005b80cb  mov edx, dword ptr [eax] 
005b80cd  push eax 
005b80ce  call dword ptr [edx + 0x34c] 
005b80d4  push eax 
005b80d5  lea eax, [ebp - 0x5c] 
005b80d8  push eax 
005b80d9  call dword ptr [0x5ea358] __vbaObjSet
005b80df  mov esi, dword ptr [0x5ea2e4] 
005b80e5  push eax 
005b80e6  call esi 
005b80e8  add esp, 0x2c 
005b80eb  lea ecx, [ebp - 0x5c] 
005b80ee  call ebx 
005b80f0  mov eax, 8 
005b80f5  mov dword ptr [ebp - 0xa4], eax 
005b80fb  mov dword ptr [ebp - 0xb4], eax 
005b8101  mov eax, dword ptr [0x5e0588] 
005b8106  test eax, eax 
005b8108  mov dword ptr [ebp - 0x9c], 0x410d14 
005b8112  mov dword ptr [ebp - 0xac], 0x4122ec 
005b811c  mov dword ptr [ebp - 0xbc], 0xffffffff 
005b8126  mov dword ptr [ebp - 0xc4], 0xb 
005b8130  jne 0x5b8147 
005b8132  push 0x5e0588 
005b8137  push 0x4090f8 
005b813c  call dword ptr [0x5ea460] __vbaNew2
005b8142  mov eax, dword ptr [0x5e0588] 
005b8147  mov edx, dword ptr [ebp - 0xa4] 
005b814d  sub esp, 0x10 
005b8150  mov ecx, esp 
005b8152  mov dword ptr [ecx], edx 
005b8154  mov edx, dword ptr [ebp - 0xa0] 
005b815a  mov dword ptr [ecx + 4], edx 
005b815d  mov edx, dword ptr [ebp - 0x9c] 
005b8163  mov dword ptr [ecx + 8], edx 
005b8166  mov edx, dword ptr [ebp - 0x98] 
005b816c  mov dword ptr [ecx + 0xc], edx 
005b816f  mov edx, dword ptr [ebp - 0xb4] 
005b8175  sub esp, 0x10 
005b8178  mov ecx, esp 
005b817a  mov dword ptr [ecx], edx 
005b817c  mov edx, dword ptr [ebp - 0xb0] 
005b8182  mov dword ptr [ecx + 4], edx 
005b8185  mov edx, dword ptr [ebp - 0xac] 
005b818b  mov dword ptr [ecx + 8], edx 
005b818e  mov edx, dword ptr [ebp - 0xa8] 
005b8194  mov dword ptr [ecx + 0xc], edx 
005b8197  mov edx, dword ptr [ebp - 0xc4] 
005b819d  sub esp, 0x10 
005b81a0  mov ecx, esp 
005b81a2  mov dword ptr [ecx], edx 
005b81a4  mov edx, dword ptr [ebp - 0xc0] 
005b81aa  mov dword ptr [ecx + 4], edx 
005b81ad  mov edx, dword ptr [ebp - 0xbc] 
005b81b3  mov dword ptr [ecx + 8], edx 
005b81b6  mov edx, dword ptr [ebp - 0xb8] 
005b81bc  push 3 
005b81be  push 0x23 
005b81c0  mov dword ptr [ecx + 0xc], edx 
005b81c3  mov ecx, dword ptr [eax] 
005b81c5  push eax 
005b81c6  call dword ptr [ecx + 0x34c] 
005b81cc  push eax 
005b81cd  lea edx, [ebp - 0x5c] 
005b81d0  push edx 
005b81d1  call dword ptr [0x5ea358] __vbaObjSet
005b81d7  push eax 
005b81d8  call esi 
005b81da  add esp, 0x3c 
005b81dd  lea ecx, [ebp - 0x5c] 
005b81e0  call ebx 
005b81e2  mov eax, 2 
005b81e7  mov ecx, 1 
005b81ec  mov dword ptr [ebp - 0xa4], eax 
005b81f2  mov dword ptr [ebp - 0xb4], eax 
005b81f8  mov dword ptr [ebp - 0xc4], eax 
005b81fe  mov dword ptr [ebp - 0x9c], ecx 
005b8204  mov dword ptr [ebp - 0xbc], ecx 
005b820a  lea eax, [ebp - 0xa4] 
005b8210  push eax 
005b8211  lea ecx, [ebp - 0xb4] 
005b8217  push ecx 
005b8218  lea edx, [ebp - 0xc4] 
005b821e  push edx 
005b821f  lea eax, [ebp - 0x130] 
005b8225  push eax 
005b8226  lea ecx, [ebp - 0x120] 
005b822c  push ecx 
005b822d  lea edx, [ebp - 0x50] 
005b8230  push edx 
005b8231  mov dword ptr [ebp - 0xac], 8 
005b823b  call dword ptr [0x5ea340] __vbaVarForInit
005b8241  test eax, eax 
005b8243  je 0x5b7185 
005b8249  mov eax, dword ptr [0x5e07d4] 
005b824e  test eax, eax 
005b8250  jne 0x5b8267 
005b8252  push 0x5e07d4 
005b8257  push 0x4053c8 
005b825c  call dword ptr [0x5ea460] __vbaNew2
005b8262  mov eax, dword ptr [0x5e07d4] 
005b8267  mov ecx, dword ptr [eax] 
005b8269  push eax 
005b826a  call dword ptr [ecx + 0x2fc] 
005b8270  push eax 
005b8271  lea edx, [ebp - 0x5c] 
005b8274  push edx 
005b8275  call dword ptr [0x5ea358] __vbaObjSet
005b827b  mov esi, eax 
005b827d  mov ebx, dword ptr [esi] 
005b827f  lea eax, [ebp - 0x60] 
005b8282  push eax 
005b8283  lea ecx, [ebp - 0x50] 
005b8286  push ecx 
005b8287  call dword ptr [0x5ea450] __vbaI2Var
005b828d  push eax 
005b828e  push esi 
005b828f  call dword ptr [ebx + 0x40] 
005b8292  test eax, eax 
005b8294  jge 0x5b82a5 
005b8296  push 0x40 
005b8298  push 0x40dadc 
005b829d  push esi 
005b829e  push eax 
005b829f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b82a5  mov eax, dword ptr [ebp - 0x60] 
005b82a8  mov edx, dword ptr [eax] 
005b82aa  push -1 
005b82ac  push eax 
005b82ad  mov esi, eax 
005b82af  call dword ptr [edx + 0x9c] 
005b82b5  test eax, eax 
005b82b7  jge 0x5b82cb 
005b82b9  push 0x9c 
005b82be  push 0x40d8e0 
005b82c3  push esi 
005b82c4  push eax 
005b82c5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b82cb  lea eax, [ebp - 0x60] 
005b82ce  push eax 
005b82cf  lea ecx, [ebp - 0x5c] 
005b82d2  push ecx 
005b82d3  push 2 
005b82d5  call dword ptr [0x5ea300] __vbaFreeObjList
005b82db  add esp, 0xc 
005b82de  lea edx, [ebp - 0x130] 
005b82e4  push edx 
005b82e5  lea eax, [ebp - 0x120] 
005b82eb  push eax 
005b82ec  lea ecx, [ebp - 0x50] 
005b82ef  push ecx 
005b82f0  call edi 
005b82f2  jmp 0x5b8241 
005b82f7  lea edx, [ebp - 0x58] 
005b82fa  push edx 
005b82fb  lea eax, [ebp - 0x54] 
005b82fe  push eax 
005b82ff  push 2 
005b8301  call dword ptr [0x5ea484] __vbaFreeStrList
005b8307  add esp, 0xc 
005b830a  lea ecx, [ebp - 0x74] 
005b830d  push ecx 
005b830e  lea edx, [ebp - 0x70] 
005b8311  push edx 
005b8312  lea eax, [ebp - 0x6c] 
005b8315  push eax 
005b8316  lea ecx, [ebp - 0x68] 
005b8319  push ecx 
005b831a  lea edx, [ebp - 0x64] 
005b831d  push edx 
005b831e  lea eax, [ebp - 0x60] 
005b8321  push eax 
005b8322  lea ecx, [ebp - 0x5c] 
005b8325  push ecx 
005b8326  push 7 
005b8328  call dword ptr [0x5ea300] __vbaFreeObjList
005b832e  add esp, 0x20 
005b8331  lea edx, [ebp - 0x94] 
005b8337  push edx 
005b8338  lea eax, [ebp - 0x84] 
005b833e  push eax 
005b833f  push 2 
005b8341  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b8347  add esp, 0xc 
005b834a  ret  
005b834b  lea ecx, [ebp - 0xf0] 
005b8351  call dword ptr [0x5ea510] __vbaFreeStr
005b8357  lea ecx, [ebp - 0x130] 
005b835d  push ecx 
005b835e  lea edx, [ebp - 0x120] 
005b8364  push edx 
005b8365  lea eax, [ebp - 0x110] 
005b836b  push eax 
005b836c  lea ecx, [ebp - 0x100] 
005b8372  push ecx 
005b8373  push 4 
005b8375  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b837b  mov esi, dword ptr [0x5ea2d8] 
005b8381  add esp, 0x14 
005b8384  lea ecx, [ebp - 0x20] 
005b8387  call esi 
005b8389  lea ecx, [ebp - 0x30] 
005b838c  call esi 
005b838e  lea ecx, [ebp - 0x40] 
005b8391  call esi 
005b8393  lea ecx, [ebp - 0x50] 
005b8396  jmp esi 
005b8398  ret  
005b8399  mov ecx, dword ptr [ebp - 0x10] 
005b839c  pop edi 
005b839d  pop esi 
005b839e  mov dword ptr fs:[0], ecx 
005b83a5  pop ebx 
005b83a6  mov esp, ebp 
005b83a8  pop ebp 
005b83a9  ret 4 
005b83ac  call dword ptr [0x5ea458] __vbaErrorOverflow
005b83b2  nop  
005b83b3  nop  
005b83b4  nop  
005b83b5  nop  
005b83b6  nop  
005b83b7  nop  
005b83b8  nop  
005b83b9  nop  
005b83ba  nop  
005b83bb  nop  
005b83bc  nop  
005b83bd  nop  
005b83be  nop  
005b83bf  nop  
