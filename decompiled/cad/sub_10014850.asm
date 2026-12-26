10014850  sub esp, 0x50
10014853  push ebx
10014854  push ebp
10014855  mov bl, 7
10014857  mov dl, 0xb
10014859  mov cl, 4
1001485b  mov al, 0xd
1001485d  push esi
1001485e  push edi
1001485f  mov byte ptr [esp + 0x10], 1
10014864  mov byte ptr [esp + 0x11], 5
10014869  mov byte ptr [esp + 0x12], 0xf
1001486e  mov byte ptr [esp + 0x13], 9
10014873  mov byte ptr [esp + 0x14], 3
10014878  mov byte ptr [esp + 0x15], 0xc
1001487d  mov byte ptr [esp + 0x16], 8
10014882  mov byte ptr [esp + 0x17], 0xe
10014887  mov byte ptr [esp + 0x18], 0x10
1001488c  mov byte ptr [esp + 0x19], 0xa
10014891  mov byte ptr [esp + 0x1a], 2
10014896  mov byte ptr [esp + 0x1b], 6
1001489b  mov byte ptr [esp + 0x1c], bl
1001489f  mov byte ptr [esp + 0x1d], dl
100148a3  mov byte ptr [esp + 0x1e], cl
100148a7  mov byte ptr [esp + 0x1f], al
100148ab  mov byte ptr [esp + 0x20], 0x33
100148b0  mov byte ptr [esp + 0x21], 0x1b
100148b5  mov byte ptr [esp + 0x22], 0x13
100148ba  mov byte ptr [esp + 0x23], 0x23
100148bf  mov byte ptr [esp + 0x24], 0x35
100148c4  mov byte ptr [esp + 0x25], 0x28
100148c9  mov byte ptr [esp + 0x26], 0x18
100148ce  mov byte ptr [esp + 0x27], 0x20
100148d3  mov byte ptr [esp + 0x28], 0x29
100148d8  mov byte ptr [esp + 0x29], dl
100148dc  mov byte ptr [esp + 0x2a], 3
100148e1  mov byte ptr [esp + 0x2b], 0x11
100148e6  mov byte ptr [esp + 0x2c], 0x1d
100148eb  mov byte ptr [esp + 0x2d], 0x37
100148f0  mov byte ptr [esp + 0x2e], 0x30
100148f5  mov byte ptr [esp + 0x2f], 0x3d
100148fa  mov byte ptr [esp + 0x30], 0x19
100148ff  mov byte ptr [esp + 0x31], 5
10014904  mov byte ptr [esp + 0x32], 1
10014909  mov byte ptr [esp + 0x33], 9
1001490e  mov byte ptr [esp + 0x34], 0x15
10014913  mov byte ptr [esp + 0x35], 0x2d
10014918  mov byte ptr [esp + 0x36], 0x3f
1001491d  mov byte ptr [esp + 0x37], 0x31
10014922  mov byte ptr [esp + 0x38], 0x21
10014927  mov byte ptr [esp + 0x39], al
1001492b  mov byte ptr [esp + 0x3a], bl
1001492f  mov byte ptr [esp + 0x3b], 0xf
10014934  mov byte ptr [esp + 0x3c], 0x25
10014939  mov byte ptr [esp + 0x3d], 0x39
1001493e  mov byte ptr [esp + 0x3e], 0x2c
10014943  mov byte ptr [esp + 0x3f], 0x3b
10014948  mov byte ptr [esp + 0x40], 0x36
1001494d  mov byte ptr [esp + 0x41], 0x27
10014952  mov byte ptr [esp + 0x42], 0x17
10014957  mov byte ptr [esp + 0x43], 0x1f
1001495c  mov byte ptr [esp + 0x44], 0x34
10014961  mov byte ptr [esp + 0x45], 0x1c
10014966  mov byte ptr [esp + 0x46], 0x14
1001496b  mov byte ptr [esp + 0x47], 0x24
10014970  mov byte ptr [esp + 0x48], 0x1e
10014975  mov byte ptr [esp + 0x49], 0x38
1001497a  mov byte ptr [esp + 0x4a], 0x2f
1001497f  mov byte ptr [esp + 0x4b], 0x3e
10014984  mov byte ptr [esp + 0x4c], 0x2a
10014989  mov byte ptr [esp + 0x4d], 0x12
1001498e  mov byte ptr [esp + 0x4e], 0xa
10014993  mov byte ptr [esp + 0x4f], 0x10
10014998  mov byte ptr [esp + 0x50], 0x16
1001499d  mov byte ptr [esp + 0x51], 0x2e
100149a2  mov byte ptr [esp + 0x52], 0x40
100149a7  mov byte ptr [esp + 0x53], 0x32
100149ac  mov byte ptr [esp + 0x54], 0x1a
100149b1  mov byte ptr [esp + 0x55], cl
100149b5  mov byte ptr [esp + 0x56], 2
100149ba  mov byte ptr [esp + 0x57], 8
100149bf  mov byte ptr [esp + 0x58], 0x26
100149c4  mov edx, dword ptr [esp + 0x68]
100149c8  mov ebp, dword ptr [esp + 0x6c]
100149cc  cmp edx, 8
100149cf  mov byte ptr [esp + 0x59], 0x3a
100149d4  mov byte ptr [esp + 0x5a], 0x2b
100149d9  mov byte ptr [esp + 0x5b], 0x3c
100149de  mov byte ptr [esp + 0x5c], 0x22
100149e3  mov byte ptr [esp + 0x5d], 0xc
100149e8  mov byte ptr [esp + 0x5e], 6
100149ed  mov byte ptr [esp + 0x5f], 0xe
100149f2  jne 0x10014a03
100149f4  cmp ebp, 8
100149f7  jne 0x10014a03
100149f9  lea eax, [esp + 0x20]
100149fd  mov dword ptr [esp + 0x6c], eax
10014a01  jmp 0x10014a0b
10014a03  lea ecx, [esp + 0x10]
10014a07  mov dword ptr [esp + 0x6c], ecx
10014a0b  mov ebx, dword ptr [esp + 0x64]
10014a0f  test ebp, ebp
10014a11  jle 0x10014a27
10014a13  mov ecx, ebp
10014a15  xor eax, eax
10014a17  mov esi, ecx
10014a19  mov edi, ebx
10014a1b  shr ecx, 2
10014a1e  rep stosd dword ptr es:[edi], eax
10014a20  mov ecx, esi
10014a22  and ecx, 3
10014a25  rep stosb byte ptr es:[edi], al
10014a27  mov eax, ebp
10014a29  mov edi, 1
10014a2e  imul eax, edx
10014a31  cmp eax, edi
10014a33  mov dword ptr [esp + 0x64], eax
10014a37  jl 0x10014a8f
10014a39  test ebp, ebp
10014a3b  jle 0x10014a4f
10014a3d  lea eax, [ebx + edi*8]
10014a40  mov ecx, ebp
10014a42  mov dl, byte ptr [eax - 8]
10014a45  mov byte ptr [eax], dl
10014a47  inc eax
10014a48  dec ecx
10014a49  jne 0x10014a42
10014a4b  mov eax, dword ptr [esp + 0x64]
10014a4f  xor ecx, ecx
10014a51  test eax, eax
10014a53  jle 0x10014a8a
10014a55  mov edx, dword ptr [esp + 0x6c]
10014a59  movsx esi, byte ptr [edx + ecx]
10014a5d  cmp esi, edi
10014a5f  je 0x10014a68
10014a61  inc ecx
10014a62  cmp ecx, eax
10014a64  jl 0x10014a59
10014a66  jmp 0x10014a8a
10014a68  mov eax, ecx
10014a6a  cdq 
10014a6b  idiv ebp
10014a6d  lea eax, [eax + edi*8]
10014a70  lea esi, [eax + ebx]
10014a73  mov eax, ecx
10014a75  cdq 
10014a76  idiv dword ptr [esp + 0x68]
10014a7a  mov al, 1
10014a7c  mov ecx, edx
10014a7e  shl al, cl
10014a80  mov cl, byte ptr [esi]
10014a82  or cl, al
10014a84  mov eax, dword ptr [esp + 0x64]
10014a88  mov byte ptr [esi], cl
10014a8a  inc edi
10014a8b  cmp edi, eax
10014a8d  jle 0x10014a39
10014a8f  pop edi
10014a90  pop esi
10014a91  pop ebp
10014a92  pop ebx
10014a93  add esp, 0x50
10014a96  ret 
