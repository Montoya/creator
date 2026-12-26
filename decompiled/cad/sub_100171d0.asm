100171d0  mov eax, dword ptr [esp + 4]
100171d4  sub esp, 0x80
100171da  push ebx
100171db  push ebp
100171dc  push esi
100171dd  push edi
100171de  push 0x1001bb08
100171e3  push eax
100171e4  call dword ptr [0x1001a068]
100171ea  mov edi, eax
100171ec  add esp, 8
100171ef  test edi, edi
100171f1  je 0x10017451
100171f7  mov ebp, dword ptr [0x1001a06c]
100171fd  push edi
100171fe  push 0x2c
10017200  lea ecx, [esp + 0x34]
10017204  push 1
10017206  push ecx
10017207  call ebp
10017209  mov esi, dword ptr [0x1001a060]
1001720f  add esp, 0x10
10017212  lea edx, [esp + 0x2c]
10017216  push 4
10017218  push 0x1001bbd4
1001721d  push edx
1001721e  call esi
10017220  add esp, 0xc
10017223  test eax, eax
10017225  jne 0x10017240
10017227  push 8
10017229  lea eax, [esp + 0x38]
1001722d  push 0x1001bbc8
10017232  push eax
10017233  call esi
10017235  add esp, 0xc
10017238  test eax, eax
1001723a  jne 0x10017447
10017240  mov esi, dword ptr [0x1001a064]
10017246  push 0
10017248  push 0xc
1001724a  push edi
1001724b  call esi
1001724d  add esp, 0xc
10017250  lea ecx, [esp + 0x10]
10017254  push edi
10017255  push 4
10017257  push 1
10017259  push ecx
1001725a  call ebp
1001725c  mov eax, dword ptr [esp + 0x20]
10017260  mov ebx, 0x61746164
10017265  add esp, 0x10
10017268  cmp eax, ebx
1001726a  je 0x1001729f
1001726c  push edi
1001726d  push 4
1001726f  lea edx, [esp + 0x18]
10017273  push 1
10017275  push edx
10017276  call ebp
10017278  mov eax, dword ptr [esp + 0x20]
1001727c  add esp, 0x10
1001727f  push 1
10017281  push eax
10017282  push edi
10017283  call esi
10017285  add esp, 0xc
10017288  lea ecx, [esp + 0x10]
1001728c  push edi
1001728d  push 4
1001728f  push 1
10017291  push ecx
10017292  call ebp
10017294  mov eax, dword ptr [esp + 0x20]
10017298  add esp, 0x10
1001729b  cmp eax, ebx
1001729d  jne 0x1001726c
1001729f  push edi
100172a0  push 4
100172a2  lea edx, [esp + 0x18]
100172a6  push 1
100172a8  push edx
100172a9  call ebp
100172ab  mov ax, word ptr [esp + 0x5e]
100172b0  add esp, 0x10
100172b3  cmp ax, 8
100172b7  jne 0x100172d4
100172b9  mov ax, word ptr [esp + 0x4c]
100172be  cmp ax, 1
100172c2  jle 0x100172f3
100172c4  movsx ecx, ax
100172c7  mov eax, dword ptr [esp + 0x10]
100172cb  cdq 
100172cc  idiv ecx
100172ce  mov dword ptr [esp + 0x10], eax
100172d2  jmp 0x100172f7
100172d4  cmp ax, 0x10
100172d8  jne 0x10017447
100172de  mov edx, dword ptr [esp + 0x10]
100172e2  movsx ecx, word ptr [esp + 0x4c]
100172e7  lea eax, [edx + edx]
100172ea  cdq 
100172eb  idiv ecx
100172ed  mov dword ptr [esp + 0x10], eax
100172f1  jmp 0x100172f7
100172f3  mov eax, dword ptr [esp + 0x10]
100172f7  cmp eax, 0x19000
100172fc  jle 0x10017307
100172fe  mov eax, 0x19000
10017303  mov dword ptr [esp + 0x10], eax
10017307  add eax, 0xd
1001730a  push eax
1001730b  call 0x10001100
10017310  mov esi, eax
10017312  add esp, 4
10017315  test esi, esi
10017317  mov dword ptr [esp + 0x14], esi
1001731b  je 0x10017451
10017321  mov edx, dword ptr [esp + 0x10]
10017325  add edx, 0xc
10017328  mov dword ptr [esi + 2], edx
1001732b  mov eax, dword ptr [esp + 0x44]
1001732f  cmp eax, 0x2b11
10017334  je 0x10017350
10017336  cmp eax, 0x5622
1001733b  je 0x1001734a
1001733d  cmp eax, 0xac44
10017342  jne 0x10017350
10017344  mov byte ptr [esi + 6], 0x28
10017348  jmp 0x10017354
1001734a  mov byte ptr [esi + 6], 0x34
1001734e  jmp 0x10017354
10017350  mov byte ptr [esi + 6], 0x40
10017354  mov dword ptr [esi + 8], 3
1001735b  cmp word ptr [esp + 0x4e], 8
10017361  jne 0x100173c8
10017363  xor ebx, ebx
10017365  mov word ptr [esi], bx
10017368  mov eax, dword ptr [esp + 0x10]
1001736c  test eax, eax
1001736e  jle 0x10017430
10017374  movsx eax, word ptr [esp + 0x4c]
10017379  push edi
1001737a  push eax
1001737b  lea ecx, [esp + 0x20]
1001737f  push 1
10017381  push ecx
10017382  call ebp
10017384  movsx esi, word ptr [esp + 0x5c]
10017389  add esp, 0x10
1001738c  xor eax, eax
1001738e  xor edx, edx
10017390  test esi, esi
10017392  jle 0x100173ab
10017394  xor ecx, ecx
10017396  movzx cx, byte ptr [esp + ecx + 0x18]
1001739c  add eax, ecx
1001739e  inc edx
1001739f  mov ecx, edx
100173a1  and ecx, 0xffff
100173a7  cmp ecx, esi
100173a9  jl 0x10017396
100173ab  and eax, 0xffff
100173b0  cdq 
100173b1  idiv esi
100173b3  mov edx, dword ptr [esp + 0x14]
100173b7  xor al, 0x80
100173b9  mov byte ptr [ebx + edx + 0xc], al
100173bd  mov eax, dword ptr [esp + 0x10]
100173c1  inc ebx
100173c2  cmp ebx, eax
100173c4  jl 0x10017374
100173c6  jmp 0x1001742c
100173c8  mov word ptr [esi], 1
100173cd  mov eax, dword ptr [esp + 0x10]
100173d1  xor ebx, ebx
100173d3  test eax, eax
100173d5  jle 0x10017430
100173d7  movsx eax, word ptr [esp + 0x4c]
100173dc  push edi
100173dd  push eax
100173de  lea ecx, [esp + 0x20]
100173e2  push 1
100173e4  push ecx
100173e5  call ebp
100173e7  movsx eax, word ptr [esp + 0x5c]
100173ec  cdq 
100173ed  sub eax, edx
100173ef  add esp, 0x10
100173f2  mov ecx, eax
100173f4  xor esi, esi
100173f6  sar ecx, 1
100173f8  test ecx, ecx
100173fa  jle 0x10017413
100173fc  lea eax, [esp + 0x18]
10017400  mov edx, ecx
10017402  movsx ebp, word ptr [eax]
10017405  add esi, ebp
10017407  add eax, 2
1001740a  dec edx
1001740b  jne 0x10017402
1001740d  mov ebp, dword ptr [0x1001a06c]
10017413  mov eax, esi
10017415  add ebx, 2
10017418  cdq 
10017419  idiv ecx
1001741b  mov edx, dword ptr [esp + 0x14]
1001741f  mov word ptr [ebx + edx + 0xa], ax
10017424  mov eax, dword ptr [esp + 0x10]
10017428  cmp ebx, eax
1001742a  jl 0x100173d7
1001742c  mov esi, dword ptr [esp + 0x14]
10017430  push edi
10017431  call dword ptr [0x1001a070]
10017437  add esp, 4
1001743a  mov eax, esi
1001743c  pop edi
1001743d  pop esi
1001743e  pop ebp
1001743f  pop ebx
10017440  add esp, 0x80
10017446  ret 
10017447  push edi
10017448  call dword ptr [0x1001a070]
1001744e  add esp, 4
10017451  pop edi
10017452  pop esi
10017453  pop ebp
10017454  xor eax, eax
10017456  pop ebx
10017457  add esp, 0x80
1001745d  ret 
