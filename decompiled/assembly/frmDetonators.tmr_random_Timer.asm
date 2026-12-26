005dea40  push ebp 
005dea41  mov ebp, esp 
005dea43  sub esp, 0xc 
005dea46  push 0x402376 
005dea4b  mov eax, dword ptr fs:[0] 
005dea51  push eax 
005dea52  mov dword ptr fs:[0], esp 
005dea59  sub esp, 0x108 
005dea5f  push ebx 
005dea60  push esi 
005dea61  mov esi, dword ptr [ebp + 8] 
005dea64  push edi 
005dea65  mov eax, esi 
005dea67  and esi, 0xfffffffe 
005dea6a  mov ecx, dword ptr [esi] 
005dea6c  mov dword ptr [ebp - 0xc], esp 
005dea6f  and eax, 1 
005dea72  mov dword ptr [ebp - 8], 0x402358 
005dea79  push esi 
005dea7a  mov dword ptr [ebp - 4], eax 
005dea7d  mov dword ptr [ebp + 8], esi 
005dea80  call dword ptr [ecx + 4] 
005dea83  mov eax, dword ptr [0x5e05d8] 
005dea88  xor edi, edi 
005dea8a  cmp eax, edi 
005dea8c  mov dword ptr [ebp - 0x24], edi 
005dea8f  mov dword ptr [ebp - 0x34], edi 
005dea92  mov dword ptr [ebp - 0x38], edi 
005dea95  mov dword ptr [ebp - 0x3c], edi 
005dea98  mov dword ptr [ebp - 0x40], edi 
005dea9b  mov dword ptr [ebp - 0x44], edi 
005dea9e  mov dword ptr [ebp - 0x48], edi 
005deaa1  mov dword ptr [ebp - 0x4c], edi 
005deaa4  mov dword ptr [ebp - 0x50], edi 
005deaa7  mov dword ptr [ebp - 0x54], edi 
005deaaa  mov dword ptr [ebp - 0x64], edi 
005deaad  mov dword ptr [ebp - 0x74], edi 
005deab0  mov dword ptr [ebp - 0x84], edi 
005deab6  mov dword ptr [ebp - 0x94], edi 
005deabc  mov dword ptr [ebp - 0xa4], edi 
005deac2  mov dword ptr [ebp - 0xc8], edi 
005deac8  mov dword ptr [ebp - 0xd8], edi 
005deace  mov dword ptr [ebp - 0xe8], edi 
005dead4  jne 0x5deaeb 
005dead6  push 0x5e05d8 
005deadb  push 0x403f60 
005deae0  call dword ptr [0x5ea460] __vbaNew2
005deae6  mov eax, dword ptr [0x5e05d8] 
005deaeb  mov edx, dword ptr [eax] 
005deaed  push eax 
005deaee  call dword ptr [edx + 0x304] 
005deaf4  mov ebx, dword ptr [0x5ea358] 
005deafa  push eax 
005deafb  lea eax, [ebp - 0x3c] 
005deafe  push eax 
005deaff  call ebx 
005deb01  mov ecx, dword ptr [eax] 
005deb03  lea edx, [ebp - 0x38] 
005deb06  push edx 
005deb07  push eax 
005deb08  mov dword ptr [ebp - 0xa8], eax 
005deb0e  call dword ptr [ecx + 0x1b8] 
005deb14  cmp eax, edi 
005deb16  jge 0x5deb30 
005deb18  mov ecx, dword ptr [ebp - 0xa8] 
005deb1e  push 0x1b8 
005deb23  push 0x40d8e0 
005deb28  push ecx 
005deb29  push eax 
005deb2a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005deb30  mov edx, dword ptr [ebp - 0x38] 
005deb33  push edx 
005deb34  push 0x411004 
005deb39  call dword ptr [0x5ea3bc] __vbaStrCmp
005deb3f  mov edi, eax 
005deb41  neg edi 
005deb43  sbb edi, edi 
005deb45  neg edi 
005deb47  lea ecx, [ebp - 0x38] 
005deb4a  neg edi 
005deb4c  call dword ptr [0x5ea510] __vbaFreeStr
005deb52  lea ecx, [ebp - 0x3c] 
005deb55  call dword ptr [0x5ea514] __vbaFreeObj
005deb5b  test di, di 
005deb5e  je 0x5deb96 
005deb60  mov eax, dword ptr [esi] 
005deb62  push esi 
005deb63  call dword ptr [eax + 0x314] 
005deb69  push eax 
005deb6a  lea ecx, [ebp - 0x3c] 
005deb6d  push ecx 
005deb6e  call ebx 
005deb70  mov edi, eax 
005deb72  mov edx, dword ptr [edi] 
005deb74  push 0 
005deb76  push edi 
005deb77  call dword ptr [edx + 0x5c] 
005deb7a  test eax, eax 
005deb7c  jge 0x5deb8d 
005deb7e  push 0x5c 
005deb80  push 0x40e0fc 
005deb85  push edi 
005deb86  push eax 
005deb87  call dword ptr [0x5ea324] __vbaHresultCheckObj
005deb8d  lea ecx, [ebp - 0x3c] 
005deb90  call dword ptr [0x5ea514] __vbaFreeObj
005deb96  mov eax, 2 
005deb9b  mov ecx, 1 
005deba0  mov dword ptr [ebp - 0x84], eax 
005deba6  mov dword ptr [ebp - 0x94], eax 
005debac  mov dword ptr [ebp - 0xa4], eax 
005debb2  mov dword ptr [ebp - 0x7c], ecx 
005debb5  mov dword ptr [ebp - 0x9c], ecx 
005debbb  lea eax, [ebp - 0x84] 
005debc1  push eax 
005debc2  lea ecx, [ebp - 0x94] 
005debc8  push ecx 
005debc9  lea edx, [ebp - 0xa4] 
005debcf  push edx 
005debd0  lea eax, [ebp - 0xe8] 
005debd6  push eax 
005debd7  lea ecx, [ebp - 0xd8] 
005debdd  push ecx 
005debde  lea edx, [ebp - 0x34] 
005debe1  push edx 
005debe2  mov dword ptr [ebp - 0x8c], 8 
005debec  call dword ptr [0x5ea340] __vbaVarForInit
005debf2  test eax, eax 
005debf4  je 0x5df160 
005debfa  mov eax, dword ptr [esi] 
005debfc  push esi 
005debfd  call dword ptr [eax + 0x304] 
005dec03  push eax 
005dec04  lea ecx, [ebp - 0x3c] 
005dec07  push ecx 
005dec08  call ebx 
005dec0a  mov edi, dword ptr [eax] 
005dec0c  lea edx, [ebp - 0x40] 
005dec0f  mov dword ptr [ebp - 0xa8], eax 
005dec15  push edx 
005dec16  lea eax, [ebp - 0x34] 
005dec19  push eax 
005dec1a  call dword ptr [0x5ea450] __vbaI2Var
005dec20  mov dword ptr [ebp - 0x104], edi 
005dec26  mov edi, dword ptr [ebp - 0xa8] 
005dec2c  mov ecx, dword ptr [ebp - 0x104] 
005dec32  push eax 
005dec33  push edi 
005dec34  call dword ptr [ecx + 0x40] 
005dec37  test eax, eax 
005dec39  jge 0x5dec4a 
005dec3b  push 0x40 
005dec3d  push 0x40dadc 
005dec42  push edi 
005dec43  push eax 
005dec44  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dec4a  mov eax, dword ptr [ebp - 0x40] 
005dec4d  mov edx, dword ptr [eax] 
005dec4f  lea ecx, [ebp - 0x38] 
005dec52  push ecx 
005dec53  push eax 
005dec54  mov edi, eax 
005dec56  call dword ptr [edx + 0xb8] 
005dec5c  test eax, eax 
005dec5e  jge 0x5dec72 
005dec60  push 0xb8 
005dec65  push 0x40c980 
005dec6a  push edi 
005dec6b  push eax 
005dec6c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dec72  mov edx, dword ptr [ebp - 0x38] 
005dec75  push edx 
005dec76  push 0x413420 
005dec7b  call dword ptr [0x5ea3bc] __vbaStrCmp
005dec81  mov edi, eax 
005dec83  neg edi 
005dec85  sbb edi, edi 
005dec87  inc edi 
005dec88  lea ecx, [ebp - 0x38] 
005dec8b  neg edi 
005dec8d  call dword ptr [0x5ea510] __vbaFreeStr
005dec93  lea eax, [ebp - 0x40] 
005dec96  push eax 
005dec97  lea ecx, [ebp - 0x3c] 
005dec9a  push ecx 
005dec9b  push 2 
005dec9d  call dword ptr [0x5ea300] __vbaFreeObjList
005deca3  add esp, 0xc 
005deca6  test di, di 
005deca9  je 0x5df143 
005decaf  mov edx, dword ptr [esi] 
005decb1  push esi 
005decb2  call dword ptr [edx + 0x304] 
005decb8  push eax 
005decb9  lea eax, [ebp - 0x3c] 
005decbc  push eax 
005decbd  call ebx 
005decbf  mov edi, dword ptr [eax] 
005decc1  lea ecx, [ebp - 0x40] 
005decc4  push ecx 
005decc5  lea edx, [ebp - 0x34] 
005decc8  push edx 
005decc9  mov dword ptr [ebp - 0xa8], eax 
005deccf  call dword ptr [0x5ea450] __vbaI2Var
005decd5  mov dword ptr [ebp - 0x108], edi 
005decdb  mov edi, dword ptr [ebp - 0xa8] 
005dece1  push eax 
005dece2  mov eax, dword ptr [ebp - 0x108] 
005dece8  push edi 
005dece9  call dword ptr [eax + 0x40] 
005decec  test eax, eax 
005decee  jge 0x5decff 
005decf0  push 0x40 
005decf2  push 0x40dadc 
005decf7  push edi 
005decf8  push eax 
005decf9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005decff  mov eax, dword ptr [ebp - 0x40] 
005ded02  mov ecx, dword ptr [eax] 
005ded04  lea edx, [ebp - 0x38] 
005ded07  push edx 
005ded08  push eax 
005ded09  mov edi, eax 
005ded0b  call dword ptr [ecx + 0xb8] 
005ded11  test eax, eax 
005ded13  jge 0x5ded27 
005ded15  push 0xb8 
005ded1a  push 0x40c980 
005ded1f  push edi 
005ded20  push eax 
005ded21  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ded27  mov edx, dword ptr [ebp - 0x38] 
005ded2a  lea ecx, [ebp - 0xc8] 
005ded30  mov dword ptr [ebp - 0x38], 0 
005ded37  call dword ptr [0x5ea4e8] __vbaStrMove
005ded3d  lea eax, [ebp - 0x40] 
005ded40  push eax 
005ded41  lea ecx, [ebp - 0x3c] 
005ded44  push ecx 
005ded45  push 2 
005ded47  call dword ptr [0x5ea300] __vbaFreeObjList
005ded4d  mov edx, dword ptr [ebp - 0xc8] 
005ded53  mov edi, dword ptr [0x5ea3bc] 
005ded59  add esp, 0xc 
005ded5c  push edx 
005ded5d  push 0x413454 
005ded62  call edi 
005ded64  test eax, eax 
005ded66  jne 0x5def57 
005ded6c  mov eax, dword ptr [esi] 
005ded6e  push esi 
005ded6f  call dword ptr [eax + 0x304] 
005ded75  push eax 
005ded76  lea ecx, [ebp - 0x4c] 
005ded79  push ecx 
005ded7a  call ebx 
005ded7c  mov edi, dword ptr [eax] 
005ded7e  lea edx, [ebp - 0x50] 
005ded81  mov dword ptr [ebp - 0xb8], eax 
005ded87  push edx 
005ded88  lea eax, [ebp - 0x24] 
005ded8b  push eax 
005ded8c  call dword ptr [0x5ea450] __vbaI2Var
005ded92  mov dword ptr [ebp - 0x10c], edi 
005ded98  mov edi, dword ptr [ebp - 0xb8] 
005ded9e  mov ecx, dword ptr [ebp - 0x10c] 
005deda4  push eax 
005deda5  push edi 
005deda6  call dword ptr [ecx + 0x40] 
005deda9  test eax, eax 
005dedab  jge 0x5dedbc 
005dedad  push 0x40 
005dedaf  push 0x40dadc 
005dedb4  push edi 
005dedb5  push eax 
005dedb6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dedbc  mov edx, dword ptr [ebp - 0x50] 
005dedbf  mov eax, dword ptr [esi] 
005dedc1  push 0x40c928 
005dedc6  push 0 
005dedc8  push 4 
005dedca  push esi 
005dedcb  mov dword ptr [ebp - 0xc0], edx 
005dedd1  call dword ptr [eax + 0x320] 
005dedd7  push eax 
005dedd8  lea ecx, [ebp - 0x3c] 
005deddb  push ecx 
005deddc  call ebx 
005dedde  push eax 
005deddf  lea edx, [ebp - 0x64] 
005dede2  push edx 
005dede3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005dede9  add esp, 0x10 
005dedec  push eax 
005deded  call dword ptr [0x5ea3d4] __vbaCastObjVar
005dedf3  push eax 
005dedf4  lea eax, [ebp - 0x40] 
005dedf7  push eax 
005dedf8  call ebx 
005dedfa  mov edi, eax 
005dedfc  lea edx, [ebp - 0x44] 
005dedff  push edx 
005dee00  lea eax, [ebp - 0x74] 
005dee03  push eax 
005dee04  mov dword ptr [ebp - 0x6c], 3 
005dee0b  mov dword ptr [ebp - 0x74], 2 
005dee12  mov ecx, dword ptr [edi] 
005dee14  push edi 
005dee15  call dword ptr [ecx + 0x24] 
005dee18  test eax, eax 
005dee1a  jge 0x5dee2b 
005dee1c  push 0x24 
005dee1e  push 0x40c928 
005dee23  push edi 
005dee24  push eax 
005dee25  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dee2b  mov eax, dword ptr [ebp - 0x44] 
005dee2e  mov ecx, dword ptr [eax] 
005dee30  lea edx, [ebp - 0x48] 
005dee33  push edx 
005dee34  push eax 
005dee35  mov edi, eax 
005dee37  call dword ptr [ecx + 0x34] 
005dee3a  test eax, eax 
005dee3c  jge 0x5dee4d 
005dee3e  push 0x34 
005dee40  push 0x40c970 
005dee45  push edi 
005dee46  push eax 
005dee47  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dee4d  mov eax, dword ptr [ebp - 0x48] 
005dee50  mov ecx, dword ptr [ebp - 0xc0] 
005dee56  push eax 
005dee57  lea edx, [ebp - 0x54] 
005dee5a  mov dword ptr [ebp - 0x48], 0 
005dee61  mov edi, dword ptr [ecx] 
005dee63  push edx 
005dee64  call ebx 
005dee66  push eax 
005dee67  mov dword ptr [ebp - 0x110], edi 
005dee6d  mov edi, dword ptr [ebp - 0xc0] 
005dee73  mov eax, dword ptr [ebp - 0x110] 
005dee79  push edi 
005dee7a  call dword ptr [eax + 0x5c] 
005dee7d  test eax, eax 
005dee7f  jge 0x5dee90 
005dee81  push 0x5c 
005dee83  push 0x40c980 
005dee88  push edi 
005dee89  push eax 
005dee8a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dee90  lea ecx, [ebp - 0x50] 
005dee93  push ecx 
005dee94  lea edx, [ebp - 0x54] 
005dee97  push edx 
005dee98  lea eax, [ebp - 0x4c] 
005dee9b  push eax 
005dee9c  lea ecx, [ebp - 0x44] 
005dee9f  push ecx 
005deea0  lea edx, [ebp - 0x40] 
005deea3  push edx 
005deea4  lea eax, [ebp - 0x3c] 
005deea7  push eax 
005deea8  push 6 
005deeaa  call dword ptr [0x5ea300] __vbaFreeObjList
005deeb0  add esp, 0x1c 
005deeb3  lea ecx, [ebp - 0x74] 
005deeb6  push ecx 
005deeb7  lea edx, [ebp - 0x64] 
005deeba  push edx 
005deebb  push 2 
005deebd  call dword ptr [0x5ea2f0] __vbaFreeVarList
005deec3  mov eax, dword ptr [esi] 
005deec5  add esp, 0xc 
005deec8  push esi 
005deec9  call dword ptr [eax + 0x304] 
005deecf  push eax 
005deed0  lea ecx, [ebp - 0x3c] 
005deed3  push ecx 
005deed4  call ebx 
005deed6  mov edi, dword ptr [eax] 
005deed8  lea edx, [ebp - 0x40] 
005deedb  mov dword ptr [ebp - 0xa8], eax 
005deee1  push edx 
005deee2  lea eax, [ebp - 0x34] 
005deee5  push eax 
005deee6  call dword ptr [0x5ea450] __vbaI2Var
005deeec  mov dword ptr [ebp - 0x114], edi 
005deef2  mov edi, dword ptr [ebp - 0xa8] 
005deef8  mov ecx, dword ptr [ebp - 0x114] 
005deefe  push eax 
005deeff  push edi 
005def00  call dword ptr [ecx + 0x40] 
005def03  test eax, eax 
005def05  jge 0x5def16 
005def07  push 0x40 
005def09  push 0x40dadc 
005def0e  push edi 
005def0f  push eax 
005def10  call dword ptr [0x5ea324] __vbaHresultCheckObj
005def16  mov eax, dword ptr [ebp - 0x40] 
005def19  mov edx, dword ptr [eax] 
005def1b  push 0x41346c 
005def20  push eax 
005def21  mov edi, eax 
005def23  call dword ptr [edx + 0xbc] 
005def29  test eax, eax 
005def2b  jge 0x5def3f 
005def2d  push 0xbc 
005def32  push 0x40c980 
005def37  push edi 
005def38  push eax 
005def39  call dword ptr [0x5ea324] __vbaHresultCheckObj
005def3f  lea eax, [ebp - 0x40] 
005def42  push eax 
005def43  lea ecx, [ebp - 0x3c] 
005def46  push ecx 
005def47  push 2 
005def49  call dword ptr [0x5ea300] __vbaFreeObjList
005def4f  add esp, 0xc 
005def52  jmp 0x5df143 
005def57  mov edx, dword ptr [ebp - 0xc8] 
005def5d  push edx 
005def5e  push 0x41346c 
005def63  call edi 
005def65  test eax, eax 
005def67  jne 0x5df143 
005def6d  mov eax, dword ptr [esi] 
005def6f  push esi 
005def70  call dword ptr [eax + 0x304] 
005def76  push eax 
005def77  lea ecx, [ebp - 0x4c] 
005def7a  push ecx 
005def7b  call ebx 
005def7d  mov edi, dword ptr [eax] 
005def7f  lea edx, [ebp - 0x50] 
005def82  mov dword ptr [ebp - 0xb8], eax 
005def88  push edx 
005def89  lea eax, [ebp - 0x24] 
005def8c  push eax 
005def8d  call dword ptr [0x5ea450] __vbaI2Var
005def93  mov dword ptr [ebp - 0x118], edi 
005def99  mov edi, dword ptr [ebp - 0xb8] 
005def9f  mov ecx, dword ptr [ebp - 0x118] 
005defa5  push eax 
005defa6  push edi 
005defa7  call dword ptr [ecx + 0x40] 
005defaa  test eax, eax 
005defac  jge 0x5defbd 
005defae  push 0x40 
005defb0  push 0x40dadc 
005defb5  push edi 
005defb6  push eax 
005defb7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005defbd  mov edx, dword ptr [ebp - 0x50] 
005defc0  mov eax, dword ptr [esi] 
005defc2  push 0x40c928 
005defc7  push 0 
005defc9  push 4 
005defcb  push esi 
005defcc  mov dword ptr [ebp - 0xc0], edx 
005defd2  call dword ptr [eax + 0x320] 
005defd8  push eax 
005defd9  lea ecx, [ebp - 0x3c] 
005defdc  push ecx 
005defdd  call ebx 
005defdf  push eax 
005defe0  lea edx, [ebp - 0x64] 
005defe3  push edx 
005defe4  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005defea  add esp, 0x10 
005defed  push eax 
005defee  call dword ptr [0x5ea3d4] __vbaCastObjVar
005deff4  push eax 
005deff5  lea eax, [ebp - 0x40] 
005deff8  push eax 
005deff9  call ebx 
005deffb  mov edi, eax 
005deffd  lea edx, [ebp - 0x44] 
005df000  push edx 
005df001  lea eax, [ebp - 0x74] 
005df004  push eax 
005df005  mov dword ptr [ebp - 0x6c], 4 
005df00c  mov dword ptr [ebp - 0x74], 2 
005df013  mov ecx, dword ptr [edi] 
005df015  push edi 
005df016  call dword ptr [ecx + 0x24] 
005df019  test eax, eax 
005df01b  jge 0x5df02c 
005df01d  push 0x24 
005df01f  push 0x40c928 
005df024  push edi 
005df025  push eax 
005df026  call dword ptr [0x5ea324] __vbaHresultCheckObj
005df02c  mov eax, dword ptr [ebp - 0x44] 
005df02f  mov ecx, dword ptr [eax] 
005df031  lea edx, [ebp - 0x48] 
005df034  push edx 
005df035  push eax 
005df036  mov edi, eax 
005df038  call dword ptr [ecx + 0x34] 
005df03b  test eax, eax 
005df03d  jge 0x5df04e 
005df03f  push 0x34 
005df041  push 0x40c970 
005df046  push edi 
005df047  push eax 
005df048  call dword ptr [0x5ea324] __vbaHresultCheckObj
005df04e  mov eax, dword ptr [ebp - 0x48] 
005df051  mov ecx, dword ptr [ebp - 0xc0] 
005df057  push eax 
005df058  lea edx, [ebp - 0x54] 
005df05b  mov dword ptr [ebp - 0x48], 0 
005df062  mov edi, dword ptr [ecx] 
005df064  push edx 
005df065  call ebx 
005df067  push eax 
005df068  mov dword ptr [ebp - 0x11c], edi 
005df06e  mov edi, dword ptr [ebp - 0xc0] 
005df074  mov eax, dword ptr [ebp - 0x11c] 
005df07a  push edi 
005df07b  call dword ptr [eax + 0x5c] 
005df07e  test eax, eax 
005df080  jge 0x5df091 
005df082  push 0x5c 
005df084  push 0x40c980 
005df089  push edi 
005df08a  push eax 
005df08b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005df091  lea ecx, [ebp - 0x50] 
005df094  push ecx 
005df095  lea edx, [ebp - 0x54] 
005df098  push edx 
005df099  lea eax, [ebp - 0x4c] 
005df09c  push eax 
005df09d  lea ecx, [ebp - 0x44] 
005df0a0  push ecx 
005df0a1  lea edx, [ebp - 0x40] 
005df0a4  push edx 
005df0a5  lea eax, [ebp - 0x3c] 
005df0a8  push eax 
005df0a9  push 6 
005df0ab  call dword ptr [0x5ea300] __vbaFreeObjList
005df0b1  add esp, 0x1c 
005df0b4  lea ecx, [ebp - 0x74] 
005df0b7  push ecx 
005df0b8  lea edx, [ebp - 0x64] 
005df0bb  push edx 
005df0bc  push 2 
005df0be  call dword ptr [0x5ea2f0] __vbaFreeVarList
005df0c4  mov eax, dword ptr [esi] 
005df0c6  add esp, 0xc 
005df0c9  push esi 
005df0ca  call dword ptr [eax + 0x304] 
005df0d0  push eax 
005df0d1  lea ecx, [ebp - 0x3c] 
005df0d4  push ecx 
005df0d5  call ebx 
005df0d7  mov edi, eax 
005df0d9  mov ebx, dword ptr [edi] 
005df0db  lea edx, [ebp - 0x40] 
005df0de  push edx 
005df0df  lea eax, [ebp - 0x34] 
005df0e2  push eax 
005df0e3  call dword ptr [0x5ea450] __vbaI2Var
005df0e9  push eax 
005df0ea  push edi 
005df0eb  call dword ptr [ebx + 0x40] 
005df0ee  test eax, eax 
005df0f0  jge 0x5df101 
005df0f2  push 0x40 
005df0f4  push 0x40dadc 
005df0f9  push edi 
005df0fa  push eax 
005df0fb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005df101  mov eax, dword ptr [ebp - 0x40] 
005df104  mov ecx, dword ptr [eax] 
005df106  push 0x413484 
005df10b  push eax 
005df10c  mov edi, eax 
005df10e  call dword ptr [ecx + 0xbc] 
005df114  test eax, eax 
005df116  jge 0x5df12a 
005df118  push 0xbc 
005df11d  push 0x40c980 
005df122  push edi 
005df123  push eax 
005df124  call dword ptr [0x5ea324] __vbaHresultCheckObj
005df12a  lea edx, [ebp - 0x40] 
005df12d  push edx 
005df12e  lea eax, [ebp - 0x3c] 
005df131  push eax 
005df132  push 2 
005df134  call dword ptr [0x5ea300] __vbaFreeObjList
005df13a  mov ebx, dword ptr [0x5ea358] 
005df140  add esp, 0xc 
005df143  lea ecx, [ebp - 0xe8] 
005df149  push ecx 
005df14a  lea edx, [ebp - 0xd8] 
005df150  push edx 
005df151  lea eax, [ebp - 0x34] 
005df154  push eax 
005df155  call dword ptr [0x5ea508] __vbaVarForNext
005df15b  jmp 0x5debf2 
005df160  mov dword ptr [ebp - 4], 0 
005df167  push 0x5df1e8 
005df16c  jmp 0x5df1b2 
005df16e  lea ecx, [ebp - 0x38] 
005df171  call dword ptr [0x5ea510] __vbaFreeStr
005df177  lea ecx, [ebp - 0x54] 
005df17a  push ecx 
005df17b  lea edx, [ebp - 0x50] 
005df17e  push edx 
005df17f  lea eax, [ebp - 0x4c] 
005df182  push eax 
005df183  lea ecx, [ebp - 0x48] 
005df186  push ecx 
005df187  lea edx, [ebp - 0x44] 
005df18a  push edx 
005df18b  lea eax, [ebp - 0x40] 
005df18e  push eax 
005df18f  lea ecx, [ebp - 0x3c] 
005df192  push ecx 
005df193  push 7 
005df195  call dword ptr [0x5ea300] __vbaFreeObjList
005df19b  add esp, 0x20 
005df19e  lea edx, [ebp - 0x74] 
005df1a1  push edx 
005df1a2  lea eax, [ebp - 0x64] 
005df1a5  push eax 
005df1a6  push 2 
005df1a8  call dword ptr [0x5ea2f0] __vbaFreeVarList
005df1ae  add esp, 0xc 
005df1b1  ret  
005df1b2  lea ecx, [ebp - 0xc8] 
005df1b8  call dword ptr [0x5ea510] __vbaFreeStr
005df1be  lea ecx, [ebp - 0xe8] 
005df1c4  push ecx 
005df1c5  lea edx, [ebp - 0xd8] 
005df1cb  push edx 
005df1cc  push 2 
005df1ce  call dword ptr [0x5ea2f0] __vbaFreeVarList
005df1d4  mov esi, dword ptr [0x5ea2d8] 
005df1da  add esp, 0xc 
005df1dd  lea ecx, [ebp - 0x24] 
005df1e0  call esi 
005df1e2  lea ecx, [ebp - 0x34] 
005df1e5  jmp esi 
005df1e7  ret  
005df1e8  mov eax, dword ptr [ebp + 8] 
005df1eb  mov ecx, dword ptr [eax] 
005df1ed  push eax 
005df1ee  call dword ptr [ecx + 8] 
005df1f1  mov ecx, dword ptr [ebp - 0x14] 
005df1f4  mov eax, dword ptr [ebp - 4] 
005df1f7  pop edi 
005df1f8  pop esi 
005df1f9  mov dword ptr fs:[0], ecx 
005df200  pop ebx 
005df201  mov esp, ebp 
005df203  pop ebp 
005df204  ret 4 
005df207  nop  
005df208  nop  
005df209  nop  
005df20a  nop  
005df20b  nop  
005df20c  nop  
005df20d  nop  
005df20e  nop  
005df20f  nop  
005df210  sahf  
005df211  sahf  
005df212  sahf  
005df213  sahf  
