005a9760  push ebp 
005a9761  mov ebp, esp 
005a9763  sub esp, 0xc 
005a9766  push 0x402376 
005a976b  mov eax, dword ptr fs:[0] 
005a9771  push eax 
005a9772  mov dword ptr fs:[0], esp 
005a9779  sub esp, 0x178 
005a977f  push ebx 
005a9780  mov ebx, dword ptr [ebp + 8] 
005a9783  push esi 
005a9784  push edi 
005a9785  mov eax, ebx 
005a9787  and ebx, 0xfffffffe 
005a978a  mov ecx, dword ptr [ebx] 
005a978c  mov dword ptr [ebp - 0xc], esp 
005a978f  and eax, 1 
005a9792  mov dword ptr [ebp - 8], 0x401d48 
005a9799  push ebx 
005a979a  mov dword ptr [ebp - 4], eax 
005a979d  mov dword ptr [ebp + 8], ebx 
005a97a0  call dword ptr [ecx + 4] 
005a97a3  mov esi, dword ptr [0x5ea3d8] 
005a97a9  xor eax, eax 
005a97ab  push 0x40eb84 
005a97b0  lea edx, [ebp - 0x3c] 
005a97b3  push edx 
005a97b4  mov dword ptr [ebp - 0x24], eax 
005a97b7  mov dword ptr [ebp - 0xa0], eax 
005a97bd  mov dword ptr [ebp - 0xa4], eax 
005a97c3  mov dword ptr [ebp - 0xa8], eax 
005a97c9  mov dword ptr [ebp - 0xac], eax 
005a97cf  mov dword ptr [ebp - 0xb0], eax 
005a97d5  mov dword ptr [ebp - 0xb4], eax 
005a97db  mov dword ptr [ebp - 0xb8], eax 
005a97e1  mov dword ptr [ebp - 0xbc], eax 
005a97e7  mov dword ptr [ebp - 0xc0], eax 
005a97ed  mov dword ptr [ebp - 0xd0], eax 
005a97f3  mov dword ptr [ebp - 0xe0], eax 
005a97f9  mov dword ptr [ebp - 0xf0], eax 
005a97ff  mov dword ptr [ebp - 0x100], eax 
005a9805  mov dword ptr [ebp - 0x110], eax 
005a980b  mov dword ptr [ebp - 0x114], eax 
005a9811  mov dword ptr [ebp - 0x118], eax 
005a9817  mov dword ptr [ebp - 0x11c], eax 
005a981d  mov dword ptr [ebp - 0x120], eax 
005a9823  mov dword ptr [ebp - 0x124], eax 
005a9829  call esi 
005a982b  push 0x4117b4 
005a9830  lea eax, [ebp - 0x54] 
005a9833  push eax 
005a9834  call esi 
005a9836  push 0x4117d0 
005a983b  lea ecx, [ebp - 0x6c] 
005a983e  push ecx 
005a983f  call esi 
005a9841  push 0x4117b4 
005a9846  lea edx, [ebp - 0x84] 
005a984c  push edx 
005a984d  call esi 
005a984f  push 0x4117b4 
005a9854  lea eax, [ebp - 0x9c] 
005a985a  push eax 
005a985b  call esi 
005a985d  mov ecx, dword ptr [ebp - 0x30] 
005a9860  mov esi, dword ptr [0x5ea2cc] 
005a9866  mov edi, 2 
005a986b  lea edx, [ebp - 0xf0] 
005a9871  mov dword ptr [ebp - 0xe8], 1 
005a987b  mov dword ptr [ebp - 0xf0], edi 
005a9881  call esi 
005a9883  mov ecx, dword ptr [ebp - 0x30] 
005a9886  lea edx, [ebp - 0xf0] 
005a988c  add ecx, 0x10 
005a988f  mov dword ptr [ebp - 0xe8], edi 
005a9895  mov dword ptr [ebp - 0xf0], edi 
005a989b  call esi 
005a989d  mov eax, dword ptr [ebp - 0x30] 
005a98a0  lea edx, [ebp - 0xf0] 
005a98a6  lea ecx, [eax + 0x20] 
005a98a9  mov dword ptr [ebp - 0xe8], 3 
005a98b3  mov dword ptr [ebp - 0xf0], edi 
005a98b9  call esi 
005a98bb  mov ecx, dword ptr [ebp - 0x30] 
005a98be  lea edx, [ebp - 0xf0] 
005a98c4  add ecx, 0x30 
005a98c7  mov dword ptr [ebp - 0xe8], 4 
005a98d1  mov dword ptr [ebp - 0xf0], edi 
005a98d7  call esi 
005a98d9  mov eax, dword ptr [ebp - 0x30] 
005a98dc  lea edx, [ebp - 0xf0] 
005a98e2  lea ecx, [eax + 0x40] 
005a98e5  mov dword ptr [ebp - 0xe8], 5 
005a98ef  mov dword ptr [ebp - 0xf0], edi 
005a98f5  call esi 
005a98f7  mov ecx, dword ptr [ebp - 0x30] 
005a98fa  lea edx, [ebp - 0xf0] 
005a9900  add ecx, 0x50 
005a9903  mov dword ptr [ebp - 0xe8], 6 
005a990d  mov dword ptr [ebp - 0xf0], edi 
005a9913  call esi 
005a9915  mov eax, dword ptr [ebp - 0x30] 
005a9918  lea edx, [ebp - 0xf0] 
005a991e  lea ecx, [eax + 0x60] 
005a9921  mov dword ptr [ebp - 0xe8], 7 
005a992b  mov dword ptr [ebp - 0xf0], edi 
005a9931  call esi 
005a9933  mov ecx, dword ptr [ebp - 0x30] 
005a9936  lea edx, [ebp - 0xf0] 
005a993c  add ecx, 0x70 
005a993f  mov dword ptr [ebp - 0xe8], 8 
005a9949  mov dword ptr [ebp - 0xf0], edi 
005a994f  call esi 
005a9951  mov eax, dword ptr [ebp - 0x30] 
005a9954  lea edx, [ebp - 0xf0] 
005a995a  lea ecx, [eax + 0x80] 
005a9960  mov dword ptr [ebp - 0xe8], 9 
005a996a  mov dword ptr [ebp - 0xf0], edi 
005a9970  call esi 
005a9972  mov ecx, dword ptr [ebp - 0x30] 
005a9975  lea edx, [ebp - 0xf0] 
005a997b  add ecx, 0x90 
005a9981  mov dword ptr [ebp - 0xe8], 0xa 
005a998b  mov dword ptr [ebp - 0xf0], edi 
005a9991  call esi 
005a9993  mov eax, dword ptr [ebp - 0x30] 
005a9996  lea edx, [ebp - 0xf0] 
005a999c  lea ecx, [eax + 0xa0] 
005a99a2  mov dword ptr [ebp - 0xe8], 0xb 
005a99ac  mov dword ptr [ebp - 0xf0], edi 
005a99b2  call esi 
005a99b4  mov ecx, dword ptr [ebp - 0x30] 
005a99b7  lea edx, [ebp - 0xf0] 
005a99bd  add ecx, 0xb0 
005a99c3  mov dword ptr [ebp - 0xe8], 0xc 
005a99cd  mov dword ptr [ebp - 0xf0], edi 
005a99d3  call esi 
005a99d5  mov eax, dword ptr [ebp - 0x30] 
005a99d8  lea edx, [ebp - 0xf0] 
005a99de  lea ecx, [eax + 0xc0] 
005a99e4  mov dword ptr [ebp - 0xe8], 0xd 
005a99ee  mov dword ptr [ebp - 0xf0], edi 
005a99f4  call esi 
005a99f6  mov ecx, dword ptr [ebp - 0x30] 
005a99f9  lea edx, [ebp - 0xf0] 
005a99ff  add ecx, 0xd0 
005a9a05  mov dword ptr [ebp - 0xe8], 0xe 
005a9a0f  mov dword ptr [ebp - 0xf0], edi 
005a9a15  call esi 
005a9a17  mov ecx, dword ptr [ebp - 0x60] 
005a9a1a  lea edx, [ebp - 0xf0] 
005a9a20  mov dword ptr [ebp - 0xe8], 0xf 
005a9a2a  mov dword ptr [ebp - 0xf0], edi 
005a9a30  call esi 
005a9a32  mov eax, dword ptr [ebp - 0x60] 
005a9a35  lea edx, [ebp - 0xf0] 
005a9a3b  lea ecx, [eax + 0x10] 
005a9a3e  mov dword ptr [ebp - 0xe8], 0x10 
005a9a48  mov dword ptr [ebp - 0xf0], edi 
005a9a4e  call esi 
005a9a50  mov ecx, dword ptr [ebp - 0x48] 
005a9a53  lea edx, [ebp - 0xf0] 
005a9a59  mov dword ptr [ebp - 0xe8], 0x11 
005a9a63  mov dword ptr [ebp - 0xf0], edi 
005a9a69  call esi 
005a9a6b  mov ecx, dword ptr [ebp - 0x48] 
005a9a6e  mov dword ptr [ebp - 0xe8], 0x12 
005a9a78  mov dword ptr [ebp - 0xf0], edi 
005a9a7e  lea edx, [ebp - 0xf0] 
005a9a84  add ecx, 0x10 
005a9a87  call esi 
005a9a89  mov eax, dword ptr [ebp - 0x48] 
005a9a8c  lea edx, [ebp - 0xf0] 
005a9a92  lea ecx, [eax + 0x20] 
005a9a95  mov dword ptr [ebp - 0xe8], 0x13 
005a9a9f  mov dword ptr [ebp - 0xf0], edi 
005a9aa5  call esi 
005a9aa7  mov ecx, dword ptr [ebp - 0x48] 
005a9aaa  lea edx, [ebp - 0xf0] 
005a9ab0  add ecx, 0x30 
005a9ab3  mov dword ptr [ebp - 0xe8], 0x14 
005a9abd  mov dword ptr [ebp - 0xf0], edi 
005a9ac3  call esi 
005a9ac5  mov eax, dword ptr [ebp - 0x48] 
005a9ac8  lea edx, [ebp - 0xf0] 
005a9ace  lea ecx, [eax + 0x40] 
005a9ad1  mov dword ptr [ebp - 0xe8], 0x13 
005a9adb  mov dword ptr [ebp - 0xf0], edi 
005a9ae1  call esi 
005a9ae3  mov ecx, dword ptr [ebp - 0x48] 
005a9ae6  lea edx, [ebp - 0xf0] 
005a9aec  add ecx, 0x50 
005a9aef  mov dword ptr [ebp - 0xe8], 0x12 
005a9af9  mov dword ptr [ebp - 0xf0], edi 
005a9aff  call esi 
005a9b01  mov eax, dword ptr [ebp - 0x48] 
005a9b04  lea edx, [ebp - 0xf0] 
005a9b0a  lea ecx, [eax + 0x60] 
005a9b0d  mov dword ptr [ebp - 0xe8], 0x11 
005a9b17  mov dword ptr [ebp - 0xf0], edi 
005a9b1d  call esi 
005a9b1f  mov ecx, dword ptr [ebp - 0x90] 
005a9b25  lea edx, [ebp - 0xf0] 
005a9b2b  mov dword ptr [ebp - 0xe8], 0x15 
005a9b35  mov dword ptr [ebp - 0xf0], edi 
005a9b3b  call esi 
005a9b3d  mov ecx, dword ptr [ebp - 0x90] 
005a9b43  lea edx, [ebp - 0xf0] 
005a9b49  add ecx, 0x10 
005a9b4c  mov dword ptr [ebp - 0xe8], 0x16 
005a9b56  mov dword ptr [ebp - 0xf0], edi 
005a9b5c  call esi 
005a9b5e  mov eax, dword ptr [ebp - 0x90] 
005a9b64  lea edx, [ebp - 0xf0] 
005a9b6a  lea ecx, [eax + 0x20] 
005a9b6d  mov dword ptr [ebp - 0xe8], 0x17 
005a9b77  mov dword ptr [ebp - 0xf0], edi 
005a9b7d  call esi 
005a9b7f  mov ecx, dword ptr [ebp - 0x90] 
005a9b85  lea edx, [ebp - 0xf0] 
005a9b8b  add ecx, 0x30 
005a9b8e  mov dword ptr [ebp - 0xe8], 0x18 
005a9b98  mov dword ptr [ebp - 0xf0], edi 
005a9b9e  call esi 
005a9ba0  mov eax, dword ptr [ebp - 0x90] 
005a9ba6  lea edx, [ebp - 0xf0] 
005a9bac  lea ecx, [eax + 0x40] 
005a9baf  mov dword ptr [ebp - 0xe8], 0x17 
005a9bb9  mov dword ptr [ebp - 0xf0], edi 
005a9bbf  call esi 
005a9bc1  mov ecx, dword ptr [ebp - 0x90] 
005a9bc7  lea edx, [ebp - 0xf0] 
005a9bcd  add ecx, 0x50 
005a9bd0  mov dword ptr [ebp - 0xe8], 0x16 
005a9bda  mov dword ptr [ebp - 0xf0], edi 
005a9be0  call esi 
005a9be2  mov eax, dword ptr [ebp - 0x90] 
005a9be8  lea edx, [ebp - 0xf0] 
005a9bee  lea ecx, [eax + 0x60] 
005a9bf1  mov dword ptr [ebp - 0xe8], 0x15 
005a9bfb  mov dword ptr [ebp - 0xf0], edi 
005a9c01  call esi 
005a9c03  mov ecx, dword ptr [ebp - 0x78] 
005a9c06  lea edx, [ebp - 0xf0] 
005a9c0c  mov dword ptr [ebp - 0xe8], 0x19 
005a9c16  mov dword ptr [ebp - 0xf0], edi 
005a9c1c  call esi 
005a9c1e  mov ecx, dword ptr [ebp - 0x78] 
005a9c21  mov dword ptr [ebp - 0xe8], 0x1a 
005a9c2b  mov dword ptr [ebp - 0xf0], edi 
005a9c31  lea edx, [ebp - 0xf0] 
005a9c37  add ecx, 0x10 
005a9c3a  call esi 
005a9c3c  mov eax, dword ptr [ebp - 0x78] 
005a9c3f  lea edx, [ebp - 0xf0] 
005a9c45  lea ecx, [eax + 0x20] 
005a9c48  mov dword ptr [ebp - 0xe8], 0x1b 
005a9c52  mov dword ptr [ebp - 0xf0], edi 
005a9c58  call esi 
005a9c5a  mov ecx, dword ptr [ebp - 0x78] 
005a9c5d  lea edx, [ebp - 0xf0] 
005a9c63  add ecx, 0x30 
005a9c66  mov dword ptr [ebp - 0xe8], 0x1c 
005a9c70  mov dword ptr [ebp - 0xf0], edi 
005a9c76  call esi 
005a9c78  mov eax, dword ptr [ebp - 0x78] 
005a9c7b  lea edx, [ebp - 0xf0] 
005a9c81  lea ecx, [eax + 0x40] 
005a9c84  mov dword ptr [ebp - 0xe8], 0x1b 
005a9c8e  mov dword ptr [ebp - 0xf0], edi 
005a9c94  call esi 
005a9c96  mov ecx, dword ptr [ebp - 0x78] 
005a9c99  lea edx, [ebp - 0xf0] 
005a9c9f  add ecx, 0x50 
005a9ca2  mov dword ptr [ebp - 0xe8], 0x1a 
005a9cac  mov dword ptr [ebp - 0xf0], edi 
005a9cb2  call esi 
005a9cb4  mov eax, dword ptr [ebp - 0x78] 
005a9cb7  lea edx, [ebp - 0xf0] 
005a9cbd  lea ecx, [eax + 0x60] 
005a9cc0  mov dword ptr [ebp - 0xe8], 0x19 
005a9cca  mov dword ptr [ebp - 0xf0], edi 
005a9cd0  call esi 
005a9cd2  mov ecx, dword ptr [ebx] 
005a9cd4  push ebx 
005a9cd5  call dword ptr [ecx + 0x30c] 
005a9cdb  push eax 
005a9cdc  lea edx, [ebp - 0xac] 
005a9ce2  push edx 
005a9ce3  call dword ptr [0x5ea358] __vbaObjSet
005a9ce9  mov ecx, dword ptr [eax] 
005a9ceb  lea edx, [ebp - 0xa0] 
005a9cf1  push edx 
005a9cf2  push eax 
005a9cf3  mov dword ptr [ebp - 0x128], eax 
005a9cf9  call dword ptr [ecx + 0xb8] 
005a9cff  test eax, eax 
005a9d01  jge 0x5a9d1b 
005a9d03  mov ecx, dword ptr [ebp - 0x128] 
005a9d09  push 0xb8 
005a9d0e  push 0x40c980 
005a9d13  push ecx 
005a9d14  push eax 
005a9d15  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a9d1b  mov edx, dword ptr [ebp - 0xa0] 
005a9d21  push edx 
005a9d22  call dword ptr [0x5ea518] rtcR8ValFromBstr
005a9d28  fstp qword ptr [ebp - 0x14c] 
005a9d2e  lea ecx, [ebp - 0xa0] 
005a9d34  call dword ptr [0x5ea510] __vbaFreeStr
005a9d3a  lea ecx, [ebp - 0xac] 
005a9d40  call dword ptr [0x5ea514] __vbaFreeObj
005a9d46  mov eax, dword ptr [ebp - 0x14c] 
005a9d4c  test eax, eax 
005a9d4e  jne 0x5ab798 
005a9d54  cmp dword ptr [ebp - 0x148], 0x3ff00000 
005a9d5e  jne 0x5aa7b9 
005a9d64  mov eax, dword ptr [ebx] 
005a9d66  push ebx 
005a9d67  call dword ptr [eax + 0x300] 
005a9d6d  push eax 
005a9d6e  lea ecx, [ebp - 0xac] 
005a9d74  push ecx 
005a9d75  call dword ptr [0x5ea358] __vbaObjSet
005a9d7b  mov edx, dword ptr [eax] 
005a9d7d  push 0xa 
005a9d7f  push eax 
005a9d80  mov dword ptr [ebp - 0x128], eax 
005a9d86  call dword ptr [edx + 0x64] 
005a9d89  test eax, eax 
005a9d8b  jge 0x5a9da2 
005a9d8d  mov ecx, dword ptr [ebp - 0x128] 
005a9d93  push 0x64 
005a9d95  push 0x40e0fc 
005a9d9a  push ecx 
005a9d9b  push eax 
005a9d9c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a9da2  lea ecx, [ebp - 0xac] 
005a9da8  call dword ptr [0x5ea514] __vbaFreeObj
005a9dae  mov edx, dword ptr [ebx] 
005a9db0  push ebx 
005a9db1  call dword ptr [edx + 0x30c] 
005a9db7  push eax 
005a9db8  lea eax, [ebp - 0xc0] 
005a9dbe  push eax 
005a9dbf  call dword ptr [0x5ea358] __vbaObjSet
005a9dc5  mov ecx, dword ptr [ebx] 
005a9dc7  push 0x40c928 
005a9dcc  push 0 
005a9dce  push 4 
005a9dd0  push ebx 
005a9dd1  mov dword ptr [ebp - 0x13c], eax 
005a9dd7  call dword ptr [ecx + 0x310] 
005a9ddd  push eax 
005a9dde  lea edx, [ebp - 0xac] 
005a9de4  push edx 
005a9de5  call dword ptr [0x5ea358] __vbaObjSet
005a9deb  push eax 
005a9dec  lea eax, [ebp - 0xd0] 
005a9df2  push eax 
005a9df3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a9df9  add esp, 0x10 
005a9dfc  push eax 
005a9dfd  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a9e03  push eax 
005a9e04  lea ecx, [ebp - 0xb0] 
005a9e0a  push ecx 
005a9e0b  call dword ptr [0x5ea358] __vbaObjSet
005a9e11  mov edx, dword ptr [ebx + 0x5c] 
005a9e14  push edx 
005a9e15  mov dword ptr [ebp - 0x12c], eax 
005a9e1b  call dword ptr [0x5ea4a0] __vbaI4Var
005a9e21  mov ebx, eax 
005a9e23  cmp ebx, 0x12 
005a9e26  jb 0x5a9e2e 
005a9e28  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
005a9e2e  mov eax, dword ptr [ebp - 0x12c] 
005a9e34  mov ecx, dword ptr [eax] 
005a9e36  lea edx, [ebp - 0xb4] 
005a9e3c  push edx 
005a9e3d  mov edx, dword ptr [ebp - 0x30] 
005a9e40  shl ebx, 4 
005a9e43  add ebx, edx 
005a9e45  push ebx 
005a9e46  push eax 
005a9e47  call dword ptr [ecx + 0x24] 
005a9e4a  test eax, eax 
005a9e4c  jge 0x5a9e63 
005a9e4e  mov ecx, dword ptr [ebp - 0x12c] 
005a9e54  push 0x24 
005a9e56  push 0x40c928 
005a9e5b  push ecx 
005a9e5c  push eax 
005a9e5d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a9e63  mov eax, dword ptr [ebp - 0xb4] 
005a9e69  mov edx, dword ptr [eax] 
005a9e6b  lea ecx, [ebp - 0xb8] 
005a9e71  push ecx 
005a9e72  push eax 
005a9e73  mov ebx, eax 
005a9e75  call dword ptr [edx + 0x34] 
005a9e78  test eax, eax 
005a9e7a  jge 0x5a9e8b 
005a9e7c  push 0x34 
005a9e7e  push 0x40c970 
005a9e83  push ebx 
005a9e84  push eax 
005a9e85  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a9e8b  mov eax, dword ptr [ebp - 0xb8] 
005a9e91  mov edx, dword ptr [ebp - 0x13c] 
005a9e97  push eax 
005a9e98  lea eax, [ebp - 0xbc] 
005a9e9e  mov dword ptr [ebp - 0xb8], 0 
005a9ea8  mov ebx, dword ptr [edx] 
005a9eaa  push eax 
005a9eab  call dword ptr [0x5ea358] __vbaObjSet
005a9eb1  mov dword ptr [ebp - 0x174], ebx 
005a9eb7  mov ebx, dword ptr [ebp - 0x13c] 
005a9ebd  mov ecx, dword ptr [ebp - 0x174] 
005a9ec3  push eax 
005a9ec4  push ebx 
005a9ec5  call dword ptr [ecx + 0x5c] 
005a9ec8  test eax, eax 
005a9eca  jge 0x5a9edb 
005a9ecc  push 0x5c 
005a9ece  push 0x40c980 
005a9ed3  push ebx 
005a9ed4  push eax 
005a9ed5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a9edb  lea edx, [ebp - 0xc0] 
005a9ee1  push edx 
005a9ee2  lea eax, [ebp - 0xbc] 
005a9ee8  push eax 
005a9ee9  lea ecx, [ebp - 0xb4] 
005a9eef  push ecx 
005a9ef0  lea edx, [ebp - 0xb0] 
005a9ef6  push edx 
005a9ef7  lea eax, [ebp - 0xac] 
005a9efd  push eax 
005a9efe  push 5 
005a9f00  call dword ptr [0x5ea300] __vbaFreeObjList
005a9f06  add esp, 0x18 
005a9f09  lea ecx, [ebp - 0xd0] 
005a9f0f  call dword ptr [0x5ea2d8] __vbaFreeVar
005a9f15  mov ebx, dword ptr [ebp + 8] 
005a9f18  mov ecx, dword ptr [ebx] 
005a9f1a  push ebx 
005a9f1b  call dword ptr [ecx + 0x30c] 
005a9f21  push eax 
005a9f22  lea edx, [ebp - 0xac] 
005a9f28  push edx 
005a9f29  call dword ptr [0x5ea358] __vbaObjSet
005a9f2f  mov ecx, dword ptr [eax] 
005a9f31  push -1 
005a9f33  push eax 
005a9f34  mov dword ptr [ebp - 0x128], eax 
005a9f3a  call dword ptr [ecx + 0x8c] 
005a9f40  test eax, eax 
005a9f42  jge 0x5a9f5c 
005a9f44  mov edx, dword ptr [ebp - 0x128] 
005a9f4a  push 0x8c 
005a9f4f  push 0x40c980 
005a9f54  push edx 
005a9f55  push eax 
005a9f56  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a9f5c  lea ecx, [ebp - 0xac] 
005a9f62  call dword ptr [0x5ea514] __vbaFreeObj
005a9f68  mov eax, dword ptr [ebx + 0x5c] 
005a9f6b  push eax 
005a9f6c  lea ecx, [ebp - 0xf0] 
005a9f72  push ecx 
005a9f73  lea edx, [ebp - 0xd0] 
005a9f79  push edx 
005a9f7a  mov dword ptr [ebp - 0xe8], 1 
005a9f84  mov dword ptr [ebp - 0xf0], edi 
005a9f8a  call dword ptr [0x5ea4b0] __vbaVarAdd
005a9f90  mov ecx, dword ptr [ebx + 0x5c] 
005a9f93  mov edx, eax 
005a9f95  call esi 
005a9f97  lea ecx, [ebp - 0xd0] 
005a9f9d  call dword ptr [0x5ea2d8] __vbaFreeVar
005a9fa3  mov eax, dword ptr [ebx + 0x5c] 
005a9fa6  push eax 
005a9fa7  lea ecx, [ebp - 0xf0] 
005a9fad  push ecx 
005a9fae  mov dword ptr [ebp - 0xe8], 0xe 
005a9fb8  mov dword ptr [ebp - 0xf0], 0x8002 
005a9fc2  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a9fc8  test ax, ax 
005a9fcb  je 0x5aa742 
005a9fd1  mov ecx, dword ptr [ebx + 0x5c] 
005a9fd4  lea edx, [ebp - 0xf0] 
005a9fda  mov dword ptr [ebp - 0xe8], 0 
005a9fe4  mov dword ptr [ebp - 0xf0], edi 
005a9fea  call esi 
005a9fec  mov eax, dword ptr [0x5e0588] 
005a9ff1  test eax, eax 
005a9ff3  mov dword ptr [ebp - 0xe8], 0xf 
005a9ffd  mov dword ptr [ebp - 0xf0], edi 
005aa003  mov dword ptr [ebp - 0xf8], 1 
005aa00d  mov dword ptr [ebp - 0x100], edi 
005aa013  jne 0x5aa02a 
005aa015  push 0x5e0588 
005aa01a  push 0x4090f8 
005aa01f  call dword ptr [0x5ea460] __vbaNew2
005aa025  mov eax, dword ptr [0x5e0588] 
005aa02a  mov ecx, dword ptr [ebp - 0xf0] 
005aa030  sub esp, 0x10 
005aa033  mov edx, esp 
005aa035  mov dword ptr [edx], ecx 
005aa037  mov ecx, dword ptr [ebp - 0xec] 
005aa03d  mov dword ptr [edx + 4], ecx 
005aa040  mov ecx, dword ptr [ebp - 0xe8] 
005aa046  mov dword ptr [edx + 8], ecx 
005aa049  mov ecx, dword ptr [ebp - 0xe4] 
005aa04f  mov dword ptr [edx + 0xc], ecx 
005aa052  mov ecx, dword ptr [ebp - 0x100] 
005aa058  sub esp, 0x10 
005aa05b  mov edx, esp 
005aa05d  mov dword ptr [edx], ecx 
005aa05f  mov ecx, dword ptr [ebp - 0xfc] 
005aa065  mov dword ptr [edx + 4], ecx 
005aa068  mov ecx, dword ptr [ebp - 0xf8] 
005aa06e  mov dword ptr [edx + 8], ecx 
005aa071  mov ecx, dword ptr [ebp - 0xf4] 
005aa077  push edi 
005aa078  push 5 
005aa07a  mov dword ptr [edx + 0xc], ecx 
005aa07d  mov edx, dword ptr [eax] 
005aa07f  push eax 
005aa080  call dword ptr [edx + 0x34c] 
005aa086  push eax 
005aa087  lea eax, [ebp - 0xac] 
005aa08d  push eax 
005aa08e  call dword ptr [0x5ea358] __vbaObjSet
005aa094  push eax 
005aa095  call dword ptr [0x5ea2e4] __vbaLateIdCall
005aa09b  add esp, 0x2c 
005aa09e  lea ecx, [ebp - 0xac] 
005aa0a4  call dword ptr [0x5ea514] __vbaFreeObj
005aa0aa  mov ecx, dword ptr [0x5e0074] 
005aa0b0  mov ebx, dword ptr [0x5ea318] 
005aa0b6  push ecx 
005aa0b7  push 0x411758 
005aa0bc  call ebx 
005aa0be  mov edx, eax 
005aa0c0  lea ecx, [ebp - 0xa0] 
005aa0c6  call dword ptr [0x5ea4e8] __vbaStrMove
005aa0cc  push eax 
005aa0cd  push 0x4115b4 
005aa0d2  call ebx 
005aa0d4  mov edx, eax 
005aa0d6  lea ecx, [ebp - 0xa4] 
005aa0dc  call dword ptr [0x5ea4e8] __vbaStrMove
005aa0e2  push eax 
005aa0e3  push 0x410264 
005aa0e8  call ebx 
005aa0ea  mov dword ptr [ebp - 0xc8], eax 
005aa0f0  mov eax, dword ptr [0x5e0628] 
005aa0f5  test eax, eax 
005aa0f7  mov dword ptr [ebp - 0xd0], 8 
005aa101  jne 0x5aa118 
005aa103  push 0x5e0628 
005aa108  push 0x402d6c 
005aa10d  call dword ptr [0x5ea460] __vbaNew2
005aa113  mov eax, dword ptr [0x5e0628] 
005aa118  mov ecx, dword ptr [ebp - 0xd0] 
005aa11e  sub esp, 0x10 
005aa121  mov edx, esp 
005aa123  mov dword ptr [edx], ecx 
005aa125  mov ecx, dword ptr [ebp - 0xcc] 
005aa12b  mov dword ptr [edx + 4], ecx 
005aa12e  mov ecx, dword ptr [ebp - 0xc8] 
005aa134  mov dword ptr [edx + 8], ecx 
005aa137  mov ecx, dword ptr [ebp - 0xc4] 
005aa13d  push 1 
005aa13f  push 1 
005aa141  mov dword ptr [edx + 0xc], ecx 
005aa144  mov edx, dword ptr [eax] 
005aa146  push eax 
005aa147  call dword ptr [edx + 0x2fc] 
005aa14d  push eax 
005aa14e  lea eax, [ebp - 0xac] 
005aa154  push eax 
005aa155  call dword ptr [0x5ea358] __vbaObjSet
005aa15b  push eax 
005aa15c  lea ecx, [ebp - 0xe0] 
005aa162  push ecx 
005aa163  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005aa169  mov ebx, dword ptr [0x5ea4a0] 
005aa16f  add esp, 0x20 
005aa172  push eax 
005aa173  call ebx 
005aa175  lea edx, [ebp - 0xf0] 
005aa17b  mov ecx, 0x5e0324 
005aa180  mov dword ptr [ebp - 0xe8], eax 
005aa186  mov dword ptr [ebp - 0xf0], 3 
005aa190  call esi 
005aa192  lea edx, [ebp - 0xa4] 
005aa198  push edx 
005aa199  lea eax, [ebp - 0xa0] 
005aa19f  push eax 
005aa1a0  push edi 
005aa1a1  call dword ptr [0x5ea484] __vbaFreeStrList
005aa1a7  add esp, 0xc 
005aa1aa  lea ecx, [ebp - 0xac] 
005aa1b0  call dword ptr [0x5ea514] __vbaFreeObj
005aa1b6  lea ecx, [ebp - 0xe0] 
005aa1bc  push ecx 
005aa1bd  lea edx, [ebp - 0xd0] 
005aa1c3  push edx 
005aa1c4  push edi 
005aa1c5  call dword ptr [0x5ea2f0] __vbaFreeVarList
005aa1cb  add esp, 0xc 
005aa1ce  push 0x5e0324 
005aa1d3  call ebx 
005aa1d5  mov dword ptr [ebp - 0xe8], eax 
005aa1db  or eax, 0xffffffff 
005aa1de  mov dword ptr [ebp - 0xf8], eax 
005aa1e4  mov dword ptr [ebp - 0x108], eax 
005aa1ea  mov eax, dword ptr [0x5e0628] 
005aa1ef  test eax, eax 
005aa1f1  mov ecx, 3 
005aa1f6  mov dword ptr [ebp - 0xf0], ecx 
005aa1fc  mov dword ptr [ebp - 0x100], ecx 
005aa202  jne 0x5aa219 
005aa204  push 0x5e0628 
005aa209  push 0x402d6c 
005aa20e  call dword ptr [0x5ea460] __vbaNew2
005aa214  mov eax, dword ptr [0x5e0628] 
005aa219  mov edx, dword ptr [ebp - 0xf0] 
005aa21f  sub esp, 0x10 
005aa222  mov ecx, esp 
005aa224  mov dword ptr [ecx], edx 
005aa226  mov edx, dword ptr [ebp - 0xec] 
005aa22c  mov dword ptr [ecx + 4], edx 
005aa22f  mov edx, dword ptr [ebp - 0xe8] 
005aa235  mov dword ptr [ecx + 8], edx 
005aa238  mov edx, dword ptr [ebp - 0xe4] 
005aa23e  mov dword ptr [ecx + 0xc], edx 
005aa241  mov edx, dword ptr [ebp - 0x100] 
005aa247  sub esp, 0x10 
005aa24a  mov ecx, esp 
005aa24c  mov dword ptr [ecx], edx 
005aa24e  mov edx, dword ptr [ebp - 0xfc] 
005aa254  mov dword ptr [ecx + 4], edx 
005aa257  mov edx, dword ptr [ebp - 0xf8] 
005aa25d  mov dword ptr [ecx + 8], edx 
005aa260  mov edx, dword ptr [ebp - 0xf4] 
005aa266  mov dword ptr [ecx + 0xc], edx 
005aa269  sub esp, 0x10 
005aa26c  mov edx, esp 
005aa26e  mov ecx, 3 
005aa273  mov dword ptr [edx], ecx 
005aa275  mov ecx, dword ptr [ebp - 0x10c] 
005aa27b  mov dword ptr [edx + 4], ecx 
005aa27e  mov ecx, dword ptr [ebp - 0x108] 
005aa284  mov dword ptr [edx + 8], ecx 
005aa287  mov ecx, dword ptr [ebp - 0x104] 
005aa28d  push 3 
005aa28f  push 0xa 
005aa291  mov dword ptr [edx + 0xc], ecx 
005aa294  mov edx, dword ptr [eax] 
005aa296  push eax 
005aa297  call dword ptr [edx + 0x2fc] 
005aa29d  push eax 
005aa29e  lea eax, [ebp - 0xac] 
005aa2a4  push eax 
005aa2a5  call dword ptr [0x5ea358] __vbaObjSet
005aa2ab  push eax 
005aa2ac  call dword ptr [0x5ea2e4] __vbaLateIdCall
005aa2b2  add esp, 0x3c 
005aa2b5  lea ecx, [ebp - 0xac] 
005aa2bb  call dword ptr [0x5ea514] __vbaFreeObj
005aa2c1  jmp 0x5aa2c9 
005aa2c3  mov ebx, dword ptr [0x5ea4a0] 
005aa2c9  push 0x5e0324 
005aa2ce  call ebx 
005aa2d0  mov dword ptr [ebp - 0xe8], eax 
005aa2d6  mov eax, dword ptr [0x5e0628] 
005aa2db  test eax, eax 
005aa2dd  mov dword ptr [ebp - 0xf0], 3 
005aa2e7  jne 0x5aa2fe 
005aa2e9  push 0x5e0628 
005aa2ee  push 0x402d6c 
005aa2f3  call dword ptr [0x5ea460] __vbaNew2
005aa2f9  mov eax, dword ptr [0x5e0628] 
005aa2fe  mov edx, dword ptr [ebp - 0xf0] 
005aa304  sub esp, 0x10 
005aa307  mov ecx, esp 
005aa309  mov dword ptr [ecx], edx 
005aa30b  mov edx, dword ptr [ebp - 0xec] 
005aa311  mov dword ptr [ecx + 4], edx 
005aa314  mov edx, dword ptr [ebp - 0xe8] 
005aa31a  mov dword ptr [ecx + 8], edx 
005aa31d  mov edx, dword ptr [ebp - 0xe4] 
005aa323  push 1 
005aa325  push 0x14 
005aa327  mov dword ptr [ecx + 0xc], edx 
005aa32a  mov ecx, dword ptr [eax] 
005aa32c  push eax 
005aa32d  call dword ptr [ecx + 0x2fc] 
005aa333  push eax 
005aa334  lea edx, [ebp - 0xac] 
005aa33a  push edx 
005aa33b  call dword ptr [0x5ea358] __vbaObjSet
005aa341  push eax 
005aa342  lea eax, [ebp - 0xd0] 
005aa348  push eax 
005aa349  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005aa34f  add esp, 0x20 
005aa352  push eax 
005aa353  call dword ptr [0x5ea37c] __vbaBoolVar
005aa359  lea ecx, [ebp - 0xac] 
005aa35f  mov bx, ax 
005aa362  call dword ptr [0x5ea514] __vbaFreeObj
005aa368  lea ecx, [ebp - 0xd0] 
005aa36e  call dword ptr [0x5ea2d8] __vbaFreeVar
005aa374  test bx, bx 
005aa377  jne 0x5aa2c3 
005aa37d  sub esp, 0x10 
005aa380  mov edx, esp 
005aa382  mov ecx, 8 
005aa387  mov dword ptr [edx], ecx 
005aa389  mov dword ptr [ebp - 0xf0], ecx 
005aa38f  mov ecx, dword ptr [ebp - 0xec] 
005aa395  mov eax, 0x410274 
005aa39a  mov dword ptr [edx + 4], ecx 
005aa39d  push 0x411774 
005aa3a2  mov dword ptr [edx + 8], eax 
005aa3a5  mov dword ptr [ebp - 0xe8], eax 
005aa3ab  mov eax, dword ptr [ebp - 0xe4] 
005aa3b1  push 0x410d70 
005aa3b6  push 0x410d54 
005aa3bb  mov dword ptr [edx + 0xc], eax 
005aa3be  call dword ptr [0x5ea4a4] rtcGetSetting
005aa3c4  mov ebx, dword ptr [0x5ea4e8] 
005aa3ca  mov edx, eax 
005aa3cc  lea ecx, [ebp - 0xa0] 
005aa3d2  call ebx 
005aa3d4  push eax 
005aa3d5  call dword ptr [0x5ea518] rtcR8ValFromBstr
005aa3db  fstp qword ptr [ebp - 0xf8] 
005aa3e1  lea edx, [ebp - 0x100] 
005aa3e7  lea ecx, [ebp - 0x24] 
005aa3ea  mov dword ptr [ebp - 0x100], 5 
005aa3f4  call esi 
005aa3f6  lea ecx, [ebp - 0xa0] 
005aa3fc  call dword ptr [0x5ea510] __vbaFreeStr
005aa402  mov ecx, dword ptr [0x5e0074] 
005aa408  push ecx 
005aa409  push 0x411790 
005aa40e  call dword ptr [0x5ea318] __vbaStrCat
005aa414  mov edx, eax 
005aa416  lea ecx, [ebp - 0xa0] 
005aa41c  call ebx 
005aa41e  push eax 
005aa41f  lea edx, [ebp - 0x24] 
005aa422  push edx 
005aa423  call dword ptr [0x5ea308] __vbaStrErrVarCopy
005aa429  mov edx, eax 
005aa42b  lea ecx, [ebp - 0xa4] 
005aa431  call ebx 
005aa433  push eax 
005aa434  call dword ptr [0x5ea318] __vbaStrCat
005aa43a  mov edx, eax 
005aa43c  lea ecx, [ebp - 0xa8] 
005aa442  call ebx 
005aa444  push eax 
005aa445  push 0x410264 
005aa44a  call dword ptr [0x5ea318] __vbaStrCat
005aa450  mov dword ptr [ebp - 0xc8], eax 
005aa456  mov eax, dword ptr [0x5e0628] 
005aa45b  test eax, eax 
005aa45d  mov dword ptr [ebp - 0xd0], 8 
005aa467  jne 0x5aa47e 
005aa469  push 0x5e0628 
005aa46e  push 0x402d6c 
005aa473  call dword ptr [0x5ea460] __vbaNew2
005aa479  mov eax, dword ptr [0x5e0628] 
005aa47e  mov edx, dword ptr [ebp - 0xd0] 
005aa484  sub esp, 0x10 
005aa487  mov ecx, esp 
005aa489  mov dword ptr [ecx], edx 
005aa48b  mov edx, dword ptr [ebp - 0xcc] 
005aa491  mov dword ptr [ecx + 4], edx 
005aa494  mov edx, dword ptr [ebp - 0xc8] 
005aa49a  mov dword ptr [ecx + 8], edx 
005aa49d  mov edx, dword ptr [ebp - 0xc4] 
005aa4a3  push 1 
005aa4a5  push 1 
005aa4a7  mov dword ptr [ecx + 0xc], edx 
005aa4aa  mov ecx, dword ptr [eax] 
005aa4ac  push eax 
005aa4ad  call dword ptr [ecx + 0x2fc] 
005aa4b3  push eax 
005aa4b4  lea edx, [ebp - 0xac] 
005aa4ba  push edx 
005aa4bb  call dword ptr [0x5ea358] __vbaObjSet
005aa4c1  push eax 
005aa4c2  lea eax, [ebp - 0xe0] 
005aa4c8  push eax 
005aa4c9  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005aa4cf  add esp, 0x20 
005aa4d2  push eax 
005aa4d3  call dword ptr [0x5ea4a0] __vbaI4Var
005aa4d9  lea edx, [ebp - 0xf0] 
005aa4df  mov ecx, 0x5e0324 
005aa4e4  mov dword ptr [ebp - 0xe8], eax 
005aa4ea  mov dword ptr [ebp - 0xf0], 3 
005aa4f4  call esi 
005aa4f6  lea ecx, [ebp - 0xa8] 
005aa4fc  push ecx 
005aa4fd  lea edx, [ebp - 0xa4] 
005aa503  push edx 
005aa504  lea eax, [ebp - 0xa0] 
005aa50a  push eax 
005aa50b  push 3 
005aa50d  call dword ptr [0x5ea484] __vbaFreeStrList
005aa513  add esp, 0x10 
005aa516  lea ecx, [ebp - 0xac] 
005aa51c  call dword ptr [0x5ea514] __vbaFreeObj
005aa522  lea ecx, [ebp - 0xe0] 
005aa528  push ecx 
005aa529  lea edx, [ebp - 0xd0] 
005aa52f  push edx 
005aa530  push edi 
005aa531  call dword ptr [0x5ea2f0] __vbaFreeVarList
005aa537  add esp, 0xc 
005aa53a  lea eax, [ebp - 0x24] 
005aa53d  push eax 
005aa53e  lea ecx, [ebp - 0xf0] 
005aa544  push ecx 
005aa545  lea edx, [ebp - 0xd0] 
005aa54b  push edx 
005aa54c  mov dword ptr [ebp - 0xe8], 1 
005aa556  mov dword ptr [ebp - 0xf0], edi 
005aa55c  call dword ptr [0x5ea4b0] __vbaVarAdd
005aa562  mov edx, eax 
005aa564  lea ecx, [ebp - 0x24] 
005aa567  call esi 
005aa569  lea eax, [ebp - 0x24] 
005aa56c  push eax 
005aa56d  lea ecx, [ebp - 0xf0] 
005aa573  push ecx 
005aa574  mov dword ptr [ebp - 0xe8], 0xa 
005aa57e  mov dword ptr [ebp - 0xf0], 0x8002 
005aa588  call dword ptr [0x5ea3c0] __vbaVarTstEq
005aa58e  test ax, ax 
005aa591  je 0x5aa5ae 
005aa593  lea edx, [ebp - 0xf0] 
005aa599  lea ecx, [ebp - 0x24] 
005aa59c  mov dword ptr [ebp - 0xe8], 1 
005aa5a6  mov dword ptr [ebp - 0xf0], edi 
005aa5ac  call esi 
005aa5ae  lea edx, [ebp - 0x24] 
005aa5b1  push edx 
005aa5b2  lea eax, [ebp - 0xa0] 
005aa5b8  push eax 
005aa5b9  call dword ptr [0x5ea444] __vbaStrVarVal
005aa5bf  push eax 
005aa5c0  push 0x411774 
005aa5c5  push 0x410d70 
005aa5ca  push 0x410d54 
005aa5cf  call dword ptr [0x5ea2b0] rtcSaveSetting
005aa5d5  lea ecx, [ebp - 0xa0] 
005aa5db  call dword ptr [0x5ea510] __vbaFreeStr
005aa5e1  push 0x5e0324 
005aa5e6  call dword ptr [0x5ea4a0] __vbaI4Var
005aa5ec  mov dword ptr [ebp - 0xe8], eax 
005aa5f2  mov eax, 3 
005aa5f7  mov dword ptr [ebp - 0xf0], eax 
005aa5fd  mov dword ptr [ebp - 0x100], eax 
005aa603  mov dword ptr [ebp - 0x110], eax 
005aa609  mov eax, dword ptr [0x5e0628] 
005aa60e  or esi, 0xffffffff 
005aa611  test eax, eax 
005aa613  mov dword ptr [ebp - 0xf8], esi 
005aa619  jne 0x5aa630 
005aa61b  push 0x5e0628 
005aa620  push 0x402d6c 
005aa625  call dword ptr [0x5ea460] __vbaNew2
005aa62b  mov eax, dword ptr [0x5e0628] 
005aa630  mov edx, dword ptr [ebp - 0xf0] 
005aa636  sub esp, 0x10 
005aa639  mov ecx, esp 
005aa63b  mov dword ptr [ecx], edx 
005aa63d  mov edx, dword ptr [ebp - 0xec] 
005aa643  mov dword ptr [ecx + 4], edx 
005aa646  mov edx, dword ptr [ebp - 0xe8] 
005aa64c  mov dword ptr [ecx + 8], edx 
005aa64f  mov edx, dword ptr [ebp - 0xe4] 
005aa655  mov dword ptr [ecx + 0xc], edx 
005aa658  mov edx, dword ptr [ebp - 0x100] 
005aa65e  sub esp, 0x10 
005aa661  mov ecx, esp 
005aa663  mov dword ptr [ecx], edx 
005aa665  mov edx, dword ptr [ebp - 0xfc] 
005aa66b  mov dword ptr [ecx + 4], edx 
005aa66e  mov edx, dword ptr [ebp - 0xf8] 
005aa674  mov dword ptr [ecx + 8], edx 
005aa677  mov edx, dword ptr [ebp - 0xf4] 
005aa67d  mov dword ptr [ecx + 0xc], edx 
005aa680  mov edx, dword ptr [ebp - 0x110] 
005aa686  sub esp, 0x10 
005aa689  mov ecx, esp 
005aa68b  mov dword ptr [ecx], edx 
005aa68d  mov edx, dword ptr [ebp - 0x10c] 
005aa693  mov dword ptr [ecx + 4], edx 
005aa696  mov edx, dword ptr [ebp - 0x104] 
005aa69c  push 3 
005aa69e  mov dword ptr [ecx + 8], esi 
005aa6a1  push 0xa 
005aa6a3  mov dword ptr [ecx + 0xc], edx 
005aa6a6  mov ecx, dword ptr [eax] 
005aa6a8  push eax 
005aa6a9  call dword ptr [ecx + 0x2fc] 
005aa6af  mov esi, dword ptr [0x5ea358] 
005aa6b5  push eax 
005aa6b6  lea edx, [ebp - 0xac] 
005aa6bc  push edx 
005aa6bd  call esi 
005aa6bf  push eax 
005aa6c0  call dword ptr [0x5ea2e4] __vbaLateIdCall
005aa6c6  add esp, 0x3c 
005aa6c9  lea ecx, [ebp - 0xac] 
005aa6cf  call dword ptr [0x5ea514] __vbaFreeObj
005aa6d5  mov eax, dword ptr [ebp + 8] 
005aa6d8  mov ecx, dword ptr [eax] 
005aa6da  push eax 
005aa6db  call dword ptr [ecx + 0x30c] 
005aa6e1  push eax 
005aa6e2  lea edx, [ebp - 0xac] 
005aa6e8  push edx 
005aa6e9  call esi 
005aa6eb  mov esi, eax 
005aa6ed  mov edx, dword ptr [esi] 
005aa6ef  push edi 
005aa6f0  mov dword ptr [ebp - 0x178], edx 
005aa6f6  call dword ptr [0x5ea2b8] __vbaStrI2
005aa6fc  mov edx, eax 
005aa6fe  lea ecx, [ebp - 0xa0] 
005aa704  call ebx 
005aa706  push eax 
005aa707  mov eax, dword ptr [ebp - 0x178] 
005aa70d  push esi 
005aa70e  call dword ptr [eax + 0xbc] 
005aa714  test eax, eax 
005aa716  jge 0x5aa72a 
005aa718  push 0xbc 
005aa71d  push 0x40c980 
005aa722  push esi 
005aa723  push eax 
005aa724  call dword ptr [0x5ea324] __vbaHresultCheckObj
005aa72a  lea ecx, [ebp - 0xa0] 
005aa730  call dword ptr [0x5ea510] __vbaFreeStr
005aa736  lea ecx, [ebp - 0xac] 
005aa73c  call dword ptr [0x5ea514] __vbaFreeObj
005aa742  mov eax, dword ptr [0x5e136c] 
005aa747  test eax, eax 
005aa749  jne 0x5aa75b 
005aa74b  push 0x5e136c 
005aa750  push 0x40c8e8 
005aa755  call dword ptr [0x5ea460] __vbaNew2
005aa75b  mov eax, dword ptr [0x5e0574] 
005aa760  test eax, eax 
005aa762  mov esi, dword ptr [0x5e136c] 
005aa768  jne 0x5aa77a 
005aa76a  push 0x5e0574 
005aa76f  push 0x402f1c 
005aa774  call dword ptr [0x5ea460] __vbaNew2
005aa77a  mov ecx, dword ptr [0x5e0574] 
005aa780  mov edi, dword ptr [esi] 
005aa782  push ecx 
005aa783  lea edx, [ebp - 0xac] 
005aa789  push edx 
005aa78a  call dword ptr [0x5ea364] __vbaObjSetAddref
005aa790  push eax 
005aa791  push esi 
005aa792  call dword ptr [edi + 0xc] 
005aa795  test eax, eax 
005aa797  jge 0x5aa7a8 
005aa799  push 0xc 
005aa79b  push 0x40c8d8 
005aa7a0  push esi 
005aa7a1  push eax 
005aa7a2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005aa7a8  lea ecx, [ebp - 0xac] 
005aa7ae  call dword ptr [0x5ea514] __vbaFreeObj
005aa7b4  jmp 0x5ab798 
005aa7b9  test eax, eax 
005aa7bb  jne 0x5ab798 
005aa7c1  cmp dword ptr [ebp - 0x148], 0x40000000 
005aa7cb  jne 0x5ab798 
005aa7d1  push 0x5e0324 
005aa7d6  call dword ptr [0x5ea4a0] __vbaI4Var
005aa7dc  mov dword ptr [ebp - 0xe8], eax 
005aa7e2  mov eax, dword ptr [0x5e0628] 
005aa7e7  test eax, eax 
005aa7e9  mov dword ptr [ebp - 0xf0], 3 
005aa7f3  jne 0x5aa80a 
005aa7f5  push 0x5e0628 
005aa7fa  push 0x402d6c 
005aa7ff  call dword ptr [0x5ea460] __vbaNew2
005aa805  mov eax, dword ptr [0x5e0628] 
005aa80a  mov edx, dword ptr [ebp - 0xf0] 
005aa810  sub esp, 0x10 
005aa813  mov ecx, esp 
005aa815  mov dword ptr [ecx], edx 
005aa817  mov edx, dword ptr [ebp - 0xec] 
005aa81d  mov dword ptr [ecx + 4], edx 
005aa820  mov edx, dword ptr [ebp - 0xe8] 
005aa826  mov dword ptr [ecx + 8], edx 
005aa829  mov edx, dword ptr [ebp - 0xe4] 
005aa82f  push 1 
005aa831  push 0x14 
005aa833  mov dword ptr [ecx + 0xc], edx 
005aa836  mov ecx, dword ptr [eax] 
005aa838  push eax 
005aa839  call dword ptr [ecx + 0x2fc] 
005aa83f  push eax 
005aa840  lea edx, [ebp - 0xac] 
005aa846  push edx 
005aa847  call dword ptr [0x5ea358] __vbaObjSet
005aa84d  push eax 
005aa84e  lea eax, [ebp - 0xd0] 
005aa854  push eax 
005aa855  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005aa85b  add esp, 0x20 
005aa85e  push eax 
005aa85f  call dword ptr [0x5ea37c] __vbaBoolVar
005aa865  inc ax 
005aa867  neg ax 
005aa86a  lea ecx, [ebp - 0xac] 
005aa870  sbb eax, eax 
005aa872  inc eax 
005aa873  neg eax 
005aa875  mov word ptr [ebp - 0x128], ax 
005aa87c  call dword ptr [0x5ea514] __vbaFreeObj
005aa882  lea ecx, [ebp - 0xd0] 
005aa888  call dword ptr [0x5ea2d8] __vbaFreeVar
005aa88e  cmp word ptr [ebp - 0x128], 0 
005aa896  je 0x5ab3c4 
005aa89c  cmp word ptr [0x5e00b8], -1 
005aa8a4  jne 0x5aaacb 
005aa8aa  mov ecx, dword ptr [ebx + 0x5c] 
005aa8ad  push ecx 
005aa8ae  lea edx, [ebp - 0xf0] 
005aa8b4  push edx 
005aa8b5  mov dword ptr [ebp - 0xe8], 0 
005aa8bf  mov dword ptr [ebp - 0xf0], 0x8002 
005aa8c9  call dword ptr [0x5ea3c0] __vbaVarTstEq
005aa8cf  test ax, ax 
005aa8d2  mov dword ptr [ebp - 0xe8], 1 
005aa8dc  jne 0x5aa8e8 
005aa8de  mov dword ptr [ebp - 0xe8], 0 
005aa8e8  mov ecx, dword ptr [ebx + 0x5c] 
005aa8eb  lea edx, [ebp - 0xf0] 
005aa8f1  mov dword ptr [ebp - 0xf0], edi 
005aa8f7  call esi 
005aa8f9  mov eax, dword ptr [ebx] 
005aa8fb  push ebx 
005aa8fc  call dword ptr [eax + 0x30c] 
005aa902  push eax 
005aa903  lea ecx, [ebp - 0xc0] 
005aa909  push ecx 
005aa90a  call dword ptr [0x5ea358] __vbaObjSet
005aa910  mov edx, dword ptr [ebx] 
005aa912  push 0x40c928 
005aa917  push 0 
005aa919  push 4 
005aa91b  push ebx 
005aa91c  mov dword ptr [ebp - 0x138], eax 
005aa922  call dword ptr [edx + 0x310] 
005aa928  push eax 
005aa929  lea eax, [ebp - 0xac] 
005aa92f  push eax 
005aa930  call dword ptr [0x5ea358] __vbaObjSet
005aa936  push eax 
005aa937  lea ecx, [ebp - 0xe0] 
005aa93d  push ecx 
005aa93e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005aa944  add esp, 0x10 
005aa947  push eax 
005aa948  call dword ptr [0x5ea3d4] __vbaCastObjVar
005aa94e  push eax 
005aa94f  lea edx, [ebp - 0xb0] 
005aa955  push edx 
005aa956  call dword ptr [0x5ea358] __vbaObjSet
005aa95c  mov dword ptr [ebp - 0x128], eax 
005aa962  mov dword ptr [ebp - 0xe8], 0xf 
005aa96c  mov dword ptr [ebp - 0xf0], edi 
005aa972  mov edx, dword ptr [eax] 
005aa974  lea eax, [ebp - 0xb4] 
005aa97a  push eax 
005aa97b  mov eax, dword ptr [ebx + 0x5c] 
005aa97e  lea ecx, [ebp - 0xf0] 
005aa984  push ecx 
005aa985  push eax 
005aa986  lea ecx, [ebp - 0xd0] 
005aa98c  push ecx 
005aa98d  mov dword ptr [ebp - 0x17c], edx 
005aa993  call dword ptr [0x5ea4b0] __vbaVarAdd
005aa999  mov ebx, dword ptr [ebp - 0x128] 
005aa99f  mov edx, dword ptr [ebp - 0x17c] 
005aa9a5  push eax 
005aa9a6  push ebx 
005aa9a7  call dword ptr [edx + 0x24] 
005aa9aa  test eax, eax 
005aa9ac  jge 0x5aa9bd 
005aa9ae  push 0x24 
005aa9b0  push 0x40c928 
005aa9b5  push ebx 
005aa9b6  push eax 
005aa9b7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005aa9bd  mov eax, dword ptr [ebp - 0xb4] 
005aa9c3  mov ecx, dword ptr [eax] 
005aa9c5  lea edx, [ebp - 0xb8] 
005aa9cb  push edx 
005aa9cc  push eax 
005aa9cd  mov ebx, eax 
005aa9cf  call dword ptr [ecx + 0x34] 
005aa9d2  test eax, eax 
005aa9d4  jge 0x5aa9e5 
005aa9d6  push 0x34 
005aa9d8  push 0x40c970 
005aa9dd  push ebx 
005aa9de  push eax 
005aa9df  call dword ptr [0x5ea324] __vbaHresultCheckObj
005aa9e5  mov eax, dword ptr [ebp - 0xb8] 
005aa9eb  mov ecx, dword ptr [ebp - 0x138] 
005aa9f1  push eax 
005aa9f2  lea edx, [ebp - 0xbc] 
005aa9f8  mov dword ptr [ebp - 0xb8], 0 
005aaa02  mov ebx, dword ptr [ecx] 
005aaa04  push edx 
005aaa05  call dword ptr [0x5ea358] __vbaObjSet
005aaa0b  push eax 
005aaa0c  mov dword ptr [ebp - 0x180], ebx 
005aaa12  mov ebx, dword ptr [ebp - 0x138] 
005aaa18  mov eax, dword ptr [ebp - 0x180] 
005aaa1e  push ebx 
005aaa1f  call dword ptr [eax + 0x5c] 
005aaa22  test eax, eax 
005aaa24  jge 0x5aaa35 
005aaa26  push 0x5c 
005aaa28  push 0x40c980 
005aaa2d  push ebx 
005aaa2e  push eax 
005aaa2f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005aaa35  lea ecx, [ebp - 0xc0] 
005aaa3b  push ecx 
005aaa3c  lea edx, [ebp - 0xbc] 
005aaa42  push edx 
005aaa43  lea eax, [ebp - 0xb4] 
005aaa49  push eax 
005aaa4a  lea ecx, [ebp - 0xb0] 
005aaa50  push ecx 
005aaa51  lea edx, [ebp - 0xac] 
005aaa57  push edx 
005aaa58  push 5 
005aaa5a  call dword ptr [0x5ea300] __vbaFreeObjList
005aaa60  add esp, 0x18 
005aaa63  lea eax, [ebp - 0xd0] 
005aaa69  push eax 
005aaa6a  lea ecx, [ebp - 0xe0] 
005aaa70  push ecx 
005aaa71  push edi 
005aaa72  call dword ptr [0x5ea2f0] __vbaFreeVarList
005aaa78  mov ebx, dword ptr [ebp + 8] 
005aaa7b  mov edx, dword ptr [ebx] 
005aaa7d  add esp, 0xc 
005aaa80  push ebx 
005aaa81  call dword ptr [edx + 0x300] 
005aaa87  push eax 
005aaa88  lea eax, [ebp - 0xac] 
005aaa8e  push eax 
005aaa8f  call dword ptr [0x5ea358] __vbaObjSet
005aaa95  mov ecx, dword ptr [eax] 
005aaa97  push 0x96 
005aaa9c  push eax 
005aaa9d  mov dword ptr [ebp - 0x128], eax 
005aaaa3  call dword ptr [ecx + 0x64] 
005aaaa6  test eax, eax 
005aaaa8  jge 0x5aaabf 
005aaaaa  mov edx, dword ptr [ebp - 0x128] 
005aaab0  push 0x64 
005aaab2  push 0x40e0fc 
005aaab7  push edx 
005aaab8  push eax 
005aaab9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005aaabf  lea ecx, [ebp - 0xac] 
005aaac5  call dword ptr [0x5ea514] __vbaFreeObj
005aaacb  xor eax, eax 
005aaacd  cmp word ptr [0x5e00b8], ax 
005aaad4  push 0x5e017c 
005aaad9  sete al 
005aaadc  lea ecx, [ebp - 0xf0] 
005aaae2  push ecx 
005aaae3  lea edx, [ebp - 0xd0] 
005aaae9  push edx 
005aaaea  mov dword ptr [ebp - 0xe8], 1 
005aaaf4  mov dword ptr [ebp - 0xf0], 0x8002 
005aaafe  neg eax 
005aab00  mov word ptr [ebp - 0xf8], ax 
005aab07  mov dword ptr [ebp - 0x100], 0xb 
005aab11  call dword ptr [0x5ea4a8] __vbaVarCmpEq
005aab17  push eax 
005aab18  lea eax, [ebp - 0x100] 
005aab1e  push eax 
005aab1f  lea ecx, [ebp - 0xe0] 
005aab25  push ecx 
005aab26  call dword ptr [0x5ea408] __vbaVarAnd
005aab2c  push eax 
005aab2d  call dword ptr [0x5ea38c] __vbaBoolVarNull
005aab33  lea ecx, [ebp - 0x100] 
005aab39  mov word ptr [ebp - 0x128], ax 
005aab40  call dword ptr [0x5ea2d8] __vbaFreeVar
005aab46  cmp word ptr [ebp - 0x128], 0 
005aab4e  je 0x5aab79 
005aab50  mov edx, 0x40d580 
005aab55  lea ecx, [ebp - 0xa0] 
005aab5b  call dword ptr [0x5ea474] __vbaStrCopy
005aab61  lea edx, [ebp - 0xa0] 
005aab67  push edx 
005aab68  call 0x5b50f0 
005aab6d  lea ecx, [ebp - 0xa0] 
005aab73  call dword ptr [0x5ea510] __vbaFreeStr
005aab79  movsx eax, word ptr [ebx + 0x36] 
005aab7d  cmp eax, 3 
005aab80  ja 0x5ab798 
005aab86  jmp dword ptr [eax*4 + 0x5ab8b0] 
005aab8d  mov eax, dword ptr [ebx + 0x5c] 
005aab90  push eax 
005aab91  lea ecx, [ebp - 0xf0] 
005aab97  push ecx 
005aab98  mov dword ptr [ebp - 0xe8], 0 
005aaba2  mov dword ptr [ebp - 0xf0], 0x8002 
005aabac  call dword ptr [0x5ea3c0] __vbaVarTstEq
005aabb2  test ax, ax 
005aabb5  mov dword ptr [ebp - 0xe8], 1 
005aabbf  jne 0x5aabcb 
005aabc1  mov dword ptr [ebp - 0xe8], 0 
005aabcb  mov ecx, dword ptr [ebx + 0x5c] 
005aabce  lea edx, [ebp - 0xf0] 
005aabd4  mov dword ptr [ebp - 0xf0], edi 
005aabda  call esi 
005aabdc  mov edx, dword ptr [ebx] 
005aabde  push ebx 
005aabdf  call dword ptr [edx + 0x30c] 
005aabe5  push eax 
005aabe6  lea eax, [ebp - 0xc0] 
005aabec  push eax 
005aabed  call dword ptr [0x5ea358] __vbaObjSet
005aabf3  mov ecx, dword ptr [ebx] 
005aabf5  push 0x40c928 
005aabfa  push 0 
005aabfc  push 4 
005aabfe  push ebx 
005aabff  mov dword ptr [ebp - 0x13c], eax 
005aac05  call dword ptr [ecx + 0x310] 
005aac0b  push eax 
005aac0c  lea edx, [ebp - 0xac] 
005aac12  push edx 
005aac13  call dword ptr [0x5ea358] __vbaObjSet
005aac19  push eax 
005aac1a  lea eax, [ebp - 0xd0] 
005aac20  push eax 
005aac21  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005aac27  add esp, 0x10 
005aac2a  push eax 
005aac2b  call dword ptr [0x5ea3d4] __vbaCastObjVar
005aac31  push eax 
005aac32  lea ecx, [ebp - 0xb0] 
005aac38  push ecx 
005aac39  call dword ptr [0x5ea358] __vbaObjSet
005aac3f  mov edx, dword ptr [ebx + 0x5c] 
005aac42  push edx 
005aac43  mov dword ptr [ebp - 0x12c], eax 
005aac49  call dword ptr [0x5ea4a0] __vbaI4Var
005aac4f  mov ebx, eax 
005aac51  cmp ebx, 3 
005aac54  jb 0x5aac5c 
005aac56  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
005aac5c  mov eax, dword ptr [ebp - 0x12c] 
005aac62  mov ecx, dword ptr [eax] 
005aac64  lea edx, [ebp - 0xb4] 
005aac6a  push edx 
005aac6b  mov edx, dword ptr [ebp - 0x60] 
005aac6e  shl ebx, 4 
005aac71  add ebx, edx 
005aac73  push ebx 
005aac74  push eax 
005aac75  call dword ptr [ecx + 0x24] 
005aac78  test eax, eax 
005aac7a  jge 0x5aac91 
005aac7c  mov ecx, dword ptr [ebp - 0x12c] 
005aac82  push 0x24 
005aac84  push 0x40c928 
005aac89  push ecx 
005aac8a  push eax 
005aac8b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005aac91  mov eax, dword ptr [ebp - 0xb4] 
005aac97  mov edx, dword ptr [eax] 
005aac99  lea ecx, [ebp - 0xb8] 
005aac9f  push ecx 
005aaca0  push eax 
005aaca1  mov ebx, eax 
005aaca3  call dword ptr [edx + 0x34] 
005aaca6  test eax, eax 
005aaca8  jge 0x5aacb9 
005aacaa  push 0x34 
005aacac  push 0x40c970 
005aacb1  push ebx 
005aacb2  push eax 
005aacb3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005aacb9  mov eax, dword ptr [ebp - 0xb8] 
005aacbf  mov edx, dword ptr [ebp - 0x13c] 
005aacc5  push eax 
005aacc6  lea eax, [ebp - 0xbc] 
005aaccc  mov dword ptr [ebp - 0xb8], 0 
005aacd6  mov ebx, dword ptr [edx] 
005aacd8  push eax 
005aacd9  call dword ptr [0x5ea358] __vbaObjSet
005aacdf  mov dword ptr [ebp - 0x184], ebx 
005aace5  mov ebx, dword ptr [ebp - 0x13c] 
005aaceb  mov ecx, dword ptr [ebp - 0x184] 
005aacf1  push eax 
005aacf2  push ebx 
005aacf3  call dword ptr [ecx + 0x5c] 
005aacf6  test eax, eax 
005aacf8  jge 0x5aad09 
005aacfa  push 0x5c 
005aacfc  push 0x40c980 
005aad01  push ebx 
005aad02  push eax 
005aad03  call dword ptr [0x5ea324] __vbaHresultCheckObj
005aad09  lea edx, [ebp - 0xc0] 
005aad0f  push edx 
005aad10  lea eax, [ebp - 0xbc] 
005aad16  push eax 
005aad17  lea ecx, [ebp - 0xb4] 
005aad1d  push ecx 
005aad1e  lea edx, [ebp - 0xb0] 
005aad24  push edx 
005aad25  lea eax, [ebp - 0xac] 
005aad2b  push eax 
005aad2c  push 5 
005aad2e  call dword ptr [0x5ea300] __vbaFreeObjList
005aad34  add esp, 0x18 
005aad37  lea ecx, [ebp - 0xd0] 
005aad3d  call dword ptr [0x5ea2d8] __vbaFreeVar
005aad43  mov ebx, dword ptr [ebp + 8] 
005aad46  mov ecx, dword ptr [ebx] 
005aad48  push ebx 
005aad49  call dword ptr [ecx + 0x300] 
005aad4f  push eax 
005aad50  lea edx, [ebp - 0xac] 
005aad56  push edx 
005aad57  call dword ptr [0x5ea358] __vbaObjSet
005aad5d  mov ecx, dword ptr [eax] 
005aad5f  push 0x96 
005aad64  push eax 
005aad65  mov dword ptr [ebp - 0x128], eax 
005aad6b  call dword ptr [ecx + 0x64] 
005aad6e  test eax, eax 
005aad70  jge 0x5aad87 
005aad72  mov edx, dword ptr [ebp - 0x128] 
005aad78  push 0x64 
005aad7a  push 0x40e0fc 
005aad7f  push edx 
005aad80  push eax 
005aad81  call dword ptr [0x5ea324] __vbaHresultCheckObj
005aad87  lea ecx, [ebp - 0xac] 
005aad8d  call dword ptr [0x5ea514] __vbaFreeObj
005aad93  lea eax, [ebp - 0xd0] 
005aad99  push eax 
005aad9a  mov dword ptr [ebp - 0xc8], 0x80020004 
005aada4  mov dword ptr [ebp - 0xd0], 0xa 
005aadae  call dword ptr [0x5ea34c] rtcRandomize
005aadb4  lea ecx, [ebp - 0xd0] 
005aadba  call dword ptr [0x5ea2d8] __vbaFreeVar
005aadc0  lea ecx, [ebp - 0xd0] 
005aadc6  push ecx 
005aadc7  mov dword ptr [ebp - 0xc8], 0x80020004 
005aadd1  mov dword ptr [ebp - 0xd0], 0xa 
005aaddb  call dword ptr [0x5ea33c] rtcRandomNext
005aade1  fstp dword ptr [ebp - 0x114] 
005aade7  fld dword ptr [ebp - 0x114] 
005aaded  fmul dword ptr [0x401d0c] 
005aadf3  fsub dword ptr [0x401d10] 
005aadf9  fnstsw ax 
005aadfb  test al, 0xd 
005aadfd  jne 0x5ab8c0 
005aae03  call dword ptr [0x5ea4d4] __vbaR8IntI2
005aae09  lea ecx, [ebp - 0xd0] 
005aae0f  mov word ptr [ebx + 0x36], ax 
005aae13  call dword ptr [0x5ea2d8] __vbaFreeVar
005aae19  cmp word ptr [ebx + 0x36], 1 
005aae1e  jne 0x5aae88 
005aae20  mov edx, dword ptr [ebx] 
005aae22  push ebx 
005aae23  call dword ptr [edx + 0x300] 
005aae29  push eax 
005aae2a  lea eax, [ebp - 0xac] 
005aae30  push eax 
005aae31  call dword ptr [0x5ea358] __vbaObjSet
005aae37  mov ecx, dword ptr [eax] 
005aae39  push 0x32 
005aae3b  push eax 
005aae3c  mov dword ptr [ebp - 0x128], eax 
005aae42  call dword ptr [ecx + 0x64] 
005aae45  test eax, eax 
005aae47  jge 0x5aae5e 
005aae49  mov edx, dword ptr [ebp - 0x128] 
005aae4f  push 0x64 
005aae51  push 0x40e0fc 
005aae56  push edx 
005aae57  push eax 
005aae58  call dword ptr [0x5ea324] __vbaHresultCheckObj
005aae5e  lea ecx, [ebp - 0xac] 
005aae64  call dword ptr [0x5ea514] __vbaFreeObj
005aae6a  mov ecx, dword ptr [ebx + 0x5c] 
005aae6d  lea edx, [ebp - 0xf0] 
005aae73  add ecx, 0x20 
005aae76  mov dword ptr [ebp - 0xe8], 0xffffffff 
005aae80  mov dword ptr [ebp - 0xf0], edi 
005aae86  call esi 
005aae88  cmp word ptr [ebx + 0x36], di 
005aae8c  jne 0x5aaef6 
005aae8e  mov eax, dword ptr [ebx] 
005aae90  push ebx 
005aae91  call dword ptr [eax + 0x300] 
005aae97  push eax 
005aae98  lea ecx, [ebp - 0xac] 
005aae9e  push ecx 
005aae9f  call dword ptr [0x5ea358] __vbaObjSet
005aaea5  mov edx, dword ptr [eax] 
005aaea7  push 0x32 
005aaea9  push eax 
005aaeaa  mov dword ptr [ebp - 0x128], eax 
005aaeb0  call dword ptr [edx + 0x64] 
005aaeb3  test eax, eax 
005aaeb5  jge 0x5aaecc 
005aaeb7  mov ecx, dword ptr [ebp - 0x128] 
005aaebd  push 0x64 
005aaebf  push 0x40e0fc 
005aaec4  push ecx 
005aaec5  push eax 
005aaec6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005aaecc  lea ecx, [ebp - 0xac] 
005aaed2  call dword ptr [0x5ea514] __vbaFreeObj
005aaed8  mov ecx, dword ptr [ebx + 0x5c] 
005aaedb  lea edx, [ebp - 0xf0] 
005aaee1  add ecx, 0x30 
005aaee4  mov dword ptr [ebp - 0xe8], 0xffffffff 
005aaeee  mov dword ptr [ebp - 0xf0], edi 
005aaef4  call esi 
005aaef6  mov edi, 3 
005aaefb  cmp word ptr [ebx + 0x36], di 
005aaeff  jne 0x5aaf4e 
005aaf01  mov edx, dword ptr [ebx] 
005aaf03  push ebx 
005aaf04  call dword ptr [edx + 0x300] 
005aaf0a  push eax 
005aaf0b  lea eax, [ebp - 0xac] 
005aaf11  push eax 
005aaf12  call dword ptr [0x5ea358] __vbaObjSet
005aaf18  mov esi, eax 
005aaf1a  mov ecx, dword ptr [esi] 
005aaf1c  push 0x32 
005aaf1e  push esi 
005aaf1f  call dword ptr [ecx + 0x64] 
005aaf22  test eax, eax 
005aaf24  jge 0x5aaf35 
005aaf26  push 0x64 
005aaf28  push 0x40e0fc 
005aaf2d  push esi 
005aaf2e  push eax 
005aaf2f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005aaf35  lea ecx, [ebp - 0xac] 
005aaf3b  call dword ptr [0x5ea514] __vbaFreeObj
005aaf41  mov edx, dword ptr [ebx + 0x5c] 
005aaf44  mov word ptr [edx + 0x40], 0xffff 
005aaf4a  cmp word ptr [ebx + 0x36], di 
005aaf4e  jle 0x5ab798 
005aaf54  mov word ptr [ebx + 0x36], 0 
005aaf5a  jmp 0x5ab798 
005aaf5f  mov eax, dword ptr [ebx + 0x5c] 
005aaf62  add eax, 0x20 
005aaf65  push eax 
005aaf66  lea ecx, [ebp - 0xf0] 
005aaf6c  push ecx 
005aaf6d  mov dword ptr [ebp - 0xe8], 6 
005aaf77  mov dword ptr [ebp - 0xf0], 0x8002 
005aaf81  call dword ptr [0x5ea3c0] __vbaVarTstEq
005aaf87  test ax, ax 
005aaf8a  jne 0x5ab147 
005aaf90  mov edx, dword ptr [ebx + 0x5c] 
005aaf93  add edx, 0x20 
005aaf96  push edx 
005aaf97  lea eax, [ebp - 0xf0] 
005aaf9d  push eax 
005aaf9e  lea ecx, [ebp - 0xd0] 
005aafa4  push ecx 
005aafa5  mov dword ptr [ebp - 0xe8], 1 
005aafaf  mov dword ptr [ebp - 0xf0], edi 
005aafb5  call dword ptr [0x5ea4b0] __vbaVarAdd
005aafbb  mov ecx, dword ptr [ebx + 0x5c] 
005aafbe  mov edx, eax 
005aafc0  add ecx, 0x20 
005aafc3  call esi 
005aafc5  lea ecx, [ebp - 0xd0] 
005aafcb  call dword ptr [0x5ea2d8] __vbaFreeVar
005aafd1  mov edx, dword ptr [ebx] 
005aafd3  push ebx 
005aafd4  call dword ptr [edx + 0x30c] 
005aafda  mov esi, dword ptr [0x5ea358] 
005aafe0  push eax 
005aafe1  lea eax, [ebp - 0xc0] 
005aafe7  push eax 
005aafe8  call esi 
005aafea  mov ecx, dword ptr [ebx] 
005aafec  push 0x40c928 
005aaff1  push 0 
005aaff3  push 4 
005aaff5  push ebx 
005aaff6  mov dword ptr [ebp - 0x13c], eax 
005aaffc  call dword ptr [ecx + 0x310] 
005ab002  push eax 
005ab003  lea edx, [ebp - 0xac] 
005ab009  push edx 
005ab00a  call esi 
005ab00c  push eax 
005ab00d  lea eax, [ebp - 0xd0] 
005ab013  push eax 
005ab014  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005ab01a  add esp, 0x10 
005ab01d  push eax 
005ab01e  call dword ptr [0x5ea3d4] __vbaCastObjVar
005ab024  push eax 
005ab025  lea ecx, [ebp - 0xb0] 
005ab02b  push ecx 
005ab02c  call esi 
005ab02e  mov edx, dword ptr [ebx + 0x5c] 
005ab031  add edx, 0x20 
005ab034  push edx 
005ab035  mov edi, eax 
005ab037  call dword ptr [0x5ea4a0] __vbaI4Var
005ab03d  mov esi, eax 
005ab03f  cmp esi, 8 
005ab042  jb 0x5ab04a 
005ab044  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
005ab04a  mov eax, dword ptr [edi] 
005ab04c  lea ecx, [ebp - 0xb4] 
005ab052  push ecx 
005ab053  mov ecx, dword ptr [ebp - 0x48] 
005ab056  shl esi, 4 
005ab059  add esi, ecx 
005ab05b  push esi 
005ab05c  push edi 
005ab05d  call dword ptr [eax + 0x24] 
005ab060  test eax, eax 
005ab062  jge 0x5ab077 
005ab064  push 0x24 
005ab066  push 0x40c928 
005ab06b  push edi 
005ab06c  mov edi, dword ptr [0x5ea324] 
005ab072  push eax 
005ab073  call edi 
005ab075  jmp 0x5ab07d 
005ab077  mov edi, dword ptr [0x5ea324] 
005ab07d  mov eax, dword ptr [ebp - 0xb4] 
005ab083  mov edx, dword ptr [eax] 
005ab085  lea ecx, [ebp - 0xb8] 
005ab08b  push ecx 
005ab08c  push eax 
005ab08d  mov esi, eax 
005ab08f  call dword ptr [edx + 0x34] 
005ab092  test eax, eax 
005ab094  jge 0x5ab0a1 
005ab096  push 0x34 
005ab098  push 0x40c970 
005ab09d  push esi 
005ab09e  push eax 
005ab09f  call edi 
005ab0a1  mov eax, dword ptr [ebp - 0xb8] 
005ab0a7  mov esi, dword ptr [ebp - 0x13c] 
005ab0ad  push eax 
005ab0ae  lea edx, [ebp - 0xbc] 
005ab0b4  mov dword ptr [ebp - 0xb8], 0 
005ab0be  mov ebx, dword ptr [esi] 
005ab0c0  push edx 
005ab0c1  call dword ptr [0x5ea358] __vbaObjSet
005ab0c7  push eax 
005ab0c8  push esi 
005ab0c9  call dword ptr [ebx + 0x5c] 
005ab0cc  test eax, eax 
005ab0ce  jge 0x5ab0db 
005ab0d0  push 0x5c 
005ab0d2  push 0x40c980 
005ab0d7  push esi 
005ab0d8  push eax 
005ab0d9  call edi 
005ab0db  lea eax, [ebp - 0xc0] 
005ab0e1  push eax 
005ab0e2  lea ecx, [ebp - 0xbc] 
005ab0e8  push ecx 
005ab0e9  lea edx, [ebp - 0xb4] 
005ab0ef  push edx 
005ab0f0  lea eax, [ebp - 0xb0] 
005ab0f6  push eax 
005ab0f7  lea ecx, [ebp - 0xac] 
005ab0fd  push ecx 
005ab0fe  push 5 
005ab100  call dword ptr [0x5ea300] __vbaFreeObjList
005ab106  add esp, 0x18 
005ab109  lea ecx, [ebp - 0xd0] 
005ab10f  call dword ptr [0x5ea2d8] __vbaFreeVar
005ab115  jmp 0x5ab798 
005ab11a  mov edx, dword ptr [ebx + 0x5c] 
005ab11d  add edx, 0x30 
005ab120  push edx 
005ab121  lea eax, [ebp - 0xf0] 
005ab127  push eax 
005ab128  mov dword ptr [ebp - 0xe8], 6 
005ab132  mov dword ptr [ebp - 0xf0], 0x8002 
005ab13c  call dword ptr [0x5ea3c0] __vbaVarTstEq
005ab142  test ax, ax 
005ab145  je 0x5ab16d 
005ab147  mov ecx, dword ptr [ebx + 0x5c] 
005ab14a  lea edx, [ebp - 0xf0] 
005ab150  mov dword ptr [ebp - 0xe8], 0 
005ab15a  mov dword ptr [ebp - 0xf0], edi 
005ab160  call esi 
005ab162  mov word ptr [ebx + 0x36], 0 
005ab168  jmp 0x5ab798 
005ab16d  mov ecx, dword ptr [ebx + 0x5c] 
005ab170  add ecx, 0x30 
005ab173  push ecx 
005ab174  lea edx, [ebp - 0xf0] 
005ab17a  push edx 
005ab17b  lea eax, [ebp - 0xd0] 
005ab181  push eax 
005ab182  mov dword ptr [ebp - 0xe8], 1 
005ab18c  mov dword ptr [ebp - 0xf0], edi 
005ab192  call dword ptr [0x5ea4b0] __vbaVarAdd
005ab198  mov ecx, dword ptr [ebx + 0x5c] 
005ab19b  mov edx, eax 
005ab19d  add ecx, 0x30 
005ab1a0  call esi 
005ab1a2  lea ecx, [ebp - 0xd0] 
005ab1a8  call dword ptr [0x5ea2d8] __vbaFreeVar
005ab1ae  mov ecx, dword ptr [ebx] 
005ab1b0  push ebx 
005ab1b1  call dword ptr [ecx + 0x30c] 
005ab1b7  mov esi, dword ptr [0x5ea358] 
005ab1bd  push eax 
005ab1be  lea edx, [ebp - 0xc0] 
005ab1c4  push edx 
005ab1c5  call esi 
005ab1c7  push 0x40c928 
005ab1cc  push 0 
005ab1ce  push 4 
005ab1d0  mov dword ptr [ebp - 0x13c], eax 
005ab1d6  mov eax, dword ptr [ebx] 
005ab1d8  push ebx 
005ab1d9  call dword ptr [eax + 0x310] 
005ab1df  push eax 
005ab1e0  lea ecx, [ebp - 0xac] 
005ab1e6  push ecx 
005ab1e7  call esi 
005ab1e9  push eax 
005ab1ea  lea edx, [ebp - 0xd0] 
005ab1f0  push edx 
005ab1f1  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005ab1f7  add esp, 0x10 
005ab1fa  push eax 
005ab1fb  call dword ptr [0x5ea3d4] __vbaCastObjVar
005ab201  push eax 
005ab202  lea eax, [ebp - 0xb0] 
005ab208  push eax 
005ab209  call esi 
005ab20b  mov ecx, dword ptr [ebx + 0x5c] 
005ab20e  add ecx, 0x30 
005ab211  push ecx 
005ab212  mov edi, eax 
005ab214  call dword ptr [0x5ea4a0] __vbaI4Var
005ab21a  mov esi, eax 
005ab21c  cmp esi, 8 
005ab21f  jb 0x5ab227 
005ab221  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
005ab227  mov edx, dword ptr [edi] 
005ab229  lea eax, [ebp - 0xb4] 
005ab22f  push eax 
005ab230  mov eax, dword ptr [ebp - 0x90] 
005ab236  shl esi, 4 
005ab239  add esi, eax 
005ab23b  push esi 
005ab23c  push edi 
005ab23d  call dword ptr [edx + 0x24] 
005ab240  jmp 0x5ab30a 
005ab245  mov ecx, dword ptr [ebx + 0x5c] 
005ab248  mov ax, word ptr [ecx + 0x40] 
005ab24c  cmp ax, 6 
005ab250  jne 0x5ab275 
005ab252  lea edx, [ebp - 0xf0] 
005ab258  mov dword ptr [ebp - 0xe8], 0 
005ab262  mov dword ptr [ebp - 0xf0], edi 
005ab268  call esi 
005ab26a  mov word ptr [ebx + 0x36], 0 
005ab270  jmp 0x5ab798 
005ab275  add ax, 1 
005ab279  jo 0x5ab8c5 
005ab27f  mov word ptr [ecx + 0x40], ax 
005ab283  mov eax, dword ptr [ebx] 
005ab285  push ebx 
005ab286  call dword ptr [eax + 0x30c] 
005ab28c  mov esi, dword ptr [0x5ea358] 
005ab292  push eax 
005ab293  lea ecx, [ebp - 0xc0] 
005ab299  push ecx 
005ab29a  call esi 
005ab29c  mov edx, dword ptr [ebx] 
005ab29e  push 0x40c928 
005ab2a3  push 0 
005ab2a5  push 4 
005ab2a7  push ebx 
005ab2a8  mov dword ptr [ebp - 0x13c], eax 
005ab2ae  call dword ptr [edx + 0x310] 
005ab2b4  push eax 
005ab2b5  lea eax, [ebp - 0xac] 
005ab2bb  push eax 
005ab2bc  call esi 
005ab2be  push eax 
005ab2bf  lea ecx, [ebp - 0xd0] 
005ab2c5  push ecx 
005ab2c6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005ab2cc  add esp, 0x10 
005ab2cf  push eax 
005ab2d0  call dword ptr [0x5ea3d4] __vbaCastObjVar
005ab2d6  push eax 
005ab2d7  lea edx, [ebp - 0xb0] 
005ab2dd  push edx 
005ab2de  call esi 
005ab2e0  mov edi, eax 
005ab2e2  mov eax, dword ptr [ebx + 0x5c] 
005ab2e5  movsx esi, word ptr [eax + 0x40] 
005ab2e9  cmp esi, 8 
005ab2ec  jb 0x5ab2f4 
005ab2ee  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
005ab2f4  mov eax, dword ptr [ebp - 0x78] 
005ab2f7  mov ecx, dword ptr [edi] 
005ab2f9  lea edx, [ebp - 0xb4] 
005ab2ff  shl esi, 4 
005ab302  push edx 
005ab303  add esi, eax 
005ab305  push esi 
005ab306  push edi 
005ab307  call dword ptr [ecx + 0x24] 
005ab30a  test eax, eax 
005ab30c  jge 0x5ab321 
005ab30e  push 0x24 
005ab310  push 0x40c928 
005ab315  push edi 
005ab316  mov edi, dword ptr [0x5ea324] 
005ab31c  push eax 
005ab31d  call edi 
005ab31f  jmp 0x5ab327 
005ab321  mov edi, dword ptr [0x5ea324] 
005ab327  mov eax, dword ptr [ebp - 0xb4] 
005ab32d  mov ecx, dword ptr [eax] 
005ab32f  lea edx, [ebp - 0xb8] 
005ab335  push edx 
005ab336  push eax 
005ab337  mov esi, eax 
005ab339  call dword ptr [ecx + 0x34] 
005ab33c  test eax, eax 
005ab33e  jge 0x5ab34b 
005ab340  push 0x34 
005ab342  push 0x40c970 
005ab347  push esi 
005ab348  push eax 
005ab349  call edi 
005ab34b  mov eax, dword ptr [ebp - 0xb8] 
005ab351  mov esi, dword ptr [ebp - 0x13c] 
005ab357  push eax 
005ab358  lea eax, [ebp - 0xbc] 
005ab35e  mov dword ptr [ebp - 0xb8], 0 
005ab368  mov ebx, dword ptr [esi] 
005ab36a  push eax 
005ab36b  call dword ptr [0x5ea358] __vbaObjSet
005ab371  push eax 
005ab372  push esi 
005ab373  call dword ptr [ebx + 0x5c] 
005ab376  test eax, eax 
005ab378  jge 0x5ab385 
005ab37a  push 0x5c 
005ab37c  push 0x40c980 
005ab381  push esi 
005ab382  push eax 
005ab383  call edi 
005ab385  lea ecx, [ebp - 0xc0] 
005ab38b  push ecx 
005ab38c  lea edx, [ebp - 0xbc] 
005ab392  push edx 
005ab393  lea eax, [ebp - 0xb4] 
005ab399  push eax 
005ab39a  lea ecx, [ebp - 0xb0] 
005ab3a0  push ecx 
005ab3a1  lea edx, [ebp - 0xac] 
005ab3a7  push edx 
005ab3a8  push 5 
005ab3aa  call dword ptr [0x5ea300] __vbaFreeObjList
005ab3b0  add esp, 0x18 
005ab3b3  lea ecx, [ebp - 0xd0] 
005ab3b9  call dword ptr [0x5ea2d8] __vbaFreeVar
005ab3bf  jmp 0x5ab798 
005ab3c4  mov eax, dword ptr [ebx] 
005ab3c6  push ebx 
005ab3c7  call dword ptr [eax + 0x30c] 
005ab3cd  push eax 
005ab3ce  lea ecx, [ebp - 0xc0] 
005ab3d4  push ecx 
005ab3d5  call dword ptr [0x5ea358] __vbaObjSet
005ab3db  mov edx, dword ptr [ebx] 
005ab3dd  push 0x40c928 
005ab3e2  push 0 
005ab3e4  push 4 
005ab3e6  push ebx 
005ab3e7  mov dword ptr [ebp - 0x13c], eax 
005ab3ed  call dword ptr [edx + 0x310] 
005ab3f3  mov ebx, dword ptr [0x5ea358] 
005ab3f9  push eax 
005ab3fa  lea eax, [ebp - 0xac] 
005ab400  push eax 
005ab401  call ebx 
005ab403  push eax 
005ab404  lea ecx, [ebp - 0xd0] 
005ab40a  push ecx 
005ab40b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005ab411  add esp, 0x10 
005ab414  push eax 
005ab415  call dword ptr [0x5ea3d4] __vbaCastObjVar
005ab41b  push eax 
005ab41c  lea edx, [ebp - 0xb0] 
005ab422  push edx 
005ab423  call ebx 
005ab425  mov edx, dword ptr [ebp - 0x60] 
005ab428  lea ecx, [ebp - 0xb4] 
005ab42e  push ecx 
005ab42f  mov ebx, eax 
005ab431  mov eax, dword ptr [ebx] 
005ab433  push edx 
005ab434  push ebx 
005ab435  call dword ptr [eax + 0x24] 
005ab438  test eax, eax 
005ab43a  jge 0x5ab44b 
005ab43c  push 0x24 
005ab43e  push 0x40c928 
005ab443  push ebx 
005ab444  push eax 
005ab445  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ab44b  mov eax, dword ptr [ebp - 0xb4] 
005ab451  mov ecx, dword ptr [eax] 
005ab453  lea edx, [ebp - 0xb8] 
005ab459  push edx 
005ab45a  push eax 
005ab45b  mov ebx, eax 
005ab45d  call dword ptr [ecx + 0x34] 
005ab460  test eax, eax 
005ab462  jge 0x5ab473 
005ab464  push 0x34 
005ab466  push 0x40c970 
005ab46b  push ebx 
005ab46c  push eax 
005ab46d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ab473  mov eax, dword ptr [ebp - 0xb8] 
005ab479  mov ecx, dword ptr [ebp - 0x13c] 
005ab47f  push eax 
005ab480  lea edx, [ebp - 0xbc] 
005ab486  mov dword ptr [ebp - 0xb8], 0 
005ab490  mov ebx, dword ptr [ecx] 
005ab492  push edx 
005ab493  call dword ptr [0x5ea358] __vbaObjSet
005ab499  push eax 
005ab49a  mov dword ptr [ebp - 0x188], ebx 
005ab4a0  mov ebx, dword ptr [ebp - 0x13c] 
005ab4a6  mov eax, dword ptr [ebp - 0x188] 
005ab4ac  push ebx 
005ab4ad  call dword ptr [eax + 0x5c] 
005ab4b0  test eax, eax 
005ab4b2  jge 0x5ab4c3 
005ab4b4  push 0x5c 
005ab4b6  push 0x40c980 
005ab4bb  push ebx 
005ab4bc  push eax 
005ab4bd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ab4c3  lea ecx, [ebp - 0xc0] 
005ab4c9  push ecx 
005ab4ca  lea edx, [ebp - 0xbc] 
005ab4d0  push edx 
005ab4d1  lea eax, [ebp - 0xb4] 
005ab4d7  push eax 
005ab4d8  lea ecx, [ebp - 0xb0] 
005ab4de  push ecx 
005ab4df  lea edx, [ebp - 0xac] 
005ab4e5  push edx 
005ab4e6  push 5 
005ab4e8  call dword ptr [0x5ea300] __vbaFreeObjList
005ab4ee  add esp, 0x18 
005ab4f1  lea ecx, [ebp - 0xd0] 
005ab4f7  call dword ptr [0x5ea2d8] __vbaFreeVar
005ab4fd  mov eax, dword ptr [ebp + 8] 
005ab500  mov ecx, dword ptr [eax] 
005ab502  push eax 
005ab503  call dword ptr [ecx + 0x30c] 
005ab509  push eax 
005ab50a  lea edx, [ebp - 0xac] 
005ab510  push edx 
005ab511  call dword ptr [0x5ea358] __vbaObjSet
005ab517  mov ebx, dword ptr [eax] 
005ab519  push 0 
005ab51b  mov dword ptr [ebp - 0x128], eax 
005ab521  call dword ptr [0x5ea2b8] __vbaStrI2
005ab527  mov edx, eax 
005ab529  lea ecx, [ebp - 0xa0] 
005ab52f  call dword ptr [0x5ea4e8] __vbaStrMove
005ab535  push eax 
005ab536  mov dword ptr [ebp - 0x18c], ebx 
005ab53c  mov ebx, dword ptr [ebp - 0x128] 
005ab542  mov eax, dword ptr [ebp - 0x18c] 
005ab548  push ebx 
005ab549  call dword ptr [eax + 0xbc] 
005ab54f  test eax, eax 
005ab551  jge 0x5ab565 
005ab553  push 0xbc 
005ab558  push 0x40c980 
005ab55d  push ebx 
005ab55e  push eax 
005ab55f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ab565  lea ecx, [ebp - 0xa0] 
005ab56b  call dword ptr [0x5ea510] __vbaFreeStr
005ab571  lea ecx, [ebp - 0xac] 
005ab577  call dword ptr [0x5ea514] __vbaFreeObj
005ab57d  push 0x5e0324 
005ab582  call dword ptr [0x5ea4a0] __vbaI4Var
005ab588  mov dword ptr [ebp - 0xe8], eax 
005ab58e  mov eax, dword ptr [0x5e0628] 
005ab593  test eax, eax 
005ab595  mov dword ptr [ebp - 0xf0], 3 
005ab59f  jne 0x5ab5b6 
005ab5a1  push 0x5e0628 
005ab5a6  push 0x402d6c 
005ab5ab  call dword ptr [0x5ea460] __vbaNew2
005ab5b1  mov eax, dword ptr [0x5e0628] 
005ab5b6  mov edx, dword ptr [ebp - 0xf0] 
005ab5bc  sub esp, 0x10 
005ab5bf  mov ecx, esp 
005ab5c1  mov dword ptr [ecx], edx 
005ab5c3  mov edx, dword ptr [ebp - 0xec] 
005ab5c9  mov dword ptr [ecx + 4], edx 
005ab5cc  mov edx, dword ptr [ebp - 0xe8] 
005ab5d2  mov dword ptr [ecx + 8], edx 
005ab5d5  mov edx, dword ptr [ebp - 0xe4] 
005ab5db  push 1 
005ab5dd  push 3 
005ab5df  mov dword ptr [ecx + 0xc], edx 
005ab5e2  mov ecx, dword ptr [eax] 
005ab5e4  push eax 
005ab5e5  call dword ptr [ecx + 0x2fc] 
005ab5eb  mov ebx, dword ptr [0x5ea358] 
005ab5f1  push eax 
005ab5f2  lea edx, [ebp - 0xac] 
005ab5f8  push edx 
005ab5f9  call ebx 
005ab5fb  push eax 
005ab5fc  call dword ptr [0x5ea2e4] __vbaLateIdCall
005ab602  add esp, 0x1c 
005ab605  lea ecx, [ebp - 0xac] 
005ab60b  call dword ptr [0x5ea514] __vbaFreeObj
005ab611  cmp word ptr [0x5e00b8], 0 
005ab619  jne 0x5ab71f 
005ab61f  mov edx, 0x40d580 
005ab624  lea ecx, [ebp - 0xa0] 
005ab62a  call dword ptr [0x5ea474] __vbaStrCopy
005ab630  lea eax, [ebp - 0xa0] 
005ab636  push eax 
005ab637  call 0x5b50f0 
005ab63c  lea ecx, [ebp - 0xa0] 
005ab642  call dword ptr [0x5ea510] __vbaFreeStr
005ab648  lea edx, [ebp - 0xf0] 
005ab64e  mov ecx, 0x5e017c 
005ab653  mov dword ptr [ebp - 0xe8], 0 
005ab65d  mov dword ptr [ebp - 0xf0], edi 
005ab663  call esi 
005ab665  mov eax, dword ptr [0x5e0588] 
005ab66a  test eax, eax 
005ab66c  mov dword ptr [ebp - 0xe8], 0xf 
005ab676  mov dword ptr [ebp - 0xf0], edi 
005ab67c  mov dword ptr [ebp - 0xf8], 0 
005ab686  mov dword ptr [ebp - 0x100], edi 
005ab68c  jne 0x5ab6a3 
005ab68e  push 0x5e0588 
005ab693  push 0x4090f8 
005ab698  call dword ptr [0x5ea460] __vbaNew2
005ab69e  mov eax, dword ptr [0x5e0588] 
005ab6a3  mov edx, dword ptr [ebp - 0xf0] 
005ab6a9  sub esp, 0x10 
005ab6ac  mov ecx, esp 
005ab6ae  mov dword ptr [ecx], edx 
005ab6b0  mov edx, dword ptr [ebp - 0xec] 
005ab6b6  mov dword ptr [ecx + 4], edx 
005ab6b9  mov edx, dword ptr [ebp - 0xe8] 
005ab6bf  mov dword ptr [ecx + 8], edx 
005ab6c2  mov edx, dword ptr [ebp - 0xe4] 
005ab6c8  mov dword ptr [ecx + 0xc], edx 
005ab6cb  mov edx, dword ptr [ebp - 0x100] 
005ab6d1  sub esp, 0x10 
005ab6d4  mov ecx, esp 
005ab6d6  mov dword ptr [ecx], edx 
005ab6d8  mov edx, dword ptr [ebp - 0xfc] 
005ab6de  mov dword ptr [ecx + 4], edx 
005ab6e1  mov edx, dword ptr [ebp - 0xf8] 
005ab6e7  mov dword ptr [ecx + 8], edx 
005ab6ea  mov edx, dword ptr [ebp - 0xf4] 
005ab6f0  push edi 
005ab6f1  push 5 
005ab6f3  mov dword ptr [ecx + 0xc], edx 
005ab6f6  mov ecx, dword ptr [eax] 
005ab6f8  push eax 
005ab6f9  call dword ptr [ecx + 0x34c] 
005ab6ff  push eax 
005ab700  lea edx, [ebp - 0xac] 
005ab706  push edx 
005ab707  call ebx 
005ab709  push eax 
005ab70a  call dword ptr [0x5ea2e4] __vbaLateIdCall
005ab710  add esp, 0x2c 
005ab713  lea ecx, [ebp - 0xac] 
005ab719  call dword ptr [0x5ea514] __vbaFreeObj
005ab71f  mov esi, dword ptr [ebp + 8] 
005ab722  mov eax, dword ptr [esi] 
005ab724  push esi 
005ab725  call dword ptr [eax + 0x300] 
005ab72b  push eax 
005ab72c  lea ecx, [ebp - 0xac] 
005ab732  push ecx 
005ab733  call ebx 
005ab735  mov edi, eax 
005ab737  mov edx, dword ptr [edi] 
005ab739  push 0 
005ab73b  push edi 
005ab73c  call dword ptr [edx + 0x5c] 
005ab73f  test eax, eax 
005ab741  jge 0x5ab752 
005ab743  push 0x5c 
005ab745  push 0x40e0fc 
005ab74a  push edi 
005ab74b  push eax 
005ab74c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ab752  mov edi, dword ptr [0x5ea514] 
005ab758  lea ecx, [ebp - 0xac] 
005ab75e  call edi 
005ab760  mov eax, dword ptr [esi] 
005ab762  push esi 
005ab763  call dword ptr [eax + 0x300] 
005ab769  push eax 
005ab76a  lea ecx, [ebp - 0xac] 
005ab770  push ecx 
005ab771  call ebx 
005ab773  mov esi, eax 
005ab775  mov edx, dword ptr [esi] 
005ab777  push 1 
005ab779  push esi 
005ab77a  call dword ptr [edx + 0x64] 
005ab77d  test eax, eax 
005ab77f  jge 0x5ab790 
005ab781  push 0x64 
005ab783  push 0x40e0fc 
005ab788  push esi 
005ab789  push eax 
005ab78a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ab790  lea ecx, [ebp - 0xac] 
005ab796  call edi 
005ab798  mov dword ptr [ebp - 4], 0 
005ab79f  wait  
005ab7a0  push 0x5ab890 
005ab7a5  jmp 0x5ab816 
005ab7a7  lea eax, [ebp - 0xa8] 
005ab7ad  push eax 
005ab7ae  lea ecx, [ebp - 0xa4] 
005ab7b4  push ecx 
005ab7b5  lea edx, [ebp - 0xa0] 
005ab7bb  push edx 
005ab7bc  push 3 
005ab7be  call dword ptr [0x5ea484] __vbaFreeStrList
005ab7c4  add esp, 0x10 
005ab7c7  lea eax, [ebp - 0xc0] 
005ab7cd  push eax 
005ab7ce  lea ecx, [ebp - 0xbc] 
005ab7d4  push ecx 
005ab7d5  lea edx, [ebp - 0xb8] 
005ab7db  push edx 
005ab7dc  lea eax, [ebp - 0xb4] 
005ab7e2  push eax 
005ab7e3  lea ecx, [ebp - 0xb0] 
005ab7e9  push ecx 
005ab7ea  lea edx, [ebp - 0xac] 
005ab7f0  push edx 
005ab7f1  push 6 
005ab7f3  call dword ptr [0x5ea300] __vbaFreeObjList
005ab7f9  add esp, 0x1c 
005ab7fc  lea eax, [ebp - 0xe0] 
005ab802  push eax 
005ab803  lea ecx, [ebp - 0xd0] 
005ab809  push ecx 
005ab80a  push 2 
005ab80c  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ab812  add esp, 0xc 
005ab815  ret  
005ab816  lea ecx, [ebp - 0x24] 
005ab819  call dword ptr [0x5ea2d8] __vbaFreeVar
005ab81f  mov esi, dword ptr [0x5ea330] 
005ab825  lea eax, [ebp - 0x114] 
005ab82b  push eax 
005ab82c  lea edx, [ebp - 0x3c] 
005ab82f  push 0 
005ab831  mov dword ptr [ebp - 0x114], edx 
005ab837  call esi 
005ab839  lea edx, [ebp - 0x118] 
005ab83f  push edx 
005ab840  lea ecx, [ebp - 0x54] 
005ab843  push 0 
005ab845  mov dword ptr [ebp - 0x118], ecx 
005ab84b  call esi 
005ab84d  lea ecx, [ebp - 0x11c] 
005ab853  push ecx 
005ab854  lea eax, [ebp - 0x6c] 
005ab857  push 0 
005ab859  mov dword ptr [ebp - 0x11c], eax 
005ab85f  call esi 
005ab861  lea eax, [ebp - 0x120] 
005ab867  push eax 
005ab868  lea edx, [ebp - 0x84] 
005ab86e  push 0 
005ab870  mov dword ptr [ebp - 0x120], edx 
005ab876  call esi 
005ab878  lea edx, [ebp - 0x124] 
005ab87e  push edx 
005ab87f  lea ecx, [ebp - 0x9c] 
005ab885  push 0 
005ab887  mov dword ptr [ebp - 0x124], ecx 
005ab88d  call esi 
005ab88f  ret  
005ab890  mov eax, dword ptr [ebp + 8] 
005ab893  mov ecx, dword ptr [eax] 
005ab895  push eax 
005ab896  call dword ptr [ecx + 8] 
005ab899  mov ecx, dword ptr [ebp - 0x14] 
005ab89c  mov eax, dword ptr [ebp - 4] 
005ab89f  pop edi 
005ab8a0  pop esi 
005ab8a1  mov dword ptr fs:[0], ecx 
005ab8a8  pop ebx 
005ab8a9  mov esp, ebp 
005ab8ab  pop ebp 
005ab8ac  ret 4 
005ab8af  nop  
005ab8c0  jmp 0x40237c 
005ab8c5  call dword ptr [0x5ea458] __vbaErrorOverflow
005ab8cb  nop  
005ab8cc  nop  
005ab8cd  nop  
005ab8ce  nop  
005ab8cf  nop  
