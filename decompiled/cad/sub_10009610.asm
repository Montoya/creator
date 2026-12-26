10009610  mov eax, dword ptr [esp + 4]
10009614  mov ecx, dword ptr [esp + 0xc]
10009618  sub esp, 0x18
1000961b  cmp eax, ecx
1000961d  push ebx
1000961e  push ebp
1000961f  push esi
10009620  push edi
10009621  jge 0x10009c47
10009627  mov eax, dword ptr [0x1001bc78]
1000962c  mov ebp, 0x7fffffff
10009631  mov edx, 0x80000000
10009636  xor ebx, ebx
10009638  test eax, eax
1000963a  mov dword ptr [esp + 0x20], ebp
1000963e  mov dword ptr [esp + 0x1c], ebp
10009642  mov dword ptr [esp + 0x18], edx
10009646  jle 0x10009746
1000964c  mov ecx, dword ptr [0x1001bc80]
10009652  mov dword ptr [esp + 0x24], eax
10009656  mov dword ptr [esp + 0x10], ecx
1000965a  mov eax, dword ptr [esp + 0x10]
1000965e  mov ecx, dword ptr [eax]
10009660  mov eax, dword ptr [0x1001bc58]
10009665  mov esi, dword ptr [eax + ecx*4]
10009668  test esi, esi
1000966a  je 0x1000972c
10009670  test dword ptr [esi + 0x84], 0x20000000
1000967a  je 0x1000972c
10009680  test ebx, ebx
10009682  jne 0x10009686
10009684  mov ebx, esi
10009686  mov eax, dword ptr [esi + 0x5c]
10009689  mov dword ptr [esp + 0x14], 0
10009691  test eax, eax
10009693  jle 0x100096ec
10009695  mov edi, dword ptr [esi + 0x74]
10009698  test edi, edi
1000969a  je 0x100096ec
1000969c  test eax, eax
1000969e  jle 0x100096ec
100096a0  mov ebp, eax
100096a2  mov edx, dword ptr [0x1001bc80]
100096a8  xor ecx, ecx
100096aa  xor eax, eax
100096ac  mov ax, word ptr [edi]
100096af  cmp eax, dword ptr [edx]
100096b1  je 0x100096c1
100096b3  inc ecx
100096b4  add edx, 4
100096b7  cmp ecx, dword ptr [0x1001bc78]
100096bd  jl 0x100096af
100096bf  jmp 0x100096de
100096c1  mov ecx, dword ptr [0x1001bc58]
100096c7  mov eax, dword ptr [ecx + eax*4]
100096ca  test eax, eax
100096cc  je 0x100096de
100096ce  test dword ptr [eax + 0x84], 0x10000000
100096d8  jne 0x100096de
100096da  inc dword ptr [esp + 0x14]
100096de  add edi, 2
100096e1  dec ebp
100096e2  jne 0x100096a2
100096e4  mov edx, dword ptr [esp + 0x18]
100096e8  mov ebp, dword ptr [esp + 0x1c]
100096ec  mov eax, dword ptr [esp + 0x14]
100096f0  test eax, eax
100096f2  jne 0x1000972c
100096f4  mov eax, dword ptr [esi + 0x2c]
100096f7  mov ecx, dword ptr [esi + 0x20]
100096fa  add eax, ecx
100096fc  cmp eax, edx
100096fe  jg 0x10009716
10009700  jne 0x1000972c
10009702  mov ecx, dword ptr [esi + 0x1c]
10009705  cmp ecx, ebp
10009707  jl 0x10009716
10009709  jne 0x1000972c
1000970b  mov ecx, dword ptr [esp + 0x20]
1000970f  mov edi, dword ptr [esi + 0x24]
10009712  cmp edi, ecx
10009714  jge 0x1000972c
10009716  mov ebp, dword ptr [esi + 0x1c]
10009719  mov edx, eax
1000971b  mov eax, dword ptr [esi + 0x24]
1000971e  mov dword ptr [esp + 0x18], edx
10009722  mov dword ptr [esp + 0x1c], ebp
10009726  mov dword ptr [esp + 0x20], eax
1000972a  mov ebx, esi
1000972c  mov ecx, dword ptr [esp + 0x10]
10009730  mov eax, dword ptr [esp + 0x24]
10009734  add ecx, 4
10009737  dec eax
10009738  mov dword ptr [esp + 0x10], ecx
1000973c  mov dword ptr [esp + 0x24], eax
10009740  jne 0x1000965a
10009746  test ebx, ebx
10009748  je 0x10009c47
1000974e  mov edx, dword ptr [esp + 0x30]
10009752  mov eax, dword ptr [esp + 0x2c]
10009756  xor ecx, ecx
10009758  inc eax
10009759  mov cx, word ptr [ebx]
1000975c  mov dword ptr [esp + 0x2c], eax
10009760  mov dword ptr [edx + eax*4 - 4], ecx
10009764  mov ecx, dword ptr [ebx + 0x84]
1000976a  and ecx, 0xdfffffff
10009770  or ecx, 0x10000000
10009776  mov dword ptr [ebx + 0x84], ecx
1000977c  mov dword ptr [0x1001bc88], eax
10009781  mov ebp, dword ptr [ebx + 0x60]
10009784  lea esi, [ebp + ebp]
10009788  push esi
10009789  call dword ptr [0x1001a088]
1000978f  mov ecx, esi
10009791  mov esi, dword ptr [ebx + 0x78]
10009794  mov edx, ecx
10009796  mov edi, eax
10009798  shr ecx, 2
1000979b  rep movsd dword ptr es:[edi], dword ptr [esi]
1000979d  mov ecx, edx
1000979f  mov dword ptr [esp + 0x18], eax
100097a3  and ecx, 3
100097a6  lea eax, [ebx + 2]
100097a9  add esp, 4
100097ac  rep movsb byte ptr es:[edi], byte ptr [esi]
100097ae  cmp word ptr [eax], 0
100097b2  je 0x1000997f
100097b8  mov esi, eax
100097ba  mov dword ptr [esp + 0x18], esi
100097be  jmp 0x100097c4
100097c0  mov esi, dword ptr [esp + 0x18]
100097c4  mov ax, word ptr [esi]
100097c7  push 0
100097c9  push eax
100097ca  call 0x10001370
100097cf  mov ecx, dword ptr [eax + 0x3a]
100097d2  add esp, 8
100097d5  and ecx, 7
100097d8  cmp cl, 6
100097db  jne 0x1000997f
100097e1  mov dx, word ptr [esi]
100097e4  push 0
100097e6  push edx
100097e7  call 0x10001370
100097ec  mov ecx, dword ptr [eax + 0x3a]
100097ef  add esp, 8
100097f2  and ecx, 7
100097f5  mov dword ptr [esp + 0x10], eax
100097f9  cmp cl, 2
100097fc  mov dword ptr [esp + 0x20], eax
10009800  je 0x1000981b
10009802  mov ecx, dword ptr [eax + 8]
10009805  test ecx, ecx
10009807  je 0x10009817
10009809  mov edx, dword ptr [eax + ecx + 0x3a]
1000980d  add eax, ecx
1000980f  and edx, 7
10009812  cmp dl, 2
10009815  jne 0x10009802
10009817  mov dword ptr [esp + 0x10], eax
1000981b  mov eax, dword ptr [esp + 0x30]
1000981f  mov ecx, dword ptr [esp + 0x2c]
10009823  lea edx, [eax + ecx*4]
10009826  mov dword ptr [esp + 0x24], edx
1000982a  mov eax, dword ptr [esp + 0x10]
1000982e  mov ecx, dword ptr [eax + 0x3a]
10009831  and ecx, 7
10009834  cmp cl, 2
10009837  jne 0x10009903
1000983d  mov ecx, dword ptr [0x1001bc58]
10009843  xor edx, edx
10009845  mov dx, word ptr [eax + 6]
10009849  mov ebx, dword ptr [ecx + edx*4]
1000984c  test ebx, ebx
1000984e  je 0x10009907
10009854  test dword ptr [ebx + 0x84], 0x20000000
1000985e  je 0x10009907
10009864  mov ecx, dword ptr [ebx + 0x60]
10009867  mov eax, dword ptr [ebx + 0x5c]
1000986a  mov edx, ebp
1000986c  add edx, ecx
1000986e  add edx, eax
10009870  mov eax, dword ptr [esp + 0x14]
10009874  shl edx, 1
10009876  push edx
10009877  push eax
10009878  call dword ptr [0x1001a084]
1000987e  mov ecx, dword ptr [ebx + 0x60]
10009881  mov esi, dword ptr [ebx + 0x78]
10009884  shl ecx, 1
10009886  mov edx, ecx
10009888  lea edi, [eax + ebp*2]
1000988b  shr ecx, 2
1000988e  rep movsd dword ptr es:[edi], dword ptr [esi]
10009890  mov ecx, edx
10009892  mov dword ptr [esp + 0x1c], eax
10009896  and ecx, 3
10009899  add esp, 8
1000989c  rep movsb byte ptr es:[edi], byte ptr [esi]
1000989e  mov edi, dword ptr [ebx + 0x60]
100098a1  mov ecx, dword ptr [ebx + 0x5c]
100098a4  mov esi, dword ptr [ebx + 0x74]
100098a7  add ebp, edi
100098a9  shl ecx, 1
100098ab  lea edi, [eax + ebp*2]
100098ae  mov eax, ecx
100098b0  shr ecx, 2
100098b3  rep movsd dword ptr es:[edi], dword ptr [esi]
100098b5  mov ecx, eax
100098b7  and ecx, 3
100098ba  rep movsb byte ptr es:[edi], byte ptr [esi]
100098bc  mov edx, dword ptr [ebx + 0x5c]
100098bf  xor ecx, ecx
100098c1  add ebp, edx
100098c3  mov edx, dword ptr [esp + 0x10]
100098c7  mov cx, word ptr [edx + 6]
100098cb  mov eax, ecx
100098cd  mov ecx, dword ptr [esp + 0x24]
100098d1  or ah, 0x80
100098d4  mov dword ptr [ecx], eax
100098d6  mov eax, dword ptr [esp + 0x2c]
100098da  inc eax
100098db  add ecx, 4
100098de  mov dword ptr [esp + 0x24], ecx
100098e2  mov dword ptr [0x1001bc88], eax
100098e7  mov ecx, dword ptr [ebx + 0x84]
100098ed  mov dword ptr [esp + 0x2c], eax
100098f1  and ecx, 0xdfffffff
100098f7  or ecx, 0x10000000
100098fd  mov dword ptr [ebx + 0x84], ecx
10009903  mov eax, dword ptr [esp + 0x10]
10009907  cmp eax, dword ptr [esp + 0x20]
1000990b  je 0x1000995c
1000990d  mov ecx, dword ptr [eax + 0xc]
10009910  test ecx, ecx
10009912  je 0x10009950
10009914  mov edx, dword ptr [eax + ecx + 0x3a]
10009918  add eax, ecx
1000991a  and edx, 7
1000991d  mov dword ptr [esp + 0x10], eax
10009921  cmp dl, 2
10009924  je 0x1000982a
1000992a  mov ecx, eax
1000992c  mov eax, dword ptr [ecx + 8]
1000992f  test eax, eax
10009931  je 0x1000982a
10009937  mov ecx, dword ptr [esp + 0x10]
1000993b  add ecx, eax
1000993d  mov dword ptr [esp + 0x10], ecx
10009941  mov eax, dword ptr [ecx + 0x3a]
10009944  and eax, 7
10009947  cmp al, 2
10009949  jne 0x1000992c
1000994b  jmp 0x1000982a
10009950  mov ecx, dword ptr [eax + 0x10]
10009953  mov dword ptr [esp + 0x10], ecx
10009957  jmp 0x1000982a
1000995c  mov eax, dword ptr [esp + 0x18]
10009960  mov ecx, dword ptr [0x1001bc58]
10009966  xor edx, edx
10009968  mov dx, word ptr [eax]
1000996b  mov eax, dword ptr [ecx + edx*4]
1000996e  add eax, 2
10009971  mov dword ptr [esp + 0x18], eax
10009975  cmp word ptr [eax], 0
10009979  jne 0x100097c0
1000997f  xor edx, edx
10009981  test ebp, ebp
10009983  jle 0x10009a73
10009989  mov eax, dword ptr [esp + 0x14]
1000998d  lea esi, [eax + 2]
10009990  mov dword ptr [esp + 0x10], esi
10009994  mov ecx, dword ptr [esp + 0x2c]
10009998  mov dword ptr [esp + 0x18], 0
100099a0  test ecx, ecx
100099a2  jle 0x10009a01
100099a4  mov ecx, dword ptr [esp + 0x30]
100099a8  xor edi, edi
100099aa  mov di, word ptr [eax]
100099ad  mov dword ptr [esp + 0x24], edi
100099b1  jmp 0x100099b7
100099b3  mov edi, dword ptr [esp + 0x24]
100099b7  mov ebx, dword ptr [ecx]
100099b9  and ebx, 0x7fff
100099bf  cmp ebx, edi
100099c1  je 0x100099d9
100099c3  mov edi, dword ptr [esp + 0x18]
100099c7  mov ebx, dword ptr [esp + 0x2c]
100099cb  inc edi
100099cc  add ecx, 4
100099cf  cmp edi, ebx
100099d1  mov dword ptr [esp + 0x18], edi
100099d5  jl 0x100099b3
100099d7  jmp 0x10009a01
100099d9  mov ecx, ebp
100099db  mov edi, eax
100099dd  sub ecx, edx
100099df  lea ecx, [ecx + ecx - 2]
100099e3  mov ebx, ecx
100099e5  shr ecx, 2
100099e8  rep movsd dword ptr es:[edi], dword ptr [esi]
100099ea  mov ecx, ebx
100099ec  and ecx, 3
100099ef  dec ebp
100099f0  rep movsb byte ptr es:[edi], byte ptr [esi]
100099f2  mov esi, dword ptr [esp + 0x10]
100099f6  dec edx
100099f7  sub esi, 2
100099fa  sub eax, 2
100099fd  mov dword ptr [esp + 0x10], esi
10009a01  mov ecx, dword ptr [esp + 0x2c]
10009a05  mov edi, dword ptr [esp + 0x18]
10009a09  cmp edi, ecx
10009a0b  jne 0x10009a60
10009a0d  mov edi, dword ptr [0x1001bc78]
10009a13  xor ecx, ecx
10009a15  test edi, edi
10009a17  jle 0x10009a34
10009a19  mov edi, dword ptr [0x1001bc80]
10009a1f  xor ebx, ebx
10009a21  mov bx, word ptr [eax]
10009a24  cmp dword ptr [edi], ebx
10009a26  je 0x10009a34
10009a28  inc ecx
10009a29  add edi, 4
10009a2c  cmp ecx, dword ptr [0x1001bc78]
10009a32  jl 0x10009a24
10009a34  cmp ecx, dword ptr [0x1001bc78]
10009a3a  jne 0x10009a60
10009a3c  mov ecx, ebp
10009a3e  mov edi, eax
10009a40  sub ecx, edx
10009a42  lea ecx, [ecx + ecx - 2]
10009a46  mov ebx, ecx
10009a48  shr ecx, 2
10009a4b  rep movsd dword ptr es:[edi], dword ptr [esi]
10009a4d  mov ecx, ebx
10009a4f  and ecx, 3
10009a52  dec ebp
10009a53  rep movsb byte ptr es:[edi], byte ptr [esi]
10009a55  mov esi, dword ptr [esp + 0x10]
10009a59  dec edx
10009a5a  sub esi, 2
10009a5d  sub eax, 2
10009a60  inc edx
10009a61  add esi, 2
10009a64  add eax, 2
10009a67  cmp edx, ebp
10009a69  mov dword ptr [esp + 0x10], esi
10009a6d  jl 0x10009994
10009a73  cmp ebp, 1
10009a76  jle 0x10009c29
10009a7c  mov ebx, dword ptr [esp + 0x14]
10009a80  test ebx, ebx
10009a82  je 0x10009c29
10009a88  mov edx, dword ptr [0x1001bc78]
10009a8e  lea eax, [edx*4]
10009a95  push eax
10009a96  call dword ptr [0x1001a088]
10009a9c  add esp, 4
10009a9f  mov dword ptr [esp + 0x20], eax
10009aa3  test eax, eax
10009aa5  je 0x10009c29
10009aab  push 0x40000000
10009ab0  call 0x1000bce0
10009ab5  mov ecx, dword ptr [0x1001bc78]
10009abb  mov esi, dword ptr [0x1001bc80]
10009ac1  mov edi, dword ptr [esp + 0x24]
10009ac5  mov edx, ebx
10009ac7  add esp, 4
10009aca  rep movsd dword ptr es:[edi], dword ptr [esi]
10009acc  mov ax, word ptr [edx]
10009acf  mov ecx, dword ptr [0x1001bc78]
10009ad5  push 5
10009ad7  push eax
10009ad8  mov dword ptr [esp + 0x24], ecx
10009adc  call 0x10007900
10009ae1  add esp, 8
10009ae4  push 0x40000000
10009ae9  call 0x1000bca0
10009aee  add esp, 4
10009af1  xor eax, eax
10009af3  test ebp, ebp
10009af5  jle 0x10009b1e
10009af7  mov edx, dword ptr [0x1001bc58]
10009afd  mov esi, 0x40000000
10009b02  xor ecx, ecx
10009b04  mov cx, word ptr [ebx]
10009b07  mov ecx, dword ptr [edx + ecx*4]
10009b0a  test ecx, ecx
10009b0c  je 0x10009b16
10009b0e  test dword ptr [ecx + 0x84], esi
10009b14  je 0x10009b1e
10009b16  inc eax
10009b17  add ebx, 2
10009b1a  cmp eax, ebp
10009b1c  jl 0x10009b02
10009b1e  cmp eax, ebp
10009b20  je 0x10009bed
10009b26  mov ebx, dword ptr [esp + 0x14]
10009b2a  test ebp, ebp
10009b2c  jle 0x10009bed
10009b32  mov dword ptr [esp + 0x24], ebp
10009b36  mov eax, dword ptr [0x1001bc58]
10009b3b  xor edx, edx
10009b3d  mov dx, word ptr [ebx]
10009b40  mov edi, dword ptr [eax + edx*4]
10009b43  test edi, edi
10009b45  je 0x10009bdb
10009b4b  mov esi, dword ptr [edi + 0x5c]
10009b4e  test esi, esi
10009b50  jle 0x10009b83
10009b52  mov ecx, dword ptr [edi + 0x74]
10009b55  test ecx, ecx
10009b57  je 0x10009b83
10009b59  xor edx, edx
10009b5b  test esi, esi
10009b5d  jle 0x10009b7f
10009b5f  mov ebp, eax
10009b61  xor eax, eax
10009b63  mov ax, word ptr [ecx]
10009b66  mov eax, dword ptr [ebp + eax*4]
10009b6a  test eax, eax
10009b6c  je 0x10009b77
10009b6e  test byte ptr [eax + 0x87], 0x20
10009b75  jne 0x10009b7f
10009b77  inc edx
10009b78  add ecx, 2
10009b7b  cmp edx, esi
10009b7d  jl 0x10009b61
10009b7f  cmp edx, esi
10009b81  jne 0x10009bdb
10009b83  test edi, edi
10009b85  je 0x10009bdb
10009b87  test dword ptr [edi + 0x84], 0x10000000
10009b91  jne 0x10009bdb
10009b93  push 0x40000000
10009b98  call 0x1000bce0
10009b9d  mov cx, word ptr [ebx]
10009ba0  add esp, 4
10009ba3  push 5
10009ba5  push ecx
10009ba6  call 0x10007900
10009bab  add esp, 8
10009bae  push 0x40000000
10009bb3  call 0x1000bca0
10009bb8  mov edx, dword ptr [esp + 0x38]
10009bbc  mov eax, dword ptr [esp + 0x34]
10009bc0  mov ecx, dword ptr [esp + 0x30]
10009bc4  add esp, 4
10009bc7  push edx
10009bc8  push eax
10009bc9  push ecx
10009bca  call 0x10009610
10009bcf  add esp, 0xc
10009bd2  mov dword ptr [esp + 0x2c], eax
10009bd6  mov dword ptr [0x1001bc88], eax
10009bdb  mov eax, dword ptr [esp + 0x24]
10009bdf  add ebx, 2
10009be2  dec eax
10009be3  mov dword ptr [esp + 0x24], eax
10009be7  jne 0x10009b36
10009bed  push 0x40000000
10009bf2  call 0x1000bce0
10009bf7  mov ebx, dword ptr [esp + 0x24]
10009bfb  mov ecx, dword ptr [esp + 0x20]
10009bff  mov edi, dword ptr [0x1001bc80]
10009c05  add esp, 4
10009c08  mov esi, ebx
10009c0a  mov dword ptr [0x1001bc78], ecx
10009c10  rep movsd dword ptr es:[edi], dword ptr [esi]
10009c12  push 0x40000000
10009c17  call 0x1000bca0
10009c1c  add esp, 4
10009c1f  push ebx
10009c20  call dword ptr [0x1001a094]
10009c26  add esp, 4
10009c29  mov edx, dword ptr [esp + 0x14]
10009c2d  push edx
10009c2e  call dword ptr [0x1001a094]
10009c34  mov eax, dword ptr [esp + 0x38]
10009c38  mov ecx, dword ptr [esp + 0x30]
10009c3c  add esp, 4
10009c3f  cmp ecx, eax
10009c41  jl 0x10009627
10009c47  mov eax, dword ptr [esp + 0x2c]
10009c4b  pop edi
10009c4c  pop esi
10009c4d  pop ebp
10009c4e  pop ebx
10009c4f  add esp, 0x18
10009c52  ret 
