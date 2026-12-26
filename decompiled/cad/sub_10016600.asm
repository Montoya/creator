10016600  sub esp, 0x20
10016603  mov edx, dword ptr [0x1003b9ac]
10016609  push ebx
1001660a  mov ebx, dword ptr [esp + 0x28]
1001660e  push ebp
1001660f  push esi
10016610  push edi
10016611  mov edi, dword ptr [0x1003b998]
10016617  mov dword ptr [esp + 0x14], 0
1001661f  lea ecx, [edi - 1]
10016622  xor eax, eax
10016624  cmp ebx, ecx
10016626  mov dword ptr [esp + 0x20], eax
1001662a  mov dword ptr [esp + 0x2c], ecx
1001662e  mov dword ptr [esp + 0x18], ebx
10016632  jge 0x10016c49
10016638  mov eax, ebx
1001663a  shl eax, 4
1001663d  add eax, ebx
1001663f  shl eax, 2
10016642  mov dword ptr [esp + 0x10], eax
10016646  jmp 0x1001664c
10016648  mov eax, dword ptr [esp + 0x10]
1001664c  add edx, eax
1001664e  test byte ptr [edx + 2], 3
10016652  jne 0x10016c15
10016658  mov eax, dword ptr [esp + 0x18]
1001665c  mov ecx, dword ptr [0x1003b998]
10016662  inc eax
10016663  mov dword ptr [esp + 0x28], ecx
10016667  cmp eax, ecx
10016669  mov dword ptr [esp + 0x24], eax
1001666d  jge 0x10016c15
10016673  mov ecx, dword ptr [esp + 0x10]
10016677  add ecx, 0x44
1001667a  mov dword ptr [esp + 0x1c], ecx
1001667e  mov eax, dword ptr [0x1003b9ac]
10016683  mov ecx, dword ptr [esp + 0x1c]
10016687  add ecx, eax
10016689  mov bx, word ptr [ecx + 2]
1001668d  test bl, 3
10016690  jne 0x10016bcd
10016696  mov eax, dword ptr [esp + 0x14]
1001669a  test eax, eax
1001669c  jne 0x100166ac
1001669e  mov eax, dword ptr [ecx + 0x30]
100166a1  mov esi, dword ptr [edx + 0x30]
100166a4  cmp eax, esi
100166a6  jne 0x10016bcd
100166ac  mov eax, dword ptr [edx + 0x38]
100166af  mov esi, dword ptr [ecx + 0x2c]
100166b2  cmp eax, esi
100166b4  jg 0x10016bcd
100166ba  mov eax, dword ptr [edx + 0x2c]
100166bd  mov esi, dword ptr [ecx + 0x38]
100166c0  cmp eax, esi
100166c2  jl 0x10016bcd
100166c8  mov ebp, dword ptr [edx + 0x40]
100166cb  mov eax, dword ptr [ecx + 0x34]
100166ce  cmp ebp, eax
100166d0  jg 0x10016bcd
100166d6  mov eax, dword ptr [edx + 0x34]
100166d9  mov edi, dword ptr [ecx + 0x40]
100166dc  cmp eax, edi
100166de  jl 0x10016bcd
100166e4  cmp dword ptr [edx + 0x38], esi
100166e7  jg 0x1001675b
100166e9  mov eax, dword ptr [ecx + 0x2c]
100166ec  mov esi, dword ptr [edx + 0x2c]
100166ef  cmp esi, eax
100166f1  jl 0x1001675b
100166f3  cmp ebp, edi
100166f5  jg 0x1001675b
100166f7  mov eax, dword ptr [ecx + 0x34]
100166fa  mov esi, dword ptr [edx + 0x34]
100166fd  cmp esi, eax
100166ff  jl 0x1001675b
10016701  mov eax, dword ptr [esp + 0x14]
10016705  test eax, eax
10016707  je 0x1001671b
10016709  mov eax, dword ptr [edx + 0x30]
1001670c  mov esi, dword ptr [ecx + 0x30]
1001670f  cmp esi, eax
10016711  jle 0x1001671b
10016713  mov dword ptr [ecx + 0x3c], eax
10016716  jmp 0x10016bcd
1001671b  or ebx, 2
1001671e  mov word ptr [ecx + 2], bx
10016722  mov eax, dword ptr [edx + 0x3c]
10016725  cmp eax, dword ptr [edx + 0x30]
10016728  je 0x10016987
1001672e  mov eax, dword ptr [ecx + 0x3c]
10016731  mov esi, dword ptr [ecx + 0x30]
10016734  cmp eax, esi
10016736  jne 0x1001674b
10016738  mov ecx, dword ptr [edx + 0x30]
1001673b  mov dword ptr [esp + 0x20], 1
10016743  mov dword ptr [edx + 0x3c], ecx
10016746  jmp 0x10016bcd
1001674b  mov dword ptr [edx + 0x3c], eax
1001674e  mov dword ptr [esp + 0x20], 1
10016756  jmp 0x10016bcd
1001675b  mov esi, dword ptr [edx + 0x38]
1001675e  mov ebx, dword ptr [ecx + 0x38]
10016761  cmp ebx, esi
10016763  jg 0x1001679b
10016765  mov eax, dword ptr [ecx + 0x2c]
10016768  cmp eax, dword ptr [edx + 0x2c]
1001676b  jl 0x1001679b
1001676d  cmp edi, ebp
1001676f  jg 0x1001679b
10016771  mov eax, dword ptr [ecx + 0x34]
10016774  cmp eax, dword ptr [edx + 0x34]
10016777  jl 0x1001679b
10016779  mov eax, dword ptr [esp + 0x14]
1001677d  test eax, eax
1001677f  je 0x10016bef
10016785  mov eax, dword ptr [ecx + 0x30]
10016788  mov esi, dword ptr [edx + 0x30]
1001678b  cmp esi, eax
1001678d  jle 0x10016bef
10016793  mov dword ptr [edx + 0x3c], eax
10016796  jmp 0x10016bcd
1001679b  mov eax, dword ptr [esp + 0x14]
1001679f  test eax, eax
100167a1  jne 0x10016994
100167a7  cmp ebx, esi
100167a9  jg 0x100168a0
100167af  mov eax, dword ptr [ecx + 0x2c]
100167b2  cmp eax, dword ptr [edx + 0x2c]
100167b5  jl 0x100168a0
100167bb  cmp ebp, edi
100167bd  mov esi, ebp
100167bf  jl 0x100167c3
100167c1  mov esi, edi
100167c3  mov edi, dword ptr [ecx + 0x34]
100167c6  mov eax, dword ptr [edx + 0x34]
100167c9  cmp eax, edi
100167cb  jg 0x100167cf
100167cd  mov eax, edi
100167cf  mov edi, dword ptr [edx + 0xc]
100167d2  mov dword ptr [edi + 0x14], esi
100167d5  mov edi, dword ptr [edx + 0xc]
100167d8  mov dword ptr [edi + 8], esi
100167db  mov dword ptr [edx + 0x40], esi
100167de  mov esi, dword ptr [edx + 0xc]
100167e1  mov dword ptr [esi + 0x2c], eax
100167e4  mov esi, dword ptr [edx + 0xc]
100167e7  mov dword ptr [esi + 0x20], eax
100167ea  mov esi, dword ptr [edx + 0x38]
100167ed  mov dword ptr [edx + 0x34], eax
100167f0  mov eax, dword ptr [ecx + 0x38]
100167f3  cmp eax, esi
100167f5  jge 0x1001683d
100167f7  push ecx
100167f8  mov cx, word ptr [ecx]
100167fb  push 0
100167fd  push 4
100167ff  push ecx
10016800  call 0x100163a0
10016805  add esp, 0x10
10016808  test eax, eax
1001680a  je 0x10016d3c
10016810  mov ecx, dword ptr [0x1003b9ac]
10016816  mov edx, dword ptr [esp + 0x10]
1001681a  mov esi, dword ptr [esp + 0x1c]
1001681e  add edx, ecx
10016820  add ecx, esi
10016822  mov esi, dword ptr [eax + 0xc]
10016825  mov edi, dword ptr [edx + 0x38]
10016828  mov dword ptr [esi + 0x18], edi
1001682b  mov esi, dword ptr [eax + 0xc]
1001682e  mov edi, dword ptr [esi + 0x18]
10016831  mov dword ptr [esi + 0xc], edi
10016834  mov esi, dword ptr [eax + 0xc]
10016837  mov esi, dword ptr [esi + 0xc]
1001683a  mov dword ptr [eax + 0x2c], esi
1001683d  mov eax, dword ptr [ecx + 0x2c]
10016840  mov esi, dword ptr [edx + 0x2c]
10016843  cmp eax, esi
10016845  jle 0x10016983
1001684b  push ecx
1001684c  mov cx, word ptr [ecx]
1001684f  push 0
10016851  push 4
10016853  push ecx
10016854  call 0x100163a0
10016859  add esp, 0x10
1001685c  test eax, eax
1001685e  je 0x10016d3c
10016864  mov ecx, dword ptr [0x1003b9ac]
1001686a  mov edx, dword ptr [esp + 0x10]
1001686e  mov esi, dword ptr [esp + 0x1c]
10016872  add edx, ecx
10016874  add ecx, esi
10016876  mov esi, dword ptr [eax + 0xc]
10016879  mov edi, dword ptr [edx + 0x2c]
1001687c  mov dword ptr [esp + 0x20], 1
10016884  mov dword ptr [esi + 0x24], edi
10016887  mov esi, dword ptr [eax + 0xc]
1001688a  mov edi, dword ptr [esi + 0x24]
1001688d  mov dword ptr [esi], edi
1001688f  mov esi, dword ptr [eax + 0xc]
10016892  mov esi, dword ptr [esi]
10016894  mov dword ptr [eax + 0x38], esi
10016897  or byte ptr [ecx + 2], 2
1001689b  jmp 0x10016bcd
100168a0  cmp edi, ebp
100168a2  jg 0x10016994
100168a8  mov eax, dword ptr [ecx + 0x34]
100168ab  cmp eax, dword ptr [edx + 0x34]
100168ae  jl 0x10016994
100168b4  cmp esi, ebx
100168b6  jl 0x100168ba
100168b8  mov esi, ebx
100168ba  mov edi, dword ptr [ecx + 0x2c]
100168bd  mov eax, dword ptr [edx + 0x2c]
100168c0  cmp eax, edi
100168c2  jg 0x100168c6
100168c4  mov eax, edi
100168c6  mov edi, dword ptr [edx + 0xc]
100168c9  mov dword ptr [edi + 0x24], esi
100168cc  mov edi, dword ptr [edx + 0xc]
100168cf  mov dword ptr [edi], esi
100168d1  mov dword ptr [edx + 0x38], esi
100168d4  mov esi, dword ptr [edx + 0xc]
100168d7  mov dword ptr [esi + 0x18], eax
100168da  mov esi, dword ptr [edx + 0xc]
100168dd  mov dword ptr [esi + 0xc], eax
100168e0  mov esi, dword ptr [edx + 0x40]
100168e3  mov dword ptr [edx + 0x2c], eax
100168e6  mov eax, dword ptr [ecx + 0x40]
100168e9  cmp eax, esi
100168eb  jge 0x10016933
100168ed  push ecx
100168ee  mov cx, word ptr [ecx]
100168f1  push 0
100168f3  push 4
100168f5  push ecx
100168f6  call 0x100163a0
100168fb  add esp, 0x10
100168fe  test eax, eax
10016900  je 0x10016d3c
10016906  mov ecx, dword ptr [0x1003b9ac]
1001690c  mov edx, dword ptr [esp + 0x10]
10016910  mov esi, dword ptr [esp + 0x1c]
10016914  add edx, ecx
10016916  add ecx, esi
10016918  mov esi, dword ptr [eax + 0xc]
1001691b  mov edi, dword ptr [edx + 0x40]
1001691e  mov dword ptr [esi + 0x2c], edi
10016921  mov esi, dword ptr [eax + 0xc]
10016924  mov edi, dword ptr [esi + 0x2c]
10016927  mov dword ptr [esi + 0x20], edi
1001692a  mov esi, dword ptr [eax + 0xc]
1001692d  mov esi, dword ptr [esi + 0x20]
10016930  mov dword ptr [eax + 0x34], esi
10016933  mov eax, dword ptr [ecx + 0x34]
10016936  mov esi, dword ptr [edx + 0x34]
10016939  cmp eax, esi
1001693b  jle 0x10016983
1001693d  push ecx
1001693e  mov cx, word ptr [ecx]
10016941  push 0
10016943  push 4
10016945  push ecx
10016946  call 0x100163a0
1001694b  add esp, 0x10
1001694e  test eax, eax
10016950  je 0x10016d3c
10016956  mov ecx, dword ptr [0x1003b9ac]
1001695c  mov edx, dword ptr [esp + 0x10]
10016960  mov esi, dword ptr [esp + 0x1c]
10016964  add edx, ecx
10016966  add ecx, esi
10016968  mov esi, dword ptr [eax + 0xc]
1001696b  mov edi, dword ptr [edx + 0x34]
1001696e  mov dword ptr [esi + 0x14], edi
10016971  mov esi, dword ptr [eax + 0xc]
10016974  mov edi, dword ptr [esi + 0x14]
10016977  mov dword ptr [esi + 8], edi
1001697a  mov esi, dword ptr [eax + 0xc]
1001697d  mov esi, dword ptr [esi + 8]
10016980  mov dword ptr [eax + 0x40], esi
10016983  or byte ptr [ecx + 2], 2
10016987  mov dword ptr [esp + 0x20], 1
1001698f  jmp 0x10016bcd
10016994  cmp esi, dword ptr [ecx + 0x2c]
10016997  jge 0x10016bcd
1001699d  cmp dword ptr [edx + 0x2c], ebx
100169a0  jle 0x10016bcd
100169a6  cmp ebp, dword ptr [ecx + 0x34]
100169a9  jge 0x10016bcd
100169af  cmp dword ptr [edx + 0x34], edi
100169b2  jle 0x10016bcd
100169b8  mov ebx, dword ptr [esp + 0x14]
100169bc  mov eax, dword ptr [esp + 0x18]
100169c0  mov ebp, dword ptr [esp + 0x24]
100169c4  mov esi, edx
100169c6  test ebx, ebx
100169c8  mov edi, eax
100169ca  je 0x100169dc
100169cc  mov ebx, dword ptr [edx + 0x30]
100169cf  cmp ebx, dword ptr [ecx + 0x30]
100169d2  jg 0x100169dc
100169d4  mov esi, ecx
100169d6  mov edi, ebp
100169d8  mov ecx, edx
100169da  mov ebp, eax
100169dc  mov eax, dword ptr [esp + 0x14]
100169e0  test eax, eax
100169e2  je 0x100169f7
100169e4  mov eax, dword ptr [esi + 0x3c]
100169e7  mov ebx, dword ptr [esi + 0x30]
100169ea  cmp ebx, eax
100169ec  je 0x100169f7
100169ee  cmp eax, dword ptr [ecx + 0x30]
100169f1  jge 0x10016bcd
100169f7  mov eax, dword ptr [ecx + 0x38]
100169fa  mov edx, dword ptr [esi + 0x38]
100169fd  cmp eax, edx
100169ff  jge 0x10016a65
10016a01  push ecx
10016a02  mov cx, word ptr [ecx]
10016a05  push 0
10016a07  push 4
10016a09  push ecx
10016a0a  call 0x100163a0
10016a0f  add esp, 0x10
10016a12  test eax, eax
10016a14  je 0x10016d3c
10016a1a  mov ecx, dword ptr [0x1003b9ac]
10016a20  mov edx, edi
10016a22  shl edx, 4
10016a25  add edx, edi
10016a27  lea esi, [ecx + edx*4]
10016a2a  mov edx, ebp
10016a2c  shl edx, 4
10016a2f  mov ebx, dword ptr [esi + 0x38]
10016a32  add edx, ebp
10016a34  lea ecx, [ecx + edx*4]
10016a37  mov edx, dword ptr [ecx + 0xc]
10016a3a  mov dword ptr [edx + 0x24], ebx
10016a3d  mov edx, dword ptr [ecx + 0xc]
10016a40  mov ebx, dword ptr [edx + 0x24]
10016a43  mov dword ptr [edx], ebx
10016a45  mov edx, dword ptr [ecx + 0xc]
10016a48  mov edx, dword ptr [edx]
10016a4a  mov dword ptr [ecx + 0x38], edx
10016a4d  mov ebx, dword ptr [eax + 0xc]
10016a50  mov dword ptr [ebx + 0x18], edx
10016a53  mov edx, dword ptr [eax + 0xc]
10016a56  mov ebx, dword ptr [edx + 0x18]
10016a59  mov dword ptr [edx + 0xc], ebx
10016a5c  mov edx, dword ptr [eax + 0xc]
10016a5f  mov edx, dword ptr [edx + 0xc]
10016a62  mov dword ptr [eax + 0x2c], edx
10016a65  mov eax, dword ptr [ecx + 0x2c]
10016a68  mov edx, dword ptr [esi + 0x2c]
10016a6b  cmp eax, edx
10016a6d  jle 0x10016ad3
10016a6f  push ecx
10016a70  mov cx, word ptr [ecx]
10016a73  push 0
10016a75  push 4
10016a77  push ecx
10016a78  call 0x100163a0
10016a7d  add esp, 0x10
10016a80  test eax, eax
10016a82  je 0x10016d3c
10016a88  mov ecx, dword ptr [0x1003b9ac]
10016a8e  mov edx, edi
10016a90  shl edx, 4
10016a93  add edx, edi
10016a95  lea esi, [ecx + edx*4]
10016a98  mov edx, ebp
10016a9a  shl edx, 4
10016a9d  mov ebx, dword ptr [esi + 0x2c]
10016aa0  add edx, ebp
10016aa2  lea ecx, [ecx + edx*4]
10016aa5  mov edx, dword ptr [ecx + 0xc]
10016aa8  mov dword ptr [edx + 0x18], ebx
10016aab  mov edx, dword ptr [ecx + 0xc]
10016aae  mov ebx, dword ptr [edx + 0x18]
10016ab1  mov dword ptr [edx + 0xc], ebx
10016ab4  mov edx, dword ptr [ecx + 0xc]
10016ab7  mov edx, dword ptr [edx + 0xc]
10016aba  mov dword ptr [ecx + 0x2c], edx
10016abd  mov ebx, dword ptr [eax + 0xc]
10016ac0  mov dword ptr [ebx + 0x24], edx
10016ac3  mov edx, dword ptr [eax + 0xc]
10016ac6  mov ebx, dword ptr [edx + 0x24]
10016ac9  mov dword ptr [edx], ebx
10016acb  mov edx, dword ptr [eax + 0xc]
10016ace  mov edx, dword ptr [edx]
10016ad0  mov dword ptr [eax + 0x38], edx
10016ad3  mov eax, dword ptr [ecx + 0x40]
10016ad6  mov edx, dword ptr [esi + 0x40]
10016ad9  cmp eax, edx
10016adb  jge 0x10016b43
10016add  push ecx
10016ade  mov cx, word ptr [ecx]
10016ae1  push 0
10016ae3  push 4
10016ae5  push ecx
10016ae6  call 0x100163a0
10016aeb  add esp, 0x10
10016aee  test eax, eax
10016af0  je 0x10016d3c
10016af6  mov ecx, dword ptr [0x1003b9ac]
10016afc  mov edx, edi
10016afe  shl edx, 4
10016b01  add edx, edi
10016b03  lea esi, [ecx + edx*4]
10016b06  mov edx, ebp
10016b08  shl edx, 4
10016b0b  mov ebx, dword ptr [esi + 0x40]
10016b0e  add edx, ebp
10016b10  lea ecx, [ecx + edx*4]
10016b13  mov edx, dword ptr [ecx + 0xc]
10016b16  mov dword ptr [edx + 0x14], ebx
10016b19  mov edx, dword ptr [ecx + 0xc]
10016b1c  mov ebx, dword ptr [edx + 0x14]
10016b1f  mov dword ptr [edx + 8], ebx
10016b22  mov edx, dword ptr [ecx + 0xc]
10016b25  mov edx, dword ptr [edx + 8]
10016b28  mov dword ptr [ecx + 0x40], edx
10016b2b  mov ebx, dword ptr [eax + 0xc]
10016b2e  mov dword ptr [ebx + 0x2c], edx
10016b31  mov edx, dword ptr [eax + 0xc]
10016b34  mov ebx, dword ptr [edx + 0x2c]
10016b37  mov dword ptr [edx + 0x20], ebx
10016b3a  mov edx, dword ptr [eax + 0xc]
10016b3d  mov edx, dword ptr [edx + 0x20]
10016b40  mov dword ptr [eax + 0x34], edx
10016b43  mov eax, dword ptr [ecx + 0x34]
10016b46  mov edx, dword ptr [esi + 0x34]
10016b49  cmp eax, edx
10016b4b  jle 0x10016bb1
10016b4d  push ecx
10016b4e  mov cx, word ptr [ecx]
10016b51  push 0
10016b53  push 4
10016b55  push ecx
10016b56  call 0x100163a0
10016b5b  add esp, 0x10
10016b5e  test eax, eax
10016b60  je 0x10016d3c
10016b66  mov edx, dword ptr [0x1003b9ac]
10016b6c  mov ecx, ebp
10016b6e  shl ecx, 4
10016b71  add ecx, ebp
10016b73  mov esi, edi
10016b75  shl esi, 4
10016b78  lea ecx, [edx + ecx*4]
10016b7b  add esi, edi
10016b7d  mov edi, dword ptr [ecx + 0xc]
10016b80  mov edx, dword ptr [edx + esi*4 + 0x34]
10016b84  mov dword ptr [edi + 0x2c], edx
10016b87  mov edx, dword ptr [ecx + 0xc]
10016b8a  mov esi, dword ptr [edx + 0x2c]
10016b8d  mov dword ptr [edx + 0x20], esi
10016b90  mov edx, dword ptr [ecx + 0xc]
10016b93  mov edx, dword ptr [edx + 0x20]
10016b96  mov dword ptr [ecx + 0x34], edx
10016b99  mov esi, dword ptr [eax + 0xc]
10016b9c  mov dword ptr [esi + 0x14], edx
10016b9f  mov edx, dword ptr [eax + 0xc]
10016ba2  mov esi, dword ptr [edx + 0x14]
10016ba5  mov dword ptr [edx + 8], esi
10016ba8  mov edx, dword ptr [eax + 0xc]
10016bab  mov edx, dword ptr [edx + 8]
10016bae  mov dword ptr [eax + 0x40], edx
10016bb1  or byte ptr [ecx + 2], 2
10016bb5  mov eax, dword ptr [esp + 0x10]
10016bb9  mov edx, dword ptr [0x1003b9ac]
10016bbf  mov dword ptr [esp + 0x20], 1
10016bc7  add edx, eax
10016bc9  cmp ecx, edx
10016bcb  je 0x10016c15
10016bcd  mov eax, dword ptr [esp + 0x24]
10016bd1  mov esi, dword ptr [esp + 0x1c]
10016bd5  mov ecx, dword ptr [esp + 0x28]
10016bd9  inc eax
10016bda  add esi, 0x44
10016bdd  cmp eax, ecx
10016bdf  mov dword ptr [esp + 0x24], eax
10016be3  mov dword ptr [esp + 0x1c], esi
10016be7  jl 0x1001667e
10016bed  jmp 0x10016c15
10016bef  or byte ptr [edx + 2], 2
10016bf3  mov eax, dword ptr [ecx + 0x30]
10016bf6  cmp dword ptr [ecx + 0x3c], eax
10016bf9  je 0x10016c0d
10016bfb  mov esi, dword ptr [edx + 0x3c]
10016bfe  mov edi, dword ptr [edx + 0x30]
10016c01  cmp esi, edi
10016c03  jne 0x10016c0a
10016c05  mov dword ptr [ecx + 0x3c], eax
10016c08  jmp 0x10016c0d
10016c0a  mov dword ptr [ecx + 0x3c], esi
10016c0d  mov dword ptr [esp + 0x20], 1
10016c15  mov eax, dword ptr [esp + 0x18]
10016c19  mov edx, dword ptr [esp + 0x10]
10016c1d  mov ecx, dword ptr [esp + 0x2c]
10016c21  inc eax
10016c22  add edx, 0x44
10016c25  cmp eax, ecx
10016c27  mov dword ptr [esp + 0x10], edx
10016c2b  mov edx, dword ptr [0x1003b9ac]
10016c31  mov dword ptr [esp + 0x18], eax
10016c35  jl 0x10016648
10016c3b  mov ebx, dword ptr [esp + 0x34]
10016c3f  mov edi, dword ptr [0x1003b998]
10016c45  mov eax, dword ptr [esp + 0x20]
10016c49  test eax, eax
10016c4b  jne 0x1001661f
10016c51  mov ecx, dword ptr [esp + 0x14]
10016c55  test ecx, ecx
10016c57  jne 0x10016c6c
10016c59  mov ecx, dword ptr [0x1001bc8c]
10016c5f  mov eax, 1
10016c64  cmp ecx, eax
10016c66  je 0x10016c74
10016c68  mov dword ptr [esp + 0x14], eax
10016c6c  test eax, eax
10016c6e  jne 0x1001661f
10016c74  cmp ebx, edi
10016c76  mov dword ptr [esp + 0x18], ebx
10016c7a  jge 0x10016d3c
10016c80  mov ebp, ebx
10016c82  shl ebp, 4
10016c85  add ebp, ebx
10016c87  shl ebp, 2
10016c8a  mov dword ptr [esp + 0x34], ebp
10016c8e  mov ecx, ebp
10016c90  test byte ptr [edx + ecx + 2], 3
10016c95  jne 0x10016d28
10016c9b  mov esi, dword ptr [edx + ecx + 0x3c]
10016c9f  lea eax, [edx + ecx + 0x30]
10016ca3  mov dword ptr [esp + 0x28], eax
10016ca7  mov dword ptr [esp + 0x24], esi
10016cab  cmp esi, dword ptr [eax]
10016cad  je 0x10016d28
10016caf  mov eax, 1
10016cb4  cmp ebx, edi
10016cb6  mov dword ptr [esp + 0x2c], eax
10016cba  mov esi, ebx
10016cbc  jge 0x10016d0e
10016cbe  lea eax, [edx + ebp + 0x2c]
10016cc2  cmp dword ptr [esp + 0x18], esi
10016cc6  je 0x10016cfa
10016cc8  test byte ptr [eax - 0x2a], 3
10016ccc  jne 0x10016cfa
10016cce  mov ebp, dword ptr [edx + ecx + 0x38]
10016cd2  cmp ebp, dword ptr [eax]
10016cd4  jge 0x10016cfa
10016cd6  mov ebp, dword ptr [edx + ecx + 0x2c]
10016cda  cmp ebp, dword ptr [eax + 0xc]
10016cdd  jle 0x10016cfa
10016cdf  mov ebp, dword ptr [edx + ecx + 0x40]
10016ce3  cmp ebp, dword ptr [eax + 8]
10016ce6  jge 0x10016cfa
10016ce8  mov ebp, dword ptr [edx + ecx + 0x34]
10016cec  cmp ebp, dword ptr [eax + 0x14]
10016cef  jle 0x10016cfa
10016cf1  mov ebp, dword ptr [esp + 0x24]
10016cf5  cmp ebp, dword ptr [eax + 4]
10016cf8  jge 0x10016d08
10016cfa  inc esi
10016cfb  add eax, 0x44
10016cfe  cmp esi, edi
10016d00  jl 0x10016cc2
10016d02  mov eax, dword ptr [esp + 0x2c]
10016d06  jmp 0x10016d0a
10016d08  xor eax, eax
10016d0a  mov ebp, dword ptr [esp + 0x34]
10016d0e  test eax, eax
10016d10  je 0x10016d28
10016d12  mov edx, dword ptr [esp + 0x28]
10016d16  mov eax, dword ptr [esp + 0x24]
10016d1a  mov dword ptr [edx], eax
10016d1c  mov edi, dword ptr [0x1003b998]
10016d22  mov edx, dword ptr [0x1003b9ac]
10016d28  mov eax, dword ptr [esp + 0x18]
10016d2c  add ecx, 0x44
10016d2f  inc eax
10016d30  cmp eax, edi
10016d32  mov dword ptr [esp + 0x18], eax
10016d36  jl 0x10016c90
10016d3c  pop edi
10016d3d  pop esi
10016d3e  pop ebp
10016d3f  pop ebx
10016d40  add esp, 0x20
10016d43  ret 
