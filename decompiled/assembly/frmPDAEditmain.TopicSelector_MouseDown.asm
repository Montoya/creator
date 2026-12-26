00597e90  push ebp 
00597e91  mov ebp, esp 
00597e93  sub esp, 0xc 
00597e96  push 0x402376 
00597e9b  mov eax, dword ptr fs:[0] 
00597ea1  push eax 
00597ea2  mov dword ptr fs:[0], esp 
00597ea9  sub esp, 0x84 
00597eaf  push ebx 
00597eb0  push esi 
00597eb1  mov esi, dword ptr [ebp + 8] 
00597eb4  push edi 
00597eb5  mov eax, esi 
00597eb7  and esi, 0xfffffffe 
00597eba  mov ecx, dword ptr [esi] 
00597ebc  mov dword ptr [ebp - 0xc], esp 
00597ebf  and eax, 1 
00597ec2  mov dword ptr [ebp - 8], 0x4019d0 
00597ec9  push esi 
00597eca  mov dword ptr [ebp - 4], eax 
00597ecd  mov dword ptr [ebp + 8], esi 
00597ed0  call dword ptr [ecx + 4] 
00597ed3  mov edx, dword ptr [esi] 
00597ed5  xor eax, eax 
00597ed7  push esi 
00597ed8  mov dword ptr [ebp - 0x18], eax 
00597edb  mov dword ptr [ebp - 0x1c], eax 
00597ede  mov dword ptr [ebp - 0x20], eax 
00597ee1  mov dword ptr [ebp - 0x24], eax 
00597ee4  mov dword ptr [ebp - 0x28], eax 
00597ee7  mov dword ptr [ebp - 0x2c], eax 
00597eea  mov dword ptr [ebp - 0x30], eax 
00597eed  mov dword ptr [ebp - 0x34], eax 
00597ef0  mov dword ptr [ebp - 0x44], eax 
00597ef3  mov dword ptr [ebp - 0x54], eax 
00597ef6  call dword ptr [edx + 0x320] 
00597efc  mov ebx, dword ptr [0x5ea358] 
00597f02  push eax 
00597f03  lea eax, [ebp - 0x1c] 
00597f06  push eax 
00597f07  call ebx 
00597f09  mov edi, eax 
00597f0b  mov eax, dword ptr [ebp + 0xc] 
00597f0e  mov ecx, dword ptr [edi] 
00597f10  lea edx, [ebp - 0x20] 
00597f13  push edx 
00597f14  xor edx, edx 
00597f16  mov dx, word ptr [eax] 
00597f19  push edx 
00597f1a  push edi 
00597f1b  call dword ptr [ecx + 0x40] 
00597f1e  test eax, eax 
00597f20  jge 0x597f31 
00597f22  push 0x40 
00597f24  push 0x40dadc 
00597f29  push edi 
00597f2a  push eax 
00597f2b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00597f31  mov eax, dword ptr [ebp - 0x20] 
00597f34  mov ecx, dword ptr [eax] 
00597f36  lea edx, [ebp - 0x18] 
00597f39  push edx 
00597f3a  push eax 
00597f3b  mov edi, eax 
00597f3d  call dword ptr [ecx + 0x1b8] 
00597f43  test eax, eax 
00597f45  jge 0x597f59 
00597f47  push 0x1b8 
00597f4c  push 0x40d8e0 
00597f51  push edi 
00597f52  push eax 
00597f53  call dword ptr [0x5ea324] __vbaHresultCheckObj
00597f59  mov eax, dword ptr [ebp - 0x18] 
00597f5c  push eax 
00597f5d  push 0x410c44 
00597f62  call dword ptr [0x5ea3bc] __vbaStrCmp
00597f68  mov edi, eax 
00597f6a  neg edi 
00597f6c  sbb edi, edi 
00597f6e  inc edi 
00597f6f  lea ecx, [ebp - 0x18] 
00597f72  neg edi 
00597f74  call dword ptr [0x5ea510] __vbaFreeStr
00597f7a  lea ecx, [ebp - 0x20] 
00597f7d  push ecx 
00597f7e  lea edx, [ebp - 0x1c] 
00597f81  push edx 
00597f82  push 2 
00597f84  call dword ptr [0x5ea300] __vbaFreeObjList
00597f8a  add esp, 0xc 
00597f8d  test di, di 
00597f90  je 0x5980cf 
00597f96  mov eax, dword ptr [esi] 
00597f98  push esi 
00597f99  call dword ptr [eax + 0x320] 
00597f9f  push eax 
00597fa0  lea ecx, [ebp - 0x2c] 
00597fa3  push ecx 
00597fa4  call ebx 
00597fa6  mov ecx, dword ptr [ebp + 0xc] 
00597fa9  mov edi, eax 
00597fab  mov edx, dword ptr [edi] 
00597fad  lea eax, [ebp - 0x30] 
00597fb0  push eax 
00597fb1  xor eax, eax 
00597fb3  mov ax, word ptr [ecx] 
00597fb6  push eax 
00597fb7  push edi 
00597fb8  call dword ptr [edx + 0x40] 
00597fbb  test eax, eax 
00597fbd  jge 0x597fce 
00597fbf  push 0x40 
00597fc1  push 0x40dadc 
00597fc6  push edi 
00597fc7  push eax 
00597fc8  call dword ptr [0x5ea324] __vbaHresultCheckObj
00597fce  mov ecx, dword ptr [ebp - 0x30] 
00597fd1  mov edx, dword ptr [esi] 
00597fd3  push 0x40c928 
00597fd8  push 0 
00597fda  push 4 
00597fdc  push esi 
00597fdd  mov dword ptr [ebp - 0x80], ecx 
00597fe0  call dword ptr [edx + 0x36c] 
00597fe6  push eax 
00597fe7  lea eax, [ebp - 0x1c] 
00597fea  push eax 
00597feb  call ebx 
00597fed  push eax 
00597fee  lea ecx, [ebp - 0x44] 
00597ff1  push ecx 
00597ff2  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00597ff8  add esp, 0x10 
00597ffb  push eax 
00597ffc  call dword ptr [0x5ea3d4] __vbaCastObjVar
00598002  push eax 
00598003  lea edx, [ebp - 0x20] 
00598006  push edx 
00598007  call ebx 
00598009  lea ecx, [ebp - 0x24] 
0059800c  push ecx 
0059800d  lea edx, [ebp - 0x54] 
00598010  mov edi, eax 
00598012  push edx 
00598013  mov dword ptr [ebp - 0x4c], 0x17 
0059801a  mov dword ptr [ebp - 0x54], 2 
00598021  mov eax, dword ptr [edi] 
00598023  push edi 
00598024  call dword ptr [eax + 0x24] 
00598027  test eax, eax 
00598029  jge 0x59803a 
0059802b  push 0x24 
0059802d  push 0x40c928 
00598032  push edi 
00598033  push eax 
00598034  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059803a  mov eax, dword ptr [ebp - 0x24] 
0059803d  mov ecx, dword ptr [eax] 
0059803f  lea edx, [ebp - 0x28] 
00598042  push edx 
00598043  push eax 
00598044  mov edi, eax 
00598046  call dword ptr [ecx + 0x34] 
00598049  test eax, eax 
0059804b  jge 0x59805c 
0059804d  push 0x34 
0059804f  push 0x40c970 
00598054  push edi 
00598055  push eax 
00598056  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059805c  mov eax, dword ptr [ebp - 0x28] 
0059805f  mov ecx, dword ptr [ebp - 0x80] 
00598062  push eax 
00598063  lea edx, [ebp - 0x34] 
00598066  mov dword ptr [ebp - 0x28], 0 
0059806d  mov edi, dword ptr [ecx] 
0059806f  push edx 
00598070  call ebx 
00598072  push eax 
00598073  mov dword ptr [ebp - 0x98], edi 
00598079  mov edi, dword ptr [ebp - 0x80] 
0059807c  mov eax, dword ptr [ebp - 0x98] 
00598082  push edi 
00598083  call dword ptr [eax + 0x64] 
00598086  test eax, eax 
00598088  jge 0x598099 
0059808a  push 0x64 
0059808c  push 0x40d8e0 
00598091  push edi 
00598092  push eax 
00598093  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598099  lea ecx, [ebp - 0x30] 
0059809c  push ecx 
0059809d  lea edx, [ebp - 0x34] 
005980a0  push edx 
005980a1  lea eax, [ebp - 0x2c] 
005980a4  push eax 
005980a5  lea ecx, [ebp - 0x24] 
005980a8  push ecx 
005980a9  lea edx, [ebp - 0x20] 
005980ac  push edx 
005980ad  lea eax, [ebp - 0x1c] 
005980b0  push eax 
005980b1  push 6 
005980b3  call dword ptr [0x5ea300] __vbaFreeObjList
005980b9  add esp, 0x1c 
005980bc  lea ecx, [ebp - 0x54] 
005980bf  push ecx 
005980c0  lea edx, [ebp - 0x44] 
005980c3  push edx 
005980c4  push 2 
005980c6  call dword ptr [0x5ea2f0] __vbaFreeVarList
005980cc  add esp, 0xc 
005980cf  mov eax, dword ptr [esi] 
005980d1  push esi 
005980d2  call dword ptr [eax + 0x320] 
005980d8  push eax 
005980d9  lea ecx, [ebp - 0x1c] 
005980dc  push ecx 
005980dd  call ebx 
005980df  mov ecx, dword ptr [ebp + 0xc] 
005980e2  mov edi, eax 
005980e4  mov edx, dword ptr [edi] 
005980e6  lea eax, [ebp - 0x20] 
005980e9  push eax 
005980ea  xor eax, eax 
005980ec  mov ax, word ptr [ecx] 
005980ef  push eax 
005980f0  push edi 
005980f1  call dword ptr [edx + 0x40] 
005980f4  test eax, eax 
005980f6  jge 0x598107 
005980f8  push 0x40 
005980fa  push 0x40dadc 
005980ff  push edi 
00598100  push eax 
00598101  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598107  mov eax, dword ptr [ebp - 0x20] 
0059810a  mov ecx, dword ptr [eax] 
0059810c  lea edx, [ebp - 0x18] 
0059810f  push edx 
00598110  push eax 
00598111  mov edi, eax 
00598113  call dword ptr [ecx + 0x1b8] 
00598119  test eax, eax 
0059811b  jge 0x59812f 
0059811d  push 0x1b8 
00598122  push 0x40d8e0 
00598127  push edi 
00598128  push eax 
00598129  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059812f  mov eax, dword ptr [ebp - 0x18] 
00598132  push eax 
00598133  push 0x410c54 
00598138  call dword ptr [0x5ea3bc] __vbaStrCmp
0059813e  mov edi, eax 
00598140  neg edi 
00598142  sbb edi, edi 
00598144  inc edi 
00598145  lea ecx, [ebp - 0x18] 
00598148  neg edi 
0059814a  call dword ptr [0x5ea510] __vbaFreeStr
00598150  lea ecx, [ebp - 0x20] 
00598153  push ecx 
00598154  lea edx, [ebp - 0x1c] 
00598157  push edx 
00598158  push 2 
0059815a  call dword ptr [0x5ea300] __vbaFreeObjList
00598160  add esp, 0xc 
00598163  test di, di 
00598166  je 0x598290 
0059816c  mov eax, dword ptr [esi] 
0059816e  push esi 
0059816f  call dword ptr [eax + 0x320] 
00598175  push eax 
00598176  lea ecx, [ebp - 0x2c] 
00598179  push ecx 
0059817a  call ebx 
0059817c  mov ecx, dword ptr [ebp + 0xc] 
0059817f  mov edi, eax 
00598181  mov edx, dword ptr [edi] 
00598183  lea eax, [ebp - 0x30] 
00598186  push eax 
00598187  xor eax, eax 
00598189  mov ax, word ptr [ecx] 
0059818c  push eax 
0059818d  push edi 
0059818e  call dword ptr [edx + 0x40] 
00598191  test eax, eax 
00598193  jge 0x5981a4 
00598195  push 0x40 
00598197  push 0x40dadc 
0059819c  push edi 
0059819d  push eax 
0059819e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005981a4  mov ecx, dword ptr [esi] 
005981a6  mov edi, dword ptr [ebp - 0x30] 
005981a9  push 0x40c928 
005981ae  push 0 
005981b0  push 4 
005981b2  push esi 
005981b3  call dword ptr [ecx + 0x36c] 
005981b9  push eax 
005981ba  lea edx, [ebp - 0x1c] 
005981bd  push edx 
005981be  call ebx 
005981c0  push eax 
005981c1  lea eax, [ebp - 0x44] 
005981c4  push eax 
005981c5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005981cb  add esp, 0x10 
005981ce  push eax 
005981cf  call dword ptr [0x5ea3d4] __vbaCastObjVar
005981d5  push eax 
005981d6  lea ecx, [ebp - 0x20] 
005981d9  push ecx 
005981da  call ebx 
005981dc  mov esi, eax 
005981de  lea eax, [ebp - 0x24] 
005981e1  push eax 
005981e2  lea ecx, [ebp - 0x54] 
005981e5  push ecx 
005981e6  mov dword ptr [ebp - 0x4c], 0x18 
005981ed  mov dword ptr [ebp - 0x54], 2 
005981f4  mov edx, dword ptr [esi] 
005981f6  push esi 
005981f7  call dword ptr [edx + 0x24] 
005981fa  test eax, eax 
005981fc  jge 0x59820d 
005981fe  push 0x24 
00598200  push 0x40c928 
00598205  push esi 
00598206  push eax 
00598207  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059820d  mov eax, dword ptr [ebp - 0x24] 
00598210  mov edx, dword ptr [eax] 
00598212  lea ecx, [ebp - 0x28] 
00598215  push ecx 
00598216  push eax 
00598217  mov esi, eax 
00598219  call dword ptr [edx + 0x34] 
0059821c  test eax, eax 
0059821e  jge 0x59822f 
00598220  push 0x34 
00598222  push 0x40c970 
00598227  push esi 
00598228  push eax 
00598229  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059822f  mov eax, dword ptr [ebp - 0x28] 
00598232  push eax 
00598233  lea edx, [ebp - 0x34] 
00598236  mov dword ptr [ebp - 0x28], 0 
0059823d  mov esi, dword ptr [edi] 
0059823f  push edx 
00598240  call ebx 
00598242  push eax 
00598243  push edi 
00598244  call dword ptr [esi + 0x64] 
00598247  test eax, eax 
00598249  jge 0x59825a 
0059824b  push 0x64 
0059824d  push 0x40d8e0 
00598252  push edi 
00598253  push eax 
00598254  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059825a  lea eax, [ebp - 0x30] 
0059825d  push eax 
0059825e  lea ecx, [ebp - 0x34] 
00598261  push ecx 
00598262  lea edx, [ebp - 0x2c] 
00598265  push edx 
00598266  lea eax, [ebp - 0x24] 
00598269  push eax 
0059826a  lea ecx, [ebp - 0x20] 
0059826d  push ecx 
0059826e  lea edx, [ebp - 0x1c] 
00598271  push edx 
00598272  push 6 
00598274  call dword ptr [0x5ea300] __vbaFreeObjList
0059827a  add esp, 0x1c 
0059827d  lea eax, [ebp - 0x54] 
00598280  push eax 
00598281  lea ecx, [ebp - 0x44] 
00598284  push ecx 
00598285  push 2 
00598287  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059828d  add esp, 0xc 
00598290  mov dword ptr [ebp - 4], 0 
00598297  push 0x5982e3 
0059829c  jmp 0x5982e2 
0059829e  lea ecx, [ebp - 0x18] 
005982a1  call dword ptr [0x5ea510] __vbaFreeStr
005982a7  lea edx, [ebp - 0x34] 
005982aa  push edx 
005982ab  lea eax, [ebp - 0x30] 
005982ae  push eax 
005982af  lea ecx, [ebp - 0x2c] 
005982b2  push ecx 
005982b3  lea edx, [ebp - 0x28] 
005982b6  push edx 
005982b7  lea eax, [ebp - 0x24] 
005982ba  push eax 
005982bb  lea ecx, [ebp - 0x20] 
005982be  push ecx 
005982bf  lea edx, [ebp - 0x1c] 
005982c2  push edx 
005982c3  push 7 
005982c5  call dword ptr [0x5ea300] __vbaFreeObjList
005982cb  add esp, 0x20 
005982ce  lea eax, [ebp - 0x54] 
005982d1  push eax 
005982d2  lea ecx, [ebp - 0x44] 
005982d5  push ecx 
005982d6  push 2 
005982d8  call dword ptr [0x5ea2f0] __vbaFreeVarList
005982de  add esp, 0xc 
005982e1  ret  
005982e2  ret  
005982e3  mov eax, dword ptr [ebp + 8] 
005982e6  mov edx, dword ptr [eax] 
005982e8  push eax 
005982e9  call dword ptr [edx + 8] 
005982ec  mov ecx, dword ptr [ebp - 0x14] 
005982ef  mov eax, dword ptr [ebp - 4] 
005982f2  pop edi 
005982f3  pop esi 
005982f4  mov dword ptr fs:[0], ecx 
005982fb  pop ebx 
005982fc  mov esp, ebp 
005982fe  pop ebp 
005982ff  ret 0x18 
00598302  nop  
00598303  nop  
00598304  nop  
00598305  nop  
00598306  nop  
00598307  nop  
00598308  nop  
00598309  nop  
0059830a  nop  
0059830b  nop  
0059830c  nop  
0059830d  nop  
0059830e  nop  
0059830f  nop  
