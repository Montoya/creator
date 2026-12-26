10015440  sub esp, 0xc8c
10015446  mov eax, dword ptr [esp + 0xc90]
1001544d  push ebx
1001544e  push ebp
1001544f  push esi
10015450  mov cx, word ptr [eax + 4]
10015454  xor ebx, ebx
10015456  push edi
10015457  xor ebp, ebp
10015459  push ebx
1001545a  push ecx
1001545b  mov dword ptr [esp + 0x30], ebp
1001545f  mov dword ptr [esp + 0x18], ebx
10015463  call 0x10001370
10015468  add esp, 8
1001546b  mov dword ptr [esp + 0x40], eax
1001546f  test eax, eax
10015471  je 0x10015956
10015477  mov edx, dword ptr [0x1003d1f0]
1001547d  xor edi, edi
1001547f  mov di, word ptr [eax + 0x36]
10015483  or esi, 0xffffffff
10015486  mov eax, dword ptr [edx + 0x1cc]
1001548c  mov edx, dword ptr [esp + 0x20]
10015490  mov eax, dword ptr [eax]
10015492  add eax, 0x100
10015497  mov cx, word ptr [eax]
1001549a  cmp cx, 0xffff
1001549f  je 0x100154f3
100154a1  cmp cx, 0xffff
100154a6  je 0x100154d8
100154a8  cmp esi, edi
100154aa  jne 0x100154c6
100154ac  cmp cx, 1
100154b0  jne 0x100154b7
100154b2  lea ebp, [eax + 6]
100154b5  jmp 0x100154c6
100154b7  cmp cx, 2
100154bb  jne 0x100154c6
100154bd  xor edx, edx
100154bf  lea ebx, [eax + 6]
100154c2  mov dx, word ptr [eax + 4]
100154c6  xor ecx, ecx
100154c8  mov cx, word ptr [eax + 2]
100154cc  add eax, ecx
100154ce  mov cx, word ptr [eax]
100154d1  cmp cx, 0xffff
100154d6  jne 0x100154a8
100154d8  cmp esi, edi
100154da  je 0x100154eb
100154dc  mov cx, word ptr [eax + 2]
100154e0  add eax, 2
100154e3  inc esi
100154e4  cmp cx, 0xffff
100154e9  jne 0x100154a8
100154eb  mov dword ptr [esp + 0x10], ebx
100154ef  mov dword ptr [esp + 0x28], ebp
100154f3  test ebx, ebx
100154f5  je 0x10015956
100154fb  test ebp, ebp
100154fd  je 0x10015956
10015503  test edx, edx
10015505  mov dword ptr [esp + 0x30], 0
1001550d  jle 0x1001592c
10015513  mov eax, dword ptr [esp + 0xca4]
1001551a  mov dword ptr [esp + 0x20], edx
1001551e  add eax, 6
10015521  mov dword ptr [esp + 0x50], eax
10015525  mov ecx, dword ptr [esp + 0x50]
10015529  mov eax, dword ptr [esp + 0xca4]
10015530  mov dword ptr [esp + 0x14], ecx
10015534  xor ecx, ecx
10015536  mov cx, word ptr [eax + 4]
1001553a  xor edx, edx
1001553c  test ecx, ecx
1001553e  jle 0x1001590d
10015544  mov edi, dword ptr [esp + 0x10]
10015548  mov esi, dword ptr [esp + 0x14]
1001554c  mov bx, word ptr [edi + 2]
10015550  cmp word ptr [esi], bx
10015553  jne 0x1001555b
10015555  test byte ptr [esi + 2], 0x10
10015559  je 0x10015579
1001555b  mov ax, word ptr [esi + 4]
1001555f  and eax, 0x7fff
10015564  inc edx
10015565  cmp edx, ecx
10015567  lea eax, [eax + eax*4]
1001556a  lea esi, [esi + eax*4 + 6]
1001556e  jl 0x10015550
10015570  mov dword ptr [esp + 0x14], esi
10015574  jmp 0x1001590d
10015579  xor ebx, ebx
1001557b  mov dword ptr [esp + 0x14], esi
1001557f  mov bl, byte ptr [edi]
10015581  lea ecx, [edi + 4]
10015584  test ebx, ebx
10015586  mov dword ptr [esp + 0x1c], ebx
1001558a  jle 0x1001560a
1001558c  lea esi, [esp + 0x58]
10015590  jmp 0x10015596
10015592  mov ecx, dword ptr [esp + 0x24]
10015596  mov ax, word ptr [ecx]
10015599  add ecx, 2
1001559c  test ah, 0x80
1001559f  mov dword ptr [esp + 0x24], ecx
100155a3  je 0x100155b5
100155a5  mov ecx, dword ptr [esp + 0x28]
100155a9  and eax, 0x7fff
100155ae  mov ax, word ptr [ecx + eax*4 + 2]
100155b3  jmp 0x100155c0
100155b5  movsx edx, ax
100155b8  mov eax, dword ptr [esp + 0x28]
100155bc  mov ax, word ptr [eax + edx*4]
100155c0  mov ecx, dword ptr [esp + 0x40]
100155c4  lea edi, [esi + 4]
100155c7  lea ebp, [esi - 4]
100155ca  push edi
100155cb  mov dx, word ptr [ecx + 6]
100155cf  push esi
100155d0  push ebp
100155d1  push eax
100155d2  push edx
100155d3  call 0x100012d0
100155d8  add esp, 0x14
100155db  lea eax, [esp + 0x1a]
100155df  lea ecx, [esp + 0x1a]
100155e3  lea edx, [esp + 0x1a]
100155e7  push eax
100155e8  mov eax, dword ptr [esp + 0x44]
100155ec  push ecx
100155ed  push edx
100155ee  mov cx, word ptr [eax + 6]
100155f2  push 0
100155f4  push ecx
100155f5  push edi
100155f6  push esi
100155f7  push ebp
100155f8  call 0x10001260
100155fd  add esp, 0x20
10015600  add esi, 0xc
10015603  dec ebx
10015604  jne 0x10015592
10015606  mov ebx, dword ptr [esp + 0x1c]
1001560a  lea edx, [esp + 0x34]
1001560e  lea eax, [esp + 0x44]
10015612  push edx
10015613  lea ecx, [esp + 0x58]
10015617  push eax
10015618  push ecx
10015619  push ebx
1001561a  call 0x10015970
1001561f  mov eax, dword ptr [0x1003b998]
10015624  add esp, 0x10
10015627  test eax, eax
10015629  mov dword ptr [esp + 0x24], 0
10015631  jle 0x1001590d
10015637  mov dword ptr [esp + 0x2c], 0
1001563f  mov edx, dword ptr [0x1003b9ac]
10015645  mov eax, dword ptr [esp + 0x2c]
10015649  lea ebp, [edx + eax]
1001564c  mov al, byte ptr [edx + eax + 2]
10015650  test al, 2
10015652  jne 0x100158b6
10015658  mov ecx, dword ptr [esp + 0x34]
1001565c  mov eax, dword ptr [ebp + 0x14]
1001565f  cmp ecx, eax
10015661  jg 0x100158b6
10015667  mov ecx, dword ptr [ebp + 0x20]
1001566a  mov eax, dword ptr [esp + 0x44]
1001566e  cmp eax, ecx
10015670  jl 0x100158b6
10015676  mov edx, dword ptr [esp + 0x38]
1001567a  mov esi, dword ptr [ebp + 0x18]
1001567d  cmp edx, esi
1001567f  jge 0x100158b6
10015685  mov edx, dword ptr [esp + 0x48]
10015689  mov esi, dword ptr [ebp + 0x24]
1001568c  cmp edx, esi
1001568e  jle 0x100158b6
10015694  mov edi, dword ptr [ebp + 0x1c]
10015697  mov edx, dword ptr [esp + 0x3c]
1001569b  cmp edx, edi
1001569d  mov dword ptr [esp + 0x1c], edi
100156a1  jg 0x100158b6
100156a7  mov edx, dword ptr [ebp + 0x28]
100156aa  mov esi, dword ptr [esp + 0x4c]
100156ae  cmp esi, edx
100156b0  jl 0x100158b6
100156b6  mov esi, dword ptr [esp + 0x10]
100156ba  xor ebx, ebx
100156bc  mov bl, byte ptr [esi]
100156be  mov esi, ebx
100156c0  cmp esi, 2
100156c3  jle 0x100157ba
100156c9  mov ebx, dword ptr [esp + 0x34]
100156cd  cmp ebx, eax
100156cf  je 0x100156e4
100156d1  cmp ebx, dword ptr [ebp + 0x14]
100156d4  je 0x100158b6
100156da  cmp dword ptr [esp + 0x44], ecx
100156de  je 0x100158b6
100156e4  mov eax, dword ptr [esp + 0x3c]
100156e8  mov ebx, dword ptr [esp + 0x4c]
100156ec  cmp eax, ebx
100156ee  je 0x10015700
100156f0  cmp eax, edi
100156f2  je 0x100158b6
100156f8  cmp ebx, edx
100156fa  je 0x100158b6
10015700  mov eax, dword ptr [esp + 0x34]
10015704  mov ebx, dword ptr [esp + 0x44]
10015708  cmp eax, ebx
1001570a  jne 0x10015760
1001570c  cmp eax, dword ptr [ebp + 0x14]
1001570f  je 0x10015715
10015711  cmp eax, ecx
10015713  jne 0x10015760
10015715  mov eax, dword ptr [esp + 0x74]
10015719  mov ebx, dword ptr [esp + 0x68]
1001571d  mov edi, dword ptr [esp + 0x64]
10015721  sub eax, ebx
10015723  mov ebx, dword ptr [esp + 0x58]
10015727  sub ebx, edi
10015729  imul eax, ebx
1001572c  mov ebx, dword ptr [esp + 0x70]
10015730  sub ebx, edi
10015732  mov edi, dword ptr [esp + 0x5c]
10015736  sub edi, dword ptr [esp + 0x68]
1001573a  imul ebx, edi
1001573d  mov edi, dword ptr [esp + 0x34]
10015741  sub eax, ebx
10015743  cmp edi, ecx
10015745  jne 0x1001574f
10015747  test eax, eax
10015749  jge 0x100158b6
1001574f  cmp edi, dword ptr [ebp + 0x14]
10015752  jne 0x1001575c
10015754  test eax, eax
10015756  jle 0x100158b6
1001575c  mov edi, dword ptr [esp + 0x1c]
10015760  mov eax, dword ptr [esp + 0x3c]
10015764  mov ecx, dword ptr [esp + 0x4c]
10015768  cmp eax, ecx
1001576a  jne 0x100157ba
1001576c  cmp eax, edi
1001576e  je 0x10015774
10015770  cmp eax, edx
10015772  jne 0x100157ba
10015774  mov eax, dword ptr [esp + 0x70]
10015778  mov edi, dword ptr [esp + 0x64]
1001577c  mov ebx, dword ptr [esp + 0x54]
10015780  mov ecx, dword ptr [esp + 0x60]
10015784  sub eax, edi
10015786  sub ebx, ecx
10015788  imul eax, ebx
1001578b  mov ebx, dword ptr [esp + 0x6c]
1001578f  sub ebx, ecx
10015791  mov ecx, dword ptr [esp + 0x58]
10015795  sub ecx, edi
10015797  imul ebx, ecx
1001579a  mov ecx, dword ptr [esp + 0x3c]
1001579e  sub eax, ebx
100157a0  cmp ecx, edx
100157a2  jne 0x100157ac
100157a4  test eax, eax
100157a6  jge 0x100158b6
100157ac  cmp ecx, dword ptr [esp + 0x1c]
100157b0  jne 0x100157ba
100157b2  test eax, eax
100157b4  jle 0x100158b6
100157ba  test esi, esi
100157bc  jle 0x100157eb
100157be  xor eax, eax
100157c0  mov ecx, esi
100157c2  fild dword ptr [esp + eax + 0x54]
100157c6  fild dword ptr [esp + eax + 0x58]
100157ca  fild dword ptr [esp + eax + 0x5c]
100157ce  fxch st(2)
100157d0  fstp dword ptr [esp + eax + 0x654]
100157d7  fstp dword ptr [esp + eax + 0x658]
100157de  fstp dword ptr [esp + eax + 0x65c]
100157e5  add eax, 0xc
100157e8  dec ecx
100157e9  jne 0x100157c2
100157eb  mov dword ptr [0x1003b994], 0
100157f5  mov eax, dword ptr [ebp + 4]
100157f8  xor edi, edi
100157fa  test eax, eax
100157fc  jle 0x10015823
100157fe  push edi
100157ff  lea edx, [esp + 0x658]
10015806  push ebp
10015807  push edx
10015808  push esi
10015809  call 0x10015a10
1001580e  mov esi, eax
10015810  add esp, 0x10
10015813  test esi, esi
10015815  je 0x100158b6
1001581b  mov eax, dword ptr [ebp + 4]
1001581e  inc edi
1001581f  cmp edi, eax
10015821  jl 0x100157fe
10015823  test esi, esi
10015825  je 0x100158b6
1001582b  mov eax, dword ptr [0x1003b994]
10015830  test eax, eax
10015832  jne 0x10015841
10015834  test byte ptr [0x1003ba4c], 1
1001583b  je 0x100158da
10015841  test esi, esi
10015843  jle 0x100158b6
10015845  lea edi, [esp + 0x654]
1001584c  mov ebp, esi
1001584e  mov eax, dword ptr [0x1003bd30]
10015853  push eax
10015854  push edi
10015855  call 0x1000e4a0
1001585a  add esp, 8
1001585d  add edi, 0xc
10015860  dec ebp
10015861  jne 0x1001584e
10015863  xor edi, edi
10015865  lea ecx, [esp + 0x654]
1001586c  push edi
1001586d  push ecx
1001586e  push esi
1001586f  call 0x1000edf0
10015874  add esp, 0xc
10015877  inc edi
10015878  cmp edi, 6
1001587b  mov esi, eax
1001587d  jl 0x10015865
1001587f  test esi, esi
10015881  jle 0x100158b6
10015883  mov edx, dword ptr [esp + 0xca8]
1001588a  mov eax, dword ptr [esp + 0x30]
1001588e  mov ecx, dword ptr [esp + 0x14]
10015892  push edx
10015893  mov edx, dword ptr [esp + 0xca4]
1001589a  push eax
1001589b  push ecx
1001589c  lea eax, [esp + 0x660]
100158a3  push edx
100158a4  push eax
100158a5  push esi
100158a6  call 0x10015cc0
100158ab  add esp, 0x18
100158ae  mov dword ptr [esp + 0x30], 1
100158b6  mov eax, dword ptr [esp + 0x24]
100158ba  mov edx, dword ptr [esp + 0x2c]
100158be  mov ecx, dword ptr [0x1003b998]
100158c4  inc eax
100158c5  add edx, 0x44
100158c8  cmp eax, ecx
100158ca  mov dword ptr [esp + 0x24], eax
100158ce  mov dword ptr [esp + 0x2c], edx
100158d2  jl 0x1001563f
100158d8  jmp 0x1001590d
100158da  mov esi, dword ptr [esp + 0x14]
100158de  xor edx, edx
100158e0  cmp word ptr [esi + 4], dx
100158e4  jbe 0x1001590d
100158e6  lea ecx, [esi + 0x16]
100158e9  mov eax, dword ptr [ecx]
100158eb  add ecx, 0x14
100158ee  mov edi, eax
100158f0  sar eax, 1
100158f2  and edi, 0xff000000
100158f8  and eax, 0x7f7f7f
100158fd  add edi, eax
100158ff  xor eax, eax
10015901  mov dword ptr [ecx - 0x14], edi
10015904  mov ax, word ptr [esi + 4]
10015908  inc edx
10015909  cmp edx, eax
1001590b  jl 0x100158e9
1001590d  mov eax, dword ptr [esp + 0x10]
10015911  xor ecx, ecx
10015913  mov cl, byte ptr [eax]
10015915  lea edx, [eax + ecx*2 + 4]
10015919  mov eax, dword ptr [esp + 0x20]
1001591d  dec eax
1001591e  mov dword ptr [esp + 0x10], edx
10015922  mov dword ptr [esp + 0x20], eax
10015926  jne 0x10015525
1001592c  cmp dword ptr [esp + 0x30], 1
10015931  jne 0x10015956
10015933  mov eax, dword ptr [esp + 0xca8]
1001593a  mov ecx, dword ptr [esp + 0x14]
1001593e  mov edx, dword ptr [esp + 0xca0]
10015945  push eax
10015946  push 2
10015948  push ecx
10015949  push edx
1001594a  push 0
1001594c  push 0
1001594e  call 0x10015cc0
10015953  add esp, 0x18
10015956  pop edi
10015957  pop esi
10015958  pop ebp
10015959  pop ebx
1001595a  add esp, 0xc8c
10015960  ret 
