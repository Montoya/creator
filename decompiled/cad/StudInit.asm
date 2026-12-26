10017700  push ecx
10017701  push ebx
10017702  push ebp
10017703  push esi
10017704  push edi
10017705  mov dword ptr [0x1001bbf0], 1
1001770f  call 0x100176d0
10017714  push 0x43
10017716  call 0x100013d0
1001771b  add esp, 4
1001771e  mov ebx, eax
10017720  push 0x46
10017722  call 0x100013d0
10017727  add esp, 4
1001772a  xor ebp, ebp
1001772c  mov edi, eax
1001772e  push ebp
1001772f  call 0x10001240
10017734  add esp, 4
10017737  lea ecx, [eax + eax + 1]
1001773b  cmp eax, ebp
1001773d  mov dword ptr [0x1003b9c8], eax
10017742  mov dword ptr [0x1003b9cc], ecx
10017748  je 0x1001779b
1001774a  cmp edi, ebp
1001774c  je 0x1001779b
1001774e  cmp ebx, ebp
10017750  je 0x1001779b
10017752  mov esi, dword ptr [0x1001a088]
10017758  add ecx, eax
1001775a  shl ecx, 2
1001775d  push ecx
1001775e  call esi
10017760  add esp, 4
10017763  cmp eax, ebp
10017765  mov dword ptr [0x1003b9d0], eax
1001776a  je 0x1001779b
1001776c  mov eax, dword ptr [0x1001bbdc]
10017771  lea eax, [eax + eax*2]
10017774  shl eax, 1
10017776  push eax
10017777  call esi
10017779  add esp, 4
1001777c  cmp eax, ebp
1001777e  mov dword ptr [0x1003b9d4], eax
10017783  jne 0x100177b2
10017785  mov ecx, dword ptr [0x1003b9d0]
1001778b  push ecx
1001778c  call dword ptr [0x1001a094]
10017792  add esp, 4
10017795  mov dword ptr [0x1003b9d0], ebp
1001779b  push -1
1001779d  push ebp
1001779e  call 0x10001220
100177a3  add esp, 8
100177a6  mov dword ptr [0x1001bbf0], ebp
100177ac  pop edi
100177ad  pop esi
100177ae  pop ebp
100177af  pop ebx
100177b0  pop ecx
100177b1  ret 
100177b2  mov edx, dword ptr [0x1001bbdc]
100177b8  mov ecx, dword ptr [0x1003b9cc]
100177be  xor esi, esi
100177c0  cmp ecx, ebp
100177c2  lea eax, [eax + edx*2]
100177c5  mov dword ptr [0x1003b9d8], eax
100177ca  jle 0x100177fa
100177cc  mov cx, word ptr [edi + esi*2]
100177d0  push ebp
100177d1  push ecx
100177d2  call 0x10001370
100177d7  add esp, 8
100177da  cmp eax, ebp
100177dc  je 0x1001792f
100177e2  mov dx, word ptr [eax + 0x36]
100177e6  mov eax, dword ptr [0x1003b9d0]
100177eb  mov word ptr [eax + esi*2], dx
100177ef  mov ecx, dword ptr [0x1003b9cc]
100177f5  inc esi
100177f6  cmp esi, ecx
100177f8  jl 0x100177cc
100177fa  mov eax, dword ptr [0x1003b9d0]
100177ff  lea edx, [eax + ecx*2]
10017802  mov dword ptr [0x1003b9c4], edx
10017808  lea eax, [edx + ecx*2]
1001780b  mov dword ptr [0x1003b9c0], eax
10017810  xor eax, eax
10017812  cmp ecx, ebp
10017814  jle 0x10017831
10017816  jmp 0x1001781e
10017818  mov edx, dword ptr [0x1003b9c4]
1001781e  mov cx, word ptr [edi + eax*2]
10017822  mov word ptr [edx + eax*2], cx
10017826  mov ecx, dword ptr [0x1003b9cc]
1001782c  inc eax
1001782d  cmp eax, ecx
1001782f  jl 0x10017818
10017831  mov ecx, dword ptr [0x1003b9c8]
10017837  xor eax, eax
10017839  cmp ecx, ebp
1001783b  jle 0x10017862
1001783d  mov ecx, dword ptr [ebx + eax*4]
10017840  mov edx, ecx
10017842  imul edx, ecx
10017845  mov ecx, dword ptr [0x1003b9c0]
1001784b  mov dword ptr [esp + 0x10], edx
1001784f  fild dword ptr [esp + 0x10]
10017853  inc eax
10017854  fstp dword ptr [ecx + eax*4 - 4]
10017858  mov ecx, dword ptr [0x1003b9c8]
1001785e  cmp eax, ecx
10017860  jl 0x1001783d
10017862  fild dword ptr [ebx + ecx*4 - 4]
10017866  mov dword ptr [0x1003b9dc], ebp
1001786c  xor ebx, ebx
1001786e  fstp dword ptr [0x1003ba18]
10017874  jmp 0x10017878
10017876  xor ebp, ebp
10017878  push ebp
10017879  push ebx
1001787a  call 0x10001370
1001787f  add esp, 8
10017882  cmp eax, ebp
10017884  je 0x100178ee
10017886  mov edx, dword ptr [0x1003b9cc]
1001788c  xor ecx, ecx
1001788e  cmp edx, ebp
10017890  jle 0x100178ad
10017892  mov esi, dword ptr [0x1003b9c4]
10017898  xor edi, edi
1001789a  mov di, word ptr [eax + 6]
1001789e  movsx ebp, word ptr [esi]
100178a1  cmp edi, ebp
100178a3  je 0x100178ad
100178a5  inc ecx
100178a6  add esi, 2
100178a9  cmp ecx, edx
100178ab  jl 0x1001789e
100178ad  cmp ecx, edx
100178af  jne 0x100178ee
100178b1  xor ecx, ecx
100178b3  test edx, edx
100178b5  jle 0x100178ee
100178b7  mov di, word ptr [eax + 0x36]
100178bb  mov esi, dword ptr [0x1003b9d0]
100178c1  cmp di, word ptr [esi]
100178c4  je 0x100178d0
100178c6  inc ecx
100178c7  add esi, 2
100178ca  cmp ecx, edx
100178cc  jl 0x100178c1
100178ce  jmp 0x100178ee
100178d0  mov dx, word ptr [eax + 6]
100178d4  mov eax, dword ptr [0x1003b9dc]
100178d9  mov ecx, dword ptr [0x1003b9d4]
100178df  mov word ptr [ecx + eax*2], dx
100178e3  mov eax, dword ptr [0x1003b9dc]
100178e8  inc eax
100178e9  mov dword ptr [0x1003b9dc], eax
100178ee  mov eax, dword ptr [0x1003b9dc]
100178f3  mov ecx, dword ptr [0x1001bbdc]
100178f9  cmp eax, ecx
100178fb  jge 0x1001790a
100178fd  inc ebx
100178fe  cmp ebx, 0x7fbc
10017904  jl 0x10017876
1001790a  push eax
1001790b  push 0
1001790d  mov dword ptr [0x1003b9e0], 1
10017917  call 0x10001220
1001791c  add esp, 8
1001791f  mov dword ptr [0x1001bbf0], 0
10017929  pop edi
1001792a  pop esi
1001792b  pop ebp
1001792c  pop ebx
1001792d  pop ecx
1001792e  ret 
1001792f  mov ecx, dword ptr [0x1003b9d0]
10017935  mov esi, dword ptr [0x1001a094]
1001793b  push ecx
1001793c  call esi
1001793e  mov edx, dword ptr [0x1003b9d4]
10017944  add esp, 4
10017947  push edx
10017948  call esi
1001794a  add esp, 4
1001794d  mov dword ptr [0x1003b9d0], ebp
10017953  mov dword ptr [0x1003b9d4], ebp
10017959  jmp 0x1001779b
