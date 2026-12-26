10013ef0  push ebp
10013ef1  mov ebp, esp
10013ef3  sub esp, 0xf4
10013ef9  push ebx
10013efa  push esi
10013efb  push edi
10013efc  mov ecx, 0x10
10013f01  xor eax, eax
10013f03  lea edi, [ebp - 0xa0]
10013f09  rep stosd dword ptr es:[edi], eax
10013f0b  stosw word ptr es:[edi], ax
10013f0d  mov eax, dword ptr [0x1003d1f0]
10013f12  mov dword ptr [ebp - 0xa0], 0x42
10013f1c  xor esi, esi
10013f1e  mov ecx, dword ptr [eax + 0x7bc]
10013f24  mov eax, 0xffff
10013f29  mov edx, dword ptr [ecx]
10013f2b  mov ecx, 1
10013f30  mov dword ptr [ebp - 0x9c], edx
10013f36  mov dword ptr [ebp - 0x98], esi
10013f3c  mov dword ptr [ebp - 0x94], esi
10013f42  mov dword ptr [ebp - 0x8c], 0x40100
10013f4c  mov word ptr [ebp - 0x80], cx
10013f50  mov word ptr [ebp - 0x88], ax
10013f57  mov word ptr [ebp - 0x86], ax
10013f5e  mov word ptr [ebp - 0x84], cx
10013f65  mov word ptr [ebp - 0x82], ax
10013f6c  wait 
10013f6d  fnstcw word ptr [ebp - 2]
10013f70  lea eax, [ebp - 0xa0]
10013f76  push eax
10013f77  call 0x10019d50
10013f7c  test eax, eax
10013f7e  jne 0x10013f8d
10013f80  fldcw word ptr [ebp - 2]
10013f83  or eax, 0xffffffff
10013f86  pop edi
10013f87  pop esi
10013f88  pop ebx
10013f89  mov esp, ebp
10013f8b  pop ebp
10013f8c  ret 
10013f8d  fldcw word ptr [ebp - 2]
10013f90  mov eax, dword ptr [ebp - 0x98]
10013f96  mov edi, dword ptr [0x1001a050]
10013f9c  cmp eax, esi
10013f9e  je 0x10013fa3
10013fa0  push eax
10013fa1  call edi
10013fa3  mov eax, dword ptr [ebp - 0x94]
10013fa9  cmp eax, esi
10013fab  je 0x10013fb0
10013fad  push eax
10013fae  call edi
10013fb0  mov ecx, dword ptr [ebp - 0x90]
10013fb6  mov edi, dword ptr [0x1001a014]
10013fbc  push 0x26
10013fbe  push ecx
10013fbf  call edi
10013fc1  test eax, 0xa01
10013fc6  jne 0x10014005
10013fc8  wait 
10013fc9  fnstcw word ptr [ebp - 2]
10013fcc  mov edx, dword ptr [ebp - 0x90]
10013fd2  push edx
10013fd3  call dword ptr [0x1001a010]
10013fd9  fldcw word ptr [ebp - 2]
10013fdc  mov eax, dword ptr [0x1003d1f0]
10013fe1  push esi
10013fe2  push 0x1001bba4
10013fe7  push 0x1001bb84
10013fec  mov ecx, dword ptr [eax + 0x7bc]
10013ff2  mov edx, dword ptr [ecx]
10013ff4  push edx
10013ff5  call dword ptr [0x1001a0bc]
10013ffb  or eax, 0xffffffff
10013ffe  pop edi
10013fff  pop esi
10014000  pop ebx
10014001  mov esp, ebp
10014003  pop ebp
10014004  ret 
10014005  mov eax, dword ptr [ebp - 0x90]
1001400b  push 0xc
1001400d  push eax
1001400e  call edi
10014010  mov ecx, dword ptr [ebp - 0x90]
10014016  push 0xe
10014018  push ecx
10014019  mov ebx, eax
1001401b  call edi
1001401d  imul ebx, eax
10014020  mov edx, dword ptr [ebp - 0x90]
10014026  push 0x10014790
1001402b  push edx
1001402c  mov dword ptr [ebp - 0x44], ebx
1001402f  mov dword ptr [0x1003c9a0], 1
10014039  call dword ptr [0x1001a02c]
1001403f  test eax, eax
10014041  jge 0x10014081
10014043  wait 
10014044  fnstcw word ptr [ebp - 2]
10014047  mov eax, dword ptr [ebp - 0x90]
1001404d  push eax
1001404e  call dword ptr [0x1001a010]
10014054  fldcw word ptr [ebp - 2]
10014057  mov ecx, dword ptr [0x1003d1f0]
1001405d  push esi
1001405e  push 0x1001bb78
10014063  push 0x1001bb48
10014068  mov edx, dword ptr [ecx + 0x7bc]
1001406e  mov eax, dword ptr [edx]
10014070  push eax
10014071  call dword ptr [0x1001a0bc]
10014077  or eax, 0xffffffff
1001407a  pop edi
1001407b  pop esi
1001407c  pop ebx
1001407d  mov esp, ebp
1001407f  pop ebp
10014080  ret 
10014081  push esi
10014082  push 0x10014810
10014087  call dword ptr [0x1001a0ac]
1001408d  mov ecx, dword ptr [0x1001bbe0]
10014093  push eax
10014094  push 0x65
10014096  push ecx
10014097  call dword ptr [0x1001a0b8]
1001409d  cmp eax, esi
1001409f  mov dword ptr [0x1003c580], eax
100140a4  jne 0x100140e3
100140a6  wait 
100140a7  fnstcw word ptr [ebp - 2]
100140aa  mov edx, dword ptr [ebp - 0x90]
100140b0  push edx
100140b1  call dword ptr [0x1001a010]
100140b7  fldcw word ptr [ebp - 2]
100140ba  mov eax, dword ptr [0x1003d1f0]
100140bf  push esi
100140c0  push 0x1001bb78
100140c5  push 0x1001bb20
100140ca  mov ecx, dword ptr [eax + 0x7bc]
100140d0  mov edx, dword ptr [ecx]
100140d2  push edx
100140d3  call dword ptr [0x1001a0bc]
100140d9  or eax, 0xffffffff
100140dc  pop edi
100140dd  pop esi
100140de  pop ebx
100140df  mov esp, ebp
100140e1  pop ebp
100140e2  ret 
100140e3  mov eax, dword ptr [0x1003d1f0]
100140e8  push esi
100140e9  mov ecx, dword ptr [eax + 0x7bc]
100140ef  mov edx, dword ptr [ecx]
100140f1  push edx
100140f2  call dword ptr [0x1001a0b0]
100140f8  mov ecx, dword ptr [ebp - 0x90]
100140fe  lea eax, [ebp - 0x34]
10014101  push eax
10014102  push ecx
10014103  mov dword ptr [ebp - 0x34], 0x14
1001410a  mov dword ptr [ebp - 0x30], 0x1001bb0c
10014111  mov dword ptr [ebp - 0x2c], esi
10014114  mov dword ptr [ebp - 0x28], esi
10014117  mov dword ptr [ebp - 0x24], esi
1001411a  call dword ptr [0x1001a030]
10014120  cmp eax, -1
10014123  je 0x10014707
10014129  mov edx, dword ptr [ebp - 0x90]
1001412f  push edx
10014130  call dword ptr [0x1001a034]
10014136  test eax, eax
10014138  jle 0x10014707
1001413e  mov ebx, dword ptr [0x1001a09c]
10014144  push 0x58
10014146  push esi
10014147  call ebx
10014149  push eax
1001414a  call edi
1001414c  mov dword ptr [ebp - 8], eax
1001414f  push 0x5a
10014151  fild dword ptr [ebp - 8]
10014154  push esi
10014155  fstp dword ptr [ebp - 0xc]
10014158  call ebx
1001415a  push eax
1001415b  call edi
1001415d  mov dword ptr [ebp - 8], eax
10014160  mov eax, dword ptr [ebp - 0x90]
10014166  fild dword ptr [ebp - 8]
10014169  push 0x58
1001416b  push eax
1001416c  fstp dword ptr [ebp - 0x1c]
1001416f  call edi
10014171  mov ecx, dword ptr [ebp - 0x90]
10014177  mov dword ptr [ebp - 8], eax
1001417a  fild dword ptr [ebp - 8]
1001417d  push 0x5a
1001417f  push ecx
10014180  fstp dword ptr [ebp - 0x18]
10014183  call edi
10014185  mov dword ptr [ebp - 8], eax
10014188  fild dword ptr [ebp - 8]
1001418b  fstp dword ptr [ebp - 0x10]
1001418e  fld dword ptr [ebp - 0xc]
10014191  fcomp dword ptr [ebp - 0x18]
10014194  fnstsw ax
10014196  test ah, 0x41
10014199  jne 0x100141a3
1001419b  fld dword ptr [ebp - 0xc]
1001419e  fdiv dword ptr [ebp - 0x18]
100141a1  jmp 0x100141a9
100141a3  fld dword ptr [ebp - 0x18]
100141a6  fdiv dword ptr [ebp - 0xc]
100141a9  fstp dword ptr [ebp - 0xc]
100141ac  fld dword ptr [ebp - 0x1c]
100141af  fcomp dword ptr [ebp - 0x10]
100141b2  fnstsw ax
100141b4  test ah, 0x41
100141b7  jne 0x100141c1
100141b9  fld dword ptr [ebp - 0x1c]
100141bc  fdiv dword ptr [ebp - 0x10]
100141bf  jmp 0x100141c7
100141c1  fld dword ptr [ebp - 0x10]
100141c4  fdiv dword ptr [ebp - 0x1c]
100141c7  mov eax, dword ptr [ebp + 8]
100141ca  mov ebx, dword ptr [eax + 4]
100141cd  mov eax, dword ptr [eax + 8]
100141d0  fstp dword ptr [ebp - 0x14]
100141d3  cmp eax, esi
100141d5  mov dword ptr [ebp - 0x1c], ebx
100141d8  mov dword ptr [ebp + 8], eax
100141db  jge 0x100141e2
100141dd  neg eax
100141df  mov dword ptr [ebp + 8], eax
100141e2  mov edx, dword ptr [ebp - 0x90]
100141e8  push 8
100141ea  push edx
100141eb  call edi
100141ed  mov esi, eax
100141ef  mov eax, dword ptr [ebp - 0x90]
100141f5  push 0xa
100141f7  push eax
100141f8  mov dword ptr [ebp - 0x40], esi
100141fb  call edi
100141fd  mov edi, esi
100141ff  imul esi, dword ptr [ebp + 8]
10014203  mov dword ptr [ebp - 8], esi
10014206  mov dword ptr [ebp - 0x20], eax
10014209  fild dword ptr [ebp - 8]
1001420c  mov dword ptr [ebp - 0x38], edi
1001420f  fmul dword ptr [ebp - 0x14]
10014212  fild dword ptr [ebp - 0x1c]
10014215  fmul dword ptr [ebp - 0xc]
10014218  fdivp st(1)
1001421a  call 0x10019e30
1001421f  mov esi, eax
10014221  mov eax, dword ptr [ebp - 0x20]
10014224  cmp esi, eax
10014226  mov dword ptr [ebp - 0x3c], esi
10014229  jle 0x1001424f
1001422b  mov dword ptr [ebp - 0x3c], eax
1001422e  imul eax, ebx
10014231  mov dword ptr [ebp - 8], eax
10014234  fild dword ptr [ebp - 8]
10014237  fmul dword ptr [ebp - 0xc]
1001423a  fild dword ptr [ebp + 8]
1001423d  fmul dword ptr [ebp - 0x14]
10014240  fdivp st(1)
10014242  call 0x10019e30
10014247  mov esi, dword ptr [ebp - 0x3c]
1001424a  mov dword ptr [ebp - 0x38], eax
1001424d  mov edi, eax
1001424f  fild dword ptr [ebp - 0x38]
10014252  fmul dword ptr [0x1001a1c4]
10014258  call 0x10019e30
1001425d  fild dword ptr [ebp - 0x3c]
10014260  mov ecx, eax
10014262  mov eax, dword ptr [ebp - 0x40]
10014265  cdq 
10014266  fmul dword ptr [0x1001a1c4]
1001426c  sub eax, edx
1001426e  sar eax, 1
10014270  sub eax, ecx
10014272  mov dword ptr [ebp - 8], eax
10014275  call 0x10019e30
1001427a  mov ecx, eax
1001427c  mov eax, dword ptr [ebp - 0x20]
1001427f  cdq 
10014280  sub eax, edx
10014282  mov edx, dword ptr [ebp - 0x90]
10014288  sar eax, 1
1001428a  sub eax, ecx
1001428c  push edx
1001428d  mov dword ptr [ebp - 0x40], eax
10014290  call dword ptr [0x1001a038]
10014296  mov edx, dword ptr [ebp - 0x44]
10014299  mov ecx, 1
1001429e  cmp edx, ecx
100142a0  mov dword ptr [ebp - 0xc], eax
100142a3  je 0x100142f5
100142a5  mov ecx, dword ptr [ebp + 0xc]
100142a8  push ecx
100142a9  push eax
100142aa  call dword ptr [0x1001a028]
100142b0  test eax, eax
100142b2  je 0x10014707
100142b8  mov edx, dword ptr [ebp - 0x90]
100142be  push 3
100142c0  push edx
100142c1  call dword ptr [0x1001a018]
100142c7  mov eax, dword ptr [ebp + 8]
100142ca  mov ecx, dword ptr [ebp - 0xc]
100142cd  mov edx, dword ptr [ebp - 0x40]
100142d0  push 0xcc0020
100142d5  push eax
100142d6  mov eax, dword ptr [ebp - 8]
100142d9  push ebx
100142da  push 0
100142dc  push 0
100142de  push ecx
100142df  mov ecx, dword ptr [ebp - 0x90]
100142e5  push esi
100142e6  push edi
100142e7  push edx
100142e8  push eax
100142e9  push ecx
100142ea  call dword ptr [0x1001a020]
100142f0  jmp 0x100146d7
100142f5  mov word ptr [ebp - 0xe8], cx
100142fc  mov word ptr [ebp - 0xe6], cx
10014303  mov edx, esi
10014305  mov cl, 0xff
10014307  xor eax, eax
10014309  mov byte ptr [ebp - 0xc6], cl
1001430f  neg edx
10014311  mov byte ptr [ebp - 0xc7], cl
10014317  mov byte ptr [ebp - 0xc8], cl
1001431d  push eax
1001431e  lea ecx, [ebp - 0xa8]
10014324  mov dword ptr [ebp - 0xec], edx
1001432a  push eax
1001432b  push ecx
1001432c  lea edx, [ebp - 0xf4]
10014332  push eax
10014333  push edx
10014334  push eax
10014335  mov dword ptr [ebp - 0xf4], 0x28
1001433f  mov dword ptr [ebp - 0xf0], edi
10014345  mov dword ptr [ebp - 0xe4], eax
1001434b  mov dword ptr [ebp - 0xe0], eax
10014351  mov dword ptr [ebp - 0xdc], eax
10014357  mov dword ptr [ebp - 0xd8], eax
1001435d  mov dword ptr [ebp - 0xd4], 2
10014367  mov dword ptr [ebp - 0xd0], eax
1001436d  mov byte ptr [ebp - 0xca], al
10014373  mov byte ptr [ebp - 0xcb], al
10014379  mov byte ptr [ebp - 0xcc], al
1001437f  call dword ptr [0x1001a024]
10014385  mov dword ptr [ebp - 0xb0], eax
1001438b  push eax
1001438c  mov eax, dword ptr [ebp - 0xc]
1001438f  push eax
10014390  call dword ptr [0x1001a028]
10014396  fld dword ptr [ebp - 0x18]
10014399  call 0x10019e30
1001439e  fld dword ptr [ebp - 0x10]
100143a1  mov dword ptr [ebp - 0x14], eax
100143a4  call 0x10019e30
100143a9  mov ecx, edi
100143ab  mov dword ptr [ebp + 0xc], eax
100143ae  shl ecx, 8
100143b1  mov eax, ecx
100143b3  imul eax, dword ptr [ebp + 8]
100143b7  cdq 
100143b8  idiv ebx
100143ba  shl esi, 8
100143bd  imul eax, dword ptr [ebp + 0xc]
100143c1  cdq 
100143c2  idiv dword ptr [ebp - 0x14]
100143c5  mov edi, eax
100143c7  cmp edi, esi
100143c9  jle 0x100143e4
100143cb  mov eax, esi
100143cd  mov edi, esi
100143cf  imul eax, ebx
100143d2  mov esi, dword ptr [ebp + 8]
100143d5  cdq 
100143d6  idiv esi
100143d8  imul eax, dword ptr [ebp - 0x14]
100143dc  cdq 
100143dd  idiv dword ptr [ebp + 0xc]
100143e0  mov ecx, eax
100143e2  jmp 0x100143e7
100143e4  mov esi, dword ptr [ebp + 8]
100143e7  mov eax, ecx
100143e9  cdq 
100143ea  idiv ebx
100143ec  mov ecx, eax
100143ee  mov eax, edi
100143f0  cdq 
100143f1  idiv esi
100143f3  mov dword ptr [ebp - 0x48], ecx
100143f6  mov edx, eax
100143f8  mov eax, 0x1000
100143fd  cmp ecx, eax
100143ff  mov dword ptr [ebp - 0x5c], edx
10014402  jle 0x10014407
10014404  mov dword ptr [ebp - 0x48], eax
10014407  cmp edx, eax
10014409  jle 0x1001440e
1001440b  mov dword ptr [ebp - 0x5c], eax
1001440e  fld dword ptr [ebp - 0x18]
10014411  fcomp dword ptr [0x1001a1c8]
10014417  mov ebx, 4
1001441c  fnstsw ax
1001441e  test ah, 1
10014421  jne 0x10014442
10014423  fld dword ptr [ebp - 0x10]
10014426  fcomp dword ptr [0x1001a1c8]
1001442c  fnstsw ax
1001442e  test ah, 1
10014431  jne 0x10014442
10014433  mov eax, 8
10014438  mov ecx, eax
1001443a  mov dword ptr [ebp - 0x10], eax
1001443d  mov dword ptr [ebp - 0x18], ecx
10014440  jmp 0x1001444c
10014442  mov dword ptr [ebp - 0x10], ebx
10014445  mov dword ptr [ebp - 0x18], ebx
10014448  mov ecx, ebx
1001444a  mov eax, ebx
1001444c  mov edi, eax
1001444e  push eax
1001444f  imul edi, ecx
10014452  push ecx
10014453  push 0x1003bd80
10014458  mov dword ptr [ebp - 0xbc], edi
1001445e  call 0x10014850
10014463  add esp, 0xc
10014466  test edi, edi
10014468  jl 0x10014481
1001446a  mov ecx, 0x1003c5a0
1001446f  mov eax, 0x1003bd80
10014474  lea edx, [edi + 1]
10014477  mov dword ptr [ecx], eax
10014479  add eax, 8
1001447c  add ecx, ebx
1001447e  dec edx
1001447f  jne 0x10014477
10014481  mov eax, dword ptr [ebp - 0x38]
10014484  mov edi, dword ptr [ebp - 0xa8]
1001448a  cdq 
1001448b  and edx, 7
1001448e  mov dword ptr [ebp - 0x20], edi
10014491  add eax, edx
10014493  sar eax, 3
10014496  add eax, 3
10014499  and al, 0xfc
1001449b  mov ecx, eax
1001449d  mov dword ptr [ebp - 0x54], eax
100144a0  imul ecx, dword ptr [ebp - 0x3c]
100144a4  mov edx, ecx
100144a6  xor eax, eax
100144a8  shr ecx, 2
100144ab  rep stosd dword ptr es:[edi], eax
100144ad  mov ecx, edx
100144af  and ecx, 3
100144b2  rep stosb byte ptr es:[edi], al
100144b4  mov eax, dword ptr [ebp + 0x10]
100144b7  xor ecx, ecx
100144b9  mov dword ptr [ebp - 0x4c], eax
100144bc  mov eax, dword ptr [ebp - 0x5c]
100144bf  neg eax
100144c1  cmp esi, ecx
100144c3  mov dword ptr [ebp - 0x58], ecx
100144c6  mov dword ptr [ebp - 0x44], ecx
100144c9  jle 0x10014697
100144cf  jmp 0x100144d7
100144d1  mov eax, dword ptr [ebp - 0xb8]
100144d7  mov edi, dword ptr [ebp - 0x5c]
100144da  mov edx, ecx
100144dc  sar edx, 8
100144df  sar eax, 8
100144e2  sub edx, eax
100144e4  mov dword ptr [ebp - 0xb8], ecx
100144ea  add ecx, edi
100144ec  mov dword ptr [ebp + 0xc], edx
100144ef  test edx, edx
100144f1  mov dword ptr [ebp - 0xac], ecx
100144f7  je 0x10014688
100144fd  mov ecx, dword ptr [ebp - 0x48]
10014500  mov ebx, dword ptr [ebp - 0x1c]
10014503  mov esi, dword ptr [ebp - 0x20]
10014506  xor eax, eax
10014508  neg ecx
1001450a  xor edi, edi
1001450c  test ebx, ebx
1001450e  mov dword ptr [ebp - 0x50], edi
10014511  jle 0x1001464a
10014517  jmp 0x1001451f
10014519  mov ecx, dword ptr [ebp - 0xc0]
1001451f  mov ebx, eax
10014521  mov dword ptr [ebp - 0xc0], eax
10014527  sar ebx, 8
1001452a  sar ecx, 8
1001452d  sub ebx, ecx
1001452f  mov ecx, dword ptr [ebp - 0x48]
10014532  add eax, ecx
10014534  mov dword ptr [ebp - 0x14], ebx
10014537  test ebx, ebx
10014539  mov dword ptr [ebp - 0xc4], eax
1001453f  je 0x10014638
10014545  mov ecx, dword ptr [ebp - 0xbc]
1001454b  mov eax, dword ptr [ebp - 0x50]
1001454e  push ecx
1001454f  mov ecx, dword ptr [ebp - 0x4c]
10014552  xor edx, edx
10014554  mov dl, byte ptr [eax + ecx]
10014557  push edx
10014558  call 0x10014aa0
1001455d  mov edx, dword ptr [eax*4 + 0x1003c5a0]
10014564  lea eax, [ebx - 1]
10014567  add esp, 8
1001456a  mov dword ptr [ebp + 0x10], edx
1001456d  test eax, eax
1001456f  mov edx, 0x80000000
10014574  jle 0x1001457b
10014576  sar edx, 1
10014578  dec eax
10014579  jne 0x10014576
1001457b  mov ecx, dword ptr [ebp + 0xc]
1001457e  mov eax, dword ptr [ebp - 0x58]
10014581  test ecx, ecx
10014583  jle 0x10014615
10014589  lea ecx, [edi + 0x18]
1001458c  mov ebx, edx
1001458e  shr ebx, cl
10014590  mov ecx, dword ptr [ebp + 0xc]
10014593  mov dword ptr [ebp - 0xa4], ecx
10014599  mov dword ptr [ebp - 0xb4], ebx
1001459f  jmp 0x100145a7
100145a1  mov ebx, dword ptr [ebp - 0xb4]
100145a7  mov ecx, dword ptr [ebp + 0x10]
100145aa  mov cl, byte ptr [eax + ecx]
100145ad  and cl, bl
100145af  mov bl, byte ptr [esi]
100145b1  or bl, cl
100145b3  mov byte ptr [esi], bl
100145b5  mov ebx, dword ptr [ebp - 0x14]
100145b8  lea ecx, [edi + ebx]
100145bb  cmp ecx, 8
100145be  jle 0x100145f8
100145c0  lea ecx, [edi + 0x10]
100145c3  mov ebx, edx
100145c5  shr ebx, cl
100145c7  mov ecx, dword ptr [ebp + 0x10]
100145ca  and bl, byte ptr [eax + ecx]
100145cd  mov cl, byte ptr [esi + 1]
100145d0  or cl, bl
100145d2  mov ebx, dword ptr [ebp - 0x14]
100145d5  mov byte ptr [esi + 1], cl
100145d8  lea ecx, [edi + ebx]
100145db  cmp ecx, 0x10
100145de  jle 0x100145f8
100145e0  lea ecx, [edi + 8]
100145e3  mov ebx, edx
100145e5  shr ebx, cl
100145e7  mov ecx, dword ptr [ebp + 0x10]
100145ea  and bl, byte ptr [eax + ecx]
100145ed  mov cl, byte ptr [esi + 2]
100145f0  or cl, bl
100145f2  mov ebx, dword ptr [ebp - 0x14]
100145f5  mov byte ptr [esi + 2], cl
100145f8  lea ecx, [eax + 1]
100145fb  mov eax, dword ptr [ebp - 0x10]
100145fe  dec eax
100145ff  and eax, ecx
10014601  mov ecx, dword ptr [ebp - 0x54]
10014604  add esi, ecx
10014606  mov ecx, dword ptr [ebp - 0xa4]
1001460c  dec ecx
1001460d  mov dword ptr [ebp - 0xa4], ecx
10014613  jne 0x100145a1
10014615  mov ecx, dword ptr [ebp - 0x54]
10014618  mov eax, dword ptr [ebp - 0x18]
1001461b  imul ecx, dword ptr [ebp + 0xc]
1001461f  add edi, ebx
10014621  mov edx, edi
10014623  sar edx, 3
10014626  sub edx, ecx
10014628  lea ecx, [eax - 1]
1001462b  mov eax, dword ptr [ebp - 0xc4]
10014631  add esi, edx
10014633  mov edx, dword ptr [ebp + 0xc]
10014636  and edi, ecx
10014638  mov ecx, dword ptr [ebp - 0x50]
1001463b  mov ebx, dword ptr [ebp - 0x1c]
1001463e  inc ecx
1001463f  cmp ecx, ebx
10014641  mov dword ptr [ebp - 0x50], ecx
10014644  jl 0x10014519
1001464a  mov eax, dword ptr [0x1003c9a0]
1001464f  test eax, eax
10014651  je 0x100146ca
10014653  mov eax, dword ptr [ebp - 0x58]
10014656  mov ecx, dword ptr [ebp - 0x10]
10014659  add eax, edx
1001465b  dec ecx
1001465c  and eax, ecx
1001465e  mov ecx, dword ptr [ebp - 0x4c]
10014661  mov dword ptr [ebp - 0x58], eax
10014664  mov eax, dword ptr [ebp - 0x1c]
10014667  add eax, 3
1001466a  mov esi, dword ptr [ebp + 8]
1001466d  and al, 0xfc
1001466f  add ecx, eax
10014671  mov eax, dword ptr [ebp - 0x20]
10014674  mov dword ptr [ebp - 0x4c], ecx
10014677  mov ecx, dword ptr [ebp - 0x54]
1001467a  imul ecx, edx
1001467d  add eax, ecx
1001467f  mov ecx, dword ptr [ebp - 0xac]
10014685  mov dword ptr [ebp - 0x20], eax
10014688  mov eax, dword ptr [ebp - 0x44]
1001468b  inc eax
1001468c  cmp eax, esi
1001468e  mov dword ptr [ebp - 0x44], eax
10014691  jl 0x100144d1
10014697  mov eax, dword ptr [0x1003c9a0]
1001469c  test eax, eax
1001469e  je 0x100146ca
100146a0  mov edx, dword ptr [ebp - 0xc]
100146a3  mov eax, dword ptr [ebp - 0x3c]
100146a6  mov ecx, dword ptr [ebp - 0x38]
100146a9  push 0xcc0020
100146ae  push 0
100146b0  push 0
100146b2  push edx
100146b3  mov edx, dword ptr [ebp - 0x40]
100146b6  push eax
100146b7  mov eax, dword ptr [ebp - 8]
100146ba  push ecx
100146bb  mov ecx, dword ptr [ebp - 0x90]
100146c1  push edx
100146c2  push eax
100146c3  push ecx
100146c4  call dword ptr [0x1001a044]
100146ca  mov edx, dword ptr [ebp - 0xb0]
100146d0  push edx
100146d1  call dword ptr [0x1001a040]
100146d7  mov eax, dword ptr [ebp - 0xc]
100146da  mov esi, dword ptr [0x1001a010]
100146e0  push eax
100146e1  call esi
100146e3  mov ecx, dword ptr [ebp - 0x90]
100146e9  push ecx
100146ea  call dword ptr [0x1001a03c]
100146f0  test eax, eax
100146f2  jle 0x1001470d
100146f4  mov edx, dword ptr [ebp - 0x90]
100146fa  push edx
100146fb  call dword ptr [0x1001a01c]
10014701  test eax, eax
10014703  jg 0x10014749
10014705  jmp 0x1001470d
10014707  mov esi, dword ptr [0x1001a010]
1001470d  mov eax, dword ptr [0x1003d1f0]
10014712  push 1
10014714  mov ecx, dword ptr [eax + 0x7bc]
1001471a  mov edx, dword ptr [ecx]
1001471c  push edx
1001471d  call dword ptr [0x1001a0b0]
10014723  mov eax, dword ptr [0x1003c580]
10014728  push eax
10014729  call dword ptr [0x1001a0a4]
1001472f  wait 
10014730  fnstcw word ptr [ebp - 2]
10014733  mov ecx, dword ptr [ebp - 0x90]
10014739  push ecx
1001473a  call esi
1001473c  fldcw word ptr [ebp - 2]
1001473f  or eax, 0xffffffff
10014742  pop edi
10014743  pop esi
10014744  pop ebx
10014745  mov esp, ebp
10014747  pop ebp
10014748  ret 
10014749  mov edx, dword ptr [0x1003d1f0]
1001474f  push 1
10014751  mov eax, dword ptr [edx + 0x7bc]
10014757  mov ecx, dword ptr [eax]
10014759  push ecx
1001475a  call dword ptr [0x1001a0b0]
10014760  mov edx, dword ptr [0x1003c580]
10014766  push edx
10014767  call dword ptr [0x1001a0a4]
1001476d  wait 
1001476e  fnstcw word ptr [ebp - 2]
10014771  mov eax, dword ptr [ebp - 0x90]
10014777  push eax
10014778  call esi
1001477a  fldcw word ptr [ebp - 2]
1001477d  pop edi
1001477e  pop esi
1001477f  xor eax, eax
10014781  pop ebx
10014782  mov esp, ebp
10014784  pop ebp
10014785  ret 
