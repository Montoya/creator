10009d70  push ecx
10009d71  mov edx, dword ptr [0x1001bc6c]
10009d77  push ebx
10009d78  push ebp
10009d79  xor ebp, ebp
10009d7b  push esi
10009d7c  cmp edx, ebp
10009d7e  push edi
10009d7f  mov dword ptr [0x1001bc90], ebp
10009d85  mov dword ptr [esp + 0x10], ebp
10009d89  jle 0x1000a06d
10009d8f  xor eax, eax
10009d91  lea ecx, [eax + eax*8]
10009d94  lea edx, [eax + ecx*2]
10009d97  mov eax, dword ptr [0x1001bc5c]
10009d9c  lea esi, [eax + edx*8]
10009d9f  cmp esi, ebp
10009da1  je 0x1000a053
10009da7  mov cx, word ptr [esi]
10009daa  push ebp
10009dab  push ecx
10009dac  call 0x10001370
10009db1  mov edx, dword ptr [eax + 0x3a]
10009db4  add esp, 8
10009db7  and edx, 7
10009dba  cmp dl, 2
10009dbd  jne 0x1000a053
10009dc3  cmp dword ptr [esi + 0x2c], ebp
10009dc6  jne 0x10009e25
10009dc8  cmp dword ptr [esi + 0x90], ebp
10009dce  je 0x1000a053
10009dd4  mov eax, dword ptr [0x1001bc90]
10009dd9  mov ecx, dword ptr [0x1001bc94]
10009ddf  cmp eax, ecx
10009de1  jl 0x10009e08
10009de3  mov ecx, dword ptr [0x1001bc98]
10009de9  add eax, 0xa
10009dec  mov dword ptr [0x1001bc94], eax
10009df1  add eax, eax
10009df3  push eax
10009df4  push ecx
10009df5  call dword ptr [0x1001a084]
10009dfb  mov dword ptr [0x1001bc98], eax
10009e00  mov eax, dword ptr [0x1001bc90]
10009e05  add esp, 8
10009e08  mov ecx, dword ptr [0x1001bc98]
10009e0e  mov dx, word ptr [esi]
10009e11  mov word ptr [ecx + eax*2], dx
10009e15  mov eax, dword ptr [0x1001bc90]
10009e1a  inc eax
10009e1b  mov dword ptr [0x1001bc90], eax
10009e20  jmp 0x1000a053
10009e25  test dword ptr [esi + 0x84], 0x80000000
10009e2f  jne 0x1000a053
10009e35  mov dword ptr [0x1001bc78], ebp
10009e3b  mov dx, word ptr [esi]
10009e3e  push 5
10009e40  push edx
10009e41  call 0x10007900
10009e46  mov eax, dword ptr [0x1001bc78]
10009e4b  add esp, 8
10009e4e  cmp eax, ebp
10009e50  jle 0x1000a053
10009e56  or ebx, 0xffffffff
10009e59  xor edi, edi
10009e5b  cmp eax, ebp
10009e5d  jle 0x10009ee5
10009e63  xor eax, eax
10009e65  lea esi, [eax*4]
10009e6c  mov eax, dword ptr [0x1001bc80]
10009e71  push ebp
10009e72  mov cx, word ptr [eax + esi]
10009e76  push ecx
10009e77  call 0x10001370
10009e7c  mov edx, dword ptr [eax + 0x3a]
10009e7f  add esp, 8
10009e82  and edx, 0x1020
10009e88  cmp edx, 0x20
10009e8b  je 0x10009ed2
10009e8d  mov eax, dword ptr [0x1001bc80]
10009e92  mov edx, dword ptr [0x1001bc58]
10009e98  mov ecx, dword ptr [eax + esi]
10009e9b  mov esi, dword ptr [edx + ecx*4]
10009e9e  cmp esi, ebp
10009ea0  je 0x10009ec2
10009ea2  mov ax, word ptr [esi + 2]
10009ea6  cmp ax, bp
10009ea9  je 0x10009ec2
10009eab  push ebp
10009eac  push eax
10009ead  call 0x10001370
10009eb2  mov eax, dword ptr [eax + 0x3a]
10009eb5  add esp, 8
10009eb8  and eax, 0x1020
10009ebd  cmp eax, 0x20
10009ec0  je 0x10009ee1
10009ec2  mov ecx, dword ptr [0x1001bc78]
10009ec8  inc edi
10009ec9  movsx eax, di
10009ecc  cmp eax, ecx
10009ece  jl 0x10009e65
10009ed0  jmp 0x10009ee5
10009ed2  mov edx, dword ptr [0x1001bc80]
10009ed8  movsx ecx, di
10009edb  mov bx, word ptr [edx + ecx*4]
10009edf  jmp 0x10009ee5
10009ee1  mov bx, word ptr [esi + 2]
10009ee5  xor eax, eax
10009ee7  cmp bx, bp
10009eea  setge al
10009eed  push eax
10009eee  call 0x10008f90
10009ef3  add esp, 4
10009ef6  mov edi, eax
10009ef8  push ebp
10009ef9  push edi
10009efa  call 0x10001370
10009eff  add esp, 8
10009f02  cmp bx, bp
10009f05  mov esi, eax
10009f07  jl 0x1000a00e
10009f0d  mov edx, dword ptr [esi + 0x3a]
10009f10  mov ecx, dword ptr [esi + 0x2a]
10009f13  or edx, 8
10009f16  add ecx, 0xff676980
10009f1c  push 2
10009f1e  mov dword ptr [esi + 0x3a], edx
10009f21  mov dword ptr [esi + 0x2a], ecx
10009f24  call 0x100084e0
10009f29  mov ecx, dword ptr [esi + 0x2a]
10009f2c  add esp, 4
10009f2f  add ecx, 0x989680
10009f35  mov dword ptr [esi + 0x2a], ecx
10009f38  mov eax, dword ptr [0x1001bc78]
10009f3d  xor esi, esi
10009f3f  cmp eax, ebp
10009f41  jle 0x10009f71
10009f43  xor eax, eax
10009f45  mov ecx, dword ptr [0x1001bc80]
10009f4b  mov edx, dword ptr [ecx + eax*4]
10009f4e  mov eax, dword ptr [0x1001bc58]
10009f53  mov eax, dword ptr [eax + edx*4]
10009f56  cmp eax, ebp
10009f58  je 0x10009f63
10009f5a  push eax
10009f5b  call 0x10009170
10009f60  add esp, 4
10009f63  mov ecx, dword ptr [0x1001bc78]
10009f69  inc esi
10009f6a  movsx eax, si
10009f6d  cmp eax, ecx
10009f6f  jl 0x10009f45
10009f71  push ebp
10009f72  push ebx
10009f73  call 0x10001370
10009f78  mov esi, eax
10009f7a  add esp, 8
10009f7d  mov ecx, dword ptr [esi + 0x3a]
10009f80  push ebp
10009f81  or cl, 0x80
10009f84  push edi
10009f85  mov dword ptr [esi + 0x3a], ecx
10009f88  call 0x10001370
10009f8d  mov ecx, dword ptr [eax + 0x3a]
10009f90  add esp, 8
10009f93  and ecx, 7
10009f96  cmp cl, 6
10009f99  je 0x1000a018
10009f9b  push 3
10009f9d  push ebx
10009f9e  call 0x10001370
10009fa3  add esp, 8
10009fa6  mov ebx, eax
10009fa8  push 3
10009faa  push edi
10009fab  call 0x10001370
10009fb0  mov ecx, eax
10009fb2  add esp, 8
10009fb5  cmp ecx, ebp
10009fb7  je 0x1000a018
10009fb9  cmp ebx, ebp
10009fbb  je 0x10009fdc
10009fbd  mov edx, dword ptr [ebx + 0x12]
10009fc0  mov edi, dword ptr [esi + 0x26]
10009fc3  add edx, edi
10009fc5  mov dword ptr [ecx + 0x12], edx
10009fc8  mov eax, dword ptr [ebx + 0x16]
10009fcb  add eax, dword ptr [esi + 0x2a]
10009fce  mov dword ptr [ecx + 0x16], eax
10009fd1  mov edx, dword ptr [esi + 0x2e]
10009fd4  add edx, dword ptr [ebx + 0x1a]
10009fd7  mov dword ptr [ecx + 0x1a], edx
10009fda  jmp 0x1000a018
10009fdc  mov eax, dword ptr [esi + 0x1a]
10009fdf  cdq 
10009fe0  sub eax, edx
10009fe2  mov edx, dword ptr [esi + 0x26]
10009fe5  sar eax, 1
10009fe7  add edx, eax
10009fe9  mov dword ptr [ecx + 0x12], edx
10009fec  mov eax, dword ptr [esi + 0x1e]
10009fef  cdq 
10009ff0  sub eax, edx
10009ff2  mov edx, dword ptr [esi + 0x2a]
10009ff5  sar eax, 1
10009ff7  add edx, eax
10009ff9  mov dword ptr [ecx + 0x16], edx
10009ffc  mov eax, dword ptr [esi + 0x22]
10009fff  cdq 
1000a000  sub eax, edx
1000a002  mov edx, dword ptr [esi + 0x2e]
1000a005  sar eax, 1
1000a007  add edx, eax
1000a009  mov dword ptr [ecx + 0x1a], edx
1000a00c  jmp 0x1000a018
1000a00e  push 2
1000a010  call 0x100084e0
1000a015  add esp, 4
1000a018  mov eax, dword ptr [0x1001bc78]
1000a01d  xor ecx, ecx
1000a01f  cmp eax, ebp
1000a021  jle 0x1000a053
1000a023  xor eax, eax
1000a025  mov edx, dword ptr [0x1001bc80]
1000a02b  mov eax, dword ptr [edx + eax*4]
1000a02e  mov edx, dword ptr [0x1001bc58]
1000a034  mov eax, dword ptr [edx + eax*4]
1000a037  cmp eax, ebp
1000a039  je 0x1000a045
1000a03b  or dword ptr [eax + 0x84], 0x80000000
1000a045  mov edx, dword ptr [0x1001bc78]
1000a04b  inc ecx
1000a04c  movsx eax, cx
1000a04f  cmp eax, edx
1000a051  jl 0x1000a025
1000a053  mov eax, dword ptr [esp + 0x10]
1000a057  mov edx, dword ptr [0x1001bc6c]
1000a05d  inc eax
1000a05e  mov dword ptr [esp + 0x10], eax
1000a062  movsx eax, ax
1000a065  cmp eax, edx
1000a067  jl 0x10009d91
1000a06d  xor ebx, ebx
1000a06f  cmp edx, ebp
1000a071  jle 0x1000a1bb
1000a077  xor eax, eax
1000a079  lea ecx, [eax + eax*8]
1000a07c  lea edx, [eax + ecx*2]
1000a07f  mov eax, dword ptr [0x1001bc5c]
1000a084  lea edi, [eax + edx*8]
1000a087  cmp edi, ebp
1000a089  je 0x1000a1a9
1000a08f  mov cx, word ptr [edi]
1000a092  push ebp
1000a093  push ecx
1000a094  call 0x10001370
1000a099  mov edx, dword ptr [eax + 0x3a]
1000a09c  add esp, 8
1000a09f  and edx, 0x1020
1000a0a5  cmp edx, 0x1020
1000a0ab  jne 0x1000a1a9
1000a0b1  mov dword ptr [0x1001bc78], ebp
1000a0b7  mov si, word ptr [edi]
1000a0ba  push ebp
1000a0bb  push esi
1000a0bc  call 0x10001370
1000a0c1  add esp, 8
1000a0c4  cmp eax, ebp
1000a0c6  je 0x1000a10d
1000a0c8  mov ecx, dword ptr [eax + 0x3a]
1000a0cb  and ecx, 7
1000a0ce  cmp cl, 6
1000a0d1  jne 0x1000a10d
1000a0d3  mov ecx, dword ptr [eax + 8]
1000a0d6  cmp ecx, ebp
1000a0d8  je 0x1000a10d
1000a0da  add eax, ecx
1000a0dc  mov ecx, dword ptr [eax + 0x3a]
1000a0df  mov si, word ptr [eax + 6]
1000a0e3  and ecx, 7
1000a0e6  cmp ecx, 2
1000a0e9  je 0x1000a109
1000a0eb  cmp ecx, 6
1000a0ee  je 0x1000a0fe
1000a0f0  mov ecx, dword ptr [eax + 0xc]
1000a0f3  cmp ecx, ebp
1000a0f5  je 0x1000a0fe
1000a0f7  mov si, word ptr [eax + ecx + 6]
1000a0fc  add eax, ecx
1000a0fe  mov ecx, dword ptr [eax + 0x3a]
1000a101  and ecx, 7
1000a104  cmp ecx, 2
1000a107  jne 0x1000a0eb
1000a109  cmp eax, ebp
1000a10b  jne 0x1000a0c8
1000a10d  push ebp
1000a10e  push esi
1000a10f  call 0x10007900
1000a114  mov dx, word ptr [edi]
1000a117  add esp, 8
1000a11a  push ebp
1000a11b  push edx
1000a11c  call 0x10001370
1000a121  mov esi, dword ptr [eax + 0x3a]
1000a124  add esp, 8
1000a127  or esi, 0x80
1000a12d  push 1
1000a12f  mov dword ptr [eax + 0x3a], esi
1000a132  call 0x10008f90
1000a137  add esp, 4
1000a13a  push ebp
1000a13b  push eax
1000a13c  call 0x10001370
1000a141  mov esi, eax
1000a143  add esp, 8
1000a146  mov ecx, dword ptr [esi + 0x3a]
1000a149  mov eax, dword ptr [esi + 0x2a]
1000a14c  or ecx, 8
1000a14f  add eax, 0xff676980
1000a154  push 2
1000a156  mov dword ptr [esi + 0x3a], ecx
1000a159  mov dword ptr [esi + 0x2a], eax
1000a15c  call 0x100084e0
1000a161  mov ecx, dword ptr [esi + 0x2a]
1000a164  add esp, 4
1000a167  add ecx, 0x989680
1000a16d  mov dword ptr [esi + 0x2a], ecx
1000a170  mov eax, dword ptr [0x1001bc78]
1000a175  xor esi, esi
1000a177  cmp eax, ebp
1000a179  jle 0x1000a1a9
1000a17b  xor eax, eax
1000a17d  mov ecx, dword ptr [0x1001bc80]
1000a183  mov edx, dword ptr [ecx + eax*4]
1000a186  mov eax, dword ptr [0x1001bc58]
1000a18b  mov eax, dword ptr [eax + edx*4]
1000a18e  cmp eax, ebp
1000a190  je 0x1000a19b
1000a192  push eax
1000a193  call 0x10009170
1000a198  add esp, 4
1000a19b  mov ecx, dword ptr [0x1001bc78]
1000a1a1  inc esi
1000a1a2  movsx eax, si
1000a1a5  cmp eax, ecx
1000a1a7  jl 0x1000a17d
1000a1a9  mov edx, dword ptr [0x1001bc6c]
1000a1af  inc ebx
1000a1b0  movsx eax, bx
1000a1b3  cmp eax, edx
1000a1b5  jl 0x1000a079
1000a1bb  xor ecx, ecx
1000a1bd  cmp edx, ebp
1000a1bf  jle 0x1000a1ef
1000a1c1  xor eax, eax
1000a1c3  mov edx, 0x7fffffff
1000a1c8  lea esi, [eax + eax*8]
1000a1cb  lea eax, [eax + esi*2]
1000a1ce  mov esi, dword ptr [0x1001bc5c]
1000a1d4  lea eax, [esi + eax*8]
1000a1d7  cmp eax, ebp
1000a1d9  je 0x1000a1e1
1000a1db  and dword ptr [eax + 0x84], edx
1000a1e1  mov esi, dword ptr [0x1001bc6c]
1000a1e7  inc ecx
1000a1e8  movsx eax, cx
1000a1eb  cmp eax, esi
1000a1ed  jl 0x1000a1c8
1000a1ef  pop edi
1000a1f0  pop esi
1000a1f1  pop ebp
1000a1f2  pop ebx
1000a1f3  pop ecx
1000a1f4  ret 
