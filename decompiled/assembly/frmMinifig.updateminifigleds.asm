0058d580  push ebp 
0058d581  mov ebp, esp 
0058d583  sub esp, 0xc 
0058d586  push 0x402376 
0058d58b  mov eax, dword ptr fs:[0] 
0058d591  push eax 
0058d592  mov dword ptr fs:[0], esp 
0058d599  sub esp, 0xf0 
0058d59f  push ebx 
0058d5a0  push esi 
0058d5a1  push edi 
0058d5a2  mov edi, dword ptr [ebp + 8] 
0058d5a5  mov eax, dword ptr [edi] 
0058d5a7  mov dword ptr [ebp - 0xc], esp 
0058d5aa  xor ebx, ebx 
0058d5ac  mov dword ptr [ebp - 8], 0x4018b0 
0058d5b3  push edi 
0058d5b4  mov dword ptr [ebp - 4], ebx 
0058d5b7  call dword ptr [eax + 4] 
0058d5ba  mov ecx, dword ptr [edi] 
0058d5bc  push edi 
0058d5bd  mov dword ptr [ebp - 0x18], ebx 
0058d5c0  mov dword ptr [ebp - 0x1c], ebx 
0058d5c3  mov dword ptr [ebp - 0x20], ebx 
0058d5c6  mov dword ptr [ebp - 0x24], ebx 
0058d5c9  mov dword ptr [ebp - 0x28], ebx 
0058d5cc  mov dword ptr [ebp - 0x2c], ebx 
0058d5cf  mov dword ptr [ebp - 0x30], ebx 
0058d5d2  mov dword ptr [ebp - 0x40], ebx 
0058d5d5  mov dword ptr [ebp - 0x50], ebx 
0058d5d8  mov dword ptr [ebp - 0x60], ebx 
0058d5db  call dword ptr [ecx + 0x318] 
0058d5e1  mov esi, dword ptr [0x5ea358] 
0058d5e7  push eax 
0058d5e8  lea edx, [ebp - 0x28] 
0058d5eb  push edx 
0058d5ec  call esi 
0058d5ee  mov ecx, dword ptr [eax] 
0058d5f0  lea edx, [ebp - 0x2c] 
0058d5f3  push edx 
0058d5f4  push 1 
0058d5f6  push eax 
0058d5f7  mov dword ptr [ebp - 0x84], eax 
0058d5fd  call dword ptr [ecx + 0x40] 
0058d600  cmp eax, ebx 
0058d602  jge 0x58d619 
0058d604  mov ecx, dword ptr [ebp - 0x84] 
0058d60a  push 0x40 
0058d60c  push 0x40dadc 
0058d611  push ecx 
0058d612  push eax 
0058d613  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058d619  mov edx, dword ptr [ebp - 0x2c] 
0058d61c  mov eax, dword ptr [edi] 
0058d61e  push 0x40c928 
0058d623  push 0 
0058d625  push 4 
0058d627  push edi 
0058d628  mov dword ptr [ebp - 0x8c], edx 
0058d62e  call dword ptr [eax + 0x344] 
0058d634  push eax 
0058d635  lea ecx, [ebp - 0x18] 
0058d638  push ecx 
0058d639  call esi 
0058d63b  push eax 
0058d63c  lea edx, [ebp - 0x40] 
0058d63f  push edx 
0058d640  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058d646  add esp, 0x10 
0058d649  push eax 
0058d64a  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058d650  push eax 
0058d651  lea eax, [ebp - 0x1c] 
0058d654  push eax 
0058d655  call esi 
0058d657  mov ebx, eax 
0058d659  lea edx, [ebp - 0x20] 
0058d65c  push edx 
0058d65d  lea eax, [ebp - 0x50] 
0058d660  push eax 
0058d661  mov dword ptr [ebp - 0x48], 1 
0058d668  mov dword ptr [ebp - 0x50], 2 
0058d66f  mov ecx, dword ptr [ebx] 
0058d671  push ebx 
0058d672  call dword ptr [ecx + 0x24] 
0058d675  test eax, eax 
0058d677  jge 0x58d688 
0058d679  push 0x24 
0058d67b  push 0x40c928 
0058d680  push ebx 
0058d681  push eax 
0058d682  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058d688  mov eax, dword ptr [ebp - 0x20] 
0058d68b  mov ecx, dword ptr [eax] 
0058d68d  lea edx, [ebp - 0x24] 
0058d690  push edx 
0058d691  push eax 
0058d692  mov ebx, eax 
0058d694  call dword ptr [ecx + 0x34] 
0058d697  test eax, eax 
0058d699  jge 0x58d6aa 
0058d69b  push 0x34 
0058d69d  push 0x40c970 
0058d6a2  push ebx 
0058d6a3  push eax 
0058d6a4  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058d6aa  mov eax, dword ptr [ebp - 0x24] 
0058d6ad  mov ecx, dword ptr [ebp - 0x8c] 
0058d6b3  push eax 
0058d6b4  lea edx, [ebp - 0x30] 
0058d6b7  mov dword ptr [ebp - 0x24], 0 
0058d6be  mov ebx, dword ptr [ecx] 
0058d6c0  push edx 
0058d6c1  call esi 
0058d6c3  push eax 
0058d6c4  mov dword ptr [ebp - 0xd8], ebx 
0058d6ca  mov ebx, dword ptr [ebp - 0x8c] 
0058d6d0  mov eax, dword ptr [ebp - 0xd8] 
0058d6d6  push ebx 
0058d6d7  call dword ptr [eax + 0x5c] 
0058d6da  test eax, eax 
0058d6dc  jge 0x58d6ed 
0058d6de  push 0x5c 
0058d6e0  push 0x40c980 
0058d6e5  push ebx 
0058d6e6  push eax 
0058d6e7  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058d6ed  lea ecx, [ebp - 0x2c] 
0058d6f0  push ecx 
0058d6f1  lea edx, [ebp - 0x30] 
0058d6f4  push edx 
0058d6f5  lea eax, [ebp - 0x28] 
0058d6f8  push eax 
0058d6f9  lea ecx, [ebp - 0x20] 
0058d6fc  push ecx 
0058d6fd  lea edx, [ebp - 0x1c] 
0058d700  push edx 
0058d701  lea eax, [ebp - 0x18] 
0058d704  push eax 
0058d705  push 6 
0058d707  call dword ptr [0x5ea300] __vbaFreeObjList
0058d70d  add esp, 0x1c 
0058d710  lea ecx, [ebp - 0x50] 
0058d713  push ecx 
0058d714  lea edx, [ebp - 0x40] 
0058d717  push edx 
0058d718  push 2 
0058d71a  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058d720  mov eax, dword ptr [edi] 
0058d722  add esp, 0xc 
0058d725  push edi 
0058d726  call dword ptr [eax + 0x318] 
0058d72c  push eax 
0058d72d  lea ecx, [ebp - 0x28] 
0058d730  push ecx 
0058d731  call esi 
0058d733  mov ebx, eax 
0058d735  mov edx, dword ptr [ebx] 
0058d737  lea eax, [ebp - 0x2c] 
0058d73a  push eax 
0058d73b  push 2 
0058d73d  push ebx 
0058d73e  call dword ptr [edx + 0x40] 
0058d741  test eax, eax 
0058d743  jge 0x58d754 
0058d745  push 0x40 
0058d747  push 0x40dadc 
0058d74c  push ebx 
0058d74d  push eax 
0058d74e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058d754  mov ecx, dword ptr [ebp - 0x2c] 
0058d757  mov edx, dword ptr [edi] 
0058d759  push 0x40c928 
0058d75e  push 0 
0058d760  push 4 
0058d762  push edi 
0058d763  mov dword ptr [ebp - 0x8c], ecx 
0058d769  call dword ptr [edx + 0x344] 
0058d76f  push eax 
0058d770  lea eax, [ebp - 0x18] 
0058d773  push eax 
0058d774  call esi 
0058d776  push eax 
0058d777  lea ecx, [ebp - 0x40] 
0058d77a  push ecx 
0058d77b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058d781  add esp, 0x10 
0058d784  push eax 
0058d785  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058d78b  push eax 
0058d78c  lea edx, [ebp - 0x1c] 
0058d78f  push edx 
0058d790  call esi 
0058d792  lea ecx, [ebp - 0x20] 
0058d795  push ecx 
0058d796  lea edx, [ebp - 0x50] 
0058d799  mov ebx, eax 
0058d79b  push edx 
0058d79c  mov dword ptr [ebp - 0x48], 1 
0058d7a3  mov dword ptr [ebp - 0x50], 2 
0058d7aa  mov eax, dword ptr [ebx] 
0058d7ac  push ebx 
0058d7ad  call dword ptr [eax + 0x24] 
0058d7b0  test eax, eax 
0058d7b2  jge 0x58d7c3 
0058d7b4  push 0x24 
0058d7b6  push 0x40c928 
0058d7bb  push ebx 
0058d7bc  push eax 
0058d7bd  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058d7c3  mov eax, dword ptr [ebp - 0x20] 
0058d7c6  mov ecx, dword ptr [eax] 
0058d7c8  lea edx, [ebp - 0x24] 
0058d7cb  push edx 
0058d7cc  push eax 
0058d7cd  mov ebx, eax 
0058d7cf  call dword ptr [ecx + 0x34] 
0058d7d2  test eax, eax 
0058d7d4  jge 0x58d7e5 
0058d7d6  push 0x34 
0058d7d8  push 0x40c970 
0058d7dd  push ebx 
0058d7de  push eax 
0058d7df  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058d7e5  mov eax, dword ptr [ebp - 0x24] 
0058d7e8  mov ecx, dword ptr [ebp - 0x8c] 
0058d7ee  push eax 
0058d7ef  lea edx, [ebp - 0x30] 
0058d7f2  mov dword ptr [ebp - 0x24], 0 
0058d7f9  mov ebx, dword ptr [ecx] 
0058d7fb  push edx 
0058d7fc  call esi 
0058d7fe  push eax 
0058d7ff  mov dword ptr [ebp - 0xdc], ebx 
0058d805  mov ebx, dword ptr [ebp - 0x8c] 
0058d80b  mov eax, dword ptr [ebp - 0xdc] 
0058d811  push ebx 
0058d812  call dword ptr [eax + 0x5c] 
0058d815  test eax, eax 
0058d817  jge 0x58d828 
0058d819  push 0x5c 
0058d81b  push 0x40c980 
0058d820  push ebx 
0058d821  push eax 
0058d822  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058d828  lea ecx, [ebp - 0x2c] 
0058d82b  push ecx 
0058d82c  lea edx, [ebp - 0x30] 
0058d82f  push edx 
0058d830  lea eax, [ebp - 0x28] 
0058d833  push eax 
0058d834  lea ecx, [ebp - 0x20] 
0058d837  push ecx 
0058d838  lea edx, [ebp - 0x1c] 
0058d83b  push edx 
0058d83c  lea eax, [ebp - 0x18] 
0058d83f  push eax 
0058d840  push 6 
0058d842  call dword ptr [0x5ea300] __vbaFreeObjList
0058d848  add esp, 0x1c 
0058d84b  lea ecx, [ebp - 0x50] 
0058d84e  push ecx 
0058d84f  lea edx, [ebp - 0x40] 
0058d852  push edx 
0058d853  push 2 
0058d855  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058d85b  mov eax, dword ptr [edi] 
0058d85d  add esp, 0xc 
0058d860  push edi 
0058d861  call dword ptr [eax + 0x318] 
0058d867  push eax 
0058d868  lea ecx, [ebp - 0x28] 
0058d86b  push ecx 
0058d86c  call esi 
0058d86e  mov ebx, eax 
0058d870  mov edx, dword ptr [ebx] 
0058d872  lea eax, [ebp - 0x2c] 
0058d875  push eax 
0058d876  push 3 
0058d878  push ebx 
0058d879  call dword ptr [edx + 0x40] 
0058d87c  test eax, eax 
0058d87e  jge 0x58d88f 
0058d880  push 0x40 
0058d882  push 0x40dadc 
0058d887  push ebx 
0058d888  push eax 
0058d889  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058d88f  mov ecx, dword ptr [ebp - 0x2c] 
0058d892  mov edx, dword ptr [edi] 
0058d894  push 0x40c928 
0058d899  push 0 
0058d89b  push 4 
0058d89d  push edi 
0058d89e  mov dword ptr [ebp - 0x8c], ecx 
0058d8a4  call dword ptr [edx + 0x344] 
0058d8aa  push eax 
0058d8ab  lea eax, [ebp - 0x18] 
0058d8ae  push eax 
0058d8af  call esi 
0058d8b1  push eax 
0058d8b2  lea ecx, [ebp - 0x40] 
0058d8b5  push ecx 
0058d8b6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058d8bc  add esp, 0x10 
0058d8bf  push eax 
0058d8c0  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058d8c6  push eax 
0058d8c7  lea edx, [ebp - 0x1c] 
0058d8ca  push edx 
0058d8cb  call esi 
0058d8cd  lea ecx, [ebp - 0x20] 
0058d8d0  push ecx 
0058d8d1  lea edx, [ebp - 0x50] 
0058d8d4  mov ebx, eax 
0058d8d6  push edx 
0058d8d7  mov dword ptr [ebp - 0x48], 1 
0058d8de  mov dword ptr [ebp - 0x50], 2 
0058d8e5  mov eax, dword ptr [ebx] 
0058d8e7  push ebx 
0058d8e8  call dword ptr [eax + 0x24] 
0058d8eb  test eax, eax 
0058d8ed  jge 0x58d8fe 
0058d8ef  push 0x24 
0058d8f1  push 0x40c928 
0058d8f6  push ebx 
0058d8f7  push eax 
0058d8f8  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058d8fe  mov eax, dword ptr [ebp - 0x20] 
0058d901  mov ecx, dword ptr [eax] 
0058d903  lea edx, [ebp - 0x24] 
0058d906  push edx 
0058d907  push eax 
0058d908  mov ebx, eax 
0058d90a  call dword ptr [ecx + 0x34] 
0058d90d  test eax, eax 
0058d90f  jge 0x58d920 
0058d911  push 0x34 
0058d913  push 0x40c970 
0058d918  push ebx 
0058d919  push eax 
0058d91a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058d920  mov eax, dword ptr [ebp - 0x24] 
0058d923  mov ecx, dword ptr [ebp - 0x8c] 
0058d929  push eax 
0058d92a  lea edx, [ebp - 0x30] 
0058d92d  mov dword ptr [ebp - 0x24], 0 
0058d934  mov ebx, dword ptr [ecx] 
0058d936  push edx 
0058d937  call esi 
0058d939  push eax 
0058d93a  mov dword ptr [ebp - 0xe0], ebx 
0058d940  mov ebx, dword ptr [ebp - 0x8c] 
0058d946  mov eax, dword ptr [ebp - 0xe0] 
0058d94c  push ebx 
0058d94d  call dword ptr [eax + 0x5c] 
0058d950  test eax, eax 
0058d952  jge 0x58d963 
0058d954  push 0x5c 
0058d956  push 0x40c980 
0058d95b  push ebx 
0058d95c  push eax 
0058d95d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058d963  lea ecx, [ebp - 0x2c] 
0058d966  push ecx 
0058d967  lea edx, [ebp - 0x30] 
0058d96a  push edx 
0058d96b  lea eax, [ebp - 0x28] 
0058d96e  push eax 
0058d96f  lea ecx, [ebp - 0x20] 
0058d972  push ecx 
0058d973  lea edx, [ebp - 0x1c] 
0058d976  push edx 
0058d977  lea eax, [ebp - 0x18] 
0058d97a  push eax 
0058d97b  push 6 
0058d97d  call dword ptr [0x5ea300] __vbaFreeObjList
0058d983  add esp, 0x1c 
0058d986  lea ecx, [ebp - 0x50] 
0058d989  push ecx 
0058d98a  lea edx, [ebp - 0x40] 
0058d98d  push edx 
0058d98e  push 2 
0058d990  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058d996  mov eax, dword ptr [edi] 
0058d998  add esp, 0xc 
0058d99b  push edi 
0058d99c  call dword ptr [eax + 0x318] 
0058d9a2  push eax 
0058d9a3  lea ecx, [ebp - 0x28] 
0058d9a6  push ecx 
0058d9a7  call esi 
0058d9a9  mov ebx, eax 
0058d9ab  mov edx, dword ptr [ebx] 
0058d9ad  lea eax, [ebp - 0x2c] 
0058d9b0  push eax 
0058d9b1  push 4 
0058d9b3  push ebx 
0058d9b4  call dword ptr [edx + 0x40] 
0058d9b7  test eax, eax 
0058d9b9  jge 0x58d9ca 
0058d9bb  push 0x40 
0058d9bd  push 0x40dadc 
0058d9c2  push ebx 
0058d9c3  push eax 
0058d9c4  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058d9ca  mov ecx, dword ptr [ebp - 0x2c] 
0058d9cd  mov edx, dword ptr [edi] 
0058d9cf  push 0x40c928 
0058d9d4  push 0 
0058d9d6  push 4 
0058d9d8  push edi 
0058d9d9  mov dword ptr [ebp - 0x8c], ecx 
0058d9df  call dword ptr [edx + 0x344] 
0058d9e5  push eax 
0058d9e6  lea eax, [ebp - 0x18] 
0058d9e9  push eax 
0058d9ea  call esi 
0058d9ec  push eax 
0058d9ed  lea ecx, [ebp - 0x40] 
0058d9f0  push ecx 
0058d9f1  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058d9f7  add esp, 0x10 
0058d9fa  push eax 
0058d9fb  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058da01  push eax 
0058da02  lea edx, [ebp - 0x1c] 
0058da05  push edx 
0058da06  call esi 
0058da08  lea ecx, [ebp - 0x20] 
0058da0b  push ecx 
0058da0c  lea edx, [ebp - 0x50] 
0058da0f  mov ebx, eax 
0058da11  push edx 
0058da12  mov dword ptr [ebp - 0x48], 1 
0058da19  mov dword ptr [ebp - 0x50], 2 
0058da20  mov eax, dword ptr [ebx] 
0058da22  push ebx 
0058da23  call dword ptr [eax + 0x24] 
0058da26  test eax, eax 
0058da28  jge 0x58da39 
0058da2a  push 0x24 
0058da2c  push 0x40c928 
0058da31  push ebx 
0058da32  push eax 
0058da33  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058da39  mov eax, dword ptr [ebp - 0x20] 
0058da3c  mov ecx, dword ptr [eax] 
0058da3e  lea edx, [ebp - 0x24] 
0058da41  push edx 
0058da42  push eax 
0058da43  mov ebx, eax 
0058da45  call dword ptr [ecx + 0x34] 
0058da48  test eax, eax 
0058da4a  jge 0x58da5b 
0058da4c  push 0x34 
0058da4e  push 0x40c970 
0058da53  push ebx 
0058da54  push eax 
0058da55  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058da5b  mov eax, dword ptr [ebp - 0x24] 
0058da5e  mov ecx, dword ptr [ebp - 0x8c] 
0058da64  push eax 
0058da65  lea edx, [ebp - 0x30] 
0058da68  mov dword ptr [ebp - 0x24], 0 
0058da6f  mov ebx, dword ptr [ecx] 
0058da71  push edx 
0058da72  call esi 
0058da74  push eax 
0058da75  mov dword ptr [ebp - 0xe4], ebx 
0058da7b  mov ebx, dword ptr [ebp - 0x8c] 
0058da81  mov eax, dword ptr [ebp - 0xe4] 
0058da87  push ebx 
0058da88  call dword ptr [eax + 0x5c] 
0058da8b  test eax, eax 
0058da8d  jge 0x58da9e 
0058da8f  push 0x5c 
0058da91  push 0x40c980 
0058da96  push ebx 
0058da97  push eax 
0058da98  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058da9e  lea ecx, [ebp - 0x2c] 
0058daa1  push ecx 
0058daa2  lea edx, [ebp - 0x30] 
0058daa5  push edx 
0058daa6  lea eax, [ebp - 0x28] 
0058daa9  push eax 
0058daaa  lea ecx, [ebp - 0x20] 
0058daad  push ecx 
0058daae  lea edx, [ebp - 0x1c] 
0058dab1  push edx 
0058dab2  lea eax, [ebp - 0x18] 
0058dab5  push eax 
0058dab6  push 6 
0058dab8  call dword ptr [0x5ea300] __vbaFreeObjList
0058dabe  add esp, 0x1c 
0058dac1  lea ecx, [ebp - 0x50] 
0058dac4  push ecx 
0058dac5  lea edx, [ebp - 0x40] 
0058dac8  push edx 
0058dac9  push 2 
0058dacb  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058dad1  mov eax, dword ptr [0x5e0588] 
0058dad6  add esp, 0xc 
0058dad9  test eax, eax 
0058dadb  jne 0x58daed 
0058dadd  push 0x5e0588 
0058dae2  push 0x4090f8 
0058dae7  call dword ptr [0x5ea460] __vbaNew2
0058daed  mov ebx, dword ptr [0x5e0588] 
0058daf3  mov eax, dword ptr [ebx] 
0058daf5  lea ecx, [ebp - 0x40] 
0058daf8  push ecx 
0058daf9  push ebx 
0058dafa  call dword ptr [eax + 0x754] 
0058db00  test eax, eax 
0058db02  jge 0x58db16 
0058db04  push 0x754 
0058db09  push 0x40cc9c 
0058db0e  push ebx 
0058db0f  push eax 
0058db10  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058db16  lea edx, [ebp - 0x40] 
0058db19  push edx 
0058db1a  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058db20  mov dword ptr [ebp - 0x48], eax 
0058db23  mov eax, 8 
0058db28  mov dword ptr [ebp - 0x50], eax 
0058db2b  mov dword ptr [ebp - 0x70], eax 
0058db2e  mov eax, dword ptr [0x5e0588] 
0058db33  test eax, eax 
0058db35  mov ebx, 0x40ff58 
0058db3a  jne 0x58db51 
0058db3c  push 0x5e0588 
0058db41  push 0x4090f8 
0058db46  call dword ptr [0x5ea460] __vbaNew2
0058db4c  mov eax, dword ptr [0x5e0588] 
0058db51  mov edx, dword ptr [ebp - 0x50] 
0058db54  sub esp, 0x10 
0058db57  mov ecx, esp 
0058db59  mov dword ptr [ecx], edx 
0058db5b  mov edx, dword ptr [ebp - 0x4c] 
0058db5e  mov dword ptr [ecx + 4], edx 
0058db61  mov edx, dword ptr [ebp - 0x48] 
0058db64  mov dword ptr [ecx + 8], edx 
0058db67  mov edx, dword ptr [ebp - 0x44] 
0058db6a  mov dword ptr [ecx + 0xc], edx 
0058db6d  mov edx, dword ptr [ebp - 0x70] 
0058db70  sub esp, 0x10 
0058db73  mov ecx, esp 
0058db75  mov dword ptr [ecx], edx 
0058db77  mov edx, dword ptr [ebp - 0x6c] 
0058db7a  mov dword ptr [ecx + 4], edx 
0058db7d  mov edx, dword ptr [ebp - 0x64] 
0058db80  push 2 
0058db82  mov dword ptr [ecx + 8], ebx 
0058db85  push 0x22 
0058db87  mov dword ptr [ecx + 0xc], edx 
0058db8a  mov ecx, dword ptr [eax] 
0058db8c  push eax 
0058db8d  call dword ptr [ecx + 0x34c] 
0058db93  push eax 
0058db94  lea edx, [ebp - 0x18] 
0058db97  push edx 
0058db98  call esi 
0058db9a  mov ebx, dword ptr [0x5ea3e4] 
0058dba0  push eax 
0058dba1  lea eax, [ebp - 0x60] 
0058dba4  push eax 
0058dba5  call ebx 
0058dba7  add esp, 0x30 
0058dbaa  push eax 
0058dbab  call dword ptr [0x5ea37c] __vbaBoolVar
0058dbb1  lea ecx, [ebp - 0x18] 
0058dbb4  mov dword ptr [ebp - 0x94], eax 
0058dbba  call dword ptr [0x5ea514] __vbaFreeObj
0058dbc0  lea ecx, [ebp - 0x60] 
0058dbc3  push ecx 
0058dbc4  lea edx, [ebp - 0x50] 
0058dbc7  push edx 
0058dbc8  lea eax, [ebp - 0x40] 
0058dbcb  push eax 
0058dbcc  push 3 
0058dbce  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058dbd4  movsx eax, word ptr [ebp - 0x94] 
0058dbdb  add esp, 0x10 
0058dbde  cmp eax, -1 
0058dbe1  je 0x58de2c 
0058dbe7  test eax, eax 
0058dbe9  jne 0x58e0ab 
0058dbef  mov ecx, dword ptr [edi] 
0058dbf1  push edi 
0058dbf2  call dword ptr [ecx + 0x318] 
0058dbf8  push eax 
0058dbf9  lea edx, [ebp - 0x28] 
0058dbfc  push edx 
0058dbfd  call esi 
0058dbff  mov ecx, dword ptr [eax] 
0058dc01  lea edx, [ebp - 0x2c] 
0058dc04  push edx 
0058dc05  push 0 
0058dc07  push eax 
0058dc08  mov dword ptr [ebp - 0x84], eax 
0058dc0e  call dword ptr [ecx + 0x40] 
0058dc11  test eax, eax 
0058dc13  jge 0x58dc2a 
0058dc15  mov ecx, dword ptr [ebp - 0x84] 
0058dc1b  push 0x40 
0058dc1d  push 0x40dadc 
0058dc22  push ecx 
0058dc23  push eax 
0058dc24  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058dc2a  mov edx, dword ptr [ebp - 0x2c] 
0058dc2d  mov eax, dword ptr [edi] 
0058dc2f  push 0x40c928 
0058dc34  push 0 
0058dc36  push 4 
0058dc38  push edi 
0058dc39  mov dword ptr [ebp - 0x8c], edx 
0058dc3f  call dword ptr [eax + 0x344] 
0058dc45  push eax 
0058dc46  lea ecx, [ebp - 0x18] 
0058dc49  push ecx 
0058dc4a  call esi 
0058dc4c  push eax 
0058dc4d  lea edx, [ebp - 0x40] 
0058dc50  push edx 
0058dc51  call ebx 
0058dc53  add esp, 0x10 
0058dc56  push eax 
0058dc57  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058dc5d  push eax 
0058dc5e  lea eax, [ebp - 0x1c] 
0058dc61  push eax 
0058dc62  call esi 
0058dc64  mov ebx, eax 
0058dc66  mov eax, 2 
0058dc6b  mov dword ptr [ebp - 0x48], eax 
0058dc6e  mov dword ptr [ebp - 0x50], eax 
0058dc71  mov ecx, dword ptr [ebx] 
0058dc73  lea edx, [ebp - 0x20] 
0058dc76  push edx 
0058dc77  lea eax, [ebp - 0x50] 
0058dc7a  push eax 
0058dc7b  push ebx 
0058dc7c  call dword ptr [ecx + 0x24] 
0058dc7f  test eax, eax 
0058dc81  jge 0x58dc92 
0058dc83  push 0x24 
0058dc85  push 0x40c928 
0058dc8a  push ebx 
0058dc8b  push eax 
0058dc8c  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058dc92  mov eax, dword ptr [ebp - 0x20] 
0058dc95  mov ecx, dword ptr [eax] 
0058dc97  lea edx, [ebp - 0x24] 
0058dc9a  push edx 
0058dc9b  push eax 
0058dc9c  mov ebx, eax 
0058dc9e  call dword ptr [ecx + 0x34] 
0058dca1  test eax, eax 
0058dca3  jge 0x58dcb4 
0058dca5  push 0x34 
0058dca7  push 0x40c970 
0058dcac  push ebx 
0058dcad  push eax 
0058dcae  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058dcb4  mov eax, dword ptr [ebp - 0x24] 
0058dcb7  mov ecx, dword ptr [ebp - 0x8c] 
0058dcbd  push eax 
0058dcbe  lea edx, [ebp - 0x30] 
0058dcc1  mov dword ptr [ebp - 0x24], 0 
0058dcc8  mov ebx, dword ptr [ecx] 
0058dcca  push edx 
0058dccb  call esi 
0058dccd  push eax 
0058dcce  mov dword ptr [ebp - 0xe8], ebx 
0058dcd4  mov ebx, dword ptr [ebp - 0x8c] 
0058dcda  mov eax, dword ptr [ebp - 0xe8] 
0058dce0  push ebx 
0058dce1  call dword ptr [eax + 0x5c] 
0058dce4  test eax, eax 
0058dce6  jge 0x58dcf7 
0058dce8  push 0x5c 
0058dcea  push 0x40c980 
0058dcef  push ebx 
0058dcf0  push eax 
0058dcf1  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058dcf7  lea ecx, [ebp - 0x2c] 
0058dcfa  push ecx 
0058dcfb  lea edx, [ebp - 0x30] 
0058dcfe  push edx 
0058dcff  lea eax, [ebp - 0x28] 
0058dd02  push eax 
0058dd03  lea ecx, [ebp - 0x20] 
0058dd06  push ecx 
0058dd07  lea edx, [ebp - 0x1c] 
0058dd0a  push edx 
0058dd0b  lea eax, [ebp - 0x18] 
0058dd0e  push eax 
0058dd0f  push 6 
0058dd11  call dword ptr [0x5ea300] __vbaFreeObjList
0058dd17  add esp, 0x1c 
0058dd1a  lea ecx, [ebp - 0x50] 
0058dd1d  push ecx 
0058dd1e  lea edx, [ebp - 0x40] 
0058dd21  push edx 
0058dd22  push 2 
0058dd24  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058dd2a  mov eax, dword ptr [edi] 
0058dd2c  add esp, 0xc 
0058dd2f  push edi 
0058dd30  call dword ptr [eax + 0x318] 
0058dd36  push eax 
0058dd37  lea ecx, [ebp - 0x28] 
0058dd3a  push ecx 
0058dd3b  call esi 
0058dd3d  mov ebx, eax 
0058dd3f  mov edx, dword ptr [ebx] 
0058dd41  lea eax, [ebp - 0x2c] 
0058dd44  push eax 
0058dd45  push 1 
0058dd47  push ebx 
0058dd48  call dword ptr [edx + 0x40] 
0058dd4b  test eax, eax 
0058dd4d  jge 0x58dd5e 
0058dd4f  push 0x40 
0058dd51  push 0x40dadc 
0058dd56  push ebx 
0058dd57  push eax 
0058dd58  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058dd5e  mov ecx, dword ptr [ebp - 0x2c] 
0058dd61  mov edx, dword ptr [edi] 
0058dd63  push 0x40c928 
0058dd68  push 0 
0058dd6a  push 4 
0058dd6c  push edi 
0058dd6d  mov dword ptr [ebp - 0x8c], ecx 
0058dd73  call dword ptr [edx + 0x344] 
0058dd79  push eax 
0058dd7a  lea eax, [ebp - 0x18] 
0058dd7d  push eax 
0058dd7e  call esi 
0058dd80  push eax 
0058dd81  lea ecx, [ebp - 0x40] 
0058dd84  push ecx 
0058dd85  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058dd8b  add esp, 0x10 
0058dd8e  push eax 
0058dd8f  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058dd95  push eax 
0058dd96  lea edx, [ebp - 0x1c] 
0058dd99  push edx 
0058dd9a  call esi 
0058dd9c  lea ecx, [ebp - 0x20] 
0058dd9f  push ecx 
0058dda0  lea edx, [ebp - 0x50] 
0058dda3  mov ebx, eax 
0058dda5  push edx 
0058dda6  mov dword ptr [ebp - 0x48], 1 
0058ddad  mov dword ptr [ebp - 0x50], 2 
0058ddb4  mov eax, dword ptr [ebx] 
0058ddb6  push ebx 
0058ddb7  call dword ptr [eax + 0x24] 
0058ddba  test eax, eax 
0058ddbc  jge 0x58ddcd 
0058ddbe  push 0x24 
0058ddc0  push 0x40c928 
0058ddc5  push ebx 
0058ddc6  push eax 
0058ddc7  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058ddcd  mov eax, dword ptr [ebp - 0x20] 
0058ddd0  mov ecx, dword ptr [eax] 
0058ddd2  lea edx, [ebp - 0x24] 
0058ddd5  push edx 
0058ddd6  push eax 
0058ddd7  mov ebx, eax 
0058ddd9  call dword ptr [ecx + 0x34] 
0058dddc  test eax, eax 
0058ddde  jge 0x58ddef 
0058dde0  push 0x34 
0058dde2  push 0x40c970 
0058dde7  push ebx 
0058dde8  push eax 
0058dde9  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058ddef  mov eax, dword ptr [ebp - 0x24] 
0058ddf2  mov ecx, dword ptr [ebp - 0x8c] 
0058ddf8  push eax 
0058ddf9  lea edx, [ebp - 0x30] 
0058ddfc  mov dword ptr [ebp - 0x24], 0 
0058de03  mov ebx, dword ptr [ecx] 
0058de05  push edx 
0058de06  call esi 
0058de08  push eax 
0058de09  mov dword ptr [ebp - 0xec], ebx 
0058de0f  mov ebx, dword ptr [ebp - 0x8c] 
0058de15  mov eax, dword ptr [ebp - 0xec] 
0058de1b  push ebx 
0058de1c  call dword ptr [eax + 0x5c] 
0058de1f  test eax, eax 
0058de21  jge 0x58e06f 
0058de27  jmp 0x58e060 
0058de2c  mov eax, dword ptr [edi] 
0058de2e  push edi 
0058de2f  call dword ptr [eax + 0x318] 
0058de35  push eax 
0058de36  lea ecx, [ebp - 0x28] 
0058de39  push ecx 
0058de3a  call esi 
0058de3c  mov edx, dword ptr [eax] 
0058de3e  lea ecx, [ebp - 0x2c] 
0058de41  push ecx 
0058de42  push 0 
0058de44  push eax 
0058de45  mov dword ptr [ebp - 0x84], eax 
0058de4b  call dword ptr [edx + 0x40] 
0058de4e  test eax, eax 
0058de50  jge 0x58de67 
0058de52  mov edx, dword ptr [ebp - 0x84] 
0058de58  push 0x40 
0058de5a  push 0x40dadc 
0058de5f  push edx 
0058de60  push eax 
0058de61  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058de67  mov eax, dword ptr [ebp - 0x2c] 
0058de6a  mov ecx, dword ptr [edi] 
0058de6c  push 0x40c928 
0058de71  push 0 
0058de73  push 4 
0058de75  push edi 
0058de76  mov dword ptr [ebp - 0x8c], eax 
0058de7c  call dword ptr [ecx + 0x344] 
0058de82  push eax 
0058de83  lea edx, [ebp - 0x18] 
0058de86  push edx 
0058de87  call esi 
0058de89  push eax 
0058de8a  lea eax, [ebp - 0x40] 
0058de8d  push eax 
0058de8e  call ebx 
0058de90  add esp, 0x10 
0058de93  push eax 
0058de94  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058de9a  push eax 
0058de9b  lea ecx, [ebp - 0x1c] 
0058de9e  push ecx 
0058de9f  call esi 
0058dea1  mov ebx, eax 
0058dea3  lea eax, [ebp - 0x20] 
0058dea6  push eax 
0058dea7  lea ecx, [ebp - 0x50] 
0058deaa  push ecx 
0058deab  mov dword ptr [ebp - 0x48], 1 
0058deb2  mov dword ptr [ebp - 0x50], 2 
0058deb9  mov edx, dword ptr [ebx] 
0058debb  push ebx 
0058debc  call dword ptr [edx + 0x24] 
0058debf  test eax, eax 
0058dec1  jge 0x58ded2 
0058dec3  push 0x24 
0058dec5  push 0x40c928 
0058deca  push ebx 
0058decb  push eax 
0058decc  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058ded2  mov eax, dword ptr [ebp - 0x20] 
0058ded5  mov edx, dword ptr [eax] 
0058ded7  lea ecx, [ebp - 0x24] 
0058deda  push ecx 
0058dedb  push eax 
0058dedc  mov ebx, eax 
0058dede  call dword ptr [edx + 0x34] 
0058dee1  test eax, eax 
0058dee3  jge 0x58def4 
0058dee5  push 0x34 
0058dee7  push 0x40c970 
0058deec  push ebx 
0058deed  push eax 
0058deee  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058def4  mov eax, dword ptr [ebp - 0x24] 
0058def7  mov edx, dword ptr [ebp - 0x8c] 
0058defd  push eax 
0058defe  lea eax, [ebp - 0x30] 
0058df01  mov dword ptr [ebp - 0x24], 0 
0058df08  mov ebx, dword ptr [edx] 
0058df0a  push eax 
0058df0b  call esi 
0058df0d  mov dword ptr [ebp - 0xf0], ebx 
0058df13  mov ebx, dword ptr [ebp - 0x8c] 
0058df19  mov ecx, dword ptr [ebp - 0xf0] 
0058df1f  push eax 
0058df20  push ebx 
0058df21  call dword ptr [ecx + 0x5c] 
0058df24  test eax, eax 
0058df26  jge 0x58df37 
0058df28  push 0x5c 
0058df2a  push 0x40c980 
0058df2f  push ebx 
0058df30  push eax 
0058df31  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058df37  lea edx, [ebp - 0x2c] 
0058df3a  push edx 
0058df3b  lea eax, [ebp - 0x30] 
0058df3e  push eax 
0058df3f  lea ecx, [ebp - 0x28] 
0058df42  push ecx 
0058df43  lea edx, [ebp - 0x20] 
0058df46  push edx 
0058df47  lea eax, [ebp - 0x1c] 
0058df4a  push eax 
0058df4b  lea ecx, [ebp - 0x18] 
0058df4e  push ecx 
0058df4f  push 6 
0058df51  call dword ptr [0x5ea300] __vbaFreeObjList
0058df57  add esp, 0x1c 
0058df5a  lea edx, [ebp - 0x50] 
0058df5d  push edx 
0058df5e  lea eax, [ebp - 0x40] 
0058df61  push eax 
0058df62  push 2 
0058df64  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058df6a  mov ecx, dword ptr [edi] 
0058df6c  add esp, 0xc 
0058df6f  push edi 
0058df70  call dword ptr [ecx + 0x318] 
0058df76  push eax 
0058df77  lea edx, [ebp - 0x28] 
0058df7a  push edx 
0058df7b  call esi 
0058df7d  lea ecx, [ebp - 0x2c] 
0058df80  push ecx 
0058df81  mov ebx, eax 
0058df83  mov eax, dword ptr [ebx] 
0058df85  push 1 
0058df87  push ebx 
0058df88  call dword ptr [eax + 0x40] 
0058df8b  test eax, eax 
0058df8d  jge 0x58df9e 
0058df8f  push 0x40 
0058df91  push 0x40dadc 
0058df96  push ebx 
0058df97  push eax 
0058df98  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058df9e  mov edx, dword ptr [ebp - 0x2c] 
0058dfa1  mov eax, dword ptr [edi] 
0058dfa3  push 0x40c928 
0058dfa8  push 0 
0058dfaa  push 4 
0058dfac  push edi 
0058dfad  mov dword ptr [ebp - 0x8c], edx 
0058dfb3  call dword ptr [eax + 0x344] 
0058dfb9  push eax 
0058dfba  lea ecx, [ebp - 0x18] 
0058dfbd  push ecx 
0058dfbe  call esi 
0058dfc0  push eax 
0058dfc1  lea edx, [ebp - 0x40] 
0058dfc4  push edx 
0058dfc5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058dfcb  add esp, 0x10 
0058dfce  push eax 
0058dfcf  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058dfd5  push eax 
0058dfd6  lea eax, [ebp - 0x1c] 
0058dfd9  push eax 
0058dfda  call esi 
0058dfdc  mov ebx, eax 
0058dfde  mov eax, 2 
0058dfe3  mov dword ptr [ebp - 0x48], eax 
0058dfe6  mov dword ptr [ebp - 0x50], eax 
0058dfe9  mov ecx, dword ptr [ebx] 
0058dfeb  lea edx, [ebp - 0x20] 
0058dfee  push edx 
0058dfef  lea eax, [ebp - 0x50] 
0058dff2  push eax 
0058dff3  push ebx 
0058dff4  call dword ptr [ecx + 0x24] 
0058dff7  test eax, eax 
0058dff9  jge 0x58e00a 
0058dffb  push 0x24 
0058dffd  push 0x40c928 
0058e002  push ebx 
0058e003  push eax 
0058e004  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058e00a  mov eax, dword ptr [ebp - 0x20] 
0058e00d  mov ecx, dword ptr [eax] 
0058e00f  lea edx, [ebp - 0x24] 
0058e012  push edx 
0058e013  push eax 
0058e014  mov ebx, eax 
0058e016  call dword ptr [ecx + 0x34] 
0058e019  test eax, eax 
0058e01b  jge 0x58e02c 
0058e01d  push 0x34 
0058e01f  push 0x40c970 
0058e024  push ebx 
0058e025  push eax 
0058e026  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058e02c  mov eax, dword ptr [ebp - 0x24] 
0058e02f  mov ecx, dword ptr [ebp - 0x8c] 
0058e035  push eax 
0058e036  lea edx, [ebp - 0x30] 
0058e039  mov dword ptr [ebp - 0x24], 0 
0058e040  mov ebx, dword ptr [ecx] 
0058e042  push edx 
0058e043  call esi 
0058e045  push eax 
0058e046  mov dword ptr [ebp - 0xf4], ebx 
0058e04c  mov ebx, dword ptr [ebp - 0x8c] 
0058e052  mov eax, dword ptr [ebp - 0xf4] 
0058e058  push ebx 
0058e059  call dword ptr [eax + 0x5c] 
0058e05c  test eax, eax 
0058e05e  jge 0x58e06f 
0058e060  push 0x5c 
0058e062  push 0x40c980 
0058e067  push ebx 
0058e068  push eax 
0058e069  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058e06f  lea ecx, [ebp - 0x2c] 
0058e072  push ecx 
0058e073  lea edx, [ebp - 0x30] 
0058e076  push edx 
0058e077  lea eax, [ebp - 0x28] 
0058e07a  push eax 
0058e07b  lea ecx, [ebp - 0x20] 
0058e07e  push ecx 
0058e07f  lea edx, [ebp - 0x1c] 
0058e082  push edx 
0058e083  lea eax, [ebp - 0x18] 
0058e086  push eax 
0058e087  push 6 
0058e089  call dword ptr [0x5ea300] __vbaFreeObjList
0058e08f  add esp, 0x1c 
0058e092  lea ecx, [ebp - 0x50] 
0058e095  push ecx 
0058e096  lea edx, [ebp - 0x40] 
0058e099  push edx 
0058e09a  push 2 
0058e09c  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058e0a2  mov ebx, dword ptr [0x5ea3e4] 
0058e0a8  add esp, 0xc 
0058e0ab  mov eax, dword ptr [0x5e0588] 
0058e0b0  test eax, eax 
0058e0b2  jne 0x58e0c4 
0058e0b4  push 0x5e0588 
0058e0b9  push 0x4090f8 
0058e0be  call dword ptr [0x5ea460] __vbaNew2
0058e0c4  mov eax, dword ptr [0x5e0588] 
0058e0c9  mov ecx, dword ptr [eax] 
0058e0cb  lea edx, [ebp - 0x40] 
0058e0ce  push edx 
0058e0cf  push eax 
0058e0d0  mov dword ptr [ebp - 0x74], eax 
0058e0d3  call dword ptr [ecx + 0x754] 
0058e0d9  test eax, eax 
0058e0db  jge 0x58e0f2 
0058e0dd  mov ecx, dword ptr [ebp - 0x74] 
0058e0e0  push 0x754 
0058e0e5  push 0x40cc9c 
0058e0ea  push ecx 
0058e0eb  push eax 
0058e0ec  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058e0f2  lea edx, [ebp - 0x40] 
0058e0f5  push edx 
0058e0f6  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058e0fc  mov dword ptr [ebp - 0x48], eax 
0058e0ff  mov eax, 8 
0058e104  mov dword ptr [ebp - 0x50], eax 
0058e107  mov dword ptr [ebp - 0x70], eax 
0058e10a  mov eax, dword ptr [0x5e0588] 
0058e10f  test eax, eax 
0058e111  jne 0x58e128 
0058e113  push 0x5e0588 
0058e118  push 0x4090f8 
0058e11d  call dword ptr [0x5ea460] __vbaNew2
0058e123  mov eax, dword ptr [0x5e0588] 
0058e128  mov edx, dword ptr [ebp - 0x50] 
0058e12b  sub esp, 0x10 
0058e12e  mov ecx, esp 
0058e130  mov dword ptr [ecx], edx 
0058e132  mov edx, dword ptr [ebp - 0x4c] 
0058e135  mov dword ptr [ecx + 4], edx 
0058e138  mov edx, dword ptr [ebp - 0x48] 
0058e13b  mov dword ptr [ecx + 8], edx 
0058e13e  mov edx, dword ptr [ebp - 0x44] 
0058e141  mov dword ptr [ecx + 0xc], edx 
0058e144  mov ecx, dword ptr [ebp - 0x70] 
0058e147  sub esp, 0x10 
0058e14a  mov edx, esp 
0058e14c  mov dword ptr [edx], ecx 
0058e14e  mov ecx, dword ptr [ebp - 0x6c] 
0058e151  mov dword ptr [edx + 4], ecx 
0058e154  mov ecx, 0x40ff38 
0058e159  mov dword ptr [edx + 8], ecx 
0058e15c  mov ecx, dword ptr [ebp - 0x64] 
0058e15f  push 2 
0058e161  push 0x1c 
0058e163  mov dword ptr [edx + 0xc], ecx 
0058e166  mov edx, dword ptr [eax] 
0058e168  push eax 
0058e169  call dword ptr [edx + 0x34c] 
0058e16f  push eax 
0058e170  lea eax, [ebp - 0x18] 
0058e173  push eax 
0058e174  call esi 
0058e176  push eax 
0058e177  lea ecx, [ebp - 0x60] 
0058e17a  push ecx 
0058e17b  call ebx 
0058e17d  add esp, 0x30 
0058e180  push eax 
0058e181  call dword ptr [0x5ea4a0] __vbaI4Var
0058e187  lea ecx, [ebp - 0x18] 
0058e18a  mov dword ptr [ebp - 0x98], eax 
0058e190  call dword ptr [0x5ea514] __vbaFreeObj
0058e196  lea edx, [ebp - 0x60] 
0058e199  push edx 
0058e19a  lea eax, [ebp - 0x50] 
0058e19d  push eax 
0058e19e  lea ecx, [ebp - 0x40] 
0058e1a1  push ecx 
0058e1a2  push 3 
0058e1a4  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058e1aa  mov eax, dword ptr [ebp - 0x98] 
0058e1b0  add esp, 0x10 
0058e1b3  dec eax 
0058e1b4  je 0x58e434 
0058e1ba  dec eax 
0058e1bb  je 0x58e300 
0058e1c1  dec eax 
0058e1c2  jne 0x58e7ca 
0058e1c8  mov edx, dword ptr [edi] 
0058e1ca  push edi 
0058e1cb  call dword ptr [edx + 0x318] 
0058e1d1  push eax 
0058e1d2  lea eax, [ebp - 0x28] 
0058e1d5  push eax 
0058e1d6  call esi 
0058e1d8  mov ecx, dword ptr [eax] 
0058e1da  lea edx, [ebp - 0x2c] 
0058e1dd  push edx 
0058e1de  push 4 
0058e1e0  push eax 
0058e1e1  mov dword ptr [ebp - 0x84], eax 
0058e1e7  call dword ptr [ecx + 0x40] 
0058e1ea  test eax, eax 
0058e1ec  jge 0x58e203 
0058e1ee  mov ecx, dword ptr [ebp - 0x84] 
0058e1f4  push 0x40 
0058e1f6  push 0x40dadc 
0058e1fb  push ecx 
0058e1fc  push eax 
0058e1fd  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058e203  mov edx, dword ptr [ebp - 0x2c] 
0058e206  mov eax, dword ptr [edi] 
0058e208  push 0x40c928 
0058e20d  push 0 
0058e20f  push 4 
0058e211  push edi 
0058e212  mov dword ptr [ebp - 0x8c], edx 
0058e218  call dword ptr [eax + 0x344] 
0058e21e  push eax 
0058e21f  lea ecx, [ebp - 0x18] 
0058e222  push ecx 
0058e223  call esi 
0058e225  push eax 
0058e226  lea edx, [ebp - 0x40] 
0058e229  push edx 
0058e22a  call ebx 
0058e22c  add esp, 0x10 
0058e22f  push eax 
0058e230  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058e236  push eax 
0058e237  lea eax, [ebp - 0x1c] 
0058e23a  push eax 
0058e23b  call esi 
0058e23d  mov edi, eax 
0058e23f  mov eax, 2 
0058e244  mov dword ptr [ebp - 0x48], eax 
0058e247  mov dword ptr [ebp - 0x50], eax 
0058e24a  mov ecx, dword ptr [edi] 
0058e24c  lea edx, [ebp - 0x20] 
0058e24f  push edx 
0058e250  lea eax, [ebp - 0x50] 
0058e253  push eax 
0058e254  push edi 
0058e255  call dword ptr [ecx + 0x24] 
0058e258  test eax, eax 
0058e25a  jge 0x58e26f 
0058e25c  mov ebx, dword ptr [0x5ea324] 
0058e262  push 0x24 
0058e264  push 0x40c928 
0058e269  push edi 
0058e26a  push eax 
0058e26b  call ebx 
0058e26d  jmp 0x58e275 
0058e26f  mov ebx, dword ptr [0x5ea324] 
0058e275  mov eax, dword ptr [ebp - 0x20] 
0058e278  mov ecx, dword ptr [eax] 
0058e27a  lea edx, [ebp - 0x24] 
0058e27d  push edx 
0058e27e  push eax 
0058e27f  mov edi, eax 
0058e281  call dword ptr [ecx + 0x34] 
0058e284  test eax, eax 
0058e286  jge 0x58e293 
0058e288  push 0x34 
0058e28a  push 0x40c970 
0058e28f  push edi 
0058e290  push eax 
0058e291  call ebx 
0058e293  mov eax, dword ptr [ebp - 0x24] 
0058e296  mov edi, dword ptr [ebp - 0x8c] 
0058e29c  push eax 
0058e29d  mov dword ptr [ebp - 0x24], 0 
0058e2a4  mov edx, dword ptr [edi] 
0058e2a6  lea eax, [ebp - 0x30] 
0058e2a9  push eax 
0058e2aa  mov dword ptr [ebp - 0xf8], edx 
0058e2b0  call esi 
0058e2b2  mov ecx, dword ptr [ebp - 0xf8] 
0058e2b8  push eax 
0058e2b9  push edi 
0058e2ba  call dword ptr [ecx + 0x5c] 
0058e2bd  test eax, eax 
0058e2bf  jge 0x58e404 
0058e2c5  push 0x5c 
0058e2c7  push 0x40c980 
0058e2cc  push edi 
0058e2cd  push eax 
0058e2ce  call ebx 
0058e2d0  lea edx, [ebp - 0x2c] 
0058e2d3  push edx 
0058e2d4  lea eax, [ebp - 0x30] 
0058e2d7  push eax 
0058e2d8  lea ecx, [ebp - 0x28] 
0058e2db  push ecx 
0058e2dc  lea edx, [ebp - 0x20] 
0058e2df  push edx 
0058e2e0  lea eax, [ebp - 0x1c] 
0058e2e3  push eax 
0058e2e4  lea ecx, [ebp - 0x18] 
0058e2e7  push ecx 
0058e2e8  push 6 
0058e2ea  call dword ptr [0x5ea300] __vbaFreeObjList
0058e2f0  add esp, 0x1c 
0058e2f3  lea edx, [ebp - 0x50] 
0058e2f6  push edx 
0058e2f7  lea eax, [ebp - 0x40] 
0058e2fa  push eax 
0058e2fb  jmp 0x58e7bf 
0058e300  mov ecx, dword ptr [edi] 
0058e302  push edi 
0058e303  call dword ptr [ecx + 0x318] 
0058e309  push eax 
0058e30a  lea edx, [ebp - 0x28] 
0058e30d  push edx 
0058e30e  call esi 
0058e310  mov ecx, dword ptr [eax] 
0058e312  lea edx, [ebp - 0x2c] 
0058e315  push edx 
0058e316  push 3 
0058e318  push eax 
0058e319  mov dword ptr [ebp - 0x84], eax 
0058e31f  call dword ptr [ecx + 0x40] 
0058e322  test eax, eax 
0058e324  jge 0x58e33b 
0058e326  mov ecx, dword ptr [ebp - 0x84] 
0058e32c  push 0x40 
0058e32e  push 0x40dadc 
0058e333  push ecx 
0058e334  push eax 
0058e335  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058e33b  mov edx, dword ptr [ebp - 0x2c] 
0058e33e  mov eax, dword ptr [edi] 
0058e340  push 0x40c928 
0058e345  push 0 
0058e347  push 4 
0058e349  push edi 
0058e34a  mov dword ptr [ebp - 0x8c], edx 
0058e350  call dword ptr [eax + 0x344] 
0058e356  push eax 
0058e357  lea ecx, [ebp - 0x18] 
0058e35a  push ecx 
0058e35b  call esi 
0058e35d  push eax 
0058e35e  lea edx, [ebp - 0x40] 
0058e361  push edx 
0058e362  call ebx 
0058e364  add esp, 0x10 
0058e367  push eax 
0058e368  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058e36e  push eax 
0058e36f  lea eax, [ebp - 0x1c] 
0058e372  push eax 
0058e373  call esi 
0058e375  mov edi, eax 
0058e377  mov eax, 2 
0058e37c  mov dword ptr [ebp - 0x48], eax 
0058e37f  mov dword ptr [ebp - 0x50], eax 
0058e382  mov ecx, dword ptr [edi] 
0058e384  lea edx, [ebp - 0x20] 
0058e387  push edx 
0058e388  lea eax, [ebp - 0x50] 
0058e38b  push eax 
0058e38c  push edi 
0058e38d  call dword ptr [ecx + 0x24] 
0058e390  test eax, eax 
0058e392  jge 0x58e3a7 
0058e394  mov ebx, dword ptr [0x5ea324] 
0058e39a  push 0x24 
0058e39c  push 0x40c928 
0058e3a1  push edi 
0058e3a2  push eax 
0058e3a3  call ebx 
0058e3a5  jmp 0x58e3ad 
0058e3a7  mov ebx, dword ptr [0x5ea324] 
0058e3ad  mov eax, dword ptr [ebp - 0x20] 
0058e3b0  mov ecx, dword ptr [eax] 
0058e3b2  lea edx, [ebp - 0x24] 
0058e3b5  push edx 
0058e3b6  push eax 
0058e3b7  mov edi, eax 
0058e3b9  call dword ptr [ecx + 0x34] 
0058e3bc  test eax, eax 
0058e3be  jge 0x58e3cb 
0058e3c0  push 0x34 
0058e3c2  push 0x40c970 
0058e3c7  push edi 
0058e3c8  push eax 
0058e3c9  call ebx 
0058e3cb  mov eax, dword ptr [ebp - 0x24] 
0058e3ce  mov edi, dword ptr [ebp - 0x8c] 
0058e3d4  push eax 
0058e3d5  mov dword ptr [ebp - 0x24], 0 
0058e3dc  mov edx, dword ptr [edi] 
0058e3de  lea eax, [ebp - 0x30] 
0058e3e1  push eax 
0058e3e2  mov dword ptr [ebp - 0xfc], edx 
0058e3e8  call esi 
0058e3ea  mov ecx, dword ptr [ebp - 0xfc] 
0058e3f0  push eax 
0058e3f1  push edi 
0058e3f2  call dword ptr [ecx + 0x5c] 
0058e3f5  test eax, eax 
0058e3f7  jge 0x58e404 
0058e3f9  push 0x5c 
0058e3fb  push 0x40c980 
0058e400  push edi 
0058e401  push eax 
0058e402  call ebx 
0058e404  lea edx, [ebp - 0x2c] 
0058e407  push edx 
0058e408  lea eax, [ebp - 0x30] 
0058e40b  push eax 
0058e40c  lea ecx, [ebp - 0x28] 
0058e40f  push ecx 
0058e410  lea edx, [ebp - 0x20] 
0058e413  push edx 
0058e414  lea eax, [ebp - 0x1c] 
0058e417  push eax 
0058e418  lea ecx, [ebp - 0x18] 
0058e41b  push ecx 
0058e41c  push 6 
0058e41e  call dword ptr [0x5ea300] __vbaFreeObjList
0058e424  add esp, 0x1c 
0058e427  lea edx, [ebp - 0x50] 
0058e42a  push edx 
0058e42b  lea eax, [ebp - 0x40] 
0058e42e  push eax 
0058e42f  jmp 0x58e7bf 
0058e434  mov ecx, dword ptr [edi] 
0058e436  push edi 
0058e437  call dword ptr [ecx + 0x318] 
0058e43d  push eax 
0058e43e  lea edx, [ebp - 0x28] 
0058e441  push edx 
0058e442  call esi 
0058e444  mov ecx, dword ptr [eax] 
0058e446  lea edx, [ebp - 0x2c] 
0058e449  push edx 
0058e44a  push 0 
0058e44c  push eax 
0058e44d  mov dword ptr [ebp - 0x84], eax 
0058e453  call dword ptr [ecx + 0x40] 
0058e456  test eax, eax 
0058e458  jge 0x58e46f 
0058e45a  mov ecx, dword ptr [ebp - 0x84] 
0058e460  push 0x40 
0058e462  push 0x40dadc 
0058e467  push ecx 
0058e468  push eax 
0058e469  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058e46f  mov edx, dword ptr [ebp - 0x2c] 
0058e472  mov eax, dword ptr [edi] 
0058e474  push 0x40c928 
0058e479  push 0 
0058e47b  push 4 
0058e47d  push edi 
0058e47e  mov dword ptr [ebp - 0x8c], edx 
0058e484  call dword ptr [eax + 0x344] 
0058e48a  push eax 
0058e48b  lea ecx, [ebp - 0x18] 
0058e48e  push ecx 
0058e48f  call esi 
0058e491  push eax 
0058e492  lea edx, [ebp - 0x40] 
0058e495  push edx 
0058e496  call ebx 
0058e498  add esp, 0x10 
0058e49b  push eax 
0058e49c  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058e4a2  push eax 
0058e4a3  lea eax, [ebp - 0x1c] 
0058e4a6  push eax 
0058e4a7  call esi 
0058e4a9  mov ebx, eax 
0058e4ab  lea edx, [ebp - 0x20] 
0058e4ae  push edx 
0058e4af  lea eax, [ebp - 0x50] 
0058e4b2  push eax 
0058e4b3  mov dword ptr [ebp - 0x48], 1 
0058e4ba  mov dword ptr [ebp - 0x50], 2 
0058e4c1  mov ecx, dword ptr [ebx] 
0058e4c3  push ebx 
0058e4c4  call dword ptr [ecx + 0x24] 
0058e4c7  test eax, eax 
0058e4c9  jge 0x58e4da 
0058e4cb  push 0x24 
0058e4cd  push 0x40c928 
0058e4d2  push ebx 
0058e4d3  push eax 
0058e4d4  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058e4da  mov eax, dword ptr [ebp - 0x20] 
0058e4dd  mov ecx, dword ptr [eax] 
0058e4df  lea edx, [ebp - 0x24] 
0058e4e2  push edx 
0058e4e3  push eax 
0058e4e4  mov ebx, eax 
0058e4e6  call dword ptr [ecx + 0x34] 
0058e4e9  test eax, eax 
0058e4eb  jge 0x58e4fc 
0058e4ed  push 0x34 
0058e4ef  push 0x40c970 
0058e4f4  push ebx 
0058e4f5  push eax 
0058e4f6  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058e4fc  mov eax, dword ptr [ebp - 0x24] 
0058e4ff  mov ecx, dword ptr [ebp - 0x8c] 
0058e505  push eax 
0058e506  lea edx, [ebp - 0x30] 
0058e509  mov dword ptr [ebp - 0x24], 0 
0058e510  mov ebx, dword ptr [ecx] 
0058e512  push edx 
0058e513  call esi 
0058e515  push eax 
0058e516  mov dword ptr [ebp - 0x100], ebx 
0058e51c  mov ebx, dword ptr [ebp - 0x8c] 
0058e522  mov eax, dword ptr [ebp - 0x100] 
0058e528  push ebx 
0058e529  call dword ptr [eax + 0x5c] 
0058e52c  test eax, eax 
0058e52e  jge 0x58e53f 
0058e530  push 0x5c 
0058e532  push 0x40c980 
0058e537  push ebx 
0058e538  push eax 
0058e539  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058e53f  lea ecx, [ebp - 0x2c] 
0058e542  push ecx 
0058e543  lea edx, [ebp - 0x30] 
0058e546  push edx 
0058e547  lea eax, [ebp - 0x28] 
0058e54a  push eax 
0058e54b  lea ecx, [ebp - 0x20] 
0058e54e  push ecx 
0058e54f  lea edx, [ebp - 0x1c] 
0058e552  push edx 
0058e553  lea eax, [ebp - 0x18] 
0058e556  push eax 
0058e557  push 6 
0058e559  call dword ptr [0x5ea300] __vbaFreeObjList
0058e55f  add esp, 0x1c 
0058e562  lea ecx, [ebp - 0x50] 
0058e565  push ecx 
0058e566  lea edx, [ebp - 0x40] 
0058e569  push edx 
0058e56a  push 2 
0058e56c  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058e572  mov eax, dword ptr [edi] 
0058e574  add esp, 0xc 
0058e577  push edi 
0058e578  call dword ptr [eax + 0x318] 
0058e57e  push eax 
0058e57f  lea ecx, [ebp - 0x28] 
0058e582  push ecx 
0058e583  call esi 
0058e585  mov ebx, eax 
0058e587  mov edx, dword ptr [ebx] 
0058e589  lea eax, [ebp - 0x2c] 
0058e58c  push eax 
0058e58d  push 1 
0058e58f  push ebx 
0058e590  call dword ptr [edx + 0x40] 
0058e593  test eax, eax 
0058e595  jge 0x58e5a6 
0058e597  push 0x40 
0058e599  push 0x40dadc 
0058e59e  push ebx 
0058e59f  push eax 
0058e5a0  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058e5a6  mov ecx, dword ptr [ebp - 0x2c] 
0058e5a9  mov edx, dword ptr [edi] 
0058e5ab  push 0x40c928 
0058e5b0  push 0 
0058e5b2  push 4 
0058e5b4  push edi 
0058e5b5  mov dword ptr [ebp - 0x8c], ecx 
0058e5bb  call dword ptr [edx + 0x344] 
0058e5c1  push eax 
0058e5c2  lea eax, [ebp - 0x18] 
0058e5c5  push eax 
0058e5c6  call esi 
0058e5c8  push eax 
0058e5c9  lea ecx, [ebp - 0x40] 
0058e5cc  push ecx 
0058e5cd  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058e5d3  add esp, 0x10 
0058e5d6  push eax 
0058e5d7  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058e5dd  push eax 
0058e5de  lea edx, [ebp - 0x1c] 
0058e5e1  push edx 
0058e5e2  call esi 
0058e5e4  lea ecx, [ebp - 0x20] 
0058e5e7  push ecx 
0058e5e8  lea edx, [ebp - 0x50] 
0058e5eb  mov ebx, eax 
0058e5ed  push edx 
0058e5ee  mov dword ptr [ebp - 0x48], 1 
0058e5f5  mov dword ptr [ebp - 0x50], 2 
0058e5fc  mov eax, dword ptr [ebx] 
0058e5fe  push ebx 
0058e5ff  call dword ptr [eax + 0x24] 
0058e602  test eax, eax 
0058e604  jge 0x58e615 
0058e606  push 0x24 
0058e608  push 0x40c928 
0058e60d  push ebx 
0058e60e  push eax 
0058e60f  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058e615  mov eax, dword ptr [ebp - 0x20] 
0058e618  mov ecx, dword ptr [eax] 
0058e61a  lea edx, [ebp - 0x24] 
0058e61d  push edx 
0058e61e  push eax 
0058e61f  mov ebx, eax 
0058e621  call dword ptr [ecx + 0x34] 
0058e624  test eax, eax 
0058e626  jge 0x58e637 
0058e628  push 0x34 
0058e62a  push 0x40c970 
0058e62f  push ebx 
0058e630  push eax 
0058e631  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058e637  mov eax, dword ptr [ebp - 0x24] 
0058e63a  mov ecx, dword ptr [ebp - 0x8c] 
0058e640  push eax 
0058e641  lea edx, [ebp - 0x30] 
0058e644  mov dword ptr [ebp - 0x24], 0 
0058e64b  mov ebx, dword ptr [ecx] 
0058e64d  push edx 
0058e64e  call esi 
0058e650  push eax 
0058e651  mov dword ptr [ebp - 0x104], ebx 
0058e657  mov ebx, dword ptr [ebp - 0x8c] 
0058e65d  mov eax, dword ptr [ebp - 0x104] 
0058e663  push ebx 
0058e664  call dword ptr [eax + 0x5c] 
0058e667  test eax, eax 
0058e669  jge 0x58e67a 
0058e66b  push 0x5c 
0058e66d  push 0x40c980 
0058e672  push ebx 
0058e673  push eax 
0058e674  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058e67a  lea ecx, [ebp - 0x2c] 
0058e67d  push ecx 
0058e67e  lea edx, [ebp - 0x30] 
0058e681  push edx 
0058e682  lea eax, [ebp - 0x28] 
0058e685  push eax 
0058e686  lea ecx, [ebp - 0x20] 
0058e689  push ecx 
0058e68a  lea edx, [ebp - 0x1c] 
0058e68d  push edx 
0058e68e  lea eax, [ebp - 0x18] 
0058e691  push eax 
0058e692  push 6 
0058e694  call dword ptr [0x5ea300] __vbaFreeObjList
0058e69a  add esp, 0x1c 
0058e69d  lea ecx, [ebp - 0x50] 
0058e6a0  push ecx 
0058e6a1  lea edx, [ebp - 0x40] 
0058e6a4  push edx 
0058e6a5  push 2 
0058e6a7  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058e6ad  mov eax, dword ptr [edi] 
0058e6af  add esp, 0xc 
0058e6b2  push edi 
0058e6b3  call dword ptr [eax + 0x318] 
0058e6b9  push eax 
0058e6ba  lea ecx, [ebp - 0x28] 
0058e6bd  push ecx 
0058e6be  call esi 
0058e6c0  mov ebx, eax 
0058e6c2  mov edx, dword ptr [ebx] 
0058e6c4  lea eax, [ebp - 0x2c] 
0058e6c7  push eax 
0058e6c8  push 2 
0058e6ca  push ebx 
0058e6cb  call dword ptr [edx + 0x40] 
0058e6ce  test eax, eax 
0058e6d0  jge 0x58e6e1 
0058e6d2  push 0x40 
0058e6d4  push 0x40dadc 
0058e6d9  push ebx 
0058e6da  push eax 
0058e6db  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058e6e1  mov ecx, dword ptr [edi] 
0058e6e3  mov ebx, dword ptr [ebp - 0x2c] 
0058e6e6  push 0x40c928 
0058e6eb  push 0 
0058e6ed  push 4 
0058e6ef  push edi 
0058e6f0  call dword ptr [ecx + 0x344] 
0058e6f6  push eax 
0058e6f7  lea edx, [ebp - 0x18] 
0058e6fa  push edx 
0058e6fb  call esi 
0058e6fd  push eax 
0058e6fe  lea eax, [ebp - 0x40] 
0058e701  push eax 
0058e702  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058e708  add esp, 0x10 
0058e70b  push eax 
0058e70c  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058e712  push eax 
0058e713  lea ecx, [ebp - 0x1c] 
0058e716  push ecx 
0058e717  call esi 
0058e719  mov edi, eax 
0058e71b  mov eax, 2 
0058e720  mov dword ptr [ebp - 0x48], eax 
0058e723  mov dword ptr [ebp - 0x50], eax 
0058e726  mov edx, dword ptr [edi] 
0058e728  lea eax, [ebp - 0x20] 
0058e72b  push eax 
0058e72c  lea ecx, [ebp - 0x50] 
0058e72f  push ecx 
0058e730  push edi 
0058e731  call dword ptr [edx + 0x24] 
0058e734  test eax, eax 
0058e736  jge 0x58e747 
0058e738  push 0x24 
0058e73a  push 0x40c928 
0058e73f  push edi 
0058e740  push eax 
0058e741  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058e747  mov eax, dword ptr [ebp - 0x20] 
0058e74a  mov edx, dword ptr [eax] 
0058e74c  lea ecx, [ebp - 0x24] 
0058e74f  push ecx 
0058e750  push eax 
0058e751  mov edi, eax 
0058e753  call dword ptr [edx + 0x34] 
0058e756  test eax, eax 
0058e758  jge 0x58e769 
0058e75a  push 0x34 
0058e75c  push 0x40c970 
0058e761  push edi 
0058e762  push eax 
0058e763  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058e769  mov eax, dword ptr [ebp - 0x24] 
0058e76c  push eax 
0058e76d  lea edx, [ebp - 0x30] 
0058e770  mov dword ptr [ebp - 0x24], 0 
0058e777  mov edi, dword ptr [ebx] 
0058e779  push edx 
0058e77a  call esi 
0058e77c  push eax 
0058e77d  push ebx 
0058e77e  call dword ptr [edi + 0x5c] 
0058e781  test eax, eax 
0058e783  jge 0x58e794 
0058e785  push 0x5c 
0058e787  push 0x40c980 
0058e78c  push ebx 
0058e78d  push eax 
0058e78e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058e794  lea eax, [ebp - 0x2c] 
0058e797  push eax 
0058e798  lea ecx, [ebp - 0x30] 
0058e79b  push ecx 
0058e79c  lea edx, [ebp - 0x28] 
0058e79f  push edx 
0058e7a0  lea eax, [ebp - 0x20] 
0058e7a3  push eax 
0058e7a4  lea ecx, [ebp - 0x1c] 
0058e7a7  push ecx 
0058e7a8  lea edx, [ebp - 0x18] 
0058e7ab  push edx 
0058e7ac  push 6 
0058e7ae  call dword ptr [0x5ea300] __vbaFreeObjList
0058e7b4  add esp, 0x1c 
0058e7b7  lea eax, [ebp - 0x50] 
0058e7ba  push eax 
0058e7bb  lea ecx, [ebp - 0x40] 
0058e7be  push ecx 
0058e7bf  push 2 
0058e7c1  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058e7c7  add esp, 0xc 
0058e7ca  push 0x58e811 
0058e7cf  jmp 0x58e810 
0058e7d1  lea edx, [ebp - 0x30] 
0058e7d4  push edx 
0058e7d5  lea eax, [ebp - 0x2c] 
0058e7d8  push eax 
0058e7d9  lea ecx, [ebp - 0x28] 
0058e7dc  push ecx 
0058e7dd  lea edx, [ebp - 0x24] 
0058e7e0  push edx 
0058e7e1  lea eax, [ebp - 0x20] 
0058e7e4  push eax 
0058e7e5  lea ecx, [ebp - 0x1c] 
0058e7e8  push ecx 
0058e7e9  lea edx, [ebp - 0x18] 
0058e7ec  push edx 
0058e7ed  push 7 
0058e7ef  call dword ptr [0x5ea300] __vbaFreeObjList
0058e7f5  add esp, 0x20 
0058e7f8  lea eax, [ebp - 0x60] 
0058e7fb  push eax 
0058e7fc  lea ecx, [ebp - 0x50] 
0058e7ff  push ecx 
0058e800  lea edx, [ebp - 0x40] 
0058e803  push edx 
0058e804  push 3 
0058e806  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058e80c  add esp, 0x10 
0058e80f  ret  
0058e810  ret  
0058e811  mov eax, dword ptr [ebp + 8] 
0058e814  mov ecx, dword ptr [eax] 
0058e816  push eax 
0058e817  call dword ptr [ecx + 8] 
0058e81a  mov ecx, dword ptr [ebp - 0x14] 
0058e81d  mov eax, dword ptr [ebp - 4] 
0058e820  pop edi 
0058e821  pop esi 
0058e822  mov dword ptr fs:[0], ecx 
0058e829  pop ebx 
0058e82a  mov esp, ebp 
0058e82c  pop ebp 
0058e82d  ret 4 
