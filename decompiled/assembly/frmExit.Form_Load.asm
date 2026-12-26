00572340  push ebp 
00572341  mov ebp, esp 
00572343  sub esp, 0x18 
00572346  push 0x402376 
0057234b  mov eax, dword ptr fs:[0] 
00572351  push eax 
00572352  mov dword ptr fs:[0], esp 
00572359  mov eax, 0x11c 
0057235e  call 0x402370 
00572363  push ebx 
00572364  push esi 
00572365  push edi 
00572366  mov dword ptr [ebp - 0x18], esp 
00572369  mov dword ptr [ebp - 0x14], 0x4014e0 
00572370  mov eax, dword ptr [ebp + 8] 
00572373  and eax, 1 
00572376  mov dword ptr [ebp - 0x10], eax 
00572379  mov ecx, dword ptr [ebp + 8] 
0057237c  and ecx, 0xfffffffe 
0057237f  mov dword ptr [ebp + 8], ecx 
00572382  mov dword ptr [ebp - 0xc], 0 
00572389  mov edx, dword ptr [ebp + 8] 
0057238c  mov eax, dword ptr [edx] 
0057238e  mov ecx, dword ptr [ebp + 8] 
00572391  push ecx 
00572392  call dword ptr [eax + 4] 
00572395  mov dword ptr [ebp - 4], 1 
0057239c  mov dword ptr [ebp - 4], 2 
005723a3  cmp dword ptr [0x5e136c], 0 
005723aa  jne 0x5723c8 
005723ac  push 0x5e136c 
005723b1  push 0x40c8e8 
005723b6  call dword ptr [0x5ea460] __vbaNew2
005723bc  mov dword ptr [ebp - 0xb8], 0x5e136c 
005723c6  jmp 0x5723d2 
005723c8  mov dword ptr [ebp - 0xb8], 0x5e136c 
005723d2  mov edx, dword ptr [ebp - 0xb8] 
005723d8  mov eax, dword ptr [edx] 
005723da  mov dword ptr [ebp - 0x7c], eax 
005723dd  lea ecx, [ebp - 0x40] 
005723e0  push ecx 
005723e1  mov edx, dword ptr [ebp - 0x7c] 
005723e4  mov eax, dword ptr [edx] 
005723e6  mov ecx, dword ptr [ebp - 0x7c] 
005723e9  push ecx 
005723ea  call dword ptr [eax + 0x18] 
005723ed  mov dword ptr [ebp - 0x80], eax 
005723f0  cmp dword ptr [ebp - 0x80], 0 
005723f4  jge 0x572413 
005723f6  push 0x18 
005723f8  push 0x40c8d8 
005723fd  mov edx, dword ptr [ebp - 0x7c] 
00572400  push edx 
00572401  mov eax, dword ptr [ebp - 0x80] 
00572404  push eax 
00572405  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057240b  mov dword ptr [ebp - 0xbc], eax 
00572411  jmp 0x57241d 
00572413  mov dword ptr [ebp - 0xbc], 0 
0057241d  mov ecx, dword ptr [ebp - 0x40] 
00572420  mov dword ptr [ebp - 0x84], ecx 
00572426  lea edx, [ebp - 0x74] 
00572429  push edx 
0057242a  mov eax, dword ptr [ebp - 0x84] 
00572430  mov ecx, dword ptr [eax] 
00572432  mov edx, dword ptr [ebp - 0x84] 
00572438  push edx 
00572439  call dword ptr [ecx + 0x80] 
0057243f  mov dword ptr [ebp - 0x88], eax 
00572445  cmp dword ptr [ebp - 0x88], 0 
0057244c  jge 0x572474 
0057244e  push 0x80 
00572453  push 0x40d900 
00572458  mov eax, dword ptr [ebp - 0x84] 
0057245e  push eax 
0057245f  mov ecx, dword ptr [ebp - 0x88] 
00572465  push ecx 
00572466  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057246c  mov dword ptr [ebp - 0xc0], eax 
00572472  jmp 0x57247e 
00572474  mov dword ptr [ebp - 0xc0], 0 
0057247e  cmp dword ptr [ebp - 0x74], 0x41700000 
00572485  je 0x572493 
00572487  mov dword ptr [ebp - 0xc4], 1 
00572491  jmp 0x57249d 
00572493  mov dword ptr [ebp - 0xc4], 0 
0057249d  mov edx, dword ptr [ebp - 0xc4] 
005724a3  neg edx 
005724a5  mov word ptr [ebp - 0x8c], dx 
005724ac  lea ecx, [ebp - 0x40] 
005724af  call dword ptr [0x5ea514] __vbaFreeObj
005724b5  movsx eax, word ptr [ebp - 0x8c] 
005724bc  test eax, eax 
005724be  je 0x572751 
005724c4  mov dword ptr [ebp - 4], 3 
005724cb  cmp dword ptr [0x5e136c], 0 
005724d2  jne 0x5724f0 
005724d4  push 0x5e136c 
005724d9  push 0x40c8e8 
005724de  call dword ptr [0x5ea460] __vbaNew2
005724e4  mov dword ptr [ebp - 0xc8], 0x5e136c 
005724ee  jmp 0x5724fa 
005724f0  mov dword ptr [ebp - 0xc8], 0x5e136c 
005724fa  mov ecx, dword ptr [ebp - 0xc8] 
00572500  mov edx, dword ptr [ecx] 
00572502  mov dword ptr [ebp - 0x7c], edx 
00572505  lea eax, [ebp - 0x48] 
00572508  push eax 
00572509  mov ecx, dword ptr [ebp - 0x7c] 
0057250c  mov edx, dword ptr [ecx] 
0057250e  mov eax, dword ptr [ebp - 0x7c] 
00572511  push eax 
00572512  call dword ptr [edx + 0x18] 
00572515  mov dword ptr [ebp - 0x80], eax 
00572518  cmp dword ptr [ebp - 0x80], 0 
0057251c  jge 0x57253b 
0057251e  push 0x18 
00572520  push 0x40c8d8 
00572525  mov ecx, dword ptr [ebp - 0x7c] 
00572528  push ecx 
00572529  mov edx, dword ptr [ebp - 0x80] 
0057252c  push edx 
0057252d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00572533  mov dword ptr [ebp - 0xcc], eax 
00572539  jmp 0x572545 
0057253b  mov dword ptr [ebp - 0xcc], 0 
00572545  mov eax, dword ptr [ebp - 0x48] 
00572548  mov dword ptr [ebp - 0x84], eax 
0057254e  lea ecx, [ebp - 0x74] 
00572551  push ecx 
00572552  mov edx, dword ptr [ebp - 0x84] 
00572558  mov eax, dword ptr [edx] 
0057255a  mov ecx, dword ptr [ebp - 0x84] 
00572560  push ecx 
00572561  call dword ptr [eax + 0x80] 
00572567  mov dword ptr [ebp - 0x88], eax 
0057256d  cmp dword ptr [ebp - 0x88], 0 
00572574  jge 0x57259c 
00572576  push 0x80 
0057257b  push 0x40d900 
00572580  mov edx, dword ptr [ebp - 0x84] 
00572586  push edx 
00572587  mov eax, dword ptr [ebp - 0x88] 
0057258d  push eax 
0057258e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00572594  mov dword ptr [ebp - 0xd0], eax 
0057259a  jmp 0x5725a6 
0057259c  mov dword ptr [ebp - 0xd0], 0 
005725a6  mov ecx, dword ptr [ebp + 8] 
005725a9  mov edx, dword ptr [ecx] 
005725ab  mov eax, dword ptr [ebp + 8] 
005725ae  push eax 
005725af  call dword ptr [edx + 0x2fc] 
005725b5  push eax 
005725b6  lea ecx, [ebp - 0x40] 
005725b9  push ecx 
005725ba  call dword ptr [0x5ea358] __vbaObjSet
005725c0  mov dword ptr [ebp - 0x94], eax 
005725c6  lea edx, [ebp - 0x44] 
005725c9  push edx 
005725ca  mov eax, dword ptr [ebp - 0x94] 
005725d0  mov ecx, dword ptr [eax] 
005725d2  mov edx, dword ptr [ebp - 0x94] 
005725d8  push edx 
005725d9  call dword ptr [ecx + 0x170] 
005725df  mov dword ptr [ebp - 0x98], eax 
005725e5  cmp dword ptr [ebp - 0x98], 0 
005725ec  jge 0x572614 
005725ee  push 0x170 
005725f3  push 0x40dec4 
005725f8  mov eax, dword ptr [ebp - 0x94] 
005725fe  push eax 
005725ff  mov ecx, dword ptr [ebp - 0x98] 
00572605  push ecx 
00572606  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057260c  mov dword ptr [ebp - 0xd4], eax 
00572612  jmp 0x57261e 
00572614  mov dword ptr [ebp - 0xd4], 0 
0057261e  push 0 
00572620  push 2 
00572622  mov edx, dword ptr [ebp - 0x44] 
00572625  push edx 
00572626  lea eax, [ebp - 0x60] 
00572629  push eax 
0057262a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00572630  add esp, 0x10 
00572633  push eax 
00572634  call dword ptr [0x5ea3a8] __vbaCyVar
0057263a  push edx 
0057263b  push eax 
0057263c  call dword ptr [0x5ea3e8] __vbaR8Cy
00572642  fmul dword ptr [ebp - 0x74] 
00572645  cmp dword ptr [0x5e0000], 0 
0057264c  jne 0x572656 
0057264e  fdiv qword ptr [0x401540] 
00572654  jmp 0x572667 
00572656  push dword ptr [0x401544] 
0057265c  push dword ptr [0x401540] 
00572662  call 0x402394 
00572667  fnstsw ax 
00572669  test al, 0xd 
0057266b  jne 0x57303a 
00572671  call dword ptr [0x5ea4c0] __vbaFpI2
00572677  mov word ptr [ebp - 0x68], ax 
0057267b  mov dword ptr [ebp - 0x70], 2 
00572682  mov ecx, dword ptr [ebp + 8] 
00572685  mov edx, dword ptr [ecx] 
00572687  mov eax, dword ptr [ebp + 8] 
0057268a  push eax 
0057268b  call dword ptr [edx + 0x2fc] 
00572691  push eax 
00572692  lea ecx, [ebp - 0x4c] 
00572695  push ecx 
00572696  call dword ptr [0x5ea358] __vbaObjSet
0057269c  mov dword ptr [ebp - 0x8c], eax 
005726a2  lea edx, [ebp - 0x50] 
005726a5  push edx 
005726a6  mov eax, dword ptr [ebp - 0x8c] 
005726ac  mov ecx, dword ptr [eax] 
005726ae  mov edx, dword ptr [ebp - 0x8c] 
005726b4  push edx 
005726b5  call dword ptr [ecx + 0x170] 
005726bb  mov dword ptr [ebp - 0x90], eax 
005726c1  cmp dword ptr [ebp - 0x90], 0 
005726c8  jge 0x5726f0 
005726ca  push 0x170 
005726cf  push 0x40dec4 
005726d4  mov eax, dword ptr [ebp - 0x8c] 
005726da  push eax 
005726db  mov ecx, dword ptr [ebp - 0x90] 
005726e1  push ecx 
005726e2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005726e8  mov dword ptr [ebp - 0xd8], eax 
005726ee  jmp 0x5726fa 
005726f0  mov dword ptr [ebp - 0xd8], 0 
005726fa  mov eax, 0x10 
005726ff  call 0x402370 
00572704  mov edx, esp 
00572706  mov eax, dword ptr [ebp - 0x70] 
00572709  mov dword ptr [edx], eax 
0057270b  mov ecx, dword ptr [ebp - 0x6c] 
0057270e  mov dword ptr [edx + 4], ecx 
00572711  mov eax, dword ptr [ebp - 0x68] 
00572714  mov dword ptr [edx + 8], eax 
00572717  mov ecx, dword ptr [ebp - 0x64] 
0057271a  mov dword ptr [edx + 0xc], ecx 
0057271d  push 2 
0057271f  mov edx, dword ptr [ebp - 0x50] 
00572722  push edx 
00572723  call dword ptr [0x5ea4fc] __vbaLateIdSt
00572729  lea eax, [ebp - 0x50] 
0057272c  push eax 
0057272d  lea ecx, [ebp - 0x4c] 
00572730  push ecx 
00572731  lea edx, [ebp - 0x48] 
00572734  push edx 
00572735  lea eax, [ebp - 0x44] 
00572738  push eax 
00572739  lea ecx, [ebp - 0x40] 
0057273c  push ecx 
0057273d  push 5 
0057273f  call dword ptr [0x5ea300] __vbaFreeObjList
00572745  add esp, 0x18 
00572748  lea ecx, [ebp - 0x60] 
0057274b  call dword ptr [0x5ea2d8] __vbaFreeVar
00572751  mov dword ptr [ebp - 4], 5 
00572758  mov edx, dword ptr [ebp + 8] 
0057275b  push edx 
0057275c  lea eax, [ebp - 0x9c] 
00572762  push eax 
00572763  call dword ptr [0x5ea364] __vbaObjSetAddref
00572769  mov dword ptr [ebp - 4], 6 
00572770  cmp dword ptr [0x5e136c], 0 
00572777  jne 0x572795 
00572779  push 0x5e136c 
0057277e  push 0x40c8e8 
00572783  call dword ptr [0x5ea460] __vbaNew2
00572789  mov dword ptr [ebp - 0xdc], 0x5e136c 
00572793  jmp 0x57279f 
00572795  mov dword ptr [ebp - 0xdc], 0x5e136c 
0057279f  mov ecx, dword ptr [ebp - 0xdc] 
005727a5  mov edx, dword ptr [ecx] 
005727a7  mov dword ptr [ebp - 0x7c], edx 
005727aa  mov dword ptr [ebp - 0x68], 0x40f058 
005727b1  mov dword ptr [ebp - 0x70], 8 
005727b8  lea eax, [ebp - 0x40] 
005727bb  push eax 
005727bc  lea ecx, [ebp - 0x3c] 
005727bf  push ecx 
005727c0  call dword ptr [0x5ea450] __vbaI2Var
005727c6  push eax 
005727c7  mov eax, 0x10 
005727cc  call 0x402370 
005727d1  mov edx, esp 
005727d3  mov eax, dword ptr [ebp - 0x70] 
005727d6  mov dword ptr [edx], eax 
005727d8  mov ecx, dword ptr [ebp - 0x6c] 
005727db  mov dword ptr [edx + 4], ecx 
005727de  mov eax, dword ptr [ebp - 0x68] 
005727e1  mov dword ptr [edx + 8], eax 
005727e4  mov ecx, dword ptr [ebp - 0x64] 
005727e7  mov dword ptr [edx + 0xc], ecx 
005727ea  mov edx, dword ptr [ebp - 0x7c] 
005727ed  mov eax, dword ptr [edx] 
005727ef  mov ecx, dword ptr [ebp - 0x7c] 
005727f2  push ecx 
005727f3  call dword ptr [eax + 0x34] 
005727f6  mov dword ptr [ebp - 0x80], eax 
005727f9  cmp dword ptr [ebp - 0x80], 0 
005727fd  jge 0x57281c 
005727ff  push 0x34 
00572801  push 0x40c8d8 
00572806  mov edx, dword ptr [ebp - 0x7c] 
00572809  push edx 
0057280a  mov eax, dword ptr [ebp - 0x80] 
0057280d  push eax 
0057280e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00572814  mov dword ptr [ebp - 0xe0], eax 
0057281a  jmp 0x572826 
0057281c  mov dword ptr [ebp - 0xe0], 0 
00572826  mov ecx, dword ptr [ebp - 0x40] 
00572829  mov dword ptr [ebp - 0xb4], ecx 
0057282f  mov dword ptr [ebp - 0x40], 0 
00572836  mov edx, dword ptr [ebp - 0xb4] 
0057283c  push edx 
0057283d  lea eax, [ebp - 0x44] 
00572840  push eax 
00572841  call dword ptr [0x5ea358] __vbaObjSet
00572847  push eax 
00572848  mov ecx, dword ptr [ebp - 0x9c] 
0057284e  mov edx, dword ptr [ecx] 
00572850  mov eax, dword ptr [ebp - 0x9c] 
00572856  push eax 
00572857  call dword ptr [edx + 0x154] 
0057285d  mov dword ptr [ebp - 0x84], eax 
00572863  cmp dword ptr [ebp - 0x84], 0 
0057286a  jge 0x572892 
0057286c  push 0x154 
00572871  push 0x40e15c 
00572876  mov ecx, dword ptr [ebp - 0x9c] 
0057287c  push ecx 
0057287d  mov edx, dword ptr [ebp - 0x84] 
00572883  push edx 
00572884  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057288a  mov dword ptr [ebp - 0xe4], eax 
00572890  jmp 0x57289c 
00572892  mov dword ptr [ebp - 0xe4], 0 
0057289c  lea ecx, [ebp - 0x44] 
0057289f  call dword ptr [0x5ea514] __vbaFreeObj
005728a5  mov dword ptr [ebp - 4], 7 
005728ac  lea eax, [ebp - 0x78] 
005728af  push eax 
005728b0  mov ecx, dword ptr [ebp + 8] 
005728b3  mov edx, dword ptr [ecx] 
005728b5  mov eax, dword ptr [ebp + 8] 
005728b8  push eax 
005728b9  call dword ptr [edx + 0x80] 
005728bf  mov dword ptr [ebp - 0x7c], eax 
005728c2  cmp dword ptr [ebp - 0x7c], 0 
005728c6  jge 0x5728e8 
005728c8  push 0x80 
005728cd  push 0x40e15c 
005728d2  mov ecx, dword ptr [ebp + 8] 
005728d5  push ecx 
005728d6  mov edx, dword ptr [ebp - 0x7c] 
005728d9  push edx 
005728da  call dword ptr [0x5ea324] __vbaHresultCheckObj
005728e0  mov dword ptr [ebp - 0xe8], eax 
005728e6  jmp 0x5728f2 
005728e8  mov dword ptr [ebp - 0xe8], 0 
005728f2  cmp dword ptr [0x5e136c], 0 
005728f9  jne 0x572917 
005728fb  push 0x5e136c 
00572900  push 0x40c8e8 
00572905  call dword ptr [0x5ea460] __vbaNew2
0057290b  mov dword ptr [ebp - 0xec], 0x5e136c 
00572915  jmp 0x572921 
00572917  mov dword ptr [ebp - 0xec], 0x5e136c 
00572921  mov eax, dword ptr [ebp - 0xec] 
00572927  mov ecx, dword ptr [eax] 
00572929  mov dword ptr [ebp - 0x80], ecx 
0057292c  lea edx, [ebp - 0x40] 
0057292f  push edx 
00572930  mov eax, dword ptr [ebp - 0x80] 
00572933  mov ecx, dword ptr [eax] 
00572935  mov edx, dword ptr [ebp - 0x80] 
00572938  push edx 
00572939  call dword ptr [ecx + 0x18] 
0057293c  mov dword ptr [ebp - 0x84], eax 
00572942  cmp dword ptr [ebp - 0x84], 0 
00572949  jge 0x57296b 
0057294b  push 0x18 
0057294d  push 0x40c8d8 
00572952  mov eax, dword ptr [ebp - 0x80] 
00572955  push eax 
00572956  mov ecx, dword ptr [ebp - 0x84] 
0057295c  push ecx 
0057295d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00572963  mov dword ptr [ebp - 0xf0], eax 
00572969  jmp 0x572975 
0057296b  mov dword ptr [ebp - 0xf0], 0 
00572975  mov edx, dword ptr [ebp - 0x40] 
00572978  mov dword ptr [ebp - 0x88], edx 
0057297e  lea eax, [ebp - 0x74] 
00572981  push eax 
00572982  mov ecx, dword ptr [ebp - 0x88] 
00572988  mov edx, dword ptr [ecx] 
0057298a  mov eax, dword ptr [ebp - 0x88] 
00572990  push eax 
00572991  call dword ptr [edx + 0x98] 
00572997  mov dword ptr [ebp - 0x8c], eax 
0057299d  cmp dword ptr [ebp - 0x8c], 0 
005729a4  jge 0x5729cc 
005729a6  push 0x98 
005729ab  push 0x40d900 
005729b0  mov ecx, dword ptr [ebp - 0x88] 
005729b6  push ecx 
005729b7  mov edx, dword ptr [ebp - 0x8c] 
005729bd  push edx 
005729be  call dword ptr [0x5ea324] __vbaHresultCheckObj
005729c4  mov dword ptr [ebp - 0xf4], eax 
005729ca  jmp 0x5729d6 
005729cc  mov dword ptr [ebp - 0xf4], 0 
005729d6  fld dword ptr [ebp - 0x74] 
005729d9  fsub dword ptr [ebp - 0x78] 
005729dc  cmp dword ptr [0x5e0000], 0 
005729e3  jne 0x5729ed 
005729e5  fdiv dword ptr [0x401548] 
005729eb  jmp 0x5729f8 
005729ed  push dword ptr [0x401548] 
005729f3  call 0x402388 
005729f8  fnstsw ax 
005729fa  test al, 0xd 
005729fc  jne 0x57303a 
00572a02  call dword ptr [0x5ea4c0] __vbaFpI2
00572a08  movsx eax, ax 
00572a0b  mov dword ptr [ebp - 0xf8], eax 
00572a11  fild dword ptr [ebp - 0xf8] 
00572a17  fstp dword ptr [ebp - 0xfc] 
00572a1d  mov ecx, dword ptr [ebp - 0xfc] 
00572a23  push ecx 
00572a24  mov edx, dword ptr [ebp - 0x9c] 
00572a2a  mov eax, dword ptr [edx] 
00572a2c  mov ecx, dword ptr [ebp - 0x9c] 
00572a32  push ecx 
00572a33  call dword ptr [eax + 0x74] 
00572a36  mov dword ptr [ebp - 0x90], eax 
00572a3c  cmp dword ptr [ebp - 0x90], 0 
00572a43  jge 0x572a68 
00572a45  push 0x74 
00572a47  push 0x40e15c 
00572a4c  mov edx, dword ptr [ebp - 0x9c] 
00572a52  push edx 
00572a53  mov eax, dword ptr [ebp - 0x90] 
00572a59  push eax 
00572a5a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00572a60  mov dword ptr [ebp - 0x100], eax 
00572a66  jmp 0x572a72 
00572a68  mov dword ptr [ebp - 0x100], 0 
00572a72  lea ecx, [ebp - 0x40] 
00572a75  call dword ptr [0x5ea514] __vbaFreeObj
00572a7b  mov dword ptr [ebp - 4], 8 
00572a82  lea ecx, [ebp - 0x78] 
00572a85  push ecx 
00572a86  mov edx, dword ptr [ebp + 8] 
00572a89  mov eax, dword ptr [edx] 
00572a8b  mov ecx, dword ptr [ebp + 8] 
00572a8e  push ecx 
00572a8f  call dword ptr [eax + 0x80] 
00572a95  mov dword ptr [ebp - 0x7c], eax 
00572a98  cmp dword ptr [ebp - 0x7c], 0 
00572a9c  jge 0x572abe 
00572a9e  push 0x80 
00572aa3  push 0x40e15c 
00572aa8  mov edx, dword ptr [ebp + 8] 
00572aab  push edx 
00572aac  mov eax, dword ptr [ebp - 0x7c] 
00572aaf  push eax 
00572ab0  call dword ptr [0x5ea324] __vbaHresultCheckObj
00572ab6  mov dword ptr [ebp - 0x104], eax 
00572abc  jmp 0x572ac8 
00572abe  mov dword ptr [ebp - 0x104], 0 
00572ac8  cmp dword ptr [0x5e136c], 0 
00572acf  jne 0x572aed 
00572ad1  push 0x5e136c 
00572ad6  push 0x40c8e8 
00572adb  call dword ptr [0x5ea460] __vbaNew2
00572ae1  mov dword ptr [ebp - 0x108], 0x5e136c 
00572aeb  jmp 0x572af7 
00572aed  mov dword ptr [ebp - 0x108], 0x5e136c 
00572af7  mov ecx, dword ptr [ebp - 0x108] 
00572afd  mov edx, dword ptr [ecx] 
00572aff  mov dword ptr [ebp - 0x80], edx 
00572b02  lea eax, [ebp - 0x40] 
00572b05  push eax 
00572b06  mov ecx, dword ptr [ebp - 0x80] 
00572b09  mov edx, dword ptr [ecx] 
00572b0b  mov eax, dword ptr [ebp - 0x80] 
00572b0e  push eax 
00572b0f  call dword ptr [edx + 0x18] 
00572b12  mov dword ptr [ebp - 0x84], eax 
00572b18  cmp dword ptr [ebp - 0x84], 0 
00572b1f  jge 0x572b41 
00572b21  push 0x18 
00572b23  push 0x40c8d8 
00572b28  mov ecx, dword ptr [ebp - 0x80] 
00572b2b  push ecx 
00572b2c  mov edx, dword ptr [ebp - 0x84] 
00572b32  push edx 
00572b33  call dword ptr [0x5ea324] __vbaHresultCheckObj
00572b39  mov dword ptr [ebp - 0x10c], eax 
00572b3f  jmp 0x572b4b 
00572b41  mov dword ptr [ebp - 0x10c], 0 
00572b4b  mov eax, dword ptr [ebp - 0x40] 
00572b4e  mov dword ptr [ebp - 0x88], eax 
00572b54  lea ecx, [ebp - 0x74] 
00572b57  push ecx 
00572b58  mov edx, dword ptr [ebp - 0x88] 
00572b5e  mov eax, dword ptr [edx] 
00572b60  mov ecx, dword ptr [ebp - 0x88] 
00572b66  push ecx 
00572b67  call dword ptr [eax + 0x98] 
00572b6d  mov dword ptr [ebp - 0x8c], eax 
00572b73  cmp dword ptr [ebp - 0x8c], 0 
00572b7a  jge 0x572ba2 
00572b7c  push 0x98 
00572b81  push 0x40d900 
00572b86  mov edx, dword ptr [ebp - 0x88] 
00572b8c  push edx 
00572b8d  mov eax, dword ptr [ebp - 0x8c] 
00572b93  push eax 
00572b94  call dword ptr [0x5ea324] __vbaHresultCheckObj
00572b9a  mov dword ptr [ebp - 0x110], eax 
00572ba0  jmp 0x572bac 
00572ba2  mov dword ptr [ebp - 0x110], 0 
00572bac  fld dword ptr [ebp - 0x74] 
00572baf  fsub dword ptr [ebp - 0x78] 
00572bb2  cmp dword ptr [0x5e0000], 0 
00572bb9  jne 0x572bc3 
00572bbb  fdiv dword ptr [0x401548] 
00572bc1  jmp 0x572bce 
00572bc3  push dword ptr [0x401548] 
00572bc9  call 0x402388 
00572bce  fnstsw ax 
00572bd0  test al, 0xd 
00572bd2  jne 0x57303a 
00572bd8  call dword ptr [0x5ea4c0] __vbaFpI2
00572bde  movsx ecx, ax 
00572be1  mov dword ptr [ebp - 0x114], ecx 
00572be7  fild dword ptr [ebp - 0x114] 
00572bed  fstp dword ptr [ebp - 0x118] 
00572bf3  mov edx, dword ptr [ebp - 0x118] 
00572bf9  push edx 
00572bfa  mov eax, dword ptr [ebp - 0x9c] 
00572c00  mov ecx, dword ptr [eax] 
00572c02  mov edx, dword ptr [ebp - 0x9c] 
00572c08  push edx 
00572c09  call dword ptr [ecx + 0x7c] 
00572c0c  mov dword ptr [ebp - 0x90], eax 
00572c12  cmp dword ptr [ebp - 0x90], 0 
00572c19  jge 0x572c3e 
00572c1b  push 0x7c 
00572c1d  push 0x40e15c 
00572c22  mov eax, dword ptr [ebp - 0x9c] 
00572c28  push eax 
00572c29  mov ecx, dword ptr [ebp - 0x90] 
00572c2f  push ecx 
00572c30  call dword ptr [0x5ea324] __vbaHresultCheckObj
00572c36  mov dword ptr [ebp - 0x11c], eax 
00572c3c  jmp 0x572c48 
00572c3e  mov dword ptr [ebp - 0x11c], 0 
00572c48  lea ecx, [ebp - 0x40] 
00572c4b  call dword ptr [0x5ea514] __vbaFreeObj
00572c51  mov dword ptr [ebp - 4], 9 
00572c58  push 0 
00572c5a  lea edx, [ebp - 0x9c] 
00572c60  push edx 
00572c61  call dword ptr [0x5ea364] __vbaObjSetAddref
00572c67  mov dword ptr [ebp - 4], 0xa 
00572c6e  push -1 
00572c70  call dword ptr [0x5ea354] __vbaOnError
00572c76  mov dword ptr [ebp - 4], 0xb 
00572c7d  mov eax, dword ptr [ebp + 8] 
00572c80  mov ecx, dword ptr [eax] 
00572c82  mov edx, dword ptr [ebp + 8] 
00572c85  push edx 
00572c86  call dword ptr [ecx + 0x300] 
00572c8c  push eax 
00572c8d  lea eax, [ebp - 0x40] 
00572c90  push eax 
00572c91  call dword ptr [0x5ea358] __vbaObjSet
00572c97  mov dword ptr [ebp - 0x7c], eax 
00572c9a  lea ecx, [ebp - 0x44] 
00572c9d  push ecx 
00572c9e  push 0 
00572ca0  mov edx, dword ptr [ebp - 0x7c] 
00572ca3  mov eax, dword ptr [edx] 
00572ca5  mov ecx, dword ptr [ebp - 0x7c] 
00572ca8  push ecx 
00572ca9  call dword ptr [eax + 0x40] 
00572cac  mov dword ptr [ebp - 0x80], eax 
00572caf  cmp dword ptr [ebp - 0x80], 0 
00572cb3  jge 0x572cd2 
00572cb5  push 0x40 
00572cb7  push 0x40dadc 
00572cbc  mov edx, dword ptr [ebp - 0x7c] 
00572cbf  push edx 
00572cc0  mov eax, dword ptr [ebp - 0x80] 
00572cc3  push eax 
00572cc4  call dword ptr [0x5ea324] __vbaHresultCheckObj
00572cca  mov dword ptr [ebp - 0x120], eax 
00572cd0  jmp 0x572cdc 
00572cd2  mov dword ptr [ebp - 0x120], 0 
00572cdc  mov ecx, dword ptr [ebp - 0x44] 
00572cdf  mov dword ptr [ebp - 0x84], ecx 
00572ce5  push 0x43070000 
00572cea  mov edx, dword ptr [ebp - 0x84] 
00572cf0  mov eax, dword ptr [edx] 
00572cf2  mov ecx, dword ptr [ebp - 0x84] 
00572cf8  push ecx 
00572cf9  call dword ptr [eax + 0x64] 
00572cfc  mov dword ptr [ebp - 0x88], eax 
00572d02  cmp dword ptr [ebp - 0x88], 0 
00572d09  jge 0x572d2e 
00572d0b  push 0x64 
00572d0d  push 0x40c980 
00572d12  mov edx, dword ptr [ebp - 0x84] 
00572d18  push edx 
00572d19  mov eax, dword ptr [ebp - 0x88] 
00572d1f  push eax 
00572d20  call dword ptr [0x5ea324] __vbaHresultCheckObj
00572d26  mov dword ptr [ebp - 0x124], eax 
00572d2c  jmp 0x572d38 
00572d2e  mov dword ptr [ebp - 0x124], 0 
00572d38  lea ecx, [ebp - 0x44] 
00572d3b  push ecx 
00572d3c  lea edx, [ebp - 0x40] 
00572d3f  push edx 
00572d40  push 2 
00572d42  call dword ptr [0x5ea300] __vbaFreeObjList
00572d48  add esp, 0xc 
00572d4b  mov dword ptr [ebp - 4], 0xc 
00572d52  mov eax, dword ptr [ebp + 8] 
00572d55  mov ecx, dword ptr [eax] 
00572d57  mov edx, dword ptr [ebp + 8] 
00572d5a  push edx 
00572d5b  call dword ptr [ecx + 0x300] 
00572d61  push eax 
00572d62  lea eax, [ebp - 0x40] 
00572d65  push eax 
00572d66  call dword ptr [0x5ea358] __vbaObjSet
00572d6c  mov dword ptr [ebp - 0x7c], eax 
00572d6f  lea ecx, [ebp - 0x44] 
00572d72  push ecx 
00572d73  push 0 
00572d75  mov edx, dword ptr [ebp - 0x7c] 
00572d78  mov eax, dword ptr [edx] 
00572d7a  mov ecx, dword ptr [ebp - 0x7c] 
00572d7d  push ecx 
00572d7e  call dword ptr [eax + 0x40] 
00572d81  mov dword ptr [ebp - 0x80], eax 
00572d84  cmp dword ptr [ebp - 0x80], 0 
00572d88  jge 0x572da7 
00572d8a  push 0x40 
00572d8c  push 0x40dadc 
00572d91  mov edx, dword ptr [ebp - 0x7c] 
00572d94  push edx 
00572d95  mov eax, dword ptr [ebp - 0x80] 
00572d98  push eax 
00572d99  call dword ptr [0x5ea324] __vbaHresultCheckObj
00572d9f  mov dword ptr [ebp - 0x128], eax 
00572da5  jmp 0x572db1 
00572da7  mov dword ptr [ebp - 0x128], 0 
00572db1  mov ecx, dword ptr [ebp - 0x44] 
00572db4  mov dword ptr [ebp - 0x84], ecx 
00572dba  push 0x42e40000 
00572dbf  mov edx, dword ptr [ebp - 0x84] 
00572dc5  mov eax, dword ptr [edx] 
00572dc7  mov ecx, dword ptr [ebp - 0x84] 
00572dcd  push ecx 
00572dce  call dword ptr [eax + 0x6c] 
00572dd1  mov dword ptr [ebp - 0x88], eax 
00572dd7  cmp dword ptr [ebp - 0x88], 0 
00572dde  jge 0x572e03 
00572de0  push 0x6c 
00572de2  push 0x40c980 
00572de7  mov edx, dword ptr [ebp - 0x84] 
00572ded  push edx 
00572dee  mov eax, dword ptr [ebp - 0x88] 
00572df4  push eax 
00572df5  call dword ptr [0x5ea324] __vbaHresultCheckObj
00572dfb  mov dword ptr [ebp - 0x12c], eax 
00572e01  jmp 0x572e0d 
00572e03  mov dword ptr [ebp - 0x12c], 0 
00572e0d  lea ecx, [ebp - 0x44] 
00572e10  push ecx 
00572e11  lea edx, [ebp - 0x40] 
00572e14  push edx 
00572e15  push 2 
00572e17  call dword ptr [0x5ea300] __vbaFreeObjList
00572e1d  add esp, 0xc 
00572e20  mov dword ptr [ebp - 4], 0xd 
00572e27  mov eax, dword ptr [ebp + 8] 
00572e2a  mov ecx, dword ptr [eax] 
00572e2c  mov edx, dword ptr [ebp + 8] 
00572e2f  push edx 
00572e30  call dword ptr [ecx + 0x300] 
00572e36  push eax 
00572e37  lea eax, [ebp - 0x40] 
00572e3a  push eax 
00572e3b  call dword ptr [0x5ea358] __vbaObjSet
00572e41  mov dword ptr [ebp - 0x7c], eax 
00572e44  lea ecx, [ebp - 0x44] 
00572e47  push ecx 
00572e48  push 1 
00572e4a  mov edx, dword ptr [ebp - 0x7c] 
00572e4d  mov eax, dword ptr [edx] 
00572e4f  mov ecx, dword ptr [ebp - 0x7c] 
00572e52  push ecx 
00572e53  call dword ptr [eax + 0x40] 
00572e56  mov dword ptr [ebp - 0x80], eax 
00572e59  cmp dword ptr [ebp - 0x80], 0 
00572e5d  jge 0x572e7c 
00572e5f  push 0x40 
00572e61  push 0x40dadc 
00572e66  mov edx, dword ptr [ebp - 0x7c] 
00572e69  push edx 
00572e6a  mov eax, dword ptr [ebp - 0x80] 
00572e6d  push eax 
00572e6e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00572e74  mov dword ptr [ebp - 0x130], eax 
00572e7a  jmp 0x572e86 
00572e7c  mov dword ptr [ebp - 0x130], 0 
00572e86  mov ecx, dword ptr [ebp - 0x44] 
00572e89  mov dword ptr [ebp - 0x84], ecx 
00572e8f  push 0x42640000 
00572e94  mov edx, dword ptr [ebp - 0x84] 
00572e9a  mov eax, dword ptr [edx] 
00572e9c  mov ecx, dword ptr [ebp - 0x84] 
00572ea2  push ecx 
00572ea3  call dword ptr [eax + 0x64] 
00572ea6  mov dword ptr [ebp - 0x88], eax 
00572eac  cmp dword ptr [ebp - 0x88], 0 
00572eb3  jge 0x572ed8 
00572eb5  push 0x64 
00572eb7  push 0x40c980 
00572ebc  mov edx, dword ptr [ebp - 0x84] 
00572ec2  push edx 
00572ec3  mov eax, dword ptr [ebp - 0x88] 
00572ec9  push eax 
00572eca  call dword ptr [0x5ea324] __vbaHresultCheckObj
00572ed0  mov dword ptr [ebp - 0x134], eax 
00572ed6  jmp 0x572ee2 
00572ed8  mov dword ptr [ebp - 0x134], 0 
00572ee2  lea ecx, [ebp - 0x44] 
00572ee5  push ecx 
00572ee6  lea edx, [ebp - 0x40] 
00572ee9  push edx 
00572eea  push 2 
00572eec  call dword ptr [0x5ea300] __vbaFreeObjList
00572ef2  add esp, 0xc 
00572ef5  mov dword ptr [ebp - 4], 0xe 
00572efc  mov eax, dword ptr [ebp + 8] 
00572eff  mov ecx, dword ptr [eax] 
00572f01  mov edx, dword ptr [ebp + 8] 
00572f04  push edx 
00572f05  call dword ptr [ecx + 0x300] 
00572f0b  push eax 
00572f0c  lea eax, [ebp - 0x40] 
00572f0f  push eax 
00572f10  call dword ptr [0x5ea358] __vbaObjSet
00572f16  mov dword ptr [ebp - 0x7c], eax 
00572f19  lea ecx, [ebp - 0x44] 
00572f1c  push ecx 
00572f1d  push 1 
00572f1f  mov edx, dword ptr [ebp - 0x7c] 
00572f22  mov eax, dword ptr [edx] 
00572f24  mov ecx, dword ptr [ebp - 0x7c] 
00572f27  push ecx 
00572f28  call dword ptr [eax + 0x40] 
00572f2b  mov dword ptr [ebp - 0x80], eax 
00572f2e  cmp dword ptr [ebp - 0x80], 0 
00572f32  jge 0x572f51 
00572f34  push 0x40 
00572f36  push 0x40dadc 
00572f3b  mov edx, dword ptr [ebp - 0x7c] 
00572f3e  push edx 
00572f3f  mov eax, dword ptr [ebp - 0x80] 
00572f42  push eax 
00572f43  call dword ptr [0x5ea324] __vbaHresultCheckObj
00572f49  mov dword ptr [ebp - 0x138], eax 
00572f4f  jmp 0x572f5b 
00572f51  mov dword ptr [ebp - 0x138], 0 
00572f5b  mov ecx, dword ptr [ebp - 0x44] 
00572f5e  mov dword ptr [ebp - 0x84], ecx 
00572f64  push 0x42e40000 
00572f69  mov edx, dword ptr [ebp - 0x84] 
00572f6f  mov eax, dword ptr [edx] 
00572f71  mov ecx, dword ptr [ebp - 0x84] 
00572f77  push ecx 
00572f78  call dword ptr [eax + 0x6c] 
00572f7b  mov dword ptr [ebp - 0x88], eax 
00572f81  cmp dword ptr [ebp - 0x88], 0 
00572f88  jge 0x572fad 
00572f8a  push 0x6c 
00572f8c  push 0x40c980 
00572f91  mov edx, dword ptr [ebp - 0x84] 
00572f97  push edx 
00572f98  mov eax, dword ptr [ebp - 0x88] 
00572f9e  push eax 
00572f9f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00572fa5  mov dword ptr [ebp - 0x13c], eax 
00572fab  jmp 0x572fb7 
00572fad  mov dword ptr [ebp - 0x13c], 0 
00572fb7  lea ecx, [ebp - 0x44] 
00572fba  push ecx 
00572fbb  lea edx, [ebp - 0x40] 
00572fbe  push edx 
00572fbf  push 2 
00572fc1  call dword ptr [0x5ea300] __vbaFreeObjList
00572fc7  add esp, 0xc 
00572fca  mov dword ptr [ebp - 0x10], 0 
00572fd1  wait  
00572fd2  push 0x573018 
00572fd7  jmp 0x573002 
00572fd9  lea eax, [ebp - 0x50] 
00572fdc  push eax 
00572fdd  lea ecx, [ebp - 0x4c] 
00572fe0  push ecx 
00572fe1  lea edx, [ebp - 0x48] 
00572fe4  push edx 
00572fe5  lea eax, [ebp - 0x44] 
00572fe8  push eax 
00572fe9  lea ecx, [ebp - 0x40] 
00572fec  push ecx 
00572fed  push 5 
00572fef  call dword ptr [0x5ea300] __vbaFreeObjList
00572ff5  add esp, 0x18 
00572ff8  lea ecx, [ebp - 0x60] 
00572ffb  call dword ptr [0x5ea2d8] __vbaFreeVar
00573001  ret  
00573002  lea ecx, [ebp - 0x9c] 
00573008  call dword ptr [0x5ea514] __vbaFreeObj
0057300e  lea ecx, [ebp - 0x3c] 
00573011  call dword ptr [0x5ea2d8] __vbaFreeVar
00573017  ret  
00573018  mov edx, dword ptr [ebp + 8] 
0057301b  mov eax, dword ptr [edx] 
0057301d  mov ecx, dword ptr [ebp + 8] 
00573020  push ecx 
00573021  call dword ptr [eax + 8] 
00573024  mov eax, dword ptr [ebp - 0x10] 
00573027  mov ecx, dword ptr [ebp - 0x20] 
0057302a  mov dword ptr fs:[0], ecx 
00573031  pop edi 
00573032  pop esi 
00573033  pop ebx 
00573034  mov esp, ebp 
00573036  pop ebp 
00573037  ret 4 
0057303a  jmp 0x40237c 
0057303f  int3  
