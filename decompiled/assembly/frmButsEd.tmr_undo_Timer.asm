0056be00  push ebp 
0056be01  mov ebp, esp 
0056be03  sub esp, 0xc 
0056be06  push 0x402376 
0056be0b  mov eax, dword ptr fs:[0] 
0056be11  push eax 
0056be12  mov dword ptr fs:[0], esp 
0056be19  sub esp, 0xe4 
0056be1f  push ebx 
0056be20  push esi 
0056be21  mov esi, dword ptr [ebp + 8] 
0056be24  push edi 
0056be25  mov eax, esi 
0056be27  and esi, 0xfffffffe 
0056be2a  mov ecx, dword ptr [esi] 
0056be2c  mov dword ptr [ebp - 0xc], esp 
0056be2f  and eax, 1 
0056be32  mov dword ptr [ebp - 8], 0x4013c8 
0056be39  push esi 
0056be3a  mov dword ptr [ebp - 4], eax 
0056be3d  mov dword ptr [ebp + 8], esi 
0056be40  call dword ptr [ecx + 4] 
0056be43  xor eax, eax 
0056be45  push 0x40ec04 
0056be4a  lea edx, [ebp - 0x2c] 
0056be4d  push edx 
0056be4e  mov dword ptr [ebp - 0x30], eax 
0056be51  mov dword ptr [ebp - 0x34], eax 
0056be54  mov dword ptr [ebp - 0x38], eax 
0056be57  mov dword ptr [ebp - 0x3c], eax 
0056be5a  mov dword ptr [ebp - 0x40], eax 
0056be5d  mov dword ptr [ebp - 0x44], eax 
0056be60  mov dword ptr [ebp - 0x48], eax 
0056be63  mov dword ptr [ebp - 0x4c], eax 
0056be66  mov dword ptr [ebp - 0x50], eax 
0056be69  mov dword ptr [ebp - 0x60], eax 
0056be6c  mov dword ptr [ebp - 0x70], eax 
0056be6f  mov dword ptr [ebp - 0x80], eax 
0056be72  mov dword ptr [ebp - 0x90], eax 
0056be78  mov dword ptr [ebp - 0x94], eax 
0056be7e  call dword ptr [0x5ea3d8] __vbaAryConstruct
0056be84  mov eax, dword ptr [ebp - 0x20] 
0056be87  mov edi, dword ptr [0x5ea2cc] 
0056be8d  mov ebx, 2 
0056be92  lea edx, [ebp - 0x80] 
0056be95  lea ecx, [eax + 0x10] 
0056be98  mov dword ptr [ebp - 0x78], ebx 
0056be9b  mov dword ptr [ebp - 0x80], ebx 
0056be9e  call edi 
0056bea0  mov ecx, dword ptr [ebp - 0x20] 
0056bea3  lea edx, [ebp - 0x80] 
0056bea6  add ecx, 0x20 
0056bea9  mov dword ptr [ebp - 0x78], 3 
0056beb0  mov dword ptr [ebp - 0x80], ebx 
0056beb3  call edi 
0056beb5  mov eax, dword ptr [ebp - 0x20] 
0056beb8  lea edx, [ebp - 0x80] 
0056bebb  lea ecx, [eax + 0x30] 
0056bebe  mov dword ptr [ebp - 0x78], 4 
0056bec5  mov dword ptr [ebp - 0x80], ebx 
0056bec8  call edi 
0056beca  mov ecx, dword ptr [ebp - 0x20] 
0056becd  lea edx, [ebp - 0x80] 
0056bed0  add ecx, 0x40 
0056bed3  mov dword ptr [ebp - 0x78], 5 
0056beda  mov dword ptr [ebp - 0x80], ebx 
0056bedd  call edi 
0056bedf  mov eax, dword ptr [ebp - 0x20] 
0056bee2  lea edx, [ebp - 0x80] 
0056bee5  lea ecx, [eax + 0x50] 
0056bee8  mov dword ptr [ebp - 0x78], 5 
0056beef  mov dword ptr [ebp - 0x80], ebx 
0056bef2  call edi 
0056bef4  mov ecx, dword ptr [ebp - 0x20] 
0056bef7  lea edx, [ebp - 0x80] 
0056befa  add ecx, 0x60 
0056befd  mov dword ptr [ebp - 0x78], 5 
0056bf04  mov dword ptr [ebp - 0x80], ebx 
0056bf07  call edi 
0056bf09  mov edx, dword ptr [esi] 
0056bf0b  push esi 
0056bf0c  call dword ptr [edx + 0x31c] 
0056bf12  mov edi, dword ptr [0x5ea358] 
0056bf18  push eax 
0056bf19  lea eax, [ebp - 0x38] 
0056bf1c  push eax 
0056bf1d  call edi 
0056bf1f  mov ebx, eax 
0056bf21  mov ecx, dword ptr [ebx] 
0056bf23  lea edx, [ebp - 0x30] 
0056bf26  push edx 
0056bf27  push ebx 
0056bf28  call dword ptr [ecx + 0x70] 
0056bf2b  test eax, eax 
0056bf2d  jge 0x56bf3e 
0056bf2f  push 0x70 
0056bf31  push 0x40e0fc 
0056bf36  push ebx 
0056bf37  push eax 
0056bf38  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056bf3e  mov eax, dword ptr [ebp - 0x30] 
0056bf41  push eax 
0056bf42  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056bf48  call dword ptr [0x5ea384] __vbaFpR8
0056bf4e  fcomp qword ptr [0x401248] 
0056bf54  fnstsw ax 
0056bf56  test ah, 0x40 
0056bf59  je 0x56bf62 
0056bf5b  mov ebx, 1 
0056bf60  jmp 0x56bf64 
0056bf62  xor ebx, ebx 
0056bf64  lea ecx, [ebp - 0x30] 
0056bf67  call dword ptr [0x5ea510] __vbaFreeStr
0056bf6d  lea ecx, [ebp - 0x38] 
0056bf70  call dword ptr [0x5ea514] __vbaFreeObj
0056bf76  neg ebx 
0056bf78  test bx, bx 
0056bf7b  je 0x56c18e 
0056bf81  mov ecx, dword ptr [esi] 
0056bf83  push esi 
0056bf84  call dword ptr [ecx + 0x358] 
0056bf8a  push eax 
0056bf8b  lea edx, [ebp - 0x4c] 
0056bf8e  push edx 
0056bf8f  call edi 
0056bf91  push 0x40c928 
0056bf96  push 0 
0056bf98  push 4 
0056bf9a  mov dword ptr [ebp - 0xb0], eax 
0056bfa0  mov eax, dword ptr [esi] 
0056bfa2  push esi 
0056bfa3  call dword ptr [eax + 0x3bc] 
0056bfa9  push eax 
0056bfaa  lea ecx, [ebp - 0x38] 
0056bfad  push ecx 
0056bfae  call edi 
0056bfb0  push eax 
0056bfb1  lea edx, [ebp - 0x60] 
0056bfb4  push edx 
0056bfb5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056bfbb  add esp, 0x10 
0056bfbe  push eax 
0056bfbf  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056bfc5  push eax 
0056bfc6  lea eax, [ebp - 0x3c] 
0056bfc9  push eax 
0056bfca  call edi 
0056bfcc  mov ebx, eax 
0056bfce  lea edx, [ebp - 0x40] 
0056bfd1  push edx 
0056bfd2  lea eax, [ebp - 0x70] 
0056bfd5  push eax 
0056bfd6  mov dword ptr [ebp - 0x68], 7 
0056bfdd  mov dword ptr [ebp - 0x70], 2 
0056bfe4  mov ecx, dword ptr [ebx] 
0056bfe6  push ebx 
0056bfe7  call dword ptr [ecx + 0x24] 
0056bfea  test eax, eax 
0056bfec  jge 0x56bffd 
0056bfee  push 0x24 
0056bff0  push 0x40c928 
0056bff5  push ebx 
0056bff6  push eax 
0056bff7  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056bffd  mov eax, dword ptr [ebp - 0x40] 
0056c000  mov ecx, dword ptr [eax] 
0056c002  lea edx, [ebp - 0x44] 
0056c005  push edx 
0056c006  push eax 
0056c007  mov ebx, eax 
0056c009  call dword ptr [ecx + 0x34] 
0056c00c  test eax, eax 
0056c00e  jge 0x56c01f 
0056c010  push 0x34 
0056c012  push 0x40c970 
0056c017  push ebx 
0056c018  push eax 
0056c019  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c01f  mov eax, dword ptr [ebp - 0x44] 
0056c022  mov ecx, dword ptr [ebp - 0xb0] 
0056c028  push eax 
0056c029  lea edx, [ebp - 0x48] 
0056c02c  mov dword ptr [ebp - 0x44], 0 
0056c033  mov ebx, dword ptr [ecx] 
0056c035  push edx 
0056c036  call edi 
0056c038  push eax 
0056c039  mov dword ptr [ebp - 0xe0], ebx 
0056c03f  mov ebx, dword ptr [ebp - 0xb0] 
0056c045  mov eax, dword ptr [ebp - 0xe0] 
0056c04b  push ebx 
0056c04c  call dword ptr [eax + 0x5c] 
0056c04f  test eax, eax 
0056c051  jge 0x56c062 
0056c053  push 0x5c 
0056c055  push 0x40c980 
0056c05a  push ebx 
0056c05b  push eax 
0056c05c  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c062  lea ecx, [ebp - 0x4c] 
0056c065  push ecx 
0056c066  lea edx, [ebp - 0x48] 
0056c069  push edx 
0056c06a  lea eax, [ebp - 0x40] 
0056c06d  push eax 
0056c06e  lea ecx, [ebp - 0x3c] 
0056c071  push ecx 
0056c072  lea edx, [ebp - 0x38] 
0056c075  push edx 
0056c076  push 5 
0056c078  call dword ptr [0x5ea300] __vbaFreeObjList
0056c07e  add esp, 0x18 
0056c081  lea eax, [ebp - 0x70] 
0056c084  push eax 
0056c085  lea ecx, [ebp - 0x60] 
0056c088  push ecx 
0056c089  push 2 
0056c08b  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056c091  mov edx, dword ptr [esi] 
0056c093  add esp, 0xc 
0056c096  push esi 
0056c097  call dword ptr [edx + 0x31c] 
0056c09d  push eax 
0056c09e  lea eax, [ebp - 0x38] 
0056c0a1  push eax 
0056c0a2  call edi 
0056c0a4  mov ebx, dword ptr [eax] 
0056c0a6  push 1 
0056c0a8  mov dword ptr [ebp - 0xa0], eax 
0056c0ae  call dword ptr [0x5ea2b8] __vbaStrI2
0056c0b4  mov edx, eax 
0056c0b6  lea ecx, [ebp - 0x30] 
0056c0b9  call dword ptr [0x5ea4e8] __vbaStrMove
0056c0bf  mov dword ptr [ebp - 0xe4], ebx 
0056c0c5  mov ebx, dword ptr [ebp - 0xa0] 
0056c0cb  mov ecx, dword ptr [ebp - 0xe4] 
0056c0d1  push eax 
0056c0d2  push ebx 
0056c0d3  call dword ptr [ecx + 0x74] 
0056c0d6  test eax, eax 
0056c0d8  jge 0x56c0e9 
0056c0da  push 0x74 
0056c0dc  push 0x40e0fc 
0056c0e1  push ebx 
0056c0e2  push eax 
0056c0e3  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c0e9  lea ecx, [ebp - 0x30] 
0056c0ec  call dword ptr [0x5ea510] __vbaFreeStr
0056c0f2  mov ebx, dword ptr [0x5ea514] 
0056c0f8  lea ecx, [ebp - 0x38] 
0056c0fb  call ebx 
0056c0fd  mov eax, dword ptr [0x5e0588] 
0056c102  test eax, eax 
0056c104  mov dword ptr [ebp - 0x78], 0 
0056c10b  mov dword ptr [ebp - 0x80], 2 
0056c112  jne 0x56c129 
0056c114  push 0x5e0588 
0056c119  push 0x4090f8 
0056c11e  call dword ptr [0x5ea460] __vbaNew2
0056c124  mov eax, dword ptr [0x5e0588] 
0056c129  mov ecx, dword ptr [ebp - 0x80] 
0056c12c  sub esp, 0x10 
0056c12f  mov edx, esp 
0056c131  mov dword ptr [edx], ecx 
0056c133  mov ecx, dword ptr [ebp - 0x7c] 
0056c136  mov dword ptr [edx + 4], ecx 
0056c139  mov ecx, dword ptr [ebp - 0x78] 
0056c13c  mov dword ptr [edx + 8], ecx 
0056c13f  mov ecx, dword ptr [ebp - 0x74] 
0056c142  mov dword ptr [edx + 0xc], ecx 
0056c145  sub esp, 0x10 
0056c148  mov edx, esp 
0056c14a  mov ecx, 2 
0056c14f  mov dword ptr [edx], ecx 
0056c151  mov ecx, dword ptr [ebp - 0x8c] 
0056c157  mov dword ptr [edx + 4], ecx 
0056c15a  mov ecx, 0x15 
0056c15f  mov dword ptr [edx + 8], ecx 
0056c162  mov ecx, dword ptr [ebp - 0x84] 
0056c168  push 2 
0056c16a  push 5 
0056c16c  mov dword ptr [edx + 0xc], ecx 
0056c16f  mov edx, dword ptr [eax] 
0056c171  push eax 
0056c172  call dword ptr [edx + 0x34c] 
0056c178  push eax 
0056c179  lea eax, [ebp - 0x38] 
0056c17c  push eax 
0056c17d  call edi 
0056c17f  push eax 
0056c180  call dword ptr [0x5ea2e4] __vbaLateIdCall
0056c186  add esp, 0x2c 
0056c189  lea ecx, [ebp - 0x38] 
0056c18c  call ebx 
0056c18e  mov ecx, dword ptr [esi] 
0056c190  push esi 
0056c191  call dword ptr [ecx + 0x31c] 
0056c197  push eax 
0056c198  lea edx, [ebp - 0x38] 
0056c19b  push edx 
0056c19c  call edi 
0056c19e  lea ecx, [ebp - 0x30] 
0056c1a1  mov ebx, eax 
0056c1a3  mov eax, dword ptr [ebx] 
0056c1a5  push ecx 
0056c1a6  push ebx 
0056c1a7  call dword ptr [eax + 0x70] 
0056c1aa  test eax, eax 
0056c1ac  jge 0x56c1bd 
0056c1ae  push 0x70 
0056c1b0  push 0x40e0fc 
0056c1b5  push ebx 
0056c1b6  push eax 
0056c1b7  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c1bd  mov edx, dword ptr [ebp - 0x30] 
0056c1c0  push edx 
0056c1c1  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056c1c7  call dword ptr [0x5ea384] __vbaFpR8
0056c1cd  fcomp qword ptr [0x401268] 
0056c1d3  fnstsw ax 
0056c1d5  test ah, 0x40 
0056c1d8  je 0x56c1e1 
0056c1da  mov ebx, 1 
0056c1df  jmp 0x56c1e3 
0056c1e1  xor ebx, ebx 
0056c1e3  lea ecx, [ebp - 0x30] 
0056c1e6  call dword ptr [0x5ea510] __vbaFreeStr
0056c1ec  lea ecx, [ebp - 0x38] 
0056c1ef  call dword ptr [0x5ea514] __vbaFreeObj
0056c1f5  neg ebx 
0056c1f7  test bx, bx 
0056c1fa  je 0x56c648 
0056c200  mov eax, dword ptr [esi] 
0056c202  push esi 
0056c203  call dword ptr [eax + 0x31c] 
0056c209  push eax 
0056c20a  lea ecx, [ebp - 0x38] 
0056c20d  push ecx 
0056c20e  call edi 
0056c210  mov ebx, dword ptr [eax] 
0056c212  push 0 
0056c214  mov dword ptr [ebp - 0xa0], eax 
0056c21a  call dword ptr [0x5ea2b8] __vbaStrI2
0056c220  mov edx, eax 
0056c222  lea ecx, [ebp - 0x30] 
0056c225  call dword ptr [0x5ea4e8] __vbaStrMove
0056c22b  mov dword ptr [ebp - 0xe8], ebx 
0056c231  mov ebx, dword ptr [ebp - 0xa0] 
0056c237  mov edx, dword ptr [ebp - 0xe8] 
0056c23d  push eax 
0056c23e  push ebx 
0056c23f  call dword ptr [edx + 0x74] 
0056c242  test eax, eax 
0056c244  jge 0x56c255 
0056c246  push 0x74 
0056c248  push 0x40e0fc 
0056c24d  push ebx 
0056c24e  push eax 
0056c24f  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c255  lea ecx, [ebp - 0x30] 
0056c258  call dword ptr [0x5ea510] __vbaFreeStr
0056c25e  lea ecx, [ebp - 0x38] 
0056c261  call dword ptr [0x5ea514] __vbaFreeObj
0056c267  mov eax, dword ptr [0x5e0588] 
0056c26c  test eax, eax 
0056c26e  jne 0x56c280 
0056c270  push 0x5e0588 
0056c275  push 0x4090f8 
0056c27a  call dword ptr [0x5ea460] __vbaNew2
0056c280  mov ebx, dword ptr [0x5e0588] 
0056c286  mov eax, dword ptr [ebx] 
0056c288  lea ecx, [ebp - 0x60] 
0056c28b  push ecx 
0056c28c  push ebx 
0056c28d  call dword ptr [eax + 0x6f8] 
0056c293  test eax, eax 
0056c295  jge 0x56c2a9 
0056c297  push 0x6f8 
0056c29c  push 0x40cc9c 
0056c2a1  push ebx 
0056c2a2  push eax 
0056c2a3  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c2a9  lea edx, [ebp - 0x60] 
0056c2ac  push edx 
0056c2ad  lea eax, [ebp - 0x80] 
0056c2b0  push eax 
0056c2b1  mov dword ptr [ebp - 0x78], 0xffffffff 
0056c2b8  mov dword ptr [ebp - 0x80], 0x800b 
0056c2bf  call dword ptr [0x5ea3c0] __vbaVarTstEq
0056c2c5  lea ecx, [ebp - 0x60] 
0056c2c8  mov bx, ax 
0056c2cb  call dword ptr [0x5ea2d8] __vbaFreeVar
0056c2d1  test bx, bx 
0056c2d4  je 0x56c3e7 
0056c2da  mov ecx, dword ptr [esi] 
0056c2dc  push esi 
0056c2dd  call dword ptr [ecx + 0x340] 
0056c2e3  push eax 
0056c2e4  lea edx, [ebp - 0x4c] 
0056c2e7  push edx 
0056c2e8  call edi 
0056c2ea  push 0x40c928 
0056c2ef  push 0 
0056c2f1  push 4 
0056c2f3  mov dword ptr [ebp - 0xb0], eax 
0056c2f9  mov eax, dword ptr [esi] 
0056c2fb  push esi 
0056c2fc  call dword ptr [eax + 0x3bc] 
0056c302  push eax 
0056c303  lea ecx, [ebp - 0x38] 
0056c306  push ecx 
0056c307  call edi 
0056c309  push eax 
0056c30a  lea edx, [ebp - 0x60] 
0056c30d  push edx 
0056c30e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056c314  add esp, 0x10 
0056c317  push eax 
0056c318  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056c31e  push eax 
0056c31f  lea eax, [ebp - 0x3c] 
0056c322  push eax 
0056c323  call edi 
0056c325  mov ebx, eax 
0056c327  lea edx, [ebp - 0x40] 
0056c32a  push edx 
0056c32b  lea eax, [ebp - 0x70] 
0056c32e  push eax 
0056c32f  mov dword ptr [ebp - 0x68], 8 
0056c336  mov dword ptr [ebp - 0x70], 2 
0056c33d  mov ecx, dword ptr [ebx] 
0056c33f  push ebx 
0056c340  call dword ptr [ecx + 0x24] 
0056c343  test eax, eax 
0056c345  jge 0x56c356 
0056c347  push 0x24 
0056c349  push 0x40c928 
0056c34e  push ebx 
0056c34f  push eax 
0056c350  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c356  mov eax, dword ptr [ebp - 0x40] 
0056c359  mov ecx, dword ptr [eax] 
0056c35b  lea edx, [ebp - 0x44] 
0056c35e  push edx 
0056c35f  push eax 
0056c360  mov ebx, eax 
0056c362  call dword ptr [ecx + 0x34] 
0056c365  test eax, eax 
0056c367  jge 0x56c378 
0056c369  push 0x34 
0056c36b  push 0x40c970 
0056c370  push ebx 
0056c371  push eax 
0056c372  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c378  mov eax, dword ptr [ebp - 0x44] 
0056c37b  mov ecx, dword ptr [ebp - 0xb0] 
0056c381  push eax 
0056c382  lea edx, [ebp - 0x48] 
0056c385  mov dword ptr [ebp - 0x44], 0 
0056c38c  mov ebx, dword ptr [ecx] 
0056c38e  push edx 
0056c38f  call edi 
0056c391  push eax 
0056c392  mov dword ptr [ebp - 0xec], ebx 
0056c398  mov ebx, dword ptr [ebp - 0xb0] 
0056c39e  mov eax, dword ptr [ebp - 0xec] 
0056c3a4  push ebx 
0056c3a5  call dword ptr [eax + 0x5c] 
0056c3a8  test eax, eax 
0056c3aa  jge 0x56c3bb 
0056c3ac  push 0x5c 
0056c3ae  push 0x40c980 
0056c3b3  push ebx 
0056c3b4  push eax 
0056c3b5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c3bb  lea ecx, [ebp - 0x4c] 
0056c3be  push ecx 
0056c3bf  lea edx, [ebp - 0x48] 
0056c3c2  push edx 
0056c3c3  lea eax, [ebp - 0x40] 
0056c3c6  push eax 
0056c3c7  lea ecx, [ebp - 0x3c] 
0056c3ca  push ecx 
0056c3cb  lea edx, [ebp - 0x38] 
0056c3ce  push edx 
0056c3cf  push 5 
0056c3d1  call dword ptr [0x5ea300] __vbaFreeObjList
0056c3d7  add esp, 0x18 
0056c3da  lea eax, [ebp - 0x70] 
0056c3dd  push eax 
0056c3de  lea ecx, [ebp - 0x60] 
0056c3e1  push ecx 
0056c3e2  jmp 0x56c4ef 
0056c3e7  mov edx, dword ptr [esi] 
0056c3e9  push esi 
0056c3ea  call dword ptr [edx + 0x340] 
0056c3f0  push eax 
0056c3f1  lea eax, [ebp - 0x4c] 
0056c3f4  push eax 
0056c3f5  call edi 
0056c3f7  mov ecx, dword ptr [esi] 
0056c3f9  push 0x40c928 
0056c3fe  push 0 
0056c400  push 4 
0056c402  push esi 
0056c403  mov dword ptr [ebp - 0xb0], eax 
0056c409  call dword ptr [ecx + 0x3bc] 
0056c40f  push eax 
0056c410  lea edx, [ebp - 0x38] 
0056c413  push edx 
0056c414  call edi 
0056c416  push eax 
0056c417  lea eax, [ebp - 0x60] 
0056c41a  push eax 
0056c41b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056c421  add esp, 0x10 
0056c424  push eax 
0056c425  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056c42b  push eax 
0056c42c  lea ecx, [ebp - 0x3c] 
0056c42f  push ecx 
0056c430  call edi 
0056c432  mov ebx, eax 
0056c434  lea eax, [ebp - 0x40] 
0056c437  push eax 
0056c438  lea ecx, [ebp - 0x70] 
0056c43b  push ecx 
0056c43c  mov dword ptr [ebp - 0x68], 1 
0056c443  mov dword ptr [ebp - 0x70], 2 
0056c44a  mov edx, dword ptr [ebx] 
0056c44c  push ebx 
0056c44d  call dword ptr [edx + 0x24] 
0056c450  test eax, eax 
0056c452  jge 0x56c463 
0056c454  push 0x24 
0056c456  push 0x40c928 
0056c45b  push ebx 
0056c45c  push eax 
0056c45d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c463  mov eax, dword ptr [ebp - 0x40] 
0056c466  mov edx, dword ptr [eax] 
0056c468  lea ecx, [ebp - 0x44] 
0056c46b  push ecx 
0056c46c  push eax 
0056c46d  mov ebx, eax 
0056c46f  call dword ptr [edx + 0x34] 
0056c472  test eax, eax 
0056c474  jge 0x56c485 
0056c476  push 0x34 
0056c478  push 0x40c970 
0056c47d  push ebx 
0056c47e  push eax 
0056c47f  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c485  mov eax, dword ptr [ebp - 0x44] 
0056c488  mov edx, dword ptr [ebp - 0xb0] 
0056c48e  push eax 
0056c48f  lea eax, [ebp - 0x48] 
0056c492  mov dword ptr [ebp - 0x44], 0 
0056c499  mov ebx, dword ptr [edx] 
0056c49b  push eax 
0056c49c  call edi 
0056c49e  mov dword ptr [ebp - 0xf0], ebx 
0056c4a4  mov ebx, dword ptr [ebp - 0xb0] 
0056c4aa  mov ecx, dword ptr [ebp - 0xf0] 
0056c4b0  push eax 
0056c4b1  push ebx 
0056c4b2  call dword ptr [ecx + 0x5c] 
0056c4b5  test eax, eax 
0056c4b7  jge 0x56c4c8 
0056c4b9  push 0x5c 
0056c4bb  push 0x40c980 
0056c4c0  push ebx 
0056c4c1  push eax 
0056c4c2  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c4c8  lea edx, [ebp - 0x4c] 
0056c4cb  push edx 
0056c4cc  lea eax, [ebp - 0x48] 
0056c4cf  push eax 
0056c4d0  lea ecx, [ebp - 0x40] 
0056c4d3  push ecx 
0056c4d4  lea edx, [ebp - 0x3c] 
0056c4d7  push edx 
0056c4d8  lea eax, [ebp - 0x38] 
0056c4db  push eax 
0056c4dc  push 5 
0056c4de  call dword ptr [0x5ea300] __vbaFreeObjList
0056c4e4  add esp, 0x18 
0056c4e7  lea ecx, [ebp - 0x70] 
0056c4ea  push ecx 
0056c4eb  lea edx, [ebp - 0x60] 
0056c4ee  push edx 
0056c4ef  push 2 
0056c4f1  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056c4f7  mov eax, dword ptr [esi] 
0056c4f9  add esp, 0xc 
0056c4fc  push esi 
0056c4fd  call dword ptr [eax + 0x358] 
0056c503  push eax 
0056c504  lea ecx, [ebp - 0x4c] 
0056c507  push ecx 
0056c508  call edi 
0056c50a  mov edx, dword ptr [esi] 
0056c50c  push 0x40c928 
0056c511  push 0 
0056c513  push 4 
0056c515  push esi 
0056c516  mov dword ptr [ebp - 0xb0], eax 
0056c51c  call dword ptr [edx + 0x3bc] 
0056c522  push eax 
0056c523  lea eax, [ebp - 0x38] 
0056c526  push eax 
0056c527  call edi 
0056c529  push eax 
0056c52a  lea ecx, [ebp - 0x60] 
0056c52d  push ecx 
0056c52e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056c534  add esp, 0x10 
0056c537  push eax 
0056c538  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056c53e  push eax 
0056c53f  lea edx, [ebp - 0x3c] 
0056c542  push edx 
0056c543  call edi 
0056c545  lea ecx, [ebp - 0x40] 
0056c548  push ecx 
0056c549  lea edx, [ebp - 0x70] 
0056c54c  mov ebx, eax 
0056c54e  push edx 
0056c54f  mov dword ptr [ebp - 0x68], 6 
0056c556  mov dword ptr [ebp - 0x70], 2 
0056c55d  mov eax, dword ptr [ebx] 
0056c55f  push ebx 
0056c560  call dword ptr [eax + 0x24] 
0056c563  test eax, eax 
0056c565  jge 0x56c576 
0056c567  push 0x24 
0056c569  push 0x40c928 
0056c56e  push ebx 
0056c56f  push eax 
0056c570  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c576  mov eax, dword ptr [ebp - 0x40] 
0056c579  mov ecx, dword ptr [eax] 
0056c57b  lea edx, [ebp - 0x44] 
0056c57e  push edx 
0056c57f  push eax 
0056c580  mov ebx, eax 
0056c582  call dword ptr [ecx + 0x34] 
0056c585  test eax, eax 
0056c587  jge 0x56c598 
0056c589  push 0x34 
0056c58b  push 0x40c970 
0056c590  push ebx 
0056c591  push eax 
0056c592  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c598  mov eax, dword ptr [ebp - 0x44] 
0056c59b  mov ecx, dword ptr [ebp - 0xb0] 
0056c5a1  push eax 
0056c5a2  lea edx, [ebp - 0x48] 
0056c5a5  mov dword ptr [ebp - 0x44], 0 
0056c5ac  mov ebx, dword ptr [ecx] 
0056c5ae  push edx 
0056c5af  call edi 
0056c5b1  push eax 
0056c5b2  mov dword ptr [ebp - 0xf4], ebx 
0056c5b8  mov ebx, dword ptr [ebp - 0xb0] 
0056c5be  mov eax, dword ptr [ebp - 0xf4] 
0056c5c4  push ebx 
0056c5c5  call dword ptr [eax + 0x5c] 
0056c5c8  test eax, eax 
0056c5ca  jge 0x56c5db 
0056c5cc  push 0x5c 
0056c5ce  push 0x40c980 
0056c5d3  push ebx 
0056c5d4  push eax 
0056c5d5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c5db  lea ecx, [ebp - 0x4c] 
0056c5de  push ecx 
0056c5df  lea edx, [ebp - 0x48] 
0056c5e2  push edx 
0056c5e3  lea eax, [ebp - 0x40] 
0056c5e6  push eax 
0056c5e7  lea ecx, [ebp - 0x3c] 
0056c5ea  push ecx 
0056c5eb  lea edx, [ebp - 0x38] 
0056c5ee  push edx 
0056c5ef  push 5 
0056c5f1  call dword ptr [0x5ea300] __vbaFreeObjList
0056c5f7  add esp, 0x18 
0056c5fa  lea eax, [ebp - 0x70] 
0056c5fd  push eax 
0056c5fe  lea ecx, [ebp - 0x60] 
0056c601  push ecx 
0056c602  push 2 
0056c604  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056c60a  mov edx, dword ptr [esi] 
0056c60c  add esp, 0xc 
0056c60f  push esi 
0056c610  call dword ptr [edx + 0x31c] 
0056c616  push eax 
0056c617  lea eax, [ebp - 0x38] 
0056c61a  push eax 
0056c61b  call edi 
0056c61d  mov esi, eax 
0056c61f  mov ecx, dword ptr [esi] 
0056c621  push 0 
0056c623  push esi 
0056c624  call dword ptr [ecx + 0x5c] 
0056c627  test eax, eax 
0056c629  jge 0x56c63a 
0056c62b  push 0x5c 
0056c62d  push 0x40e0fc 
0056c632  push esi 
0056c633  push eax 
0056c634  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c63a  lea ecx, [ebp - 0x38] 
0056c63d  call dword ptr [0x5ea514] __vbaFreeObj
0056c643  jmp 0x56c86f 
0056c648  mov edx, dword ptr [esi] 
0056c64a  push esi 
0056c64b  call dword ptr [edx + 0x31c] 
0056c651  push eax 
0056c652  lea eax, [ebp - 0x38] 
0056c655  push eax 
0056c656  call edi 
0056c658  lea edx, [ebp - 0x30] 
0056c65b  mov ebx, eax 
0056c65d  mov ecx, dword ptr [ebx] 
0056c65f  push edx 
0056c660  push ebx 
0056c661  call dword ptr [ecx + 0x70] 
0056c664  test eax, eax 
0056c666  jge 0x56c677 
0056c668  push 0x70 
0056c66a  push 0x40e0fc 
0056c66f  push ebx 
0056c670  push eax 
0056c671  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c677  mov eax, dword ptr [ebp - 0x30] 
0056c67a  push eax 
0056c67b  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056c681  fstp qword ptr [ebp - 0x9c] 
0056c687  mov ecx, dword ptr [esi] 
0056c689  push esi 
0056c68a  call dword ptr [ecx + 0x340] 
0056c690  push eax 
0056c691  lea edx, [ebp - 0x50] 
0056c694  push edx 
0056c695  call edi 
0056c697  push 0x40c928 
0056c69c  push 0 
0056c69e  push 4 
0056c6a0  mov dword ptr [ebp - 0xbc], eax 
0056c6a6  mov eax, dword ptr [esi] 
0056c6a8  push esi 
0056c6a9  call dword ptr [eax + 0x3bc] 
0056c6af  push eax 
0056c6b0  lea ecx, [ebp - 0x3c] 
0056c6b3  push ecx 
0056c6b4  call edi 
0056c6b6  push eax 
0056c6b7  lea edx, [ebp - 0x60] 
0056c6ba  push edx 
0056c6bb  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056c6c1  add esp, 0x10 
0056c6c4  push eax 
0056c6c5  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056c6cb  push eax 
0056c6cc  lea eax, [ebp - 0x40] 
0056c6cf  push eax 
0056c6d0  call edi 
0056c6d2  fld qword ptr [ebp - 0x9c] 
0056c6d8  mov dword ptr [ebp - 0xac], eax 
0056c6de  call dword ptr [0x5ea4cc] __vbaFpI4
0056c6e4  mov ebx, eax 
0056c6e6  cmp ebx, 7 
0056c6e9  jb 0x56c6f1 
0056c6eb  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
0056c6f1  mov eax, dword ptr [ebp - 0xac] 
0056c6f7  mov ecx, dword ptr [eax] 
0056c6f9  lea edx, [ebp - 0x44] 
0056c6fc  push edx 
0056c6fd  mov edx, dword ptr [ebp - 0x20] 
0056c700  shl ebx, 4 
0056c703  add ebx, edx 
0056c705  push ebx 
0056c706  push eax 
0056c707  call dword ptr [ecx + 0x24] 
0056c70a  test eax, eax 
0056c70c  jge 0x56c723 
0056c70e  mov ecx, dword ptr [ebp - 0xac] 
0056c714  push 0x24 
0056c716  push 0x40c928 
0056c71b  push ecx 
0056c71c  push eax 
0056c71d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c723  mov eax, dword ptr [ebp - 0x44] 
0056c726  mov edx, dword ptr [eax] 
0056c728  lea ecx, [ebp - 0x48] 
0056c72b  push ecx 
0056c72c  push eax 
0056c72d  mov ebx, eax 
0056c72f  call dword ptr [edx + 0x34] 
0056c732  test eax, eax 
0056c734  jge 0x56c745 
0056c736  push 0x34 
0056c738  push 0x40c970 
0056c73d  push ebx 
0056c73e  push eax 
0056c73f  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c745  mov eax, dword ptr [ebp - 0x48] 
0056c748  mov edx, dword ptr [ebp - 0xbc] 
0056c74e  push eax 
0056c74f  lea eax, [ebp - 0x4c] 
0056c752  mov dword ptr [ebp - 0x48], 0 
0056c759  mov ebx, dword ptr [edx] 
0056c75b  push eax 
0056c75c  call edi 
0056c75e  mov dword ptr [ebp - 0xf8], ebx 
0056c764  mov ebx, dword ptr [ebp - 0xbc] 
0056c76a  mov ecx, dword ptr [ebp - 0xf8] 
0056c770  push eax 
0056c771  push ebx 
0056c772  call dword ptr [ecx + 0x5c] 
0056c775  test eax, eax 
0056c777  jge 0x56c788 
0056c779  push 0x5c 
0056c77b  push 0x40c980 
0056c780  push ebx 
0056c781  push eax 
0056c782  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c788  lea ecx, [ebp - 0x30] 
0056c78b  call dword ptr [0x5ea510] __vbaFreeStr
0056c791  lea edx, [ebp - 0x50] 
0056c794  push edx 
0056c795  lea eax, [ebp - 0x4c] 
0056c798  push eax 
0056c799  lea ecx, [ebp - 0x44] 
0056c79c  push ecx 
0056c79d  lea edx, [ebp - 0x40] 
0056c7a0  push edx 
0056c7a1  lea eax, [ebp - 0x3c] 
0056c7a4  push eax 
0056c7a5  lea ecx, [ebp - 0x38] 
0056c7a8  push ecx 
0056c7a9  push 6 
0056c7ab  call dword ptr [0x5ea300] __vbaFreeObjList
0056c7b1  add esp, 0x1c 
0056c7b4  lea ecx, [ebp - 0x60] 
0056c7b7  call dword ptr [0x5ea2d8] __vbaFreeVar
0056c7bd  mov edx, dword ptr [esi] 
0056c7bf  push esi 
0056c7c0  call dword ptr [edx + 0x31c] 
0056c7c6  push eax 
0056c7c7  lea eax, [ebp - 0x3c] 
0056c7ca  push eax 
0056c7cb  call edi 
0056c7cd  mov ecx, dword ptr [esi] 
0056c7cf  push esi 
0056c7d0  mov ebx, eax 
0056c7d2  call dword ptr [ecx + 0x31c] 
0056c7d8  push eax 
0056c7d9  lea edx, [ebp - 0x38] 
0056c7dc  push edx 
0056c7dd  call edi 
0056c7df  lea ecx, [ebp - 0x30] 
0056c7e2  mov esi, eax 
0056c7e4  mov eax, dword ptr [esi] 
0056c7e6  push ecx 
0056c7e7  push esi 
0056c7e8  call dword ptr [eax + 0x70] 
0056c7eb  test eax, eax 
0056c7ed  jge 0x56c7fe 
0056c7ef  push 0x70 
0056c7f1  push 0x40e0fc 
0056c7f6  push esi 
0056c7f7  push eax 
0056c7f8  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c7fe  mov edx, dword ptr [ebp - 0x30] 
0056c801  mov esi, dword ptr [ebx] 
0056c803  push edx 
0056c804  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056c80a  fsub qword ptr [0x401258] 
0056c810  sub esp, 8 
0056c813  fnstsw ax 
0056c815  test al, 0xd 
0056c817  jne 0x56c904 
0056c81d  fstp qword ptr [esp] 
0056c820  call dword ptr [0x5ea3ec] __vbaStrR8
0056c826  mov edx, eax 
0056c828  lea ecx, [ebp - 0x34] 
0056c82b  call dword ptr [0x5ea4e8] __vbaStrMove
0056c831  push eax 
0056c832  push ebx 
0056c833  call dword ptr [esi + 0x74] 
0056c836  test eax, eax 
0056c838  jge 0x56c849 
0056c83a  push 0x74 
0056c83c  push 0x40e0fc 
0056c841  push ebx 
0056c842  push eax 
0056c843  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056c849  lea eax, [ebp - 0x34] 
0056c84c  push eax 
0056c84d  lea ecx, [ebp - 0x30] 
0056c850  push ecx 
0056c851  push 2 
0056c853  call dword ptr [0x5ea484] __vbaFreeStrList
0056c859  add esp, 0xc 
0056c85c  lea edx, [ebp - 0x3c] 
0056c85f  push edx 
0056c860  lea eax, [ebp - 0x38] 
0056c863  push eax 
0056c864  push 2 
0056c866  call dword ptr [0x5ea300] __vbaFreeObjList
0056c86c  add esp, 0xc 
0056c86f  mov dword ptr [ebp - 4], 0 
0056c876  wait  
0056c877  push 0x56c8e5 
0056c87c  jmp 0x56c8cc 
0056c87e  lea ecx, [ebp - 0x34] 
0056c881  push ecx 
0056c882  lea edx, [ebp - 0x30] 
0056c885  push edx 
0056c886  push 2 
0056c888  call dword ptr [0x5ea484] __vbaFreeStrList
0056c88e  add esp, 0xc 
0056c891  lea eax, [ebp - 0x50] 
0056c894  push eax 
0056c895  lea ecx, [ebp - 0x4c] 
0056c898  push ecx 
0056c899  lea edx, [ebp - 0x48] 
0056c89c  push edx 
0056c89d  lea eax, [ebp - 0x44] 
0056c8a0  push eax 
0056c8a1  lea ecx, [ebp - 0x40] 
0056c8a4  push ecx 
0056c8a5  lea edx, [ebp - 0x3c] 
0056c8a8  push edx 
0056c8a9  lea eax, [ebp - 0x38] 
0056c8ac  push eax 
0056c8ad  push 7 
0056c8af  call dword ptr [0x5ea300] __vbaFreeObjList
0056c8b5  add esp, 0x20 
0056c8b8  lea ecx, [ebp - 0x70] 
0056c8bb  push ecx 
0056c8bc  lea edx, [ebp - 0x60] 
0056c8bf  push edx 
0056c8c0  push 2 
0056c8c2  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056c8c8  add esp, 0xc 
0056c8cb  ret  
0056c8cc  lea ecx, [ebp - 0x94] 
0056c8d2  push ecx 
0056c8d3  lea eax, [ebp - 0x2c] 
0056c8d6  push 0 
0056c8d8  mov dword ptr [ebp - 0x94], eax 
0056c8de  call dword ptr [0x5ea330] __vbaAryDestruct
0056c8e4  ret  
0056c8e5  mov eax, dword ptr [ebp + 8] 
0056c8e8  mov edx, dword ptr [eax] 
0056c8ea  push eax 
0056c8eb  call dword ptr [edx + 8] 
0056c8ee  mov ecx, dword ptr [ebp - 0x14] 
0056c8f1  mov eax, dword ptr [ebp - 4] 
0056c8f4  pop edi 
0056c8f5  pop esi 
0056c8f6  mov dword ptr fs:[0], ecx 
0056c8fd  pop ebx 
0056c8fe  mov esp, ebp 
0056c900  pop ebp 
0056c901  ret 4 
0056c904  jmp 0x40237c 
0056c909  nop  
0056c90a  nop  
0056c90b  nop  
0056c90c  nop  
0056c90d  nop  
0056c90e  nop  
0056c90f  nop  
