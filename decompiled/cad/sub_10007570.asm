10007570  sub esp, 0xc
10007573  push ebx
10007574  mov ebx, dword ptr [esp + 0x18]
10007578  push ebp
10007579  mov ebp, dword ptr [esp + 0x18]
1000757d  mov ecx, dword ptr [esp + 0x20]
10007581  push esi
10007582  mov eax, dword ptr [ebp + 4]
10007585  push edi
10007586  mov edi, dword ptr [ebp + 0x10]
10007589  mov dword ptr [esp + 0x18], eax
1000758d  mov eax, dword ptr [ebp + 0xc]
10007590  sub ecx, edi
10007592  sub ebx, eax
10007594  mov eax, dword ptr [ebp + 8]
10007597  and eax, 0xff
1000759c  mov dword ptr [esp + 0x10], 0
100075a4  cmp eax, 9
100075a7  mov dword ptr [esp + 0x14], ebx
100075ab  mov dword ptr [esp + 0x20], ecx
100075af  je 0x100075e2
100075b1  test eax, eax
100075b3  je 0x100075e2
100075b5  cmp eax, 1
100075b8  je 0x100075e2
100075ba  cmp eax, 2
100075bd  je 0x100075e2
100075bf  cmp eax, 3
100075c2  je 0x100075e2
100075c4  cmp eax, 4
100075c7  je 0x100075e2
100075c9  cmp eax, 6
100075cc  je 0x100075e2
100075ce  xor ecx, ebx
100075d0  test cl, 1
100075d3  je 0x100075e2
100075d5  mov eax, 0xff
100075da  pop edi
100075db  pop esi
100075dc  pop ebp
100075dd  pop ebx
100075de  add esp, 0xc
100075e1  ret 
100075e2  mov ecx, dword ptr [ebp + 0xc]
100075e5  mov edx, dword ptr [ebp + 0x14]
100075e8  mov esi, dword ptr [ebp + 0x10]
100075eb  mov eax, dword ptr [ebp + 0x18]
100075ee  lea edi, [edx + ecx - 1]
100075f2  lea edx, [esi + eax - 1]
100075f6  mov eax, dword ptr [esp + 0x24]
100075fa  cmp eax, ecx
100075fc  jl 0x1000767b
100075fe  cmp eax, edi
10007600  jg 0x1000767b
10007602  mov eax, dword ptr [esp + 0x28]
10007606  cmp eax, esi
10007608  jl 0x1000767b
1000760a  cmp eax, edx
1000760c  jg 0x1000767b
1000760e  mov eax, dword ptr [ebp + 8]
10007611  and eax, 0xff
10007616  cmp eax, 0xb
10007619  ja 0x10007885
1000761f  jmp dword ptr [eax*4 + 0x1000788c] ; 0=1000765a, 1=1000765a, 2=1000765a, 3=1000765a, 4=1000765a, 5=10007626, 6=1000765a, 7=100077c0, 8=100077e2, 9=10007831, 10=10007847, 11=1000785e
10007626  test bl, 1
10007629  je 0x10007632
1000762b  test byte ptr [esp + 0x20], 1
10007630  jne 0x10007656
10007632  mov ebx, dword ptr [esp + 0x24]
10007636  mov eax, 4
1000763b  cmp ebx, ecx
1000763d  je 0x10007643
1000763f  cmp ebx, edi
10007641  jne 0x10007648
10007643  mov eax, 2
10007648  mov ecx, dword ptr [esp + 0x28]
1000764c  cmp ecx, esi
1000764e  je 0x10007654
10007650  cmp ecx, edx
10007652  jne 0x10007656
10007654  sar eax, 1
10007656  mov ebx, dword ptr [esp + 0x14]
1000765a  mov ecx, dword ptr [ebp + 8]
1000765d  test ch, 4
10007660  je 0x10007668
10007662  mov dword ptr [esp + 0x10], eax
10007666  jmp 0x1000767b
10007668  test ch, 1
1000766b  mov ecx, dword ptr [esp + 0x10]
1000766f  je 0x10007675
10007671  add ecx, eax
10007673  jmp 0x10007677
10007675  sub ecx, eax
10007677  mov dword ptr [esp + 0x10], ecx
1000767b  mov eax, dword ptr [ebp + 8]
1000767e  add ebp, 0x20
10007681  test ah, 0x10
10007684  je 0x100075e2
1000768a  test byte ptr [esp + 0x2c], 1
1000768f  jne 0x100077b4
10007695  mov eax, dword ptr [0x1003d1e8]
1000769a  mov dword ptr [esp + 0x2c], eax
1000769e  test byte ptr [eax + 0x84], 1
100076a5  je 0x100076d5
100076a7  mov edx, dword ptr [eax + 0x40]
100076aa  mov esi, dword ptr [esp + 0x24]
100076ae  mov eax, dword ptr [eax + 0x48]
100076b1  mov ecx, dword ptr [0x1001bc58]
100076b7  add esi, edx
100076b9  mov edx, dword ptr [esp + 0x28]
100076bd  add edx, eax
100076bf  mov eax, dword ptr [ecx]
100076c1  test eax, eax
100076c3  mov dword ptr [esp + 0x24], esi
100076c7  mov dword ptr [esp + 0x28], edx
100076cb  mov dword ptr [esp + 0x2c], eax
100076cf  je 0x100077b4
100076d5  mov esi, dword ptr [eax + 0x70]
100076d8  mov ecx, dword ptr [eax + 0x58]
100076db  xor ebp, ebp
100076dd  sub esi, 0x20
100076e0  cmp ecx, ebp
100076e2  mov dword ptr [esp + 0x20], ebp
100076e6  jle 0x100077ab
100076ec  mov eax, dword ptr [esi + 0x28]
100076ef  add esi, 0x20
100076f2  test ah, 8
100076f5  je 0x100076ff
100076f7  test ebp, ebp
100076f9  jne 0x100077a6
100076ff  mov eax, dword ptr [esi + 0xc]
10007702  mov edx, dword ptr [esi + 0x14]
10007705  mov ecx, dword ptr [esi + 0x10]
10007708  mov edi, dword ptr [esi + 0x18]
1000770b  mov ebx, dword ptr [esp + 0x18]
1000770f  lea edx, [edx + eax - 1]
10007713  cmp ebx, dword ptr [esi + 4]
10007716  lea edi, [edi + ecx - 1]
1000771a  jne 0x1000778c
1000771c  mov ebx, dword ptr [esp + 0x24]
10007720  cmp ebx, eax
10007722  jl 0x1000778c
10007724  cmp ebx, edx
10007726  jg 0x1000778c
10007728  mov eax, dword ptr [esp + 0x28]
1000772c  cmp eax, ecx
1000772e  jl 0x1000778c
10007730  cmp eax, edi
10007732  jg 0x1000778c
10007734  mov eax, dword ptr [esi]
10007736  mov ecx, dword ptr [0x1001bc58]
1000773c  mov eax, dword ptr [ecx + eax*4]
1000773f  test eax, eax
10007741  je 0x10007753
10007743  xor edx, edx
10007745  mov dl, byte ptr [eax + 6]
10007748  shr edx, 3
1000774b  sub edx, 2
1000774e  cmp edx, 0xf
10007751  jge 0x1000778c
10007753  mov ax, word ptr [eax]
10007756  push 0
10007758  push eax
10007759  call 0x10001370
1000775e  add esp, 8
10007761  test eax, eax
10007763  je 0x1000776e
10007765  test dword ptr [eax + 0x3e], 0x80000000
1000776c  jne 0x1000778c
1000776e  mov ecx, dword ptr [esi + 8]
10007771  mov eax, ecx
10007773  and eax, 0xff
10007778  test ch, 4
1000777b  je 0x10007781
1000777d  mov ebp, eax
1000777f  jmp 0x1000778c
10007781  test ch, 1
10007784  je 0x1000778a
10007786  add ebp, eax
10007788  jmp 0x1000778c
1000778a  sub ebp, eax
1000778c  mov ecx, dword ptr [esp + 0x2c]
10007790  mov eax, dword ptr [esp + 0x20]
10007794  inc eax
10007795  mov edx, dword ptr [ecx + 0x58]
10007798  mov dword ptr [esp + 0x20], eax
1000779c  cmp eax, edx
1000779e  jl 0x100076ec
100077a4  jmp 0x100077ab
100077a6  mov ebp, 0xff
100077ab  test ebp, ebp
100077ad  mov eax, 0xff
100077b2  jne 0x100077b8
100077b4  mov eax, dword ptr [esp + 0x10]
100077b8  pop edi
100077b9  pop esi
100077ba  pop ebp
100077bb  pop ebx
100077bc  add esp, 0xc
100077bf  ret 
100077c0  mov eax, dword ptr [esp + 0x24]
100077c4  cmp eax, ecx
100077c6  je 0x10007827
100077c8  cmp eax, edi
100077ca  je 0x10007827
100077cc  mov eax, dword ptr [esp + 0x28]
100077d0  cmp eax, esi
100077d2  je 0x10007827
100077d4  cmp eax, edx
100077d6  je 0x10007827
100077d8  mov eax, 4
100077dd  jmp 0x1000765a
100077e2  mov eax, dword ptr [esp + 0x24]
100077e6  cmp eax, ecx
100077e8  je 0x10007827
100077ea  cmp eax, edi
100077ec  je 0x10007827
100077ee  mov ecx, dword ptr [esp + 0x28]
100077f2  cmp ecx, esi
100077f4  je 0x10007827
100077f6  cmp ecx, edx
100077f8  je 0x10007827
100077fa  and eax, 3
100077fd  jne 0x10007807
100077ff  and ecx, 3
10007802  cmp cl, 2
10007805  je 0x10007827
10007807  cmp eax, 2
1000780a  jne 0x1000781d
1000780c  test byte ptr [esp + 0x28], 3
10007811  jne 0x1000781d
10007813  mov eax, 6
10007818  jmp 0x1000765a
1000781d  mov eax, 4
10007822  jmp 0x1000765a
10007827  mov eax, 6
1000782c  jmp 0x1000765a
10007831  mov edx, dword ptr [esp + 0x20]
10007835  xor edx, ebx
10007837  test dl, 1
1000783a  jne 0x1000765a
10007840  xor eax, eax
10007842  jmp 0x1000765a
10007847  test bl, 1
1000784a  je 0x10007885
1000784c  test byte ptr [esp + 0x20], 1
10007851  jne 0x1000765a
10007857  xor eax, eax
10007859  jmp 0x1000765a
1000785e  mov eax, ebx
10007860  and eax, 1
10007863  cmp al, 1
10007865  jne 0x10007885
10007867  mov eax, dword ptr [esp + 0x20]
1000786b  mov ecx, eax
1000786d  and ecx, 1
10007870  cmp cl, 1
10007873  jne 0x10007885
10007875  xor eax, ebx
10007877  test al, 3
10007879  jne 0x10007885
1000787b  mov eax, 0xa
10007880  jmp 0x1000765a
10007885  xor eax, eax
10007887  jmp 0x1000765a
