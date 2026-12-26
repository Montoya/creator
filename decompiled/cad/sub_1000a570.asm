1000a570  sub esp, 0x34
1000a573  mov ecx, dword ptr [0x1001bc6c]
1000a579  push ebx
1000a57a  push ebp
1000a57b  push esi
1000a57c  xor eax, eax
1000a57e  xor esi, esi
1000a580  cmp ecx, eax
1000a582  push edi
1000a583  mov dword ptr [esp + 0x28], esi
1000a587  mov dword ptr [esp + 0x24], eax
1000a58b  mov dword ptr [esp + 0x38], eax
1000a58f  jle 0x1000ac08
1000a595  lea ecx, [eax + eax*8]
1000a598  lea edx, [eax + ecx*2]
1000a59b  mov eax, dword ptr [0x1001bc5c]
1000a5a0  lea eax, [eax + edx*8]
1000a5a3  test eax, eax
1000a5a5  mov dword ptr [esp + 0x18], eax
1000a5a9  je 0x1000abe6
1000a5af  mov ecx, eax
1000a5b1  push 0
1000a5b3  mov dx, word ptr [ecx]
1000a5b6  push edx
1000a5b7  call 0x10001370
1000a5bc  mov eax, dword ptr [eax + 0x3a]
1000a5bf  add esp, 8
1000a5c2  and eax, 0x100
1000a5c7  cmp eax, 0x100
1000a5cc  jne 0x1000abe6
1000a5d2  mov ecx, dword ptr [esp + 0x18]
1000a5d6  xor esi, esi
1000a5d8  mov dword ptr [esp + 0x14], esi
1000a5dc  mov dword ptr [esp + 0x20], esi
1000a5e0  mov dx, word ptr [ecx]
1000a5e3  push esi
1000a5e4  push edx
1000a5e5  call 0x10001370
1000a5ea  add esp, 8
1000a5ed  lea ecx, [esp + 0x14]
1000a5f1  lea edx, [esp + 0x20]
1000a5f5  push ecx
1000a5f6  push edx
1000a5f7  push eax
1000a5f8  call 0x1000a500
1000a5fd  add esp, 0xc
1000a600  cmp word ptr [esp + 0x20], si
1000a605  je 0x1000abe6
1000a60b  cmp word ptr [esp + 0x14], si
1000a610  je 0x1000abe6
1000a616  mov eax, dword ptr [esp + 0x18]
1000a61a  push esi
1000a61b  mov ebp, dword ptr [eax + 0x84]
1000a621  and ebp, 0xfeffffff
1000a627  mov dword ptr [eax + 0x84], ebp
1000a62d  mov ax, word ptr [eax]
1000a630  push eax
1000a631  call 0x10001370
1000a636  mov ebx, dword ptr [eax + 0x10]
1000a639  add esp, 8
1000a63c  mov ebp, dword ptr [ebx + 0x3a]
1000a63f  push esi
1000a640  mov ecx, ebp
1000a642  and ecx, 0xfffffffd
1000a645  mov dword ptr [ebx + 0x3a], ecx
1000a648  mov edx, dword ptr [esp + 0x24]
1000a64c  push edx
1000a64d  call 0x10001370
1000a652  add esp, 8
1000a655  mov dword ptr [esp + 0x3c], eax
1000a659  mov eax, dword ptr [esp + 0x14]
1000a65d  push esi
1000a65e  push eax
1000a65f  call 0x10001370
1000a664  mov ecx, dword ptr [esp + 0x28]
1000a668  add esp, 8
1000a66b  mov dword ptr [esp + 0x40], eax
1000a66f  mov dword ptr [0x1001bc78], esi
1000a675  push 8
1000a677  push ecx
1000a678  call 0x10007900
1000a67d  mov edi, dword ptr [0x1001bc78]
1000a683  add esp, 8
1000a686  test edi, edi
1000a688  mov dword ptr [esp + 0x2c], edi
1000a68c  je 0x1000a6c6
1000a68e  mov eax, dword ptr [esp + 0x24]
1000a692  mov edx, edi
1000a694  lea esi, [edx*4]
1000a69b  push esi
1000a69c  push eax
1000a69d  call dword ptr [0x1001a084]
1000a6a3  mov ecx, esi
1000a6a5  mov esi, dword ptr [0x1001bc80]
1000a6ab  mov edx, ecx
1000a6ad  mov edi, eax
1000a6af  shr ecx, 2
1000a6b2  rep movsd dword ptr es:[edi], dword ptr [esi]
1000a6b4  mov ecx, edx
1000a6b6  add esp, 8
1000a6b9  and ecx, 3
1000a6bc  mov dword ptr [esp + 0x24], eax
1000a6c0  rep movsb byte ptr es:[edi], byte ptr [esi]
1000a6c2  mov edi, dword ptr [esp + 0x2c]
1000a6c6  mov eax, dword ptr [esp + 0x14]
1000a6ca  push 8
1000a6cc  push eax
1000a6cd  mov dword ptr [0x1001bc78], 0
1000a6d7  call 0x10007900
1000a6dc  mov eax, dword ptr [0x1001bc78]
1000a6e1  add esp, 8
1000a6e4  test eax, eax
1000a6e6  mov dword ptr [esp + 0x1c], eax
1000a6ea  je 0x1000a724
1000a6ec  mov edx, dword ptr [esp + 0x28]
1000a6f0  mov ecx, eax
1000a6f2  lea esi, [ecx*4]
1000a6f9  push esi
1000a6fa  push edx
1000a6fb  call dword ptr [0x1001a084]
1000a701  mov ecx, esi
1000a703  mov esi, dword ptr [0x1001bc80]
1000a709  mov dword ptr [esp + 0x30], eax
1000a70d  mov edi, eax
1000a70f  mov eax, ecx
1000a711  add esp, 8
1000a714  shr ecx, 2
1000a717  rep movsd dword ptr es:[edi], dword ptr [esi]
1000a719  mov ecx, eax
1000a71b  and ecx, 3
1000a71e  rep movsb byte ptr es:[edi], byte ptr [esi]
1000a720  mov edi, dword ptr [esp + 0x2c]
1000a724  xor ecx, ecx
1000a726  mov dword ptr [ebx + 0x3a], ebp
1000a729  cmp edi, ecx
1000a72b  mov dword ptr [esp + 0x10], ecx
1000a72f  jle 0x1000a751
1000a731  movsx edx, word ptr [esp + 0x14]
1000a736  xor eax, eax
1000a738  mov esi, dword ptr [esp + 0x24]
1000a73c  cmp dword ptr [esi + eax*4], edx
1000a73f  je 0x1000abe6
1000a745  mov edi, dword ptr [esp + 0x2c]
1000a749  inc ecx
1000a74a  movsx eax, cx
1000a74d  cmp eax, edi
1000a74f  jl 0x1000a738
1000a751  movsx ecx, word ptr [esp + 0x20]
1000a756  mov edx, dword ptr [0x1001bc58]
1000a75c  mov eax, dword ptr [edx + ecx*4]
1000a75f  push eax
1000a760  call 0x100083c0
1000a765  add esp, 4
1000a768  test eax, eax
1000a76a  jne 0x1000a799
1000a76c  xor esi, esi
1000a76e  test edi, edi
1000a770  jle 0x1000a7a1
1000a772  mov ebx, dword ptr [esp + 0x24]
1000a776  mov ecx, dword ptr [ebx + eax*4]
1000a779  mov edx, dword ptr [0x1001bc58]
1000a77f  mov eax, dword ptr [edx + ecx*4]
1000a782  push eax
1000a783  call 0x100083c0
1000a788  add esp, 4
1000a78b  test eax, eax
1000a78d  jne 0x1000a799
1000a78f  inc esi
1000a790  movsx eax, si
1000a793  cmp eax, edi
1000a795  jl 0x1000a776
1000a797  jmp 0x1000a7a1
1000a799  mov dword ptr [esp + 0x10], 2
1000a7a1  movsx ecx, word ptr [esp + 0x14]
1000a7a6  mov edx, dword ptr [0x1001bc58]
1000a7ac  mov eax, dword ptr [edx + ecx*4]
1000a7af  push eax
1000a7b0  call 0x100083c0
1000a7b5  add esp, 4
1000a7b8  test eax, eax
1000a7ba  jne 0x1000a7ed
1000a7bc  mov ebp, dword ptr [esp + 0x1c]
1000a7c0  xor esi, esi
1000a7c2  test ebp, ebp
1000a7c4  jle 0x1000a7f7
1000a7c6  mov ebx, dword ptr [esp + 0x28]
1000a7ca  mov ecx, dword ptr [ebx + eax*4]
1000a7cd  mov edx, dword ptr [0x1001bc58]
1000a7d3  mov eax, dword ptr [edx + ecx*4]
1000a7d6  push eax
1000a7d7  call 0x100083c0
1000a7dc  add esp, 4
1000a7df  test eax, eax
1000a7e1  jne 0x1000a7ed
1000a7e3  inc esi
1000a7e4  movsx eax, si
1000a7e7  cmp eax, ebp
1000a7e9  jl 0x1000a7ca
1000a7eb  jmp 0x1000a7f7
1000a7ed  mov eax, dword ptr [esp + 0x10]
1000a7f1  or al, 1
1000a7f3  mov dword ptr [esp + 0x10], eax
1000a7f7  cmp word ptr [esp + 0x10], 0
1000a7fd  jne 0x1000a95d
1000a803  mov ebp, dword ptr [esp + 0x18]
1000a807  push 0
1000a809  mov cx, word ptr [ebp]
1000a80d  push ecx
1000a80e  call 0x10001370
1000a813  mov esi, eax
1000a815  add esp, 8
1000a818  test esi, esi
1000a81a  je 0x1000a961
1000a820  cmp word ptr [esi + 6], 0
1000a825  je 0x1000a83f
1000a827  mov edx, dword ptr [esi + 0x3a]
1000a82a  and edx, 0x804
1000a830  cmp edx, 0x804
1000a836  je 0x1000a83f
1000a838  mov esi, dword ptr [esi + 0x10]
1000a83b  test esi, esi
1000a83d  jne 0x1000a820
1000a83f  test esi, esi
1000a841  je 0x1000a961
1000a847  cmp word ptr [esi + 6], 0
1000a84c  je 0x1000a961
1000a852  mov eax, dword ptr [esi + 8]
1000a855  test eax, eax
1000a857  je 0x1000a961
1000a85d  add esi, eax
1000a85f  mov ebx, 0x800
1000a864  mov eax, dword ptr [esi + 0x3a]
1000a867  and eax, 0x100
1000a86c  cmp eax, 0x100
1000a871  jne 0x1000a8d4
1000a873  mov eax, dword ptr [esi + 8]
1000a876  test eax, eax
1000a878  je 0x1000a8d4
1000a87a  lea ecx, [esp + 0x30]
1000a87e  lea edx, [esp + 0x34]
1000a882  push ecx
1000a883  xor eax, eax
1000a885  push edx
1000a886  push esi
1000a887  mov dword ptr [esp + 0x40], eax
1000a88b  mov dword ptr [esp + 0x3c], eax
1000a88f  call 0x1000a500
1000a894  mov eax, dword ptr [esp + 0x40]
1000a898  add esp, 0xc
1000a89b  test ax, ax
1000a89e  je 0x1000a8d4
1000a8a0  cmp word ptr [esp + 0x30], 0
1000a8a6  je 0x1000a8d4
1000a8a8  push 0
1000a8aa  push eax
1000a8ab  call 0x10001370
1000a8b0  add esp, 8
1000a8b3  test eax, eax
1000a8b5  je 0x1000a8bc
1000a8b7  test dword ptr [eax + 0x3a], ebx
1000a8ba  jne 0x1000a8e1
1000a8bc  mov eax, dword ptr [esp + 0x30]
1000a8c0  push 0
1000a8c2  push eax
1000a8c3  call 0x10001370
1000a8c8  add esp, 8
1000a8cb  test eax, eax
1000a8cd  je 0x1000a8d4
1000a8cf  test dword ptr [eax + 0x3a], ebx
1000a8d2  jne 0x1000a8e1
1000a8d4  mov eax, dword ptr [esi + 0xc]
1000a8d7  test eax, eax
1000a8d9  je 0x1000a8df
1000a8db  add esi, eax
1000a8dd  jmp 0x1000a864
1000a8df  xor eax, eax
1000a8e1  test eax, eax
1000a8e3  je 0x1000a961
1000a8e5  mov dx, word ptr [eax + 6]
1000a8e9  mov eax, dword ptr [0x1001bc58]
1000a8ee  movsx ecx, dx
1000a8f1  mov esi, dword ptr [eax + ecx*4]
1000a8f4  xor ecx, ecx
1000a8f6  test edi, edi
1000a8f8  jle 0x1000a912
1000a8fa  mov ebx, dword ptr [esp + 0x24]
1000a8fe  xor eax, eax
1000a900  cmp word ptr [ebx + eax*4], dx
1000a904  je 0x1000ac2a
1000a90a  inc ecx
1000a90b  movsx eax, cx
1000a90e  cmp eax, edi
1000a910  jl 0x1000a900
1000a912  mov ebx, 0x1000000
1000a917  mov eax, dword ptr [esp + 0x1c]
1000a91b  xor ecx, ecx
1000a91d  test eax, eax
1000a91f  jle 0x1000a96c
1000a921  xor eax, eax
1000a923  mov ebp, dword ptr [esp + 0x28]
1000a927  cmp word ptr [ebp + eax*4], dx
1000a92c  je 0x1000a93c
1000a92e  mov ebp, dword ptr [esp + 0x1c]
1000a932  inc ecx
1000a933  movsx eax, cx
1000a936  cmp eax, ebp
1000a938  jl 0x1000a923
1000a93a  jmp 0x1000a968
1000a93c  mov ecx, dword ptr [esp + 0x10]
1000a940  mov eax, dword ptr [esi + 0x84]
1000a946  or ecx, 1
1000a949  test ebx, eax
1000a94b  mov dword ptr [esp + 0x10], ecx
1000a94f  je 0x1000a968
1000a951  mov ebp, dword ptr [esp + 0x18]
1000a955  or dword ptr [ebp + 0x84], ebx
1000a95b  jmp 0x1000a96c
1000a95d  mov ebp, dword ptr [esp + 0x18]
1000a961  mov ebx, 0x1000000
1000a966  jmp 0x1000a96c
1000a968  mov ebp, dword ptr [esp + 0x18]
1000a96c  cmp word ptr [esp + 0x10], 0
1000a972  jne 0x1000aa7d
1000a978  xor esi, esi
1000a97a  test edi, edi
1000a97c  jle 0x1000a9bd
1000a97e  xor eax, eax
1000a980  mov ecx, dword ptr [esp + 0x24]
1000a984  push 0
1000a986  mov dx, word ptr [ecx + eax*4]
1000a98a  push edx
1000a98b  call 0x10001370
1000a990  mov eax, dword ptr [eax + 0x3a]
1000a993  add esp, 8
1000a996  and eax, 0x68
1000a999  cmp al, 0x40
1000a99b  je 0x1000a9a7
1000a99d  inc esi
1000a99e  movsx eax, si
1000a9a1  cmp eax, edi
1000a9a3  jl 0x1000a980
1000a9a5  jmp 0x1000a9bd
1000a9a7  mov eax, dword ptr [ebp + 0x84]
1000a9ad  mov dword ptr [esp + 0x10], 2
1000a9b5  or eax, ebx
1000a9b7  mov dword ptr [ebp + 0x84], eax
1000a9bd  mov eax, dword ptr [esp + 0x1c]
1000a9c1  xor esi, esi
1000a9c3  test eax, eax
1000a9c5  jle 0x1000aa0d
1000a9c7  xor eax, eax
1000a9c9  mov ecx, dword ptr [esp + 0x28]
1000a9cd  push 0
1000a9cf  mov dx, word ptr [ecx + eax*4]
1000a9d3  push edx
1000a9d4  call 0x10001370
1000a9d9  mov eax, dword ptr [eax + 0x3a]
1000a9dc  add esp, 8
1000a9df  and eax, 0x68
1000a9e2  cmp al, 0x40
1000a9e4  je 0x1000a9f4
1000a9e6  mov ecx, dword ptr [esp + 0x1c]
1000a9ea  inc esi
1000a9eb  movsx eax, si
1000a9ee  cmp eax, ecx
1000a9f0  jl 0x1000a9c9
1000a9f2  jmp 0x1000aa0d
1000a9f4  mov ecx, dword ptr [esp + 0x10]
1000a9f8  mov eax, dword ptr [ebp + 0x84]
1000a9fe  or ecx, 1
1000aa01  or eax, ebx
1000aa03  mov dword ptr [esp + 0x10], ecx
1000aa07  mov dword ptr [ebp + 0x84], eax
1000aa0d  cmp word ptr [esp + 0x10], 0
1000aa13  jne 0x1000aa7d
1000aa15  xor esi, esi
1000aa17  test edi, edi
1000aa19  jle 0x1000aa44
1000aa1b  mov ebx, dword ptr [esp + 0x24]
1000aa1f  xor eax, eax
1000aa21  mov cx, word ptr [ebx + eax*4]
1000aa25  push ecx
1000aa26  call 0x1000ac50
1000aa2b  add esp, 4
1000aa2e  test eax, eax
1000aa30  jne 0x1000aa3c
1000aa32  inc esi
1000aa33  movsx eax, si
1000aa36  cmp eax, edi
1000aa38  jl 0x1000aa21
1000aa3a  jmp 0x1000aa44
1000aa3c  mov dword ptr [esp + 0x10], 2
1000aa44  mov eax, dword ptr [esp + 0x1c]
1000aa48  xor esi, esi
1000aa4a  test eax, eax
1000aa4c  jle 0x1000aa7d
1000aa4e  mov ebx, dword ptr [esp + 0x28]
1000aa52  mov edi, dword ptr [esp + 0x1c]
1000aa56  xor eax, eax
1000aa58  mov dx, word ptr [ebx + eax*4]
1000aa5c  push edx
1000aa5d  call 0x1000ac50
1000aa62  add esp, 4
1000aa65  test eax, eax
1000aa67  jne 0x1000aa73
1000aa69  inc esi
1000aa6a  movsx eax, si
1000aa6d  cmp eax, edi
1000aa6f  jl 0x1000aa58
1000aa71  jmp 0x1000aa7d
1000aa73  mov eax, dword ptr [esp + 0x10]
1000aa77  or al, 1
1000aa79  mov dword ptr [esp + 0x10], eax
1000aa7d  mov eax, dword ptr [esp + 0x10]
1000aa81  test ax, ax
1000aa84  jne 0x1000aa8f
1000aa86  mov eax, 1
1000aa8b  mov dword ptr [esp + 0x10], eax
1000aa8f  cmp ax, 1
1000aa93  je 0x1000aaaa
1000aa95  cmp ax, 2
1000aa99  je 0x1000aaaa
1000aa9b  and dword ptr [ebp + 0x84], 0xfeffffff
1000aaa5  jmp 0x1000abe6
1000aaaa  mov ax, word ptr [ebp]
1000aaae  push 0
1000aab0  push eax
1000aab1  call 0x10001370
1000aab6  mov esi, dword ptr [eax + 0x10]
1000aab9  add esp, 8
1000aabc  mov ebx, dword ptr [esi + 0x3a]
1000aabf  mov ecx, ebx
1000aac1  and ecx, 0xfffffffd
1000aac4  cmp word ptr [esp + 0x10], 1
1000aaca  mov dword ptr [esi + 0x3a], ecx
1000aacd  mov dword ptr [0x1001bc78], 0
1000aad7  jne 0x1000ab01
1000aad9  mov eax, dword ptr [esp + 0x3c]
1000aadd  push 8
1000aadf  mov ecx, dword ptr [eax + 0x3a]
1000aae2  or ch, 8
1000aae5  mov dword ptr [eax + 0x3a], ecx
1000aae8  mov edx, dword ptr [esp + 0x24]
1000aaec  push edx
1000aaed  call 0x10007900
1000aaf2  mov eax, dword ptr [esp + 0x28]
1000aaf6  add esp, 8
1000aaf9  push 0x800
1000aafe  push eax
1000aaff  jmp 0x1000ab27
1000ab01  mov eax, dword ptr [esp + 0x40]
1000ab05  push 8
1000ab07  mov ecx, dword ptr [eax + 0x3a]
1000ab0a  or ch, 8
1000ab0d  mov dword ptr [eax + 0x3a], ecx
1000ab10  mov ecx, dword ptr [esp + 0x18]
1000ab14  push ecx
1000ab15  call 0x10007900
1000ab1a  mov edx, dword ptr [esp + 0x1c]
1000ab1e  add esp, 8
1000ab21  push 0x800
1000ab26  push edx
1000ab27  call 0x10007900
1000ab2c  add esp, 8
1000ab2f  mov dword ptr [esi + 0x3a], ebx
1000ab32  call 0x10008d10
1000ab37  mov ebx, eax
1000ab39  test ebx, ebx
1000ab3b  je 0x1000abe6
1000ab41  mov edi, dword ptr [ebx + 0x3a]
1000ab44  mov ax, word ptr [ebx + 6]
1000ab48  or edi, 0x804
1000ab4e  push 3
1000ab50  push eax
1000ab51  mov dword ptr [ebx + 0x3a], edi
1000ab54  call 0x10001370
1000ab59  add esp, 8
1000ab5c  cmp word ptr [esp + 0x10], 1
1000ab62  mov edi, eax
1000ab64  push 0
1000ab66  jne 0x1000ab81
1000ab68  mov ecx, dword ptr [esp + 0x24]
1000ab6c  push ecx
1000ab6d  call 0x10001370
1000ab72  mov esi, dword ptr [eax + 0x10]
1000ab75  add esp, 8
1000ab78  mov dx, word ptr [esi + 6]
1000ab7c  push 3
1000ab7e  push edx
1000ab7f  jmp 0x1000ab98
1000ab81  mov eax, dword ptr [esp + 0x18]
1000ab85  push eax
1000ab86  call 0x10001370
1000ab8b  mov esi, dword ptr [eax + 0x10]
1000ab8e  add esp, 8
1000ab91  mov cx, word ptr [esi + 6]
1000ab95  push 3
1000ab97  push ecx
1000ab98  call 0x10001370
1000ab9d  add esp, 8
1000aba0  test edi, edi
1000aba2  je 0x1000abe6
1000aba4  test eax, eax
1000aba6  je 0x1000abe6
1000aba8  mov edx, dword ptr [eax + 0x12]
1000abab  cmp esi, ebx
1000abad  mov dword ptr [edi + 0x12], edx
1000abb0  mov ecx, dword ptr [eax + 0x16]
1000abb3  mov dword ptr [edi + 0x16], ecx
1000abb6  mov edx, dword ptr [eax + 0x1a]
1000abb9  mov dword ptr [edi + 0x1a], edx
1000abbc  je 0x1000abe6
1000abbe  mov eax, dword ptr [esi + 0x26]
1000abc1  mov ebp, dword ptr [edi + 0x12]
1000abc4  mov edx, dword ptr [edi + 0x16]
1000abc7  add ebp, eax
1000abc9  mov dword ptr [edi + 0x12], ebp
1000abcc  mov ecx, dword ptr [esi + 0x2a]
1000abcf  add edx, ecx
1000abd1  mov ecx, dword ptr [edi + 0x1a]
1000abd4  mov dword ptr [edi + 0x16], edx
1000abd7  mov edx, dword ptr [esi + 0x2e]
1000abda  add ecx, edx
1000abdc  mov dword ptr [edi + 0x1a], ecx
1000abdf  mov esi, dword ptr [esi + 0x10]
1000abe2  cmp esi, ebx
1000abe4  jne 0x1000abbe
1000abe6  mov eax, dword ptr [esp + 0x38]
1000abea  mov ecx, dword ptr [0x1001bc6c]
1000abf0  inc eax
1000abf1  mov dword ptr [esp + 0x38], eax
1000abf5  movsx eax, ax
1000abf8  cmp eax, ecx
1000abfa  jl 0x1000a595
1000ac00  mov eax, dword ptr [esp + 0x24]
1000ac04  mov esi, dword ptr [esp + 0x28]
1000ac08  mov edi, dword ptr [0x1001a094]
1000ac0e  test eax, eax
1000ac10  je 0x1000ac18
1000ac12  push eax
1000ac13  call edi
1000ac15  add esp, 4
1000ac18  test esi, esi
1000ac1a  je 0x1000ac22
1000ac1c  push esi
1000ac1d  call edi
1000ac1f  add esp, 4
1000ac22  pop edi
1000ac23  pop esi
1000ac24  pop ebp
1000ac25  pop ebx
1000ac26  add esp, 0x34
1000ac29  ret 
1000ac2a  mov eax, dword ptr [esi + 0x84]
1000ac30  mov ebx, 0x1000000
1000ac35  test ebx, eax
1000ac37  mov dword ptr [esp + 0x10], 2
1000ac3f  je 0x1000a917
1000ac45  or dword ptr [ebp + 0x84], ebx
1000ac4b  jmp 0x1000a917
