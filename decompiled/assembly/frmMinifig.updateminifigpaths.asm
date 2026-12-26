0058e830  push ebp 
0058e831  mov ebp, esp 
0058e833  sub esp, 0xc 
0058e836  push 0x402376 
0058e83b  mov eax, dword ptr fs:[0] 
0058e841  push eax 
0058e842  mov dword ptr fs:[0], esp 
0058e849  sub esp, 0xc0 
0058e84f  push ebx 
0058e850  push esi 
0058e851  push edi 
0058e852  mov edi, dword ptr [ebp + 8] 
0058e855  mov eax, dword ptr [edi] 
0058e857  mov dword ptr [ebp - 0xc], esp 
0058e85a  xor ebx, ebx 
0058e85c  mov dword ptr [ebp - 8], 0x4018c0 
0058e863  push edi 
0058e864  mov dword ptr [ebp - 4], ebx 
0058e867  call dword ptr [eax + 4] 
0058e86a  cmp dword ptr [0x5e0588], ebx 
0058e870  mov dword ptr [ebp - 0x18], ebx 
0058e873  mov dword ptr [ebp - 0x1c], ebx 
0058e876  mov dword ptr [ebp - 0x20], ebx 
0058e879  mov dword ptr [ebp - 0x24], ebx 
0058e87c  mov dword ptr [ebp - 0x28], ebx 
0058e87f  mov dword ptr [ebp - 0x2c], ebx 
0058e882  mov dword ptr [ebp - 0x30], ebx 
0058e885  mov dword ptr [ebp - 0x40], ebx 
0058e888  mov dword ptr [ebp - 0x50], ebx 
0058e88b  mov dword ptr [ebp - 0x60], ebx 
0058e88e  jne 0x58e8a0 
0058e890  push 0x5e0588 
0058e895  push 0x4090f8 
0058e89a  call dword ptr [0x5ea460] __vbaNew2
0058e8a0  mov esi, dword ptr [0x5e0588] 
0058e8a6  mov ecx, dword ptr [esi] 
0058e8a8  lea edx, [ebp - 0x40] 
0058e8ab  push edx 
0058e8ac  push esi 
0058e8ad  call dword ptr [ecx + 0x754] 
0058e8b3  cmp eax, ebx 
0058e8b5  jge 0x58e8c9 
0058e8b7  push 0x754 
0058e8bc  push 0x40cc9c 
0058e8c1  push esi 
0058e8c2  push eax 
0058e8c3  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058e8c9  lea eax, [ebp - 0x40] 
0058e8cc  push eax 
0058e8cd  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058e8d3  mov dword ptr [ebp - 0x48], eax 
0058e8d6  mov eax, dword ptr [0x5e0588] 
0058e8db  test eax, eax 
0058e8dd  mov ebx, 8 
0058e8e2  mov dword ptr [ebp - 0x50], ebx 
0058e8e5  mov esi, 0x41010c 
0058e8ea  jne 0x58e901 
0058e8ec  push 0x5e0588 
0058e8f1  push 0x4090f8 
0058e8f6  call dword ptr [0x5ea460] __vbaNew2
0058e8fc  mov eax, dword ptr [0x5e0588] 
0058e901  mov edx, dword ptr [ebp - 0x50] 
0058e904  sub esp, 0x10 
0058e907  mov ecx, esp 
0058e909  mov dword ptr [ecx], edx 
0058e90b  mov edx, dword ptr [ebp - 0x4c] 
0058e90e  mov dword ptr [ecx + 4], edx 
0058e911  mov edx, dword ptr [ebp - 0x48] 
0058e914  mov dword ptr [ecx + 8], edx 
0058e917  mov edx, dword ptr [ebp - 0x44] 
0058e91a  mov dword ptr [ecx + 0xc], edx 
0058e91d  mov edx, dword ptr [ebp - 0x6c] 
0058e920  sub esp, 0x10 
0058e923  mov ecx, esp 
0058e925  mov dword ptr [ecx], ebx 
0058e927  mov dword ptr [ecx + 4], edx 
0058e92a  mov edx, dword ptr [ebp - 0x64] 
0058e92d  push 2 
0058e92f  mov dword ptr [ecx + 8], esi 
0058e932  push 0x22 
0058e934  mov dword ptr [ecx + 0xc], edx 
0058e937  mov ecx, dword ptr [eax] 
0058e939  push eax 
0058e93a  call dword ptr [ecx + 0x34c] 
0058e940  mov esi, dword ptr [0x5ea358] 
0058e946  push eax 
0058e947  lea edx, [ebp - 0x18] 
0058e94a  push edx 
0058e94b  call esi 
0058e94d  push eax 
0058e94e  lea eax, [ebp - 0x60] 
0058e951  push eax 
0058e952  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058e958  add esp, 0x30 
0058e95b  push eax 
0058e95c  call dword ptr [0x5ea37c] __vbaBoolVar
0058e962  xor ebx, ebx 
0058e964  mov bx, ax 
0058e967  inc bx 
0058e969  neg bx 
0058e96c  lea ecx, [ebp - 0x18] 
0058e96f  sbb ebx, ebx 
0058e971  inc ebx 
0058e972  neg ebx 
0058e974  call dword ptr [0x5ea514] __vbaFreeObj
0058e97a  lea ecx, [ebp - 0x60] 
0058e97d  push ecx 
0058e97e  lea edx, [ebp - 0x50] 
0058e981  push edx 
0058e982  lea eax, [ebp - 0x40] 
0058e985  push eax 
0058e986  push 3 
0058e988  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058e98e  add esp, 0x10 
0058e991  test bx, bx 
0058e994  je 0x58ec8b 
0058e99a  mov ecx, dword ptr [edi] 
0058e99c  push edi 
0058e99d  call dword ptr [ecx + 0x318] 
0058e9a3  push eax 
0058e9a4  lea edx, [ebp - 0x28] 
0058e9a7  push edx 
0058e9a8  call esi 
0058e9aa  lea ecx, [ebp - 0x2c] 
0058e9ad  push ecx 
0058e9ae  mov ebx, eax 
0058e9b0  mov eax, dword ptr [ebx] 
0058e9b2  push 5 
0058e9b4  push ebx 
0058e9b5  call dword ptr [eax + 0x40] 
0058e9b8  test eax, eax 
0058e9ba  jge 0x58e9cb 
0058e9bc  push 0x40 
0058e9be  push 0x40dadc 
0058e9c3  push ebx 
0058e9c4  push eax 
0058e9c5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058e9cb  mov edx, dword ptr [ebp - 0x2c] 
0058e9ce  mov eax, dword ptr [edi] 
0058e9d0  push 0x40c928 
0058e9d5  push 0 
0058e9d7  push 4 
0058e9d9  push edi 
0058e9da  mov dword ptr [ebp - 0x8c], edx 
0058e9e0  call dword ptr [eax + 0x344] 
0058e9e6  push eax 
0058e9e7  lea ecx, [ebp - 0x18] 
0058e9ea  push ecx 
0058e9eb  call esi 
0058e9ed  push eax 
0058e9ee  lea edx, [ebp - 0x40] 
0058e9f1  push edx 
0058e9f2  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058e9f8  add esp, 0x10 
0058e9fb  push eax 
0058e9fc  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058ea02  push eax 
0058ea03  lea eax, [ebp - 0x1c] 
0058ea06  push eax 
0058ea07  call esi 
0058ea09  mov ebx, eax 
0058ea0b  lea edx, [ebp - 0x20] 
0058ea0e  push edx 
0058ea0f  lea eax, [ebp - 0x50] 
0058ea12  push eax 
0058ea13  mov dword ptr [ebp - 0x48], 1 
0058ea1a  mov dword ptr [ebp - 0x50], 2 
0058ea21  mov ecx, dword ptr [ebx] 
0058ea23  push ebx 
0058ea24  call dword ptr [ecx + 0x24] 
0058ea27  test eax, eax 
0058ea29  jge 0x58ea3a 
0058ea2b  push 0x24 
0058ea2d  push 0x40c928 
0058ea32  push ebx 
0058ea33  push eax 
0058ea34  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058ea3a  mov eax, dword ptr [ebp - 0x20] 
0058ea3d  mov ecx, dword ptr [eax] 
0058ea3f  lea edx, [ebp - 0x24] 
0058ea42  push edx 
0058ea43  push eax 
0058ea44  mov ebx, eax 
0058ea46  call dword ptr [ecx + 0x34] 
0058ea49  test eax, eax 
0058ea4b  jge 0x58ea5c 
0058ea4d  push 0x34 
0058ea4f  push 0x40c970 
0058ea54  push ebx 
0058ea55  push eax 
0058ea56  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058ea5c  mov eax, dword ptr [ebp - 0x24] 
0058ea5f  mov ecx, dword ptr [ebp - 0x8c] 
0058ea65  push eax 
0058ea66  lea edx, [ebp - 0x30] 
0058ea69  mov dword ptr [ebp - 0x24], 0 
0058ea70  mov ebx, dword ptr [ecx] 
0058ea72  push edx 
0058ea73  call esi 
0058ea75  push eax 
0058ea76  mov dword ptr [ebp - 0xc0], ebx 
0058ea7c  mov ebx, dword ptr [ebp - 0x8c] 
0058ea82  mov eax, dword ptr [ebp - 0xc0] 
0058ea88  push ebx 
0058ea89  call dword ptr [eax + 0x5c] 
0058ea8c  test eax, eax 
0058ea8e  jge 0x58ea9f 
0058ea90  push 0x5c 
0058ea92  push 0x40c980 
0058ea97  push ebx 
0058ea98  push eax 
0058ea99  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058ea9f  lea ecx, [ebp - 0x2c] 
0058eaa2  push ecx 
0058eaa3  lea edx, [ebp - 0x30] 
0058eaa6  push edx 
0058eaa7  lea eax, [ebp - 0x28] 
0058eaaa  push eax 
0058eaab  lea ecx, [ebp - 0x20] 
0058eaae  push ecx 
0058eaaf  lea edx, [ebp - 0x1c] 
0058eab2  push edx 
0058eab3  lea eax, [ebp - 0x18] 
0058eab6  push eax 
0058eab7  push 6 
0058eab9  call dword ptr [0x5ea300] __vbaFreeObjList
0058eabf  add esp, 0x1c 
0058eac2  lea ecx, [ebp - 0x50] 
0058eac5  push ecx 
0058eac6  lea edx, [ebp - 0x40] 
0058eac9  push edx 
0058eaca  push 2 
0058eacc  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058ead2  mov eax, dword ptr [edi] 
0058ead4  add esp, 0xc 
0058ead7  push edi 
0058ead8  call dword ptr [eax + 0x318] 
0058eade  push eax 
0058eadf  lea ecx, [ebp - 0x28] 
0058eae2  push ecx 
0058eae3  call esi 
0058eae5  mov ebx, eax 
0058eae7  mov edx, dword ptr [ebx] 
0058eae9  lea eax, [ebp - 0x2c] 
0058eaec  push eax 
0058eaed  push 6 
0058eaef  push ebx 
0058eaf0  call dword ptr [edx + 0x40] 
0058eaf3  test eax, eax 
0058eaf5  jge 0x58eb06 
0058eaf7  push 0x40 
0058eaf9  push 0x40dadc 
0058eafe  push ebx 
0058eaff  push eax 
0058eb00  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058eb06  mov ecx, dword ptr [ebp - 0x2c] 
0058eb09  mov edx, dword ptr [edi] 
0058eb0b  push 0x40c928 
0058eb10  push 0 
0058eb12  push 4 
0058eb14  push edi 
0058eb15  mov dword ptr [ebp - 0x8c], ecx 
0058eb1b  call dword ptr [edx + 0x344] 
0058eb21  push eax 
0058eb22  lea eax, [ebp - 0x18] 
0058eb25  push eax 
0058eb26  call esi 
0058eb28  push eax 
0058eb29  lea ecx, [ebp - 0x40] 
0058eb2c  push ecx 
0058eb2d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058eb33  add esp, 0x10 
0058eb36  push eax 
0058eb37  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058eb3d  push eax 
0058eb3e  lea edx, [ebp - 0x1c] 
0058eb41  push edx 
0058eb42  call esi 
0058eb44  lea ecx, [ebp - 0x20] 
0058eb47  push ecx 
0058eb48  lea edx, [ebp - 0x50] 
0058eb4b  mov ebx, eax 
0058eb4d  push edx 
0058eb4e  mov dword ptr [ebp - 0x48], 1 
0058eb55  mov dword ptr [ebp - 0x50], 2 
0058eb5c  mov eax, dword ptr [ebx] 
0058eb5e  push ebx 
0058eb5f  call dword ptr [eax + 0x24] 
0058eb62  test eax, eax 
0058eb64  jge 0x58eb75 
0058eb66  push 0x24 
0058eb68  push 0x40c928 
0058eb6d  push ebx 
0058eb6e  push eax 
0058eb6f  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058eb75  mov eax, dword ptr [ebp - 0x20] 
0058eb78  mov ecx, dword ptr [eax] 
0058eb7a  lea edx, [ebp - 0x24] 
0058eb7d  push edx 
0058eb7e  push eax 
0058eb7f  mov ebx, eax 
0058eb81  call dword ptr [ecx + 0x34] 
0058eb84  test eax, eax 
0058eb86  jge 0x58eb97 
0058eb88  push 0x34 
0058eb8a  push 0x40c970 
0058eb8f  push ebx 
0058eb90  push eax 
0058eb91  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058eb97  mov eax, dword ptr [ebp - 0x24] 
0058eb9a  mov ecx, dword ptr [ebp - 0x8c] 
0058eba0  push eax 
0058eba1  lea edx, [ebp - 0x30] 
0058eba4  mov dword ptr [ebp - 0x24], 0 
0058ebab  mov ebx, dword ptr [ecx] 
0058ebad  push edx 
0058ebae  call esi 
0058ebb0  push eax 
0058ebb1  mov dword ptr [ebp - 0xc4], ebx 
0058ebb7  mov ebx, dword ptr [ebp - 0x8c] 
0058ebbd  mov eax, dword ptr [ebp - 0xc4] 
0058ebc3  push ebx 
0058ebc4  call dword ptr [eax + 0x5c] 
0058ebc7  test eax, eax 
0058ebc9  jge 0x58ebda 
0058ebcb  push 0x5c 
0058ebcd  push 0x40c980 
0058ebd2  push ebx 
0058ebd3  push eax 
0058ebd4  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058ebda  lea ecx, [ebp - 0x2c] 
0058ebdd  push ecx 
0058ebde  lea edx, [ebp - 0x30] 
0058ebe1  push edx 
0058ebe2  lea eax, [ebp - 0x28] 
0058ebe5  push eax 
0058ebe6  lea ecx, [ebp - 0x20] 
0058ebe9  push ecx 
0058ebea  lea edx, [ebp - 0x1c] 
0058ebed  push edx 
0058ebee  lea eax, [ebp - 0x18] 
0058ebf1  push eax 
0058ebf2  push 6 
0058ebf4  call dword ptr [0x5ea300] __vbaFreeObjList
0058ebfa  add esp, 0x1c 
0058ebfd  lea ecx, [ebp - 0x50] 
0058ec00  push ecx 
0058ec01  lea edx, [ebp - 0x40] 
0058ec04  push edx 
0058ec05  push 2 
0058ec07  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058ec0d  mov eax, dword ptr [edi] 
0058ec0f  add esp, 0xc 
0058ec12  push edi 
0058ec13  call dword ptr [eax + 0x318] 
0058ec19  push eax 
0058ec1a  lea ecx, [ebp - 0x28] 
0058ec1d  push ecx 
0058ec1e  call esi 
0058ec20  mov ebx, eax 
0058ec22  mov edx, dword ptr [ebx] 
0058ec24  lea eax, [ebp - 0x2c] 
0058ec27  push eax 
0058ec28  push 7 
0058ec2a  push ebx 
0058ec2b  call dword ptr [edx + 0x40] 
0058ec2e  test eax, eax 
0058ec30  jge 0x58ec41 
0058ec32  push 0x40 
0058ec34  push 0x40dadc 
0058ec39  push ebx 
0058ec3a  push eax 
0058ec3b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058ec41  mov ecx, dword ptr [edi] 
0058ec43  mov ebx, dword ptr [ebp - 0x2c] 
0058ec46  push 0x40c928 
0058ec4b  push 0 
0058ec4d  push 4 
0058ec4f  push edi 
0058ec50  call dword ptr [ecx + 0x344] 
0058ec56  push eax 
0058ec57  lea edx, [ebp - 0x18] 
0058ec5a  push edx 
0058ec5b  call esi 
0058ec5d  push eax 
0058ec5e  lea eax, [ebp - 0x40] 
0058ec61  push eax 
0058ec62  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058ec68  add esp, 0x10 
0058ec6b  push eax 
0058ec6c  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058ec72  push eax 
0058ec73  lea ecx, [ebp - 0x1c] 
0058ec76  push ecx 
0058ec77  call esi 
0058ec79  mov edi, eax 
0058ec7b  mov eax, 2 
0058ec80  mov dword ptr [ebp - 0x48], eax 
0058ec83  mov dword ptr [ebp - 0x50], eax 
0058ec86  jmp 0x58f08a 
0058ec8b  mov eax, dword ptr [0x5e0588] 
0058ec90  test eax, eax 
0058ec92  jne 0x58eca4 
0058ec94  push 0x5e0588 
0058ec99  push 0x4090f8 
0058ec9e  call dword ptr [0x5ea460] __vbaNew2
0058eca4  mov ebx, dword ptr [0x5e0588] 
0058ecaa  mov edx, dword ptr [ebx] 
0058ecac  lea eax, [ebp - 0x40] 
0058ecaf  push eax 
0058ecb0  push ebx 
0058ecb1  call dword ptr [edx + 0x754] 
0058ecb7  test eax, eax 
0058ecb9  jge 0x58eccd 
0058ecbb  push 0x754 
0058ecc0  push 0x40cc9c 
0058ecc5  push ebx 
0058ecc6  push eax 
0058ecc7  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058eccd  lea ecx, [ebp - 0x40] 
0058ecd0  push ecx 
0058ecd1  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058ecd7  mov dword ptr [ebp - 0x48], eax 
0058ecda  mov eax, 8 
0058ecdf  mov dword ptr [ebp - 0x50], eax 
0058ece2  mov dword ptr [ebp - 0x70], eax 
0058ece5  mov eax, dword ptr [0x5e0588] 
0058ecea  test eax, eax 
0058ecec  mov ebx, 0x4100e8 
0058ecf1  jne 0x58ed08 
0058ecf3  push 0x5e0588 
0058ecf8  push 0x4090f8 
0058ecfd  call dword ptr [0x5ea460] __vbaNew2
0058ed03  mov eax, dword ptr [0x5e0588] 
0058ed08  mov ecx, dword ptr [ebp - 0x50] 
0058ed0b  sub esp, 0x10 
0058ed0e  mov edx, esp 
0058ed10  mov dword ptr [edx], ecx 
0058ed12  mov ecx, dword ptr [ebp - 0x4c] 
0058ed15  mov dword ptr [edx + 4], ecx 
0058ed18  mov ecx, dword ptr [ebp - 0x48] 
0058ed1b  mov dword ptr [edx + 8], ecx 
0058ed1e  mov ecx, dword ptr [ebp - 0x44] 
0058ed21  mov dword ptr [edx + 0xc], ecx 
0058ed24  mov ecx, dword ptr [ebp - 0x70] 
0058ed27  sub esp, 0x10 
0058ed2a  mov edx, esp 
0058ed2c  mov dword ptr [edx], ecx 
0058ed2e  mov ecx, dword ptr [ebp - 0x6c] 
0058ed31  mov dword ptr [edx + 4], ecx 
0058ed34  mov ecx, dword ptr [ebp - 0x64] 
0058ed37  push 2 
0058ed39  mov dword ptr [edx + 8], ebx 
0058ed3c  push 0x22 
0058ed3e  mov dword ptr [edx + 0xc], ecx 
0058ed41  mov edx, dword ptr [eax] 
0058ed43  push eax 
0058ed44  call dword ptr [edx + 0x34c] 
0058ed4a  push eax 
0058ed4b  lea eax, [ebp - 0x18] 
0058ed4e  push eax 
0058ed4f  call esi 
0058ed51  push eax 
0058ed52  lea ecx, [ebp - 0x60] 
0058ed55  push ecx 
0058ed56  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058ed5c  add esp, 0x30 
0058ed5f  push eax 
0058ed60  call dword ptr [0x5ea37c] __vbaBoolVar
0058ed66  xor ebx, ebx 
0058ed68  mov bx, ax 
0058ed6b  inc bx 
0058ed6d  neg bx 
0058ed70  lea ecx, [ebp - 0x18] 
0058ed73  sbb ebx, ebx 
0058ed75  inc ebx 
0058ed76  neg ebx 
0058ed78  call dword ptr [0x5ea514] __vbaFreeObj
0058ed7e  lea edx, [ebp - 0x60] 
0058ed81  push edx 
0058ed82  lea eax, [ebp - 0x50] 
0058ed85  push eax 
0058ed86  lea ecx, [ebp - 0x40] 
0058ed89  push ecx 
0058ed8a  push 3 
0058ed8c  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058ed92  mov edx, dword ptr [edi] 
0058ed94  add esp, 0x10 
0058ed97  test bx, bx 
0058ed9a  push edi 
0058ed9b  je 0x58f0f2 
0058eda1  call dword ptr [edx + 0x318] 
0058eda7  push eax 
0058eda8  lea eax, [ebp - 0x28] 
0058edab  push eax 
0058edac  call esi 
0058edae  lea edx, [ebp - 0x2c] 
0058edb1  push edx 
0058edb2  mov ebx, eax 
0058edb4  mov ecx, dword ptr [ebx] 
0058edb6  push 5 
0058edb8  push ebx 
0058edb9  call dword ptr [ecx + 0x40] 
0058edbc  test eax, eax 
0058edbe  jge 0x58edcf 
0058edc0  push 0x40 
0058edc2  push 0x40dadc 
0058edc7  push ebx 
0058edc8  push eax 
0058edc9  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058edcf  mov eax, dword ptr [ebp - 0x2c] 
0058edd2  mov ecx, dword ptr [edi] 
0058edd4  push 0x40c928 
0058edd9  push 0 
0058eddb  push 4 
0058eddd  push edi 
0058edde  mov dword ptr [ebp - 0x8c], eax 
0058ede4  call dword ptr [ecx + 0x344] 
0058edea  push eax 
0058edeb  lea edx, [ebp - 0x18] 
0058edee  push edx 
0058edef  call esi 
0058edf1  push eax 
0058edf2  lea eax, [ebp - 0x40] 
0058edf5  push eax 
0058edf6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058edfc  add esp, 0x10 
0058edff  push eax 
0058ee00  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058ee06  push eax 
0058ee07  lea ecx, [ebp - 0x1c] 
0058ee0a  push ecx 
0058ee0b  call esi 
0058ee0d  mov ebx, eax 
0058ee0f  lea eax, [ebp - 0x20] 
0058ee12  push eax 
0058ee13  lea ecx, [ebp - 0x50] 
0058ee16  push ecx 
0058ee17  mov dword ptr [ebp - 0x48], 1 
0058ee1e  mov dword ptr [ebp - 0x50], 2 
0058ee25  mov edx, dword ptr [ebx] 
0058ee27  push ebx 
0058ee28  call dword ptr [edx + 0x24] 
0058ee2b  test eax, eax 
0058ee2d  jge 0x58ee3e 
0058ee2f  push 0x24 
0058ee31  push 0x40c928 
0058ee36  push ebx 
0058ee37  push eax 
0058ee38  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058ee3e  mov eax, dword ptr [ebp - 0x20] 
0058ee41  mov edx, dword ptr [eax] 
0058ee43  lea ecx, [ebp - 0x24] 
0058ee46  push ecx 
0058ee47  push eax 
0058ee48  mov ebx, eax 
0058ee4a  call dword ptr [edx + 0x34] 
0058ee4d  test eax, eax 
0058ee4f  jge 0x58ee60 
0058ee51  push 0x34 
0058ee53  push 0x40c970 
0058ee58  push ebx 
0058ee59  push eax 
0058ee5a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058ee60  mov eax, dword ptr [ebp - 0x24] 
0058ee63  mov edx, dword ptr [ebp - 0x8c] 
0058ee69  push eax 
0058ee6a  lea eax, [ebp - 0x30] 
0058ee6d  mov dword ptr [ebp - 0x24], 0 
0058ee74  mov ebx, dword ptr [edx] 
0058ee76  push eax 
0058ee77  call esi 
0058ee79  mov dword ptr [ebp - 0xc8], ebx 
0058ee7f  mov ebx, dword ptr [ebp - 0x8c] 
0058ee85  mov ecx, dword ptr [ebp - 0xc8] 
0058ee8b  push eax 
0058ee8c  push ebx 
0058ee8d  call dword ptr [ecx + 0x5c] 
0058ee90  test eax, eax 
0058ee92  jge 0x58eea3 
0058ee94  push 0x5c 
0058ee96  push 0x40c980 
0058ee9b  push ebx 
0058ee9c  push eax 
0058ee9d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058eea3  lea edx, [ebp - 0x2c] 
0058eea6  push edx 
0058eea7  lea eax, [ebp - 0x30] 
0058eeaa  push eax 
0058eeab  lea ecx, [ebp - 0x28] 
0058eeae  push ecx 
0058eeaf  lea edx, [ebp - 0x20] 
0058eeb2  push edx 
0058eeb3  lea eax, [ebp - 0x1c] 
0058eeb6  push eax 
0058eeb7  lea ecx, [ebp - 0x18] 
0058eeba  push ecx 
0058eebb  push 6 
0058eebd  call dword ptr [0x5ea300] __vbaFreeObjList
0058eec3  add esp, 0x1c 
0058eec6  lea edx, [ebp - 0x50] 
0058eec9  push edx 
0058eeca  lea eax, [ebp - 0x40] 
0058eecd  push eax 
0058eece  push 2 
0058eed0  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058eed6  mov ecx, dword ptr [edi] 
0058eed8  add esp, 0xc 
0058eedb  push edi 
0058eedc  call dword ptr [ecx + 0x318] 
0058eee2  push eax 
0058eee3  lea edx, [ebp - 0x28] 
0058eee6  push edx 
0058eee7  call esi 
0058eee9  lea ecx, [ebp - 0x2c] 
0058eeec  push ecx 
0058eeed  mov ebx, eax 
0058eeef  mov eax, dword ptr [ebx] 
0058eef1  push 6 
0058eef3  push ebx 
0058eef4  call dword ptr [eax + 0x40] 
0058eef7  test eax, eax 
0058eef9  jge 0x58ef0a 
0058eefb  push 0x40 
0058eefd  push 0x40dadc 
0058ef02  push ebx 
0058ef03  push eax 
0058ef04  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058ef0a  mov edx, dword ptr [ebp - 0x2c] 
0058ef0d  mov eax, dword ptr [edi] 
0058ef0f  push 0x40c928 
0058ef14  push 0 
0058ef16  push 4 
0058ef18  push edi 
0058ef19  mov dword ptr [ebp - 0x8c], edx 
0058ef1f  call dword ptr [eax + 0x344] 
0058ef25  push eax 
0058ef26  lea ecx, [ebp - 0x18] 
0058ef29  push ecx 
0058ef2a  call esi 
0058ef2c  push eax 
0058ef2d  lea edx, [ebp - 0x40] 
0058ef30  push edx 
0058ef31  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058ef37  add esp, 0x10 
0058ef3a  push eax 
0058ef3b  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058ef41  push eax 
0058ef42  lea eax, [ebp - 0x1c] 
0058ef45  push eax 
0058ef46  call esi 
0058ef48  mov ebx, eax 
0058ef4a  mov eax, 2 
0058ef4f  mov dword ptr [ebp - 0x48], eax 
0058ef52  mov dword ptr [ebp - 0x50], eax 
0058ef55  mov ecx, dword ptr [ebx] 
0058ef57  lea edx, [ebp - 0x20] 
0058ef5a  push edx 
0058ef5b  lea eax, [ebp - 0x50] 
0058ef5e  push eax 
0058ef5f  push ebx 
0058ef60  call dword ptr [ecx + 0x24] 
0058ef63  test eax, eax 
0058ef65  jge 0x58ef76 
0058ef67  push 0x24 
0058ef69  push 0x40c928 
0058ef6e  push ebx 
0058ef6f  push eax 
0058ef70  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058ef76  mov eax, dword ptr [ebp - 0x20] 
0058ef79  mov ecx, dword ptr [eax] 
0058ef7b  lea edx, [ebp - 0x24] 
0058ef7e  push edx 
0058ef7f  push eax 
0058ef80  mov ebx, eax 
0058ef82  call dword ptr [ecx + 0x34] 
0058ef85  test eax, eax 
0058ef87  jge 0x58ef98 
0058ef89  push 0x34 
0058ef8b  push 0x40c970 
0058ef90  push ebx 
0058ef91  push eax 
0058ef92  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058ef98  mov eax, dword ptr [ebp - 0x24] 
0058ef9b  mov ecx, dword ptr [ebp - 0x8c] 
0058efa1  push eax 
0058efa2  lea edx, [ebp - 0x30] 
0058efa5  mov dword ptr [ebp - 0x24], 0 
0058efac  mov ebx, dword ptr [ecx] 
0058efae  push edx 
0058efaf  call esi 
0058efb1  push eax 
0058efb2  mov dword ptr [ebp - 0xcc], ebx 
0058efb8  mov ebx, dword ptr [ebp - 0x8c] 
0058efbe  mov eax, dword ptr [ebp - 0xcc] 
0058efc4  push ebx 
0058efc5  call dword ptr [eax + 0x5c] 
0058efc8  test eax, eax 
0058efca  jge 0x58efdb 
0058efcc  push 0x5c 
0058efce  push 0x40c980 
0058efd3  push ebx 
0058efd4  push eax 
0058efd5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058efdb  lea ecx, [ebp - 0x2c] 
0058efde  push ecx 
0058efdf  lea edx, [ebp - 0x30] 
0058efe2  push edx 
0058efe3  lea eax, [ebp - 0x28] 
0058efe6  push eax 
0058efe7  lea ecx, [ebp - 0x20] 
0058efea  push ecx 
0058efeb  lea edx, [ebp - 0x1c] 
0058efee  push edx 
0058efef  lea eax, [ebp - 0x18] 
0058eff2  push eax 
0058eff3  push 6 
0058eff5  call dword ptr [0x5ea300] __vbaFreeObjList
0058effb  add esp, 0x1c 
0058effe  lea ecx, [ebp - 0x50] 
0058f001  push ecx 
0058f002  lea edx, [ebp - 0x40] 
0058f005  push edx 
0058f006  push 2 
0058f008  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058f00e  mov eax, dword ptr [edi] 
0058f010  add esp, 0xc 
0058f013  push edi 
0058f014  call dword ptr [eax + 0x318] 
0058f01a  push eax 
0058f01b  lea ecx, [ebp - 0x28] 
0058f01e  push ecx 
0058f01f  call esi 
0058f021  mov ebx, eax 
0058f023  mov edx, dword ptr [ebx] 
0058f025  lea eax, [ebp - 0x2c] 
0058f028  push eax 
0058f029  push 7 
0058f02b  push ebx 
0058f02c  call dword ptr [edx + 0x40] 
0058f02f  test eax, eax 
0058f031  jge 0x58f042 
0058f033  push 0x40 
0058f035  push 0x40dadc 
0058f03a  push ebx 
0058f03b  push eax 
0058f03c  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058f042  mov ecx, dword ptr [edi] 
0058f044  mov ebx, dword ptr [ebp - 0x2c] 
0058f047  push 0x40c928 
0058f04c  push 0 
0058f04e  push 4 
0058f050  push edi 
0058f051  call dword ptr [ecx + 0x344] 
0058f057  push eax 
0058f058  lea edx, [ebp - 0x18] 
0058f05b  push edx 
0058f05c  call esi 
0058f05e  push eax 
0058f05f  lea eax, [ebp - 0x40] 
0058f062  push eax 
0058f063  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058f069  add esp, 0x10 
0058f06c  push eax 
0058f06d  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058f073  push eax 
0058f074  lea ecx, [ebp - 0x1c] 
0058f077  push ecx 
0058f078  call esi 
0058f07a  mov edi, eax 
0058f07c  mov dword ptr [ebp - 0x48], 1 
0058f083  mov dword ptr [ebp - 0x50], 2 
0058f08a  mov edx, dword ptr [edi] 
0058f08c  lea eax, [ebp - 0x20] 
0058f08f  push eax 
0058f090  lea ecx, [ebp - 0x50] 
0058f093  push ecx 
0058f094  push edi 
0058f095  call dword ptr [edx + 0x24] 
0058f098  test eax, eax 
0058f09a  jge 0x58f0ab 
0058f09c  push 0x24 
0058f09e  push 0x40c928 
0058f0a3  push edi 
0058f0a4  push eax 
0058f0a5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058f0ab  mov eax, dword ptr [ebp - 0x20] 
0058f0ae  mov edx, dword ptr [eax] 
0058f0b0  lea ecx, [ebp - 0x24] 
0058f0b3  push ecx 
0058f0b4  push eax 
0058f0b5  mov edi, eax 
0058f0b7  call dword ptr [edx + 0x34] 
0058f0ba  test eax, eax 
0058f0bc  jge 0x58f0cd 
0058f0be  push 0x34 
0058f0c0  push 0x40c970 
0058f0c5  push edi 
0058f0c6  push eax 
0058f0c7  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058f0cd  mov eax, dword ptr [ebp - 0x24] 
0058f0d0  push eax 
0058f0d1  lea edx, [ebp - 0x30] 
0058f0d4  mov dword ptr [ebp - 0x24], 0 
0058f0db  mov edi, dword ptr [ebx] 
0058f0dd  push edx 
0058f0de  call esi 
0058f0e0  push eax 
0058f0e1  push ebx 
0058f0e2  call dword ptr [edi + 0x5c] 
0058f0e5  test eax, eax 
0058f0e7  jge 0x58f449 
0058f0ed  jmp 0x58f43a 
0058f0f2  call dword ptr [edx + 0x318] 
0058f0f8  push eax 
0058f0f9  lea eax, [ebp - 0x28] 
0058f0fc  push eax 
0058f0fd  call esi 
0058f0ff  lea edx, [ebp - 0x2c] 
0058f102  push edx 
0058f103  mov ebx, eax 
0058f105  mov ecx, dword ptr [ebx] 
0058f107  push 5 
0058f109  push ebx 
0058f10a  call dword ptr [ecx + 0x40] 
0058f10d  test eax, eax 
0058f10f  jge 0x58f120 
0058f111  push 0x40 
0058f113  push 0x40dadc 
0058f118  push ebx 
0058f119  push eax 
0058f11a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058f120  mov eax, dword ptr [ebp - 0x2c] 
0058f123  mov ecx, dword ptr [edi] 
0058f125  push 0x40c928 
0058f12a  push 0 
0058f12c  push 4 
0058f12e  push edi 
0058f12f  mov dword ptr [ebp - 0x8c], eax 
0058f135  call dword ptr [ecx + 0x344] 
0058f13b  push eax 
0058f13c  lea edx, [ebp - 0x18] 
0058f13f  push edx 
0058f140  call esi 
0058f142  push eax 
0058f143  lea eax, [ebp - 0x40] 
0058f146  push eax 
0058f147  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058f14d  add esp, 0x10 
0058f150  push eax 
0058f151  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058f157  push eax 
0058f158  lea ecx, [ebp - 0x1c] 
0058f15b  push ecx 
0058f15c  call esi 
0058f15e  mov ebx, eax 
0058f160  mov eax, 2 
0058f165  mov dword ptr [ebp - 0x48], eax 
0058f168  mov dword ptr [ebp - 0x50], eax 
0058f16b  mov edx, dword ptr [ebx] 
0058f16d  lea eax, [ebp - 0x20] 
0058f170  push eax 
0058f171  lea ecx, [ebp - 0x50] 
0058f174  push ecx 
0058f175  push ebx 
0058f176  call dword ptr [edx + 0x24] 
0058f179  test eax, eax 
0058f17b  jge 0x58f18c 
0058f17d  push 0x24 
0058f17f  push 0x40c928 
0058f184  push ebx 
0058f185  push eax 
0058f186  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058f18c  mov eax, dword ptr [ebp - 0x20] 
0058f18f  mov edx, dword ptr [eax] 
0058f191  lea ecx, [ebp - 0x24] 
0058f194  push ecx 
0058f195  push eax 
0058f196  mov ebx, eax 
0058f198  call dword ptr [edx + 0x34] 
0058f19b  test eax, eax 
0058f19d  jge 0x58f1ae 
0058f19f  push 0x34 
0058f1a1  push 0x40c970 
0058f1a6  push ebx 
0058f1a7  push eax 
0058f1a8  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058f1ae  mov eax, dword ptr [ebp - 0x24] 
0058f1b1  mov edx, dword ptr [ebp - 0x8c] 
0058f1b7  push eax 
0058f1b8  lea eax, [ebp - 0x30] 
0058f1bb  mov dword ptr [ebp - 0x24], 0 
0058f1c2  mov ebx, dword ptr [edx] 
0058f1c4  push eax 
0058f1c5  call esi 
0058f1c7  mov dword ptr [ebp - 0xd0], ebx 
0058f1cd  mov ebx, dword ptr [ebp - 0x8c] 
0058f1d3  mov ecx, dword ptr [ebp - 0xd0] 
0058f1d9  push eax 
0058f1da  push ebx 
0058f1db  call dword ptr [ecx + 0x5c] 
0058f1de  test eax, eax 
0058f1e0  jge 0x58f1f1 
0058f1e2  push 0x5c 
0058f1e4  push 0x40c980 
0058f1e9  push ebx 
0058f1ea  push eax 
0058f1eb  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058f1f1  lea edx, [ebp - 0x2c] 
0058f1f4  push edx 
0058f1f5  lea eax, [ebp - 0x30] 
0058f1f8  push eax 
0058f1f9  lea ecx, [ebp - 0x28] 
0058f1fc  push ecx 
0058f1fd  lea edx, [ebp - 0x20] 
0058f200  push edx 
0058f201  lea eax, [ebp - 0x1c] 
0058f204  push eax 
0058f205  lea ecx, [ebp - 0x18] 
0058f208  push ecx 
0058f209  push 6 
0058f20b  call dword ptr [0x5ea300] __vbaFreeObjList
0058f211  add esp, 0x1c 
0058f214  lea edx, [ebp - 0x50] 
0058f217  push edx 
0058f218  lea eax, [ebp - 0x40] 
0058f21b  push eax 
0058f21c  push 2 
0058f21e  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058f224  mov ecx, dword ptr [edi] 
0058f226  add esp, 0xc 
0058f229  push edi 
0058f22a  call dword ptr [ecx + 0x318] 
0058f230  push eax 
0058f231  lea edx, [ebp - 0x28] 
0058f234  push edx 
0058f235  call esi 
0058f237  lea ecx, [ebp - 0x2c] 
0058f23a  push ecx 
0058f23b  mov ebx, eax 
0058f23d  mov eax, dword ptr [ebx] 
0058f23f  push 6 
0058f241  push ebx 
0058f242  call dword ptr [eax + 0x40] 
0058f245  test eax, eax 
0058f247  jge 0x58f258 
0058f249  push 0x40 
0058f24b  push 0x40dadc 
0058f250  push ebx 
0058f251  push eax 
0058f252  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058f258  mov edx, dword ptr [ebp - 0x2c] 
0058f25b  mov eax, dword ptr [edi] 
0058f25d  push 0x40c928 
0058f262  push 0 
0058f264  push 4 
0058f266  push edi 
0058f267  mov dword ptr [ebp - 0x8c], edx 
0058f26d  call dword ptr [eax + 0x344] 
0058f273  push eax 
0058f274  lea ecx, [ebp - 0x18] 
0058f277  push ecx 
0058f278  call esi 
0058f27a  push eax 
0058f27b  lea edx, [ebp - 0x40] 
0058f27e  push edx 
0058f27f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058f285  add esp, 0x10 
0058f288  push eax 
0058f289  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058f28f  push eax 
0058f290  lea eax, [ebp - 0x1c] 
0058f293  push eax 
0058f294  call esi 
0058f296  mov ebx, eax 
0058f298  lea edx, [ebp - 0x20] 
0058f29b  push edx 
0058f29c  lea eax, [ebp - 0x50] 
0058f29f  push eax 
0058f2a0  mov dword ptr [ebp - 0x48], 1 
0058f2a7  mov dword ptr [ebp - 0x50], 2 
0058f2ae  mov ecx, dword ptr [ebx] 
0058f2b0  push ebx 
0058f2b1  call dword ptr [ecx + 0x24] 
0058f2b4  test eax, eax 
0058f2b6  jge 0x58f2c7 
0058f2b8  push 0x24 
0058f2ba  push 0x40c928 
0058f2bf  push ebx 
0058f2c0  push eax 
0058f2c1  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058f2c7  mov eax, dword ptr [ebp - 0x20] 
0058f2ca  mov ecx, dword ptr [eax] 
0058f2cc  lea edx, [ebp - 0x24] 
0058f2cf  push edx 
0058f2d0  push eax 
0058f2d1  mov ebx, eax 
0058f2d3  call dword ptr [ecx + 0x34] 
0058f2d6  test eax, eax 
0058f2d8  jge 0x58f2e9 
0058f2da  push 0x34 
0058f2dc  push 0x40c970 
0058f2e1  push ebx 
0058f2e2  push eax 
0058f2e3  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058f2e9  mov eax, dword ptr [ebp - 0x24] 
0058f2ec  mov ecx, dword ptr [ebp - 0x8c] 
0058f2f2  push eax 
0058f2f3  lea edx, [ebp - 0x30] 
0058f2f6  mov dword ptr [ebp - 0x24], 0 
0058f2fd  mov ebx, dword ptr [ecx] 
0058f2ff  push edx 
0058f300  call esi 
0058f302  push eax 
0058f303  mov dword ptr [ebp - 0xd4], ebx 
0058f309  mov ebx, dword ptr [ebp - 0x8c] 
0058f30f  mov eax, dword ptr [ebp - 0xd4] 
0058f315  push ebx 
0058f316  call dword ptr [eax + 0x5c] 
0058f319  test eax, eax 
0058f31b  jge 0x58f32c 
0058f31d  push 0x5c 
0058f31f  push 0x40c980 
0058f324  push ebx 
0058f325  push eax 
0058f326  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058f32c  lea ecx, [ebp - 0x2c] 
0058f32f  push ecx 
0058f330  lea edx, [ebp - 0x30] 
0058f333  push edx 
0058f334  lea eax, [ebp - 0x28] 
0058f337  push eax 
0058f338  lea ecx, [ebp - 0x20] 
0058f33b  push ecx 
0058f33c  lea edx, [ebp - 0x1c] 
0058f33f  push edx 
0058f340  lea eax, [ebp - 0x18] 
0058f343  push eax 
0058f344  push 6 
0058f346  call dword ptr [0x5ea300] __vbaFreeObjList
0058f34c  add esp, 0x1c 
0058f34f  lea ecx, [ebp - 0x50] 
0058f352  push ecx 
0058f353  lea edx, [ebp - 0x40] 
0058f356  push edx 
0058f357  push 2 
0058f359  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058f35f  mov eax, dword ptr [edi] 
0058f361  add esp, 0xc 
0058f364  push edi 
0058f365  call dword ptr [eax + 0x318] 
0058f36b  push eax 
0058f36c  lea ecx, [ebp - 0x28] 
0058f36f  push ecx 
0058f370  call esi 
0058f372  mov ebx, eax 
0058f374  mov edx, dword ptr [ebx] 
0058f376  lea eax, [ebp - 0x2c] 
0058f379  push eax 
0058f37a  push 7 
0058f37c  push ebx 
0058f37d  call dword ptr [edx + 0x40] 
0058f380  test eax, eax 
0058f382  jge 0x58f393 
0058f384  push 0x40 
0058f386  push 0x40dadc 
0058f38b  push ebx 
0058f38c  push eax 
0058f38d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058f393  mov ecx, dword ptr [edi] 
0058f395  mov ebx, dword ptr [ebp - 0x2c] 
0058f398  push 0x40c928 
0058f39d  push 0 
0058f39f  push 4 
0058f3a1  push edi 
0058f3a2  call dword ptr [ecx + 0x344] 
0058f3a8  push eax 
0058f3a9  lea edx, [ebp - 0x18] 
0058f3ac  push edx 
0058f3ad  call esi 
0058f3af  push eax 
0058f3b0  lea eax, [ebp - 0x40] 
0058f3b3  push eax 
0058f3b4  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058f3ba  add esp, 0x10 
0058f3bd  push eax 
0058f3be  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058f3c4  push eax 
0058f3c5  lea ecx, [ebp - 0x1c] 
0058f3c8  push ecx 
0058f3c9  call esi 
0058f3cb  mov edi, eax 
0058f3cd  lea eax, [ebp - 0x20] 
0058f3d0  push eax 
0058f3d1  lea ecx, [ebp - 0x50] 
0058f3d4  push ecx 
0058f3d5  mov dword ptr [ebp - 0x48], 1 
0058f3dc  mov dword ptr [ebp - 0x50], 2 
0058f3e3  mov edx, dword ptr [edi] 
0058f3e5  push edi 
0058f3e6  call dword ptr [edx + 0x24] 
0058f3e9  test eax, eax 
0058f3eb  jge 0x58f3fc 
0058f3ed  push 0x24 
0058f3ef  push 0x40c928 
0058f3f4  push edi 
0058f3f5  push eax 
0058f3f6  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058f3fc  mov eax, dword ptr [ebp - 0x20] 
0058f3ff  mov edx, dword ptr [eax] 
0058f401  lea ecx, [ebp - 0x24] 
0058f404  push ecx 
0058f405  push eax 
0058f406  mov edi, eax 
0058f408  call dword ptr [edx + 0x34] 
0058f40b  test eax, eax 
0058f40d  jge 0x58f41e 
0058f40f  push 0x34 
0058f411  push 0x40c970 
0058f416  push edi 
0058f417  push eax 
0058f418  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058f41e  mov eax, dword ptr [ebp - 0x24] 
0058f421  push eax 
0058f422  lea edx, [ebp - 0x30] 
0058f425  mov dword ptr [ebp - 0x24], 0 
0058f42c  mov edi, dword ptr [ebx] 
0058f42e  push edx 
0058f42f  call esi 
0058f431  push eax 
0058f432  push ebx 
0058f433  call dword ptr [edi + 0x5c] 
0058f436  test eax, eax 
0058f438  jge 0x58f449 
0058f43a  push 0x5c 
0058f43c  push 0x40c980 
0058f441  push ebx 
0058f442  push eax 
0058f443  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058f449  lea eax, [ebp - 0x2c] 
0058f44c  push eax 
0058f44d  lea ecx, [ebp - 0x30] 
0058f450  push ecx 
0058f451  lea edx, [ebp - 0x28] 
0058f454  push edx 
0058f455  lea eax, [ebp - 0x20] 
0058f458  push eax 
0058f459  lea ecx, [ebp - 0x1c] 
0058f45c  push ecx 
0058f45d  lea edx, [ebp - 0x18] 
0058f460  push edx 
0058f461  push 6 
0058f463  call dword ptr [0x5ea300] __vbaFreeObjList
0058f469  add esp, 0x1c 
0058f46c  lea eax, [ebp - 0x50] 
0058f46f  push eax 
0058f470  lea ecx, [ebp - 0x40] 
0058f473  push ecx 
0058f474  push 2 
0058f476  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058f47c  add esp, 0xc 
0058f47f  push 0x58f4c6 
0058f484  jmp 0x58f4c5 
0058f486  lea edx, [ebp - 0x30] 
0058f489  push edx 
0058f48a  lea eax, [ebp - 0x2c] 
0058f48d  push eax 
0058f48e  lea ecx, [ebp - 0x28] 
0058f491  push ecx 
0058f492  lea edx, [ebp - 0x24] 
0058f495  push edx 
0058f496  lea eax, [ebp - 0x20] 
0058f499  push eax 
0058f49a  lea ecx, [ebp - 0x1c] 
0058f49d  push ecx 
0058f49e  lea edx, [ebp - 0x18] 
0058f4a1  push edx 
0058f4a2  push 7 
0058f4a4  call dword ptr [0x5ea300] __vbaFreeObjList
0058f4aa  add esp, 0x20 
0058f4ad  lea eax, [ebp - 0x60] 
0058f4b0  push eax 
0058f4b1  lea ecx, [ebp - 0x50] 
0058f4b4  push ecx 
0058f4b5  lea edx, [ebp - 0x40] 
0058f4b8  push edx 
0058f4b9  push 3 
0058f4bb  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058f4c1  add esp, 0x10 
0058f4c4  ret  
0058f4c5  ret  
0058f4c6  mov eax, dword ptr [ebp + 8] 
0058f4c9  mov ecx, dword ptr [eax] 
0058f4cb  push eax 
0058f4cc  call dword ptr [ecx + 8] 
0058f4cf  mov ecx, dword ptr [ebp - 0x14] 
0058f4d2  mov eax, dword ptr [ebp - 4] 
0058f4d5  pop edi 
0058f4d6  pop esi 
0058f4d7  mov dword ptr fs:[0], ecx 
0058f4de  pop ebx 
0058f4df  mov esp, ebp 
0058f4e1  pop ebp 
0058f4e2  ret 4 
0058f4e5  nop  
0058f4e6  nop  
0058f4e7  nop  
0058f4e8  nop  
0058f4e9  nop  
0058f4ea  nop  
0058f4eb  nop  
0058f4ec  nop  
0058f4ed  nop  
0058f4ee  nop  
0058f4ef  nop  
