1000d5c0  sub esp, 0x4c
1000d5c3  push ebx
1000d5c4  push ebp
1000d5c5  push esi
1000d5c6  push edi
1000d5c7  push 0
1000d5c9  call 0x10001240
1000d5ce  add esp, 4
1000d5d1  mov dword ptr [esp + 0x1c], eax
1000d5d5  push 0
1000d5d7  call 0x10001240
1000d5dc  add esp, 4
1000d5df  mov dword ptr [esp + 0x40], eax
1000d5e3  push 0
1000d5e5  call 0x10001240
1000d5ea  add esp, 4
1000d5ed  mov dword ptr [esp + 0x18], eax
1000d5f1  push 1
1000d5f3  call 0x10001240
1000d5f8  add esp, 4
1000d5fb  mov edi, eax
1000d5fd  mov dword ptr [esp + 0x30], edi
1000d601  push 0
1000d603  push edi
1000d604  call 0x10001370
1000d609  mov esi, eax
1000d60b  add esp, 8
1000d60e  test esi, esi
1000d610  jne 0x1000d625
1000d612  push -1
1000d614  push eax
1000d615  call 0x10001220
1000d61a  add esp, 8
1000d61d  pop edi
1000d61e  pop esi
1000d61f  pop ebp
1000d620  pop ebx
1000d621  add esp, 0x4c
1000d624  ret 
1000d625  push 0x15
1000d627  push edi
1000d628  call 0x10001370
1000d62d  mov ecx, dword ptr [esi + 0x26]
1000d630  mov edi, dword ptr [0x1001b6d0]
1000d636  mov dword ptr [esp + 0x34], eax
1000d63a  mov eax, ecx
1000d63c  cdq 
1000d63d  idiv edi
1000d63f  mov dword ptr [esp + 0x4c], ecx
1000d643  mov ebp, dword ptr [esi + 0x2a]
1000d646  mov eax, ebp
1000d648  mov dword ptr [esp + 0x50], ebp
1000d64c  mov ebx, dword ptr [esi + 0x2e]
1000d64f  add esp, 8
1000d652  mov dword ptr [esp + 0x4c], ebx
1000d656  sub ecx, edx
1000d658  mov dword ptr [esp + 0x20], ecx
1000d65c  mov ecx, dword ptr [0x1001b6d4]
1000d662  cdq 
1000d663  idiv ecx
1000d665  mov eax, ebx
1000d667  sub ebp, edx
1000d669  cdq 
1000d66a  idiv edi
1000d66c  mov eax, dword ptr [esp + 0x18]
1000d670  mov dword ptr [esp + 0x28], ebp
1000d674  sub ebx, edx
1000d676  cdq 
1000d677  idiv edi
1000d679  mov dword ptr [esp + 0x24], ebx
1000d67d  mov ebp, eax
1000d67f  mov eax, dword ptr [esp + 0x1c]
1000d683  cdq 
1000d684  imul ebp, edi
1000d687  idiv edi
1000d689  mov ebx, eax
1000d68b  mov eax, dword ptr [esp + 0x40]
1000d68f  cdq 
1000d690  imul ebx, edi
1000d693  idiv ecx
1000d695  imul eax, ecx
1000d698  mov dword ptr [esp + 0x34], eax
1000d69c  mov eax, ebp
1000d69e  cdq 
1000d69f  idiv edi
1000d6a1  mov ecx, eax
1000d6a3  mov eax, ebx
1000d6a5  cdq 
1000d6a6  idiv edi
1000d6a8  xor ecx, eax
1000d6aa  test cl, 1
1000d6ad  je 0x1000d6e1
1000d6af  mov eax, dword ptr [esp + 0x1c]
1000d6b3  sub eax, ebx
1000d6b5  cdq 
1000d6b6  mov ecx, eax
1000d6b8  mov eax, dword ptr [esp + 0x18]
1000d6bc  xor ecx, edx
1000d6be  sub eax, ebp
1000d6c0  sub ecx, edx
1000d6c2  cdq 
1000d6c3  xor eax, edx
1000d6c5  sub eax, edx
1000d6c7  cmp ecx, eax
1000d6c9  jle 0x1000d6d7
1000d6cb  cmp dword ptr [esp + 0x1c], ebx
1000d6cf  jg 0x1000d6d3
1000d6d1  neg edi
1000d6d3  add ebx, edi
1000d6d5  jmp 0x1000d6e1
1000d6d7  cmp dword ptr [esp + 0x18], ebp
1000d6db  jg 0x1000d6df
1000d6dd  neg edi
1000d6df  add ebp, edi
1000d6e1  mov edx, dword ptr [esp + 0x20]
1000d6e5  mov eax, dword ptr [esp + 0x28]
1000d6e9  mov ecx, dword ptr [esp + 0x34]
1000d6ed  add edx, ebp
1000d6ef  add eax, ecx
1000d6f1  mov dword ptr [esi + 0x26], edx
1000d6f4  mov edx, dword ptr [esp + 0x24]
1000d6f8  mov dword ptr [esi + 0x2a], eax
1000d6fb  mov eax, dword ptr [esp + 0x30]
1000d6ff  add edx, ebx
1000d701  push eax
1000d702  mov dword ptr [esi + 0x2e], edx
1000d705  call 0x10013390
1000d70a  add esp, 4
1000d70d  test eax, eax
1000d70f  jne 0x1000d825
1000d715  push 2
1000d717  call 0x100084e0
1000d71c  add esp, 4
1000d71f  test eax, eax
1000d721  je 0x1000db07
1000d727  mov eax, 1
1000d72c  push 3
1000d72e  mov dword ptr [esp + 0x1c], eax
1000d732  mov dword ptr [esp + 0x20], eax
1000d736  mov ax, word ptr [esi + 6]
1000d73a  mov edi, esi
1000d73c  push eax
1000d73d  call 0x10001370
1000d742  add esp, 8
1000d745  test eax, eax
1000d747  jne 0x1000d769
1000d749  mov ecx, dword ptr [edi + 8]
1000d74c  test ecx, ecx
1000d74e  je 0x1000d765
1000d750  add edi, ecx
1000d752  push 3
1000d754  mov cx, word ptr [edi + 6]
1000d758  push ecx
1000d759  call 0x10001370
1000d75e  add esp, 8
1000d761  test eax, eax
1000d763  je 0x1000d749
1000d765  test eax, eax
1000d767  je 0x1000d796
1000d769  mov ax, word ptr [eax + 6]
1000d76d  and eax, 0xc000
1000d772  cmp eax, 0x4000
1000d777  je 0x1000d78b
1000d779  cmp eax, 0x8000
1000d77e  je 0x1000db86
1000d784  cmp eax, 0xc000
1000d789  jne 0x1000d796
1000d78b  or eax, 0xffffffff
1000d78e  mov dword ptr [esp + 0x18], eax
1000d792  mov dword ptr [esp + 0x1c], eax
1000d796  or ecx, 0xffffffff
1000d799  mov dword ptr [esp + 0x14], ecx
1000d79d  mov edi, dword ptr [esp + 0x1c]
1000d7a1  or eax, 0xffffffff
1000d7a4  mov dword ptr [esp + 0x10], eax
1000d7a8  neg edi
1000d7aa  test ecx, ecx
1000d7ac  jne 0x1000d7b2
1000d7ae  test eax, eax
1000d7b0  je 0x1000d807
1000d7b2  mov edx, dword ptr [esp + 0x18]
1000d7b6  imul edx, ecx
1000d7b9  imul edx, dword ptr [0x1001b6d0]
1000d7c0  mov ecx, dword ptr [esp + 0x20]
1000d7c4  add edx, ecx
1000d7c6  mov ecx, dword ptr [esp + 0x30]
1000d7ca  add edx, ebp
1000d7cc  push ecx
1000d7cd  mov dword ptr [esi + 0x26], edx
1000d7d0  mov eax, dword ptr [0x1001b6d0]
1000d7d5  imul eax, edi
1000d7d8  add eax, dword ptr [esp + 0x28]
1000d7dc  add eax, ebx
1000d7de  mov dword ptr [esi + 0x2e], eax
1000d7e1  call 0x10013390
1000d7e6  add esp, 4
1000d7e9  test eax, eax
1000d7eb  jne 0x1000d7ff
1000d7ed  push 2
1000d7ef  call 0x100084e0
1000d7f4  add esp, 4
1000d7f7  test eax, eax
1000d7f9  je 0x1000d94f
1000d7ff  mov eax, dword ptr [esp + 0x10]
1000d803  mov ecx, dword ptr [esp + 0x14]
1000d807  mov edx, dword ptr [esp + 0x1c]
1000d80b  inc eax
1000d80c  add edi, edx
1000d80e  cmp eax, 1
1000d811  mov dword ptr [esp + 0x10], eax
1000d815  jle 0x1000d7aa
1000d817  inc ecx
1000d818  cmp ecx, 1
1000d81b  mov dword ptr [esp + 0x14], ecx
1000d81f  jle 0x1000d79d
1000d825  mov ecx, dword ptr [0x1001b6d0]
1000d82b  mov eax, ebp
1000d82d  cdq 
1000d82e  idiv ecx
1000d830  mov edi, eax
1000d832  mov eax, dword ptr [esp + 0x34]
1000d836  cdq 
1000d837  idiv dword ptr [0x1001b6d4]
1000d83d  mov dword ptr [esp + 0x14], edi
1000d841  mov dword ptr [esp + 0x18], eax
1000d845  mov eax, ebx
1000d847  cdq 
1000d848  idiv ecx
1000d84a  mov dword ptr [esp + 0x10], eax
1000d84e  mov eax, edi
1000d850  cdq 
1000d851  mov edi, eax
1000d853  mov eax, dword ptr [esp + 0x10]
1000d857  xor edi, edx
1000d859  sub edi, edx
1000d85b  cdq 
1000d85c  xor eax, edx
1000d85e  sub eax, edx
1000d860  cmp eax, edi
1000d862  jle 0x1000d866
1000d864  mov edi, eax
1000d866  mov eax, dword ptr [esp + 0x18]
1000d86a  cdq 
1000d86b  xor eax, edx
1000d86d  sub eax, edx
1000d86f  cmp eax, edi
1000d871  jle 0x1000d875
1000d873  mov edi, eax
1000d875  mov edx, dword ptr [esp + 0x10]
1000d879  mov eax, dword ptr [esp + 0x18]
1000d87d  mov dword ptr [esp + 0x40], edx
1000d881  mov edx, dword ptr [esp + 0x14]
1000d885  mov dword ptr [esp + 0x1c], 1
1000d88d  mov dword ptr [esp + 0x3c], eax
1000d891  mov dword ptr [esp + 0x38], edx
1000d895  jmp 0x1000d89d
1000d897  mov ecx, dword ptr [0x1001b6d0]
1000d89d  cmp dword ptr [esp + 0x1c], edi
1000d8a1  jge 0x1000d9a3
1000d8a7  mov eax, dword ptr [esp + 0x38]
1000d8ab  cdq 
1000d8ac  idiv edi
1000d8ae  imul eax, ecx
1000d8b1  mov ecx, dword ptr [esp + 0x20]
1000d8b5  sub ecx, eax
1000d8b7  mov eax, dword ptr [esp + 0x3c]
1000d8bb  cdq 
1000d8bc  idiv edi
1000d8be  add ecx, ebp
1000d8c0  mov edx, dword ptr [esp + 0x28]
1000d8c4  mov dword ptr [esi + 0x26], ecx
1000d8c7  mov ecx, dword ptr [esp + 0x24]
1000d8cb  imul eax, dword ptr [0x1001b6d4]
1000d8d2  sub edx, eax
1000d8d4  mov eax, dword ptr [esp + 0x34]
1000d8d8  add edx, eax
1000d8da  mov eax, dword ptr [esp + 0x40]
1000d8de  mov dword ptr [esi + 0x2a], edx
1000d8e1  cdq 
1000d8e2  idiv edi
1000d8e4  mov edx, dword ptr [esp + 0x30]
1000d8e8  push edx
1000d8e9  imul eax, dword ptr [0x1001b6d0]
1000d8f0  sub ecx, eax
1000d8f2  add ecx, ebx
1000d8f4  mov dword ptr [esi + 0x2e], ecx
1000d8f7  call 0x10013390
1000d8fc  add esp, 4
1000d8ff  test eax, eax
1000d901  jne 0x1000d911
1000d903  push 2
1000d905  call 0x100084e0
1000d90a  add esp, 4
1000d90d  test eax, eax
1000d90f  je 0x1000d94f
1000d911  mov ecx, dword ptr [esp + 0x14]
1000d915  mov edx, dword ptr [esp + 0x38]
1000d919  mov eax, dword ptr [esp + 0x1c]
1000d91d  add edx, ecx
1000d91f  mov ecx, dword ptr [esp + 0x3c]
1000d923  mov dword ptr [esp + 0x38], edx
1000d927  mov edx, dword ptr [esp + 0x18]
1000d92b  inc eax
1000d92c  add ecx, edx
1000d92e  mov edx, dword ptr [esp + 0x40]
1000d932  mov dword ptr [esp + 0x3c], ecx
1000d936  mov ecx, dword ptr [esp + 0x10]
1000d93a  add edx, ecx
1000d93c  cmp eax, 0xa
1000d93f  mov dword ptr [esp + 0x1c], eax
1000d943  mov dword ptr [esp + 0x40], edx
1000d947  jl 0x1000d897
1000d94d  jmp 0x1000d9a3
1000d94f  push 0
1000d951  push 0
1000d953  call 0x10001220
1000d958  mov eax, dword ptr [esp + 0x34]
1000d95c  add esp, 8
1000d95f  test eax, eax
1000d961  je 0x1000d975
1000d963  mov edx, dword ptr [esi + 0x26]
1000d966  mov dword ptr [eax + 4], edx
1000d969  mov ecx, dword ptr [esi + 0x2a]
1000d96c  mov dword ptr [eax + 8], ecx
1000d96f  mov edx, dword ptr [esi + 0x2e]
1000d972  mov dword ptr [eax + 0xc], edx
1000d975  mov eax, dword ptr [esi + 0x26]
1000d978  mov dword ptr [esp + 0x50], eax
1000d97c  mov ecx, dword ptr [esi + 0x2a]
1000d97f  lea eax, [esp + 0x44]
1000d983  mov dword ptr [esp + 0x54], ecx
1000d987  mov edx, dword ptr [esi + 0x2e]
1000d98a  push eax
1000d98b  push 0x18
1000d98d  push 8
1000d98f  mov dword ptr [esp + 0x64], edx
1000d993  call 0x10019510
1000d998  add esp, 0xc
1000d99b  pop edi
1000d99c  pop esi
1000d99d  pop ebp
1000d99e  pop ebx
1000d99f  add esp, 0x4c
1000d9a2  ret 
1000d9a3  mov eax, dword ptr [esp + 0x24]
1000d9a7  mov ecx, dword ptr [esp + 0x20]
1000d9ab  mov edx, dword ptr [esp + 0x28]
1000d9af  mov dword ptr [esi + 0x2e], eax
1000d9b2  xor eax, eax
1000d9b4  mov dword ptr [esi + 0x26], ecx
1000d9b7  mov dword ptr [esi + 0x2a], edx
1000d9ba  mov dword ptr [esp + 0x1c], eax
1000d9be  test eax, eax
1000d9c0  jne 0x1000d9ca
1000d9c2  mov ecx, dword ptr [esp + 0x14]
1000d9c6  test ecx, ecx
1000d9c8  jne 0x1000d9ec
1000d9ca  cmp eax, 1
1000d9cd  jne 0x1000d9d7
1000d9cf  mov ecx, dword ptr [esp + 0x18]
1000d9d3  test ecx, ecx
1000d9d5  jne 0x1000d9ec
1000d9d7  cmp eax, 2
1000d9da  jne 0x1000daf7
1000d9e0  mov ecx, dword ptr [esp + 0x10]
1000d9e4  test ecx, ecx
1000d9e6  je 0x1000daf7
1000d9ec  mov ebx, 0xa
1000d9f1  cmp edi, ebx
1000d9f3  jge 0x1000d9f7
1000d9f5  mov ebx, edi
1000d9f7  test ebx, ebx
1000d9f9  jl 0x1000daf7
1000d9ff  mov ecx, ebx
1000da01  mov ebp, ebx
1000da03  imul ecx, dword ptr [esp + 0x10]
1000da08  mov dword ptr [esp + 0x3c], ecx
1000da0c  mov ecx, ebx
1000da0e  imul ecx, dword ptr [esp + 0x18]
1000da13  imul ebp, dword ptr [esp + 0x14]
1000da18  mov dword ptr [esp + 0x40], ecx
1000da1c  jmp 0x1000da26
1000da1e  mov ecx, dword ptr [esp + 0x40]
1000da22  mov eax, dword ptr [esp + 0x1c]
1000da26  test eax, eax
1000da28  jne 0x1000da43
1000da2a  mov eax, ebp
1000da2c  cdq 
1000da2d  idiv edi
1000da2f  mov edx, dword ptr [esp + 0x20]
1000da33  imul eax, dword ptr [0x1001b6d0]
1000da3a  add eax, edx
1000da3c  mov dword ptr [esi + 0x26], eax
1000da3f  mov eax, dword ptr [esp + 0x1c]
1000da43  cmp eax, 1
1000da46  jne 0x1000da61
1000da48  mov eax, ecx
1000da4a  mov ecx, dword ptr [esp + 0x28]
1000da4e  cdq 
1000da4f  idiv edi
1000da51  imul eax, dword ptr [0x1001b6d4]
1000da58  add eax, ecx
1000da5a  mov dword ptr [esi + 0x2a], eax
1000da5d  mov eax, dword ptr [esp + 0x1c]
1000da61  cmp eax, 2
1000da64  jne 0x1000da7d
1000da66  mov eax, dword ptr [esp + 0x3c]
1000da6a  mov ecx, dword ptr [esp + 0x24]
1000da6e  cdq 
1000da6f  idiv edi
1000da71  imul eax, dword ptr [0x1001b6d0]
1000da78  add eax, ecx
1000da7a  mov dword ptr [esi + 0x2e], eax
1000da7d  mov ecx, dword ptr [esp + 0x30]
1000da81  push ecx
1000da82  call 0x10013390
1000da87  add esp, 4
1000da8a  test eax, eax
1000da8c  jne 0x1000da9c
1000da8e  push 2
1000da90  call 0x100084e0
1000da95  add esp, 4
1000da98  test eax, eax
1000da9a  je 0x1000dac9
1000da9c  mov edx, dword ptr [esp + 0x18]
1000daa0  mov eax, dword ptr [esp + 0x40]
1000daa4  mov ecx, dword ptr [esp + 0x14]
1000daa8  sub eax, edx
1000daaa  sub ebp, ecx
1000daac  mov ecx, dword ptr [esp + 0x3c]
1000dab0  mov dword ptr [esp + 0x40], eax
1000dab4  mov eax, dword ptr [esp + 0x10]
1000dab8  dec ebx
1000dab9  sub ecx, eax
1000dabb  test ebx, ebx
1000dabd  mov dword ptr [esp + 0x3c], ecx
1000dac1  jge 0x1000da1e
1000dac7  jmp 0x1000daf3
1000dac9  mov eax, dword ptr [esp + 0x1c]
1000dacd  cmp eax, 2
1000dad0  je 0x1000db07
1000dad2  cmp eax, 1
1000dad5  jne 0x1000dadf
1000dad7  mov ecx, dword ptr [esp + 0x10]
1000dadb  test ecx, ecx
1000dadd  je 0x1000db07
1000dadf  test eax, eax
1000dae1  jne 0x1000daf3
1000dae3  mov eax, dword ptr [esp + 0x18]
1000dae7  test eax, eax
1000dae9  jne 0x1000daf3
1000daeb  mov eax, dword ptr [esp + 0x10]
1000daef  test eax, eax
1000daf1  je 0x1000db07
1000daf3  mov eax, dword ptr [esp + 0x1c]
1000daf7  inc eax
1000daf8  cmp eax, 3
1000dafb  mov dword ptr [esp + 0x1c], eax
1000daff  jl 0x1000d9be
1000db05  jmp 0x1000db1d
1000db07  push 0
1000db09  push 0
1000db0b  call 0x10001220
1000db10  mov eax, dword ptr [esp + 0x34]
1000db14  add esp, 8
1000db17  test eax, eax
1000db19  je 0x1000db58
1000db1b  jmp 0x1000db46
1000db1d  mov eax, dword ptr [esp + 0x20]
1000db21  mov ecx, dword ptr [esp + 0x28]
1000db25  mov edx, dword ptr [esp + 0x24]
1000db29  push -1
1000db2b  push 0
1000db2d  mov dword ptr [esi + 0x26], eax
1000db30  mov dword ptr [esi + 0x2a], ecx
1000db33  mov dword ptr [esi + 0x2e], edx
1000db36  call 0x10001220
1000db3b  mov eax, dword ptr [esp + 0x34]
1000db3f  add esp, 8
1000db42  test eax, eax
1000db44  je 0x1000db58
1000db46  mov ecx, dword ptr [esi + 0x26]
1000db49  mov dword ptr [eax + 4], ecx
1000db4c  mov edx, dword ptr [esi + 0x2a]
1000db4f  mov dword ptr [eax + 8], edx
1000db52  mov ecx, dword ptr [esi + 0x2e]
1000db55  mov dword ptr [eax + 0xc], ecx
1000db58  mov edx, dword ptr [esi + 0x26]
1000db5b  mov dword ptr [esp + 0x50], edx
1000db5f  mov eax, dword ptr [esi + 0x2a]
1000db62  lea edx, [esp + 0x44]
1000db66  mov dword ptr [esp + 0x54], eax
1000db6a  mov ecx, dword ptr [esi + 0x2e]
1000db6d  push edx
1000db6e  push 0x18
1000db70  push 8
1000db72  mov dword ptr [esp + 0x64], ecx
1000db76  call 0x10019510
1000db7b  add esp, 0xc
1000db7e  pop edi
1000db7f  pop esi
1000db80  pop ebp
1000db81  pop ebx
1000db82  add esp, 0x4c
1000db85  ret 
1000db86  mov eax, 1
1000db8b  jmp 0x1000d78e
