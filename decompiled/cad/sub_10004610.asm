10004610  sub esp, 0x28
10004613  push ebx
10004614  push ebp
10004615  push esi
10004616  push edi
10004617  mov edi, dword ptr [esp + 0x3c]
1000461b  cmp di, 0x7fbc
10004620  jae 0x100049ee
10004626  xor ebp, ebp
10004628  push ebp
10004629  push edi
1000462a  call 0x10001370
1000462f  mov esi, eax
10004631  add esp, 8
10004634  cmp esi, ebp
10004636  mov dword ptr [esp + 0x14], esi
1000463a  je 0x100049ee
10004640  cmp dword ptr [0x1001bc58], ebp
10004646  jne 0x1000468b
10004648  push 0x1fef0
1000464d  call dword ptr [0x1001a088]
10004653  mov edi, eax
10004655  add esp, 4
10004658  cmp edi, ebp
1000465a  mov dword ptr [0x1001bc58], edi
10004660  je 0x100049ee
10004666  mov ecx, 0x7fbc
1000466b  xor eax, eax
1000466d  rep stosd dword ptr es:[edi], eax
1000466f  mov edi, dword ptr [esp + 0x3c]
10004673  xor edx, edx
10004675  xor ecx, ecx
10004677  mov dword ptr [0x1001bc70], edx
1000467d  mov dword ptr [0x1001bc6c], ecx
10004683  mov dword ptr [0x1001bc5c], ebp
10004689  jmp 0x10004697
1000468b  mov ecx, dword ptr [0x1001bc6c]
10004691  mov edx, dword ptr [0x1001bc70]
10004697  mov ebx, dword ptr [0x1001bc58]
1000469d  mov eax, edi
1000469f  and eax, 0xffff
100046a4  shl eax, 2
100046a7  mov dword ptr [esp + 0x10], eax
100046ab  mov ebx, dword ptr [ebx + eax]
100046ae  cmp ebx, ebp
100046b0  jne 0x10004786
100046b6  cmp ecx, edx
100046b8  jl 0x10004718
100046ba  lea eax, [edx + 0x64]
100046bd  lea ecx, [eax + eax*8]
100046c0  lea edx, [eax + ecx*2]
100046c3  mov eax, dword ptr [0x1001bc5c]
100046c8  shl edx, 3
100046cb  push edx
100046cc  push eax
100046cd  call dword ptr [0x1001a084]
100046d3  mov edi, eax
100046d5  add esp, 8
100046d8  cmp edi, ebp
100046da  mov dword ptr [0x1001bc5c], edi
100046e0  je 0x100049ee
100046e6  mov edx, dword ptr [0x1001bc70]
100046ec  mov ecx, 0x64
100046f1  xor eax, eax
100046f3  lea ebx, [edx + edx*8]
100046f6  lea edx, [edx + ebx*2]
100046f9  lea edi, [edi + edx*8]
100046fc  rep stosd dword ptr es:[edi], eax
100046fe  add dword ptr [0x1001bc70], 0x64
10004705  call 0x10005670
1000470a  mov ecx, dword ptr [0x1001bc6c]
10004710  mov edi, dword ptr [esp + 0x3c]
10004714  mov eax, dword ptr [esp + 0x10]
10004718  lea edx, [ecx + ecx*8]
1000471b  lea ecx, [ecx + edx*2]
1000471e  mov edx, dword ptr [0x1001bc5c]
10004724  lea ecx, [edx + ecx*8]
10004727  mov edx, dword ptr [0x1001bc58]
1000472d  mov dword ptr [edx + eax], ecx
10004730  mov ecx, dword ptr [0x1001bc58]
10004736  mov ebx, dword ptr [ecx + eax]
10004739  mov dword ptr [ebx + 0x90], ebp
1000473f  mov dword ptr [ebx + 0x60], ebp
10004742  mov dword ptr [ebx + 0x5c], ebp
10004745  mov dword ptr [ebx + 0x8c], ebp
1000474b  mov dword ptr [ebx + 0x88], ebp
10004751  mov dword ptr [ebx + 0x7c], ebp
10004754  mov dword ptr [ebx + 0x58], ebp
10004757  mov dword ptr [ebx + 0x54], ebp
1000475a  mov dword ptr [ebx + 0x50], ebp
1000475d  mov dword ptr [ebx + 0x4c], ebp
10004760  mov dword ptr [ebx + 0x70], ebp
10004763  mov dword ptr [ebx + 0x6c], ebp
10004766  mov dword ptr [ebx + 0x68], ebp
10004769  mov dword ptr [ebx + 0x64], ebp
1000476c  mov dword ptr [ebx + 0x78], ebp
1000476f  mov dword ptr [ebx + 0x74], ebp
10004772  mov dword ptr [ebx + 0x80], ebp
10004778  mov dword ptr [ebx + 0x94], ebp
1000477e  inc dword ptr [0x1001bc6c]
10004784  jmp 0x1000478f
10004786  push ebx
10004787  call 0x100056c0
1000478c  add esp, 4
1000478f  mov al, 8
10004791  push ebx
10004792  mov word ptr [ebx], di
10004795  mov word ptr [ebx + 2], bp
10004799  mov byte ptr [ebx + 7], al
1000479c  mov byte ptr [ebx + 6], al
1000479f  mov dword ptr [ebx + 8], ebp
100047a2  mov dword ptr [ebx + 0x84], ebp
100047a8  mov dword ptr [ebx + 0xc], ebp
100047ab  mov dword ptr [ebx + 0x18], ebp
100047ae  mov dword ptr [ebx + 0x14], ebp
100047b1  mov dword ptr [ebx + 0x10], ebp
100047b4  call 0x10009170
100047b9  add esp, 4
100047bc  cmp di, bp
100047bf  jne 0x10004808
100047c1  mov eax, 0x7fffffff
100047c6  push 0x10
100047c8  cdq 
100047c9  idiv dword ptr [0x1001b6d0]
100047cf  lea edx, [esp + 0x1c]
100047d3  mov dword ptr [esp + 0x1c], ebp
100047d7  push edx
100047d8  push ebx
100047d9  mov dword ptr [esp + 0x2c], 0xc05
100047e1  mov dword ptr [esp + 0x28], ebp
100047e5  mov dword ptr [esp + 0x34], ebp
100047e9  mov dword ptr [esp + 0x30], ebp
100047ed  inc eax
100047ee  mov dword ptr [esp + 0x3c], eax
100047f2  mov dword ptr [esp + 0x38], eax
100047f6  call 0x100070e0
100047fb  add esp, 0xc
100047fe  xor eax, eax
10004800  pop edi
10004801  pop esi
10004802  pop ebp
10004803  pop ebx
10004804  add esp, 0x28
10004807  ret 
10004808  mov eax, dword ptr [esi + 0x3a]
1000480b  and eax, 7
1000480e  cmp al, 6
10004810  jne 0x1000484d
10004812  mov cx, word ptr [esi + 6]
10004816  push 3
10004818  push ecx
10004819  call 0x10001370
1000481e  add esp, 8
10004821  cmp eax, ebp
10004823  jne 0x10004834
10004825  mov eax, dword ptr [esi + 8]
10004828  cmp eax, ebp
1000482a  je 0x100049e4
10004830  add esi, eax
10004832  jmp 0x10004812
10004834  mov dx, word ptr [eax + 6]
10004838  sar edx, 0xe
1000483b  neg edx
1000483d  and edx, 3
10004840  xor eax, eax
10004842  mov dword ptr [ebx + 0xc], edx
10004845  pop edi
10004846  pop esi
10004847  pop ebp
10004848  pop ebx
10004849  add esp, 0x28
1000484c  ret 
1000484d  cmp dword ptr [esi + 8], ebp
10004850  je 0x100048cf
10004852  mov dword ptr [0x1003d1ec], ebp
10004858  mov dword ptr [0x1003d1e4], ebp
1000485e  mov dword ptr [0x1003d1e0], ebp
10004864  mov edx, dword ptr [esi + 8]
10004867  mov eax, esi
10004869  push ebx
1000486a  add eax, edx
1000486c  push eax
1000486d  call 0x100059d0
10004872  mov eax, dword ptr [ebx + 0xc]
10004875  add esp, 8
10004878  cmp eax, ebp
1000487a  mov dword ptr [esp + 0x10], eax
1000487e  je 0x100048cf
10004880  push ebx
10004881  call 0x100056c0
10004886  mov eax, dword ptr [esp + 0x14]
1000488a  mov ecx, 4
1000488f  add esp, 4
10004892  sub ecx, eax
10004894  push ecx
10004895  push edi
10004896  call 0x10005060
1000489b  mov dword ptr [0x1003d1ec], ebp
100048a1  mov dword ptr [0x1003d1e4], ebp
100048a7  mov dword ptr [0x1003d1e0], ebp
100048ad  mov eax, dword ptr [esi + 8]
100048b0  add esp, 8
100048b3  mov edx, esi
100048b5  add edx, eax
100048b7  push ebx
100048b8  push edx
100048b9  call 0x100059d0
100048be  mov eax, dword ptr [esp + 0x18]
100048c2  add esp, 8
100048c5  push eax
100048c6  push edi
100048c7  call 0x10005060
100048cc  add esp, 8
100048cf  test dword ptr [esi + 0x3a], 0x10000
100048d6  jne 0x100048fa
100048d8  mov cl, byte ptr [ebx + 6]
100048db  mov eax, ecx
100048dd  and eax, 0xff
100048e2  shr eax, 3
100048e5  sub eax, 2
100048e8  jns 0x100048ec
100048ea  xor eax, eax
100048ec  inc cl
100048ee  push eax
100048ef  push edi
100048f0  mov byte ptr [ebx + 6], cl
100048f3  call 0x100053b0
100048f8  jmp 0x10004908
100048fa  mov eax, dword ptr [esi + 8]
100048fd  mov ecx, esi
100048ff  add ecx, eax
10004901  push ebx
10004902  push ecx
10004903  call 0x100074c0
10004908  mov cl, byte ptr [esp + 0x48]
1000490c  mov eax, 1
10004911  add esp, 8
10004914  test al, cl
10004916  je 0x10004933
10004918  mov edx, dword ptr [esi + 0x3a]
1000491b  or edx, eax
1000491d  mov dword ptr [esi + 0x3a], edx
10004920  mov ecx, dword ptr [ebx + 0x84]
10004926  or ecx, eax
10004928  mov dword ptr [ebx + 0x84], ecx
1000492e  jmp 0x100049d2
10004933  mov eax, dword ptr [0x1001bc78]
10004938  mov dword ptr [esp + 0x40], ebp
1000493c  cmp eax, ebp
1000493e  jle 0x10004975
10004940  lea edx, [eax*4]
10004947  push edx
10004948  call dword ptr [0x1001a088]
1000494e  add esp, 4
10004951  cmp eax, ebp
10004953  mov dword ptr [esp + 0x10], eax
10004957  je 0x10004975
10004959  mov ecx, dword ptr [0x1001bc78]
1000495f  mov esi, dword ptr [0x1001bc80]
10004965  mov edi, eax
10004967  mov dword ptr [esp + 0x40], ecx
1000496b  rep movsd dword ptr es:[edi], dword ptr [esi]
1000496d  mov esi, dword ptr [esp + 0x14]
10004971  mov edi, dword ptr [esp + 0x3c]
10004975  mov ecx, dword ptr [esi + 0x3a]
10004978  mov eax, 2
1000497d  or ecx, eax
1000497f  push 0x4000
10004984  mov dword ptr [esi + 0x3a], ecx
10004987  mov edx, dword ptr [ebx + 0x84]
1000498d  or edx, eax
1000498f  push edi
10004990  mov dword ptr [ebx + 0x84], edx
10004996  call 0x10007900
1000499b  add esp, 8
1000499e  push 2
100049a0  call 0x100084e0
100049a5  mov ecx, dword ptr [esp + 0x44]
100049a9  add esp, 4
100049ac  cmp ecx, ebp
100049ae  mov dword ptr [0x1001bc78], ecx
100049b4  jle 0x100049d2
100049b6  mov eax, dword ptr [esp + 0x10]
100049ba  mov edi, dword ptr [0x1001bc80]
100049c0  mov esi, eax
100049c2  push eax
100049c3  rep movsd dword ptr es:[edi], dword ptr [esi]
100049c5  call dword ptr [0x1001a094]
100049cb  mov esi, dword ptr [esp + 0x18]
100049cf  add esp, 4
100049d2  mov eax, dword ptr [esi + 0x3a]
100049d5  test ah, 0x40
100049d8  je 0x100049e4
100049da  or dword ptr [ebx + 0x84], 0x800000
100049e4  xor eax, eax
100049e6  pop edi
100049e7  pop esi
100049e8  pop ebp
100049e9  pop ebx
100049ea  add esp, 0x28
100049ed  ret 
100049ee  pop edi
100049ef  pop esi
100049f0  pop ebp
100049f1  or eax, 0xffffffff
100049f4  pop ebx
100049f5  add esp, 0x28
100049f8  ret 
