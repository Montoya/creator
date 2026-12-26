0056fad0  push ebp 
0056fad1  mov ebp, esp 
0056fad3  sub esp, 0xc 
0056fad6  push 0x402376 
0056fadb  mov eax, dword ptr fs:[0] 
0056fae1  push eax 
0056fae2  mov dword ptr fs:[0], esp 
0056fae9  sub esp, 0xe4 
0056faef  push ebx 
0056faf0  push esi 
0056faf1  mov esi, dword ptr [ebp + 8] 
0056faf4  push edi 
0056faf5  mov eax, esi 
0056faf7  and esi, 0xfffffffe 
0056fafa  mov ecx, dword ptr [esi] 
0056fafc  mov dword ptr [ebp - 0xc], esp 
0056faff  and eax, 1 
0056fb02  mov dword ptr [ebp - 8], 0x401478 
0056fb09  push esi 
0056fb0a  mov dword ptr [ebp - 4], eax 
0056fb0d  mov dword ptr [ebp + 8], esi 
0056fb10  call dword ptr [ecx + 4] 
0056fb13  xor eax, eax 
0056fb15  push 0x40edd4 
0056fb1a  lea edx, [ebp - 0x2c] 
0056fb1d  push edx 
0056fb1e  mov dword ptr [ebp - 0x30], eax 
0056fb21  mov dword ptr [ebp - 0x34], eax 
0056fb24  mov dword ptr [ebp - 0x38], eax 
0056fb27  mov dword ptr [ebp - 0x3c], eax 
0056fb2a  mov dword ptr [ebp - 0x40], eax 
0056fb2d  mov dword ptr [ebp - 0x44], eax 
0056fb30  mov dword ptr [ebp - 0x48], eax 
0056fb33  mov dword ptr [ebp - 0x4c], eax 
0056fb36  mov dword ptr [ebp - 0x50], eax 
0056fb39  mov dword ptr [ebp - 0x60], eax 
0056fb3c  mov dword ptr [ebp - 0x70], eax 
0056fb3f  mov dword ptr [ebp - 0x80], eax 
0056fb42  mov dword ptr [ebp - 0x90], eax 
0056fb48  mov dword ptr [ebp - 0x94], eax 
0056fb4e  call dword ptr [0x5ea3d8] __vbaAryConstruct
0056fb54  mov eax, dword ptr [ebp - 0x20] 
0056fb57  mov edi, dword ptr [0x5ea2cc] 
0056fb5d  mov ebx, 2 
0056fb62  lea edx, [ebp - 0x80] 
0056fb65  lea ecx, [eax + 0x10] 
0056fb68  mov dword ptr [ebp - 0x78], ebx 
0056fb6b  mov dword ptr [ebp - 0x80], ebx 
0056fb6e  call edi 
0056fb70  mov ecx, dword ptr [ebp - 0x20] 
0056fb73  lea edx, [ebp - 0x80] 
0056fb76  add ecx, 0x20 
0056fb79  mov dword ptr [ebp - 0x78], 3 
0056fb80  mov dword ptr [ebp - 0x80], ebx 
0056fb83  call edi 
0056fb85  mov eax, dword ptr [ebp - 0x20] 
0056fb88  lea edx, [ebp - 0x80] 
0056fb8b  lea ecx, [eax + 0x30] 
0056fb8e  mov dword ptr [ebp - 0x78], 4 
0056fb95  mov dword ptr [ebp - 0x80], ebx 
0056fb98  call edi 
0056fb9a  mov ecx, dword ptr [ebp - 0x20] 
0056fb9d  lea edx, [ebp - 0x80] 
0056fba0  add ecx, 0x40 
0056fba3  mov dword ptr [ebp - 0x78], 5 
0056fbaa  mov dword ptr [ebp - 0x80], ebx 
0056fbad  call edi 
0056fbaf  mov eax, dword ptr [ebp - 0x20] 
0056fbb2  lea edx, [ebp - 0x80] 
0056fbb5  lea ecx, [eax + 0x50] 
0056fbb8  mov dword ptr [ebp - 0x78], 4 
0056fbbf  mov dword ptr [ebp - 0x80], ebx 
0056fbc2  call edi 
0056fbc4  mov ecx, dword ptr [ebp - 0x20] 
0056fbc7  lea edx, [ebp - 0x80] 
0056fbca  add ecx, 0x60 
0056fbcd  mov dword ptr [ebp - 0x78], 3 
0056fbd4  mov dword ptr [ebp - 0x80], ebx 
0056fbd7  call edi 
0056fbd9  mov eax, dword ptr [ebp - 0x20] 
0056fbdc  lea edx, [ebp - 0x80] 
0056fbdf  lea ecx, [eax + 0x70] 
0056fbe2  mov dword ptr [ebp - 0x78], ebx 
0056fbe5  mov dword ptr [ebp - 0x80], ebx 
0056fbe8  call edi 
0056fbea  mov ecx, dword ptr [esi] 
0056fbec  push esi 
0056fbed  call dword ptr [ecx + 0x37c] 
0056fbf3  push eax 
0056fbf4  mov edi, dword ptr [0x5ea358] 
0056fbfa  lea edx, [ebp - 0x38] 
0056fbfd  push edx 
0056fbfe  call edi 
0056fc00  lea ecx, [ebp - 0x30] 
0056fc03  mov ebx, eax 
0056fc05  mov eax, dword ptr [ebx] 
0056fc07  push ecx 
0056fc08  push ebx 
0056fc09  call dword ptr [eax + 0x70] 
0056fc0c  test eax, eax 
0056fc0e  jge 0x56fc1f 
0056fc10  push 0x70 
0056fc12  push 0x40e0fc 
0056fc17  push ebx 
0056fc18  push eax 
0056fc19  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056fc1f  mov edx, dword ptr [ebp - 0x30] 
0056fc22  push edx 
0056fc23  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056fc29  call dword ptr [0x5ea384] __vbaFpR8
0056fc2f  fcomp qword ptr [0x401248] 
0056fc35  mov dword ptr [ebp - 0xdc], 1 
0056fc3f  fnstsw ax 
0056fc41  test ah, 0x40 
0056fc44  jne 0x56fc50 
0056fc46  mov dword ptr [ebp - 0xdc], 0 
0056fc50  lea ecx, [ebp - 0x30] 
0056fc53  call dword ptr [0x5ea510] __vbaFreeStr
0056fc59  mov ebx, dword ptr [0x5ea514] 
0056fc5f  lea ecx, [ebp - 0x38] 
0056fc62  call ebx 
0056fc64  mov eax, dword ptr [ebp - 0xdc] 
0056fc6a  neg eax 
0056fc6c  test ax, ax 
0056fc6f  je 0x56fe82 
0056fc75  mov eax, dword ptr [esi] 
0056fc77  push esi 
0056fc78  call dword ptr [eax + 0x38c] 
0056fc7e  push eax 
0056fc7f  lea ecx, [ebp - 0x4c] 
0056fc82  push ecx 
0056fc83  call edi 
0056fc85  mov edx, dword ptr [esi] 
0056fc87  push 0x40c928 
0056fc8c  push 0 
0056fc8e  push 4 
0056fc90  push esi 
0056fc91  mov dword ptr [ebp - 0xb0], eax 
0056fc97  call dword ptr [edx + 0x3d4] 
0056fc9d  push eax 
0056fc9e  lea eax, [ebp - 0x38] 
0056fca1  push eax 
0056fca2  call edi 
0056fca4  push eax 
0056fca5  lea ecx, [ebp - 0x60] 
0056fca8  push ecx 
0056fca9  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056fcaf  add esp, 0x10 
0056fcb2  push eax 
0056fcb3  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056fcb9  push eax 
0056fcba  lea edx, [ebp - 0x3c] 
0056fcbd  push edx 
0056fcbe  call edi 
0056fcc0  lea ecx, [ebp - 0x40] 
0056fcc3  push ecx 
0056fcc4  lea edx, [ebp - 0x70] 
0056fcc7  mov ebx, eax 
0056fcc9  push edx 
0056fcca  mov dword ptr [ebp - 0x68], 7 
0056fcd1  mov dword ptr [ebp - 0x70], 2 
0056fcd8  mov eax, dword ptr [ebx] 
0056fcda  push ebx 
0056fcdb  call dword ptr [eax + 0x24] 
0056fcde  test eax, eax 
0056fce0  jge 0x56fcf1 
0056fce2  push 0x24 
0056fce4  push 0x40c928 
0056fce9  push ebx 
0056fcea  push eax 
0056fceb  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056fcf1  mov eax, dword ptr [ebp - 0x40] 
0056fcf4  mov ecx, dword ptr [eax] 
0056fcf6  lea edx, [ebp - 0x44] 
0056fcf9  push edx 
0056fcfa  push eax 
0056fcfb  mov ebx, eax 
0056fcfd  call dword ptr [ecx + 0x34] 
0056fd00  test eax, eax 
0056fd02  jge 0x56fd13 
0056fd04  push 0x34 
0056fd06  push 0x40c970 
0056fd0b  push ebx 
0056fd0c  push eax 
0056fd0d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056fd13  mov eax, dword ptr [ebp - 0x44] 
0056fd16  mov ecx, dword ptr [ebp - 0xb0] 
0056fd1c  push eax 
0056fd1d  lea edx, [ebp - 0x48] 
0056fd20  mov dword ptr [ebp - 0x44], 0 
0056fd27  mov ebx, dword ptr [ecx] 
0056fd29  push edx 
0056fd2a  call edi 
0056fd2c  push eax 
0056fd2d  mov dword ptr [ebp - 0xe0], ebx 
0056fd33  mov ebx, dword ptr [ebp - 0xb0] 
0056fd39  mov eax, dword ptr [ebp - 0xe0] 
0056fd3f  push ebx 
0056fd40  call dword ptr [eax + 0x5c] 
0056fd43  test eax, eax 
0056fd45  jge 0x56fd56 
0056fd47  push 0x5c 
0056fd49  push 0x40c980 
0056fd4e  push ebx 
0056fd4f  push eax 
0056fd50  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056fd56  lea ecx, [ebp - 0x4c] 
0056fd59  push ecx 
0056fd5a  lea edx, [ebp - 0x48] 
0056fd5d  push edx 
0056fd5e  lea eax, [ebp - 0x40] 
0056fd61  push eax 
0056fd62  lea ecx, [ebp - 0x3c] 
0056fd65  push ecx 
0056fd66  lea edx, [ebp - 0x38] 
0056fd69  push edx 
0056fd6a  push 5 
0056fd6c  call dword ptr [0x5ea300] __vbaFreeObjList
0056fd72  add esp, 0x18 
0056fd75  lea eax, [ebp - 0x70] 
0056fd78  push eax 
0056fd79  lea ecx, [ebp - 0x60] 
0056fd7c  push ecx 
0056fd7d  push 2 
0056fd7f  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056fd85  mov edx, dword ptr [esi] 
0056fd87  add esp, 0xc 
0056fd8a  push esi 
0056fd8b  call dword ptr [edx + 0x37c] 
0056fd91  push eax 
0056fd92  lea eax, [ebp - 0x38] 
0056fd95  push eax 
0056fd96  call edi 
0056fd98  mov ebx, dword ptr [eax] 
0056fd9a  push 1 
0056fd9c  mov dword ptr [ebp - 0xa0], eax 
0056fda2  call dword ptr [0x5ea2b8] __vbaStrI2
0056fda8  mov edx, eax 
0056fdaa  lea ecx, [ebp - 0x30] 
0056fdad  call dword ptr [0x5ea4e8] __vbaStrMove
0056fdb3  mov dword ptr [ebp - 0xe4], ebx 
0056fdb9  mov ebx, dword ptr [ebp - 0xa0] 
0056fdbf  mov ecx, dword ptr [ebp - 0xe4] 
0056fdc5  push eax 
0056fdc6  push ebx 
0056fdc7  call dword ptr [ecx + 0x74] 
0056fdca  test eax, eax 
0056fdcc  jge 0x56fddd 
0056fdce  push 0x74 
0056fdd0  push 0x40e0fc 
0056fdd5  push ebx 
0056fdd6  push eax 
0056fdd7  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056fddd  lea ecx, [ebp - 0x30] 
0056fde0  call dword ptr [0x5ea510] __vbaFreeStr
0056fde6  mov ebx, dword ptr [0x5ea514] 
0056fdec  lea ecx, [ebp - 0x38] 
0056fdef  call ebx 
0056fdf1  mov eax, dword ptr [0x5e0588] 
0056fdf6  test eax, eax 
0056fdf8  mov dword ptr [ebp - 0x78], 0 
0056fdff  mov dword ptr [ebp - 0x80], 2 
0056fe06  jne 0x56fe1d 
0056fe08  push 0x5e0588 
0056fe0d  push 0x4090f8 
0056fe12  call dword ptr [0x5ea460] __vbaNew2
0056fe18  mov eax, dword ptr [0x5e0588] 
0056fe1d  mov ecx, dword ptr [ebp - 0x80] 
0056fe20  sub esp, 0x10 
0056fe23  mov edx, esp 
0056fe25  mov dword ptr [edx], ecx 
0056fe27  mov ecx, dword ptr [ebp - 0x7c] 
0056fe2a  mov dword ptr [edx + 4], ecx 
0056fe2d  mov ecx, dword ptr [ebp - 0x78] 
0056fe30  mov dword ptr [edx + 8], ecx 
0056fe33  mov ecx, dword ptr [ebp - 0x74] 
0056fe36  mov dword ptr [edx + 0xc], ecx 
0056fe39  sub esp, 0x10 
0056fe3c  mov edx, esp 
0056fe3e  mov ecx, 2 
0056fe43  mov dword ptr [edx], ecx 
0056fe45  mov ecx, dword ptr [ebp - 0x8c] 
0056fe4b  mov dword ptr [edx + 4], ecx 
0056fe4e  mov ecx, 0x14 
0056fe53  mov dword ptr [edx + 8], ecx 
0056fe56  mov ecx, dword ptr [ebp - 0x84] 
0056fe5c  push 2 
0056fe5e  push 5 
0056fe60  mov dword ptr [edx + 0xc], ecx 
0056fe63  mov edx, dword ptr [eax] 
0056fe65  push eax 
0056fe66  call dword ptr [edx + 0x34c] 
0056fe6c  push eax 
0056fe6d  lea eax, [ebp - 0x38] 
0056fe70  push eax 
0056fe71  call edi 
0056fe73  push eax 
0056fe74  call dword ptr [0x5ea2e4] __vbaLateIdCall
0056fe7a  add esp, 0x2c 
0056fe7d  lea ecx, [ebp - 0x38] 
0056fe80  call ebx 
0056fe82  mov ecx, dword ptr [esi] 
0056fe84  push esi 
0056fe85  call dword ptr [ecx + 0x37c] 
0056fe8b  push eax 
0056fe8c  lea edx, [ebp - 0x38] 
0056fe8f  push edx 
0056fe90  call edi 
0056fe92  mov ecx, dword ptr [eax] 
0056fe94  lea edx, [ebp - 0x30] 
0056fe97  push edx 
0056fe98  push eax 
0056fe99  mov dword ptr [ebp - 0xa0], eax 
0056fe9f  call dword ptr [ecx + 0x70] 
0056fea2  test eax, eax 
0056fea4  jge 0x56febb 
0056fea6  mov ecx, dword ptr [ebp - 0xa0] 
0056feac  push 0x70 
0056feae  push 0x40e0fc 
0056feb3  push ecx 
0056feb4  push eax 
0056feb5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056febb  mov edx, dword ptr [ebp - 0x30] 
0056febe  push edx 
0056febf  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056fec5  call dword ptr [0x5ea384] __vbaFpR8
0056fecb  fcomp qword ptr [0x401270] 
0056fed1  mov dword ptr [ebp - 0xe8], 1 
0056fedb  fnstsw ax 
0056fedd  test ah, 0x40 
0056fee0  jne 0x56feec 
0056fee2  mov dword ptr [ebp - 0xe8], 0 
0056feec  lea ecx, [ebp - 0x30] 
0056feef  call dword ptr [0x5ea510] __vbaFreeStr
0056fef5  lea ecx, [ebp - 0x38] 
0056fef8  call ebx 
0056fefa  mov eax, dword ptr [ebp - 0xe8] 
0056ff00  neg eax 
0056ff02  test ax, ax 
0056ff05  mov eax, dword ptr [esi] 
0056ff07  push esi 
0056ff08  je 0x5701d3 
0056ff0e  call dword ptr [eax + 0x37c] 
0056ff14  push eax 
0056ff15  lea ecx, [ebp - 0x38] 
0056ff18  push ecx 
0056ff19  call edi 
0056ff1b  mov ebx, dword ptr [eax] 
0056ff1d  push 0 
0056ff1f  mov dword ptr [ebp - 0xa0], eax 
0056ff25  call dword ptr [0x5ea2b8] __vbaStrI2
0056ff2b  mov edx, eax 
0056ff2d  lea ecx, [ebp - 0x30] 
0056ff30  call dword ptr [0x5ea4e8] __vbaStrMove
0056ff36  mov dword ptr [ebp - 0xec], ebx 
0056ff3c  mov ebx, dword ptr [ebp - 0xa0] 
0056ff42  mov edx, dword ptr [ebp - 0xec] 
0056ff48  push eax 
0056ff49  push ebx 
0056ff4a  call dword ptr [edx + 0x74] 
0056ff4d  test eax, eax 
0056ff4f  jge 0x56ff60 
0056ff51  push 0x74 
0056ff53  push 0x40e0fc 
0056ff58  push ebx 
0056ff59  push eax 
0056ff5a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056ff60  lea ecx, [ebp - 0x30] 
0056ff63  call dword ptr [0x5ea510] __vbaFreeStr
0056ff69  lea ecx, [ebp - 0x38] 
0056ff6c  call dword ptr [0x5ea514] __vbaFreeObj
0056ff72  mov eax, dword ptr [esi] 
0056ff74  push esi 
0056ff75  call dword ptr [eax + 0x398] 
0056ff7b  push eax 
0056ff7c  lea ecx, [ebp - 0x4c] 
0056ff7f  push ecx 
0056ff80  call edi 
0056ff82  mov edx, dword ptr [esi] 
0056ff84  push 0x40c928 
0056ff89  push 0 
0056ff8b  push 4 
0056ff8d  push esi 
0056ff8e  mov dword ptr [ebp - 0xb0], eax 
0056ff94  call dword ptr [edx + 0x3d4] 
0056ff9a  push eax 
0056ff9b  lea eax, [ebp - 0x38] 
0056ff9e  push eax 
0056ff9f  call edi 
0056ffa1  push eax 
0056ffa2  lea ecx, [ebp - 0x60] 
0056ffa5  push ecx 
0056ffa6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056ffac  add esp, 0x10 
0056ffaf  push eax 
0056ffb0  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056ffb6  push eax 
0056ffb7  lea edx, [ebp - 0x3c] 
0056ffba  push edx 
0056ffbb  call edi 
0056ffbd  lea ecx, [ebp - 0x40] 
0056ffc0  push ecx 
0056ffc1  lea edx, [ebp - 0x70] 
0056ffc4  mov ebx, eax 
0056ffc6  push edx 
0056ffc7  mov dword ptr [ebp - 0x68], 1 
0056ffce  mov dword ptr [ebp - 0x70], 2 
0056ffd5  mov eax, dword ptr [ebx] 
0056ffd7  push ebx 
0056ffd8  call dword ptr [eax + 0x24] 
0056ffdb  test eax, eax 
0056ffdd  jge 0x56ffee 
0056ffdf  push 0x24 
0056ffe1  push 0x40c928 
0056ffe6  push ebx 
0056ffe7  push eax 
0056ffe8  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056ffee  mov eax, dword ptr [ebp - 0x40] 
0056fff1  mov ecx, dword ptr [eax] 
0056fff3  lea edx, [ebp - 0x44] 
0056fff6  push edx 
0056fff7  push eax 
0056fff8  mov ebx, eax 
0056fffa  call dword ptr [ecx + 0x34] 
0056fffd  test eax, eax 
0056ffff  jge 0x570010 
00570001  push 0x34 
00570003  push 0x40c970 
00570008  push ebx 
00570009  push eax 
0057000a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570010  mov eax, dword ptr [ebp - 0x44] 
00570013  mov ecx, dword ptr [ebp - 0xb0] 
00570019  push eax 
0057001a  lea edx, [ebp - 0x48] 
0057001d  mov dword ptr [ebp - 0x44], 0 
00570024  mov ebx, dword ptr [ecx] 
00570026  push edx 
00570027  call edi 
00570029  push eax 
0057002a  mov dword ptr [ebp - 0xf0], ebx 
00570030  mov ebx, dword ptr [ebp - 0xb0] 
00570036  mov eax, dword ptr [ebp - 0xf0] 
0057003c  push ebx 
0057003d  call dword ptr [eax + 0x5c] 
00570040  test eax, eax 
00570042  jge 0x570053 
00570044  push 0x5c 
00570046  push 0x40c980 
0057004b  push ebx 
0057004c  push eax 
0057004d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570053  lea ecx, [ebp - 0x4c] 
00570056  push ecx 
00570057  lea edx, [ebp - 0x48] 
0057005a  push edx 
0057005b  lea eax, [ebp - 0x40] 
0057005e  push eax 
0057005f  lea ecx, [ebp - 0x3c] 
00570062  push ecx 
00570063  lea edx, [ebp - 0x38] 
00570066  push edx 
00570067  push 5 
00570069  call dword ptr [0x5ea300] __vbaFreeObjList
0057006f  add esp, 0x18 
00570072  lea eax, [ebp - 0x70] 
00570075  push eax 
00570076  lea ecx, [ebp - 0x60] 
00570079  push ecx 
0057007a  push 2 
0057007c  call dword ptr [0x5ea2f0] __vbaFreeVarList
00570082  mov edx, dword ptr [esi] 
00570084  add esp, 0xc 
00570087  push esi 
00570088  call dword ptr [edx + 0x38c] 
0057008e  push eax 
0057008f  lea eax, [ebp - 0x4c] 
00570092  push eax 
00570093  call edi 
00570095  mov ecx, dword ptr [esi] 
00570097  push 0x40c928 
0057009c  push 0 
0057009e  push 4 
005700a0  push esi 
005700a1  mov dword ptr [ebp - 0xb0], eax 
005700a7  call dword ptr [ecx + 0x3d4] 
005700ad  push eax 
005700ae  lea edx, [ebp - 0x38] 
005700b1  push edx 
005700b2  call edi 
005700b4  push eax 
005700b5  lea eax, [ebp - 0x60] 
005700b8  push eax 
005700b9  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005700bf  add esp, 0x10 
005700c2  push eax 
005700c3  call dword ptr [0x5ea3d4] __vbaCastObjVar
005700c9  push eax 
005700ca  lea ecx, [ebp - 0x3c] 
005700cd  push ecx 
005700ce  call edi 
005700d0  mov ebx, eax 
005700d2  lea eax, [ebp - 0x40] 
005700d5  push eax 
005700d6  lea ecx, [ebp - 0x70] 
005700d9  push ecx 
005700da  mov dword ptr [ebp - 0x68], 6 
005700e1  mov dword ptr [ebp - 0x70], 2 
005700e8  mov edx, dword ptr [ebx] 
005700ea  push ebx 
005700eb  call dword ptr [edx + 0x24] 
005700ee  test eax, eax 
005700f0  jge 0x570101 
005700f2  push 0x24 
005700f4  push 0x40c928 
005700f9  push ebx 
005700fa  push eax 
005700fb  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570101  mov eax, dword ptr [ebp - 0x40] 
00570104  mov edx, dword ptr [eax] 
00570106  lea ecx, [ebp - 0x44] 
00570109  push ecx 
0057010a  push eax 
0057010b  mov ebx, eax 
0057010d  call dword ptr [edx + 0x34] 
00570110  test eax, eax 
00570112  jge 0x570123 
00570114  push 0x34 
00570116  push 0x40c970 
0057011b  push ebx 
0057011c  push eax 
0057011d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570123  mov eax, dword ptr [ebp - 0x44] 
00570126  mov edx, dword ptr [ebp - 0xb0] 
0057012c  push eax 
0057012d  lea eax, [ebp - 0x48] 
00570130  mov dword ptr [ebp - 0x44], 0 
00570137  mov ebx, dword ptr [edx] 
00570139  push eax 
0057013a  call edi 
0057013c  mov dword ptr [ebp - 0xf4], ebx 
00570142  mov ebx, dword ptr [ebp - 0xb0] 
00570148  mov ecx, dword ptr [ebp - 0xf4] 
0057014e  push eax 
0057014f  push ebx 
00570150  call dword ptr [ecx + 0x5c] 
00570153  test eax, eax 
00570155  jge 0x570166 
00570157  push 0x5c 
00570159  push 0x40c980 
0057015e  push ebx 
0057015f  push eax 
00570160  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570166  lea edx, [ebp - 0x4c] 
00570169  push edx 
0057016a  lea eax, [ebp - 0x48] 
0057016d  push eax 
0057016e  lea ecx, [ebp - 0x40] 
00570171  push ecx 
00570172  lea edx, [ebp - 0x3c] 
00570175  push edx 
00570176  lea eax, [ebp - 0x38] 
00570179  push eax 
0057017a  push 5 
0057017c  call dword ptr [0x5ea300] __vbaFreeObjList
00570182  add esp, 0x18 
00570185  lea ecx, [ebp - 0x70] 
00570188  push ecx 
00570189  lea edx, [ebp - 0x60] 
0057018c  push edx 
0057018d  push 2 
0057018f  call dword ptr [0x5ea2f0] __vbaFreeVarList
00570195  mov eax, dword ptr [esi] 
00570197  add esp, 0xc 
0057019a  push esi 
0057019b  call dword ptr [eax + 0x37c] 
005701a1  push eax 
005701a2  lea ecx, [ebp - 0x38] 
005701a5  push ecx 
005701a6  call edi 
005701a8  mov esi, eax 
005701aa  mov edx, dword ptr [esi] 
005701ac  push 0 
005701ae  push esi 
005701af  call dword ptr [edx + 0x5c] 
005701b2  test eax, eax 
005701b4  jge 0x5701c5 
005701b6  push 0x5c 
005701b8  push 0x40e0fc 
005701bd  push esi 
005701be  push eax 
005701bf  call dword ptr [0x5ea324] __vbaHresultCheckObj
005701c5  lea ecx, [ebp - 0x38] 
005701c8  call dword ptr [0x5ea514] __vbaFreeObj
005701ce  jmp 0x5703f7 
005701d3  call dword ptr [eax + 0x37c] 
005701d9  push eax 
005701da  lea ecx, [ebp - 0x38] 
005701dd  push ecx 
005701de  call edi 
005701e0  mov ebx, eax 
005701e2  mov edx, dword ptr [ebx] 
005701e4  lea eax, [ebp - 0x30] 
005701e7  push eax 
005701e8  push ebx 
005701e9  call dword ptr [edx + 0x70] 
005701ec  test eax, eax 
005701ee  jge 0x5701ff 
005701f0  push 0x70 
005701f2  push 0x40e0fc 
005701f7  push ebx 
005701f8  push eax 
005701f9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005701ff  mov ecx, dword ptr [ebp - 0x30] 
00570202  push ecx 
00570203  call dword ptr [0x5ea518] rtcR8ValFromBstr
00570209  fstp qword ptr [ebp - 0x9c] 
0057020f  mov edx, dword ptr [esi] 
00570211  push esi 
00570212  call dword ptr [edx + 0x398] 
00570218  push eax 
00570219  lea eax, [ebp - 0x50] 
0057021c  push eax 
0057021d  call edi 
0057021f  mov ecx, dword ptr [esi] 
00570221  push 0x40c928 
00570226  push 0 
00570228  push 4 
0057022a  push esi 
0057022b  mov dword ptr [ebp - 0xbc], eax 
00570231  call dword ptr [ecx + 0x3d4] 
00570237  push eax 
00570238  lea edx, [ebp - 0x3c] 
0057023b  push edx 
0057023c  call edi 
0057023e  push eax 
0057023f  lea eax, [ebp - 0x60] 
00570242  push eax 
00570243  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00570249  add esp, 0x10 
0057024c  push eax 
0057024d  call dword ptr [0x5ea3d4] __vbaCastObjVar
00570253  push eax 
00570254  lea ecx, [ebp - 0x40] 
00570257  push ecx 
00570258  call edi 
0057025a  fld qword ptr [ebp - 0x9c] 
00570260  mov dword ptr [ebp - 0xac], eax 
00570266  call dword ptr [0x5ea4cc] __vbaFpI4
0057026c  mov ebx, eax 
0057026e  cmp ebx, 0xb 
00570271  jb 0x570279 
00570273  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
00570279  mov eax, dword ptr [ebp - 0xac] 
0057027f  mov edx, dword ptr [eax] 
00570281  lea ecx, [ebp - 0x44] 
00570284  push ecx 
00570285  mov ecx, dword ptr [ebp - 0x20] 
00570288  shl ebx, 4 
0057028b  add ebx, ecx 
0057028d  push ebx 
0057028e  push eax 
0057028f  call dword ptr [edx + 0x24] 
00570292  test eax, eax 
00570294  jge 0x5702ab 
00570296  mov edx, dword ptr [ebp - 0xac] 
0057029c  push 0x24 
0057029e  push 0x40c928 
005702a3  push edx 
005702a4  push eax 
005702a5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005702ab  mov eax, dword ptr [ebp - 0x44] 
005702ae  mov ecx, dword ptr [eax] 
005702b0  lea edx, [ebp - 0x48] 
005702b3  push edx 
005702b4  push eax 
005702b5  mov ebx, eax 
005702b7  call dword ptr [ecx + 0x34] 
005702ba  test eax, eax 
005702bc  jge 0x5702cd 
005702be  push 0x34 
005702c0  push 0x40c970 
005702c5  push ebx 
005702c6  push eax 
005702c7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005702cd  mov eax, dword ptr [ebp - 0x48] 
005702d0  mov ecx, dword ptr [ebp - 0xbc] 
005702d6  push eax 
005702d7  lea edx, [ebp - 0x4c] 
005702da  mov dword ptr [ebp - 0x48], 0 
005702e1  mov ebx, dword ptr [ecx] 
005702e3  push edx 
005702e4  call edi 
005702e6  push eax 
005702e7  mov dword ptr [ebp - 0xf8], ebx 
005702ed  mov ebx, dword ptr [ebp - 0xbc] 
005702f3  mov eax, dword ptr [ebp - 0xf8] 
005702f9  push ebx 
005702fa  call dword ptr [eax + 0x5c] 
005702fd  test eax, eax 
005702ff  jge 0x570310 
00570301  push 0x5c 
00570303  push 0x40c980 
00570308  push ebx 
00570309  push eax 
0057030a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570310  lea ecx, [ebp - 0x30] 
00570313  call dword ptr [0x5ea510] __vbaFreeStr
00570319  lea ecx, [ebp - 0x50] 
0057031c  push ecx 
0057031d  lea edx, [ebp - 0x4c] 
00570320  push edx 
00570321  lea eax, [ebp - 0x44] 
00570324  push eax 
00570325  lea ecx, [ebp - 0x40] 
00570328  push ecx 
00570329  lea edx, [ebp - 0x3c] 
0057032c  push edx 
0057032d  lea eax, [ebp - 0x38] 
00570330  push eax 
00570331  push 6 
00570333  call dword ptr [0x5ea300] __vbaFreeObjList
00570339  add esp, 0x1c 
0057033c  lea ecx, [ebp - 0x60] 
0057033f  call dword ptr [0x5ea2d8] __vbaFreeVar
00570345  mov ecx, dword ptr [esi] 
00570347  push esi 
00570348  call dword ptr [ecx + 0x37c] 
0057034e  push eax 
0057034f  lea edx, [ebp - 0x3c] 
00570352  push edx 
00570353  call edi 
00570355  mov ebx, eax 
00570357  mov eax, dword ptr [esi] 
00570359  push esi 
0057035a  call dword ptr [eax + 0x37c] 
00570360  push eax 
00570361  lea ecx, [ebp - 0x38] 
00570364  push ecx 
00570365  call edi 
00570367  mov esi, eax 
00570369  mov edx, dword ptr [esi] 
0057036b  lea eax, [ebp - 0x30] 
0057036e  push eax 
0057036f  push esi 
00570370  call dword ptr [edx + 0x70] 
00570373  test eax, eax 
00570375  jge 0x570386 
00570377  push 0x70 
00570379  push 0x40e0fc 
0057037e  push esi 
0057037f  push eax 
00570380  call dword ptr [0x5ea324] __vbaHresultCheckObj
00570386  mov ecx, dword ptr [ebp - 0x30] 
00570389  mov esi, dword ptr [ebx] 
0057038b  push ecx 
0057038c  call dword ptr [0x5ea518] rtcR8ValFromBstr
00570392  fsub qword ptr [0x401258] 
00570398  sub esp, 8 
0057039b  fnstsw ax 
0057039d  test al, 0xd 
0057039f  jne 0x57048c 
005703a5  fstp qword ptr [esp] 
005703a8  call dword ptr [0x5ea3ec] __vbaStrR8
005703ae  mov edx, eax 
005703b0  lea ecx, [ebp - 0x34] 
005703b3  call dword ptr [0x5ea4e8] __vbaStrMove
005703b9  push eax 
005703ba  push ebx 
005703bb  call dword ptr [esi + 0x74] 
005703be  test eax, eax 
005703c0  jge 0x5703d1 
005703c2  push 0x74 
005703c4  push 0x40e0fc 
005703c9  push ebx 
005703ca  push eax 
005703cb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005703d1  lea edx, [ebp - 0x34] 
005703d4  push edx 
005703d5  lea eax, [ebp - 0x30] 
005703d8  push eax 
005703d9  push 2 
005703db  call dword ptr [0x5ea484] __vbaFreeStrList
005703e1  add esp, 0xc 
005703e4  lea ecx, [ebp - 0x3c] 
005703e7  push ecx 
005703e8  lea edx, [ebp - 0x38] 
005703eb  push edx 
005703ec  push 2 
005703ee  call dword ptr [0x5ea300] __vbaFreeObjList
005703f4  add esp, 0xc 
005703f7  mov dword ptr [ebp - 4], 0 
005703fe  wait  
005703ff  push 0x57046d 
00570404  jmp 0x570454 
00570406  lea eax, [ebp - 0x34] 
00570409  push eax 
0057040a  lea ecx, [ebp - 0x30] 
0057040d  push ecx 
0057040e  push 2 
00570410  call dword ptr [0x5ea484] __vbaFreeStrList
00570416  add esp, 0xc 
00570419  lea edx, [ebp - 0x50] 
0057041c  push edx 
0057041d  lea eax, [ebp - 0x4c] 
00570420  push eax 
00570421  lea ecx, [ebp - 0x48] 
00570424  push ecx 
00570425  lea edx, [ebp - 0x44] 
00570428  push edx 
00570429  lea eax, [ebp - 0x40] 
0057042c  push eax 
0057042d  lea ecx, [ebp - 0x3c] 
00570430  push ecx 
00570431  lea edx, [ebp - 0x38] 
00570434  push edx 
00570435  push 7 
00570437  call dword ptr [0x5ea300] __vbaFreeObjList
0057043d  add esp, 0x20 
00570440  lea eax, [ebp - 0x70] 
00570443  push eax 
00570444  lea ecx, [ebp - 0x60] 
00570447  push ecx 
00570448  push 2 
0057044a  call dword ptr [0x5ea2f0] __vbaFreeVarList
00570450  add esp, 0xc 
00570453  ret  
00570454  lea eax, [ebp - 0x94] 
0057045a  push eax 
0057045b  lea edx, [ebp - 0x2c] 
0057045e  push 0 
00570460  mov dword ptr [ebp - 0x94], edx 
00570466  call dword ptr [0x5ea330] __vbaAryDestruct
0057046c  ret  
0057046d  mov eax, dword ptr [ebp + 8] 
00570470  mov ecx, dword ptr [eax] 
00570472  push eax 
00570473  call dword ptr [ecx + 8] 
00570476  mov ecx, dword ptr [ebp - 0x14] 
00570479  mov eax, dword ptr [ebp - 4] 
0057047c  pop edi 
0057047d  pop esi 
0057047e  mov dword ptr fs:[0], ecx 
00570485  pop ebx 
00570486  mov esp, ebp 
00570488  pop ebp 
00570489  ret 4 
0057048c  jmp 0x40237c 
00570491  nop  
00570492  nop  
00570493  nop  
00570494  nop  
00570495  nop  
00570496  nop  
00570497  nop  
00570498  nop  
00570499  nop  
0057049a  nop  
0057049b  nop  
0057049c  nop  
0057049d  nop  
0057049e  nop  
0057049f  nop  
