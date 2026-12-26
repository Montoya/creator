100084e0  sub esp, 0x10
100084e3  push ebx
100084e4  push ebp
100084e5  push esi
100084e6  push edi
100084e7  xor ebp, ebp
100084e9  push 0x40000000
100084ee  mov dword ptr [esp + 0x1c], ebp
100084f2  call 0x1000bca0
100084f7  add esp, 4
100084fa  mov ebx, 1
100084ff  mov dword ptr [esp + 0x10], ebp
10008503  jmp 0x10008509
10008505  mov ebx, dword ptr [esp + 0x1c]
10008509  mov ecx, dword ptr [0x1001bc78]
1000850f  xor eax, eax
10008511  cmp ecx, ebp
10008513  mov dword ptr [esp + 0x14], eax
10008517  jle 0x1000861f
1000851d  mov ecx, dword ptr [0x1001bc80]
10008523  mov edx, dword ptr [ecx + eax*4]
10008526  mov ecx, dword ptr [0x1001bc58]
1000852c  mov edi, dword ptr [ecx + edx*4]
1000852f  test edi, edi
10008531  je 0x1000860c
10008537  test byte ptr [edi + 0x84], 1
1000853e  jne 0x1000860c
10008544  mov eax, dword ptr [esp + 0x10]
10008548  test eax, eax
1000854a  jne 0x10008555
1000854c  push edi
1000854d  call 0x10009170
10008552  add esp, 4
10008555  mov edx, dword ptr [0x1001bc5c]
1000855b  mov eax, dword ptr [0x1001bc6c]
10008560  xor ebp, ebp
10008562  test eax, eax
10008564  lea esi, [edx - 0x98]
1000856a  jle 0x10008608
10008570  mov eax, dword ptr [esi + 0x11c]
10008576  add esi, 0x98
1000857c  test eax, 0x40000001
10008581  jne 0x100085fa
10008583  mov eax, dword ptr [esi + 0x40]
10008586  mov ecx, dword ptr [edi + 0x40]
10008589  mov edx, eax
1000858b  add edx, dword ptr [esi + 0x34]
1000858e  cmp edx, ecx
10008590  jle 0x100085fa
10008592  mov edx, dword ptr [edi + 0x34]
10008595  add edx, ecx
10008597  cmp eax, edx
10008599  jge 0x100085fa
1000859b  mov eax, dword ptr [esi + 0x44]
1000859e  mov edx, dword ptr [esi + 0x38]
100085a1  mov ecx, dword ptr [edi + 0x44]
100085a4  add edx, eax
100085a6  cmp edx, ecx
100085a8  jl 0x100085fa
100085aa  mov edx, dword ptr [edi + 0x38]
100085ad  add edx, ecx
100085af  cmp eax, edx
100085b1  jg 0x100085fa
100085b3  mov eax, dword ptr [esi + 0x48]
100085b6  mov edx, dword ptr [esi + 0x3c]
100085b9  mov ecx, dword ptr [edi + 0x48]
100085bc  add edx, eax
100085be  cmp edx, ecx
100085c0  jle 0x100085fa
100085c2  mov edx, dword ptr [edi + 0x3c]
100085c5  add edx, ecx
100085c7  cmp eax, edx
100085c9  jge 0x100085fa
100085cb  test byte ptr [esp + 0x24], 0x10
100085d0  jne 0x100085fa
100085d2  push ebx
100085d3  push esi
100085d4  push edi
100085d5  call 0x10008810
100085da  add esp, 0xc
100085dd  cmp eax, -1
100085e0  je 0x10008794
100085e6  push ebx
100085e7  push edi
100085e8  push esi
100085e9  call 0x10008810
100085ee  add esp, 0xc
100085f1  cmp eax, -1
100085f4  je 0x10008794
100085fa  mov eax, dword ptr [0x1001bc6c]
100085ff  inc ebp
10008600  cmp ebp, eax
10008602  jl 0x10008570
10008608  mov eax, dword ptr [esp + 0x14]
1000860c  mov ecx, dword ptr [0x1001bc78]
10008612  inc eax
10008613  cmp eax, ecx
10008615  mov dword ptr [esp + 0x14], eax
10008619  jl 0x1000851d
1000861f  test byte ptr [esp + 0x24], 2
10008624  je 0x100087ec
1000862a  cmp dword ptr [esp + 0x10], 1
1000862f  je 0x1000879c
10008635  mov eax, dword ptr [0x1001bc6c]
1000863a  xor ebp, ebp
1000863c  cmp eax, ebp
1000863e  mov dword ptr [esp + 0x1c], 2
10008646  mov dword ptr [esp + 0x14], ebp
1000864a  jle 0x10008780
10008650  mov eax, dword ptr [0x1001bc5c]
10008655  lea esi, [eax - 0x40]
10008658  mov eax, dword ptr [esi + 0xc4]
1000865e  add esi, 0x98
10008664  test al, 1
10008666  jne 0x10008769
1000866c  mov edi, dword ptr [esi + 0x18]
1000866f  and eax, 0x40000000
10008674  mov ebx, eax
10008676  mov eax, dword ptr [esi]
10008678  cmp eax, ebp
1000867a  jle 0x100086bd
1000867c  mov ebp, eax
1000867e  mov ecx, dword ptr [edi]
10008680  mov edx, dword ptr [0x1001bc58]
10008686  mov eax, dword ptr [edx + ecx*4]
10008689  mov ecx, dword ptr [eax + 0x84]
1000868f  and ecx, 0x40000000
10008695  xor ecx, ebx
10008697  je 0x100086b7
10008699  push 0x20
1000869b  push edi
1000869c  call 0x100058e0
100086a1  mov ecx, dword ptr [esi + 0x2c]
100086a4  mov eax, dword ptr [esi]
100086a6  add esp, 8
100086a9  or ecx, 0x2000000
100086af  dec eax
100086b0  mov dword ptr [esi + 0x2c], ecx
100086b3  mov dword ptr [esi], eax
100086b5  jmp 0x100086ba
100086b7  add edi, 0x20
100086ba  dec ebp
100086bb  jne 0x1000867e
100086bd  cmp dword ptr [esi], 0
100086c0  jne 0x100086c9
100086c2  mov dword ptr [esi + 0x18], 0
100086c9  mov eax, dword ptr [esi + 4]
100086cc  mov edi, dword ptr [esi + 0x1c]
100086cf  test eax, eax
100086d1  jle 0x1000870c
100086d3  mov ebp, eax
100086d5  mov eax, dword ptr [0x1001bc58]
100086da  xor edx, edx
100086dc  mov dx, word ptr [edi]
100086df  mov ecx, dword ptr [eax + edx*4]
100086e2  mov edx, dword ptr [ecx + 0x84]
100086e8  and edx, 0x40000000
100086ee  xor edx, ebx
100086f0  je 0x10008706
100086f2  push 2
100086f4  push edi
100086f5  call 0x100058e0
100086fa  mov eax, dword ptr [esi + 4]
100086fd  add esp, 8
10008700  dec eax
10008701  mov dword ptr [esi + 4], eax
10008704  jmp 0x10008709
10008706  add edi, 2
10008709  dec ebp
1000870a  jne 0x100086d5
1000870c  mov eax, dword ptr [esi + 4]
1000870f  test eax, eax
10008711  jne 0x1000871a
10008713  mov dword ptr [esi + 0x1c], 0
1000871a  mov eax, dword ptr [esi + 8]
1000871d  mov edi, dword ptr [esi + 0x20]
10008720  test eax, eax
10008722  jle 0x1000875d
10008724  mov ebp, eax
10008726  mov ecx, dword ptr [0x1001bc58]
1000872c  xor eax, eax
1000872e  mov ax, word ptr [edi]
10008731  mov edx, dword ptr [ecx + eax*4]
10008734  mov eax, dword ptr [edx + 0x84]
1000873a  and eax, 0x40000000
1000873f  xor eax, ebx
10008741  je 0x10008757
10008743  push 2
10008745  push edi
10008746  call 0x100058e0
1000874b  mov eax, dword ptr [esi + 8]
1000874e  add esp, 8
10008751  dec eax
10008752  mov dword ptr [esi + 8], eax
10008755  jmp 0x1000875a
10008757  add edi, 2
1000875a  dec ebp
1000875b  jne 0x10008726
1000875d  mov eax, dword ptr [esi + 8]
10008760  xor ebp, ebp
10008762  cmp eax, ebp
10008764  jne 0x10008769
10008766  mov dword ptr [esi + 0x20], ebp
10008769  mov eax, dword ptr [esp + 0x14]
1000876d  mov ecx, dword ptr [0x1001bc6c]
10008773  inc eax
10008774  cmp eax, ecx
10008776  mov dword ptr [esp + 0x14], eax
1000877a  jl 0x10008658
10008780  mov eax, dword ptr [esp + 0x10]
10008784  inc eax
10008785  cmp eax, 2
10008788  mov dword ptr [esp + 0x10], eax
1000878c  jl 0x10008505
10008792  jmp 0x1000879c
10008794  mov dword ptr [esp + 0x18], 0xffffffff
1000879c  test byte ptr [esp + 0x24], 2
100087a1  je 0x100087ec
100087a3  mov eax, dword ptr [0x1001bc6c]
100087a8  mov esi, dword ptr [0x1001bc5c]
100087ae  xor edi, edi
100087b0  test eax, eax
100087b2  jle 0x100087ec
100087b4  mov ebx, 0xfdffffff
100087b9  test dword ptr [esi + 0x84], 0x2000000
100087c3  je 0x100087dc
100087c5  push esi
100087c6  call 0x1000bd30
100087cb  mov eax, dword ptr [esi + 0x84]
100087d1  add esp, 4
100087d4  and eax, ebx
100087d6  mov dword ptr [esi + 0x84], eax
100087dc  mov eax, dword ptr [0x1001bc6c]
100087e1  inc edi
100087e2  add esi, 0x98
100087e8  cmp edi, eax
100087ea  jl 0x100087b9
100087ec  push 0x40000000
100087f1  call 0x1000bce0
100087f6  mov eax, dword ptr [esp + 0x1c]
100087fa  add esp, 4
100087fd  pop edi
100087fe  pop esi
100087ff  pop ebp
10008800  pop ebx
10008801  add esp, 0x10
10008804  ret 
