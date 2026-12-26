0056aa00  push ebp 
0056aa01  mov ebp, esp 
0056aa03  sub esp, 0xc 
0056aa06  push 0x402376 
0056aa0b  mov eax, dword ptr fs:[0] 
0056aa11  push eax 
0056aa12  mov dword ptr fs:[0], esp 
0056aa19  sub esp, 0xc4 
0056aa1f  push ebx 
0056aa20  push esi 
0056aa21  mov esi, dword ptr [ebp + 8] 
0056aa24  push edi 
0056aa25  mov eax, esi 
0056aa27  and esi, 0xfffffffe 
0056aa2a  mov ecx, dword ptr [esi] 
0056aa2c  mov dword ptr [ebp - 0xc], esp 
0056aa2f  and eax, 1 
0056aa32  mov dword ptr [ebp - 8], 0x4013a8 
0056aa39  push esi 
0056aa3a  mov dword ptr [ebp - 4], eax 
0056aa3d  mov dword ptr [ebp + 8], esi 
0056aa40  call dword ptr [ecx + 4] 
0056aa43  xor eax, eax 
0056aa45  push 0x40ebbc 
0056aa4a  lea edx, [ebp - 0x2c] 
0056aa4d  push edx 
0056aa4e  mov dword ptr [ebp - 0x30], eax 
0056aa51  mov dword ptr [ebp - 0x34], eax 
0056aa54  mov dword ptr [ebp - 0x38], eax 
0056aa57  mov dword ptr [ebp - 0x3c], eax 
0056aa5a  mov dword ptr [ebp - 0x40], eax 
0056aa5d  mov dword ptr [ebp - 0x44], eax 
0056aa60  mov dword ptr [ebp - 0x48], eax 
0056aa63  mov dword ptr [ebp - 0x4c], eax 
0056aa66  mov dword ptr [ebp - 0x50], eax 
0056aa69  mov dword ptr [ebp - 0x60], eax 
0056aa6c  mov dword ptr [ebp - 0x70], eax 
0056aa6f  mov dword ptr [ebp - 0x80], eax 
0056aa72  mov dword ptr [ebp - 0x84], eax 
0056aa78  call dword ptr [0x5ea3d8] __vbaAryConstruct
0056aa7e  mov eax, dword ptr [ebp - 0x20] 
0056aa81  mov edi, dword ptr [0x5ea2cc] 
0056aa87  mov ebx, 2 
0056aa8c  lea edx, [ebp - 0x80] 
0056aa8f  lea ecx, [eax + 0x10] 
0056aa92  mov dword ptr [ebp - 0x78], 3 
0056aa99  mov dword ptr [ebp - 0x80], ebx 
0056aa9c  call edi 
0056aa9e  mov ecx, dword ptr [ebp - 0x20] 
0056aaa1  lea edx, [ebp - 0x80] 
0056aaa4  add ecx, 0x20 
0056aaa7  mov dword ptr [ebp - 0x78], ebx 
0056aaaa  mov dword ptr [ebp - 0x80], ebx 
0056aaad  call edi 
0056aaaf  mov eax, dword ptr [ebp - 0x20] 
0056aab2  lea edx, [ebp - 0x80] 
0056aab5  lea ecx, [eax + 0x30] 
0056aab8  mov dword ptr [ebp - 0x78], 1 
0056aabf  mov dword ptr [ebp - 0x80], ebx 
0056aac2  call edi 
0056aac4  mov ecx, dword ptr [ebp - 0x20] 
0056aac7  lea edx, [ebp - 0x80] 
0056aaca  add ecx, 0x40 
0056aacd  mov dword ptr [ebp - 0x78], 1 
0056aad4  mov dword ptr [ebp - 0x80], ebx 
0056aad7  call edi 
0056aad9  mov eax, dword ptr [ebp - 0x20] 
0056aadc  lea edx, [ebp - 0x80] 
0056aadf  lea ecx, [eax + 0x50] 
0056aae2  mov dword ptr [ebp - 0x78], ebx 
0056aae5  mov dword ptr [ebp - 0x80], ebx 
0056aae8  call edi 
0056aaea  mov ecx, dword ptr [ebp - 0x20] 
0056aaed  lea edx, [ebp - 0x80] 
0056aaf0  add ecx, 0x60 
0056aaf3  mov dword ptr [ebp - 0x78], 3 
0056aafa  mov dword ptr [ebp - 0x80], ebx 
0056aafd  call edi 
0056aaff  mov eax, dword ptr [ebp - 0x20] 
0056ab02  lea edx, [ebp - 0x80] 
0056ab05  lea ecx, [eax + 0x70] 
0056ab08  mov dword ptr [ebp - 0x78], 4 
0056ab0f  mov dword ptr [ebp - 0x80], ebx 
0056ab12  call edi 
0056ab14  mov ecx, dword ptr [esi] 
0056ab16  push esi 
0056ab17  call dword ptr [ecx + 0x324] 
0056ab1d  push eax 
0056ab1e  lea edx, [ebp - 0x38] 
0056ab21  mov edi, dword ptr [0x5ea358] 
0056ab27  push edx 
0056ab28  call edi 
0056ab2a  lea ecx, [ebp - 0x30] 
0056ab2d  mov ebx, eax 
0056ab2f  mov eax, dword ptr [ebx] 
0056ab31  push ecx 
0056ab32  push ebx 
0056ab33  call dword ptr [eax + 0x70] 
0056ab36  test eax, eax 
0056ab38  jge 0x56ab49 
0056ab3a  push 0x70 
0056ab3c  push 0x40e0fc 
0056ab41  push ebx 
0056ab42  push eax 
0056ab43  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056ab49  mov edx, dword ptr [ebp - 0x30] 
0056ab4c  push edx 
0056ab4d  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056ab53  call dword ptr [0x5ea384] __vbaFpR8
0056ab59  fcomp qword ptr [0x401248] 
0056ab5f  fnstsw ax 
0056ab61  test ah, 0x40 
0056ab64  je 0x56ab6d 
0056ab66  mov ebx, 1 
0056ab6b  jmp 0x56ab6f 
0056ab6d  xor ebx, ebx 
0056ab6f  lea ecx, [ebp - 0x30] 
0056ab72  call dword ptr [0x5ea510] __vbaFreeStr
0056ab78  lea ecx, [ebp - 0x38] 
0056ab7b  call dword ptr [0x5ea514] __vbaFreeObj
0056ab81  neg ebx 
0056ab83  test bx, bx 
0056ab86  je 0x56ad2e 
0056ab8c  mov eax, dword ptr [esi] 
0056ab8e  push esi 
0056ab8f  call dword ptr [eax + 0x364] 
0056ab95  push eax 
0056ab96  lea ecx, [ebp - 0x4c] 
0056ab99  push ecx 
0056ab9a  call edi 
0056ab9c  mov edx, dword ptr [esi] 
0056ab9e  push 0x40c928 
0056aba3  push 0 
0056aba5  push 4 
0056aba7  push esi 
0056aba8  mov dword ptr [ebp - 0xa0], eax 
0056abae  call dword ptr [edx + 0x3c4] 
0056abb4  push eax 
0056abb5  lea eax, [ebp - 0x38] 
0056abb8  push eax 
0056abb9  call edi 
0056abbb  push eax 
0056abbc  lea ecx, [ebp - 0x60] 
0056abbf  push ecx 
0056abc0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056abc6  add esp, 0x10 
0056abc9  push eax 
0056abca  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056abd0  push eax 
0056abd1  lea edx, [ebp - 0x3c] 
0056abd4  push edx 
0056abd5  call edi 
0056abd7  lea ecx, [ebp - 0x40] 
0056abda  push ecx 
0056abdb  lea edx, [ebp - 0x70] 
0056abde  mov ebx, eax 
0056abe0  push edx 
0056abe1  mov dword ptr [ebp - 0x68], 0xd 
0056abe8  mov dword ptr [ebp - 0x70], 2 
0056abef  mov eax, dword ptr [ebx] 
0056abf1  push ebx 
0056abf2  call dword ptr [eax + 0x24] 
0056abf5  test eax, eax 
0056abf7  jge 0x56ac08 
0056abf9  push 0x24 
0056abfb  push 0x40c928 
0056ac00  push ebx 
0056ac01  push eax 
0056ac02  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056ac08  mov eax, dword ptr [ebp - 0x40] 
0056ac0b  mov ecx, dword ptr [eax] 
0056ac0d  lea edx, [ebp - 0x44] 
0056ac10  push edx 
0056ac11  push eax 
0056ac12  mov ebx, eax 
0056ac14  call dword ptr [ecx + 0x34] 
0056ac17  test eax, eax 
0056ac19  jge 0x56ac2a 
0056ac1b  push 0x34 
0056ac1d  push 0x40c970 
0056ac22  push ebx 
0056ac23  push eax 
0056ac24  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056ac2a  mov eax, dword ptr [ebp - 0x44] 
0056ac2d  mov ecx, dword ptr [ebp - 0xa0] 
0056ac33  push eax 
0056ac34  lea edx, [ebp - 0x48] 
0056ac37  mov dword ptr [ebp - 0x44], 0 
0056ac3e  mov ebx, dword ptr [ecx] 
0056ac40  push edx 
0056ac41  call edi 
0056ac43  push eax 
0056ac44  mov dword ptr [ebp - 0xc8], ebx 
0056ac4a  mov ebx, dword ptr [ebp - 0xa0] 
0056ac50  mov eax, dword ptr [ebp - 0xc8] 
0056ac56  push ebx 
0056ac57  call dword ptr [eax + 0x5c] 
0056ac5a  test eax, eax 
0056ac5c  jge 0x56ac6d 
0056ac5e  push 0x5c 
0056ac60  push 0x40c980 
0056ac65  push ebx 
0056ac66  push eax 
0056ac67  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056ac6d  lea ecx, [ebp - 0x4c] 
0056ac70  push ecx 
0056ac71  lea edx, [ebp - 0x48] 
0056ac74  push edx 
0056ac75  lea eax, [ebp - 0x40] 
0056ac78  push eax 
0056ac79  lea ecx, [ebp - 0x3c] 
0056ac7c  push ecx 
0056ac7d  lea edx, [ebp - 0x38] 
0056ac80  push edx 
0056ac81  push 5 
0056ac83  call dword ptr [0x5ea300] __vbaFreeObjList
0056ac89  add esp, 0x18 
0056ac8c  lea eax, [ebp - 0x70] 
0056ac8f  push eax 
0056ac90  lea ecx, [ebp - 0x60] 
0056ac93  push ecx 
0056ac94  push 2 
0056ac96  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056ac9c  mov edx, dword ptr [esi] 
0056ac9e  add esp, 0xc 
0056aca1  push esi 
0056aca2  call dword ptr [edx + 0x7a0] 
0056aca8  mov eax, dword ptr [esi] 
0056acaa  push esi 
0056acab  call dword ptr [eax + 0x700] 
0056acb1  test eax, eax 
0056acb3  jge 0x56acc7 
0056acb5  push 0x700 
0056acba  push 0x40db2c 
0056acbf  push esi 
0056acc0  push eax 
0056acc1  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056acc7  mov ecx, dword ptr [esi] 
0056acc9  push esi 
0056acca  call dword ptr [ecx + 0x324] 
0056acd0  push eax 
0056acd1  lea edx, [ebp - 0x38] 
0056acd4  push edx 
0056acd5  call edi 
0056acd7  mov ebx, dword ptr [eax] 
0056acd9  push 1 
0056acdb  mov dword ptr [ebp - 0x90], eax 
0056ace1  call dword ptr [0x5ea2b8] __vbaStrI2
0056ace7  mov edx, eax 
0056ace9  lea ecx, [ebp - 0x30] 
0056acec  call dword ptr [0x5ea4e8] __vbaStrMove
0056acf2  push eax 
0056acf3  mov dword ptr [ebp - 0xcc], ebx 
0056acf9  mov ebx, dword ptr [ebp - 0x90] 
0056acff  mov eax, dword ptr [ebp - 0xcc] 
0056ad05  push ebx 
0056ad06  call dword ptr [eax + 0x74] 
0056ad09  test eax, eax 
0056ad0b  jge 0x56ad1c 
0056ad0d  push 0x74 
0056ad0f  push 0x40e0fc 
0056ad14  push ebx 
0056ad15  push eax 
0056ad16  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056ad1c  lea ecx, [ebp - 0x30] 
0056ad1f  call dword ptr [0x5ea510] __vbaFreeStr
0056ad25  lea ecx, [ebp - 0x38] 
0056ad28  call dword ptr [0x5ea514] __vbaFreeObj
0056ad2e  mov ecx, dword ptr [esi] 
0056ad30  push esi 
0056ad31  call dword ptr [ecx + 0x324] 
0056ad37  push eax 
0056ad38  lea edx, [ebp - 0x38] 
0056ad3b  push edx 
0056ad3c  call edi 
0056ad3e  lea ecx, [ebp - 0x30] 
0056ad41  mov ebx, eax 
0056ad43  mov eax, dword ptr [ebx] 
0056ad45  push ecx 
0056ad46  push ebx 
0056ad47  call dword ptr [eax + 0x70] 
0056ad4a  test eax, eax 
0056ad4c  jge 0x56ad5d 
0056ad4e  push 0x70 
0056ad50  push 0x40e0fc 
0056ad55  push ebx 
0056ad56  push eax 
0056ad57  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056ad5d  mov edx, dword ptr [ebp - 0x30] 
0056ad60  push edx 
0056ad61  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056ad67  call dword ptr [0x5ea384] __vbaFpR8
0056ad6d  fcomp qword ptr [0x401270] 
0056ad73  fnstsw ax 
0056ad75  test ah, 0x40 
0056ad78  je 0x56ad81 
0056ad7a  mov ebx, 1 
0056ad7f  jmp 0x56ad83 
0056ad81  xor ebx, ebx 
0056ad83  lea ecx, [ebp - 0x30] 
0056ad86  call dword ptr [0x5ea510] __vbaFreeStr
0056ad8c  lea ecx, [ebp - 0x38] 
0056ad8f  call dword ptr [0x5ea514] __vbaFreeObj
0056ad95  mov eax, dword ptr [esi] 
0056ad97  neg ebx 
0056ad99  test bx, bx 
0056ad9c  push esi 
0056ad9d  je 0x56af5e 
0056ada3  call dword ptr [eax + 0x324] 
0056ada9  push eax 
0056adaa  lea ecx, [ebp - 0x38] 
0056adad  push ecx 
0056adae  call edi 
0056adb0  mov ebx, dword ptr [eax] 
0056adb2  push 0 
0056adb4  mov dword ptr [ebp - 0x90], eax 
0056adba  call dword ptr [0x5ea2b8] __vbaStrI2
0056adc0  mov edx, eax 
0056adc2  lea ecx, [ebp - 0x30] 
0056adc5  call dword ptr [0x5ea4e8] __vbaStrMove
0056adcb  mov dword ptr [ebp - 0xd0], ebx 
0056add1  mov ebx, dword ptr [ebp - 0x90] 
0056add7  mov edx, dword ptr [ebp - 0xd0] 
0056addd  push eax 
0056adde  push ebx 
0056addf  call dword ptr [edx + 0x74] 
0056ade2  test eax, eax 
0056ade4  jge 0x56adf5 
0056ade6  push 0x74 
0056ade8  push 0x40e0fc 
0056aded  push ebx 
0056adee  push eax 
0056adef  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056adf5  lea ecx, [ebp - 0x30] 
0056adf8  call dword ptr [0x5ea510] __vbaFreeStr
0056adfe  lea ecx, [ebp - 0x38] 
0056ae01  call dword ptr [0x5ea514] __vbaFreeObj
0056ae07  mov eax, dword ptr [esi] 
0056ae09  push esi 
0056ae0a  call dword ptr [eax + 0x364] 
0056ae10  push eax 
0056ae11  lea ecx, [ebp - 0x4c] 
0056ae14  push ecx 
0056ae15  call edi 
0056ae17  mov edx, dword ptr [esi] 
0056ae19  push 0x40c928 
0056ae1e  push 0 
0056ae20  push 4 
0056ae22  push esi 
0056ae23  mov dword ptr [ebp - 0xa0], eax 
0056ae29  call dword ptr [edx + 0x3c4] 
0056ae2f  push eax 
0056ae30  lea eax, [ebp - 0x38] 
0056ae33  push eax 
0056ae34  call edi 
0056ae36  push eax 
0056ae37  lea ecx, [ebp - 0x60] 
0056ae3a  push ecx 
0056ae3b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056ae41  add esp, 0x10 
0056ae44  push eax 
0056ae45  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056ae4b  push eax 
0056ae4c  lea edx, [ebp - 0x3c] 
0056ae4f  push edx 
0056ae50  call edi 
0056ae52  lea ecx, [ebp - 0x40] 
0056ae55  push ecx 
0056ae56  lea edx, [ebp - 0x70] 
0056ae59  mov ebx, eax 
0056ae5b  push edx 
0056ae5c  mov dword ptr [ebp - 0x68], 0xc 
0056ae63  mov dword ptr [ebp - 0x70], 2 
0056ae6a  mov eax, dword ptr [ebx] 
0056ae6c  push ebx 
0056ae6d  call dword ptr [eax + 0x24] 
0056ae70  test eax, eax 
0056ae72  jge 0x56ae83 
0056ae74  push 0x24 
0056ae76  push 0x40c928 
0056ae7b  push ebx 
0056ae7c  push eax 
0056ae7d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056ae83  mov eax, dword ptr [ebp - 0x40] 
0056ae86  mov ecx, dword ptr [eax] 
0056ae88  lea edx, [ebp - 0x44] 
0056ae8b  push edx 
0056ae8c  push eax 
0056ae8d  mov ebx, eax 
0056ae8f  call dword ptr [ecx + 0x34] 
0056ae92  test eax, eax 
0056ae94  jge 0x56aea5 
0056ae96  push 0x34 
0056ae98  push 0x40c970 
0056ae9d  push ebx 
0056ae9e  push eax 
0056ae9f  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056aea5  mov eax, dword ptr [ebp - 0x44] 
0056aea8  mov ecx, dword ptr [ebp - 0xa0] 
0056aeae  push eax 
0056aeaf  lea edx, [ebp - 0x48] 
0056aeb2  mov dword ptr [ebp - 0x44], 0 
0056aeb9  mov ebx, dword ptr [ecx] 
0056aebb  push edx 
0056aebc  call edi 
0056aebe  push eax 
0056aebf  mov dword ptr [ebp - 0xd4], ebx 
0056aec5  mov ebx, dword ptr [ebp - 0xa0] 
0056aecb  mov eax, dword ptr [ebp - 0xd4] 
0056aed1  push ebx 
0056aed2  call dword ptr [eax + 0x5c] 
0056aed5  test eax, eax 
0056aed7  jge 0x56aee8 
0056aed9  push 0x5c 
0056aedb  push 0x40c980 
0056aee0  push ebx 
0056aee1  push eax 
0056aee2  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056aee8  lea ecx, [ebp - 0x4c] 
0056aeeb  push ecx 
0056aeec  lea edx, [ebp - 0x48] 
0056aeef  push edx 
0056aef0  lea eax, [ebp - 0x40] 
0056aef3  push eax 
0056aef4  lea ecx, [ebp - 0x3c] 
0056aef7  push ecx 
0056aef8  lea edx, [ebp - 0x38] 
0056aefb  push edx 
0056aefc  push 5 
0056aefe  call dword ptr [0x5ea300] __vbaFreeObjList
0056af04  add esp, 0x18 
0056af07  lea eax, [ebp - 0x70] 
0056af0a  push eax 
0056af0b  lea ecx, [ebp - 0x60] 
0056af0e  push ecx 
0056af0f  push 2 
0056af11  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056af17  mov edx, dword ptr [esi] 
0056af19  add esp, 0xc 
0056af1c  push esi 
0056af1d  call dword ptr [edx + 0x7a0] 
0056af23  mov eax, dword ptr [esi] 
0056af25  push esi 
0056af26  call dword ptr [eax + 0x324] 
0056af2c  push eax 
0056af2d  lea ecx, [ebp - 0x38] 
0056af30  push ecx 
0056af31  call edi 
0056af33  mov esi, eax 
0056af35  mov edx, dword ptr [esi] 
0056af37  push 0 
0056af39  push esi 
0056af3a  call dword ptr [edx + 0x5c] 
0056af3d  test eax, eax 
0056af3f  jge 0x56af50 
0056af41  push 0x5c 
0056af43  push 0x40e0fc 
0056af48  push esi 
0056af49  push eax 
0056af4a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056af50  lea ecx, [ebp - 0x38] 
0056af53  call dword ptr [0x5ea514] __vbaFreeObj
0056af59  jmp 0x56b182 
0056af5e  call dword ptr [eax + 0x324] 
0056af64  push eax 
0056af65  lea ecx, [ebp - 0x38] 
0056af68  push ecx 
0056af69  call edi 
0056af6b  mov ebx, eax 
0056af6d  mov edx, dword ptr [ebx] 
0056af6f  lea eax, [ebp - 0x30] 
0056af72  push eax 
0056af73  push ebx 
0056af74  call dword ptr [edx + 0x70] 
0056af77  test eax, eax 
0056af79  jge 0x56af8a 
0056af7b  push 0x70 
0056af7d  push 0x40e0fc 
0056af82  push ebx 
0056af83  push eax 
0056af84  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056af8a  mov ecx, dword ptr [ebp - 0x30] 
0056af8d  push ecx 
0056af8e  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056af94  fstp qword ptr [ebp - 0x8c] 
0056af9a  mov edx, dword ptr [esi] 
0056af9c  push esi 
0056af9d  call dword ptr [edx + 0x34c] 
0056afa3  push eax 
0056afa4  lea eax, [ebp - 0x50] 
0056afa7  push eax 
0056afa8  call edi 
0056afaa  mov ecx, dword ptr [esi] 
0056afac  push 0x40c928 
0056afb1  push 0 
0056afb3  push 4 
0056afb5  push esi 
0056afb6  mov dword ptr [ebp - 0xac], eax 
0056afbc  call dword ptr [ecx + 0x3c4] 
0056afc2  push eax 
0056afc3  lea edx, [ebp - 0x3c] 
0056afc6  push edx 
0056afc7  call edi 
0056afc9  push eax 
0056afca  lea eax, [ebp - 0x60] 
0056afcd  push eax 
0056afce  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056afd4  add esp, 0x10 
0056afd7  push eax 
0056afd8  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056afde  push eax 
0056afdf  lea ecx, [ebp - 0x40] 
0056afe2  push ecx 
0056afe3  call edi 
0056afe5  fld qword ptr [ebp - 0x8c] 
0056afeb  mov dword ptr [ebp - 0x9c], eax 
0056aff1  call dword ptr [0x5ea4cc] __vbaFpI4
0056aff7  mov ebx, eax 
0056aff9  cmp ebx, 0x11 
0056affc  jb 0x56b004 
0056affe  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
0056b004  mov eax, dword ptr [ebp - 0x9c] 
0056b00a  mov edx, dword ptr [eax] 
0056b00c  lea ecx, [ebp - 0x44] 
0056b00f  push ecx 
0056b010  mov ecx, dword ptr [ebp - 0x20] 
0056b013  shl ebx, 4 
0056b016  add ebx, ecx 
0056b018  push ebx 
0056b019  push eax 
0056b01a  call dword ptr [edx + 0x24] 
0056b01d  test eax, eax 
0056b01f  jge 0x56b036 
0056b021  mov edx, dword ptr [ebp - 0x9c] 
0056b027  push 0x24 
0056b029  push 0x40c928 
0056b02e  push edx 
0056b02f  push eax 
0056b030  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b036  mov eax, dword ptr [ebp - 0x44] 
0056b039  mov ecx, dword ptr [eax] 
0056b03b  lea edx, [ebp - 0x48] 
0056b03e  push edx 
0056b03f  push eax 
0056b040  mov ebx, eax 
0056b042  call dword ptr [ecx + 0x34] 
0056b045  test eax, eax 
0056b047  jge 0x56b058 
0056b049  push 0x34 
0056b04b  push 0x40c970 
0056b050  push ebx 
0056b051  push eax 
0056b052  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b058  mov eax, dword ptr [ebp - 0x48] 
0056b05b  mov ecx, dword ptr [ebp - 0xac] 
0056b061  push eax 
0056b062  lea edx, [ebp - 0x4c] 
0056b065  mov dword ptr [ebp - 0x48], 0 
0056b06c  mov ebx, dword ptr [ecx] 
0056b06e  push edx 
0056b06f  call edi 
0056b071  push eax 
0056b072  mov dword ptr [ebp - 0xd8], ebx 
0056b078  mov ebx, dword ptr [ebp - 0xac] 
0056b07e  mov eax, dword ptr [ebp - 0xd8] 
0056b084  push ebx 
0056b085  call dword ptr [eax + 0x5c] 
0056b088  test eax, eax 
0056b08a  jge 0x56b09b 
0056b08c  push 0x5c 
0056b08e  push 0x40c980 
0056b093  push ebx 
0056b094  push eax 
0056b095  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b09b  lea ecx, [ebp - 0x30] 
0056b09e  call dword ptr [0x5ea510] __vbaFreeStr
0056b0a4  lea ecx, [ebp - 0x50] 
0056b0a7  push ecx 
0056b0a8  lea edx, [ebp - 0x4c] 
0056b0ab  push edx 
0056b0ac  lea eax, [ebp - 0x44] 
0056b0af  push eax 
0056b0b0  lea ecx, [ebp - 0x40] 
0056b0b3  push ecx 
0056b0b4  lea edx, [ebp - 0x3c] 
0056b0b7  push edx 
0056b0b8  lea eax, [ebp - 0x38] 
0056b0bb  push eax 
0056b0bc  push 6 
0056b0be  call dword ptr [0x5ea300] __vbaFreeObjList
0056b0c4  add esp, 0x1c 
0056b0c7  lea ecx, [ebp - 0x60] 
0056b0ca  call dword ptr [0x5ea2d8] __vbaFreeVar
0056b0d0  mov ecx, dword ptr [esi] 
0056b0d2  push esi 
0056b0d3  call dword ptr [ecx + 0x324] 
0056b0d9  push eax 
0056b0da  lea edx, [ebp - 0x3c] 
0056b0dd  push edx 
0056b0de  call edi 
0056b0e0  mov ebx, eax 
0056b0e2  mov eax, dword ptr [esi] 
0056b0e4  push esi 
0056b0e5  call dword ptr [eax + 0x324] 
0056b0eb  push eax 
0056b0ec  lea ecx, [ebp - 0x38] 
0056b0ef  push ecx 
0056b0f0  call edi 
0056b0f2  mov esi, eax 
0056b0f4  mov edx, dword ptr [esi] 
0056b0f6  lea eax, [ebp - 0x30] 
0056b0f9  push eax 
0056b0fa  push esi 
0056b0fb  call dword ptr [edx + 0x70] 
0056b0fe  test eax, eax 
0056b100  jge 0x56b111 
0056b102  push 0x70 
0056b104  push 0x40e0fc 
0056b109  push esi 
0056b10a  push eax 
0056b10b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b111  mov ecx, dword ptr [ebp - 0x30] 
0056b114  mov esi, dword ptr [ebx] 
0056b116  push ecx 
0056b117  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056b11d  fsub qword ptr [0x401258] 
0056b123  sub esp, 8 
0056b126  fnstsw ax 
0056b128  test al, 0xd 
0056b12a  jne 0x56b217 
0056b130  fstp qword ptr [esp] 
0056b133  call dword ptr [0x5ea3ec] __vbaStrR8
0056b139  mov edx, eax 
0056b13b  lea ecx, [ebp - 0x34] 
0056b13e  call dword ptr [0x5ea4e8] __vbaStrMove
0056b144  push eax 
0056b145  push ebx 
0056b146  call dword ptr [esi + 0x74] 
0056b149  test eax, eax 
0056b14b  jge 0x56b15c 
0056b14d  push 0x74 
0056b14f  push 0x40e0fc 
0056b154  push ebx 
0056b155  push eax 
0056b156  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056b15c  lea edx, [ebp - 0x34] 
0056b15f  push edx 
0056b160  lea eax, [ebp - 0x30] 
0056b163  push eax 
0056b164  push 2 
0056b166  call dword ptr [0x5ea484] __vbaFreeStrList
0056b16c  add esp, 0xc 
0056b16f  lea ecx, [ebp - 0x3c] 
0056b172  push ecx 
0056b173  lea edx, [ebp - 0x38] 
0056b176  push edx 
0056b177  push 2 
0056b179  call dword ptr [0x5ea300] __vbaFreeObjList
0056b17f  add esp, 0xc 
0056b182  mov dword ptr [ebp - 4], 0 
0056b189  wait  
0056b18a  push 0x56b1f8 
0056b18f  jmp 0x56b1df 
0056b191  lea eax, [ebp - 0x34] 
0056b194  push eax 
0056b195  lea ecx, [ebp - 0x30] 
0056b198  push ecx 
0056b199  push 2 
0056b19b  call dword ptr [0x5ea484] __vbaFreeStrList
0056b1a1  add esp, 0xc 
0056b1a4  lea edx, [ebp - 0x50] 
0056b1a7  push edx 
0056b1a8  lea eax, [ebp - 0x4c] 
0056b1ab  push eax 
0056b1ac  lea ecx, [ebp - 0x48] 
0056b1af  push ecx 
0056b1b0  lea edx, [ebp - 0x44] 
0056b1b3  push edx 
0056b1b4  lea eax, [ebp - 0x40] 
0056b1b7  push eax 
0056b1b8  lea ecx, [ebp - 0x3c] 
0056b1bb  push ecx 
0056b1bc  lea edx, [ebp - 0x38] 
0056b1bf  push edx 
0056b1c0  push 7 
0056b1c2  call dword ptr [0x5ea300] __vbaFreeObjList
0056b1c8  add esp, 0x20 
0056b1cb  lea eax, [ebp - 0x70] 
0056b1ce  push eax 
0056b1cf  lea ecx, [ebp - 0x60] 
0056b1d2  push ecx 
0056b1d3  push 2 
0056b1d5  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056b1db  add esp, 0xc 
0056b1de  ret  
0056b1df  lea eax, [ebp - 0x84] 
0056b1e5  push eax 
0056b1e6  lea edx, [ebp - 0x2c] 
0056b1e9  push 0 
0056b1eb  mov dword ptr [ebp - 0x84], edx 
0056b1f1  call dword ptr [0x5ea330] __vbaAryDestruct
0056b1f7  ret  
0056b1f8  mov eax, dword ptr [ebp + 8] 
0056b1fb  mov ecx, dword ptr [eax] 
0056b1fd  push eax 
0056b1fe  call dword ptr [ecx + 8] 
0056b201  mov ecx, dword ptr [ebp - 0x14] 
0056b204  mov eax, dword ptr [ebp - 4] 
0056b207  pop edi 
0056b208  pop esi 
0056b209  mov dword ptr fs:[0], ecx 
0056b210  pop ebx 
0056b211  mov esp, ebp 
0056b213  pop ebp 
0056b214  ret 4 
0056b217  jmp 0x40237c 
0056b21c  nop  
0056b21d  nop  
0056b21e  nop  
0056b21f  nop  
