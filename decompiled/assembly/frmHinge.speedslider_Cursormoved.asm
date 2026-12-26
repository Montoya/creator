0057ac20  push ebp 
0057ac21  mov ebp, esp 
0057ac23  sub esp, 0xc 
0057ac26  push 0x402376 
0057ac2b  mov eax, dword ptr fs:[0] 
0057ac31  push eax 
0057ac32  mov dword ptr fs:[0], esp 
0057ac39  sub esp, 0x94 
0057ac3f  push ebx 
0057ac40  push esi 
0057ac41  mov esi, dword ptr [ebp + 8] 
0057ac44  push edi 
0057ac45  mov eax, esi 
0057ac47  and esi, 0xfffffffe 
0057ac4a  mov ecx, dword ptr [esi] 
0057ac4c  mov dword ptr [ebp - 0xc], esp 
0057ac4f  and eax, 1 
0057ac52  mov dword ptr [ebp - 8], 0x401640 
0057ac59  push esi 
0057ac5a  mov dword ptr [ebp - 4], eax 
0057ac5d  mov dword ptr [ebp + 8], esi 
0057ac60  call dword ptr [ecx + 4] 
0057ac63  xor ebx, ebx 
0057ac65  push 0x5e017c 
0057ac6a  lea edx, [ebp - 0x78] 
0057ac6d  mov dword ptr [ebp - 0x78], ebx 
0057ac70  push edx 
0057ac71  mov dword ptr [ebp - 0x24], ebx 
0057ac74  mov dword ptr [ebp - 0x28], ebx 
0057ac77  mov dword ptr [ebp - 0x38], ebx 
0057ac7a  mov dword ptr [ebp - 0x48], ebx 
0057ac7d  mov dword ptr [ebp - 0x58], ebx 
0057ac80  mov dword ptr [ebp - 0x68], ebx 
0057ac83  mov dword ptr [ebp - 0x88], ebx 
0057ac89  mov dword ptr [ebp - 0x98], ebx 
0057ac8f  mov dword ptr [ebp - 0x70], 1 
0057ac96  mov dword ptr [ebp - 0x78], 0x8002 
0057ac9d  call dword ptr [0x5ea49c] __vbaVarTstNe
0057aca3  test ax, ax 
0057aca6  je 0x57af40 
0057acac  cmp word ptr [esi + 0x90], bx 
0057acb3  jne 0x57af40 
0057acb9  cmp word ptr [esi + 0x92], bx 
0057acc0  jne 0x57ad1a 
0057acc2  cmp dword ptr [0x5e0574], ebx 
0057acc8  jne 0x57acda 
0057acca  push 0x5e0574 
0057accf  push 0x402f1c 
0057acd4  call dword ptr [0x5ea460] __vbaNew2
0057acda  mov edi, dword ptr [0x5e0574] 
0057ace0  mov edx, 0x5e0458 
0057ace5  lea ecx, [ebp - 0x38] 
0057ace8  call dword ptr [0x5ea4d0] __vbaVarCopy
0057acee  mov eax, dword ptr [edi] 
0057acf0  lea ecx, [ebp - 0x38] 
0057acf3  push ecx 
0057acf4  push edi 
0057acf5  call dword ptr [eax + 0x6fc] 
0057acfb  cmp eax, ebx 
0057acfd  jge 0x57ad11 
0057acff  push 0x6fc 
0057ad04  push 0x40cbb8 
0057ad09  push edi 
0057ad0a  push eax 
0057ad0b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057ad11  lea ecx, [ebp - 0x38] 
0057ad14  call dword ptr [0x5ea2d8] __vbaFreeVar
0057ad1a  mov edx, dword ptr [esi] 
0057ad1c  push ebx 
0057ad1d  push 0x68030000 
0057ad22  push esi 
0057ad23  mov word ptr [esi + 0x92], 0xffff 
0057ad2c  call dword ptr [edx + 0x340] 
0057ad32  mov ebx, dword ptr [0x5ea358] 
0057ad38  push eax 
0057ad39  lea eax, [ebp - 0x28] 
0057ad3c  push eax 
0057ad3d  call ebx 
0057ad3f  push eax 
0057ad40  lea ecx, [ebp - 0x38] 
0057ad43  push ecx 
0057ad44  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057ad4a  add esp, 0x10 
0057ad4d  push eax 
0057ad4e  call dword ptr [0x5ea450] __vbaI2Var
0057ad54  imul ax, ax, 2 
0057ad58  jo 0x57af99 
0057ad5e  sub ax, 0x64 
0057ad62  jo 0x57af99 
0057ad68  mov edi, 2 
0057ad6d  lea edx, [ebp - 0x78] 
0057ad70  lea ecx, [ebp - 0x24] 
0057ad73  mov word ptr [ebp - 0x70], ax 
0057ad77  mov dword ptr [ebp - 0x78], edi 
0057ad7a  call dword ptr [0x5ea2cc] __vbaVarMove
0057ad80  lea ecx, [ebp - 0x28] 
0057ad83  call dword ptr [0x5ea514] __vbaFreeObj
0057ad89  lea ecx, [ebp - 0x38] 
0057ad8c  call dword ptr [0x5ea2d8] __vbaFreeVar
0057ad92  lea edx, [ebp - 0x24] 
0057ad95  push edx 
0057ad96  mov dword ptr [ebp - 0x80], 0x280a 
0057ad9d  mov dword ptr [ebp - 0x88], edi 
0057ada3  mov dword ptr [ebp - 0x70], 0x64 
0057adaa  mov dword ptr [ebp - 0x78], edi 
0057adad  call dword ptr [0x5ea48c] __vbaR8Var
0057adb3  sub esp, 8 
0057adb6  fstp qword ptr [esp] 
0057adb9  call dword ptr [0x5ea304] __vbaR8Sgn
0057adbf  mov word ptr [ebp - 0x90], ax 
0057adc6  lea eax, [ebp - 0x88] 
0057adcc  push eax 
0057adcd  lea ecx, [ebp - 0x78] 
0057add0  push ecx 
0057add1  lea edx, [ebp - 0x24] 
0057add4  push edx 
0057add5  lea eax, [ebp - 0x38] 
0057add8  mov dword ptr [ebp - 0x98], edi 
0057adde  mov edi, dword ptr [0x5ea414] 
0057ade4  push eax 
0057ade5  call edi 
0057ade7  push eax 
0057ade8  lea ecx, [ebp - 0x48] 
0057adeb  push ecx 
0057adec  call dword ptr [0x5ea3b0] __vbaVarAbs
0057adf2  push eax 
0057adf3  lea edx, [ebp - 0x58] 
0057adf6  push edx 
0057adf7  call dword ptr [0x5ea2a8] __vbaVarSub
0057adfd  push eax 
0057adfe  lea eax, [ebp - 0x98] 
0057ae04  push eax 
0057ae05  lea ecx, [ebp - 0x68] 
0057ae08  push ecx 
0057ae09  call edi 
0057ae0b  push eax 
0057ae0c  call dword ptr [0x5ea4a0] __vbaI4Var
0057ae12  mov dword ptr [esi + 0x84], eax 
0057ae18  mov eax, dword ptr [0x5e0588] 
0057ae1d  test eax, eax 
0057ae1f  jne 0x57ae31 
0057ae21  push 0x5e0588 
0057ae26  push 0x4090f8 
0057ae2b  call dword ptr [0x5ea460] __vbaNew2
0057ae31  mov edi, dword ptr [0x5e0588] 
0057ae37  mov edx, dword ptr [edi] 
0057ae39  lea eax, [ebp - 0x38] 
0057ae3c  push eax 
0057ae3d  push edi 
0057ae3e  call dword ptr [edx + 0x754] 
0057ae44  test eax, eax 
0057ae46  jge 0x57ae5a 
0057ae48  push 0x754 
0057ae4d  push 0x40cc9c 
0057ae52  push edi 
0057ae53  push eax 
0057ae54  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057ae5a  lea ecx, [ebp - 0x38] 
0057ae5d  push ecx 
0057ae5e  call dword ptr [0x5ea2e8] __vbaStrVarMove
0057ae64  fild dword ptr [esi + 0x84] 
0057ae6a  mov dword ptr [ebp - 0x40], eax 
0057ae6d  mov eax, 8 
0057ae72  mov dword ptr [ebp - 0x48], eax 
0057ae75  fstp dword ptr [ebp - 0x80] 
0057ae78  mov dword ptr [ebp - 0x78], eax 
0057ae7b  mov eax, dword ptr [0x5e0588] 
0057ae80  test eax, eax 
0057ae82  mov dword ptr [ebp - 0x70], 0x40f594 
0057ae89  mov dword ptr [ebp - 0x88], 4 
0057ae93  jne 0x57aeaa 
0057ae95  push 0x5e0588 
0057ae9a  push 0x4090f8 
0057ae9f  call dword ptr [0x5ea460] __vbaNew2
0057aea5  mov eax, dword ptr [0x5e0588] 
0057aeaa  mov ecx, dword ptr [ebp - 0x48] 
0057aead  sub esp, 0x10 
0057aeb0  mov edx, esp 
0057aeb2  mov dword ptr [edx], ecx 
0057aeb4  mov ecx, dword ptr [ebp - 0x44] 
0057aeb7  mov dword ptr [edx + 4], ecx 
0057aeba  mov ecx, dword ptr [ebp - 0x40] 
0057aebd  mov dword ptr [edx + 8], ecx 
0057aec0  mov ecx, dword ptr [ebp - 0x3c] 
0057aec3  mov dword ptr [edx + 0xc], ecx 
0057aec6  mov ecx, dword ptr [ebp - 0x78] 
0057aec9  sub esp, 0x10 
0057aecc  mov edx, esp 
0057aece  mov dword ptr [edx], ecx 
0057aed0  mov ecx, dword ptr [ebp - 0x74] 
0057aed3  mov dword ptr [edx + 4], ecx 
0057aed6  mov ecx, dword ptr [ebp - 0x70] 
0057aed9  mov dword ptr [edx + 8], ecx 
0057aedc  mov ecx, dword ptr [ebp - 0x6c] 
0057aedf  mov dword ptr [edx + 0xc], ecx 
0057aee2  mov ecx, dword ptr [ebp - 0x88] 
0057aee8  sub esp, 0x10 
0057aeeb  mov edx, esp 
0057aeed  mov dword ptr [edx], ecx 
0057aeef  mov ecx, dword ptr [ebp - 0x84] 
0057aef5  mov dword ptr [edx + 4], ecx 
0057aef8  mov ecx, dword ptr [ebp - 0x80] 
0057aefb  mov dword ptr [edx + 8], ecx 
0057aefe  mov ecx, dword ptr [ebp - 0x7c] 
0057af01  push 3 
0057af03  push 0x1f 
0057af05  mov dword ptr [edx + 0xc], ecx 
0057af08  mov edx, dword ptr [eax] 
0057af0a  push eax 
0057af0b  call dword ptr [edx + 0x34c] 
0057af11  push eax 
0057af12  lea eax, [ebp - 0x28] 
0057af15  push eax 
0057af16  call ebx 
0057af18  push eax 
0057af19  call dword ptr [0x5ea2e4] __vbaLateIdCall
0057af1f  add esp, 0x3c 
0057af22  lea ecx, [ebp - 0x28] 
0057af25  call dword ptr [0x5ea514] __vbaFreeObj
0057af2b  lea ecx, [ebp - 0x48] 
0057af2e  push ecx 
0057af2f  lea edx, [ebp - 0x38] 
0057af32  push edx 
0057af33  push 2 
0057af35  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057af3b  add esp, 0xc 
0057af3e  xor ebx, ebx 
0057af40  mov dword ptr [ebp - 4], ebx 
0057af43  wait  
0057af44  push 0x57af7a 
0057af49  jmp 0x57af70 
0057af4b  lea ecx, [ebp - 0x28] 
0057af4e  call dword ptr [0x5ea514] __vbaFreeObj
0057af54  lea eax, [ebp - 0x68] 
0057af57  push eax 
0057af58  lea ecx, [ebp - 0x58] 
0057af5b  push ecx 
0057af5c  lea edx, [ebp - 0x48] 
0057af5f  push edx 
0057af60  lea eax, [ebp - 0x38] 
0057af63  push eax 
0057af64  push 4 
0057af66  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057af6c  add esp, 0x14 
0057af6f  ret  
0057af70  lea ecx, [ebp - 0x24] 
0057af73  jmp dword ptr [0x5ea2d8] __vbaFreeVar
0057af79  ret  
0057af7a  mov eax, dword ptr [ebp + 8] 
0057af7d  mov ecx, dword ptr [eax] 
0057af7f  push eax 
0057af80  call dword ptr [ecx + 8] 
0057af83  mov ecx, dword ptr [ebp - 0x14] 
0057af86  mov eax, dword ptr [ebp - 4] 
0057af89  pop edi 
0057af8a  pop esi 
0057af8b  mov dword ptr fs:[0], ecx 
0057af92  pop ebx 
0057af93  mov esp, ebp 
0057af95  pop ebp 
0057af96  ret 4 
0057af99  call dword ptr [0x5ea458] __vbaErrorOverflow
0057af9f  nop  
