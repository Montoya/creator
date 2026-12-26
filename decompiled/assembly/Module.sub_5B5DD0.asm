005b5dd0  push ebp 
005b5dd1  mov ebp, esp 
005b5dd3  sub esp, 8 
005b5dd6  push 0x402376 
005b5ddb  mov eax, dword ptr fs:[0] 
005b5de1  push eax 
005b5de2  mov dword ptr fs:[0], esp 
005b5de9  sub esp, 0x68 
005b5dec  push ebx 
005b5ded  push esi 
005b5dee  push edi 
005b5def  xor edi, edi 
005b5df1  mov dword ptr [ebp - 8], esp 
005b5df4  push 0x5e017c 
005b5df9  lea eax, [ebp - 0x38] 
005b5dfc  push eax 
005b5dfd  mov dword ptr [ebp - 4], 0x401eb0 
005b5e04  mov dword ptr [ebp - 0x14], edi 
005b5e07  mov dword ptr [ebp - 0x18], edi 
005b5e0a  mov dword ptr [ebp - 0x28], edi 
005b5e0d  mov dword ptr [ebp - 0x48], edi 
005b5e10  mov dword ptr [ebp - 0x58], edi 
005b5e13  mov dword ptr [ebp - 0x68], edi 
005b5e16  mov dword ptr [ebp - 0x6c], edi 
005b5e19  mov dword ptr [ebp - 0x30], 1 
005b5e20  mov dword ptr [ebp - 0x38], 0x8002 
005b5e27  call dword ptr [0x5ea3c0] __vbaVarTstEq
005b5e2d  test ax, ax 
005b5e30  je 0x5b5e5d 
005b5e32  mov edx, 0x4122dc 
005b5e37  lea ecx, [ebp - 0x14] 
005b5e3a  call dword ptr [0x5ea474] __vbaStrCopy
005b5e40  lea ecx, [ebp - 0x14] 
005b5e43  push ecx 
005b5e44  call 0x5b0550 
005b5e49  lea ecx, [ebp - 0x14] 
005b5e4c  call dword ptr [0x5ea510] __vbaFreeStr
005b5e52  wait  
005b5e53  push 0x5b64ee 
005b5e58  jmp 0x5b64ed 
005b5e5d  cmp dword ptr [0x5e0574], edi 
005b5e63  jne 0x5b5e79 
005b5e65  mov ebx, dword ptr [0x5ea460] 
005b5e6b  push 0x5e0574 
005b5e70  push 0x402f1c 
005b5e75  call ebx 
005b5e77  jmp 0x5b5e7f 
005b5e79  mov ebx, dword ptr [0x5ea460] 
005b5e7f  mov esi, dword ptr [0x5e0574] 
005b5e85  mov edx, 0x5e03d8 
005b5e8a  lea ecx, [ebp - 0x28] 
005b5e8d  call dword ptr [0x5ea4d0] __vbaVarCopy
005b5e93  mov edx, dword ptr [esi] 
005b5e95  lea eax, [ebp - 0x28] 
005b5e98  push eax 
005b5e99  push esi 
005b5e9a  call dword ptr [edx + 0x6fc] 
005b5ea0  cmp eax, edi 
005b5ea2  jge 0x5b5eb6 
005b5ea4  push 0x6fc 
005b5ea9  push 0x40cbb8 
005b5eae  push esi 
005b5eaf  push eax 
005b5eb0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b5eb6  lea ecx, [ebp - 0x28] 
005b5eb9  call dword ptr [0x5ea2d8] __vbaFreeVar
005b5ebf  lea ecx, [ebp - 0x6c] 
005b5ec2  push ecx 
005b5ec3  mov dword ptr [ebp - 0x6c], 0xffffffff 
005b5eca  call 0x5b20f0 
005b5ecf  mov eax, dword ptr [0x5e0588] 
005b5ed4  cmp eax, edi 
005b5ed6  jne 0x5b5ee9 
005b5ed8  push 0x5e0588 
005b5edd  push 0x4090f8 
005b5ee2  call ebx 
005b5ee4  mov eax, dword ptr [0x5e0588] 
005b5ee9  mov edx, dword ptr [eax] 
005b5eeb  push eax 
005b5eec  call dword ptr [edx + 0x2fc] 
005b5ef2  mov edi, dword ptr [0x5ea358] 
005b5ef8  push eax 
005b5ef9  lea eax, [ebp - 0x18] 
005b5efc  push eax 
005b5efd  call edi 
005b5eff  mov esi, eax 
005b5f01  mov ecx, dword ptr [esi] 
005b5f03  push -1 
005b5f05  push esi 
005b5f06  call dword ptr [ecx + 0x9c] 
005b5f0c  test eax, eax 
005b5f0e  jge 0x5b5f22 
005b5f10  push 0x9c 
005b5f15  push 0x40d8e0 
005b5f1a  push esi 
005b5f1b  push eax 
005b5f1c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b5f22  mov esi, dword ptr [0x5ea514] 
005b5f28  lea ecx, [ebp - 0x18] 
005b5f2b  call esi 
005b5f2d  mov eax, dword ptr [0x5e0588] 
005b5f32  test eax, eax 
005b5f34  mov dword ptr [ebp - 0x30], 0 
005b5f3b  mov dword ptr [ebp - 0x38], 0xb 
005b5f42  jne 0x5b5f55 
005b5f44  push 0x5e0588 
005b5f49  push 0x4090f8 
005b5f4e  call ebx 
005b5f50  mov eax, dword ptr [0x5e0588] 
005b5f55  mov ecx, dword ptr [ebp - 0x38] 
005b5f58  sub esp, 0x10 
005b5f5b  mov edx, esp 
005b5f5d  mov dword ptr [edx], ecx 
005b5f5f  mov ecx, dword ptr [ebp - 0x34] 
005b5f62  mov dword ptr [edx + 4], ecx 
005b5f65  mov ecx, dword ptr [ebp - 0x30] 
005b5f68  mov dword ptr [edx + 8], ecx 
005b5f6b  mov ecx, dword ptr [ebp - 0x2c] 
005b5f6e  push 0x80010007 
005b5f73  mov dword ptr [edx + 0xc], ecx 
005b5f76  mov edx, dword ptr [eax] 
005b5f78  push eax 
005b5f79  call dword ptr [edx + 0x34c] 
005b5f7f  push eax 
005b5f80  lea eax, [ebp - 0x18] 
005b5f83  push eax 
005b5f84  call edi 
005b5f86  push eax 
005b5f87  call dword ptr [0x5ea4fc] __vbaLateIdSt
005b5f8d  lea ecx, [ebp - 0x18] 
005b5f90  call esi 
005b5f92  cmp word ptr [0x5e0088], 0x400 
005b5f9b  jne 0x5b607b 
005b5fa1  mov eax, dword ptr [0x5e0588] 
005b5fa6  test eax, eax 
005b5fa8  mov ebx, 2 
005b5fad  mov dword ptr [ebp - 0x30], 0x41900000 
005b5fb4  mov dword ptr [ebp - 0x38], 4 
005b5fbb  mov esi, 0x2f 
005b5fc0  mov dword ptr [ebp - 0x68], ebx 
005b5fc3  jne 0x5b5fda 
005b5fc5  push 0x5e0588 
005b5fca  push 0x4090f8 
005b5fcf  call dword ptr [0x5ea460] __vbaNew2
005b5fd5  mov eax, dword ptr [0x5e0588] 
005b5fda  mov edx, dword ptr [ebp - 0x38] 
005b5fdd  sub esp, 0x10 
005b5fe0  mov ecx, esp 
005b5fe2  mov dword ptr [ecx], edx 
005b5fe4  mov edx, dword ptr [ebp - 0x34] 
005b5fe7  mov dword ptr [ecx + 4], edx 
005b5fea  mov edx, dword ptr [ebp - 0x30] 
005b5fed  mov dword ptr [ecx + 8], edx 
005b5ff0  mov edx, dword ptr [ebp - 0x2c] 
005b5ff3  mov dword ptr [ecx + 0xc], edx 
005b5ff6  mov edx, dword ptr [ebp - 0x44] 
005b5ff9  sub esp, 0x10 
005b5ffc  mov ecx, esp 
005b5ffe  mov dword ptr [ecx], ebx 
005b6000  mov dword ptr [ecx + 4], edx 
005b6003  mov edx, dword ptr [ebp - 0x3c] 
005b6006  mov dword ptr [ecx + 8], esi 
005b6009  mov dword ptr [ecx + 0xc], edx 
005b600c  sub esp, 0x10 
005b600f  mov edx, esp 
005b6011  mov ecx, 2 
005b6016  mov dword ptr [edx], ecx 
005b6018  mov ecx, dword ptr [ebp - 0x54] 
005b601b  mov dword ptr [edx + 4], ecx 
005b601e  mov ecx, 0x255 
005b6023  mov dword ptr [edx + 8], ecx 
005b6026  mov ecx, dword ptr [ebp - 0x4c] 
005b6029  mov dword ptr [edx + 0xc], ecx 
005b602c  mov ecx, dword ptr [ebp - 0x68] 
005b602f  sub esp, 0x10 
005b6032  mov edx, esp 
005b6034  mov dword ptr [edx], ecx 
005b6036  mov ecx, dword ptr [ebp - 0x64] 
005b6039  mov dword ptr [edx + 4], ecx 
005b603c  mov ecx, 0x145 
005b6041  mov dword ptr [edx + 8], ecx 
005b6044  mov ecx, dword ptr [ebp - 0x5c] 
005b6047  push 4 
005b6049  push 0x80011002 
005b604e  mov dword ptr [edx + 0xc], ecx 
005b6051  mov edx, dword ptr [eax] 
005b6053  push eax 
005b6054  call dword ptr [edx + 0x34c] 
005b605a  push eax 
005b605b  lea eax, [ebp - 0x18] 
005b605e  push eax 
005b605f  call edi 
005b6061  push eax 
005b6062  call dword ptr [0x5ea2e4] __vbaLateIdCall
005b6068  mov ebx, dword ptr [0x5ea514] 
005b606e  add esp, 0x4c 
005b6071  lea ecx, [ebp - 0x18] 
005b6074  call ebx 
005b6076  jmp 0x5b6154 
005b607b  mov eax, dword ptr [0x5e0588] 
005b6080  test eax, eax 
005b6082  mov ebx, 2 
005b6087  mov dword ptr [ebp - 0x30], 0x41700000 
005b608e  mov dword ptr [ebp - 0x38], 4 
005b6095  mov esi, 0x24 
005b609a  mov dword ptr [ebp - 0x68], ebx 
005b609d  jne 0x5b60b4 
005b609f  push 0x5e0588 
005b60a4  push 0x4090f8 
005b60a9  call dword ptr [0x5ea460] __vbaNew2
005b60af  mov eax, dword ptr [0x5e0588] 
005b60b4  mov edx, dword ptr [ebp - 0x38] 
005b60b7  sub esp, 0x10 
005b60ba  mov ecx, esp 
005b60bc  mov dword ptr [ecx], edx 
005b60be  mov edx, dword ptr [ebp - 0x34] 
005b60c1  mov dword ptr [ecx + 4], edx 
005b60c4  mov edx, dword ptr [ebp - 0x30] 
005b60c7  mov dword ptr [ecx + 8], edx 
005b60ca  mov edx, dword ptr [ebp - 0x2c] 
005b60cd  mov dword ptr [ecx + 0xc], edx 
005b60d0  mov edx, dword ptr [ebp - 0x44] 
005b60d3  sub esp, 0x10 
005b60d6  mov ecx, esp 
005b60d8  mov dword ptr [ecx], ebx 
005b60da  mov dword ptr [ecx + 4], edx 
005b60dd  mov edx, dword ptr [ebp - 0x3c] 
005b60e0  mov dword ptr [ecx + 8], esi 
005b60e3  mov dword ptr [ecx + 0xc], edx 
005b60e6  sub esp, 0x10 
005b60e9  mov edx, esp 
005b60eb  mov ecx, 2 
005b60f0  mov dword ptr [edx], ecx 
005b60f2  mov ecx, dword ptr [ebp - 0x54] 
005b60f5  mov dword ptr [edx + 4], ecx 
005b60f8  mov ecx, 0x1d1 
005b60fd  mov dword ptr [edx + 8], ecx 
005b6100  mov ecx, dword ptr [ebp - 0x4c] 
005b6103  mov dword ptr [edx + 0xc], ecx 
005b6106  mov ecx, dword ptr [ebp - 0x68] 
005b6109  sub esp, 0x10 
005b610c  mov edx, esp 
005b610e  mov dword ptr [edx], ecx 
005b6110  mov ecx, dword ptr [ebp - 0x64] 
005b6113  mov dword ptr [edx + 4], ecx 
005b6116  mov ecx, 0xfc 
005b611b  mov dword ptr [edx + 8], ecx 
005b611e  mov ecx, dword ptr [ebp - 0x5c] 
005b6121  push 4 
005b6123  push 0x80011002 
005b6128  mov dword ptr [edx + 0xc], ecx 
005b612b  mov edx, dword ptr [eax] 
005b612d  push eax 
005b612e  call dword ptr [edx + 0x34c] 
005b6134  push eax 
005b6135  lea eax, [ebp - 0x18] 
005b6138  push eax 
005b6139  call edi 
005b613b  push eax 
005b613c  call dword ptr [0x5ea2e4] __vbaLateIdCall
005b6142  add esp, 0x4c 
005b6145  lea ecx, [ebp - 0x18] 
005b6148  call dword ptr [0x5ea514] __vbaFreeObj
005b614e  mov ebx, dword ptr [0x5ea514] 
005b6154  mov eax, dword ptr [0x5e0588] 
005b6159  test eax, eax 
005b615b  jne 0x5b6172 
005b615d  push 0x5e0588 
005b6162  push 0x4090f8 
005b6167  call dword ptr [0x5ea460] __vbaNew2
005b616d  mov eax, dword ptr [0x5e0588] 
005b6172  mov ecx, dword ptr [eax] 
005b6174  push eax 
005b6175  call dword ptr [ecx + 0x31c] 
005b617b  push eax 
005b617c  lea edx, [ebp - 0x18] 
005b617f  push edx 
005b6180  call edi 
005b6182  mov esi, eax 
005b6184  mov eax, dword ptr [esi] 
005b6186  push -1 
005b6188  push esi 
005b6189  call dword ptr [eax + 0x9c] 
005b618f  test eax, eax 
005b6191  jge 0x5b61a5 
005b6193  push 0x9c 
005b6198  push 0x40d8e0 
005b619d  push esi 
005b619e  push eax 
005b619f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b61a5  lea ecx, [ebp - 0x18] 
005b61a8  call ebx 
005b61aa  mov eax, dword ptr [0x5e0588] 
005b61af  test eax, eax 
005b61b1  mov dword ptr [ebp - 0x30], 0xffffffff 
005b61b8  mov dword ptr [ebp - 0x38], 0xb 
005b61bf  jne 0x5b61d6 
005b61c1  push 0x5e0588 
005b61c6  push 0x4090f8 
005b61cb  call dword ptr [0x5ea460] __vbaNew2
005b61d1  mov eax, dword ptr [0x5e0588] 
005b61d6  mov edx, dword ptr [ebp - 0x38] 
005b61d9  sub esp, 0x10 
005b61dc  mov ecx, esp 
005b61de  mov dword ptr [ecx], edx 
005b61e0  mov edx, dword ptr [ebp - 0x34] 
005b61e3  mov dword ptr [ecx + 4], edx 
005b61e6  mov edx, dword ptr [ebp - 0x30] 
005b61e9  mov dword ptr [ecx + 8], edx 
005b61ec  mov edx, dword ptr [ebp - 0x2c] 
005b61ef  push 0x80010007 
005b61f4  mov dword ptr [ecx + 0xc], edx 
005b61f7  mov ecx, dword ptr [eax] 
005b61f9  push eax 
005b61fa  call dword ptr [ecx + 0x350] 
005b6200  push eax 
005b6201  lea edx, [ebp - 0x18] 
005b6204  push edx 
005b6205  call edi 
005b6207  mov esi, dword ptr [0x5ea4fc] 
005b620d  push eax 
005b620e  call esi 
005b6210  lea ecx, [ebp - 0x18] 
005b6213  call ebx 
005b6215  mov eax, dword ptr [0x5e0588] 
005b621a  test eax, eax 
005b621c  mov dword ptr [ebp - 0x30], 0xffffffff 
005b6223  mov dword ptr [ebp - 0x38], 0xb 
005b622a  jne 0x5b6241 
005b622c  push 0x5e0588 
005b6231  push 0x4090f8 
005b6236  call dword ptr [0x5ea460] __vbaNew2
005b623c  mov eax, dword ptr [0x5e0588] 
005b6241  mov edx, dword ptr [ebp - 0x38] 
005b6244  sub esp, 0x10 
005b6247  mov ecx, esp 
005b6249  mov dword ptr [ecx], edx 
005b624b  mov edx, dword ptr [ebp - 0x34] 
005b624e  mov dword ptr [ecx + 4], edx 
005b6251  mov edx, dword ptr [ebp - 0x30] 
005b6254  mov dword ptr [ecx + 8], edx 
005b6257  mov edx, dword ptr [ebp - 0x2c] 
005b625a  push 0x80010007 
005b625f  mov dword ptr [ecx + 0xc], edx 
005b6262  mov ecx, dword ptr [eax] 
005b6264  push eax 
005b6265  call dword ptr [ecx + 0x354] 
005b626b  push eax 
005b626c  lea edx, [ebp - 0x18] 
005b626f  push edx 
005b6270  call edi 
005b6272  push eax 
005b6273  call esi 
005b6275  lea ecx, [ebp - 0x18] 
005b6278  call ebx 
005b627a  mov eax, dword ptr [0x5e0588] 
005b627f  test eax, eax 
005b6281  jne 0x5b6298 
005b6283  push 0x5e0588 
005b6288  push 0x4090f8 
005b628d  call dword ptr [0x5ea460] __vbaNew2
005b6293  mov eax, dword ptr [0x5e0588] 
005b6298  mov ecx, dword ptr [eax] 
005b629a  push eax 
005b629b  call dword ptr [ecx + 0x31c] 
005b62a1  push eax 
005b62a2  lea edx, [ebp - 0x18] 
005b62a5  push edx 
005b62a6  call edi 
005b62a8  mov esi, eax 
005b62aa  mov eax, dword ptr [esi] 
005b62ac  push -1 
005b62ae  push esi 
005b62af  call dword ptr [eax + 0x94] 
005b62b5  test eax, eax 
005b62b7  jge 0x5b62cb 
005b62b9  push 0x94 
005b62be  push 0x40d8e0 
005b62c3  push esi 
005b62c4  push eax 
005b62c5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b62cb  lea ecx, [ebp - 0x18] 
005b62ce  call ebx 
005b62d0  mov eax, dword ptr [0x5e0588] 
005b62d5  test eax, eax 
005b62d7  jne 0x5b62ee 
005b62d9  push 0x5e0588 
005b62de  push 0x4090f8 
005b62e3  call dword ptr [0x5ea460] __vbaNew2
005b62e9  mov eax, dword ptr [0x5e0588] 
005b62ee  mov ecx, dword ptr [eax] 
005b62f0  push eax 
005b62f1  call dword ptr [ecx + 0x320] 
005b62f7  push eax 
005b62f8  lea edx, [ebp - 0x18] 
005b62fb  push edx 
005b62fc  call edi 
005b62fe  mov esi, eax 
005b6300  mov eax, dword ptr [esi] 
005b6302  push -1 
005b6304  push esi 
005b6305  call dword ptr [eax + 0x94] 
005b630b  test eax, eax 
005b630d  jge 0x5b6321 
005b630f  push 0x94 
005b6314  push 0x40d8e0 
005b6319  push esi 
005b631a  push eax 
005b631b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b6321  lea ecx, [ebp - 0x18] 
005b6324  call ebx 
005b6326  mov eax, dword ptr [0x5e0588] 
005b632b  test eax, eax 
005b632d  jne 0x5b6344 
005b632f  push 0x5e0588 
005b6334  push 0x4090f8 
005b6339  call dword ptr [0x5ea460] __vbaNew2
005b633f  mov eax, dword ptr [0x5e0588] 
005b6344  mov ecx, dword ptr [eax] 
005b6346  push eax 
005b6347  call dword ptr [ecx + 0x320] 
005b634d  push eax 
005b634e  lea edx, [ebp - 0x18] 
005b6351  push edx 
005b6352  call edi 
005b6354  mov esi, eax 
005b6356  mov eax, dword ptr [esi] 
005b6358  push -1 
005b635a  push esi 
005b635b  call dword ptr [eax + 0x9c] 
005b6361  test eax, eax 
005b6363  jge 0x5b6377 
005b6365  push 0x9c 
005b636a  push 0x40d8e0 
005b636f  push esi 
005b6370  push eax 
005b6371  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b6377  lea ecx, [ebp - 0x18] 
005b637a  call ebx 
005b637c  mov eax, dword ptr [0x5e0588] 
005b6381  test eax, eax 
005b6383  mov dword ptr [ebp - 0x30], 0xffffffff 
005b638a  mov dword ptr [ebp - 0x38], 0xb 
005b6391  jne 0x5b63a8 
005b6393  push 0x5e0588 
005b6398  push 0x4090f8 
005b639d  call dword ptr [0x5ea460] __vbaNew2
005b63a3  mov eax, dword ptr [0x5e0588] 
005b63a8  mov edx, dword ptr [ebp - 0x38] 
005b63ab  sub esp, 0x10 
005b63ae  mov ecx, esp 
005b63b0  mov dword ptr [ecx], edx 
005b63b2  mov edx, dword ptr [ebp - 0x34] 
005b63b5  mov dword ptr [ecx + 4], edx 
005b63b8  mov edx, dword ptr [ebp - 0x30] 
005b63bb  mov dword ptr [ecx + 8], edx 
005b63be  mov edx, dword ptr [ebp - 0x2c] 
005b63c1  push 0x80010007 
005b63c6  mov dword ptr [ecx + 0xc], edx 
005b63c9  mov ecx, dword ptr [eax] 
005b63cb  push eax 
005b63cc  call dword ptr [ecx + 0x34c] 
005b63d2  push eax 
005b63d3  lea edx, [ebp - 0x18] 
005b63d6  push edx 
005b63d7  call edi 
005b63d9  push eax 
005b63da  call dword ptr [0x5ea4fc] __vbaLateIdSt
005b63e0  lea ecx, [ebp - 0x18] 
005b63e3  call ebx 
005b63e5  mov eax, dword ptr [0x5e0588] 
005b63ea  test eax, eax 
005b63ec  jne 0x5b6403 
005b63ee  push 0x5e0588 
005b63f3  push 0x4090f8 
005b63f8  call dword ptr [0x5ea460] __vbaNew2
005b63fe  mov eax, dword ptr [0x5e0588] 
005b6403  mov ecx, dword ptr [eax] 
005b6405  push eax 
005b6406  call dword ptr [ecx + 0x2fc] 
005b640c  push eax 
005b640d  lea edx, [ebp - 0x18] 
005b6410  push edx 
005b6411  call edi 
005b6413  mov esi, eax 
005b6415  mov eax, dword ptr [esi] 
005b6417  push 0 
005b6419  push esi 
005b641a  call dword ptr [eax + 0x9c] 
005b6420  test eax, eax 
005b6422  jge 0x5b6436 
005b6424  push 0x9c 
005b6429  push 0x40d8e0 
005b642e  push esi 
005b642f  push eax 
005b6430  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b6436  lea ecx, [ebp - 0x18] 
005b6439  call ebx 
005b643b  mov eax, dword ptr [0x5e0588] 
005b6440  test eax, eax 
005b6442  jne 0x5b6454 
005b6444  push 0x5e0588 
005b6449  push 0x4090f8 
005b644e  call dword ptr [0x5ea460] __vbaNew2
005b6454  mov esi, dword ptr [0x5e0588] 
005b645a  mov ecx, dword ptr [esi] 
005b645c  push esi 
005b645d  call dword ptr [ecx + 0x2a0] 
005b6463  test eax, eax 
005b6465  jge 0x5b6479 
005b6467  push 0x2a0 
005b646c  push 0x40cc6c 
005b6471  push esi 
005b6472  push eax 
005b6473  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b6479  mov eax, dword ptr [0x5e0588] 
005b647e  test eax, eax 
005b6480  jne 0x5b6497 
005b6482  push 0x5e0588 
005b6487  push 0x4090f8 
005b648c  call dword ptr [0x5ea460] __vbaNew2
005b6492  mov eax, dword ptr [0x5e0588] 
005b6497  mov edx, dword ptr [eax] 
005b6499  push eax 
005b649a  call dword ptr [edx + 0x30c] 
005b64a0  push eax 
005b64a1  lea eax, [ebp - 0x18] 
005b64a4  push eax 
005b64a5  call edi 
005b64a7  mov esi, eax 
005b64a9  mov ecx, dword ptr [esi] 
005b64ab  push -1 
005b64ad  push esi 
005b64ae  call dword ptr [ecx + 0x5c] 
005b64b1  test eax, eax 
005b64b3  jge 0x5b64c4 
005b64b5  push 0x5c 
005b64b7  push 0x40e0fc 
005b64bc  push esi 
005b64bd  push eax 
005b64be  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b64c4  lea ecx, [ebp - 0x18] 
005b64c7  call ebx 
005b64c9  wait  
005b64ca  push 0x5b64ee 
005b64cf  jmp 0x5b64ed 
005b64d1  lea ecx, [ebp - 0x14] 
005b64d4  call dword ptr [0x5ea510] __vbaFreeStr
005b64da  lea ecx, [ebp - 0x18] 
005b64dd  call dword ptr [0x5ea514] __vbaFreeObj
005b64e3  lea ecx, [ebp - 0x28] 
005b64e6  call dword ptr [0x5ea2d8] __vbaFreeVar
005b64ec  ret  
005b64ed  ret  
005b64ee  mov ecx, dword ptr [ebp - 0x10] 
005b64f1  pop edi 
005b64f2  pop esi 
005b64f3  mov dword ptr fs:[0], ecx 
005b64fa  pop ebx 
005b64fb  mov esp, ebp 
005b64fd  pop ebp 
005b64fe  ret  
005b64ff  nop  
