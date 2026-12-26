10011640  sub esp, 0x468
10011646  mov eax, 0x82000000
1001164b  push ebx
1001164c  push ebp
1001164d  push esi
1001164e  mov esi, dword ptr [esp + 0x478]
10011655  push edi
10011656  test dword ptr [esi + 0x3e], eax
10011659  jne 0x1001263a
1001165f  mov ebx, dword ptr [esp + 0x480]
10011666  test dword ptr [ebx + 0x3e], eax
10011669  jne 0x1001263a
1001166f  mov eax, dword ptr [esi + 0x1e]
10011672  xor edi, edi
10011674  cmp eax, edi
10011676  jne 0x100116c8
10011678  lea eax, [esp + 0x14]
1001167c  lea ecx, [esp + 0x14]
10011680  push eax
10011681  mov ax, word ptr [esi + 6]
10011685  lea edx, [esp + 0x18]
10011689  push ecx
1001168a  push edx
1001168b  push edi
1001168c  lea ecx, [esp + 0x4c]
10011690  push eax
10011691  lea edx, [esp + 0x34]
10011695  push ecx
10011696  lea eax, [esp + 0x4c]
1001169a  push edx
1001169b  push eax
1001169c  mov dword ptr [esp + 0x54], edi
100116a0  mov dword ptr [esp + 0x40], edi
100116a4  mov dword ptr [esp + 0x5c], edi
100116a8  call 0x10001260
100116ad  mov eax, dword ptr [esp + 0x40]
100116b1  add esp, 0x20
100116b4  cmp eax, edi
100116b6  je 0x100116c8
100116b8  mov eax, 1
100116bd  pop edi
100116be  pop esi
100116bf  pop ebp
100116c0  pop ebx
100116c1  add esp, 0x468
100116c7  ret 
100116c8  cmp dword ptr [ebx + 0x1e], edi
100116cb  jne 0x1001171d
100116cd  lea ecx, [esp + 0x14]
100116d1  lea edx, [esp + 0x14]
100116d5  push ecx
100116d6  mov cx, word ptr [ebx + 6]
100116da  lea eax, [esp + 0x18]
100116de  push edx
100116df  push eax
100116e0  push edi
100116e1  lea edx, [esp + 0x4c]
100116e5  push ecx
100116e6  lea eax, [esp + 0x34]
100116ea  push edx
100116eb  lea ecx, [esp + 0x4c]
100116ef  push eax
100116f0  push ecx
100116f1  mov dword ptr [esp + 0x54], edi
100116f5  mov dword ptr [esp + 0x40], edi
100116f9  mov dword ptr [esp + 0x5c], edi
100116fd  call 0x10001260
10011702  mov eax, dword ptr [esp + 0x40]
10011706  add esp, 0x20
10011709  cmp eax, edi
1001170b  je 0x1001171d
1001170d  mov eax, 1
10011712  pop edi
10011713  pop esi
10011714  pop ebp
10011715  pop ebx
10011716  add esp, 0x468
1001171c  ret 
1001171d  mov ecx, dword ptr [esi + 0x3a]
10011720  test cl, 1
10011723  jne 0x1001189f
10011729  mov edx, dword ptr [esp + 0x480]
10011730  mov eax, dword ptr [edx + 0x3a]
10011733  test al, 1
10011735  jne 0x1001189f
1001173b  cmp word ptr [edx + 6], 0
10011740  je 0x1001189f
10011746  mov edx, dword ptr [esp + 0x47c]
1001174d  mov esi, dword ptr [edx + 0x1e]
10011750  test esi, esi
10011752  jne 0x10011770
10011754  mov edx, dword ptr [esp + 0x480]
1001175b  mov edi, dword ptr [edx + 0x1e]
1001175e  test edi, edi
10011760  je 0x10011790
10011762  test esi, esi
10011764  jne 0x10011770
10011766  mov edx, eax
10011768  and edx, 7
1001176b  cmp dl, 2
1001176e  jne 0x10011790
10011770  mov edx, dword ptr [esp + 0x480]
10011777  mov edi, dword ptr [edx + 0x1e]
1001177a  test edi, edi
1001177c  jne 0x10011880
10011782  mov edx, ecx
10011784  and edx, 7
10011787  cmp dl, 2
1001178a  je 0x10011880
10011790  mov edi, dword ptr [esp + 0x47c]
10011797  lea eax, [esp + 0x14]
1001179b  lea ecx, [esp + 0x14]
1001179f  push eax
100117a0  mov ax, word ptr [edi + 6]
100117a4  lea edx, [esp + 0x18]
100117a8  xor esi, esi
100117aa  push ecx
100117ab  push edx
100117ac  push esi
100117ad  lea ecx, [esp + 0xac]
100117b4  push eax
100117b5  lea edx, [esp + 0xac]
100117bc  push ecx
100117bd  lea eax, [esp + 0xac]
100117c4  push edx
100117c5  push eax
100117c6  mov dword ptr [esp + 0x80], esi
100117cd  mov dword ptr [esp + 0x7c], esi
100117d1  mov dword ptr [esp + 0x78], esi
100117d5  mov dword ptr [esp + 0xbc], esi
100117dc  mov dword ptr [esp + 0xb8], esi
100117e3  mov dword ptr [esp + 0xb4], esi
100117ea  call 0x10001260
100117ef  add esp, 0x20
100117f2  lea ecx, [esp + 0x14]
100117f6  lea edx, [esp + 0x14]
100117fa  lea eax, [esp + 0x14]
100117fe  push ecx
100117ff  push edx
10011800  push eax
10011801  push esi
10011802  mov esi, dword ptr [esp + 0x490]
10011809  lea edx, [esp + 0x70]
1001180d  lea eax, [esp + 0x6c]
10011811  mov cx, word ptr [esi + 6]
10011815  push ecx
10011816  push edx
10011817  lea ecx, [esp + 0x70]
1001181b  push eax
1001181c  push ecx
1001181d  call 0x10001260
10011822  mov eax, dword ptr [edi + 0x1a]
10011825  mov edx, dword ptr [edi + 0x22]
10011828  mov ecx, dword ptr [esi + 0x1a]
1001182b  mov ebp, dword ptr [esp + 0xb4]
10011832  mov ebx, dword ptr [esp + 0xbc]
10011839  mov edi, dword ptr [esp + 0x78]
1001183d  mov esi, dword ptr [esi + 0x22]
10011840  add esp, 0x20
10011843  add esi, dword ptr [esp + 0x60]
10011847  add eax, ebp
10011849  add edx, ebx
1001184b  add ecx, edi
1001184d  cmp dword ptr [esp + 0x5c], 0
10011852  jg 0x1001189f
10011854  cmp dword ptr [esp + 0x98], 0
1001185c  jg 0x1001189f
1001185e  cmp eax, edi
10011860  jle 0x1001189f
10011862  cmp ecx, ebp
10011864  jle 0x1001189f
10011866  cmp edx, dword ptr [esp + 0x60]
1001186a  jle 0x1001189f
1001186c  cmp esi, ebx
1001186e  jle 0x1001189f
10011870  mov eax, 1
10011875  pop edi
10011876  pop esi
10011877  pop ebp
10011878  pop ebx
10011879  add esp, 0x468
1001187f  ret 
10011880  test esi, esi
10011882  jne 0x1001188f
10011884  and eax, 7
10011887  cmp al, 2
10011889  je 0x1001263a
1001188f  test edi, edi
10011891  jne 0x1001189f
10011893  and ecx, 7
10011896  cmp cl, 2
10011899  je 0x1001263a
1001189f  mov ebp, dword ptr [esp + 0x47c]
100118a6  mov edi, 3
100118ab  mov eax, dword ptr [ebp + 0x3a]
100118ae  test ah, 6
100118b1  je 0x100118bc
100118b3  test ah, 8
100118b6  mov dword ptr [esp + 0x38], edi
100118ba  je 0x100118c4
100118bc  mov dword ptr [esp + 0x38], 0
100118c4  mov ebx, dword ptr [esp + 0x480]
100118cb  mov eax, dword ptr [ebx + 0x3a]
100118ce  test ah, 6
100118d1  je 0x100118de
100118d3  test ah, 8
100118d6  jne 0x100118de
100118d8  mov dword ptr [esp + 0x24], edi
100118dc  jmp 0x100118ea
100118de  mov dword ptr [esp + 0x24], 0
100118e6  mov edi, dword ptr [esp + 0x24]
100118ea  mov dx, word ptr [ebp + 6]
100118ee  push 0x14
100118f0  push edx
100118f1  call 0x10001370
100118f6  add esp, 8
100118f9  mov esi, eax
100118fb  mov ax, word ptr [ebx + 6]
100118ff  mov dword ptr [esp + 0xa0], esi
10011906  push 0x14
10011908  push eax
10011909  call 0x10001370
1001190e  add esp, 8
10011911  cmp word ptr [ebx + 6], 0
10011916  mov dword ptr [esp + 0x3c], eax
1001191a  jne 0x100119af
10011920  mov ecx, dword ptr [0x1001bc8c]
10011926  mov eax, 1
1001192b  cmp ecx, eax
1001192d  mov dword ptr [esp + 0x3c], 0x1001b9e0
10011935  jne 0x1001193f
10011937  mov word ptr [0x1001b9e4], ax
1001193d  jmp 0x100119af
1001193f  mov ecx, dword ptr [0x1001b978]
10011945  mov edx, dword ptr [0x1001ba22]
1001194b  mov eax, dword ptr [0x1001ba5a]
10011950  sub ecx, edx
10011952  mov edx, dword ptr [0x1001b980]
10011958  mov dword ptr [0x1001ba16], ecx
1001195e  mov ecx, dword ptr [0x1001ba82]
10011964  sub edx, eax
10011966  mov eax, dword ptr [0x1001b97c]
1001196b  mov dword ptr [0x1001ba4e], edx
10011971  mov edx, dword ptr [0x1001ba76]
10011977  sub ecx, eax
10011979  add edx, ecx
1001197b  mov ecx, dword ptr [0x1001baae]
10011981  mov dword ptr [0x1001ba76], edx
10011987  mov edx, dword ptr [0x1001baba]
1001198d  mov dword ptr [0x1001ba82], eax
10011992  mov eax, dword ptr [0x1001b984]
10011997  sub edx, eax
10011999  mov word ptr [0x1001b9e4], 5
100119a2  add ecx, edx
100119a4  mov dword ptr [0x1001baba], eax
100119a9  mov dword ptr [0x1001baae], ecx
100119af  mov ecx, dword ptr [0x1001bc58]
100119b5  xor eax, eax
100119b7  mov edx, 1
100119bc  cmp esi, eax
100119be  mov dword ptr [esp + 0x54], eax
100119c2  mov dword ptr [esp + 0x50], eax
100119c6  mov dword ptr [esp + 0x34], edx
100119ca  mov dword ptr [esp + 0x20], edx
100119ce  je 0x100119da
100119d0  mov dx, word ptr [esi + 4]
100119d4  mov dword ptr [esp + 0x20], edx
100119d8  jmp 0x10011a08
100119da  mov ax, word ptr [ebp + 6]
100119de  mov dword ptr [esp + 0x10], eax
100119e2  movsx eax, ax
100119e5  mov eax, dword ptr [ecx + eax*4]
100119e8  test eax, eax
100119ea  je 0x10011a08
100119ec  mov esi, dword ptr [eax + 0x7c]
100119ef  test esi, esi
100119f1  jle 0x10011a08
100119f3  mov dx, word ptr [eax + 0x7c]
100119f7  mov eax, dword ptr [eax + 0x80]
100119fd  add eax, 4
10011a00  mov dword ptr [esp + 0x20], edx
10011a04  mov dword ptr [esp + 0x50], eax
10011a08  mov eax, dword ptr [esp + 0x3c]
10011a0c  test eax, eax
10011a0e  je 0x10011a1b
10011a10  mov cx, word ptr [eax + 4]
10011a14  mov word ptr [esp + 0x34], cx
10011a19  jmp 0x10011a4a
10011a1b  mov ax, word ptr [ebx + 6]
10011a1f  mov dword ptr [esp + 0x10], eax
10011a23  movsx eax, ax
10011a26  mov eax, dword ptr [ecx + eax*4]
10011a29  test eax, eax
10011a2b  je 0x10011a4a
10011a2d  mov ecx, dword ptr [eax + 0x7c]
10011a30  test ecx, ecx
10011a32  jle 0x10011a4a
10011a34  mov cx, word ptr [eax + 0x7c]
10011a38  mov eax, dword ptr [eax + 0x80]
10011a3e  add eax, 4
10011a41  mov word ptr [esp + 0x34], cx
10011a46  mov dword ptr [esp + 0x54], eax
10011a4a  test dx, dx
10011a4d  mov dword ptr [esp + 0x4c], 0
10011a55  jle 0x1001263a
10011a5b  mov ebp, 0x1001b988
10011a60  mov ebx, 6
10011a65  mov esi, 0x1001b9b8
10011a6a  lea edx, [esp + 0x42]
10011a6e  lea eax, [esp + 0x10]
10011a72  push edx
10011a73  lea ecx, [esp + 0x48]
10011a77  push eax
10011a78  lea edx, [esp + 0x30]
10011a7c  push ecx
10011a7d  mov ecx, dword ptr [esp + 0x58]
10011a81  lea eax, [esp + 0xc4]
10011a88  push edx
10011a89  mov edx, dword ptr [esp + 0x48c]
10011a90  push eax
10011a91  push ecx
10011a92  push edx
10011a93  mov dword ptr [esp + 0x34], 3
10011a9b  mov dword ptr [esp + 0x30], 0
10011aa3  call 0x100130c0
10011aa8  add esp, 0x1c
10011aab  test eax, eax
10011aad  je 0x10011ad8
10011aaf  cmp word ptr [esp + 0x10], 0
10011ab5  jne 0x10011abf
10011ab7  mov dword ptr [esp + 0x18], 2
10011abf  cmp word ptr [esp + 0x42], 0
10011ac5  je 0x10011e6e
10011acb  mov dword ptr [esp + 0x14], 1
10011ad3  jmp 0x10011e6e
10011ad8  mov ecx, dword ptr [esp + 0xa0]
10011adf  test ecx, ecx
10011ae1  je 0x10011b98
10011ae7  movsx eax, word ptr [esp + 0x4c]
10011aec  mov edx, 8
10011af1  xor ebx, ebx
10011af3  lea eax, [eax + eax*2]
10011af6  mov dword ptr [esp + 0x28], edx
10011afa  shl eax, 4
10011afd  mov dword ptr [esp + 0x10], ebx
10011b01  add ecx, eax
10011b03  mov ebp, dword ptr [esp + 0x38]
10011b07  movsx eax, bx
10011b0a  mov edi, ebp
10011b0c  add edi, dword ptr [ecx + 0x12]
10011b0f  lea eax, [eax + eax*2]
10011b12  shl eax, 2
10011b15  lea esi, [esp + eax + 0xb8]
10011b1c  mov dword ptr [esi], edi
10011b1e  add ebp, dword ptr [ecx + 0x16]
10011b21  lea edi, [esp + eax + 0xbc]
10011b28  lea eax, [esp + eax + 0xc0]
10011b2f  mov dword ptr [esp + 0x2c], eax
10011b33  mov dword ptr [edi], ebp
10011b35  mov ebp, dword ptr [esp + 0x38]
10011b39  add ebp, dword ptr [ecx + 0x1a]
10011b3c  test bl, 1
10011b3f  mov dword ptr [eax], ebp
10011b41  je 0x10011b58
10011b43  mov eax, dword ptr [esp + 0x38]
10011b47  mov ebp, dword ptr [ecx + 6]
10011b4a  add eax, eax
10011b4c  sub ebp, eax
10011b4e  mov eax, dword ptr [esi]
10011b50  add eax, ebp
10011b52  mov dword ptr [esi], eax
10011b54  mov eax, dword ptr [esp + 0x2c]
10011b58  test bl, 4
10011b5b  je 0x10011b6e
10011b5d  mov esi, dword ptr [esp + 0x38]
10011b61  mov ebp, dword ptr [ecx + 0xa]
10011b64  add esi, esi
10011b66  sub ebp, esi
10011b68  mov esi, dword ptr [edi]
10011b6a  add esi, ebp
10011b6c  mov dword ptr [edi], esi
10011b6e  test bl, 2
10011b71  je 0x10011b84
10011b73  mov esi, dword ptr [esp + 0x38]
10011b77  mov edi, dword ptr [ecx + 0xe]
10011b7a  add esi, esi
10011b7c  sub edi, esi
10011b7e  mov esi, dword ptr [eax]
10011b80  add esi, edi
10011b82  mov dword ptr [eax], esi
10011b84  inc ebx
10011b85  cmp bx, 8
10011b89  mov dword ptr [esp + 0x10], ebx
10011b8d  jl 0x10011b03
10011b93  jmp 0x10011c6e
10011b98  mov ecx, dword ptr [esp + 0x50]
10011b9c  test ecx, ecx
10011b9e  je 0x10011c0c
10011ba0  mov edx, dword ptr [esp + 0x4c]
10011ba4  xor eax, eax
10011ba6  test dx, dx
10011ba9  mov dword ptr [esp + 0x44], ecx
10011bad  mov dword ptr [esp + 0x10], eax
10011bb1  jle 0x10011bc5
10011bb3  mov ebx, dword ptr [ecx]
10011bb5  add ecx, ebx
10011bb7  inc eax
10011bb8  cmp ax, dx
10011bbb  mov dword ptr [esp + 0x44], ecx
10011bbf  mov dword ptr [esp + 0x10], eax
10011bc3  jl 0x10011bb3
10011bc5  mov dx, word ptr [ecx + 4]
10011bc9  xor esi, esi
10011bcb  test dx, dx
10011bce  mov dword ptr [esp + 0x28], edx
10011bd2  mov dword ptr [esp + 0x10], esi
10011bd6  jle 0x10011c72
10011bdc  movsx eax, si
10011bdf  lea eax, [eax + eax*2]
10011be2  shl eax, 2
10011be5  inc esi
10011be6  lea edi, [ecx + eax + 0x10]
10011bea  lea eax, [esp + eax + 0xb8]
10011bf1  cmp si, dx
10011bf4  mov ebx, dword ptr [edi]
10011bf6  mov dword ptr [eax], ebx
10011bf8  mov ebx, dword ptr [edi + 4]
10011bfb  mov dword ptr [eax + 4], ebx
10011bfe  mov edi, dword ptr [edi + 8]
10011c01  mov dword ptr [esp + 0x10], esi
10011c05  mov dword ptr [eax + 8], edi
10011c08  jl 0x10011bdc
10011c0a  jmp 0x10011c72
10011c0c  mov esi, dword ptr [esp + 0x38]
10011c10  mov edi, dword ptr [esp + 0x47c]
10011c17  mov edx, 8
10011c1c  xor ecx, ecx
10011c1e  mov dword ptr [esp + 0x28], edx
10011c22  lea eax, [esp + 0xbc]
10011c29  mov dword ptr [eax - 4], esi
10011c2c  mov dword ptr [eax], esi
10011c2e  test cl, 1
10011c31  mov dword ptr [eax + 4], esi
10011c34  je 0x10011c41
10011c36  mov ebp, dword ptr [edi + 0x1a]
10011c39  lea ebx, [esi + esi]
10011c3c  sub ebp, ebx
10011c3e  mov dword ptr [eax - 4], ebp
10011c41  test cl, 4
10011c44  je 0x10011c50
10011c46  mov ebp, dword ptr [edi + 0x1e]
10011c49  lea ebx, [esi + esi]
10011c4c  sub ebp, ebx
10011c4e  mov dword ptr [eax], ebp
10011c50  test cl, 2
10011c53  je 0x10011c60
10011c55  mov ebp, dword ptr [edi + 0x22]
10011c58  lea ebx, [esi + esi]
10011c5b  sub ebp, ebx
10011c5d  mov dword ptr [eax + 4], ebp
10011c60  inc ecx
10011c61  add eax, 0xc
10011c64  cmp cx, 8
10011c68  mov dword ptr [esp + 0x10], ecx
10011c6c  jl 0x10011c29
10011c6e  mov ecx, dword ptr [esp + 0x44]
10011c72  mov edi, dword ptr [esp + 0x47c]
10011c79  mov eax, dword ptr [edi + 0x10]
10011c7c  lea ebx, [edi + 0x10]
10011c7f  test eax, eax
10011c81  mov dword ptr [esp + 0x1c], ebx
10011c85  je 0x10011e2c
10011c8b  mov cx, word ptr [edi + 6]
10011c8f  push 3
10011c91  push ecx
10011c92  call 0x10001370
10011c97  mov esi, eax
10011c99  add esp, 8
10011c9c  test esi, esi
10011c9e  je 0x10012647
10011ca4  mov dx, word ptr [esi + 8]
10011ca8  mov bp, word ptr [esi + 6]
10011cac  mov cx, word ptr [esi + 4]
10011cb0  mov eax, edx
10011cb2  or eax, ebp
10011cb4  or eax, ecx
10011cb6  test ax, ax
10011cb9  je 0x10012647
10011cbf  mov ebx, dword ptr [esp + 0x14]
10011cc3  and eax, 0x3fff
10011cc8  or ebx, 1
10011ccb  test ax, ax
10011cce  mov dword ptr [esp + 0x14], ebx
10011cd2  je 0x10011cde
10011cd4  mov eax, dword ptr [esp + 0x18]
10011cd8  and al, 0xfe
10011cda  mov dword ptr [esp + 0x18], eax
10011cde  lea eax, [esp + 0xa4]
10011ce5  push eax
10011ce6  push edx
10011ce7  push ebp
10011ce8  push ecx
10011ce9  call 0x100011b0
10011cee  mov edx, dword ptr [esp + 0x38]
10011cf2  add esp, 0x10
10011cf5  xor ecx, ecx
10011cf7  test dx, dx
10011cfa  mov dword ptr [esp + 0x10], ecx
10011cfe  jle 0x10011db7
10011d04  movsx eax, cx
10011d07  mov edx, dword ptr [esi + 0x12]
10011d0a  push -1
10011d0c  lea eax, [eax + eax*2]
10011d0f  shl eax, 2
10011d12  mov ebx, dword ptr [esp + eax + 0xbc]
10011d19  lea ecx, [esp + eax + 0xbc]
10011d20  sub ebx, edx
10011d22  mov dword ptr [ecx], ebx
10011d24  mov edx, dword ptr [esi + 0x16]
10011d27  mov ebp, dword ptr [esp + eax + 0xc0]
10011d2e  sub ebp, edx
10011d30  mov dword ptr [esp + eax + 0xc0], ebp
10011d37  mov edx, dword ptr [esi + 0x1a]
10011d3a  mov ebx, dword ptr [esp + eax + 0xc4]
10011d41  lea eax, [esp + eax + 0xc4]
10011d48  sub ebx, edx
10011d4a  mov dword ptr [eax], ebx
10011d4c  lea eax, [esp + 0xa8]
10011d53  push eax
10011d54  push ecx
10011d55  call 0x100011e0
10011d5a  mov ecx, dword ptr [esp + 0x1c]
10011d5e  mov edx, dword ptr [esi + 0x12]
10011d61  movsx eax, cx
10011d64  add esp, 0xc
10011d67  lea eax, [eax + eax*2]
10011d6a  shl eax, 2
10011d6d  mov ebx, dword ptr [esp + eax + 0xb8]
10011d74  add ebx, edx
10011d76  mov dword ptr [esp + eax + 0xb8], ebx
10011d7d  mov edx, dword ptr [esi + 0x16]
10011d80  mov ebp, dword ptr [esp + eax + 0xbc]
10011d87  add ebp, edx
10011d89  mov dword ptr [esp + eax + 0xbc], ebp
10011d90  mov edx, dword ptr [esi + 0x1a]
10011d93  mov ebx, dword ptr [esp + eax + 0xc0]
10011d9a  lea eax, [esp + eax + 0xc0]
10011da1  add ebx, edx
10011da3  mov edx, dword ptr [esp + 0x28]
10011da7  inc ecx
10011da8  mov dword ptr [eax], ebx
10011daa  cmp cx, dx
10011dad  mov dword ptr [esp + 0x10], ecx
10011db1  jl 0x10011d04
10011db7  mov ebx, dword ptr [esp + 0x1c]
10011dbb  xor ecx, ecx
10011dbd  test dx, dx
10011dc0  mov dword ptr [esp + 0x10], ecx
10011dc4  jle 0x10011e14
10011dc6  movsx eax, cx
10011dc9  mov esi, dword ptr [edi + 0x26]
10011dcc  lea eax, [eax + eax*2]
10011dcf  shl eax, 2
10011dd2  mov ebp, dword ptr [esp + eax + 0xb8]
10011dd9  add ebp, esi
10011ddb  mov dword ptr [esp + eax + 0xb8], ebp
10011de2  mov esi, dword ptr [edi + 0x2a]
10011de5  mov ebp, dword ptr [esp + eax + 0xbc]
10011dec  add ebp, esi
10011dee  mov dword ptr [esp + eax + 0xbc], ebp
10011df5  mov esi, dword ptr [edi + 0x2e]
10011df8  mov ebp, dword ptr [esp + eax + 0xc0]
10011dff  lea eax, [esp + eax + 0xc0]
10011e06  add ebp, esi
10011e08  inc ecx
10011e09  cmp cx, dx
10011e0c  mov dword ptr [eax], ebp
10011e0e  mov dword ptr [esp + 0x10], ecx
10011e12  jl 0x10011dc6
10011e14  mov edi, dword ptr [ebx]
10011e16  mov eax, dword ptr [edi + 0x10]
10011e19  lea ebx, [edi + 0x10]
10011e1c  test eax, eax
10011e1e  mov dword ptr [esp + 0x1c], ebx
10011e22  jne 0x10011c8b
10011e28  mov ecx, dword ptr [esp + 0x44]
10011e2c  mov al, byte ptr [esp + 0x14]
10011e30  and eax, 1
10011e33  push eax
10011e34  mov al, byte ptr [esp + 0x1c]
10011e38  and eax, 1
10011e3b  push eax
10011e3c  mov eax, dword ptr [esp + 0x484]
10011e43  push ecx
10011e44  push edx
10011e45  mov edx, dword ptr [esp + 0x5c]
10011e49  lea ecx, [esp + 0xc8]
10011e50  push ecx
10011e51  push edx
10011e52  push eax
10011e53  call 0x10013180
10011e58  mov edi, dword ptr [esp + 0x40]
10011e5c  add esp, 0x1c
10011e5f  mov ebp, 0x1001b988
10011e64  mov ebx, 6
10011e69  mov esi, 0x1001b9b8
10011e6e  cmp word ptr [esp + 0x34], 0
10011e74  mov dword ptr [esp + 0x2c], 0
10011e7c  jle 0x10012609
10011e82  mov ecx, dword ptr [esp + 0x18]
10011e86  mov eax, dword ptr [esp + 0x14]
10011e8a  or ecx, 2
10011e8d  and al, 0xfd
10011e8f  mov dword ptr [esp + 0x18], ecx
10011e93  lea ecx, [esp + 0x42]
10011e97  mov dword ptr [esp + 0x14], eax
10011e9b  lea edx, [esp + 0x10]
10011e9f  push ecx
10011ea0  lea eax, [esp + 0x4c]
10011ea4  push edx
10011ea5  lea ecx, [esp + 0x38]
10011ea9  push eax
10011eaa  mov eax, dword ptr [esp + 0x38]
10011eae  lea edx, [esp + 0x1b4]
10011eb5  push ecx
10011eb6  mov ecx, dword ptr [esp + 0x490]
10011ebd  push edx
10011ebe  push eax
10011ebf  push ecx
10011ec0  call 0x100130c0
10011ec5  add esp, 0x1c
10011ec8  test eax, eax
10011eca  je 0x10011ef9
10011ecc  cmp word ptr [esp + 0x10], 0
10011ed2  jne 0x10011ede
10011ed4  mov eax, dword ptr [esp + 0x18]
10011ed8  and al, 0xfd
10011eda  mov dword ptr [esp + 0x18], eax
10011ede  cmp word ptr [esp + 0x42], 0
10011ee4  je 0x10012290
10011eea  mov eax, dword ptr [esp + 0x14]
10011eee  or al, 2
10011ef0  mov dword ptr [esp + 0x14], eax
10011ef4  jmp 0x10012290
10011ef9  mov ecx, dword ptr [esp + 0x3c]
10011efd  test ecx, ecx
10011eff  je 0x10011fb6
10011f05  movsx eax, word ptr [esp + 0x2c]
10011f0a  xor ebx, ebx
10011f0c  mov edx, 8
10011f11  lea eax, [eax + eax*2]
10011f14  mov dword ptr [esp + 0x10], ebx
10011f18  shl eax, 4
10011f1b  mov dword ptr [esp + 0x30], edx
10011f1f  add ecx, eax
10011f21  mov ebp, dword ptr [esp + 0x24]
10011f25  movsx eax, bx
10011f28  mov edi, ebp
10011f2a  add edi, dword ptr [ecx + 0x12]
10011f2d  lea eax, [eax + eax*2]
10011f30  shl eax, 2
10011f33  lea esi, [esp + eax + 0x1a8]
10011f3a  mov dword ptr [esi], edi
10011f3c  add ebp, dword ptr [ecx + 0x16]
10011f3f  lea edi, [esp + eax + 0x1ac]
10011f46  lea eax, [esp + eax + 0x1b0]
10011f4d  mov dword ptr [esp + 0x1c], eax
10011f51  mov dword ptr [edi], ebp
10011f53  mov ebp, dword ptr [esp + 0x24]
10011f57  add ebp, dword ptr [ecx + 0x1a]
10011f5a  test bl, 1
10011f5d  mov dword ptr [eax], ebp
10011f5f  je 0x10011f76
10011f61  mov eax, dword ptr [esp + 0x24]
10011f65  mov ebp, dword ptr [ecx + 6]
10011f68  add eax, eax
10011f6a  sub ebp, eax
10011f6c  mov eax, dword ptr [esi]
10011f6e  add eax, ebp
10011f70  mov dword ptr [esi], eax
10011f72  mov eax, dword ptr [esp + 0x1c]
10011f76  test bl, 4
10011f79  je 0x10011f8c
10011f7b  mov esi, dword ptr [esp + 0x24]
10011f7f  mov ebp, dword ptr [ecx + 0xa]
10011f82  add esi, esi
10011f84  sub ebp, esi
10011f86  mov esi, dword ptr [edi]
10011f88  add esi, ebp
10011f8a  mov dword ptr [edi], esi
10011f8c  test bl, 2
10011f8f  je 0x10011fa2
10011f91  mov esi, dword ptr [esp + 0x24]
10011f95  mov edi, dword ptr [ecx + 0xe]
10011f98  add esi, esi
10011f9a  sub edi, esi
10011f9c  mov esi, dword ptr [eax]
10011f9e  add esi, edi
10011fa0  mov dword ptr [eax], esi
10011fa2  inc ebx
10011fa3  cmp bx, 8
10011fa7  mov dword ptr [esp + 0x10], ebx
10011fab  jl 0x10011f21
10011fb1  jmp 0x10012088
10011fb6  mov ecx, dword ptr [esp + 0x54]
10011fba  test ecx, ecx
10011fbc  je 0x1001202a
10011fbe  mov edx, dword ptr [esp + 0x2c]
10011fc2  xor eax, eax
10011fc4  test dx, dx
10011fc7  mov dword ptr [esp + 0x48], ecx
10011fcb  mov dword ptr [esp + 0x10], eax
10011fcf  jle 0x10011fe3
10011fd1  mov ebx, dword ptr [ecx]
10011fd3  add ecx, ebx
10011fd5  inc eax
10011fd6  cmp ax, dx
10011fd9  mov dword ptr [esp + 0x48], ecx
10011fdd  mov dword ptr [esp + 0x10], eax
10011fe1  jl 0x10011fd1
10011fe3  mov dx, word ptr [ecx + 4]
10011fe7  xor esi, esi
10011fe9  test dx, dx
10011fec  mov dword ptr [esp + 0x30], edx
10011ff0  mov dword ptr [esp + 0x10], esi
10011ff4  jle 0x1001208c
10011ffa  movsx eax, si
10011ffd  lea eax, [eax + eax*2]
10012000  shl eax, 2
10012003  inc esi
10012004  lea edi, [ecx + eax + 0x10]
10012008  lea eax, [esp + eax + 0x1a8]
1001200f  cmp si, dx
10012012  mov ebx, dword ptr [edi]
10012014  mov dword ptr [eax], ebx
10012016  mov ebx, dword ptr [edi + 4]
10012019  mov dword ptr [eax + 4], ebx
1001201c  mov edi, dword ptr [edi + 8]
1001201f  mov dword ptr [esp + 0x10], esi
10012023  mov dword ptr [eax + 8], edi
10012026  jl 0x10011ffa
10012028  jmp 0x1001208c
1001202a  mov esi, dword ptr [esp + 0x480]
10012031  mov edx, 8
10012036  mov dword ptr [esp + 0x30], edx
1001203a  xor ecx, ecx
1001203c  lea eax, [esp + 0x1ac]
10012043  mov dword ptr [eax - 4], edi
10012046  mov dword ptr [eax], edi
10012048  test cl, 1
1001204b  mov dword ptr [eax + 4], edi
1001204e  je 0x1001205b
10012050  mov ebp, dword ptr [esi + 0x1a]
10012053  lea ebx, [edi + edi]
10012056  sub ebp, ebx
10012058  mov dword ptr [eax - 4], ebp
1001205b  test cl, 4
1001205e  je 0x1001206a
10012060  mov ebp, dword ptr [esi + 0x1e]
10012063  lea ebx, [edi + edi]
10012066  sub ebp, ebx
10012068  mov dword ptr [eax], ebp
1001206a  test cl, 2
1001206d  je 0x1001207a
1001206f  mov ebp, dword ptr [esi + 0x22]
10012072  lea ebx, [edi + edi]
10012075  sub ebp, ebx
10012077  mov dword ptr [eax + 4], ebp
1001207a  inc ecx
1001207b  add eax, 0xc
1001207e  cmp cx, 8
10012082  mov dword ptr [esp + 0x10], ecx
10012086  jl 0x10012043
10012088  mov ecx, dword ptr [esp + 0x48]
1001208c  mov edi, dword ptr [esp + 0x480]
10012093  mov eax, dword ptr [edi + 0x10]
10012096  lea ebx, [edi + 0x10]
10012099  test eax, eax
1001209b  mov dword ptr [esp + 0x1c], ebx
1001209f  je 0x1001224e
100120a5  mov cx, word ptr [edi + 6]
100120a9  push 3
100120ab  push ecx
100120ac  call 0x10001370
100120b1  mov esi, eax
100120b3  add esp, 8
100120b6  test esi, esi
100120b8  je 0x100121d3
100120be  mov dx, word ptr [esi + 8]
100120c2  mov bp, word ptr [esi + 6]
100120c6  mov cx, word ptr [esi + 4]
100120ca  mov eax, edx
100120cc  or eax, ebp
100120ce  or eax, ecx
100120d0  test ax, ax
100120d3  je 0x100121d3
100120d9  mov ebx, dword ptr [esp + 0x14]
100120dd  and eax, 0x3fff
100120e2  or ebx, 2
100120e5  test ax, ax
100120e8  mov dword ptr [esp + 0x14], ebx
100120ec  je 0x100120f8
100120ee  mov eax, dword ptr [esp + 0x18]
100120f2  and al, 0xfd
100120f4  mov dword ptr [esp + 0x18], eax
100120f8  lea eax, [esp + 0xa4]
100120ff  push eax
10012100  push edx
10012101  push ebp
10012102  push ecx
10012103  call 0x100011b0
10012108  mov edx, dword ptr [esp + 0x40]
1001210c  add esp, 0x10
1001210f  xor ecx, ecx
10012111  test dx, dx
10012114  mov dword ptr [esp + 0x10], ecx
10012118  jle 0x100121d9
1001211e  movsx eax, cx
10012121  mov edx, dword ptr [esi + 0x12]
10012124  push -1
10012126  lea eax, [eax + eax*2]
10012129  shl eax, 2
1001212c  mov ebx, dword ptr [esp + eax + 0x1ac]
10012133  lea ecx, [esp + eax + 0x1ac]
1001213a  sub ebx, edx
1001213c  mov dword ptr [ecx], ebx
1001213e  mov edx, dword ptr [esi + 0x16]
10012141  mov ebp, dword ptr [esp + eax + 0x1b0]
10012148  sub ebp, edx
1001214a  mov dword ptr [esp + eax + 0x1b0], ebp
10012151  mov edx, dword ptr [esi + 0x1a]
10012154  mov ebx, dword ptr [esp + eax + 0x1b4]
1001215b  lea eax, [esp + eax + 0x1b4]
10012162  sub ebx, edx
10012164  mov dword ptr [eax], ebx
10012166  lea eax, [esp + 0xa8]
1001216d  push eax
1001216e  push ecx
1001216f  call 0x100011e0
10012174  mov ecx, dword ptr [esp + 0x1c]
10012178  mov edx, dword ptr [esi + 0x12]
1001217b  movsx eax, cx
1001217e  add esp, 0xc
10012181  lea eax, [eax + eax*2]
10012184  shl eax, 2
10012187  mov ebx, dword ptr [esp + eax + 0x1a8]
1001218e  add ebx, edx
10012190  mov dword ptr [esp + eax + 0x1a8], ebx
10012197  mov edx, dword ptr [esi + 0x16]
1001219a  mov ebp, dword ptr [esp + eax + 0x1ac]
100121a1  add ebp, edx
100121a3  mov dword ptr [esp + eax + 0x1ac], ebp
100121aa  mov edx, dword ptr [esi + 0x1a]
100121ad  mov ebx, dword ptr [esp + eax + 0x1b0]
100121b4  lea eax, [esp + eax + 0x1b0]
100121bb  add ebx, edx
100121bd  mov edx, dword ptr [esp + 0x30]
100121c1  inc ecx
100121c2  mov dword ptr [eax], ebx
100121c4  cmp cx, dx
100121c7  mov dword ptr [esp + 0x10], ecx
100121cb  jl 0x1001211e
100121d1  jmp 0x100121d9
100121d3  mov edx, dword ptr [esp + 0x30]
100121d7  jmp 0x100121dd
100121d9  mov ebx, dword ptr [esp + 0x1c]
100121dd  xor ecx, ecx
100121df  test dx, dx
100121e2  mov dword ptr [esp + 0x10], ecx
100121e6  jle 0x10012236
100121e8  movsx eax, cx
100121eb  mov esi, dword ptr [edi + 0x26]
100121ee  lea eax, [eax + eax*2]
100121f1  shl eax, 2
100121f4  mov ebp, dword ptr [esp + eax + 0x1a8]
100121fb  add ebp, esi
100121fd  mov dword ptr [esp + eax + 0x1a8], ebp
10012204  mov esi, dword ptr [edi + 0x2a]
10012207  mov ebp, dword ptr [esp + eax + 0x1ac]
1001220e  add ebp, esi
10012210  mov dword ptr [esp + eax + 0x1ac], ebp
10012217  mov esi, dword ptr [edi + 0x2e]
1001221a  mov ebp, dword ptr [esp + eax + 0x1b0]
10012221  lea eax, [esp + eax + 0x1b0]
10012228  add ebp, esi
1001222a  inc ecx
1001222b  cmp cx, dx
1001222e  mov dword ptr [eax], ebp
10012230  mov dword ptr [esp + 0x10], ecx
10012234  jl 0x100121e8
10012236  mov edi, dword ptr [ebx]
10012238  mov eax, dword ptr [edi + 0x10]
1001223b  lea ebx, [edi + 0x10]
1001223e  test eax, eax
10012240  mov dword ptr [esp + 0x1c], ebx
10012244  jne 0x100120a5
1001224a  mov ecx, dword ptr [esp + 0x48]
1001224e  mov al, byte ptr [esp + 0x14]
10012252  and eax, 2
10012255  push eax
10012256  mov al, byte ptr [esp + 0x1c]
1001225a  and eax, 2
1001225d  push eax
1001225e  mov eax, dword ptr [esp + 0x488]
10012265  push ecx
10012266  push edx
10012267  mov edx, dword ptr [esp + 0x3c]
1001226b  lea ecx, [esp + 0x1b8]
10012272  push ecx
10012273  push edx
10012274  push eax
10012275  call 0x10013180
1001227a  mov edi, dword ptr [esp + 0x40]
1001227e  add esp, 0x1c
10012281  mov ebp, 0x1001b988
10012286  mov ebx, 6
1001228b  mov esi, 0x1001b9b8
10012290  mov eax, dword ptr [esp + 0x50]
10012294  test eax, eax
10012296  jne 0x100123fa
1001229c  mov eax, dword ptr [esp + 0x54]
100122a0  test eax, eax
100122a2  jne 0x100123fa
100122a8  mov ecx, dword ptr [esp + 0x14]
100122ac  lea edx, [esp + 0x1a8]
100122b3  push ecx
100122b4  push 8
100122b6  push edx
100122b7  lea eax, [esp + 0xc4]
100122be  push 8
100122c0  push eax
100122c1  call 0x10012650
100122c6  add esp, 0x14
100122c9  test eax, eax
100122cb  je 0x100125f5
100122d1  cmp word ptr [esp + 0x18], 3
100122d7  je 0x1001262a
100122dd  fild dword ptr [esp + 0xb8]
100122e4  fild dword ptr [esp + 0xbc]
100122eb  fild dword ptr [esp + 0xc0]
100122f2  mov ecx, 8
100122f7  xor eax, eax
100122f9  mov dword ptr [esp + 0x10], ecx
100122fd  fstp dword ptr [esp + 0x1c]
10012301  fild dword ptr [esp + eax + 0xb8]
10012308  fild dword ptr [esp + eax + 0x1a8]
1001230f  fild dword ptr [esp + eax + 0xbc]
10012316  fild dword ptr [esp + eax + 0x1ac]
1001231d  fild dword ptr [esp + eax + 0xc0]
10012324  fild dword ptr [esp + eax + 0x1b0]
1001232b  fxch st(5)
1001232d  fsub st(7)
1001232f  add eax, 0xc
10012332  dec ecx
10012333  fstp dword ptr [esp + eax + 0x28c]
1001233a  fxch st(3)
1001233c  fsub st(6)
1001233e  fxch st(2)
10012340  fsub st(5)
10012342  fxch st(1)
10012344  fsub st(5)
10012346  fxch st(3)
10012348  fsub dword ptr [esp + 0x1c]
1001234c  fxch st(4)
1001234e  fsub dword ptr [esp + 0x1c]
10012352  fxch st(2)
10012354  fstp dword ptr [esp + eax + 0x37c]
1001235b  fstp dword ptr [esp + eax + 0x290]
10012362  fxch st(1)
10012364  fstp dword ptr [esp + eax + 0x380]
1001236b  fxch st(1)
1001236d  fstp dword ptr [esp + eax + 0x294]
10012374  fstp dword ptr [esp + eax + 0x384]
1001237b  jne 0x10012301
1001237d  lea edx, [esp + 0x298]
10012384  mov eax, 0xc
10012389  mov ecx, 8
1001238e  mov dword ptr [esp + 0x80], edx
10012395  mov dword ptr [esp + 0x84], eax
1001239c  mov dword ptr [esp + 0x6c], eax
100123a0  lea edx, [esp + 0x64]
100123a4  mov dword ptr [esp + 0x7c], ecx
100123a8  mov dword ptr [esp + 0x64], ecx
100123ac  lea eax, [esp + 0x7c]
100123b0  fstp st(0)
100123b2  lea ecx, [esp + 0x388]
100123b9  push edx
100123ba  push eax
100123bb  mov dword ptr [esp + 0x90], ebp
100123c2  fstp st(0)
100123c4  mov dword ptr [esp + 0x94], ebx
100123cb  mov dword ptr [esp + 0x98], esi
100123d2  mov dword ptr [esp + 0x70], ecx
100123d6  mov dword ptr [esp + 0x78], ebp
100123da  mov dword ptr [esp + 0x7c], ebx
100123de  mov dword ptr [esp + 0x80], esi
100123e5  call 0x10012810
100123ea  add esp, 8
100123ed  test eax, eax
100123ef  jne 0x1001262a
100123f5  jmp 0x100125f5
100123fa  mov ecx, dword ptr [esp + 0x30]
100123fe  mov eax, dword ptr [esp + 0x28]
10012402  push 3
10012404  lea edx, [esp + 0x1ac]
1001240b  push ecx
1001240c  push edx
1001240d  lea ecx, [esp + 0xc4]
10012414  push eax
10012415  push ecx
10012416  call 0x10012650
1001241b  add esp, 0x14
1001241e  test eax, eax
10012420  je 0x100125f5
10012426  mov edx, dword ptr [esp + 0x28]
1001242a  mov dword ptr [esp + 0x10], 0
10012432  test dx, dx
10012435  jle 0x1001249b
10012437  fild dword ptr [esp + 0xb8]
1001243e  fild dword ptr [esp + 0xbc]
10012445  fild dword ptr [esp + 0xc0]
1001244c  movsx ecx, dx
1001244f  xor eax, eax
10012451  mov dword ptr [esp + 0x10], ecx
10012455  fild dword ptr [esp + eax + 0xb8]
1001245c  fild dword ptr [esp + eax + 0xbc]
10012463  fild dword ptr [esp + eax + 0xc0]
1001246a  fxch st(2)
1001246c  fsub st(5)
1001246e  fxch st(1)
10012470  fsub st(4)
10012472  fxch st(2)
10012474  fsub st(3)
10012476  fxch st(1)
10012478  fstp dword ptr [esp + eax + 0x298]
1001247f  fxch st(1)
10012481  fstp dword ptr [esp + eax + 0x29c]
10012488  fstp dword ptr [esp + eax + 0x2a0]
1001248f  add eax, 0xc
10012492  dec ecx
10012493  jne 0x10012455
10012495  fstp st(0)
10012497  fstp st(0)
10012499  fstp st(0)
1001249b  lea eax, [esp + 0x298]
100124a2  movsx edx, dx
100124a5  mov dword ptr [esp + 0x80], eax
100124ac  mov eax, dword ptr [esp + 0x50]
100124b0  test eax, eax
100124b2  mov dword ptr [esp + 0x7c], edx
100124b6  jne 0x100124da
100124b8  mov dword ptr [esp + 0x84], 0xc
100124c3  mov dword ptr [esp + 0x88], ebp
100124ca  mov dword ptr [esp + 0x8c], ebx
100124d1  mov dword ptr [esp + 0x90], esi
100124d8  jmp 0x10012510
100124da  mov eax, dword ptr [esp + 0x44]
100124de  mov ecx, dword ptr [eax + 8]
100124e1  mov dword ptr [esp + 0x84], ecx
100124e8  mov ecx, dword ptr [eax + 4]
100124eb  lea edx, [ecx + ecx*2]
100124ee  lea ecx, [eax + edx*4 + 0x10]
100124f2  mov dword ptr [esp + 0x88], ecx
100124f9  mov edx, dword ptr [eax + 0xc]
100124fc  mov dword ptr [esp + 0x8c], edx
10012503  mov eax, dword ptr [eax + 8]
10012506  lea ecx, [ecx + eax*4]
10012509  mov dword ptr [esp + 0x90], ecx
10012510  mov edx, dword ptr [esp + 0x30]
10012514  mov dword ptr [esp + 0x10], 0
1001251c  test dx, dx
1001251f  jle 0x10012585
10012521  fild dword ptr [esp + 0xb8]
10012528  fild dword ptr [esp + 0xbc]
1001252f  fild dword ptr [esp + 0xc0]
10012536  movsx ecx, dx
10012539  xor eax, eax
1001253b  mov dword ptr [esp + 0x10], ecx
1001253f  fild dword ptr [esp + eax + 0x1a8]
10012546  fild dword ptr [esp + eax + 0x1ac]
1001254d  fild dword ptr [esp + eax + 0x1b0]
10012554  fxch st(2)
10012556  fsub st(5)
10012558  fxch st(1)
1001255a  fsub st(4)
1001255c  fxch st(2)
1001255e  fsub st(3)
10012560  fxch st(1)
10012562  fstp dword ptr [esp + eax + 0x388]
10012569  fxch st(1)
1001256b  fstp dword ptr [esp + eax + 0x38c]
10012572  fstp dword ptr [esp + eax + 0x390]
10012579  add eax, 0xc
1001257c  dec ecx
1001257d  jne 0x1001253f
1001257f  fstp st(0)
10012581  fstp st(0)
10012583  fstp st(0)
10012585  lea eax, [esp + 0x388]
1001258c  movsx edx, dx
1001258f  mov dword ptr [esp + 0x68], eax
10012593  mov eax, dword ptr [esp + 0x54]
10012597  test eax, eax
10012599  mov dword ptr [esp + 0x64], edx
1001259d  jne 0x100125b5
1001259f  mov dword ptr [esp + 0x6c], 0xc
100125a7  mov dword ptr [esp + 0x70], ebp
100125ab  mov dword ptr [esp + 0x74], ebx
100125af  mov dword ptr [esp + 0x78], esi
100125b3  jmp 0x100125df
100125b5  mov eax, dword ptr [esp + 0x48]
100125b9  mov ecx, dword ptr [eax + 8]
100125bc  mov dword ptr [esp + 0x6c], ecx
100125c0  mov ecx, dword ptr [eax + 4]
100125c3  lea edx, [ecx + ecx*2]
100125c6  lea ecx, [eax + edx*4 + 0x10]
100125ca  mov dword ptr [esp + 0x70], ecx
100125ce  mov edx, dword ptr [eax + 0xc]
100125d1  mov dword ptr [esp + 0x74], edx
100125d5  mov eax, dword ptr [eax + 8]
100125d8  lea ecx, [ecx + eax*4]
100125db  mov dword ptr [esp + 0x78], ecx
100125df  lea edx, [esp + 0x64]
100125e3  lea eax, [esp + 0x7c]
100125e7  push edx
100125e8  push eax
100125e9  call 0x10012810
100125ee  add esp, 8
100125f1  test eax, eax
100125f3  jne 0x1001262a
100125f5  mov eax, dword ptr [esp + 0x2c]
100125f9  inc eax
100125fa  cmp ax, word ptr [esp + 0x34]
100125ff  mov dword ptr [esp + 0x2c], eax
10012603  jl 0x10011e82
10012609  mov eax, dword ptr [esp + 0x4c]
1001260d  inc eax
1001260e  cmp ax, word ptr [esp + 0x20]
10012613  mov dword ptr [esp + 0x4c], eax
10012617  jl 0x10011a6a
1001261d  xor eax, eax
1001261f  pop edi
10012620  pop esi
10012621  pop ebp
10012622  pop ebx
10012623  add esp, 0x468
10012629  ret 
1001262a  mov eax, 1
1001262f  pop edi
10012630  pop esi
10012631  pop ebp
10012632  pop ebx
10012633  add esp, 0x468
10012639  ret 
1001263a  pop edi
1001263b  pop esi
1001263c  pop ebp
1001263d  xor eax, eax
1001263f  pop ebx
10012640  add esp, 0x468
10012646  ret 
10012647  mov edx, dword ptr [esp + 0x28]
1001264b  jmp 0x10011dbb
