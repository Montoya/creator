10008f90  push ebx
10008f91  push ebp
10008f92  mov ebp, dword ptr [0x1001bc78]
10008f98  push esi
10008f99  test ebp, ebp
10008f9b  push edi
10008f9c  jg 0x10008fa6
10008f9e  xor ax, ax
10008fa1  pop edi
10008fa2  pop esi
10008fa3  pop ebp
10008fa4  pop ebx
10008fa5  ret 
10008fa6  mov eax, dword ptr [0x1001bc80]
10008fab  mov edx, dword ptr [0x1001bc58]
10008fb1  mov ecx, dword ptr [eax]
10008fb3  mov eax, dword ptr [edx + ecx*4]
10008fb6  test eax, eax
10008fb8  je 0x100090f8
10008fbe  mov di, word ptr [eax + 2]
10008fc2  lea esi, [eax + 2]
10008fc5  test di, di
10008fc8  je 0x100090f8
10008fce  push edi
10008fcf  call 0x10008f30
10008fd4  mov ebp, dword ptr [0x1001bc78]
10008fda  mov ebx, eax
10008fdc  add esp, 4
10008fdf  cmp ebx, ebp
10008fe1  jge 0x1000903b
10008fe3  mov eax, dword ptr [esp + 0x14]
10008fe7  test eax, eax
10008fe9  je 0x10009006
10008feb  push 0
10008fed  push edi
10008fee  call 0x10001370
10008ff3  mov eax, dword ptr [eax + 0x3a]
10008ff6  mov ebp, dword ptr [0x1001bc78]
10008ffc  and eax, 7
10008fff  add esp, 8
10009002  cmp al, 6
10009004  jne 0x1000903b
10009006  mov edx, dword ptr [0x1001bc58]
1000900c  xor ecx, ecx
1000900e  mov cx, word ptr [esi]
10009011  mov eax, dword ptr [edx + ecx*4]
10009014  test eax, eax
10009016  je 0x10009041
10009018  lea esi, [eax + 2]
1000901b  mov ax, word ptr [eax + 2]
1000901f  test ax, ax
10009022  je 0x10009041
10009024  mov edi, eax
10009026  push edi
10009027  call 0x10008f30
1000902c  mov ebp, dword ptr [0x1001bc78]
10009032  mov ebx, eax
10009034  add esp, 4
10009037  cmp ebx, ebp
10009039  jl 0x10008fe3
1000903b  mov edx, dword ptr [0x1001bc58]
10009041  cmp ebx, ebp
10009043  jne 0x100090f8
10009049  mov eax, dword ptr [esp + 0x14]
1000904d  test eax, eax
1000904f  je 0x10009077
10009051  push 0
10009053  push edi
10009054  call 0x10001370
10009059  mov edx, dword ptr [eax + 0x3a]
1000905c  mov ebp, dword ptr [0x1001bc78]
10009062  and edx, 7
10009065  add esp, 8
10009068  cmp dl, 6
1000906b  jne 0x100090f8
10009071  mov edx, dword ptr [0x1001bc58]
10009077  xor ebx, ebx
10009079  test ebp, ebp
1000907b  jle 0x100090b8
1000907d  mov esi, dword ptr [0x1001bc80]
10009083  mov eax, dword ptr [esi]
10009085  mov ecx, dword ptr [edx + eax*4]
10009088  test ecx, ecx
1000908a  je 0x100090b8
1000908c  mov ax, word ptr [ecx + 2]
10009090  cmp ax, di
10009093  je 0x100090a6
10009095  test ax, ax
10009098  je 0x100090a6
1000909a  and eax, 0xffff
1000909f  mov ecx, dword ptr [edx + eax*4]
100090a2  test ecx, ecx
100090a4  jne 0x1000908c
100090a6  test ecx, ecx
100090a8  je 0x100090b8
100090aa  cmp word ptr [ecx + 2], di
100090ae  jne 0x100090b8
100090b0  inc ebx
100090b1  add esi, 4
100090b4  cmp ebx, ebp
100090b6  jl 0x10009083
100090b8  cmp ebx, ebp
100090ba  jne 0x100090f8
100090bc  push 0
100090be  push 0
100090c0  call 0x10001370
100090c5  mov esi, eax
100090c7  add esp, 8
100090ca  test esi, esi
100090cc  je 0x10009152
100090d2  push 0
100090d4  push edi
100090d5  call 0x10001370
100090da  add esp, 8
100090dd  test eax, eax
100090df  je 0x10009152
100090e1  cmp dword ptr [eax + 0x10], esi
100090e4  je 0x100090f0
100090e6  push esi
100090e7  push eax
100090e8  call 0x10009290
100090ed  add esp, 8
100090f0  mov ax, di
100090f3  pop edi
100090f4  pop esi
100090f5  pop ebp
100090f6  pop ebx
100090f7  ret 
100090f8  cmp ebp, 1
100090fb  jne 0x10009141
100090fd  mov eax, dword ptr [esp + 0x14]
10009101  test eax, eax
10009103  jne 0x10009141
10009105  mov ecx, dword ptr [0x1001bc80]
1000910b  push 0
1000910d  mov si, word ptr [ecx]
10009110  push esi
10009111  call 0x10001370
10009116  mov edi, eax
10009118  add esp, 8
1000911b  test edi, edi
1000911d  je 0x10009152
1000911f  push 0
10009121  push 0
10009123  call 0x10001370
10009128  add esp, 8
1000912b  test eax, eax
1000912d  je 0x10009152
1000912f  push eax
10009130  push edi
10009131  call 0x10009290
10009136  add esp, 8
10009139  mov ax, si
1000913c  pop edi
1000913d  pop esi
1000913e  pop ebp
1000913f  pop ebx
10009140  ret 
10009141  mov edx, dword ptr [esp + 0x14]
10009145  push edx
10009146  call 0x10008bc0
1000914b  add esp, 4
1000914e  test eax, eax
10009150  jne 0x1000915a
10009152  xor ax, ax
10009155  pop edi
10009156  pop esi
10009157  pop ebp
10009158  pop ebx
10009159  ret 
1000915a  mov ecx, dword ptr [eax + 0x3a]
1000915d  pop edi
1000915e  or ecx, 4
10009161  pop esi
10009162  mov dword ptr [eax + 0x3a], ecx
10009165  mov ax, word ptr [eax + 6]
10009169  pop ebp
1000916a  pop ebx
1000916b  ret 
