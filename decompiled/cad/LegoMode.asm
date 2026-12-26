10003720  push ecx
10003721  push ebp
10003722  xor ebp, ebp
10003724  push ebp
10003725  mov dword ptr [0x1001bbf0], 1
1000372f  call 0x10001240
10003734  mov ecx, eax
10003736  mov eax, dword ptr [0x1001bc8c]
1000373b  add esp, 4
1000373e  cmp eax, ecx
10003740  mov dword ptr [esp + 4], ecx
10003744  je 0x10003a70
1000374a  push edi
1000374b  push esi
1000374c  cmp eax, 1
1000374f  push ebx
10003750  jne 0x10003860
10003756  call 0x10002700
1000375b  mov eax, dword ptr [0x1003d1f0]
10003760  mov ecx, dword ptr [eax + 0x1c8]
10003766  mov edx, dword ptr [ecx]
10003768  add edx, 0x100
1000376e  push edx
1000376f  call 0x1000b410
10003774  mov eax, dword ptr [0x1003d1f0]
10003779  add esp, 4
1000377c  mov ecx, dword ptr [eax + 0x1c8]
10003782  mov edx, dword ptr [ecx]
10003784  add edx, 0x100
1000378a  push edx
1000378b  call 0x100094b0
10003790  add esp, 4
10003793  call 0x1000b040
10003798  call 0x1000a380
1000379d  call 0x1000bc30
100037a2  mov eax, dword ptr [0x1001bc6c]
100037a7  mov edi, dword ptr [0x1001bc5c]
100037ad  xor ebx, ebx
100037af  cmp eax, ebp
100037b1  jl 0x10003805
100037b3  mov ebp, 0x5fffffff
100037b8  mov ax, word ptr [edi]
100037bb  push 0
100037bd  push eax
100037be  call 0x10001370
100037c3  mov esi, eax
100037c5  add esp, 8
100037c8  test esi, esi
100037ca  je 0x100037f3
100037cc  test dword ptr [esi + 0x3e], 0x20000000
100037d3  je 0x100037f0
100037d5  mov cx, word ptr [edi]
100037d8  push 6
100037da  push ecx
100037db  call 0x10001370
100037e0  add esp, 8
100037e3  test eax, eax
100037e5  je 0x100037f0
100037e7  push eax
100037e8  call 0x10001160
100037ed  add esp, 4
100037f0  and dword ptr [esi + 0x3e], ebp
100037f3  mov eax, dword ptr [0x1001bc6c]
100037f8  add edi, 0x98
100037fe  inc ebx
100037ff  cmp ebx, eax
10003801  jle 0x100037b8
10003803  xor ebp, ebp
10003805  push ebp
10003806  mov word ptr [0x1001bce4], 0xffff
1000380f  mov word ptr [0x1001bce8], bp
10003816  call 0x10011420
1000381b  mov esi, dword ptr [0x1001bca4]
10003821  add esp, 4
10003824  cmp esi, ebp
10003826  jne 0x10003834
10003828  xor eax, eax
1000382a  mov dword ptr [0x1001bc78], eax
1000382f  jmp 0x100038e1
10003834  mov ecx, dword ptr [0x1001bca8]
1000383a  mov edi, dword ptr [0x1001bc80]
10003840  mov dword ptr [0x1001bc78], ecx
10003846  rep movsd dword ptr es:[edi], dword ptr [esi]
10003848  mov edx, dword ptr [0x1001bca4]
1000384e  push edx
1000384f  call dword ptr [0x1001a094]
10003855  add esp, 4
10003858  mov dword ptr [0x1001bca4], ebp
1000385e  jmp 0x100038dc
10003860  cmp eax, 3
10003863  jne 0x100038dc
10003865  mov eax, dword ptr [0x1001bc84]
1000386a  mov dword ptr [0x1001bc88], ebp
10003870  cmp eax, ebp
10003872  je 0x10003884
10003874  push eax
10003875  call dword ptr [0x1001a094]
1000387b  add esp, 4
1000387e  mov dword ptr [0x1001bc84], ebp
10003884  mov eax, dword ptr [0x1001bc6c]
10003889  mov esi, dword ptr [0x1001bc5c]
1000388f  xor edi, edi
10003891  cmp eax, ebp
10003893  jl 0x100038dc
10003895  mov ax, word ptr [esi]
10003898  push ebp
10003899  push eax
1000389a  call 0x10001370
1000389f  add esp, 8
100038a2  cmp eax, ebp
100038a4  je 0x100038cc
100038a6  mov edx, dword ptr [eax + 0x3e]
100038a9  and edx, 0x7fffffff
100038af  mov dword ptr [eax + 0x3e], edx
100038b2  mov ecx, dword ptr [esi + 0x84]
100038b8  test ecx, 0x4000000
100038be  je 0x100038cc
100038c0  push 1
100038c2  push esi
100038c3  push eax
100038c4  call 0x1000bf20
100038c9  add esp, 0xc
100038cc  mov eax, dword ptr [0x1001bc6c]
100038d1  add esi, 0x98
100038d7  inc edi
100038d8  cmp edi, eax
100038da  jle 0x10003895
100038dc  mov eax, dword ptr [0x1001bc78]
100038e1  mov ecx, dword ptr [esp + 0x10]
100038e5  cmp ecx, 1
100038e8  jne 0x1000394c
100038ea  cmp eax, ebp
100038ec  mov dword ptr [0x1001bca8], ebp
100038f2  jle 0x1000392a
100038f4  lea ecx, [eax*4]
100038fb  push ecx
100038fc  call dword ptr [0x1001a088]
10003902  add esp, 4
10003905  cmp eax, ebp
10003907  mov dword ptr [0x1001bca4], eax
1000390c  je 0x1000392a
1000390e  mov ecx, dword ptr [0x1001bc78]
10003914  mov esi, dword ptr [0x1001bc80]
1000391a  mov edi, eax
1000391c  rep movsd dword ptr es:[edi], dword ptr [esi]
1000391e  mov edx, dword ptr [0x1001bc78]
10003924  mov dword ptr [0x1001bca8], edx
1000392a  call 0x1000a200
1000392f  call 0x10009d70
10003934  call 0x1000a570
10003939  mov word ptr [0x1001bce8], 2
10003942  call 0x10014b80
10003947  jmp 0x10003a63
1000394c  cmp ecx, 3
1000394f  jne 0x10003a63
10003955  cmp eax, ebp
10003957  mov dword ptr [0x1001bc88], ebp
1000395d  jle 0x10003a63
10003963  shl eax, 2
10003966  push eax
10003967  call dword ptr [0x1001a088]
1000396d  add esp, 4
10003970  cmp eax, ebp
10003972  mov dword ptr [0x1001bc84], eax
10003977  je 0x10003a63
1000397d  push 0x60000000
10003982  call 0x1000bca0
10003987  mov ecx, dword ptr [0x1001bc78]
1000398d  mov edx, dword ptr [0x1001bc84]
10003993  mov eax, dword ptr [0x1001bc88]
10003998  add esp, 4
1000399b  push ecx
1000399c  push edx
1000399d  push eax
1000399e  call 0x10009610
100039a3  add esp, 0xc
100039a6  mov dword ptr [0x1001bc88], eax
100039ab  push 0x70000000
100039b0  call 0x1000bce0
100039b5  mov eax, dword ptr [0x1001bc6c]
100039ba  mov esi, dword ptr [0x1001bc5c]
100039c0  add esp, 4
100039c3  xor edi, edi
100039c5  cmp eax, ebp
100039c7  jl 0x10003a1b
100039c9  mov ebx, 0x80000000
100039ce  mov cx, word ptr [esi]
100039d1  push ebp
100039d2  push ecx
100039d3  call 0x10001370
100039d8  add esp, 8
100039db  cmp eax, ebp
100039dd  je 0x10003a0b
100039df  mov edx, dword ptr [eax + 0x3a]
100039e2  and edx, 7
100039e5  cmp dl, 2
100039e8  jne 0x10003a0b
100039ea  mov edx, dword ptr [eax + 0x3e]
100039ed  or edx, ebx
100039ef  mov dword ptr [eax + 0x3e], edx
100039f2  mov ecx, dword ptr [esi + 0x84]
100039f8  test ecx, 0x4000000
100039fe  je 0x10003a0b
10003a00  push ebp
10003a01  push esi
10003a02  push eax
10003a03  call 0x1000bf20
10003a08  add esp, 0xc
10003a0b  mov eax, dword ptr [0x1001bc6c]
10003a10  add esi, 0x98
10003a16  inc edi
10003a17  cmp edi, eax
10003a19  jle 0x100039ce
10003a1b  mov eax, dword ptr [0x1001bc88]
10003a20  xor esi, esi
10003a22  cmp eax, ebp
10003a24  jle 0x10003a63
10003a26  mov eax, dword ptr [0x1001bc84]
10003a2b  mov edx, dword ptr [0x1001bc58]
10003a31  mov ecx, dword ptr [eax + esi*4]
10003a34  and ecx, 0x7fff
10003a3a  mov eax, dword ptr [edx + ecx*4]
10003a3d  cmp eax, ebp
10003a3f  je 0x10003a59
10003a41  mov ax, word ptr [eax]
10003a44  push ebp
10003a45  push eax
10003a46  call 0x10001370
10003a4b  add esp, 8
10003a4e  cmp eax, ebp
10003a50  je 0x10003a59
10003a52  and dword ptr [eax + 0x3e], 0x7fffffff
10003a59  mov eax, dword ptr [0x1001bc88]
10003a5e  inc esi
10003a5f  cmp esi, eax
10003a61  jl 0x10003a26
10003a63  mov ecx, dword ptr [esp + 0x10]
10003a67  pop ebx
10003a68  pop esi
10003a69  mov dword ptr [0x1001bc8c], ecx
10003a6f  pop edi
10003a70  mov dword ptr [0x1001bbf0], ebp
10003a76  pop ebp
10003a77  pop ecx
10003a78  ret 
