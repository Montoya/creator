005a9220  push ebp 
005a9221  mov ebp, esp 
005a9223  sub esp, 0xc 
005a9226  push 0x402376 
005a922b  mov eax, dword ptr fs:[0] 
005a9231  push eax 
005a9232  mov dword ptr fs:[0], esp 
005a9239  sub esp, 0x74 
005a923c  push ebx 
005a923d  push esi 
005a923e  mov esi, dword ptr [ebp + 8] 
005a9241  push edi 
005a9242  mov eax, esi 
005a9244  and esi, 0xfffffffe 
005a9247  mov ecx, dword ptr [esi] 
005a9249  mov dword ptr [ebp - 0xc], esp 
005a924c  and eax, 1 
005a924f  mov dword ptr [ebp - 8], 0x401d38 
005a9256  push esi 
005a9257  mov dword ptr [ebp - 4], eax 
005a925a  mov dword ptr [ebp + 8], esi 
005a925d  call dword ptr [ecx + 4] 
005a9260  xor edi, edi 
005a9262  push 0x5e017c 
005a9267  lea edx, [ebp - 0x54] 
005a926a  mov dword ptr [ebp - 0x54], edi 
005a926d  push edx 
005a926e  mov dword ptr [ebp - 0x18], edi 
005a9271  mov dword ptr [ebp - 0x1c], edi 
005a9274  mov dword ptr [ebp - 0x20], edi 
005a9277  mov dword ptr [ebp - 0x24], edi 
005a927a  mov dword ptr [ebp - 0x34], edi 
005a927d  mov dword ptr [ebp - 0x44], edi 
005a9280  mov dword ptr [ebp - 0x64], edi 
005a9283  mov dword ptr [ebp - 0x74], edi 
005a9286  mov dword ptr [ebp - 0x78], edi 
005a9289  mov dword ptr [ebp - 0x4c], 1 
005a9290  mov dword ptr [ebp - 0x54], 0x8002 
005a9297  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a929d  test ax, ax 
005a92a0  je 0x5a92c7 
005a92a2  mov edx, 0x4116e8 
005a92a7  lea ecx, [ebp - 0x18] 
005a92aa  call dword ptr [0x5ea474] __vbaStrCopy
005a92b0  lea eax, [ebp - 0x18] 
005a92b3  push eax 
005a92b4  call 0x5b0550 
005a92b9  lea ecx, [ebp - 0x18] 
005a92bc  call dword ptr [0x5ea510] __vbaFreeStr
005a92c2  jmp 0x5a96ee 
005a92c7  call 0x5abb80 
005a92cc  mov eax, dword ptr [0x5e0588] 
005a92d1  test eax, eax 
005a92d3  mov ebx, 2 
005a92d8  mov dword ptr [ebp - 0x4c], 0xf 
005a92df  mov dword ptr [ebp - 0x54], ebx 
005a92e2  mov edi, 1 
005a92e7  jne 0x5a92fe 
005a92e9  push 0x5e0588 
005a92ee  push 0x4090f8 
005a92f3  call dword ptr [0x5ea460] __vbaNew2
005a92f9  mov eax, dword ptr [0x5e0588] 
005a92fe  mov edx, dword ptr [ebp - 0x54] 
005a9301  sub esp, 0x10 
005a9304  mov ecx, esp 
005a9306  mov dword ptr [ecx], edx 
005a9308  mov edx, dword ptr [ebp - 0x50] 
005a930b  mov dword ptr [ecx + 4], edx 
005a930e  mov edx, dword ptr [ebp - 0x4c] 
005a9311  mov dword ptr [ecx + 8], edx 
005a9314  mov edx, dword ptr [ebp - 0x48] 
005a9317  mov dword ptr [ecx + 0xc], edx 
005a931a  mov edx, dword ptr [ebp - 0x60] 
005a931d  sub esp, 0x10 
005a9320  mov ecx, esp 
005a9322  mov dword ptr [ecx], ebx 
005a9324  mov dword ptr [ecx + 4], edx 
005a9327  mov edx, dword ptr [ebp - 0x58] 
005a932a  push 2 
005a932c  mov dword ptr [ecx + 8], edi 
005a932f  push 5 
005a9331  mov dword ptr [ecx + 0xc], edx 
005a9334  mov ecx, dword ptr [eax] 
005a9336  push eax 
005a9337  call dword ptr [ecx + 0x34c] 
005a933d  mov edi, dword ptr [0x5ea358] 
005a9343  push eax 
005a9344  lea edx, [ebp - 0x24] 
005a9347  push edx 
005a9348  call edi 
005a934a  push eax 
005a934b  call dword ptr [0x5ea2e4] __vbaLateIdCall
005a9351  add esp, 0x2c 
005a9354  lea ecx, [ebp - 0x24] 
005a9357  call dword ptr [0x5ea514] __vbaFreeObj
005a935d  mov word ptr [0x5e00b8], 0xffff 
005a9366  cmp word ptr [esi + 0x3e], 0 
005a936b  jne 0x5a9430 
005a9371  mov eax, dword ptr [0x5e0074] 
005a9376  push eax 
005a9377  push 0x4116f8 
005a937c  call dword ptr [0x5ea318] __vbaStrCat
005a9382  mov dword ptr [ebp - 0x2c], eax 
005a9385  mov eax, dword ptr [0x5e0628] 
005a938a  test eax, eax 
005a938c  mov dword ptr [ebp - 0x34], 8 
005a9393  jne 0x5a93aa 
005a9395  push 0x5e0628 
005a939a  push 0x402d6c 
005a939f  call dword ptr [0x5ea460] __vbaNew2
005a93a5  mov eax, dword ptr [0x5e0628] 
005a93aa  mov edx, dword ptr [ebp - 0x34] 
005a93ad  sub esp, 0x10 
005a93b0  mov ecx, esp 
005a93b2  mov dword ptr [ecx], edx 
005a93b4  mov edx, dword ptr [ebp - 0x30] 
005a93b7  mov dword ptr [ecx + 4], edx 
005a93ba  mov edx, dword ptr [ebp - 0x2c] 
005a93bd  mov dword ptr [ecx + 8], edx 
005a93c0  mov edx, dword ptr [ebp - 0x28] 
005a93c3  push 1 
005a93c5  push 1 
005a93c7  mov dword ptr [ecx + 0xc], edx 
005a93ca  mov ecx, dword ptr [eax] 
005a93cc  push eax 
005a93cd  call dword ptr [ecx + 0x2fc] 
005a93d3  push eax 
005a93d4  lea edx, [ebp - 0x24] 
005a93d7  push edx 
005a93d8  call edi 
005a93da  push eax 
005a93db  lea eax, [ebp - 0x44] 
005a93de  push eax 
005a93df  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a93e5  add esp, 0x20 
005a93e8  push eax 
005a93e9  call dword ptr [0x5ea4a0] __vbaI4Var
005a93ef  mov ebx, dword ptr [0x5ea2cc] 
005a93f5  lea edx, [ebp - 0x54] 
005a93f8  mov ecx, 0x5e0324 
005a93fd  mov dword ptr [ebp - 0x4c], eax 
005a9400  mov dword ptr [ebp - 0x54], 3 
005a9407  call ebx 
005a9409  lea ecx, [ebp - 0x24] 
005a940c  call dword ptr [0x5ea514] __vbaFreeObj
005a9412  lea ecx, [ebp - 0x44] 
005a9415  push ecx 
005a9416  lea edx, [ebp - 0x34] 
005a9419  push edx 
005a941a  push 2 
005a941c  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a9422  add esp, 0xc 
005a9425  mov word ptr [esi + 0x3e], 1 
005a942b  jmp 0x5a955e 
005a9430  mov ax, word ptr [esi + 0x40] 
005a9434  add ax, 1 
005a9438  jo 0x5a974c 
005a943e  cmp ax, 6 
005a9442  mov word ptr [esi + 0x40], ax 
005a9446  jne 0x5a944e 
005a9448  mov word ptr [esi + 0x40], 0 
005a944e  mov eax, dword ptr [0x5e0074] 
005a9453  mov ebx, dword ptr [0x5ea318] 
005a9459  push eax 
005a945a  push 0x411728 
005a945f  call ebx 
005a9461  mov edx, eax 
005a9463  lea ecx, [ebp - 0x18] 
005a9466  call dword ptr [0x5ea4e8] __vbaStrMove
005a946c  mov cx, word ptr [esi + 0x40] 
005a9470  add cx, 0x3e9 
005a9475  jo 0x5a974c 
005a947b  push eax 
005a947c  push ecx 
005a947d  call dword ptr [0x5ea2b8] __vbaStrI2
005a9483  mov edx, eax 
005a9485  lea ecx, [ebp - 0x1c] 
005a9488  call dword ptr [0x5ea4e8] __vbaStrMove
005a948e  push eax 
005a948f  call ebx 
005a9491  mov edx, eax 
005a9493  lea ecx, [ebp - 0x20] 
005a9496  call dword ptr [0x5ea4e8] __vbaStrMove
005a949c  push eax 
005a949d  push 0x410264 
005a94a2  call ebx 
005a94a4  mov dword ptr [ebp - 0x2c], eax 
005a94a7  mov eax, dword ptr [0x5e0628] 
005a94ac  test eax, eax 
005a94ae  mov dword ptr [ebp - 0x34], 8 
005a94b5  jne 0x5a94cc 
005a94b7  push 0x5e0628 
005a94bc  push 0x402d6c 
005a94c1  call dword ptr [0x5ea460] __vbaNew2
005a94c7  mov eax, dword ptr [0x5e0628] 
005a94cc  mov ecx, dword ptr [ebp - 0x34] 
005a94cf  sub esp, 0x10 
005a94d2  mov edx, esp 
005a94d4  mov dword ptr [edx], ecx 
005a94d6  mov ecx, dword ptr [ebp - 0x30] 
005a94d9  mov dword ptr [edx + 4], ecx 
005a94dc  mov ecx, dword ptr [ebp - 0x2c] 
005a94df  mov dword ptr [edx + 8], ecx 
005a94e2  mov ecx, dword ptr [ebp - 0x28] 
005a94e5  push 1 
005a94e7  push 1 
005a94e9  mov dword ptr [edx + 0xc], ecx 
005a94ec  mov edx, dword ptr [eax] 
005a94ee  push eax 
005a94ef  call dword ptr [edx + 0x2fc] 
005a94f5  push eax 
005a94f6  lea eax, [ebp - 0x24] 
005a94f9  push eax 
005a94fa  call edi 
005a94fc  push eax 
005a94fd  lea ecx, [ebp - 0x44] 
005a9500  push ecx 
005a9501  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a9507  add esp, 0x20 
005a950a  push eax 
005a950b  call dword ptr [0x5ea4a0] __vbaI4Var
005a9511  mov ebx, dword ptr [0x5ea2cc] 
005a9517  lea edx, [ebp - 0x54] 
005a951a  mov ecx, 0x5e0324 
005a951f  mov dword ptr [ebp - 0x4c], eax 
005a9522  mov dword ptr [ebp - 0x54], 3 
005a9529  call ebx 
005a952b  lea edx, [ebp - 0x20] 
005a952e  push edx 
005a952f  lea eax, [ebp - 0x1c] 
005a9532  push eax 
005a9533  lea ecx, [ebp - 0x18] 
005a9536  push ecx 
005a9537  push 3 
005a9539  call dword ptr [0x5ea484] __vbaFreeStrList
005a953f  add esp, 0x10 
005a9542  lea ecx, [ebp - 0x24] 
005a9545  call dword ptr [0x5ea514] __vbaFreeObj
005a954b  lea edx, [ebp - 0x44] 
005a954e  push edx 
005a954f  lea eax, [ebp - 0x34] 
005a9552  push eax 
005a9553  push 2 
005a9555  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a955b  add esp, 0xc 
005a955e  push 0x5e0324 
005a9563  call dword ptr [0x5ea4a0] __vbaI4Var
005a9569  mov dword ptr [ebp - 0x4c], eax 
005a956c  mov eax, dword ptr [0x5e0628] 
005a9571  test eax, eax 
005a9573  mov dword ptr [ebp - 0x54], 3 
005a957a  mov dword ptr [ebp - 0x6c], 0xffffffff 
005a9581  jne 0x5a9598 
005a9583  push 0x5e0628 
005a9588  push 0x402d6c 
005a958d  call dword ptr [0x5ea460] __vbaNew2
005a9593  mov eax, dword ptr [0x5e0628] 
005a9598  mov edx, dword ptr [ebp - 0x54] 
005a959b  sub esp, 0x10 
005a959e  mov ecx, esp 
005a95a0  mov dword ptr [ecx], edx 
005a95a2  mov edx, dword ptr [ebp - 0x50] 
005a95a5  mov dword ptr [ecx + 4], edx 
005a95a8  mov edx, dword ptr [ebp - 0x4c] 
005a95ab  mov dword ptr [ecx + 8], edx 
005a95ae  mov edx, dword ptr [ebp - 0x48] 
005a95b1  mov dword ptr [ecx + 0xc], edx 
005a95b4  sub esp, 0x10 
005a95b7  mov edx, esp 
005a95b9  mov ecx, 3 
005a95be  mov dword ptr [edx], ecx 
005a95c0  mov ecx, dword ptr [ebp - 0x60] 
005a95c3  mov dword ptr [edx + 4], ecx 
005a95c6  or ecx, 0xffffffff 
005a95c9  mov dword ptr [edx + 8], ecx 
005a95cc  mov ecx, dword ptr [ebp - 0x58] 
005a95cf  mov dword ptr [edx + 0xc], ecx 
005a95d2  sub esp, 0x10 
005a95d5  mov edx, esp 
005a95d7  mov ecx, 3 
005a95dc  mov dword ptr [edx], ecx 
005a95de  mov ecx, dword ptr [ebp - 0x70] 
005a95e1  mov dword ptr [edx + 4], ecx 
005a95e4  mov ecx, dword ptr [ebp - 0x6c] 
005a95e7  mov dword ptr [edx + 8], ecx 
005a95ea  mov ecx, dword ptr [ebp - 0x68] 
005a95ed  push 3 
005a95ef  push 0xa 
005a95f1  mov dword ptr [edx + 0xc], ecx 
005a95f4  mov edx, dword ptr [eax] 
005a95f6  push eax 
005a95f7  call dword ptr [edx + 0x2fc] 
005a95fd  push eax 
005a95fe  lea eax, [ebp - 0x24] 
005a9601  push eax 
005a9602  call edi 
005a9604  push eax 
005a9605  call dword ptr [0x5ea2e4] __vbaLateIdCall
005a960b  add esp, 0x3c 
005a960e  lea ecx, [ebp - 0x24] 
005a9611  call dword ptr [0x5ea514] __vbaFreeObj
005a9617  lea edx, [ebp - 0x54] 
005a961a  mov ecx, 0x5e017c 
005a961f  mov dword ptr [ebp - 0x4c], 1 
005a9626  mov dword ptr [ebp - 0x54], 2 
005a962d  call ebx 
005a962f  mov ecx, dword ptr [esi] 
005a9631  push esi 
005a9632  call dword ptr [ecx + 0x30c] 
005a9638  push eax 
005a9639  lea edx, [ebp - 0x24] 
005a963c  push edx 
005a963d  call edi 
005a963f  mov edi, eax 
005a9641  mov ebx, dword ptr [edi] 
005a9643  push 2 
005a9645  call dword ptr [0x5ea2b8] __vbaStrI2
005a964b  mov edx, eax 
005a964d  lea ecx, [ebp - 0x18] 
005a9650  call dword ptr [0x5ea4e8] __vbaStrMove
005a9656  push eax 
005a9657  push edi 
005a9658  call dword ptr [ebx + 0xbc] 
005a965e  test eax, eax 
005a9660  jge 0x5a9674 
005a9662  push 0xbc 
005a9667  push 0x40c980 
005a966c  push edi 
005a966d  push eax 
005a966e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a9674  mov edi, dword ptr [0x5ea510] 
005a967a  lea ecx, [ebp - 0x18] 
005a967d  call edi 
005a967f  mov ebx, dword ptr [0x5ea514] 
005a9685  lea ecx, [ebp - 0x24] 
005a9688  call ebx 
005a968a  mov eax, dword ptr [esi] 
005a968c  push esi 
005a968d  call dword ptr [eax + 0x300] 
005a9693  push eax 
005a9694  lea ecx, [ebp - 0x24] 
005a9697  push ecx 
005a9698  call dword ptr [0x5ea358] __vbaObjSet
005a969e  mov esi, eax 
005a96a0  mov edx, dword ptr [esi] 
005a96a2  push -1 
005a96a4  push esi 
005a96a5  call dword ptr [edx + 0x5c] 
005a96a8  test eax, eax 
005a96aa  jge 0x5a96bb 
005a96ac  push 0x5c 
005a96ae  push 0x40e0fc 
005a96b3  push esi 
005a96b4  push eax 
005a96b5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a96bb  lea ecx, [ebp - 0x24] 
005a96be  call ebx 
005a96c0  mov edx, 0x411748 
005a96c5  lea ecx, [ebp - 0x18] 
005a96c8  call dword ptr [0x5ea474] __vbaStrCopy
005a96ce  lea eax, [ebp - 0x18] 
005a96d1  push eax 
005a96d2  call 0x5b50f0 
005a96d7  lea ecx, [ebp - 0x18] 
005a96da  call edi 
005a96dc  lea ecx, [ebp - 0x78] 
005a96df  push ecx 
005a96e0  mov dword ptr [ebp - 0x78], 0xffffffff 
005a96e7  call 0x5afcd0 
005a96ec  xor edi, edi 
005a96ee  mov dword ptr [ebp - 4], edi 
005a96f1  push 0x5a972d 
005a96f6  jmp 0x5a972c 
005a96f8  lea edx, [ebp - 0x20] 
005a96fb  push edx 
005a96fc  lea eax, [ebp - 0x1c] 
005a96ff  push eax 
005a9700  lea ecx, [ebp - 0x18] 
005a9703  push ecx 
005a9704  push 3 
005a9706  call dword ptr [0x5ea484] __vbaFreeStrList
005a970c  add esp, 0x10 
005a970f  lea ecx, [ebp - 0x24] 
005a9712  call dword ptr [0x5ea514] __vbaFreeObj
005a9718  lea edx, [ebp - 0x44] 
005a971b  push edx 
005a971c  lea eax, [ebp - 0x34] 
005a971f  push eax 
005a9720  push 2 
005a9722  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a9728  add esp, 0xc 
005a972b  ret  
005a972c  ret  
005a972d  mov eax, dword ptr [ebp + 8] 
005a9730  mov ecx, dword ptr [eax] 
005a9732  push eax 
005a9733  call dword ptr [ecx + 8] 
005a9736  mov ecx, dword ptr [ebp - 0x14] 
005a9739  mov eax, dword ptr [ebp - 4] 
005a973c  pop edi 
005a973d  pop esi 
005a973e  mov dword ptr fs:[0], ecx 
005a9745  pop ebx 
005a9746  mov esp, ebp 
005a9748  pop ebp 
005a9749  ret 4 
005a974c  call dword ptr [0x5ea458] __vbaErrorOverflow
005a9752  nop  
005a9753  nop  
005a9754  nop  
005a9755  nop  
005a9756  nop  
005a9757  nop  
005a9758  nop  
005a9759  nop  
005a975a  nop  
005a975b  nop  
005a975c  nop  
005a975d  nop  
005a975e  nop  
005a975f  nop  
