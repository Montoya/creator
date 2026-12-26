10005060  sub esp, 8
10005063  push ebx
10005064  push ebp
10005065  push esi
10005066  push edi
10005067  mov edi, dword ptr [esp + 0x1c]
1000506b  cmp di, 0x7fbc
10005070  jae 0x100052f2
10005076  push 0
10005078  push edi
10005079  call 0x10001370
1000507e  mov ebx, eax
10005080  add esp, 8
10005083  test ebx, ebx
10005085  mov dword ptr [esp + 0x10], ebx
10005089  je 0x100052f2
1000508f  mov eax, dword ptr [0x1001bc58]
10005094  test eax, eax
10005096  je 0x100052f2
1000509c  mov ecx, edi
1000509e  and ecx, 0xffff
100050a4  mov esi, dword ptr [eax + ecx*4]
100050a7  test esi, esi
100050a9  je 0x100052f2
100050af  mov eax, dword ptr [esp + 0x20]
100050b3  test eax, eax
100050b5  jg 0x100050c2
100050b7  mov eax, dword ptr [esi + 0xc]
100050ba  pop edi
100050bb  pop esi
100050bc  pop ebp
100050bd  pop ebx
100050be  add esp, 8
100050c1  ret 
100050c2  mov dword ptr [esp + 0x20], eax
100050c6  jmp 0x100050cc
100050c8  mov edi, dword ptr [esp + 0x1c]
100050cc  mov edx, dword ptr [esi + 0xc]
100050cf  inc edx
100050d0  and edx, 3
100050d3  mov dword ptr [esi + 0xc], edx
100050d6  mov eax, dword ptr [ebx + 8]
100050d9  test eax, eax
100050db  je 0x100050e9
100050dd  add eax, ebx
100050df  push esi
100050e0  push eax
100050e1  call 0x10007420
100050e6  add esp, 8
100050e9  push 0x14
100050eb  push edi
100050ec  call 0x10001370
100050f1  add esp, 8
100050f4  mov dword ptr [esp + 0x14], eax
100050f8  test eax, eax
100050fa  je 0x10005148
100050fc  xor ebp, ebp
100050fe  lea ecx, [eax + 6]
10005101  cmp word ptr [eax + 4], bp
10005105  jbe 0x10005148
10005107  mov edx, dword ptr [esi + 0x30]
1000510a  mov edi, dword ptr [ecx + 8]
1000510d  sub edx, dword ptr [ecx + 0x14]
10005110  mov eax, dword ptr [ecx]
10005112  mov ebx, dword ptr [ecx + 0xc]
10005115  mov dword ptr [ecx + 0x20], eax
10005118  sub edx, edi
1000511a  mov dword ptr [ecx + 8], eax
1000511d  mov eax, dword ptr [esp + 0x14]
10005121  mov dword ptr [ecx + 0x24], edx
10005124  mov dword ptr [ecx + 0xc], edx
10005127  mov dword ptr [ecx + 0x2c], ebx
1000512a  mov dword ptr [ecx + 0x14], ebx
1000512d  mov dword ptr [ecx + 0x18], edi
10005130  mov dword ptr [ecx], edi
10005132  xor edx, edx
10005134  mov dx, word ptr [eax + 4]
10005138  add ecx, 0x30
1000513b  inc ebp
1000513c  cmp ebp, edx
1000513e  jl 0x10005107
10005140  mov ebx, dword ptr [esp + 0x10]
10005144  mov edi, dword ptr [esp + 0x1c]
10005148  push 3
1000514a  push edi
1000514b  call 0x10001370
10005150  add esp, 8
10005153  test eax, eax
10005155  je 0x1000518e
10005157  mov edx, dword ptr [esi + 0x30]
1000515a  mov edi, dword ptr [eax + 0x1a]
1000515d  mov ecx, dword ptr [eax + 0x12]
10005160  sub edx, edi
10005162  mov dword ptr [eax + 0x12], edx
10005165  mov dx, word ptr [eax + 8]
10005169  mov dword ptr [eax + 0x1a], ecx
1000516c  movsx ecx, word ptr [eax + 4]
10005170  neg dx
10005173  mov word ptr [eax + 4], dx
10005177  mov dx, word ptr [eax + 0xe]
1000517b  mov word ptr [eax + 8], cx
1000517f  movsx ecx, word ptr [eax + 0xa]
10005183  neg dx
10005186  mov word ptr [eax + 0xa], dx
1000518a  mov word ptr [eax + 0xe], cx
1000518e  mov ecx, dword ptr [esi + 0x80]
10005194  test ecx, ecx
10005196  je 0x100051db
10005198  mov eax, dword ptr [esi + 0x7c]
1000519b  add ecx, 4
1000519e  xor ebp, ebp
100051a0  test eax, eax
100051a2  jle 0x100051db
100051a4  mov edi, dword ptr [ecx + 4]
100051a7  xor edx, edx
100051a9  test edi, edi
100051ab  lea eax, [ecx + 0x10]
100051ae  jle 0x100051cc
100051b0  mov ebx, dword ptr [esi + 0x30]
100051b3  mov edi, dword ptr [eax]
100051b5  sub ebx, dword ptr [eax + 8]
100051b8  mov dword ptr [eax + 8], edi
100051bb  mov dword ptr [eax], ebx
100051bd  mov edi, dword ptr [ecx + 4]
100051c0  add eax, 0xc
100051c3  inc edx
100051c4  cmp edx, edi
100051c6  jl 0x100051b0
100051c8  mov ebx, dword ptr [esp + 0x10]
100051cc  mov eax, dword ptr [ecx]
100051ce  mov edx, dword ptr [esi + 0x7c]
100051d1  add ecx, eax
100051d3  inc ebp
100051d4  movsx eax, bp
100051d7  cmp eax, edx
100051d9  jl 0x100051a4
100051db  mov eax, dword ptr [esi + 0x4c]
100051de  mov edi, dword ptr [esi + 0x64]
100051e1  xor ebp, ebp
100051e3  test eax, eax
100051e5  jle 0x100051fe
100051e7  mov eax, edi
100051e9  push esi
100051ea  push eax
100051eb  add edi, 0x20
100051ee  call 0x100078c0
100051f3  mov eax, dword ptr [esi + 0x4c]
100051f6  add esp, 8
100051f9  inc ebp
100051fa  cmp ebp, eax
100051fc  jl 0x100051e7
100051fe  mov eax, dword ptr [esi + 0x50]
10005201  mov edi, dword ptr [esi + 0x68]
10005204  xor ebp, ebp
10005206  test eax, eax
10005208  jle 0x10005221
1000520a  mov eax, edi
1000520c  push esi
1000520d  push eax
1000520e  add edi, 0x20
10005211  call 0x100078c0
10005216  mov eax, dword ptr [esi + 0x50]
10005219  add esp, 8
1000521c  inc ebp
1000521d  cmp ebp, eax
1000521f  jl 0x1000520a
10005221  mov eax, dword ptr [esi + 0x54]
10005224  mov edi, dword ptr [esi + 0x6c]
10005227  xor ebp, ebp
10005229  test eax, eax
1000522b  jle 0x10005244
1000522d  mov eax, edi
1000522f  push esi
10005230  push eax
10005231  add edi, 0x20
10005234  call 0x100078c0
10005239  mov eax, dword ptr [esi + 0x54]
1000523c  add esp, 8
1000523f  inc ebp
10005240  cmp ebp, eax
10005242  jl 0x1000522d
10005244  mov eax, dword ptr [esi + 0x58]
10005247  mov edi, dword ptr [esi + 0x70]
1000524a  xor ebp, ebp
1000524c  test eax, eax
1000524e  jle 0x10005267
10005250  mov eax, edi
10005252  push esi
10005253  push eax
10005254  add edi, 0x20
10005257  call 0x100078c0
1000525c  mov eax, dword ptr [esi + 0x58]
1000525f  add esp, 8
10005262  inc ebp
10005263  cmp ebp, eax
10005265  jl 0x10005250
10005267  mov eax, dword ptr [esi + 0x94]
1000526d  test eax, eax
1000526f  je 0x100052aa
10005271  mov cx, word ptr [eax]
10005274  add eax, 2
10005277  and ecx, 0xffff
1000527d  jle 0x100052aa
1000527f  mov edx, ecx
10005281  mov cx, word ptr [eax + 2]
10005285  add eax, 4
10005288  and ecx, 0xffff
1000528e  jle 0x100052a7
10005290  xor edi, edi
10005292  mov di, word ptr [eax]
10005295  add eax, 4
10005298  dec ecx
10005299  mov di, word ptr [edi*2 + 0x1001b840]
100052a1  mov word ptr [eax - 4], di
100052a5  jne 0x10005290
100052a7  dec edx
100052a8  jne 0x10005281
100052aa  mov ecx, dword ptr [ebx + 0x22]
100052ad  mov dword ptr [esi + 0x28], ecx
100052b0  mov edx, dword ptr [ebx + 0x1a]
100052b3  mov eax, ecx
100052b5  mov dword ptr [esi + 0x30], edx
100052b8  mov dword ptr [ebx + 0x1a], eax
100052bb  mov ecx, dword ptr [esi + 0x30]
100052be  cdq 
100052bf  mov dword ptr [ebx + 0x22], ecx
100052c2  idiv dword ptr [0x1001b6d0]
100052c8  mov dword ptr [esi + 0x34], eax
100052cb  mov eax, dword ptr [ebx + 0x22]
100052ce  cdq 
100052cf  idiv dword ptr [0x1001b6d0]
100052d5  mov dword ptr [esi + 0x3c], eax
100052d8  mov eax, dword ptr [esp + 0x20]
100052dc  dec eax
100052dd  mov dword ptr [esp + 0x20], eax
100052e1  jne 0x100050c8
100052e7  mov eax, dword ptr [esi + 0xc]
100052ea  pop edi
100052eb  pop esi
100052ec  pop ebp
100052ed  pop ebx
100052ee  add esp, 8
100052f1  ret 
100052f2  pop edi
100052f3  pop esi
100052f4  pop ebp
100052f5  or eax, 0xffffffff
100052f8  pop ebx
100052f9  add esp, 8
100052fc  ret 
