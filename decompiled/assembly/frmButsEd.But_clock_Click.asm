0056d800  push ebp 
0056d801  mov ebp, esp 
0056d803  sub esp, 0xc 
0056d806  push 0x402376 
0056d80b  mov eax, dword ptr fs:[0] 
0056d811  push eax 
0056d812  mov dword ptr fs:[0], esp 
0056d819  sub esp, 0xb4 
0056d81f  push ebx 
0056d820  push esi 
0056d821  mov esi, dword ptr [ebp + 8] 
0056d824  push edi 
0056d825  mov eax, esi 
0056d827  and esi, 0xfffffffe 
0056d82a  mov ecx, dword ptr [esi] 
0056d82c  mov dword ptr [ebp - 0xc], esp 
0056d82f  and eax, 1 
0056d832  mov dword ptr [ebp - 8], 0x401408 
0056d839  push esi 
0056d83a  mov dword ptr [ebp - 4], eax 
0056d83d  mov dword ptr [ebp + 8], esi 
0056d840  call dword ptr [ecx + 4] 
0056d843  xor ebx, ebx 
0056d845  push 0x5e017c 
0056d84a  lea edx, [ebp - 0x60] 
0056d84d  mov dword ptr [ebp - 0x60], ebx 
0056d850  push edx 
0056d851  mov dword ptr [ebp - 0x18], ebx 
0056d854  mov dword ptr [ebp - 0x1c], ebx 
0056d857  mov dword ptr [ebp - 0x20], ebx 
0056d85a  mov dword ptr [ebp - 0x24], ebx 
0056d85d  mov dword ptr [ebp - 0x28], ebx 
0056d860  mov dword ptr [ebp - 0x2c], ebx 
0056d863  mov dword ptr [ebp - 0x30], ebx 
0056d866  mov dword ptr [ebp - 0x40], ebx 
0056d869  mov dword ptr [ebp - 0x50], ebx 
0056d86c  mov dword ptr [ebp - 0x70], ebx 
0056d86f  mov dword ptr [ebp - 0x80], ebx 
0056d872  mov dword ptr [ebp - 0x9c], ebx 
0056d878  mov dword ptr [ebp - 0x58], 1 
0056d87f  mov dword ptr [ebp - 0x60], 0x8002 
0056d886  call dword ptr [0x5ea3c0] __vbaVarTstEq
0056d88c  test ax, ax 
0056d88f  je 0x56d8b6 
0056d891  mov edx, 0x40ec20 
0056d896  lea ecx, [ebp - 0x18] 
0056d899  call dword ptr [0x5ea474] __vbaStrCopy
0056d89f  lea eax, [ebp - 0x18] 
0056d8a2  push eax 
0056d8a3  call 0x5b0550 
0056d8a8  lea ecx, [ebp - 0x18] 
0056d8ab  call dword ptr [0x5ea510] __vbaFreeStr
0056d8b1  jmp 0x56e31f 
0056d8b6  mov eax, dword ptr [0x5e0574] 
0056d8bb  cmp eax, ebx 
0056d8bd  jne 0x56d8d4 
0056d8bf  push 0x5e0574 
0056d8c4  push 0x402f1c 
0056d8c9  call dword ptr [0x5ea460] __vbaNew2
0056d8cf  mov eax, dword ptr [0x5e0574] 
0056d8d4  mov ecx, dword ptr [eax] 
0056d8d6  push ebx 
0056d8d7  push 8 
0056d8d9  push eax 
0056d8da  call dword ptr [ecx + 0x2fc] 
0056d8e0  mov edi, dword ptr [0x5ea358] 
0056d8e6  push eax 
0056d8e7  lea edx, [ebp - 0x1c] 
0056d8ea  push edx 
0056d8eb  call edi 
0056d8ed  push eax 
0056d8ee  call dword ptr [0x5ea2e4] __vbaLateIdCall
0056d8f4  add esp, 0xc 
0056d8f7  lea ecx, [ebp - 0x1c] 
0056d8fa  call dword ptr [0x5ea514] __vbaFreeObj
0056d900  mov edx, dword ptr [esi + 0x38] 
0056d903  lea ecx, [ebp - 0x9c] 
0056d909  call dword ptr [0x5ea474] __vbaStrCopy
0056d90f  mov eax, dword ptr [ebp - 0x9c] 
0056d915  push eax 
0056d916  push 0x40ea60 
0056d91b  call dword ptr [0x5ea3bc] __vbaStrCmp
0056d921  test eax, eax 
0056d923  jne 0x56dc57 
0056d929  cmp dword ptr [0x5e0574], ebx 
0056d92f  jne 0x56d941 
0056d931  push 0x5e0574 
0056d936  push 0x402f1c 
0056d93b  call dword ptr [0x5ea460] __vbaNew2
0056d941  mov ebx, dword ptr [0x5e0574] 
0056d947  mov edx, 0x5e03c8 
0056d94c  lea ecx, [ebp - 0x40] 
0056d94f  call dword ptr [0x5ea4d0] __vbaVarCopy
0056d955  mov ecx, dword ptr [ebx] 
0056d957  lea edx, [ebp - 0x40] 
0056d95a  push edx 
0056d95b  push ebx 
0056d95c  call dword ptr [ecx + 0x6fc] 
0056d962  test eax, eax 
0056d964  jge 0x56d978 
0056d966  push 0x6fc 
0056d96b  push 0x40cbb8 
0056d970  push ebx 
0056d971  push eax 
0056d972  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056d978  lea ecx, [ebp - 0x40] 
0056d97b  call dword ptr [0x5ea2d8] __vbaFreeVar
0056d981  mov eax, dword ptr [esi] 
0056d983  push esi 
0056d984  call dword ptr [eax + 0x394] 
0056d98a  push eax 
0056d98b  lea ecx, [ebp - 0x30] 
0056d98e  push ecx 
0056d98f  call edi 
0056d991  mov edx, dword ptr [esi] 
0056d993  push 0x40c928 
0056d998  push 0 
0056d99a  push 4 
0056d99c  push esi 
0056d99d  mov dword ptr [ebp - 0x94], eax 
0056d9a3  call dword ptr [edx + 0x3d0] 
0056d9a9  push eax 
0056d9aa  lea eax, [ebp - 0x1c] 
0056d9ad  push eax 
0056d9ae  call edi 
0056d9b0  push eax 
0056d9b1  lea ecx, [ebp - 0x40] 
0056d9b4  push ecx 
0056d9b5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056d9bb  add esp, 0x10 
0056d9be  push eax 
0056d9bf  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056d9c5  push eax 
0056d9c6  lea edx, [ebp - 0x20] 
0056d9c9  push edx 
0056d9ca  call edi 
0056d9cc  mov ebx, eax 
0056d9ce  lea ecx, [ebp - 0x24] 
0056d9d1  push ecx 
0056d9d2  mov eax, 2 
0056d9d7  lea edx, [ebp - 0x50] 
0056d9da  push edx 
0056d9db  mov dword ptr [ebp - 0x48], eax 
0056d9de  mov dword ptr [ebp - 0x50], eax 
0056d9e1  mov eax, dword ptr [ebx] 
0056d9e3  push ebx 
0056d9e4  call dword ptr [eax + 0x24] 
0056d9e7  test eax, eax 
0056d9e9  jge 0x56d9fa 
0056d9eb  push 0x24 
0056d9ed  push 0x40c928 
0056d9f2  push ebx 
0056d9f3  push eax 
0056d9f4  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056d9fa  mov eax, dword ptr [ebp - 0x24] 
0056d9fd  mov ecx, dword ptr [eax] 
0056d9ff  lea edx, [ebp - 0x28] 
0056da02  push edx 
0056da03  push eax 
0056da04  mov ebx, eax 
0056da06  call dword ptr [ecx + 0x34] 
0056da09  test eax, eax 
0056da0b  jge 0x56da1c 
0056da0d  push 0x34 
0056da0f  push 0x40c970 
0056da14  push ebx 
0056da15  push eax 
0056da16  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056da1c  mov eax, dword ptr [ebp - 0x28] 
0056da1f  mov ecx, dword ptr [ebp - 0x94] 
0056da25  push eax 
0056da26  lea edx, [ebp - 0x2c] 
0056da29  mov dword ptr [ebp - 0x28], 0 
0056da30  mov ebx, dword ptr [ecx] 
0056da32  push edx 
0056da33  call edi 
0056da35  push eax 
0056da36  mov dword ptr [ebp - 0xc0], ebx 
0056da3c  mov ebx, dword ptr [ebp - 0x94] 
0056da42  mov eax, dword ptr [ebp - 0xc0] 
0056da48  push ebx 
0056da49  call dword ptr [eax + 0x5c] 
0056da4c  test eax, eax 
0056da4e  jge 0x56da5f 
0056da50  push 0x5c 
0056da52  push 0x40c980 
0056da57  push ebx 
0056da58  push eax 
0056da59  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056da5f  lea ecx, [ebp - 0x30] 
0056da62  push ecx 
0056da63  lea edx, [ebp - 0x2c] 
0056da66  push edx 
0056da67  lea eax, [ebp - 0x24] 
0056da6a  push eax 
0056da6b  lea ecx, [ebp - 0x20] 
0056da6e  push ecx 
0056da6f  lea edx, [ebp - 0x1c] 
0056da72  push edx 
0056da73  push 5 
0056da75  call dword ptr [0x5ea300] __vbaFreeObjList
0056da7b  add esp, 0x18 
0056da7e  lea eax, [ebp - 0x50] 
0056da81  push eax 
0056da82  lea ecx, [ebp - 0x40] 
0056da85  push ecx 
0056da86  push 2 
0056da88  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056da8e  mov edx, dword ptr [esi] 
0056da90  add esp, 0xc 
0056da93  push esi 
0056da94  call dword ptr [edx + 0x388] 
0056da9a  push eax 
0056da9b  lea eax, [ebp - 0x30] 
0056da9e  push eax 
0056da9f  call edi 
0056daa1  mov ecx, dword ptr [esi] 
0056daa3  push 0x40c928 
0056daa8  push 0 
0056daaa  push 4 
0056daac  push esi 
0056daad  mov ebx, eax 
0056daaf  call dword ptr [ecx + 0x3d0] 
0056dab5  push eax 
0056dab6  lea edx, [ebp - 0x1c] 
0056dab9  push edx 
0056daba  call edi 
0056dabc  push eax 
0056dabd  lea eax, [ebp - 0x40] 
0056dac0  push eax 
0056dac1  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056dac7  add esp, 0x10 
0056daca  push eax 
0056dacb  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056dad1  push eax 
0056dad2  lea ecx, [ebp - 0x20] 
0056dad5  push ecx 
0056dad6  call edi 
0056dad8  mov esi, eax 
0056dada  lea eax, [ebp - 0x24] 
0056dadd  push eax 
0056dade  lea ecx, [ebp - 0x50] 
0056dae1  push ecx 
0056dae2  mov dword ptr [ebp - 0x48], 5 
0056dae9  mov dword ptr [ebp - 0x50], 2 
0056daf0  mov edx, dword ptr [esi] 
0056daf2  push esi 
0056daf3  call dword ptr [edx + 0x24] 
0056daf6  test eax, eax 
0056daf8  jge 0x56db09 
0056dafa  push 0x24 
0056dafc  push 0x40c928 
0056db01  push esi 
0056db02  push eax 
0056db03  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056db09  mov eax, dword ptr [ebp - 0x24] 
0056db0c  mov edx, dword ptr [eax] 
0056db0e  lea ecx, [ebp - 0x28] 
0056db11  push ecx 
0056db12  push eax 
0056db13  mov esi, eax 
0056db15  call dword ptr [edx + 0x34] 
0056db18  test eax, eax 
0056db1a  jge 0x56db2b 
0056db1c  push 0x34 
0056db1e  push 0x40c970 
0056db23  push esi 
0056db24  push eax 
0056db25  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056db2b  mov eax, dword ptr [ebp - 0x28] 
0056db2e  push eax 
0056db2f  lea edx, [ebp - 0x2c] 
0056db32  mov dword ptr [ebp - 0x28], 0 
0056db39  mov esi, dword ptr [ebx] 
0056db3b  push edx 
0056db3c  call edi 
0056db3e  push eax 
0056db3f  push ebx 
0056db40  call dword ptr [esi + 0x5c] 
0056db43  test eax, eax 
0056db45  jge 0x56db56 
0056db47  push 0x5c 
0056db49  push 0x40c980 
0056db4e  push ebx 
0056db4f  push eax 
0056db50  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056db56  lea eax, [ebp - 0x30] 
0056db59  push eax 
0056db5a  lea ecx, [ebp - 0x2c] 
0056db5d  push ecx 
0056db5e  lea edx, [ebp - 0x24] 
0056db61  push edx 
0056db62  lea eax, [ebp - 0x20] 
0056db65  push eax 
0056db66  lea ecx, [ebp - 0x1c] 
0056db69  push ecx 
0056db6a  push 5 
0056db6c  call dword ptr [0x5ea300] __vbaFreeObjList
0056db72  add esp, 0x18 
0056db75  lea edx, [ebp - 0x50] 
0056db78  push edx 
0056db79  lea eax, [ebp - 0x40] 
0056db7c  push eax 
0056db7d  push 2 
0056db7f  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056db85  mov eax, dword ptr [0x5e0588] 
0056db8a  add esp, 0xc 
0056db8d  test eax, eax 
0056db8f  mov esi, 8 
0056db94  mov dword ptr [ebp - 0x58], 0x40ec34 
0056db9b  mov dword ptr [ebp - 0x60], esi 
0056db9e  mov ebx, 0x40ec60 
0056dba3  jne 0x56dbba 
0056dba5  push 0x5e0588 
0056dbaa  push 0x4090f8 
0056dbaf  call dword ptr [0x5ea460] __vbaNew2
0056dbb5  mov eax, dword ptr [0x5e0588] 
0056dbba  mov edx, dword ptr [ebp - 0x60] 
0056dbbd  sub esp, 0x10 
0056dbc0  mov ecx, esp 
0056dbc2  mov dword ptr [ecx], edx 
0056dbc4  mov edx, dword ptr [ebp - 0x5c] 
0056dbc7  mov dword ptr [ecx + 4], edx 
0056dbca  mov edx, dword ptr [ebp - 0x58] 
0056dbcd  mov dword ptr [ecx + 8], edx 
0056dbd0  mov edx, dword ptr [ebp - 0x54] 
0056dbd3  mov dword ptr [ecx + 0xc], edx 
0056dbd6  sub esp, 0x10 
0056dbd9  mov ecx, esp 
0056dbdb  mov dword ptr [ecx], esi 
0056dbdd  mov esi, dword ptr [ebp - 0x6c] 
0056dbe0  mov dword ptr [ecx + 4], esi 
0056dbe3  mov dword ptr [ecx + 8], ebx 
0056dbe6  mov ebx, dword ptr [ebp - 0x64] 
0056dbe9  mov dword ptr [ecx + 0xc], ebx 
0056dbec  sub esp, 0x10 
0056dbef  mov edx, esp 
0056dbf1  mov ecx, 3 
0056dbf6  mov dword ptr [edx], ecx 
0056dbf8  mov ecx, dword ptr [ebp - 0x7c] 
0056dbfb  mov dword ptr [edx + 4], ecx 
0056dbfe  mov ecx, 0xc8 
0056dc03  mov dword ptr [edx + 8], ecx 
0056dc06  mov ecx, dword ptr [ebp - 0x74] 
0056dc09  push 3 
0056dc0b  push 0x1d 
0056dc0d  mov dword ptr [edx + 0xc], ecx 
0056dc10  mov edx, dword ptr [eax] 
0056dc12  push eax 
0056dc13  call dword ptr [edx + 0x34c] 
0056dc19  push eax 
0056dc1a  lea eax, [ebp - 0x1c] 
0056dc1d  push eax 
0056dc1e  call edi 
0056dc20  push eax 
0056dc21  call dword ptr [0x5ea2e4] __vbaLateIdCall
0056dc27  add esp, 0x3c 
0056dc2a  lea ecx, [ebp - 0x1c] 
0056dc2d  call dword ptr [0x5ea514] __vbaFreeObj
0056dc33  mov eax, 8 
0056dc38  mov dword ptr [ebp - 0x60], eax 
0056dc3b  mov dword ptr [ebp - 0x70], eax 
0056dc3e  mov eax, dword ptr [0x5e0588] 
0056dc43  test eax, eax 
0056dc45  mov dword ptr [ebp - 0x58], 0x40ec34 
0056dc4c  jne 0x56e2a5 
0056dc52  jmp 0x56e290 
0056dc57  mov ecx, dword ptr [ebp - 0x9c] 
0056dc5d  push ecx 
0056dc5e  push 0x40ec88 
0056dc63  call dword ptr [0x5ea3bc] __vbaStrCmp
0056dc69  test eax, eax 
0056dc6b  jne 0x56df51 
0056dc71  cmp dword ptr [0x5e0574], ebx 
0056dc77  jne 0x56dc89 
0056dc79  push 0x5e0574 
0056dc7e  push 0x402f1c 
0056dc83  call dword ptr [0x5ea460] __vbaNew2
0056dc89  mov ebx, dword ptr [0x5e0574] 
0056dc8f  mov edx, 0x5e03c8 
0056dc94  lea ecx, [ebp - 0x40] 
0056dc97  call dword ptr [0x5ea4d0] __vbaVarCopy
0056dc9d  mov edx, dword ptr [ebx] 
0056dc9f  lea eax, [ebp - 0x40] 
0056dca2  push eax 
0056dca3  push ebx 
0056dca4  call dword ptr [edx + 0x6fc] 
0056dcaa  test eax, eax 
0056dcac  jge 0x56dcc0 
0056dcae  push 0x6fc 
0056dcb3  push 0x40cbb8 
0056dcb8  push ebx 
0056dcb9  push eax 
0056dcba  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056dcc0  lea ecx, [ebp - 0x40] 
0056dcc3  call dword ptr [0x5ea2d8] __vbaFreeVar
0056dcc9  mov ecx, dword ptr [esi] 
0056dccb  push esi 
0056dccc  call dword ptr [ecx + 0x394] 
0056dcd2  push eax 
0056dcd3  lea edx, [ebp - 0x30] 
0056dcd6  push edx 
0056dcd7  call edi 
0056dcd9  push 0x40c928 
0056dcde  push 0 
0056dce0  push 4 
0056dce2  mov dword ptr [ebp - 0x94], eax 
0056dce8  mov eax, dword ptr [esi] 
0056dcea  push esi 
0056dceb  call dword ptr [eax + 0x3d0] 
0056dcf1  push eax 
0056dcf2  lea ecx, [ebp - 0x1c] 
0056dcf5  push ecx 
0056dcf6  call edi 
0056dcf8  push eax 
0056dcf9  lea edx, [ebp - 0x40] 
0056dcfc  push edx 
0056dcfd  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056dd03  add esp, 0x10 
0056dd06  push eax 
0056dd07  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056dd0d  push eax 
0056dd0e  lea eax, [ebp - 0x20] 
0056dd11  push eax 
0056dd12  call edi 
0056dd14  mov ebx, eax 
0056dd16  lea edx, [ebp - 0x24] 
0056dd19  push edx 
0056dd1a  lea eax, [ebp - 0x50] 
0056dd1d  push eax 
0056dd1e  mov dword ptr [ebp - 0x48], 3 
0056dd25  mov dword ptr [ebp - 0x50], 2 
0056dd2c  mov ecx, dword ptr [ebx] 
0056dd2e  push ebx 
0056dd2f  call dword ptr [ecx + 0x24] 
0056dd32  test eax, eax 
0056dd34  jge 0x56dd45 
0056dd36  push 0x24 
0056dd38  push 0x40c928 
0056dd3d  push ebx 
0056dd3e  push eax 
0056dd3f  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056dd45  mov eax, dword ptr [ebp - 0x24] 
0056dd48  mov ecx, dword ptr [eax] 
0056dd4a  lea edx, [ebp - 0x28] 
0056dd4d  push edx 
0056dd4e  push eax 
0056dd4f  mov ebx, eax 
0056dd51  call dword ptr [ecx + 0x34] 
0056dd54  test eax, eax 
0056dd56  jge 0x56dd67 
0056dd58  push 0x34 
0056dd5a  push 0x40c970 
0056dd5f  push ebx 
0056dd60  push eax 
0056dd61  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056dd67  mov eax, dword ptr [ebp - 0x28] 
0056dd6a  mov ecx, dword ptr [ebp - 0x94] 
0056dd70  push eax 
0056dd71  lea edx, [ebp - 0x2c] 
0056dd74  mov dword ptr [ebp - 0x28], 0 
0056dd7b  mov ebx, dword ptr [ecx] 
0056dd7d  push edx 
0056dd7e  call edi 
0056dd80  push eax 
0056dd81  mov dword ptr [ebp - 0xc4], ebx 
0056dd87  mov ebx, dword ptr [ebp - 0x94] 
0056dd8d  mov eax, dword ptr [ebp - 0xc4] 
0056dd93  push ebx 
0056dd94  call dword ptr [eax + 0x5c] 
0056dd97  test eax, eax 
0056dd99  jge 0x56ddaa 
0056dd9b  push 0x5c 
0056dd9d  push 0x40c980 
0056dda2  push ebx 
0056dda3  push eax 
0056dda4  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056ddaa  lea ecx, [ebp - 0x30] 
0056ddad  push ecx 
0056ddae  lea edx, [ebp - 0x2c] 
0056ddb1  push edx 
0056ddb2  lea eax, [ebp - 0x24] 
0056ddb5  push eax 
0056ddb6  lea ecx, [ebp - 0x20] 
0056ddb9  push ecx 
0056ddba  lea edx, [ebp - 0x1c] 
0056ddbd  push edx 
0056ddbe  push 5 
0056ddc0  call dword ptr [0x5ea300] __vbaFreeObjList
0056ddc6  add esp, 0x18 
0056ddc9  lea eax, [ebp - 0x50] 
0056ddcc  push eax 
0056ddcd  lea ecx, [ebp - 0x40] 
0056ddd0  push ecx 
0056ddd1  push 2 
0056ddd3  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056ddd9  mov edx, dword ptr [esi] 
0056dddb  add esp, 0xc 
0056ddde  push esi 
0056dddf  call dword ptr [edx + 0x388] 
0056dde5  push eax 
0056dde6  lea eax, [ebp - 0x30] 
0056dde9  push eax 
0056ddea  call edi 
0056ddec  mov ecx, dword ptr [esi] 
0056ddee  push 0x40c928 
0056ddf3  push 0 
0056ddf5  push 4 
0056ddf7  push esi 
0056ddf8  mov ebx, eax 
0056ddfa  call dword ptr [ecx + 0x3d0] 
0056de00  push eax 
0056de01  lea edx, [ebp - 0x1c] 
0056de04  push edx 
0056de05  call edi 
0056de07  push eax 
0056de08  lea eax, [ebp - 0x40] 
0056de0b  push eax 
0056de0c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056de12  add esp, 0x10 
0056de15  push eax 
0056de16  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056de1c  push eax 
0056de1d  lea ecx, [ebp - 0x20] 
0056de20  push ecx 
0056de21  call edi 
0056de23  mov esi, eax 
0056de25  lea eax, [ebp - 0x24] 
0056de28  push eax 
0056de29  lea ecx, [ebp - 0x50] 
0056de2c  push ecx 
0056de2d  mov dword ptr [ebp - 0x48], 6 
0056de34  mov dword ptr [ebp - 0x50], 2 
0056de3b  mov edx, dword ptr [esi] 
0056de3d  push esi 
0056de3e  call dword ptr [edx + 0x24] 
0056de41  test eax, eax 
0056de43  jge 0x56de54 
0056de45  push 0x24 
0056de47  push 0x40c928 
0056de4c  push esi 
0056de4d  push eax 
0056de4e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056de54  mov eax, dword ptr [ebp - 0x24] 
0056de57  mov edx, dword ptr [eax] 
0056de59  lea ecx, [ebp - 0x28] 
0056de5c  push ecx 
0056de5d  push eax 
0056de5e  mov esi, eax 
0056de60  call dword ptr [edx + 0x34] 
0056de63  test eax, eax 
0056de65  jge 0x56de76 
0056de67  push 0x34 
0056de69  push 0x40c970 
0056de6e  push esi 
0056de6f  push eax 
0056de70  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056de76  mov eax, dword ptr [ebp - 0x28] 
0056de79  push eax 
0056de7a  lea edx, [ebp - 0x2c] 
0056de7d  mov dword ptr [ebp - 0x28], 0 
0056de84  mov esi, dword ptr [ebx] 
0056de86  push edx 
0056de87  call edi 
0056de89  push eax 
0056de8a  push ebx 
0056de8b  call dword ptr [esi + 0x5c] 
0056de8e  test eax, eax 
0056de90  jge 0x56dea1 
0056de92  push 0x5c 
0056de94  push 0x40c980 
0056de99  push ebx 
0056de9a  push eax 
0056de9b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056dea1  lea eax, [ebp - 0x30] 
0056dea4  push eax 
0056dea5  lea ecx, [ebp - 0x2c] 
0056dea8  push ecx 
0056dea9  lea edx, [ebp - 0x24] 
0056deac  push edx 
0056dead  lea eax, [ebp - 0x20] 
0056deb0  push eax 
0056deb1  lea ecx, [ebp - 0x1c] 
0056deb4  push ecx 
0056deb5  push 5 
0056deb7  call dword ptr [0x5ea300] __vbaFreeObjList
0056debd  add esp, 0x18 
0056dec0  lea edx, [ebp - 0x50] 
0056dec3  push edx 
0056dec4  lea eax, [ebp - 0x40] 
0056dec7  push eax 
0056dec8  push 2 
0056deca  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056ded0  mov eax, dword ptr [0x5e0588] 
0056ded5  add esp, 0xc 
0056ded8  test eax, eax 
0056deda  mov ebx, 8 
0056dedf  mov dword ptr [ebp - 0x58], 0x40ec34 
0056dee6  mov dword ptr [ebp - 0x60], ebx 
0056dee9  mov esi, 0x40ec70 
0056deee  jne 0x56df05 
0056def0  push 0x5e0588 
0056def5  push 0x4090f8 
0056defa  call dword ptr [0x5ea460] __vbaNew2
0056df00  mov eax, dword ptr [0x5e0588] 
0056df05  mov edx, dword ptr [ebp - 0x60] 
0056df08  sub esp, 0x10 
0056df0b  mov ecx, esp 
0056df0d  mov dword ptr [ecx], edx 
0056df0f  mov edx, dword ptr [ebp - 0x5c] 
0056df12  mov dword ptr [ecx + 4], edx 
0056df15  mov edx, dword ptr [ebp - 0x58] 
0056df18  mov dword ptr [ecx + 8], edx 
0056df1b  mov edx, dword ptr [ebp - 0x54] 
0056df1e  mov dword ptr [ecx + 0xc], edx 
0056df21  mov edx, dword ptr [ebp - 0x6c] 
0056df24  sub esp, 0x10 
0056df27  mov ecx, esp 
0056df29  mov dword ptr [ecx], ebx 
0056df2b  mov dword ptr [ecx + 4], edx 
0056df2e  mov edx, dword ptr [ebp - 0x64] 
0056df31  mov dword ptr [ecx + 8], esi 
0056df34  mov dword ptr [ecx + 0xc], edx 
0056df37  sub esp, 0x10 
0056df3a  mov ecx, 0xb 
0056df3f  mov edx, esp 
0056df41  mov dword ptr [edx], ecx 
0056df43  mov ecx, dword ptr [ebp - 0x7c] 
0056df46  mov dword ptr [edx + 4], ecx 
0056df49  or ecx, 0xffffffff 
0056df4c  jmp 0x56e2ed 
0056df51  mov ecx, dword ptr [ebp - 0x9c] 
0056df57  push ecx 
0056df58  push 0x40ec9c 
0056df5d  call dword ptr [0x5ea3bc] __vbaStrCmp
0056df63  test eax, eax 
0056df65  jne 0x56e31f 
0056df6b  cmp dword ptr [0x5e0574], ebx 
0056df71  jne 0x56df83 
0056df73  push 0x5e0574 
0056df78  push 0x402f1c 
0056df7d  call dword ptr [0x5ea460] __vbaNew2
0056df83  mov ebx, dword ptr [0x5e0574] 
0056df89  mov edx, 0x5e03c8 
0056df8e  lea ecx, [ebp - 0x40] 
0056df91  call dword ptr [0x5ea4d0] __vbaVarCopy
0056df97  mov edx, dword ptr [ebx] 
0056df99  lea eax, [ebp - 0x40] 
0056df9c  push eax 
0056df9d  push ebx 
0056df9e  call dword ptr [edx + 0x6fc] 
0056dfa4  test eax, eax 
0056dfa6  jge 0x56dfba 
0056dfa8  push 0x6fc 
0056dfad  push 0x40cbb8 
0056dfb2  push ebx 
0056dfb3  push eax 
0056dfb4  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056dfba  lea ecx, [ebp - 0x40] 
0056dfbd  call dword ptr [0x5ea2d8] __vbaFreeVar
0056dfc3  mov ecx, dword ptr [esi] 
0056dfc5  push esi 
0056dfc6  call dword ptr [ecx + 0x394] 
0056dfcc  push eax 
0056dfcd  lea edx, [ebp - 0x30] 
0056dfd0  push edx 
0056dfd1  call edi 
0056dfd3  push 0x40c928 
0056dfd8  push 0 
0056dfda  push 4 
0056dfdc  mov dword ptr [ebp - 0x94], eax 
0056dfe2  mov eax, dword ptr [esi] 
0056dfe4  push esi 
0056dfe5  call dword ptr [eax + 0x3d0] 
0056dfeb  push eax 
0056dfec  lea ecx, [ebp - 0x1c] 
0056dfef  push ecx 
0056dff0  call edi 
0056dff2  push eax 
0056dff3  lea edx, [ebp - 0x40] 
0056dff6  push edx 
0056dff7  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056dffd  add esp, 0x10 
0056e000  push eax 
0056e001  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056e007  push eax 
0056e008  lea eax, [ebp - 0x20] 
0056e00b  push eax 
0056e00c  call edi 
0056e00e  mov ebx, eax 
0056e010  lea edx, [ebp - 0x24] 
0056e013  push edx 
0056e014  lea eax, [ebp - 0x50] 
0056e017  push eax 
0056e018  mov dword ptr [ebp - 0x48], 1 
0056e01f  mov dword ptr [ebp - 0x50], 2 
0056e026  mov ecx, dword ptr [ebx] 
0056e028  push ebx 
0056e029  call dword ptr [ecx + 0x24] 
0056e02c  test eax, eax 
0056e02e  jge 0x56e03f 
0056e030  push 0x24 
0056e032  push 0x40c928 
0056e037  push ebx 
0056e038  push eax 
0056e039  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056e03f  mov eax, dword ptr [ebp - 0x24] 
0056e042  mov ecx, dword ptr [eax] 
0056e044  lea edx, [ebp - 0x28] 
0056e047  push edx 
0056e048  push eax 
0056e049  mov ebx, eax 
0056e04b  call dword ptr [ecx + 0x34] 
0056e04e  test eax, eax 
0056e050  jge 0x56e061 
0056e052  push 0x34 
0056e054  push 0x40c970 
0056e059  push ebx 
0056e05a  push eax 
0056e05b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056e061  mov eax, dword ptr [ebp - 0x28] 
0056e064  mov ecx, dword ptr [ebp - 0x94] 
0056e06a  push eax 
0056e06b  lea edx, [ebp - 0x2c] 
0056e06e  mov dword ptr [ebp - 0x28], 0 
0056e075  mov ebx, dword ptr [ecx] 
0056e077  push edx 
0056e078  call edi 
0056e07a  push eax 
0056e07b  mov dword ptr [ebp - 0xc8], ebx 
0056e081  mov ebx, dword ptr [ebp - 0x94] 
0056e087  mov eax, dword ptr [ebp - 0xc8] 
0056e08d  push ebx 
0056e08e  call dword ptr [eax + 0x5c] 
0056e091  test eax, eax 
0056e093  jge 0x56e0a4 
0056e095  push 0x5c 
0056e097  push 0x40c980 
0056e09c  push ebx 
0056e09d  push eax 
0056e09e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056e0a4  lea ecx, [ebp - 0x30] 
0056e0a7  push ecx 
0056e0a8  lea edx, [ebp - 0x2c] 
0056e0ab  push edx 
0056e0ac  lea eax, [ebp - 0x24] 
0056e0af  push eax 
0056e0b0  lea ecx, [ebp - 0x20] 
0056e0b3  push ecx 
0056e0b4  lea edx, [ebp - 0x1c] 
0056e0b7  push edx 
0056e0b8  push 5 
0056e0ba  call dword ptr [0x5ea300] __vbaFreeObjList
0056e0c0  add esp, 0x18 
0056e0c3  lea eax, [ebp - 0x50] 
0056e0c6  push eax 
0056e0c7  lea ecx, [ebp - 0x40] 
0056e0ca  push ecx 
0056e0cb  push 2 
0056e0cd  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056e0d3  mov edx, dword ptr [esi] 
0056e0d5  add esp, 0xc 
0056e0d8  push esi 
0056e0d9  call dword ptr [edx + 0x388] 
0056e0df  push eax 
0056e0e0  lea eax, [ebp - 0x30] 
0056e0e3  push eax 
0056e0e4  call edi 
0056e0e6  mov ecx, dword ptr [esi] 
0056e0e8  push 0x40c928 
0056e0ed  push 0 
0056e0ef  push 4 
0056e0f1  push esi 
0056e0f2  mov ebx, eax 
0056e0f4  call dword ptr [ecx + 0x3d0] 
0056e0fa  push eax 
0056e0fb  lea edx, [ebp - 0x1c] 
0056e0fe  push edx 
0056e0ff  call edi 
0056e101  push eax 
0056e102  lea eax, [ebp - 0x40] 
0056e105  push eax 
0056e106  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056e10c  add esp, 0x10 
0056e10f  push eax 
0056e110  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056e116  push eax 
0056e117  lea ecx, [ebp - 0x20] 
0056e11a  push ecx 
0056e11b  call edi 
0056e11d  mov esi, eax 
0056e11f  lea eax, [ebp - 0x24] 
0056e122  push eax 
0056e123  lea ecx, [ebp - 0x50] 
0056e126  push ecx 
0056e127  mov dword ptr [ebp - 0x48], 4 
0056e12e  mov dword ptr [ebp - 0x50], 2 
0056e135  mov edx, dword ptr [esi] 
0056e137  push esi 
0056e138  call dword ptr [edx + 0x24] 
0056e13b  test eax, eax 
0056e13d  jge 0x56e14e 
0056e13f  push 0x24 
0056e141  push 0x40c928 
0056e146  push esi 
0056e147  push eax 
0056e148  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056e14e  mov eax, dword ptr [ebp - 0x24] 
0056e151  mov edx, dword ptr [eax] 
0056e153  lea ecx, [ebp - 0x28] 
0056e156  push ecx 
0056e157  push eax 
0056e158  mov esi, eax 
0056e15a  call dword ptr [edx + 0x34] 
0056e15d  test eax, eax 
0056e15f  jge 0x56e170 
0056e161  push 0x34 
0056e163  push 0x40c970 
0056e168  push esi 
0056e169  push eax 
0056e16a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056e170  mov eax, dword ptr [ebp - 0x28] 
0056e173  push eax 
0056e174  lea edx, [ebp - 0x2c] 
0056e177  mov dword ptr [ebp - 0x28], 0 
0056e17e  mov esi, dword ptr [ebx] 
0056e180  push edx 
0056e181  call edi 
0056e183  push eax 
0056e184  push ebx 
0056e185  call dword ptr [esi + 0x5c] 
0056e188  test eax, eax 
0056e18a  jge 0x56e19b 
0056e18c  push 0x5c 
0056e18e  push 0x40c980 
0056e193  push ebx 
0056e194  push eax 
0056e195  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056e19b  lea eax, [ebp - 0x30] 
0056e19e  push eax 
0056e19f  lea ecx, [ebp - 0x2c] 
0056e1a2  push ecx 
0056e1a3  lea edx, [ebp - 0x24] 
0056e1a6  push edx 
0056e1a7  lea eax, [ebp - 0x20] 
0056e1aa  push eax 
0056e1ab  lea ecx, [ebp - 0x1c] 
0056e1ae  push ecx 
0056e1af  push 5 
0056e1b1  call dword ptr [0x5ea300] __vbaFreeObjList
0056e1b7  add esp, 0x18 
0056e1ba  lea edx, [ebp - 0x50] 
0056e1bd  push edx 
0056e1be  lea eax, [ebp - 0x40] 
0056e1c1  push eax 
0056e1c2  push 2 
0056e1c4  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056e1ca  mov eax, dword ptr [0x5e0588] 
0056e1cf  add esp, 0xc 
0056e1d2  test eax, eax 
0056e1d4  mov esi, 8 
0056e1d9  mov dword ptr [ebp - 0x58], 0x40ec34 
0056e1e0  mov dword ptr [ebp - 0x60], esi 
0056e1e3  mov ebx, 0x40ec60 
0056e1e8  jne 0x56e1ff 
0056e1ea  push 0x5e0588 
0056e1ef  push 0x4090f8 
0056e1f4  call dword ptr [0x5ea460] __vbaNew2
0056e1fa  mov eax, dword ptr [0x5e0588] 
0056e1ff  mov edx, dword ptr [ebp - 0x60] 
0056e202  sub esp, 0x10 
0056e205  mov ecx, esp 
0056e207  mov dword ptr [ecx], edx 
0056e209  mov edx, dword ptr [ebp - 0x5c] 
0056e20c  mov dword ptr [ecx + 4], edx 
0056e20f  mov edx, dword ptr [ebp - 0x58] 
0056e212  mov dword ptr [ecx + 8], edx 
0056e215  mov edx, dword ptr [ebp - 0x54] 
0056e218  mov dword ptr [ecx + 0xc], edx 
0056e21b  sub esp, 0x10 
0056e21e  mov ecx, esp 
0056e220  mov dword ptr [ecx], esi 
0056e222  mov esi, dword ptr [ebp - 0x6c] 
0056e225  mov dword ptr [ecx + 4], esi 
0056e228  mov dword ptr [ecx + 8], ebx 
0056e22b  mov ebx, dword ptr [ebp - 0x64] 
0056e22e  mov dword ptr [ecx + 0xc], ebx 
0056e231  sub esp, 0x10 
0056e234  mov edx, esp 
0056e236  mov ecx, 3 
0056e23b  mov dword ptr [edx], ecx 
0056e23d  mov ecx, dword ptr [ebp - 0x7c] 
0056e240  mov dword ptr [edx + 4], ecx 
0056e243  xor ecx, ecx 
0056e245  mov dword ptr [edx + 8], ecx 
0056e248  mov ecx, dword ptr [ebp - 0x74] 
0056e24b  push 3 
0056e24d  push 0x1d 
0056e24f  mov dword ptr [edx + 0xc], ecx 
0056e252  mov edx, dword ptr [eax] 
0056e254  push eax 
0056e255  call dword ptr [edx + 0x34c] 
0056e25b  push eax 
0056e25c  lea eax, [ebp - 0x1c] 
0056e25f  push eax 
0056e260  call edi 
0056e262  push eax 
0056e263  call dword ptr [0x5ea2e4] __vbaLateIdCall
0056e269  add esp, 0x3c 
0056e26c  lea ecx, [ebp - 0x1c] 
0056e26f  call dword ptr [0x5ea514] __vbaFreeObj
0056e275  mov eax, 8 
0056e27a  mov dword ptr [ebp - 0x60], eax 
0056e27d  mov dword ptr [ebp - 0x70], eax 
0056e280  mov eax, dword ptr [0x5e0588] 
0056e285  test eax, eax 
0056e287  mov dword ptr [ebp - 0x58], 0x40ec34 
0056e28e  jne 0x56e2a5 
0056e290  push 0x5e0588 
0056e295  push 0x4090f8 
0056e29a  call dword ptr [0x5ea460] __vbaNew2
0056e2a0  mov eax, dword ptr [0x5e0588] 
0056e2a5  mov edx, dword ptr [ebp - 0x60] 
0056e2a8  sub esp, 0x10 
0056e2ab  mov ecx, esp 
0056e2ad  mov dword ptr [ecx], edx 
0056e2af  mov edx, dword ptr [ebp - 0x5c] 
0056e2b2  mov dword ptr [ecx + 4], edx 
0056e2b5  mov edx, dword ptr [ebp - 0x58] 
0056e2b8  mov dword ptr [ecx + 8], edx 
0056e2bb  mov edx, dword ptr [ebp - 0x54] 
0056e2be  mov dword ptr [ecx + 0xc], edx 
0056e2c1  mov ecx, dword ptr [ebp - 0x70] 
0056e2c4  sub esp, 0x10 
0056e2c7  mov edx, esp 
0056e2c9  mov dword ptr [edx], ecx 
0056e2cb  mov dword ptr [edx + 4], esi 
0056e2ce  mov ecx, 0x40ec70 
0056e2d3  mov dword ptr [edx + 8], ecx 
0056e2d6  mov dword ptr [edx + 0xc], ebx 
0056e2d9  sub esp, 0x10 
0056e2dc  mov ecx, 0xb 
0056e2e1  mov edx, esp 
0056e2e3  mov dword ptr [edx], ecx 
0056e2e5  mov ecx, dword ptr [ebp - 0x7c] 
0056e2e8  mov dword ptr [edx + 4], ecx 
0056e2eb  xor ecx, ecx 
0056e2ed  mov dword ptr [edx + 8], ecx 
0056e2f0  mov ecx, dword ptr [ebp - 0x74] 
0056e2f3  push 3 
0056e2f5  push 0x23 
0056e2f7  mov dword ptr [edx + 0xc], ecx 
0056e2fa  mov edx, dword ptr [eax] 
0056e2fc  push eax 
0056e2fd  call dword ptr [edx + 0x34c] 
0056e303  push eax 
0056e304  lea eax, [ebp - 0x1c] 
0056e307  push eax 
0056e308  call edi 
0056e30a  push eax 
0056e30b  call dword ptr [0x5ea2e4] __vbaLateIdCall
0056e311  add esp, 0x3c 
0056e314  lea ecx, [ebp - 0x1c] 
0056e317  call dword ptr [0x5ea514] __vbaFreeObj
0056e31d  xor ebx, ebx 
0056e31f  mov dword ptr [ebp - 4], ebx 
0056e322  push 0x56e376 
0056e327  jmp 0x56e369 
0056e329  lea ecx, [ebp - 0x18] 
0056e32c  call dword ptr [0x5ea510] __vbaFreeStr
0056e332  lea ecx, [ebp - 0x30] 
0056e335  push ecx 
0056e336  lea edx, [ebp - 0x2c] 
0056e339  push edx 
0056e33a  lea eax, [ebp - 0x28] 
0056e33d  push eax 
0056e33e  lea ecx, [ebp - 0x24] 
0056e341  push ecx 
0056e342  lea edx, [ebp - 0x20] 
0056e345  push edx 
0056e346  lea eax, [ebp - 0x1c] 
0056e349  push eax 
0056e34a  push 6 
0056e34c  call dword ptr [0x5ea300] __vbaFreeObjList
0056e352  add esp, 0x1c 
0056e355  lea ecx, [ebp - 0x50] 
0056e358  push ecx 
0056e359  lea edx, [ebp - 0x40] 
0056e35c  push edx 
0056e35d  push 2 
0056e35f  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056e365  add esp, 0xc 
0056e368  ret  
0056e369  lea ecx, [ebp - 0x9c] 
0056e36f  jmp dword ptr [0x5ea510] __vbaFreeStr
0056e375  ret  
0056e376  mov eax, dword ptr [ebp + 8] 
0056e379  mov ecx, dword ptr [eax] 
0056e37b  push eax 
0056e37c  call dword ptr [ecx + 8] 
0056e37f  mov ecx, dword ptr [ebp - 0x14] 
0056e382  mov eax, dword ptr [ebp - 4] 
0056e385  pop edi 
0056e386  pop esi 
0056e387  mov dword ptr fs:[0], ecx 
0056e38e  pop ebx 
0056e38f  mov esp, ebp 
0056e391  pop ebp 
0056e392  ret 4 
0056e395  nop  
0056e396  nop  
0056e397  nop  
0056e398  nop  
0056e399  nop  
0056e39a  nop  
0056e39b  nop  
0056e39c  nop  
0056e39d  nop  
0056e39e  nop  
0056e39f  nop  
