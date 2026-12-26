005d47b0  push ebp 
005d47b1  mov ebp, esp 
005d47b3  sub esp, 0xc 
005d47b6  push 0x402376 
005d47bb  mov eax, dword ptr fs:[0] 
005d47c1  push eax 
005d47c2  mov dword ptr fs:[0], esp 
005d47c9  sub esp, 0x88 
005d47cf  push ebx 
005d47d0  push esi 
005d47d1  mov esi, dword ptr [ebp + 8] 
005d47d4  push edi 
005d47d5  mov eax, esi 
005d47d7  and esi, 0xfffffffe 
005d47da  mov ecx, dword ptr [esi] 
005d47dc  mov dword ptr [ebp - 0xc], esp 
005d47df  and eax, 1 
005d47e2  mov dword ptr [ebp - 8], 0x402198 
005d47e9  push esi 
005d47ea  mov dword ptr [ebp - 4], eax 
005d47ed  mov dword ptr [ebp + 8], esi 
005d47f0  call dword ptr [ecx + 4] 
005d47f3  mov edx, dword ptr [ebp + 0xc] 
005d47f6  movsx ecx, word ptr [edx] 
005d47f9  xor eax, eax 
005d47fb  cmp ecx, 3 
005d47fe  mov dword ptr [ebp - 0x18], eax 
005d4801  mov dword ptr [ebp - 0x1c], eax 
005d4804  mov dword ptr [ebp - 0x20], eax 
005d4807  mov dword ptr [ebp - 0x24], eax 
005d480a  mov dword ptr [ebp - 0x28], eax 
005d480d  mov dword ptr [ebp - 0x2c], eax 
005d4810  mov dword ptr [ebp - 0x30], eax 
005d4813  mov dword ptr [ebp - 0x40], eax 
005d4816  mov dword ptr [ebp - 0x50], eax 
005d4819  ja 0x5d4c3e 
005d481f  jmp dword ptr [ecx*4 + 0x5d4ca4] 
005d4826  mov eax, dword ptr [esi] 
005d4828  push esi 
005d4829  call dword ptr [eax + 0x338] 
005d482f  mov edi, dword ptr [0x5ea358] 
005d4835  push eax 
005d4836  lea ecx, [ebp - 0x28] 
005d4839  push ecx 
005d483a  call edi 
005d483c  mov ebx, eax 
005d483e  mov edx, dword ptr [ebx] 
005d4840  lea eax, [ebp - 0x2c] 
005d4843  push eax 
005d4844  push 0 
005d4846  push ebx 
005d4847  call dword ptr [edx + 0x40] 
005d484a  test eax, eax 
005d484c  jge 0x5d485d 
005d484e  push 0x40 
005d4850  push 0x40dadc 
005d4855  push ebx 
005d4856  push eax 
005d4857  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d485d  mov ecx, dword ptr [esi] 
005d485f  mov ebx, dword ptr [ebp - 0x2c] 
005d4862  push 0x40c928 
005d4867  push 0 
005d4869  push 4 
005d486b  push esi 
005d486c  call dword ptr [ecx + 0x36c] 
005d4872  push eax 
005d4873  lea edx, [ebp - 0x18] 
005d4876  push edx 
005d4877  call edi 
005d4879  push eax 
005d487a  lea eax, [ebp - 0x40] 
005d487d  push eax 
005d487e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d4884  add esp, 0x10 
005d4887  push eax 
005d4888  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d488e  push eax 
005d488f  lea ecx, [ebp - 0x1c] 
005d4892  push ecx 
005d4893  call edi 
005d4895  mov esi, eax 
005d4897  lea eax, [ebp - 0x20] 
005d489a  push eax 
005d489b  lea ecx, [ebp - 0x50] 
005d489e  push ecx 
005d489f  mov dword ptr [ebp - 0x48], 0x19 
005d48a6  mov dword ptr [ebp - 0x50], 2 
005d48ad  mov edx, dword ptr [esi] 
005d48af  push esi 
005d48b0  call dword ptr [edx + 0x24] 
005d48b3  test eax, eax 
005d48b5  jge 0x5d48c6 
005d48b7  push 0x24 
005d48b9  push 0x40c928 
005d48be  push esi 
005d48bf  push eax 
005d48c0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d48c6  mov eax, dword ptr [ebp - 0x20] 
005d48c9  mov edx, dword ptr [eax] 
005d48cb  lea ecx, [ebp - 0x24] 
005d48ce  push ecx 
005d48cf  push eax 
005d48d0  mov esi, eax 
005d48d2  call dword ptr [edx + 0x34] 
005d48d5  test eax, eax 
005d48d7  jge 0x5d48e8 
005d48d9  push 0x34 
005d48db  push 0x40c970 
005d48e0  push esi 
005d48e1  push eax 
005d48e2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d48e8  mov eax, dword ptr [ebp - 0x24] 
005d48eb  push eax 
005d48ec  lea edx, [ebp - 0x30] 
005d48ef  mov dword ptr [ebp - 0x24], 0 
005d48f6  mov esi, dword ptr [ebx] 
005d48f8  push edx 
005d48f9  call edi 
005d48fb  push eax 
005d48fc  push ebx 
005d48fd  call dword ptr [esi + 0x5c] 
005d4900  test eax, eax 
005d4902  jge 0x5d4ae9 
005d4908  push 0x5c 
005d490a  push 0x40c980 
005d490f  push ebx 
005d4910  jmp 0x5d4ae2 
005d4915  mov edx, dword ptr [esi] 
005d4917  push esi 
005d4918  call dword ptr [edx + 0x338] 
005d491e  mov ebx, dword ptr [0x5ea358] 
005d4924  push eax 
005d4925  lea eax, [ebp - 0x28] 
005d4928  push eax 
005d4929  call ebx 
005d492b  lea edx, [ebp - 0x2c] 
005d492e  push edx 
005d492f  mov edi, eax 
005d4931  mov ecx, dword ptr [edi] 
005d4933  push 1 
005d4935  push edi 
005d4936  call dword ptr [ecx + 0x40] 
005d4939  test eax, eax 
005d493b  jge 0x5d494c 
005d493d  push 0x40 
005d493f  push 0x40dadc 
005d4944  push edi 
005d4945  push eax 
005d4946  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d494c  mov eax, dword ptr [esi] 
005d494e  mov edi, dword ptr [ebp - 0x2c] 
005d4951  push 0x40c928 
005d4956  push 0 
005d4958  push 4 
005d495a  push esi 
005d495b  call dword ptr [eax + 0x36c] 
005d4961  push eax 
005d4962  lea ecx, [ebp - 0x18] 
005d4965  push ecx 
005d4966  call ebx 
005d4968  push eax 
005d4969  lea edx, [ebp - 0x40] 
005d496c  push edx 
005d496d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d4973  add esp, 0x10 
005d4976  push eax 
005d4977  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d497d  push eax 
005d497e  lea eax, [ebp - 0x1c] 
005d4981  push eax 
005d4982  call ebx 
005d4984  mov esi, eax 
005d4986  lea edx, [ebp - 0x20] 
005d4989  push edx 
005d498a  lea eax, [ebp - 0x50] 
005d498d  push eax 
005d498e  mov dword ptr [ebp - 0x48], 0x13 
005d4995  mov dword ptr [ebp - 0x50], 2 
005d499c  mov ecx, dword ptr [esi] 
005d499e  push esi 
005d499f  call dword ptr [ecx + 0x24] 
005d49a2  test eax, eax 
005d49a4  jge 0x5d49b5 
005d49a6  push 0x24 
005d49a8  push 0x40c928 
005d49ad  push esi 
005d49ae  push eax 
005d49af  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d49b5  mov eax, dword ptr [ebp - 0x20] 
005d49b8  mov ecx, dword ptr [eax] 
005d49ba  lea edx, [ebp - 0x24] 
005d49bd  push edx 
005d49be  push eax 
005d49bf  mov esi, eax 
005d49c1  call dword ptr [ecx + 0x34] 
005d49c4  test eax, eax 
005d49c6  jge 0x5d49d7 
005d49c8  push 0x34 
005d49ca  push 0x40c970 
005d49cf  push esi 
005d49d0  push eax 
005d49d1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d49d7  mov eax, dword ptr [ebp - 0x24] 
005d49da  push eax 
005d49db  lea eax, [ebp - 0x30] 
005d49de  mov dword ptr [ebp - 0x24], 0 
005d49e5  mov esi, dword ptr [edi] 
005d49e7  push eax 
005d49e8  call ebx 
005d49ea  push eax 
005d49eb  push edi 
005d49ec  call dword ptr [esi + 0x5c] 
005d49ef  test eax, eax 
005d49f1  jge 0x5d4c06 
005d49f7  jmp 0x5d4bf7 
005d49fc  mov eax, dword ptr [esi] 
005d49fe  push esi 
005d49ff  call dword ptr [eax + 0x338] 
005d4a05  mov ebx, dword ptr [0x5ea358] 
005d4a0b  push eax 
005d4a0c  lea ecx, [ebp - 0x28] 
005d4a0f  push ecx 
005d4a10  call ebx 
005d4a12  mov edi, eax 
005d4a14  mov edx, dword ptr [edi] 
005d4a16  lea eax, [ebp - 0x2c] 
005d4a19  push eax 
005d4a1a  push 2 
005d4a1c  push edi 
005d4a1d  call dword ptr [edx + 0x40] 
005d4a20  test eax, eax 
005d4a22  jge 0x5d4a33 
005d4a24  push 0x40 
005d4a26  push 0x40dadc 
005d4a2b  push edi 
005d4a2c  push eax 
005d4a2d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d4a33  mov ecx, dword ptr [esi] 
005d4a35  mov edi, dword ptr [ebp - 0x2c] 
005d4a38  push 0x40c928 
005d4a3d  push 0 
005d4a3f  push 4 
005d4a41  push esi 
005d4a42  call dword ptr [ecx + 0x36c] 
005d4a48  push eax 
005d4a49  lea edx, [ebp - 0x18] 
005d4a4c  push edx 
005d4a4d  call ebx 
005d4a4f  push eax 
005d4a50  lea eax, [ebp - 0x40] 
005d4a53  push eax 
005d4a54  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d4a5a  add esp, 0x10 
005d4a5d  push eax 
005d4a5e  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d4a64  push eax 
005d4a65  lea ecx, [ebp - 0x1c] 
005d4a68  push ecx 
005d4a69  call ebx 
005d4a6b  mov esi, eax 
005d4a6d  lea eax, [ebp - 0x20] 
005d4a70  push eax 
005d4a71  lea ecx, [ebp - 0x50] 
005d4a74  push ecx 
005d4a75  mov dword ptr [ebp - 0x48], 0x15 
005d4a7c  mov dword ptr [ebp - 0x50], 2 
005d4a83  mov edx, dword ptr [esi] 
005d4a85  push esi 
005d4a86  call dword ptr [edx + 0x24] 
005d4a89  test eax, eax 
005d4a8b  jge 0x5d4a9c 
005d4a8d  push 0x24 
005d4a8f  push 0x40c928 
005d4a94  push esi 
005d4a95  push eax 
005d4a96  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d4a9c  mov eax, dword ptr [ebp - 0x20] 
005d4a9f  mov edx, dword ptr [eax] 
005d4aa1  lea ecx, [ebp - 0x24] 
005d4aa4  push ecx 
005d4aa5  push eax 
005d4aa6  mov esi, eax 
005d4aa8  call dword ptr [edx + 0x34] 
005d4aab  test eax, eax 
005d4aad  jge 0x5d4abe 
005d4aaf  push 0x34 
005d4ab1  push 0x40c970 
005d4ab6  push esi 
005d4ab7  push eax 
005d4ab8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d4abe  mov eax, dword ptr [ebp - 0x24] 
005d4ac1  push eax 
005d4ac2  lea edx, [ebp - 0x30] 
005d4ac5  mov dword ptr [ebp - 0x24], 0 
005d4acc  mov esi, dword ptr [edi] 
005d4ace  push edx 
005d4acf  call ebx 
005d4ad1  push eax 
005d4ad2  push edi 
005d4ad3  call dword ptr [esi + 0x5c] 
005d4ad6  test eax, eax 
005d4ad8  jge 0x5d4ae9 
005d4ada  push 0x5c 
005d4adc  push 0x40c980 
005d4ae1  push edi 
005d4ae2  push eax 
005d4ae3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d4ae9  lea eax, [ebp - 0x2c] 
005d4aec  push eax 
005d4aed  lea ecx, [ebp - 0x30] 
005d4af0  push ecx 
005d4af1  lea edx, [ebp - 0x28] 
005d4af4  push edx 
005d4af5  lea eax, [ebp - 0x20] 
005d4af8  push eax 
005d4af9  lea ecx, [ebp - 0x1c] 
005d4afc  push ecx 
005d4afd  lea edx, [ebp - 0x18] 
005d4b00  push edx 
005d4b01  push 6 
005d4b03  call dword ptr [0x5ea300] __vbaFreeObjList
005d4b09  add esp, 0x1c 
005d4b0c  lea eax, [ebp - 0x50] 
005d4b0f  push eax 
005d4b10  lea ecx, [ebp - 0x40] 
005d4b13  push ecx 
005d4b14  jmp 0x5d4c31 
005d4b19  mov edx, dword ptr [esi] 
005d4b1b  push esi 
005d4b1c  call dword ptr [edx + 0x338] 
005d4b22  mov ebx, dword ptr [0x5ea358] 
005d4b28  push eax 
005d4b29  lea eax, [ebp - 0x28] 
005d4b2c  push eax 
005d4b2d  call ebx 
005d4b2f  lea edx, [ebp - 0x2c] 
005d4b32  push edx 
005d4b33  mov edi, eax 
005d4b35  mov ecx, dword ptr [edi] 
005d4b37  push 3 
005d4b39  push edi 
005d4b3a  call dword ptr [ecx + 0x40] 
005d4b3d  test eax, eax 
005d4b3f  jge 0x5d4b50 
005d4b41  push 0x40 
005d4b43  push 0x40dadc 
005d4b48  push edi 
005d4b49  push eax 
005d4b4a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d4b50  mov eax, dword ptr [esi] 
005d4b52  mov edi, dword ptr [ebp - 0x2c] 
005d4b55  push 0x40c928 
005d4b5a  push 0 
005d4b5c  push 4 
005d4b5e  push esi 
005d4b5f  call dword ptr [eax + 0x36c] 
005d4b65  push eax 
005d4b66  lea ecx, [ebp - 0x18] 
005d4b69  push ecx 
005d4b6a  call ebx 
005d4b6c  push eax 
005d4b6d  lea edx, [ebp - 0x40] 
005d4b70  push edx 
005d4b71  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005d4b77  add esp, 0x10 
005d4b7a  push eax 
005d4b7b  call dword ptr [0x5ea3d4] __vbaCastObjVar
005d4b81  push eax 
005d4b82  lea eax, [ebp - 0x1c] 
005d4b85  push eax 
005d4b86  call ebx 
005d4b88  mov esi, eax 
005d4b8a  lea edx, [ebp - 0x20] 
005d4b8d  push edx 
005d4b8e  lea eax, [ebp - 0x50] 
005d4b91  push eax 
005d4b92  mov dword ptr [ebp - 0x48], 0x17 
005d4b99  mov dword ptr [ebp - 0x50], 2 
005d4ba0  mov ecx, dword ptr [esi] 
005d4ba2  push esi 
005d4ba3  call dword ptr [ecx + 0x24] 
005d4ba6  test eax, eax 
005d4ba8  jge 0x5d4bb9 
005d4baa  push 0x24 
005d4bac  push 0x40c928 
005d4bb1  push esi 
005d4bb2  push eax 
005d4bb3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d4bb9  mov eax, dword ptr [ebp - 0x20] 
005d4bbc  mov ecx, dword ptr [eax] 
005d4bbe  lea edx, [ebp - 0x24] 
005d4bc1  push edx 
005d4bc2  push eax 
005d4bc3  mov esi, eax 
005d4bc5  call dword ptr [ecx + 0x34] 
005d4bc8  test eax, eax 
005d4bca  jge 0x5d4bdb 
005d4bcc  push 0x34 
005d4bce  push 0x40c970 
005d4bd3  push esi 
005d4bd4  push eax 
005d4bd5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d4bdb  mov eax, dword ptr [ebp - 0x24] 
005d4bde  push eax 
005d4bdf  lea eax, [ebp - 0x30] 
005d4be2  mov dword ptr [ebp - 0x24], 0 
005d4be9  mov esi, dword ptr [edi] 
005d4beb  push eax 
005d4bec  call ebx 
005d4bee  push eax 
005d4bef  push edi 
005d4bf0  call dword ptr [esi + 0x5c] 
005d4bf3  test eax, eax 
005d4bf5  jge 0x5d4c06 
005d4bf7  push 0x5c 
005d4bf9  push 0x40c980 
005d4bfe  push edi 
005d4bff  push eax 
005d4c00  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d4c06  lea ecx, [ebp - 0x2c] 
005d4c09  push ecx 
005d4c0a  lea edx, [ebp - 0x30] 
005d4c0d  push edx 
005d4c0e  lea eax, [ebp - 0x28] 
005d4c11  push eax 
005d4c12  lea ecx, [ebp - 0x20] 
005d4c15  push ecx 
005d4c16  lea edx, [ebp - 0x1c] 
005d4c19  push edx 
005d4c1a  lea eax, [ebp - 0x18] 
005d4c1d  push eax 
005d4c1e  push 6 
005d4c20  call dword ptr [0x5ea300] __vbaFreeObjList
005d4c26  add esp, 0x1c 
005d4c29  lea ecx, [ebp - 0x50] 
005d4c2c  push ecx 
005d4c2d  lea edx, [ebp - 0x40] 
005d4c30  push edx 
005d4c31  push 2 
005d4c33  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d4c39  add esp, 0xc 
005d4c3c  xor eax, eax 
005d4c3e  mov dword ptr [ebp - 4], eax 
005d4c41  push 0x5d4c84 
005d4c46  jmp 0x5d4c83 
005d4c48  lea eax, [ebp - 0x30] 
005d4c4b  push eax 
005d4c4c  lea ecx, [ebp - 0x2c] 
005d4c4f  push ecx 
005d4c50  lea edx, [ebp - 0x28] 
005d4c53  push edx 
005d4c54  lea eax, [ebp - 0x24] 
005d4c57  push eax 
005d4c58  lea ecx, [ebp - 0x20] 
005d4c5b  push ecx 
005d4c5c  lea edx, [ebp - 0x1c] 
005d4c5f  push edx 
005d4c60  lea eax, [ebp - 0x18] 
005d4c63  push eax 
005d4c64  push 7 
005d4c66  call dword ptr [0x5ea300] __vbaFreeObjList
005d4c6c  add esp, 0x20 
005d4c6f  lea ecx, [ebp - 0x50] 
005d4c72  push ecx 
005d4c73  lea edx, [ebp - 0x40] 
005d4c76  push edx 
005d4c77  push 2 
005d4c79  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d4c7f  add esp, 0xc 
005d4c82  ret  
005d4c83  ret  
005d4c84  mov eax, dword ptr [ebp + 8] 
005d4c87  mov ecx, dword ptr [eax] 
005d4c89  push eax 
005d4c8a  call dword ptr [ecx + 8] 
005d4c8d  mov ecx, dword ptr [ebp - 0x14] 
005d4c90  mov eax, dword ptr [ebp - 4] 
005d4c93  pop edi 
005d4c94  pop esi 
005d4c95  mov dword ptr fs:[0], ecx 
005d4c9c  pop ebx 
005d4c9d  mov esp, ebp 
005d4c9f  pop ebp 
005d4ca0  ret 0x18 
005d4ca3  nop  
005d4cb4  nop  
005d4cb5  nop  
005d4cb6  nop  
005d4cb7  nop  
005d4cb8  nop  
005d4cb9  nop  
005d4cba  nop  
005d4cbb  nop  
005d4cbc  nop  
005d4cbd  nop  
005d4cbe  nop  
005d4cbf  nop  
