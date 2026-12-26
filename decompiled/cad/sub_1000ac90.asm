1000ac90  sub esp, 0x1c
1000ac93  mov eax, dword ptr [0x1001bc78]
1000ac98  push ebx
1000ac99  push ebp
1000ac9a  xor ebx, ebx
1000ac9c  mov ebp, eax
1000ac9e  push esi
1000ac9f  cmp eax, ebx
1000aca1  push edi
1000aca2  mov dword ptr [esp + 0x10], ebx
1000aca6  mov dword ptr [esp + 0x14], ebx
1000acaa  mov dword ptr [esp + 0x1c], ebx
1000acae  mov dword ptr [esp + 0x24], ebx
1000acb2  mov dword ptr [esp + 0x28], ebp
1000acb6  je 0x1000ace5
1000acb8  lea esi, [ebp*4]
1000acbf  push esi
1000acc0  call dword ptr [0x1001a088]
1000acc6  mov ecx, esi
1000acc8  mov esi, dword ptr [0x1001bc80]
1000acce  mov dword ptr [esp + 0x28], eax
1000acd2  mov edi, eax
1000acd4  mov eax, ecx
1000acd6  add esp, 4
1000acd9  shr ecx, 2
1000acdc  rep movsd dword ptr es:[edi], dword ptr [esi]
1000acde  mov ecx, eax
1000ace0  and ecx, 3
1000ace3  rep movsb byte ptr es:[edi], byte ptr [esi]
1000ace5  mov esi, dword ptr [esp + 0x30]
1000ace9  push ebx
1000acea  push esi
1000aceb  call 0x10001370
1000acf0  mov ecx, dword ptr [eax + 0x3a]
1000acf3  add esp, 8
1000acf6  and ecx, 0x100
1000acfc  cmp ecx, 0x100
1000ad02  jne 0x1000af8e
1000ad08  push ebx
1000ad09  push esi
1000ad0a  mov dword ptr [esp + 0x20], ebx
1000ad0e  mov dword ptr [esp + 0x28], ebx
1000ad12  call 0x10001370
1000ad17  add esp, 8
1000ad1a  lea edx, [esp + 0x18]
1000ad1e  lea ecx, [esp + 0x20]
1000ad22  push edx
1000ad23  push ecx
1000ad24  push eax
1000ad25  call 0x1000a500
1000ad2a  mov eax, dword ptr [esp + 0x2c]
1000ad2e  add esp, 0xc
1000ad31  cmp ax, bx
1000ad34  je 0x1000af8e
1000ad3a  cmp word ptr [esp + 0x18], bx
1000ad3f  je 0x1000af8e
1000ad45  push 8
1000ad47  push eax
1000ad48  mov dword ptr [0x1001bc78], ebx
1000ad4e  call 0x10007900
1000ad53  mov ebp, dword ptr [0x1001bc78]
1000ad59  add esp, 8
1000ad5c  cmp ebp, ebx
1000ad5e  mov ebx, dword ptr [0x1001a084]
1000ad64  je 0x1000ad91
1000ad66  lea esi, [ebp*4]
1000ad6d  push esi
1000ad6e  push 0
1000ad70  call ebx
1000ad72  mov ecx, esi
1000ad74  mov esi, dword ptr [0x1001bc80]
1000ad7a  mov edx, ecx
1000ad7c  mov edi, eax
1000ad7e  shr ecx, 2
1000ad81  rep movsd dword ptr es:[edi], dword ptr [esi]
1000ad83  mov ecx, edx
1000ad85  add esp, 8
1000ad88  and ecx, 3
1000ad8b  mov dword ptr [esp + 0x14], eax
1000ad8f  rep movsb byte ptr es:[edi], byte ptr [esi]
1000ad91  mov eax, dword ptr [esp + 0x18]
1000ad95  push 8
1000ad97  push eax
1000ad98  mov dword ptr [0x1001bc78], 0
1000ada2  call 0x10007900
1000ada7  mov eax, dword ptr [0x1001bc78]
1000adac  add esp, 8
1000adaf  test eax, eax
1000adb1  mov dword ptr [esp + 0x30], eax
1000adb5  je 0x1000ade6
1000adb7  lea esi, [eax*4]
1000adbe  push esi
1000adbf  push 0
1000adc1  call ebx
1000adc3  mov ecx, esi
1000adc5  mov esi, dword ptr [0x1001bc80]
1000adcb  mov ebx, eax
1000adcd  mov edx, ecx
1000adcf  mov edi, ebx
1000add1  add esp, 8
1000add4  shr ecx, 2
1000add7  rep movsd dword ptr es:[edi], dword ptr [esi]
1000add9  mov ecx, edx
1000addb  mov dword ptr [esp + 0x1c], ebx
1000addf  and ecx, 3
1000ade2  rep movsb byte ptr es:[edi], byte ptr [esi]
1000ade4  jmp 0x1000adea
1000ade6  mov ebx, dword ptr [esp + 0x1c]
1000adea  xor eax, eax
1000adec  xor ecx, ecx
1000adee  cmp ebp, eax
1000adf0  mov dword ptr [esp + 0x10], eax
1000adf4  jle 0x1000ae14
1000adf6  movsx edx, word ptr [esp + 0x18]
1000adfb  mov esi, dword ptr [esp + 0x14]
1000adff  cmp dword ptr [esi + eax*4], edx
1000ae02  je 0x1000af88
1000ae08  inc ecx
1000ae09  movsx eax, cx
1000ae0c  cmp eax, ebp
1000ae0e  jl 0x1000adfb
1000ae10  mov ebx, dword ptr [esp + 0x1c]
1000ae14  movsx eax, word ptr [esp + 0x20]
1000ae19  mov ecx, dword ptr [0x1001bc58]
1000ae1f  mov edx, dword ptr [ecx + eax*4]
1000ae22  push edx
1000ae23  call 0x100083c0
1000ae28  add esp, 4
1000ae2b  test eax, eax
1000ae2d  je 0x1000aff3
1000ae33  mov dword ptr [esp + 0x10], 2
1000ae3b  mov edi, dword ptr [esp + 0x14]
1000ae3f  movsx eax, word ptr [esp + 0x18]
1000ae44  mov ecx, dword ptr [0x1001bc58]
1000ae4a  mov edx, dword ptr [ecx + eax*4]
1000ae4d  push edx
1000ae4e  call 0x100083c0
1000ae53  add esp, 4
1000ae56  test eax, eax
1000ae58  jne 0x1000ae8d
1000ae5a  mov eax, dword ptr [esp + 0x30]
1000ae5e  xor esi, esi
1000ae60  test eax, eax
1000ae62  jle 0x1000ae97
1000ae64  xor eax, eax
1000ae66  mov eax, dword ptr [ebx + eax*4]
1000ae69  mov ecx, dword ptr [0x1001bc58]
1000ae6f  mov edx, dword ptr [ecx + eax*4]
1000ae72  push edx
1000ae73  call 0x100083c0
1000ae78  add esp, 4
1000ae7b  test eax, eax
1000ae7d  jne 0x1000ae8d
1000ae7f  mov ecx, dword ptr [esp + 0x30]
1000ae83  inc esi
1000ae84  movsx eax, si
1000ae87  cmp eax, ecx
1000ae89  jl 0x1000ae66
1000ae8b  jmp 0x1000ae97
1000ae8d  mov eax, dword ptr [esp + 0x10]
1000ae91  or al, 1
1000ae93  mov dword ptr [esp + 0x10], eax
1000ae97  cmp word ptr [esp + 0x10], 0
1000ae9d  jne 0x1000af88
1000aea3  xor esi, esi
1000aea5  test ebp, ebp
1000aea7  jle 0x1000aed7
1000aea9  xor eax, eax
1000aeab  mov ax, word ptr [edi + eax*4]
1000aeaf  push 0
1000aeb1  push eax
1000aeb2  call 0x10001370
1000aeb7  mov ecx, dword ptr [eax + 0x3a]
1000aeba  add esp, 8
1000aebd  and ecx, 0x68
1000aec0  cmp cl, 0x40
1000aec3  je 0x1000aecf
1000aec5  inc esi
1000aec6  movsx eax, si
1000aec9  cmp eax, ebp
1000aecb  jl 0x1000aeab
1000aecd  jmp 0x1000aed7
1000aecf  mov dword ptr [esp + 0x10], 2
1000aed7  mov eax, dword ptr [esp + 0x30]
1000aedb  xor esi, esi
1000aedd  test eax, eax
1000aedf  jle 0x1000af14
1000aee1  xor eax, eax
1000aee3  mov dx, word ptr [ebx + eax*4]
1000aee7  push 0
1000aee9  push edx
1000aeea  call 0x10001370
1000aeef  mov eax, dword ptr [eax + 0x3a]
1000aef2  add esp, 8
1000aef5  and eax, 0x68
1000aef8  cmp al, 0x40
1000aefa  je 0x1000af0a
1000aefc  mov ecx, dword ptr [esp + 0x30]
1000af00  inc esi
1000af01  movsx eax, si
1000af04  cmp eax, ecx
1000af06  jl 0x1000aee3
1000af08  jmp 0x1000af14
1000af0a  mov eax, dword ptr [esp + 0x10]
1000af0e  or al, 1
1000af10  mov dword ptr [esp + 0x10], eax
1000af14  cmp word ptr [esp + 0x10], 0
1000af1a  jne 0x1000af88
1000af1c  xor esi, esi
1000af1e  test ebp, ebp
1000af20  jle 0x1000af47
1000af22  xor eax, eax
1000af24  mov cx, word ptr [edi + eax*4]
1000af28  push ecx
1000af29  call 0x1000ac50
1000af2e  add esp, 4
1000af31  test eax, eax
1000af33  jne 0x1000af3f
1000af35  inc esi
1000af36  movsx eax, si
1000af39  cmp eax, ebp
1000af3b  jl 0x1000af24
1000af3d  jmp 0x1000af47
1000af3f  mov dword ptr [esp + 0x10], 2
1000af47  mov edi, dword ptr [esp + 0x30]
1000af4b  xor esi, esi
1000af4d  test edi, edi
1000af4f  jle 0x1000af78
1000af51  xor eax, eax
1000af53  mov dx, word ptr [ebx + eax*4]
1000af57  push edx
1000af58  call 0x1000ac50
1000af5d  add esp, 4
1000af60  test eax, eax
1000af62  jne 0x1000af6e
1000af64  inc esi
1000af65  movsx eax, si
1000af68  cmp eax, edi
1000af6a  jl 0x1000af53
1000af6c  jmp 0x1000af78
1000af6e  mov eax, dword ptr [esp + 0x10]
1000af72  or al, 1
1000af74  mov dword ptr [esp + 0x10], eax
1000af78  cmp word ptr [esp + 0x10], 0
1000af7e  jne 0x1000af88
1000af80  mov dword ptr [esp + 0x10], 1
1000af88  mov ebp, dword ptr [esp + 0x28]
1000af8c  xor ebx, ebx
1000af8e  cmp ebp, ebx
1000af90  mov dword ptr [0x1001bc78], ebp
1000af96  je 0x1000afaa
1000af98  mov eax, dword ptr [esp + 0x24]
1000af9c  mov edi, dword ptr [0x1001bc80]
1000afa2  mov ecx, ebp
1000afa4  mov esi, eax
1000afa6  rep movsd dword ptr es:[edi], dword ptr [esi]
1000afa8  jmp 0x1000afae
1000afaa  mov eax, dword ptr [esp + 0x24]
1000afae  mov esi, dword ptr [0x1001a094]
1000afb4  cmp eax, ebx
1000afb6  je 0x1000afbe
1000afb8  push eax
1000afb9  call esi
1000afbb  add esp, 4
1000afbe  mov eax, dword ptr [esp + 0x14]
1000afc2  cmp eax, ebx
1000afc4  je 0x1000afcc
1000afc6  push eax
1000afc7  call esi
1000afc9  add esp, 4
1000afcc  mov eax, dword ptr [esp + 0x1c]
1000afd0  cmp eax, ebx
1000afd2  je 0x1000afda
1000afd4  push eax
1000afd5  call esi
1000afd7  add esp, 4
1000afda  cmp word ptr [esp + 0x10], 3
1000afe0  jne 0x1000afe6
1000afe2  mov dword ptr [esp + 0x10], ebx
1000afe6  movsx eax, word ptr [esp + 0x10]
1000afeb  pop edi
1000afec  pop esi
1000afed  pop ebp
1000afee  pop ebx
1000afef  add esp, 0x1c
1000aff2  ret 
1000aff3  xor esi, esi
1000aff5  test ebp, ebp
1000aff7  jle 0x1000ae3b
1000affd  xor eax, eax
1000afff  mov edi, dword ptr [esp + 0x14]
1000b003  mov ecx, dword ptr [0x1001bc58]
1000b009  mov eax, dword ptr [edi + eax*4]
1000b00c  mov edx, dword ptr [ecx + eax*4]
1000b00f  push edx
1000b010  call 0x100083c0
1000b015  add esp, 4
1000b018  test eax, eax
1000b01a  jne 0x1000b029
1000b01c  inc esi
1000b01d  movsx eax, si
1000b020  cmp eax, ebp
1000b022  jl 0x1000afff
1000b024  jmp 0x1000ae3f
1000b029  mov dword ptr [esp + 0x10], 2
1000b031  jmp 0x1000ae3f
