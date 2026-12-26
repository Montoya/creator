1000a200  sub esp, 8
1000a203  mov eax, dword ptr [0x1001bc6c]
1000a208  push ebx
1000a209  xor ebx, ebx
1000a20b  cmp eax, ebx
1000a20d  mov dword ptr [esp + 8], ebx
1000a211  jle 0x1000a36d
1000a217  push edi
1000a218  push esi
1000a219  push ebp
1000a21a  xor eax, eax
1000a21c  lea ecx, [eax + eax*8]
1000a21f  lea edx, [eax + ecx*2]
1000a222  mov eax, dword ptr [0x1001bc5c]
1000a227  lea esi, [eax + edx*8]
1000a22a  cmp esi, ebx
1000a22c  je 0x1000a350
1000a232  mov cx, word ptr [esi]
1000a235  push ebx
1000a236  push ecx
1000a237  call 0x10001370
1000a23c  mov edx, dword ptr [eax + 0x3a]
1000a23f  add esp, 8
1000a242  and edx, 0x68
1000a245  cmp dl, 0x40
1000a248  jne 0x1000a350
1000a24e  mov ax, word ptr [esi]
1000a251  push ebx
1000a252  push eax
1000a253  call 0x10001370
1000a258  mov bp, word ptr [esi + 2]
1000a25c  add esp, 8
1000a25f  mov word ptr [esi + 2], bx
1000a263  mov dword ptr [0x1001bc78], ebx
1000a269  mov cx, word ptr [esi]
1000a26c  push 5
1000a26e  push ecx
1000a26f  call 0x10007900
1000a274  mov word ptr [esi + 2], bp
1000a278  mov eax, dword ptr [0x1001bc78]
1000a27d  add esp, 8
1000a280  cmp eax, ebx
1000a282  mov dword ptr [esp + 0x10], ebx
1000a286  jle 0x1000a350
1000a28c  xor esi, esi
1000a28e  push ebx
1000a28f  push ebp
1000a290  call 0x10001370
1000a295  mov edx, dword ptr [0x1001bc80]
1000a29b  add esp, 8
1000a29e  mov edi, eax
1000a2a0  mov ax, word ptr [edx + esi*4]
1000a2a4  push ebx
1000a2a5  push eax
1000a2a6  call 0x10001370
1000a2ab  add esp, 8
1000a2ae  cmp eax, ebx
1000a2b0  je 0x1000a337
1000a2b6  cmp edi, ebx
1000a2b8  je 0x1000a337
1000a2ba  mov ecx, dword ptr [eax + 0x10]
1000a2bd  mov edx, dword ptr [ecx + 0x3a]
1000a2c0  and edx, 7
1000a2c3  cmp dl, 6
1000a2c6  jne 0x1000a2dc
1000a2c8  cmp eax, edi
1000a2ca  je 0x1000a337
1000a2cc  mov eax, ecx
1000a2ce  mov ecx, dword ptr [eax + 0x10]
1000a2d1  mov edx, dword ptr [ecx + 0x3a]
1000a2d4  and edx, 7
1000a2d7  cmp dl, 6
1000a2da  je 0x1000a2c8
1000a2dc  cmp eax, edi
1000a2de  je 0x1000a337
1000a2e0  cmp dword ptr [eax + 0x10], edi
1000a2e3  je 0x1000a337
1000a2e5  mov ecx, dword ptr [eax + 0x3a]
1000a2e8  and ecx, 0x1020
1000a2ee  cmp ecx, 0x1020
1000a2f4  je 0x1000a337
1000a2f6  mov ecx, dword ptr [0x1001bc58]
1000a2fc  xor edx, edx
1000a2fe  mov dx, word ptr [eax + 6]
1000a302  mov ecx, dword ptr [ecx + edx*4]
1000a305  cmp ecx, ebx
1000a307  je 0x1000a30d
1000a309  mov word ptr [ecx + 2], bp
1000a30d  mov esi, dword ptr [eax + 0x10]
1000a310  push edi
1000a311  push eax
1000a312  call 0x10009c60
1000a317  mov eax, dword ptr [esi + 8]
1000a31a  add esp, 8
1000a31d  cmp eax, ebx
1000a31f  jne 0x1000a337
1000a321  mov dx, word ptr [esi + 6]
1000a325  push edx
1000a326  call 0x10001430
1000a32b  add esp, 4
1000a32e  push ebx
1000a32f  call 0x10001240
1000a334  add esp, 4
1000a337  mov eax, dword ptr [esp + 0x10]
1000a33b  inc eax
1000a33c  movsx esi, ax
1000a33f  mov dword ptr [esp + 0x10], eax
1000a343  mov eax, dword ptr [0x1001bc78]
1000a348  cmp esi, eax
1000a34a  jl 0x1000a28e
1000a350  mov eax, dword ptr [esp + 0x14]
1000a354  mov ecx, dword ptr [0x1001bc6c]
1000a35a  inc eax
1000a35b  mov dword ptr [esp + 0x14], eax
1000a35f  movsx eax, ax
1000a362  cmp eax, ecx
1000a364  jl 0x1000a21c
1000a36a  pop ebp
1000a36b  pop esi
1000a36c  pop edi
1000a36d  pop ebx
1000a36e  add esp, 8
1000a371  ret 
