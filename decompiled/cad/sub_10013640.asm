10013640  sub esp, 8
10013643  push ebx
10013644  mov ebx, dword ptr [esp + 0x10]
10013648  push ebp
10013649  push esi
1001364a  push edi
1001364b  mov edi, dword ptr [esp + 0x20]
1001364f  cmp ebx, edi
10013651  je 0x1001382e
10013657  push edi
10013658  push ebx
10013659  call 0x10011640
1001365e  add esp, 8
10013661  test eax, eax
10013663  je 0x1001382e
10013669  mov bp, word ptr [edi + 6]
1001366d  test bp, bp
10013670  mov dword ptr [esp + 0x14], ebp
10013674  je 0x100136ab
10013676  mov eax, dword ptr [edi + 0x3a]
10013679  and eax, 7
1001367c  cmp al, 2
1001367e  je 0x100136ab
10013680  mov eax, dword ptr [edi + 8]
10013683  test eax, eax
10013685  je 0x100136ab
10013687  lea esi, [edi + eax]
1001368a  push esi
1001368b  push ebx
1001368c  call 0x10013640
10013691  add esp, 8
10013694  test eax, eax
10013696  jne 0x10013821
1001369c  mov eax, dword ptr [esi + 0xc]
1001369f  test eax, eax
100136a1  je 0x1001382e
100136a7  add esi, eax
100136a9  jmp 0x1001368a
100136ab  mov eax, dword ptr [ebx + 0x3a]
100136ae  and eax, 7
100136b1  cmp eax, 2
100136b4  je 0x100136ea
100136b6  mov ecx, dword ptr [ebx + 8]
100136b9  test ecx, ecx
100136bb  je 0x100136e1
100136bd  lea esi, [ebx + ecx]
100136c0  push edi
100136c1  push esi
100136c2  call 0x10013640
100136c7  add esp, 8
100136ca  test eax, eax
100136cc  jne 0x10013821
100136d2  mov eax, dword ptr [esi + 0xc]
100136d5  test eax, eax
100136d7  je 0x1001382e
100136dd  add esi, eax
100136df  jmp 0x100136c0
100136e1  cmp eax, 2
100136e4  jne 0x1001382e
100136ea  test bp, bp
100136ed  je 0x100136fe
100136ef  mov ecx, dword ptr [edi + 0x3a]
100136f2  and ecx, 7
100136f5  cmp cl, 2
100136f8  jne 0x1001382e
100136fe  cmp dword ptr [0x1001bc8c], 1
10013705  jne 0x1001380b
1001370b  mov edx, dword ptr [edi + 0x3a]
1001370e  mov ax, word ptr [ebx + 6]
10013712  and edx, 7
10013715  cmp dl, 2
10013718  jne 0x100137ed
1001371e  mov ecx, dword ptr [0x1001bc58]
10013724  movsx eax, ax
10013727  mov dword ptr [esp + 0x10], eax
1001372b  mov edx, dword ptr [ecx + eax*4]
1001372e  test edx, edx
10013730  je 0x1001378c
10013732  mov ebx, dword ptr [edx + 0x5c]
10013735  xor ecx, ecx
10013737  test ebx, ebx
10013739  jle 0x1001375d
1001373b  mov esi, dword ptr [edx + 0x74]
1001373e  xor eax, eax
10013740  movsx edi, bp
10013743  xor ebp, ebp
10013745  mov bp, word ptr [esi + eax*2]
10013749  cmp ebp, edi
1001374b  je 0x1001382e
10013751  inc ecx
10013752  movsx eax, cx
10013755  cmp eax, ebx
10013757  jl 0x10013743
10013759  mov ebp, dword ptr [esp + 0x14]
1001375d  mov edi, dword ptr [edx + 0x60]
10013760  xor ecx, ecx
10013762  test edi, edi
10013764  jle 0x10013784
10013766  mov edx, dword ptr [edx + 0x78]
10013769  xor eax, eax
1001376b  movsx esi, bp
1001376e  xor ebx, ebx
10013770  mov bx, word ptr [edx + eax*2]
10013774  cmp ebx, esi
10013776  je 0x1001382e
1001377c  inc ecx
1001377d  movsx eax, cx
10013780  cmp eax, edi
10013782  jl 0x1001376e
10013784  mov ebx, dword ptr [esp + 0x1c]
10013788  mov edi, dword ptr [esp + 0x20]
1001378c  mov eax, dword ptr [0x1001bc58]
10013791  movsx edx, bp
10013794  mov esi, dword ptr [eax + edx*4]
10013797  test esi, esi
10013799  je 0x1001380b
1001379b  mov edx, dword ptr [esi + 0x5c]
1001379e  xor ecx, ecx
100137a0  test edx, edx
100137a2  jle 0x100137c7
100137a4  mov edi, dword ptr [esi + 0x74]
100137a7  xor eax, eax
100137a9  xor ebx, ebx
100137ab  mov bx, word ptr [edi + eax*2]
100137af  mov eax, dword ptr [esp + 0x10]
100137b3  cmp ebx, eax
100137b5  je 0x1001382e
100137b7  inc ecx
100137b8  movsx eax, cx
100137bb  cmp eax, edx
100137bd  jl 0x100137a9
100137bf  mov ebx, dword ptr [esp + 0x1c]
100137c3  mov edi, dword ptr [esp + 0x20]
100137c7  mov edx, dword ptr [esi + 0x60]
100137ca  xor ecx, ecx
100137cc  test edx, edx
100137ce  jle 0x1001380b
100137d0  mov esi, dword ptr [esi + 0x78]
100137d3  xor eax, eax
100137d5  xor ebp, ebp
100137d7  mov bp, word ptr [esi + eax*2]
100137db  mov eax, dword ptr [esp + 0x10]
100137df  cmp ebp, eax
100137e1  je 0x1001382e
100137e3  inc ecx
100137e4  movsx eax, cx
100137e7  cmp eax, edx
100137e9  jl 0x100137d5
100137eb  jmp 0x1001380b
100137ed  test bp, bp
100137f0  jne 0x1001380b
100137f2  mov edx, dword ptr [0x1001bc58]
100137f8  movsx ecx, ax
100137fb  mov eax, dword ptr [edx + ecx*4]
100137fe  push eax
100137ff  call 0x100083c0
10013804  add esp, 4
10013807  test eax, eax
10013809  jne 0x1001382e
1001380b  mov cx, word ptr [ebx + 6]
1001380f  mov word ptr [0x1003b97c], cx
10013816  mov dx, word ptr [edi + 6]
1001381a  mov word ptr [0x1003b978], dx
10013821  mov eax, 1
10013826  pop edi
10013827  pop esi
10013828  pop ebp
10013829  pop ebx
1001382a  add esp, 8
1001382d  ret 
1001382e  pop edi
1001382f  pop esi
10013830  pop ebp
10013831  xor eax, eax
10013833  pop ebx
10013834  add esp, 8
10013837  ret 
