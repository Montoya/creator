10004080  sub esp, 0x18
10004083  push ebx
10004084  push ebp
10004085  push esi
10004086  push edi
10004087  push 0
10004089  mov dword ptr [0x1001bbf0], 1
10004093  call 0x10001240
10004098  add esp, 4
1000409b  mov ebx, eax
1000409d  push 0
1000409f  call 0x10001240
100040a4  add esp, 4
100040a7  mov esi, eax
100040a9  push 0
100040ab  call 0x10001240
100040b0  add esp, 4
100040b3  mov dword ptr [esp + 0x1c], eax
100040b7  push 0
100040b9  call 0x10001240
100040be  add esp, 4
100040c1  mov edi, eax
100040c3  push 1
100040c5  call 0x10001240
100040ca  add esp, 4
100040cd  push 0x20
100040cf  push eax
100040d0  call 0x10001370
100040d5  mov ebp, eax
100040d7  add esp, 8
100040da  test ebp, ebp
100040dc  je 0x1000423b
100040e2  movsx edi, di
100040e5  mov eax, edi
100040e7  lea ecx, [ebp + 8]
100040ea  movsx esi, si
100040ed  cdq 
100040ee  idiv esi
100040f0  mov dword ptr [esp + 0x14], esi
100040f4  fild dword ptr [esp + 0x14]
100040f8  movsx eax, bx
100040fb  fstp dword ptr [esp + 0x10]
100040ff  mov dword ptr [esp + 0x14], edx
10004103  fild dword ptr [esp + 0x14]
10004107  mov dword ptr [esp + 0x14], eax
1000410b  mov eax, edi
1000410d  cdq 
1000410e  fdiv dword ptr [esp + 0x10]
10004112  idiv esi
10004114  xor esi, esi
10004116  cmp word ptr [ebp + 4], si
1000411a  fstp dword ptr [esp + 0x20]
1000411e  fild dword ptr [esp + 0x14]
10004122  fstp dword ptr [esp + 0x14]
10004126  mov dword ptr [esp + 0x18], eax
1000412a  fild dword ptr [esp + 0x18]
1000412e  fdiv dword ptr [esp + 0x14]
10004132  fstp dword ptr [esp + 0x18]
10004136  jbe 0x10004231
1000413c  mov dx, word ptr [esp + 0x1c]
10004141  cmp word ptr [ecx + 4], dx
10004145  jne 0x10004215
1000414b  fld dword ptr [0x1001a100]
10004151  fcomp dword ptr [ecx + 0x14]
10004154  fld dword ptr [0x1001a100]
1000415a  fld dword ptr [0x1001a100]
10004160  fnstsw ax
10004162  test ah, 0x41
10004165  je 0x10004185
10004167  fld dword ptr [0x1001a104]
1000416d  fdiv dword ptr [esp + 0x10]
10004171  fxch st(1)
10004173  fadd st(1)
10004175  fxch st(1)
10004177  fld st(1)
10004179  fcomp dword ptr [ecx + 0x14]
1000417c  fnstsw ax
1000417e  test ah, 0x41
10004181  jne 0x10004171
10004183  fstp st(0)
10004185  fld dword ptr [0x1001a104]
1000418b  fdiv dword ptr [esp + 0x10]
1000418f  fld dword ptr [0x1001a100]
10004195  fcomp dword ptr [ecx + 0x18]
10004198  fsubr st(1)
1000419a  fnstsw ax
1000419c  fstp dword ptr [esp + 0x24]
100041a0  test ah, 0x41
100041a3  fstp st(0)
100041a5  je 0x100041c5
100041a7  fld dword ptr [0x1001a104]
100041ad  fdiv dword ptr [esp + 0x14]
100041b1  fxch st(1)
100041b3  fadd st(1)
100041b5  fxch st(1)
100041b7  fld st(1)
100041b9  fcomp dword ptr [ecx + 0x18]
100041bc  fnstsw ax
100041be  test ah, 0x41
100041c1  jne 0x100041b1
100041c3  fstp st(0)
100041c5  fld dword ptr [0x1001a104]
100041cb  fdiv dword ptr [esp + 0x14]
100041cf  xor edx, edx
100041d1  cmp word ptr [ecx + 2], dx
100041d5  fsubp st(1)
100041d7  jbe 0x10004213
100041d9  fld dword ptr [esp + 0x18]
100041dd  fld dword ptr [esp + 0x20]
100041e1  fsub dword ptr [esp + 0x24]
100041e5  fxch st(1)
100041e7  fsub st(2)
100041e9  fxch st(1)
100041eb  xor eax, eax
100041ed  fstp st(2)
100041ef  fld st(1)
100041f1  fadd dword ptr [ecx + eax*8 + 0x14]
100041f5  inc edx
100041f6  xor edi, edi
100041f8  fstp dword ptr [ecx + eax*8 + 0x14]
100041fc  lea eax, [ecx + eax*8 + 0x18]
10004200  fld st(0)
10004202  fadd dword ptr [eax]
10004204  fstp dword ptr [eax]
10004206  mov di, word ptr [ecx + 2]
1000420a  movsx eax, dx
1000420d  cmp eax, edi
1000420f  jl 0x100041ef
10004211  fstp st(0)
10004213  fstp st(0)
10004215  xor eax, eax
10004217  inc esi
10004218  mov ax, word ptr [ecx + 2]
1000421c  movsx edx, si
1000421f  lea ecx, [ecx + eax*8 + 0x14]
10004223  xor eax, eax
10004225  mov ax, word ptr [ebp + 4]
10004229  cmp edx, eax
1000422b  jl 0x1000413c
10004231  mov dword ptr [0x1001bbf0], 0
1000423b  pop edi
1000423c  pop esi
1000423d  pop ebp
1000423e  pop ebx
1000423f  add esp, 0x18
10004242  ret 
