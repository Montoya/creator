10019960  mov eax, dword ptr [0x1001bc8c]
10019965  push ebx
10019966  mov ebx, dword ptr [0x1003b9f0]
1001996c  push ebp
1001996d  xor ebp, ebp
1001996f  push esi
10019970  cmp eax, ebp
10019972  push edi
10019973  je 0x1001997e
10019975  cmp eax, 2
10019978  jne 0x10019b5d
1001997e  cmp dword ptr [0x1003ba04], ebp
10019984  jle 0x10019b58
1001998a  cmp word ptr [ebx], 1
1001998e  jne 0x10019b58
10019994  movsx eax, word ptr [ebx + 2]
10019998  add ebx, eax
1001999a  mov eax, dword ptr [0x1003b9f4]
1001999f  cmp ebx, eax
100199a1  jae 0x10019b1e
100199a7  movsx eax, word ptr [ebx]
100199aa  add eax, -3
100199ad  cmp eax, 5
100199b0  ja 0x10019b01
100199b6  jmp dword ptr [eax*4 + 0x10019b68] ; 0=100199bd, 1=10019a45, 2=10019aa3, 3=100199de, 4=100199f6, 5=10019a25
100199bd  mov ecx, dword ptr [ebx + 6]
100199c0  mov edi, dword ptr [0x1001bc80]
100199c6  lea eax, [ebx + ecx*4 + 0xa]
100199ca  mov ecx, dword ptr [ebx + ecx*4 + 0xa]
100199ce  lea esi, [eax + 4]
100199d1  mov dword ptr [0x1001bc78], ecx
100199d7  rep movsd dword ptr es:[edi], dword ptr [esi]
100199d9  jmp 0x10019b01
100199de  mov ax, word ptr [ebx + 6]
100199e2  xor edx, edx
100199e4  mov dl, byte ptr [ebx + 9]
100199e7  push edx
100199e8  push eax
100199e9  call 0x100053b0
100199ee  add esp, 8
100199f1  jmp 0x10019b01
100199f6  call 0x10019b80
100199fb  mov esi, eax
100199fd  cmp si, bp
10019a00  je 0x10019b51
10019a06  mov ecx, dword ptr [ebx + 6]
10019a09  push ecx
10019a0a  push esi
10019a0b  call 0x10004ca0
10019a10  add esp, 8
10019a13  lea edx, [ebx + 0x16]
10019a16  push edx
10019a17  push esi
10019a18  call 0x10019bd0
10019a1d  add esp, 8
10019a20  jmp 0x10019b01
10019a25  call 0x10019b80
10019a2a  cmp ax, bp
10019a2d  je 0x10019b51
10019a33  lea ecx, [ebx + 0x12]
10019a36  push ecx
10019a37  push eax
10019a38  call 0x10019bd0
10019a3d  add esp, 8
10019a40  jmp 0x10019b01
10019a45  mov ax, word ptr [ebx + 6]
10019a49  cmp ax, bp
10019a4c  je 0x10019b01
10019a52  push ebp
10019a53  push eax
10019a54  call 0x10001370
10019a59  mov esi, eax
10019a5b  add esp, 8
10019a5e  cmp esi, ebp
10019a60  je 0x10019b01
10019a66  push ebp
10019a67  push ebp
10019a68  call 0x10001370
10019a6d  add esp, 8
10019a70  cmp eax, ebp
10019a72  je 0x10019b01
10019a78  push eax
10019a79  push esi
10019a7a  call 0x10018080
10019a7f  mov ax, word ptr [ebx + 6]
10019a83  add esp, 8
10019a86  lea edx, [ebx + 8]
10019a89  push edx
10019a8a  push eax
10019a8b  call 0x10019bd0
10019a90  mov cx, word ptr [ebx + 6]
10019a94  add esp, 8
10019a97  push ebp
10019a98  push ecx
10019a99  call 0x10004a60
10019a9e  add esp, 8
10019aa1  jmp 0x10019b01
10019aa3  mov word ptr [ebx + 6], bp
10019aa7  mov eax, dword ptr [0x1001bc78]
10019aac  cmp eax, ebp
10019aae  jle 0x10019b01
10019ab0  call 0x10019b80
10019ab5  mov esi, eax
10019ab7  cmp si, bp
10019aba  je 0x10019b01
10019abc  push esi
10019abd  call 0x10004b70
10019ac2  add esp, 4
10019ac5  mov word ptr [ebx + 6], si
10019ac9  push ebp
10019aca  push esi
10019acb  call 0x10001370
10019ad0  mov esi, eax
10019ad2  add esp, 8
10019ad5  cmp esi, ebp
10019ad7  je 0x10019b01
10019ad9  mov dx, word ptr [0x1001bca0]
10019ae0  push ebp
10019ae1  push edx
10019ae2  call 0x10001370
10019ae7  add esp, 8
10019aea  cmp eax, ebp
10019aec  je 0x10019b01
10019aee  push eax
10019aef  push esi
10019af0  call 0x10018080
10019af5  add esp, 8
10019af8  mov dword ptr [esi + 0x2e], ebp
10019afb  mov dword ptr [esi + 0x2a], ebp
10019afe  mov dword ptr [esi + 0x26], ebp
10019b01  movsx eax, word ptr [ebx + 2]
10019b05  add ebx, eax
10019b07  mov eax, dword ptr [0x1003b9f4]
10019b0c  cmp ebx, eax
10019b0e  jae 0x10019b1e
10019b10  cmp word ptr [ebx], 2
10019b14  jne 0x100199a7
10019b1a  cmp ebx, eax
10019b1c  jb 0x10019b2f
10019b1e  push 2
10019b20  call 0x100193a0
10019b25  add esp, 4
10019b28  xor eax, eax
10019b2a  pop edi
10019b2b  pop esi
10019b2c  pop ebp
10019b2d  pop ebx
10019b2e  ret 
10019b2f  movsx eax, word ptr [ebx + 2]
10019b33  mov dword ptr [0x1003ba00], eax
10019b38  add ebx, eax
10019b3a  mov eax, dword ptr [0x1003ba04]
10019b3f  mov dword ptr [0x1003b9f0], ebx
10019b45  dec eax
10019b46  mov dword ptr [0x1003ba08], ebp
10019b4c  mov dword ptr [0x1003ba04], eax
10019b51  xor eax, eax
10019b53  pop edi
10019b54  pop esi
10019b55  pop ebp
10019b56  pop ebx
10019b57  ret 
10019b58  call 0x10019cf0
10019b5d  pop edi
10019b5e  pop esi
10019b5f  pop ebp
10019b60  or eax, 0xffffffff
10019b63  pop ebx
10019b64  ret 
